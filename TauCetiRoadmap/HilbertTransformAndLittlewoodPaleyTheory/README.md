# Roadmap: Hilbert transform and Littlewood–Paley theory

**Summary.** Which Banach spaces admit the principal-value Hilbert transform on Bochner `Lᵖ`? They are exactly the UMD spaces. The same constant governs the periodic Hilbert transform and every coordinate Riesz transform. Randomizing dyadic frequency projections then gives two-sided Littlewood–Paley estimates, including for spaces in which the square sum of the pointwise norms gives the wrong answer. The isotropic Mihlin theorem gives operator-valued Euclidean and periodic multipliers on all UMD spaces. Applications include Sobolev regularity and operator-Lipschitz estimates in Schatten classes. Dyadic shifts use the martingale inequalities from [UMD spaces][umd] and the Fourier tests from [operators on Bochner spaces][ops]. Transference identifies the Hilbert and Riesz norms. The resulting frequency decompositions extend the [Hilbert-valued square-function estimates][square] to UMD spaces and give the multiplier bounds used in the Sobolev and Schatten applications.

## Conventions

Write `1<p<∞` unless an endpoint is specified, `p′=p/(p-1)`, and `d≥1`. On Euclidean space use Lebesgue measure and the Fourier character `e^(−2πix·ξ)`; on the period-one torus use Haar probability. Write `hₓ` for the norm of the line Hilbert transform on `Lᵖ(ℝ;X)`, allowing `∞`, and `βₓ,βₓ⁺,βₓ⁻` for the UMD and one-sided randomization constants at this exponent. Use real signs in the Hilbert-transform characterization. Symbols act between complex Banach spaces. A scalar symbol with `m(-ξ)=conj(m(ξ))` preserves the real subspace. In the complex multiplier and Littlewood–Paley estimates, `βₓ` is the UMD constant for deterministic unimodular complex coefficients. The one-sided constants `βₓ⁺,βₓ⁻` and the Rademacher bounds use independent uniform phases on the unit circle (Steinhaus variables). Over the reals use signs. All these randomizations use probability measure.

## Layer 1: Fourier multipliers and dyadic shifts

### 1.1 Bounded Fourier multipliers on Bochner spaces

Start on inverse Fourier transforms of integrable frequency data. A bounded multiplier with symbol `m:ℝᵈ→𝓛(X,Y)` agrees there with `f↦𝓕⁻¹(m f̂)` whenever the input belongs to `Lᵖ`. Use a uniform essential bound and strong measurability on each vector; require products with integrable frequency data to be Bochner integrable. Density gives uniqueness for `1≤p<∞`. Prove the norm rules for sums and composable products and invariance under modulation, translation and invertible linear changes of variables. For `1<p<∞` and symbols Bochner measurable in operator norm, including the limit symbol, prove lower semicontinuity under pointwise strong a.e. limits of uniformly multiplier-bounded sequences. The space of these multipliers between two Banach spaces is complete. For scalar-valued functions (X=Y=ℂ) and 1≤p<∞, density on the common Fourier core identifies the scalar multiplier norm with the level-one norm in [Schatten classes and Schur multipliers, §9.2][schur]. For endomorphisms composition gives the algebra product. For operator-norm Bochner-measurable symbols and `1<p<∞`, under the bilinear dual pairing the adjoint symbol is `m(-ξ)*:Y*→X*` on the embedded dual Bochner space. Test on a norming subspace, without assuming reflexivity. Applying the adjoint theorem twice and restricting to `X` in its bidual identifies the scalar multiplier norms on `Lᵖ(X)` and `Lᵖ′(X*)`. Conjugate-symmetric scalar symbols preserve real inputs, with the same norm in the Gaussian complexification. Convolution by a finite complex measure has norm at most its total variation. At `p=1`, recover the scalar-symbol isometry with the measure algebra for nonzero `X` via the scalar translation-invariant `L¹` representation (apply the operator to a contractive approximate identity and take a weak-* measure limit). [I, §§5.2–5.3, pp. 388–410][I]

A family has Rademacher `p`-bound `C` when `‖Σ εⱼTⱼxⱼ‖ₚ ≤ C‖Σ εⱼxⱼ‖ₚ` for all finite choices of its operators and vectors. A singleton has bound equal to its norm. Minkowski gives the sum rule, and two applications of the defining inequality give the product rule. At the same exponent the bound passes to families with `Tx` in the closed absolutely convex hull of the original values on each `x` (`radBound_of_closedAbsConvexHull_image`). Apply phase contraction and convexity on each finite test, then take limits. This covers the face averages, traces and hat weights below. [Real signs and unit-circle variables, §7.2][mart]

For `1<p<∞`, prove the converse necessary condition of Clément and Prüss. At operator-norm Lebesgue points of a Bochner-measurable representative the family of symbol values has Rademacher `p`-bound between the essential supremum of the symbol norm and the multiplier norm. Test finitely many modulated wave packets against dual packets and shrink their Fourier supports. The necessity argument applies to arbitrary Banach spaces. [I, Theorem 5.3.15][I] · [Erratum to p. 408][errata]

*Needs:* OperatorsOnBochnerSpaces §§2.5–2.6 and §§5.1–5.4; BochnerSpaces §4.2 and §8.1; BanachValuedMartingales §7.2; SchattenClassesAndSchurMultipliers §9.2; Mathlib Bochner Fourier inversion, measure convolution and the Riesz–Markov representation for positive functionals. Use real and imaginary parts and Jordan decomposition for the complex measure representation.

### 1.2 Random dyadic shifts and the Hilbert principal value

On a UMD space, a Haar shift generated by a bounded combination of Haar functions on one generation of `[0,1)` converges unconditionally in `Lᵖ`. The two scale cutoffs converge almost everywhere. With generator bounded by one, the randomized output is bounded by `βₓ⁺‖f‖ₚ`, and bounds the output norm divided by `βₓ⁻`. Parameterize translated dyadic grids by independent fair binary digits. At each generation the offset is uniform on one cell. Averaging that generation gives convolution by a dilate of `φ=k*ȟ` for every locally integrable Banach-valued input. For every probability on the dilation interval `[1,2)`, prove Bochner integrability at almost every spatial point and in `Lᵖ`. Logarithmic averaging over a doubling interval gives the continuous-scale bound `(log 2)βₓ⁻βₓ⁺`; the dyadic convolution sum with independent random signs or phases has `Lᵖ(Ω×ℝ)` bound `βₓ⁺‖f‖ₚ`. [I, §5.1, pp. 375–385][I]

For the odd Petermichl kernel the factor converting the continuous average to `H` is `-8/π`. For arbitrary Banach targets, bound the two truncation errors in norm and almost everywhere, including scale intervals `a≤b≤2a`. At the small end use the zero integral of the kernel. At the large end bounded support and Hölder’s inequality suffice. For UMD targets the truncations `π⁻¹ ∫[ε<|t|<R] f(x−t) dt/t` converge in `Lᵖ` and a.e. as `ε↓0,R↑∞` independently. The limiting operator has norm at most `2βₓ⁻βₓ⁺`. In `hilbertNorm_le_randomConstants` both one-sided constants use independent real signs, also for the underlying real space of a complex target. For the converse in §2.2, bounded convergence in `Lᵖ` alone suffices. Almost everywhere convergence follows. This proof also gives the randomized estimate for the even kernel `h*ȟ` needed in §3.1. The existing Hilbert-valued `L²` realization fixes the sign and factor `π⁻¹`. [I, Theorem 5.1.13][I] · [Tau Ceti line Riesz transform][riesz]

*Needs:* UMDSpaces §§1.1–1.2 and §2.2; OperatorsOnBochnerSpaces §4.2 and §5.1; BochnerSpaces §4.2.

## Layer 2: The Hilbert transform, transference and Riesz transforms

### 2.1 Euclidean and periodic transference

For `1<p<∞`, restrict an operator-valued Euclidean multiplier to `ℤᵈ` at points which are Lebesgue points on every vector, with the specified values there. The torus multiplier norm is bounded by the Euclidean norm. Conversely, for a symbol continuous off zero, a uniform multiplier bound on mean-zero trigonometric polynomials at mesh sizes `εₙ ↓ 0` gives the Euclidean bound with the liminf along that sequence. Use vector polynomial density, radial localization, periodic averaging and the Riemann-sum limit for sampled Fourier transforms of Schwartz functions. For degree-zero homogeneous symbols define the zero mode by the spherical average. Radial localization at zero then gives equality of the Euclidean, full-torus and mean-zero torus norms even when the origin is not a Lebesgue point. [I, §§5.2 and 5.7, pp. 390–393, 457–463][I]

For periodic averaging take `1≤p<∞` and a continuous window `φ:ℝᵈ→ℂ` with `|φ(x)|ᵖ≤C(1+|x|)^(−d−δ)` for some `C≥0` and `δ>0`. For every periodic `f∈Lᵖ(𝕋ᵈ;X)`, `ε^(d/p)‖φ(ε·)f‖_{Lᵖ(ℝᵈ;X)} → ‖φ‖_{Lᵖ(ℝᵈ)}‖f‖_{Lᵖ(𝕋ᵈ;X)}` as `ε↓0`. The decay bounds the tails uniformly in the shift, and continuity gives uniform convergence of the shifted Riemann sums on each compact set. Both Schwartz and compactly supported continuous windows satisfy the hypothesis.

For any full-rank period lattice `Λ=Aℤᵈ`, use Haar probability on `ℝᵈ/Λ` and apply §1.1 to `ξ↦m(A⁻ᵀξ)`. This gives the same restriction bound on the dual lattice `Λ*=A⁻ᵀℤᵈ` and the reverse bound along `εₙΛ*`. With the spherical-average convention in these coordinates, the zero mode of a homogeneous symbol is the average of `θ↦m(A⁻ᵀθ)` on the unit sphere.

*Needs:* §1.1; OperatorsOnBochnerSpaces §§5.1–5.4 and §7.2; Mathlib characters on the additive circle and product Haar probability.

### 2.2 Hilbert transforms, Fourier series and UMD

Identify the principal value on inverse transforms of `L¹` with the symbol `−i sgn(ξ)`. The truncated multipliers have modulus at most 2 and converge off zero. Hence `H² = −I` on the line. On the torus the square is `−I + P₀`, where `P₀` is the mean. Boundedness of the periodic transform is equivalent to uniform boundedness of symmetric Fourier partial sums and to norm convergence of those sums for every `f`. If the periodic norm is `h`, their supremum lies between `h/2 − 1` and `h+1`.

For necessity use adapted, mean-zero trigonometric polynomials on products of circles. Fast integer frequency separation transfers a signed sum of the coordinate Hilbert transforms to one periodic transform with the mean-zero norm. Density gives the same signed inequality for all adapted mean-zero `Lᵖ` inputs. Applying it twice gives `β(p,X;ℝ) ≤ h²`. Combine §1.2 and §2.1 to identify all three Hilbert norms and obtain the UMD equivalence over either scalar field. On the line all nondegenerate interval projections have the same norm in `[hₓ/2,hₓ]` by modulation and dilation. On real scalar inputs the mean-zero harmonic conjugate is characterized by disappearance of the negative frequencies. [I, §§5.2–5.4 and Corollary 5.7.7][I]

*Needs:* §§1.1–1.2 and §2.1; UMDSpaces §1.1; Mathlib Fourier series on the circle.

**Check.** The periodic Hilbert transform sends `cos(2πt)` to `sin(2πt)` and kills constants.

### 2.3 Riesz transforms and weak second derivatives

For each unit vector `v` and `λ≥0`, the multiplier with symbol `−i⟨ξ,v⟩/√(λ+|ξ|²)` has norm `hₓ`. For the lower bound dilate the frequency in direction `v` to obtain the directional Hilbert symbol in the limit. For `λ=0` the spherical average of directional Hilbert transforms gives the upper bound with total weight one. [I, 5.5.1–3, pp. 430–432][I]

For `λ>0`, take the homogeneous Riesz symbol in dimension `d+1` along `(v,0)` and replace its last frequency `s` by `√λ+εs`. For each `ε>0`, translation and dilation preserve the norm. As `ε↓0` the symbols converge almost everywhere to the regularized symbol, independent of `s`. Lower semicontinuity from §1.1 gives the upper bound `hₓ`. Fubini identifies the norm of the limiting multiplier with its norm in dimension `d`. For a real Banach target, identify both transforms on tensors of real scalar Schwartz functions with vectors. Their symbols are conjugate-symmetric, and Gaussian complexification at exponent `p` preserves both operator norms by §1.1. Thus the same equality holds on real `Lᵖ`, with norm `∞` when there is no bounded extension.

On a UMD space, if `f` and its weak Laplacian belong to `Lᵖ`, then for any directions `v,w∈ℝᵈ` the weak derivative `D_w D_v f` belongs to `Lᵖ` and satisfies `‖D_w D_v f‖ₚ ≤ hₓ²‖v‖‖w‖‖Δf‖ₚ`. On Schwartz functions use `D_w D_v f=R_w R_v(−Δf)`, where the Riesz symbol is linear in its direction. For every Banach target and `1≤p<∞`, [graph approximation, §5.4][ops] applied to Δ gives compactly supported smooth approximants for both `f` and its weak Laplacian. This passes the estimate to weak derivatives in the stated UMD range. [I, Proposition 5.5.4 and Lemma 5.5.5][I] · [Erratum to Lemma 5.5.5][errata]

*Needs:* §§1.1–1.2 and §2.2; OperatorsOnBochnerSpaces §5.4 and §6.1; Tau Ceti Riesz symbols and kernels.

## Layer 3: Littlewood–Paley inequalities and Mihlin multipliers

### 3.1 Sharp frequency projections on the line and in higher dimensions

Work first over complex scalars, since a single nonsymmetric band need not preserve real-valued functions. For signed dyadic half-line intervals let `Δ_I = T(1_I)`. The randomized `Lᵖ` norm of the sum of their projections is between `‖f‖ₚ/C` and `C‖f‖ₚ`, with `C=40hₓβₓ`. Keep the homogeneous system and the inhomogeneous system with a single low interval. For either decomposition the upper estimate with constant `C` bounds one interval projection by `C`: keep its term by contraction. The interval projection estimate of §2.2 (`line_LittlewoodPaley_upper_converse`) then gives `hₓ≤2C`, hence UMD. Start with the even Haar convolution from §1.2, whose Fourier transform stays nonzero on the reference band. The sum of the suprema of its reciprocal and its first derivative on `[1/2,1]` is at most `π²/4+2π<9`. On each sign and scale, integrate the scalar derivative against interval projections written as differences of modulated Hilbert transforms. This gives the randomized estimate for these particular smooth factors directly. Duality and frequency reconstruction give the lower estimate. [I, Lemmas 5.3.21–5.3.23 and Theorem 5.3.24][I]

In `ℝᵈ` use the dyadic Whitney cubes `Q` with `dist∞(Q,0)=ℓ(Q)`. There are `2ᵈ(2ᵈ−1)` shapes up to common dyadic dilation. Prove the two-sided estimates both with independent signs per cube and with one sign per shell; also group the low cubes into a single central cube. The bound is `10·8ᵈ hₓᵈ βₓ`. The shell at scale `k` is the part of `[−2^(k+1),2^(k+1))ᵈ` outside `[−2^k,2^k)ᵈ`. A point of the outer cube lies in the shell as soon as one coordinate lies outside the inner interval. Obtain the rectangular projection as an alternating sum of modulations of the tensor Hilbert transform. For each shape, choose a coordinate separated from zero and use the one-dimensional Haar convolution there. The rectangular fundamental theorem of calculus for the reciprocal on that band proves the needed localized bound. No product-space contraction property is required. [I, pp. 434–446][I]

*Needs:* §§1.1–1.2 and §2.2; UMDSpaces §§1.1–1.2 and §2.1; BochnerSpaces §8.1.

### 3.2 Smooth cutoffs and periodic Littlewood–Paley inequalities

Construct the partition by subtracting adjacent dyadic dilates of a radial low-pass cutoff. For a nonnegative smooth frequency partition supported on `1/2≤|ξ|≤2` whose dyadic dilates sum to one off zero, prove the two-sided randomized estimate with `C=c(d,ψ) hₓᵈ βₓ`. Write `K=𝓕⁻¹ψ` for the physical kernel and `K_t(x)=t^(−d)K(x/t)` for its dilates. For the upper estimate localize to the finitely many overlapping shells and use the bounded mixed derivatives of this fixed cutoff against the rectangular projections of §3.1. For the lower estimate use duality and a companion cutoff identically one on the support. The series converge in the product `Lᵖ` over finite sets of scales. Even cutoffs and symmetric shells also act on real targets, with independent real signs. Existing scalar and Hilbert-valued square functions supply normalization and the `p=2` check. [I, pp. 445–448][I] · [Tau Ceti square functions][square]

On the torus retain the zero-frequency block. Single out the positive and negative integer intervals on the circle, and use cubic shells in higher dimension. For a finite polynomial move the Euclidean boundaries by a small dilation so that its occupied lattice points have the desired membership; then transfer and pass by density. This gives the same constants as §3.1. [I, Theorems 5.7.10 and 5.7.12][I]

*Needs:* §§2.1–2.2 and §3.1; BochnerSpaces §8.1; Mathlib trigonometric polynomials.

### 3.3 Isotropic Mihlin multipliers

Let `X,Y` be complex UMD spaces. On each open Whitney cube of §3.1 the symbol `m:ℝᵈ→𝓛(X,Y)` is continuous. Its mixed derivatives in distinct coordinates are continuous off finitely many coordinate hyperplanes in that cube. Jumps across cube faces are allowed. For each coordinate subset `A`, take the supremum over `1<‖ξ‖∞<2` of the Rademacher `p`-bound of
`{‖2ᵏξ‖∞^|A| ∂ᴬm(2ᵏξ) : k∈ℤ}` at its regular points. The empty subset gives the symbol itself. Write `M` for the sum of these bounds. Each Rademacher test varies the single scale `k` with `ξ` fixed. Prove that the multiplier norm from `Lᵖ(ℝᵈ;X)` to `Lᵖ(ℝᵈ;Y)` is at most `100·8ᵈ min(hₓ,hᵧ)ᵈ βₓβᵧ M`. For a conjugate-symmetric scalar symbol, Gaussian complexification preserves the multiplier norm. The real form of the estimate uses the intrinsic real-sign UMD constant squared (`real_scalar_mihlin`). Prove that quantitative bound separately from the norm identity. [Gaussian complexification, §2.5][ops] Tau Ceti’s `exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le` gives an estimate for smooth scalar symbols on Hilbert-valued functions. [Scalar Mihlin–Hörmander theorem][mihlin] [I, Definition 5.5.9 and Theorem 5.5.10][I]

Addition, composition, dyadic dilation and coordinate reflections preserve the class. To glue scalar pieces, bound each mixed derivative uniformly across the pieces, then sum over the coordinate subsets. On a cube of side `ℓ`, the term for a coordinate set `A` in the unit-face integral carries `ℓ^|A|`. Use the trace from the chosen cube and split at the coordinate cuts before applying the fundamental theorem of calculus. This writes each localized symbol in terms of rectangular projections. Moving the tensor Hilbert transform to either space gives the localized randomized estimate with factor `2ᵈ min(hₓ,hᵧ)ᵈ M` whenever either space is UMD. The selected coordinate is fixed on the dilates of one shape, so the reciprocal Haar cutoff there costs at most 9 in the Mihlin norm. For inverse cutoff power `a≥0`, the randomized output along that orbit has bound `9^(a+1)·2ᵈ M min(hₓ,hᵧ)ᵈ β⁺(p,X)‖f‖ₚ` when `X` is UMD. Use the case `a=1` and duality across the `2ᵈ(2ᵈ−1)` shapes. Before rounding, the dimension factor is `81·2ᵈ(2ᵈ−1)·2ᵈ` and the martingale factors are `β⁺(p,X)β⁺(p′,Y*)`. In dimension one this gives 324, hence the bound 400 in Theorem 5.3.18, including symbols with jumps at dyadic endpoints. For `mₛ(ξ)=|ξ|^(is)`, the derivative on the line satisfies `|ξmₛ′(ξ)|=|s|`. In higher dimensions the mixed-derivative sum is at most `(|s|+d)ᵈ`. These give Corollaries 5.3.19 and 5.5.11. [I, pp. 410–418, 436–443][I]

*Needs:* §§1.1–1.2, §2.2 and §3.1; OperatorsOnBochnerSpaces §2.5; UMDSpaces §§1.1–1.2 and §4.1; BochnerSpaces §8.1; Mathlib derivatives along coordinate lines.

**Check.** Glue the constant 1 on one dyadic interval to `(1/2)·|ξ|^i` on the other intervals. The two input norms are 1. The glued symbol has supremum 1 and weighted derivative supremum 1/2, so its Mihlin norm is 3/2.

### 3.4 Periodic Mihlin multipliers and mixed finite differences

For a lattice symbol `a:ℤᵈ→𝓛(X,Y)`, set `Δⱼa(k)=a(k)−a(k−sgn(kⱼ)eⱼ)`, using `sgn(0)=0`. Let `D` be the sum, over coordinate subsets `A`, of the Rademacher `p`-bounds of `{|k|^|A| Δᴬa(k) : k∈ℤᵈ}`. Here `|k|` is Euclidean length and the order-zero family includes `a(0)`. Extend `a` by tensor products of the linear hat `max(1−|t|,0)` centered at the lattice points. Prove continuity, interpolation at every lattice point, and the bound `M≤2ᵈD` in §3.3. On each unit cube expand a mixed partial into inward differences. Only supersets of the differentiated coordinates survive, and each remaining scalar coefficient has modulus at most one. [I, proof of Theorem 5.7.11, pp. 467–469][I]

Restriction from §2.1 gives the full torus multiplier bound `100·16ᵈ min(hₓ,hᵧ)ᵈ βₓβᵧ D`. On the circle the same extension is piecewise affine and gives `800 min(hₓ,hᵧ) βₓβᵧ D` using the line estimate. Both conclusions include the constant Fourier mode. [I, Theorems 5.7.9 and 5.7.11][I]

For a circle multiplier with block coefficients `λₖ:X→Y` on the signed dyadic bands, apply the line theorem to the step symbol and transfer with the boundary displacement from §3.2. This gives `400 min(hₓ,hᵧ) βₓβᵧ Rₚ({λₖ})` as a bound into `Lᵖ(𝕋;Y)`, including the zero block. [I, Theorem 5.7.10(1)][I]

*Needs:* §2.1 and §§3.2–3.3; Mathlib finite products and coordinate derivatives.

**Check.** At a lattice point its corner weight is one and all the other weights vanish. In particular a constant Fourier polynomial is sent to its coefficient acted on by `a(0)`.

## Layer 4: Sobolev spaces and Schatten classes

### 4.1 Bessel potentials, Sobolev spaces and complex interpolation

Use `TauCeti.MemWkp` for Banach-valued weak derivatives, and the native Bessel-potential space with its isometry `BesselPotentialSpace.toLpₗᵢ` onto `Lᵖ`. The library symbol has bracket `(1+|ξ|²)^(1/2)`; conjugating by a spatial dilation gives `(1+4π²|ξ|²)^(1/2)` in the stated Fourier normalization. In particular its order `-s` kernel is `(2π)^(−d)G_sˡⁱᵇ(x/(2π))`. Positivity is a property of the scalar kernel: convolution is contractive on every Bochner `Lᵖ`. Use the resulting contractive inclusions and `SchwartzMap.denseRange_toBesselPotentialSpaceCLM`. The native pairing is contractive and norming without a Radon–Nikodým assumption. Transporting the Bochner duality isometry through the two Bessel isometries gives `H^(s,p)(X)* = H^(−s,p′)(X*)` isometrically when `X*` has the Radon–Nikodým property, including `p=1,p′=∞`. [I, pp. 448–452][I] · [Bessel kernel][kernel] · [Pairing][pairing]

On UMD targets the operators `J(−z)` are strongly continuous on `Re z≥0` and holomorphic on the interior. For the imaginary orders, localize the bracket symbol on each shell: its mixed derivatives of order at most `d` give the bound `C(1+|Im z|)ᵈ` on the imaginary axis. Contractivity at positive real orders extends the bound to the closed half-plane. Apply §3.3 to this inhomogeneous symbol. This gives Seeley's complex interpolation formula at `sθ=(1-θ)s₀+θs₁` with equivalent norms. Integer-order Bessel and weak Sobolev spaces agree for `1<p<∞`; use §2.3 and §3.3 on the first-order symbols, then iterate. It follows that `[Lᵖ,W^(k,p)]θ = H^(θk,p)`. For every Banach target and `1≤p<∞`, expanding `(1−Δ)^ℓ` gives the continuous inclusion `W^(2ℓ,p)→H^(2ℓ,p)` in every dimension. On the line the resolvent kernel and ordinary derivatives give the reverse inclusion with equivalent norms.

Conversely, an estimate `‖f‖_W ≤ A ‖f‖_H` on Schwartz inputs bounds `hₓ` by `c(d,k)A` for odd `k`; for even `k` and `d≥2` it bounds the square of the first Riesz transform as an operator by `c(d,k)A`. Use the sum of the `Lᵖ` norms of the distinct coordinate multi-index derivatives and the bracket `(1+4π²|ξ|²)^(1/2)` for `c(d,1)=c(d,2)=1`. The further implication from boundedness of the squared Riesz transform to UMD in dimension at least two is [Volume III, Corollary 13.3.8][III]. [I, pp. 452–457][I] · [Hilbert-target complex orders][imag] · [Hilbert-target interpolation equivalence][order]

*Needs:* §2.3 and §3.3; OperatorsOnBochnerSpaces §3.2 and §6.1; BochnerSpaces §§8.1–8.2; Mathlib Bessel potential spaces; Tau Ceti weak Sobolev graph, Bessel kernel, Schwartz density and distributional pairing.

### 4.2 Spectral Schur multipliers and operator-Lipschitz functions

On `Sᵖ`, `1<p<∞`, prove the periodic Hilbert estimate `h(Sᵖ) ≤ cot(π/(2·2^(⌈log₂ p*⌉)))≤4p*/π`, `p*=max(p,p′)`, with the time exponent **also** `p`. Use the analytic-frequency identity for conjugate trigonometric polynomials, Cotlar's doubling recursion at `p=2^n`, duality, interpolation and the equality of the full and mean-zero norms. For the interpolation step, combine the Bochner interpolation isometry with the Schatten isometry to identify the intermediate space as `Lᵖ(𝕋;Sᵖ)`, with both exponents varying. [Bochner interpolation, §3.2][ops] · [Semifinite interpolation, §2.5][nc]

Let `(P_λ)` and `(Q_μ)` be countable spectral resolutions with real spectral values on Hilbert spaces `H` and `K`. Suppose `m` is continuous off zero and its Fourier multiplier `T_m` is bounded on `L²(ℝ;Sᵖ(K,H))`. For every `A∈Sᵖ(K,H)` the sums `Σ_{λ≠μ} m(λ−μ)P_λ A Q_μ` converge in Schatten norm as the two finite spectral sets increase independently. The resulting Schur multiplier has norm at most `2‖T_m‖`. Apply transference to the left and right unitary actions with frequencies λ and −μ. The projection onto matching spectral values is contractive, so deleting those blocks costs at most 2. Finite spectral compressions are dense and the bound is uniform in their ranks. With weights on the matching blocks the pinching norm is at most the supremum of the weights. Taking the two resolutions equal recovers the single-resolution bound and the strict and weak triangular truncations.

For a scalar line Mihlin symbol continuous off zero the two-resolution Schur map has norm at most `cₚ‖m‖_Mihlin`. Embed `Sᵖ(K,H)` isometrically as the upper-right corner of `Sᵖ(H⊕K)`. Apply §3.3 at **time exponent 2** using the UMD property of the square Schatten class, restrict the multiplier to this corner, and apply spectral transfer. [Noncommutative integration, §8.3][nc] · [Completely bounded scalar Fourier–Schur transference, §9.5][schur]

For a real Lipschitz function `F`, bound the divided-difference Schur multiplier on pairs of spectral values by `cₚ Lip(F)`. On finite spectra represent the quotient using imaginary powers of differences and the sign cut, with a rapidly decaying scalar weight. Use the linear-in-order bound for homogeneous imaginary powers from §3.3 and pass to the limit by Schatten approximation.

Let `A` on `H` and `B` on `K` be bounded self-adjoint operators. For every bounded `V:K→H` with `X=AV−VB∈Sᵖ(K,H)`, prove that `F(A)V−VF(B)∈Sᵖ(K,H)` and
`‖F(A)V−VF(B)‖_{Sᵖ} ≤ cₚ Lip(F) ‖X‖_{Sᵖ}`.
The constant depends only on `p`. On one Hilbert space, `V=I` gives the operator-Lipschitz bound and `B=A` gives the commutator bound. These specialize to the two compact cases in the chapter. Potapov and Sukochev also treat differences of possibly unbounded self-adjoint operators. [I, §§5.4 and 5.7, pp. 421–429, 463][I] · [Potapov and Sukochev, Theorems 1 and 7][ps]

For the passage to general bounded spectra, choose a nondegenerate compact interval `I` containing both spectra. First take a real polynomial `q`. Its divided difference `Dq(s,t)=Σ aᵢⱼ sⁱtʲ` is a polynomial on the square, with diagonal values `q′(s)`. Round both spectral resolutions to a common finite grid in the interval, giving operators `Aₘ,Bₘ` converging in operator norm. Extend `q` from `I` to the real line by its endpoint values. Apply its off-diagonal Schur estimate to the fixed input `X`, and use weighted pinching for the diagonal values `q′(s)`. This bounds `Σ aᵢⱼ Aₘⁱ X Bₘʲ` in Schatten norm by `cₚ sup_{s∈I}|q′(s)| ‖X‖_{Sᵖ}`, uniformly in the mesh. The ideal inequality gives termwise convergence in Schatten norm. At the limit the sum telescopes to `q(A)V−Vq(B)`. Finally, the Bernstein polynomials of `F` on the interval converge uniformly and have derivative bounded by `Lip(F)`, since each derivative is a convex combination of difference quotients. Continuous functional calculus gives operator-norm convergence of the quasicommutators, and lower semicontinuity of the Schatten norm gives the estimate.

*Needs:* §§2.1–2.2 and §3.3; SchattenClassesAndSchurMultipliers §1.1, §§3.3–3.4 and §4.1; OperatorsOnBochnerSpaces §3.2; NoncommutativeIntegration §1.5, §2.5 and §8.3; [VonNeumannAlgebras, V2.BorelCalculus](../VonNeumannAlgebras/README.md) and [Self-adjoint spectral theory, §B.3 (SA-B31 and SA-B35)](../OperatorTheory/SelfAdjointSpectralTheory/README.md#b3-spectral-pvm-of-a-bounded-operator), for the real spectral measures and their integral representations.

## Scope and ownership

The isotropic theorem (`isotropic_mihlin`) uses one dyadic scale in all coordinates and applies to arbitrary complex UMD spaces. Section 1.1 supplies the fixed-exponent finite-family estimates used here. The general calculus of R-bounded families, line multipliers of bounded variation and multiparameter rectangle multipliers under Pisier’s contraction property are outside this topic. The line variation theorem uses the Haar estimate and reciprocal cutoff of §3.1. [II, §§8.1 and 8.3, especially pp. 196–199 and 209][II]

## Results from other roadmaps and libraries

### From the UMD and Bochner roadmaps

[UMD spaces][umd] supplies the finite martingale and Haar estimates. [Banach-valued martingales, §7.2][mart] gives contraction with constant 1 for complex coefficients and unit-circle variables, and π/2 for complex coefficients and real signs. [Operators on Bochner spaces][ops] supplies inverse Fourier tests, graph approximation, weak derivatives and interpolation. [Bochner spaces][bochner] supplies integration, duality and density on the stated measure spaces. Qualitative UMD of the Schatten scale belongs to [noncommutative integration][nc]. The [Schatten classes roadmap][schur] supplies finite corners and the Schatten norm.

### From Mathlib and Tau Ceti

Use the native Bessel-potential space, its isometry onto Lᵖ and its distributional pairing. Tau Ceti supplies `rieszSymbol`, `rademacherMoment` for real signs, `MemWkp`, `schattenGauge`, the scalar Bessel kernel and Hilbert-valued Mihlin and Fourier estimates. [Lorist and van Neerven’s Lean development][external] includes principal-value test bounds and an L² extension for finite-dimensional targets with a prescribed bound.

## References

- T. Hytönen, J. van Neerven, M. Veraar and L. Weis, *Analysis in Banach Spaces, Volume I: Martingales and Littlewood–Paley Theory*, Chapter 5. [Springer][I] · [Authors’ errata][errata]
- The same authors, *Analysis in Banach Spaces, Volume II: Probabilistic Methods and Operator Theory*, Chapter 8. [Springer][II]
- The same authors, *Analysis in Banach Spaces, Volume III: Harmonic Analysis and Spectral Theory*, Corollary 13.3.8. [Springer][III]
- D. Potapov and F. Sukochev, *Operator-Lipschitz functions in Schatten–von Neumann classes*, Acta Math. 207 (2011), 375–389. [Article][ps]

[I]: https://doi.org/10.1007/978-3-319-48520-1_5
[II]: https://doi.org/10.1007/978-3-319-69808-3_3
[III]: https://doi.org/10.1007/978-3-031-46598-7_3
[errata]: https://fa.ewi.tudelft.nl/~neerven/ABS/errata-vol1.pdf
[mart]: ../BanachValuedMartingales/README.md
[bochner]: ../BochnerSpaces/README.md
[ops]: ../OperatorsOnBochnerSpaces/README.md
[umd]: ../UMDSpaces/README.md
[nc]: ../NoncommutativeIntegration/README.md
[schur]: ../SchattenClassesAndSchurMultipliers/README.md
[ps]: https://arxiv.org/abs/0904.4095
[external]: https://github.com/elorist/UMD_Hilberttransform/tree/51cf8660355b446c1a2409d57531f74073532c4d/HilbertUMD/Hilbert
[riesz]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Fourier/RieszTransform/Hilbert.lean
[mihlin]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Fourier/MihlinHormander.lean
[square]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Fourier/LittlewoodPaley/LpSquareFunction.lean
[kernel]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Sobolev/BesselPotential/Kernel.lean
[pairing]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Sobolev/BesselPotential/Duality.lean
[imag]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Sobolev/BesselPotential/ImaginaryOrder.lean

[order]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Sobolev/BesselPotential/OrderInterpolation.lean
