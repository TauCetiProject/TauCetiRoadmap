module

import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Geometry.Convex.Cone.Face.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# Toric, logarithmic and tropical geometry, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti, the headline facts of the roadmap that the pinned libraries can express, each with
`sorry`, together with the few definitions they need.

Stated here:

* Layer 3 (3.1): the monoid ring `R[Σ]` of a fan, presented by generators and relations as
  `fanRing`, maps to the monoid algebra of each cone by a ring homomorphism killing the monomials
  off that cone, and these maps are jointly injective over the maximal cones
  (`exists_fanRing_projections`).
* Layer 4 (4.4): for a strictly convex integral piecewise linear function φ on a fan with convex
  support (`IsStrictlyConvexOnFan`), the algebra of the monoid of lattice points above the graph
  of φ (`localModelAlgebra`) modulo the monomial `q = z^(0,1)` is the fan ring
  (`exists_localModel_centralFibre`): the central fibre of the local model of a toric degeneration.

Headline facts of the roadmap that are not statable at the pins, with what each lacks:

* Layer 1 (1.1, 1.3): the toric stack `[X(Σ, R)/G_β]` of a strict stacky fan with nonempty fan
  contains the torus `T_N` as a dense open substack acting on it; a toric Deligne–Mumford stack
  has the simplicial toric scheme of its fan as coarse moduli space over every ring. Tau Ceti has
  diagonalizable group schemes and quotient stacks of internal group actions on a site, but the
  pins have no open or dense substacks of a stack, no algebraic or Deligne–Mumford stacks and no
  coarse moduli spaces.
* Layer 2 (2.1–2.2): a finitely generated graded module over a Cox ring has zero sheafification
  exactly when it is torsion for the irrelevant ideal, so that the two forms of a virtual
  resolution agree. This lacks quasi-coherent sheaves on quotient stacks and the sheafification of
  graded modules over toric schemes.
* Layers 3–4 (3.3, 3.6, 4.1–4.3): the monodromy invariants and monodromy polytopes of an integral
  tropical manifold, open gluing data and the space `X₀(B, P, s)`. Tau Ceti's integral affine
  manifolds (charted spaces for `TauCeti.Toric.integralAffineGroupoid`) have no polyhedral
  decomposition with fan structures and no discriminant locus.
* Layers 5–6: every pre-stable punctured map is the pull-back of a basic one. Tau Ceti has prelog
  structures on rings, but no log structures on schemes or stacks, no log curves and no tropical
  types of log maps.
* Layer 7 (7.3): for a superform α on an open subset of `ℝ^r`, the supercurrent of `d′α` is `d′`
  of the supercurrent of α. Mathlib's differential forms are alternating in one set of variables;
  superforms need the bigraded algebra with `d′`, `d″`, its wedge product and the normalised
  integral of `(r, r)`-forms.
* Layer 8 (8.2, 8.3): the integral of a compactly supported δ-form on a good analytic space, and
  `wt_(t^a ω) = wt_ω + a`, `wt_(ω^⊗r) = r · wt_ω` for the weight functions of pluricanonical forms
  on the analytification of a smooth proper variety over `k((t))`. Tau Ceti's adic spectra give
  Berkovich discs through their rank-one points, but the pins have no analytification functor for
  varieties over a non-archimedean field, no tropical charts and no models over a discrete
  valuation ring with their divisorial points.
-/

namespace TauCetiRoadmap.ToricLogarithmicAndTropicalGeometryDictionary

open MvPolynomial

/-! ## Layer 3: Fan rings and integral tropical manifolds -/

/-- The monoid ring `R[Σ]` of a family `C` of convex cones in the real vector space `V` of a lattice
`i : N →+ V` (README 3.1; Gross–Siebert, *From real affine geometry to complex geometry*, the
paragraph before Construction 1.17). It is the quotient of the polynomial ring on the symbols
`z^p`, `p ∈ N`, by the relations `z^0 = 1`, `z^p = 0` when `i p` lies in no cone of `C`,
`z^p z^q = z^(p+q)` when `i p` and `i q` lie in a common cone, and `z^p z^q = 0` otherwise. For a
fan this is the free `R`-module on the lattice points of the support with the product of 3.1;
for the empty family it is the zero ring. -/
abbrev fanRing (R : Type*) [CommRing R] {N V : Type*} [AddCommGroup N] [AddCommGroup V]
    [Module ℝ V] (i : N →+ V) (C : Set (PointedCone ℝ V)) : Type _ :=
  MvPolynomial N R ⧸ Ideal.span
    ({(X 0 - 1 : MvPolynomial N R)} ∪ {r | ∃ p : N, (∀ σ ∈ C, i p ∉ σ) ∧ r = X p} ∪
      {r | ∃ p q : N, (∃ σ ∈ C, i p ∈ σ ∧ i q ∈ σ) ∧ r = X p * X q - X (p + q)} ∪
      {r | ∃ p q : N, (∀ σ ∈ C, ¬(i p ∈ σ ∧ i q ∈ σ)) ∧ r = X p * X q})

/-- The fan ring embeds into the monoid algebras of its maximal cones (README 3.1). Let `C` be a
finite family of convex cones any two of which meet in a face of each, for instance the cones of a
fan, lineality allowed. For each cone `σ` of `C` there is an `R`-algebra homomorphism from
`fanRing R i C` to the monoid algebra `R[N]` sending `z^p` to `z^p` if `i p ∈ σ` and to `0`
otherwise (its image is the monoid algebra of `σ ∩ N`), and an element killed by these
homomorphisms for all maximal cones of `C` is zero. The additive map `i` is arbitrary; a lattice
in `V` is the case of interest. -/
theorem exists_fanRing_projections (R : Type*) [CommRing R] {N V : Type*} [AddCommGroup N]
    [AddCommGroup V] [Module ℝ V] (i : N →+ V) (C : Set (PointedCone ℝ V)) (hC : C.Finite)
    (hface : ∀ σ ∈ C, ∀ τ ∈ C, (σ ⊓ τ).IsFaceOf σ) :
    ∃ π : C → (fanRing R i C →ₐ[R] AddMonoidAlgebra R N),
      (∀ (σ : C) (p : N), i p ∈ (σ : PointedCone ℝ V) →
        π σ (Ideal.Quotient.mk _ (X p)) = AddMonoidAlgebra.single p 1) ∧
      (∀ (σ : C) (p : N), i p ∉ (σ : PointedCone ℝ V) → π σ (Ideal.Quotient.mk _ (X p)) = 0) ∧
      ∀ x : fanRing R i C, (∀ σ : C, Maximal (· ∈ C) (σ : PointedCone ℝ V) → π σ x = 0) →
        x = 0 := by
  sorry

/-- An integer-valued function `φ` on the lattice `N` is a strictly convex integral piecewise
linear function on the family of cones `C` (README 3.4, in the form of Gross–Siebert, *Mirror
symmetry via logarithmic degeneration data I*, Definition 1.47): on each cone it agrees with an
additive map `N →+ ℤ`, and for every maximal cone `σ` and every additive `l` agreeing with `φ` on
`σ`, `φ > l` at the lattice points of the support outside `σ`. -/
def IsStrictlyConvexOnFan {N V : Type*} [AddCommGroup N] [AddCommGroup V] [Module ℝ V]
    (i : N →+ V) (C : Set (PointedCone ℝ V)) (φ : N → ℤ) : Prop :=
  (∀ σ ∈ C, ∃ l : N →+ ℤ, ∀ m : N, i m ∈ σ → φ m = l m) ∧
    ∀ σ, Maximal (· ∈ C) σ → ∀ l : N →+ ℤ, (∀ m : N, i m ∈ σ → φ m = l m) →
      ∀ m : N, (∃ τ ∈ C, i m ∈ τ) → i m ∉ σ → l m < φ m

/-! ## Layer 4: Maximally degenerate Calabi–Yau spaces and their smoothings -/

/-- The algebra `k[P_φ]` of the local model of README 4.4: the subalgebra of the monoid algebra
`k[N × ℤ]` generated by the monomials `z^(m, h)` of the lattice points `(m, h)` with `i m` in the
support of `C` and `h ≥ φ m`, the points on or above the graph of `φ`. -/
noncomputable def localModelAlgebra (k : Type*) [Field k] {N V : Type*} [AddCommGroup N]
    [AddCommGroup V] [Module ℝ V] (i : N →+ V) (C : Set (PointedCone ℝ V)) (φ : N → ℤ) :
    Subalgebra k (AddMonoidAlgebra k (N × ℤ)) :=
  Algebra.adjoin k ((fun x : N × ℤ ↦ AddMonoidAlgebra.single x (1 : k)) ''
    {x | (∃ σ ∈ C, i x.1 ∈ σ) ∧ φ x.1 ≤ x.2})

/-- The central fibre of the local model of a toric degeneration is the fan ring (README 4.4;
Gross–Siebert, *From real affine geometry to complex geometry*, the paragraph before
Construction 1.17; Chan–Leung–Ma, §2.4). Let `C` be a finite family of convex cones any two of
which meet in a face of each, with convex support, and `φ` a strictly convex integral piecewise
linear function on it. The homomorphism sending `z^(m, h)` to `z^m` when `h = φ m` and to `0` when
`h > φ m` is a surjection from `localModelAlgebra k i C φ` onto `fanRing k i C` whose kernel is
generated by `q = z^(0, 1)`. -/
theorem exists_localModel_centralFibre (k : Type*) [Field k] {N V : Type*} [AddCommGroup N]
    [AddCommGroup V] [Module ℝ V] (i : N →+ V) (C : Set (PointedCone ℝ V)) (hC : C.Finite)
    (hface : ∀ σ ∈ C, ∀ τ ∈ C, (σ ⊓ τ).IsFaceOf σ)
    (hconv : Convex ℝ (⋃ σ ∈ C, (σ : Set V))) (φ : N → ℤ) (hφ : IsStrictlyConvexOnFan i C φ)
    (q : localModelAlgebra k i C φ)
    (hq : (q : AddMonoidAlgebra k (N × ℤ)) = AddMonoidAlgebra.single ((0 : N), (1 : ℤ)) 1) :
    ∃ f : localModelAlgebra k i C φ →ₐ[k] fanRing k i C,
      Function.Surjective f ∧ RingHom.ker f.toRingHom = Ideal.span {q} ∧
      ∀ (x : localModelAlgebra k i C φ) (m : N) (h : ℤ),
        (x : AddMonoidAlgebra k (N × ℤ)) = AddMonoidAlgebra.single (m, h) 1 →
          f x = if h = φ m then Ideal.Quotient.mk _ (X m) else 0 := by
  sorry

end TauCetiRoadmap.ToricLogarithmicAndTropicalGeometryDictionary
