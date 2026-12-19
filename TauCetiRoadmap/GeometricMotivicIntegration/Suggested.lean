import Mathlib
import TauCeti.AlgebraicGeometry.Cohomology.Module.Base
import TauCeti.AlgebraicTopology.Singular.BettiNumber
import TauCeti.AlgebraicGeometry.LineBundle.Pullback
import TauCeti.AlgebraicGeometry.Modules.Differentials.Forms.Basic
import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic
import TauCeti.Topology.Algebra.PointTopology.Scheme.Functor
import TauCeti.Topology.Sheaves.Cohomology.Instances

/-!
# Geometric motivic integration: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here are the roadmap's headline theorems, stated against the pinned
Mathlib and Tau Ceti; discharging them finishes neither a layer nor the roadmap.

Stated here:

* Greenberg's theorem for `k⟦t⟧` over every field `k` (README §1.1): for a finite system of
  polynomials over `k⟦t⟧` there are `N ≥ 1`, `c ≥ 1` and `s` such that every approximate solution
  modulo `t^ν`, `ν ≥ N`, agrees modulo `t^(⌊ν/c⌋ − s)` with an exact solution;
* smooth projective varieties `IsSmoothProjectiveVariety`, as in EllipticSurfacesAndUniruledness
  §0.1 (README, Conventions); the sheaves of `p`-forms and the canonical sheaf are Tau Ceti's
  `differentialForms` and `Scheme.canonicalBundle`;
* birational morphisms `IsBirationalHom`, the Hodge numbers `hodgeNumber k X p q = h^q(X, Ω^p)`,
  the Betti numbers `bettiNumber X i` of the space of complex points of a scheme over `ℂ`, and
  K-equivalence `IsKEquivalent` of smooth projective varieties (README, Conventions, and §2.1);
* birational smooth projective varieties with trivial canonical sheaf are K-equivalent
  (README §2.1);
* the Hodge-number form of Kontsevich's theorem, in characteristic zero: K-equivalent smooth
  projective varieties have the same Hodge numbers, so birational smooth projective varieties
  with trivial canonical sheaf have the same Hodge numbers (README §2.4);
* its Betti-number form over `ℂ` (Batyrev): K-equivalent smooth projective complex varieties, in
  particular birational ones with trivial canonical sheaf, have the same Betti numbers
  (README §2.4).

The following are specified in the README only, since the pinned libraries have no carrier for
them: the relative Grothendieck rings `K₀(Var_S)`, `M_S`, their completion and the monodromic
rings (Layer 0; the scissor ring of MotivesAndAlgebraicCycles §4.20 has no carrier at the pins);
jet schemes and arc spaces of varieties (the carriers of JetSchemesAndArcSpaces §§4.1–4.4); hence
the motivic measure, the change of variables formula and Kontsevich's equality of classes
`[X] = [Y]` in the completed ring (Layers 1–2); the E-polynomial and the stringy invariants of
Batyrev (Layers 0 and 3), which need mixed Hodge structures on compactly supported cohomology;
the motivic zeta function, the motivic Milnor fibre, the Hodge spectrum and the statement of the
monodromy conjecture (Layer 4); and the p-adic comparison theorems (Layer 5), which need the
measures of LogicAndDefinabilityInNumberTheory §2.7.
-/

universe u

namespace TauCetiRoadmap.GeometricMotivicIntegration

open CategoryTheory AlgebraicGeometry TauCeti.AlgebraicGeometry

noncomputable section

/-! ## Layer 1: Greenberg's theorem -/

/-- **Greenberg's theorem** for the complete discrete valuation ring `k⟦t⟧`, over every field `k`
(README §1.1; Greenberg 1966, Theorem 1). For a finite system `F` of polynomials in `n` variables
over `k⟦t⟧` there are integers `N ≥ 1`, `c ≥ 1` and `s ≥ 0` such that for every `ν ≥ N` and every
`x ∈ k⟦t⟧ⁿ` with `F(x) ≡ 0 mod t^ν` there is `y ∈ k⟦t⟧ⁿ` with `F(y) = 0` and
`y ≡ x mod t^(⌊ν/c⌋ − s)`. Since `k⟦t⟧` is complete, Greenberg's separability hypothesis on the
completion of the fraction field is empty. -/
theorem greenberg (k : Type u) [Field k] {n : ℕ} {ι : Type u} [Finite ι]
    (F : ι → MvPolynomial (Fin n) (PowerSeries k)) :
    ∃ N c s : ℕ, 1 ≤ N ∧ 1 ≤ c ∧ ∀ ν, N ≤ ν → ∀ x : Fin n → PowerSeries k,
      (∀ i, PowerSeries.X ^ ν ∣ MvPolynomial.eval x (F i)) →
      ∃ y : Fin n → PowerSeries k, (∀ i, MvPolynomial.eval y (F i) = 0) ∧
        ∀ j, PowerSeries.X ^ (ν / c - s) ∣ y j - x j := by
  sorry

/-! ## Layer 2: K-equivalence and Kontsevich's theorem -/

variable (k : Type u) [Field k]

/-- A smooth projective variety of dimension `n` over `k`: smooth of relative dimension `n`,
projective and geometrically integral over `Spec k` (README, Conventions; the definition of
EllipticSurfacesAndUniruledness §0.1). -/
class IsSmoothProjectiveVariety (X : Scheme.{u}) [X.Over (Spec (.of k))] (n : ℕ) : Prop where
  smooth : SmoothOfRelativeDimension n (X ↘ Spec (.of k))
  projective : X.IsProjectiveOver k
  geometricallyIntegral : GeometricallyIntegral (X ↘ Spec (.of k))

/-- A morphism `p : Z ⟶ X` is birational if it restricts to an isomorphism between dense open
subschemes: there is a partial isomorphism `e : Z ⇢ X` whose underlying isomorphism is the
restriction of `p` (README, Conventions). -/
def IsBirationalHom {Z X : Scheme.{u}} (p : Z ⟶ X) : Prop :=
  ∃ e : Z.PartialIso X, e.iso.hom ≫ e.target.ι = e.source.ι ≫ p

/-- The Hodge number `h^(p,q)(X) = h^q(X, Ω^p_{X/k})`, with `Ω^p_{X/k}` Tau Ceti's sheaf of
`p`-forms (README, Conventions). -/
def hodgeNumber (X : Scheme.{u}) [X.Over (Spec (.of k))] (p q : ℕ) : ℕ :=
  Module.finrank k (Scheme.Modules.Cohomology (differentialForms k (X ↘ Spec (.of k)) p) q)

/-- The `i`-th Betti number of a scheme `X` over `ℂ`: Tau Ceti's Betti number
`TauCeti.bettiNumber ℚ`, the dimension over `ℚ` of the `i`-th rational singular homology, of the
space `X(ℂ)` of complex points with its classical topology; it is the Betti number of
MorseTheory §4.1 for that space and the field `ℚ` (README, Conventions). -/
def bettiNumber (X : Scheme.{0}) [X.Over (Spec (.of ℂ))] (i : ℕ) : ℕ :=
  TauCeti.bettiNumber ℚ
    (TauCeti.SchemePointTopology.complexPointsFunctor.obj (Over.mk (X ↘ Spec (.of ℂ)))) i

/-- Smooth projective varieties `X` and `Y` of dimension `n` over `k` are **K-equivalent** if
there are a smooth projective variety `Z` of dimension `n` and birational morphisms
`p : Z ⟶ X`, `q : Z ⟶ Y` over `k` with `p^*ω_X ≅ q^*ω_Y`, where `ω` is the canonical bundle of
`n`-forms (README §2.1). -/
def IsKEquivalent (X Y : Scheme.{u}) [X.Over (Spec (.of k))] [Y.Over (Spec (.of k))] (n : ℕ)
    [SmoothOfRelativeDimension n (X ↘ Spec (.of k))]
    [SmoothOfRelativeDimension n (Y ↘ Spec (.of k))] : Prop :=
  ∃ (Z : Scheme.{u}) (_ : Z.Over (Spec (.of k))) (p : Z ⟶ X) (q : Z ⟶ Y),
    IsSmoothProjectiveVariety k Z n ∧ p.IsOver (Spec (.of k)) ∧ q.IsOver (Spec (.of k)) ∧
    IsBirationalHom p ∧ IsBirationalHom q ∧
    Nonempty ((InvertibleSheaf.pullback p).obj (X.canonicalBundle k n) ≅
      (InvertibleSheaf.pullback q).obj (Y.canonicalBundle k n))

variable {k}

/-- Birational smooth projective varieties over a field of characteristic zero whose canonical
sheaves are trivial are K-equivalent: a resolution `Z` of the closure of the graph of the
birational map carries `p^*ω_X ≅ 𝒪_Z ≅ q^*ω_Y` (README §2.1). -/
theorem isKEquivalent_of_birationalOver [CharZero k] {X Y : Scheme.{u}} [X.Over (Spec (.of k))]
    [Y.Over (Spec (.of k))] {n : ℕ}
    [IsSmoothProjectiveVariety k X n] [IsSmoothProjectiveVariety k Y n]
    [SmoothOfRelativeDimension n (X ↘ Spec (.of k))]
    [SmoothOfRelativeDimension n (Y ↘ Spec (.of k))]
    (hXY : Scheme.BirationalOver (X ↘ Spec (.of k)) (Y ↘ Spec (.of k)))
    (hX : Nonempty (X.canonicalBundle k n ≅ InvertibleSheaf.trivial X))
    (hY : Nonempty (Y.canonicalBundle k n ≅ InvertibleSheaf.trivial Y)) :
    IsKEquivalent k X Y n := by
  sorry

/-- **Kontsevich's theorem**, Hodge-number form: K-equivalent smooth projective varieties over a
field of characteristic zero have the same Hodge numbers `h^(p,q)` (README §2.4; Batyrev,
*Stringy Hodge numbers*, Theorem 6.27 and Corollary 6.29, over `ℂ`; the reduction from `k` to
`ℂ` is README §2.4). -/
theorem hodgeNumber_eq_of_isKEquivalent [CharZero k] {X Y : Scheme.{u}} [X.Over (Spec (.of k))]
    [Y.Over (Spec (.of k))] {n : ℕ}
    [IsSmoothProjectiveVariety k X n] [IsSmoothProjectiveVariety k Y n]
    [SmoothOfRelativeDimension n (X ↘ Spec (.of k))]
    [SmoothOfRelativeDimension n (Y ↘ Spec (.of k))]
    (h : IsKEquivalent k X Y n) (p q : ℕ) :
    hodgeNumber k X p q = hodgeNumber k Y p q := by
  sorry

/-- **Kontsevich's theorem**: birational smooth projective varieties with trivial canonical
sheaf over a field of characteristic zero have the same Hodge numbers (README §2.4; Batyrev,
*Stringy Hodge numbers*, Corollary 6.29, over `ℂ`). -/
theorem hodgeNumber_eq_of_birationalOver [CharZero k] {X Y : Scheme.{u}} [X.Over (Spec (.of k))]
    [Y.Over (Spec (.of k))] {n : ℕ}
    [IsSmoothProjectiveVariety k X n] [IsSmoothProjectiveVariety k Y n]
    [SmoothOfRelativeDimension n (X ↘ Spec (.of k))]
    [SmoothOfRelativeDimension n (Y ↘ Spec (.of k))]
    (hXY : Scheme.BirationalOver (X ↘ Spec (.of k)) (Y ↘ Spec (.of k)))
    (hX : Nonempty (X.canonicalBundle k n ≅ InvertibleSheaf.trivial X))
    (hY : Nonempty (Y.canonicalBundle k n ≅ InvertibleSheaf.trivial Y)) (p q : ℕ) :
    hodgeNumber k X p q = hodgeNumber k Y p q :=
  hodgeNumber_eq_of_isKEquivalent (isKEquivalent_of_birationalOver (n := n) hXY hX hY) p q

/-- **Batyrev's theorem**, the Betti-number form of Kontsevich's theorem: K-equivalent smooth
projective complex varieties have the same Betti numbers (README §2.4; Batyrev, *Birational
Calabi–Yau n-folds have equal Betti numbers*, Theorem 4.2). -/
theorem bettiNumber_eq_of_isKEquivalent {X Y : Scheme.{0}} [X.Over (Spec (.of ℂ))]
    [Y.Over (Spec (.of ℂ))] {n : ℕ}
    [IsSmoothProjectiveVariety ℂ X n] [IsSmoothProjectiveVariety ℂ Y n]
    [SmoothOfRelativeDimension n (X ↘ Spec (.of ℂ))]
    [SmoothOfRelativeDimension n (Y ↘ Spec (.of ℂ))]
    (h : IsKEquivalent ℂ X Y n) (i : ℕ) :
    bettiNumber X i = bettiNumber Y i := by
  sorry

/-- **Batyrev's theorem**: birational smooth projective complex varieties with trivial canonical
sheaf have the same Betti numbers (README §2.4; Batyrev, *Birational Calabi–Yau n-folds have
equal Betti numbers*, Theorem 1.1). -/
theorem bettiNumber_eq_of_birationalOver {X Y : Scheme.{0}} [X.Over (Spec (.of ℂ))]
    [Y.Over (Spec (.of ℂ))] {n : ℕ}
    [IsSmoothProjectiveVariety ℂ X n] [IsSmoothProjectiveVariety ℂ Y n]
    [SmoothOfRelativeDimension n (X ↘ Spec (.of ℂ))]
    [SmoothOfRelativeDimension n (Y ↘ Spec (.of ℂ))]
    (hXY : Scheme.BirationalOver (X ↘ Spec (.of ℂ)) (Y ↘ Spec (.of ℂ)))
    (hX : Nonempty (X.canonicalBundle ℂ n ≅ InvertibleSheaf.trivial X))
    (hY : Nonempty (Y.canonicalBundle ℂ n ≅ InvertibleSheaf.trivial Y)) (i : ℕ) :
    bettiNumber X i = bettiNumber Y i :=
  bettiNumber_eq_of_isKEquivalent (isKEquivalent_of_birationalOver (n := n) hXY hX hY) i

end

end TauCetiRoadmap.GeometricMotivicIntegration
