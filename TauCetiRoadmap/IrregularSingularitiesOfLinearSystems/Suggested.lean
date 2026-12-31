module

public import Mathlib
public import TauCeti.Analysis.Asymptotics.Expansion.Basic

/-!
# Irregular singularities of linear systems: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines
of the README that carry a Lean name, each with every conclusion the README attaches to it, together
with the definitions their statements need. The README's other headlines are targets of the same
standing, stated there in prose with their locators or proof routes, and are not stated here: the
reduction of a diagonalizable leading term and the holomorphic dependence of the normal form on
parameters (§1.2), the formal isotropy group (§1.3), the formal fundamental solution (§1.4), the
open-arc flatness criterion for `exp(q) z^μ` with `q` a polynomial in `1/z` and its form with
coefficients in `B` (§2.1), the genericity of short arcs and of the arcs between consecutive
anti-Stokes directions (§2.2), the actual fundamental solution `F E` and its invertibility (§2.3),
the Stokes matrix of an anti-Stokes direction and its rotation by a full turn (§3.2), the
topological monodromy (§3.3) and the `r`-summability of the normal-form gauge (§5.1), whose
statement needs the `k`-summability of BorelSummabilityAndResurgence §3.1, which the pinned
libraries do not have.

The sector `logSector` is owned by the BorelSummabilityAndResurgence roadmap (§2.1), and the pinned
Tau Ceti does not define it, so this file carries a verbatim local copy with a docstring naming its
owner. The sectorial expansion `HasSectorialExpansion`, uniform in a parameter, is owned here;
at a single parameter it is Tau Ceti's `Asymptotics.HasAsymptoticExpansion` along
`logSubsectorFilter` in the scale `exp(n ζ)` (`hasSectorialExpansion_singleton_iff`). The
routes use Ritt's theorem on sectors, which Tau Ceti states for functions with values in a normed
space (`Asymptotics.isBigO_deriv_of_isBigO_sector`, `TauCeti/Analysis/Asymptotics/Ritt.lean`),
and the Borel–Ritt theorem for coefficients in a complete normed space, AsymptoticExpansions §1.6;
Tau Ceti's Borel–Ritt theorem `Asymptotics.exists_hasAsymptoticExpansion_sector`
(`TauCeti/Analysis/Asymptotics/BorelRitt.lean`) is its case of complex coefficients. The definitions
carry no `sorry`.

Conventions, as in the README. Layer 1 is formal algebra over `R⟦X⟧` for a commutative ring `R`
(a commutative `ℂ`-algebra for the normal form), with `R = ℂ` for Laurent series and convergence.
Layers 2–4 treat holomorphic families `A(z, u)`, `u` in an open set `U` of a finite-dimensional
complex space `P`, of systems `z^(r+1) Y′ = A(z, u) Y` with values in a finite-dimensional local
commutative Banach `ℂ`-algebra `B` with residue character `χ : B →ₐ[ℂ] ℂ`; a single system is a
constant family with `B = ℂ` and `χ` the identity. Sectors are written in the logarithmic
coordinate `ζ` with `z = exp ζ`, so that `z → 0` is `re ζ → -∞`, directions are real numbers,
and a sector of any opening is a set of complex numbers: the system becomes
`dW/dζ = exp(-r ζ) A(exp ζ, u) W`. Matrices are indexed by a finite type `ι`; asymptotic
expansions of matrices are stated entrywise and uniformly in the parameter. The implementation
namespace is `TauCeti`; the prototypes live in this roadmap's namespace.
-/

@[expose] public section

noncomputable section

open Complex Filter Topology Asymptotics Set Finset
open scoped Real Polynomial PowerSeries LaurentSeries

namespace TauCetiRoadmap.IrregularSingularitiesOfLinearSystems

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-! ## Layer 1: formal theory -/

section Formal

variable {R : Type*} [CommRing R]

/-- **1.1** The entrywise formal derivative of a matrix of power series. -/
def formalDeriv (T : Matrix ι ι R⟦X⟧) : Matrix ι ι R⟦X⟧ :=
  T.map fun f => PowerSeries.derivative f

/-- **1.1** `T` is a formal gauge transformation of Poincaré rank `r` from `B` to `A`:
`X^(r+1) T′ = A T − T B`, so that `Y = T Y₀` solves `z^(r+1) Y′ = A Y` when
`z^(r+1) Y₀′ = B Y₀`. -/
def IsFormalGauge (r : ℕ) (A B T : Matrix ι ι R⟦X⟧) : Prop :=
  (PowerSeries.X ^ (r + 1) : R⟦X⟧) • formalDeriv T = A * T - T * B

/-- **1.1** The leading block of `A` at the label `a` of a partition `p` of the indices: the
constant terms of the entries with both indices labelled `a`. -/
def leadingBlock {κ : Type*} [DecidableEq κ] (A : Matrix ι ι R⟦X⟧) (p : ι → κ) (a : κ) :
    Matrix {i // p i = a} {i // p i = a} R :=
  (A.map PowerSeries.constantCoeff).submatrix Subtype.val Subtype.val

/-- **1.1** Formal block splitting over a commutative ring: if the constant term of `A` is block
diagonal for the partition `p` and its blocks have pairwise coprime characteristic polynomials,
then for `r ≥ 1` there is exactly one pair `(T, B)` with `T(0) = 1`, the coefficients of `T` of
positive order block-off-diagonal, `B` block diagonal, and `X^(r+1) T′ = A T − T B`. -/
theorem existsUnique_formalBlockSplitting {κ : Type*} [DecidableEq κ] {r : ℕ} (hr : 1 ≤ r)
    (A : Matrix ι ι R⟦X⟧) (p : ι → κ)
    (hblock : ∀ i j, p i ≠ p j → PowerSeries.constantCoeff (A i j) = 0)
    (hspec : ∀ a b, a ≠ b → IsCoprime (leadingBlock A p a).charpoly (leadingBlock A p b).charpoly) :
    ∃! TB : Matrix ι ι R⟦X⟧ × Matrix ι ι R⟦X⟧,
      TB.1.map PowerSeries.constantCoeff = 1 ∧
      (∀ i j, p i = p j → ∀ n, 1 ≤ n → PowerSeries.coeff n (TB.1 i j) = 0) ∧
      (∀ i j, p i ≠ p j → TB.2 i j = 0) ∧ IsFormalGauge r A TB.2 TB.1 :=
  sorry

/-- **1.2** The diagonal normal form `diag(Λ₁, …, Λₙ)` of polynomials, as a matrix of power
series. -/
def normalFormMatrix (Λ : ι → R[X]) : Matrix ι ι R⟦X⟧ :=
  Matrix.diagonal fun i => (Λ i : R⟦X⟧)

/-- **1.2** Formal normal form over a commutative `ℂ`-algebra, for a diagonal leading term whose
differences are units: for `r ≥ 1` there is exactly one pair `(T, Λ)` with `T(0) = 1`, `Λ` a
family of polynomials of degree at most `r`, and `X^(r+1) T′ = A T − T diag(Λ)`; then
`Λᵢ(0) = A(0)ᵢᵢ`. For `R = ℂ` the hypothesis says that the leading eigenvalues are distinct. -/
theorem existsUnique_formalNormalForm [Algebra ℂ R] {r : ℕ} (hr : 1 ≤ r) (A : Matrix ι ι R⟦X⟧)
    (hdiag : ∀ i j, i ≠ j → PowerSeries.constantCoeff (A i j) = 0)
    (hunit : ∀ i j, i ≠ j →
      IsUnit (PowerSeries.constantCoeff (A i i) - PowerSeries.constantCoeff (A j j))) :
    ∃! TΛ : Matrix ι ι R⟦X⟧ × (ι → R[X]),
      TΛ.1.map PowerSeries.constantCoeff = 1 ∧ (∀ i, (TΛ.2 i).natDegree ≤ r) ∧
      IsFormalGauge r A (normalFormMatrix TΛ.2) TΛ.1 ∧
      ∀ i, (TΛ.2 i).coeff 0 = PowerSeries.constantCoeff (A i i) :=
  sorry

/-- **1.5** A power series over a normed ring is convergent: its coefficients grow at most
geometrically. -/
def IsConvergent {S : Type*} [SeminormedRing S] (f : S⟦X⟧) : Prop :=
  ∃ C > (0 : ℝ), ∃ K > (0 : ℝ), ∀ n, ‖PowerSeries.coeff n f‖ ≤ C * K ^ n

end Formal

/-- The Laurent series `X`. -/
local notation "𝕏" => (HahnSeries.single (1 : ℤ) (1 : ℂ) : ℂ⸨X⸩)

/-- A polynomial as a Laurent series. -/
local notation "↟" c:max => (((c : ℂ⟦X⟧)) : ℂ⸨X⸩)

/-- **1.3** The scalar equation `X^(r+1) t′ = c t` with `c` a polynomial of degree at most `r`
has a nonzero Laurent series solution if and only if `c = m X^r` for an integer `m`. -/
theorem exists_ne_zero_laurent_solution_iff {r : ℕ} (c : ℂ[X]) (hc : c.natDegree ≤ r) :
    (∃ t : ℂ⸨X⸩, t ≠ 0 ∧ 𝕏 ^ (r + 1) * LaurentSeries.derivative ℂ t = ↟c * t) ↔
      ∃ m : ℤ, c = (m : ℂ[X]) * Polynomial.X ^ r :=
  sorry

/-- **1.3** The diagonal normal form `diag(Λ₁, …, Λₙ)` as a matrix of Laurent series. -/
def laurentNormalForm (Λ : ι → ℂ[X]) : Matrix ι ι ℂ⸨X⸩ :=
  Matrix.diagonal fun i => ↟(Λ i)

/-- **1.3** Formal meromorphic classification of normal forms: two diagonal normal forms of
degree at most `r` are related by an invertible gauge transformation over `ℂ⸨X⸩` if and only if
they agree up to a permutation of the indices and up to integer multiples of `X^r`. -/
theorem formallyEquivalent_iff {r : ℕ} (Λ Λ' : ι → ℂ[X]) (hΛ : ∀ i, (Λ i).natDegree ≤ r)
    (hΛ' : ∀ i, (Λ' i).natDegree ≤ r) :
    (∃ T : Matrix ι ι ℂ⸨X⸩, IsUnit T ∧
      𝕏 ^ (r + 1) • T.map (LaurentSeries.derivative ℂ) =
        laurentNormalForm Λ * T - T * laurentNormalForm Λ') ↔
      ∃ σ : ι ≃ ι, ∀ i, ∃ m : ℤ, Λ i - Λ' (σ i) = (m : ℂ[X]) * Polynomial.X ^ r :=
  sorry

/-- **1.5** The determinant of a formal gauge transformation with `T(0) = 1` between systems
with convergent coefficients is convergent. -/
theorem isConvergent_det_of_isFormalGauge {r : ℕ} {A B T : Matrix ι ι ℂ⟦X⟧}
    (hA : ∀ i j, IsConvergent (A i j)) (hB : ∀ i j, IsConvergent (B i j))
    (hT0 : T.map PowerSeries.constantCoeff = 1) (hT : IsFormalGauge r A B T) :
    IsConvergent T.det :=
  sorry

/-! ## Layer 2: sectorial solutions -/

section Sectors

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℂ P]

/-- **2.1** The sector `{x | α < arg x < β, 0 < |x| < ρ}` of the Riemann surface of the
logarithm, in the coordinate `x = exp ζ`. Owned by BorelSummabilityAndResurgence (§2.1);
verbatim local copy. -/
def logSector (α β ρ : ℝ) : Set ℂ :=
  {ζ | ζ.re < Real.log ρ ∧ ζ.im ∈ Ioo α β}

/-- **2.1** The germ at the origin of the closed sector `a ≤ arg z ≤ b`, in the logarithmic
coordinate. -/
def logSubsectorFilter (a b : ℝ) : Filter ℂ :=
  comap re atBot ⊓ 𝓟 {ζ | ζ.im ∈ Icc a b}

/-- **2.1** The family `f(·, u)`, `u ∈ U`, has the asymptotic expansion `∑ cₙ(u) zⁿ` on the open
sector `a < arg z < b`, uniformly in `u ∈ U`: on every closed proper subsector
`a < a' ≤ arg z ≤ b' < b` the remainder after `N` terms is `O(|z|^N)` with one constant for all
`u ∈ U`. -/
def HasSectorialExpansion {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (a b : ℝ)
    (U : Set P) (c : ℕ → P → E) (f : ℂ → P → E) : Prop :=
  ∀ a' b', a < a' → b' < b → ∀ N : ℕ,
    (fun p : ℂ × P => f p.1 p.2 - ∑ n ∈ range N, cexp (n * p.1) • c n p.2)
      =O[logSubsectorFilter a' b' ×ˢ 𝓟 U] fun p => cexp (N * p.1)

/-- **2.1** At a single parameter the sectorial expansion is Tau Ceti's asymptotic expansion in the
scale `exp(n ζ)` along every closed proper subsector. -/
theorem hasSectorialExpansion_singleton_iff {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    (a b : ℝ) (u : P) (c : ℕ → P → E) (f : ℂ → P → E) :
    HasSectorialExpansion a b {u} c f ↔ ∀ a' b', a < a' → b' < b →
      Asymptotics.HasAsymptoticExpansion (logSubsectorFilter a' b') (fun n ζ => cexp (n * ζ))
        (fun n => c n u) fun ζ => f ζ u :=
  sorry

/-- **2.1** An exponential `exp(a z^(-r)) z^μ` is flat on the closed arc `[φ₁, φ₂]` if and only
if `re (a exp(-i r φ)) < 0` on the arc. -/
theorem isFlat_cexp_iff {r : ℕ} (hr : 1 ≤ r) (a μ : ℂ) (φ₁ φ₂ : ℝ) :
    (∀ N : ℕ, (fun ζ => cexp (a * cexp (-(r * ζ)) + μ * ζ)) =O[logSubsectorFilter φ₁ φ₂]
      fun ζ => cexp (N * ζ)) ↔
      ∀ φ ∈ Icc φ₁ φ₂, (a * cexp (-(r * φ * I))).re < 0 :=
  sorry

/-- **2.2** `α` is an anti-Stokes direction of the leading eigenvalues `ev` at rank `r`: the
direction of maximal decay of `exp((ev j − ev i) / (r z^r))` for some `ev i ≠ ev j`. -/
def IsAntiStokes (r : ℕ) (ev : ι → ℂ) (α : ℝ) : Prop :=
  ∃ i j, ev i ≠ ev j ∧ ∃ k : ℤ, (r : ℝ) * α = arg (ev i - ev j) + 2 * π * k

/-- **2.2** The open arc `(a, b)` is generic: it contains no Stokes arc, the closed arc of length
`π/r` bisected by an anti-Stokes direction. -/
def IsGenericArc (r : ℕ) (ev : ι → ℂ) (a b : ℝ) : Prop :=
  ∀ α, IsAntiStokes r ev α → ¬ Icc (α - π / (2 * r)) (α + π / (2 * r)) ⊆ Ioo a b

/-- **2.2** The open arc `(a, b)` is generic uniformly for the leading eigenvalues `ev u`,
`u ∈ U`: either the arc enlarged by some `ε > 0` on both sides is generic for every `u ∈ U`, or
the leading eigenvalues do not depend on `u ∈ U` and the arc is generic for them. -/
def IsUniformlyGenericArc (r : ℕ) (ev : P → ι → ℂ) (U : Set P) (a b : ℝ) : Prop :=
  (∃ ε > (0 : ℝ), ∀ u ∈ U, IsGenericArc r (ev u) (a - ε) (b + ε)) ∨
    ((∀ u ∈ U, ∀ v ∈ U, ev u = ev v) ∧ ∀ u ∈ U, IsGenericArc r (ev u) a b)

end Sectors

section Families

variable {B : Type*} [NormedCommRing B] [NormedAlgebra ℂ B] [CompleteSpace B] [IsLocalRing B]
  [FiniteDimensional ℂ B]
variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℂ P] [FiniteDimensional ℂ P]

/-- **2.3** The Taylor series at `0` of a function with values in `B`. -/
def taylorSeries (f : ℂ → B) : B⟦X⟧ :=
  PowerSeries.mk fun n => (n.factorial : ℂ)⁻¹ • iteratedDeriv n f 0

/-- **2.3** The entrywise Taylor series of a matrix-valued function. -/
def taylorMatrix (A : ℂ → Matrix ι ι B) : Matrix ι ι B⟦X⟧ :=
  Matrix.of fun i j => taylorSeries fun z => A z i j

/-- **2.3** The value `Λ(z)` of a polynomial with coefficients in `B` at a complex number. -/
def evalAt (Λ : B[X]) (z : ℂ) : B :=
  Λ.eval (algebraMap ℂ B z)

/-- **2.3** The standing hypotheses of Layers 2–4: `A` is a family of systems of Poincaré rank
`r ≥ 1`, holomorphic in `(z, u)` on `|z| < ρ`, `u ∈ U` (`U` open), whose leading term `A(0, u)`
is diagonal with entries of pairwise distinct residues `χ(A(0, u)ᵢᵢ)`; and `(T(u), Λ(u))` is
the formal normal form of §1.2 of its Taylor series in `z` at each `u ∈ U`. -/
structure IsNormalFormFamily (r : ℕ) (ρ : ℝ) (U : Set P) (χ : B →ₐ[ℂ] ℂ)
    (A : ℂ → P → Matrix ι ι B) (T : P → Matrix ι ι B⟦X⟧) (Λ : P → ι → B[X]) : Prop where
  one_le_rank : 1 ≤ r
  radius_pos : 0 < ρ
  isOpen : IsOpen U
  differentiableOn : ∀ i j,
    DifferentiableOn ℂ (fun p : ℂ × P => A p.1 p.2 i j) (Metric.ball 0 ρ ×ˢ U)
  diagonal : ∀ u ∈ U, ∀ i j, i ≠ j → A 0 u i j = 0
  distinct : ∀ u ∈ U, ∀ i j, i ≠ j → χ (A 0 u i i) ≠ χ (A 0 u j j)
  gauge_zero : ∀ u ∈ U, (T u).map PowerSeries.constantCoeff = 1
  degree_le : ∀ u ∈ U, ∀ i, (Λ u i).natDegree ≤ r
  isFormalGauge : ∀ u ∈ U,
    IsFormalGauge r (taylorMatrix fun z => A z u) (normalFormMatrix (Λ u)) (T u)

/-- **2.3** `F` is a family of sectorial solutions on `logSector a b R` over `U`: it is
holomorphic in `(ζ, u)`, solves the gauge equation
`dF/dζ = exp(-r ζ) (A(exp ζ, u) F − F Λ(u)(exp ζ))` for each `u ∈ U`, and has the entries of
`T(u)` as asymptotic expansions, uniformly in `u ∈ U`. -/
def IsSectorialSolution (r : ℕ) (U : Set P) (A : ℂ → P → Matrix ι ι B) (Λ : P → ι → B[X])
    (T : P → Matrix ι ι B⟦X⟧) (a b R : ℝ) (F : ℂ → P → Matrix ι ι B) : Prop :=
  (∀ i j, DifferentiableOn ℂ (fun p : ℂ × P => F p.1 p.2 i j) (logSector a b R ×ˢ U)) ∧
  (∀ u ∈ U, ∀ ζ ∈ logSector a b R, ∀ i j, HasDerivAt (fun ξ => F ξ u i j)
      ((cexp (-(r * ζ)) • (A (cexp ζ) u * F ζ u -
        F ζ u * Matrix.diagonal fun k => evalAt (Λ u k) (cexp ζ))) i j) ζ) ∧
  ∀ i j, HasSectorialExpansion a b U (fun n u => PowerSeries.coeff n (T u i j))
    fun ζ u => F ζ u i j

/-- **2.3** Local existence: near every parameter `u₀` and about every direction `θ` there is a
family of sectorial solutions on a sector of some positive opening. -/
theorem exists_local_sectorialSolution {r : ℕ} {ρ : ℝ} {U : Set P} {χ : B →ₐ[ℂ] ℂ}
    {A : ℂ → P → Matrix ι ι B} {T : P → Matrix ι ι B⟦X⟧} {Λ : P → ι → B[X]}
    (hA : IsNormalFormFamily r ρ U χ A T Λ) {u₀ : P} (hu₀ : u₀ ∈ U) (θ : ℝ) :
    ∃ δ > (0 : ℝ), ∃ V ∈ 𝓝 u₀, V ⊆ U ∧ ∃ R > (0 : ℝ), ∃ F : ℂ → P → Matrix ι ι B,
      IsSectorialSolution r V A Λ T (θ - δ) (θ + δ) R F :=
  sorry

/-- **2.4** Gluing on a uniformly generic arc: families of sectorial solutions on a chain of arcs
whose union is uniformly generic can be replaced, near every parameter, by one family of
sectorial solutions on the union. -/
theorem exists_sectorialSolution_of_chain {r : ℕ} {ρ : ℝ} {U : Set P} {χ : B →ₐ[ℂ] ℂ}
    {A : ℂ → P → Matrix ι ι B} {T : P → Matrix ι ι B⟦X⟧} {Λ : P → ι → B[X]}
    (hA : IsNormalFormFamily r ρ U χ A T Λ)
    {m : ℕ} {a b : ℕ → ℝ} (hchain : ∀ ν < m, a ν < a (ν + 1) ∧ b ν < b (ν + 1) ∧ a (ν + 1) < b ν)
    (hgen : IsUniformlyGenericArc r (fun u i => χ (A 0 u i i)) U (a 0) (b m))
    {R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ) {F : ℕ → ℂ → P → Matrix ι ι B}
    (hF : ∀ ν ≤ m, IsSectorialSolution r U A Λ T (a ν) (b ν) R (F ν)) {u₀ : P} (hu₀ : u₀ ∈ U) :
    ∃ V ∈ 𝓝 u₀, V ⊆ U ∧ ∃ G : ℂ → P → Matrix ι ι B,
      IsSectorialSolution r V A Λ T (a 0) (b m) R G :=
  sorry

/-- **2.5** Main asymptotic existence theorem in families: on every uniformly generic arc, near
every parameter, there is a family of sectorial solutions, Gevrey asymptotic of order `1/r` on
every proper subsector, uniformly in the parameter. -/
theorem exists_sectorialSolution {r : ℕ} {ρ : ℝ} {U : Set P} {χ : B →ₐ[ℂ] ℂ}
    {A : ℂ → P → Matrix ι ι B} {T : P → Matrix ι ι B⟦X⟧} {Λ : P → ι → B[X]}
    (hA : IsNormalFormFamily r ρ U χ A T Λ) {a b : ℝ}
    (hgen : IsUniformlyGenericArc r (fun u i => χ (A 0 u i i)) U a b) {u₀ : P} (hu₀ : u₀ ∈ U) :
    ∃ V ∈ 𝓝 u₀, V ⊆ U ∧ ∃ R > (0 : ℝ), ∃ F : ℂ → P → Matrix ι ι B,
      IsSectorialSolution r V A Λ T a b R F ∧
      ∀ a' b' R', a < a' → b' < b → 0 < R' → R' < R → ∃ C > (0 : ℝ), ∃ K > (0 : ℝ),
        ∀ (N : ℕ) (ζ : ℂ) (u : P), u ∈ V → ζ.re ≤ Real.log R' → ζ.im ∈ Icc a' b' → ∀ i j,
          ‖F ζ u i j - ∑ n ∈ range N, cexp (n * ζ) • PowerSeries.coeff n (T u i j)‖ ≤
            C * K ^ N * (N.factorial : ℝ) ^ ((1 : ℝ) / r) * Real.exp (N * ζ.re) :=
  sorry

/-- **2.6** Uniqueness on wide sectors: two families of sectorial solutions over any set
`V ⊆ U` of parameters (a single point allowed) on a sector of opening larger than `π/r`
coincide. -/
theorem sectorialSolution_unique {r : ℕ} {ρ : ℝ} {U : Set P} {χ : B →ₐ[ℂ] ℂ}
    {A : ℂ → P → Matrix ι ι B} {T : P → Matrix ι ι B⟦X⟧} {Λ : P → ι → B[X]}
    (hA : IsNormalFormFamily r ρ U χ A T Λ)
    {V : Set P} (hV : V ⊆ U) {a b R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ) (hab : π / r < b - a)
    {F₁ F₂ : ℂ → P → Matrix ι ι B}
    (h₁ : IsSectorialSolution r V A Λ T a b R F₁) (h₂ : IsSectorialSolution r V A Λ T a b R F₂) :
    ∀ u ∈ V, ∀ ζ ∈ logSector a b R, F₁ ζ u = F₂ ζ u :=
  sorry

/-- **2.7** The expansion of a solution of the gauge equation on a sector is the formal gauge:
a family of solutions on a sector of positive opening whose expansion starts with `1` has the
coefficients of the `T(u)` of §1.2. -/
theorem sectorialExpansion_eq_formalNormalForm {r : ℕ} {ρ : ℝ} {U : Set P} {χ : B →ₐ[ℂ] ℂ}
    {A : ℂ → P → Matrix ι ι B} {T : P → Matrix ι ι B⟦X⟧} {Λ : P → ι → B[X]}
    (hA : IsNormalFormFamily r ρ U χ A T Λ)
    {a b R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ) (hab : a < b) {F : ℂ → P → Matrix ι ι B}
    {c : ℕ → P → Matrix ι ι B} (hc0 : ∀ u ∈ U, c 0 u = 1)
    (hF : ∀ u ∈ U, ∀ ζ ∈ logSector a b R, ∀ i j, HasDerivAt (fun ξ => F ξ u i j)
      ((cexp (-(r * ζ)) • (A (cexp ζ) u * F ζ u -
        F ζ u * Matrix.diagonal fun k => evalAt (Λ u k) (cexp ζ))) i j) ζ)
    (hexp : ∀ i j, HasSectorialExpansion a b U (fun n u => c n u i j) fun ζ u => F ζ u i j) :
    ∀ u ∈ U, ∀ n i j, c n u i j = PowerSeries.coeff n (T u i j) :=
  sorry

/-- **2.8** Gevrey order of the formal gauge: at every parameter, the normal-form gauge is
Gevrey of order `1/r`. -/
theorem norm_coeff_formalNormalForm_le {r : ℕ} {ρ : ℝ} {U : Set P} {χ : B →ₐ[ℂ] ℂ}
    {A : ℂ → P → Matrix ι ι B} {T : P → Matrix ι ι B⟦X⟧} {Λ : P → ι → B[X]}
    (hA : IsNormalFormFamily r ρ U χ A T Λ) {u : P} (hu : u ∈ U) :
    ∃ C > (0 : ℝ), ∃ K > (0 : ℝ), ∀ n i j,
      ‖PowerSeries.coeff n (T u i j)‖ ≤ C * K ^ n * (n.factorial : ℝ) ^ ((1 : ℝ) / r) :=
  sorry

/-! ## Layer 3: the Stokes phenomenon -/

/-- **3.1** The exponential part `exp(L ζ + Q(exp(-ζ)))` of the formal fundamental solution, in
the logarithmic coordinate: `L = Λ_r` and `Q = −∑_{k<r} Λ_k exp(-(r − k) ζ) / (r − k)`. -/
def formalExponential (r : ℕ) (Λ : ι → B[X]) (ζ : ℂ) : Matrix ι ι B :=
  Matrix.diagonal fun j => NormedSpace.exp (ζ • (Λ j).coeff r -
    ∑ k ∈ range r, (cexp (-(((r - k : ℕ) : ℂ) * ζ)) / ((r - k : ℕ) : ℂ)) • (Λ j).coeff k)

/-- **3.1** `S(u)` is the Stokes matrix from `F₁(u)` to `F₂(u)` for every `u ∈ U`:
`F₂ E = F₁ E S` on the common part of the two sectors. -/
def IsStokesMatrix (r : ℕ) (U : Set P) (Λ : P → ι → B[X]) (a₁ b₁ a₂ b₂ R : ℝ)
    (F₁ F₂ : ℂ → P → Matrix ι ι B) (S : P → Matrix ι ι B) : Prop :=
  ∀ u ∈ U, ∀ ζ ∈ logSector a₁ b₁ R ∩ logSector a₂ b₂ R,
    F₂ ζ u * formalExponential r (Λ u) ζ = F₁ ζ u * formalExponential r (Λ u) ζ * S u

/-- **3.1** Stokes matrices: two families of sectorial solutions on overlapping sectors differ by
exactly one constant matrix `S(u)` at each `u ∈ U`; it is holomorphic in `u`, has unit diagonal
and determinant `1`, and its entry `(i, j)` with `i ≠ j` vanishes unless `exp(q_i − q_j)` is flat
on the overlap, that is, unless `re ((χ(A(0)ᵢᵢ) − χ(A(0)ⱼⱼ)) exp(-i r φ)) > 0` at every
direction `φ` of the overlap. -/
theorem existsUnique_stokesMatrix {r : ℕ} {ρ : ℝ} {U : Set P} {χ : B →ₐ[ℂ] ℂ}
    {A : ℂ → P → Matrix ι ι B} {T : P → Matrix ι ι B⟦X⟧} {Λ : P → ι → B[X]}
    (hA : IsNormalFormFamily r ρ U χ A T Λ)
    {a₁ b₁ a₂ b₂ R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ) (hover : max a₁ a₂ < min b₁ b₂)
    {F₁ F₂ : ℂ → P → Matrix ι ι B} (h₁ : IsSectorialSolution r U A Λ T a₁ b₁ R F₁)
    (h₂ : IsSectorialSolution r U A Λ T a₂ b₂ R F₂) :
    ∃ S : P → Matrix ι ι B, IsStokesMatrix r U Λ a₁ b₁ a₂ b₂ R F₁ F₂ S ∧
      (∀ S' : P → Matrix ι ι B, IsStokesMatrix r U Λ a₁ b₁ a₂ b₂ R F₁ F₂ S' →
        ∀ u ∈ U, S' u = S u) ∧
      (∀ i j, DifferentiableOn ℂ (fun u => S u i j) U) ∧
      ∀ u ∈ U, (∀ i, S u i i = 1) ∧ (S u).det = 1 ∧
        ∀ i j, i ≠ j → S u i j ≠ 0 → ∀ φ ∈ Ioo (max a₁ a₂) (min b₁ b₂),
          0 < ((χ (A 0 u i i) - χ (A 0 u j j)) * cexp (-(r * φ * I))).re :=
  sorry

/-- **3.3** A chain of open arcs `(a ν, b ν)`, `ν ≤ m`, turning once around the origin:
consecutive arcs overlap, both ends increase, and the last arc is the first one turned by
`2π`. -/
def IsArcChain (m : ℕ) (a b : ℕ → ℝ) : Prop :=
  (∀ ν < m, a ν < a (ν + 1) ∧ b ν < b (ν + 1) ∧ a (ν + 1) < b ν) ∧
    a m = a 0 + 2 * π ∧ b m = b 0 + 2 * π

/-- **3.3** Monodromy factorization: at each `u ∈ U`, a fundamental solution `W` of the system on
the punctured disc, in the logarithmic coordinate, that equals `F₀ E` on the first sector of a
chain satisfies `W(ζ + 2πi) = W(ζ) exp(2πi L) (S₀ S₁ ⋯ S_{m−1})⁻¹`, where `S_ν` are the Stokes
matrices between consecutive solutions of the gauge equation and the last solution is the first
one turned once. -/
theorem monodromy_eq_mul_inv_prod_stokes {r : ℕ} {U : Set P} {A : ℂ → P → Matrix ι ι B}
    {Λ : P → ι → B[X]} {R : ℝ} (hR : 0 < R)
    {m : ℕ} {a b : ℕ → ℝ} (hchain : IsArcChain m a b) {F : ℕ → ℂ → P → Matrix ι ι B}
    (hF : ∀ ν ≤ m, ∀ u ∈ U, ∀ ζ ∈ logSector (a ν) (b ν) R, ∀ i j,
      HasDerivAt (fun ξ => F ν ξ u i j)
        ((cexp (-(r * ζ)) • (A (cexp ζ) u * F ν ζ u -
          F ν ζ u * Matrix.diagonal fun k => evalAt (Λ u k) (cexp ζ))) i j) ζ)
    (hlast : ∀ u ∈ U, ∀ ζ ∈ logSector (a m) (b m) R, F m ζ u = F 0 (ζ - 2 * π * I) u)
    {S : ℕ → P → Matrix ι ι B} (hS : ∀ ν < m, (∀ u ∈ U, IsUnit (S ν u)) ∧
      IsStokesMatrix r U Λ (a ν) (b ν) (a (ν + 1)) (b (ν + 1)) R (F ν) (F (ν + 1)) (S ν))
    {W : ℂ → P → Matrix ι ι B} (hW : ∀ u ∈ U, ∀ ζ : ℂ, ζ.re < Real.log R → ∀ i j,
      HasDerivAt (fun ξ => W ξ u i j) ((cexp (-(r * ζ)) • (A (cexp ζ) u * W ζ u)) i j) ζ)
    (hW0 : ∀ u ∈ U, ∀ ζ ∈ logSector (a 0) (b 0) R,
      W ζ u = F 0 ζ u * formalExponential r (Λ u) ζ) :
    ∀ u ∈ U, ∀ ζ : ℂ, ζ.re < Real.log R →
      W (ζ + 2 * π * I) u = W ζ u *
        Matrix.diagonal (fun j => NormedSpace.exp ((2 * π * I) • (Λ u j).coeff r)) *
          ((List.range m).map fun ν => S ν u).prod⁻¹ :=
  sorry

/-- **3.4** The Stokes phenomenon is trivial exactly for convergent formal solutions: families of
sectorial solutions over subsets of `U` on sectors of opening larger than `π/r` agree on every
overlap if and only if every entry of the formal gauge `T(u)` converges, for every `u ∈ U`. -/
theorem sectorialSolutions_agree_iff_isConvergent {r : ℕ} {ρ : ℝ} {U : Set P}
    {χ : B →ₐ[ℂ] ℂ} {A : ℂ → P → Matrix ι ι B} {T : P → Matrix ι ι B⟦X⟧} {Λ : P → ι → B[X]}
    (hA : IsNormalFormFamily r ρ U χ A T Λ) :
    (∀ (V : Set P) (a₁ b₁ a₂ b₂ R : ℝ) (F₁ F₂ : ℂ → P → Matrix ι ι B), V ⊆ U → 0 < R → R ≤ ρ →
      π / r < b₁ - a₁ → π / r < b₂ - a₂ →
      IsSectorialSolution r V A Λ T a₁ b₁ R F₁ → IsSectorialSolution r V A Λ T a₂ b₂ R F₂ →
        ∀ u ∈ V, ∀ ζ ∈ logSector a₁ b₁ R ∩ logSector a₂ b₂ R, F₁ ζ u = F₂ ζ u) ↔
      ∀ u ∈ U, ∀ i j, IsConvergent (T u i j) :=
  sorry

/-! ## Layer 4: Malgrange–Sibuya classification -/

/-- **4.1** Analytic classification by Stokes matrices: let two families `A`, `A'` of rank `r`
with the same normal forms `Λ` carry families of sectorial solutions `F`, `F'` on the same chain
of arcs, each closing up after one turn. Their Stokes matrices agree at every `u ∈ U` if and only
if a gauge transformation `G(z, u)`, holomorphic in `(z, u)` with `G(0, u) = 1`, carries `A` to
`A'` and `F` to `F'`. -/
theorem stokesMatrices_eq_iff_exists_gauge {r : ℕ} {ρ : ℝ} {U : Set P} {χ : B →ₐ[ℂ] ℂ}
    {A A' : ℂ → P → Matrix ι ι B} {T T' : P → Matrix ι ι B⟦X⟧} {Λ : P → ι → B[X]}
    (hA : IsNormalFormFamily r ρ U χ A T Λ) (hA' : IsNormalFormFamily r ρ U χ A' T' Λ)
    {m : ℕ} {a b : ℕ → ℝ} (hchain : IsArcChain m a b) {R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ)
    {F F' : ℕ → ℂ → P → Matrix ι ι B}
    (hF : ∀ ν ≤ m, IsSectorialSolution r U A Λ T (a ν) (b ν) R (F ν))
    (hF' : ∀ ν ≤ m, IsSectorialSolution r U A' Λ T' (a ν) (b ν) R (F' ν))
    (hlast : ∀ u ∈ U, ∀ ζ ∈ logSector (a m) (b m) R, F m ζ u = F 0 (ζ - 2 * π * I) u)
    (hlast' : ∀ u ∈ U, ∀ ζ ∈ logSector (a m) (b m) R, F' m ζ u = F' 0 (ζ - 2 * π * I) u)
    {S S' : ℕ → P → Matrix ι ι B}
    (hS : ∀ ν < m,
      IsStokesMatrix r U Λ (a ν) (b ν) (a (ν + 1)) (b (ν + 1)) R (F ν) (F (ν + 1)) (S ν))
    (hS' : ∀ ν < m,
      IsStokesMatrix r U Λ (a ν) (b ν) (a (ν + 1)) (b (ν + 1)) R (F' ν) (F' (ν + 1)) (S' ν)) :
    (∀ ν < m, ∀ u ∈ U, S ν u = S' ν u) ↔
      ∃ G : ℂ → P → Matrix ι ι B,
        (∀ i j, DifferentiableOn ℂ (fun p : ℂ × P => G p.1 p.2 i j) (Metric.ball 0 R ×ˢ U)) ∧
        (∀ u ∈ U, G 0 u = 1) ∧
        (∀ u ∈ U, ∀ z ∈ Metric.ball (0 : ℂ) R, ∀ i j,
          z ^ (r + 1) • deriv (fun w => G w u i j) z = (A' z u * G z u - G z u * A z u) i j) ∧
        ∀ ν ≤ m, ∀ u ∈ U, ∀ ζ ∈ logSector (a ν) (b ν) R, F' ν ζ u = G (cexp ζ) u * F ν ζ u :=
  sorry

/-- **4.2** Realization in families (Birkhoff, Malgrange–Sibuya): near every parameter, every
holomorphic family of matrices with unit diagonal and the zero pattern of §3.1 on the overlaps of
a chain of arcs of opening less than `2π` is the family of Stokes matrices of a family of systems
with given normal forms `Λ(u)`, holomorphic in `u`, with distinct leading residues. -/
theorem exists_system_of_stokesData {r : ℕ} (hr : 1 ≤ r) {U : Set P} (hU : IsOpen U)
    {χ : B →ₐ[ℂ] ℂ} {Λ : P → ι → B[X]}
    (hΛhol : ∀ i k, DifferentiableOn ℂ (fun u => (Λ u i).coeff k) U)
    (hΛ : ∀ u ∈ U, ∀ i, (Λ u i).natDegree ≤ r)
    (hdist : ∀ u ∈ U, ∀ i j, i ≠ j → χ ((Λ u i).coeff 0) ≠ χ ((Λ u j).coeff 0))
    {m : ℕ} {a b : ℕ → ℝ} (hchain : IsArcChain m a b) (hshort : ∀ ν ≤ m, b ν - a ν < 2 * π)
    {S : ℕ → P → Matrix ι ι B} (hShol : ∀ ν < m, ∀ i j, DifferentiableOn ℂ (fun u => S ν u i j) U)
    (hSdiag : ∀ ν < m, ∀ u ∈ U, ∀ i, S ν u i i = 1)
    (hSzero : ∀ ν < m, ∀ u ∈ U, ∀ i j, i ≠ j → S ν u i j ≠ 0 → ∀ φ ∈ Ioo (a (ν + 1)) (b ν),
      0 < ((χ ((Λ u i).coeff 0) - χ ((Λ u j).coeff 0)) * cexp (-(r * φ * I))).re)
    {u₀ : P} (hu₀ : u₀ ∈ U) :
    ∃ V, IsOpen V ∧ u₀ ∈ V ∧ V ⊆ U ∧ ∃ R > (0 : ℝ), ∃ A : ℂ → P → Matrix ι ι B,
      ∃ T : P → Matrix ι ι B⟦X⟧, ∃ F : ℕ → ℂ → P → Matrix ι ι B,
      IsNormalFormFamily r R V χ A T Λ ∧
      (∀ u ∈ V, A 0 u = Matrix.diagonal (fun i => (Λ u i).coeff 0)) ∧
      (∀ ν ≤ m, IsSectorialSolution r V A Λ T (a ν) (b ν) R (F ν)) ∧
      (∀ u ∈ V, ∀ ζ ∈ logSector (a m) (b m) R, F m ζ u = F 0 (ζ - 2 * π * I) u) ∧
      ∀ ν < m,
        IsStokesMatrix r V Λ (a ν) (b ν) (a (ν + 1)) (b (ν + 1)) R (F ν) (F (ν + 1)) (S ν) :=
  sorry

end Families

/-! ## Checks with a Lean name -/

/-- The Euler system `z² Y′ = [[-1, z], [0, 0]] Y`, whose gauge entry is the Euler series. -/
def eulerSystem : Matrix (Fin 2) (Fin 2) ℂ⟦X⟧ :=
  !![-1, PowerSeries.X; 0, 0]

/-- The Euler series `∑_{n ≥ 0} (-1)ⁿ n! z^(n+1)`, as a power series for the Checks of this file;
the series and its coefficients are owned by the BorelSummabilityAndResurgence roadmap (§4.4). -/
def eulerSeries : ℂ⟦X⟧ :=
  PowerSeries.mk fun m => if m = 0 then 0 else (-1 : ℂ) ^ (m - 1) * (m - 1).factorial

/-- **Check (§1.2)** The formal normal form of the Euler system: `Λ = (-1, 0)` and the gauge
`[[1, Ê], [0, 1]]` with the divergent Euler series `Ê`. -/
theorem isFormalGauge_eulerSystem :
    IsFormalGauge 1 eulerSystem (normalFormMatrix ![Polynomial.C (-1), 0])
      !![1, eulerSeries; 0, 1] :=
  sorry

/-- **Check (§1.2, negative control)** The unit hypothesis of §1.2 is needed: over the dual
numbers `ℂ[ε]/(ε²)` the system `[[ε, z], [0, 0]]` of rank `1`, whose leading difference `ε` is
nonzero but not a unit, has no normal-form gauge, since the order-one equation of the entry
`(0, 1)` reads `ε t₁ + 1 = 0`. -/
theorem not_exists_formalNormalForm_dualNumber :
    ¬ ∃ TΛ : Matrix (Fin 2) (Fin 2) (DualNumber ℂ)⟦X⟧ × (Fin 2 → (DualNumber ℂ)[X]),
      TΛ.1.map PowerSeries.constantCoeff = 1 ∧ (∀ i, (TΛ.2 i).natDegree ≤ 1) ∧
      IsFormalGauge 1 !![PowerSeries.C DualNumber.eps, PowerSeries.X; 0, 0]
        (normalFormMatrix TΛ.2) TΛ.1 :=
  sorry

/-- **Check (§1.1, negative control)** At rank `r = 0` the block splitting of
`A = [[1, z], [0, 0]]` has no solution: the recursion meets the resonance `k = 1`. -/
theorem not_exists_formalBlockSplitting_rank_zero :
    ¬ ∃ TB : Matrix (Fin 2) (Fin 2) ℂ⟦X⟧ × Matrix (Fin 2) (Fin 2) ℂ⟦X⟧,
      TB.1.map PowerSeries.constantCoeff = 1 ∧
      (∀ i j, i = j → ∀ n, 1 ≤ n → PowerSeries.coeff n (TB.1 i j) = 0) ∧
      (∀ i j, i ≠ j → TB.2 i j = 0) ∧
      IsFormalGauge 0 !![1, PowerSeries.X; 0, 0] TB.2 TB.1 :=
  sorry

/-- **Check (§1.3, negative control)** The degree bound in §1.3 is needed: `X^(r+1) t′ = X^(r+1) t`
has the nonzero solution `t = exp X`, while `X^(r+1)` is no integer multiple of `X^r`. -/
theorem exists_laurent_solution_X_pow_succ (r : ℕ) :
    ∃ t : ℂ⸨X⸩, t ≠ 0 ∧ 𝕏 ^ (r + 1) * LaurentSeries.derivative ℂ t =
      ↟(Polynomial.X ^ (r + 1) : ℂ[X]) * t :=
  sorry

/-- **Check (§2.2)** Leading eigenvalues `(0, 1 + u/2)` on the unit disc of parameters: the arc
`(-π/6, 7π/6)`, of opening `4π/3`, is uniformly generic. -/
theorem isUniformlyGenericArc_noCollision :
    IsUniformlyGenericArc 1 (fun u : ℂ => ![0, 1 + u / 2]) (Metric.ball 0 1) (-(π / 6))
      (7 * π / 6) :=
  sorry

/-- **Check (§2.2, negative control)** Leading eigenvalues `(0, u)`, which collide at `u = 0`: the
same arc is not uniformly generic on the unit disc, since at `u = -i/2` the anti-Stokes direction
`π/2` has its Stokes arc `[0, π]` inside it. -/
theorem not_isUniformlyGenericArc_collision :
    ¬ IsUniformlyGenericArc 1 (fun u : ℂ => ![0, u]) (Metric.ball 0 1) (-(π / 6)) (7 * π / 6) :=
  sorry

/-! ## Supplier contracts from Mathlib -/

#check @PowerSeries.derivative
#check @PowerSeries.exp
#check @LaurentSeries.derivative
#check @Matrix.charpoly
#check @Matrix.aeval_self_charpoly
#check @Matrix.det_apply
#check @HahnSeries.order
#check @Real.isBigO_exp_comp_exp_comp
#check @Convex.is_const_of_fderivWithin_eq_zero
#check @Matrix.BlockTriangular.det
#check @AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq
#check @Complex.differentiableOn_update_limUnder_of_bddAbove
#check @NormedSpace.exp
#check @DualNumber.eps

end TauCetiRoadmap.IrregularSingularitiesOfLinearSystems
