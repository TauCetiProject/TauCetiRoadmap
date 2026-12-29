# Roadmap: Brascamp–Lieb inequalities and operator scaling

**Summary.** Given surjective linear maps $B_j$ from one Euclidean space to several others and weights
$p_j\ge0$, how large can the integral of $\prod_j f_j(B_jx)^{p_j}$ be when each nonnegative function $f_j$ has
integral one? The answer is the Brascamp–Lieb constant. It is finite exactly when dimensions balance on the
whole space and the weighted sum of the image dimensions of each subspace is at least its dimension. Centered
Gaussian inputs determine its value. Whether any inputs attain that value is a separate geometric question.
Coordinate projections give Loomis–Whitney, and three maps on a product space give sharp Young convolution.

This roadmap also builds forward–reverse inequalities and the entropy formulation for linear marginals. For rational weights satisfying dimension balance, it
identifies the square of the sharp constant with the reciprocal capacity of a completely positive map. Two
perturbation results concern different objects. For a family of smooth submersions, the best constants on
shrinking balls tend to the linear constant of their derivatives at the center whenever that constant is
finite. Entire families of affine planes with directions close to the kernels of a finite datum satisfy a
global endpoint Kakeya estimate.

For independent random vectors with densities, finite entropy and finite second moments, Gaussian
inputs give the sharp entropy bound under the corresponding dimension tests on products of
subspaces. The two-input sum gives the entropy power inequality. In the inverse problem even
log-concave tests yield positive correlation of symmetric convex sets under a centered Gaussian.
For convex sets with a common Gaussian barycenter, the $n$th root of Gaussian measure is concave
under Minkowski interpolation in dimension $n>0$.

[Optimal transport](../OptimalTransport/README.md) supplies the regularity of transport maps used in
Barthe’s proof and the matrix scaling results for the diagonal case.
[Differential entropy and the entropy power inequality](../DifferentialEntropyAndEntropyPower/README.md)
supplies the density and Gaussian entropy formulas for linear marginals.
[Geometric measure theory](../GeometricMeasureTheory/README.md) supplies the area formula that counts
intersections in the endpoint Kakeya estimate.
[Euclidean isoperimetry](../Isoperimetry/README.md) relates parallel volume to perimeter.
[Gaussian isoperimetry and clusters](../GaussianIsoperimetryAndClusters/README.md) supplies
Ehrhard interpolation and the sharp Gaussian enlargement bound.

| Layer | Results | Uses |
| --- | --- | --- |
| [1. The sharp constant and Gaussian tests](#layer-1-the-sharp-constant-and-gaussian-tests) | Mass normalization, changes of variables and Gaussian determinants | Mathlib |
| [2. Finiteness and extremizers](#layer-2-finiteness-and-extremizers) | Dimension tests, geometric data, Lieb’s theorem and attainment | 1 |
| [3. Linear marginals and duality](#layer-3-linear-marginals-and-duality) | Entropy duality and adjoint inequalities | 1–2 |
| [4. Reverse and forward–reverse inequalities](#layer-4-reverse-and-forwardreverse-inequalities) | Barthe’s theorem and the Courtade–Liu block formulation | 1–3 |
| [5. Entropy of independent inputs](#layer-5-entropy-of-independent-inputs) | Anantharam–Jog–Nair, entropy power and equality cases | 1–4 |
| [6. Inverse inequalities and Gaussian correlation](#layer-6-inverse-inequalities-and-gaussian-correlation) | Inverse Brascamp–Lieb, Gaussian correlation and functional Blaschke–Santaló | 1, 3–4 |
| [7. Convex geometry and isoperimetry](#layer-7-convex-geometry-and-isoperimetry) | Projection and section volumes, Brunn–Minkowski and perimeter | 2, 4, 6 |
| [8. Regularization and stability](#layer-8-regularization-and-stability) | Gaussian smoothing, effective bounds and uniform near-maximizers | 1–2 |
| [9. Operator scaling and capacity](#layer-9-operator-scaling-and-capacity) | Alternating normalization, rational reduction and geometric programming | 1–2, 8 |
| [10. Nonlinear inequalities](#layer-10-nonlinear-inequalities) | Local forward and adjoint bounds for submersions | 1–3, 8 |
| [11. Kakeya estimates](#layer-11-kakeya-estimates) | Parallel planes and the endpoint bound for perturbed directions | 1–2, 8 |
| [12. Examples and special cases](#layer-12-examples-and-special-cases) | Vector matroids, Hölder, Loomis–Whitney and sharp Young | 1–2 |

## Conventions

The coordinate signatures in [Suggested.lean](Suggested.lean) use the conventions below.

- Use finite-dimensional real inner product spaces with Borel structure and canonical Lebesgue volume. The
  zero-dimensional space has mass one. An orthonormal identification with coordinates preserves all constants. Quotients
  have the metric and volume of the orthogonal complement. Products of Euclidean spaces have the orthogonal
  sum metric and product volume.
- A datum consists of a finite indexed family of surjective linear maps $B_j:H\to H_j$ and weights $p_j\ge0$.
  Write $n=\dim H$ and $n_j=\dim H_j$. The weights are powers on **integrals**. The corresponding norm
  exponent is $1/p_j$. Delete zero weights before using reciprocals, logarithms or variational equations. A
  zero-dimensional target contributes the value of its input at its unique point.
- Use pointwise Borel functions with values in $[0,\infty]$, the lower integral and the conventions $0^0=1$,
  $0\cdot\infty=0$. Define the sharp forward constant on inputs of mass one. The homogeneous form is first
  stated for positive finite masses. Extend to nonnegative finite masses using the null-preimage lemma in
  Layer 1. When a reverse inequality imposes a constraint for every choice of points, use actual
  representatives.
- The adjoint $B^*$ uses the Euclidean structures. Positive definite forms are self-adjoint with strictly
  positive quadratic form on nonzero vectors. Determinants of endomorphisms are intrinsic, and absolute
  determinants between different spaces use orthonormal bases. All entropies use the natural logarithm.

## Layer 1: the sharp constant and Gaussian tests

### 1.1 Data and tests

For $\int f_j=1$ set

$$
\Lambda_B(f)=\int_H\prod_j f_j(B_jx)^{p_j}\,dx,
\qquad \mathrm{BL}(B,p)=\sup_f\Lambda_B(f)\in[0,\infty].
$$

For the mass-one supremum `blConstant`, prove the least-upper-bound rule, normalization of each input by its mass,
reindexing, deletion of a zero weight, and the one-point source and target formulas. Splitting the source into the kernel of a surjection and
its orthogonal complement, prove that pullback preserves almost-everywhere equality. Prove that bounded
compactly supported tests suffice for the supremum by truncation, and continuous compactly supported tests
suffice by approximation and Fatou. Build the equivalent form with unnormalized functions and the product of
masses.

For invertible $S:H'\to H$ and $T_j:H_j\to H'_j$, prove

$$
\mathrm{BL}((T_jB_jS)_j,p)
 = |\det S|^{-1}\prod_j |\det T_j|^{-p_j}\,\mathrm{BL}(B,p).
$$

*Needs:* Mathlib Euclidean volume, lower integrals, real powers, Fubini, Fatou and linear change of variables.

### 1.2 The Gaussian quotient

For forms $A_j>0$, set $M=\sum_j p_j B_j^*A_j B_j$. Prove that $M$ is positive definite exactly when the
active kernels have trivial intersection (the intersection over no active maps is $H$). Integrate
$e^{-\pi\langle A_j y,y\rangle}$ by orthogonal diagonalization, one-dimensional Gaussian integration and
Fubini. The ratio of the two sides before inserting a constant is

$$
G(B,p;A)=\left(\frac{\prod_j(\det A_j)^{p_j}}{\det M}\right)^{1/2}.
$$

With a singular $M$ the numerator of the integral ratio is infinite by integration along its kernel, so set
$G=\infty$ in that case. Prove $G\le\mathrm{BL}$ and invariance under orthonormal changes.

Prove the weighted Cauchy–Binet formula for a real matrix $U$ with $n$ rows and weights $w_i\ge0$.
Expand $\det(U\operatorname{diag}(w)U^*)$ as the sum of $|\det U_I|^2\prod_{i\in I}w_i$ over
$n$-element column sets $I$. Use multilinearity and cancel terms with repeated columns.

Scaling all $A_j$ by $t>0$ multiplies $G$ by $t^{(\sum p_jn_j-n)/2}$.

*Needs:* §1.1; Mathlib spectral theorem, determinants and `integral_gaussian`.

**Check.** For one map $x\mapsto ax$ on the line, $a\ne0$, weight one gives $1/|a|$. Any other active weight
gives infinity by dilation. This checks both the Jacobian and the exponent convention.

## Layer 2: finiteness and extremizers

### 2.1 Dimension inequalities

Call a datum feasible if it satisfies both conditions below:
$$
n=\sum_j p_j n_j,\qquad
\dim V\le\sum_j p_j\dim(B_jV)\quad\text{for every linear subspace } V\le H.
$$
Prove that finiteness of the BL constant implies feasibility.

Derive necessity from dilations and tests elongated along $V$ (use functions essentially constant on the
images of a long box along $V$ and a unit box along $V^\perp$).

For fixed maps the feasible weights are the nonnegative solutions of finitely many rational linear
constraints indexed by the realized integer tuples $(\dim V,(\dim B_j V)_j)$. After discarding point targets,
show $p_j\le1$ by testing $\ker B_j$. Thus the feasible set is a rational polytope, including its boundary.
[Bennett–Carbery–Christ–Tao, Theorem 1.15](https://arxiv.org/abs/math/0505065)

*Needs:* §1.1; Mathlib finrank.

### 2.2 Geometric data and sharpness

Call a datum geometric when $B_jB_j^*=I$ on every active target and $\sum_jp_jB_j^*B_j=I$ on the source. Prove
its sharp constant equals one (`constant_eq_one_of_geometric`). Develop the heat-flow proof on smooth Gaussian convolutions of compactly
supported positive-mass inputs. With the convention $\partial_t u=\Delta u$, show that
$\int\prod_j u_j(t,B_jx)^{p_j}\,dx$ is nondecreasing. After integration by parts the sign follows from
$\|\sum p_jB_j^*v_j\|^2\le\sum p_j\|v_j\|^2$.

Justify differentiation and the vanishing boundary terms by Gaussian tail bounds, identify the large-time
limit by parabolic rescaling, and pass to general tests by Layer 1. Isotropic Gaussians realize equality.
[BCCT, §§2–3](https://arxiv.org/abs/math/0505065)

*Needs:* §§1.1–1.2; Tau Ceti `TauCeti.Probability.hasDerivAt_smoothedDensity_path`; Mathlib differentiation
under the integral and integration by parts.

### 2.3 Critical subspaces and Lieb’s theorem

A nonzero proper subspace is critical if it attains equality in the subspace dimension test. For a feasible
datum and a nonzero proper critical $V$, form the restriction $V\to B_jV$ and quotient $H/V\to H_j/B_jV$.
Prove feasibility for both and multiplicativity of their constants, for Gaussian tests as well as general
tests. Fubini on orthogonal fibers gives the upper bound. Anisotropically dilated products of near-maximizing
profiles on the two factors give the lower bound. Include the convergence of these tests even when the maps
have off-diagonal blocks. [BCCT, Lemmas 4.6 and 4.8](https://arxiv.org/abs/math/0505065)

For a feasible datum with strict inequalities on nonzero proper subspaces, normalize a Gaussian maximizing
sequence by common dilation. Prove the compactness estimate of BCCT §5 using ordered eigenvalues and the
strict dimension gaps, and extract a positive definite maximizer.

In positive dimension, differentiating log determinants gives the equations

$$
A_j^{-1}=B_jM^{-1}B_j^* \quad(p_j>0).
$$

Conjugation by $M^{-1/2}$ at the source and $A_j^{1/2}$ at the targets makes the datum geometric. Deduce
the criterion `constant_lt_top_iff` ($\mathrm{BL}<\infty$ exactly for the feasible data of §2.1) and
$\mathrm{BL}=\sup_A G$. Induct on dimension, using §2.2 in the simple case and the restriction and
quotient at a critical split. Include the infinite case by Gaussian versions of the necessary tests of §2.1.
[BCCT, Theorems 1.9, 1.13 and §5](https://arxiv.org/abs/math/0505065)

*Needs:* §§1.1–1.2; §§2.1–2.2; Mathlib compactness in finite dimensions and determinant calculus.

### 2.4 Attainment

For a feasible datum with positive weights, prove the equivalence of attainment by positive-mass integrable
inputs, attainment by centered Gaussian inputs, solvability of the displayed equations and equivalence to a
geometric datum. Prove that attainment is equivalent to each critical $V$ having a complement $W$ with
$H_j=B_jV\oplus B_jW$ for every $j$. Use convolution of extremizing inputs and the Gaussian limit in BCCT §6
to pass from functional to Gaussian attainment. For geometric data prove that the orthogonal complement of a
critical subspace splits every target into complementary images.

Conversely iterate compatible direct sums to assemble Gaussian optimizers on the simple factors.
[BCCT, §6 and Theorem 7.13](https://arxiv.org/abs/math/0505065)

*Needs:* §§2.1–2.3; Mathlib convolution and orthogonal complements.

**Check.** On $\mathbb R^2$ take $x,y,x+y$ with weights $1,1/2,1/2$. Integrating in $y$ and applying
Cauchy–Schwarz bounds the constant by one. A mass-one approximate identity in $x$ and matching Gaussians in
the other two slots approach one. The $y$-axis is critical. Its complement would have to be killed by both $y$
and $x+y$, whose kernels intersect trivially. The sharp value is finite and unattained.

## Layer 3: linear marginals and duality

### 3.1 Marginals and entropy duality

For a probability density $u$ on $H$, define $B_*u$ as the density of the image law. Give its
integration-against-test-functions identity, its fiber formula with Jacobian $\det(BB^*)^{-1/2}$, preservation
of mass and composition law. With the convention $h(u)=-\int u\log u$, prove for finite $C=\mathrm{BL}(B,p)$
that

$$
h(u)-\sum_j p_j h((B_j)_*u)\le\log C.
$$

Take laws for which the density and its active marginals have integrable entropy integrands. Prove that the
least additive bound equals $\log C$.

Establish the Gibbs variational inequality for the logarithm of an exponential integral by comparison with its
normalized density, with equality at that density when the integrals are finite. Apply it in the source and
targets to pass between the two inequalities. For sharpness recover the forward constant by truncating the variational test functions.
Record the Gaussian covariance optimization as the specialization to Gaussian laws. Coordinate projections on a two-factor product with unit weights give entropy subadditivity, with
equality for independent coordinates.
[Carlen–Cordero-Erausquin, Theorems 2.1–2.2](https://arxiv.org/abs/0710.0870)

*Needs:* §1.1; §2.3; Tau Ceti coarea for submersions, `TauCeti.differentialEntropy` and
`TauCeti.differentialEntropy_multivariateGaussian`.

### 3.2 The adjoint inequality

Fix a datum with $C=\mathrm{BL}(B,p)<\infty$ and positive weights, $0<s\le1$, and $\theta_j>0$ with $\sum\theta_j=1$. Define $s_j$ by
$\theta_j(1/s_j-1)=p_j(1/s-1)$. Determine bounds on the best coefficient $K$ in

$$
\|u\|_s\le K\prod_j\|(B_j)_*u\|_{s_j}^{\theta_j}.
$$

Take any nonnegative measurable function $u$ and write $\|u\|_s=(\int u^s)^{1/s}$.
The marginal $g_j=(B_j)_*u$ is characterized by $\int g_j\varphi=\int u(\varphi\circ B_j)$
for every nonnegative measurable $\varphi$. For the best constant it suffices by truncation
and homogeneity to test probability densities with positive finite marginal quasi-norms. Prove $k C^{1/s-1}\le K\le C^{1/s-1}$, where
$k=s^{-n/(2s)}\prod_j s_j^{\theta_j n_j/(2s_j)}$.

Derive the upper estimate by applying forward BL to powers of the marginals and Hölder to the residual
factors, first for positive bounded tests and then by truncation. Compute the Gaussian-restricted supremum,
which equals the lower bound, by optimizing the covariance determinants. At $s=1$ the result is mass
preservation. This specifies two bounds on $K$ even for data with no known explicit adjoint constant.
[Bennett–Tao, Definition 1.6 and Theorem 1.11](https://arxiv.org/abs/2306.16558)

*Needs:* §1.2; §2.3; §3.1; Mathlib Hölder and lower integrals.

## Layer 4: reverse and forward–reverse inequalities

### 4.1 Barthe’s reverse inequality

For positive weights and finite forward constant $C$, define the weighted sum map $S(y)=\sum_j p_jB_j^*y_j$.
If the measurable function $g$ satisfies $g(S(y))\ge\prod_j f_j(y_j)^{p_j}$ for every tuple, prove

$$
\int_H g\ \ge\ C^{-1}\prod_j\left(\int_{H_j} f_j\right)^{p_j}.
$$

The best lower-bound coefficient is $C^{-1}$. Express the same theorem with the pointwise supremum along each
fiber and its **upper** integral (the infimum of integrals of measurable majorants). Prove the equivalence on
positive finite masses. For Gaussian inputs minimize a sum of positive quadratic forms subject to $S(y)=x$.
Identify the minimizing fiber value and show the reverse Gaussian ratios are reciprocals of the forward
Gaussian ratios with inverse precisions.

For the functional bound, prove Barthe’s Lemma 3. Normalize both families to mass one. First take
comparison densities $h_j$ and reverse inputs $f_j$ on bounded open balls, Hölder continuous and bounded
above and away from zero on their closures, extended by zero outside. Transport $h_j$ to $f_j$ by the
Brenier diffeomorphism $T_j$ of OptimalTransport §6.10. Use
$h_j=(f_j\circ T_j)\det DT_j$ in the interior. For $\Theta(x)=\sum_j p_j B_j^* T_j(B_jx)$, the
determinant inequality from §§1.2 and 2.3 bounds its Jacobian below by $C^{-2}\prod_j \det(DT_j(B_jx))^{p_j}$.
Prove injectivity on the interior domain and the change-of-variables bound, obtaining
$\int g\ge C^{-2}\Lambda_B(h)$. Show that the supremum over these comparison densities is $C$.
Start with continuous compactly supported mass-one tests from §1.1. On closed balls containing their
supports in the interior, approximate uniformly by nonnegative Lipschitz functions, add positive
constants tending to zero and normalize. Extend by zero and apply Fatou to the products.
Taking the supremum gives $C^{-2}C=C^{-1}$.

For reverse inputs of positive finite mass, approximate from below in mass by simple functions on compact sets. Approximate
each of these from above by decreasing Lipschitz functions on a common closed ball, adding positive
constants tending to zero there before normalization. On that compact support the fiber suprema
converge by nested compactness. Use dominated convergence on the image of the support. The original
majorant works for every minorant. A zero mass makes the bound trivial. If some masses are infinite
and none vanish, truncate the inputs in height and support and let the truncated masses increase.

*Needs:* §§1.1–1.2; §2.3; OptimalTransport §§5.5, 6.10; Tau Ceti `TauCeti.hasPrekopaLeindler_volume`;
Mathlib change of variables, Fatou and regularity of volume.

**Checks.** With two identity maps and weights $1-\theta,\theta$, $0<\theta<1$, recover the Euclidean Prékopa–Leindler
inequality with coefficient one. With $B(x)=ax$ on the line, the reverse coefficient is $|a|$.
[Barthe, Theorem 1](https://arxiv.org/abs/math/9705210) ·
[Optimal transport, §§5.5 and 6.10](../OptimalTransport/README.md) ·
[Isoperimetry, Layer 1](../Isoperimetry/README.md)

### 4.2 Forward–reverse data on several input spaces

Fix $E=\bigoplus_i E_i$, targets $F_j$, linear maps $B_{ij}:E_i\to F_j$ and positive input and output weights
$c_i,d_j$. Put $B_j x=\sum_iB_{ij}x_i$ and $Q_jx=\sum_i c_iB_{ij}x_i$. For pointwise nonnegative measurable
tests with positive finite masses, take the best $K$ such that

$$
\prod_i f_i(x_i)^{c_i}\le\prod_j g_j(Q_jx)^{d_j}\quad(\forall x)
\quad\Longrightarrow\quad
\prod_i(\int f_i)^{c_i}\le K\prod_j(\int g_j)^{d_j}.
$$

Allow arbitrary blocks. Prove that the tests below force each $B_j$ to be onto and each input to have trivial
common kernel whenever the constant is finite.

1. $K$ is finite exactly when $\sum_i c_i\dim E_i=\sum_jd_j\dim F_j$ and
   $\sum_i c_i\dim V_i\le\sum_jd_j\dim B_j(\bigoplus_iV_i)$ for **every tuple** $V_i\le E_i$.
2. The best coefficient is the supremum of the ratios over admissible centered Gaussian tests, and is
   invariant under exchanging the two families and transposing every block. Include the one-input weight-one
   specialization to the forward inequality and the one-output weight-one specialization to the reverse
   majorant form. The latter puts $K$ on the upper side of the rearranged inequality.
3. Build the determinant problem for the Gaussian tests by translating pointwise domination into the order
   inequality on block quadratic forms. Prove the positive-matrix min–max identity for joint covariances with
   prescribed diagonal blocks (Courtade–Liu, Theorems 2.8 and 2.11), its equality conditions, and the
   geometric normalization of Theorem 1.14. On these normalized data prove the functional inequality. For the
   stochastic proof, construct the terminal-value Gaussian variational formula of Proposition 2.6 for bounded
   functions, using adapted drifts and their Cameron–Martin energy. Prove it first for smooth bounded
   functions with bounded first and second derivatives by the backward heat equation and completion of squares
   in Itô’s formula (construct the optimizing drift as the gradient of log heat evolution in covariance
   coordinates). Prove the entropy cost bound for drifted terminal laws by the smooth variational upper
   bound and entropy duality. Pass to bounded Borel payoffs by approximation in Gaussian measure on families
   with bounded energy. Explicitly, for standard Brownian motion $W$ at time one the target is
   $\log \mathbb E e^{g(W_1)}=\sup_v \mathbb E[g(W_1+\int_0^1 v_t\,dt)-\tfrac12\int_0^1\|v_t\|^2\,dt]$
   over progressively measurable drifts with finite expected energy. Transport this identity through
   covariance square roots and use the block covariance to couple the Brownian coordinates. Include the
   truncation and positive regularization of the input and output tests preserving domination in the limit. On
   critical **product** subspaces first prove submultiplicativity of the functional constant and factorization
   of the Gaussian constant. In the simple case prove Gaussian attainment by compactness of normalized
   maximizing sequences. Conclude Gaussian saturation by induction and deduce full factorization.
   [Courtade–Liu, Theorems 1.3, 1.27 and §§2–3](https://arxiv.org/abs/1907.12723)

*Needs:* §2.3; §3.1; §4.1; StochasticCalculus §§1.3–1.4; SemimartingaleIntegration §9.2; Tau Ceti
`TauCeti.wienerMeasure` and `TauCeti.fenchelRockafellar_of_continuousAt`.

## Layer 5: entropy of independent inputs

### 5.1 The Anantharam–Jog–Nair inequality and entropy power

Use the positive weights and onto maps $B_j$ of §4.2, acting directly on $X=(X_i)_i$.
For independent inputs with densities, finite second moments and finite differential entropies,
prove finiteness of the output entropies by completing each surjection to an invertible map and
using the Gaussian entropy bound on the complementary coordinates. Prove

$$
\sup_X\left(\sum_i c_i h(X_i)-\sum_j d_j h(B_jX)\right)
=\sup_{K=\bigoplus_i K_i,\ K_i>0}
\left(\sum_i c_i h(G_{K_i})-\sum_j d_j h(G_{B_jKB_j^*})\right),
$$

where $G_A$ is centered Gaussian of covariance $A$. Prove that this value is finite exactly
under the balance and product-subspace inequalities of §4.2. Compute the Gaussian objective by
log determinants. Test common dilations and large variances along product subspaces for necessity.
For sufficiency prove additivity of the optimum at a critical product subspace by conditioning
on quotient coordinates, bounding the resulting conditional entropies and separating Gaussian
scales for the matching lower bound. In the absence of a proper nonzero critical product subspace,
prove compactness of maximizing Gaussian covariances after trace normalization by ordering the
block eigenvalues and applying the strict dimension inequalities to their initial spans.

At a Gaussian optimum change maps to $(B_jKB_j^*)^{-1/2}B_jK^{1/2}$. Prove the resulting maps
satisfy $B_jB_j^*=I$ and $\sum_jd_j B_{ij}^*B_{ij}=c_i I$ on each input. For such data prove the
optimum is zero. Along independent heat flows show the score of each output is the conditional
expectation of the projected joint score given that output. Independence cancels cross terms,
so de Bruijn’s identity makes the objective nondecreasing with limit zero.

One input of weight one recovers §3.1 on this class of laws. For two inputs in dimension $n>0$,
weights $t,1-t$ with $0<t<1$ and one output $\sqrt t X_1+\sqrt{1-t}X_2$ of weight one,
identify the bound with Lieb’s entropy inequality. Rescale inputs by $t^{-1/2},(1-t)^{-1/2}$
and take $t=N(X_1)/(N(X_1)+N(X_2))$ to recover $N(X_1+X_2)\ge N(X_1)+N(X_2)$
in the entropy-power convention $N(X)=e^{2h(X)/n}/(2\pi e)$.
[Anantharam–Jog–Nair, Theorems 3–4](https://arxiv.org/abs/1901.06619)

*Needs:* §1.2; §§2.3–2.4; §3.1; §4.2; DifferentialEntropyAndEntropyPower §§1.2–1.3, §§2.1–2.3, §§4.1–4.2; Mathlib conditional expectation.

### 5.2 Equality in the Anantharam–Jog–Nair inequality

For a finite optimum in §5.1 prove that attainment is equivalent to Gaussian attainment and to
the existence of invertible input and output coordinate changes giving the two identities of §5.1.
Prove closure of extremizers under independent addition by conditioning the normalized difference
on the normalized sum. Deduce that the Gaussian with the same covariance as any extremizer is
extremal. For this step prove entropy convergence for normalized sums of independent copies of
each input and output. At fixed positive smoothing time use the central limit theorem, bounded
smoothed densities and uniform integrability of squared norms to pass entropy to the limit.
Bound the entropy gain from smoothing uniformly in the number of summands by the gain for one
copy, using the weighted Fisher information inequality and integrating de Bruijn’s identity.

In normalized coordinates put $P_j=B_j^*B_j$. Split each $E_i$ into all nonzero intersections
$E_i\cap\bigcap_j V_j$, with $V_j$ either the range or kernel of $P_j$, and their orthogonal
remainder $R_i$. Prove that equality holds precisely when the factors within each input are
independent and the projection onto $\bigoplus_i R_i$ splits over some orthogonal decomposition
into critical product subspaces as independent Gaussians with positive scalar covariance on each
piece. Allow arbitrary means and arbitrary admissible laws on the intersection factors.
Derive the splitting from equality in score projection along the heat flow. Prove that the
log-density Hessian commutes with every $P_j$, that its restriction to the remainder is constant
in space, and that its spectral spaces there are critical. Remove smoothing by characteristic
functions and verify the converse by entropy additivity.
[Aras–Courtade–Zhang, Theorems 11 and 16 and Example 18](https://arxiv.org/abs/2206.11809)

*Needs:* §5.1; DifferentialEntropyAndEntropyPower §3.2; Mathlib central limit theorem, spectral theorem and characteristic functions.

**Check.** The two-input sum in §5.1 requires Gaussian inputs with identical covariance for
equality in Lieb’s form, and proportional covariances for equality in entropy power.

## Layer 6: inverse inequalities and Gaussian correlation

### 6.1 Symmetric inverse Brascamp–Lieb

In this layer write $g_A(x)=\exp(-\langle Ax,x\rangle/2)$. On a finite orthogonal sum $E=\bigoplus_i E_i$
take a self-adjoint $Q$ of arbitrary signature, $Q_i\ge0$ on $E_i$ and $c_i>0$.
For even log-concave Borel $h_i\ge0$ with $0<\int g_{Q_i}h_i<\infty$, set

$$
R(h)=\frac{\int_E g_Q(x)\prod_i h_i(x_i)^{c_i}\,dx}
{\prod_i(\int_{E_i}g_{Q_i}h_i)^{c_i}}.
$$

Prove that the infimum equals the infimum on $h_i=g_{A_i}$ with $A_i\ge0$ and $A_i+Q_i>0$.
Evaluate these tests by determinants, with infinite numerator unless $Q+\bigoplus_i c_i A_i>0$.

For $f_i=g_{Q_i}h_i$ absorb the weights into the kernel $Q-\bigoplus_i c_iQ_i$.
First impose log-concavity of $f_i/g_{Q_i+\delta I}$ and log-convexity of $f_i/g_{LI}$
for $\delta>0$ and large $L$. Prove compactness of mass-one tests in local uniform convergence
using the two quadratic bounds on log densities. Prove stability under normalized self-convolution
by completing squares and applying Prékopa–Leindler and Hölder. Rotate two copies by the normalized
sum and difference map. Integrating first in the difference gives $R^2\ge I R_{\rm sum}$,
where $I$ is the restricted infimum and $R_{\rm sum}$ uses the normalized convolution densities.
Prove attainment by Fatou, show a finite minimum is positive and iterate on minimizers.
Identify the compact limit by the central limit theorem. First truncate the original tests to centered balls. Remove the bounds by multiplying by
$g_{2\delta I}$ and smoothing with a normalized $g_{LI}$, first sending $L$ to infinity
then $\delta$ to zero and finally the radii to infinity. Prove convergence of the quotients with finite numerator, using the
extra quadratic damping to control the smoothing tails.
[Milman, Theorems 1.1–1.2 and §2](https://arxiv.org/abs/2501.11018)

*Needs:* §1.2; §4.1; Mathlib Arzelà–Ascoli, central limit theorem and characteristic functions.

### 6.2 Gaussian correlation

For a centered Gaussian pair $(X_1,X_2)$ with positive definite covariance $\Sigma$ and marginal
covariances $\Sigma_i$, prove
$\mathbb E[h_1(X_1)h_2(X_2)]\ge\mathbb E h_1(X_1)\,\mathbb E h_2(X_2)$
for bounded nonnegative even log-concave Borel tests. Handle zero means of the tests directly.
Apply §6.1 with unit weights, $Q=\Sigma^{-1}$ and $Q_i=\Sigma_i^{-1}$.
For $A=A_1\oplus A_2$ prove by Schur complements that
$\det(I+\sqrt A\Sigma\sqrt A)\le\prod_i\det(I+\sqrt{A_i}\Sigma_i\sqrt{A_i})$.
Thus the infimum of the ratio of expectations is one, attained at $A=0$.

For any centered Gaussian law $\gamma$, including singular laws, deduce
$\gamma(K\cap L)\ge\gamma(K)\gamma(L)$ for origin-symmetric closed convex sets.
Apply the pair bound to independent Gaussian perturbations of two copies of the same vector,
using $e^{-t\operatorname{dist}(\cdot,K)}$ and its analogue for $L$ for nonempty sets.
Remove the noise before sending $t$ to infinity.
[Milman, Theorem 1.4 and Lemma 1.5](https://arxiv.org/abs/2501.11018)

*Needs:* §6.1; Mathlib Gaussian laws, Schur complements and dominated convergence.

### 6.3 Functional Blaschke–Santaló without symmetry

For $c_i>0$ and $q(x)=\langle Qx,x\rangle$ with $Q$ self-adjoint on $\bigoplus_i E_i$, define

$$
D=\sup_{(\mu_i)}\left(\sum_i c_i h(\mu_i)-\sup_{\pi\in\Pi(\mu_i)}\int q\,d\pi\right),
$$

using centered absolutely continuous probabilities of finite second moment and finite differential
entropy and all joint couplings. Prove $D=D_G$, the value restricted to centered nondegenerate
Gaussian marginals. For these compute the inner supremum by maximizing $\operatorname{tr}(QK)$
over positive semidefinite block covariances $K$ with prescribed diagonal blocks.

Prove the following steps of [Courtade–Wang, §§3–4](https://arxiv.org/abs/2509.08998).

- A negative direction in a diagonal block gives $D_G=\infty$. Otherwise regularize $Q$ by
  $\delta I$, prove coercivity by Gaussian entropy comparison and recover $D$ as $\delta\downarrow0$.
- Prove continuity of the optimal quadratic value under marginal $W_2$ convergence by gluing.
  Construct measurable conditional maximizing couplings by compactness and measurable selection.
  Apply the entropy chain rule to normalized sums and differences of independent copies. The
  conditional differences given the sums are symmetric. Glue their couplings to prove
  $2D\le D+D_{\rm sym}$ for the regularized problem, with $D_{\rm sym}$ restricted to symmetric laws.
- Prove the symmetric functional duality of Theorem 14 by finite multimarginal duality, approximation
  on expanding boxes and the entropy variational formula. Replace each potential by the supremum
  required by the constraint with the others fixed to reduce to convex even potentials. Deduce
  that symmetric log-concave laws suffice. Prove the uniform fourth-moment estimate from bounded
  second moments for these laws and obtain a maximizer by $W_2$ compactness and entropy upper
  semicontinuity. Show normalized self-convolution preserves maximizers and pass to Gaussian
  marginals by the central limit theorem and upper semicontinuity.

For Borel potentials $f_i:E_i\to\mathbb R\cup\{+\infty\}$ with $Z_i=\int e^{-f_i}$ positive
and finite and normalized densities of finite first moment with means $b_i$, deduce the sharp bound

$$
\sum_i c_i f_i(x_i)\ge q(x)\quad\forall x
\quad\Longrightarrow\quad
e^{q(b)}\prod_i Z_i^{c_i}\le e^{D_G}.
$$

Translate to centered laws, truncate to bounded sets and bounded potentials, and pass to the limit.
For $m\ge2$ copies of $\mathbb R^d$, $\lambda_i>0$, $\sum_i\lambda_i=1$,
$c_i=\lambda_i(1-\lambda_i)$ and $q=\sum_{i<j}\lambda_i\lambda_j\langle x_i,x_j\rangle$,
prove $e^{D_G}=(2\pi)^{d\sum_i c_i/2}$. Couple the Gaussian marginals by applying their positive
covariance square roots to one standard Gaussian and use $\log t\le t-1$ on the eigenvalues
of each pairwise product. Standard Gaussian marginals give equality.
[Courtade–Wang, Theorems 2–3 and Corollary 6](https://arxiv.org/abs/2509.08998)

*Needs:* §3.1; OptimalTransport §§0.4–0.5, §3.4; Tau Ceti finite multimarginal duality and Gaussian entropy; Mathlib weak convergence, conditional laws and characteristic functions.

**Check.** For two factors with $b_1=0$ the constraint reduces to
$f_1(x)+f_2(y)\ge\langle x,y\rangle$ and the conclusion to $Z_1 Z_2\le(2\pi)^d$.

## Layer 7: convex geometry and isoperimetry

### 7.1 Projection and section volumes

Let $S_i$ be a finite family of nonempty subsets of $\{1,\ldots,n\}$ covering each coordinate exactly
$s\ge1$ times. Write $E_i$ for their coordinate subspaces and $P_i$ for the projections onto them.
Prove the Bollobás–Thomason bound for compact $K\subseteq\mathbb R^n$ and Liakopoulos’s dual bound
for compact convex $K$ containing zero in its interior, respectively,

$$
|K|^s\le\prod_i |P_i K|,\qquad
(n!\,|K|)^s\ge\prod_i (|S_i|!\,|K\cap E_i|).
$$

Show that the projections with weights $1/s$ are geometric. Apply the forward inequality to projection
indicators. For the reverse inequality use $e^{-\rho_K}$ and its restrictions, where
$\rho_K(x)=\inf\{t>0:x\in tK\}$. Prove sublinearity and integrate by sublevel sets on each
$d$-dimensional subspace $E$ to obtain $d!\,|K\cap E|$.
[Böröczky, Theorems 3.3–3.4](https://arxiv.org/abs/2412.11227)

*Needs:* §2.2; §4.1; Mathlib convex gauges, layer cake and the gamma integral.

**Check.** Coordinate boxes attain the projection bound. The unit ball of $\ell^1$ attains the
section bound for every such cover.

### 7.2 From reverse data to Euclidean perimeter

For compact convex bodies $A,B$ with interior in dimension $n>0$, specialize §4.1 to the two
identity maps and indicators. Identify the fiber supremum with the indicator of the weighted
Minkowski sum. Apply this Prékopa–Leindler bound to $A/a,B/b$ with weights $a/(a+b),b/(a+b)$
where $a=|A|^{1/n}$ and $b=|B|^{1/n}$. Match the resulting $|A+B|^{1/n}\ge a+b$ with
Tau Ceti’s Brunn–Minkowski inequality. With $B=rD$ for the closed unit ball $D$, take the right
derivative at zero to obtain the Euclidean isoperimetric bound
$P(A)\ge n|D|^{1/n}|A|^{1-1/n}$. Verify the full chain of equalities for balls.

*Needs:* §4.1; Tau Ceti Brunn–Minkowski and first variation of parallel volume.

### 7.3 Centered Gaussian forward–reverse data

Let $\gamma$ be standard Gaussian measure on $\mathbb R^n$, $n>0$. Fix two strictly positive
probability vectors $\lambda,c$ of the same length and $Lx=\sum_i\lambda_i x_i$. For nonnegative
log-concave Borel functions $f_i,h$ of positive finite Gaussian integral with
$\int x f_i(x)\,d\gamma(x)=0$, prove

$$
\prod_i f_i(x_i)^{c_i}\le h(Lx)\quad\forall x
\quad\Longrightarrow\quad
\prod_i(\int f_i\,d\gamma)^{c_i}\le
e^{nD(c\Vert\lambda)}\int h\,d\gamma,\qquad
D(c\Vert\lambda)=\sum_i c_i\log(c_i/\lambda_i).
$$

Prove the Gaussian reduction of [Milman–Nakamura–Tsuji, Theorem 1.10 and §§3–4](https://arxiv.org/abs/2602.07981)
for this one-output case. In the block constraint of §4.2 take $B_i=(\lambda_i/c_i)I$.
The Gaussian reference measures and centering require a separate reduction.

- For $g_A(x)=\exp(-\langle Ax,x\rangle/2)$ first require each test divided by $g_{MI}$ to be
  log-convex. Absorb the reference densities into the tests, tracking the quadratic correction in
  the domination constraint. Prove compactness of normalized even tests by the two quadratic
  bounds as in §6.1. Rotate two copies and apply the even bound on difference fibers.
  Use §4.1 and Hölder to prove preservation of both curvature bounds under normalized convolution. Show that
  iterating it on even optimizers gives Gaussian optimizers.
- For centered inputs the same difference fibers are even. Prove that the best centered constant
  squared is bounded by the even constant times the centered one, including finiteness at fixed
  $M$ by the bounds of Lemma 3.16. Remove the ceiling by Gaussian smoothing as in §4.5 of the source.
  Specifically, with $m=\min_i c_i$, $a=e^{-t}$ and $Z_i$ independent standard Gaussians,
  replace $f_i(x)$ by $\mathbb E f_i(ax+\sqrt{1-a^2}Z_i)$ and $h(y)$ by
  $(\mathbb E h(ay+\sqrt{1-a^2}LZ)^{1/m})^m$. Prove domination by Jensen and independence,
  preservation of input centering by Gaussian regression, and convergence of output integrals
  by an exponential affine majorant and almost-everywhere continuity.
- On Gaussian tests the squared ratio is $\det(I+B)/\prod_i\det(I+A_i)^{c_i}$ with
  $\bigoplus_i c_i A_i\ge L^*BL$. For positive definite tests deduce
  $B^{-1}\ge\sum_i(\lambda_i^2/c_i)A_i^{-1}$. Compress to the top $k$ eigenspace of $B$ and
  use log-determinant concavity to bound the product of its top $k$ eigenvalues by
  $e^{2kD(c\Vert\lambda)}$ times the weighted geometric mean of the corresponding products
  for $A_i$. Apply weak majorization to the log eigenvalues with $t\mapsto\log(1+e^t)$.
  Pass to semidefinite tests by adding $\varepsilon I$ to the inputs and approximating $B$
  from within the resulting constraint. Show sharpness with $A_i=t(\lambda_i/c_i)^2 I$ and
  $B=tI$ as $t\to\infty$.

For convex bodies $K_i$ of zero Gaussian barycenter use indicators and optimize over $c$,
taking $c_i$ proportional to $\lambda_i\gamma(K_i)^{1/n}$. Obtain
$\gamma(\sum_i\lambda_i K_i)^{1/n}\ge\sum_i\lambda_i\gamma(K_i)^{1/n}$.
[Ammari, Theorem 3.21 and Corollary 3.22](https://arxiv.org/abs/2611.22749)

*Needs:* §4.1; §4.2; §6.1; MeansMajorizationAndDiscreteInequalities §4.4; Mathlib spectral theory, Gaussian integration and convexity.

### 7.4 Gaussian barycenters and sharp Brunn–Minkowski

With the weights $\lambda$ of §7.3, for Borel sets $K_i$ of positive standard Gaussian measure with convex weighted sum
$K=\sum_i\lambda_i K_i$, write $b_i=\int_{K_i}x\,d\gamma/\gamma(K_i)$ and
$b=\sum_i\lambda_i b_i$. Prove [Ammari, Lemma 4.1 and Theorem 1.5](https://arxiv.org/abs/2611.22749),

$$
e^{\|b\|^2/(2n)}\gamma(K)^{1/n}
\ge \sum_i\lambda_i e^{\|b_i\|^2/(2n)}\gamma(K_i)^{1/n}.
$$

In $H_N=\{w:\sum_{j=1}^N w_j=0\}$ take the slices
$C_N(A,a)=\{w\in H_N:a+w_j\in A\ \forall j\}$. Prove their convex hulls are centered by
permutation symmetry and that the weighted sum of the input hulls lies in $C_N(K,b)$.
Extend §7.3 to unbounded centered convex sets by using their indicators directly.
For $N\ge2$ split off the diagonal orthogonally to obtain

$$
\gamma_{H_N}(C_N(A,a))=(2\pi)^{n/2} e^{N\|a\|^2/2}\gamma(A)^N p_{N,a}(0),
$$

where $p_{N,a}$ is the continuous density of $N^{-1/2}\sum_j(X_j-a)$ for independent samples
from $\gamma$ conditioned on $A$. Prove the needed local limit by Fourier inversion. The
conditional density is bounded and square integrable, so its characteristic function has
integrable square. Use its strict modulus bound away from zero and quadratic expansion at
zero to obtain a uniform density bound and convergence at the mean to the positive Gaussian
density with matching covariance. Apply the centered inequality in dimension $(N-1)n$ and
pass to the limit using the upper bound for the output and convergence for the inputs.
Derive the positive definite covariance version by whitening.

*Needs:* §7.3; Mathlib Fourier inversion, Plancherel, Gaussian measures and dominated convergence.

**Check.** Equal input sets that are convex give equality. For common barycenter the exponential
factors cancel. For arbitrary barycenters weighted AM–GM gives the Gaussian Prékopa–Leindler
bound improved by the factor $\exp(\sum_i\lambda_i\|b_i-b\|^2/2)$.

### 7.5 Ehrhard interpolation and Gaussian isoperimetry

For a compact convex body $A$ in dimension $n>0$ and closed unit ball $D$, compare the bound in §7.4 with Ehrhard interpolation by proving
the enlargement limit directly from the latter. Write $\Phi,\phi$ for the standard normal
distribution function and density. For $r>0$ apply the convex-set Ehrhard inequality to
$(1-t)A+t(r/t)D$, $0<t<1$. Prove $t\Phi^{-1}(\gamma((r/t)D))\to r$ by matching the
logarithmic Gaussian tail rates of a half-line and the complement of a ball. Pass to the limit
using Hausdorff convergence and null boundaries. Obtain
$\gamma(A+rD)\ge\Phi(\Phi^{-1}(\gamma(A))+r)$ and hence the lower right Gaussian
Minkowski content bound $\phi(\Phi^{-1}(\gamma(A)))$. Identify these with the convex-body
cases of the Gaussian isoperimetric bounds. For the same interpolation show explicitly why
§7.4 alone yields only $\gamma(A+rD)\ge\gamma(A)$ in the limit.

*Needs:* §7.4; GaussianIsoperimetryAndClusters §§1.1–1.2, §§8.1–8.2, §9.5; Mathlib convex sets and Gaussian integration.

## Layer 8: regularization and stability

### 8.1 Gaussian smoothing and localization

For positive weights, fix target precisions $G_j>0$ and a source form $Q\ge0$. In this section write
$g_A(y)=\sqrt{\det A}\,e^{-\pi\langle Ay,y\rangle}$. Prove

$$
\sup_{\mu_j}\int_H e^{-\pi\langle Qx,x\rangle}
\prod_j(g_{G_j}*\mu_j)(B_jx)^{p_j}\,dx
=\sup_{0<A_j\le G_j}
\left(\frac{\prod_j(\det A_j)^{p_j}}{\det(Q+\sum_j p_j B_j^*A_j B_j)}\right)^{1/2},
$$

where the measures are Borel probabilities and a singular denominator gives infinity. Prove the
Gaussian lower bound by adding covariances, allowing singular Gaussian measures. For $Q>0$ obtain
a maximizing tuple by compactness, extending the quotient by zero at singular target forms.
With $M=Q+\sum_j p_jB_j^*A_j B_j$, prove the first-order conditions
$S_j=A_j^{-1}-B_j M^{-1}B_j^*\ge0$ and $S_j(G_j-A_j)=0$.

For compactly supported mixing measures, evolve each smoothed input by the law of
$e^{-t}Y_j+\sqrt{1-e^{-2t}}Z_j$ with independent $Z_j$ of density $g_{A_j}$ and $Y_j$ of the
initial density. Divide the evolving density by $g_{A_j}$ and write $u_j$ for its logarithm.
Prove $D^2u_j\ge2\pi(A_j-G_j)$ by differentiating the Gaussian mixture. Integrate by parts
against $g_M$ to show the localized integral is nondecreasing. The Hessian terms have sign
$\operatorname{tr}(S_jD^2u_j)\ge0$ and the gradient terms use
$\|\sum_jp_j B_j^*v_j\|_{M^{-1}}^2\le\sum_jp_j\|v_j\|_{A_j^{-1}}^2$,
where $\|v\|_D^2=\langle Dv,v\rangle$. Justify differentiation and the Gaussian limit by
Gaussian decay, exhaust the mixing measures by compact restrictions and let $Q+\varepsilon I$
decrease to $Q$. Recover the unrestricted constant at $Q=0$ as $G_j=tI$ tend to infinity.
[Bez–Nakamura, Theorem 2.3](https://arxiv.org/abs/2110.02841)

*Needs:* §§1.1–1.2; §§2.2–2.3; Mathlib Gaussian convolution, differentiation under the integral and monotone convergence.

### 8.2 Effective bounds

Fix $n>0$, positive weights and positive target dimensions. For $\alpha\ge0$, let $r_\alpha(B|V)$ count, with
multiplicity, the singular values of the restriction strictly greater than $\alpha$. Prove $r_0(B|V)=\dim BV$,
invariance under isometries, monotonicity in the threshold, and the min–max characterization by the largest
dimension of a subspace on which $\|Bv\|>\alpha\|v\|$ for each nonzero $v$. Show that composing with the projection onto $V$
adds only zero singular values. Assuming dimension balance and
thresholds $\alpha_j>0$ with $\sum_j p_j r_{\alpha_j}(B_j|V)\ge\dim V$ on every $V$, prove

$$
\mathrm{BL}(B,p)\le n^{n/2}\prod_j p_j^{-p_j n_j/2}\alpha_j^{-p_j n_j}.
$$

For a nonempty family, $0<\alpha\le1$ and any $V$, prove that $\mathrm{BL}(B,p)$ is at least
$[(1+\max_j\|B_j\|)^2\sum_jp_j]^{-n/2}\alpha^{\sum_j p_j r_\alpha(B_j|V)-\dim V}$.

For the upper bound, scale the thresholds to one. In an eigenbasis of $M$ ordered by decreasing eigenvalue,
scan backward, retaining an image vector when its distance from the already selected span is at least
$1/\sqrt n$. Prove the Gram determinant bound and weighted tail-count inequalities of Bénard–He §3.2, then
telescope the ordered eigenvalue products in the Gaussian quotient.

For the lower bound set $A_j^{1/2}$ equal to $\alpha I$ on the left singular subspace of $B_j|V$ above
threshold and $I$ on its orthogonal complement. Bound the denominator in a source basis adapted to $V$.

Show that a feasible datum admits positive thresholds by compactness of the fixed-dimensional Grassmannians
and openness of strict singular-value bounds. Nearby maps satisfy the same inequalities after a small decrease
in thresholds. Deduce local boundedness at fixed weights.

[Bénard–He, Theorems 1.1–1.2 and Appendix A](https://arxiv.org/abs/2511.11091)

*Needs:* §1.2; §§2.1–2.3; Tau Ceti `Euclidean.isCompact_grassmannian`; Mathlib
`LinearMap.singularValues`.

### 8.3 Uniform Gaussian near-maximizers

Fix dimensions and weights and a finite datum $L^0$. Construct a neighborhood, $N>0$ and $0<\delta_0<1$ such
that for every $L$ in the neighborhood and $0<\delta<\delta_0$, some tuple of forms with
$\|A_j\|,\|A_j^{-1}\|\le\delta^{-N}$ has Gaussian quotient at least $(1-\delta)\mathrm{BL}(L,p)$.

Diagonalize the target forms. Expand the reciprocal squared quotient by Cauchy–Binet. Bound its coefficients
uniformly over the nearby maps and target orthonormal eigenbases, and express the optimization in the log
eigenvalues as minimization of a finite sum $\sum_i d_i e^{\langle u_i,y\rangle}$ with $d_i\ge0$ and fixed
slopes. Prove the truncation lemma bounding the increase of its infimum on $\|y\|\le N\log(1/\delta)$ by
$\delta\max_i d_i$, with constants depending only on the finite nonempty list of slopes. Include the reduction
across faces of the convex hull of slopes when coefficients vanish. Use this estimate, §8.2 and continuity of
$G$ on compact subsets of the positive cone to derive continuity of the sharp constant at every finite datum.
[Bennett–Bez–Buschenhenke–Cowling–Flock, Theorems 1.3, 1.5 and Corollary 1.4](https://arxiv.org/abs/1811.11052)

*Needs:* §1.2; §2.3; §8.2; Mathlib finite-dimensional convexity.

## Layer 9: operator scaling and capacity

### 9.1 Kraus maps, capacity and normalization

For a finite tuple of real $b\times a$ matrices $K_i$, $a,b>0$, set $T(X)=\sum_iK_iXK_i^*$ and
$T^*(Y)=\sum_iK_i^*YK_i$. Use the trace pairing. The identities, positivity and composition laws for these
maps extend to complex matrices with conjugate transpose. State the real theory on real symmetric matrices and
real subspaces. Show that complexifying the real action gives `Matrix.krausTraceDual` on real inputs
embedded in the complex matrices. For an abstract completely positive map, obtain the tuple by the
finite-dimensional Kraus representation. Set

$$
\operatorname{cap}(T)=\inf_{X>0}
\frac{\det((b/a)T(X))}{(\det X)^{b/a}}.
$$

Use ordinary nonnegative real infima (the test $I$ is always available). By homogeneity restrict to
$\det X=1$. Scaling sends $K_i$ to $LK_iR$ for invertible $L,R$. Prove the capacity multiplier
$|\det L|^2|\det R|^{2b/a}$. The normalized marginal conditions are $Q=(b/a)T(I_a)=I_b$ and $P=T^*(I_b)=I_a$.
Prove that a map satisfying both has capacity one (`operatorCapacity_eq_one_of_normalized`). In eigenbases $(u_j)$ of $X$ and $(v_i)$ of $T(X)$, the
numbers $(b/a)\sum_k |\langle v_i,K_k u_j\rangle|^2$ have row sums one and column sums $b/a$. Apply scalar log
concavity row by row and test at the identity.

*Needs:* CStarAlgebras §4.3; Tau Ceti `Matrix.krausTraceDual` and `TauCeti.krausMapLinearMap`; Mathlib
positive matrices, determinants and trace.

### 9.2 Positive capacity and alternating normalization

For $V\le\mathbb R^a$ let $T[V]=\sum_i K_iV$. Prove $\operatorname{rank}T(P_V)=\dim T[V]$ for the orthogonal
projection $P_V$. Prove positive capacity is equivalent to $\dim T[V]\ge(b/a)\dim V$ for every $V$. Necessity
follows by testing $tP_V+I-P_V$ as $t\to\infty$.

For sufficiency diagonalize a positive test and order its eigenvalues. In Cauchy–Binet, greedily select
independent columns from successive groups $(K_i u_j)_i$ for an orthonormal eigenbasis $(u_j)$. The prefix
dimension inequalities give a selected eigenvalue monomial at least $(\det X)^{b/a}$. The largest absolute
minor among selections satisfying the prefix bounds has a positive minimum over orthonormal bases by
compactness. Prove the dual rank test for $T^*$ by passage to orthogonal complements.

For positive capacity both marginals are invertible. Alternate left normalization $K_i\gets Q^{-1/2}K_i$ with
right normalization $K_i\gets K_iP^{-1/2}$, recomputing the relevant marginal each time. Prove the squared
Frobenius defect $\|Q-I_b\|_F^2+\|P-I_a\|_F^2$ tends to zero. Once one marginal is normalized, the other has
the trace of its identity. The next step increases log capacity by $-\log\det Q$ or $-(b/a)\log\det P$, and
normalized capacity is bounded above by one. For a trace-$m$ positive $m\times m$ marginal $Z$, prove
$-\log\det Z\ge\|Z-I\|_F^2/(2m)$ from the scalar log inequality on $(0,m]$. Writing $D_k$ for the squared
defect after normalization $k$, deduce
$\sum_{k\ge1}D_k\le \log(1/\operatorname{cap}(T_1))/\min(1/(2b),b/(2a^2))$. This gives convergence and an
iteration bound for reaching a prescribed positive tolerance.

Conversely, test both marginal identities on $V$ and $T[V]$, bounding the errors uniformly by the defect
and dimensions. An arbitrarily small defect in the scaling orbit then forces the rank inequalities. Deduce approximate
scalability iff positive capacity.

Prove that exact scalability is equivalent to a **positive** capacity attained by a positive definite test.
Differentiate the determinant ratio at that test to construct the two scaling matrices.
[Gurvits](https://arxiv.org/abs/quant-ph/0303055) ·
[Garg–Gurvits–Oliveira–Wigderson, §§2–3](https://arxiv.org/abs/1607.06711)

*Needs:* §1.2; §9.1; Mathlib spectral theorem and compactness of the orthogonal group.

### 9.3 From rational Brascamp–Lieb data to capacity

Take $p_j=c_j/q>0$ with positive integers $c_j,q$, $n>0$ and $\sum c_j n_j=qn$. Form
$W=\bigoplus_{j,1\le k\le c_j}H_j$. For the inclusion $\iota_{jk}$ of a copy let $A_{jk}=\iota_{jk}B_j$. Use
the map **from matrices on $W$ to matrices on $H$** with Kraus matrices $A_{jk}^*$. Then $b/a=1/q$. Show

$$
\operatorname{cap}(T)=
\inf_{Y_j>0}\frac{\det(\sum_jp_j B_j^*Y_j B_j)}{\prod_j(\det Y_j)^{p_j}}
=\mathrm{BL}(B,p)^{-2},
$$

where the right-hand side is zero for infinite BL. The numerator only sees diagonal blocks of the test on $W$.
Apply the block Hadamard determinant inequality to remove off-diagonal blocks and concavity of log determinant
to average copies of a target block. Equal-block diagonal tests give the opposite bound. On the orthogonal
projection onto $V\le H$, the matrix $T^*(P_V)$ has rank $\sum_j c_j\dim B_j V$. Deduce the rational
feasibility test, including independence of the common denominator.

At a positive attained minimum, the same block reduction gives minimizing target precisions and hence the
geometric normalization in §2.3. Conversely a Gaussian optimizer supplies a positive definite repeated-block
minimizer. Thus exact scaling of this tuple detects Gaussian attainment.

For the three Young maps on the plane with weights $2/3$, the determinant ratio is
$4(uv+uw+vw)/(9(uvw)^{2/3})$ for scalar precisions $u,v,w>0$. Its infimum is $4/3$, giving
$\mathrm{BL}=\sqrt{3}/2$.
[Garg–Gurvits–Oliveira–Wigderson, Construction 4.2, Lemma 4.4 and Corollary 4.5](https://arxiv.org/abs/1607.06711)

*Needs:* §1.2; §§2.3–2.4; §§9.1–9.2; Tau Ceti `Matrix.exists_sinkhorn_scaling` and
`Matrix.exists_sinkhorn_scaling_iff`.

**Checks.** On diagonal matrices, Kraus matrices $\sqrt{m_{ij}}E_{ij}$ give multiplication of the diagonal by
a nonnegative matrix $m$. For a square $m$, diagonal left and right normalization recovers ordinary Sinkhorn
scaling. For $T(X)=\operatorname{diag}(x_{11}+x_{22},x_{22})$, the ratio is strictly greater than one at every
positive definite $X$, but tends to one on $\operatorname{diag}(t,1)$ as $t\to\infty$. This map is
approximately scalable and has no exact scaling.
[Optimal transport, §§13.8–13.9](../OptimalTransport/README.md)

### 9.4 Geometric programming for operator capacity

For the real maps of §9.1, with the operator norm induced by matrix operator norms, prove

$$
\operatorname{cap}(T)=\inf_{U\in O(a),\ y\in\mathbb R^a}
\sum_{k\in\mathbb N^a,\ \sum k_i=b} d_k(T,U)
 e^{\langle k-(b/a)\mathbf1,y\rangle}.
$$

Take $d_k$ as the coefficient of $z^k$ in
$\det((b/a)T(U\operatorname{diag}(z)U^*))$. Prove nonnegativity by weighted Cauchy–Binet,
and bound each coefficient by the sum at $z=\mathbf1$. Establish convexity in $y$ for fixed $U$.
Use the finite-slope truncation in §8.3 to find $X>0$ with
$\max(\|X\|,\|X^{-1}\|)\le\delta^{-N}$ and capacity quotient at most
$\operatorname{cap}(T)+C\|T\|^b\delta$ for $0<\delta<\delta_0$, with constants depending
only on $a,b$. Include zero capacity. On bounded sets estimate the change of the quotient at such
a test by $C'\delta^{-2Nb}\|T-T'\|$ using determinant multilinearity. Optimize $\delta$ and
exchange the maps to obtain Hölder continuity with exponent $1/(1+2Nb)$. Transfer this to
$\mathrm{BL}^{-2}$ for fixed balanced positive rational weights, including infinite BL.
[Bez–Gauvan–Tsuji, Proposition 3.1 and Theorems 3.3–3.4](https://arxiv.org/abs/2508.02118)

*Needs:* §1.2; §8.3; §9.1; §9.3; Mathlib spectral theorem and determinant multilinearity.

## Layer 10: nonlinear inequalities

### 10.1 Nonlinear local inequality

Let $b_j$ be $C^2$ on a neighborhood of $x_0\in H$, with $L_j=Db_j(x_0)$ onto and $C=\mathrm{BL}(L,p)<\infty$.
For each $\varepsilon>0$ prove there is a ball $U$ about $x_0$, common to **all** Borel inputs of finite mass,
such that

$$
\int_U\prod_j f_j(b_j(x))^{p_j}\,dx
\le (1+\varepsilon)C\prod_j\left(\int f_j\right)^{p_j}.
$$

Build the following intermediate estimates on a relatively compact ball where all derivatives are surjective
and the constants in §8.3 apply.

1. For a ball of radius $\delta$ centered at $u$, define the best local constant on inputs satisfying
   $f_j(z)\le\kappa f_j(w)$ whenever $z\in b_j(\overline B(u,2\delta))$ and $\|z-w\|\le\mu$, with $w$ anywhere
   in the target. Taylor expansion with quadratic remainder and linear BL give the base bound
   $\kappa^{\sum p_j}\mathrm{BL}(Db(u),p)$ when $\delta^{a+\beta}\le\mu$, with $1<a<2$ and $0<\beta<2-a$ as in
   §6 of the source.
2. On the complementary scales, use normalized Gaussian near-maximizers from §8.3. Prove the Gaussian tail,
   Taylor-translation and local-variation estimates of Lemmas 6.5–6.7. Prove Proposition 6.4 with child radius
   $\delta^a$, centers within $2\delta$ of $u$, variation factor $\kappa e^{\delta^\sigma}$ and multiplicative
   loss $1+\delta^\sigma$, for $\sigma>0$ chosen as in equations (6.2)–(6.3).
3. Sum the losses on $\delta,\delta^a,\delta^{a^2},\ldots$, controlling the total motion of the centers. Use
   continuity from §8.3, Poisson smoothing and Fatou to remove the variation assumption. Use submersion charts
   and Fubini to pull back the exceptional null sets in almost-everywhere convergence. For the opposite bound
   on the best constant of every sufficiently small ball, blow up continuous compactly supported tests at
   $b_j(x_0)$, rescale the source, and use dimension balance and Fatou. Thus the local best constants converge
   to $C$ as the radius tends to zero.
   [Bennett–Bez–Buschenhenke–Cowling–Flock, Theorem 1.1 and §6](https://arxiv.org/abs/1811.11052)

*Needs:* §1.1; §2.3; §8.3; Mathlib Taylor estimates, the inverse function theorem and Fatou.

**Check.** For $b(x)=x-x^3$ near zero on the line with weight one, $Db(0)=1$. On every sufficiently small ball
about zero the inverse Jacobian exceeds one away from the origin. A test supported in the corresponding image
interval detects the loss, even though the limiting constant equals one.

### 10.2 Local adjoints of nonlinear maps

Under §10.1 with positive weights take $0<s<1$ and $\theta_j,s_j$ as in §3.2.
For each $\varepsilon>0$ find a ball $U$ around $x_0$ such that every nonnegative measurable function $u$
supported in $U$ satisfies

$$
\|u\|_s\le (1+\varepsilon)C^{1/s-1}
\prod_j\|(b_j)_*u\|_{s_j}^{\theta_j}.
$$

Construct the marginals of §3.2 first for integrable inputs using the null-preimage property on
submersion charts, then pass to increasing truncations. Prove the
adjoint argument of §3.2 for measurable maps with absolutely continuous image laws and a
forward bound on $U$ of constant $D$, giving coefficient $D^{1/s-1}$. Choose the forward loss
in §10.1 so that its $(1/s-1)$ power is $1+\varepsilon$.
[Bennett–Tao, Theorem 9.1 and Corollary 9.2](https://arxiv.org/abs/2306.16558)

*Needs:* §3.2; §10.1; Mathlib Radon–Nikodym derivatives and Hölder.

## Layer 11: Kakeya estimates

### 11.1 Parallel planes

Assume $\mathrm{BL}(B,p)<\infty$. Write $V_j=\ker B_j$ and let $P_j:H\to V_j^\perp$ be orthogonal
projection. Write $T_r(A)=\{x:\operatorname{dist}(x,A)\le r\}$ for the
radius-$r$ neighborhood of an affine plane. Use finite indexed families, so coincident planes count with
multiplicity. For each $r>0$ and finite families $\mathcal A_j$ of planes parallel to
$V_j$, prove

$$
\int_H \prod_j\left(\sum_{A\in\mathcal A_j}\mathbf 1_{T_r(A)}(x)\right)^{p_j}\,dx
\le D r^n\prod_j |\mathcal A_j|^{p_j}.
$$

Here $D=\mathrm{BL}(P,p)\prod_j |B_{V_j^\perp}(0,1)|^{p_j}$.
Factor $B_j$ through $P_j$ by a target
isomorphism to see that this is finite. Apply §1.1 to sums of indicators of transverse balls and use
$r^{\sum p_j n_j}=r^n$.

*Needs:* §1.1; §2.1; Mathlib orthogonal projections and volume of balls.

### 11.2 Perturbed directions

Given $\mathrm{BL}(B,p)<\infty$ with positive weights in positive source dimension, there exist $\eta>0$ and $D<\infty$
depending only on the datum such that for every $r>0$ and finite families $\mathcal A_j$ of affine planes with
$\dim A=\dim V_j$ and $\|P_{\operatorname{dir} A}-P_{V_j}\|<\eta$,
the estimate of §11.1 holds with this $D$.

In the direction-distance test $P_V$ denotes orthogonal projection **onto** $V$. The bound is uniform in the
translations, family sizes and lengths of the portions of plane being counted. In particular tubes pointing
near the $n$ coordinate axes in $\mathbb R^n$, with $n\ge2$ and all powers $1/(n-1)$, satisfy the endpoint
multilinear Kakeya inequality. Indeed, the projections onto the coordinate hyperplanes with these
weights are geometric, so their constant is one by §2.2.

For a proof by polynomial visibility, build the following specializations of Zhang’s lemmas. They are targets
of this layer.

- Reduce by dilation to $r=1$ and partition space into unit lattice cubes. For the regular part of a
  polynomial zero set in a cube, integrate the absolute normal component in each direction to obtain the
  directional area. Average the directional areas over nearby polynomials as in Zhang §2. Define visibility by
  the reciprocal volume of vectors in the unit ball with averaged directional area at most one. For prescribed nonnegative integer masses $m_Q$ on finitely many unit cubes,
  prove that the visibility on each $Q$ is at least $m_Q$ for some common polynomial of degree at most $C_n(1+\sum_Q m_Q)^{1/n}$. Build the
  polynomial bisection and covering argument from Borsuk–Ulam. Truncate first to a finite box. Add coordinate
  hyperplanes spaced through the box as in Zhang §6 to make the mollified directional area at least one in
  every unit direction on the retained cubes. Account for their degree before passing to the whole space.
- Prove the wedge-product estimates from visibility and the intersection bound of §5 for affine planes and
  polynomial hypersurfaces. Supply the Jacobian of the translated-intersection map and the Bézout bound for
  isolated transverse intersections on slices (product of degrees). These steps supply the integrated
  directional estimates in §7 and the cube summation of §8 for finite unions of planes counted with
  multiplicity.
- For rational powers, repeat each target according to its numerator and prove invariance of the linear
  constant by Hölder and repeated identical tests. For equal powers $1/q$, sum over tuples of plane labels and
  integrate over their portions in a fixed dilation (depending only on dimension) of a cube $Q$ with their intrinsic volumes.
  Weight each tuple by the inverse $q$-th power of the BL constant of its normal projections (weight zero at
  infinity). For this quantity $G(Q)$ prove $\sum_Q G(Q)^{1/q}\lesssim\prod_j |\mathcal A_j|^{1/q}$ as in
  Zhang (8.5)–(8.6). Deduce the unweighted estimate, using §8.2 for uniformity of the constants of the repeated
  tuple under independent perturbations. For real powers, express the weight vector as a convex combination of
  rational feasible vectors in its face of the polytope from §2.1, delete their zero coordinates, take a common
  direction neighborhood and interpolate by Hölder. Handle point planes by the same intersection count (a
  point has degree one), and discard full-space directions by removing zero-dimensional targets with their
  multiplicity factors.
  [Zhang, §§2–8 and the endpoint perturbed Brascamp–Lieb theorem](https://arxiv.org/abs/1510.09132) ·
  [Zorin-Kranich, Theorems 1.3 and 2.1, affine-family formulation](https://arxiv.org/abs/1807.09604)

*Needs:* §§2.1–2.2; §8.2; §11.1; TopologicalCombinatorics §4.1; GeometricMeasureTheory §2.3; Tau Ceti `Euclidean.grassmannian`;
Mathlib exterior powers and polynomials.

## Layer 12: examples and special cases

### 12.1 Rank-one data and the vector matroid

Let $B_jx=\langle v_j,x\rangle$ with $v_j\ne0$ in a positive-dimensional space $H$. A nonspanning
family fails the dimension test of §2.1 on its common kernel. For a spanning family, identify the
feasible polytope of §2.1 with the base polytope of the vector matroid. For each index set $S$, test
the orthogonal complement of $\operatorname{span}\{v_j:j\in S\}$ to obtain
$\sum_{j\in S}p_j\le\dim\operatorname{span}\{v_j:j\in S\}$. Conversely, for a subspace $V$ take
$S=\{j:v_j\in V^\perp\}$ and use $\sum_j p_j=\dim H$ to recover its dimension inequality.

Apply the greedy support-function formula of *Matroid optimization* §4.3 to this rank function.
Its greedy differences are basis indicators, so the feasible weights are precisely their convex hull.
For scalar precisions $a_i>0$, specialize weighted Cauchy–Binet from §1.2 in orthonormal coordinates
to obtain $\det M=\sum_I |\det(v_i)_{i\in I}|^2\prod_{i\in I}p_i a_i$, summing over bases $I$.
[Barthe, rank-one case](https://arxiv.org/abs/math/9705210)

*Needs:* §1.2; §2.1; Tau Ceti `TauCeti.isGreatest_image_basePolytope`; Mathlib orthogonal complements.

**Check.** If two of three nonzero vectors in the plane are parallel and the third is transverse,
feasibility forces the parallel pair's weights to sum to one and the third weight to equal one.

### 12.2 Hölder, Loomis–Whitney and sharp Young convolution

Repeated identity maps with weights summing to one give generalized Hölder. For $n\ge2$, take the $n$
coordinate-deletion maps on $\mathbb R^n$ with weights $1/(n-1)$. They are geometric. Deduce both the
functional Loomis–Whitney inequality and $|K|^{n-1}\le\prod_j |B_j K|$ for compact $K$, with equality on
rectangular boxes.

For $H=\mathbb R^k\oplus\mathbb R^k$ and maps $x,y,x+y$, take $0<p_i\le1$ with $\sum_{i=1}^3p_i=2$. Prove that
the sharp trilinear constant is

$$
\left(\prod_{i=1}^3 (1-p_i)^{1-p_i}/p_i^{p_i}\right)^{k/2}.
$$

Obtain the interior value from the Gaussian equations with $A_i=[p_i(1-p_i)]^{-1}I$, then prove the boundary
case by Hölder and approximate identities.

Prove the norm formula by testing against truncated powers for interior exponents, the constant one
for the $L^1$ norm and normalized indicators of finite-measure level subsets for $L^\infty$.
By dualizing the third slot, obtain the sharp convolution bound for $1\le r,s,t\le\infty$ with
$1/r+1/s=1+1/t$, where $(p_1,p_2,p_3)=(1/r,1/s,1/t')$ and $t'$ is conjugate to $t$. Thus $t=\infty$ gives
$p_3=1$. At an omitted slot use the essential supremum in the norm inequality and approximate that bound by
constant or indicator tests to check sharpness.
[BCCT, Examples 1.3–1.6 and 3.8](https://arxiv.org/abs/math/0505065)

*Needs:* §§1.1–1.2; §§2.2–2.3; Mathlib Hölder, convolution and monotone convergence.

**Check.** In the perturbed Loomis–Whitney triple $(y,z),(x,z),(x,\lambda y)$ on $\mathbb R^3$, with weights $1/2$,
the exact constant is
$\lambda^{-1/2}$ for $\lambda>0$, by the target change of variables in §1.1 applied to coordinate deletion.

## Scope and ownership

The objects here are Euclidean multilinear integral inequalities, their linear marginals, and operator
capacity for the rational reduction. The inverse and forward–reverse applications here concern
products of inputs, couplings and sharp constants. The general Euclidean perimeter inequality
and its rigidity belong to [Isoperimetry](../Isoperimetry/README.md). Layer 7 identifies
the convex-body consequences of the integral inequalities and compares Gaussian interpolations. The endpoint in Layer 11 concerns integrals over neighborhoods of affine
planes. Dimension and measure theorems for individual planar Kakeya sets belong to *Projections, slices and
Kakeya sets in the plane*. *Markov diffusion operators*, Layer 11 supplies the inverse-Hessian variance bound for a convex
Gibbs potential. Its applications to log-concave measures and isotropic convex bodies are covered in
[Log-concave functional inequalities](../LogConcaveFunctionalInequalities/README.md) and
[Isotropic convex bodies](../IsotropicConvexBodies/README.md). Matrix entropy and data processing for quantum channels belong to *Trace
inequalities and quantum entropy*. [Planar Kakeya](../ProjectionsSlicesAndKakeya/README.md) ·
[Gibbs variance inequality](../MarkovDiffusionOperators/README.md) ·
[Quantum entropy](../TraceInequalitiesAndQuantumEntropy/README.md)

### Prior Lean formalizations

Yihan’s geometric library gives the measurable
inequality for geometric data as `GeometricBrascampLieb.Datum.lintegral_prod_le`. Compare it with §2.2 by
forgetting the geometric proof fields, taking unit masses and testing Gaussians for the sharp lower bound.
Project Numina’s `BrascampLieb.upperBound` estimates a **localized, regularized Gaussian** constant under
metric rank hypotheses. To use that result for §8.2, identify its Gaussian quotient with §1.2 with a source
localization and target precision ceilings, then remove the cutoffs by Bénard–He §5.1. The mathematical
targets above can be implemented independently. Coordinate with the authors before integrating existing code.
[Geometric Brascamp–Lieb in Lean](https://github.com/hanyi162013-Yihan/geometric-brascamp-lieb) ·
[Numina’s theorem](https://github.com/project-numina/BrascampLieb/blob/main/BrascampLieb/Code/MainTheorems.lean)
· [Bénard–He](https://arxiv.org/abs/2511.11091)

Google DeepMind’s *formal-papers* contains the following proofs in PaperLib.

- **§9.3.** [Gaussian equality at weights $2/3$](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/MeasureTheory/Integral/SharpYoung/OneDim.lean#L1013-L1019)
  realizes the value $\sqrt{3}/2$ in the three-map example. For the diagonal comparison,
  [symmetric Sinkhorn scaling](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/LinearAlgebra/Matrix/SymmetricSinkhorn.lean#L187-L192)
  uses the same positive diagonal factor on both sides of a symmetric entrywise positive matrix.
- **§§11.1–11.2.** [The affine tube bound](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/Analysis/NonlinearKineticDecoupling/SepC2/LoomisWhitney.lean#L697-L710)
  allows weighted families of parallel lines with one independent direction per family and a
  determinant lower bound. [The perturbed tube bound](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/Analysis/NonlinearKineticDecoupling/MultilinearKakeya.lean#L1353-L1366)
  allows directions varying within each family under uniform transversality. On a ball of radius
  $rS$ it incurs a factor $S^\varepsilon$ for $S\ge1$. Section 11.2 requires a global estimate
  independent of $S$ and also covers higher-dimensional planes.
- **§12.2.** [Functional Loomis–Whitney](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/Analysis/NonlinearKineticDecoupling/SepC2/LoomisWhitney.lean#L259-L265)
  uses coordinate deletion in dimension $d+2$, so its power $1/(d+1)$ is $1/(n-1)$ here.
  [The one-dimensional trilinear bound](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/MeasureTheory/Integral/SharpYoung/OneDim.lean#L806-L812)
  uses the same three weights in $(0,1)$.
  [Young’s convolution bound](https://github.com/google-deepmind/formal-papers/blob/829bf655c57354b315b04986a4be2a6d4e7388a4/PaperLib/MeasureTheory/Integral/SharpYoung/Tensor.lean#L321-L330)
  holds for measurable nonnegative inputs on any finite-dimensional real normed space with additive
  Haar measure. Its exponents $(p,q,r,r')$ correspond to $(r,s,t,t')$ here. The proof covers finite
  exponents strictly above one. The endpoint arguments and proof of optimality for all weights remain
  part of §12.2.

## Exact supplier contracts

### From Mathlib

- In Layers 1–4 and 12 use `EuclideanSpace`, `ContinuousLinearMap.adjoint`, `Submodule.map`, `Module.finrank`,
  canonical `volume`, `lintegral`, the product integral and `ENNReal.rpow`. Transport coordinate formulas with
  `OrthonormalBasis.measurePreserving_repr`. The real one-variable `integral_gaussian` supplies the scalar
  integral in §1.2. The grid-lines lemma for coordinate fibers in the Sobolev inequality file gives a
  comparison case for §12.2.
  [Euclidean volume](https://leanprover-community.github.io/mathlib4_docs/Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.html)
  ·
  [Grid-lines lemma](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/FunctionalSpaces/SobolevInequality.html)
- Layers 2, 8 and 9 use positive definite matrices, the Hermitian spectral theorem, determinants, orthogonal
  projections and the existing finite-dimensional `LinearMap.singularValues`. Restrict this map to $V$ before
  taking the threshold count. `LinearMap.card_support_singularValues` supplies the zero-threshold formula. The
  discussion of approximation numbers for normed spaces also records the connection to finite-dimensional
  singular values.
  [Singular values](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/InnerProductSpace/SingularValues.html)
  · [Mathlib PR 32126](https://github.com/leanprover-community/mathlib4/pull/32126) ·
  [Lean Zulip, singular value decomposition](https://leanprover.zulipchat.com/#narrow/channel/217875-Is-there-code-for-X.3F/topic/Singular.20Value.20Decomposition/with/558914024)
- Layer 10 uses `fderiv`, `ContDiffOn` and the inverse function theorem in finite dimensions. The Gaussian tail
  and local-constant estimates with anisotropic precisions are the targets of §8.3 and §10.1. Layer 11 uses the
  polynomial coefficient space, exterior powers, Hausdorff measure and the Euclidean change-of-variables
  theorem for its area and intersection lemmas.
- Layers 5–8 use conditional expectation, characteristic functions, the scalar central limit
  theorem applied to linear functionals, convex gauges, layer cake, determinant multilinearity,
  Plancherel and Fourier inversion. Prove the vector convergence steps by characteristic functions.

### From Tau Ceti

- **Heat flow (§2.2).** Apply `TauCeti.Probability.hasDerivAt_smoothedDensity_path` to the input
  measure in orthonormal coordinates. With $c(t)=1$ and $s(t)=\sqrt{2t}$ for $t>0$, the drift vanishes
  and $ss'=1$. The product monotonicity and the two time limits belong to §2.2.
  [Score-based diffusion, §1.2](../ScoreBasedDiffusion/README.md)
- **Marginals (§3.1).** Specialize
  `MeasureTheory.lintegral_normDet_adjoint_fderiv_mul_eq_lintegral_setLIntegral_fiber` to the surjection
  on the whole space and identify its constant Jacobian with $\sqrt{\det(BB^*)}$. Use
  `TauCeti.differentialEntropy` on the image measure, `TauCeti.differentialEntropy_eq_neg_boltzmannEntropy`
  and the density formula for integrable $u\log u$. Use `TauCeti.differentialEntropy_multivariateGaussian`
  for positive definite covariance matrices.
  [Differential entropy, §§1.1 and 1.3](../DifferentialEntropyAndEntropyPower/README.md)
- **Reverse and matrix examples (§4.1 and §9.3).** Compare the two-identity case with
  `TauCeti.hasPrekopaLeindler_volume`. For diagonal scaling use `Matrix.exists_sinkhorn_scaling`
  for positive kernels and `Matrix.exists_sinkhorn_scaling_iff` for nonnegative kernels under the
  marginal and support hypotheses of OptimalTransport §13.8.
  [Isoperimetry, Layer 1](../Isoperimetry/README.md) · [Optimal transport, §13.8](../OptimalTransport/README.md)
- **Block duality (§4.2).** Use `TauCeti.fenchelRockafellar_of_continuousAt` on the finite-dimensional
  spaces of symmetric matrices. Identify the dual by trace pairing, compute the conjugate of negative
  log determinant, and verify continuity at a positive definite feasible point.
  [Convex analysis and duality, §5.1](../ConvexAnalysisAndDuality/README.md)
- **Parallel volume (§7.2).** Use `TauCeti.volume_rpow_add_volume_rpow_le` for the additive
  normalization and `Convex.hasDerivWithinAt_measureReal_add_smul_closedBall` for the derivative
  on compact convex bodies with interior. [Isoperimetry](../Isoperimetry/README.md)
- **Directions (§8.2 and §11.2).** Use `Euclidean.grassmannian ℝ H k` and
  `Euclidean.isCompact_grassmannian`. The operator norm distance of the two star projections is the
  metric in the direction test. Compare singular values on varying subspaces via $B_j P_V$ on $H$,
  whose extra singular values are zero. [Varifolds, §1.1](../Varifolds/README.md)
- **Kraus convention (§9.1).** For complex matrices the action $X\mapsto\sum_i K_iXK_i^*$ is
  `Matrix.krausTraceDual K`. Its trace adjoint on ordinary matrices is `TauCeti.krausMapLinearMap K`.
  Prove compatibility of the real formula in [Suggested.lean](Suggested.lean) with entrywise inclusion
  into the complex matrices. The real determinant infimum uses real positive definite tests.
  [Kraus maps](https://github.com/TauCetiProject/TauCeti/blob/9843f4fa61c9aac863f258e8f4542716b8e7bc39/TauCeti/Analysis/CStarAlgebra/Kraus.lean)
- **Rank-one data (§12.1).** Verify normalization and submodularity for the rank of a vector family.
  Apply `TauCeti.isGreatest_image_basePolytope` to compute the maximum of each linear functional.
  [Matroid optimization, §4.3](../MatroidOptimization/README.md)

### From OptimalTransport

Use §5.5 for the quadratic transport map and §6.10 for its differentiability and invertibility on balls
with positive Hölder densities in §4.1. [Optimal transport](../OptimalTransport/README.md)

In §6.3 use [Optimal transport](../OptimalTransport/README.md) §§0.4–0.5 for gluing and
multimarginal couplings and §3.4 for convergence in $W_2$. Apply
`TauCeti.exists_cost_eq_finiteMultiDualValue` to the negative quadratic cost on finite grids.
The passage to continuous marginals and the conditional selection for quadratic maximization
belong to §6.3.

### From StochasticCalculus

For §4.2 take independent copies of `TauCeti.wienerMeasure` and use §§1.3–1.4 for filtered Brownian
laws and transformations. Apply a covariance square root to form the coupled process.
[Stochastic calculus](../StochasticCalculus/README.md)

### From SemimartingaleIntegration

Use the continuous finite-dimensional case of §9.2 for the space-time Itô formula with an adapted drift.
The variational formula and the energy comparison for coupled drifts belong to §4.2.
[Semimartingale integration](../SemimartingaleIntegration/README.md)

### From DifferentialEntropyAndEntropyPower

In §5.1 use §§1.2–1.3 for affine entropy changes and the Gaussian maximum, and §§2.1–2.3 for
the score, de Bruijn’s identity and the two heat-flow limits. Identify the two-input formulas
with §§4.1–4.2 on finite-entropy inputs. In §5.2 iterate §3.2 on smoothed normalized sums.
The [entropy roadmap](../DifferentialEntropyAndEntropyPower/README.md) owns the general
extended-real entropy power inequality. The product-input equality classification belongs here.

### From MeansMajorizationAndDiscreteInequalities

Use [§4.4](../MeansMajorizationAndDiscreteInequalities/README.md) for the increasing convex
function criterion of weak majorization in §7.3.

### From GaussianIsoperimetryAndClusters

Use [Gaussian isoperimetry and clusters](../GaussianIsoperimetryAndClusters/README.md) §§1.1–1.2
for the normal profile and tail estimates and §9.5 for convex-set Ehrhard interpolation. In §7.5
compare with §§8.1–8.2 for enlargement and lower Minkowski content on arbitrary sets.

### From CStarAlgebras

Use §4.3 for a finite Kraus representation when starting §9.1 with an abstract completely positive
map on complex matrix algebras. [C*-algebras](../CStarAlgebras/README.md)

### From TopologicalCombinatorics

In §11.2 use §4.1 on the sphere of polynomial coefficients for bisection.
[Borsuk–Ulam](../TopologicalCombinatorics/README.md)

### From GeometricMeasureTheory

Use §2.3 for the area formula with multiplicity on the rectifiable strata of the translated-intersection
map. Verify rectifiability by smooth charts and identify the tangential Jacobian with the wedge of normals
in §11.2. [Tangential area formula](../GeometricMeasureTheory/README.md)

## References

| Result | Primary reading |
| --- | --- |
| Finiteness, critical factorization and attainment | Bennett–Carbery–Christ–Tao, [*The Brascamp–Lieb inequalities: finiteness, structure and extremals*](https://arxiv.org/abs/math/0505065) |
| Entropy, stochastic proof and adjoints | Carlen–Cordero-Erausquin, [*Subadditivity of the entropy and its relation to Brascamp–Lieb type inequalities*](https://arxiv.org/abs/0710.0870) · Lehec, [*Short probabilistic proof of the Brascamp–Lieb and Barthe theorems*](https://arxiv.org/abs/1302.2066) · Bennett–Tao, [*Adjoint Brascamp–Lieb inequalities*](https://arxiv.org/abs/2306.16558) |
| Reverse and forward–reverse inequalities | Barthe, [*On a reverse form of the Brascamp–Lieb inequality*](https://arxiv.org/abs/math/9705210) · Courtade–Liu, [*Euclidean forward–reverse Brascamp–Lieb inequalities: finiteness, structure, and extremals*](https://arxiv.org/abs/1907.12723) |
| Independent inputs and equality (§§5.1–5.2) | Anantharam–Jog–Nair, [*Unifying the Brascamp–Lieb inequality and the entropy power inequality*](https://arxiv.org/abs/1901.06619) · Aras–Courtade–Zhang, [*Equality cases in the Anantharam–Jog–Nair inequality*](https://arxiv.org/abs/2206.11809) |
| Inverse inequalities and volume products (§§6.1–6.3) | Milman, [*Gaussian correlation via inverse Brascamp–Lieb*](https://arxiv.org/abs/2501.11018) · Courtade–Wang, [*Generalized Blaschke–Santaló-type inequalities, without symmetry restrictions*](https://arxiv.org/abs/2509.08998) |
| Projection and section volumes (§7.1) | Böröczky, [*The Brascamp–Lieb inequality in convex geometry and in the theory of algorithms*](https://arxiv.org/abs/2412.11227) |
| Gaussian interpolation (§§7.3–7.4) | Milman–Nakamura–Tsuji, [*The Gaussian conjugate Rogers–Shephard inequality*](https://arxiv.org/abs/2602.07981) · Ammari, [*Sharp Gaussian Brunn–Minkowski inequalities*](https://arxiv.org/abs/2611.22749) |
| Gaussian smoothing (§8.1) | Bez–Nakamura, [*Regularized Brascamp–Lieb inequalities*](https://arxiv.org/abs/2110.02841) |
| Effective bounds and nonlinear maps | Bénard–He, [*Effective Brascamp–Lieb inequalities*](https://arxiv.org/abs/2511.11091) · Bennett–Bez–Buschenhenke–Cowling–Flock, [*On the nonlinear Brascamp–Lieb inequality*](https://arxiv.org/abs/1811.11052) |
| Operator capacity and the rational reduction | Gurvits, [*Classical complexity and quantum entanglement*](https://arxiv.org/abs/quant-ph/0303055) · Garg–Gurvits–Oliveira–Wigderson, [*Algorithmic and optimization aspects of Brascamp–Lieb inequalities, via operator scaling*](https://arxiv.org/abs/1607.06711) |
| Capacity estimates (§9.4) | Bez–Gauvan–Tsuji, [*Operator capacity, the Brascamp–Lieb inequality and geometric programming*](https://arxiv.org/abs/2508.02118) |
| Endpoint multilinear Kakeya | Zhang, [*The endpoint perturbed Brascamp–Lieb inequalities*](https://arxiv.org/abs/1510.09132) · Zorin-Kranich, [*Kakeya–Brascamp–Lieb inequalities*](https://arxiv.org/abs/1807.09604) |
| Sharp Young inequality and Gaussian tests | Brascamp–Lieb, [*Best constants in Young’s inequality, its converse, and its generalization to more than three functions*](https://doi.org/10.1016/0001-8708%2876%2990184-5) · Lieb, [*Gaussian kernels have only Gaussian maximizers*](https://doi.org/10.1007/BF01233426) |

### Further reading by topic

**Heat-flow monotonicity (§2.2)**

- Bennett–Bez, [*Generating monotone quantities for the heat equation*](https://arxiv.org/abs/1509.01949)
- Borell, [*Diffusion equations and geometric inequalities*](https://mathscinet.ams.org/mathscinet-getitem?mr=1745333)

**Entropy duality, convolution and entropy power (§3.1 and Layer 5)**

- Madiman–Barron, [*Generalized entropy power inequalities and monotonicity properties of information*](https://doi.org/10.1109/TIT.2007.899484)
- Madiman–Ghassemi, [*Combinatorial entropy power inequalities: a preliminary study of the Stam region*](https://arxiv.org/abs/1704.01177)
- Courtade, [*Bounds on the Poincaré constant for convolution measures*](https://arxiv.org/abs/1807.00027)
- Berta–Sutter–Walter, [*Quantum Brascamp–Lieb dualities*](https://arxiv.org/abs/1909.02383)

**Transport and convex bodies (§4.1)**

- McCann, [*Existence and uniqueness of monotone measure-preserving maps*](https://mathscinet.ams.org/mathscinet-getitem?mr=1369395)
- Villani, [*Topics in optimal transportation*](https://mathscinet.ams.org/mathscinet-getitem?mr=1964483)
- Alesker–Dar–Milman, [*A remarkable measure preserving diffeomorphism between two convex bodies in $\mathbb R^n$*](https://mathscinet.ams.org/mathscinet-getitem?mr=1674116)
- Gardner, [*The Brunn–Minkowski inequality*](https://mathscinet.ams.org/mathscinet-getitem?mr=1898210)
- Figalli–Maggi–Pratelli, [*A mass transportation approach to quantitative isoperimetric inequalities*](https://mathscinet.ams.org/mathscinet-getitem?mr=2672283)

**Brownian variational formulas and applications (§4.2)**

- Boué–Dupuis, [*A variational representation for certain functionals of Brownian motion*](https://mathscinet.ams.org/mathscinet-getitem?mr=1675051)
- Lehec, [*Representation formula for the entropy and functional inequalities*](https://arxiv.org/abs/1006.3028)
- Borell, [*Minkowski sums and Brownian exit times*](https://mathscinet.ams.org/mathscinet-getitem?mr=2325590)

**Gaussian Brunn–Minkowski and Ehrhard inequalities (§§7.3–7.5)**

- Latała, [*On some inequalities for Gaussian measures*](https://mathscinet.ams.org/mathscinet-getitem?mr=1957087)
- Borell, [*The Ehrhard inequality*](https://mathscinet.ams.org/mathscinet-getitem?mr=2030108)
- Barthe–Huet, [*On Gaussian Brunn–Minkowski inequalities*](https://mathscinet.ams.org/mathscinet-getitem?mr=2481898)
- Ivanisvili, [*A boundary value problem and the Ehrhard inequality*](https://arxiv.org/abs/1605.04840)
- van Handel, [*The Borell–Ehrhard game*](https://arxiv.org/abs/1605.00285)

**Regularization, nonlinear maps and Kakeya estimates (Layers 8, 10 and 11)**

- Maldague, [*Regularized Brascamp–Lieb inequalities and an application*](https://arxiv.org/abs/1904.06450)
- Duncan, [*A nonlinear variant of Ball’s inequality*](https://arxiv.org/abs/2101.07672)
- Gressman, [*$L^p$-improving estimates for Radon-like operators and the Kakeya–Brascamp–Lieb inequality*](https://arxiv.org/abs/2008.01886)

**Invariant theory and scaling (Layer 9)**

- Mumford–Fogarty–Kirwan, [*Geometric invariant theory, third edition*](https://mathscinet.ams.org/mathscinet-getitem?mr=1304906)
- Böhm–Lafuente, [*Real geometric invariant theory*](https://arxiv.org/abs/1701.00643)

**Fractional inequalities and Gaussian minimizers (§4.1 and §12.2)**

- Bobkov–Madiman–Wang, [*Fractional generalizations of Young and Brunn–Minkowski inequalities*](https://arxiv.org/abs/1006.2884)
- Barthe–Wolff, [*Positive Gaussian kernels also have Gaussian minimizers*](https://arxiv.org/abs/1805.02455)
