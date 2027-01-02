module

public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import TauCeti.Analysis.Normed.Lp.VanishingAtInfinity
public import TauCeti.Analysis.Normed.Ring.TwoSidedIdeal
public import TauCeti.FieldTheory.Frobenius.PBasis
public import TauCeti.FieldTheory.Frobenius.PIndependent
public import TauCeti.RingTheory.TwoSidedIdeal.Quotient
public import TauCeti.Topology.MetricSpace.SphericallyComplete

/-!
# Metric ultraproducts of normed rings: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the simple
definitions they need: the subgroup `nullAddSubgroup E F` of the families in Mathlib's bounded
product `lp E ∞` whose norms tend to `0` along a filter `F`; the same families as the closed
two-sided ideal `nullIdeal B F` when the factors are normed rings; the ring structure
`inftyRingOfMemℓp B h1` of `lp B ∞`, with the family of identities as its identity, when the
identities of the factors have bounded norm; and the words `Word k S J` of README §4.1 with their
values `Word.eval φ a`, defined by recursion. The reduced product of the README is the quotient
`lp E ∞ ⧸ nullAddSubgroup E F` with Mathlib's quotient norm, and for rings the quotient
`lp B ∞ ⧸ nullIdeal B F` with Tau Ceti's quotient ring structure.

The factors here are normed at every index, as Mathlib's `lp` requires. Unital factors have
identities of bounded norm, the README's standing hypothesis: Mathlib's ring structure
`lp.inftyRing` asks `‖1‖ = 1` at every index, which normed division rings have, while
`inftyRingOfMemℓp` asks only the bound, so that the units theorem admits zero rings and factors
with `‖1‖ > 1` among its factors. The README states the theorems for seminormed factors and for
hypotheses on the factors at most indices; it reduces them to normed factors through separation
quotients (README §1.6), and the hypotheses of the theorems on division rings and fields at most
indices to hypotheses at every index through restriction to a member of the filter (README §1.3).

Stated here: the norm formula (README §1.2), completeness for complete factors (§1.4), the units
of a reduced product of complete normed rings (§2.6), ultraproducts of normed division rings
(§3.4), the compactness of the set of norm profiles of all structures (§§4.3–4.4), countable
saturation for norm conditions (§5.3), centre-nested and spherical completeness along countably
incomplete filters (§5.5), algebraic closedness (§6.1), and spherically complete algebraically
closed valued fields with value group `ℝ_{>0}` (§6.3), and the transfer of finite p-bases of
bounded distortion to ultraproducts (§6.5(c)). Not stated: the compactness theorem of README §4.3
for an arbitrary class of structures closed under ultraproducts up to profile. Its hypothesis
quantifies over the ultraproducts of members of the class, and the pins lack that carrier: the
reduced product of a family of seminormed algebras over a seminormed ring of scalars (Mathlib's
`lp` asks normed factors), with the operators it induces. Its case of all structures mentions no
reduced product and is stated. The pinned libraries put no `Field` instance on the quotient ring,
whose being a field is a theorem (§3.4); where Tau Ceti's p-basis predicate `TauCeti.IsPBasis`
needs one, the statement asserts `IsField` and uses Mathlib's `IsField.toField`, which keeps the
ring structure. The other targets of the README, with their API and Checks, are specified there
only.
-/

@[expose] public section

open Filter Topology
open scoped ENNReal

namespace TauCetiRoadmap.MetricUltraproductsOfNormedRings

universe u

variable {ι : Type*}

/-! ## Layer 1: The reduced product of seminormed groups -/

/-- The null families along a filter `F` (README §1.1): the bounded families whose norms tend to
`0` along `F`, as an additive subgroup of the bounded product `lp E ∞`. The reduced product of
README §1.2 is the quotient `lp E ∞ ⧸ nullAddSubgroup E F`. Mathlib's root namespace has a
declaration of the same name for another object, the elements of norm `0` of one seminormed
group. -/
def nullAddSubgroup (E : ι → Type*) [∀ i, NormedAddCommGroup (E i)] (F : Filter ι) :
    AddSubgroup (lp E ∞) where
  carrier := {x | Tendsto (fun i ↦ ‖x i‖) F (𝓝 0)}
  zero_mem' := by simpa using tendsto_const_nhds
  add_mem' {x y} hx hy := squeeze_zero (g := fun i ↦ ‖x i‖ + ‖y i‖) (fun _ ↦ norm_nonneg _)
    (fun i ↦ by simpa using norm_add_le (x i) (y i)) (by simpa using hx.add hy)
  neg_mem' {x} hx := by simpa using hx

/-- The null families form a closed subgroup of `lp E ∞` (README §1.1), so that the reduced
product is a normed group. -/
instance isClosed_nullAddSubgroup (E : ι → Type*) [∀ i, NormedAddCommGroup (E i)] (F : Filter ι) :
    IsClosed (nullAddSubgroup E F : Set (lp E ∞)) := by
  change IsClosed {x : lp E ∞ | Tendsto (fun i ↦ ‖x i‖) F (𝓝 0)}
  exact lp.isClosed_setOf_tendsto_norm F

/-- **The norm formula** (README §1.2; Heinrich 1980, p. 75, along ultrafilters). The quotient
norm of the class of a bounded family `x` is `limsup_F ‖x i‖`. Along the improper filter both
sides are `0`. -/
theorem norm_mk_nullAddSubgroup {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] (F : Filter ι)
    (x : lp E ∞) :
    ‖(x : lp E ∞ ⧸ nullAddSubgroup E F)‖ = limsup (fun i ↦ ‖x i‖) F := by
  sorry

/-- **Completeness** (README §1.4; Heinrich 1980, Definition 2.1, along ultrafilters). If `E i`
is complete for `F`-most `i`, the reduced product along `F` is complete. -/
theorem completeSpace_of_eventually_completeSpace {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] {F : Filter ι} (hE : ∀ᶠ i in F, CompleteSpace (E i)) :
    CompleteSpace (lp E ∞ ⧸ nullAddSubgroup E F) := by
  sorry

/-! ## Layer 2: Rings, modules, algebras and bounded maps -/

/-- The null families along `F` as a two-sided ideal of the bounded product `lp B ∞` of normed
rings (README §2.1). The reduced product of the rings `B i` is the quotient ring
`lp B ∞ ⧸ nullIdeal B F`. -/
noncomputable def nullIdeal (B : ι → Type*) [∀ i, NonUnitalNormedRing (B i)] (F : Filter ι) :
    TwoSidedIdeal (lp B ∞) :=
  .mk' {a | Tendsto (fun i ↦ ‖a i‖) F (𝓝 0)}
    (by simpa using tendsto_const_nhds)
    (fun {a b} ha hb ↦ squeeze_zero (g := fun i ↦ ‖a i‖ + ‖b i‖) (fun _ ↦ norm_nonneg _)
      (fun i ↦ by simpa using norm_add_le (a i) (b i)) (by simpa using ha.add hb))
    (fun {a} ha ↦ by simpa using ha)
    (fun {a b} hb ↦ squeeze_zero (fun _ ↦ norm_nonneg _)
      (fun i ↦ (show ‖(a * b) i‖ ≤ ‖a i‖ * ‖b i‖ by
        simpa [FunLike.coe_mul] using norm_mul_le (a i) (b i)).trans
        (mul_le_mul_of_nonneg_right (lp.norm_apply_le_norm ENNReal.top_ne_zero a i)
          (norm_nonneg _)))
      (by simpa using hb.const_mul ‖a‖))
    (fun {a b} ha ↦ squeeze_zero (fun _ ↦ norm_nonneg _)
      (fun i ↦ (show ‖(a * b) i‖ ≤ ‖a i‖ * ‖b i‖ by
        simpa [FunLike.coe_mul] using norm_mul_le (a i) (b i)).trans
        (mul_le_mul_of_nonneg_left (lp.norm_apply_le_norm ENNReal.top_ne_zero b i)
          (norm_nonneg _)))
      (by simpa using ha.mul_const ‖b‖))

/-- The null ideal is closed (README §2.1), so that the reduced product of normed rings is a
normed ring. -/
instance isClosed_nullIdeal (B : ι → Type*) [∀ i, NonUnitalNormedRing (B i)] (F : Filter ι) :
    IsClosed (nullIdeal B F : Set (lp B ∞)) := by
  have h : (nullIdeal B F : Set (lp B ∞)) = {a | Tendsto (fun i ↦ ‖a i‖) F (𝓝 0)} := by
    ext a
    rw [SetLike.mem_coe]
    exact TwoSidedIdeal.mem_mk' _ _ _ _ _ _ a
  rw [h]
  exact lp.isClosed_setOf_tendsto_norm F

/-- The ring `ℓ∞(B)` of README §2.1 when the identities of the normed rings `B i` have bounded
norm (`h1`): `lp B ∞` with its coordinatewise operations and with the family of identities as its
identity. Mathlib's ring structure `lp.inftyRing` is the case `‖1‖ = 1` at every index; here zero
rings and factors with `‖1‖ > 1` are allowed. With it the reduced product
`lp B ∞ ⧸ nullIdeal B F` is a ring whose identity is the class of the family of identities (Tau
Ceti's `TwoSidedIdeal.Quotient.ring`). -/
noncomputable abbrev inftyRingOfMemℓp (B : ι → Type*) [∀ i, NormedRing (B i)]
    (h1 : Memℓp (1 : ∀ i, B i) ∞) : Ring (lp B ∞) :=
  letI : One (lp B ∞) := ⟨⟨1, h1⟩⟩
  letI : Pow (lp B ∞) ℕ := ⟨fun f n ↦ ⟨⇑f ^ n, by
    induction n with
    | zero => simpa using h1
    | succ n ih => simpa [pow_succ] using ih.infty_mul f.memℓp⟩⟩
  letI : NatCast (lp B ∞) := ⟨fun n ↦ ⟨n, by simpa using h1.nsmul n⟩⟩
  letI : IntCast (lp B ∞) := ⟨fun z ↦ ⟨z, by simpa using h1.zsmul z⟩⟩
  DFunLike.coe_injective.ring (fun (f : lp B ∞) ↦ (f : ∀ i, B i)) rfl rfl (fun _ _ ↦ rfl)
    (fun _ _ ↦ rfl) (fun _ ↦ rfl) (fun _ _ ↦ rfl) (fun _ _ ↦ rfl) (fun _ _ ↦ rfl)
    (fun _ _ ↦ rfl) (fun _ ↦ rfl) (fun _ ↦ rfl)

/-- When `‖1‖ = 1` at every index, `inftyRingOfMemℓp` is Mathlib's ring structure on `lp B ∞`. -/
example {B : ι → Type*} [∀ i, NormedRing (B i)] [∀ i, NormOneClass (B i)] :
    inftyRingOfMemℓp B one_memℓp_infty = lp.inftyRing :=
  rfl

/-- **Units of a reduced product** (README §2.6). Let `B i` be normed rings whose identities have
bounded norm, and suppose that for `F`-most `i`, `B i` is complete with `‖1‖ ≤ 1`; zero rings are
allowed among the factors. In the ring `lp B ∞ ⧸ nullIdeal B F`, whose identity is the class of
the family of identities, the class of a bounded family `x` is a unit exactly when, for `F`-most
`i`, `x i` is a unit whose inverse has norm at most one constant `C`. The bound `‖1‖ ≤ 1` in `hB`
is the hypothesis of README §2.6(b), where it gives the constant `2`; the equivalence holds without
it, since `h1` bounds the norms of the identities. -/
theorem isUnit_mk_nullIdeal_iff {B : ι → Type*} [∀ i, NormedRing (B i)]
    (h1 : Memℓp (1 : ∀ i, B i) ∞) {F : Filter ι}
    (hB : ∀ᶠ i in F, CompleteSpace (B i) ∧ ‖(1 : B i)‖ ≤ 1) (x : lp B ∞) :
    @IsUnit (lp B ∞ ⧸ nullIdeal B F)
        (@TwoSidedIdeal.Quotient.ring _ (inftyRingOfMemℓp B h1) (nullIdeal B F)).toMonoid
        (TwoSidedIdeal.Quotient.mk (nullIdeal B F) x) ↔
      ∃ C : ℝ, ∀ᶠ i in F, ∃ u : (B i)ˣ, (u : B i) = x i ∧ ‖((u⁻¹ : (B i)ˣ) : B i)‖ ≤ C := by
  sorry

/-! ## Layer 3: Ultraproducts -/

/-- **Ultraproducts of normed division rings** (README §3.4; Hils–Ludwig, Theorem 3.6, for
valued fields). Along an ultrafilter `U`, the ultraproduct of normed division rings is nonzero,
its norm is multiplicative, and every nonzero element is a unit: it is a normed division ring,
and a normed field when the factors are fields. -/
theorem nontrivial_normMulClass_isUnit_ultraproduct {K : ι → Type*}
    [∀ i, NormedDivisionRing (K i)] (U : Ultrafilter ι) :
    Nontrivial (lp K ∞ ⧸ nullIdeal K (U : Filter ι)) ∧
      NormMulClass (lp K ∞ ⧸ nullIdeal K (U : Filter ι)) ∧
      ∀ x : lp K ∞ ⧸ nullIdeal K (U : Filter ι), x ≠ 0 → IsUnit x := by
  sorry

/-! ## Layer 4: Compactness of norm profiles -/

/-- The words of README §4.1 over the ring of scalars `k`, with operator symbols indexed by `S` and
letters indexed by `J`: the terms built from the letters, the constants `0` and `1`, sums,
products, multiplication by a scalar and the operators. -/
inductive Word (k S J : Type u) : Type u
  | letter (j : J)
  | zero
  | one
  | add (v w : Word k S J)
  | mul (v w : Word k S J)
  | smul (c : k) (w : Word k S J)
  | op (s : S) (w : Word k S J)

/-- The value `w(a)` of a word `w` in a `k`-algebra `A` with `k`-linear operators `φ s` and
elements `a j` (README §4.1), by recursion on the word. -/
def Word.eval {k S J : Type u} {A : Type*} [CommSemiring k] [Semiring A] [Algebra k A]
    (φ : S → A →ₗ[k] A) (a : J → A) : Word k S J → A
  | .letter j => a j
  | .zero => 0
  | .one => 1
  | .add v w => v.eval φ a + w.eval φ a
  | .mul v w => v.eval φ a * w.eval φ a
  | .smul c w => c • w.eval φ a
  | .op s w => φ s (w.eval φ a)

/-- **Compactness of norm profiles** (README §§4.3–4.4, for the class of all structures). Let `k`
be a seminormed commutative ring with `‖1‖ ≤ 1`. A structure is a seminormed `k`-algebra `A` with
`‖1‖ ≤ 1`, in the universe of `k`, `S` and `J`, with `k`-linear operators `φ s` satisfying
`‖φ s x‖ ≤ ‖x‖` and elements `a j` of norm at most `1`. The profiles `w ↦ ‖w(a)‖` of all
structures form a compact set of real functions on the words, in the product topology. The
hypothesis `hk` is the README's convention on the ring of scalars; the set is compact without it. -/
theorem isCompact_setOf_profile (k S J : Type u) [SeminormedCommRing k] (hk : ‖(1 : k)‖ ≤ 1) :
    IsCompact {p : Word k S J → ℝ | ∃ (A : Type u) (_ : SeminormedRing A) (_ : Algebra k A)
      (_ : IsBoundedSMul k A) (φ : S → A →ₗ[k] A) (a : J → A), ‖(1 : A)‖ ≤ 1 ∧
      (∀ s x, ‖φ s x‖ ≤ ‖x‖) ∧ (∀ j, ‖a j‖ ≤ 1) ∧ ∀ w, p w = ‖w.eval φ a‖} := by
  sorry

/-! ## Layer 5: Countably incomplete filters -/

/-- **Countable saturation for norm conditions** (README §5.3; Farah–Hart–Sherman,
Proposition 4.11, for ultrafilters on `ℕ` that are not principal). Let `F` be countably
incomplete and let `Φ m i` be real functions on `(E i)^d`, bounded and equicontinuous on bounded
sets uniformly in `i`. If for every `k` and `ε > 0` some `d`-tuple of classes of norm at most
`C + ε` satisfies the first `k + 1` conditions `limsup_F Φ m i ≤ ε`, then some `d`-tuple of norm at
most `C` satisfies `limsup_F Φ m i ≤ 0` for every `m`. -/
theorem exists_forall_limsup_le_zero {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
    {F : Filter ι} (hF : ∃ n : ι → ℕ, Tendsto n F atTop) {d : ℕ}
    (Φ : ℕ → (i : ι) → (Fin d → E i) → ℝ)
    (hbdd : ∀ (m : ℕ) (R : ℝ), ∃ M : ℝ, ∀ i (y : Fin d → E i), ‖y‖ ≤ R → |Φ m i y| ≤ M)
    (hequi : ∀ (m : ℕ) (R ε : ℝ), 0 < ε → ∃ δ > 0, ∀ i (y y' : Fin d → E i),
      ‖y‖ ≤ R → ‖y'‖ ≤ R → ‖y - y'‖ < δ → |Φ m i y - Φ m i y'| < ε)
    (C : ℝ)
    (hfin : ∀ (k : ℕ) (ε : ℝ), 0 < ε → ∃ x : Fin d → lp E ∞,
      (∀ j, ‖(x j : lp E ∞ ⧸ nullAddSubgroup E F)‖ ≤ C + ε) ∧
        ∀ m ≤ k, limsup (fun i ↦ Φ m i fun j ↦ x j i) F ≤ ε) :
    ∃ x : Fin d → lp E ∞, (∀ j, ‖(x j : lp E ∞ ⧸ nullAddSubgroup E F)‖ ≤ C) ∧
      ∀ m, limsup (fun i ↦ Φ m i fun j ↦ x j i) F ≤ 0 := by
  sorry

/-- **Centre-nested completeness** (README §5.5(a)). If `F` is countably incomplete, every
sequence of closed balls of the reduced product each of which contains the centres of the later
ones, `dist (c n) (c m) ≤ r n` for `n ≤ m`, has a common point, whatever the factors are. -/
theorem exists_forall_dist_le_of_dist_le {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)]
    {F : Filter ι} (hF : ∃ n : ι → ℕ, Tendsto n F atTop)
    (c : ℕ → lp E ∞ ⧸ nullAddSubgroup E F) (r : ℕ → ℝ)
    (hc : ∀ n m, n ≤ m → dist (c n) (c m) ≤ r n) :
    ∃ y, ∀ n, dist y (c n) ≤ r n := by
  sorry

/-- **Spherical completeness** (README §5.5(a); García-Lirola–Grelier, Fact 2.1(b), for
completeness along countably incomplete ultrafilters). If `F` is countably incomplete, the
reduced product along `F` is spherically complete, whatever the factors are. -/
theorem sphericallyCompleteSpace_of_countablyIncomplete {E : ι → Type*}
    [∀ i, NormedAddCommGroup (E i)] {F : Filter ι} (hF : ∃ n : ι → ℕ, Tendsto n F atTop) :
    TauCeti.SphericallyCompleteSpace (lp E ∞ ⧸ nullAddSubgroup E F) := by
  sorry

/-! ## Layer 6: Ultraproducts of normed fields -/

/-- **Algebraic closedness** (README §6.1). If the normed fields `K i` are algebraically closed
for `U`-most `i`, every polynomial of nonzero degree over their ultraproduct has a root; with
`nontrivial_normMulClass_isUnit_ultraproduct`, the ultraproduct is an algebraically closed field.
Archimedean factors are allowed. -/
theorem exists_isRoot_ultraproduct {K : ι → Type*} [∀ i, NormedField (K i)] (U : Ultrafilter ι)
    (hK : ∀ᶠ i in (U : Filter ι), IsAlgClosed (K i))
    (p : Polynomial (lp K ∞ ⧸ nullIdeal K (U : Filter ι))) (hp : p.degree ≠ 0) :
    ∃ z, p.IsRoot z := by
  sorry

/-- **Spherically complete algebraically closed ultraproducts** (README §6.3(a); Hils–Ludwig,
Lemma 3.7(2), for the value group). If `U` is countably incomplete and the `K i` are nontrivially
valued algebraically closed fields with ultrametric norm for `U`-most `i`, their ultraproduct is
a field with multiplicative ultrametric norm, algebraically closed, spherically complete, and
every positive real number is the norm of one of its elements. -/
theorem ultraproduct_isField_sphericallyComplete {K : ι → Type*} [∀ i, NormedField (K i)]
    (U : Ultrafilter ι) (hU : ∃ n : ι → ℕ, Tendsto n (U : Filter ι) atTop)
    (hK : ∀ᶠ i in (U : Filter ι),
      IsAlgClosed (K i) ∧ IsUltrametricDist (K i) ∧ ∃ x : K i, x ≠ 0 ∧ ‖x‖ ≠ 1) :
    IsField (lp K ∞ ⧸ nullIdeal K (U : Filter ι)) ∧
      NormMulClass (lp K ∞ ⧸ nullIdeal K (U : Filter ι)) ∧
      (∀ p : Polynomial (lp K ∞ ⧸ nullIdeal K (U : Filter ι)), p.degree ≠ 0 → ∃ z, p.IsRoot z) ∧
      IsUltrametricDist (lp K ∞ ⧸ nullIdeal K (U : Filter ι)) ∧
      TauCeti.SphericallyCompleteSpace (lp K ∞ ⧸ nullIdeal K (U : Filter ι)) ∧
      ∀ r : ℝ, 0 < r → ∃ x : lp K ∞ ⧸ nullIdeal K (U : Filter ι), ‖x‖ = r := by
  sorry

/-- **Spherically complete algebraically closed extensions** (README §6.3(b)). Every valued field
`L`, the trivially valued ones included, has an isometric field embedding into an algebraically
closed valued field that is spherically complete and in which every positive real number is a
norm. -/
theorem exists_isometry_sphericallyComplete_isAlgClosed (L : Type u) [NormedField L]
    [IsUltrametricDist L] :
    ∃ (M : Type u) (_ : NormedField M), IsAlgClosed M ∧ IsUltrametricDist M ∧
      TauCeti.SphericallyCompleteSpace M ∧ (∀ r : ℝ, 0 < r → ∃ x : M, ‖x‖ = r) ∧
      ∃ f : L →+* M, ∀ x, ‖f x‖ = ‖x‖ := by
  sorry

/-- **Transfer of finite p-bases** (README §6.5(c)). Let `K i` be normed fields of characteristic
`p` with p-bases `(x j i)_j` of one length `r`, of distortion at most `a` (every coordinate term
`λ_e(y) x^e` has norm at most `a ‖y‖`) and with norms bounded below by one `c > 0`. Then the
ultraproduct along `U` is a field of characteristic `p` in which the classes of the families
`x j` form a p-basis of distortion at most `a`. -/
theorem exists_isPBasis_ultraproduct {K : ι → Type*} [∀ i, NormedField (K i)] (p : ℕ)
    [Fact p.Prime] [∀ i, ExpChar (K i) p] (U : Ultrafilter ι) {r : ℕ} (x : Fin r → lp K ∞)
    (hx : ∀ i, TauCeti.IsPBasis p fun j ↦ x j i) (a : ℝ)
    (ha : ∀ i (y : K i) (e : Fin r →₀ Fin p),
      ‖((hx i).basis.repr y e : K i) * TauCeti.pMonomial p (fun j ↦ x j i) e‖ ≤ a * ‖y‖)
    (hlow : ∃ c > 0, ∀ i j, c ≤ ‖x j i‖) :
    ∃ (hQ : IsField (lp K ∞ ⧸ nullIdeal K (U : Filter ι)))
      (_ : ExpChar (lp K ∞ ⧸ nullIdeal K (U : Filter ι)) p)
      (hb : @TauCeti.IsPBasis p _ _ hQ.toField _ (Fin r)
        fun j ↦ TwoSidedIdeal.Quotient.mk (nullIdeal K (U : Filter ι)) (x j)),
      ∀ (y : lp K ∞ ⧸ nullIdeal K (U : Filter ι)) (e : Fin r →₀ Fin p),
        ‖((@TauCeti.IsPBasis.basis p _ _ hQ.toField _ _ _ hb).repr y e :
            lp K ∞ ⧸ nullIdeal K (U : Filter ι)) *
          TauCeti.pMonomial p
            (fun j ↦ TwoSidedIdeal.Quotient.mk (nullIdeal K (U : Filter ι)) (x j)) e‖ ≤
          a * ‖y‖ := by
  sorry

end TauCetiRoadmap.MetricUltraproductsOfNormedRings
