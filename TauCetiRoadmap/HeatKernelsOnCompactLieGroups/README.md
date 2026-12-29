# Roadmap: the Laplacian and the heat kernel on compact Lie groups

**Summary.** Let `G` be a compact Lie group, connected or not, and let `B` be an inner product on
its Lie algebra that is invariant under the adjoint action of `G`. The sum of the squares of the
left-invariant vector fields of a `B`-orthonormal basis is a second-order operator `Δ` on `G` that
does not depend on the basis. It has three descriptions: it is the action of a central element of
the enveloping algebra (the Casimir element of `B`), it is the Laplace–Beltrami operator of the
bi-invariant metric of `B`, and it is a scalar `−c_σ` on the matrix coefficients of each
irreducible representation `σ`. This roadmap proves that the three agree and develops the spectral
theory and the heat equation of `Δ` from the Peter–Weyl theorem.

The headline theorems are these.

- *Spectral decomposition.* `Δ` is essentially self-adjoint on the smooth functions and on the
  finite sums of matrix coefficients. The spectrum of `−Δ` is the set of the numbers `c_σ ≥ 0`, its
  resolvent is compact, and a function is smooth exactly when its Fourier coefficients decrease
  faster than every power of `1 + c_σ`. If `G` is connected and `σ` has highest weight `λ`, then
  `c_σ = ‖λ + ρ‖² − ‖ρ‖²`.
- *The heat kernel.* For `t > 0` the series `p_t = Σ_σ (dim σ) e^{−t c_σ} χ_σ` converges uniformly
  with all derivatives. Convolution with `p_t` is `e^{tΔ}`, it gives the unique solution of the heat
  equation with continuous initial value, and `p_t` is positive on the identity component of `G` and
  zero on the other components. On a connected group of positive dimension `p_t` tends to 1
  exponentially fast, at the rate of the smallest nonzero `c_σ`.
- *Ground states.* If `G` is connected, `a > 0` and `V` is a bounded measurable real function, then
  `−aΔ + V` is essentially self-adjoint on the smooth functions, has compact resolvent, and its
  lowest eigenvalue is simple with an eigenfunction that is positive almost everywhere; for smooth
  `V` the eigenfunction is smooth and positive at every point.
- *The Gaussian formula.* On a maximal torus of a compact connected `G`, `p_t` times the Weyl
  denominator is an explicit sum of Gaussians over the kernel of the exponential map, for every
  compact connected `G`, simply connected or not. It gives `p_t(1)` up to an exponentially small
  relative error and Weyl's law for `Σ_{c_σ ≤ R} (dim σ)²` with its constant.

The roadmap builds on Tau Ceti's Haar measure, Peter–Weyl theorem, maximal tori and Laplace–Beltrami
operator, and on
[RepresentationTheory/CompactGroupsPartII](../RepresentationTheory/CompactGroupsPartII/README.md)
for the classification of irreducible representations by highest weights. For Weyl's law it uses
Karamata's Tauberian theorem from
[InfinitelyDivisibleLawsAndTriangularArrays](../InfinitelyDivisibleLawsAndTriangularArrays/README.md).
It is the general form of the computations that
[SpecialFunctionsSU2MatrixElements](../SpecialFunctionsSU2MatrixElements/README.md) makes for SU(2)
in Euler angles, and it is complementary to [RiemannianGeometry](../RiemannianGeometry/README.md),
which treats Schrödinger operators on closed manifolds and no heat kernels.

Layer 1 constructs `Δ` and proves its invariance and naturality. Layer 2 diagonalizes it. Layer 3
constructs the heat kernel and proves that it is positive. Layer 4 computes heat kernels of
products, quotients and homogeneous spaces. Layer 5 treats `−aΔ + V` and its ground state. Layer 6
restricts to a maximal torus and proves the Gaussian formula, the short-time asymptotics and Weyl's
law.

## Conventions

1. **Groups.** `G` is a compact Lie group, that is, a compact smooth manifold with a smooth group
   structure over a finite-dimensional real model space; `n = dim G`. **`G` is not assumed
   connected; a statement that needs connectedness says so.** `G°` is the identity component, an
   open and closed normal subgroup of finite index `[G : G°]`. Finite groups are the case `n = 0`.
2. **The inner product is a parameter.** The Lie algebra 𝔤 is Mathlib's `GroupLieAlgebra I G`, the
   tangent space at 1. `B` denotes an inner product on 𝔤 with `B(Ad_g X, Ad_g Y) = B(X, Y)` for
   every `g ∈ G`, and not only for `g ∈ G°` (`AdInvariantInner`). Every compact Lie group has one
   (`nonempty_adInvariantInner`). The Killing form is not used as `B`: it is negative definite only
   when 𝔤 is semisimple, and it is degenerate for tori and for U(N) with N ≥ 1.
   `‖X‖² = B(X, X)`, and `‖·‖` also denotes the dual norm on 𝔤* and 𝔱*.
3. **Sign and time.** `Δ = Σ_i X̃_i²` is nonpositive, and the heat semigroup is `e^{tΔ}`, with no
   factor 1/2. For `X ∈ 𝔤` the field `X̃` is the left-invariant one, `(X̃f)(g) = d/ds f(g exp(sX))`
   at `s = 0` (`lieDeriv`).
4. **Measure.** Integrals over `G` are for the Haar *probability* measure `TauCeti.haarProb G`, and
   `p_t` is a density for that measure. `vol(G)` is the total volume of the Riemannian metric of `B`
   (`AdInvariantInner.volume`), and the Riemannian measure is `vol(G)` times Haar probability. For
   `n = 0` it is the counting measure.
5. **Convolution** is `(k ∗ f)(x) = ∫ k(xy⁻¹) f(y) dy`, as in `TauCeti.convolutionCLM`.
6. **Representations.** `σ` runs over the equivalence classes of irreducible continuous unitary
   representations on finite-dimensional complex Hilbert spaces, `TauCeti.IrrepClass ℂ G` with its
   models `TauCeti.IrrepModel ℂ G`; `d_σ` is the dimension and `χ_σ` the character. Matrix
   coefficients are `g ↦ ⟪σ(g)v, w⟫`, conjugate-linear in `v`, as in
   `ContRepresentation.matrixCoeff`. The coefficient of `u ∈ L²(G)` at an element `e_x` of the
   Peter–Weyl basis is `û(x)`; the index `x` consists of a class `σ` and a pair of indices below
   `d_σ`.
7. **Weights.** In Layer 6 and §2.2, `T` is a maximal torus with Lie algebra 𝔱 and `r = dim T`. A
   character `χ` of `T` has the real functional `ℓ_χ` with `χ(exp X) = e^{iℓ_χ(X)}`
   (CompactGroupsPartII §6.2). Roots are real functionals: `Ad(exp X)` is the rotation by `α(X)` on
   the root plane of `α`. A positive system `α_1, …, α_m` is the set of the roots that are positive
   at a fixed regular vector, so `n = r + 2m`; `ρ` is half the sum of the positive roots.
   Functionals on 𝔱 are identified with vectors by `B`, and `⟨·,·⟩` is `B` on either side.
8. **Names.** Names in code font without a namespace are suggestions, declared in `Suggested.lean`.

**Dictionary to the literature.** Many authors use `½Δ`, the kernel for the Riemannian measure, or
another normalization of `B`.

| Convention of the source | Translation |
| --- | --- |
| generator `½Δ` (Lévy, Liao, Choi–Takhtajan) | the kernel at time `t` is `p_{t/2}` |
| density for the Riemannian measure | `p_t / vol(G)` |
| inner product `sB`, `s > 0` | `Δ` and `c_σ` are divided by `s`, `p_t` becomes `p_{t/s}`, and `vol(G)` is multiplied by `s^{n/2}` |
| SU(2) with Casimir eigenvalue `j(j+1)` | `B(X, Y) = −2 tr(XY)`; `vol(SU(2)) = 16π²`, a round 3-sphere of radius 2 |
| U(N) with `⟨X, Y⟩ = −N tr(XY)` (Lévy) | `s = N/2` relative to `−2 tr(XY)` |

## Layer 1: The operator

### 1.1 The Laplacian and the Casimir element of an invariant inner product

For a basis `X_1, …, X_n` of 𝔤 let `(B^{ij})` be the inverse of the Gram matrix `(B(X_i, X_j))`
(`AdInvariantInner.gram`, for the auxiliary basis `lieBasis`). Define, for smooth `f : G → F` with
values in a finite-dimensional or Banach space `F`,

    Δf = Σ_{i,j} B^{ij} X̃_i X̃_j f

(`laplacian`). Prove:

- **Existence of invariant inner products** (`nonempty_adInvariantInner`): every compact Lie group,
  connected or not, has an inner product on 𝔤 that is invariant under `Ad_g` for all `g ∈ G`.
- **Independence of the basis** (`laplacian_eq_sum`): the operator is the same for every basis, and
  equals `Σ_i X̃_i²` for every `B`-orthonormal basis. It maps smooth functions to smooth functions
  (`contMDiff_laplacian`). For an inner product `sB` it is `s⁻¹Δ` (`laplacian_of_form_eq_smul`).
- **The Casimir element** (`AdInvariantInner.casimir`): `C_B = Σ_{i,j} B^{ij} X_i X_j` in the
  enveloping algebra U(𝔤) does not depend on the basis and is central (`casimir_mem_center`; Hall,
  Proposition 10.5, p. 270). Tau Ceti's action of U(𝔤) on smooth functions sends `C_B` to `Δ`
  (`envelopingAction_casimir`).
- **Comparison with the Casimir element of the Killing form.** Let κ be the Killing form of 𝔤. If `B
  = −sκ` with `s > 0`, then `C_B = −s⁻¹ · TauCeti.casimirElement`
  (`casimir_eq_smul_casimirElement`), where `B` is written on left-invariant derivations as
  `AdInvariantInner.bilinForm`. For general `B` let 𝔤 = 𝔷 ⊕ 𝔤_1 ⊕ … ⊕ 𝔤_k be the decomposition into
  the centre and simple ideals. The summands are `B`-orthogonal, on 𝔤_j one has `B = −s_j κ` with
  some `s_j > 0`, and

      C_B = Σ_a Z_a² − Σ_j s_j⁻¹ C_j,

  with `(Z_a)` a `B`-orthonormal basis of 𝔷 and `C_j` the image in U(𝔤) of the Killing Casimir
  element of 𝔤_j.

*Proof.* Average an inner product over `Ad(G)` with Haar measure. The change of basis is linear
algebra: `Σ B^{ij} X_i ⊗ X_j` is the element of 𝔤 ⊗ 𝔤 that corresponds to `B⁻¹`. Differentiating the
invariance at `g = 1` gives `B([Z, X], Y) + B(X, [Z, Y]) = 0`, so this element is annihilated by `ad
Z`, and `C_B` commutes with every `Z ∈ 𝔤`; these generate U(𝔤). In an orthonormal basis for `B =
−sκ` the `κ`-dual basis of `(X_i)` is `(−sX_i)`, hence `TauCeti.casimirElement = Σ X_i(−sX_i) = −s
C_B`. For general `B`, the decomposition of 𝔤 and the negative definiteness of κ on `[𝔤, 𝔤]` are
those of LieGroups §5A.1 for `G°`, a compact connected Lie group with the same Lie algebra. Distinct
simple ideals and the centre are orthogonal because `B([X, Y], Z) = B(X, [Y, Z])` vanishes for `X,
Y` in one simple ideal and `Z` in another summand, and a simple ideal is spanned by its brackets. On
𝔤_j the operator `S` with `κ(X, Y) = B(SX, Y)` is `B`-symmetric and commutes with `ad 𝔤_j`; an
eigenspace of `S` is a nonzero ideal, so `S` is a scalar, negative because `κ` is negative definite
on 𝔤_j.

*Needs:* Tau Ceti `TauCeti.envelopingAction`, `leftInvariantDerivationEquivGroupLieAlgebra`,
`TauCeti.casimirElement`, `TauCeti.casimirElement_eq_sum`,
`TauCeti.Lie.exists_isSymm_bilinForm_Ad_invariant`, `TauCeti.Lie.lieInvariant_of_adjoint_invariant`;
Mathlib `mulInvariantVectorField`, `contMDiff_mulInvariantVectorField`, `killingForm`;
RepresentationTheory/LieGroups §§2.2, 5A.1.

**Checks.**
- On the circle with `B(1, 1) = 1` for the generator of `θ ↦ e^{iθ}`, `Δ = d²/dθ²`, and
  `Δ e^{ikθ} = −k² e^{ikθ}`.
- On SU(2) with `B(X, Y) = −2 tr(XY)` the matrices `iσ_x/2, iσ_y/2, iσ_z/2` are orthonormal. The
  Killing form is `4 tr(XY)`, so `s = 1/2` and `C_B = −2 · TauCeti.casimirElement`. The Killing
  Casimir element acts on the adjoint representation as 1 and `C_B` acts as `−2 = −j(j+1)` with
  `j = 1`; the opposite sign or the factor `s` in place of `s⁻¹` would fail this.
- For U(2) the Killing form vanishes on the centre, and `Δ` contains the square of the central
  field, which no multiple of the Killing Casimir element contains.

### 1.2 Invariance, the Leibniz rule and Green's identity

Prove, for smooth `f` and `h`:

- **Translations**: `Δ(f(a·)) = (Δf)(a·)` and `Δ(f(·a)) = (Δf)(·a)` for all `a ∈ G`
  (`laplacian_comp_mul_left`, `laplacian_comp_mul_right`). The second statement uses that `B` is
  invariant under `Ad_a` for this `a`, whether or not `a ∈ G°`.
- **Inversion and right-invariant fields**: `Δ(f ∘ inv) = (Δf) ∘ inv` (`laplacian_comp_inv`), and
  `Δ = Σ_i (X_i^R)²` for the right-invariant fields of an orthonormal basis
  (`laplacian_eq_sum_right`).
- **Leibniz rule** (`laplacian_mul`): `Δ(fh) = f Δh + 2 Σ_i (X̃_i f)(X̃_i h) + h Δf`.
- **Green's identity** (`integral_conj_mul_laplacian`): `∫ f̄ Δh = −Σ_i ∫ (X̃_i f)‾ (X̃_i h)`. Hence
  `Δ` is symmetric and `−Δ` is nonnegative on smooth functions.
- **Kernel** (`laplacian_eq_zero_iff`): a smooth `f` satisfies `Δf = 0` exactly when it is locally
  constant. The space of solutions has dimension `[G : G°]`.

*Proof.* Left translations commute with left-invariant fields. From `g exp(sX) a = ga exp(s
Ad_{a⁻¹}X)` one gets `X̃(f(·a)) = ((Ad_{a⁻¹}X)~f)(·a)`, and `Ad_{a⁻¹}` maps orthonormal bases to
orthonormal bases. Let `Δ^R = Σ_i (X_i^R)²`, where `(X^R f)(g) = d/ds f(exp(sX)g)` at `s = 0`. By
the mirror argument `Δ^R` does not depend on the basis and commutes with left and right
translations. At `g = 1` both `Δf` and `Δ^R f` are `Σ_i d²/ds² f(exp(sX_i))` at `s = 0`, so they
agree at 1 and, by left translation, everywhere. Since `X̃(f ∘ inv) = −(X^R f) ∘ inv`, inversion
exchanges `Δ` and `Δ^R`. Haar measure is right-invariant, so `∫ X̃f = 0`, which gives Green's
identity from the product rule. If `Δf = 0`, Green's identity with `h = f` gives `X̃_i f = 0` for
all `i`, so `df = 0`.

*Needs:* §1.1; Tau Ceti
`TauCeti.Lie.mulInvariantVectorField_eq_mulRightInvariantVectorField_adjoint`,
`TauCeti.Lie.mfderiv_mul_right_mulInvariantVectorField`, `TauCeti.haarProb`; Mathlib
`MeasureTheory.integral_mul_right_eq_self`.

**Checks.**
- On O(2) the functions `1` and `det` are both harmonic and the kernel of `Δ` has dimension 2.
- Let `G = U(1)² ⋊ {1, τ}`, with `τ` exchanging the factors, and let `B'` be the inner product `x² +
  4y²` on ℝ², which is invariant under `Ad` of `G°` and not of `G`. The operator `∂_x² + ¼∂_y²` maps
  `e^{ix}` to `−e^{ix}` and its composition with the conjugation by `τ`, which is `e^{iy}`, to
  `−¼e^{iy}`, so it is not right-invariant under `τ`. Invariance under `Ad(G°)` alone is not
  sufficient.

### 1.3 The Laplace–Beltrami operator of the bi-invariant metric

Let `B` also denote the left-invariant Riemannian metric that it determines
(`AdInvariantInner.metric`); it is bi-invariant. Prove:

- **Comparison** (`laplacian_eq_laplaceBeltrami`): `Δf = div grad f` for real smooth `f`, with Tau
  Ceti's `TauCeti.Manifold.laplaceBeltrami`; for complex `f` the operator `−Δ` is
  `TauCeti.Manifold.complexNegLaplacian` (Liao, Propositions 2.5 and 2.6, pp. 48–49).
- **Volume** (`riemannianVolume_eq`): the Riemannian measure is `vol(G)` times the Haar probability
  measure, and `0 < vol(G) < ∞`.

*Proof.* The Laplace–Beltrami operator is the trace of the Hessian, and
`Hess f(X̃, X̃) = X̃X̃f − (∇_{X̃}X̃)f`. For an `Ad`-invariant inner product `∇_{X̃}Ỹ = ½[X, Y]~`, so
the correction vanishes. The Riemannian measure of a left-invariant metric is a left Haar measure,
finite by compactness and nonzero.

*Needs:* §1.1; Tau Ceti `TauCeti.Manifold.laplaceBeltrami`,
`TauCeti.Manifold.laplaceBeltrami_eq_sum_hessian`, `TauCeti.leftInvariantMetric`,
`ContinuousLinearMap.leviCivitaConnection_leftInvariantMetric_mulInvariantVectorField`,
`TauCeti.isHaarMeasure_riemannianVolume_of_inner_mfderiv_mul_left`,
`TauCeti.Manifold.complexNegLaplacian`.

**Checks.**
- For `n = 0` both operators are 0, and `vol(G) = |G|`.
- `vol(U(1)) = 2π` for `B(1, 1) = 1`.
- The Lie algebra of the group of affine maps `x ↦ ax + b`, `a > 0`, has no `Ad`-invariant inner
  product, and for every left-invariant metric on this group `Σ X̃_i²` differs from the
  Laplace–Beltrami operator by a nonzero first-order term. The comparison uses the invariance of
  `B`.

### 1.4 Homomorphisms, products and finite powers

- **Metric homomorphisms.** Let `φ : G → G'` be a smooth homomorphism of compact Lie groups whose
  differential 𝔤 → 𝔤' (`lieDifferential`) is onto and is isometric from the `B`-orthogonal
  complement of its kernel to `B'` (`IsMetricHom`). Then `Δ_G(f ∘ φ) = (Δ_{G'} f) ∘ φ`
  (`laplacian_comp_of_isMetricHom`). A *metric quotient* is a surjective metric homomorphism. For a
  surjective smooth `φ` and a given `B` there is exactly one `B'` that makes `φ` a metric quotient.
  If a surjective `φ` has a finite kernel, then for a given `B'` there is exactly one such `B`, the
  pullback of `B'` under the isomorphism 𝔤 ≅ 𝔤'.
- **The identity component.** `G°` is a compact connected Lie group with Lie algebra 𝔤, `B` is an
  invariant inner product on it, and the inclusion `G° → G` is a metric homomorphism. Hence
  `Δ_{G°}(f|_{G°}) = (Δ_G f)|_{G°}`, and `vol(G) = [G : G°] vol(G°)`. The same holds for every open
  subgroup in place of `G°`.
- **Products.** For `B` on `G` and `B'` on `G'` the orthogonal sum is an invariant inner product on
  `G × G'` (`IsProductForm`, `exists_isProductForm`), and `Δ_{G×G'} = Δ_G ⊗ 1 + 1 ⊗ Δ_{G'}`: the
  operator is the sum of the two partial Laplacians (`laplacian_prod`).
- **Finite powers.** For a finite set `E` and the orthogonal sum of copies of `B` on `G^E`
  (`IsPowerForm`), `Δ_{G^E} = Σ_{e ∈ E} Δ_e`, with `Δ_e` the Laplacian in the variable `e`
  (`laplacian_pi`). For `E = ∅` it is the operator 0 on a point.

*Proof.* `X̃(f ∘ φ) = ((dφ X)~ f) ∘ φ`. Take an orthonormal basis of 𝔤 adapted to `ker dφ` and its
complement: the first part contributes 0 and the second maps to an orthonormal basis of 𝔤'. The form
`B'` exists because `ker dφ` is `Ad`-invariant and `φ` is onto; the differential of a surjective
smooth homomorphism is onto by Sard's theorem and homogeneity. The components of `G` are translates
of `G°`, and translations are isometries. For products use the union of orthonormal bases of the
factors.

*Needs:* §§1.1, 1.3; Tau Ceti `ContMDiffMonoidMorphism.mfderiv_mulInvariantVectorField`,
`MonoidHom.groupLieAlgebraMap_adjointContinuousLinearMap`, `Pi.lieGroup`,
`TauCeti.Lie.lieSubalgebraOfSubgroup_connectedComponentOfOne`; Mathlib `LieGroup`,
`ModelWithCorners.prod`, `ModelWithCorners.pi`; RepresentationTheory/LieGroups §2.2.

**Checks.**
- For `φ : U(1) → U(1)`, `φ(z) = z²`, and `B(1, 1) = 1` upstairs, `B'(1, 1) = 1/4`, so
  `Δ' = 4 d²/dθ²` and `Δ'(e^{iθ}) = −4e^{iθ}`, equal to `Δ(e^{2iθ}) = −4e^{2iθ}` after pullback.
- For the inclusion U(1) → SU(2) as diagonal matrices, which is not surjective, `Δ` does not
  commute with restriction, with `B = −2 tr` on su(2): the character `χ` of the standard
  representation has `Δχ = −¾χ`, and its restriction `2cos(θ/2)`, in the unit-speed parameter `θ`,
  is an eigenfunction of `d²/dθ²` with eigenvalue `−¼`.

### Examples

The circle, O(2), SU(2) and U(2) in the Checks above; tori `(ℝ/2πℤ)^r` with `B` the standard inner
product, where `Δ = Σ_j ∂_j²`.

### Dependencies

§1.1 is the foundation. §§1.2 and 1.3 use §1.1, and §1.4 uses §§1.1 and 1.3.

## Layer 2: The spectral decomposition

### 2.1 The Casimir eigenvalue of an irreducible representation

For an irreducible `σ` define `c_σ = −Re (Δχ_σ)(1) / d_σ` (`casimirEigenvalue`). Prove:

- **Eigenfunctions** (`laplacian_matrixCoeff`): `Δm = −c_σ m` for every matrix coefficient `m` of
  `σ`. In particular `Δχ_σ = −c_σχ_σ`, and `Σ_i dσ(X_i)² = −c_σ` for an orthonormal basis.
- `c_σ ≥ 0` (`casimirEigenvalue_nonneg`), and `c_σ` depends only on the class of `σ`
  (`casimirEigenvalue_congr`).
- **Vanishing** (`casimirEigenvalue_eq_zero_iff`): `c_σ = 0` exactly when `σ` is trivial on `G°`.
  For connected `G` this is the trivial representation only.
- **Operations**: the conjugate representation of `σ` has the same eigenvalue; the external tensor
  product of `σ` on `G` and `τ` on `G'` has the eigenvalue `c_σ + c_τ` for the product form of §1.4;
  for a metric quotient `φ : G → G'` the eigenvalue of `τ ∘ φ` is `c_τ`. If `σ` restricted to `G°`
  contains the irreducible `τ`, then `c_σ = c_τ` for the same `B`.

*Proof.* A finite-dimensional continuous representation is smooth. The coefficient
`g ↦ ⟪σ(g)v, w⟫` has `Δ`-image `⟪σ(g) dσ(C_B) v, w⟫`, and `dσ(C_B)` commutes with `σ(G)`: for
`g ∈ G` conjugation by `σ(g)` replaces the orthonormal basis `(X_i)` by `(Ad_g X_i)`. By Schur's
lemma it is a scalar, and its trace is `(Δχ_σ)(1)`. Each `dσ(X_i)` is skew-Hermitian, so
`c_σ‖v‖² = Σ_i ‖dσ(X_i)v‖²`, which is nonnegative and vanishes for all `v` only if `dσ = 0`.

*Needs:* §§1.1–1.4; Tau Ceti `TauCeti.IrrepModel`, `TauCeti.IrrepClass`,
`ContRepresentation.matrixCoeff`, `ContRepresentation.character`,
`OrthonormalBasis.isUnitary_conjugate`, `Representation.isIrreducible_externalTensor` and the
smoothness of continuous finite-dimensional representations; Mathlib Schur's lemma.

**Checks.**
- On U(1) with `B(1, 1) = 1` the character `z^k` has `c = k²`, and `z^k`, `z^{−k}` have equal
  eigenvalues.
- On O(2) the character `det` is nontrivial and has `c = 0`; the two-dimensional representation
  with weights `±k` has `c = k²`.
- For the group `U(1)² ⋊ {1, τ}` of §1.2 and the noninvariant `B'`, the irreducible representation
  with weights `(1, 0)` and `(0, 1)` has matrix coefficients with eigenvalues `−1` and `−¼`, so the
  scalar does not exist.

### 2.2 The eigenvalue in terms of the highest weight

Let `G` be connected and fix a positive system. A real functional `μ` on 𝔱 is a weight of `σ` if
some `v ≠ 0` satisfies `σ(exp X)v = e^{iμ(X)}v` for all `X ∈ 𝔱` (`IsWeight`). The highest weight `λ`
is the unique weight such that `λ + α` is not a weight for any positive root `α`
(`IsHighestWeight`); it is dominant and is the functional of a character of `T`
(`existsUnique_isHighestWeight`). Prove

    c_σ = ‖λ + ρ‖² − ‖ρ‖² = ‖λ‖² + 2⟨λ, ρ⟩

(`IsHighestWeight.casimirEigenvalue_eq`; Hall, Proposition 10.6, p. 271, for semisimple 𝔤; Sugiura,
Lemma 1.1, pp. 35–37, for compact connected groups), and `‖λ‖² ≤ c_σ ≤ ‖λ‖² + 2‖λ‖‖ρ‖`.

*Proof.* Choose the orthonormal basis of 𝔤 adapted to 𝔱 and the root planes: `H_1, …, H_r` of 𝔱 and,
for each positive root `α`, an orthonormal basis `X_α, Y_α` of its plane with `[H, X_α] = α(H)Y_α`
and `[H, Y_α] = −α(H)X_α`. By invariance `[X_α, Y_α] = α♯`, the vector of 𝔱 dual to `α`. On a
highest weight vector `v`, `dσ(H)v = iλ(H)v`, and the combination `E_α = dσ(X_α) − i dσ(Y_α)`, which
raises the weight by `α`, kills `v`. With `F_α = dσ(X_α) + i dσ(Y_α)` one gets `dσ(X_α)² + dσ(Y_α)²
= F_αE_α + i dσ([X_α, Y_α])`, which acts on `v` as `i · iλ(α♯) = −⟨λ, α⟩`. The sum over the basis is
`−‖λ‖² − Σ_α ⟨λ, α⟩ = −‖λ‖² − 2⟨λ, ρ⟩`. Since `λ` is dominant, `⟨λ, ρ⟩ ≥ 0`.

*Needs:* §2.1; Tau Ceti `TauCeti.IsRootPlaneDecomposition`,
`TauCeti.exists_isRootPlaneDecomposition`, `TauCeti.Lie.IsMaximalTorus`;
RepresentationTheory/CompactGroupsPartII §§6.2, 6.5, 6.6, 6.7.

**Checks.**
- SU(2) with `B = −2 tr`: `‖α‖ = 1`, `ρ = α/2`, the highest weight of spin `j` is `jα`, and
  `c = (j + ½)² − ¼ = j(j+1)`.
- For a torus `ρ = 0` and `c = ‖λ‖²`.
- For U(N) with `B = −2 tr` and highest weight `λ_1 ≥ … ≥ λ_N`, `c = ½(Σ_i λ_i² + Σ_{i<j}(λ_i −
  λ_j))` (Lévy, (18), p. 20, after rescaling): `N/2` for the standard representation and for `det`,
  and `N` for the adjoint representation on the traceless matrices.

### 2.3 A Sobolev inequality and the growth of the eigenvalues

Convergence of every series below rests on the following elementary statements, valid for every
compact Lie group.

- **Sobolev inequality** (`exists_norm_sq_le_integral`): there is `C` with
  `sup |f|² ≤ C ∫ f̄ (1 − Δ)^n f` for all smooth `f : G → ℂ`.
- **Derivatives**: for a word `I = (i_1, …, i_k)` and `X̃_I = X̃_{i_1} ⋯ X̃_{i_k}`,
  `‖X̃_I f‖² ≤ ∫ f̄ (−Δ)^k f` in `L²`; more precisely the sum over all words of length `k` of
  `‖X̃_I f‖²` equals `∫ f̄ (−Δ)^k f`.
- **Summability** (`summable_dim_sq_div`): `Σ_σ d_σ² (1 + c_σ)^{−n} ≤ C`, with the constant `C` of
  the Sobolev inequality.
- **Finiteness** (`finite_setOf_casimirEigenvalue_le`): for every `R` only finitely many classes
  have `c_σ ≤ R`, and `Σ_{c_σ ≤ R} d_σ² ≤ C(1 + R)^n` for `R ≥ 0`.
- **Sup bounds**: `sup |X̃_I m| ≤ C^{1/2}(1 + c_σ)^{(n + |I|)/2} ‖m‖_{L²}` for every matrix
  coefficient `m` of `σ`.

*Proof.* Fix a chart at 1 and a cutoff `φ` equal to 1 at 1 with support in a coordinate cube. For
smooth `f`, `f(1)` is the integral of `∂_1 ⋯ ∂_n(φf)` over an orthant, so `|f(1)| ≤ C_1‖∂_1 ⋯
∂_n(φf)‖_{L²}`. The coordinate fields are combinations of the `X̃_i` with smooth coefficients, so
`∂_1 ⋯ ∂_n(φf) = Σ_{|I| ≤ n} b_I X̃_I f` with bounded `b_I`, and `|f(1)|² ≤ C_2 Σ_{|I| ≤ n} ‖X̃_I
f‖²`. Left translation commutes with the `X̃_i` and preserves Haar measure, so the same bound holds
at every point. For the derivatives use that `Δ` commutes with every `X̃_j` (`C_B` is central) and
Green's identity: `Σ_j ∫ (X̃_j h)‾(−Δ)^m X̃_j h = ∫ h̄(−Δ)^{m+1}h`; induction on `k` gives the
equality. Finally `Σ_{k ≤ n} ∫ f̄(−Δ)^k f ≤ ∫ f̄(1 − Δ)^n f`, because the binomial coefficients are
at least 1 and every term is nonnegative.

For the summability let `F` be a finite set of classes and `f = Σ_{σ∈F} d_σ(1 + c_σ)^{−n} χ_σ`, and
let `S = Σ_{σ∈F} d_σ²(1 + c_σ)^{−n}`. Then `f(1) = S`, and by orthonormality of the characters `∫
f̄(1 − Δ)^n f = S`. So `S² ≤ CS`, hence `S ≤ C`. Finiteness and the bound on the counting function
follow because every `d_σ ≥ 1`. The sup bounds are the Sobolev inequality for `X̃_I m`.

*Needs:* §§1.2, 2.1; Tau Ceti `TauCeti.haarProb` and the orthonormality of the irreducible
characters; Mathlib `ContDiffBump`, integration by parts, Cauchy–Schwarz in `L²`.

**Checks.**
- On U(1), `n = 1` and `Σ_k (1 + k²)^{−1}` converges, while `Σ_k 1` does not: the exponent 0 is not
  enough.
- On a finite group `n = 0` and the summability is `Σ_σ d_σ² ≤ C` with `C = |G|`: the inequality
  `|f(1)|² ≤ |G| ∫ |f|²` is sharp for `f = 1_{1}`, and `Σ_σ d_σ² = |G|`.
- On SU(2) the terms are `(2j+1)²(1 + j(j+1))^{−3}`, of order `j^{−4}`.

### 2.4 Self-adjointness, spectrum, spectral gap and the Poincaré inequality

Let `−Δ` also denote the operator on `L²(G)` that is diagonal in the Peter–Weyl basis with the
eigenvalue `c_σ` on the coefficients of `σ` (`negLaplacian`). Its domain is the set of `u` with
`Σ_x c_σ² |û(x)|² < ∞`. Prove:

- **Self-adjointness** (`isSelfAdjoint_negLaplacian`), agreement with the differential operator on
  smooth functions (`negLaplacian_toLp`), and **essential self-adjointness**: the span of the matrix
  coefficients (`matrixCoeffL2`) and the smooth functions (`smoothL2`) are cores
  (`hasCore_matrixCoeffL2`, `hasCore_smoothL2`; Huebschmann–Rudolph–Schmidt, p. 473, for compact
  connected `K`). Under the unitary map `L²(G, vol) → L²(G)` that multiplies by `vol(G)^{1/2}`, the
  operator is the closure of Tau Ceti's `TauCeti.Manifold.initialNegLaplacian`.
- **Spectrum** (`spectrum_negLaplacian`): `{c_σ}`, a closed discrete set; the eigenvalue `c` has the
  finite multiplicity `Σ_{c_σ = c} d_σ²`. The resolvent is compact
  (`hasCompactResolvent_negLaplacian`).
- **Spectral gap** (`spectralGap`): for `n > 0` the number `λ₁ = min {c_σ : c_σ > 0}` exists
  (`exists_casimirEigenvalue_eq_spectralGap`).
- **Poincaré inequality** for connected `G`: `λ₁ ∫ |f − ∫f|² ≤ Σ_i ∫ |X̃_i f|²` for smooth `f`
  (`spectralGap_mul_integral_le`), and for `n > 0` no larger constant has this property
  (`spectralGap_isGreatest`). For general `G` the same holds with `∫f` replaced by the function
  whose value on each component is the mean of `f` there.

*Proof.* The diagonal operator of a real sequence is self-adjoint and the span of the basis is a
core. By §2.1 it acts on the span as the differential operator. For smooth `f`, Green's identity
gives `(−Δf)^(x) = c_σ f̂(x)`, so `f` lies in the domain, and a subspace of the domain that contains
a core is a core. The spectrum is the closure of the eigenvalues, which is a locally finite set by
§2.3, and a diagonal operator whose coefficients tend to infinity has compact resolvent. For `n > 0`
some irreducible representation is nontrivial on `G°`, since matrix coefficients separate points.
The Poincaré inequality is `Σ c_σ|f̂(x)|² ≥ λ₁ Σ_{c_σ>0}|f̂(x)|²`, with equality for a matrix
coefficient of a `σ` with `c_σ = λ₁`; the functions with `c_σ = 0` are the locally constant ones by
§1.2.

*Needs:* §§1.2, 1.3, 2.1, 2.3; Tau Ceti `TauCeti.stdPeterWeylBasis`, `TauCeti.modelSubmodule`,
`HilbertBasis.diagonalPMap`, `HilbertBasis.isSelfAdjoint_diagonalPMap`,
`HilbertBasis.spectrum_diagonalPMap`, `HilbertBasis.hasCompactResolvent_diagonalPMap_iff`,
`TauCeti.Manifold.initialNegLaplacian`; Mathlib `LinearPMap.HasCore`.

**Checks.**
- On U(1) the constant is `λ₁ = 1` (Wirtinger's inequality), with equality for `cos θ`.
- On O(2) the eigenvalue 0 has multiplicity 2, and the inequality with the global mean fails for
  `f = det`: the right side is 0 and the variance is 1.
- On SU(2) with `B = −2 tr`, `λ₁ = 3/4` with multiplicity 4; on SO(3) with the same Lie algebra
  form, `λ₁ = 2` with multiplicity 9.

### 2.5 Smooth functions and Fourier coefficients

For `k ≥ 0` let `H^k(G)` be the set of `u ∈ L²(G)` with `Σ_x (1 + c_σ)^k |û(x)|² < ∞`, with that sum
as the square of its norm. Prove:

- On smooth functions the norm of `H^k` is equivalent to `(Σ_{|I| ≤ k} ‖X̃_I f‖²)^{1/2}`, and smooth
  functions are dense in `H^k(G)`.
- Multiplication by a smooth function is bounded on every `H^k(G)`.
- **Smooth functions are the rapidly decreasing Fourier series** (`mem_smoothL2_iff`; Sugiura,
  Theorem 3, pp. 42–43, for compact connected groups): the class `u` has a smooth representative
  exactly when `sup_x (1 + c_σ)^k |û(x)| < ∞` for every `k`, exactly when `u ∈ H^k(G)` for every
  `k`. The Fourier series of a smooth function then converges to it uniformly with all derivatives
  `X̃_I`.

*Proof.* The equivalence of norms is the identity for the derivatives in §2.3 with the binomial
expansion of `(1 + c)^k`. Multiplication is bounded by the Leibniz rule in the derivative norm on
smooth functions and extends by density. If `f` is smooth, the coefficients of `(1 − Δ)^k f` are
`(1 + c_σ)^k f̂(x)` and are bounded. Conversely, by the sup bounds of §2.3 the series of `X̃_I e_x`
times a coefficient bounded by `C_k(1 + c_σ)^{−k}` is dominated by `Σ_σ d_σ²(1 + c_σ)^{(n + |I|)/2 −
k}`, finite for `k ≥ n + (n + |I|)/2`. A series of smooth functions that converges uniformly with
all `X̃_I`-derivatives has a smooth sum.

*Needs:* §§1.2, 2.3, 2.4; Mathlib `contDiff_tsum` and `hasFDerivAt_tsum`.

**Checks.**
- On U(1) with `û(k) = (1 + k²)^{−1}` the function is continuous and not smooth: its first
  derivative jumps at `θ = 0`.
- On a finite group every function is smooth and the condition is empty.

### 2.6 Invariant functions, class functions and homogeneous spaces

Let `S` be a closed subgroup of `G × G`, acting on functions by `((a, b)·f)(x) = f(a⁻¹xb)`. Prove:

- The projection onto the `S`-invariant functions in `L²(G)` commutes with `−Δ`. The restriction of
  `−Δ` to the closed subspace `L²(G)^S` is self-adjoint with compact resolvent; the smooth invariant
  functions are a core; its eigenvalues are the `c_σ` for which the span `M_σ` of the matrix
  coefficients of `σ` has a nonzero `S`-invariant element, and `σ` contributes the multiplicity
  `dim M_σ^S`.
- **Class functions**, `S` the diagonal: the characters `χ_σ` are an orthonormal basis of
  eigenfunctions, one for each `σ`, and smooth class functions are the series `Σ a_σχ_σ` with `a_σ`
  rapidly decreasing.
- **Right `K`-invariant functions**, `S = {1} × K`: `σ` contributes `d_σ · dim V_σ^K`.
  **Bi-invariant functions**, `S = K × K`: `σ` contributes `(dim V_σ^K)²`.

*Proof.* The projection is the average of the operators of `S` over its Haar probability measure;
these commute with `Δ` by §1.2 and preserve each finite-dimensional `M_σ`, and they preserve
smoothness. An averaged core is a core of the restriction. The multiplicities are those of invariant
vectors in `M_σ ≅ V_σ* ⊗ V_σ`; for the diagonal the dimension is 1 by Schur's lemma.

*Needs:* §§1.2, 2.1, 2.4, 2.5; Tau Ceti `TauCeti.peterWeylBlock`, `TauCeti.characterBasis`,
`TauCeti.haarProb`.

**Checks.**
- For `G = SO(3)` and `K = SO(2)`, `B = −2 tr` on su(2) = so(3): each `l ≥ 0` has `dim V_l^K = 1`
  and contributes `l(l+1)` with multiplicity `2l + 1`, the spectrum of the unit sphere `S²`.
- On SU(2), class functions have simple spectrum `j(j+1)`, `j ∈ ½ℕ`.

### 2.7 The Laplacian of SU(2) in Euler angles

Let `G = SU(2)` with `B(X, Y) = −2 tr(XY)`. Prove that on the chart of the Euler angles `Δ` is the
operator `eulerLaplacian` of SpecialFunctionsSU2MatrixElements §4.3, and that `Δ` equals its
operators `rightCasimir` and `leftCasimir` on smooth functions.

*Proof.* The three fields of `rightCasimir` are derivatives along `g exp(sX)` for an orthonormal
basis of su(2), so `rightCasimir` is `Σ X̃_i²`, and `leftCasimir` is the sum of the squares of the
right-invariant fields. Both are `Δ` by §§1.1 and 1.2. The coordinate form is the theorem of that
section for `rightCasimir`.

*Needs:* §§1.1, 1.2; SpecialFunctionsSU2MatrixElements §4.3.

**Checks.**
- On the entry `g ↦ g₀₀`, a matrix coefficient of spin ½, all three operators give `−¾g₀₀`, which is
  `−c_{1/2}g₀₀`.
- With `B(X, Y) = −tr(XY)` the fields are not orthonormal, and `Δ` is twice `rightCasimir`.

### Examples

Tori: `σ` is a character with weight `k ∈ ℤ^r` and `c = |k|²`. SU(2) and SO(3) as above. A finite
group: `Δ = 0` and every `c_σ = 0`.

### Dependencies

§2.1 uses Layer 1. §2.2 uses §2.1 and nothing later in this roadmap uses it before Layer 6. §2.3
uses §2.1, §2.4 uses §§2.1 and 2.3, §2.5 uses §§2.3–2.4, §2.6 uses §§2.1, 2.4 and 2.5, and §2.7 uses
Layer 1.

## Layer 3: The heat semigroup and the heat kernel

### 3.1 The series

For `t > 0` define

    p_t = Σ_σ d_σ e^{−t c_σ} χ_σ

as a sum in the Banach space of continuous functions on `G` (`groupHeatKernel`). Prove:

- **Convergence** (`summable_groupHeatKernel`): the series converges absolutely in the uniform norm,
  and after applying `∂_t^k X̃_I` termwise it converges absolutely and uniformly on `[t_0, ∞) × G`
  for every `t_0 > 0`, every `k` and every word `I`. For fixed `x` the function `t ↦ p_t(x)` is the
  restriction of a holomorphic function on `Re t > 0`.
- **Smoothness** (`contMDiffOn_groupHeatKernel`): `(t, x) ↦ p_t(x)` is smooth on `(0, ∞) × G`.
- **Heat equation** (`hasDerivAt_groupHeatKernel`): `∂_t p_t = Δp_t`.

The definition does not depend on the choice of the models in the classes `σ`, because characters
and eigenvalues do not.

*Proof.* `|X̃_I(d_σχ_σ)| ≤ C^{1/2}(1 + c_σ)^{(n+|I|)/2} d_σ` by §2.3, since `‖χ_σ‖_{L²} = 1`. For `t
≥ t_0` the function `c ↦ c^k(1 + c)^{(3n+|I|)/2}e^{−tc}` is bounded, so the terms are dominated by a
multiple of `d_σ²(1 + c_σ)^{−n}`, which is summable. The bound for complex `t` is the same with `Re
t`.

*Needs:* §§2.1, 2.3; Mathlib `Complex.differentiableOn_tsum_of_summable_norm`, `hasDerivAt_tsum`,
`contDiff_tsum`.

**Checks.**
- On U(1), `p_t(e^{iθ}) = Σ_k e^{−tk²}e^{ikθ}`, equal to `1 + 2 Σ_{k≥1} e^{−tk²} cos kθ`.
- At `t = 0` the series is `Σ d_σχ_σ`, which diverges at `x = 1` unless `G` is finite.

### 3.2 Algebraic properties, the semigroup and its trace

Prove, for `s, t > 0`:

- `p_t` is a class function, `p_t(x⁻¹) = p_t(x)` (`groupHeatKernel_conj`), and it is real;
- `∫ p_t = 1` (`integral_groupHeatKernel`) and `p_s ∗ p_t = p_{s+t}` (`groupHeatKernel_add`);
- **Semigroup** (`heatOperator`): `u ↦ p_t ∗ u` is the bounded operator `e^{tΔ}` on `L²(G)`, that
  is, `e^{−tc_σ}` on the coefficients of `σ` (`heatOperator_stdPeterWeylBasis`). With the identity
  at `t = 0` these operators form a strongly continuous semigroup of self-adjoint contractions whose
  generator is the closure of `Δ` (`mem_domain_negLaplacian_iff_tendsto`);
- **Trace** (`trace_heatOperator`): `e^{tΔ}` is trace class with `tr e^{tΔ} = Σ_σ d_σ²e^{−tc_σ} =
  p_t(1)` (Applebaum, Theorem 5.3, p. 17), and its squared Hilbert–Schmidt norm is `∫ |p_t|² =
  p_{2t}(1)`.

*Proof.* The set of classes is closed under conjugation, and `σ̄` has the character `χ̄_σ` and the
same eigenvalue; this gives reality, and `χ_σ(x⁻¹) = χ̄_σ(x)` gives inversion symmetry. The mass is
the coefficient at the trivial representation. A matrix coefficient `m` of `σ` in the sense of
Conventions 6 is a linear combination of the entries of `σ̄`, so Schur orthogonality gives `d_σχ̄_σ
∗ m = m`, and `χ_τ ∗ m = 0` for `τ` not equivalent to `σ̄`. As `σ̄` has the weight `d_σe^{−tc_σ}`,
`p_t ∗ m = e^{−tc_σ}m`. The operator is diagonal with nonnegative summable eigenvalues, each
`e^{−tc_σ}` with multiplicity `d_σ²`. The generator of a diagonal semigroup is the diagonal
operator.

*Needs:* §§2.1, 2.4, 3.1; Tau Ceti `TauCeti.convolutionOperator`, `TauCeti.convolutionCLM`,
`OrthonormalBasis.isUnitary_conjugate`, `ContinuousLinearMap.trace`,
`TauCeti.OperatorIdealFamily.traceClass`, `TauCeti.Semigroups.StronglyContinuousSemigroup`;
RepresentationTheory/CompactGroupsPartII §0.2.

**Checks.**
- On O(2) with `c = k²`: `p_t(1) = 1 + 1 + Σ_{k≥1} 4e^{−tk²} = 2 Σ_{k∈ℤ} e^{−tk²}`, twice the value
  for SO(2).
- On U(1), `∫ p_s(xy⁻¹)p_t(y) dy` has the `k`-th coefficient `e^{−sk²}e^{−tk²}`. With an
  unnormalized measure of mass `2π` the semigroup law would carry a factor `2π`.

### 3.3 The heat equation: uniqueness, positivity and short time

- **Existence.** For `f ∈ C(G)` the function `u(t, x) = (p_t ∗ f)(x)` is smooth on `(0, ∞) × G`,
  solves `∂_t u = Δu`, and extends continuously to `[0, ∞) × G` with `u(0, ·) = f`; the last
  statement is the **approximate identity** `p_t ∗ f → f` uniformly
  (`tendsto_groupHeatKernel_convolution`; Urakawa, Theorem 1, p. 288, for simply connected `G`).
- **Weak maximum principle.** Let `u` be real, continuous on `[0, T) × G`, smooth on `(0, T) × G`,
  with `∂_t u ≥ Δu`. If `u(0, ·) ≥ 0`, then `u ≥ 0`.
- **Uniqueness** (`heatEquation_unique`): a function that is continuous on `[0, T) × G`, smooth on
  `(0, T) × G` and solves the heat equation is `p_t ∗ u(0, ·)`.
- **Nonnegativity** (`groupHeatKernel_nonneg`): `p_t ≥ 0`. So `e^{tΔ}` preserves positivity and is a
  contraction on `C(G)` and on `L^q(G)` for `1 ≤ q ≤ ∞`.

*Proof.* The order is: maximum principle, nonnegativity, approximate identity, uniqueness. For the
maximum principle fix `T' < T` and `ε > 0` and suppose `v = u + εt + ε` takes a value ≤ 0 on `[0,
T'] × G`. Let `t_1` be the first time at which the minimum over `G` is 0, attained at `x_1`; `t_1 >
0` because `v(0, ·) ≥ ε`. Then `∂_t v ≤ 0` at `(t_1, x_1)`, and `X̃_i²v ≥ 0` for each `i`, since `s
↦ v(t_1, x_1 exp(sX_i))` has a minimum at `s = 0`. So `0 ≥ ∂_t v ≥ Δv + ε ≥ ε`, a contradiction.

If `f ≥ 0` is smooth, its Fourier series converges uniformly (§2.5), so `p_t ∗ f` is continuous up
to `t = 0` with value `f`, and `p_t ∗ f ≥ 0` by the maximum principle. If `p_t(x_0) < 0` (`p_t` is
real), choose a smooth `f ≥ 0`, not zero, supported where `p_t(x_0y⁻¹) < 0` near `y = 1`, to get
`(p_t ∗ f)(x_0) < 0`. Hence `p_t ≥ 0`, and `|p_t ∗ f| ≤ sup |f|`. The convergence `p_t ∗ f → f` for
smooth `f` extends to `C(G)` by density and this contraction bound. The difference of two solutions
with the same initial value and its negative satisfy the maximum principle in real and imaginary
part, which gives uniqueness.

*Needs:* §§2.5, 3.1, 3.2; Mathlib `IsLocalMin.deriv_eq_zero` and the second-derivative test,
Jensen's inequality.

**Checks.**
- On U(1), `f = cos θ` gives `u = e^{−t} cos θ`.
- `p_t` concentrates at 1: on U(1) and for `δ > 0`, `∫_{|θ|>δ} p_t → 0` as `t → 0`.
- The partial sum `1 + 2e^{−t}cos θ` on U(1) is negative at `θ = π` for `t < log 2`: positivity
  belongs to the full series.

### 3.4 Strict positivity

- **Theorem** (`groupHeatKernel_pos_iff`, `groupHeatKernel_eq_zero_of_notMem`): for every `t > 0`,
  `p_t(x) > 0` for `x ∈ G°` and `p_t(x) = 0` for `x ∉ G°`. In particular `p_t > 0` everywhere when
  `G` is connected.
- **Reduction to the identity component**: on `G°` one has `p_t^G = [G : G°] · p_t^{G°}`, with the
  same `B`. More generally, for an injective metric homomorphism `φ : G → G'`, whose image is an
  open subgroup, `p_t^{G'}(φ(x)) = [G' : φ(G)] · p_t^G(x)`
  (`groupHeatKernel_of_isMetricHom_of_injective`).
- **Long time**: `p_t(x) → [G : G°]` as `t → ∞` for `x ∈ G°`.

*Proof.* Let `f ≥ 0` be smooth with support in `G°`, and `u = p_t ∗ f`. The function `u · 1_{G°}` is
smooth and solves the heat equation with the same initial value, so `u = u · 1_{G°}` by uniqueness.
Letting `f` run through an approximate identity at 1 gives `p_t = 0` off `G°`. On `G°` the kernels
of both groups solve the same Cauchy problems, up to the factor `[G : G°]` between the restriction
of the Haar probability measure of `G` and that of `G°`. This proves the reduction, and the argument
for an open subgroup is the same. The long-time limit is `Σ_{c_σ=0} d_σχ_σ(x)`, by dominated
convergence and §2.1 the character of the regular representation of `G/G°`, which is `[G : G°]` on
`G°`.

Now let `x ∈ G°`, and suppose `p_s(x) = 0` for some `s > 0`. First, `p_t(1) = Σ d_σ²e^{−tc_σ} ≥ 1`
for all `t`. If `p_r(x) > 0` and `q > 0`, then `p_{r+q}(x) = ∫ p_q(xy⁻¹)p_r(y) dy > 0`, because the
integrand is nonnegative, continuous, and positive at `y = x`. So `p_s(x) = 0` implies `p_r(x) = 0`
for all `0 < r ≤ s`. The function `t ↦ p_t(x)` is real-analytic on `(0, ∞)` (§3.1), so it vanishes
identically, which contradicts the limit `[G : G°] ≥ 1`.

*Needs:* §§1.4, 2.1, 3.1, 3.2, 3.3; Mathlib `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

**Checks.**
- On O(2), `p_t` vanishes on reflections: there `det = −1`, the two-dimensional characters are 0,
  and the series is `1 − 1 = 0`.
- On a finite group `p_t = Σ d_σχ_σ = |G| · 1_{1}` for every `t`
  (`groupHeatKernel_of_finrank_eq_zero`).
- On U(1), `p_t(e^{iπ}) = 1 + 2Σ_{k≥1}(−1)^k e^{−tk²}` is positive for all `t > 0`, although it is
  of size `t^{−1/2}e^{−π²/(4t)}` as `t → 0`.

### 3.5 Convergence to equilibrium

For connected `G` prove `sup |p_t − 1| ≤ K e^{−λ₁t}` for `t ≥ 1`, with `λ₁` the spectral gap of §2.4
(`exists_norm_groupHeatKernel_sub_one_le`), and `‖e^{tΔ}f − ∫f‖ ≤ e^{−λ₁t}‖f − ∫f‖` in `L²(G)` for
every `t ≥ 0`. The rate is optimal: for `n > 0`, `p_t(1) − 1 ≥ e^{−λ₁t}`.

*Proof.* `|p_t − 1| ≤ Σ_{c_σ>0} d_σ²e^{−tc_σ} ≤ e^{−(t−1)λ₁} Σ_σ d_σ²e^{−c_σ}`. The `L²` bound is
Parseval's identity.

*Needs:* §§2.4, 3.1, 3.2.

**Checks.**
- On SU(2) with `B = −2 tr`, `p_t(1) − 1 = 4e^{−3t/4} + 9e^{−2t} + …`.
- On O(2) the limit is `2 · 1_{SO(2)}`, not 1.

### Examples

U(1) and O(2) above. For SU(2), `p_t = Σ_j (2j+1)e^{−tj(j+1)}χ_j` over `j ∈ ½ℕ`, and for SO(3) the
same sum over integers `j`.

### Dependencies

§3.1 uses §2.3. §3.2 uses §3.1. §3.3 uses §3.2 and §2.5. §3.4 uses §§3.1–3.3. §3.5 uses §3.2.

## Layer 4: Products, quotients and homogeneous spaces

### 4.1 Products

For the product form on `G × G'`, `p_t(x, y) = p_t(x)p_t(y)` with the kernels of the factors
(`groupHeatKernel_prod`), and for the power form on `G^E`, `p_t(x) = Π_{e∈E} p_t(x_e)`
(`groupHeatKernel_pi`).

*Proof.* The product of the kernels, convolved with a continuous function, solves the heat equation
by §1.4 and has the right initial value; apply uniqueness. The same follows from the classification
of the irreducible representations of a product as external tensor products.

*Needs:* §§1.4, 2.1, 3.3; Tau Ceti `FDRep.exists_isContinuous_iso_externalTensor`,
`TauCeti.haarProb`.

**Checks.**
- For the torus `U(1)²`, `p_t(1, 1) = (Σ_k e^{−tk²})²`.
- For `E = ∅` the empty product is 1, the heat kernel of the trivial group.

### 4.2 Quotients by closed normal subgroups and coverings

Let `φ : G → G'` be a metric quotient with kernel `N`. Prove

    p_t^{G'}(φ(x)) = ∫_N p_t^G(xν) dν

with the Haar probability measure of `N` (`groupHeatKernel_of_isMetricHom`). For finite `N` this is
`|N|⁻¹ Σ_{ν∈N} p_t^G(xν)` (`groupHeatKernel_of_isMetricHom_of_finite`). In terms of the densities
`q_t = p_t/vol` for the Riemannian measures, finite `N` gives `q_t^{G'}(φ(x)) = Σ_{ν∈N} q_t^G(xν)`,
because `vol(G) = |N| vol(G')`.

*Proof.* For `f` on `G'` the function `(p_t^{G'} ∗ f) ∘ φ` solves the heat equation on `G` with
initial value `f ∘ φ`, so it is `p_t^G ∗ (f ∘ φ)`. Integrate over the fibres of `φ`, whose Haar
measures push forward to that of `G'`.

*Needs:* §§1.4, 3.3; Tau Ceti `TauCeti.haarProb`; Mathlib uniqueness of Haar measure.

**Checks.**
- For SU(2) → SO(3), `½(p_t(x) + p_t(−x))` keeps the integer spins, since `χ_j(−x) =
  (−1)^{2j}χ_j(x)`.
- For the projection `U(1)² → U(1)` onto the first factor, the integral over the second factor of
  `p_t(x)p_t(y)` is `p_t(x)`.

### 4.3 Homogeneous spaces with the normal metric

Let `K ⊂ G` be a closed subgroup. The normal homogeneous metric on `G/K` makes the projection
`π : G → G/K` a Riemannian submersion for the metric of `B`. Prove:

- **Laplacian** (`laplacian_comp_quotientMk`): `Δ_G(f ∘ π) = (Δ_{G/K}f) ∘ π` for the
  Laplace–Beltrami operator of the normal metric (Liao, Proposition 2.7, p. 50, for the
  corresponding diffusions).
- **Heat kernel**: `h_t(xK, yK) = ∫_K p_t(x k y⁻¹) dk` is well defined, smooth, symmetric and
  positive when `G` is connected. For `f ∈ C(G/K)` the function `∫ h_t(·, y)f(y) dy`, with the
  `G`-invariant probability measure on `G/K`, is the unique solution of the heat equation on `G/K`
  with initial value `f`.
- **Spectrum**: the operator `−Δ_{G/K}` on `L²(G/K)` is the restriction of `−Δ` to right
  `K`-invariant functions, with the eigenvalues and multiplicities of §2.6.

*Proof.* Choose an orthonormal basis of 𝔤 adapted to 𝔨 and its complement 𝔪. For `X ∈ 𝔨`,
`X̃(f ∘ π) = 0`. For `X ∈ 𝔪` the curve `s ↦ g exp(sX)` is a horizontal geodesic, so its projection
`γ` is a geodesic and `X̃²(f ∘ π)(g) = (f ∘ γ)''(0) = Hess f(γ'(0), γ'(0))`. As `X` runs through an
orthonormal basis of 𝔪, `γ'(0)` runs through one of `T_{gK}(G/K)`, and the sum is the trace of the
Hessian. The formula for `h_t` is `p_t ∗ (f ∘ π)` integrated along the fibres of `π`.

*Needs:* §§1.2, 1.3, 2.6, 3.3, 3.4; Tau Ceti `Subgroup.normalHomogeneousMetric`,
`Subgroup.isRiemannianSubmersion_quotientMk_normalHomogeneousMetric`,
`TauCeti.Manifold.isGeodesicCurve_mulInvariantIntegralCurve`,
`TauCeti.IsRiemannianSubmersion.isGeodesicCurve_iff_comp`,
`TauCeti.Manifold.laplaceBeltrami_eq_sum_hessian`.

**Checks.**
- For `K = {1}` the statement is §1.3, and for `K = G` it is `∫ p_t = 1`.
- For `S² = SO(3)/SO(2)` with `B = −2 tr` on su(2), the metric is the unit sphere, and
  `h_t(x, y) = Σ_l (2l+1)e^{−tl(l+1)}P_l(cos d(x, y))` with the Legendre polynomials `P_l`.

### Examples

SO(3) = SU(2)/{±1}, U(N) = (U(1) × SU(N))/μ_N, and `S² = SO(3)/SO(2)`.

### Dependencies

§§4.1, 4.2 and 4.3 are independent of each other; each uses the uniqueness theorem of §3.3.

## Layer 5: Positivity improving semigroups and ground states

### 5.1 Positivity improving operators

Let `μ` be a measure. A bounded operator `A` on complex `L²(μ)` is *positivity improving* if `Af >
0` almost everywhere for every `f ≥ 0` with `f ≠ 0` (`IsPositivityImproving`; Keller–Lenz–Vogt–
Wojciechowski, §2, p. 4). Prove:

- **Simplicity** (`IsPositivityImproving.exists_eigenspace_eq_span`): if `A` is positivity
  improving, self-adjoint and nonnegative, and `‖A‖` is an eigenvalue, then its eigenspace is
  spanned by one function that is positive almost everywhere. The hypothesis on `‖A‖` holds when `A`
  is also compact and `L²(μ) ≠ 0`.
- **The heat operators** (`isPositivityImproving_heatOperator`): `e^{tΔ}` is positivity improving on
  `L²(G)` for every `t > 0` when `G` is connected.

*Proof.* `A` maps real functions to real functions, so an eigenfunction for `‖A‖` has eigenfunctions
as real and imaginary parts. Let `f ≠ 0` be a real one. From `|Af| ≤ A|f|`, `‖A‖‖f‖² = ⟨Af, f⟩ ≤
⟨A|f|, |f|⟩ ≤ ‖A‖‖f‖²`, so equality holds and, since `A ≥ 0`, `|f|` is an eigenfunction for `‖A‖`;
here `‖A‖ > 0`, because `A` is positivity improving and `f ≠ 0`. The functions `f_± = |f| ± f ≥ 0`
are eigenfunctions or 0, and each nonzero one is `‖A‖⁻¹Af_±`, positive almost everywhere. Both
cannot be nonzero, because `f_+f_− = 0`. So every real eigenfunction has a constant strict sign, and
two orthogonal ones cannot exist. The heat operator has a kernel that is continuous and positive by
§3.4.

*Needs:* §§3.2, 3.4; Mathlib `ContinuousLinearMap.IsPositive`, eigenvalues of compact self-adjoint
operators.

**Checks.**
- On O(2) `e^{tΔ}` is not positivity improving, and the eigenvalue 1 of `e^{tΔ}` has multiplicity 2.
- On two points with counting measure, the matrix with rows `(2, 1)` and `(1, 2)` is positivity
  improving with top eigenvector `(1, 1)`; the identity matrix is not positivity improving and its
  top eigenvalue is not simple.

### 5.2 The operator `−aΔ + V` and its ground state

Let `a > 0`, let `V : G → ℝ` be measurable and essentially bounded, and let `H = −aΔ + V` on the
domain of `−Δ` (`schrodinger`, with the multiplication operator `IsMultiplicationBy`). Prove:

- **Self-adjointness** (`isSelfAdjoint_schrodinger`): `H` is self-adjoint and bounded below, has
  compact resolvent, and the smooth functions are a core.
- **Ground state** (`exists_groundState`): for connected `G`, `e^{−tH}` is positivity improving for
  every `t > 0`; the lowest point `E₀` of the spectrum is a simple eigenvalue, with an eigenfunction
  that is positive almost everywhere.
- **Regularity**: if `V` is smooth, every eigenfunction of `H` is smooth
  (`mem_smoothL2_of_schrodinger_eq`). For connected `G` the ground state is then positive at every
  point (`exists_smooth_groundState`), and it is, up to a factor, the only eigenfunction of `H` that
  is nonnegative.
- **Symmetries**: let `S ⊂ G × G` be a closed subgroup and `V` be `S`-invariant for the action of
  §2.6. Then `H` commutes with `S`, and for connected `G` the ground state is `S`-invariant. The
  same holds for a group of isometric automorphisms of `(G, B)` that preserve `V`.

*Proof.* `V` is a bounded self-adjoint operator, so `H` is self-adjoint on the domain of `−Δ` with
the same cores. The resolvent of `H` at a point far below the spectrum is that of `−aΔ` times a
bounded operator, hence compact. Let `M ≥ V` be a constant and `W = M − V ≥ 0`. The iteration
`S_0(t) = e^{taΔ}`, `S_{k+1}(t) = e^{taΔ} + ∫_0^t e^{(t−s)aΔ}WS_k(s) ds` converges in operator norm
to `U(t) = e^{−t(H−M)} = e^{tM}e^{−tH}`. To see this, let `u` be in the domain of `Δ`. The
derivative of `s ↦ e^{(t−s)aΔ}U(s)u` is `e^{(t−s)aΔ}WU(s)u`, because `−(H − M) = aΔ + W`.
Integration gives `U(t) = e^{taΔ} + ∫_0^t e^{(t−s)aΔ}WU(s) ds` on the domain and, by density,
everywhere (the integrals are strong integrals). By induction, on `[0, t_0]`, `‖S_k(t) − U(t)‖ ≤
sup_{s ≤ t_0}‖S_0(s) − U(s)‖ · (t‖W‖)^k/k!`, which tends to 0. Every step preserves positivity and
`S_k(t) ≥ e^{taΔ}`. Hence

    e^{−tH}f ≥ e^{−tM}e^{taΔ}f   for f ≥ 0,

and `e^{−tH}` is positivity improving by §5.1. It is compact, self-adjoint and nonnegative with norm
`e^{−tE₀}`, an eigenvalue, so §5.1 applies.

Let `V` be smooth and `Hψ = Eψ`. If `ψ ∈ H^k(G)`, then `aΔψ = (V − E)ψ ∈ H^k(G)` by §2.5, so
`ψ ∈ H^{k+2}(G)`. Therefore `ψ ∈ H^k(G)` for all `k`, and `ψ` is smooth. For the ground state,
`ψ = e^{tE₀}e^{−tH}ψ ≥ e^{t(E₀−M)} p_{ta} ∗ ψ > 0` at every point. A nonnegative eigenfunction for
another eigenvalue would be orthogonal to `ψ`. An element of `S` maps `ψ` to a positive normalized
eigenfunction for `E₀`, which is `ψ`.

*Needs:* §§1.2, 1.4, 2.4, 2.5, 2.6, 3.2, 3.4, 5.1; Tau Ceti `IsSelfAdjoint.hasCore_perturb_bounded`,
`LinearPMap.HasCompactResolvent`,
`TauCeti.Semigroups.StronglyContinuousSemigroup.exists_generator_eq_vadd`.

**Checks.**
- For `V = 0`: `E₀ = 0` and `ψ = 1`.
- On O(2) with `V = 0` the lowest eigenvalue has multiplicity 2. With `V = v·1_{SO(2)}`, `v ≠ 0`
  constant, it is simple and the eigenfunction vanishes on one component. Connectedness is needed
  for a positive ground state.
- On U(1) with `V = 2q cos 2θ`, `a = 1`, `Hψ = Eψ` is Mathieu's equation, and the ground state is
  the positive Mathieu function of period `π`.

### 5.3 Finite powers and gauge invariance

Let `(P, E)` be a finite directed graph with source and target maps `s, t : E → P`, `G` compact and
connected, `a > 0`, and `V : G^E → ℝ` smooth. Let `Δ_e` be the Laplacian in the variable `e`, and

    H = −(a/2) Σ_{e∈E} Δ_e + V   on L²(G^E).

Prove:

- `H` is essentially self-adjoint on the smooth functions, its closure has compact resolvent, and
  its lowest eigenvalue is simple with a smooth eigenfunction that is positive everywhere.
- The gauge action of `G^P` is `(h · U)_e = h_{t(e)}U_e h_{s(e)}⁻¹`. If `V` is gauge invariant, then
  `H` commutes with this action, the ground state is gauge invariant, and it is the ground state of
  the restriction of `H` to the gauge-invariant functions.

*Proof.* `Σ_e Δ_e` is the Laplacian of `G^E` for the power form (§1.4), and `G^E` is compact and
connected, so §5.2 applies with `a/2`. The gauge action is the action of §2.6 on `G^E` for the image
of `G^P` in `G^E × G^E` under `h ↦ ((h_{t(e)})_e, (h_{s(e)})_e)`, a closed subgroup because `G^P` is
compact.

*Needs:* §§1.4, 2.6, 5.2.

**Checks.**
- For one vertex and one edge, `G^E = G`, the gauge action is conjugation, and for `V = 0` the
  restriction to invariant functions has the eigenvalues `(a/2)c_σ`, one for each class `σ`.
- For two vertices and one edge between them, the action of `G × G` on `G` is transitive, a
  gauge-invariant `V` is constant, and the gauge-invariant functions are the constants.
- For `E = ∅`, `L²(G^E)` is one-dimensional and `H = V`.
- For `G = U(N)` or `SU(N)`, real `b` and closed edge paths `γ_1, …, γ_q`, the function
  `V = Σ_i b(1 − Re tr(U_{γ_i})/N)` is smooth and gauge invariant.

### Examples

The Kogut–Susskind Hamiltonian of a lattice gauge theory is §5.3 with one path `γ_i` for each
plaquette.

### Dependencies

§5.1 uses §3.4; §5.2 uses §§5.1, 2.4, 2.5 and 3.4; §5.3 uses §5.2.

## Layer 6: The maximal torus and the Gaussian formula

In this layer `G` is compact and connected, except where §§6.5 and 6.6 say otherwise. `T` is a
maximal torus with a positive system (`PositiveRoots`, over the Lie algebra `torusLie`), `W` is the
Weyl group, `Γ = {γ ∈ 𝔱 : exp γ = 1}` is the unit lattice (`unitLattice`), `Λ ⊂ 𝔱*` is the lattice
of the functionals `ℓ_χ` of the characters `χ` of `T`, that is, of the functionals with values in
2πℤ on `Γ`, `‖X‖²` on 𝔱 is `torusNormSq`, and

    s(X) = Π_{α>0} 2 sin(α(X)/2)

(`sineProduct`). The Weyl denominator is `δ(X) = i^m s(X) = Π_{α>0}(e^{iα(X)/2} − e^{−iα(X)/2})`.

### 6.1 Tori

For a torus `T` of dimension `r` with inner product `B`, prove

    p_t(exp X) = Σ_{ℓ∈Λ} e^{−t‖ℓ‖²}e^{iℓ(X)} = (4πt)^{−r/2} vol(T) Σ_{γ∈Γ} e^{−‖X+γ‖²/(4t)},

where `vol(T)` is the covolume of `Γ` in 𝔱.

*Proof.* The first equality is §§2.1 and 3.1; the second is Poisson's summation formula for the
Gaussian on 𝔱. The functionals `ℓ/2π` are the lattice dual to `Γ`.

*Needs:* §§2.1, 3.1; Tau Ceti `TauCeti.heatKernel`, `SchwartzMap.tsum_eq_tsum_dual_fourier`,
`TauCeti.Lie.periodLatticeOfSubgroup`; Mathlib `fourier_gaussian_innerProductSpace`;
RepresentationTheory/CompactGroupsPartII §6.2.

**Checks.**
- On U(1), `Σ_k e^{−tk²} = (π/t)^{1/2} Σ_k e^{−π²k²/t}`, the transformation of the theta function;
  both sides are 1.7726… at `t = 1`.

### 6.2 The Weyl character formula on the maximal torus

For the irreducible `σ` with highest weight `λ` prove (`IsHighestWeight.character_lieExp_mul`)

    χ_σ(exp X) δ(X) = Σ_{w∈W} det(w) e^{i(λ+ρ)(wX)}   for all X ∈ 𝔱,

and the dimension formula `d_σ = Π_{α>0} ⟨λ+ρ, α⟩/⟨ρ, α⟩` (`IsHighestWeight.dim_eq`). (Knapp,
Theorem 5.113, p. 338, for the character formula of compact connected groups). The case `λ = 0` is
the denominator formula `δ(X) = Σ_w det(w)e^{iρ(wX)}`.

*Proof.* Tau Ceti proves the character formula for the complex semisimple Lie algebra 𝔤' of
CompactGroupsPartII §6.5, as an identity of formal characters. Evaluate it at `X ∈ 𝔱 ∩ [𝔤, 𝔤]` by
the ring homomorphism `e^μ ↦ e^{μ(X)}`; the formal character becomes `tr σ(exp X)`, because the
weights of the derived module are the differentials of the weights of `T`. For general `X ∈ 𝔱` write
`X = Z + X'` with `Z` central in 𝔤. Both sides are multiplied by the scalar `e^{iλ(Z)}`: `σ(exp Z)`
is this scalar, roots and `ρ` vanish on `Z`, and `W` fixes `Z`. The sum over the Weyl group of the
root system of 𝔤' is the sum over `W = N(T)/T` with `det(w)` on 𝔱, by the identification of the two
groups. The dimension formula is Tau Ceti's formula for 𝔤'.

*Needs:* §2.2; Tau Ceti `TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator`,
`TauCeti.finrank_eq_prod_coweightPairing_div`, `Subgroup.weylAdjointRepresentation`;
RepresentationTheory/CompactGroupsPartII §§6.5, 6.6, 6.7; RepresentationTheory/LieGroups §§6.5, 6.7.

**Checks.**
- On SU(2) with `X` such that `α(X) = θ`: `χ_j · 2i sin(θ/2) = e^{i(j+½)θ} − e^{−i(j+½)θ}`.
- On U(1), `δ = 1` and `W` is trivial: the formula is `χ(exp X) = e^{iλ(X)}`.
- On U(2) with `λ = (1, 0)` and `X = i diag(x_1, x_2)`: `(e^{ix_1} + e^{ix_2})(e^{i(x_1−x_2)/2} −
  e^{−i(x_1−x_2)/2}) = e^{i(3x_1−x_2)/2} − e^{i(3x_2−x_1)/2}`.

### 6.3 The radial part of the Laplacian

For a smooth class function `f` on `G` and an orthonormal basis `h_1, …, h_r` of 𝔱 with coordinate
derivatives `∂_j`, prove (`sineProduct_mul_laplacian_lieExp`)

    s · ((Δf) ∘ exp) = (Σ_j ∂_j² + ‖ρ‖²)(s · (f ∘ exp))   on 𝔱.

(Urakawa, p. 290, after Berezin, for simply connected `G` on the regular set.) Prove also that
`ϖ(X) = Π_{α>0} α(X)` is harmonic on 𝔱: `Σ_j ∂_j²ϖ = 0` (Urakawa, Lemma 2, p. 290).

*Proof.* For `f = χ_σ` the right side is `(−‖λ+ρ‖² + ‖ρ‖²) s χ_σ ∘ exp` by §6.2, because each
`e^{i(λ+ρ)(wX)}` is an eigenfunction for `−‖λ+ρ‖²`; the left side is `−c_σ s χ_σ ∘ exp`. They agree
by §2.2. A smooth class function is the sum of its character series, which converges with all
derivatives (§§2.5 and 2.6). For `f = 1` the identity reads `(Σ_j ∂_j² + ‖ρ‖²)s = 0`. The Taylor
expansion of `s` at 0 starts with `ϖ`, of degree `m`, and has no term of degree less than `m`, so
the part of degree `m − 2` is `Σ_j ∂_j²ϖ = 0`.

*Needs:* §§2.2, 2.5, 2.6, 6.2.

**Checks.**
- On SU(2) with `B = −2 tr` and `f(exp X) = F(θ)`, `θ = α(X)`: `θ` is a unit-speed coordinate,
  `‖ρ‖² = ¼`, and `Δf = F'' + cot(θ/2)F'`. For `F = 2cos(θ/2)`, the character of spin ½:
  `−½cos(θ/2) − cot(θ/2) sin(θ/2) = −(3/2)cos(θ/2) = −¾F`.
- Without the shift `‖ρ‖²` the function `f = 1` would have `Δf = −‖ρ‖² ≠ 0` for nonabelian `G`.

### 6.4 The heat kernel as a sum of Gaussians

**Theorem** (`groupHeatKernel_lieExp_mul_sineProduct`). For `t > 0` and `X ∈ 𝔱`,

    p_t(exp X) Π_{α>0} 2 sin(α(X)/2)
      = e^{t‖ρ‖²} (4πt)^{−n/2} vol(G) Σ_{γ∈Γ} ε(γ) Π_{α>0} α(X+γ) e^{−‖X+γ‖²/(4t)},

with the signs `ε(γ) = e^{iρ(γ)} ∈ {1, −1}`. If `G` is simply connected, all signs are 1; for the
metric of the Killing form this is Urakawa's Theorem 2, p. 288. For general lattices `Γ` and `½Δ` it
is formula (4.34), with the sign (4.35), of Choi–Takhtajan, p. 21, for regular `X`; they attribute
it to Eskin.

In this subsection prove the formula with `vol(G)` replaced by the constant

    v = (2π)^m covol(Γ) / Π_{α>0}⟨ρ, α⟩;

§6.5 proves `v = vol(G)`.

*Proof.* The sum over `σ` runs over the dominant `λ ∈ Λ`. By §§2.2 and 6.2,

    p_t(exp X)δ(X) = (e^{t‖ρ‖²}/ϖ(ρ)) Σ_λ Σ_{w} ϖ(λ+ρ) det(w) e^{−t‖λ+ρ‖²}e^{i(λ+ρ)(wX)}
                   = (e^{t‖ρ‖²}/ϖ(ρ)) Σ_{μ ∈ Λ+ρ} ϖ(μ)e^{−t‖μ‖²}e^{iμ(X)}.

Here `ϖ(μ) = Π_{α>0}⟨μ, α⟩`, which changes by `det(w)` under `w`. The second equality holds because
the `μ ∈ Λ + ρ` on a wall have `ϖ(μ) = 0`, and each other `μ` is `w⁻¹(λ+ρ)` for exactly one `w` and
one dominant `λ`: a dominant regular `μ ∈ Λ + ρ` has integer values `μ(α^∨) ≥ 1` on the simple
coroots, where `ρ` has the value 1, so `μ − ρ` is dominant.

The sum over `μ` is computed by Poisson's formula. Let `P` be a harmonic polynomial on 𝔱. By the
mean value property on spheres, `∫_𝔱 P(X+Y)e^{−‖X‖²/(4t)}dX = (4πt)^{r/2}P(Y)` for real `Y`, and for
complex `Y` because both sides are polynomials. Completing the square, for `ϖ` of degree `m`,

    ∫_𝔱 ϖ(X)e^{−‖X‖²/(4t)}e^{−iμ(X)}dX = (4πt)^{r/2}(−2it)^m ϖ(μ)e^{−t‖μ‖²}.

The function `e^{iρ(X)} Σ_γ ε(γ)ϖ(X+γ)e^{−‖X+γ‖²/(4t)}` is the `Γ`-periodization of
`e^{iρ(X)}ϖ(X)e^{−‖X‖²/(4t)}`, so its Fourier coefficient at `ν ∈ Λ` is the last integral at `μ = ν
− ρ`, divided by `covol(Γ)`. Since `2ρ ∈ Λ`, `Λ − ρ = Λ + ρ` and `ε(γ)² = 1`. Comparing the two
expressions, with `δ = i^m s`, `(−2it)^m i^m = (2t)^m` and `n = r + 2m`, gives the formula with the
constant `v`.

*Needs:* §§2.2, 3.1, 6.2, 6.3; Tau Ceti `TauCeti.heatKernel`,
`SchwartzMap.tsum_eq_tsum_dual_fourier`; Mathlib `fourier_gaussian_innerProductSpace`;
RepresentationTheory/CompactGroupsPartII §§6.2, 6.5, 6.6.

**Checks.**
- For a torus the products are empty, `ρ = 0`, and the formula is §6.1.
- SU(2), `B = −2 tr`, `θ = α(X)`: `Γ` is `θ ∈ 4πℤ`, all signs are 1, and
  `p_t · 2 sin(θ/2) = e^{t/4}(4πt)^{−3/2} · 16π² Σ_k (θ + 4πk)e^{−(θ+4πk)²/(4t)}`.
- SO(3) with the same `B`: `Γ` is `θ ∈ 2πℤ`, `ε(2πk) = (−1)^k`, and `vol = 8π²`. Without the signs
  the right side would not be antiperiodic under `θ ↦ θ + 2π`, as `sin(θ/2)` is, while `p_t` is
  periodic.

### 6.5 The volume and the short-time behaviour

- **Volume** (`volume_mul_prod_rho`): `vol(G) · Π_{α>0}⟨ρ, α⟩ = (2π)^m covol(Γ)`. With
  `vol(T) = covol(Γ)` this is `vol(G/T) = (2π)^m Π⟨ρ, α⟩⁻¹` (Duistermaat–Kolk, (3.14.13), p. 192).
- **On the diagonal** (`exists_norm_groupHeatKernel_one_sub_le`): there are `K, κ > 0` with

      |p_t(1) − e^{t‖ρ‖²}(4πt)^{−n/2} vol(G)| ≤ K e^{−κ/t}   for 0 < t ≤ 1.

  So `p_t(1) ~ (4πt)^{−n/2} vol(G)` as `t → 0`, and the asymptotic expansion in powers of `t` is
  that of `e^{t‖ρ‖²}` (Urakawa, Theorem 3, p. 290, for simply connected `G` and the metric of the Killing
  form).
- **Disconnected groups**: for compact `G`, connected or not, `p_t(1) ~ (4πt)^{−n/2} vol(G)`.

*Proof.* Let `R(X)` be the part of the sum of §6.4 with `γ ≠ 0`. The full sum and the term `γ = 0`
change by `det(w)` under `w ∈ W`, since `wρ − ρ` lies in the root lattice and `ε(wγ) = ε(γ)`; so
does `R`. Every root reflection is the action of an element of `W`. A smooth function on a ball that
changes sign under every reflection vanishes on the hyperplanes `α = 0`, and is `ϖ` times a smooth
function bounded by a constant times the `C^m` norm. For `‖X‖ ≤ r_0`, with `r_0` less than a quarter
of the length of the shortest `γ ≠ 0`, so small that `|α(X)| < π` for all roots and that `exp` is a
diffeomorphism from the ball of radius `r_0` in 𝔤 onto its image, this gives `|R(X)| ≤
K_1|ϖ(X)|e^{−κ/t}`. Divide §6.4 by `s(X) = ϖ(X)Π_α sin(α(X)/2)/(α(X)/2)`: for `‖X‖ ≤ r_0`

    p_t(exp X) = e^{t‖ρ‖²}(4πt)^{−n/2} v (j(X)e^{−‖X‖²/(4t)} + O(e^{−κ/t})),
    j(X) = Π_α (α(X)/2)/sin(α(X)/2).

At `X = 0` this is the statement on the diagonal with `v` in place of `vol(G)`, after decreasing
`κ`. Every element of 𝔤 is conjugate to an element of 𝔱, and `p_t` is a class function, so the
formula holds for all `X ∈ 𝔤` with `‖X‖ ≤ r_0`, with `j` extended to an `Ad`-invariant continuous
function with `j(0) = 1`. Integrate over the image of this ball: in exponential coordinates the Haar
probability measure is `vol(G)⁻¹J(X)dX` with `J` continuous and `J(0) = 1`, so the integral tends to
`v/vol(G)` as `t → 0`. It also tends to 1, by `∫ p_t = 1` and the approximate identity. Hence `v =
vol(G)`. The disconnected case follows from `p_t^G(1) = [G : G°]p_t^{G°}(1)` and `vol(G) = [G :
G°]vol(G°)`.

*Needs:* §§1.3, 1.4, 3.3, 3.4, 6.4; Tau Ceti `TauCeti.Manifold.riemannianExp_one_eq_lieExp`,
`TauCeti.Lie.IsMaximalTorus.exists_Ad_mem_lieSubalgebraOfSubgroup`,
`Subgroup.weylAdjointRepresentation`; RepresentationTheory/LieGroups §§6.6, 6.7.

**Checks.**
- SU(2), `B = −2 tr`: `m = 1`, `covol(Γ) = 4π`, `⟨ρ, α⟩ = ½`, so `vol = 2π · 4π · 2 = 16π²`. SO(3):
  `covol(Γ) = 2π` and `vol = 8π²`.
- SU(3), `B = −2 tr`: `covol(Γ) = 8√3π²`, the values `⟨ρ, α⟩` are `½, ½, 1`, and
  `vol = (2π)³ · 8√3π² · 4 = 256√3π⁵`.
- Finite `G`: `p_t(1) = |G| = vol(G)` and `n = 0`.
- For SU(2), `(4πt)^{−3/2}·16π² = 2√π t^{−3/2}`; the direct comparison of `Σ_{k≥1}k²e^{−t(k²−1)/4}`
  with `∫_0^∞ k²e^{−tk²/4}dk = 2√π t^{−3/2}` gives the same leading term.

### 6.6 Weyl's law

For every compact Lie group `G` of dimension `n`, connected or not, prove (`tendsto_sum_dim_sq`)

    Σ_{c_σ ≤ R} d_σ² ~ vol(G) ω_n R^{n/2} / (2π)^n   as R → ∞,

with `ω_n = π^{n/2}/Γ(n/2 + 1)` the volume of the unit ball in ℝⁿ. The left side is the number of
eigenvalues of `−Δ` up to `R`, with multiplicity.

*Proof.* The measure `Σ_σ d_σ² δ_{c_σ}` on `[0, ∞)` has the Laplace transform `p_t(1)`, which is
asymptotic to `(4π)^{−n/2}vol(G) t^{−n/2}` by §6.5. Karamata's Tauberian theorem with exponent `n/2`
gives `(4π)^{−n/2}vol(G)R^{n/2}/Γ(n/2 + 1)`, and `(4π)^{−n/2} = π^{n/2}/(2π)^n`.

*Needs:* §§2.3, 3.2, 6.5; InfinitelyDivisibleLawsAndTriangularArrays §6.4.

**Checks.**
- U(1): the number of integers with `k² ≤ R` is `~ 2√R`, and `2π · 2 · R^{1/2}/(2π) = 2√R`.
- SU(2), `B = −2 tr`: with `k = 2j + 1` the condition is `k² ≤ 4R + 1` and the sum of `k²` is
  `~ (2√R)³/3 = (8/3)R^{3/2}`; the right side is `16π² · (4π/3) · R^{3/2}/(8π³) = (8/3)R^{3/2}`.
- Finite `G`: both sides are `|G|`.

### Examples

§§6.1 and 6.4 for U(1), SU(2) and SO(3).

### Dependencies

§6.1 is independent of the later sections. §6.2 uses §2.2, §6.3 uses §6.2, §6.4 uses §§6.2 and 6.3,
§6.5 uses §6.4, and §6.6 uses §6.5.

## Worked examples

1. **Circle and tori** (§§1.1, 2.1, 6.1). On `(ℝ/2πℤ)^r` with the standard inner product, `c_k =
   |k|²`, `λ₁ = 1`, `vol = (2π)^r` and `p_t(x) = Π_j Σ_k e^{−tk²+ikx_j}`, a product of theta
   functions.
2. **SU(2)** (§§2.2, 2.4, 2.7, 6.4, 6.5) with `B(X, Y) = −2 tr(XY)`: `c_j = j(j+1)`, `λ₁ = 3/4`,
   `vol = 16π²`, and the Gaussian formula of the Checks of §6.4. In the Euler
   angles `Δ` is the operator of §2.7.
3. **SO(3)** (§§4.2, 6.4) with the same `B`: the integer spins, `λ₁ = 2`, `vol = 8π²`, and the signs
   `(−1)^k`. **S²** (§4.3): the unit sphere with eigenvalues `l(l+1)`.
4. **U(N) and SU(N)** (§§2.2, 2.4) with `B = −2 tr`. For U(N) and highest weight
   `λ_1 ≥ … ≥ λ_N` in ℤ, `c = ½(Σλ_i² + Σ_{i<j}(λ_i − λ_j))`; for the restriction to SU(N) subtract
   `(Σλ_i)²/(2N)`.

   | Representation | U(N) | SU(N) |
   | --- | --- | --- |
   | standard, `N ≥ 2` | `N/2` | `(N² − 1)/(2N)` |
   | adjoint on traceless matrices, `N ≥ 2` | `N` | `N` |
   | `det` | `N/2` | trivial, `0` |

   For SU(N), `N ≥ 2`, `λ₁ = (N² − 1)/(2N)`. U(N) is not semisimple: the central circle contributes
   the term `(Σλ_i)²/(2N)`, which the Killing form does not see.
5. **A finite group** (§3.4): `n = 0`, `Δ = 0`, `p_t = |G| · 1_{1}` for all `t`, and `e^{tΔ}` is the
   identity.
6. **A lattice gauge theory** (§5.3). On one plaquette with four edges and `G = SU(2)`, `H = −(a/2)
   Σ_{e} Δ_e + b(1 − ½ Re tr(U_1U_2U_3⁻¹U_4⁻¹))` on `L²(G⁴)`. The gauge-invariant functions are the
   class functions of the plaquette variable `U`, on which `Σ_e Δ_e` acts as `4Δ`. So the
   restriction of `H` is `−2aΔ + b(1 − ½ tr U)` on class functions of SU(2), with the spectrum `2a
   j(j+1)`, `j ∈ ½ℕ`, for `b = 0`.

## Downstream consumers

- **Lattice gauge theory**: the Kogut–Susskind Hamiltonian of §5.3, and the heat-kernel
  (Villain) action, whose plaquette weight is `p_t`.
- **Two-dimensional Yang–Mills theory**: the semigroup law, positivity and conjugation invariance of
  `p_t` are the consistency conditions for the partition functions of surfaces, and
  `Σ_σ d_σ^{2−2g}e^{−tc_σ}` are the partition functions of closed surfaces of genus `g ≥ 1`.
- **Stochastic analysis**: `p_{t/2}` is the transition density of Brownian motion on `G`, and the
  spectral gap gives its mixing rate.
- **Harmonic analysis on compact groups**: Littlewood–Paley theory and multipliers for `Δ` start
  from the semigroup of Layer 3.
- **Equivariant index theory**: §6.4 is the group case in which the heat kernel at the identity is
  explicit.

## Scope and ownership

This roadmap owns the Laplacian of an invariant inner product on a compact Lie group and its
comparison with the Casimir element and the Laplace–Beltrami operator (Layer 1), its spectral
decomposition (Layer 2), the heat kernel on the group with its positivity and long-time limit (Layer
3), the heat kernels of products, quotients and normal homogeneous spaces (Layer 4), positivity
improving operators and the ground states of `−aΔ + V` on compact groups (Layer 5), and the radial
part, the Gaussian formula, the short-time asymptotics, the volume formula and Weyl's law on compact
groups (Layer 6).

It does not restate:

- Haar measure, Schur orthogonality, the Peter–Weyl theorem, characters and convolution, owned by
  RepresentationTheory/CompactGroups and implemented in Tau Ceti; external tensor products, which
  §4.1 uses in Tau Ceti's form;
- the classification of irreducible representations by highest weights, owned by
  RepresentationTheory/CompactGroupsPartII Layer 6; root systems, maximal tori and Weyl groups of
  compact groups, owned by RepresentationTheory/LieGroups; the character and dimension formulas for
  complex semisimple Lie algebras, owned by RepresentationTheory/LieHighestWeight. §6.2 adds the
  character formula as an identity of functions on the torus of a compact connected group;
- the Haar normalization of the invariant Riemannian volume of a compact connected group and the
  Weyl integration formula, owned by RepresentationTheory/LieGroups §§6.8 and 6.9. §1.3 needs only
  the uniqueness of Haar measure; it treats disconnected groups and names the constant `vol(G)`,
  whose value §6.5 computes;
- polynomial bounds in the Casimir eigenvalue, owned by AutomorphicFormsOnReductiveGroups §2.14: for
  `n ≥ 1` the sum `Σ_σ d_σ²(1 + c_σ)^{−r}` converges exactly for `r > n/2`, and `d_σ ≤ C(1 +
  c_σ)^{m/2}`. That section uses the scalar `c_σ` and recalls its highest-weight formula for
  connected groups as an input to these bounds. The definition of the scalar, the comparison with
  the Laplace–Beltrami operator and the proof of the formula are §§1.3, 2.1 and 2.2 here. §2.3
  proves the weaker exponent `n`, which is sufficient here and needs no structure theory;
- Euler angles, matrix elements and the Laplacian of SU(2) and `S²` in coordinates, owned by
  SpecialFunctionsSU2MatrixElements §§1.1, 2.1–2.3, 4.1, 4.3 and 6.2;
- Schrödinger operators with smooth potential on a general closed connected Riemannian manifold,
  owned by RiemannianGeometry R5c: their self-adjoint realization, the simple first eigenvalue with
  a smooth positive eigenfunction, and the first positive eigenvalue with the Poincaré–Wirtinger
  inequality. By §1.3, for connected `G` the Poincaré inequality of §2.4 and the case of smooth `V`
  in §5.2 are instances of these. §2.4 adds the value `min {c_σ : c_σ > 0}` of the constant and the
  disconnected groups. §5.2 adds bounded measurable potentials, cores, the positivity improving
  semigroup, and symmetries. The proofs here use the Peter–Weyl theorem and the heat kernel and no
  elliptic theory;
- bounded and relatively bounded perturbations of self-adjoint operators and their spectra, owned by
  OperatorTheory/UnboundedOperators and SchrodingerOperatorsAndSpectralTypes; one-parameter
  semigroups, owned by OneParameterSemigroups; Markov semigroups, functional inequalities other than
  Poincaré's inequality and `Γ`-calculus, owned by MarkovDiffusionOperators; the heat equation on ℝ,
  owned by HeatEquationOnTheLineAndWidder; the Gaussian kernel on a Euclidean space, Tau Ceti's
  `TauCeti.heatKernel`, whose name is the reason for `groupHeatKernel` here.

**The heat kernel of a general closed Riemannian manifold is not constructed here.** On a compact
group the Peter–Weyl theorem replaces the parametrix, and Layers 3 and 4 give existence, uniqueness
and positivity only for groups and normal homogeneous spaces. For these, §1.3 and §4.3 show that the
operator is the Laplace–Beltrami operator, so `p_t/vol(G)` is the kernel that a general theory
gives, by the uniqueness theorem of §3.3.

Not part of this roadmap: subelliptic Laplacians and inner products that are only left-invariant;
noncompact groups; Gaussian upper and lower bounds in terms of the distance and off-diagonal
short-time asymptotics; logarithmic Sobolev inequalities; and the construction of Brownian motion.

## Exact supplier contracts

### From Mathlib

Lie groups and invariant vector fields (`LieGroup`, `GroupLieAlgebra`, `mulInvariantVectorField`,
`contMDiff_mulInvariantVectorField`), products of manifolds (`ModelWithCorners.prod`,
`ModelWithCorners.pi`), `killingForm`, `UniversalEnvelopingAlgebra`, unbounded operators
`LinearPMap` with `LinearPMap.HasCore`, compact self-adjoint operators, Haar measure, and the
Fourier transform of the Gaussian `fourier_gaussian_innerProductSpace`.

### From Tau Ceti

- Lie groups: `TauCeti.Lie.adjointContinuousLinearMap`,
  `leftInvariantDerivationEquivGroupLieAlgebra`, `TauCeti.envelopingAction`, `lieExp`,
  `TauCeti.Lie.exists_isSymm_bilinForm_Ad_invariant`, `Pi.lieGroup`.
- Casimir element of the Killing form: `TauCeti.casimirElement`, `TauCeti.casimirElement_eq_sum`.
- Riemannian geometry: `TauCeti.leftInvariantMetric`, `TauCeti.Manifold.laplaceBeltrami`,
  `TauCeti.Manifold.initialNegLaplacian`, `TauCeti.riemannianVolume`,
  `TauCeti.riemannianVolume_eq_count_of_subsingleton`, `Subgroup.normalHomogeneousMetric`.
- Compact groups: `TauCeti.haarProb`, `TauCeti.IrrepModel`, `TauCeti.IrrepClass`,
  `TauCeti.stdPeterWeylBasis`, `TauCeti.modelSubmodule`, `ContRepresentation.character`,
  `ContRepresentation.matrixCoeff`, `TauCeti.convolutionOperator`.
- Operators: `HilbertBasis.diagonalPMap`, `HilbertBasis.spectrum_diagonalPMap`,
  `HilbertBasis.hasCompactResolvent_diagonalPMap_iff`, `IsSelfAdjoint.hasCore_perturb_bounded`,
  `TauCeti.OperatorIdealFamily.traceClass`, `ContinuousLinearMap.trace`.
- Maximal tori: `TauCeti.Lie.IsMaximalTorus`, `TauCeti.IsRootPlaneDecomposition`,
  `Subgroup.weylAdjointRepresentation`, `TauCeti.Lie.periodLatticeOfSubgroup`, which is `(2π)⁻¹Γ`.
- Highest weights: `TauCeti.formalCharacter_mul_weylDenominator_eq_weylNumerator`,
  `TauCeti.finrank_eq_prod_coweightPairing_div`.
- Gaussians and Poisson summation: `TauCeti.heatKernel`, the Gaussian kernel on a Euclidean space,
  and `SchwartzMap.tsum_eq_tsum_dual_fourier`.

### From TauCetiRoadmap.RepresentationTheory.CompactGroupsPartII

§0.2 (the Hilbert–Schmidt norm of a convolution operator) for §3.2; §6.2 (characters of `T` and the
functionals `ℓ_χ`), §6.5 (the complex semisimple Lie algebra with its roots, and dominance), §6.6
(the bijection between irreducible representations and dominant characters) and §6.7 (restriction to
`T`) for §2.2 and Layer 6.

### From TauCetiRoadmap.RepresentationTheory.LieGroups

§2.2 (closed subgroups are Lie subgroups) for the identity component in §§1.1 and 1.4; §5A.1 (the
splitting of the Lie algebra and the negative definite Killing form on `[𝔤, 𝔤]`) for §1.1; §6.5
(real roots and coroots), §6.6 (representatives of the reflections) and §6.7 (the identification of
`N(T)/T` with the Weyl group of the root system) for §§6.2 and 6.5.

### From TauCetiRoadmap.SpecialFunctionsSU2MatrixElements

§4.3 (the operators `rightCasimir`, `leftCasimir` and `eulerLaplacian`) for §2.7.

### From TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays

§6.4 (`tendsto_laplaceTransform_div_iff`, with constant slowly varying function) for §6.6.

## References

- D. Applebaum, *Infinitely divisible central probability measures on compact Lie groups:
  regularity, semigroups and transition kernels*, Ann. Probab. 39 (2011), 2474–2496, cited by the
  pages of arXiv:1006.4711. Theorem 5.3, p. 17.
- J. Choi and L. A. Takhtajan, *Supersymmetry and trace formulas I. Compact Lie groups*,
  arXiv:2112.07942. Formulas (4.34) and (4.35), p. 21.
- J. J. Duistermaat and J. A. C. Kolk, *Lie Groups*, Universitext, Springer, 2000. §3.14,
  pp. 189–192.
- B. C. Hall, *Lie Groups, Lie Algebras, and Representations*, 2nd ed., Graduate Texts in
  Mathematics 222, Springer, 2015. §10.2, pp. 269–273.
- J. Huebschmann, G. Rudolph and M. Schmidt, *A gauge model for quantum mechanics on a stratified
  space*, Comm. Math. Phys. 286 (2009), 459–494. P. 473.
- M. Keller, D. Lenz, H. Vogt and R. Wojciechowski, *Note on basic features of large time behaviour
  of heat kernels*, J. reine angew. Math. 708 (2015), 73–95, cited by the pages of arXiv:1101.0373.
  §2, p. 4.
- A. W. Knapp, *Lie Groups Beyond an Introduction*, 2nd ed., Progress in Mathematics 140,
  Birkhäuser,
  2002. Theorem 5.113, p. 338.
- T. Lévy, *Two-dimensional quantum Yang–Mills theory and the Makeenko–Migdal equations*,
  arXiv:1912.06246. Formula (18), p. 20.
- M. Liao, *Lévy Processes in Lie Groups*, Cambridge Tracts in Mathematics 162, Cambridge University
  Press, 2004. Propositions 2.5–2.7, pp. 48–50.
- M. Sugiura, *Fourier series of smooth functions on compact Lie groups*, Osaka J. Math. 8 (1971),
  33–47. Lemma 1.1, pp. 35–37; Theorem 3, pp. 42–43.
- H. Urakawa, *The heat equation on compact Lie group*, Osaka J. Math. 12 (1975), 285–297. Theorems
  1–3 and Lemma 2, pp. 288–290.
