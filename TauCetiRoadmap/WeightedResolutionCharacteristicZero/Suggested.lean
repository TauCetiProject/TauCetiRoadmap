module

import Mathlib

/-!
# Weighted resolution of singularities in characteristic zero: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and each with `sorry`, the headline theorems of the roadmap that are statable there, with the few
definitions they need: the invariant order on finite sequences of rationals, the value sets `Γ_n`,
presentations of centres at a point with their monomial ideals, and the stalk of an ideal sheaf.

Stated here:
* the well-ordering of the value sets `Γ̄_n = Γ_n ∪ {(0), ()}` (README §0.2), which makes every
  strictly decreasing sequence of invariants in bounded dimension finite;
* unique admissibility at an arbitrary point of a smooth `k`-scheme, `k` of characteristic zero
  (README §3.4): among the centres at the point admissible for a nonzero proper ideal of the local
  ring there is one of largest invariant, its invariant lies in `Γ_m`, `m` its number of
  parameters, and every admissible centre with that invariant is the same centre; and, for an
  ideal sheaf, near the point the invariant is at most its value there, with equality exactly on
  the support of that centre;
* upper semicontinuity of the invariant, and finiteness of its values on a quasi-compact smooth
  `k`-scheme (README §3.3);
* invariance of the invariant under smooth morphisms (README §3.2).
Centres at a point are given by presentations in the local ring, and admissibility by the
monomial test of README §2.1, which is how README §§2.1 and 3.4 read the centres of
WeightedBlowUps §6.5 at a point.

Not statable at the pins:
* the maximal admissible centre `J(I)` of a coherent ideal on a smooth `k`-scheme or on a
  Deligne–Mumford stack (README §§4.1–4.2): a centre is a valuative `ℚ`-ideal, a section of a sheaf
  on the Zariski–Riemann space of the scheme (WeightedBlowUps §§5.1, 6.5), and the pinned libraries
  have neither that space nor algebraic stacks (SchemeAndStackFoundations §§1.19–1.20);
* the drop of the maximal invariant under the weighted blow-up of the maximal admissible centre,
  and principalization by weighted blow-ups (README §§5.1–5.3): a weighted blow-up is a smooth
  Deligne–Mumford stack (WeightedBlowUps §§4.7, 6.5), and the pins have no algebraic stacks;
* weighted embedded resolution of Deligne–Mumford pairs and non-embedded resolution of reduced
  pure-dimensional Deligne–Mumford stacks of finite type (README §§6.2, 6.4): besides algebraic
  stacks they need strict transforms over stacks and birational, generically representable
  morphisms of stacks (README, supplier gaps on WeightedBlowUps §4.7 and SchemeAndStackFoundations
  §1.20);
* the abelian stabilisers of the output over a scheme and the abelian quotient singularities of
  its coarse space (README §6.5): they need algebraic stacks, automorphism groups of their points
  and coarse moduli spaces, none of which is at the pins.
Mathlib's stacks for a Grothendieck topology (`CategoryTheory.Pseudofunctor.IsStack`) carry no
atlas, so they are not algebraic stacks.
-/

open AlgebraicGeometry IsLocalRing

universe u

namespace TauCetiRoadmap.WeightedResolutionCharacteristicZero

noncomputable section

/-! ## Layer 0: values of the invariant -/

/-- **Invariants with the invariant order** (README §0.1; Abramovich–Temkin–Włodarczyk, §1.2 after
Remark 1.2.4 and §5.1). An invariant is a finite sequence of rational numbers. For sequences `s`
and `t`, `s < t` when `s_i < t_i` at the first index where they differ, or when `t` is a proper
initial segment of `s`: append `+∞` to both and compare lexicographically. A proper initial segment
is therefore *larger*, the reverse of Mathlib's order on `List ℚ`, and the empty sequence, the
invariant of the zero ideal, is the largest invariant. -/
def Invariant : Type := List ℚ

/-- The invariant order (README §0.1): the order induced by Mathlib's lexicographic order on
`List (WithTop ℚ)` along the injective map `s ↦ s ++ [⊤]`. -/
instance : LinearOrder Invariant :=
  LinearOrder.lift' (fun s : List ℚ => s.map ((↑) : ℚ → WithTop ℚ) ++ [⊤]) fun _ _ h =>
    (List.map_injective_iff.mpr WithTop.coe_injective) (List.append_cancel_right h)

/-- The invariant order puts a proper initial segment above the sequences it begins (README §0.1,
Checks): `(1, 2, 1) < (1, 2)`, whereas Mathlib's order on `List ℚ` has `(1, 2) < (1, 2, 1)`. -/
example : @LT.lt Invariant _ ([1, 2, 1] : List ℚ) ([1, 2] : List ℚ) := by decide

/-- **The value sets `Γ_n`** (README §0.2; Abramovich–Temkin–Włodarczyk, §5.1 after Remark 5.1.2,
with the factorials `(b_j − 1)!` of the README's conventions). `Γ_0` is empty, and a sequence lies
in `Γ_{n+1}` when it is `(b, t)` with `b` a positive integer and either `t` empty or
`(b − 1)!·t ∈ Γ_n`. Equivalently, `Γ_n` is the set of sequences `(a₁, …, a_k)` of rationals with
`1 ≤ k ≤ n` for which `b₁ = a₁` and `b_i = a_i·∏_{j<i}(b_j − 1)!` are positive integers. -/
def valueSet : ℕ → Set (List ℚ)
  | 0 => ∅
  | n + 1 => {s | ∃ b : ℕ, 1 ≤ b ∧ ∃ t : List ℚ, s = (b : ℚ) :: t ∧
      (t = [] ∨ t.map (fun a => ((b - 1).factorial : ℚ) * a) ∈ valueSet n)}

/-- **The values of the invariant are well-ordered** (README §0.2; Abramovich–Temkin–Włodarczyk,
§5.1 after Remark 5.1.2 and Theorem 1.2.2). For every `n`, the set `Γ̄_n = Γ_n ∪ {(0), ()}` is
well-founded for the invariant order: it contains no infinite strictly decreasing sequence. Its
least element is `(0)`, the invariant of the unit ideal, and its largest is `()`. -/
theorem isWF_valueSet (n : ℕ) :
    Set.IsWF (α := Invariant) (valueSet n ∪ {[0], []}) := by
  sorry

/-! ## Layer 2: admissible centres -/

/-- **Presentations of centres at a point** (README §2.1; the centres of WeightedBlowUps §6.5 at a
point). In a local ring `R`, a family `x₁, …, x_k` of elements of the maximal ideal whose classes in
`𝔪/𝔪²` are linearly independent over the residue field, which in a regular local ring means part of
a regular system of parameters, together with positive rational exponents `a₁ ≤ ⋯ ≤ a_k`: the centre
`(x₁^{a₁}, …, x_k^{a_k})`. The family may be empty; it then presents no centre at the point, and its
monomial ideal `I_1` is zero (see `CentrePresentation.ideal`). -/
structure CentrePresentation (R : Type u) [CommRing R] [IsLocalRing R] where
  /-- The number `k` of parameters. -/
  length : ℕ
  /-- The parameters `x₁, …, x_k`. -/
  x : Fin length → R
  /-- The exponents `a₁, …, a_k`. -/
  a : Fin length → ℚ
  /-- The parameters vanish at the closed point. -/
  x_mem : ∀ i, x i ∈ maximalIdeal R
  /-- The classes of the parameters in `𝔪/𝔪²` are linearly independent. -/
  linearIndependent :
    LinearIndependent (ResidueField R) fun i => toCotangentSpace R ⟨x i, x_mem i⟩
  /-- The exponents are positive. -/
  a_pos : ∀ i, 0 < a i
  /-- The exponents are nondecreasing. -/
  a_monotone : Monotone a

namespace CentrePresentation

variable {R : Type u} [CommRing R] [IsLocalRing R]

/-- **The monomial ideals of a centre** (README §2.1). For `q ∈ ℚ`, the ideal generated by the
monomials `x^b = ∏ x_i^{b_i}` with `Σ_i b_i / a_i ≥ q`. In the local ring of a smooth `k`-scheme
and for `q ≥ 0` it is the stalk of the ideal `I_{qJ}` of the centre `J = (x^a)` (WeightedBlowUps
§5.1), by the monomial test of README §2.1; so `J` is admissible for an ideal `I` exactly when
`I ≤ c.ideal 1`. -/
def ideal (c : CentrePresentation R) (q : ℚ) : Ideal R :=
  Ideal.span {f | ∃ b : Fin c.length → ℕ, q ≤ ∑ i, (b i : ℚ) / c.a i ∧ f = ∏ i, c.x i ^ b i}

/-- The invariant `(a₁, …, a_k)` of a centre (README §2.1). -/
def invariant (c : CentrePresentation R) : Invariant := List.ofFn c.a

end CentrePresentation

/-! ## Layer 3: the invariant and the centre of an ideal at a point -/

/-- The stalk `I_p ⊆ 𝒪_{Y,p}` of an ideal sheaf `I` on a scheme `Y`: the ideal generated by the
germs at `p` of the sections of `I` over the affine opens containing `p`. -/
def stalkIdeal {Y : Scheme.{u}} (I : Y.IdealSheafData) (p : Y) : Ideal (Y.presheaf.stalk p) :=
  ⨆ (U : Y.affineOpens) (hp : p ∈ U.1), (I.ideal U).map (Y.presheaf.germ U.1 p hp).hom

/-- **Unique admissibility** (README §3.4; Abramovich–Temkin–Włodarczyk, Theorem 5.3.1 and
Theorem 1.2.5 (1)–(2); Quek, Theorem 6.5, for the trivial logarithmic structure). Let `k` be a field
of characteristic zero, `Y` a smooth `k`-scheme, `p ∈ Y` any point, closed or not, and `I` a nonzero
proper ideal of `𝒪_{Y,p}`. There is a centre at `p` admissible for `I`, the centre `J_p(I)`, whose
invariant `inv_I(p)` is at least that of every admissible centre at `p`; `inv_I(p)` lies in
`Γ_m`, `m` the number of parameters, that is, the numbers `b_i` of README §3.1 are integers; and an
admissible centre at `p` with invariant `inv_I(p)` is `J_p(I)`: it has the same monomial ideals. -/
theorem exists_maximal_admissible_centre {k : Type u} [Field k] [CharZero k] {Y : Scheme.{u}}
    (f : Y ⟶ Spec (.of k)) [Smooth f] (p : Y) (I : Ideal (Y.presheaf.stalk p))
    (hI : I ≠ ⊥) (hI' : I ≠ ⊤) :
    ∃ c : CentrePresentation (Y.presheaf.stalk p), I ≤ c.ideal 1 ∧
      List.ofFn c.a ∈ valueSet c.length ∧
      (∀ c' : CentrePresentation (Y.presheaf.stalk p), I ≤ c'.ideal 1 →
        c'.invariant ≤ c.invariant) ∧
      ∀ c' : CentrePresentation (Y.presheaf.stalk p), I ≤ c'.ideal 1 →
        c'.invariant = c.invariant → ∀ q, c'.ideal q = c.ideal q := by
  sorry

/-- **The support of the centre near the point** (README §3.4, fourth item;
Abramovich–Temkin–Włodarczyk, Theorem 5.3.1 (4) and Theorem 1.2.5 (1)). Let `k` be a field of
characteristic zero, `Y` a smooth `k`-scheme, `I` an ideal sheaf on `Y` and `p ∈ Y` a point at which
the stalk `I_p` is neither zero nor the unit ideal. There are an open neighbourhood `U` of `p` and a
centre at `p` admissible for `I_p`, presented by the germs at `p` of sections `x₁, …, x_m` of `𝒪_Y`
over `U` with exponents `a₁ ≤ ⋯ ≤ a_m`, such that at every point `q ∈ U` every centre admissible for
`I_q` has invariant at most `(a₁, …, a_m)`, and some centre admissible for `I_q` has invariant
`(a₁, …, a_m)` exactly when every `x_i` vanishes at `q`. At `q = p` this makes `(a₁, …, a_m)` the
invariant `inv_I(p)`, so the centre is `J_p(I)`: on `U`, `inv_I ≤ inv_I(p)`, and the locus where
`inv_I = inv_I(p)` is the support `V(x₁, …, x_m)` of `J_p(I)`. -/
theorem exists_maximal_admissible_centre_nhds {k : Type u} [Field k] [CharZero k]
    {Y : Scheme.{u}} (f : Y ⟶ Spec (.of k)) [Smooth f] (I : Y.IdealSheafData) (p : Y)
    (hI : stalkIdeal I p ≠ ⊥) (hI' : stalkIdeal I p ≠ ⊤) :
    ∃ (U : Y.Opens) (hp : p ∈ U) (c : CentrePresentation (Y.presheaf.stalk p))
      (x : Fin c.length → Γ(Y, U)),
      (∀ i, (Y.presheaf.germ U p hp).hom (x i) = c.x i) ∧ stalkIdeal I p ≤ c.ideal 1 ∧
      ∀ q (hq : q ∈ U),
        (∀ c' : CentrePresentation (Y.presheaf.stalk q), stalkIdeal I q ≤ c'.ideal 1 →
          c'.invariant ≤ c.invariant) ∧
        ((∃ c' : CentrePresentation (Y.presheaf.stalk q), stalkIdeal I q ≤ c'.ideal 1 ∧
            c'.invariant = c.invariant) ↔
          ∀ i, (Y.presheaf.germ U q hq).hom (x i) ∈ maximalIdeal (Y.presheaf.stalk q)) := by
  sorry

/-- **Smooth invariance of the invariant** (README §3.2; Abramovich–Temkin–Włodarczyk, Theorem 5.1.3
(3); Quek, Lemma 6.3 (iii)). Let `g : Y′ → Y` be a smooth morphism of smooth `k`-schemes, `k` of
characteristic zero, `p′ ∈ Y′`, and `I` an ideal of `𝒪_{Y,g(p′)}`. For every invariant `α`, some
centre at `p′` admissible for `I·𝒪_{Y′,p′}` has invariant at least `α` exactly when some centre at
`g(p′)` admissible for `I` has; with unique admissibility, `inv_{I𝒪_{Y′}}(p′) = inv_I(g(p′))`. -/
theorem exists_admissible_le_stalkMap_iff {k : Type u} [Field k] [CharZero k]
    {Y Y' : Scheme.{u}} (f : Y ⟶ Spec (.of k)) [Smooth f] (g : Y' ⟶ Y) [Smooth g] (p' : Y')
    (I : Ideal (Y.presheaf.stalk (g p'))) (α : Invariant) :
    (∃ c : CentrePresentation (Y'.presheaf.stalk p'),
        I.map (g.stalkMap p').hom ≤ c.ideal 1 ∧ α ≤ c.invariant) ↔
      ∃ c : CentrePresentation (Y.presheaf.stalk (g p')), I ≤ c.ideal 1 ∧ α ≤ c.invariant := by
  sorry

/-- **Upper semicontinuity of the invariant** (README §3.3; Abramovich–Temkin–Włodarczyk, Theorem
5.1.3 (2); Quek, Lemma 6.3 (ii)). Let `I` be an ideal sheaf on a smooth `k`-scheme `Y`, `k` of
characteristic zero, and `α` an invariant. The points `p` at which some centre admissible for the
stalk `I_p` has invariant at least `α` form a closed set. By unique admissibility this set is
`{p : inv_I(p) ≥ α}` within the support of `𝒪_Y/I`, the zero stalks contributing through the empty
family, of invariant `()`. -/
theorem isClosed_setOf_exists_admissible_le {k : Type u} [Field k] [CharZero k]
    {Y : Scheme.{u}} (f : Y ⟶ Spec (.of k)) [Smooth f] (I : Y.IdealSheafData) (α : Invariant) :
    IsClosed {p : Y | ∃ c : CentrePresentation (Y.presheaf.stalk p),
      stalkIdeal I p ≤ c.ideal 1 ∧ α ≤ c.invariant} := by
  sorry

/-- **The invariant takes finitely many values** (README §3.3; Abramovich–Temkin–Włodarczyk,
Theorem 5.1.3 (2)). On a quasi-compact smooth `k`-scheme `Y`, `k` of characteristic zero, the
largest invariants of admissible centres for the stalks of an ideal sheaf `I`, over all points of
`Y`, form a finite set: the values of `inv_I` on the support of `𝒪_Y/I`. -/
theorem finite_setOf_maximal_admissible_inv {k : Type u} [Field k] [CharZero k]
    {Y : Scheme.{u}} (f : Y ⟶ Spec (.of k)) [Smooth f] [CompactSpace Y]
    (I : Y.IdealSheafData) :
    {α : Invariant | ∃ p : Y, ∃ c : CentrePresentation (Y.presheaf.stalk p),
      stalkIdeal I p ≤ c.ideal 1 ∧ c.invariant = α ∧
        ∀ c' : CentrePresentation (Y.presheaf.stalk p), stalkIdeal I p ≤ c'.ideal 1 →
          c'.invariant ≤ α}.Finite := by
  sorry

end

end TauCetiRoadmap.WeightedResolutionCharacteristicZero
