module

public import Mathlib

/-!
# Irregular singularities of linear systems: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines
of the README that carry a Lean name, each with every conclusion the README attaches to it, together
with the definitions their statements need. The README's other headlines are targets of the same
standing, stated there in prose with their locators or proof routes, and are not stated here: the
reduction of a diagonalizable leading term (§1.2), the formal isotropy group (§1.3), the formal
fundamental solution (§1.4), the open-arc flatness criterion for `exp(q) z^μ` with `q` a polynomial
in `1/z` (§2.1), the genericity of short arcs and of the arcs between consecutive anti-Stokes
directions (§2.2), the actual fundamental solution `F E` and its invertibility (§2.3), the Stokes
matrix of an anti-Stokes direction and its rotation by a full turn (§3.2), the topological monodromy
(§3.3) and the `r`-summability of the normal-form gauge (§5.1), whose statement needs the sibling's
`k`-summability, which the pinned libraries do not have.

The asymptotic expansion `HasAsymptoticExpansion` is owned by the AsymptoticExpansions roadmap
(§1.1) and the sector `logSector` by the BorelSummabilityAndResurgence roadmap (§2.1); the
pinned Tau Ceti defines neither, so this file carries verbatim local copies with docstrings naming
their owners. The definitions carry no `sorry`.

Conventions, as in the README. A system at the origin of Poincaré rank `r` is
`z^(r+1) Y′ = A(z) Y` with `A` holomorphic at `0`. Sectors are written in the logarithmic
coordinate `ζ` with `z = exp ζ`, so that `z → 0` is `re ζ → -∞`, directions are real numbers,
and a sector of any opening is a set of complex numbers: the system becomes
`dW/dζ = exp(-r ζ) A(exp ζ) W`. Matrices are indexed by a finite type `ι`; asymptotic
expansions of matrices are stated entrywise. Formal series are `ℂ⟦X⟧` and `ℂ⸨X⸩` with
Mathlib's derivatives. The implementation namespace is `TauCeti`; the prototypes live in this
roadmap's namespace.
-/

@[expose] public section

noncomputable section

open Complex Filter Topology Asymptotics Set Finset
open scoped Real Polynomial PowerSeries LaurentSeries

namespace TauCetiRoadmap.IrregularSingularitiesOfLinearSystems

/-! ## Local copy of a supplier definition -/

section Expansions

variable {α 𝕜 E : Type*} [NormedField 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]

/-- The asymptotic expansion `f ~ ∑ φₙ aₙ` along `l`: for every `N`, the remainder after `N`
terms is `O(φ_N)`. Owned by AsymptoticExpansions (§1.1); verbatim local copy. -/
def HasAsymptoticExpansion (l : Filter α) (phi : ℕ → α → 𝕜) (a : ℕ → E) (f : α → E) : Prop :=
  ∀ N, (fun x => f x - ∑ n ∈ range N, phi n x • a n) =O[l] phi N

end Expansions

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-! ## Layer 1: formal theory -/

/-- **1.1** The entrywise formal derivative of a matrix of power series. -/
def formalDeriv (T : Matrix ι ι ℂ⟦X⟧) : Matrix ι ι ℂ⟦X⟧ :=
  T.map fun f => PowerSeries.derivative f

/-- **1.1** `T` is a formal gauge transformation of Poincaré rank `r` from `B` to `A`:
`X^(r+1) T′ = A T − T B`, so that `Y = T Y₀` solves `z^(r+1) Y′ = A Y` when
`z^(r+1) Y₀′ = B Y₀`. -/
def IsFormalGauge (r : ℕ) (A B T : Matrix ι ι ℂ⟦X⟧) : Prop :=
  (PowerSeries.X ^ (r + 1) : ℂ⟦X⟧) • formalDeriv T = A * T - T * B

/-- **1.1** The leading block of `A` at the label `a` of a partition `p` of the indices: the
constant terms of the entries with both indices labelled `a`. -/
def leadingBlock {κ : Type*} [DecidableEq κ] (A : Matrix ι ι ℂ⟦X⟧) (p : ι → κ) (a : κ) :
    Matrix {i // p i = a} {i // p i = a} ℂ :=
  (A.map PowerSeries.constantCoeff).submatrix Subtype.val Subtype.val

/-- **1.1** Formal block splitting: if the constant term of `A` is block diagonal for the
partition `p` and its blocks have pairwise coprime characteristic polynomials, then for `r ≥ 1`
there is exactly one pair `(T, B)` with `T(0) = 1`, the coefficients of `T` of positive order
block-off-diagonal, `B` block diagonal, and `X^(r+1) T′ = A T − T B`. -/
theorem existsUnique_formalBlockSplitting {κ : Type*} [DecidableEq κ] {r : ℕ} (hr : 1 ≤ r)
    (A : Matrix ι ι ℂ⟦X⟧) (p : ι → κ)
    (hblock : ∀ i j, p i ≠ p j → PowerSeries.constantCoeff (A i j) = 0)
    (hspec : ∀ a b, a ≠ b → IsCoprime (leadingBlock A p a).charpoly (leadingBlock A p b).charpoly) :
    ∃! TB : Matrix ι ι ℂ⟦X⟧ × Matrix ι ι ℂ⟦X⟧,
      TB.1.map PowerSeries.constantCoeff = 1 ∧
      (∀ i j, p i = p j → ∀ n, 1 ≤ n → PowerSeries.coeff n (TB.1 i j) = 0) ∧
      (∀ i j, p i ≠ p j → TB.2 i j = 0) ∧ IsFormalGauge r A TB.2 TB.1 :=
  sorry

/-- **1.2** The diagonal normal form `diag(Λ₁, …, Λₙ)` of polynomials, as a matrix of power
series. -/
def normalFormMatrix (Λ : ι → ℂ[X]) : Matrix ι ι ℂ⟦X⟧ :=
  Matrix.diagonal fun i => (Λ i : ℂ⟦X⟧)

/-- **1.2** Formal normal form for a diagonal leading term with distinct entries: for `r ≥ 1`
there is exactly one pair `(T, Λ)` with `T(0) = 1`, `Λ` a family of polynomials of degree at
most `r`, and `X^(r+1) T′ = A T − T diag(Λ)`; then `Λᵢ(0) = A(0)ᵢᵢ`. -/
theorem existsUnique_formalNormalForm {r : ℕ} (hr : 1 ≤ r) (A : Matrix ι ι ℂ⟦X⟧)
    (hdiag : ∀ i j, i ≠ j → PowerSeries.constantCoeff (A i j) = 0)
    (hdist : ∀ i j, i ≠ j →
      PowerSeries.constantCoeff (A i i) ≠ PowerSeries.constantCoeff (A j j)) :
    ∃! TΛ : Matrix ι ι ℂ⟦X⟧ × (ι → ℂ[X]),
      TΛ.1.map PowerSeries.constantCoeff = 1 ∧ (∀ i, (TΛ.2 i).natDegree ≤ r) ∧
      IsFormalGauge r A (normalFormMatrix TΛ.2) TΛ.1 ∧
      ∀ i, (TΛ.2 i).coeff 0 = PowerSeries.constantCoeff (A i i) :=
  sorry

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

/-- **1.5** A power series is convergent: its coefficients grow at most geometrically. -/
def IsConvergent (f : ℂ⟦X⟧) : Prop :=
  ∃ C > (0 : ℝ), ∃ K > (0 : ℝ), ∀ n, ‖PowerSeries.coeff n f‖ ≤ C * K ^ n

/-- **1.5** The determinant of a formal gauge transformation with `T(0) = 1` between systems
with convergent coefficients is convergent. -/
theorem isConvergent_det_of_isFormalGauge {r : ℕ} {A B T : Matrix ι ι ℂ⟦X⟧}
    (hA : ∀ i j, IsConvergent (A i j)) (hB : ∀ i j, IsConvergent (B i j))
    (hT0 : T.map PowerSeries.constantCoeff = 1) (hT : IsFormalGauge r A B T) :
    IsConvergent T.det :=
  sorry

/-! ## Layer 2: sectorial solutions -/

/-- **2.1** The sector `{x | α < arg x < β, 0 < |x| < ρ}` of the Riemann surface of the
logarithm, in the coordinate `x = exp ζ`. Owned by BorelSummabilityAndResurgence (§2.1);
verbatim local copy. -/
def logSector (α β ρ : ℝ) : Set ℂ :=
  {ζ | ζ.re < Real.log ρ ∧ ζ.im ∈ Ioo α β}

/-- **2.1** The germ at the origin of the closed sector `a ≤ arg z ≤ b`, in the logarithmic
coordinate. -/
def logSubsectorFilter (a b : ℝ) : Filter ℂ :=
  comap re atBot ⊓ 𝓟 {ζ | ζ.im ∈ Icc a b}

/-- **2.1** `f` has the asymptotic expansion `∑ cₙ zⁿ` on the open sector `a < arg z < b`: on
every closed proper subsector `a < a' ≤ arg z ≤ b' < b`. -/
def HasSectorialExpansion (a b : ℝ) (c : ℕ → ℂ) (f : ℂ → ℂ) : Prop :=
  ∀ a' b', a < a' → b' < b →
    HasAsymptoticExpansion (logSubsectorFilter a' b') (fun n ζ => cexp (n * ζ)) c f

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

/-- **2.3** The Taylor series at `0` of a function. -/
def taylorSeries (f : ℂ → ℂ) : ℂ⟦X⟧ :=
  PowerSeries.mk fun n => iteratedDeriv n f 0 / n.factorial

/-- **2.3** The entrywise Taylor series of a matrix-valued function. -/
def taylorMatrix (A : ℂ → Matrix ι ι ℂ) : Matrix ι ι ℂ⟦X⟧ :=
  Matrix.of fun i j => taylorSeries fun z => A z i j

/-- **2.3** `F` is a sectorial solution on `logSector a b R`: it solves the gauge equation
`dF/dζ = exp(-r ζ) (A(exp ζ) F − F Λ(exp ζ))` there and has the entries of `T` as asymptotic
expansions. -/
def IsSectorialSolution (r : ℕ) (A : ℂ → Matrix ι ι ℂ) (Λ : ι → ℂ[X])
    (T : Matrix ι ι ℂ⟦X⟧) (a b R : ℝ) (F : ℂ → Matrix ι ι ℂ) : Prop :=
  (∀ ζ ∈ logSector a b R, ∀ i j, HasDerivAt (fun ξ => F ξ i j)
      ((cexp (-(r * ζ)) • (A (cexp ζ) * F ζ -
        F ζ * Matrix.diagonal fun k => (Λ k).eval (cexp ζ))) i j) ζ) ∧
    ∀ i j, HasSectorialExpansion a b (fun n => PowerSeries.coeff n (T i j)) fun ζ => F ζ i j

/-- **2.3** Local existence: about every direction `θ` there is a sectorial solution on a sector
of some positive opening. -/
theorem exists_local_sectorialSolution {r : ℕ} (hr : 1 ≤ r) {ρ : ℝ} (hρ : 0 < ρ)
    {A : ℂ → Matrix ι ι ℂ} (hA : ∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 ρ))
    (hdiag : ∀ i j, i ≠ j → A 0 i j = 0) (hdist : ∀ i j, i ≠ j → A 0 i i ≠ A 0 j j)
    {T : Matrix ι ι ℂ⟦X⟧} {Λ : ι → ℂ[X]} (hT0 : T.map PowerSeries.constantCoeff = 1)
    (hΛ : ∀ i, (Λ i).natDegree ≤ r) (hT : IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T)
    (θ : ℝ) :
    ∃ δ > (0 : ℝ), ∃ R > (0 : ℝ), ∃ F : ℂ → Matrix ι ι ℂ,
      IsSectorialSolution r A Λ T (θ - δ) (θ + δ) R F :=
  sorry

/-- **2.4** Gluing on a generic arc: sectorial solutions on a chain of arcs whose union is a
generic arc can be replaced by one sectorial solution on the union. -/
theorem exists_sectorialSolution_of_chain {r : ℕ} (hr : 1 ≤ r) {ρ : ℝ} (hρ : 0 < ρ)
    {A : ℂ → Matrix ι ι ℂ} (hA : ∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 ρ))
    (hdiag : ∀ i j, i ≠ j → A 0 i j = 0) (hdist : ∀ i j, i ≠ j → A 0 i i ≠ A 0 j j)
    {T : Matrix ι ι ℂ⟦X⟧} {Λ : ι → ℂ[X]} (hT0 : T.map PowerSeries.constantCoeff = 1)
    (hΛ : ∀ i, (Λ i).natDegree ≤ r) (hT : IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T)
    {m : ℕ} {a b : ℕ → ℝ} (hchain : ∀ ν < m, a ν < a (ν + 1) ∧ b ν < b (ν + 1) ∧ a (ν + 1) < b ν)
    (hgen : IsGenericArc r (fun i => A 0 i i) (a 0) (b m)) {R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ)
    {F : ℕ → ℂ → Matrix ι ι ℂ} (hF : ∀ ν ≤ m, IsSectorialSolution r A Λ T (a ν) (b ν) R (F ν)) :
    ∃ G : ℂ → Matrix ι ι ℂ, IsSectorialSolution r A Λ T (a 0) (b m) R G :=
  sorry

/-- **2.5** Main asymptotic existence theorem: on every generic arc there is a sectorial
solution, Gevrey asymptotic of order `1/r` on every proper subsector. -/
theorem exists_sectorialSolution {r : ℕ} (hr : 1 ≤ r) {ρ : ℝ} (hρ : 0 < ρ)
    {A : ℂ → Matrix ι ι ℂ} (hA : ∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 ρ))
    (hdiag : ∀ i j, i ≠ j → A 0 i j = 0) (hdist : ∀ i j, i ≠ j → A 0 i i ≠ A 0 j j)
    {T : Matrix ι ι ℂ⟦X⟧} {Λ : ι → ℂ[X]} (hT0 : T.map PowerSeries.constantCoeff = 1)
    (hΛ : ∀ i, (Λ i).natDegree ≤ r) (hT : IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T)
    {a b : ℝ} (hgen : IsGenericArc r (fun i => A 0 i i) a b) :
    ∃ R > (0 : ℝ), ∃ F : ℂ → Matrix ι ι ℂ, IsSectorialSolution r A Λ T a b R F ∧
      ∀ a' b' R', a < a' → b' < b → 0 < R' → R' < R → ∃ C > (0 : ℝ), ∃ K > (0 : ℝ),
        ∀ (N : ℕ) (ζ : ℂ), ζ.re ≤ Real.log R' → ζ.im ∈ Icc a' b' → ∀ i j,
          ‖F ζ i j - ∑ n ∈ range N, cexp (n * ζ) * PowerSeries.coeff n (T i j)‖ ≤
            C * K ^ N * (N.factorial : ℝ) ^ ((1 : ℝ) / r) * Real.exp (N * ζ.re) :=
  sorry

/-- **2.6** Uniqueness on wide sectors: two sectorial solutions on a sector of opening larger
than `π/r` coincide. -/
theorem sectorialSolution_unique {r : ℕ} (hr : 1 ≤ r) {ρ : ℝ} (hρ : 0 < ρ)
    {A : ℂ → Matrix ι ι ℂ} (hA : ∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 ρ))
    (hdiag : ∀ i j, i ≠ j → A 0 i j = 0) (hdist : ∀ i j, i ≠ j → A 0 i i ≠ A 0 j j)
    {T : Matrix ι ι ℂ⟦X⟧} {Λ : ι → ℂ[X]} (hT0 : T.map PowerSeries.constantCoeff = 1)
    (hΛ : ∀ i, (Λ i).natDegree ≤ r) (hT : IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T)
    {a b R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ) (hab : π / r < b - a) {F₁ F₂ : ℂ → Matrix ι ι ℂ}
    (h₁ : IsSectorialSolution r A Λ T a b R F₁) (h₂ : IsSectorialSolution r A Λ T a b R F₂) :
    ∀ ζ ∈ logSector a b R, F₁ ζ = F₂ ζ :=
  sorry

/-- **2.7** The expansion of a solution of the gauge equation on a sector is the formal gauge:
a solution on a sector of positive opening whose expansion starts with `1` has the coefficients
of the `T` of §1.2. -/
theorem sectorialExpansion_eq_formalNormalForm {r : ℕ} (hr : 1 ≤ r) {ρ : ℝ} (hρ : 0 < ρ)
    {A : ℂ → Matrix ι ι ℂ} (hA : ∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 ρ))
    (hdiag : ∀ i j, i ≠ j → A 0 i j = 0) (hdist : ∀ i j, i ≠ j → A 0 i i ≠ A 0 j j)
    {T : Matrix ι ι ℂ⟦X⟧} {Λ : ι → ℂ[X]} (hT0 : T.map PowerSeries.constantCoeff = 1)
    (hΛ : ∀ i, (Λ i).natDegree ≤ r) (hT : IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T)
    {a b R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ) (hab : a < b) {F : ℂ → Matrix ι ι ℂ}
    {c : ℕ → Matrix ι ι ℂ} (hc0 : c 0 = 1)
    (hF : ∀ ζ ∈ logSector a b R, ∀ i j, HasDerivAt (fun ξ => F ξ i j)
      ((cexp (-(r * ζ)) • (A (cexp ζ) * F ζ -
        F ζ * Matrix.diagonal fun k => (Λ k).eval (cexp ζ))) i j) ζ)
    (hexp : ∀ i j, HasSectorialExpansion a b (fun n => c n i j) fun ζ => F ζ i j) :
    ∀ n i j, c n i j = PowerSeries.coeff n (T i j) :=
  sorry

/-- **2.8** Gevrey order of the formal gauge: the normal-form gauge of a system holomorphic at
`0` is Gevrey of order `1/r`. -/
theorem norm_coeff_formalNormalForm_le {r : ℕ} (hr : 1 ≤ r) {ρ : ℝ} (hρ : 0 < ρ)
    {A : ℂ → Matrix ι ι ℂ} (hA : ∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 ρ))
    (hdiag : ∀ i j, i ≠ j → A 0 i j = 0) (hdist : ∀ i j, i ≠ j → A 0 i i ≠ A 0 j j)
    {T : Matrix ι ι ℂ⟦X⟧} {Λ : ι → ℂ[X]} (hT0 : T.map PowerSeries.constantCoeff = 1)
    (hΛ : ∀ i, (Λ i).natDegree ≤ r) (hT : IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T) :
    ∃ C > (0 : ℝ), ∃ K > (0 : ℝ), ∀ n i j,
      ‖PowerSeries.coeff n (T i j)‖ ≤ C * K ^ n * (n.factorial : ℝ) ^ ((1 : ℝ) / r) :=
  sorry

/-! ## Layer 3: the Stokes phenomenon -/

/-- **3.1** The exponential part `exp(L ζ + Q(exp(-ζ)))` of the formal fundamental solution, in
the logarithmic coordinate: `L = Λ_r` and `Q = −∑_{k<r} Λ_k exp(-(r − k) ζ) / (r − k)`. -/
def formalExponential (r : ℕ) (Λ : ι → ℂ[X]) (ζ : ℂ) : Matrix ι ι ℂ :=
  Matrix.diagonal fun j => cexp ((Λ j).coeff r * ζ -
    ∑ k ∈ range r, (Λ j).coeff k * cexp (-(((r - k : ℕ) : ℂ) * ζ)) / ((r - k : ℕ) : ℂ))

/-- **3.1** `S` is the Stokes matrix from `F₁` to `F₂`: `F₂ E = F₁ E S` on the common part of
the two sectors. -/
def IsStokesMatrix (r : ℕ) (Λ : ι → ℂ[X]) (a₁ b₁ a₂ b₂ R : ℝ) (F₁ F₂ : ℂ → Matrix ι ι ℂ)
    (S : Matrix ι ι ℂ) : Prop :=
  ∀ ζ ∈ logSector a₁ b₁ R ∩ logSector a₂ b₂ R,
    F₂ ζ * formalExponential r Λ ζ = F₁ ζ * formalExponential r Λ ζ * S

/-- **3.1** Stokes matrices: two sectorial solutions on overlapping sectors differ by exactly
one constant matrix `S`; it has unit diagonal, determinant `1`, and its entry `(i, j)` with
`i ≠ j` vanishes unless `exp(q_i − q_j)` is flat on the overlap, that is, unless
`re ((ev i − ev j) exp(-i r φ)) > 0` at every direction `φ` of the overlap. -/
theorem existsUnique_stokesMatrix {r : ℕ} (hr : 1 ≤ r) {ρ : ℝ} (hρ : 0 < ρ)
    {A : ℂ → Matrix ι ι ℂ} (hA : ∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 ρ))
    (hdiag : ∀ i j, i ≠ j → A 0 i j = 0) (hdist : ∀ i j, i ≠ j → A 0 i i ≠ A 0 j j)
    {T : Matrix ι ι ℂ⟦X⟧} {Λ : ι → ℂ[X]} (hT0 : T.map PowerSeries.constantCoeff = 1)
    (hΛ : ∀ i, (Λ i).natDegree ≤ r) (hT : IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T)
    {a₁ b₁ a₂ b₂ R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ) (hover : max a₁ a₂ < min b₁ b₂)
    {F₁ F₂ : ℂ → Matrix ι ι ℂ} (h₁ : IsSectorialSolution r A Λ T a₁ b₁ R F₁)
    (h₂ : IsSectorialSolution r A Λ T a₂ b₂ R F₂) :
    ∃! S : Matrix ι ι ℂ, IsStokesMatrix r Λ a₁ b₁ a₂ b₂ R F₁ F₂ S ∧ (∀ i, S i i = 1) ∧
      S.det = 1 ∧ ∀ i j, i ≠ j → S i j ≠ 0 → ∀ φ ∈ Ioo (max a₁ a₂) (min b₁ b₂),
        0 < ((A 0 i i - A 0 j j) * cexp (-(r * φ * I))).re :=
  sorry

/-- **3.3** A chain of open arcs `(a ν, b ν)`, `ν ≤ m`, turning once around the origin:
consecutive arcs overlap, both ends increase, and the last arc is the first one turned by
`2π`. -/
def IsArcChain (m : ℕ) (a b : ℕ → ℝ) : Prop :=
  (∀ ν < m, a ν < a (ν + 1) ∧ b ν < b (ν + 1) ∧ a (ν + 1) < b ν) ∧
    a m = a 0 + 2 * π ∧ b m = b 0 + 2 * π

/-- **3.3** Monodromy factorization: a fundamental solution `W` of the system on the punctured
disc, in the logarithmic coordinate, that equals `F₀ E` on the first sector of a chain satisfies
`W(ζ + 2πi) = W(ζ) exp(2πi L) (S₀ S₁ ⋯ S_{m−1})⁻¹`, where `S_ν` are the Stokes matrices
between consecutive solutions of the gauge equation and the last solution is the first one
turned once. -/
theorem monodromy_eq_mul_inv_prod_stokes {r : ℕ} {A : ℂ → Matrix ι ι ℂ}
    {Λ : ι → ℂ[X]} {R : ℝ} (hR : 0 < R)
    {m : ℕ} {a b : ℕ → ℝ} (hchain : IsArcChain m a b) {F : ℕ → ℂ → Matrix ι ι ℂ}
    (hF : ∀ ν ≤ m, ∀ ζ ∈ logSector (a ν) (b ν) R, ∀ i j, HasDerivAt (fun ξ => F ν ξ i j)
      ((cexp (-(r * ζ)) • (A (cexp ζ) * F ν ζ -
        F ν ζ * Matrix.diagonal fun k => (Λ k).eval (cexp ζ))) i j) ζ)
    (hlast : ∀ ζ ∈ logSector (a m) (b m) R, F m ζ = F 0 (ζ - 2 * π * I))
    {S : ℕ → Matrix ι ι ℂ} (hS : ∀ ν < m, IsUnit (S ν) ∧
      IsStokesMatrix r Λ (a ν) (b ν) (a (ν + 1)) (b (ν + 1)) R (F ν) (F (ν + 1)) (S ν))
    {W : ℂ → Matrix ι ι ℂ} (hW : ∀ ζ : ℂ, ζ.re < Real.log R → ∀ i j,
      HasDerivAt (fun ξ => W ξ i j) ((cexp (-(r * ζ)) • (A (cexp ζ) * W ζ)) i j) ζ)
    (hW0 : ∀ ζ ∈ logSector (a 0) (b 0) R, W ζ = F 0 ζ * formalExponential r Λ ζ) :
    ∀ ζ : ℂ, ζ.re < Real.log R →
      W (ζ + 2 * π * I) = W ζ * Matrix.diagonal (fun j => cexp (2 * π * I * (Λ j).coeff r)) *
        ((List.range m).map S).prod⁻¹ :=
  sorry

/-- **3.4** The Stokes phenomenon is trivial exactly for convergent formal solutions: sectorial
solutions on sectors of opening larger than `π/r` agree on every overlap if and only if every
entry of the formal gauge `T` converges. -/
theorem sectorialSolutions_agree_iff_isConvergent {r : ℕ} (hr : 1 ≤ r) {ρ : ℝ} (hρ : 0 < ρ)
    {A : ℂ → Matrix ι ι ℂ} (hA : ∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 ρ))
    (hdiag : ∀ i j, i ≠ j → A 0 i j = 0) (hdist : ∀ i j, i ≠ j → A 0 i i ≠ A 0 j j)
    {T : Matrix ι ι ℂ⟦X⟧} {Λ : ι → ℂ[X]} (hT0 : T.map PowerSeries.constantCoeff = 1)
    (hΛ : ∀ i, (Λ i).natDegree ≤ r) (hT : IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T) :
    (∀ (a₁ b₁ a₂ b₂ R : ℝ) (F₁ F₂ : ℂ → Matrix ι ι ℂ), 0 < R → R ≤ ρ →
      π / r < b₁ - a₁ → π / r < b₂ - a₂ →
      IsSectorialSolution r A Λ T a₁ b₁ R F₁ → IsSectorialSolution r A Λ T a₂ b₂ R F₂ →
        ∀ ζ ∈ logSector a₁ b₁ R ∩ logSector a₂ b₂ R, F₁ ζ = F₂ ζ) ↔
      ∀ i j, IsConvergent (T i j) :=
  sorry

/-! ## Layer 4: Malgrange–Sibuya classification -/

/-- **4.1** Analytic classification by Stokes matrices: let two systems `A`, `A'` of rank `r`
with the same normal form `Λ` carry sectorial solutions `F`, `F'` on the same chain of arcs,
each closing up after one turn. Their Stokes matrices agree if and only if a holomorphic gauge
transformation `G` with `G(0) = 1` carries `A` to `A'` and `F` to `F'`. -/
theorem stokesMatrices_eq_iff_exists_gauge {r : ℕ} (hr : 1 ≤ r) {ρ : ℝ} (hρ : 0 < ρ)
    {A A' : ℂ → Matrix ι ι ℂ}
    (hA : ∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 ρ))
    (hA' : ∀ i j, DifferentiableOn ℂ (fun z => A' z i j) (Metric.ball 0 ρ))
    (hdiag : ∀ i j, i ≠ j → A 0 i j = 0) (hdist : ∀ i j, i ≠ j → A 0 i i ≠ A 0 j j)
    {T T' : Matrix ι ι ℂ⟦X⟧} {Λ : ι → ℂ[X]} (hT0 : T.map PowerSeries.constantCoeff = 1)
    (hT0' : T'.map PowerSeries.constantCoeff = 1) (hΛ : ∀ i, (Λ i).natDegree ≤ r)
    (hT : IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T)
    (hT' : IsFormalGauge r (taylorMatrix A') (normalFormMatrix Λ) T')
    {m : ℕ} {a b : ℕ → ℝ} (hchain : IsArcChain m a b) {R : ℝ} (hR : 0 < R) (hRρ : R ≤ ρ)
    {F F' : ℕ → ℂ → Matrix ι ι ℂ}
    (hF : ∀ ν ≤ m, IsSectorialSolution r A Λ T (a ν) (b ν) R (F ν))
    (hF' : ∀ ν ≤ m, IsSectorialSolution r A' Λ T' (a ν) (b ν) R (F' ν))
    (hlast : ∀ ζ ∈ logSector (a m) (b m) R, F m ζ = F 0 (ζ - 2 * π * I))
    (hlast' : ∀ ζ ∈ logSector (a m) (b m) R, F' m ζ = F' 0 (ζ - 2 * π * I))
    {S S' : ℕ → Matrix ι ι ℂ}
    (hS : ∀ ν < m,
      IsStokesMatrix r Λ (a ν) (b ν) (a (ν + 1)) (b (ν + 1)) R (F ν) (F (ν + 1)) (S ν))
    (hS' : ∀ ν < m,
      IsStokesMatrix r Λ (a ν) (b ν) (a (ν + 1)) (b (ν + 1)) R (F' ν) (F' (ν + 1)) (S' ν)) :
    (∀ ν < m, S ν = S' ν) ↔
      ∃ G : ℂ → Matrix ι ι ℂ, (∀ i j, DifferentiableOn ℂ (fun z => G z i j) (Metric.ball 0 R)) ∧
        G 0 = 1 ∧
        (∀ z ∈ Metric.ball (0 : ℂ) R, ∀ i j,
          z ^ (r + 1) * deriv (fun w => G w i j) z = (A' z * G z - G z * A z) i j) ∧
        ∀ ν ≤ m, ∀ ζ ∈ logSector (a ν) (b ν) R, F' ν ζ = G (cexp ζ) * F ν ζ :=
  sorry

/-- **4.2** Realization (Birkhoff, Malgrange–Sibuya): every family of matrices with unit diagonal
and the zero pattern of §3.1 on the overlaps of a chain of arcs of opening less than `2π` is the
family of Stokes matrices of a system with a given normal form `Λ` with distinct leading
eigenvalues. -/
theorem exists_system_of_stokesData {r : ℕ} (hr : 1 ≤ r) {Λ : ι → ℂ[X]}
    (hΛ : ∀ i, (Λ i).natDegree ≤ r) (hdist : ∀ i j, i ≠ j → (Λ i).coeff 0 ≠ (Λ j).coeff 0)
    {m : ℕ} {a b : ℕ → ℝ} (hchain : IsArcChain m a b) (hshort : ∀ ν ≤ m, b ν - a ν < 2 * π)
    {S : ℕ → Matrix ι ι ℂ} (hSdiag : ∀ ν < m, ∀ i, S ν i i = 1)
    (hSzero : ∀ ν < m, ∀ i j, i ≠ j → S ν i j ≠ 0 → ∀ φ ∈ Ioo (a (ν + 1)) (b ν),
      0 < (((Λ i).coeff 0 - (Λ j).coeff 0) * cexp (-(r * φ * I))).re) :
    ∃ R > (0 : ℝ), ∃ A : ℂ → Matrix ι ι ℂ, ∃ T : Matrix ι ι ℂ⟦X⟧, ∃ F : ℕ → ℂ → Matrix ι ι ℂ,
      (∀ i j, DifferentiableOn ℂ (fun z => A z i j) (Metric.ball 0 R)) ∧
      A 0 = Matrix.diagonal (fun i => (Λ i).coeff 0) ∧
      T.map PowerSeries.constantCoeff = 1 ∧
      IsFormalGauge r (taylorMatrix A) (normalFormMatrix Λ) T ∧
      (∀ ν ≤ m, IsSectorialSolution r A Λ T (a ν) (b ν) R (F ν)) ∧
      (∀ ζ ∈ logSector (a m) (b m) R, F m ζ = F 0 (ζ - 2 * π * I)) ∧
      ∀ ν < m, IsStokesMatrix r Λ (a ν) (b ν) (a (ν + 1)) (b (ν + 1)) R (F ν) (F (ν + 1)) (S ν) :=
  sorry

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

end TauCetiRoadmap.IrregularSingularitiesOfLinearSystems
