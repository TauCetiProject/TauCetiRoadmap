# Roadmap: equivariant Khovanov homology, Lee homology and Rasmussen's invariant

**Summary.** Ordinary Khovanov homology puts the algebra `ℤ[X]/(X²)` on every circle of every
resolution of a link diagram. Khovanov observed that the same cube construction works for every
rank-two Frobenius extension `A_{h,t} = R[X]/(X² − hX − t)` over a commutative ring `R`, with trace
`ε(1) = 0`, `ε(X) = 1`, and that the pair `ℤ[h, t] ⊂ ℤ[h, t][X]/(X² − hX − t)` is universal: every
other theory of this kind is obtained from it by base change. The ring `ℤ[h, t]` is the
`U(2)`-equivariant cohomology of a point and the extension that of `CP¹`, which is the source of
the name. The specializations `h = t = 0`, `(h, t) = (0, 1)` and `(h, t) = (1, 0)` are Khovanov's
original theory, Lee's theory and Bar-Natan's theory. This roadmap builds the equivariant complex
and its link invariance, computes the homology whenever `X² − hX − t` has two roots whose
difference is a unit, organizes the passage from Khovanov homology to Lee homology as a spectral
sequence of a filtered complex, and constructs Rasmussen's invariant with its four-dimensional
consequences.

The headline theorems are these.

- *Universality and invariance.* For every commutative ring `R` and `h, t ∈ R`, the complex of a
  planar oriented diagram with coefficients in `A_{h,t}` is, up to chain homotopy equivalence over
  `R`, an invariant of the link; it is the base change of the universal complex over `ℤ[h, t]`,
  which is a bounded complex of finite free graded `ℤ[h, t]`-modules (with `h`, `t` of quantum
  degrees `−2`, `−4`), and at `h = t = 0` it is the ordinary Khovanov complex.
- *Lee's theorem.* If `X² − hX − t = (X − α)(X − β)` with `α − β` a unit of `R`, the homology of an
  `c`-component link is free of rank `2^c` over `R`, with a basis indexed by the orientations of
  the link; the generator of the orientation reversing a set `E` of components lies in cochain
  degree `2·lk(E, L ∖ E)`.
- *The Lee spectral sequence.* Over a field `F` and for constants `h, t ∈ F`, the quantum grading
  becomes a filtration, and the associated spectral sequence starts at `Kh(L; F)` and converges to
  the associated graded of the homology of the deformed complex. Consequently `Kh(L; F)` has
  dimension at least `2^c` when `X² − hX − t` has distinct roots in `F`.
- *Rasmussen's invariant.* For every field `F` there is an even integer `s^F(K)` for knots in
  `S³`, Rasmussen's `s` being `s^ℚ`, such that `|s^F(K₀) − s^F(K₁)| ≤ 2g` whenever `K₀` and `K₁`
  cobound a connected genus-`g` surface in `S³ × [0, 1]`. Hence `s^F` is a concordance
  invariant, a homomorphism from the smooth concordance group to `2ℤ`, and `|s^F(K)| ≤ 2 g_s(K)`.
  For a knot with a positive diagram of `n` crossings and `O` Seifert circles,
  `s^F = n − O + 1 = 2 g_s`; in particular the torus knot `T(p, q)`, `p, q ≥ 2`, has slice genus
  `(p − 1)(q − 1)/2`, the Milnor conjecture. For a knot with a reduced alternating diagram,
  Khovanov homology is supported on two adjacent diagonals and `s^F` is read off the diagram.

The roadmap builds on [KhovanovHomology](../KhovanovHomology/README.md), whose formal surface
category, closed evaluation, Reidemeister homotopies, skein sequence and movies it evaluates with
a general Frobenius algebra instead of the dual numbers; on [Foams](../Foams/README.md), whose
Frobenius-algebra foundations and decorated Bar-Natan categories supply the local theory over
`A_{h,t}`; on [SpectralSequencesAndConvergence](../SpectralSequencesAndConvergence/README.md),
which supplies the spectral sequence of a filtered complex and its convergence; and on
[GeometricTopology](../GeometricTopology/README.md), whose concordance group, slice genus and
torus knots receive the four-dimensional applications. The slice genus bound for `τ` and a
second proof of the Milnor conjecture are
[CombinatorialHeegaardFloer](../CombinatorialHeegaardFloer/README.md)'s.

Layer 1 is the algebra of rank-two Frobenius extensions: the universal pair, base change,
specializations, changes of variable, scalar twisting, gradings and the split separable case.
Layer 2 builds circle tensors, cubes and complexes over a general commutative Frobenius algebra.
Layer 3 evaluates KhovanovHomology's formal complexes with `A_{h,t}`, which gives invariance, and
transports the skein, duality and connected-sum theory. Layer 4 gives the maps of movies and the
projective cobordism functor. Layer 5 is Bar-Natan and Morrison's Karoubi-envelope proof of Lee's
theorem and the behaviour of Lee's generators. Layer 6 is the quantum filtration, the Lee spectral
sequence and the graded structure of the universal homology. Layer 7 is Rasmussen's invariant and
its applications.

## Conventions

1. **Diagrams and gradings.** Diagrams, cochain and quantum degrees, cube signs and normalization
   are those of KhovanovHomology, Conventions 1–3: a diagram is a `TauCeti.OrientedPDCode n` whose
   underlying code satisfies `TauCeti.PDCode.IsPlanar`; complexes are cochain complexes with
   shape `ComplexShape.up ℤ`; the state with `|S|` crossings `B`-smoothed sits in cochain degree
   `|S| − n₋` with quantum shift `|S| + n₊ − 2n₋`; the quantum shift satisfies `(M⟨k⟩)ⱼ = Mⱼ₋ₖ`.
   The number of components of `D` is `D.toPDCode.componentCount`, and the components themselves
   are `TauCeti.OrientedPDCode.Component D`.
2. **The Frobenius extension.** For a commutative ring `R` and `h, t ∈ R`,
   `A_{h,t} = R[X]/(X² − hX − t)` is the type synonym `FrobeniusExt R h t` of Mathlib's
   `AdjoinRoot (X ^ 2 - C h * X - C t)`, with basis `1, X` and trace
   `ε = AdjoinRoot.lastCoeff`, so `ε(1) = 0` and `ε(X) = 1`. The Frobenius coalgebra structure is an
   instance on the synonym only. Its comultiplication is

   ```
   Δ(1) = 1⊗X + X⊗1 − h·1⊗1,     Δ(X) = X⊗X + t·1⊗1.
   ```

   The handle element is `θ = mΔ(1) = 2X − h`, with `θ² = h² + 4t`.
3. **The universal pair.** `ℤ[h, t]` is `MvPolynomial (Fin 2) ℤ` with `h = X 0` and `t = X 1`, and
   the universal extension is `A_U = FrobeniusExt ℤ[h, t] h t`. A theory "over `(R, h, t)`" is the
   base change along the ring map `ℤ[h, t] → R` sending the variables to `h` and `t`.
4. **Quantum degrees of the parameters.** In the graded theory `1 ∈ A` has degree `0`, `X` has
   degree `−2`, `h` has degree `−2` and `t` has degree `−4`, so that `X² − hX − t` is homogeneous;
   the circle carries `A⟨1⟩`, in which `1` has degree `+1` and `X` degree `−1`, the degrees of
   KhovanovHomology §2.2. Multiplication and comultiplication have degree `−1` on circles, unit and
   counit `+1`. This is Foams' convention `c = −1` (Foams, Conventions, "Ordinary Khovanov
   specialization"). Foams' equivariant rank-two circle algebra `Λ₂[x]/(x² − e₁x + e₂)`, with
   `deg x = 2`, corresponds to `A_U` under `h ↦ e₁`, `t ↦ −e₂` and the degree reversal of Foams
   §1.4.
5. **Graded parameter rings.** A graded parameter ring is a commutative ring `R` with a grading
   `𝒜 : ℤ → AddSubgroup R` making it a Mathlib `GradedRing 𝒜`, together with `h ∈ 𝒜 (−2)` and
   `t ∈ 𝒜 (−4)`. A quantum grading of an `R`-module `M` is a Tau Ceti
   `TauCeti.InternalGrading ℤ M` (pieces are additive subgroups) with `SetLike.GradedSMul 𝒜` for
   its pieces. When `R` is concentrated in degree `0` this is the quantum grading of
   KhovanovHomology. The examples are `ℤ[h, t]`, `F[h]` with `t = 0` (the graded Bar-Natan theory),
   `F[t]` with `h = 0` (the graded Lee theory, the "`X² = T`" theory), and `ℤ[α, β]` with
   `deg α = deg β = −2`, `h = α + β`, `t = −αβ`.
6. **Split separable parameters.** `(R, h, t)` is *split separable* with roots `α, β ∈ R` when
   `h = α + β`, `t = −αβ` and `α − β` is a unit of `R`. Its idempotents are
   `e_α = (X − β)/(α − β)` and `e_β = (X − α)/(β − α)`.
7. **Filtrations.** Over a commutative ring `k` with constants `h, t ∈ k` in degree zero, the
   quantum filtration `Fᵖ` of a complex is the span of the enhanced states of quantum degree at
   least `p`; it is decreasing, `Fᵖ⁺¹ ⊆ Fᵖ`. Spectral sequences of decreasingly filtered complexes
   are SpectralSequencesAndConvergence's, Layer 5, with its classical indexing.
8. **Orientation data.** An orientation of the link of `D` is recorded by the set `E` of components
   whose orientation it reverses, a function `D.Component → Bool`. The linking number of disjoint
   unions of components is half the signed count of the crossings between them, with the crossing
   signs of `D` (KhovanovHomology §5.5).
9. **Knots in `S³`.** Knots are Tau Ceti's
   `SmoothCircleEmbedding (𝓡 3) (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)`, the type on
   which `TauCeti.sliceGenus`, `TauCeti.cobordismDistance`, `TauCeti.torusKnot`,
   `TauCeti.SmoothCircleEmbedding.mirror` and `TauCeti.SmoothCircleEmbedding.connectedSum` are
   defined. They are compared with diagrams through KhovanovHomology's affine chart (§7.3) and
   generic representatives (§§4.6, 8.6).
10. **Names.** A backticked name without a library prefix is declared in `Suggested.lean`, in the
    namespace `TauCetiRoadmap.EquivariantKhovanovHomology`; every other target of this roadmap is
    described in prose. Library declarations are written with their full names.

## Layer 1: rank-two Frobenius extensions

### 1.1 The algebra `A_{h,t}` and its Frobenius structure

Construct `FrobeniusExt R h t` (Conventions 2) with its `CommRing` and `Algebra R` structures, the
generator `FrobeniusExt.gen`, the relation `X² = hX + t` (`FrobeniusExt.gen_sq`), and the basis
`FrobeniusExt.basis` with `basis 0 = 1` and `basis 1 = X`, from the power basis of Mathlib's
`AdjoinRoot.powerBasis'` for the monic polynomial `frobeniusPoly h t`
(`frobeniusPoly_monic`). The trace `FrobeniusExt.trace` is Tau Ceti's `AdjoinRoot.lastCoeff`,
with `ε(1) = 0` and `ε(X) = 1` over every nontrivial ring.

- Prove that the trace pairing is perfect, `FrobeniusExt.isPerfPair_trace`: its Gram matrix in the
  basis `1, X` is `[[0, 1], [1, h]]`, of determinant `−1`. This strengthens Tau Ceti's
  nondegeneracy statement `AdjoinRoot.isSymmetricFrobeniusFunctional_lastCoeff`; prove the
  perfectness for every monic polynomial, the Gram matrix of the power basis being triangular
  with unit antidiagonal.
- Construct the coalgebra instance `FrobeniusExt.coalgebra` with counit the trace
  (`FrobeniusExt.counit_eq`) and the comultiplication of Conventions 2 (`FrobeniusExt.comul_one`,
  `FrobeniusExt.comul_gen`), and prove coassociativity, counitality, cocommutativity and the
  Frobenius equations (`FrobeniusExt.isFrobenius`, Mathlib's `Coalgebra.IsFrobenius`). Prove that
  this is the coalgebra which Foams §0.8 reconstructs from the trace (Foams'
  `existsUnique_frobeniusCoalgebra`): the trace-dual basis of `1, X` is `X − h, 1`.
- Prove the neck-cutting identity `a = ε(a(X − h))·1 + ε(a)·X` for all `a`, the
  `A`-bilinearity `Δ(ab) = (a ⊗ 1)Δ(b) = (1 ⊗ b)Δ(a)`, and the handle formulas
  `mΔ(1) = 2X − h`, `mΔ(X) = hX + 2t`, `(2X − h)² = h² + 4t`.

The rank-two Frobenius systems are Khovanov's (Khovanov, *Link homology and Frobenius
extensions*, §§2–3).

*Needs:* Mathlib `AdjoinRoot`, `AdjoinRoot.powerBasis'`, `LinearMap.IsPerfPair`, `Coalgebra`,
`Coalgebra.IsFrobenius`; Tau Ceti `AdjoinRoot.lastCoeff`,
`AdjoinRoot.isSymmetricFrobeniusFunctional_lastCoeff`; Foams §0.8.

**Checks.**
- The trace-dual basis: `ε(1·(X − h)) = 1`, `ε(X(X − h)) = ε(t) = 0`, `ε(1·1) = 0`, `ε(X·1) = 1`.
  Hence `Δ(1) = 1 ⊗ (X − h) + X ⊗ 1` and `Δ(X) = X ⊗ (X − h) + X² ⊗ 1 = X ⊗ X + t·1 ⊗ 1`. The
  dual-number formula `Δ(1) = 1⊗X + X⊗1`, used verbatim at `h ≠ 0`, breaks the Frobenius
  equations: `(X ⊗ 1)Δ(1)` would be `X⊗X + hX⊗1 + t·1⊗1` and `(1 ⊗ X)Δ(1)` would be
  `X⊗X + h·1⊗X + t·1⊗1`, which differ, whereas both must equal `Δ(X)`.
- The torus evaluates to `ε(mΔ(1)) = ε(2X − h) = 2` for every `h, t`; the sphere to `ε(1) = 0`.

### 1.2 Base change and the universal pair

For a commutative `R`-algebra `S`, construct the coalgebra isomorphism
`FrobeniusExt.baseChangeCoalgEquiv : S ⊗[R] A_{h,t} ≃ₗc[S] A_{h_S, t_S}`, with `h_S`, `t_S` the
images of `h`, `t`, compatible with the bases, the algebra structures and the traces, and with
composition of base changes. Define the universal pair `UniversalBase`, `UniversalExt`
(Conventions 3) and prove that every `A_{h,t}` is the base change of `UniversalExt` along
`MvPolynomial.aeval ![h, t]`, uniquely compatible with the generators.

Prove the classification of rank-two Frobenius systems with a unit and a free basis: if `A` is a
commutative `R`-algebra, free with basis `1, x`, there are unique `h, t ∈ R` with `x² = hx + t`,
and `A ≅ A_{h,t}` sending `x` to `X`; if `ε` is a linear form on `A` with `ε(1) = 0`, the trace
pairing of `ε` is perfect if and only if `u = ε(x)` is a unit, and then `ε = u·ε_{h,t}` (a scalar
twist, §1.4) (Khovanov, *Link homology and Frobenius extensions*, §3).

*Needs:* §1.1; Mathlib `Algebra.TensorProduct`, `CoalgEquiv`, `MvPolynomial.aeval`, Mathlib's
base-change coalgebra structure on `S ⊗[R] A` (`Mathlib.RingTheory.Coalgebra.TensorProduct`).

**Checks.**
- With `ε(1) = 0` and `ε(x) = u` the Gram matrix is `[[0, u], [u, uh]]`, of determinant `−u²`,
  which is a unit exactly when `u` is.

### 1.3 Specializations and changes of variable

- *The ordinary theory.* Construct `FrobeniusExt.dualNumberCoalgEquiv : A_{0,0} ≃ₗc[R] DualNumber R`
  sending `X` to `ε`, a coalgebra isomorphism onto Tau Ceti's scoped
  `TauCeti.Khovanov.coalgebra`, compatible with base change
  (`TauCeti.Khovanov.baseChangeCoalgEquiv`).
- *Change of variable.* For `a ∈ R`, the element `Y = X − a` of `A_{h,t}` satisfies
  `Y² = (h − 2a)Y + (t + ha − a²)`. Construct the trace-preserving algebra isomorphism
  `FrobeniusExt.shiftAlgEquiv : A_{h,t} ≃ₐ[R] A_{h − 2a, t + ha − a²}` sending `X` to `X + a`
  (`FrobeniusExt.trace_shiftAlgEquiv`), hence a coalgebra isomorphism. The discriminant `h² + 4t`
  is invariant. When `2` is a unit, every `A_{h,t}` is isomorphic in this way to
  `A_{0, t + h²/4}`.
- *Lee and Bar-Natan.* Lee's theory is `(h, t) = (0, 1)` (Lee, *An endomorphism of the Khovanov
  invariant*, §2) and Bar-Natan's is `(h, t) = (1, 0)` (Bar-Natan, *Khovanov's homology for tangles
  and cobordisms*, §9.3). Over a ring in which `2` is a unit, `A_{1,0} ≅ A_{0,1/4}` by the change
  of variable, and `A_{0,1/4} ≅ A_{0,1}` up to the scalar twist by `2` of §1.4.
- *The `U(1) × U(1)` theory.* Over `ℤ[α, β]`, `A_{α+β, −αβ} = ℤ[α, β][X]/((X − α)(X − β))`; the
  ring map `ℤ[h, t] → ℤ[α, β]`, `h ↦ α + β`, `t ↦ −αβ`, is injective and makes `ℤ[α, β]` free of
  rank two (basis `1, α`). After inverting `α − β` the parameters are split separable.
- *The graded Lee and Bar-Natan theories.* Over a field `F`, the graded theories over `F[t]` with
  `h = 0` and over `F[h]` with `t = 0` (Conventions 5) are base changes of the universal pair.
  When `2` is a unit of `F`, the change of variable `X ↦ X − h/2` identifies the `F[h]` theory with
  the base change of the `F[t]` theory along the graded map `t ↦ h²/4`.

*Needs:* §§1.1–1.2; Mathlib `DualNumber`, `AlgEquiv`; Tau Ceti `TauCeti.Khovanov.coalgebra`,
`TauCeti.Khovanov.baseChangeCoalgEquiv`.

**Checks.**
- Discriminant: `(h − 2a)² + 4(t + ha − a²) = h² + 4t`. For Bar-Natan's `X² = X` it is `1`; for
  Lee's `X² = 1` it is `4`; for the ordinary theory it is `0`, and no change of variable makes the
  ordinary theory split separable.
- The trace is preserved by `X ↦ X + a`: `ε(X + a) = 1` and `ε(1) = 0`. The rescaling `X ↦ cX`
  is an algebra isomorphism `A_{h,t} ≅ A_{ch, c²t}` for a unit `c` but multiplies `ε(X)` by `c`,
  so it is trace-preserving only after the scalar twist by `c`.

### 1.4 Twisting

For an invertible `y ∈ A`, the *twist* has trace `ε_y(a) = ε(ya)` and comultiplication
`Δ_y(a) = Δ(y⁻¹a)`; prove that it is again a Frobenius coalgebra structure on the same algebra
(Khovanov, *Link homology and Frobenius extensions*, §2). For a scalar unit `u ∈ Rˣ`,
`ε_u = u·ε` and `Δ_u = u⁻¹·Δ`.

*Needs:* §1.1.

**Checks.**
- Over `ℤ[c]`, the twist of `A_{0,0}` by `y = 1 − cX` (invertible, `(1 − cX)(1 + cX) = 1`) has
  `ε_y(1) = −c`, `ε_y(X) = 1`, `Δ_y(1) = 1⊗X + X⊗1 + cX⊗X` and `Δ_y(X) = X⊗X`: the trace-dual
  basis of `1, X` for `ε_y` is `X, cX + 1`. This is the coefficient ring `ℤ[c]` of Khovanov's
  original paper (Khovanov, *A categorification of the Jones polynomial*, §7), of which the
  ordinary theory is `c = 0` (KhovanovHomology, Conventions 3).

### 1.5 Gradings

For a graded parameter ring (Conventions 5), grade `A_{h,t}` with `1` in degree `0` and `X` in
degree `−2`, and prove that multiplication has degree `0`, comultiplication degree `−2`, the unit
degree `0` and the trace degree `+2`; on the circle `A⟨1⟩` these become `−1, −1, +1, +1`. Prove
that the base change maps of §1.2 between graded parameter rings, the change of variable of §1.3
when `a` is homogeneous of degree `−2`, and the dictionary with Foams' `A_(1,2)` (Conventions 4)
are homogeneous of degree zero. At `h = t = 0` over a ring in degree zero, identify the circle with
Tau Ceti's `TauCeti.Khovanov.quantumGradedObject`, through Foams §1.4 (KH1).

*Needs:* §§1.1–1.3; Mathlib `GradedRing`, `SetLike.GradedSMul`; Tau Ceti
`TauCeti.InternalGrading`, `TauCeti.Khovanov.quantumGradedObject`; Foams §§0.8, 1.3, 1.4.

**Checks.**
- `Δ(X) = X⊗X + t·1⊗1`: on the circle, `X` has degree `−1`, `X⊗X` degree `−2` and `t·1⊗1` degree
  `−4 + 2 = −2`, so `Δ` is homogeneous of degree `−1`. With `deg t = −2` instead the two terms
  would have degrees `−2` and `0`.

### 1.6 The split separable case

For split separable `(R, h, t)` with roots `α, β` (Conventions 6), prove: `e_α`, `e_β` are
orthogonal idempotents with `e_α + e_β = 1`, `Xe_α = αe_α`, `Xe_β = βe_β`; the map
`a ↦ (a(α), a(β))` is an algebra isomorphism `A_{h,t} ≅ R × R` (Mathlib's
`Ideal.quotientInfRingEquivPiQuotient` for the comaximal ideals `(X − α)`, `(X − β)`); and

```
Δ(e_α) = (α − β)·e_α⊗e_α,   Δ(e_β) = (β − α)·e_β⊗e_β,
ε(e_α) = (α − β)⁻¹,          ε(e_β) = (β − α)⁻¹,   m(e_α⊗e_β) = 0.
```

*Needs:* §1.1; Mathlib `Ideal.quotientInfRingEquivPiQuotient`, `IsCoprime`.

**Checks.**
- Bar-Natan's theory, `α = 1`, `β = 0`, over any ring: `e_α = X`, `e_β = 1 − X`, `Δ(X) = X⊗X` and
  `Δ(1 − X) = 1⊗X + X⊗1 − 1⊗1 − X⊗X = −(1 − X)⊗(1 − X)`. Lee's theory, `α = 1`, `β = −1`, needs
  `2` to be a unit: `e_α = (1 + X)/2`, `e_β = (1 − X)/2`. For the ordinary theory `α = β = 0` and
  no such idempotents exist, `A_{0,0}` being local.

### 1.7 The local relations

Prove that the closed evaluation of a commutative Frobenius algebra `A` over `R` (closed surface of
genus `g` with decorations multiplied together into `a` evaluates to `ε(θ^g a)`, `θ = mΔ(1)`,
multiplicatively over components; Foams §1.3) satisfies KhovanovHomology's relations `S`, `T` and
`4Tu` (KhovanovHomology §2.7) if and only if `ε(1) = 0`, `ε(θ) = 2` and the copairing
`c = Σᵢ eᵢ ⊗ eᵢ^∨ ∈ A ⊗ A` satisfies `c₁₂ + c₃₄ = c₁₃ + c₂₄` in `A^⊗4`, where `cᵢⱼ` places `c` in
factors `i`, `j` and `1` elsewhere. Prove that `A_{h,t}` satisfies all three:
`c = 1⊗X + X⊗1 − h·1⊗1`, so both sides of the last identity equal `X₁ + X₂ + X₃ + X₄ − 2h`.

*Needs:* §1.1; Foams §1.3; KhovanovHomology §2.7.

**Checks.**
- The genus-`g` closed surface evaluates to `ε(θ^g)`: `0, 2, 0, 2(h² + 4t)` for `g = 0, 1, 2, 3`,
  and in general `0` for even `g` and `2(h² + 4t)^((g−1)/2)` for odd `g`. In the ordinary theory
  every closed surface of genus at least two evaluates to `0`; in Lee's theory the genus-three
  surface evaluates to `8`.

### Dependencies

Mathlib: `AdjoinRoot`, power bases, perfect pairings, coalgebras and the Frobenius class, base
change of coalgebras, graded rings, the Chinese remainder theorem. Tau Ceti: the last-coefficient
trace on `AdjoinRoot`, the Khovanov coalgebra on the dual numbers with its base change and quantum
grading, internal gradings. Foams §§0.8, 1.3, 1.4; KhovanovHomology §2.7.

## Layer 2: circle tensors, cubes and complexes over a Frobenius algebra

Throughout this layer `A` is a commutative `R`-algebra, finite free over `R`, with a Frobenius
coalgebra structure (`Coalgebra R A`, `Coalgebra.IsFrobenius R A`); the instance of interest is
`A_{h,t}`.

### 2.1 Circle tensors over `A`

For a finite set `ι` of circles define the circle tensor `⨂[R] i : ι, A` (Mathlib
`PiTensorProduct`), with reindexing along equivalences, the disjoint-union isomorphism
(`PiTensorProduct.tmulEquiv`), the fiberwise multiplication along a map of circle sets (Tau Ceti's
`PiTensorProduct.fiberwiseMul`, which is stated for every family of commutative algebras), and the
fiberwise comultiplication along a map `f : σ → τ`, defined as the adjoint of
`PiTensorProduct.fiberwiseMul f` for the tensor-power trace pairings. Prove the explicit formula of
the fiberwise comultiplication along a surjection with one two-point fibre (it is `Δ` on that
factor), its coassociativity and its compatibility with reindexing and disjoint union. At
`A = DualNumber R` identify these with Tau Ceti's `TauCeti.Khovanov.CircleTensor`,
`TauCeti.Khovanov.circleDuality` and `TauCeti.Khovanov.fiberwiseSplit`. For a basis `b` of `A`,
construct the product basis of the circle tensor indexed by `ι → Fin (rank A)`; for `A_{h,t}` the
basis `1, X` gives the enhanced-state basis indexed by `ι → Bool` (`false` for `1`, `true` for `X`),
agreeing with `TauCeti.Khovanov.circleBasis` at `h = t = 0`.

*Needs:* §1.1; Mathlib `PiTensorProduct`, `PiTensorProduct.tmulEquiv`; Tau Ceti
`PiTensorProduct.fiberwiseMul`, `TauCeti.Khovanov.CircleTensor`, `TauCeti.Khovanov.circleBasis`,
`TauCeti.Khovanov.circleDuality`, `TauCeti.Khovanov.fiberwiseSplit`.

### 2.2 Edge maps and faces

Along a cube edge of a planar code (KhovanovHomology §1.5) define the edge map on circle tensors
over `A`: multiplication on the two merged factors, or comultiplication on the split factor, and
the identity on the other factors through Tau Ceti's unchanged-circle correspondence, exactly as
Tau Ceti's `TauCeti.PDCode.resolutionEdgeMap` but with `A` in place of the dual numbers. Prove that
it is independent of representatives and circle orders, compatible with the transports of
KhovanovHomology §1.2 and with base change, and that the two routes around every square face agree
in all merge, split and mixed configurations, from commutativity, associativity, coassociativity,
cocommutativity and the Frobenius equations; follow the case analysis of Tau Ceti's
`TauCeti.PDCode.resolutionEdgeMap_comp_resolutionEdgeMap_comm`. At `A = DualNumber R` these are
Tau Ceti's maps.

*Needs:* §2.1; KhovanovHomology §§1.2, 1.5; Tau Ceti `TauCeti.PDCode.resolutionEdgeMap`,
`TauCeti.PDCode.resolutionEdgeMap_comp_resolutionEdgeMap_comm`.

**Checks.**
- In `A_{h,t}`, splitting and then merging one circle multiplies by `θ = 2X − h`: `1 ↦ 2X − h` and
  `X ↦ hX + 2t`. Merging `X ⊗ X` gives `hX + t`, which is `0` only in the ordinary theory.

### 2.3 The equivariant complex

Define the cube of resolutions over `A` as a functor `Finset (Fin n) ⥤ ModuleCat R` (vertex `S`:
the circle tensor of the circles of `TauCeti.PDCode.cubeState S`; edges: §2.2), its totalization by
Tau Ceti's `CategoryTheory.Functor.cubeComplex`, and the normalized complex by the native cochain
shift by `n₋` with the sign correction of `TauCeti.OrientedPDCode.khovanovComplexShiftIso`.
For `A = A_{h,t}` this is `frobeniusKhovanovComplex D hD h t`, an object of
`CochainComplex (ModuleCat R) ℤ`, bounded in `[−n₋, n₊]`, with finite free terms; its homology is
`frobeniusKhovanovHomology D hD h t i`. Prove the explicit differential on the enhanced-state
basis, the vertex description `C^i = ⊕[|S| − n₋ = i] A^⊗Circle(S)`, and functoriality of the whole
construction in Frobenius algebra isomorphisms.

*Needs:* §2.2; Tau Ceti `CategoryTheory.Functor.cubeComplex`, `TauCeti.PDCode.cubeState`,
`TauCeti.OrientedPDCode.khovanovComplexShiftIso`.

**Checks.**
- For a crossing-free unknot the complex is `A_{h,t}` in degree `0`. For the positive kink it is
  the merge `m : A⊗A → A` in degrees `0, 1`; `m` is onto, and its kernel is free with basis
  `X⊗1 − 1⊗X` and `X⊗X − hX⊗1 − t·1⊗1` (the general kernel element
  `a·1⊗1 + bX⊗1 + c·1⊗X + dX⊗X` has `a + dt = 0` and `b + c + dh = 0`), so the homology has rank
  two, as for the unknot.

### 2.4 The quantum grading

For a graded parameter ring (Conventions 5), give the cochain modules the quantum grading
`deg(enhanced state) + |S| + n₊ − 2n₋` with `1`, `X` of degrees `+1`, `−1` on each circle and the
coefficients of `R` contributing their own degree, as a `TauCeti.InternalGrading ℤ` compatible
with `SetLike.GradedSMul 𝒜`; prove that the differential is homogeneous of degree zero and that
homology inherits the grading. For the universal theory, prove that each quantum piece of each
cochain module is a finite free `ℤ`-module, that quantum degrees are bounded above, and that the
graded Euler characteristic of the universal homology, as a Laurent series in `q⁻¹`, is
`(q + q⁻¹)·J(D)|_{T ↦ −q} / ((1 − q⁻²)(1 − q⁻⁴))` for a nonempty diagram, from Tau Ceti's
`TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial` and the Hilbert series of
`ℤ[h, t]`.

*Needs:* §§1.5, 2.3; Tau Ceti `TauCeti.InternalGrading`,
`TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`.

**Checks.**
- The crossing-free unknot has universal homology `A_U⟨1⟩`, free over `ℤ[h, t]` on generators of
  degrees `+1` and `−1`, with Hilbert series `(q + q⁻¹)/((1 − q⁻²)(1 − q⁻⁴))`.

### 2.5 The ordinary theory

At `h = t = 0`, identify `frobeniusKhovanovComplex D hD 0 0` through
`FrobeniusExt.dualNumberCoalgEquiv` with the total complex of Tau Ceti's
`TauCeti.OrientedPDCode.khovanovComplex` (KhovanovHomology §3.3), compatibly with the quantum
gradings, and deduce `nonempty_frobeniusKhovanovHomology_zero_iso`: the homology in cochain degree
`i` is the direct sum over `j` of `TauCeti.OrientedPDCode.khovanovHomology D hD R i j`.

*Needs:* §§1.3, 2.3–2.4; KhovanovHomology §3.3; Tau Ceti `TauCeti.OrientedPDCode.khovanovComplex`,
`TauCeti.OrientedPDCode.khovanovHomology`.

### 2.6 Base change, change of variable and scalar twists

- *Base change.* For a ring map `R → S`, construct the chain isomorphism
  `S ⊗_R C(D; A_{h,t}) ≅ C(D; A_{h_S,t_S})`, natural and compatible with gradings for graded maps.
  In particular every complex is the base change of the universal one.
- *Change of variable.* The isomorphism `FrobeniusExt.shiftAlgEquiv` induces a chain isomorphism
  `C(D; A_{h,t}) ≅ C(D; A_{h−2a, t+ha−a²})`.
- *Scalar twist.* For a unit `u`, the complex of the twist (§1.4) is isomorphic to the original by
  the map multiplying the vertex `S` by `u^{s(S)}`, where `s(S) = (|S| + c(S) − c(∅))/2` is the
  number of splits on any monotone path from `∅` to `S` and `c` counts circles; prove that `s(S)`
  is a well-defined natural number (each edge changes `c` by one).

*Needs:* §§1.2–1.4, 2.3.

**Checks.**
- The twisted split satisfies `u^{s(T)}·Δ_u = u^{s(S)+1}·u⁻¹·Δ = u^{s(S)}·Δ` on a split edge
  `S → T`, and a merge edge keeps `s`; the exponent `−s(S)` would fail on splits.

### Examples

- The crossing-free unknot and the positive kink of §2.3; the unknot's universal Hilbert series of
  §2.4.

### Dependencies

Layer 1. KhovanovHomology §§1.2, 1.5, 3.3. Tau Ceti: piecewise tensor products with fiberwise
multiplication, circle tensors and their duality, edge maps of resolutions and their face
relations, the signed cube complex, the normalized Khovanov complex and its homology, the Jones
comparison of the Euler characteristic, internal gradings. Mathlib: piecewise tensor products,
cochain complexes and their homology.

## Layer 3: evaluation of formal complexes and invariance

### 3.1 Closed evaluation by a Frobenius algebra

Generalize KhovanovHomology §3.7 from the dual numbers to every commutative Frobenius algebra `A`
satisfying the three conditions of §1.7: for every planar closing exterior, glue and evaluate the
closed formal surface presentations by `Δ_q ∘ (mΔ)^g ∘ m_p` over each component, tensor over
components, and prove invariance under presentation equivalence, functoriality, compatibility with
gluing and closure, and descent through `S`, `T` and `4Tu`. The genus and incidence formulas and
the spanning-tree normal form of KhovanovHomology §3.7 are independent of the algebra and are
reused. Extend by `CategoryTheory.Mat_.lift` and cochain totalization to the formal complexes of
KhovanovHomology §3.6, and identify the evaluation of the formal complex of a closed diagram with
`frobeniusKhovanovComplex` (with its quantum grading in the graded case). For a graded
algebra, prove that a formal surface of quantum degree `δ` (KhovanovHomology §2.7) evaluates to a
homogeneous map of degree `δ`.

*Needs:* §§1.7, 2.3–2.4; KhovanovHomology §§2.5–2.8, 3.6–3.7; Mathlib `CategoryTheory.Mat_.lift`.

**Checks.**
- The torus has `χ = 0` and evaluates to `ε(θ) = 2`; the genus-three closed surface has `χ = −4`
  and evaluates to `2(h² + 4t)`, homogeneous of degree `−4` because `h²` and `t` both have degree
  `−4`.

### 3.2 The decorated local category

For a finite cyclically ordered based set `B` of boundary ports and a finite free Frobenius
algebra `A`, let `Cob_A(B)` be the hom-category from the empty word to the word obtained by cutting
`B` at its base point in Foams' unoriented Bar-Natan monoidal 2-category `BN_A` (Foams §4.2): its
objects are the crossingless matchings of `B` (KhovanovHomology §1.8), its morphisms the state
modules of their closures (Foams §2.12), so that morphisms are `A`-decorated surfaces modulo
evaluation. Construct its planar insertion (from Foams' composition and tensor, with KhovanovHomology
§1.8's insertion of discs) and, when `A` satisfies §1.7, the `R`-linear functor from the
`R`-linearization of KhovanovHomology's formal category modulo `S`, `T`, `4Tu` (§2.7) to
`Cob_A(B)`, compatible with composition, planar insertion and closure, sending a formal surface of
degree `δ` to a morphism of degree `δ` in the graded case. Its closure to the empty boundary is the
evaluation of §3.1.

*Needs:* §§1.7, 3.1; Foams §§2.12, 4.2; KhovanovHomology §§1.8, 2.7.

### 3.3 Reidemeister invariance

Apply the evaluation of §3.1 to KhovanovHomology's formal Reidemeister chain maps, inverses and
homotopies (§4.1) and formal cancellations (§4.4), and prove
`nonempty_homotopyEquiv_frobeniusKhovanovComplex_of_reidemeisterEquiv`: if `D` and `D'` are planar
oriented PD-codes with `TauCeti.OrientedPDCode.ReidemeisterEquiv D D'`, then for every commutative
ring `R` and every `h, t ∈ R` the complexes `frobeniusKhovanovComplex D hD h t` and
`frobeniusKhovanovComplex D' hD' h t` are chain homotopy equivalent; for a graded parameter ring
the equivalences and homotopies are homogeneous of degree zero (Khovanov, *Link homology and
Frobenius extensions*, §3; Bar-Natan, *Khovanov's homology for tangles and cobordisms*, §§4, 9).
Keep the move words of KhovanovHomology §1.3 in the maps, with the identity and concatenation laws
in the homotopy category, and prove compatibility with the base change of §2.6.

Through KhovanovHomology §4.6 and §7.3, define the equivariant complex of a smooth link in `ℝ³`
and of a knot in `S³` (Conventions 9) from a chosen generic planar presentation, with the
comparison equivalences between choices. For a knot in `S³` meeting the point at infinity of the
affine chart, first move it off that point by a rotation of `S³` connected to the identity in
`SO(4)`, and prove independence of the rotation.

*Needs:* §§3.1, 2.6; KhovanovHomology §§1.3, 4.1, 4.4, 4.5, 4.6, 7.3; Tau Ceti
`TauCeti.OrientedPDCode.ReidemeisterEquiv`; Mathlib `HomotopyEquiv`.

**Checks.**
- The positive kink (`n₊ = 1`, `n₋ = 0`): the degree-`0` vertex carries the shift `⟨1⟩`, so the
  kernel generators `X⊗1 − 1⊗X` and `X⊗X − hX⊗1 − t·1⊗1` of §2.3 have quantum degrees
  `0 + 1 = 1` and `−2 + 1 = −1`, the degrees of `1` and `X` in the unknot's `A⟨1⟩`.

### 3.4 Exact sequences, duality and symmetry

Transport to `A_{h,t}` the following parts of KhovanovHomology Layer 5, whose proofs use only the
cube structure and the Frobenius equations.

- *Skein sequence* (KhovanovHomology §5.1): the short exact sequence of complexes of the two
  resolutions at a crossing, the saddle map and the mapping-cone comparison, with the same
  normalized shifts and signs, and the long exact sequence of homology.
- *Mirror duality* (KhovanovHomology §5.4): the complex of `D.mirror` is the `R`-dual of the
  complex of `D`, with the dual of `m` identified with `Δ` through the trace pairing, cochain
  degrees negated, and in the graded case the graded `R`-dual, whose degree-`j` piece consists of
  the homogeneous maps of degree `j`. Over a field deduce duality of homology.
- *Orientation reversal* (KhovanovHomology §5.5): reversing all components leaves the complex
  unchanged; reversing one component shifts it by the linking count.
- *Disjoint union*: `C(D ⊔ D') ≅ C(D) ⊗_R C(D')` with the Koszul signs of KhovanovHomology §5.3.
- *Connected sum* (KhovanovHomology §§5.10–5.11): the complex is a complex of `A`-modules through
  the circle at a mark, the action of `X` at a mark is a chain map, its homotopy class is
  independent of the mark within a component, and
  `C(D₁) ⊗_A C(D₂)⟨−1⟩ ≅ C(D₁ # D₂)` as complexes of `A`-modules, with the state sign of
  KhovanovHomology §5.11.

*Needs:* §§2.3–2.6, 3.3; KhovanovHomology §§5.1, 5.3–5.5, 5.7, 5.10–5.11; Tau Ceti
`CategoryTheory.Functor.dualCube`, `TauCeti.PDCode.resolveCrossing`.

### Examples

- The genus-three surface value `2(h² + 4t)` of §3.1; the positive kink of §3.3.

### Dependencies

Layers 1–2. KhovanovHomology §§1.3, 1.8, 2.5–2.8, 3.6–3.7, Layer 4, §§5.1, 5.3–5.5, 5.7, 5.10–5.11,
7.3. Foams §§2.12, 4.2. Mathlib: `CategoryTheory.Mat_`, homotopy equivalences.

## Layer 4: movies and cobordism maps

### 4.1 Maps of movies

On the movies of KhovanovHomology §7.4, define the map of a movie over `A_{h,t}`: births and deaths
act by the unit and the trace, saddles by the edge maps of §2.2, Reidemeister events by the
evaluated local formal chain maps of KhovanovHomology §4.1 inserted in the fixed slot order, and
planar isotopies by their correspondences. Prove that these are chain maps, compose under
concatenation, are natural under base change, and that the map of a movie of a cobordism `Σ` is
homogeneous of quantum degree `χ(Σ)` in the graded case, with `χ` the movie Euler count of
KhovanovHomology §7.6. Over a commutative ring `k` with constants `h, t ∈ k`, deduce that it is
filtered of degree `χ(Σ)` for the filtration of Layer 6.

*Needs:* §§2.2, 3.1, 3.3; KhovanovHomology §§4.1, 7.4, 7.6, 7.7.

**Checks.**
- Birth then death is `ε ∘ η = ε(1) = 0`; birth, split, merge, death is `ε(θ) = 2`, of degree
  `χ = 0`; the saddle from the unknot to the two-component unlink is `Δ`, of degree `−1 = χ`.

### 4.2 The projective functor

Apply the evaluation of §3.1 to the integral formal homotopies `F_L − εF_R = dH + Hd` of
KhovanovHomology §7.7 for every movie relation, and obtain, exactly as in KhovanovHomology §7.8,
a functor from boundary-fixed isotopy classes of link cobordisms (KhovanovHomology §7.1) to the
homotopy category of complexes over `R` modulo the identification of a morphism with its negative,
homogeneous of degree `χ` in the graded case, compatible with base change; in characteristic two
the sign disappears. Closed surfaces with `χ ≠ 0` act by maps of nonzero degree on the empty link's
`R` and so vanish in the graded universal theory; the standard torus acts by `±2`, and the closed
genus-three surface movie by `±2(h² + 4t)`.

The removal of the sign ambiguity is the
Gl2LinkHomologyFunctoriality roadmap's (open PR 3771), through the `gl₂` foams of Foams; nothing in this
roadmap uses it.

*Needs:* §4.1; KhovanovHomology §§7.1, 7.5, 7.7, 7.8, 7.9; Mathlib `HomotopyCategory`,
`CategoryTheory.Quotient`.

### Dependencies

Layer 3. KhovanovHomology Layer 7 (movies, the movie presentation, the movie Euler count and the
formal movie-relation homotopies). Mathlib: homotopy categories and quotient categories.

## Layer 5: the Karoubi envelope and Lee's theorem

Throughout this layer `(R, h, t)` is split separable with roots `α, β` (Conventions 6).

### 5.1 Coloured smoothings

In the Karoubi envelope `CategoryTheory.Idempotents.Karoubi` of the additive envelope
`CategoryTheory.Mat_` of `Cob_A(B)` (§3.2), the identity of a crossingless matching is the sum of
the orthogonal idempotents obtained by decorating each arc and circle by `e_α` or `e_β`. A
*coloured smoothing* is a crossingless matching with a colour `α` or `β` on each component, as the
corresponding object of the Karoubi envelope; every crossingless matching is the direct sum of its
colourings. Prove that a coloured circle is isomorphic to the empty diagram (through the unit
followed by `e_α`, and `ε(e_α ·)` scaled by `α − β`), so that the closed coloured smoothings are
free of rank one over `R`. Prove that the saddle between two arcs carrying different colours is
zero, and that the saddle between two arcs of the same colour, followed by the reverse saddle, is
`±(α − β)` times the identity (Bar-Natan–Morrison, *The Karoubi envelope and Lee's degeneration
of Khovanov homology*, §3).

*Needs:* §§1.6, 3.2; Mathlib `CategoryTheory.Idempotents.Karoubi`, `CategoryTheory.Mat_`.

**Checks.**
- On one circle, `m(e_α ⊗ e_β) = 0` and `mΔ(e_α) = (α − β)e_α`: the neck with two equal colours
  is invertible exactly because `α − β` is a unit, and with the ordinary theory's `α = β = 0` it
  is zero.

### 5.2 The degeneration theorem

For a tangle diagram `T` in a disc with boundary `B`, consider the image of its formal complex
(KhovanovHomology §3.6) in `Kom(Karoubi(Mat_(Cob_A(B))))` through §3.2. Prove that it is homotopy
equivalent to a complex with zero differential having one coloured smoothing for each orientation
of `T`: the oriented smoothing of that orientation, coloured so that the two arcs at every crossing
receive different colours by the checkerboard rule of §5.3, placed in the cochain degree of the
oriented smoothing; this is proved crossing by crossing by Gaussian elimination of the
isomorphisms of §5.1 and planar insertion (Bar-Natan–Morrison, §4). Prove compatibility of the
homotopy equivalences with planar insertion.

*Needs:* §5.1; KhovanovHomology §3.6; Mathlib `HomotopyEquiv`, `CochainComplex.mappingCone`.

**Checks.**
- The closed positive Hopf link has four orientations; the complex is homotopy equivalent to four
  coloured smoothings with zero differential, the all-`0` smoothing twice in cochain degree `0`
  and the all-`1` smoothing twice in cochain degree `2` (§5.3). Its ordinary complex has ranks
  `4, 4, 4` in degrees `0, 1, 2`, so the equivalence cancels eight summands.

### 5.3 Lee's theorem

For a closed planar diagram `D` and an orientation `o` of its link (Conventions 8), let `S_o` be
the state of the `o`-oriented smoothing (Tau Ceti's `TauCeti.OrientedPDCode.seifertState` of the
code with orientation `o`). Prove that the two arcs at each crossing of `S_o` lie on different
Seifert circles. A *Lee colouring* of `S_o` is a function from its circles to `{α, β}` giving the
two circles at every crossing different colours; the *canonical* one gives a circle `c` the colour
`α` exactly when `nest(c) + ccw(c)` is odd, where `nest(c)` is the number of circles of `S_o`
separating `c` from the unbounded region and `ccw(c)` is `1` for a counterclockwise circle and `0`
otherwise, both from KhovanovHomology §§8.2–8.3 (Rasmussen, *Khovanov homology and the slice
genus*, §2.4). The Lee generator `s_o` is the tensor product of `e_α`, `e_β` over the circles of
`S_o` by the canonical colouring.

Prove *Lee's theorem*, `nonempty_frobeniusKhovanovHomology_linearEquiv_orientations`: the total
homology of `frobeniusKhovanovComplex D hD h t` is free over `R` with basis the classes `[s_o]`,
`o` ranging over the `2^c` orientations; the class `[s_o]` lies in cochain degree `2·lk(E, L ∖ E)`,
`E` being the set of components reversed by `o`. Deduce it from §5.2 by closing up. State also the
combinatorial form, which needs no plane geometry: the classes of the tensor products over all
pairs `(S, λ)`, `S` an oriented smoothing of some orientation and `λ` a Lee colouring of `S`, form
a basis, and these pairs are equinumerous with the orientations (Lee, *An endomorphism of the
Khovanov invariant*, Proposition 4.3; Rasmussen, §2.4, Theorem 2.3; Mackaay–Turner–Vaz, *A remark
on Rasmussen's invariant of knots*, for general split separable parameters). Prove `s_ō` is
`s_o` with the colours exchanged.

*Needs:* §§5.2, 3.4; KhovanovHomology §§5.5, 8.2–8.3; Tau Ceti
`TauCeti.OrientedPDCode.seifertState`, `TauCeti.OrientedPDCode.Component`.

**Checks.**
- The positive Hopf link (`lk = 1`): the two orientations agreeing on both components or reversing
  both give generators in cochain degree `0`; the two reversing one component give generators in
  degree `2`, the oriented smoothing for such an orientation being the all-`1` state with
  `|S| − n₋ = 2`. A degree `−2·lk` would put them in degree `−2`, where the complex is zero.
- For a knot, `[s_o]` and `[s_ō]` both lie in cochain degree `0`, and the homology is `R²` there.
- The crossing-free unknot: the generators are `e_α` and `e_β`, a basis of `A`.

### 5.4 Lee generators under Reidemeister moves and cobordisms

Prove that the Reidemeister homotopy equivalences of §3.3 send `[s_o]` to a unit multiple of
`[s_{o'}]`, `o'` the corresponding orientation (Rasmussen, Proposition 2.3). Prove that if `Σ` is
an oriented link cobordism, represented by a movie, every component of which has boundary in the
source link `L₀`, and `o` is the orientation of `L₀` induced by `Σ`, then the movie map of §4.1
sends `[s_o]` to a unit multiple of `[s_{o'}]`, `o'` the orientation of `L₁` induced by `Σ`
(Rasmussen, Proposition 4.1), by the explicit actions of births, saddles and deaths on coloured
circles from §1.6.

*Needs:* §§1.6, 3.3, 4.1, 5.3.

**Checks.**
- A split of a circle coloured `α` sends `e_α` to `(α − β)e_α ⊗ e_α`, a unit multiple of the
  generator with both new circles coloured `α`; a death sends `e_α` to `(α − β)⁻¹`. A merge of two
  differently coloured circles gives `0`, which is why the hypothesis on components is needed.

### Dependencies

Layers 1, 3 and 4. KhovanovHomology §§3.6, 5.5, 8.2–8.3. Foams §§2.12, 4.2. Mathlib: Karoubi
envelopes, additive envelopes, homotopy equivalences and mapping cones.

## Layer 6: filtrations and the Lee spectral sequence

### 6.1 The quantum filtration

Let `k` be a commutative ring and `h, t ∈ k` constants in degree zero. Through the enhanced-state
basis, the cochain modules of `C(D; A_{h,t})` are those of the ordinary complex `C(D; k)`. Prove
that the differential maps an enhanced state of quantum degree `q` to a combination of enhanced
states of quantum degrees `q`, `q + 2` (coefficients `h`) and `q + 4` (coefficients `t`), so
the quantum filtration `Fᵖ` (Conventions 7) is a filtration by subcomplexes, finite in each
cochain degree, whose associated graded complex is the ordinary Khovanov complex
`TauCeti.OrientedPDCode.khovanovComplex D hD k`. When `h = 0` only the jumps `0` and `4` occur.
Prove that the Reidemeister equivalences of §3.3, the change of variable when `a ∈ k`, the scalar
twists and the movie maps of §4.1 are filtered (the latter of degree `χ`), and that the
Reidemeister equivalences are filtered homotopy equivalences. Prove the comparison with the graded
theory: `C(D; A_{h,t})` over `k` is the base change of the graded complex over `k[h, t]` along the
evaluation `k[h, t] → k`, and `Fᵖ` is the image of the quantum pieces of degree at least `p`.

*Needs:* §§2.4, 2.6, 3.3, 4.1; Tau Ceti `TauCeti.OrientedPDCode.khovanovComplex`.

### 6.2 The spectral sequence

Apply SpectralSequencesAndConvergence §5.1 to the filtration of §6.1 (with
`CochainComplex.filtrationFunctor` of the monotone family `p ↦ F⁻ᵖ`): its first page is
`E₁^{p, i−p} = Khⁱ'ᵖ(D; k)`, and `d_r` raises the quantum degree by `r` and the cochain degree by
one, vanishing unless `r` is even, and unless `4 ∣ r` when `h = 0`. The filtration is finite in
each degree, so the spectral sequence converges strongly to the homology of `C(D; A_{h,t})` with
the induced filtration (SpectralSequencesAndConvergence §§3.4, 5.3) and degenerates at a finite
page. The spectral sequence from the second page on is a link invariant (filtered homotopy
equivalences induce isomorphisms from `E₁`, SpectralSequencesAndConvergence §5.1). This is Lee's
spectral sequence (Lee, §4; Rasmussen, §3; Turner, *Calculating Bar-Natan's characteristic two
Khovanov homology*, for `(h, t) = (1, 0)`).

*Needs:* §6.1; SpectralSequencesAndConvergence §§3.4, 5.1, 5.3; Tau Ceti
`CochainComplex.filtrationFunctor`, `CochainComplex.spectralSequence`.

**Checks.**
- The right-handed trefoil over `ℚ`, Lee's theory: `Kh` has rank one in each of `(0, 1)`,
  `(0, 3)`, `(2, 5)`, `(3, 9)`; the differential raising `q` by `4` kills `(2, 5)` against
  `(3, 9)`, leaving rank two in cochain degree `0`, as Lee's theorem requires.
- The same knot over `F₂`, Bar-Natan's theory: `Kh(T; F₂)` has rank one in `(0, 1)`, `(0, 3)`,
  `(2, 5)`, `(2, 7)`, `(3, 7)`, `(3, 9)`, the extra classes coming from the integral `ℤ/2` in
  `(3, 7)`; the differential raising `q` by `2` cancels `(2, 5)` with `(3, 7)` and `(2, 7)` with
  `(3, 9)`.

### 6.3 Consequences for Khovanov homology

For split separable constants over a field `F`, deduce: `dim_F Kh(L; F) ≥ 2^c`; the
dimension of `⊕ⱼ Kh^{i,j}(L; F)` is at least the number of orientations whose generator lies in
cochain degree `i` (§5.3); and for a knot, `Kh^{0,*}(K; F) ≠ 0`. Prove that the linking numbers
`lk(E, L ∖ E)` are determined by Lee homology.

*Needs:* §§5.3, 6.2.

### 6.4 The graded structure of the universal theory

For a field `F`, the homology of the graded Bar-Natan theory over `F[h]` (`t = 0`) and of the
graded Lee theory over `F[t]` (`h = 0`) are finitely generated graded modules over a polynomial
ring whose variable lowers degree by `2`, respectively `4`. Apply Tau Ceti's structure theorem
`TauCeti.InternalGrading.exists_isInternal_span_singleton` to decompose them into free and
torsion cyclic summands. Prove the Rees comparison: the free summands of the homology over `F[h]`
correspond to the classes of the homology of the filtered theory at `h = 1`, the degree of a free
generator being the filtration degree of its class, and the torsion summands `F[h]/(h^m)` to the
pairs cancelled by `d_{2m}` in §6.2; likewise over `F[t]` with `d_{4m}`. For a `c`-component link,
the free part over `F[h]` has rank `2^c`, and so has the free part over `F[t]` when `2` is a unit
of `F` (in characteristic two `X² − t` stays inseparable after inverting `t`, and Lee's theorem does not
apply).

*Needs:* §§6.1–6.3; Tau Ceti `TauCeti.InternalGrading.exists_isInternal_span_singleton`,
`TauCeti.InternalGrading.nonTorsionDegrees`.

**Checks.**
- The crossing-free unknot over `F[h]`: the homology is `F[h]·1 ⊕ F[h]·X`, free on generators of
  degrees `+1` and `−1`; at `h = 1` the classes `1` and `X` have filtration degrees `1` and `−1`.
- The right-handed trefoil over `F₂[h]`: free generators in cochain degree `0` and quantum degrees
  `1` and `3`, and, from the two pairs cancelled by `d₂` in §6.2, two torsion summands `F₂[h]/(h)`
  generated in cochain degree `3` at quantum degrees `7` and `9`.

### Dependencies

Layers 2–5. SpectralSequencesAndConvergence Layers 3 and 5. Tau Ceti: filtered spectral sequences,
the cyclic decomposition of graded `k[X]`-modules and non-torsion degrees, the ordinary Khovanov
complex.

## Layer 7: Rasmussen's invariant

### 7.1 Definition for diagrams

For a field `F` and a planar diagram `D` of a knot, let `H = H⁰(C(D; A_{1,0}))` over `F` with
the filtration induced by §6.1; by Lee's theorem (§5.3 with `α = 1`, `β = 0`) it has dimension
two. Let `s_min` and `s_max` be the least and greatest filtration degrees of nonzero elements of
`H`. Prove `s_max = s_min + 2`, that `[s_o]` and `[s_ō]` have filtration degree `s_min`, and that
one of `[s_o] + [s_ō]`, `[s_o] − [s_ō]` has filtration degree `s_max` (for the crossing-free unknot
it is the sum `X + (1 − X) = 1`) (Rasmussen, §3, Proposition 3.3 and Lemma 3.5, in
Bar-Natan's theory). Define `diagramRasmussenInvariant F D hD hK = s_min + 1`. Prove:

- `s^F(D) + 1` is the greatest degree of a free generator of the homology over `F[h]` (§6.4),
  that is `TauCeti.InternalGrading.supNonTorsionDegree` of `H⁰` over `F[h]`;
- *independence of the parameters*: for every split separable `(F, h, t)` with `h, t ∈ F`, the
  same construction with `A_{h,t}` gives the same integer, by the filtered change of variable
  `X ↦ X − β` onto `A_{α−β, 0}`, the filtered rescaling `X ↦ X/(α − β)` and the scalar twist
  (§§1.3, 1.4, 2.6); in particular for `char F ≠ 2` it is Rasmussen's definition through Lee's
  theory (Mackaay–Turner–Vaz);
- `s^F(D)` is even.

*Needs:* §§5.3, 6.1, 6.4; Tau Ceti `TauCeti.InternalGrading.supNonTorsionDegree`.

**Checks.**
- The crossing-free unknot: `H = A_{1,0}` with classes `X` and `1 − X` of filtration degree `−1`
  and `1` of degree `+1`, so `s_min = −1`, `s_max = 1` and `s = 0`. Defining `s` as `s_max` would
  give the unknot `1`, and as `s_min` would give `−1`; neither is a concordance invariant
  vanishing on slice knots.

### 7.2 Invariance

Prove `diagramRasmussenInvariant_eq_of_reidemeisterEquiv` from the filtered homotopy
equivalences of §6.1, and define `rasmussenInvariant F K` for knots in `S³` through §3.3, with
independence of the choices. Rasmussen's invariant is `rasmussenInvariant ℚ`.
`even_rasmussenInvariant` and `rasmussenInvariant_unknot` follow from §7.1.

*Needs:* §§3.3, 6.1, 7.1.

### 7.3 Symmetries and additivity

Prove `rasmussenInvariant_mirror` (`s^F(m(K)) = −s^F(K)`) from the filtered duality of §3.4
(Rasmussen, Proposition 3.10), `rasmussenInvariant_reverse` from orientation reversal, and
`rasmussenInvariant_connectedSum` (`s^F(K₁ # K₂) = s^F(K₁) + s^F(K₂)`) from the connected-sum
isomorphism of §3.4 over `A_{1,0}` and its compatibility with the filtration and the Lee
generators (Rasmussen, Proposition 3.11), together with the comparison of Tau Ceti's
`TauCeti.SmoothCircleEmbedding.connectedSum` with the based connected sum of codes of
KhovanovHomology §5.10.

*Needs:* §§3.4, 5.3, 7.2; KhovanovHomology §5.10; Tau Ceti `TauCeti.SmoothCircleEmbedding.mirror`,
`TauCeti.SmoothCircleEmbedding.reverse`, `TauCeti.SmoothCircleEmbedding.connectedSum`.

### 7.4 The cobordism inequality and the slice genus

Prove `natAbs_sub_rasmussenInvariant_le`: for knots `K₀`, `K₁`,
`|s^F(K₀) − s^F(K₁)| ≤ 2·TauCeti.cobordismDistance K₀ K₁` (Rasmussen, Theorem 1). For a
`TauCeti.KnotCobordism` of genus `g`, pass through KhovanovHomology §7.1's comparison with
collared link cobordisms and §7.5's movie presentation; the movie map (§4.1) is filtered of degree
`χ = −2g` and by §5.4 sends `[s_o]` and `[s_ō]` to nonzero multiples of `[s_{o₁}]` and
`[s_{ō₁}]`, so `s^F(K₁) ≥ s^F(K₀) − 2g`; the reversed cobordism (`TauCeti.KnotCobordism.symm`) gives
the other inequality. Deduce:

- `rasmussenInvariant_eq_of_concordant`, from
  `TauCeti.SmoothEmbedding.Concordant.cobordismDistance_eq_zero`;
- `natAbs_rasmussenInvariant_le_sliceGenus`, `|s^F(K)| ≤ 2 g_s(K)`, by comparing a slice surface
  of genus `g` with a knot cobordism of genus `g` to the unknot (removing a small disc around an
  interior point; GeometricTopology Layer 6.1 and Tau Ceti `TauCeti.SmoothSliceSurface`);
- `s^F` induces a homomorphism from GeometricTopology's smooth concordance group `C` (Layer 6.1) to
  `2ℤ`, by §7.3.

*Needs:* §§4.1, 5.4, 7.1–7.3; KhovanovHomology §§7.1, 7.5; GeometricTopology Layer 6.1; Tau Ceti
`TauCeti.KnotCobordism`, `TauCeti.KnotCobordism.symm`, `TauCeti.cobordismDistance`,
`TauCeti.SmoothEmbedding.Concordant.cobordismDistance_eq_zero`, `TauCeti.sliceGenus`,
`TauCeti.SmoothSliceSurface`.

**Checks.**
- The square knot `T # m(T)` is slice and has `s = 2 − 2 = 0`; the granny knot `T # T` has
  `s = 4`, so it is not slice and `g_s ≥ 2`.

### 7.5 Positive knots and the Milnor conjecture

Prove `diagramRasmussenInvariant_of_positive`: for a planar knot diagram with `n` crossings, all
positive, and `O` Seifert circles (`Nat.card` of the circles of
`TauCeti.OrientedPDCode.seifertState`), `s^F = n − O + 1` (Rasmussen, Theorem 4): the oriented
smoothing is the all-`0` state in cochain degree `0`, which has no incoming differential, and the
filtration degree of `[s_o]` is computed directly. With GeometricTopology §4.3's Seifert-algorithm
surface, of genus `(n − O + 1)/2`, and GeometricTopology §6.1's `g_s ≤ g`, deduce
`g_s(K) = g(K) = (n − O + 1)/2` for knots with positive diagrams. With GeometricTopology §4.11's
presentation of `T(p, q)`, `p, q ≥ 2` coprime, as the closure of `(σ₁ ⋯ σ_{p−1})^q` (Tau Ceti's
`TauCeti.BraidWord.closure`), prove `rasmussenInvariant_torusKnot`,
`s^F(T(p, q)) = (p − 1)(q − 1)`, and the Milnor conjecture `sliceGenus_torusKnot`,
`g_s(T(p, q)) = (p − 1)(q − 1)/2` (Rasmussen, Corollary 1).

*Needs:* §§7.1–7.4; GeometricTopology §§4.3, 4.11, 6.1; Tau Ceti `TauCeti.torusKnot`,
`TauCeti.BraidWord.closure`, `TauCeti.OrientedPDCode.seifertState`.

**Checks.**
- The right-handed trefoil `σ₁³`: `n = 3`, `O = 2`, `s = 2`, `g_s = 1`. `T(2, 5)`: `n = 5`,
  `O = 2`, `s = 4`. `T(3, 4)`, the closure of `(σ₁σ₂)⁴`: `n = 8`, `O = 3`, `s = 6`, `g_s = 3`. The
  formula `n − O − 1` would give the trefoil `0`.

### 7.6 Alternating knots

For a connected reduced alternating planar diagram `D` of a link, with `s_A(D)` circles in its
all-`A` state, put `δ(D) = n₊(D) − s_A(D) + 1`. Prove Lee's thinness theorem:
`Kh^{i,j}(D; R)` vanishes unless `j − 2i ∈ {δ(D) − 1, δ(D) + 1}`, for every commutative ring `R`,
by induction on crossings through the skein sequence (KhovanovHomology §5.1), the resolutions of
a reduced alternating diagram at a crossing being alternating and connected (Lee, Theorem 1.2 and
§5). Deduce `s^F(K) = δ(D)` for a knot with such a diagram (Rasmussen, Theorem 3, in this
diagrammatic form), from §§6.2 and 7.1.

*Needs:* §§6.2, 7.1; KhovanovHomology §5.1.

**Checks.**
- The right-handed trefoil: `n₊ = 3`, `s_A = 2`, `δ = 2`; `Kh` sits at `j − 2i ∈ {1, 3}` and
  `s = 2`. The figure-eight knot: `n₊ = n₋ = 2`, `s_A = 3`, `δ = 0`, so `s = 0`, as its
  amphicheirality and §7.3 require.

### Examples

- The unknot (`s = 0`), the trefoils (`±2`), the figure-eight (`0`), `T(2, 5)` (`4`), `T(3, 4)`
  (`6`), the square knot (`0`) and the granny knot (`4`).

### Dependencies

Layers 3–6. KhovanovHomology §§5.1, 5.10, 7.1, 7.5. GeometricTopology §§4.3, 4.11, 6.1. Tau Ceti:
knot cobordisms and the cobordism distance, concordance, slice genus and slice surfaces, mirror,
reverse and connected sum of knots, torus knots, braid closures, Seifert states, non-torsion
degrees.

## Scope and ownership

**This roadmap owns** Khovanov homology with coefficients in the rank-two Frobenius extensions
`A_{h,t}`: their algebra, the universal pair, base change, specializations, changes of variable,
scalar twisting, gradings and the split separable case (Layer 1); circle tensors, edge maps, cubes
and complexes over a general commutative Frobenius algebra (Layer 2); the evaluation of
KhovanovHomology's formal complexes by such an algebra, the decorated local category, equivariant
Reidemeister invariance and the equivariant skein, duality, orientation, disjoint-union and
connected-sum theorems (Layer 3); equivariant movie maps and the projective cobordism functor
(Layer 4); the Karoubi-envelope degeneration, Lee's theorem and Lee generators (Layer 5); the
quantum filtration, the Lee spectral sequence and the graded structure of the equivariant homology
(Layer 6); and Rasmussen's invariant over every field with its invariance, symmetries, additivity,
cobordism and slice-genus bounds, the positive-knot formula, the Milnor conjecture through `s`,
and Lee's thinness theorem for alternating diagrams (Layer 7).

GeometricTopology assigns "the Lee deformation of Khovanov homology and Rasmussen's invariant" to
"GeometricTopology, Part II" (GeometricTopology, Scope and ownership, the bullet on
GeometricTopology, Part II; and §6.3, "its proof consumes the Rasmussen invariant, which is
GeometricTopology, Part II's, built on KhovanovHomology"). The GeometricTopologyPartII roadmap
(open PR 3784) leaves that material here; this roadmap owns Lee homology and Rasmussen's invariant, and supplies
GeometricTopology §6.3 the invariant `rasmussenInvariant ℚ` with its slice-genus bound. The
applications named in the same passage, the Conway knot (Piccirillo, *The Conway knot is not
slice*, Proposition 1.4 and Theorem 1.5) and the zero-shake-genus examples, combine `s` with the
trace-embedding theory of four-manifold traces and with the computation of `s` on Piccirillo's
specific knot; they are not targets of this roadmap.

**Already in the library and used by name.** Tau Ceti's last-coefficient Frobenius trace on
`AdjoinRoot`; the Khovanov coalgebra on the dual numbers with its base change and quantum grading;
circle tensors, fiberwise multiplication and splitting; resolution circles, cube states, edge maps
with their face relations and Seifert states; the signed cube complex and its dual; the normalized
Khovanov complex, its shift comparison, homology and the Jones comparison of its Euler
characteristic; Reidemeister equivalence of codes; components of codes; internal gradings with the
cyclic decomposition of graded `k[X]`-modules and non-torsion degrees; the filtered spectral
sequence; knots in `S³`, their mirror, reverse and connected sum, torus knots and braid closures;
knot cobordisms with the cobordism distance, concordance and the slice genus.

**Owned elsewhere.**

- [KhovanovHomology](../KhovanovHomology/README.md) owns the ordinary integral theory, the formal
  surface category and its closed evaluation by the dual numbers, the formal Reidemeister and
  movie-relation homotopies, the movie presentation, the projective functor of the ordinary
  theory and the plane geometry; this roadmap evaluates those formal objects with `A_{h,t}` and
  proves nothing about them at the formal level.
- [Foams](../Foams/README.md) owns the general Frobenius reconstruction (§0.8), the Bar-Natan
  closed evaluation (§1.3), the nilvalent state spaces (§2.12) and the Bar-Natan monoidal
  2-categories `BN_A` (§4.2); §3.2 here takes hom-categories of `BN_A` and builds the functor from
  KhovanovHomology's formal category into them.
- The Gl2LinkHomologyFunctoriality roadmap (open PR 3771) owns sign-fixed `gl₂` functoriality and
  the `gl₂` theory with its `T`-family over `R[T]`; Layer 4 here is the projective functor only.
- [SpectralSequencesAndConvergence](../SpectralSequencesAndConvergence/README.md) owns the spectral
  sequence of a filtered complex and its convergence (Layers 3 and 5).
- [GeometricTopology](../GeometricTopology/README.md) owns the concordance group, the slice genus
  and its basic properties (Layer 6.1), Seifert surfaces and Seifert's algorithm (§4.3), torus knots
  and their braid presentation (§4.11), and the signature bounds (§§6.2, 6.5). The identification
  of `δ(D)` in §7.6 with minus the signature is not a target here.
- [CombinatorialHeegaardFloer](../CombinatorialHeegaardFloer/README.md) owns `τ`, its slice genus
  bound and its proof of the Milnor conjecture (§§3.7, 3.10), which GeometricTopology §4.8.3
  consumes; §7.5 here is an independent proof through `s`.
- The identification of `ℤ[h, t]` and `A_U` with the `U(2)`-equivariant cohomology of a point and of
  `CP¹` is equivariant topology and is not a target here; the roadmap uses the algebraic objects.

**Downstream consumers.**

- The KhovanovArcAlgebras roadmap (open PR 3776) builds its arc algebras over the Frobenius
  extensions of Layer 1 (§1.1, the changes of variable and scalar twists of §§1.3–1.4, the gradings
  of §1.5) and the circle tensors of §2.1, and cites the closed evaluation of §3.1 for the
  Frobenius normal form of saddle sequences.
- The SkeinLasagnaModules roadmap (open PR 3777) uses Lee's theorem and the generators `[s_o]`
  (§5.3), their behaviour under cobordisms (§5.4) and Rasmussen's invariant (Layer 7) for its Lee
  lasagna invariants.
- The GeometricTopologyPartII roadmap (open PR 3784) uses the slice-genus bound (§7.4) and the
  positive-knot formula (§7.5) in its Layer 12.3, the trace-embedding applications.

## Exact supplier contracts

### From Mathlib

- *Algebra.* `AdjoinRoot`, `AdjoinRoot.powerBasis'`, `AdjoinRoot.root`, `MvPolynomial`,
  `MvPolynomial.aeval`, `Polynomial`, `DualNumber`, `Algebra.TensorProduct`, `AlgEquiv`,
  `Ideal.quotientInfRingEquivPiQuotient`, `GradedRing`, `SetLike.GradedSMul`.
- *Coalgebras and pairings.* `Coalgebra`, `Coalgebra.IsFrobenius`, `CoalgEquiv` (`≃ₗc`), the
  base-change coalgebra on `S ⊗[R] A` (`Mathlib.RingTheory.Coalgebra.TensorProduct`),
  `LinearMap.IsPerfPair`, `LinearMap.mul`, `LinearMap.compr₂`. Mathlib PR 42067 (`FrobeniusAlgebra`,
  an algebra with a functional whose trace pairing is bijective) is the direction Mathlib is taking
  for this structure; §1.1's statements are phrased so that its interface can replace the perfect
  pairing hypothesis.
- *Tensor products.* `PiTensorProduct`, `PiTensorProduct.tmulEquiv`.
- *Homological algebra.* `CochainComplex`, `HomologicalComplex.homology`, `HomotopyEquiv`,
  `CochainComplex.mappingCone`, `HomotopyCategory`, `CategoryTheory.Quotient`,
  `CategoryTheory.Mat_`, `CategoryTheory.Mat_.lift`, `CategoryTheory.Idempotents.Karoubi`.

### From Tau Ceti

- *Frobenius traces.* `AdjoinRoot.lastCoeff`, `AdjoinRoot.isSymmetricFrobeniusFunctional_lastCoeff`.
- *The ordinary Khovanov algebra.* `TauCeti.Khovanov.coalgebra`,
  `TauCeti.Khovanov.baseChangeCoalgEquiv`, `TauCeti.Khovanov.quantumGradedObject`,
  `TauCeti.Khovanov.CircleTensor`, `TauCeti.Khovanov.circleBasis`,
  `TauCeti.Khovanov.circleDuality`, `TauCeti.Khovanov.fiberwiseSplit`,
  `PiTensorProduct.fiberwiseMul`.
- *Resolutions and complexes.* `TauCeti.PDCode.IsPlanar`, `TauCeti.PDCode.cubeState`,
  `TauCeti.PDCode.resolutionEdgeMap`, `TauCeti.PDCode.resolutionEdgeMap_comp_resolutionEdgeMap_comm`,
  `TauCeti.PDCode.resolveCrossing`, `TauCeti.PDCode.ResolvedCircle`,
  `TauCeti.OrientedPDCode.seifertState`, `TauCeti.OrientedPDCode.crossingSign`,
  `TauCeti.OrientedPDCode.Component`, `TauCeti.OrientedPDCode.ReidemeisterEquiv`,
  `CategoryTheory.Functor.cubeComplex`, `CategoryTheory.Functor.dualCube`,
  `TauCeti.OrientedPDCode.khovanovComplex`, `TauCeti.OrientedPDCode.khovanovComplexShiftIso`,
  `TauCeti.OrientedPDCode.khovanovHomology`,
  `TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`,
  `TauCeti.BraidWord.closure`.
- *Graded modules and spectral sequences.* `TauCeti.InternalGrading`,
  `TauCeti.InternalGrading.exists_isInternal_span_singleton`,
  `TauCeti.InternalGrading.nonTorsionDegrees`, `TauCeti.InternalGrading.supNonTorsionDegree`,
  `CochainComplex.filtrationFunctor`, `CochainComplex.spectralSequence`.
- *Knots in `S³`.* `TauCeti.SmoothCircleEmbedding.mirror`, `TauCeti.SmoothCircleEmbedding.reverse`,
  `TauCeti.SmoothCircleEmbedding.connectedSum`,
  `TauCeti.SmoothCircleEmbedding.IsConnectedSumPosition`, `TauCeti.unknot`, `TauCeti.torusKnot`,
  `TauCeti.KnotCobordism`, `TauCeti.KnotCobordism.symm`, `TauCeti.cobordismDistance`,
  `TauCeti.SmoothEmbedding.Concordant`,
  `TauCeti.SmoothEmbedding.Concordant.cobordismDistance_eq_zero`, `TauCeti.sliceGenus`,
  `TauCeti.SmoothSliceSurface`, `TauCeti.finrank_euclideanSpace_fin_succ_fact`.

### From KhovanovHomology

Conventions 1–3; §§1.2, 1.3, 1.5, 1.8 (transports, move words, cube edges, the local planar
calculus); §§2.5–2.8 (the formal surface category modulo `S`, `T`, `4Tu`, its grading and additive
envelope); §§3.3, 3.6, 3.7 (the total complex, formal complexes of tangles, closed evaluation);
§§4.1, 4.4–4.6 (formal Reidemeister maps, cancellations, invariance for diagrams and smooth links);
§§5.1, 5.3–5.5, 5.7, 5.10–5.11 (skein sequence, Künneth, mirror, orientation reversal, the action at
a mark, connected sums); §§7.1, 7.3–7.8 (collared cobordisms and their comparison with Tau Ceti's
knot cobordisms, the affine chart, movies, the movie presentation, the movie Euler count, the
formal movie-relation homotopies, the projective functor); §§8.2–8.3 (nesting and orientation bits
of circles).

### From Foams

§0.8 (Frobenius reconstruction, `existsUnique_frobeniusCoalgebra`), §1.3 (Bar-Natan evaluation and
Frobenius grading), §1.4 (KH1, the ordinary specialization and degree reversal), §2.12 (Bar-Natan
state spaces), §4.2 (the Bar-Natan monoidal 2-categories `BN_A`).

### From SpectralSequencesAndConvergence

§3.4 (finite filtrations), §5.1 (the spectral sequence of a decreasingly filtered complex and its
functoriality), §5.3 (convergence under cohomological boundedness).

### From GeometricTopology

Layer 6.1 (the concordance group, slice genus, `g_s ≤ g`), §4.3 (Seifert's algorithm and the genus
of its surface), §4.11 (the braid presentation of `T(p, q)`).

### From Gl2LinkHomologyFunctoriality (open PR 3771)

Sign-fixed functoriality (its Layers 5, 6 and 8) is cited for the boundary of Layer 4 only; no target here
consumes it.

## References

- D. Bar-Natan, *Khovanov's homology for tangles and cobordisms*, Geom. Topol. 9 (2005),
  1443–1499: §§4, 7, 8, 9.3.
- D. Bar-Natan, S. Morrison, *The Karoubi envelope and Lee's degeneration of Khovanov homology*,
  Algebr. Geom. Topol. 6 (2006), 1459–1469: §§3–4.
- M. Khovanov, *A categorification of the Jones polynomial*, Duke Math. J. 101 (2000), 359–426: §7.
- M. Khovanov, *Link homology and Frobenius extensions*, Fund. Math. 190 (2006), 179–190: §§2–3.
- P. B. Kronheimer, T. S. Mrowka, *Gauge theory for embedded surfaces I*, Topology 32 (1993),
  773–826.
- E. S. Lee, *An endomorphism of the Khovanov invariant*, Adv. Math. 197 (2005), 554–586:
  Theorem 1.2, Proposition 4.3, §§4–5.
- M. Mackaay, P. Turner, P. Vaz, *A remark on Rasmussen's invariant of knots*, J. Knot Theory
  Ramifications 16 (2007), 333–344.
- L. Piccirillo, *The Conway knot is not slice*, Ann. of Math. 191 (2020), 581–591.
- J. Rasmussen, *Khovanov homology and the slice genus*, Invent. Math. 182 (2010), 419–447:
  §§2–5, Theorems 1–4, Propositions 2.3, 3.3, 3.10, 3.11, 4.1, Lemma 3.5, Corollary 1.
- P. Turner, *Calculating Bar-Natan's characteristic two Khovanov homology*, J. Knot Theory
  Ramifications 15 (2006), 1335–1356.
