import Mathlib
import TauCeti.Algebra.Algebra.Frobenius.Basic
import TauCeti.CategoryTheory.Exact.Abelian
import TauCeti.CategoryTheory.Exact.Frobenius
import TauCeti.Algebra.Coalgebra.Comodule.Basic
import TauCeti.Algebra.HopfAlgebra.FiniteDual.Basic

/-!
# Hopfological algebra: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the simple
definitions they need.

The following headline theorems are not statable at the pins, and nothing is stated in their place:

* The tensor-triangulated structure on `H-StMod` and `H-stmod` and the ring structure on
  `K₀(H-stmod)` (Layer 2 and Layer 6). The pins have no monoidal structure on the category of all
  modules over a Hopf algebra through its coproduct (Mathlib's `ModuleCat.monoidalCategory` needs a
  commutative ring and tensors over it), and no monoidal structure on Tau Ceti's stable category
  of a Frobenius exact structure; the triangulated `K₀` itself exists as `TauCeti.TriangulatedK0`,
  and what is missing is the tensor product that makes it a ring.
* The relative hopfological categories `C(A,H)` and `D(A,H)` (Layers 4 and 5): the integral
  characterization of the relative null ideal, the relative Frobenius exact structure of `A`-split
  sequences of `A # H`-modules, the derived localization and its Verdier comparison, cofibrant and
  cellular replacement, compact generation, and the `K₀(H-stmod)`-module structure on
  `K₀(Dᶜ(A,H))`. Each needs the diagonal `A # H`-module `M ⊗ H`, a construction the pins lack, and
  the relative exact structure built on it.
* Khovanov's and Laugwitz–Qi's Grothendieck-ring computations (Layers 7 and 8), including
  `K₀(O_n)`. Graded modules over the graded algebras `H_p` and `H_n` exist at the pins as
  `TauCeti.GradedModuleCat`, with its abelian structure and grading shift, and the triangulated,
  Laurent-graded and exact-monoidal Grothendieck groups exist as `TauCeti.TriangulatedK0`,
  `TauCeti.LaurentK0` and `TauCeti.ExactK0.instRing`. What is missing is a Frobenius exact
  structure on graded `H_p`- and `H_n`-modules (the library's `FGModuleCat.abelian_isFrobenius` is
  ungraded), hence the graded stable categories `H_p-gmod` and `H_n-gmod` themselves, their
  monoidal structure through the (braided) coproduct, the Verdier quotient `O_n` as a monoidal
  triangulated category, and the ring structure on their triangulated `K₀`.
* The equivalence between bicharacter-braided Hopf algebras and Hopf monoid objects (`HopfObj`)
  in the braided category of `G`-graded vector spaces, and the Radford–Majid bosonization (Layer
  7). Mathlib's braiding on graded objects is the symmetric one inherited from the coefficients,
  with no bicharacter twist.
* The Hopf isomorphism between the two Taft presentations and the module-category comparison
  along it (§§7.3a–7.3b). The pins carry no Taft algebra, and the comparison also needs the
  monoidal structure on all modules that the first item lacks. What is stated below instead is
  the part of §7.3a that needs neither: the coproduct, conjugation and `S²` identities, for a
  grouplike unit `K` and a `(K, 1)`-skew-primitive `d` of an arbitrary Hopf algebra over a
  field, which is the generality in which they hold.
-/

open TauCeti
open CategoryTheory
open scoped Coalgebra TensorProduct

namespace TauCetiRoadmap.HopfologicalAlgebra

universe u v w

/-! ## Layer 1: finite Hopf algebras are Frobenius -/

section Integrals

variable (k : Type u) (H : Type v) [Field k] [Ring H] [HopfAlgebra k H]

/-- The left integrals of `H`: the elements `Λ` with `h * Λ = ε(h) Λ` for every `h`. The zero
vector belongs to this submodule; "a left integral" in the roadmap means a nonzero element. -/
def LeftIntegral : Submodule k H where
  carrier := {Λ | ∀ h : H, h * Λ = Coalgebra.counit (R := k) h • Λ}
  zero_mem' := fun h => by rw [mul_zero, smul_zero]
  add_mem' := fun {a b} ha hb h => by
    change h * (a + b) = _
    rw [mul_add, ha h, hb h, smul_add]
  smul_mem' := fun c Λ hΛ h => by
    change h * (c • Λ) = _
    rw [mul_smul_comm, hΛ h, smul_comm]

/-- The right integrals of `H`: the elements `Λ` with `Λ * h = ε(h) Λ` for every `h`. -/
def RightIntegral : Submodule k H where
  carrier := {Λ | ∀ h : H, Λ * h = Coalgebra.counit (R := k) h • Λ}
  zero_mem' := fun h => by rw [zero_mul, smul_zero]
  add_mem' := fun {a b} ha hb h => by
    change (a + b) * h = _
    rw [add_mul, ha h, hb h, smul_add]
  smul_mem' := fun c Λ hΛ h => by
    change (c • Λ) * h = _
    rw [smul_mul_assoc, hΛ h, smul_comm]

/-- Larson–Sweedler: the left integrals of a finite-dimensional Hopf algebra over a field form a
one-dimensional space (Erdmann–Solberg–Wang, arXiv:1710.11558, §2, p. 4, recalling
Larson–Sweedler). A Hopf algebra over a field is never the zero ring, since `ε(1) = 1`. -/
theorem finrank_leftIntegral [FiniteDimensional k H] :
    Module.finrank k (LeftIntegral k H) = 1 := by
  sorry

/-- Projective and injective left `H`-modules coincide, for all modules and not only the
finite-dimensional ones, so the abelian exact structure on `H-Mod = ModuleCat.{u} H`, the
`H`-modules in the universe of `k` on which QuantumGroups builds `FiniteHopfModuleCat k H`, is
Frobenius in Tau Ceti's sense (Khovanov, arXiv:math/0509083, Proposition 1). With Tau Ceti's
Happel triangulation this makes `H-StMod` triangulated. -/
theorem hMod_abelian_isFrobenius [FiniteDimensional k H] :
    (ExactStructure.abelian (ModuleCat.{u} H)).IsFrobenius := by
  sorry

/-- A right cointegral: a functional `φ` on `H` with `Σ φ(h₁) h₂ = φ(h) 1` for every `h`,
that is, a right integral of the convolution algebra `H*`. -/
def IsRightCointegral (phi : Module.Dual k H) : Prop :=
  ∀ h : H, ∑ i ∈ (ℛ k h).index,
    phi ((ℛ k h).left i) • (ℛ k h).right i = phi h • (1 : H)

/-- Larson–Sweedler: a nonzero right cointegral is a Frobenius functional, that is,
`(x, y) ↦ φ(x * y)` is nondegenerate (Fischman–Montgomery–Schneider, Lemma 1.5, p. 4861). -/
theorem isFrobeniusFunctional_of_isRightCointegral [FiniteDimensional k H]
    (phi : Module.Dual k H) (hphi : IsRightCointegral k H phi) (hphi0 : phi ≠ 0) :
    phi.IsFrobeniusFunctional := by
  sorry

/-- Larson–Sweedler: the antipode of a finite-dimensional Hopf algebra over a field is
bijective. -/
theorem antipode_bijective [FiniteDimensional k H] :
    Function.Bijective (HopfAlgebra.antipode k (A := H)) := by
  sorry

/-- The Nakayama automorphism of a right cointegral. Tau Ceti's `nakayamaAut` is the stable
convention `φ(a * b) = φ(b * ν_S(a))`; its inverse `ν_H = ν_S⁻¹`, characterized by
`φ(x * y) = φ(ν_H(y) * x)`, is the twisted antipode square `ν_H(h) = Σ α(h₁) S²(h₂)`, where `α`
is the modular character of a nonzero left integral `Λ`, `Λ * h = α(h) Λ`
(Fischman–Montgomery–Schneider, Lemma 1.5, p. 4862, written there for `ν_S` through a right
integral). In the Taft algebra with `N = 3` this gives `ν_H(K) = qK`, `ν_S(K) = q⁻¹K`. -/
theorem nakayamaAut_symm_eq_winding [FiniteDimensional k H]
    (phi : Module.Dual k H) (hphi : IsRightCointegral k H phi)
    (hφ : phi.IsFrobeniusFunctional)
    (Λ : H) (hΛ : Λ ∈ LeftIntegral k H) (hΛ0 : Λ ≠ 0)
    (α : H →ₐ[k] k) (hα : ∀ h, Λ * h = α h • Λ) (h : H) :
    hφ.nakayamaAut.symm h =
      ∑ i ∈ (ℛ k h).index,
        α ((ℛ k h).left i) •
          HopfAlgebra.antipode k (HopfAlgebra.antipode k ((ℛ k h).right i)) := by
  sorry

/-- `H` is a symmetric Frobenius algebra: some functional is a symmetric Frobenius functional
in Tau Ceti's sense (`LinearMap.IsSymmetricFrobeniusFunctional`). -/
def IsSymmetricFrobenius : Prop :=
  ∃ phi : Module.Dual k H, phi.IsSymmetricFrobeniusFunctional

/-- `H` is unimodular: its left and right integrals agree. -/
def IsUnimodular : Prop := LeftIntegral k H = RightIntegral k H

/-- The square of the antipode is an inner automorphism. -/
def AntipodeSquareIsInner : Prop :=
  ∃ u : Hˣ, ∀ h,
    HopfAlgebra.antipode k (HopfAlgebra.antipode k h) = (u : H) * h * (↑(u⁻¹) : H)

/-- A finite-dimensional Hopf algebra is symmetric if and only if it is unimodular and the square
of its antipode is inner (Erdmann–Solberg–Wang, arXiv:1710.11558, Theorem 2.2(c)). -/
theorem symmetric_iff_unimodular_and_antipodeSquare_inner [FiniteDimensional k H] :
    IsSymmetricFrobenius k H ↔ IsUnimodular k H ∧ AntipodeSquareIsInner k H := by
  sorry

end Integrals

/-! ## Layer 3: module algebras, comodule algebras and smash products -/

section ModuleAlgebra

variable (k : Type u) (H : Type v) (A : Type w)
variable [Field k] [Ring H] [HopfAlgebra k H] [Ring A] [Algebra k A]

/-- A left action of `H` on a `k`-module, bilinear in both arguments. -/
structure LeftAction (M : Type*) [AddCommGroup M] [Module k M] where
  /-- The action map. -/
  act : H →ₗ[k] M →ₗ[k] M
  one_act : ∀ m, act 1 m = m
  mul_act : ∀ h l m, act (h * l) m = act h (act l m)

/-- A left `H`-module algebra: `h · 1 = ε(h) 1` and `h · (ab) = Σ (h₁ · a)(h₂ · b)`, with the
coproduct written through Mathlib's `Coalgebra.Repr`. -/
structure LeftModuleAlgebra extends LeftAction k H A where
  act_one : ∀ h, act h 1 = algebraMap k A (Coalgebra.counit h)
  act_mul : ∀ h a b,
    act h (a * b) =
      ∑ i ∈ (ℛ k h).index, act ((ℛ k h).left i) a * act ((ℛ k h).right i) b

namespace LeftModuleAlgebra

variable {k H A}

/-- The smash-product formula `(a # h)(b # l) = Σ a (h₁ · b) # h₂ l` on pure tensors. -/
noncomputable def smashMulPure (X : LeftModuleAlgebra k H A)
    (a b : A) (h l : H) : A ⊗[k] H :=
  ∑ i ∈ (ℛ k h).index,
    (a * X.act ((ℛ k h).left i) b) ⊗ₜ[k] ((ℛ k h).right i * l)

/-- A smash product `A # H`: a `k`-algebra linearly equivalent to `A ⊗ H` whose multiplication
on pure tensors is `smashMulPure` and whose unit is `1 # 1`, with the algebra maps from `A` and
`H`. The map from `H` is injective only when `A` is nonzero. -/
structure SmashProduct (X : LeftModuleAlgebra k H A) where
  /-- The underlying type. -/
  Carrier : Type max v w
  [instRing : Ring Carrier]
  [instAlgebra : Algebra k Carrier]
  carrierEquiv : Carrier ≃ₗ[k] A ⊗[k] H
  /-- The element `a # h`. -/
  pure : A → H → Carrier
  pure_equiv : ∀ a h, carrierEquiv (pure a h) = a ⊗ₜ[k] h
  one_eq : (1 : Carrier) = pure 1 1
  mul_pure : ∀ a b h l,
    pure a h * pure b l = carrierEquiv.symm (X.smashMulPure a b h l)
  /-- The algebra map `a ↦ a # 1`. -/
  includeA : A →ₐ[k] Carrier
  /-- The algebra map `h ↦ 1 # h`. -/
  includeH : H →ₐ[k] Carrier
  includeA_apply : ∀ a, includeA a = pure a 1
  includeH_apply : ∀ h, includeH h = pure 1 h

attribute [instance] SmashProduct.instRing SmashProduct.instAlgebra

/-- Every left module algebra has a smash product: the formula extends bilinearly to an
associative unital `k`-algebra structure on `A ⊗ H` (Qi, arXiv:1205.1814, Example 2.8). -/
theorem smashProduct_nonempty (X : LeftModuleAlgebra k H A) : Nonempty (SmashProduct X) := by
  sorry

/-- The covariance relation `fH(h) fA(a) = Σ fA(h₁ · a) fH(h₂)` for a pair of algebra maps out
of `A` and `H`. -/
def SmashCompatible {X : LeftModuleAlgebra k H A} {C : Type*}
    [Ring C] [Algebra k C] (fA : A →ₐ[k] C) (fH : H →ₐ[k] C) : Prop :=
  ∀ h a, fH h * fA a =
    ∑ i ∈ (ℛ k h).index, fA (X.act ((ℛ k h).left i) a) * fH ((ℛ k h).right i)

/-- Universal property of the smash product: a covariant pair of algebra maps factors uniquely
through `A # H`. -/
theorem SmashProduct.lift_unique {X : LeftModuleAlgebra k H A}
    (S : SmashProduct X) {C : Type*} [Ring C] [Algebra k C]
    (fA : A →ₐ[k] C) (fH : H →ₐ[k] C) (hcompat : SmashCompatible (X := X) fA fH) :
    ∃! f : S.Carrier →ₐ[k] C,
      (∀ a, f (S.includeA a) = fA a) ∧ (∀ h, f (S.includeH h) = fH h) := by
  sorry

end LeftModuleAlgebra

end ModuleAlgebra

section ComoduleAlgebra

variable (k : Type u) (C : Type v) (A : Type w)
variable [Field k] [Semiring C] [Bialgebra k C] [Ring A] [Algebra k A]

/-- A right comodule structure on `A` (Tau Ceti's `Comodule`, coaction `A → A ⊗ C`) is a right
comodule algebra when the coaction is unital and multiplicative for the tensor-product algebra
`A ⊗ C`. -/
def IsRightComoduleAlgebra (c : TauCeti.Comodule k C A) : Prop :=
  c.coact 1 = 1 ⊗ₜ[k] 1 ∧ ∀ a b, c.coact (a * b) = c.coact a * c.coact b

end ComoduleAlgebra

section FiniteDual

variable (k : Type u) (H : Type v) (A : Type w)
variable [Field k] [Ring H] [HopfAlgebra k H] [FiniteDimensional k H]
variable [Ring A] [Algebra k A]

/-- Evaluation at `h` on Tau Ceti's finite dual `ConvolutionDual k H`. -/
noncomputable def evalConv (h : H) : ConvolutionDual k H →ₗ[k] k :=
  Module.Dual.eval k H h ∘ₗ (WithConv.linearEquiv k (Module.Dual k H)).toLinearMap

/-- For finite-dimensional `H`, left `H`-module algebra structures on `A` correspond to right
comodule algebra structures over the finite dual Hopf algebra `H*` (Tau Ceti's
`ConvolutionDual.instHopfAlgebra`). The forward coaction is `a ↦ Σ (eᵢ · a) ⊗ eᵢ*` for every basis
`e` of `H`, and the inverse action is `h · a = (id ⊗ ev_h)(ρ(a))`. -/
theorem exists_leftModuleAlgebra_equiv_rightComoduleAlgebra :
    ∃ e : LeftModuleAlgebra k H A ≃
        {c : TauCeti.Comodule k (ConvolutionDual k H) A //
          IsRightComoduleAlgebra k (ConvolutionDual k H) A c},
      (∀ (b : Module.Basis (Fin (Module.finrank k H)) k H) (X : LeftModuleAlgebra k H A) (a : A),
        (e X).1.coact a = ∑ i, X.act (b i) a ⊗ₜ[k] WithConv.toConv (b.dualBasis i)) ∧
      (∀ c h a, (e.symm c).act h a =
        TensorProduct.rid k A (LinearMap.lTensor A (evalConv k H h) (c.1.coact a))) := by
  sorry

end FiniteDual

/-! ## Layer 7: slash homology of `p`-complexes -/

section SlashHomology

variable {k : Type u} [Field k]

/-- A truncated primitive generator of `H`: a primitive `d` with `d ^ p = 0` whose powers
`1, d, …, d^(p-1)` form a basis, so that `H ≅ k[d]/(d^p)` as a Hopf algebra. -/
structure TruncatedPrimitive (H : Type v) [Ring H] [HopfAlgebra k H] (p : ℕ) where
  /-- The generator. -/
  d : H
  comul_d : Coalgebra.comul (R := k) d = d ⊗ₜ[k] 1 + 1 ⊗ₜ[k] d
  pow_d : d ^ p = 0
  /-- The monomial basis. -/
  basis : Module.Basis (Fin p) k H
  basis_apply : ∀ i, basis i = d ^ (i : ℕ)

/-- The differential of an `H`-module: multiplication by the truncated primitive generator. -/
noncomputable def TruncatedPrimitive.moduleDifferential
    {H M : Type*} [Ring H] [HopfAlgebra k H]
    [AddCommGroup M] [Module k M] [Module H M] [IsScalarTower k H M]
    {p : ℕ} (P : TruncatedPrimitive (k := k) H p) : M →ₗ[k] M :=
  DistribSMul.toLinearMap k M P.d

/-- The slash homology `H^{/j}(M) = ker(d^(j+1)) / (im(d^(p-j-1)) + ker(d^j))`, as a quotient
of the slash cycles (Khovanov–Qi, arXiv:1208.0616, §2, p. 14, equation preceding (18)). -/
def SlashHomology {M : Type*} [AddCommGroup M] [Module k M]
    (p : ℕ) (d : M →ₗ[k] M) (j : ℕ) : Type _ :=
  LinearMap.ker (d ^ (j + 1)) ⧸
    (LinearMap.range (d ^ (p - j - 1)) ⊔ LinearMap.ker (d ^ j)).comap
      (LinearMap.ker (d ^ (j + 1))).subtype

/-- Khovanov–Qi: for `p` prime and a finite-dimensional module over `H = k[d]/(d^p)`, all slash
homology groups `H^{/j}`, `0 ≤ j ≤ p - 2`, vanish if and only if the module is projective
(Khovanov–Qi, arXiv:1208.0616, §2, p. 14, decomposition (20)). No characteristic hypothesis is
stated: the record `TruncatedPrimitive` forces `char k = p`, since `0 = Δ(d^p)` expands by the
binomial formula and `d ⊗ d^(p-1)` is a basis vector of `H ⊗ H`. -/
theorem slashHomology_subsingleton_iff_projective
    {H M : Type*} [Ring H] [HopfAlgebra k H]
    [AddCommGroup M] [Module k M] [Module H M] [IsScalarTower k H M] [FiniteDimensional k M]
    {p : ℕ} [Fact p.Prime] (P : TruncatedPrimitive (k := k) H p) :
    (∀ j ≤ p - 2, Subsingleton (SlashHomology p (P.moduleDifferential (M := M)) j)) ↔
      Module.Projective H M := by
  sorry

end SlashHomology

/-! ## Layer 7: the opposite Taft generator convention, §§7.3a–7.3b -/

/-- The grouplike generator in the EGNO presentation, §7.3a. -/
def taftBookG {H : Type v} [Monoid H] (K : Hˣ) : H := ↑(K⁻¹)

/-- The skew-primitive generator, using the same underlying algebra. -/
def taftBookX {H : Type v} [Monoid H] (K : Hˣ) (d : H) : H := d * ↑(K⁻¹)

/-- The root also inverts: changing just the grouplike is insufficient. -/
def taftBookParameter {k : Type u} [Monoid k] (Q : kˣ) : k := ↑(Q⁻¹)

/-- The coproduct identities of §7.3a: `g = K⁻¹` stays grouplike and
`x = dK⁻¹` is `(1, g)`-skew-primitive. No Taft relation and no root of unity
is used: `K` is any grouplike unit (`IsGroupLikeElem`) and `d` any
`(K, 1)`-skew-primitive element (`Coalgebra.IsSkewPrimitiveElem`), here
spelled out through the two hypotheses. -/
theorem taftBook_comul {k : Type u} [Field k] {H : Type v}
    [Ring H] [HopfAlgebra k H] (K : Hˣ) (d : H)
    (hK : Coalgebra.comul (R := k) (K : H) = (K : H) ⊗ₜ[k] (K : H))
    (hd : Coalgebra.comul (R := k) d = d ⊗ₜ[k] 1 + (K : H) ⊗ₜ[k] d) :
    Coalgebra.comul (R := k) (taftBookG K) =
        taftBookG K ⊗ₜ[k] taftBookG K ∧
      Coalgebra.comul (R := k) (taftBookX K d) =
        taftBookX K d ⊗ₜ[k] taftBookG K + 1 ⊗ₜ[k] taftBookX K d := by
  sorry

/-- The conjugation relation of §7.3a, `gxg⁻¹ = qx` in the form
`g x K = q x` with `q = Q⁻¹`, for any unit `K` and any `d` with
`Kd = QdK`; the Taft truncations `K^N = 1` and `d^N = 0` are not used. -/
theorem taftBook_conjugation {k : Type u} [Field k] {H : Type v}
    [Ring H] [Algebra k H] (K : Hˣ) (d : H) (Q : kˣ)
    (hKd : (K : H) * d = (Q : k) • (d * (K : H))) :
    taftBookG K * taftBookX K d * (K : H) =
      taftBookParameter Q • taftBookX K d := by
  sorry

/-- `S²x = qx` of §7.3a, again for a grouplike unit `K`, a `(K, 1)`-skew-primitive
`d` and `Kd = QdK` in an arbitrary Hopf algebra over a field. With
`S(d) = −K⁻¹d` this gives `S(x) = −d` and `S²(x) = K⁻¹d = Q⁻¹x`. Thus
`S²(x) ≠ x` exactly when `Q ≠ 1` and `x ≠ 0`; in particular these two
conditions imply `S² ≠ id`. The case `Q = 1` only fixes `x`, and does not
assert that `S²` is the identity on the whole Hopf algebra. -/
theorem taftBook_antipode_square {k : Type u} [Field k] {H : Type v}
    [Ring H] [HopfAlgebra k H] (K : Hˣ) (d : H) (Q : kˣ)
    (hK : Coalgebra.comul (R := k) (K : H) = (K : H) ⊗ₜ[k] (K : H))
    (hd : Coalgebra.comul (R := k) d = d ⊗ₜ[k] 1 + (K : H) ⊗ₜ[k] d)
    (hKd : (K : H) * d = (Q : k) • (d * (K : H))) :
    HopfAlgebra.antipode k (HopfAlgebra.antipode k (taftBookX K d)) =
      taftBookParameter Q • taftBookX K d := by
  sorry

/-- A sanity check of the tensor formula of §7.3b, not a target of the roadmap: with
`P ∘ U = id`, composing the old operator `D ⊗ id + P ⊗ E` with `U ⊗ V` gives
`(D ∘ U) ⊗ V + id ⊗ (E ∘ V)`, which is `X_(M⊗L) = X_M ⊗ U_L + id_M ⊗ X_L` for
`X = DU`. It is pure linear algebra: no Hopf structure, no Taft relation and no
module-algebra hypothesis enters, which is why the arrows are arbitrary linear maps. -/
theorem taftBook_tensor_operator {k : Type u} [Field k]
    {M : Type v} {L : Type w} [AddCommGroup M] [Module k M]
    [AddCommGroup L] [Module k L]
    (P U D : M →ₗ[k] M) (V E : L →ₗ[k] L)
    (hPU : P.comp U = LinearMap.id) :
    (TensorProduct.map D (LinearMap.id : L →ₗ[k] L) + TensorProduct.map P E).comp
        (TensorProduct.map U V) =
      TensorProduct.map (D.comp U) V +
        TensorProduct.map (LinearMap.id : M →ₗ[k] M) (E.comp V) := by
  sorry

end TauCetiRoadmap.HopfologicalAlgebra
