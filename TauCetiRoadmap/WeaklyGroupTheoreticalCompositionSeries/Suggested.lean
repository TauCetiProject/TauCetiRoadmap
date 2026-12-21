import TauCeti.GroupTheory.CompositionSeries.JordanHolder

/-!
# Composition-factor profiles for weakly group-theoretical fusion categories

These are suggested forms, never an exhaustive checklist of the roadmap.
README.md is the definitive specification.

The roadmap's categorical series carriers depend on the specified suppliers
for weakly group-theoretical categories, de-equivariantization, Morita centres
and normal tensor functors.  This file therefore does not replace those
carriers by an unconstrained categorical predicate.

It records the exact output type of the Jordan--Hölder theorem: a length and a
multiset of finite-group isomorphism classes, with multiplicity.  The carrier
is anchored to Tau Ceti's implemented group composition series and its
Jordan--Hölder theorem. The categorical composition-series factor profile
is to use this same output structure. These proved theorems are sanity
checks of that output shape and the native group specialization, not
categorical acceptance theorems.

At the pin, the headline contracts have these missing carriers:
* README §2.2: fusion categories, central composition series, Tannakian
  subcategories and their de-equivariantized braided-centre equivalences;
* README §2.3: categorical composition series and the solvability predicate;
* README §3.1: faithful extensions, coherent equivariantization actions and
  their categorical Morita comparison;
* README §3.3: Deligne products, Drinfeld centres and the required comparisons.

The full contracts, including the local extension-to-central-step bridge and
Hopf/bicrossed-product prerequisites, remain in README. No arbitrary relation
on groups or categorical placeholder predicate stands in for these carriers.
-/

namespace TauCetiRoadmap.WeaklyGroupTheoreticalCompositionSeries

noncomputable section

open TauCeti

/-- The choice-independent output of a categorical composition series.
The factors are group isomorphism classes, not group orders. -/
structure FactorProfile where
  length : ℕ
  factors : Multiset IsoClass
  card_factors : factors.card = length

namespace FactorProfile

/-- Output-shape sanity check: equal factor multisets force equal lengths. -/
theorem length_eq_of_factors_eq (P Q : FactorProfile)
    (h : P.factors = Q.factors) : P.length = Q.length := by
  calc
    P.length = P.factors.card := P.card_factors.symm
    _ = Q.factors.card := congrArg Multiset.card h
    _ = Q.length := Q.card_factors

/-- Output-shape sanity check: a factor profile is determined by its factor multiset. -/
@[ext]
theorem ext (P Q : FactorProfile) (h : P.factors = Q.factors) : P = Q := by
  cases P with
  | mk pLength pFactors pCard =>
    cases Q with
    | mk qLength qFactors qCard =>
      dsimp at h
      subst qFactors
      cases pCard
      cases qCard
      rfl

/-- The native factor profile of a finite group's composition series. -/
def ofGroupCompositionSeries {G : Type*} [Group G] [Finite G]
    (s : TauCeti.GroupCompositionSeries G) : FactorProfile where
  length := s.length
  factors := s.factors
  card_factors := s.card_factors

/-- Native-group sanity check: Tau Ceti's group Jordan--Hölder theorem makes the native profile
independent of the chosen group composition series. -/
theorem ofGroupCompositionSeries_eq {G : Type*} [Group G] [Finite G]
    (s t : TauCeti.GroupCompositionSeries G) :
    ofGroupCompositionSeries s = ofGroupCompositionSeries t := by
  apply ext
  exact s.factors_eq t

end FactorProfile

end

end TauCetiRoadmap.WeaklyGroupTheoreticalCompositionSeries
