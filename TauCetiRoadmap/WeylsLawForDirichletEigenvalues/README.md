# Roadmap: Weyl's law for Dirichlet eigenvalues

**Summary.** Let `Ω` be a bounded open subset of `ℝ^d` (`d ≥ 1`) and let
`λ₁ ≤ λ₂ ≤ ⋯` be the eigenvalues of `−Δ` on `Ω` with zero boundary values, counted with
multiplicity, defined by the min–max principle on `H¹₀(Ω)` with no regularity of the boundary.
The counting function `N_D(Ω, λ)` is the number of eigenvalues at most `λ`. The roadmap proves
Hermann Weyl's asymptotic law by Dirichlet–Neumann bracketing on boxes, and Pólya's inequality
for sets that tile space. Its headline theorems are:

- **Weyl's law.** If the frontier of `Ω` has Lebesgue measure zero, then
  `N_D(Ω, λ) / λ^(d/2) → ω_d |Ω| / (2π)^d` as `λ → ∞`, where `ω_d` is the volume of the unit
  ball. Equivalently, for nonempty `Ω`, `λ_k / k^(2/d) → 4π² / (ω_d |Ω|)^(2/d)`.
- **Pólya's inequality for tiles.** If countably many images of `Ω` under affine isometries
  are pairwise disjoint and cover `ℝ^d` up to a null set, then
  `N_D(Ω, λ) ≤ ω_d |Ω| λ^(d/2) / (2π)^d` for every `λ ≥ 0`, equivalently
  `λ_k ≥ 4π² (k / (ω_d |Ω|))^(2/d)` for every `k ≥ 1`.
- **Boxes.** For a box `Q`, `N_D(Q, λ) ≤ ω_d |Q| λ^(d/2) / (2π)^d ≤ N_N(Q, λ)` for every
  `λ ≥ 0`, where `N_N` counts the Neumann eigenvalues, and both counts are asymptotic to the
  middle term.

The eigenvalues are those of the PDE roadmap: its min–max values on the space of Sobolev
functions vanishing on a boundary part are the Dirichlet eigenvalues when the part is the whole
frontier and the Neumann eigenvalues when it is empty. The Tau Ceti library supplies the
Dirichlet eigenbasis of `−Δ` on every bounded open set, the sine spectrum of an interval and the
Sobolev maps (extension by zero, restriction, rigid and linear changes of variables) the routes
use; Mathlib supplies the lattice-point count in dilated convex bodies.

Layer 1 identifies the min–max values with the Dirichlet eigenbasis on arbitrary bounded open
sets, proves their invariance under rigid motions and their scaling under dilations, and proves
bracketing from inside. Layer 2 computes the Dirichlet and Neumann spectra of boxes, proves
bracketing from outside by Neumann boxes, and proves Pólya's inequalities and Weyl's law for
boxes. Layer 3 proves Weyl's law, its eigenvalue form, and Pólya's inequality for tiles.

## Conventions

1. **Space.** `d = n + 1` with `n : ℕ`, and `ℝ^d` is `EuclideanSpace ℝ (Fin (n + 1))` with
   Lebesgue measure `volume`; `|A|` is `volume.real A`. Open sets are
   `TopologicalSpace.Opens (EuclideanSpace ℝ (Fin (n + 1)))`. `ω_d` is
   `volume.real (ball 0 1)`, equal to `π^(d/2) / Γ(d/2 + 1)` (Mathlib
   `EuclideanSpace.volume_ball`): `ω₁ = 2`, `ω₂ = π`, `ω₃ = 4π/3`.
2. **Sobolev spaces.** `H¹₀(Ω)` is Tau Ceti's `W1p0 volume Ω 2`. `H¹_Γ(Ω)` is
   `w1pVanishingOnSubmodule volume Ω 2 Γ`, the closure in `W^{1,2}(Ω)` of the restrictions to `Ω` of
   the smooth compactly supported functions on `ℝ^d` whose support does not meet `closure Γ`; the
   definition is copied verbatim from PDE §1.8, where
   `TauCetiRoadmap.PDE.w1pVanishingOnSubmodule_frontier` states `H¹_{frontier Ω}(Ω) = H¹₀(Ω)` for
   every open `Ω`. The energy of `v` is `energyFormH1 (fun _ ↦ 1) 0 0 v v = ∫_Ω |∇v|²`.
3. **Eigenvalues.** `mixedEigenvalue volume Ω Γ k`, copied verbatim from PDE §4.6, is the
   infimum of the `C` for which some subspace of `H¹_Γ(Ω)` whose values span a subspace of
   `L²(Ω)` of dimension at least `k + 1` satisfies `∫ |∇v|² ≤ C ∫ v²` on it. The **Dirichlet
   eigenvalues** are `λ_k(Ω) = mixedEigenvalue volume Ω (frontier Ω) k` and the **Neumann
   eigenvalues** `μ_k(Ω) = mixedEigenvalue volume Ω ∅ k`. **Indices start at `0`**: `λ₀(Ω)` is
   the first eigenvalue, so the Summary's `λ_k` is the Lean `λ_{k−1}`. On the empty set every
   min–max value is `sInf ∅ = 0`.
4. **Counting functions.** `dirichletCount Ω λ` is `N_D(Ω, λ) = Nat.card {k | λ_k(Ω) ≤ λ}` and
   `neumannCount Ω λ` is `N_N(Ω, λ) = Nat.card {k | μ_k(Ω) ≤ λ}`. They count with
   multiplicity and with `≤`. `Nat.card` of an infinite set is `0`, so on the empty set
   `N_D(∅, λ) = 0` for every `λ`, and on unbounded sets the count can be a junk value; every
   statement below carries boundedness or derives it. The roadmap uses `N_N` on boxes only.
5. **Boxes.** For `a b : Fin (n + 1) → ℝ`, `openBox a b` is `{x | ∀ i, aᵢ < xᵢ < bᵢ}`; it is
   empty when some `bᵢ ≤ aᵢ`, and for `aᵢ < bᵢ` its volume is `|Q| = ∏ (bᵢ − aᵢ)`.
6. **The Weyl term.** `weylTerm n V λ = ω_d · V · (√λ / (2π))^d`, which for `λ ≥ 0` is
   `(2π)^(−d) ω_d V λ^(d/2)`. Mathlib's `Real.sqrt` is `0` on negative numbers, so the term is
   `0` for `λ ≤ 0`. Weyl's law is stated with `√λ^d` in place of `λ^(d/2)`.
7. **Tiles.** `IsEuclideanTile Ω` holds when there are affine isometries `g₀, g₁, …` of `ℝ^d`
   with `gᵢ(Ω)` pairwise disjoint and `|ℝ^d \ ⋃ gᵢ(Ω)| = 0`. A tile is nonempty, since otherwise
   the uncovered set is all of `ℝ^d`.
8. **Rayleigh expansion.** Several routes use one argument, written out once here and cited as
   "Convention 8". Let `Ω` be open, `Γ` a set, and let `(e_j)` be an orthonormal basis of
   `L²(Ω)` indexed by an infinite countable type, with `e_j` the value of `u_j ∈ H¹_Γ(Ω)` and
   `∫ ∇u_j · ∇v = κ_j ∫ e_j v` for every `v ∈ H¹_Γ(Ω)`, where `κ_j ≥ 0` and only finitely many
   `κ_j` lie below each bound. Then:
   - (a) *Expansion.* For `v ∈ H¹_Γ(Ω)`, `∫ |∇v|² = Σ_j κ_j ⟨v, e_j⟩²`. Proof: the form
     `B₁(u, v) = ∫ ∇u · ∇v + ∫ u v` is an inner product on `H¹_Γ(Ω)` whose norm is equivalent
     to the `W^{1,2}` norm, so the closed subspace `H¹_Γ(Ω)` is a Hilbert space for it, and by
     symmetry of the energy form `B₁(v, u_j) = (κ_j + 1) ⟨v, e_j⟩`. The family
     `u_j / √(κ_j + 1)` is `B₁`-orthonormal, and it is complete: if `B₁(w, u_j) = 0` for every
     `j` then every `⟨w, e_j⟩ = 0`, so the value of `w` is `0` and `w = 0`, an element of
     `W^{1,2}` being determined by its value (Tau Ceti `W1p.ext_value`). Parseval for `B₁` gives
     `B₁(v, v) = Σ (κ_j + 1) ⟨v, e_j⟩²`, and subtracting Parseval in `L²` gives (a).
   - (b) *Counting.* For every real `λ`,
     `Nat.card {k | mixedEigenvalue volume Ω Γ k ≤ λ} = #{j | κ_j ≤ λ}`, and the min–max
     values are the `κ_j` listed in nondecreasing order with repetition. Proof: let `Z` be the
     span of the `e_j` with `κ_j ≤ λ`, of finite dimension `M`. The span of the corresponding
     `u_j` has values `Z` and, by (a), energy at most `λ ∫ v²`, so `λ` belongs to the defining
     set of index `M − 1` when `M ≥ 1`. Conversely, for any subspace `W` of `H¹_Γ(Ω)` whose
     values have dimension at least `M + 1`, some `v ∈ W` has nonzero value orthogonal to `Z`,
     and (a) gives `∫ |∇v|² ≥ κ* ∫ v²` with `κ* > λ` the least `κ_j` above `λ` (it exists by
     the finiteness hypothesis), so every member `C` of the defining set of index `M` is at
     least `κ*`; that set is nonempty (the span of the `u_j` for the `M + 1` smallest `κ_j`
     belongs to it, the basis being infinite). Every defining set is bounded below by `0` (its
     members `C` satisfy `0 ≤ ∫ |∇v|² ≤ C ∫ v²` for a `v` with nonzero value), and the defining
     set of index `k + 1` is contained in that of index `k`, so the min–max values are
     nondecreasing, and the two facts give `λ_{M−1} ≤ λ < κ* ≤ λ_M`. Hence the indices `k` with
     min–max value at most `λ` are exactly `0, …, M − 1`; applying this at each `λ` identifies
     the min–max values with the ordered `κ_j`.
     This is the Courant–Fischer argument that VariationalMethods 4.4 states for compact form
     pairs, carried out for this definition.

## Layer 1: the Dirichlet min–max eigenvalues on bounded open sets

### 1.1 The Dirichlet eigenbasis in min–max order

`exists_hilbertBasis_dirichlet`: for every nonempty bounded open `Ω`, with no regularity of the
boundary, there is an orthonormal basis `(e_k)_{k ∈ ℕ}` of `L²(Ω)` with `e_k` the value of some
`u_k ∈ H¹₀(Ω)` and `∫ ∇u_k · ∇v = λ_k(Ω) ∫ u_k v` for every `v ∈ H¹₀(Ω)`.

*Route.* The form `∫ ∇u · ∇v` (coefficients `a = 1`, `b = 0`, `c = 0`) is symmetric
(`TauCeti.PDE.energyFormH1_comm_of_isSymm_ae`) and coercive on `H¹₀(Ω)` for bounded `Ω`: with
`Ω ⊆ B(z, R)`, Tau Ceti `UniformlyEllipticOn.mul_norm_sq_le_energyFormH1_self_of_subset_ball` with
`β = γ = 0` and `uniformlyEllipticOn_const_one_one` gives `c ‖u‖²_{H¹} ≤ ∫ |∇u|²` with
`c = 1/(2(4R² + 1)) > 0`. Tau Ceti `TauCeti.PDE.exists_hilbertBasis_forall_isDirichletEigenvalue`
then gives an orthonormal basis of `L²(Ω)` indexed by a set `s`, of values of `u_f ∈ H¹₀(Ω)` with
eigenvalues `κ_f > 0`, diagonalizing the compact solution operator `S` with eigenvalues `1/κ_f`.
Only finitely many `κ_f` lie below any `C`: orthonormal eigenvectors of `S` with eigenvalues at
least `1/C` have images at mutual distance at least `√2/C`, so infinitely many would contradict
compactness of `S` (`isCompactOperator_dirichletSolutionOperator`). `L²(Ω)` is infinite-dimensional
(`Ω` contains a ball, which contains infinitely many disjoint balls whose indicators are
orthogonal), so `s` is infinite and can be listed as `f₀, f₁, …` with `κ_{f_k}` nondecreasing. By
PDE §4.6's copy of the definition and PDE §1.8's
`TauCetiRoadmap.PDE.w1pVanishingOnSubmodule_frontier`, `H¹_{frontier Ω}(Ω) = H¹₀(Ω)`, so Convention
8 (b) with `Γ = frontier Ω` gives `κ_{f_k} = λ_k(Ω)`. Set `e_k = f_k` and `u_k = u_{f_k}`.

*Needs:* Tau Ceti `exists_hilbertBasis_forall_isDirichletEigenvalue`,
`isCompactOperator_dirichletSolutionOperator`, `energyFormH1_comm_of_isSymm_ae`,
`UniformlyEllipticOn.mul_norm_sq_le_energyFormH1_self_of_subset_ball`,
`uniformlyEllipticOn_const_one_one`, `W1p.ext_value`; PDE §1.8
`TauCetiRoadmap.PDE.w1pVanishingOnSubmodule_frontier`; Convention 8. Source: the min–max formula for
`λ_j` over `j`-dimensional subspaces of `H¹₀(Ω)` is Laugesen, p. 58 (proof of Theorem 10.1). (Proved
here.)

### 1.2 The Dirichlet spectrum in min–max form

`dirichlet_minMax_spectrum`: for every nonempty bounded open `Ω`, `λ₀(Ω) > 0`, `k ↦ λ_k(Ω)` is
nondecreasing and tends to `∞`, a real `κ` is a Dirichlet eigenvalue of `−Δ` (Tau Ceti
`IsDirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 κ`) exactly when `κ = λ_k(Ω)` for some `k`, and
each `λ_k(Ω)` is the least element of its defining set.

*Route.* From 1.1 and its route: the `λ_k` are the `κ_{f_k}`, positive, nondecreasing by the
listing, and tending to `∞` because only finitely many lie below any bound. Each `u_k` is a
nonzero eigenfunction, so every `λ_k` is an eigenvalue. Conversely, if `w ≠ 0` in `H¹₀(Ω)` has
`∫ ∇w · ∇v = κ ∫ w v` for every `v`, then testing against `u_k` and using symmetry gives
`(κ − λ_k) ⟨w, e_k⟩ = 0`; the value of `w` is nonzero (`W1p.ext_value`), so some
`⟨w, e_k⟩ ≠ 0` and `κ = λ_k`. Attainment: the span of `u₀, …, u_k` lies in the defining set of
index `k` with `C = λ_k`, by Convention 8 (a).

**Checks.**

- `Ω = (0, π)`: the Tau Ceti interval spectrum
  (`isDirichletEigenvalue_laplacian_intervalDomain_iff`) is `{m² | m ≥ 1}`, so `λ_k = (k + 1)²`, and
  `N_D((0, π), λ) = ⌊√λ⌋` for `λ ≥ 0`.
- `Ω = ∅`: `λ_k(∅) = 0` for every `k` (the defining set is empty), so `λ₀ > 0` fails; the
  nonemptiness hypothesis is needed.

*Needs:* 1.1 and its route; Tau Ceti `IsDirichletEigenvalue`, `W1p.ext_value`; Convention 8.
(Proved here.)

### 1.3 Rigid motions and dilations

`mixedEigenvalue_image_affineIsometryEquiv`: for an affine isometry `g` of `ℝ^d`, open sets
`Ω`, `Ω'` with `Ω' = g(Ω)`, any `Γ` and any `k`, `mixedEigenvalue volume Ω' (g(Γ)) k =
mixedEigenvalue volume Ω Γ k`.

`mixedEigenvalue_smul`: for `t ≠ 0`, `Ω' = tΩ`, any `Γ` and any `k`,
`mixedEigenvalue volume Ω' (tΓ) k = mixedEigenvalue volume Ω Γ k / t²`.

Neither statement assumes anything of `Ω` or `Γ`; with `Γ = frontier Ω` and `frontier(g(Ω)) =
g(frontier Ω)` they give `λ_k(g(Ω)) = λ_k(Ω)` and `λ_k(tΩ) = λ_k(Ω)/t²`, and the same for the
counting functions: `N_D(g(Ω), λ) = N_D(Ω, λ)` and `N_D(tΩ, λ) = N_D(Ω, t²λ)`.

*Route.* Rigid motions: Tau Ceti `W1p.compAffineIsometryEquivL g` (with `Ω = g⁻¹(Ω')`) maps
`W^{1,2}(Ω')` to `W^{1,2}(Ω)` by `v ↦ v ∘ g`, with value `v ∘ g` and gradient
`g_lin⁻¹((∇v) ∘ g)` almost everywhere (`W1p.value_compAffineIsometryEquivL_ae`,
`W1p.gradient_compAffineIsometryEquivL_ae`), and `g` preserves `volume`
(Tau Ceti `AffineIsometryEquiv.measurePreserving`), so `∫ (v ∘ g)²` and `∫ |∇(v ∘ g)|²` equal
`∫ v²` and `∫ |∇v|²`. A generator `φ` of `H¹_{g(Γ)}(Ω')` goes to `φ ∘ g`, smooth with compact
support `g⁻¹(tsupport φ)`, disjoint from `closure Γ = g⁻¹(closure g(Γ))`; by continuity
`H¹_{g(Γ)}(Ω')` maps into `H¹_Γ(Ω)`, and `g⁻¹` gives the inverse map. The value map composed
with `v ↦ v ∘ g` is an isometry of `L²`, so it preserves the dimension of the value span.
Hence the two defining sets coincide. Dilations: Tau Ceti `W1p.compL` with `Φ(x) = tx`
(`‖DΦ‖ = |t|`, `|det DΦ| = |t|^d > 0`, injective, mapping `Ω` onto `Ω'`) gives `v ↦ v ∘ Φ`
from `W^{1,2}(Ω')` to `W^{1,2}(Ω)` with value `v ∘ Φ` and gradient `t (∇v) ∘ Φ`
(`W1p.value_compL_ae`, `W1p.gradient_compL_ae`); by Mathlib `Measure.integral_comp_smul`,
`∫_Ω (v ∘ Φ)² = |t|^(−d) ∫_{Ω'} v²` and `∫_Ω |∇(v ∘ Φ)|² = t² |t|^(−d) ∫_{Ω'} |∇v|²`. Generators
and the inverse map `x ↦ x/t` are handled as for rigid motions, with
`closure(tΓ) = t · closure Γ`. So the defining set for `(Ω, Γ)` is `t²` times the defining set
for `(Ω', tΓ)`, and Mathlib `Real.sInf_smul_of_nonneg` gives the identity, also when both sets
are empty.

**Checks.**

- `(0, 2) = 2 · (0, 1)`: `λ_k((0, 2)) = ((k + 1)π/2)² = λ_k((0, 1))/4`.
- The translate `(1, 1 + π)` of `(0, π)` has `λ_k = (k + 1)²`.

*Needs:* Tau Ceti `W1p.compAffineIsometryEquivL` with its value and gradient lemmas,
`AffineIsometryEquiv.measurePreserving`, `W1p.compL` with its value and gradient lemmas;
Mathlib `Measure.integral_comp_smul`, `Real.sInf_smul_of_nonneg`. Source: Laugesen, p. 18
(`λ_j(tΩ) = λ_j(Ω)/t²` in the plane; p. 16 for intervals). (Proved here.)

### 1.4 Bracketing from inside

`sum_dirichletCount_le`: for a bounded open `Ω`, finitely many pairwise disjoint open
`U_i ⊆ Ω` and every real `λ`, `Σ_i N_D(U_i, λ) ≤ N_D(Ω, λ)`.

*Route.* Let `N_i = N_D(U_i, λ)` and `N = Σ_i N_i`; if `N = 0` there is nothing to prove, so let
some `U_i` be nonempty, whence `Ω` is nonempty. For nonempty `U_i` (bounded, as a subset of `Ω`),
1.2 shows that `{k | λ_k(U_i) ≤ λ}` is `{0, …, N_i − 1}`, and if `N_i ≥ 1` its attainment at index
`N_i − 1` gives a subspace `W_i ⊆ H¹₀(U_i)` whose values have dimension at least `N_i` with
`∫ |∇v|² ≤ λ ∫ v²` on `W_i`. Extension by zero (Tau Ceti `W1p0.extendByZeroL`, with
`W1p0.value_extendByZeroL` and `W1p0.gradient_extendByZeroL`) maps `W_i` into `H¹₀(Ω)` keeping both
integrals. Let `W = Σ_i` of these images. Values from different `U_i` have disjoint supports, so
they are orthogonal, the value span of `W` has dimension at least `N`, and for `w = Σ w_i` both
`∫ |∇w|²` and `∫ w²` are the sums of the pieces, so `∫ |∇w|² ≤ λ ∫ w²` on `W`. By
`TauCetiRoadmap.PDE.w1pVanishingOnSubmodule_frontier`, `W` lies in `H¹_{frontier Ω}(Ω)`, so `λ`
belongs to the defining set of index `N − 1` and, the set being bounded below by `0` (Convention 8),
`λ_{N−1}(Ω) ≤ λ`. By 1.2 for `Ω`, `λ_k(Ω) ≤ λ` for every `k < N`, and `N_D(Ω, λ) ≥ N` since the set
counted is finite.

**Checks.**

- `(0, 1) ∪ (1, 2) ⊆ (0, 2)` at `λ = 4π²`: `N_D((0, 1)) = N_D((1, 2)) = 2` and
  `N_D((0, 2)) = 4`, with equality; at `λ = π²/2` the left side is `0 + 0` and the right side
  `1` (`λ₀((0, 2)) = π²/4`).
- Disjointness is needed: `U₁ = U₂ = (0, 1) ⊆ (0, 1)` at `λ = π²` would give `1 + 1 ≤ 1`.

*Needs:* 1.2; Tau Ceti `W1p0.extendByZeroL` with its value and gradient lemmas; PDE §1.8
`TauCetiRoadmap.PDE.w1pVanishingOnSubmodule_frontier`; Convention 8. Source: Laugesen, Theorem 10.2,
p. 59 (domain monotonicity) and p. 64 (the spectrum of a disjoint union is the union of the
spectra); Boulton–Levitin, Theorem 3.1.1, p. 32. (Proved here.)

### Examples

- On `(0, π)`, `λ_k = (k + 1)²` (1.2), and by 1.3 on `(a, a + L)`, `λ_k = ((k + 1)π/L)²`.
- By 1.4 with one set, `Ω ⊆ Ω'` with `Ω'` bounded gives `N_D(Ω, λ) ≤ N_D(Ω', λ)`, hence, for
  nonempty `Ω`, `λ_k(Ω') ≤ λ_k(Ω)` (by 1.2, `N_D(Ω', λ_k(Ω)) ≥ N_D(Ω, λ_k(Ω)) ≥ k + 1`): PDE
  §4.4's domain monotonicity in counting form. Nonemptiness is needed for the eigenvalue form:
  `λ_k(∅) = 0 < λ_k(Ω')`.

### Dependencies

PDE §1.8 (`TauCetiRoadmap.PDE.w1pVanishingOnSubmodule_frontier`) and the definitions copied from PDE
§§1.8, 4.6; Tau Ceti `Analysis/PDE/Spectrum/Basic`, `Analysis/PDE/EnergyForm/Sobolev`,
`Analysis/Sobolev/W1p/{Basic, Extension, MeasurePreserving, ChangeOfVariables}`.

## Layer 2: boxes

Throughout, `Q = openBox a b` with `aᵢ < bᵢ` and `Lᵢ = bᵢ − aᵢ`, and for `m ∈ ℕ^d` let
`κ_m = Σᵢ (π mᵢ / Lᵢ)²`.

### 2.1 The Dirichlet count of a box

`dirichletCount_openBox`: `N_D(Q, λ) = #{m ∈ ℕ^d | every mᵢ ≥ 1, κ_m ≤ λ}` for every real `λ`.

*Route.* For `m` with every `mᵢ ≥ 1`, let `s_m(x) = ∏ᵢ √(2/Lᵢ) sin(π mᵢ (xᵢ − aᵢ)/Lᵢ)`. It is
smooth, vanishes on the frontier of `Q` and satisfies `−Δ s_m = κ_m s_m`, so Tau Ceti
`TauCeti.PDE.exists_value_ae_eq_and_energyFormH1_eq_of_laplacian_eq` gives `u_m ∈ H¹₀(Q)` with value
`s_m` and `∫ ∇u_m · ∇v = κ_m ∫ s_m v` for every `v ∈ H¹₀(Q)`. The `s_m` are orthonormal in `L²(Q)`
by Fubini. They are complete: if `f ∈ L²(Q)` is orthogonal to every `s_m`, then by induction on `d`
with Fubini, for each `m_d ≥ 1` the function `x' ↦ ∫ f(x', x_d) sin(π m_d (x_d − a_d)/L_d) dx_d` is
in `L²` of the lower box and orthogonal to every lower sine product, hence `0` almost everywhere; so
for almost every `x'` the slice `f(x', ·)` is orthogonal to every sine and vanishes by Tau Ceti
`ae_eq_zero_of_forall_integral_mul_sin_eq_zero`. Only finitely many `κ_m` lie below any bound.
Convention 8 (b) with `Γ = frontier Q`, through
`TauCetiRoadmap.PDE.w1pVanishingOnSubmodule_frontier`, gives the count.

**Checks.**

- Unit square, `λ = 10π²`: the `m` are `(1,1), (1,2), (2,1), (2,2), (1,3), (3,1)`, so
  `N_D = 6`. The rectangle `(0, 1) × (0, 2)` has `λ₀ = π²(1 + 1/4) = 5π²/4`.
- `(0, π)²`: `κ_{(1,2)} = κ_{(2,1)} = 5`, so `λ₁ = λ₂ = 5` and multiplicity is counted.

*Needs:* Tau Ceti `exists_value_ae_eq_and_energyFormH1_eq_of_laplacian_eq`,
`ae_eq_zero_of_forall_integral_mul_sin_eq_zero`; PDE §1.8
`TauCetiRoadmap.PDE.w1pVanishingOnSubmodule_frontier`; Convention 8. Source: Laugesen, pp. 16–17 (the
rectangle eigenfunctions) and Proposition 2.1, p. 18 (the count as lattice points), for `d = 2`; PDE
§4.4 (products of sines on boxes). (Proved here.)

### 2.2 The Neumann spectrum of a box

`exists_hilbertBasis_neumann_openBox`: the functions
`c_m(x) = ∏ᵢ √(εᵢ/Lᵢ) cos(π mᵢ (xᵢ − aᵢ)/Lᵢ)`, `m ∈ ℕ^d`, with `εᵢ = 1` if `mᵢ = 0` and `2`
otherwise, form an orthonormal basis of `L²(Q)`, and each is the value of some `u_m ∈ H¹_∅(Q)`
with `∫ ∇u_m · ∇v = κ_m ∫ c_m v` for every `v ∈ H¹_∅(Q)`.

`neumannCount_openBox`: `N_N(Q, λ) = #{m ∈ ℕ^d | κ_m ≤ λ}` for every real `λ`.

*Route.* `c_m` is the restriction to `Q` of `ψ c̃_m`, where `c̃_m` is the same trigonometric
product on `ℝ^d` and `ψ` is smooth with compact support and equal to `1` on a neighbourhood of
`closure Q`; this is a generator of `H¹_∅(Q)` (`closure ∅ = ∅`). For a generator `v = φ|_Q`,
Fubini and integration by parts in each coordinate give
`∫_Q ∂ᵢc_m ∂ᵢφ = −∫_Q ∂ᵢ²c_m φ`, the boundary terms vanishing because
`∂ᵢc_m` contains `sin(π mᵢ (xᵢ − aᵢ)/Lᵢ)`, which is `0` at `xᵢ = aᵢ` and `xᵢ = bᵢ`; summing,
`∫ ∇c_m · ∇φ = κ_m ∫ c_m φ`. Both sides are continuous in `v` for the `W^{1,2}(Q)` norm, so the
identity extends to the closure `H¹_∅(Q)`. Orthonormality is Fubini. Completeness: in one
dimension, a function on `(a, b]` orthogonal to every `cos(π m (x − a)/L)` has an even extension
about `a` to `(a − L, b]` all of whose Fourier coefficients vanish, so it is `0` by Tau Ceti
`IntegrableOn.ae_eq_zero_of_forall_fourierCoeffOn_eq_zero`; the induction on `d` is as in 2.1.
Only finitely many `κ_m` lie below any bound, so Convention 8 (b) with `Γ = ∅` gives the count.

**Checks.**

- Unit square, `λ = 10π²`: the six `m` of 2.1 and the seven `(0,0), (0,1), (1,0), (0,2), (2,0),
  (0,3), (3,0)`, so `N_N = 13`.
- `μ₀(Q) = 0` with `c₀ = |Q|^(−1/2)`, and `μ₁` of the unit square is `π²`, with multiplicity `2`.
- The normalization: `∫₀¹ cos²(πx) dx = 1/2` and `∫₀¹ 1 dx = 1`, so `ε = 2` and `ε = 1`.

*Needs:* Tau Ceti `IntegrableOn.ae_eq_zero_of_forall_fourierCoeffOn_eq_zero`, `W1p.ext_value`;
Mathlib `intervalIntegral.integral_mul_deriv_eq_deriv_mul`; Convention 8. Source: Laugesen, p. 17
(Neumann eigenfunctions of the rectangle, `d = 2`). (Proved here.)

### 2.3 Bracketing from outside

`dirichletCount_le_sum_neumannCount`: if finitely many pairwise disjoint open boxes `Q_i` cover
the open set `Ω` up to a null set, `|Ω \ ⋃ Q_i| = 0`, then `N_D(Ω, λ) ≤ Σ_i N_N(Q_i, λ)` for
every real `λ`.

*Route.* Empty boxes contribute `0` on the right (Convention 4) and cover nothing, so let every
`Q_i` be nonempty. `Ω \ closure(⋃ Q_i)` is open and null, hence empty, so `Ω` is bounded. If
`Ω = ∅` the left side is `0`. Otherwise let `M = N_D(Ω, λ)` and suppose `M > S = Σ_i N_N(Q_i, λ)`.
Then `M ≥ 1`, and 1.2 gives `λ_{M−1}(Ω) ≤ λ` and a subspace `W ⊆ H¹₀(Ω)` whose values have
dimension at least `M` with `∫ |∇w|² ≤ λ ∫ w²` on `W`. For `w ∈ W` let `ŵ ∈ W^{1,2}(ℝ^d)` be its
extension by zero (`W1p0.extendByZeroL` to `⊤`) and `w_i` the restriction of `ŵ` to `Q_i`
(Tau Ceti `W1p.restrictL`). Each `w_i` lies in `H¹_∅(Q_i)`: `w` is a `W^{1,2}` limit of test
functions of `Ω`, whose zero extensions are smooth with compact support on `ℝ^d`, and
restriction after extension is continuous. The value and gradient of `ŵ` vanish almost
everywhere off `Ω`, and `|Ω \ ⋃ Q_i| = 0` with the `Q_i` disjoint, so
`∫ w² = Σ_i ∫ w_i²` and `∫ |∇w|² = Σ_i ∫ |∇w_i|²`. Let `Z ⊆ L²(ℝ^d)` be the span of the zero
extensions of the basis functions `c^i_m` of 2.2 with `κ^i_m ≤ λ`; by 2.2 its dimension is `S`.
The values `ŵ`, `w ∈ W`, span a space of dimension at least `M > S`, so some `w ∈ W` has `ŵ ≠ 0`
orthogonal to `Z`. Then each `w_i` is orthogonal to the `c^i_m` with `κ^i_m ≤ λ`, and Convention
8 (a) for the basis of 2.2 gives `∫ |∇w_i|² ≥ κ*_i ∫ w_i²` with `κ*_i > λ`. Summing,
`∫ |∇w|² ≥ Σ_i κ*_i ∫ w_i² > λ ∫ w²` since some `∫ w_i² > 0`, a contradiction.

**Checks.**

- `Ω = (0, 2) × (0, 1)` covered by `(0, 1)²` and `(1, 2) × (0, 1)` (the segment `{1} × (0, 1)`
  is null): at `λ = 10π²`, `N_D(Ω) = 12 ≤ 2 · 13 = 26`, and 1.4 gives `2 · 6 = 12 ≤ 12`.
- The covering is needed: `Ω = (0, 2)` and the single box `(0, 1)` at `λ = 4π²` give
  `N_D(Ω) = 4 > N_N((0, 1)) = 3`; here `|Ω \ (0, 1)| = 1`.

*Needs:* 1.2, 2.2; Tau Ceti `W1p0.extendByZeroL`, `W1p.restrictL` and their value and gradient
lemmas; Convention 8. Source: Laugesen, Theorems 10.1 and 10.3, pp. 58–61, and the chain
displayed on p. 64; Boulton–Levitin, display (3.7), p. 39. (Proved here.)

### 2.4 Pólya's inequalities for boxes

`dirichletCount_le_weylTerm_le_neumannCount`: for every real `λ`,
`N_D(Q, λ) ≤ weylTerm n |Q| λ ≤ N_N(Q, λ)`.

*Route.* For `λ < 0` all three are `0` (2.1, 2.2, Convention 6). For `λ ≥ 0` let
`E⁺ = {y ∈ ℝ^d | every yᵢ ≥ 0, Σ (π yᵢ / Lᵢ)² ≤ λ}`. Each lattice point `m` counted by 2.1 is the
upper corner of the unit cell `{y | mᵢ − 1 < yᵢ ≤ mᵢ}`, which lies in `E⁺` (coordinatewise
`0 ≤ yᵢ ≤ mᵢ`); the cells are disjoint, so `N_D(Q, λ) ≤ |E⁺|`. Each `y ∈ E⁺` lies in the cell
`{mᵢ ≤ yᵢ < mᵢ + 1}` of `m = ⌊y⌋`, which is counted by 2.2 since `0 ≤ mᵢ ≤ yᵢ`; so
`|E⁺| ≤ N_N(Q, λ)`. Finally `E⁺` is the part in the closed positive orthant of the image `E` of
the closed ball of radius `√λ` under `y ↦ (Lᵢ yᵢ / π)ᵢ`, so `|E| = ω_d λ^(d/2) ∏ Lᵢ / π^d`
(Mathlib `addHaar_image_linearMap`, `EuclideanSpace.volume_closedBall`); the `2^d` sign changes
of coordinates preserve `E` and `volume` and carry `E⁺` onto pieces covering `E` and overlapping
only in coordinate hyperplanes, so `|E⁺| = 2^(−d) |E| = weylTerm n |Q| λ`.

**Checks.**

- Unit square, `λ = 10π²`: `weylTerm = π · 1 · (√10/2)² = 5π/2`, and `6 ≤ 5π/2 ≤ 13`.
- `d = 1`, `Q = (0, L)`, `λ = (kπ/L)²` with `k ≥ 1`: `N_D = k`, `weylTerm = 2L · k/(2L) = k`,
  `N_N = k + 1`; the left inequality is an equality, so it cannot be made strict.
- `λ = 0`: `N_D = 0 = weylTerm`, `N_N = 1` (the constants).

*Needs:* 2.1, 2.2; Mathlib `MeasureTheory.Measure.addHaar_image_linearMap`,
`EuclideanSpace.volume_closedBall`. Source: Laugesen, proof of Proposition 2.1, pp. 18–19 (the
Dirichlet inequality `N(α) ≤ Area · α/(4π)` for rectangles), and Chapter 12, pp. 66–67
(Pólya's Dirichlet inequality and Kellner's Neumann inequality for tiling domains of the plane,
of which rectangles are examples). (Proved here.)

### 2.5 Weyl's law for boxes

`tendsto_count_openBox`: `N_D(Q, λ)/√λ^d` and `N_N(Q, λ)/√λ^d` both tend to
`ω_d |Q| / (2π)^d` as `λ → ∞`.

*Route.* Mathlib `ZLattice.covolume.tendsto_card_le_div` on `Fin d → ℝ` with the lattice `ℤ^d`
(covolume `1`, `ZLattice.covolume_eq_det` with the standard basis), the cone
`X = {y | every yᵢ > 0}` (respectively `≥ 0`), stable under positive dilations, and
`F(y) = (Σ (π yᵢ/Lᵢ)²)^(d/2)`, which satisfies `F(r y) = r^d F(y)` for `r ≥ 0`. The set
`{y ∈ X | F y ≤ 1}` is bounded, measurable and convex, so its frontier is null
(`Convex.addHaar_frontier`), and its volume is `ω_d |Q| / (2π)^d` by the computation of 2.4 at
`λ = 1` (the open and closed orthants differ by a null set). The lattice points of
`{y ∈ X | F y ≤ c}` with `c = √λ^d` are exactly the `m` counted in 2.1 (respectively 2.2), and
`c → ∞` as `λ → ∞`. Transport between `Fin d → ℝ` and `ℝ^d` is Mathlib
`PiLp.volume_preserving_ofLp`.

**Checks.**

- Unit square at `λ = sπ²` for `s = 10², 10³, 10⁴`: the lattice counts are `N_D = 69, 756, 7754`
  and `N_N = 90, 819, 7955`, against `weylTerm = πs/4 = 25π, 250π, 2500π`; the ratios
  `N_D/weylTerm` are about `0.88, 0.96, 0.99` and `N_N/weylTerm` about `1.15, 1.04, 1.01`.

*Needs:* 2.1, 2.2, 2.4's volume computation; Mathlib `ZLattice.covolume.tendsto_card_le_div`,
`ZLattice.covolume_eq_det`, `Convex.addHaar_frontier`, `PiLp.volume_preserving_ofLp`. Source:
Laugesen, Proposition 2.1, p. 18 (`d = 2`); Boulton–Levitin, §3.2.1 and Theorem 3.2.3, pp. 36–37
(the constant `(2π)^(−d) ω_d` in every dimension). (Proved here.)

### Examples

- The unit cube in `ℝ³` at `λ = 3π²`: `N_D = 1` (only `m = (1,1,1)`), `N_N = 1 + 3 + 3 + 1 = 8`
  (`m ∈ {0,1}³`), and `weylTerm = (4π/3)(√3/2)³ = π√3/2`, between them.

### Dependencies

Layer 1; Tau Ceti `Analysis/PDE/ClassicalSolution`, `Analysis/Fourier/SineCosineSeries`,
`Analysis/Fourier/Uniqueness`, `Analysis/Sobolev/W1p/Restriction`; Mathlib's lattice-point counting
(`Algebra/Module/ZLattice/Covolume`), convex sets and Haar measure.

## Layer 3: Weyl's law and Pólya's inequality

Write `C_d = ω_d / (2π)^d`.

### 3.1 Weyl's law

`tendsto_dirichletCount`: for a bounded open `Ω` with `|frontier Ω| = 0`,
`N_D(Ω, λ)/√λ^d → C_d |Ω|` as `λ → ∞`.

*Route.* For `j ∈ ℕ` let `h = 2^(−j)` and let the grid cubes be the open boxes
`Q_z = ∏ (h zᵢ, h(zᵢ + 1))`, `z ∈ ℤ^d`, pairwise disjoint. Let `I_j` be the finite set of `z`
with `Q_z ⊆ Ω` and `O_j` the finite set of `z` with `Q_z ∩ Ω ≠ ∅`, with unions `A_j` and `B_j`.
Lower bound: 1.4 gives `Σ_{I_j} N_D(Q_z, λ) ≤ N_D(Ω, λ)`, and 2.5 for each cube gives
`liminf N_D(Ω, λ)/√λ^d ≥ C_d |A_j|`. Upper bound: a point of `Ω` off the grid hyperplanes
`{xᵢ ∈ hℤ}` lies in some `Q_z`, which then meets `Ω`, so `Ω \ B_j` lies in countably many
hyperplanes and is null; 2.3 gives `N_D(Ω, λ) ≤ Σ_{O_j} N_N(Q_z, λ)`, and 2.5 gives
`limsup N_D(Ω, λ)/√λ^d ≤ C_d |B_j|`. Limits in `j`: if `Ω = ∅` every count is `0`; let `Ω` be nonempty. Up
to null faces, each cube of `I_j` is the union of `2^d` cubes of `I_{j+1}`, so
`A'_j = A_0 ∪ ⋯ ∪ A_j` differs from `A_j` by a null set and is nondecreasing; every `x ∈ Ω` off
the countably many dyadic hyperplanes lies in `A_j` once `√d 2^(−j) < infDist x Ωᶜ`, so
`|A_j| = |A'_j| → |Ω|` by monotone convergence. Each `Q_z` with `z ∈ O_j` meets `Ω` and has
diameter `√d 2^(−j)`, so `B_j ⊆ K_j = {x | infDist x Ω ≤ √d 2^(−j)}`; the `K_j` are closed,
decreasing and bounded, with intersection `closure Ω = Ω ∪ frontier Ω` (here `Ω` nonempty is
used), so `|K_j| → |closure Ω| = |Ω|` by the hypothesis. Hence
`C_d |Ω| ≤ liminf ≤ limsup ≤ C_d |Ω|`.

**Checks.**

- `Ω = ∅`: both sides are `0`.
- `Ω = (0, 1) ∪ (1, 2)` (frontier `{0, 1, 2}`), `λ ≥ 0`: 1.4 and 2.3 with the boxes `(0, 1)`
  and `(1, 2)` give `2⌊√λ/π⌋ ≤ N_D(Ω, λ) ≤ 2⌊√λ/π⌋ + 2`, and both bounds divided by `√λ`
  tend to `2/π = C₁ · 2`, with `C₁ = ω₁/(2π) = 1/π`.

*Needs:* 1.4, 2.3, 2.5; Mathlib `tendsto_measure_iUnion_atTop`, `tendsto_measure_iInter_atTop`,
`Metric.mem_closure_iff_infDist_zero`, `closure_eq_self_union_frontier`. Source: Laugesen, Theorem
11.1 and its proof, pp. 63–65 (`d = 2` proved, bounded domains with piecewise smooth boundary);
Boulton–Levitin, Theorem 3.2.3 and §3.2.2, pp. 37–39 (the cube covering, `d = 2`); Azarfar,
Theorem 5, p. 6, with the definition on p. 5 (every `d`, for contented domains, those whose
inner and outer dyadic cube volumes both tend to `|Ω|`, which moreover satisfy the segment
property). The route above shows
that `|frontier Ω| = 0` gives those two limits, and it compares with Neumann eigenvalues of cubes
only, so no boundary regularity is used. (Proved here.)

### 3.2 Weyl's law, eigenvalue form

`tendsto_dirichletEigenvalue`: for a nonempty bounded open `Ω` with `|frontier Ω| = 0`,
`λ_k(Ω)/(k + 1)^(2/d) → 4π² / (ω_d |Ω|)^(2/d)` as `k → ∞`.

*Route.* `c = C_d |Ω| > 0` since a nonempty open set has positive volume. Fix `ε ∈ (0, 1)`. By
3.1 there is `Λ` with `(1 − ε) c √λ^d < N_D(Ω, λ) < (1 + ε) c √λ^d` for `λ ≥ Λ`, and by 1.2
`λ_k → ∞` and `λ_k` is nondecreasing. Since `λ₀, …, λ_k ≤ λ_k`, `N_D(Ω, λ_k) ≥ k + 1`, so
`k + 1 < (1 + ε) c √λ_k^d` for large `k`. For `0 < δ` with `λ_k − δ ≥ Λ`, the indices `j` with
`λ_j ≤ λ_k − δ` are among `j < k`, so `(1 − ε) c √(λ_k − δ)^d < k`; letting `δ → 0`,
`(1 − ε) c √λ_k^d ≤ k < k + 1`. Hence
`((k + 1)/((1 + ε) c))^(2/d) < λ_k ≤ ((k + 1)/((1 − ε) c))^(2/d)` for large `k`, and
`c^(−2/d) = (2π)² / (ω_d |Ω|)^(2/d)`.

**Checks.**

- `Ω = (0, π)`, `d = 1`: `λ_k = (k + 1)²`, `ω₁ |Ω| = 2π`, and `4π²/(2π)² = 1`; the ratio is `1`
  for every `k`.
- Unit square: the limit is `4π²/π = 4π`, and the ordered eigenvalues begin
  `2π², 5π², 5π², 8π², 10π², 10π²` (2.1).

*Needs:* 1.2, 3.1. Source: Laugesen, Lemma 2.2, pp. 19–20 (inversion of asymptotics, exponent
`1`), and Theorem 11.1, p. 63 (the eigenvalue form); Boulton–Levitin, display (4.5), p. 55.
(Proved here.)

### 3.3 Pólya's inequality for tiles

`dirichletCount_le_weylTerm_of_isEuclideanTile`: if a bounded open `Ω` tiles `ℝ^d`, then
`N_D(Ω, λ) ≤ weylTerm n |Ω| λ` for every real `λ`, and
`λ_k(Ω) ≥ 4π² ((k + 1)/(ω_d |Ω|))^(2/d)` for every `k ≥ 0`.

*Route.* A tile is nonempty (Convention 7), so `V = |Ω| > 0`; let `D` be the diameter of `Ω` and
`g₀, g₁, …` the tiling isometries. For `R > D` let `Q_R = (−R, R)^d` and `I_R` the set of `i`
with `gᵢ(Ω) ⊆ Q_R`. The `gᵢ(Ω)`, `i ∈ I_R`, are disjoint open sets of volume `V`
(`AffineIsometryEquiv.measurePreserving`) inside `Q_R`, so `I_R` is finite. If
`x ∈ (−(R − D), R − D)^d` lies in `gᵢ(Ω)`, every `y ∈ gᵢ(Ω)` has `|yₗ − xₗ| ≤ D`, so
`gᵢ(Ω) ⊆ Q_R`; as the `gᵢ(Ω)` cover `ℝ^d` up to a null set, `(2(R − D))^d ≤ #I_R · V`. By 1.4,
1.3 (with `Γ = frontier Ω`, and `frontier gᵢ(Ω) = gᵢ(frontier Ω)`) and 2.4,
`#I_R · N_D(Ω, λ) = Σ_{I_R} N_D(gᵢ(Ω), λ) ≤ N_D(Q_R, λ) ≤ weylTerm n (2R)^d λ`. Dividing,
`N_D(Ω, λ) ≤ weylTerm n V λ · (R/(R − D))^d`, and `R → ∞` gives the counting form (the Weyl
term is linear in `V`). For the eigenvalue form, 1.2 gives `N_D(Ω, λ_k) ≥ k + 1` and
`λ_k > 0`, so `k + 1 ≤ ω_d V (√λ_k/(2π))^d`; solve for `λ_k`.

**Checks.**

- Unit square, `k = 0`: `4π² · 1/π = 4π ≤ λ₀ = 2π²`; `k = 5`: `24π ≈ 75.4 ≤ λ₅ = 10π² ≈ 98.7`.
- `d = 1`, `Ω = (0, L)` (a tile under the translations by `jL`, `j ∈ ℤ`, enumerated by `ℕ`):
  `4π²((k + 1)/(2L))² = ((k + 1)π/L)² = λ_k`, equality for every `k`.

*Needs:* 1.2, 1.3, 1.4, 2.4; Tau Ceti `AffineIsometryEquiv.measurePreserving`. Source:
Pólya's theorem as stated by Laugesen, p. 66 (plane, tiling domains), Filonov–Levitin–Polterovich–
Sher, p. 3 (every dimension, `ℝ^d` covered up to a null set by disjoint copies), and
Freitas–Lagacé–Payette, Definition 1.6, p. 6, and Corollary 1.9, p. 7 (`d ≥ 2`, proved through
their Theorem 1.8). The route above is a direct rescaling argument. (Proved here.)

### Examples

- Every box tiles `ℝ^d` by translations, so 3.3 contains the Dirichlet half of 2.4; equilateral
  triangles and regular hexagons tile the plane, so `λ_k ≥ 4π(k + 1)/|Ω|` holds for them.

### Dependencies

Layers 1 and 2; Mathlib's measure continuity and metric diameter.

## Scope and ownership

**This roadmap owns** the Dirichlet and Neumann counting functions, the identification of the
PDE roadmap's Dirichlet min–max values with the Dirichlet eigenbasis on every bounded open set
(1.1–1.2), their invariance and scaling (1.3), bracketing from inside and by Neumann boxes from
outside (1.4, 2.3), the Dirichlet and Neumann spectra of boxes as lattice counts (2.1–2.2),
Pólya's inequalities and Weyl's law for boxes (2.4–2.5), Weyl's law for bounded open sets with
null frontier in counting and eigenvalue form (3.1–3.2), and Pólya's inequality for tiles (3.3).

**Stated by other roadmaps and not restated.** [PDE](../PDE/README.md) owns `H¹_Γ(Ω)` (§1.8)
and the min–max eigenvalues (§4.6), copied verbatim here; its §4.6 states the mixed eigenbasis
and min–max attainment on bounded Lipschitz domains, and 1.1–1.2 here are the Dirichlet case
without that hypothesis. Its §4.4 owns the Dirichlet spectrum as a sequence, domain monotonicity
of every `λ_k` (the one-set case of 1.4) and the product eigenfunctions of boxes, and says that
Weyl's law is not a target there. [VariationalMethods](../VariationalMethods/README.md) owns
Courant–Fischer for compact form pairs (§4.4); Convention 8 carries out that argument for the
PDE definition. FirstDirichletEigenvalueAndFaberKrahn studies the first eigenvalue as an
`[0, ∞]`-valued infimum of Rayleigh quotients over test functions, with its own similarity law;
1.3 here concerns every `λ_k` of the min–max definition.
[EigenvalueApproximationAndAdaptiveFiniteElements](../EigenvalueApproximationAndAdaptiveFiniteElements/README.md)
§3.2 describes the Dirichlet Laplacian as a compact form pair whose min–max values it
approximates by finite elements; it states no counting function or asymptotic law.

**Other laws named after Weyl.** Weyl laws on other objects belong to other roadmaps:
[SpectralManifolds](../SpectralManifolds/README.md) §7.6 (Dirac-type operators on compact
manifolds), [MaassForms](../MaassForms/README.md) §5.5 and
[AutomorphicSpectralTheory](../AutomorphicSpectralTheory/README.md) §4.9 (automorphic spectra),
and [LaplacianSpectraAndSpanningTrees](../LaplacianSpectraAndSpanningTrees/README.md) §12.4
(metric graphs). Weyl's eigenvalue inequalities for matrices are
[EigenvalueAndSingularValueInequalities](../EigenvalueAndSingularValueInequalities/README.md),
and Weyl's equidistribution criterion is
[ProbabilisticAndMetricNumberTheory](../ProbabilisticAndMetricNumberTheory/README.md) §2.4.

**Not treated.** Weyl's law for every open set of finite measure (Rozenblum, as recalled by
Frank, p. 1) needs a method other than bracketing and is not a target; nor are the Neumann
counting function on sets other than boxes, two-term asymptotics, Pólya's conjecture for
non-tiles, the Berezin–Li–Yau inequalities, and nodal domains.

**Prior formalization.** facebookresearch/atlas-lean (Meta; Apache-2.0 with a notice
excluding use for developing machine-learning models; commit `f99a5a5dc`) defines, in
`MathlibExt/Analysis/InnerProductSpace/DirichletSpectrum.lean`, a min–max value
`DirichletLaplacian.variationalEigenvalue` over test functions, a semiclassical counting
coefficient and a Pólya eigenvalue benchmark, in `NeumannPolyaBenchmark.lean`
(`EuclideanLaplacian.neumannPolyaEigenvalueBenchmark`) a Neumann benchmark with an index-shift
identity, and in `DiscreteSpectrum.lean` an abstract `countingFunction` with strict inequality; it states no Weyl
or Pólya theorem. lean-dojo/PDEAtlas (Apache-2.0; commit `bf5510816`) proves, in
`PDE/Elliptic/Variational/OrderedDirichletSpectrum.lean`
(`exists_ordered_hilbertBasis_variableCoeff_eigenfunctions`, no `sorry` in the file), for symmetric
uniformly elliptic coefficients on a nonempty bounded open set with no boundary regularity, an
ordered `L²` basis of Dirichlet eigenfunctions with eigenvalues tending to infinity, each the least
Rayleigh bound on `(k + 1)`-dimensional subspaces of its own `H¹₀`: the content of 1.1–1.2 in its
own encoding, credited here; 1.1–1.2 state it for the PDE roadmap's `mixedEigenvalue` on Tau
Ceti's Sobolev spaces, which the later layers use. The personal repository 486ben/LEAN (commit
`e2a50a48a`, file `Wey Law lean 4`) sketches Weyl's law for rectangles, finite unions of
rectangles and bounded planar domains with placeholder definitions (the rectangle counting
function is defined as `0`) and `sorry` proofs. The definitions here are the PDE roadmap's `H¹_Γ`
min–max values and are not taken from any of these.

## Exact supplier contracts

### From Mathlib

- `ZLattice.covolume.tendsto_card_le_div` (`Algebra/Module/ZLattice/Covolume.lean`): for a
  lattice `L ⊆ ι → ℝ` (`[Nonempty ι]`), a cone `X` stable under positive dilations and `F`
  homogeneous of degree `card ι`, with `{x ∈ X | F x ≤ 1}` bounded, measurable and with null
  frontier, `Nat.card ({x ∈ X | F x ≤ c} ∩ L)/c → volume.real {x ∈ X | F x ≤ 1} / covolume L`.
- `ZLattice.covolume_eq_det` (same file): the covolume of the span of a basis is `|det|`.
- `Convex.addHaar_frontier` (`Analysis/Convex/Measure.lean`): a convex set has null frontier.
- `MeasureTheory.Measure.addHaar_image_linearMap` (`MeasureTheory/Measure/Lebesgue/EqHaar.lean`):
  `μ (f '' s) = ofReal |det f| * μ s`.
- `EuclideanSpace.volume_ball`, `EuclideanSpace.volume_closedBall`
  (`MeasureTheory/Measure/Lebesgue/VolumeOfBalls.lean`).
- `MeasureTheory.Measure.integral_comp_smul` (`MeasureTheory/Measure/Haar/NormedSpace.lean`):
  `∫ f (R • x) ∂μ = |R ^ finrank|⁻¹ • ∫ f x ∂μ`.
- `PiLp.volume_preserving_ofLp` (`MeasureTheory/Measure/Haar/InnerProductSpace.lean`).
- `intervalIntegral.integral_mul_deriv_eq_deriv_mul`
  (`MeasureTheory/Integral/IntervalIntegral/IntegrationByParts.lean`): integration by parts.
- `MeasureTheory.tendsto_measure_iUnion_atTop`, `MeasureTheory.tendsto_measure_iInter_atTop`
  (`MeasureTheory/Measure/Continuity.lean`): continuity of a measure along monotone families
  (from above with a set of finite measure).
- `Metric.mem_closure_iff_infDist_zero` (`Topology/MetricSpace/HausdorffDistance.lean`) and
  `closure_eq_self_union_frontier` (`Topology/Closure.lean`).
- `Real.sInf_smul_of_nonneg` (`Basic/Real/Pointwise.lean`): `sInf (a • s) = a • sInf s` for
  `0 ≤ a`.

### From Tau Ceti

- `TauCeti.PDE.exists_hilbertBasis_forall_isDirichletEigenvalue`,
  `TauCeti.PDE.isCompactOperator_dirichletSolutionOperator`, `TauCeti.PDE.IsDirichletEigenvalue`
  (`Analysis/PDE/Spectrum/Basic.lean`): for a coercive, symmetric form with `L^∞` coefficients
  on a bounded open set, an orthonormal basis of `L²(Ω)` of Dirichlet eigenfunctions with
  positive eigenvalues, and compactness of the solution operator. No boundary regularity.
- `TauCeti.PDE.isDirichletEigenvalue_laplacian_intervalDomain_iff`
  (`Analysis/PDE/Spectrum/Interval/Basic.lean`): for `a < b`, the Dirichlet eigenvalues of `−Δ` on
  `(a, b)` are the `(kπ/(b − a))²`, `k ≥ 1`.
- `TauCeti.PDE.exists_value_ae_eq_and_energyFormH1_eq_of_laplacian_eq`
  (`Analysis/PDE/ClassicalSolution.lean`): on a bounded open set, a `C²` function continuous on
  the closure, zero on the frontier, with `Δw = −κ w`, is a weak Dirichlet eigenfunction.
- `TauCeti.PDE.energyFormH1_comm_of_isSymm_ae` and
  `TauCeti.PDE.UniformlyEllipticOn.mul_norm_sq_le_energyFormH1_self_of_subset_ball`
  (`Analysis/PDE/EnergyForm/Sobolev.lean`): symmetry of the energy form, and for
  `Ω ⊆ B(z, R)` the bound `(λ² − β²(2R)²)/(2λ((2R)² + 1)) ‖u‖² ≤ a(u, u)` on `H¹₀(Ω)`;
  `TauCeti.PDE.uniformlyEllipticOn_const_one_one` (`Analysis/PDE/Ellipticity/Basic.lean`).
- `TauCeti.W1p.ext_value` (`Analysis/Sobolev/W1p/Basic.lean`): an element of `W^{1,p}` is
  determined by its value.
- `TauCeti.W1p0.extendByZeroL`, `W1p0.value_extendByZeroL`, `W1p0.gradient_extendByZeroL`
  (`Analysis/Sobolev/W1p/Extension.lean`): for `Ω ≤ Ω'`, extension by zero
  `H¹₀(Ω) → H¹₀(Ω')`, with value and gradient the zero extensions.
- `TauCeti.W1p.restrictL` with `W1p.value_restrictL_ae`, `W1p.gradient_restrictL_ae`
  (`Analysis/Sobolev/W1p/Restriction.lean`): restriction `W^{1,p}(Ω) → W^{1,p}(U)` for `U ≤ Ω`.
- `TauCeti.W1p.compAffineIsometryEquivL`, `W1p.value_compAffineIsometryEquivL_ae`,
  `W1p.gradient_compAffineIsometryEquivL_ae` (`Analysis/Sobolev/W1p/MeasurePreserving.lean`):
  for `Ω = g⁻¹(Ω')`, `v ↦ v ∘ g` with gradient `g_lin⁻¹((∇v) ∘ g)`.
- `TauCeti.W1p.compL`, `W1p.value_compL_ae`, `W1p.gradient_compL_ae`
  (`Analysis/Sobolev/W1p/ChangeOfVariables.lean`): precomposition with `Φ` differentiable and
  injective on `U`, mapping `U` into `V`, with `‖DΦ‖ ≤ L` and `c ≤ |det DΦ|`, `c > 0`.
- `AffineIsometryEquiv.measurePreserving` (`MeasureTheory/Measure/Haar/InnerProductSpace.lean`).
- `TauCeti.ae_eq_zero_of_forall_integral_mul_sin_eq_zero` (`Analysis/Fourier/SineCosineSeries.lean`)
  and `MeasureTheory.IntegrableOn.ae_eq_zero_of_forall_fourierCoeffOn_eq_zero`
  (`Analysis/Fourier/Uniqueness.lean`): a function integrable on `(a, b]` (in particular one in
  `L²(a, b]`) is `0` almost everywhere there if it is orthogonal to every sine
  `sin(kπ(x − a)/(b − a))`, `k ≥ 1`, respectively if all its Fourier coefficients on `[a, b]`
  vanish.

### From TauCetiRoadmap.PDE

- `w1pVanishingOnSubmodule` (§1.8) and `mixedEigenvalue` (§4.6): copied verbatim.
- `TauCetiRoadmap.PDE.w1pVanishingOnSubmodule_frontier` (§1.8): for every open `Ω` and every `p`,
  `w1pVanishingOnSubmodule mu Ω p (frontier Ω) = w1p0Submodule mu Ω p`.

## References

- R. S. Laugesen, *Spectral Theory of Partial Differential Equations*, lecture notes,
  arXiv:1203.2344v1: pp. 16–17 (rectangle eigenfunctions), pp. 16 and 18 (scaling), Proposition 2.1 and
  Lemma 2.2, pp. 18–20, Theorems 10.1–10.3, pp. 58–61, Theorem 11.1 and its proof, pp. 63–65,
  Chapter 12, pp. 66–67.
- L. Boulton and M. Levitin, *Trends and Tricks in Spectral Theory*, XX Escuela Venezolana de
  Matemáticas, Ediciones IVIC, 2007: Theorem 3.1.1, p. 32, Theorem 3.2.3 and §3.2.2, pp. 36–39,
  display (4.5) and Conjecture 4.2.6, p. 55.
- N. Filonov, M. Levitin, I. Polterovich and D. A. Sher, *Pólya's conjecture for Euclidean
  balls*, Invent. Math. 234 (2023), arXiv:2203.07696v4, p. 3.
- P. Freitas, J. Lagacé and J. Payette, *Optimal unions of scaled copies of domains and Pólya's
  conjecture*, arXiv:1908.08441v1: Definition 1.6, p. 6, Theorem 1.8 and Corollary 1.9, p. 7.
- R. L. Frank, *Weyl's law under minimal assumptions*, arXiv:2202.00323v1, p. 1.
- S. Azarfar, *Weyl's asymptotic law*, notes,
  https://www.math.uwo.ca/faculty/khalkhali/files/WeylLaw.pdf: definition of contented sets, p. 5,
  Theorem 5 and its proof, p. 6.
