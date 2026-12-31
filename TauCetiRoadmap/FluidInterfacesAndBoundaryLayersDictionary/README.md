# Roadmap: fluid interfaces and boundary layers, a dictionary

**Summary.** This roadmap defines the objects in which research on incompressible flow at walls
and at interfaces states its theorems, each in the generality those theorems need, with the
elementary facts and computed Checks that pin every convention. It covers the settings that
IncompressibleFluids leaves out: domains with walls and their boundary conditions, the periodic
channel and the solenoidal spaces of an open set; flows bounded by walls, among them shear flows,
Yudovich solutions with circulation data and the Stokes operator; material interfaces and vortex
sheets; generalized SQG laws and patches; the water-wave equations with the Taylor coefficient and
the Rayleigh–Taylor condition; steady water waves with vorticity, solitary and overhanging; and the
Prandtl boundary-layer equations with the Blasius and Falkner–Skan profiles. Space is ℝ^d with
Lebesgue measure, a field on a domain is identified with its extension by zero, and the density is
one. The roadmap states no theorem of the research papers it cites: existence, stability,
singularity formation and boundary-layer justification lie outside it.

Its headline theorems are these.

1. **Solenoidal fields on Lipschitz domains.** If Ω ⊆ ℝ^d is a bounded Lipschitz domain and
   1 < p < ∞, the closure of the smooth compactly supported divergence-free fields in Lᵖ(Ω) is
   the space of fields u ∈ Lᵖ(Ω)^d with ∫_Ω u·∇φ = 0 for every test function φ on ℝ^d. On a slit
   disc the two spaces differ.
2. **The Stokes operator on an open set.** For every open Ω ⊆ ℝ^d, let V(Ω) be the closure of the
   solenoidal test fields of Ω in W^(1,2). The operator A on L²_σ(Ω) with Au = f exactly when
   u ∈ V(Ω) and ∫ ∇u : ∇v = −∫ f·v for every v ∈ V(Ω) is self-adjoint and nonpositive, and every
   λ > 0 lies in its resolvent set. No regularity of Ω is assumed. On Ω = ℝ^d, A is the Laplacian
   on H²_σ, the generator of the whole-space Stokes semigroup at unit viscosity.
3. **The generalized SQG kernel.** For 0 ≤ α < 1/2 and a real Schwartz function θ on ℝ², the
   velocity u = −∇^⊥(−Δ)^(−1+α)θ defined by its Fourier symbol is
   C_α ∫ (x − y)^⊥ |x − y|^(−2−2α) θ(y) dy with C_α = 4^α Γ(1 + α)/(2π Γ(1 − α)), and
   C₀ = C_(1/2) = 1/(2π).
4. **The Blasius profile.** For U_∞, ν > 0, x₀ ∈ ℝ and f ∈ C³(ℝ), the field U = U_∞ f′(z),
   V = ½√(νU_∞/(x + x₀)) (z f′(z) − f(z)), z = y√(U_∞/(ν(x + x₀))), is divergence-free on
   {x > −x₀, y > 0}. It solves the stationary Prandtl equations with constant pressure exactly
   when f‴ + f f″/2 = 0 on (0, ∞).

**How it sits in Tau Ceti.** IncompressibleFluids owns the whole-space objects this roadmap widens:
weak divergence, the solenoidal spaces of ℝ^d, the Biot–Savart law, the planar Yudovich solution
and the Stokes semigroup, all Tau Ceti declarations, each recovered here on the whole space, the
Stokes semigroup by a theorem. PDE
supplies Sobolev spaces on open sets, Lipschitz domains, trace, extension and the weak Dirichlet
problem. EllipticSystemsAndElasticity supplies Bogovskiĭ's operator, de Rham's theorem and the
stationary Stokes system, the route of the first headline and the test of the second.
RieszPotentialTheory supplies the Fourier transforms of the Riesz kernels behind the constant
C_α. Tau Ceti's operators of closed forms give the Stokes operator its self-adjointness and its
resolvent.

**Layer guide.** The layers below run from walls to boundary layers.

- Layer 1 defines the walls: periodic slabs, the no-penetration condition with the solenoidal
  spaces, and the no-slip condition.
- Layer 2 defines flows bounded by walls: distributional Euler solutions, shear flows, Yudovich
  solutions on planar domains and the Stokes operator.
- Layer 3 defines material interfaces: the kinematic condition and vortex sheets.
- Layer 4 defines the generalized SQG laws and patch solutions.
- Layer 5 defines the water-wave equations, the Taylor coefficient and the Rayleigh–Taylor sign
  condition.
- Layer 6 defines steady free-surface flows: vorticity functions, the Bernoulli condition, steady
  water waves, solitary waves and overhanging waves.
- Layer 7 defines the Prandtl equations, the Prandtl scaling and the similarity profiles.

## Conventions

- **Space and measure.** ℝ^d is a d-dimensional real inner product space with its Lebesgue measure
  (Mathlib's `MeasureTheory.volume`), for instance Mathlib's `EuclideanSpace ℝ (Fin d)`; every
  statement is invariant under linear isometries, so the choice does not matter. A domain is an open
  set, not necessarily bounded or connected. A C¹ domain, or a domain with C¹ boundary, is one whose
  frontier has at every point the local-graph description of PDE §1.6 (after a translation and a
  linear isometry, the domain near the point is the region above a graph) with a C¹ graph function;
  a bounded C¹ domain is a Lipschitz domain (Tau Ceti
  `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff`). A function on Ω is identified
  with its extension by zero whenever a statement needs a function on ℝ^d. The dimension is d ≥ 2
  unless stated; the statements of §1.2 and §2.4 hold for every d ≥ 1, trivially for d = 1, where
  the solenoidal test fields vanish. Density is one, gravity is −g e_d with g ≥ 0, and n is the
  outward unit normal of the fluid region.
- **Tensors.** IncompressibleFluids' index conventions: (∇u)_jk = ∂_k u_j, (u ⊗ v)_jk = u_j v_k,
  (div F)_j = Σ_k ∂_k F_jk, A : B = Σ_jk A_jk B_jk (the Hilbert–Schmidt inner product, Tau Ceti
  `ContinuousLinearMap.hilbertSchmidtInner`), and the vorticity tensor is ∇u − (∇u)ᵀ. On a domain
  and for 1 ≤ p < ∞, L^p_σ(Ω) denotes the closure of the solenoidal test fields in Lᵖ, not
  Lᵖ ∩ {div u = 0}; on ℝ^d the two agree for 1 < p < ∞ (§1.2). The exception is p = ∞: L^∞_σ(Ω)
  is the no-penetration subspace of L^∞, and the closure of the solenoidal test fields in L^∞ is
  the separate space C_(0,σ)(Ω) (§1.2).
- **Planar rotation.** ℝ² is an oriented two-dimensional real inner product space, the standard
  orientation of `EuclideanSpace ℝ (Fin 2)` for instance, and J = `Orientation.rightAngleRotation`,
  so x^⊥ = Jx = (−x₂, x₁), ∇^⊥ψ = J∇ψ = (−∂₂ψ, ∂₁ψ), and the scalar vorticity is
  ω = ∂₁u₂ − ∂₂u₁ (`Orientation.scalarVorticity`), with ∇u − (∇u)ᵀ = ωJ. Then
  curl ∇^⊥ψ = Δψ, and K₂(x) = x^⊥/(2π|x|²) (`Orientation.biotSavartKernel`) is ∇^⊥ of
  (2π)⁻¹ log|x|. Time-dependent planar sections write u = ∇^⊥ψ with Δψ = ω. Witness: ψ = |x|²/2
  gives u = x^⊥ and ω = 2 = Δψ.
- **Steady free-surface convention.** §6.1–§6.5 follow the water-wave papers: the velocity of a
  stream function ψ is (ψ_Y, −ψ_X) = −∇^⊥ψ, and the vorticity is −Δψ. Witness: ψ = −cY − Y²/2
  has velocity (−c − Y, 0) and vorticity 1. The conversion to the time-dependent convention is
  ψ ↦ −ψ.
- **The gSQG law.** u = −∇^⊥(−Δ)^(−1+α)θ. At α = 0, ψ = (−Δ)⁻¹θ has Δψ = −θ, and u = −∇^⊥ψ has
  curl u = −Δψ = θ, so θ is the vorticity and u = K₂ ⋆ θ.
- **Sign conventions of the sources.**

  | Source | As written | Here |
  | --- | --- | --- |
  | Zla26 (1.1)–(1.2), Zla25 (1.2)–(1.3) | ∇^⊥ = (∂₂, −∂₁); kernel with y^⊥ = (y₂, −y₁) | their ω or θ is −θ |
  | KYZ17 (1.2) | kernel with v^⊥ = (v₂, −v₁), constant dropped; their operator form u = ∇^⊥(−Δ)^(−1+α)ω of p. 2, with ∇^⊥ = (∂₂, −∂₁), has the opposite sign | their ω in (1.2) is −θ |
  | DEJ24 (3.11) | u = ∇^⊥(−Δ)^(−a)ω on (ℝ/2πℤ)², a ∈ [1/2, ∞), with their exponent α written a here | a = 1 − α, their ω is −θ |
  | DEJ24 (A.4), p. 42 | u = ∇^⊥ψ, ψ = −(−Δ)^(−1/2)ω on (ℝ/2πℤ)², ∇^⊥ = (−∂₂, ∂₁) | α = 1/2, their ω is θ |
  | DEJ24 (3.3)–(3.4), HHM25 (1.1), MZ24 (1.1) | u = ∇^⊥Δ⁻¹ω, ∇^⊥ = (−∂₂, ∂₁) | the convention here |
  | WW24 (2.3a), DdPMW26 p. 1 | velocity (ψ_Y, −ψ_X), which DdPMW26 write ∇^⊥Ψ | the steady convention here |
  | GS26 (1.1) | −Δu + ∇p + λu = F with R(λ) = (λ − A)⁻¹ | A = PΔ ≤ 0 as here |

  Witness for the first row: Zla25's law applied to θ is this roadmap's law applied to −θ,
  because their ∇^⊥ is −J∇.
- **Fourier conventions.** Mathlib's Fourier transform `𝓕` on a finite-dimensional inner product
  space has 2π in the exponent, 𝓕 f (ξ) = ∫ e^(−2πi⟨x,ξ⟩) f(x) dx, with inverse `𝓕⁻`; so ∂_j
  has symbol 2πiξ_j and −Δ has symbol 4π²|ξ|². On a torus ℝ²/Λ the characters are e^(2πi⟨ξ,x⟩)
  with ξ in the dual lattice Λ*. DEJ24 and MZ24 work on (ℝ/2πℤ)², where Λ* = (2π)⁻¹ℤ² and
  k = 2πξ ∈ ℤ², so −Δ e^(ik·x) = |k|² e^(ik·x). Witness: ξ = (1/(2π), 0) is k = (1, 0), and
  −Δ cos x₁ = cos x₁.
- **Curvature.** For a C² hypersurface bounding a fluid region with outward unit normal N, H is
  the sum of the principal curvatures for N, H = tr(w ↦ ∇_w N) (SZ08, p. 4, where it is κ). The
  pressure condition with surface tension σ ≥ 0 is P = σH. Witness: a sphere of radius R bounding
  a ball of fluid has N = x/R, ∇_w N = w/R and H = (d − 1)/R. For a graph Y = η(X) with fluid
  below, H = −η″/(1 + η′²)^(3/2); at the crest of η = −X²/2 it is 1.
- **Bernoulli normalisation.** The dynamic condition is ½|∇ψ|² + gY + σH = Q in the coordinates
  of the problem. WW24 (2.3b) writes ½|∇ψ|² + g(Y − h) = Q′ with Q′ = Q − gh; the form
  |∇ψ|² + 2gy = Q″ with y = Y − h has Q″ = 2Q′. Witness: the laminar flow of speed λ under a
  flat surface at height h has Q = λ²/2 + gh, Q′ = λ²/2 and Q″ = λ².
- **Stokes sign.** The Stokes operator A here is PΔ, nonpositive, as in GS26: (λ − A)u = F means
  −Δu + ∇p + λu = F. IncompressibleFluids §1.4's −ℙΔ is −A, and the generator νΔ of
  IncompressibleFluids §2.2's Stokes semigroup is νA on ℝ^d.
- **Solutions.** A classical solution has every derivative appearing in its equations, and these
  are continuous on the set where the equations are posed. Regularity classes beyond that are
  parameters of the definitions, named where they occur.

## Layer 1: walls and the regions they bound

### 1.1 Periodic slabs and the periodic channel

For d ≥ 2, a lattice Λ ⊆ ℝ^(d−1) and a closed interval J ⊆ ℝ with nonempty interior, bounded or not,
the periodic slab is (ℝ^(d−1)/Λ) × J with the product of the flat metric and the standard metric.
Its interior is (ℝ^(d−1)/Λ) × int J, and it has one boundary component for each finite endpoint of
J. Functions and fields on it are identified with their Λ-periodic lifts to ℝ^(d−1) × J. The
periodic channel of period L > 0 and walls a < b is the case d = 2, Λ = Lℤ, J = [a, b], that is
(ℝ/Lℤ) × [a, b] with Mathlib's `AddCircle` (DEJ24, the setting of Theorem 1.1, p. 3, with L = 2π,
a = 0, b = 1, cited for the setting only, since the source's Appendix A corrects that theorem, as
§2.2 records; MZ24, (1.1), p. 1, on 𝕋 × [0, 1]). J = [0, ∞) gives the periodic half-plane in which
a periodic steady water wave lives (§6.3), and J = ℝ the periodic plane, which has no boundary, of
the periodic water waves of CEG26 (Remark 2.1, p. 5).

*Needs:* Mathlib `AddCircle` and `IsZLattice`, quotients by lattices and product metrics.

- Translations in ℝ^(d−1) descend to isometries of the slab; reflection y ↦ a + b − y is an
  isometry of the channel.
- Lebesgue measure descends to the slab, and integrals over the slab are integrals over a
  fundamental domain of Λ times J.

**Checks.**

- The boundary of the channel is the disjoint union of the two circles y = a and y = b.
- Composition with the quotient map ℝ × [a, b] → (ℝ/Lℤ) × [a, b] is a bijection from the
  continuous functions on the channel onto the continuous L-periodic functions on ℝ × [a, b], and
  such a function is determined by its restriction to [0, L) × [a, b].
- y ↦ a + b − y exchanges the two walls of the channel; the periodic half-plane
  (ℝ/Lℤ) × [0, ∞) has one boundary circle and the periodic plane (ℝ/Lℤ) × ℝ has none.

### 1.2 The no-penetration condition and solenoidal spaces

Let Ω be an open subset of ℝ^d, or of the interior of a periodic slab (then the test functions
below are the smooth compactly supported functions on (ℝ^(d−1)/Λ) × ℝ). A measurable
u : Ω → ℝ^d is integrable up to the boundary if it is integrable on Ω ∩ K for every compact K.
Such a u satisfies the no-penetration condition if ∫_Ω u·∇φ = 0 for every φ ∈ C_c^∞(ℝ^d)
(GS26, (1.9), p. 3; DEJ24, (3.2), p. 18; Zla26, pp. 1–2). Equivalently its extension by zero is
weakly divergence-free on ℝ^d in the sense of IncompressibleFluids §1.1, that is
`TauCeti.IsSolenoidalOn` on the whole space for the indicator extension. Tangential slip is
allowed; the condition does not ask u to be in any global Lᵖ space, since a shear on a strip is
in none.

The spaces, over ℝ, and over ℂ componentwise:

- C^∞_(c,σ)(Ω), the smooth compactly supported divergence-free fields
  (`TestFunction.solenoidalSubmodule`);
- L^p_σ(Ω) for 1 ≤ p < ∞, the closure of C^∞_(c,σ)(Ω) in Lᵖ(Ω)^d;
- for 1 ≤ p ≤ ∞, the no-penetration subspace of Lᵖ(Ω)^d, the Lᵖ fields satisfying the condition,
  which is `TauCeti.solenoidalLp` for the restriction of Lebesgue measure to Ω; for p = ∞ it is
  L^∞_σ(Ω) (GS26, (1.9), p. 3);
- C_(0,σ)(Ω), the closure of C^∞_(c,σ)(Ω) in L^∞(Ω)^d (GS26, p. 4).

Define `solenoidalClosure ν p Ω`, for a measure ν on ℝ^d finite on compact sets and 1 ≤ p ≤ ∞, as
the closure in Lᵖ(ν)^d of the classes of the solenoidal test fields of Ω (Tau Ceti
`TestFunction.ambientToLp`). With ν the restriction of Lebesgue measure to Ω it is L^p_σ(Ω) for
p < ∞ and C_(0,σ)(Ω) for p = ∞; with ν Lebesgue measure on ℝ^d it is the image under extension by
zero of L^p_σ(Ω) for p < ∞ and of C_(0,σ)(Ω) for p = ∞, the form in which §2.4 uses L²_σ(Ω).

*Needs:* IncompressibleFluids §1.1; Tau Ceti `TauCeti.IsSolenoidalOn`,
`TestFunction.solenoidalSubmodule`, `TestFunction.ambientToLp`, `TauCeti.solenoidalLp`,
`TauCeti.topologicalClosure_map_solenoidalSubmodule`, `Set.IsLipschitzDomain`; PDE §1.6;
GeometricMeasureTheory §6.2; EllipticSystemsAndElasticity §2.3 and §3.1; §1.1.

- The last three spaces of the list are closed, L^p_σ(Ω) and the no-penetration subspace in
  Lᵖ(Ω)^d and C_(0,σ)(Ω) in L^∞(Ω)^d; L^p_σ(Ω) lies in the no-penetration subspace of Lᵖ, since
  ∫ v·∇φ = −∫ φ div v = 0 for v ∈ C^∞_(c,σ)(Ω); C_(0,σ)(Ω) ⊆ L^∞_σ(Ω).
- If Ω ⊆ Ω′, extension by zero maps each space of Ω into the same space of Ω′. On a bounded Ω,
  L^q_σ(Ω) ⊆ L^p_σ(Ω) for p ≤ q < ∞ and C_(0,σ)(Ω) ⊆ L^p_σ(Ω) for every p < ∞.
- On Ω = ℝ^d and 1 < p < ∞, L^p_σ(ℝ^d) is the no-penetration subspace, which is
  IncompressibleFluids' Lᵖ_σ(E) (`TauCeti.topologicalClosure_map_solenoidalSubmodule`).
- On a bounded connected Lipschitz domain and 1 < p < ∞, C^∞_(c,σ)(Ω) is dense in
  {v ∈ W^(1,p)_0(Ω)^d : div v = 0} for the W^(1,p) norm. Route: take test fields φ_k → v in
  W^(1,p); div φ_k is a mean-zero test function tending to 0 in Lᵖ, and with Bogovskiĭ's operator
  B of EllipticSystemsAndElasticity §2.3, φ_k − B div φ_k ∈ C^∞_(c,σ)(Ω) and
  ‖B div φ_k‖_(W^(1,p)) ≤ C‖div φ_k‖_p → 0.
- **Headline** (`solenoidalClosure_eq_solenoidalLp_of_isLipschitzDomain`). On a bounded
  Lipschitz domain Ω (PDE §1.6, `Set.IsLipschitzDomain`) and for 1 < p < ∞, L^p_σ(Ω) is the
  no-penetration subspace of Lᵖ(Ω)^d: `solenoidalClosure` for the restriction of Lebesgue measure to
  Ω equals `TauCeti.solenoidalLp` for that measure. Route: Ω has finitely many connected
  components, with pairwise disjoint closures, each a Lipschitz domain with the charts of Ω, since
  in a chart cylinder shrunk until the graph stays inside it Ω is the connected region above the
  graph; a cutoff equal to 1 near one closure and 0 near the others shows that a field satisfies
  the condition exactly when its restriction to each component does, so both spaces are the direct
  sums over the components and Ω may be taken connected. Then a w ∈ L^(p′)(Ω)^d annihilating
  C^∞_(c,σ)(Ω) annihilates the divergence-free part of W^(1,p)_0(Ω)^d by the density above, so de
  Rham's theorem of EllipticSystemsAndElasticity §3.1 gives w = ∇q with q ∈ W^(1,p′)(Ω); PDE §1.6's
  extension operator and mollification approximate q in W^(1,p′)(Ω) by restrictions of C_c^∞(ℝ^d)
  functions, so ∫ u·w = 0 for every u satisfying the condition, and Hahn–Banach concludes.
  Consequently L^∞_σ(Ω) ⊆ L^p_σ(Ω) on such domains.
- That C_(0,σ)(Ω) is the space of divergence-free fields continuous on the closure and zero on
  ∂Ω, for bounded Lipschitz Ω, is a theorem of Abe–Giga (Lemma 6.3, as cited by GS26, p. 4), a
  remark here.

**Checks.**

- For u the restriction to the closure of a bounded Lipschitz domain of a C¹ field on ℝ^d, the
  condition holds exactly when div u = 0 in Ω and u·n = 0 on ∂Ω: the divergence theorem of
  GeometricMeasureTheory §6.2 applied to φu gives ∫_Ω (u·∇φ + φ div u) = ∫_∂Ω φ u·n.
- On the unit disc the rotation x^⊥ satisfies the condition. The uniform flow (1, 0) does not,
  since u·n = cos θ on the circle, although it is divergence-free in the disc.
- Every shear (U(x₂), 0) with U ∈ L¹(a, b) satisfies the condition on the strip ℝ × (a, b):
  integrate ∂₁φ in x₁ first. It lies in no Lᵖ space of the strip, p < ∞, unless U = 0.
- On {|x| > 1} ⊆ ℝ², u = ∇(x₁ + x₁/|x|²) is bounded, harmonic and C¹ up to the circle, and its
  normal component there is (1 − 1/r²) cos θ = 0 at r = 1; by the first Check on the region
  between the circle and a large ball it satisfies the condition. It is the potential flow past a
  disc.
- In the plane, for u = ∇^⊥ψ with ψ the restriction to the closure of a bounded C¹ domain of a C²
  function on ℝ², u is the restriction of a C¹ field and divergence-free, and u·n is the tangential
  derivative of ψ up to sign, so by the first Check the condition holds exactly when ψ is constant
  on each connected component of ∂Ω.
- L^∞_σ(Ω) ≠ C_(0,σ)(Ω): on the unit disc, u = 1_(|x|<1/2) x^⊥ is ∇^⊥ of the Lipschitz radial
  function with derivative r·1_(r<1/2), so its extension by zero is divergence-free on ℝ² and
  u ∈ L^∞_σ; its jump of size 1/2 across r = 1/2 puts it at L^∞ distance at least 1/4 from every
  continuous field.
- The Lipschitz hypothesis is needed. On the slit disc Ω = {|x| < 1} ∖ ([0, 1) × {0}), let
  η ∈ C_c^∞((−1, 1)) be even and not constant on [0, 1), and u = ∇^⊥(η(|x|)) on Ω. Its extension
  by zero is ∇^⊥η(|x|) almost everywhere, so u satisfies the condition and u ∈ L^∞_σ(Ω). With
  θ ∈ (0, 2π) the polar angle and ρ ∈ C_c^∞((0, 1)), φ = ρ(|x|)θ has bounded gradient on Ω, every
  v ∈ C^∞_(c,σ)(Ω) has ∫_Ω v·∇φ = 0, and ∫_Ω u·∇φ = 2π∫₀¹ ρ(r)η′(r) dr, which is nonzero for a
  suitable ρ. So u ∉ L^p_σ(Ω) for every 1 ≤ p < ∞: the field crosses the slit.

### 1.3 The no-slip condition

Let Ω ⊆ ℝ^d be open. A field u ∈ W^(1,1)_loc(Ω)^d satisfies the no-slip condition at fixed walls
if χu ∈ W^(1,1)_0(Ω)^d for every χ ∈ C_c^∞(ℝ^d), with W^(1,p)_0 the closure of test functions of
PDE §1.2 (`TauCeti.W1p0`), componentwise. With a wall velocity b given as the restriction of a
field B ∈ W^(1,1)_loc(ℝ^d)^d, u satisfies the condition with wall velocity b if u − B satisfies
it at fixed walls. For u continuous on the closure of Ω the pointwise form is u = b on ∂Ω. A
time-dependent field satisfies either form if it does for almost every t. The Sobolev form is the
boundary condition of GS26 (1.1), p. 1, and the pointwise form that of IM26 (1.4), p. 2, and of
IM26b (1.2), p. 3.

*Needs:* PDE §1.2 and §1.6; Tau Ceti `TauCeti.W1p0`; §1.2.

- The condition is local: if every point of the closure of Ω has a neighbourhood W such that
  χu ∈ W^(1,1)_0(Ω)^d for every χ ∈ C_c^∞(W), then u satisfies the condition (cover the support of
  a given χ by finitely many such W and the complement of the closure, and split χ with a smooth
  partition of unity). It is preserved by multiplication by smooth functions on ℝ^d and by sums.

**Checks.**

- A field satisfying the no-slip condition at fixed walls and weakly divergence-free on Ω
  satisfies the no-penetration condition of §1.2: for φ ∈ C_c^∞(ℝ^d) take χ = 1 near supp φ, so
  ∫_Ω u·∇φ = ∫_Ω χu·∇φ = −∫_Ω φ div(χu) = −∫_Ω φ div u = 0, the middle step by approximating χu
  in W^(1,1) by test fields.
- In the channel ℝ × (0, 1), plane Couette flow (x₂, 0) satisfies the condition at x₂ = 0 and,
  with wall velocity (1, 0), at x₂ = 1; plane Poiseuille flow (x₂(1 − x₂), 0) satisfies it at both
  fixed walls; the uniform flow (1, 0) satisfies no-penetration and not no-slip.
- On a bounded Lipschitz domain, for u continuous on the closure and in W^(1,p)(Ω)^d with
  1 ≤ p < ∞, the two forms agree: PDE §1.6's trace agrees with restriction on such functions, and
  its kernel is W^(1,p)_0.

### Examples

- The channel (ℝ/2πℤ) × [0, 1] of DEJ24 and 𝕋 × [0, 1] of MZ24.
- The flow past a disc and the shears of a strip, which satisfy no-penetration and lie in no
  global Lᵖ space.
- The field 1_(|x|<1/2) x^⊥ in L^∞_σ ∖ C_(0,σ) of the disc, and the field crossing the slit of
  the slit disc.

### Dependencies

- IncompressibleFluids §1.1 (weak divergence), through Tau Ceti `TauCeti.IsSolenoidalOn`,
  `TestFunction.solenoidalSubmodule`, `TauCeti.solenoidalLp` and
  `TauCeti.topologicalClosure_map_solenoidalSubmodule`.
- PDE §1.2 and §1.6 (W^(1,p)_0, Lipschitz domains, trace, extension), with Tau Ceti
  `TauCeti.W1p0` and `Set.IsLipschitzDomain`.
- GeometricMeasureTheory §6.2 (divergence theorem), for Checks.
- EllipticSystemsAndElasticity §2.3 (Bogovskiĭ's operator) and §3.1 (de Rham's theorem), for the
  two identifications on Lipschitz domains.
- Mathlib `AddCircle`, `IsZLattice`.

## Layer 2: flows bounded by walls

### 2.1 Distributional Euler solutions on open sets and on domains

Let U ⊆ ℝ_t × ℝ^d_x be open and f ∈ L¹_loc(U)^d a force.

- *Velocity–pressure form.* v ∈ L²_loc(U)^d and p ∈ L¹_loc(U) with div_x v = 0 in 𝒟′(U) and
  ∫_U (v·∂_tφ + (v ⊗ v) : ∇_xφ + p div_xφ + f·φ) = 0 for every φ ∈ C_c^∞(U)^d (DLSz09, (1), p. 1,
  in this weak form).
- *Pressure-free form.* v ∈ L²_loc(U)^d with div_x v = 0 in 𝒟′(U) and the same identity without
  the pressure term for every φ ∈ C_c^∞(U)^d with div_x φ = 0 (DLSz09, (2), p. 1; EPP25, p. 3,
  on Ω × (0, T)).
- *On a domain with walls.* U = I × Ω with I an open interval and Ω as in §1.2, v square
  integrable on I′ × (Ω ∩ K) for compact I′ ⊆ I and K ⊆ ℝ^d, and v(t) satisfies the
  no-penetration condition of §1.2 for almost every t (DEJ24, (3.1)–(3.2), p. 18). The walls
  enter only through this condition, since the test fields of the two forms have compact support
  in U.
- A stationary solution is one with v, p and f independent of t on U = ℝ × Ω; equivalently the
  identities hold on Ω with spatial test fields.

The sign of the momentum term is fixed by integrating ∂_t v + div(v ⊗ v) + ∇p = f against φ.

*Needs:* IncompressibleFluids Conventions and §1.1; §1.2.

- Restriction to an open subset of U, translation in space and time, and rotation of space map
  solutions on U to solutions on the image of U, with the force moved in the same way as the
  velocity (a rotation R sends v, p and f to R v(t, R⁻¹x), p(t, R⁻¹x) and R f(t, R⁻¹x)); for Ω in a
  periodic slab the isometries of the slab (§1.1) take the place of translations and rotations of
  space.

**Checks.**

- A classical solution in the sense of IncompressibleFluids' Conventions is a solution in
  velocity–pressure form, and a velocity–pressure solution with v, p ∈ C¹(U) is classical: both
  directions are integration by parts.
- A velocity–pressure solution is a pressure-free solution: divergence-free test fields
  annihilate the pressure term.
- Galilean invariance on U = ℝ × ℝ^d: for c ∈ ℝ^d, (v(t, x − ct) + c, p(t, x − ct)) is again a
  solution, with the force f(t, x − ct). For a force kept fixed it need not be: v = (t x₂², 0) and
  p = 0 solve the equations with f = x₂²e₁, the image for c = e₂ solves them with (x₂ − t)²e₁, and
  the two forces differ by t(t − 2x₂)e₁, whose curl 2t is not zero for t ≠ 0, so no choice of
  pressure makes the image a solution with force f.
- Stationary shears (§2.2) and flat vortex sheets (§3.2) are solutions with f = 0 and constant
  pressure.
  The flat sheet lies in no Lᵖ(ℝ^d), p < ∞, which is why the class is L²_loc.

### 2.2 Shear flows

A horizontal shear is u = (U(x₂), 0) with U ∈ L¹_loc(J), on ℝ² (J = ℝ), on a strip ℝ × J, or on the
periodic slab (ℝ/Lℤ) × J of §1.1, the channel when J = [a, b] (MZ24, (1.1), p. 1; DEJ24, Theorem
2.10, p. 15, and Remark 2.12, p. 16, on the channel (ℝ/2πℤ) × [0, 1]). DEJ24 is cited for the
setting only: the proof of its Theorem 2.10 rests on its Theorem 2.5, and the source's Appendix A
gives a counterexample to the bounds of its Theorems 1.1 and 2.5 (Theorem A.1, p. 37) and replaces
them by Theorem A.3, p. 38, which asks in addition that a vorticity transported by the flow stay
L²-close to a profile f(x₂) with |f′| bounded below; that theorem is the one a consumer states. On
the rectangular torus (ℝ/Lℤ) × (ℝ/L′ℤ) the horizontal shears have L′-periodic profiles U, and the
vertical shears (0, V(x₁)) have L-periodic profiles V. Derivatives of
profiles are weak derivatives. The following properties are separate predicates on a profile:

- strictly monotone on an interval I;
- uniformly monotone on I: U locally Lipschitz on I and, for some c₀ > 0, either U′ ≥ c₀ almost
  everywhere on I (uniformly increasing) or U′ ≤ −c₀ almost everywhere on I (uniformly decreasing)
  (MZ24, Theorem 1.1, hypothesis 1, p. 2, asks U′ ≥ c₀);
- flat near the walls of the channel: U″ = 0 on [a, a + δ] ∪ [b − δ, b] for some δ > 0 (MZ24,
  hypothesis 2, p. 2, asks supp U″ ⊆ [4θ₀, 1 − 4θ₀]).

The spectral and Gevrey hypotheses 3–4 of MZ24 belong to its theorem, not to the definition.

*Needs:* §1.1, §1.2, §1.3, §2.1; IncompressibleFluids §6.1; Mathlib `AddCircle`.

- Horizontal shears are invariant under horizontal translations, and the sum of two shears with
  profiles U and W is the shear with profile U + W.

**Checks.**

- U(y) = y on [0, 1] is uniformly increasing and flat near both walls.
- On (ℝ/2πℤ)² the field (−cos x₂, 0) is a horizontal shear whose profile is not strictly monotone on
  any interval containing 0 or π in its interior. It is the velocity of the steady state ω* = sin(y)
  of DEJ24, Lemma 3.9, under their law (3.11), p. 24, whose ω is −θ here (Conventions): its scalar
  vorticity here is −sin x₂.
- For a C¹ profile, div u = 0, (u·∇)u = 0 and the scalar vorticity is −U′, IncompressibleFluids
  §6.1's shear Check.
- For every U ∈ L²_loc(J) the shear with constant pressure is a stationary solution of §2.1:
  v ⊗ v = U(x₂)² e₁ ⊗ e₁, and ∂₁ of the test field integrates to zero in x₁.
- In the channel every shear with U ∈ L¹(a, b) satisfies no-penetration (§1.2), and a profile
  U ∈ W^(1,1)(a, b) satisfies no-slip at fixed walls (§1.3) exactly when its continuous
  representative has U(a) = U(b) = 0. Continuity does not suffice: U(y) = y(1 − y) sin(1/y) on
  [0, 1] is continuous with U(0) = U(1) = 0, so the shear satisfies the pointwise form, but U′
  contains −(1 − y) cos(1/y)/y, which is not integrable near 0, so χu ∉ W^(1,1) for χ equal to 1
  near a point of the lower wall.
- U(y) = |y| on I = (−1, 1) is Lipschitz with |U′| = 1 almost everywhere, but it is not uniformly
  monotone, since U′ = −1 on (−1, 0) and U′ = 1 on (0, 1), and not monotone: U(−1/2) = U(1/2).
  A predicate asking only |U′| ≥ c₀ would admit it. A uniformly monotone profile is strictly
  monotone, since U(y) − U(x) = ∫ₓʸ U′ for x < y in I.

### 2.3 Yudovich solutions on planar domains

The setting is a connected open Ω ⊆ ℝ² whose complement has finitely many connected components
(ℝ², the half-plane, the disc, annuli and the exterior of finitely many disjoint closed discs among
them), or the interior of the periodic channel of §1.1. The flat torus is not a setting here.

*Velocity of a vorticity.* For w ∈ L¹ ∩ L^∞(Ω), a field u on Ω, square integrable on Ω ∩ K for
every compact K, is a velocity of w if:

- u satisfies the no-penetration condition of §1.2, which includes div u = 0 in Ω;
- its curl is w in 𝒟′(Ω): ∫_Ω u·∇^⊥φ = −∫_Ω wφ for every φ ∈ C_c^∞(Ω);
- when Ω is unbounded and planar, u is bounded outside some ball and its essential supremum over
  Ω ∖ B_R tends to 0 as R → ∞.

Square integrability rather than boundedness is asked because near a reentrant corner the
velocity of a bounded vorticity is unbounded.

Its data are its circulations. For a bounded component K of ℝ² ∖ Ω,
Γ_K(u) = −∫_Ω (u·∇^⊥χ + χw) for any χ ∈ C_c^∞(ℝ²) equal to 1 near K whose support misses the
other components; this does not depend on χ, because two choices differ by a test function of Ω.
In the channel the datum is the mean horizontal velocity (L(b − a))⁻¹ ∫_Ω u₁. A Yudovich
solution carries its data, constant in time; with ψ = 0 on every boundary component the papers
fix the data implicitly (DEJ24, (3.3)–(3.4) and the Biot–Savart law K_M, p. 19).

*Definition.* Given ω₀ ∈ L¹ ∩ L^∞(Ω) and data, a Yudovich solution on [0, T) is a pair (ω, u)
with ω ∈ L^∞(0, T; L¹ ∩ L^∞(Ω)), u(t) a velocity of ω(t) with the given data for almost every t,
and ∫₀^T ∫_Ω ω(∂_tφ + u·∇φ) dx dt + ∫_Ω ω₀ φ(0, ·) dx = 0 for every φ ∈ C_c^∞([0, T) × ℝ²)
restricted to Ω (smooth, compactly supported in t < T and x-periodic in the channel). The test
functions need not vanish on ∂Ω (Zla26, (1.1)–(1.2), p. 1; DEJ24, (3.3)–(3.4), p. 19;
IncompressibleFluids §6.5 for Ω = ℝ²).

On ℝ² (first Check below), in the channel and on bounded connected Lipschitz domains, the conditions
determine u from w and the data. This is a classical theorem, not used here: by no-penetration the
extension by zero of the difference of two velocities is ∇^⊥Ψ with Ψ harmonic in Ω (Weyl's lemma,
PDE §3.1) and constant on each component of the complement (equal constants on the two walls of the
channel, because the mean vanishes), and Green's formula with zero data gives ∫_Ω |∇Ψ|² = 0. On a
slit domain it fails (last Check below). The definition does not use it, which is why the velocity
is part of the pair.

*Needs:* §1.1, §1.2; §2.2, for a Check; IncompressibleFluids §6.1, §6.2 and §6.5; PDE §1.6 and §4.2;
PDE §3.1 (Weyl's lemma and Liouville's theorem), for the first Check; Tau Ceti
`Orientation.IsYudovichSolution`, `Orientation.biotSavartKernel`,
`Orientation.isSolenoidalOn_convolution_biotSavartKernel`,
`TauCeti.PDE.existsUnique_isWeakSolutionDirichlet`,
`TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq`; Mathlib
`InnerProductSpace.bounded_harmonic_on_complex_plane_is_constant`.

- On ℝ², K₂ ⋆ w is a velocity of w, with no data. IncompressibleFluids §6.2 makes it bounded and
  solenoidal with vorticity w, and it tends to 0 at infinity: for 0 < r < R,
  |K₂ ⋆ w(x)| ≤ r‖w‖_∞ + (2πr)⁻¹∫_(B_R(x)) |w| + ‖w‖₁/(2πR), and ∫_(B_R(x)) |w| → 0 as |x| → ∞.
- On the half-plane {x₂ > 0}, the restriction of K₂ ⋆ w̃, with w̃ the odd reflection of w across
  {x₂ = 0}, is a velocity of w (Zla26, (1.2), p. 1).
- On a bounded Ω, ∇^⊥ψ with ψ ∈ W^(1,2)_0(Ω) the weak solution of Δψ = w of PDE §4.2 is a velocity
  of w; its data are its own circulations, and when ℝ² ∖ Ω is connected there are none.
- Velocities of w with the same data differ by a field that is square integrable on Ω ∩ K for every
  compact K, divergence-free and curl-free in Ω, satisfies no-penetration, has zero data and, when Ω
  is unbounded, is bounded outside some ball.

**Checks.**

- For Ω = ℝ² there are no data, and a pair (ω, u) is a Yudovich solution exactly when ω is
  IncompressibleFluids §6.5's Yudovich solution `Orientation.IsYudovichSolution` and u(t) =
  ω(t) ⋆ K₂. The difference v of two velocities is divergence-free and curl-free in 𝒟′(ℝ²), so its
  components are weakly harmonic (Δv₁ = ∂₁ div v − ∂₂ curl v and Δv₂ = ∂₂ div v + ∂₁ curl v);
  by Weyl's lemma (PDE §3.1) v agrees almost everywhere with a harmonic field h. Being continuous,
  h is bounded on every ball and, like v, outside some ball, with its supremum outside B_R tending
  to 0 as R → ∞; so h is constant by Liouville's theorem, and the constant is 0.
- On the unit disc a radial ω₀ gives the stationary solution ω(t) = ω₀: the stream function is
  radial, so u is tangent to circles, and ωu = ∇^⊥F(|x|) with F′ = ωψ′ is divergence-free.
- For a classical solution continuous up to a C¹ boundary, the weak identity with test functions
  not vanishing on ∂Ω follows by integrating by parts, because the boundary term ∫_∂Ω ωφ u·n
  vanishes by no-penetration.
- On the half-plane the second component of K₂ ⋆ w̃ is odd in x₂ and the first is even, so the
  second vanishes on {x₂ = 0} for continuous velocities; extension by zero is divergence-free on
  ℝ².
- The data are needed: on the annulus {1 < |x| < 2}, u = x^⊥/|x|² is a nonzero velocity of w = 0,
  and with χ radial, equal to 1 for |x| ≤ 6/5 and to 0 for |x| ≥ 9/5,
  Γ(u) = −∫ χ′(r)/r dx = −2π(χ(2) − χ(1)) = 2π, the counter-clockwise circulation round the inner
  circle.
- On the channel with walls 0 and 1, a shear (U(y), 0) with Lipschitz profile is a velocity of
  −U′ with mean ∫₀¹ U. A field ∇^⊥ψ with ψ = 0 on both walls has mean
  −∫∫ ∂₂ψ = −∫ (ψ(x, 1) − ψ(x, 0)) dx = 0, so DEJ24's Biot–Savart law K_M and MZ24's perturbations
  have mean zero.
- ω solves Zla26's (1.1) exactly when −ω solves this section's equation on the half-plane, since
  Zla26's ∇^⊥ is −J∇.
- Finitely many complementary components do not suffice for uniqueness. On the slit disc Ω of §1.2,
  whose complement is connected, so that there are no data, let Φ ∈ W^(1,2)_0(D) on the unit disc D
  satisfy ∫_D ∇Φ·∇φ = ∫_(1/4)^(3/4) φ(s, 0) ds for every φ ∈ W^(1,2)_0(D); the right side is bounded
  on W^(1,2)_0(D) by PDE §1.6's trace on the upper half-disc, so Φ exists by Lax–Milgram for right
  sides in H⁻¹ (PDE §4.2), and Φ is not constant, since the right side is not identically zero. Test
  functions of Ω vanish near the slit, so ∇^⊥Φ restricted to Ω has curl 0 in 𝒟′(Ω); its extension by
  zero is ∇^⊥ of the extension of Φ by zero, divergence-free on ℝ². So ∇^⊥Φ is a nonzero velocity of
  w = 0 on Ω.

### 2.4 The Stokes operator with no-slip condition

Let Ω ⊆ ℝ^d be open (d ≥ 1, the case of interest being d ≥ 2), and 𝕜 ∈ {ℝ, ℂ}.

*The L² Stokes operator.* V(Ω) is the closure of C^∞_(c,σ)(Ω) in W^(1,2)_0(Ω)^d, a Hilbert space
for the W^(1,2) inner product. Define `stokesFormSpace Ω` as the closure, in the solenoidal Sobolev
space H¹_σ(ℝ^d) of IncompressibleFluids §1.4 (Tau Ceti `TauCeti.SolenoidalW1p` at p = 2), of the
extensions by zero of the solenoidal test fields of Ω, an element being given by a test field
through `TauCeti.SolenoidalW1p.IsTestField`. Extension by zero preserves the W^(1,2) norm of a test
field, so this closure is V(Ω); the norm of `TauCeti.SolenoidalW1p` measures gradients in the
operator norm, an equivalent norm, which gives the same closure. The map j : V(Ω) → L²_σ(Ω) taking
an element to its field (`TauCeti.SolenoidalW1p.toLpL`) is continuous, injective and of dense
range, with L²_σ(Ω) read in L²(ℝ^d) through extension by zero, `solenoidalClosure volume 2 Ω` of
§1.2. Over ℝ the form q(u, v) = ∫ ∇u : ∇v is Tau Ceti's gradient form
`TauCeti.SolenoidalW1p.gradientForm` for Lebesgue measure, the integral of the Hilbert–Schmidt
inner product of the weak derivatives (`TauCeti.SolenoidalW1p.gradientForm_apply_apply`,
`ContinuousLinearMap.hilbertSchmidtInner`), restricted to V(Ω) in both arguments. It is bounded,
symmetric and nonnegative on the diagonal (`TauCeti.SolenoidalW1p.norm_gradientForm_apply_le`,
`TauCeti.SolenoidalW1p.gradientForm_comm`, `TauCeti.SolenoidalW1p.gradientForm_self_nonneg`); over
ℂ, on the complexified spaces, q(u, v) = ∫ ∇ū : ∇v is its sesquilinear extension, which is
Hermitian. On the diagonal q(u, u) = ‖∇u‖²₂ with Hilbert–Schmidt norms
(`TauCeti.SolenoidalW1p.gradientForm_apply_self`), so q(u, u) + ‖ju‖² = ‖u‖²_(W^(1,2)) for the
Hilbert–Schmidt norm on gradients, and q is shifted coercive with shift 1. The L² Stokes operator A
is minus the operator represented by q along j (Tau Ceti `ContinuousLinearMap.closedFormOperator`):
Au = f exactly when u = jw for some w ∈ V(Ω) with ∫ ∇w : ∇v = −(f, jv) for every v ∈ V(Ω), where
(·, ·) is the L² inner product. Define `IsStokesPair Ω u f` as this condition on u, f ∈ L²(ℝ^d)^d.
No regularity of Ω and no pressure enter; the resolvent of A solves the problem of GS26,
(1.1)–(1.3), p. 1, in weak form. Over ℂ the same construction on the complexified spaces gives the
complex L² Stokes operator, the complexification of the real one, in which the complex sectors of
the remarks below are stated; the solenoidal spaces of Tau Ceti are real, and the headline below is
the real statement.

*The Stokes resolvent problem.* For λ ∈ 𝕜 and F ∈ L¹_loc(Ω)^d, a pair (u, p) with
u ∈ W^(1,1)_loc(Ω)^d satisfying the no-slip condition (§1.3) and p ∈ L¹_loc(Ω) solves it if
−Δu + ∇p + λu = F and div u = 0 in 𝒟′(Ω) (GS26, (1.1), p. 1).

*The Stokes operator in a class.* Let X be one of the spaces of §1.2 and 𝒞 a linear space of pairs
(u, p). The Stokes operator A_(X,𝒞) in X for 𝒞 is the linear relation (multivalued operator) whose
graph is the pairs (u, f) ∈ X × X for which some p makes (u, p) ∈ 𝒞 a solution of the resolvent
problem with λ = 0 and F = −f, that is Δu − ∇p = f. It is single-valued, an operator, exactly when
no (0, p) ∈ 𝒞 has ∇p ∈ X ∖ {0}. Then λ − A_(X,𝒞) is injective exactly when the resolvent problem has
at most one velocity u ∈ X among its solutions in 𝒞, and its range is the set of F ∈ X for which it
has one. For an exterior domain (Ω open and connected with bounded nonempty complement) and
X ∈ {L^∞_σ(Ω), C_(0,σ)(Ω)}, the class is that of GS26, Theorem 1.6, p. 7: u ∈ W^(1,2)(Ω ∩ B)^d for
every ball B, u bounded, p ∈ L²_loc, and p(x) → β as |x| → ∞ for some constant β.

*The Stokes operator in X on a bounded open set.* For bounded Ω and X one of L^p_σ(Ω) with
2 ≤ p < ∞, L^∞_σ(Ω), C_(0,σ)(Ω), the Stokes operator A_X is the part of A in X: its domain is
{u ∈ D(A) ∩ X : Au ∈ X}. For L^∞_σ(Ω) the domain lies in L^∞_σ(Ω) ∩ L²_σ(Ω), which on bounded
Lipschitz domains is L^∞_σ(Ω) by §1.2.

*Remarks, cited and not stated.* GS26 proves the L^∞ resolvent estimate in every sector
|arg λ| < π − θ for bounded C¹ domains with d ≥ 3 and bounded Lipschitz domains with d = 2
(Theorem 1.1, p. 3); it fails on general Lipschitz domains with d ≥ 3 (Remark 1.2, p. 3); for
d = 2 it gives every 1 < q < ∞ on Lipschitz domains (Remark 1.3, p. 3); on the bounded domains
of Theorem 1.1, (λ − A)⁻¹ maps C_(0,σ)(Ω) into itself and defines the Stokes operator in
C_(0,σ)(Ω) as the operator with that pseudo-resolvent, and similarly in L^∞_σ(Ω) (p. 4), and A
generates a bounded analytic semigroup of angle π/2 on L^∞_σ(Ω) (Corollary 1.5, p. 4). On
exterior domains that are C¹ domains (Conventions) with d ≥ 3, or Lipschitz domains with d = 2,
the resolvent problem is uniquely solvable in the class above for large |λ| in a sector (Theorem
1.6, p. 7), with analytic semigroups on C_(0,σ)(Ω) and L^∞_σ(Ω) (Corollary 1.7, p. 7). On the
bounded domains of Theorem 1.1 the domain of A in L^∞_σ(Ω) lies in C_(0,σ)(Ω): for bounded F,
(λ − A)⁻¹F lies in W^(1,p)(Ω)^d for some p > d, so it is continuous on the closure, divergence-free
and zero on ∂Ω (the argument of p. 4, which the source gives for F ∈ C_(0,σ)(Ω) and which uses
only the boundedness of F), and Abe–Giga's description of C_(0,σ)(Ω) recalled in §1.2 applies.
Because of this inclusion, A in L^∞_σ(Ω) is not densely defined there and its semigroup is not
strongly continuous at t = 0; nothing here asserts generation of a C₀ semigroup on L^∞_σ.

*Needs:* §1.2, §1.3; IncompressibleFluids §1.4 and §2.2; EllipticSystemsAndElasticity §3.1 and
§10.1; PDE §1.2; Tau Ceti `TauCeti.SolenoidalW1p`, `TauCeti.SolenoidalW1p.IsTestField`,
`TauCeti.SolenoidalW1p.toLpL`, `TauCeti.SolenoidalW1p.weakFDerivL`,
`ContinuousLinearMap.hilbertSchmidtInner`, `TauCeti.SolenoidalW1p.gradientForm`,
`TauCeti.SolenoidalW1p.gradientForm_apply_apply`, `TauCeti.SolenoidalW1p.gradientForm_apply_self`,
`TauCeti.SolenoidalW1p.gradientForm_comm`, `TauCeti.SolenoidalW1p.gradientForm_self_nonneg`,
`TauCeti.SolenoidalW1p.norm_gradientForm_apply_le`,
`TauCeti.SolenoidalW1p.mem_graph_weakLaplacianLp_of_forall_gradientForm_eq`,
`TauCeti.lerayProjection_eq_self_iff`, `ContinuousLinearMap.closedFormOperator`,
`ContinuousLinearMap.mem_graph_closedFormOperator_iff`,
`ContinuousLinearMap.isSelfAdjoint_closedFormOperator`,
`ContinuousLinearMap.isResolventAt_closedFormOperator_neg_ofReal`,
`ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv`,
`LinearPMap.continuousResolventSet`,
`TauCeti.Semigroups.IsMDissipative.yosidaLimitSemigroup`, `TauCeti.stokesSemigroup`,
`TauCeti.mem_graph_generator_stokesSemigroup_iff`,
`TauCeti.mem_domain_stokesSemigroup_iff_forall_memSobolev`,
`TauCeti.SolenoidalW1p.dense_setOf_exists_mem_solenoidalSubmodule`.

- **Headline** (`exists_isSelfAdjoint_stokesOperator`). For every open Ω there is an operator A on
  L²_σ(Ω) whose graph is the set of pairs (u, f) with `IsStokesPair Ω u f`; it is self-adjoint
  and nonpositive, (Au, u) = −q(w, w) = −‖∇w‖²₂ for u = jw, and every real λ > 0 lies in its
  resolvent set. Route: the operator of the closed form q along j and Tau Ceti's lemmas on it
  (`ContinuousLinearMap.isSelfAdjoint_closedFormOperator`,
  `ContinuousLinearMap.isResolventAt_closedFormOperator_neg_ofReal`), which ask for a Hilbert form
  domain: V(Ω) with the W^(1,2) inner product (ju, jv) + q(u, v) is one, its norm being equivalent
  to that of `stokesFormSpace Ω`, and the operator along j is unchanged by this continuous linear
  equivalence (`ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv`);
  with the coercivity of q shifted by 1, the injectivity of j
  (`TauCeti.SolenoidalW1p.toLpL_injective`) and its dense range, which holds because L²_σ(Ω) is the
  closure of the same test fields.
- A is densely defined; for λ > 0, (λ − A)⁻¹F is the field of the unique w ∈ V(Ω) with
  λ(jw, jv) + q(w, v) = (F, jv) for all v ∈ V(Ω), and ‖(λ − A)⁻¹‖ ≤ 1/λ.
- **The whole space** (`isStokesPair_top_iff_mem_graph_generator_stokesSemigroup`). On Ω = ℝ^d,
  for u, f ∈ L²_σ(ℝ^d), `IsStokesPair` holds for (u, f) exactly when (u, f) lies in the graph of
  the generator of IncompressibleFluids §2.2's Stokes semigroup at p = 2 and ν = 1
  (`TauCeti.stokesSemigroup`), which is the Laplacian with domain H²_σ
  (`TauCeti.mem_graph_generator_stokesSemigroup_iff`,
  `TauCeti.mem_domain_stokesSemigroup_iff_forall_memSobolev`); so −A is IncompressibleFluids
  §1.4's −ℙΔ. Route: V(ℝ^d) = H¹_σ(ℝ^d) by Tau Ceti's density of solenoidal test fields
  (`TauCeti.SolenoidalW1p.dense_setOf_exists_mem_solenoidalSubmodule`) and L²_σ(ℝ^d) = Lᵖ_σ(E) at
  p = 2 (§1.2). A Stokes pair then has ∫ ∇w : ∇v = −(f, jv) for every v ∈ H¹_σ(ℝ^d), so Δu = ℙf
  in 𝒟′ (`TauCeti.SolenoidalW1p.mem_graph_weakLaplacianLp_of_forall_gradientForm_eq`), ℙf = f
  since f is solenoidal (`TauCeti.lerayProjection_eq_self_iff`), and
  `TauCeti.mem_graph_generator_stokesSemigroup_iff` at ν = 1 puts (u, f) in the graph of the
  generator. Conversely, for u ∈ H²_σ with Δu = f, integration by parts gives
  ∫ ∇u : ∇v = −(f, v) for every v ∈ H¹_σ(ℝ^d).
- Over ℝ, A is m-dissipative, so it generates a contraction semigroup on L²_σ(Ω), the L² Stokes
  semigroup, by Tau Ceti's Lumer–Phillips theorem.
- The part A_X on a bounded Ω is closed in X, because X embeds continuously in L² there. If
  moreover X ⊆ L²_σ(Ω), which holds for every X of the list except L^∞_σ(Ω) on some non-Lipschitz
  Ω, and (λ − A)⁻¹ maps X into X, then λ is in the resolvent set of A_X and (λ − A_X)⁻¹ is the
  restriction. On the slit disc of §1.2, L^∞_σ(Ω) ⊄ L²_σ(Ω), and the range of λ − A_X lies in the
  proper subspace L^∞_σ(Ω) ∩ L²_σ(Ω).

**Checks.**

- On a bounded connected Lipschitz domain, for λ > 0 and F ∈ L²_σ(Ω), u = (λ − A)⁻¹F is the
  velocity of EllipticSystemsAndElasticity §10.1's Leray formulation with ν = 1 and force
  F − λu, because V(Ω) is the divergence-free part of W^(1,2)_0(Ω)^d (§1.2); with §10.1's
  pressure, (u, p) solves the resolvent problem. On such a domain A_X equals the Stokes operator
  in X for the class of pairs with u ∈ W^(1,2)_0 and p ∈ L²_loc, by de Rham's theorem of
  EllipticSystemsAndElasticity §3.1.
- In the plane, for ψ ∈ C_c^∞(Ω), u = ∇^⊥ψ lies in D(A) with Au = ∇^⊥Δψ and pressure zero, and
  (Au, u) = −‖Δψ‖²₂ = −‖∇u‖²₂.
- The sign is that of the Laplacian, not of −Δ: on ℝ^d a solenoidal test field u has
  q(u, v) = ∫ ∇u : ∇v = −(Δu, v), so (u, Δu) is a Stokes pair; for ψ = e^(−|x|²/2) in the plane
  and u = ∇^⊥ψ, (Au, u) = −‖Δψ‖²₂ < 0, which the opposite sign convention would make positive.
- For λ, μ > 0, (λ − A)⁻¹ − (μ − A)⁻¹ = (μ − λ)(λ − A)⁻¹(μ − A)⁻¹, and each is injective, so
  λ − ((λ − A)⁻¹)⁻¹ does not depend on λ.
- Uniqueness in L²: if λ > 0, u ∈ V(Ω) and λ(u, v) + q(u, v) = 0 for all v, then v = u gives
  λ‖u‖² + ‖∇u‖² = 0.
- The pressure class matters. On the strip ℝ × (0, 1), for λ > 0 and G ≠ 0,
  U(y) = (G/λ)(1 − cosh(√λ(y − 1/2))/cosh(√λ/2)), u = (U(y), 0) and p = −Gx solve the resolvent
  problem with F = 0: −U″ − G + λU = 0, U(0) = U(1) = 0, and u is bounded. So in a class allowing
  linearly growing pressures every λ > 0 is an eigenvalue; requiring p to have a limit at
  infinity forces G = 0 and then U = 0.
- L^∞_σ ≠ C_(0,σ) on the disc (§1.2), so A in L^∞_σ cannot be densely defined once its domain
  lies in C_(0,σ).

### Examples

- Stationary shears and flat sheets as distributional Euler solutions; Couette and Poiseuille
  profiles in the channel.
- The radial vortex in the disc, the half-plane velocity by odd reflection, and the annulus
  field x^⊥/|x|² with circulation 2π.
- The Stokes operator of ℝ^d as the Laplacian on H²_σ, the field ∇^⊥ψ with A∇^⊥ψ = ∇^⊥Δψ, and the
  bounded strip eigenfunctions of a class with growing pressure.

### Dependencies

- §1.1, §1.2 and §1.3 of this roadmap.
- IncompressibleFluids Conventions, §1.1, §1.4, §2.2, §6.1, §6.2 and §6.5, through Tau Ceti
  `Orientation.IsYudovichSolution`, `Orientation.biotSavartKernel`,
  `Orientation.isSolenoidalOn_convolution_biotSavartKernel`, `Orientation.scalarVorticity`,
  `TauCeti.stokesSemigroup` and its generator lemmas.
- PDE §1.2, §1.6 (traces, for the uniqueness remark and a Check of §2.3), §3.1 (Weyl's lemma and
  Liouville's theorem, for the first Check of §2.3, through Tau Ceti
  `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq`) and §4.2
  (`TauCeti.PDE.existsUnique_isWeakSolutionDirichlet`).
- EllipticSystemsAndElasticity §3.1 and §10.1.
- Tau Ceti closed forms (`ContinuousLinearMap.closedFormOperator` and its lemmas),
  `LinearPMap.continuousResolventSet`, `TauCeti.Semigroups.IsMDissipative.yosidaLimitSemigroup`; the
  solenoidal Sobolev space `TauCeti.SolenoidalW1p` with `TauCeti.SolenoidalW1p.IsTestField`,
  `TauCeti.SolenoidalW1p.toLpL` and `TauCeti.SolenoidalW1p.weakFDerivL`; the Hilbert–Schmidt inner
  product `ContinuousLinearMap.hilbertSchmidtInner`; the gradient form
  `TauCeti.SolenoidalW1p.gradientForm` and its lemmas, with the Leray projection
  (`TauCeti.lerayProjection_eq_self_iff`).
- Mathlib `InnerProductSpace.bounded_harmonic_on_complex_plane_is_constant`.

## Layer 3: material interfaces

### 3.1 The kinematic condition

An interface is a map z : I × P → ℝ^d, where I is an interval and P is an open subset of
ℝ^(d−1), or the circle ℝ/2πℤ for closed curves in the plane, or ℝ with
z(t, α + L) = z(t, α) + L e₁ for periodic curves. Each z(t, ·) is an injective Lipschitz map and
z is differentiable in t. A point α is regular at time t if z(t, ·) is differentiable there with
injective derivative; the unit normal n is defined at regular points. Given a fluid velocity v
with a trace on the interface (a one-sided limit from the fluid region, or the value of a
continuous extension), the kinematic condition is (∂_t z − v(t, z))·n = 0 at every regular
point α; in the plane it reads (∂_t z − v)·(∂_α z)^⊥ = 0 (CEG26, (1.1c), p. 1,
and (2.3), p. 4). Lagrangian parametrizations ∂_t z = v (CEG26, (2.4), p. 5) are the special case
with zero tangential velocity. Interfaces with corners, Lipschitz and C^(1,λ) away from finitely
many points (CEG26, pp. 5–6), are included, since the condition is asked only at regular points.
In defining-function form, if Γ(t) = {F(t, ·) = 0} with F ∈ C¹ and ∇_x F ≠ 0 on Γ(t), the
condition is ∂_t F + v·∇F = 0 on Γ(t). The patch form of KYZ17 ((1.6) and Remark 2, p. 5) and the
contour form of HHM25 ((3.6), p. 17) are §4.2.

*Needs:* Mathlib derivatives, Lipschitz maps and differentiability almost everywhere;
IncompressibleFluids Conventions.

- The condition depends only on the moving set z(t, P) and the normal velocity, not on the
  parametrization.

**Checks.**

- For a graph x_d = η(t, x′) the condition reads η_t + v′·∇′η = v_d; in the plane
  η_t + v₁η_x = v₂, v₁ being the first component of v.
- A fixed smooth wall satisfies the condition exactly when v·n = 0.
- Replacing ∂_t z by ∂_t z + τ with τ tangent, as a time-dependent reparametrization does, leaves
  the condition unchanged.
- The circle z(t, α) = z₀ + ct + R(cos α, sin α) satisfies it for the constant velocity v = c.
- The two forms agree at regular points when Γ(t) = z(t, P): differentiating F(t, z(t, α)) = 0 in
  t gives ∂_t F + ∇F·∂_t z = 0, and ∇F is a nonzero multiple of n.

### 3.2 Vortex sheets

Let U be an open subset of ℝ^d or of a flat torus, and Σ ⊆ U a relatively closed, embedded,
two-sided C¹ hypersurface with continuous unit normal ν, pointing into the side called +. A vortex
sheet on (U, Σ) is v ∈ L^∞_loc(U)^d such that v is C¹ on U ∖ Σ, its pointwise gradient on U ∖ Σ lies
in L¹_loc(U), the restriction of v to each side has a limit v^± at every point of Σ, with v^±
continuous on Σ, and div v = 0 in 𝒟′(U). Its strength is [v] = v⁺ − v⁻. Its distributional vorticity
tensor ∇v − (∇v)ᵀ is the pointwise one on U ∖ Σ, an L¹_loc function, plus the measure
([v] ⊗ ν − ν ⊗ [v]) 𝓗^(d−1)⌞Σ; in the plane its scalar vorticity has singular part ([v]·Jν) 𝓗¹⌞Σ.
A vortex-sheet solution on a space–time open set is a distributional Euler solution (§2.1) whose
time slices are vortex sheets on (U, Σ(t)). EPP25's flat periodic sheet (EPP25, p. 4), e₁ for
x₃ ∈ [0, 1/4] ∪ [3/4, 1] and −e₁ otherwise, extended periodically, is a stationary one on the torus,
since v ⊗ v = e₁ ⊗ e₁ again (first Check below); it is also the initial datum from which EPP25's
Theorem 1.4, p. 5, starts infinitely many admissible weak solutions.

*Needs:* §2.1, §2.2; IncompressibleFluids §1.1 and §6.1; GeometricMeasureTheory §6.2; PDE §1.6
(the surface measure of a Lipschitz graph); Mathlib
`integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`.

- When div v = 0 off Σ, the formula of the next bullet summed over j = k gives
  ⟨div v, φ⟩ = ∫_Σ (v⁺ − v⁻)·ν φ d𝓗^(d−1), so div v = 0 in 𝒟′(U) exactly when v⁺·ν = v⁻·ν on Σ: the
  strength is tangential.
- ∂_k v_j = (pointwise) + [v]_j ν_k 𝓗^(d−1)⌞Σ in 𝒟′(U), which gives the vorticity measure above.
  Route: by a partition of unity, take φ ∈ C_c^∞(U) supported in a chart where Σ is a C¹ graph
  x_d = h(x′) with the + side above. With ρ ∈ C^∞(ℝ) equal to 0 on (−∞, 1/2] and to 1 on [1, ∞),
  χ_ε = ρ((x_d − h(x′))/ε) is C¹, so χ_ε v_j φ is C¹ with compact support and ∫ ∂_k(χ_ε v_j φ) = 0
  (Mathlib `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`). As ε → 0, dominated convergence,
  with ∇v ∈ L¹_loc, v locally bounded and the one-sided limits, gives ∫_(x_d > h) (φ ∂_k v_j + v_j
  ∂_k φ) = −∫_Σ v⁺_j ν_k φ d𝓗^(d−1), the graph normal of GeometricMeasureTheory §6.2 and the
  surface measure of a Lipschitz graph of PDE §1.6 turning (−∇h, 1) dx′ into ν d𝓗^(d−1); the − side
  gives +∫_Σ v⁻_j ν_k φ d𝓗^(d−1).

**Checks.**

- The flat sheet v = e₁ on {x_d > 0}, v = −e₁ on {x_d < 0} has v ⊗ v = e₁ ⊗ e₁ on both sides, so
  (v, constant pressure) is a stationary distributional Euler solution.
- In the plane, with ν = e₂ the flat sheet has [v] = 2e₁ and Jν = (−1, 0), so its vorticity is
  −2δ_(x₂=0).
- A normal jump is excluded: v = sign(x₂) e₂ has divergence 2δ_(x₂=0).
- The shears tanh(x₂/δ) e₁ converge to the flat sheet in L¹_loc as δ → 0, and their vorticities
  −δ⁻¹ sech²(x₂/δ) converge to −2δ_(x₂=0).
- The gradient condition is needed. On ℝ² with Σ = {x₂ = 0}, v = (sign(x₂) + x₂ sin(x₂⁻²)) e₁ is
  bounded, C¹ off Σ and divergence-free, with one-sided limits ±e₁ and strength 2e₁, but
  ∂₂v₁ = sin(x₂⁻²) − 2x₂⁻² cos(x₂⁻²) off Σ is not integrable near Σ, since
  ∫₀¹ t⁻² |cos(t⁻²)| dt = ½ ∫₁^∞ s^(−1/2) |cos s| ds = ∞; the pointwise vorticity is not locally
  integrable, the formula above has no meaning, and the field is not a vortex sheet.

### Examples

- A circle translating with constant velocity, a graph interface, and a fixed wall.
- The flat sheet in ℝ^d and EPP25's periodic sheet on the torus.

### Dependencies

- §2.1 and §2.2 of this roadmap.
- IncompressibleFluids Conventions, §1.1 and §6.1.
- GeometricMeasureTheory §6.2 (the graph normal) and PDE §1.6 (the surface measure of a
  Lipschitz graph), for the jump formulas.
- Mathlib derivatives and Lipschitz maps.

## Layer 4: active scalars and patches

### 4.1 Generalized SQG velocity laws

For α ∈ ℝ and a real scalar θ, the velocity is u = −∇^⊥(−Δ)^(−1+α)θ, with this roadmap's ∇^⊥, so
that α = 0 with θ = ω is the Biot–Savart law of IncompressibleFluids §6.2. The settings:

- *Flat torus* ℝ²/Λ: θ a distribution with zero mean, and u the Fourier multiplier
  ξ ↦ −2πi Jξ (2π|ξ|)^(−2+2α) on Λ* ∖ {0}, for every real α.
- *Plane, Fourier law:* θ a Schwartz function and u the inverse Fourier transform of
  −2πi Jξ (2π|ξ|)^(−2+2α) θ̂(ξ), for every α > −1/2; the symbol times θ̂ is integrable because
  |ξ|^(−1+2α) is integrable near 0 exactly when α > −1/2.
- *Plane, kernel law:* for 0 ≤ α < 1/2 and θ ∈ L¹ ∩ L^∞(ℝ²),
  u(x) = C_α ∫ (x − y)^⊥ |x − y|^(−2−2α) θ(y) dy with C_α = 4^α Γ(1 + α)/(2π Γ(1 − α)), absolutely
  convergent because |x|^(−1−2α) is locally integrable exactly when α < 1/2 (Zla25, (1.3), p. 2,
  drops the constant). Define `gsqgConstant α` as C_α and `gsqgKernelVelocity o α θ x` as this
  integral on an oriented two-dimensional real inner product space with orientation o, (·)^⊥ being
  the rotation `Orientation.rightAngleRotation` of o.
- *Half-plane* {x₂ > 0}, 0 ≤ α < 1/2: the kernel law applied to the odd reflection of θ,
  restricted (Zla25, (1.2)–(1.3), pp. 1–2; KYZ17, (1.2), p. 4).

The active scalar equation is ∂_tθ + u·∇θ = 0, in the weak form of §2.3 with u(t) given by the law:
on the plane and the half-plane for θ ∈ L^∞(0, T; L¹ ∩ L^∞) and 0 ≤ α < 1/2, and on the torus for
θ ∈ L^∞(0, T; L^∞) with zero mean and α ≤ 1/2, where the symbol is bounded at infinity and
u(t) ∈ L².
The usual family is 0 ≤ α < 1 (α = 0 Euler, α = 1/2 SQG); DEJ24 (3.11) has u = ∇^⊥(−Δ)^(−a)ω
on (ℝ/2πℤ)² with a ∈ [1/2, ∞) (their exponent, which they call α, is written a here); in this
section's parameter a = 1 − α, the range α ≤ 1/2 (DEJ24, (3.10)–(3.11), p. 24, and Theorem 3.10,
p. 25).

*Needs:* IncompressibleFluids §6.1 and §6.2; RieszPotentialTheory §1.2; §2.3; Mathlib
`AddCircle.fourierCoeff`, `UnitAddTorus.mFourierCoeff`, `UnitAddTorus`, `SchwartzMap`, `Real.Gamma`,
`Orientation.rightAngleRotation`, the Fourier transform `𝓕` with its inverse `𝓕⁻`, and
`MeasureTheory.tendsto_integral_filter_of_dominated_convergence` for the case α = 0.

- Each law is linear in θ and divergence-free. The plane laws commute with translations and
  rotations (u of θ ∘ R⁻¹ is R u ∘ R⁻¹), the torus law with translations and with the rotations R
  that preserve Λ, and the half-plane law with horizontal translations only: for α = 0 and θ the
  indicator of the disc of radius 1/2 centred at (0, h), h > 1/2, the velocity at the centre is that
  of the reflected disc, of speed (π/4)/(2π · 2h) = 1/(16h), which changes under vertical
  translation.
- **Headline** (`inner_gsqgKernelVelocity_eq_fourierInv`). On real Schwartz θ and for
  0 ≤ α < 1/2 the Fourier law equals the kernel law: for every x and w, ⟨u(x), w⟩ for the kernel
  law is the inverse Fourier transform at x of −2πi ⟨Jξ, w⟩ (2π|ξ|)^(−2+2α) θ̂(ξ). Route: for
  α > 0, by RieszPotentialTheory §1.2 with n = 2 and s = 2 − 2α, (−Δ)^(−1+α) has kernel
  c|x|^(−2α) with c = Γ(α)/(π 4^(1−α) Γ(1 − α)), and −J∇(c|x|^(−2α)) = 2αc x^⊥ |x|^(−2−2α), so
  C_α = 2αc. At α = 0, which that section excludes (s = n), let α → 0⁺ on both sides: for
  α ≤ 1/4 the kernel integrand is at most a constant times |θ(y)|(1 + |x − y|^(−3/2)) and the
  Fourier integrand at most a constant times (1 + |ξ|^(−1))|θ̂(ξ)|, both integrable, so dominated
  convergence applies, and C_α → C₀.
- The kernel law maps L¹ ∩ L^∞ into bounded continuous fields.

**Checks.**

- On (ℝ/2πℤ)², θ = e^(ik·x) with k ≠ 0 gives u = −i|k|^(−2+2α) k^⊥ e^(ik·x), so div u = 0 because
  k·k^⊥ = 0.
- C₀ = 1/(2π), so at α = 0 the kernel law is u = K₂ ⋆ θ, and on the half-plane it is §2.3's
  velocity; C_(1/2) = 2Γ(3/2)/(2πΓ(1/2)) = 1/(2π) as well.
- Odd reflection makes the second component of the half-plane velocity odd in x₂, so u₂ = 0 on
  {x₂ = 0} whenever u is continuous there.
- For radial θ on ℝ² and 0 ≤ α < 1/2, u is tangent to circles: u commutes with rotations, so
  u = a(r) x/r + b(r) x^⊥/r, and div u = 0 gives (r a)′ = 0, so a = 0 since u is bounded near 0.
- θ solves Zla25's equation (1.1)–(1.2), KYZ17's (1.2), or DEJ24's (3.11) with a = 1 − α exactly
  when −θ solves this section's equation, up to the positive constant KYZ17 and Zla25 drop. DEJ24's
  SQG system, a = 1/2, restated in its appendix as (A.4), has the convention here: θ solves (A.4)
  exactly when θ solves this section's equation on (ℝ/2πℤ)² with α = 1/2, and its steady state
  θ = sin x₂ has stream function −sin x₂ and velocity (cos x₂, 0), the opposite of the velocity
  (−cos x₂, 0) that (3.11) assigns to sin x₂ (§2.2).

### 4.2 Patch solutions

Fix X ∈ {ℝ², the half-plane {x₂ > 0}} and 0 ≤ α < 1/2, with the velocity law of §4.1 (for α = 0
this is §2.3's velocity, and the patches are Euler vortex patches). A patch solution on an
interval I is θ(t) = Σ_(k=1..N) θ_k 1_(Ω_k(t)) where:

- the θ_k ≠ 0 are constants;
- each Ω_k(t) ⊆ X is a bounded open set whose boundary is a Jordan curve (`TauCeti.IsJordanCurve`),
  so Ω_k(t) is the interior of that curve;
- the boundaries ∂Ω_k(t) are pairwise disjoint;
- each ∂Ω_k(t) is continuous in t for the Hausdorff distance (`Metric.hausdorffDist`);
- each boundary moves with u: for t in the interior of I, the Hausdorff distance from
  ∂Ω_k(t + h) to {x + h u(t, x) : x ∈ ∂Ω_k(t)} is o(h) as h → 0 (KYZ17, Definition 1.2 and
  (1.6), p. 5, with the image of p. 4).

Patches may be nested, Ω₂ ⊆ Ω₁ with θ₂ = −θ₁ giving a patch with a hole (KYZ17, p. 6, after
Remark 4), and on the half-plane a boundary may touch the wall (Zla25, p. 2). The velocity is
continuous because α < 1/2, so the image above is defined. When ∂Ω_k(t) is a C¹ curve,
a constant-speed parametrization of it is a counter-clockwise injective parametrization
z : ℝ/2πℤ → ℝ² with |z′| ≡ |∂Ω_k(t)|/2π; any two differ by a translation of the parameter, so
‖Ω_k(t)‖_(C^(m,γ)) and ‖Ω_k(t)‖_(H^m) are defined as the norms of z, and are +∞ when ∂Ω_k(t) is not
C¹ (KYZ17, Definition 1.1, p. 4). For integers m ≥ 1 and 0 < γ ≤ 1 these are the norms of the
2π-periodic lift of z: the sum of sup|z^(j)| over j ≤ m plus the γ-Hölder constant of z^(m), and
(Σ_(n ∈ ℤ) (1 + n²)^m |ẑ(n)|²)^(1/2) with ẑ the Fourier coefficients; equivalent norms give the same
classes, and both norms are invariant under translation of the parameter. A patch solution on I is
of class C^(m,γ) (resp. H^m) if for each k the norm of Ω_k(t) is bounded on every compact
subinterval of I, not only finite at each time (KYZ17, Definition 1.2, p. 5). For C¹ boundaries with
parametrizations w_k the contour form ∂_t w_k·n_k = u(w_k)·n_k is HHM25's (3.6), p. 17. Its
equivalence with the Hausdorff form (KYZ17, Remark 2, p. 5), the weak form (Remark 3, pp. 5–6), and
the fact that Yudovich solutions of patch form are patch solutions (Remark 4, p. 6) are theorems,
cited as remarks.

*Needs:* §4.1, §3.1, §2.3; Tau Ceti `TauCeti.IsJordanCurve`; Mathlib `Metric.hausdorffDist`,
`AddCircle.fourierCoeff`, `iteratedDeriv` and `HolderWith`.

- Patch solutions restrict to subintervals, and translations of ℝ² (horizontal translations of
  the half-plane) map them to patch solutions.

**Checks.**

- A time-dependent reparametrization changes the velocity of a boundary curve by a tangential
  term, so the contour form is unchanged (§3.1).
- θ = a 1_(B_R(c)) on ℝ² is a stationary patch solution for every 0 ≤ α < 1/2: u is tangent to the
  circle (§4.1), so x ↦ x + hu(x) moves the circle by O(h²) in Hausdorff distance.
- 1_(B₂(0)) − 1_(B₁(0)) is a nested two-patch configuration with disjoint boundaries.
- HHM25's configuration (1.5)–(1.6), p. 4, has amplitudes ±ε⁻² on two domains and their
  reflections, a signed sum of this form.

### Examples

- The torus mode e^(ik·x) and its velocity, with DEJ24's parameter a = 1 − α.
- The constants C₀ = C_(1/2) = 1/(2π) of the kernel law.
- Radial patches, the annular patch, and the four-patch leapfrogging configuration.

### Dependencies

- §2.3 and §3.1 of this roadmap.
- IncompressibleFluids §6.1 and §6.2.
- RieszPotentialTheory §1.2 (Fourier transform of Riesz kernels), for the constant C_α.
- Tau Ceti `TauCeti.IsJordanCurve`.
- Mathlib Fourier coefficients on `AddCircle` and `UnitAddTorus`, Schwartz functions, the Gamma
  function, `Metric.hausdorffDist`, and `iteratedDeriv` and `HolderWith` for the boundary norms of
  §4.2.

## Layer 5: free boundaries

### 5.1 The water-wave equations

Data: d ≥ 2, g ≥ 0, surface tension σ ≥ 0 and a time interval I. A solution consists of open sets
Ω(t) ⊆ ℝ^d, the fluid, with ∂Ω(t) the disjoint union of a free surface S(t) and a fixed bottom B,
possibly empty, such that 𝒟 = {(t, x) : t ∈ I, x ∈ Ω(t)} is open, and v ∈ C¹(𝒟)^d, P ∈ C¹(𝒟),
continuous up to S(t) and B away from singular points, with:

- ∂_t v + (v·∇)v = −∇P − g e_d and div v = 0 in 𝒟, and curl v = 0 in the irrotational variant
  (CEG26, (1.1a)–(1.1b), p. 1, which is the irrotational variant);
- P = σH on S(t), with H the curvature of the Conventions, so P = 0 without surface tension
  (CEG26, (1.1d), p. 1, for σ = 0; SZ08, (BC), p. 1, for σ > 0);
- the kinematic condition (§3.1) on S(t), and v·n = 0 at the regular points of B, the pointwise form
  of the no-penetration condition of §1.2 (CEG26, (1.1c), p. 1; DdPMW26, (1.1)–(1.2), p. 1).

The geometric variants are separate predicates: a bounded fluid region with a closed interface
(CEG26, (2.1)–(2.3), p. 4); horizontally periodic, a region in a periodic slab of §1.1, with
infinite depth (v → 0 and P → +∞ as x_d → −∞, CEG26, Remark 2.1, p. 5) or over a flat bottom;
horizontally unbounded over a flat bottom (DdPMW26, (1.1), p. 1); interfaces with finitely many
corners (CEG26, pp. 5–6).

*Needs:* §1.1, §1.2, §3.1; IncompressibleFluids Conventions.

- A horizontal translation or a rotation about the vertical axis maps a solution to a solution with
  the moved bottom; in the horizontally periodic variant only the horizontal translations and the
  rotations preserving Λ do.

**Checks.**

- Still water: Ω = {x_d < 0}, v = 0 and P = −g x_d, since P = 0 on {x_d = 0} and
  −∇P − g e_d = 0.
- For v = ∇φ the momentum equation says ∇(∂_tφ + |∇φ|²/2 + P + g x_d) = 0, so on connected Ω(t)
  the bracket is a function c(t); on S(t) with σ = 0 this is ∂_tφ + |∇φ|²/2 + g x_d = c(t).
- Galilean invariance: for a horizontal c, (Ω(t) + ct, v(t, x − ct) + c, P(t, x − ct)) is again a
  solution, provided B is invariant under horizontal translations (flat or empty).
- For a bounded fluid region with B empty, x ↦ x + (gt²/2) e_d, v ↦ v + gt e_d with P unchanged
  turns a solution with gravity g into one with g = 0 (CEG26, p. 5).
- With g = 0 and σ > 0 the resting ball of radius R, v = 0 and P ≡ σ(d − 1)/R, is a solution; the
  sign of the surface-tension condition is that of H.

### 5.2 The Taylor coefficient

For a solution of §5.1 with σ = 0 and P C¹ up to S(t) near regular points, the Taylor coefficient
is a = −∂_n P = −∇P·n at regular points of S(t) (CEG26, the definition after (2.15), p. 7, where
it is written σ). Its formula through the Dirichlet-to-Neumann operator (CEG26, (2.21), p. 8) and
its positivity at regular points for irrotational bounded regions by Hopf's lemma (CEG26, p. 8,
using −ΔP = |∇v|² from (1.3), p. 2) are propositions of the source, cited and not stated.

*Needs:* §5.1.

- Since P = 0 on S(t), its tangential derivatives vanish there, so ∇P = (∂_n P) n and |a| = |∇P|
  at regular points.

**Checks.**

- Still water: P = −g x_d and n = e_d, so a = g.
- Upside-down still water, fluid in {x_d > 0} with P = −g x_d, has n = −e_d and a = −g < 0.
- a is unchanged by the Galilean change and the change of frame of §5.1, which do not change P
  up to the motion of the region.

### 5.3 The Rayleigh–Taylor sign condition

A solution of §5.1 with σ = 0 satisfies on I:

- the classical condition if there is c > 0 with a ≥ c on S(t) for all t ∈ I (CEG26, (1.2),
  p. 1);
- the degenerate condition at corners if, with Z(t) the finite set of corners of S(t), there is
  c > 0 with a(z) ≥ c min{1, dist(z, Z(t))} at all regular points (CEG26, (4.5), p. 25, asks
  a(z) ≥ c|z − z_*| for a closed interface with one corner z_*; the truncation by 1, which makes the
  condition without corners the classical one, is this roadmap's, and the third Check below compares
  the two);
- the two-sided corner condition if moreover a(z) ≤ C dist(z, Z(t)) (CEG26, p. 8).

*Needs:* §5.1, §5.2; Mathlib `Metric.infEDist`.

- With Z(t) empty, dist(z, Z(t)) = +∞ and the degenerate condition is the classical one. Here dist
  is the extended distance to a set, Mathlib's `Metric.infEDist`, which is +∞ at the empty set;
  the real-valued `Metric.infDist` is 0 there.

**Checks.**

- Still water satisfies the classical condition with c = g; upside-down still water violates it.
- a(z) = |z − z_*| near a corner z_* satisfies the degenerate and two-sided conditions and not the
  classical one.
- If every S(t), t ∈ I, has diameter at most D and at least one corner, then dist(z, Z(t)) ≤ D, so
  the degenerate condition with constant c gives a ≥ c′ dist(z, Z(t)) with c′ = c/max{1, D}, and
  conversely a ≥ c′ dist(z, Z(t)) gives the degenerate condition with c = c′. Without corners
  a ≥ c′ dist(z, ∅) = +∞ fails for every c′ > 0, while the degenerate condition is the classical
  one.

### Examples

- Still water and upside-down still water, with a = ±g.
- The resting ball with surface tension, pressure σ(d − 1)/R.
- A corner where a vanishes linearly.

### Dependencies

- §1.1, §1.2 and §3.1 of this roadmap; IncompressibleFluids Conventions; Mathlib `Metric.infEDist`
  (§5.3).

## Layer 6: steady free-surface flows

### 6.1 Vorticity functions

Let D ⊆ ℝ² be open and ψ ∈ C²(D) a steady stream function in the steady convention: velocity
(ψ_Y, −ψ_X) and vorticity −Δψ. A vorticity function for ψ is a Borel γ : ℝ → ℝ with
−Δψ = γ ∘ ψ on D. Its regularity class is a parameter: WW24 take γ ∈ C^(1,1)_loc with γ′ bounded
and no sign condition (WW24, (2.3a), p. 5, and p. 6), and DdPMW26 take γ constant (DdPMW26,
(1.4)–(1.5), p. 2). That the vorticity of a steady periodic Euler flow without stagnation points, in
a periodic domain between the bed and a surface, with ψ constant on each of them, is a function of ψ
is a classical theorem, not used here; with critical layers the existence of a vorticity function is
an assumption (WW24, (2.3a), p. 5).

*Needs:* §2.2; IncompressibleFluids §6.1, with the conversion ψ ↦ −ψ.

- If γ is a vorticity function for ψ then γ(· − s) is one for ψ + s.

**Checks.**

- Constant vorticity: ψ = −cY − ω₀Y²/2 has velocity (−c − ω₀Y, 0), −Δψ = ω₀ and γ ≡ ω₀.
- For a shear (U(Y), 0) with U of class C¹ and nowhere zero, ψ is strictly monotone in Y, and
  γ = −U′ ∘ Y(ψ) on the range of ψ is a vorticity function.
- With Γ′ = γ, (u, p) with p = −|∇ψ|²/2 − Γ(ψ) + const solves the steady Euler equations, since
  (u·∇)u = ∇(|u|²/2) + γ(ψ)∇ψ for u = (ψ_Y, −ψ_X).
- Couette flow (Y, 0) on −1 < Y < 1 has ψ = Y²/2, which takes each value twice, and vorticity
  −1; γ ≡ −1 is a vorticity function although ψ is not injective.
- The laminar stream functions solve ψ″ = −γ(ψ) with ψ(0) = 0 and ψ′(0) = λ; for γ ≡ c,
  ψ(y) = λy − cy²/2.

### 6.2 The Bernoulli boundary condition

For a steady free-surface flow (D, S, ψ) with S ⊆ ∂D a C¹ curve (C² with surface tension), ψ C¹
up to S, g > 0 and σ ≥ 0, the dynamic condition is |∇ψ|²/2 + gY + σH = Q on S for a constant Q,
with H the curvature of the Conventions for the outward normal of D (WW24, (2.3b), p. 5, and the
hydraulic head on p. 6; DdPMW26, (1.3), p. 2). For a graph surface Y = η(X) with fluid below,
H = −η″/(1 + η′²)^(3/2), and with κ the graph's curvature η″/(1 + η′²)^(3/2) the condition is
|∇ψ|²/2 + gY − σκ = Q. WW24's normalisation shifts Q by gh, and DdPMW26 measure Y from the
asymptotic surface (Conventions).

*Needs:* §6.1, §3.1.

**Checks.**

- The laminar flow ψ = c(Y − h) under the flat surface Y = h has |∇ψ|² = c² and satisfies the
  condition with Q = c²/2 + gh, which is Q′ = c²/2 in WW24's form (WW24, p. 8).
- For a flow with a vorticity function on a connected D, p + |∇ψ|²/2 + gY + Γ(ψ) is constant on
  D (§6.1 with gravity); on S, where ψ is constant, the pressure equals a constant atmospheric
  pressure exactly when the condition holds with σ = 0.
- Adding a constant s to ψ (with γ replaced by γ(· − s)) leaves Q unchanged; translating the flow
  vertically by a changes Q by ga.

### 6.3 Steady water waves with vorticity

Data: g > 0, a vorticity-function class (§6.1) and constants Q and m. A steady water wave, in the
frame moving with it, consists of:

- a strip-like domain Ω: an open connected subset of {Y > 0} whose boundary is the bed ℝ × {0}
  together with a simple C^(1,β) curve S = {(x(s), y(s)) : s ∈ ℝ} with y > 0, which need not be a
  graph (WW24, Lemma 2.1, p. 6, and (2.7)–(2.8b), p. 7);
- ψ ∈ C²(Ω) ∩ C¹ of the closure and a vorticity function γ with Δψ = −γ(ψ) in Ω, ψ = 0 on S,
  ψ = −m on the bed, and the Bernoulli condition (§6.2, σ = 0) on S (WW24, (2.3a)–(2.3d), p. 5).

Subclasses, each a predicate: L-periodic (x(s + L) = x(s) + L, y(s + L) = y(s), ψ L-periodic in
X, so that the wave lives in the periodic half-plane of §1.1); symmetric (S and ψ even in X,
WW24, (2.11), p. 8); with stagnation points (∇ψ = 0 somewhere on the closure) and with critical
layers (interior stagnation points); surface regularity C^(k,β). The variant with a laminar flow
at infinity is §6.4.

*Needs:* §6.1, §6.2, §3.1, §2.2, §1.1.

**Checks.**

- The laminar flow: flat surface Y = h, γ ≡ 0, ψ = λ(Y − h), m = λh and Q = λ²/2 + gh, which is
  λ²/2 in WW24's normalisation (WW24, (2.9)–(2.10), p. 8).
- ψ is constant on S, so the velocity (ψ_Y, −ψ_X) is tangent to S: the steady kinematic condition
  of §3.1.
- Horizontal translations map steady waves to steady waves with the same period.
- For any γ in WW24's class, the laminar flows are ψ_λ(Y − h) with ψ_λ″ = −γ(ψ_λ), ψ_λ(0) = 0,
  ψ_λ′(0) = λ on [−h, 0], and m = −ψ_λ(−h) (WW24, (2.9), p. 8); they are horizontal shears under
  a flat surface.

### 6.4 Solitary waves

A solitary wave is a steady water wave as in §6.3 whose domain and stream function converge as
X → ±∞ to those of one laminar flow: for every ε > 0 there is R such that for |X| > R the vertical
section of Ω at X is within ε of (0, d) in Hausdorff distance, and |ψ(X, Y) − Ψ_S(Y)| < ε and
|∇ψ(X, Y) − (0, Ψ_S′(Y))| < ε on it. Here Ψ_S is a laminar stream function on [0, d],
Ψ_S″ = −γ(Ψ_S), with Ψ_S(d) = 0 at the surface and Ψ_S(0) = −m at the bed (DdPMW26, (1.6)–(1.9),
p. 2), continued to a C¹ function on [0, ∞), since the section may reach above d; two such
continuations differ, with their derivatives, by o(1) as Y ↓ d, so the notion does not depend on
the continuation. DdPMW26 leave the mode of convergence implicit; this is the mode here. For
constant vorticity ω, in DdPMW26's coordinates (surface at height 0, bed at −d),
Ψ_S(x₂) = −c x₂ − ω x₂²/2 (DdPMW26, (1.7), p. 2).

*Needs:* §6.3, §6.1, §6.2, §2.2; Mathlib `Metric.hausdorffDist`.

**Checks.**

- The laminar flow with flat surface is a solitary wave. For constant vorticity ω, in DdPMW26's
  coordinates, −Ψ_S″ = ω, and Ψ_S(0) = 0 makes the surface a streamline.
- In DdPMW26's normalisation c = d = 1 the Bernoulli condition at the flat surface at infinity
  gives Q = |∇Ψ_S(0)|²/2 = 1/2 in their coordinates, and the bed value is
  Ψ_S(−1) = 1 − ω/2, which is DdPMW26's β, so m = ω/2 − 1.
- A non-constant periodic steady wave is not solitary, since its surface has no limit as X → ∞.

### 6.5 Overhanging waves

A steady water wave (§6.3, periodic or solitary) is overhanging if its free surface S is not the
graph of a function of X, that is the projection (X, Y) ↦ X is not injective on S (DdPMW26, p. 2,
after (1.9); WW24, (2.8a), p. 7).

*Needs:* §6.3, §6.4.

**Checks.**

- A surface Y = η(X), such as the laminar flat surface, is not overhanging.
- Being overhanging is invariant under horizontal translations and under X ↦ −X, and not under
  rotations of the plane, since gravity fixes the vertical.
- A surface bounding the union of a strip, a disc above it and a neck joining them is
  overhanging: a vertical line through the disc that misses the neck meets the surface at the top
  and at the bottom of the disc.

### Examples

- Constant-vorticity laminar flows, their Bernoulli constants and bed values in the three
  normalisations.
- Couette flow with a non-injective stream function and a vorticity function.
- The trivial solitary wave, and a surface with a neck as an overhanging profile.

### Dependencies

- §1.1, §2.2 and §3.1 of this roadmap; IncompressibleFluids §6.1; Mathlib `Metric.hausdorffDist`
  (§6.4).

## Layer 7: boundary layers

### 7.1 The Prandtl equations

Data: a tangential dimension m ≥ 1 and a tangential domain D ⊆ ℝ^m (open, or a torus), viscosity
ν > 0, and outer Euler data (U_E, p_E) on the wall with ∂_t U_E + (U_E·∇_x)U_E = −∇_x p_E. The
unknowns U(t, x, y) ∈ ℝ^m and V(t, x, y) ∈ ℝ on D × (0, ∞) satisfy:

- ∂_t U + (U·∇_x)U + V∂_y U − ν∂_y²U = −∇_x p_E and div_x U + ∂_y V = 0;
- the no-slip condition U = 0, V = 0 at y = 0 (§1.3);
- the matching condition U → U_E as y → ∞.

Variants: the stationary system drops ∂_t and takes m = 1 with D = (x₀, x₀ + L) or (x₀, ∞) for
any x₀ (IM26, (1.12)–(1.13), p. 3, with x₀ = 0; IM26b, (1.1)–(1.3), p. 3, on (1, 1 + L) × (0, ∞)).
Forward data U(x₀, ·) = U₀ are a separate predicate (IM26, (1.13), p. 3). Under reversal, mixed
forward–backward data prescribe U at x = x₀ where the flow is forward and at x = x₀ + L where it
is reversed (IM26b, (1.21)–(1.24), pp. 12–13, with x₀ = 1). The uniform outer flow has U_E and
p_E constant. Solutions are classical: U and V are continuously differentiable and ∂_y²U exists and
is continuous on the set where the equations are posed; other regularity classes are parameters of
the consumers. For the stationary system with m = 1, define `IsStationaryPrandtlSolution ν dpE D w`
for an open set D of points (x, y), the velocity w = (U, V) and the outer pressure gradient
dpE = ∂ₓp_E: w is continuously differentiable on D, ∂_y²U exists and is continuous on D, and
UU_x + VU_y − νU_yy = −dpE(x) and U_x + V_y = 0 hold at every point of D, the partial derivatives
being derivatives of the restrictions to horizontal and vertical lines.

*Needs:* §1.3; IncompressibleFluids Conventions; Mathlib `deriv` and `ContDiffOn`.

- For m = 1 the divergence equation and V(·, 0) = 0 give V(x, y) = −∫₀^y ∂_x U(x, s) ds.

**Checks.**

- U = V = 0 with U_E = 0 and constant p_E solves the stationary and the unsteady systems.
- The constant profile U = U_E ≠ 0, V = 0 satisfies the interior equations with constant outer
  data and fails no-slip.
- For m = 1, stationarity removes only ∂_t U, leaving UU_x + VU_y − νU_yy = −(p_E)_x.
- Y = y/√ν and Ṽ = V/√ν convert the system to viscosity one.

### 7.2 The Prandtl scaling

For the incompressible Navier–Stokes equations with viscosity ε > 0 near the wall {Y = 0}, on a
tangential domain times (0, ∞) (the half-plane, or the quadrant (0, ∞)² of IM26), time-dependent
or stationary, the Prandtl scaling is y = Y/√ε, U(t, x, y) = u(t, x, Y), V = v/√ε, P = p. For the
stationary two-dimensional system it gives UU_x + VU_y + P_x = Δ_ε U,
UV_x + VV_y + P_y/ε = Δ_ε V and U_x + V_y = 0, with Δ_ε = ∂_y² + ε∂_x² (IM26, (1.1)–(1.11),
pp. 2–3).

*Needs:* §7.1, §1.3; IncompressibleFluids Conventions.

**Checks.**

- For every ε > 0 the change of variables is a bijection on solutions, and U_x + V_y = u_x + v_Y.
- Multiplying the second equation by ε and setting ε = 0 gives P_y = 0; with the first equation
  at ε = 0 and the divergence equation, this is the stationary system of §7.1 with ν = 1 and
  p_E = P.
- The no-slip condition u = v = 0 at Y = 0 becomes U = V = 0 at y = 0.

### 7.3 The Blasius profile

For a uniform outer flow U_∞ > 0, viscosity ν > 0 and shift x₀ ∈ ℝ, on x > −x₀, a Blasius function
is f ∈ C³(ℝ) with f‴ + f f″/2 = 0 on (0, ∞), f(0) = f′(0) = 0 and f′(z) → 1 as z → ∞; only its
values on [0, ∞) enter the profile. Define `blasiusVariable` as z = y√(U_∞/(ν(x + x₀))) and
`blasiusProfile` as the similarity field of any function f, U = U_∞ f′(z),
V = ½√(νU_∞/(x + x₀)) (z f′(z) − f(z)); for a Blasius function it is the Blasius profile. The case
of IM26 is U_∞ = ν = 1 and x₀ = 1 (IM26, (1.21)–(1.24), p. 6). The existence of a Blasius function
and the uniqueness of its restriction to [0, ∞) are a classical theorem, not used here.

IM26 (1.21)–(1.23) as printed combine z = y/√(x + x₀), V = (zf′ − f)/√(x + x₀) and ff″ + f‴ = 0,
and omit f(0) = 0; with those choices U_x + V_y = zf″/(2(x + x₀)) ≠ 0. The consistent forms are
the one above, or z = y/√(2(x + x₀)) and V = (zf′ − f)/√(2(x + x₀)) with f‴ + ff″ = 0.

*Needs:* §7.1; Mathlib `deriv`, `iteratedDeriv` and `ContDiff`.

- **Headline** (`blasiusProfile_spec`). For U_∞, ν > 0, x₀ ∈ ℝ and f ∈ C³(ℝ), the similarity field
  of f is divergence-free on {x > −x₀, y > 0}, and it satisfies `IsStationaryPrandtlSolution`
  there with constant pressure (dpE = 0) exactly when f‴ + ff″/2 = 0 on (0, ∞). Its values on the
  wall are the second Check below. Route: with s = x + x₀,
  z_x = −z/(2s) and z_y = √(U_∞/(νs)), so U_x = −U_∞zf″/(2s) = −V_y,
  UU_x + VU_y = −U_∞²ff″/(2s) and νU_yy = U_∞²f‴/s; for fixed x, y ↦ z is a bijection of (0, ∞).

**Checks.**

- For every C³ f, U_x + V_y = 0; with constant pressure, UU_x + VU_y = U_yy holds exactly when
  f‴ + ff″/2 = 0, since the two sides reduce to −ff″/(2(x + x₀)) and f‴/(x + x₀) when
  U_∞ = ν = 1.
- V(x, 0) = −½√(νU_∞/(x + x₀)) f(0) and U(x, 0) = U_∞ f′(0), so the profile satisfies no-slip
  exactly when f(0) = f′(0) = 0.
- g(η) = f(√2 η)/√2 solves g‴ + gg″ = 0, and the profile reads U = g′(η),
  V = (ηg′ − g)/√(2(x + x₀)) with η = y/√(2(x + x₀)) when U_∞ = ν = 1; this is the case β = 0
  of §7.4.

### 7.4 Falkner–Skan profiles

For β ∈ ℝ, a Falkner–Skan function is f ∈ C³([0, ∞)) with f‴ + ff″ + β(1 − f′²) = 0,
f(0) = f′(0) = 0 and f′(η) → 1. For β < 2 and m = β/(2 − β), it gives the self-similar
stationary Prandtl solution (§7.1, ν = 1) on x > 0 with outer flow U_E = x^m:
U = x^m f′(η), η = √((m + 1)/2) y x^((m−1)/2), and V from the divergence equation with
V(x, 0) = 0 (IM26b, (1.4)–(1.5), p. 6, and (1.6), p. 7). The reversed branch is the subclass with
f″(0) < 0, f′ ≤ 0 on [0, η_*] and f′ > 0 on (η_*, ∞) for some η_* > 0 (IM26b, Lemma 1.1, p. 7, after
Stewartson, for β_* < β < 0 with some β_* < 0; IM26b fixes −0.2 < β < 0 in (1.4), p. 6).

IM26b (1.5), whose n is m here, takes η = y/x^((1−m)/2) without the factor √((m + 1)/2); with that
variable the equation is (2 − β)f‴ + ff″ + β(1 − f′²) = 0, not (1.6). At β = 0 the printed pair,
the variable y/√x with f‴ + ff″ = 0, is the inconsistent combination of IM26's Blasius formulas
recorded in §7.3; the consistent equation for that variable is 2f‴ + ff″ = 0.

*Needs:* §7.1, §7.3.

**Checks.**

- β = 0 (m = 0, outer flow 1) is the Blasius profile in the normalisation g‴ + gg″ = 0 of §7.3.
- β = 1 (m = 1, η = y) is Hiemenz's stagnation-point flow U = x f′(y) with
  f‴ + ff″ + 1 − f′² = 0 and outer flow U_E = x.
- With η and U as above and stream function x^((m+1)/2) f(η)/√((m + 1)/2), the stationary Prandtl
  equation with pressure gradient −U_E U_E′ holds exactly when
  ((m + 1)/2)(f‴ + ff″) + m(1 − f′²) = 0 after division by x^(2m−1), and 2m/(m + 1) = β.
- The boundary conditions do not force the reversed-branch signs: for β = 0,
  f″(η) = f″(0) exp(−∫₀^η f), so f″ has one sign; f″(0) ≤ 0 would make f′ nonincreasing from 0,
  contradicting f′ → 1, so f″(0) > 0.

### Examples

- The zero and uniform profiles, the Blasius profile with its two normalisations, and Hiemenz's
  flow.
- The stationary scaling of IM26 on the quadrant.

### Dependencies

- §1.3 of this roadmap; IncompressibleFluids Conventions.
- Mathlib derivatives (`deriv`, `iteratedDeriv`, `ContDiff`, `ContDiffOn`).

## Downstream consumers

These definitions are written for roadmaps on the results of the cited papers: water waves with
corners and the Rayleigh–Taylor condition (CEG26, Theorems 1.1–1.2); large-amplitude, solitary and
overhanging steady waves (WW24, Theorems 5.1 and 5.6; DdPMW26, Theorem 1.1); the stationary Prandtl
equations, separation and reversal (IM26b, Theorems 1.7–1.8), and the inviscid limit of stationary
Navier–Stokes flows (IM26, Theorem 1.2); generalized SQG equations and patches on the half-plane
(Zla25, Theorems 1.1 and 1.3); gradient growth and twisting for two-dimensional Euler flows on
domains (Zla26, Theorem 1.1; DEJ24, Theorem A.3); inviscid damping near monotone shears (MZ24,
Theorem 1.1); weak solutions of three-dimensional Euler flows with vortex-sheet data (EPP25,
Theorem 1.4); and the Stokes semigroup on L^∞_σ of nonsmooth domains (GS26, Theorem 1.1 and
Corollaries 1.5 and 1.7).

## Scope and ownership

This roadmap owns, as definitions with their elementary facts and Checks: periodic slabs; the
no-penetration condition and the spaces L^p_σ(Ω), L^∞_σ(Ω), C_(0,σ)(Ω) of an open set, with
their identification on bounded Lipschitz domains; the no-slip condition; distributional Euler
solutions on open sets and on domains with walls; shear flows; velocities of a vorticity and
Yudovich solutions on finitely connected planar domains and the channel; the Stokes operator with
no-slip condition on an open set, in L²_σ, in the part spaces of a bounded set, and in a solution
class; the kinematic condition; vortex sheets; the generalized SQG laws and patch solutions; the
water-wave equations, the Taylor coefficient and the Rayleigh–Taylor condition; vorticity
functions, the Bernoulli condition, steady, solitary and overhanging water waves; the Prandtl
equations, the Prandtl scaling, and the Blasius and Falkner–Skan profiles. These are the settings
that IncompressibleFluids' Scope and ownership names as outside it.

It does not state any theorem of the papers it cites: no existence, uniqueness, well-posedness,
bifurcation, stability, singularity formation, inviscid limit or boundary-layer justification
result, and no resolvent estimate of the Stokes operator beyond the L² facts that follow from the
form. The description of C_(0,σ)(Ω) on Lipschitz domains, the L^∞ resolvent estimates and analytic
semigroups of GS26, the existence of reversed Falkner–Skan functions, and the equivalences between
the forms of the patch equation are remarks with citations. The determination of a velocity by its
vorticity and data on bounded connected Lipschitz domains and in the channel, and the existence of
Blasius functions and of vorticity functions for flows without stagnation points, are classical
theorems recalled and not used.

Boundaries with other roadmaps:

- IncompressibleFluids owns the whole-space theory: weak divergence and solenoidal fields, the
  Leray projection, the solenoidal Sobolev spaces, the whole-space Stokes operator and semigroup,
  vorticity, the Biot–Savart law and the planar Yudovich solution. Each widening here is recovered
  on the whole space: §1.2 by its statement on ℝ^d, §2.3 by a Check on ℝ², §2.4 by its theorem on
  ℝ^d.
- PDE owns Sobolev spaces on open sets, Lipschitz domains, trace and extension, and the weak
  Dirichlet problem; its statements are scalar and it plans no Stokes operator.
- EllipticSystemsAndElasticity owns Bogovskiĭ's operator, de Rham's theorem and the stationary
  Stokes system on bounded Lipschitz domains; its Layer 10 is stationary.
  GeneralEllipticBoundaryProblems owns the stationary Stokes system on smooth domains and names
  the Stokes operator and its semigroup on domains as outside its scope. The Stokes operator on a
  domain is therefore owned here, at the level of definitions.
- The C₀ semigroup theory, generators and resolvents are Tau Ceti's; they are used for the L²
  Stokes operator only, never for generation on L^∞_σ.
- RieszPotentialTheory owns the Riesz kernels and their Fourier transforms; the gSQG kernel and
  its constant are derived from them here. Tau Ceti's real potential of |f| is not a signed
  velocity law and is not used.
- PlanePotentialFlowAndLift owns complex potentials and the flow past a cylinder; §1.2 states the
  flow past a disc in its own words, and the Bernoulli condition of §6.2 is the free-surface
  condition, a different notion from Bernoulli's pressure law of steady potential flow.

## Exact supplier contracts

### From Mathlib

- `EuclideanSpace`, `MeasureTheory.volume`, `Orientation.rightAngleRotation` (the planar rotation
  J).
- `TestFunction.monoCLM` (test fields on Ω as test fields on the whole space),
  `Submodule.topologicalClosure`, `Bornology.IsBounded`, `IsConnected` (§1.2, §2.4).
- `LinearPMap.adjoint`, `IsSelfAdjoint`, `LinearPMap.graph` and the real inner product (§2.4).
- `AddCircle`, `UnitAddTorus`, `IsZLattice` (§1.1, §4.1).
- `AddCircle.fourierCoeff`, `UnitAddTorus.mFourierCoeff`, `SchwartzMap`, the Fourier transform
  `FourierTransform.fourier` (written `𝓕`) and its inverse `FourierTransformInv.fourierInv`
  (written `𝓕⁻`), `Real.Gamma` and `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`
  (§4.1). Mathlib's Fourier multipliers need a
  symbol of temperate growth, which |ξ|^(−2+2α) is not at 0, so the plane law is stated through
  the inverse transform of an integrable function.
- `Metric.hausdorffDist` (§4.2, §6.4); `Metric.infEDist` (§5.3); `iteratedDeriv` and
  `HolderWith`, with `AddCircle.fourierCoeff`, for the boundary norms of §4.2.
- `deriv`, `iteratedDeriv`, `ContDiff`, `ContDiffOn`, `Real.sqrt` (§7.1, §7.3).
- `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable` (integration by parts, for the jump formulas
  of §3.2).
- `InnerProductSpace.bounded_harmonic_on_complex_plane_is_constant` (§2.3, Liouville).
- `IsCoercive` (Lax–Milgram, for the comparison with EllipticSystemsAndElasticity §10.1).

### From Tau Ceti

- Incompressible fields: `TauCeti.HasWeakDivergenceOn`, `TauCeti.IsSolenoidalOn`,
  `TestFunction.solenoidalSubmodule`, `TestFunction.mem_solenoidalSubmodule_iff_isSolenoidalOn`,
  `TestFunction.ambientToLp`, `TauCeti.solenoidalLp`,
  `TauCeti.topologicalClosure_map_solenoidalSubmodule`, `TauCeti.SolenoidalW1p`,
  `TauCeti.SolenoidalW1p.IsTestField`, `TauCeti.SolenoidalW1p.toLpL`,
  `TauCeti.SolenoidalW1p.toLpL_injective`, `TauCeti.SolenoidalW1p.weakFDerivL`,
  `TauCeti.SolenoidalW1p.dense_setOf_exists_mem_solenoidalSubmodule` (§1.2, §2.4).
- Hilbert–Schmidt inner product: `ContinuousLinearMap.hilbertSchmidtInner` (§2.4).
- Gradient form of H¹_σ(ℝ^d), the form q of §2.4: `TauCeti.SolenoidalW1p.gradientForm`,
  `TauCeti.SolenoidalW1p.gradientForm_apply_apply`, `TauCeti.SolenoidalW1p.gradientForm_apply_self`,
  `TauCeti.SolenoidalW1p.gradientForm_comm`, `TauCeti.SolenoidalW1p.gradientForm_self_nonneg`,
  `TauCeti.SolenoidalW1p.norm_gradientForm_apply_le`; and, for the whole-space theorem of §2.4,
  `TauCeti.SolenoidalW1p.mem_graph_weakLaplacianLp_of_forall_gradientForm_eq` (a field of H¹_σ
  whose gradient form is −(g, ·) has Laplacian ℙg) and `TauCeti.lerayProjection_eq_self_iff`.
- Planar Euler: `Orientation.scalarVorticity`, `Orientation.biotSavartKernel`,
  `Orientation.isSolenoidalOn_convolution_biotSavartKernel`, `Orientation.IsYudovichSolution`
  (§2.3, §4.1).
- Stokes semigroup of the whole space: `TauCeti.stokesSemigroup`,
  `TauCeti.mem_graph_generator_stokesSemigroup_iff`,
  `TauCeti.mem_domain_stokesSemigroup_iff_forall_memSobolev` (§2.4).
- Sobolev spaces and domains: `TauCeti.W1p0`, `Set.IsLipschitzDomain`,
  `TauCeti.PDE.existsUnique_isWeakSolutionDirichlet` (§1.2, §1.3, §2.3);
  `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` (Weyl's lemma, for the first Check of §2.3);
  `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff` (bounded C¹ domains are
  Lipschitz domains, Conventions).
- Closed forms and semigroups: `ContinuousLinearMap.closedFormOperator`,
  `ContinuousLinearMap.mem_graph_closedFormOperator_iff`,
  `ContinuousLinearMap.isSelfAdjoint_closedFormOperator`,
  `ContinuousLinearMap.isResolventAt_closedFormOperator_neg_ofReal`,
  `ContinuousLinearMap.closedFormOperator_comp_continuousLinearEquiv` (the form operator is unchanged
  by a continuous linear equivalence of form domains), `LinearPMap.continuousResolventSet`,
  `TauCeti.Semigroups.IsMDissipative.yosidaLimitSemigroup` (§2.4).
- Curves: `TauCeti.IsJordanCurve` (§4.2).

### From TauCetiRoadmap.IncompressibleFluids

- Conventions (index conventions, classical solutions) for §2.1, §3.1, §5.1, §7.1–§7.2.
- §1.1 (weak divergence, solenoidal fields) for §1.2 and §3.2.
- §1.4 and §2.2 (the whole-space Stokes operator −ℙΔ and the Stokes semigroup) for §2.4's
  whole-space theorem.
- §6.1 (vorticity tensor, planar identification, shear Check) for §2.2, §3.2 and §6.1.
- §6.2 (Biot–Savart law) for §2.3 and §4.1.
- §6.5 (Yudovich solutions on ℝ²) for §2.3's Check.

### From TauCetiRoadmap.PDE

- §1.2 (W^(1,p)_0 as the closure of test functions) for §1.3 and §2.4.
- §1.6 (Lipschitz domains, the trace agreeing with restriction with kernel W^(1,p)_0, the extension
  operator) for §1.2 and §1.3, and the trace for the uniqueness remark and a Check of §2.3; the
  surface measure of a Lipschitz graph over an open set for §3.2; its local-graph description,
  with C¹ graph functions, for the C¹ domains of the Conventions.
- §3.1 (Weyl's lemma and Liouville's theorem) for the first Check of §2.3 and the uniqueness
  remark there.
- §4.2 (the weak Dirichlet problem) for the stream function of §2.3.

### From TauCetiRoadmap.EllipticSystemsAndElasticity

- §2.3 (Bogovskiĭ's operator on bounded connected Lipschitz domains, mapping mean-zero test
  functions to test fields with W^(1,p) bounds) for the density of solenoidal test fields in §1.2.
- §3.1 (de Rham's theorem in W^(−1,p)) for §1.2 and §2.4.
- §10.1 (Leray's formulation and the pressure) for §2.4's Check.

### From TauCetiRoadmap.GeometricMeasureTheory

- §6.2 (divergence theorem on bounded Lipschitz and C¹ domains, with the graph formulas for normal
  and surface measure) for the Checks of §1.2 and the jump formulas of §3.2.

### From TauCetiRoadmap.RieszPotentialTheory

- §1.2 (Fourier transform of the Riesz kernels, with its normalisation in the Conventions) for
  the constant C_α of §4.1.

## References

- [CEG26] D. Córdoba, A. Enciso, N. Grubic, *Finite-time singularity formation for angled-crested
  water waves*, arXiv:2303.00027v4; Duke Math. J. 175 (2026).
- [WW24] E. Wahlén, J. Weber, *Large-amplitude steady gravity water waves with general vorticity
  and critical layers*, arXiv:2204.10071v4; Duke Math. J. 173 (2024), 2197–2257.
- [IM26] S. Iyer, N. Masmoudi, *Global-in-x stability of steady Prandtl expansions for 2D
  Navier–Stokes flows*, arXiv:2008.12347v2; Forum Math. Pi 14 (2026).
- [DdPMW26] J. Dávila, M. del Pino, M. Musso, M. H. Wheeler, *Overhanging solitary water waves*,
  arXiv:2409.01182v1; Invent. Math. 244 (2026).
- [IM26b] S. Iyer, N. Masmoudi, *Reversal in the stationary Prandtl equations*,
  arXiv:2203.02845v4; Publ. Math. IHÉS 144 (2026).
- [Zla26] A. Zlatoš, *Maximal double-exponential growth for the Euler equation on the
  half-plane*, arXiv:2507.04198v2; Invent. Math. 243 (2026).
- [Zla25] A. Zlatoš, *Local regularity and finite time singularity for the generalized SQG
  equation on the half-plane*, arXiv:2305.02427v2; Duke Math. J. 174 (2025), 3493–3533.
- [DEJ24] T. D. Drivas, T. M. Elgindi, I.-J. Jeong, *Twisting in Hamiltonian flows and perfect
  fluids*, arXiv:2305.09582v3; Invent. Math. 238 (2024).
- [MZ24] N. Masmoudi, W. Zhao, *Nonlinear inviscid damping for a class of monotone shear flows in
  finite channel*, arXiv:2001.08564v1; Ann. of Math. 199 (2024).
- [GS26] J. Geng, Z. Shen, *Resolvent estimates in L^∞ for the Stokes operator in nonsmooth
  domains*, arXiv:2408.03844v2; Invent. Math. 243 (2026).
- [EPP25] A. Enciso, J. Peñafiel-Tomás, D. Peralta-Salas, *An extension theorem for weak solutions
  of the 3d incompressible Euler equations and applications to singular flows*,
  arXiv:2404.08115v3; Forum Math. Pi 13 (2025), e21.
- [HHM25] Z. Hassainia, T. Hmidi, N. Masmoudi, *Rigorous derivation of the leapfrogging motion for
  planar Euler equations*, arXiv:2311.15765v2; Invent. Math. 242 (2025).
- [KYZ17] A. Kiselev, Y. Yao, A. Zlatoš, *Local regularity for the modified SQG patch equation*,
  arXiv:1508.07611v1; Comm. Pure Appl. Math. 70 (2017).
- [DLSz09] C. De Lellis, L. Székelyhidi, *The Euler equations as a differential inclusion*,
  arXiv:math/0702079v3; Ann. of Math. 170 (2009), 1417–1436.
- [SZ08] J. Shatah, C. Zeng, *Geometry and a priori estimates for free boundary problems of the
  Euler's equation*, arXiv:math/0608428v2; Comm. Pure Appl. Math. 61 (2008), 698–744.
- [AG13] K. Abe, Y. Giga, *Analyticity of the Stokes semigroup in spaces of bounded functions*,
  Acta Math. 211 (2013); cited through GS26, p. 4, for Lemma 6.3.

Locators are to the arXiv versions listed above, whose printed page numbers equal the PDF page
numbers.
