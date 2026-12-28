import Mathlib

/-!
# Hodge–Tate theory and canonical subgroups: headline signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`.

The finite flat conclusion of Fargues's uniform Hodge–Tate cokernel bound (§0.5) holds
at every prime p, p = 2 included, and the pinned Tau Ceti proves it as
`TauCeti.Bialgebra.smul_mem_span_cotangentMap_groupLike`, so it is not restated here.
For the coordinate Hopf algebra A of H, group-like elements are characters of H, hence
points of its Cartier dual, and their classes in the augmentation cotangent space are
the character differentials; every a ∈ O_C with ‖a‖ ^ (p − 1) ≤ ‖p‖, equivalently
v(a) ≥ 1/(p − 1) when v(p) = 1, multiplies that cotangent space into their span.

The p-divisible Hodge–Tate complex and exact sequences (§§0.5, 2.4–2.6) need
p-divisible groups, their Tate modules and character maps, absent from the pins.
Harder–Narasimhan existence (§0.19), canonical-subgroup existence and integral
estimates (§§3.6–3.10), and the period inclusions (§4.6) need the degree and Hasse
invariants, truncated Barsotti–Tate groups and their subgroup filtrations. The relative
comparison and open-tower period map (§§1.1–1.5, 2.10–2.13) additionally need
abelian schemes, Shimura towers, diamonds and period sheaves. The modified lattices
and AIP torsor comparison (§§5.4–5.12) need the geometric canonical subgroups and
formal moduli spaces. None of these objects is supplied by the pinned cotangent
or Grassmannian APIs.

The logarithmic boundary-extension and perfectoid-basis theorems (§§6.19–6.32),
primitive and Riemann–Hilbert comparisons (§§7.3, 7.20, 7.26–7.28), and finite-level
canonical flag and cyclotomic Levi comparison (§§7.30–8.1) need log adic spaces,
Kummer sites, local systems and structural period sheaves. These are roadmap
targets rather than pinned library objects, so their signatures are omitted.
-/

namespace TauCetiRoadmap.HodgeTateAndCanonicalSubgroups

end TauCetiRoadmap.HodgeTateAndCanonicalSubgroups
