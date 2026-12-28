# Roadmap: the Galois characterization of p-adically closed fields

**Summary.** For every field `K` and every prime `p`, the absolute Galois group `G_K` is
isomorphic to `G_{ℚ_p}` as a profinite group if and only if `K` is elementarily equivalent to
`ℚ_p` in the language of rings. This is the Main Theorem of Efrat and Koenigsmann, the p-adic
analogue of the Artin–Schreier theorem, by which `1 < |G_K| < ∞` holds exactly when `K ≡ ℝ`. One
direction is PadicallyClosedFields Layer 7: a p-adically closed field has the absolute Galois
group of a finite extension of `ℚ_p`, of degree its p-rank. The other direction recovers from
`G_K ≅ G_{ℚ_p}` a valuation `v` on `K` that is henselian of mixed characteristic `(0, p)`, with
residue field `𝔽_p`, `v(p)` least positive and value group elementarily equivalent to `ℤ`; by
the Ax–Kochen–Ershov axiomatization (AxKochenErshov §6.1) this makes `K ≡ ℚ_p`.

The proof follows Gitin, Koenigsmann and Stock, which avoids Galois cohomology. Valuations are
created from rigid elements: if the multiplicative group modulo a subgroup `S ⊇ K^{×p}` has many
elements `x` with `S + xS ⊆ ⋃ xⁱS`, there is a nontrivial valuation whose value group is not
`p`-divisible. Applied to a field with `G_K ≅ ℤ_p ⋊ ℤ_p`, the shape of the Sylow subgroups of
`G_{ℚ_q}` at primes `p ≠ q`, Kummer theory makes every non-`p`-th power rigid. Henseling down
along Sylow subgroups then gives the Galois characterization of henselianity: `K` carries a
henselian valuation tamely branching at `p` exactly when a Sylow pro-`p` subgroup of `G_K` has a
nontrivial closed normal abelian subgroup and is not `C₂`, `ℤ_p` or `ℤ₂ ⋊ C₂`. For
`G_K ≅ G_{ℚ_p}` the canonical henselian valuation of `K` is then shown to have mixed
characteristic, by arithmetic tests on cyclic extensions that tell characteristic `0` from
characteristic `p` and by counting power classes. Its standard decomposition reduces the rest to a
valuation of height one, where Pop's lemma and the Transfer Lemma decide: a henselian field of
mixed characteristic whose value group is `p`-divisible of height one has a perfectoid
completion, so by Fontaine–Wintenberger its absolute Galois group is that of a field of
characteristic `p`, which `G_{ℚ_p}` is not.

Koenigsmann's own theorem on strongly `p`-rigid elements is a milestone of its own: for odd `p`,
a field containing `ζ_p` with an element `a ∉ K^p` such that `K^p + aⁱK^p ⊆ K^p ∪ aⁱK^p` for
`1 ≤ i < p` admits a `p`-henselian valuation with residue characteristic `≠ p` and `v(a)` not
`p`-divisible. It rests on the theory of `p`-henselian valuations, valuations that extend
uniquely to the maximal pro-`p` extension, and on the fact that admitting a nontrivial one is a
first-order property.

The roadmap builds on PadicallyClosedFields (the easy direction, Layer 7), AxKochenErshov (the
axioms of `Th(ℚ_p)` and the definability of `ℤ_p`), SaturationAndQuantifierElimination
(saturated extensions and `ℤ`-groups), LocalFieldsRamificationPartII (henselization, the
ramification tower, decompletion and coarsening), DefectOfValuedFields (henselianity of composed
valuations), PerfectoidSpaces (perfectoid fields and the Fontaine–Wintenberger theorem),
EtaleDualityAndPerverseSheavesPartII (the Artin–Schreier theorem on torsion in absolute Galois
groups) and Completed/LocalGaloisGroups (finite generation of `G_F` for `F/ℚ_p` finite).

Layer 0 collects field-theoretic preliminaries: torsion in absolute Galois groups, cyclic
extensions of degree `p` and `p²`, and small profinite groups. Layer 1 is the theory of
`p`-henselian valuations. Layer 2 creates valuations from rigid elements and proves
Koenigsmann's theorem. Layer 3 is the Galois characterization of henselianity. Layer 4 is the
arithmetic of `ℚ_p` and of mixed-characteristic fields used by the proof: roots of unity, power
classes, the characteristic test, Pop's lemma and the standard decomposition. Layer 5 is the
Transfer Lemma, and Layer 6 the Main Theorem and its corollaries.

## Conventions

- **Valued fields.** As in AxKochenErshov: a valued field is a field `K` with a Mathlib
  `ValuationSubring K`, written `V` or `O`, with maximal ideal `𝔪`, residue field
  `IsLocalRing.ResidueField V` (written `Kv`) and value group `valueGroup V`. The sources write
  the value group additively, as `vK`; statements are translated as in AxKochenErshov, and
  "`vK` is `p`-divisible" means that every `|x|`, `x ≠ 0`, is `|y|^p` for some `y`. Henselian
  means `HenselianLocalRing V`. A valuation is *trivial* when `V = K`. A *coarsening* of `V` is a
  valuation subring `W ⊇ V`; it induces a valuation on `Kw` (LocalFieldsRamificationPartII §5.1).
  Two valuations are *dependent* when they have a common nontrivial coarsening.
- **Galois groups.** `G_K` is Mathlib's `Field.absoluteGaloisGroup K`, a profinite group;
  isomorphisms of absolute Galois groups are isomorphisms of topological groups,
  `ContinuousMulEquiv`. `K(p)` is the maximal pro-`p` Galois extension of `K` in a separable
  closure. `K` is *`p`-closed* when `K = K(p)`, that is, when `K` has no Galois extension of degree
  `p`. A `C_n`-extension is a Galois extension with cyclic group of order `n`. Sylow subgroups of
  profinite groups are Tau Ceti's `TauCeti.IsProPSylow`.
- **Elementary equivalence.** `K ≡ ℚ_p` means elementary equivalence in `Language.ring`, each field
  carrying the structure `FirstOrder.Ring.compatibleRingOfRing`. Elementary equivalence of valued
  fields is in AxKochenErshov's `valLang`.
- **Power classes.** `K^{×p}` is the subgroup of `p`-th powers of `Kˣ`, and `K^p` the set of
  `p`-th powers of `K`, including `0`. `(K^× : K^{×p})` is the index of `K^{×p}` in `K^×`;
  Koenigsmann writes it `[K : K^p]`. For `char K = p`, `℘(x) = x^p − x` is the Artin–Schreier
  map.
- **`ζ_n`** is a primitive `n`-th root of unity. Statements "`ζ_p ∈ K`" include `char K ≠ p`.

## Layer 0: field-theoretic preliminaries

### 0.1 Torsion in absolute Galois groups

The Artin–Schreier theorem is EtaleDualityAndPerverseSheavesPartII §5.9's: a subfield `k` of an
algebraically closed field `C` with `1 < [C : k] < ∞` is real closed and `[C : k] = 2`, and the
absolute Galois group of a field has an element of prime order `ℓ` only for `ℓ = 2` and a formally
real field. In the form used here (Gitin–Koenigsmann–Stock Thm. 1.1): `G_K` is finite exactly
when it is trivial or of order `2`, and in the second case `K` is real closed (Mathlib
`IsRealClosed`). A nontrivial torsion element of `G_K` has order `2`, and its fixed field is real
closed.

- *Normal subgroups of order two.* If `G_F` is pro-`2` and `F` is not real closed, then `G_F` has
  no normal subgroup of order `2` (Gitin–Koenigsmann–Stock Lem. 2.56). Route: the fixed field `R`
  of such a subgroup is real closed and Galois over `F`; a quadratic extension `F(√x) ⊆ R` has two
  orderings, with `√x` positive in one and negative in the other, and both extend to `R` through
  its Galois conjugates, contradicting the uniqueness of the ordering of `R`.

**Checks.**

- `G_ℝ ≅ C₂`, and `ℝ ∩ ℚᵃˡᵍ` is real closed with the same absolute Galois group.
- Gitin–Koenigsmann–Stock Cor. 1.4: `1 < |G_K| < ∞` holds exactly when `K ≡ ℝ`, by the
  completeness of the theory of real closed fields (K3BlochGroups §5.8, cited by this Check only;
  no target uses it). It is the archimedean
  model of the Main Theorem.
- Lem. 2.56 needs `F` not real closed: `G_ℝ ≅ C₂` is itself a normal subgroup of order `2`.

### 0.2 Cyclic extensions of degree `p` and `p²`

Multiplicative Hilbert 90 and Kummer theory for `C_p`-extensions when `ζ_p ∈ K` are Mathlib's
(`groupCohomology.isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units`, `isCyclic_tfae`); additive
Hilbert 90 for cyclic extensions, in the form "trace zero exactly when `x = g y − y`", is Tau
Ceti's `TauCeti.exists_apply_sub_eq_iff_trace_eq_zero` (Gitin–Koenigsmann–Stock
Thms. 3.22–3.24). Artin–Schreier theory when `char K = p`, the analogue of `isCyclic_tfae` for
`C_p`-extensions in characteristic `p`, is not in Mathlib at the pin and is built here, under a
proposed name such as isCyclic_charP_tfae. Build:

- In characteristic `p`, every `C_p`-extension `L/K` is contained in a `C_{p²}`-extension
  (Gitin–Koenigsmann–Stock Lem. 3.25). Route: for `L = K(x)` with `x^p − x = a`,
  `b = −x^{p−1}` has trace `1`, so `b^p − b` has trace `0`; additive Hilbert 90 gives `c` with
  `b^p − b = σ(c) − c`, and `L(y)` with `y^p − y = c` is cyclic of degree `p²` over `K`, since a
  second `C_p`-subextension would make `σ(e) − e = b + j` with `j ∈ 𝔽_p`, of trace `1`.
- If `ζ_p ∈ K` and `L/K` is a `C_p`-extension, `L` embeds in a `C_{p²}`-extension of `K` exactly
  when `ζ_p` is a norm from `L` (Gitin–Koenigsmann–Stock Lem. 3.26).

The property "every `C_p`-extension of `K` embeds in a `C_{p²}`-extension" depends only on `G_K`;
4.2 shows it fails for `ℚ_p(ζ_p)`, so `G_{ℚ_p(ζ_p)}` is not the absolute Galois group of a field
of characteristic `p`.

**Checks.**

- `𝔽_p((t))`: the extension by a root of `x^p − x − t⁻¹` embeds in a `C_{p²}`-extension, by the
  route above.
- `ℚ(i)/ℚ` does not embed in a `C₄`-extension of `ℚ`, since `−1` is not a sum of two rational
  squares; with `ζ₂ = −1` this is the case `p = 2` of the norm criterion.

### 0.3 Small profinite groups

A profinite group is *small* when it has finitely many open subgroups of each index
(Gitin–Koenigsmann–Stock, after Cor. 3.17). Build:

- A topologically finitely generated compact group is small: this is Tau Ceti's
  `TauCeti.IsTopologicallyFinitelyGenerated.finite_openSubgroup_index_eq`.
- An open subgroup of a small group is small, and a continuous quotient of a small group is small.
- `G_F` is small for every finite extension `F` of `ℚ_p`: it is topologically finitely generated,
  Tau Ceti's `TauCeti.isTopologicallyFinitelyGenerated_fieldAbsoluteGaloisGroup`
  (Completed/LocalGaloisGroups Layer 7), and the previous citation applies.
- If `G_K` is small and `char K ≠ q`, then `K^×/K^{×q}` is finite (Gitin–Koenigsmann–Stock
  Lem. 3.19). Route: `L = K(ζ_q)` has finitely many `C_q`-extensions, so `L^×/L^{×q}` is finite by
  Kummer theory, and the norm `L^×/L^{×q} → K^×/K^{×q}` is surjective because `[L : K]` is prime
  to `q`.

**Checks.**

- `ℤ̂` is small, with exactly one open subgroup of each index.
- A free profinite group on countably many generators is not small: it has infinitely many open
  subgroups of index `2`.

### 0.4 Dependent valuations and approximation

Two nontrivial valuations on `K` induce the same topology exactly when they are dependent, and the
approximation theorem holds for finitely many pairwise independent nontrivial valuations: given
`x_i ∈ K` and values `γ_i`, some `x` has `v_i(x − x_i) > γ_i` for all `i` (Gitin–Koenigsmann–Stock
Facts 2.41–2.42, citing Engler–Prestel §2.3 and Thm. 2.4.1). Route: for dependent valuations the
common nontrivial coarsening induces the topology of both; for independent ones the rings
`O_{v_i}` have intersection whose localizations at its maximal ideals are the `O_{v_i}`, and the
Chinese remainder theorem in that intersection gives the approximation, which separates the
topologies.

**Checks.**

- The `p`-adic and `q`-adic valuations of `ℚ`, `p ≠ q`, are independent and induce different
  topologies.
- On `ℚ_p((t))`, the composed valuation and the `t`-adic valuation are dependent (the second is a
  coarsening of the first) and induce the same topology.

### Dependencies

EtaleDualityAndPerverseSheavesPartII §5.9; Completed/LocalGaloisGroups; Tau Ceti
`TauCeti.IsTopologicallyFinitelyGenerated.finite_openSubgroup_index_eq`,
`TauCeti.isTopologicallyFinitelyGenerated_fieldAbsoluteGaloisGroup`,
`TauCeti.exists_apply_sub_eq_iff_trace_eq_zero`; Mathlib `IsRealClosed`, `ValuationSubring`,
`Field.absoluteGaloisGroup`, `isCyclic_tfae`,
`groupCohomology.isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units`, `Algebra.norm`,
`Algebra.trace`, `OpenSubgroup`, `Subgroup.index`.

## Layer 1: `p`-henselian valuations

### 1.1 Definition and criteria

`IsPHenselian p V`: `V` extends uniquely to every finite Galois extension of `K` of `p`-power
degree, equivalently to `K(p)` (Koenigsmann 1995b, Introduction; Gitin–Koenigsmann–Stock
Def. 2.36). Henselian valuations are `p`-henselian for every `p`.

- *Relative algebraic closures and composition* (Koenigsmann 1995b Obs. 1.1): if `(F, v)` is
  `p`-henselian and `F' ⊆ F` is relatively algebraically closed, then `v|F'` extends uniquely to
  `F̃' ∩ F(p)`, where `F̃'` is the algebraic closure of `F'` in that of `F` (Koenigsmann writes
  "`Ω`-henselian" for "extends uniquely to `Ω`"); if `w` is a coarsening of `v` and `v̄` the
  valuation induced on `Fw`, then `v` is `p`-henselian exactly when `w` is `p`-henselian and `v̄`
  extends uniquely to the extension of `Fw` induced by `F(p)`.
- *Hensel and Newton* (Prop. 1.2): `v` is `p`-henselian exactly when Hensel's lemma holds for
  polynomials over `O` splitting over `F(p)`, exactly when Newton's lemma holds for them, exactly
  when `F = Fʰ ∩ F(p)` for a henselization `Fʰ` (LocalFieldsRamificationPartII §1.3). Route: the
  height-one case by density of `F` in `Fʰ` and Newton's lemma, finite height by induction through
  the composition statement, and the general case by passing to the relative algebraic closure of
  the prime field adjoined the coefficients.
- *Degree `p` suffices* (Prop. 1.3, after Wadsworth; Gitin–Koenigsmann–Stock Lem. 2.37): `v` is
  `p`-henselian exactly when it extends uniquely to every Galois extension of degree `p`. Route:
  if `v` has `r > 1` prolongations to a Galois `p`-extension `F/K` with group `G`, choose a maximal
  subgroup `N` containing the decomposition group; it is normal of index `p`, and the transitive
  action of `N` on the prolongations gives `|G| = r·|D| = |N|`.
- *Criteria by `p`-th powers* (Prop. 1.4): (a) if `char Kv ≠ p` and `ζ_p ∈ K`, then `v` is
  `p`-henselian exactly when `1 + 𝔪 ⊆ K^p` (Gitin–Koenigsmann–Stock Cor. 2.39); (b) if
  `char K = p`, exactly when `𝔪 ⊆ ℘(K)`; (c) if `char K = 0`, `char Kv = p`, `ζ_p ∈ K` and `v` has
  height one, exactly when `1 + p²𝔪 ⊆ K^p`.
- *Uniform criterion* (Thm. 1.5): if `ζ_p ∈ K` or `char K = p`, then `v` is `p`-henselian exactly
  when `1 + p²𝔪 ⊆ K^p` and `𝔪 ⊆ ℘(K) + p𝔪`. Route: in mixed characteristic decompose `v` through
  the coarsening `⋃_{p ∈ 𝔪_w} O_w` with residue characteristic `p` and the coarsening
  `⋂_{p ∈ O_wˣ} O_w` with residue characteristic `0` (LocalFieldsRamificationPartII §5.1), apply
  the composition statement and (a)–(c), and approximate roots of `X^p − X − a` in the completion
  of the middle valuation.

**Checks.**

- `ℚ_p` with `ℤ_p` and `𝔽_p((t))` with `𝔽_p[[t]]` are `p`-henselian. `ℚ` with `ℤ_(2)` is not
  `2`-henselian: `−7 ≡ 1 mod 8` is a square in `ℚ₂`, so `2` splits in `ℚ(√−7)` and `ℤ_(2)` has two
  prolongations.
- A valuation with `p`-closed `K` is `p`-henselian, since `K(p) = K`; so `p`-henselian does not
  imply henselian (Koenigsmann 1995b Rem. 2.3 gives a field `p`-henselian for every `p` and not
  henselian).
- Criterion (a) needs `char Kv ≠ p`: `ℚ_p(ζ_p)` is henselian, but `ζ_p ∈ 1 + 𝔪` is not a `p`-th
  power there, since `[ℚ_p(ζ_{p²}) : ℚ_p] = p(p − 1)`.

### 1.2 The `p`-topology and the elementarity of `p`-henselianity

Assume `ζ_p ∈ K` or `char K = p`, and write `K^{(p)}` for `K^{×p}` in the first case and `℘(K)` in
the second. The *`p`-topology* `τ_p` is the coarsest topology in which `K^{(p)}` is open and the
affine maps `x ↦ ax + b`, respectively the Möbius maps, are continuous (Koenigsmann 1995b §2).

- *Topological criterion* (Thm. 2.1): for a nontrivial valuation `v` with topology `τ_v` and
  `K ≠ K(p)`, `τ_v = τ_p` exactly when some nontrivial coarsening of `v` is `p`-henselian. The
  sets `(aK^{(p)} + b) ∩ (cK^{(p)} + d)` with `a, c ≠ 0` (for `char K ≠ p`), respectively the
  images `{(ax + b)/(cx + d) | x ∈ K^{(p)}}` with `ad − bc ≠ 0` (for `char K = p`), then form a
  base of `τ_p`. Route: if `τ_v = τ_p`, take an `O`-ideal `A` maximal with `1 + A ⊆ K^p`
  (respectively `A ⊆ ℘(K)`); `b² ∈ A` implies `pb ∈ A`, so either `A` is prime and its coarsening
  is `p`-henselian by 1.1 (a), or the coarsest coarsening with residue characteristic `p` is
  `p`-henselian by 1.1 (c) and Thm. 1.5. Conversely, `K^{(p)}` is `τ_v`-open by 1.1, and the set
  `a(1 − K^p) ∩ a²(1 − K^p)`, for `a ∈ p²𝔪 \ K^p`, is a `τ_p`-neighbourhood of `0` inside `𝔪`.
- *Kowalsky–Dürbaum–Fleischer.* A field topology is a V-topology, that is, for every
  neighbourhood `W` of `0` there is a neighbourhood `U` of `0` with `xy ∈ U ⇒ x ∈ W ∨ y ∈ W`,
  exactly when it is induced by a nontrivial valuation or a nontrivial absolute value; and "the
  topology with a given uniformly definable base is a V-topology" is a first-order condition on the
  parameters (Koenigsmann 1995b, proof of Cor. 2.2, citing Prestel–Ziegler 1978).
- *Elementarity* (Cor. 2.2): admitting a nontrivial `p`-henselian valuation is expressed by one
  sentence of `Language.ring` within the class of fields `K ≠ K(p)` with `ζ_p ∈ K` or
  `char K = p`, except for `p = 2` and `K` euclidean (ordered, with every positive element a
  square). Route: the sentence says that `τ_p`, with the base of Thm. 2.1, is a V-topology; an
  archimedean absolute value is excluded because a neighbourhood of `1` inside `K^p` would generate
  the positive cone, forcing `p = 2` and `K` euclidean, or generate `K^×`.

**Checks.**

- `ℝ` is euclidean and not `2`-closed, and its `2`-topology is the order topology, a V-topology
  from an archimedean absolute value; yet `ℝ` has no nontrivial `2`-henselian valuation, since
  `G_ℝ` is pro-`2` and a henselian valuation on `ℝ` would be convex for its archimedean ordering.
  The euclidean exception is needed.
- Koenigsmann 1995b Rem. 2.3 (after Prestel–Ziegler): henselianity is not elementary, so no
  analogue of Cor. 2.2 holds for henselian valuations.
- `ℚ_p(ζ_p)` satisfies the sentence of Cor. 2.2; so does every field elementarily equivalent to
  it.

### 1.3 The canonical `p`-henselian valuation

Let `K ≠ K(p)` with `ζ_p ∈ K` or `char K = p`. Partition the `p`-henselian valuation rings of `K`
into `𝓗₁^p`, those with residue field not `p`-closed, and `𝓗₂^p`, those with `p`-closed residue
field (Koenigsmann 1995b Prop. 3.1).

- Two nontrivial `p`-henselian valuations on `K` are dependent: by Thm. 2.1 both induce `τ_p`, and
  valuations inducing the same topology are dependent (0.4).
- `𝓗₁^p` is linearly ordered by inclusion, every member of `𝓗₁^p` contains every member of
  `𝓗₂^p`, `𝓗₂^p` is upward directed with a largest element when nonempty, and `𝓗₁^p` has a least
  element when `𝓗₂^p` is empty (Prop. 3.1). Route: as Gitin–Koenigsmann–Stock Lem. 2.51 (3.2),
  with dependence of `p`-henselian valuations in place of F. K. Schmidt's theorem: for
  incomparable `u`, `v` with finest common coarsening `w`, the induced valuations on `Kw` are
  independent and `p`-henselian (1.1), so `Kw` is `p`-closed, and a `p`-closed field has
  `p`-closed residue fields under `p`-henselian valuations by lifting Kummer, respectively
  Artin–Schreier, polynomials.
- The *canonical `p`-henselian valuation* `v_K^p` is the largest member of `𝓗₂^p` if `𝓗₂^p` is
  nonempty, and the least member of `𝓗₁^p` otherwise. It is nontrivial exactly when `K` admits a
  nontrivial `p`-henselian valuation, and it is fixed by every automorphism of `K`.

The definability of `O_{v_K^p}` in `Language.ring` (Koenigsmann 1995b Thm. 3.2, by Beth's
theorem) is not used by this roadmap and is not built here.

**Checks.**

- For `K = ℚ_p(ζ_p)`, `v_K^p` is the `p`-adic valuation: `𝔽_p` has an Artin–Schreier extension,
  so no `p`-henselian valuation of `K` has `p`-closed residue field, `𝓗₂^p` is empty, and the
  `p`-adic valuation, with finite residue field, has no proper refinement.
- For `K = ℂ((t))`, `K(p) = K(t^{1/p^∞})`, the `t`-adic valuation is henselian with `p`-closed
  residue field `ℂ`, the trivial valuation has residue field `K`, not `p`-closed, and `v_K^p` is
  the `t`-adic valuation.

### Dependencies

LocalFieldsRamificationPartII §1.3 and §5.1; Mathlib `ValuationSubring`, `HenselianLocalRing`,
`IsGalois`, `Module.finrank`, `IsPrimitiveRoot`, `Valued`; Layer 0.

## Layer 2: valuations from rigid elements

### 2.1 Compatible valuations and rigid elements

Fix subgroups `S ≤ H ≤ K^×`. Following Gitin–Koenigsmann–Stock §2.4.1 (after Efrat's book):

- `Val(S)` is the set of valuation rings `O` with `1 + 𝔪 ≤ S`, and `Val(S, H)` its subset with
  `Oˣ ≤ H` (Def. 2.57). `Val(S) \ Val(S, H)` is linearly ordered and coarser than every member of
  `Val(S, H)`; `Val(S, H)` is closed under refinement and every nonempty subset has a finest common
  coarsening in it (Prop. 2.58).
- `O⁻(S, H) = (1 − S) \ H`, `O⁺(S, H) = {x ∈ H | x·O⁻(S, H) ⊆ O⁻(S, H)}` and
  `O(S, H) = O⁻ ∪ O⁺` (Def. 2.59). `Val(S, H)` is nonempty exactly when `O(S, H)` lies in it,
  exactly when `O(S, H)` is the valuation ring of the coarsest member (Prop. 2.60).
- `x ∈ K^×` is *`S`-rigid* when `S + xS ⊆ S ∪ xS`, and `A(S) = {x | 1 − x, 1 − x⁻¹ ∉ S}`
  (Def. 2.61). `Val(S, H)` is nonempty exactly when `−1 ∈ H`, `A(S) ⊆ H` and
  `O⁻(S, H)·O⁻(S, H) ⊆ 1 − S`, exactly when every `x ∉ H` is rigid and the same closure property
  holds (Prop. 2.62).
- The *non-rigid hull* `H_S = ⟨−1, S, A(S)⟩` (Def. 2.63). If `a, b ∈ O⁻(S, H)` violate the closure
  property then `a² ∈ S` and `O⁻(S, ⟨H, a⟩)` satisfies it (Lem. 2.64). `Val(S, H)` is nonempty
  exactly when `H_S ≤ H` (if `Val(S, H_S)` is nonempty) or `H` contains an index-two enlargement
  `⟨H_S, a⟩` as in Lem. 2.64 (Thm. 2.65).
- If no element of `K^×/S` has order `2`, there is a nontrivial valuation `v` with
  `v(K^×) ≠ v(S)` exactly when `H_S ≠ K^×` (Cor. 2.66).

Route: the constructions are explicit and the proofs are computations with `O(S, H)`. Gitin,
Koenigsmann and Stock cite Efrat's book (Thm. 11.3.6, Prop. 11.4.2, Thms. 11.4.4–11.4.5) for
them; the same computations, for `S` the group `T` of Arason–Elman–Jacob, are their §§2–3, where
Thm. 3.8 gives the finest `T`-coarse `T`-compatible valuation ring and Thm. 3.9 the bound
`[U_F(T)·T : ⟨B_F(T)⟩] ≤ 2` and the criterion for `O_F(H, T)` to be a valuation ring.

**Checks.**

- For `S = 1 + 𝔪_v` and `H = O_vˣ`, `O⁻ = 𝔪_v`, `O⁺ = O_vˣ`, `O(S, H) = O_v`, and `A(S) = O_vˣ`.
- `S = K^×`: every valuation is `S`-compatible, and Cor. 2.66 gives nothing since
  `v(S) = v(K^×)`. `S = 1`: `A(S) = K^×`, so `H_S = K^×`.
- Ware's 2-henselian valuations: if `char K ≠ 2`, a valuation ring with `1 + 𝔪 ⊆ K²` is
  2-henselian (Ware 1981 Lem. 4.3), and for `B = B(K²)` there is such a valuation ring with
  `(UK² : B) ≤ 2` (Thm. 4.4 (1)).

### 2.2 `p`-rigid elements

Fix a prime `p` and `−1 ∈ S ≤ K^×`. `x ∈ K^×` is *`p`-rigid* when `S + xS ⊆ ⋃_{0 ≤ i < p} xⁱS`,
and the *non-`p`-rigid hull* `T_S` is generated by `S` and the elements that are not `p`-rigid
(Gitin–Koenigsmann–Stock Def. 2.67). `T_S ≤ H_S`.

- If `K^{×p} ≤ S`, then any two elements of `A(S)` have `𝔽_p`-linearly dependent classes in
  `K^×/T_S`; so `(H_S : T_S) ≤ p` (Lem. 2.68). Route: the sign function
  `χ(x) = 1 − i⁻¹` for `1 − x ∈ xⁱS`, `i ≠ 0`, and `χ(x) = 0` for `1 − x ∈ S`, is multiplicative
  on independent pairs with a nonzero value and never takes the value `1`.
- *Creating valuations from `p`-rigid elements* (Thm. 2.69): if `K^{×p} ≤ S` and
  `(K^× : T_S) > p`, then `K` has a nontrivial valuation whose value group is not `p`-divisible.
  Route: for `p = 2`, `T_S = H_S` and Thm. 2.65; for odd `p`, Lem. 2.68 and Cor. 2.66.

**Checks.**

- For a valuation `v` and `S = O_vˣ·K^{×p}`, every `x ∉ S` is `p`-rigid; if `vK` is `p`-divisible
  then `S = K^×` and the example is empty.
- For `K = ℚ_q` with `q ≠ p`, `ζ_p ∈ K`, and `p` odd or `p = 2` and `q ≡ 1 mod 4`, and `S = K^{×p}`:
  `K^× ≅ q^ℤ × μ_{q−1} × (1 + qℤ_q)` with the last factor `p`-divisible, so `(K^× : K^{×p}) = p²`;
  every `x ∉ S` is `p`-rigid, and Thm. 2.69 returns the `q`-adic valuation.

### 2.3 Strongly `p`-rigid elements

In this section and the next, `p` is odd, `char K ≠ p`, `ζ_p ∈ K` and `K ≠ K^p` (Koenigsmann 1995
Setting). `a ∈ K \ K^p` is *strongly `p`-rigid* when `K^p + aⁱK^p ⊆ K^p ∪ aⁱK^p` for
`i = 1, …, p − 1` (Definition, p. 167). *`p`-rigid*, after Ware: the norms from `K(a^{1/p})` lie in
`⋃_{0 ≤ i < p} aⁱK^p`.

- If `v` is `p`-henselian with `char Kv ≠ p` and `v(a) ∉ pvK`, then `a` is strongly `p`-rigid
  (Example 1 and the remark after the Definition). This holds for every prime `p`, including
  `p = 2`: `v(x^p) ≠ v(a y^p)`, and `1 + 𝔪 ⊆ K^p` by 1.1 (a).
- *Strongly `p`-rigid calculus* (Prop. 1.1): for `(K^× : K^{×p}) > p`, `a` is strongly `p`-rigid
  exactly when `K^p + aK^p + ⋯ + a^{p−1}K^p ⊆ K^p ∪ aK^p ∪ ⋯ ∪ a^{p−1}K^p`, exactly when every sum
  `a^{i₁}K^p + ⋯ + a^{i_r}K^p` with `0 ≤ i₁ < ⋯ < i_r ≤ p − 1` lies in `a^{i₁}K^p ∪ ⋯ ∪ a^{i_r}K^p`;
  for `(K^× : K^{×p}) = p` the first and third conditions are still equivalent. Route: otherwise the
  sums of `p`-th powers form a proper subfield of index `p`, which happens only in characteristic
  `p` or for finite fields (Koenigsmann 1995 cites its reference [Jo], Cor. (2.9)).
- *The set `I`* (Lem. 1.2): for strongly `p`-rigid `a` with `1 − a ∈ K^p`, the set
  `I = (K^p − 1) ∩ a(K^p − 1)` satisfies `aI ⊆ I`, `1 − I ⊆ K^p`, `1 − a + I ⊆ K^p`,
  `1 + I ± a·I ⊆ K^p`, `aI ± a²I ⊆ I`, `a²·I·I ⊆ I`, and for every `x`, `x^p ∈ a⁻²I` or
  `x^{−p} ∈ a⁻²I` ((a)–(g)).

**Checks.**

- On `ℚ_q(ζ_p)`, `q ≠ p`, a uniformizer is strongly `p`-rigid, by the first bullet.
- `p`-rigid does not imply strongly `p`-rigid (Koenigsmann 1995, after the Definition): in a finite
  field `F` with `ζ_p ∈ F`, every `a ∉ F^p` is `p`-rigid (Example 2, `(F^× : F^{×p}) = p`), but
  `x^p + 2y^p = 4z^p` has a nontrivial solution in almost all finite fields, so `a = 2` is not
  strongly `p`-rigid when `2 ∉ F^p`.

### 2.4 Koenigsmann's theorem

- *Local rings generated by powers* (Koenigsmann 1995 Lem. 2.1): for a local ring `A` with residue
  field `k` and `d ∈ ℕ` with `char k ∤ d`, and `d! ∈ Aˣ` if `char A = 0`, the subring generated by
  `d`-th powers is `A` exactly when that of `k` is `k`; this holds whenever `k` is infinite.
- *Main theorem* (Koenigsmann 1995, p. 167): if `a ∈ K \ K^p` is strongly `p`-rigid, then `K`
  admits a `p`-henselian valuation `v` with `char Kv ≠ p` and `v(a) ∉ pvK`. Route
  (§2): replace `a` by `a⁻¹` to get `1 − a ∈ K^p`; in an `ℵ₁`-saturated elementary extension
  `K*` (SaturationAndQuantifierElimination §0.3), `O = ⋃ₙ a⁻ⁿI` is a proper subring with
  `x^p ∈ O` or `x^{−p} ∈ O` for all `x`, and the valuation ring `O*` it generates is integral over
  it; after replacing `a` by `z^p a` for `z ∈ 𝔪_O` and by `(p!)^p a`, Lem. 2.1 gives `O* = O`,
  and a prime ideal inside `⋂ₙ aⁿI` gives a nontrivial `p`-henselian valuation on `K*` by 1.1 (a);
  1.2 (Cor. 2.2 of Koenigsmann 1995b) brings one down to `K`. The canonical `p`-henselian valuation
  `v_K^p` (1.3), or its coarsenings with residue characteristic `p` and `0` when `char Kv_K^p = p`,
  then has the stated properties.
- *Strong rigidity implies rigidity* (Cor. 2.2): a strongly `p`-rigid element is `p`-rigid.

**Checks.**

- The converse of the Main theorem is the first bullet of 2.3, so for `p` odd and `ζ_p ∈ K` the
  theorem characterizes the elements that are non-`p`-divisible for some `p`-henselian valuation
  of residue characteristic `≠ p`.
- In characteristic `p` there are no strongly `p`-rigid elements, as `1, a, …, a^{p−1}` are
  linearly independent over the subfield `K^p`; the setting excludes it.

### 2.5 Pairs of `p`-rigid elements

As in 2.3–2.4, `p` is odd (Koenigsmann 1995 Setting). Koenigsmann 1995 Prop. 3.1: if `char K ≠ p`,
`ζ_p ∈ K`, `(K^× : K^{×p}) < ∞`, and `a, b ∈ K \ K^p` have `𝔽_p`-independent classes in `K^×/K^{×p}`
with every `aⁱbʲ`, `(i, j) ≠ (0, 0)`, `p`-rigid, then `a` or `b` is strongly `p`-rigid. Route:
"`p`-rigid calculus" on the exponents of `a` and `b`, with the fact, cited there, that a subgroup
`G` of finite index in `K^×` has `K = G − G`, for the subclaim `b ∈ K^p + aK^p + a^kK^p`. Combined
with 2.4, a field with `(K^× : K^{×p}) = p²` all of whose non-`p`-th powers are `p`-rigid carries a
`p`-henselian valuation with residue characteristic `≠ p` and value group not `p`-divisible.

**Checks.**

- `ℚ_q(ζ_p)`, `q ≠ p`: `(K^× : K^{×p}) = p²`, and every non-`p`-th power is `p`-rigid by
  Koenigsmann 1995 Example 3, since the `q`-adic valuation is `p`-henselian with finite residue
  field `k`, `(k^× : k^{×p}) = p`.

### Dependencies

SaturationAndQuantifierElimination §0.3; Mathlib `ValuationSubring`, `Subgroup`, `IsLocalRing`;
Layer 1.

## Layer 3: henselian valuations from absolute Galois groups

### 3.1 Absolute ramification

For a valued field with a fixed prolongation to `Kˢ`, the decomposition, inertia and ramification
groups `D_K ⊇ I_K ⊇ R_K` are LocalFieldsRamificationPartII §2.2's `D ⊇ I ⊇ W`, with
`D/I ≅ G_{Kv}`, and §3.3 gives the tame complement. Build from them (Gitin–Koenigsmann–Stock
Facts 2.20–2.22, Thm. 2.27):

- `D_K/R_K ≅ Hom(wKˢ/vK, μ) ⋊ G_{Kv}`, with `G_{Kv}` acting naturally, and
  `Hom(wKˢ/vK, μ) ≅ ∏_{q ≠ char Kv} ℤ_q^{r_q}`, `r_q = dim_{𝔽_q}(vK/qvK)`. `R_K` is trivial when
  `D_K` is pro-`q` for a prime `q ≠ char Kv`.
- Every Sylow pro-`q` subgroup of `G_{ℚ_p}`, `q ≠ p`, is isomorphic to `ℤ_q ⋊ ℤ_q`, with a
  topological generator of the right factor acting on the inertia factor by multiplication by the
  component `u` of `p` in `1 + qℤ_q` under `ℤ_q^× = μ_{q−1} × (1 + qℤ_q)` (by `p` itself when
  `q = 2`), a unit of infinite order (Prop. 2.29; Rem. 2.30 says "raising to the power `p`", which
  is right only when `q = 2` or `p ≡ 1 mod q`: for `p = 2`, `q = 3`, `u = −2`). The generator is
  not the Frobenius `x ↦ x^p`: the residue field of the fixed field is `⋃_{q ∤ n} 𝔽_{p^n}`. Every
  closed normal subgroup not contained in `ℤ_q × 1` is non-abelian, because it meets `ℤ_q × 1`
  nontrivially and the centralizer of `ℤ_q × 1` is `ℤ_q × 1` itself (proof of the Main Theorem,
  Step 1.1, which lists only the product subgroups).

**Checks.**

- `G_{ℂ((t))} ≅ ℤ̂` and, for the Puiseux field over `k` of characteristic `0`, `G_K ≅ G_k`
  (Ex. 2.28).
- `ℤ_q ⋊ ℤ_q` is non-abelian: `u` is not `1`, since `p` is not a root of unity.

### 3.2 Dependence, F. K. Schmidt and the canonical henselian valuation

- Dependence, topology and approximation are 0.4's.
- *F. K. Schmidt* (Thm. 2.48): a field with two independent nontrivial henselian valuations is
  separably closed. Route: by the approximation theorem (0.4), approximate a separable irreducible
  `f` by `g` close to `f` for one valuation and close to a split polynomial for the other; by
  continuity of roots and Krasner's lemma (LocalFieldsRamificationPartII §4.1) `f` splits.
- For `K ≠ Kˢ`, `H₁(K)` is the set of henselian valuation rings with residue field not separably
  closed and `H₂(K)` those with separably closed residue field (Def. 2.50). `H₁(K)` is nonempty and
  linearly ordered, every member of `H₁(K)` contains every member of `H₂(K)`, every nonempty subset
  of `H₂(K)` has a finest common coarsening in `H₂(K)`, and `H₁(K)` has a least element when
  `H₂(K)` is empty (Lem. 2.51). Composites of henselian valuations are DefectOfValuedFields
  §1.5's (Fact 2.45).
- The *canonical henselian valuation* `v_K` is the largest member of `H₂(K)` if it is nonempty and
  the least member of `H₁(K)` otherwise; `H(K) = H₁(K) ∪ {O_{v_K}}`, and every member of `H(K)` is
  comparable to every henselian valuation (Def. 2.52).

**Checks.**

- The henselian valuations on `ℚ_p` are the trivial and the `p`-adic one, and `v_{ℚ_p}` is the
  `p`-adic valuation (Ex. 2.53).
- `ℂ_p` with its `p`-adic valuation and with one transported from `ℂ_q`, `q ≠ p`, has two
  independent henselian valuations and is algebraically closed (Ex. 2.49).

### 3.3 Henseling down

- *Henseling Down* (Gitin–Koenigsmann–Stock Thm. 2.54, after Koenigsmann 2003 Prop. 3.1): for
  `L/K` algebraic with `L` not separably closed and `O_w ∈ H(L)`, the restriction `w|K` lies in
  `H(K)` when (i) `L/K` is normal, (ii) `L/K` is finite, or (iii) `G_L` is a Sylow pro-`p` subgroup
  of `G_K`, and for `p = 2` no proper coarsening of `w` has real closed residue field. Route:
  (i) by the conjugacy of prolongations, (ii) through the normal hull and the Artin–Schreier
  theorem (0.1) for the residue field, (iii) as in the source, from (i)–(ii).
- If `O_w ∈ H₁(K)` has real closed residue field, every henselian refinement in `H₁(K)` has real
  closed residue field, and there is a coarsest henselian valuation with real closed residue field
  (Fact 2.55, citing Engler–Prestel p. 109). Route: henselian valuation rings are convex for every
  ordering.

**Checks.**

- `L` must not be separably closed: the `p`-adic valuation of `ℚᵃˡᵍ` is henselian, and its
  restriction to `ℚ`, `ℚᵃˡᵍ/ℚ` normal, is not.
- (i) for `ℚ_p(ζ_p)/ℚ_p` returns the `p`-adic valuation of `ℚ_p`, which is `v_{ℚ_p}` (3.2).

### 3.4 Tamely branching valuations and the classical case

A valuation is *tamely branching at `p`* when `char Kv ≠ p`, `vK ≠ pvK`, and `p²` divides the
order of `G_{Kv}` whenever `(vK : pvK) = p` (Gitin–Koenigsmann–Stock Def. 3.28). Here "`p²`
divides the order" means that `Kv` has a finite Galois extension of degree divisible by `p²`.

- If `v` is henselian and tamely branching at `p` and `w` is its prolongation to the fixed field `L`
  of a Sylow pro-`p` subgroup `P`, then `I_L ≅ ℤ_p^{dim(wL/pwL)}` is a nontrivial closed normal
  abelian subgroup of `P = I_L ⋊ G_{Lw}`, and `P` is not `C₂`, `ℤ_p` or `ℤ₂ ⋊ C₂` (Lem. 3.32).
- If `G_K ≅ ℤ_p ⋊ ℤ_p`, every finite extension of `K` has absolute Galois group of the same shape
  (Lem. 3.34).
- *Classical case* (Prop. 3.33): if `G_K ≅ ℤ_p ⋊ ℤ_p`, and `√−1 ∈ K` when `p = 2`, then `K` admits a
  henselian valuation tamely branching at `p`. Route, in the source's six steps: `char K ≠ p` and
  `ζ_p ∈ K`, so `dim K^×/K^{×p} = 2` (Kummer theory and Artin–Schreier theory, 0.2); every
  non-`p`-th power is `p`-rigid for `S = K^{×p}`, since `S + xS` lies in the norms from
  `K(x^{1/p})`; Thm. 2.69 creates `v` with `vK ≠ pvK`; `char Kv ≠ p`; `v` is henselian, by
  Lem. 2.37 (1.1) and Lem. 3.34; and `v` is tamely branching.
- If `v` is henselian and tamely branching at `p`, some member of `H(K)` is tamely branching at
  `p`, and for `p = 2` one with no proper coarsening having real closed residue field (Lem. 3.35,
  after Engler–Prestel Lem. 5.4.6).
- Restrictions of tamely branching valuations along algebraic extensions are tamely branching
  (Lem. 3.36), by `dim_{𝔽_p}(Δ/pΔ) ≥ dim_{𝔽_p}(Γ/pΓ)` for `p`-torsion-free `Δ ≤ Γ` with `Γ/Δ`
  torsion.

**Checks.**

- `ℚ_q`, `q ≠ p`, with `ζ_p`: the `q`-adic valuation is tamely branching at `p`; `ℚ_p` with its
  `p`-adic valuation is not, since its residue characteristic is `p`.
- `k((t))` with `k` algebraically closed of characteristic `0`: `vK = ℤ`, `(vK : pvK) = p`, and
  `G_k` trivial, so the `t`-adic valuation is not tamely branching; correspondingly
  `G_K ≅ ℤ̂` has Sylow subgroup `ℤ_p`, an excluded shape.

### 3.5 The Galois characterization of henselianity

*Theorem* (Gitin–Koenigsmann–Stock Thm. 3.29): `K` admits a henselian valuation tamely branching at
`p` exactly when `G_K` has a Sylow pro-`p` subgroup `P`, not isomorphic to `C₂`, `ℤ_p` or
`ℤ₂ ⋊ C₂`, with a nontrivial closed normal abelian subgroup `N`. The forward direction is
Lem. 3.32. The converse is Cor. 3.37. Route: by 0.1 `N` is torsion-free unless `p = 2` and
`√−1 ∉ Fix N`, a case removed by passing to `K(√−1)` with Henseling Down (ii), Lem. 3.36 and
Lem. 2.56 (0.1). If `N` is not procyclic it contains `N₀ ≅ ℤ_p × ℤ_p` and the classical case
applies to `Fix N₀`; if `N ≅ ℤ_p`, choose `σ ∈ P \ N` with `⟨N, σ⟩ ≅ ℤ_p ⋊ ℤ_p` and apply the
classical case to its fixed field. Lem. 3.35 and Henseling Down (i) and (iii) bring the valuation
down to `Fix P` and then to `K`.

**Checks.**

- `G_{ℚ_q}`, `q ≠ p`: its Sylow pro-`p` subgroup `ℤ_p ⋊ ℤ_p` has the normal subgroup `ℤ_p × 1`,
  and the theorem returns the `q`-adic valuation.
- Gitin–Koenigsmann–Stock Rem. 3.31 (c): `ℝ((t))` has Sylow pro-`2` subgroup `ℤ₂ ⋊ C₂`, and its
  `t`-adic valuation, with `(vK : 2vK) = 2` and `|G_ℝ| = 2`, is not tamely branching at `2`; the
  intersection `L` of two real closures of `ℚ` with involutions in one Sylow pro-`2` subgroup has
  `G_L ≅ ℤ₂ ⋊ C₂` and no nontrivial henselian valuation. The exclusion of `ℤ₂ ⋊ C₂` is needed.
- Rem. 3.31 (b): `G_{ℂ((t))} ≅ G_{𝔽_q} ≅ ℤ̂`, whose Sylow pro-`p` subgroup `ℤ_p` is its own
  nontrivial closed normal abelian subgroup, while `𝔽_q` has only the trivial valuation; the
  exclusion of `ℤ_p` is needed. `ℝ`, with Sylow subgroup `C₂`, shows the same for `C₂`.
- Neukirch's 1968 criterion for subfields of `ℚᵃˡᵍ` with prosolvable `G_K` (Thm. 3.30) is an
  earlier, weaker form; it is not used.

### Dependencies

LocalFieldsRamificationPartII §§2.2, 3.3, 4.1 and 5.1; DefectOfValuedFields §1.5; Tau Ceti
`TauCeti.IsProPSylow`; Mathlib `Field.absoluteGaloisGroup`, `ContinuousMulEquiv`, `IsRealClosed`,
`IntermediateField.fixedField`; Layers 0–2.

## Layer 4: arithmetic of `ℚ_p` and of mixed characteristic

### 4.1 Roots of unity and power classes

From Gitin–Koenigsmann–Stock §3.1:

- `ℚ_p(μ_n)/ℚ_p` is unramified of degree the order of `p` in `(ℤ/n)^×` for `p ∤ n`, and totally
  ramified of degree `(p − 1)p^{r−1}` with uniformizer `1 − ζ_{p^r}` for `n = p^r` (Lem. 3.2); the
  roots of unity of `ℚ_p` are `μ_{p−1}` for odd `p` and `μ₂` for `p = 2` (Cor. 3.3).
- *Galois criterion for roots of unity* (Lem. 3.4): for `(K, v)` henselian, `q` prime,
  `char Kv ≠ q`, `vK` not `q`-divisible and `Gal(Kv(q)/Kv) ≅ ℤ_q`, `ζ_{q^r} ∈ K` exactly when `K`
  has a `C_{q^r} × C_{q^r}`-extension. The conditions pass to finite abelian extensions
  (Rem. 3.5).
- `F(ζ_{q^∞}) = F(ζ_q)`, or `F(ζ_{2^∞}) = F(ζ₄)` for `q = 2`, or
  `Gal(F(ζ_{q^∞})/F) ≅ ℤ_q × C` with `C` cyclic of order dividing `q − 1`, respectively `2`
  (Lem. 3.6).
- *Units of `p`-adic fields* (Def. 3.7, Facts 3.8–3.9, Cor. 3.11, Lemmas 3.12–3.14):
  `F^× ≅ π^ℤ × μ'_F × U^{(1)}`, `U^{(k)}/U^{(k+1)}` is the residue field, and the computation of
  `U^{(1)}/(U^{(1)})^p` in the presence of `ζ_p`.
- *Degree Lemma* (Lem. 3.15): for `F/ℚ_p` of degree `n` and `ζ_q ∈ F`,
  `dim_{𝔽_q}(F^×/F^{×q})` is `2` for `q ≠ p` and `n + 2` for `q = p`. More generally
  (Rem. 3.16), for `(K, v)` henselian of characteristic `0` with `ζ_p ∈ K`, least positive value
  `1`, `(vK : pvK) = p`, `v(p) = e(p − 1)` and residue field `𝔽_{p^f}`,
  `dim_{𝔽_p}(K^×/K^{×p}) = e(p − 1)f + 2`. The hypothesis `(vK : pvK) = p` is missing from
  Rem. 3.16 and is needed: `ℚ_p(ζ_p)((t))` with the composite valuation has `e = f = 1` and
  dimension `p + 2`, not `p + 1`. Step 3.3 of 6.2 applies it to value groups that are `ℤ`-groups.
- `ℚ_p` has finitely many extensions of each degree (Cor. 3.17), so `G_{ℚ_p}` is small; 0.3 gives
  the same from Completed/LocalGaloisGroups.

**Checks.**

- `ℚ₅(ζ₅)^×/ℚ₅(ζ₅)^{×5}` has dimension `4 + 2 = 6`. Without `ζ₅` the lemma does not apply:
  `ℚ₅^× ≅ 5^ℤ × μ₄ × (1 + 5ℤ₅)` gives dimension `2`, not `1 + 2`.
- `ℚ_p`, `q ≠ p`, satisfies the hypotheses of Lem. 3.4, since `𝔽_p` has a unique extension of
  each degree.

### 4.2 The characteristic test

For odd `p`, `K = ℚ_p(ζ_p)` and `π = ζ_p − 1`, the extension `K(((1 − p)π)^{1/p})` is a
`C_p`-extension not contained in any `C_{p²}`-extension of `K`; for `p = 2`, `ℚ₂(√−2)` is a
quadratic extension of `ℚ₂` not contained in any `C₄`-extension (Gitin–Koenigsmann–Stock
Lem. 3.27). Route: Lem. 3.26 (0.2) reduces to `ζ_p` not being a norm, decided on the unit filtration
of 4.1. With 0.2 (Lem. 3.25) this is Idea 3.21: `ℚ_p` has a `C_{p−1}`-extension, `ℚ_p(ζ_p)`, with a
`C_p`-extension that does not embed into a `C_{p²}`-extension, a property of `G_{ℚ_p}` that no
absolute Galois group in characteristic `p` has.

**Checks.**

- For `p = 3`: `ℚ₃(ζ₃, (−2(ζ₃ − 1))^{1/3})` has no cyclic extension of degree `9` over `ℚ₃(ζ₃)`
  containing it.

### 4.3 Pop's lemma

*Pop's Lemma* (Gitin–Koenigsmann–Stock Lem. 3.20, after Pop 1988 Kor. 2.7): for `(K, v)` of mixed
characteristic `(0, p)` with `K^×/K^{×p}` finite, (i) `Kv` is perfect, (ii) if `v` has height one,
then `vK` is discrete or `p`-divisible, and (iii) if `vK` is discrete, `Kv` is finite. Route: the
exact sequences `1 → Oˣ/Oˣᵖ → K^×/K^{×p} → vK/pvK → 1` and
`1 → (1 + 𝔪)/(1 + 𝔪)^p → Oˣ/Oˣᵖ → (Kv)^×/(Kv)^{×p} → 1`; (i) by pigeonhole on `x + a^p`; (ii)
from a finite set of representatives of `(1 + 𝔪)/(1 + 𝔪)^p` and the least of their values and
`v(p)`.

**Checks.**

- `ℚ_p`: discrete with finite residue field. `ℂ_p`: `K^×/K^{×p}` is trivial, the value group `ℚ`
  is `p`-divisible and the residue field `𝔽_pᵃˡᵍ` is perfect.
- `ℚ_p((t))` with the composed valuation: `K^×/K^{×p}` is finite, the value group `ℤ × ℤ`
  (lexicographic) is discrete of height two and the residue field `𝔽_p` finite.

### 4.4 The standard decomposition

*Standard Decomposition at `ϖ`* (Gitin–Koenigsmann–Stock Thm. 2.46): for `(K, v)` and `0 ≠ ϖ ∈ 𝔪`,
`v` is the composite of `v₀`, the finest coarsening with `v₀(ϖ) = 0`, the valuation `v_ϖ` induced on
`Kv₀` by the coarsest coarsening with positive value at `ϖ`, which has height one, and the valuation
induced on `Kv_ϖ`. The value groups of the valuations induced on `Kv₀` and on `Kv_ϖ` are the convex
hull of `ℤ·v(ϖ)` and the largest convex subgroup not containing `v(ϖ)`; `O_{v₀} = O[ϖ⁻¹]`, the
coarsening ring is `{x | xⁿϖ ∈ O for all n}`, and `v₀` is trivial when `ℤ·v(ϖ)` is cofinal
(properties (i)–(vi)). For mixed characteristic and `ϖ = p` (Rem. 2.47), `v₀` has residue
characteristic `0`, `v_p` is of mixed characteristic `(0, p)` and height one, and the last valuation
is of equal characteristic `p`. The coarsening is AxKochenErshov §5.6's and the composition
LocalFieldsRamificationPartII §5.1's. Each part of a henselian `v` is henselian
(DefectOfValuedFields §1.5).

A value group with a convex subgroup `Δ ≅ ℤ` such that `Γ/Δ` is divisible is a `ℤ`-group, in
SaturationAndQuantifierElimination §3.3's `IsPresburgerGroup` (Gitin–Koenigsmann–Stock Fact 5.2,
(ii) ⇒ (i)): the generator of `Δ` is the least element above `1`, and divisibility of `Γ/Δ` with
`[Δ : Δⁿ] = n` gives the representatives `ϖᵏ`, `k < n`.

**Checks.**

- For `ℚ_p((t))` with the composed valuation and `ϖ = p`: `v₀` is the `t`-adic valuation, `v_p`
  the `p`-adic valuation of `ℚ_p`, and the last valuation trivial.
- `ℚ × ℤ`, ordered lexicographically with the first factor dominant, has the convex subgroup
  `0 × ℤ` with divisible quotient `ℚ`, so it is a `ℤ`-group; `ℤ × ℤ` lexicographic is not, since
  `[Γ : 2Γ] = 4`.

### Dependencies

AxKochenErshov §5.6; DefectOfValuedFields §1.5; LocalFieldsRamificationPartII §5.1;
SaturationAndQuantifierElimination §3.3; Completed/LocalGaloisGroups; Mathlib `Padic`,
`PadicInt`, `IsPrimitiveRoot`, `IsCyclotomicExtension`, `PerfectRing`; Layers 0 and 3.

## Layer 5: the Transfer Lemma

- *Completion in height one* (Gitin–Koenigsmann–Stock Prop. 2.34): for `(K, v)` henselian of
  height one, `E ↦ E·K̂` is a bijection between the finite Galois extensions of `K` and of `K̂`,
  with `Gal(E/K) ≅ Gal(E·K̂/K̂)`, and so induces `G_K ≅ G_K̂`. Route: `K̂` is henselian and `K` is
  dense in it (LocalFieldsRamificationPartII §4.1); by Krasner's lemma `K̂ ∩ Kˢ = K`, so `Kˢ` and
  `K̂` are linearly disjoint and the map is injective; for surjectivity, approximate the minimal
  polynomial of a primitive element of a finite Galois `F/K̂` by a separable polynomial over `K`
  and apply continuity of roots and Krasner's lemma again.
- (Gitin–Koenigsmann–Stock Lem. 4.9) Let `(K, v)` have mixed characteristic `(0, p)` with
  `K^×/K^{×p}` finite, `vK` `p`-divisible of height one and `Kv` perfect. Then Frobenius is
  surjective on `O/pO`, and the completion of `K` is a perfectoid field in the sense of
  PerfectoidSpaces §P1.11. Route: choose representatives `a_i ∈ 1 + 𝔪` of `K^×/K^{×p}`, put
  `γ = min v(a_i − 1)` and `m` with `mγ ≥ v(p)`; write `x = y₁^p(1 + z₁)`,
  `z_i = y_{i+1}^p(1 + z_{i+1})`, so that `x ≡ (y₁ + y₁y₂ + ⋯ + y₁⋯y_m)^p` modulo `pO`.
- *Transfer Lemma* (Cor. 4.10): if `(K, v)` is henselian of mixed characteristic `(0, p)`, `G_K` is
  small (0.3), and `vK` is the convex hull of `ℤ·v(p)` and `p`-divisible, then `G_K ≅ G_F` for a
  field `F` of characteristic `p`. Route: `K^×/K^{×p}` is finite by 0.3; the coarsening `v_p` of
  4.4 has `p`-divisible value group of height one and perfect residue field by Pop's lemma (4.3);
  by Lem. 4.9 the completion `K̂` is perfectoid; `G_K ≅ G_{K̂}` by the completion statement above,
  and `G_{K̂} ≅ G_{K̂♭}` by PerfectoidSpaces §P3.8
  (`Perfectoid.fontaineWintenberger_nonempty`). Take `F = K̂♭`.

The saturation–decomposition proof of the Transfer Lemma (Gitin–Koenigsmann–Stock §4.3) and its
Taming Theorem are not built here.

**Checks.**

- `K = ℚ_p(p^{1/p^∞})` has perfectoid completion and `G_K ≅ G_{𝔽_p((t))}` (PerfectoidSpaces
  §P3.8), although `G_K` is not small, since `𝔽_p((t))` has infinitely many `C_p`-extensions: the
  hypotheses are sufficient, not necessary.
- `ℚ_p` fails the hypotheses (its value group is not `p`-divisible), and indeed `G_{ℚ_p}` is not the
  absolute Galois group of a field of characteristic `p` (4.2).

### Dependencies

PerfectoidSpaces §P1.11 and §P3.8; LocalFieldsRamificationPartII §4.1; Mathlib
`UniformSpace.Completion`, `PerfectRing`, `frobenius`; Layers 0 and 4.

## Layer 6: the Main Theorem

### 6.1 The easy direction

If `K ≡ ℚ_p` then `G_K ≅ G_{ℚ_p}` (Gitin–Koenigsmann–Stock Prop. 5.1). Route, through the suppliers
instead of Klingen's lemma: the formula `∃ y, y² = 1 + p x²` (`y³ = 1 + 2x³` for `p = 2`) defines
`ℤ_p` in `ℚ_p` (AxKochenErshov §6.1); the sentences saying that it defines a valuation ring with the
properties of the axiomatization of 6.1 hold in `ℚ_p`, hence in `K`, so `K` carries a valuation
with `(K, O) ≡ (ℚ_p, ℤ_p)` in `valLang`. Then `(K, O)` is p-adically closed of p-rank `1`
(PadicallyClosedFields §1.1 and §3.3), and PadicallyClosedFields Layer 7 gives `G_K ≅ G_F` with
`[F : ℚ_p] = 1`.

Conversely, a valuation `v` on `K` satisfying the four axioms of AxKochenErshov §6.1 gives
`(K, O_v) ≡ (ℚ_p, ℤ_p)` in `valLang`, whose reduct is `K ≡ ℚ_p` in `Language.ring`.

**Checks.**

- `ℚ_p ∩ ℚᵃˡᵍ`, the field of algebraic `p`-adic numbers, has `G ≅ G_{ℚ_p}`; so does the Puiseux
  field `⋃ₙ ℚ_p((t^{1/n}))`, which is p-adically closed of p-rank `1` with a valuation of height two
  (Gitin–Koenigsmann–Stock Ex. 1.6).

### 6.2 The hard direction

If `G_K ≅ G_{ℚ_p}`, the canonical henselian valuation `v_K` (3.2) is henselian of mixed
characteristic `(0, p)` with residue field `𝔽_p`, value group a `ℤ`-group and `v_K(p)` least
positive; so `K ≡ ℚ_p` by 6.1. Route, in the steps of Gitin–Koenigsmann–Stock §5:

- *Step 1, mixed characteristic.* (1.1) For `q ≠ p`, a Sylow pro-`q` subgroup of `G_K` is `ℤ_q ⋊
  ℤ_q` (3.1), and 3.5 gives henselian `v_q` tamely branching at `q`, with `dim(v_qK/qv_qK) = 1` and
  `G_{K_qw_q} ≅ ℤ_q` for the fixed field `K_q` of a Sylow pro-`q` subgroup, using 0.1 to exclude
  `C_{q^s} ⋊ ℤ_q` for `s ≥ 1`; by the tree (3.2), `O_{v_K} ⊆ O_{v_q}`, `(v_KK : qv_KK) = q`, and
  `Kv_K` is not separably closed. (1.2) `char K ≠ q` for `q ≠ p` by tame branching, and `char K ≠ p`
  by the characteristic test (4.2 with Lem. 3.25 of 0.2). (1.3) The prime-to-`p` roots of unity of
  `K` are those of `ℚ_p`, by Lem. 3.4 (4.1) for `(K, v_q)` and the auxiliary extension `ℚ_p(ζ_{q^∞},
  p^{1/q^∞})`. (1.4) `char Kv_K ≠ q` for `q ≠ p`, by the infinite cyclotomic extension `K(ζ_{q^∞})`
  (Lem. 3.6) and the infinitely many primes `q'` that would have `ζ_{q'} ∈ Kv_K`. (1.5) `char Kv_K ≠
  0`: otherwise `v_KK` is `p`-divisible (3.5 and Ex. 2.53), `K` has a unique `C_{p−1} ×
  C_{p−1}`-extension and a unique unramified `C_{p−1}`-extension, and transporting `ℚ_p(ζ_p,
  p^{1/p})` (for `p = 2`, `ℚ₂(ζ₉, 2^{1/3})` and the Degree Lemma) gives an abelian group where
  `G_{ℚ_p}` has a non-abelian one.
- *Step 2, the height-one part.* Decompose `v_K = v̄ ∘ v_p ∘ v₀` at `ϖ = p` (4.4). (2.1) `G_{Kv₀}`
  is a small quotient of `G_K` and, via the characteristic test transported along the unramified
  extensions of 4.2, is not an absolute Galois group in characteristic `p`; so by the Transfer
  Lemma (Layer 5) `v_p(Kv₀)` is not `p`-divisible. (2.2) `(Kv₀)^×/(Kv₀)^{×p}` is finite (0.3),
  and Pop's lemma (4.3) makes `v_p(Kv₀)` discrete and `Kv_p` finite.
- *Step 3, the axioms.* (3.1) The last valuation is trivial on the finite field `Kv_p`, and
  `Kv_K = 𝔽_p` by Hensel's lemma and Step 1.3. (3.2) `v_KK` has the convex subgroup
  `v_p(Kv₀) ≅ ℤ` with divisible quotient `v₀K`, so it is a `ℤ`-group (4.4). (3.3) `v_K(p)` is
  least positive: for the unique `C_{p−1} × C_{p−1}`-extensions `L` of `K` and
  `F = ℚ_p(ζ_{(p−1)²}, ζ_p)` of `ℚ_p`, the Degree Lemma and Rem. 3.16 (4.1) give
  `dim F^×/F^{×p} = (p − 1)² + 2` and `dim L^×/L^{×p} = (p − 1)²·v_K(p) + 2`, and Kummer theory
  makes both determined by `G_K ≅ G_{ℚ_p}`.

*Main Theorem* (Efrat 1995 for `p ≠ 2`, Koenigsmann 1995 Cor. 4.2; Gitin–Koenigsmann–Stock Main
Theorem): for every field `K`, `G_K ≅ G_{ℚ_p}` exactly when `K ≡ ℚ_p`.

**Checks.**

- `G_{𝔽_p((t))}` is not isomorphic to `G_{ℚ_p}`: it is not small, as `𝔽_p((t))` has infinitely
  many Artin–Schreier extensions, and Lem. 3.25 (0.2) holds for it while 4.2 fails it for
  `G_{ℚ_p}`.
- Jarden–Ritter (Theorem, p. 2, stated for finite extensions of the henselian `p`-adic
  rationals): for finite `K, L/ℚ_p` with `ζ_p ∈ K` (`ζ₄` for `p = 2`),
  `G_L ≅ G_K` exactly when `[L : ℚ_p] = [K : ℚ_p]` and the maximal abelian subextensions over `ℚ_p`
  agree; their §2 Example (1) gives three distinct fields of degree `(p − 1)p` with maximal abelian
  subextension `ℚ_p(ζ_p)`, two normal over `ℚ_p` and one not. A normal and a non-normal one are
  non-isomorphic, hence not elementarily equivalent (PadicallyClosedFields §3.3), with isomorphic
  absolute Galois groups. So the Main Theorem has no analogue "`G_K ≅ G_F` implies `K ≡ F`" for
  every finite `F/ℚ_p`.

### 6.3 Pop's theorem and Neukirch's index-one case

- *Pop's theorem* (Pop 1988 Thm. E.11, as stated in Gitin–Koenigsmann–Stock Thm. 1.7): if
  `Kᵃˡᵍ = K·ℚᵃˡᵍ`, then `G_K ≅ G_{ℚ_p}` exactly when `K ≡ ℚ_p`. It is the Main Theorem under an
  extra hypothesis.

**Checks.**

- *Neukirch, index one* (Neukirch 1969 Theorem 1, case of index `1`). The Main Theorem recovers it:
  a subfield `K` of `ℚᵃˡᵍ` has `G_K ≅ G_{ℚ_p}` exactly when `K` is the decomposition field in `ℚᵃˡᵍ`
  of a prime over `p`, that is, `K ≅ ℚ_p ∩ ℚᵃˡᵍ`. Route: by the Main Theorem `K ≡ ℚ_p`, so `K` is
  p-adically closed of p-rank `1` and algebraic over `ℚ`, hence equal to its relative algebraic
  closure of `ℚ`, which is the henselization of `ℚ` at `p` (PadicallyClosedFields §3.3).
- `ℚ_p ∩ ℚᵃˡᵍ` and its conjugates in `ℚᵃˡᵍ` are the fields of the Neukirch Check; `ℚ` is not,
  since it has infinitely many quadratic extensions and `G_{ℚ_p}` is small.

### Dependencies

PadicallyClosedFields §§1.1 and 3.3 and PadicallyClosedFields Layer 7; AxKochenErshov §6.1;
SaturationAndQuantifierElimination §3.3; Mathlib `FirstOrder.Language.ElementarilyEquivalent`,
`FirstOrder.Ring.compatibleRingOfRing`, `Field.absoluteGaloisGroup`, `ContinuousMulEquiv`;
Layers 0, 3, 4 and 5.

## Downstream consumers

No roadmap on main consumes this one. PadicallyClosedFields names it as the owner of the converse
of its Layer 7 for `ℚ_p`.

## Scope and ownership

This roadmap owns: small profinite groups and the finiteness of power classes they force; the
embedding of `C_p`-extensions into `C_{p²}`-extensions in characteristic `p` and its norm criterion
when `ζ_p ∈ K`; `p`-henselian valuations, their criteria, the `p`-topology, the elementarity of
admitting a nontrivial `p`-henselian valuation, the V-topology theorem of Kowalsky, Dürbaum and
Fleischer, and the canonical `p`-henselian valuation; compatible valuations, rigid, `p`-rigid and
strongly `p`-rigid elements and the creation of valuations from them, including Koenigsmann's
theorem; the approximation theorem for independent Krull valuations, F. K. Schmidt's theorem, the
canonical henselian valuation and Henseling Down; tamely branching valuations and the Galois
characterization of henselianity; the arithmetic of `ℚ_p` listed in Layer 4, Pop's lemma and the
standard decomposition; the comparison `G_K ≅ G_K̂` for henselian fields of height one and the
Transfer Lemma; and the Main Theorem with Pop's corollary.

Boundaries:

- **PadicallyClosedFields** owns p-adically closed fields, their completions and the absolute Galois
  groups of p-adically closed fields (its Layer 7, the easy direction).
- **AxKochenErshov** owns `valLang`, the theory of `ℚ_p` and the definability of `ℤ_p`, and the
  coarsening of a mixed-characteristic valuation.
- **SaturationAndQuantifierElimination** owns saturated extensions and `ℤ`-groups.
- **LocalFieldsRamificationPartII** owns henselization, the ramification tower, the tame
  complement, Krasner's lemma, decompletion and composition of valuations.
- **DefectOfValuedFields** owns the henselianity of composite valuations.
- **PerfectoidSpaces** owns perfectoid fields, tilting and the Fontaine–Wintenberger theorem.
  FieldOfNorms is not used: the Transfer Lemma goes through tilting.
- **EtaleDualityAndPerverseSheavesPartII** owns the Artin–Schreier theorem on torsion in absolute
  Galois groups.
- **Completed/LocalGaloisGroups** owns the structure of `G_F` for finite `F/ℚ_p`.
- The converse of PadicallyClosedFields Layer 7 for finite extensions `F ≠ ℚ_p`, "`G_K` isomorphic
  to an open subgroup of `G_{ℚ_p}` implies `K` p-adically closed" (Koenigsmann 1995 Thm. 4.1,
  Efrat 1995 Thm. A for `p ≠ 2`), is not built here: both published proofs rest on Pop 1988
  (Satz 1.13 and E.9), and the proof of Gitin, Koenigsmann and Stock treats `G_{ℚ_p}` only.
- Neukirch's theorem (Neukirch 1969 Theorem 1) is not a target here;
  DecompositionGroupsOfNumberFields (§3.4) states it. 6.3 only checks that the Main Theorem recovers
  its index-one case.
- The definability of the canonical `p`-henselian valuation (Koenigsmann 1995b Thm. 3.2) and the
  saturation–decomposition method with the Taming Theorem (Gitin–Koenigsmann–Stock §4.3) are not
  built here.

## Exact supplier contracts

### From PadicallyClosedFields

`IsPValuation`, `IsPadicallyClosed` (0.1, 1.1); the characterization of §1.1; §3.3: a p-adically
closed field of p-rank `d` is elementarily equivalent to a finite extension of degree `d` of `ℚ_p`,
its relative algebraic closure of `ℚ` being the henselization of a number field;
`exists_absoluteGaloisGroup_equiv` (Layer 7).

### From AxKochenErshov

`valLang`, `ValuationSubring.Dvd`, `valStructure`, `valueGroup`, `padicValuationSubring` (0.1–0.2,
6.1); the coarsening of 5.6; `elementarilyEquivalent_padic_iff` and the ring-definability of `ℤ_p`
(6.1).

### From SaturationAndQuantifierElimination

`IsSaturated` and `exists_elementaryEmbedding_isSaturated` (0.3); `IsPresburgerGroup` (3.3).

### From LocalFieldsRamificationPartII

§1.3: henselization and its universal property. §2.2: the tower `D ⊇ I ⊇ W` with `D/I ≅ G_{Kv}` and
`Gal(Kᵗ/Kᵘ)` the character group of `Γ ⊗ ℤ_(p')/Γ`. §3.3: the tame complement
`Kᵘ ⊗_K K_rt ≅ Kᵗ`. §4.1: henselianity of the completion in height one, Krasner's lemma and
continuity of roots. §5.1: composition and coarsening.

### From DefectOfValuedFields

§1.5: a composite valuation is henselian exactly when the coarse valuation and the induced
valuation of its residue field are.

### From PerfectoidSpaces

§P1.11: the characterization of perfectoid fields (not discretely valued, `|p| < 1`, Frobenius
surjective on `K°/p`), `IsPerfectoidField.iff`. §P3.8: `Perfectoid.fontaineWintenberger_nonempty`.

### From EtaleDualityAndPerverseSheavesPartII

§5.9: the Artin–Schreier theorem, `1 < [C : k] < ∞` for `C` algebraically closed forces `k` real
closed and `[C : k] = 2`, and the torsion statement for absolute Galois groups.

### From Completed/LocalGaloisGroups

Layer 7: topological finite generation of `G_F` for finite `F/ℚ_p`.

### From Tau Ceti

`TauCeti.IsProPSylow` (`TauCeti/Topology/Algebra/Group/Profinite/Sylow/Basic.lean`);
`TauCeti.IsTopologicallyFinitelyGenerated.finite_openSubgroup_index_eq`
(`TauCeti/Topology/Algebra/Group/OpenSubgroup/TopologicallyFinitelyGenerated.lean`) and
`TauCeti.isTopologicallyFinitelyGenerated_fieldAbsoluteGaloisGroup`
(`TauCeti/NumberTheory/LocalField/Generation/AbsoluteGaloisGroup.lean`) (0.3);
`TauCeti.exists_apply_sub_eq_iff_trace_eq_zero` (`TauCeti/FieldTheory/Galois/Hilbert90.lean`)
(0.2).

### From Mathlib

`ValuationSubring`, `ValuationSubring.valuation`, `ValuationSubring.comap`,
`IsLocalRing.ResidueField`, `HenselianLocalRing`, `IsGalois`, `Module.finrank`, `IsPrimitiveRoot`,
`IsRealClosed`, `PerfectRing`, `CharP`, `Field.absoluteGaloisGroup`, `ContinuousMulEquiv`,
`OpenSubgroup`, `Subgroup.index`, `Padic`, `FirstOrder.Language.ring`,
`FirstOrder.Ring.compatibleRingOfRing`, `FirstOrder.Language.ElementarilyEquivalent`,
`isCyclic_tfae`, `groupCohomology.isMulCoboundary₁_of_isMulCocycle₁_of_aut_to_units`.

## References

- L. Gitin, J. Koenigsmann and B. Stock, The Galois characterisation of p-adically closed fields —
  a modern perspective, arXiv:2602.08095v2. Cited: Thms. 1.1, 1.7, Cor. 1.4, Ex. 1.6, Ex. 2.28,
  Facts 2.20–2.22, Thm. 2.27, Prop. 2.29, Rem. 2.30, Prop. 2.34, Def. 2.36, Lem. 2.37, Cor. 2.39,
  Facts 2.41–2.42, 2.45, Thm. 2.46, Rem. 2.47, Thm. 2.48, Ex. 2.49, Def. 2.50, Lem. 2.51, Def.
  2.52, Ex. 2.53, Thm. 2.54, Fact 2.55, Lem. 2.56, Defs. 2.57, 2.59, 2.61, 2.63, 2.67, Props.
  2.58, 2.60, 2.62, Lem. 2.64, Thm. 2.65, Cor. 2.66, Lem. 2.68, Thm. 2.69, Lem. 3.2, Cor. 3.3,
  Lem. 3.4, Rem. 3.5, Lem. 3.6, Def. 3.7, Facts 3.8–3.9, Cor. 3.11, Lems. 3.12–3.15, Rem. 3.16,
  Cor. 3.17, Lems. 3.19–3.20, Idea 3.21, Thms. 3.22–3.24, Lems. 3.25–3.27, Def. 3.28, Thms.
  3.29–3.30, Rem. 3.31, Lem. 3.32, Prop. 3.33, Lems. 3.34–3.36, Cor. 3.37, Lem. 4.9, Cor. 4.10,
  §4.3, Prop. 5.1, Fact 5.2, §5 Steps 1.1–3.3, Main Theorem.
- J. Koenigsmann, From p-rigid elements to valuations (with a Galois-characterization of p-adic
  fields), *J. reine angew. Math.* 465 (1995), 165–182. Cited: Setting, Examples 1–3, Definition
  (p. 167), Main theorem, Prop. 1.1, Lem. 1.2, Lem. 2.1, Cor. 2.2, Prop. 3.1, Thm. 4.1, Cor. 4.2.
- J. Koenigsmann, p-Henselian fields, *manuscripta math.* 87 (1995), 89–99 (Koenigsmann 1995b).
  Cited: Obs. 1.1, Props. 1.2–1.4, Thm. 1.5, Thm. 2.1, Cor. 2.2, Rem. 2.3, Prop. 3.1, Thm. 3.2.
- I. Efrat, A Galois-theoretic characterization of p-adically closed fields, *Israel J. Math.* 91
  (1995), 273–284. Cited: Thm. A.
- J. Kr. Arason, R. Elman and B. Jacob, Rigid elements, valuations, and realization of Witt rings,
  *J. Algebra* 110 (1987), 449–467. Cited: §§2–3, Thms. 3.8–3.9.
- R. Ware, Valuation rings and rigid elements in fields, *Canad. J. Math.* 33 (1981), 1338–1355.
  Cited: Lem. 4.3, Thm. 4.4.
- M. Jarden and J. Ritter, On the characterization of local fields by their absolute Galois groups,
  *J. Number Theory* 11 (1979), 1–13. Cited: Theorem (p. 2), §2 Example (1).
- J. Neukirch, Kennzeichnung der p-adischen und der endlichen algebraischen Zahlkörper, *Invent.
  Math.* 6 (1969), 296–314. Cited: Theorem 1.
- J. Koenigsmann, Encoding valuations in absolute Galois groups, in *Valuation Theory and Its
  Applications*, Vol. II, AMS, 2003, 107–132. Not consulted; cited through Gitin–Koenigsmann–Stock
  (Prop. 3.1).
- F. Pop, Galoissche Kennzeichnung p-adisch abgeschlossener Körper, *J. reine angew. Math.* 392
  (1988), 145–175. Not consulted; cited through Gitin–Koenigsmann–Stock (Thm. E.11, Kor. 2.7) and
  Koenigsmann 1995 (Satz 1.13, E.9).
- A. Prestel and M. Ziegler, Model theoretic methods in the theory of topological fields, *J. reine
  angew. Math.* 299/300 (1978), 318–341. Not consulted; cited through Koenigsmann 1995b.
- A. J. Engler and A. Prestel, *Valued Fields*, Springer, 2005; I. Efrat, *Valuations, Orderings,
  and Milnor K-Theory*, AMS, 2006. Not consulted; cited through Gitin–Koenigsmann–Stock.
