# Roadmap: Marcinkiewicz spaces and the Grothendieck property

**Summary.** Use decreasing rearrangements to build weak Lebesgue and Marcinkiewicz Banach
spaces and the lattice criteria that determine when they are Grothendieck. A Banach space is
Grothendieck if every weak-star convergent sequence in its dual converges weakly to the same
limit. For a positive, concave gauge on the positive reals, the criterion on a finite Lebesgue
interval is a strict lower dilation gap at zero. On the half-line a gap is also needed at
infinity. A uniform lower dilation gap gives sufficiency on any sigma-finite measure space,
including weak Lebesgue spaces with exponent strictly greater than one.

BanachSpaceTheory supplies weak compactness, the adjoint criterion for weakly compact operators,
and the dual of the continuous functions on a compact space. NoncommutativeIntegration supplies
commutative rearrangement and Lorentz interfaces that serve as the starting point for the
Marcinkiewicz norm. The first two layers develop integrated rearrangements and function spaces.
The third develops the lattice criteria, and the fourth applies them on Lebesgue intervals and
transports the result.

## Conventions

Write `d_f(a) = μ {x | f(x) > a}` for nonnegative extended-real `f`, and
`f*(t) = inf {a | d_f(a) ≤ t}` for `t > 0`. For real-valued functions use the absolute value
before taking the rearrangement. All function spaces use almost-everywhere equivalence.
For `0 < γ ≤ ∞`, use Lebesgue measure restricted to `(0, γ)` and extend the
rearrangement by zero beyond its total mass. A gauge `ψ` is real, positive and concave on
`(0, ∞)`. The Marcinkiewicz norm is
`sup_{t > 0} (1 / ψ(t)) ∫₀ᵗ f*(u) du`. In this convention the weak `L^p` gauge is
`ψ(t) = t^(1−1/p)`.

## Layer 1: Distribution functions and rearrangements

- Use Tau Ceti's scalar decreasing rearrangement, including its order duality, equimeasurability,
  integral preservation and almost-everywhere congruence. Use its truncation formula on an
  s-finite space, which expresses the integral of the rearrangement up to `t > 0` as
  `inf_{a ≥ 0} (t a + ∫ (f − a)₊ dμ)`. Prove subadditivity of the integrated rearrangement
  using this formula. See thesis Lemmas 3.17 and 3.26.
- On an atomless sigma-finite space, for finite `0 < t ≤ μ(X)`, identify the integrated
  rearrangement up to `t` with the supremum of integrals of `f` over measurable sets of
  measure `t`. Supply Sierpiński's measurable-subset theorem for the level-set cut.
  See thesis Proposition 3.24.
- **Check.** The indicator of a measurable set of finite measure `m` rearranges to the step
  function equal to one for `0 < t < m` and zero for `t ≥ m`. On a single atom of mass one no
  measurable set has mass `1/2`, although the integrated rearrangement of the constant one
  up to `1/2` is `1/2`.

## Layer 2: Marcinkiewicz Banach function spaces

- Define a function norm on nonnegative measurable functions, with almost-everywhere monotonicity,
  subadditivity, homogeneity under finite nonnegative scalars, and vanishing exactly on
  functions that vanish almost everywhere. Formalize the Fatou property as preservation
  of pointwise suprema of increasing sequences. Construct the corresponding real
  normed lattice as a subspace of the almost-everywhere quotient and prove completeness under
  the Fatou property. Define full symmetry by comparison of integrated rearrangements.
- Show that the Marcinkiewicz norm is fully symmetric, has the Fatou property, and is equivalent
  under a uniform lower dilation gap to
  `sup_{t > 0} t f*(t) / ψ(t)`. Here a uniform lower gap means that some `s > 1` and
  `c > 1` satisfy `ψ(st) ≥ c ψ(t)` for every `t > 0`. Develop the equivalent global lower
  power estimate and the estimate `∫₀ᵗ ψ(u)/u du ≤ C ψ(t)`. See thesis
  Definitions 3.1, 3.3, 3.21 and 3.28 and Lemmas 3.4 and 3.29–3.32.
- Use Tau Ceti's weak Lorentz quasi-norm, `eLorentzNorm` with second exponent `∞`, and its
  superlevel and rearrangement formulas. For `1 < p < ∞`, identify the finite-norm carrier
  with the Marcinkiewicz space for the power gauge in the conventions, and compare the two
  norms explicitly. See thesis Lemma 3.20.
- **Checks.** For an indicator of measure `m` the weak `L^p` quasi-norm is `m^(1/p)`.
  The power gauge has a uniform lower gap and the constant gauge has no gap.

## Layer 3: Grothendieck spaces and real Banach lattices

- Define the Grothendieck property using sequences in the continuous dual and the weak and
  weak-star topologies. Prove the equivalent condition that every bounded operator to
  `c₀` is weakly compact, and prove stability under bounded quotients and complemented
  subspaces. Derive these using weak compactness and the adjoint criterion from
  BanachSpaceTheory B2. See thesis Lemma 1.25, Theorem 1.27 and Lemma 1.28.
- Equip the real continuous dual of a Banach lattice with its positive cone and solid norm
  via the Riesz–Kantorovich formula. Develop principal ideals with their order-unit norm,
  Kakutani representation, the norm characterization of abstract L-spaces, and the
  equivalence between order continuity of the dual norm and weak nullity of bounded
  disjoint sequences. Establish the Grothendieck property's implication of dual order
  continuity. See thesis Theorems 2.7 and 2.13–2.14 and Proposition 2.22.
- Prove the Grothendieck weak-compactness criterion for bounded sets of the dual of `C(K)`
  in terms of uniform decay on pairwise disjoint norm-one continuous test functions
  (thesis Theorem 2.24). Prove the almost-order-boundedness characterization of relative
  weak compactness in abstract L-spaces and the disjoint subsequence dichotomy (Theorem 2.26
  and Lemma 2.31). Develop Kühn's sufficient condition for weak convergence from testing
  disjoint sequences, and the dual disjointification result (Theorem 2.21 and Proposition 2.33).
- Prove Lotz's sufficient condition (thesis Theorem 2.34). Assume countable interpolation
  and order continuity of the dual norm. A family of positive endomorphisms must preserve
  disjointness of positive dual elements under precomposition. Require that a fixed positive
  vector `u₀` can dominate the absolute value of each unit-ball vector after applying some
  member of the family to `u₀`. Also require that applying an arbitrary sequence of family
  members to the respective terms of a disjoint sequence in `[0, u₀]` yields an order-bounded
  sequence.

## Layer 4: The endpoint criteria and transfer

- On a finite Lebesgue interval, prove the Grothendieck property iff for some `s > 1`
  the lower limit of `ψ(st)/ψ(t)` is strictly greater than one as `t` tends
  to zero from above. On the entire half-line require both the zero and infinity lower
  limits to be strictly greater than one for a common `s > 1`. Show that in the latter case
  these gaps imply a uniform lower gap. Use the criterion from Layer 3 for sufficiency
  and construct bounded disjoint sequences that are not weakly null when the required
  gap fails. See thesis Theorem 5.5.
- Prove transport of the Grothendieck property of a fully symmetric Fatou function space
  on `(0, μ(X))` to its realization on a sigma-finite measure space. Use the
  classification of atomless sigma-finite standard Borel measures up to null sets,
  embed into an atomless product space with a contractive averaging projection,
  and use countably generated factor reduction for testing sequences on an arbitrary
  sigma-finite measure space. Establish the required isomorphism and projection lemmas
  along the way. See thesis Theorem 6.4 and Propositions 6.5–6.7.
- Deduce that a uniform lower gap gives the Grothendieck property for `M_ψ(μ)`
  for any sigma-finite `μ`, and that weak `L^p(μ)` is Grothendieck for
  `1 < p < ∞`. See thesis Theorems 4.3 and 6.8 and Corollary 6.9.

## Scope and ownership

This roadmap concerns scalar commutative function spaces and the real Banach lattice
machinery above. BanachSpaceTheory owns the general weak-compactness infrastructure and
the measure representation of the dual of `C(K)`. NoncommutativeIntegration owns
generalized singular values and noncommutative Lorentz spaces.

## Exact supplier contracts

### From Mathlib

Use `MeasureTheory.Measure`, `MeasureTheory.AEEqFun`, `MeasureTheory.Lp`, the layer-cake
API in `Mathlib.MeasureTheory.Integral.Layercake`, and the Lebesgue measure API.
Use `WeakSpace`, `WeakDual`, `NormedSpace.Dual`, `ContinuousLinearMap` and
`HasSolidNorm` for the functional analysis interfaces.

### From BanachSpaceTheory

Use B1 for bidual evaluation and B2 §2.1 and §2.6 for relative Eberlein–Šmulian
and the weak compactness of adjoints. Use B5 §5.4 for the regular measure representation
of the dual of `C(K)`.

### From NoncommutativeIntegration and Tau Ceti

Use NoncommutativeIntegration §§1.1 and 1.6 for the rearrangement and Lorentz interfaces
and §2.4 for the commutative interpolation context. Reuse
`MeasureTheory.Measure.decreasingRearrangement`,
`decreasingRearrangement_le_iff`, `decreasingRearrangement_congr_ae`,
`volume_restrict_setOf_lt_decreasingRearrangement` and
`lintegral_decreasingRearrangement_eq_iInf_lintegral_sub` from
`TauCeti.MeasureTheory.Function.DecreasingRearrangement` on Tau Ceti main. Use `TauCeti.eLorentzNorm` and
`TauCeti.MemLorentz` from `TauCeti.MeasureTheory.Function.Lorentz`.

## References

- Pascal van den Bosch, *The Grothendieck property of Weak Lp spaces and Marcinkiewicz
  spaces*, TU Delft master's thesis (2019), Chapters 1–6.
  [TU Delft repository](https://resolver.tudelft.nl/uuid:fbb37593-56dd-46ce-af07-92689af74d77).
- *The Grothendieck property in Marcinkiewicz spaces*, for the published endpoint
  characterization. [TU Delft publication record](https://research.tudelft.nl/en/publications/the-grothendieck-property-in-marcinkiewicz-spaces/).
- Pascal van den Bosch, Lean formalization `GrothendieckMarcinkiewicz`, Lean 4.36.0,
  revision `6a1a41d04722d2b799692e4abeaa7b1eaf67d9e6`. The two endpoint theorems are
  `GM.thesis_theorem_5_5_i_iff` and `GM.thesis_theorem_5_5_ii_iff`. The transfer and
  weak Lebesgue corollary are `GM.thesis_theorem_6_8_general` and
  `GM.thesis_corollary_6_9_general`.
