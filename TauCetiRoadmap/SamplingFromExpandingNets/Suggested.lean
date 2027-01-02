module

import Mathlib.Analysis.Real.Hyperreal

/-!
# Sampling from expanding nets: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need.

The headline theorems are these three, and none of them is statable at the pins:

* *Supply* (README 3.18(e)): for a fast clock and an object `V` of a length category with
  `dim V ≼_d 1`, one port (an expanding net on `2^h` vertices with at most `h/2^40` seed bits)
  supplies, for every slim internal type, a site (an expanding net on a slim vertex type with tiny
  seeds) whose vertices map onto it by a balanced internal map.
* *Synchrony* (README 4.21): for beats `u`, `v` on objects `X`, `Z` of a length category, a legal
  family of maps `f_i : X → Z` locking them over a small type, an injective internal labelling
  `num` with values `≼_q 1` and a `u`-stable subobject `U` with `dim U ≼_d 1`, every
  `dim f_j(U)` is at most, up to an error `≺_d 1`, the residue average over `a, b ∈ [N]` of the
  dimensions of the images of `U` under the echoes `∑_i v(a num(i) + b num(i)²) ∘ f_i`.
* *The tile inequality* (README 3.16(d)): if the cloud net expands on `V` at an error scale `ω`,
  every legal family of flags within `[0, 1]` on the tile has variance at most `12` times the
  average price of the vertex net on the slices plus `4,000,000` times the edge energy of the tile
  move, up to an error `≺_ω 1`.

What each lacks is the same: the universe these statements live in. Their carriers are the
internal types, the horizon, testable types and legal families (planned in
HyperfiniteLengthCategories), the scales `G`, the residue field `G.R` with its residue averages
and the relations `≼_g`, `≤ₐ_g` (HyperfiniteLengthCategoriesPartII), length categories at `G`
with subobjects, dimension and hyperfinite products (HyperfiniteLengthCategoriesPartIII), flags
(HyperfiniteLengthCategoriesPartIV) and the distance and midpoints of flags
(HyperfiniteLengthCategoriesPartVI). Neither Mathlib nor Tau Ceti has this universe at the pins:
Mathlib's `Hyperreal`, the ultrapower of `ℝ` imported here, is the nearest object, and it has no
internal types, horizon, testable types, legal families, length categories or flags.
A clock, a beat, a net and its expansion, a port and a site are defined from these carriers, so
no definition of this roadmap is made here either. The classical forms of the two tools of
Layer 4, the transform with values in an abelian group and the rank bounds for convolutions with
linear-map coefficients, are statable and are stated in the `Suggested.lean` of
SamplingAndDiscreteFourierAnalysis, whose §§1.3 and 2.5 own them.
-/

namespace TauCetiRoadmap.SamplingFromExpandingNets

end TauCetiRoadmap.SamplingFromExpandingNets
