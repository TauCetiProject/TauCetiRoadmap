import Mathlib

/-!
# Projective configuration theorems: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
results against the pinned Mathlib, with the few definitions they need, every theorem with `sorry`
and every definition with a real body. Every headline theorem of the README is statable at the
pins and is stated here.

Points of projective space are Mathlib's `ℙ K V` (`Projectivization`) for a division ring `K` and
a left `K`-module `V`, and collinearity is Mathlib's `Projectivization.IsCollinear`: a set of
points is collinear when it lies in the projectivization of a subspace of dimension at most two.
An intersection point of two lines is never constructed: it is a point given with the hypotheses
that it is collinear with each of the two pairs of points spanning the lines; when each pair
consists of distinct points, the hypotheses that the lines are distinct (four points not
collinear) make it unique. Over a field, the
projective plane is `ℙ K (Fin 3 → K)`; a line is represented, as in Mathlib's projective-plane
instance, by the point of its normal vector (`Projectivization.orthogonal`), and the line through
two points and the meet of two lines are both `Projectivization.cross`. A conic is the zero set of
a quadratic form on `Fin 3 → K`, read on the representative `Projectivization.rep` of each point.
Abstract projective planes are Mathlib's `Configuration.ProjectivePlane`.
-/

open scoped LinearAlgebra.Projectivization

noncomputable section

namespace TauCetiRoadmap.ProjectiveConfigurationTheorems

open Projectivization

/-! ## Layer 1: configuration theorems over a division ring -/

section DivisionRing

variable {K V : Type*} [DivisionRing K] [AddCommGroup V] [Module K V]

/-- 1.1. Desargues' theorem in `ℙ K V`, for every division ring `K` and every `V`: two triangles
in perspective from a point `O`, with corresponding sides on distinct lines, are in perspective
from a line. -/
theorem desargues {O A B C A' B' C' X Y Z : ℙ K V}
    (hABC : ¬ IsCollinear {A, B, C}) (hABC' : ¬ IsCollinear {A', B', C'})
    (hOA : IsCollinear {O, A, A'}) (hOB : IsCollinear {O, B, B'})
    (hOC : IsCollinear {O, C, C'})
    (hAB : ¬ IsCollinear {A, B, A', B'}) (hAC : ¬ IsCollinear {A, C, A', C'})
    (hBC : ¬ IsCollinear {B, C, B', C'})
    (hX : IsCollinear {A, B, X}) (hX' : IsCollinear {A', B', X})
    (hY : IsCollinear {A, C, Y}) (hY' : IsCollinear {A', C', Y})
    (hZ : IsCollinear {B, C, Z}) (hZ' : IsCollinear {B', C', Z}) :
    IsCollinear {X, Y, Z} := by
  sorry

variable (K V) in
/-- 1.2. Pappus' theorem holds in `ℙ K V`: for collinear triples `A, B, C` and `A', B', C'` whose
cross joins `AB'` and `A'B`, `AC'` and `A'C`, `BC'` and `B'C` lie on distinct lines, the three
cross meets `X`, `Y`, `Z` are collinear. -/
def IsPappian : Prop :=
  ∀ A B C A' B' C' X Y Z : ℙ K V,
    IsCollinear {A, B, C} → IsCollinear {A', B', C'} →
    ¬ IsCollinear {A, B', A', B} → ¬ IsCollinear {A, C', A', C} →
    ¬ IsCollinear {B, C', B', C} →
    IsCollinear {A, B', X} → IsCollinear {A', B, X} →
    IsCollinear {A, C', Y} → IsCollinear {A', C, Y} →
    IsCollinear {B, C', Z} → IsCollinear {B', C, Z} →
    IsCollinear {X, Y, Z}

/-- 1.2. Pappus' theorem holds in `ℙ K V` exactly when `K` is commutative, or `V` has rank at
most two (then no configuration satisfies the hypotheses). -/
theorem isPappian_iff :
    IsPappian K V ↔ (∀ a b : K, a * b = b * a) ∨ Module.rank K V ≤ 2 := by
  sorry

/-- 1.3. Fano's theorem: for a complete quadrangle `A, B, C, D` (no three collinear) of `ℙ K V`
with diagonal points `X ∈ AB ∩ CD`, `Y ∈ AC ∩ BD`, `Z ∈ AD ∩ BC`, the diagonal points are
collinear exactly when `2 = 0` in `K`. -/
theorem isCollinear_diagonal_iff {A B C D X Y Z : ℙ K V}
    (hABC : ¬ IsCollinear {A, B, C}) (hABD : ¬ IsCollinear {A, B, D})
    (hACD : ¬ IsCollinear {A, C, D}) (hBCD : ¬ IsCollinear {B, C, D})
    (hX : IsCollinear {A, B, X}) (hX' : IsCollinear {C, D, X})
    (hY : IsCollinear {A, C, Y}) (hY' : IsCollinear {B, D, Y})
    (hZ : IsCollinear {A, D, Z}) (hZ' : IsCollinear {B, C, Z}) :
    IsCollinear {X, Y, Z} ↔ (2 : K) = 0 := by
  sorry

end DivisionRing

/-! ## Layer 2: abstract projective planes -/

section Plane

variable (P L : Type*) [Membership P L]

/-- 2.1. A set of points of an incidence structure is collinear when one line contains all of
its points. -/
def PlaneCollinear (s : Set P) : Prop :=
  ∃ l : L, ∀ p ∈ s, p ∈ l

/-- 2.1. Desargues' theorem holds in the incidence structure `(P, L)`, in the form of 1.1. -/
def IsDesarguesianPlane : Prop :=
  ∀ O A B C A' B' C' X Y Z : P,
    ¬ PlaneCollinear P L {A, B, C} → ¬ PlaneCollinear P L {A', B', C'} →
    PlaneCollinear P L {O, A, A'} → PlaneCollinear P L {O, B, B'} →
    PlaneCollinear P L {O, C, C'} →
    ¬ PlaneCollinear P L {A, B, A', B'} → ¬ PlaneCollinear P L {A, C, A', C'} →
    ¬ PlaneCollinear P L {B, C, B', C'} →
    PlaneCollinear P L {A, B, X} → PlaneCollinear P L {A', B', X} →
    PlaneCollinear P L {A, C, Y} → PlaneCollinear P L {A', C', Y} →
    PlaneCollinear P L {B, C, Z} → PlaneCollinear P L {B', C', Z} →
    PlaneCollinear P L {X, Y, Z}

/-- 2.1. Pappus' theorem holds in the incidence structure `(P, L)`, in the form of 1.2. -/
def IsPappianPlane : Prop :=
  ∀ A B C A' B' C' X Y Z : P,
    PlaneCollinear P L {A, B, C} → PlaneCollinear P L {A', B', C'} →
    ¬ PlaneCollinear P L {A, B', A', B} → ¬ PlaneCollinear P L {A, C', A', C} →
    ¬ PlaneCollinear P L {B, C', B', C} →
    PlaneCollinear P L {A, B', X} → PlaneCollinear P L {A', B, X} →
    PlaneCollinear P L {A, C', Y} → PlaneCollinear P L {A', C, Y} →
    PlaneCollinear P L {B, C', Z} → PlaneCollinear P L {B', C, Z} →
    PlaneCollinear P L {X, Y, Z}

/-- 2.2. Hessenberg's theorem: a projective plane in which Pappus' theorem holds is
Desarguesian. -/
theorem isDesarguesianPlane_of_isPappianPlane [Configuration.ProjectivePlane P L]
    (h : IsPappianPlane P L) : IsDesarguesianPlane P L := by
  sorry

/-- 2.3. Mathlib's projective plane over a field, with points and lines both `ℙ K (Fin 3 → K)`
and incidence `Projectivization.orthogonal`, is Pappian. -/
theorem isPappianPlane_projectivization (K : Type*) [Field K] :
    IsPappianPlane (ℙ K (Fin 3 → K)) (ℙ K (Fin 3 → K)) := by
  sorry

end Plane

/-! ## Layer 3: hexagons and conics over a field -/

section Conic

variable {K : Type*} [Field K] [DecidableEq K]

/-- 3.1. Pascal's theorem and its converse (Braikenridge–Maclaurin), Pappus' theorem being the
case of a pair of lines: for a hexagon `p 0, …, p 5` of `ℙ K (Fin 3 → K)` whose consecutive
vertices are distinct and whose three pairs of opposite sides lie on distinct lines, the six
vertices lie on a conic (the zero set of a nonzero quadratic form) exactly when the three meets
of opposite sides are collinear. -/
theorem exists_quadraticForm_iff_isCollinear (p : Fin 6 → ℙ K (Fin 3 → K))
    (hp : ∀ i, p i ≠ p (i + 1))
    (h₀ : ¬ IsCollinear {p 0, p 1, p 3, p 4}) (h₁ : ¬ IsCollinear {p 1, p 2, p 4, p 5})
    (h₂ : ¬ IsCollinear {p 2, p 3, p 5, p 0}) :
    (∃ Q : QuadraticForm K (Fin 3 → K), Q ≠ 0 ∧ ∀ i, Q (p i).rep = 0) ↔
      IsCollinear {cross (cross (p 0) (p 1)) (cross (p 3) (p 4)),
        cross (cross (p 1) (p 2)) (cross (p 4) (p 5)),
        cross (cross (p 2) (p 3)) (cross (p 5) (p 0))} := by
  sorry

/-- 3.2. Brianchon's theorem: if six points `p i`, no three collinear, lie on the conic `Q = 0`
and `t i` is a line through `p i` meeting the conic only at `p i`, then the three diagonals
joining opposite vertices `t i ∩ t (i + 1)` of the circumscribed hexagon are concurrent. -/
theorem brianchon (Q : QuadraticForm K (Fin 3 → K)) (p t : Fin 6 → ℙ K (Fin 3 → K))
    (hQ : ∀ i, Q (p i).rep = 0)
    (hp : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ¬ IsCollinear {p i, p j, p k})
    (ht : ∀ i, (p i).orthogonal (t i))
    (htan : ∀ i (x : ℙ K (Fin 3 → K)), x.orthogonal (t i) → Q x.rep = 0 → x = p i) :
    ∃ O : ℙ K (Fin 3 → K),
      IsCollinear {cross (t 0) (t 1), cross (t 3) (t 4), O} ∧
      IsCollinear {cross (t 1) (t 2), cross (t 4) (t 5), O} ∧
      IsCollinear {cross (t 2) (t 3), cross (t 5) (t 0), O} := by
  sorry

end Conic

/-! ## Layer 4: Menelaus' theorem in an affine space -/

/-- 4.1. Menelaus' theorem for a triangle of an affine space over a field: the points dividing
the three sides with parameters `r i` are collinear exactly when `∏ r i = -∏ (1 - r i)`. -/
theorem menelaus {k V P : Type*} [Field k] [AddCommGroup V] [Module k V] [AddTorsor V P]
    (t : Affine.Triangle k P) (r : Fin 3 → k) :
    Collinear k (Set.range fun i : Fin 3 ↦
        AffineMap.lineMap (t.points (i + 1)) (t.points (i + 2)) (r i)) ↔
      ∏ i, r i = -∏ i, (1 - r i) := by
  sorry

end TauCetiRoadmap.ProjectiveConfigurationTheorems

/-- 1.4. The lattice form of Fano's theorem: let `𝓛` be a set of subgroups of an abelian group `M`
closed under `⊓` and `⊔` and under halving (`2 • x ∈ S` implies `x ∈ S` for `S ∈ 𝓛`). Then for
`X, A, B, D ∈ 𝓛` the Fano inclusion
`X ⊓ (A ⊔ B ⊔ D) ≤ (X ⊔ A) ⊓ (B ⊔ D) ⊔ (X ⊔ B) ⊓ (D ⊔ A) ⊔ (X ⊔ D) ⊓ (A ⊔ B)` and its order dual
`(X ⊓ A ⊔ B ⊓ D) ⊓ (X ⊓ B ⊔ D ⊓ A) ⊓ (X ⊓ D ⊔ A ⊓ B) ≤ X ⊔ A ⊓ B ⊓ D` hold. The subspaces of a
left vector space over a division ring in which `2 ≠ 0` are such a family. -/
theorem TauCetiRoadmap.ProjectiveConfigurationTheorems.fano_le_of_halving {M : Type*}
    [AddCommGroup M] (𝓛 : Set (AddSubgroup M))
    (hinf : ∀ S ∈ 𝓛, ∀ T ∈ 𝓛, S ⊓ T ∈ 𝓛) (hsup : ∀ S ∈ 𝓛, ∀ T ∈ 𝓛, S ⊔ T ∈ 𝓛)
    (hhalf : ∀ S ∈ 𝓛, ∀ x : M, 2 • x ∈ S → x ∈ S)
    {X A B D : AddSubgroup M} (hX : X ∈ 𝓛) (hA : A ∈ 𝓛) (hB : B ∈ 𝓛) (hD : D ∈ 𝓛) :
    X ⊓ (A ⊔ B ⊔ D) ≤ (X ⊔ A) ⊓ (B ⊔ D) ⊔ (X ⊔ B) ⊓ (D ⊔ A) ⊔ (X ⊔ D) ⊓ (A ⊔ B) ∧
      (X ⊓ A ⊔ B ⊓ D) ⊓ (X ⊓ B ⊔ D ⊓ A) ⊓ (X ⊓ D ⊔ A ⊓ B) ≤ X ⊔ A ⊓ B ⊓ D := by
  sorry
