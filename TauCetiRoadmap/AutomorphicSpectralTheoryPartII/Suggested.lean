module

public import Mathlib

/-!
# Automorphic spectral theory, Part II: target signatures

The roadmap is README.md; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned APIs.

The pinned Tau Ceti proves the three analytic headlines of Layer 0, so they are not
restated here; README §§0.1–0.3 name the declarations on their *In Tau Ceti:* lines:
* the finite-rank canonical product, entire with exactly the prescribed simple zeros
  and growth of order at most p+1 (README §0.2):
  `Set.HasRankBound.tendstoLocallyUniformly_partialCanonicalProduct`,
  `Set.HasRankBound.differentiable_canonicalProduct`,
  `Set.HasRankBound.canonicalProduct_eq_zero_iff`,
  `Set.HasRankBound.deriv_canonicalProduct_ne_zero` and
  `Set.HasRankBound.norm_canonicalProduct_le_exp`;
* interpolation of a polynomial pullback of a finite-order zero set with rapid
  vertical decay (README §0.3):
  `TauCeti.exists_differentiable_hasRapidVerticalDecay_eq_zero_iff_of_norm_le`;
* interpolation on an affine lattice with complex-linearly independent generators
  outside a finite set (README §0.3):
  `LinearIndependent.exists_hasRapidVerticalDecay_affine_lattice_interpolation`.

No other headline is statable at the pins, so the file states none. Headlines not
statable at the pins, with their missing carriers:
* Sharp Weyl-invariant interpolation: root-datum real-form strips and symbol algebras.
* Delorme's rapid-symbol multipliers, real reductive Schwartz multipliers, rapid
  estimates and finite K-type detection: the reductive-group Schwartz algebra and
  Casselman–Wallach representations.
* Weighted Sobolev evaluation and nuclear maps on seminorm completions: smooth
  weighted adelic quotient representations and their Banach seminorm completions.
* Nuclear Schwartz tensors and weighted constant-term decomposition: quotient Schwartz
  spaces, completed projective tensors and their constant-term maps.
* Relative-character convergence and Arthur's factorized formula: smooth automorphic
  induced representations with their topological tensor products.
* Support projections and summability: weighted cuspidal-support spaces.
* Regular constant-term boundedness and holomorphy: regular cuspidal data and Levi spaces.
* Lapid's hereditary property (HP) for products of general linear groups and Lapid
  inversion under (HP): global normalizing factors, normalized intertwiners and
  Schwartz-valued Eisenstein wave packets.
* Schwartz kernels, uniform component bounds and grouped expansion: adelic quotient
  kernels and Eisenstein inducing spaces.
* Polynomial discrete-spectrum counting and finite typical data: the discrete
  automorphic spectrum, its levels and derived Casimir parameters.
* Archimedean annihilators and finite surviving components: induced spectral families
  and their Schwartz multiplier action.
* Mixed separation and normalized global isolation: mixed Hecke/Schwartz multipliers
  and the automorphic cuspidal-support Hilbert decomposition.
* Non-CAP isolation and admissible-representation preservation: CAP occurrence and
  central-character automorphic Hilbert representations.
* One GL_n cuspidal-support component: normalized adelic induction and its support blocks.
* Refined discrete-data decomposition and isolation: the Langlands discrete-data
  Hilbert decomposition and its character equations.
-/

namespace TauCetiRoadmap.AutomorphicSpectralTheoryPartII

end TauCetiRoadmap.AutomorphicSpectralTheoryPartII
