import Mathlib
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basis
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.MurnaghanNakayama
import TauCeti.RepresentationTheory.Symmetric.FrobeniusCharacteristic
import TauCeti.RepresentationTheory.Symmetric.Specht.Complex
import TauCeti.RepresentationTheory.Symmetric.Specht.Character
import TauCeti.RepresentationTheory.Symmetric.ClassSize
import TauCeti.GroupTheory.Perm.SumCongr
import TauCeti.RepresentationTheory.Symmetric.SignCharacter
import TauCeti.RepresentationTheory.LinearCharacter.Basic
import TauCeti.Combinatorics.Enumerative.Partition.Conjugate
import TauCeti.Combinatorics.Young.RimHook
import TauCeti.RepresentationTheory.Symmetric.Symmetrizer
import TauCeti.RepresentationTheory.Symmetric.TensorAction.Basic
import TauCeti.RepresentationTheory.ClassicalGroups.WeylModule.Basic
import TauCeti.RepresentationTheory.ClassicalGroups.BrauerGenerators.Orthogonal.TensorPower
import TauCeti.Algebra.BrauerAlgebra.Basic
import TauCeti.RepresentationTheory.ClassicalGroups.BrauerGenerators.Orthogonal.Action
import TauCeti.RepresentationTheory.ClassicalGroups.BrauerGenerators.Symplectic.Action
import TauCeti.RingTheory.MvPolynomial.Symmetric.Stable.Algebra
import TauCeti.Combinatorics.Young.LittlewoodRichardson.Basic

/-!
# Representations of the symmetric group, Specht modules, and Schur–Weyl duality: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions those statements need.

Stated here: the Specht sign-transpose isomorphism `S^λ ⊗ sgn ≅ S^{λᵗ}` with its character form and
the Specht self-duality and the induced and Kronecker transpose comparisons (Layer 4); the Littlewood–Richardson rule in every finite alphabet with the
coefficient counted by Tau Ceti's Littlewood–Richardson tableaux and its form in the stable ring `Λ_R` (§7.10), the finite Frobenius power-sum/Schur formulas in both directions and the cycle-type formula,
the character-side Murnaghan–Nakayama rule, the Hall form on the finite-variable
symmetric polynomials with its power-sum normalisation and the isometry property of the native
Frobenius characteristic, the integral matrix Newton recurrence and the finite power-sum basis
(Layer 7); the simultaneous `Sₙ × GLₔ` decomposition of the tensor power and the
balanced-tensor presentation of each Schur functor
(Layer 8); the coefficient change of the Brauer algebra and its scalar-extension isomorphism, the
generation of the image of the orthogonal Brauer action by the permutations and all cup-caps,
the orthogonal first fundamental theorem over infinite fields of characteristic different from
two and the complex reverse centralizer, the symplectic first fundamental theorem over infinite
fields, the semisimplicity of `B_k(δ)` for integers `|δ| ≥ 2k − 2` and the nonsemisimplicity of
`B₃(−2)`, the harmonic
tensors and the orthogonal shape spaces `E_λ` with their nonvanishing criterion, irreducibility and
the harmonic decomposition (Layer 9); the multilinear trace functions as traces of permutations,
the kernel of `K[S_N] → End((Kⁿ)^{⊗N})`, the vanishing of equivariant maps between different
tensor powers, the first and second fundamental theorems for tuples of matrices in characteristic
zero, the equality of the `SL_n` and `GL_n` invariants, the trace generation of the invariants of
`SL_n^g`, the Nagata–Higman theorem with Razmyslov's bound, the Razmyslov degree bound and
Sibirskii's bound for `2 × 2` matrices, Donkin's generation by characteristic coefficients over
every commutative ring with base change and the surjectivity of restriction to `SL_n^m`, the
multilinear Cayley–Hamilton identity, the trace polynomials of words in
`SL_n`, the integral invariants of tuples of `2 × 2` matrices with the polynomial ring for pairs of
matrices, the centralizer of a matrix with invertible discriminant and the trace of the adjoint
action on `𝔰𝔩_n`, the invariants of quiver representations by traces (Le Bruyn–Procesi) and by
characteristic coefficients (Donkin) of oriented cycles, the matrix semi-invariants as
determinants, and the matrix invariants of the orthogonal and symplectic groups (Layer 10).

The skew tableaux, their reading word, the ballot condition and the Littlewood–Richardson tableaux
of §§7.1–7.2, and the rule on the diagram-indexed Schur polynomials in `d` variables, are not
restated: the pinned Tau Ceti defines them (`TauCeti.SkewSemistandardYoungTableau`,
`TauCeti.SkewSemistandardYoungTableau.readingWord`, `List.IsLatticeWord`, `TauCeti.LRTableau`) and
proves the rule (`TauCeti.diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau`).

The stable ring `Λ_R` of §7.5 with its Hall form, `ω` and free elementary generators, the stable
Frobenius characteristic of §7.6 and the RSK equivalence for permutations of §7.2 are not
restated: the pinned Tau Ceti defines them (`TauCeti.SymmetricFunction`, with `hallInner`, `omega`
and `esymmAlgEquiv` in its namespace, `TauCeti.stableFrobeniusCharacteristic` and `TauCeti.rsk`)
and proves `ω(e_r) = h_r`, `ω(s_λ) = s_(λᵗ)`, the orthonormality of the Schur functions and
`ch(χ^λ) = s_λ`. The stable induction compatibility `ch(Ind(f ⊠ g)) = ch(f) ch(g)` of §7.6 is not
stated separately: it follows at once from the pinned finite form
`TauCeti.frobeniusCharacteristic_inductionProduct` in `d ≥ n + m` variables, where projection in
degree `n + m` is injective.

Not statable at the pins, and therefore not stated: the compatibility of RSK with evacuation of
§§7.2 and 7.11 (the pins have the transpose `TauCeti.StandardYoungTableau.transpose` but no
evacuation of tableaux). The Brauer algebra `TauCeti.BrauerAlgebra`, its loop rule, generation,
diagram ideals, discriminant and generic semisimplicity, its orthogonal and symplectic actions
`TauCeti.brauerActionOrth` and `TauCeti.brauerActionSymp`, the orthogonal invariant-tensor bridge
and the orthogonal trace filtration are not restated: the pinned Tau Ceti defines and proves them.
The cell modules, cup expansions and multiplicity spaces of §§9.6–9.7, Rui's criterion and the
symplectic harmonic classification `ℓ(λ) ≤ l` are specified in the README and not prototyped here.
Of Layer 10, the invariants of `GL_n^g` (§10.6) are not stated: the
conjugation action on the determinant localization has no carrier at the pins. Nor are Zubkov's
relations (no carrier for the symbolic ring `N_σ`), the relations for `O_n` of §10.13 item 2 (no
carrier for its symbolic ring `N_σ` or for Lopatin's elements `σ_(t,r)`), the determinantal
spanning set of the semi-invariants of a general quiver of §10.12 item 4, of which only the
Kronecker case `kroneckerSemiInvariants_eq_adjoin_det` is stated (no carrier gives the matrix over
`K[Rep(Q, α)]` obtained by substituting the generic representation into a map of the additive
category of paths of `Q`), or the vanishing of `Hⁱ(GL_n, R[M_n^m])` for `i > 0` of §10.8 item 4
(no carrier for the rational cohomology of `GL_n`). The Vaccarino comparison of §10.8 item 3 is
not stated separately: Vaccarino's isomorphism is IntegralHeckeAndGaloisDeterminants §0.4's, and
the equality of `ℤ[M_n^m]^{GL_n}` with its subring `E_X(n)` follows at once from
`schemeMatrixInvariants_eq_adjoin_charCoeffWord` at `R = ℤ`, since `E_X(n)` consists of invariants
and contains the `σ_j(w)`. The `PGL_n` statement of §10.4 is the `GL_n` statement, since the action
factors through `Matrix.ProjGenLinGroup`.
-/

namespace TauCetiRoadmap.RepresentationTheory.SchurWeyl

open CategoryTheory
open scoped TensorProduct DirectSum

/-! ## Layer 4: the sign-transpose intertwiner and self-duality -/

/-- **The Specht sign-transpose isomorphism** `S^λ ⊗ sgn_n ≅ S^{λᵗ}` in `FDRep ℚ (Perm (Fin n))`,
with `sgn_n` the one-dimensional sign representation (Fulton–Harris, Lecture 4, Exercise 4.4;
James, Chapter 4 and Theorem 8.15). -/
theorem nonempty_spechtModule_tensor_sign_iso {n : ℕ} (μ : n.Partition) :
    Nonempty (MonoidalCategoryStruct.tensorObj (TauCeti.spechtModule (R := ℚ) μ)
        (FDRep.ofLinearCharacter (TauCeti.signLinearCharacter ℚ (Fin n)))
      ≅ TauCeti.spechtModule (R := ℚ) μ.conjugate) := sorry

/-- **The character form** of the sign-transpose isomorphism: `χ^{λᵗ}(σ) = sgn(σ) · χ^λ(σ)` on the
integer-valued Specht characters. -/
theorem spechtChar_conjugate {n : ℕ} (μ : n.Partition) (σ : Equiv.Perm (Fin n)) :
    TauCeti.spechtChar μ.conjugate σ = (Equiv.Perm.sign σ : ℤ) * TauCeti.spechtChar μ σ :=
  sorry

/-- **Specht self-duality**: the restriction of the invariant tabloid form to `S^λ` is nondegenerate
over `ℚ`, so `v ↦ B(v, ·)` is an equivariant linear bijection from `S^λ` onto its dual with the
contragredient action `(σ · φ)(v) = φ(σ⁻¹ v)` (James, Chapter 4 and Theorem 8.15). -/
theorem spechtModule_self_dual {n : ℕ} (μ : n.Partition) :
    ∃ f : TauCeti.spechtModule (R := ℚ) μ →ₗ[ℚ] Module.Dual ℚ (TauCeti.spechtModule (R := ℚ) μ),
      Function.Bijective f ∧
        ∀ (σ : Equiv.Perm (Fin n)) (v : TauCeti.spechtModule (R := ℚ) μ),
          f ((TauCeti.spechtModule (R := ℚ) μ).ρ σ v) = Representation.dual (TauCeti.spechtModule (R := ℚ) μ).ρ σ (f v) := sorry

/-- The representation induced from the external product of the rational Specht modules along
`S_a × S_b → S_(a+b)`, using the two projection pullbacks and native tensor and induction. -/
noncomputable def inducedSpecht {a b : ℕ} (lam : a.Partition) (mu : b.Partition) :=
  Representation.ind (Equiv.Perm.finSumPermHom a b)
    (Representation.tprod
      ((TauCeti.spechtModule (R := ℚ) lam).ρ.comp (MonoidHom.fst _ _))
      ((TauCeti.spechtModule (R := ℚ) mu).ρ.comp (MonoidHom.snd _ _)))

/-- Transposing the two inducing shapes and the output shape preserves the induced Specht
multiplicity space (James, Theorem 16.4; the sign projection formula). -/
theorem nonempty_inducedSpecht_transpose_equiv {a b : ℕ} (lam : a.Partition) (mu : b.Partition)
    (nu : (a + b).Partition) :
    Nonempty (Representation.IntertwiningMap (TauCeti.spechtModule (R := ℚ) nu).ρ (inducedSpecht lam mu)
      ≃ₗ[ℚ] Representation.IntertwiningMap (TauCeti.spechtModule (R := ℚ) nu.conjugate).ρ
        (inducedSpecht lam.conjugate mu.conjugate)) := sorry

/-- Transposing both factors of an internal Specht tensor product cancels the two sign twists. -/
theorem nonempty_kronecker_double_transpose_iso {n : ℕ} (lam mu : n.Partition) :
    Nonempty (MonoidalCategoryStruct.tensorObj
      (TauCeti.spechtModule (R := ℚ) lam.conjugate) (TauCeti.spechtModule (R := ℚ) mu.conjugate) ≅
      MonoidalCategoryStruct.tensorObj (TauCeti.spechtModule (R := ℚ) lam) (TauCeti.spechtModule (R := ℚ) mu)) := sorry

/-- Transposing one factor of an internal Specht tensor product twists the product by sign. -/
theorem nonempty_kronecker_single_transpose_iso {n : ℕ} (lam mu : n.Partition) :
    Nonempty (MonoidalCategoryStruct.tensorObj
      (TauCeti.spechtModule (R := ℚ) lam.conjugate) (TauCeti.spechtModule (R := ℚ) mu) ≅
      MonoidalCategoryStruct.tensorObj
        (MonoidalCategoryStruct.tensorObj (TauCeti.spechtModule (R := ℚ) lam) (TauCeti.spechtModule (R := ℚ) mu))
        (FDRep.ofLinearCharacter (TauCeti.signLinearCharacter ℚ (Fin n)))) := sorry

/-! ## Layer 7: Littlewood–Richardson, Murnaghan–Nakayama and the Hall form -/

/-- **The Littlewood–Richardson rule** `s_μ · s_ν = ∑_κ c^κ_{μ,ν} s_κ`, in every finite alphabet and
over every commutative semiring, where `c^κ_{μ,ν}` is the number of Tau Ceti's Littlewood–Richardson
tableaux of shape `κ / μ` and content `ν` (Macdonald I.9, (9.2); Fulton, *Young Tableaux*, §5.1,
Corollary 2). -/
theorem littlewoodRichardson (σ R : Type*) [Fintype σ] [CommSemiring R]
    {n m : ℕ} (μ : n.Partition) (ν : m.Partition) :
    TauCeti.schurPoly σ R μ * TauCeti.schurPoly σ R ν =
      ∑ κ : (n + m).Partition,
        Nat.card (TauCeti.LRTableau (YoungDiagram.ofPartition μ) (YoungDiagram.ofPartition κ)
            (YoungDiagram.ofPartition ν)) •
          TauCeti.schurPoly σ R κ := by sorry

/-- The integral finite Frobenius formula: a power-sum product expands in Schur polynomials
with the integer Specht character values as coefficients, over every commutative ring and
in every finite alphabet (Etingof et al., arXiv:0901.0827v5, Proposition 4.61,
p. 66, followed by integral descent and coefficient change). -/
theorem finiteFrobenius (σ R : Type*) [Fintype σ] [CommRing R]
    {n : ℕ} (ρ : n.Partition) :
    MvPolynomial.psumPart σ R ρ =
      ∑ lam : n.Partition, (TauCeti.spechtCharValue lam ρ : R) •
        TauCeti.schurPoly σ R lam := sorry

/-- The integral inverse Frobenius formula, with class-size weights computed in the natural
numbers before passage to the coefficient ring. It holds in every finite alphabet and over
every commutative ring, by finite Frobenius and integral row orthogonality. -/
theorem finiteFrobeniusInverse (σ R : Type*) [Fintype σ] [CommRing R]
    {n : ℕ} (lam : n.Partition) :
    (n.factorial : R) • TauCeti.schurPoly σ R lam =
      ∑ ρ : n.Partition,
        (((n.factorial / TauCeti.zPart ρ : ℕ) : R) * (TauCeti.spechtCharValue lam ρ : R)) •
          MvPolynomial.psumPart σ R ρ := sorry

/-- The cycle-type formula for the native Schur-coordinate Frobenius characteristic:
each power-sum coefficient is the class-function value divided by its centralizer order
(finite Frobenius formula and character orthogonality). -/
theorem finiteFrobeniusCharacteristic (n d : ℕ) (h : n ≤ d)
    (f : TauCeti.ClassFunction ℂ (Equiv.Perm (Fin n))) :
    (TauCeti.frobeniusCharacteristic (Fin d) n (by simpa only [Fintype.card_fin] using h) f : MvPolynomial (Fin d) ℂ) =
      ∑ ρ : n.Partition,
        (TauCeti.ClassFunction.toConjClasses f (TauCeti.partitionEquivConjClasses n ρ) /
          (TauCeti.zPart ρ : ℂ)) • MvPolynomial.psumPart (Fin d) ℂ ρ := sorry

open scoped Classical in
/-- **The Murnaghan–Nakayama rule** on cycle-type partitions: removing one part `r` from the cycle
type `ρ` of `S_{n+r}` and summing over the rim hooks `κ / μ` of size `r` with the sign
`(−1)^{height}` (Macdonald I.7, Example 5; James, Theorem 21.1). -/
theorem murnaghanNakayama {n r : ℕ} (hr : 0 < r)
    (κ ρ : (n + r).Partition) (ν : n.Partition)
    (hρ : ρ.parts = Multiset.cons r ν.parts) :
    TauCeti.spechtCharValue κ ρ =
      ∑ μ : n.Partition with (YoungDiagram.ofPartition κ).IsRimHook (YoungDiagram.ofPartition μ),
        (-1 : ℤ) ^ (YoungDiagram.ofPartition κ).rimHookHeight (YoungDiagram.ofPartition μ) *
          TauCeti.spechtCharValue μ ν := by sorry

/-- **The Hall form** on the symmetric homogeneous polynomials of degree `n` in `d` variables: the
bilinear form for which the Schur basis `TauCeti.schurPolyBasis` is orthonormal (Macdonald I.4,
(4.8)). For `d ≥ n` this is the degree-`n` part of the Hall inner product. -/
noncomputable def hallForm (d : ℕ) (R : Type*) [CommRing R] (n : ℕ) :
    LinearMap.BilinForm R (TauCeti.symmetricHomogeneousSubmodule (Fin d) R n) :=
  (TauCeti.schurPolyBasis (Fin d) R n).toDual

/-- **The power-sum normalisation of the Hall form**: for `d ≥ n`, `⟨p_μ, p_ν⟩ = δ_{μν} z_μ`
(Macdonald I.4, (4.7)). The bound `n ≤ d` is needed: in one variable `p_{(2)} = p_{(1,1)}`. -/
theorem hallForm_psumPart (d : ℕ) (R : Type*) [CommRing R] {n : ℕ} (h : n ≤ d) (μ ν : n.Partition)
    (f g : TauCeti.symmetricHomogeneousSubmodule (Fin d) R n)
    (hf : (f : MvPolynomial (Fin d) R) = MvPolynomial.psumPart (Fin d) R μ)
    (hg : (g : MvPolynomial (Fin d) R) = MvPolynomial.psumPart (Fin d) R ν) :
    hallForm d R n f g = if μ = ν then (TauCeti.zPart μ : R) else 0 := by sorry

/-- **The Frobenius characteristic is an isometry** from the class functions of `Sₙ` with the
character pairing `(1/n!) ∑_g f(g) h(g⁻¹)` to the Hall form (Macdonald I.7, (7.3)). -/
theorem hallForm_frobeniusCharacteristic (n d : ℕ) (h : n ≤ d)
    (f g : TauCeti.ClassFunction ℂ (Equiv.Perm (Fin n))) :
    hallForm d ℂ n (TauCeti.frobeniusCharacteristic (Fin d) n (by simpa only [Fintype.card_fin] using h) f) (TauCeti.frobeniusCharacteristic (Fin d) n (by simpa only [Fintype.card_fin] using h) g)
      = TauCeti.ClassFunction.characterPairing f g := by sorry

/-- Newton's integral trace recurrence for the coefficients of `det(1-tA)`, over any
commutative ring and in every positive degree (Macdonald I.2, (2.11′), specialized to matrices). -/
theorem matrixTraceNewton {R : Type*} [CommRing R] {d : ℕ}
    (A : Matrix (Fin d) (Fin d) R) (r : ℕ) (hr : 0 < r) :
    (r : R) * A.charpolyRev.coeff r =
      -(∑ j ∈ Finset.range r,
        A.charpolyRev.coeff (r - (j + 1)) * Matrix.trace (A ^ (j + 1))) := sorry

/-- In degree `r ≤ d`, all partition-indexed power-sum products are a rational basis of the
symmetric homogeneous polynomials in `d` variables (Macdonald I.2, (2.12)). -/
theorem finitePowerSumBasis (d r : ℕ) (h : r ≤ d) :
    LinearIndependent ℚ (fun mu : r.Partition => MvPolynomial.psumPart (Fin d) ℚ mu) ∧
      Submodule.span ℚ (Set.range fun mu : r.Partition => MvPolynomial.psumPart (Fin d) ℚ mu) =
        TauCeti.symmetricHomogeneousSubmodule (Fin d) ℚ r := sorry

/-- **The Littlewood–Richardson rule in the stable ring** `Λ_R = TauCeti.SymmetricFunction R`:
`s_μ s_ν = ∑_{κ ⊢ n+m} c^κ_{μ,ν} s_κ`, where `s_λ` is the stable Schur function and `c^κ_{μ,ν}` is
the number of Tau Ceti's Littlewood–Richardson tableaux of shape `κ / μ` and content `ν`. -/
theorem stableLittlewoodRichardson (R : Type*) [CommRing R] {n m : ℕ}
    (μ : n.Partition) (ν : m.Partition) :
    (DirectSum.of (fun k => TauCeti.stableSymmetricSubmodule R k) n (TauCeti.stableSchur R μ) *
        DirectSum.of (fun k => TauCeti.stableSymmetricSubmodule R k) m (TauCeti.stableSchur R ν) :
        TauCeti.SymmetricFunction R) =
      ∑ κ : (n + m).Partition,
        Nat.card (TauCeti.LRTableau (YoungDiagram.ofPartition μ) (YoungDiagram.ofPartition κ)
            (YoungDiagram.ofPartition ν)) •
          DirectSum.of (fun k => TauCeti.stableSymmetricSubmodule R k) (n + m)
            (TauCeti.stableSchur R κ) := by
  sorry

/-! ## Layer 8: Schur–Weyl duality -/

/-- **Schur–Weyl duality**: `(ℂᵈ)^{⊗n} ≅ ⊕_{λ ⊢ n, ℓ(λ) ≤ d} S^λ ⊗ 𝕊^λ(ℂᵈ)` as an
`Sₙ × GLₔ`-representation. The equivariance is the theorem: the isomorphism intertwines the native
permutation action with the summand-wise complex Specht actions and the native diagonal
`GLₔ`-action with the summand-wise Schur-functor actions (Fulton–Harris, Theorem 6.3;
Goodman–Wallach, §9.1.1). -/
theorem schurWeylDecomposition (d n : ℕ) :
    ∃ e : (⨂[ℂ] (_ : Fin n), (Fin d → ℂ)) ≃ₗ[ℂ]
        DirectSum {μ : n.Partition // μ.parts.card ≤ d}
          (fun μ => TensorProduct ℂ (TauCeti.spechtModuleℂ μ.1)
            (TauCeti.schurFunctor d (YoungDiagram.ofPartition μ.1))),
      (∀ σ : Equiv.Perm (Fin n),
        e.toLinearMap ∘ₗ (TauCeti.permTensorAction ℂ d n σ)
          = DirectSum.lmap
              (fun μ : {μ : n.Partition // μ.parts.card ≤ d} =>
                TensorProduct.map ((TauCeti.spechtModuleℂ μ.1).ρ σ)
                  (LinearMap.id : (TauCeti.schurFunctor d (YoungDiagram.ofPartition μ.1)) →ₗ[ℂ]
                    (TauCeti.schurFunctor d (YoungDiagram.ofPartition μ.1))))
            ∘ₗ e.toLinearMap) ∧
      ∀ g : GL (Fin d) ℂ,
        e.toLinearMap ∘ₗ (TauCeti.tensorPowerRep ℂ d n g)
          = DirectSum.lmap
              (fun μ : {μ : n.Partition // μ.parts.card ≤ d} =>
                TensorProduct.map
                  (LinearMap.id : (TauCeti.spechtModuleℂ μ.1) →ₗ[ℂ] (TauCeti.spechtModuleℂ μ.1))
                  ((TauCeti.schurFunctor d (YoungDiagram.ofPartition μ.1)).ρ g))
            ∘ₗ e.toLinearMap := sorry

/-- The balancing relations in the tensor power tensored with a complex Specht module.
The tensor power is a right symmetric-group module via the inverse permutation action;
linearity makes these group-element relations generate all group-algebra relations. -/
noncomputable def balancedSchurRelations (d n : ℕ) (mu : n.Partition) :
    Submodule ℂ ((⨂[ℂ] (_ : Fin n), (Fin d → ℂ)) ⊗[ℂ] (TauCeti.spechtModuleℂ mu)) :=
  Submodule.span ℂ {x | ∃ (v : ⨂[ℂ] (_ : Fin n), (Fin d → ℂ))
    (s : TauCeti.spechtModuleℂ mu) (g : Equiv.Perm (Fin n)),
    x = (TauCeti.permTensorAction ℂ d n g⁻¹ v) ⊗ₜ[ℂ] s -
      v ⊗ₜ[ℂ] ((TauCeti.spechtModuleℂ mu).ρ g s)}

/-- The balanced tensor of the right tensor power with the left Specht module is the Schur
functor, as a general-linear-group representation (Fulton–Harris, §6.1). The surjection and
exact kernel specify the full quotient equivalence, including shapes with more than `d` rows. -/
theorem balancedSchurPresentation (d n : ℕ) (mu : n.Partition) :
    ∃ f : ((⨂[ℂ] (_ : Fin n), (Fin d → ℂ)) ⊗[ℂ] (TauCeti.spechtModuleℂ mu)) →ₗ[ℂ]
        TauCeti.schurFunctor d (YoungDiagram.ofPartition mu),
      Function.Surjective f ∧ LinearMap.ker f = balancedSchurRelations d n mu ∧
      ∀ (g : GL (Fin d) ℂ) (v : ⨂[ℂ] (_ : Fin n), (Fin d → ℂ))
        (s : TauCeti.spechtModuleℂ mu),
      f ((TauCeti.tensorPowerRep ℂ d n g v) ⊗ₜ[ℂ] s) =
        (TauCeti.schurFunctor d (YoungDiagram.ofPartition mu)).ρ g (f (v ⊗ₜ[ℂ] s)) := sorry

/-! ## Layer 9: orthogonal Schur–Weyl duality and harmonic tensors -/

/-- The native diagonal action of the bilinear orthogonal group over a commutative ring on
the tensor power of its standard coordinate module; the form is the dot product. -/
noncomputable abbrev orthAction (R : Type*) [CommRing R] (n k : ℕ) :
    Representation R (Matrix.orthogonalGroup (Fin n) R) (⨂[R] (_ : Fin k), (Fin n → R)) :=
  (TauCeti.stdOrthogonalRep R n).tensorPower k

/-- The Brauer generators over a commutative ring: permutations of slots and cup-caps on
distinct slots. Their generated algebra is the image of the orthogonal Brauer action. -/
noncomputable def brauerGenerators (R : Type*) [CommRing R] (n k : ℕ) :
    Set (Module.End R (⨂[R] (_ : Fin k), (Fin n → R))) :=
  Set.range (TauCeti.permTensorAction R n k) ∪
    {f | ∃ a b : Fin k, a ≠ b ∧ f = TauCeti.orthogonalCupCapAt R n k a b}

/-- The orthogonal tensor FFT: over an infinite field of characteristic different from two,
the commutant of the full orthogonal group is generated by permutations and cup-caps in every
dimension (Doty–Hu, Theorem 1.2(b), with change of form and descent to the dot product). -/
theorem orthogonal_centralizer_eq_adjoin_brauerGenerators
    (K : Type*) [Field K] [Infinite K] [NeZero (2 : K)] (n k : ℕ) :
    Subalgebra.centralizer K
      (Set.range fun g : Matrix.orthogonalGroup (Fin n) K => orthAction K n k g)
      = Algebra.adjoin K (brauerGenerators K n k) := sorry

/-- **The reverse centralizer**: the centralizer of the Brauer image is the algebra generated by the
image of `O_n`, the double-centralizer form of orthogonal Schur–Weyl duality (Goodman–Wallach,
§10.1.1). -/
theorem centralizer_adjoin_brauerGenerators_eq_adjoin_orthAction (n k : ℕ) :
    Subalgebra.centralizer ℂ (Algebra.adjoin ℂ (brauerGenerators ℂ n k) : Set _)
      = Algebra.adjoin ℂ (Set.range fun g : Matrix.orthogonalGroup (Fin n) ℂ => orthAction ℂ n k g) :=
  sorry

/-- **Coefficient change of the Brauer algebra**: apply a ring homomorphism `f : R →+* S` to the
coefficients in the diagram basis, landing in the Brauer algebra at the loop value `f δ`. -/
noncomputable def BrauerAlgebra.mapCoeff {R S : Type*} [CommSemiring R] [CommSemiring S]
    (f : R →+* S) {δ : R} {k : ℕ} (x : TauCeti.BrauerAlgebra R δ k) :
    TauCeti.BrauerAlgebra S (f δ) k :=
  TauCeti.BrauerAlgebra.ofCoeff (x.coeff.mapRange f f.map_zero)

/-- The coefficient change is multiplicative: the loop rule commutes with `f` because
`f (δ ^ c) = (f δ) ^ c`. -/
theorem BrauerAlgebra.mapCoeff_mul {R S : Type*} [CommSemiring R] [CommSemiring S]
    (f : R →+* S) {δ : R} {k : ℕ} (x y : TauCeti.BrauerAlgebra R δ k) :
    BrauerAlgebra.mapCoeff f (x * y) = BrauerAlgebra.mapCoeff f x * BrauerAlgebra.mapCoeff f y :=
  sorry

/-- The coefficient change is unital. -/
theorem BrauerAlgebra.mapCoeff_one {R S : Type*} [CommSemiring R] [CommSemiring S]
    (f : R →+* S) {δ : R} {k : ℕ} :
    BrauerAlgebra.mapCoeff f (1 : TauCeti.BrauerAlgebra R δ k) = 1 := sorry

/-- **Scalar extension of the Brauer algebra**: `S ⊗_R B_k(δ) ≅ B_k(algebraMap R S δ)` as
`S`-algebras, sending `1 ⊗ D` to `D` (Doty–Hu, §1, p. 2). -/
theorem exists_brauerAlgebra_baseChange_algEquiv (R S : Type*) [CommRing R] [CommRing S]
    [Algebra R S] (δ : R) (k : ℕ) :
    ∃ e : TensorProduct R S (TauCeti.BrauerAlgebra R δ k) ≃ₐ[S]
        TauCeti.BrauerAlgebra S (algebraMap R S δ) k,
      ∀ D : TauCeti.BrauerDiagram k,
        e ((1 : S) ⊗ₜ[R] TauCeti.BrauerAlgebra.of D) = TauCeti.BrauerAlgebra.of D := sorry

/-- The algebra generated by the permutations and all cup-caps on distinct slots is the image of
the orthogonal Brauer action (`TauCeti.range_brauerActionOrth_eq_adjoin` uses a single
cup-cap). -/
theorem adjoin_brauerGenerators_eq_range_brauerActionOrth (R : Type*) [CommRing R] (n k : ℕ) :
    Algebra.adjoin R (brauerGenerators R n k) = (TauCeti.brauerActionOrth R n k).range := sorry

/-- **The symplectic tensor FFT**: over every infinite field, the commutant of the symplectic group
on `((Fin l ⊕ Fin l) → K)^{⊗k}` is the image of the Brauer algebra `B_k(−2l)` (Doty–Hu,
Theorem 1.2(b), odd characteristic; Dipper–Doty–Hu, Theorem 1.4, every infinite field). -/
theorem symplectic_centralizer_eq_range_brauerActionSymp
    (K : Type*) [Field K] [Infinite K] (l k : ℕ) :
    Subalgebra.centralizer K (Set.range ((TauCeti.stdSymplecticRep K l).tensorPower k))
      = (TauCeti.brauerActionSymp K l k).range := sorry

/-- **Semisimplicity of `B_k(δ)` at large integer loop values**: over `ℂ`, `B_k(δ)` is semisimple for
every integer `δ` with `2k − 2 ≤ |δ|` (from Rui 2005, Theorem 1.2). -/
theorem brauerAlgebra_isSemisimpleRing_of_two_mul_sub_two_le_natAbs (k : ℕ) (δ : ℤ)
    (h : 2 * k - 2 ≤ δ.natAbs) : IsSemisimpleRing (TauCeti.BrauerAlgebra ℂ (δ : ℂ) k) := sorry

/-- **`B₃(−2)` is not semisimple**: its `j = 1` cell Gram matrix
`[[−2, 1, 1], [1, −2, 1], [1, 1, −2]]` is singular. Its image on `(ℂ²)^{⊗3}` is semisimple. -/
theorem not_isSemisimpleRing_brauerAlgebra_three_neg_two :
    ¬ IsSemisimpleRing (TauCeti.BrauerAlgebra ℂ (-2 : ℂ) 3) := sorry

/-- **The harmonic (traceless) tensors** `H^k ⊆ V^{⊗k}`: the common kernel of the contractions of two
distinct slots against the dot product. The cup is injective for `n ≥ 1`, so the kernel of the
cup-cap `e_{ab}` is the kernel of the contraction at `(a, b)`; for `n = 0` every positive tensor power is zero, while the empty tensor power is `ℂ`.
For `k ≤ 1` the intersection is empty and `H^k = V^{⊗k}`. -/
noncomputable def harmonicTensors (n k : ℕ) : Submodule ℂ (⨂[ℂ] (_ : Fin k), (Fin n → ℂ)) :=
  ⨅ (a : Fin k) (b : Fin k) (_ : a ≠ b), LinearMap.ker (TauCeti.orthogonalCupCapAt ℂ n k a b)

/-- The harmonic tensors are stable under `O_n`. -/
theorem harmonicTensors_orthAction_mem (n k : ℕ) (g : Matrix.orthogonalGroup (Fin n) ℂ)
    {v : ⨂[ℂ] (_ : Fin k), (Fin n → ℂ)} (hv : v ∈ harmonicTensors n k) :
    orthAction ℂ n k g v ∈ harmonicTensors n k := sorry

/-- The harmonic tensors are stable under the permutation action of `S_k`. -/
theorem harmonicTensors_permTensorAction_mem (n k : ℕ) (σ : Equiv.Perm (Fin k))
    {v : ⨂[ℂ] (_ : Fin k), (Fin n → ℂ)} (hv : v ∈ harmonicTensors n k) :
    TauCeti.permTensorAction ℂ n k σ v ∈ harmonicTensors n k := sorry

/-- **The orthogonal shape space** `E_λ ⊆ V^{⊗|λ|}` of a partition `λ` and a `λ`-tableau `t`: the
image of the Young symmetrizer `c_t` acting through the permutation action, intersected with the
harmonic tensors (Goodman–Wallach, §10.2.1). Another tableau gives an `O_n`-isomorphic space. -/
noncomputable def orthShapeSpace (n : ℕ) {q : ℕ} (lam : q.Partition)
    (t : TauCeti.YoungTableau (YoungDiagram.ofPartition lam)) :
    Submodule ℂ (⨂[ℂ] (_ : Fin (YoungDiagram.ofPartition lam).card), (Fin n → ℂ)) :=
  LinearMap.range ((TauCeti.permTensorAction ℂ n (YoungDiagram.ofPartition lam).card).asAlgebraHom
      (TauCeti.YoungTableau.youngSymmetrizerOver ℂ t)) ⊓
    harmonicTensors n (YoungDiagram.ofPartition lam).card

/-- **The orthogonal admissibility condition**: the first two columns of `λ` together have at most
`n` cells, `λᵗ₁ + λᵗ₂ ≤ n`. -/
def OrthAdmissible {q : ℕ} (n : ℕ) (lam : q.Partition) : Prop :=
  (YoungDiagram.ofPartition lam).colLen 0 + (YoungDiagram.ofPartition lam).colLen 1 ≤ n

/-- The shape space is stable under `O_n`. -/
theorem orthShapeSpace_orthAction_mem (n : ℕ) {q : ℕ} (lam : q.Partition)
    (t : TauCeti.YoungTableau (YoungDiagram.ofPartition lam)) (g : Matrix.orthogonalGroup (Fin n) ℂ)
    {v : ⨂[ℂ] (_ : Fin (YoungDiagram.ofPartition lam).card), (Fin n → ℂ)}
    (hv : v ∈ orthShapeSpace n lam t) :
    orthAction ℂ n (YoungDiagram.ofPartition lam).card g v ∈ orthShapeSpace n lam t := sorry

/-- **Nonvanishing of `E_λ`**: the shape space is nonzero exactly when `λᵗ₁ + λᵗ₂ ≤ n`
(Goodman–Wallach, §§10.2.4–10.2.5, pp. 442, 446; dimension zero is direct). -/
theorem orthShapeSpace_ne_bot_iff (n : ℕ) {q : ℕ} (lam : q.Partition)
    (t : TauCeti.YoungTableau (YoungDiagram.ofPartition lam)) :
    orthShapeSpace n lam t ≠ ⊥ ↔ OrthAdmissible n lam := sorry

/-- **Irreducibility of `E_λ`** for admissible `λ`: every `O_n`-stable subspace of `E_λ` is `0` or
`E_λ` (Goodman–Wallach, §§10.2.4–10.2.5, pp. 442, 446; dimension zero is direct). -/
theorem orthShapeSpace_irreducible (n : ℕ) {q : ℕ} (lam : q.Partition)
    (t : TauCeti.YoungTableau (YoungDiagram.ofPartition lam)) (hlam : OrthAdmissible n lam)
    (W : Submodule ℂ (⨂[ℂ] (_ : Fin (YoungDiagram.ofPartition lam).card), (Fin n → ℂ)))
    (hW : ∀ g : Matrix.orthogonalGroup (Fin n) ℂ, W.map (orthAction ℂ n (YoungDiagram.ofPartition lam).card g) ≤ W)
    (hWE : W ≤ orthShapeSpace n lam t) :
    W = ⊥ ∨ W = orthShapeSpace n lam t := sorry

/-- **The harmonic decomposition** `H^q ≅ ⊕_{λ ⊢ q admissible} E_λ ⊗ S^λ` as an
`O_n × S_q`-representation, for any choice of a `λ`-tableau for each `λ` (Goodman–Wallach,
§§10.2.4–10.2.5, pp. 442, 446; dimension zero is direct). The `O_n`-action on `E_λ` and on `H^q` is the restriction of `orthAction`
(stable by `orthShapeSpace_orthAction_mem` and `harmonicTensors_orthAction_mem`), the `S_q`-action on
`H^q` the restriction of the permutation action, and on `S^λ` the complex Specht action. -/
theorem harmonicTensors_decomposition (n q : ℕ)
    (t : ∀ lam : q.Partition, TauCeti.YoungTableau (YoungDiagram.ofPartition lam)) :
    ∃ e : harmonicTensors n q ≃ₗ[ℂ]
        DirectSum {lam : q.Partition // OrthAdmissible n lam}
          (fun lam => TensorProduct ℂ (orthShapeSpace n lam.1 (t lam.1)) (TauCeti.spechtModuleℂ lam.1)),
      (∀ g : Matrix.orthogonalGroup (Fin n) ℂ,
        e.toLinearMap ∘ₗ
            (orthAction ℂ n q g).restrict (fun _ hv => harmonicTensors_orthAction_mem n q g hv)
          = DirectSum.lmap
              (fun lam : {lam : q.Partition // OrthAdmissible n lam} =>
                TensorProduct.map
                  ((orthAction ℂ n (YoungDiagram.ofPartition lam.1).card g).restrict
                    (fun _ hv => orthShapeSpace_orthAction_mem n lam.1 (t lam.1) g hv))
                  LinearMap.id)
            ∘ₗ e.toLinearMap) ∧
      ∀ σ : Equiv.Perm (Fin q),
        e.toLinearMap ∘ₗ
            (TauCeti.permTensorAction ℂ n q σ).restrict
              (fun _ hv => harmonicTensors_permTensorAction_mem n q σ hv)
          = DirectSum.lmap
              (fun lam : {lam : q.Partition // OrthAdmissible n lam} =>
                TensorProduct.map LinearMap.id ((TauCeti.spechtModuleℂ lam.1).ρ σ))
            ∘ₗ e.toLinearMap := sorry

/-! ## Layer 10: invariants of matrices under simultaneous conjugation -/

section MatrixInvariants

universe u

/-- The coordinate ring `K[M_n^m]` of `m`-tuples of `n × n` matrices: the variable `(i, a, b)` is
the `(a, b)` entry of the `i`-th matrix. -/
abbrev TupleCoord (K : Type*) [CommRing K] (m n : ℕ) := MvPolynomial (Fin m × Fin n × Fin n) K

/-- The generic `m`-tuple of `n × n` matrices over `K[M_n^m]`. -/
noncomputable def genericTuple (K : Type*) [CommRing K] (m n : ℕ) (i : Fin m) :
    Matrix (Fin n) (Fin n) (TupleCoord K m n) :=
  Matrix.of fun a b => MvPolynomial.X (i, a, b)

/-- Evaluation of a coordinate function at an `S`-valued tuple of matrices. -/
noncomputable def evalTuple {K S : Type*} [CommRing K] [CommRing S] [Algebra K S] {m n : ℕ}
    (A : Fin m → Matrix (Fin n) (Fin n) S) : TupleCoord K m n →ₐ[K] S :=
  MvPolynomial.aeval fun p => A p.1 p.2.1 p.2.2

/-- Simultaneous conjugation by `g` on coordinate functions: `f ↦ (X ↦ f(g X g⁻¹))`, the action of
`g⁻¹` for the convention `(g · f)(X) = f(g⁻¹ X g)`; the fixed subalgebras are the same. -/
noncomputable def conjSubst {K : Type*} [CommRing K] {m n : ℕ} (g : GL (Fin n) K) :
    TupleCoord K m n →ₐ[K] TupleCoord K m n :=
  evalTuple fun i => (g : Matrix (Fin n) (Fin n) K).map (algebraMap K (TupleCoord K m n)) *
    genericTuple K m n i * ((g⁻¹ : GL (Fin n) K) : Matrix (Fin n) (Fin n) K).map
      (algebraMap K (TupleCoord K m n))

/-- The functions fixed by simultaneous conjugation by every element of `GL_n(K)`. -/
noncomputable def matrixInvariants (K : Type*) [CommRing K] (m n : ℕ) :
    Subalgebra K (TupleCoord K m n) :=
  ⨅ g : GL (Fin n) K, AlgHom.equalizer (conjSubst g) (AlgHom.id K _)

/-- The functions fixed by simultaneous conjugation by every element of `SL_n(K)`. -/
noncomputable def slMatrixInvariants (K : Type*) [CommRing K] (m n : ℕ) :
    Subalgebra K (TupleCoord K m n) :=
  ⨅ g : Matrix.SpecialLinearGroup (Fin n) K,
    AlgHom.equalizer (conjSubst (Matrix.SpecialLinearGroup.toGL g)) (AlgHom.id K _)

/-- The trace of the word `w` in the generic matrices. -/
noncomputable def wordTrace (K : Type*) [CommRing K] (m n : ℕ) (w : FreeMonoid (Fin m)) :
    TupleCoord K m n :=
  Matrix.trace (FreeMonoid.lift (genericTuple K m n) w)

/-- **The first fundamental theorem for matrices** (Procesi 1976; Razmyslov 1974): over a field
of characteristic zero, the functions on `m`-tuples of `n × n` matrices invariant under
simultaneous conjugation are generated by the traces of words in the generic matrices. -/
theorem matrixInvariants_eq_adjoin_wordTrace (K : Type*) [Field K] [CharZero K] (m n : ℕ) :
    matrixInvariants K m n = Algebra.adjoin K (Set.range (wordTrace K m n)) := sorry

/-- Over an infinite field, `SL_n` and `GL_n` have the same invariants on matrix tuples. -/
theorem slMatrixInvariants_eq (K : Type*) [Field K] [Infinite K] (m n : ℕ) :
    slMatrixInvariants K m n = matrixInvariants K m n := sorry

/-- `i` is the least element of its `σ`-cycle. -/
def IsCycleMin {N : ℕ} (σ : Equiv.Perm (Fin N)) (i : Fin N) : Prop :=
  ∀ j, σ.SameCycle i j → i ≤ j

instance {N : ℕ} (σ : Equiv.Perm (Fin N)) : DecidablePred (IsCycleMin σ) := fun _ => by
  unfold IsCycleMin; infer_instance

/-- The product `w i * w (σ i) * w (σ² i) * ⋯` along the `σ`-cycle of `i`. -/
noncomputable def cycleWord {M : Type*} [Monoid M] {N : ℕ} (σ : Equiv.Perm (Fin N))
    (w : Fin N → M) (i : Fin N) : M :=
  ((List.range (Function.minimalPeriod σ i)).map fun r => w ((σ ^ r) i)).prod

/-- The multilinear trace function `tr_σ(X₁, …, X_N)`: the product over the cycles
`(i, σ i, σ² i, …)` of `σ` of `tr(X_i X_{σ i} X_{σ² i} ⋯)`. -/
noncomputable def cycleTrace {R : Type*} [CommRing R] {n N : ℕ} (σ : Equiv.Perm (Fin N))
    (X : Fin N → Matrix (Fin n) (Fin n) R) : R :=
  ∏ i ∈ Finset.univ.filter (IsCycleMin σ), Matrix.trace (cycleWord σ X i)

/-- **Multilinear invariants are traces of permutations**: `tr_σ(X)` is the trace of
`σ⁻¹ ∘ (X₁ ⊗ ⋯ ⊗ X_N)` on `(Rⁿ)^{⊗N}`, with `σ` acting through `TauCeti.permTensorAction`. -/
theorem trace_permTensorAction_comp_map {R : Type*} [CommRing R] {n N : ℕ}
    (σ : Equiv.Perm (Fin N)) (X : Fin N → Matrix (Fin n) (Fin n) R) :
    LinearMap.trace R _ (TauCeti.permTensorAction R n N σ⁻¹ ∘ₗ
        PiTensorProduct.map fun j => Matrix.toLin' (X j)) = cycleTrace σ X := sorry

/-- The antisymmetrizer of the first `n + 1` letters in `K[S_N]`. -/
noncomputable def firstAntisymmetrizer (K : Type*) [CommRing K] {n N : ℕ} (h : n + 1 ≤ N) :
    MonoidAlgebra K (Equiv.Perm (Fin N)) :=
  ∑ τ : Equiv.Perm (Fin (n + 1)),
    (((Equiv.Perm.sign τ : ℤˣ) : ℤ) : K) • MonoidAlgebra.single (τ.viaEmbedding (Fin.castLEEmb h)) 1

/-- **The kernel of `K[S_N] → End((Kⁿ)^{⊗N})`** in characteristic zero, for `N > n`: the
two-sided ideal generated by the antisymmetrizer of `n + 1` letters, the sum of the isotypic
components of the shapes with more than `n` rows. -/
theorem ker_permTensorActionAlgHom (K : Type*) [Field K] [CharZero K] {n N : ℕ}
    (h : n + 1 ≤ N) :
    LinearMap.ker (TauCeti.permTensorActionAlgHom K n N).toLinearMap =
      Submodule.span K {x | ∃ a b, x = a * firstAntisymmetrizer K h * b} := sorry

/-- **Mixed tensors**: over an infinite field there is no nonzero `GL_n`-equivariant map
`(Kⁿ)^{⊗p} → (Kⁿ)^{⊗q}` for `p ≠ q`. -/
theorem intertwiningMap_tensorPowerRep_eq_zero (K : Type*) [Field K] [Infinite K] (n : ℕ)
    {p q : ℕ} (hpq : p ≠ q)
    (f : Representation.IntertwiningMap (TauCeti.tensorPowerRep K n p)
      (TauCeti.tensorPowerRep K n q)) :
    f.toLinearMap = 0 := sorry

/-- The polynomial ring on trace symbols `t_w`, one for each word `w`, maps onto the invariants. -/
noncomputable def traceSymbolMap (K : Type*) [CommRing K] (m n : ℕ) :
    MvPolynomial (FreeMonoid (Fin m)) K →ₐ[K] TupleCoord K m n :=
  MvPolynomial.aeval (wordTrace K m n)

/-- The fundamental trace identity in `n + 1` words:
`∑_{σ ∈ S_{n+1}} sgn(σ) ∏_{cycles} t_{w_i w_{σ i} ⋯}`. -/
noncomputable def fundamentalTraceIdentity (K : Type*) [CommRing K] (m n : ℕ)
    (w : Fin (n + 1) → FreeMonoid (Fin m)) : MvPolynomial (FreeMonoid (Fin m)) K :=
  ∑ σ : Equiv.Perm (Fin (n + 1)), (((Equiv.Perm.sign σ : ℤˣ) : ℤ) : K) •
    ∏ i ∈ Finset.univ.filter (IsCycleMin σ), MvPolynomial.X (cycleWord σ w i)

/-- The relations: `t_1 = n`, cyclicity `t_{uv} = t_{vu}`, and the fundamental trace identities. -/
noncomputable def traceRelations (K : Type*) [CommRing K] (m n : ℕ) :
    Ideal (MvPolynomial (FreeMonoid (Fin m)) K) :=
  Ideal.span ({MvPolynomial.X 1 - MvPolynomial.C (n : K)} ∪
    Set.range (fun p : FreeMonoid (Fin m) × FreeMonoid (Fin m) =>
      MvPolynomial.X (p.1 * p.2) - MvPolynomial.X (p.2 * p.1)) ∪
    Set.range (fundamentalTraceIdentity K m n))

/-- **The second fundamental theorem for matrices** (Procesi 1976; Razmyslov 1974): in
characteristic zero every relation among traces of words follows from `t_1 = n`, cyclicity and
the fundamental trace identity. -/
theorem ker_traceSymbolMap (K : Type*) [Field K] [CharZero K] (m n : ℕ) :
    RingHom.ker (traceSymbolMap K m n) = traceRelations K m n := sorry

/-- Invariance of a coordinate function under the group scheme `GL_n` acting by simultaneous
conjugation, tested on points with values in every `R`-algebra `S` in the universe of `R`. -/
def IsSchemeConjInvariant {R : Type u} [CommRing R] {m n : ℕ} (f : TupleCoord R m n) : Prop :=
  ∀ (S : Type u) [CommRing S] [Algebra R S] (P : GL (Fin n) S)
    (A : Fin m → Matrix (Fin n) (Fin n) S),
    evalTuple (fun i => (P : Matrix (Fin n) (Fin n) S) * A i *
      ((P⁻¹ : GL (Fin n) S) : Matrix (Fin n) (Fin n) S)) f = evalTuple A f

/-- The scheme invariants `R[M_n^m]^{GL_n}`. -/
noncomputable def schemeMatrixInvariants (R : Type u) [CommRing R] (m n : ℕ) :
    Subalgebra R (TupleCoord R m n) where
  carrier := {f | IsSchemeConjInvariant f}
  mul_mem' := by
    intro a b ha hb S _ _ P A
    simp only [map_mul, ha S P A, hb S P A]
  add_mem' := by
    intro a b ha hb S _ _ P A
    simp only [map_add, ha S P A, hb S P A]
  algebraMap_mem' := by
    intro r S _ _ P A
    simp only [AlgHom.commutes]

/-- Invariance of a coordinate function on the closed subscheme `SL_n^m`, tested on tuples of
determinant-one matrices. -/
def IsSLTupleConjInvariant {R : Type u} [CommRing R] {m n : ℕ} (f : TupleCoord R m n) : Prop :=
  ∀ (S : Type u) [CommRing S] [Algebra R S] (P : GL (Fin n) S)
    (A : Fin m → Matrix (Fin n) (Fin n) S), (∀ i, (A i).det = 1) →
    evalTuple (fun i => (P : Matrix (Fin n) (Fin n) S) * A i *
      ((P⁻¹ : GL (Fin n) S) : Matrix (Fin n) (Fin n) S)) f = evalTuple A f

/-- The ideal of `SL_n^m` in `R[M_n^m]`. -/
noncomputable def detOneIdeal (R : Type*) [CommRing R] (m n : ℕ) : Ideal (TupleCoord R m n) :=
  Ideal.span (Set.range fun i => (genericTuple R m n i).det - 1)

/-- **Invariants of `SL_n^m` in characteristic zero** (Procesi 1976): every
function on `SL_n^m` invariant under simultaneous conjugation by `GL_n`
agrees on `SL_n^m` with a polynomial in the traces of words in the generic matrices. -/
theorem exists_wordTrace_of_isSLTupleConjInvariant (K : Type u) [Field K] [CharZero K] (m n : ℕ)
    (f : TupleCoord K m n) (hf : IsSLTupleConjInvariant f) :
    ∃ p ∈ Algebra.adjoin K (Set.range (wordTrace K m n)), f - p ∈ detOneIdeal K m n := sorry

/-- **Integral invariants of `2 × 2` matrices** (Procesi 1984; Donkin 1992;
Domokos–Kuzmin–Zubkov 2002): over every commutative ring, the scheme invariants of `m`-tuples of
`2 × 2` matrices are generated by the traces of words and the determinants. -/
theorem schemeMatrixInvariants_fin_two (R : Type u) [CommRing R] (m : ℕ) :
    schemeMatrixInvariants R m 2 = Algebra.adjoin R
      (Set.range (wordTrace R m 2) ∪ Set.range fun i => (genericTuple R m 2 i).det) := sorry

/-- The five rank-two generators `tr A, tr B, det A, det B, tr AB`. -/
noncomputable def rankTwoGenerators (R : Type*) [CommRing R] : Fin 5 → TupleCoord R 2 2 :=
  ![(genericTuple R 2 2 0).trace, (genericTuple R 2 2 1).trace, (genericTuple R 2 2 0).det,
    (genericTuple R 2 2 1).det, (genericTuple R 2 2 0 * genericTuple R 2 2 1).trace]

/-- **Pairs of `2 × 2` matrices over every ring**: `R[M_2²]^{GL_2}` is the polynomial ring on
`tr A, tr B, det A, det B, tr AB`. -/
theorem schemeMatrixInvariants_two_two (R : Type u) [CommRing R] :
    schemeMatrixInvariants R 2 2 = Algebra.adjoin R (Set.range (rankTwoGenerators R)) ∧
      AlgebraicIndependent R (rankTwoGenerators R) := sorry

/-- **Restriction to `SL_n^m` is surjective on invariants, over every ring** (§10.8 item 4, through
Donkin's good filtration of `k[M_n^m]`): every function on `SL_n^m` invariant under simultaneous
conjugation by the group scheme `GL_n` agrees on `SL_n^m` with a `GL_n`-scheme invariant of
`m`-tuples of `n × n` matrices. -/
theorem exists_schemeMatrixInvariants_of_isSLTupleConjInvariant (R : Type u) [CommRing R]
    (m n : ℕ) (f : TupleCoord R m n) (hf : IsSLTupleConjInvariant f) :
    ∃ g ∈ schemeMatrixInvariants R m n, f - g ∈ detOneIdeal R m n := sorry

/-- **The Nagata–Higman theorem with Razmyslov's bound** (§10.7): over a field of characteristic
zero, if `x ^ n = 0` for every element `x` of a non-unital subalgebra `B`, then every product of
`n²` elements of `B` vanishes. Every non-unital `K`-algebra is a non-unital subalgebra of its
unitization, so this is the theorem for all non-unital algebras (Drensky 2007, Theorem 2.6 and the
discussion after Theorem 2.7). -/
theorem nagataHigman_sq (K : Type*) [Field K] [CharZero K] {A : Type*} [Ring A] [Algebra K A]
    (B : NonUnitalSubalgebra K A) (n : ℕ) (h : ∀ x ∈ B, x ^ n = 0)
    (x : Fin (n ^ 2) → A) (hx : ∀ i, x i ∈ B) : (List.ofFn x).prod = 0 := sorry

/-- **The Razmyslov bound** (§10.7): in characteristic zero the invariants of `m`-tuples of
`n × n` matrices are generated by the traces of words of length at most `n²`. -/
theorem matrixInvariants_eq_adjoin_wordTrace_length_le (K : Type*) [Field K] [CharZero K]
    (m n : ℕ) :
    matrixInvariants K m n =
      Algebra.adjoin K (wordTrace K m n '' {w | w.toList.length ≤ n ^ 2}) := sorry

/-- **`2 × 2` matrices in characteristic zero** (Sibirskii; §10.7 with `N(2) = 3`): traces of words
of length at most three generate. -/
theorem matrixInvariants_two_eq_adjoin_wordTrace_length_le_three (K : Type*) [Field K]
    [CharZero K] (m : ℕ) :
    matrixInvariants K m 2 = Algebra.adjoin K (wordTrace K m 2 '' {w | w.toList.length ≤ 3}) := sorry

/-- The characteristic coefficient `σ_j(Y)`, with `det(t + Y) = ∑_j t^(n - j) σ_j(Y)`: so
`σ_0 = 1`, `σ_1 = tr` and `σ_n = det`. -/
noncomputable def charCoeff {S : Type*} [CommRing S] {n : ℕ} (Y : Matrix (Fin n) (Fin n) S)
    (j : ℕ) : S :=
  (-1) ^ j * Y.charpoly.coeff (n - j)

/-- The characteristic coefficient `σ_j(w)` of the word `w` in the generic matrices. -/
noncomputable def charCoeffWord (R : Type*) [CommRing R] (m n : ℕ) (j : ℕ)
    (w : FreeMonoid (Fin m)) : TupleCoord R m n :=
  charCoeff (FreeMonoid.lift (genericTuple R m n) w) j

/-- **Donkin's theorem over every commutative ring** (§10.8 item 1): the scheme invariants of
`m`-tuples of `n × n` matrices are generated by the characteristic coefficients of words. -/
theorem schemeMatrixInvariants_eq_adjoin_charCoeffWord (R : Type u) [CommRing R] (m n : ℕ) :
    schemeMatrixInvariants R m n = Algebra.adjoin R
      {f | ∃ j ∈ Finset.Icc 1 n, ∃ w : FreeMonoid (Fin m), f = charCoeffWord R m n j w} :=
  sorry

/-- **Base change of the scheme invariants** (§10.8 item 2): for every ring map `R → S`, the map
`S ⊗_R R[M_n^m]^{GL_n} → S ⊗_R R[M_n^m] = S[M_n^m]` is injective, and its image, the subalgebra
generated by the images of the invariants over `R`, is `S[M_n^m]^{GL_n}`. -/
theorem schemeMatrixInvariants_baseChange (R S : Type u) [CommRing R] [CommRing S] [Algebra R S]
    (m n : ℕ) :
    Function.Injective ((schemeMatrixInvariants R m n).val.toLinearMap.baseChange S) ∧
      schemeMatrixInvariants S m n = Algebra.adjoin S
        (MvPolynomial.map (algebraMap R S) '' (schemeMatrixInvariants R m n : Set (TupleCoord R m n))) :=
  sorry

/-- The left side of the multilinear Cayley–Hamilton identity: the sum over `τ ∈ S_(n+1)` of
`sgn(τ)` times the product of the traces along the cycles of `τ` not containing `0`, times the
product `X_(τ 0) X_(τ² 0) ⋯` along the cycle of `0`, with `X_0 = 1`. -/
noncomputable def multilinearCayleyHamiltonSum {R : Type*} [CommRing R] {n : ℕ}
    (X : Fin n → Matrix (Fin n) (Fin n) R) : Matrix (Fin n) (Fin n) R :=
  let Y : Fin (n + 1) → Matrix (Fin n) (Fin n) R := Fin.cons 1 X
  ∑ τ : Equiv.Perm (Fin (n + 1)), (((Equiv.Perm.sign τ : ℤˣ) : ℤ) : R) •
    ((∏ i ∈ Finset.univ.filter (fun i => IsCycleMin τ i ∧ i ≠ 0),
        Matrix.trace (cycleWord τ Y i)) • cycleWord τ Y 0)

/-- **The multilinear Cayley–Hamilton identity** over every commutative ring (§10.9 item 2). -/
theorem multilinearCayleyHamilton {R : Type*} [CommRing R] {n : ℕ}
    (X : Fin n → Matrix (Fin n) (Fin n) R) : multilinearCayleyHamiltonSum X = 0 := sorry

/-- **Trace polynomials of words in `SL_n`** (§10.9 item 3): the trace of every word in `m`
elements of `SL_n(R)` is a fixed integer polynomial, independent of `R`, in the traces of positive
words and the characteristic coefficients `σ_j` of the generators. -/
theorem exists_tracePolynomial_SL (m n : ℕ) (w : FreeGroup (Fin m)) :
    ∃ P : MvPolynomial (FreeMonoid (Fin m) ⊕ (Fin m × ℕ)) ℤ,
      ∀ (R : Type) [CommRing R] (A : Fin m → Matrix.SpecialLinearGroup (Fin n) R),
        ((FreeGroup.lift A w : Matrix.SpecialLinearGroup (Fin n) R) :
            Matrix (Fin n) (Fin n) R).trace =
          MvPolynomial.eval₂ (Int.castRingHom R)
            (Sum.elim
              (fun u => (FreeMonoid.lift (fun i => (A i : Matrix (Fin n) (Fin n) R)) u).trace)
              (fun p => charCoeff (A p.1 : Matrix (Fin n) (Fin n) R) p.2)) P := sorry

/-- **Centralizers under an invertible discriminant** (§10.11 item 1): if the characteristic
polynomial of `g` has invertible discriminant, the matrices commuting with `g` are the polynomials
in `g`. -/
theorem centralizer_eq_adjoin_of_isUnit_discr {R : Type*} [CommRing R] {n : ℕ}
    (g : Matrix (Fin n) (Fin n) R) (hg : IsUnit g.discr) :
    Subalgebra.centralizer R {g} = Algebra.adjoin R {g} := sorry

/-- **The trace of the adjoint action on `𝔰𝔩_n`** (§10.11 item 2): for `n ≥ 1`, conjugation
`X ↦ A X A⁻¹` by `A ∈ GL_n(R)` maps `𝔰𝔩_n(R) = ker tr` into itself, and its restriction there has
trace `tr A · tr A⁻¹ − 1`. -/
theorem exists_trace_conj_sl {R : Type*} [CommRing R] {n : ℕ} (hn : 1 ≤ n) (A : GL (Fin n) R) :
    ∃ f : LinearMap.ker (Matrix.traceLinearMap (Fin n) R R) →ₗ[R]
        LinearMap.ker (Matrix.traceLinearMap (Fin n) R R),
      (∀ X, (f X : Matrix (Fin n) (Fin n) R) =
        (A : Matrix (Fin n) (Fin n) R) * (X : Matrix (Fin n) (Fin n) R) *
          ((A⁻¹ : GL (Fin n) R) : Matrix (Fin n) (Fin n) R)) ∧
      LinearMap.trace R _ f =
        (A : Matrix (Fin n) (Fin n) R).trace *
          ((A⁻¹ : GL (Fin n) R) : Matrix (Fin n) (Fin n) R).trace - 1 := sorry

/-! ### Quiver representations (§10.12) -/

section QuiverInvariants

variable {V A : Type*} [Fintype V] [DecidableEq V] [Fintype A]

/-- The coordinate ring `K[Rep(Q, α)]` of the representations of dimension vector `α` of the quiver
with arrows `a : s a → t a`: the variable `⟨a, i, j⟩` is the `(i, j)` entry of the matrix of `a`. -/
abbrev QuiverCoord (K : Type*) [CommRing K] (s t : A → V) (α : V → ℕ) :=
  MvPolynomial (Σ a : A, Fin (α (t a)) × Fin (α (s a))) K

/-- The generic matrix of the arrow `a`. -/
noncomputable def quiverGenericMatrix (K : Type*) [CommRing K] (s t : A → V) (α : V → ℕ) (a : A) :
    Matrix (Fin (α (t a))) (Fin (α (s a))) (QuiverCoord K s t α) :=
  Matrix.of fun i j => MvPolynomial.X ⟨a, i, j⟩

/-- The block matrix `X̃_a` of size `N = Σ_v α v`, with the generic matrix of `a` in the block
`(t a, s a)` and zero elsewhere. -/
noncomputable def quiverBlockMatrix (K : Type*) [CommRing K] (s t : A → V) (α : V → ℕ) (a : A) :
    Matrix (Σ v, Fin (α v)) (Σ v, Fin (α v)) (QuiverCoord K s t α) :=
  fun p q => if h : p.1 = t a ∧ q.1 = s a then
      quiverGenericMatrix K s t α a (Fin.cast (congrArg α h.1) p.2) (Fin.cast (congrArg α h.2) q.2)
    else 0

/-- The base change `X_a ↦ g_(t a) X_a g_(s a)⁻¹` on coordinate functions. -/
noncomputable def quiverConjSubst {K : Type*} [CommRing K] {s t : A → V} {α : V → ℕ}
    (g : ∀ v, GL (Fin (α v)) K) : QuiverCoord K s t α →ₐ[K] QuiverCoord K s t α :=
  MvPolynomial.aeval fun p =>
    let gt : Matrix (Fin (α (t p.1))) (Fin (α (t p.1))) K := (g (t p.1) : GL _ K)
    let gs : Matrix (Fin (α (s p.1))) (Fin (α (s p.1))) K := ((g (s p.1))⁻¹ : GL _ K)
    let Y : Matrix (Fin (α (t p.1))) (Fin (α (s p.1))) (QuiverCoord K s t α) :=
      gt.map (algebraMap K (QuiverCoord K s t α)) * quiverGenericMatrix K s t α p.1 *
        gs.map (algebraMap K (QuiverCoord K s t α))
    Y p.2.1 p.2.2

/-- The invariants `I(Q, α)` of `GL(α) = ∏_v GL_(α v)(K)`. -/
noncomputable def quiverInvariants (K : Type*) [CommRing K] (s t : A → V) (α : V → ℕ) :
    Subalgebra K (QuiverCoord K s t α) :=
  ⨅ g : ∀ v, GL (Fin (α v)) K, AlgHom.equalizer (quiverConjSubst g) (AlgHom.id K _)

/-- The characteristic coefficient `σ_j(Y)` of a square matrix with any finite index type, with
`det(t + Y) = ∑_j t^(card - j) σ_j(Y)`; meaningful for `j ≤ card`. -/
noncomputable def charCoeffIdx {S ι : Type*} [CommRing S] [Fintype ι] [DecidableEq ι]
    (Y : Matrix ι ι S) (j : ℕ) : S :=
  (-1) ^ j * Y.charpoly.coeff (Fintype.card ι - j)

/-- **Le Bruyn–Procesi** (§10.12 item 1): in characteristic zero the invariants of quiver
representations are generated by the traces of words in the block matrices, that is, by the traces
of the oriented cycles. -/
theorem quiverInvariants_eq_adjoin_trace (K : Type*) [Field K] [CharZero K] (s t : A → V)
    (α : V → ℕ) :
    quiverInvariants K s t α = Algebra.adjoin K
      (Set.range fun w : FreeMonoid A => (FreeMonoid.lift (quiverBlockMatrix K s t α) w).trace) :=
  sorry

/-- **Donkin's theorem for quivers** (§10.12 item 2): over every infinite field the invariants of
quiver representations are generated by the characteristic coefficients of words in the block
matrices, that is, of the oriented cycles. -/
theorem quiverInvariants_eq_adjoin_charCoeff (K : Type*) [Field K] [Infinite K] (s t : A → V)
    (α : V → ℕ) :
    quiverInvariants K s t α = Algebra.adjoin K
      {f | ∃ j ∈ Finset.Icc 1 (∑ v, α v), ∃ w : FreeMonoid A,
        f = charCoeffIdx (FreeMonoid.lift (quiverBlockMatrix K s t α) w) j} :=
  sorry

end QuiverInvariants

/-- The substitution `X_i ↦ g X_i h⁻¹` of the Kronecker quiver. -/
noncomputable def kroneckerSubst {K : Type*} [CommRing K] {m n : ℕ}
    (g h : GL (Fin n) K) : TupleCoord K m n →ₐ[K] TupleCoord K m n :=
  evalTuple fun i => (g : Matrix (Fin n) (Fin n) K).map (algebraMap K (TupleCoord K m n)) *
    genericTuple K m n i * ((h⁻¹ : GL (Fin n) K) : Matrix (Fin n) (Fin n) K).map
      (algebraMap K (TupleCoord K m n))

/-- The matrix semi-invariants `K[M_n^m]^(SL_n × SL_n)`. -/
noncomputable def kroneckerSemiInvariants (K : Type*) [CommRing K] (m n : ℕ) :
    Subalgebra K (TupleCoord K m n) :=
  ⨅ gh : Matrix.SpecialLinearGroup (Fin n) K × Matrix.SpecialLinearGroup (Fin n) K,
    AlgHom.equalizer (kroneckerSubst (Matrix.SpecialLinearGroup.toGL gh.1)
      (Matrix.SpecialLinearGroup.toGL gh.2)) (AlgHom.id K _)

/-- **Matrix semi-invariants as determinants** (§10.12 item 4; Derksen–Weyman, Domokos–Zubkov,
Schofield–Van den Bergh): over an infinite field, `K[M_n^m]^(SL_n × SL_n)` is generated by the
`det(X_1 ⊗ T_1 + ⋯ + X_m ⊗ T_m)`. -/
theorem kroneckerSemiInvariants_eq_adjoin_det (K : Type*) [Field K] [Infinite K] (m n : ℕ) :
    kroneckerSemiInvariants K m n = Algebra.adjoin K
      {f | ∃ (d : ℕ) (T : Fin m → Matrix (Fin d) (Fin d) K),
        f = (∑ i, Matrix.kroneckerMap (· * ·) (genericTuple K m n i)
          ((T i).map (algebraMap K (TupleCoord K m n)))).det} :=
  sorry

/-! ### Orthogonal and symplectic groups (§10.13) -/

/-- Coordinates on `m`-tuples of square matrices indexed by `ι`. -/
abbrev IdxTupleCoord (K : Type*) [CommRing K] (m : ℕ) (ι : Type*) := MvPolynomial (Fin m × ι × ι) K

/-- The generic `m`-tuple of matrices indexed by `ι`. -/
noncomputable def idxGenericTuple (K : Type*) [CommRing K] (m : ℕ) (ι : Type*) (i : Fin m) :
    Matrix ι ι (IdxTupleCoord K m ι) :=
  Matrix.of fun a b => MvPolynomial.X (i, a, b)

/-- Simultaneous conjugation `X ↦ g X g'` on coordinate functions, `g'` the inverse of `g`. -/
noncomputable def idxConjSubst {K : Type*} [CommRing K] {m : ℕ} {ι : Type*} [Fintype ι]
    (g g' : Matrix ι ι K) : IdxTupleCoord K m ι →ₐ[K] IdxTupleCoord K m ι :=
  MvPolynomial.aeval fun p => (g.map (algebraMap K (IdxTupleCoord K m ι)) *
    idxGenericTuple K m ι p.1 * g'.map (algebraMap K (IdxTupleCoord K m ι))) p.2.1 p.2.2

/-- The invariants of `O_n(K) = {g | g gᵀ = 1}` acting by simultaneous conjugation. -/
noncomputable def orthMatrixInvariants (K : Type*) [CommRing K] (m n : ℕ) :
    Subalgebra K (IdxTupleCoord K m (Fin n)) :=
  ⨅ g : {g : Matrix (Fin n) (Fin n) K // g * g.transpose = 1},
    AlgHom.equalizer (idxConjSubst g.1 g.1.transpose) (AlgHom.id K _)

/-- The invariants of `Sp_(2l)(K) = Matrix.symplecticGroup (Fin l) K` acting by simultaneous
conjugation; the inverse of `g` is `-J gᵀ J`. -/
noncomputable def sympMatrixInvariants (K : Type*) [CommRing K] (m l : ℕ) :
    Subalgebra K (IdxTupleCoord K m (Fin l ⊕ Fin l)) :=
  ⨅ g : Matrix.symplecticGroup (Fin l) K,
    AlgHom.equalizer (idxConjSubst g.1 (-(Matrix.J (Fin l) K * g.1.transpose * Matrix.J (Fin l) K)))
      (AlgHom.id K _)

/-- The word `w` in the letters `X_i` (`Sum.inl i`) and `X_i^*` (`Sum.inr i`), for an adjoint
operation `adj`. -/
noncomputable def adjointWord {K : Type*} [CommRing K] {m : ℕ} {ι : Type*} [Fintype ι]
    [DecidableEq ι]
    (adj : Matrix ι ι (IdxTupleCoord K m ι) → Matrix ι ι (IdxTupleCoord K m ι))
    (w : FreeMonoid (Fin m ⊕ Fin m)) : Matrix ι ι (IdxTupleCoord K m ι) :=
  FreeMonoid.lift (Sum.elim (idxGenericTuple K m ι) fun i => adj (idxGenericTuple K m ι i)) w

/-- **Matrix invariants of `O_n`** (§10.13 item 1; Procesi, Zubkov): over an infinite field with
`2 ≠ 0`, generated by the characteristic coefficients of words in the `X_i` and `X_iᵀ`. -/
theorem orthMatrixInvariants_eq_adjoin_charCoeff (K : Type*) [Field K] [Infinite K]
    (hK : (2 : K) ≠ 0) (m n : ℕ) :
    orthMatrixInvariants K m n = Algebra.adjoin K
      {f | ∃ j ∈ Finset.Icc 1 n, ∃ w : FreeMonoid (Fin m ⊕ Fin m),
        f = charCoeffIdx (adjointWord Matrix.transpose w) j} :=
  sorry

/-- **Matrix invariants of `O_n` in characteristic zero** (§10.13 item 1; Procesi 1976): traces
of words in the `X_i` and `X_iᵀ` generate. -/
theorem orthMatrixInvariants_eq_adjoin_trace (K : Type*) [Field K] [CharZero K] (m n : ℕ) :
    orthMatrixInvariants K m n = Algebra.adjoin K
      (Set.range fun w : FreeMonoid (Fin m ⊕ Fin m) => (adjointWord Matrix.transpose w).trace) :=
  sorry

/-- **Matrix invariants of `Sp_(2l)`** (§10.13 item 1; Procesi, Zubkov): over every infinite
field, generated by the characteristic coefficients of words in the `X_i` and their symplectic
adjoints `X_i^* = -J X_iᵀ J`. -/
theorem sympMatrixInvariants_eq_adjoin_charCoeff (K : Type*) [Field K] [Infinite K] (m l : ℕ) :
    sympMatrixInvariants K m l = Algebra.adjoin K
      {f | ∃ j ∈ Finset.Icc 1 (2 * l), ∃ w : FreeMonoid (Fin m ⊕ Fin m),
        f = charCoeffIdx (adjointWord (fun X => -((Matrix.J (Fin l) K).map
          (algebraMap K (IdxTupleCoord K m (Fin l ⊕ Fin l))) * X.transpose *
          (Matrix.J (Fin l) K).map (algebraMap K (IdxTupleCoord K m (Fin l ⊕ Fin l))))) w) j} :=
  sorry

end MatrixInvariants

end TauCetiRoadmap.RepresentationTheory.SchurWeyl
