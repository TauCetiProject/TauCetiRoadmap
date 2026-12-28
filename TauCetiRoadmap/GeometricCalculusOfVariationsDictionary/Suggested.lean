module

public import Mathlib.Analysis.Asymptotics.Defs
public import Mathlib.Analysis.Calculus.ContDiff.Defs
public import Mathlib.Analysis.Calculus.FDeriv.Basic
public import Mathlib.Analysis.Convex.Function
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Data.Multiset.Sort
public import Mathlib.Data.Sym.Basic
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.Order.LiminfLimsup
public import Mathlib.Topology.EMetricSpace.Lipschitz
public import TauCeti.Analysis.Sobolev.W1p.Basic

/-!
# Geometric calculus of variations, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need, each with a real body.

The headline theorems stated here are:

* README 1.1: listing the values of a `Q`-point of `ℝ` in increasing order is an isometry of
  `A_Q(ℝ)`, with Almgren's metric, into `ℝ^Q`;
* README 1.3: Lipschitz maps from a subset of `ℝ^m` to `A_Q(ℝⁿ)` extend to `ℝ^m` with their
  Lipschitz constant multiplied by a constant depending only on `m` and `Q` (De Lellis–Spadaro,
  Theorem 1.7);
* README 1.6: Rademacher's theorem for `Q`-valued maps (De Lellis–Spadaro, Theorem 1.13);
* README 2.1: on a bounded open set, a map into `A_Q(ℝ)` is in `W^{1,2}` exactly when its ordered
  values are, and its Dirichlet energy is then the sum of theirs;
* README 5.6: for a convex Carathéodory integrand the integral functional is at most its
  Lebesgue–Serrin–Marcellini relaxation, so the Lavrentiev gap is nonnegative;
* README 6.2: the first inner variation of `∫ F(Du)` at a Lipschitz map is `-∫ T : Dξ` for the
  energy–momentum tensor `T`, and the half-space function `λ xₙ⁺` is stationary for the
  Alt–Caffarelli energy exactly when `λ = Q`.

The headline theorems not statable at the pins are:

* README 3.3, the boundary double cover: on a closed connected Riemannian `(n + 1)`-manifold the
  boundary map from mod-2 integral `(n + 1)`-currents to mod-2 `n`-boundaries, with the flat
  topologies, is a two-sheeted covering map with fibres `{U, U + [[M]]}`. It lacks integral
  currents modulo 2 on a manifold with their flat metric: Tau Ceti has real currents on a manifold
  and their mass, and integer-rectifiable and integral currents only on open subsets of a
  finite-dimensional real inner product space, and neither library has flat chains modulo `p`;
* README 3.5, the volume spectrum: `ω_k(M)` is nondecreasing in `k`, scales as `cⁿ` when the
  metric is scaled by `c²`, and `ω₁(S^{n+1}) ≤ |Sⁿ|`. It lacks the same carriers, and the
  cohomological sweepouts of README 3.4 are defined through the class of that double cover;
* README 1.8, the area formula and the boundary of the graph current of a Lipschitz `Q`-valued
  map (De Lellis–Spadaro 2015, Corollary 1.11 and Theorem 2.1). It lacks the graph current as a
  defined object: the locally finite sum, over a decomposition of the domain into bounded
  measurable pieces on which the map splits into Lipschitz branches, of the currents of the
  branches, with its independence of the decomposition. Each term is available: Tau Ceti's
  `Distribution.exists_isIntegerRectifiable_of_bilipschitz` gives the integer-rectifiable current
  of a map Lipschitz on `ℝ^m` and antilipschitz on a measurable set of finite volume, as a graph
  map is, acting by the pullback integral over that set; `Distribution.lipschitzPushforward` is
  defined for normal currents with compact support only.

The definitions are those these statements mention: the `Q`-point of a tuple, Almgren's metric
`G` and the ordered values of a `Q`-point of `ℝ` (README 1.1); strong differentiability of a
`Q`-valued map (README 1.6); admissible derivative bounds, the class `W^{1,p}(U, A_Q)` and the
Dirichlet energy (README 2.1); the integral functional of a real Sobolev function (README 5.1) and
its relaxation (README 5.5); and the Alt–Caffarelli energy (README 6.1).
-/

@[expose] public section

namespace TauCetiRoadmap.GeometricCalculusOfVariationsDictionary

open MeasureTheory Filter TopologicalSpace TauCeti
open scoped NNReal ENNReal Topology InnerProductSpace ContDiff

noncomputable section

/-! ## Layer 1: Q-points and Q-valued maps -/

/-- 1.1 The `Q`-point `∑ᵢ [[v i]]` of a `Q`-tuple `v` of points of `H`: the multiset of its
entries, an element of Mathlib's symmetric power `Sym H Q`. -/
def qPoint {H : Type*} {Q : ℕ} (v : Fin Q → H) : Sym H Q :=
  Sym.ofVector (List.Vector.ofFn v)

/-- 1.1 Almgren's metric `G` on `Q`-points of a normed additive group `H`: the least
`ℓ²`-distance `(∑ᵢ ‖vᵢ - wᵢ‖²)^(1/2)` between tuples `v` and `w` representing `T` and `S`
(De Lellis–Spadaro 2011, Definition 0.2). The infimum runs over two nonempty index types and is
a minimum, every representative of `S` being a permutation of a fixed one. -/
def qDist {H : Type*} [NormedAddCommGroup H] {Q : ℕ} (T S : Sym H Q) : ℝ :=
  ⨅ (v : {v : Fin Q → H // qPoint v = T}) (w : {w : Fin Q → H // qPoint w = S}),
    √(∑ i, ‖v.1 i - w.1 i‖ ^ 2)

/-- 1.1 The values of a `Q`-point of `ℝ` listed in increasing order. -/
def sortedValues {Q : ℕ} (T : Sym ℝ Q) (i : Fin Q) : ℝ :=
  ((T : Multiset ℝ).sort (· ≤ ·)).get
    ⟨i, by rw [Multiset.length_sort, Sym.card_coe]; exact i.2⟩

/-- 1.1 **`Q`-points on the line.** Listing the values in increasing order is an isometry of
`A_Q(ℝ)` with Almgren's metric into `ℝ^Q` with the Euclidean distance: `G(T, S)` is the Euclidean
distance of the ordered value vectors, the monotone matching being optimal
(Minter–Wickramasekera 2024, Section 1.4). -/
theorem qDist_eq_dist_sortedValues {Q : ℕ} (T S : Sym ℝ Q) :
    qDist T S = dist (WithLp.toLp 2 (sortedValues T)) (WithLp.toLp 2 (sortedValues S)) := by
  sorry

/-- 1.3 **Lipschitz extension of `Q`-valued maps.** For every `m` and `Q` there is a constant
`C`, independent of `n`, such that every map `f` from a set `B ⊆ ℝ^m` to `A_Q(ℝⁿ)` that is
`K`-Lipschitz for `G` on `B` agrees on `B` with a `C K`-Lipschitz map `g` on all of `ℝ^m`; when
`B` is nonempty, `g` moreover satisfies `sup G(g, Q[[P]]) ≤ C sup_B G(f, Q[[P]])` for every
`P ∈ ℝⁿ` (De Lellis–Spadaro 2011, Theorem 1.7). -/
theorem exists_qLipschitz_extension (m Q : ℕ) :
    ∃ C : ℝ, ∀ (n : ℕ) (B : Set (EuclideanSpace ℝ (Fin m)))
      (f : EuclideanSpace ℝ (Fin m) → Sym (EuclideanSpace ℝ (Fin n)) Q) (K : ℝ≥0),
      (∀ x ∈ B, ∀ y ∈ B, qDist (f x) (f y) ≤ K * dist x y) →
      ∃ g : EuclideanSpace ℝ (Fin m) → Sym (EuclideanSpace ℝ (Fin n)) Q, Set.EqOn g f B ∧
        (∀ x y, qDist (g x) (g y) ≤ C * K * dist x y) ∧
        (B.Nonempty → ∀ (P : EuclideanSpace ℝ (Fin n)) (M : ℝ),
          (∀ x ∈ B, qDist (f x) (Sym.replicate Q P) ≤ M) →
            ∀ x, qDist (g x) (Sym.replicate Q P) ≤ C * M) := by
  sorry

/-- 1.6 A map `u : E → A_Q(H)` is *strongly differentiable* at `x` (De Lellis–Spadaro's
"differentiable", their Definition 1.9; Almgren's "strongly affine approximable") if, for some
ordering `u x = ∑ⱼ [[vⱼ]]` of its values and linear maps `Lⱼ` with `Lᵢ = Lⱼ` whenever
`vᵢ = vⱼ`, `G(u (x + h), ∑ⱼ [[vⱼ + Lⱼ h]]) = o(|h|)` as `h → 0`. -/
def IsQStronglyDifferentiableAt {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup H] [NormedSpace ℝ H] {Q : ℕ} (u : E → Sym H Q) (x : E) : Prop :=
  ∃ (v : Fin Q → H) (L : Fin Q → E →L[ℝ] H), qPoint v = u x ∧ (∀ i j, v i = v j → L i = L j) ∧
    (fun h => qDist (u (x + h)) (qPoint fun j => v j + L j h)) =o[𝓝 0] fun h => h

/-- 1.6 **Rademacher's theorem for `Q`-valued maps.** A map from an open `Ω ⊆ ℝ^m` to `A_Q(ℝⁿ)`
that is Lipschitz for `G` on `Ω` is strongly differentiable at almost every point of `Ω`
(De Lellis–Spadaro 2011, Theorem 1.13). -/
theorem ae_isQStronglyDifferentiableAt {m n Q : ℕ} {Ω : Set (EuclideanSpace ℝ (Fin m))}
    (hΩ : IsOpen Ω) {u : EuclideanSpace ℝ (Fin m) → Sym (EuclideanSpace ℝ (Fin n)) Q} {K : ℝ≥0}
    (hu : ∀ x ∈ Ω, ∀ y ∈ Ω, qDist (u x) (u y) ≤ K * dist x y) :
    ∀ᵐ x, x ∈ Ω → IsQStronglyDifferentiableAt u x := by
  sorry

/-! ## Layer 2: Q-valued Sobolev maps, Dir-minimizers and the frequency function -/

/-- 2.1 `ψ = (ψ₁, …, ψ_m)` bounds the partial derivatives of `u : U → A_Q(H)` in `Lᵖ`: each `ψⱼ`
is in `Lᵖ(U)`, and for every `T ∈ A_Q(H)` the function `x ↦ G(u x, T)` is (almost everywhere) an
element of `W^{1,p}(U)` whose `j`-th weak partial derivative is at most `ψⱼ` in absolute value
almost everywhere (De Lellis–Spadaro 2011, Definition 0.5). -/
def IsQSobolevBound {m : ℕ} {H : Type*} [NormedAddCommGroup H] {Q : ℕ} (p : ℝ≥0∞) [Fact (1 ≤ p)]
    (U : Opens (EuclideanSpace ℝ (Fin m))) (u : EuclideanSpace ℝ (Fin m) → Sym H Q)
    (ψ : Fin m → EuclideanSpace ℝ (Fin m) → ℝ) : Prop :=
  (∀ j, MemLp (ψ j) p (volume.restrict (U : Set (EuclideanSpace ℝ (Fin m))))) ∧
    ∀ T : Sym H Q, ∃ f : W1p volume U p,
      (W1p.value f : EuclideanSpace ℝ (Fin m) → ℝ) =ᵐ[volume.restrict (U : Set _)]
          (fun x => qDist (u x) T) ∧
        ∀ j, ∀ᵐ x ∂volume.restrict (U : Set (EuclideanSpace ℝ (Fin m))),
          |⟪EuclideanSpace.single j (1 : ℝ), W1p.gradient f x⟫_ℝ| ≤ ψ j x

/-- 2.1 The Sobolev class `W^{1,p}(U, A_Q(H))`: maps admitting `Lᵖ` bounds for their partial
derivatives in the sense of `IsQSobolevBound`. -/
def MemQW1p {m : ℕ} {H : Type*} [NormedAddCommGroup H] {Q : ℕ} (p : ℝ≥0∞) [Fact (1 ≤ p)]
    (U : Opens (EuclideanSpace ℝ (Fin m))) (u : EuclideanSpace ℝ (Fin m) → Sym H Q) : Prop :=
  ∃ ψ, IsQSobolevBound p U u ψ

/-- 2.1 The Dirichlet energy `Dir(u, U) = ∫_U ∑ⱼ |∂ⱼ u|²`, written as the infimum over the
admissible bounds `ψ` (for `p = 2`) of `∫_U ∑ⱼ ψⱼ²`; the least bound `|∂ⱼ u|` exists
(De Lellis–Spadaro 2011, Proposition 4.2), so the infimum is attained there, and it is `∞` when
`u ∉ W^{1,2}(U, A_Q)` (De Lellis–Spadaro 2011, Definition 0.6). -/
def qDirichletEnergy {m : ℕ} {H : Type*} [NormedAddCommGroup H] {Q : ℕ}
    (U : Opens (EuclideanSpace ℝ (Fin m))) (u : EuclideanSpace ℝ (Fin m) → Sym H Q) : ℝ≥0∞ :=
  ⨅ (ψ : Fin m → EuclideanSpace ℝ (Fin m) → ℝ) (_ : IsQSobolevBound 2 U u ψ),
    ∫⁻ x in (U : Set (EuclideanSpace ℝ (Fin m))), ∑ j, ENNReal.ofReal (ψ j x ^ 2)

/-- 2.1 **Real `Q`-valued Sobolev maps.** On a bounded open `U ⊆ ℝ^m`, a map `u` into `A_Q(ℝ)`
is in `W^{1,2}(U, A_Q(ℝ))` exactly when its ordered values `a₁ ≤ ⋯ ≤ a_Q` are in `W^{1,2}(U)`. -/
theorem memQW1p_two_iff_sortedValues {m Q : ℕ} {U : Opens (EuclideanSpace ℝ (Fin m))}
    (hU : Bornology.IsBounded (U : Set (EuclideanSpace ℝ (Fin m))))
    (u : EuclideanSpace ℝ (Fin m) → Sym ℝ Q) :
    MemQW1p 2 U u ↔ ∀ i : Fin Q, ∃ f : W1p volume U 2,
      (W1p.value f : EuclideanSpace ℝ (Fin m) → ℝ) =ᵐ[volume.restrict (U : Set _)]
        fun x => sortedValues (u x) i := by
  sorry

/-- 2.1 **The Dirichlet energy of a real `Q`-valued map.** On a bounded open `U ⊆ ℝ^m`, if the
ordered values of `u : U → A_Q(ℝ)` are (almost everywhere) the functions `fᵢ ∈ W^{1,2}(U)`, then
`Dir(u, U) = ∑ᵢ ∫_U |∇fᵢ|²`. -/
theorem qDirichletEnergy_eq_sum_of_sortedValues {m Q : ℕ} {U : Opens (EuclideanSpace ℝ (Fin m))}
    (hU : Bornology.IsBounded (U : Set (EuclideanSpace ℝ (Fin m))))
    (u : EuclideanSpace ℝ (Fin m) → Sym ℝ Q) (f : Fin Q → W1p volume U 2)
    (hf : ∀ i, (W1p.value (f i) : EuclideanSpace ℝ (Fin m) → ℝ) =ᵐ[volume.restrict (U : Set _)]
      fun x => sortedValues (u x) i) :
    qDirichletEnergy U u =
      ∑ i, ∫⁻ x in (U : Set (EuclideanSpace ℝ (Fin m))),
        ENNReal.ofReal (‖W1p.gradient (f i) x‖ ^ 2) := by
  sorry

/-! ## Layer 5: Integral functionals with nonstandard growth -/

/-- 5.1 The integral functional `ℱ(w, U) = ∫_U F(x, ∇w(x)) dx ∈ [0, ∞]` of a real-valued
`w ∈ W^{1,p}(U)` and an integrand `F(x, z)`, a lower Lebesgue integral (De Filippis–Mingione
2025, (1.10)). -/
def integralFunctional {n : ℕ} {p : ℝ≥0∞} [Fact (1 ≤ p)]
    (F : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℝ)
    (U : Opens (EuclideanSpace ℝ (Fin n))) (w : W1p volume U p) : ℝ≥0∞ :=
  ∫⁻ x in (U : Set (EuclideanSpace ℝ (Fin n))), ENNReal.ofReal (F x (W1p.gradient w x))

/-- 5.5 The Lebesgue–Serrin–Marcellini relaxation
`ℱ̄(w, U) = inf {liminf ℱ(wⱼ, U) : wⱼ ∈ W^{1,q}(U), wⱼ ⇀ w weakly in W^{1,p}(U)}`, the infimum of
the empty set being `∞` (De Filippis–Mingione 2025, Definition 2, (1.14)). A sequence of
`W^{1,p}(U)` lies in `W^{1,q}(U)` when its values and weak gradients are in `L^q(U)`, and weak
convergence is convergence against every continuous linear functional on `W^{1,p}(U)`. -/
def relaxedFunctional {n : ℕ} {p : ℝ≥0∞} [Fact (1 ≤ p)] (q : ℝ≥0∞)
    (F : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℝ)
    (U : Opens (EuclideanSpace ℝ (Fin n))) (w : W1p volume U p) : ℝ≥0∞ :=
  ⨅ (v : ℕ → W1p volume U p)
    (_ : ∀ j, MemLp (W1p.value (v j)) q (volume.restrict (U : Set (EuclideanSpace ℝ (Fin n)))) ∧
      MemLp (W1p.gradient (v j)) q (volume.restrict (U : Set (EuclideanSpace ℝ (Fin n)))))
    (_ : ∀ ℓ : W1p volume U p →L[ℝ] ℝ, Tendsto (fun j => ℓ (v j)) atTop (𝓝 (ℓ w))),
    liminf (fun j => integralFunctional F U (v j)) atTop

/-- 5.6 **No negative Lavrentiev gap for convex integrands.** If `F ≥ 0` is a Carathéodory
integrand (measurable in `x`, continuous in `z`) that is convex in `z`, then `ℱ(w, U) ≤ ℱ̄(w, U)`
for every `w ∈ W^{1,p}(U)`, whatever `q`: convex integral functionals are weakly lower
semicontinuous. -/
theorem integralFunctional_le_relaxedFunctional {n : ℕ} {p : ℝ≥0∞} [Fact (1 ≤ p)] (q : ℝ≥0∞)
    {F : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n) → ℝ} (hF₀ : ∀ x z, 0 ≤ F x z)
    (hF_meas : ∀ z, Measurable fun x => F x z) (hF_cont : ∀ x, Continuous (F x))
    (hF_conv : ∀ x, ConvexOn ℝ Set.univ (F x)) (U : Opens (EuclideanSpace ℝ (Fin n)))
    (w : W1p volume U p) :
    integralFunctional F U w ≤ relaxedFunctional q F U w := by
  sorry

/-! ## Layer 6: Inner variations -/

/-- 6.2 **The first inner variation of `∫ F(Du)`.** Let `F` be of class `C¹` on the linear maps
`ℝⁿ → ℝ^N` (the matrices `ℝ^(N×n)`), `u : Ω → ℝ^N` Lipschitz on an open `Ω ⊆ ℝⁿ`, `ξ` a smooth
vector field with compact support in an open `D` whose closure is a compact subset of `Ω`, and
`Ψ_t(x) = x + t ξ(x)`. Then `t ↦ ∫_D F(D(u ∘ Ψ_t))` is differentiable at `0`, with derivative
`∫_D (∂F(Du)[Du Dξ] - F(Du) div ξ) = -∫_D ∑_{i,j} T_{ji} ∂ᵢ ξⱼ`, where
`T = F(Du) I - Duᵀ ∂F(Du)` is the energy–momentum tensor (Chan–Fernández-Real–Figalli–Serra 2026,
Section 3.1, for the convention `u ∘ Ψ_t`). For small `|t|` the map `Ψ_t` carries `D` onto `D`, so
only `u` on `D` enters: `hΩ` records the README's standing convention of an open domain, on which
stationarity is defined, and the statement does not use it. -/
theorem hasDerivAt_integral_comp_innerVariation {n N : ℕ}
    {Ω D : Set (EuclideanSpace ℝ (Fin n))} (hΩ : IsOpen Ω) (hD : IsOpen D)
    (hDc : IsCompact (closure D)) (hDΩ : closure D ⊆ Ω)
    {F : (EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin N)) → ℝ} (hF : ContDiff ℝ 1 F)
    {u : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin N)} {K : ℝ≥0}
    (hu : LipschitzOnWith K u Ω)
    {ξ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)} (hξ : ContDiff ℝ ∞ ξ)
    (hξc : HasCompactSupport ξ) (hξD : tsupport ξ ⊆ D) :
    HasDerivAt (fun t : ℝ => ∫ x in D, F (fderiv ℝ (u ∘ fun y => y + t • ξ y) x))
      (∫ x in D, (fderiv ℝ F (fderiv ℝ u x) ((fderiv ℝ u x).comp (fderiv ℝ ξ x)) -
        F (fderiv ℝ u x) *
          LinearMap.trace ℝ (EuclideanSpace ℝ (Fin n)) (fderiv ℝ ξ x).toLinearMap)) 0 := by
  sorry

/-- 6.1 The Alt–Caffarelli energy `∫_D (|∇v|² + Q² 1_{v > 0})` of a real function `v` on a set
`D`, in `[0, ∞]`. -/
def altCaffarelliEnergy {n : ℕ} (Q : ℝ) (v : EuclideanSpace ℝ (Fin n) → ℝ)
    (D : Set (EuclideanSpace ℝ (Fin n))) : ℝ≥0∞ :=
  ∫⁻ x in D, ENNReal.ofReal (‖fderiv ℝ v x‖ ^ 2 + Q ^ 2 * Set.indicator {y | 0 < v y} 1 x)

/-- 6.2 **The half-space solution of the Alt–Caffarelli problem.** For `λ, Q > 0` (`lam` below)
the function `u(x) = λ xₙ⁺` on `ℝⁿ`, `n ≥ 1`, written on `ℝ^(n+1)` with its last coordinate, is
stationary for the Alt–Caffarelli energy under inner variations exactly when `λ = Q`: for every
smooth compactly supported vector field `ξ` and every bounded open `D` containing its support, the
energy of `u ∘ Ψ_t` on `D`, `Ψ_t(x) = x + t ξ(x)`, has derivative `0` at `t = 0`. That derivative
is `(Q² - λ²) ∫_{xₙ = 0} ξₙ` (Chan–Fernández-Real–Figalli–Serra 2026, Section 3.1). -/
theorem altCaffarelli_halfSpace_stationary_iff {n : ℕ} {lam Q : ℝ} (hlam : 0 < lam) (hQ : 0 < Q) :
    (∀ ξ : EuclideanSpace ℝ (Fin (n + 1)) → EuclideanSpace ℝ (Fin (n + 1)), ContDiff ℝ ∞ ξ →
      HasCompactSupport ξ → ∀ D : Set (EuclideanSpace ℝ (Fin (n + 1))), IsOpen D →
        Bornology.IsBounded D → tsupport ξ ⊆ D →
          HasDerivAt (fun t : ℝ => (altCaffarelliEnergy Q
            ((fun y : EuclideanSpace ℝ (Fin (n + 1)) => lam * max (y (Fin.last n)) 0) ∘
              fun y => y + t • ξ y) D).toReal) 0 0) ↔
      lam = Q := by
  sorry

end

end TauCetiRoadmap.GeometricCalculusOfVariationsDictionary
