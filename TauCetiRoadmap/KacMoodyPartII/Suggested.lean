import Mathlib
import TauCeti.RepresentationTheory.Crystal.Basic
import TauCetiRoadmap.QuantumEnvelopingAlgebras.Suggested

/-!
# KacMoody, Part II: quantum integrable modules, crystal bases and global bases

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
The statements here suggest Lean forms for particular milestones, so that contributors and
reviewers converge on names and signatures; discharging all of them finishes neither a layer nor
the roadmap. `sorry` is allowed in this human-owned roadmap library: these are goals, not proofs.

The carriers are those of `TauCetiRoadmap.QuantumEnvelopingAlgebras.Suggested`, since the
QuantumEnvelopingAlgebras implementation is not at the Tau Ceti pin: the full-lattice
`CartanDatum`, the algebra `U D q` with generators `E`, `F`, `Ktorus`, and the algebra `Half χ`
on the `θᵢ`. Kashiwara's normalization (README, Conventions) is `eᵢ = Kᵢ⁻¹Eᵢ`, `fᵢ = FᵢKᵢ`,
`tᵢ = Kᵢ`, with `q = v` and crystal limit `v → 0`.

Given real bodies here: the scalar rings `A₀`, `A_∞`, `ℤ[v, v⁻¹]` and the bar involution of
`ℚ(v)` (Layer 0.2); Kashiwara's abstract crystals over the datum, their tensor product with
Kashiwara's rule and the crystals `T_λ` (Layer 0.3); the Kashiwara generators (0.1); type-1 weight
spaces, integrability and Kashiwara's `O_int` (1.1); the universal integrable module `V(λ)` (1.2);
crystal bases of a module (2.2) and balanced triples (5.1).

Stated with `sorry`: the existence of the Kashiwara embedding `f → U` (0.1), of Kashiwara's
derivation `e'ᵢ` on `f` (3.1) and of the operators `ẽᵢ, f̃ᵢ` on integrable modules (2.1);
simplicity of `V(λ)` and complete reducibility of `O_int` (1.2–1.3); the existence and uniqueness
of the crystal basis of `V(λ)` (3.3); the balanced triple of `V(λ)` (5.3).

Not stated here, because their carriers are constructions: the tensor product of modules (it needs
the module structure on `M ⊗ N` pulled back along QuantumEnvelopingAlgebras' `comulAlgHom`), and
so the tensor product theorem (2.3); the crystal `B(∞)` and the grand loop (3.3), which need the
quotient `L(∞)/vL(∞)` as a crystal; the path comparison (Layer 4), whose path crystal is built in
KacMoody Layers 5–6 and is not prototyped there; the PBW statements (Layer 6), which need the root
vectors of QuantumEnvelopingAlgebras 2.2, themselves not prototyped at the pins.
-/

noncomputable section

open TauCetiRoadmap.QuantumEnvelopingAlgebras

namespace TauCetiRoadmap.KacMoodyPartII

/-! ## Layer 0.2: the scalar rings -/

/-- The parameter `v` of `ℚ(v)`. In Kashiwara's normalization `q = v`. -/
abbrev v : RatFunc ℚ := RatFunc.X

/-- `A₀ ⊂ ℚ(v)`: rational functions without a pole at `v = 0` (Kashiwara's `A`, Banff §3.1). -/
def A₀ : Subring (RatFunc ℚ) := ((Polynomial.idealX ℚ).valuation (RatFunc ℚ)).integer

/-- `A_∞ ⊂ ℚ(v)`: rational functions without a pole at `v = ∞` (Kashiwara 1993, §2.1). -/
def Ainf : Subring (RatFunc ℚ) :=
  letI := Classical.decEq (RatFunc ℚ); (RatFunc.inftyValuation ℚ).integer

/-- The Laurent polynomials `ℤ[v, v⁻¹]` inside `ℚ(v)`: Lusztig's `A`. -/
def laurentZ : Subring (RatFunc ℚ) := Subring.closure {v, v⁻¹}

/-- The Laurent polynomials `ℚ[v, v⁻¹]` inside `ℚ(v)`. -/
def laurentQ : Subalgebra ℚ (RatFunc ℚ) := Algebra.adjoin ℚ {v, v⁻¹}

/-- The bar involution of `ℚ(v)`, `v ↦ v⁻¹`. The proof obligation is that a nonzero polynomial
stays nonzero at `v⁻¹`. -/
def barRat : RatFunc ℚ →+* RatFunc ℚ :=
  RatFunc.liftRingHom (Polynomial.aeval (v⁻¹ : RatFunc ℚ)).toRingHom (by sorry)

/-! ## Layer 0.3: abstract crystals over the datum -/

section Crystal

variable {ι : Type*} {X : Type*} {Y : Type*}
  [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y]

/-- `⟨hᵢ, λ⟩` for a weight `λ ∈ X`. -/
def coweight (D : CartanDatum ι X Y) (i : ι) (lam : X) : ℤ := D.pairing lam (D.coroot i)

/-- A **crystal** over the datum in Kashiwara's sense (Banff, §7.2): a weight map, string functions
`εᵢ, φᵢ` with values in `ℤ ∪ {−∞}` (`WithBot ℤ`), and partial operators `ẽᵢ, f̃ᵢ` (`none` is
Kashiwara's `0`), with axioms (7.1)–(7.5). -/
structure Crystal (D : CartanDatum ι X Y) (B : Type*) where
  wt : B → X
  ε : ι → B → WithBot ℤ
  φ : ι → B → WithBot ℤ
  e : ι → B → Option B
  f : ι → B → Option B
  φ_eq (i : ι) (b : B) : φ i b = ε i b + (coweight D i (wt b) : WithBot ℤ)
  e_wt {i : ι} {b b' : B} : e i b = some b' → wt b' = wt b + D.root i
  e_ε {i : ι} {b b' : B} : e i b = some b' → ε i b' + 1 = ε i b
  f_wt {i : ι} {b b' : B} : f i b = some b' → wt b' + D.root i = wt b
  f_ε {i : ι} {b b' : B} : f i b = some b' → ε i b' = ε i b + 1
  f_eq_some_iff {i : ι} {b b' : B} : f i b = some b' ↔ e i b' = some b
  bot_of_φ {i : ι} {b : B} : φ i b = ⊥ → e i b = none ∧ f i b = none

namespace Crystal

variable {D : CartanDatum ι X Y} {B B₁ B₂ : Type*}

/-- Seminormality (Banff §7.6): `εᵢ` and `φᵢ` are the lengths of the `ẽᵢ`- and `f̃ᵢ`-strings. -/
def IsSeminormal (c : Crystal D B) : Prop :=
  ∀ i b, (∃ n : ℕ, c.ε i b = n ∧ (Option.iterate (c.e i) n b).isSome ∧
      (Option.iterate (c.e i) (n + 1) b) = none) ∧
    (∃ n : ℕ, c.φ i b = n ∧ (Option.iterate (c.f i) n b).isSome ∧
      (Option.iterate (c.f i) (n + 1) b) = none)

/-- A strict morphism of crystals that is defined everywhere: it preserves weights and string
functions and commutes with every `ẽᵢ` and `f̃ᵢ` (Banff §§7.2, 7.6). -/
structure StrictHom (c₁ : Crystal D B₁) (c₂ : Crystal D B₂) where
  toFun : B₁ → B₂
  wt_apply (b : B₁) : c₂.wt (toFun b) = c₁.wt b
  ε_apply (i : ι) (b : B₁) : c₂.ε i (toFun b) = c₁.ε i b
  e_apply (i : ι) (b : B₁) : c₂.e i (toFun b) = (c₁.e i b).map toFun
  f_apply (i : ι) (b : B₁) : c₂.f i (toFun b) = (c₁.f i b).map toFun

/-- The **tensor product** `B₁ ⊗ B₂` with Kashiwara's rule (Banff §7.3, Theorem 4.1(ii)):
`ẽᵢ` acts on the first factor iff `φᵢ(b₁) ≥ εᵢ(b₂)`, and `f̃ᵢ` iff `φᵢ(b₁) > εᵢ(b₂)`;
`εᵢ(b₁ ⊗ b₂) = max(εᵢ(b₁), εᵢ(b₂) − ⟨hᵢ, wt b₁⟩)`,
`φᵢ(b₁ ⊗ b₂) = max(φᵢ(b₁) + ⟨hᵢ, wt b₂⟩, φᵢ(b₂))`. The axioms are proof obligations. -/
def tensor (c₁ : Crystal D B₁) (c₂ : Crystal D B₂) : Crystal D (B₁ × B₂) where
  wt b := c₁.wt b.1 + c₂.wt b.2
  ε i b := max (c₁.ε i b.1) (c₂.ε i b.2 + ((-coweight D i (c₁.wt b.1) : ℤ) : WithBot ℤ))
  φ i b := max (c₁.φ i b.1 + (coweight D i (c₂.wt b.2) : WithBot ℤ)) (c₂.φ i b.2)
  e i b := if c₂.ε i b.2 ≤ c₁.φ i b.1 then (c₁.e i b.1).map (·, b.2)
    else (c₂.e i b.2).map (b.1, ·)
  f i b := if c₂.ε i b.2 < c₁.φ i b.1 then (c₁.f i b.1).map (·, b.2)
    else (c₂.f i b.2).map (b.1, ·)
  φ_eq := by sorry
  e_wt := by sorry
  e_ε := by sorry
  f_wt := by sorry
  f_ε := by sorry
  f_eq_some_iff := by sorry
  bot_of_φ := by sorry

/-- The one-element crystal `T_λ` (Banff Example 7.3): weight `λ`, `εᵢ = φᵢ = −∞`, all
operators `0`. -/
def T (D : CartanDatum ι X Y) (lam : X) : Crystal D PUnit where
  wt _ := lam
  ε _ _ := ⊥
  φ _ _ := ⊥
  e _ _ := none
  f _ _ := none
  φ_eq _ _ := by simp
  e_wt h := by simp at h
  e_ε h := by simp at h
  f_wt h := by simp at h
  f_ε h := by simp at h
  f_eq_some_iff := by simp
  bot_of_φ _ := ⟨rfl, rfl⟩

end Crystal

end Crystal

/-! ## Layer 0.1: Kashiwara's generators inside `U` -/

section Kashiwara

variable {ι : Type*} {X : Type*} {Y : Type*} {K : Type*} [Field K]
  [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y]
  (D : CartanDatum ι X Y) (q : K)

/-- Kashiwara's `eᵢ = Kᵢ⁻¹Eᵢ`. -/
def kE (i : ι) : U D q := KiInv D q i * E D q i

/-- Kashiwara's `fᵢ = FᵢKᵢ`. -/
def kF (i : ι) : U D q := F D q i * Ki D q i

/-- Kashiwara's `U⁻`: the algebra `f` built for the bicharacter `q^(−dᵢaᵢⱼ)`, whose radical is
that for `q^(dᵢaᵢⱼ)` (QuantumEnvelopingAlgebras 1.0). Its generator `θᵢ` is Kashiwara's `fᵢ`. -/
abbrev KMinus := Half (cartanBraiding D q⁻¹)

/-- The generator `θᵢ` of `KMinus`. -/
def kθ (i : ι) : KMinus D q := halfGenerator (cartanBraiding D q⁻¹) i

/-- **The Kashiwara embedding** (0.1): `θᵢ ↦ fᵢ = FᵢKᵢ` is an injective algebra map `f → U`, and
`θ_(i₁)⋯θ_(iₙ) ↦ q^(c(β)) F_(i₁)⋯F_(iₙ) K_(κβ)` with `c(β) = Σ nᵢdᵢ − (β,β)/2`. -/
theorem exists_kashiwaraEmbedding (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) :
    ∃ κ : KMinus D q →ₐ[K] U D q, Function.Injective κ ∧ ∀ i, κ (kθ D q i) = kF D q i := by
  sorry

/-- **Kashiwara's derivation** `e'ᵢ` on `U⁻` (3.1): the unique linear map with `e'ᵢ(1) = 0` and
`e'ᵢ(θⱼ x) = δᵢⱼ x + qᵢ^(−aᵢⱼ) θⱼ e'ᵢ(x)`; it is QuantumEnvelopingAlgebras' left skew derivative for
the bicharacter `q^(−dᵢaᵢⱼ)`. -/
theorem existsUnique_kashiwaraDeriv (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (i : ι) :
    ∃! e' : KMinus D q →ₗ[K] KMinus D q, e' 1 = 0 ∧ ∀ j x,
      e' (kθ D q j * x) = (if i = j then x else 0) +
        ((q ^ D.symmetrizer i) ^ (-D.cartan i j)) • (kθ D q j * e' x) := by
  sorry

/-! ## Layer 1: type-1 weight modules, `O_int` and `V(λ)` -/

variable (M : Type*) [AddCommGroup M] [Module (U D q) M] [Module K M]
  [IsScalarTower K (U D q) M]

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

/-- **Complete reducibility of `O_int`** (1.3): every module in `O_int` is semisimple and each
simple submodule is some `V(λ)` with `λ` dominant. -/
theorem completeReducibility_Oint (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (hM : InOint D q M) :
    IsSemisimpleModule (U D q) M ∧
      ∀ N : Submodule (U D q) M, IsSimpleModule (U D q) N →
        ∃ lam : X, IsDominant D lam ∧ Nonempty (N ≃ₗ[U D q] IrreducibleIntegrable D q lam) := by
  sorry

/-- The characterizing property of **Kashiwara's operators** `ẽᵢ = eT`, `f̃ᵢ = fT` (2.1): for a
vector `u ∈ M_λ` written `u = Σₙ fᵢ^(n) uₙ` with `eᵢuₙ = 0` and `uₙ ∈ M_(λ+nαᵢ)`,
`f̃ᵢ u = Σₙ fᵢ^(n+1) uₙ` and `ẽᵢ u = Σ_(n≥1) fᵢ^(n−1) uₙ` (Kashiwara 1993 (3.1.1)). The divided
powers are `fᵢ^(n) = fᵢⁿ / [n]_(qᵢ)!`. -/
def IsKashiwaraOperators (i : ι) (eT fT : Module.End K M) : Prop :=
  ∀ (lam : X) (u : M) (_ : u ∈ weightSpace D q M lam) (us : ℕ →₀ M),
    (∀ n : ℕ, us n ∈ weightSpace D q M (lam + n • D.root i)) →
    (∀ n, kE D q i • us n = 0) →
    u = us.sum (fun n w => dividedPower (q ^ D.symmetrizer i) (kF D q i) n • w) →
    fT u = us.sum (fun n w => dividedPower (q ^ D.symmetrizer i) (kF D q i) (n + 1) • w) ∧
    eT u = us.sum (fun n w =>
      if n = 0 then 0 else dividedPower (q ^ D.symmetrizer i) (kF D q i) (n - 1) • w)

/-- **Kashiwara's operators exist and are unique** on every module in `O_int` (2.1): the string
decomposition exists and is unique (1.1), and the operators are extended linearly over the weight
decomposition. -/
theorem existsUnique_kashiwaraOperators (hq : q ≠ 0)
    (hfac : ∀ i n, qFactorial (q ^ D.symmetrizer i) n ≠ 0) (hM : InOint D q M) (i : ι) :
    ∃! ef : Module.End K M × Module.End K M, IsKashiwaraOperators D q M i ef.1 ef.2 := by
  sorry

end Kashiwara

/-! ## Layers 2, 3 and 5 over `ℚ(v)` -/

section CrystalBasis

variable {ι : Type*} {X : Type*} {Y : Type*}
  [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y]
  (D : CartanDatum ι X Y)

/-- The element `v` of `A₀`. -/
def vA₀ : A₀ := ⟨v, by sorry⟩

variable (M : Type*) [AddCommGroup M] [Module (U D v) M] [Module (RatFunc ℚ) M]
  [IsScalarTower (RatFunc ℚ) (U D v) M]

/-- A **crystal basis** of `M` at `v = 0` in Kashiwara's lower sense (Kashiwara 1993, Definitions
3.1.2–3.1.3; Banff Definition 4.1), for given Kashiwara operators `ẽᵢ = eT i`, `f̃ᵢ = fT i`: a free
`A₀`-lattice `L` spanning `M`, graded by weights and stable under the operators, with a family of
weight vectors `b ∈ L` whose classes form a `ℚ`-basis of `L/vL`, on which the operators act by
`B ∪ {0}` modulo `vL`, with `f̃ᵢb ≡ b'` iff `ẽᵢb' ≡ b`. -/
structure CrystalBasis (eT fT : ι → Module.End (RatFunc ℚ) M) where
  L : Submodule A₀ M
  free : Module.Free A₀ L
  spans : Submodule.span (RatFunc ℚ) (L : Set M) = ⊤
  graded : ∀ m ∈ L, ∃ s : Finset X, ∃ ms : X → M,
    (∀ lam, ms lam ∈ L ∧ ms lam ∈ weightSpace D v M lam) ∧ m = ∑ lam ∈ s, ms lam
  stable (i : ι) (m : M) : m ∈ L → eT i m ∈ L ∧ fT i m ∈ L
  B : Set M
  B_sub : B ⊆ L
  B_weight : ∀ b ∈ B, ∃ lam, b ∈ weightSpace D v M lam
  B_spans : ∀ m ∈ L, ∃ c : B →₀ A₀, m - c.sum (fun b a => a • (b : M)) ∈ (Ideal.span {vA₀} : Ideal A₀) • L
  B_independent : ∀ c : B →₀ A₀, c.sum (fun b a => a • (b : M)) ∈ (Ideal.span {vA₀} : Ideal A₀) • L →
    ∀ b, c b ∈ Ideal.span {vA₀}
  e_B (i : ι) (b : M) : b ∈ B → eT i b ∈ (Ideal.span {vA₀} : Ideal A₀) • L ∨ ∃ b' ∈ B, eT i b - b' ∈ (Ideal.span {vA₀} : Ideal A₀) • L
  f_B (i : ι) (b : M) : b ∈ B → fT i b ∈ (Ideal.span {vA₀} : Ideal A₀) • L ∨ ∃ b' ∈ B, fT i b - b' ∈ (Ideal.span {vA₀} : Ideal A₀) • L
  f_iff_e (i : ι) (b b' : M) : b ∈ B → b' ∈ B →
    (fT i b - b' ∈ (Ideal.span {vA₀} : Ideal A₀) • L ↔ eT i b' - b ∈ (Ideal.span {vA₀} : Ideal A₀) • L)

/-- The highest-weight vector `u_λ` of `V(λ)`. -/
def highestVector (lam : X) : IrreducibleIntegrable D v lam :=
  Submodule.Quotient.mk 1

/-- **Existence and uniqueness of the crystal basis of `V(λ)`** (3.3; Banff Theorem 4.2): for the
Kashiwara operators of 2.1 there is a crystal basis whose lattice is the `A₀`-span of all
`f̃_(i₁)⋯f̃_(iₗ)u_λ` and whose `B` consists of the nonzero classes of these vectors; any crystal basis
with `L_λ = A₀u_λ` and `B_λ = {u_λ}` has the same lattice and the same classes. -/
theorem existsUnique_crystalBasis_irreducible (lam : X) (hlam : IsDominant D lam)
    (eT fT : ι → Module.End (RatFunc ℚ) (IrreducibleIntegrable D v lam))
    (hop : ∀ i, IsKashiwaraOperators D v (IrreducibleIntegrable D v lam) i (eT i) (fT i)) :
    ∃ cb : CrystalBasis D (IrreducibleIntegrable D v lam) eT fT,
      cb.L = Submodule.span A₀ {m | ∃ w : List ι,
        m = (w.map fT).prod (highestVector D lam)} ∧
      ∀ cb' : CrystalBasis D (IrreducibleIntegrable D v lam) eT fT,
        (∀ m ∈ cb'.L, m ∈ weightSpace D v _ lam →
          ∃ a : A₀, m = a • highestVector D lam) →
        highestVector D lam ∈ cb'.B → cb'.L = cb.L := by
  sorry

/-! ### Layer 5.1: balanced triples -/

variable {V : Type*} [AddCommGroup V] [Module (RatFunc ℚ) V]

/-- A **balanced triple** (Kashiwara 1993, Definition 2.1.2 with Lemma 2.1.1): a
`ℚ[v, v⁻¹]`-form `V_ℚ`, an `A₀`-lattice `L₀` and an `A_∞`-lattice `L_∞` of `V`, each spanning `V`
over `ℚ(v)`, such that `E = V_ℚ ∩ L₀ ∩ L_∞` maps isomorphically onto `L₀ / vL₀`: every element of
`L₀` is congruent modulo `vL₀` to a unique element of `E`. -/
def IsBalancedTriple (VQ : Submodule laurentQ V) (L0 : Submodule A₀ V)
    (Linf : Submodule Ainf V) : Prop :=
  Submodule.span (RatFunc ℚ) (VQ : Set V) = ⊤ ∧
    Submodule.span (RatFunc ℚ) (L0 : Set V) = ⊤ ∧
    Submodule.span (RatFunc ℚ) (Linf : Set V) = ⊤ ∧
    ∀ m ∈ L0, ∃! x : V, x ∈ VQ ∧ x ∈ L0 ∧ x ∈ Linf ∧ m - x ∈ (Ideal.span {vA₀} : Ideal A₀) • L0

/-- **The global basis of `V(λ)`** (5.3; Banff Theorem 12.1; Kashiwara 1993 Lemma 4.2.1 context):
for the crystal lattice `L(λ)` of 3.3, the bar involution `β` of `V(λ)` (semilinear for
`v ↦ v⁻¹`, fixing `u_λ` and commuting with every `fᵢ`) and `V_ℚ(λ) = U⁻_ℚ u_λ` (the
`ℚ[v,v⁻¹]`-span of all `fᵢ`-divided-power words on `u_λ`), the triple
`(V_ℚ(λ), L(λ), β(L(λ)))` is balanced. -/
theorem isBalancedTriple_irreducible (lam : X) (hlam : IsDominant D lam)
    (L0 : Submodule A₀ (IrreducibleIntegrable D v lam))
    (hL0 : ∃ eT fT, ∃ cb : CrystalBasis D (IrreducibleIntegrable D v lam) eT fT, cb.L = L0)
    (β : IrreducibleIntegrable D v lam →+ IrreducibleIntegrable D v lam)
    (hβ : β (highestVector D lam) = highestVector D lam ∧
      (∀ (c : RatFunc ℚ) m, β (c • m) = barRat c • β m) ∧
      ∀ i m, β (kF D v i • m) = kF D v i • β m) :
    ∃ VQ : Submodule laurentQ (IrreducibleIntegrable D v lam),
      ∃ Linf : Submodule Ainf (IrreducibleIntegrable D v lam),
        VQ = Submodule.span laurentQ {m | ∃ (w : List (ι × ℕ)), m =
          (w.map (fun p => dividedPower (v ^ D.symmetrizer p.1) (kF D v p.1) p.2)).prod •
            highestVector D lam} ∧
        (Linf : Set _) = β '' L0 ∧ IsBalancedTriple VQ L0 Linf := by
  sorry

end CrystalBasis

end TauCetiRoadmap.KacMoodyPartII
