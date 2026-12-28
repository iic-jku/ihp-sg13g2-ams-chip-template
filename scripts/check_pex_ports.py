# SPDX-FileCopyrightText: 2026 Simon Dorrer and Harald Pretl
# SPDX-License-Identifier: Apache-2.0 WITH SHL-2.1
# Description: Check that every port of a PEX netlist is really connected to the circuit.

import argparse
import re
import sys

# Elements whose first two nodes are the only nodes.
TWO_NODE = ("r", "c", "l", "v", "i", "d")
# Devices that pass current between two ends: the channel of a MOS, the body of a resistor.
MOS = re.compile(r"sg13_(lv|hv)_[np]mos")
RES = re.compile(r"r(ppd|sil|high)")


def far_end(model, i):
    """Return the index of the other end of terminal i, or None if it is no such end."""
    if MOS.fullmatch(model.lower()):
        return {0: 2, 2: 0}.get(i)
    if RES.fullmatch(model.lower()):
        return {0: 1, 1: 0}.get(i)
    return None


def logical_lines(path):
    """Yield the netlist lines with SPICE continuation lines ("+") joined."""
    out = []
    for raw in open(path, encoding="utf-8", errors="replace"):
        line = raw.rstrip("\n").rstrip()
        if not line or line.startswith("*"):
            continue
        if line.startswith("+") and out:
            out[-1] += " " + line[1:].strip()
        else:
            out.append(line.strip())
    return out


def nodes_of(tokens):
    """Return the node names of one element line."""
    params = len(tokens)
    for i, t in enumerate(tokens):
        if "=" in t:
            params = i
            break
    fields = tokens[1:params]
    if tokens[0][0].lower() in TWO_NODE:
        return fields[:2]
    # x (subcircuit call) and m/q (device): the last field is the model or subcircuit name
    return fields[:-1] if len(fields) > 1 else fields


def subcircuits(path):
    """Split the netlist into (name, ports, elements) blocks."""
    blocks, name, ports, elements = [], None, [], []
    for line in logical_lines(path):
        low = line.lower()
        if low.startswith(".subckt"):
            tokens = line.split()
            name, ports, elements = tokens[1], tokens[2:], []
        elif low.startswith(".ends"):
            if name:
                blocks.append((name, ports, elements))
            name, ports, elements = None, [], []
        elif name and not line.startswith("."):
            elements.append(line.split())
    return blocks


class Union:
    def __init__(self):
        self.parent = {}

    def find(self, x):
        self.parent.setdefault(x, x)
        while self.parent[x] != x:
            self.parent[x] = self.parent[self.parent[x]]
            x = self.parent[x]
        return x

    def union(self, a, b):
        ra, rb = self.find(a), self.find(b)
        if ra != rb:
            self.parent[ra] = rb

    def same(self, a, b):
        return self.find(a) == self.find(b)


def check(path, verbose=False, open_ports=()):
    """Return the list of problems found in one netlist."""
    problems = []
    for name, ports, elements in subcircuits(path):
        if not elements:
            continue  # black-box stub, nothing to check

        used, dc = set(), Union()
        for tokens in elements:
            nodes = nodes_of(tokens)
            used.update(nodes)
            # only resistors carry DC current, capacitors do not
            if tokens[0][0].lower() == "r" and len(nodes) == 2:
                dc.union(nodes[0], nodes[1])

        # device terminals on each net, nets being nodes joined through resistors
        terminals, far = {}, {}
        for tokens in elements:
            if tokens[0][0].lower() not in ("r", "c"):
                nodes = nodes_of(tokens)
                model = tokens[len(nodes) + 1] if len(tokens) > len(nodes) + 1 else "?"
                for i, node in enumerate(nodes):
                    terminals.setdefault(dc.find(node), []).append((tokens[0], node, (model, i)))
                    j = far_end(model, i)
                    if j is not None and j < len(nodes):
                        far[tokens[0], i] = dc.find(nodes[j])
        port_nets = {dc.find(port) for port in ports}
        # internal nets with one device terminal, or with the same one of several devices (the
        # bulk of all fingers): nothing drives them. A node between devices in series is driven
        # through them, also when the netlist names it the same end of each, since the far ends
        # of the devices differ.
        loose = [t[0] for net, t in terminals.items()
                 if net not in port_nets and len({kind for _, _, kind in t}) == 1
                 and len({far.get((d, i)) for d, _, (_, i) in t} - {None}) < 2]

        for port in ports:
            if port not in used:
                problems.append(
                    f"{path}: subcircuit '{name}' declares port '{port}', but no element "
                    f"connects to it. Anything wired to this pin is left floating."
                )
                continue
            # extresist splits a net into <net>.t<n> and <net>.n<n> fragments. If those
            # fragments exist, the port has to reach at least one of them through resistors.
            frags = [n for n in used if n.startswith(port + ".")]
            if frags and not any(dc.same(port, f) for f in frags):
                problems.append(
                    f"{path}: subcircuit '{name}' has {len(frags)} resistance fragments "
                    f"'{port}.*', but none of them is connected to port '{port}'."
                )
                continue
            # A port that reaches no device is fine by itself (the well or substrate of an
            # isolated device). With a loose device terminal next to it, the extraction has lost
            # a connection. A lost net that different terminals share, like the output of an
            # inverter, looks like any internal net and is not found, and so does a port cut at a
            # node between devices in series, such as the tap of a resistor divider.
            if loose and port not in open_ports and dc.find(port) not in terminals:
                problems.append(
                    f"{path}: port '{port}' of subcircuit '{name}' reaches no device, and "
                    f"nothing drives "
                    + ", ".join(f"node '{node}' of {device}" for device, node, _ in loose)
                    + ". The extraction has lost a connection."
                )

        if verbose:
            res = sum(1 for t in elements if t[0][0].lower() == "r")
            print(f"    {name}: {len(ports)} ports, {len(elements)} elements, "
                  f"{res} resistors, {len(used)} nodes")
    return problems


def main():
    parser = argparse.ArgumentParser(
        description="Check that every port of a PEX netlist is connected to the circuit."
    )
    parser.add_argument("netlist", nargs="+", help="SPICE netlist(s) to check")
    parser.add_argument("--open-port", action="append", default=[], metavar="PORT",
                        help="port the layout leaves open on purpose, so it may reach no device "
                             "(repeatable)")
    parser.add_argument("-v", "--verbose", action="store_true",
                        help="print the size of every subcircuit")
    args = parser.parse_args()

    problems = []
    for path in args.netlist:
        print(f"[INFO] Checking PEX netlist ports in {path} ...")
        problems += check(path, args.verbose, args.open_port)

    for problem in problems:
        print(f"[ERROR] {problem}", file=sys.stderr)
    if problems:
        print(f"[ERROR] {len(problems)} dangling port(s) found. The netlist is not usable "
              f"for simulation.", file=sys.stderr)
        return 1
    print("[INFO] All ports are connected.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
