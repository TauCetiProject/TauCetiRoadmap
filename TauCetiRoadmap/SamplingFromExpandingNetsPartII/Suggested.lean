module

import Mathlib.Analysis.Real.Hyperreal

/-!
# Sampling from expanding nets, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, and states nothing else.

No headline theorem of this roadmap is statable at the pins, so the file declares nothing. Each
headline is a statement about flags of objects of a length category at a scale, and none of the
carriers it is written in exists in the pinned Mathlib or the pinned Tau Ceti:

* the collection's universe: internal types and internal maps, transfer, internally finite types
  with their internal cardinality, testable types and legality
  (HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8 and 4.9–4.12);
* scales G, the comparison relations `≼_g`, `≺_g`, `≤ₐ_g`, the residue field `R_G` with its
  residue map, G-small types, internal laws, residue expectations, sums and averages
  (HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 and 4.10–4.13);
* signatures and length categories at a scale, their subobject lattices with `dim`, maps,
  kernels and images, hyperfinite products and joins (HyperfiniteLengthCategoriesPartIII §§1.2,
  2.4, 3.9, 3.12 and 4.15–4.17);
* flags with their sum, shifts, trace, moments, pairing and leakage
  (HyperfiniteLengthCategoriesPartIV §§1.1–1.4, 2.5–2.7 and 3.8–3.11), and the distance and
  midpoints of flags (HyperfiniteLengthCategoriesPartVI §§3.10, 4.11 and 4.13);
* clocks, beats, screens, rigs, lasers, plays, choirs, menus, nets, expansion, ports, gossip runs,
  held flags and the supply of expanding nets (SamplingFromExpandingNets §§1.1–1.7, 2.8–2.15,
  3.18 and 4.19–4.20).

Mathlib's `Hyperreal` is the ultrapower of `ℝ` along a hyperfilter on `ℕ`; it has no internal
types, no transfer for them, no scales and no residue fields at a scale, so it does not supply
these carriers, and encoding the collection's universe here would be the work of the
HyperfiniteLengthCategories roadmaps, not a few simple definitions.

The headline theorems, each not statable at the pins for the reason above:

* **The sampling theorem** (README 4.19(b)): for a fast clock, an object V with a port and
  `dim V ≼_d 1`, and short I, D, `2 ≤ P ≼_q 1`, a non-negligible `ε > 0` and a standard `a` with
  `[q^a]` small, one testable menu with `q^a` rows has, for every rig with a laser `(P, p, h)`,
  every `k` with `[k]` small and `k ≤ p·q^a`, every embedding `X^k → V` and every `b ≥ 0` with
  `res(q^a) ≤ b²`, a seed whose matrix has kernel of dimension at most
  `res(q^a)·h + b·dim X + ε`. It lacks, besides the framework, the rigs, lasers, choirs, menus,
  nets and ports of SamplingFromExpandingNets §§1.4–1.6.
* **The twist inequality** (README 1.5): the fill of a sum of taps at a flag returned along an
  opposite pair is at most, up to a negligible error, the mean fill of the frequency responses.
  It lacks flags, fills, beats and good data (SamplingFromExpandingNets §§1.3 and 4.20).
* **The one-row theorem** (README 2.12(c)). It lacks draws of plays, lasers and the supply of
  expanding nets (SamplingFromExpandingNets §§1.2, 1.4, 1.5 and 3.18).
* **The transfer theorem** (README 2.11(b)). It lacks gossip runs, mild nets and held flags
  (SamplingFromExpandingNets §§2.14 and 2.15), and the flags its elastic scores act on.
* **Marches and rows by induction** (README 3.17 and 4.18(c)), and **cash** (README 4.19(a)).
  They lack the columns `X^k` of an object, choirs (SamplingFromExpandingNets §1.5) and the
  decrement chain as an internal law at a scale.

The finite bound 3.13(b) on the decrement chain could be stated against Mathlib's probability mass
functions, but it is an elementary step of the routes, not a headline, and stays a target of the
README.
-/

namespace TauCetiRoadmap.SamplingFromExpandingNetsPartII

end TauCetiRoadmap.SamplingFromExpandingNetsPartII
