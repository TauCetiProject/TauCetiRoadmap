# Roadmap: Guillemin–Kazhdan calculus and vertical Fourier analysis

**Summary.** At a point of an oriented Riemannian surface the unit tangent vectors form a circle. We can take the Fourier series of a function of position and direction along each such circle. Its components make sense globally, even when there is no continuous choice of a first direction. The geodesic vector field sends each mode into its two neighbours. Its two components are the Guillemin–Kazhdan operators.

For smooth complex functions on the unit tangent bundle of a closed oriented surface, prove that the series sums to the function after every finite sequence of frame derivatives, absolutely in the uniform norm. Identify the formal adjoints of the two operators and prove that on mode $k$ their squared norms differ by $k/2$ times the integral of Gaussian curvature weighted by the squared modulus of the function. Characterize precisely which finite sums of modes represent symmetric tensors. Show how symmetrized covariant differentiation acts on those sums.

**Fourier analysis** supplies inversion on a single circle. **Special functions and group models** supplies circle weights. **Riemannian geometry of surfaces** supplies the moving frame and curvature. **Riemannian manifolds with convex boundary** supplies the ambient geodesic flow, of which we use the boundaryless part. **Differential geometry** supplies integration of forms and Stokes' theorem.

Layer 0 works with any circle action. Layer 1 turns commutation and integration by parts into a smooth Fourier calculus. Layer 2 realizes it intrinsically on surfaces. Layer 3 identifies the round model on the rotation group. Layer 4 treats tensors and transport.

## Conventions

Manifolds are finite dimensional, smooth, Hausdorff and second countable, without boundary. Closed means compact without boundary. The metric is smooth. Write $\pi:SM\to M$ for the unit tangent bundle and $J$ for the positive quarter-turn in each oriented tangent plane. Rotate by
$\rho_t(x,v)=(x,\cos t\,v+\sin t\,Jv)$, with period $2\pi$. Pull back by **positive** time, so $V u=\partial_t(u\circ\rho_t)|_{t=0}$. The forward geodesic field is $X$. Set

$$
[A,B]=AB-BA,\qquad H=X_\perp=[X,V],\qquad
R=\eta_+=\tfrac12(X+iH),\qquad D=\eta_-=\tfrac12(X-iH).
$$

A function of mode $k\in\mathbb Z$ transforms by $e^{ikt}$. Write $\Omega_k$ for the smooth functions of that mode. Use $\langle u,w\rangle=\int u\overline w\,d\mu$, linear in the first slot. Reverse the arguments of Mathlib's complex inner product when translating this convention. Adjoints are formal identities on smooth functions. Take $K=1$ on the round unit sphere.

## Layer 0: Fourier analysis along circle orbits

### 0.1 Projections on functions

Let $\rho$ be a continuous action of $\mathbb R/2\pi\mathbb Z$ on a Hausdorff space $Y$. For continuous $u:Y\to\mathbb C$ use the existing Fourier coefficient of the orbit map to set

$$
P_k u(p)=\frac{1}{2\pi}\int_0^{2\pi}e^{-ikt}u(\rho_t p)\,dt .
$$

Prove continuity in $p$ by integration over the compact parameter, complex linearity, naturality under continuous equivariant maps, and $P_k u(\rho_t p)=e^{ikt}P_k u(p)$. Prove $P_jP_k=\delta_{jk}P_k$ and that the range is exactly the space of mode $k$. Show $\overline{P_ku}=P_{-k}\bar u$ and $P_j(fu)=fP_{j-k}u$ for $f$ of mode $k$. Prove uniqueness of a continuous function from all its projections by orbitwise uniqueness. No freeness is required.

For compact $Y$ bundle $P_k$ as a continuous complex-linear map on $C(Y,\mathbb C)$ of norm at most one.

*Needs:* Mathlib `AddAction`, `AddCircle.fourierCoeff`, `AddCircle.fourierBasis`, `ContinuousMap.evalCLM` and Tau Ceti `TauCeti.fourierCoeff_comp_add_right`.

*Check:* On the translation circle $u(t)=e^{-2it}$ has $P_{-2}u=u$ and $P_2u=0$. At a fixed point $P_k u=0$ for $k\ne0$. The pullback by negative time would interchange the two indices.

### 0.2 From one orbit to all fibres

Retain the continuous action and continuous $u$. For a single orbit on which the lift $t\mapsto u(\rho_t p)$ to $\mathbb R$ is $C^2$, deduce uniform inversion on that orbit. For compact $Y$ assume that the first two time derivatives exist and are jointly continuous in $(p,t)$. Write $V^ju(p)$ for their values at time zero. Show by translation that the derivatives at any time are $V^ju(\rho_t p)$. Deduce

$$
P_k(Vu)=ikP_ku,\qquad k^2\|P_k u\|_\infty\leq\|V^2u\|_\infty .
$$

Bound the zero mode using §0.1. Prove $\sum_k\|P_ku\|_\infty<\infty$ and `HasSum` with sum $u$ in $C(Y,\mathbb C)$ by evaluation on each orbit. For integer $N\ge1$ bound the sum of the norms over $|k|>N$ by $2\|V^2u\|_\infty/N$. Prove uniqueness of any character expansion summing in this norm by applying the continuous projections.

*Needs:* §0.1, Mathlib `Real.summable_one_div_int_pow` and Tau Ceti `TauCeti.fourierCoeffOn_iteratedDeriv`, `TauCeti.norm_fourierCoeffOn_le`, `TauCeti.summable_fourierCoeff_of_contDiff`.

*Check:* A nonzero constant has $V^2u=0$. The second derivative controls the entire tail and gives no bound on $P_0u$.

### 0.3 Smooth projections

For a smooth action on a manifold and smooth $u$, prove $P_k u$ smooth. In a chart on $Y$, use a full real period $[0,2\pi]$ for the angular variable. Pass finite derivatives in the base variable through the angular integral, with uniform bounds on compact chart subsets times the circle. Prove $u\in\Omega_k$ if and only if $Vu=iku$ by differentiating $e^{-ikt}u(\rho_t p)$. Identify $P_0$ with averaging and characterize its image by $Vu=0$.

*Needs:* §0.1, Mathlib `ContDiffOn.parametric_integral` and the chain rule.

*Check:* A function invariant under rotation by $\pi$ can have mode two. Invariance under every rotation is needed for pure mode zero.

### 0.4 Comparison with circle weights

Suppose $Y$ is compact. Identify the additive circle with the multiplicative circle by $t\mapsto e^{it}$. Verify that this carries probability Haar measure to probability Haar measure and the character $k$ to $z\mapsto z^k$. For the representation $U(e^{it})u=u\circ\rho_t$ prove joint continuity of evaluation $(t,u)\mapsto U(e^{it})u$ in the uniform norm, using compactness and the isometry property. Prove that the range of $P_k$ agrees with weight $k$ in SpecialFunctionsGroupModels §3.3. Identify $P_k$ with the Banach isotypic projector for the one-dimensional representation $z\mapsto z^k$ by applying evaluation at $p$ under the integral. Use joint continuity here, without requiring operator-norm continuity in $t$.

*Needs:* §0.1, SpecialFunctionsGroupModels §3.3; Tau Ceti `ContRepresentation.locallyConvexIsotypicProjector_apply_eq_integral`.

## Layer 1: Differentiating a Fourier expansion

### 1.1 Raising, lowering and curvature

Let $Y$ be a smooth circle space as in §0.3. Assume real smooth vector fields $X,H$ satisfy $[X,V]=H$, $[V,H]=X$ and $[X,H]=-qV$ for a smooth real invariant function $q$. Act on complex functions by complex-linear extension. State the following identities for operators on smooth functions so they also apply to a rotation group presented by smooth matrix restrictions.

Prove the Leibniz rules, $X=R+D$, $H=(R-D)/i$, $\overline{Ru}=D\bar u$ and the conjugate identity. Compute $[V,R]=iR$, $[V,D]=-iD$ and

$$
[D,R]=-\tfrac i2 qV,\qquad
R\Omega_k\subseteq\Omega_{k+1},\quad D\Omega_k\subseteq\Omega_{k-1},\quad
(DR-RD)u=\tfrac k2 qu \quad (u\in\Omega_k).
$$

*Needs:* §0.3, Mathlib `VectorField.mlieBracket`.

*Check:* For $q=0$ the two operators commute even on nonzero modes. For a nonconstant $q$, invariance means $Vq=0$ and does not imply $Rq=0$.

### 1.2 Pairing and projected derivatives

Assume further that $Y$ is compact with a finite positive Borel measure of full support, invariant under the circle, and that $X,H$ are skew for the smooth pairing. Show $V$ is skew by differentiating invariance. Prove $R^*=-D$, $D^*=-R$, orthogonality of distinct modes and $\langle P_k u,w\rangle=\langle u,P_k w\rangle$. Pair the commutator with $u\in\Omega_k$ to obtain

$$
\|Du\|_2^2-\|Ru\|_2^2=\frac{k}{2}\int_Y q|u|^2\,d\mu .
$$

Prove $RP_k=P_{k+1}R$, $DP_k=P_{k-1}D$ and $VP_k=P_k V$. For the first identity, both sides have mode $k+1$ and have the same pairing with every smooth test of that mode, since $D$ takes each such test to mode $k$. Use the difference as a test and full support for pointwise equality. Derive the others with the corresponding shift. This argument uses no termwise differentiation of an infinite sum.

*Needs:* §§0.1–0.3, §1.1, Mathlib integration under a parameter and invariance of integrals under measure-preserving maps.

*Check:* For $q>0$ the operator $D$ is injective on positive modes and $R$ on negative modes. For $q<0$ the roles reverse. Constants survive in both kernels at $k=0$.

### 1.3 Absolute convergence of all differentiated series

Keep the hypotheses of §1.2. For a word $W$ in $R,D,V$, including the empty word, let $s$ count raises minus lowers. Prove $WP_k=P_{k+s}W$. For integers $N>|s|$, apply §0.2 to $Wu$ and reindex to prove

$$
\sum_{k\in\mathbb Z}WP_k u=Wu\quad\text{in }C(Y,\mathbb C),\qquad
\sum_{|k|>N}\|WP_k u\|_\infty
\leq\frac{2\|V^2Wu\|_\infty}{N-|s|}\qquad(N>|s|).
$$

Deduce Parseval's identity by convergence in $L^2$. Prove that $Xu=f$ for smooth $u,f$ is equivalent to $RP_{k-1}u+DP_{k+1}u=P_k f$ for every $k$. See [PSU, §6.1].

When $X,H,V$ are a global frame, show that the series converges in every smooth seminorm on compact chart subsets. Write each coordinate derivative as a smooth linear combination of the frame fields and iterate the product rule. For any bounded complex sequence $(a_k)$ prove that $\sum_k a_kP_ku$ defines a smooth function, with $W$ applied by summing $a_kWP_k u$. Use local uniform convergence of the functions and their derivatives inductively. Prove that its $j$th component is $a_jP_ju$, and that composition corresponds to pointwise multiplication of sequences.

*Needs:* §0.2, §§1.1–1.2, Mathlib `hasFDerivAt_tsum_of_isPreconnected`.

*Check:* For $W=R$ the term that lands in the constant mode comes from $k=-1$. The translated tail bound must allow for this shift.

## Layer 2: The unit tangent bundle of an oriented surface

### 2.1 Rotating the fibre

Let $M$ be an oriented Riemannian surface. Use the smooth sphere bundle of radius one in $TM$. In a local smooth oriented orthonormal frame $(e_1,e_2=Je_1)$ write $v=\cos\theta\,e_1+\sin\theta\,e_2$. Construct these frames by normalizing a local nonzero section and applying $J$. Identify the resulting angular trivializations with the sphere-bundle atlas, using the two inner products with the frame as inverse coordinates. Prove smoothness of the circle action.

If $e'_1=\cos\alpha\,e_1+\sin\alpha\,e_2$ on an overlap, use local smooth lifts of the angle to prove

$$
\theta'=\theta-\alpha\pmod{2\pi},\qquad
a'_k=e^{ik\alpha}a_k\quad\text{when }P_k u=a_k(x)e^{ik\theta}.
$$

Prove independence of the lift and the converse gluing statement for smooth families obeying this transition rule. In particular, pullback identifies smooth base functions with $\Omega_0$. If $M$ is compact use compactness of the sphere bundle. See [PSU, §§3.5 and 6.1].

*Needs:* §§0.1–0.3, Mathlib `Orientation.rotation` and Tau Ceti `TauCeti.Manifold.Orientation.contMDiff_rightAngleRotation`, `TauCeti.sphereBundleChartedSpace`, `TauCeti.isManifold_sphereBundle`, `TauCeti.isSmoothEmbedding_coe_sphereBundle`, `TauCeti.isCompact_setOf_norm_eq_bundle`.

*Check:* For $k=1$ and $\alpha=\pi/2$, $a'_1=ia_1$ and $e^{i\theta'}=-ie^{i\theta}$. The product is unchanged.

### 2.2 The geodesic frame

Use the Levi-Civita connection form $\nabla e_1=\omega\,e_2$ and $d\omega=-K\,dA_g$, where $K$ is the sectional curvature of the tangent plane. Show $\omega'=\omega+d\alpha$. In angular coordinates set $Y^h=Y-\omega(Y)\partial_\theta$ for a vector at the base. Prove that the lift is independent of the frame and corresponds to parallel transport of the velocity. In particular, a curve in $SM$ is horizontal precisely when $\dot\theta=-\omega(\dot x)$.

Take $X$ from the ambient sphere-bundle geodesic flow of RiemannianManifoldsWithConvexBoundary §5.1, with its ambient manifold equal to $M$. Identify $X=v^h$ by the parallel velocity equation. Only a local flow is needed. Prove $V=\partial_\theta$, $H=(-Jv)^h$ and that these three fields form a smooth frame. Compute

$$
[X,V]=H,\qquad [V,H]=X,\qquad [X,H]=-KV .
$$

For the last bracket compute its horizontal part by torsion freeness and its vertical part by applying $d\theta+\omega$ to the bracket. Deduce the identities of §1.1 with $q=K\circ\pi$. See [PSU, §3.5] and [Lee, Chapters 4–5 and 7–8].

*Needs:* §1.1, §2.1, RiemannianGeometry §1.1, RiemannianGeometry/Surfaces §3.2, RiemannianManifoldsWithConvexBoundary §5.1; Mathlib `CovariantDerivative.leviCivitaConnection`, `VectorField.mlieBracket` and Tau Ceti `CovariantDerivative.sectionalCurvature`.

*Check:* In a positively oriented conformal chart $g=w^{-2}(dx^2+dy^2)$, $w>0$, derive the lifts $h_1=w\partial_x-w_yV$ and $h_2=w\partial_y+w_xV$ of its oriented orthonormal frame and $K=w(w_{xx}+w_{yy})-w_x^2-w_y^2$. Constant $w$ gives zero curvature and stereographic $w=(1+x^2+y^2)/2$ gives one.

### 2.3 Volume and integration by parts

Show the local forms $\pi^*dA_g\wedge d\theta/(2\pi)$ glue to a positive volume form $\nu$ for the base-then-fibre orientation. Write $d\mathrm{vol}_g$ for the area measure. For continuous functions with compact support in each trivialization prove that integration against $\nu$ equals integration with $d\theta/(2\pi)$ followed by $d\mathrm{vol}_g$. Use a partition of unity on the base to obtain this formula globally and identify the induced measure $\mu$. Prove full support, rotation invariance and $\pi_*\mu=d\mathrm{vol}_g$.

Compute $\nu(X,H,V)=-1/(2\pi)$. Evaluate each of $\mathcal L_X\nu,\mathcal L_H\nu,\mathcal L_V\nu$ on the frame using §2.2, and show they vanish. For compactly supported smooth test products apply Stokes to $d(\iota_A(f\nu))$, $A=X,H,V$. Deduce skewness on a closed surface by taking $f=u\bar w$, handling real and imaginary parts separately.

*Needs:* §§2.1–2.2, DifferentialGeometry §1.4, §5.3, §12.4; Tau Ceti `TauCeti.riemannianVolumeForm`, `TauCeti.riemannianVolume`, `TauCeti.integralTopForm_mextDeriv_eq_zero`.

*Check:* A change of frame replaces $d\theta$ by $d\theta-d\alpha$. The extra term wedged with the base area form vanishes. The mass of $SM$ over the unit sphere is $4\pi$.

### 2.4 Intrinsic vertical Fourier theorem

On every closed oriented surface specialize §§1.2–1.3. State for $SM$ the projection shifts, smooth reconstruction with the differentiated tail estimates, Parseval, $R^*=-D$ and the Guillemin–Kazhdan identity

$$
\|Du\|_2^2-\|Ru\|_2^2=\frac{k}{2}\int_{SM}(K\circ\pi)|u|^2\,d\mu,\qquad u\in\Omega_k .
$$

State the injectivity consequences for both strict curvature signs. The equality itself permits changing sign. See [GK] and [PSU, §§6.1 and 6.5].

*Needs:* §§1.2–1.3, §§2.1–2.3.

*Check:* On a flat torus with a parallel frame, the nonzero field $e^{ik\theta}$ is killed by both $R$ and $D$. Weakening either strict sign hypothesis to a weak inequality would fail.

## Layer 3: The round sphere as a rotation group

### 3.1 Smooth functions and measure

On the outward oriented unit sphere use the established homeomorphism $SS^2\simeq\mathrm{SO}(3)$. Its columns are $A=(x,v,w)$ with $w=x\times v$ after applying the differential of the sphere inclusion to the velocity. Show that pullback identifies smooth functions on $SS^2$ with restrictions of smooth functions of the nine real matrix entries. Prove this for complex values and for real values.

For the reverse passage from an intrinsic function to an ambient extension, normalize the first column of a nearby matrix, project the second orthogonally to it and normalize, then complete by cross product. Show that the first two resulting vectors give a smooth map into $SS^2$ by the sphere and sphere-bundle embeddings. Prove that the construction fixes the frames. Use an ambient smooth cutoff equal to one on the group and supported in the open set where these normalizations are defined.

Show that left multiplication is the lift of a spatial rotation and preserves $\mu$. Deduce that the pushforward of $\mu$ is Haar measure scaled to mass $4\pi$, also right invariant by compactness.

*Needs:* §§2.1–2.3, Mathlib `Matrix.specialOrthogonalGroup`, smooth cutoffs, uniqueness of Haar measure and Tau Ceti `TauCeti.sphereUnitTangentHomeomorphSpecialOrthogonalGroup`.

*Check:* Integration of $1$ gives $4\pi$ on both spaces. Normalizing the group to a probability space would multiply the squared norms by $1/(4\pi)$.

### 3.2 Columns, flows and sign tests

Identify the three flows with right multiplication by one-parameter rotation subgroups. Derive their velocities

$$
X A=(v,-x,0),\qquad H A=(-w,0,x),\qquad V A=(0,w,-v).
$$

For $X$ use the lifted great circle $x\cos t+v\sin t$. For $V$ rotate the last two columns. Compute $H$ by the bracket. Show the vertical rotations act transitively on every fibre with least positive period $2\pi$. Prove differentiation of restrictions independent of extension, and identify projections, the differentiated sums and the identity of §2.4 in the column model with $K=1$. In particular $D$ is injective in positive modes.

*Needs:* §2.4, §3.1, Tau Ceti `TauCeti.sphereGreatCircle`, `TauCeti.isGeodesicCurve_sphereGreatCircle`.

*Check:* For $0\ne a\in\mathbb R^3$ put $b=a\cdot x$ and $z=a\cdot(v-iw)$, extending the dot product complex linearly. Verify $Vz=iz$, $Rb=z/2$, $Rz=0$, $Dz=-b$, $(DR-RD)z=z/2$ and $\|Dz\|_2^2=\|z\|_2^2/2$.

## Layer 4: Tensors and transport

### 4.1 The finite-mode dictionary

On any oriented Riemannian surface, for a smooth symmetric covariant $m$-tensor $f$ with complex values and real multilinearity, $m\geq0$, define $\ell_m f(x,v)=f_x(v,\ldots,v)$. Prove a linear isomorphism onto the smooth functions with modes in $\{-m,-m+2,\ldots,m\}$. In each oriented frame prove that evaluation identifies symmetric forms with homogeneous polynomials by polarization. Use the basis $(v_1+iv_2)^j(v_1-iv_2)^{m-j}$ for $0\le j\le m$. Recover the coefficients from the vertical projections. Show smoothness and glue by uniqueness. Use orbitwise uniqueness to exclude any remainder, without compactness of the surface.

Prove compatibility with conjugation and with the averaged symmetric product, which corresponds to pointwise multiplication with ranks added. Characterize real tensors by $P_{-k}u=\overline{P_k u}$. Metric multiplication preserves the function while adding two to the rank. Define trace by contraction in an orthonormal frame and show frame independence. For $m\ge2$ prove that the fibre Euclidean Laplacian of the polynomial equals $m(m-1)$ times the polynomial of its trace. Deduce that trace-free tensors correspond precisely to the two extreme modes, counting zero once for $m=0$ and taking ranks zero and one as trace-free. See [PSU, §§6.3–6.4].

*Needs:* §§0.1–0.3, §2.1, Mathlib `ContinuousMultilinearMap`, polynomial algebra and Tau Ceti `ContinuousMultilinearMap.symmetric`, `ContinuousMultilinearMap.symmetrize`.

*Check:* $\ell_2g=1$ has only mode zero. A trace-free form $v_1^2-v_2^2$ restricts to $\cos(2\theta)$.

### 4.2 Potential tensors along a geodesic

For a smooth symmetric covariant tensor $p$ of rank $m-1$, $m\ge1$, set $d^s p=\mathrm{Sym}(\nabla p)$, averaging over all permutations. Prove $X\ell_{m-1}p=\ell_m(d^s p)$. At $(x,v)$ choose a local unit field $s=\cos\phi\,e_1+\sin\phi\,e_2$ with $s(x)=v$ and $d\phi_x=-\omega_x$ by prescribing an affine first jet in a chart. Then $\nabla s(x)=0$ and $ds_x(v)=X_{(x,v)}$ for the map into $SM$. Apply the covariant product rule to the evaluation on copies of $s$.

For a unit-speed geodesic $\gamma$ defined on an open interval containing $[a,b]$, $a<b$, with $\widehat\gamma=(\gamma,\dot\gamma)$, deduce

$$
\int_a^b\ell_m(d^s p)(\widehat\gamma(t))\,dt
=\ell_{m-1}p(\widehat\gamma(b))-\ell_{m-1}p(\widehat\gamma(a)).
$$

Prove vanishing for a closed lifted geodesic and for zero endpoint evaluations. See [PSU, §6.4].

*Needs:* §2.2, §4.1, Mathlib `intervalIntegral.integral_eq_sub_of_hasDerivAt` and Tau Ceti `TauCeti.contMDiff_totalSpace_symmetrize`, `CovariantDerivative.covariantDerivative_continuousMultilinearMap_apply`.

*Check:* For $m=1$ the answer is $p(\gamma(b))-p(\gamma(a))$. For $m=2$ reversal interchanges the endpoints and negates each velocity, leaving the integral unchanged.

### 4.3 The fibre Hilbert transform

On a closed oriented surface define $\mathcal H$ by the multiplier $-i\,\mathrm{sgn}(k)$, zero at $k=0$. Prove continuity in the smooth topology from the estimates of §1.3, preservation of real functions, skew-adjointness, commutation with $V$, and $\mathcal H^2=-I+P_0$. Inspect the two shifts across zero to prove

$$
[\mathcal H,X]u=H(P_0u)+P_0(Hu).
$$

Prove this first on a single mode and then for smooth functions using differentiated convergence. See [PSU, §6.2].

*Needs:* §1.3, §2.4.

*Check:* On a mode-zero function the right side is $Hu$. On mode one it is $P_0(Hu)$, and on every mode $|k|\ge2$ it vanishes.

## Worked examples

**The trace-free Hessian.** For a real smooth function $e$ put $P=(\nabla^2e)_0$. Prove that $J$ is parallel from the oriented orthonormal frame equations. Apply $R$ twice and use horizontal parallelism of $v,Jv$ to obtain

$$
R^2(e\circ\pi)(x,v)=P_2(\ell_2P)(x,v)=\tfrac12\big(P_x(v,v)-iP_x(v,Jv)\big).
$$

For a height function on the round sphere show both sides vanish, once by the pure-trace Hessian and once by the column test in §3.2. Then take its square $b^2$ to get $R^2(b^2)=z^2/2$.

*Needs:* §2.2, §3.2, §§4.1–4.2, Tau Ceti `TauCeti.hessian_inner_coe_sphere`.

## Scope and ownership

This roadmap owns the passage from orbit coefficients to uniform and smooth sums for functions on a circle space, the surface frame calculus, its explicit round realization, and the tensor and transport identities above. The compact-group representation theory, the construction of the geodesic flow and the general theory of curvature and integration belong to the suppliers below. There is no global angular coordinate in the hypotheses.

The endpoint formula gives one source of invisible tensors. The converse, boundary regularity, injectivity of the geodesic ray transform, boundary rigidity, and gravitational lensing are outside this roadmap.

## Exact supplier contracts

### From Mathlib and Tau Ceti Fourier analysis

Use `AddCircle (2 * Real.pi)` with its probability Haar measure `AddCircle.haarAddCircle`. Use `AddCircle.fourier`, `AddCircle.fourierCoeff`, `AddCircle.fourierCoeff_fourier` and `AddCircle.hasSum_fourier_series_of_summable` for the characters, coefficients, pure-character test and inversion on a circle. For uniqueness use the complete Fourier basis on the circle and full support to upgrade equality almost everywhere for continuous representatives.

The Tau Ceti modules `TauCeti.Analysis.Fourier.AddCircle`, `TauCeti.Analysis.Fourier.FourierCoeffOn` and `TauCeti.Analysis.Fourier.Decay` supply translation, `TauCeti.fourierCoeff_eq_fourierCoeffOn`, the derivative multiplier $(2\pi i n/T)^j$ at period $T$, coefficient bounds and summability for a single $C^2$ orbit. Use `ContDiffOn.parametric_integral` on the closed interval of length $2\pi$ in charts. For differentiated series use `hasFDerivAt_tsum_of_isPreconnected` on relatively compact open balls in charts, with the norm bounds of §1.3.

### From SpecialFunctionsGroupModels and compact representation theory

[SpecialFunctionsGroupModels §3.3](../SpecialFunctionsGroupModels/README.md) specifies the weight space by $U(\kappa(z))u=z^k u$. Take $\kappa$ to be the identity on the circle. Match this definition for the function representation of §0.4. Compare with the character integral of `TauCeti.RepresentationTheory.Compact.LocallyConvex.IsotypicProjector.Banach`. The finite-dimensional construction of [RepresentationTheory/CompactGroups §6.4](../RepresentationTheory/CompactGroups/README.md) alone does not cover $C(Y,\mathbb C)$.

### From RiemannianGeometry and its Surfaces roadmap

Use the curvature tensor and sectional curvature convention of [RiemannianGeometry §1.1](../RiemannianGeometry/README.md) and the oriented frame identity $d\omega=-K\,dA_g$ in [RiemannianGeometry/Surfaces §3.2](../RiemannianGeometry/Surfaces/README.md). Only the local identity is used. The change of fibre angle, the lifted frame and its brackets belong to §§2.1–2.2. Use the positive rotation from `Orientation.rightAngleRotation`.

### From RiemannianManifoldsWithConvexBoundary and sphere geometry

Use the boundaryless ambient part of [RiemannianManifoldsWithConvexBoundary §5.1](../RiemannianManifoldsWithConvexBoundary/README.md) for the norm-one bundle, the generator of the geodesic flow and its identification with the restricted geodesic spray. Use the Levi-Civita spray and `TauCeti.Manifold.isMIntegralCurveOn_curveVelocityLiftWithin_iff` for the curve characterization. No boundary strata or exit times enter here.

Use `TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Sphere` for the manifold and embedding at constant radius one. Use `TauCeti.Geometry.Manifold.Instances.Stiefel.UnitTangent` for the round homeomorphism including its base and velocity column identities. Use the great-circle geodesic and height Hessian from the sphere geometry library. Smooth comparison, flow conventions and normalization of Haar measure on this model are the content of Layer 3.

### From DifferentialGeometry and the tensor bundle library

Use [DifferentialGeometry §§1.4, 5.3, 12.4](../DifferentialGeometry/README.md) for Cartan's formula, boundaryless Stokes, and comparison between the metric volume form and area measure. In particular use `TauCeti.mlieDerivForm_apply_vectorField` for the bracket computation and `TauCeti.integralTopForm_mextDeriv_eq_zero` for the integral of an exact top form.

Use symmetric continuous multilinear maps with scalar field $\mathbb R$ and target $\mathbb C$ viewed as a real normed space. Use `TauCeti.Geometry.Manifold.VectorBundle.ContinuousMultilinearMap.Symmetric` for smooth symmetrization and `TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.ContinuousMultilinearMap` for the evaluation rule, with the trivial connection on the value bundle. Section 4.1 supplies the fibre polynomial and Fourier identifications.

## References

**[GK]** V. Guillemin and D. Kazhdan, [Some inverse spectral results for negatively curved 2-manifolds](https://doi.org/10.1016/0040-9383%2880%2990015-4), Topology 19 (1980), 301–312. Origin of the raising and lowering calculus.

**[PSU]** G. P. Paternain, M. Salo and G. Uhlmann, [Geometric Inverse Problems, with Emphasis on Two Dimensions](https://users.jyu.fi/~salomi/pub/GIP2D_driver.pdf), Cambridge University Press, 2023. Use §3.5 for the signs of the moving frame, §§6.1–6.2 for the vertical decomposition and Hilbert transform, §§6.3–6.4 for tensors and §6.5 for the energy identity. Section numbers refer to the linked text.

**[Lee]** J. M. Lee, [Introduction to Riemannian Manifolds](https://sites.math.washington.edu/~lee/Books/RM/), second edition, Springer, 2018. Chapters 4–5 and 7–8 give the connection and curvature background.

**[Implementation background]** The round frame and vertical Fourier calculations in the Lean development accompanying G. P. Paternain and G. Uhlmann, *Gravitational lensing of the CMB as a geometric inverse problem*, motivate the concrete model. The specification above is self-contained with the listed library dependencies. It requires no imports or code from that project. The accompanying `Suggested.lean` illustrates the orbit interface in §§0.1–0.2.
