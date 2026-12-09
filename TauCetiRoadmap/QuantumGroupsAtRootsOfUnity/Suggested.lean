import Mathlib
import TauCeti.LinearAlgebra.RootSystem.HighestRoot.Basic
import TauCeti.LinearAlgebra.RootSystem.DualCoxeterNumber
import TauCeti.LinearAlgebra.RootSystem.LongestElement
import TauCeti.LinearAlgebra.RootSystem.Weyl.DotAction
import TauCeti.LinearAlgebra.RootSystem.Weyl.Sign
import TauCeti.LinearAlgebra.RootSystem.Weyl.Vector
import TauCeti.LinearAlgebra.RootSystem.KostantPartition.Multiplicity
import TauCeti.QuantumGroups.QuantumInteger.Laurent.Basic
import TauCeti.CategoryTheory.Monoidal.Pivotal.Trace
import TauCeti.CategoryTheory.Monoidal.Pivotal.Spherical
import TauCeti.CategoryTheory.Monoidal.Pivotal.Balanced
import TauCeti.CategoryTheory.Semisimple.Basic
import TauCeti.CategoryTheory.Semisimple.GrothendieckRing
import TauCeti.CategoryTheory.Simple.Classes
import TauCeti.CategoryTheory.Monoidal.Envelope.Quotient.Basic
import TauCeti.Algebra.TemperleyLieb.MarkovTrace
import TauCeti.Algebra.TemperleyLieb.JonesWenzl
import TauCeti.Algebra.AlgebraicGroup.SpecialLinear.BinaryForm.Basic
import TauCeti.Algebra.Coalgebra.Subcomodule.Induced
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Abelian
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Monoidal

/-!
# Quantum groups at roots of unity and their fusion categories: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file suggests Lean forms for some of the roadmap's targets, stated against the pinned Mathlib
and Tau Ceti, so that contributors and
reviewers converge on names and signatures; discharging all of them finishes neither a layer nor
the roadmap. `sorry` is allowed in this human-owned roadmap library: these are goals, not proofs.

The README works with an arbitrary root datum of finite type (QuantumEnvelopingAlgebras 0.1's
`CartanDatum` on full lattices `(X, Y)`), which is not available at the pins. Layer 0 decomposes
over the simple factors and ignores the central directions (README 0.1–0.3), so this file models
one simple factor: a Mathlib `RootPairing` over `ℚ` with a base `b`, which is reduced,
irreducible, crystallographic and a root system, together with a weight lattice `X`, a
`Submodule ℤ M` containing the roots on which every simple coroot is integral, so
`ℤΦ ⊆ X ⊆ P`. `X = P` is the simply connected datum and `X = ℤΦ` the adjoint one (for rank one,
`SL₂` and `PGL₂`). `IsIntegralWeight` describes `P`. The data of Layer 0 have real bodies:

* the highest short root `θ_s`, the half square lengths `d_β = (β, β)/2` normalized by `d = 1` on
  short roots, the lacing number `m = d_θ`, the Coxeter number `h` and (from Tau Ceti) the dual
  Coxeter number `h^∨`;
* `ℓ = ord(q²)`, the root levels `ℓ_β = ℓ / gcd(ℓ, d_β)`, Sawin's bound, the level-`ℓ` alcove
  `C_ℓ` in its explicit form (the first bullet of README 0.3), its walls, and the translation
  lattice `M_ℓ` of `W_ℓ = W ⋉ M_ℓ` (README 0.2);
* the quantum Weyl dimension `d_λ(v) ∈ ℤ[v, v⁻¹]` (README 0.4) and its value `d_λ(q)`, by
  evaluation at `v = q`;
* the alcove `C_ℓ ∩ X` of the weight lattice `X`;
* the normalized form `(−,−)`, its denominator `L` on `X` and the scalars `q^((x, y)) = s^(L(x, y))`;
* the Kac–Walton number `Σ_(w ∈ W_ℓ) ε(w) dim Δ(λ)_(w·ν − μ)` (README 9.5), with weight
  multiplicities from Tau Ceti's `RootPairing.kostantMultiplicity`.

Stated with `sorry`: the alcove facts of 0.3 (finiteness, stability under `−w₀`, `0 ∈ C_ℓ` iff
Sawin's bound, the integer-level description, and the fundamental-domain property for the dot
action of `W_ℓ`); the strong linkage relation `↑` of 7.2 and the fact that it stays in one
`W_ℓ`-dot orbit; the divisibility behind `d_λ`, its character formula, and its alternation and
zeros under Sawin's bound (0.4); the general semisimplification theorem (9.1) for an
abstract category satisfying the README's named hypotheses; the rank-one fusion rules for `SL₂`
(10.1); and the alcove description, fusion hypotheses, twists and Kac–Walton formula (2.3,
9.3–9.5) for every weight lattice `X`, in the existential form described next.

`Rep_q(G)`, `Tilt_q(G)` and `C(G, q, s)` are constructions, not signatures, and none of them can be
built at the pins: they need the integral form `U_A` and its specializations `U_k = k ⊗_A U_A`,
which QuantumEnvelopingAlgebras' `Suggested.lean` reports as not statable there. So:

* the general theorem 9.1 is stated about an abstract `k`-linear Krull–Schmidt pivotal category
  satisfying the hypotheses named in README 9.1, which is how 9.2 uses it;
* the headline of 9.3–9.5 together with the twist of 2.3 is stated as the existence of a braided
  spherical fusion category over `k` whose simple classes are indexed by `C_ℓ`, with quantum
  dimensions `d_λ(q)`, twists `q^((λ, λ+2ρ))` and Kac–Walton fusion rules. The README's
  `C(G, q, s)` is the intended witness; the README's statement is about that witness, and this
  form is what survives without the construction.

Not stated here, because they are statements about `Rep_q(G)` or `Tilt_q(G)` at a root of unity:
the category of type-1 modules and its structure (Layer 1), the braiding, ribbon structure and the
twist on all Weyl modules (Layer 2), the double-braiding scalars (3.4), Weyl filtrations of tensor
products and based modules (Layers 4 and 6), canonical bases (Layer 5, which needs `U_A`), quantum
induction and linkage (Layer 7, whose strong linkage relation is defined below), the
tilting classification and tensor closure (Layer 8), the definition 9.2 itself, the sign
comparison (1.6), the change of root datum (1.7), the comparison of `Tilt_q(SL₂)` with
Temperley–Lieb at every `q ∈ kˣ` (10.2), and its consequences for `PGL₂` and `GL₂` (10.3).

The classical corollaries at `q = 1` that need no `U_A` in their statement are stated: on Tau Ceti's
spin model `TauCeti.TemperleyLieb.spinRep` at `q = 1`, the evaluation representation of the
Temperley–Lieb algebra at `δ = −2` on `(K²)^⊗n` (with `false` the first basis vector its cap is
`−ω` and its cup `e₀ ⊗ e₁ − e₁ ⊗ e₀`, for `ω` the determinant form, so each generator acts as
`η ∘ ω`), faithfulness over every field and the Rumer–Teller–Weyl commutant over every infinite
field (README 10.4), and the Jones–Wenzl projections as symmetrizers in characteristic zero
(README 10.5); and, in Tau Ceti's `TauCeti.FGComoduleCat` on the binary forms
`TauCeti.SpecialLinear.binaryForms`, the Clebsch–Gordan rule and the classification of the simple
objects of `Rep(SL₂)` in characteristic zero (README 10.5). The equivalences of the Temperley–Lieb
envelopes with tilting modules and with `Rep(SL₂)`, `Rep(GL₂)` and `Rep(PGL₂)` (README 10.4–10.7)
are statements about the extensions of TemperleyLieb §8.4's evaluation functor and of its variants
in §§8.5–8.6, and over a general field about tilting modules. The pinned Tau Ceti has the linear
Temperley–Lieb category `TauCeti.TLCat` and the monoidal structures on `Mat_` and `Karoubi`, but
none of these functors and no tilting modules.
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
which is long. -/
def lacingNumber : ℤ := halfRootLength b b.highestRoot

/-- The **Coxeter number** `h`, normalized by `h − 1 = ⟨ρ, θ_s^∨⟩` (README, Conventions), the
height of the coroot of `θ_s` in the simple coroots. Tau Ceti's `RootPairing.Base.dualCoxeterNumber`
is `h^∨ = 1 + ⟨ρ, θ^∨⟩` in the same way. -/
def coxeterNumber : ℤ := b.flip.height (highestShortRoot b) + 1

/-- `ℓ = ord(q²)`: QuantumEnvelopingAlgebras' `L`, Sawin's `l'` and Rowell's `ℓ`. It is `0` when
`q²` has infinite order. This is the README's `ℓ` for `q² ≠ 1`; at `q² = 1` the README uses
`ℓ = char k` with every `ℓ_β = ℓ` (Conventions), and the `q = ±1` statements (0.4, 7.2–7.3, 9.3,
10.1) are not stated in this file. At `q = ±1` this definition gives `1`, so Sawin's bound fails
and the statements below that assume it are vacuous there. -/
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

/-- **The alcove of a weight lattice** `X`: `C_ℓ ∩ X`, the README's `C_ℓ` for the root datum with
weight lattice `X` (README 0.3). -/
def alcoveIn (X : Submodule ℤ M) (ℓ : ℕ) : Set M := {x | x ∈ X ∧ x ∈ alcove b ℓ}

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

/-- **One step of strong linkage** (README 7.2): `y = s_(β,n)·x` for a positive root `β` and an
integer `n`, with `y ≤ x`, that is `⟨x+ρ, β^∨⟩ − nℓ_β ≥ 0`. -/
def LinkageStep (ℓ : ℕ) (x y : M) : Prop :=
  ∃ β : ι, b.IsPos β ∧ ∃ n : ℤ,
    0 ≤ P.coroot' β (x + weylVector P b) - n * rootLevel b ℓ β ∧
      y = x - (P.coroot' β (x + weylVector P b) - n * rootLevel b ℓ β) • P.root β

/-- **Strong linkage** `y ↑ x` (README 7.2): a chain of linkage steps from `x` down to `y`. The
strong linkage principle says that every composition factor `L(μ)` of `∇(λ)` has `μ ↑ λ`, for
every field and every root of unity; it is a statement about `Rep_q(G)` and is not stated here. -/
def StronglyLinked (ℓ : ℕ) (y x : M) : Prop := Relation.ReflTransGen (LinkageStep b ℓ) x y

/-- **Strongly linked weights lie in one `W_ℓ`-dot orbit** (README 7.2): `y ↑ x` gives
`y = w·x + γ` with `w ∈ W` and `γ ∈ M_ℓ`. -/
theorem StronglyLinked.exists_affineDotOrbit {ℓ : ℕ} {x y : M} (h : StronglyLinked b ℓ y x) :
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

/-- **`d_λ(q)`**: the value of the quantum Weyl dimension at `v = q`, by the evaluation
`ℤ[v, v⁻¹] → k`. -/
def qWeylDim {k : Type*} [Field k] (q : kˣ) (x : M) : k :=
  LaurentPolynomial.eval₂ (Int.castRingHom k) q (qWeylDimension b x)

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

/-- `L`, the least positive integer with `L·(X, X) ⊆ ℤ` for the weight lattice `X` (README,
Conventions). For `X = P` this is the table of the Conventions; for `PGL₂` (`X = ℤα`) it is `1`. -/
def formDenominator (X : Submodule ℤ M) : ℕ :=
  sInf {L : ℕ | 0 < L ∧ ∀ x ∈ X, ∀ y ∈ X, ∃ n : ℤ, (L : ℚ) * normalizedForm b x y = n}

/-- `q^((x, y)) := s^(L(x, y))` for `x, y ∈ X`, where `s^L = q` (README, Conventions). -/
def qForm (X : Submodule ℤ M) {k : Type*} [Field k] (s : kˣ) (x y : M) : kˣ :=
  s ^ ⌊(formDenominator b X : ℚ) * normalizedForm b x y⌋

/-- **The Kac–Walton number** `Σ_(w ∈ W_ℓ) ε(w) dim Δ(λ)_(w·ν − μ)` (README 9.5), with
`W_ℓ = W ⋉ M_ℓ` acting by `(w, γ)·ν = w·ν + γ`, `ε(w, γ) = ε(w)`, and `dim Δ(λ)_ξ` the Kostant
multiplicity. Only finitely many terms are nonzero. For `λ, μ, ν ∈ C_ℓ` it equals
`Σ_(w ∈ W_ℓ) ε(w) N_(λμ)^(w·ν)` by the Racah–Speiser formula. -/
def kacWalton [Fintype P.weylGroup] (ℓ : ℕ) (x y z : M) : ℤ :=
  ∑ᶠ (γ : M) (_ : γ ∈ affineTranslations b ℓ), ∑ w : P.weylGroup,
    (weylSign P b w : ℤ) * P.kostantMultiplicity b x (dotAction P b w z + γ - y)

/-! ## Layers 2.3 and 9.3–9.5: the fusion category, in existential form -/

/-- **The fusion category of `G` at `q`** (README 9.3–9.5, with the twist of 2.3), in existential
form, for the simple datum with weight lattice `X`. Over an algebraically closed field of
characteristic `0`, or of characteristic `p` with `q² ≠ 1` (the mixed case, README 9.3, following
Andersen's sketch), for `q` satisfying Sawin's bound and `s` with `s^L = q`, there is a braided
spherical fusion category whose simple classes are indexed by `C_ℓ ∩ X`, with
`quantumDim T(λ) = d_λ(q)`, twist `q^((λ, λ+2ρ))` on `T(λ)` for the twist
`TauCeti.balancedOfBraidedPivotal` of its braiding and pivotal structure, and, in characteristic
`0`, fusion coefficients given by the Kac–Walton formula (README 9.5; the mixed-case fusion rules
are not established, see Scope and ownership). The README's `C(G, q, s)` is the intended
witness. -/
theorem exists_fusionCategory_alcove [Fintype P.weylGroup] (X : Submodule ℤ M)
    (hroot : ∀ i, P.root i ∈ X) (hX : ∀ x ∈ X, IsIntegralWeight b x)
    (k : Type) [Field k] [IsAlgClosed k]
    (q s : kˣ) (hchar : CharZero k ∨ q ^ 2 ≠ 1) (hs : s ^ formDenominator b X = q)
    (hq : SawinBound b (level q)) :
    ∃ (C : Type) (_ : Category.{0} C) (_ : Abelian C) (_ : Linear k C) (_ : MonoidalCategory C)
      (_ : MonoidalPreadditive C) (_ : MonoidalLinear k C) (_ : BraidedCategory C)
      (_ : RigidCategory C) (_ : PivotalCategory C) (_ : SphericalCategory C),
      IsFiniteSemisimpleCategory C ∧ Simple (𝟙_ C) ∧ (∀ X Y : C, FiniteDimensional k (X ⟶ Y)) ∧
      ∃ e : SimpleClasses C ≃ alcoveIn b X (level q),
        (∀ S, quantumDim S.repr = qWeylDim b q (e S : M) • 𝟙 (𝟙_ C)) ∧
        (∀ S, (balancedOfBraidedPivotal C).twist.hom.app S.repr =
          ((qForm b X s (e S : M) ((e S : M) + 2 • weylVector P b) : kˣ) : k) • 𝟙 S.repr) ∧
        (CharZero k → ∀ S T U, (fusionCoeff k S T U : ℤ) = kacWalton b (level q) (e S) (e T) (e U)) :=
    sorry

/-! ## Layer 10.1: rank one -/

section RankOne

variable [Fintype P.weylGroup] (hrank : Fintype.card ι = 2) {i : ι} (hi : i ∈ b.support)
include hrank hi

/-- **The `A_(ℓ−1)` fusion rules** (10.1): for `a, b, c ≤ ℓ − 2`, the Kac–Walton number of
`aω, bω, cω` is `1` if `|a − b| ≤ c ≤ min(a + b, 2ℓ − 4 − a − b)` and `c ≡ a + b (mod 2)`, and
`0` otherwise. -/
theorem kacWalton_rankOne {ℓ a b' c : ℕ} (ha : a + 2 ≤ ℓ) (hb : b' + 2 ≤ ℓ) (hc : c + 2 ≤ ℓ) :
    kacWalton b ℓ ((a / 2 : ℚ) • P.root i) ((b' / 2 : ℚ) • P.root i) ((c / 2 : ℚ) • P.root i) =
      if |(a : ℤ) - b'| ≤ c ∧ c ≤ min (a + b') (2 * ℓ - 4 - a - b') ∧ (c : ℤ) ≡ a + b' [ZMOD 2]
      then 1 else 0 := sorry

end RankOne

end RootDatum

/-! ## Layer 9.1: the general semisimplification theorem -/

section Semisimplification

variable (k : Type w) [Field k] (C : Type u) [Category.{v} C] [Preadditive C] [Linear k C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear k C] [RigidCategory C]
  [PivotalCategory C] [HasFiniteBiproducts C] [HasBinaryBiproducts C]
  [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]

/-- A **negligible** morphism: `leftTrace (f ≫ g) = 0` for every `g` in the other direction. -/
def IsNegligible {X Y : C} (f : X ⟶ Y) : Prop := ∀ g : Y ⟶ X, leftTrace (f ≫ g) = 0

/-- The hypotheses of README 9.1 on `C`, beyond the instances: `C` is Krull–Schmidt in the sense of
ArtinAlgebras §0.2 (every object is a finite biproduct of objects with local endomorphism rings,
spelled out in the first field), endomorphism rings of indecomposables are local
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

/-! ## Layers 10.4–10.5: the classical corollaries at `q = 1` -/

section Classical

/-- **Faithfulness at `δ = −2`** (README 10.4). Over every field, the spin model at `q = 1`, the
representation of the Temperley–Lieb algebra on `n` strands at `δ = −2` on `(K²)^⊗n`, is
injective: a corollary of 10.2 at `q = 1`, which identifies the algebra with
`End_SL₂((K²)^⊗n)` in every characteristic. -/
theorem injective_spinRep_one (K : Type*) [Field K] {δ : K}
    (hδ : δ = -(((1 : Kˣ) : K) + (((1 : Kˣ)⁻¹ : Kˣ) : K))) (n : ℕ) :
    Function.Injective (TauCeti.TemperleyLieb.spinRep (n := n) (1 : Kˣ) hδ) :=
  sorry

/-- **The Rumer–Teller–Weyl theorem, on endomorphisms** (README 10.4). Over every infinite field,
the image of the Temperley–Lieb algebra on `n` strands at `δ = −2` in `End((K²)^⊗n)` is exactly
the commutant of the diagonal action of `SL₂(K)`, the matrix of `g` on `(K²)^⊗n` having entries
`∏ₗ g (s l) (t l)` at the spin configurations `s`, `t`. With `injective_spinRep_one`, the planar
matchings on `2n` points are a basis of the `SL₂`-equivariant endomorphisms, in every
characteristic; infiniteness is needed for the points of `SL₂` to detect comodule maps. -/
theorem range_spinRep_one_eq_centralizer (K : Type*) [Field K] [Infinite K] {δ : K}
    (hδ : δ = -(((1 : Kˣ) : K) + (((1 : Kˣ)⁻¹ : Kˣ) : K))) (n : ℕ) :
    (TauCeti.TemperleyLieb.spinRep (n := n) (1 : Kˣ) hδ).range =
      Subalgebra.centralizer K
        (Set.range fun g : Matrix.SpecialLinearGroup Bool K ↦
          Matrix.of fun s t : Fin n → Bool ↦ ∏ l, (g : Matrix Bool Bool K) (s l) (t l)) :=
  sorry

/-- **The Jones–Wenzl projection is the symmetrizer** (README 10.5). Over a field of
characteristic zero, at `δ = −2` the spin model sends the Jones–Wenzl projection on `n` strands to
`(n!)⁻¹ ∑_σ σ`, the projection of `(K²)^⊗n` onto its symmetric tensors `Sym^n K²`. Each generator
acts as `s_i − 1`, with `s_i` the transposition of the factors `i`, `i + 1`. -/
theorem spinRep_one_jonesWenzl (K : Type*) [Field K] [CharZero K] {δ : K}
    (hδ : δ = -(((1 : Kˣ) : K) + (((1 : Kˣ)⁻¹ : Kˣ) : K))) (n : ℕ) :
    TauCeti.TemperleyLieb.spinRep (n := n) (1 : Kˣ) hδ (TauCeti.TemperleyLieb.jonesWenzl δ n) =
      (n.factorial : K)⁻¹ • ∑ σ : Equiv.Perm (Fin n),
        Matrix.of fun s t : Fin n → Bool ↦ if s = t ∘ σ then (1 : K) else 0 :=
  sorry

/-- The binary forms of degree `d`, as an object of Tau Ceti's category `Rep(SL₂)` of
finite-dimensional comodules over `O(SL₂)`: the subcomodule
`TauCeti.SpecialLinear.binaryForms K d` of the polynomial functions on `K²`, with its inherited
coaction. -/
noncomputable abbrev binaryFormsRep (K : Type u) [Field K] (d : ℕ) :
    TauCeti.FGComoduleCat.{u, u, u} K (TauCeti.SpecialLinear.coordinateHopfAlgebra K 2) :=
  letI := TauCeti.SpecialLinear.polynomialComodule K 2
  TauCeti.FGComoduleCat.of (TauCeti.SpecialLinear.binaryForms K d)

/-- **Clebsch–Gordan for `SL₂`** (README 10.5). Over a field of characteristic zero,
`Sym^a V ⊗ Sym^b V ≅ ⊞ Sym^c V` over `c = a + b, a + b − 2, …, |a − b|` in `Rep(SL₂)`, with the
binary forms of degree `c` as `Sym^c V`: 10.1 at `q = 1` through 1.8, or the Temperley–Lieb
Clebsch–Gordan rule transported along 10.5's equivalence. -/
theorem nonempty_tensor_iso_biproduct_binaryFormsRep (K : Type u) [Field K] [CharZero K]
    (a b : ℕ) :
    Nonempty (binaryFormsRep K a ⊗ binaryFormsRep K b ≅
      ⨁ fun c : Fin (min a b + 1) ↦ binaryFormsRep K (a + b - 2 * (c : ℕ))) :=
  sorry

/-- **The simple objects of `Rep(SL₂)`** (README 10.5). Over a field of characteristic zero, every
simple finite-dimensional `SL₂`-comodule is isomorphic to the binary forms of exactly one
degree. -/
theorem existsUnique_nonempty_iso_binaryFormsRep (K : Type u) [Field K] [CharZero K]
    (X : TauCeti.FGComoduleCat.{u, u, u} K (TauCeti.SpecialLinear.coordinateHopfAlgebra K 2))
    [Simple X] :
    ∃! d : ℕ, Nonempty (X ≅ binaryFormsRep K d) :=
  sorry

end Classical

end TauCetiRoadmap.QuantumGroupsAtRootsOfUnity
