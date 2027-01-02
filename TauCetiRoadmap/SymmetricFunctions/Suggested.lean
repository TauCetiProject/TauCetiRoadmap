import Mathlib
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basic
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Skew
import TauCeti.RingTheory.MvPolynomial.Quasisymmetric.Basic
import TauCeti.Combinatorics.Young.StandardTableau.Basic
import TauCeti.Combinatorics.Young.StandardTableau.Skew.Basic
import TauCeti.Combinatorics.Young.Rect.Basic
import TauCeti.Combinatorics.Young.HookLength.Basic
import TauCeti.Combinatorics.Enumerative.Partition.Dominance
import TauCeti.RingTheory.MvPolynomial.Symmetric.Stable.Omega
import TauCeti.RingTheory.MvPolynomial.Symmetric.Stable.Cauchy.Basic
import TauCeti.RingTheory.MvPolynomial.Symmetric.Stable.MvPowerSeries
import TauCeti.RingTheory.MvPolynomial.Symmetric.Stable.MultiplicativeBasis
import TauCeti.RingTheory.MvPolynomial.Symmetric.Stable.Map
import TauCeti.RepresentationTheory.Symmetric.Stable.FrobeniusCharacteristic
import TauCeti.GroupTheory.Perm.WreathProduct.Basic
import TauCeti.GroupTheory.Perm.FiberSubgroup
import TauCeti.RepresentationTheory.Tensor.Induction.Trace
import TauCeti.RepresentationTheory.Induction.ClassFunction

/-!
# Symmetric functions: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the Cauchy identity in
its `h ⊗ m` form and the dual Cauchy identity in two finite alphabets (§1.5); the Cauchy kernels
in two infinite alphabets (§1.6); the involution `ω_d` and the multiplicative bases of the
symmetric polynomials in `d` variables (§1.7); the Gale–Ryser theorem (§1.3); the descents of
standard skew tableaux (§2.6); the hook-content formula in `ℤ[q]` (§3.2); the bijection of boxed
plane partitions with rectangular tableaux and MacMahon's box formula in `ℤ[q]` (§3.5); the values
of the monomial functions at `1ⁿ` (§3.6); the fundamental quasisymmetric polynomials and Gessel's
expansion of a skew Schur polynomial (§§5.1, 5.3); the major-index formula for standard tableaux
(§5.3); the block embedding of `Sₖ ≀ Sₘ`, the representation
`σ ≀ τ` with its character, the Frobenius characteristic of a wreath-induced character and the
Schur positivity of plethysm (Layer 6).

The ring `Λ_R` of SchurWeyl §7.5 is Tau Ceti's `TauCeti.SymmetricFunction R`, with its
specializations, `ω`, Hall form, Cauchy elements, power series and stable Frobenius
characteristic; the statements of §§1.6–1.7 and Layer 6 use it. Layer 6 is stated for
every operation with the three properties that characterize plethysm in §4.3 (`IsPlethysm`);
Tau Ceti's plethysm of a symmetric function with an element of a pre-λ ring is
`TauCeti.SymmetricFunction.plethysm`. The labelled posets and linear extensions of §5.2, with the
fundamental theorem of P-partitions, are specified in `README.md` and have no form here. Not
stated here either: the other statements of Layers 1–5, which
`README.md` specifies against the Tau Ceti declarations it names; those about the stable ring
`QSym`, the noncommutative symmetric functions and the λ-ring structure on `Λ_R` need carriers
that are themselves targets of the roadmap.
-/

noncomputable section

open MvPolynomial Finset
open scoped Polynomial TensorProduct

namespace TauCetiRoadmap.SymmetricFunctions

/-! ## Layer 1: Cauchy kernels and transition matrices -/

/-- The family of products `xᵢ yⱼ` of the letters of two alphabets. -/
def productAlphabet (d e : ℕ) (R : Type*) [CommSemiring R] :
    Fin d × Fin e → MvPolynomial (Fin d ⊕ Fin e) R :=
  fun p => X (Sum.inl p.1) * X (Sum.inr p.2)

/-- **The Cauchy identity, `h ⊗ m` form** (§1.5): the degree-`n` complete homogeneous polynomial
of the products `xᵢ yⱼ` is `∑_{μ ⊢ n} h_μ(x) m_μ(y)`. -/
theorem sum_hsymmPart_mul_msymm (d e n : ℕ) (R : Type*) [CommRing R] :
    ∑ μ : n.Partition,
        rename Sum.inl (hsymmPart (Fin d) R μ) * rename Sum.inr (msymm (Fin e) R μ) =
      aeval (productAlphabet d e R) (hsymm (Fin d × Fin e) R n) := by
  sorry

/-- **The dual Cauchy identity** (§1.5): the degree-`n` elementary polynomial of the products
`xᵢ yⱼ` is `∑_{μ ⊢ n} s_μ(x) s_{μᵗ}(y)`. -/
theorem sum_schur_mul_schur_transpose (d e n : ℕ) (R : Type*) [CommRing R] :
    ∑ μ : n.Partition,
        rename Sum.inl (TauCeti.diagramSchurPoly d R (YoungDiagram.ofPartition μ)) *
          rename Sum.inr
            (TauCeti.diagramSchurPoly e R (YoungDiagram.ofPartition μ).transpose) =
      aeval (productAlphabet d e R) (esymm (Fin d × Fin e) R n) := by
  sorry

/-- **The Gale–Ryser theorem** (§1.3): a matrix of zeros and ones with row sums the parts of `μ`
and column sums the parts of `ν` exists exactly when the conjugate of `μ` dominates `ν`. -/
theorem exists_zeroOne_matrix_iff_dominates {n : ℕ} (μ ν : n.Partition) :
    (∃ (r c : ℕ) (A : Fin r → Fin c → Bool),
        (univ.val.map fun i => (univ.filter fun j => A i j = true).card) = μ.parts ∧
        (univ.val.map fun j => (univ.filter fun i => A i j = true).card) = ν.parts) ↔
      Nat.Partition.Dominates μ.conjugate ν := by
  sorry

/-! ### §§1.6–1.7: two infinite alphabets and finitely many variables -/

section TwoAlphabets

variable (R : Type*) [CommRing R]

/-- The algebra map `Λ ⊗ Λ → R⟦x, y⟧`, `f ⊗ g ↦ f(x) g(y)`, with `x = Sum.inl` and
`y = Sum.inr` (§1.6). -/
def twoAlphabetMap :
    TauCeti.SymmetricFunction R ⊗[R] TauCeti.SymmetricFunction R →ₐ[R]
      MvPowerSeries (ℕ ⊕ ℕ) R :=
  haveI : Filter.TendstoCofinite (Sum.inl : ℕ → ℕ ⊕ ℕ) := ⟨Sum.inl_injective.tendsto_cofinite⟩
  haveI : Filter.TendstoCofinite (Sum.inr : ℕ → ℕ ⊕ ℕ) := ⟨Sum.inr_injective.tendsto_cofinite⟩
  Algebra.TensorProduct.lift
    ((MvPowerSeries.rename Sum.inl).comp (TauCeti.SymmetricFunction.toMvPowerSeries R))
    ((MvPowerSeries.rename Sum.inr).comp (TauCeti.SymmetricFunction.toMvPowerSeries R))
    fun _ _ => Commute.all _ _

/-- The two-alphabet map is injective, over every commutative ring (§1.6). -/
theorem twoAlphabetMap_injective : Function.Injective (twoAlphabetMap R) := by
  sorry

/-- The Cauchy element `C_n` as an element of `Λ ⊗ Λ`. -/
def cauchyElement (n : ℕ) : TauCeti.SymmetricFunction R ⊗[R] TauCeti.SymmetricFunction R :=
  TensorProduct.map (DirectSum.lof R ℕ _ n) (DirectSum.lof R ℕ _ n) (TauCeti.stableCauchy R n)

/-- The dual Cauchy element `C′_n` as an element of `Λ ⊗ Λ`. -/
def dualCauchyElement (n : ℕ) :
    TauCeti.SymmetricFunction R ⊗[R] TauCeti.SymmetricFunction R :=
  TensorProduct.map (DirectSum.lof R ℕ _ n) (DirectSum.lof R ℕ _ n)
    (TauCeti.stableDualCauchy R n)

/-- **The Cauchy kernel** `∑ₙ Cₙ(x, y)` in `R⟦x, y⟧` (§1.6): its coefficient at an exponent
vector of total degree `2n` is that of the image of `Cₙ`; each coefficient involves one `n`. -/
def cauchyKernel : MvPowerSeries (ℕ ⊕ ℕ) R := fun v =>
  MvPowerSeries.coeff v (twoAlphabetMap R (cauchyElement R (v.degree / 2)))

/-- **The dual Cauchy kernel** `∑ₙ C′ₙ(x, y)` in `R⟦x, y⟧` (§1.6). -/
def dualCauchyKernel : MvPowerSeries (ℕ ⊕ ℕ) R := fun v =>
  MvPowerSeries.coeff v (twoAlphabetMap R (dualCauchyElement R (v.degree / 2)))

/-- The embedding of the finite alphabets `Fin d ⊕ Fin e` into `ℕ ⊕ ℕ`. -/
def finSumEmbedding (d e : ℕ) : Fin d ⊕ Fin e ↪ ℕ ⊕ ℕ :=
  Function.Embedding.sumMap Fin.valEmbedding Fin.valEmbedding

/-- **The Cauchy kernel is `∏_(i,j) (1 − x_i y_j)⁻¹`** (§1.6): in every pair of finite alphabets,
setting the other variables to zero gives the inverse of `∏_(i<d, j<e) (1 − x_i y_j)`. -/
theorem killCompl_cauchyKernel_mul_prod (d e : ℕ) :
    MvPowerSeries.killCompl (finSumEmbedding d e) (cauchyKernel R) *
        ((∏ i : Fin d, ∏ j : Fin e,
          (1 - X (Sum.inl i) * X (Sum.inr j) : MvPolynomial (Fin d ⊕ Fin e) R) :
          MvPolynomial (Fin d ⊕ Fin e) R) : MvPowerSeries (Fin d ⊕ Fin e) R) = 1 := by
  sorry

/-- **The dual Cauchy kernel is `∏_(i,j) (1 + x_i y_j)`** (§1.6). -/
theorem killCompl_dualCauchyKernel (d e : ℕ) :
    MvPowerSeries.killCompl (finSumEmbedding d e) (dualCauchyKernel R) =
      ((∏ i : Fin d, ∏ j : Fin e,
        (1 + X (Sum.inl i) * X (Sum.inr j) : MvPolynomial (Fin d ⊕ Fin e) R) :
        MvPolynomial (Fin d ⊕ Fin e) R) : MvPowerSeries (Fin d ⊕ Fin e) R) := by
  sorry

/-- **The coefficients of the Cauchy kernel count matrices** (§1.6): the coefficient of
`x^a y^b` is the number of finitely supported matrices of natural numbers with row sums `a` and
column sums `b`. -/
theorem coeff_cauchyKernel (v : ℕ ⊕ ℕ →₀ ℕ) :
    MvPowerSeries.coeff v (cauchyKernel R) =
      (Nat.card {A : ℕ × ℕ →₀ ℕ //
        A.mapDomain Prod.fst = (Finsupp.sumFinsuppEquivProdFinsupp v).1 ∧
          A.mapDomain Prod.snd = (Finsupp.sumFinsuppEquivProdFinsupp v).2} : R) := by
  sorry

end TwoAlphabets

section FiniteOmega

variable (d : ℕ) (R : Type*) [CommRing R]

/-- The complete homogeneous polynomial of degree `k` in `d` variables, as a symmetric
polynomial. -/
def hsymmSym (k : ℕ) : symmetricSubalgebra (Fin d) R :=
  ⟨hsymm (Fin d) R k, hsymm_isSymmetric (Fin d) R k⟩

/-- The elementary symmetric polynomial of degree `k` in `d` variables, as a symmetric
polynomial. -/
def esymmSym (k : ℕ) : symmetricSubalgebra (Fin d) R :=
  ⟨esymm (Fin d) R k, esymm_isSymmetric (Fin d) R k⟩

/-- **The finite-variable involution `ω_d`** (§1.7): the algebra endomorphism of the symmetric
polynomials in `d` variables with `e_k ↦ h_k` for `1 ≤ k ≤ d`, through the fundamental theorem. -/
def finiteOmega : symmetricSubalgebra (Fin d) R →ₐ[R] symmetricSubalgebra (Fin d) R :=
  (aeval fun i : Fin d => hsymmSym d R (i + 1)).comp
    (esymmAlgEquiv (Fin d) R (Fintype.card_fin d)).symm.toAlgHom

/-- `ω_d` is an involution (§1.7). -/
theorem finiteOmega_finiteOmega (f : symmetricSubalgebra (Fin d) R) :
    finiteOmega d R (finiteOmega d R f) = f := by
  sorry

/-- `ω_d (h_k) = e_k` for `k ≤ d` (§1.7). For `k > d` this fails: `e_k = 0` in `d` variables
while `ω_1 (h_2) = x²`. -/
theorem finiteOmega_hsymmSym {k : ℕ} (hk : k ≤ d) :
    finiteOmega d R (hsymmSym d R k) = esymmSym d R k := by
  sorry

/-- `ω_d (p_k) = (−1)^(k−1) p_k` for `1 ≤ k ≤ d` (§1.7). -/
theorem finiteOmega_psum {k : ℕ} (hk₀ : k ≠ 0) (hk : k ≤ d) :
    finiteOmega d R ⟨psum (Fin d) R k, psum_isSymmetric (Fin d) R k⟩ =
      (-1) ^ (k - 1) • ⟨psum (Fin d) R k, psum_isSymmetric (Fin d) R k⟩ := by
  sorry

/-- **`ω` commutes with specialization in degrees at most `d`** (§1.7). -/
theorem finiteOmega_specialization {n : ℕ} (hn : n ≤ d)
    (f : TauCeti.stableSymmetricSubmodule R n) :
    finiteOmega d R ⟨TauCeti.SymmetricFunction.specialization R d (DirectSum.of _ n f),
        TauCeti.SymmetricFunction.isSymmetric_specialization d _⟩ =
      ⟨TauCeti.SymmetricFunction.specialization R d
          (TauCeti.SymmetricFunction.omega R (DirectSum.of _ n f)),
        TauCeti.SymmetricFunction.isSymmetric_specialization d _⟩ := by
  sorry

/-- **Check: the degree bound is needed** (§1.7). In one variable `ω(h_2) = e_2` specializes to
`0`, while `ω_1` fixes `h_2 = x²`. -/
theorem finiteOmega_one_hsymmSym_two [Nontrivial R] :
    finiteOmega 1 R (hsymmSym 1 R 2) ≠
      ⟨TauCeti.SymmetricFunction.specialization R 1
          (TauCeti.SymmetricFunction.omega R
            (DirectSum.of _ 2 (TauCeti.stableHsymm R 2))),
        TauCeti.SymmetricFunction.isSymmetric_specialization 1 _⟩ := by
  sorry

/-- **The elementary basis of the symmetric polynomials in `d` variables** (§1.7): the `e_μ`
over the partitions `μ` all of whose parts are at most `d`. -/
theorem exists_basis_esymmPart :
    ∃ b : Module.Basis {μ : Σ n : ℕ, n.Partition // ∀ i ∈ μ.2.parts, i ≤ d} R
        (symmetricSubalgebra (Fin d) R),
      ∀ μ, (b μ : MvPolynomial (Fin d) R) = esymmPart (Fin d) R μ.1.2 := by
  sorry

/-- **The complete homogeneous basis of the symmetric polynomials in `d` variables** (§1.7). -/
theorem exists_basis_hsymmPart :
    ∃ b : Module.Basis {μ : Σ n : ℕ, n.Partition // ∀ i ∈ μ.2.parts, i ≤ d} R
        (symmetricSubalgebra (Fin d) R),
      ∀ μ, (b μ : MvPolynomial (Fin d) R) = hsymmPart (Fin d) R μ.1.2 := by
  sorry

end FiniteOmega

/-! ## Layer 2: descents of standard skew tableaux (§2.6) -/

section Descents

variable {μ lam : YoungDiagram}

/-- The zero-indexed **descents** of a standard skew tableau of shape `lam / μ`: the `i` such that
the entry `i + 1` lies in a row strictly below the entry `i` (§2.6). -/
def skewDescents (T : TauCeti.SkewStandardYoungTableau μ lam) : Finset ℕ :=
  open Classical in
  (range (lam.card - μ.card)).filter fun i =>
    ∃ c c' : ↥(lam.cells \ μ.cells), (T c : ℕ) = i ∧ (T c' : ℕ) = i + 1 ∧ c.1.1 < c'.1.1

/-- **The dichotomy** (§2.6): `i` is a descent exactly when the entry `i + 1` lies in a column
weakly to the left of the entry `i`. -/
theorem mem_skewDescents_iff_col_le (T : TauCeti.SkewStandardYoungTableau μ lam)
    (c c' : ↥(lam.cells \ μ.cells)) (h : (T c' : ℕ) = T c + 1) :
    (T c : ℕ) ∈ skewDescents T ↔ c'.1.2 ≤ c.1.2 := by
  sorry

/-- **Transposition complements the descents** (§2.6). -/
theorem skewDescents_transpose (T : TauCeti.SkewStandardYoungTableau μ lam) :
    skewDescents T.transpose = range (lam.card - μ.card - 1) \ skewDescents T := by
  sorry

/-- The zero-indexed **descents** of a standard tableau of a straight shape: the `i` such that the
entry `i + 1` lies in a row strictly below the entry `i` (§2.6). -/
def descents (T : TauCeti.StandardYoungTableau μ) : Finset ℕ :=
  open Classical in
  (range μ.card).filter fun i =>
    ∃ c c' : μ.cells, (T c : ℕ) = i ∧ (T c' : ℕ) = i + 1 ∧ c.1.1 < c'.1.1

/-- The two notions of descent agree on a straight shape (§2.6). -/
theorem descents_botEquiv (T : TauCeti.SkewStandardYoungTableau ⊥ μ) :
    descents (TauCeti.SkewStandardYoungTableau.botEquiv μ T) = skewDescents T := by
  sorry

/-- The **major index** of a standard tableau: the zero-indexed descent `i` contributes
`i + 1` (§2.6). -/
def majorIndex (T : TauCeti.StandardYoungTableau μ) : ℕ :=
  ∑ i ∈ descents T, (i + 1)

end Descents

/-! ## Layer 3: specializations -/

/-- The `q`-integer `[m]_q = 1 + q + ⋯ + q^{m-1}` in `ℤ[q]`; `[0]_q = 0`. -/
def qInt (m : ℕ) : ℤ[X] :=
  ∑ i ∈ range m, (Polynomial.X : ℤ[X]) ^ i

/-- The principal specialization `xᵢ ↦ qⁱ` in `n` variables, with values in `ℤ[q]`. -/
def principalSpecialization (n : ℕ) : MvPolynomial (Fin n) ℤ →ₐ[ℤ] ℤ[X] :=
  aeval fun i : Fin n => (Polynomial.X : ℤ[X]) ^ (i : ℕ)

/-- **The hook-content formula** (§3.2), with denominators cleared:
`s_μ(1, q, …, q^{n-1}) ∏_u [h(u)]_q = q^{n(μ)} ∏_{(i,j)} [n + j - i]_q`, with natural-number
subtraction. No bound on the number of rows is assumed: a diagram with more than `n` rows has
the cell `(n, 0)`, whose factor is `[0]_q = 0`, and its Schur polynomial vanishes in `n`
variables. -/
theorem principalSpecialization_diagramSchurPoly_mul_prod_hookLength (n : ℕ) (μ : YoungDiagram) :
    principalSpecialization n (TauCeti.diagramSchurPoly n ℤ μ) *
        ∏ c ∈ μ.cells, qInt (μ.hookLength c) =
      Polynomial.X ^ (∑ c ∈ μ.cells, c.1) * ∏ c ∈ μ.cells, qInt (n + c.2 - c.1) := by
  sorry

/-- **Boxed plane partitions are rectangular tableaux** (§3.5): the antitone maps
`Fin a × Fin b → Fin (c + 1)` correspond to the semistandard tableaux of the `a × b` rectangle with
entries below `a + c`, by `T (i, j) = π (a - 1 - i, b - 1 - j) + i`. The sum of the entries of the
tableau, numbered from zero, exceeds the size of `π` by `b * (a choose 2)`. -/
theorem exists_equiv_boundedSSYT_rect (a b c : ℕ) :
    ∃ e : {π : Fin a × Fin b → Fin (c + 1) // Antitone π} ≃
        TauCeti.BoundedSSYT (a + c) (YoungDiagram.rect a b),
      ∀ π, (∀ (i : Fin a) (j : Fin b), (e π).1 i j = (π.1 (i.rev, j.rev) : ℕ) + i) ∧
        ∑ u ∈ (YoungDiagram.rect a b).cells, (e π).1 u.1 u.2 =
          (∑ p, (π.1 p : ℕ)) + b * a.choose 2 := by
  sorry

/-- **MacMahon's box formula** (§3.5): the generating function by size of the plane partitions
in the `a × b × c` box, with denominators cleared. A plane partition in the box is a function on
`Fin a × Fin b` with values at most `c`, weakly decreasing in each argument. -/
theorem sum_planePartition_mul_prod (a b c : ℕ) :
    (∑ π ∈ (univ : Finset (Fin a × Fin b → Fin (c + 1))).filter Antitone,
          (Polynomial.X : ℤ[X]) ^ (∑ p, (π p : ℕ))) *
        ∏ i ∈ range a, ∏ j ∈ range b, qInt (i + j + 1) =
      ∏ i ∈ range a, ∏ j ∈ range b, qInt (i + j + c + 1) := by
  sorry

/-! ### §3.6: further values of specializations -/

/-- **The number of monomials of `m_μ` in `n` variables** (§3.6), with denominators cleared:
`m_μ(1ⁿ) · (n − ℓ(μ))! · ∏_i m_i(μ)! = n!` when `μ` has at most `n` parts. -/
theorem eval_one_msymm_mul {n k : ℕ} (μ : k.Partition) (hμ : μ.parts.card ≤ n) :
    MvPolynomial.eval (fun _ => (1 : ℕ)) (msymm (Fin n) ℕ μ) *
        ((n - μ.parts.card).factorial * ∏ i ∈ μ.parts.toFinset, (μ.parts.count i).factorial) =
      n.factorial := by
  sorry

/-! ## Layer 5: quasisymmetric polynomials and Gessel's expansion -/

/-- **The fundamental quasisymmetric polynomial** of degree `n` in `d` variables attached to a
set `D` of zero-indexed descent positions: the sum of `x_{f 0} ⋯ x_{f (n-1)}` over the weakly
increasing `f` with `f i < f (i + 1)` whenever `i ∈ D` (§5.1). For a composition `α` of `n`,
`F_α` is the case `D = {s - 1 | s in the subset of α}`. -/
def fundamentalQuasisymmetric (d n : ℕ) (R : Type*) [CommSemiring R] (D : Finset ℕ) :
    MvPolynomial (Fin d) R :=
  open Classical in
  ∑ f ∈ (univ : Finset (Fin n → Fin d)).filter fun f =>
      Monotone f ∧ ∀ i j : Fin n, (i : ℕ) ∈ D → (j : ℕ) = i + 1 → f i < f j,
    ∏ i, X (f i)

/-- The fundamental quasisymmetric polynomials are quasisymmetric (§5.1). A sanity check that
`fundamentalQuasisymmetric` is the intended definition, not a headline of the roadmap. -/
theorem isQuasisymmetric_fundamentalQuasisymmetric (d n : ℕ) (R : Type*) [CommSemiring R]
    (D : Finset ℕ) : IsQuasisymmetric (fundamentalQuasisymmetric d n R D) := by
  sorry

/-- **Gessel's expansion** (§5.3), in `d` variables: `s_(lam/μ) = ∑_T F_{Des(T)}` over the standard
skew tableaux of shape `lam / μ`. -/
theorem skewSchurPoly_eq_sum_fundamentalQuasisymmetric (d : ℕ) (R : Type*) [CommRing R]
    {μ lam : YoungDiagram} (h : μ ≤ lam) :
    TauCeti.skewSchurPoly d R μ lam =
      ∑ T : TauCeti.SkewStandardYoungTableau μ lam,
        fundamentalQuasisymmetric d (lam.card - μ.card) R (skewDescents T) := by
  sorry

/-- **Gessel's expansion** (§5.3) for a straight shape, in `d` variables:
`s_μ = ∑_T F_{Des(T)}` over the standard tableaux of shape `μ`. -/
theorem diagramSchurPoly_eq_sum_fundamentalQuasisymmetric (d : ℕ) (R : Type*) [CommRing R]
    (μ : YoungDiagram) :
    TauCeti.diagramSchurPoly d R μ =
      ∑ T : TauCeti.StandardYoungTableau μ,
        fundamentalQuasisymmetric d μ.card R (descents T) := by
  sorry

/-- **The major-index formula** (§5.3), with denominators cleared:
`(∑_T q^{maj T}) ∏_u [h(u)]_q = q^{n(μ)} [n]_q!` over the standard tableaux of shape `μ`. -/
theorem sum_pow_majorIndex_mul_prod_hookLength (μ : YoungDiagram) :
    (∑ T : TauCeti.StandardYoungTableau μ, (Polynomial.X : ℤ[X]) ^ majorIndex T) *
        ∏ c ∈ μ.cells, qInt (μ.hookLength c) =
      Polynomial.X ^ (∑ c ∈ μ.cells, c.1) * ∏ k ∈ range μ.card, qInt (k + 1) := by
  sorry

/-! ## Layer 6: wreath products and plethysm -/

section Wreath

open TauCeti

variable {ι κ : Type*}

/-- **The cycle product** (§6.1) of `w = (f, v)` at `i`: the base coordinate at `i` of
`w ^ ℓ`, where `ℓ` is the length of the cycle of `v` through `i`. Under the imprimitive action
`w ^ ℓ` maps `(i, b)` to `(i, cycleProduct w i • b)`. -/
def cycleProduct {D : Type*} [Group D] (w : WreathProduct D ι) (i : ι) : D :=
  (w ^ Function.minimalPeriod w.right i).left i

/-- **The base group goes to the Young subgroup** (§6.1): the image of the base group
`ι → Perm κ` under the block embedding is the group of permutations of `ι × κ` preserving
every fibre `{i} × κ`. -/
theorem range_imprimitiveToPerm_comp_inl :
    ((WreathProduct.imprimitiveToPerm (Equiv.Perm κ) ι κ).comp SemidirectProduct.inl).range =
      fiberSubgroup (Prod.fst : ι × κ → ι) := by
  sorry

/-- **The block embedding has image the normalizer of the Young subgroup** (§6.1). -/
theorem range_imprimitiveToPerm_eq_normalizer :
    (WreathProduct.imprimitiveToPerm (Equiv.Perm κ) ι κ).range =
      Subgroup.normalizer (fiberSubgroup (Prod.fst : ι × κ → ι) : Set (Equiv.Perm (ι × κ))) := by
  sorry

/-- **The cycle type of a block permutation** (§6.1): each cycle of length `ℓ` of `v` with
cycle product `g` contributes the parts `ℓ · a`, for the cycle lengths `a` of `g`. -/
theorem parts_partition_imprimitiveToPerm [Fintype ι] [DecidableEq ι] [Fintype κ]
    [DecidableEq κ] (w : WreathProduct (Equiv.Perm κ) ι)
    [Fintype (MulAction.orbitRel.Quotient (Subgroup.zpowers w.right) ι)] :
    (WreathProduct.imprimitiveToPerm (Equiv.Perm κ) ι κ w).partition.parts =
      ∑ q : MulAction.orbitRel.Quotient (Subgroup.zpowers w.right) ι,
        (cycleProduct w q.out).partition.parts.map
          (· * Function.minimalPeriod w.right q.out) := by
  sorry

variable {k : Type*} [Field k] {D : Type*} [Group D] {M N : Type*}
  [AddCommGroup M] [Module k M] [AddCommGroup N] [Module k N]

/-- **The representation `σ ≀ τ`** (§6.2) of `D ≀ Sym(ι)` on `M^{⊗ι} ⊗ N`: the base group acts
factorwise through `σ`, the top group permutes the factors and acts on `N` through `τ`. -/
def wreathRep (σ : Representation k D M) (τ : Representation k (Equiv.Perm ι) N) :
    Representation k (WreathProduct D ι) ((⨂[k] _ : ι, M) ⊗[k] N) :=
  (σ.wreathTensor ι).tprod (τ.comp SemidirectProduct.rightHom)

/-- **The character of `σ ≀ τ`** (§6.2). -/
theorem character_wreathRep [Finite ι] [FiniteDimensional k M] [FiniteDimensional k N]
    (σ : Representation k D M) (τ : Representation k (Equiv.Perm ι) N)
    (w : WreathProduct D ι)
    [Fintype (MulAction.orbitRel.Quotient (Subgroup.zpowers w.right) ι)] :
    (wreathRep σ τ).character w =
      τ.character w.right *
        ∏ q : MulAction.orbitRel.Quotient (Subgroup.zpowers w.right) ι,
          σ.character (cycleProduct w q.out) := by
  sorry

/-- **The sum over the base group** (§6.2): summing a product of functions of the cycle
products over all base coordinates gives `|D|^(|ι| − c)` times the product of the full sums,
`c` the number of cycles of `v`. -/
theorem sum_prod_cycleProduct [Fintype ι] [DecidableEq ι] [Fintype D] {S : Type*} [CommSemiring S]
    (v : Equiv.Perm ι) [Fintype (MulAction.orbitRel.Quotient (Subgroup.zpowers v) ι)]
    (F : MulAction.orbitRel.Quotient (Subgroup.zpowers v) ι → D → S) :
    ∑ f : ι → D, ∏ q, F q (cycleProduct (SemidirectProduct.mk f v : WreathProduct D ι) q.out) =
      (Fintype.card D : S) ^
          (Fintype.card ι - Fintype.card (MulAction.orbitRel.Quotient (Subgroup.zpowers v) ι)) *
        ∏ q, ∑ g : D, F q g := by
  sorry

end Wreath

section Plethysm

open TauCeti

/-- The power sum `p_n`, `n ≥ 1`, as an element of `Λ`. -/
def powerSum (R : Type*) [CommRing R] {n : ℕ} (hn : n ≠ 0) : SymmetricFunction R :=
  DirectSum.of _ n (stablePsum R hn)

/-- An operation on `Λ_ℤ` with the three properties that characterize plethysm (§4.3): it is a
ring homomorphism in the outer argument, `g ↦ P (p_n) g` is a ring homomorphism, and
`P (p_n) (p_m) = p_(nm)`. Layer 6 is stated for every such operation; §4.3 proves that plethysm is
the only one. -/
structure IsPlethysm (P : SymmetricFunction ℤ → SymmetricFunction ℤ → SymmetricFunction ℤ) :
    Prop where
  outer : ∀ g, ∃ φ : SymmetricFunction ℤ →+* SymmetricFunction ℤ, ⇑φ = fun f => P f g
  inner : ∀ {n : ℕ} (hn : n ≠ 0),
    ∃ φ : SymmetricFunction ℤ →+* SymmetricFunction ℤ, ⇑φ = P (powerSum ℤ hn)
  power_sum : ∀ {n m : ℕ} (hn : n ≠ 0) (hm : m ≠ 0),
    P (powerSum ℤ hn) (powerSum ℤ hm) = powerSum ℤ (Nat.mul_ne_zero hn hm)

/-- Plethysm (§4.3) is the unique operation with these properties. -/
theorem existsUnique_isPlethysm :
    ∃! P : SymmetricFunction ℤ → SymmetricFunction ℤ → SymmetricFunction ℤ, IsPlethysm P := by
  sorry

/-- The block embedding `Sₖ ≀ Sₘ → S_(mk)`, through `Fin m × Fin k ≃ Fin (m * k)` (§6.3). -/
def wreathEmbedding (k m : ℕ) :
    WreathProduct (Equiv.Perm (Fin k)) (Fin m) →* Equiv.Perm (Fin (m * k)) :=
  (Equiv.permCongrHom finProdFinEquiv).toMonoidHom.comp
    (WreathProduct.imprimitiveToPerm (Equiv.Perm (Fin k)) (Fin m) (Fin k))

/-- The block embedding is injective for `k ≥ 1`: it is Tau Ceti's faithful imprimitive action
followed by relabelling. -/
theorem wreathEmbedding_injective (k m : ℕ) [NeZero k] :
    Function.Injective (wreathEmbedding k m) :=
  (Equiv.permCongrHom finProdFinEquiv).injective.comp
    (WreathProduct.imprimitiveToPerm_injective (Equiv.Perm (Fin k)) (Fin m) (Fin k))

/-- The class function of `σ ≀ τ` moved to the image of the block embedding. -/
def wreathClassFunction {k m : ℕ} [NeZero k] {M N : Type*} [AddCommGroup M] [Module ℂ M]
    [AddCommGroup N] [Module ℂ N] (σ : Representation ℂ (Equiv.Perm (Fin k)) M)
    (τ : Representation ℂ (Equiv.Perm (Fin m)) N) :
    ClassFunction ℂ (wreathEmbedding k m).range :=
  ClassFunction.comap (MonoidHom.ofInjective (wreathEmbedding_injective k m)).symm.toMonoidHom
    (ClassFunction.ofCharacter (wreathRep σ τ))

/-- **Theorem A2.8** (§6.3): the Frobenius characteristic of the character of `σ ≀ τ` induced
from `Sₖ ≀ Sₘ` to `S_(mk)` is the plethysm `(ch τ)[ch σ]`. -/
theorem stableFrobeniusCharacteristic_indClassFunction_wreathClassFunction
    (P : SymmetricFunction ℤ → SymmetricFunction ℤ → SymmetricFunction ℤ) (hP : IsPlethysm P)
    {k m : ℕ} [NeZero k] {M N : Type*} [AddCommGroup M] [Module ℂ M] [FiniteDimensional ℂ M]
    [AddCommGroup N] [Module ℂ N] [FiniteDimensional ℂ N]
    (σ : Representation ℂ (Equiv.Perm (Fin k)) M) (τ : Representation ℂ (Equiv.Perm (Fin m)) N)
    (F G : SymmetricFunction ℤ)
    (hF : SymmetricFunction.map (Int.castRingHom ℂ) F =
      DirectSum.of _ m (stableFrobeniusCharacteristic m (ClassFunction.ofCharacter τ)))
    (hG : SymmetricFunction.map (Int.castRingHom ℂ) G =
      DirectSum.of _ k (stableFrobeniusCharacteristic k (ClassFunction.ofCharacter σ))) :
    DirectSum.of _ (m * k) (stableFrobeniusCharacteristic (m * k)
        (Subgroup.indClassFunction (wreathEmbedding k m).range (wreathClassFunction σ τ))) =
      SymmetricFunction.map (Int.castRingHom ℂ) (P F G) := by
  sorry

/-- **Theorem A2.7, Schur positivity of plethysm** (§6.4): if `f` and `g` have nonnegative
Schur coordinates, so has `f[g]`. -/
theorem schurBasis_repr_nonneg
    (P : SymmetricFunction ℤ → SymmetricFunction ℤ → SymmetricFunction ℤ) (hP : IsPlethysm P)
    {f g : SymmetricFunction ℤ} (hf : ∀ μ, 0 ≤ (SymmetricFunction.schurBasis ℤ).repr f μ)
    (hg : ∀ μ, 0 ≤ (SymmetricFunction.schurBasis ℤ).repr g μ) (μ : Σ n : ℕ, n.Partition) :
    0 ≤ (SymmetricFunction.schurBasis ℤ).repr (P f g) μ := by
  sorry

end Plethysm

end TauCetiRoadmap.SymmetricFunctions
