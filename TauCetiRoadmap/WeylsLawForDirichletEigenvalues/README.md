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
- **Pólya's inequality for tiles.** If the images of `Ω` under a sequence of affine isometries
  are pairwise disjoint and cover `ℝ^d` up to a null set, then
  `N_D(Ω, λ) ≤ ω_d |Ω| λ^(d/2) / (2π)^d` for every `λ ≥ 0`, equivalently
  `λ_k ≥ 4π² (k / (ω_d |Ω|))^(2/d)` for every `k ≥ 1`.
- **Boxes.** For a box `Q`, `N_D(Q, λ) ≤ ω_d |Q| λ^(d/2) / (2π)^d ≤ N_N(Q, λ)` for every
  `λ ≥ 0`, where `N_N` counts the Neumann eigenvalues, and both counts are asymptotic to the
  middle term.

The eigenvalues are the Tau Ceti library's min–max values of `−Δ`: on the space of Sobolev
functions vanishing on a boundary part they are the Dirichlet eigenvalues when the part is the
whole frontier and the Neumann eigenvalues when it is empty. Tau Ceti also supplies, on every
nonempty bounded open set, the Dirichlet eigenbasis in min–max order and the Dirichlet spectrum
in min–max form; the sine eigenfunctions of boxes with their completeness and orthogonality; the
interval spectra; the min–max principle for a complete family of eigenfunctions; and the Sobolev
maps (extension by zero, restriction, rigid and linear changes of variables) the routes use.
Mathlib supplies the lattice-point count in dilated convex bodies.

Weyl's law in both forms (3.1, 3.2) is already proved in Lean for another definition of the
min–max eigenvalues, with bracketing from inside and the Dirichlet spectrum of boxes; Pólya's
inequalities (2.4, 3.3) and the Neumann spectrum of boxes (2.2) were not found in Lean (Scope,
Prior formalization).

Layer 1 proves the invariance of the min–max values under rigid motions and their scaling under
dilations, and bracketing from inside. Layer 2 computes the Dirichlet and Neumann spectra of
boxes, proves bracketing from outside by Neumann boxes, and proves Pólya's inequalities and
Weyl's law for boxes. Layer 3 proves Weyl's law, its eigenvalue form, and Pólya's inequality for
tiles.

## Conventions

1. **Space.** `d = n + 1` with `n : ℕ`, and `ℝ^d` is `EuclideanSpace ℝ (Fin (n + 1))` with
   Lebesgue measure `volume`; `|A|` is `volume.real A`. Open sets are
   `TopologicalSpace.Opens (EuclideanSpace ℝ (Fin (n + 1)))`. `ω_d` is
   `volume.real (ball 0 1)`, equal to `π^(d/2) / Γ(d/2 + 1)` (Mathlib
   `EuclideanSpace.volume_ball`): `ω₁ = 2`, `ω₂ = π`, `ω₃ = 4π/3`.
2. **Sobolev spaces.** `H¹₀(Ω)` is Tau Ceti's `W1p0 volume Ω 2`. `H¹_Γ(Ω)` is Tau Ceti's
   `W1pVanishingOn volume Ω 2 Γ`, the subspace `w1pVanishingOnSubmodule volume Ω 2 Γ` of
   `W^{1,2}(Ω)`: the closure of the restrictions to `Ω` of the smooth compactly supported
   functions on `ℝ^d` whose support does not meet `closure Γ`. Tau Ceti
   `w1pVanishingOnSubmodule_frontier` gives `H¹_{frontier Ω}(Ω) = H¹₀(Ω)` for every open `Ω`. The
   energy of `v` is `energyFormH1 (fun _ ↦ 1) 0 0 v v = ∫_Ω |∇v|²`.
3. **Eigenvalues.** Tau Ceti's `dirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 k` is the infimum
   of the `C` for which some subspace of `H¹₀(Ω)` whose values span a subspace of `L²(Ω)` of
   dimension at least `k + 1` satisfies `∫ |∇v|² ≤ C ∫ v²` on it, and
   `mixedEigenvalue volume Ω Γ (fun _ ↦ 1) 0 0 k` is the same infimum over `H¹_Γ(Ω)`. The
   **Dirichlet eigenvalues** are `λ_k(Ω) = dirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 k`,
   which is `mixedEigenvalue volume Ω (frontier Ω) (fun _ ↦ 1) 0 0 k` for every open `Ω`
   (`mixedEigenvalue_frontier`, no hypothesis), and the **Neumann eigenvalues** are
   `μ_k(Ω) = mixedEigenvalue volume Ω ∅ (fun _ ↦ 1) 0 0 k`. **Indices start at `0`**: `λ₀(Ω)`
   is the first eigenvalue, so the Summary's `λ_k` is the Lean `λ_{k−1}`. Every min–max value
   of `−Δ` is at least `0` (`mixedEigenvalue_laplacian_nonneg`, for every `Ω`, `Γ` and `k`),
   and on the empty set every min–max value is `sInf ∅ = 0`.

   On every nonempty bounded open `Ω`, with no regularity of the boundary, Tau Ceti proves
   (Exact supplier contracts, From Tau Ceti): there is an orthonormal basis `(e_k)_{k ∈ ℕ}` of
   `L²(Ω)` with `e_k` the value of some `u_k ∈ H¹₀(Ω)` and `∫ ∇u_k · ∇v = λ_k(Ω) ∫ u_k v` for
   every `v ∈ H¹₀(Ω)` (`exists_hilbertBasis_dirichletEigenvalue`); `λ₀(Ω) > 0`
   (`dirichletEigenvalue_pos`), `k ↦ λ_k(Ω)` is nondecreasing and tends to `∞`
   (`monotone_dirichletEigenvalue`, `tendsto_dirichletEigenvalue_atTop`); a real `κ` is a
   Dirichlet eigenvalue of `−Δ` (`IsDirichletEigenvalue volume Ω (fun _ ↦ 1) 0 0 κ`) exactly
   when `κ = λ_k(Ω)` for some `k` (`isDirichletEigenvalue_iff_exists_dirichletEigenvalue_eq`);
   and each `λ_k(Ω)` is the least element of its defining set (`isLeast_dirichletEigenvalue`).
   The coercivity and symmetry hypotheses of these theorems hold for `−Δ` on every bounded open
   set (`exists_isCoercive_laplacian_of_isBounded`, `energyFormH1_one_zero_zero_comm`). In
   particular `N_D(Ω, λ)` counts the finite set `{0, …, N_D(Ω, λ) − 1}` of indices.

   **Checks.**

   - `Ω = (0, π)`: Tau Ceti `dirichletEigenvalue_laplacian_intervalDomain` gives
     `λ_k = (k + 1)²` on `intervalDomain 0 π`, so `N_D((0, π), λ) = ⌊√λ⌋` for `λ ≥ 0`.
   - `Ω = ∅`: `λ_k(∅) = 0` for every `k` (the defining set is empty), so `λ₀ > 0` fails; the
     nonemptiness hypothesis of `dirichletEigenvalue_pos` is needed.
4. **Counting functions.** `dirichletCount Ω λ` is `N_D(Ω, λ) = Nat.card {k | λ_k(Ω) ≤ λ}` and
   `neumannCount Ω λ` is `N_N(Ω, λ) = Nat.card {k | μ_k(Ω) ≤ λ}`. They count with
   multiplicity and with `≤`. `Nat.card` of an infinite set is `0`, so on the empty set
   `N_D(∅, λ) = 0` for every `λ`, and on unbounded sets the count can be a junk value; every
   statement below carries boundedness or derives it. The roadmap uses `N_N` on boxes only.
5. **Boxes.** For `a b : Fin (n + 1) → ℝ`, Tau Ceti's `boxDomain a b` is
   `{x | ∀ i, aᵢ < xᵢ < bᵢ}` (Tau Ceti defines it for every finite index type; here the index
   type is `Fin (n + 1)`); it is empty when some `bᵢ ≤ aᵢ`, and for `aᵢ < bᵢ` its volume is
   `|Q| = ∏ (bᵢ − aᵢ)`.
6. **The Weyl term.** `weylTerm n V λ = ω_d · V · (√λ / (2π))^d`, which for `λ ≥ 0` is
   `(2π)^(−d) ω_d V λ^(d/2)`. Mathlib's `Real.sqrt` is `0` on negative numbers, so the term is
   `0` for `λ ≤ 0`. Weyl's law is stated with `√λ^d` in place of `λ^(d/2)`.
7. **Tiles.** `IsEuclideanTile Ω` holds when there are affine isometries `g₀, g₁, …` of `ℝ^d`
   with `gᵢ(Ω)` pairwise disjoint and `|ℝ^d \ ⋃ gᵢ(Ω)| = 0`. A tile is nonempty, since otherwise
   the uncovered set is all of `ℝ^d`.
8. **Eigenvalues from a complete family.** Several routes use one argument, written out once
   here and cited as "Convention 8". Let `Ω` be open, `Γ` a set, `J` an infinite countable type,
   and for `j ∈ J` let `w_j ∈ H¹_Γ(Ω)` have nonzero, pairwise `L²`-orthogonal values `F_j`,
   complete in `L²(Ω)` (only `0` is orthogonal to every `F_j`), with
   `∫ ∇w_j · ∇v = κ_j ∫ w_j v` for every `v ∈ H¹_Γ(Ω)`, where only finitely many `κ_j` lie below
   each bound. Then:
   - (a) *Lower bound.* If `v ∈ H¹_Γ(Ω)` has value orthogonal to every `F_j` with `κ_j < c`,
     then `c ∫ v² ≤ ∫ |∇v|²`. This is Tau Ceti
     `mul_norm_sq_le_re_apply_self_of_forall_inner_eq_zero` (for an orthonormal basis indexed by
     any type) applied to the energy form on `H¹_Γ(Ω)`, which is symmetric
     (`energyFormH1_one_zero_zero_comm`) and nonnegative, the value map `H¹_Γ(Ω) → L²(Ω)`, and
     the orthonormal basis `F_j / ‖F_j‖`.
   - (b) *Counting.* For every real `λ`,
     `Nat.card {k | mixedEigenvalue volume Ω Γ (fun _ ↦ 1) 0 0 k ≤ λ} = #{j | κ_j ≤ λ}`, and the
     min–max values are the `κ_j` listed in nondecreasing order with repetition. Proof: each set
     `{j | κ_j ≤ C}` is finite and `J` is infinite, so `J` can be listed as `j₀, j₁, …`, each
     `j` once, with `κ_{j_k}` nondecreasing; Tau Ceti `mixedEigenvalue_laplacian_eq_of_complete`
     (no Rellich property) gives `mixedEigenvalue volume Ω Γ (fun _ ↦ 1) 0 0 k = κ_{j_k}`, so
     the indices `k` counted on the left correspond, through the listing, to the `j` with
     `κ_j ≤ λ`. For `Γ = frontier Ω`, `w1pVanishingOnSubmodule_frontier` identifies `H¹_Γ(Ω)`
     with `H¹₀(Ω)` and `mixedEigenvalue_frontier` makes the left side `N_D(Ω, λ)`.

   Both halves rest on Tau Ceti's min–max principle `TauCeti.isLeast_minMax_of_hilbertBasis` and
   its lower bound, the Courant–Fischer argument that VariationalMethods §4.4 states for compact
   form pairs.

## Layer 1: rigid motions, dilations and bracketing from inside

The Dirichlet eigenbasis and the Dirichlet spectrum in min–max form on bounded open sets are
Tau Ceti's (Convention 3); this layer adds the behaviour of the min–max values under rigid
motions and dilations and bracketing from inside.

### 1.3 Rigid motions and dilations

`mixedEigenvalue_image_affineIsometryEquiv`: for an affine isometry `g` of `ℝ^d`, open sets
`Ω`, `Ω'` with `Ω' = g(Ω)`, any `Γ` and any `k`, writing `M(Ω, Γ, k)` for
`mixedEigenvalue volume Ω Γ (fun _ ↦ 1) 0 0 k`, `M(Ω', g(Γ), k) = M(Ω, Γ, k)`.

`mixedEigenvalue_smul`: for `t ≠ 0`, `Ω' = tΩ`, any `Γ` and any `k`,
`M(Ω', tΓ, k) = M(Ω, Γ, k) / t²`.

Neither statement assumes anything of `Ω` or `Γ`; with `Γ = frontier Ω`,
`frontier(g(Ω)) = g(frontier Ω)` and `mixedEigenvalue_frontier` they give
`λ_k(g(Ω)) = λ_k(Ω)` and `λ_k(tΩ) = λ_k(Ω)/t²`, and the same for the counting functions:
`N_D(g(Ω), λ) = N_D(Ω, λ)` and `N_D(tΩ, λ) = N_D(Ω, t²λ)`.

Prior work: PaperLib proves both identities for the Dirichlet and the Neumann case, `Γ` the
whole frontier or empty, for its own min–max eigenvalues and dilations by `t > 0` (Scope).

*Route.* Rigid motions: Tau Ceti `W1p.compAffineIsometryEquivL g` (with `Ω = g⁻¹(Ω')`) maps
`W^{1,2}(Ω')` to `W^{1,2}(Ω)` by `v ↦ v ∘ g`, with value `v ∘ g` and gradient
`g_lin⁻¹((∇v) ∘ g)` almost everywhere (`W1p.value_compAffineIsometryEquivL_ae`,
`W1p.gradient_compAffineIsometryEquivL_ae`), and `g` preserves `volume`
(Tau Ceti `AffineIsometryEquiv.measurePreserving`), so `∫ (v ∘ g)²` and `∫ |∇(v ∘ g)|²` equal
`∫ v²` and `∫ |∇v|²`. A generator `φ` of `H¹_{g(Γ)}(Ω')` goes to `φ ∘ g`, smooth with compact
support `g⁻¹(tsupport φ)`, disjoint from `closure Γ = g⁻¹(closure g(Γ))`; by continuity
`H¹_{g(Γ)}(Ω')` maps into `H¹_Γ(Ω)`, and `g⁻¹` gives the inverse map. The value map composed
with `v ↦ v ∘ g` is an isometry of `L²`, so it preserves the dimension of the value span.
Hence the two defining sets (`mixedEigenvalue_def`) coincide. Dilations: Tau Ceti `W1p.compL`
with `Φ(x) = tx` (`‖DΦ‖ = |t|`, `|det DΦ| = |t|^d > 0`, injective, mapping `Ω` onto `Ω'`) gives
`v ↦ v ∘ Φ` from `W^{1,2}(Ω')` to `W^{1,2}(Ω)` with value `v ∘ Φ` and gradient `t (∇v) ∘ Φ`
(`W1p.value_compL_ae`, `W1p.gradient_compL_ae`); by Mathlib `Measure.integral_comp_smul`,
`∫_Ω (v ∘ Φ)² = |t|^(−d) ∫_{Ω'} v²` and `∫_Ω |∇(v ∘ Φ)|² = t² |t|^(−d) ∫_{Ω'} |∇v|²`. Generators
and the inverse map `x ↦ x/t` are handled as for rigid motions, with
`closure(tΓ) = t · closure Γ`. So the defining set for `(Ω, Γ)` is `t²` times the defining set
for `(Ω', tΓ)`, and Mathlib `Real.sInf_smul_of_nonneg` gives the identity, also when both sets
are empty.

*Needs:* Tau Ceti `mixedEigenvalue_def`, `mixedEigenvalue_frontier`,
`W1p.compAffineIsometryEquivL` with its value and gradient lemmas,
`AffineIsometryEquiv.measurePreserving`, `W1p.compL` with its value and gradient lemmas;
Mathlib `Measure.integral_comp_smul`, `Real.sInf_smul_of_nonneg`.

Source: Laugesen, p. 18 (`λ_j(tΩ) = λ_j(Ω)/t²` in the plane; p. 16 for intervals). (Proved
here.)

**Checks.**

- `(0, 2) = 2 · (0, 1)`: `λ_k((0, 2)) = ((k + 1)π/2)² = λ_k((0, 1))/4`.
- The translate `(1, 1 + π)` of `(0, π)` has `λ_k = (k + 1)²`.

### 1.4 Bracketing from inside

`sum_dirichletCount_le`: for a bounded open `Ω`, finitely many pairwise disjoint open
`U_i ⊆ Ω` and every real `λ`, `Σ_i N_D(U_i, λ) ≤ N_D(Ω, λ)`.

Prior work: PaperLib proves this inequality for its own Dirichlet counting function, with
`d ≥ 1` and nonempty `U_i` (Scope).

*Route.* Let `N_i = N_D(U_i, λ)` and `N = Σ_i N_i`; if `N = 0` there is nothing to prove, so let
some `U_i` be nonempty, whence `Ω` is nonempty. For nonempty `U_i` (bounded, as a subset of `Ω`),
Convention 3 shows that `{k | λ_k(U_i) ≤ λ}` is `{0, …, N_i − 1}`, and if `N_i ≥ 1` the
attainment `isLeast_dirichletEigenvalue` at index `N_i − 1` gives a subspace `W_i ⊆ H¹₀(U_i)`
whose values have dimension at least `N_i` with `∫ |∇v|² ≤ λ ∫ v²` on `W_i`. Extension by zero
(Tau Ceti `W1p0.extendByZeroL`, with `W1p0.value_extendByZeroL` and `W1p0.gradient_extendByZeroL`)
maps `W_i` into `H¹₀(Ω)` keeping both integrals. Let `W = Σ_i` of these images. Values from
different `U_i` have disjoint supports, so they are orthogonal, the value span of `W` has
dimension at least `N`, and for `w = Σ w_i` both `∫ |∇w|²` and `∫ w²` are the sums of the
pieces, so `∫ |∇w|² ≤ λ ∫ w²` on `W`. So `λ` belongs to the defining set of `λ_{N−1}(Ω)`, whose
least element is `λ_{N−1}(Ω)` (`isLeast_dirichletEigenvalue` for `Ω`), and `λ_{N−1}(Ω) ≤ λ`.
By `monotone_dirichletEigenvalue`, `λ_k(Ω) ≤ λ` for every `k < N`, and `N_D(Ω, λ) ≥ N` since
the set counted is finite (`tendsto_dirichletEigenvalue_atTop`). With a single `U_1 = U`, the
same extension by zero is Tau Ceti's proof of domain monotonicity in eigenvalue form,
`dirichletEigenvalue_laplacian_le_of_domain_le`.

*Needs:* Tau Ceti `isLeast_dirichletEigenvalue`, `monotone_dirichletEigenvalue`,
`tendsto_dirichletEigenvalue_atTop`, `exists_isCoercive_laplacian_of_isBounded`,
`energyFormH1_one_zero_zero_comm`, `W1p0.extendByZeroL` with its value and gradient lemmas.

Source: Laugesen, Theorem 10.2, p. 59 (domain monotonicity) and p. 64 (the spectrum of a
disjoint union is the union of the spectra); Boulton–Levitin, Theorem 3.1.1, p. 32. (Proved
here.)

**Checks.**

- `(0, 1) ∪ (1, 2) ⊆ (0, 2)` at `λ = 4π²`: `N_D((0, 1)) = N_D((1, 2)) = 2` and
  `N_D((0, 2)) = 4`, with equality; at `λ = π²/2` the left side is `0 + 0` and the right side
  `1` (`λ₀((0, 2)) = π²/4`).
- Disjointness is needed: `U₁ = U₂ = (0, 1) ⊆ (0, 1)` at `λ = π²` would give `1 + 1 ≤ 1`.

### Examples

- On `(a, a + L)`, `λ_k = ((k + 1)π/L)²` (Tau Ceti `dirichletEigenvalue_laplacian_intervalDomain`),
  as 1.3 predicts from `λ_k((0, π)) = (k + 1)²` by a translation and a dilation.
- By 1.4 with one set, `Ω ⊆ Ω'` with `Ω'` bounded gives `N_D(Ω, λ) ≤ N_D(Ω', λ)`, hence, for
  nonempty `Ω`, `λ_k(Ω') ≤ λ_k(Ω)` (by Convention 3, `N_D(Ω', λ_k(Ω)) ≥ N_D(Ω, λ_k(Ω)) ≥ k + 1`):
  Tau Ceti's `dirichletEigenvalue_laplacian_le_of_domain_le` is this eigenvalue form.
  Nonemptiness is needed for the eigenvalue form: `λ_k(∅) = 0 < λ_k(Ω')`.

### Dependencies

Tau Ceti `Analysis/PDE/Spectrum/MinMax`, `Analysis/PDE/Spectrum/Mixed/MinMax`,
`Analysis/PDE/DirichletProblem/Poincare`,
`Analysis/Sobolev/W1p/{Basic, Zero, BoundaryPart, Extension, MeasurePreserving, ChangeOfVariables}`.

## Layer 2: boxes

Throughout, `Q = boxDomain a b` with `aᵢ < bᵢ` and `Lᵢ = bᵢ − aᵢ`, and for `m ∈ ℕ^d` let
`κ_m = Σᵢ (π mᵢ / Lᵢ)²`.

### 2.1 The Dirichlet count of a box

`dirichletCount_boxDomain`: `N_D(Q, λ) = #{m ∈ ℕ^d | every mᵢ ≥ 1, κ_m ≤ λ}` for every real `λ`.

Prior work: PaperLib enumerates the Dirichlet min–max eigenvalues of an open box as the
values `κ_m` in nondecreasing order, which gives this count (Scope).

*Route.* Tau Ceti supplies the sine modes of the box: for every `m` with every `mᵢ ≥ 1`,
`boxSineMode a b m (x) = ∏ᵢ sin(π mᵢ (xᵢ − aᵢ)/Lᵢ)` is the value of some `u_m ∈ H¹₀(Q)` with
`∫ ∇u_m · ∇v = κ_m ∫ u_m v` for every `v ∈ H¹₀(Q)`
(`exists_value_ae_eq_boxSineMode_and_energyFormH1_eq`), nonzero (it is continuous and positive
near the corner `a`), the modes are pairwise orthogonal in `L²(Q)`
(`setIntegral_boxSineMode_mul_boxSineMode_eq_zero`), and they are complete: a function
integrable on `Q`, in particular one in `L²(Q)` since `Q` is bounded, and orthogonal to every
mode vanishes (`ae_eq_zero_of_forall_setIntegral_mul_boxSineMode_eq_zero`). Only finitely many
`κ_m` lie below any bound (`κ_m ≤ λ` forces `mᵢ ≤ Lᵢ √λ / π`). Convention 8 (b) with
`Γ = frontier Q`, the `u_m` read in `H¹_{frontier Q}(Q) = H¹₀(Q)`, gives the count. The
resulting eigenvalues are those of Tau Ceti `isDirichletEigenvalue_laplacian_boxDomain_iff`, with
the multiplicities of `finrank_eigenspace_dirichletSolutionOperator_boxDomain`.

*Needs:* Tau Ceti `exists_value_ae_eq_boxSineMode_and_energyFormH1_eq`,
`setIntegral_boxSineMode_mul_boxSineMode_eq_zero`,
`ae_eq_zero_of_forall_setIntegral_mul_boxSineMode_eq_zero`, `w1pVanishingOnSubmodule_frontier`,
`mixedEigenvalue_frontier`, `mixedEigenvalue_laplacian_eq_of_complete`; Convention 8.

Source: Laugesen, pp. 16–17 (the rectangle eigenfunctions) and Proposition 2.1, p. 18 (the
count as lattice points), for `d = 2`; PDE §4.4 (products of sines on boxes). (Proved here.)

**Checks.**

- Unit square, `λ = 10π²`: the `m` are `(1,1), (1,2), (2,1), (2,2), (1,3), (3,1)`, so
  `N_D = 6`. The rectangle `(0, 1) × (0, 2)` has `λ₀ = π²(1 + 1/4) = 5π²/4`.
- `(0, π)²`: `κ_{(1,2)} = κ_{(2,1)} = 5`, so `λ₁ = λ₂ = 5` and multiplicity is counted.

### 2.2 The Neumann spectrum of a box

`exists_hilbertBasis_neumann_boxDomain`: the functions
`c_m(x) = ∏ᵢ √(εᵢ/Lᵢ) cos(π mᵢ (xᵢ − aᵢ)/Lᵢ)`, `m ∈ ℕ^d`, with `εᵢ = 1` if `mᵢ = 0` and `2`
otherwise, form an orthonormal basis of `L²(Q)`, and each is the value of some `u_m ∈ H¹_∅(Q)`
with `∫ ∇u_m · ∇v = κ_m ∫ c_m v` for every `v ∈ H¹_∅(Q)`.

`neumannCount_boxDomain`: `N_N(Q, λ) = #{m ∈ ℕ^d | κ_m ≤ λ}` for every real `λ`.

*Route.* `c_m` is the restriction to `Q` of `ψ c̃_m`, where `c̃_m` is the same trigonometric
product on `ℝ^d` and `ψ` is smooth with compact support and equal to `1` on a neighbourhood of
`closure Q`; this is a generator of `H¹_∅(Q)` (`closure ∅ = ∅`), as in Tau Ceti's
one-dimensional `exists_value_ae_eq_cos_and_inner_gradient_eq`. For a generator `v = φ|_Q`,
Fubini and integration by parts in each coordinate give
`∫_Q ∂ᵢc_m ∂ᵢφ = −∫_Q ∂ᵢ²c_m φ`, the boundary terms vanishing because
`∂ᵢc_m` contains `sin(π mᵢ (xᵢ − aᵢ)/Lᵢ)`, which is `0` at `xᵢ = aᵢ` and `xᵢ = bᵢ`; summing,
`∫ ∇c_m · ∇φ = κ_m ∫ c_m φ`. Both sides are continuous in `v` for the `W^{1,2}(Q)` norm, so the
identity extends to the closure `H¹_∅(Q)`. Orthonormality is Fubini. Completeness: in one
dimension a function integrable on `(a, b]` and orthogonal to every `cos(π m (x − a)/L)`,
`m ≥ 0`, vanishes (Tau Ceti `ae_eq_zero_of_forall_integral_mul_cos_eq_zero`); the induction on
`d` with Fubini is the one of Tau Ceti's `ae_eq_zero_of_forall_setIntegral_mul_prod_sin_eq_zero`
with cosines in place of sines. Only finitely many `κ_m` lie below any bound, so Convention 8
(b) with `Γ = ∅` gives the count. For `d = 1` the eigenvalue form `μ_k = (kπ/L)²` is Tau Ceti
`mixedEigenvalue_laplacian_intervalDomain_empty`, on `intervalDomain a b`.

*Needs:* Tau Ceti `ae_eq_zero_of_forall_integral_mul_cos_eq_zero`,
`mixedEigenvalue_laplacian_eq_of_complete`; Mathlib
`intervalIntegral.integral_mul_deriv_eq_deriv_mul`; Convention 8.

Source: Laugesen, p. 17 (Neumann eigenfunctions of the rectangle, `d = 2`). (Proved here.)

**Checks.**

- Unit square, `λ = 10π²`: the six `m` of 2.1 and the seven `(0,0), (0,1), (1,0), (0,2), (2,0),
  (0,3), (3,0)`, so `N_N = 13`.
- `μ₀(Q) = 0` with `c₀ = |Q|^(−1/2)` (also Tau Ceti `mixedEigenvalue_laplacian_empty_zero`), and
  `μ₁` of the unit square is `π²`, with multiplicity `2`.
- The normalization: `∫₀¹ cos²(πx) dx = 1/2` and `∫₀¹ 1 dx = 1`, so `ε = 2` and `ε = 1`.

### 2.3 Bracketing from outside

`dirichletCount_le_sum_neumannCount`: if finitely many pairwise disjoint open boxes `Q_i` cover
the open set `Ω` up to a null set, `|Ω \ ⋃ Q_i| = 0`, then `N_D(Ω, λ) ≤ Σ_i N_N(Q_i, λ)` for
every real `λ`.

Prior work: PaperLib proves the eigenvalue form of this inequality for covers by grid cubes of
one side length, with the Neumann count written as a lattice count, and Neumann subadditivity
only under a compact-embedding hypothesis on `Ω` (Scope).

*Route.* Empty boxes contribute `0` on the right (Convention 4) and cover nothing, so let every
`Q_i` be nonempty. `Ω \ closure(⋃ Q_i)` is open and null, hence empty, so `Ω` is bounded. If
`Ω = ∅` the left side is `0`. Otherwise let `M = N_D(Ω, λ)` and suppose `M > S = Σ_i N_N(Q_i, λ)`.
Then `M ≥ 1`, and Convention 3 gives `λ_{M−1}(Ω) ≤ λ` and, by `isLeast_dirichletEigenvalue`, a
subspace `W ⊆ H¹₀(Ω)` whose values have dimension at least `M` with `∫ |∇w|² ≤ λ ∫ w²` on `W`.
For `w ∈ W` let `ŵ ∈ W^{1,2}(ℝ^d)` be its extension by zero (`W1p0.extendByZeroL` to `⊤`) and
`w_i` the restriction of `ŵ` to `Q_i` (Tau Ceti `W1p.restrictL`). Each `w_i` lies in
`H¹_∅(Q_i)`: `w` is a `W^{1,2}` limit of test functions of `Ω`, whose zero extensions are smooth
with compact support on `ℝ^d`, and restriction after extension is continuous. The value and
gradient of `ŵ` vanish almost everywhere off `Ω`, and `|Ω \ ⋃ Q_i| = 0` with the `Q_i` disjoint,
so `∫ w² = Σ_i ∫ w_i²` and `∫ |∇w|² = Σ_i ∫ |∇w_i|²`. Let `Z ⊆ L²(ℝ^d)` be the span of the zero
extensions of the basis functions `c^i_m` of 2.2 with `κ^i_m ≤ λ`; by 2.2 its dimension is `S`.
The values `ŵ`, `w ∈ W`, span a space of dimension at least `M > S`, so some `w ∈ W` has `ŵ ≠ 0`
orthogonal to `Z`. Then each `w_i` is orthogonal to the `c^i_m` with `κ^i_m ≤ λ`, and Convention
8 (a) for the basis of 2.2, with `c = κ*_i` the least `κ^i_m` above `λ`, gives
`∫ |∇w_i|² ≥ κ*_i ∫ w_i²` with `κ*_i > λ`. Summing, `∫ |∇w|² ≥ Σ_i κ*_i ∫ w_i² > λ ∫ w²` since
some `∫ w_i² > 0`, a contradiction.

The route uses of each `Q_i` only that it is open, that restrictions land in `H¹_∅(Q_i)`, and
that `H¹_∅(Q_i)` carries a complete family of Neumann eigenfunctions as in Convention 8; it
proves the same inequality for finitely many pairwise disjoint open pieces with that property
covering `Ω` up to a null set, of which boxes are the instance stated here.

*Needs:* §2.2; Tau Ceti `isLeast_dirichletEigenvalue`, `monotone_dirichletEigenvalue`,
`tendsto_dirichletEigenvalue_atTop`, `exists_isCoercive_laplacian_of_isBounded`,
`W1p0.extendByZeroL`, `W1p.restrictL` and their value and gradient lemmas; Convention 8.

Source: Laugesen, Theorems 10.1 and 10.3, pp. 58–61, and the chain displayed on p. 64;
Boulton–Levitin, display (3.7), p. 39. (Proved here.)

**Checks.**

- `Ω = (0, 2) × (0, 1)` covered by `(0, 1)²` and `(1, 2) × (0, 1)` (the segment `{1} × (0, 1)`
  is null): at `λ = 10π²`, `N_D(Ω) = 12 ≤ 2 · 13 = 26`, and 1.4 gives `2 · 6 = 12 ≤ 12`.
- The covering is needed: `Ω = (0, 2)` and the single box `(0, 1)` at `λ = 4π²` give
  `N_D(Ω) = 4 > N_N((0, 1)) = 3`; here `|Ω \ (0, 1)| = 1`.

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

*Needs:* §2.1, §2.2; Mathlib `MeasureTheory.Measure.addHaar_image_linearMap`,
`EuclideanSpace.volume_closedBall`.

Source: Laugesen, proof of Proposition 2.1, pp. 18–19 (the Dirichlet inequality
`N(α) ≤ Area · α/(4π)` for rectangles), and Chapter 12, pp. 66–67 (Pólya's Dirichlet inequality
and Kellner's Neumann inequality for tiling domains of the plane, of which rectangles are
examples). (Proved here.)

**Checks.**

- Unit square, `λ = 10π²`: `weylTerm = π · 1 · (√10/2)² = 5π/2`, and `6 ≤ 5π/2 ≤ 13`.
- `d = 1`, `Q = (0, L)`, `λ = (kπ/L)²` with `k ≥ 1`: `N_D = k`, `weylTerm = 2L · k/(2L) = k`,
  `N_N = k + 1`; the left inequality is an equality, so it cannot be made strict.
- `λ = 0`: `N_D = 0 = weylTerm`, `N_N = 1` (the constants).

### 2.5 Weyl's law for boxes

`tendsto_count_boxDomain`: `N_D(Q, λ)/√λ^d` and `N_N(Q, λ)/√λ^d` both tend to
`ω_d |Q| / (2π)^d` as `λ → ∞`.

Prior work: the Dirichlet half is the case of a box of PaperLib's Weyl law (3.1); the Neumann
half was not found outside (Scope).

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

*Needs:* §2.1, §2.2, §2.4; Mathlib `ZLattice.covolume.tendsto_card_le_div`,
`ZLattice.covolume_eq_det`, `Convex.addHaar_frontier`, `PiLp.volume_preserving_ofLp`.

Source: Laugesen, Proposition 2.1, p. 18 (`d = 2`); Boulton–Levitin, §3.2.1 and Theorem 3.2.3,
pp. 36–37 (the constant `(2π)^(−d) ω_d` in every dimension). (Proved here.)

**Checks.**

- Unit square at `λ = sπ²` for `s = 10², 10³, 10⁴`: the lattice counts are `N_D = 69, 756, 7754`
  and `N_N = 90, 819, 7955`, against `weylTerm = πs/4 = 25π, 250π, 2500π`; the ratios
  `N_D/weylTerm` are about `0.88, 0.96, 0.99` and `N_N/weylTerm` about `1.15, 1.04, 1.01`.

### Examples

- The unit cube in `ℝ³` at `λ = 3π²`: `N_D = 1` (only `m = (1,1,1)`), `N_N = 1 + 3 + 3 + 1 = 8`
  (`m ∈ {0,1}³`), and `weylTerm = (4π/3)(√3/2)³ = π√3/2`, between them.

### Dependencies

Tau Ceti `Analysis/PDE/Spectrum/{MinMax, Box}`, `Analysis/PDE/Spectrum/Mixed/MinMax`,
`Analysis/PDE/DirichletProblem/Poincare`, `Analysis/Fourier/SineCosineSeries`,
`Analysis/Sobolev/W1p/{BoundaryPart, Extension, Restriction}`; Mathlib's lattice-point counting
(`Algebra/Module/ZLattice/Covolume`), convex sets and Haar measure.

## Layer 3: Weyl's law and Pólya's inequality

Write `C_d = ω_d / (2π)^d`.

### 3.1 Weyl's law

`tendsto_dirichletCount`: for a bounded open `Ω` with `|frontier Ω| = 0`,
`N_D(Ω, λ)/√λ^d → C_d |Ω|` as `λ → ∞`.

Prior work: PaperLib proves this theorem, with the same hypotheses, for its own min–max
eigenvalues (Scope).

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

*Needs:* §1.4, §2.3, §2.5; Mathlib `tendsto_measure_iUnion_atTop`,
`tendsto_measure_iInter_atTop`, `Metric.mem_closure_iff_infDist_zero`,
`closure_eq_self_union_frontier`.

Source: Laugesen, Theorem 11.1 and its proof, pp. 63–65 (`d = 2` proved, bounded domains with
piecewise smooth boundary); Boulton–Levitin, Theorem 3.2.3 and §3.2.2, pp. 37–39 (the cube
covering, `d = 2`); Azarfar, Theorem 5, p. 6, with the definition on p. 5 (every `d`, for
contented domains, those whose inner and outer dyadic cube volumes both tend to `|Ω|`, which
moreover satisfy the segment property). The route above shows that `|frontier Ω| = 0` gives
those two limits, and it compares with Neumann eigenvalues of cubes only, so no boundary
regularity is used. (Proved here.)

**Checks.**

- `Ω = ∅`: both sides are `0`.
- `Ω = (0, 1) ∪ (1, 2)` (frontier `{0, 1, 2}`), `λ ≥ 0`: 1.4 and 2.3 with the boxes `(0, 1)`
  and `(1, 2)` give `2⌊√λ/π⌋ ≤ N_D(Ω, λ) ≤ 2⌊√λ/π⌋ + 2`, and both bounds divided by `√λ`
  tend to `2/π = C₁ · 2`, with `C₁ = ω₁/(2π) = 1/π`.

### 3.2 Weyl's law, eigenvalue form

`tendsto_dirichletEigenvalue`: for a nonempty bounded open `Ω` with `|frontier Ω| = 0`,
`λ_k(Ω)/(k + 1)^(2/d) → 4π² / (ω_d |Ω|)^(2/d)` as `k → ∞`.

Prior work: PaperLib proves this theorem, with the same hypotheses and an arbitrary index
shift, for its own min–max eigenvalues (Scope).

*Route.* `c = C_d |Ω| > 0` since a nonempty open set has positive volume. Fix `ε ∈ (0, 1)`. By
3.1 there is `Λ` with `(1 − ε) c √λ^d < N_D(Ω, λ) < (1 + ε) c √λ^d` for `λ ≥ Λ`, and by
Convention 3 (`tendsto_dirichletEigenvalue_atTop`, `monotone_dirichletEigenvalue`) `λ_k → ∞`
and `λ_k` is nondecreasing, and every set counted by `N_D(Ω, ·)` is finite. Since
`λ₀, …, λ_k ≤ λ_k`, `N_D(Ω, λ_k) ≥ k + 1`, so `k + 1 < (1 + ε) c √λ_k^d` for large `k`. For
`0 < δ` with `λ_k − δ ≥ Λ`, the indices `j` with `λ_j ≤ λ_k − δ` are among `j < k`, so
`(1 − ε) c √(λ_k − δ)^d < k`; letting `δ → 0`, `(1 − ε) c √λ_k^d ≤ k < k + 1`. Hence
`((k + 1)/((1 + ε) c))^(2/d) < λ_k ≤ ((k + 1)/((1 − ε) c))^(2/d)` for large `k`, and
`c^(−2/d) = (2π)² / (ω_d |Ω|)^(2/d)`.

*Needs:* §3.1; Tau Ceti `monotone_dirichletEigenvalue`, `tendsto_dirichletEigenvalue_atTop`,
`exists_isCoercive_laplacian_of_isBounded`.

Source: Laugesen, Lemma 2.2, pp. 19–20 (inversion of asymptotics, exponent `1`), and Theorem
11.1, p. 63 (the eigenvalue form); Boulton–Levitin, display (4.5), p. 55. (Proved here.)

**Checks.**

- `Ω = (0, π)`, `d = 1`: `λ_k = (k + 1)²`, `ω₁ |Ω| = 2π`, and `4π²/(2π)² = 1`; the ratio is `1`
  for every `k`.
- Unit square: the limit is `4π²/π = 4π`, and the ordered eigenvalues begin
  `2π², 5π², 5π², 8π², 10π², 10π²` (2.1).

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
1.3 (with `Γ = frontier Ω`, `frontier gᵢ(Ω) = gᵢ(frontier Ω)` and `mixedEigenvalue_frontier`) and
2.4,
`#I_R · N_D(Ω, λ) = Σ_{I_R} N_D(gᵢ(Ω), λ) ≤ N_D(Q_R, λ) ≤ weylTerm n (2R)^d λ`. Dividing,
`N_D(Ω, λ) ≤ weylTerm n V λ · (R/(R − D))^d`, and `R → ∞` gives the counting form (the Weyl
term is linear in `V`). For the eigenvalue form, Convention 3 (`monotone_dirichletEigenvalue`,
`tendsto_dirichletEigenvalue_atTop`, `dirichletEigenvalue_pos`) gives `N_D(Ω, λ_k) ≥ k + 1` and
`λ_k > 0`, so `k + 1 ≤ ω_d V (√λ_k/(2π))^d`; solve for `λ_k`.

*Needs:* §1.3, §1.4, §2.4; Tau Ceti `AffineIsometryEquiv.measurePreserving`,
`mixedEigenvalue_frontier`, `monotone_dirichletEigenvalue`, `tendsto_dirichletEigenvalue_atTop`,
`dirichletEigenvalue_pos`, `exists_isCoercive_laplacian_of_isBounded`.

Source: Pólya's theorem as stated by Laugesen, p. 66 (plane, tiling domains),
Filonov–Levitin–Polterovich–Sher, p. 3 (every dimension, `ℝ^d` covered up to a null set by
disjoint copies), and Freitas–Lagacé–Payette, Definition 1.6, p. 6, and Corollary 1.9, p. 7
(`d ≥ 2`, proved through their Theorem 1.8). The route above is a direct rescaling argument.
(Proved here.)

**Checks.**

- Unit square, `k = 0`: `4π² · 1/π = 4π ≤ λ₀ = 2π²`; `k = 5`: `24π ≈ 75.4 ≤ λ₅ = 10π² ≈ 98.7`.
- `d = 1`, `Ω = (0, L)` (a tile under the translations by `jL`, `j ∈ ℤ`, enumerated by `ℕ`):
  `4π²((k + 1)/(2L))² = ((k + 1)π/L)² = λ_k`, equality for every `k`.

### Examples

- Every box tiles `ℝ^d` by translations, so 3.3 contains the Dirichlet half of 2.4; equilateral
  triangles and regular hexagons tile the plane, so `λ_k ≥ 4π(k + 1)/|Ω|` holds for them.

### Dependencies

Layers 1 and 2; Tau Ceti `Analysis/PDE/Spectrum/MinMax`, `Analysis/PDE/Spectrum/Mixed/MinMax`;
Mathlib's measure continuity and metric diameter.

## Scope and ownership

**This roadmap owns** the Dirichlet and Neumann counting functions, the invariance and scaling
of the min–max values (1.3), bracketing from inside and by Neumann boxes from outside (1.4,
2.3), the Dirichlet and Neumann spectra of boxes as lattice counts (2.1–2.2), Pólya's
inequalities and Weyl's law for boxes (2.4–2.5), Weyl's law for bounded open sets with null
frontier in counting and eigenvalue form (3.1–3.2), and Pólya's inequality for tiles (3.3).

**In Tau Ceti and not restated.** The spaces `H¹₀(Ω)` and `H¹_Γ(Ω)`, the min–max eigenvalues
`dirichletEigenvalue` and `mixedEigenvalue`, and boxes `boxDomain` are Tau Ceti's, as are, on
every nonempty bounded open set with no boundary regularity, the Dirichlet eigenbasis in
min–max order and the Dirichlet spectrum in min–max form (Convention 3); the sine eigenfunctions
of boxes with their completeness, orthogonality, spectrum and multiplicities; the eigenvalue
form of 2.1 and 2.2 for `d = 1` (`dirichletEigenvalue_laplacian_intervalDomain`,
`mixedEigenvalue_laplacian_intervalDomain_empty`); the min–max principle for a complete family
of eigenfunctions used by Convention 8; and domain monotonicity of every `λ_k`
(`dirichletEigenvalue_laplacian_le_of_domain_le`), the eigenvalue form of the one-set case of
1.4.

**Stated by other roadmaps and not restated.** [PDE](../PDE/README.md) specifies `H¹_Γ(Ω)`
(§1.8), the Dirichlet spectrum as a sequence with domain monotonicity and the product
eigenfunctions of boxes (§4.4), and the mixed and Neumann spectra (§4.6); the Tau Ceti
declarations above implement them, and its §4.4 says that Weyl's law is not a target there.
[VariationalMethods](../VariationalMethods/README.md) owns Courant–Fischer for compact form pairs
(§4.4); Convention 8 uses Tau Ceti's min–max principle for the min–max values of `−Δ`.
FirstDirichletEigenvalueAndFaberKrahn studies the first eigenvalue as an `[0, ∞]`-valued infimum
of Rayleigh quotients over test functions, with its own similarity law; 1.3 here concerns every
`λ_k` of the min–max definition.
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
excluding use for developing machine-learning models; commit `f99a5a5dc`) defines, in its file
MathlibExt/Analysis/InnerProductSpace/DirichletSpectrum.lean, a min–max value over test
functions (DirichletLaplacian.variationalEigenvalue in that repository), a semiclassical counting
coefficient and a Pólya eigenvalue benchmark, in NeumannPolyaBenchmark.lean a Neumann benchmark
with an index-shift identity (EuclideanLaplacian.neumannPolyaEigenvalueBenchmark in that
repository), and in DiscreteSpectrum.lean an abstract counting function with strict inequality;
it states no Weyl or Pólya theorem. lean-dojo/PDEAtlas (Apache-2.0; commit `bf5510816`) proves,
in its file PDE/Elliptic/Variational/OrderedDirichletSpectrum.lean
(exists_ordered_hilbertBasis_variableCoeff_eigenfunctions in that repository, no `sorry` in the
file), for symmetric uniformly elliptic coefficients on a nonempty bounded open set with no
boundary regularity, an ordered `L²` basis of Dirichlet eigenfunctions with eigenvalues tending
to infinity, each the least Rayleigh bound on `(k + 1)`-dimensional subspaces of its own `H¹₀`:
in its own encoding, the content of the Tau Ceti theorems of Convention 3, which this roadmap
uses. The personal repository 486ben/LEAN (commit `e2a50a48a`, file `Wey Law lean 4`) sketches
Weyl's law for rectangles, finite unions of rectangles and bounded planar domains with
placeholder definitions (the rectangle counting function is defined as `0`) and `sorry` proofs.
google-deepmind/formal-papers (PaperLib; Apache-2.0), in its directory
PaperLib/Analysis/Spectral/DirichletMaxMin/ (no `sorry` there), defines max–min Dirichlet
eigenvalues on `H¹₀(Ω)` of every open `Ω ⊆ ℝ^d` (dirichletVariationalEigenvalue, indexed from
`1`), a counting function and Neumann eigenvalues, and proves, for these:

- Weyl's law, 3.1, for a bounded open `Ω` with null frontier (tendsto_dirichletCountingLe_div_rpow
  in WeylLaw.lean), and its eigenvalue form, 3.2, for nonempty such `Ω` and every index shift
  (tendsto_dirichletVariationalEigenvalue_div_rpow_offset);
- bracketing from inside, 1.4, for nonempty pieces and `d ≥ 1`
  (sum_dirichletCountingLe_le_of_pairwiseDisjoint in Polya.lean);
- invariance under affine isometries and scaling by `t > 0` of the Dirichlet eigenvalues and of
  the Dirichlet and Neumann counting functions (Scaling.lean): 1.3 for `Γ` the whole frontier
  and for `Γ` empty, not for other boundary parts;
- the Dirichlet spectrum of an open box enumerated in nondecreasing order
  (exists_openBox_variationalEigenvalue_eq in WeylBounds.lean), equivalent to 2.1;
- bracketing from outside: for a cover of `Ω` up to a null set by `K` grid cubes of side `r`,
  `λ` is at most the eigenvalue of index `K · M(λ) + 1` (numbered from `1`), where `M(λ)` counts
  the `m ∈ ℕ^d` with `π² Σ mᵢ² < λ r²`
  (le_dirichletVariationalEigenvalue_of_scaledUnitOpenCube_cover in WeylBracketing.lean), and
  `N_D ≤ N_N` and Neumann subadditivity under a compact-embedding hypothesis (Polya.lean): part
  of 2.3, for grid cubes;
- Pólya's inequality only as a transfer (SatisfiesPolyaDirichlet.of_isCongruentOpenTiling): if
  `Ω` satisfies it and finitely many congruent copies of `Ω'` tile `Ω`, then `Ω'` satisfies it.

Not found there or elsewhere: Pólya's inequalities for boxes (2.4) and for tiles of `ℝ^d` (3.3),
the Neumann spectrum of boxes (2.2) and the Neumann half of 2.5, and 1.3 for general `Γ`.
google-deepmind/formal-papers-2022 (Apache-2.0), directory arxiv/2203.07696/, proves Pólya's
inequalities for balls and for some sectors and spherical cones (Filonov, Levitin, Polterovich
and Sher), sets that are not tiles of `ℝ^d` and are outside this roadmap. The eigenvalues here
are Tau Ceti's, and the definitions of this roadmap are not taken from any of these.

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

- `TauCeti.W1pVanishingOn`, `TauCeti.w1pVanishingOnSubmodule` and
  `TauCeti.w1pVanishingOnSubmodule_frontier` (`Analysis/Sobolev/W1p/BoundaryPart.lean`): the space
  `H¹_Γ(Ω)`, for every open `Ω` and every set `Γ`, and `H¹_{frontier Ω}(Ω) = H¹₀(Ω)` for every
  open `Ω` and every `p`; `TauCeti.W1p0` (`Analysis/Sobolev/W1p/Zero.lean`) is `H¹₀(Ω)`.
- `TauCeti.PDE.dirichletEigenvalue mu Ω a b c k` (`Analysis/PDE/Spectrum/MinMax.lean`): the
  min–max value over `H¹₀(Ω)`, indexed from `0`. In the same file, for a finite nonempty index
  type, `mu` an additive Haar measure, coefficients with `hcoeff` (the energy integrand in `L^∞`),
  `IsCoercive (energyFormH1L0 hcoeff)`, `Ω` bounded and nonempty, and a symmetric energy form on
  `H¹₀(Ω)`: `TauCeti.PDE.exists_hilbertBasis_dirichletEigenvalue` (an orthonormal basis of
  `L²(Ω)` of values of `u_k ∈ H¹₀(Ω)` with `a(u_k, v) = λ_k ⟪u_k, v⟫` for every `v`),
  `TauCeti.PDE.isLeast_dirichletEigenvalue` (the infimum is attained),
  `TauCeti.PDE.monotone_dirichletEigenvalue`, `TauCeti.PDE.tendsto_dirichletEigenvalue_atTop`,
  `TauCeti.PDE.dirichletEigenvalue_pos` and
  `TauCeti.PDE.isDirichletEigenvalue_iff_exists_dirichletEigenvalue_eq` (the `λ_k` are exactly
  the `κ` with `IsDirichletEigenvalue mu Ω a b c κ`).
  `TauCeti.PDE.dirichletEigenvalue_laplacian_le_of_domain_le`: for open `U ⊆ Ω ⊆ ℝ^{n+1}` with
  `U` nonempty and `Ω` bounded, `λ_k(Ω) ≤ λ_k(U)` for `−Δ`.
- `TauCeti.PDE.exists_isCoercive_laplacian_of_isBounded`
  (`Analysis/PDE/DirichletProblem/Poincare.lean`): for bounded open `Ω ⊆ ℝ^{n+1}`, the `L^∞`
  condition and coercivity on `H¹₀(Ω)` for the coefficients `(fun _ ↦ 1) 0 0`.
  `TauCeti.PDE.energyFormH1_one_zero_zero_comm` (`Analysis/PDE/DirichletProblem.lean`): the
  energy form of `−Δ` is symmetric on `W^{1,2}(Ω)`.
- `TauCeti.PDE.mixedEigenvalue mu Ω Γ a b c k`, `TauCeti.PDE.mixedEigenvalue_def`,
  `TauCeti.PDE.mixedEigenvalue_frontier` (no hypothesis: at `Γ = frontier Ω` it is
  `dirichletEigenvalue`), `TauCeti.PDE.mixedEigenvalue_laplacian_nonneg` (for `−Δ`, every value
  is `≥ 0`, no hypothesis) and `TauCeti.PDE.mixedEigenvalue_laplacian_eq_of_complete`
  (`Analysis/PDE/Spectrum/Mixed/MinMax.lean`): for `w_k ∈ H¹_Γ(Ω)`, `k ∈ ℕ`, with nonzero,
  pairwise orthogonal values `F_k`, complete in `L²(Ω)`, and `⟪∇w_k, ∇v⟫ = κ_k ⟪w_k, v⟫` for
  every `v ∈ H¹_Γ(Ω)` with `κ` nondecreasing, `mixedEigenvalue mu Ω Γ (fun _ ↦ 1) 0 0 k = κ_k`;
  no Rellich property.
- `TauCeti.mul_norm_sq_le_re_apply_self_of_forall_inner_eq_zero` and
  `TauCeti.isLeast_minMax_of_hilbertBasis` (`Analysis/InnerProductSpace/Variational/MinMax.lean`):
  for a symmetric form `B` with `B v v ≥ 0` and a Hilbert basis `e_j = J u_j` of eigenvectors,
  `B u_j v = κ_j ⟪e_j, J v⟫`, the bound `c ‖J v‖² ≤ B v v` when `J v` is orthogonal to every
  `e_j` with `κ_j < c` (any index type), and the min–max principle (index `ℕ`, `κ`
  nondecreasing).
- `TauCeti.PDE.dirichletEigenvalue_laplacian_intervalDomain`
  (`Analysis/PDE/Spectrum/Interval/SineBasis.lean`): for `a ≤ b`, the `k`-th Dirichlet min–max
  value of `−Δ` on `intervalDomain a b` is `((k + 1)π/(b − a))²`.
  `TauCeti.PDE.mixedEigenvalue_laplacian_intervalDomain_empty`
  (`Analysis/PDE/Spectrum/Mixed/Interval.lean`): for `a < b`, the `k`-th Neumann min–max value is
  `(kπ/(b − a))²`. `TauCeti.PDE.mixedEigenvalue_laplacian_empty_zero`
  (`Analysis/PDE/Spectrum/Mixed/ZeroEnergy.lean`): `μ₀(Ω) = 0` on nonempty bounded `Ω`.
- `TauCeti.PDE.boxDomain a b` (`Analysis/PDE/Spectrum/Box.lean`): the open box `∏ (aᵢ, bᵢ)` for
  any finite index type. In the same file, for `aᵢ < bᵢ` and any additive Haar measure:
  `TauCeti.PDE.exists_value_ae_eq_boxSineMode_and_energyFormH1_eq` (the sine product
  `boxSineMode a b m` is the value of some `u ∈ H¹₀` with `a(u, v) = Σ (mᵢπ/(bᵢ − aᵢ))² ⟪u, v⟫`),
  `TauCeti.PDE.setIntegral_boxSineMode_mul_boxSineMode_eq_zero` (distinct modes are orthogonal; no
  hypothesis on `a`, `b`), `TauCeti.PDE.ae_eq_zero_of_forall_setIntegral_mul_boxSineMode_eq_zero`
  (a function integrable on the box and orthogonal to every mode with positive indices vanishes;
  no hypothesis on `a`, `b`), `TauCeti.PDE.isDirichletEigenvalue_laplacian_boxDomain_iff` (the
  Dirichlet eigenvalues are the `Σ (mᵢπ/(bᵢ − aᵢ))²`, every `mᵢ ≥ 1`) and
  `TauCeti.PDE.finrank_eigenspace_dirichletSolutionOperator_boxDomain` (the multiplicity of `κ`
  is the number of such `m` with that sum).
- `TauCeti.ae_eq_zero_of_forall_integral_mul_cos_eq_zero` and
  `TauCeti.ae_eq_zero_of_forall_setIntegral_mul_prod_sin_eq_zero`
  (`Analysis/Fourier/SineCosineSeries.lean`): a function integrable on `(a, b]` and orthogonal to
  every `cos(kπ(x − a)/(b − a))`, `k ≥ 0`, vanishes almost everywhere there; the sine products are
  complete on a box. `TauCeti.PDE.exists_value_ae_eq_cos_and_inner_gradient_eq`
  (`Analysis/PDE/Spectrum/Interval/Basic.lean`): for `a < b`, the cosine modes are weak Neumann
  eigenfunctions in `H¹_∅(a, b)`.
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
