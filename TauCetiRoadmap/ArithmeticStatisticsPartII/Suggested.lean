import Mathlib
import TauCeti.AlgebraicGeometry.EllipticCurve.MordellWeil.SelmerGroup
import TauCeti.RingTheory.MvPolynomial.LinearSubst

/-!
# Arithmetic statistics, Part II: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. These statements are the roadmap’s headline theorems against the pinned APIs;
proving them does not finish
all the definitions, basic theory and comparisons specified there.

The quartic headlines can be stated on coefficient vectors, Mathlib multivariate
polynomials, and the native elliptic-point and unit-squareclass Selmer carriers:
proper-orbit classification by the cubic invariant (§1.5), soluble orbits as
E(K)/2E(K), compatibility with native two-descent, two-torsion stabilizers and the
number-field two-Selmer dictionary (§1.6), local and global integral
representatives (§1.7), and the image of the 2-covering map as a fibre of the
descent map (§1.17). The integral headlines of the ternary-pair embedding (§1.8),
the orbit bijection and the uniform fibre bound under a hypothesis bounding the
representations of 1 by binary cubics, are stated on integral ternary polynomials,
with changes of variables by Tau Ceti's `MvPolynomial.linearSubst`. Proper equivalence is expressed by a GL₂ representative
of a PGL₂ class, with the determinant-square twist and row-variable convention.
The cubic invariant is the square class of the irrational covariant at a given
admissible point, a point where that covariant is a unit. All fields of
characteristic different from two and three, including F₅, occur in the
point-orbit, point-quartic and stabilizer statements; only the existence of an
admissible point, asserted in the orbit classification, excludes F₅.

Cubic normalization and equivalence are inputs from AnalyticNumberTheoryPartII
§5.5; their based coordinate adapters are specified in the README.
The other headline signatures require objects absent from the pinned libraries.
The Davenport–Heilbronn maximality criterion and the counts of index-p subrings
and overrings (§1.2) need the cubic ring of an integral binary cubic form,
degenerate forms included, with its subrings and overrings; the pins have no
such carrier, and Mathlib's `Cubic` records coefficients only.
The quartic and quintic ring dictionaries
(§§1.3–1.4, 1.10–1.11, 1.15) need integral multiplication tables and oriented
quadratic or sextic resolvent data; the polynomial Galois resolvents do not supply them.
The local-density and weak-lift results (§§1.9, 1.13) need fixed-degree binary
form orders and discriminants and the marked hyperdeterminant constructions.
The pencil orbit, Fano, Selmer and integral comparisons (§§1.12, 1.16) need the
BGW hyperelliptic models, smooth and generalized Jacobians, Picard degree
torsors, Fano schemes, and the group-scheme central quotients. The higher-degree
genus-one dictionaries (§1.14) need covering models and their effective group-scheme
actions. The three-isogeny dictionary needs the Kummer and mirror-kernel
comparisons for general abelian isogenies. These objects require the constructions specified in
the README; their missing signatures are omitted here.
-/

noncomputable section
open scoped BigOperators Classical NumberField

namespace TauCetiRoadmap.ArithmeticStatisticsPartII

/-! ## Layer 1: Integral orbit dictionaries -/

namespace BinaryQuartic

/-- The fixed-degree binary quartic in descending x-degree. -/
def form {R : Type*} [CommRing R] (f : Fin 5 → R) : MvPolynomial (Fin 2) R :=
  ∑ i : Fin 5, MvPolynomial.C (f i) * MvPolynomial.X 0 ^ (4 - i.val) *
    MvPolynomial.X 1 ^ i.val

/-- Evaluation of the same homogeneous polynomial. -/
def eval {R : Type*} [CommRing R] (f : Fin 5 → R) (x y : R) : R :=
  MvPolynomial.eval ![x, y] (form f)

/-- The invariant I in the coefficient normalization of the README. -/
def invI {R : Type*} [CommRing R] (f : Fin 5 → R) : R :=
  12 * f 0 * f 4 - 3 * f 1 * f 3 + f 2 ^ 2

/-- The invariant J in the coefficient normalization of the README. -/
def invJ {R : Type*} [CommRing R] (f : Fin 5 → R) : R :=
  72 * f 0 * f 2 * f 4 + 9 * f 1 * f 2 * f 3 -
    27 * f 0 * f 3 ^ 2 - 27 * f 1 ^ 2 * f 4 - 2 * f 2 ^ 3

/-- Row-variable substitution with the determinant-to-the-minus-two twist. -/
def twistedForm {K : Type*} [Field K]
    (γ : Matrix.GeneralLinearGroup (Fin 2) K) (f : Fin 5 → K) : MvPolynomial (Fin 2) K :=
  MvPolynomial.C ((γ.val.det ^ 2)⁻¹) * MvPolynomial.eval₂Hom MvPolynomial.C
    (fun i => ∑ j : Fin 2, MvPolynomial.C (γ.val j i) * MvPolynomial.X j) (form f)

/-- Proper equivalence, using GL₂ representatives of PGL₂ classes. -/
def IsProperlyEquivalent {K : Type*} [Field K] (f g : Fin 5 → K) : Prop :=
  ∃ γ : Matrix.GeneralLinearGroup (Fin 2) K, form g = twistedForm γ f

/-- A point on the quartic double cover, with nonzero projective coordinates. -/
def IsSoluble {K : Type*} [Field K] (f : Fin 5 → K) : Prop :=
  ∃ x y z : K, (x ≠ 0 ∨ y ≠ 0) ∧ z ^ 2 = eval f x y

/-- The native Weierstrass curve y² = x³ − 27Ix − 27J. -/
def curveIJ {K : Type*} [Field K] (I J : K) : WeierstrassCurve.Affine K :=
  ⟨0, 0, 0, -27 * I, -27 * J⟩

/-- The descent algebra uses the native characteristic-not-two normal form. -/
instance curveIJ_isCharNeTwoNF {K : Type*} [Field K] (I J : K) :
    (curveIJ I J).IsCharNeTwoNF := ⟨rfl, rfl⟩

/-- The invariant discriminant hypothesis makes the native curve elliptic. -/
instance curveIJ_isElliptic {K : Type*} [Field K] [NeZero (2 : K)] [NeZero (3 : K)]
    (I J : K) [NeZero (4 * I ^ 3 - J ^ 2)] : (curveIJ I J).IsElliptic := by
  constructor
  apply isUnit_iff_ne_zero.mpr
  have hΔ : (curveIJ I J).Δ = (2 : K)^4 * 3^9 * (4 * I^3 - J^2) := by
    simp only [WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
      WeierstrassCurve.b₆, WeierstrassCurve.b₈, curveIJ]
    ring
  rw [hΔ]
  exact mul_ne_zero (mul_ne_zero (pow_ne_zero _ (NeZero.ne _))
    (pow_ne_zero _ (NeZero.ne _))) (NeZero.ne _)

/-- Point quartics, including the prescribed linear-factor quartic at infinity. -/
def quarticOfPoint {K : Type*} [Field K] (I J : K)
    (P : (curveIJ I J).Point) : Fin 5 → K :=
  match P with
  | .zero => ![0, 1, 0, -I / 3, -J / 27]
  | .some x y _ => ![1, 0, -x / 6, -y / 27, (36 * I - x ^ 2) / 432]

/-- The integral quartic Hessian covariant in Cremona–Fisher normalization. -/
def hessian {R : Type*} [CommRing R] (f : Fin 5 → R) : Fin 5 → R :=
  ![3 * f 1 ^ 2 - 8 * f 0 * f 2,
    4 * (f 1 * f 2 - 6 * f 0 * f 3),
    2 * (2 * f 2 ^ 2 - 24 * f 0 * f 4 - 3 * f 1 * f 3),
    4 * (f 2 * f 3 - 6 * f 1 * f 4), 3 * f 3 ^ 2 - 8 * f 2 * f 4]

/-- The sextic covariant `g₆` of GenusOneCurvesAndJacobians §1.7, evaluated at `(x, y)`. -/
def sexticCovariant {R : Type*} [CommRing R] (f : Fin 5 → R) (x y : R) : R :=
  let a := f 0; let b := f 1; let c := f 2; let d := f 3; let e := f 4
  (b ^ 3 + 8 * a ^ 2 * d - 4 * a * b * c) * x ^ 6 +
    2 * (16 * a ^ 2 * e + 2 * a * b * d - 4 * a * c ^ 2 + b ^ 2 * c) * x ^ 5 * y +
    5 * (8 * a * b * e + b ^ 2 * d - 4 * a * c * d) * x ^ 4 * y ^ 2 +
    20 * (b ^ 2 * e - a * d ^ 2) * x ^ 3 * y ^ 3 -
    5 * (8 * a * d * e + b * d ^ 2 - 4 * b * c * e) * x ^ 2 * y ^ 4 -
    2 * (16 * a * e ^ 2 + 2 * b * d * e - 4 * c ^ 2 * e + c * d ^ 2) * x * y ^ 5 -
    (d ^ 3 + 8 * b * e ^ 2 - 4 * c * d * e) * y ^ 6

/-- The `X`-coordinate `3g₄(x, y)/(4z²)` of the 2-covering map of GenusOneCurvesAndJacobians
(its convention 9). -/
def coveringX {K : Type*} [Field K] (f : Fin 5 → K) (x y z : K) : K :=
  3 * eval (hessian f) x y / (4 * z ^ 2)

/-- The `Y`-coordinate `27g₆(x, y)/(8z³)` of the 2-covering map of GenusOneCurvesAndJacobians
(its convention 9). -/
def coveringY {K : Type*} [Field K] (f : Fin 5 → K) (x y z : K) : K :=
  27 * sexticCovariant f x y / (8 * z ^ 3)

/-- The covariant (4φf + hessian(f))/3 in the native cubic algebra, with φ = −T/3. -/
def irrationalCovariant {K : Type*} [Field K] (I J : K) (f : Fin 5 → K)
    (x y : K) : (curveIJ I J).A :=
  algebraMap K _ (eval (hessian f) x y / 3) -
    algebraMap K _ (4 * eval f x y / 9) * AdjoinRoot.root (curveIJ I J).f

/-- The cubic invariant evaluated at an admissible point `(x, y)`: the class in the native
unit-squareclass quotient of the unit value of the irrational covariant at `(x, y)`. -/
def cubicInvariantAt {K : Type*} [Field K] (I J : K) (f : Fin 5 → K) (x y : K)
    (hu : IsUnit (irrationalCovariant I J f x y)) : (curveIJ I J).M :=
  QuotientGroup.mk hu.unit

/-- Solubility at every finite and infinite completion of a number field. -/
def IsEverywhereLocallySoluble {K : Type*} [Field K] [NumberField K]
    (f : Fin 5 → K) : Prop :=
  (∀ v : IsDedekindDomain.HeightOneSpectrum (𝓞 K),
    IsSoluble (fun i => algebraMap K (v.adicCompletion K) (f i))) ∧
  ∀ v : NumberField.InfinitePlace K,
    IsSoluble (fun i => algebraMap K v.Completion (f i))

variable {K : Type*} [Field K] [NeZero (2 : K)] [NeZero (3 : K)]

/-- §1.5: at fixed nonsingular invariants over a field other than F₅, every quartic has an
admissible point, and the cubic invariants of two quartics, taken at any admissible points,
agree exactly when the quartics are properly equivalent (Cremona–Fisher, Theorem 11). With
`g = f` this says that the cubic invariant does not depend on the admissible point. -/
theorem cubicInvariant_determines_orbit (I J : K) (hK : Nat.card K ≠ 5)
    (hΔ : 4 * I ^ 3 - J ^ 2 ≠ 0) (f g : Fin 5 → K) (hIf : invI f = I) (hJf : invJ f = J)
    (hIg : invI g = I) (hJg : invJ g = J) :
    (∃ x y : K, IsUnit (irrationalCovariant I J f x y)) ∧
      ∀ (x y x' y' : K) (hu : IsUnit (irrationalCovariant I J f x y))
        (hv : IsUnit (irrationalCovariant I J g x' y')),
        cubicInvariantAt I J f x y hu = cubicInvariantAt I J g x' y' hv ↔
          IsProperlyEquivalent f g := by sorry

/-- §1.6: point quartics identify soluble proper orbits with E(K)/2E(K), including K = F₅. -/
theorem solubleOrbit_bijection (I J : K) [NeZero (4 * I ^ 3 - J ^ 2)] :
    (∀ f : Fin 5 → K, invI f = I → invJ f = J →
      (IsSoluble f ↔ ∃ P : (curveIJ I J).Point,
        IsProperlyEquivalent f (quarticOfPoint I J P))) ∧
    (∀ P Q : (curveIJ I J).Point,
      IsProperlyEquivalent (quarticOfPoint I J P) (quarticOfPoint I J Q) ↔
        ∃ R : (curveIJ I J).Point, P - Q = 2 • R) := by sorry

/-- §1.6: at every admissible point, the cubic invariant of the quartic of a point is the
native two-descent image of the point, including the point at infinity and rational
two-torsion; F₅ is included. -/
theorem cubicInvariant_quarticOfPoint_eq_mu (I J : K) [NeZero (4 * I ^ 3 - J ^ 2)]
    (P : (curveIJ I J).Point) (x y : K)
    (hu : IsUnit (irrationalCovariant I J (quarticOfPoint I J P) x y)) :
    cubicInvariantAt I J (quarticOfPoint I J P) x y hu =
      WeierstrassCurve.Affine.μ (W := curveIJ I J) (Multiplicative.ofAdd P) := by sorry

/-- §1.17: for a soluble quartic with nonsingular invariants, the image of its rational points
under the 2-covering map (points with `z = 0` going to `O`) is the fibre of the native descent map
`μ` over the cubic invariant, taken at any admissible point. -/
theorem covering_image_eq_μ_fibre (f : Fin 5 → K) [NeZero (4 * invI f ^ 3 - invJ f ^ 2)]
    (hsol : IsSoluble f) {x₀ y₀ : K}
    (hu : IsUnit (irrationalCovariant (invI f) (invJ f) f x₀ y₀)) :
    {P : (curveIJ (invI f) (invJ f)).Point | ∃ x y z : K, (x ≠ 0 ∨ y ≠ 0) ∧
        z ^ 2 = eval f x y ∧ ((z = 0 ∧ P = 0) ∨
          (z ≠ 0 ∧ ∃ h, P = .some (coveringX f x y z) (coveringY f x y z) h))} =
      {P | WeierstrassCurve.Affine.μ (W := curveIJ (invI f) (invJ f)) (Multiplicative.ofAdd P) =
          cubicInvariantAt (invI f) (invJ f) f x₀ y₀ hu} := by
  sorry

/-- §1.6: rational two-torsion embeds in PGL₂ with image exactly the proper stabilizer. -/
theorem stabilizer_twoTorsion (I J : K) [NeZero (4 * I ^ 3 - J ^ 2)] (f : Fin 5 → K)
    (hI : invI f = I) (hJ : invJ f = J) :
    ∃ ι : Multiplicative ((nsmulAddMonoidHom (α := (curveIJ I J).Point) 2).ker) →*
        Matrix.ProjGenLinGroup (Fin 2) K,
      Function.Injective ι ∧ ∀ γ, γ ∈ ι.range ↔
        ∃ M : Matrix.GeneralLinearGroup (Fin 2) K,
          Matrix.ProjGenLinGroup.mk M = γ ∧ form f = twistedForm M f := by sorry

/-- §1.6: everywhere locally soluble quartic orbits exhaust the native number-field two-Selmer group. -/
theorem mem_selmerGroup₂_iff [NumberField K] (I J : K) [NeZero (4 * I ^ 3 - J ^ 2)]
    (m : (curveIJ I J).M) :
    m ∈ (curveIJ I J).selmerGroup₂ (𝓞 K)
      (fun v : NumberField.InfinitePlace K => v.Completion) ↔
    ∃ f : Fin 5 → K, invI f = I ∧ invJ f = J ∧ IsEverywhereLocallySoluble f ∧
      ∃ (x y : K) (hu : IsUnit (irrationalCovariant I J f x y)),
        cubicInvariantAt I J f x y hu = m := by sorry

/-- §1.7: every soluble local orbit at the scaled integral invariants has an integral representative. -/
theorem exists_integral_local (p : ℕ) [Fact p.Prime] (A B : ℤ_[p])
    (hΔ : 4 * A ^ 3 + 27 * B ^ 2 ≠ 0) (f : Fin 5 → ℚ_[p])
    (hI : invI f = -48 * (A : ℚ_[p])) (hJ : invJ f = -1728 * (B : ℚ_[p]))
    (hf : IsSoluble f) :
    ∃ g : Fin 5 → ℤ_[p], IsProperlyEquivalent f (fun i => (g i : ℚ_[p])) := by sorry

/-- §1.7: solubility at every finite prime gives a global integral representative at the scaled invariants. -/
theorem exists_integral (A B : ℤ) (hΔ : 4 * A ^ 3 + 27 * B ^ 2 ≠ 0)
    (f : Fin 5 → ℚ) (hI : invI f = -48 * (A : ℚ)) (hJ : invJ f = -1728 * (B : ℚ))
    (hf : ∀ (p : ℕ) [Fact p.Prime], IsSoluble (fun i => (f i : ℚ_[p]))) :
    ∃ g : Fin 5 → ℤ, IsProperlyEquivalent f (fun i => (g i : ℚ)) := by sorry

/-- The Veronese form `A₁ = x₁x₃ − x₂²` of Bhargava–Shankar (30), the integral ternary quadratic
form vanishing on the conic `(x², xy, y²)`. -/
def veroneseA : MvPolynomial (Fin 3) ℤ :=
  MvPolynomial.X 0 * MvPolynomial.X 2 - MvPolynomial.X 1 ^ 2

/-- The ternary form `B_f = a x₁² + b x₁x₂ + c x₂² + d x₂x₃ + e x₃²` of the integral binary quartic
`f = (a, b, c, d, e)` (Bhargava–Shankar (30)); it has no `x₁x₃` term and restricts to `f` on the
conic `(x², xy, y²)`. -/
def veroneseB (f : Fin 5 → ℤ) : MvPolynomial (Fin 3) ℤ :=
  MvPolynomial.C (f 0) * MvPolynomial.X 0 ^ 2 +
    MvPolynomial.C (f 1) * MvPolynomial.X 0 * MvPolynomial.X 1 +
    MvPolynomial.C (f 2) * MvPolynomial.X 1 ^ 2 +
    MvPolynomial.C (f 3) * MvPolynomial.X 1 * MvPolynomial.X 2 +
    MvPolynomial.C (f 4) * MvPolynomial.X 2 ^ 2

/-- §1.8: two integral binary quartics are `GL₂(ℤ)`-equivalent exactly when their pairs
`(A₁, B_f)` and `(A₁, B_g)` are equivalent under `F_{ℤ,1} × SO(A₁, ℤ)`, that is, some `M ∈ SL₃(ℤ)`
fixing `A₁` and some `r ∈ ℤ` give `B_g = r A₁ + B_f ∘ M` (Bhargava–Shankar, Theorem 2.14). Changes
of variables are `MvPolynomial.linearSubst`, evaluation at `M x`. -/
theorem orbit_bijection_embedding (f g : Fin 5 → ℤ) :
    (∃ γ : Matrix.GeneralLinearGroup (Fin 2) ℤ,
        form g = MvPolynomial.linearSubst γ.val (form f)) ↔
      ∃ (M : Matrix.SpecialLinearGroup (Fin 3) ℤ) (r : ℤ),
        MvPolynomial.linearSubst M.val veroneseA = veroneseA ∧
          veroneseB g = MvPolynomial.C r * veroneseA +
            MvPolynomial.linearSubst M.val (veroneseB f) := by
  sorry

/-- §1.8: suppose every integral binary cubic form of nonzero discriminant takes the value 1 at
no more than `N` integral points. Let `f₀` be an integral binary quartic of nonzero discriminant.
Then a finite set of pairwise `GL₂(ℤ)`-inequivalent integral quartics `f` whose pairs `(A₁, B_f)`
lie in the `GL₂(ℤ) × SL₃(ℤ)`-orbit of `(A₁, B_{f₀})` has at most `2N` elements (Bhargava–Shankar,
Proposition 2.16, with the bound `2N` that its argument gives). -/
theorem fibre_card_le (N : ℕ)
    (hN : ∀ g : Cubic ℤ, g.discr ≠ 0 →
      {v : ℤ × ℤ | g.a * v.1 ^ 3 + g.b * v.1 ^ 2 * v.2 + g.c * v.1 * v.2 ^ 2 +
        g.d * v.2 ^ 3 = 1}.encard ≤ N)
    (f₀ : Fin 5 → ℤ) (hf₀ : 4 * invI f₀ ^ 3 - invJ f₀ ^ 2 ≠ 0) (s : Finset (Fin 5 → ℤ))
    (hs : ∀ f ∈ s, ∃ (γ : Matrix.GeneralLinearGroup (Fin 2) ℤ)
        (M : Matrix.SpecialLinearGroup (Fin 3) ℤ),
      ![veroneseA, veroneseB f] = fun i =>
        ∑ j, γ.val i j • MvPolynomial.linearSubst M.val (![veroneseA, veroneseB f₀] j))
    (hdist : ∀ f ∈ s, ∀ g ∈ s, (∃ γ : Matrix.GeneralLinearGroup (Fin 2) ℤ,
        form g = MvPolynomial.linearSubst γ.val (form f)) → f = g) :
    s.card ≤ 2 * N := by
  sorry

end BinaryQuartic

end TauCetiRoadmap.ArithmeticStatisticsPartII
