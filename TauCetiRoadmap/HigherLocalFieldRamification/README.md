# Roadmap: ramification theory of higher local fields

**Summary.** This roadmap builds the ramification filtration and the P-topology on which
LocalAnabelianGeometryPartIII rests: its analogue of the Grothendieck conjecture for
two-dimensional local fields and its higher field-of-norms functor. It builds them in every
dimension. Let `K` be an `N`-dimensional local field whose first residue field has characteristic
`p`. For `N ≥ 2` that residue field is a local field of dimension `N − 1`, which is imperfect, so
the classical ramification theory, which needs a perfect residue field, does not by itself give a
filtration of the absolute Galois group `Γ_K`; for `N = 1` it gives the classical upper
filtration, which is the case `N = 1` below. Abrashkin builds a filtration after choosing an
**F-structure**, the chain of closed subfields `K(1) ⊂ ⋯ ⊂ K(N) = K` of `r`-dimensional
constants. The filtration
`Γ_K^{(j)}` is indexed by the ordered set `J(N) = J_1 ⊔ ⋯ ⊔ J_N`, `J_r = {j ∈ ℚ^r : j ≥ 0}` with
the lexicographic order, every element of `J_r` lying below every element of `J_{r+1}`. Its
`J_1, …, J_r` part is the filtration of the constants `K(r)`, and its `J_N` part is built from
the ramification of `K` over `K(N − 1)`. The construction rests on a theorem that plays the part
of Epp's elimination of wild ramification for constants of codimension one: for a pair
`(K, E)` with `E ⊂ K` closed, algebraically closed in `K` and of dimension `N − 1`, some finite
extension `E'/E` makes `KE'` and `E'` share `N − 1` local parameters, and `E'` can be taken
separable when `K` is separable over `E`, which always holds in characteristic `0` and for
`N ≤ 2` ([Abrashkin 2007, Thm. 1], corrected in 1.3).

The roadmap also builds the second structure the anabelian theorems use: the higher topology
(Parshin's and Fesenko's, Abrashkin's **P-topology**) transported by Witt–Artin–Schreier duality,
or by Kummer duality in characteristic `0`, to the quotients `Γ_K^ab(p)/p^M`. The headline
theorems are the co-analogue of Epp's theorem in every dimension, the existence and the basic
properties of the ramification filtration (independence of choices, the Herbrand function
`φ_{E/K} : J(N) → J(N)` with its composition law, restriction to open subgroups, the passage to
constants and to the first residue field), and Krasner's lemma for higher local fields.

HigherLocalClassFieldTheoryFoundations supplies the fields, their local parameters and
classification, and HigherLocalClassFieldTheoryFesenko the higher topology. FunctionFieldArithmetic
supplies Witt–Artin–Schreier duality and EtaleDualityAndPerverseSheavesPartII Epp's theorem, which
is the two-dimensional case of the co-Epp theorem.

Layer 0 builds sequentially compact sets for the P-topology and the P-topology on `Γ_K^ab(p)/p^M`.
Layer 1 is the category of pairs `(K, E)` with constants of codimension one and the co-Epp theorem.
Layer 2 is fields with F-structure and their ramification filtration, its properties and
Krasner's lemma.

## Conventions

- **Home.** The suggested home is `TauCeti/NumberTheory/HigherLocalField/Ramification/`.
- **Fields.** An `N`-dimensional local field is `IsHigherLocalField N K` of
  HigherLocalClassFieldTheoryFoundations §0.1, `N ≥ 1`, and every field here has first residue
  field of characteristic `p`, that is `char K_{N−1} = p` in the numbering of that roadmap. `p` is
  any prime. Write `K^{(1)}` for the first residue field and `K^{(N)}` for the last, which is
  finite.
- **Numbering of local parameters.** This roadmap and LocalAnabelianGeometryPartIII number
  local parameters as [Abrashkin 2007, §1.1] does: `t_1` is a uniformizer of `K` for its first
  (top) valuation, and `t_2, …, t_N` lift a system of local parameters of `K^{(1)}`. In
  characteristic `p`, `K = k((t_N))⋯((t_1))`. HigherLocalClassFieldTheoryFoundations puts the
  uniformizer last, so Abrashkin's `t_i` is that roadmap's `t_{N+1−i}`, and its rank-`N`
  valuation `𝐯 = (v_1, …, v_N)`, ordered lexicographically from the last coordinate, is
  Abrashkin's `(v^N, …, v^1)` read backwards, ordered lexicographically from the first.
  [Abrashkin 2003] writes `t_0` for `t_1` and `τ_0` for `t_2` when `N = 2`, so its
  `K = k((τ_0))((t_0))` is `𝔽_q((t₁))((t₂))` of HigherLocalClassFieldTheoryFoundations with
  `t₁ = τ_0`, `t₂ = t_0`.
- **Valuation rings.** `𝒪_K^{(1)}` is the valuation ring of the first valuation of `K`, a complete
  discrete valuation ring with residue field `K^{(1)}`, and `𝒪_K` is the rank-`N` valuation ring
  of [Abrashkin 2007, §1.1], the preimage of `𝒪_{K^{(1)}}` in `𝒪_K^{(1)}` (`𝒪_K = K` for
  `N = 0`), with maximal ideal `𝔪_K`. For `N ≥ 2` they differ: in `𝔽_p((t_2))((t_1))`,
  `t_2^{−1} ∈ 𝒪_K^{(1)} \ 𝒪_K`, and `t_2` lies in `𝔪_K` but is a unit of `𝒪_K^{(1)}`.
- **Vector valuations.** `ℚ^r` carries the lexicographic order with the first coordinate
  dominant (Mathlib `Lex (Fin r → ℚ)`), `0̄_r = (0, …, 0)` and `J_r = {j ∈ ℚ^r : j ≥ 0̄_r}`.
  `J(N)` is the ordered disjoint union `J_1 ⊔ ⋯ ⊔ J_N` in which `J_r` precedes `J_{r+1}`
  (`RamificationIndexSet N` in `Suggested.lean`).
  `pr_1 : ℚ^r → ℚ` is the first coordinate. For a field `L` with standard F-structure (2.2) and
  compatible parameters `t_1, …, t_N`, `v_L : L → ℚ^N ∪ {∞}` is the valuation with
  `v_L(t_r)` the `r`-th unit vector, and `v_L^1 = pr_1 ∘ v_L` is its first valuation.
- **P-topology.** The P-topology of an `N`-dimensional local field is the higher topology of
  HigherLocalClassFieldTheoryFesenko §1.1. "Sequentially P-continuous" and "sequentially
  P-compact" refer to it, with Mathlib's `SeqContinuous` and `IsSeqCompact`. `W_M(K)` carries
  the product P-topology through the Witt coordinates.
- **Galois groups.** `Γ_K = Gal(K^sep/K)` with the Krull topology, `Γ_K(p)` the Galois group of
  the maximal `p`-extension and `Γ_K^ab(p)` its abelianization.
- **Conjugation.** For a field isomorphism `f` with `f(K) = K'`, `f^*(τ) = f ∘ τ ∘ f⁻¹`, so
  `f^* : Γ_K ≅ Γ_{K'}`. [Abrashkin 2007, §9] writes `f^* : Γ_{K'} → Γ_K` for the inverse; every
  condition in this roadmap and its consumer is symmetric under the swap.
- **Filtrations indexed by `J(N)`.** A `J(N)`-filtration of a profinite group `G` is an antitone
  map `j ↦ G^{(j)}` from `J(N)` to closed normal subgroups. An isomorphism `α : G ≃ₜ* G'` of
  `J(N)`-filtered groups is filtered when `α(G^{(j)}) = G'^{(j)}` for every `j ∈ J(N)`.
  This is the pattern of FilteredLocalGaloisGroups §§1.1–1.2 with `J(N)` in place of `ℝ`; that
  roadmap's index set is `ℝ`, so the notion is built here.
- **Witt vectors.** `W_M(K)` is Mathlib's `TruncatedWittVector p M K`, `σ` its Frobenius, and
  `W_M(𝔽_p) = ℤ/p^M`.

## Layer 0: the P-topology and duality

### 0.1 Sequentially compact sets

[Abrashkin 2007, §1.2, Prop. 1.1]. Fix local parameters `t_1, …, t_N` of `K` and, in mixed
characteristic, the canonical lifting `h : K^{(1)} → K` of HigherLocalClassFieldTheoryFoundations
§0.4 (in characteristic `p`, `h` sends `t̄_i ↦ t_i` and is the identity on `k`). Define the family
`C_b(K)` by induction on `N`: for `N = 0` it is `{K}`; for `N ≥ 1` and `K` of characteristic `p`,
or of characteristic `0` with `t_1` a local parameter of `K(1)` (2.1), it is the family of the
sets `∑_{a ≥ a_0} t_1^a h(C_a)` with `a_0 ∈ ℤ` and `C_a ∈ C_b(K^{(1)})` for every `a ≥ a_0`; for
`K` finite over such a `K_0` with a `K_0`-basis of `K`, it is the family of the `C^n`,
`C ∈ C_b(K_0)`, through the basis. [Abrashkin 2007, §1.2, p. 676] writes the sum over `a ∈ ℤ`
with `C_a ∈ C_b(K^{(1)})` and `C_a = {0}` for `a ≪ 0`; read literally that family is empty for
`N = 1`, since `C_b(𝔽_q) = {𝔽_q}` does not contain `{0}`. The form here is the one its proof of
Prop. 1.1 uses. The targets:
- **Prop. 1.1**: `C_b(K)` is a basis of sequentially compact subsets of `K`: each member is
  sequentially P-compact, and every sequentially P-compact subset is a closed subset of some
  member;
- the family depends on the parameters, the basis it generates does not.

*Needs:* HigherLocalClassFieldTheoryFesenko §1.1; HigherLocalClassFieldTheoryFoundations §§0.3–0.4;
Mathlib `IsSeqCompact`.

**Checks.**

- `N = 1`, `K = 𝔽_q((t))`: `C_b(K)` is the family `t^{a_0}𝒪_K`, `a_0 ∈ ℤ`, which generates the
  compact subsets of the locally compact field `K`.
- `N = 2`, `K = 𝔽_p((t_2))((t_1))`: no infinite subset of `{t_2^{−n} : n ≥ 1}` lies in a member
  of `C_b(K)`, since `t_2^{−n} = t_1^0h(t̄_2^{−n})` and a member's coefficient set `C_0` is
  bounded below `t̄_2`-adically. So the sequence `t_2^{−n}` has no P-convergent subsequence,
  although every term has first valuation `0` and lies in `𝒪_K^{(1)}`.

### 0.2 Witt–Artin–Schreier duality with the P-topology

[Abrashkin 2007, §8.1; Abrashkin 2003, §1.2]. For `K` of characteristic `p` and `M ≥ 1`, the
Witt–Artin–Schreier pairing `Γ_K^ab(p)/p^M × W_M(K)/(σ − id)W_M(K) → ℤ/p^M` of
FunctionFieldArithmetic §3.1 is perfect. The targets:
- the **P-topology on `Γ_K^ab(p)/p^M`**: its basis of open neighbourhoods of `0` is the family of
  annihilators of the images of the sets
  `W_M(D) = {(a_0, …, a_{M−1}) : a_i ∈ D}`, `D ∈ C_b(K)`; these images are a basis of the
  sequentially compact subsets of `W_M(K)/(σ − id)W_M(K)`;
- the P-topology on `Γ_K^ab(p)` is the inverse-limit topology over `M`;
- it is finer than the Krull topology, the topology of pointwise convergence on the discrete
  group `W_M(K)/(σ − id)W_M(K)`, because every finite set lies in some `W_M(D)`; for `N = 1` the
  two agree;
- for finite `E/K`, the map `Γ_E^ab(p)/p^M → Γ_K^ab(p)/p^M` induced by inclusion is P-continuous.

*Needs:* §0.1; FunctionFieldArithmetic §3.1.

**Checks.**

- `N = 1`, `K = 𝔽_q((t))`, `a ≤ 0`: for `D = t^a𝒪_K` the image of `W_M(D)` in
  `W_M(K)/(σ − id)W_M(K)` is finite. Modulo `(σ − id)`, `W_M(t𝒪_K)` vanishes. The `n`-th Witt
  addition polynomial is weighted homogeneous of weight `p^n` when the `i`-th components have
  weight `p^i` (Mathlib `WittVector.wittAdd`), so each of its monomials has ordinary degree at
  most `p^n`, and on components of valuation `≥ a`, `a ≤ 0`, it has valuation `≥ p^na`. Hence the
  image lies in the `ℤ/p^M`-span of the classes of the Witt vectors over `𝔽_q` and of the
  `[ct^{−b}]`, `c ∈ 𝔽_q`, `p ∤ b ≤ −p^{M−1}a`, a finite set. (The span is over `ℤ/p^M`:
  multiplication by `W_M(𝔽_q)` does not descend to the quotient; for `M = 1`, `𝔽_9 = 𝔽_3(i)`, the
  class of `i = i³ − i` is `0` and that of `i·i = −1` is not.) For `M = 1` the bound is
  `b ≤ −a`; for `M ≥ 2` it is not: for `p = 3`, `M = 2`, `a = −1`,
  `(t^{−1} + 1, 0) = [t^{−1}] + [1] + (0, t^{−2} + t^{−1})`, and the class of
  `(0, t^{−2}) ≡ 3[t^{−2}]` is not in the span with `b ≤ 1`. So the annihilators have finite
  index, and the P-topology is the Krull topology.

### 0.3 Kummer duality with the P-topology

[Abrashkin 2007, §8.2, p. 720]. For `K` of characteristic `0` containing a primitive `p^M`-th
root of unity `ζ_{p^M}`, the Kummer pairing `Γ_K^ab(p)/p^M × K^×/K^{×p^M} → ⟨ζ_{p^M}⟩` is perfect.
Let `U = (1 + p𝒪_K)^×`, `Ū = U/(U ∩ K^{×p^M})` its image in `K^×/K^{×p^M}`, and
`Γ̃_K^ab(p)/p^M` the quotient of `Γ_K^ab(p)/p^M` by the annihilator of `Ū`. The targets:
- the **P-topology on `Γ_K^ab(p)/p^M`**: its basis of open subgroups is the family of
  annihilators of the images in `K^×/K^{×p^M}` of the sequentially compact subsets of `K^×`, for
  the topology of HigherLocalClassFieldTheoryFesenko §1.2. This is the structure that the first
  sentence of [Abrashkin 2007, §8.2] defines by Kummer duality, and the one in the hypothesis of
  Theorem 6 there;
- the induced pairing `Γ̃_K^ab(p)/p^M × Ū → ⟨ζ_{p^M}⟩` is perfect;
- the **P-topology on `Γ̃_K^ab(p)/p^M`**: its basis of open subgroups is the family of
  annihilators of the images in `Ū` of the sets `1 + pD`, `D ∈ C_b(K)`, `D ⊂ 𝒪_K`. Each `1 + pD`
  is sequentially compact in `K^×`, so the projection `Γ_K^ab(p)/p^M → Γ̃_K^ab(p)/p^M` is
  P-continuous;
- compatibility with finite extensions `E/K`, as in 0.2, for both topologies.

*Needs:* §0.1; HigherLocalClassFieldTheoryFoundations §0.5; HigherLocalClassFieldTheoryFesenko
§1.2; Mathlib Kummer theory (`IsCyclotomicExtension`, and `Mathlib/FieldTheory/KummerExtension.lean`
with `X_pow_sub_C_splits_of_isPrimitiveRoot` and `autEquivRootsOfUnity`).

**Checks.**

- The pairing of `Γ̃_K^ab(p)/p^M` with `U` itself has right kernel `U ∩ K^{×p^M}`, which need not
  be trivial: for `K = ℚ_2`, `p = 2`, `M = 1`, `9 = 3² ∈ 1 + 2ℤ_2` pairs trivially with every
  element. So perfectness holds for `Ū`, not for `U`.
- `N = 1`: `K^×/K^{×p^M}` is finite, so every subset is compact, the annihilators are the open
  subgroups of finite index, and both P-topologies are the Krull topology.

### 0.4 Morphisms

[Abrashkin 2007, §1.1, and the first paragraphs of §§9.2–9.3]. The targets:
- a sequentially P-continuous field embedding `f : K → L` of `N`-dimensional local fields has
  closed image, carries local parameters of `K` to local parameters of `f(K)`, and is determined
  by their images and its restriction to the last residue field;
- for `f` an isomorphism `K ≅ K'` extended to separable closures, and `E` finite over `K`, the
  map `f_M : W_M(E)/(σ − id) → W_M(f(E))/(σ − id)` is sequentially P-continuous, hence maps
  sequentially compact sets to sequentially compact sets, and the dual `(f^*)_M` on
  `Γ_E^ab(p)/p^M` is P-continuous. The same holds for the Kummer forms of 0.3, for `E`
  containing `ζ_{p^M}`: `f` maps `E^×` to `f(E)^×` sequentially continuously and carries
  `(1 + p𝒪_E)^×` onto `(1 + p𝒪_{f(E)})^×`, so `(f^*)_M` is P-continuous on `Γ_E^ab(p)/p^M` and
  induces a P-continuous map of the quotients `Γ̃_E^ab(p)/p^M`.

*Needs:* §§0.2–0.3; HigherLocalClassFieldTheoryFesenko §§1.1–1.2 (sequential continuity of
multiplication).

## Layer 1: constants of codimension one and the elimination of wild ramification

### 1.1 The category `LC(N)`

[Abrashkin 2007, §2.1]. Objects of `LC(N)` are pairs `(K, E)` with `K` an `N`-dimensional local
field and `E ⊂ K` a closed subfield of dimension `N − 1` that is algebraically closed in `K`;
for `N = 1` and `char K = 0`, `E` is the maximal unramified extension of `ℚ_p` in `K`. Morphisms
`(K, E) → (K', E')` are sequentially P-continuous field morphisms `f : K → K'` with
`f(E) ⊆ E'`. `(K, E)` is **standard** when there are local parameters `t_1, …, t_N` of `K` with
`t_1, …, t_{N−1}` local parameters of `E`; `t_N` is then an `N`-th local parameter. The targets:
- for `N ≥ 2`, `E^{(1)}` is separably closed in `K^{(1)}`, and algebraically closed when `(K, E)`
  is standard (Remark of §2.1);
- (a) for `N ≥ 2`, every `(K, E)` contains a standard `(K_0, E)` with `K_0 = E{{t}}` for some
  `t ∈ 𝒪_K` (HigherLocalClassFieldTheoryFoundations §0.2, which needs `E` complete discretely
  valued); for `N = 1`, `(K, E)` is itself standard by (d), and `K_0 = K`. [Abrashkin 2007, §2.1]
  states (a) for every `(K, E) ∈ LC`; for `N = 1` the field `E` is finite, or one-dimensional
  with `E{{t}}` two-dimensional, so `E{{t}}` is not the `K_0` there;
- (b) if `(K̃, E)` is standard and `K ⊂ K̃` closed with `(K, E) ∈ LC(N)`, then `(K, E)` is
  standard, `[K̃ : K] < ∞`, and the norm of an `N`-th local parameter of `K̃` is one of `K`;
- (c) if `(K, E)` is standard and `E'/E` is finite, then `(KE', E')` is standard, with the same
  `N`-th local parameter;
- (d) every object of `LC(1)` is standard; `LC(1)` is equivalent to the category of complete
  discretely valued fields with finite residue field of characteristic `p`.

*Needs:* HigherLocalClassFieldTheoryFoundations §§0.2–0.5; HigherLocalClassFieldTheoryFesenko
§1.1.

**Checks.**

- `K = 𝔽_p((t_2))((t_1))`, `E = 𝔽_p((t_1))`: standard, with `t_2` an `N`-th local parameter.
- `p` odd, `K_0 = 𝔽_p((t_2))((t_1))`, `K = K_0(θ)` with `θ² = t_1t_2`, and `E = 𝔽_p((t_1))`.
  `E` is algebraically closed in `K`: a quadratic subextension `E(√c)`, `c ∈ E`, would need
  `t_1t_2/c` to be a square in `K_0`, and its leading coefficient in `𝔽_p((t_2))` has odd
  `t_2`-adic order. `θ` is a first uniformizer of `K` and `t_1 = θ²/t_2` is not, so `(K, E)` is
  not standard. For `E' = E(t_1^{1/2})`, `KE' = K_0(t_1^{1/2}, t_2^{1/2})` has local parameters
  `t_1^{1/2}, t_2^{1/2}`, so `(KE', E')` is standard, as Theorem 1 (1.3) predicts.

### 1.2 Integral bases and Eisenstein polynomials

[Abrashkin 2007, §2.1, Prop. 2.1]. The targets:
- **Prop. 2.1**: if `(K, E), (L, E) ∈ LC(N)`, `L ⊃ K` and `(L, E)` is standard with `N`-th
  local parameter `t_N`, then `𝒪_L = 𝒪_K[t_N]`;
- **`N`-th Eisenstein polynomials**: `F(T) = T^n + a_1T^{n−1} + ⋯ + a_n ∈ 𝒪_K[T]` with
  `a_i ∈ 𝔪_K` and `a_n` an `N`-th local parameter of `K`; equivalently its image over the
  prelast residue field is Eisenstein;
- properties (1)–(3): in the situation of Prop. 2.1, `L = K(θ)` with `θ` a root of an `N`-th
  Eisenstein polynomial; if `(K, E)` is standard and `θ` is such a root, `(K(θ), E)` is standard;
  in both cases `θ` is an `N`-th local parameter of `L`.

*Needs:* §1.1.

### 1.3 The co-analogue of Epp's theorem

[Abrashkin 2007, Thm. 1], corrected. In characteristic `p`, call `K` **separable over `E`** when
a `p`-basis of `E` stays `p`-independent in `K`, that is when `K` and `E^{1/p}` are linearly
disjoint over `E`. **Theorem 1.** For `(K, E) ∈ LC(N)` there is a finite extension `E'/E` such
that `(KE', E')` is standard; if `K` is separable over `E`, or `char K = 0`, `E'` can be taken
separable over `E`. The targets are the statement and:
- **separability is automatic for `N ≤ 2`**: for `N = 1`, `E` is finite; for `N = 2`, `E` has the
  `p`-basis `{t_1}`, and `t_1^{1/p} ∉ K` because `E` is algebraically closed in `K`;
- **the general case from the separable one**, for `N ≥ 3`: let `K_0 = E{{t}} ⊂ K` be as in
  1.1 (a), `K_1` the separable closure of `K_0` in `K`, and `m` with `K^{p^m} ⊂ K_1`. For
  `E_m = E^{p^{−m}}`, `KE_m ⊂ K_1·E_m{{t^{p^{−m}}}}`, which is separable over `E_m`; the
  algebraic closure `E''` of `E_m` in `KE_m` is finite and separable over `E_m`,
  `(KE_m, E'') ∈ LC(N)` with `KE_m` separable over `E''`, and the separable case (1.4) gives
  `E'/E''`.

[Abrashkin 2007, Thm. 1] asserts a separable `E'` for every `(K, E)`, and [Abrashkin 2007,
Prop. 3.1] the same for F-structures; for `N ≥ 3` in characteristic `p` both fail (first Check).
The step that fails is in case (c) of the proof (§2.8, p. 684): if no term of `ξ_E` has
`p ∤ a_N`, the source infers that `E` is not algebraically closed in `K`. What follows is
`θ ∈ K_0E^{1/p}`, which contradicts algebraic closedness for `N = 2` only; for `K` separable
over `E` it contradicts `[KE^{1/p} : K] = p^{N−1}`, since `KE^{1/p} = K_0E^{1/p}` has degree
`p^{N−2}` over `K`.

*Needs:* §1.1; §1.4, which proves the separable case for every `N`, so that 1.3 itself adds the
statement, the case `N ≤ 2` of the hypothesis and the reduction to the separable case;
EtaleDualityAndPerverseSheavesPartII §1.3 for the second Check.

**Checks.**

- The separable form fails without the hypothesis. Let `E = 𝔽_p((s))((t))`,
  `K_0 = 𝔽_p((u))((s))((t))` (first uniformizer `t`, so `(K_0, E)` is standard) and
  `K = K_0(θ)`, `θ^p = t + su^p`. `(K, E) ∈ LC(3)`: if `x ∈ K` is algebraic over `E`, then
  `c = x^p ∈ E ∩ K^p`, so `dc` is a multiple of `dt + u^pds` in `Ω_{K_0/K_0^p}`, which forces
  `dc = 0`, `c ∈ E^p` and `x ∈ E`. For a finite separable `E'/E` with `(KE', E')` standard the
  parameters `t_1', t_2', t_3'` would be `p`-independent in `KE'`, so
  `[KE'·E'^{1/p} : KE'] = p²`; but `E'^{1/p} = E'(s^{1/p}, t^{1/p})` and
  `t^{1/p} = θ − s^{1/p}u`, so that degree is at most `p`. The inseparable `E' = E^{1/p}` works:
  `KE' = 𝔽_p((u))((s^{1/p}))((t^{1/p}))`. With `K(2) = E` and `K(1) = 𝔽_p((t))`, `K` is an
  object of `LF_p(3)` (2.1) for which no separable `E'` as in [Abrashkin 2007, Prop. 3.1]
  exists.
- `N = 2`: Epp's theorem (EtaleDualityAndPerverseSheavesPartII §1.3), applied to the extension
  of complete traits `𝒪_E → 𝒪_K^{(1)}` (the first valuation ring of `K`, not the rank-two ring
  `𝒪_K`, which is not a discrete valuation ring), gives a finite `E'`: the residue field of
  `𝒪_E` is finite, hence perfect, and the maximal perfect subfield of `K^{(1)}` is its last
  residue field, which is algebraic over it. After the finite extension `E'/E`, the special
  fibre of the normalization is reduced, so `KE'/E'` has ramification index `1` and a uniformizer
  of `E'` is one of `KE'`; with a lift of a uniformizer of `(KE')^{(1)}` it gives standard
  parameters. Epp's `E'` need not be separable: for `K = 𝔽_p((t_2))((t_1))(θ)`, `θ^p = t_1t_2`,
  `E = 𝔽_p((t_1))`, the evident extension is `E(t_1^{1/p})`, while `E' = E(s)`,
  `s^p + t_1s − t_1 = 0`, is separable, with `t_1 = s^p/(1 − s)`, `(θ/s)^p = t_2/(1 − s)`, and
  `KE'` has parameters `s, θ/s`. The separable `E'` for `N = 2` comes from 1.4.

### 1.4 The proof of Theorem 1

[Abrashkin 2007, §§2.3–2.10]. The separable case of Theorem 1: `(K, E) ∈ LC(N)` with `K`
separable over `E` in characteristic `p`. Induction on `N`, starting at `N = 1`, where there is
nothing to prove; the step covers every `N ≥ 2`, including `N = 2`, for which [Abrashkin 2007,
§2.3] points to Epp's theorem, which does not give separability (1.3). Separability over `E`
passes to subfields of `K` containing `E` and to `KE_1` over `E_1` for `E_1/E` finite separable;
that the reduction below to the cases (a0)–(c) can be made through fields separable over `E` is
part of the target, as [Abrashkin 2007, §2.3] gives the reduction in one sentence. Choose a
standard
`(K_0, E) ⊂ (K, E)` (1.1 (a)) with parameters `t_1, …, t_N`. Every finite extension of `K_0` lies
in a tower of extensions of the following types, so it suffices to treat them (§2.3):
- **(a0)** after a finite `E'/E`, `KE'` is unramified over `K_0E'` (same first uniformizer,
  separable first residue extension) (§2.4: by induction on the first residue fields, which form
  an object of `LC(N − 1)`, separable because `(KE')^{(1)}` is separable over `(K_0E')^{(1)}`,
  which is standard over `E'^{(1)}`, and lifting parameters);
- **(a1)** `K/K_0` cyclic of degree prime to `p` (§2.5);
- **(b)** `K/K_0` cyclic of degree `p` such that after every finite extension of `E` the first
  residue extension is trivial or purely inseparable, an infernal elementary extension in the
  terminology of [Zhukov 2003]; subcases **(b1)** `char K = 0`, **(b2)** `char K = p`;
- **(c)** `K/K_0` purely inseparable of degree `p`.

The targets:
- §2.6, **Condition C** for an interleaved tower `E ⊂ Ẽ_1 ⊂ E_1 ⊂ Ẽ_2 ⊂ E_2 ⊂ ⋯` of finite
  extensions of `E`, with local parameters `t̃_{1n}, …, t̃_{N−1,n}` of `Ẽ_n` and
  `t_{1n}, …, t_{N−1,n}` of `E_n`: there is `c > 0` with `v^1(t_{in}^p/t̃_{in} − 1) ≥ c` for all
  `1 ≤ i ≤ N − 1` and `n ≥ 1`, where `v^1` is the first valuation on `Ē` normalized by
  `v^1(t_1) = 1` for a first uniformizer `t_1` of `E` [Abrashkin 2007, §2.6, p. 680]. The ratio
  matters: a congruence `t_{in}^p ≡ t̃_{in}` modulo first valuation `≥ c` holds for
  `t_{1n} = t̃_{1n} = t_1` and `c = 1`, a tower that never changes the first uniformizer. And
  **Prop. 2.2**: in cases (b) and (c), there is `n_*`, depending only on `K/K_0` and on `c`, such
  that Theorem 1 holds with `E' = E_{n_*}`;
- §2.7, case (b2), `K = K_0(θ)`, `θ^p − θ = ξ`: the reduced representative
  `ξ_E = ξ'_E + ξ''_E` (terms without, resp. with, a power of `t_N`), the invariants
  `A = v^1(ξ'_E)`, `B = v^1(ξ''_E)` and `B^{(s)} = v^1(ξ''_{E,s})`, `ξ''_{E,s}` the part with
  `v_p(a_N) = s`, with the source's conventions `A = 0` when `ξ'_E = 0` and `B^{(s)} = 0` when
  `ξ''_{E,s} = 0` (p. 681; `ξ''_E ≠ 0`), and their analogues `Ã_i`, `B̃_i`, `B̃_i^{(s)}` over `Ẽ_i`
  and `A_i`, `B_i`, `B_i^{(s)}` over `E_i`, with the same conventions; Lemma 2.3 (`B < 0`);
  Lemmas 2.4–2.5 (`Ã_{i+1} ≥ A_i` and `B̃_{i+1}^{(s)} ≥ min_u p^{−u}B_i^{(s+u)}`, with
  `A_0 = A`, `B_0^{(s)} = B^{(s)}`); Lemma 2.6 (across the special steps `E_i/Ẽ_i`,
  `A_i ≥ min{p^{−1}Ã_i, Ã_i + c}` and the analogous estimates (b)–(c) for `B_i^{(s)}`);
  Lemma 2.7 (`A_i → 0`, and `min_{s ≥ 1} B_i^{(s)} → 0`); the invariant
  `h(ξ) = sup{v_0(ξ, L) : L ⊂ Ē, [L : E] < ∞}` and Lemma 2.8
  (`h(ξ) = min_s p^{−s}v_0(ξ''_{E,s})`); Corollary 2.9 (`pr_1h(ξ) = min_s p^{−s}B_i^{(s)}` for every
  `i`); Lemma 2.10 (an index `n_*` with `A_{n_*} > B_{n_*}`); and the conclusion that a system of
  parameters of `E_{n_*}` extends to one of `KE_{n_*}`;
- §2.8, case (c), `K = K_0(θ)`, `θ^p = ξ_E`: the analogous invariants and Lemma 2.11, and the
  same conclusion. That `ξ_E` has a term with `p ∤ a_N` uses the separability of `K` over `E`
  (1.3), not only the algebraic closedness of `E` in `K` as in the source;
- §2.9, **Prop. 2.12**, the characteristic-`0` Artin–Schreier theory: for `L_0` complete
  discretely valued of characteristic `0` with `ζ_p ∈ L_0` and `π_1^{p−1} = −p`, (a)
  `L = L_0(v^{1/p})` with `v ∈ 1 + π_1𝔪_{L_0}` iff `L = L_0(θ)`, `θ^p − θ = w`,
  `w ∈ p^{−1}𝔪_{L_0}`; (b) `w` may be replaced by `w + η^p − η` for `η^p ∈ p^{−1}𝔪_{L_0}`. The
  proof is through the Artin–Hasse exponential
  `E(X) = exp(X + X^p/p + X^{p²}/p² + ⋯)`, which with its inverse lies in `ℤ_p[[X]]`
  (PadicDifferentialEquationsAndRigidCohomology §RD.1.63), and the congruence
  `E(X)^p ≡ E(X^p + pX) mod (p²X, pX^p, X^{p²})`;
- §2.10, case (b1): first for `ζ_p ∈ E` (§2.10.1: reduction to principal units `v_n`, the case
  `v_n ∈ 1 + p𝔪` by Prop. 2.12 and the argument of §2.7, and the remaining case by the argument
  of §2.8), then for `ζ_p ∉ E` (§2.10.2: descent along `E(ζ_p)/E`, whose group has order prime to
  `p` and acts on an `N`-th parameter by a character that must be trivial).

*Needs:* §§1.1–1.2; HigherLocalClassFieldTheoryFoundations §0.5; FunctionFieldArithmetic §3.1;
PadicDifferentialEquationsAndRigidCohomology §RD.1.63; Mathlib `PowerSeries.exp`.

## Layer 2: F-structures and the ramification filtration

### 2.1 Fields with F-structure

[Abrashkin 2007, §3.1]. The targets:
- the **category `LF_0(N)`**: with `L_0 = ℚ_p{{t_N}}⋯{{t_2}}` and its F-structure `L_0(i)`, the
  closed subfield with parameters `p = t_1, …, t_i`, let `C(N)_p` be the completion of `L̄_0`
  for its first valuation, `C(i)_p` the completion of the algebraic closure of `L_0(i)` in it
  (`C(0)_p` the completion of the maximal unramified extension of `ℚ_p`; `C(1)_p = ℂ_p`). Objects
  are finite extensions `K` of `L_0` in `C(N)_p` with the F-structure `K(i) = K ∩ C(i)_p`;
  morphisms `K → L` are sequentially P-continuous field automorphisms `φ` of `C(N)_p` with
  `φ(C(i)_p) = C(i)_p` for all `i` and `φ(K) ⊆ L`;
- `Γ_K = Aut(K̄/K)` is the group of sequentially P-continuous automorphisms of `C(N)_p` fixing
  `K` and preserving every `C(i)_p`;
- **the fixed field**: `C(N)_p^{Γ_K} = K`, and so `C(i)_p^{Γ_K} = K(i)` for every `i`.
  [Abrashkin 2007, §3.1, p. 688] states it as well known and cites [Hyodo 1986] without a
  locator; the statement and its hypotheses are taken from [Abrashkin 2007] and are unverified
  against [Hyodo 1986]. A proof route is Ax's estimate on Galois conjugates [Ax 1970], which uses
  only completeness and characteristic `0`; the route is unverified against [Ax 1970] and is part
  of the target;
- the **category `LF_p(N)`**, built the same way from `L_p = 𝔽_p((t_N))⋯((t_1))` with
  `L_p(0) = 𝔽_p`, and `C(N)_p^{Γ_K} = R(K)`, the radical closure of `K` (the completion of its
  maximal purely inseparable extension), with `C(i)_p^{Γ_K} = R(K(i))`. The route is the same,
  with the perfect closure in place of `K`.

*Needs:* §0.4; §1.1; HigherLocalClassFieldTheoryFoundations §0.5; PadicPeriodRings §2.1.

### 2.2 Standard F-structures and vector invariants

[Abrashkin 2007, §3.2]. `L ∈ LF(N)` has a **standard F-structure** when there are local
parameters `t_1, …, t_N` of `L` with `t_1, …, t_r` local parameters of `L(r)` for every `r`;
equivalently `(L, L(N − 1)) ∈ LC(N)` is standard and `L(N − 1)` has a standard F-structure. The
targets:
- **Prop. 3.1**: for every `E ∈ LF(N)` there is a finite `E'/E(N − 1)` such that `EE'` has a
  standard F-structure, and `E'` can be taken separable in characteristic `0` and for `N ≤ 2`
  (from Theorem 1 by induction on `N`, with 1.1 (c)). [Abrashkin 2007, Prop. 3.1] asserts a
  separable `E'` for every `E`; the field of the first Check of 1.3 is a counterexample in
  `LF_p(3)`;
- the **vector ramification index** `ē(M/L) = (e_1, …, e_N) ∈ ℚ^N_{>0}`,
  `e_r = [M(r) : L(r)]/[M(r − 1) : L(r − 1)]`, so that `ē(M/L) = ē(M/L')ē(L'/L)` coordinatewise
  for `L ⊂ L' ⊂ M`. When `L(r)` and `M(r − 1)` are linearly disjoint over `L(r − 1)`, for instance
  for separable `M/L` (as `L(r − 1)` is algebraically closed in `L(r)`),
  `e_r = [M(r) : L(r)M(r − 1)]` is an integer, and then `e_N = 1` iff `M = L·M(N − 1)`.
  [Abrashkin 2007, §3.2 (a), p. 689] writes `e_r = [M(r) : L(r)]/[M(r − 1) : L(r − 1)] =
  [M(r) : L(r)M(r − 1)]`; the second form is not multiplicative in general;
- the **canonical `N`-valuation** `v_L`: for standard `L` as in the conventions; otherwise
  `v_L = ē(L_1/L)^{−1}v_{L_1}` for a standard finite `L_1/L`, independent of `L_1`; it extends
  uniquely to algebraic extensions, and `v_{L'} = ē(L'/L)v_L` for finite `L'/L`.

*Needs:* §§1.1, 1.3–1.4, §2.1.

**Checks.**

- For `N = 1`, `ē(M/L) = e(M/L)` and `v_L` is the normalized valuation.
- For `L = 𝔽_p((t_2))((t_1))` and `M = L(t_2^{1/p})` (purely inseparable), `M(1) = L(1)` and
  `e_2 = p`, while the classical first ramification index of `M/L` is `1`.
- With `K_0 ⊂ K` of the first Check of 1.3 and `M = K(s^{1/p}) = 𝔽_p((u))((s^{1/p}))((t^{1/p}))`:
  `ē(K/K_0) = (1, 1, p)`, `ē(M/K) = (p, p, 1/p)` and `ē(M/K_0) = (p, p, 1)`, and
  `v_M = ē(M/K_0)v_{K_0}` gives `v_M(u) = (0, 0, 1)`, as the parameters of `M` require. The
  compositum form would give `ē(M/K) = (p, p, 1)`, which is not multiplicative here and would
  give `v_M(u) = (0, 0, p)`.

### 2.3 The ramification filtration

[Abrashkin 2007, §3.3, pp. 689–691; Abrashkin 2004, §§2.1–2.3]. For finite separable `E/K` in
`K̄`, let `I_{E/K}` be the set of `K`-embeddings `E → K̄` (restrictions of elements of `Γ_K`, so
sequentially P-continuous), and `I_{E/K, 0̄_r}` those that are the identity on `E(r − 1)`. Then
`E(r)/K(r)` is separable, and restriction maps `I_{E/K, 0̄_r}` onto `I_{E(r)/K(r), 0̄_r}`. The
targets:
- **lower numbering**: for `j ∈ J_r`, choose a finite `E'/E(r − 1)` in `K̄` such that
  `(Ẽ(r), E')` is standard, `Ẽ(r) = E'E(r)`, `K̃(r) = K(r)E'`, with `r`-th local parameter `θ`,
  so `𝒪_{Ẽ(r)} = 𝒪_{K̃(r)}[θ]` (1.2). Through the identification
  `I_{E(r)/K(r), 0̄_r} = I_{Ẽ(r)/K̃(r)}` put
  `I_{E(r)/K(r), j} = {τ : v_{E(r)}(τ(θ) − θ) ≥ v_{E(r)}(θ) + j}`, where `v_{E(r)}` is the
  canonical valuation of `E(r)` (2.2) extended to `Ẽ(r)`, and let `I_{E/K, j}` be the preimage of
  `I_{E(r)/K(r), j}` under restriction. It does not depend on `E'` or `θ`;
- the **Herbrand function** `φ_{E/K} : J(N) → J(N)`,
  `φ_{E/K}(j) = ē(E(r)/K(r))^{−1}∫_{0̄_r}^{j} |I_{E(r)/K(r), j'}| dj'` on `J_r`, the integral taken
  along the lexicographic segment (piecewise linear, finitely many edge points), so that
  `φ_{E/K} = φ_{E(r)/K(r)}` on `J_r`; and the **upper numbering** `I^{(j)}_{E/K} = I_{E/K, j'}`
  with `φ_{E/K}(j') = j`;
- the **composition property**: for separable `K ⊂ E_1 ⊂ E_2`,
  `φ_{E_2/K} = φ_{E_1/K} ∘ φ_{E_2/E_1}`, and the projection `I_{E_2/K} → I_{E_1/K}` maps
  `I^{(j)}_{E_2/K}` onto `I^{(j)}_{E_1/K}`. For `N = 2` [Abrashkin 2004, §2.1, (8)] reduces it,
  after eliminating wild ramification over a common `E_c`, to the one-dimensional argument of
  [Serre, *Local Fields*, IV] on the first residue fields;
- the **ramification subgroups** `Γ_K^{(j)} = lim_E I^{(j)}_{E/K}`, a `J(N)`-filtration of
  `Γ_K`, which depends on the F-structure; for `j ∈ J_r`, `r < N`, `Γ_K^{(j)}` is the preimage of
  `Γ_{K(r)}^{(j)}` under restriction, as in [Abrashkin 2004, §2.2, p. 305] for `N = 2`;
- the example of §3.3: for `[E : K] = p^N` and `ē(E/K) = (p, …, p)` there are
  `α_r ∈ J_r`, `α_r > 0̄_r`, with `φ_{E/K}(j) = j` for `j < α_r` and
  `φ_{E/K}(j) = α_r + (j − α_r)/p` for `j ≥ α_r`, `j ∈ J_r` (the function `herbrandElementary` of
  `Suggested.lean`);
- edge points, the last edge point `(i(E/K), j(E/K))`, and the **multiplicity**
  `mult_{E/K}(j) = g_−(j)/g_+(j)` with `g_±(j)` the orders `|I_{E(r)/K(r), j'}|` just below and
  just above `j ∈ J_r`, and `g_−(0̄_r) = [E(r) : K(r)E(r − 1)]`: it is `1` iff `j` is not an edge
  point; `mult_{E/K}(0̄_r)` is prime to `p`, and `mult_{E/K}(j)` is a power of `p` for
  `j > 0̄_r`, so a nontrivial one at the edge points `j > 0̄_r`; and
  `∏_j mult_{E/K}(j) = [E : KE(0)]`.

Three points differ from the text of [Abrashkin 2007, §3.3]. (i) The source identifies
`I_{E/K, 0̄_r}` itself with `I_{Ẽ(r)/K̃(r)}` and counts `|I_{E/K, j'}|` in the integral. For
`r < N` that is not a bijection: for `K = 𝔽_3((u))((t))`, `K(1) = 𝔽_3((t))`, and `E = K(√u)`,
`E(1) = K(1)`, so `I_{E/K, 0̄_1}` has two elements and `I_{E(1)/K(1)}` one, and the source's
integral would give `φ_{E/K}(j) = 2j` on `J_1` instead of `j`. The pullback form is that of
[Abrashkin 2004, §2.2]. (ii) The source measures with the normalized `v_{Ẽ(r)}`, which depends on
`E'` when `E'/E(r − 1)` ramifies: for `k = ℚ_3(ζ_3)`, `π = ζ_3 − 1`, `K = k{{u}}`, `E = K(v)`,
`v³ = u`, and `τ(v) = ζ_3v`, the choice `E' = k` gives `v_E(τv − v) − v_E(v) = (1, 0)` and
`E' = k(√π)` gives `(2, 0)` for the normalized valuation of `EE'`, while `v_E` gives `(1, 0)`
for both. (iii) The source lists "prime to `p` iff `j = 0̄_r`", which the first clause
contradicts at every non-edge point `j > 0̄_r`, where the multiplicity is `1`. The source's
`φ_−(j) = φ_+(j)` in the definition of an edge point is a misprint for `≠`.

*Needs:* §§1.2–1.4, §§2.1–2.2; RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2.

**Checks.**

- `N = 1`: `J(1) = J_1 = ℚ_{≥0}`, the lower filtration is Serre's (`v(τθ/θ − 1) ≥ j` with `θ` a
  uniformizer, after an unramified extension that changes nothing), and `φ_{E/K}` is Serre's
  `φ`, since `|I_{E/K, 0}| = e(E/K)` for Galois `E/K`. So `Γ_K^{(v)}` is the classical upper
  filtration.
- The example of §3.3 with `N = 1`, `K = 𝔽_p((t))`, `E = K(θ)`, `θ^p − θ = t^{−b}`, `p ∤ b`:
  `α_1 = b`, and `φ_{E/K}` has the single edge point `(b, b)`.

### 2.4 Restriction, constants and residue fields

The properties of the filtration that its consumers use. [Abrashkin 2007, §3.3] says they come
from [Abrashkin 2002]; the routes below are from the definitions of 2.3. The targets:
- **independence**: the filtration `Γ_K^{(j)}` depends only on `K` with its F-structure;
- **restriction** [Abrashkin 2003, proof of Prop. 5.5]: for finite separable `E/K`,
  `Γ_E^{(j)} = Γ_K^{(φ_{E/K}(j))} ∩ Γ_E` for every `j ∈ J(N)`, from the composition property;
  and there is `j(E/K) ∈ J(N)` with `Γ_K^{(j)} ⊆ Γ_E` for `j > j(E/K)`;
- **group invariance**: for finite separable `E/K`, `φ_{E/K}` depends only on the `J(N)`-filtered
  group `Γ_K` and its open subgroup `Γ_E`. So a filtered `ι : Γ_K ≅ Γ_{K'}` restricts to a
  filtered `Γ_E ≅ Γ_{E'}` whenever `ι(Γ_E) = Γ_{E'}`. The route: on `J_r` everything is read in
  `Γ_{K(r)}` (constants, below); for `E(r)/K(r)` Galois with group `G`, the orders of the
  `G^{(0̄_i)}`, `i ≤ r`, give `ē(E(r)/K(r))`, and `φ_{E/K}` on `J_r` is the solution of
  `φ(0̄_r) = 0̄_r` whose slope at `j` is `|G^{(φ(j))}|·ē(E(r)/K(r))^{−1}`, as in
  [Serre, *Local Fields*, IV §3]; the general case follows from the composition property applied to
  a Galois closure;
- **constants** [Abrashkin 2007, §9.3.1; Abrashkin 2004, §2.2]: `Γ_K^{(0̄_{r+1})}` is the kernel of
  the restriction `Γ_K → Γ_{K(r)}`, which is onto because `K(r)` is algebraically closed in `K`, and
  the image of the `J_1 ⊔ ⋯ ⊔ J_r` part of the filtration of `Γ_K` is the filtration of `Γ_{K(r)}`.
  So a filtered isomorphism `ι : Γ_K ≅ Γ_{K'}` induces filtered isomorphisms
  `ι(r) : Γ_{K(r)} ≅ Γ_{K'(r)}`, and `ι(Γ_{KF}) = Γ_{K'F'}` for `F` finite separable over `K(r)`
  and `F'` the field with `ι(r)(Γ_F) = Γ_{F'}`;
- **the first residue field** [Abrashkin 2004, §2.2, p. 305; Abrashkin 2003, proof of Prop. 5.2]:
  for `N = 2` and `E` with standard F-structure, the action on first residue fields carries
  `Γ_E^{((0, v))}` onto the ramification subgroup `Γ_{E^{(1)}}^{(v)}` of the inertia subgroup,
  `v ≥ 0`, with kernel `Γ_E^{((0, ∞))}`, the closure of the union of the `Γ_E^{(j)}`,
  `j = (a, b) ∈ J_2`, `a > 0`; [Abrashkin 2004, §2.2] states this without proof. A filtered
  isomorphism `Γ_E ≅ Γ_{E'}` of fields with standard F-structures induces an isomorphism
  `Γ_{E^{(1)}} ≅ Γ_{E'^{(1)}}` that is filtered for the classical upper filtrations; this is the
  form [Abrashkin 2003, proof of Prop. 5.2] uses, citing [Abrashkin 2002, Prop. 10]
  (unverified). The target includes proofs of both from the definitions of 2.3;
- **functoriality** [Abrashkin 2007, §§9.2–9.3]: an isomorphism `f` in `LF(N)` with
  `f(K) = K'` satisfies `f^*(Γ_K^{(j)}) = Γ_{K'}^{(j)}` for all `j`.

*Needs:* §2.3; Mathlib's infinite Galois correspondence (`Mathlib/FieldTheory/Galois/Infinite.lean`).

**Checks.**

- `N = 1`: restriction is Herbrand's `G_K(u) ∩ G_E = G_E(ψ_{E/K}(u))`
  (FilteredLocalGaloisGroups §2.2), and the constants statement is empty.
- `N = 2`, `K = 𝔽_p((t_2))((t_1))` with `K(1) = 𝔽_p((t_1))`, `E = K(θ)`, `θ^p − θ = t_1^{−1}`:
  `E = K·E(1)` with `E(1) = K(1)(θ)`, so `Γ_E ⊇ Γ_K^{(0̄_2)}`, and the jump of `E/K` is at
  `1 ∈ J_1`.

### 2.5 Krasner's lemma

[Abrashkin 2007, §3.4, pp. 691–692]. Let `L ⊃ K` in `LF(N)` be finite separable (for `L/K`
purely inseparable, `F` below has `F' = 0` and only one embedding, and Cor. 3.4 fails) with
`L(N − 1) = K(N − 1)`, `E` finite over
`L(N − 1)` with `(LE, E)` standard, `L̃ = LE`, `K̃ = KE`, `𝒪_{L̃} = 𝒪_{K̃}[θ]`, and `F` the minimal
polynomial of `θ`, an `N`-th Eisenstein polynomial with roots `θ_1 = θ, …, θ_d`. The targets:
- **Prop. 3.2**: if `α ∈ K̄` has `v_K(F(α)) = A + (0, …, 0, 1)` with `A > 0̄_N`, then (1) some
  root has `v_L(α − θ_{l_0}) = a + (0, …, 0, 1)` with `φ_{L/K}(a) = A`; (2) if `A > j(L/K)` that
  root is unique;
- **Lemma 3.3**: `v_K(F(α)) = φ_{L/K}(a) + (0, …, 0, 1)` for the nearest root;
- **Cor. 3.4**: `v_L(δ(F)) = (1, …, 1, d)j(L/K) − i(L/K) + (0, …, 0, d − 1)`, `δ(F) = F'(θ)`;
- **Cor. 3.5**: `j(L/K) ≤ 2v_K(δ(F))`.

*Needs:* §§1.2, 2.3.

**Checks.**

- `N = 1`, `K = 𝔽_p((t))`, `L = K(θ)`, `θ^p − θ = t^{−1}`: `π = θ^{−1}` has minimal polynomial
  `F(T) = T^p + tT^{p−1} − t`, which is Eisenstein, and `F'(π) = −tπ^{p−2}`, so
  `v_L(δ(F)) = p + (p − 2) = 2(p − 1)`. Here `i(L/K) = j(L/K) = 1` and `d = p`, and Cor. 3.4
  reads `p·1 − 1 + (p − 1) = 2(p − 1)`.

## Scope and ownership

This roadmap owns:

- the sequentially compact sets of a higher local field and the P-topology on `Γ_K^ab(p)/p^M`,
  in characteristic `p` through Witt–Artin–Schreier duality and in characteristic `0` through
  Kummer duality;
- the category `LC(N)` and the co-analogue of Epp's theorem in every dimension;
- fields with F-structure, `LF_0(N)` and `LF_p(N)`, the ramification filtration indexed by
  `J(N)`, its Herbrand functions and its properties, and Krasner's lemma.

It does not own:

- **Higher local fields**, local parameters, the classification and finite extensions:
  HigherLocalClassFieldTheoryFoundations §§0.1–0.6.
- **The higher topology** on a higher local field and its sequential continuity properties:
  HigherLocalClassFieldTheoryFesenko §1.1.
- **Epp's theorem** for complete traits: EtaleDualityAndPerverseSheavesPartII §1.3.
- **Witt–Artin–Schreier duality**: FunctionFieldArithmetic §3.1.
- **Zhukov's ramification theory** of complete discretely valued fields with imperfect residue
  field [Zhukov 2003], and Kato's and Abbes–Saito's: not in this roadmap. The filtration here is
  Abrashkin's, defined through constants.
- **The analogue of the Grothendieck conjecture for higher local fields and the higher
  field-of-norms functor**: LocalAnabelianGeometryPartIII.

## Exact supplier contracts

### From HigherLocalClassFieldTheoryFoundations

- **§§0.1–0.5**: `IsHigherLocalField n F`, the residue chain, `LaurentField K` and `K{{t}}`, local
  parameters and the rank-`n` valuation, the classification with the canonical lifting
  `h_{t_1, …, t_{n−1}}`, and finite extensions with `[L : F] = f ∏ e_i`.

### From HigherLocalClassFieldTheoryFesenko

- **§1.1**: the higher topology, its independence of presentation, `IsTopologicalAddGroup`,
  sequential continuity of multiplication, and the topology of a finite extension.
- **§1.2**: the topology on `Kˣ`, read in 0.3 for the sequentially compact subsets of `Kˣ`.

### From EtaleDualityAndPerverseSheavesPartII

- **§1.3**: Epp's theorem: for `T → S` a local dominant morphism of complete traits with `κ_S`
  perfect and the maximal perfect subfield of `κ_T` algebraic over `κ_S`, a finite `S' → S`
  makes the normalized reduced fibre product have reduced special fibre.

### From FunctionFieldArithmetic

- **§3.1**: `artinSchreierWitt p F`, `Q_n(F) = W_n(F)/℘W_n(F)` and the perfect pairing
  `Gal(F^ab/F)/p^n × Q_n(F) → ℤ/p^n`.

### From RamificationOfCompleteDiscretelyValuedFields

- **§§4a.1–4a.2**: lower and upper numbering, `φ_{L/K}`, `ψ_{L/K}` of finite separable extensions
  of complete discretely valued fields with perfect residue field, with the tower law; they are
  the case `N = 1` of 2.3.

### From PadicDifferentialEquationsAndRigidCohomology

- **§RD.1.63**: the Artin–Hasse exponential and its inverse have coefficients in `ℤ_p`, read in
  the proof of Prop. 2.12 (1.4).

### From PadicPeriodRings

- **§2.1**: the completed algebraic closure of a `p`-adic field and the Ax–Sen–Tate theorem over a
  perfect residue field, which is the case `N = 1` of the fixed-field statement of 2.1.

### From FilteredLocalGaloisGroups

- **§2.2**, read in the Checks of 2.4: `G_K(u) ∩ G_L = G_L(ψ_{L/K}(u))` for finite separable
  `L/K`.

### From Mathlib

- `TruncatedWittVector`, `WittVector.frobenius`, `IsSeqCompact`, `SeqContinuous`, `Lex`,
  `PowerSeries.exp`, the infinite Galois correspondence, and the Kummer theory of
  `Mathlib/FieldTheory/KummerExtension.lean`.

## References

- V. Abrashkin, *An analogue of the field-of-norms functor and of the Grothendieck conjecture*,
  J. Algebraic Geom. **16** (2007), 671–730 — §1.1 (classification); §1.2 (Prop. 1.1, p. 676);
  §2 (Prop. 2.1 and Thm. 1, p. 678; Prop. 2.2, p. 680; Lemmas 2.3–2.11, Cor. 2.9, pp. 681–684;
  Prop. 2.12, p. 685); §3 (Prop. 3.1, p. 689; §3.3, pp. 689–691; Prop. 3.2, Lemma 3.3,
  Cors. 3.4–3.5, pp. 691–692); §§8.1–8.2 (p. 720); §§9.2–9.3 (pp. 725–727).
- V. Abrashkin, *Towards explicit description of ramification filtration in the 2-dimensional
  case*, J. Théor. Nombres Bordeaux **16** (2004), 293–333 — §2.1 (the two-dimensional filtration
  and the composition property (8), pp. 303–304), §2.2 (the filtration indexed by
  `J = J_1 ⊔ J_2`, the pullback of the `J_1` part from the constants and the first residue
  field, p. 305), §2.3 (`n` dimensions, pp. 305–306).
- V. A. Abrashkin, *An analogue of the Grothendieck conjecture for two-dimensional local fields
  of finite characteristic*, Trudy Mat. Inst. Steklova **241** (2003), 8–42; English transl.
  Proc. Steklov Inst. Math. **241** (2003), 2–34 — §1.2 (P-topology on `Γ^ab_M`), the proofs of
  Props. 5.2 and 5.5 (the properties of 2.4). Cited by its Russian sections.
- V. Abrashkin, *Ramification theory for higher dimensional local fields*, in *Algebraic number
  theory and algebraic geometry*, Contemp. Math. **300** (2002), 1–16 — the source that
  [Abrashkin 2007, §3.3] and [Abrashkin 2003, §5] cite for 2.4; its proof of Prop. 3.1 is
  incomplete [Abrashkin 2007, Remark of §3.2]. The statements of 2.4 are taken from
  [Abrashkin 2007, §3.3] and [Abrashkin 2003, §5].
- H. Epp, *Eliminating wild ramification*, Invent. Math. **19** (1973), 235–249; through
  EtaleDualityAndPerverseSheavesPartII §1.3.
- O. Hyodo, *On the Hodge–Tate decomposition in the imperfect residue field case*, J. Reine
  Angew. Math. **365** (1986), 97–113 — the fixed field of 2.1, as [Abrashkin 2007, §3.1] cites
  it; unverified, statement taken from [Abrashkin 2007, §3.1].
- J. Ax, *Zeros of polynomials over local fields — the Galois action*, J. Algebra **15** (1970),
  417–428 — the proof route of 2.1; unverified.
- I. Zhukov, *Higher dimensional local fields*, in *Invitation to higher local fields*, Geom.
  Topol. Monogr. **3** (2000), 5–18 — the P-topology, through HigherLocalClassFieldTheoryFesenko.
- I. Zhukov, *On ramification theory in the case of an imperfect residue field*, Mat. Sb. **194**
  (2003), no. 12, 3–30 — infernal elementary extensions (1.4).
- I. Zhukov and M. Koroteev, *Elimination of wild ramification*, Algebra i Analiz **11** (1999),
  no. 6, 153–177 — the elimination procedure that [Abrashkin 2007, §2.6] adapts.
- J.-P. Serre, *Local Fields*, Springer — IV (lower and upper numbering, Herbrand's function).
