module

public import Mathlib.Analysis.CStarAlgebra.Module.Constructions
public import Mathlib.Analysis.Fourier.LpSpace
public import Mathlib.LinearAlgebra.CliffordAlgebra.Contraction
public import Mathlib.RingTheory.Nilpotent.Exp
public import TauCeti.LinearAlgebra.Matrix.Pfaffian.Basic
public import TauCeti.Probability.BrownianMotion.Vector.InnerProduct

/-!
# Mathematical quantum theory, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the few definitions they need.

Stated here:

* Pekar scaling (Layer 1): for every coupling `α > 0` the minimal Pekar energy lies in `[−α², 0)`
  and is `α²` times its value at coupling `1`.
* Exponential integrability of the retarded Coulomb interaction (Layer 3): for a Brownian motion in
  `ℝ³`, every `α ≥ 0` and `T > 0`, the interaction is almost surely finite and `exp(α I_T)` is
  integrable, so the polaron partition function is finite.
* The Husimi integral (Layer 6): for a density operator on `Sym^M(ℂ^N)` the Husimi function
  integrates to `1/dim Sym^M(ℂ^N)` against Haar probability on `SU(N)`.
* Gaussian Berezin integrals (Layer 7): the Berezin integral of `exp(Σ ξ_x A_(xy) η_y)` is `det A`,
  and that of `exp(½ Σ θ_i A_(ij) θ_j)` for antisymmetric `A` is the Pfaffian of `A`.

Not statable at the pins, because the carrier named is missing:

* Stability of complete rationality under tensor products of conformal nets, with
  `μ_(A⊗B) = μ_A μ_B` (Layer 4). There is no Möbius group of the circle with its positive-energy
  representations, through which a conformal net is defined, and no index of a faithful normal
  conditional expectation (no operator-valued weights, so no Kosaki index and no minimal index),
  through which the μ-index is defined; Tau Ceti has C*-conditional expectations, with no index.
  The spatial tensor product of the local algebras is Tau Ceti's
  `VonNeumannAlgebra.spatialTensor`.

The statements of Layer 2 (the fibre energies of the Fröhlich Hamiltonian at zero coupling,
`E(p) = min(κ‖p‖², ν)`, the effective mass `1/(2κ)` and the relations between the effective masses
of the standard, strong-coupling and Feynman forms) are not statable either: there is no symmetric
Fock space over `L²(ℝ³)` with its unbounded creation and annihilation operators and its second
quantisation `dΓ` (Tau Ceti has the full, unsymmetrised Fock space only).

Modelling choices, each recorded in the README at the section it concerns: `H¹(ℝ³)` is the set of
`ψ ∈ L²(ℝ³)` of finite kinetic energy, computed on the Fourier side; the tensor power
`(ℂ^N)^(⊗M)` is the coordinate space of functions on multi-indices `Fin M → Fin N`; the Grassmann
algebra on odd generators indexed by a finite linear order `ι` is `ExteriorAlgebra K (ι → K)`.
-/

@[expose] public section

noncomputable section

open MeasureTheory
open scoped NNReal ENNReal InnerProductSpace

namespace TauCetiRoadmap.MathematicalQuantumTheoryDictionary

/-! ## Layer 1: Pekar's functional -/

/-- The kinetic energy `‖∇ψ‖² ∈ [0, ∞]` of `ψ ∈ L²(ℝ³)`. With Mathlib's unitary Fourier transform
`𝓕ψ(ξ) = ∫ e^(−2πi⟨x, ξ⟩) ψ(x) dx`, the gradient becomes multiplication by `2πiξ`, so
`‖∇ψ‖² = ∫ (2π‖ξ‖)² ‖𝓕ψ(ξ)‖² dξ`; it is finite exactly when `ψ ∈ H¹(ℝ³)` (README §1.1). -/
def kineticEnergy (ψ : Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin 3)))) : ℝ≥0∞ :=
  ∫⁻ ξ, ENNReal.ofReal ((2 * Real.pi * ‖ξ‖) ^ 2) *
    ‖Lp.fourierTransformₗᵢ (EuclideanSpace ℝ (Fin 3)) ℂ ψ ξ‖ₑ ^ 2

/-- The Coulomb self-energy `D(|ψ|², |ψ|²) = ∫∫ |ψ(x)|² |ψ(y)|² ‖x − y‖⁻¹ dx dy ∈ [0, ∞]`, which
equals `‖v∗|ψ|²‖²` for the coupling function `v(x) = π^(−3/2)‖x‖⁻²`, since `v∗v = ‖x‖⁻¹`
(README §1.1; Brooks–Seiringer, *The Fröhlich polaron at strong coupling, Part I*, (1.2)). -/
def coulombEnergy (ψ : Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin 3)))) : ℝ≥0∞ :=
  ∫⁻ x, ∫⁻ y, ‖ψ x‖ₑ ^ 2 * ‖ψ y‖ₑ ^ 2 / ‖x - y‖ₑ

/-- The minimal Pekar energy at coupling `α`: the infimum, over `ψ ∈ H¹(ℝ³)` with `‖ψ‖₂ = 1`, of
the particle reduction `𝒫_α(ψ) = ‖∇ψ‖² − α D(|ψ|², |ψ|²)` of the Pekar functional, as an extended
real number. At `α = 1` it is `e_Pek` (README §1.1; Brooks–Seiringer, Part I, (1.2); Seiringer,
*The polaron at strong coupling*, (1.15)). -/
def pekarEnergy (α : ℝ) : EReal :=
  ⨅ (ψ : Lp ℂ 2 (volume : Measure (EuclideanSpace ℝ (Fin 3)))) (_ : ‖ψ‖ = 1)
    (_ : kineticEnergy ψ ≠ ⊤),
    (((kineticEnergy ψ).toReal - α * (coulombEnergy ψ).toReal : ℝ) : EReal)

/-- **Pekar scaling.** For every coupling `α > 0`, `e_Pek(α) = α² e_Pek(1)` and
`−α² ≤ e_Pek(α) < 0`. The scaling comes from the dilations `ψ_λ(x) = λ^(3/2) ψ(λx)` at
`λ = α`; the lower bound `e_Pek(α) ≥ −α²` from Hardy's inequality, which gives
`D(|ψ|², |ψ|²) ≤ 2‖∇ψ‖` for normalised `ψ`; negativity from small dilations (README §1.1). -/
theorem pekarEnergy_scaling {α : ℝ} (hα : 0 < α) :
    pekarEnergy α = ((α ^ 2 : ℝ) : EReal) * pekarEnergy 1 ∧
      ((-α ^ 2 : ℝ) : EReal) ≤ pekarEnergy α ∧ pekarEnergy α < 0 := by
  sorry

/-! ## Layer 3: polaron path measures and the diffusive effective mass -/

/-- The retarded Coulomb interaction of a path `B` in `ℝ³` on `[0, T]`,
`I_T(B) = ∫₀ᵀ ∫₀ᵀ e^(−|t − s|) ‖B_t − B_s‖⁻¹ ds dt ∈ [0, ∞]`, over both time orders and with
`‖0‖⁻¹ = ∞` (README §3.1; Sellke, *Almost quartic lower bound for the Fröhlich polaron's effective
mass via Gaussian domination*, (1.2)). -/
def retardedCoulomb (T : ℝ) (B : ℝ≥0 → EuclideanSpace ℝ (Fin 3)) : ℝ≥0∞ :=
  ∫⁻ t in Set.Icc (0 : ℝ) T, ∫⁻ s in Set.Icc (0 : ℝ) T,
    ENNReal.ofReal (Real.exp (-|t - s|)) / ‖B t.toNNReal - B s.toNNReal‖ₑ

/-- **Exponential integrability of the retarded Coulomb interaction.** Let `W` be a Brownian motion
in `ℝ³` under `P`. For every `α ≥ 0` and `T > 0` the interaction `I_T` of the paths of `W` is
almost surely finite and `exp(α I_T)` is integrable, so the polaron partition function
`Z_(α,T) = E exp(α I_T)` is finite and the polaron path measure is a probability measure
(README §3.2; Bley–Thomas, *Estimates on functional integrals of quantum mechanics and
non-relativistic quantum field theory*, Theorem 2.2). -/
theorem integrable_exp_retardedCoulomb {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω}
    {W : ℝ≥0 → Ω → EuclideanSpace ℝ (Fin 3)} (hW : TauCeti.Probability.IsBrownian W P)
    {α T : ℝ} (hα : 0 ≤ α) (hT : 0 < T) :
    (∀ᵐ ω ∂P, retardedCoulomb T (fun t ↦ W t ω) ≠ ⊤) ∧
      Integrable (fun ω ↦ Real.exp (α * (retardedCoulomb T (fun t ↦ W t ω)).toReal)) P := by
  sorry

/-! ## Layer 6: coherent states, Husimi functions and Wehrl entropies -/

/-- The symmetric tensors `Sym^M(ℂ^N)` inside the tensor power `(ℂ^N)^(⊗M)`, written in
coordinates as functions on multi-indices `i : Fin M → Fin N` (the coordinate at `i` is the
coefficient of `e_(i 0) ⊗ ⋯ ⊗ e_(i (M − 1))`): the tensors invariant under every permutation of the
`M` factors, the range of the symmetriser (README §6.1). -/
def symmetricTensors (N M : ℕ) : Submodule ℂ (EuclideanSpace ℂ (Fin M → Fin N)) where
  carrier := {T | ∀ (σ : Equiv.Perm (Fin M)) (i : Fin M → Fin N), T (i ∘ σ) = T i}
  add_mem' := by
    intro a b ha hb σ i
    simp [ha σ i, hb σ i]
  zero_mem' := by simp
  smul_mem' := by
    intro c a ha σ i
    simp [ha σ i]

/-- The `SU(N)` coherent vector `e_R = (R e₁)^(⊗M)` of `R ∈ SU(N)`, in coordinates
`i ↦ ∏_k R_(i k, 1)`: the orbit of the highest-weight vector `e₁^(⊗M)` (README §6.1;
Lieb–Solovej, *Proof of the Wehrl-type entropy conjecture for symmetric SU(N) coherent states*,
§2). -/
def coherentVector {N : ℕ} [NeZero N] (M : ℕ) (R : Matrix.specialUnitaryGroup (Fin N) ℂ) :
    EuclideanSpace ℂ (Fin M → Fin N) :=
  WithLp.toLp 2 (fun i ↦ ∏ k, (R : Matrix (Fin N) (Fin N) ℂ) (i k) 0)

/-- The Husimi function `u_ρ(R) = Re⟨e_R, ρ e_R⟩` of an operator `ρ` on the tensor power, for the
`SU(N)` coherent vectors; for a density operator the inner product is real and `u_ρ(R)` is
`⟨e_R, ρ e_R⟩` (README §6.2; Nicola–Riccardi–Tilli, *The Wehrl-type entropy conjecture for
symmetric SU(N) coherent states: cases of equality and stability*, (2.2)). -/
def husimi {N : ℕ} [NeZero N] {M : ℕ}
    (ρ : EuclideanSpace ℂ (Fin M → Fin N) →L[ℂ] EuclideanSpace ℂ (Fin M → Fin N))
    (R : Matrix.specialUnitaryGroup (Fin N) ℂ) : ℝ :=
  RCLike.re ⟪coherentVector M R, ρ (coherentVector M R)⟫_ℂ

/-- **The Husimi integral.** Let `μ` be a left-invariant Borel probability measure on `SU(N)`, that
is Haar probability. For every density operator `ρ` on `Sym^M(ℂ^N)` (a positive operator of trace
`1` with range in the symmetric tensors), `∫ u_ρ(R) dμ(R) = 1/dim Sym^M(ℂ^N)`, where
`dim Sym^M(ℂ^N) = C(N + M − 1, M)`: by Schur's lemma `∫ |e_R⟩⟨e_R| dμ(R)` is the projection onto the
symmetric tensors divided by their dimension (README §§6.1–6.2; Nicola–Riccardi–Tilli, (2.3)).
The positivity of `ρ` is not used: the trace and range conditions alone give the value. -/
theorem integral_husimi {N : ℕ} [NeZero N] {M : ℕ}
    [MeasurableSpace (Matrix.specialUnitaryGroup (Fin N) ℂ)]
    [BorelSpace (Matrix.specialUnitaryGroup (Fin N) ℂ)]
    (μ : Measure (Matrix.specialUnitaryGroup (Fin N) ℂ)) [IsProbabilityMeasure μ]
    [μ.IsMulLeftInvariant]
    (ρ : EuclideanSpace ℂ (Fin M → Fin N) →L[ℂ] EuclideanSpace ℂ (Fin M → Fin N))
    (hρ : ρ.IsPositive)
    (htr : LinearMap.trace ℂ (EuclideanSpace ℂ (Fin M → Fin N)) ρ.toLinearMap = 1)
    (hsym : LinearMap.range ρ.toLinearMap ≤ symmetricTensors N M) :
    ∫ R, husimi ρ R ∂μ = 1 / (Nat.choose (N + M - 1) M : ℝ) := by
  sorry

/-! ## Layer 7: Grassmann algebras and Berezin integration -/

variable {K : Type*} [RCLike K]

/-- The odd generator `θ_i` of the Grassmann algebra `Λ_K(ι) = ExteriorAlgebra K (ι → K)` on the
generators indexed by `ι`, for `K = ℝ` or `ℂ` (README §7.1). -/
def grassmannGen {ι : Type*} [DecidableEq ι] (i : ι) : ExteriorAlgebra K (ι → K) :=
  ExteriorAlgebra.ι K (Pi.single i 1)

/-- The Grassmann derivative `∂_(θ_i)`, acting from the left: contraction with the `i`-th
coordinate functional, the odd derivation with `∂_(θ_i)(θ_i F) = F` for `F` free of `θ_i`
(README §7.3; Bauerschmidt–Crawford–Helmuth–Swan, *Random spanning forests and hyperbolic
symmetry*, (2.4)). -/
def grassmannDeriv {ι : Type*} (i : ι) : Module.End K (ExteriorAlgebra K (ι → K)) :=
  CliffordAlgebra.contractLeft (LinearMap.proj i)

/-- The Berezin integral on the Grassmann algebra of a finite linearly ordered `ι`: the coefficient
of the top monomial `θ_(i₁) θ_(i₂) ⋯ θ_(i_m)`, `i₁ < ⋯ < i_m`, obtained by applying
`∂_(θ_(i₁))`, then `∂_(θ_(i₂))`, …, then `∂_(θ_(i_m))`, and taking the degree-`0` part (README §7.3;
Bauerschmidt–Crawford–Helmuth, *Percolation transition for random forests in d ≥ 3*, §1.2, after
(1.13)). -/
def berezin {ι : Type*} [Fintype ι] [LinearOrder ι] (F : ExteriorAlgebra K (ι → K)) : K :=
  ExteriorAlgebra.algebraMapInv
    ((((Finset.univ : Finset ι).sort (· ≤ ·)).map grassmannDeriv).reverse.prod F)

/-- **The Gaussian Berezin integral.** Index the generators by pairs `(x, 0)` and `(x, 1)` of
`X ×ₗ Fin 2`, with `ξ_x = θ_(x, 0)` and `η_x = θ_(x, 1)`, so that the top monomial in increasing
order is `∏_x ξ_x η_x`. For every square matrix `A` over `X`,
`∫ ∏_x dη_x dξ_x exp(Σ_(x,y) ξ_x A_(xy) η_y) = det A` (README §7.3; Bauerschmidt–Brydges–Slade,
*Introduction to a renormalisation group method*, Exercise 11.3.3 (ii)). -/
theorem berezin_exp_gaussian {X : Type*} [Fintype X] [LinearOrder X] (A : Matrix X X K) :
    berezin (IsNilpotent.exp (∑ x, ∑ y, A x y •
      (grassmannGen (K := K) (toLex (x, (0 : Fin 2))) * grassmannGen (toLex (y, (1 : Fin 2))))))
      = A.det := by
  sorry

/-- **The Pfaffian Berezin integral.** For an antisymmetric matrix `A` over a finite linearly
ordered `ι`, the Berezin integral of `exp(½ Σ_(i,j) θ_i A_(ij) θ_j)` is the Pfaffian of `A`, Tau
Ceti's `Matrix.pfaffian` (README §7.3). -/
theorem berezin_exp_pfaffian {ι : Type*} [Fintype ι] [LinearOrder ι] (A : Matrix ι ι K)
    (hA : A.transpose = -A) :
    berezin (IsNilpotent.exp ((1 / 2 : K) • ∑ i, ∑ j, A i j •
      (grassmannGen (K := K) i * grassmannGen j))) = A.pfaffian := by
  sorry

end TauCetiRoadmap.MathematicalQuantumTheoryDictionary

end
