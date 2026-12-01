# Roadmap: term rewriting and completion

**Summary.** This roadmap develops first-order term rewriting on Mathlib's first-order terms: the
rewrite relation of a set of rules, its relation to equational consequence, critical pairs and the
confluence criteria built on them, the lexicographic path order as a termination tool, and, as the
capstone that uses all of these, the Knuth–Bendix completed system for groups. Terms are terms of
an arbitrary first-order language over an arbitrary type of variables; a rule set is an arbitrary
relation on terms, and a rule rewrites every substitution instance of its left side, at any
position. The rewrite relation and the lexicographic path order are those of the roadmap
WellQuasiOrdersAndKruskal, whose definitions are copied verbatim and whose well-foundedness and
termination theorems for the path order are used here.

The headline theorems:

- *Birkhoff's completeness theorem, rewriting form.* For any set `E` of equations, two terms are
  convertible by the equations used as rewrite rules in both directions exactly when they have the
  same value under every valuation in every structure satisfying `E`.
- *Newman's lemma.* A terminating, locally confluent relation on any type is confluent.
- *The critical pair lemma and the Knuth–Bendix criterion.* A rewrite relation is locally
  confluent exactly when all its critical pairs are joinable; if it terminates, it is confluent
  exactly when all its critical pairs are joinable.
- *The lexicographic path order.* For a strict order on the function symbols the lexicographic
  path order is a strict order on terms, and for any precedence it is monotone (closed under
  contexts) and stable (closed under substitutions).
- *The word problem for groups.* The ten rules of Knuth and Bendix terminate and are confluent, and
  two group terms are equal in every group exactly when they rewrite to a common term.

The roadmap rests on Mathlib's first-order terms, substitution and evaluation and its reflexive
transitive closure and joinability of relations; on Tau Ceti's first-order language of groups and
its interpretation in a group; and on WellQuasiOrdersAndKruskal for the rewrite relation, the
lexicographic path order, its well-foundedness and termination by it.

Layer 1 takes the rewrite relation and proves Birkhoff's theorem in rewriting form and Newman's
lemma. Layer 2 defines critical pairs and proves the critical pair lemma and the Knuth–Bendix
criterion. Layer 3 takes the lexicographic path order and proves that it is a strict order for a
strict precedence and monotone and stable for any precedence. Layer 4 applies Layers 1–3 to the
ten group rules.

## Conventions

- `L` is a first-order language (`FirstOrder.Language`), `α` a type of variables, and terms are
  `L.Term α`. A substitution is a map `σ : α → L.Term α`, acting on terms by `Term.subst`; we
  write `tσ` for `t.subst σ`.
- A rule set is a relation `R` on terms, `R l r` standing for the rule `l → r`, possibly with
  infinitely many rules. No restriction is put on the rules: a left side may be a variable and a
  right side may contain variables that do not occur on the left. Klop's survey imposes both
  restrictions; the statements below hold without them, and their routes say why.
- `→` is the rewrite relation of `R` (1.1), `→*` its reflexive transitive closure
  (`Relation.ReflTransGen`) and `↔*` its equivalence closure (`Relation.EqvGen`). Terms `b`, `c` are
  joinable when `b →* d` and `c →* d` for some `d` (`Relation.Join` of `→*`).
- `→` is locally confluent when any two one-step reducts of a term are joinable, confluent when any
  two `→*`-reducts of a term are joinable, and terminating when there is no infinite chain
  `t₀ → t₁ → ⋯`, that is, when the converse relation `flip (→)` is well-founded.
- A critical pair `(s, t)` is written in Klop's order: `s` contracts the inner redex, `t` the outer
  one (2.1).
- As in WellQuasiOrdersAndKruskal, orders on terms and precedences are read "below". A precedence
  is a relation `prec` on the function symbols, given as pairs `⟨n, f⟩` of an arity and a symbol
  of that arity; `g ≺ f`, for `prec ⟨m, g⟩ ⟨n, f⟩`, reads "`g` is below `f`". It is well-founded
  when there is no infinite chain `⋯ ≺ f₂ ≺ f₁ ≺ f₀` (`WellFounded prec`). For the lexicographic
  path order we write `s <lpo t` for `LpoLT prec s t`, "`s` lies below `t`".
- The group signature is Tau Ceti's `FirstOrder.Language.group` (one constant `1`, a unary symbol
  `⁻¹`, a binary symbol `·`), with variables in `ℕ`; a group interprets it through
  `TauCeti.Group.structureOfGroup`.

## Layer 1: Rewriting, equational consequence and Newman's lemma

### 1.1 The rewrite relation

The rewrite relation is `Rewrites R`, copied verbatim from WellQuasiOrdersAndKruskal §3.1:
`Rewrites R a b` holds when `b` arises from `a` by contracting one instance `lσ` of the left side of
a rule `R l r` to `rσ`, at the root (`lσ → rσ`) or inside one argument
(`f(…, tᵢ, …) → f(…, tᵢ', …)` when `tᵢ → tᵢ'`, the other arguments unchanged) (Klop 1990, §1;
Klop 1987, §2.1).

API, proved by induction on the step, on the context or on terms as indicated:

- Closure under substitution: if `a → b` then `aθ → bθ` for every substitution `θ`. At the root,
  `(lσ)θ = l(σθ)` by `Term.subst_subst`; inside an argument, substitution commutes with replacing
  one argument. Hence, by induction on the closures, `→*` and joinability are closed under
  substitution as well.
- Closure under contexts: if `a → b` then `C[a] → C[b]` for every term `C[·]` with one occurrence
  of a hole (by induction on `C`); the same holds for `→*` and `↔*` by induction on the closure.
- Variable rewriting: if `σ x → u` and `σ'` agrees with `σ` except that `σ' x = u`, then
  `tσ →* tσ'` for every term `t` (one step for each occurrence of `x` in `t`, by induction on `t`).

*Needs:* WellQuasiOrdersAndKruskal §3.1 (`Rewrites`); Mathlib `FirstOrder.Language.Term.subst`;
Tau Ceti `FirstOrder.Language.Term.subst_subst`.

### 1.2 Birkhoff's completeness theorem, rewriting form

Prove `eqvGen_rewrites_iff`: for every relation `E` on terms (`E l r` for the equation `l = r`)
and all terms `s`, `t`, `s ↔*_E t` if and only if `s` and `t` have the same value under every
valuation `v : α → M` in every `L`-structure `M` (with carrier in the universe of `L.Term α`) in
which `l` and `r` have the same value under every valuation, for every `E l r`
(Klop 1990, Theorem 2.1.1, Birkhoff's theorem for the inference system of Table 4; the
identification of that inference system with `↔*_E`, and the whole route, are proved here).

Route. *Soundness:* by induction on `↔*`; for a root step `lσ → rσ`, `Term.realize_subst` turns the
values of `lσ` and `rσ` under `v` into the values of `l` and `r` under the valuation
`a ↦ value of σ a under v`, which agree because `M` satisfies `l = r`; an argument step is
congruence of `funMap`; symmetry and transitivity are those of equality. *Completeness:* let `M` be
the quotient of `L.Term α` by `↔*_E`, which lies in the universe of `L.Term α`. By closure under
contexts (1.1), changing the arguments of a function symbol one at a time, `↔*_E` is a congruence,
so `funMap f [t₁] … [tₙ] = [f(t₁, …, tₙ)]` is well defined; relation symbols are interpreted as
false. By induction on `t`, the value of `t` under `v` is `[tσ]` for any substitution `σ` with
`[σ x] = v x` for all `x` (choose representatives). So under every valuation `v` the values of `l`
and `r` are `[lσ]` and `[rσ]`, equal by a root step: `M` satisfies `E`. Under the valuation
`x ↦ [x]` (with `σ` the variables themselves) the values of `s` and `t` are `[s]` and `[t]`, so the
hypothesis gives `[s] = [t]`, that is, `s ↔*_E t`.

**Checks.**

- With the three group axioms `1·x → x`, `x⁻¹·x → 1`, `(x·y)·z → x·(y·z)` as `E`: every structure
  satisfying them is a group (left identity, left inverse and associativity suffice), and `x·1 = x`
  in every group, so the theorem gives `x·1 ↔*_E x`, although `x·1` and `x` are both irreducible for
  these three rules: convertibility is not joinability.

*Needs:* 1.1; Mathlib `FirstOrder.Language.Term.realize`, `FirstOrder.Language.Term.realize_subst`,
`Relation.EqvGen`, `Quotient`.

### 1.3 Newman's lemma

Prove `confluent_of_terminating_of_locallyConfluent`: for every relation `r` on any type, if the
converse `flip r` is well-founded and any two one-step `r`-reducts of an element are joinable (by
`Relation.ReflTransGen r`), then any two `Relation.ReflTransGen r`-reducts of an element are
joinable (Klop 1990, 1.3.1, where the proof by well-founded induction is attributed to Huet; the
route is proved here). The lemma is about relations alone and is used for the rewrite relation of
1.1 in 2.3. cslib proves it for any relation as `LocallyConfluent.terminating_toConfluent` (see
Prior formalization).

Route. By well-founded induction on `a` along `flip r`, prove "any two `→*`-reducts `b`, `c` of
`a` are joinable": if `b = a` or `c = a` this is immediate; otherwise `a → b₁ →* b` and
`a → c₁ →* c` (`Relation.ReflTransGen.cases_head`). Local confluence gives `d` with `b₁ →* d` and
`c₁ →* d`. The induction hypothesis at `b₁` joins `b` and `d` at some `e`; the induction hypothesis
at `c₁` joins `c` and `e` (a reduct of `c₁` through `d`) at some `f`; then `b →* e →* f` and
`c →* f`.

**Checks.**

- The statement does not follow from Mathlib's `Relation.church_rosser`, whose hypothesis is that
  every one-step divergence `a → b`, `a → c` closes by at most one step from `b` and any number
  from `c`: the relation `a → b → b' → d`, `a → c → c' → d` on five points terminates and is
  locally confluent, but `b` and `c` meet only after two steps from each side.
- Termination cannot be dropped: the `A, B, C, D` system of the Checks of 2.1 is locally
  confluent and not confluent.

*Needs:* Mathlib `WellFounded.induction`, `Relation.ReflTransGen`,
`Relation.ReflTransGen.cases_head`, `Relation.Join`.

### Examples

- The ten group rules of 4.1 and the three group axioms of the Check of 1.2.

### Dependencies

1.1 takes its definition from WellQuasiOrdersAndKruskal and uses Mathlib's terms and substitution
and Tau Ceti's `Term.subst_subst`; 1.2 uses 1.1; 1.3 uses only Mathlib's relations.

## Layer 2: Critical pairs and confluence

### 2.1 Critical pairs

Define `OverlapReplace σ a b l w`: `w` arises from `lσ` by choosing an occurrence of a
non-variable subterm `u` of `l` with `uσ = a` and replacing the image of that occurrence in `lσ`
by `b`. Define `CriticalPair R s t`: there are rules `R l₁ r₁`, `R l₂ r₂`, substitutions
`σ`, `τ` and a non-variable subterm occurrence `u` of `l₁` with `uσ = l₂τ`, such that `s` is `l₁σ`
with that occurrence replaced by `r₂τ` and `t = r₁σ` (Klop 1990, Definition 2.2.1).

This is Klop's definition with three differences, none of which changes the theorems below. Klop
renames the two rules apart and takes a most general unifier; two independent substitutions `σ`,
`τ` play the role of the renaming, and all unifiers are admitted, so every instance of a critical
pair is a critical pair here. Klop excludes the overlap of a rule with itself at the root; it is
included here, and it gives a pair `(rτ, rσ)` with `lσ = lτ`, which is trivial (`rσ = rτ`) when
the variables of `r` occur in `l`. Klop requires left sides that are not variables; a variable
left side has no non-variable subterm and contributes no overlap from above.

With all unifiers admitted, the critical pairs of even one rule form an infinite set. For a finite
rule set whose right-side variables occur on the left, a finite check suffices: every critical pair
is a substitution instance `(s₀θ, t₀θ)` of one of finitely many pairs `(s₀, t₀)` read off from most
general solutions of the overlap equations, and joinability is closed under substitution (1.1),
so all critical pairs are joinable exactly when these finitely many are. The general fact rests on
the unification theorem, which is not treated here; for the ten group rules, 4.2 obtains the most
general solutions overlap by overlap.

API:

- Every critical pair is a peak: if `CriticalPair R s t` then `l₁σ → s` (inside, by the second
  rule) and `l₁σ → t` (at the root, by the first rule). By induction on `OverlapReplace`.

**Checks.**

- For the single rule `f(x) → y` (a right-side variable not on the left), the root self-overlap
  with `σ x = τ x = x`, `σ y = y`, `τ y = z` gives the critical pair `(z, y)`, which is not
  joinable since `y` and `z` are irreducible; and `f(x) → y`, `f(x) → z` is a local divergence
  that is not joinable. Dropping root self-overlaps (Klop's exclusion) would leave this system with
  no critical pairs, and 2.2 would fail for it.
- The constants `A, B, C, D` with `B → A`, `B → C`, `C → B`, `C → D` have exactly the nontrivial
  critical pairs `(A, C)`, `(C, A)`, `(B, D)`, `(D, B)`, all joinable (`C → B → A`, `B → C → D`);
  the relation is locally confluent but not confluent, since `B →* A`, `B →* D` and `A`, `D` are
  distinct irreducible terms (Klop 1990, Figure 3 and the remark after 2.2.2).

*Needs:* 1.1; Mathlib `FirstOrder.Language.Term.subst`.

### 2.2 The critical pair lemma

Prove `localConfluent_iff_criticalPair_join`: `→_R` is locally confluent if and only if every
critical pair of `R` is joinable (Klop 1990, 2.2.2; Klop 1987, Theorem 4.2; the route is proved
here, without Klop's two restrictions on the rules).

Route. *Only if:* a critical pair is a peak (API of 2.1). *If:* let `a → b` and `a → c`; induct on
the two steps. If both are inside the same argument, use the induction hypothesis there and
closure under contexts (1.1). If they are inside different arguments, contracting both gives a
common reduct in one step from each side. Otherwise one of them, say `a → b`, is a root step
`a = l₁σ → r₁σ = b` (the case `a → c` at the root is symmetric). Induct on `l₁` alongside the step
`l₁σ → c`:

- if the step `l₁σ → c` is at the image of a non-variable subterm occurrence `u` of `l₁`, it
  contracts `uσ = l₂τ` to `r₂τ` for a rule `(l₂, r₂)` and a substitution `τ`, so `(c, b)` is a
  critical pair (2.1), joinable by hypothesis;
- otherwise it lies inside the image `σ x` of an occurrence of a variable `x` of `l₁`, contracting
  `σ x` to some `u` inside that one occurrence. Let `σ'` agree with `σ` except `σ' x = u`. By
  induction on `l₁`, using variable rewriting (1.1) for the arguments not containing the step,
  `c →* l₁σ'`, and `l₁σ' → r₁σ'` at the root. By variable rewriting, `b = r₁σ →* r₁σ'`. So `b` and
  `c` are joinable. No fresh variables are needed, and variables of `r₁` absent from `l₁` are left
  alone since `σ'` agrees with `σ` on them.

*Needs:* 1.1, 2.1; Mathlib `Relation.ReflTransGen`, `Relation.Join`.

### 2.3 The Knuth–Bendix criterion

Prove `confluent_iff_criticalPair_join`: if `→_R` terminates, it is confluent if and only if every
critical pair of `R` is joinable (Klop 1990, Theorem 2.2.3; Klop 1987, Theorem 4.1).

Route. *Only if:* confluence implies local confluence (a one-step reduct is a `→*`-reduct); apply
2.2. *If:* by 2.2 the relation is locally confluent, and Newman's lemma (1.3), applied to `→`,
gives confluence.

**Checks.**

- The `A, B, C, D` system of the Checks of 2.1 does not terminate (`B → C → B`), has only joinable
  critical pairs, and is not confluent: the termination hypothesis cannot be dropped.
- The three group axioms of the Check of 1.2 terminate (WellQuasiOrdersAndKruskal's
  `wellFounded_rewrites_of_lpoLT`, with the precedence of 4.2, under which each right side lies
  below its left side), and the critical pair of `x⁻¹·x → 1` inside
  `(x·y)·z → x·(y·z)`, namely `(1·z, x⁻¹·(x·z))`,
  has the distinct irreducible reducts `z` and `x⁻¹·(x·z)`; so these three rules are not
  confluent, which is where completion starts (Klop 1987, §4).

*Needs:* 1.3, 2.2; Mathlib `Relation.ReflTransGen`, `Relation.Join`.

### Examples

- The `A, B, C, D` system and the three group axioms (the Checks above); the ten group rules of
  Layer 4, whose critical pairs are all joinable.

### Dependencies

2.1 and 2.2 use 1.1; 2.3 uses 1.3 and 2.2.

## Layer 3: The lexicographic path order

### 3.1 The order

The lexicographic path order is `LpoLT prec`, copied verbatim from WellQuasiOrdersAndKruskal §4.1,
and the properties `IsMonotoneTermRel` and `IsStableTermRel` of relations on terms are copied
verbatim from its §3.1. For a precedence `prec`, `s <lpo t` holds when `t = f(t₁, …, tₙ)` and

- `s = tᵢ` or `s <lpo tᵢ` for some `i`; or
- `s = g(s₁, …, sₘ)`, `sⱼ <lpo t` for every `j`, and either `g ≺ f`, or `g = f` and for some `i`,
  `sₖ = tₖ` for `k < i` and `sᵢ <lpo tᵢ`

(ISR 2026 basic track, Part 6, slide 7, after Kamin and Lévy 1980). Nothing lies below a variable,
and `x <lpo t` for a variable `x` exactly when `x` occurs in `t` and `t ≠ x`. In the Lean definition
the first clause is two constructors (`tᵢ` itself, and anything below `tᵢ`), and `g = f` compares
the symbols with their arities, so the two argument lists have the same length. A relation `r` on
terms is monotone (`IsMonotoneTermRel r`) when `r s tᵢ` implies
`r f(t₁, …, s, …, tₙ) f(t₁, …, tᵢ, …, tₙ)`, and stable (`IsStableTermRel r`) when `r s t` implies
`r sσ tσ` for every substitution `σ`.

WellQuasiOrdersAndKruskal states and proves that `LpoLT prec` is well-founded for a well-founded
precedence (`wellFounded_lpoLT`) and that a rule set each of whose right sides lies below its left
side in `LpoLT prec` terminates (`wellFounded_rewrites_of_lpoLT`); 4.2 uses both, and neither is
restated here.

API:

- Subterm property: `tᵢ <lpo f(t₁, …, tₙ)` for every `i` (a constructor).

**Checks.**

- With the precedence `1 ≺ ·` alone (`·` not below `⁻¹`), `y⁻¹·x⁻¹ <lpo (x·y)⁻¹` fails: the root
  symbols differ, `·` is not below `⁻¹`, and `y⁻¹·x⁻¹` is neither the only argument `x·y` nor below
  it (that would need `y⁻¹ <lpo x·y`, false since `⁻¹` is not below `·` and `y⁻¹` is neither `x`
  nor `y` nor below them). With `1 ≺ · ≺ ⁻¹` it holds; so the precedence matters (4.2).

*Needs:* WellQuasiOrdersAndKruskal §3.1 and §4.1 (`IsMonotoneTermRel`, `IsStableTermRel`,
`LpoLT`); Mathlib `FirstOrder.Language.Term`.

### 3.2 A strict order

Prove `lpoLT_isStrictOrder`: if the precedence is a strict order (irreflexive and transitive),
`<lpo` is irreflexive and transitive (the definition is ISR 2026, Part 6, slide 7; the statement
and its route are proved here).

Route. *Transitivity*, by induction on the sum of the sizes of `s`, `t`, `u` with
`s <lpo t <lpo u`: if `t <lpo u` by the first clause, `t = uᵢ` or `t <lpo uᵢ`, and `s <lpo uᵢ`
(directly, or by the induction hypothesis), so `s <lpo u` by the first clause. Otherwise every
argument `tⱼ` of `t` lies below `u` (second clause of `t <lpo u`). If `s <lpo t` by the first
clause, `s = tⱼ` or `s <lpo tⱼ`, so `s <lpo u` (directly, or by the induction hypothesis).
Otherwise `s = f(s₁, …, sₙ)` with `s_l <lpo t` for all `l`, so `s_l <lpo u` by the induction
hypothesis; and with `t = g(t₁, …)` and `u = h(u₁, …)` the head symbols satisfy `f ≺ g` or
`f = g`, and `g ≺ h` or `g = h`. If one of these is strict, `f ≺ h` (by transitivity of the
precedence when both are). If `f = g = h`, let `i` and `j` be the indices given by the
lexicographic clauses of `s <lpo t` and `t <lpo u` (equal arguments before them, a decrease at
them): for `i < j`, `sᵢ <lpo tᵢ = uᵢ`; for `j < i`, `sⱼ = tⱼ <lpo uⱼ`; for `i = j`,
`sᵢ <lpo tᵢ <lpo uᵢ` gives `sᵢ <lpo uᵢ` by the induction hypothesis; in each case the lexicographic
clause applies at the smaller index. *Irreflexivity*, by induction on `s`: `x <lpo x` is impossible
for a variable. If `s = f(s₁, …, sₙ) <lpo s` by the first clause, `s = sᵢ` is impossible by size,
and `s <lpo sᵢ` with `sᵢ <lpo s` (subterm property) gives `sᵢ <lpo sᵢ` by transitivity, against the
induction hypothesis; by the second clause, `f ≺ f` contradicts irreflexivity of the precedence,
and the lexicographic case needs `sᵢ <lpo sᵢ` for some `i`, against the induction hypothesis.

**Checks.**

- Without irreflexivity of the precedence the conclusion fails: if `f ≺ f` for a unary `f`, then
  `x <lpo f(x)` (subterm) and so `f(x) <lpo f(x)` by the second clause.
- Without transitivity of the precedence the conclusion fails: if `1 ≺ ·` and `· ≺ ⁻¹` but not
  `1 ≺ ⁻¹`, then `x·x <lpo x⁻¹` (by `· ≺ ⁻¹`, with `x` below `x⁻¹`) and `1 <lpo x·x` (by `1 ≺ ·`),
  but not `1 <lpo x⁻¹`: `1` is neither the argument `x` nor below it, and `1` is not below `⁻¹`.

*Needs:* 3.1; Mathlib `IsStrictOrder`.

### 3.3 Monotone and stable

Prove `lpoLT_isMonotoneTermRel_and_isStableTermRel`: for every precedence, `<lpo` is monotone,
`s <lpo tᵢ` implying `f(t₁, …, s, …, tₙ) <lpo f(t₁, …, tᵢ, …, tₙ)`, and stable, `s <lpo t`
implying `sσ <lpo tσ` for every substitution `σ` (the definition is ISR 2026, Part 6, slide 7;
slides 17 and 84 assert the closure for the iterative path order and its equivalence with the
lexicographic path order, for a strict order as precedence; the statement for every precedence and
its route are proved here).

Route. *Stability*, by induction on the derivation of `s <lpo t`: each clause compares head
symbols, which substitution does not change, and arguments, to which the induction hypothesis
applies; equalities of arguments are preserved; a variable `s` occurs only in the first clause,
whose premise `s = tᵢ` or `s <lpo tᵢ` becomes `sσ = tᵢσ` or `sσ <lpo tᵢσ`. *Monotonicity*: the
lexicographic clause at the index `i`: the arguments before `i` agree, `s <lpo tᵢ`,
and every argument of the left side lies below the right side: `tⱼ` for `j ≠ i` by the subterm
property, and `s` by the first clause through `s <lpo tᵢ`.

*Needs:* 3.1; Mathlib `FirstOrder.Language.Term.subst`.

### Examples

- For the precedence `1 ≺ · ≺ ⁻¹`, the right side of each of the ten group rules lies below its
  left side (4.2), and so does that of each of the three group axioms.

### Dependencies

3.1 takes its definitions from WellQuasiOrdersAndKruskal; 3.2 and 3.3 use 3.1; none uses
Layers 1–2.

## Layer 4: The completed system of group theory

### 4.1 The ten group rules

Define `groupRules`, on group terms with variables `x = 0`, `y = 1`, `z = 2` (Klop 1987, §4,
Table 12, the rules numbered 1, 2, 3, 4, 8, 9, 10, 11, 12, 15; Klop 1990, §2.1, Table 5; after
Knuth and Bendix 1970):

```text
1·x → x            x⁻¹·x → 1          (x·y)·z → x·(y·z)    x⁻¹·(x·z) → z      y·1 → y
(y⁻¹)⁻¹ → y        1⁻¹ → 1            y·y⁻¹ → 1            y·(y⁻¹·x) → x      (x·y)⁻¹ → y⁻¹·x⁻¹
```

*Needs:* Tau Ceti `FirstOrder.Language.group` and its term notation (`TauCeti.Group.mul_def`,
`TauCeti.Group.inv_def`, `TauCeti.Group.one_def`).

### 4.2 Convergence

Prove `groupRules_terminating_and_confluent`: the rewrite relation of the ten rules terminates and
is confluent (Klop 1987, §4, after Table 12; Klop 1990, §2.1, Table 5).

Route. *Termination:* take the precedence `1 ≺ · ≺ ⁻¹` (with `1 ≺ ⁻¹`), a strict order on the three
symbols and so well-founded. Each rule `l → r` has `r <lpo l` (for instance `x·(y·z) <lpo (x·y)·z`:
equal heads, first arguments `x <lpo x·y`, and `x` and `y·z` lie below the left side, `y·z` by the
same clause with `y <lpo x·y`; and `y⁻¹·x⁻¹ <lpo (x·y)⁻¹` by `· ≺ ⁻¹`, `y⁻¹` and `x⁻¹` lying below
the left side by the lexicographic clause with `y <lpo x·y` and `x <lpo x·y`).
WellQuasiOrdersAndKruskal's `wellFounded_rewrites_of_lpoLT` (whose route uses its
`wellFounded_lpoLT`) then gives `WellFounded (flip (Rewrites groupRules))`. *Confluence:* by 2.3 it
suffices to join every critical pair. For each of the ten rules `l₁`, each non-variable subterm
occurrence `u` of `l₁` and each rule `l₂`, compare `uσ = l₂τ` symbol by symbol: either a symbol
clash shows there is no solution, or the solutions `(σ, τ)` on the variables of `l₁` and `l₂` are
exactly the instances `(σ₀θ, τ₀θ)` of one most general solution `(σ₀, τ₀)`, read off from the
comparison. There are 65 such overlaps; 15 give trivial pairs and the other 50 have a common reduct,
found by reducing both sides to irreducible terms. Every critical pair of 2.1 is then an instance by
some `θ` of one of these 65 pairs (the variables of each right side occurring in its left side), and
joinability is preserved by substitution (1.1).

**Checks.**

- Under the ten rules `(y·y⁻¹)⁻¹ → 1⁻¹ → 1` and `(y·y⁻¹)⁻¹ → (y⁻¹)⁻¹·y⁻¹ → y·y⁻¹ → 1` (Klop 1987,
  §4, the diagram after Theorem 4.1).
- Of the six linear orders of the three symbols, exactly `1 ≺ · ≺ ⁻¹` and `· ≺ 1 ≺ ⁻¹` make every
  rule decrease: the three with `⁻¹` below `·` fail on `(x·y)⁻¹ → y⁻¹·x⁻¹` (Check of 3.1), and the
  two with `1` on top fail on `x⁻¹·x → 1` and `y·y⁻¹ → 1`.

*Needs:* 1.1, 2.1, 2.3, 3.1, 4.1; WellQuasiOrdersAndKruskal `wellFounded_rewrites_of_lpoLT`
(§4.5).

### 4.3 The word problem for groups

Prove `group_identity_iff_join`: two group terms `s`, `t` with variables in `ℕ` have the same value
under every valuation in every group whose carrier lies in a given universe (any universe) if and
only if `s` and `t` have a common reduct under the ten rules (Klop 1990, §2.1, the decision of word
problems by complete systems and Birkhoff's theorem; the route is proved here).

Route. *Reduction to groups in `Type`.* For a group `G` in any universe and `v : ℕ → G`, the value
of a group term under `v` is the image under `FreeGroup.lift v` of its value in `FreeGroup ℕ` under
`FreeGroup.of`: `FreeGroup.lift v` is a group homomorphism, hence a homomorphism of the
group-language structures (`MonoidHom.groupLanguageHom`), and homomorphisms of structures commute
with values of terms (`FirstOrder.Language.HomClass.realize_term`). So `s` and `t` have the same
value under every valuation in every group of a given universe exactly when they have the same value
in `FreeGroup ℕ` under `FreeGroup.of`; for "only if", apply the hypothesis to the group
`ULift (FreeGroup ℕ)` of that universe with the valuation `ULift.up ∘ FreeGroup.of` and map back by
the homomorphism `MulEquiv.ulift`. Hence the left side of 4.3 does not depend on the universe, and
it suffices to prove 4.3 for groups in `Type`, the universe of `Language.group.Term ℕ` in which 1.2
applies.

*If:* `s` and `t` are convertible, and each of the ten rules is an identity of every group
(`TauCeti.Group.realize_mul`, `realize_inv`, `realize_one` turn values of terms into group
expressions, and the ten identities hold in a group), so the soundness half of 1.2 applies to the
structure `TauCeti.Group.structureOfGroup G`. *Only if:* let `M` be a `Language.group`-structure in
`Type` satisfying the ten rules. Its operations (`TauCeti.Group.mulOfStructure`,
`invOfStructure`, `oneOfStructure`) satisfy left identity, left inverse and associativity (rules
1–3), so they form a group (`Group.ofLeftAxioms`), whose structure is `M`'s
(`TauCeti.Group.structureOfGroup_ofStructure`); the hypothesis gives equal values of `s` and `t` in
`M`. By 1.2, `s ↔* t`. The rewrite relation is confluent (4.2), so joinability of `→*` is an
equivalence relation (`Relation.equivalence_join`) containing `→`, hence containing `↔*`: `s` and
`t` are joinable.

**Checks.**

- `x·1` and `x`: equal in every group; `x·1 → x` by rule `y·1 → y`. `x·y` and `y·x`: both
  irreducible and distinct, so not joinable, and indeed unequal in the free group on two
  generators.

*Needs:* 1.2, 4.1, 4.2; Tau Ceti `TauCeti.Group.structureOfGroup`, `TauCeti.Group.realize_mul`,
`TauCeti.Group.realize_inv`, `TauCeti.Group.realize_one`, `TauCeti.Group.mulOfStructure`,
`TauCeti.Group.invOfStructure`, `TauCeti.Group.oneOfStructure`,
`TauCeti.Group.structureOfGroup_ofStructure`, `MonoidHom.groupLanguageHom`; Mathlib
`Group.ofLeftAxioms`, `Relation.equivalence_join`, `FreeGroup.lift`, `FreeGroup.of`,
`FirstOrder.Language.HomClass.realize_term`, `MulEquiv.ulift`.

### Examples

- `(x·y)⁻¹·(x·y)` and `1`: both reduce to `1` (rule `x⁻¹·x → 1`), and they are equal in every group.

### Dependencies

4.1 uses Tau Ceti's group language; 4.2 uses 1.1, 2.1, 2.3, 3.1 and 4.1 and
WellQuasiOrdersAndKruskal §4.5; 4.3 uses 1.2,
4.1 and 4.2.

## Scope and ownership

This roadmap owns critical pairs, the critical pair lemma and the Knuth–Bendix criterion on
Mathlib's first-order terms, Birkhoff's theorem in rewriting form, Newman's lemma, the strictness
of the lexicographic path order (3.2), its monotonicity and stability (3.3), and the ten group
rules with the theorems of Layer 4.

The roadmap WellQuasiOrdersAndKruskal owns the rewrite relation `Rewrites`, the lexicographic and
recursive path orders and the properties `IsMonotoneTermRel` and `IsStableTermRel`, whose
definitions are copied verbatim here (1.1, 3.1); the well-foundedness of both path orders
(`wellFounded_lpoLT`, `wellFounded_rpoLT`) and termination by them
(`wellFounded_rewrites_of_lpoLT`, `wellFounded_rewrites_of_rpoLT`), used in 4.2; Kruskal's tree
theorem; Dershowitz's theorems on simplification orderings; and the characterisation of
termination by reduction orders. Its §4.1 lists monotonicity and stability of the path orders in
the API of the definitions, without a Lean statement, and declares transitivity not a target;
3.3 and 3.2 state them for the lexicographic path order. Its Examples record that the ten group
rules decrease in the lexicographic path order; 4.2 adds confluence.

Already in the libraries, and therefore not targets: Mathlib has first-order terms, substitution
and evaluation, `Relation.Join` and the strong-confluence criterion `Relation.church_rosser`, the
Dershowitz–Manna multiset order with its well-foundedness
(`Multiset.wellFounded_isDershowitzMannaLT`) and Higman's lemma; it has no rewriting of terms, no
critical pairs, no path order and no Newman's lemma for terminating locally confluent relations
(its free-group file applies `Relation.church_rosser` to word reduction under the name "Newman's
diamond lemma", which is the strong-confluence criterion, not 1.3). Tau Ceti has the first-order
language of groups, its interpretation in a group and the algebra of substitution; its evaluation
of group terms through free-group words (`FirstOrder.Language.group.Term.realize_eq_lift`, for the
language with named constants) is the free-group form of the semantic side of 4.3, and the
rewriting side is new here. Buchberger's criterion for commutative polynomial rings, the
commutative analogue of 2.3, is in Tau Ceti
(`MonomialOrder.isGroebnerBasis_span_iff_isRemainder_sPolynomial_zero`), and GroebnerGeometry
(Layer 1, 1.4) builds on it.

Not treated: abstract rewriting beyond Newman's lemma (1.3), the λ-calculus and its Church–Rosser
theorem, equational deduction as a proof system, varieties and Birkhoff's HSP theorem, unification
algorithms and most general unifiers as objects, Huet's parallel-closed theorem and the confluence
of orthogonal systems, Toyama's modularity theorem, completion procedures and their fairness,
Knuth–Bendix orders, transitivity of the recursive path order, string rewriting and Bergman's
diamond lemma.

**Prior formalization.** Two public Lean developments prove statements of Layers 1 and 2 in other
settings, and one library proves Newman's lemma (1.3) for any relation. None of the Lean
developments below has a path order, the Knuth–Bendix criterion for first-order terms, or the group
rules. Outside Lean, the Isabelle/HOL library IsaFoR, with its certifier CeTA (R. Thiemann,
C. Sternagel and others), formalises first-order rewriting with the critical pair theorem, the
Knuth–Bendix criterion, Knuth–Bendix orders and Knuth–Bendix completion; A. L. Galdino and
M. Ayala-Rincón formalised the critical pair theorem in PVS.

- [traat-lean](https://github.com/codyroux/traat-lean) (C. Roux; MIT; read at commit b70ae96),
  following *Term Rewriting and All That*, on untyped applicative terms (variables, constants and
  a binary application) with critical pairs computed by its own unification algorithm after
  renaming apart. `Traat/chapter2.lean` proves soundness and completeness of equational deduction
  (`soundness`, `completeness`) and the identification of derivability with conversion
  (`derives_of_refl_trans_clos`, `refl_trans_sym_clos_of_derives`), which together are 1.2 in its
  setting; `Traat/criticalpairs.lean` proves that joinable critical pairs give local confluence
  (`critical_pair_lemma`), the "if" half of 2.2 in its setting; `Traat/chapter1.lean` proves
  Newman's lemma (`newman_lemma`); `Traat/chapter3.lean` proves soundness and completeness of
  syntactic unification (`unifySound`, `unify_complete`).
- [cslib](https://github.com/leanprover/cslib) (Lean FRO and contributors; Apache-2.0; read at
  commit 474b002). `Cslib/Foundations/Relation/Confluence.lean` proves Newman's lemma for any
  relation (`LocallyConfluent.terminating_toConfluent`) and the equivalence of confluence with the
  Church–Rosser property (`confluent_iff_churchRosser`), with `Terminating r` the well-foundedness
  of the converse of `r`; the λ-calculus files prove β, η and βη confluence. Its Newman's lemma is
  1.3 in its own vocabulary; cslib is neither Mathlib nor Tau Ceti, so 1.3 is a target here.
- [equational_theories](https://github.com/teorth/equational_theories) (Equational Theories Project,
  T. Tao and contributors; Apache-2.0; read at commit 02b063b).
  `equational_theories/Completeness.lean`
  proves Birkhoff's completeness theorem for magma laws (`Completeness`), and the files
  `equational_theories/Confluence*.lean` build complete rewriting systems for particular magma laws.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (read at commit f99a5a5dc):
  `CSLibExt/Foundations/Semantics/Rewriting/Confluence.lean` has normal forms of abstract relations
  under confluence (`NormalForm.eq`); `CSLibExt/Foundations/Unification/Basic.lean` has syntactic
  unification on its own terms (`unify_isSome_iff`).
- [term-rewriting-lean](https://github.com/NotBad4U/term-rewriting-lean) (read at commit c7946a6)
  is a Lean program for terms, positions, matching, unification and critical pairs, with no
  theorems.

## Exact supplier contracts

### From Mathlib

- `FirstOrder.Language.Term`, `FirstOrder.Language.Term.subst`, `FirstOrder.Language.Term.realize`
  (`Mathlib/ModelTheory/Syntax.lean`, `Mathlib/ModelTheory/Semantics.lean`).
- `FirstOrder.Language.Term.realize_subst` (`Mathlib/ModelTheory/Semantics.lean`): the value of
  `t.subst tf` under `v` is the value of `t` under `a ↦ value of tf a under v`.
- `Relation.ReflTransGen`, `Relation.Join`, `Relation.equivalence_join`
  (`Mathlib/Logic/Relation.lean`):
  for a preorder `r` with `r a b → r a c → Join r b c`, `Join r` is an equivalence relation.
- `Relation.ReflTransGen.cases_head` (`Mathlib/Logic/Relation.lean`): a `→*`-reduct of `a` is `a`
  itself or a `→*`-reduct of a one-step reduct of `a`.
- `Relation.EqvGen`, `Quotient`, `IsStrictOrder`, `WellFounded.induction`.
- `FreeGroup.lift`, `FreeGroup.of` (`Mathlib/GroupTheory/FreeGroup/Basic.lean`),
  `MulEquiv.ulift`, and `FirstOrder.Language.HomClass.realize_term`
  (`Mathlib/ModelTheory/Semantics.lean`): a homomorphism of structures maps the value of a term
  under `v` to its value under the composite valuation.
- `Group.ofLeftAxioms` (`Mathlib/Algebra/Group/MinimalAxioms.lean`): a group from associativity,
  left identity and left inverse.

### From WellQuasiOrdersAndKruskal

Definitions copied verbatim into `Suggested.lean`, each in a small section with that roadmap's line
`variable {L : Language} {α : Type*}`:

- `Rewrites R` (§3.1), for `R : L.Term α → L.Term α → Prop`: the one-step rewrite relation, with
  constructors `root` (`R l r → Rewrites R (l.subst σ) (r.subst σ)`) and `arg` (a step inside
  argument `i` of `Term.func f ts`, via `Function.update ts i t`).
- `IsMonotoneTermRel r` and `IsStableTermRel r` (§3.1): monotonicity and stability of a relation on
  terms, as in 3.1.
- `LpoLT prec` (§4.1), for `prec : (Σ n, L.Functions n) → (Σ n, L.Functions n) → Prop`: the
  lexicographic path order, with constructors `arg`, `subterm`, `prec` and `lex` as in 3.1.

Theorems used in the route of 4.2, with their statements at that roadmap's head:

- `TauCetiRoadmap.WellQuasiOrdersAndKruskal.wellFounded_rewrites_of_lpoLT` (§4.5):

  ```lean
  theorem wellFounded_rewrites_of_lpoLT (R : L.Term α → L.Term α → Prop)
      (prec : (Σ n, L.Functions n) → (Σ n, L.Functions n) → Prop) (hprec : WellFounded prec)
      (hdec : ∀ l r, R l r → LpoLT prec r l) : WellFounded (flip (Rewrites R))
  ```

- `TauCetiRoadmap.WellQuasiOrdersAndKruskal.wellFounded_lpoLT` (§4.3), on which the route of §4.5
  rests:

  ```lean
  theorem wellFounded_lpoLT (prec : (Σ n, L.Functions n) → (Σ n, L.Functions n) → Prop)
      (hprec : WellFounded prec) : WellFounded (LpoLT (α := α) prec)
  ```

### From Tau Ceti

- `FirstOrder.Language.group`, with `TauCeti.Group.one_def`, `TauCeti.Group.inv_def`,
  `TauCeti.Group.mul_def` (`TauCeti/ModelTheory/Algebra/Group/Basic.lean`): the group signature and
  its term notation `1`, `t⁻¹`, `t * s`.
- `TauCeti.Group.structureOfGroup`, `TauCeti.Group.realize_one`, `TauCeti.Group.realize_inv`,
  `TauCeti.Group.realize_mul` (same file): the interpretation in a type with `1`, `⁻¹`, `*` and the
  values of terms built with them.
- `TauCeti.Group.mulOfStructure`, `TauCeti.Group.invOfStructure`, `TauCeti.Group.oneOfStructure`,
  `TauCeti.Group.structureOfGroup_ofStructure` (same file): the operations of a structure, and the
  structure they rebuild is the original one.
- `MonoidHom.groupLanguageHom` (same file): a group homomorphism as a homomorphism of the
  group-language structures.
- `FirstOrder.Language.Term.subst_subst` (`TauCeti/ModelTheory/Term/Substitution.lean`): two
  substitutions compose to one.
- `FirstOrder.Language.group.Term.realize_eq_lift`
  (`TauCeti/ModelTheory/Algebra/Group/TermWord.lean`):
  cited in the scope section only.

## References

- J. W. Klop, *Term rewriting systems: from Church–Rosser to Knuth–Bendix and beyond*, CWI report
  CS-R9013, 1990. https://ir.cwi.nl/pub/5737/5737.pdf
- J. W. Klop, *Term rewriting systems: a tutorial*, CWI note CS-N8701, 1987.
  https://ir.cwi.nl/pub/6129/6129D.pdf
- J. Endrullis, C. Kop, F. van Raamsdonk, *ISR 2026 basic track*, Part 6: termination by recursive
  path orders (slides, partially based on slides by A. Middeldorp).
  https://isr2026.cs.ru.nl/basic_slides_lpo.pdf
- D. E. Knuth, P. B. Bendix, *Simple word problems in universal algebras* (1970), G. Huet,
  *Confluent reductions* (J. ACM 27, 1980), and S. Kamin, J.-J. Lévy, the lexicographic path
  order (1980): cited through Klop and the ISR slides.
