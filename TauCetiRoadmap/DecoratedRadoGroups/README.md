# Roadmap: decorated Rado graphs and two-step nilpotent pro-`ℓ` groups

**Summary.** Koymans and Pagano prove that the maximal two-step nilpotent quotients of the
absolute Galois groups of `ℚ(√−11)`, `ℚ(√−19)`, `ℚ(√−43)`, `ℚ(√−67)` and `ℚ(√−163)` are isomorphic.
The arithmetic enters only at the end. Before it, their §§2–5 build a purely combinatorial and
group-theoretic description of a class of profinite groups, and this roadmap builds that part.

Fix a prime `ℓ`. A **decorated graph** is a countable set of vertices `Ω`, two of which,
`v_ℓ(1)` and `v_ℓ(2)`, have level `f = ∞` while every other vertex `v` has a level `f(v) ≥ 1` and a
unit `g(v)` of `ℤ/ℓ^{f(v)}`, together with a label `λ(v, w) ∈ ℤ/ℓ^{min(f(v), f(w))}` on every
ordered pair of distinct vertices other than the two infinite ones. The labels out of `v_ℓ(1)` are
fixed by `f` and `g` through an `ℓ`-adic logarithm, and the labels into the infinite vertices are
`0`. At `ℓ = 2` the labels also obey a reciprocity law modulo `2`. A decorated graph is **Rado** if
every finite configuration of labels around a new vertex is realized by some vertex, and **weakly
Rado** if this holds after scaling the labels out of the new vertex by a unit. The decorated
analogue of the theorem on the random graph holds: weakly Rado graphs are Rado after a rescaling,
any two countable Rado graphs are isomorphic by back-and-forth, and, when every level `n ≥ 1` is
taken by infinitely many vertices, a graph with independent uniform labels is Rado with probability
one, and the Rado graphs form a dense `G_δ` among all.

A **two-step nilpotent pro-`ℓ` group on `(Ω, f, g)`** is a pro-`ℓ` group `G` of nilpotency class at
most `2` with characters `π_v : G → ℤ/ℓ^{f(v)}` (to `ℤ_ℓ` at the infinite vertices) that together
identify `G^ab` with `∏_v ℤ/ℓ^{f(v)}`, and whose cup products `π_v ∪ π_w` in `H²` are as small as
the abelianization allows. Such a group is free on its abelianization: its commutator subgroup is
the profinite exterior square `∧²_prof G^ab`. The extension class of `G` is then recorded exactly by
a decorated graph, whose labels are the coefficients in `π_x ∪ π_y + λ(x, y) θ̃_y − λ(y, x) θ̃_x = 0`
for the extension classes `θ̃_v` attached to `g`. The headline theorems are that the graph
determines the group, that **two weakly Rado groups are isomorphic as topological groups** (KP
Thms. 4.13 and 5.8), and that the kernel of `π_{v_ℓ(1)}` is preserved by every automorphism (KP
Props. 4.14 and 5.9). Labels are indexed so that they do not depend on an order of `Ω`; with the
paper's order-dependent labels the proof that isomorphic graphs give isomorphic groups does not go
through (5.6).

The roadmap builds on ProfiniteCohomology, which supplies continuous cochains and `H²` on the
explicit model, the finite-quotient colimit, the five-term inflation–restriction sequence and
cup products; on Mathlib's model theory, whose `IsExtensionPair` and `equiv_between_cg` carry the
back-and-forth; on Mathlib's product measures; and on Tau Ceti's pro-`ℓ` groups. It sits beside
RandomGraphs, which owns the undecorated Rado graph and random graphs on `ℕ`; the decorated and
reciprocity graphs and their random labelings are owned here.

Layer 1 defines decorated graphs, scaling and the Rado conditions, and proves that weakly Rado
means Rado up to scaling. Layer 2 encodes decorated graphs in a countable relational language and
proves uniqueness and homogeneity of Rado graphs by Mathlib's back-and-forth. Layer 3 is the
probability: the product law of random labelings and the almost-sure and generic Rado property.
Layer 4 is the profinite exterior square and groups free on their abelianization, with no `ℓ`.
Layer 5 is the groups: the definition, the order-free labels, the model groups `Gr(Φ, ≤)`,
reconstruction from the graph, and the two headline theorems.

## Conventions

- **Source and numbering.** "KP" is Koymans–Pagano, *Two-step nilpotent extensions are not
  anabelian*, Math. Z. 306 (2024), art. 31, and its arXiv version arXiv:2301.10342v1. Locators are
  section and statement numbers ("KP Def. 2.1", "KP §4.1"), which are the same in both versions;
  their page numbers differ, and pages are not cited. Unnumbered passages are located by the nearest
  numbered statement or display. Footnote 2 is in the Math. Z. version only. Each section below
  states the repaired form where KP's statement needs repair, and says what was repaired.
- **The prime.** `ℓ` is a prime, `[Fact ℓ.Prime]`. Every definition is made once for all `ℓ`; the
  conditions special to `ℓ = 2` (KP §§3, 5) are guarded by `ℓ = 2`, and those special to odd `ℓ` by
  `ℓ ≠ 2 ∨ …`.
- **Levels.** `ℤ/ℓ^∞ := ℤ_ℓ` (`ℤ_[ℓ]`), and `f(v, w) := min(f(v), f(w))`. Finite levels are
  natural numbers `≥ 1`. A label or class with values in `ℤ/ℓ^n` is read in `ℤ/ℓ^m` for `m ≤ n` by
  reduction (`ZMod.cast`, `PadicInt.toZModPow`).
- **Vertices.** `Ω = Ω_fin ⊔ {v_ℓ(1), v_ℓ(2)}`. Lean statements take the type `V = Ω_fin` and the
  level `level : V → ℕ`; the infinite vertices are not elements of `V`, the labels out of them are
  the fields `labelOne` and `labelTwo`, and the labels into them, which are `0`, are not stored.
  The pair `{v_ℓ(1), v_ℓ(2)}` carries no label. The diagonal label `λ(v, v)` is stored and is `0`.
  "Countable" means countably infinite `Ω`, that is `[Countable V] [Infinite V]` where it matters.
- **Logarithm.** `q = ℓ` for odd `ℓ` and `q = 4` for `ℓ = 2`. A logarithm normalization
  (`LogNormalization ℓ`) is an isomorphism `log_ℓ : 1 + qℤ_ℓ ≅ ℤ_ℓ` of the multiplicative group of
  principal units onto `ℤ_ℓ`, fixed once and for all; it is automatically continuous and
  `ℤ_ℓ`-linear, and maps `1 + qℓ^n ℤ_ℓ` onto `ℓ^n ℤ_ℓ`. Every object of the roadmap is relative to
  one normalization, and every theorem holds for each. The label prescribed from `v_ℓ(1)` to a
  vertex with `f = n`, `g = α` is `logLabel n α = log_ℓ(1 + α ℓ^n) mod ℓ^n`, which depends on `α` only
  modulo `ℓ` (modulo `4` if `ℓ = 2`), and is used only for `ℓ` odd or `n ≥ 2`. Normalizations exist
  (`LogNormalization.nonempty`): the `ℓ`-adic logarithm maps `1 + qℤ_ℓ` isomorphically onto `qℤ_ℓ`,
  so `x ↦ log(x)/q` is one. For it, `log(4)/3` is a unit of `ℤ₃`, since `log(4) = log(1 + 3)` has
  valuation exactly `1`; this is the value used in the Checks of 1.1.
- **Order-free labels.** Labels are indexed by ordered pairs of distinct vertices and are defined
  from a group by a relation symmetric under exchanging the two vertices (5.3). KP fixes a
  well-ordering of `Ω` with `v_ℓ(1) < v_ℓ(2)` minimal and labels `λ^KP`; for `v < w` the two are
  related by `λ(v, w) = λ^KP(v, w)` and `λ(w, v) = −λ^KP(w, v)`. Galois labels in the arithmetic
  application read `λ(x, y) = π_x(Frob_y)` in this convention. Orders of `Ω` appear only to name
  the coordinates of `∧²_prof` and of the model groups (4.6, 5.5–5.6).
- **Cochains.** Coefficients carry the trivial action. A function `c : G × G → M` is a **continuous
  coboundary** (`IsContCoboundary`) if `c(g, h) = φ(g) + φ(h) − φ(gh)` for a continuous
  `φ : G → M`; this is Mathlib's `groupCohomology.d₁₂` sign, and a continuous `2`-cocycle is one
  exactly when its class in Tau Ceti's explicit `TauCeti.ContCohomology.H2 G M` vanishes. For
  characters `a : G → ℤ/ℓ^m`, `b : G → ℤ/ℓ^n`, the cup cochain `a ∪ b` is `(g, h) ↦ a(g) b(h)` in
  `ℤ/ℓ^{min(m, n)}`, the `(1, 1)` shape `TauCeti.ContCohomology.explicitCup11` for the
  multiplication pairing. The group law of the model groups is `μ'' = μ + μ' + θ(ρ, ρ')` (KP
  (4.3)), so its coordinate projections `φ` satisfy `θ = −d¹φ`; the sign matters only for the
  change of order in 5.6.
- **Groups.** Profinite groups carry `[Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [TotallyDisconnectedSpace G]`. Characters are `G →ₜ* Multiplicative (ZMod n)`
  and `G →ₜ* Multiplicative ℤ_[ℓ]`. `[G, G]` is the closed commutator subgroup
  `(commutator G).topologicalClosure`, `G^ab` is Mathlib's `TopologicalAbelianization G`, class at
  most `2` is `commutator G ≤ Subgroup.center G`, and pro-`ℓ` is Tau Ceti's `TauCeti.IsProP ℓ G`.
  Isomorphisms of topological groups are `G ≃ₜ* G'`.

## Layer 1: decorated graphs

### 1.1 Decorated graphs and their isomorphisms

[KP Defs. 2.1, 3.1]. `DecoratedGraph ℓ L V level`: the units `gen v = g(v)`, the labels
`label v w`, `labelOne w = λ(v_ℓ(1), w)`, `labelTwo w = λ(v_ℓ(2), w)`, with `level v ≥ 1`, diagonal
`0`, and the axioms

- `λ(v_ℓ(1), w) = logLabel (f(w)) (g(w))` for every `w` if `ℓ` is odd, and for `f(w) ≥ 2` if
  `ℓ = 2`; for `ℓ = 2` and `f(w) = 1` the label `λ(v₂(1), w) ∈ ℤ/2` is free;
- for `ℓ = 2`: `λ(v₂(2), w)` is odd exactly when `f(w) = 1`.

An isomorphism (`DecoratedGraph.Iso`) is a bijection of finite vertices preserving `f`, `g` and
all labels, those out of `v_ℓ(1)` and `v_ℓ(2)` included. Identity, composition and inverse;
isomorphism is an equivalence relation. KP's isomorphisms are bijections of `Ω` and may exchange
`v_ℓ(1)` and `v_ℓ(2)`; between Rado graphs they cannot (2.4), so the two notions have the same
isomorphism classes of Rado graphs.

KP Def. 3.1 says "in the same way as Definition 3.1"; it means Definition 2.1.

*Needs:* Mathlib `ZMod`, `PadicInt.toZModPow`.

**Checks.**

- `ℓ = 3`, `f(w) = 1`, `g(w) = 1`: `λ(v₃(1), w) = log₃(4) mod 3`, which is nonzero since `4 ∉ 1 + 9ℤ₃`.
  In general `λ(v_ℓ(1), w)` has valuation exactly `f(w) − 1` for odd `ℓ`, and `f(w) − 2` for `ℓ = 2`,
  `f(w) ≥ 2`; it is never a unit when `f(w) ≥ 2` (when `f(w) ≥ 3` at `ℓ = 2`).
- `ℓ = 2`, `f(w) = 1`: both values of `λ(v₂(1), w)` are allowed, while `λ(v₂(2), w)` must be `1`.

### 1.2 Reciprocity graphs

[KP Def. 3.2]. `IsReciprocity`: `λ(v, w) ≡ λ(w, v) + λ(v₂(2), v) λ(v₂(2), w) mod 2` for all distinct
finite `v, w`. The printed definition quantifies over all `v, w ∈ Ω_fin`; at `v = w` with
`f(v) = 1` it would read `0 ≡ 1`, so distinctness is part of the definition. By 1.1 the condition
reads `λ(v, w) + λ(w, v) ≡ [f(v) = f(w) = 1] mod 2`. The condition is imposed only at `ℓ = 2`.

*Needs:* 1.1.

**Checks.**

- Two vertices with `f = 1` and `λ(v, w) = λ(w, v) = 0` violate the law; with `f(v) = 2` instead it
  holds.

### 1.3 Scaling

[KP §2, before Def. 2.3]. For `γ ∈ ∏_{v ∈ Ω_fin} (ℤ/ℓ^{f(v)})^×`, `Φ.scale γ` multiplies every label
`λ(v, w)` with finite source `v` by `γ_v`; labels out of `v_ℓ(1)`, `v_ℓ(2)` are unchanged. It is an
action of the product group, and it preserves the axioms of 1.1. At `ℓ = 2` it also preserves the
reciprocity law, since units of `ℤ/2^m` are odd (`IsReciprocity.scale`, with the hypothesis
`ℓ = 2`). At odd `ℓ` the law is neither imposed nor preserved: at `ℓ = 3`, two vertices of level `1`
with `λ(v, w) = λ(w, v) = 1` and `λ(v₃(2), ·) = 0` satisfy it, and scaling by `γ_v = −1` breaks it.

*Needs:* 1.1, 1.2.

### 1.4 Requests and the Rado conditions

[KP Defs. 2.2–2.4, 3.3–3.5]. A request over a finite `S ⊆ Ω_fin` (`Request Φ S`) is the data of a
new vertex `v`: `n = f(v) ≥ 1`, `α = g(v)`, `λ(v_ℓ(1), v)`, `λ(v_ℓ(2), v)` and `λ(v, s)`, `λ(s, v)` for
`s ∈ S`, subject to the conditions that keep `Φ` a decorated (reciprocity) graph after adding `v`:

- `λ(v_ℓ(1), v) = logLabel n α` for `ℓ` odd or `n ≥ 2`;
- for `ℓ = 2`: `λ(v₂(2), v)` is odd exactly when `n = 1`, and
  `λ(v, s) ≡ λ(s, v) + λ(v₂(2), s) λ(v₂(2), v) mod 2` for every `s ∈ S`.

The labels from `v` into `v_ℓ(1)`, `v_ℓ(2)` are `0` and are not part of the request. A vertex
`v ∉ S` realizes the request up to `γ ∈ (ℤ/ℓ^n)^×` if it has the prescribed `f`, `g`, the
prescribed labels from `v_ℓ(1)`, `v_ℓ(2)` and from `S`, and `λ(v, s) = γ · (prescribed)` for
`s ∈ S`. Then `Φ` is

- **Rado** (`IsRado`) if every request is realized with `γ = 1`;
- **weakly Rado** (`IsWeaklyRado`) if every request is realized up to some `γ`;
- **Rado up to scaling** (`IsRadoUpToScaling`) if some scaling of `Φ` is Rado;

and at `ℓ = 2` each of the three includes `IsReciprocity`. This is KP's definitions with KP's
finite set `S ∪ {v_ℓ(1), v_ℓ(2)}`, read in two places. KP Def. 3.3 states the requirement
`λ(v, s) ≡ λ(s, v) + λ(v₂(2), s) λ(v₂(2), v)` with `λ(v₂(2), v)`, which refers to the vertex being
requested; it is read with the requested value `λ_{v₂(2)}(2)`. KP Def. 3.3 also places the vanishing
of the labels into `v₂(1)`, `v₂(2)` under "if `n ≥ 2`"; it is required for every `n`, since no vertex
has a nonzero label into an infinite vertex and the printed condition would leave no Rado graph.

*Needs:* 1.1–1.3.

**Checks.**

- A Rado graph is weakly Rado and Rado up to scaling (`γ = 1`).
- A graph in which `λ(v, s) = 0` for all distinct finite `v, s` is not weakly Rado: the request
  with `S = {s}` and `λ(v, s) = 1` cannot be met even up to a unit.
- The incoming labels are not scaled in the weak condition: a graph in which every vertex `v`
  with `f(v) = 1` has `λ(s, v) = 0` for a fixed `s` is not weakly Rado, whatever its outgoing
  labels.

### 1.5 Weakly Rado is Rado up to scaling

[KP Props. 2.5, 3.7]. For countable `Ω`, `Φ` is weakly Rado if and only if it is Rado up to scaling
(`isRadoUpToScaling_iff_isWeaklyRado`).

Proof, with KP's Step 2 repaired. A weakly Rado graph realizes each request by infinitely many
vertices (if `T` were the finite set of realizers, a request over `S ∪ T` extending the given one
has a realizer outside `T`); the extension is admissible because the reciprocity condition of 1.4
can be met for any new `s`. The set `C` of all requests over all finite `S` is countable;
enumerate it as `c_1, c_2, …` with sets `S_1, S_2, …`. Choose `r(c_k)` and `γ_{r(c_k)}` by induction:
`r(c_k)` is a vertex outside the finite set `S_1 ∪ ⋯ ∪ S_k ∪ {r(c_1), …, r(c_{k−1})}` realizing, up to a
unit `γ`, the request `c_k′` obtained from `c_k` by replacing each prescribed incoming label
`λ(s, v)` by `γ_s⁻¹ λ(s, v)`, and `γ_{r(c_k)} := γ⁻¹`. Here `γ_s` is already fixed for every
`s ∈ S_k`: either `s = r(c_j)` for some `j < k`, or `s` is never chosen later, because later choices
avoid `S_k`; vertices never chosen get `γ_s = 1`. The request `c_k′` is admissible, since
multiplication by a unit does not change parity. In `Φ.scale γ` the vertex `r(c_k)` then realizes
`c_k` exactly: outgoing labels become `γ_{r(c_k)} γ · (prescribed) = (prescribed)` and incoming
labels `γ_s · γ_s⁻¹ λ(s, v)`. KP's Step 2 omits the correction of the incoming labels, which the
scaling also multiplies, and concludes "weakly Rado" where "Rado" is meant.

*Needs:* 1.4.

## Layer 2: back-and-forth

### 2.1 The relational encoding

`language ℓ` is the countable relational language with unary symbols `f(v) = n`,
`f(v) = n ∧ g(v) = a`, `f(v) = n ∧ λ(v_ℓ(1), v) = a`, `f(v) = n ∧ λ(v_ℓ(2), v) = a` and binary
symbols `min(f(v), f(w)) = n ∧ λ(v, w) = a`, for `n ≥ 1` and `a ∈ ℤ/ℓ^n`. `DecoratedGraph.toStructure`
makes the finite vertices a `language ℓ`-structure. Bridge: `Φ` and `Ψ` are isomorphic exactly
when the encoded structures are equivalent (`nonempty_iso_iff`), by the same underlying bijection;
finite partial isomorphisms of decorated graphs (bijections between finite sets of vertices
preserving all data among them) are the elements of Mathlib's `FGEquiv`, since every finite subset
is a substructure. The decorated graph is the native object: definitions and theorems of
Layers 1, 3 and 5 are stated for `DecoratedGraph`, and the encoding serves Layer 2.

*Needs:* 1.1; Mathlib `FirstOrder.Language`, `Language.Equiv`, `FGEquiv`.

**Checks.**

- The language is countable and has no function or constant symbols, so finitely generated
  substructures are finite sets of vertices.
- On a graph with two finite vertices of different levels, the exchange of the two is not an
  equivalence of the encoded structures: it fails the unary symbol `f(v) = n`.

### 2.2 Rado as an extension pair

`Φ` is Rado exactly when it satisfies the reciprocity law at `ℓ = 2` and, for every finite decorated
(reciprocity) graph `Ψ`, the pair `(Ψ, Φ)` is an extension pair in Mathlib's sense
(`isRado_iff_isExtensionPair`). A request over `S` is the one-point extension of the finite graph
induced on `S`, and conversely the data of a new point over a partial isomorphism is a request.
The same argument gives the extension pair `(Ψ, Φ)` for every decorated (reciprocity) graph `Ψ`,
finite or not, when `Φ` is Rado (`isExtensionPair_of_isRado`): the language is relational, so a
finitely generated partial equivalence has finite domain, and a new point of `Ψ` over it is a
request over its finite image in `Φ`.

*Needs:* 1.4, 2.1; Mathlib `FirstOrder.Language.IsExtensionPair`.

### 2.3 Uniqueness and homogeneity

[KP Thms. 2.6, 3.8]. Two countable Rado graphs `Φ`, `Ψ` are isomorphic (`nonempty_iso_of_isRado`),
from Mathlib's `equiv_between_cg` started at the empty partial isomorphism, whose two hypotheses,
that `(Φ, Ψ)` and `(Ψ, Φ)` are extension pairs, are `isExtensionPair_of_isRado` applied both ways
(2.2); countable relational structures are countably generated; levels and units
may be given on different vertex types. In a countable Rado graph every finite partial isomorphism
extends to an automorphism (`exists_equiv_extending_of_isRado`).

*Needs:* 2.1, 2.2; Mathlib `FirstOrder.Language.equiv_between_cg`.

**Checks.**

- In a Rado graph at `ℓ` odd there are two vertices `v ≠ w` with `f(v) = f(w)`, `g(v) = g(w)`,
  `λ(v, w) = λ(w, v)` and `λ(v_ℓ(2), v) = λ(v_ℓ(2), w)` (realize them by two requests), and then an
  automorphism exchanging them. This automorphism is used in the Checks of 5.6.

### 2.4 First consequences

In a Rado graph every fibre `{v : f(v) = n}`, `n ≥ 1`, is infinite (`infinite_setOf_level_eq`), each
request has infinitely many realizers, and (KP Rem. 2.7) the labels out of `v_ℓ(2)` differ from those
out of `v_ℓ(1)` at some vertex `w` at which the latter are forced, that is with `ℓ` odd or
`f(w) ≥ 2` (`exists_labelTwo_ne_labelOne`): request a vertex with
`λ(v_ℓ(2), v) ≠ logLabel n α`, possible for every `n ≥ 1` at odd `ℓ` and for `n ≥ 2` at `ℓ = 2`.
Consequently a bijection of `Ω` preserving `f`, `g` and the labels between two Rado graphs fixes
`v_ℓ(1)` and `v_ℓ(2)`: exchanging them would carry the labels out of one to the labels out of the
other, so `λ(v_ℓ(2), w) = logLabel(f(w), g(w)) = λ(v_ℓ(1), w)` at every such `w`. At `ℓ = 2` a vertex of
level `1` does not serve, since `λ(v₂(1), w)` is free there.

*Needs:* 1.4, 2.3.

**Checks.**

- A decorated graph in which `f⁻¹(1)` is finite is not Rado, whatever its labels: take `S ⊇ f⁻¹(1)`.
  This is why KP Thms. 2.8 and 3.9 assume every fibre infinite.

## Layer 3: random decorated graphs

### 3.1 The law

[KP §2 before Thm. 2.8, and §3 before Thm. 3.9]. Fix `(Ω, f)` with all levels finite off the two
infinite vertices.

- **`ℓ` odd.** The free data are `g(v)`, `λ(v_ℓ(2), w)` and `λ(v, w)` for distinct finite `v, w`;
  the rest is determined (1.1). The coordinate space `∏ (ℤ/ℓ^{f(v)})^× × ∏ ℤ/ℓ^{f(w)} × ∏ ℤ/ℓ^{f(v,w)}`
  is a compact group, a product of finite discrete groups. `decoratedGraphLaw ℓ level` is
  Mathlib's `Measure.infinitePi` of the uniform measures `uniformOn univ` of the factors, and is the
  normalized Haar measure of that group (uniqueness of Haar measure, the product being translation
  invariant on cylinders). `ofCoords` is the decorated graph of a point. The Lean index type `Coord`
  also has the diagonal coordinates `label v v`, which `ofCoords` ignores; they change neither the
  law of the graph nor the Rado set beyond a product factor.
- **`ℓ = 2`.** The free data are `g(v)`, `λ(v₂(1), w)` for `f(w) = 1`, `λ(v₂(2), w)` and `λ(v, w)`; the
  reciprocity graphs are the coset, in the product group, of the closed subgroup `K` cut out by the
  homomorphism to `∏ 𝔽₂` sending the data to `λ(v, w) + λ(w, v) mod 2` on pairs of finite vertices and
  to `λ(v₂(2), w) mod 2` on `w`; the coset is the preimage of the indicator of `f(v) = f(w) = 1`,
  respectively of `f(w) = 1`. The law is the translate of the Haar measure of `K` to the coset,
  which does not depend on the translating point. Equivalently, for any total order of `Ω_fin`, it
  is the law under which all of the following are independent and uniform: `g(v)`; `λ(v₂(1), w)` for
  `f(w) = 1`; `λ(v₂(2), w)` among the values of the prescribed parity; for `v < w`, `λ(v, w)` among all
  values and `λ(w, v)` among the values of the parity that the reciprocity law prescribes. The
  equality of these two descriptions is part of this section.

KP §3, after (3.1), lists the free pairs as "`w ∉ {v₂(1), v₂(2)}` and `v ≠ v₂(1)` if `f(w) = 1`";
by KP Def. 3.1 the pair `(v₂(1), w)` is free exactly when `f(w) = 1`, so the condition is
`v ≠ v₂(1)` if `f(w) ≥ 2`.

*Needs:* 1.1, 1.2; Mathlib `Measure.infinitePi`, `ProbabilityTheory.uniformOn`,
`MeasureTheory.Measure.haar`.

**Checks.**

- `ℓ = 2`, two finite vertices of level `1`: `λ(v, w) + λ(w, v)` is odd almost surely, and
  `λ(v, w)` alone is uniform on `ℤ/2`.

### 3.2 Random decorated graphs are Rado

[KP Thms. 2.8, 3.9]. If `{v : f(v) = n}` is infinite for every `n ≥ 1`, a random decorated graph is
Rado almost surely (`ae_isRado`), and hence two independent random decorated graphs on `(Ω, f)` are
isomorphic almost surely (2.3). Proof: the requests form a countable set; for a fixed request the
events "`v` realizes it", for the infinitely many `v` of the right level outside `S`, are independent
(they involve disjoint coordinates) and each has the same positive probability, so the request
fails with probability `0`. At `ℓ = 2` the reciprocity conditions of the request are exactly the
parity constraints of the law, so each realizing event still has positive probability.

The undecorated statement, `Pr(G(ℕ, p) ≅ R) = 1`, is RandomGraphs §9.1 (`ae_isomorphic_rado`).

*Needs:* 2.3, 2.4, 3.1.

### 3.3 Rado labelings are generic

Under the hypothesis of 3.2, the Rado points form a dense `G_δ` subset of the coordinate space of
3.1, for `ℓ` odd in the product space and for `ℓ = 2` in the coset (`isGδ_dense_setOf_isRado`): for
each request the set of points where it is realized is open (a union of cylinders) and dense
(any cylinder fixes finitely many coordinates and leaves a vertex of each level free), and the
requests are countable, so Baire's theorem applies to the compact Hausdorff space.

The undecorated counterpart, that the isomorphism class of the Rado graph among codes of graphs
on `ℕ` is `G_δ`, is CountableStructureSpaces, Worked examples, item 4.

*Needs:* 1.4, 3.1; Mathlib `dense_iInter_of_isOpen`.

**Checks.**

- Without the hypothesis of 3.2 the Rado set is empty (2.4), so it is not dense.

## Layer 4: the profinite exterior square

`A` and `B` are profinite abelian groups, `B` finite and discrete where stated; the prime `ℓ`
enters only in examples and in 4.6.

### 4.1 The finite case

For an abelian group `A`, `∧²A` is Mathlib's `⋀[ℤ]^2 A`, with the universal alternating map. For
abelian `A` and `B` with trivial action, the split exact sequence of KP (4.1)

```
0 → Ext¹(A, B) → H²(A, B) → Hom(∧²A, B) → 0
```

is not proved here. It is CohomologyOfGroups §5.2 (the cohomological universal coefficient
sequence, `k = ℤ`, `n = 2`, `G = A`), with `H₁(A, ℤ) = A` and with `H₂(A, ℤ) ≅ ∧²A` from
InductionRestrictionPartII RS.6.8, which sends `a ∧ b` to the class of `[a|b] − [b|a]`. It is
transported to Tau Ceti's explicit `H²` for discrete `A` by ProfiniteCohomology §3.1
(`TauCeti.ContCohomology.explicitH2IsoGroupCohomology`). This section's own content is the reading
of the sequence on explicit cocycles: `Ext¹(A, B)` is the subgroup of classes of symmetric cocycles,
the classes of abelian extensions, and the second map sends the class of a cocycle `c` to the
alternating map `a ∧ b ↦ c(a, b) − c(b, a)`, the commutator `[ã, b̃]` computed in the extension.
The second is the evaluation of `c` on the cycle `[a|b] − [b|a]`. The first follows from it:
coboundaries are symmetric for abelian `A`, so the kernel of the second map is the set of classes
of symmetric cocycles, and these are the classes of abelian extensions. For `A = ℤ/m × ℤ/n` and `B = ℤ/k` with `k ∣ gcd(m, n)`,
`H²(A, B)` is generated by the reductions of the two classes `θ` of the factors (the Ext part) and
the cup class `π₁ ∪ π₂` (whose image is the determinant). With `B = ℚ/ℤ`, discrete, `Ext¹` vanishes
and `H²(A, ℚ/ℤ) ≅ Hom(∧²A, ℚ/ℤ)` (KP (4.2)).

*Needs:* CohomologyOfGroups §5.2; InductionRestrictionPartII RS.6.8; ProfiniteCohomology §2.1, §3.1;
Mathlib `exteriorPower`.

**Checks.**

- `A = ℤ/2 × ℤ/2`, `B = ℤ/2`: `|H²(A, B)| = 8 = |Ext¹| · |Hom(∧²A, B)| = 4 · 2`.
- `A = ℤ/4`, `B = ℤ/4`: `∧²A = 0` and `H²(A, B) = Ext¹ ≅ ℤ/4`, generated by the class of `ℤ/16`.

### 4.2 The profinite exterior square

[KP §4.1, Prop. 4.3]. `∧²_prof A := lim_U ∧²(A/U)` over the open subgroups `U`, with
`b(a₁, a₂) = a₁ ∧ a₂`, a profinite abelian group. The pure wedges generate it topologically. KP
Prop. 4.3: every continuous alternating map from `A × A` (Mathlib's `A [⋀^Fin 2]→L[ℤ] B`) to a
profinite abelian group factors uniquely
through `b` by a continuous homomorphism (`IsProfiniteExteriorSquare`,
`exists_isProfiniteExteriorSquare`); the finite discrete case first, by uniform continuity of `b`,
then the limit over open subgroups of the target. Functoriality: a continuous homomorphism
`A₁ → A₂` induces `∧²_prof A₁ → ∧²_prof A₂`, with identity and composition laws. For `A` finite,
`∧²_prof A = ∧²A`.

*Needs:* 4.1; Mathlib `exteriorPower`, `OpenAddSubgroup`, `ContinuousAlternatingMap`.

**Checks.**

- `A = ℤ_ℓ`: `∧²_prof ℤ_ℓ = lim ∧²(ℤ/ℓ^n) = 0`, while the abstract `⋀[ℤ]^2 ℤ_ℓ` is not `0`:
  tensored with `ℚ` it is `⋀[ℚ]^2 ℚ_ℓ`, and `ℚ_ℓ` has uncountable dimension over `ℚ`. The limit is
  needed.
- `A = ℤ_ℓ²`: `∧²_prof A ≅ ℤ_ℓ`, by the determinant.

### 4.3 The profinite universal coefficient sequence

For profinite abelian `A` and finite discrete `B`, the split exact sequence
`0 → Ext¹(A, B) → H²(A, B) → Hom_cont(∧²_prof A, B) → 0`, the colimit of 4.1 over the finite
quotients (ProfiniteCohomology §4.2), with `Ext¹` the classes of symmetric continuous cocycles. With
`B = ℚ/ℤ` discrete: `H²(A, ℚ/ℤ) ≅ Hom_cont(∧²_prof A, ℚ/ℤ)`, naturally in `A`; this is KP's
`e_A : ∧²_prof A ≅ H²(A, ℚ/ℤ)^∨`, read on the dual side.

Profinite coefficients, in the one case 5.2 uses: for `A = ℤ_ℓ²` with coordinates `π₁, π₂`,
`H²(A, ℤ_ℓ)` (continuous cochains, `ℤ_ℓ` with its topology) is free of rank one over `ℤ_ℓ`,
generated by the class of the cup cochain `π₁ ∪ π₂`, and the only class of a symmetric cocycle is
`0`. This does not follow from ProfiniteCohomology §4.2, which is for discrete coefficients, and is
proved here. Route:

1. At finite level, `H²(A, ℤ/ℓ^n) ≅ ℤ/ℓ^n`, generated by the reduction of `π₁ ∪ π₂`: by the first
   paragraph, `Hom_cont(∧²_prof A, ℤ/ℓ^n) ≅ ℤ/ℓ^n` (4.2, Checks), and the `Ext¹` term, the colimit of
   `Ext¹((ℤ/ℓ^m)², ℤ/ℓ^n)` along the inflations, vanishes, since inflation from `ℤ/ℓ^m` to
   `ℤ/ℓ^{m+n}` is multiplication by `ℓ^n` on `Ext¹(·, ℤ/ℓ^n) ≅ ℤ/ℓ^n`.
2. Continuous cochains into `ℤ_ℓ` are the compatible families of continuous cochains into the
   `ℤ/ℓ^n`. Let `c` be a continuous cocycle into `ℤ_ℓ`. Its reductions have classes
   `a_n (π₁ ∪ π₂)` with `a_{n+1} ≡ a_n mod ℓ^n`; put `a = lim a_n ∈ ℤ_ℓ`. Every reduction of
   `c' = c − a (π₁ ∪ π₂)` is a coboundary `dφ_n`. The set of such `φ_n` is a coset of
   `Hom_cont(A, ℤ/ℓ^n)`, which is finite. These nonempty finite sets form an inverse system under
   reduction, so its limit is nonempty, and a compatible family `(φ_n)` is a continuous `φ` with
   `dφ = c'`.
3. The coefficient `a` is unique, since the antisymmetrization of `a (π₁ ∪ π₂)` is `a` times the
   determinant, nonzero for `a ≠ 0`. The same computation shows that a symmetric cocycle has `a = 0`.

*Needs:* 4.1, 4.2; ProfiniteCohomology §2.1, §4.2; Mathlib `PadicInt.toZModPow`.

### 4.4 The commutator map

[KP §4.1, Prop. 4.4]. For a profinite group `G` of class at most `2`, lifting and taking commutators
is a continuous alternating map `G^ab × G^ab → [G, G]`, hence (4.2) a continuous surjection
`ν_G : ∧²_prof G^ab ↠ [G, G]`, natural in `G`; surjective because the commutators generate `[G, G]`
topologically. KP Prop. 4.4: if inflation `H²(G^ab, ℚ/ℤ) → H²(G, ℚ/ℤ)` is zero, then `ν_G` is an
isomorphism. Proof by the five-term sequence for `N = [G, G]`, central: restriction
`H¹(G, ℚ/ℤ) → H¹(N, ℚ/ℤ)` is zero, so transgression embeds `Hom_cont(N, ℚ/ℤ)` into `H²(G^ab, ℚ/ℤ)` with
image the kernel of inflation, and through 4.3 this embedding is the dual of `ν_G`. The same
argument gives the converse: for `G` of class at most `2`, `ν_G` is an isomorphism exactly when
inflation `H²(G^ab, ℚ/ℤ) → H²(G, ℚ/ℤ)` is zero.

*Needs:* 4.2, 4.3; ProfiniteCohomology §5.5; Mathlib `TopologicalAbelianization`.

**Checks.**

- `G` abelian: `ν_G = 0`, an isomorphism exactly when `∧²_prof G = 0`: so for `G = ℤ_ℓ` it is, and
  for `G = (ℤ/ℓ)²` it is not.
- The Heisenberg group of order `ℓ³`: `G^ab = (ℤ/ℓ)²`, `[G, G] = ℤ/ℓ` and `ν_G` is an isomorphism.

### 4.5 Groups free on their abelianization

[KP §4.1 before Prop. 4.5, Prop. 4.5]. A profinite group is **free on its abelianization**
(`IsFreeOnAbelianization`) if inflation `H²(G^ab, ℚ/ℤ) → H²(G, ℚ/ℤ)` is zero, stated on locally
constant cochains with values in `ℚ/ℤ = AddCircle (1 : ℚ)`. KP Prop. 4.5: a continuous homomorphism
between profinite groups of class at most `2`, both free on their abelianization, that induces an
isomorphism of abelianizations is an isomorphism of topological groups
(`bijective_of_isFreeOnAbelianization`; a continuous bijection of compact Hausdorff groups is a
homeomorphism). By naturality of `ν` and 4.4 it is an isomorphism on `[G, G]`, then on `G`.

*Needs:* 4.4.

**Checks.**

- `ℤ_ℓ` and the Heisenberg group of order `ℓ³` are free on their abelianization (4.4, Checks);
  `(ℤ/ℓ)²` is not.
- The projection of the Heisenberg group of order `ℓ³` onto its abelianization `(ℤ/ℓ)²` induces an
  isomorphism of abelianizations and is not injective: the target is not free on its
  abelianization, so the hypothesis on the target cannot be dropped.

### 4.6 The exterior square of a product of cyclic groups

[KP Prop. 4.6]. For a totally ordered set `(Ω, ≤)` and `f : Ω → ℕ_{≥1} ∪ {∞}`, with
`A = ∏_v ℤ/ℓ^{f(v)}`, the maps `ψ(v, w) : ∧²_prof A → ℤ/ℓ^{f(v,w)}`, `v < w`, induced by the determinant
of the `(v, w)` coordinates, give an isomorphism `∧²_prof A ≅ ∏_{v<w} ℤ/ℓ^{f(v,w)}`. Changing the
order of a pair changes the sign of its coordinate.

*Needs:* 4.2.

**Checks.**

- `Ω = {v, w}`, `f(v) = 1`, `f(w) = 2`: `∧²_prof A ≅ ℤ/ℓ`, generated by `e_v ∧ e_w`.

## Layer 5: two-step nilpotent pro-`ℓ` groups

### 5.1 Cochain conventions

For a unit `γ` of `ℤ/ℓ^n`, `θ_γ(x, y) = γ⁻¹ · [x̄ + ȳ ≥ ℓ^n]` on `ℤ/ℓ^n`, with `x̄, ȳ ∈ [0, ℓ^n)` the
representatives (`theta`): a normalized `2`-cocycle whose class is the extension
`0 → ℤ/ℓ^n → ℤ/ℓ^{2n} → ℤ/ℓ^n → 0` in which `ℓ^n γ` times a lift of `1` is `1`, KP's `θ_v` for
`γ = g(v)`, `n = f(v)`. It is symmetric, so its class lies in `Ext¹`. For a vertex `v`, `θ̃_v` is the
cochain `(g, h) ↦ θ_{g(v)}(π_v(g), π_v(h))` on `G`, and `θ̃_v = 0` for the infinite vertices (KP's
convention after Rem. 4.2). `π_x ∪ π_y` is the cup cochain of the Conventions.

*Needs:* ProfiniteCohomology §2.1, §8.1.

**Checks.**

- `ℓ = 3`, `n = 1`, `γ = 1`: `θ(1, 2) = θ(2, 2) = 1`, `θ(1, 1) = 0`; the sum of `θ(k, 1)` over the three
  steps `0 → 1 → 2 → 0` is `1`, so `ℓ^n` times a lift of `1` is `γ⁻¹ = 1`.
- `γ = −1` gives the class `−[θ_1]`, which is different from `[θ_1]` for `ℓ^n > 2`.

### 5.2 Groups on `(Ω, f, g)`

[KP Defs. 4.1, 5.1, Rem. 4.2]. `TwoNilpotentGroupOn L level gen G`: finite levels `f(v) ≥ 1`
(the field `level_pos`; a vertex of level `0` would admit no decorated graph), characters
`π_{v_ℓ(1)}, π_{v_ℓ(2)} : G → ℤ_ℓ` and `π_v : G → ℤ/ℓ^{f(v)}` with

- (C1) `G` pro-`ℓ` of class at most `2`;
- (C2) `π_• : G → ℤ_ℓ² × ∏_v ℤ/ℓ^{f(v)}` surjective with kernel `[G, G]`;
- (C3) for every pair `x ≠ y` of vertices, `π_x ∪ π_y` lies in the span of `θ̃_x, θ̃_y` in
  `H²(G, ℤ/ℓ^{f(x,y)})`; for `{v_ℓ(1), v_ℓ(2)}` this says `π_{v_ℓ(1)} ∪ π_{v_ℓ(2)} = 0` in `H²(G, ℤ_ℓ)` with
  profinite coefficients (KP Rem. 4.2);
- (C4) `π_{v_ℓ(1)} ∪ π_v + logLabel(f(v), g(v)) θ̃_v = 0` in `H²(G, ℤ/ℓ^{f(v)})`, for every `v` if `ℓ` is
  odd and for `f(v) ≥ 2` if `ℓ = 2`; and at `ℓ = 2`, `π_{v₂(2)} ∪ π_v mod 2` vanishes in `H²(G, ℤ/2)`
  exactly when `f(v) ≥ 2` (KP Def. 5.1).

KP's printed (C3) asks that the images of `H²(ℤ/ℓ^{f(x)} × ℤ/ℓ^{f(y)}, ℤ/ℓ^{f(x,y)})` and of its
`Ext¹` part under inflation coincide; it is equivalent to the form above (part of this section), because
the first is generated by the Ext part and the cup class (4.1), and the Ext part by the reductions of
`θ_x, θ_y` (for `f = ∞`, `Ext¹(ℤ_ℓ, ·) = 0`). KP Rem. 4.2 fixes the convention that for the pair
`{v_ℓ(1), v_ℓ(2)}` both `H²` groups are taken with the profinite topology on the coefficients `ℤ_ℓ`,
and reads `H²(G, ℤ_ℓ)` as Baer classes of topological extensions. That continuous cochains compute
this group of extension classes is Tau Ceti's
`TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv` and is not restated. An isomorphism
`(φ, γ)` (`TwoNilpotentGroupOn.Iso`) is `φ : G ≃ₜ* G'` with a bijection `γ` of finite vertices
preserving `f`, `g`, fixing the infinite ones, and `π_v = π′_{γ(v)} ∘ φ`.

*Needs:* 4.1, 4.3, 4.4, 5.1; ProfiniteCohomology §2.1, §8.1; Tau Ceti `TauCeti.IsProP`,
`TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv`.

**Checks.**

- `θ̃_v` has order exactly `ℓ^{f(v)}` in `H²(G, ℤ/ℓ^{f(v)})`: `Ext¹(G^ab, B) → H²(G, B)` is injective, and
  by (C2) `π_v` is the projection onto a direct factor of `G^ab`.

### 5.3 Order-free labels and the graph of a group

[KP Props. 4.7, 5.2, repaired]. For profinite `G`, every `S` has exactly one decorated graph `Φ_S`
on `(Ω, f, g)`
(`IsGraph`, `existsUnique_isGraph`) with, for distinct finite `x, y`,
`π_x ∪ π_y + λ(x, y) θ̃_y − λ(y, x) θ̃_x = 0` in `H²(G, ℤ/ℓ^{f(x,y)})`, and
`π_{v_ℓ(i)} ∪ π_w + λ(v_ℓ(i), w) θ̃_w = 0`. The relation is invariant under exchanging `x` and `y`
(`π_y ∪ π_x = −π_x ∪ π_y` in `H²`), so no order of `Ω` enters. Existence is (C3); uniqueness is the
injectivity of inflation on `Ext¹` (5.2, Checks); the pair `{v_ℓ(1), v_ℓ(2)}` has no label (both `θ̃` vanish and KP's
uniqueness fails there); (C4) gives the axiom on `λ(v_ℓ(1), ·)`. At `ℓ = 2` the parity axiom on
`λ(v₂(2), w)` follows from the second half of (C4): reducing modulo `2`,
`π_{v₂(2)} ∪ π_w ≡ −λ(v₂(2), w) θ̃_w`, and `θ̃_w mod 2 ≠ 0`.

KP's labels depend on a well-ordering: for `v < w`, `π_v ∪ π_w + λ^KP(w, v) θ̃_v + λ^KP(v, w) θ̃_w = 0`,
and reversing the order of a pair negates both of its labels; the two conventions are related as in
the Conventions. Labels scale through their source vertex: replacing `π_v` by `γ_v π_v` replaces
`θ̃_v` by `γ_v θ̃_v`, hence `λ(v, w)` by `γ_v λ(v, w)` (5.8).

*Needs:* 1.1, 5.2.

**Checks.**

- Reversing the order of one pair negates both of its KP labels and fixes the order-free ones.
- `λ(v_ℓ(1), w)` is not a unit when `f(w) ≥ 2` (`f(w) ≥ 3` at `ℓ = 2`; Check of 1.1), so for such
  `w` a group in which `π_{v_ℓ(1)} ∪ π_w` generates `⟨θ̃_w⟩` violates (C4). At `ℓ = 2`, `f(w) = 2`
  the label is a unit and (C4) forces `π_{v₂(1)} ∪ π_w` to generate `⟨θ̃_w⟩`.

### 5.4 Free on the abelianization

[KP Props. 4.8, 5.3]. Every `S` is free on its abelianization (`isFreeOnAbelianization`): by 4.3 and
4.6 the image of inflation `H²(G^ab, ℚ/ℤ) → H²(G, ℚ/ℤ)` is generated by the classes `π_x ∪ π_y` read
in `ℚ/ℤ` through `ℤ/ℓ^m ⊂ ℚ/ℤ` (for the infinite pair, the reductions modulo every `ℓ^m`), which
vanish by (C3), the `θ̃` being inflated from `Ext¹`, which vanishes with coefficients `ℚ/ℤ`. With 4.4, 4.6
and (C2), `[G, G] ≅ ∏_{x<y} ℤ/ℓ^{f(x,y)}` for any total order of `Ω`.

*Needs:* 4.3, 4.4, 4.6, 5.2.

### 5.5 The model groups `Gr(Φ, ≤)`

[KP §4.2 before Prop. 4.9, Prop. 4.9]. For a decorated graph `Φ` and a total order `≤` of `Ω`, the
set `∏_{x<y} ℤ/ℓ^{f(x,y)} × ∏_x ℤ/ℓ^{f(x)}` of pairs `(μ, ρ)` with the product topology and the law
`(μ, ρ)(μ′, ρ′) = (μ + μ′ + θ(ρ, ρ′), ρ + ρ′)`, where for `x < y`

```
θ_{x,y}(ρ, ρ′) = ρ_x ρ′_y + λ(x, y) θ_y(ρ_y, ρ′_y) − λ(y, x) θ_x(ρ_x, ρ′_x)      (KP (4.3)),
```

with `θ_x = θ_{g(x)}`, `θ = 0` and labels `0` at the infinite vertices as in 5.1, and `ρ_x ρ′_y` in
`ℤ_ℓ` for the infinite pair. It is a profinite group, `π(Φ) : (μ, ρ) ↦ ρ`, and KP Prop. 4.9 (with its
`ℓ = 2` form): `Gr(Φ, ≤)` is a two-step nilpotent pro-`ℓ` group on `(Ω, f, g)` whose graph is `Φ`
(the coordinate projection `μ_{x,y}` is a cochain whose coboundary is `−θ_{x,y}`).

*Needs:* 1.1, 5.1–5.3.

**Checks.**

- `Gr(Φ, ≤)` has class exactly `2`: the commutator of lifts of `e_x` and `e_y` generates the `(x, y)`
  coordinate. Its abelianization is `∏ ℤ/ℓ^{f(x)}`.
- The pair `(0, 0)` is the identity, and `(μ, ρ)⁻¹ = (−μ − θ(ρ, −ρ), −ρ)`.

### 5.6 Change of order

For two total orders `≤, ≤′` of `Ω`, `Gr(Φ, ≤) ≅ Gr(Φ, ≤′)` over `(Ω, f, g)`: the identity on `ρ` and on
the coordinates of pairs ordered alike, and `μ_{x,y} ↦ ρ_x ρ_y − μ_{x,y}` on each pair whose order
flips. With the law of 5.5, `θ_{x,y}(ρ, ρ′) + θ_{y,x}(ρ, ρ′) = ρ_x ρ′_y + ρ_y ρ′_x`, which is
`(ρ ↦ ρ_x ρ_y)(ρ + ρ′) − ρ_x ρ_y − ρ′_x ρ′_y`; this is what makes the map a homomorphism. The sign
`+ρ_x ρ_y` belongs to the law `μ + μ′ + θ`; with `μ + μ′ − θ` it would be `−ρ_x ρ_y`.

*Needs:* 5.5.

**Checks.**

- For a graph automorphism `γ` exchanging two finite vertices `x, y` (2.3, Checks), the map that
  only permutes coordinates (KP's proof of Prop. 4.11) is not a homomorphism of `Gr(Φ, ≤)`: on the
  `(x, y)` coordinate it compares `ρ_x ρ′_y` with `ρ_y ρ′_x`. Composed with the change of order of the
  `(x, y)` pair it is.

### 5.7 The graph determines the group

[KP Thms. 4.10, 5.4, Props. 4.11, 5.5, repaired]. Every `S` is isomorphic to `Gr(Φ_S, ≤)` for every
total order `≤`: the cochains with coboundary `−θ_{x,y}` given by 5.3 assemble into a continuous
homomorphism `G → Gr(Φ_S, ≤)` inducing an isomorphism on abelianizations, an isomorphism by 4.5,
5.4 and 5.5. An isomorphism `γ : Φ → Φ′` of decorated graphs induces `Gr(Φ, ≤) ≅ Gr(Φ′, γ_*≤)` by
moving coordinates, which preserves `θ` because `γ` preserves labels, then `Gr(Φ′, γ_*≤) ≅ Gr(Φ′, ≤′)`
by 5.6. Hence isomorphic graphs give isomorphic groups (`nonempty_iso_of_iso`), for every graph
isomorphism and not only order-preserving ones. KP's proof of Prop. 4.11 moves coordinates without
5.6, which assumes that `γ` preserves the orders; the back-and-forth isomorphism of 2.3 does not.

*Needs:* 1.1, 4.5, 5.3–5.6.

### 5.8 Scaling and weakly Rado groups

[KP (4.4), Defs. 4.12, 5.6, 5.7]. For `γ ∈ ∏ (ℤ/ℓ^{f(v)})^×`, `γ · S` replaces each `π_v` by `γ_v π_v`;
it is again a group on the same `(Ω, f, g)` (`θ̃_v` becomes `γ_v θ̃_v`, so (C4) is multiplied by
`γ_v`; at `ℓ = 2` the parity of the second half of (C4) is unchanged), and its graph is `γ · Φ_S`
(`exists_scale`). `S` is **weakly Rado** (`TwoNilpotentGroupOn.IsWeaklyRado`) if `Φ_S` is; at
`ℓ = 2` this includes the reciprocity law, so a weakly Rado group at `2` is a reciprocity group in
KP's sense (Def. 5.6).

This is the roadmap's own definition, through the order-free labels, and 5.9 and 5.10 are proved
for it. KP's Defs. 4.12, 5.7 ask weak Rado of the labels `λ^KP` of a fixed well-ordering. For a
well-ordering of type `ω` the two notions agree: a request has infinitely many realizers (enlarge
`S` by those found), all but finitely many lie above `S`, and for those the translation of the
Conventions negates only outgoing labels, which the unit `γ` absorbs. For other well-orderings the
realizers of a request may lie on either side of the elements of `S`, and the roadmap claims no
equivalence. The arithmetic application verifies the order-free notion directly.

*Needs:* 1.3, 1.4, 5.3.

### 5.9 Weakly Rado groups are isomorphic

[KP Thms. 4.13, 5.8]. Two weakly Rado groups, on countable `(Ω, f, g)` and `(Ω′, f′, g′)`, are
isomorphic as topological groups (`nonempty_continuousMulEquiv`): scale each to a Rado graph (1.5,
5.8), whose graphs are isomorphic (2.3), so the scaled groups are isomorphic (5.7), and scaling does
not change `G`. No random graph is needed: 1.5 supplies a Rado graph from the hypothesis.

*Needs:* 1.5, 2.3, 5.7, 5.8.

### 5.10 The kernel of `π_{v_ℓ(1)}` is characteristic

[KP Props. 4.14, 5.9, with the proofs written out]. For weakly Rado `S`, every `α : G ≃ₜ* G` maps
`ker π_{v_ℓ(1)}` onto itself (`map_ker_χOne`).

Proof. Put `e = 1` for `ℓ` odd and `e = 2` for `ℓ = 2`, and call a continuous `χ : G → ℤ_ℓ`
**`P`-small** if `ℓ^e (χ ∪ π₀) = 0` in `H²(G, ℤ/ℓ^n)` for every `n` and every continuous
`π₀ : G → ℤ/ℓ^n`. The set of `P`-small characters is a `ℤ_ℓ`-submodule preserved by `Aut(G)`.

1. `π_{v_ℓ(1)}` is `P`-small. A continuous `π₀` is a finite combination of reductions of
   `π_{v_ℓ(1)}, π_{v_ℓ(2)}` and of homomorphisms `ℤ/ℓ^{f(v)} → ℤ/ℓ^n` composed with `π_v` (by (C2) and
   continuity). `π_{v_ℓ(1)} ∪ π_{v_ℓ(1)}` is the coboundary of `−binom(π_{v_ℓ(1)}, 2)`; `π_{v_ℓ(1)} ∪ π_{v_ℓ(2)} = 0`
   by (C3); and `π_{v_ℓ(1)} ∪ π_v = −logLabel · θ̃_v` has order dividing `ℓ^e`, since `logLabel` has
   valuation `f(v) − e` (Check of 1.1), and at `ℓ = 2` with `f(v) = 1` the group `H²(G, ℤ/2)` is killed
   by `2`.
2. For `α ∈ Aut(G)`, `π_{v_ℓ(1)} ∘ α = a π_{v_ℓ(1)} + b π_{v_ℓ(2)}` with `a, b ∈ ℤ_ℓ`: the kernel
   `ker(π_{v_ℓ(1)}, π_{v_ℓ(2)})/[G, G]` is topologically generated by torsion elements, which every
   continuous character to `ℤ_ℓ` kills (footnote 2 of KP's Math. Z. version, in the proof of
   Prop. 4.14: continuity is essential here).
3. So `b π_{v_ℓ(2)}` is `P`-small. If `b = ℓ^k u ≠ 0`, take `n > k + 2e − 1`, `n ≥ 2`, and, by weak Rado, a
   vertex `w` with `f(w) = n` and `λ(v_ℓ(2), w) = ℓ^{e−1}` (allowed: at `ℓ = 2`, `n ≥ 2` and `2` is even).
   The incoming label from `v_ℓ(2)` is prescribed exactly. Then
   `ℓ^e b (π_{v_ℓ(2)} ∪ π_w) = −u ℓ^{k+2e−1} θ̃_w ≠ 0`, as `θ̃_w` has order `ℓ^n` (5.2, Checks).
   Contradiction; so `b = 0`, `a` is a unit because `π_{v_ℓ(1)} ∘ α` is surjective, and
   `α⁻¹(ker π_{v_ℓ(1)}) = ker π_{v_ℓ(1)}`.

KP's proof of Prop. 4.14 ends "we readily reach a contradiction", and that of Prop. 5.9 is "identical
to the proof of Proposition 4.14". At `ℓ = 2` it is not identical: the property with `ℓ^1` in place of
`ℓ^e` fails for `π_{v₂(1)}` itself, and the exponent `e = 2` comes from the normalization of `log₂`.

*Needs:* 1.4, 5.2, 5.3, 5.8.

**Checks.**

- At `ℓ = 2`, a vertex `w` with `f(w) = 3` has `2 (π_{v₂(1)} ∪ π_w) = −2 logLabel · θ̃_w ≠ 0`, because
  `logLabel` has valuation `1` and `θ̃_w` order `8`: the characterization with `ℓ` in place of `ℓ^e` does
  not hold for `π_{v₂(1)}`.
- `H = ker(π_{v_ℓ(1)}, π_{v_ℓ(2)})` has discontinuous homomorphisms onto `ℤ_ℓ` (KP footnote 2,
  Math. Z.), so the continuity of `α` cannot be dropped in step 2.

### Dependencies

Layers 1–2 need Mathlib only. Layer 3 needs Layers 1–2 and Mathlib's measure theory. Layer 4 needs
ProfiniteCohomology §§2.1, 3.1, 4.2, 5.5, CohomologyOfGroups §5.2 and InductionRestrictionPartII
RS.6.8, and no other layer. Layer 5 needs Layers 1, 2 and 4 and
ProfiniteCohomology §§2.1, 8.1.

## Downstream consumers

TwoStepNilpotentGaloisGroups, the arithmetic part of KP (§§6–8), applies Layer 5: the
Galois groups `G_K^2(ℓ)` of imaginary quadratic fields `K` with `Cl(K)[ℓ] = 0`, `2` inert in `K` if
`ℓ = 2`, and `K ⊗ ℚ₃ ≇ ℚ₃(ζ₃)` if `ℓ = 3` (KP Thm. 1.2), are weakly Rado groups. With 5.9 this
gives the isomorphism of the maximal two-step nilpotent quotients of the absolute Galois groups of
the five fields `ℚ(√−p)`, `p ∈ {11, 19, 43, 67, 163}`. The condition at `2` cannot be dropped:
`ℚ(√−7)` has class number `1` and `2` splits in it, and its group `G^2_{ℚ(√−7)}` is isomorphic to
none of those of the five fields (KP Cor. 1.5).

## Scope and ownership

This roadmap owns: decorated graphs and decorated reciprocity graphs at a prime `ℓ`, with their
isomorphisms, scaling and Rado, weakly Rado and Rado-up-to-scaling conditions; their relational
encoding and back-and-forth theory; the law of random decorated (reciprocity) graphs and the
almost-sure and generic Rado property; the profinite exterior square, the profinite universal
coefficient sequence in degree `2`, the commutator map `ν_G` and groups free on their abelianization;
and two-step nilpotent pro-`ℓ` groups on `(Ω, f, g)`, their order-free labels, the model groups
`Gr(Φ, ≤)` with the change of order, reconstruction from the graph, and KP's Thms. 4.13, 5.8 and
Props. 4.14, 5.9. It uses no arithmetic.

It does not own:

- **Undecorated random graphs**: the Rado graph `R`, Fraïssé limits, binomial random graphs and
  `Pr(G(ℕ, p) ≅ R) = 1` are RandomGraphs (§9.1 for the last), with the Rado graph and its
  extension property from the InfinitaryLogic random-graph worked example in Tau Ceti. Decorated
  graphs are not simple graphs and share no declaration with them.
- **Codes of countable structures** and `G_δ` model classes: CountableStructureSpaces.
- **Continuous cohomology** of profinite groups, its colimit description, the five-term sequence
  and cup products: ProfiniteCohomology.
- **The universal coefficient sequence** for abstract groups and `∧²A ≅ H₂(A, ℤ)`: CohomologyOfGroups
  §5.2 and InductionRestrictionPartII RS.6.8. This roadmap reads them on explicit cocycles (4.1) and
  passes to profinite `A` (4.3).
- **Pro-`ℓ` groups** and topological extensions: the profinite pro-`p` groups roadmap, implemented
  in Tau Ceti (`TauCeti.IsProP`, `TauCeti.ProfiniteGroupExtension`).
- **Galois groups.** No number field appears here.

## Exact supplier contracts

### From ProfiniteCohomology

- **§2.1** The explicit complex `TauCeti.ContCohomology.Z2`, `B2`, `H2` for a topological group with
  continuous multiplication and topological coefficients (discrete `ℤ/ℓ^n`, `ℚ/ℤ`, and `ℤ_ℓ` with its
  topology), with the coboundary convention of Mathlib's `groupCohomology.d₁₂`.
- **§3.1** `TauCeti.ContCohomology.explicitH2IsoGroupCohomology`, the explicit `H²` of a discrete group
  against Mathlib's `groupCohomology`, used to transport the sequence of 4.1.
- **§4.2** `Hⁱ(G, M) ≅ colim_U Hⁱ(G/U, M^U)` for `i ≤ 2` and discrete `M`, used for profinite abelian
  `A` and finite `B` in 4.3; the `ℤ_ℓ`-coefficient statement of 4.3 is proved there.
- **§5.5** The five-term inflation–restriction–transgression sequence for profinite `G` and closed
  normal `N`, with discrete coefficients, used with `N = [G, G]` and `ℚ/ℤ` in 4.4.
- **§8.1** The `(1, 1)` cup product `TauCeti.ContCohomology.explicitCup11` with its cochain formula.

### From CohomologyOfGroups

- **§5.2** The cohomological universal coefficient sequence
  `0 → Ext¹_k(Hₙ₋₁(G, k), A) → Hⁿ(G, A) → Hom_k(Hₙ(G, k), A) → 0` (`universalCoefficient_cohomology`),
  split, for `k` of global dimension at most one; used with `k = ℤ`, `n = 2` and `G = A` abelian in 4.1.

### From InductionRestrictionPartII

- **RS.6.8** `∧²A ≅ H₂(A, ℤ)` for every abelian group `A`, sending `a ∧ b` to the class of
  `[a|b] − [b|a]`; used in 4.1.

### From Mathlib

- Model theory: `FirstOrder.Language`, `Language.Structure`, `Language.Equiv`, `FGEquiv`,
  `IsExtensionPair`, `equiv_between_cg` (`Mathlib/ModelTheory/PartialEquiv.lean`).
- Measure theory: `Measure.infinitePi` (`Mathlib/Probability/ProductMeasure.lean`),
  `ProbabilityTheory.uniformOn`, `MeasureTheory.Measure.haar`; Baire: `dense_iInter_of_isOpen`.
- Algebra and topology: `ZMod`, `PadicInt`, `PadicInt.toZModPow`, `exteriorPower`,
  `ContinuousAlternatingMap` (`Mathlib/Topology/Algebra/Module/Alternating/Basic.lean`),
  `TopologicalAbelianization`, `commutator`, `Subgroup.topologicalClosure`, `ContinuousMonoidHom`,
  `ContinuousMulEquiv`, `AddCircle`.

### From Tau Ceti

- `TauCeti.IsProP` (`Topology/Algebra/Group/Profinite/ProP/Basic.lean`).
- `TauCeti.ProfiniteGroupExtension` and `TauCeti.ProfiniteGroupExtension.contCohomologyClassEquiv`
  (`Topology/Algebra/GroupExtension/Profinite.lean`, `Cohomology.lean`): continuous cochains
  with values in `ℤ_ℓ` compute the Baer classes of topological extensions, the reading of `H²(G, ℤ_ℓ)`
  that KP Rem. 4.2 adopts.

## References

- P. Koymans and C. Pagano, *Two-step nilpotent extensions are not anabelian*, Math. Z. **306**
  (2024), art. 31; arXiv:2301.10342v1, with the same numbering — §2 (Defs. 2.1–2.4, Prop. 2.5,
  Thm. 2.6, Rem. 2.7, Thm. 2.8), §3 (Defs. 3.1–3.5, Rem. 3.6, Prop. 3.7, Thm. 3.8, (3.1),
  Thm. 3.9), §4 (Def. 4.1, Rem. 4.2, (4.1)–(4.4),
  Props. 4.3–4.9, Thm. 4.10, Prop. 4.11, Def. 4.12, Thm. 4.13, Prop. 4.14), §5 (Def. 5.1,
  Props. 5.2, 5.3, Thm. 5.4, Prop. 5.5, Defs. 5.6, 5.7, Thm. 5.8, Prop. 5.9).
- R. Rado, *Universal graphs and universal functions*, Acta Arith. **9** (1964), 331–340, and
  P. Erdős and A. Rényi, *Asymmetric graphs*, Acta Math. Acad. Sci. Hungar. **14** (1963), 295–315 —
  the undecorated Rado graph and its almost-sure occurrence.
