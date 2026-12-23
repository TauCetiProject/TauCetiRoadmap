import Mathlib
import TauCeti.LinearAlgebra.Matrix.SimilarityClass
import TauCeti.RingTheory.Polynomial.GaussianBinomial.Basic
import TauCeti.Algebra.Ring.QPochhammer.Basic
import TauCeti.FieldTheory.Finite.Irreducible.Count
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperTriangular.Index
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperUnitriangular.BruhatCell
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Card
import TauCeti.RingTheory.QCalculus.Series
import TauCeti.LinearAlgebra.Submodule.CardFinrank
import TauCeti.GroupTheory.Perm.Coxeter

/-!
# Counting subspaces, flags and matrices over finite fields: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the subspaces of an
interval of the subspace lattice and the complements of a subspace (§1.1); the number of partial
flags of a prescribed type, in the form with the q-factorials cleared, the number of complete
flags, the number of bases adapted to a complete flag and the order of `GLₙ(𝔽_q)` (§1.2); the
bijection between `GLₙ(K) ⧸ B` and complete flags and `|B|` (§1.3); the uniqueness half of the
Bruhat decomposition over every field, the relative-position description of the double cosets and
their cardinalities (§1.4); unit vectors with zero sum, the equidistribution of the trace on the
double cosets other than `B`, and invertible matrices of trace zero (§1.5); the orbit type of an
endomorphism with its kernel-dimension characterization, the classification of similarity classes
by orbit types, the existence of every type, the characteristic polynomial and the invertibility
criterion (§§2.1–2.2); the number of conjugacy classes of `Mat_n(𝔽_q)` and its generating function
(§2.3); the automorphism count of `⊕ R ⧸ (f ^ eᵢ)` over a principal ideal domain (§3.1); the
identity of successive Durfee squares in a field and in `ℤ⟦u⟧`, Hall's identity over a principal
ideal domain and Euler's product in a complete normed field (§3.2); `c_f(λ)` with its product
formula, the centralizer and class-size formulas and `c_{X - a}(1ᵏ) = |GLₖ(𝔽_q)|` (§3.3); the
cycle index theorem (§3.4); the generating function of diagonalizable matrices (§3.5); the sum of
`1 / c_f(λ)` and the corrected product formula for `1 / (1 - x)` (§3.6).

Not stated here: the q-multinomial form of §1.2 (it needs the q-multinomial coefficient of
WordAndPermutationStatistics §1.3, which is not at the pins; the cleared form below is
equivalent); the cleared form of the Durfee identity in `ℤ[u]` (§3.2), whose quotients are
polynomials only by a divisibility that is itself part of the target; the action of `GL(V)` on
flags and the stabilizers of partial flags (stated in prose in the README); the summed form
`|GLₙ(𝔽_q)| = q ^ (n choose 2) (q - 1) ^ n ∑_w q ^ ℓ(w)` (a Check of §1.4, from
`natCard_GL_eq_mul_qFactorial` and `TauCeti.sum_pow_permCoxeterSystem_length`); the infinite double
products in `ℝ⟦x⟧` of §3.6 (they follow from the stated forms and Euler's product of §3.2).
-/

noncomputable section

open Polynomial Module Finset

namespace TauCetiRoadmap.MatricesOverFiniteFields

/-! ## Conventions -/

/-- The monic irreducible polynomials over a field `K`, Stanley's `I(K)`. -/
abbrev MonicIrreducible (K : Type*) [Field K] : Type _ :=
  {f : K[X] // f.Monic ∧ Irreducible f}

/-- The monic irreducible polynomial `X`. -/
def monicIrreducibleX (K : Type*) [Field K] : MonicIrreducible K :=
  ⟨X, monic_X, irreducible_X⟩

/-- The `i`-th part of the conjugate of a partition: the number of parts that are at least `i`. -/
def conjPart {m : ℕ} (μ : m.Partition) (i : ℕ) : ℕ :=
  (μ.parts.filter (i ≤ ·)).card

/-! ## Layer 1: subspaces and flags -/

section Subspaces

variable {F V : Type*} [Field F] [Finite F] [AddCommGroup V] [Module F V] [Finite V]

/-- **Subspaces in an interval** (§1.1): between `W ≤ U` there are `[dim U - dim W, k - dim W]_q`
subspaces of dimension `k ≥ dim W`. -/
theorem card_submodule_Icc_finrank_eq_gaussianBinomial {W U : Submodule F V} (hWU : W ≤ U)
    {k : ℕ} (hk : finrank F W ≤ k) :
    Nat.card {Y : Submodule F V // W ≤ Y ∧ Y ≤ U ∧ finrank F Y = k} =
      TauCeti.gaussianBinomial (Nat.card F) (finrank F U - finrank F W) (k - finrank F W) := by
  sorry

/-- **Complements** (§1.1): a subspace of dimension `k` of a space of dimension `n` has
`q ^ (k (n - k))` complements. -/
theorem card_isCompl (W : Submodule F V) :
    Nat.card {Y : Submodule F V // IsCompl W Y} =
      Nat.card F ^ (finrank F W * (finrank F V - finrank F W)) := by
  sorry

/-- **The number of complete flags** (§1.2): `[n]_q!` (EC1 Proposition 1.10.12). -/
theorem card_flag_submodule :
    Nat.card (Flag (Submodule F V)) = TauCeti.qFactorial (Nat.card F) (finrank F V) := by
  sorry

/-- **Partial flags** (§1.2), with the q-factorials cleared: for a weak composition `a` of
`n = dim V` into `k + 1` parts, the chains `W₀ ≤ ⋯ ≤ W_{k-1}` with `dim Wᵢ = a₀ + ⋯ + aᵢ`, times
`∏ⱼ [aⱼ]_q!`, number `[n]_q!`. -/
theorem card_partialFlag_mul_prod_qFactorial {k : ℕ} (a : Fin (k + 1) → ℕ)
    (ha : ∑ j, a j = finrank F V) :
    Nat.card {W : Fin k → Submodule F V //
        Monotone W ∧ ∀ i, finrank F (W i) = ∑ j ∈ Finset.Iic i.castSucc, a j} *
        ∏ j, TauCeti.qFactorial (Nat.card F) (a j) =
      TauCeti.qFactorial (Nat.card F) (finrank F V) := by
  sorry

/-- **Bases adapted to a complete flag** (§1.2): a complete flag of an `n`-dimensional space has
`q ^ (n choose 2) (q - 1) ^ n` adapted bases. -/
theorem card_basis_toFlag_eq (Φ : Flag (Submodule F V)) :
    Nat.card {b : Module.Basis (Fin (finrank F V)) F V // b.toFlag = Φ} =
      Nat.card F ^ (finrank F V).choose 2 * (Nat.card F - 1) ^ finrank F V := by
  sorry

end Subspaces

section Flags

variable {K : Type*} [Field K] {n : ℕ}

/-- The complete flag `g E` of `Kⁿ` spanned by the initial segments of the columns of `g`. -/
def flagOf (g : GL (Fin n) K) : Flag (Submodule K (Fin n → K)) :=
  ((Pi.basisFun K (Fin n)).map
    (LinearMap.GeneralLinearGroup.toLinearEquiv (Matrix.GeneralLinearGroup.toLin g))).toFlag

/-- Every complete flag of `Kⁿ` is `g E` for some `g` (§1.3). -/
theorem flagOf_surjective : Function.Surjective (flagOf (K := K) (n := n)) := by
  sorry

/-- Two invertible matrices give the same flag exactly when they differ by an upper triangular
matrix on the right (§1.3): `GLₙ(K) ⧸ B ≃ Flag`. -/
theorem flagOf_eq_flagOf_iff {g g' : GL (Fin n) K} :
    flagOf g = flagOf g' ↔ g⁻¹ * g' ∈ TauCeti.upperTriangularGroup (Fin n) K := by
  sorry

/-- **Uniqueness in the Bruhat decomposition** (§1.4), over every field: each invertible matrix
lies in exactly one double coset `B P_w B`. -/
theorem existsUnique_mem_doubleCoset_permutationGL (g : GL (Fin n) K) :
    ∃! w : Equiv.Perm (Fin n), g ∈ DoubleCoset.doubleCoset (TauCeti.permutationGL w)
      (TauCeti.upperTriangularGroup (Fin n) K) (TauCeti.upperTriangularGroup (Fin n) K) := by
  sorry

/-- **Relative position** (§1.4): `g ∈ B P_w B` exactly when
`dim (Eⱼ ∩ g Eᵢ) = #{k < i : w k < j}` for all `i, j`, where `E` is the standard flag. -/
theorem mem_doubleCoset_permutationGL_iff_finrank (g : GL (Fin n) K) (w : Equiv.Perm (Fin n)) :
    g ∈ DoubleCoset.doubleCoset (TauCeti.permutationGL w)
        (TauCeti.upperTriangularGroup (Fin n) K) (TauCeti.upperTriangularGroup (Fin n) K) ↔
      ∀ i j : Fin (n + 1),
        finrank K ↥((Pi.basisFun K (Fin n)).flag j ⊓
            ((Pi.basisFun K (Fin n)).flag i).map (Matrix.toLin' (g : Matrix (Fin n) (Fin n) K))) =
          #{k : Fin n | (k : ℕ) < i ∧ (w k : ℕ) < j} := by
  sorry

end Flags

section FiniteGL

variable (F : Type*) [Field F] [Finite F] (n : ℕ)

/-- **The order of `GLₙ(𝔽_q)`** (§1.2), EC1 Proposition 1.10.1:
`γ(n, q) = q ^ (n choose 2) (q - 1) ^ n [n]_q!`, counting ordered bases by their flags.
A comparison with the library, in the form the later sections use: it follows from
`natCard_upperTriangularGroup` and Tau Ceti's
`TauCeti.index_upperTriangularGroup_eq_qFactorial`. -/
theorem natCard_GL_eq_mul_qFactorial :
    Nat.card (GL (Fin n) F) =
      Nat.card F ^ n.choose 2 * (Nat.card F - 1) ^ n * TauCeti.qFactorial (Nat.card F) n := by
  sorry

/-- `|B| = q ^ (n choose 2) (q - 1) ^ n` (§1.3). A comparison with the library, in the form the
later sections use: it follows from Tau Ceti's
`TauCeti.UpperTriangularGroup.relIndex_upperUnitriangularGroup` and
`TauCeti.natCard_upperUnitriangularGroup`. -/
theorem natCard_upperTriangularGroup :
    Nat.card (TauCeti.upperTriangularGroup (Fin n) F) =
      Nat.card F ^ n.choose 2 * (Nat.card F - 1) ^ n := by
  sorry

/-- **The size of a Bruhat double coset** (§1.4): `|B P_w B| = |B| q ^ ℓ(w)`. -/
theorem natCard_doubleCoset_permutationGL (w : Equiv.Perm (Fin n)) :
    Nat.card (DoubleCoset.doubleCoset (TauCeti.permutationGL (k := F) w)
        (TauCeti.upperTriangularGroup (Fin n) F) (TauCeti.upperTriangularGroup (Fin n) F)) =
      Nat.card F ^ n.choose 2 * (Nat.card F - 1) ^ n *
        Nat.card F ^ (TauCeti.permCoxeterSystem n).length w := by
  sorry

/-- **Lemma 1.10.14 of EC1** (§1.5), cleared: `q aₙ = (q - 1) ^ n + (-1) ^ n (q - 1)`, where
`aₙ` counts the `n`-tuples of nonzero elements with sum zero. -/
theorem natCard_mul_card_units_sum_eq_zero :
    (Nat.card F : ℤ) * Nat.card {α : Fin n → Fˣ // ∑ i, (α i : F) = 0} =
      ((Nat.card F : ℤ) - 1) ^ n + (-1) ^ n * ((Nat.card F : ℤ) - 1) := by
  sorry

/-- **Equidistribution of the trace** (§1.5): on a double coset `B P_w B` with `w ≠ 1` each value
of the trace is taken by `|B P_w B| / q` elements. -/
theorem natCard_doubleCoset_trace_eq {w : Equiv.Perm (Fin n)} (hw : w ≠ 1) (c : F) :
    Nat.card {g : GL (Fin n) F // g ∈ DoubleCoset.doubleCoset (TauCeti.permutationGL w)
          (TauCeti.upperTriangularGroup (Fin n) F) (TauCeti.upperTriangularGroup (Fin n) F) ∧
        Matrix.trace (g : Matrix (Fin n) (Fin n) F) = c} * Nat.card F =
      Nat.card (DoubleCoset.doubleCoset (TauCeti.permutationGL (k := F) w)
        (TauCeti.upperTriangularGroup (Fin n) F) (TauCeti.upperTriangularGroup (Fin n) F)) := by
  sorry

/-- **Invertible matrices of trace zero** (§1.5), EC1 Proposition 1.10.15, cleared:
`q γ₀(n, q) = γ(n, q) + (-1) ^ n (q - 1) q ^ (n choose 2)`. -/
theorem natCard_mul_card_GL_trace_eq_zero :
    (Nat.card F : ℤ) * Nat.card {A : GL (Fin n) F // Matrix.trace (A : Matrix (Fin n) (Fin n) F) = 0} =
      Nat.card (GL (Fin n) F) +
        (-1) ^ n * ((Nat.card F : ℤ) - 1) * (Nat.card F : ℤ) ^ n.choose 2 := by
  sorry

end FiniteGL

/-! ## Layer 2: orbit types and conjugacy classes of matrices -/

section OrbitType

variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- **The orbit type** (§2.1) of an endomorphism `g` at a monic irreducible `f` of degree `d`: the
partition whose conjugate has `i`-th part `(dim ker f(g)ⁱ - dim ker f(g)ⁱ⁻¹) / d`. Its parts are
the exponents `e` of the summands `K[X] ⧸ (fᵉ)` of the `K[X]`-module `Module.AEval' g`. -/
def orbitType (g : Module.End K V) (f : MonicIrreducible K) : Σ m : ℕ, m.Partition :=
  let k : ℕ → ℕ := fun i => finrank K (LinearMap.ker ((aeval g f.1) ^ i))
  ⟨_, Nat.Partition.ofMultiset (∑ i ∈ Icc 1 (finrank K V),
    Multiset.replicate (((k i - k (i - 1)) - (k (i + 1) - k i)) / f.1.natDegree) i)⟩

/-- The kernel dimensions determine the orbit type (§2.1):
`dim ker f(g)ⁱ = deg f · ∑_parts min(part, i)`. -/
theorem finrank_ker_pow_aeval (g : Module.End K V) (f : MonicIrreducible K) (i : ℕ) :
    finrank K (LinearMap.ker ((aeval g f.1) ^ i)) =
      f.1.natDegree * ((orbitType g f).2.parts.map (min · i)).sum := by
  sorry

/-- The characteristic polynomial is `∏_f f ^ |Φ_g(f)|` (§2.1). -/
theorem charpoly_eq_finprod_orbitType (g : Module.End K V) :
    LinearMap.charpoly g = ∏ᶠ f : MonicIrreducible K, f.1 ^ (orbitType g f).1 := by
  sorry

/-- An endomorphism is invertible exactly when its orbit type at `X` is empty (§2.1). -/
theorem isUnit_iff_orbitType_X (g : Module.End K V) :
    IsUnit g ↔ (orbitType g (monicIrreducibleX K)).1 = 0 := by
  sorry

/-- **Classification** (§2.2): two endomorphisms of finite-dimensional spaces are similar exactly
when they have the same orbit type. -/
theorem orbitType_eq_orbitType_iff {V' : Type*} [AddCommGroup V'] [Module K V']
    [FiniteDimensional K V'] (g : Module.End K V) (g' : Module.End K V') :
    orbitType g = orbitType g' ↔
      TauCeti.SimilarityClass.ofEnd g = TauCeti.SimilarityClass.ofEnd g' := by
  sorry

/-- **Every orbit type occurs** (§2.2): a finitely supported `Φ` with
`∑_f |Φ(f)| deg f = n` is the orbit type of an `n × n` matrix. -/
theorem exists_orbitType_eq (Φ : MonicIrreducible K → Σ m : ℕ, m.Partition)
    (hΦ : {f | (Φ f).1 ≠ 0}.Finite) {n : ℕ}
    (hn : ∑ᶠ f : MonicIrreducible K, (Φ f).1 * f.1.natDegree = n) :
    ∃ M : Matrix (Fin n) (Fin n) K, orbitType (Matrix.toLin' M) = Φ := by
  sorry

end OrbitType

section Count

variable (F : Type*) [Field F] [Finite F]

/-- **The number of conjugacy classes of matrices** (§2.3), EC1 Proposition 1.10.2: `ω(n, q) = ∑_{λ ⊢ n} q ^ ℓ(λ)`. -/
theorem natCard_conjClasses_matrix (n : ℕ) :
    Nat.card (ConjClasses (Matrix (Fin n) (Fin n) F)) =
      ∑ μ : n.Partition, Nat.card F ^ μ.parts.card := by
  sorry

open PowerSeries.WithPiTopology in
/-- **Its generating function** (§2.3), with the denominator cleared in
`ℤ⟦x⟧`: `(∑ₙ ω(n, q) xⁿ) ∏_{j ≥ 1} (1 - q xʲ) = 1`. -/
theorem natCard_conjClasses_matrix_genFun :
    Multipliable (fun j : ℕ => (1 - PowerSeries.C (Nat.card F : ℤ) * PowerSeries.X ^ (j + 1) : PowerSeries ℤ)) ∧
      PowerSeries.mk (fun n => (Nat.card (ConjClasses (Matrix (Fin n) (Fin n) F)) : ℤ)) *
          ∏' j : ℕ, (1 - PowerSeries.C (Nat.card F : ℤ) * PowerSeries.X ^ (j + 1)) = 1 := by
  sorry

end Count

/-! ## Layer 3: centralizers and the cycle index -/

section Hall

/-- **Automorphisms of a finite torsion module over a principal ideal domain** (§3.1): for an
irreducible `f` with `|R ⧸ (f)| = Q` and exponents `e : ι → ℕ`, the module `⊕ᵢ R ⧸ (f ^ eᵢ)` has
`∏_{k ≥ 1} ∏_{j=1}^{m_k} (Q ^ h_k - Q ^ (h_k - j))` automorphisms, with `m_k = #{i | eᵢ = k}` and
`h_k = ∑ᵢ min(eᵢ, k)`. -/
theorem natCard_linearEquiv_pi_quotient {R : Type*} [CommRing R] [IsDomain R]
    [IsPrincipalIdealRing R] {f : R} (hf : Irreducible f) [Finite (R ⧸ Ideal.span {f})]
    {ι : Type*} [Fintype ι] [DecidableEq ι] (e : ι → ℕ) :
    Nat.card ((Π i, R ⧸ Ideal.span {f ^ e i}) ≃ₗ[R] (Π i, R ⧸ Ideal.span {f ^ e i})) =
      ∏ k ∈ Icc 1 (univ.sup e), ∏ j ∈ Icc 1 #{i | e i = k},
        (Nat.card (R ⧸ Ideal.span {f}) ^ (∑ i, min (e i) k) -
          Nat.card (R ⧸ Ideal.span {f}) ^ (∑ i, min (e i) k - j)) := by
  sorry

/-- **Successive Durfee squares**, EC1 (1.111) (§3.2): in a field, if no `uⁱ` with
`1 ≤ i ≤ n` equals `1`, then `∑_{λ ⊢ n} u ^ (∑ⱼ λ'ⱼ²) / ∏ᵢ (u; u)_{mᵢ(λ)} = uⁿ / (u; u)ₙ`. -/
theorem sum_partition_pow_sum_sq_conjPart {K : Type*} [Field K] (u : K) (n : ℕ)
    (hu : ∀ i ∈ Icc 1 n, u ^ i ≠ 1) :
    ∑ μ : n.Partition,
        u ^ (∑ j ∈ Icc 1 n, conjPart μ j ^ 2) /
          ∏ i ∈ Icc 1 n, TauCeti.qPochhammer u u (μ.parts.count i) =
      u ^ n / TauCeti.qPochhammer u u n := by
  sorry

/-- **Successive Durfee squares, formal form** (§3.2): the same identity in `ℤ⟦u⟧`, where every
`(u; u)_m` is a unit. -/
theorem sum_partition_pow_sum_sq_conjPart_powerSeries (n : ℕ) :
    ∑ μ : n.Partition,
        (PowerSeries.X : PowerSeries ℤ) ^ (∑ j ∈ Icc 1 n, conjPart μ j ^ 2) *
          ∏ i ∈ Icc 1 n, Ring.inverse
            (TauCeti.qPochhammer (PowerSeries.X : PowerSeries ℤ) PowerSeries.X (μ.parts.count i)) =
      PowerSeries.X ^ n *
        Ring.inverse (TauCeti.qPochhammer (PowerSeries.X : PowerSeries ℤ) PowerSeries.X n) := by
  sorry

/-- **Hall's identity over a principal ideal domain** (§3.2): the modules `⊕ R ⧸ (f ^ λᵢ)` with
`λ ⊢ n` have total mass `∑ 1 / |Aut| = Q ^ (n choose 2) / ∏_{i=1}^n (Q ^ i - 1)`. For `R = ℤ` and
`f = p` this is the identity of ArithmeticStatisticsPartIV §3.3. -/
theorem sum_inv_natCard_linearEquiv {R : Type*} [CommRing R] [IsDomain R]
    [IsPrincipalIdealRing R] {f : R} (hf : Irreducible f) [Finite (R ⧸ Ideal.span {f})] (n : ℕ) :
    ∑ μ : n.Partition, ((Nat.card
        ((Π i : Fin μ.parts.toList.length, R ⧸ Ideal.span {f ^ μ.parts.toList.get i}) ≃ₗ[R]
          (Π i : Fin μ.parts.toList.length, R ⧸ Ideal.span {f ^ μ.parts.toList.get i})) : ℚ))⁻¹ =
      (Nat.card (R ⧸ Ideal.span {f}) : ℚ) ^ n.choose 2 /
        ∏ i ∈ range n, ((Nat.card (R ⧸ Ideal.span {f}) : ℚ) ^ (i + 1) - 1) := by
  sorry

open PowerSeries.WithPiTopology in
/-- **Euler's product** (§3.2), a specialization of EC1 Proposition 1.8.6(a): for
`‖u‖ < 1` in a complete normed field, `∏_{r ≥ 1} (1 - uʳ x)⁻¹ = ∑_k uᵏ xᵏ / (u; u)_k` in `𝕜⟦x⟧`,
the product converging coefficientwise. -/
theorem hasProd_inv_one_sub_pow_mul_X {𝕜 : Type*} [NormedField 𝕜] [CompleteSpace 𝕜] {u : 𝕜}
    (hu : ‖u‖ < 1) :
    HasProd (fun r : ℕ => (1 - PowerSeries.C (u ^ (r + 1)) * PowerSeries.X : PowerSeries 𝕜)⁻¹)
      (PowerSeries.rescale u (TauCeti.qPochhammerInvSeries u)) := by
  sorry

end Hall

section Centralizer

variable {F : Type*} [Field F] [Finite F]

/-- **`c_f(λ)`** (§3.3): the number of automorphisms of the `F[X]`-module `⊕ᵢ F[X] ⧸ (f ^ λᵢ)`. -/
def centralizerCount (f : MonicIrreducible F) (μ : Σ m : ℕ, m.Partition) : ℕ :=
  Nat.card
    ((Π i : Fin μ.2.parts.toList.length, F[X] ⧸ Ideal.span {f.1 ^ μ.2.parts.toList.get i}) ≃ₗ[F[X]]
      (Π i : Fin μ.2.parts.toList.length, F[X] ⧸ Ideal.span {f.1 ^ μ.2.parts.toList.get i}))

/-- **The centralizer orders**, EC1 Theorem 1.10.7 (§3.3): `c_f(λ) = ∏ᵢ ∏_{j=1}^{mᵢ} (q ^ (hᵢ d) - q ^ ((hᵢ - j) d))`
with `hᵢ = λ'₁ + ⋯ + λ'ᵢ` and `d = deg f`. -/
theorem centralizerCount_eq_prod (f : MonicIrreducible F) (μ : Σ m : ℕ, m.Partition) :
    centralizerCount f μ =
      ∏ i ∈ Icc 1 μ.1, ∏ j ∈ Icc 1 (μ.2.parts.count i),
        (Nat.card F ^ ((∑ l ∈ Icc 1 i, conjPart μ.2 l) * f.1.natDegree) -
          Nat.card F ^ ((∑ l ∈ Icc 1 i, conjPart μ.2 l - j) * f.1.natDegree)) := by
  sorry

open MulAction ConjAct in
/-- **The centralizer of an endomorphism** (§3.3): `|C(g)| = ∏_f c_f(Φ_g(f))`. -/
theorem natCard_stabilizer_conjAct {V : Type*} [AddCommGroup V] [Module F V]
    [FiniteDimensional F V] (g : Module.End F V) :
    Nat.card (stabilizer (ConjAct (Module.End F V)ˣ) g) =
      ∏ᶠ f : MonicIrreducible F, centralizerCount f (orbitType g f) := by
  sorry

open MulAction ConjAct in
/-- **Class sizes**, EC1 (1.107) (§3.3): the class of `g` has `|GL(V)| / ∏_f c_f(Φ_g(f))`
elements. It is the orbit–stabilizer theorem applied to `natCard_stabilizer_conjAct`, stated here
for the form in which §§3.4–3.6 use it. -/
theorem natCard_orbit_conjAct_mul {V : Type*} [AddCommGroup V] [Module F V]
    [FiniteDimensional F V] (g : Module.End F V) :
    Nat.card (orbit (ConjAct (Module.End F V)ˣ) g) *
        ∏ᶠ f : MonicIrreducible F, centralizerCount f (orbitType g f) =
      Nat.card (Module.End F V)ˣ := by
  sorry

/-- **Scalar primary type**, EC1 Lemma 1.10.5 (§3.3): `c_{X - a}(1ᵏ) = γ(k, q)`; the centralizer
of a scalar matrix is the full general linear group. -/
theorem centralizerCount_X_sub_C_ones (a : F) (k : ℕ) :
    centralizerCount ⟨X - C a, monic_X_sub_C a, irreducible_X_sub_C a⟩
        ⟨k, (Nat.Partition.indiscrete k).conjugate⟩ =
      Nat.card (GL (Fin k) F) := by
  sorry

/-- **EC1 Lemma 1.10.9, coefficientwise** (§3.6):
`∑_{λ ⊢ k} 1 / c_f(λ) = q ^ (d (k choose 2)) / ∏_{i=1}^k (q ^ (d i) - 1)`. -/
theorem sum_inv_centralizerCount (f : MonicIrreducible F) (k : ℕ) :
    ∑ μ : k.Partition, ((centralizerCount f ⟨k, μ⟩ : ℚ))⁻¹ =
      (Nat.card F : ℚ) ^ (f.1.natDegree * k.choose 2) /
        ∏ i ∈ range k, ((Nat.card F : ℚ) ^ (f.1.natDegree * (i + 1)) - 1) := by
  sorry

end Centralizer

section CycleIndex

variable {F : Type*} [Field F] [Finite F]

/-- The monomial `t^{Φ_g} = ∏_f t_{f, Φ_g(f)}` (§3.4), for weights with `t_{f, ∅} = 1`. -/
def cycleMonomial {A : Type*} [CommRing A] (t : MonicIrreducible F → (Σ m : ℕ, m.Partition) → A)
    {V : Type*} [AddCommGroup V] [Module F V] [FiniteDimensional F V] (g : Module.End F V) : A :=
  ∏ᶠ f : MonicIrreducible F, t f (orbitType g f)

/-- **The cycle index of `Mat_n(𝔽_q)`** (§3.4): `Z_n(t) = γ(n)⁻¹ ∑_M t^{Φ_M}`. -/
def cycleIndex {A : Type*} [CommRing A] [Algebra ℚ A]
    (t : MonicIrreducible F → (Σ m : ℕ, m.Partition) → A) (n : ℕ) : A :=
  ((Nat.card (GL (Fin n) F) : ℚ))⁻¹ •
    ∑ᶠ M : Matrix (Fin n) (Fin n) F, cycleMonomial t (Matrix.toLin' M)

open PowerSeries.WithPiTopology in
/-- **The cycle index theorem**, EC1 Theorem 1.10.4 (§3.4): for a commutative `ℚ`-algebra `A` with any topology and
weights with `t_{f, ∅} = 1`,
`∑ₙ Z_n(t) xⁿ = ∏_f ∑_λ t_{f, λ} x^{|λ| deg f} / c_f(λ)` in `A⟦x⟧`. -/
theorem hasProd_cycleIndex (A : Type*) [CommRing A] [Algebra ℚ A] [TopologicalSpace A]
    (t : MonicIrreducible F → (Σ m : ℕ, m.Partition) → A)
    (ht : ∀ f (μ : Σ m : ℕ, m.Partition), μ.1 = 0 → t f μ = 1) :
    HasProd (fun f : MonicIrreducible F => PowerSeries.mk fun m =>
        if f.1.natDegree ∣ m then
          ∑ μ : (m / f.1.natDegree).Partition,
            ((centralizerCount f ⟨_, μ⟩ : ℚ))⁻¹ • t f ⟨_, μ⟩
        else 0)
      (PowerSeries.mk fun n => cycleIndex t n) := by
  sorry

/-- **Diagonalizable matrices**, EC1 Corollary 1.10.6 (§3.5): with `dₙ` the number of diagonalizable `n × n`
matrices, `∑ₙ dₙ xⁿ / γ(n) = (∑_k xᵏ / γ(k)) ^ q` in `ℚ⟦x⟧`. -/
theorem diagonalizable_genFun :
    PowerSeries.mk (fun n => (Nat.card {M : Matrix (Fin n) (Fin n) F //
        ⨆ μ : F, Module.End.eigenspace (Matrix.toLin' M) μ = ⊤} : ℚ) / Nat.card (GL (Fin n) F)) =
      (PowerSeries.mk fun k => (1 : ℚ) / Nat.card (GL (Fin k) F)) ^ Nat.card F := by
  sorry

open PowerSeries.WithPiTopology in
/-- **The product formula for `1 / (1 - x)`**, EC1 Corollary 1.10.11(a) corrected (§3.6), in its
formal form: with
`uₙ = q ^ (-n)` and `β*(n)` the number of monic irreducibles of degree `n` other than `X`,
`(1 - x)⁻¹ = ∏_{n ≥ 1} (∑_k uₙᵏ x^{nk} / (uₙ; uₙ)_k) ^ β*(n)` in `ℚ⟦x⟧`. -/
theorem hasProd_inv_one_sub_X :
    HasProd (fun n : ℕ => (PowerSeries.mk fun m =>
        if (n + 1) ∣ m then
          ((Nat.card F : ℚ) ^ (n + 1))⁻¹ ^ (m / (n + 1)) /
            TauCeti.qPochhammer ((Nat.card F : ℚ) ^ (n + 1))⁻¹ ((Nat.card F : ℚ) ^ (n + 1))⁻¹
              (m / (n + 1))
        else 0) ^ (Polynomial.monicIrreduciblesOfDegree F (n + 1) \ {X}).ncard)
      (1 - PowerSeries.X : PowerSeries ℚ)⁻¹ := by
  sorry

end CycleIndex

end TauCetiRoadmap.MatricesOverFiniteFields
