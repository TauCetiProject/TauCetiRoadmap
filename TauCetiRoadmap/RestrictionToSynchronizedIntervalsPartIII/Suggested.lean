module

import Mathlib.LinearAlgebra.FiniteDimensional.Defs

/-!
# Restriction to synchronized intervals, part III: target signatures

**This file is not the roadmap.** The roadmap is `README.md` in this folder. This file states,
against the pinned Mathlib and Tau Ceti, the roadmap's headline theorems that are statable there,
each with `sorry`. One headline is statable: the pencil inequality for linear maps of vector spaces
(README 0.20(b)), stated below in its two halves.

Not statable at the pins:

* the pencil inequality in a length category (README 1.4(c)): if `Y` is torsion-free for the
  moderate hyperintegers `Z_G`, `I` is a nonempty `G`-small internal type, `t : I → Z_G` is
  injective and `p i = A + t i • B` is a legal family of maps `X → Y`, then
  `(#I - 1) * rank A ≤ Σ i, rank (p i)` and the same for `B`. It lacks length categories at a
  scale with their objects, maps, ranks and hyperfinite products
  (HyperfiniteLengthCategoriesPartIII), internal types, legality, residue sums and `#I`
  (HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII), and the ring `Z_G` with its
  action on objects (VerticalFluxReduction).
* the pencil inequality in a strict calculus (README 0.20(a)): for matrices `A`, `B`, scalars
  `c i` whose differences act injectively on the module of points and subspaces `S`, `X`,
  `(N - 1) * rel (B S) X ≤ Σ i, rel ((A + c i • B) S) X` and the same for `A`. It lacks strict
  submodule calculi with their points and relative values (DimensionModulesAndDefinableSubspaces).
* the vanishing of readings (README 2.11): a runner into a torsion-free object that obeys the
  rules of reading at a depth `k` ready at `G` reads every hyperletter at depth `k` as the zero
  map. It lacks, besides the carriers of 1.4(c), hyperletters as internal versions of integer
  letters (HyperfiniteLengthCategories), testable types (HyperfiniteLengthCategoriesPartII) and
  the runners and scores of README 2.8.
* stability under every grid matrix (README 4.15(e)–(f)): on a torsion-free object with a legal
  action of the internal integer `I × I` matrices, a subobject stored by the `8 * (depth I + 1)`
  paddles and by every hyperinteger scalar is stored by every such matrix when `depth I` is ready
  at `G`. It lacks, besides the carriers of 2.11, internally finite index types and their internal
  integer matrices (HyperfiniteLengthCategories), the integer grid of a station
  (RestrictionSpacesOfStationsPartIII) and quotient objects with induced maps
  (HyperfiniteLengthCategoriesPartIII).
* the exact length of full cuts and the dial theorem (README 5.18(b) and (d)): for a marquee of
  plain plates under the section page and a full cut `U` of the unit section, the reach of `U` at
  every width `x` has dimension `res x * dim U` and reaches splice along `x + y ≈ w`; and `U` is
  full when the notch maps and the maps of the paddles pass the cue at `U` and the dial holds. It
  lacks plates, sections `V x`, widths, `Pass`, the section page and `restrict`
  (RestrictionSpacesOfStations and its Parts II and III), the canopy and the integer tables
  (InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII), and the
  marquees of README 5.16.

The layout identities of README 4.14(e) over a semiring are statable with Mathlib's
`PEquiv.toMatrix`, and the urn inequality of README 1.6(b) is statable over an ordered field; both
are elementary steps on the way to the headlines, not headline theorems, and stay targets of the
README.
-/

namespace TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIII

open Module

/-- **The pencil inequality for linear maps: the direction** (README 0.20(b)). For linear maps
`A B : V →ₗ[K] V'` of finite rank and pairwise distinct scalars `c 0, …, c (N - 1)`, the rank of
the direction `B` of the pencil `A + c i • B`, counted `N - 1` times, is at most the sum of the
ranks of its `N` members. For `N = 0` both sides are `0` (truncated subtraction). The finite rank
of `A` and `B` holds whenever `V` or `V'` is finite-dimensional; without it, `finrank` reads an
infinite rank as `0` and the inequality fails (`A = id` on an infinite-dimensional space, `B` of
rank one, `c = ![0, 1]`). -/
theorem pencil_rank_sum_direction {K V V' : Type*} [Field K] [AddCommGroup V] [Module K V]
    [AddCommGroup V'] [Module K V'] (A B : V →ₗ[K] V') [FiniteDimensional K (LinearMap.range A)]
    [FiniteDimensional K (LinearMap.range B)] {N : ℕ} (c : Fin N → K)
    (hc : Function.Injective c) :
    (N - 1) * finrank K (LinearMap.range B) ≤
      ∑ i, finrank K (LinearMap.range (A + c i • B)) := by
  sorry

/-- **The pencil inequality for linear maps: the offset** (README 0.20(b)). Under the hypotheses
of `pencil_rank_sum_direction`, the rank of the offset `A` of the pencil `A + c i • B`, counted
`N - 1` times, is at most the sum of the ranks of its `N` members. -/
theorem pencil_rank_sum_offset {K V V' : Type*} [Field K] [AddCommGroup V] [Module K V]
    [AddCommGroup V'] [Module K V'] (A B : V →ₗ[K] V') [FiniteDimensional K (LinearMap.range A)]
    [FiniteDimensional K (LinearMap.range B)] {N : ℕ} (c : Fin N → K)
    (hc : Function.Injective c) :
    (N - 1) * finrank K (LinearMap.range A) ≤
      ∑ i, finrank K (LinearMap.range (A + c i • B)) := by
  sorry

end TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartIII

