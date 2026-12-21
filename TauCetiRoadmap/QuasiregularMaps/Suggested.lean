module

import Mathlib
import TauCeti.Analysis.Sobolev.WeakDeriv.Basic
import TauCeti.Analysis.Quasiregular.InnerOuter
import TauCeti.Analysis.Calculus.ACL.OfWeakDeriv

/-!
# Quasiregular maps: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the few definitions they need. The README carries every target, API list and Check.

The first two Euclidean results below are proved in Tau Ceti; only the last is stated here.

* the sharp comparison of inner and outer distortion, `K_I ≤ K_O^{n−1}` and `K_O ≤ K_I^{n−1}`
  (Martio–Rickman–Väisälä (2.25); README §3.2, Euclidean form), as
  `IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow` and
  `IsQuasiregularOn.of_det_le_mul_minimalStretch_pow`;
* a continuous map of a Euclidean domain is `ACL^p` if and only if it has a weak derivative that
  is locally `L^p`, and a weak derivative of a continuous map is, almost everywhere, its derivative
  along the coordinate lines (README §5.2), as `isACLpOn_iff_exists_hasWeakFDerivOn` and
  `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt`;
* the agreement of the Sobolev definition of a `K`-quasiregular map with Definition 2.20 of
  Martio–Rickman–Väisälä (README §5.3), as `isQuasiregularOn_iff_isACLpOn`.

Not statable at the pins. Each of the following is a statement about quasiregular maps between
oriented Riemannian manifolds, or into one, and needs the continuous Sobolev class
`W^{1,n}_loc(M, N)` of maps between manifolds with its weak differential `Df`, its operator norm
`‖Df‖` and its oriented Jacobian `J_f`. Neither Mathlib nor Tau Ceti has that class at the pins
(Tau Ceti's Sobolev spaces are Euclidean, and its manifold Sobolev inequality is for scalar
`C¹` functions); the README consumes it from SobolevMapsBetweenManifolds. The definitions these
statements are about, `K`-quasiregular maps between manifolds and their outer distortion
(README §2.1–§2.2) and quasiregularly elliptic manifolds (README §7.1), need the same class and
are not stated either.

* for `n ≥ 1` and every map `f : M → N`, `f` is `K`-quasiregular if and only if `1 ≤ K` and
  `K_O(f) ≤ K` (README §2.3);
* the comparison `K_I(f) ≤ K_O(f)^{n−1}`, `K_O(f) ≤ K_I(f)^{n−1}` for quasiregular maps
  between manifolds (README §3.2);
* a non-degenerate orientation-preserving simplicial map of `C¹`-triangulated manifolds with
  bounded simplexwise distortion is quasiregular, with its outer distortion computed simplex by
  simplex (README §6.4);
* quasiregular ellipticity of a closed connected orientable manifold is independent of the
  metric and of the orientation (README §7.2–§7.3);
* every closed orientable flat manifold is `1`-quasiregularly elliptic (README §7.6);
* a connected oriented Riemannian manifold that receives a non-degenerate orientation-preserving
  simplicial map from a flat torus is quasiregularly elliptic (README §7.7).
-/

noncomputable section

open MeasureTheory Module TopologicalSpace
open scoped ENNReal
open TauCeti

namespace TauCetiRoadmap.QuasiregularMaps


/- **Outer distortion bounds inner distortion** (MartioRickmanVaisala1969 (2.25),
second inequality, `K_I(f) ≤ K_O(f)^{n−1}`; README §3.2, Euclidean form). If `f` is
`K`-quasiregular on `Ω ⊆ E`, `n = dim E`, then for every weak derivative `Du` of `f` on `Ω`,
`det Du(x) ≤ K^{n−1} ℓ(Du(x))ⁿ` for almost every `x ∈ Ω`. -/
#check TauCeti.IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow

/- **Inner distortion bounds outer distortion** (MartioRickmanVaisala1969 (2.25),
first inequality, `K_O(f) ≤ K_I(f)^{n−1}`; README §3.2, Euclidean form). If `f` is quasiregular on
`Ω ⊆ E`, `n = dim E`, `1 ≤ K`, and some weak derivative `Du` of `f` on `Ω` satisfies the inner
inequality `det Du(x) ≤ K ℓ(Du(x))ⁿ` almost everywhere on `Ω`, then `f` is
`K^{n−1}`-quasiregular on `Ω`. The quasiregularity of `f` is needed: the projection
`(x₁, …, xₙ) ↦ (x₁, …, x_{n−1}, 0)` satisfies the inner inequality with `K = 1` and is not
quasiregular (MartioRickmanVaisala1969 2.20, p. 14). -/
#check TauCeti.IsQuasiregularOn.of_det_le_mul_minimalStretch_pow

/-! ## Layer 5: `ACL^p` maps and the classical definition -/

/- **`ACL^p` maps are the continuous Sobolev maps** (Vaisala1971 Ch. 3; Rickman1993 Ch. I;
README §5.2). For `1 ≤ p ≤ ∞`, an open `Ω ⊆ ℝⁿ`, a finite-dimensional real normed space `F` and
`u` continuous on `Ω`: `u` is `ACL^p` on `Ω` if and only if `u` has a weak derivative `Du` on `Ω`
that lies in `L^p` on every compact subset of `Ω`. -/
#check TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn

/- **The weak derivative of a continuous map is its derivative along coordinate lines**
(Vaisala1971 Ch. 3; Rickman1993 Ch. I; README §5.2). If `u` is continuous on the open set
`Ω ⊆ ℝⁿ`, with finite-dimensional real normed target `F`, and `Du` is a weak derivative of `u`
on `Ω`, then for almost every `x ∈ Ω` and every
coordinate `i` the partial derivative `∂ᵢu(x)` exists and equals `Du(x) eᵢ`. In particular `Du`
agrees almost everywhere on `Ω` with the formal derivative `formalDeriv u`. -/
#check TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt

/-- **Agreement with Martio–Rickman–Väisälä** (MartioRickmanVaisala1969 Definition 2.20 and
(2.21); README §5.3). For an open `G ⊆ ℝⁿ`, `f : ℝⁿ → ℝⁿ` and `1 ≤ K`, `f` is
`K`-quasiregular on `G` in the Sobolev sense if and only if `f` is `ACLⁿ` on `G` and its formal
derivative satisfies `‖f'(x)‖ⁿ ≤ K · det f'(x)` for almost every `x ∈ G`. -/
theorem isQuasiregularOn_iff_isACLpOn {n : ℕ} {K : ℝ} (hK : 1 ≤ K)
    {G : Opens (EuclideanSpace ℝ (Fin n))} {f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)} :
    IsQuasiregularOn K G f ↔
      TauCeti.IsACLpOn f n G ∧
        ∀ᵐ x ∂volume.restrict (G : Set (EuclideanSpace ℝ (Fin n))),
          ‖formalDeriv f x‖ ^ n ≤
            K * LinearMap.det (formalDeriv f x : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] _) := by
  sorry

end TauCetiRoadmap.QuasiregularMaps
