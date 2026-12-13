import Mathlib.Algebra.Module.Torsion.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Quotient.Basic
import TauCeti.LinearAlgebra.IntegralLattice.Unimodular

/-!
# Log Calabi–Yau pairs: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, with proofs left as `sorry`.

Stated here: the lattice conclusions of README §8.3, for classes `D_i` (`i ∈ ℤ/n`) in a unimodular
integral lattice with `D_i · D_j = −2[i = j] + [j = i + 1] + [j = i − 1]` and primitive sum `δ`.

The other headline statements require interfaces beyond those in the pinned libraries, and are
stated in the README only.

* Independence of logarithmic forms (README §1.4) requires the sheaf `Ω^p_X(log D)` for a normal
  crossing divisor that need not be strict, with its restriction to `X ∖ D` (README §§1.1–1.2).
  Tau Ceti supplies the local chart and ordinary relative differentials.
* Crepant invariance of tropicalisation (README §3.4) requires the integral cone complex `Σ(D)`
  of branches of README §3.1, and the crepant birational maps of README §2.4.
* The toric model, lattice and Torelli assertions (README §§6.5, 7.2, 7.7) require oriented cycle
  pairs (README §6.1), their toric models and their period homomorphisms (README §7.3). The
  integral lattice alone does not record these geometric data.
* The classification over a base (README §§10.1–10.2) requires the family of plane-marked
  blow-ups with fixed genus-one boundary, its base change and its full restriction.
-/

open TauCeti
open scoped BigOperators

namespace TauCetiRoadmap.LogCalabiYauPairs

/-- The lattice conclusions of README §8.3. Let `L` be a unimodular integral lattice, `n ≥ 1`, and
`D_i ∈ L` (`i ∈ ℤ/n`) with `D_i · D_j = −2[i = j] + [j = i + 1] + [j = i − 1]`, whose sum
`δ = ∑ D_i` is primitive in `L`. Then the `D_i` are linearly independent over `ℤ`, and the square
of the order `s` of the torsion subgroup of `L/M`, `M = ∑ ℤD_i`, divides `n`. Here `s` is the
index of `M/ℤδ` in its saturation in `δ^⊥/ℤδ`, since the saturation of `M` in `L` lies in
`δ^⊥` and contains `ℤδ`.

The unimodularity `hL` is the standing hypothesis of README §8.3; these two conclusions do not
need it, only that the form is integral on `L` and that `δ` is primitive. A relation
`∑ c_i D_i = 0` puts `(c_i)` in the kernel of the Gram matrix of the `D_i`, which is minus the
Laplacian of the cycle graph on `ℤ/n` and so has kernel `ℚ(1, …, 1)`: the relation reads `cδ = 0`,
with `δ ≠ 0`. The saturation of `M` meets `ℚδ` in `ℤδ`, so modulo `ℤδ` it is an integral
overlattice of `M/ℤδ` of index `s`, and `M/ℤδ` has determinant `±n`. -/
theorem cycle_classes_independent_and_saturation_index_sq_dvd
    {V : Type*} [AddCommGroup V] [Module ℚ V]
    (L : IntegralLattice V) (hL : L.IsUnimodular)
    (n : ℕ) [NeZero n] (D : ZMod n → L)
    (hD : ∀ i j, L (D i) (D j) = (-2 : ℚ) * (if i = j then 1 else 0)
      + (if j = i + 1 then 1 else 0) + (if j = i - 1 then 1 else 0))
    (hprim : ∀ (k : ℤ) (y : L), (∑ i, D i) = k • y → IsUnit k) :
    let M := Submodule.span ℤ (Set.range D)
    let s := Nat.card (Submodule.torsion ℤ (L ⧸ M))
    LinearIndependent ℤ D ∧ s ^ 2 ∣ n := by
  sorry

end TauCetiRoadmap.LogCalabiYauPairs
