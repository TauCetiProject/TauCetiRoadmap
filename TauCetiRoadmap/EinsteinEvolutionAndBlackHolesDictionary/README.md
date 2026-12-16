# Roadmap: Einstein evolution and black holes, a dictionary

**Summary.** This roadmap states the objects that research on the Einstein evolution problem and
on black holes uses to state its theorems. Each is given in the generality those theorems need,
with elementary facts and computed examples that fix every convention. The objects are:

- the Einstein–scalar field system with a potential, and the Einstein–Maxwell–scalar system with
  a cosmological constant;
- spherically symmetric spacetimes, their area radius and Hawking mass, and the reduced equations
  in double-null gauge;
- the Kerr–Newman–(anti-)de Sitter family, its Kerr-star charts, the Kerr–Schild, boosted and
  rotated Kerr families, the Reissner–Nordström–(anti-)de Sitter family and tortoise
  coordinates;
- Einstein–matter systems with their initial data, globally hyperbolic, future and maximal
  developments, characteristic data and developments, and the reduced domain of a spherically
  symmetric characteristic problem;
- conformal completions and null infinity, the affine criterion for completeness of null
  infinity, escape regions, black-hole regions, event horizons and radiation fields;
- naked singularities and weak null singularities.

Three statements show what the definitions say.

1. **Kerr–Newman–(anti-)de Sitter.** For Ξ = 1 + Λa²/3 > 0 the metric is Lorentzian with
   determinant −ρ⁴sin²θ/Ξ⁴ and solves the Einstein–Maxwell equations with cosmological constant
   Λ. The field has Gauss charge e, while e enters the metric as Ξ²e². In Kerr-star coordinates
   the metric extends analytically across every zero of Δ_r, simple or not, and each such level
   set of r is a null hypersurface.
2. **Mass in spherical symmetry.** In double-null gauge the Hawking mass is
   m = (r/2)(1 + 4Ω⁻²∂_u r ∂_v r) and does not depend on the gauge. For a spherically symmetric
   solution of the Einstein–Maxwell equations with cosmological constant Λ, without scalar field
   and with charges (e, p), the renormalised mass m + κ(e² + p²)/(4r) − Λr³/6 is locally
   constant; on Reissner–Nordström–de Sitter it equals M.
3. **Completeness of null infinity.** Along outgoing cones of Schwarzschild the ingoing null
   geodesics have affine length r₀²/(r₀ − 2M), so null infinity is complete. In Minkowski space
   minus J⁺(0), the lengths are |u₀|/2 whatever r₀, so null infinity is incomplete.

**How it sits in Tau Ceti.** Lorentzian metrics and time orientations come from Tau Ceti, and
the causal theory, null hypersurfaces and domains of dependence from LorentzianGeometry.
SemiRiemannianFoundations supplies curvature, warped products, geodesics and extensions.
Initial data and the constraint equations come from EinsteinConstraintEquations.
WaveEquationsOnLorentzianManifolds supplies the Klein–Gordon operator, the Hodge star, the Maxwell
equations and the Minkowski compactification. The roadmap proves no existence, stability or
censorship theorem. It is the vocabulary in which those results are stated.

**Layer guide.** The layers below are:

- Layer 1 defines the two Einstein–matter systems.
- Layer 2 defines spherical symmetry and the reduced equations.
- Layer 3 writes the explicit stationary families and their charts.
- Layer 4 defines data and developments, Cauchy and characteristic.
- Layer 5 defines null infinity and the black-hole notions built on it.
- Layer 6 defines naked and weak null singularities.

## Conventions

- **Spacetimes.** A spacetime is a smooth, connected, Hausdorff, second-countable manifold M
  without boundary of dimension N = n + 1 ≥ 2, with a smooth Lorentzian metric g
  (`TauCeti.Manifold.LorentzianMetric`) of signature (−, +, …, +) and a time orientation, as in
  LorentzianGeometry §3.1. Sources in signature (+, −, −, −) (Hintz 2018, Hintz–Vasy,
  Hintz 2026) are converted by g ↦ −g. This leaves the Christoffel symbols, Ric and the Einstein
  tensor unchanged, and turns −Λg into +Λg. Witness: de Sitter space of radius 1 has Ric = n g and
  satisfies G + Λg = 0 with Λ = n(n − 1)/2, so Λ = 3 for N = 4.
- **Curvature.** Ric(u, v) = tr(w ↦ R(w, u)v), R is the scalar curvature and G = Ric − ½Rg, as
  in SemiRiemannianFoundations' conventions. Witness: the round unit 2-sphere has Ric = γ.
- **Couplings.** The Einstein equations are G + Λg = κT, with units in which Newton's constant
  and the speed of light are 1 and an explicit coupling κ > 0. EinsteinConstraintEquations and
  An 2025 use κ = 1. Angelopoulos–Kehle–Unger and Hintz use κ = 2. Kommemi and Dafermos 2005 write
  G = 8πT, and Dafermos 2005 leaves T general. Kommemi divides the Maxwell stress by 4π, which is
  κ = 2 for the field F, and Kommemi's scalar field is (4π)^(−1/2) times the κ = 2 field.
  Witness: Kommemi's Raychaudhuri equation ∂_v(Ω⁻²∂_v r) = −4πrΩ⁻²(∂_vφ)² is the κ = 8π case of
  the equation (R2) of §2.2.
- **Wave operator.** WaveEquationsOnLorentzianManifolds writes
  □_g = −|det g|^(−1/2)∂_μ(|det g|^(1/2)g^(μν)∂_ν). This is minus the operator ∇^μ∇_μ used by the
  sources. So the sources' Klein–Gordon equation (∇^μ∇_μ − m²)φ = 0 is that roadmap's
  (□_g + m²)φ = 0. Below, wave equations are written with ∇^μ∇_μ. Witness: on Minkowski space
  ∇^μ∇_μ = −∂_t² + Δ, while □_g = ∂_t² − Δ.
- **Hodge star and charges.** The Hodge star is that of WaveEquationsOnLorentzianManifolds
  §1.3, α ∧ ⋆β = g⁻¹(α, β) vol_g, and the codifferential δ is the one defined there. The Gauss
  charge of a 2-form F through an oriented closed surface S is (1/4π)∫_S ⋆F, and its magnetic
  charge is (1/4π)∫_S F. Every formula involving charges names the orientation it uses. Witness:
  for −D dt² + D⁻¹dr² + r²γ oriented by dt ∧ dr ∧ vol_(S²), ⋆(dt ∧ dr) = −r² vol_(S²). So
  F = −(e/r²)dt ∧ dr has Gauss charge e.
- **Maxwell stress.** T^EM(F)_μν = F_μα F_ν^α − ¼g_μν F_αβF^αβ, as in
  WaveEquationsOnLorentzianManifolds §10.2. Its trace is (1 − N/4)F_αβF^αβ, so it is trace-free
  only for N = 4. The scalar stress with potential V is
  T^SF_V(φ) = dφ ⊗ dφ − (½g⁻¹(dφ, dφ) + V(φ))g.
- **Spheres.** S² is the unit sphere with its round metric γ (`TauCeti.sphereRoundMetric`) and
  area form vol_(S²), of total area 4π. SO(3) is `Matrix.specialOrthogonalGroup` of `Fin 3` over
  the reals, acting on S² by rotation.
- **Double-null gauge.** A double-null chart (u, v) of a 2-dimensional Lorentzian metric writes
  it as −Ω² du dv with Ω > 0 and ∂_u, ∂_v future-directed. Here du dv is the symmetric product,
  so g(∂_u, ∂_v) = −Ω²/2 and g⁻¹(du, dv) = −2/Ω². An 2025 and Luk 2012 write
  −2Ω²(du ⊗ du̲ + du̲ ⊗ du), which is the same metric with v = 4u̲ and the same Ω. Witness:
  Minkowski space with u = t − r, v = t + r has Ω = 1.
- **Kerr–Newman parameters.** The charge parameter e of §3.1 is the Gauss charge of the field.
  Hintz's Q is e. The form that writes Q² in place of Ξ²e² in Δ_r has charge parameter Q = Ξe, Ξ
  times the Gauss charge. Witness: for Λ = −3, a = ½, e = 1 one has Ξ = ¾, so Δ_r contains
  Ξ²e² = 9/16 while the field has Gauss charge 1.
- **Extensions.** An extension of a spacetime is a smooth isometric embedding into a connected
  Hausdorff manifold of the same dimension with a Lorentzian metric of a stated regularity,
  whose image is not everything, as in SemiRiemannianFoundations §2.7. That section has the
  classes C^l; §6.2 adds extensions whose metric lies in the Hölder classes C^(0,1)_loc and
  C^(1,1)_loc of SemiRiemannianFoundations §2.3. Witness: the inclusion of
  {t < x} into Minkowski space is a C^∞-extension.
- **Lean carriers.** `Suggested.lean` states the headline theorems in coordinates. A point of
  ℝ⁴ = `EuclideanSpace ℝ (Fin 4)` is (u, v, θ, φ) in spherical double-null form, (t, r, θ, φ) in
  Boyer–Lindquist form and (v, r, θ, φ_*) in Kerr-star form, with 0 < θ < π. An open subset of ℝ⁴
  is a manifold modelled on ℝ⁴ and carries Tau Ceti's nondegenerate and Lorentzian metrics, their
  Levi-Civita connections and the Ricci tensor `Ric(u, v) = tr(w ↦ R(w, u)v)` of the Curvature
  bullet. The Einstein–Maxwell equations are written in the trace form of §1.2, which needs no
  scalar curvature.

## Layer 1: Einstein–matter systems

### 1.1 The Einstein–scalar field system

Let (M, g) be a spacetime of dimension n + 1 ≥ 3, κ > 0 a coupling and V : ℝ → ℝ a smooth
potential. A pair (g, φ) with φ ∈ C^∞(M) solves the *Einstein–scalar field system* with coupling
κ and potential V (An 2025 (1.1) and §2.2 for V = 0) if

- G = κT^SF_V(φ), that is, G = κ(dφ ⊗ dφ − (½g⁻¹(dφ, dφ) + V(φ))g); and
- ∇^μ∇_μφ = V′(φ), which is □_gφ + V′(φ) = 0 in the sign of WaveEquationsOnLorentzianManifolds.

The massless system is V = 0. A constant potential V ≡ c is a cosmological constant Λ = κc with
a massless field. Prove:

- **Trace form.** The metric equation holds if and only if
  Ric = κ(dφ ⊗ dφ + (2V(φ)/(n − 1))g). Its trace is R = κ(g⁻¹(dφ, dφ) + 2(n + 1)V(φ)/(n − 1)).
- **Divergence.** ∇^μT^SF_V(φ)_μν = (∇^μ∇_μφ − V′(φ))∂_νφ. So if the metric equation holds, the
  contracted Bianchi identity (SemiRiemannianFoundations §2.5) gives the wave equation on the
  closure of the open set where dφ ≠ 0.

Route: the trace of T^SF_V(φ) is −((n − 1)/2)g⁻¹(dφ, dφ) − (n + 1)V(φ), and the trace of G is
−((n − 1)/2)R. Then Ric = G + ½Rg. For the divergence, expand ∇^μ(∂_μφ∂_νφ),
∇_ν(½g⁻¹(dφ, dφ)) = ∂^μφ∇_ν∂_μφ and ∇_ν V(φ) = V′(φ)∂_νφ.

*Needs:* SemiRiemannianFoundations §2.5; LorentzianGeometry §2.1, §3.1, §4.1;
WaveEquationsOnLorentzianManifolds §1.3 (the sign of □_g); EinsteinConstraintEquations §1.1,
§11.1 (Checks).

**Checks.**

- V = 0: R = κg⁻¹(dφ, dφ) and the metric equation is Ric = κ dφ ⊗ dφ.
- Scaling: for c ≠ 0, (g, φ) solves the system with (κ, V) if and only if (g, cφ) solves it with
  (κ/c², V_c), V_c(s) = c²V(s/c). Indeed T^SF_(V_c)(cφ) = c²T^SF_V(φ) and V_c′(cφ) = cV′(φ).
- Constant fields: φ ≡ φ₀ solves the wave equation only if V′(φ₀) = 0, and then the metric
  equation is G + κV(φ₀)g = 0, the vacuum equation of SemiRiemannianFoundations §2.5 with
  Λ = κV(φ₀). For V(s) = s² the constant φ₀ = 1 solves nothing (V′(1) = 2). A definition without
  the wave equation would accept it with Λ = κ.
- Induced sources: let κ = 1, n ≥ 3, and let Σ be a spacelike hypersurface with future unit
  normal ν, Ψ = φ|_Σ and π = ν(φ). Then g⁻¹(dφ, dφ) = −π² + |dΨ|², and the normal–normal and
  normal–tangential components of T^SF_V(φ) are μ = ½(π² + |dΨ|²) + V(Ψ) and J = π dΨ. These are
  the sources of EinsteinConstraintEquations §11.1, with the sign of k and of J used in its §1.1.
- In spherical symmetry the vv-component is ∂_v(Ω⁻²∂_v r) = −(κ/2)rΩ⁻²(∂_vφ)², the equation (R2)
  of §2.2 below.

### 1.2 The Einstein–Maxwell–scalar system

Let (M, g) be a spacetime of dimension n + 1 ≥ 3, κ > 0, Λ ∈ ℝ and V a smooth potential. A
triple (g, F, φ), with F a 2-form and φ a function, solves the *Einstein–Maxwell–scalar system*
with parameters (κ, Λ, V) if:

- G + Λg = κ(T^EM(F) + T^SF_V(φ));
- dF = 0 and δF = 0, Maxwell's equations without current in the local form of
  WaveEquationsOnLorentzianManifolds §10.4, on a spacetime that need not be globally hyperbolic;
- ∇^μ∇_μφ = V′(φ).

The scalar field is neutral: it does not couple to F. The system of Angelopoulos–Kehle–Unger is
(κ, Λ, V) = (2, 0, 0), the Einstein–Maxwell–Λ system of Hintz is (2, Λ, ·) with φ = 0, and the
system of Kommemi with a real field and charge coupling 0 is (2, 0, V) with V(s) = ½m²s², m² ∈ ℝ
his mass parameter, after the rescaling of the Conventions; it is (2, 0, 0) when m² = 0.

At a point, with G the metric and F̂ = G⁻¹ ∘ F the endomorphism with G(F̂v, w) = F(v, w), the
Maxwell stress is `maxwellStress`: T^EM(F)(v, w) = F(v, F̂w) + ¼ tr(F̂²) G(v, w), since
F_vαF_w^α = F(v, F̂w) and F_αβF^αβ = −tr(F̂²). In linear coordinates the field of a potential A
is `fieldStrength`, F(v, w) = DA(v)(w) − DA(w)(v), the exterior derivative of Mathlib's
`extDeriv` evaluated on (v, w). For a connection ∇ and a nondegenerate metric g, the divergence
(div F)(w) = ∇^μF_μw is `metricDivergence`. On 2-forms (δF)_ν = −∇^μF_μν, as in the introduction
to Layer 10 of WaveEquationsOnLorentzianManifolds, so δF = −div F, and for F = dA Maxwell's
equations without current reduce to div F = 0. Prove:

- **Trace form in dimension 4.** For N = 4, T^EM(F) is trace-free, R = κg⁻¹(dφ, dφ) + 4(κV(φ) + Λ),
  and the metric equation is Ric = κ(T^EM(F) + dφ ⊗ dφ) + (Λ + κV(φ))g.
- **Consistency.** If dF = 0 and δF = 0, then T^EM(F) is divergence-free
  (WaveEquationsOnLorentzianManifolds §10.4), so the metric equation and the contracted Bianchi
  identity give the scalar wave equation where dφ ≠ 0, as in §1.1.
- **Spherical fields.** On a warped product Q × S² with metric −Ω² du dv + r²γ, oriented by
  du ∧ dv ∧ vol_(S²), every SO(3)-invariant 2-form is f du ∧ dv + q vol_(S²) with f, q functions
  on Q. It satisfies Maxwell's equations if and only if q is a constant p and r²Ω⁻²f is a
  constant −e/2, that is,
  F = −(Ω²e/(2r²)) du ∧ dv + p vol_(S²). Then ⋆F = e vol_(S²) + (pΩ²/(2r²)) du ∧ dv, so every
  symmetry sphere has Gauss charge e and magnetic charge p. In the coordinates (u, v, θ, φ), with
  vol_(S²) = sinθ dθ ∧ dφ, this field is `sphericalMaxwellField`.

Route: tr T^EM(F) = (1 − N/4)F_αβF^αβ, and the trace computation of §1.1 with Λ. For spherical
fields, ⋆(du ∧ dv) = −(2r²/Ω²)vol_(S²) and ⋆vol_(S²) = (Ω²/(2r²))du ∧ dv. The form
d(f du ∧ dv) vanishes because df lies in the span of du and dv, and d(q vol_(S²)) = dq ∧ vol_(S²).

*Needs:* §1.1; WaveEquationsOnLorentzianManifolds §1.3 (Hodge star, codifferential), §10.2,
§10.4; SemiRiemannianFoundations §2.5, §2.6; EinsteinConstraintEquations §11.3 (Checks).

**Checks.**

- N = 4 with (κ, Λ, V) = (2, 0, 0): R = 2g⁻¹(dφ, dφ) and Ric = 2(dφ ⊗ dφ + T^EM(F)).
- Stress sign: on ℝ^(1,1) take F = E dt ∧ dx. Then F̂ has entries F̂^x_t = F̂^t_x = E, so
  tr(F̂²) = 2E² and F_αβF^αβ = −2E², and T^EM(F)(∂_t, ∂_t) = E² − ½E² = ½E², the energy density.
  The opposite sign in front of ¼G(v, w)F_αβF^αβ would give 3E²/2, and a stress without the
  trace term would give E².
- F = 0 gives §1.1 with the potential V + Λ/κ.
- Dimension: on Minkowski space ℝ^(1,2), F = dt ∧ dx has F_αβF^αβ = −2 and
  tr T^EM(F) = ¼ · (−2) = −½ ≠ 0, so the dimension-4 trace form fails for N = 3.
- Spherical field: T^EM_uu = T^EM_vv = 0, T^EM_uv = Ω²(e² + p²)/(4r⁴),
  T^EM_AB = ((e² + p²)/(2r²))γ_AB and F_αβF^αβ = 2(p² − e²)/r⁴. The trace is
  2g^(uv)T^EM_uv + r⁻²γ^(AB)T^EM_AB = −(e² + p²)/r⁴ + (e² + p²)/r⁴ = 0.
- Because T^EM_uu = 0, the uu- and vv-components in spherical symmetry are the Raychaudhuri
  equations (R1), (R2) of §2.2 below, with no electromagnetic term.
- Charge signs: Kommemi's electric charge Q_e = 2r²Ω⁻²F_uv (his (16)) is −e for the spherical
  field above, while his magnetic charge Q_m, defined by F_θφ = Q_m sinθ, is p. The field (2.3) of
  Angelopoulos–Kehle–Unger is the one above with p = 0, and their (2.4) recovers e as its Gauss
  charge for the orientation du ∧ dv ∧ dθ ∧ dφ, so their e is the e here. The metric equations see
  only e² + p², so the sign matters only when charges are compared.
- Induced sources: let N = 4 and κ = 1 (rescale F ↦ √2F, φ ↦ √2φ, V ↦ 2V(·/√2) from κ = 2). On a
  spacelike hypersurface Σ with future unit normal ν, put E = ι*(ι_νF) and let B_m be the vector
  field with ι_(B_m)vol_Σ = ι*F. Then T^EM(ν, ν) = ½(|E|² + |B_m|²) and
  T^EM(ν, X) = (E × B_m)^♭(X) for X tangent to Σ. With the scalar part of §1.1, the sources are
  those of EinsteinConstraintEquations §11.3 plus those of its §11.1. The cross product and vol_Σ
  change sign together with the orientation of Σ, so J does not depend on it.

### Examples

The massless Einstein–scalar field; constant fields with V′(φ₀) = 0 (Λ-vacuum); the
spherically symmetric Maxwell field with electric and magnetic charge. The explicit solutions
are in Layer 3.

### Dependencies

SemiRiemannianFoundations §2.5–§2.6; LorentzianGeometry §2.1, §3.1, §4.1;
WaveEquationsOnLorentzianManifolds §1.3, §10.2, §10.4; EinsteinConstraintEquations §1.1, §11.1,
§11.3; Tau Ceti `CovariantDerivative.derivBilinearTensor`; Mathlib `extDeriv`.

## Layer 2: spherical symmetry

### 2.1 Spherically symmetric spacetimes

A *spherically symmetric spacetime* is a spacetime (M, g) of dimension 4 with a smooth nontrivial
action of SO(3) by isometries such that every orbit is either a point or a spacelike embedded
2-sphere whose induced metric is r²γ for some r > 0. Since SO(3) is simple, a nontrivial action is
effective. The *centre* Γ is the set of fixed points. The *area
radius* is r(p) = (Area(SO(3)·p)/4π)^(1/2), with r = 0 on Γ. On M ∖ Γ the *Hawking mass* is
m = (r/2)(1 − g⁻¹(dr, dr)). A *spherically symmetric solution* of §1.1 or §1.2 is one whose
fields are SO(3)-invariant. For a solution of §1.2 with charges (e, p) (the Prove list of §1.2)
the *renormalised mass* is ϖ = m + κ(e² + p²)/(4r), and with a cosmological constant the
*Λ-renormalised mass* is ϖ_Λ = ϖ − Λr³/6. In `Suggested.lean`, for a metric and a function r
written in linear coordinates, m is `hawkingMass` and ϖ_Λ is `renormalisedMass`. Prove:

- **Orientation.** SO(3) is connected, so it preserves the time orientation.
- **Isotropy.** Off the centre every isotropy group is conjugate to SO(2), and it acts trivially on
  the normal plane N_p = (T_p(SO(3)·p))^⊥, which is timelike.
- **Local warped product.** Q = (M ∖ Γ)/SO(3) is a smooth 2-manifold with a unique Lorentzian
  metric g_Q making the projection π a semi-Riemannian submersion on the normal planes. r is
  smooth on M ∖ Γ and descends to Q. Over every contractible open W ⊆ Q, π⁻¹(W) is
  SO(3)-equivariantly isometric to the warped product W × S² with metric g_Q + r²γ of
  SemiRiemannianFoundations §2.6. Q inherits the time orientation.
- **Mass in the quotient.** m = (r/2)(1 − g_Q⁻¹(dr, dr)), and m depends only on the point of Q.
- **Centre.** At each p ∈ Γ the isotropy representation A ↦ dA_p of SO(3) on T_pM fixes the
  vectors of a timelike line and no others, and acts on the orthogonal complement of that line, a
  spacelike 3-space, as its full rotation group. Hence Γ is closed and, when nonempty, an embedded
  totally geodesic submanifold of dimension 1 (codimension 3), each of whose components is the
  image of a timelike geodesic. The area radius r is continuous on M. The orbit space M/SO(3) is a
  Hausdorff topological 2-manifold with boundary, with interior Q and boundary the image of Γ.

Route: a 2-dimensional orbit SO(3)/H that is a sphere has H closed, 1-dimensional and connected,
hence conjugate to SO(2). The image of H in the isometries of the Lorentzian plane N_p is
compact and connected. The compact subgroups of O(1, 1) are finite, so the image is trivial. The
fixed-point component F_p of H through p is totally geodesic, since isometries preserve the
Levi-Civita connection and so map geodesics to geodesics (SemiRiemannianFoundations §2.4, §3.3),
and its tangent space is N_p. The map
F_p × SO(3)/H → M, (q, AH) ↦ A·q, is well defined because H fixes F_p pointwise. It is
equivariant, its differential is an isomorphism, and it pulls g back to g_(F_p) + r²γ, because
N ⊥ orbits and the orbits are round. Over a contractible base the S²-bundle with structure group
SO(3) is trivial.

For the centre: isometries commute with the exponential map (SemiRiemannianFoundations §2.4,
§3.3), so an isometry that fixes p with differential the identity there is the identity on a
normal neighbourhood of p (SemiRiemannianFoundations §3.4). The set where it agrees with the
identity to first order is therefore open; it is closed, and M is connected, so the isometry is
the identity. For p ∈ Γ the isotropy representation is thus nontrivial, and injective because
SO(3) is simple. Its image is compact, connected and orthochronous (Orientation), so it fixes the
average e over SO(3) of a future timelike vector, which is future timelike because the future cone
is open and convex (LorentzianGeometry §1.2 (a)). It preserves e^⊥, which is spacelike
(LorentzianGeometry §1.2 (c)), and acts there by an injective homomorphism into SO(e^⊥). An
injective homomorphism between Lie groups of the same dimension has open image, so the image is
all of SO(e^⊥), which fixes no nonzero vector of e^⊥. On a small ball about 0 in T_pM for the
invariant norm (s² + |x|²)^(1/2) of se + x, x ∈ e^⊥, exp_p is an equivariant diffeomorphism onto
its image. The fixed points in that image are the images of the points of ℝe, and the orbit of
exp_p(se + x) is the image of the sphere of radius |x| in se + e^⊥, of area at most a constant
times |x|², so r → 0 at Γ; off Γ, r is smooth by the Local warped product. Through (s, |x|) the
quotient of the ball is an open subset of the half-plane {(s, ρ) : ρ ≥ 0}. The orbit space is
Hausdorff because SO(3) is compact.

*Needs:* §1.2 (charges); LorentzianGeometry §1.2, §2.1–§2.2, §3.1; SemiRiemannianFoundations
§2.4, §2.6, §3.2–§3.4; Tau Ceti `TauCeti.sphereRoundMetric`; Mathlib
`Matrix.specialOrthogonalGroup`, `MulAction`.

**Checks.**

- Minkowski space ℝ^(1,3) with rotations of the spatial factor: Γ = {x = 0}, r = |x|,
  g⁻¹(dr, dr) = 1 and m = 0.
- The Schwarzschild exterior of LorentzianGeometry §2.2 with mass M > 0: the spheres {t, r fixed}
  have area 4πr², g⁻¹(dr, dr) = 1 − 2M/r, and m ≡ M.
- De Sitter static patch −(1 − r²)dt² + (1 − r²)⁻¹dr² + r²γ, r < 1 (Λ = 3): m = r³/2 and
  ϖ_Λ = m − Λr³/6 = 0.
- Reissner–Nordström, −D dt² + D⁻¹dr² + r²γ with D = 1 − 2M/r + e²/r² and the field of charges
  (e, 0): g⁻¹(dr, dr) = D, m = M − e²/(2r) and ϖ ≡ M for κ = 2.
- Product form: M = Q × S² with g = g_Q + r²γ, r > 0, and SO(3) acting on S², is spherically
  symmetric with Γ = ∅ and quotient Q. This is the setting of Angelopoulos–Kehle–Unger §2.1.1.
- Real projective orbits are excluded. SO(3) acts isometrically on the flat spacetime
  ℝ × (ℝ³ ∖ {0})/{±1}, with orbits ℝP² of area 2π|x|². A definition asking only for
  2-dimensional orbits would accept it, with r = |x|/√2, g⁻¹(dr, dr) = ½ and m = r/4 ≠ 0 on a
  flat spacetime.
- The trivial action is excluded. The trivial action of SO(3) on Minkowski space has only point
  orbits. A definition without "nontrivial" would accept it, with Γ = M of codimension 0, r ≡ 0 and
  Q = ∅, so U = ∅ and ℐ⁺_Q = ∅ in §5.1 below, and form (d) of §5.3 below would give E = ∅ and the
  black-hole region B = M.
- Centre in Minkowski space: at (t, 0) the isotropy representation is R ↦ 1 ⊕ R on ℝ ⊕ ℝ³, fixing
  ∂_t, which is timelike. Γ is the t-axis, a timelike geodesic, and M/SO(3) is the half-plane
  {(t, |x|)} with boundary Γ.
- Global de Sitter space ℝ ×_(cosh) S³ (LorentzianGeometry §2.2),
  −dt² + cosh²t(dχ² + sin²χ γ), with SO(3) rotating S³ about the axis through two antipodal
  points: Γ = {χ = 0} ∪ {χ = π} has two components, each a timelike geodesic, and M/SO(3) is the
  strip ℝ × [0, π] with two boundary lines. Here r = cosh t sin χ, g⁻¹(dr, dr) =
  −sinh²t sin²χ + cos²χ = 1 − r², and m = r³/2, as on the static patch.

### 2.2 Spherical double-null gauge and the reduced equations

Let (M, g) be spherically symmetric and W ⊆ Q open. A *double-null chart* on W is a chart (u, v)
of W in which g_Q = −Ω² du dv (Conventions), so that g = −Ω² du dv + r²γ on π⁻¹(W). The level
sets of u and of v are SO(3)-invariant null hypersurfaces, and (u, v) is a double null foliation
in the sense of LorentzianGeometry §4.2: g⁻¹(du, du) = g⁻¹(dv, dv) = 0 and
g⁻¹(du, dv) = −2/Ω² < 0. Prove:

- **Existence and gauge.** Every point of Q has a double-null chart. If (u, v) is a double-null
  chart on W and (u, v)(W) is a product of intervals, the double-null charts on W are
  (f(u), h(v)) and (h(v), f(u)) with f′ > 0 and h′ > 0, and in both cases
  Ω̃² = Ω²/(f′(u)h′(v)).
- **Hawking mass.** m = (r/2)(1 + 4Ω⁻²∂_u r ∂_v r), which is invariant under the gauge changes
  (An 2025 §2.3).
- **Reduced equations.** Let F = −(Ω²e/(2r²)) du ∧ dv + p vol_(S²) with e, p ∈ ℝ, and let φ be a
  function on W. Then (g, F, φ) solves §1.2 with parameters (κ, Λ, V) on π⁻¹(W) if and only if
  (Angelopoulos–Kehle–Unger (2.13)–(2.17); Kommemi 2013 (18)–(27); Dafermos 2005 §1.2 gives
  (R1)–(R2) as its (1)–(2) for a general T):
  - (R1) ∂_u(Ω⁻²∂_u r) = −(κ/2)rΩ⁻²(∂_uφ)²;
  - (R2) ∂_v(Ω⁻²∂_v r) = −(κ/2)rΩ⁻²(∂_vφ)²;
  - (R3) ∂_u∂_v r = (Ω²/(4r))(κ(e² + p²)/(2r²) + (Λ + κV(φ))r² − 2m/r);
  - (R4) ∂_u∂_v log Ω² = −κ∂_uφ ∂_vφ − κΩ²(e² + p²)/(2r⁴) + Ω²m/r³;
  - (R5) ∂_u∂_v(rφ) = φ ∂_u∂_v r − (Ω²r/4)V′(φ).

  The case F = 0 (e = p = 0) is the reduction of §1.1.
- **Mass equations.** For solutions,
  ∂_v ϖ_Λ = −κr²Ω⁻²∂_u r (∂_vφ)² + (κ/2)V(φ)r²∂_v r, and the same with u and v exchanged
  (compare Dafermos 2005 §1.2 (3)–(4), the equations for m with a general T). In particular, if
  φ = 0 and V = 0, so that (g, F) solves the Einstein–Maxwell equations with cosmological
  constant Λ, then ϖ_Λ is locally constant on W. In `Suggested.lean` the metric
  −Ω² du dv + r²(dθ² + sin²θ dφ²) in the coordinates (u, v, θ, φ) is `sphericalDoubleNullMetric`,
  and this statement, with the trace form Ric = Λg + κT^EM(F) of §1.2 as hypothesis on an open set
  where 0 < θ < π, Ω² > 0 and r > 0, is `hasFDerivAt_renormalisedMass`; it uses no sign of κ and
  holds for every real κ.

Route: the nonzero Ricci components of −Ω² du dv + r²γ are
Ric_uu = −(2/r)Ω²∂_u(Ω⁻²∂_u r), Ric_vv = −(2/r)Ω²∂_v(Ω⁻²∂_v r),
Ric_uv = −∂_u∂_v log Ω² − (2/r)∂_u∂_v r and
Ric_AB = (1 + 4rΩ⁻²∂_u∂_v r + 4Ω⁻²∂_u r ∂_v r)γ_AB. Compare them with the trace form of §1.2 and the
spherical stress of its Checks. The uA-components and the trace-free AB-components vanish on
both sides by symmetry. The scalar wave operator is
∇^μ∇_μφ = −(4/(rΩ²))(∂_u∂_v(rφ) − φ∂_u∂_v r). The mass equations follow by differentiating m and
substituting (R2) and (R3).

*Needs:* §1.1, §1.2, §2.1; LorentzianGeometry §4.2, §8.2; SemiRiemannianFoundations §2.6; Tau Ceti
`CovariantDerivative.ricciTensor`; Mathlib `HasFDerivAt`.

**Checks.**

- Gauge: under (f(u), h(v)), Ω⁻² gains the factor f′h′ while ∂_u r ∂_v r loses it, so m is
  unchanged. If Ω² were multiplied by f′h′ instead, m would change.
- Minkowski space: u = t − r, v = t + r, Ω = 1, r = (v − u)/2, ∂_u∂_v r = 0 and
  m = (r/2)(1 + 4(−½)(½)) = 0.
- The Schwarzschild exterior, D = 1 − 2M/r on r > 2M, in the chart u = t − r_*, v = t + r_* with
  dr_*/dr = 1/D: Ω² = D and ∂_v r = −∂_u r = D/2. Then m = M, ∂_u∂_v r = −DM/(2r²), which is (R3),
  and ∂_u∂_v log D = DM/r³, which is (R4).
- Raychaudhuri: L = Ω⁻²∂_v is an affinely parametrised null geodesic field, the spheres have
  expansion θ = 2Ω⁻²∂_v r/r along it and no shear, and L(θ) = −θ²/2 − Ric(L, L). This is
  LorentzianGeometry §8.2 for null congruences in dimension 4, and with Ric(L, L) = κΩ⁻⁴(∂_vφ)²
  it is (R2).
- Reissner–Nordström–de Sitter, D = 1 − 2M/r + e²/r² − Λr²/3 in the same kind of chart on an
  interval where D > 0, with κ = 2 and p = 0: m = M − e²/(2r) + Λr³/6, and with φ = 0 the mass
  equations give ϖ_Λ ≡ M.

### Examples

Minkowski space with its rotations; the Schwarzschild exterior; the de Sitter static patch;
products Q × S² as in Angelopoulos–Kehle–Unger.

### Dependencies

§1.1–§1.2; LorentzianGeometry §1.2, §2.1–§2.2, §3.1, §4.2, §8.2; SemiRiemannianFoundations §2.4,
§2.6, §3.2–§3.4; Tau Ceti `TauCeti.sphereRoundMetric`, `CovariantDerivative.ricciTensor`; Mathlib
`Matrix.specialOrthogonalGroup`, `HasFDerivAt`.

## Layer 3: explicit stationary families

Throughout this layer (θ, φ) are spherical coordinates on S², and charts with θ ∈ {0, π} are
completed by the polar-regular coordinates (sinθ cos φ, sinθ sin φ) near each pole.

### 3.1 Kerr–Newman–(anti-)de Sitter metrics in Boyer–Lindquist form

Let (M, a, e, Λ) ∈ ℝ⁴ with Ξ = 1 + Λa²/3 > 0, and put

- ρ² = r² + a²cos²θ, Δ_θ = 1 + (Λa²/3)cos²θ;
- Δ_r = (r² + a²)(1 − Λr²/3) − 2Mr + Ξ²e²;
- α = dt − a sin²θ dφ and β = a dt − (r² + a²)dφ.

On the open set {ρ²Δ_r ≠ 0} of ℝ_t × ℝ_r × S², the *Kerr–Newman–(anti-)de Sitter metric* and its
potential are

g = −(Δ_r/(Ξ²ρ²))α² + (ρ²/Δ_r)dr² + (ρ²/Δ_θ)dθ² + (Δ_θ sin²θ/(Ξ²ρ²))β², A = −(er/ρ²)α,

and F = dA. A *Boyer–Lindquist block* is a connected component of {ρ²Δ_r ≠ 0}. Kerr–Newman is
Λ = 0, Kerr–(anti-)de Sitter is e = 0, and Kerr is e = Λ = 0. In `Suggested.lean` the functions
Ξ, ρ², Δ_r and Δ_θ are `knadsXi`, `knadsRhoSq`, `knadsDeltaR` and `knadsDeltaTheta`, the covectors
α and β are `knadsAlpha` and `knadsBeta`, the metric in the coordinates (t, r, θ, φ) is
`knadsMetric` and the potential is `knadsPotential`. Prove:

- **Lorentzian.** Δ_θ ≥ min(1, Ξ) > 0. In the coframe (α, dr, dθ, β) the metric is diagonal with
  entries −Δ_r/(Ξ²ρ²), ρ²/Δ_r, ρ²/Δ_θ, Δ_θ sin²θ/(Ξ²ρ²), so it has exactly one negative entry
  whatever the sign of Δ_r. Since α ∧ β = −ρ² dt ∧ dφ, det g = −ρ⁴sin²θ/Ξ⁴ in the coordinates
  (t, r, θ, φ) (`det_knadsMetric`). On every open subset of {0 < θ < π, ρ²Δ_r ≠ 0} ⊂ ℝ⁴ the
  coordinate expression is an analytic Lorentzian metric (`exists_lorentzianMetric_knadsMetric`).
- **Axis.** The metric and A extend analytically across θ ∈ {0, π} in the polar-regular chart,
  with φ of period 2π. Near θ = 0 the (θ, φ)-part at fixed (t, r) tends to
  ((r² + a²)/Ξ)(dθ² + θ²dφ²).
- **Field equations.** On every open subset of {0 < θ < π, ρ²Δ_r ≠ 0} ⊂ ℝ⁴, with g and its
  Levi-Civita connection, F = dA satisfies Ric = Λg + 2T^EM(F) and div F = 0, the trace form of
  §1.2 for (κ, Λ, V) = (2, Λ, 0) (`knadsMetric_einsteinMaxwell`). With the Axis bullet and
  continuity, (g, F, 0) solves the Einstein–Maxwell–scalar system of §1.2 with
  (κ, Λ, V) = (2, Λ, 0) on every block.
- **Radial gradient.** g⁻¹(dr, dr) = Δ_r/ρ².
- **Charges.** With the spacetime oriented by dt ∧ dr ∧ dθ ∧ dφ on every block, whatever the signs
  of Δ_r and r, every sphere {t, r fixed} in a block, oriented by dθ ∧ dφ, has Gauss charge e and
  magnetic charge 0.
- **Time orientation.** On a block with Δ_r > 0, the field (r² + a²)∂_t + a∂_φ has α-component
  ρ² and β-component 0, so it is timelike with g-length −Δ_rρ²/Ξ². Such blocks are time-oriented
  by it. Blocks with Δ_r < 0 are time-oriented in §3.2 below, through the Kerr-star charts.
- **Sense of rotation.** (t, r, θ, φ) ↦ (t, r, θ, −φ) pulls the metric with parameter a back to
  the one with parameter −a.

Route: Carter's orthonormal coframe e⁰ = (|Δ_r|^(1/2)/(Ξρ))α, e¹ = (ρ/|Δ_r|^(1/2))dr,
e² = (ρ/Δ_θ^(1/2))dθ, e³ = (Δ_θ^(1/2)sinθ/(Ξρ))β. In it F has only e⁰ ∧ e¹ and e² ∧ e³ components,
each a multiple of Ξe, so T^EM(F) carries Ξ²e², which is the charge term of Δ_r. The integral of
⋆F over a sphere carries the factor 1/Ξ from e² ∧ e³ restricted to it, so the Gauss charge is e.
Hintz 2018 §3.2 gives the metric in this form ((3.19), for Λ > 0), the potential and the charge
integral. The field equations, for every Λ with Ξ > 0, are a computation of the Ricci tensor in
Carter's coframe by Cartan's structure equations. In the coordinates (t, r, θ, φ) every component of
g, g⁻¹, F and G + Λg − 2T^EM(F) is a rational function of (M, a, e, Λ, r, cosθ, sinθ), so the
identity does not depend on the sign of Λ.

*Needs:* §1.2; LorentzianGeometry §2.1–§2.2, §3.1; SemiRiemannianFoundations §2.5;
WaveEquationsOnLorentzianManifolds §1.3 (Hodge star).

**Checks.**

- a = e = Λ = 0: Ξ = 1, Δ_r = r²(1 − 2M/r), β² = r⁴dφ², and g = −(1 − 2M/r)dt² +
  (1 − 2M/r)⁻¹dr² + r²γ. On r > 2M with M > 0 this is the Schwarzschild exterior of
  LorentzianGeometry §2.2.
- M = e = Λ = 0: the map x + iy = (r² + a²)^(1/2)sinθ e^(iφ), z = r cosθ takes {r > 0}
  diffeomorphically onto ℝ³ minus the closed disc {z = 0, x² + y² ≤ a²}, and pulls the Minkowski
  metric back to g.
- M = a = e = 0, Λ = 3: Ξ = 1, Δ_r = r²(1 − r²), and g = −(1 − r²)dt² + (1 − r²)⁻¹dr² + r²γ on
  0 < r < 1. The map X₀ = (1 − r²)^(1/2)sinh t, X₄ = (1 − r²)^(1/2)cosh t, (X₁, X₂, X₃) = rω
  lands in −X₀² + X₁² + X₂² + X₃² + X₄² = 1 and is the static patch of LorentzianGeometry §2.2's
  de Sitter space of radius 1.
- For Schwarzschild, g⁻¹(dr, dr) = 1 − 2M/r.
- Charge normalisation: Λ = −3, a = ½, e = 1 give Ξ = ¾. Then Δ_r = (r² + ¼)(1 + r²) − 2Mr + 9/16
  and the Gauss charge is 1. Reading the charge parameter Q of the form with Q² in Δ_r as the Gauss
  charge would put 1 in place of 9/16; that metric's field has Gauss charge Q/Ξ = 4/3.
- Ξ ≤ 0 is excluded: Λ = −3, a = 1 gives Ξ = 0, and the coefficients 1/Ξ² are undefined.
- Axis normalisation: with 1/ρ² in place of 1/(Ξ²ρ²) in front of β², the (θ, φ)-part near θ = 0
  would tend to ((r² + a²)/Ξ)dθ² + Ξ(r² + a²)θ²dφ², a cone of angle 2πΞ. It is singular unless
  Ξ = 1.

### 3.2 Kerr-star charts

Keep the parameters of §3.1 and put α_* = dv − a sin²θ dφ_* and β_* = a dv − (r² + a²)dφ_*. The
*ingoing Kerr-star metric* on the open set {ρ² ≠ 0} of ℝ_v × ℝ_r × S² is

g_* = −(Δ_r/(Ξ²ρ²))α_*² + (2/Ξ)α_* dr + (ρ²/Δ_θ)dθ² + (Δ_θ sin²θ/(Ξ²ρ²))β_*²,

with potential A_* = −(er/ρ²)α_* and F_* = dA_*. On a Boyer–Lindquist block whose r-interval is
I, a *Kerr-star chart* is (v, r, θ, φ_*) = (t + T(r), r, θ, φ + P(r)) with
T′ = Ξ(r² + a²)/Δ_r and P′ = Ξa/Δ_r on I. Different primitives translate v and φ_*. In
`Suggested.lean` the metric in the coordinates (v, r, θ, φ_*) is `kerrStarMetric`, the potential
A_* is the formula `knadsPotential` read in these coordinates, and the chart, for any functions T
and P, is `kerrStarChart`. Prove:

- **Extension.** g_* is an analytic Lorentzian metric on {ρ² ≠ 0}, with
  det g_* = −ρ⁴sin²θ/Ξ⁴ in (v, r, θ, φ_*), extended across the axis as in §3.1. Each Kerr-star chart
  maps its block onto {r ∈ I, ρ² ≠ 0} and pulls (g_*, F_*) back to (g, F). So (g_*, F_*, 0) solves
  §1.2 with (2, Λ, 0) on all of {ρ² ≠ 0}, across every zero of Δ_r, simple or not. In coordinates:
  on every open subset of {0 < θ < π, ρ² ≠ 0} ⊂ ℝ⁴, with no condition on Δ_r, the expression g_* is
  an analytic Lorentzian metric (`exists_lorentzianMetric_kerrStarMetric`), and with its
  Levi-Civita connection F_* satisfies Ric = Λg_* + 2T^EM(F_*) and div F_* = 0
  (`kerrStarMetric_einsteinMaxwell`). At a point x with ρ²Δ_r ≠ 0 where T and P have the
  derivatives above, the derivative of the chart carries g_* at its image to g at x, and the chart
  pulls A_* back to A − (Ξer/Δ_r)dr (`kerrStarChart_pullback`).
- **Horizons.** g_*⁻¹(dr, dr) = Δ_r/ρ², in the coordinates wherever sinθ ≠ 0
  (`kerrStarMetric_inverse_dr_dr`) and on the axis by continuity, so for every zero r₀ of Δ_r the
  conormal dr of {r = r₀} is null and the hypersurface {r = r₀} is null.
- **Principal null direction.** ∂_r is null. The field
  X = (r² + a²)∂_v + a∂_(φ_*) − Ξ⁻¹(1 + Δ_r²)∂_r is timelike on {ρ² ≠ 0}. The time orientation
  it defines agrees with that of every block with Δ_r > 0, and −∂_r is future-directed.
- **Outgoing charts.** With u = t − T(r) and φ_♯ = φ − P(r) the same formula holds with
  α_♯ = du − a sin²θ dφ_♯ and the cross term −(2/Ξ)α_♯ dr. It extends the blocks across the zeros
  of Δ_r in the other time direction.

Route: on a block, α = α_* − (Ξρ²/Δ_r)dr and β = β_*. Substituting into §3.1, the dr² terms cancel.
The change of coordinates is triangular with unit diagonal, so the determinant is unchanged.
A − A_* = (Ξer/Δ_r)dr is closed. The Einstein–Maxwell equations hold on the dense set
{Δ_r ≠ 0} and extend by continuity. g_*(X, X) = −(ρ²/Ξ²)(Δ_r + 2(1 + Δ_r²)) < 0, since
1 + x² + x/2 > 0 for all real x. g_*(X, −∂_r) = −ρ²/Ξ < 0.

*Needs:* §3.1; LorentzianGeometry §3.1, §4.2; Mathlib `HasDerivAt`,
`intervalIntegral.integral_eq_sub_of_hasDerivAt`.

**Checks.**

- a = e = Λ = 0: g_* = −(1 − 2M/r)dv² + 2dv dr + r²γ, the ingoing Eddington–Finkelstein form,
  smooth on r > 0.
- e = Λ = 0: g_* is Chen–Klainerman's ingoing form (2.10), after expanding β_* = aα_* − ρ²dφ_*.
- No simple root is needed. Extremal Reissner–Nordström, M = e = 1 and a = Λ = 0, has
  Δ_r = (r − 1)², a double root. Here g_* = −(1 − 1/r)²dv² + 2dv dr + r²γ is smooth across r = 1,
  and {r = 1} is null. Requiring Δ_r′(r₀) ≠ 0 would exclude the extremal horizon studied by
  Angelopoulos–Kehle–Unger.
- De Sitter, M = a = e = 0 and Λ = 3: g_* = −(1 − r²)dv² + 2dv dr + r²γ is smooth across the
  cosmological horizon r = 1.
- ∂_v and ∂_(φ_*) are Killing, so changing the primitives T, P by constants is an isometry.

### 3.3 The Kerr family and its Kerr–Schild, boosted and rotated forms

**Kerr.** Kerr is e = Λ = 0, with Δ = r² − 2Mr + a². It is *subextremal* if |a| < M, *extremal*
if |a| = M > 0 and *superextremal* if |a| > M. In the subextremal case
r_± = M ± (M² − a²)^(1/2). The exterior is r > r₊ and the interior is r₋ < r < r₊, time-oriented by
§3.2 so that −∂_r is future-directed. The Kerr-star metric extends the exterior across r₊ for
|a| ≤ M, and the interior across r₋ for 0 < |a| < M. For a = 0, r₋ = 0 is where ρ² = 0.

**Kerr–Schild form.** Let η = −dt̄² + dx² + dy² + dz² on ℝ⁴ and D_a = {z = 0, x² + y² ≤ a²}. On
ℝ × (ℝ³ ∖ D_a), let r > 0 solve (x² + y²)/(r² + a²) + z²/r² = 1, and put

ℓ = dt̄ + (r(x dx + y dy) + a(y dx − x dy))/(r² + a²) + (z/r)dz and
g_KS = η + (2Mr³/(r⁴ + a²z²)) ℓ ⊗ ℓ.

**Boosted family.** For a proper orthochronous Poincaré map P(x) = Lx + c of ℝ^(1,3) (L a linear
isometry with det L = 1 preserving the time cone, LorentzianGeometry §1.2), the boosted Kerr metric
is P*g_KS on
P⁻¹(ℝ × (ℝ³ ∖ D_a)). Compare Chruściel–Delay Appendix F, (F.1)–(F.2), where the same Poincaré maps
act on Kerr in the coordinates (t, r sinθ cos φ, r sinθ sin φ, r cosθ) built from Boyer–Lindquist
ones.

**Rotated family.** For a⃗ ∈ ℝ³ with Ξ = 1 + Λ|a⃗|²/3 > 0, the rotated
Kerr–Newman–(anti-)de Sitter metric is R*g, the pull-back of g by (t, r, ω) ↦ (t, r, Rω), where g
has parameter |a⃗| and R ∈ SO(3) maps a⃗/|a⃗| to e₃. For a⃗ = 0 it is g. This is the
parametrisation of Hintz–Vasy (3.1), with the rotation of their §3.2. Prove:

- **Kerr–Schild.** r is smooth on ℝ³ ∖ D_a, and ℓ is null for η and for g_KS. The map Ψ given by
  t̄ = v − r, x + iy = (r + ia)e^(iφ_*)sinθ, z = r cosθ is a diffeomorphism from {r > 0} onto
  ℝ × (ℝ³ ∖ D_a). It satisfies Ψ*ℓ = α_* and Ψ*g_KS = g_*, the Kerr-star metric of §3.2 with
  e = Λ = 0.
- **Boosts.** P*g_KS = η + (2Mr³/(r⁴ + a²z²))∘P (P*ℓ) ⊗ (P*ℓ), with P*ℓ null for η. So every
  boosted Kerr metric is of Kerr–Schild form and isometric to Kerr.
- **Rotations.** R*g depends only on R⁻¹e₃ = a⃗/|a⃗|: two rotations mapping a⃗/|a⃗| to e₃ differ by
  a rotation T about e₃ on the left, and (TR)*g = R*T*g = R*g because ∂_φ is Killing. The
  rotational Killing field of R*g is ω ↦ (a⃗/|a⃗|) × ω, so its axis is ±a⃗/|a⃗| and its sense of
  rotation is that of a⃗, and R*ρ² = r² + (a⃗·ω)². For a⃗ = a e₃ with a < 0 it is the
  §3.1 metric with parameter a, through the rotation by π about the first axis,
  (θ, φ) ↦ (π − θ, −φ).

Route: Ψ*η is the M = 0 case of g_*. The function 2Mr³/(r⁴ + a²z²) pulls back to 2Mr/ρ², which is
the difference of g_* at mass M and at mass 0 divided by α_*². For a null one-form ℓ,
(η + fℓ ⊗ ℓ)⁻¹ = η⁻¹ − fℓ^♯ ⊗ ℓ^♯.

*Needs:* §3.1, §3.2; LorentzianGeometry §1.2, §2.2; Tau Ceti `TauCeti.minkowskiForm`.

**Checks.**

- a = 0: r = |x| and ℓ = dt̄ + dr, so with v = t̄ + r, g_KS = −(1 − 2M/r)dv² + 2dv dr + r²γ, the
  Schwarzschild form of §3.2.
- At (v, r, θ, φ_*) = (0.3, 1, π/2, 0) with a = 1, Ψ*ℓ = dv − dφ_* = α_* and Ψ*η equals g_* with
  M = 0. With Visser's x + iy = (r − ia)e^(iφ)sinθ (his (34)) kept together with the term
  +a(y dx − x dy), the pull-back of ℓ at that point is dv − dr − dφ, which is not α_*. The
  consistent pairs are (r + ia) with +a(y dx − x dy), used here, and (r − ia) with −a(y dx − x dy),
  which gives the metric with parameter −a.
- The identity Poincaré map gives Kerr, and a translation P(x) = x + (s, 0, 0, 0) gives the same
  metric in t̄ − s.
- Subextremal values: M = 1, a = 0.6 give r_± = 1 ± 0.8.
- Direction of the rotation: take a⃗/|a⃗| = e₁. Let R₁ be the rotation about e₂ with R₁e₃ = e₁
  (so R₁e₁ = −e₃), T the quarter turn about e₃ with Te₁ = e₂, and R₂ = R₁T. Both map e₃ to e₁,
  but cosθ = ω·e₃ pulls back to ω·R₁⁻¹e₃ = −ω₁ and to ω·R₂⁻¹e₃ = ω₂, so R₁*g and R₂*g have the
  axes ±e₁ and ±e₂: asking R e₃ = a⃗/|a⃗| would not determine the metric. The rotations R₁⁻¹ and
  TR₁⁻¹ both map e₁ to e₃, pull cosθ back to ω₁, and give one metric, with axis ±e₁ and
  ρ² pulled back to r² + |a⃗|²ω₁².

### 3.4 Tortoise coordinates

Let I ⊆ (0, ∞) be an open interval, D : I → ℝ smooth with no zero, and
g = −D dt² + D⁻¹dr² + r²γ on ℝ × I × S². A *tortoise coordinate* is a primitive r_* of 1/D on I
(Angelopoulos–Kehle–Unger §2.2 and (2.26); Dafermos–Rodnianski Appendix F.2). It is unique
up to an additive constant. Put u = t − r_* and v = t + r_*. Prove:

- g = −D du dv + r²γ. For D > 0, (u, v) is a double-null chart of §2.2 with Ω² = D, and ∂_u, ∂_v
  are future-directed for the orientation of ∂_t. For D < 0, ∂_u and ∂_v lie in opposite time
  cones, and (−u, v) or (u, −v), whichever has both fields future-directed, is a double-null
  chart with Ω² = −D.
- In (v, r), g = −D dv² + 2dv dr + r²γ (ingoing Eddington–Finkelstein), and in (u, r),
  g = −D du² − 2du dr + r²γ (outgoing).
- With the convention v = ½(t + r_*), u = ½(t − r_*) of Angelopoulos–Kehle–Unger,
  g = −4D du dv + r²γ, and the ingoing form is −4D dv² + 4dv dr + r²γ.

Route: dt ∓ dr/D and the identity −D dt² + D⁻¹dr² = −D(dt − dr_*)(dt + dr_*).

*Needs:* §2.2; LorentzianGeometry §2.2; Mathlib `Real.log`, `HasDerivAt`.

**Checks.**

- Schwarzschild, D = 1 − 2M/r on (2M, ∞): r_* = r + 2M log(r − 2M), since
  1 + 2M/(r − 2M) = r/(r − 2M).
- M = e = 0, D = 1: r_* = r.
- Subextremal Reissner–Nordström, D = (r − r₊)(r − r₋)/r² on (r₊, ∞):
  r_* = r + (r₊²/(r₊ − r₋))log(r − r₊) − (r₋²/(r₊ − r₋))log(r − r₋), by partial fractions of
  r²/((r − r₊)(r − r₋)).
- Extremal, D = (1 − M/r)² on (M, ∞): r_* = r + 2M log(r − M) − M²/(r − M), since
  ((r − M)² + 2M(r − M) + M²)/(r − M)² = r²/(r − M)².
- Asymptotics: when D > 0 on I, r_* → −∞ at a simple or double root at the lower end of I and
  r_* → +∞ at one at the upper end; the de Sitter static patch, D = 1 − r² on (0, 1), has
  r_* = artanh r → +∞ at r = 1. Also r_* = r + 2M log r + O(1) as r → ∞ when
  D = 1 − 2M/r + O(r⁻²).
- Negative mass, D = 1 + 2|M|/r on (0, ∞): r_* = r − 2|M| log(r + 2|M|), which stays finite,
  −2|M| log(2|M|), as r → 0.

### 3.5 The Reissner–Nordström–(anti-)de Sitter family

For (M, e, Λ) ∈ ℝ³ put D(r) = 1 − 2M/r + e²/r² − Λr²/3 on (0, ∞). The
*Reissner–Nordström–(anti-)de Sitter metric* is g = −D dt² + D⁻¹dr² + r²γ on ℝ × I × S², for each
interval I of {D ≠ 0}, with the Coulomb field F = −(e/r²)dt ∧ dr = dA, A = −(e/r)dt. It is the
a = 0 member of §3.1: Ξ = 1, Δ_r = r²D and α = dt. Reissner–Nordström is Λ = 0, which is:

- *subextremal* for 0 ≤ |e| < M, with horizons r_± = M ± (M² − e²)^(1/2);
- *extremal* for |e| = M > 0, with r₊ = r₋ = M;
- *superextremal* for |e| > M, where D > 0 on (0, ∞).

Negative masses M < 0 are included, and M = e = 0, Minkowski space, is in none of the three
classes. The exterior is r > r₊. For Λ > 0 and
D with at least two positive zeros, the black-hole horizon r₊ and the cosmological horizon r_c
are the two largest positive zeros. The parameters are *non-degenerate* when both are simple
(Hintz 2018 Definition 3.1). That definition also asks that r⁻²D have a unique non-degenerate
critical point in (r₊, r_c). This follows from simplicity, for every M: r⁻²D is positive on
(r₊, r_c) and vanishes at both ends, so (r⁻²D)′ = −2r⁻⁵(r² − 3Mr + 2e²) changes sign there an odd
number of times; a quadratic with at most two zeros then has exactly one zero there, a simple one
(compare the end of the proof of Hintz 2018 Proposition 3.2). The ingoing Eddington–Finkelstein
form of §3.2 is −D dv² + 2dv dr + r²γ on ℝ × (0, ∞) × S². Prove:

- (g, F, 0) solves §1.2 with (2, Λ, 0), on each interval and in the ingoing form on r > 0.
- With the orientation dt ∧ dr ∧ vol_(S²), ⋆F = e vol_(S²), so every sphere has Gauss charge e.
- m = M − e²/(2r) + Λr³/6, and ϖ_Λ ≡ M.

Route: §3.1 with a = 0; or the reduced equations (R1)–(R5) with Ω² = D, ∂_v r = −∂_u r = D/2.

*Needs:* §1.2, §2.1, §2.2, §3.1, §3.2, §3.4; WaveEquationsOnLorentzianManifolds §1.3.

**Checks.**

- M = 1, e = 0.6, Λ = 0: r_± = 1 ± 0.8. M = e = 1: D = (1 − 1/r)². e = 0: Schwarzschild. For
  Λ = 0, D(r) → 1 as r → ∞.
- (R3) with κ = 2 and Λ = 0: ∂_u∂_v r = −(D/4)D′(r) = (D/(4r))(2e²/r² − 2M/r), which is
  (Ω²/(4r))(e²/r² − 2m/r) for m = M − e²/(2r).
- Klein–Gordon modes: φ = e^(−iωt)R(r)Y with ΔY = −ℓ(ℓ + 1)Y on S² solves (□_g + m₀²)φ = 0,
  that is ∇^μ∇_μφ = m₀²φ, if and only if
  r⁻²(r²DR′)′ + (ω²/D − ℓ(ℓ + 1)/r² − m₀²)R = 0. With ψ = rR and d/dr_* = D d/dr this is
  d²ψ/dr_*² + (ω² − V)ψ = 0 with V = D(ℓ(ℓ + 1)/r² + D′/r + m₀²). For Λ = 0 this is the potential
  of Shlapentokh-Rothman–Van de Moortel (1.4).
- Angelopoulos–Kehle–Unger's double-null form on the exterior: −4D du dv + r²γ with
  v = ½(t + r_*).
- Non-degeneracy: M = 1, e = 0, Λ = 1/10 gives r³ − 30r + 60 = 0 for the zeros of rD. Its
  positive zeros, near 2.56 and 3.73, are simple. Λ = 1/9 gives r³ − 27r + 54 = (r − 3)²(r + 6), a
  double zero at 3, which is degenerate. This matches the criterion 0 < 9ΛM² < 1 for e = 0 of
  Hintz 2018 Proposition 3.2 (9ΛM² = 0.9 and 1).

### Examples

Schwarzschild, Reissner–Nordström (subextremal, extremal, superextremal, negative mass), Kerr in
Boyer–Lindquist, Kerr-star and Kerr–Schild form, boosted Kerr, de Sitter and its static patch,
Schwarzschild–de Sitter, Kerr–Newman–de Sitter.

### Dependencies

§1.2, §2.1–§2.2; LorentzianGeometry §1.2, §2.1–§2.2, §3.1, §4.2; SemiRiemannianFoundations §2.5;
WaveEquationsOnLorentzianManifolds §1.3; Tau Ceti `TauCeti.minkowskiForm`,
`TauCeti.Manifold.LorentzianMetric`, `TauCeti.Manifold.ContMDiffNondegenerateMetric`,
`CovariantDerivative.ricciTensor`; Mathlib `Real.log`, `HasDerivAt`.

## Layer 4: data and developments

### 4.1 Einstein–matter systems and their initial data

An *Einstein–matter system* in dimension n + 1, n ≥ 3, consists of:

- a coupling κ > 0 and a cosmological constant Λ;
- for each spacetime (M, g), a set of matter fields on M, pulled back along time-orientation-preserving
  isometric embeddings of spacetimes of the same dimension;
- a solution predicate on (M, g, ψ), invariant under such pull-backs and local: it holds on M if and
  only if it holds on every member of an open cover;
- for each Riemannian n-manifold (Σ, ḡ), a set of matter data on Σ, and sources (μ, J) of matter
  data, a function and a 1-form on Σ;
- for each spacelike hypersurface ι : Σ → M with future unit normal ν, a restriction ψ ↦ ψ̄ of
  fields to matter data, natural in the same sense.

The *constraint equations* of the system for (Σ, ḡ, k̄, ψ̄) are Φ(ḡ, k̄) = (2κμ + 2Λ, κJ), with Φ the
constraint map of EinsteinConstraintEquations §1.1. An *initial data set* is (Σ, ḡ, k̄, ψ̄) with Σ a
connected n-manifold satisfying them (Sbierski 2016 §2, for vacuum). The instances are:

- **vacuum with Λ**: no fields; the solution predicate G + Λg = 0; sources 0;
- **Einstein–scalar (κ, V)** of §1.1 with Λ = 0: fields φ; matter data (Ψ, π); sources
  μ = ½(π² + |dΨ|²) + V(Ψ), J = π dΨ; restriction (φ|_Σ, ν(φ));
- **Einstein–Maxwell–scalar (κ, Λ, V)** of §1.2 with n = 3: fields (F, φ); matter data
  (E, B_m, Ψ, π) with div E = div B_m = 0; sources μ = ½(|E|² + |B_m|²) + ½(π² + |dΨ|²) + V(Ψ) and
  J = (E × B_m)^♭ + π dΨ; restriction as in the Checks of §1.2.

For n = 3, Λ = 0 and t > 0, an initial data set is *asymptotically flat of order t* if ḡ is
complete (as for the data of Rodnianski–Shlapentokh-Rothman Definition 1.1 and the paragraph
after it) and carries a finite-ended asymptotically Euclidean structure of order t
(`FiniteEndedAE` of PositiveMass §0.1), and on each end, in its coordinates x:

- |∂^β k̄_ij| ≤ C|x|^(−t−1−|β|) for |β| ≤ 1;
- for a scalar field, a constant c with V(c) = V′(c) = 0, |∂^β(Ψ − c)| ≤ C|x|^(−t−|β|) for |β| ≤ 2
  and |∂^βπ| ≤ C|x|^(−t−1−|β|) for |β| ≤ 1;
- for a Maxwell field, |∂^βE| + |∂^βB_m| ≤ C|x|^(−t−1−|β|) for |β| ≤ 1.

Prove:

- **Induced data.** For a solution of an instance and a spacelike hypersurface, the induced
  (ḡ, k̄) of LorentzianGeometry §4.1 and the restricted ψ̄ satisfy the constraint equations.
- **Restriction.** The restriction of an initial data set to a connected open U ⊆ Σ is an initial
  data set.

Route: EinsteinConstraintEquations §1.1 applied to κT − Λg in place of T, with the sources computed
in the Checks of §1.1 and §1.2.

*Needs:* §1.1, §1.2; EinsteinConstraintEquations §1.1, §5.1 (Check), §11.1, §11.3;
LorentzianGeometry §4.1; PositiveMass §0.1.

**Checks.**

- {t = 0} in Minkowski space: (ℝ³, δ, 0) with no fields, vacuum, asymptotically flat of every
  order.
- The time-symmetric slice of the Schwarzschild exterior, doubled across the minimal sphere, is
  vacuum and asymptotically flat of order 1 with two ends (PositiveMass §0.1).
- The slice {t = 0} of the subextremal Reissner–Nordström exterior, doubled across the minimal
  sphere r = r₊, with E = (e/r²)∂_s for the arclength s along the radial direction and B_m = 0,
  satisfies the constraints of the Einstein–Maxwell instance with κ = 2: its scalar curvature is
  4m′/r² = 2e²/r⁴ = κ|E|². It is complete with two ends and asymptotically flat of order 1, since
  |E| = O(r⁻²). The undoubled slice is not, since r₊ lies at finite distance.
- De Sitter space of radius 1 (N = 4): the slice {t = 0} is the round unit 3-sphere with k̄ = 0,
  and Φ = (6, 0) = (2Λ, 0) for Λ = 3.
- Constant scalar data Ψ ≡ c, π = 0 with V(c) = Λ/κ are vacuum data with cosmological constant,
  as in EinsteinConstraintEquations §11.1. When V(c) ≠ 0 they are not asymptotically flat, since
  μ = V(c) does not decay.
- Interface with EinsteinConstraintEquations §5.1: for order t and −t < δ < 0, the conditions above
  give ḡ − δ_ij ∈ W^(2,p)_δ and k̄ ∈ W^(1,p)_(δ−1) on each end, in Bartnik's convention, where r^λ
  lies in W_δ exactly when λ < δ.

### 4.2 Globally hyperbolic developments and the maximal development

Fix an Einstein–matter system and an initial data set (Σ, ḡ, k̄, ψ̄).

- A *globally hyperbolic development* is (M, g, ψ, ι). Here (M, g) is a spacetime of dimension
  n + 1 that is globally hyperbolic (LorentzianGeometry §7.3), ψ is a solution, and ι : Σ → M is a
  smooth embedding onto a smooth spacelike Cauchy surface (LorentzianGeometry §7.2). Its induced
  data for the future unit normal are (ḡ, k̄) and its restricted matter data are ψ̄.
- An *extension* of (M, g, ψ, ι) into (M′, g′, ψ′, ι′) is a time-orientation-preserving isometric
  embedding Φ : M → M′ with Φ ∘ ι = ι′ and Φ*ψ′ = ψ. It is *proper* if it is not onto.
- A *maximal globally hyperbolic development* is a globally hyperbolic development into which
  every globally hyperbolic development of the same data extends.
- A *future development* is (M, g, ψ, ι) with M a manifold with boundary, g smooth up to ∂M,
  ι : Σ → ∂M a diffeomorphism onto a spacelike boundary inducing the data for the normal pointing
  into M, and M = D⁺_M(∂M) in the sense of LorentzianGeometry §7.6. Extensions and the *maximal
  future development* are defined in the same way.
- The development of the data on an open subset U ⊆ Σ is the development of the restricted data
  of §4.1.

Prove:

- **Rigidity.** Two extensions Φ₁, Φ₂ of the same pair of globally hyperbolic developments are
  equal. The same holds for future developments.
- **Uniqueness of the maximal development.** A maximal globally hyperbolic development is unique
  up to a unique data-preserving isometry, and likewise for maximal future developments. Their
  existence (Choquet-Bruhat–Geroch, in the form of Sbierski 2016 Theorem 2.8) is not stated here.

Route: Φ₁ and Φ₂ agree on ι(Σ). Both carry the future unit normal to the future unit normal, so
they agree to first order at every point of ι(Σ). Isometric immersions of the same dimension
preserve the Levi-Civita connection and commute with the exponential map
(SemiRiemannianFoundations §2.4, §3.3). So the set of points where two isometric immersions of
the connected M agree to first order is open, and it is closed by continuity. Geodesic uniqueness
needs M′ Hausdorff (SemiRiemannianFoundations §3.2). For future developments, start from
geodesics leaving the boundary along the normal. If (M₁, …) and (M₂, …) are both maximal, the
extensions Φ : M₁ → M₂ and Ψ : M₂ → M₁ have Ψ ∘ Φ and the identity as two extensions of M₁ into itself.

*Needs:* §4.1; LorentzianGeometry §3.1, §4.1, §7.1–§7.3, §7.6; SemiRiemannianFoundations §2.4,
§2.7, §3.2–§3.3; EinsteinConstraintEquations §1.1.

**Checks.**

- Minkowski space ℝ^(1,n) with ι(x) = (0, x) is a globally hyperbolic development of the vacuum
  data (ℝⁿ, δ, 0).
- The slab {|t| < 1} with the same ι is a globally hyperbolic development, with Cauchy surface
  {t = 0}. Its inclusion into Minkowski space is a proper extension, so it is not maximal.
- Minkowski space minus the point (1, 0) is not one: the future-directed causal curve
  s ↦ (1 + s, 0), s > 0, is past-inextendible in it and never meets {t = 0}.
- The only extension of Minkowski space into itself is the identity, as rigidity requires. A time
  translation moves ι(Σ), a rotation R moves ι(x) to (0, Rx), and t ↦ −t reverses the time
  orientation.
- {t ≥ 0} ⊂ Minkowski space is a future development of the flat data. The half-slab
  {0 ≤ t < 1} is another one, and it extends properly into {t ≥ 0}.
- Data on the unit ball B ⊂ ℝⁿ: the double cone {|t| + |x| < 1} is a globally hyperbolic
  development of the restricted flat data, with Cauchy surface B.

### 4.3 Characteristic data and characteristic developments

In this section the dimension is 4, the system is vacuum with Λ or Einstein–scalar (κ, V), and
null coordinates are normalised as in Luk 2012: g(∂_u, ∂_u̲) = −2Ω², which is the Conventions'
chart with v = 4u̲. Write e₃ = Ω⁻¹∂_u, e₄ = Ω⁻¹∂_u̲, so that g(e₃, e₄) = −2.

*Bifurcate characteristic data* consist of:

- a surface S diffeomorphic to S² and u₁, u̲₁ ∈ (0, ∞];
- the outgoing piece H = [0, u̲₁) × S and the ingoing piece H̲ = [0, u₁) × S, glued along {0} × S
  into C;
- smooth families of Riemannian metrics γ(u̲) and γ̲(u) on S with γ(0) = γ̲(0);
- a smooth positive Ω on C, a 1-form ζ on S, and, for Einstein–scalar, a smooth function φ on C.

Put χ = (2Ω)⁻¹∂_u̲γ on H and χ̲ = (2Ω)⁻¹∂_uγ̲ on H̲, with traces and trace-free parts taken in γ and
γ̲. Put ω = −½e₄(log Ω) and ω̲ = −½e₃(log Ω). The data must satisfy the null Raychaudhuri
constraints:

- e₄(tr χ) + ½(tr χ)² + |χ̂|² + 2ω tr χ = −κ(e₄φ)² on H;
- e₃(tr χ̲) + ½(tr χ̲)² + |χ̲̂|² + 2ω̲ tr χ̲ = −κ(e₃φ)² on H̲.

For vacuum the right sides vanish, and Λ does not enter. The far ends u̲₁ and u₁ are open: they
are not part of the data. A degenerate sphere at an open end, such as the singular vertex of
Christodoulou's data used by An 2025, belongs neither to the data nor to any development.

A *characteristic development* is (M, g, φ, u, u̲, ι) with:

- M a manifold with corners and u, u̲ : M → [0, ∞) a double null foliation in the sense of
  LorentzianGeometry §4.2, increasing to the future, with ∂M = {u = 0} ∪ {u̲ = 0};
- ι : C → ∂M carrying {u̲} × S into {u = 0, u̲} and {u} × S into {u̲ = 0, u}, and each segment
  [0, u̲₁) × {x} of H and [0, u₁) × {x} of H̲ onto a null generator of ∂M;
- the induced metrics on the spheres, Ω from g(∂_u, ∂_u̲) = −2Ω², the torsion
  ζ_A = ½g(∇_(e_A)e₄, e₃) on S, and φ on ∂M agreeing with the data;
- M = D⁺_M(∂M) (LorentzianGeometry §7.6), and (g, φ) a solution.

Extensions preserve u, u̲, ι and the fields. The *maximal characteristic development* is defined by
the universal property of §4.2.

*Spherically symmetric reduced data* for §1.2 with parameters (κ, Λ, V), in the double-null
normalisation of the Conventions, consist of:

- a rectangle R = [u₀, u₁] × [v₀, v₁] and C_R = ({u₀} × [v₀, v₁]) ∪ ([u₀, u₁] × {v₀});
- functions r > 0, Ω² > 0 and φ on C_R, smooth on each segment and continuous at the corner;
- charges (e, p) ∈ ℝ².

They must satisfy (R2) on the outgoing segment and (R1) on the ingoing one. A *reduced
development* is a subset Q ⊆ R that is relatively open, contains C_R and is a past set in R: with
(u, v) it contains every (u′, v′) ∈ R with u′ ≤ u, v′ ≤ v. It carries smooth r > 0, Ω² > 0 and φ
extending the data and solving (R1)–(R5). The *maximal reduced domain* Q_max is a reduced
development whose domain contains that of every reduced development, the functions agreeing.

Prove:

- **Rigidity and uniqueness.** Two extensions between characteristic developments are equal.
  The maximal characteristic development and Q_max are unique.
- **Reconstruction.** For a reduced development, Q × S² with −Ω² du dv + r²γ,
  F = −(Ω²e/(2r²)) du ∧ dv + p vol_(S²) and φ solves §1.2. Its interior int(Q) × S² is spherically
  symmetric with empty centre and quotient int(Q), and Q × S² equals D⁺(C_R × S²). Remove the far
  edges: Q° = Q ∖ ({u = u₁} ∪ {v = v₁}), a manifold with corners whose boundary is
  C_R° = ({u₀} × [v₀, v₁)) ∪ ([u₀, u₁) × {v₀}). For e = p = 0, Q° × S² is a characteristic
  development, for the Einstein–scalar system with potential V + Λ/κ, of the bifurcate data it
  induces on C_R° × S², with u ↦ u − u₀ and u̲ = (v − v₀)/4, so that u₁ ↦ u₁ − u₀ and
  u̲₁ = (v₁ − v₀)/4.

Route: at a point of the corner, T_pM = T_pS ⊕ ℝe₃ ⊕ ℝe₄ with e₃, e₄ tangent to ∂M. So two
extensions that agree on ∂M agree to first order there, and §4.2's argument applies. The
reconstruction is the reduction theorem of §2.2. Causal curves in Q × S² project to causal curves
of Q, along which u and v are monotone. The angular length is bounded by ∫Ω(u̇v̇)^(1/2)/r. So every
past-inextendible causal curve reaches C_R × S².

*Needs:* §1.2, §2.2, §4.1, §4.2; §3.4 (Checks); LorentzianGeometry §4.2, §4.4, §7.6;
SemiRiemannianFoundations §2.4, §3.2–§3.3.

**Checks.**

- Luk's gauge Ω = 1 on C has ω = ω̲ = 0, and the constraints become his (10) and (11).
- Spherical reduction: with γ = r²γ_(S²), χ̂ = 0, tr χ = 2∂_u̲r/(Ωr) and V = 0, the outgoing constraint
  is ∂_u̲²r − 2∂_u̲ log Ω ∂_u̲r = −(κ/2)r(∂_u̲φ)². With v = 4u̲ this is (R2).
- Minkowski reduced data: R = [−2, u₁] × [2, v₁] with u₁ < 2, r = (v − u)/2, Ω² = 1, φ = 0 and
  e = p = 0. These functions solve (R1)–(R5) on all of R, with m = 0, so R is a reduced
  development, and Q_max = R whenever Q_max exists. For u₁ ≥ 2
  they are not data, since r(u, 2) = (2 − u)/2 must stay positive. R × S² has the further faces
  {u = u₁} and {v = v₁}, so it is no characteristic development; without them,
  [−2, u₁) × [2, v₁) × S² is one, with boundary the two initial null cones and induced data on
  [0, u₁ + 2) × S² and [0, (v₁ − 2)/4) × S².
- Constraint violation: the outgoing Minkowski data with r replaced by (v − u₀)/2 + (v − 2)²,
  Ω = 1 and φ = 0 give ∂_v(Ω⁻²∂_v r) = 2 ≠ 0. They violate (R2), so no development induces them.
- Reissner–Nordström: for a rectangle inside the image of the exterior's tortoise chart (§3.4),
  the restrictions of r, Ω² = D and φ = 0, with charge e, are reduced data. The exterior over R is a
  reduced development of them, and Q_max = R whenever Q_max exists, since every reduced
  development lies in R. Angelopoulos–Kehle–Unger §2.2 write the exterior in this double-null
  form, with the normalisation of §3.4.

### Examples

Minkowski space and its slabs, half-spaces and double cones; the time-symmetric Schwarzschild and
Reissner–Nordström slices; Minkowski and Reissner–Nordström characteristic data.

### Dependencies

§1.1–§1.2, §2.2, §3.4; EinsteinConstraintEquations §1.1, §5.1, §11.1, §11.3; PositiveMass §0.1;
LorentzianGeometry §3.1, §4.1–§4.2, §4.4, §7.1–§7.3, §7.6; SemiRiemannianFoundations §2.4, §2.7,
§3.2–§3.3.

## Layer 5: null infinity and black holes

### 5.1 Conformal completions and null infinity

A *conformal completion* of a spacetime (M, g) of dimension N is (M̃, g̃, Ω, j) as follows,
Penrose's notion:

- M̃ is a smooth manifold with boundary, modelled on `modelWithCornersEuclideanHalfSpace`;
- j : M → M̃ is a diffeomorphism onto the interior of M̃;
- g̃ is a Lorentzian metric on M̃, smooth up to the boundary;
- Ω ∈ C^∞(M̃) with Ω > 0 on j(M), Ω = 0 and dΩ ≠ 0 on ∂M̃, and j*g̃ = (Ω ∘ j)²g;
- g̃ is time-oriented compatibly with g.

Causal curves and causal pasts in M̃ are those of LorentzianGeometry §7.6 for the field g̃ on the
subset M̃. The *future conformal boundary* ∂⁺M̃ is the set of points of ∂M̃ that are future
endpoints of future-directed causal curves γ : [0, 1] → M̃ with γ([0, 1)) ⊆ j(M). It is the
boundary through whose causal past Dafermos–Rodnianski §2.5, with Penrose diagrams of the
quotient, and Hintz 2026, the paragraph after Theorem 3.4, describe the black-hole region (form (a)
of §5.3 below). The past conformal boundary is defined in the same way. *Future null infinity* is
the subset ℐ⁺ = {q ∈ ∂⁺M̃ : g̃⁻¹(dΩ, dΩ)(q) = 0} of ∂⁺M̃, and ∂⁺M̃ is *null* when ℐ⁺ = ∂⁺M̃.

*Spherical null infinity.* Let (M, g) be spherically symmetric and let (u, v) be a double-null
chart on the whole quotient Q (with the centre, if any, as a boundary curve, as the Centre bullet
of §2.1 allows), so that Q is identified with a subset of ℝ² (Dafermos 2005 §3; Kommemi 2013
§2.1). Let U be the set of u with
sup{r(u, v) : (u, v) ∈ Q} = ∞. Suppose that for each u ∈ U the set {v : (u, v) ∈ Q} is an interval
with finite supremum v*(u), and that r(u, v) is unbounded as v increases to v*(u). Then the
*null infinity of the chart* is ℐ⁺_Q = {(u, v*(u)) : u ∈ U}, a subset of the closure of Q in ℝ².

Prove:

- **Choice of conformal factor.** For f ∈ C^∞(M̃) positive, (M̃, f²g̃, fΩ, j) is a conformal
  completion with the same ∂⁺M̃. On ∂M̃, (f²g̃)⁻¹(d(fΩ), d(fΩ)) = g̃⁻¹(dΩ, dΩ), so the causal type
  of the boundary is unchanged.
- **Causal type from curvature.** R_g = Ω²R_(g̃) + 2(N − 1)Ω∇̃^μ∇̃_μΩ − N(N − 1)g̃⁻¹(dΩ, dΩ). So R_g
  extends smoothly to M̃ and equals −N(N − 1)g̃⁻¹(dΩ, dΩ) on ∂M̃. For N ≥ 3 and solutions of the
  Λ-vacuum equation near the boundary, R_g = 2NΛ/(N − 2). So, for N ≥ 3, the boundary is null for
  Λ = 0, spacelike for Λ > 0 and timelike for Λ < 0.
- **Gauge.** If (f(u), h(v)) is another double-null chart with f′ > 0, h′ > 0 and h extending
  continuously to the suprema, it carries ℐ⁺_Q to its own null infinity.

Route: the conformal transformation law of the scalar curvature in dimension N, at Ω = 0. The trace
of G + Λg = 0 is (1 − N/2)R_g + NΛ = 0, which fixes R_g only for N ≠ 2. Gauge changes preserve U,
the order of v and the behaviour of r as v increases.

*Needs:* §2.1, §2.2; §3.4 (Checks); LorentzianGeometry §3.3–§3.4, §5.4, §7.6;
SemiRiemannianFoundations §2.5; WaveEquationsOnLorentzianManifolds §11.2; Mathlib
`modelWithCornersEuclideanHalfSpace`.

**Checks.**

- Minkowski space, completed by WaveEquationsOnLorentzianManifolds §11.2 with
  Ω = cos T + cos R and M̃ = M ∪ ℐ⁺ ∪ ℐ⁻: ∂⁺M̃ = {T = π − R, 0 < R < π}, and
  g̃⁻¹(dΩ, dΩ) = −sin²T + sin²R = 0 there.
- The exterior {r > 1} of Minkowski space with ρ = 1/r and u = t − r: ρ²g = −ρ²du² + 2du dρ + γ
  extends to ρ = 0, g̃⁻¹(dρ, dρ) = ρ² vanishes there, and every point of {ρ = 0} ends an outgoing
  ray u = const. Also R_(g̃) = 0 and ∇̃^μ∇̃_μρ = 2ρ, consistent with R_g = 0.
- Schwarzschild in outgoing Eddington–Finkelstein form (§3.4), ρ = 1/r:
  ρ²g = −(1 − 2Mρ)ρ²du² + 2du dρ + γ, null at ρ = 0.
- De Sitter space ℝ ×_(cosh) S³ with conformal time T, dT = dt/cosh t: g = cosh²t(−dT² + γ_(S³)),
  Ω = cos T and g̃⁻¹(dΩ, dΩ) = −sin²T = −1 at T = π/2. This matches −R_g/12 for R_g = 12 (Λ = 3).
- Spherical null infinity of Minkowski space with ũ = arctan(t − r), ṽ = arctan(t + r):
  ℐ⁺_Q = {(ũ, π/2) : |ũ| < π/2}. Since ũ = (T − R)/2 and ṽ = (T + R)/2, this is the curve
  T = π − R of WaveEquationsOnLorentzianManifolds §11.2.
- For the Schwarzschild exterior with ũ = arctan(t − r_*), ṽ = arctan(t + r_*), Q = (−π/2, π/2)²,
  U = (−π/2, π/2) and v* ≡ π/2. Each ũ ∈ U labels the outgoing ray that ends on the generator
  {u = tan ũ} × S² of the completion with ρ = 1/r in the outgoing coordinates (u, ρ, ω) above.
- Dimension 2: de Sitter space −dt² + cosh²t dθ² on ℝ × S¹ solves G + Λg = 0 with Λ = 0, since G
  vanishes identically for N = 2, while T with dT = dt/cosh t and Ω = cos T complete it with
  g̃ = −dT² + dθ² and g̃⁻¹(dΩ, dΩ) = −sin²T = −1 at T = π/2. The boundary is spacelike although
  Λ = 0. The transformation law still holds: Ω²R_(g̃) + 2Ω∇̃^μ∇̃_μΩ − 2g̃⁻¹(dΩ, dΩ) is
  2cos²T + 2sin²T = 2, the scalar curvature of the unit de Sitter plane.

### 5.2 Affine completeness of future null infinity

Let (M, g) be a time-oriented spacetime of dimension 4. An *asymptotically flat null hypersurface*
is (H, L, s) with the following structure, which makes precise the term that
Rodnianski–Shlapentokh-Rothman Definition 1.1 uses without defining it:

- H an embedded null hypersurface (LorentzianGeometry §4.2);
- L a future-directed null vector field tangent to H with ∇_L L = 0;
- s : H → [s₀, ∞) smooth with L(s) = 1, such that each generator meets each level set S_s exactly
  once and is complete to the future, each S_s is a spacelike 2-sphere, and the area radius
  (Area(S_s)/4π)^(1/2) tends to ∞ as s → ∞.

The transversal field L̲ is the future-directed null field on H normal to the S_s with
g(L, L̲) = −2; Definition 1.1 there asks only transversality, and normality to the S_s is what
makes L̲ unique. For p ∈ H let ℓ(p) ∈ (0, ∞] be the supremum of the domain of the maximal geodesic
with initial velocity L̲(p), its *affine length*. For a subset E ⊆ M let ℓ_E(p) be the supremum of
the s′ such that this geodesic stays in E on [0, s′).

- ℐ⁺ is *incomplete along H* if there are A < ∞, s_i → ∞ and p_i ∈ S_(s_i) with ℓ(p_i) < A. It is
  *complete along H* otherwise, that is, if inf over S_s of ℓ tends to ∞.
- ℐ⁺ is *E-complete along H* if inf over S_s of ℓ_E tends to ∞. For a spherically symmetric
  spacetime, an outgoing cone H and E of form (d) of §5.3 below, this is Christodoulou's
  completeness condition as Dafermos 2005 §5.4 and Kommemi 2013 Theorem 1.1, part III, state it.

Completeness and E-completeness are properties of the structure (H, L, s): other spheres on H have
another transversal field (Checks). In `Suggested.lean`, for a metric g written in linear
coordinates, the geodesic equation γ″ + Γ(γ′, γ′) = 0 with Tau Ceti's Christoffel symbols of the
second kind (for which ∇_u V = DV(u) + Γ(u, V)) is `IsCoordinateGeodesicOn`, and the forward
existence times of geodesics in an open set U from p with velocity w form `forwardGeodesicTimes`,
whose least upper bound is ℓ(p) when U is the spacetime and ℓ_E(p) when U is E. Prove:

- E-completeness implies completeness, since ℓ_E ≤ ℓ.
- **Constant rescaling.** If f > 0 and b are constants, (H, fL, s/f + b) is such a structure with
  the same spheres S_s. Its transversal field is L̲/f and its affine lengths ℓ and ℓ_E are f times
  those of (H, L, s), so completeness, incompleteness and E-completeness are unchanged.
- **Spherical case.** For an outgoing cone {u = u₀} of a spherically symmetric spacetime along
  which r → ∞, L = Ω⁻²∂_v is affine, L̲ = 4∂_u, and L̲ is parallel along the generators.
- **Schwarzschild.** Let M > 0, take the ingoing Kerr-star extension of §3.2 with a = e = Λ = 0,
  g = −(1 − 2M/r)dv² + 2dv dr + r²γ on r > 0, and an outgoing cone H = {u = u₀, r ≥ r₁}, r₁ > 2M,
  with L = ∂_r and s = r in the outgoing chart (u, r), u = v − 2r_*. At the point of H with
  r = r₀ the transversal field is L̲ = −(1 − 2M/r₀)∂_r in the ingoing chart. Its maximal geodesic
  has affine length ℓ = r₀²/(r₀ − 2M), and ℓ_E = r₀ for E = {r > 2M}
  (`schwarzschild_affineLength`). Both tend to ∞ with r₀, so ℐ⁺ is complete and E-complete
  along H.
- **Minkowski space minus J⁺(0).** In the ingoing chart (v, r) of Minkowski space, J⁺(0) is
  {v ≥ 2r} off the axis. On the outgoing cone u = u₀ = v − 2r with u₀ < 0, at a point with
  r = r₀ > |u₀|/2, the transversal field is L̲ = −∂_r, and the geodesic leaves Minkowski space
  minus J⁺(0) at affine parameter ℓ = |u₀|/2, whatever r₀ (`minkowski_affineLength`). So ℐ⁺ is
  incomplete along H.

Route: in the spherical case ∇_(∂_v)∂_v = (∂_v log Ω²)∂_v, and the Christoffel symbols Γ^a_uv of
−Ω² du dv + r²γ vanish. In the two examples the coefficients g(∂_r, ·) and g(∂_r, ∂_r) of the
ingoing form do not depend on r, so Γ(∂_r, ∂_r) = 0 and the geodesic is the coordinate line
σ ↦ p − σD(r₀)∂_r. Geodesics with given initial data are unique on the open set where g is smooth
and nondegenerate, so the maximal one is this line until it leaves the open set: at r = 0, at
r = 2M for E, and at v = 2r for Minkowski space minus J⁺(0).

*Needs:* §2.1, §2.2, §3.2, §3.4; LorentzianGeometry §4.2–§4.3, §5.4;
SemiRiemannianFoundations §3.2; Tau Ceti `TauCeti.Manifold.christoffelSecondKind`.

**Checks.**

- Schwarzschild. Take the ingoing Kerr-star extension of §3.2 (r > 0) and H = {u = u₀, r ≥ r₁}
  with r₁ > 2M. In outgoing coordinates −D du² − 2du dr + r²γ one has L = ∂_r and L̲ = 2∂_u − D∂_r.
  The conserved quantity Du̇ + ṙ shows that ṙ = −D(r₀) along the ingoing geodesic from r = r₀. It
  reaches r = 0 at affine length r₀/D(r₀) = r₀²/(r₀ − 2M) → ∞, so ℐ⁺ is complete. Its part in
  r > 2M has length (r₀ − 2M)/D(r₀) = r₀ → ∞, so ℐ⁺ is E-complete for E = {r > 2M}. For r₀ = 4M
  the two lengths are 8M and 4M.
- Minkowski space minus J⁺(0), with H = {t − r = u₀, r ≥ r₁}, u₀ < 0 and r₁ > |u₀|/2: L = ∂_r,
  L̲ = 2∂_u − ∂_r, and the ingoing geodesic u = u₀ + 2σ, r = r₀ − σ meets ∂J⁺(0) = {u = 0} at
  σ = |u₀|/2, before reaching the axis. So ℓ = |u₀|/2 for all r₀ and ℐ⁺ is incomplete.
- Full Minkowski space: the same geodesic passes the origin and is complete, so ℓ = ∞ and ℐ⁺ is
  complete.
- Scaling: replacing L by 2L and s by s/2 halves L̲ and doubles every ℓ.
- Spheres matter: on the Minkowski cone H = {t − r = u₀, r ≥ r₁} with L = ∂_r and s = r, let f be
  a smooth positive function on S² that is not constant and s′ = r₁ + (r − r₁)/f(ω). Then
  (H, fL, s′) satisfies every clause, with spheres {r = r₁ + f(ω)τ}, τ ≥ 0. Their transversal
  field is (2/f)∂_u + b∂_r + (2(r − r₁)/(f²r²))∇f, with ∇f the γ-gradient and b fixed by
  g(L̲′, L̲′) = 0. It is not L̲/f = (2/f)∂_u − (1/f)∂_r wherever df ≠ 0 and r > r₁, so a rescaling
  law for every f constant along generators fails.

### 5.3 Escape regions, black holes and event horizons

Let (M, g) be a spacetime. An *escape region* is one of the following past sets:

- (a) for a conformal completion (M̃, g̃, Ω, j): E = j⁻¹(J⁻(∂⁺M̃)), the points from which a
  future-directed causal curve in M̃ reaches the future conformal boundary (Hintz 2026, the
  paragraph after Theorem 3.4);
- (b) for an open subset M_ext ⊆ M, an *exterior*: E = I⁻(M_ext), or its variant J⁻(M_ext)
  (Chruściel–Lopes Costa–Heusler §2.4 and (2.11), with M_ext the orbit of an asymptotic end under
  a stationary Killing flow);
- (c) for a continuous function r : M → ℝ: E = {p : sup over J⁺(p) of r = ∞} (Chen–Klainerman
  Definitions 3.9–3.10);
- (d) for a spherically symmetric M with a double-null chart (u, v) of its quotient and the null
  infinity ℐ⁺_Q of §5.1: E = π⁻¹(J⁻(ℐ⁺_Q) ∩ Q), with J⁻ the causal past in ℝ² for −du dv and the
  centre counted in Q as in §5.1. These are the points whose image (u, v) has u ≤ u′ and
  v ≤ v*(u′) for some u′ ∈ U (Dafermos 2005 §3; Kommemi 2013 Theorem 1.1, parts III and VI;
  Dafermos–Rodnianski §2.5.1).

For an escape region E, the *black-hole region* is B = M ∖ E and the *future event horizon* is the
boundary ∂E in M. With the time-dual escape region E⁻, the white-hole region is M ∖ E⁻ and the
*domain of outer communication* is E ∩ E⁻. A *black-hole spacetime* is (M, g) with a conformal
completion whose future conformal boundary is null, an asymptotically flat null hypersurface H
whose generators end on ℐ⁺, ℐ⁺ E-complete along H for E of form (a), and B ≠ ∅. The four forms
are not identified: comparing them needs a hypothesis supplied by whoever compares them, as in the
comparison of (d) with (c) below.

Prove:

- **Past sets.** Each escape region satisfies J⁻(E) = E, so B is a future set.
- **Open exteriors.** For open M_ext, I⁻(M_ext) = J⁻(M_ext).
- **Horizon.** For form (b) with E ≠ ∅, M, the event horizon ∂I⁻(M_ext) is a closed achronal
  Lipschitz hypersurface with empty edge (time dual of LorentzianGeometry §7.1).
- **Spherical escape regions inside form (c).** Let E be of form (d), and suppose that (i) any two
  points p ≤ q of Q, the centre included, are joined by a curve in Q along which u and v do not
  decrease, and (ii) v < v*(u′) whenever (u, v) ∈ Q, u′ ∈ U and u ≤ u′. Then E lies in the escape
  region of form (c) for the area radius, which is continuous on M by the Centre bullet of §2.1.
  Neither hypothesis can be dropped, and form (c) can be strictly larger (Checks).

Route: for (c), J⁺(q) ⊆ J⁺(p) when p ≤ q. For open exteriors, push-up (LorentzianGeometry §5.2):
q ≤ p ∈ M_ext and p ≪ p′ ∈ M_ext give q ≪ p′. For (d), u ∘ π and v ∘ π are continuous on M, and
du(X), dv(X) ≥ 0 for future causal X off the centre. The centre is a closed embedded submanifold
of codimension 3 (the Centre bullet of §2.1), so a timelike curve can be moved off it with its
endpoints moved slightly: u and v do not
decrease from p to any point of I⁺(p), and by push-up J⁺(p) lies in the closure of I⁺(p). For the
comparison, take p ∈ E with image (u, v) ≤ (u′, v*(u′)), so v < v*(u′) by (ii). By §5.1 there
are w_k ↑ v*(u′) with (u′, w_k) ∈ Q and r(u′, w_k) → ∞, and by (i) curves from (u, v) to (u′, w_k)
in Q. They lift to future causal curves of M from p, so r is unbounded on J⁺(p).

*Needs:* §2.1, §2.2, §5.1, §5.2; §3.2, §3.5 (Checks); LorentzianGeometry §3.3, §5.2, §7.1, §7.6.

**Checks.**

- Minkowski space: with the completion of §5.1, form (a) gives E = M. With r = |x|, form (c)
  gives E = M. With ũ = arctan(t − r), ṽ = arctan(t + r), the quotient with its centre is
  {−π/2 < ũ ≤ ṽ < π/2}, U = (−π/2, π/2) and v* ≡ π/2, so form (d) gives E = M; (i) holds through
  the path from (ũ, ṽ) up to (ũ, ṽ′) and across to (ũ′, ṽ′), and (ii) holds. There is no black
  hole.
- Reissner–Nordström in the ingoing form of §3.5, with r the area radius. Points with r > r₊ send
  outgoing radial null geodesics to r = ∞. Along future causal curves dr = g(∂_v + D∂_r, ·) ≤ 0 at
  every zero of D, so no curve crosses a horizon outwards. Hence form (c) gives E = {r > r₊} and the
  event horizon {r = r₊}, which is null.
- Schwarzschild in the ingoing chart: g⁻¹(dr, dr) = 1 − 2M/r < 0 for r < 2M, so r decreases along
  future causal curves there and such points lie outside E of form (c).
- Schwarzschild, form (d): on the ingoing extension r > 0 of §3.2 take the Kruskal null coordinates
  V_K = e^(v/4M) and U_K = −e^(−v/4M)(r/2M − 1)e^(r/2M). They chart the quotient onto
  {V_K > 0, U_K V_K < 1}, with g_Q = −(32M³/r)e^(−r/2M)dU_K dV_K and −U_K V_K = (r/2M − 1)e^(r/2M).
  With ũ = arctan U_K and ṽ = arctan V_K, r is unbounded as ṽ ↑ π/2 exactly when U_K < 0, so
  U = (−π/2, 0) and v* ≡ π/2. Form (d) gives E = {U_K < 0} = {r > 2M}, the event horizon
  {r = 2M} and B = {0 < r ≤ 2M}, as form (c) does. The quotient contains every point between two of
  its points in the coordinatewise order and lies in {ṽ < π/2}, so (i) and (ii) hold.
- Minkowski space minus J⁺(0): form (c) gives E = M, because outgoing radial null rays from points
  outside J⁺(0) stay outside it, and form (d) gives E = M as well. So B = ∅, while ℐ⁺ is incomplete
  along the cones of §5.2: an incomplete ℐ⁺ does not produce a black-hole region, and Minkowski
  space, complete with B = ∅, shows that a complete one does not either.
- Form (c) is larger than form (d): on Q = (0, 1)² with Ω = 1 and r(u, v) = 1 + v/(1 − u), the
  spacetime Q × S² with −du dv + r²γ has sup over v of r(u, v) = 1 + 1/(1 − u) < ∞ for each u, so
  U = ∅, ℐ⁺_Q = ∅ and form (d) gives E = ∅. Along the ingoing ray through any point r → ∞ as u ↑ 1,
  so form (c) gives E = M. Here (i) holds and (ii) is vacuous, and the inclusion is strict.
- (ii) is needed. Let χ be smooth on (0, 1), zero on (0, ½] and positive on (½, 1). On
  Q = ((0, ½) × (0, 2)) ∪ ((0, 1) × (0, 1)) with Ω = 1, let r be 1 for u < ½ and
  1 + χ(u)/(1 − v) for v < 1. Then U = (½, 1) and v* ≡ 1. The point (¼, 1) lies in form (d), since
  ¼ ≤ ¾ and 1 ≤ v*(¾), but its causal future lies over [¼, ½) × [1, 2), where r ≡ 1, so it is not in
  form (c). Here (i) holds and (ii) fails at that point.
- (i) is needed. With the same χ, Ω = 1 and r = 1 + χ(u)/(1 − v) on the slit square
  Q = (0, 1)² ∖ ({½} × [¼, 1)), again U = (½, 1), v* ≡ 1, and form (d) gives E = M. Future causal
  curves from (¼, ¼) have u and v nondecreasing and cannot cross the slit, so they stay over
  [¼, ½) × [¼, 1), where r ≡ 1, and that point is not in form (c). Here (ii) holds, as v < 1 on Q,
  and (i) fails for (¼, ¼) ≤ (¾, ½).
- Products: on M = Q × S² with g = g_Q + r²γ, J^±(A × S²) = J^±_Q(A) × S². Causal curves project to
  causal curves of Q, and causal curves of Q lift horizontally. So form (c) for the area radius is
  the preimage of the same form on Q.

### 5.4 Radiation fields

Let (M̃, g̃, Ω, j) be a conformal completion of a spacetime of dimension n + 1 with future null
infinity ℐ⁺. The *radiation field* of a function φ on M is the continuous extension to ℐ⁺, where it
exists, of Ω^(−(n−1)/2)φ transported by j. In spherical symmetry, with a double-null chart and
ℐ⁺_Q as in §5.1, the radiation field of φ is ψ(u) = lim (rφ)(u, v) as v increases to v*(u), for
u ∈ U (the Friedlander field; Angelopoulos–Kehle–Unger (2.19) is the wave equation for rφ, and
WaveEquationsOnLorentzianManifolds §11.3 the radiation field of Minkowski space). Prove:

- **Weight.** Replacing Ω by fΩ multiplies the radiation field by f^(−(n−1)/2) on ℐ⁺.
- **Reduced equation.** In spherical double-null gauge the Einstein–scalar field obeys
  ∂_u∂_v(rφ) = φ∂_u∂_v r − (Ω²r/4)V′(φ), the equation (R5).

Route: direct from the definition; (R5) is in §2.2.

*Needs:* §2.2, §5.1; WaveEquationsOnLorentzianManifolds §11.1–§11.3.

**Checks.**

- Minkowski space: with Ω = ρ = 1/r on the exterior, as in the Checks of §5.1 (the same
  computation with the round metric of S^(n−1) in place of γ), the radiation field at (q₀, ω) is
  lim r^((n−1)/2)φ(q₀ + r, rω). With the Penrose factor Ω_P of WaveEquationsOnLorentzianManifolds
  §11.2, Ω_P/(1/r) → (1 + q₀²)^(−1/2) on ℐ⁺. So the radiation field for 1/r is
  (1 + q₀²)^(−(n−1)/4) times the one for Ω_P, which is the identity of
  WaveEquationsOnLorentzianManifolds §11.3.
- Spherical waves in ℝ^(1,3): φ = (F(t − r) − F(t + r))/r with F(s) = 1/(1 + s²) solves the wave
  equation, rφ → F(u) as v → ∞, and the radiation field is ψ(u) = 1/(1 + u²), with ψ(0) = 1.
- On Minkowski space ∂_u∂_v r = 0, so (R5) with V = 0 says rφ solves ∂_u∂_v(rφ) = 0, as the explicit
  wave does.
- Weight in dimension 4: replacing Ω by 2Ω halves the radiation field.

### Examples

The Penrose completion of Minkowski space; the radial completions of Minkowski and Schwarzschild
exteriors; de Sitter space; Minkowski space minus J⁺(0); Reissner–Nordström with its event
horizon; spherical waves.

### Dependencies

§2.1–§2.2, §3.2, §3.4–§3.5; LorentzianGeometry §3.3–§3.4, §4.2–§4.3, §5.2, §5.4, §7.1, §7.6;
SemiRiemannianFoundations §2.5, §3.2; WaveEquationsOnLorentzianManifolds §11.1–§11.3; Tau Ceti
`TauCeti.Manifold.christoffelSecondKind`; Mathlib `modelWithCornersEuclideanHalfSpace`.

## Layer 6: singular boundaries

### 6.1 Naked singularities

- (a) A *boundary attachment* of a spacetime M is a topological space M̄ containing M as an open
  dense subspace. A point p ∈ M̄ ∖ M is *locally naked* if some future-directed causal curve
  γ : (0, 1] → M has γ(σ) → p as σ ↓ 0. It is *globally naked*, relative to an escape region E of
  §5.3, if such a curve meets E.
- (b) A *naked-singularity spacetime* for an Einstein–matter system is the maximal globally
  hyperbolic development (§4.2) of initial data (§4.1) whose metric ḡ is complete. It must
  contain an asymptotically flat null hypersurface (§5.2) along which ℐ⁺ is incomplete. In the
  *restricted form*, ℐ⁺ is instead not E-complete along it, for E an escape region of form (a) or
  (c) or, for a spherically symmetric development, of form (d). Weak cosmic censorship is stated
  for data that are moreover asymptotically flat (§4.1).

Reading (a) is the one An 2025 uses when a singularity is "not naked even locally" (An 2025 §1 and
Remark 4). Reading (b) is that of Rodnianski–Shlapentokh-Rothman Definition 1.1, which asks only
for complete data. Its restricted form with E of form (d) is that of Kommemi 2013 Theorem 1.1,
part III, which takes the completeness condition from Christodoulou.
Prove:

- A naked-singularity spacetime in form (b) is one in the restricted form, since ℓ_E ≤ ℓ.
- If p is globally naked, a future-directed causal curve from p reaches ∂⁺M̃ in form (a), or
  reaches sets where r is arbitrarily large in form (c), and in form (d) under the hypotheses (i)
  and (ii) of §5.3, where form (d) lies in form (c).

Route: E is a past set; concatenate (LorentzianGeometry §7.6).

*Needs:* §2.1, §3.4, §3.5, §4.1, §4.2, §5.1–§5.3; LorentzianGeometry §3.2–§3.3, §7.6.

**Checks.**

- Negative-mass Schwarzschild, D = 1 + 2|M|/r on r > 0: |Riem|² = 48M²/r⁶ → ∞ as r → 0. Attach the
  line r = 0, each sphere {t} × {0} × S² collapsed to a point p_t. The tortoise coordinate
  r − 2|M| log(r + 2|M|) is finite at 0. So the outgoing radial null geodesic
  t = t₀ + r_*(r) − r_*(0) has past limit p_(t₀) and reaches r = ∞: p_(t₀) is locally and globally
  naked.
- Superextremal Reissner–Nordström, |e| > M > 0: 1/D = r²/(r² − 2Mr + e²) is integrable at 0, so
  r_* is finite there, and the same curves make r = 0 globally naked.
- Schwarzschild with M > 0 in the ingoing chart, with r = 0 attached the same way: r decreases
  along future causal curves in r < 2M, so no future causal curve has a past limit at r = 0. It is
  not locally naked.
- Minkowski space minus J⁺(0) is a globally hyperbolic development of the flat data on {t = −1},
  with ℐ⁺ incomplete (§5.2). It extends properly into Minkowski space, so it is not maximal and not
  a naked-singularity spacetime. The maximality clause is what excludes it.

### 6.2 Weak null singularities

On a smooth manifold M̃, the classes C^(0,1)_loc and C^(1,1)_loc of Lorentzian metrics are the
Hölder classes C^(k,α)_loc of SemiRiemannianFoundations §2.3 with α = 1 and k = 0, 1: in every
chart the components of g̃ are locally Lipschitz, respectively C¹ with locally Lipschitz first
derivatives. For Γ one of these classes or C^l, a *Γ-extension* of a spacetime (M, g) is an
extension in the sense of the Conventions with g̃ of class Γ (Sbierski 2026 Definition 1.1). A
smooth embedded hypersurface N ⊆ M̃ is *null* for a continuous g̃ in the sense of
LorentzianGeometry §4.2, which allows continuous metrics: g̃ restricted to each T_qN is
degenerate. Fix a C⁰-extension ι : M → M̃ and a smooth null hypersurface N ⊆ ∂ι(M).

- (a) *Extension form.* (M, g) is *Γ-inextendible across N* if there is no Γ-extension
  ι′ : M → M̃′ together with a timelike geodesic γ : [0, σ₀) → M, maximal to the right, such that
  ι ∘ γ has a limit point on N and ι′ ∘ γ has a limit point in M̃′ ∖ ι′(M). There is a *weak null
  singularity of class Γ along N* if (M, g) is Γ-inextendible across N. Sbierski's default class is
  C^(1,1)_loc (Sbierski 2026 §2.1.2). The notion depends on the C⁰-extension ι.
- (b) *Gauge form* (Luk 2018 §1 and Theorem 1). The Christoffel symbols of g are *not locally
  square integrable at q ∈ N* if, for a chart (V, x) of M̃ at q, every neighbourhood W ⊆ V of q
  has Σ ∫ over ι(M) ∩ W of |Γ^k_ij(ι_*g)|² dx = ∞. There is a *weak null singularity in the
  gauge form along N* if this holds at every point of N.

Prove:

- **Strengths.** Every C^(1,1)_loc-extension is a C^(0,1)_loc-extension, and every C²-extension is a
  C^(1,1)_loc-extension (SemiRiemannianFoundations §2.3). So C^(0,1)_loc-inextendibility across N
  implies C^(1,1)_loc-inextendibility across N, which implies C²-inextendibility across N.
- **Charts.** The condition in (b) does not depend on the smooth chart at q.
- **Lipschitz metrics.** If g̃ is of class C^(0,1)_loc near q, the Christoffel symbols of ι_*g are
  bounded near q on ι(M), so (b) fails at q.

Route: under a smooth change of chart the Christoffel symbols change by Jacobian factors and the
second derivatives of the change, all smooth and bounded near q, and the Lebesgue measures are
comparable. Lipschitz components have derivatives bounded by their local Lipschitz constants.

*Needs:* §2.2 (Checks), §4.2; LorentzianGeometry §4.2, §7.4; SemiRiemannianFoundations §2.3, §2.7,
§3.2; Mathlib `LocallyLipschitzOn`, `MeasureTheory.MemLp`.

**Checks.**

- {t < x} in Minkowski space ℝ^(1,1), with the inclusion as ι and N = {t = x}: the inclusion is a
  C^∞-extension in which every timelike geodesic with a limit point on N has one, so (a) fails for
  every class. The Christoffel symbols vanish, so (b) fails too.
- On M = (0, 1) × (v₀ − 1, v₀) × S² take −du dv + r²γ with r = 1 + u(v₀ − v)^(1/2). Extending r by 1
  for v ≥ v₀ gives a C⁰-extension in which N = {v = v₀} is null (g̃⁻¹(dv, dv) = 0). Here
  Γ^u_AB = 2r∂_v r γ_AB and ∂_v r = −u/(2(v₀ − v)^(1/2)), so
  ∫ (∂_v r)² dv = (u²/4)∫ (v₀ − v)⁻¹dv = ∞ near v₀ for u > 0. This is a weak null singularity in the
  gauge form along N. Whether (a) holds is not decided here.
- Threshold: on {u < 0} ⊂ ℝ⁴ take −2du dv + (1 + |u|^α)(dx² + dy²), with N = {u = 0}. Then
  Γ^v_xx = ½∂_u(1 + |u|^α) and ∫ from −1 to 0 of |u|^(2α−2)du is finite exactly when α > ½. So (b)
  holds for 0 < α ≤ ½ and fails for α > ½. An L¹ version would put the threshold at α > 0 and a
  bounded version at α ≥ 1.

### Examples

Negative-mass Schwarzschild and superextremal Reissner–Nordström (naked); positive-mass
Schwarzschild (not naked); half-spaces of Minkowski space; spherically symmetric and plane-symmetric
metrics that are continuous but not Lipschitz at a null boundary.

### Dependencies

§2.1–§2.2, §3.4–§3.5, §4.1–§4.2, §5.1–§5.3; LorentzianGeometry §3.2–§3.3, §4.2, §7.4, §7.6;
SemiRiemannianFoundations §2.3, §2.7, §3.2; Mathlib `LocallyLipschitzOn`, `MeasureTheory.MemLp`.

## Downstream consumers

LorentzianGeometry and WaveEquationsOnLorentzianManifolds name general-relativity roadmaps among
their consumers. Roadmaps on the following results would state their theorems in this vocabulary:

- stability of extremal Reissner–Nordström in spherical symmetry would use Layers 1–2,
  §3.4–§3.5, §4.3 and §5.2–§5.4 (Angelopoulos–Kehle–Unger);
- regularity of event horizons in perturbations of Kerr and of Kerr–Newman would use §3.1–§3.3
  and §5.3 (Chen–Klainerman, Hintz 2026);
- Klein–Gordon decay on Reissner–Nordström would use §3.4–§3.5
  (Shlapentokh-Rothman–Van de Moortel);
- stability of the Kerr–(Newman–)de Sitter family would use §3.1–§3.3 and §4.2 (Hintz 2018,
  Hintz–Vasy);
- the Kerr interior and the C⁰-stability of the Cauchy horizon would use §3.2–§3.3 and §4.2
  (Dafermos–Luk);
- naked singularities and their censoring would use §4.1–§4.3, §5.2 and §6.1
  (Rodnianski–Shlapentokh-Rothman, An 2025);
- weak null singularities and their inextendibility would use §6.2 (Luk 2018, Sbierski 2026);
- characteristic gluing to Kerr would use §3.3 and §4.3 (Aretakis–Czimek–Rodnianski).

## Scope and ownership

**Owned here.** The eighteen sections above:

- the Einstein–scalar field system with a potential (§1.1) and the Einstein–Maxwell–scalar system
  with Λ and a potential (§1.2);
- spherically symmetric spacetimes, the area radius, the Hawking mass and its renormalisations
  (§2.1), and the reduced equations in spherical double-null gauge (§2.2);
- the Kerr–Newman–(anti-)de Sitter metrics, Kerr-star charts, the Kerr–Schild, boosted and
  rotated families, tortoise coordinates and the Reissner–Nordström–(anti-)de Sitter family
  (Layer 3);
- Einstein–matter systems with their initial data and asymptotically flat data (§4.1);
  globally hyperbolic, future and maximal developments (§4.2); characteristic data and
  developments, reduced developments and Q_max (§4.3);
- conformal completions, future conformal boundaries, null infinity and spherical null infinity
  (§5.1); asymptotically flat null hypersurfaces and the completeness of null infinity (§5.2);
  escape regions, black-hole regions, event horizons, domains of outer communication and
  black-hole spacetimes (§5.3); radiation fields (§5.4);
- naked singularities (§6.1) and weak null singularities in their extension and gauge forms,
  with Γ-extensions for the locally Lipschitz classes of SemiRiemannianFoundations §2.3 (§6.2).

No other roadmap defines any of these, and the pinned libraries have none of them: Tau Ceti's
asymptotically Euclidean flux treats the spatial Schwarzschild metric, a Riemannian metric, not the
spacetime. LorentzianGeometry assigns matter models, maximal developments, null infinity,
black-hole regions and families beyond Schwarzschild to roadmaps that consume it.

Two carriers of `Suggested.lean` are kept beside Riemannian notions of the pinned Tau Ceti.
`metricDivergence` contracts through the inverse of a nondegenerate metric, while
`CovariantDerivative.divergenceBilinearTensor` contracts through a Riemannian bundle metric and so
does not apply to a Lorentzian metric. `IsCoordinateGeodesicOn` is the geodesic equation of a
metric in linear coordinates, while `TauCeti.Manifold.IsGeodesicCurveOn` is the geodesic predicate
of a Riemannian metric; geodesics of a semi-Riemannian metric on a manifold are those of
SemiRiemannianFoundations §3.2.

**Cited, not redefined.**

- Lorentzian metrics, time orientations, Hölder classes of metrics, extensions and warped
  products: Tau Ceti, with LorentzianGeometry §2.1, §3.1 and SemiRiemannianFoundations §2.3,
  §2.6–§2.7.
- Causal curves, causal relations, push-up, achronal boundaries, Cauchy surfaces, global
  hyperbolicity and domains of dependence in subsets: LorentzianGeometry §3.2–§3.4, §5.2, §7.1–§7.3,
  §7.6.
- Null hypersurfaces, double null foliations, generators, null expansion and the Raychaudhuri
  equation: LorentzianGeometry §4.2–§4.4, §8.2.
- Curvature conventions, the Einstein tensor, contracted Bianchi identity, geodesics and their
  naturality under isometries: SemiRiemannianFoundations §2.4–§2.5, §3.2–§3.3.
- The Schwarzschild exterior and the de Sitter and anti-de Sitter models: LorentzianGeometry §2.2.
- Initial data sets, the constraint map, induced data and the scalar and electromagnetic sources:
  EinsteinConstraintEquations §1.1, §11.1, §11.3. Asymptotically Euclidean ends: PositiveMass §0.1.
- The Klein–Gordon operator, the Hodge star and codifferential: WaveEquationsOnLorentzianManifolds
  §1.3. The Maxwell equations and stress: its §10.1–§10.2, in the local form of its §10.4. The
  Penrose compactification and the radiation field of Minkowski space: its §11.2–§11.3.

**Comparison only, no supply.** LocalVariationalFieldTheory §6.1 (the Hilbert stress, compared
with the Maxwell stress in WaveEquationsOnLorentzianManifolds §10.2); CompressibleEulerEquations
§8.1–§8.2 and CompressibleEulerEquationsPartII §3.3, whose developments of Euler data have the same
three clauses as §4.2 and §4.3 (solution, data embedding, domain of dependence).

**Outside this roadmap.**

- Existence and uniqueness theorems: the maximal globally hyperbolic development
  (Choquet-Bruhat–Geroch), local existence for the characteristic problem (Luk 2012), and the
  existence of Q_max (Angelopoulos–Kehle–Unger Proposition 2.6).
- Stability of Minkowski space, Kerr, Reissner–Nordström and their de Sitter versions; weak and
  strong cosmic censorship; regularity of event horizons and the area theorem.
- Sbierski's theorem that curvature blow-up gives C^(0,1)_loc-inextendibility, and Luk's
  construction of weak null singularities.
- The identification of "the Kerr spacetime" with the maximal development of two-ended data,
  uniqueness of Kerr, and the ADM quantities of boosted Kerr used by Aretakis–Czimek–Rodnianski,
  which are attribution only.
- Charged scalar fields, characteristic data for the Maxwell field without symmetry, and
  light-cone data with a regular vertex.

## Exact supplier contracts

### From Mathlib

- `Matrix.specialOrthogonalGroup`, `MulAction`: SO(3) and its action (2.1).
- `Manifold.IsSmoothEmbedding`: data embeddings and extensions (4.2, 4.3, 6.2).
- `modelWithCornersEuclideanHalfSpace`: conformal completions as manifolds with boundary (5.1).
- `Real.log`, `HasDerivAt`, `intervalIntegral.integral_eq_sub_of_hasDerivAt`: tortoise
  coordinates and Kerr-star primitives (3.2, 3.4).
- `HasFDerivAt`: local constancy of the renormalised mass (2.2).
- `LocallyLipschitzOn`, `MeasureTheory.MemLp`: locally Lipschitz metric components and square
  integrability of Christoffel symbols (6.2).
- `EuclideanSpace.proj`, `EuclideanSpace.single`, `EuclideanSpace.basisFun`,
  `TopologicalSpace.Opens`: the coordinates of `Suggested.lean` and the open subsets of ℝ⁴ as
  manifolds (Conventions, 3.1, 3.2, 5.2).
- `ContinuousLinearMap.smulRight`, `ContinuousLinearMap.inverse`, `LinearMap.trace`,
  `LinearMap.toMatrix₂`, `fderiv`, `IsLUB`: the coordinate metrics, the inverse metric, the
  Maxwell stress, the divergence, the Hawking mass, the determinant and affine lengths (1.2, 2.1,
  2.2, 3.1, 3.2, 5.2); the inverse of a form that is not invertible is zero, and every use is at a
  nondegenerate form.
- `CovariantDerivative`, `CovariantDerivative.ContMDiffCovariantDerivative`: connections on the
  tangent bundle and their smoothness (1.2, 2.2, 3.1, 3.2).
- `extDeriv`: the exterior derivative, with which the field of a potential agrees (1.2).

### From Tau Ceti

- `TauCeti.Manifold.LorentzianMetric`, `TauCeti.Manifold.LorentzianMetric.TimeOrientation`,
  `TauCeti.Manifold.LorentzianMetric.TimeOrientation.IsFutureCausal`: spacetimes and their time
  orientations (Conventions, every section). The metric class k ranges over smooth, finite and
  analytic regularity, so k = 0 gives the continuous metrics of 6.2.
- `TauCeti.Manifold.ContMDiffNondegenerateMetric.IsExtension`,
  `TauCeti.Manifold.ContMDiffNondegenerateMetric.IsInextendible`: C^l-extensions (Conventions,
  6.2).
- `TauCeti.Manifold.ContMDiffNondegenerateMetric.warpedProdTangentSpace`: the warped products
  Q × S² (2.1, 2.2, 4.3).
- `TauCeti.sphereRoundMetric`: the round metric γ (2.1).
- `TauCeti.minkowskiForm`: the Minkowski metric η of the Kerr–Schild form (3.3).
- `TauCeti.Manifold.ContMDiffNondegenerateMetric`, `TauCeti.Manifold.LorentzianMetric` (with an
  analytic class `ω`), `TauCeti.Manifold.ContMDiffNondegenerateMetric.IsLeviCivitaConnection`: the
  metrics of `Suggested.lean` on open subsets of ℝ⁴ and their Levi-Civita connections (2.2, 3.1,
  3.2).
- `CovariantDerivative.ricciTensor`: the Ricci tensor `Ric(u, v) = tr(w ↦ R(w, u)v)` of a smooth
  connection (2.2, 3.1, 3.2).
- `CovariantDerivative.derivBilinearTensor`: the covariant derivative of a field of bilinear forms,
  `(∇_v F)(σ, τ)`, which is zero when F does not pair differentiable fields to differentiable
  functions; the fields of `Suggested.lean` are smooth on their domains (1.2, 3.1, 3.2).
- `TauCeti.Manifold.christoffelSecondKind`: the Christoffel symbols of a metric in linear
  coordinates, with `∇_u V = DV(u) + Γ(u, V)` (5.2).

### From TauCetiRoadmap.LorentzianGeometry

- §1.2 (time cones): orthochronous maps (3.3); open convex time cones and positive definiteness
  on the orthogonal complement of a timelike vector, for the centre (2.1).
- §2.1–§2.2 (the shared metric carrier; Schwarzschild, de Sitter and anti-de Sitter models):
  Checks of 2.1, 3.1.
- §3.1–§3.4 (time orientations, causal curves, causal relations, conformal transport): every
  section from 2.1 on.
- §4.1 (spacelike hypersurfaces, induced data, constraint equations): 1.1, 4.1, 4.2.
- §4.2–§4.4 (null hypersurfaces, optical functions, double null foliations with corners,
  generators, null expansion): 2.2, 4.3, 5.2; §4.2 also for null hypersurfaces of continuous
  metrics (6.2).
- §5.2 (push-up) and §5.4 (conformal null geodesics and affine parameters): 5.1–5.3.
- §7.1–§7.3 (achronal boundaries, Cauchy surfaces, global hyperbolicity): 4.2, 5.3.
- §7.4 (continuous inextendibility): 6.2.
- §7.6 (causal curves and domains of dependence in subsets of manifolds with boundary or
  corners): future and characteristic developments (4.2, 4.3) and causal pasts in completions
  (5.1, 5.3).
- §8.2 (Raychaudhuri equations): Check of 2.2.

### From TauCetiRoadmap.SemiRiemannianFoundations

- §2.3 (Hölder classes `C^{k,α}_loc` of metrics, with α = 1 and k = 0, 1): the classes
  C^(0,1)_loc and C^(1,1)_loc and their inclusions (6.2).
- §2.4 (Levi-Civita connection, compatible with restriction and local isometries): 2.1, 4.2,
  4.3.
- §2.5 (curvature identities, Einstein tensor, vacuum with Λ, contracted Bianchi identity): 1.1,
  1.2, 3.1, 5.1.
- §2.6 (warped products): 2.1, 2.2.
- §2.7 (extensions and inextendibility): 4.2, 6.2.
- §3.2 (geodesics, maximal flow and uniqueness): 2.1, 4.2, 5.2.
- §3.3 (naturality of the geodesic flow and the exponential map under local affine
  diffeomorphisms and restriction): isometries map geodesics to geodesics and commute with the
  exponential map (2.1, 4.2, 4.3).
- §3.4 (normal neighbourhoods): the exponential map at a point of the centre as an equivariant
  diffeomorphism near 0 (2.1).

### From TauCetiRoadmap.EinsteinConstraintEquations

- §1.1 (initial data sets, constraint map, induced data, cosmological constant): 4.1, 4.2.
- §5.1 (asymptotically Euclidean data in weighted spaces): interface Check of 4.1.
- §11.1 (Einstein–scalar sources) and §11.3 (Einstein–Maxwell data in dimension three): Checks of
  1.1, 1.2 and the instances of 4.1.

### From TauCetiRoadmap.PositiveMass

- §0.1 (asymptotically Euclidean ends and finite-ended structures): asymptotically flat data (4.1).

### From TauCetiRoadmap.WaveEquationsOnLorentzianManifolds

- Conventions and §1.3 (the sign of □_g, Klein–Gordon operator, Hodge star, codifferential): 1.1,
  1.2, 3.5.
- §10.2 (the Maxwell energy–momentum tensor): 1.2.
- §10.4 (Maxwell's equations without global hyperbolicity): on a spacetime that need not be
  globally hyperbolic, dF = 0 and δF = j force δj = 0, and the Maxwell tensor is symmetric, has
  trace (1 − N/4)F_αβF^αβ, satisfies the dominant energy condition and has ∇^μT_μν = −F_ναj^α. Used
  by 1.2 and through it by Layers 2–6.
- §11.1–§11.3 (conformal covariance, the Penrose compactification of Minkowski space, the
  radiation field): Checks of 5.1 and 5.4.

## References

- Y. Angelopoulos, C. Kehle, R. Unger, *Nonlinear stability of extremal Reissner–Nordström black
  holes in spherical symmetry*, Forum Math. Pi 14 (2026); arXiv:2410.16234v2 (AKU26).
- X. Chen, S. Klainerman, *Regularity of the future event horizon in perturbations of Kerr*, Duke
  Math. J. 175 (2026); arXiv:2409.05700v1 (CK26).
- P. Hintz, *Horizons of some asymptotically stationary spacetimes*, Duke Math. J. 175 (2026),
  1345–1361; arXiv:2411.12568v1 (Hin26).
- Y. Shlapentokh-Rothman, M. Van de Moortel, *Polynomial time decay for solutions of the
  Klein–Gordon equation on a subextremal Reissner–Nordström black hole*, Duke Math. J. 175 (2026),
  1–134; arXiv:2401.00048v1 (SRVdM26).
- X. An, *Naked singularity censoring with anisotropic apparent horizon*, Ann. of Math. 201 (2025),
  775–908; arXiv:2401.02003v1 (An25).
- M. Dafermos, J. Luk, *The interior of dynamical vacuum black holes I: the C⁰-stability of the
  Kerr Cauchy horizon*, Ann. of Math. 202 (2025), 309–630; arXiv:1710.01722v1 (DL25).
- J. Sbierski, *Lipschitz inextendibility of weak null singularities from curvature blow-up*,
  Invent. Math. 243 (2026); arXiv:2409.18838v2 (Sbi26).
- I. Rodnianski, Y. Shlapentokh-Rothman, *Naked singularities for the Einstein vacuum equations:
  the exterior solution*, Ann. of Math. 198 (2023); arXiv:1912.08478v2 (RSR23).
- S. Aretakis, S. Czimek, I. Rodnianski, *The characteristic gluing problem for the Einstein
  equations and applications*, Duke Math. J. 174 (2025), 355–403; arXiv:2107.02441v1 (ACR25).
- M. Dafermos, I. Rodnianski, *Lectures on black holes and linear waves*, Clay Math. Proc. 17
  (2013), 97–205; arXiv:0811.0354v1 (DR08).
- J. Kommemi, *The global structure of spherically symmetric charged scalar field spacetimes*,
  Comm. Math. Phys. 323 (2013), 35–106; arXiv:1107.0949v2 (Kom13).
- M. Dafermos, *Spherically symmetric spacetimes with a trapped surface*, Class. Quantum Grav. 22
  (2005), 2221–2232; arXiv:gr-qc/0403032v2 (Daf05).
- J. Sbierski, *On the existence of a maximal Cauchy development for the Einstein equations — a
  dezornification*, Ann. Henri Poincaré 17 (2016), 301–329; arXiv:1309.7591v3 (Sbi16).
- P. T. Chruściel, J. Lopes Costa, M. Heusler, *Stationary black holes: uniqueness and beyond*,
  Living Rev. Relativity 15 (2012), 7; arXiv:1205.6112v1 (CCH12).
- J. Luk, *Weak null singularities in general relativity*, J. Amer. Math. Soc. 31 (2018), 1–63;
  arXiv:1311.4970v3 (Luk18).
- P. Hintz, *Non-linear stability of the Kerr–Newman–de Sitter family of charged black holes*,
  Ann. PDE 4 (2018), 11; arXiv:1612.04489v2 (Hin18).
- P. Hintz, A. Vasy, *The global non-linear stability of the Kerr–de Sitter family of black holes*,
  Acta Math. 220 (2018), 1–206; arXiv:1606.04014v2 (HV18).
- J. Luk, *On the local existence for the characteristic initial value problem in general
  relativity*, Int. Math. Res. Not. IMRN 2012, 4625–4678; arXiv:1107.0898v1 (Luk12).
- P. T. Chruściel, E. Delay, *On mapping properties of the general relativistic constraints
  operator in weighted function spaces, with applications*, Mém. Soc. Math. Fr. 94 (2003), 1–103;
  arXiv:gr-qc/0301073v2 (CD03).
- M. Visser, *The Kerr spacetime: a brief introduction*, in *The Kerr spacetime: rotating black
  holes in general relativity*, Cambridge Univ. Press (2009); arXiv:0706.0622v3 (Vis07).
