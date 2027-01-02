# Roadmap: Ricci-flat manifolds and special holonomy, a dictionary

**Summary.** This roadmap states the objects in which recent work on Ricci-flat manifolds with
special holonomy states its theorems: Calabi–Yau manifolds with conical and cylindrical ends,
G₂-structures and metrics with holonomy G₂, hypersymplectic four-manifolds, Kovalev's twisted
connected sums with their polarising lattices, and compact irreducible holomorphic symplectic
manifolds with their Beauville–Bogomolov–Fujiki form. That work includes Crowley, Goette and
Nordström's analytic ν̄-invariant, which shows that moduli spaces of G₂-metrics can be disconnected,
Conlon and Hein's classification of asymptotically conical Calabi–Yau manifolds, Li and Zhou's
theorem on Kähler compactifications of ℂⁿ, Liu's compactness theorem for hyperkähler and torsion-free
hypersymplectic four-manifolds with boundary, Debarre, Huybrechts, Macrì and Voisin's Riemann–Roch
polynomials and classification of hyper-Kähler fourfolds, Maulik, Shen, Yin and Zhang's proof of the
D-equivalence conjecture for K3^[n]-type, and Charles's birational boundedness theorem with its
application to the Tate conjecture for K3 surfaces. Each object is defined in the generality those
theorems use, with the short facts that make it meaningful and computed Checks that fix every
convention. The existence, gluing, deformation and classification theorems of the subject are cited
and are not targets. Manifolds are smooth, Hausdorff and second countable, and every complex
structure is orthogonal for the metric it is paired with.

Four statements show what the definitions say.

1. **Linear G₂.** On a seven-dimensional real vector space, a 3-form that some linear isomorphism
   carries to the standard form φ₀ determines a unique inner product g and orientation with
   `(ι_u φ) ∧ (ι_v φ) ∧ φ = 6 g(u, v) vol`, vol the unit volume form of g positive for that
   orientation; the stabiliser of φ₀ in GL(7, ℝ) is a compact subgroup G₂ of SO(7) of dimension
   14, and the GL(7, ℝ)-orbit of φ₀ is open.
2. **Hypersymplectic structures.** Let ω be a triple of closed 2-forms on an oriented four-manifold
   X which at every point spans a positive-definite subspace for the wedge pairing and is carried to
   an oriented hyperkähler triple by a matrix of positive determinant. Then
   `dt¹²³ − Σ dtᵃ ∧ ωₐ` is a closed G₂-structure on X × T³ with metric `g_ω + Σ Q_ab dtᵃ dtᵇ`, and it
   is coclosed exactly when `d(Σ_b (Q⁻¹)_ab ω_b) = 0` for each a; here `ω_a ∧ ω_b = 2 Q_ab μ` with
   det Q = 1, and g_ω is the metric with volume form μ for which every ω_a is self-dual.
3. **The matching condition.** For two asymptotically cylindrical Calabi–Yau threefolds whose ends
   are modelled on hyperkähler K3 surfaces Σ±, each multiplied by an external circle of the length of
   the other's internal circle, and a diffeomorphism r : Σ₊ → Σ₋, the map of the
   seven-dimensional ends that exchanges the two circles, reverses the cylinder coordinate and acts
   by r on the K3 factor pulls the product G₂-structure of one end back to that of the other exactly
   when `r*ω^I₋ = ω^J₊`, `r*ω^J₋ = ω^I₊` and `r*ω^K₋ = −ω^K₊`; the rotated condition with an angle ϑ
   describes the extra-twisted gluings, and every such r is an isometry.
4. **Riemann–Roch.** For a compact irreducible holomorphic symplectic manifold X of complex dimension
   2n and every holomorphic line bundle L, `χ(X, L) = Σ_i a_i q_X(c₁(L))ⁱ`, where q_X is the
   Beauville–Bogomolov–Fujiki form in its primitive integral normalisation and `(2i)! a_i` is the
   constant with `∫ α²ⁱ td_(2n−2i)(X) = (2i)! a_i q_X(α)ⁱ` for all `α ∈ H²(X; ℚ)`, `td_k` the
   degree-2k Todd class; the top coefficient is `c_X / (2n)!`, c_X the Fujiki constant.

**How it sits in Tau Ceti.** CalibratedGeometry supplies Kähler metrics and normalised holomorphic
volume forms, and HyperkahlerAndQuaternionKahlerGeometryDictionary the hyperkähler structures,
definite triples and hyperkähler rotations, which are cited and not defined again. K3Surfaces
supplies hyperkähler K3 surfaces and the K3 lattice; RiemannianGeometry warped products, the
Riemannian holonomy group and the holonomy principle; IndexTheory the Hirzebruch–Riemann–Roch
theorem on compact complex manifolds.

## How to read the build

The layers below build, in order: G₂-forms on a vector space and the compact group G₂ (Layer 1);
Calabi–Yau manifolds, Riemannian, Kähler and Calabi–Yau cones (Layer 2); asymptotically conical
metrics and the Candelas–de la Ossa metrics (Layer 3); asymptotically cylindrical metrics and
Calabi–Yau threefolds with a K3 cylinder (Layer 4); G₂-structures on manifolds, torsion-freeness and
homotopy (Layer 5); metrics with holonomy G₂ and their moduli (Layer 6); hypersymplectic and
torsion-free hypersymplectic four-manifolds (Layer 7); building blocks, polarising lattices,
hyperkähler rotations between K3 surfaces and twisted connected sums (Layer 8); compact irreducible
holomorphic symplectic manifolds, the Beauville–Bogomolov–Fujiki form and its ℓ-adic transport, the
Fujiki constant, the Riemann–Roch polynomial, the K3^[n] deformation type and Lagrangian fibrations
(Layer 9). Layer 9 uses none of Layers 1–8.

## Conventions

- **Manifolds and metrics.** Manifolds are Mathlib's `IsManifold` over a model with corners, smooth,
  Hausdorff, second countable and without boundary unless a boundary is named. A Riemannian metric
  is a smooth fibre metric on the tangent bundle (Mathlib `Bundle.RiemannianBundle`), its
  Levi-Civita connection is Mathlib's `CovariantDerivative.leviCivitaConnection`, the Ricci tensor is
  Tau Ceti's `CovariantDerivative.ricciTensor`, and completeness is completeness of the Riemannian
  distance (Mathlib `IsRiemannianManifold`). Curvature signs are those of RiemannianGeometry.
- **Forms.** Smooth forms are Tau Ceti's `TauCeti.SmoothForm`, with exterior derivative
  `TauCeti.mextDeriv` and closedness `TauCeti.SmoothForm.IsClosed`. Pointwise, k-forms on a vector
  space are Mathlib's continuous alternating maps, the wedge product is Tau Ceti's
  `ContinuousAlternatingMap.wedge`, normalised so that the wedge of two covectors is their two-term
  determinant, and the interior product is `ι_u φ = φ(u, ·, …)` (Mathlib
  `ContinuousAlternatingMap.curryLeft`). On ℝ⁷ with dual basis e¹, …, e⁷ we write `e^ijk` for
  `eⁱ ∧ eʲ ∧ eᵏ`; witness: `e¹² (e₁, e₂) = 1`. The pointwise Hodge star of an oriented inner
  product space acts on these forms as Tau Ceti's `Orientation.formHodgeStar`, which is the Hodge
  star of exterior powers, `Orientation.hodgeStar`, transported to continuous alternating forms; so
  `∗_φ φ` is computed on alternating forms, and on manifolds the Hodge star is
  `TauCeti.SmoothForm.hodgeStar`. In `Suggested.lean` the space ℝ⁷ is `Fin 7 → ℝ`, its dual basis
  is indexed by `0, …, 6`, and a 3-form is a continuous alternating map.
- **The standard 3-form.** `φ₀ = e¹²³ + e¹⁴⁵ + e¹⁶⁷ + e²⁴⁶ − e²⁵⁷ − e³⁴⁷ − e³⁵⁶` (CHNP15, eq. (2.2);
  Bry05, eq. (2.1)), and `ψ₀ = e⁴⁵⁶⁷ + e²³⁶⁷ + e²³⁴⁵ + e¹³⁵⁷ − e¹³⁴⁶ − e¹²⁵⁶ − e¹²⁴⁷` (Bry05, eq. (2.3);
  CHNP15, eq. (2.5)). For a 3-form φ the symmetric form `B_φ(u, v) = (1/6) ι_u φ ∧ ι_v φ ∧ φ` has values
  in 7-forms (CHNP15, eq. (2.3); FY17, Section 1). Witness: `ι_(e₁) φ₀ = e²³ + e⁴⁵ + e⁶⁷`, its square is
  `2(e²³⁴⁵ + e²³⁶⁷ + e⁴⁵⁶⁷)`, and the wedge with φ₀ is `6 e¹²³⁴⁵⁶⁷`, so `B_(φ₀)(e₁, e₁) = e¹²³⁴⁵⁶⁷`:
  the metric of φ₀ is Euclidean and its orientation is `e¹²³⁴⁵⁶⁷`. A convention with
  `−(1/6)` would give the opposite orientation.
- **Kähler forms.** For a complex structure J orthogonal for g, `ω(u, v) = g(Ju, v)`, Tau Ceti's
  `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm` and the convention of CalibratedGeometry. On
  ℂⁿ with `z_j = x_j + i y_j`, `ω₀ = (i/2) Σ dz_j ∧ dz̄_j = Σ dx_j ∧ dy_j`; witness at n = 1:
  `ω₀(∂_x, ∂_y) = g(∂_y, ∂_y) = 1`.
- **Holomorphic volume forms.** A holomorphic volume form Ω on a Kähler manifold of complex dimension
  n is *normalised* when `|Ω(u)| = 1` for every unitary frame u, CalibratedGeometry §5.3's predicate,
  equivalently `ωⁿ/n! = (−1)^(n(n−1)/2) (i/2)ⁿ Ω ∧ Ω̄`. CH13 and CH24 normalise by
  `ωⁿ = i^(n²) Ω ∧ Ω̄` (CH24, Definition 1.3); since `(−1)^(n(n−1)/2) iⁿ = i^(n²)`, the form
  `(n!/2ⁿ)^(1/2) Ω` is normalised in their sense exactly when Ω is normalised here. Witnesses: on ℂ,
  `dz` is normalised here (`(i/2) dz ∧ dz̄ = dx ∧ dy`) and `dz/√2` there; on a hyperkähler
  four-manifold, `ω_J + iω_K` is normalised here (`ω_I²/2 = (1/4)(ω_J + iω_K) ∧ (ω_J − iω_K)`, both
  equal to the volume form) and `(ω_J + iω_K)/√2` there; for n = 3 the normalisation reads
  `ω³/6 = (i/8) Ω ∧ Ω̄`. Every condition of Layers 2–4 that involves Ω is invariant under multiplying
  all holomorphic volume forms by one constant, so the two normalisations define the same objects.
- **Cones.** On a Kähler cone the Kähler form is `ω₀ = (i/2) ∂∂̄ r²`. With `d^c = (i/2)(∂̄ − ∂)` this is
  `(1/2) dd^c r²`, the form in which it is also written; with ComplexKahlerGeometry's `d^c = i(∂̄ − ∂)`
  it is `(1/4) dd^c r²`. Witness: on ℂ, `(i/2) ∂∂̄ |z|² = (i/2) dz ∧ dz̄ = dx ∧ dy`, while
  `i ∂∂̄ |z|² = 2 dx ∧ dy`.
- **Decay rates.** On a cone, a tensor is `O(r^a)` with g₀-derivatives when its j-th g₀-covariant
  derivatives are `O(r^(a−j))` for every j ≥ 0 (CH13, after Lemma 1.6). Sections 3.1 and 3.2 write
  rates as positive numbers λ with decay `r^(−λ−j)` (LZ26, Definition 2.5); Section 3.3 writes them as
  negative numbers λ₁ with decay `r^(λ₁−j)` (CH24, Definition 1.4). Rate λ there is rate −λ here. A
  bound `O(r^b)` on a domain `{r > R}` means at most a constant times `r^b` on the whole domain, not
  only as r → ∞; the two readings differ on manifolds with several ends (§3.1, first Check).
- **Hyperkähler triples.** The standard triple on ℍ = ℝ⁴ with coordinates x⁰, …, x³ is
  `ω_I = dx⁰¹ + dx²³`, `ω_J = dx⁰² − dx¹³`, `ω_K = dx⁰³ + dx¹²`, the convention of
  HyperkahlerAndQuaternionKahlerGeometryDictionary (its Conventions) and of K3Surfaces §2.1, with
  `σ = ω_J + iω_K` of type (2, 0) for I. CHNP15 (Section 2, SU(2)-structures) writes the same triple
  in the coordinates `z₁ = x₁ + ix₂`, `z₂ = x₃ + ix₄`. A definite triple ω has
  `ω_a ∧ ω_b = 2 Q_ab μ` (HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2); CVZ24 (remark after
  (1.1)) allows unoriented hyperkähler triples, such as `(ω_I, ω_J, −ω_K)`.
- **The hypersymplectic 3-form.** For a triple ω on X, `φ_ω = dt¹²³ − Σ_a dtᵃ ∧ ω_a` on X × T³
  (FY17, eq. (2); Liu24, eq. (1), which writes `ω_a ∧ dtᵃ`, the same form), oriented by `dt¹²³ ∧ μ`.
  Witness: for the standard triple on ℝ⁴, `φ_ω` is the pullback of φ₀ by
  `(t¹, t², t³, x) ↦ (−t¹, −t², t³, x)` with `(e¹, …, e⁷) = (dt¹, dt², dt³, dx⁰, …, dx³)`, a map of
  determinant 1; the form with the opposite sign, `dt¹²³ + Σ dtᵃ ∧ ω′_a`, is φ₀ itself for
  `ω′ = (ω_I, ω_J, −ω_K)`.
- **Cylinders and gluing.** On a Calabi–Yau cylinder `ℝ_(>0) × S¹_ζ × Σ` (§4.2) with cylinder
  coordinate t and circle coordinate u (ϑ in CHNP15), `ω_∞ = dt ∧ du + ω_I` and
  `Ω_∞ = (du − i dt) ∧ (ω_J + iω_K)` (CHNP15, Definition 3.1; CGN25, eq. (7)); `t + iu` is holomorphic,
  since `du − i dt = −i d(t + iu)`. With an external circle `S¹_ξ = ℝ/ξℤ` of length ξ > 0 and
  coordinate θ (v in CGN25 and Nor23),
  `φ = dθ ∧ ω_∞ + Re Ω_∞ = dθ ∧ dt ∧ du + dθ ∧ ω_I + du ∧ ω_J + dt ∧ ω_K` (CHNP15, eq. (3.11); CGN25,
  eqs. (8) and (14)). In the rectangular twisted connected sum of §8.4 the external circle of each side
  has the length of the internal circle of the other, so that the gluing map can exchange the two
  circles. Witness: for the standard triple on ℝ⁴, this is the pullback of φ₀ by the coordinates
  `(e¹, e², e³) = (dθ, du, −dt)` and `(e⁴, …, e⁷) = (dx⁰, …, dx³)`, a map of determinant 1, so the
  orientation is `dθ ∧ dt ∧ du ∧ vol_Σ`.
- **Compact hyperkähler manifolds.** For an irreducible holomorphic symplectic manifold X of complex
  dimension 2n, σ denotes a holomorphic symplectic form with `∫_X (σσ̄)ⁿ = 1`; `td_k(X)` is the
  degree-2k component of the Todd class of the holomorphic tangent bundle in `H^(2k)(X; ℚ)`.

## Layer 1: linear G₂-structures

### 1.1 The standard 3-form and G₂-forms

On ℝ⁷ define the elementary 3-forms `elementaryThreeForm`: for indices i, j, k the value on
`(u, v, w)` is the determinant of the `3 × 3` matrix of the i-th, j-th and k-th coordinates of u, v
and w, so that the form is `e^ijk` with `e¹²³(e₁, e₂, e₃) = 1`; the standard 3-form
`standardThreeForm`, the φ₀ of the Conventions written in these; and the pullback
`pullbackThreeForm`, which sends `h ∈ GL(7, ℝ)` and a 3-form φ to `h*φ = φ(h ·, h ·, h ·)`. Let V be a real vector space of dimension 7. A 3-form φ on V is a
*G₂-form* when some linear isomorphism `u : V → ℝ⁷` has `u*φ₀ = φ` (CHNP15, Definition 2.11;
Bry05, Section 2.8, which calls these forms definite; some authors call them positive). For an
orientation of V, a G₂-form is *positive* when u can be chosen orientation-preserving (CHNP15,
Definition 2.12). Prove:

- **Naturality.** `B_(h*φ) = h* B_φ` for every linear isomorphism h.
- **The metric and the orientation.** For a G₂-form φ there are exactly one inner product g_φ and one
  orientation such that `B_φ = g_φ ⊗ vol_φ`, with vol_φ the unit volume form of g_φ, positive for that
  orientation (CHNP15, eq. (2.3b)); equivalently `(ι_u φ) ∧ (ι_v φ) ∧ φ = 6 g_φ(u, v) vol_φ`. For φ₀
  these are the Euclidean metric and `e¹²³⁴⁵⁶⁷`. On ℝ⁷, for `φ = h*φ₀` with h ∈ GL(7, ℝ), they are
  `g_φ(u, v) = ⟨hu, hv⟩` and `vol_φ = det(h) e¹²³⁴⁵⁶⁷`. In coordinates: a 7 × 7 matrix G stands for
  the bilinear form `uᵀGv` and a real number c for the 7-form `c e¹²³⁴⁵⁶⁷`, which for G positive
  definite is a unit volume form of G exactly when `c² = det G`, the sign of c giving the
  orientation; for every G and c with `c² = det G`, the identity
  `(ι_u φ ∧ ι_v φ ∧ φ)(e₁, …, e₇) = 6 (uᵀGv) c` holds for all u, v exactly when `G = hᵀh` and
  `c = det h` (`wedge_curryLeft_pullbackThreeForm_eq_iff`). Route: a finite computation gives
  `B_(φ₀)(e_i, e_j) = δ_ij e¹²³⁴⁵⁶⁷`; naturality transports it to `u*φ₀`; if `g ⊗ vol = g′ ⊗ vol′`
  then `vol′ = a vol` and `g′ = g/a`, the unit volume form of `g/a` is `|a|^(−7/2)` times that of g,
  so `|a| = 1`, and positivity of g′ forces `a = 1`.
- **Equivariance and scaling.** `g_(h*φ) = h* g_φ` and `vol_(h*φ) = h* vol_φ`; for c > 0,
  `g_(cφ) = c^(2/3) g_φ` and `vol_(cφ) = c^(7/3) vol_φ`, since `B_(cφ) = c³ B_φ`; `−φ` has the metric of φ
  and the opposite orientation. A G₂-form is positive for an orientation exactly when vol_φ is
  positive for it.
- **The dual 4-form.** `∗_(φ₀) φ₀ = ψ₀` for the Euclidean metric and the orientation `e¹²³⁴⁵⁶⁷`, and
  `∗_(h*φ) (h*φ) = h*(∗_φ φ)`.

Comparison, cited and not a target: `φ₀(u, v, w)² + ¼ |χ₀(u, v, w)|² = |u ∧ v ∧ w|²`, with χ₀ the
vector-valued 3-form of CHNP15, eq. (2.6) (CHNP15, Lemma 2.8, eq. (2.9c)), so φ₀ has comass 1 in the
sense of CalibratedGeometry §1.1, attained at `(e₁, e₂, e₃)`.

*Needs:* Mathlib `ContinuousAlternatingMap`, `ContinuousAlternatingMap.curryLeft`,
`Matrix.detRowAlternating`; Tau Ceti `ContinuousAlternatingMap.wedge`,
`AlternatingMap.toContinuousAlternatingMap`, `Orientation.formHodgeStar`.

**Checks.**

- `(ι_(e₁) φ₀)² ∧ φ₀ = 6 e¹²³⁴⁵⁶⁷` (Conventions): `g_(φ₀)(e₁, e₁) = 1` and the orientation is the
  standard one.
- The decomposable form e¹²³ is not a G₂-form: `ι_u e¹²³` lies in the 2-forms of the span of
  e¹, e², e³, whose square is a 4-form in three covectors and vanishes, so `B_(e¹²³) = 0`, whereas
  `B_φ` is nondegenerate for every G₂-form.
- `−φ₀ = (−Id)*φ₀` is a G₂-form with `B_(−φ₀) = −B_(φ₀)`: the Euclidean metric with the orientation
  `−e¹²³⁴⁵⁶⁷`. It is not positive for the standard orientation.
- `8φ₀ = (2 Id)*φ₀` has metric `4 g₀ = 8^(2/3) g₀` and volume form `2⁷ e¹²³⁴⁵⁶⁷ = 8^(7/3) e¹²³⁴⁵⁶⁷`.
- The unit-volume condition `c² = det G` is what fixes the metric: for φ₀ every pair `(λ Id, λ⁻¹)`
  with λ ≠ 0 satisfies `(ι_u φ₀ ∧ ι_v φ₀ ∧ φ₀)(e₁, …, e₇) = 6 (uᵀ(λ Id)v) λ⁻¹`, and
  `λ⁻² = det(λ Id) = λ⁷` holds only for λ = 1; for `h = 2 Id` the pair is `(4 Id, 2⁷)`, and
  `(2⁷)² = 4⁷`.

### 1.2 The compact group G₂

Define the group `g2`, `G₂ = {h ∈ GL(7, ℝ) : h*φ₀ = φ₀}` (Bry05, Definition 1; CHNP15, Section 2,
where it is shown to be the stabiliser of φ₀), and its infinitesimal stabiliser `g2LieAlgebra`,
`{a ∈ 𝔤𝔩(7) : a·φ₀ = 0}` with `(a·φ)(v₀, v₁, v₂) = φ(av₀, v₁, v₂) + φ(v₀, av₁, v₂) + φ(v₀, v₁, av₂)`,
the derivative at t = 0 of `exp(ta)*φ`. Prove:

- **Compactness.** G₂ is a closed subgroup of SO(7), hence a compact Lie group: by §1.1, an element
  fixing φ₀ fixes the Euclidean metric and the volume form `e¹²³⁴⁵⁶⁷`
  (`g2_le_specialOrthogonalGroup`, `isCompact_g2`).
- **Dimension.** Its Lie algebra `{a ∈ 𝔤𝔩(7) : a·φ₀ = 0}` lies in 𝔰𝔬(7) (`g2LieAlgebra_le_skew`) and
  has dimension 14 (`finrank_g2LieAlgebra`); it is the kernel of the map
  `a ↦ (Σ_(j,k) ε_ijk a_jk)_i` on 𝔰𝔬(7), where `φ₀ = (1/6) Σ ε_ijk e^ijk` (Bry05, Sections 2.4–2.5).
  Route: an infinitesimal stabiliser of φ₀ preserves `B_(φ₀)`, hence lies in 𝔰𝔬(7) plus scalars,
  and a scalar c acts on φ₀ by 3c; the map to ℝ⁷ is onto, `21 − 7 = 14`.
- **The open orbit.** The differential at 1 of `h ↦ (h⁻¹)*φ₀` has rank `49 − 14 = 35 = dim Λ³(ℝ⁷)*`, so
  the GL(7, ℝ)-orbit of φ₀, the set of G₂-forms, is open
  (`isOpen_range_pullbackThreeForm_standardThreeForm`), and it is the homogeneous space
  `GL(7, ℝ)/G₂` (CHNP15, Proposition 2.4 (iv)). The maps `φ ↦ g_φ`, `φ ↦ vol_φ` and `φ ↦ ∗_φ φ` are
  smooth on it. There is ε₀ > 0 such that every 3-form φ′ with `|φ′ − φ|_(g_φ) < ε₀` is a G₂-form,
  for every G₂-form φ on every V: by equivariance it suffices to take `φ = φ₀`.

Cited facts, not targets: G₂ is connected and simply connected, indeed 2-connected, of dimension 14
and simple of type G₂ (CHNP15, Proposition 2.4 (i); Bry05, Section 2.1, after a theorem of
Schouten); it acts transitively on the unit sphere S⁶ with stabiliser SU(3) (CHNP15, Proposition 2.4
(ii)–(iii)); and it is the group of algebra automorphisms of the octonions, acting on the imaginary
octonions identified with ℝ⁷ (CHNP15, Section 2, opening). The octonions there are the division
octonions, Tau Ceti's `TauCeti.DivisionOctonionReal`; ExceptionalThetaCorrespondencesForG2 §0.1
treats the automorphism group of the split octonions over a field, another form of G₂. On the
octonion side Tau Ceti has the trilinear form `g(u × v, w)` of the imaginary octonions,
`TauCeti.CayleyDickson.associativeForm`, built from the product alone (g the inner product
`−Re(xy)` and `u × v = (uv − vu)/2`) and so preserved by every automorphism of the octonions; the
coordinate form φ₀ of §1.1 is the one the statements of this roadmap use.

*Needs:* §1.1; Mathlib `Matrix.GeneralLinearGroup`, `Matrix.specialOrthogonalGroup`.

**Checks.**

- Dimension count: `dim GL(7, ℝ) − dim Λ³(ℝ⁷)* = 49 − 35 = 14 = dim G₂`, consistent with an open orbit.
- `−Id` is not in G₂, since `(−Id)*φ₀ = −φ₀`; it fixes the 4-form ψ₀, so a definition of G₂ as the
  stabiliser of ψ₀ would contain it (CHNP15, Remark 2.7 gives that stabiliser as `{±1} × G₂`).
- With `z₁ = x₂ + ix₃`, `z₂ = x₄ + ix₅`, `z₃ = x₆ + ix₇`, the map fixing x₁ and multiplying `z_j` by
  `e^(iα_j)` lies in G₂ when `α₁ + α₂ + α₃ = 0`: it fixes `dx¹`, `ω₀` and `dz₁ ∧ dz₂ ∧ dz₃` (§1.3). With
  `α = (π, 0, 0)` it multiplies `dz₁ ∧ dz₂ ∧ dz₃` by −1, so it sends `e²⁴⁶` to `−e²⁴⁶` and is not in G₂.

### 1.3 G₂-forms from SU(3)-structures

The splitting ℝ ⊕ ℂ³ of ℝ⁷ gives the G₂-forms of Calabi–Yau threefolds used in Layers 5 and 8. In the
coordinates of the last Check of §1.2, `φ₀ = dx¹ ∧ ω₀ + Re Ω₀` and `ψ₀ = ω₀²/2 − dx¹ ∧ Im Ω₀`, with
`ω₀ = dx²³ + dx⁴⁵ + dx⁶⁷` and `Ω₀ = dz₁ ∧ dz₂ ∧ dz₃` (CHNP15, eqs. (2.16)–(2.18)). Prove: for a
six-dimensional real vector space with an orthogonal complex structure, its Kähler form ω and a
complex-linear 3-form Ω with `|Ω(u)| = 1` on unitary frames, and a unit covector dt on ℝ, the form
`dt ∧ ω + Re Ω` on `ℝ ⊕ V₆` is a G₂-form with metric `dt² + g` and orientation `dt ∧ ω³/6`, and its
dual 4-form is `ω²/2 − dt ∧ Im Ω`. Route: a unitary frame carries Ω to `e^(iα) Ω₀`, and the diagonal
unitary map `e^(−iα/3)` turns it into Ω₀.

*Needs:* §§1.1–1.2; CalibratedGeometry §5.3.

**Checks.**

- `Re(dz₁ ∧ dz₂ ∧ dz₃) = dx²⁴⁶ − dx²⁵⁷ − dx³⁴⁷ − dx³⁵⁶`, so `dx¹ ∧ ω₀ + Re Ω₀` is φ₀ term by term; with
  `i dz₁ ∧ dz₂ ∧ dz₃` (also of modulus 1 on unitary frames) in place of Ω₀ the formula gives the
  G₂-form whose pullback by the unitary map `z ↦ e^(−iπ/6) z` is φ₀, since that map multiplies
  `dz₁ ∧ dz₂ ∧ dz₃` by `e^(−iπ/2) = −i`.

### 1.4 Positive definite triples and their G₂-forms

The splitting ℝ³ ⊕ ℝ⁴ of ℝ⁷ gives the G₂-forms of Layer 7. Let W be an oriented four-dimensional
real vector space and ω a definite triple on W (HyperkahlerAndQuaternionKahlerGeometryDictionary
§0.2). Put `β_ω(v, v) = (1/6) Σ_(a,b,c) ε_abc ι_v ω_a ∧ ι_v ω_b ∧ ω_c` (FY17, eq. (5)). Call ω
*positive* when `β_ω(v, v)` is a positive multiple of the orientation for every v ≠ 0. Prove: for an
oriented hyperkähler triple θ (§0.2 there), `β_θ(v, v) = |v|² vol_θ`; for A ∈ GL(3, ℝ),
`β_(Aθ) = det(A) β_θ` (FY17, eq. (6)); so ω is positive exactly when `ω = Aθ` with det A > 0 for an
oriented hyperkähler triple θ, exactly when its normalised triple `det(Q)^(1/6) Q^(−1/2) ω` is
oriented, and exactly one of ω and −ω is positive. For positive ω and coordinates t¹, t², t³ on ℝ³,
the form `φ_ω = dt¹²³ − Σ_a dtᵃ ∧ ω_a` on `ℝ³ ⊕ W` is a G₂-form with metric `g_ω ⊕ Σ Q_ab dtᵃ dtᵇ`,
where `ω_a ∧ ω_b = 2 Q_ab μ_ω` with det Q = 1 and g_ω is the metric of §0.2 there with volume form
μ_ω, and with volume form `dt¹²³ ∧ μ_ω` (FY17, Lemmas 2.2 and 2.5). Route: write `ω = Aθ`; the
coordinates `s = Aᵀ t` give `dt¹²³ = det(A)⁻¹ ds¹²³`, a rescaling of s by `det(A)^(1/3)` and of θ by
`det(A)^(1/3)` reduces φ_ω to `φ_θ`, which is the pullback of φ₀ in the Conventions.

This section belongs in HyperkahlerAndQuaternionKahlerGeometryDictionary, at the end of its Layer 0
(quaternionic linear algebra), beside its §0.2, and is stated here.

*Needs:* §1.1; HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2.

**Checks.**

- For θ = (ω_I, ω_J, ω_K), `ι_(∂₀) θ = (dx¹, dx², dx³)` and `β_θ(∂₀, ∂₀) = dx⁰¹²³`: θ is positive. For
  `(ω_I, ω_J, −ω_K)`, `β(∂₀, ∂₀) = −dx⁰¹²³`: it is definite and not positive.
- For θ the standard triple, `φ_θ = dt¹²³ − dt¹ ∧ ω_I − dt² ∧ ω_J − dt³ ∧ ω_K` has
  `B(∂_(t¹), ∂_(t¹)) = B(∂_(x⁰), ∂_(x⁰)) = dt¹²³ ∧ dx⁰¹²³`, the Euclidean metric of ℝ⁷ with Q = Id.
- Positivity cannot be dropped: for the definite triple `(ω_I, ω_J, −ω_K)`, with Q = Id, the form
  `dt¹²³ − dt¹ ∧ ω_I − dt² ∧ ω_J + dt³ ∧ ω_K` has `B(∂_(tᵃ), ∂_(tᵃ)) = dt¹²³ ∧ dx⁰¹²³` for a = 1, 2, 3
  and `B(∂_(xⁱ), ∂_(xⁱ)) = −dt¹²³ ∧ dx⁰¹²³` for i = 0, …, 3, the other values being 0: B has
  signature (3, 4), so the form is a G₂-form for neither orientation.
- For `ω = 2θ`: Q = Id, `μ_ω = 4 dx⁰¹²³` and `g_ω = 2 g_(ℝ⁴)`, and φ_ω is the pullback of φ_θ by
  `Id_(ℝ³) ⊕ √2 Id_(ℝ⁴)`, with metric `dt² + 2 g_(ℝ⁴)`, as the formula `g_ω ⊕ Σ Q_ab dtᵃ dtᵇ` says.

### Examples

φ₀ on ℝ⁷ and its multiples cφ₀, c ≠ 0; the splittings of §§1.3 and 1.4; the non-examples e¹²³ and
the products built from the triple `(ω_I, ω_J, −ω_K)`.

### Dependencies

§1.1 uses Mathlib's alternating maps and Tau Ceti's wedge and Hodge star; §1.2 uses §1.1; §1.3 uses
§§1.1–1.2 and the pointwise normalisation of CalibratedGeometry §5.3; §1.4 uses §1.1 and
HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2.

## Layer 2: Calabi–Yau manifolds and cones

### 2.1 Calabi–Yau manifolds

A *Calabi–Yau manifold* `(M, g, J, Ω)` of complex dimension n is a complex manifold (M, J) with a
Kähler metric g, in the sense of CalibratedGeometry §4.3 and ComplexKahlerGeometry §6.1, and a
normalised holomorphic volume form Ω of degree n, CalibratedGeometry §5.3's predicate (Conventions).
This is the structure of CH24, Definition 1.4, up to the constant of the Conventions. Prove:

- Ω is parallel and vanishes nowhere, so the canonical bundle is trivial (CalibratedGeometry §5.3
  proves parallelism).
- g is Ricci-flat. Route: each curvature endomorphism `R(X, Y)` annihilates the parallel Ω, so its
  complex trace vanishes; the Ricci form `ρ(X, Y) = Ric(JX, Y)` is a constant multiple of that trace by
  the first Bianchi identity and `∇J = 0` (RiemannianGeometry §1.1).
- `(M, g, J, e^(iθ) Ω)` is a Calabi–Yau manifold for every real θ, and `(M, c² g, J, cⁿ Ω)` for every
  c > 0.

Cited fact, not a target: a Kähler metric admits such an Ω on a neighbourhood of each point exactly
when its restricted holonomy lies in SU(n), and HHN15 (the paragraph after Remark 1.2) defines
Calabi–Yau by holonomy in SU(n).

*Needs:* CalibratedGeometry §§4.3 and 5.3; ComplexKahlerGeometry §6.1; RiemannianGeometry §1.1; Tau
Ceti `CovariantDerivative.ricciTensor`, `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm`.

**Checks.**

- Flat ℂⁿ with ω₀ and `dz₁ ∧ ⋯ ∧ dzₙ` is a Calabi–Yau manifold; `2 dz₁ ∧ ⋯ ∧ dzₙ` is not normalised.
- On ℂ², `e^(z₁) dz₁ ∧ dz₂` is holomorphic and vanishes nowhere but has modulus `|e^(z₁)|` on unitary
  frames: it is not normalised, and a definition by "nowhere-vanishing holomorphic volume form" alone
  would accept it with a non-parallel form.
- A hyperkähler four-manifold with complex structure I and `Ω = ω_J + iω_K` is a Calabi–Yau manifold of
  complex dimension 2 (Conventions).
- Normalisation constant: `(n!/2ⁿ)^(1/2)` is `2^(−1/2)` for n = 1 and 2 and `(3/4)^(1/2)` for n = 3.

### 2.2 Riemannian and Kähler cones

Let (L, g_L) be a closed connected Riemannian manifold of dimension m − 1 ≥ 1. The *Riemannian cone*
over L is `C = ℝ_(>0) × L` with `g₀ = dr² + r² g_L` (CH24, Definition 1.1; CH13, Definition 1.5), the
warped product of RiemannianGeometry §1.3 with warping function r. The dilations are
`δ_λ(r, x) = (λr, x)`. Prove:

- `δ_λ* g₀ = λ² g₀`, and the Levi-Civita connection satisfies `∇_X (r∂_r) = X` for every X.
- `Ric(g₀) = 0` exactly when `Ric(g_L) = (m − 2) g_L`, from the warped-product Ricci formulas of
  RiemannianGeometry §1.3 with `f = r`.
- The Riemannian distance of g₀ extends to the Euclidean cone of
  LengthSpacesAndPointedLimitsDictionary §3.1 over L with its Riemannian distance, the apex added, and
  r is the distance to the apex (CH13, Definition 1.5).

A *Kähler cone* is a Riemannian cone with a complex structure J₀ that is orthogonal and parallel for
g₀ (CH24, Definition 1.2; CH13, Definition 1.7). Prove: `r∂_r` is real holomorphic, the Reeb field
`ξ = J₀(r∂_r)` is a Killing field tangent to the links `{r = const}`, `L_(r∂_r) ω₀ = 2ω₀`, and
`ω₀ = (i/2) ∂∂̄ r²` (Conventions). Route: `ω₀ = (1/2) d ι_(r∂_r) ω₀` by Cartan's formula, and
`ι_(r∂_r) ω₀ = −(1/2) d(r²) ∘ J₀`.

*Needs:* RiemannianGeometry §1.3; LengthSpacesAndPointedLimitsDictionary §3.1; ComplexKahlerGeometry
§6.1; Mathlib `CovariantDerivative.leviCivitaConnection`.

**Checks.**

- ℝᵐ minus the origin is the cone over the unit sphere, where `Ric(g_(Sᵐ⁻¹)) = (m − 2) g`; ℂⁿ minus
  the origin is a Kähler cone with `r = |z|` and Reeb flow `z ↦ e^(it) z`.
- The cone over the round sphere of radius 2 in dimension 3 is not Ricci-flat: its link has
  `Ric = (1/4) g_L`, not `1 · g_L`.
- The cone over a circle of length `2πβ` is a flat Kähler cone of complex dimension 1 for every β > 0;
  the apex is excluded, so no smoothness at the apex is asked.

### 2.3 Calabi–Yau cones

A *Calabi–Yau cone* `(C, g₀, J₀, Ω₀)` is a Kähler cone of complex dimension n that is Ricci-flat, with
a parallel holomorphic volume form Ω₀, a nowhere-vanishing section of the canonical bundle (so the
canonical bundle is trivial), homogeneous of degree n under `r∂_r` (`L_(r∂_r) Ω₀ = n Ω₀`) and
normalised against ω₀ as in the Conventions; that is, `(C, g₀, J₀, Ω₀)` is a Calabi–Yau manifold
(§2.1) whose holomorphic volume form has degree n (CH24, Definition 1.3; CH13, Definition 1.9; both
normalise by `ω₀ⁿ = i^(n²) Ω₀ ∧ Ω̄₀`, the rescaling of the Conventions). Prove:

- The homogeneity follows from the other conditions: `L_(r∂_r) Ω₀ = ∇_(r∂_r) Ω₀ + n Ω₀ = n Ω₀`, from
  `∇(r∂_r) = Id` (§2.2) and `∇Ω₀ = 0`; Ricci-flatness follows from §2.1.
- J₀ is determined by Ω₀: the (1, 0)-covectors are the covectors α with `Ω₀ ∧ α = 0` (CH24, after
  Definition 1.3).
- `(C, c² g₀, J₀, cⁿ Ω₀)` and `(C, g₀, J₀, e^(iθ) Ω₀)` are Calabi–Yau cones.

Cited facts, not targets: there is exactly one way to make the cone with its apex o adjoined,
`C ∪ {o}`, a normal affine variety in which C is a Zariski-open subset with J₀ as its induced complex
structure; o is then the only point that can be singular, and for flat ℂⁿ it is smooth (CH24, the
paragraph before Definition 1.3; compare CH13, Theorem 1.8, which states it with one singular point);
the links of Calabi–Yau cones are Sasaki–Einstein (CH24, after Definition 1.3).

*Needs:* §§2.1–2.2; CalibratedGeometry §5.3.

**Checks.**

- Flat ℂⁿ is the Calabi–Yau cone over S²ⁿ⁻¹ with `r = |z|`, ω₀ and `Ω₀ = dz₁ ∧ ⋯ ∧ dzₙ`; the dilation
  `z ↦ eᵗ z` multiplies Ω₀ by `e^(nt)`, as homogeneity of degree n requires.
- `ℂ⁴/{±Id}` is a Calabi–Yau cone over ℝP⁷: −Id acts freely on `ℂ⁴ ∖ 0` and preserves ω₀ and Ω₀,
  since `det(−Id₄) = 1`. `ℂ³/{±Id}` is a Ricci-flat Kähler cone over ℝP⁵ but not a Calabi–Yau cone:
  `det(−Id₃) = −1` changes the sign of Ω₀, and a parallel holomorphic volume form of the quotient
  would lift to a constant multiple of Ω₀ on the connected flat `ℂ³ ∖ 0`, invariant only if it is 0.
- The conifold `{z₁² + z₂² + z₃² + z₄² = 0}`, with Kähler potential `r²` proportional to
  `(Σ|z_i|²)^(2/3)`, has `r` proportional to `|z|^(2/3)`; the residue form Ω₀ of
  `dz₁ ∧ ⋯ ∧ dz₄ / (Σ z_i²)` is homogeneous of degree `4 − 2 = 2` in z, hence of degree `3 = n` in r,
  as homogeneity requires. That this potential defines a Calabi–Yau cone structure, invariant under
  SO(4), is cited (CH24, Theorem C (1); CH13, Example 4.1 with D = ℙ¹ × ℙ¹).

### Examples

Flat ℂⁿ; `ℂ⁴/{±Id}` and the non-example `ℂ³/{±Id}`; the conifold; hyperkähler four-manifolds as
Calabi–Yau surfaces.

### Dependencies

§2.1 uses CalibratedGeometry §§4.3 and 5.3, ComplexKahlerGeometry §6.1 and RiemannianGeometry §1.1;
§2.2 uses RiemannianGeometry §1.3, LengthSpacesAndPointedLimitsDictionary §3.1 and
ComplexKahlerGeometry §6.1; §2.3 uses §§2.1–2.2.

## Layer 3: asymptotically conical metrics

### 3.1 Asymptotically conical Riemannian manifolds

Let (M, g) be a complete Riemannian manifold and `(C, g₀)` a Riemannian cone (§2.2). M is
*asymptotically conical* (AC) with asymptotic cone C and rate λ > 0 when there are a compact K ⊂ M,
R > 0, a diffeomorphism `Φ : {r > R} → M ∖ K` and constants C_j with
`|∇^j_(g₀)(Φ*g − g₀)|_(g₀) ≤ C_j r^(−λ−j)` on the whole of `{r > R}`, for every j ≥ 0 (CH13,
Definition 1.11, in the form of LZ26, Definition 2.5 and CH24, Definition 1.4, the bounds `O(r^(−λ−j))`
there read as in the Conventions). The iterated covariant derivatives are those of the bundle of
symmetric bilinear forms with the connection induced by g₀. Prove:

- **Scaling.** `(M, c² g)` is AC with cone `(C, c² g₀)`, which `r ↦ cr` identifies with `(C, g₀)`, and
  the same rate.
- **One end.** For every R′ > R the set `M ∖ Φ({r > R′})` is compact; as `Φ({r > R′})` is connected,
  M has exactly one end. Route: the bound for j = 0 gives `Φ*g ≤ (1 + C₀ R^(−λ)) g₀` on `{r > R}`, so
  each radial segment `(R, R′] × {x}` has g-length at most `(1 + C₀ R^(−λ))^(1/2) (R′ − R)`; by
  completeness its image converges as r → R, to a point of K since Φ is a homeomorphism onto
  `M ∖ K`; so `Φ({R < r ≤ R′})` lies within bounded distance of K, and `M ∖ Φ({r > R′})`, closed and
  bounded, is compact by the Hopf–Rinow theorem.
- **Euclidean ends.** If m ≥ 3, M is connected and C is ℝᵐ minus the origin, then Φ is an
  asymptotically Euclidean end of order λ in the sense of PositiveMass §0.1, whose decay conditions
  are those with at most two derivatives, and M with this single end is finite-ended there, the
  complement K of its image being compact.

Cited fact, not a target: if several conical ends were allowed, a complete manifold with Ric ≥ 0
would still have only one, by the splitting theorem; CH13 restricts to one end for this reason (the
remark after Definition 1.11).

*Needs:* §2.2; PositiveMass §0.1; HopfRinow Layer 3; Tau Ceti
`CovariantDerivative.iteratedCovariantDerivative`, `CovariantDerivative.continuousMultilinearMap`;
Mathlib `IsRiemannianManifold`.

**Checks.**

- The bound is asked on the whole of `{r > R}`, not only as r → ∞: on `ℝ × L` with
  `g = dt² + f(t)² g_L`, f smooth, positive and equal to |t| for |t| ≥ 1, the map `Φ(r, x) = (ψ(r), x)`
  with ψ a diffeomorphism of `(R, ∞)` onto ℝ equal to the identity on `[R + 2, ∞)` has `Φ*g − g₀ = 0`
  for r ≥ R + 2, but `Φ*g = ψ′(r)² dr² + f(ψ(r))² g_L` is unbounded against g₀ on `(R, R + 2) × L`,
  where ψ′ is unbounded because ψ maps a bounded interval onto a half-line. Read only as r → ∞, the
  definition would make this two-ended manifold AC with K = ∅; read on the whole domain, no Φ makes it
  AC, since an AC manifold has one end (second bullet).
- On ℝᵐ, m ≥ 3, `g = (1 + h) g_(ℝᵐ)` with `h = |x|^(−λ−2) sin |x|` for large |x| has
  `∂^α h = O(|x|^(−λ−2))` for every α, so it is an asymptotically Euclidean end of order λ in
  PositiveMass §0.1's sense; but its j-th derivatives are not `O(|x|^(−λ′−j))` once `j > λ − λ′ + 2`, so
  the identity chart makes it AC of no rate. No other chart or cone does better: an AC metric has
  `|∇^j Rm| = O(d^(−2−j))` for every j, d the distance from a fixed point, since `|∇^j Rm(g₀)|_(g₀)` is
  `r^(−2−j)` times a bounded function on the link and `Φ*g − g₀` decays with its derivatives, while here
  `|∇^j Rm|` is of size `|x|^(−λ−2)` along a sequence of radii for every j. AC with flat cone implies
  AE, not conversely.

### 3.2 Asymptotically conical Kähler metrics

Let (W, g, J) be a complete Kähler manifold and `(C, g₀, J₀)` a Kähler cone. W is *asymptotically
conical* with asymptotic cone C when there are a compact K ⊂ W, R > 0 and a diffeomorphism
`Φ : {r > R} → W ∖ K` with `|∇^j_(g₀)(Φ*g − g₀)|_(g₀) = O(r^(−λ−j))` and
`|∇^j_(g₀)(Φ*J − J₀)|_(g₀) = O(r^(−λ′−j))` for every j ≥ 0, with rates λ, λ′ > 0 (one common rate or
two, a parameter of the definition); here `Φ*J = dΦ⁻¹ ∘ J ∘ dΦ`, and Φ need not be holomorphic (LZ26,
Definition 2.5). Prove: (W, g) is AC with cone (C, g₀) and rate λ in the sense of §3.1, through the
same Φ; if (W, g, J) is AC with cone (C, g₀, J₀), so is (W, c² g, J) with cone (C, c² g₀, J₀).
PositiveMass §0.1's asymptotically Euclidean ends are the Riemannian case with the flat cone ℝ²ⁿ and
decay for |α| ≤ 2 (§3.1).

*Needs:* §§2.2 and 3.1; ComplexKahlerGeometry §6.1; PositiveMass §0.1; HopfRinow Layer 3.

**Checks.**

- The Eguchi–Hanson metric on T*ℂP¹ is AC with cone ℂ²/{±1} and rate 4: it is Calabi's metric on the
  total space of the canonical bundle of ℂP¹, whose potential differs from `r²` by terms in `r^(−2)` and
  lower powers (CH13, Example 4.1), and whose rate is 4 (CH13, Example 4.5: rate −2n in its sign
  convention, n = 2 the complex dimension); HyperkahlerAndQuaternionKahlerGeometryDictionary §2.2
  constructs it as a hyperkähler quotient.
- Scaling: for c > 0, `c² g₀` is isometric to g₀ by `r ↦ cr`, so the same cone serves for `(W, c² g, J)`
  with the same rates; c = 1 recovers the definition.

### 3.3 Asymptotically conical Calabi–Yau manifolds

Let `(M, g, J, Ω)` be a complete Calabi–Yau manifold (§2.1) and `(C, g₀, J₀, Ω₀)` a Calabi–Yau cone
(§2.3). M is an *AC Calabi–Yau manifold* with tangent cone at infinity C when there are a compact
K ⊂ M, R > 0, a diffeomorphism `Φ : {r > R} → M ∖ K` and rates λ₁, λ₂ < 0 with, for every j ≥ 0,
`|∇^j_(g₀)(Φ*g − g₀)| = O(r^(λ₁−j))`, `|∇^j_(g₀)(Φ*J − J₀)| = O(r^(λ₂−j))` and
`|∇^j_(g₀)(Φ*Ω − Ω₀)| = O(r^(λ₂−j))` (CH24, Definition 1.4, with R = 1 there); Φ is not required to be
holomorphic (CH24, Remark 1.5 (1)). Prove:

- (M, g, J) is AC with cone (C, g₀, J₀) in the sense of §3.2 with `λ = −λ₁` and `λ′ = −λ₂`.
- The notion is unchanged when Ω and Ω₀ are multiplied by the same constant, so CH24's normalisation
  defines the same AC Calabi–Yau manifolds (Conventions).
- `(M, g, J, e^(iθ) Ω)` is AC with cone `(C, g₀, J₀, e^(iθ) Ω₀)`, through the same Φ.

Cited facts, not targets: the decay of g implies decay of J and Ω towards some parallel J₀, Ω₀ with a
rate at least as good (CH24, Remark 1.5 (2)); the fundamental group is finite (CH24, Proposition 1.6).

*Needs:* §§2.1, 2.3 and 3.2; CalibratedGeometry §5.3.

**Checks.**

- The Eguchi–Hanson space T*S² with complex structure I and `Ω = ω_J + iω_K`, normalised here
  (Conventions), is an AC Calabi–Yau manifold with cone ℂ²/{±1}, `Ω₀ = dz₁ ∧ dz₂` descended, and
  rates −4.
- The cone's Ω₀ is part of the data: multiplying Ω by `e^(iθ)` and keeping Ω₀ fixed makes
  `Φ*Ω − Ω₀` tend to `(e^(iθ) − 1) Ω₀`, of constant nonzero length, unless θ ∈ 2πℤ.
- A Calabi–Yau cone is not an AC Calabi–Yau manifold: it is not complete, the radial segment to the
  apex having finite length.

### 3.4 Candelas–de la Ossa metrics

Let Y be the resolved conifold of MinimalModelProgramDictionary §6.2 over ℂ, the total space of
`O_(ℙ¹)(−1)^(⊕2)` with its map to `Z = {xy − zw = 0}`, regarded as a complex manifold by
analytification (ComplexComparisonPartII §C-1.1), and E ≅ ℙ¹ its zero section. The linear change
`x = z₁ + iz₂`, `y = z₁ − iz₂`, `z = −(z₃ + iz₄)`, `w = z₃ − iz₄` carries Z to the conifold
`{z₁² + ⋯ + z₄² = 0}` of §2.3. The group SU(2) × SU(2) acts on Z, written as the 2 × 2 matrices
`[[x, z], [w, y]]` of determinant 0, by `A ↦ g A h⁻¹`, and this action lifts to Y. For a > 0, a
*Candelas–de la Ossa metric of size a* is a complete Kähler metric g on Y that is invariant under
SU(2) × SU(2), Ricci-flat, gives E the area `∫_E ω = a`, and makes `(Y, g, J, Ω)`, for a normalised
holomorphic volume form Ω, an AC Calabi–Yau manifold (§3.3) whose tangent cone at infinity is the
conifold's Calabi–Yau cone of §2.3, through the blow-down off E. Prove:

- The action of SU(2) × SU(2) on Y is by biholomorphisms preserving E, on which it acts through the
  transitive action of one factor on ℂP¹ and trivially through the other.
- E is a compact complex curve, so for every Kähler metric on Y it is calibrated by ω and minimises
  area in its homology class (CalibratedGeometry §4.3).
- For λ > 0 the dilation `(x, y, z, w) ↦ λ(x, y, z, w)` lifts to a biholomorphism δ_λ of Y fixing E
  pointwise and commuting with SU(2) × SU(2); if g is a Candelas–de la Ossa metric of size a, then
  `λ^(−4/3) δ_λ* g` is one of size `λ^(−4/3) a`, because δ_λ multiplies the cone radius `r ∝ |z|^(2/3)`
  by `λ^(2/3)`.

Cited facts, not targets: for each a > 0 there is such a metric, given by an explicit Kähler potential
in the radial variable (CdlO90, as presented in CH13, Example 4.4); these metrics are AC of rate −2,
they form one metric up to scaling and diffeomorphism, and every AC Calabi–Yau structure on Y with the
conifold's cone is one of them up to scaling and diffeomorphism (CH13, Example 4.4; CH24, Theorem C
(1)).

*Needs:* §§2.3 and 3.3; MinimalModelProgramDictionary §6.2; CalibratedGeometry §4.3;
ComplexComparisonPartII §C-1.1.

**Checks.**

- Homothety: by the third bullet and the cited uniqueness, the metrics of the different sizes are
  homothetic through the lifts of the dilations of ℂ⁴, so the family is one metric up to scale.
- With the conifold's Calabi–Yau cone as tangent cone at infinity, a Candelas–de la Ossa metric is an
  AC Calabi–Yau manifold by definition, and E is a holomorphic, hence calibrated and area-minimising,
  curve.
- SU(2) × SU(2) acts isometrically, preserving E: the point `([s : t], a·(s, t), b·(s, t))` of Y maps to
  the rank-one matrix `(a, b)ᵀ (s, t)`, and the factor acting on the row `(s, t)` acts on E = ℂP¹
  transitively.

### Examples

Eguchi–Hanson space; the Candelas–de la Ossa metrics; flat ℂⁿ as the degenerate AC Calabi–Yau manifold
asymptotic to itself, with K a closed ball and Φ the identity.

### Dependencies

§3.1 uses §2.2, PositiveMass §0.1 and HopfRinow Layer 3; §3.2 uses §3.1 and ComplexKahlerGeometry
§6.1; §3.3 uses §§2.1, 2.3 and 3.2; §3.4 uses §§2.3 and 3.3, MinimalModelProgramDictionary §6.2,
CalibratedGeometry §4.3 and ComplexComparisonPartII §C-1.1.

## Layer 4: asymptotically cylindrical metrics

### 4.1 Asymptotically cylindrical Riemannian manifolds

Let (M, g) be a complete Riemannian manifold and (X, h) a closed Riemannian manifold, not necessarily
connected, with the product metric `g_∞ = dt² + h` on the half-cylinder `[0, ∞) × X`. M is
*asymptotically cylindrical* (ACyl) with cross-section X when the complement of some bounded open U ⊂ M
is the image of a diffeomorphism `Φ : [0, ∞) × X → M ∖ U` along which g approaches g_∞ exponentially:
for some δ > 0 and every k ≥ 0, `|∇^k(Φ*g − g_∞)| = O(e^(−δt))`, norms and derivatives taken in g_∞
(HHN15, Definition 1.1). Prove: the definition is unchanged by translating t, and `(M, c² g)` is ACyl
with cross-section `(X, c² h)` and rate `δ/c`.

Cited fact, not a target: a Ricci-flat ACyl manifold that is not a product cylinder has one end
(HHN15, Remark 1.2 (i)).

*Needs:* Tau Ceti `CovariantDerivative.iteratedCovariantDerivative`; Mathlib `IsRiemannianManifold`.

**Checks.**

- `dt² + (1 + e^(−t)) h` on `[0, ∞) × X`, glued to a compact piece, is ACyl with δ = 1, while for
  `dt² + (1 + t⁻¹) h` on `[1, ∞) × X` the product chart gives the k = 0 term `t⁻¹ |h|`, not
  `O(e^(−δt))`. When h is flat no other chart does better: the curvature of this metric tends to 0, so
  an ACyl chart would have a flat cross-section and give curvature `O(e^(−δd))`, d the distance from a
  fixed point, while here the planes containing `∂_t` have curvature `−f″/f` with
  `f = (1 + t⁻¹)^(1/2)`, of order `t⁻³`, and t is comparable to d.
- The product ℝ × X is ACyl with the disconnected cross-section X ⊔ X and U = (−1, 1) × X.

### 4.2 Calabi–Yau cylinders and asymptotically cylindrical Calabi–Yau threefolds

Let `(Σ, ω_I, ω_J, ω_K)` be a hyperkähler K3 surface: a K3 surface with closed forms satisfying
`ω_I² = ω_J² = ω_K²` nowhere zero and `ω_I ∧ ω_J = ω_J ∧ ω_K = ω_K ∧ ω_I = 0`, such that `ω_J + iω_K` is
of type (2, 0) for the complex structure I with `ω_I = g_Σ(I·, ·)`, g_Σ the metric of the triple
(HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2); equivalently, `(ω_I, ω_J, ω_K)` is a
hyperkähler triple in the sense of HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2, oriented at
every point, for the orientation of `ω_I²`, as in K3Surfaces §2.1, which normalises `σ = ω_J + iω_K`
with `IJ = K`, and CGN25 (Section 2.1); `ω_I²/2` is the volume form of g_Σ. For ζ > 0, the *Calabi–Yau
cylinder* over Σ is `V_∞ = ℝ_(>0) × S¹_ζ × Σ`, `S¹_ζ = ℝ/ζℤ`, with `ω_∞ = dt ∧ du + ω_I`,
`Ω_∞ = (du − i dt) ∧ (ω_J + iω_K)`, `g_∞ = dt² + du² + g_Σ` and the complex structure for which `t + iu`
and the I-holomorphic functions on Σ are holomorphic (CHNP15, Definition 3.1; CGN25, eq. (7)).

A complete Calabi–Yau threefold `(V, ω, Ω)` is *asymptotically cylindrical* when there are a compact
K ⊂ V, a hyperkähler K3 surface Σ and a diffeomorphism `Ψ : ℝ_(>0) × S¹_ζ × Σ → V ∖ K`, part of the
data, such that `V ∖ Ψ((1, ∞) × S¹_ζ × Σ)` is compact, with `Ψ*ω = ω_∞ + dα` and
`Ψ*Ω = Ω_∞ + dβ`, where α and β and all their covariant derivatives are `O(e^(−λt))` in g_∞ as
t → ∞, for some λ > 0 (CHNP15, Definition 3.3; CGN25, eq. (7); the compactness clause is the bounded
complement of HHN15, Definition 1.1, the definition of §4.1). Prove:

- The two forms of the orientation clause agree: the complex structures J, K with
  `ω_J = g_Σ(J·, ·)` and `ω_K = g_Σ(K·, ·)` satisfy `IJ = ±K`
  (HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2), and then `JI = ∓K` and `KI = ±J`, so
  `(ω_J + iω_K)(Iu, v) = ±i (ω_J + iω_K)(u, v)` with the same sign; the form is of type (2, 0) exactly
  when `IJ = K`.
- The cylinder `(V_∞, g_∞, ω_∞, Ω_∞)` is a Calabi–Yau threefold (§2.1).
- On an ACyl Calabi–Yau threefold, `Ψ*g − g_∞` and `Ψ*J − J_∞` and all their derivatives are
  `O(e^(−λt))`, since g and J are determined pointwise and smoothly by (ω, Ω) (CHNP15, remark after
  Definition 3.3).
- **Truncations.** For every T > 0 the truncation `V_T = V ∖ Ψ((T, ∞) × S¹_ζ × Σ)` is a compact
  manifold with boundary `Ψ({T} × S¹_ζ × Σ)`, and V has exactly one end; so (V, g) is ACyl in the
  sense of §4.1 with cross-section `S¹_ζ × Σ`, through the interior of V₁ and `Φ(s, y) = Ψ(1 + s, y)`.
  Route: V_T is a closed subset of the compact V₁ for T ≤ 1, and the union of V₁ with
  `Ψ([1, T] × S¹_ζ × Σ)` for T ≥ 1; by the previous bullet and compactness of `[1, T₀] × S¹_ζ × Σ`,
  `Ψ*g ≥ c g_∞` on `[1, ∞) × S¹_ζ × Σ` for some c > 0, so `Ψ(t, y)` lies at distance at least
  `c^(1/2)(t − 1)` from V₁ and `Ψ([T, ∞) × S¹_ζ × Σ)` is closed in V; every compact subset of V lies in
  some V_T, whose complement `Ψ((T, ∞) × S¹_ζ × Σ)` is connected.
- Rotating `ω_J + iω_K` by a constant phase `e^(iθ)` gives again a hyperkähler K3 surface and an ACyl
  structure with the same Ψ, with Ω replaced by `e^(iθ) Ω`.

*Needs:* §§2.1 and 4.1; K3Surfaces §2.1; HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2;
CalibratedGeometry §5.3.

**Checks.**

- On the model, `ω_∞³/6 = (i/8) Ω_∞ ∧ Ω̄_∞ = dt ∧ du ∧ vol_Σ`, CalibratedGeometry's normalisation for
  n = 3: `ω_∞³ = 3 dt ∧ du ∧ ω_I² = 6 dt ∧ du ∧ vol_Σ`, and
  `Ω_∞ ∧ Ω̄_∞ = (du − i dt) ∧ (du + i dt) ∧ (ω_J² + ω_K²) = −2i dt ∧ du ∧ 4 vol_Σ`.
- `ω_∞` and `Ω_∞` are closed, since ω_I, ω_J, ω_K are closed and dt, du are exact; so the model with
  α = β = 0 is an ACyl Calabi–Yau end.
- `du − i dt = −i d(t + iu)` is of type (1, 0), so `dt ∧ du ∧ vol_Σ` is the complex orientation; the
  phase `(dt − i du)` instead would be of type (0, 1) for this complex structure.
- The orientation clause cannot be dropped. On ℝ⁴ with the standard triple, I has holomorphic
  coordinates `z₁ = x⁰ + ix¹`, `z₂ = x² + ix³`, and
  `dz₁ ∧ dz₂ = (dx⁰² − dx¹³) + i(dx⁰³ + dx¹²) = ω_J + iω_K`.
  The triple `(ω_I, ω_J, −ω_K)` satisfies the same wedge relations, with the same metric and the same
  I, but `ω_J − iω_K` is the conjugate of `dz₁ ∧ dz₂`, of type (0, 2); its `Ω_∞` has type (1, 2) and is
  no holomorphic volume form. Its seven-dimensional form
  `dθ ∧ dt ∧ du + dθ ∧ ω_I + du ∧ ω_J − dt ∧ ω_K` is, with `(e¹, e², e³) = (dθ, du, −dt)`, the form of
  the third Check of §1.4 after `t¹, t² ↦ −t¹, −t²`: B has the values +1 on the three circle and
  cylinder directions and −1 on `∂_(x⁰), …, ∂_(x³)` (times the volume form), signature (3, 4), so it is
  a G₂-form for neither orientation.
- The compactness clause does not follow from the decay. On the full cylinder `ℝ × S¹_ζ × Σ` with
  `ω_∞` and `Ω_∞`, a complete Calabi–Yau threefold, take K = ∅ and `Ψ(t, u, x) = (ψ(t), u, x)`, with ψ
  an increasing diffeomorphism of `(0, ∞)` onto ℝ equal to the identity on `[2, ∞)`. Then
  `Ψ*ω = ω_∞ + d((ψ(t) − t) du)` and `Ψ*Ω = Ω_∞ + d(−i(ψ(t) − t)(ω_J + iω_K))`, and both primitives
  vanish for t ≥ 2. But `V ∖ Ψ((1, ∞) × S¹_ζ × Σ) = (−∞, ψ(1)] × S¹_ζ × Σ` is not compact, and
  neither are the truncations that §8.4 would glue. No other Ψ helps: an ACyl Calabi–Yau threefold
  has one end (the bullet on truncations), and the full cylinder has two.

### Examples

The Calabi–Yau cylinder itself; the complements `Z ∖ S` of the building blocks of §8.1, with the
structures of CHNP15, Theorem 3.4 (cited there).

### Dependencies

§4.1 uses Tau Ceti's iterated covariant derivatives; §4.2 uses §§2.1 and 4.1, K3Surfaces §2.1,
HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 and CalibratedGeometry §5.3.

## Layer 5: G₂-structures on seven-manifolds

### 5.1 G₂-structures

A *G₂-structure* on a seven-manifold M is a smooth 3-form φ (a `TauCeti.SmoothForm` of degree 3)
whose value at every point is a G₂-form (§1.1) on the tangent space (CHNP15, Definition 2.29, for the
oriented case; Bry05, Definition 2). Prove:

- **Metric and orientation.** `x ↦ g_(φ_x)` is a smooth Riemannian metric g_φ and `x ↦ vol_(φ_x)` a
  nowhere-vanishing 7-form defining an orientation; the Hodge dual `ψ = ∗_φ φ` is smooth (§1.2).
- **Reductions.** G₂-structures correspond bijectively to reductions of the frame bundle to G₂: since
  the fibre of 3-forms that are G₂-forms is `GL(7, ℝ)/G₂` (§1.2), they are the sections of the
  associated `GL(7, ℝ)/G₂`-bundle, and reductions to a closed subgroup are such sections
  (SmoothBundlesConnections §B2.5; Bry05, Section 3.1.1).
- **Naturality and openness.** `f*φ` is a G₂-structure for every diffeomorphism f, with
  `g_(f*φ) = f* g_φ`; a 3-form φ′ with `|φ′ − φ|_(g_φ) < ε₀` everywhere is a G₂-structure (§1.2).

Cited facts, not targets: a seven-manifold admits a G₂-structure exactly when it is orientable and spin
(CHNP15, Remark 2.30); on a spin seven-manifold with a fixed metric, orientation and spin structure, the
G₂-structures with that metric and orientation that induce that spin structure correspond to the unit
sections of the rank-8 real spinor bundle up to sign, G₂ being the stabiliser in Spin(7) of a unit
spinor (CHNP15, Remark 2.30; CGN25, Section 1.1). Spin structures and spinor bundles are SpinGeometry
§§4.2 and 5.0. The spin representation of Spin(7) is real of rank 8 (CHNP15, Remark 2.30), a real form
of the complex spin representation of RepresentationTheory/SpinRepresentations Layer 4, which its §4.2
shows irreducible under the compact group Spin(7); this comparison is not used by the statements
above.

*Needs:* §§1.1–1.2; SmoothBundlesConnections §B2.5; DifferentialGeometry §§0.3 and 0.4; Tau Ceti
`TauCeti.SmoothForm`.

**Checks.**

- φ₀ on ℝ⁷, being invariant under translations, descends to the torus `T⁷ = ℝ⁷/ℤ⁷`; both are
  G₂-structures with the flat metric.
- `x₁ φ₀` on ℝ⁷ is a G₂-form where x₁ ≠ 0 and vanishes on `{x₁ = 0}`: it is not a G₂-structure on ℝ⁷,
  and on `{x₁ ≠ 0}` it is one whose orientation is the standard one on `{x₁ > 0}` and the opposite one
  on `{x₁ < 0}`.

### 5.2 Torsion-free G₂-structures

A G₂-structure φ is *torsion-free* when `∇^(g_φ) φ = 0` for the Levi-Civita connection of g_φ (CHNP15,
Definition 2.31). Prove:

- A torsion-free φ is closed and coclosed: `dφ = 0` and `d(∗_φ φ) = 0`, because d is the
  antisymmetrisation of the torsion-free ∇ and ∗_φ φ is parallel with φ.
- `λ³ φ` is torsion-free exactly when φ is, for λ > 0: `g_(λ³φ) = λ² g_φ` (§1.1) has the same
  Levi-Civita connection.
- **Calabi–Yau threefolds.** For a Calabi–Yau threefold `(V, g, J, ω, Ω)` (§2.1), `φ = dθ ∧ ω + Re Ω` on
  S¹ × V or ℝ × V is a torsion-free G₂-structure with the product metric `dθ² + g`, orientation
  `dθ ∧ ω³/6` and `∗φ = ω²/2 − dθ ∧ Im Ω` (CHNP15, eqs. (2.17)–(2.18); CGN25, eq. (8)): pointwise by
  §1.3, and parallel because dθ, ω and Ω are.

Cited facts, not targets (theorems, not part of the definition): φ is torsion-free exactly when
`dφ = 0` and `d(∗_φ φ) = 0`, the theorem of Fernández and Gray (CHNP15, Theorem 2.35; Bry05,
Proposition 2 and Remark 6); a torsion-free φ has `Ric(g_φ) = 0` (CHNP15, after Definition 2.32). That
its holonomy lies in G₂ is §6.1.

*Needs:* §§1.1, 1.3, 2.1 and 5.1; DifferentialGeometry §§0.4 and 1.1; Mathlib
`CovariantDerivative.leviCivitaConnection`.

**Checks.**

- φ₀ on ℝ⁷ is torsion-free with `g_(φ₀)` Euclidean, and its stabiliser in GL(7, ℝ) is the compact
  14-dimensional group G₂ (§1.2).
- For a Calabi–Yau threefold, `dθ ∧ ω + Re Ω` is torsion-free with the product metric; at a point with
  a unitary frame in which `Ω = dz₁ ∧ dz₂ ∧ dz₃` it is φ₀ term by term (§1.3).
- φ₀ descends to T⁷; replacing φ by `λ³ φ` scales g_φ by λ² and preserves torsion-freeness.

### 5.3 Homotopy of G₂-structures

Two G₂-structures φ, φ′ on a seven-manifold M are *homotopic* when they are joined by a path
`s ↦ φ_s`, s ∈ [0, 1], of G₂-structures that starts at φ and ends at φ′, continuous for the Fréchet
topology on smooth 3-forms of ComplexKahlerGeometry §5.3, with no torsion condition along the path;
they are *homotopic up to diffeomorphism* when φ′ is homotopic to `f*φ` for a diffeomorphism f of M
(Tau Ceti `TauCeti.Diff`; GeometricTopology §3.1) (CGN25, Introduction, the paragraph after
questions (i)–(iii)). For a spin structure P of M, replacing diffeomorphisms by the diffeomorphisms
preserving P (the underlying maps of the spin diffeomorphisms of SpinGeometry §4.5) gives homotopy
up to spin diffeomorphism, the relation of CGN25, Section 1.1. Prove:

- The three relations are equivalence relations; Diff(M) acts on homotopy classes by pullback, and
  the diffeomorphisms preserving P act on them as a subgroup.
- Homotopic G₂-structures induce the same orientation: along a path, `vol_(φ_s)` is continuous in s
  and nowhere zero.
- If f is the final map of a smooth diffeotopy `s ↦ f_s` (Tau Ceti `TauCeti.Diffeotopy`), then
  `s ↦ f_s* φ` is a homotopy from φ to `f*φ`, so homotopy up to diffeomorphism depends only on the
  class of f modulo the diffeomorphisms isotopic to the identity.

Cited fact, not a target: on a closed spin seven-manifold with a fixed spin structure and metric,
homotopy of G₂-structures is equivalent to homotopy of the corresponding nowhere-vanishing spinor
fields up to sign (CGN25, Section 1.1).

*Needs:* §5.1; ComplexKahlerGeometry §5.3; GeometricTopology §3.1; SpinGeometry §4.5 (spin
diffeomorphisms); Tau Ceti `TauCeti.Diff`, `TauCeti.Diffeotopy`.

**Checks.**

- φ is homotopic to cφ for every c > 0 through the G₂-structures `((1 − s) + sc) φ`.
- On ℝ⁷, φ₀ and `−φ₀ = (−Id)*φ₀` are both G₂-structures with opposite orientations (§1.1), so they are
  not homotopic, although they are homotopic up to diffeomorphism.
- On T⁷, the translations are isotopic to the identity and fix φ₀, consistent with the third bullet.

### Examples

φ₀ on ℝ⁷ and T⁷; `S¹ × V` for a Calabi–Yau threefold V; the closed G₂-structures of §§7.1 and 8.4.

### Dependencies

§5.1 uses §§1.1–1.2, SmoothBundlesConnections §B2.5 and DifferentialGeometry §§0.3 and 0.4; §5.2 uses
§§1.1, 1.3, 2.1 and 5.1 and DifferentialGeometry §§0.4 and 1.1; §5.3 uses
§5.1, ComplexKahlerGeometry §5.3, GeometricTopology §3.1 and, for the spin variant, SpinGeometry
§4.5.

## Layer 6: holonomy G₂ and moduli

Holonomy is the Riemannian holonomy group `Hol_x(g) ⊂ O(T_x M)` of a connected Riemannian manifold
of RiemannianGeometry §1.4: the parallel transports of the Levi-Civita connection around piecewise
C¹ loops at x, the holonomy of SmoothBundlesConnections §B5.2 for the Levi-Civita connection read on
the orthonormal frame bundle (SmoothBundlesConnections §B3.3). RiemannianGeometry §1.4 also proves
that it changes by conjugation with the base point, the frame and a diffeomorphism, that `c² g` has
the holonomy of g, and the holonomy principle: a tensor at x extends to a parallel tensor field
exactly when it is fixed by `Hol_x(g)`, and the extension is unique.

### 6.1 Metrics with holonomy G₂

Let (M, g) be a connected Riemannian seven-manifold. Its holonomy is *contained in* G₂ (respectively
*equal to* G₂) when for some point x and some linear isometry `u : ℝ⁷ → T_x M`,
`u⁻¹ Hol_x(g) u ⊆ G₂` (respectively `= G₂`); a different x or u conjugates `u⁻¹ Hol_x(g) u` in O(7). A
*G₂-holonomy metric* has holonomy equal to G₂ (CHNP15, Definition 2.32 and the remark before it).
Prove:

- The holonomy of g is contained in G₂ exactly when `g = g_φ` for a torsion-free G₂-structure φ
  (CHNP15, remark before Definition 2.32). Route: if `∇φ = 0`, parallel transport fixes φ, so
  `Hol_x(g)` lies in the stabiliser of `φ_x`, conjugate to G₂ by §1.1; conversely the G₂-form
  `(u⁻¹)*φ₀` at x is fixed by `Hol_x(g)`, extends to a parallel 3-form by the holonomy principle, and
  is a G₂-form with metric g at every point because parallel transport is a linear isometry.
- The holonomy of `f*g` is conjugate to that of g, and `c² g` has the holonomy of g.

Cited facts, not targets: on a spin seven-manifold the holonomy is contained in G₂ exactly when g
carries a nonzero parallel spinor for some spin structure, G₂ being the stabiliser of a spinor (CHNP15,
the remark after Theorem 2.35, from Remark 2.30); a fixed spin structure need not carry one, as on the
flat T⁷ with a spin structure that is non-trivial along one circle, where the holonomy is trivial and
the constant spinors change sign around that circle; a compact manifold with holonomy contained in G₂
has holonomy equal to G₂ exactly when its fundamental group is finite (CHNP15, Proposition 2.33).

*Needs:* §§1.1, 1.2, 5.1 and 5.2; RiemannianGeometry §1.4 (the Riemannian holonomy group and the
holonomy principle); SmoothBundlesConnections §§B3.3 and B5.2.

**Checks.**

- Flat ℝ⁷ and T⁷ with φ₀ are torsion-free with trivial holonomy, contained in G₂ and not equal to it,
  consistent with `π₁(T⁷) = ℤ⁷` being infinite.
- A parallel φ is fixed by parallel transport, so the holonomy lies in its stabiliser G₂: the
  holonomy principle in the direction used by the first bullet.
- For a Calabi–Yau threefold V, the holonomy of `S¹ × V` fixes `∂_θ`, so it lies in the stabiliser of a
  unit vector in G₂, which is SU(3) (§1.2, cited): contained in G₂ and not equal to it, consistent with
  `π₁(S¹ × V)` being infinite.

### 6.2 Moduli spaces of G₂-metrics

Let M be a closed seven-manifold. The smooth Riemannian metrics form an open subset of the smooth
sections of `Sym² T*M` with its Fréchet topology (ComplexKahlerGeometry §5.3), the C^∞ topology of
smooth convergence. The *moduli space of G₂-metrics* is the set of metrics with holonomy G₂ (or, as
specified, contained in G₂), with this topology, modulo pullback by Diff(M), with the quotient topology
(CGN25, Introduction, questions (i)–(iii) and the paragraph after them). Its variants are:

- for a homotopy class 𝔥 of G₂-structures (§5.3), the metrics `g_φ` with φ torsion-free in 𝔥 and
  holonomy G₂, modulo the diffeomorphisms f with `f* 𝔥 = 𝔥`;
- for a spin structure P of M, the quotient by the diffeomorphisms preserving P (the underlying maps
  of the spin diffeomorphisms of SpinGeometry §4.5) instead of Diff(M);
- the quotient by the subgroup Diff₀(M) of diffeomorphisms isotopic to the identity, the final maps
  of smooth diffeotopies (Tau Ceti `TauCeti.Diffeotopy`; a subgroup since diffeotopies compose and
  invert, `TauCeti.Diffeotopy.trans` and `TauCeti.Diffeotopy.symm`), which lies in the identity
  component of Diff(M) (GeometricTopology §3.1).

Prove: the actions are well defined and continuous; `f* g_φ = g_(f*φ)`, so the first variant is well
defined; Diff₀(M) is contained in the group of diffeomorphisms preserving P (SpinGeometry §4.5), so
the quotients by Diff₀(M), by the diffeomorphisms preserving P and by Diff(M) map onto one another
in that order. Joyce's theorem that torsion-free G₂-structures modulo diffeomorphisms isotopic to the
identity form a smooth manifold of dimension b³(M), locally modelled on H³(M; ℝ) through `φ ↦ [φ]`,
is not part of the definition.

*Needs:* §§5.3 and 6.1; ComplexKahlerGeometry §5.3; GeometricTopology §3.1; SpinGeometry §4.5 (spin
diffeomorphisms); RiemannianGeometry §1.4 (the Riemannian holonomy group); Tau Ceti `TauCeti.Diff`,
`TauCeti.Diffeotopy`.

**Checks.**

- Pullback by a diffeomorphism conjugates holonomy, so Diff(M) acts on G₂-metrics; `g ↦ c² g`
  preserves holonomy, so ℝ_(>0) acts on the moduli space.
- Diffeomorphisms isotopic to the identity preserve every spin structure, so Diff₀(M) lies in the
  group of diffeomorphisms preserving P, and the three quotients map onto one another in the
  stated order.
- The flat torus T⁷ has holonomy {1}: it lies in the variant "contained in G₂" and not in the moduli
  space of G₂-metrics.

### Examples

T⁷ in the "contained in G₂" variant; the twisted connected sums of §8.4, whose torsion-free
perturbations (cited there) have holonomy G₂.

### Dependencies

§6.1 uses §§1.1–1.2 and 5.1–5.2, RiemannianGeometry §1.4 and SmoothBundlesConnections §§B3.3 and
B5.2; §6.2 uses §§5.3 and 6.1, ComplexKahlerGeometry §5.3, GeometricTopology §3.1, RiemannianGeometry
§1.4 and SpinGeometry §4.5.

## Layer 7: hypersymplectic four-manifolds

Definite triples of 2-forms on an oriented four-dimensional space are
HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 (SZ24, Definition 2.9), with
`ω_a ∧ ω_b = 2 Q_ab μ`, and its Checks: the standard triple has Q = Id; an anti-self-dual form or a
dependent triple gives a matrix that is not positive definite; the matrix does not depend on the
volume form up to a positive factor and transforms as `Q ↦ AQAᵀ` under `ω ↦ Aω`. This layer cites
it and adds the positivity of §1.4.

### 7.1 Hypersymplectic structures

A *hypersymplectic structure* on an oriented four-manifold X is a triple `ω = (ω₁, ω₂, ω₃)` of closed
2-forms that is definite at every point (FY17, Section 1; Liu24, Sections 2.1–2.2 and Definition 2.1).
For a positive volume form μ₀, write `ω_a ∧ ω_b = 2 q_ab μ₀`, defining the positive-definite matrix q.
Prove:

- Each ω_a is symplectic.
- The pointwise metric g_ω, volume form μ_ω and normalised matrix Q of
  HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2 are smooth, with det Q = 1.
- The hyperkähler triples of K3Surfaces §2.1 and the oriented hyperkähler triples of
  HyperkahlerAndQuaternionKahlerGeometryDictionary §1.2 are hypersymplectic; the hypersymplectic
  structures whose matrix q is a positive multiple of the identity are the closed definite triples with
  normalised matrix the identity, the hyperkähler triples of SZ24, Definition 2.10, oriented or not.
- On `T³ × X` the 3-forms `dt¹²³ + Σ dtᵃ ∧ ω_a` and `dt¹²³ − Σ dtᵃ ∧ ω_a` are closed.
- If ω is positive at every point (§1.4), `φ_ω = dt¹²³ − Σ dtᵃ ∧ ω_a` is a closed G₂-structure on
  `X × T³` with metric `g_ω ⊕ Σ Q_ab dtᵃ dtᵇ` and volume form `dt¹²³ ∧ μ_ω` (FY17, Lemmas 2.2 and 2.5).
- For a constant A ∈ GL(3, ℝ), Aω is hypersymplectic, and positive when ω is and det A > 0.

*Needs:* §§1.4 and 5.1; HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.2; K3Surfaces
§2.1; DifferentialGeometry Layer 1; Tau Ceti `TauCeti.SmoothForm.IsClosed`.

**Checks.**

- Each ω_a is symplectic: `ω_a ∧ ω_a = 2 q_aa μ₀` with `q_aa > 0`, q positive definite.
- The hyperkähler triples of K3Surfaces §2.1 (`ω_I² = ω_J² = ω_K²`, pairwise wedges zero) are
  hypersymplectic, with q a positive multiple of the identity.
- In coordinates `(t¹, t², t³, x⁰, …, x³)`,
  `dt¹²³ + dt¹ ∧ (dx⁰¹ + dx²³) + dt² ∧ (dx⁰² − dx¹³) − dt³ ∧ (dx⁰³ + dx¹²)` is exactly φ₀ with
  `(e¹, …, e⁷) = (dt¹, dt², dt³, dx⁰, …, dx³)`, and `dt¹²³ + Σ dtᵃ ∧ ω_a` is closed exactly when every
  ω_a is: `d(dtᵃ ∧ ω_a) = −dtᵃ ∧ dω_a`, and the three summands are independent.

### 7.2 Torsion-free hypersymplectic structures

Let ω be a hypersymplectic structure, with q defined using a positive volume form μ₀ as in §7.1.
Put `Q = q / det(q)^(1/3)`, of determinant one and independent of μ₀, and let `(Q^(ab))` be its
inverse. ω is *torsion-free* when `d(Σ_b Q^(ab) ω_b) = 0` for each a (Liu24, Definition 2.1 and
Section 5.1, eq. (45)); equivalently, for ω positive at every point (§1.4), the 3-form
`dt¹ ∧ dt² ∧ dt³ − Σ_a ω_a ∧ dtᵃ` on `X × T³` is a torsion-free G₂-structure (a lemma; Liu24, eq. (1)
and the remark after Definition 2.1). Prove:

- Q does not depend on μ₀ or on a positive constant factor in the definition of q.
- For a positive ω, `∗_(φ_ω) φ_ω = μ_ω − Σ_(a,b,c cyclic) dtᵇ ∧ dtᶜ ∧ (Σ_d Q^(ad) ω_d)`, so φ_ω is closed
  and `d(∗_(φ_ω) φ_ω) = 0` exactly when ω is torsion-free; with the theorem of Fernández and Gray cited
  in §5.2 this is the lemma above. Route: write `ω = Aθ` at a point and use the coordinates of §1.4, in
  which `∗φ_θ = μ_θ − Σ dtᵇ ∧ dtᶜ ∧ θ_a`.

*Needs:* §§1.4, 5.2 and 7.1; HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2.

**Checks.**

- A hyperkähler triple has `ω_a ∧ ω_b = 2δ_ab vol`, so Q = Id and torsion-freeness reduces to
  `dω_a = 0`, which holds.
- Rescaling μ₀ by a positive function f rescales q by 1/f and leaves Q unchanged.
- The 3-form `dt¹²³ − Σ ω_a ∧ dtᵃ` is closed for every hypersymplectic triple, the ω_a being closed, so
  for a positive triple torsion-freeness is the remaining condition `d∗φ = 0`.
- The constant triple `(ω_I, ω_J, −ω_K)` on T⁴ with the orientation `dx⁰¹²³` is hypersymplectic and
  torsion-free (Q = Id and the forms are closed) but not positive, and its 3-form
  `dt¹²³ − Σ ω_a ∧ dtᵃ` is a G₂-form at no point (§1.4, third Check): without positivity the
  equivalence with a torsion-free G₂-structure fails.
- On ℝ⁴ the triple `(ω_I, ω_J, (1 + ½ sin x⁰) dx⁰³ + dx¹²)` is closed, positive (it is joined to the
  standard triple through definite triples), with `q = diag(1, 1, 1 + ½ sin x⁰)` for `μ₀ = dx⁰¹²³`; the first component
  of `Q⁻¹ω` is `(1 + ½ sin x⁰)^(1/3) ω_I`, whose differential is
  `(1/6)(1 + ½ sin x⁰)^(−2/3) cos x⁰ dx⁰²³ ≠ 0` where cos x⁰ ≠ 0: hypersymplectic and not torsion-free,
  so `φ_ω` is closed and not coclosed.

### Examples

Hyperkähler triples, in particular the K3 triples of K3Surfaces §2.1; constant positive triples on
ℝ⁴ and T⁴; the non-torsion-free triple of the last Check of §7.2.

### Dependencies

§7.1 uses §§1.4 and 5.1, HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.2,
K3Surfaces §2.1 and DifferentialGeometry Layer 1; §7.2 uses §§1.4, 5.2 and 7.1.

## Layer 8: twisted connected sums

### 8.1 Building blocks

A *building block* is a nonsingular projective complex threefold Z with a holomorphic map
`f : Z → ℙ¹` such that (CHNP15, Definition 3.5): the anticanonical class `c₁(Z) = −K_Z` is primitive
in `H²(Z; ℤ)`; the fibre `S = f⁻¹(∞)` is a smooth K3 surface, f is a submersion along S, and the
holomorphic line bundles `f*O(1)` and the anticanonical bundle are isomorphic (`S ∼ −K_Z`); the image N
of the restriction `H²(Z; ℤ) → H²(S; ℤ)` is primitive in `H²(S; ℤ)` (the quotient is torsion-free);
and `H³(Z; ℤ)` is torsion-free. Prove: the complement `V = Z ∖ S` has a cylindrical end
`ℝ_(>0) × S¹ × S`, diffeomorphically, from a tubular neighbourhood of S (GeometricTopology §1.5) whose
normal bundle is trivial.

Cited facts, not targets: Z is simply connected and `H^(2,0)(Z) = 0`, so N lies in the Picard lattice
of S (CHNP15, Lemma 3.6); V carries ACyl Calabi–Yau structures asymptotic to the cylinder over S with
a hyperkähler structure in the restriction of a Kähler class of Z (CHNP15, Theorem 3.4; Nor23,
Theorem 1.1).

*Needs:* ComplexComparisonPartII §§C-1.1 and C5.4; ComplexKahlerGeometry §4.1; GeometricTopology §1.5;
K3Surfaces §2.1; Mathlib `IsManifold`.

**Checks.**

- The blow-up Z of ℙ³ along the base curve C of a general pencil of quartic surfaces (C and the member
  S over ∞ smooth), with f the pencil, is a building block: the fibre S is a quartic K3 surface,
  `S ∼ −K_Z` since `−K_(ℙ³) = 4H` and the exceptional divisor E has `−K_Z = 4H − E`, the class of a
  fibre. For a pencil with singular base curve the blow-up is singular, and a pencil whose member over
  ∞ is singular has no smooth K3 fibre there.
- In that example the restriction of `−K_Z` to S is trivial: S has trivial normal bundle.

### 8.2 Polarising lattices and configurations

For an ACyl Calabi–Yau threefold V with cross-section `S¹ × Σ`, Σ a K3 surface (§4.2), the *polarising
lattice* is the image N of the restriction `H²(V; ℤ) → H²(Σ; ℤ)` along `Σ → {t₀} × {u₀} × Σ → V`, with
the restriction of the intersection form of Σ (CGN25, Definition 2.2); for a building block (Z, S) it
is the image of `H²(Z; ℤ) → H²(S; ℤ)` (CHNP15, Definition 3.5 and the remark after Lemma 3.6). Through
a marking `H²(Σ; ℤ) ≅ Λ` (K3Surfaces §2.1) N is a sublattice of the K3 lattice Λ, Tau Ceti's
`TauCeti.IntegralLattice.k3Lattice`, well defined up to O(Λ). A *configuration* of two lattices N₊, N₋
is a pair of embeddings into Λ, two pairs being equivalent when an element of O(Λ) relates them
(CGN25, Definition 2.3). Prove:

- N is an even lattice and the restriction does not depend on t₀, u₀.
- A diffeomorphism `r : Σ₊ → Σ₋` together with a marking of Σ₋ and the transported marking `r*` of Σ₊
  defines a configuration of N₊ and N₋, independent of the marking up to equivalence.

Cited facts, not targets: under the usual hypotheses, full holonomy SU(3) and V obtained from a
building block (semi-Fano building blocks among them), N is primitive of signature `(1, rk N − 1)`.
With full holonomy SU(3), N lies in `H^(1,1)(Σ)` and is non-degenerate of signature `(1, rk N − 1)`
(CGN25, discussion after Definition 2.2); for a building block, N is primitive by hypothesis (CHNP15,
Definition 3.5 (iii)).

*Needs:* §§4.2 and 8.1; K3Surfaces §2.1; Completed/IntegralLattices Layer 1;
IntegralLattices Layers 0 and 5; Tau Ceti `TauCeti.IntegralLattice.k3Lattice`,
`TauCeti.IntegralLattice.IsPrimitiveEmbedding`.

**Checks.**

- N is a sublattice of the K3 lattice `H²(Σ; ℤ) ≅ U³ ⊕ E₈(−1)²`, which is even, hence N is even.
- For the building block from ℙ³ of §8.1, H and the exceptional divisor restrict to `H|_S` and
  `C ∼ 4H|_S`, so `N = ℤ H|_S ≅ ⟨4⟩`, of signature (1, 0).
- An image of a lattice map need not be primitive (`2ℤ ⊂ ℤ`), so primitivity is a hypothesis to be
  checked, not part of the definition.

### 8.3 ϑ-hyperkähler rotations between K3 surfaces

Let `Σ₊`, `Σ₋` be hyperkähler K3 surfaces (§4.2) and ϑ ∈ ℝ. A diffeomorphism `r : Σ₊ → Σ₋` is a
*ϑ-hyperkähler rotation* when `r*ω^K₋ = −ω^K₊` and `r*(ω^I₋ + iω^J₋) = e^(iϑ)(ω^I₊ − iω^J₊)` (Nor23,
eq. (1.7) and Definition 1.8; CGN25, eq. (10)). For ϑ = π/2 this reads `r*ω^I₋ = ω^J₊`,
`r*ω^J₋ = ω^I₊`, `r*ω^K₋ = −ω^K₊`, the hyperkähler rotation of CHNP15, Definition 3.9. Prove:

- r pulls the triple of Σ₋ back to `A_ϑ` times the triple of Σ₊, with
  `A_ϑ = [[cos ϑ, sin ϑ, 0], [sin ϑ, −cos ϑ, 0], [0, 0, −1]]`, of determinant 1; so r is an isometry,
  and an isomorphism of hyperkähler surfaces from Σ₊ with its triple rotated by A_ϑ, a hyperkähler
  rotation in the sense of HyperkahlerAndQuaternionKahlerGeometryDictionary §1.3, onto Σ₋.
- `r⁻¹` is a ϑ-hyperkähler rotation from Σ₋ to Σ₊, since `A_ϑ² = Id`.
- r is a ϑ-hyperkähler rotation for the structures with ω^J, ω^K replaced by their negatives exactly
  when it is a (−ϑ)-hyperkähler rotation for the original ones (Nor23, Section 1.3).

This notion is distinct from the hyperkähler rotation of a single hyperkähler manifold in
HyperkahlerAndQuaternionKahlerGeometryDictionary §1.3, which keeps the metric of one manifold and
rotates its triple.

*Needs:* §4.2; HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.3.

**Checks.**

- ϑ = π/2: `e^(iπ/2)(ω^I₊ − iω^J₊) = ω^J₊ + iω^I₊`, giving CHNP15's relations; `A_(π/2)` swaps the first
  two forms and negates the third.
- The identity of a hyperkähler K3 surface is a ϑ-hyperkähler rotation for no ϑ: it would need
  `ω^K = −ω^K`.
- On flat ℝ⁴ with the standard triple, the linear map exchanging x¹ and x² and negating x³ pulls
  `(ω_I, ω_J, ω_K)` back to `(ω_J, ω_I, −ω_K)`: it preserves ℤ⁴ and is a π/2-hyperkähler rotation of the
  flat torus `ℝ⁴/ℤ⁴`, which is hyperkähler but not a K3 surface.

### 8.4 Twisted and extra-twisted connected sums

**Rectangular twisted connected sums.** Let V₊, V₋ be ACyl Calabi–Yau threefolds (§4.2) with K3
cross-sections Σ±, internal circles `S¹_(ζ±)`, decay primitives α±, β± and rate λ, and `r : Σ₊ → Σ₋` a
hyperkähler rotation (§8.3, ϑ = π/2). Give `V±` the external circle `S¹_(ζ∓)`, of the length of the
internal circle of the other side. On `S¹_(ζ∓) × V±`, with external coordinate θ, put
`ω_(T,±) = ω± − d(ρ(t − T + 1) α±)`, `Ω_(T,±) = Ω± − d(ρ(t − T + 1) β±)` and
`φ_(T,±) = dθ ∧ ω_(T,±) + Re Ω_(T,±)`, for a cut-off ρ equal to 0 on (−∞, 0] and 1 on [1, ∞) (CHNP15,
eqs. (3.7a)–(3.7b)). Truncate `S¹_(ζ∓) × V±` at neck length T, to `S¹_(ζ∓) × V±,(T+1)` with `V±,(T+1)`
the truncation of §4.2 at t = T + 1, a compact manifold with boundary, and glue the truncations along
their boundaries `S¹_(ζ∓) × S¹_(ζ±) × Σ±` by the map exchanging the external circle with the circle of
the cylindrical end, reversing the cylinder coordinate and acting by r on Σ: on the collars
`T < t < T + 2`, `F(θ, t, u, x) = (u, 2T + 2 − t, θ, r(x))`, which sends the external circle `S¹_(ζ₋)`
of V₊ onto the internal circle of V₋, the internal circle `S¹_(ζ₊)` of V₊ onto the external circle of
V₋, and the boundary `t = T + 1` of one side onto that of the other (the map of CHNP15, eq. (3.10);
the constant as in CGN25, Section 2.2, the identification `t₊ + t₋ = 2ℓ + 4` before eq. (15), and
eq. (16)), the gluing of GeometricTopology §1.3. The result is the closed seven-manifold `M_T` of the
*twisted connected sum*, compact as the union of the two compact pieces and without boundary because
their boundaries are glued, with the 3-form `φ_T` equal to `φ_(T,±)` on the two pieces (Kov03,
Section 4; CHNP15, after Definition 3.9). Prove:

- `F*φ_(T,−) = φ_(T,+)` on the collars, so φ_T is a well-defined closed 3-form; for T large it is a
  G₂-structure, since `φ_(T,±) − φ±` is `O(e^(−λT))` and the G₂-forms are uniformly open (§1.2); and its
  torsion is exponentially small: for every k, `d(∗_(φ_T) φ_T)` is `O(e^(−λT))` in C^k, because φ± is
  torsion-free (§5.2) and `φ ↦ ∗_φ φ` is smooth (§1.2).

**Extra-twisted connected sums.** In the extra-twisted version, finite cyclic groups `Γ± ≅ ℤ/k±` act on
V± preserving the Calabi–Yau structure, freely by rotations on the external circle, trivially on Σ±
and freely on the internal circle; the lengths ξ± > 0 of the external circles are part of the data;
the pieces are `(S¹_(ξ±) × V±)/Γ±`, truncated as above, with torus factors
`T²± = (S¹_(ζ±) × S¹_(ξ±))/Γ±`; and the gluing uses an angle ϑ ∈ (0, π), an orientation-reversing
isometry `t : T²₊ → T²₋` with `∂_(v₋) = cos ϑ ∂_(v₊) + sin ϑ ∂_(u₊)` and
`∂_(u₋) = sin ϑ ∂_(v₊) − cos ϑ ∂_(u₊)`, and a ϑ-hyperkähler rotation r, through `(−Id_ℝ) × t × r`
(Nor23, eqs. (1.4)–(1.7) and Construction 1.10; CGN25, Section 2.2, eqs. (10)–(15)). The ϑ-twisted
connected sum is the resulting closed seven-manifold with its closed G₂-structure. Prove:

- In `z = v + iu`, the asymptotic G₂-structure is
  `φ_∞ = Re(dz ∧ (ω^I − iω^J)) + dt ∧ (ω^K − (i/2) dz ∧ dz̄)` (Nor23, eq. (1.3)), and the map
  `(−Id_ℝ) × t × r`, with `t(z) = e^(iϑ) z̄`, pulls `φ_∞,₋` back to `φ_∞,₊` exactly when r is a
  ϑ-hyperkähler rotation (Nor23, Section 1.2).
- With ϑ = π/2 and trivial groups the extra-twisted sum is the rectangular one: the isometry t then
  exchanges the two circles, and it exists exactly when `ξ± = ζ∓`, the lengths of the rectangular sum.

Cited facts, not targets (theorems, not part of the definition): for T large, φ_T can be perturbed to
a torsion-free G₂-structure in its cohomology class, Kovalev's theorem (Kov03, Theorem 5.34; CHNP15,
Theorem 3.12; CGN25, Theorem 2.1; Nor23, Theorem 1.9); when V± have holonomy SU(3), the resulting
metric has holonomy G₂ (CHNP15, Proposition 2.33 and Section 3).

*Needs:* §§1.2, 4.2, 5.1, 5.2 and 8.3; GeometricTopology §1.3; K3Surfaces §5.2 (the sphere of complex
structures `aI + bJ + cK` of a K3 surface, in which the hyperkähler rotation r pulls I₋ back to J₊).

**Checks.**

- On `S¹_(ζ∓) × ℝ × S¹_(ζ±) × Σ±` with `φ = dθ ∧ ω + Re Ω`, `ω = dt ∧ du + ω^I` and
  `Ω = (du − i dt) ∧ (ω^J + iω^K)`, the map `(θ, t, u, x) ↦ (u, c − t, θ, r(x))`, for any constant c,
  pulls φ₋ back to φ₊ exactly when r is a hyperkähler rotation:
  the pullback is `dθ ∧ dt ∧ du + du ∧ r*ω^I₋ + dθ ∧ r*ω^J₋ − dt ∧ r*ω^K₋`, to be compared with
  `dθ ∧ dt ∧ du + dθ ∧ ω^I₊ + du ∧ ω^J₊ + dt ∧ ω^K₊`.
- With ϑ = π/2 and trivial cyclic groups, `t(z) = i z̄` sends `v + iu` to `u + iv`: it exchanges the
  external and internal circles, and the extra-twisted gluing map reduces to the rectangular one of
  the first Check.
- With ϑ = 0, `t(z) = z̄` and r would have to satisfy `r*ω^K₋ = −ω^K₊` and
  `r*(ω^I₋ + iω^J₋) = ω^I₊ − iω^J₊`; CGN25 (Section 2.2) excludes ϑ ∈ πℤ, the untwisted sums with
  infinite fundamental group.

### Examples

The rectangular twisted connected sums from pairs of building blocks (CHNP15, Section 3); the
extra-twisted sums with `k± ≤ 2` (Nor23); the flat π/2-rotation of §8.3's last Check.

### Dependencies

§8.1 uses ComplexComparisonPartII §§C-1.1 and C5.4, ComplexKahlerGeometry §4.1, GeometricTopology §1.5
and K3Surfaces §2.1;
§8.2 uses §§4.2 and 8.1, K3Surfaces §2.1, Completed/IntegralLattices Layer 1 and IntegralLattices
Layers 0 and 5; §8.3 uses §4.2 and
HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2 and 1.3; §8.4 uses §§1.2, 4.2, 5.1, 5.2 and
8.3, GeometricTopology §1.3 and K3Surfaces §5.2.

## Layer 9: compact irreducible holomorphic symplectic manifolds

Hyperkähler manifolds in the Riemannian sense, the four-dimensional hyperkähler triples and the
hyperkähler rotations with the twistor sphere are HyperkahlerAndQuaternionKahlerGeometryDictionary
§§1.1, 1.2 and 1.3. The facts that test them are stated there: flat ℍ^k, its lattice quotients and
products (its §1.1); the twistor sphere `aI + bJ + cK`, `a² + b² + c² = 1`, and the rotations of the
triple (its §1.3); scaling of metric and triple (its §§0.2 and 4.1); and the K3 cases (K3Surfaces
§§2.1 and 5.2). This layer cites them and defines the compact holomorphic objects.

### 9.1 Holomorphic symplectic and irreducible holomorphic symplectic manifolds

A *holomorphic symplectic manifold* `(X, σ)` is a complex manifold X with a closed holomorphic 2-form σ
that is nondegenerate at every point; its complex dimension is even, 2n. A complex manifold X is
*irreducible holomorphic symplectic* (IHS) when it is compact and admits a Kähler metric, is simply
connected, and its space of holomorphic 2-forms is spanned by a form that is nondegenerate at every
point (Huy99, 1.1; Mat99, Definition 1). Prove: an IHS manifold has `h^(2,0) = 1`, trivial canonical
bundle (σⁿ trivialises it) and `c₁(X) = 0`; `H²(X; ℤ)` is torsion-free; the holomorphic symplectic form
σ is unique up to a nonzero scalar, and `∫_X (σσ̄)ⁿ > 0`, so a unique `|λ|` makes `∫ (λσ · λ̄σ̄)ⁿ = 1`.

Cited fact, not a target: with a Ricci-flat Kähler metric, an IHS manifold is an irreducible
hyperkähler manifold with holonomy Sp(n) (Huy99, 1.2–1.3), a hyperkähler manifold in the sense of
HyperkahlerAndQuaternionKahlerGeometryDictionary §1.1.

*Needs:* ComplexKahlerGeometry §§2.5, 5.5 and 6.1; CharacteristicClasses §3.2; AlgebraicTopology §§6.1
and 6.2; Mathlib `SimplyConnectedSpace`; K3Surfaces §§1.1 and 2.1 (Kähler metrics on analytic K3
surfaces and their simple connectivity).

**Checks.**

- A K3 surface is IHS with n = 1: it admits a Kähler metric (K3Surfaces §1.1), it is simply connected
  (K3Surfaces §2.1), and its holomorphic 2-forms, the sections of `K ≅ O`, are spanned by a
  trivialising section, nondegenerate at every point; and σ = dz₁ ∧ dz₂ in local coordinates has
  `σ ∧ σ̄ = 4 dx₁ ∧ dy₁ ∧ dx₂ ∧ dy₂`, positive.
- A complex torus of dimension 2 is holomorphic symplectic, with σ = dz₁ ∧ dz₂ spanning its
  holomorphic 2-forms, but not IHS: it is not simply connected.
- The product S₁ × S₂ of two K3 surfaces is holomorphic symplectic with `σ₁ + σ₂` but not IHS:
  its holomorphic 2-forms have dimension 2.

### 9.2 The Beauville–Bogomolov–Fujiki form

Let X be IHS of complex dimension 2n and σ a holomorphic symplectic form with `∫ (σσ̄)ⁿ = 1`. For
`α ∈ H²(X; ℝ)`, represented by closed forms (ComplexKahlerGeometry §5.5), define the *Beauville form*

`f(α) = (n/2) ∫ α² (σσ̄)^(n−1) + (1 − n) (∫ α σ^(n−1) σ̄ⁿ)(∫ α σⁿ σ̄^(n−1))`

(Huy99, 1.9; DHMV24, Section 2.1). The *Beauville–Bogomolov–Fujiki form* q_X is the positive real
multiple of f whose symmetric bilinear form `q_X(α, β) = ½(q_X(α + β) − q_X(α) − q_X(β))`, the one with
`q_X(α, α) = q_X(α)`, takes integer values on `H²(X; ℤ)` and is primitive there (its values have no
common divisor greater than 1); it is positive on Kähler classes (Huy99, 1.9; DHMV24, Section 2.1).
Prove: f does not depend on the choice of the normalised σ; for `α = λσ + β + λ̄σ̄` with β of type
(1, 1), `f(α) = (n/2) ∫ (σσ̄)^(n−1) β² + λλ̄`; for the complex quadratic extension of f to `H²(X; ℂ)`,
`H^(1,1)` is f-orthogonal to `H^(2,0) ⊕ H^(0,2)` and `f(σ) = 0`; and `f(σ + σ̄) = 1`. The constant
c > 0 for which the bilinear form of `c f` is integral and primitive exists and is unique given that f
is a real multiple of an integral form: the bilinear form of f is nonzero on `H²(X; ℤ)`, which spans
`H²(X; ℝ)`, since `f(σ + σ̄) = 1`, and when the bilinear forms of `c f` and `c′ f` are both integral and
primitive, `c′/c` and `c/c′` are integers.

Cited facts, not targets: f is a positive real multiple of an integral form of signature
`(3, b₂(X) − 3)`, positive on Kähler classes, and of a form on which the decomposition of `H²(X; ℝ)` along
a Kähler class is orthogonal (Huy99, 1.9, after Beauville and Fujiki).

*Needs:* §9.1; ComplexKahlerGeometry §5.5; AlgebraicTopology §§6.1 and 6.2; K3Surfaces §2.1; Mathlib
`QuadraticForm`.

**Checks.**

- When n = 1, `f(α) = ½ ∫ α²`, and its primitive integral normalisation on a K3 surface is the cup
  product form `∫ α²`, with bilinear form `∫ αβ`, the even unimodular lattice of K3Surfaces §2.1, with
  Fujiki constant 1 (§9.4). Asking integral primitive values of the quadratic form instead would keep
  `½ ∫ α²`, which is integral because the lattice is even and takes the value 1 on `e + e′` for a
  hyperbolic plane with `e² = e′² = 0`, `e e′ = 1`; its Fujiki constant would be 2.
- Replacing σ by `e^(iθ) σ` leaves f unchanged: the two factors of the second term pick up `e^(−iθ)` and
  `e^(iθ)`, and `σσ̄` is unchanged.
- Dropping the normalisation `∫ (σσ̄)ⁿ = 1` and using 2σ multiplies the first term by `4^(n−1)` and the
  second by `4^(2n−1)`: for n ≥ 2 the unnormalised formula changes and is not even proportional to f,
  while for n = 1 the second term is absent and the first does not change.

### 9.3 Deformation equivalence and the K3^[n] type

Deformation equivalence of compact complex manifolds is that of ComplexKahlerGeometry §1.5: X and
X′ are deformation equivalent when a finite chain `X = X₀, X₁, …, X_k = X′` has consecutive members
biholomorphic to fibres of one family, a proper surjective holomorphic submersion `𝒳 → B` onto a
connected complex manifold B; fibres need not be projective. ComplexKahlerGeometry §1.5 proves that
it is an equivalence relation and preserves complex dimension. Each family is a proper surjective
smooth submersion on the underlying real manifolds, so SmoothBundlesConnections §B1.5 gives
diffeomorphisms between its fibres. Compose these with the fibre identifications along the finite
chain to obtain a diffeomorphism X ≅ X′; in particular, their Betti numbers agree.
For fibres of complex dimension one, a restricted analytic
nodal family of ComplexCurveModuli Layer 2 (its §2.3) whose fibres are all smooth, over a connected
base, is a family in this sense, while one with a nodal fibre is not a submersion at its nodes; the
comparison concerns the smooth families only. For n ≥ 1, an IHS manifold X is *of K3^[n]-type* when
it is deformation equivalent to the analytification of the Hilbert scheme `S^[n] = Hilb^n(S)` of
length-n subschemes of a projective K3 surface S (SchemeAndStackFoundations §4.14;
ComplexComparisonPartII §C-1.1) (MSYZ25, Section 0, after Conjecture 0.1, and footnote 1 of Section 1;
Cha16, Theorem 2.4 (i)).
Prove: a manifold of K3^[1]-type is a K3 surface, a compact connected
complex surface with trivial canonical bundle and `H¹(O) = 0` (K3Surfaces §1.1): σ trivialises the
canonical bundle, and `h^(0,1) = 0` since `b₁ = 0` and `b₁ = h^(1,0) + h^(0,1)` on a compact Kähler
manifold (ComplexKahlerGeometry §6.3); and every projective K3 surface S is of K3^[1]-type, since
`S^[1] = S` and S is IHS: it is compact Kähler as a closed complex submanifold of projective space
(ComplexKahlerGeometry §7.3), simply connected (K3Surfaces §2.1), and its holomorphic 2-forms, the
sections of `K_S ≅ O_S`, form the line `H⁰(S, O_S) = ℂ`, spanned by a trivialising section of the
canonical bundle, which vanishes nowhere and so is nondegenerate on a surface.

Cited facts, not targets: S^[n] is a smooth projective variety of dimension 2n, IHS for S a K3 surface
(Mat99, Example after Theorem 2; Huy99, 2.2); the lattice `H²(X; ℤ)` of K3^[n]-type with
n ≥ 2 is `Λ ⊕ ⟨2 − 2n⟩` (MSYZ25, Section 1); a complex surface is IHS exactly when it is a K3 surface,
and every K3 surface, projective or not, is deformation equivalent to a smooth quartic surface in ℙ³,
so the manifolds of K3^[1]-type are exactly the K3 surfaces (Huy99, 2.1; K3Surfaces §6.1 builds the
deformations joining every marked K3 surface to the quartic); and for every K3 surface S, projective
or not, the Douady space of zero-dimensional subspaces of S of length n, which Huy99 writes
`Hilb^n(S)` and which is a scheme when S is algebraic, is a compact connected IHS manifold of
dimension 2n (Huy99, 2.2).

*Needs:* §9.1; ComplexKahlerGeometry §1.5 (families of compact complex manifolds and deformation
equivalence); SmoothBundlesConnections §B1.5; ComplexKahlerGeometry §§6.3 and 7.3; SchemeAndStackFoundations §4.14; ComplexComparisonPartII
§C-1.1; K3Surfaces §§1.1 and 2.1; K3Surfaces §3.1 (local families of K3 surfaces, proper holomorphic
submersions and so families in the sense above).

**Checks.**

- S^[n] is of K3^[n]-type for every projective K3 surface S, through the constant family; for n = 1,
  `S^[1] = S`, so every projective K3 surface is of K3^[1]-type, and every K3 surface is by the cited
  fact.
- A manifold of K3^[n]-type has complex dimension 2n, since dimension is constant in proper submersions
  over connected bases and `dim S^[n] = 2n`; hence no manifold has two of these types, and for n ≥ 2 a
  K3 surface is not of K3^[n]-type.
- A K3 surface and a two-dimensional complex torus are not deformation equivalent, although both are
  compact Kähler surfaces with trivial canonical bundle: they are not diffeomorphic, their second
  Betti numbers being 22 (K3Surfaces §2.1) and 6.

### 9.4 The Fujiki constant

For X IHS of complex dimension 2n with Beauville–Bogomolov–Fujiki form q_X in its primitive integral
normalisation (§9.2), a real number c > 0 is *the Fujiki constant* c_X of X when `∫_X α²ⁿ = c q_X(α)ⁿ`
for all `α ∈ H²(X; ℝ)` (DHMV24, Section 2.1, eq. (3); Huy99, 1.11). The definition is this property of a
number; that such a number exists is Fujiki's relation, an input of this section (cited fact, not a
target: Huy99, 1.11, eq. (2)). It depends on the normalisation of q_X. Prove: there is at most one
Fujiki constant, because q_X is nonzero (there is α with `q_X(α) ≠ 0`), and it is rational, the quotient
of the integers `∫ α²ⁿ` and `q_X(α)ⁿ` for an integral α with `q_X(α) ≠ 0`; and for `q_X(α) = 0` the
polarisation `(2n choose n) ∫ αⁿ βⁿ = 2ⁿ c_X q_X(α, β)ⁿ` holds (DHMV24, eq. (4)), by comparing the
coefficients of tⁿ in the Fujiki relation for `tα + β`, whose right side is
`c_X (2t q_X(α, β) + q_X(β))ⁿ`.

The third Check below compares with the K3^[n]-type of §9.3; the statements of this section do not use
it.

*Needs:* §9.2.

**Checks.**

- For a K3 surface (n = 1), q_X is the intersection form and c_X = 1.
- Rescaling q_X by λ > 0 rescales c_X by `λ^(−n)`, which is why the primitive normalisation is fixed.
- For K3^[n]-type the relation of Cha16, Theorem 2.4 (iii), eq. (2.1), `(2n)! q(α)ⁿ = (n!) 2ⁿ α²ⁿ`, is
  the Fujiki relation with `c_X = (2n)!/(n! 2ⁿ)`, which is 1 for n = 1 and 3 for n = 2.

### 9.5 The Riemann–Roch polynomial

For X IHS of complex dimension 2n with Beauville–Bogomolov–Fujiki form q_X, the *Riemann–Roch
polynomial* is a polynomial `P_X(t) = Σ_(i=0)^n a_i tⁱ ∈ ℚ[t]` whose coefficients are the generalised
Fujiki constants of the Todd classes: `∫_X α²ⁱ td_(2n−2i)(X) = (2i)! a_i q_X(α)ⁱ` for all
`α ∈ H²(X; ℚ)` and every i (DHMV24, Section 2.2, eq. (6); Huy99, 1.11). The definition is this
property of the coefficients, each of which it determines, q_X being nonzero; that such coefficients
exist is Fujiki's relation for classes in the subalgebra generated by the Chern classes (Huy99, 1.11,
eq. (2); cited fact, not a target). Prove, for a Riemann–Roch polynomial P_X of X:

- **Riemann–Roch.** `χ(X, L) = P_X(q_X(c₁(L)))` for every holomorphic line bundle L, by the
  Hirzebruch–Riemann–Roch theorem of IndexTheory §7.3: `χ(X, L) = Σ_k (1/k!) ∫ c₁(L)ᵏ td_(2n−k)(X)`,
  and the odd Chern classes, hence the odd Todd classes, vanish rationally because σ identifies the
  tangent bundle with its dual. For projective X the same identity is an instance of the algebraic
  theorem of SchemeAndStackFoundations §5.8, a comparison and not the route.
- **Top coefficient.** `a_n = c_X/(2n)!` for the Fujiki constant c_X (§9.4), since `td₀ = 1` makes
  `(2n)! a_n` a Fujiki constant (DHMV24, Section 2.2 (b)).
- **Constant term.** `a₀ = ∫ td_(2n)(X) = χ(X, O_X)`.

Cited fact, not a target: `H^(0,q)(X)` is spanned by `σ̄^(q/2)` for even q ≤ 2n and vanishes for odd q,
so `χ(X, O_X) = n + 1` (DHMV24, Section 2.2 (a)).

*Needs:* §§9.2 and 9.4; IndexTheory §7.3; CharacteristicClasses §§3.2 and 6.1.

**Checks.**

- For a K3 surface (n = 1), `P_X(t) = t/2 + 2`, which is Riemann–Roch `χ(L) = L²/2 + 2`.
- `P_X(0) = χ(O_X) = n + 1`, from the cited Hodge numbers.
- For K3^[2]-type, `P_X(t) = (t/2 + 3 choose 2) = (t + 6)(t + 4)/8` (DHMV24, Theorem 1.7), whose value at
  0 is `3 = n + 1` and whose leading coefficient is `1/8 = 3/4!`, matching `c_X = 3` (§9.4). The
  hypothesis of that theorem, integral classes l, m with `∫ l⁴ = 0` and `∫ l² m² = 2`, holds for
  K3^[2]-type: take l, m spanning a hyperbolic plane of `Λ ⊕ ⟨−2⟩` (§9.3), so `q(l) = q(m) = 0` and
  `q(l, m) = 1`; the polarised Fujiki relation (DHMV24, eq. (5)) with `c_X = 3` gives `∫ l⁴ = 3 q(l)² = 0`
  and `3 ∫ l² m² = 3 (q(l) q(m) + 2 q(l, m)²) = 6`.
- The leading coefficient is `a_n = c_X/(2n)!`, with c_X the Fujiki constant, since td₀ = 1.

### 9.6 The ℓ-adic transport of the Beauville–Bogomolov–Fujiki form

Let k be a field, ℓ a prime invertible in k, k̄ an algebraic closure and X a smooth projective variety
over k. A *complex lifting datum* for X consists of a henselian discrete valuation ring R with residue
field k and fraction field K, a smooth proper scheme 𝔛 over R with an isomorphism of its special fibre
with X, a separable closure K̄ of K with an isomorphism over k of k̄ with the residue field of the
integral closure of R in K̄ (an algebraic closure of k), which makes Spec R a trait in the sense of
EtaleCohomologyFoundations' Conventions with geometric generic point `η̄ = Spec K̄` specialising to
`Spec k̄`, and a field embedding `ι : K̄ → ℂ`, such that the analytification of `𝔛 ⊗_(R,ι) ℂ` is IHS.
The *transported form* on `H²_ét(X_k̄, ℤ_ℓ(1))` is the composite of the cospecialisation map
`H²_ét(X_k̄, ℤ_ℓ(1)) → H²_ét(𝔛_η̄, ℤ_ℓ(1))` along this specialisation (EtaleCohomologyFoundations
§F.2.3), an isomorphism for the smooth proper 𝔛 by proper and smooth base change
(EtaleCohomologyFoundations §§F.2.1 and F.2.2), invariance under the extension `K̄ → ℂ` of separably
closed fields given by ι (EtaleCohomologyFoundations §F.2.2), the Artin comparison with
`H²(𝔛_ℂ^an; ℤ) ⊗ ℤ_ℓ` (ComplexComparisonPartII §C6.6) with `ℤ_ℓ(1) ≅ ℤ_ℓ` through `(e^(2πi/ℓᵐ))_m`, and
the ℤ_ℓ-linear extension of q_X. The lifting and comparison data are part of the definition; no
independence of the data is asserted here. On the étale side ∫ is the trace map
`H^(4n)_ét(X_k̄, ℤ_ℓ(2n)) → ℤ_ℓ` of the smooth proper `X_k̄` of dimension 2n, adjoint to the
smooth-purity isomorphism of EtaleCohomologyFoundations §F.6 in its adic realisation; by its
compatibility with base change it commutes with the cospecialisation map, and ComplexComparisonPartII
§C6.6 carries it, with cup products, to the trace of the complex fibre, the degree of its top-degree
classes. Prove: the transported form satisfies the Fujiki relation `∫ α²ⁿ = c q(α)ⁿ` on
`H²_ét(X_k̄, ℤ_ℓ(1))` with the Fujiki constant c of the complex fibre, since the comparisons respect
cup products and these traces.

**The instance of sheaf moduli.** For a K3 surface X over k, a polarisation H and a Mukai vector v
satisfying condition (C) of Cha16, Definition 2.3, the moduli space `M_H(v)` of H-stable sheaves is a
smooth projective variety deformation equivalent to `X^[n]` with a symplectic structure (Cha16, Theorem
2.4 (i)), and `H²(M_H(v)_k̄, ℤ_ℓ(1))` carries a canonical quadratic form with
`(2n)! q(α)ⁿ = (n!) 2ⁿ α²ⁿ` (Cha16, Theorem 2.4 (iii), eq. (2.1)); these are cited facts. For a complex
lifting datum of `M_H(v)` whose complex fibre is of K3^[n]-type (§9.3), the transported form satisfies
the same relation, the Fujiki constant of K3^[n]-type being `(2n)!/(n! 2ⁿ)` (§9.4). When k is
algebraically closed of positive characteristic, one such datum, for every embedding `ι : K̄ → ℂ`, is
the relative moduli space over a lift of X to which H and `c₁(v)` lift (Cha16, Proposition 1.5 and
the proof of Theorem 2.4); such an embedding exists exactly when k has at most the cardinality of
the continuum, as for `k = 𝔽̄_p`, since K̄ then has characteristic 0 and cardinality `|k|^ℵ₀`. Its
complex fibre is
a moduli space of stable sheaves on a projective complex K3 surface, deformation equivalent to the
Hilbert scheme of n points of that surface. For any other complex lifting datum the target above gives
the Fujiki relation with the constant of its own complex fibre, and nothing here identifies that
constant. Whether the transported form equals Charles's canonical form is the independence question
this section keeps explicit.

*Needs:* §§9.2, 9.3 and 9.4; EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2 and F.6;
ComplexComparisonPartII §C6.6; ComplexComparisonPartII §C-1.1.

**Checks.**

- For a K3 surface (n = 1), every complex lifting datum gives the ℓ-adic cup product pairing
  `H²_ét(X_k̄, ℤ_ℓ(1)) × H²_ét(X_k̄, ℤ_ℓ(1)) → H⁴_ét(X_k̄, ℤ_ℓ(2)) → ℤ_ℓ`, the last map the trace of
  EtaleCohomologyFoundations §F.6, because q_X is the cup product (§9.2) and the comparisons respect
  cup products and traces: for n = 1 the form does not depend on the datum.
- A lifting of an abelian surface whose complex fibre is a two-dimensional complex torus is not a
  complex lifting datum, the torus not being IHS (§9.1, second Check): the transport is defined only
  through IHS fibres.

### 9.7 Lagrangian fibrations

Let (X, σ) be a holomorphic symplectic manifold of complex dimension 2n, typically IHS. A *Lagrangian
fibration* is a proper surjective holomorphic map `f : X → B` with connected fibres onto a normal
complex space B of dimension n (often ℙⁿ), the normal complex spaces being those of
ComplexComparisonPartII §C-1.6, whose smooth fibres are Lagrangian: a
fibre `X_b` along which f is a submersion is a compact complex submanifold on which σ restricts to
zero (DHMV24, Section 3, opening; Mat99, Definition 2 and Theorem 2). Prove: the smooth fibres of a
Lagrangian fibration have dimension n, since there f is a submersion onto B of dimension n and
`dim X − dim B = 2n − n`; and the points of B over which f is a submersion form an open set of B.

Cited facts, not targets: the smooth fibres of a Lagrangian fibration are complex tori, abelian
varieties when X is projective (Mat01, Remark after Theorem 1, after Beauville; DHMV24, Section 3);
every fibration of a projective IHS manifold onto a normal projective base of intermediate dimension
is a Lagrangian fibration with base of dimension n (Matsushita: Mat99, Theorem 2; Mat01, Theorem 1),
and is equidimensional (Mat00, Theorem 1 and Corollary 2).

*Needs:* §9.1; ComplexComparisonPartII §C-1.6 (normal complex spaces); ComplexTori §1.1; Tau Ceti
`TauCeti.ComplexAnalyticSpace`.

**Checks.**

- An elliptic K3 surface `S → ℙ¹` is a Lagrangian fibration (n = 1): every holomorphic 2-form vanishes
  on a curve.
- For an elliptic K3 surface `S → ℙ¹`, the induced `S^[n] → Sym^n ℙ¹ = ℙⁿ` is a Lagrangian fibration of
  the Hilbert scheme (Mat99, Example after Theorem 2): over n distinct points the fibre is a product of
  n elliptic curves, on which `σ_(S^[n])` restricts to a sum of restrictions of σ_S to curves.
- The projection `S₁ × S₂ → S₁` of a product of K3 surfaces has fibres of dimension n = 2 but is not
  Lagrangian: its fibres `{s} × S₂` are symplectic surfaces, σ restricting to σ₂ ≠ 0.

### Examples

K3 surfaces; Hilbert schemes of points on projective K3 surfaces; moduli spaces of sheaves on K3
surfaces (cited); elliptic K3 surfaces and their Hilbert schemes as Lagrangian fibrations.

### Dependencies

§9.1 uses ComplexKahlerGeometry §§2.5, 5.5 and 6.1, CharacteristicClasses §3.2, AlgebraicTopology
§§6.1 and 6.2 and K3Surfaces §§1.1 and 2.1; §9.2 uses §9.1,
ComplexKahlerGeometry §5.5, AlgebraicTopology §§6.1 and 6.2 and K3Surfaces §2.1; §9.3 uses §9.1,
ComplexKahlerGeometry §§1.5, 6.3 and 7.3, SmoothBundlesConnections §B1.5,
SchemeAndStackFoundations §4.14, ComplexComparisonPartII §C-1.1 and K3Surfaces §§1.1,
2.1 and 3.1; §9.4 uses §9.2 (its third Check refers to the K3^[n]-type of §9.3);
§9.5 uses §§9.2 and 9.4, IndexTheory §7.3 and CharacteristicClasses §§3.2 and 6.1; §9.6 uses §§9.2,
9.3 and 9.4, EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2 and F.6 and ComplexComparisonPartII
§§C-1.1 and C6.6; §9.7 uses §9.1,
ComplexComparisonPartII §C-1.6 and ComplexTori §1.1.

## Downstream consumers

The following results are stated in this vocabulary, and a roadmap on any of them consumes the
sections named:

- the analytic ν̄-invariant of G₂-manifolds and the disconnected G₂ moduli spaces (CGN25, Theorems 1,
  4 and 5) use §§5.1–5.3, 6.1–6.2 and 8.2–8.4;
- the classification and uniqueness of AC Calabi–Yau manifolds (CH24, Theorems A–C) use §§2.1–2.3 and
  3.3–3.4;
- the Kähler compactification of ℂⁿ and Reeb dynamics (LZ26) use §§2.2 and 3.2;
- the compactness of hyperkähler and torsion-free hypersymplectic four-manifolds with boundary (Liu24)
  uses §§7.1–7.2;
- Riemann–Roch polynomials and the classification of hyper-Kähler fourfolds (DHMV24) use §§9.1–9.5 and
  9.7;
- the D-equivalence conjecture for K3^[n]-type (MSYZ25) uses §§9.2–9.3;
- birational boundedness and the Tate conjecture for K3 surfaces (Cha16, Section 3) use §§9.2–9.4 and
  9.6.

The hyperkähler papers SZ24, CVZ24 and KR24 use hyperkähler manifolds in the sense of
HyperkahlerAndQuaternionKahlerGeometryDictionary §1.1, which they consume directly.

## Scope and ownership

**Owned here.** The thirty-one sections above:

- G₂-forms on a seven-dimensional space with their metric and orientation (§1.1); the compact group
  G₂ and the open orbit (§1.2); the G₂-forms of the ℝ ⊕ ℂ³ splitting (§1.3); the positivity of
  definite triples and their G₂-forms (§1.4), which belongs with
  HyperkahlerAndQuaternionKahlerGeometryDictionary §0.2;
- Calabi–Yau manifolds as Kähler manifolds with a normalised holomorphic volume form (§2.1); Riemannian
  and Kähler cones (§2.2); Calabi–Yau cones (§2.3);
- AC Riemannian manifolds (§3.1), AC Kähler metrics (§3.2), AC Calabi–Yau manifolds (§3.3) and the
  Candelas–de la Ossa metrics (§3.4);
- ACyl Riemannian manifolds (§4.1) and Calabi–Yau cylinders with ACyl Calabi–Yau threefolds (§4.2);
- G₂-structures (§5.1), torsion-free G₂-structures (§5.2) and homotopy of G₂-structures (§5.3);
- metrics with holonomy G₂ (§6.1) and the moduli spaces of G₂-metrics (§6.2);
- hypersymplectic and torsion-free hypersymplectic structures (§§7.1–7.2);
- building blocks (§8.1), polarising lattices and configurations (§8.2), ϑ-hyperkähler rotations
  between K3 surfaces (§8.3), twisted and extra-twisted connected sums (§8.4);
- holomorphic symplectic and IHS manifolds (§9.1), the Beauville–Bogomolov–Fujiki form (§9.2),
  deformation equivalence classes of K3^[n]-type (§9.3), the Fujiki constant (§9.4), the
  Riemann–Roch polynomial (§9.5), the ℓ-adic transport of the form (§9.6) and Lagrangian fibrations
  (§9.7).

**Cited, not redefined.**

- Hyperkähler structures in every dimension, hyperkähler triples on four-manifolds, the twistor sphere
  and hyperkähler rotations, definite triples: HyperkahlerAndQuaternionKahlerGeometryDictionary §§0.2,
  1.1, 1.2 and 1.3; the Eguchi–Hanson space as a hyperkähler quotient: its §2.2.
- Kähler metrics, normalised holomorphic volume forms, calibrations by powers of the Kähler form:
  CalibratedGeometry §§4.3 and 5.3; Kähler metrics and ∇J = 0, Dolbeault and de Rham cohomology,
  the Fréchet topology on sections, the Hodge decomposition: ComplexKahlerGeometry §§2.5, 5.3, 5.5,
  6.1 and 6.3; closed complex submanifolds of projective space as compact Kähler manifolds: its §7.3;
  families of compact complex manifolds and deformation equivalence: ComplexKahlerGeometry §1.5.
- Warped products and their curvature: RiemannianGeometry §1.3; the Riemannian holonomy group and
  the holonomy principle: RiemannianGeometry §1.4; Euclidean cones over metric spaces:
  LengthSpacesAndPointedLimitsDictionary §3.1; asymptotically Euclidean ends: PositiveMass §0.1.
- Frame bundles and reductions, induced connections, holonomy of principal connections:
  SmoothBundlesConnections §§B2.5, B3.3 and B5.2; diffeomorphisms between fibres of proper surjective
  submersions over connected bases: its §B1.5.
- Spin structures and spinor bundles: SpinGeometry §§4.2 and 5.0; spin diffeomorphisms: SpinGeometry
  §4.5; diffeomorphism groups, gluing along boundaries and tubular neighbourhoods: GeometricTopology
  §§1.3, 1.5 and 3.1.
- Analytic K3 surfaces, hyperkähler K3 surfaces and their simple connectivity, the K3 lattice,
  families and twistor families: K3Surfaces §§1.1, 2.1, 3.1 and 5.2, and the deformations joining
  every K3 surface to the quartic behind a cited fact of §9.3: its §6.1; lattices and primitive
  embeddings: Completed/IntegralLattices Layer 1 and IntegralLattices Layers 0 and 5, with Tau Ceti.
- The resolved conifold: MinimalModelProgramDictionary §6.2.
- Hilbert schemes and the algebraic Riemann–Roch theorem: SchemeAndStackFoundations §§4.14 and 5.8;
  analytification, normal complex spaces, Chern classes of line bundles and the Artin comparison:
  ComplexComparisonPartII §§C-1.1, C-1.6, C5.4 and C6.6; Hirzebruch–Riemann–Roch on compact complex manifolds: IndexTheory §7.3;
  Chern and Todd classes: CharacteristicClasses §§3.2 and 6.1; base change, cospecialisation, adic
  coefficients and the trace of smooth purity: EtaleCohomologyFoundations §§F.2.1, F.2.2, F.2.3, F.4.2
  and F.6.

**Comparison only.** ExceptionalThetaCorrespondencesForG2 §0.1 (the split group G₂); Tau Ceti's
`TauCeti.DivisionOctonionReal` (the compact form, through the octonions) and
`TauCeti.CayleyDickson.associativeForm` (the octonionic trilinear form, on another carrier than the
coordinate φ₀ of §1.1).

**Outside this roadmap.** The existence theorems (Tian–Yau, Conlon–Hein, Joyce, Kovalev's gluing
theorem); gluing and deformation theory and Joyce's moduli theorem; the G₂-Laplacian and
hypersymplectic flows; Beauville's decomposition theorem and the global Torelli theorem; Matsushita's
theorems, which §9.7 cites. Asymptotically Euclidean ends stay in PositiveMass; four-dimensional
gravitational instantons and their model ends in HyperkahlerAndQuaternionKahlerGeometryDictionary
Layer 4; K3 surfaces in K3Surfaces; calibrations in CalibratedGeometry; the resolved conifold as a
variety in MinimalModelProgramDictionary.

## Exact supplier contracts

### From Mathlib

- `IsManifold`, `Bundle.RiemannianBundle`, `IsRiemannianManifold`: manifolds, metrics and completeness
  (Conventions, 3.1, 4.1).
- `CovariantDerivative.leviCivitaConnection`: the Levi-Civita connection (Conventions, 2.2, 5.2).
- `ContinuousAlternatingMap`, `ContinuousAlternatingMap.curryLeft`, `Matrix.detRowAlternating`:
  pointwise forms, the interior product and the elementary 3-forms (1.1).
- `Matrix.GeneralLinearGroup`, `Matrix.specialOrthogonalGroup`: GL(7, ℝ) and SO(7) (1.2).
- `SimplyConnectedSpace`: simple connectivity of IHS manifolds (9.1).
- `QuadraticForm`: the Beauville–Bogomolov–Fujiki form (9.2).

### From Tau Ceti

- `ContinuousAlternatingMap.wedge`, `Orientation.formHodgeStar` (with `Orientation.hodgeStar` on
  exterior powers), `AlternatingMap.toContinuousAlternatingMap`: wedge with the determinant
  normalisation, the pointwise Hodge star of forms, and the continuity of alternating maps on ℝ⁷
  (Conventions, 1.1).
- `TauCeti.SmoothForm.hodgeStar`: the Hodge star on manifolds (Conventions).
- `TauCeti.SmoothForm`, `TauCeti.mextDeriv`, `TauCeti.SmoothForm.IsClosed`: smooth forms, d and
  closedness (5.1, 7.1).
- `TauCeti.SmoothAlmostComplexStructure.kahlerTwoForm`: `ω(u, v) = g(Ju, v)` (Conventions, 2.1).
- `CovariantDerivative.ricciTensor`: Ricci-flatness (2.1).
- `CovariantDerivative.iteratedCovariantDerivative`, `CovariantDerivative.continuousMultilinearMap`:
  the derivatives in the decay conditions (3.1, 4.1).
- `TauCeti.Diff`: the diffeomorphism group with its weak Whitney topology (5.3, 6.2).
- `TauCeti.Diffeotopy`, `TauCeti.Diffeotopy.trans`, `TauCeti.Diffeotopy.symm`: smooth isotopies
  from the identity and the subgroup of their final maps (5.3, 6.2).
- `TauCeti.IntegralLattice.k3Lattice`, `TauCeti.IntegralLattice.IsPrimitiveEmbedding`: the K3 lattice
  and primitive embeddings (8.2).
- `TauCeti.ComplexAnalyticSpace`: complex analytic spaces, the bases of Lagrangian fibrations (9.7).
- `TauCeti.DivisionOctonionReal`, `TauCeti.CayleyDickson.associativeForm`: the real division
  octonions and the trilinear form `g(u × v, w)` of their imaginary part (comparison in 1.2).

### From TauCetiRoadmap.HyperkahlerAndQuaternionKahlerGeometryDictionary

- §0.2 (definite triples, their metric, the hyperkähler and oriented conditions): 1.4, 7.1, 7.2, 8.3.
- §1.1, §1.2 (hyperkähler structures and four-dimensional hyperkähler triples): 4.2, 7.1, 9.1.
- §1.3 (the twistor sphere and hyperkähler rotations): 8.3 (comparison), Layer 9.
- §2.2 (the Eguchi–Hanson space): Checks of 3.2.

### From TauCetiRoadmap.CalibratedGeometry

- §1.1 (comass): the comparison of 1.1, φ₀ of comass 1.
- §4.3 (Kähler metrics on complex manifolds; complex submanifolds calibrated by powers of ω): 2.1, 3.4.
- §5.3 (normalised holomorphic volume forms, parallel on Kähler manifolds): Conventions, 1.3, 2.1, 2.3,
  3.3, 4.2.

### From TauCetiRoadmap.ComplexKahlerGeometry

- §2.5 (holomorphic-form sheaves): 9.1. §4.1 (holomorphic bundles): 8.1. §5.3 (the Fréchet topology on
  smooth sections): 5.3, 6.2. §5.5 (de Rham cohomology and integration with complex coefficients): 9.1,
  9.2.
  §6.1 (Kähler metrics and ∇J = 0): 2.1, 2.2, 3.2, 9.1. §6.3 (compact Kähler Hodge decomposition,
  `b_k = Σ h^(p,k−p)`): 9.3. §7.3 (closed complex submanifolds of projective space are compact
  Kähler): 9.3.
- §1.5 (families of compact complex manifolds and deformation
  equivalence: a family is a proper surjective holomorphic submersion onto a connected complex
  manifold, and compact complex manifolds are deformation equivalent when a finite chain joins them
  through fibres of families; it is an equivalence relation and preserves complex dimension): 9.3.

### From TauCetiRoadmap.RiemannianGeometry

- §1.1 (curvature identities): 2.1. §1.3 (warped products and their curvature, constant scaling): 2.2,
  6.1.
- §1.4 (the Riemannian holonomy group and the holonomy principle: for a
  connected Riemannian manifold and x ∈ M, the group `Hol_x(g) ⊂ O(T_x M)` of Levi-Civita parallel
  transports around piecewise C¹ loops at x, the holonomy of SmoothBundlesConnections §B5.2 for the
  Levi-Civita connection on the orthonormal frame bundle; change of base point, of frame and pullback
  by a diffeomorphism conjugate it, and `Hol(c² g) = Hol(g)`; a tensor at x extends to a parallel
  tensor field exactly when it is fixed by `Hol_x(g)`, and the extension is unique): 6.1, 6.2.

### From TauCetiRoadmap.SpinGeometry

- §4.2 (spin structures) and §5.0 (real spinor bundles): the cited spinor comparisons of 5.1, 5.3, 6.1.
- §4.5 (spin diffeomorphisms: for a manifold with a metric and a spin
  structure P of its tangent bundle, an orientation-preserving diffeomorphism f preserves P when P is
  equivalent to its transport by df, after the metric-change transport of SpinGeometry §4.2, and a lift of f is
  such an equivalence; the diffeomorphisms preserving P form a subgroup containing the final maps of
  smooth diffeotopies, and the lifts of one of them form a torsor under `H⁰(M; ℤ/2)`, two on a
  connected manifold): 5.3, 6.2.

### From TauCetiRoadmap.ComplexComparisonPartII

- §C-1.1 (scheme analytification): 3.4, 8.1, 9.3, 9.6. §C5.4 (Chern classes of line bundles): 8.1.
  §C6.6 (integral Artin comparison): 9.6.
- §C-1.6 (normal complex spaces: a complex analytic space, an object
  of Tau Ceti's `TauCeti.ComplexAnalyticSpace`, is normal when all its local rings are integral
  domains integrally closed in their fields of fractions, Mathlib `IsIntegrallyClosed`; normality is
  local, normal spaces are reduced, and complex manifolds are normal): 9.7.

### From TauCetiRoadmap.SmoothBundlesConnections

- §B1.5 (Ehresmann's fibration theorem and diffeomorphisms between fibres of proper surjective smooth
  submersions over connected bases): 9.3, applied to each family in the deformation chain.
- §B2.5 (frame bundles and reductions): 5.1. §B3.3 and §B5.2 (the Levi-Civita connection on the
  frame bundle; holonomy): 6.1, beside RiemannianGeometry §1.4, which specialises them.

### From TauCetiRoadmap.DifferentialGeometry

- §0.3 (rough forms and their pullback): 5.1. §0.4 (smooth forms and their wedge products): 5.1, 5.2.
  §1.1 (the exterior derivative): 5.2. Layer 1 (the exterior derivative, its naturality, `d² = 0` and
  the Leibniz rule): 7.1.

### From Completed/IntegralLattices

- Layer 1 (lattices with forms, evenness, signature): 8.2, beside IntegralLattices Layers 0 and 5,
  the active roadmap of the same name (below).

### From Completed/HopfRinow

- Layer 3 (completeness of the Riemannian distance; closed bounded sets are compact): 3.1, 3.2.

### From TauCetiRoadmap.IntegralLattices

- Layers 0 and 5 (its Layer 0 is Tau Ceti's lattice carrier with evenness, signature and the
  isometry group, the foundation built by Completed/IntegralLattices; its Layer 5 discriminant forms
  and primitive embeddings): 8.2.

### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary

- §3.1 (the Euclidean cone over a metric space): 2.2.

### From TauCetiRoadmap.PositiveMass

- §0.1 (asymptotically Euclidean ends): 3.1, 3.2.

### From TauCetiRoadmap.MinimalModelProgramDictionary

- §6.2 (the resolved conifold): 3.4.

### From TauCetiRoadmap.K3Surfaces

- §2.1 (hyperkähler K3 surfaces, their simple connectivity and the K3 lattice), §3.1 (families), §5.2
  (twistor families): 4.2, 7.1, 8.1, 8.2, 8.4, 9.1, 9.2, 9.3. §1.1 (analytic K3 surfaces and their
  Kähler classes): 9.1, 9.3; §6.1 (the deformations joining every marked K3 surface to the quartic):
  the cited fact of 9.3.

### From TauCetiRoadmap.GeometricTopology

- §1.3 (gluing along the boundary), §1.5 (tubular neighbourhoods, through Tau Ceti's
  `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`), §3.1 (Diff(M)): 5.3, 6.2, 8.1,
  8.4.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §4.14 (Hilbert schemes): 9.3; §5.8 (Riemann–Roch, algebraic case): the comparison in 9.5.

### From TauCetiRoadmap.IndexTheory

- §7.3 (Hirzebruch–Riemann–Roch on compact complex manifolds): 9.5.

### From TauCetiRoadmap.CharacteristicClasses

- §3.2 (Chern classes), §6.1 (Todd classes): 9.1, 9.5.

### From TauCetiRoadmap.EtaleCohomologyFoundations

- §F.2.3 (the cospecialisation map), §§F.2.1, F.2.2 (proper and smooth base change, which make it an
  isomorphism for a smooth proper family, and invariance under extension of separably closed
  fields), §F.4.2 (adic realization), §F.6 (smooth purity and its trace map, compatible with base
  change, with its adic realizations): 9.6.

### From TauCetiRoadmap.ComplexTori

- §1.1 (complex tori as translation quotients): cited facts of 9.7.

### From TauCetiRoadmap.AlgebraicTopology

- §6.1 (singular cochains and cohomology, with the universal coefficient sequence) and §6.2 (cup
  products): 9.1, 9.2.

### From TauCetiRoadmap.ExceptionalThetaCorrespondencesForG2

- §0.1 (the split group G₂ as automorphisms of the split octonions): comparison in 1.2.

### From TauCetiRoadmap.RepresentationTheory.SpinRepresentations

- Layer 4 (the spin representations; its §4.2, their irreducibility under compact real spin groups):
  the comparison with the real spin representation of Spin(7) in the cited facts of 5.1.

### From TauCetiRoadmap.ComplexCurveModuli

- §2.3 (restricted analytic families of nodal curves): those whose fibres are all smooth, over a
  connected base, are families of curves in the sense of 9.3, the comparison stated there; those
  with a nodal fibre are not.

## References

Locators refer to the arXiv versions listed, whose numbering is used; CHNP15 is cited in the
numbering of arXiv v3, where the hyperkähler rotation is Definition 3.9 (CGN25 and Nor23 cite it as
Definition 3.10). CdlO90 is cited through CH13, Example 4.4, which presents its metrics.

- D. Crowley, S. Goette, J. Nordström, *An analytic invariant of G₂ manifolds*, Invent. Math. 239
  (2025); arXiv:1505.02734v5 (CGN25).
- A. Corti, M. Haskins, J. Nordström, T. Pacini, *G₂-manifolds and associative submanifolds via
  semi-Fano 3-folds*, Duke Math. J. 164 (2015); arXiv:1207.4470v3 (CHNP15).
- A. Kovalev, *Twisted connected sums and special Riemannian holonomy*, J. Reine Angew. Math. 565
  (2003); arXiv:math/0012189v4 (Kov03).
- J. Nordström, *Extra-twisted connected sum G₂-manifolds*, Ann. Global Anal. Geom. 64 (2023);
  arXiv:1809.09083v3 (Nor23).
- R. Bryant, *Some remarks on G₂-structures*, Proceedings of Gökova Geometry-Topology Conference 2005
  (2006); arXiv:math/0305124v5 (Bry05).
- R. Conlon, H.-J. Hein, *Classification of asymptotically conical Calabi–Yau manifolds*, Duke Math. J.
  173 (2024); arXiv:2201.00870v1 (CH24).
- R. Conlon, H.-J. Hein, *Asymptotically conical Calabi–Yau manifolds, I*, Duke Math. J. 162 (2013);
  arXiv:1205.6347v2 (CH13).
- C. Li, Z. Zhou, *Kähler compactification of ℂⁿ and Reeb dynamics*, Invent. Math. 243 (2026);
  arXiv:2409.10275v3 (LZ26).
- M. Haskins, H.-J. Hein, J. Nordström, *Asymptotically cylindrical Calabi–Yau manifolds*,
  J. Differential Geom. 101 (2015), 213–265; arXiv:1212.6929v4 (HHN15).
- P. Candelas, X. de la Ossa, *Comments on conifolds*, Nuclear Phys. B 342 (1990), 246–268 (CdlO90).
- H. Liu, *A compactness theorem for hyperkähler 4-manifolds with boundary*, Duke Math. J. 173 (2024);
  arXiv:2202.07151v1 (Liu24).
- J. Fine, C. Yao, *Hypersymplectic 4-manifolds, the G₂-Laplacian flow and extension assuming bounded
  scalar curvature*, Duke Math. J. 167 (2018); arXiv:1704.07620v2 (FY17).
- S. Sun, R. Zhang, *Collapsing geometry of hyperkähler 4-manifolds and applications*, Acta Math. 232
  (2024); arXiv:2108.12991v2 (SZ24).
- G. Chen, J. Viaclovsky, R. Zhang, *Torelli-type theorems for gravitational instantons with quadratic
  volume growth*, Duke Math. J. 173 (2024); arXiv:2112.07504v2 (CVZ24).
- C. Kottke, F. Rochon, *L²-cohomology of quasi-fibered boundary metrics*, Invent. Math. 236 (2024);
  arXiv:2103.16655v3 (KR24).
- D. Huybrechts, *Compact hyperkähler manifolds: basic results*, Invent. Math. 135 (1999);
  arXiv:alg-geom/9705025v1 (Huy99).
- O. Debarre, D. Huybrechts, E. Macrì, C. Voisin, *Computing Riemann–Roch polynomials and classifying
  hyper-Kähler fourfolds*, J. Amer. Math. Soc. 37 (2024); arXiv:2201.08152v3 (DHMV24).
- F. Charles, *Birational boundedness for holomorphic symplectic varieties, Zarhin's trick for K3
  surfaces, and the Tate conjecture*, Ann. of Math. 184 (2016); arXiv:1407.0592v2 (Cha16).
- D. Maulik, J. Shen, Q. Yin, R. Zhang, *The D-equivalence conjecture for hyper-Kähler varieties via
  hyperholomorphic bundles*, Invent. Math. 241 (2025); arXiv:2408.14775v5 (MSYZ25).
- D. Matsushita, *On fibre space structures of a projective irreducible symplectic manifold*, Topology
  38 (1999); arXiv:alg-geom/9709033v1 (Mat99).
- D. Matsushita, *Addendum to: On fibre space structures of a projective irreducible symplectic
  manifold*, Topology 40 (2001); arXiv:math/9903045v1 (Mat01).
- D. Matsushita, *Equidimensionality of complex Lagrangian fibrations*, Math. Res. Lett. 7 (2000);
  arXiv:math/9911166v2 (Mat00).
