#!/usr/bin/env python3
"""Section fingerprints: what a roadmap section asks for, as a hash, under a numbered rule.

A section id says which section; its fingerprint says what it asks for. Rule 2 (`Fingerprints`) hashes
the section's own text with the signatures of the `Suggested.lean` declarations it names
(`lean_signatures`). What it inherits, its roadmap's opening material and its layer's introduction and
Dependencies subsection, is outside the fingerprint and has a digest of its own beside it
(`Fingerprints.context`): evidence of completion is bound to the fingerprint, and a change of context
alone asks for another look at the section and suspends nothing. Rule 1 hashed the inherited text too;
`Fingerprints(root, 1)` still computes it, for `convert_fingerprints.py`. `gen_goals.py` writes both
values into the goals' items files and `gen_umbrella.py` into the umbrellas' target lists, so that one
section carries one fingerprint in every list; both import this module, which imports neither.
"""

from __future__ import annotations

import collections
import hashlib
import pathlib
import re
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from gen_umbrella import Roadmap, Unit

FP_RULE = 2
FP_RULES = (1, 2)
FP_RULE_LINE = f"<!-- fingerprint-rule: {FP_RULE} -->"
FP_SHOWN = 12          # hex digits of the `fp:` clause
FP_SEP = "\n\x1e\n"    # between the parts hashed; it occurs in no README
# an instance's priority stands before its optional name: `instance (priority := 100) name`
LEAN_DECL = re.compile(
    r"^[ \t]*(?:@\[[^\]\n]*\][ \t]*\n?[ \t]*)*(?:(?:private|protected|public|noncomputable|partial|unsafe|nonrec)"
    r"[ \t]+)*(?P<kw>class[ \t]+inductive|class[ \t]+abbrev|theorem|lemma|def|abbrev|instance|structure|class|inductive"
    r"|opaque|axiom)\b(?:(?<=instance)[ \t]*\([ \t]*priority[ \t]*:=[^()\n]*\))?(?:[ \t]+(?P<name>[^\s(\[{⦃:]+))?",
    re.M)
LEAN_SCOPE = re.compile(r"^[ \t]*(?:(?:noncomputable|public)[ \t]+)?(?P<kw>namespace|section|end)\b[ \t]*(?P<name>[^\s-]*)",
                        re.M)
# commands that change what a later declaration's statement means; of these only `open ... in` and
# `set_option ... in` are also terms and tactics, so only they can stand inside a body (`command_marks`)
LEAN_CONTEXT = re.compile(r"^[ \t]*(?:(?:local|scoped)[ \t]+)?(?:variable|universe|open|export|set_option|include"
                          r"|omit|notation|infixl|infixr|infix|prefix|postfix|attribute)\b", re.M)
LEAN_TERM = ("open", "set_option")
# the arguments of such a command up to its `in`, which may stand on a later line: names, a
# renaming (`a -> b, c → d`), a value. Nothing a declaration or a binder needs (`:`, `=`, brackets)
# and no word that opens another command or wrapper, so the scan ends where the next command begins
LEAN_WORDS = (r"variable|universe|open|export|set_option|include|omit|notation|infixl|infixr|infix|prefix|postfix"
              r"|attribute|local|theorem|lemma|def|abbrev|instance|structure|class|inductive|opaque|axiom|private"
              r"|protected|noncomputable|partial|unsafe|nonrec|public|namespace|section|end|example|mutual"
              r"|macro_rules|macro|syntax|elab|deriving|unseal|seal|initialize|builtin_initialize|run_cmd|run_elab"
              r"|run_meta|alias|irreducible_def|proof_wanted|recall|suppress_compilation|assert_not_exists"
              r"|library_note|add_decl_doc")
LEAN_IN = re.compile(r"(?:\s+(?!in(?![\w.'])|#|@|\(*(?:" + LEAN_WORDS + r")(?![\w.']))[^\s:=\[\]{}|]+)*?"
                     r"\s+in(?![\w.'])")
LEAN_WRAPS = re.compile(r"(?<![\w.'])in\Z")
LEAN_SPACE = re.compile(r"\s*")
# the other commands, which give no signature (`example`, `#check`, ...) but end the command before them;
# `#` also begins term notation (`#s`), so only these words after it count
LEAN_OTHER = re.compile(
    r"^[ \t]*(?:@\[[^\]\n]*\][ \t]*\n?[ \t]*)*(?:(?:private|protected|public|noncomputable|partial|unsafe|nonrec"
    r"|local|scoped)[ \t]+)*(?P<kw>example|mutual|macro_rules|macro|syntax|elab_rules|elab|deriving[ \t]+instance"
    r"|unseal|seal|initialize|builtin_initialize|run_cmd|run_elab|run_meta|alias|irreducible_def|proof_wanted"
    r"|recall|suppress_compilation|assert_not_exists|library_note|add_decl_doc|#(?:check|check_failure|print"
    r"|eval|reduce|synth|guard_msgs|guard|lint|exit|help|where|find|simp|norm_num|conv|adaptation_note|align"
    r"|align_import|noalign))(?![\w.'])", re.M)
LEAN_WHOLE = ("structure", "class", "inductive")    # kinds whose fields or constructors are their statement
LEAN_OPEN = "([{⦃"
LEAN_CLOSE = ")]}⦄"
CODE_SPAN = re.compile(r"`([^`\n]+)`")


def normalized(text: str) -> str:
    """Line endings as `\\n`, no white space at the end of a line, no blank line at either end."""
    lines = [line.rstrip() for line in text.replace("\r\n", "\n").replace("\r", "\n").split("\n")]
    return "\n".join(lines).strip("\n")


def lean_blanked(src: str) -> str:
    """`src` with comments, docstrings included, and string literals replaced by spaces, offsets
    kept, so that a declaration's keyword and its `:=` are found only in code."""
    out, i, depth, n = list(src), 0, 0, len(src)
    while i < n:
        if src.startswith("/-", i):
            depth += 1
            out[i] = out[i + 1] = " "
            i += 2
        elif depth and src.startswith("-/", i):
            depth -= 1
            out[i] = out[i + 1] = " "
            i += 2
        elif depth:
            out[i] = out[i] if src[i] == "\n" else " "
            i += 1
        elif src.startswith("--", i):
            while i < n and src[i] != "\n":
                out[i] = " "
                i += 1
        elif src[i] == '"':
            out[i] = " "
            i += 1
            while i < n and src[i] != '"' and src[i] != "\n":
                if src[i] == "\\":
                    out[i] = " "
                    i += 1
                if i < n:
                    out[i] = " "
                    i += 1
            if i < n and src[i] == '"':
                out[i] = " "
                i += 1
        else:
            i += 1
    return "".join(out)


def command_marks(code: str, marks: list) -> list:
    """The marks that stand at command scope, whatever their indentation: every scope, declaration and
    context command, except an `open ... in` or `set_option ... in` that no command follows, such as a
    proof's `open Classical in`."""
    out = []
    for pos, kind, m in marks:
        tail = LEAN_IN.match(code, m.end()) if kind == "context" and m.group().split()[-1] in LEAN_TERM else None
        nxt = LEAN_SPACE.match(code, tail.end()).end() if tail else 0
        if tail and not any(r.match(code[nxt:nxt + 500]) for r in (LEAN_DECL, LEAN_CONTEXT, LEAN_SCOPE, LEAN_OTHER)):
            continue
        out.append((pos, kind, m))
    return out


def lean_signatures(src: str) -> dict[str, tuple[str, int]]:
    """Full name -> (source text of its signature, how many components of the full name its declaration
    writes) of each named declaration of a Lean file. The signature is the declaration's text, to its `:=`,
    `where` or first `|` outside brackets, or all of it for a structure, class or inductive type, after the
    commands in scope before it that open a namespace or section or change what a statement means
    (`LEAN_CONTEXT`: `variable`, `universe`, `open`, notation and the like), each normalized (`normalized`).
    A command that ends in `in` is in scope for the one command after it; an `example`, a `#check` and
    the other commands that give no signature (`LEAN_OTHER`) are in none.
    A proof is outside it; a field, a constructor or a variable a statement binds is inside."""
    code = lean_blanked(src)
    marks = [(m.start(), "scope", m) for m in LEAN_SCOPE.finditer(code)]
    marks += [(m.start(), "context", m) for m in LEAN_CONTEXT.finditer(code)]
    marks += [(m.start(), "decl", m) for m in LEAN_DECL.finditer(code)]
    marks += [(m.start(), "other", m) for m in LEAN_OTHER.finditer(code)]
    marks.sort(key=lambda x: x[0])
    marks = command_marks(code, marks)
    starts = [p for p, _k, _m in marks]

    def text(a: int, b: int) -> str:
        """The source from `a` to the last code before `b`: no comment or docstring that follows it."""
        return normalized(src[a:a + len(code[a:b].rstrip())])

    out: dict[str, tuple[str, int]] = {}
    frames: list[tuple[str, list[str], list[str]]] = [("file", [], [])]    # (kind, namespace parts, context)
    wrappers: list[str] = []    # the `... in` commands in front of the next command, which alone they scope
    for n, (pos, kind, m) in enumerate(marks):
        nxt = starts[n + 1] if n + 1 < len(starts) else len(code)
        if kind == "scope":
            wrappers = []
            if m.group("kw") == "end":
                if len(frames) > 1:
                    frames.pop()
                continue
            parts = m.group("name").split(".") if m.group("kw") == "namespace" and m.group("name") else []
            frames.append((m.group("kw"), parts, [text(pos, nxt)]))
            continue
        if kind == "other":
            wrappers = []
            if m.group("kw") == "mutual":       # its `end` closes it, not the namespace or section around it
                frames.append(("mutual", [], []))
            continue
        if kind == "context":
            own = text(pos, nxt)
            tail = LEAN_IN.match(code, m.end()) if m.group().split()[-1] in LEAN_TERM else None
            if LEAN_WRAPS.search(own):
                wrappers.append(own)
            elif tail and code[tail.end():nxt].strip():
                wrappers = []           # it wraps a command that is no declaration and no context
            else:
                frames[-1][2].append("\n".join(wrappers + [own]))
                wrappers = []
            continue
        before, wrappers = wrappers, []
        name = (m.group("name") or "").rstrip(".")
        if not name:
            continue
        stop = nxt
        if m.group("kw").split()[0] not in LEAN_WHOLE:
            depth, i = 0, m.end()
            while i < nxt:
                c = code[i]
                if c in LEAN_OPEN:
                    depth += 1
                elif c in LEAN_CLOSE:
                    depth = max(0, depth - 1)
                elif depth == 0 and (code.startswith(":=", i) or (c == "|" and not code[code.rfind("\n", 0, i) + 1:i].strip())
                                     or (code.startswith("where", i) and not (code[i - 1:i].isalnum() or
                                                                               code[i + 5:i + 6].isalnum()))):
                    stop = i
                    break
                i += 1
        root = name.startswith("_root_.")
        full = name[len("_root_."):] if root else ".".join([p for _k, parts, _c in frames for p in parts] + [name])
        context = [c for _k, _p, cs in frames for c in cs]
        written = len(full.split(".")) if root else len(name.split("."))
        out.setdefault(full, (normalized("\n".join(context + before + [text(pos, stop)])), written))
    return out


class Fingerprints:
    """Section fingerprints under rule `rule`: SHA-256 of, in order and joined by `FP_SEP`, the rule number;
    the unit's own text (its lines that no unit nested in it owns; a layer that is an item is such a unit);
    and the signature (`lean_signatures`: the statement with the context commands in scope before it, a
    structure's fields, no proof) of each declaration of the roadmap's `Suggested.lean` that the unit's own
    text names in code font, by its full name or a dot-separated tail of it, in the file's order. Rule 1 has two more parts after the
    rule number, the context (`context_parts`): the roadmap's opening material (its README before the first
    layer heading, or before its first unit when it has no layer); and the introduction of the unit's layer
    (the layer's text before its first section or nested layer) with that layer's `Dependencies`
    subsections. Each part is `normalized` first, so only line endings and white space at the end of lines
    or parts are ignored."""

    def __init__(self, root: pathlib.Path, rule: int = FP_RULE):
        if rule not in FP_RULES:
            raise ValueError(f"no fingerprint rule {rule!r}")
        self.root, self.rule = root, rule
        self._opening: dict[Roadmap, str] = {}
        self._layers: dict[Roadmap, list[tuple[int, int]]] = {}
        self._lean: dict[Roadmap, tuple[dict[str, str], dict[str, list[str]]]] = {}

    def layers(self, rm: Roadmap) -> list[tuple[int, int]]:
        if rm not in self._layers:
            self._layers[rm] = rm.layer_spans()
        return self._layers[rm]

    def opening(self, rm: Roadmap) -> str:
        if rm not in self._opening:
            units = sorted(rm.units().values(), key=lambda u: u.line)
            layers = self.layers(rm)
            first = layers[0][0] if layers else units[0].line if units else None
            lines = rm.readme.lines if first is None else rm.readme.lines[:first - 1]
            self._opening[rm] = normalized("\n".join(lines))
        return self._opening[rm]

    def lean(self, rm: Roadmap) -> tuple[dict[str, str], dict[str, list[str]]]:
        """The roadmap's `Suggested.lean` signatures by full name, and the full names each name in code
        font can mean: a dot-separated tail of the full name that holds at least the name as declared,
        so `X` does not name `tateSeries.X`."""
        if rm not in self._lean:
            path = self.root / rm.rel / "Suggested.lean"
            try:
                sigs = lean_signatures(path.read_text(encoding="utf-8")) if path.is_file() else {}
            except UnicodeDecodeError:
                sigs = {}
            tails: dict[str, list[str]] = collections.defaultdict(list)
            for full, (_sig, written) in sigs.items():
                parts = full.split(".")
                for k in range(len(parts) - written + 1):
                    tails[".".join(parts[k:])].append(full)
            self._lean[rm] = ({full: sig for full, (sig, _w) in sigs.items()}, tails)
        return self._lean[rm]

    @staticmethod
    def own_text(u: Unit) -> str:
        rm, lines = u.roadmap, u.roadmap.readme.lines
        rm.units()
        rows = range(u.line, u.end + 1)
        if u.structural:
            rows = [no for no in rows if rm.owner[no] is u]
        return normalized("\n".join(lines[no - 1] for no in rows))

    def layer_parts(self, u: Unit) -> tuple[str, list[str]]:
        """The introduction of the unit's layer and each of that layer's `Dependencies` subsections, in the
        README's order; ("", []) for a unit in no layer."""
        rm = u.roadmap
        units, layers = rm.units(), self.layers(rm)

        def innermost(no: int, skip: int = 0) -> tuple[int, int] | None:
            return next((s for s in reversed(layers) if s[0] <= no <= s[1] and s[0] != skip), None)

        layer = innermost(u.line, skip=u.line)
        if layer is None:
            return "", []
        line, end = layer
        lines = rm.readme.lines
        first = min([no for no in units if line < no <= end] + [no for no, _e in layers if line < no <= end],
                    default=end + 1)
        deps = []
        for no, _lvl, a, b in rm.dependency_subsections():
            # in the layer's own text: no section or nested layer holds the subsection
            if innermost(no) == layer and (rm.owner[no] is None or rm.owner[no].line <= line):
                deps.append(normalized(rm.readme.text[rm.readme.starts[no - 1]:b]))
        return normalized("\n".join(lines[line - 1:first - 1])), deps

    def layer_text(self, u: Unit) -> str:
        intro, deps = self.layer_parts(u)
        return "\n\n".join([intro, *deps])

    def signatures(self, u: Unit) -> list[str]:
        """The full names of the `Suggested.lean` declarations the unit's own text names, in the file's order."""
        sigs, tails = self.lean(u.roadmap)
        named = {full for m in CODE_SPAN.finditer(self.own_text(u)) for full in tails.get(m.group(1).strip(), ())}
        return [full for full in sigs if full in named]

    def context_parts(self, u: Unit) -> list[tuple[str, str]]:
        """The text the unit inherits, each piece with its label: `opening` and `layer`."""
        return [("opening", self.opening(u.roadmap)), ("layer", self.layer_text(u))]

    def context(self, u: Unit) -> str:
        """The unit's context digest: the first `FP_SHOWN` hex digits of the SHA-256 of its opening material
        and of its layer text, joined by `/`. A reader compares it whole; the halves say which part changed."""
        return "/".join(hashlib.sha256(text.encode("utf-8")).hexdigest()[:FP_SHOWN]
                        for _label, text in self.context_parts(u))

    def parts(self, u: Unit) -> tuple[str, str]:
        """(own text, signatures), the parts rule 2 hashes after the rule number."""
        sigs = self.lean(u.roadmap)[0]
        return self.own_text(u), FP_SEP.join(sigs[f] for f in self.signatures(u))

    def labelled(self, u: Unit) -> list[tuple[str, str]]:
        """The pieces the fingerprint hashes, in order, each with its label: `rule`, `text`, then `lean NAME`
        for each signature (`signatures`); under rule 1, `context_parts` before `text`."""
        sigs = self.lean(u.roadmap)[0]
        return [("rule", str(self.rule)), *(self.context_parts(u) if self.rule == 1 else ()),
                ("text", self.own_text(u))] + [(f"lean {f}", sigs[f]) for f in self.signatures(u)]

    def __call__(self, u: Unit) -> str:
        text = FP_SEP.join(piece for _label, piece in self.labelled(u))
        return hashlib.sha256(text.encode("utf-8")).hexdigest()
