module

import Mathlib.Analysis.Real.Hyperreal

/-!
# Obstruction to mixing, part III — recipes, the realisation and the veto: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, and states nothing else.

No headline of this roadmap is statable at the pins, so the file declares nothing. Every
headline speaks about the internal stock of a stage acting on an object of a length category at a
scale, and the carriers it is written in exist in neither the pinned Mathlib nor the pinned Tau
Ceti:

* the collection's universe: internal types and internal maps, transfer and the quotation `★`,
  internal predicates, internally finite types with their internal cardinality, the index `idx`,
  testable types and legality (HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.11);
* the relations `≼_g`, `≺_g` and `≤ₐ_g`, scales with their moderate and tiny elements, the residue
  field `R_G` with its residue map, small types, residue sums and telescoping, the scales `EjS_j`
  with the horizon, and internal permutations (HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6,
  2.7, 4.12, 4.13 and 5.14);
* signatures, length categories at a scale, objects with their subobject lattices and `dim`, maps
  with their images and kernels (HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9, 3.12 and
  3.13);
* stages with their constants and envelope, boards, steps, media, diamonds, cubes and the cube
  obstruction (ObstructionToMixing §§1.1, 2.8, 2.9, 2.12, 5.24, 5.26 and 5.27);
* environments, stocks and their fit, tables, signed cell tables, scalars, `Missing`, the square
  law and readiness (SimultaneousArithmeticRealization §§1.1 and 1.2), with the activation
  problems and matrix certificates readiness rests on (ActivationOfProjectedProductsPartII §4.14);
* actions of a stock on an object, the stock of a stage, node masks with their seats, the walk,
  stakes, switches and baskets (ObstructionToMixingPartII §§1.1, 2.8–2.10, 3.13–3.15 and
  4.16–4.18);
* clocks and fast clocks, nets, expansion, ports and the sampling property
  (SamplingFromExpandingNets §§1.1, 1.6 and 1.7).

Mathlib's `Hyperreal` is the ultrapower of `ℝ` along a hyperfilter on `ℕ`. It has no internal
types and no transfer for them, no scales, no residue fields at a scale and no length categories,
so it does not supply these carriers; encoding the collection's universe here would be the work of
the HyperfiniteLengthCategories roadmaps, not a few simple definitions.

The headline theorems, each not statable at the pins for the reason above:

* **The veto** (README 6.21): if the sampling property holds for every scale, signature, length
  category, clock and object, then for every hyperreal `L` with `0 < L`, `1 ≺_(Ej_4) L` and
  `log L ≺ n`, where `n = 2^bit` is the infinite power of two of README 6.20, some internal stock
  fitting the environment `env(L)` has the property that for every scale `G ≥ EjS_2`, every
  length category at `G`, every object `V` with `dim V = 1` and `ker(id + id) = ⊥` and every
  action of the stock on `V` whose gates at the tables ready at tolerance `1/L` are injective, the
  port of the clock of `G` fails on `V`; with the sampling property, which
  SamplingFromExpandingNetsPartII §4.19(b) proves, the goal holds. It lacks, besides the
  framework, the clock of a scale, ports and the sampling property.
* **The block** (README 6.19(f)): for a console on `V` over an internal stage and a track whose
  meter `c` is fast with the sampling property at `(c, V)`, the port at `(c, V)` fails. It lacks
  consoles (actions with injective ready gates), tracks, rigs and lasers, and cubes.
* **The lengths of seats** (README 4.13(c)–(d)): for an action of the internal stock of an
  internal stage on any object `V` whose ready gates are injective, the seats of every internal
  node mask `m` have dimension `dim V · res(★stake(m))`. It lacks the stock of a stage, node masks
  with their seats and stakes, baskets, actions and length categories.
* **Proportionality to internal size** (README 0.24): a bounded legal map from the internal
  subsets of an internally finite type `A` to `R_G`, additive on disjoint subsets and invariant
  under internal permutations of `A`, takes the value `res(|s|ₕ / |A|ₕ) · μ(A)` at every internal
  subset `s`. It lacks internal types, internal cardinality, internal permutations, legality and
  `R_G` with its residue map.

The calculus of phase shifts (README 1.1) and the Euclidean facts on bands (README 3.8(b)) could be
stated against Mathlib's `Fin`, `Int.negOnePow` and natural-number division, but they are
elementary steps of the routes, not headlines, and stay targets of the README.
-/

namespace TauCetiRoadmap.ObstructionToMixingPartIII

end TauCetiRoadmap.ObstructionToMixingPartIII
