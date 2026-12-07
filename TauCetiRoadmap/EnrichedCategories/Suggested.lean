module

public import Mathlib

/-!
# Enriched categories: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It suggests a form for
`V`-adjunctions between `V`-functors (README §1.3.1) in terms of Mathlib's `EnrichedFunctor`.
-/

public section

namespace TauCetiRoadmap.EnrichedCategories

open CategoryTheory MonoidalCategory

universe w v u u'

variable (V : Type v) [Category.{w} V] [MonoidalCategory V] {C : Type u} [EnrichedCategory V C]
  {D : Type u'} [EnrichedCategory V D]

/-- A `V`-functor is `V`-fully faithful when its action on hom objects is an isomorphism. (README
§1.3.1; Kelly, §1.11.) -/
def IsEnrichedFullyFaithful (F : EnrichedFunctor V C D) : Prop :=
  ∀ X Y : C, IsIso (F.map X Y)

end TauCetiRoadmap.EnrichedCategories
