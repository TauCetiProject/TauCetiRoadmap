import Mathlib
import TauCeti.QuantumGroups.QuantumInteger.Basic

/-!
# Kac–Moody algebras, part II: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions needed to state them.

The carriers are those of QuantumEnvelopingAlgebras 0.1–0.2 and 1.0–1.1, restated here with that
roadmap's definitions: the full-lattice `CartanDatum`, the free algebra on the `θᵢ` with its form
and radical, the algebra `Half χ` (the algebra `f` for the bicharacter `χ`), and the algebra `U D q`
with generators `E`, `F`, `Ktorus` over a field `K` with parameter `q`. Kashiwara's normalization
(README, Conventions) is `eᵢ = Kᵢ⁻¹Eᵢ`, `fᵢ = FᵢKᵢ`, `tᵢ = Kᵢ`, with `q = v` over `ℚ(v)` and
crystal limit `v → 0`.

Stated here: the Kashiwara embedding `f → U` and the identification of the two copies of `f`
(0.1); simplicity and uniqueness of `V(λ)` and complete reducibility of `O_int` over every
`(K, q)` (1.2–1.3); the existence and uniqueness of Kashiwara's
operators on modules in `O_int` (2.1); Kashiwara's derivation `e'ᵢ` on `f` (3.1); the existence and
uniqueness of the crystal basis of `V(λ)` (3.3); the balanced triple of `V(λ)`, which gives its
global basis (5.3); the integrality of that global basis over `ℤ[v, v⁻¹]` (5.5); Lusztig's
operators, their comparison with Kashiwara's, bases at `v = ∞`,
based modules, and `V(λ)` as a based module over `ℚ[v, v⁻¹]`, and over `ℤ[v, v⁻¹]` in finite type
(7.1, 7.4, 7.8).

Not statable at the pins:

* the tensor product theorem (2.3) and the classification of signed modules (1.5), whose simple
  objects are `k_σ ⊗ V(λ)`: a module structure on a tensor product needs the coproduct of
  QuantumEnvelopingAlgebras 1.2, and the pullback along the twist `τ_σ` needs an automorphism
  given on generators; both are defined through a relation check that is itself a theorem;
* the crystal basis `(L(∞), B(∞))` of `f` and the rest of the grand loop (3.3): `f` is not a
  `U`-module, and Kashiwara's operators on `f` are defined from the derivations `e'ᵢ`, whose
  existence is a theorem (3.1);
* the strict isomorphism `B_path(λ) ≅ B(λ)` (Layer 4): KacMoody's path crystal (its Layers 5–6)
  is not at the pins;
* the integrality of the global basis of `f` over `ℚ[v, v⁻¹]` and `ℤ[v, v⁻¹]`, almost
  orthonormality and Lusztig's characterization of the canonical basis (5.5–5.6): they need the
  crystal `B(∞)`, the forms `f_(A_ℚ)` and `f_A`, the bar involution of `f` and Lusztig's form on
  `f`, none of which is a definition at the pins;
* Saito's PBW theorem and its consequences (6.2–6.3), including the unitriangularity of the bar
  involution on PBW bases and the PBW route to integrality: the root vectors of
  QuantumEnvelopingAlgebras 2.2 need a reduced expression of the longest element of the Weyl group
  of the datum, which is not at the pins;
* the comparison with Lusztig's divided-power form (6.4): the integral form `U_A`, its
  specialization at `v = 1` and the map `Φ_λ` of QuantumEnvelopingAlgebras 4.2 are constructions
  not at the pins;
* the tensor rule at `v = ∞` (7.2), the quasi-R-matrix `Θ` (7.5), its integrality on based modules
  (7.6) and the canonical bases of tensor products (7.7): they need the module structure on a
  tensor product given by the coproduct, as for 2.3, and `Θ` lives in a completion of `U⁻ ⊗ U⁺`;
* the lowest-weight modules `^ωV(λ)` (7.3–7.4): the automorphism `ω` is defined on generators
  through a relation check that is itself a theorem.
-/

noncomputable section

namespace TauCetiRoadmap.KacMoodyPartII

/-! ## The carriers of QuantumEnvelopingAlgebras 0.1–0.2 and 1.0–1.1 -/

/-- A full-lattice symmetrizable Cartan datum (QuantumEnvelopingAlgebras 0.1): free lattices `X`,
`Y` with a perfect pairing, linearly independent simple roots and coroots, the generalized Cartan
matrix `aᵢⱼ = ⟨αⱼ, hᵢ⟩`, and a positive symmetrizer `dᵢaᵢⱼ = dⱼaⱼᵢ`. -/
structure CartanDatum (ι : Type*) (X : Type*) (Y : Type*)
    [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
    [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y] where
  /-- The perfect pairing `X ≃ Hom(Y, ℤ)`. -/
  pairing : X ≃ₗ[ℤ] (Y →ₗ[ℤ] ℤ)
  /-- The simple roots `αᵢ ∈ X`. -/
  root : ι → X
  /-- The simple coroots `hᵢ ∈ Y`. -/
  coroot : ι → Y
  root_independent : LinearIndependent ℤ root
  coroot_independent : LinearIndependent ℤ coroot
  /-- The generalized Cartan matrix. -/
  cartan : ι → ι → ℤ
  cartan_eq : ∀ i j, cartan i j = pairing (root j) (coroot i)
  diagonal : ∀ i, cartan i i = 2
  offDiagonal : ∀ i j, i ≠ j → cartan i j ≤ 0
  zeroSymmetry : ∀ i j, cartan i j = 0 ↔ cartan j i = 0
  /-- The symmetrizer `dᵢ`. -/
  symmetrizer : ι → ℕ
  symmetrizer_pos : ∀ i, 0 < symmetrizer i
  symmetrizes : ∀ i j,
    (symmetrizer i : ℤ) * cartan i j = (symmetrizer j : ℤ) * cartan j i

namespace CartanDatum

variable {ι : Type*} {X : Type*} {Y : Type*}
  [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y]
  (D : CartanDatum ι X Y)

/-- The pairing value `⟨αᵢ, y⟩`. -/
def pairingValue (i : ι) (y : Y) : ℤ := D.pairing (D.root i) y

/-- The toral direction `dᵢhᵢ`, so that `Kᵢ = K_(dᵢhᵢ)`. -/
def simpleTorus (i : ι) : Y := D.symmetrizer i • D.coroot i

end CartanDatum

/-- The quantum factorial `[r]_q! = [1]_q ⋯ [r]_q`. -/
def qFactorial {K : Type*} [Field K] (q : K) (r : ℕ) : K :=
  ∏ j ∈ Finset.range r, TauCeti.quantumInteger q ((j : ℤ) + 1)

/-- The divided power `x^(r) = x^r / [r]_t!` in any algebra. -/
def dividedPower {K B : Type*} [Field K] [Ring B] [Algebra K B] (t : K) (x : B) (r : ℕ) : B :=
  (qFactorial t r)⁻¹ • x ^ r

section HalfAlgebra

variable {K ι : Type*} [Field K] [DecidableEq ι]

/-- The free associative algebra on the `θᵢ`, with words as a basis. -/
abbrev HalfWordAlgebra (K ι : Type*) [Field K] := MonoidAlgebra K (FreeMonoid ι)

/-- A basis word. -/
def halfWord (w : List ι) : HalfWordAlgebra K ι :=
  MonoidAlgebra.single (FreeMonoid.ofList w) 1

/-- The left skew derivative on words for the bicharacter `χ`:
`Lᵢ(θⱼw) = δᵢⱼ w + χ(αⱼ, αᵢ) θⱼ Lᵢ(w)`. -/
def removeWord (χ : ι → ι → K) (i : ι) : List ι → HalfWordAlgebra K ι
  | [] => 0
  | j :: w => (if j = i then halfWord w else 0) +
      χ j i • (halfWord [j] * removeWord χ i w)

/-- Linear extension of the word derivative. -/
def freeRemove (χ : ι → ι → K) (i : ι) :
    HalfWordAlgebra K ι →ₗ[K] HalfWordAlgebra K ι :=
  (Finsupp.linearCombination K fun w : FreeMonoid ι => removeWord χ i w.toList).comp
    (MonoidAlgebra.coeffLinearEquiv K).toLinearMap

/-- The row of the bilinear form indexed by a word: `B(θᵢw, z) = B(w, Lᵢ z)`, `B(1, z)` the
constant term of `z`. -/
def pairingRow (χ : ι → ι → K) : List ι → Module.Dual K (HalfWordAlgebra K ι)
  | [] => (Finsupp.lapply (1 : FreeMonoid ι)).comp
      (MonoidAlgebra.coeffLinearEquiv K).toLinearMap
  | i :: w => (pairingRow χ w).comp (freeRemove χ i)

/-- The bilinear form on the free algebra (QuantumEnvelopingAlgebras 1.0), defined on words by
`pairingRow`. -/
def freePairing (χ : ι → ι → K) : LinearMap.BilinForm K (HalfWordAlgebra K ι) :=
  (Finsupp.linearCombination K fun w : FreeMonoid ι => pairingRow χ w.toList).comp
    (MonoidAlgebra.coeffLinearEquiv K).toLinearMap

/-- The left radical `J` of `freePairing`. -/
def halfRadical (χ : ι → ι → K) : Submodule K (HalfWordAlgebra K ι) :=
  LinearMap.ker (freePairing χ)

/-- The algebra `f = T/J` for the bicharacter `χ` (QuantumEnvelopingAlgebras 1.0). -/
abbrev Half (χ : ι → ι → K) :=
  RingQuot (fun x y : HalfWordAlgebra K ι => x - y ∈ halfRadical χ)

/-- The image `θᵢ` of a simple generator in `f`. -/
def halfGenerator (χ : ι → ι → K) (i : ι) : Half χ :=
  RingQuot.mkAlgHom K _ (halfWord [i])

end HalfAlgebra

/-- Generators of the free algebra presenting `U`: `Eᵢ`, `Fᵢ` and a toral symbol `K_y` for every
`y ∈ Y`. -/
inductive Generator (ι : Type*) (Y : Type*)
  | E (i : ι)
  | F (i : ι)
  | K (y : Y)

section Presentation

variable {ι : Type*} {X : Type*} {Y : Type*} {K : Type*}
  [AddCommGroup X] [AddCommGroup Y] [Field K]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y]
  [Fintype ι] [DecidableEq ι]
  (D : CartanDatum ι X Y) (q : K)

/-- The bicharacter `χ(αᵢ, αⱼ) = q^(dᵢaᵢⱼ)` of the datum. -/
def cartanBraiding (i j : ι) : K :=
  q ^ ((D.symmetrizer i : ℤ) * D.cartan i j)

/-- The algebra map from the free algebra on the `θᵢ` to the free algebra on `Generator ι Y`
sending `θᵢ` to `g i` (to `Eᵢ` or to `Fᵢ`). -/
def halfToFree (g : ι → Generator ι Y) :
    HalfWordAlgebra K ι →ₐ[K] FreeAlgebra K (Generator ι Y) :=
  (FreeAlgebra.lift K fun i => FreeAlgebra.ι K (g i)).comp
    (FreeAlgebra.equivMonoidAlgebraFreeMonoid (R := K) (X := ι)).symm.toAlgHom

/-- The defining relations of `U` (QuantumEnvelopingAlgebras 1.1): the torus is the group algebra
of `Y`, `K_y` conjugates `Eᵢ` and `Fᵢ` by `q^(±⟨αᵢ, y⟩)`,
`EᵢFⱼ − FⱼEᵢ = δᵢⱼ (Kᵢ − Kᵢ⁻¹)/(qᵢ − qᵢ⁻¹)`, and the radical of the form vanishes under both
`θᵢ ↦ Eᵢ` and `θᵢ ↦ Fᵢ`. -/
inductive Relation : FreeAlgebra K (Generator ι Y) → FreeAlgebra K (Generator ι Y) → Prop
  | torusUnit : Relation (FreeAlgebra.ι K (.K 0)) 1
  | torusMul (y z : Y) :
      Relation (FreeAlgebra.ι K (.K y) * FreeAlgebra.ι K (.K z)) (FreeAlgebra.ι K (.K (y + z)))
  | conjugateE (y : Y) (i : ι) :
      Relation (FreeAlgebra.ι K (.K y) * FreeAlgebra.ι K (.E i) * FreeAlgebra.ι K (.K (-y)))
        ((q ^ D.pairingValue i y) • FreeAlgebra.ι K (.E i))
  | conjugateF (y : Y) (i : ι) :
      Relation (FreeAlgebra.ι K (.K y) * FreeAlgebra.ι K (.F i) * FreeAlgebra.ι K (.K (-y)))
        ((q ^ (-(D.pairingValue i y))) • FreeAlgebra.ι K (.F i))
  | commutator (i j : ι) :
      Relation
        (FreeAlgebra.ι K (.E i) * FreeAlgebra.ι K (.F j) -
          FreeAlgebra.ι K (.F j) * FreeAlgebra.ι K (.E i))
        (if i = j then
          (q ^ D.symmetrizer i - (q ^ D.symmetrizer i)⁻¹)⁻¹ •
            (FreeAlgebra.ι K (.K (D.simpleTorus i)) - FreeAlgebra.ι K (.K (-(D.simpleTorus i))))
        else 0)
  | positive (x : HalfWordAlgebra K ι) (hx : x ∈ halfRadical (cartanBraiding D q)) :
      Relation (halfToFree Generator.E x) 0
  | negative (x : HalfWordAlgebra K ι) (hx : x ∈ halfRadical (cartanBraiding D q)) :
      Relation (halfToFree Generator.F x) 0

/-- The quantized enveloping algebra `U_q(A, X, Y)` of QuantumEnvelopingAlgebras 1.1. -/
abbrev U := RingQuot (Relation D q)

/-- The generator `Eᵢ` of `U`. -/
def E (i : ι) : U D q := RingQuot.mkAlgHom K (Relation D q) (FreeAlgebra.ι K (.E i))
/-- The generator `Fᵢ` of `U`. -/
def F (i : ι) : U D q := RingQuot.mkAlgHom K (Relation D q) (FreeAlgebra.ι K (.F i))
/-- The toral generator `K_y` of `U`. -/
def Ktorus (y : Y) : U D q := RingQuot.mkAlgHom K (Relation D q) (FreeAlgebra.ι K (.K y))
/-- `Kᵢ = K_(dᵢhᵢ)`. -/
def Ki (i : ι) : U D q := Ktorus D q (D.simpleTorus i)
/-- `Kᵢ⁻¹ = K_(−dᵢhᵢ)`. -/
def KiInv (i : ι) : U D q := Ktorus D q (-(D.simpleTorus i))

end Presentation

/-! ## Layer 0: Kashiwara's normalization and the scalar rings -/

section Kashiwara

variable {ι : Type*} {X : Type*} {Y : Type*} {K : Type*} [Field K]
  [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y]
  (D : CartanDatum ι X Y) (q : K)

/-- `⟨hᵢ, λ⟩` for a weight `λ ∈ X`. -/
def coweight (i : ι) (lam : X) : ℤ := D.pairing lam (D.coroot i)

/-- Kashiwara's `eᵢ = Kᵢ⁻¹Eᵢ`. -/
def kE (i : ι) : U D q := KiInv D q i * E D q i

/-- Kashiwara's `fᵢ = FᵢKᵢ`. -/
def kF (i : ι) : U D q := F D q i * Ki D q i

/-- Kashiwara's `U⁻`: the algebra `f` built for the bicharacter `q^(−dᵢaᵢⱼ)`, whose radical is
that for `q^(dᵢaᵢⱼ)` (QuantumEnvelopingAlgebras 1.0). Its generator `θᵢ` is Kashiwara's `fᵢ`. -/
abbrev KMinus := Half (cartanBraiding D q⁻¹)

/-- The generator `θᵢ` of `KMinus`. -/
def kθ (i : ι) : KMinus D q := halfGenerator (cartanBraiding D q⁻¹) i

/-- **The two copies of `f` coincide** (0.1): the forms of QuantumEnvelopingAlgebras 1.0 for
`q^(−dᵢaᵢⱼ)` and `q^(dᵢaᵢⱼ)` have the same radical, so `θᵢ ↦ θᵢ` is an algebra isomorphism from
Kashiwara's `U⁻` onto QuantumEnvelopingAlgebras' `f`, the copy its 1.3 identifies with `U⁻`. It
fixes every divided power `θᵢ^(n)`, so it carries `f_A` onto `f_A`. -/
theorem exists_kMinusEquivHalf (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) :
    ∃ e : KMinus D q ≃ₐ[K] Half (cartanBraiding D q),
      ∀ i, e (kθ D q i) = halfGenerator (cartanBraiding D q) i := by
  sorry

/-- **The Kashiwara embedding** (0.1): `θᵢ ↦ fᵢ = FᵢKᵢ` is an injective algebra map `f → U`, and
`θ_(i₁)⋯θ_(iₙ) ↦ q^(c(β)) F_(i₁)⋯F_(iₙ) K_(κβ)` with `c(β) = Σ nᵢdᵢ − (β,β)/2`. -/
theorem exists_kashiwaraEmbedding (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) :
    ∃ κ : KMinus D q →ₐ[K] U D q, Function.Injective κ ∧ ∀ i, κ (kθ D q i) = kF D q i := by
  sorry

end Kashiwara

/-- The parameter `v` of `ℚ(v)`. In Kashiwara's normalization `q = v`. -/
abbrev v : RatFunc ℚ := RatFunc.X

/-- `A₀ ⊂ ℚ(v)`: rational functions without a pole at `v = 0` (Kashiwara's `A`, Banff §3.1). -/
def A₀ : Subring (RatFunc ℚ) := ((Polynomial.idealX ℚ).valuation (RatFunc ℚ)).integer

/-- `A_∞ ⊂ ℚ(v)`: rational functions without a pole at `v = ∞` (Kashiwara 1993, §2.1). -/
def Ainf : Subring (RatFunc ℚ) :=
  letI := Classical.decEq (RatFunc ℚ); (RatFunc.inftyValuation ℚ).integer

/-- The Laurent polynomials `ℚ[v, v⁻¹]` inside `ℚ(v)`. -/
def laurentQ : Subalgebra ℚ (RatFunc ℚ) := Algebra.adjoin ℚ {v, v⁻¹}

/-- The Laurent polynomials `A = ℤ[v, v⁻¹]` inside `ℚ(v)`. -/
def laurentZ : Subring (RatFunc ℚ) := Subring.closure {v, v⁻¹}

/-- The bar involution of `ℚ(v)`, `v ↦ v⁻¹`: the lift of `Polynomial.aeval v⁻¹`, which is
injective because `v⁻¹` is transcendental over `ℚ`. -/
def barRat : RatFunc ℚ →+* RatFunc ℚ :=
  RatFunc.liftRingHom (Polynomial.aeval (v⁻¹ : RatFunc ℚ)).toRingHom (by
    have ht : Transcendental ℚ (v⁻¹ : RatFunc ℚ) := fun h => by
      have h' := (IsAlgebraic.inv_iff (R := ℚ) (x := (RatFunc.X : RatFunc ℚ))).mp h
      exact RatFunc.transcendental_X (K := ℚ) (by convert h'; exact Subsingleton.elim _ _)
    exact nonZeroDivisors_le_comap_nonZeroDivisors_of_injective _
      (transcendental_iff_injective.mp ht))

/-- The element `v` of `A₀`: the valuation at `v = 0` of `v` is `exp (−1) ≤ 1`. -/
def vA₀ : A₀ :=
  ⟨v, by
    change (Polynomial.idealX ℚ).valuation (RatFunc ℚ) RatFunc.X ≤ 1
    rw [Polynomial.valuation_X_eq_neg_one]
    exact WithZero.exp_le_one_iff.mpr (by norm_num)⟩

/-! ## Layer 1: type-1 weight modules, `O_int` and `V(λ)` -/

section Modules

variable {ι : Type*} {X : Type*} {Y : Type*} {K : Type*} [Field K]
  [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y]
  (D : CartanDatum ι X Y) (q : K)
  (M : Type*) [AddCommGroup M] [Module (U D q) M] [Module K M] [IsScalarTower K (U D q) M]

/-- The `K`-linear action of an element of `U` on `M`. -/
def act (u : U D q) : Module.End K M where
  toFun m := u • m
  map_add' := smul_add u
  map_smul' c m := by
    simp only [RingHom.id_apply]
    rw [← smul_one_smul (U D q) c m, ← mul_smul, ← smul_eq_mul, ← smul_one_smul (U D q) c (u • m),
      ← mul_smul]
    simp

/-- The type-1 weight space `M_λ`: the vectors on which every `K_y` acts by `q^⟨λ, y⟩`. -/
def weightSpace (lam : X) : Submodule K M :=
  ⨅ y : Y, Module.End.eigenspace (act D q M (Ktorus D q y)) (q ^ D.pairing lam y)

/-- A type-1 weight module: the type-1 weight spaces span `M`. -/
def IsTypeOneWeightModule : Prop := ⨆ lam : X, weightSpace D q M lam = ⊤

/-- Integrability (Kashiwara 1993, §1.3): a type-1 weight module on which every `Eᵢ` and `Fᵢ` acts
locally nilpotently. -/
def IsIntegrable : Prop :=
  IsTypeOneWeightModule D q M ∧
    ∀ i (m : M), (∃ n : ℕ, (E D q i) ^ n • m = 0) ∧ (∃ n : ℕ, (F D q i) ^ n • m = 0)

/-- Kashiwara's `O_int` (Banff Definition 2.3; Kashiwara 1993, §1.3): integrable modules in which
every vector is killed by all words of some length in the `Eᵢ`. Weight spaces may be
infinite-dimensional. -/
def InOint : Prop :=
  IsIntegrable D q M ∧
    ∀ m : M, ∃ l : ℕ, ∀ w : List ι, w.length = l → (w.map (E D q)).prod • m = 0

/-- Dominance of a weight `λ ∈ X`: `⟨λ, hᵢ⟩ ≥ 0` for all `i`. -/
def IsDominant (lam : X) : Prop := ∀ i, 0 ≤ coweight D i lam

/-- The defining relations of `V(λ)` (Banff §2.4): `K_y − q^⟨λ,y⟩`, `Eᵢ` and
`Fᵢ^(⟨λ,hᵢ⟩+1)`. -/
def integrableRelations (lam : X) : Set (U D q) :=
  Set.range (fun y : Y => Ktorus D q y - algebraMap K (U D q) (q ^ D.pairing lam y)) ∪
    Set.range (E D q) ∪
    Set.range (fun i : ι => (F D q i) ^ ((coweight D i lam).toNat + 1))

/-- The universal integrable highest-weight module `V(λ) = U / (left ideal of the relations)`. -/
abbrev IrreducibleIntegrable (lam : X) :=
  U D q ⧸ Submodule.span (U D q) (integrableRelations D q lam)

/-- **`V(λ)` is simple** (1.2) for every `(K, q)` of QuantumEnvelopingAlgebras' conventions:
from the character formula of QuantumEnvelopingAlgebras 2.3. -/
theorem isSimpleModule_irreducibleIntegrable (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (lam : X) (hlam : IsDominant D lam) :
    IsSimpleModule (U D q) (IrreducibleIntegrable D q lam) := by
  sorry

/-- **Uniqueness of `V(λ)`** (1.2): a type-1 integrable module generated by a nonzero vector `u` of
weight `λ` with `Eᵢu = 0` for every `i` has `λ` dominant and is isomorphic to `V(λ)` by
`u_λ ↦ u`. -/
theorem exists_linearEquiv_irreducibleIntegrable (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (hM : IsIntegrable D q M)
    (lam : X) (u : M) (hu : u ∈ weightSpace D q M lam) (hu0 : u ≠ 0)
    (hE : ∀ i, E D q i • u = 0) (hgen : Submodule.span (U D q) {u} = ⊤) :
    IsDominant D lam ∧ ∃ e : IrreducibleIntegrable D q lam ≃ₗ[U D q] M,
      e (Submodule.Quotient.mk 1) = u := by
  sorry

/-- **Complete reducibility of `O_int`** (1.3): every module in `O_int` is semisimple and each
simple submodule is some `V(λ)` with `λ` dominant. -/
theorem completeReducibility_Oint (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (hM : InOint D q M) :
    IsSemisimpleModule (U D q) M ∧
      ∀ N : Submodule (U D q) M, IsSimpleModule (U D q) N →
        ∃ lam : X, IsDominant D lam ∧ Nonempty (N ≃ₗ[U D q] IrreducibleIntegrable D q lam) := by
  sorry

/-! ## Layer 2: Kashiwara operators and crystal bases -/

/-- The characterizing property of **Kashiwara's operators** `ẽᵢ = eT`, `f̃ᵢ = fT` (2.1): for a
vector `u ∈ M_λ` with its string decomposition `u = Σₙ fᵢ^(n) uₙ`, where `uₙ ∈ M_(λ+nαᵢ)`,
`eᵢuₙ = 0` and `uₙ = 0` unless `n ≤ ⟨hᵢ, λ + nαᵢ⟩` (1.1), `f̃ᵢ u = Σₙ fᵢ^(n+1) uₙ` and
`ẽᵢ u = Σ_(n≥1) fᵢ^(n−1) uₙ` (Kashiwara 1993 (3.1.1)). The divided powers are
`fᵢ^(n) = fᵢⁿ / [n]_(qᵢ)!`. Without the bound on `n` the decomposition is not unique: a vector `w`
with `eᵢw = fᵢw = 0` gives `0 = fᵢ^(1)w`. -/
def IsKashiwaraOperators (i : ι) (eT fT : Module.End K M) : Prop :=
  ∀ (lam : X) (u : M) (_ : u ∈ weightSpace D q M lam) (us : ℕ →₀ M),
    (∀ n : ℕ, us n ∈ weightSpace D q M (lam + n • D.root i)) →
    (∀ n, kE D q i • us n = 0) →
    (∀ n : ℕ, us n ≠ 0 → (n : ℤ) ≤ coweight D i (lam + n • D.root i)) →
    u = us.sum (fun n w => dividedPower (q ^ D.symmetrizer i) (kF D q i) n • w) →
    fT u = us.sum (fun n w => dividedPower (q ^ D.symmetrizer i) (kF D q i) (n + 1) • w) ∧
    eT u = us.sum (fun n w =>
      if n = 0 then 0 else dividedPower (q ^ D.symmetrizer i) (kF D q i) (n - 1) • w)

/-- **Kashiwara's operators exist and are unique** on every module in `O_int` (2.1), over every
`(K, q)` of the conventions: the string decomposition exists and is unique (1.1), and the
operators are extended linearly over the weight decomposition. -/
theorem existsUnique_kashiwaraOperators (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (hM : InOint D q M) (i : ι) :
    ∃! ef : Module.End K M × Module.End K M, IsKashiwaraOperators D q M i ef.1 ef.2 := by
  sorry

/-! ## Layer 7: Lusztig's operators -/

/-- The characterizing property of **Lusztig's operators** `Ẽᵢ = eT`, `F̃ᵢ = fT` (7.1): for a
vector `u ∈ M_λ` written `u = Σₙ Fᵢ^(n) uₙ` with `uₙ ∈ M_(λ+nαᵢ)`, `Eᵢuₙ = 0` and `uₙ = 0` unless
`n ≤ ⟨hᵢ, λ + nαᵢ⟩`, `F̃ᵢ u = Σₙ Fᵢ^(n+1) uₙ` and `Ẽᵢ u = Σ_(n≥1) Fᵢ^(n−1) uₙ`. These are the
operators of `IsKashiwaraOperators` with Lusztig's `Fᵢ` in place of Kashiwara's `fᵢ = FᵢKᵢ`. -/
def IsLusztigOperators (i : ι) (eT fT : Module.End K M) : Prop :=
  ∀ (lam : X) (u : M) (_ : u ∈ weightSpace D q M lam) (us : ℕ →₀ M),
    (∀ n : ℕ, us n ∈ weightSpace D q M (lam + n • D.root i)) →
    (∀ n, E D q i • us n = 0) →
    (∀ n : ℕ, us n ≠ 0 → (n : ℤ) ≤ coweight D i (lam + n • D.root i)) →
    u = us.sum (fun n w => dividedPower (q ^ D.symmetrizer i) (F D q i) n • w) →
    fT u = us.sum (fun n w => dividedPower (q ^ D.symmetrizer i) (F D q i) (n + 1) • w) ∧
    eT u = us.sum (fun n w =>
      if n = 0 then 0 else dividedPower (q ^ D.symmetrizer i) (F D q i) (n - 1) • w)

/-- **Lusztig's operators exist and are unique** on every integrable module (7.1), over every
`(K, q)` of the conventions. -/
theorem existsUnique_lusztigOperators (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (hM : IsIntegrable D q M) (i : ι) :
    ∃! ef : Module.End K M × Module.End K M, IsLusztigOperators D q M i ef.1 ef.2 := by
  sorry

/-- **Kashiwara's and Lusztig's operators differ by a power of `qᵢ`** (7.1): on `M_λ`,
`f̃ᵢ = qᵢ^⟨hᵢ,λ⟩ F̃ᵢ` and `ẽᵢ = qᵢ^(−⟨hᵢ,λ⟩−2) Ẽᵢ`, from `fᵢ^(n) = qᵢ^(−n(n−1)) Fᵢ^(n) Kᵢⁿ`. -/
theorem kashiwaraOperators_eq_lusztigOperators (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (hM : IsIntegrable D q M) (i : ι)
    (eK fK eL fL : Module.End K M) (hK : IsKashiwaraOperators D q M i eK fK)
    (hL : IsLusztigOperators D q M i eL fL) (lam : X) (u : M) (hu : u ∈ weightSpace D q M lam) :
    fK u = ((q ^ D.symmetrizer i) ^ coweight D i lam) • fL u ∧
      eK u = ((q ^ D.symmetrizer i) ^ (-(coweight D i lam + 2))) • eL u := by
  sorry

end Modules

/-! ## Layer 3: Kashiwara's derivation and the crystal basis of `V(λ)` -/

section Derivation

variable {ι : Type*} {X : Type*} {Y : Type*} {K : Type*} [Field K]
  [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y]
  (D : CartanDatum ι X Y) (q : K)

/-- **Kashiwara's derivation** `e'ᵢ` on `U⁻` (3.1): the unique linear map with `e'ᵢ(1) = 0` and
`e'ᵢ(θⱼ x) = δᵢⱼ x + qᵢ^(−aᵢⱼ) θⱼ e'ᵢ(x)`; it is QuantumEnvelopingAlgebras' left skew derivative for
the bicharacter `q^(−dᵢaᵢⱼ)`. -/
theorem existsUnique_kashiwaraDeriv (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (i : ι) :
    ∃! e' : KMinus D q →ₗ[K] KMinus D q, e' 1 = 0 ∧ ∀ j x,
      e' (kθ D q j * x) = (if i = j then x else 0) +
        ((q ^ D.symmetrizer i) ^ (-D.cartan i j)) • (kθ D q j * e' x) := by
  sorry

end Derivation

section CrystalBasis

variable {ι : Type*} {X : Type*} {Y : Type*}
  [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y]
  (D : CartanDatum ι X Y)

/-- A **crystal basis** of `M` at `v = 0` in Kashiwara's lower sense (2.2; Kashiwara 1993,
Definitions 3.1.2–3.1.3; Banff Definition 4.1), for given Kashiwara operators `ẽᵢ = eT i`,
`f̃ᵢ = fT i`: a free `A₀`-lattice `L` spanning `M`, graded by weights and stable under the
operators, with a family of weight vectors `b ∈ L` whose classes form a `ℚ`-basis of `L/vL`, on
which the operators act by `B ∪ {0}` modulo `vL`, with `f̃ᵢb ≡ b'` iff `ẽᵢb' ≡ b`. -/
structure CrystalBasis (M : Type*) [AddCommGroup M] [Module (U D v) M] [Module (RatFunc ℚ) M]
    [IsScalarTower (RatFunc ℚ) (U D v) M] (eT fT : ι → Module.End (RatFunc ℚ) M) where
  L : Submodule A₀ M
  free : Module.Free A₀ L
  spans : Submodule.span (RatFunc ℚ) (L : Set M) = ⊤
  graded : ∀ m ∈ L, ∃ s : Finset X, ∃ ms : X → M,
    (∀ lam, ms lam ∈ L ∧ ms lam ∈ weightSpace D v M lam) ∧ m = ∑ lam ∈ s, ms lam
  stable (i : ι) (m : M) : m ∈ L → eT i m ∈ L ∧ fT i m ∈ L
  B : Set M
  B_sub : B ⊆ L
  B_weight : ∀ b ∈ B, ∃ lam, b ∈ weightSpace D v M lam
  B_spans : ∀ m ∈ L, ∃ c : B →₀ A₀,
    m - c.sum (fun b a => a • (b : M)) ∈ (Ideal.span {vA₀} : Ideal A₀) • L
  B_independent : ∀ c : B →₀ A₀,
    c.sum (fun b a => a • (b : M)) ∈ (Ideal.span {vA₀} : Ideal A₀) • L →
    ∀ b, c b ∈ Ideal.span {vA₀}
  e_B (i : ι) (b : M) : b ∈ B → eT i b ∈ (Ideal.span {vA₀} : Ideal A₀) • L ∨
    ∃ b' ∈ B, eT i b - b' ∈ (Ideal.span {vA₀} : Ideal A₀) • L
  f_B (i : ι) (b : M) : b ∈ B → fT i b ∈ (Ideal.span {vA₀} : Ideal A₀) • L ∨
    ∃ b' ∈ B, fT i b - b' ∈ (Ideal.span {vA₀} : Ideal A₀) • L
  f_iff_e (i : ι) (b b' : M) : b ∈ B → b' ∈ B →
    (fT i b - b' ∈ (Ideal.span {vA₀} : Ideal A₀) • L ↔
      eT i b' - b ∈ (Ideal.span {vA₀} : Ideal A₀) • L)

/-- The highest-weight vector `u_λ` of `V(λ)`. -/
def highestVector (lam : X) : IrreducibleIntegrable D v lam :=
  Submodule.Quotient.mk 1

/-- The lattice `L(λ)` (3.2): the `A₀`-span of all `f̃_(i₁)⋯f̃_(iₗ)u_λ`, for operators
`f̃ᵢ = fT i` on `V(λ)`. -/
def crystalLattice (lam : X) (fT : ι → Module.End (RatFunc ℚ) (IrreducibleIntegrable D v lam)) :
    Submodule A₀ (IrreducibleIntegrable D v lam) :=
  Submodule.span A₀ {m | ∃ w : List ι, m = (w.map fT).prod (highestVector D lam)}

/-- **Existence and uniqueness of the crystal basis of `V(λ)`** (3.3; Banff Theorem 4.2): for the
Kashiwara operators of 2.1 there is a crystal basis whose lattice is `L(λ)`; any crystal basis
whose weight-`λ` part lies in `A₀u_λ` and whose `B` contains `u_λ` has the same lattice. -/
theorem existsUnique_crystalBasis_irreducible (lam : X) (hlam : IsDominant D lam)
    (eT fT : ι → Module.End (RatFunc ℚ) (IrreducibleIntegrable D v lam))
    (hop : ∀ i, IsKashiwaraOperators D v (IrreducibleIntegrable D v lam) i (eT i) (fT i)) :
    ∃ cb : CrystalBasis D (IrreducibleIntegrable D v lam) eT fT,
      cb.L = crystalLattice D lam fT ∧
      ∀ cb' : CrystalBasis D (IrreducibleIntegrable D v lam) eT fT,
        (∀ m ∈ cb'.L, m ∈ weightSpace D v _ lam →
          ∃ a : A₀, m = a • highestVector D lam) →
        highestVector D lam ∈ cb'.B → cb'.L = cb.L := by
  sorry

/-! ## Layer 5: balanced triples and the global basis of `V(λ)` -/

/-- A **balanced triple** (5.1; Kashiwara 1993, Definition 2.1.2 with Lemma 2.1.1): a
`ℚ[v, v⁻¹]`-form `V_ℚ`, an `A₀`-lattice `L₀` and an `A_∞`-lattice `L_∞` of `V`, each spanning `V`
over `ℚ(v)`, such that `E = V_ℚ ∩ L₀ ∩ L_∞` maps isomorphically onto `L₀ / vL₀`: every element of
`L₀` is congruent modulo `vL₀` to a unique element of `E`. -/
def IsBalancedTriple {V : Type*} [AddCommGroup V] [Module (RatFunc ℚ) V]
    (VQ : Submodule laurentQ V) (L0 : Submodule A₀ V) (Linf : Submodule Ainf V) : Prop :=
  Submodule.span (RatFunc ℚ) (VQ : Set V) = ⊤ ∧
    Submodule.span (RatFunc ℚ) (L0 : Set V) = ⊤ ∧
    Submodule.span (RatFunc ℚ) (Linf : Set V) = ⊤ ∧
    ∀ m ∈ L0, ∃! x : V, x ∈ VQ ∧ x ∈ L0 ∧ x ∈ Linf ∧ m - x ∈ (Ideal.span {vA₀} : Ideal A₀) • L0

/-- **The global basis of `V(λ)`** (5.3; Banff Theorem 12.1; Kashiwara 1993 (4.2.1)–(4.2.3)): for
the crystal lattice `L(λ)` of 3.3, built from the Kashiwara operators of 2.1, the bar involution
`β` of `V(λ)` (semilinear for `v ↦ v⁻¹`, fixing `u_λ` and commuting with every `fᵢ`) and
`V_ℚ(λ) = U⁻_ℚ u_λ` (the `ℚ[v,v⁻¹]`-span of all `fᵢ`-divided-power words on `u_λ`), the triple
`(V_ℚ(λ), L(λ), β(L(λ)))` is balanced. -/
theorem isBalancedTriple_irreducible (lam : X) (hlam : IsDominant D lam)
    (eT fT : ι → Module.End (RatFunc ℚ) (IrreducibleIntegrable D v lam))
    (hop : ∀ i, IsKashiwaraOperators D v (IrreducibleIntegrable D v lam) i (eT i) (fT i))
    (β : IrreducibleIntegrable D v lam →+ IrreducibleIntegrable D v lam)
    (hβ : β (highestVector D lam) = highestVector D lam ∧
      (∀ (c : RatFunc ℚ) m, β (c • m) = barRat c • β m) ∧
      ∀ i m, β (kF D v i • m) = kF D v i • β m) :
    ∃ VQ : Submodule laurentQ (IrreducibleIntegrable D v lam),
      ∃ Linf : Submodule Ainf (IrreducibleIntegrable D v lam),
        VQ = Submodule.span laurentQ {m | ∃ (w : List (ι × ℕ)), m =
          (w.map (fun p => dividedPower (v ^ D.symmetrizer p.1) (kF D v p.1) p.2)).prod •
            highestVector D lam} ∧
        (Linf : Set _) = β '' (crystalLattice D lam fT : Set _) ∧
        IsBalancedTriple VQ (crystalLattice D lam fT) Linf := by
  sorry

/-- **Integrality of the global basis of `V(λ)`** (5.5; Kashiwara 1991, §7 and Theorem 7 with
`n = 0`, over `ℤ[q, q⁻¹]`): for every symmetrizable datum, the Weyl lattice `V_A(λ) = U⁻_A u_λ` (the
`ℤ[v, v⁻¹]`-span of all `fᵢ`-divided-power words on `u_λ`) has an `A`-basis of `β`-invariant
vectors of the crystal lattice `L(λ)`, each congruent modulo `vL(λ)` to a Kashiwara-operator word
on `u_λ`: the nonzero `G_λ(b)`. -/
theorem exists_integralBasis_irreducible (lam : X) (hlam : IsDominant D lam)
    (eT fT : ι → Module.End (RatFunc ℚ) (IrreducibleIntegrable D v lam))
    (hop : ∀ i, IsKashiwaraOperators D v (IrreducibleIntegrable D v lam) i (eT i) (fT i))
    (β : IrreducibleIntegrable D v lam →+ IrreducibleIntegrable D v lam)
    (hβ : β (highestVector D lam) = highestVector D lam ∧
      (∀ (c : RatFunc ℚ) m, β (c • m) = barRat c • β m) ∧
      ∀ i m, β (kF D v i • m) = kF D v i • β m) :
    ∃ (κ : Type) (G : κ → IrreducibleIntegrable D v lam),
      LinearIndependent laurentZ G ∧
      Submodule.span laurentZ (Set.range G) = Submodule.span laurentZ {m | ∃ (w : List (ι × ℕ)),
        m = (w.map (fun p => dividedPower (v ^ D.symmetrizer p.1) (kF D v p.1) p.2)).prod •
          highestVector D lam} ∧
      ∀ k, G k ∈ crystalLattice D lam fT ∧ β (G k) = G k ∧
        ∃ w : List ι, G k - (w.map fT).prod (highestVector D lam) ∈
          (Ideal.span {vA₀} : Ideal A₀) • crystalLattice D lam fT := by
  sorry

/-! ## Layer 7: bases at `v = ∞` and based modules -/

/-- A **basis at `v = ∞`** (7.1) for given Lusztig operators `Ẽᵢ = eT i`, `F̃ᵢ = fT i`: a free
`A_∞`-lattice `L` spanning `M`, graded by weights and stable under the operators, with a family `B`
of weight vectors of `L` whose classes form a `ℚ`-basis of `L/v⁻¹L`, on which the operators act by
`B ∪ {0}` modulo `v⁻¹L`, with `F̃ᵢb ≡ b'` iff `Ẽᵢb' ≡ b`. Membership `x ∈ v⁻¹L` is written
`v • x ∈ L`. -/
structure BasisAtInfty (M : Type*) [AddCommGroup M] [Module (U D v) M] [Module (RatFunc ℚ) M]
    [IsScalarTower (RatFunc ℚ) (U D v) M] (eT fT : ι → Module.End (RatFunc ℚ) M) where
  L : Submodule Ainf M
  free : Module.Free Ainf L
  spans : Submodule.span (RatFunc ℚ) (L : Set M) = ⊤
  graded : ∀ m ∈ L, ∃ s : Finset X, ∃ ms : X → M,
    (∀ lam, ms lam ∈ L ∧ ms lam ∈ weightSpace D v M lam) ∧ m = ∑ lam ∈ s, ms lam
  stable (i : ι) (m : M) : m ∈ L → eT i m ∈ L ∧ fT i m ∈ L
  B : Set M
  B_sub : B ⊆ L
  B_weight : ∀ b ∈ B, ∃ lam, b ∈ weightSpace D v M lam
  B_spans : ∀ m ∈ L, ∃ c : B →₀ ℚ,
    v • (m - c.sum (fun b a => (a : RatFunc ℚ) • (b : M))) ∈ L
  B_independent : ∀ c : B →₀ ℚ, v • c.sum (fun b a => (a : RatFunc ℚ) • (b : M)) ∈ L → c = 0
  e_B (i : ι) (b : M) : b ∈ B → v • eT i b ∈ L ∨ ∃ b' ∈ B, v • (eT i b - b') ∈ L
  f_B (i : ι) (b : M) : b ∈ B → v • fT i b ∈ L ∨ ∃ b' ∈ B, v • (fT i b - b') ∈ L
  f_iff_e (i : ι) (b b' : M) : b ∈ B → b' ∈ B →
    (v • (fT i b - b') ∈ L ↔ v • (eT i b' - b) ∈ L)

/-- A **based module** over `R = 𝕜[v, v⁻¹]` (7.4; Lusztig 1993, 27.1.2, conditions (a)–(d), with
integrability in place of finite dimension as in Bao–Wang 2016, §2.1), for given Lusztig operators
`Ẽᵢ = eT i`, `F̃ᵢ = fT i`: on an integrable type-1 weight module `M`, a `ℚ(v)`-basis `B` of weight
vectors whose `R`-span is stable under every `Eᵢ^(n)` and `Fᵢ^(n)` (equivalently under `U̇_R`,
whose idempotents act by weight projections), a map `ψ_M` semilinear for `v ↦ v⁻¹`, fixing `B`
and compatible with Lusztig's `ψ` on the generators, and a basis at `v = ∞` whose lattice is the
`A_∞`-span of `B` and whose basis is `B`. -/
structure BasedModule (R : Subring (RatFunc ℚ)) (M : Type*) [AddCommGroup M] [Module (U D v) M]
    [Module (RatFunc ℚ) M] [IsScalarTower (RatFunc ℚ) (U D v) M]
    (eT fT : ι → Module.End (RatFunc ℚ) M) where
  integrable : IsIntegrable D v M
  B : Set M
  B_linearIndependent : LinearIndependent (RatFunc ℚ) ((↑) : B → M)
  B_spans : Submodule.span (RatFunc ℚ) B = ⊤
  B_weight : ∀ b ∈ B, ∃ lam, b ∈ weightSpace D v M lam
  stable_E (i : ι) (n : ℕ) (m : M) : m ∈ Submodule.span R B →
    dividedPower (v ^ D.symmetrizer i) (E D v i) n • m ∈ Submodule.span R B
  stable_F (i : ι) (n : ℕ) (m : M) : m ∈ Submodule.span R B →
    dividedPower (v ^ D.symmetrizer i) (F D v i) n • m ∈ Submodule.span R B
  psi : M →+ M
  psi_B : ∀ b ∈ B, psi b = b
  psi_smul : ∀ (c : RatFunc ℚ) (m : M), psi (c • m) = barRat c • psi m
  psi_E : ∀ (i : ι) (m : M), psi (E D v i • m) = E D v i • psi m
  psi_F : ∀ (i : ι) (m : M), psi (F D v i • m) = F D v i • psi m
  psi_K : ∀ (y : Y) (m : M), psi (Ktorus D v y • m) = Ktorus D v (-y) • psi m
  atInfty : BasisAtInfty D M eT fT
  atInfty_L : atInfty.L = Submodule.span Ainf B
  atInfty_B : atInfty.B = B

/-- **`V(λ)` is a based module over `ℚ[v, v⁻¹]`** (7.4) for every symmetrizable datum: its basis is
`{G(b)⁻u_λ}` (5.6), whose `ℚ[v, v⁻¹]`-span is `U⁻_(A_ℚ)u_λ` (5.2), with `ψ_M = ψ_λ`, and whose
`A_∞`-span is a basis at `v = ∞` with crystal `B(λ)` (7.1). -/
theorem exists_basedModule_irreducible (lam : X) (hlam : IsDominant D lam)
    (eT fT : ι → Module.End (RatFunc ℚ) (IrreducibleIntegrable D v lam))
    (hop : ∀ i, IsLusztigOperators D v (IrreducibleIntegrable D v lam) i (eT i) (fT i)) :
    ∃ bm : BasedModule D laurentQ.toSubring (IrreducibleIntegrable D v lam) eT fT,
      highestVector D lam ∈ bm.B := by
  sorry

/-- **In finite type `V(λ)` is a based module over `ℤ[v, v⁻¹]`** (7.8): the basis `{G(b)⁻u_λ}` is
an `A`-basis of `V_A(λ)` (6.3–6.4). Finite type is expressed by the positive definiteness of the
symmetrized Cartan matrix `(dᵢaᵢⱼ)`. -/
theorem exists_basedModule_irreducible_finiteType
    (hfin : (Matrix.of fun i j : ι => ((D.symmetrizer i : ℚ) * D.cartan i j)).PosDef)
    (lam : X) (hlam : IsDominant D lam)
    (eT fT : ι → Module.End (RatFunc ℚ) (IrreducibleIntegrable D v lam))
    (hop : ∀ i, IsLusztigOperators D v (IrreducibleIntegrable D v lam) i (eT i) (fT i)) :
    ∃ bm : BasedModule D laurentZ (IrreducibleIntegrable D v lam) eT fT,
      highestVector D lam ∈ bm.B := by
  sorry

end CrystalBasis

end TauCetiRoadmap.KacMoodyPartII
