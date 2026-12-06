/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCetiRoadmap.KLRAlgebras.Suggested

/-!
# 2-Kac–Moody algebras and categorified quantum groups: target signatures

This file is not the roadmap: the roadmap is `README.md`, which is definitive. This file is read
as suggested forms, never as an exhaustive checklist. It fixes the data of README Conventions and
§1.1–1.2 against the pinned Mathlib and Tau Ceti and KLRAlgebras' `Suggested.lean`, and states one
headline theorem of Layer 6 with `sorry`.

* *Root data* (README Conventions). `KMRootDatum D X` is a Kac–Moody root datum over KLRAlgebras'
  `SymmetrizedCartanMatrix`: an additive group `X`, roots `αᵢ ∈ X` and coroots `hᵢ : X →+ ℤ` with
  `hᵢ(αⱼ) = aᵢⱼ`, and nothing else. The type `A` Cartan matrix `typeA n` and the `gl_(n+1)` datum
  `glRootDatum n` on `ℤ^(n+1)` are constructed, with their axioms proved, as is the `sl₂` datum.
* *Generators of `𝒰`* (README §1.2). The generating 1-morphisms `Eᵢ1_λ`, `Fᵢ1_λ` form a quiver on
  the weights (`Gen1`), whose paths are the composites `E_𝐢1_λ`, in Mathlib's diagrammatic order.
  Equalities of weights are carried as hypotheses, so that `EᵢEⱼ1_λ` and `EⱼEᵢ1_λ` have the same
  target although `λ + αⱼ + αᵢ` and `λ + αᵢ + αⱼ` are not definitionally equal. The generating
  2-morphisms `x`, `τ`, `η`, `ε` form `Gen2`, a family over pairs of parallel paths, with their
  degrees `Gen2.deg`. Two checks of README §1.2 are proved: the degrees of `η` and `ε` in a zigzag
  sum to zero (`deg_η_add_deg_ε`), and the rightward crossing `σ` has degree zero
  (`deg_σ_eq_zero`).
* *Current algebras* (README §6.1). The current algebra `CurrentAlgebra k D` is the `RingQuot` of
  `FreeAlgebra` by (C1)–(C6b). Drinfeld's presentation, an isomorphism with
  `U(𝔤 ⊗ k[t])` for `𝔤 = Matrix.ToLieAlgebra k A` in simply laced finite type over a field of
  characteristic zero, is stated (`drinfeld_presentation`).

Not stated:

* The 2-category `𝒰(P)` itself, Brundan's theorem, nondegeneracy and `U̇_𝒜 ≅ K₀(𝒰̇)`. They lack
  the free linear 2-category on a 2-computad and presentations of linear 2-categories
  (README §0.2–0.3), which Mathlib has neither for bicategories nor for `k`-linear ones
  (`CategoryTheory.FreeBicategory` has only the structural 2-morphisms); and, for the last, the
  algebra `U̇_𝒜` of QuantumEnvelopingAlgebras §5.3, not at the pins.
* Integrable 2-representations, Rickard complexes and the braid relations (README Layer 3), the
  cyclotomic 2-representation and universality (Layer 4), and foamation (Layer 5). They lack `𝒰`,
  and foamation lacks the foam 2-category of the Foams roadmap.
* The trace theorems (README §6.2). They lack `𝒰` and the traces of a linear 2-category (§§0.6–0.7).
-/

noncomputable section

open scoped TensorProduct

namespace TauCetiRoadmap.TwoKacMoodyAlgebras

open TauCetiRoadmap.KLRAlgebras

/-! ## Conventions: root data -/

section RootDatum

variable {ι : Type*}

/-- A Kac–Moody root datum over a Cartan datum (README Conventions; Rouquier, *2-Kac–Moody
algebras*, §4.1.2): roots `αᵢ ∈ X` and coroots `hᵢ : X →+ ℤ` with `⟨hᵢ, αⱼ⟩ = aᵢⱼ`. Neither
finiteness of `ι`, nor freeness of `X`, nor independence of the roots or coroots is assumed. -/
structure KMRootDatum (D : SymmetrizedCartanMatrix ι) (X : Type*) [AddCommGroup X] where
  root : ι → X
  coroot : ι → X →+ ℤ
  coroot_root (i j : ι) : coroot i (root j) = D.cartan i j

/-- The Cartan matrix of type `A_n`, with indices `Fin n` and symmetrizer `1`. -/
def typeA (n : ℕ) : SymmetrizedCartanMatrix (Fin n) where
  cartan i j :=
    if i = j then 2 else if (i : ℕ) + 1 = j ∨ (j : ℕ) + 1 = i then -1 else 0
  symmetrizer _ := 1
  cartan_self i := by simp
  cartan_nonpos {i j} h := by
    simp only [h, ite_false]
    split_ifs <;> norm_num
  symmetrizer_pos _ := Nat.one_pos
  symmetrizer_mul_cartan i j := by
    simp only [Nat.cast_one, one_mul]
    by_cases h : i = j
    · subst h; rfl
    · have h' : j ≠ i := Ne.symm h
      simp only [h, h', ite_false]
      split_ifs <;> omega

/-- The `gl_(n+1)` root datum (README Conventions): `X = ℤ^(n+1)`, `αᵢ = εᵢ − εᵢ₊₁` and
`hᵢ = εᵢ* − εᵢ₊₁*`, over `typeA n`. -/
def glRootDatum (n : ℕ) : KMRootDatum (typeA n) (Fin (n + 1) → ℤ) where
  root i := Pi.single i.castSucc 1 - Pi.single i.succ 1
  coroot i :=
    { toFun := fun x => x i.castSucc - x i.succ
      map_zero' := by simp
      map_add' := fun x y => by simp only [Pi.add_apply]; ring }
  coroot_root i j := by
    simp only [AddMonoidHom.coe_mk, ZeroHom.coe_mk, Pi.sub_apply, Pi.single_apply, typeA,
      Fin.ext_iff, Fin.val_castSucc, Fin.val_succ]
    split_ifs <;> omega

/-- The `sl₂` Cartan matrix: one index, `a = 2`, `d = 1`. -/
def sl2Cartan : SymmetrizedCartanMatrix Unit where
  cartan _ _ := 2
  symmetrizer _ := 1
  cartan_self _ := rfl
  cartan_nonpos {i j} h := absurd (Subsingleton.elim i j) h
  symmetrizer_pos _ := Nat.one_pos
  symmetrizer_mul_cartan _ _ := rfl

/-- The `sl₂` root datum (README Conventions): `X = ℤ`, `α = 2`, `h = id`. -/
def sl2RootDatum : KMRootDatum sl2Cartan ℤ where
  root _ := 2
  coroot _ := AddMonoidHom.id ℤ
  coroot_root _ _ := rfl

end RootDatum

/-! ## Layer 1: the generators of `𝒰` -/

section Generators

variable {ι : Type*} {D : SymmetrizedCartanMatrix ι} {X : Type*} [AddCommGroup X]

/-- The weights of a root datum, the objects of `𝒰`. -/
def Weight (_A : KMRootDatum D X) : Type _ := X

/-- The generating 1-morphisms `Eᵢ1_λ : λ → λ + αᵢ` and `Fᵢ1_λ : λ → λ − αᵢ` (README §1.2), with
the target given up to a propositional equality. -/
inductive Gen1 (A : KMRootDatum D X) : Weight A → Weight A → Type _
  | E (i : ι) {w w' : X} (h : w' = w + A.root i) : Gen1 A w w'
  | F (i : ι) {w w' : X} (h : w' = w - A.root i) : Gen1 A w w'

instance (A : KMRootDatum D X) : Quiver (Weight A) := ⟨Gen1 A⟩

variable (A : KMRootDatum D X)

/-- `Eᵢ1_λ` as a path of length one. -/
def pathE (i : ι) {w w' : X} (h : w' = w + A.root i) : @Quiver.Path (Weight A) _ w w' :=
  Quiver.Hom.toPath (V := Weight A) (Gen1.E (A := A) i h)

/-- `Fᵢ1_λ` as a path of length one. -/
def pathF (i : ι) {w w' : X} (h : w' = w - A.root i) : @Quiver.Path (Weight A) _ w w' :=
  Quiver.Hom.toPath (V := Weight A) (Gen1.F (A := A) i h)

/-- The generating 2-morphisms of Rouquier's `𝒰` (README §1.2; Brundan, *On the definition of
Kac–Moody 2-category*, (1.1)), indexed by their source and target composites. A path lists the
1-morphisms in the order they are applied, so `EᵢEⱼ1_λ` is `Eⱼ1_λ` followed by `Eᵢ1_(λ+αⱼ)`.

* `x : Eᵢ1_λ ⇒ Eᵢ1_λ`;
* `τ : EᵢEⱼ1_λ ⇒ EⱼEᵢ1_λ`;
* `η : 1_λ ⇒ FᵢEᵢ1_λ`;
* `ε : EᵢFᵢ1_λ ⇒ 1_λ`. -/
inductive Gen2 : {a b : Weight A} → Quiver.Path a b → Quiver.Path a b → Type _
  | x (i : ι) {w w' : X} (h : w' = w + A.root i) : Gen2 (pathE A i h) (pathE A i h)
  | τ (i j : ι) {w wj wi w₂ : X} (hj : wj = w + A.root j) (hji : w₂ = wj + A.root i)
      (hi : wi = w + A.root i) (hij : w₂ = wi + A.root j) :
      Gen2 ((pathE A j hj).comp (pathE A i hji)) ((pathE A i hi).comp (pathE A j hij))
  | η (i : ι) {w w' : X} (h : w' = w + A.root i) (h' : w = w' - A.root i) :
      Gen2 (Quiver.Path.nil : @Quiver.Path (Weight A) _ w w) ((pathE A i h).comp (pathF A i h'))
  | ε (i : ι) {w w' : X} (h : w' = w - A.root i) (h' : w = w' + A.root i) :
      Gen2 ((pathF A i h).comp (pathE A i h')) (Quiver.Path.nil : @Quiver.Path (Weight A) _ w w)

variable {A}

/-- The degrees of the generators (README Conventions; Rouquier §4.1.3, Cautis–Lauda Def. 1.1):
`deg x = 2dᵢ`, `deg τ = −(αᵢ, αⱼ) = −dᵢaᵢⱼ`, `deg η = dᵢ(1 + ⟨hᵢ, λ⟩)` and
`deg ε = dᵢ(1 − ⟨hᵢ, λ⟩)`, with `λ` the weight at which `η` and `ε` are taken. -/
def Gen2.deg : {a b : Weight A} → {p q : Quiver.Path a b} → Gen2 A p q → ℤ
  | _, _, _, _, .x i _ => 2 * D.symmetrizer i
  | _, _, _, _, .τ i j .. => -(D.symmetrizer i * D.cartan i j)
  | w, _, _, _, .η i .. => D.symmetrizer i * (1 + A.coroot i w)
  | w, _, _, _, .ε i .. => D.symmetrizer i * (1 - A.coroot i w)

/-- The zigzag `Eᵢ1_λ ⇒ EᵢFᵢEᵢ1_λ ⇒ Eᵢ1_λ`, `(εEᵢ) ∘ (Eᵢη)`, has degree zero, as the adjunction
relation of README §1.2 requires: `η` is taken at `λ` and `ε` at `λ + αᵢ`. -/
theorem deg_η_add_deg_ε (i : ι) {w w' : X} (h : w' = w + A.root i) (h' : w = w' - A.root i) :
    (Gen2.η i h h').deg + (Gen2.ε i h' h).deg = 0 := by
  simp only [Gen2.deg]
  subst h
  have hc : A.coroot i (A.root i) = 2 := by rw [A.coroot_root, D.cartan_self]
  change (D.symmetrizer i : ℤ) * (1 + A.coroot i w) +
    D.symmetrizer i * (1 - A.coroot i (w + A.root i)) = 0
  rw [map_add, hc]
  ring

/-- The rightward crossing `σ = (FᵢEⱼε) ∘ (FᵢτFᵢ) ∘ (ηEⱼFᵢ) : EⱼFᵢ1_λ ⇒ FᵢEⱼ1_λ` of README §1.2 has
degree zero: `η` is taken at `λ − αᵢ + αⱼ`, `τ : EᵢEⱼ ⇒ EⱼEᵢ`, and `ε` at `λ`. -/
theorem deg_σ_eq_zero (i j : ι) (w : X) :
    (D.symmetrizer i : ℤ) * (1 + A.coroot i (w - A.root i + A.root j)) +
      -(D.symmetrizer i * D.cartan i j) + D.symmetrizer i * (1 - A.coroot i w) = 0 := by
  rw [map_add, map_sub, A.coroot_root, A.coroot_root, D.cartan_self]
  ring

end Generators

/-! ## Layer 6: current algebras -/

section Current

variable {ι : Type*} [DecidableEq ι]

/-- The generators `x⁺_(i,r)`, `x⁻_(i,r)`, `ξ_(i,r)` of the current algebra (README §6.1;
Beliakova–Habiro–Lauda–Webster §3.2). -/
inductive CurrentGen (ι : Type*)
  | xp (i : ι) (r : ℕ)
  | xm (i : ι) (r : ℕ)
  | ξ (i : ι) (r : ℕ)

variable (k : Type*) [CommRing k] (D : SymmetrizedCartanMatrix ι)

local notation "𝔽" => FreeAlgebra k (CurrentGen ι)

/-- The commutator in the free algebra. -/
def comm (a b : 𝔽) : 𝔽 := a * b - b * a

/-- A generator of the current algebra in the free algebra. -/
def cg (g : CurrentGen ι) : 𝔽 := FreeAlgebra.ι k g

/-- `x^±_(i,r)`, with `true` for `+`. -/
def xpm (s : Bool) (i : ι) (r : ℕ) : 𝔽 :=
  cg k (if s then CurrentGen.xp i r else CurrentGen.xm i r)

/-- The relations (C1)–(C6b) of README §6.1, for a simply laced Cartan datum. (C2) is the case
`r = 0` of (C3). -/
inductive CurrentRel : 𝔽 → 𝔽 → Prop
  | c1 (i j : ι) (r s : ℕ) : CurrentRel (comm k (cg k (.ξ i r)) (cg k (.ξ j s))) 0
  | c3 (sgn : Bool) (i j : ι) (r s : ℕ) :
      CurrentRel (comm k (cg k (.ξ i r)) (xpm k sgn j s))
        (((if sgn then D.cartan i j else -D.cartan i j : ℤ) : k) • xpm k sgn j (r + s))
  | c4 (sgn : Bool) (i j : ι) (r s : ℕ) :
      CurrentRel (comm k (xpm k sgn i (r + 1)) (xpm k sgn j s))
        (comm k (xpm k sgn i r) (xpm k sgn j (s + 1)))
  | c5 (i j : ι) (r s : ℕ) :
      CurrentRel (comm k (cg k (.xp i r)) (cg k (.xm j s)))
        (if i = j then cg k (.ξ i (r + s)) else 0)
  | c6a (sgn : Bool) (i j : ι) (r s : ℕ) (h : D.cartan i j = 0) :
      CurrentRel (comm k (xpm k sgn i r) (xpm k sgn j s)) 0
  | c6b (sgn : Bool) (i j : ι) (r₁ r₂ s : ℕ) (h : D.cartan i j = -1) :
      CurrentRel (comm k (xpm k sgn i r₁) (comm k (xpm k sgn i r₂) (xpm k sgn j s))) 0

/-- The current algebra `C_k𝔤` presented by (C1)–(C6b) (README §6.1). Over `ℚ` this is
Beliakova–Habiro–Lauda–Webster's `C_ℚ𝔤`; the integral form `C_ℤ𝔤` generated by divided powers is a
subring of it, not this algebra over `ℤ`. -/
abbrev CurrentAlgebra : Type _ := RingQuot (CurrentRel k D)

/-- A simply laced Cartan datum: `aᵢⱼ ∈ {0, −1}` for `i ≠ j`, and every `dᵢ = 1`. -/
def SimplyLaced : Prop :=
  (∀ i j, i ≠ j → D.cartan i j = 0 ∨ D.cartan i j = -1) ∧ ∀ i, D.symmetrizer i = 1

/-- The Chevalley generator `eᵢ` of `Matrix.ToLieAlgebra k A`. -/
def chevE (i : ι) : Matrix.ToLieAlgebra k D.cartan :=
  LieSubmodule.Quotient.mk (FreeLieAlgebra.of k (CartanMatrix.Generators.E i))

/-- The Chevalley generator `fᵢ` of `Matrix.ToLieAlgebra k A`. -/
def chevF (i : ι) : Matrix.ToLieAlgebra k D.cartan :=
  LieSubmodule.Quotient.mk (FreeLieAlgebra.of k (CartanMatrix.Generators.F i))

/-- The Cartan generator `hᵢ` of `Matrix.ToLieAlgebra k A`. -/
def chevH (i : ι) : Matrix.ToLieAlgebra k D.cartan :=
  LieSubmodule.Quotient.mk (FreeLieAlgebra.of k (CartanMatrix.Generators.H i))

/-- **Drinfeld's presentation of the current algebra** (README §6.1; Beliakova–Habiro–Lauda–
Webster Thm. 3.1). For a simply laced Cartan datum of finite type (positive definite Cartan
matrix) over a field of characteristic zero, there is an isomorphism of `k`-algebras from
`C_k𝔤` to the universal enveloping algebra of `𝔤 ⊗ k[t]`, with `𝔤 = Matrix.ToLieAlgebra k A`,
sending `x⁺_(i,r) ↦ tʳ ⊗ eᵢ`, `x⁻_(i,r) ↦ tʳ ⊗ fᵢ` and `ξ_(i,r) ↦ tʳ ⊗ hᵢ`. -/
theorem drinfeld_presentation [Fintype ι] (k : Type*) [Field k] [CharZero k]
    (D : SymmetrizedCartanMatrix ι) (hD : SimplyLaced D)
    (hfin : (D.cartan.map (Int.cast : ℤ → ℚ)).PosDef) :
    ∃ e : CurrentAlgebra k D ≃ₐ[k]
        UniversalEnvelopingAlgebra k (Polynomial k ⊗[k] Matrix.ToLieAlgebra k D.cartan),
      ∀ i r,
        e (RingQuot.mkAlgHom k _ (cg k (.xp i r))) =
            UniversalEnvelopingAlgebra.ι k ((Polynomial.X ^ r : Polynomial k) ⊗ₜ[k] chevE k D i) ∧
          e (RingQuot.mkAlgHom k _ (cg k (.xm i r))) =
            UniversalEnvelopingAlgebra.ι k ((Polynomial.X ^ r : Polynomial k) ⊗ₜ[k] chevF k D i) ∧
          e (RingQuot.mkAlgHom k _ (cg k (.ξ i r))) =
            UniversalEnvelopingAlgebra.ι k
              ((Polynomial.X ^ r : Polynomial k) ⊗ₜ[k] chevH k D i) := by
  sorry

end Current

end TauCetiRoadmap.TwoKacMoodyAlgebras
