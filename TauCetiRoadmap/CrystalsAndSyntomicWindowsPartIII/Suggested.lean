module

public import Mathlib.Algebra.DualNumber
public import Mathlib.AlgebraicGeometry.Pullbacks
public import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp

/-!
# Crystals and syntomic windows, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions their statements need, all with real bodies on native carriers.

A commutative group over `Spec K` is a commutative group object of Mathlib's `Over (Spec K)`
(`GrpObj` with `IsCommMonObj`), whose cartesian monoidal structure is the fibre product over
`Spec K`; its points over a `K`-algebra `R` are the morphisms over `Spec K` from `Spec R`, a group
under the group law of `G`, written multiplicatively here and additively in the README. A ring map
`s : K → R` of the README is the structure map of `R` as a `K`-algebra, and a ring map under `K`
is a `K`-algebra map. Rings lie in the universe of `K`. The statements below use neither
separatedness nor finite type of `G` (README, Conventions).

Headline theorems stated here (README section, Lean name):

* 2.2 (c), the points near zero: for `a` with `a² = 0`, the points that die modulo `a` are exactly
  the tiny points (`TangentBasis.isTrivialMod_iff_exists_tiny`), and two tiny points
  `tiny_a(v)`, `tiny_a(w)` agree exactly when `a·v = a·w` (`TangentBasis.tiny_eq_tiny_iff`).
* 4.4 (f), the weak logarithm: existence for a prime `p`, an arc-liftable group and a test ring
  (`TangentBasis.exists_isWeakLog`), uniqueness over a test ring
  (`TangentBasis.IsWeakLog.unique`), additivity (`TangentBasis.IsWeakLog.mul`) and naturality
  in ring maps (`TangentBasis.IsWeakLog.map`), for every natural number `p` in the last three.

Not statable at the pins, with the carrier each lacks:

* 1.1 and 1.5, weak universality of a universal vector extension on test rings: the pins have
  abelian schemes as group objects of `Over S` whose structure morphism is proper and smooth with
  geometrically connected fibres (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`), but universal
  vector extensions in cocycle form (AbelianDualityAndLiftingPartII §1.2 (c)), vector extensions of
  an abelian scheme by `𝔾_aⁿ` with chosen coordinates on the kernel that are universal for
  normalised cocycles and splittings over every ring, are absent from Mathlib and Tau Ceti at the
  pins.
-/

@[expose] public section

open CategoryTheory AlgebraicGeometry
open scoped MonObj

universe u

namespace TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII

noncomputable section

/-! ## Layer 2: Gluing of points and points near zero -/

/-- **Conventions.** The points of a group `G` over `Spec K` with values in a `K`-algebra `R`: the
morphisms over `Spec K` from `Spec R`, with its structure map. For a commutative group object `G`
they form a commutative group (Mathlib's `CategoryTheory.Hom.commGroup`, written
multiplicatively). -/
abbrev Points {K : Type u} [CommRing K] (G : Over (Spec (CommRingCat.of K))) (R : Type u)
    [CommRing R] [Algebra K R] : Type u :=
  Over.mk (Spec.map (CommRingCat.ofHom (algebraMap K R))) ⟶ G

/-- **Conventions.** The map `G(φ) : G(R) → G(T)` induced by a `K`-algebra map `φ : R → T`:
composition with `Spec φ : Spec T → Spec R`, a morphism over `Spec K`. -/
def Points.map {K : Type u} [CommRing K] {G : Over (Spec (CommRingCat.of K))} {R T : Type u}
    [CommRing R] [Algebra K R] [CommRing T] [Algebra K T] (φ : R →ₐ[K] T) (x : Points G R) :
    Points G T :=
  Over.homMk (V := Over.mk (Spec.map (CommRingCat.ofHom (algebraMap K R))))
    (Spec.map (CommRingCat.ofHom φ.toRingHom)) (by
      change Spec.map _ ≫ Spec.map _ = Spec.map _
      rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]
      congr 2
      ext r
      simp) ≫ x

/-- **2.2 (b).** The map `φ[ε] : R[ε] → T[ε]` of dual numbers induced by a `K`-algebra map
`φ : R → T`, `x + yε ↦ φ(x) + φ(y)ε`. -/
def dualMap {K : Type u} [CommRing K] {R T : Type u} [CommRing R] [Algebra K R] [CommRing T]
    [Algebra K T] (φ : R →ₐ[K] T) : DualNumber R →ₐ[K] DualNumber T :=
  DualNumber.lift ⟨((TrivSqZeroExt.inlAlgHom K T T).comp φ, DualNumber.eps),
    DualNumber.eps_mul_eps, fun _ => Commute.all _ _⟩

/-- **2.2 (b).** The endomorphism `ε ↦ rε` of `R[ε]`, `x + yε ↦ x + ryε`, through which `r ∈ R`
acts on the tangent module. -/
def scaleEps {K : Type u} [CommRing K] {R : Type u} [CommRing R] [Algebra K R] (r : R) :
    DualNumber R →ₐ[K] DualNumber R :=
  DualNumber.lift ⟨(TrivSqZeroExt.inlAlgHom K R R, TrivSqZeroExt.inr r),
    TrivSqZeroExt.inr_mul_inr R r r, fun _ => Commute.all _ _⟩

/-- **2.2 (b).** For `a ∈ R` with `a² = 0`, the ring map `ev_a : R[ε] → R`,
`x + yε ↦ x + ya`. -/
def evalEps {K : Type u} [CommRing K] {R : Type u} [CommRing R] [Algebra K R] (a : R)
    (ha : a * a = 0) : DualNumber R →ₐ[K] R :=
  DualNumber.lift ⟨(AlgHom.id K R, a), ha, fun _ => Commute.all _ _⟩

/-- **2.2 (b)**, after CrystalsAndSyntomicWindows §2.3 (g). A tangent basis of `G` indexed by `I`,
given by its inverse: for every `K`-algebra `R`, the map `jet` sending `v ∈ R^I` to the point of
`G` over `R[ε]` that reduces to `1` and has tangent coordinates `v`. The fields say that `jet` is an
injective homomorphism onto the kernel of the reduction `ε ↦ 0` (`TrivSqZeroExt.fstHom`), natural
in `K`-algebra maps, and `R`-linear for the action of `r ∈ R` on the tangent module through
`ε ↦ rε`; equivalently, the tangent module is identified with `R^I`, `R`-linearly and naturally
in `R`. -/
structure TangentBasis {K : Type u} [CommRing K] (G : Over (Spec (CommRingCat.of K))) [GrpObj G]
    (I : Type u) where
  /-- The point over `R[ε]` with tangent coordinates `v`. -/
  jet : ∀ (R : Type u) [CommRing R] [Algebra K R], (I → R) → Points G (DualNumber R)
  /-- `jet` is a homomorphism. -/
  jet_add : ∀ (R : Type u) [CommRing R] [Algebra K R] (v w : I → R),
    jet R (v + w) = jet R v * jet R w
  /-- `jet` is injective. -/
  jet_injective : ∀ (R : Type u) [CommRing R] [Algebra K R], Function.Injective (jet R)
  /-- `jet v` reduces to `1` under `ε ↦ 0`. -/
  map_fst_jet : ∀ (R : Type u) [CommRing R] [Algebra K R] (v : I → R),
    (jet R v).map (TrivSqZeroExt.fstHom K R R) = 1
  /-- Every point over `R[ε]` reducing to `1` is a `jet`. -/
  exists_jet : ∀ (R : Type u) [CommRing R] [Algebra K R] (z : Points G (DualNumber R)),
    z.map (TrivSqZeroExt.fstHom K R R) = 1 → ∃ v, jet R v = z
  /-- Naturality: `G(φ[ε])(jet v) = jet(φ ∘ v)`. -/
  map_jet : ∀ (R T : Type u) [CommRing R] [Algebra K R] [CommRing T] [Algebra K T]
    (φ : R →ₐ[K] T) (v : I → R), (jet R v).map (dualMap φ) = jet T (φ ∘ v)
  /-- Linearity: the image of `jet v` under `ε ↦ rε` is `jet (r • v)`. -/
  scaleEps_jet : ∀ (R : Type u) [CommRing R] [Algebra K R] (r : R) (v : I → R),
    (jet R v).map (scaleEps r) = jet R (r • v)

/-- **2.2 (b).** For `a ∈ R` with `a² = 0` and `v ∈ R^I`, the tiny point
`tiny_a(v) = G(ev_a)(jet v)` of `G(R)`. -/
def TangentBasis.tiny {K : Type u} [CommRing K] {G : Over (Spec (CommRingCat.of K))} [GrpObj G]
    {I : Type u} (b : TangentBasis G I) {R : Type u} [CommRing R] [Algebra K R] (a : R)
    (ha : a * a = 0) (v : I → R) : Points G R :=
  (b.jet R v).map (evalEps a ha)

/-- **2.2 (c).** A point `x ∈ G(R)` is trivial modulo `a ∈ R` if `G(φ)(x) = 1` for every
`K`-algebra map `φ : R → T` with `φ(a) = 0`; equivalently, `x` dies in `G(R/aR)`. -/
def IsTrivialMod {K : Type u} [CommRing K] {G : Over (Spec (CommRingCat.of K))} [GrpObj G]
    {R : Type u} [CommRing R] [Algebra K R] (x : Points G R) (a : R) : Prop :=
  ∀ (T : Type u) [CommRing T] [Algebra K T] (φ : R →ₐ[K] T), φ a = 0 → x.map φ = 1

/-- **2.2 (c), first and second clauses.** Let `G` be a commutative group over `Spec K` with a
tangent basis indexed by `I`, `R` a `K`-algebra and `a ∈ R` with `a² = 0`. A point of `G(R)` is
trivial modulo `a` if and only if it is a tiny point `tiny_a(w)` for some `w ∈ R^I`. -/
theorem TangentBasis.isTrivialMod_iff_exists_tiny {K : Type u} [CommRing K]
    {G : Over (Spec (CommRingCat.of K))} [GrpObj G] [IsCommMonObj G] {I : Type u}
    (b : TangentBasis G I) {R : Type u} [CommRing R] [Algebra K R] (a : R) (ha : a * a = 0)
    (x : Points G R) : IsTrivialMod x a ↔ ∃ w : I → R, b.tiny a ha w = x := by
  sorry

/-- **2.2 (c), third clause.** Let `G` be a commutative group over `Spec K` with a tangent basis
indexed by `I`, `R` a `K`-algebra and `a ∈ R` with `a² = 0`. Then `tiny_a(v) = tiny_a(w)` if and
only if `a·v = a·w`; so `a·v ↦ tiny_a(v)` identifies `(aR)^I` with the congruence subgroup at
`aR`. -/
theorem TangentBasis.tiny_eq_tiny_iff {K : Type u} [CommRing K]
    {G : Over (Spec (CommRingCat.of K))} [GrpObj G] [IsCommMonObj G] {I : Type u}
    (b : TangentBasis G I) {R : Type u} [CommRing R] [Algebra K R] (a : R) (ha : a * a = 0)
    (v w : I → R) : b.tiny a ha v = b.tiny a ha w ↔ a • v = a • w := by
  sorry

/-! ## Layer 4: The weak logarithm -/

/-- **Conventions**, after AbelianDualityAndLiftingPartII §1.1 (a). A ring `A` is weakly complete
at the natural number `p` if it is `p`-adically separated (`⋂ₙ pⁿA = 0`) and every sequence
`(xₙ)` of linear growth has a sum: if some finite `s ⊆ A` makes every `xₙ` a `ℤ`-linear
combination of products of at most `n + 1` elements of `s`, some `a ∈ A` has
`a ≡ x₀ + p x₁ + ⋯ + p^(n−1) x_(n−1)` modulo `pⁿA` for every `n`. -/
def IsWeaklyComplete (p : ℕ) (A : Type u) [CommRing A] : Prop :=
  (∀ a : A, (∀ n : ℕ, a ∈ Ideal.span {(p : A) ^ n}) → a = 0) ∧
    ∀ x : ℕ → A, (∃ s : Finset A, ∀ n, x n ∈ Submodule.span ℤ
        {y | ∃ l : List A, l.length ≤ n + 1 ∧ (∀ c ∈ l, c ∈ s) ∧ l.prod = y}) →
      ∃ a : A, ∀ n : ℕ, a - ∑ j ∈ Finset.range n, (p : A) ^ j * x j ∈ Ideal.span {(p : A) ^ n}

/-- **Conventions**, after AbelianDualityAndLiftingPartII §1.1 (a). A test ring at `p`: a ring
weakly complete at `p` in which `p` is `0` or a nonzerodivisor. This is not Tau Ceti's
`TauCeti.IsTestRing`, which is another notion (absolutely integrally closed reduced rings in which
any two elements are comparable for divisibility after splitting along an idempotent). -/
def IsTestRing (p : ℕ) (A : Type u) [CommRing A] : Prop :=
  IsWeaklyComplete p A ∧ ((p : A) = 0 ∨ IsRegular (p : A))

/-- **4.4 (d).** `G` is arc-liftable at `p` if for every `K`-algebra `T` weakly complete at `p` and
every surjective `K`-algebra map `q : T → P` whose kernel lies in `pT`, the map
`G(q) : G(T) → G(P)` is onto. -/
def IsArcLiftable {K : Type u} [CommRing K] (G : Over (Spec (CommRingCat.of K))) (p : ℕ) : Prop :=
  ∀ (T P : Type u) [CommRing T] [Algebra K T] [CommRing P] [Algebra K P] (q : T →ₐ[K] P),
    IsWeaklyComplete p T → Function.Surjective q → RingHom.ker (q : T →+* P) ≤ Ideal.span {(p : T)} →
      Function.Surjective (Points.map (G := G) q)

/-- **4.4 (a).** `v ∈ R^I` is a weak logarithm at `p` of `x ∈ G(R)` if `p` divides every `vᵢ` and,
for every `m ≥ 0`, `v` is a first-order part of `p^(m+1)·x` at `p^(m+1)`: for every `K`-algebra
map `φ : R → T` with `p^(2m+2) = 0` in `T`, `G(φ)(p^(m+1)·x) = tiny_(p^(m+1))(φ ∘ v)` (the group
written multiplicatively, so `p^(m+1)·x` is the power `x ^ p ^ (m + 1)`). -/
def TangentBasis.IsWeakLog {K : Type u} [CommRing K] {G : Over (Spec (CommRingCat.of K))}
    [GrpObj G] {I : Type u} (b : TangentBasis G I) (p : ℕ) {R : Type u} [CommRing R]
    [Algebra K R] (x : Points G R) (v : I → R) : Prop :=
  (∀ i, (p : R) ∣ v i) ∧
    ∀ (m : ℕ) (T : Type u) [CommRing T] [Algebra K T] (φ : R →ₐ[K] T)
      (h : (p : T) ^ (2 * m + 2) = 0),
      (x ^ p ^ (m + 1)).map φ =
        b.tiny ((p : T) ^ (m + 1)) (by rw [← pow_add]; convert h using 2; ring) (φ ∘ v)

/-- **4.4 (f), existence.** Let `p` be a prime, `G` a commutative group over `Spec K` with a tangent
basis indexed by `I` that is arc-liftable at `p`, `R` a test ring at `p` and `x ∈ G(R)` trivial
modulo `p`. Then `x` has a weak logarithm at `p`. The prime `2` is included; there is no radius
and no estimate. -/
theorem TangentBasis.exists_isWeakLog {K : Type u} [CommRing K]
    {G : Over (Spec (CommRingCat.of K))} [GrpObj G] [IsCommMonObj G] {I : Type u}
    (b : TangentBasis G I) {p : ℕ} (hp : p.Prime) (hG : IsArcLiftable G p) {R : Type u}
    [CommRing R] [Algebra K R] (hR : IsTestRing p R) (x : Points G R)
    (hx : IsTrivialMod x (p : R)) : ∃ v : I → R, b.IsWeakLog p x v := by
  sorry

/-- **4.4 (f), uniqueness.** For every natural number `p`, over a test ring `R` at `p` two weak
logarithms at `p` of one point of `G(R)` are equal. -/
theorem TangentBasis.IsWeakLog.unique {K : Type u} [CommRing K]
    {G : Over (Spec (CommRingCat.of K))} [GrpObj G] [IsCommMonObj G] {I : Type u}
    {b : TangentBasis G I} {p : ℕ} {R : Type u} [CommRing R] [Algebra K R]
    (hR : IsTestRing p R) {x : Points G R} {v w : I → R} (hv : b.IsWeakLog p x v)
    (hw : b.IsWeakLog p x w) : v = w := by
  sorry

/-- **4.4 (f), additivity.** For every natural number `p` and every `K`-algebra `R`: if `v` and `w`
are weak logarithms at `p` of `x` and `y`, then `v + w` is one of `x + y` (written `x * y`). -/
theorem TangentBasis.IsWeakLog.mul {K : Type u} [CommRing K]
    {G : Over (Spec (CommRingCat.of K))} [GrpObj G] [IsCommMonObj G] {I : Type u}
    {b : TangentBasis G I} {p : ℕ} {R : Type u} [CommRing R] [Algebra K R] {x y : Points G R}
    {v w : I → R} (hv : b.IsWeakLog p x v) (hw : b.IsWeakLog p y w) :
    b.IsWeakLog p (x * y) (v + w) := by
  sorry

/-- **4.4 (f), naturality.** For every natural number `p`: if `v` is a weak logarithm at `p` of
`x ∈ G(R)` and `φ : R → T` is a `K`-algebra map, then `φ ∘ v` is one of `G(φ)(x)`. -/
theorem TangentBasis.IsWeakLog.map {K : Type u} [CommRing K]
    {G : Over (Spec (CommRingCat.of K))} [GrpObj G] [IsCommMonObj G] {I : Type u}
    {b : TangentBasis G I} {p : ℕ} {R T : Type u} [CommRing R] [Algebra K R] [CommRing T]
    [Algebra K T] (φ : R →ₐ[K] T) {x : Points G R} {v : I → R} (hv : b.IsWeakLog p x v) :
    b.IsWeakLog p (x.map φ) (φ ∘ v) := by
  sorry

end

end TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII
