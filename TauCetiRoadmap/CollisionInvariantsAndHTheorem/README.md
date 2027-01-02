# Roadmap: collision invariants and the H-theorem

**Summary.** Let `(v, w) ↦ (v′, w′)` run through the maps of `ℝ^d × ℝ^d` that preserve `mv + m′w`
and `m|v|² + m′|w|²`, for given positive numbers `m` and `m′`. This roadmap determines the
measurable solutions of the functional equation `ψ(v′) + φ(w′) = ψ(v) + φ(w)`, and of the
corresponding system for a family of functions `ψ_i` with numbers `m_i`. In the kinetic theory of
gases such a map is a collision of two particles, the `m_i` are the masses of several species, and
the solutions are the conserved quantities. From the solution the roadmap derives the equality case
of Boltzmann's H-theorem and the kernel of the linearized collision operators. It treats the
Boltzmann operator for general kernels and the Landau operator for general weights together, in
every dimension `d ≥ 2`. Its main theorems are the following.

- Let `g` be a map of a vector space of dimension at least two into itself such that `g(v) − g(w)`
  is a multiple of `v − w` for all `v` and `w`. Then `g(v) = a + cv`. On a real vector space with an
  s-finite measure that charges no line, the same holds almost everywhere when the hypothesis holds
  for almost all pairs. It holds for a family of maps on `ℝ^d`, for Lebesgue measure, in which only
  members `g_i(v)` and `g_j(w)` of a connected set of pairs are compared, even when no member is
  compared with itself.
- Let the measurable functions `ψ_i` satisfy `ψ_i(v′) + ψ_j(w′) = ψ_i(v) + ψ_j(w)` for almost all
  collisions, for the pairs `(i, j)` of a set in which every index occurs and which connects all
  indices. Then `ψ_i(v) = α_i + m_i(b·v + c|v|²)` almost everywhere, with `b` and `c` independent of
  `i`.
- Under the same condition on the pairs, and for kernels that are positive on a set of angles of
  positive measure (Boltzmann) or at almost every distance (Landau), integrable densities `f_i ≥ 0`,
  none of them zero, have vanishing entropy production exactly when they are Maxwellians, which are
  multiples of the Gaussian densities with covariance `(m_iβ)⁻¹I`, with one `β` and one mean. For
  the Boltzmann operator this needs no regularity, moments or positivity of the densities; for the
  Landau operator the densities have locally integrable weak gradients.
- Under the same conditions on the pairs and the kernels, the quadratic form of the linearized
  operators vanishes exactly at the solutions `ψ_i` of the second item. For finitely many species
  they form a space of dimension `d + 1` plus the number of species.

The roadmap builds on three others.
[FluidMechanicsAndKineticTheoryDictionary](../FluidMechanicsAndKineticTheoryDictionary/README.md)
defines the Boltzmann and Landau operators for one species, with their kernels, and states no
theorem about entropy.
[HardSphereDynamicsAndKineticLimits](../HardSphereDynamicsAndKineticLimits/README.md) supplies
Maxwellians and the elastic collision map, proves that the span of `1`, `v_1`, …, `v_d` and `|v|²`
is conserved, and leaves the converse to a roadmap on the Boltzmann equation.
[SpecialFunctionsHigherSpheres](../SpecialFunctionsHigherSpheres/README.md) supplies the Funk–Hecke
formula, by which a collision law for a set of angles of positive measure extends to all angles.

Layer 1 treats maps with parallel increments and is independent of kinetic theory. Layer 2
determines the collision invariants and the densities whose products are invariant. Layer 3 proves
the H-theorem with its equality case. Layer 4 defines the quadratic forms of the linearized
operators, with their finite-energy space, and determines their kernel.

## Conventions

- **Space and measure.** `E = ℝ^d` is `EuclideanSpace ℝ (Fin d)` with Lebesgue measure, `d ≥ 2`
  unless stated otherwise. `dσ` is the sphere measure of Lebesgue measure,
  `MeasureTheory.Measure.toSphere`, of total mass `|S^(d−1)|`.
- **Species.** `ι` is an index type, finite wherever a sum over it occurs, with numbers `m_i > 0`,
  called masses. Its elements are called species, as they are species of particles in applications.
  A relation `r` on `ι` says which species are compared; it may relate a species to itself. The
  *connection hypothesis* on `r` is: every species is related, in one order or the other, to some
  species, and `r` generates a single equivalence class (Mathlib `Relation.EqvGen`). The first part
  follows from the second if there are at least two species; for one species it says that the
  species is related to itself. Witness: if `r` relates only `1` to `2`, the hypothesis holds for
  `ι = {1, 2}`.
- **Collisions.** `z = v − w` is the relative velocity, and `σ ∈ S^(d−1)` is its direction after the
  collision. With `c = (m_i v + m_j w)/(m_i + m_j)`, `v′ = c + (m_j/(m_i + m_j))|z|σ` and
  `w′ = c − (m_i/(m_i + m_j))|z|σ`. For equal masses this is the σ-representation of
  FluidMechanicsAndKineticTheoryDictionary. The deflection angle is given by `cos θ = ⟨z/|z|, σ⟩`.
  Witness: masses `1` and `3`, `v = (1, 0)`, `w = 0`, `σ = (0, 1)` give `v′ = (1/4, 3/4)`,
  `w′ = (1/4, −1/4)`.
- **Maxwellians.** The Maxwellian of particle mass `m`, number density `ρ`, inverse temperature `β`
  and mean velocity `u` is `ρ(mβ/2π)^(d/2) e^(−mβ|v − u|²/2)`. It is `ρ` times the probability
  density `M_{mβ,u}` of HardSphereDynamicsAndKineticLimits §9.1, and for `m = 1` the Maxwellian of
  mass `ρ` of §9.7 there. Densities `f_i` are *common Maxwellians*
  (`IsCommonMaxwellian`) if `f_i` is almost everywhere such a Maxwellian of mass `m_i` and some
  density `ρ_i > 0`, with `β` and `u` independent of `i`.
- **Kernels.** The Boltzmann kernels are measurable functions `B_ij(r, cos θ) ∈ [0, ∞]`. The Landau
  kernels are `a_ij(z) = α_ij(|z|)(|z|²I − z ⊗ z)` with measurable weights `α_ij ≥ 0`, as in
  FluidMechanicsAndKineticTheoryDictionary §6.4. Coupling constants are part of `B_ij` and `α_ij`.
  In integrands `0 · ∞ = 0`. Sums over pairs run over ordered pairs `(i, j)`, and `B_ij = B_ji`,
  `α_ij = α_ji` where a conservation law or an entropy identity is stated. In `d = 3` the Coulomb
  interaction is `α(r) = r^(−3)`.
- **Signs.** Entropy productions and the quadratic forms of the linearized operators are
  nonnegative, with values in `[0, ∞]`. `H(f) = ∫ f log f`, so `H` decreases.
- **Parallel.** `x ∥ z` means `x = kz` for a real `k`; so `0 ∥ z`, and `x ∥ 0` only for `x = 0`.

## Layer 1: maps with parallel increments

### 1.1 All pairs

- **The characterization** (`parallel_increments_iff`). Let `V` be a vector space of dimension at
  least two over a division ring `K`, and `g : V → V`. Then `g(v) − g(w) ∈ K(v − w)` for all `v, w`
  if and only if there are `a ∈ V` and `c ∈ K` with `g(v) = a + cv` for all `v`. Route: subtract
  `g(0)`, so that `g(v) = c(v)v`; for linearly independent `v, w` compare the coefficients of `v`
  and `w` in `c(v)v − c(w)w = k(v − w)` to get `c(v) = c(w)`; for dependent nonzero `v, w` pass
  through a third vector that is independent of both.
- For a linear map `g` this is the statement that a linear map which maps every vector to a multiple
  of itself is a homothety, with `c` in the centre of `K`; it is Mathlib's
  `LinearMap.exists_mem_center_apply_eq_smul_of_forall_notLinearIndependent`.

*Needs:* Mathlib `LinearMap.exists_mem_center_apply_eq_smul_of_forall_notLinearIndependent`,
`Module.rank`.

**Checks.**

- In dimension one every map has parallel increments, for instance `g(x) = x²` on `ℝ`.
- Over `𝔽₂` in dimension two the statement holds: there are `4 · 2 = 8` maps `a + cv`, and these are
  all the maps with parallel increments.
- The quarter turn `J` of `ℝ²` is linear and `Jv − Jw` is orthogonal to `v − w`; it is excluded.

### 1.2 Almost all pairs

- **The almost everywhere form** (`ae_eq_add_smul_of_ae_parallel`). Let `V` be a real vector space
  with a σ-algebra, and `μ` an s-finite measure on `V` with `μ(ℓ) = 0` for every affine line `ℓ`,
  points included. If `g(v) − g(w) ∥ v − w` for `μ ⊗ μ`-almost every `(v, w)`, then there are `a`
  and `c` with `g(v) = a + cv` for `μ`-almost every `v`. Neither measurability of `g` nor a topology
  on `V` is assumed. Route: by Fubini's theorem for null sets choose `w₀ ≠ w₁` such that the pair
  `(w₀, w₁)` and, for almost every `v`, the pairs `(v, w₀)` and `(v, w₁)` satisfy the hypothesis.
  For `v` outside the line through `w₀` and `w₁` the three points are affinely independent, so the
  three coefficients agree by §1.1's comparison, and `g(v) = g(w₀) + k(v − w₀)` with `k` the
  coefficient of `(w₀, w₁)`.
- Lebesgue measure satisfies the hypothesis for `d ≥ 2`, and so does every measure that is
  absolutely continuous with respect to it.

*Needs:* §1.1; Mathlib `MeasureTheory.Measure.ae_ae_of_ae_prod`,
`MeasureTheory.Measure.addHaar_affineSubspace`.

**Checks.**

- The hypothesis on lines is needed: for point masses at the three points `0, e, 2e` of a line, the
  map with the values `0, e, 0` satisfies the hypothesis on pairs and is not `a + cv` at the three
  points.
- The arc-length measure of a circle in `ℝ²` charges no line, so the theorem holds for it, although
  it is singular with respect to Lebesgue measure.
- The conclusion cannot hold everywhere: changing `g` on a null set preserves the hypothesis.

### 1.3 Families

- **The theorem for families** (`ae_eq_add_smul_of_ae_parallel_family`). Let `V` be a real normed
  space of finite dimension at least two with a Haar measure `μ`, `g_i : V → V` for `i ∈ ι`, and `r`
  a relation with the connection hypothesis. If `g_i(v) − g_j(w) ∥ v − w` for almost every `(v, w)`
  whenever `r i j`, then there are `a` and `c`, independent of `i`, with `g_i(v) = a + cv` for
  almost every `v` and every `i`.
- **Two maps** (the step that contains the difficulty). Let `g(v) − h(w) ∥ v − w` for almost every
  `(v, w)`. Then `g = h = a + cv` almost everywhere. Route, dimension at least three: for generic
  `w₀, w₁` and `v`, the vector `h(w₁) − h(w₀)` lies in the span of `v − w₀` and `v − w₁`; two
  generic choices of `v` give planes that meet in the line `ℝ(w₁ − w₀)`, so `h` has parallel
  increments and §1.2 applies to `h`, and likewise to `g`. Route, dimension two, with an area form
  `[·,·]`: for generic `w₀, w₁, w₂` the equations `[g(v) − h(w_k), v − w_k] = 0`, `k = 0, 1, 2`,
  have differences that are linear in `g(v)` with the independent coefficient vectors `w₁ − w₀` and
  `w₂ − w₀`, and affine in `v`; so `g` is affine almost everywhere, and likewise `h`. Conclusion, in
  every dimension: `g` and `h` are now affine almost everywhere. For affine `g(v) = Lv + a` and
  `h(w) = L′w + a′` the relation holds for all pairs by continuity; writing `v = w + su` and taking
  the terms of first and second order in `s` gives `L = L′`, `a = a′`, and `Lu ∥ u` for every `u`,
  and §1.1 applies.
- **All pairs.** If the hypothesis holds for all pairs `v ≠ w`, the conclusion holds for every `v`:
  for fixed `v` the vector `g_i(v) − a − cv` is parallel to `v − w` for almost every `w`, hence
  zero.

*Needs:* §§1.1 and 1.2; Mathlib `Relation.EqvGen`, `MeasureTheory.Measure.IsAddHaarMeasure`.

**Checks.**

- *Lebesgue measure cannot be replaced by a measure that charges no line.* Let `μ` be arc length on
  the unit circle of `ℝ²`, `g(v) = Jv` and `h(w) = −Jw`. For `|v| = |w|` the vector `v + w` is
  orthogonal to `v − w`, so `g(v) − h(w) = J(v + w) ∥ v − w`, but `g ≠ h`. This is the flexibility
  of a bipartite framework whose joints lie on a conic.
- *Finitely many pairs do not suffice in the plane.* For two generic points `v` and two generic
  points `w` in `ℝ²` the space of solutions `(g, h)` has dimension `4`, one more than the dimension
  `3` of the maps `a + cv`; for three and three generic points it has dimension `3`.
- For one species related to itself the theorem is §1.2 for Haar measure.
- The first part of the connection hypothesis is needed: a single species not related to itself is a
  connected family, and its map is arbitrary.

## Layer 2: collision invariants

### 2.1 Elastic collisions of unequal masses

Define `postCollision m m′ σ v w = (v′, w′)` by the formulas of the Conventions, and the
ω-representation `S_ω(v, w) = (v − (2m′/(m + m′))⟨v − w, ω⟩ω, w + (2m/(m + m′))⟨v − w, ω⟩ω)` for a
unit vector `ω`.

- **Conservation.** Both preserve `mv + m′w`, `m|v|² + m′|w|²` and `|v − w|`. Conversely, every pair
  `(v′, w′)` with the momentum and energy of `(v, w)` is `postCollision m m′ σ v w` for some `σ`,
  unique if `v ≠ w`.
- **The linear map.** `S_ω` is linear and an involution of determinant `−1`; it is the reflection of
  `E × E`, with the inner product `m⟨v, v₁⟩ + m′⟨w, w₁⟩`, in the hyperplane orthogonal to
  `(ω/m, −ω/m′)`. So it preserves Lebesgue measure. It commutes with `(v, w) ↦ (v + u, w + u)`.
- **Orthogonal maps.** Let `R ∈ O(d)`. If `S_ω(v, w) = (v′, w′)`, then
  `S_{Rω}(Rv, Rw) = (Rv′, Rw′)`; and if `postCollision m m′ σ v w = (v′, w′)`, then
  `postCollision m m′ (Rσ) (Rv) (Rw) = (Rv′, Rw′)`.
- **Equal masses.** For `m = m′` it is the scattering map of HardSphereDynamicsAndKineticLimits
  §2.1, Tau Ceti's `TauCeti.HardSphere.scatter ω`, whose conservation laws, involution, determinant
  and measure preservation are in Tau Ceti; for this case nothing is to be proved but the identity
  `postCollision_eq_scatter`, whose proof is given in `Suggested.lean`.
- **Comparison of the representations.** `S_ω(v, w)` is `postCollision m m′ σ v w` for
  `σ = k − 2⟨k, ω⟩ω`, `k = z/|z|`, and a relation between `(v, w)` and its post-collisional pair
  holds for almost every `(v, w, σ)` if and only if it holds for almost every `(v, w, ω)`. Route:
  for fixed `k`, `ω ↦ σ` is two-to-one off `⟨k, ω⟩ = 0`, and a local diffeomorphism off that null
  set, so images and preimages of null sets are null.
- **The change of variables.** `(v, w, σ) ↦ (v′, w′, k)` is a measure-preserving involution of
  `{v ≠ w} × S^(d−1)` that preserves `|z|` and `cos θ`. Route: in the variables `(c, z)`, of
  constant Jacobian, it is `(c, |z|k, σ) ↦ (c, |z|σ, k)`, which preserves `r^(d−1) dr dk dσ`. For
  equal masses it is the involution of FluidMechanicsAndKineticTheoryDictionary §6.1.
- **The grazing direction.** For `v ≠ w` and a unit vector `ω₀ ⊥ z`, let `ω(s)` be the normalization
  of `ω₀ + sz`. With `μ = mm′/(m + m′)`, the derivative of `S_{ω(s)}(v, w)` at `s = 0` is
  `(−(2μ/m)|z|²ω₀, (2μ/m′)|z|²ω₀)`.

*Needs:* HardSphereDynamicsAndKineticLimits §§2.1 and 2.2; FluidMechanicsAndKineticTheoryDictionary
§6.1; Tau Ceti `TauCeti.HardSphere.scatter`, `TauCeti.HardSphere.det_scatter`,
`TauCeti.HardSphere.measurePreserving_scatter`; Mathlib `MeasureTheory.Measure.toSphere`,
`Submodule.reflection`.

**Checks.**

- Masses `1` and `3`, `v = (1, 0)`, `w = 0`, `ω = (1, 1)/√2`:
  `S_ω(v, w) = ((1/4, −3/4), (1/4, 1/4))`; the momentum is `(1, 0)` and `m|v|² + m′|w|²` is
  `10/16 + 6/16 = 1`.
- As `m′ → ∞` with `w = 0` the map tends to the specular reflection `v ↦ v − 2⟨v, ω⟩ω`.
- In dimension one `S_ω` for `m = m′` exchanges `v` and `w`; for `m ≠ m′` it does not, and for
  `v ≠ w` exactly one other pair has the momentum and energy of `(v, w)`.

### 2.2 The space of collision invariants

Define the linear map `collisionInvariant m` that takes `(α, b, c)`, with `α ∈ ℝ^ι`, `b ∈ E` and
`c ∈ ℝ`, to the family `ψ_i(v) = α_i + m_i(⟨b, v⟩ + c|v|²)`.

- Every such family satisfies `ψ_i(v′) + ψ_j(w′) = ψ_i(v) + ψ_j(w)` for all collisions of all pairs,
  and `∇ψ_i(v)/m_i = b + 2cv`.
- **Dimension** (`finrank_range_collisionInvariant`). For `ι` finite and nonempty and `d ≥ 1` the
  map is injective and its range has dimension `|ι| + d + 1`.
- The range is invariant under translations of the velocity, applied to all species, and under
  `O(d)`.
- A sequence in the range, for `ι` finite, that converges almost everywhere, or in `L¹_loc`, for
  every species converges to an element of the range almost everywhere. Route: the range is
  finite-dimensional, and its elements are determined by their values at finitely many points,
  chosen off a null set.

*Needs:* §2.1; Mathlib `Module.finrank`, `gradient`.

**Checks.**

- One species, `d = 3`: dimension `5`. Two species, `d = 3`: dimension `6`.
- For different masses `ψ_i(v) = |v|²` without the factor `m_i` is not invariant: masses `1` and
  `3`, `v = (1, 0)`, `w = 0` and the collision of §2.1's first Check give
  `|v′|² + |w′|² = 10/16 + 2/16 = 3/4 ≠ 1`.
- For `ι` empty the range is `0`, which is why `ι` is nonempty.

### 2.3 Gradients with parallel differences

- **The theorem** (`ae_eq_collisionInvariant_of_parallel`). Let `ψ_i` have the locally integrable
  weak gradient `G_i` on `E`, and let `r` satisfy the connection hypothesis. If
  `G_i(v)/m_i − G_j(w)/m_j ∥ v − w` for almost every `(v, w)` whenever `r i j`, then `(ψ_i)` is
  almost everywhere a collision invariant of §2.2. Route: §1.3 gives `G_i(v) = m_i(a + cv)`, which
  is the gradient of `m_i(⟨a, v⟩ + c|v|²/2)`, and a function with zero weak gradient on `E` is
  almost everywhere constant (Tau Ceti `TauCeti.HasWeakFDerivOn.exists_ae_eq_const`).
- **Smooth collision invariants.** If the `ψ_i` are continuously differentiable and
  `ψ_i(v′) + ψ_j(w′) = ψ_i(v) + ψ_j(w)` for all collisions whenever `r i j`, then `(ψ_i)` is a
  collision invariant of §2.2. Route: differentiate along the grazing direction of §2.1 to get
  `⟨∇ψ_i(v)/m_i − ∇ψ_j(w)/m_j, ω₀⟩ = 0` for all `ω₀ ⊥ v − w`, which is the hypothesis of the
  theorem.

*Needs:* §§1.3, 2.1 and 2.2; Tau Ceti `TauCeti.HasWeakFDerivOn`,
`TauCeti.HasWeakFDerivOn.exists_ae_eq_const`.

**Checks.**

- For one species of unit mass, `ψ(v) = v₁²` has `∇ψ(v) − ∇ψ(w) = 2(v₁ − w₁)e₁`, which is not
  parallel to `v − w` in general.
- In dimension one the hypothesis is empty and every `ψ` satisfies it.
- For two species with `r` relating only `1` to `2`, the theorem gives the common `b` and `c`
  without a comparison of `G₁` with itself.

### 2.4 Measurable collision invariants

- **The theorem** (`ae_eq_collisionInvariant_of_postCollision`). Let `d ≥ 2`, let `r` satisfy the
  connection hypothesis, and let `ψ_i : E → ℝ` be measurable with
  `ψ_i(v′) + ψ_j(w′) = ψ_i(v) + ψ_j(w)` for almost every `(v, w, σ)` whenever `r i j`. Then `(ψ_i)`
  is almost everywhere a collision invariant of §2.2. Chapman–Cowling §3.2, p. 50, argue for one
  species in three dimensions by counting the conserved scalars of an encounter; the statement and
  the proof here are for measurable functions.
- **Sets of angles** (`ae_eq_const_of_ae_inner_mem`). Let `A ⊆ ℝ` be measurable such that
  `{σ : ⟨e, σ⟩ ∈ A}` has positive measure in `S^(d−1)`, `d ≥ 2`, for a unit vector `e`. If a
  measurable `g` on the sphere satisfies `g(k) = g(σ)` for almost every pair with `⟨k, σ⟩ ∈ A`, then
  `g` is almost everywhere constant. So the hypothesis of the theorem for almost every `(v, w, σ)`
  follows from the same relation for almost every `(v, w, σ)` in a measurable set that contains, for
  almost every `(v, w)`, a set of `σ` of positive measure that depends on `|v − w|` and `cos θ`
  only.

*Route for sets of angles.* Replace `g` by the bounded function `h = arctan ∘ g`. By the Funk–Hecke
formula the operator with the kernel `1_A(⟨k, σ⟩)` has on harmonics of degree `l` the eigenvalue
`λ_l = ∫ 1_A(⟨e, σ⟩)P_l(⟨e, σ⟩) dσ`, with `P_l` the zonal polynomial of degree `l`, normalized by
`P_l(1) = 1`, and `λ_l < λ_0` for `l ≥ 1`, since `|P_l| < 1` almost everywhere. As
`∫∫ 1_A (h(k) − h(σ))² = 0`, only the component of degree `0` of `h` is not zero. For the
consequence note that for fixed `|v − w|` and centre of mass both sides of the relation are values
of one function, at `σ` and at `k = z/|z|`.

*Route for the theorem.* The case of locally integrable invariants has a short proof, given first;
the general proof does not use it.

- **Locally integrable invariants.** If the `ψ_i` are locally integrable, convolve them all with one
  smooth compactly supported `φ`. The convolutions satisfy the relation, because `S_ω` commutes with
  common translations; by continuity they satisfy it for all collisions, so §2.3 applies. Let `φ`
  run through an approximate identity and use the closedness in §2.2, on finite sets of species.
- **Measurable invariants.** For `t ∈ ℝ` put `f_i = e^{itψ_i} e^{−m_i|v|²/2}`, an integrable complex
  function with `f_i(v′)f_j(w′) = f_i(v)f_j(w)`. Convolve `f_i` with the Gaussian proportional to
  `e^{−m_i|v|²/(2ε)}`. The product of the Gaussians of `i` and `j` is invariant under the
  measure-preserving linear map `S_ω`, so the convolutions `F_i` satisfy the same relation, for all
  collisions; they are real analytic and not identically zero.
  - *No `F_i` has a zero.* Let `F_i(v₀) = 0` and `r i j` (or `r j i`). For every `w` the product
    `F_i(v′)F_j(w′)` vanishes for all `σ`, and one factor vanishes for all `σ`: otherwise take `σ₁`
    and `σ₂` where the first and the second are not zero, and restrict both to a great circle
    through `σ₁` and `σ₂`. This gives two analytic functions on `ℝ` with product zero, neither of
    them zero, which is impossible. The two closed sets of `w` so defined cover `E`, so one of them
    has interior. If it is that of `F_i`, the choice `σ = −z/|z|`, for which `v′` is a nonconstant
    affine function of `w`, shows that `F_i` vanishes on an open set; if it is that of `F_j`, the
    choice `σ = z/|z|`, for which `w′ = w`, shows the same for `F_j`. Both contradict analyticity.
  - *Logarithms.* So `F_i = e^{θ_i}` with `θ_i` smooth on the simply connected `E`. The function
    `θ_i(v′) + θ_j(w′) − θ_i(v) − θ_j(w)` is continuous on a connected set, has values in `2πiℤ` and
    vanishes for `σ = z/|z|`. So it is zero, and §2.3, applied to the real and imaginary parts,
    gives `θ_i = α_i + m_i(⟨b, v⟩ + c|v|²)` with complex `α_i`, `b`, `c`.
  - *Removing the convolution.* The Fourier transform of `f_i` is the quotient of two Gaussian
    exponentials, hence the exponential of a quadratic polynomial, and since `f_i` is square
    integrable, `f_i` itself is the exponential of a quadratic polynomial, again with quadratic and
    linear parts `m_i` times common ones. As `|f_i| = e^{−m_i|v|²/2}`, there are real numbers with
    `e^{itψ_i(v)} = e^{i(α_i(t) + m_i(⟨b(t), v⟩ + c(t)|v|²))}` for almost every `v`.
  - *Dependence on `t`.* The functions `v ↦ e^{i(α + ⟨b, v⟩ + c|v|²)}` form, with multiplication and
    convergence in measure on bounded sets, a topological group isomorphic to `S¹ × ℝ^d × ℝ`: if
    such functions converge to `1` in measure on a ball, their translates by small vectors do, and
    the quotients show that `b` and `c` tend to zero. The map `t ↦ e^{itψ_i}` is a continuous
    homomorphism of `ℝ` into this group. So `b(t) = tb`, `c(t) = tc`, and `e^{iα_i(t)} = e^{itα_i}`.
    Then `e^{it(ψ_i − q_i)} = 1` almost everywhere for all rational `t`, with `q_i` the invariant
    given by `(α_i, b, c)`, and `ψ_i = q_i` almost everywhere.

*Needs:* §§2.1, 2.2 and 2.3; SpecialFunctionsHigherSpheres §§2.2, 3.1, 4.1 and 4.3; Mathlib
`MeasureTheory.convolution`, `fourier_gaussian_innerProductSpace'`,
`GaussianFourier.integral_cexp_neg_mul_sq_norm_add`, `MeasureTheory.Lp.fourierTransformₗᵢ`,
`AnalyticOnNhd`, `MeasureTheory.TendstoInMeasure`, `MeasureTheory.Measure.toSphere`.

**Checks.**

- Measurability is needed: for an additive non-measurable `A : ℝ → ℝ`, `ψ(v) = A(|v|²)` satisfies
  the relation for one species, for all collisions.
- `d ≥ 2` is needed: in dimension one, for equal masses, `{v′, w′} = {v, w}` and every `ψ` is
  invariant.
- The relation for a single `cos θ` is not the hypothesis: a set of angles of positive measure is
  needed. For `d = 2` the function `g(φ) = cos 3φ` on the circle has equal values at any two points
  at the angle `2π/3`.
- For one species, `d = 2` and `ψ = v₁²`, the collision `v = (1, 0)`, `w = 0`, `σ = (0, 1)` has
  `v′ = (1/2, 1/2)`, `w′ = (1/2, −1/2)` and changes `1` into `1/2`.

### 2.5 Densities with invariant products

- **The theorem** (`isCommonMaxwellian_of_mul_postCollision`). Let `d ≥ 2`, let `r` satisfy the
  connection hypothesis, and let `f_i ≥ 0` be integrable, none of them zero almost everywhere. If
  `f_i(v′)f_j(w′) = f_i(v)f_j(w)` for almost every `(v, w, σ)` whenever `r i j`, then the `f_i` are
  common Maxwellians. Route: the convolutions `F_i` of §2.4 are positive and smooth and satisfy the
  relation for all collisions, so §2.3 applies to `log F_i` directly. Integrability makes `F_i` a
  Maxwellian of inverse temperature `β_ε` and mean velocity `u`, common to all species. The Fourier
  transform of `f_i` is then the Gaussian exponential of variance `(1/β_ε − ε)/m_i`, a number that
  does not depend on `ε`. It is not negative, because the transform is bounded, and not zero,
  because the transform tends to zero at infinity. So `1/β = 1/β_ε − ε > 0`.
- **Converse.** Common Maxwellians satisfy the relation for every pair of species, by the
  conservation laws of §2.1.

*Needs:* §§2.1, 2.3 and 2.4; HardSphereDynamicsAndKineticLimits §9.7; Mathlib
`MeasureTheory.convolution`, `fourier_gaussian_innerProductSpace'`,
`MeasureTheory.Measure.ext_of_charFun`.

**Checks.**

- Different temperatures: for equal masses, `d = 2`, `f = M` of `ρ = 1, β = 1, u = 0` and `g` the
  same with `β = 2`, at `v = (1, 0)`, `w = 0`, `σ = (0, 1)`: `f(v)g(w) ≈ 0.030727` and
  `f(v′)g(w′) ≈ 0.023930`.
- Integrability is needed: `f = 1` and `f(v) = e^{⟨b, v⟩ + |v|²}` satisfy the relation.
- `f_i = 0` for all `i` satisfies the relation, so the densities are assumed nonzero. If one `f_i`
  is zero and `r` relates `i` to every other species and contains no other pair, in particular no
  other species related to itself, the others are arbitrary.

### 2.6 Densities with parallel Landau drift

For densities `f_i` with weak gradients `G_i`, the *Landau drift* of the pair `(i, j)` is
`D_ij(v, w) = (f_j(w)/m_i)G_i(v) − (f_i(v)/m_j)G_j(w)` (`landauDrift`).

- **The theorem** (`isCommonMaxwellian_of_landauDrift`). Let `d ≥ 2`, let `r` satisfy the connection
  hypothesis, and let `f_i ≥ 0` be integrable, none of them zero almost everywhere, with locally
  integrable weak gradients `G_i`. If `D_ij(v, w) ∥ v − w` for almost every `(v, w)` whenever
  `r i j`, then the `f_i` are common Maxwellians. No density is assumed positive. Route: the product
  `F(v, w) = f_i(v)f_j(w)` has the weak gradient `(f_j G_i, f_i G_j)`, so the hypothesis says that
  `F` is annihilated, weakly, by the vector fields `z_a D_b − z_b D_a` with `D = ∇_v/m_i − ∇_w/m_j`.
  These have zero divergence and generate the rotations of `z` at fixed centre of mass `c`. So `F`
  is almost everywhere invariant under these rotations, hence a function of `c` and `|z|`, which is
  the hypothesis of §2.5.

*Needs:* §§2.1 and 2.5; Tau Ceti `TauCeti.HasWeakFDerivOn`.

**Checks.**

- For common Maxwellians `D_ij(v, w) = −β f_i(v)f_j(w)(v − w)`.
- For positive `f_i` with weakly differentiable logarithms the hypothesis is that of §2.3 for
  `ψ_i = log f_i`.
- The function `f = 1_{|v| ≤ 1}` satisfies the hypothesis where it is locally constant, but it has
  no locally integrable weak gradient; and `f(v)f(w)` is not invariant under collisions.

## Layer 3: the H-theorem

### 3.1 The Landau operators of several species

For smooth densities the Landau operator of species `i` in the field of species `j` is
`Q_ij(v) = (1/m_i) ∇_v · ∫ a_ij(v − w) D_ij(v, w) dw`, with `D_ij` the drift of §2.6. For one
species with `m = 1` it is the operator `Q_L(f, f)` of FluidMechanicsAndKineticTheoryDictionary
§6.8. The class of *admissible densities* used below consists of the positive `C¹` functions `f`
such that `(1 + |v|)^k f` is bounded for every `k` and `∇ log f` has at most polynomial growth. Let
the weights satisfy `α_ij(r) ≤ C(r^(−a) + r^k)` for some `C`, some `k` and some `a < d + 2`, which
includes Coulomb interactions in `d = 3`.

- **Weak form.** Define `R_ij(φ) = −∫∫ ⟨∇φ(v)/m_i, a_ij(v − w)D_ij(v, w)⟩ dv dw`, which for
  admissible densities converges absolutely for `φ ∈ C¹` with `∇φ` of polynomial growth. If the
  densities are `C²` and `(1 + |v|)^k |∇²f_i|` is bounded for every `k`, the inner integral in
  `Q_ij` is `C¹`, so `Q_ij` is defined at every point, and `R_ij(φ) = ∫ Q_ij φ`. If `α_ij = α_ji`,
  `R_ij(φ_i) + R_ji(φ_j) = −∫∫ ⟨∇φ_i(v)/m_i − ∇φ_j(w)/m_j, a_ij(v − w)D_ij(v, w)⟩ dv dw`.
- **Conservation laws.** `R_ij(1) = 0`, and `Σ_ij R_ij(φ_i) = 0` for every collision invariant
  `(φ_i)` of §2.2.
- **Entropy production** (`landauEntropyProduction`). For weakly differentiable densities it is
  `½ Σ_ij ∫∫ ⟨D_ij, a_ij(v − w)D_ij⟩/(f_i(v)f_j(w)) dv dw ∈ [0, ∞]`, the integrand being `0` where
  `f_i(v)f_j(w) = 0`. For admissible densities it equals
  `½ Σ_ij ∫∫ f_i(v)f_j(w)⟨ξ_ij, a_ij(v − w)ξ_ij⟩ dv dw`, `ξ_ij = ∇log f_i(v)/m_i − ∇log f_j(w)/m_j`,
  and is finite.
- **The entropy identity.** For admissible densities and `α_ij = α_ji`, `Σ_ij R_ij(1 + log f_i)` is
  minus the entropy production. Route: `D_ij = f_i f_j ξ_ij`, and the weak form symmetrized.

*Needs:* §§2.1, 2.2 and 2.6; FluidMechanicsAndKineticTheoryDictionary §§6.4 and 6.8; Tau Ceti
`TauCeti.HasWeakFDerivOn`.

**Checks.**

- Maxwellians are admissible, with `∇log f(v) = −mβ(v − u)`.
- The factor `½` belongs to ordered pairs: for one species the sum has one term, and
  `−∫ Q_L(f, f) log f = ½ ∫∫ f f_*⟨ξ, aξ⟩`.
- The constraint on `a` is where the integral `∫_{|z| ≤ 1} |z|² α(|z|) dz` converges: with
  `α = r^(−a)` it is `∫₀¹ r^(d + 1 − a) dr`, finite exactly for `a < d + 2`. Coulomb in `d = 3` has
  `a = 3 < 5`.
- If the masses are omitted from `ξ_ij`, Maxwellians of different masses at one temperature have
  positive entropy production.

### 3.2 The Boltzmann operators of several species

For kernels `B_ij` with Grad's cutoff the operator of species `i` in the field of species `j` is
`Q_ij(v) = ∫∫ B_ij(|v − w|, cos θ)(f_i(v′)f_j(w′) − f_i(v)f_j(w)) dσ dw`, defined for almost every
`v` when `∫∫∫ B_ij f_i(v)f_j(w) dσ dw dv < ∞`. For one species it is the operator of
FluidMechanicsAndKineticTheoryDictionary §6.1.

- **Weak form.** If `B_ij = B_ji` and `∫∫∫ B_ij f_i(v)f_j(w)(|φ_i| + |φ_i′| + |φ_j| + |φ_j′|) < ∞`,
  where `φ_i = φ_i(v)`, `φ_j = φ_j(w)` and a prime denotes the value after the collision, then
  `∫ Q_ij φ_i + ∫ Q_ji φ_j = −½ ∫∫∫ B_ij(f_i′f_j′ − f_i f_j)(φ_i′ + φ_j′ − φ_i − φ_j)`. Collision
  invariants of §2.2 therefore satisfy `Σ_ij ∫ Q_ij φ_i = 0`, when the integrals converge.
- **Entropy production** (`boltzmannEntropyProduction`). For measurable densities `f_i ≥ 0` and
  arbitrary measurable kernels it is `¼ Σ_ij ∫∫∫ B_ij Λ(f_i′f_j′, f_i f_j) ∈ [0, ∞]`, where
  `Λ(x, y) = (x − y)(log x − log y)` for `x, y > 0`, `Λ(x, x) = 0`, and `Λ(x, y) = ∞` when exactly
  one of `x, y` is zero (`entropyIntegrand`).
- **The entropy identity.** If `f_i > 0`, `B_ij = B_ji` and the weak form applies to
  `φ_i = log f_i`, then `Σ_ij ∫ Q_ij log f_i` is minus the entropy production. For one species this
  is Chapman–Cowling §4.1, pp. 67–68, Lifshitz–Pitaevskii §4, pp. 11–13, and Villani (2025), p. 18.

*Needs:* §§2.1 and 2.2; FluidMechanicsAndKineticTheoryDictionary §6.1; Mathlib `Real.log`,
`MeasureTheory.lintegral`.

**Checks.**

- `Λ(2, 1) = log 2`, `Λ(1, 2) = log 2`, `Λ(1, 1) = 0`, `Λ(1, 0) = ∞`, `Λ(0, 0) = 0`.
- With Lean's `log 0 = 0` the formula `(x − y)(log x − log y)` gives `0` for `(x, y) = (1, 0)`, and
  the theorem of §3.3 would fail for `f = 1_{|v| ≤ 1}`; this is why `Λ` is defined by cases.
- For one species the sum has one term, and the constant `¼` is that of Chapman–Cowling, (4.1, 4),
  and Villani, (2.4). Lifshitz–Pitaevskii, (4.6), p. 13, have the constant `½` with the integrand
  `f_i f_j(x log x − x + 1)`, `x = f_i′f_j′/(f_i f_j)`.

### 3.3 The equality case

Let `d ≥ 2`, and let the `f_i ≥ 0` be integrable, none of them zero almost everywhere.

- **Boltzmann** (`boltzmannEntropyProduction_eq_zero_iff`). Let `r` satisfy the connection
  hypothesis. Whenever `r i j`, let the set of `σ` with `B_ij(|v − w|, cos θ) ≠ 0` have positive
  measure for almost every `(v, w)`. Then the entropy production is zero if and only if the `f_i`
  are common Maxwellians. Route: `Λ(x, y) = 0` exactly for `x = y`; the statement on sets of angles
  in §2.4; §2.5.
- **Landau** (`landauEntropyProduction_eq_zero_iff`). Let `r` satisfy the connection hypothesis, let
  `α_ij(s) > 0` for almost every `s > 0` whenever `r i j`, and let the `f_i` have locally integrable
  weak gradients. Then the entropy production is zero if and only if the `f_i` are common
  Maxwellians. Route: the integrand is `α_ij|z|²` times the square of the component of `D_ij`
  orthogonal to `z`, divided by `f_i f_j`; where `f_i(v)f_j(w) = 0` the drift is zero almost
  everywhere, because a weak gradient vanishes almost everywhere on the zero set of the function
  (Tau Ceti `TauCeti.W1p.gradient_ae_eq_zero_on_level_set`, on balls with `p = 1`); §2.6.
- The kernels of pairs that `r` does not relate are arbitrary: they may be zero, and the converse
  holds for them.

For one species in three dimensions the first statement is the H-theorem's characterization of
equilibrium, Chapman–Cowling §4.1, p. 68, (4.1, 5)–(4.1, 9), where `log f` is treated as a
summational invariant.

*Needs:* §§2.4, 2.5, 2.6, 3.1 and 3.2; Tau Ceti `TauCeti.HasWeakFDerivOn`,
`TauCeti.W1p.gradient_ae_eq_zero_on_level_set`.

**Checks.**

- Two species with `r` relating each only to itself, and zero kernels otherwise: `r` is not
  connected, and Maxwellians with different temperatures have zero entropy production.
- Two species with `r` relating only `1` to `2`: zero entropy production forces both to be
  Maxwellian.
- `B(r, cos θ) = 1` for `θ < θ₀` and `0` otherwise, `0 < θ₀ < π`, satisfies the hypothesis, although
  it vanishes on a set of positive measure.
- Some positivity of the kernels is needed: for `B = 0` every density has zero entropy production.
- The indicator function `f = 1_{|v| ≤ 1}` has infinite entropy production for a positive Boltzmann
  kernel: there are collisions, of positive measure, with `f(v)f(w) = 1` and `f(v′)f(w′) = 0`.

### 3.4 The H-functional

- **Differentiation of `H`.** Let `f(t, ·) > 0` be differentiable in `t` near `t₀` with
  `|(1 + log f)∂_t f|` bounded by a fixed integrable function, and `f(t₀) log f(t₀)` integrable.
  Then `H(f(t))` is differentiable at `t₀` with derivative `∫ (1 + log f)∂_t f`.
- **The H-theorem.** If moreover the `f_i` satisfy, at `t₀`, `∂_t f_i = Σ_j Q_ij` in the weak form
  of §3.1 or §3.2 tested with `1 + log f_i`, then `Σ_i H(f_i)` has derivative at `t₀` equal to minus
  the entropy production. For one species this applies to the classical solutions of
  FluidMechanicsAndKineticTheoryDictionary §§6.2 and 6.8 that satisfy the bounds.
- **Relative entropy.** Let the `f_i ≥ 0` have finite second moments and finite `H(f_i)`, and let
  `M_i` be the common Maxwellians with the densities `∫ f_i > 0`, the total momentum `Σ m_i ∫ v f_i`
  and the total energy `Σ m_i ∫ |v|² f_i` of the `f_i`. Then
  `Σ_i H(f_i) − Σ_i H(M_i) = Σ_i KL(f_i | M_i) ≥ 0`, with Mathlib's `InformationTheory.klDiv` of the
  measures with these densities. So the common Maxwellians are the unique minimizers of `Σ H(f_i)`
  for given densities, total momentum and total energy. Route: `log M_i` is a collision invariant of
  §2.2, so `Σ ∫ f_i log M_i = Σ ∫ M_i log M_i`.

*Needs:* §§2.2, 3.1 and 3.2; HardSphereDynamicsAndKineticLimits §9.7;
FluidMechanicsAndKineticTheoryDictionary §§6.2 and 6.8; Mathlib `InformationTheory.klDiv`,
`InformationTheory.klDiv_eq_zero_iff`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**

- The `M_i` exist: with `n_i = ∫ f_i`, the mean velocity is `u = Σ m_i∫v f_i / Σ m_i n_i` and
  `d Σ n_i/β = Σ m_i ∫ |v − u|² f_i > 0`.
- Two species of equal mass and density one in `d = 3`, Maxwellians at rest with temperatures `1`
  and `2`: the common temperature is `3/2`, and the relative entropy is
  `(3/2)(2 log(3/2) − log 2) ≈ 0.176675`.
- For one species with prescribed covariance in place of the energy, the minimizer is the Gaussian
  of that covariance, which is DifferentialEntropyAndEntropyPower §1.3.

## Layer 4: the linearized collision forms

### 4.1 The quadratic forms

Let `M_i` be common Maxwellians, and write a perturbation as `f_i = M_i(1 + εh_i)`.

- **The Boltzmann form** (`boltzmannForm`), defined for measurable `h_i` and with values in
  `[0, ∞]`: `𝓔(h, h) = ¼ Σ_ij ∫∫∫ B_ij M_i(v)M_j(w)(h_i(v′) + h_j(w′) − h_i(v) − h_j(w))² dσ dw dv`.
- **The Landau form** (`landauForm`), defined for weakly differentiable `h_i` with gradients `G_i`:
  `𝓔(h, h) = ½ Σ_ij ∫∫ M_i(v)M_j(w)⟨η_ij, a_ij(v − w)η_ij⟩ dw dv`, `η_ij = G_i(v)/m_i − G_j(w)/m_j`.
- **Linearization.** Let `B_ij = B_ji` and `α_ij = α_ji`. In the Boltzmann case for `h_i` bounded
  and `∫∫∫ B_ij M_i M_j < ∞`, and in the Landau case for `h_i ∈ C¹` with `h_i` and `∇h_i` of
  polynomial growth and weights as in §3.1, the collision terms of `M_i(1 + εh_i)`, tested with
  functions `k_i` of the same class, are `−ε𝓔(h, k)` plus a term in `ε²`, where `𝓔(h, k)` is the
  symmetric bilinear form of `𝓔`. The term in `ε²` is the collision term of the densities `M_i h_i`.
- **The finite-energy space.** Let `𝓓` be the set of `h ∈ 𝓗 = ⊕_i L²(M_i dv)` with `𝓔(h, h) < ∞`,
  where for the Landau form `h` is weakly differentiable. It is a subspace, and with the norm
  `(‖h‖² + 𝓔(h, h))^(1/2)` it is complete; for the Landau form this is stated for weights `α_ii`
  that are bounded below by positive constants on compact subsets of `(0, ∞)`. Nothing is claimed
  about the size of `𝓓`. Route for Boltzmann: Fatou's lemma along an almost everywhere convergent
  subsequence. For Landau let `(h_n)` be a Cauchy sequence, with gradients `G_n` of the component
  `i`, and `Π(z)` the projection orthogonal to `z`. For disjoint closed balls `K`, `K′` and a smooth
  `χ ≥ 0`, `χ ≠ 0`, supported in `K′`, the functions `∫ Π(v − w)(G_n(v) − G_n(w))χ(w) dw` converge
  in `L²(K)`. In the second term integrate by parts in `w`: it converges uniformly on `K`, since
  `h_n` converges in `L²(K′)`. In the first the matrix `∫ Π(v − w)χ(w) dw` is invertible, as
  `d ≥ 2`, and smooth in `v`. So `G_n` converges in `L²(K)`, the limit of `h_n` is weakly
  differentiable, and Fatou's lemma applies.
- **Symmetry.** If all `M_i` have mean velocity `0`, both forms are invariant under `h ↦ h ∘ R` for
  `R ∈ O(d)`. In particular even and odd functions are orthogonal for them.

*Needs:* §§2.1, 3.1 and 3.2; HardSphereDynamicsAndKineticLimits §9.7;
FluidMechanicsAndKineticTheoryDictionary §§6.1, 6.4 and 6.8; Tau Ceti `TauCeti.HasWeakFDerivOn`;
Mathlib `MeasureTheory.Lp`.

**Checks.**

- The forms are the second-order terms of the entropy production: replacing `f_i` by `M_i(1 + εh_i)`
  in the entropy productions of §§3.1 and 3.2 gives `ε²𝓔(h, h) + O(ε³)` for bounded `h_i` with
  bounded gradients, when `∫∫∫ B_ij M_i M_j < ∞` in the Boltzmann case, and
  `∫∫ α_ij(|v − w|)|v − w|² M_i(v)M_j(w) dv dw < ∞` in the Landau case.
- For one species with `m = 1` the forms are `D^{Bo}` and `D^{La}` of Baranger–Mouhot, pp. 2–3.
- `𝓓` need not be dense: for one species and `B = ∞` everywhere, `𝓔(h, h) < ∞` holds only for the
  collision invariants, by §4.2.

### 4.2 The kernel

Let `d ≥ 2`, let the `M_i` be positive and measurable, and let the kernels and the relation `r` be
as in §3.3.

- **Boltzmann** (`boltzmannForm_eq_zero_iff`). For measurable `h_i`, `𝓔(h, h) = 0` if and only if
  `(h_i)` is almost everywhere a collision invariant of §2.2. This is §2.4. For one species in three
  dimensions it is Chapman–Cowling §4.41, p. 84, (4.41, 3)–(4.41, 4).
- **Landau** (`landauForm_eq_zero_iff`). The same for weakly differentiable `h_i`. This is §2.3.
- So for common Maxwellians and a nonempty finite `ι` the kernel `N` of `𝓔` in `𝓗` has dimension
  `|ι| + d + 1`.

*Needs:* §§2.2, 2.3, 2.4 and 4.1.

**Checks.**

- The kernel does not depend on the interaction or on the densities `ρ_i`, only on the masses.
- For two species with `r` relating each only to itself, and zero kernels otherwise, the kernel for
  `d = 3` has dimension `10`, not `6`.

## Worked examples

1. **Two species with only mutual collisions.** Electrons and ions, with masses `m_e ≠ m_i`, Coulomb
   weights and `r` relating only the two different species: the invariants (§2.3), the equality case
   (§3.3) and the kernel (§4.2), of dimension `6` in `d = 3`.
2. **Hard spheres in `d = 3`.** The kernel `r/4`: the equality case for integrable densities (§3.3),
   and the kernel of the linearized form (§4.2), of dimension `5`.

## Downstream consumers

- A roadmap on the Boltzmann equation, which HardSphereDynamicsAndKineticLimits names as the
  consumer of its §10.2, uses §§2.4 and 3.3 to identify equilibria.
- A roadmap on the Landau equation uses §§3.1 and 3.3.
- The spectral theory of the linearized collision operators, with their transport coefficients, uses
  the forms and the finite-energy space of §4.1 and the kernel of §4.2.

## Scope and ownership

Owned here: maps with parallel increments, for all pairs, almost all pairs and families; the elastic
collision map for unequal masses; the space of collision invariants of several species and its
characterization; densities with invariant products and with parallel Landau drift; the Boltzmann
and Landau operators of several species in weak form, their entropy production, the H-theorem and
its equality case; the quadratic forms of the linearized operators, their finite-energy spaces and
their kernels.

Boundaries with other roadmaps:

- HardSphereDynamicsAndKineticLimits owns the elastic collision of equal masses (§2.1), the pre- and
  post-collisional change of variables (§2.2), Maxwellians of unit particle mass (§§9.1 and 9.7),
  the hard-sphere operator with its weak form, and the fact that the elements of the span of
  `1, v_i, |v|²` are invariants (§§10.2 and 10.6). The converse, stated there as work for another
  roadmap, is §2.4 here.
- FluidMechanicsAndKineticTheoryDictionary owns the one-species operators for general kernels:
  collision kernels, the bilinear Boltzmann operator and its weak form (§6.1), the homogeneous
  equation (§6.2), the finite momentum-transfer condition (§6.3), the Landau kernel (§6.4), the
  linearized Boltzmann operator about a general background (§6.5) and the Landau equation (§6.8). It
  states no H-theorem and no property of the linearized operator beyond its adjoint. The operators
  of several species here reduce to its operators for one species of unit mass: `Q_ij` of §3.2 to
  `Q(f, f)`, and `Q_ij` of §3.1 to `Q_L(f, f)`.
- [KineticHypocoercivity](../KineticHypocoercivity/README.md) owns the passage from microscopic
  coercivity to exponential decay for spatially inhomogeneous equations. No spatial variable occurs
  here, and no coercivity is claimed.
- [DifferentialEntropyAndEntropyPower](../DifferentialEntropyAndEntropyPower/README.md) §1.3 owns
  the divergence from a Gaussian and the maximum of the differential entropy for a given covariance
  or a bound on the second moment. For one species the inequality of §3.4 follows from it. The
  target here is for several species, of which only the densities, the total momentum and the total
  energy are given.
- SpecialFunctionsHigherSpheres owns spherical harmonics, zonal polynomials and the Funk–Hecke
  formula in every dimension.
- [QuantumFoundations](../QuantumFoundations/README.md) (§0.1) owns the fundamental theorem of
  projective geometry. The theorems of Layer 1 concern maps that preserve the direction of each
  difference, without injectivity and almost everywhere, and do not follow from it.

Not treated: coercivity and spectral gaps of the linearized operators, the Cauchy problem for the
Boltzmann and Landau equations, rates of convergence to equilibrium, hydrodynamic limits, spatial
inhomogeneity and boundary conditions, inelastic and quantum collisions, and internal degrees of
freedom.

## Exact supplier contracts

### From Mathlib

- `LinearMap.exists_mem_center_apply_eq_smul_of_forall_notLinearIndependent`: the linear case of
  §1.1.
- `MeasureTheory.Measure.ae_ae_of_ae_prod`, `MeasureTheory.Measure.addHaar_affineSubspace` (§1.2),
  `MeasureTheory.Measure.toSphere` (§§2.1 and 2.4), `MeasureTheory.convolution` (§§2.4 and 2.5),
  `MeasureTheory.TendstoInMeasure` (§2.4).
- `Relation.EqvGen`: the connection hypothesis (§1.3).
- `fourier_gaussian_innerProductSpace'` (§§2.4 and 2.5) and
  `GaussianFourier.integral_cexp_neg_mul_sq_norm_add` (§2.4): Gaussian integrals on `E` with complex
  coefficients and a linear term; `MeasureTheory.Lp.fourierTransformₗᵢ`: the Fourier transform on
  `L²` is injective (§2.4); `MeasureTheory.Measure.ext_of_charFun`: a finite measure is determined
  by its characteristic function (§2.5).
- `Module.rank` (§1.1), `MeasureTheory.Measure.IsAddHaarMeasure` (§1.3), `Submodule.reflection`
  (§2.1), `Module.finrank` and `gradient` (§2.2), `AnalyticOnNhd` (§2.4), `Real.log` and
  `MeasureTheory.lintegral` (§3.2), `MeasureTheory.Lp` (§4.1).
- `InformationTheory.klDiv`, `InformationTheory.klDiv_eq_zero_iff` and
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le` (§3.4).

### From Tau Ceti

- `Dynamics/HardSphere/Scattering`: `TauCeti.HardSphere.scatter`, the collision map for equal
  masses, with its conservation laws; `Dynamics/HardSphere/Scattering/Reflection`:
  `TauCeti.HardSphere.det_scatter` and `TauCeti.HardSphere.measurePreserving_scatter` (§2.1).
- `Analysis/Sobolev/WeakDeriv/Basic`: `TauCeti.HasWeakFDerivOn`, weak derivatives on open sets
  (§§2.3, 2.6, 3.1, 3.3 and 4.1).
- `Analysis/Sobolev/WeakDeriv/Connected`: `TauCeti.HasWeakFDerivOn.exists_ae_eq_const`, a function
  with zero weak derivative on a connected open set is almost everywhere constant (§2.3).
- `Analysis/Sobolev/W1p/LevelSet`: `TauCeti.W1p.gradient_ae_eq_zero_on_level_set`, a
  weak gradient vanishes almost everywhere on a level set of the function (§3.3).

### From TauCetiRoadmap.HardSphereDynamicsAndKineticLimits

- §§2.1 and 2.2: the collision map for equal masses and the change of variables, generalized in
  §2.1.
- §9.7: Maxwellians of unit particle mass and their moments (§§2.5, 3.4 and 4.1).

### From TauCetiRoadmap.FluidMechanicsAndKineticTheoryDictionary

- §6.1: collision kernels and the bilinear operator (§§2.1, 3.2 and 4.1); §6.2: classical solutions
  (§3.4); §6.4: `landauKernel`, of which `Suggested.lean` has a copy (§§3.1 and 4.1); §6.8: the
  Landau equation (§§3.1, 3.4 and 4.1).

### From TauCetiRoadmap.SpecialFunctionsHigherSpheres

- §2.2: the decomposition of `L²` of the sphere into harmonics; §3.1: zonal polynomials; §4.1: the
  bound `|P_l| ≤ 1`; §4.3: the Funk–Hecke formula. All are used in §2.4.

## Beyond this roadmap

- Quantum collision integrals, with `f(1 ± f)` in place of `f`.
- Inelastic collisions, for which the energy is not conserved.

## Prior formalization

[lean-plasma](https://github.com/bjbraams/lean-plasma) (B. Braams, Apache 2.0), at the commit
`800389f`, proves the following cases, for `d = 3`, the Coulomb weight and finitely many species,
with every species related to itself, without `sorry`. The results on §§3.3 and 4.2 also assume that
the integrals converge. Module names are relative to `Alpha/`.

- §1.1 and §1.3, for all pairs:
  `Mathematics/ForMathlib/ParallelIncrements`, `Mathematics/ForMathlib/ParallelIncrementsFamily`.
- §2.2 (dimension `|ι| + 4`) and §4.2 for the Landau form: `Plasma/Collisions/LinearizedLandau`,
  `Plasma/Collisions/WeakCollisionInvariants`.
- §3.1 and the Landau part of §3.3, for positive `C¹` densities:
  `Plasma/Collisions/EntropyProduction`, `Plasma/Collisions/MaxwellianRigidity`.

The targets above are more general, and the statements of that project are not prescriptive.

## References

- C. Baranger and C. Mouhot, *Explicit spectral gap estimates for the linearized Boltzmann and
  Landau operators with hard potentials*, arXiv:math/0607532v1. Page numbers are those of the arXiv
  version.
- S. Chapman and T. G. Cowling, *The Mathematical Theory of Non-uniform Gases*, 3rd ed., Cambridge
  University Press, 1970 (reprint 1990).
- E. M. Lifshitz and L. P. Pitaevskii, *Physical Kinetics*, Course of Theoretical Physics 10,
  Pergamon, 1981.
- C. Villani, *Fisher information in kinetic theory*, arXiv:2501.00925.
