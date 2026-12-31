# Roadmap: Guillemin–Kazhdan calculus and vertical Fourier analysis

**Summary.** At a point of an oriented Riemannian surface the unit tangent vectors form a circle. We can take the Fourier series of a function of position and direction along each such circle. Its components make sense globally, even when there is no continuous choice of a first direction. The geodesic vector field sends each mode into its two neighbours. Its two components are the Guillemin–Kazhdan operators.

For any smooth circle action on a compact manifold, prove that the Fourier series of a smooth complex function reconstructs it after every finite sequence of derivatives along smooth real vector fields, absolutely in the uniform norm. On the unit tangent bundle of a closed oriented surface, give explicit tail bounds for words in the raising, lowering and vertical derivatives. Identify the formal adjoints of the raising and lowering operators. On mode `k`, prove that the squared L² norm of the lowered function minus that of the raised function equals `k/2` times the integral of Gaussian curvature weighted by the squared modulus of the function. Characterize precisely which finite sums of modes represent symmetric tensors. Show how symmetrized covariant differentiation acts on those sums.

**Fourier analysis** supplies inversion on a single circle. **Special functions and group models** supplies circle weights. **Riemannian geometry of surfaces** supplies the moving frame and curvature. **Riemannian manifolds with convex boundary** supplies the ambient geodesic flow, of which we use the boundaryless part. **Differential geometry** supplies integration of forms and Stokes' theorem.

Layer 0 starts with a continuous circle action. Layer 1 turns commutation and integration by parts into a smooth Fourier calculus. Layer 2 realizes it intrinsically on surfaces. Layer 3 identifies the round model on the rotation group. Layer 4 treats tensors and transport.

The opening proofs in [Suggested.lean](Suggested.lean) fix the orbit conventions. The main convergence targets are `differentiated_reconstruction` in §0.3 and `shifted_reconstruction` in §1.3. Further statements cover the curvature identity, its geometric hypotheses, the tensor correspondence, differentiation along geodesics and the Hilbert commutator.

## Conventions

Manifolds are finite dimensional, smooth, Hausdorff and second countable, without boundary. Closed means compact without boundary. The metric is smooth. Write `π : SM → M` for the unit tangent bundle and `J` for the positive quarter-turn in each oriented tangent plane. Rotate by
`ρ_t(x, v) = (x, cos(t) v + sin(t) Jv)`, with period `2π`. Pull back by **positive** time, so `Vu = ∂_t(u ∘ ρ_t)|_{t=0}`. The forward geodesic field is `X`. Set

```text
[A,B] = AB − BA,    H = X_⊥ = [X,V],    R = η₊ = (X + iH)/2,    D = η₋ = (X − iH)/2.
```

A function of mode `k ∈ ℤ` transforms by `exp(ikt)`. Write `Ω_k` for the smooth functions of that mode. Use `⟨u, w⟩ = ∫ u conj(w) dμ`, linear in the first slot. Reverse the arguments of Mathlib's complex inner product when translating this convention. Adjoints are formal identities on smooth functions. Take `K = 1` on the round unit sphere.

## Layer 0: Fourier analysis along circle orbits

### 0.1 Projections on functions

Let `ρ` be a continuous action of `ℝ/(2πℤ)` on a Hausdorff space `Y`. For continuous `u : Y → ℂ` use the existing Fourier coefficient of the orbit map to set

```text
P_k u(p) = (2π)⁻¹ ∫₀^{2π} exp(−ikt) u(ρ_t p) dt.
```

Prove continuity in `p` by integration over the compact parameter, complex linearity, naturality under continuous equivariant maps, and `P_k u(ρ_t p) = exp(ikt) P_k u(p)`. Prove `P_j P_k = δ_{jk} P_k` and that the range is exactly the space of mode `k`. Show `conj(P_k u) = P_{−k} conj(u)` and `P_j(fu) = f P_{j−k} u` for `f` of mode `k`. Prove uniqueness of a continuous function from all its projections by orbitwise uniqueness. No freeness is required.

For compact `Y` bundle `P_k` as a continuous complex-linear map on `C(Y, ℂ)` of norm at most one.

*Needs:* Mathlib `AddAction`, `AddCircle.fourierCoeff`, `AddCircle.fourierBasis`, `ContinuousMap.evalCLM` and Tau Ceti `TauCeti.fourierCoeff_comp_add_right`.

*Check:* On the translation circle `u(t) = exp(−2it)` has `P_{−2} u = u` and `P₂ u = 0`. At a fixed point `P_k u = 0` for `k ≠ 0`. The pullback by negative time would interchange the two indices.

### 0.2 From one orbit to all fibres

Retain the continuous action and continuous `u`. For a single orbit on which the lift `t ↦ u(ρ_t p)` to `ℝ` is `C²`, uniform inversion is a library sanity check. Apply `AddCircle.hasSum_fourier_series_of_summable` to the continuous orbit map with `TauCeti.summable_fourierCoeff_of_contDiff`.

For compact `Y` assume that the first two time derivatives exist and are jointly continuous in `(p, t)`. Write `V^j u(p)` for their values at time zero. Show by translation that the derivatives at any time are `V^j u(ρ_t p)`. Deduce

```text
P_k(Vu) = ik P_k u,    k² ‖P_k u‖∞ ≤ ‖V²u‖∞.
```

Bound the zero mode using §0.1. Prove `∑_k ‖P_k u‖∞ < ∞` and `HasSum` with sum `u` in `C(Y, ℂ)` by evaluation on each orbit. For integer `N ≥ 1` bound the sum of the norms over `|k| > N` by `2 ‖V²u‖∞ / N`. Prove uniqueness of any character expansion summing in this norm by applying the continuous projections.

*Needs:* §0.1, Mathlib `AddCircle.hasSum_fourier_series_of_summable`, `Real.summable_one_div_int_pow` and Tau Ceti `TauCeti.fourierCoeffOn_iteratedDeriv`, `TauCeti.norm_fourierCoeffOn_le`, `TauCeti.summable_fourierCoeff_of_contDiff`.

*Check:* A nonzero constant has `V²u = 0`. The second derivative controls the entire tail and gives no bound on `P₀ u`.

### 0.3 Smooth projections and differentiated reconstruction

For a smooth action on a manifold and smooth `u`, prove `P_k u` smooth. In a chart on `Y`, use a full real period `[0, 2π]` for the angular variable. Pass finite derivatives in the base variable through the angular integral, with uniform bounds on compact chart subsets times the circle. Prove `u ∈ Ω_k` if and only if `Vu = iku` by differentiating `exp(−ikt) u(ρ_t p)`. Identify `P₀` with averaging and characterize its image by `Vu = 0`.

Now assume `Y` compact, of any finite dimension. Let `W = A₁ ⋯ A_r` denote any finite composition of derivatives along smooth real vector fields on `Y`, with `A₁` acting last and the empty word acting as the identity. Prove absolute summability in the uniform norm and uniform reconstruction by symmetric partial sums.

```text
∑_{k ∈ ℤ} ‖W P_k u‖∞ < ∞,    ∑_{|k| ≤ N} W P_k u → Wu uniformly as N → ∞.
```

For `F(t, y) = u(ρ_t y)`, apply `W` in the variable `y` with `t` fixed. Passing these derivatives through the integral identifies `W P_k u(y)` with the Fourier coefficient of index `k` of `t ↦ W_y F(t, y)`. The fields need not commute with rotations. As in §0.2, bound `k² ‖W P_k u‖∞` by the supremum of `|∂²_t (W_y F)|` on the circle times `Y`, and bound the zero coefficient separately. Invert at `t = 0` for each `y`. No global frame or invariant measure on `Y` is required.

*Needs:* §§0.1–0.2, Mathlib `ContDiffOn.parametric_integral` and the chain rule.

*Check:* A function invariant under rotation by `π` can have mode two. Invariance under every rotation is needed for pure mode zero.

### 0.4 Comparison with circle weights

Suppose `Y` is compact. Identify the additive circle with the multiplicative circle by `t ↦ exp(it)`. Verify that this carries probability Haar measure to probability Haar measure and the character `k` to `z ↦ z^k`. For the representation `U(exp(it))u = u ∘ ρ_t` prove joint continuity of evaluation `(t, u) ↦ U(exp(it))u` in the uniform norm, using compactness and the isometry property. Prove that the range of `P_k` agrees with weight `k` in SpecialFunctionsGroupModels §3.3. Identify `P_k` with the Banach isotypic projector for the one-dimensional representation `z ↦ z^k` by applying evaluation at `p` under the integral. Use joint continuity here, without requiring operator-norm continuity in `t`.

*Needs:* §0.1, SpecialFunctionsGroupModels §3.3; Tau Ceti `ContRepresentation.locallyConvexIsotypicProjector_apply_eq_integral`.

## Layer 1: Differentiating a Fourier expansion

### 1.1 Raising, lowering and curvature

Let `Y` be a smooth circle space as in §0.3. Assume real smooth vector fields `X, H` satisfy `[X,V] = H`, `[V,H] = X` and `[X,H] = −qV` for a smooth real invariant function `q`. Act on complex functions by complex-linear extension. State the following identities for operators on smooth functions so they also apply to a rotation group presented by smooth matrix restrictions.

Prove the Leibniz rules, `X = R + D`, `H = (R − D)/i`, `conj(Ru) = D conj(u)` and the conjugate identity. Compute `[V,R] = iR`, `[V,D] = −iD` and

```text
[D,R] = −(i/2) qV,    R Ω_k ⊆ Ω_{k+1},    D Ω_k ⊆ Ω_{k−1},
(DR − RD)u = (k/2) qu    for u ∈ Ω_k.
```

*Needs:* §0.3, Mathlib `VectorField.mlieBracket`.

*Check:* For `q = 0` the two operators commute even on nonzero modes. For a nonconstant `q`, invariance means `Vq = 0` and does not imply `Rq = 0`.

### 1.2 Pairing and projected derivatives

Assume further that `Y` is compact with a finite positive Borel measure of full support, invariant under the circle, and that `X, H` are skew for the smooth pairing. Show `V` is skew by differentiating invariance. Prove `R* = −D`, `D* = −R`, orthogonality of distinct modes and `⟨P_k u, w⟩ = ⟨u, P_k w⟩`. Pair the commutator with `u ∈ Ω_k` to obtain

```text
‖Du‖₂² − ‖Ru‖₂² = (k/2) ∫_Y q |u|² dμ.
```

Prove `R P_k = P_{k+1} R`, `D P_k = P_{k−1} D` and `V P_k = P_k V`. For the first identity, both sides have mode `k + 1` and have the same pairing with every smooth test of that mode, since `D` takes each such test to mode `k`. Use the difference as a test and full support for pointwise equality. Derive the others with the corresponding shift. This argument uses no termwise differentiation of an infinite sum.

*Needs:* §§0.1–0.3, §1.1, Mathlib integration under a parameter and invariance of integrals under measure-preserving maps.

*Check:* For `q > 0` the operator `D` is injective on positive modes and `R` on negative modes. For `q < 0` the roles reverse. Constants survive in both kernels at `k = 0`.

### 1.3 Absolute convergence of all differentiated series

Keep the hypotheses of §1.2. For a word `W` in `R, D, V`, including the empty word, let `s` count raises minus lowers. Prove `W P_k = P_{k+s} W`. Apply §0.2 to `Wu` and reindex. Prove absolute summability in the uniform norm and the following shifted tail bound for integer `N > |s|`.

```text
∑_{k ∈ ℤ} W P_k u = Wu    in C(Y, ℂ),
∑_{|k| > N} ‖W P_k u‖∞ ≤ 2 ‖V²(Wu)‖∞ / (N − |s|).
```

Deduce Parseval's identity by convergence in `L²`. Prove that `Xu = f` for smooth `u, f` is equivalent to `R P_{k−1} u + D P_{k+1} u = P_k f` for every `k`. See [PSU, §6.1].

For any compact smooth circle space as in §0.3, show that the series converges in every smooth seminorm on compact chart subsets. Extend coordinate fields near each such subset by a smooth cutoff and apply §0.3. When `X, H, V` are a global frame, also deduce this from the shifted estimates by expressing each coordinate derivative in the frame and iterating the product rule. For any bounded complex sequence `(a_k)` prove that `∑_k a_k P_k u` defines a smooth function, with `W` applied by summing `a_k W P_k u`. Use local uniform convergence of the functions and their derivatives inductively. Prove that its `j`th component is `a_j P_j u`, and that composition corresponds to pointwise multiplication of sequences.

*Needs:* §§0.2–0.3, §§1.1–1.2, Mathlib smooth cutoffs and `hasFDerivAt_tsum_of_isPreconnected`.

*Check:* For `W = R` the term that lands in the constant mode comes from `k = −1`. The translated tail bound must allow for this shift.

## Layer 2: The unit tangent bundle of an oriented surface

### 2.1 Rotating the fibre

Let `M` be an oriented Riemannian surface. Use the smooth sphere bundle of radius one in `TM`. In a local smooth oriented orthonormal frame `(e₁, e₂ = Je₁)` write `v = cos(θ) e₁ + sin(θ) e₂`. Construct these frames by normalizing a local nonzero section and applying `J`. Identify the resulting angular trivializations with the sphere-bundle atlas, using the two inner products with the frame as inverse coordinates. Prove smoothness of the circle action.

If `e₁′ = cos(α) e₁ + sin(α) e₂` on an overlap, use local smooth lifts of the angle to prove

```text
θ′ = θ − α (mod 2π),    a′_k = exp(ikα) a_k    when P_k u = a_k(x) exp(ikθ).
```

Prove independence of the lift and the converse gluing statement for smooth families obeying this transition rule. In particular, pullback identifies smooth base functions with `Ω₀`. If `M` is compact use compactness of the sphere bundle. See [PSU, §§3.5 and 6.1].

*Needs:* §§0.1–0.3, Mathlib `Orientation.rotation` and Tau Ceti `TauCeti.Manifold.Orientation.contMDiff_rightAngleRotation`, `TauCeti.sphereBundleChartedSpace`, `TauCeti.isManifold_sphereBundle`, `TauCeti.isSmoothEmbedding_coe_sphereBundle`, `TauCeti.isCompact_setOf_norm_eq_bundle`.

*Check:* For `k = 1` and `α = π/2`, `a₁′ = i a₁` and `exp(iθ′) = −i exp(iθ)`. The product is unchanged.

### 2.2 The geodesic frame

Use the Levi-Civita connection form `∇e₁ = ω e₂` and `dω = −K dA_g`, where `K` is the sectional curvature of the tangent plane. Show `ω′ = ω + dα`. In angular coordinates set `Yʰ = Y − ω(Y) ∂_θ` for a vector at the base. Prove that the lift is independent of the frame and corresponds to parallel transport of the velocity. In particular, a curve in `SM` is horizontal precisely when `θ̇ = −ω(ẋ)`.

Take `X` from the ambient sphere-bundle geodesic flow of RiemannianManifoldsWithConvexBoundary §5.1, with its ambient manifold equal to `M`. Identify `X = vʰ` by the parallel velocity equation. Only a local flow is needed. Prove `V = ∂_θ`, `H = (−Jv)ʰ` and that these three fields form a smooth frame. Compute

```text
[X,V] = H,    [V,H] = X,    [X,H] = −KV.
```

For the last bracket compute its horizontal part by torsion freeness and its vertical part by applying `dθ + ω` to the bracket. Deduce the identities of §1.1 with `q = K ∘ π`. See [PSU, §3.5].

*Needs:* §1.1, §2.1, RiemannianGeometry §1.1, RiemannianGeometry/Surfaces §3.2, RiemannianManifoldsWithConvexBoundary §5.1; Mathlib `CovariantDerivative.leviCivitaConnection`, `VectorField.mlieBracket` and Tau Ceti `CovariantDerivative.sectionalCurvature`.

*Check:* In a positively oriented conformal chart `g = w⁻²(dx² + dy²)`, `w > 0`, derive the lifts `h₁ = w ∂_x − w_y V` and `h₂ = w ∂_y + w_x V` of its oriented orthonormal frame and `K = w(w_{xx} + w_{yy}) − w_x² − w_y²`. Constant `w` gives zero curvature and stereographic `w = (1 + x² + y²)/2` gives one.

### 2.3 Volume and integration by parts

Show the local forms `π* dA_g ∧ dθ/(2π)` glue to a positive volume form `ν` for the base-then-fibre orientation. Write `dvol_g` for the area measure. For continuous functions with compact support in each trivialization prove that integration against `ν` equals integration with `dθ/(2π)` followed by `dvol_g`. Use a partition of unity on the base to obtain this formula globally and identify the induced measure `μ`. Prove full support, rotation invariance and `π_* μ = dvol_g`.

Compute `ν(X, H, V) = −1/(2π)`. Evaluate each of `ℒ_X ν, ℒ_H ν, ℒ_V ν` on the frame using §2.2, and show they vanish. For compactly supported smooth test products apply Stokes to `d(ι_A(fν))`, `A = X, H, V`. Deduce skewness on a closed surface by taking `f = u conj(w)`, handling real and imaginary parts separately.

*Needs:* §§2.1–2.2, DifferentialGeometry §1.4, §5.3, §12.4; Tau Ceti `TauCeti.riemannianVolumeForm`, `TauCeti.riemannianVolume`, `TauCeti.integralTopForm_mextDeriv_eq_zero`.

*Check:* A change of frame replaces `dθ` by `dθ − dα`. The extra term wedged with the base area form vanishes. The mass of `SM` over the unit sphere is `4π`.

### 2.4 Intrinsic vertical Fourier theorem

On every closed oriented surface specialize §§1.2–1.3. State for `SM` the projection shifts, smooth reconstruction with the differentiated tail estimates, Parseval, `R* = −D` and the Guillemin–Kazhdan identity

```text
‖Du‖₂² − ‖Ru‖₂² = (k/2) ∫_{SM} (K ∘ π) |u|² dμ,    u ∈ Ω_k.
```

In `surface_realization`, present `SM` by its smooth embedding in `TM` with image the unit vectors. The positive quarter-turn specifies the orientation. The differential of the embedding carries `X` to the geodesic spray. Construct the fields and measure and prove the hypotheses of `curvature_identity` with `q = K ∘ π` and `π_* μ = dvol_g`.

State the injectivity consequences for both strict curvature signs. The equality itself permits changing sign. See [PSU, §§6.1 and 6.5].

*Needs:* §§1.2–1.3, §§2.1–2.3.

*Check:* On a flat torus with a parallel frame, the nonzero field `exp(ikθ)` is killed by both `R` and `D`. Weakening either strict sign hypothesis to a weak inequality would fail.

## Layer 3: The round sphere as a rotation group

### 3.1 Smooth functions and measure

On the outward oriented unit sphere use the established homeomorphism `SS² ≃ SO(3)`. Its columns are `A = (x, v, w)` with `w = x × v` after applying the differential of the sphere inclusion to the velocity. Show that pullback identifies smooth functions on `SS²` with restrictions of smooth functions of the nine real matrix entries. Prove this for complex values and for real values.

For the reverse passage from an intrinsic function to an ambient extension, normalize the first column of a nearby matrix, project the second orthogonally to it and normalize, then complete by cross product. Show that the first two resulting vectors give a smooth map into `SS²` by the sphere and sphere-bundle embeddings. Prove that the construction fixes the frames. Use an ambient smooth cutoff equal to one on the group and supported in the open set where these normalizations are defined.

Show that left multiplication is the lift of a spatial rotation and preserves `μ`. Deduce that the pushforward of `μ` is Haar measure scaled to mass `4π`, also right invariant by compactness.

*Needs:* §§2.1–2.3, Mathlib `Matrix.specialOrthogonalGroup`, smooth cutoffs, uniqueness of Haar measure and Tau Ceti `TauCeti.sphereUnitTangentHomeomorphSpecialOrthogonalGroup`.

*Check:* Integration of `1` gives `4π` on both spaces. Normalizing the group to a probability space would multiply the squared norms by `1/(4π)`.

### 3.2 Columns, flows and sign tests

Identify the three flows with right multiplication by one-parameter rotation subgroups. Derive their velocities

```text
X A = (v, −x, 0),    H A = (−w, 0, x),    V A = (0, w, −v).
```

For `X` use the lifted great circle `x cos(t) + v sin(t)`. For `V` rotate the last two columns. Compute `H` by the bracket. Show the vertical rotations act transitively on every fibre with least positive period `2π`. Prove differentiation of restrictions independent of extension, and identify projections, the differentiated sums and the identity of §2.4 in the column model with `K = 1`. In particular `D` is injective in positive modes.

*Needs:* §2.4, §3.1, Tau Ceti `TauCeti.sphereGreatCircle`, `TauCeti.isGeodesicCurve_sphereGreatCircle`.

*Check:* For `0 ≠ a ∈ ℝ³` put `b = a · x` and `z = a · (v − iw)`, extending the dot product complex linearly. Verify `Vz = iz`, `Rb = z/2`, `Rz = 0`, `Dz = −b`, `(DR − RD)z = z/2` and `‖Dz‖₂² = ‖z‖₂²/2`.

## Layer 4: Tensors and transport

### 4.1 The finite-mode dictionary

On any oriented Riemannian surface, for a smooth symmetric covariant `m`-tensor `f` with complex values and real multilinearity, `m ≥ 0`, define `ℓ_m f(x, v) = f_x(v, …, v)`. Prove a linear isomorphism onto the smooth functions with modes in `{−m, −m + 2, …, m}`. In each oriented frame prove that evaluation identifies symmetric forms with homogeneous polynomials by polarization. Use the basis `(v₁ + iv₂)^j (v₁ − iv₂)^{m−j}` for `0 ≤ j ≤ m`. Recover the coefficients from the vertical projections. Show smoothness and glue by uniqueness. Use orbitwise uniqueness to exclude any remainder, without compactness of the surface.

The statement `tensor_dictionary` tests the restriction of a function on `TM` to the unit vectors. Any smooth function on `SM` admits such a representative by composing with radial normalization away from zero and assigning any value at zero. Only smoothness along the unit set is needed. Testing in both orientations gives the same condition because the allowed indices are symmetric under `k ↦ −k`. For a symmetric field, prove equivalence of smoothness of the full diagonal polynomial on `TM` and smoothness of the field itself by polarization in local frames.

Prove compatibility with conjugation and with the averaged symmetric product, which corresponds to pointwise multiplication with ranks added. Characterize real tensors by `P_{−k} u = conj(P_k u)`. Metric multiplication preserves the function while adding two to the rank. Define trace by contraction in an orthonormal frame and show frame independence. For `m ≥ 2` prove that the fibre Euclidean Laplacian of the polynomial equals `m(m − 1)` times the polynomial of its trace. Deduce that trace-free tensors correspond precisely to the two extreme modes, counting zero once for `m = 0` and taking ranks zero and one as trace-free. See [PSU, §§6.3–6.4].

*Needs:* §§0.1–0.3, §2.1, Mathlib `ContinuousMultilinearMap`, polynomial algebra and Tau Ceti `ContinuousMultilinearMap.symmetric`, `ContinuousMultilinearMap.symmetrize`.

*Check:* `ℓ₂ g = 1` has only mode zero. A trace-free form `v₁² − v₂²` restricts to `cos(2θ)`.

### 4.2 Potential tensors along a geodesic

For a smooth symmetric covariant tensor `p` of rank `m − 1`, `m ≥ 1`, set `dˢp = Sym(∇p)`, averaging over all permutations. Prove `X ℓ_{m−1} p = ℓ_m(dˢp)`. At `(x, v)` choose a local unit field `s = cos(φ) e₁ + sin(φ) e₂` with `s(x) = v` and `dφ_x = −ω_x` by prescribing an affine first jet in a chart. Then `∇s(x) = 0` and `ds_x(v) = X_{(x,v)}` for the map into `SM`. Apply the covariant product rule to the evaluation on copies of `s`.

Equivalently, work on all of `TM` using the diagonal polynomial. For a local extension `s` of `v`, differentiate `p(s, …, s)` in the direction `v` and subtract the sum with `∇_v s` in each slot in turn. Show that this determines the diagonal of the unique symmetrized derivative and agrees with differentiation by the geodesic spray. This version works in every dimension and at arbitrary speed.

For a unit-speed geodesic `γ` defined on an open interval containing `[a, b]`, `a < b`, with `γ̂ = (γ, γ̇)`, deduce

```text
∫_a^b ℓ_m(dˢp)(γ̂(t)) dt = ℓ_{m−1} p(γ̂(b)) − ℓ_{m−1} p(γ̂(a)).
```

Prove vanishing for a closed lifted geodesic and for zero endpoint evaluations. See [PSU, Lemma 6.3.2 and §6.4].

*Needs:* §2.2, §4.1, Mathlib `intervalIntegral.integral_eq_sub_of_hasDerivAt` and Tau Ceti `TauCeti.contMDiff_totalSpace_symmetrize`, `CovariantDerivative.covariantDerivative_continuousMultilinearMap_apply`.

*Check:* For `m = 1` the answer is `p(γ(b)) − p(γ(a))`. For `m = 2` reversal interchanges the endpoints and negates each velocity, leaving the integral unchanged.

### 4.3 The fibre Hilbert transform

On a closed oriented surface define `ℋ` by the multiplier `−i sgn(k)`, zero at `k = 0`. Prove continuity in the smooth topology from the estimates of §1.3, preservation of real functions, skew-adjointness, commutation with `V`, and `ℋ² = −I + P₀`. Inspect the two shifts across zero to prove

```text
[ℋ,X]u = H(P₀u) + P₀(Hu).
```

Prove this first on a single mode and then for smooth functions using differentiated convergence. The same computation applies under the bracket hypotheses of §1.1 on a compact circle space. The smooth multiplier result uses §0.3 and the cutoff argument of §1.3, so this form of the commutator needs no choice of measure. See [PSU, §6.2].

*Needs:* §0.3, §§1.1–1.3, §2.4.

*Check:* On a mode-zero function the right side is `Hu`. On mode one it is `P₀(Hu)`, and on every mode `|k| ≥ 2` it vanishes.

## Worked examples

**The trace-free Hessian.** For a real smooth function `e` put `P = (∇²e)₀`. Prove that `J` is parallel from the oriented orthonormal frame equations. Apply `R` twice and use horizontal parallelism of `v, Jv` to obtain

```text
R²(e ∘ π)(x, v) = P₂(ℓ₂ P)(x, v) = ½(P_x(v, v) − i P_x(v, Jv)).
```

For a height function on the round sphere show both sides vanish, once by the pure-trace Hessian and once by the column test in §3.2. Then take its square `b²` to get `R²(b²) = z²/2`.

*Needs:* §2.2, §3.2, §§4.1–4.2, Tau Ceti `TauCeti.hessian_inner_coe_sphere`.

## Scope and ownership

This roadmap owns the passage from orbit coefficients to uniform and smooth sums for functions on a circle space, the surface frame calculus, its explicit round realization, and the tensor and transport identities above. The compact-group representation theory, the construction of the geodesic flow and the general theory of curvature and integration belong to the suppliers below. There is no global angular coordinate in the hypotheses.

The endpoint formula gives one source of invisible tensors. The converse, boundary regularity, injectivity of the geodesic ray transform, boundary rigidity, and gravitational lensing are outside this roadmap.

## Exact supplier contracts

### From Mathlib and Tau Ceti Fourier analysis

Use `AddCircle (2 * Real.pi)` with its probability Haar measure `AddCircle.haarAddCircle`. Use `AddCircle.fourier`, `AddCircle.fourierCoeff`, `AddCircle.fourierCoeff_fourier` and `AddCircle.hasSum_fourier_series_of_summable` for the characters, coefficients, pure-character test and inversion on a circle. For uniqueness use the complete Fourier basis on the circle and full support to upgrade equality almost everywhere for continuous representatives.

The Tau Ceti modules `TauCeti.Analysis.Fourier.AddCircle`, `TauCeti.Analysis.Fourier.FourierCoeffOn` and `TauCeti.Analysis.Fourier.Decay` supply translation, `TauCeti.fourierCoeff_eq_fourierCoeffOn`, the derivative multiplier `(2π i n/T)^j` at period `T`, coefficient bounds and summability for a single `C²` orbit. Use `ContDiffOn.parametric_integral` on the closed interval of length `2π` in charts. For differentiated series use `hasFDerivAt_tsum_of_isPreconnected` on relatively compact open balls in charts, with the norm bounds of §1.3.

### From SpecialFunctionsGroupModels and compact representation theory

[SpecialFunctionsGroupModels §3.3](../SpecialFunctionsGroupModels/README.md) specifies the weight space by `U(κ(z))u = z^k u`. Take `κ` to be the identity on the circle. Match this definition for the function representation of §0.4. Compare with the character integral of `TauCeti.RepresentationTheory.Compact.LocallyConvex.IsotypicProjector.Banach`. The finite-dimensional construction of [RepresentationTheory/CompactGroups §6.4](../RepresentationTheory/CompactGroups/README.md) alone does not cover `C(Y, ℂ)`.

### From RiemannianGeometry and its Surfaces roadmap

Use the curvature tensor and sectional curvature convention of [RiemannianGeometry §1.1](../RiemannianGeometry/README.md) and the oriented frame identity `dω = −K dA_g` in [RiemannianGeometry/Surfaces §3.2](../RiemannianGeometry/Surfaces/README.md). Only the local identity is used. The change of fibre angle, the lifted frame and its brackets belong to §§2.1–2.2. Use the positive rotation from `Orientation.rightAngleRotation`.

### From RiemannianManifoldsWithConvexBoundary and sphere geometry

Use the boundaryless ambient part of [RiemannianManifoldsWithConvexBoundary §5.1](../RiemannianManifoldsWithConvexBoundary/README.md) for the norm-one bundle, the generator of the geodesic flow and its identification with the restricted geodesic spray. Use the Levi-Civita spray and `TauCeti.Manifold.isMIntegralCurveOn_curveVelocityLiftWithin_iff` for the curve characterization. No boundary strata or exit times enter here.

Use `TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Sphere` for the manifold and embedding at constant radius one. Use `TauCeti.Geometry.Manifold.Instances.Stiefel.UnitTangent` for the round homeomorphism including its base and velocity column identities. Use the great-circle geodesic and height Hessian from the sphere geometry library. Smooth comparison, flow conventions and normalization of Haar measure on this model are the content of Layer 3.

### From DifferentialGeometry and the tensor bundle library

Use [DifferentialGeometry §§1.4, 5.3, 12.4](../DifferentialGeometry/README.md) for Cartan's formula, boundaryless Stokes, and comparison between the metric volume form and area measure. In particular use `TauCeti.mlieDerivForm_apply_vectorField` for the bracket computation and `TauCeti.integralTopForm_mextDeriv_eq_zero` for the integral of an exact top form.

Use symmetric continuous multilinear maps with scalar field `ℝ` and target `ℂ` viewed as a real normed space. Use `TauCeti.Geometry.Manifold.VectorBundle.ContinuousMultilinearMap.Symmetric` for smooth symmetrization and `TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.ContinuousMultilinearMap` for the evaluation rule, with the trivial connection on the value bundle. Section 4.1 supplies the fibre polynomial and Fourier identifications.

## References

**[GK]** V. Guillemin and D. Kazhdan, [Some inverse spectral results for negatively curved 2-manifolds](https://doi.org/10.1016/0040-9383%2880%2990015-4), Topology 19 (1980), 301–312. Historical reference for the raising and lowering calculus. Use [PSU] for the required identities.

**[PSU]** G. P. Paternain, M. Salo and G. Uhlmann, [Geometric Inverse Problems, with Emphasis on Two Dimensions](https://users.jyu.fi/~salomi/pub/GIP2D_driver.pdf), Cambridge University Press, 2023. Use §3.5 for the signs of the moving frame, §§6.1–6.2 for the vertical decomposition and Hilbert transform, §§6.3–6.4 for tensors and §6.5 for the energy identity. Section numbers refer to the linked text.

**Reading notes for [PSU].** The statement of Lemma 6.3.2 is correct. In the [last line of its proof](https://users.jyu.fi/~salomi/pub/GIP2D_driver.pdf#page=172) (printed p. 156), read `X ℓ_{m−1} p` since `p` has rank `m − 1`. In [Proposition 6.4.4, (b) ⇒ (a)](https://users.jyu.fi/~salomi/pub/GIP2D_driver.pdf#page=180) (printed p. 164), read `h = dˢ(ℓ_{m−1}⁻¹(−u))` and `p = ℓ_{m−1}⁻¹(−u)`, using the inverse on the image described in §4.1. The injectivity statement of that proposition is outside this roadmap.

**Motivation.** A private Lean development accompanying G. P. Paternain and G. Uhlmann, *Gravitational lensing of the CMB as a geometric inverse problem*, motivated the round example. Develop the mathematics independently using the public sources and library dependencies above. It supplies no required input to the roadmap. No private source files are included or licensed for reuse here.
