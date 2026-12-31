module

public import Mathlib
public import TauCeti.Analysis.Calculus.ContDiff.SymbolClass.Semiclassical
public import TauCeti.Analysis.Calculus.Morse.Basic
public import TauCeti.Analysis.Matrix.Hermitian.Signature.Basic
public import TauCeti.Geometry.Symplectic.Hamiltonian.Basic
public import TauCeti.Geometry.Symplectic.Standard.Compatible

/-!
# Semiclassical analysis: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for headline targets of the layers, so that contributors
and reviewers converge on names and signatures; discharging all of them finishes neither a layer
nor the roadmap.

Conventions are those of the README: phase space is `E n × E n` with `E n = ℝⁿ` as
`EuclideanSpace ℝ (Fin n)`, points `(x, ξ)`, the parameter `h` ranges over `(0, 1]`, and a symbol
family is a map `a : ℝ → E n × E n → ℂ`, of which only the members `a h` with `0 < h ≤ 1`
matter. The Weyl quantization is defined by Zworski's iterated integral, with the `y`-integral
inside: for `a h ∈ S(m)` and `u` a Schwartz function the inner integral decays rapidly in `ξ`,
so both integrals converge absolutely.

The Poisson bracket here is Zworski's `{p, q} = H_p q`; `poissonBracket_eq_stdSymplecticForm`
pins it against Tau Ceti's `TauCeti.SymplecticForm.poissonBracket`, which has the opposite order.

Several headline targets are stated in the README in words and not here, because this file has no
carrier for their objects: Egorov's theorem (§§4.2–4.3), which needs the unitary propagator on
`L²`; the self-adjoint realizations and functional calculus of Layer 3; the semiclassical
wavefront set (§5.4); Lagrangian states, half-densities and the Maslov quantization condition
(§§7.3–7.5), which need half-density bundles and Tau Ceti's `TauCeti.TotallyRealLoop` of a
Lagrangian submanifold; the Morse index theorem in Maslov form (§6.3); and quantized canonical
transformations (Layer 9). The Morse–Bott stationary phase of §6.2 is stated in the adapted
coordinates that Tau Ceti's `TauCeti.exists_morseBott_chart_of_contDiffOn`
(`TauCeti/Analysis/Calculus/Morse/Bott.lean`) provides; the general statement is that one after
a change of variables and a partition of unity.

The definitions have real bodies; every theorem is stated with `sorry`.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.SemiclassicalAnalysis

open Complex Filter Topology Set MeasureTheory
open scoped Real ContDiff InnerProductSpace SchwartzMap ComplexConjugate

/-- `ℝⁿ` with its Euclidean structure. -/
abbrev E (n : ℕ) : Type := EuclideanSpace ℝ (Fin n)

variable {n : ℕ}

/-! ## Layer 1: symbols and quantization -/

/-- The Japanese bracket `⟨z⟩ = (1 + ‖z‖²)^{1/2}`. -/
def japanese {X : Type*} [Norm X] (z : X) : ℝ := √(1 + ‖z‖ ^ 2)

/-- **1.1** An order function on phase space (Zworski, (4.4.1), p. 72). -/
structure IsOrderFunction (m : E n × E n → ℝ) : Prop where
  pos : ∀ z, 0 < m z
  measurable : Measurable m
  moderate : ∃ C N : ℝ, ∀ z w, m w ≤ C * japanese (z - w) ^ N * m z

/-- **1.1** The symbol class `S_δ(m)` over `0 < h ≤ 1` (Zworski, (4.4.2)–(4.4.3), p. 72). -/
def SymbolClass (n : ℕ) (δ : ℝ) (m : E n × E n → ℝ) : Set (ℝ → E n × E n → ℂ) :=
  {a | (∀ h ∈ Ioc (0 : ℝ) 1, ContDiff ℝ ∞ (a h)) ∧
    ∀ k : ℕ, ∃ C, ∀ h ∈ Ioc (0 : ℝ) 1, ∀ z,
      ‖iteratedFDeriv ℝ k (a h) z‖ ≤ C * h ^ (-(δ * k)) * m z}

/-- **1.1** Tau Ceti's semiclassical classes, which gain `⟨z⟩` per derivative, lie in
`S_δ(⟨z⟩^s)`. -/
theorem mem_symbolClass_of_isSemiclassicalSymbol {δ s : ℝ} {a : ℝ → E n × E n → ℂ}
    (ha : TauCeti.IsSemiclassicalSymbol (Ioc 0 1) δ s a) :
    a ∈ SymbolClass n δ fun z => japanese z ^ s :=
  sorry

/-- **1.3** The Weyl quantization `a^w(x, hD) u` of a single symbol at parameter `h`, on Schwartz
functions (Zworski, (4.1.2), p. 56). -/
def weylQuantization (h : ℝ) (a : E n × E n → ℂ) (u : 𝓢(E n, ℂ)) (x : E n) : ℂ :=
  ((2 * π * h) ^ n)⁻¹ *
    ∫ ξ, ∫ y, exp (I * ⟪x - y, ξ⟫_ℝ / h) * a (midpoint ℝ x y, ξ) * u y

/-- **1.3** The Weyl quantization of a symbol in `S(m)` maps Schwartz space to itself. -/
theorem exists_schwartz_weylQuantization {m : E n × E n → ℝ} (hm : IsOrderFunction m)
    {a : ℝ → E n × E n → ℂ} (ha : a ∈ SymbolClass n 0 m) {h : ℝ} (hh : h ∈ Ioc (0 : ℝ) 1)
    (u : 𝓢(E n, ℂ)) : ∃ v : 𝓢(E n, ℂ), ⇑v = weylQuantization h (a h) u :=
  sorry

/-- **1.3** Check: the Weyl quantization of `x ξ` on `ℝ` is `x hD − ih/2`. -/
theorem weylQuantization_mul_fst_snd (h : ℝ) (hh : 0 < h) (u : 𝓢(E 1, ℂ)) (x : E 1) :
    weylQuantization h (fun z => ((z.1 0 * z.2 0 : ℝ) : ℂ)) u x =
      -I * h * x 0 * fderiv ℝ u x (EuclideanSpace.single 0 1) - I * h / 2 * u x :=
  sorry

/-! ## Layer 2: symbol calculus -/

/-- Zworski's Poisson bracket `{f, g} = ⟨∂_ξ f, ∂_x g⟩ − ⟨∂_x f, ∂_ξ g⟩`. -/
def poissonBracket (f g : E n × E n → ℂ) (z : E n × E n) : ℂ :=
  ∑ j, (fderiv ℝ f z (0, EuclideanSpace.single j 1) * fderiv ℝ g z (EuclideanSpace.single j 1, 0) -
    fderiv ℝ f z (EuclideanSpace.single j 1, 0) * fderiv ℝ g z (0, EuclideanSpace.single j 1))

/-- Convention pin: `{f, g}` is Tau Ceti's bracket of `g` and `f` for the standard symplectic
form `ω((x, ξ), (y, η)) = ⟨x, η⟩ − ⟨ξ, y⟩`. -/
theorem poissonBracket_eq_stdSymplecticForm {f g : E n × E n → ℝ} (hf : Differentiable ℝ f)
    (hg : Differentiable ℝ g) (z : E n × E n) :
    poissonBracket (fun w => (f w : ℂ)) (fun w => (g w : ℂ)) z =
      ((TauCeti.stdSymplecticForm (V := E n)).poissonBracket g f z : ℂ) :=
  sorry

/-- **2.1** Composition and the Moyal product to second order:
`a^w b^w = c^w` with `c = a b + (h / 2i) {a, b} + O_{S(m₁ m₂)}(h²)` (Zworski, Theorems 4.11–4.12,
pp. 66–68). -/
theorem weylQuantization_comp {m₁ m₂ : E n × E n → ℝ} (hm₁ : IsOrderFunction m₁)
    (hm₂ : IsOrderFunction m₂) {a b : ℝ → E n × E n → ℂ} (ha : a ∈ SymbolClass n 0 m₁)
    (hb : b ∈ SymbolClass n 0 m₂) :
    ∃ c ∈ SymbolClass n 0 (m₁ * m₂),
      (∀ h ∈ Ioc (0 : ℝ) 1, ∀ u v : 𝓢(E n, ℂ), ⇑v = weylQuantization h (b h) u →
        weylQuantization h (a h) v = weylQuantization h (c h) u) ∧
      (fun (h : ℝ) z => ((h : ℂ) ^ 2)⁻¹ *
        (c h z - a h z * b h z - h / (2 * I) * poissonBracket (a h) (b h) z)) ∈
          SymbolClass n 0 (m₁ * m₂) :=
  sorry

/-- **2.2** The Calderón–Vaillancourt bound, uniform in `h`, for `S_δ` with `0 ≤ δ ≤ 1/2`
(Zworski, Theorem 4.23, p. 85). -/
theorem norm_weylQuantization_le {δ : ℝ} (hδ : δ ∈ Icc (0 : ℝ) (1 / 2))
    {a : ℝ → E n × E n → ℂ} (ha : a ∈ SymbolClass n δ 1) :
    ∃ C, ∀ h ∈ Ioc (0 : ℝ) 1, ∀ u : 𝓢(E n, ℂ),
      eLpNorm (weylQuantization h (a h) u) 2 volume ≤ ENNReal.ofReal C * eLpNorm u 2 volume :=
  sorry

/-- **2.4** The sharp Gårding inequality (Zworski, Theorem 4.32, p. 93). -/
theorem weylQuantization_inner_ge_neg {a : ℝ → E n × E n → ℝ}
    (ha : (fun h z => (a h z : ℂ)) ∈ SymbolClass n 0 1) (hpos : ∀ h z, 0 ≤ a h z) :
    ∃ C, ∀ h ∈ Ioc (0 : ℝ) 1, ∀ u : 𝓢(E n, ℂ),
      -(C * h * ∫ x, ‖u x‖ ^ 2) ≤
        (∫ x, conj (u x) * weylQuantization h (fun z => (a h z : ℂ)) u x).re :=
  sorry

/-! ## Layer 5: semiclassical measures -/

/-- **5.2** `μ` is the semiclassical defect measure of `u j` at parameters `hs j`: for every real
`a ∈ C_c^∞(ℝ^{2n})`, `⟨a^w u j, u j⟩ → ∫ a dμ`. -/
def IsSemiclassicalMeasure (hs : ℕ → ℝ) (u : ℕ → 𝓢(E n, ℂ)) (μ : Measure (E n × E n)) : Prop :=
  ∀ a : E n × E n → ℝ, ContDiff ℝ ∞ a → HasCompactSupport a →
    Tendsto (fun j => ∫ x, conj (u j x) * weylQuantization (hs j) (fun z => (a z : ℂ)) (u j) x)
      atTop (𝓝 (∫ z, (a z : ℂ) ∂μ))

/-- **5.2** Existence of semiclassical defect measures for bounded families (Zworski,
Theorem 5.2, p. 100), here for Schwartz functions. -/
theorem exists_semiclassicalMeasure {hs : ℕ → ℝ} (hs0 : Tendsto hs atTop (𝓝[>] 0))
    {u : ℕ → 𝓢(E n, ℂ)} {C : ℝ} (hu : ∀ j, ∫ x, ‖u j x‖ ^ 2 ≤ C) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ μ : Measure (E n × E n), IsFiniteMeasure μ ∧
      μ univ ≤ ENNReal.ofReal C ∧ IsSemiclassicalMeasure (hs ∘ φ) (u ∘ φ) μ :=
  sorry

/-- A smooth potential `V` is *confining of degree `k`*: `|∂^α V| ≤ C⟨x⟩^k` and `V ≥ c⟨x⟩^k`
outside a ball (Zworski, (6.2.1), p. 124). -/
structure IsConfining {X : Type*} [NormedAddCommGroup X] [InnerProductSpace ℝ X]
    (V : X → ℝ) (k : ℝ) : Prop where
  pos : 0 < k
  contDiff : ContDiff ℝ ∞ V
  bound : ∀ j : ℕ, ∃ C, ∀ x, ‖iteratedFDeriv ℝ j V x‖ ≤ C * japanese x ^ k
  lower : ∃ c R, 0 < c ∧ ∀ x, R ≤ ‖x‖ → c * japanese x ^ k ≤ V x

/-- The Schrödinger operator `−h²Δ + V` on a function. -/
def schrodinger (h : ℝ) (V : E n → ℝ) (u : E n → ℂ) (x : E n) : ℂ :=
  -(h : ℂ) ^ 2 * Laplacian.laplacian u x + V x * u x

/-- **5.3** Support and invariance of defect measures of quasimodes: if
`‖(P − E) u j‖ = o(1)` the measure lives on `p⁻¹(E)`, and if `‖(P − E) u j‖ = o(h)` it is
invariant, `∫ {p, a} dμ = 0` (Zworski, Theorems 5.3–5.4, pp. 104–105). -/
theorem semiclassicalMeasure_invariant {V : E n → ℝ} {k : ℝ} (hV : IsConfining V k) {En : ℝ}
    {hs : ℕ → ℝ} (hs0 : Tendsto hs atTop (𝓝[>] 0)) {u : ℕ → 𝓢(E n, ℂ)}
    (hu : ∀ j, ∫ x, ‖u j x‖ ^ 2 = 1) {μ : Measure (E n × E n)}
    (hμ : IsSemiclassicalMeasure hs u μ)
    (hP : Tendsto (fun j => (hs j)⁻¹ ^ 2 *
      ∫ x, ‖schrodinger (hs j) V (u j) x - En * u j x‖ ^ 2) atTop (𝓝 0)) :
    μ {z | ‖z.2‖ ^ 2 + V z.1 ≠ En} = 0 ∧ μ univ = 1 ∧
      ∀ a : E n × E n → ℝ, ContDiff ℝ ∞ a → HasCompactSupport a →
        ∫ z, poissonBracket (fun w => ((‖w.2‖ ^ 2 + V w.1 : ℝ) : ℂ)) (fun w => (a w : ℂ)) z ∂μ = 0 :=
  sorry

/-! ## Layer 6: stationary phase with Morse–Bott phases -/

/-- The Hessian matrix in the fibre variable `v` at `(c, 0)` of a phase `φ (c, v)`. -/
def fibreHessian {d k : ℕ} (φ : E d × E k → ℝ) (c : E d) : Matrix (Fin k) (Fin k) ℝ :=
  Matrix.of fun i j =>
    fderiv ℝ (fun v => fderiv ℝ (fun w => φ (c, w)) v) 0
      (EuclideanSpace.single i 1) (EuclideanSpace.single j 1)

/-- **6.2** Leading term of stationary phase for a Morse–Bott phase in adapted coordinates: the
critical set near the support is `{v = 0}`, along which `φ` is constant and its fibre Hessian
nondegenerate (Guillemin–Sternberg, (11.7), p. 278). -/
theorem stationaryPhase_morseBott {d k : ℕ} {φ : E d × E k → ℝ} (hφ : ContDiff ℝ ∞ φ)
    {φ₀ : ℝ} (hφ₀ : ∀ c, φ (c, 0) = φ₀)
    (hcrit : ∀ c, fderiv ℝ (fun w => φ (c, w)) 0 = 0)
    (hnd : ∀ c, (fibreHessian φ c).det ≠ 0) (hsymm : ∀ c, (fibreHessian φ c).IsHermitian)
    (honly : ∀ c v, v ≠ 0 → fderiv ℝ φ (c, v) ≠ 0)
    {a : E d × E k → ℂ} (ha : ContDiff ℝ ∞ a) (hac : HasCompactSupport a) :
    ∃ C, ∀ h ∈ Ioc (0 : ℝ) 1,
      ‖(∫ z, exp (I * φ z / h) * a z) -
          exp (I * φ₀ / h) * ((2 * π * h) ^ ((k : ℝ) / 2) : ℝ) *
            ∫ c, exp (I * π * ((hsymm c).signature : ℝ) / 4) *
              (|(fibreHessian φ c).det| ^ (-(1 / 2 : ℝ)) : ℝ) * a (c, 0)‖ ≤
        C * h ^ ((k : ℝ) / 2 + 1) :=
  sorry

/-! ## Layer 7: WKB states and Bohr–Sommerfeld quasimodes -/

/-- **7.1** Check: the WKB identity for `−h²Δ + V`, for `h ≠ 0` (Guillemin–Sternberg, §1.3;
README §7.1, first check): exact, with the eikonal term, the transport term and the remainder
`−h²Δa`. -/
theorem schrodinger_wkb {h : ℝ} (hh : h ≠ 0) (V : E n → ℝ) {φ : E n → ℝ} {a : E n → ℂ}
    (hφ : ContDiff ℝ 2 φ) (ha : ContDiff ℝ 2 a) (x : E n) :
    schrodinger h V (fun y => exp (I * φ y / h) * a y) x =
      exp (I * φ x / h) * (((‖gradient φ x‖ ^ 2 + V x : ℝ) : ℂ) * a x -
        I * h * (2 * fderiv ℝ a x (gradient φ x) +
          (Laplacian.laplacian φ x : ℂ) * a x) -
        (h : ℂ) ^ 2 * Laplacian.laplacian a x) :=
  sorry

/-- The classical action `∫_{V ≤ E} (E − V)^{1/2}` of a one-dimensional well. -/
def wellAction (V : ℝ → ℝ) (En : ℝ) : ℝ := ∫ x in {x | V x ≤ En}, √(En - V x)

/-- **7.6** One-dimensional Bohr–Sommerfeld quasimodes: in a window of regular energies (the sublevel
set is an interval on whose interior `V < E`, with `V′ ≠ 0` at its ends), an energy
whose action is `πh(k + ½)` is within `O(h²)` of the spectrum, witnessed by a normalized
quasimode. -/
theorem bohrSommerfeld_quasimode_one_dim {V : ℝ → ℝ} {k : ℝ} (hV : IsConfining V k)
    {E₁ E₂ : ℝ} (hwin : ∀ En ∈ Icc E₁ E₂, ∃ a b, a < b ∧ {x | V x ≤ En} = Icc a b ∧
      (∀ x ∈ Ioo a b, V x < En) ∧ deriv V a ≠ 0 ∧ deriv V b ≠ 0) :
    ∃ C h₁ : ℝ, 0 < h₁ ∧ ∀ h ∈ Ioc 0 h₁, ∀ En ∈ Icc E₁ E₂, ∀ j : ℕ,
      wellAction V En = π * h * (j + 1 / 2) →
        ∃ u : 𝓢(ℝ, ℂ), ∫ x, ‖u x‖ ^ 2 = 1 ∧
          ∫ x, ‖-(h : ℂ) ^ 2 * deriv (deriv u) x + V x * u x - En * u x‖ ^ 2 ≤ (C * h ^ 2) ^ 2 :=
  sorry

/-! ## Layer 8: spectral asymptotics -/

/-- **8.1** Weyl's law for `−h²Δ + V` with `V` confining, stated for any complete orthonormal
family of Schwartz eigenfunctions (Zworski, Theorem 6.8, p. 132). -/
theorem weyl_law {V : E n → ℝ} {k : ℝ} (hV : IsConfining V k) {a b : ℝ} (hab : a < b)
    (ev : ℝ → ℕ → ℝ) (ψ : ℝ → ℕ → 𝓢(E n, ℂ))
    (horth : ∀ h ∈ Ioc (0 : ℝ) 1, Orthonormal ℂ fun j => (ψ h j).toLp 2 (volume : Measure (E n)))
    (hcomplete : ∀ h ∈ Ioc (0 : ℝ) 1, (Submodule.span ℂ
      (range fun j => (ψ h j).toLp 2 (volume : Measure (E n)))).topologicalClosure = ⊤)
    (heig : ∀ h ∈ Ioc (0 : ℝ) 1, ∀ j x, schrodinger h V (ψ h j) x = ev h j * ψ h j x) :
    Tendsto (fun h => (2 * π * h) ^ n * ({j | ev h j ∈ Icc a b}.ncard : ℝ)) (𝓝[>] 0)
      (𝓝 (volume {z : E n × E n | ‖z.2‖ ^ 2 + V z.1 ∈ Icc a b}).toReal) :=
  sorry

/-- The quadratic form `∫ h² |∇u|² + V |u|²` of `−h²Δ + V`. -/
def schrodingerForm (h : ℝ) (V : E n → ℝ) (u : 𝓢(E n, ℂ)) : ℝ :=
  ∫ x, (h ^ 2 * ∑ j, ‖fderiv ℝ u x (EuclideanSpace.single j 1)‖ ^ 2 + V x * ‖u x‖ ^ 2)

/-- **8.2** Harmonic approximation of the ground energy at a single nondegenerate minimum `x₀`:
with `λᵢ` the eigenvalues of `Hess V(x₀)` along an orthonormal basis `b`, the bottom of the
spectrum is `h Σ (λᵢ/2)^{1/2} + O(h^{6/5})` (Simon 1983: Theorem 1.1 for the limit, (14) and the
proof of Theorem 3.2 for the rate). -/
theorem groundEnergy_harmonicApproximation {V : E n → ℝ} {k : ℝ} (hV : IsConfining V k)
    {x₀ : E n} (hV₀ : V x₀ = 0) (hpos : ∀ x, x ≠ x₀ → 0 < V x)
    (hnd : TauCeti.IsNondegenerateCriticalPoint V x₀)
    (b : OrthonormalBasis (Fin n) ℝ (E n)) (lam : Fin n → ℝ)
    (hb : ∀ i v, fderiv ℝ (fderiv ℝ V) x₀ (b i) v = lam i * ⟪b i, v⟫_ℝ) :
    ∃ C, ∀ᶠ h in 𝓝[>] 0,
      |(⨅ u : {u : 𝓢(E n, ℂ) // ∫ x, ‖u x‖ ^ 2 = 1}, schrodingerForm h V u) -
          h * ∑ i, √(lam i / 2)| ≤ C * h ^ (6 / 5 : ℝ) :=
  sorry

end TauCetiRoadmap.SemiclassicalAnalysis
