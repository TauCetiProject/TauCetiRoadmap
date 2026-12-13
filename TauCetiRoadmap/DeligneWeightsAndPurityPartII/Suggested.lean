module

import Mathlib

/-!
# Deligne weights and purity, part II: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned APIs. None of them is statable at the pins,
so the file declares nothing.

The equivariant Poincaré splitting (§4.4) is elementary linear algebra on free
carriers (perfect pairings and representations), not a headline about the
roadmap's objects; it is kept as a README target, and its geometric application
(§4.5) lacks the comparison map named below.

The following headlines are not statable at the pins:
* Detection on closed subgroups, transport, direct-summand purity, finite-extension
  invariance and good reduction (§§0.5–0.10) lack the canonical monodromy filtration,
  monodromy-grade purity and relative local monodromy datum interfaces.
* Deligne's cohomological equal-characteristic theorem and its global-function-field
  consequence (§§1.1–1.2) lack the normalized lisse cohomology representation and its
  monodromy-graded weight interface.
* The marked Galois equivalence of the Kummer tower (§2.4) lacks the completed Kummer
  tower as an object, the tilt of a perfectoid field as a normed field, the
  Fontaine–Wintenberger comparison of Galois groups and the local monodromy data it
  marks. The pinned `TauCeti.Perfectoid.IsPerfectoidField` and
  `TauCeti.Perfectoid.uniformTilt` supply the perfectoid-field predicate and the
  functorial tilt ring, not these. The perfectoidness and coordinate tilt of the
  completed tower (§2.1) and the Galois and Tate-coordinate comparisons (§§2.2–2.3) are
  preliminaries of §2.4, not headlines. Tilting transfer (§2.5) also lacks relative
  purity.
* Degreewise local constancy and punctured-disc Riemann existence (§§3.2–3.3) lack
  analytic étale sites, derived direct image, oc-quasi-constructibility and Kummer
  covers. Huber's characteristic-zero locally constant-sheaf neighbourhood theorem and
  Ito's all-invertible-order constant-coefficient theorem in either characteristic
  (§3.4), with its Galois-stable application (§3.6), lack analytic and pseudo-adic
  support cohomology, sliced nearby cycles over general bases, uniform annular direct
  images and their descent comparisons. The compact-support nearby-cycle stalk
  comparison of §3.4, and the adapted-open plurinodal refinement and smooth
  nonproper annular duality it consumes from ClassicalAdicEtaleCohomology, lack
  those same carriers and normalized trace maps.
  Cup compatibility (§3.5) uses native Ext functoriality, but its geometric
  application lacks those sites and the module-sheaf cohomology comparison.
* The tilted approximation (§4.1) lacks the toric models, open projection and tube
  interfaces. The multiplicative equivariant comparison (§4.2), its top-degree
  isomorphism (§4.3) and the geometric stable summand (§4.5) lack that actual
  comparison map, the normalized algebraic–adic cohomology comparisons and their
  Galois-equivariance, which GaloisActionOnEtaleCohomology supplies.
* Scholze's Theorem 9.6 and the projective-space/product complete-intersection
  corollaries (§§4.6–4.7) lack the fan-based toric scheme and embedding, set-theoretic
  complete-intersection and geometric weight–monodromy interfaces. The
  projective-space realization of the standard fan schemes (§4.7) lacks the fan
  scheme over a field, which ShimuraCompactifications supplies; Mathlib's `Proj`
  alone does not carry it.

Mathlib's scheme cohomology and absolute Galois group alone do not provide these
constructions or predicates. No abstract proposition is used in their place.
-/

namespace TauCetiRoadmap.DeligneWeightsAndPurityPartII

end TauCetiRoadmap.DeligneWeightsAndPurityPartII
