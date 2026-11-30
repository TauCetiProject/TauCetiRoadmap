import Mathlib
import TauCeti.LinearAlgebra.RootSystem.HighestRoot
import TauCeti.LinearAlgebra.RootSystem.DualCoxeterNumber
import TauCeti.LinearAlgebra.RootSystem.LongestElement
import TauCeti.LinearAlgebra.RootSystem.Weyl.DotAction
import TauCeti.LinearAlgebra.RootSystem.Weyl.Sign
import TauCeti.LinearAlgebra.RootSystem.Weyl.Vector
import TauCeti.LinearAlgebra.RootSystem.KostantPartition.Multiplicity
import TauCeti.QuantumGroups.QuantumInteger.Laurent
import TauCeti.CategoryTheory.Monoidal.Pivotal.Trace
import TauCeti.CategoryTheory.Monoidal.Pivotal.Spherical
import TauCeti.CategoryTheory.Monoidal.Pivotal.Balanced
import TauCeti.CategoryTheory.Semisimple.Basic
import TauCeti.CategoryTheory.Semisimple.GrothendieckRing
import TauCeti.CategoryTheory.Simple.Classes
import TauCeti.CategoryTheory.Monoidal.Envelope.Quotient
import TauCetiRoadmap.QuantumEnvelopingAlgebras.Suggested

/-!
# Quantum groups at roots of unity and their fusion categories: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file suggests Lean forms for some of the roadmap's targets, stated against the pinned Mathlib
and Tau Ceti and against QuantumEnvelopingAlgebras' `Suggested.lean`, so that contributors and
reviewers converge on names and signatures; discharging all of them finishes neither a layer nor
the roadmap. `sorry` is allowed in this human-owned roadmap library: these are goals, not proofs.

The root datum is a Mathlib `RootPairing` over `ℚ` with a base `b`, which is reduced, irreducible,
crystallographic and a root system. Weights are the points `λ` of the weight space `M` at which
every simple coroot takes an integer value, so the weight lattice is `X = P`, as the Conventions
of the README require. The data of Layer 0 have real bodies:

* the highest short root `θ_s`, the half square lengths `d_β = (β, β)/2` normalized by `d = 1` on
  short roots, the lacing number `m = d_θ`, the Coxeter number `h` and (from Tau Ceti) the dual
  Coxeter number `h^∨`;
* `ℓ = ord(q²)`, the root levels `ℓ_β = ℓ / gcd(ℓ, d_β)`, Sawin's bound, the level-`ℓ` alcove
  `C_ℓ` in its explicit form (the first bullet of README 0.3), its walls, and the translation
  lattice `M_ℓ` of `W_ℓ = W ⋉ M_ℓ` (README 0.2);
* the quantum Weyl dimension `d_λ(v) ∈ ℤ[v, v⁻¹]` (README 0.4) and its value `d_λ(q)`, through
  QuantumEnvelopingAlgebras' `specialize`;
* the normalized form `(−,−)`, its denominator `L` and the scalars `q^((x, y)) = s^(L(x, y))`;
* the Kac–Walton number `Σ_(w ∈ W_ℓ) ε(w) dim Δ(λ)_(w·ν − μ)` (README 9.5), with weight
  multiplicities from Tau Ceti's `RootPairing.kostantMultiplicity`.

Stated with `sorry`: the alcove facts of 0.3 (finiteness, stability under `−w₀`, `0 ∈ C_ℓ` iff
Sawin's bound, the integer-level description, and the fundamental-domain property for the dot
action of `W_ℓ`); the divisibility behind `d_λ`, its character formula, and its alternation and
zeros under Sawin's bound (0.4); generic-`q` complete reducibility (3.2) for the algebra
`QuantumEnvelopingAlgebras.U` over a field; the general semisimplification theorem (9.1) for an
abstract category satisfying the README's named hypotheses; the rank-one alcove, dimensions and
fusion rules (10.1); and the alcove description, fusion hypotheses, twists and Kac–Walton formula
(2.3, 9.3–9.5) in the existential form described next.

`Rep_q(g)`, `Tilt_q(g)` and `C(g, q, s)` are constructions, not signatures, and none of them can be
built at the pins: they need the integral form `U_A` and its specializations `U_k = k ⊗_A U_A`,
which QuantumEnvelopingAlgebras' `Suggested.lean` reports as not statable there. So:

* the general theorem 9.1 is stated about an abstract `k`-linear Krull–Schmidt pivotal category
  satisfying the hypotheses named in README 9.1, which is how 9.2 uses it;
* the headline of 9.3–9.5 together with the twist of 2.3 is stated as the existence of a braided
  spherical fusion category over `k` whose simple classes are indexed by `C_ℓ`, with quantum
  dimensions `d_λ(q)`, twists `q^((λ, λ+2ρ))` and Kac–Walton fusion rules. The README's
  `C(g, q, s)` is the intended witness; the README's statement is about that witness, and this
  form is what survives without the construction.

Not stated here, because they are statements about `Rep_q(g)` or `Tilt_q(g)` at a root of unity:
the category of type-1 modules and its structure (Layer 1), the braiding, ribbon structure and the
twist on all Weyl modules (Layer 2), the double-braiding scalars (3.4), Weyl filtrations of tensor
products (Layers 4 and 6), canonical bases (Layer 5, which needs `U_A`), linkage (Layer 7), the
tilting classification and tensor closure (Layer 8), the definition 9.2 itself, and the comparison
of `Tilt_q(sl₂)` with Temperley–Lieb (10.2).
-/

noncomputable section

namespace TauCetiRoadmap.QuantumGroupsAtRootsOfUnity

open CategoryTheory MonoidalCategory Limits TauCeti RootPairing

universe u v w

/-- `2` is invertible in `ℚ`; Tau Ceti's Weyl vector `ρ = ½ Σ_(β>0) β` needs it. -/
abbrev invertibleTwoRat : Invertible (2 : ℚ) := invertibleOfNonzero two_ne_zero

attribute [local instance] invertibleTwoRat

section RootDatum

variable {ι M N : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
  [AddCommGroup M] [Module ℚ M] [AddCommGroup N] [Module ℚ N]
  {P : RootPairing ι ℚ M N} [P.IsRootSystem] [P.IsCrystallographic] [P.IsReduced]
  [P.IsIrreducible] (b : P.Base)

/-! ## Layer 0: the datum -/

/-- The **highest short root** `θ_s`: the root whose coroot is the highest root of the flipped
pairing (README, Conventions). -/
def highestShortRoot : ι := b.flip.highestRoot

/-- The **half square length** `d_β = (β, β)/2` of a root, for the invariant form normalized so
that short roots have `(α, α) = 2`: the ratio of the Mathlib root lengths of `β` and of the short
root `θ_s`. It is `1` on short roots and the lacing number `m` on long roots. -/
def halfRootLength (β : ι) : ℤ :=
  (P.posRootForm ℤ).rootLength β / (P.posRootForm ℤ).rootLength (highestShortRoot b)

/-- The **lacing number** `m = max dᵢ ∈ {1, 2, 3}`, the half square length of the highest root,
which is long. It is `TauCeti.DynkinType.lacingNumber` of the Cartan type of `P`. -/
def lacingNumber : ℤ := halfRootLength b b.highestRoot

/-- The **Coxeter number** `h`, normalized by `h − 1 = ⟨ρ, θ_s^∨⟩` (README, Conventions), the
height of the coroot of `θ_s` in the simple coroots. Tau Ceti's `RootPairing.Base.dualCoxeterNumber`
is `h^∨ = 1 + ⟨ρ, θ^∨⟩` in the same way. -/
def coxeterNumber : ℤ := b.flip.height (highestShortRoot b) + 1

/-- `ℓ = ord(q²)`: QuantumEnvelopingAlgebras' `L`, Sawin's `l'` and Rowell's `ℓ`. It is `0` when
`q²` has infinite order. -/
def level {k : Type*} [Field k] (q : kˣ) : ℕ := orderOf (q ^ 2)

/-- The level of a root, `ℓ_β = ℓ / gcd(ℓ, d_β)`. -/
def rootLevel (ℓ : ℕ) (β : ι) : ℕ := ℓ / Nat.gcd ℓ (halfRootLength b β).toNat

/-- **Sawin's bound** (Sawin, Theorem 2): `ℓ ≥ m h^∨` when `m ∣ ℓ`, and `ℓ > h` when `m ∤ ℓ`. -/
def SawinBound (ℓ : ℕ) : Prop :=
  (lacingNumber b ∣ (ℓ : ℤ) ∧ lacingNumber b * b.dualCoxeterNumber ≤ ℓ) ∨
    (¬ lacingNumber b ∣ (ℓ : ℤ) ∧ coxeterNumber b < ℓ)

/-- An **integral weight**: every simple coroot takes an integer value. -/
def IsIntegralWeight (x : M) : Prop := ∀ i ∈ b.support, ∃ n : ℤ, P.coroot' i x = n

/-- A **dominant integral weight**, `λ ∈ X⁺`: every simple coroot takes a natural value. -/
def IsDominantIntegral (x : M) : Prop := ∀ i ∈ b.support, ∃ n : ℕ, P.coroot' i x = n

/-- **The level-`ℓ` alcove** `C_ℓ` (README 0.3), in its explicit form:
`{λ ∈ X⁺ : (λ+ρ, θ) < ℓ}` if `m ∣ ℓ`, and `{λ ∈ X⁺ : ⟨λ+ρ, θ_s^∨⟩ < ℓ}` if `m ∤ ℓ`. Here
`(λ+ρ, θ) = m ⟨λ+ρ, θ^∨⟩` because `θ` is long. README 0.3 defines `C_ℓ` through the fundamental
alcove of the level-`ℓ` pairing `P_ℓ` of 0.1 and proves this description; `P_ℓ` is not built
here. -/
def alcove (ℓ : ℕ) : Set M :=
  {x | IsDominantIntegral b x ∧
    ((lacingNumber b ∣ (ℓ : ℤ) ∧
        (lacingNumber b : ℚ) * P.coroot' b.highestRoot (x + weylVector P b) < ℓ) ∨
      (¬ lacingNumber b ∣ (ℓ : ℤ) ∧ P.coroot' (highestShortRoot b) (x + weylVector P b) < ℓ))}

/-- **The walls of `W_ℓ`**: `x` lies on a wall when `⟨x, β^∨⟩ ∈ ℓ_β ℤ` for some root `β`, the
affine root hyperplanes of the level-`ℓ` pairing `P_ℓ`, whose roots are `x ↦ ⟨x, β^∨⟩/ℓ_β`
(README 0.1). -/
def OnAlcoveWall (ℓ : ℕ) (x : M) : Prop :=
  ∃ β : ι, ∃ n : ℤ, P.coroot' β x = n * rootLevel b ℓ β

/-- **The translation lattice** `M_ℓ` of `W_ℓ = W ⋉ M_ℓ` (README 0.2, Sawin, Lemma 1): `ℓQ` if
`m ∤ ℓ`, and `ℓQ^∨` if `m ∣ ℓ`, where `β^∨ = β/d_β` in `X_ℚ`. -/
def affineTranslations (ℓ : ℕ) : Submodule ℤ M :=
  open Classical in
  Submodule.span ℤ (Set.range fun β : ι =>
    ((ℓ : ℚ) / (if lacingNumber b ∣ (ℓ : ℤ) then (halfRootLength b β : ℚ) else 1)) • P.root β)

/-- **`C_ℓ` is finite** (README 0.3). -/
theorem alcove_finite (ℓ : ℕ) : (alcove b ℓ).Finite := sorry

/-- **`C_ℓ` is stable under `−w₀`** (README 0.3). -/
theorem neg_longestElement_smul_mem_alcove {ℓ : ℕ} {x : M} (hx : x ∈ alcove b ℓ) :
    -(longestElement P b • x) ∈ alcove b ℓ := sorry

/-- **`0 ∈ C_ℓ` if and only if Sawin's bound holds** (README 0.3 and Conventions): `ℓ ≥ m h^∨`
when `m ∣ ℓ`, and `ℓ ≥ h`, equivalently `ℓ > h` since `m ∣ h`, when `m ∤ ℓ`. -/
theorem zero_mem_alcove_iff_sawinBound (ℓ : ℕ) : (0 : M) ∈ alcove b ℓ ↔ SawinBound b ℓ := sorry

/-- **The alcove at integer level** (README 0.3): if `ℓ = m(k + h^∨)` then
`C_ℓ = {λ ∈ X⁺ : ⟨λ, θ^∨⟩ ≤ k}`. -/
theorem alcove_eq_of_integerLevel {ℓ k : ℕ}
    (hℓ : (ℓ : ℤ) = lacingNumber b * (k + b.dualCoxeterNumber)) :
    alcove b ℓ = {x | IsDominantIntegral b x ∧ P.coroot' b.highestRoot x ≤ k} := sorry

/-- **Every regular `W_ℓ`-dot orbit meets `C_ℓ` exactly once** (README 0.3). The dot orbit of `λ`
under `W_ℓ = W ⋉ M_ℓ` is `{w·λ + γ : w ∈ W, γ ∈ M_ℓ}`, and `λ` is regular when `λ + ρ` lies on no
wall. -/
theorem existsUnique_mem_alcove_affineDotOrbit {ℓ : ℕ} (hℓ : 0 < ℓ) {x : M}
    (hx : IsIntegralWeight b x) (hreg : ¬ OnAlcoveWall b ℓ (x + weylVector P b)) :
    ∃! y, y ∈ alcove b ℓ ∧
      ∃ w : P.weylGroup, ∃ γ ∈ affineTranslations b ℓ, y = dotAction P b w x + γ := sorry

/-! ## Layer 0.4: the quantum Weyl dimension -/

/-- `(λ+ρ, β) = d_β ⟨λ+ρ, β^∨⟩`, an integer for integral `λ`; the floor only reads it off. -/
def shiftedPairing (x : M) (β : ι) : ℤ :=
  halfRootLength b β * ⌊P.coroot' β (x + weylVector P b)⌋

/-- The numerator `Π_(β>0) [(λ+ρ, β)]_v`. Since `[d n]_v = [d]_v [n]_(v^d)`, the quotient
`qWeylNumerator λ / qWeylNumerator 0` is the README's `Π_(β>0) [⟨λ+ρ, β^∨⟩]_(v_β) / [⟨ρ, β^∨⟩]_(v_β)`. -/
def qWeylNumerator (x : M) : LaurentPolynomial ℤ :=
  ∏ β ∈ posRootsFinset P b, laurentQuantumInteger (shiftedPairing b x β)

/-- **The quantum Weyl dimension** `d_λ(v) ∈ ℤ[v, v⁻¹]` (README 0.4): the quotient of
`qWeylNumerator λ` by `qWeylNumerator 0`, which divides it for integral `λ`
(`qWeylNumerator_zero_dvd`). The quotient is unique since `ℤ[v, v⁻¹]` is a domain and
`qWeylNumerator 0 ≠ 0`. -/
def qWeylDimension (x : M) : LaurentPolynomial ℤ :=
  open Classical in
  if h : qWeylNumerator b 0 ∣ qWeylNumerator b x then h.choose else 0

/-- **`d_λ(q)`**: the value of the quantum Weyl dimension at `v = q`, by QuantumEnvelopingAlgebras'
specialization `ℤ[v, v⁻¹] → k`. -/
def qWeylDim {k : Type*} [Field k] (q : kˣ) (x : M) : k :=
  QuantumEnvelopingAlgebras.specialize q (qWeylDimension b x)

/-- `(2ρ, μ) = Σ_(β>0) d_β ⟨μ, β^∨⟩`, an integer for integral `μ`. -/
def twoRhoPairing (x : M) : ℤ :=
  ∑ β ∈ posRootsFinset P b, halfRootLength b β * ⌊P.coroot' β x⌋

/-- The product formula defines a Laurent polynomial: `Π_(β>0) [(ρ, β)]_v` divides
`Π_(β>0) [(λ+ρ, β)]_v` for every integral `λ`. -/
theorem qWeylNumerator_zero_dvd {x : M} (hx : IsIntegralWeight b x) :
    qWeylNumerator b 0 ∣ qWeylNumerator b x := sorry

/-- **The quantum Weyl dimension formula** (README 0.4): for every integral `λ`,
`Σ_μ ch_λ(μ) v^((2ρ, μ)) = d_λ(v)`, where `ch_λ(μ)` is the Kostant multiplicity
`Σ_(w ∈ W) ε(w) P(w·λ − μ)`, the coefficient of the Weyl character (signed for non-dominant
`λ`). -/
theorem finsum_kostantMultiplicity_eq_qWeylDimension [Fintype P.weylGroup] {x : M}
    (hx : IsIntegralWeight b x) :
    ∑ᶠ μ : M, P.kostantMultiplicity b x μ • LaurentPolynomial.T (twoRhoPairing b μ) =
      qWeylDimension b x := sorry

/-- **Alternation under `W_ℓ`** (README 0.4, Sawin, Lemma 9): under Sawin's bound,
`d_(s·λ)(q) = −d_λ(q)` for each generator `s_(β,n) : λ ↦ λ − (⟨λ+ρ, β^∨⟩ − n ℓ_β) β` of `W_ℓ`
(README 0.2), so `d_(w·λ)(q) = ε(w) d_λ(q)` for `w ∈ W_ℓ`. It fails below the bound. -/
theorem qWeylDim_affineReflection {k : Type*} [Field k] (q : kˣ) (hq : SawinBound b (level q))
    {x : M} (hx : IsIntegralWeight b x) (β : ι) (n : ℤ) :
    qWeylDim b q
        (x - (P.coroot' β (x + weylVector P b) - n * rootLevel b (level q) β) • P.root β) =
      -qWeylDim b q x := sorry

/-- **The zeros of `d_λ(q)`** (README 0.4, Sawin, Lemma 9): under Sawin's bound, `d_λ(q) = 0` if
and only if `λ + ρ` lies on a wall of `W_ℓ`. It fails below the bound. -/
theorem qWeylDim_eq_zero_iff {k : Type*} [Field k] (q : kˣ) (hq : SawinBound b (level q)) {x : M}
    (hx : IsIntegralWeight b x) :
    qWeylDim b q x = 0 ↔ OnAlcoveWall b (level q) (x + weylVector P b) := sorry

/-! ## The form, the twist scalars and the Kac–Walton numbers -/

/-- The `W`-invariant form `(−,−)` on `X_ℚ`, normalized so that short roots have `(α, α) = 2`
(README, Conventions): Mathlib's `RootForm` rescaled at the short root `θ_s`. -/
def normalizedForm (x y : M) : ℚ :=
  2 * P.RootForm x y / P.RootForm (P.root (highestShortRoot b)) (P.root (highestShortRoot b))

/-- `L`, the least positive integer with `L·(X, X) ⊆ ℤ` (README, Conventions). -/
def formDenominator : ℕ :=
  sInf {L : ℕ | 0 < L ∧ ∀ x y : M, IsIntegralWeight b x → IsIntegralWeight b y →
    ∃ n : ℤ, (L : ℚ) * normalizedForm b x y = n}

/-- `q^((x, y)) := s^(L(x, y))` for integral `x, y`, where `s^L = q` (README, Conventions). -/
def qForm {k : Type*} [Field k] (s : kˣ) (x y : M) : kˣ :=
  s ^ ⌊(formDenominator b : ℚ) * normalizedForm b x y⌋

/-- **The Kac–Walton number** `Σ_(w ∈ W_ℓ) ε(w) dim Δ(λ)_(w·ν − μ)` (README 9.5), with
`W_ℓ = W ⋉ M_ℓ` acting by `(w, γ)·ν = w·ν + γ`, `ε(w, γ) = ε(w)`, and `dim Δ(λ)_ξ` the Kostant
multiplicity. Only finitely many terms are nonzero. For `λ, μ, ν ∈ C_ℓ` it equals
`Σ_(w ∈ W_ℓ) ε(w) N_(λμ)^(w·ν)` by the Racah–Speiser formula. -/
def kacWalton [Fintype P.weylGroup] (ℓ : ℕ) (x y z : M) : ℤ :=
  ∑ᶠ (γ : M) (_ : γ ∈ affineTranslations b ℓ), ∑ w : P.weylGroup,
    (weylSign P b w : ℤ) * P.kostantMultiplicity b x (dotAction P b w z + γ - y)

/-! ## Layers 2.3 and 9.3–9.5: the fusion category, in existential form -/

/-- **The fusion category of `g` at `q`** (README 9.3–9.5, with the twist of 2.3), in existential
form. Over an algebraically closed field of characteristic `0`, for `q` satisfying Sawin's bound
and `s` with `s^L = q`, there is a braided spherical fusion category whose simple classes are
indexed by `C_ℓ`, with `quantumDim T(λ) = d_λ(q)`, twist `q^((λ, λ+2ρ))` on `T(λ)` for the twist
`TauCeti.balancedOfBraidedPivotal` of its braiding and pivotal structure, and fusion coefficients
given by the Kac–Walton formula. The README's `C(g, q, s)` is the intended witness. -/
theorem exists_fusionCategory_alcove [Fintype P.weylGroup] (k : Type) [Field k] [IsAlgClosed k]
    [CharZero k] (q s : kˣ) (hs : s ^ formDenominator b = q) (hq : SawinBound b (level q)) :
    ∃ (C : Type) (_ : Category.{0} C) (_ : Abelian C) (_ : Linear k C) (_ : MonoidalCategory C)
      (_ : MonoidalPreadditive C) (_ : MonoidalLinear k C) (_ : BraidedCategory C)
      (_ : RigidCategory C) (_ : PivotalCategory C) (_ : SphericalCategory C),
      IsFiniteSemisimpleCategory C ∧ Simple (𝟙_ C) ∧ (∀ X Y : C, FiniteDimensional k (X ⟶ Y)) ∧
      ∃ e : SimpleClasses C ≃ alcove b (level q),
        (∀ S, quantumDim S.repr = qWeylDim b q (e S : M) • 𝟙 (𝟙_ C)) ∧
        (∀ S, (balancedOfBraidedPivotal C).twist.hom.app S.repr =
          ((qForm b s (e S : M) ((e S : M) + 2 • weylVector P b) : kˣ) : k) • 𝟙 S.repr) ∧
        ∀ S T U, (fusionCoeff k S T U : ℤ) = kacWalton b (level q) (e S) (e T) (e U) := sorry

/-! ## Layer 10.1: rank one -/

section RankOne

variable [Fintype P.weylGroup] (hrank : Fintype.card ι = 2) {i : ι} (hi : i ∈ b.support)
include hrank hi

/-- **The `sl₂` alcove** (README 0.3, Checks; 10.1): with fundamental weight `ω = α/2`,
`C_ℓ = {nω : 0 ≤ n ≤ ℓ − 2}`. -/
theorem alcove_rankOne (ℓ : ℕ) :
    alcove b ℓ = {x | ∃ n : ℕ, n + 2 ≤ ℓ ∧ x = (n / 2 : ℚ) • P.root i} := sorry

/-- **The `sl₂` quantum dimensions** (10.1): `d_(nω)(v) = [n+1]_v`. -/
theorem qWeylDimension_rankOne (n : ℕ) :
    qWeylDimension b ((n / 2 : ℚ) • P.root i) = laurentQuantumInteger (n + 1) := sorry

/-- **The `A_(ℓ−1)` fusion rules** (10.1): for `a, b, c ≤ ℓ − 2`, the Kac–Walton number of
`aω, bω, cω` is `1` if `|a − b| ≤ c ≤ min(a + b, 2ℓ − 4 − a − b)` and `c ≡ a + b (mod 2)`, and
`0` otherwise. -/
theorem kacWalton_rankOne {ℓ a b' c : ℕ} (ha : a + 2 ≤ ℓ) (hb : b' + 2 ≤ ℓ) (hc : c + 2 ≤ ℓ) :
    kacWalton b ℓ ((a / 2 : ℚ) • P.root i) ((b' / 2 : ℚ) • P.root i) ((c / 2 : ℚ) • P.root i) =
      if |(a : ℤ) - b'| ≤ c ∧ c ≤ min (a + b') (2 * ℓ - 4 - a - b') ∧ (c : ℤ) ≡ a + b' [ZMOD 2]
      then 1 else 0 := sorry

end RankOne

end RootDatum

/-! ## Layer 3.2: generic `q` -/

section Generic

open QuantumEnvelopingAlgebras

variable {ι X Y K : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup X] [AddCommGroup Y]
  [Module.Free ℤ X] [Module.Free ℤ Y] [Module.Finite ℤ X] [Module.Finite ℤ Y] [Field K]

/-- The weight space `V_μ = {v : K_y v = q^⟨μ, y⟩ v for all y ∈ Y}` of a `U`-module. -/
def weightSpace (D : QuantumEnvelopingAlgebras.CartanDatum ι X Y) (q : Kˣ) (V : Type*)
    [AddCommGroup V] [Module K V] [Module (U D (q : K)) V] (μ : X) : AddSubgroup V where
  carrier := {v | ∀ y : Y, Ktorus D (q : K) y • v = ((q ^ D.pairing μ y : Kˣ) : K) • v}
  add_mem' {v w} hv hw y := by rw [smul_add, smul_add, hv y, hw y]
  zero_mem' y := by rw [smul_zero, smul_zero]
  neg_mem' {v} hv y := by rw [smul_neg, smul_neg, hv y]

/-- **Generic complete reducibility** (README 3.2; Lusztig 1993, Chapter 6; Jantzen 1996,
Chapter 5): over any field, for a finite-type datum (the symmetrized Cartan matrix `dᵢ aᵢⱼ` is
positive definite) and `q` not a root of unity, every finite-dimensional module of type 1 over
QuantumEnvelopingAlgebras' `U`, meaning the sum of its weight spaces, is semisimple. At such `q`,
`k ⊗_A U_A = U`, so these are the objects of `Rep_q(g)`. -/
theorem isSemisimpleModule_of_not_isOfFinOrder (D : QuantumEnvelopingAlgebras.CartanDatum ι X Y)
    (hD : (Matrix.of fun i j => (D.symmetrizer i : ℚ) * D.cartan i j).PosDef)
    (q : Kˣ) (hq : ¬ IsOfFinOrder q) (V : Type*) [AddCommGroup V] [Module K V]
    [Module (U D (q : K)) V] [IsScalarTower K (U D (q : K)) V] [FiniteDimensional K V]
    (hV : ⨆ μ : X, weightSpace D q V μ = ⊤) :
    IsSemisimpleModule (U D (q : K)) V := sorry

end Generic

/-! ## Layer 9.1: the general semisimplification theorem -/

section Semisimplification

variable (k : Type w) [Field k] (C : Type u) [Category.{v} C] [Preadditive C] [Linear k C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear k C] [RigidCategory C]
  [PivotalCategory C] [HasFiniteBiproducts C] [HasBinaryBiproducts C]
  [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]

/-- A **negligible** morphism: `leftTrace (f ≫ g) = 0` for every `g` in the other direction. -/
def IsNegligible {X Y : C} (f : X ⟶ Y) : Prop := ∀ g : Y ⟶ X, leftTrace (f ≫ g) = 0

/-- The hypotheses of README 9.1 on `C`, beyond the instances: `C` is Krull–Schmidt (every object
is a finite biproduct of objects with local endomorphism rings; the field is Tau Ceti's
`TauCeti.IsKrullSchmidt`, which is not at the pin), endomorphism rings of indecomposables are local
with residue field `k` (every endomorphism is a scalar plus a nilpotent), `leftTrace` vanishes on
nilpotent endomorphisms, and `leftDim X = 0 ↔ rightDim X = 0` for indecomposable `X`. -/
structure SemisimplificationHypotheses (k : Type w) [Field k] (C : Type u) [Category.{v} C]
    [Preadditive C] [Linear k C] [MonoidalCategory C] [RigidCategory C] [PivotalCategory C]
    [HasFiniteBiproducts C] [HasBinaryBiproducts C] : Prop where
  exists_iso_biproduct (X : C) :
    ∃ (n : ℕ) (Q : Fin n → C), (∀ i, IsLocalRing (End (Q i))) ∧ Nonempty (X ≅ ⨁ Q)
  exists_isNilpotent_sub (X : C) (hX : Indecomposable X) (f : X ⟶ X) :
    ∃ c : k, IsNilpotent (End.of (f - c • 𝟙 X))
  leftTrace_eq_zero_of_isNilpotent {X : C} (f : X ⟶ X) (hf : IsNilpotent (End.of f)) : leftTrace f = 0
  leftDim_eq_zero_iff (X : C) (hX : Indecomposable X) : leftDim X = 0 ↔ rightDim X = 0

variable {C} {k}

/-- **The negligible morphisms form a tensor ideal** (README 9.1; Barrett–Westbury;
Etingof–Ostrik, §2.2). -/
theorem exists_monoidalIdeal_negligible (h : SemisimplificationHypotheses k C) :
    ∃ I : MonoidalIdeal C, ∀ (X Y : C) (f : X ⟶ Y), f ∈ I.hom X Y ↔ IsNegligible C f := sorry

/-- **The semisimplification is idempotent complete, abelian and finite semisimple**, and its
simple objects are the images of the indecomposables of nonzero dimension (README 9.1;
Etingof–Ostrik, §2.3). The descent of the rigid, pivotal, spherical and braided structures is
not stated: the pinned Tau Ceti has no such instances on `TauCeti.MonoidalQuotient`. -/
theorem semisimplification (h : SemisimplificationHypotheses k C) (I : MonoidalIdeal C)
    (hI : ∀ (X Y : C) (f : X ⟶ Y), f ∈ I.hom X Y ↔ IsNegligible C f) :
    IsIdempotentComplete (MonoidalQuotient I) ∧
      (∃ _ : Abelian (MonoidalQuotient I), IsFiniteSemisimpleCategory (MonoidalQuotient I)) ∧
      ∀ X : C, Indecomposable X →
        (Simple ((toMonoidalQuotient I).obj X) ↔ leftDim X ≠ 0) := sorry

end Semisimplification

end TauCetiRoadmap.QuantumGroupsAtRootsOfUnity
