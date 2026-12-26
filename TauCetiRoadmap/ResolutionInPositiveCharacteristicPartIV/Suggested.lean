module

public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.Subring
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.RingTheory.PowerSeries.Restricted
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import TauCeti.Analysis.Normed.Ring.UnitBall
public import TauCeti.FieldTheory.Frobenius.PBasis
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperUnitriangular.Basic

/-!
# Resolution in positive characteristic, part IV: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which is definitive. This file
states, against the pinned Mathlib and Tau Ceti, the headline theorems of the roadmap, each with
`sorry`, with the definitions they need: the residue field of an ultrametric normed field (Mathlib
`IsLocalRing.ResidueField` of the Tau Ceti unit ball, with the residue map `residue` and the
instance `charP_residueField`), the frame norm on Tau Ceti's unitriangular group, the distortion
of a finite family, additive polynomials, anisotropic presentations and presentations, retract
subgroups with their characters and splittings, frame actions with wound stabilisers and wound
reduction, descent diagrams, closure under additive roots, potent arcs, metric ultrapowers,
diagonal data and defect fields.

Stated: p-bases of small distortion (§3.3), presentations of the values of a polynomial (§4.3),
splitting of characters of retract subgroups (§4.4(b)), unipotent descent (§5.3(a)), the norm gap
(§5.5(a)), integral ratios (§5.6(b)), the algebraically closed ambient field with a diagonal datum
(§6.4) and the strict bound from the absence of potent arcs (§7.3).
The two named statements of Layer 9, the emptiness of defect fields (§9.1) and the potent-arc
theorem (§9.2), are defined as propositions; no theorem of this file asserts them.

Not statable at the pins:

* §7.2, that the defect clause holds exactly when the rational field is not inseparably
  defectless: neither pinned library has inseparably defectless valued fields, or the defect of a
  finite extension of valued fields (DefectOfValuedFields §2.1 plans them).
* §8.3(i), the existence of Cartier data of a complete coordinate basis: the data are tied
  together by the action of a frame on Plücker data, the dual of the tensor power of its action on
  the values of words, and neither pinned library has a carrier for that action; writing it out
  would be a long encoding of word matrices and their tensor powers.

Two statements are written in an equivalent form. A metric ultrapower (§6.2) is a surjective ring
map from the bounded sequences onto the target whose norm is the limit of the norms along the
ultrafilter (MetricUltraproductsOfNormedRings §§3.1 and 3.6). In §7.3 the ring map into bounded
series `B(L)` with `‖σ(x)‖ ≤ ‖x‖^(p^e)` is a ring map into `L⟦T⟧` with every coefficient of `σ(x)`
of norm at most `‖x‖^(p^e)`, and the distance from the constant map is read on the coefficients of
positive degree.
-/

@[expose] public section

namespace TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIV

open Filter Topology TauCeti
open scoped Polynomial PowerSeries

noncomputable section

universe u

/-! ## Conventions -/

/-- The residue field of a normed field of characteristic `p` has characteristic `p`. -/
instance charP_residueField {p : ℕ} [Fact p.Prime] {K : Type*} [NormedField K]
    [IsUltrametricDist K] [CharP K p] :
    CharP (IsLocalRing.ResidueField (Subring.unitClosedBall K)) p :=
  charP_of_injective_ringHom
    ((IsLocalRing.residue (Subring.unitClosedBall K)).comp
      (ZMod.castHom (dvd_refl p) (Subring.unitClosedBall K))).injective p

/-- The residue of an element of an ultrametric normed field: the class of `x` in the residue
field when `‖x‖ ≤ 1`, and `0` otherwise. -/
def residue {K : Type*} [NormedField K] [IsUltrametricDist K] (x : K) :
    IsLocalRing.ResidueField (Subring.unitClosedBall K) :=
  open Classical in
  if h : ‖x‖ ≤ 1 then IsLocalRing.residue _ ⟨x, (Subring.mem_unitClosedBall).2 h⟩ else 0

/-! ## Layer 1: Unitriangular frames over normed rings -/

/-- The frame norm (§1.2): `‖g‖ = max(1, max_(i<j) ‖g_ij‖^(1/(j−i)))`, the least `r ≥ 1` with
`‖g_ij‖ ≤ r^(j−i)` for all `i < j`. -/
def frameNorm {R : Type*} [NormedCommRing R] {n : ℕ} (g : upperUnitriangularGroup (Fin n) R) :
    ℝ :=
  max 1 (⨆ q : {q : Fin n × Fin n // q.1 < q.2},
    ‖(g : GL (Fin n) R) q.1.1 q.1.2‖ ^ ((1 : ℝ) / (((q.1.2 : ℕ) - (q.1.1 : ℕ) : ℕ) : ℝ)))

/-! ## Layer 3: p-bases of normed fields of characteristic p -/

/-- A finite family `x` of a normed field has distortion at most `a` (§3.1): every term of every
p-sum `Σ_e c_e^p x^e` has norm at most `a` times the norm of the sum. -/
def HasDistortionLE (p : ℕ) {F : Type*} [NormedField F] {m : ℕ} (x : Fin m → F) (a : ℝ) :
    Prop :=
  ∀ (c : (Fin m → Fin p) → F) (e : Fin m → Fin p),
    ‖c e ^ p * ∏ i, x i ^ (e i : ℕ)‖ ≤ a * ‖∑ e', c e' ^ p * ∏ i, x i ^ (e' i : ℕ)‖

/-- **p-bases of small distortion** (§3.3). In a complete normed field of characteristic `p`
with a p-basis of length `n`, a p-independent family of distortion at most `b` extends, for
every `a > b`, to a p-basis of distortion at most `a` whose new members lie in a prescribed
dense subset. -/
theorem exists_isPBasis_hasDistortionLE_append {p : ℕ} [Fact p.Prime] {F : Type*}
    [NormedField F] [CharP F p] [CompleteSpace F] {n m : ℕ}
    (hF : ∃ y : Fin n → F, IsPBasis p y) (x : Fin m → F) (hx : IsPIndependent p x) {b a : ℝ}
    (hb : HasDistortionLE p x b) (hab : b < a) {S : Set F} (hS : Dense S) :
    ∃ y : Fin (n - m) → F, (∀ i, y i ∈ S) ∧ IsPBasis p (Fin.append x y) ∧
      HasDistortionLE p (Fin.append x y) a := by
  sorry

/-! ## Layer 4: Additive presentations and characters of unitriangular groups -/

/-- A p-polynomial, which §4.1 calls additive: every exponent occurring in it is a power of `p`.
The Conventions of AdditivePolynomialsAndWoundUnipotentGroups give this exponent condition, in any
family of variables, the same name, and its §1.1 keeps the word "additive" for the identity
`P(x + y) = P(x) + P(y)`; for a prime `p` with `p = 0` in the ring the two notions agree. -/
def IsPPolynomial (p : ℕ) {R : Type*} [CommRing R] (P : R[X]) : Prop :=
  ∀ m ∈ P.support, ∃ e : ℕ, m = p ^ e

/-- An anisotropic presentation (§4.1): a finite family of nonzero additive polynomials whose
leading terms `Σ_i lc(P_i)·y_i^(deg P_i)` vanish on `k^ι` only at `0`. -/
def IsAnisotropicPresentation (p : ℕ) {k : Type*} [Field k] {ι : Type*} [Fintype ι]
    (P : ι → k[X]) : Prop :=
  (∀ i, IsPPolynomial p (P i) ∧ P i ≠ 0) ∧
    ∀ y : ι → k, ∑ i, (P i).leadingCoeff * y i ^ (P i).natDegree = 0 → y = 0

/-- A family `P` of polynomials in one variable presents `f` (§4.3): over every `k`-algebra `A`
and for every additive subgroup `G ⊆ A`, all values of `f` lie in `G` exactly when all values of
all `P_i` do. -/
def Presents {k : Type u} [Field k] {σ : Type*} (f : MvPolynomial σ k) {ι : Type*}
    (P : ι → k[X]) : Prop :=
  ∀ (A : Type u) [CommRing A] [Algebra k A] (G : AddSubgroup A),
    (∀ a : σ → A, MvPolynomial.aeval a f ∈ G) ↔ ∀ (i : ι) (y : A), Polynomial.aeval y (P i) ∈ G

/-- **Presentations of the values of a polynomial** (§4.3). Over an infinite field of
characteristic `p`, every polynomial in finitely many variables with zero constant term is
presented by an anisotropic presentation on a finite index set. -/
theorem exists_isAnisotropicPresentation_presents {p : ℕ} [Fact p.Prime] {k : Type u} [Field k]
    [CharP k p] [Infinite k] {σ : Type*} [Finite σ] (f : MvPolynomial σ k)
    (hf : MvPolynomial.constantCoeff f = 0) :
    ∃ (m : ℕ) (P : Fin m → k[X]), IsAnisotropicPresentation p P ∧ Presents f P := by
  sorry

/-- A retract subgroup of `U_n` over `k` (§4.4): subgroups `H(A) ⊆ U_n(A)` for the
`k`-algebras `A`, with maps `π_A : U_n(A) → H(A)`, not necessarily homomorphisms, equal to the
identity on `H(A)` and natural in `A`. -/
structure RetractSubgroup (k : Type u) [Field k] (n : ℕ) where
  /-- The subgroup `H(A)`. -/
  carrier : ∀ (A : Type u) [CommRing A] [Algebra k A], Subgroup (upperUnitriangularGroup (Fin n) A)
  /-- The retraction `π_A`. -/
  retract : ∀ (A : Type u) [CommRing A] [Algebra k A],
    upperUnitriangularGroup (Fin n) A → upperUnitriangularGroup (Fin n) A
  retract_mem : ∀ (A : Type u) [CommRing A] [Algebra k A] (g : upperUnitriangularGroup (Fin n) A),
    retract A g ∈ carrier A
  retract_eq_self : ∀ (A : Type u) [CommRing A] [Algebra k A]
    (g : upperUnitriangularGroup (Fin n) A), g ∈ carrier A → retract A g = g
  retract_map : ∀ (A B : Type u) [CommRing A] [Algebra k A] [CommRing B] [Algebra k B]
    (φ : A →ₐ[k] B) (g : upperUnitriangularGroup (Fin n) A),
    retract B (UpperUnitriangularGroup.map (φ : A →+* B) g) =
      UpperUnitriangularGroup.map (φ : A →+* B) (retract A g)

/-- A character of a retract subgroup (§4.4): maps `χ_A : U_n(A) → A`, natural in `A`, additive
on `H(A)`. -/
structure RetractSubgroup.Character {k : Type u} [Field k] {n : ℕ} (H : RetractSubgroup k n) where
  /-- The map `χ_A`. -/
  toFun : ∀ (A : Type u) [CommRing A] [Algebra k A], upperUnitriangularGroup (Fin n) A → A
  natural : ∀ (A B : Type u) [CommRing A] [Algebra k A] [CommRing B] [Algebra k B]
    (φ : A →ₐ[k] B) (g : upperUnitriangularGroup (Fin n) A),
    toFun B (UpperUnitriangularGroup.map (φ : A →+* B) g) = φ (toFun A g)
  map_mul : ∀ (A : Type u) [CommRing A] [Algebra k A] (g h : upperUnitriangularGroup (Fin n) A),
    g ∈ H.carrier A → h ∈ H.carrier A → toFun A (g * h) = toFun A g + toFun A h

/-- A splitting of a character `χ` through a family `P` (§4.4): natural coordinates
`c_A : U_n(A) → A^ι`, additive on `H(A)` with `Σ_i P_i(c_i(g)) = χ(g)` there, and a natural
section `s_A : A^ι → H(A)` with `s(0) = 1`, `χ(s(y)) = Σ_i P_i(y_i)` and `c(s(y)) = y`. -/
structure RetractSubgroup.Character.Splitting {k : Type u} [Field k] {n : ℕ} {H : RetractSubgroup k n}
    (χ : H.Character) {ι : Type} [Fintype ι] (P : ι → k[X]) where
  /-- The coordinates `c_A`. -/
  coord : ∀ (A : Type u) [CommRing A] [Algebra k A], upperUnitriangularGroup (Fin n) A → ι → A
  /-- The section `s_A`. -/
  sect : ∀ (A : Type u) [CommRing A] [Algebra k A], (ι → A) → upperUnitriangularGroup (Fin n) A
  coord_natural : ∀ (A B : Type u) [CommRing A] [Algebra k A] [CommRing B] [Algebra k B]
    (φ : A →ₐ[k] B) (g : upperUnitriangularGroup (Fin n) A),
    coord B (UpperUnitriangularGroup.map (φ : A →+* B) g) = φ ∘ coord A g
  sect_natural : ∀ (A B : Type u) [CommRing A] [Algebra k A] [CommRing B] [Algebra k B]
    (φ : A →ₐ[k] B) (y : ι → A),
    sect B (φ ∘ y) = UpperUnitriangularGroup.map (φ : A →+* B) (sect A y)
  sect_mem : ∀ (A : Type u) [CommRing A] [Algebra k A] (y : ι → A), sect A y ∈ H.carrier A
  coord_one : ∀ (A : Type u) [CommRing A] [Algebra k A], coord A 1 = 0
  coord_mul : ∀ (A : Type u) [CommRing A] [Algebra k A] (g h : upperUnitriangularGroup (Fin n) A),
    g ∈ H.carrier A → h ∈ H.carrier A → coord A (g * h) = coord A g + coord A h
  sum_coord : ∀ (A : Type u) [CommRing A] [Algebra k A] (g : upperUnitriangularGroup (Fin n) A),
    g ∈ H.carrier A → ∑ i, Polynomial.aeval (coord A g i) (P i) = χ.toFun A g
  sect_zero : ∀ (A : Type u) [CommRing A] [Algebra k A], sect A 0 = 1
  toFun_sect : ∀ (A : Type u) [CommRing A] [Algebra k A] (y : ι → A),
    χ.toFun A (sect A y) = ∑ i, Polynomial.aeval (y i) (P i)
  coord_sect : ∀ (A : Type u) [CommRing A] [Algebra k A] (y : ι → A), coord A (sect A y) = y

/-- **Splitting of characters** (§4.4(b)). Over an infinite field of characteristic `p`, every
character of every retract subgroup of `U_n` splits through some anisotropic presentation. -/
theorem RetractSubgroup.Character.exists_splitting {p : ℕ} [Fact p.Prime] {k : Type u} [Field k]
    [CharP k p] [Infinite k] {n : ℕ} {H : RetractSubgroup k n} (χ : H.Character) :
    ∃ (m : ℕ) (P : Fin m → k[X]), IsAnisotropicPresentation p P ∧ Nonempty (χ.Splitting P) := by
  sorry

/-! ## Layer 5: Frame actions, wound reduction and unipotent descent -/

/-- A frame action of `U_n` on `ι`-tuples (§5.1): a rank `ρ : ι → ℕ` and actions of `U_n(R)` on
`R^ι` for the commutative rings `R`, natural in `R` and triangular: `(g·x)_i − x_i` depends only
on the coordinates of `x` of rank less than `ρ(i)`. -/
structure FrameAction (n : ℕ) (ι : Type) where
  /-- The rank function `ρ`. -/
  rank : ι → ℕ
  /-- The action of `U_n(R)` on `R^ι`. -/
  act : ∀ (R : Type u) [CommRing R], upperUnitriangularGroup (Fin n) R → (ι → R) → ι → R
  one_act : ∀ (R : Type u) [CommRing R] (x : ι → R), act R 1 x = x
  mul_act : ∀ (R : Type u) [CommRing R] (g h : upperUnitriangularGroup (Fin n) R) (x : ι → R),
    act R (g * h) x = act R g (act R h x)
  natural : ∀ (R S : Type u) [CommRing R] [CommRing S] (f : R →+* S)
    (g : upperUnitriangularGroup (Fin n) R) (x : ι → R),
    f ∘ act R g x = act S (UpperUnitriangularGroup.map f g) (f ∘ x)
  triangular : ∀ (R : Type u) [CommRing R] (g : upperUnitriangularGroup (Fin n) R)
    (x y : ι → R) (i : ι), (∀ j, rank j < rank i → x j = y j) →
    act R g x i - x i = act R g y i - y i

/-- A tuple has wound stabiliser (§5.2): every frame over `R[X]` with value `1` at `0` that fixes
it is `1`. -/
def FrameAction.WoundStabilizer {n : ℕ} {ι : Type} (A : FrameAction.{u} n ι) {R : Type u}
    [CommRing R] (x : ι → R) : Prop :=
  ∀ g : upperUnitriangularGroup (Fin n) R[X],
    UpperUnitriangularGroup.map (Polynomial.evalRingHom 0) g = 1 →
      A.act R[X] g (Polynomial.C ∘ x) = Polynomial.C ∘ x → g = 1

/-- A tuple of an ultrametric normed field has wound reduction (§5.2): it is integral and its
residue has wound stabiliser. -/
def FrameAction.WoundReduction {n : ℕ} {ι : Type} (A : FrameAction.{u} n ι) {K : Type u}
    [NormedField K] [IsUltrametricDist K] (x : ι → K) : Prop :=
  (∀ i, ‖x i‖ ≤ 1) ∧ A.WoundStabilizer (residue ∘ x)

/-- A descent diagram over `k` (§5.3): `c : C → R`, subalgebras `R₀ ⊆ R`, `S₀ ⊆ S`, and maps
`l, r : R → S`, with `c(a) ∈ R₀` only for `a ∈ k`, `l` and `r` agreeing on `c(C)` and carrying
`R₀` into `S₀`, and the additive test. -/
def IsDescentDiagram (p : ℕ) {k : Type u} [Field k] {C R S : Type u} [Field C] [CommRing R]
    [CommRing S] [Algebra k C] [Algebra k R] [Algebra k S] (c : C →ₐ[k] R)
    (R₀ : Subalgebra k R) (S₀ : Subalgebra k S) (l r : R →ₐ[k] S) : Prop :=
  (∀ a : C, c a ∈ R₀ → a ∈ Set.range (algebraMap k C)) ∧ (∀ a : C, l (c a) = r (c a)) ∧
    (∀ x ∈ R₀, l x ∈ S₀) ∧ (∀ x ∈ R₀, r x ∈ S₀) ∧
    ∀ (m : ℕ) (P : Fin m → k[X]), IsAnisotropicPresentation p P →
      ∀ (x : Fin m → R) (a : C), (∑ i, Polynomial.aeval (x i) (P i)) - c a ∈ R₀ →
        (∀ j, l (x j) - r (x j) ∈ S₀) → ∀ j, ∃ y ∈ R₀, ∃ b : C, x j = y + c b

/-- **Unipotent descent** (§5.3(a)). Over an infinite field `k` of characteristic `p`, for a
descent diagram, a point `w ∈ C^ι` with wound stabiliser and a compatible frame `g ∈ U_n(R)`
(`l(g)·r(g)⁻¹` has entries in `S₀`) with `g·c(w) ∈ R₀^ι`, some `a ∈ U_n(C)` makes `g·c(a)⁻¹` a
frame over `R₀`. -/
theorem exists_frameOver_mul_inv_of_woundStabilizer {p : ℕ} [Fact p.Prime] {k : Type u}
    [Field k] [CharP k p] [Infinite k] {C R S : Type u} [Field C] [CommRing R] [CommRing S]
    [Algebra k C] [Algebra k R] [Algebra k S] {c : C →ₐ[k] R} {R₀ : Subalgebra k R}
    {S₀ : Subalgebra k S} {l r : R →ₐ[k] S} (hD : IsDescentDiagram p c R₀ S₀ l r) {n : ℕ}
    {ι : Type} [Finite ι] (A : FrameAction.{u} n ι) {w : ι → C} (hw : A.WoundStabilizer w)
    (g : upperUnitriangularGroup (Fin n) R)
    (hg : ∀ i j, ((UpperUnitriangularGroup.map (l : R →+* S) g *
      (UpperUnitriangularGroup.map (r : R →+* S) g)⁻¹ : upperUnitriangularGroup (Fin n) S) :
        GL (Fin n) S) i j ∈ S₀)
    (hgw : ∀ i, A.act R g (c ∘ w) i ∈ R₀) :
    ∃ a : upperUnitriangularGroup (Fin n) C, ∀ i j,
      ((g * (UpperUnitriangularGroup.map (c : C →+* R) a)⁻¹ : upperUnitriangularGroup (Fin n) R) :
        GL (Fin n) R) i j ∈ R₀ := by
  sorry

/-- **The norm gap** (§5.5(a)). Let `K` be an ultrametric normed field of characteristic `p` with
infinite residue field, `x ∈ K^ι` with wound reduction for a frame action, and `z` integral
elements whose residues form a p-basis of the residue field. Some `Δ > 1` has the property: for
every contractive ring map `f : K → L` into an ultrametric normed field keeping the residues of
the `f(z_i)` p-independent, every frame `g` over `L` with `‖g‖ ≤ Δ` and `g·f(x)` integral is
integral. -/
theorem exists_norm_gap {p : ℕ} [Fact p.Prime] {K : Type u} [NormedField K] [IsUltrametricDist K]
    [CharP K p] [Infinite (IsLocalRing.ResidueField (Subring.unitClosedBall K))] {n : ℕ}
    {ι : Type} [Finite ι] (A : FrameAction.{u} n ι) {x : ι → K} (hx : A.WoundReduction x)
    {m : ℕ} (z : Fin m → K) (hz : ∀ i, ‖z i‖ ≤ 1) (hzb : IsPBasis p (residue ∘ z)) :
    ∃ Δ : ℝ, 1 < Δ ∧ ∀ (L : Type u) [NormedField L] [IsUltrametricDist L] [CharP L p]
      (f : K →+* L), (∀ y, ‖f y‖ ≤ ‖y‖) → IsPIndependent p (residue ∘ f ∘ z) →
        ∀ g : upperUnitriangularGroup (Fin n) L, frameNorm g ≤ Δ →
          (∀ i, ‖A.act L g (f ∘ x) i‖ ≤ 1) → ∀ i j, ‖(g : GL (Fin n) L) i j‖ ≤ 1 := by
  sorry

/-- A subfield `K` of an ultrametric normed field `M` is closed under additive roots modulo the
unit ball (§5.6): if integral coefficients `a_ij` (`j ≤ d_i`) have reduced leading terms
`Σ_i ā_(i,d_i)·y_i^(p^(d_i))` vanishing on the residue field of `K` only at `0`, and
`Σ_i Σ_j a_ij z_i^(p^j)` is within distance `1` of `K`, then so is every `z_i`. -/
def ClosedUnderAdditiveRoots (p : ℕ) {M : Type*} [NormedField M] [IsUltrametricDist M]
    (K : Subfield M) : Prop :=
  ∀ (m : ℕ) (d : Fin m → ℕ) (a : (i : Fin m) → Fin (d i + 1) → K), (∀ i j, ‖a i j‖ ≤ 1) →
    (∀ y : Fin m → IsLocalRing.ResidueField (Subring.unitClosedBall K),
      ∑ i, residue (a i (Fin.last (d i))) * y i ^ (p ^ d i) = 0 → y = 0) →
    ∀ z : Fin m → M, (∃ c : K, ‖∑ i, ∑ j, (a i j : M) * z i ^ (p ^ (j : ℕ)) - c‖ ≤ 1) →
      ∀ i, ∃ c : K, ‖z i - c‖ ≤ 1

/-- **Integral ratios** (§5.6(b)). Let `M` have characteristic `p` and `K ⊆ M` be closed under
additive roots modulo the unit ball, with infinite residue field; let `x ∈ K^ι` and `g ∈ U_n(M)`
with `g·x` of wound reduction. If frames over `K` approximate `g` to every ratio `ε > 1`, some
frame over `K` has ratio of norm at most `1` to `g`. -/
theorem exists_integral_ratio {p : ℕ} [Fact p.Prime] {M : Type u} [NormedField M]
    [IsUltrametricDist M] [CharP M p] (K : Subfield M) (hK : ClosedUnderAdditiveRoots p K)
    [Infinite (IsLocalRing.ResidueField (Subring.unitClosedBall K))] {n : ℕ} {ι : Type}
    [Finite ι] (A : FrameAction.{u} n ι) (x : ι → K) (g : upperUnitriangularGroup (Fin n) M)
    (hg : A.WoundReduction (A.act M g ((↑) ∘ x)))
    (happrox : ∀ ε : ℝ, 1 < ε → ∃ a : upperUnitriangularGroup (Fin n) M,
      (∀ i j, (a : GL (Fin n) M) i j ∈ K) ∧ frameNorm (a * g⁻¹) ≤ ε) :
    ∃ a : upperUnitriangularGroup (Fin n) M,
      (∀ i j, (a : GL (Fin n) M) i j ∈ K) ∧ frameNorm (a * g⁻¹) ≤ 1 := by
  sorry

/-! ## Layer 6: Potent arcs, metric ultrapowers and diagonal data -/

/-- A potent arc of radius `r` (§6.1): a ring map `a : E → Ω⟦T⟧` with constant term the algebra
map, weighted coefficient norms `‖a_m(f)‖·r^m` at most `‖f‖` and tending to `0`, and
displacement as large as these bounds allow. -/
def IsPotentArc {E Ω : Type*} [NormedField E] [NormedField Ω] [Algebra E Ω] (r : ℝ)
    (a : E →+* Ω⟦X⟧) : Prop :=
  0 < r ∧ (∀ f, PowerSeries.constantCoeff (a f) = algebraMap E Ω f) ∧
    (∀ f m, ‖PowerSeries.coeff m (a f)‖ * r ^ m ≤ ‖f‖) ∧
    (∀ f, Tendsto (fun m ↦ ‖PowerSeries.coeff m (a f)‖ * r ^ m) atTop (𝓝 0)) ∧
    ∀ c : ℝ, c < 1 → ∃ f m, m ≠ 0 ∧ c * ‖f‖ < ‖PowerSeries.coeff m (a f)‖ * r ^ m

/-- A metric ultrapower (§6.2), read through MetricUltraproductsOfNormedRings §§3.1 and 3.6: a
ring map `j : E → Ω` is one when some surjective ring map `g` from the bounded sequences of `E`
onto `Ω` has `‖g(a)‖ = lim_U ‖a_m‖` and sends the constant sequences to `j`. -/
def IsMetricUltrapower {E Ω : Type*} [NormedField E] [NormedField Ω] (j : E →+* Ω) : Prop :=
  ∃ g : lpInftySubring (fun _ : ℕ ↦ E) →+* Ω, Function.Surjective g ∧
    (∀ a : lpInftySubring (fun _ : ℕ ↦ E),
      Tendsto (fun m ↦ ‖(a : PreLp (fun _ : ℕ ↦ E)) m‖) (hyperfilter ℕ) (𝓝 ‖g a‖)) ∧
    ∀ (x : E) (a : lpInftySubring (fun _ : ℕ ↦ E)),
      (∀ m, (a : PreLp (fun _ : ℕ ↦ E)) m = x) → g a = j x

/-- A diagonal datum on a normed field `Z` (§6.3). -/
structure DiagonalDatum (Z : Type*) [NormedField Z] where
  /-- The filter `Φ` on the functions `ℕ → ℕ`. -/
  filter : Filter (ℕ → ℕ)
  neBot : filter.NeBot
  countableInter : CountableInterFilter filter
  /-- The relation "`y` is a diagonal of `x`". -/
  IsDiagonal : (ℕ → Z) → ((ℕ → ℕ) → Z) → Prop
  exists_isDiagonal : ∀ x : ℕ → Z, (∃ C : ℝ, ∀ᶠ m in hyperfilter ℕ, ‖x m‖ ≤ C) →
    ∃ y, IsDiagonal x y
  isDiagonal_const : ∀ z : Z, IsDiagonal (fun _ ↦ z) (fun _ ↦ z)
  isDiagonal_sub : ∀ x x' y y', IsDiagonal x y → IsDiagonal x' y' → IsDiagonal (x - x') (y - y')
  isDiagonal_mul : ∀ x x' y y', IsDiagonal x y → IsDiagonal x' y' → IsDiagonal (x * x') (y * y')
  tendsto_norm : ∀ x y, IsDiagonal x y →
    ∀ᶠ i in filter, Tendsto (fun m ↦ ‖x m‖) (hyperfilter ℕ) (𝓝 ‖y i‖)

/-- A subfield is diagonal-stable (§6.3) if diagonals of sequences lying `U`-mostly in it lie
`Φ`-mostly in it. -/
def DiagonalDatum.DiagonalStable {Z : Type*} [NormedField Z] (Φ : DiagonalDatum Z)
    (D : Subfield Z) : Prop :=
  ∀ x y, Φ.IsDiagonal x y → (∀ᶠ m in hyperfilter ℕ, x m ∈ D) → ∀ᶠ i in Φ.filter, y i ∈ D

/-- **An algebraically closed ambient field with a diagonal datum** (§6.4). For a complete,
nontrivially normed, ultrametric field `F` there are, in the universe of `F`, a complete,
algebraically closed, ultrametric normed field `Z`, subfields `E ⊆ Ω` of `Z`, a diagonal datum on
`Z` and an isometric ring isomorphism `F ≅ E` such that `E ⊆ Ω` is a metric ultrapower and `Ω` is
diagonal-stable. These are the ambient data of a defect field (§7.1), so the statement also shows
that the definitions behind them can be met together. -/
theorem exists_isMetricUltrapower_diagonalStable {F : Type u} [NontriviallyNormedField F]
    [IsUltrametricDist F] [CompleteSpace F] :
    ∃ (Z : Type u) (_ : NormedField Z) (_ : IsUltrametricDist Z) (_ : IsAlgClosed Z)
      (_ : CompleteSpace Z) (E Ω : Subfield Z) (hEΩ : E ≤ Ω) (Φ : DiagonalDatum Z)
      (φ : F ≃+* E), Isometry φ ∧ IsMetricUltrapower (Subfield.inclusion hEΩ) ∧
        Φ.DiagonalStable Ω := by
  sorry

/-! ## Layer 7: Defect fields -/

/-- A defect field of p-degree `n` in `Z` (§7.1). -/
structure DefectField (p : ℕ) [Fact p.Prime] (n : ℕ) (Z : Type u) [NormedField Z]
    [IsUltrametricDist Z] [CharP Z p] where
  /-- The ground `k`. -/
  ground : Subfield Z
  /-- The rational field `F`. -/
  rational : Subfield Z
  /-- The ultrapower `Ω`. -/
  ultrapower : Subfield Z
  ground_le : ground ≤ rational
  rational_le : rational ≤ ultrapower
  /-- The coordinates `t_1, …, t_n`. -/
  coord : Fin n → rational
  /-- The diagonal datum. -/
  datum : DiagonalDatum Z
  /-- The number `ρ` of markers. -/
  numMarkers : ℕ
  /-- The markers `μ_1, …, μ_ρ`. -/
  marker : Fin numMarkers → rational
  perfectRing : PerfectRing ground p
  allRadii : ∀ r : ℝ, 0 < r → ∃ z ∈ ground, ‖z‖ = r
  rational_eq : rational =
    (Subfield.closure ((ground : Set Z) ∪ Set.range fun i ↦ (coord i : Z))).topologicalClosure
  isPBasis : IsPBasis p coord
  defect : ∀ y : Fin n → IsLocalRing.ResidueField (Subring.unitClosedBall rational),
    ¬ IsPIndependent p y
  noPotentArc : ∀ a : rational →+* rational⟦X⟧, ¬ IsPotentArc 1 a
  isMetricUltrapower : IsMetricUltrapower (Subfield.inclusion rational_le)
  diagonalStable : datum.DiagonalStable ultrapower
  marker_mem : ∀ j, (marker j : Z) ∈
    Subring.closure ((ground : Set Z) ∪ Set.range fun i ↦ (coord i : Z))
  norm_marker_le : ∀ j, ‖marker j‖ ≤ 1
  isPBasis_residue_marker : IsPBasis p (residue ∘ marker)

/-- **The strict bound from the absence of potent arcs** (§7.3). Let `Z` be complete,
algebraically closed, ultrametric of characteristic `p`, with a defect field of p-degree `n`,
`L` a complete subfield between the rational field and the ultrapower with an orthonormal p-basis
`b` of length `n`, and `σ : L → B(L)` a ring map (written as a ring map into `L⟦T⟧` with every
coefficient of `σ(x)` of norm at most `‖x‖^(p^e)`) with constant term `x^(p^e)`, Tate on the
coordinates, constant in reduction on the markers and twisted in reduction at the `b_i`. Then
`σ` is Tate everywhere and within some `c < 1` of `x ↦ x^(p^e)`. Once the named statement
`EmptinessOfDefectFields` (§9.1) holds, no such `D` exists and this statement is vacuous; it is a
step of the route of §9.1 and is proved without it. -/
theorem DefectField.exists_strict_bound_of_frobenius_twist {p : ℕ} [Fact p.Prime] {n : ℕ}
    {Z : Type u} [NormedField Z] [IsUltrametricDist Z] [CharP Z p] [CompleteSpace Z]
    [IsAlgClosed Z] (D : DefectField p n Z) (L : Subfield Z) [CompleteSpace L]
    (hFL : D.rational ≤ L) (hLΩ : L ≤ D.ultrapower) (b : Fin n → L) (hb : IsPBasis p b)
    (hb1 : ∀ i, ‖b i‖ = 1) (hbd : HasDistortionLE p b 1) (e : ℕ) (σ : L →+* L⟦X⟧)
    (hσ : ∀ x m, ‖PowerSeries.coeff m (σ x)‖ ≤ ‖x‖ ^ p ^ e)
    (hσ0 : ∀ x, PowerSeries.constantCoeff (σ x) = x ^ p ^ e)
    (hcoord : ∀ i, PowerSeries.IsRestricted 1 (σ (Subfield.inclusion hFL (D.coord i))))
    (hmarker : ∀ j m, m ≠ 0 →
      ‖PowerSeries.coeff m (σ (Subfield.inclusion hFL (D.marker j)))‖ < 1)
    (htwist : ∀ i, ∃ s : ℕ → IsLocalRing.ResidueField (Subring.unitClosedBall L),
      ∀ m, residue (PowerSeries.coeff m (σ (b i))) = s m ^ p ^ e) :
    (∀ x, PowerSeries.IsRestricted 1 (σ x)) ∧ ∃ c : ℝ, 0 < c ∧ c < 1 ∧
      ∀ x m, m ≠ 0 → ‖PowerSeries.coeff m (σ x)‖ ≤ c * ‖x‖ ^ p ^ e := by
  sorry

/-! ## Layer 9: The emptiness of defect fields and the potent-arc theorem -/

/-- The named statement DE_p (§9.1): no complete, algebraically closed, ultrametric normed field
of characteristic `p` contains a defect field of any p-degree. -/
def EmptinessOfDefectFields (p : ℕ) [Fact p.Prime] : Prop :=
  ∀ (n : ℕ) (Z : Type u) [NormedField Z] [IsUltrametricDist Z] [CharP Z p] [CompleteSpace Z]
    [IsAlgClosed Z], IsEmpty (DefectField p n Z)

/-- The named statement PA_p (§9.2): a complete ultrametric normed field of characteristic `p`
with a perfect subfield `k` having all radii and a p-basis `x` of length `n` with `k(x)` dense,
whose residue field has no `n` p-independent elements, carries a potent arc of radius `1`. -/
def PotentArcTheorem (p : ℕ) [Fact p.Prime] : Prop :=
  ∀ (F : Type u) [NormedField F] [IsUltrametricDist F] [CharP F p] [CompleteSpace F]
    (k : Subfield F), PerfectRing k p → (∀ r : ℝ, 0 < r → ∃ z ∈ k, ‖z‖ = r) →
    ∀ (n : ℕ) (x : Fin n → F), IsPBasis p x →
      Dense (Subfield.closure ((k : Set F) ∪ Set.range x) : Set F) →
      (∀ y : Fin n → IsLocalRing.ResidueField (Subring.unitClosedBall F), ¬ IsPIndependent p y) →
      ∃ a : F →+* F⟦X⟧, IsPotentArc 1 a

end

end TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIV

end
