# Roadmap: analytic Heegaard Floer homology

**Summary.** Build integral Morse and Morse–Bott homology, the Fredholm and
Cauchy–Riemann analytic foundations, holomorphic-curve compactness and gluing,
exact Lagrangian Floer homology, and holomorphic Heegaard Floer homology.
The endpoints include Morse/singular and Witten comparisons, nonsqueezing,
compact Lagrangian holomorphic discs, Floer invariance and naturality,
bordered pairing, knot Floer theory, and the three combinatorial/holomorphic
reconciliations. The construction retains integral orientation systems and
all the geometric comparisons specified in M and F0–F5.

## Scope and ownership

This roadmap owns the trajectory, analytic and holomorphic comparisons in
M and F0–F5. MorseTheory M1–M6 supplies critical points, Hessians, normal
forms, sublevel attachments and finite Morse–Bott topology; its attachment
theorems are not trajectory-complex constructions. DifferentialGeometry
Layers 0–3, 6, 8 and 10 supplies form calculus, orientations, flows,
local primitives, de Rham comparison and its stated chart-transfer Sard
theorem. F0.S here owns the additional sharp finite-order Sard bound.
ComplexKahlerGeometry K5a owns the complete, atlas-independent Fréchet
space of smooth finite-rank bundle sections on boundaryless manifolds;
F0.4 owns its finite-jet comparison and the boundary/corner and relative
constraint extensions. PDE Lane A supplies the scalar domain Sobolev and Hölder
spaces that PH builds on.
[PseudoholomorphicCurveAnalysis](../PseudoholomorphicCurveAnalysis/README.md) (PH below) owns the planar and compact
Cauchy–Riemann theory: local vector-valued Sobolev classes, isothermal coordinates, the
Cauchy and Beurling operators, interior and totally real boundary estimates, the similarity
principle, nonlinear bootstrapping, Fredholm theory on compact bordered surfaces and closed
and bordered Riemann–Roch. F1 consumes PH and owns the strip, cylindrical-end, weighted,
spectral-flow, Conley–Zehnder and determinant-line theory, together with the normalized
disc solvers of F1.2.
CombinatorialHeegaardFloer Lanes H, G and L supplies the combinatorial
complexes. F4, F5 and the reconciliation section own their smooth
realizations and holomorphic comparisons.

Supply runs in one direction. The suppliers of this roadmap are MorseTheory,
DifferentialGeometry, ComplexKahlerGeometry, AlgebraicTopology,
GeometricTopology, GeometricCurrents, CharacteristicClasses,
FuchsianOrbifolds, LieGroups, HopfRinow, RiemannianGeometry, PDE,
PseudoholomorphicCurveAnalysis,
SelfAdjointSpectralTheory, DGAInfinity, CombinatorialHeegaardFloer and
CerfTheory, each cited by section where it is used. CerfTheory owns the
one-parameter Cerf theorem on closed manifolds, birth–death genericity and
the family normal form at a birth–death point (its §§2.2 and 2.5); M.5 owns
the continuation maps and the Morse chain changes at the Cerf events. Nothing is taken from CalibratedGeometry
or from SmoothBundlesConnections: the integral-chain comparison of M.4 runs
through GeometricCurrents G3's integral-current homology isomorphism, the
smooth-family primitive of F2.1 is built from ComplexKahlerGeometry K5a's
compact Hodge theory rather than from a good cover, and F2.6c proves the
degree-two Wirtinger inequality for a compatible triple itself. The
general-degree Wirtinger inequality on comass carriers, the integral
smooth-simplex complex and the volume minimization of calibrated
submanifolds belong to CalibratedGeometry; smooth good covers with their
Čech comparisons belong to SmoothBundlesConnections; none of them is an
input to a target here.
DGFloer, MorseNovikov, AnalyticStableMaps, ComplexCurveModuli,
ConvexityToric, CotangentLagrangian, HamiltonianReduction,
HamiltonianFloerOperations, FukayaTheory and the
gauge-theoretic roadmaps consume this roadmap and supply nothing to it; the
finite-filtration adapter of M.8 and the local return germ of F0.6 are
constructed here to precede the trajectory applications. DGFloer Layer 1
item 3 specifies the broader filtered-complex convergence theory, and
MorseNovikov N5 specifies a general-field return germ as well as its
closed-one-form application. The common finite-filtration and local-germ
interfaces have this earlier owner; the downstream comparisons below
identify them with those independently specified constructions. F2.6b
owns the genus-zero factorization and F5.0 the punctured/bordered
interfaces needed here; their downstream extensions retain their own
additional hypotheses.

The layers below are numbered 1–8 in build order and every target keeps its
lane tag in its heading, so both names resolve: Layer 1 is Lane M (M.n is
§1.n), Layer 2 is Lane F0 (F0.S is §2.1, F0.0 is §2.2 and F0.k is §2.(k+2)),
Layer 3 is Lane F1 (F1.k is §3.k), Layer 4 is Lane F2 (F2.k is §4.k, F2.6x is
§4.6x and F2.7 is §4.7), Layer 5 is Lane F3 (§5.1–5.2), Layer 6 is Lane F4
(F4.A, F4.B, F4.C and F4.M are §6.1–6.4 and F4.k is §6.(k+4)), Layer 7 is
Lane F5 (F5.k is §7.k) and Layer 8 holds the reconciliations R1–R3
(§8.1–8.3).

## Conventions

- **Ordinary Morse theory over ℤ; holomorphic theories over 𝔽₂ and then ℤ.**
  Lane M constructs integral orientation lines and signed counts, without
  requiring an orientation of the ambient manifold. The holomorphic theory has orientation systems (an
  affine torsor of choices, and a historical source of errata). State every 𝔽₂
  theorem so the coefficient ring can be generalized without restating the geometry.
- **Based naturality.** Use a transitive system of groups and specified
  move isomorphisms (Juhász–Thurston–Zemke
  [arXiv:1210.4996](https://arxiv.org/abs/1210.4996)). Phrase invariance as
  specified isomorphisms attached to elementary moves, with composition laws stated
  as separate (later) targets, even while the first theorems prove only the
  isomorphism class. ⚠ Basepoint-moving maps act nontrivially (Zemke); do not
  quotient them away silently.
- **In the analytic lanes, hypotheses stay unbundled** exactly as in the PDE
  roadmap: totally real vs Lagrangian boundary conditions, tame vs compatible `J`,
  weak vs strong admissibility are separate named hypotheses, never a bundled
  structure.
- **Compactness hypotheses.** Ordinary Morse theory uses the compactness and
  relative trapping hypotheses specified in M. Exact Lagrangian Floer theory
  uses exactness to exclude nonconstant bubbles and retains F3's separate
  no-escape conditions; exactness alone does not bound images in a noncompact target.

## Exact supplier contracts

### From Mathlib

- **Singular homology** (`Mathlib/AlgebraicTopology/SingularHomology/*`, with
  homotopy invariance): the comparison target for Morse homology in Lane M.
- **Homological algebra:** `Mathlib/Algebra/Homology/*`, complexes over any
  `ComplexShape ι`, homology via `ShortComplex`, homotopies and
  `HomotopyEquiv.toHomologyIso`, **mapping cones** (`HomotopyCofiber.lean`,
  `HomotopyCategory/MappingCone.lean`), long exact sequences, Euler characteristics:
  the bookkeeping for every Floer complex and continuation map.
- **Fredholm theory:** Mathlib's
  [`ContinuousLinearMap.IsFredholm`](https://github.com/leanprover-community/mathlib4/blob/f6090c7095e1e56b3464c1daba5f24631f1290d2/Mathlib/Analysis/Normed/Operator/Fredholm/Basic.lean)
  includes closed range, finite-dimensional kernel/cokernel, complemented kernel,
  `FredholmPackage` decompositions and continuous quasi-inverses modulo finite-rank
  errors. Consume Mathlib's `IsFredholm.index_comp`,
  `IsFredholm.eventually_nhds_index_eq` and `index_continuousOn_isFredholm`
  in [Fredholm/Open.lean](https://github.com/leanprover-community/mathlib4/blob/f6090c7095e1e56b3464c1daba5f24631f1290d2/Mathlib/Analysis/Normed/Operator/Fredholm/Open.lean).
  Tau Ceti's `Analysis.Fredholm` modules add direct-sum and compact-perturbation
  formulas, continuous-family/path and Hilbert adjoint/cokernel comparisons. The strip-operator and
  nonlinear Fredholm-section constructions in F0 are new geometric consumers.

### From Tau Ceti

- **Symplectic normal forms and sphere automorphisms:** flat Darboux
  `TauCeti.exists_diffeomorph_eventually_compContinuousLinearMap_fderiv_eq`
  (F2.1 transfers it through charts) and sharp triple transitivity
  `OnePoint.existsUnique_psl_smul_zero_one_infty_eq` (F2.6a at K=ℂ).
- **Sard and nonlinear Fredholm maps:** consume Tau Ceti's
  `ContDiff.addHaar_image_criticalPoints_eq_zero`, `Fredholm.NormalForm`,
  `Fredholm.Proper`, `isMeagre_image_criticalPoints_of_isFredholm`,
  `dense_compl_image_criticalPoints_of_isFredholm`, `levelSetChartedSpace`,
  `isManifold_levelSet`, and the parametric regular-value APIs. Their existing
  finite-order Sard bounds are `k≥(dim E)²+1` and, in the Fredholm reduction,
  `k≥(dim ker)²+1`; the smooth specializations are direct suppliers. F0 owns
  the sharp Fredholm bound and Banach-manifold/bundle adapters;
  F0.S below supplies the sharp finite-dimensional bound, including chart
  transfer at that regularity; DifferentialGeometry10.2 supplies only its
  stated transfer of the native theorem.
- **Analysis, genuinely ready:** Banach-space calculus with **inverse and implicit
  function theorems in Banach generality**
  (`Mathlib/Analysis/Calculus/InverseFunctionTheorem/*`, `Implicit.lean`);
  **manifolds over arbitrary Banach model spaces by design** (`ModelWithCorners`,
  tangent bundles, smooth vector bundles, manifolds with boundary/corners), with
  integral curves and flows on Banach manifolds; compact operators and the
  **Fredholm alternative** (`Operator/Compact/FredholmAlternative.lean`); Arzelà–Ascoli;
  Banach–Alaoglu; Lax–Milgram; strong one-variable complex analysis (Cauchy
  integral, removable singularity, identity theorem, Schwarz lemma); Hofer's lemma
  (`Mathlib/Analysis/Hofer.lean`, whose docstring already names bubbling-off
  analysis for holomorphic curves as its purpose); Bessel-potential Sobolev spaces
  `H^{s,p}(ℝⁿ)` on tempered distributions.
  ⚠ Partitions of unity and smooth approximation require `FiniteDimensional`;
  fine for our purposes, but check before citing them in a Banach context.

### From TauCetiRoadmap.DifferentialGeometry

Consume Layers 0–3, 6, 8 and 10 at their stated hypotheses. Section 10.2
transfers the native flat Sard theorem through charts; its finite-order
input has the sufficient bound k≥m²+1 for source dimension m. The sharper
bound k>max(m−n,0) is the additional theorem F0.S here, not a premise
attributed to that supplier.

### From TauCetiRoadmap.ComplexKahlerGeometry

Consume K5a's complete, atlas-independent, compact-C^j Fréchet topology
on smooth sections of finite-rank real or complex bundles over
finite-dimensional Hausdorff second-countable boundaryless manifolds,
with continuous restriction. For compact X, F0.4 identifies this carrier
with its finite-atlas jet-norm model; it does not construct another
boundaryless smooth-section topology. Consume K5a's compact real Hodge
theory on compact oriented Riemannian manifolds: the H² realization of the
Hodge Laplacian, harmonic projection, Green operator, orthogonal
harmonic/exact/coexact splitting, the de Rham Hodge theorem identified
with DifferentialGeometry 8.5's de Rham cohomology, the sign law
`d*=(−1)^(m(k+1)+1)*d*` and its Sobolev elliptic estimate for the Hodge Laplacian; derive the
Green-operator Sobolev bound in F2.1 from this estimate on the harmonic complement; Layer 1's Hodge-Laplacian target and F2.1's primitive
selector use them.

### From TauCetiRoadmap.CerfTheory

§2.2 (the family normal form `c(t)+x₁³+σ(t)x₁+Q_k(x′)` at a birth–death
point, with its conversion to the halved normalization of M.5) and §2.5 on
closed manifolds (birth–death genericity for paths fixed in endpoint germs
with Morse ends, generic approximation and joining), for M.5.

## How to read the build

F0.S supplies sharp finite-dimensional Sard before F0.0's Fredholm reduction.
Build F0's sharp Fredholm Sard–Smale theorem and its Banach-manifold/bundle
comparisons on the existing native normal-form, level-set and parameter APIs,
and the nonlinear Fredholm-section and asymptotic-strip operator theory;
the Sobolev spaces and elliptic estimates for the first-order operator ∂̄ (local
`W^{k,p}` classes, the Calderón–Zygmund inequality, boundary regularity for
totally real boundary conditions, bootstrapping), consumed from PH, which builds
them on PDE Lane A's scalar Sobolev and Hölder spaces; almost complex structures and
the generic symplectic form-calculus adapters in F2.1; Morse–Smale trajectory
dynamics, stable manifolds and Morse homology. Consume MorseTheory's finite
function/sublevel theory and DG's smooth flow. Manifold orientations and degree theory are built by
the [differential-geometry roadmap](../DifferentialGeometry/README.md) (its layers 2 and 10) and
consumed here.

Consume the native incidence/domain algebra and the
[combinatorial roadmap](../CombinatorialHeegaardFloer/README.md)'s Lane H
carriers, nice moves and combinatorial complexes. F4.A–C here own their
smooth pointed cut-system realization, represented-manifold reconstruction,
Spinᶜ/Chern comparison and globally admissible presentation/connectivity.
F4.M owns the balanced multipointed geometric and analytic bridges used by
R1 (§8.1). These constructions consume the combinatorics and GT's
ordinary splitting theory; neither supplier asserts these smooth identifications.

---


The analytic foundation is PDE/domain Sobolev theory and F1's linear estimates,
then F0's nonlinear sections and genericity. M.0a's local dynamics and λ-lemma
precede F0.4, the sole owner of metric existence/genericity. M.0b consumes
that theorem; comparison with arbitrary Morse–Smale metrics is in M.5. M.0c's Euclidean function-perturbation genericity
consumes only Tau Ceti's native Euclidean Morse–Smale, perturbation and Sard
modules and F0.S, independently of F0.4. Ordinary M.1–M.5 then precede Bott
M.6's conditional trajectory/normal-bundle constructions then precede
F0.7's Bott genericity, which precedes M.7 gluing/complex/continuation and
M.8–M.10 comparisons. F0.5 follows F1's surface estimates and precedes
the holomorphic moduli lanes; F0.6 follows M.0a's dynamics and F0.1–3,
independently of Bott complexes. The holomorphic lanes consume
these foundations; F1 consumes PH, which consumes PDE Lane A. Each application retains its regularity and compactness hypotheses, and
constructs the gluing maps and comparisons used by its counts.

## Layer 1: Morse homology

### Lane M: Morse homology (Stage 0)

Work on a closed smooth real manifold with a smooth Morse function f and
metric g, using the flow of −grad f. Compactness, Morse–Smale transversality
and choices of unstable orientation are separate hypotheses. Noncompact
compact-band and relative versions carry explicit trapping/completeness
hypotheses. Consume [MorseTheory M1–M6](../MorseTheory/README.md) for native
critical points, Hessian/index, normalized charts, finite attachments,
Morse–Bott negative bundles and convergence/decay, and DG3 for maximal flows.
This lane owns ordinary Morse homology and the Bott trajectory/cascade
complexes under the transversality hypotheses specified in M.6 and F0.7. MorseTheory's attachment CW model and its
inequalities do not assume a trajectory complex.

### 1.0a Local stable dynamics (M.0a)

Extend the native local invariant-manifold
and exponential-dichotomy results to general C^k vector fields at hyperbolic
zeros on finite-dimensional manifold models, for each integer k≥1. Construct
C^k stable/unstable manifolds and prove C¹-continuous dependence of fixed
compact graph pieces on the vector field in the C¹ topology; for smoother
parameter families record the smooth finite-dimensional parameter theorem when the field and
parameter family are smooth. At the C¹ metric threshold, F0.4 consumes
only the stated C¹-continuity of compact graph pieces, not differentiability
of a Banach-C¹ graph assignment. Apply this to −g⁻¹df for C^k metrics and fixed C^(k+1) f
with nondegenerate critical Hessian (F0.4), without presupposing smooth
Morse-coordinate metric germs, and to
smooth metrics. Prove
their injectively immersed open-ball parametrizations, tangent eigenspaces,
flow invariance and local embedded charts. Audin–Damian, April 2013 draft,
Proposition 2.1.5, p. 28, supplies the adapted pseudo-gradient open-disc
model; the general C^k field and parameter theorem here requires the
native invariant-graph/dichotomy extension specified above. Establish the global embedding
properties used for a Morse gradient, rather than inferring them from a
local graph. Prove the λ-lemma and the transverse intersection theorem.


**Stable and unstable parametrizations.**

- At a hyperbolic zero their tangent spaces are the stable and unstable spectral subspaces, and their images are invariant under the appropriate half-flow.
- Compact graph pieces vary continuously in C¹ under the stated C¹ field perturbations; smooth parameter families retain their separate regularity theorem.

**Checks.**

- For V(x,y)=(−x,2y), Wˢ is y=0 and Wᵘ is x=0, of dimensions 1 and 1; exchanging them gives the wrong limits e^(−t)x and e^(2t)y.
- For V(x)=−x on ℝ, stable dimension is 1 and unstable dimension is 0; the unstable manifold is the single zero.
- For V=0 on ℝ, the eigenvalue is 0 and every point is stationary; the hyperbolic hypothesis fails, so no exponential attraction is inferred.

*Needs:* MorseTheory M1's critical points and normalized charts; DifferentialGeometry Layer 3's maximal flows; the native local invariant-manifold and exponential-dichotomy results; F0.4 consumes only the C¹-continuity of compact graph pieces stated here.

### 1.0b Standard metrics (M.0b)

Consume F0.4's separate C∞ relative theorem
the smooth relative Morse–Smale residual theorem, for fixed smooth f, for existence
of Morse–Smale metrics equal to the Euclidean models on fixed closed Morse
balls contained in chart neighborhoods with pairwise disjoint closures.
All-corner smooth gluing/evaluation below is first constructed for those
standard-near-critical models. M.5 owns continuation/metric comparison to
arbitrary smooth Morse–Smale metrics. Do not silently assume a smooth
compactified evaluation theorem for every metric from the local C¹ result.
In MorseTheory's normalized charts use
`f=f(p)−|x⁻|²+|x⁺|²` and the Euclidean metric, so the linear flow is
`(x⁻,x⁺)↦(e^(2t)x⁻,e^(−2t)x⁺)`. Convert the half-quadratic convention
and time/gluing parameters in
Wehrheim, arXiv:1205.0713v1, Definition 1.1, p. 2, and Theorem 2.6(iv),
p. 8, explicitly: the half-quadratic time T is 2t here and e^(−T)=e^(−2t).
For arbitrary Morse–Smale metrics, topological conjugacy transports a
chosen corner structure; it does not make the original level evaluations
smooth automatically.


**Standard local metrics.**

- The metric agrees with the Euclidean tensor on the prescribed closed critical balls, not merely at the critical points.
- The normalized negative-gradient flow and the gluing parameter use the same quadratic convention.

**Checks.**

- For f=−x²+y², −grad f=(2x,−2y); at time log 2/2 the flow is (2x,y/2), fixing the rate 2.
- For the half-quadratic model the same point is reached at time log 2, and e^(−T)=1/2=e^(−2t).
- The metric 2(dx²+dy²) gives rates ±1 and therefore fails the prescribed Euclidean-germ condition, despite agreeing in index.

*Needs:* F0.4's smooth relative Morse–Smale residual theorem; MorseTheory M1's normalized charts; M.0a's local dynamics; Wehrheim, Definition 1.1 and Theorem 2.6(iv) (source).

### 1.0c Euclidean Morse–Smale genericity by function perturbation (M.0c)

Work on a finite-dimensional real inner product space E with a C^r
function f whose gradient is globally Lipschitz, whose critical points are
nondegenerate and whose sublevel sets {f≤c} are compact. These are the
trapping hypotheses of the compact-band versions above; they make the
negative-gradient flow global and the critical set finite in each band.
Consume Tau Ceti's `TauCeti.IsMorseSmale f hf`; finite families
`h : ι → E → ℝ` with `TauCeti.IsAdmissiblePerturbation f (h i)` for each i
(C², compact support, support disjoint from the critical set); the perturbed
function `TauCeti.perturb f h s = f + Σᵢ sᵢhᵢ` with its perturbed flow,
jointly C^(r−1) for C^r data (`TauCeti.contDiff_perturbedFlow_of_contDiff`);
the global stable and unstable charts (`Morse/GlobalChart.lean`); and
universal transversality (`Morse/MorseSmale/Surjective.lean`).
Perturb the function, not the metric; this theorem is independent of
F0.4. The route is Smale's slab-by-slab induction (Audin–Damian,
*Théorie de Morse et homologie de Floer*, Théorème 2.2.5, pp. 37–38,
and Lemme 2.2.8, p. 38), which perturbs a pseudo-gradient field in the
slab f⁻¹([α_j+ε,α_j+2ε]) above each critical value α_j; here the
perturbation is of the function, and each slab step is a Sard argument
on a finite-dimensional parameter.

Prove three results, with the index difference truncated at0 in ℕ.

- **Single pair on a slab.** Let p≠q be critical points, c₁<c₂ regular
  values with no critical value in [c₁,c₂], C a compact subset of
  W^u(p)∩{f=c₂}, and h a family of C^r admissible functions, each with
  support in f⁻¹((c₁,c₂)), with r≥max(ind p−ind q,0)+2. Suppose every
  trajectory of W^u(p)∩W^s(q) passes through C; that for a fixed time T,
  f<c₁ on φ_T(C); and that at every x∈C the parameter derivatives of
  s↦φ^(f_s)_T(x) at s=0, together with dφ_T(T_x(W^u(p)∩{f=c₂})), span E,
  so that the universal map (s,x)↦φ^(f_s)_T(x) is a submersion along
  {0}×C. No compactness of {x∈C : φ_T(x)∈W^s(q)} is needed, so
  trajectories that break at an intermediate critical point are allowed.
  Then for some ε>0 and almost every s with ‖s‖<ε,
  W^u(p) and W^s(q) of f_s are transverse at every point of
  φ^(f_s)_T(C). Since the supports lie in the open slab,
  `TauCeti.mem_unstableSet_perturb_iff` and
  `TauCeti.mem_stableSet_perturb_iff` give C⊂W^u(p) for f_s and
  W^s(q)∩{f<c₁} the same for f and f_s. By compactness of C, the
  universal map stays a submersion with values in {f<c₁} for ‖s‖<ε, so
  it is transverse to the submanifold W^s(q) (closed or not), and the
  universal space {(s,x) : x∈C, φ^(f_s)_T(x)∈W^s(q)} is a manifold. Apply
  sharp finite-dimensional Sard to its projection to the parameter, whose
  fiber dimension is ind p−ind q−1. This is the mirror of Audin–Damian's
  Lemme 2.2.8, which perturbs in a slab above a critical value to make the
  stable sphere transverse to every unstable manifold at once.
- **All pairs.** If r≥dim E+2 and f has finitely many critical points,
  there is an admissible C^r family h such that, for some ε>0 and almost
  every s with ‖s‖<ε, f_s has the same critical points as f and is
  Morse–Smale. Without finiteness, prove the band form: for each c there
  are an admissible C^r family h and ε>0 such that, for almost every
  s with ‖s‖<ε, W^u(p) and W^s(q) of f_s are transverse for all
  critical points p,q in {f≤c}. Order the critical values, apply the
  single-pair step in a slab just below each of them, and use that a
  perturbation supported above f(p) leaves W^u(p) unchanged and that
  transversality along compact pieces is open in s. This mirrors the
  source's induction: it works in the slabs below the critical values and
  moves W^u(p), with C the compact sphere W^u(p)∩{f=c₂} just below f(p),
  where the source works in the slabs above them and moves W^s.
- **Corollary.** Every C^∞ function f as above with finitely many critical
  points has, in every neighbourhood of 0 in the C^∞ topology of
  compactly supported functions, a perturbation g with f+g Morse–Smale.

**Checks.**

- For f=x²−y² on ℝ², −∇f=(−2x,2y); at p=q=0, W^s is the x-axis and W^u
  the y-axis, which span ℝ². This is the case p=q of `IsMorseSmale`.
- Two different saddles p,q in ℝ² have ind p=ind q=1. Along a connecting
  trajectory both W^u(p) and W^s(q) are curves containing the flow
  direction, so their tangent lines coincide and do not span ℝ²; a
  Morse–Smale f on ℝ² has no saddle–saddle trajectory. The threshold for
  this pair is r≥max(0,0)+2=2.
- For ind p=0 and ind q=1 the threshold is max(−1,0)+2=2, not
  −1+2=1: the perturbed flow and its parameter derivative need C².
- Finiteness is needed in the all-pairs form. On ℝ² let f=|x|²/2 off the
  balls B(4ⁱe₁,4ⁱ/10), i≥1, and f=4²ⁱk(x/4ⁱ) inside them, for a Morse
  function k>0 on B(e₁,1/10), equal to |y|²/2 near its boundary, even in
  the second coordinate, with a saddle–saddle trajectory on the first axis.
  The Hessian is bounded and the sublevels are compact, but every
  compactly supported perturbation misses some ball, so f+g is never
  Morse–Smale; the band form holds, since {f≤c} meets finitely many balls.
- On an infinite-dimensional Hilbert space a continuous compactly
  supported function is0
  (`HasCompactSupport.eq_zero_or_finiteDimensional`), so every admissible
  family is trivial there; the finite-dimensional hypothesis is essential.

*Needs:* Tau Ceti's `Analysis/Calculus/Morse/MorseSmale/{Basic,Perturbation,Surjective}.lean`,
`Analysis/Calculus/Morse/{CompactSublevel,GlobalChart}.lean` (with `morseIndex`) and
`Analysis/Calculus/Sard/`; F0.S's sharp finite-dimensional Sard; Audin–Damian,
Théorème 2.2.5 and Lemme 2.2.8 (source).

### 1.1 Parametrized and unparametrized trajectories (M.1)

Define entire negative
gradient trajectories with limits p at −∞ and q at +∞, the translation
action and its comparison with `W^u(p)∩W^s(q)`. For p≠q prove this action
free and proper, construct quotient charts of dimension ind(p)−ind(q)−1,
evaluation on regular level slices, and independence of those slices.
Treat empty spaces and p=q constant trajectories separately. Prove
sequential broken compactness with ordered time shifts, convergence on
compact time windows and exponential estimates uniform on compact families.
Lyapunov decrease and index drop exclude cycles of nonconstant breaks
(Hutchings, *Lecture notes on Morse homology*, §2.2, pp. 8–10, for the
translation quotient and its dimension).

The constructions above have the following compatibility laws.

- The trajectory-to-intersection map intertwines time translation with flow; for distinct ends the quotient dimension drops by one and level-slice charts agree on overlaps.
- Broken convergence preserves the order of critical points and the specified asymptotic evaluations.

**Checks.**

- For indices 2→0 the unparametrized trajectory space has dimension 2−0−1=1 while the parametrized intersection W^u(p)∩W^s(q) has dimension 2; a definition that forgot the translation quotient would report 2.
- The constant trajectory at p=q has translation stabilizer ℝ and lies in no free quotient; admitting it would add a component of formal dimension −1 to 𝓜(p,p), whereas 𝓜(p,p) is empty by definition.
- A cyclic chain of nonconstant breaks p→r→p would have total index drop 0, whereas f strictly decreases along every nonconstant trajectory, so the sum of the drops is strictly negative; hence no such chain exists and each broken compactification has finitely many strata.

*Needs:* M.0a's stable/unstable manifolds and λ-lemma; M.0b's standard metrics; DifferentialGeometry Layer 3's flows; MorseTheory M1's Hessian index.

### 1.2 Corners and gluing (M.2)

Construct compactified moduli with every
codimension-k stratum the ordered product of k+1 nonconstant trajectory
quotients through intermediate critical points. Prove Hausdorffness,
compactness and compatibility of broken convergence with this topology.
Build pregluing, uniformly bounded right inverses and nonlinear quadratic
estimates; prove the Newton correction, uniqueness and surjectivity onto
neighborhoods of each stratum. Specify the gluing profiles and corner
parameters, and prove smooth overlap maps, iterated-gluing associativity
and evaluation compatibility. Construct both the finite-dimensional
flow/slice proof and its F0 `W¹,²` Fredholm-section realization, with an
actual diffeomorphism between their regular moduli. Prove that it carries
M.3's finite-dimensional orientation to F1.4's determinant-line orientation,
including the translation factor. Wehrheim, arXiv:1205.0713v1,
Theorem 2.3 and Remark 2.4, p. 6, Theorem 2.6, pp. 7–8, and Corollary 2.9,
pp. 10–11, supply the fixed smooth Euclidean-near-critical corner and
evaluation construction. The finite-regularity family dependence in M.0a
and the Fredholm/determinant comparison here are additional proof targets;
those statements are not asserted by these locators.

*Needs:* M.0b's Euclidean-near-critical pair, M.1's trajectory topology and
F0/F1 for the Fredholm and determinant comparisons.

The constructions above have the following compatibility laws.

- Each ordered k-fold breaking has exactly k corner parameters, and restriction to a face agrees with its lower-level gluing map.
- The finite-dimensional/Fredholm comparison preserves evaluation and the determinant orientation, including its translation factor.

**Checks.**

- For indices 2→1→0 the broken stratum has dimension 0+0 and one
  gluing coordinate; the unbroken dimension is 2−0−1=1.
- For 3→2→1→0 there are two gluing coordinates and dimension
  3−0−1=2, so the deepest corner has codimension 2.
- At gluing coordinate 0, the map returns the ordered broken pair;
  for positive coordinate the break disappears. The constant trajectory
  p=q has translation stabilizer ℝ and does not enter the free quotient.


### 1.3 Integral orientations and the complex (M.3)

Choose orientations of
descending spaces D(p)=W^u(p). Orient the quotient by the determinant
isomorphism with ordered factors
`TD(p)=T𝓜(p,q)⊕ℝ(negative-flow tangent)⊕TD(q)`.
Construct the line isomorphism, local-system transport and its changes under
orientation reversal. With outward-first boundary orientation prove
`∂ overline𝓜(p,q)=Σ_r (−1)^(ind(p)+ind(r)−1)`
`overline𝓜(p,r)×overline𝓜(r,q)` for the codimension-one faces;
derive higher-face signs from this same order (Hutchings, Theorem 2.1,
p. 10; its exponent ind(p)+ind(r)+1 differs from this exponent by 2). Construct finite signed
zero-dimensional counts, the free integral chain group on index-i critical
points and its degree−1 differential; prove d²=0 from compact oriented
one-manifolds. Give coefficient change, orientation-change chain
isomorphisms and the coefficient-free orientation-line version. Compute
the sphere with two maxima/one saddle/one minimum (including the signed
sum of maxima), the torus's opposite-pair cancellations and its integral
homology, and the nongeneric saddle connection with its perturbation.
Compute the ordinary Morse complex of ℝP² over ℤ with one generator in
each degree0,1,2, differential d₂=±2 and d₁=0, recovering H₁=ℤ/2.

The constructions above have the following compatibility laws.

- The negative-flow determinant order determines the signed count and its changes under every unstable-orientation reversal.
- The integral differential has degree −1 and squares to zero; coefficient extension and the orientation-line model carry the same complex.

**Checks.**

- On the sphere with maxima m₁,m₂, saddle s and minimum m, with unstable orientations making d(m₁)=d(m₂)=s, the two flow lines from s to m carry opposite signs, so d(s)=0 and H₂=ℤ⟨m₁−m₂⟩, H₁=0, H₀=ℤ; forgetting the sign at s would give d(s)=2m and H₀=ℤ/2.
- On the torus with the standard height function the four critical points have vanishing differentials by opposite-pair cancellation, giving ℤ, ℤ², ℤ; a single wrong sign would make H₁ smaller.
- On ℝP² over ℤ the complex is ℤ→ℤ→ℤ with d₂=±2 and d₁=0, so H₂=0, H₁=ℤ/2, H₀=ℤ; over 𝔽₂ every differential vanishes and each group is 𝔽₂, which separates the integral complex from its mod-two reduction.

*Needs:* M.2's compactified moduli and corner orientations; DifferentialGeometry Layer 2's orientations and orientation cover; AlgebraicTopology Stage 6.3's orientation local system; Mathlib's chain complexes.

### 1.4 Integral geometric comparison (M.4)

The geometric route is Hutchings,
Theorem 3.1 and Proposition 3.2, pp. 13–14. Smooth compactified evaluation
is a proof target here under M.0b's local-model hypotheses; the source's
footnote 13 does not establish it for arbitrary original metrics. Consume
[GeometricCurrents G1–G3a and G4a](../GeometricCurrents/README.md)'s integral carriers,
boundary/pushforward, transverse pullback, dimension-drop and homology
comparison, and G3's isomorphism between integral-current homology and
singular homology with integral coefficients, which carries the integral
fundamental chains of the compactified strata into integral currents; no
integral smooth-simplex complex is introduced here.
Construct a face-transverse geometric chain subcomplex of integral currents
for the stable manifolds and all broken strata. Prove its inclusion is a
quasi-isomorphism by relative moving/approximation and prove the counting
maps respect the actual integral geometric relations. Neither real currents
nor normalized cubical coordinate degeneracies replace these integral APIs.

Construct compactified unstable manifolds with corner strata, their
fundamental integral chains and smooth evaluation maps. Prove the
compactified unstable-disc/characteristic-map theorem and the resulting
actual unstable-cell CW decomposition; compare it to MorseTheory M2's
homotopy CW tower. Construct simplex-to-critical half-trajectory spaces,
including all simplex-face and broken strata, and maps A from geometric
chains to Morse chains and D in the reverse direction. Prove
`∂ overlineD(p)=Σ_r(−1)^(ind(p)+ind(r)+1)`
`overline𝓜(p,r)×overlineD(r)`, the dimension-drop evaluation terms,
the two chain-map identities and AD=id from the positive constant
intersection. Construct the compactified forward-orbit homotopy F and
prove `dF+Fd=DA−id`. The quartic-cube truncations and octagon faces
test these identities; they are not prerequisites of the generic comparison.
Deduce the
integral Morse/singular comparison by these actual maps, with naturality.

For the Euclidean quartic `f=Σ(x_i²−1)²/4` on ℝⁿ, work on the invariant
cube [−1,1]ⁿ with face-transverse chains supported there. Its captured
trajectories and all forward-flow spaces stay in that cube; no completeness
of the flow outside the cube is used. Construct the all-broken
compactification and its actual evaluation charts using
`x'=x(1−x²)` and
`x(t)=sgn(x₀)/sqrt(1+(x₀⁻²−1)e^(−2t))` for nonzero x₀ in (−1,1).
The rates are1 at0 and2 at±1; these are not M.0b's all-rate2 germs.
Use `u=log|x|−(1/2)log(1−x²)`, with u'=1, and gluing parameter e^(−T),
checking integer-power smoothness at both ends. Identify the compactified
2-cell with the vertex-truncated square (octagon). In dimension3 truncate
vertices then edges at separated scales, proving the flag-labelled face
maps: six octagons, twelve quadrilaterals, eight hexagons, 48 vertices and
72 edges. Prove every face inclusion and its outward-first M.3 sign,
including iterated flags, and compare them with the A,D,F identities;
the f-vector alone is not the compactification theorem.


**Geometric comparison maps and compactified evaluations.**

- The incidence map A and descending-chain map D commute with boundary, satisfy AD=id, and their opposite composite is homotopic to identity by the specified F.
- Every compactification face is labelled by its break or original chain face, and evaluation respects these labels and the integral pushforward relations.

**Checks.**

- For a single positively oriented critical point, A and D act by 1 on ℤ and AD=1; replacing either by zero violates this equation.
- The vertex-truncated square has eight edges and eight vertices, so its boundary has Euler characteristic 8−8=0, whereas the untruncated square has only four of each and misses the break faces.
- The three-dimensional quartic model has V−E+F=48−72+(6+12+8)=2; its boundary is a sphere, and counting only six original faces gives −18.

*Needs:* M.3's complex; GeometricCurrents G1–G3a and G4a (G3's integral homology comparison); MorseTheory M2's homotopy CW tower; Mathlib's singular homology; M.0b's local models for the smooth compactified evaluation.

### 1.5 Continuation and ordinary Cerf families (M.5)

For the continuation chain map,
digon homotopy and triangle composition use Hutchings, §4.1–4.2,
pp. 19–22, Lemmas 4.1–4.3, pp. 20–22; the constant-family identity is §4,
Exercise 1, p. 22. These are the ordinary continuation inputs, not
a source for the relative Cerf and higher-parameter extensions below.
Construct endpoint-fixed function/metric paths and
admissible parameter vector fields with positive parameter component.
Specify endpoint critical-index shifts and the universal transversality
condition; slice-wise Morse–Smale is not the parameterized condition.
Use signed compactified spaces to construct the continuation chain map,
constant-path identity and reverse-path inverse up to specified homotopy.
Construct the digon degree-one chain homotopy and the triangle composition
homotopy, together with the singular-comparison square and endpoint-relative
parameter independence. Prove the ordinary contractible-parameter-space
invariance theorem without imposing trivial monodromy on unrelated Floer
parameter spaces.

**Circle continuation counterexamples.** For θ modulo2π and δ>0 use
`f_r(θ)=δ cos(2(θ−r))`, g=dθ². Label maxima `p_j(r)=r+jπ` and minima
`q_j(r)=r+π/2+jπ`, j=0,1, and orient both maximum unstable lines by +∂_θ.
In these ordered bases prove that the Morse differential is
`D=I−S=[[1,−1],[−1,1]]`, where S exchanges the two generators. Each slice
is Morse–Smale. Fix a smooth nondecreasing ρ:[0,1]→[0,1], zero for t≤1/3
and one for t≥2/3. Use the positive parameter field
`W=t(1−t²)∂_t+2δ sin(2(θ−r(t)))∂_θ`.
For `r(t)=r₀+(r₁−r₀)ρ(t)`, and for its smooth two-piece concatenations,
all variation lies in 1/6≤t≤5/6. Put
`T=∫_(1/6)^(5/6) (t(1−t²))⁻¹dt` and choose `2δT<π/12`.
Prove that the transition diffeomorphism across this window moves every
lifted angle by less than π/12; the same estimate holds backwards.
For the specific small-δ paths below, classify the index-preserving
trajectories by endpoint basin membership.
Prove admissibility by excluding source-minimum/target-maximum connections,
and check that the remaining equal-index counts are +1 with these orientations.

For the path r=πρ, use the fixed spatial bases of the identical endpoint
function f₀=f_π. The continuation map is I in both degrees, while tracking
the critical points gives S in both degrees. Also exhibit a path with all
slices Morse–Smale that is not admissible. Keep r=πρ and vary δ. In the
flow time s, the relative angle ψ=θ−r satisfies
`ψ′=2δ sin(2ψ)−πρ′(t)t(1−t²)`. If
`2δ>max_t πρ′(t)t(1−t²)`, the strip π/4≤ψ≤π/2 traps the trajectory
starting at q₀(0). At t=5/6 its lifted angle exceeds π, whereas the small-δ
trajectory ends below π. Continuous dependence on δ gives an intermediate
value landing exactly at θ=π, a target maximum. The resulting connection
between total-field index1 critical points violates transversality. Prove
the trapping and parameter-continuity steps on the fixed finite time window.

For strict composition put β=π/3. Let Γ₁ have r=βρ and Γ₂ have
r=β+βρ, and concatenate them by r(t)=βρ(2t) for t≤1/2 and
r(t)=β+βρ(2t−1) for t≥1/2. The flat endpoint germs make this smooth.
Use the moving labels p_j(r),q_j(r) at each endpoint. Under the same
small-δ bound prove Φ₁=Φ₂=I but Φ_(Γ₂*Γ₁)=S in both degrees. The
concatenation has a finite middle plateau; it does not insert an infinite
flow time at the intermediate Morse pair. Verify these counts by the
π/6 separation from each relevant basin boundary. Construct the degree1
chain homotopy K=−I, for which `DK=KD=S−I` in the two relevant degrees.
Thus the maps agree on homology, with H₀=H₁=ℤ. The matrices D=I−S, S and
K=−I are the Check values of this example.
These examples use the positive-field construction; compare them with the
large-constant product realization through the stated M.5 comparison.

Give the birth/death and handle-slide chain changes and their comparison
with these continuation maps. The ordinary one-parameter Cerf theorem is
consumed from CerfTheory, in its form on closed manifolds (CerfTheory §2.5,
closed manifolds): for smooth families f_t fixed in endpoint germs with
Morse ends, birth–death genericity gives, densely, families whose only
degeneracies are isolated A₂ points: `d_xf_t=0`, spatial Hessian corank1,
and for a kernel vector v≠0, `D_x³ f_t(v,v,v)≠0` and `∂_t(d_xf_t)(v)≠0`;
generic approximation and joining give the excellent-ended generic paths.
CerfTheory §2.2's family normal form `c(t)+x₁³+σ(t)x₁+Q_k(x′)` with
`σ(t₀)=0`, `σ′(t₀)≠0`, after a reparametrization of t near t₀ making σ
linear, a positive rescaling of x₁ and of the quadratic coordinates by√2
and subtraction of c(t) (CerfTheory §Conventions 7), gives the
birth/death folds with
local potential `x₁³/3±(t−t₀)x₁−Σ_(j=2)^i x_j²/2+Σ_(j>i)x_j²/2`;
full function/metric or horizontal-lift variation gives transverse handle
slides. In that normal form require i≥1; its half-quadratic transverse
coordinates convert to M.0b's unhalved coordinates by rescaling by√2,
and the Euclidean metric/flow is transported with them. Prove the local trajectory/gluing and signed elementary chain
changes at each event. This exact-function theorem uses M.0a/F0 and M.2,
not MorseNovikov N6. Also construct comparison from standard metrics to
arbitrary smooth Morse–Smale metrics through these continuation maps.

Construct the large-constant product continuation as a second realization for
endpoint-germ-constant paths f_t,g_t on compact X. Extend them constantly
to an open interval across t=0,1. Put h(t)=(t²−1)²/4,
F(x,t)=C h(t)+f_t(x), G=dt²+g_t. On a closed inner interval choose C
larger than sup|∂_t f_t|/min t(1−t²); in the endpoint germs ∂_t f_t=0.
Thus the negative time component C t(1−t²)−∂_t f_t is positive for
0<t<1. Prove the endpoint critical/Hessian statements in the open ambient
product: the time eigenvalue is −C at0 and2C at1, giving index shifts +1
and0. Prove invariance of the compact slab X×[0,1] and completeness of
the counted trajectories there, without asserting global completeness
outside it. Take Morse–Smale endpoint pairs and apply F0.4's
the relative slab-potential transversality theorem: retain the product metric G,
vary full potentials f_t in the inner slab with fixed whole endpoint germs,
and preserve the strict scalar inequality by C¹-smallness. This theorem
includes parameter families and compatible prescribed regular face data;
slice-wise Morse–Smale is not its conclusion.

For the positive-field comparison, rescale the product field by
`λ(x,t)=C t(1−t²)/(C t(1−t²)−∂_t f_t(x))`. It is positive, equals1
in the endpoint germs and has a smooth extension there. The rescaled field
projects to `a(t)=C t(1−t²)` and has the same oriented unparameterized
trajectories. Prove the identification of moduli, normal germs and endpoint
maps. Construct the interval base a and the ordered-triangle base
`0≤v≤u≤1`, with field `(a(u),a(v))`. Prove face invariance, hyperbolic
vertex indices2,1,0, and the compact interval of source-to-sink base orbits:
`U(u)−U(v)∈[0,∞]`, where `U(t)=log t−(1/2)log(1−t²)` and Udot=C.
Its finite endpoint0 is the direct diagonal edge; infinity is the broken
pair of the other edges. Construct the actual base charts and regularity.
This explicit two-dimensional parameter model is constructed here.

Verify regularity of the actual scalar base operators: on a0→1 orbit,
∂_s−a′(q) has index1, kernel span(qdot) and zero adjoint kernel;
on a constant coordinate it is ∂_s−C or ∂_s+2C, hence invertible.
The ordered-triangle base is their direct sum; verify every face tangent
operator and the positive diagonal normal kernel ray. Construct compatible
regular edge/face data and their whole regular closed collars, including
off-face base orbits lying entirely in those collars. Near the diagonal
use compact openness over all broken face configurations. Near the broken
two-edge face use M.0a's uniform λ-lemma and M.2's fixed-normal gluing,
right inverses, Newton correction and uniqueness/onto neighborhoods.
Use the conditional fixed-normal gradient-like gluing precursor for these
already-regular face configurations, not the later generic triangle
comparison. Make all estimates uniform over relevant critical pairs,
compact broken face strata and auxiliary faces; choose the closed collar
thicknesses only after these uniform thresholds. Regularity of the base
normal operator alone does not prove off-face collar regularity.
Construct nonempty fixed-base lift spaces by spatial patching of the
given smooth open references. All lift and comparison fields are W_Y=(Y,b)
for this same b; vary only Y, with the
specified vertex/face germs fixed. Apply F0.4's separate
the fixed-regular-base lift transversality theorem, including its auxiliary
parameter families. Do not restrict ambient residuality to this closed
lift space without that theorem's block-triangular proof.

Own the fixed-base lift compactified comparison: construct an actual strict
Lyapunov function Mℓ−f_ext, ℓ=t or u+v. Choose f_ext=f_i on whole
vertex germs where Y=−grad_(g_i) f_i is independent of q. Bound
|df_ext(W_Y)| on the compact complement, where ℓdot has a uniform
positive minimum, and choose M sufficiently large. Prove confinement,
hyperbolic limits, all broken spaces and the fixed-normal-model
gradient-like gluing adapter.
The base orbit interval alone does not prove spatial compactification.
For the first smooth all-corner construction use M.0b's unhalved models
and a sufficiently large positive even integer C; retain the separate
comparison to arbitrary smooth Morse–Smale end metrics. Compare the
rescaled product and the reference edge by varying spatial components
with b fixed. Construct the digon/triangle spaces and endpoint maps:
edge dimensions μ(p)−μ(q), triangle dimensions μ(p)−μ(q)+1. Prove the
direct, broken-two-edge and ordinary-breaking faces, giving
∂H+H∂=F_12 F_01−F_02 with the same M.3 outward-first signs. No field
in these applications silently changes its base projection.


**Continuation, digon and triangle maps.**

- Continuation commutes with the Morse differential, and its constant-path map and reverse-path composite are identity up to the specified homotopies.
- The triangle homotopy has boundary F₁₂F₀₁−F₀₂, with the M.3 orientation order; endpoint germs remain fixed.

**Checks.**

- In the circle model D=I−S and K=−I give DK=KD=S−I; each degree of the homotopy equation uses the corresponding one of these two products.
- The small-δ path r=πρ has continuation I but critical-point tracking S, and I(1,0)=(1,0)≠(0,1)=S(1,0).
- For the product continuation potential with constant f_t, the time eigenvalues are −C and 2C: the endpoint index shifts are 1 and 0, not two equal shifts.

*Needs:* M.2's gluing; M.3's signs; M.4's singular comparison; F0.4's relative slab-potential and fixed-regular-base lift transversality theorems; M.0a's uniform λ-lemma; CerfTheory §2.2 (the family normal form at a birth–death point) and §2.5 (birth–death genericity, generic approximation and joining, on closed manifolds).

### 1.5a Relative Morse-cobordism application (M.5a)

Let X be a compact smooth
n-manifold whose boundary is partitioned into disjoint unions of connected
components X₀ and X₁, and let f:X→[0,1] satisfy f⁻¹(i)=Xᵢ, with every
critical point nondegenerate and in the interior. Let g be any Morse–Smale
metric; no orientability assumption is imposed. Attach collars at X₀ and X₁
to realize this as a compact regular band in a boundaryless manifold, and
prove the extension and its agreement with the original cobordism. For
V=−grad_g f, trajectories exit through X₀ and enter through X₁; define
stopped forward trajectories at their first X₀ exit, rather than assuming
an unstopped flow preserves X. Consume [MorseTheory M2](../MorseTheory/README.md#m2-compact-band-deformation-handles-and-cells)
for the incoming-boundary relative handle/CW model and the opposite-function
complementary-index model for the outgoing boundary. Use M.4's face-transverse relative chain subcomplex, prove its inclusion into
relative singular chains is a quasi-isomorphism by relative moving and
approximation, and track simplex faces and first-X₀-exit terms. Define A_rel
by transverse stable-manifold incidence on that moved model; define D_rel by
compactified descending manifolds modulo X₀. Prove the compactified broken
faces give the relative Morse differential and every exit face lands in X₀.
Construct the stopped forward-orbit prism F_rel and prove A_rel D_rel=id and
dF_rel+F_rel d=D_rel A_rel−id in this coherent model, then identify the
induced map with the relative singular comparison. Do not assert incidence on
every unmoved continuous singular simplex. Compare the standard-near-critical
construction to arbitrary g by M.5 relative continuation. For reversed f,
construct the complementary-index determinant-line chain/cochain comparison.
For every module-valued local system L, identify
`H^k(X,X₀;L) ≅ H_(n−k)(X,X₁;L⊗_ℤ or_X)` with cap product by `[X,∂X]`.
Consume AT6.4’s compactTriadPoincareLefschetz map with its fixed degree,
cap-boundary sign and coefficient-pairing conventions, retaining the constant
integral case. Construct direct L-valued cochains with no flatness or
reflexivity restriction. If a dual-complex model is used, distinguish L*
from L and state the actual hypotheses for an L** identification. The
comparison is between cochain/chain maps, without replacing cohomology by
Hom of homology over arbitrary rings. AT owns the generic relative cap/duality
construction.


**Relative comparison maps.**

- The stopped-flow prism has its exit faces in X₀, and the incidence and descending maps induce the ordinary relative singular comparison.
- Opposite-function cochains pair with the orientation-twisted complementary relative chains with the stated coefficient pairing.

**Checks.**

- For X=[0,1], X₀={0}, X₁={1}, f(t)=t, there are zero critical points and H_*([0,1],{0})=0; absolute H₀=ℤ would be the wrong comparison.
- The field −∂t starting at 1/2 exits at time 1/2, so the stopped trajectory ends at 0; an unstopped trajectory at time 1 is −1, outside X.
- For the oriented interval, H⁰(X)=ℤ and H₁(X,∂X)=ℤ, while H₁(X)=0; this distinguishes the complementary relative target of duality.

*Needs:* MorseTheory M2's compact bands and relative handle model; M.4's relative chain subcomplex; M.5's relative continuation; AlgebraicTopology Stage 6.4's compactTriadPoincareLefschetz map and Stage 6 local-coefficient duality.

### 1.6 Bott trajectories and orientation coefficients (M.6)

Use Hutchings,
§§6.2.1–6.2.3, pp. 33–35, for the endpoint fibre products and negative
orientation coefficients, retaining the transversality premises below.
For a compact
Morse–Bott function consume MorseTheory M5's normal form and negative bundle ν⁻_C
of rank λ_C. Use its determinant orientation local system o(ν⁻_C),
including rank>1 and nonorientable bundles. Construct standard normal
metrics/connections whose local negative flow fixes the base point and is
linear on the normal fibers. Build trajectory quotients with source/target
maps to critical components and dimension
`λ_C−λ_D+dim C−1`. Specify component-wise unstable/stable
transversality and transverse iterated endpoint fiber products as hypotheses
on the Bott data; prove the broken-stratum and gluing theorems under them.
The stronger condition W^u(x) transverse to W^s(D) for every x∈C is a
separate hypothesis, verified for the adapted bundle data in M.8; it is
not asserted generic. Endpoint maps need not be submersions. F0.7 owns
the permitted auxiliary-data/moving-chain transversality theorems.
Orient unstable bundles fiber first, `det TW^u(C)=det ν⁻_C⊗det TC`.
Pin the trajectory determinant identification, with negative flow orienting ℝ_flow,

`s*(det ν⁻_C⊗det TC) ≃ det T𝓜(C,D)⊗ℝ_flow⊗t*det ν⁻_D`.

Construct it from the transverse unstable/stable intersection, transporting the
normal of W^s(D) from ν⁻_D along stable fibers. Determinant lines have their
rank parity and tensor swaps use Koszul signs. For transverse α:X→T and
β:Y→T define Q=X×_T Y by the exact sequence with quotient map
`(ξ,η)↦dα ξ−dβ η`. Use subspace-first lifts and pin
`[TX][TY]=(-1)^(dim Y·dim T)[TQ][TT]`; this defines the trajectory-first
order `[TX][TT]^∨[TY]`. Prove associativity, the swap exponent
`dim X·dim Y+dim T·(dim X+dim Y)+dim T`, and the boundary formula
`∂Q=(∂X)×_T Y+(-1)^(dim X+dim T)X×_T∂Y`.
Construct all pullback/pushforward coefficient transports from these identities.
For a broken trajectory through E put `m_CE=dim 𝓜(C,E)` and e=dim E;
prove the outward-first face of the compactified trajectory space has sign
`(-1)^(m_CE+e λ_E)` on `𝓜(C,E)×_E𝓜(E,D)`.
Build the C¹ collar charts in the standard normal flow, using
`s=exp(-2t)` and the rescaled unstable coordinate, and prove that its incoming
negative-flow line gives the outward collar direction. Compare the resulting
determinant identification with the free-endpoint Fredholm determinant
precursors in F0.7/F1.4, compatibly with endpoint evaluation, translation,
parameter families and broken gluing; its isolated-point specialization is M.2.

**Oriented ambient manifold with nonorientable trajectories.** Realize the
orientation warning with `Y=S²×S¹`, `τ((x,y,z),e^(iθ))=((x,−y,z),e^(−iθ))`,
and `X=([0,1]×Y)/((1,q)∼(0,τ(q)))`. Construct the smooth mapping torus;
the two fiber orientation reversals make τ orientation-preserving, so X is
an oriented closed four-manifold. Fix 0<ε<1 and let
`f([t,p,θ])=z(p)+ε cos θ`. The four critical circles are the north/south
pole paired with θ=0,π; their negative-normal ranks are respectively3,2,1,0
in the order (N,0),(N,π),(S,0),(S,π).

Choose τ-invariant product metrics for the sphere height and scaled circle
function ε cos θ, standard in their Morse coordinates near the extrema.
Require the sphere metric to be invariant under axial rotations and meridian
reflection; construct its diagonal patching with those symmetries. Descend
the orthogonal sum with dt². Prove the product flow, M.6 regularity and standard normal
form; in particular the unstable manifold of C={(N,π)} has θ=π.
Put D={(S,π)}. Its negative bundle has rank0, whereas ν⁻_C is the rank2
sphere tangent plane with transition diag(1,−1). Its determinant orientation
line has monodromy−1. The remaining positive normal line also has
monodromy−1, so the full normal bundle is oriented, consistently with X
and the critical-circle orientation. Retain this distinction between the
negative summand and the whole normal bundle.

Prove that trajectories from C to D keep t and θ=π fixed, and that the
sphere meridians parametrize each quotient fiber by longitude φ∈S¹.
There are no broken ends in this trajectory space. The seam acts by
`(t,φ)↦(t+1,−φ)`, giving a diffeomorphism of 𝓜(C,D) with the Klein bottle.
Both endpoint maps are its projection to the base circle. Thus X,C,D are
oriented but 𝓜(C,D) is not. Identify its orientation local system with
`s*o(ν⁻_C)` through M.6's determinant identity, with the flow line oriented
by the negative-gradient flow parameter. The negative-plane monodromy
diag(1,−1) has determinant −1 and the full normal monodromy diag(1,−1,−1)
has determinant +1; these two determinants are the Check values of this
example.
This rank2 negative-bundle example is distinct from M.7's Klein-bottle
ambient surface and its rank1 negative line.


**Negative orientation coefficients and Bott trajectory determinants.**

- Transport in the negative orientation line is the sign of the negative-bundle transition determinant; it need not equal the sign of the whole normal bundle.
- The endpoint and fiber-product determinant maps respect the stated factor order, rank parity, iterated products and outward-first boundary law.

**Checks.**

- In the mapping-torus model det diag(1,−1)=−1: the rank-two negative orientation line has nontrivial monodromy.
- The full normal transition diag(1,−1,−1) has determinant +1; replacing the negative orientation line by the full normal orientation would erase the preceding −1.
- For C=(N,π), D=(S,π), the trajectory dimension is 2−0+1−1=2, agreeing with the Klein bottle; treating it as a circle would forget the critical-component direction.

*Needs:* MorseTheory M5's Morse–Bott normal form and negative bundles; M.2's isolated-point gluing; F0.7's Bott transversality; F0.0's and F1.4's determinant-line precursors; DifferentialGeometry Layer 2's orientation cover; AlgebraicTopology Stage 6.3's orientation local system.

### 1.7 Bott complexes and cascades (M.7)

Hutchings, §6.2.4, Lemma 6.2,
p. 36, and §6.2.5, Theorem 6.5 and Corollary 6.6, p. 38, give the
geometric complex and comparison route. The explicit integral signs and
coherent corners below are proof targets, since that account suppresses
the sign calculation. Construct the integral geometric-chain
complex on critical components with coefficients o(ν⁻_C) and total degree
`chain degree+λ_C`, with internal differential `(-1)^λ_C ∂` and the signed
trajectory correspondences. Identify o(ν⁻_C) explicitly with GC's rank-one
free integral local system by determinant-frame signs and prove path
transport/cocycle and orientation-reversal compatibility. Put this graded
line of degree λ_C to the left of the geometric chain. Use trajectory-first
fiber products `𝓜(C,D)×_C σ`, with M.6's exact-sequence orientation
`det T𝓜 ⊗ (det TC)^∨ ⊗ det Tσ` and its negative-bundle coefficient
transport. For `m_CD=dim 𝓜(C,D)` set `g_CD=(λ_D+1)m_CD`.
Define F_CD as `(-1)^g_CD` times the endpoint pushforward, with the output
negative-bundle line placed on the left. Equivalently, it is the outward-first
face of the unstable flowout of σ, read fiber first. Prove this equivalence;
the scalar is independent of the degree of σ. It changes unshifted chain degree
by `d_CD=λ_C−λ_D−1` and total degree by−1. The input-boundary face of
∂F_CD(σ) is `(-1)^d_CD F_CD(∂σ)`, so the internal cross-term has coefficient
`(-1)^λ_D (-1)^d_CD+(-1)^λ_C=0`, including λ_C=λ_D.
For a broken face through E put a=m_CE, b=m_ED and e=dim E. Prove
`g_CD+λ_D+a+e λ_E ≡ g_CE+g_ED+ab+e(a+b)+e+1 (mod 2)`.
This compares M.6's outward-first face with the swap of the two trajectory
factors, proving cancellation of Σ_E F_ED F_CE. Derive the same signs from
the codimension-two boundary of the unstable flowout.
Consume GeometricCurrents G3's ungraded rank-one orientation-line current
extension and F0.7's moving/genericity theorem. Its twisted boundary is the
ordinary chain boundary with flat coefficient transport; apply the shift
`(-1)^λ_C` once in the Bott complex.
Before any Bott grading shift, check the rank-one integral local system on
S¹ with generator monodromy −1. Use one vertex and one positively oriented
edge, with chosen coefficient frames, and prove its cellular differential is
`ρ(g)−id=−2`; reversing the edge changes the sign. Compare with the actual
twisted singular complex through AlgebraicTopology's local-coefficient
cellular comparison. Prove H₀=ℤ/2, H₁=0 and higher homology zero; for the
dual cochain complex prove H⁰=0, H¹=ℤ/2 and higher cohomology zero.
A twice-around traversal has coefficient `a+ρ(g)a=0`, so prove that it gives
no nonzero twisted H₁ class. Use this test for the orientation-line transport
in the reflection mapping-torus example, separately from its Bott degree shift.
Here prove
the dimension-drop identities, D²=0, and the continuation maps and
natural homotopies from F0.7's endpoint-relative parameter spaces.
Independently construct the cascade complex using auxiliary Morse–Smale
functions on the critical components, with compactification/gluing of all
intermediate cascades and coherent zero-length identifications. Prove its
comparison with a small cutoff perturbation of f, including normal-constant
extensions, uniform estimates and orientations. The cascade construction
does not require currents. Compare both constructions after their proofs.

Check the constant-function and ordinary-Morse specializations and the product
with an auxiliary manifold N, obtaining `d_Morse⊗1+(-1)^λ 1⊗∂_N`.
For the preliminary sphere example use S²⊂ℝ³ with f=z²: critical equator C
has negative-normal rank0 and the two poles have index2. Choose a metric
invariant under rotations and meridian reflection, standard near these
critical components and diagonally interpolated on the regular cylinder.
The reflection removes angular/normal cross terms; rotation alone does not.
Prove meridian flow, identify each pole-to-equator quotient with S¹ by its
endpoint diffeomorphism, and identify descending compactifications with
hemispherical disks. Choose the two unstable orientations so both signed endpoint
correspondences F_CD send their pole generator to +[C]. The component-homology differential is
ℤ²_(degree2)→ℤ_(degree1), (a,b)↦a+b; prove H₂=ℤ⟨(1,−1)⟩, H₁=0,
H₀=ℤ and the comparison with an oriented sphere fundamental class.
This two-cap example is separate from the torus arc and surgery-sphere models.
For the torus use angular coordinates (θ,φ), both modulo2π, and
`f(θ,φ)=cos θ`, with minimum circle C₀={θ=π} and maximum C₁={θ=0}.
The two negative orientation systems are trivial, with ranks0 and1. Fix
0<A<2π and a smooth periodic a supported in the upper semicircle (0,π),
with `∫₀^π a(θ)dθ=A`; construct it by normalizing a nonnegative bump.
Choose smooth positive even periodic h so that
`g=h(θ)dθ²+(dφ−a(θ)dθ)²` is standard in the signed Morse coordinates
near C₀,C₁. Prove existence of this patching and positivity (the coordinate
Gram determinant is h). Its negative gradient is
`(sin θ/h(θ))(∂_θ+a(θ)∂_φ)`. Prove the complete flow, limits and M.6
regularity, and parametrize the two trajectory components by their source φ.
Since dφ/dθ=a(θ), the upper family ends at φ+A and the lower at φ.
Thus the endpoint maps differ even though both critical circles are unchanged.
Choose the maximum-circle orientation-line frame so that the signed
correspondence is `F=(R_A)_*−id`, where `R_A(φ)=φ+A`. For a=0 the two
contributions cancel already on chains, giving the symmetric example.

On M.7's current chain carrier use the explicit rotation homotopy
`H(s,φ)=φ+sA`, 0≤s≤1, and define `P c=H_*([0,1]×c)` with the interval
factor first. Consume GC G3's interval product, pushforward and Stokes API;
prove `∂P+P∂=F`, including the smooth-chain/current comparison. The total
Bott differential is `D(x,y)=(∂x+Fy,−∂y)`. Construct the chain isomorphism
`Φ(x,y)=(x+Py,y)` to `D₀(x,y)=(∂x,−∂y)`, with inverse `(x−Py,y)`.
Check the intertwining with the actual degree shifts: ΦD=D₀Φ holds
exactly because ∂P+P∂=F, and this identity is the Check value of this
example.

Compute H₀=ℤ, H₁=ℤ², H₂=ℤ and zero higher homology. A cycle y in the
shifted maximum summand lifts as `(−Py,y)`; identify the resulting two H₁
generators and the H₂ generator under the ordinary torus comparison,
retaining the product-orientation sign. Extend the comparison to every
regular metric covered by M.7's continuation theorem. The explicit shear
metric supplies the nonsymmetric worked model, and the rotation prism
explains why its nonzero chain correspondence induces zero on component
homology. Check the surgery-sphere component differential separately.

For the nontrivial-orientation-line exercise use the Klein bottle
`K=([0,1]×S¹)/((1,e^(iθ))∼(0,e^(−iθ)))` and `f([t,θ])=cos θ`.
Construct its smooth quotient charts and the descended function. Its critical
circles are C₀={θ=π} of negative-normal rank0 and C₁={θ=0} of rank1.
The negative line over C₁ has reflection monodromy−1, hence is the Möbius
line; o(ν⁻_C₀) is trivial. Choose a reflection-invariant product metric,
with no dt dθ term, patched to the standard normal metrics in the signed
Morse coordinates near the two circles. Prove that it descends, satisfies
M.6's regularity conditions, and has trajectories with t constant. The two
open semicircle families are exchanged at the mapping-torus seam, so the
trajectory quotient is the connected double cover of the base circle.
Both endpoint maps are that same covering after identifying C₀ and C₁
with the base. Prove that the two sheets over each local base arc have
opposite signed endpoint contributions, using the input orientation line.
Thus the correspondence C_*(C₁;o(ν⁻))→C_*(C₀;ℤ) vanishes as a current
map, and the Bott complex is the direct sum of the ordinary circle complex
and the sign-local-system circle complex shifted by1.

Use the vertex and edge frames fixed in the preceding sign-circle test.
Its boundary−2 changes to +2 after the rank1 shift. Construct the comparison
to the finite complex `ℤ → ℤ² → ℤ` in degrees2,1,0, with
`d₂(n)=(0,2n)` and d₁=0; the degree1 basis is the C₀ edge followed by the
C₁ vertex. Compute H₀=ℤ, H₁=ℤ⊕ℤ/2 and H_k=0 for k≥2. Orient both
critical circles along increasing t. Identify [C₀] with (1,0), the fiber-circle
class with (0,1), and [C₁] with (1,1), using the unstable-interval attachment
and the mapping-torus cell structure. Thus the two sections agree modulo
torsion but differ by the nonzero torsion class. Construct the actual chain
maps and their homology identification in this comparison. The quotient
ℤ²/⟨(0,2)⟩=ℤ⊕ℤ/2 is the Check value of this example.

For the four-component sphere use the unit round S² in ℝ³, height z, and
`f(z)=5z/4−z³`. Put a=√(5/12). Prove that its critical components in
increasing value order are the circle C₀ at z=−a, the south pole S,
the north pole N, and the circle C₃ at z=a. Their negative-normal ranks
are0,2,0,1 and values are `−5a/6,−1/4,1/4,5a/6`.
Use a metric invariant under rotations and meridian reflection, standard
near these components, and compare its meridian flow with the round flow.
Orient both circles by increasing longitude θ and orient ν⁻_(C₃) by +∂_z.
Orient ν⁻_S by dx∧dy in the south-pole chart given by the first two ambient
coordinates. Identify φ:C₃→C₀ by longitude, so φ_*[C₃]=[C₀].
Derive from M.6/M.7 the signed correspondences −φ_* from C₃ to C₀,
augmentation from C₃ to N, and `1↦[C₀]` from S to C₀; the two ends of
the rank-one unstable fiber have forced opposite signs. Construct the
reduction of the full geometric complex to the finite model with ordered
bases `(H₁(C₃),S)`, `(H₀(C₃),H₁(C₀))`, `(H₀(C₀),N)` in degrees2,1,0:
`D₂(a,b)=(0,−a+b)`, `D₁(c,d)=(−c,c)`.
Prove its homology is ℤ in degrees0,2 and zero otherwise, and compare
`(1,1)` with the negative of the outward-oriented sphere fundamental class.
There is no trajectory component that both receives and emits trajectories;
prove that the reduction introduces no higher transfer corrections. This is a different
function from the preceding two-cap example.

**Invariant regular-current specialization.** For a closed smooth symplectic
manifold (M,ω), a smooth circle action preserving ω, its fundamental field X
for the parameter t∈ℝ/(2πℤ), and a smooth real f with df=ι_Xω, assume f is
Morse–Bott with critical components equal to the fixed components. Supply
each negative Hessian bundle with any specified complex vector-bundle
structure on that underlying real bundle. Its complex orientation fixes the
trivialization of the negative orientation line below, and λ_C is even.
Suppose an actual invariant
smooth standard-normal Bott metric has componentwise transverse stable/unstable
manifolds and all iterated endpoint fiber products transverse. Take the fixed
transverse geometric/current presentation of M.4/M.7, with moving chains
transverse to those fixed endpoint maps and all boundary strata, actual
integral pushforward relations and its ordinary integral homology comparison.
Do not infer this invariant regular metric from arbitrary metric genericity.
For a d-dimensional input chain on C, the correspondence to D has dimension
r=d+λ_C−λ_D−1. Prove the nonzero circle fundamental vector survives the
translation quotient (df(X)=0 whereas df(−grad f)<0 on each regular level),
lifts to the source fiber product with the input fixed, and is killed by
the target derivative since D is fixed. For r=0 this forces the domain empty;
for r<0 use transversality emptiness; for r>0 tangential rank is <r. Apply
[GeometricCurrents G2–G3](../GeometricCurrents/README.md)
integral rank-drop and twisted-homology theorems, including the compactified
boundary strata, to prove every nonconstant correspondence pushforward zero.
This is equality in the specified current presentation, not equality of
arbitrary raw parametrized chains. Trivialize the negative orientation
lines by the supplied complex orientations;
even negative ranks make the internal shift (−1)^λ∂ equal ∂. Export
the invariant regular moment-map current differential comparison and its integral
homology consequence, retaining torsion, under precisely these hypotheses.

Construct the obstruction to removing those hypotheses as an explicit compact
projective surface. Consume [ComplexKahlerGeometry K7.1–K7.2](../ComplexKahlerGeometry/README.md)'s
projective affine atlases and normalized Fubini–Study forms, with
∫_(CP¹)ω_FS=1. In CP²×CP¹ construct the incidence surface
`B={([z₀:z₁:z₂],[a:b]) | z₀b=z₂a}` and its projection to CP².
Prove it compact and smooth using the two blowup charts over z₁≠0:
`z₀=u,z₂=uv,[a:b]=[1:v]` and
`z₀=sw,z₂=w,[a:b]=[s:1]`; outside [0:1:0] the projection is an
isomorphism. Identify its exceptional sphere E with CP¹ and prove that the
restriction of `Ω=2π(π₁*ω_FS,2+ε π₂*ω_FS,1)`, 0<ε<1, is a
Kähler form, by positivity of the product form on this complex submanifold.
The circle action is
`([z₀:z₁:z₂],[a:b])↦([e^(it)z₀:z₁:e^(−it)z₂],[e^(it)a:e^(−it)b])`.
Prove it preserves B and Ω and verify, with df=ι_XΩ, the actual moment map
`f=−(|z₀|²−|z₂|²)/(Σ_j|z_j|²)−ε(|a|²−|b|²)/(|a|²+|b|²)`.
The factors2π and the chosen circle parameter are part of this normalization.
At E's lower pole `([0:1:0],[1:0])` (u=v=0) and upper pole
`([0:1:0],[0:1])` (s=w=0), f=−ε,+ε and the (normal,tangent) weights
are (+1,−2) and (−1,+2); prove both ambient Morse indices are2 from the
actual Hessian. The other two fixed points have values −1−ε,+1+ε and
indices0,4. Identify E as a component of the ℤ/2-fixed set. Every invariant
Riemannian metric makes grad f tangent to E; on E the nonconstant negative
trajectories connect its upper pole to its lower pole. Thus W^u∩W^s
contains a real surface although transverse equal-index intersections
would be zero-dimensional and flow-invariant and hence empty. No invariant
Morse–Smale metric exists. Point critical components leave no endpoint-moving
repair. Its integral homology is nevertheless perfect by the even-index
ordinary Morse attachments. This explicit projective example does not
construct a generic symplectic-blowup or Hamiltonian-perfection API.

No moment-map perfection theorem, equivariant Thom/Euler construction or
symplectic-blowup API is an input or a target here: the invariant
regular-current statement above retains every one of its regularity and
presentation hypotheses, supplies no invariant regular Bott metric, and
implies no vanishing of raw parametrized-chain differentials. Its comparison
with ConvexityToric T2's compact moment-map attachment and rational
perfection theorem is a downstream comparison target, on M.7's homology model and
M.8's critical-value filtration (see Downstream consumers).


**Bott differential, cascade complex and orientation transport.**

- The shifted internal differential and trajectory correspondences each have total degree −1, and their sum squares to zero with the displayed Koszul signs.
- The cascade and current constructions carry their own compactification maps, and their comparison respects coefficient transport and continuation.

**Checks.**

- For the sign local system on S¹, the boundary is (−1)−1=−2, so H₀=ℤ/2 and H₁=0; a twice-around chain has coefficient 1+(−1)=0.
- For the two-cap sphere the correspondence (a,b)↦a+b has kernel ℤ(1,−1) and cokernel 0; counting both caps with no relation would incorrectly leave H₁=ℤ.
- For the sheared torus, ∂P+P∂=F gives D₀Φ(x,y)=(∂x+∂Py,−∂y)=ΦD(x,y); the minus sign in the shifted boundary is essential.
- For the Klein bottle, the rank-one shift sends −2 to +2 and ℤ²/⟨(0,2)⟩=ℤ⊕ℤ/2; replacing the negative line by a trivial line would give ℤ².
- For the four-component sphere, D₁D₂(a,b)=D₁(0,−a+b)=(0,0), ker D₂=ℤ(1,1), and ker D₁/im D₂=0.

*Needs:* M.6's trajectory spaces and signs; GeometricCurrents G2–G3's orientation-line currents, interval product and rank-drop theorems; F0.7's moving-chain genericity and endpoint-relative parameter spaces; AlgebraicTopology's local-coefficient cellular comparison; ComplexKahlerGeometry K7.1–K7.2 for the projective obstruction example.

### 1.8 Filtrations and bundle comparison (M.8)

Use Hutchings, §6.4,
pp. 39–41, for the two filtrations; the index-page identification below
requires strict index drop, as stated, and not merely weak self-indexing.
Own the filtered-complex algebra this comparison uses, on Mathlib's native
`SpectralObject` and `SpectralSequence` carriers
(`Mathlib/Algebra/Homology/SpectralObject`, `SpectralSequence`): for a
chain complex of modules with an increasing filtration that is finite in
each chain degree, construct the spectral sequence
`E¹_(p,q)=H_(p+q)(F_pC/F_(p−1)C)` as a spectral object, its pages and
differentials, and prove convergence `E∞_(p,q)≃F_pH_(p+q)/F_(p−1)H_(p+q)`
for the induced image filtration on homology, with naturality under
filtered chain maps and filtered homotopies. Both filtrations below are
finite in each degree, so no unbounded-filtration convergence theorem is
consumed. Construct the critical-value filtration and its
shifted critical-component homology, convergence filtration and extension
data. Construct index filtrations only under the stated index-monotonicity
hypotheses. Weak self-indexing can retain same-index trajectory terms in d₀;
do not identify E₁ with the sum of component homologies in that regime.

For the index filtration, assume every nonconstant trajectory between distinct
critical components strictly lowers the negative-normal rank λ. With total
degree p+q, identify
`E¹_(p,q)=⊕_(λ_C=p) H_q(C;o(ν⁻_C))` and
`d_r:Eʳ_(p,q)→Eʳ_(p−r,q+r−1)` for r≥1.
For a transverse cycle σ on C and λ_C−λ_D=1, prove that the trajectory
space has no broken ends. Identify the D-component of d₁[σ] with
`[F_CD(σ)]`, using M.7's signed endpoint pushforward and orientation-line
transport. For higher pages start with a leading representative x of total
degree p+q, choose corrections `τ_j∈F_(p−j) C_(p+q)`, 1≤j<r, so that
`D(x+Σ_j τ_j)∈F_(p−r) C_(p+q−1)`, and read d_r from that boundary class.
Prove independence of all choices. Fix the page identifications by this
homological representative-boundary convention, and verify the mapping-cone
and reindexing signs against the native carrier's page and differential
conventions.

For the critical-value filtration, group equal values as
`a₀<⋯<a_N`, put all components at a_p in the p-th graded piece, and identify
`E¹_(p,q)=⊕_(f(C)=a_p) H_(p+q−λ_C)(C;o(ν⁻_C))`.
Prove finite convergence in both filtrations as
`E∞_(p,q)≃F_p H_(p+q)/F_(p−1) H_(p+q)`, where F_p on homology is the image
of the filtered subcomplex. Identify the abutment with ordinary homology
through M.7's comparison, and retain the extension data rather than asserting
a canonical direct-sum splitting. Construct a filtered comparison with
[MorseTheory M5](../MorseTheory/README.md#m5-morsebott-normal-bundles-and-attachments)'s
critical-band sequence: compactified unstable flowout sends a chain on C
into `{f≤f(C)}`. Use regular-value buffers between successive critical
levels and compatible relative smooth-chain comparisons to construct the
actual filtered chain maps or zigzag; prove support control in these
neighborhoods. Identify the E¹ map with the negative-bundle Thom map, hence
the spectral sequences and their abutment filtrations.

For M.7's two-cap sphere and its signed correspondence orientations, prove
that the index filtration has
`d₂:E²_(2,0)=ℤ²→E²_(0,1)=ℤ`, `(a,b)↦a+b`.
All other d_r for r≥1 vanish and E₃=E∞. For the critical-value filtration
the same map is `d₁:E¹_(1,1)→E¹_(0,1)` and E₂=E∞. Recover M.7's H₂,H₁,H₀
in both cases. For the torus `S¹×S¹` with `f(θ,φ)=cos θ`, compare M.7's
symmetric and nonsymmetric regular metrics: d₁ vanishes on component
homology, E₂=E∞, and the abutment has H₀=ℤ, H₁=ℤ², H₂=ℤ.

For M.7's four-component sphere, compute the critical-value E¹ grid:
ℤ at `(0,0),(0,1),(1,1),(2,−2),(3,−2),(3,−1)` and zero elsewhere.
The d₁ maps `(1,1)→(0,1)` and `(3,−2)→(2,−2)` are +1 in its chosen bases.
Prove E₂=E∞, with survivors at `(0,0),(3,−1)`.
The top-circle fundamental cycle alone has boundary −[C₀]; construct its
south-pole correction to obtain the actual degree2 cycle of M.7's finite
model. For the index filtration, E¹ has ℤ² at `(0,0)` and ℤ at
`(0,1),(1,0),(1,1),(2,0)`. Its d₁ maps are `c↦(−c,c)` from `(1,0)`
and −1 from `(1,1)` to `(0,1)`. Prove E₂=E∞ with survivors `(0,0),(2,0)`;
the degree2 leading term is now S, corrected by +[C₃]. In the value
filtration the drop-three correspondences induce no surviving d₃: the
zero-chain source and the one-chain target were already killed by d₁.
Compare the two induced filtrations on ordinary homology.

For a smooth bundle π:Z→B with closed fiber over a closed Morse base,
construct the pullback Bott function and its pulled-back base negative
spaces/orientation systems. Choose a Morse–Smale base metric standard on
M.0b's disjoint Morse balls. Choose a smooth Ehresmann connection equal to
the product connection of a local bundle trivialization on each ball;
construct it by relative patching. Take an orthogonal sum metric on Z,
with the horizontal part pulled back from the base and the vertical part
constant in the base coordinate on these balls. Prove that the pulled-back
gradient is the horizontal lift of the base gradient, with the standard-normal
Bott flow required by M.6. Nonconstant projected trajectories strictly lower
the base Morse index. Trivialize the negative orientation line on each
critical fiber using its fixed base negative Hessian space.

Verify M.6's actual pointwise unstable/stable transversality, componentwise
transversality and all iterated endpoint fiber-product hypotheses for this
data. Construct the trajectory-space identification
`𝓜_Z(Z_x,Z_y)≃𝓜_B(x,y)×Z_x` by horizontal lifting, extending it over
compactifications with parallel transport composing on broken strata.
Prove source/target submersivity and the dimension formula
`λ_x−λ_y+dim Z_x−1=dim 𝓜_B(x,y)+dim Z_x`.
On the index E¹ page, identify d₁ with the base Morse differential with
coefficients `L_q(b)=H_q(Z_b;ℤ)` and parallel transport along base paths.
Pin its signs against M.7's product differential, including its F_CD sign
and the orientation-line/fiber-product reorderings. Construct here the
base Morse comparison for arbitrary integral local systems using AT's
local-coefficient cellular/singular maps, without a freeness or flatness
assumption. Deduce `E²_(p,q)=H_p(B;L_q)`, naturally under changes of the
chosen critical-fiber orientation trivializations.

Build the actual filtered chain comparison between this Bott complex and
the singular chains of Z filtered by the preimages `π⁻¹(B^(p))` of the
skeleta of M.4's unstable-cell CW structure on B. The lifted unstable
flowout over x lands over the closure of its base cell. Construct
support-controlled comparisons through compatible neighborhoods of the base
skeleta, rather than assuming an unrestricted current-to-singular comparison
preserves arbitrary closed supports. Identify the E¹ relative fiber/Thom
maps and the E² local systems, prove naturality from E² onward and agreement
of the abutment filtration. This uses M.4–M.7, AT's local-coefficient
cellular/singular comparison and the finite-filtration spectral sequence
owned above; no Serre spectral sequence of another roadmap is an input, and
a point-fiber specialization of a later DG-coefficient theorem is not an
input to M.4. The identification of this skeletal-filtration sequence with
the Serre spectral sequence as constructed by DGFloer Layer 1 is a downstream comparison target (see Downstream consumers).

Include `SU(2)→SU(3)→S⁵` with block inclusion `B↦diag(1,B)` and projection
`A↦Ae₁`, constructing its smooth local trivializations. Pull back a standard
height function on S⁵: the two critical fibers are S³ with indices0 and5.
Compute H_*(SU(3);ℤ), equal to ℤ in degrees0,3,5,8 and zero otherwise,
by collapse for degree reasons, with no additive extension ambiguity.
The ring structure `H*(SU(3);ℤ)=Λ_ℤ(x₃,x₅)` is not computed here: it uses
the multiplicative cohomological Serre sequence of DGFloer Layer 1, a
consumer of this layer, whose comparison with M.9a's cup product is a downstream target.


**Finite filtrations and bundle comparison.**

- The page differential has bidegree (−r,r−1), is natural under filtered maps, and converges to the associated graded of the image filtration on homology.
- The bundle comparison identifies the E² local system and the abutment filtration; it does not assert a canonical splitting of that filtration.

**Checks.**

- The two-cap sphere has index-filtration differential d₂:ℤ²→ℤ, (a,b)↦a+b, with kernel ℤ and cokernel 0; in the value filtration the same map is d₁.
- For a point fiber the local system is ℤ in degree 0 and zero otherwise, so E²_(p,0)=H_p(B;ℤ); a nonzero fiber-degree row would be spurious.
- For SU(2)→SU(3)→S⁵ the four nonzero E² entries have total degrees 0,3,5,8; all potential differentials have zero target, giving four ℤ groups and no additive torsion.

*Needs:* M.7's Bott complex and comparison; M.4's unstable-cell CW structure; Mathlib's `SpectralObject` and `SpectralSequence` carriers; MorseTheory M5's critical-band sequence; AlgebraicTopology's local-coefficient cellular/singular comparison; M.0b's standard base metrics for the bundle construction.

### 1.9 Products and duality (M.9)

Hutchings, §3, Exercises 2, 4 and 5,
p. 18, gives the Morse-comparison route to Künneth and oriented
Poincaré–Lefschetz duality. The integral Tor and arbitrary local-system
comparisons here additionally use AlgebraicTopology Stage 5 item 1
and Stage 6 items 1–4; the nonorientable statement retains the ambient
orientation local system. Those exercises alone do not supply these
coefficient extensions or their geometric chain maps. Construct the signed
product complex and
its actual chain comparison for product Morse data. Prove Künneth with
Tor over ℤ and the local-coefficient variants. Identify opposite-function
orientation lines and the dual complex with the correct dimension shifts,
using the ambient orientation system for nonorientable manifolds. Prove
compatibility with AT products, Poincaré and relative duality, rather than
identifying only abstract homology ranks. Compare the Morse Euler/index
proof with CC C2.3's oriented Euler pairing after the ordinary comparison
is available; the comparison with the orientation-free Poincaré–Hopf
theorem of MorseNovikov N7 is a downstream comparison target.

With homological grading |x|=ind_f(x) and ordered factors 1 then 2,
choose product unstable orientations Wᵘ(p₁) followed by Wᵘ(p₂). The product
trajectory boundary then has the convention
`∂(x⊗y)=∂x⊗y+(−1)^|x| x⊗∂y`: in the second-factor term its flow direction
passes the |x|-dimensional first factor. Keep this sign with the integral
orientation-line and Tor comparison above.


**Product and opposite-function complexes.**

- The tensor differential uses the first factor degree in its Koszul sign and agrees with the geometric product orientation.
- Opposite-function comparison reverses index and includes the ambient orientation local system; the integral product comparison retains Tor.

**Checks.**

- For |x|=1, ∂x=a, ∂y=b, the mixed terms in ∂²(x⊗y) are a⊗b−a⊗b=0; using a plus sign twice gives 2a⊗b over ℤ.
- For f on an n-manifold, a critical point of index i has opposite index n−i; at a minimum in dimension 2 these are 0 and 2.
- On ℝP², H₂(ℝP²;ℤ)=0 but H⁰(ℝP²;ℤ)=ℤ; untwisted integral duality would fail, while the orientation-twisted top homology is ℤ.

*Needs:* M.3–M.5; AlgebraicTopology Stage 5 item 1 and Stage 6 items 1–4; CharacteristicClasses C2.3's oriented Euler pairing; M.6's orientation lines for the nonorientable statement.

### 1.9a Geometric Morse cup product (M.9a)

On any closed smooth X, including
nonorientable X, construct the ordinary cochain complex
`C^k_M(f;R)=Hom_Z(CM_k(f;Z),R)` for a commutative coefficient ring R,
with `δa=a∘∂`. Use M.3's integral orientation lines and actual coefficient
change, not `Hom(H_*(X),R)` in place of cohomology. M.9's Cartesian-product
complex and Künneth comparison are inputs; this construction owns the
internal cup product. It precedes any symplectic quantum deformation.

For one fixed standard-near-critical Morse–Smale datum construct perturbed
Y-flow spaces: the root half-trajectory has limit p0 at −∞ and two ordered
leaf half-trajectories have limits p1,p2 at +∞; their finite endpoints
agree at the vertex. Every edge solves `γdot=−grad f+Y_e(t,γ)`, with
smooth time-dependent perturbations supported in a fixed finite interval
next to the vertex and zero on the asymptotic tails. Fix the vertex time;
there is no simultaneous translation quotient. Constant tails are allowed.
Build the actual perturbation spaces and endpoint maps. Independent
localized variations on the leaf cores give the evaluation directions
needed for transversality to the vertex diagonal; prove the linearized
surjectivity and relative parameter theorem using F0, including every
broken stratum and prescribed regular face collar. Using the unperturbed
stable sets for two identical leaf data does not give that theorem.
The regular dimension is `ind(p0)−ind(p1)−ind(p2)`.

Orient the diagonal chain correspondence by the source unstable
orientation and the ordered coorientations of the two target stable
manifolds. The normal coorientation of W^s(p_i) is transported from
M.3's oriented unstable space at p_i; construct that transport and its
broken-face comparison. At the finite matching time transport the root
unstable orientation and both stable-normal coorientations by the
corresponding finite-core flow diffeomorphisms, retaining these transports
on all broken and relative faces. For the matched space use the kernel-first
exact sequence from the source unstable tangent to the ordered target
stable-normal spaces, with the quotient map induced by the endpoint
maps. This uses cooriented stable cells rather than an orientation of TX;
prove independence of charts and the orientation-line version on
nonorientable X. Compare the resulting signs with M.3 and the ordered
M.9 tensor differential. Prove compactness, finite rigid counts and the
one-dimensional oriented boundary formula by M.1–M.2 gluing and finite-core
ODE estimates. Dualize the resulting geometric diagonal chain map
`CM_*(f)→CM_*(f)⊗CM_*(f)` to obtain the R-bilinear degree-zero product,
using the ordered tensor evaluation. Prove
`δ(a cup_M b)=δa cup_M b+(-1)^|a| a cup_M δb`.

Construct the two three-leaf metric-tree families: their zero-length
internal edge is the same four-valent matching problem, while the
infinite-length ends are the two broken binary products. Choose
perturbations that agree at the collapsed vertex and on already regular
broken faces; construct their extensions, uniform finite-core bounds,
compactification and gluing before counting. Their oriented interval
and ordinary trajectory-breaking faces give the degree−1 cochain
homotopy for associativity. Construct the leaf-exchange family and its
Koszul `(-1)^(|a||b|)` comparison, and fixed-end continuation families
showing independence of the Morse datum and perturbations on cohomology.
No strictly associative or strictly commutative chain product is asserted.
With canonical index-zero orientations the sum of the minimum dual
cochains is the unit cycle; prove its two unit homotopies and transport
it under other unstable-orientation choices. Work componentwise, with
the empty/zero-dimensional cases given by the actual finite point model.

Use M.4's actual Morse/singular maps and M.9's cross-product comparison
to construct a chain homotopy between this counted diagonal and the
singular diagonal followed by the Alexander–Whitney map. Deduce a natural
unital graded-ring isomorphism with AT's ordinary H^*(X;R), compatible
with coefficient change, orientation change and continuation. Include
the integral exterior ring of the two-torus, and the mod2 projective-plane
ring `F2[x]/(x^3)`, |x|=1, together with the integral torsion comparison;
additive ranks alone do not check these products. The downstream comparison with HFO H7's symplectic Morse-incidence
construction identifies its constant-class endpoint with this ordinary
Morse product; it is a comparison target, not an input here. Construct these finite
flow-tree and diagonal comparisons following the perturbed-trajectory
route of [Mescher, §§1–5 and AppendixA](https://arxiv.org/html/1611.07916v1),
with the stated degree/normal-orientation conversion to M.3. The source's
oriented-manifold treatment does not supply the nonorientable comparison
without the coorientation argument required here.


**Morse cochains and the counted cup product.**

- The counted diagonal dualizes to the degree-zero bilinear product satisfying the cochain Leibniz law and continuation naturality.
- The tree families provide associativity, leaf-exchange and unit homotopies, and the singular comparison identifies the induced unital graded ring.

**Checks.**

- On an oriented two-torus choose a,b of degree 1 with a cup b evaluating to 1; b cup a evaluates to −1, and a²=b²=0.
- On ℝP² with 𝔽₂ coefficients, x²≠0 in degree 2 while x³=0; an exterior algebra on x would give the wrong square.
- For two isolated points, degree-zero cochains are R×R with unit (1,1), and (1,0)(0,1)=(0,0); summing components before multiplying would lose this distinction.

*Needs:* M.3's orientation lines; M.4's Morse/singular maps; M.9's product complex; F0.3's parameter transversality for the perturbed flow trees; M.1–M.2's gluing; AlgebraicTopology's cup product and Alexander–Whitney map.

### 1.10 Witten comparison (M.10)

On closed manifolds construct
`d_t=e^(−tf)d e^(tf)=d+t df∧`, its formal adjoint and self-adjoint Witten
Laplacian on CKG K5a's real form-bundle Hilbert/Sobolev carrier (Witten,
*Supersymmetry and Morse theory*, J. Differential Geom. 17 (1982), §2, by locator). Compute
in an orthonormal frame
`Δ_t=Δ+t²|df|²+t Σ_(i,j)Hess f(e_i,e_j)[e^i∧,ι_(e_j)]`,
where `[a,b]=ab−ba` (Witten §2). Work first with Morse–Smale standard metrics of
M.0b, Euclidean near critical points. For arbitrary smooth Morse–Smale
metrics prove the semiclassical localization and integration-map comparison
by the local Hessian/quadratic-operator approximation with controlled Taylor
remainders. M.5 then identifies the resulting Morse cohomology groups;
it does not transfer an eigenvalue statement between metrics. The model `f=fp−|x⁻|²+|x⁺|²` has Hessian
eigenvalues±2, so derive the factor-of-two conversion from half-quadratic
models. No orientation is required: use K5a's orientation-twisted Hodge
star and its density formal adjoint. Prove the harmonic-oscillator local model, uniform
localization estimates, low-energy cluster rank equal to the critical
counts and a linear-in-t gap above it (the model and the resulting Morse
inequalities: Witten §2; the localization estimates and the gap:
Helffer–Sjöstrand, *Puits multiples en mécanique semi-classique IV: étude du
complexe de Witten*, Comm. Partial Differential Equations 10 (1985), 245–340,
by locator). On the small complex construct
`I_t(ω)(p)=∫_(D(p))e^(tf)ω` by M.4's compactified evaluation/integration,
prove its cochain identity and its eventual isomorphism with the real
Morse cochain complex (Helffer–Sjöstrand's comparison of the low-lying
spectral subcomplex with the Morse complex, by locator). Identify de Rham/singular comparison and the
Morse inequalities through the same maps. These semiclassical estimates
are new targets; K5a supplies the generic closed elliptic realization.

**Witten differential and integration comparison.**

- The conjugated differential squares to zero, and the Witten Laplacian uses the density adjoint on the stated Sobolev domain.
- The small spectral subcomplex maps to the Morse cochain complex by the weighted integration map, with the stated eventual isomorphism and metric hypotheses.

**Checks.**

- For f=x² in one dimension, the degree-zero model is −∂²+4t²x²−2t; applying it to e^(−tx²) gives 0, fixing the Hessian sign.
- On degree-one forms for that same minimum the scalar operator is −∂²+4t²x²+2t, so e^(−tx²)dx has eigenvalue 4t rather than 0.
- For f=−x² the zero mode is e^(−tx²)dx in degree 1, agreeing with Morse index 1; for t=0 both conjugated differentials reduce to d.

*Needs:* ComplexKahlerGeometry K5a's Hilbert/Sobolev form carrier and orientation-twisted Hodge star; M.0b's standard metrics; M.4's compactified integration; M.5's continuation for the metric comparison; DifferentialGeometry Layer 8's de Rham comparison; Witten (1982) §2 and Helffer–Sjöstrand (1985) (sources, by locator).

### Examples

- The round sphere with two maxima, one saddle and one minimum (M.3): the signed differential and H₂=ℤ generated by the signed difference of the maxima.
- The torus with f=cos θ (M.7): the symmetric and the sheared regular metric give the same component homology H₀=ℤ, H₁=ℤ², H₂=ℤ through different chain correspondences.
- The Klein bottle and the four-component sphere (M.7–M.8): twisted orientation lines, H₁=ℤ⊕ℤ/2, and the two spectral-sequence grids with their survivors.
- SU(2)→SU(3)→S⁵ (M.8): the additive computation H_*(SU(3);ℤ)=ℤ in degrees 0, 3, 5, 8.
- The circle continuation counterexamples (M.5): continuation I against tracking S, a slice-wise Morse–Smale path that is not admissible, and strict composition failing with chain homotopy K=−I.

### Dependencies

MorseTheory M1–M6; DifferentialGeometry Layers 2, 3, 8 and 10; AlgebraicTopology Stages 5–6 and its local-coefficient cellular comparison; GeometricCurrents G1–G3a and G4a; ComplexKahlerGeometry K5a and K7.1–K7.2; CharacteristicClasses C2.3; Mathlib's chain complexes, singular homology and spectral-sequence carriers. Within this roadmap: F0.S, F0.0, F0.3, F0.4 and F0.7 for genericity and transversality, F1.4 for determinant lines.

## Layer 2: the nonlinear-analysis substrate

### 2.1 Sharp finite-dimensional Sard (F0.S)

For finite-dimensional real normed spaces E and F of dimensions m and n,
an open set U⊆E, and a C^k map f:U→F with integer k>max(m−n,0), prove
that the image of {x∈U | Dfₓ is not surjective} has additive Haar measure
zero. The native signature is `sharp_sard`. For m=n use Sard, Theorem 4.1,
p. 885; for m>n use Theorem 7.2, p. 889, in *The measure of the critical
values of differentiable maps* (1942). For m<n prove the entire image
null by C¹ local Lipschitz bounds and countably many compact cubes:
a mesh of side δ in an m-cube has O(δ^(−m)) pieces, and their images
have total n-volume O(δ^(n−m)), tending to zero. This treats all
non-surjective derivatives, not only rank below min(m,n).

Prove the chart-transfer theorem for C^k maps between Hausdorff
second-countable finite-dimensional real boundaryless manifolds: in
every target chart the critical-value set is Lebesgue null. Use a
countable source-chart cover and locally Lipschitz chart transitions;
no choice of a global target measure is needed. Include open subdomains,
zero-dimensional models and the smooth specialization.

*Needs:* native finite-dimensional `fderiv`, `ContDiffOn`, additive Haar
measure, local inverse and implicit-function theorems, Taylor estimates,
Fubini and countable subadditivity; DifferentialGeometry §10.2's chart
null-set convention. A proof route is Sard's rank stratification and
finite-order estimates, followed by this chart comparison.

**Checks.**

- For the constant map ℝ³→ℝ at k=3, m−n=2<3, the critical image is {0}
  of measure zero; the native sufficient bound would demand 3≥10.
- For t↦(t,0) from ℝ to ℝ² at k=1, every derivative is nonsurjective
  and the image line has area zero; rank below min(1,2) would miss every point.
- For ℝ⁰→ℝ⁰, the unique derivative is surjective, so the critical image
  is empty and has measure zero. For ℝ⁰→ℝ its image is one point, also null.
- For f=id on ℝ and for U=∅, the critical image is empty in both cases;
  no positive-volume critical image is introduced by extending f outside U.

### 2.2 Generic Fredholm maps, sections and determinant lines (F0.0)

Work on real
Banach model spaces with the actual normed-space and completeness instances,
and on Hausdorff Banach manifolds and Banach bundles with the stated C^k
charts and trivializations. Retain separability/second countability where
used for countable chart covers, and prove second countability of each actual
universal zero set before its parameter theorem. Start the generic theorem
in boundaryless charts; later relative, boundary and corner applications must
construct their face/collar adapters with all their prescribed data. No
finite-dimensionality of the ambient Banach model is imposed.

Consume Mathlib's `ContinuousLinearMap.IsFredholm`, `FredholmPackage`, closed
range/complement and smooth inverse/implicit-function theorems. Consume
`TauCeti.Analysis.Fredholm.NormalForm`'s `normalFormOpenPartialHomeomorph`,
`obstructionMap`, `obstructionSlice`, reconstruction identity and finite-order
smooth-inverse comparisons. Consume `Fredholm.Proper`'s actual local properness
on a sufficiently small closed neighborhood and its locally compact level sets;
this is not global properness or a compactness theorem for Floer solutions.
Existing Fredholm/index, direct-sum, perturbation and continuous-family/path
index APIs are suppliers, not targets to reconstruct. Use the smooth inverse
theorem for a C^k map, not an analytic-only inverse theorem.

Reuse `TauCeti.isMeagre_image_criticalPoints_of_isFredholm` and
`dense_compl_image_criticalPoints_of_isFredholm` on open subsets of real Banach
spaces within their actual hypotheses: complete source and target, second
countable source, pointwise C^n regularity and Fredholm derivative, and
`n >= (dim ker Df_x)^2 + 1` at every point. The native smooth case satisfies
every finite pointwise bound, even without a uniform kernel-dimension bound.
Likewise reuse `LevelSet.GlobalParametric` and
`Geometry.Manifold.VectorBundle.Section.Parametric` for their current
kernel-bound regular-parameter theorems, actual intrinsic section
linearizations, true zero-set countability, complete model/parameter/fibre
spaces and fixed-variable Fredholm plus total-surjectivity hypotheses. Reuse
their regular zero-manifold/tangent-kernel APIs where the stated smooth bundle,
nonzero regularity and nonnegative dimension/index premises apply. These
native statements do not by themselves supply the sharp finite-order result.

Own the sharp extension `sharp_sardSmale`: a C^k Fredholm map of integer index i has residual
regular values at `k > max(i,0)`. More generally retain that pointwise inequality
when indices differ between components; an index upper bound may give a uniform
budget. Here k is a finite integer; keep the smooth specialization as well.
The acceptance statement uses native `mfderiv` and `ContinuousLinearMap.IsFredholm`,
with complete real Banach models, Hausdorff boundaryless C^k manifolds and
second-countable source. Its positive integer k and pointwise integer
kernel-dimension minus cokernel-dimension bound express the same inequality.
Regularity means surjectivity of the native bounded derivative. Apply F0.S
at k>max(dim source−dim target,0), including its zero-dimensional and
open-domain cases. Do not replace this with the native quadratic bound or
infer kernel dimension from Fredholm index zero.

Use Smale, An Infinite Dimensional Version of Sard's Theorem,
Theorem (1.3), p. 862, and its local proof, pp. 862–863. Its connected,
countable-base formulation is applied chartwise; source second countability
gives the countable union, and the local proof uses no global countability
of the target. Use the native FredholmPackage normal form `(x,z) -> (x,g(x,z))`, with z in
the finite kernel and g in the finite cokernel, on the actual open coordinate
domain. Prove the derivative/surjectivity and integer-index comparisons
through its smooth inverse and bounded linear coordinate maps. For each fixed
x, the slice has dimension difference i, so sharp finite-dimensional Sard
gives a critical-value set with empty interior. Prove this in the coordinate
neighborhoods where the native maps actually agree; a total inverse outside
its partial-homeomorphism domain has no such entitlement. For closedness,
restrict the critical locus to a smaller closed neighborhood on which native
local properness applies. Prove relative closedness of the critical locus by
the finite-block derivative comparison and openness of surjectivity. A
convergent sequence of image points lies in a compact set, so local properness
gives a source subsequence and a critical limit. Equivalently carry out the
compact finite-kernel cube argument with closed pieces strictly inside the
chart. Combine closedness with the slice empty-interior statement, then use
countably many such neighborhoods to make all critical values meagre. Prove
the chart-change and actual zero-set localization comparisons. No Haar-null
Sard theorem in infinite dimensions or arbitrary-index C1 genericity is claimed.

The constructions above have the following compatibility laws.

- The stabilized determinant charts identify fibers with det ker T tensor (det coker T)*, and changes of stabilizer satisfy the cocycle and pullback laws.
- Orientation-cover transport composes along paths; a linear map of determinant fibers additionally retains its chosen connection or trivialization.

**Checks.**

- For f=id on ℝ, kernel and cokernel dimensions are both 0, so index=0;
  k=1 passes 1>0 and the critical-value set is empty.
- For f(t)=(t,0) into ℝ², kernel dimension is 0 and cokernel dimension
  is 1, so index=−1. Every point is critical and the image line has
  empty interior and is closed, hence meagre; a negative-index regular fibre is empty.
- For the zero map ℝ³→ℝ, kernel and cokernel dimensions are 3 and 1,
  so index=2; k=3 passes 3>2 while k=2 fails. The critical-value set
  is {0}, a nowhere-dense set, and kernel dimension is not the index.


For sections with split-surjective vertical differential at their zeros,
construct the zero manifold and tangent kernel using the native Banach IFT; in the Fredholm case
compare it with the existing finite-dimensional level-set charts. A regular
Fredholm fibre of negative index is empty; prove that branch rather than
force a natural-number dimension chart. For a universal linearization `L.coprod B`, with fixed-variable L Fredholm and total
map surjective, consume `TauCeti.parameterProj`, its exact sequence, kernel and
cokernel identifications, surjectivity criterion, Fredholm and index theorems.
Construct the actual nonlinear projection/tangent and bundle-trivialization
comparisons with that SAME linear projection, including finite parameter,
incidence and end constraints. Where a localized annihilator argument only
shows surjectivity modulo range L, use its closed finite-codimension range,
lift a finite-dimensional cokernel basis through B and combine this lifting
with L's bounded complement inverse to get a bounded right inverse for the
total map. Prove its split kernel before the section IFT. This uses the native
Fredholm splitting and parameter algebra, not a new competing generic engine.
First establish the actual C^k universal section/projection and its index;
only then apply the appropriate native or sharp theorem. Smooth parameter
choices require their own density, openness and approximation/Baire argument
in the specified topology; intersecting a Banach residual set with C-infinity
is not that argument.

Construct the reusable real determinant line (Zinger, arXiv:1304.6368v4,
Theorem 1, p. 14, §4.3, pp. 49–54, and §§5.1–5.2, pp. 55–62,
for stabilization, overlap and dualization comparisons)
`det ker T tensor (det coker T)^*` on the native Fredholm operator carrier.
For an operator-norm-continuous family, choose a finite-dimensional target
stabilizer S at a base point and make `T plus inclusion_S : E directSum S -> F`
surjective nearby. Prove that its finite-dimensional kernels form a vector
bundle of locally constant rank, with the regularity of the supplied family,
using bounded complement inverses and native splitting/IFT. Tensor its top
exterior power with `(det S)^*`, and compare each fibre to the original
determinant through the kernel/stabilizer/cokernel exact sequence. Prove
stabilizer independence, continuous/smooth transition maps, the line-bundle
cocycle and family/pullback naturality. For composition use the actual six-term
kernel/cokernel exact sequence; prove the ordered determinant isomorphisms,
iterated associativity, dual/adjoint comparisons, direct sum with index parity
and every Koszul permutation sign. Reuse the native index and family APIs;
construct the determinant/family comparison interfaces still needed here.

Construct canonical transport of ORIENTATIONS along continuous Fredholm paths
(and hence along C1 paths) by lifting to the orientation double cover of this
line bundle. Prove identity, reversal, concatenation and endpoint-relative
homotopy laws, with the chosen initial orientation retained. A line bundle alone
does not select a canonical linear isomorphism between its endpoint fibres:
actual linear parallel transport must carry a chosen connection or
trivialization and its change-of-choice law. Do not infer such linear transport
from orientation transport. F1.4 consumes this single abstract determinant
package and owns its CR-domain, translation/parameter and analytic gluing
comparisons. InstantonFloerTheory IF3-IF4 owns the corresponding cylindrical
ASD operator, gauge and analytic gluing comparison. Neither CR estimates nor
ASD compactification nor a later Floer count is a premise of the abstract API;
DGFloer's domain/cap/seam applications pull back these same generic interfaces.

*Needs:* the native Fredholm splitting and local inverse theorem for finite
stabilization; finite-dimensional exterior powers and exact-sequence
orientations; the orientation double cover for path lifting. A connection
or trivialization is an additional input only for linear fibre transport.

**Checks.**

- The identity on ℝ has zero kernel and cokernel, so its determinant is
  Λ⁰(0)⊗Λ⁰(0)*≅ℝ; identity orientation transport acts by +1.
- Two successive orientation reversals act by (−1)(−1)=+1, agreeing
  with the orientation-cover concatenation law.
- On a trivial real line, multiplication by 1 and by 2 both preserve
  orientation but send 1 to different vectors. The orientation double
  cover determines neither scalar; linear transport requires extra data.

The strip-operator and moduli-space dimension/index package uses F1's
`partial_s - A(s)` convention and F1's independent linear estimates. Finite
C^ell almost-complex parameter spaces retain the actual derivative budget:
for an index upper bound N>=0 take k>=N+1 and choose ell>=k+r+1 at Sobolev
order r, then prove the universal section and regular projection are C^k
before applying Sard-Smale. Keep N,r,k,ell and every Sobolev embedding/trace
inequality explicit; stronger losses in an application remain its hypotheses.
The numbered applications below retain their separate fixed-function,
low-regularity, relative-smooth and finite-order statements.

### 2.3 Function spaces and generic Morse functions (F0.1)

Construct the actual C^k function and symmetric-tensor Banach spaces
on compact manifolds for finite integer k, prove positive metrics form
an open subset, and construct endpoint-fixed parameter-path spaces.
Give finite-atlas norm equivalence, evaluation/composition regularity,
localized perturbations and smooth density. C∞ is represented as the
compatible smooth category, not called a Banach space.
For every compact Hausdorff second-countable finite-dimensional smooth
real manifold X without boundary and integer k≥2, prove that the C^k
functions with nondegenerate Hessian at every critical point form an
open dense, hence residual, subset of this C^k function space. State the
property using finite-order `ContMDiff` and native
`IsManifoldNondegenerateCriticalPoint`; native `IsMorse` includes C∞
smoothness and is equivalent to this property only after separately
assuming smoothness. Construct the universal cotangent-bundle section
`S(f,x)=df_x` over C^k(X,ℝ)×X. Prove it is C^(k−1), compute its
intrinsic zero linearization
`D S_(f,x)(h,v)=dh_x+Hess_x(f)(v,−)`, and prove split surjectivity by
compactly supported chart perturbations realizing arbitrary covectors.
The x-linearization has equal finite-dimensional source and target and
Fredholm index0. Construct the universal C^(k−1) zero manifold and its C^(k−1) parameter
projection, and prove the projection's kernel/cokernel/index comparisons with the
native `parameterProj` model. Prove separability and second countability
of the C^k function space and pullback-bundle total space, and construct
a countable atlas for the zero locus, from the finite-atlas jet norms
and separable C⁰ section spaces on the compact chart sets. Apply this
lane’s sharp generic-section/Sard–Smale
theorem at index0 with the actual regularity k−1≥1. Prove openness
separately by C² persistence near the finitely many critical points
and a uniform positive lower bound for |df| away from those neighborhoods.
Compare this argument with native C² linear-perturbation Sard and finite
chart patching. Build the function-space and generic-section floors
independently of this Morse application; no metric/trajectory genericity
theorem or Morse approximation is an input. On smooth functions compare
the resulting finite-C^k open dense sets with MorseTheory M3's smooth
approximation theorem, without inferring a residual theorem on a smooth
subspace merely by intersection. Include empty and zero-dimensional X.

The constructions above have the following compatibility laws.

- The finite-jet norms are equivalent under the stated atlas and transition controls, and compatible jets form a complete space.
- Evaluation and differentiation have the stated finite-order regularity, and the universal derivative detects the native nondegenerate-critical-point predicate.

**Checks.**

- On S¹, f_ε(θ)=cos³θ+ε cos θ has degenerate critical points at θ=±π/2 for ε=0 (f″=0 there) and only nondegenerate ones for every small ε≠0: the Morse set is dense but not everything.
- cos θ stays Morse under every C²-small perturbation, but a C¹-small perturbation can create a degenerate critical point near θ=0, so openness holds in C^k only for k≥2, as the hypothesis k≥2 states.
- For X=∅ every function is Morse and the zero set of the universal section is empty; for X a point the unique function value has the point as a critical point with vacuously nondegenerate Hessian, so the dense-open set is the whole space.

*Needs:* F0.0's sharp Sard–Smale at index 0; Tau Ceti `parameterProj` and the parametric section APIs; native `IsManifoldNondegenerateCriticalPoint`; MorseTheory M3's smooth approximation for the comparison.

### 2.4 Trajectory path charts and asymptotically hyperbolic Fredholm theory (F0.2)

Construct `W¹,²` path charts about fixed asymptotic reference paths,
tangent-section charts and the L² bundle. Use normal/exponential charts,
metric comparisons, trace and exponential asymptotics with explicit
weights when needed. Define the gradient-trajectory section and compute
its full vertical/universal linearization and differentiability class.
Prove the Fredholm/splitting estimates from F1 before applying the
section IFT; an annihilator-zero calculation alone gives only dense range.
For fixed C^(k+1) f and C^k g, k≥1, separately construct the W¹,²→L²
trajectory section using a fixed smooth auxiliary metric and connection,
independent of g, for its path charts and ∇_t. Choose C⁰-small chart
neighborhoods whose ranges stay in specified compact coordinate subsets
along the reference path, with uniform asymptotic chart controls. Prove
C^k regularity by W¹,²→C⁰ and uniform continuity of derivatives of
V=−g⁻¹df through order k on those sets. Its linearization is
∇_t−∇^aux V, with connection/trivialization terms explicit; do not use
the exponential chart or Christoffel regularity of a merely C¹ g.
Prove exponential asymptotics and the continuous-coefficient
asymptotically hyperbolic Fredholm/splitting theorem, including weighted
choices below the endpoint spectral gaps. At k=1 these are C¹ path
charts/sections, not a license for a high-index Sard–Smale projection.
The finite-window proof of item4 owns metric genericity at this endpoint.
Construct the reusable finite-dimensional version for bounded continuous
matrix coefficients A(s) with hyperbolic limits: ∂_s−A:W¹,²→L² is
Fredholm, with closed/split range, adjoint-ODE identification and index
dim E^u(A_−)−dim E^u(A_+). Use half-line Green operators for the step
limits, finite-dimensional trace matching and compact coefficient
perturbations; construct the local compact-inclusion estimate. Include
weights below the limiting spectral gaps. This target does not impose
self-adjointness or a derivative of A, and does not redefine F1's
self-adjoint spectral-flow or CZ conventions.


**Trajectory charts and linearized section.**

- The chart transition maps preserve the asymptotic conditions and the section linearization includes the chosen auxiliary connection terms.
- The asymptotically hyperbolic operator has closed split range and the stated unstable-dimension index with weights below the gaps.

**Checks.**

- For A(s)=−tanh s the unstable endpoint dimensions are 1 and 0, so index=1 and ker(∂s+tanh s)=ℝ sech s.
- For A(s)=tanh s they are 0 and 1, so index=−1, kernel 0 and cokernel ℝ sech s.
- For A=0 the limiting gap is 0; translated and dilated unit-L² bumps have derivative norm tending to 0, so the hyperbolic Fredholm conclusion does not apply.

*Needs:* F1.1's Sobolev adapters and F1.3's asymptotically hyperbolic Fredholm theory; F0.0's section implicit-function theorem; M.0a's exponential asymptotics.

### 2.5 Universal zero sets and the regular-parameter projection (F0.3)

Construct universal zero sets and the regular-parameter projection,
prove closed/split range and the kernel/cokernel/index comparison with
the native `parameterProj` linear model. Prove surjectivity by localized
metric variations along a nonconstant trajectory and F0.2's adjoint-ODE
identification: an adjoint solution vanishing on an open interval vanishes
identically, by uniqueness for the linear adjoint equation. Separate constant trajectories and
endpoint-fixed neighborhoods. Apply sharp Sard–Smale under the actual
finite-order inequality; these universal-section results feed the
metric-genericity theorem of item4 and the surface-section theorem of
item5, rather than independently owning those conclusions. For
gradient sections on W^(r,p) paths use finite C^ℓ metrics and C^(ℓ+1)
functions, choose ℓ≥k+r+1, and prove C^k universal-section/projection
regularity with this derivative budget before applying Sard–Smale.
The low C¹ metric theorem in item4 uses finite-window arguments instead.

**Universal zero manifold and parameter projection.**

- The tangent projection is identified with the native linear parameter projection, with its actual kernel, cokernel and index.
- The parameter space, derivative budget and endpoint constraints enter the section regularity and split-surjectivity hypotheses explicitly.

**Checks.**

- For s(x,p)=x−p on ℝ², its zero set is x=p and projection to p has derivative 1, index 0 and zero kernel.
- For s(x,p)=p with x∈ℝ, the zero set is p=0 and its projection has kernel dimension 1 and cokernel dimension 1, hence index 0 but is not surjective.
- For s(x,p)=0 into ℝ, the total derivative is 0 and not surjective; the zero set has dimension 2 rather than the regular expected dimension 1.

*Needs:* F0.0; F0.2's trajectory sections and adjoint-ODE identification, with uniqueness for the adjoint equation; Tau Ceti `parameterProj`.

### 2.6 Fixed finite-regularity Morse functions and relative Morse–Smale genericity (F0.4)

Let X be a compact smooth
Hausdorff second-countable boundaryless manifold, k≥1 an integer, and f
a fixed C^(k+1) function whose critical points have nondegenerate Hessian.
Use native finite-order `ContMDiffRiemannianMetric` for C^k metrics; the
hypotheses on f are stated separately, since native `IsMorse` includes
smoothness. Prove the fixed finite-regularity Morse–Smale residual theorem: the metrics
making all stable/unstable intersections transverse contain a countable
intersection of C¹-open dense sets in the C^k metric Banach cone.
Consume item1's finite-atlas C^k tensor Banach space, norm equivalence
and completeness. Prove its separability and second countability and
the C¹-continuity of compact stable-graph pieces and finite-time
level-hitting maps used by this proof.
No prescribed smooth Morse-coordinate metric germs are part of this
finite-regularity theorem: finite-order Morse coordinates can lose a
derivative. All-corner compactification remains in M.0b's smooth branch.
Compare this direct proof with item3's alternative universal-section
route where its Sard–Smale budget holds. The proof here does not consume
that route; item3 also supplies the surface and Bott genericity inputs.

Construct density by regular-level flow slabs. Put α=−df and, off the
critical set, a=α(V)>0 for V=−grad_g f. In C^(k+1) f-adapted coordinates
τ=f(x₀)−f, normalize Y=V/a=(1,B). Approximate only the transverse C^k
coefficient B by a smooth one in a smaller slab, with cutoffs retaining
τ-velocity1. Its inner smooth Euclidean flowbox, transported back through
the C^(k+1) coordinate map, has C^k differential. For an endpoint C^k
diffeomorphism h close to id use the explicit displacement isotopy
h_τ(z)=z+ρ(τ)(h(z)−z). Prove its inverse is C^k and its generator
Z_τ=ρ'(τ)(h−id)∘h_τ⁻¹ is C^k, with support and all C^k estimates.
Construct h by straightening the C^k target level trace, smoothing only
the source parametrization, applying smooth finite-dimensional Sard to
translations against a linear plane, and pulling back the endpoint map.
In graph coordinates use the compactly supported cutoff map
`h(x,y)=(x,y+χ(x,y)(b′(x)−b(x)))` to extend the core displacement.
Its C¹-smallness gives an ambient C^k diffeomorphism. Do not extend by
a normal/tubular projection of a C^k trace. Treat finitely many graph
charts inductively, preserving earlier compact cores by C¹-openness.
This proves local trace transversality at k=1 without applying high-order
Sard–Smale to the unchanged low-C^k function.

Transport the resulting Y' with α(Y')=1 and put V'=aY'. Realize it by
the actual C^k metric
`P'w=w−α(w)V'/α(V')`,
`g'(w,z)=g(P'w,P'z)+α(w)α(z)/α(V')`.
Prove symmetry, positivity, g'(V',w)=α(w), recovery g'=g where V'=V,
C^k dependence and compact support in the regular slab. Positivity of
α(V') and the finite-order coordinate differential are explicit premises.
Control incoming/outgoing compact traces causally, not entire noncompact
stable manifolds. Enumerate stable-graph compact cores, bounded hitting
windows and regularity margins using countably many metric neighborhoods
and rational data. Prove their transversality sets C¹-open and dense.
Choose graph-valid parameter neighborhoods C¹-open and take countably
many closed C¹-metric subballs inside them, intersected with the C^k
cone, whose interiors cover those neighborhoods. Globalize with their
complements and the local good sets. The resulting sets are C¹-open
and C^k-dense; apply Baire in the C^k metric cone.

On compact boundaryless X, use ComplexKahlerGeometry K5a's smooth-section
Fréchet space for the trivial real line and Sym²(T*X). Prove the identity
on smooth sections is a topological linear isomorphism to the compatible
projective limit of item1's finite C^j Banach jet spaces: each finite-atlas
jet norm is bounded by finitely many K5a seminorms, and conversely each
K5a seminorm is bounded by a finite jet norm. Transport completeness and
metrizability through this comparison; prove the separability needed for
the countable parameter arguments on these compact finite-rank carriers.
For compact Hausdorff second-countable smooth W with boundary or corners,
construct the corresponding within-chart smooth-section space from the
compatible finite jets and prove completeness, metrizability and
separability. At boundary charts prove finite-order jet closure
by passing segment FTOC identities to uniform jet limits on convex
closed half-boxes and convex corner (orthant) boxes, recovering their
within-set derivatives. Use
native `contMDiff_infty` (∞ is all finite orders) to identify the
projective-limit smooth carrier. Open-domain derivative-limit lemmas
do not prove this boundary step; no common smooth extension or Seeley
theorem is a premise. Prove positivity open already in C⁰. Fix a smooth
global background metric realizing the prescribed models; construct
one by positive local patching for the chosen disjoint model sets.
Constraints of equality on specified closed Morse balls and closed
collar subregions are closed affine subspaces. Prove their positive
cones Baire as open subsets of these complete Fréchet spaces.

*Needs:* ComplexKahlerGeometry K5a's boundaryless section topology;
F0.1's finite jet spaces and norm equivalences; native `contMDiff_infty`;
segment FTOC in convex chart boxes; positive patching and regular-slab
perturbations with support away from the fixed loci.

The constructions above have the following compatibility laws.

- The constrained finite-order and smooth metric carriers preserve their fixed closed germs and positive cones; restriction and jet comparison commute with those constraints.
- The slab-potential and fixed-base-lift parameter spaces retain their prescribed base field and regular face collars under allowed perturbations.

**Checks.**

- On the period-2π circle with the trivial line and coordinate derivative,
  sin θ has each order-j derivative sup seminorm equal to 1 in both
  models. The tensor sin θ·dθ² has the same coefficient seminorms;
  the comparison is the identity on these sections, not a rescaling.
- On [0,1], uₙ(x)=x²+x/n has uₙ′=2x+1/n and uₙ″=2.
  The limiting jets x²,2x,2 satisfy the segment FTOC identity even at 0;
  on [0,1]² the same computation with x the first coordinate tests a corner.
- The proposed jets u=0 and v=1 fail FTOC on [0,1], since
  u(1)−u(0)=0 but ∫₀¹v=1. Separate uniform jet limits without
  the compatibility equations must therefore be excluded.
- For metrics a(θ)dθ² on S¹, a=1 is positive while a=0 is not;
  ‖a−1‖∞<1 preserves positivity. Equality to 1 on a fixed closed
  arc is retained under uniform limits, while a=2 there violates it.

Separately prove the smooth relative Morse–Smale residual theorem there, with
approximation in every prescribed finite list of seminorms, for fixed
smooth f. Fix Euclidean metrics on closed Morse-coordinate balls
contained in chart neighborhoods with pairwise disjoint closures.
Steering occurs outside those fixed balls. This is the
relative smooth theorem used by M.0b and M.5; it is not
obtained by intersecting a finite-C^k residual set with the smooth subspace.
Include compact smooth cobordisms ∂W=W₀⊔W₁ with a smooth Morse
function f:W→[0,1], W₀=f⁻¹(0), W₁=f⁻¹(1), no boundary critical
points, and fix the background metric on specified closed boundary
subcollars and on the closed critical balls above. Their chart
neighborhoods have disjoint closures and lie away from those subcollars.
Perturb only in interior regular-level slabs disjoint
from those fixed loci. Construct the closed affine Fréchet space of such
fixed-collar tensors and its open positive cone; prove the same
compact-trace dependence, interior density and countable Baire theorem
there. Use partial flows on the boundaryless interior for the local
steering; no complete boundaryless cylindrical extension is assumed
in this genericity theorem.

Own the relative slab-potential transversality theorem separately. For compact
parameter P of dimension d≤2 (point, interval, square or triangle),
take smooth families f_(p,t),g_(p,t) on a neighborhood of P×[0,1], with
Morse–Smale endpoint pairs and compatible already-regular parameterized
face families. On static auxiliary-face collars require data constant
in the face-normal parameter coordinates, or ambient parameterized
regularity throughout the whole closed collar. Fixed germs mean
equality on specified closed time/face
subcollars inside given open smooth reference neighborhoods, not an
unspecified shrinking neighborhood.
Construct the fixed-germ C∞ family spaces as closed affine subspaces
of compact-source Fréchet spaces; given open-neighborhood reference
data and perturbations supported away from all fixed collars provide
their ambient extension model. For one uniform C keep G_p=dt²+g_(p,t)
product and F_p=C h+f_(p,t), h(t)=(t²−1)²/4, requiring
C t(1−t²)−∂_t f_(p,t)>0 for 0<t<1.
Allow full potential variations δf_(p,t)(x) in the inner free slab,
small enough to preserve that inequality; spatial metric variations
alone along an arbitrary fixed function path are not the argument.
Prove universal split surjectivity using perturbations zero on an
injective trajectory arc with arbitrary normal gradient, and the
adjoint identity d_s⟨w,γdot⟩=0, whose endpoint value is0. Consume the
closed-range/Fredholm theorem before the universal section IFT. For
each window of fiber index≤N choose k≥N+d+1 and ℓ≥k+r+1 at Sobolev
order r, prove actual regularity and apply high-budget Sard–Smale.
Prove smooth density in every prescribed finite list of seminorms by
smooth finite-dimensional perturbations, compact-trace openness and
a direct countable C∞ Baire argument. Export residual parameterized
transversality, relative to all prescribed faces, for d=0,1,2. Do not
infer C∞ residuality by intersecting a residual finite-C^ℓ subset.

Own the fixed-regular-base lift transversality theorem separately, with
an actual finite-dimensional compact invariant base (Q,b) whose
hyperbolic vertices, directed Lyapunov function, connecting-trajectory
operators and face normal collars are supplied and regular. Consider
only W_Y=(Y,b): all variations are spatial/horizontal. Fix specified
closed whole vertex/face subcollars inside given smooth open reference
data, with Morse–Smale vertex fields. These collars cover all base
and auxiliary parameter faces. Require every trajectory lying
wholly in the fixed closed vertex/face/auxiliary collars, including
off-face base orbits, to be already regular as an ambient parameterized
solution. Static auxiliary-face data must be normal-constant extensions
of regular face data, or already regular on the whole closed collar.
Construct the nonempty fixed-germ Fréchet lift spaces. Every remaining
trajectory meets the open free region along a once-visited base arc,
by the fixed-region cover and the directed base Lyapunov function.
Its derivative is block
triangular with blocks L_X,B;0,L_b. Horizontal variations kill the
spatial adjoint component; adjoint-ODE uniqueness makes it zero
globally, and actual surjectivity of L_b kills the base component.
Consume item2's full finite-dimensional closed/split-range theorem
before IFT. Prove residual parameterized transversality inside this
fixed-base space for auxiliary parameter dimensions0,1,2, relative
to the prescribed regular whole auxiliary collars, with the same high finite
derivative budgets and direct smooth compact-window Baire proof.
This theorem assumes the stated regular base and face data; M.5
verifies the scalar base and constructs its applications afterward.

### 2.7 Regularity-loss comparisons for surface and strip Cauchy–Riemann sections (F0.5)

Build the regularity-loss comparisons for the surface/strip universal
Cauchy–Riemann section and finite C^ℓ almost-complex families, including
compact supports and relative parameter restrictions. Construct the finite
C^ℓ carrier of sections of End(TX) satisfying J²=−id and the specified
tame or compatible condition, with prescribed end/relative germs.
Use pointwise anti-commuting tangent sections and conjugation charts.
For the tame branch impose the open tameness inequality. For the
compatible branch use symplectic conjugation; its tangent variation A
satisfies both AJ+JA=0 and
`ω(Au,Jv)+ω(Ju,Av)=0` for all u,v. Construct the charts within this
restricted tangent bundle and prove they preserve compatibility.
Prove the Banach chart, openness and composition/Nemytskii estimates.
The smooth almost-complex carrier does not stand in for this finite-order
parameter space. For Sobolev order r and parameter class C^k use the
explicit budget ℓ≥k+r+1 and the other N,p embedding/trace inequalities
from F1; prove the section and chart-transition regularity with that
loss. For finite-order data prove bootstrapping and comparison only
through the available derivative budget. Completion independence
identifies the same solution spaces and regular charts on overlapping
allowed Sobolev orders; it does not make finite-C^ℓ coefficients smooth.
For smooth data iterate these estimates through arbitrary orders to
obtain smooth solutions and the smooth completion comparison. Carry
all N,p,r,k,ℓ inequalities into each genericity theorem.


**Surface-map completions and section comparisons.**

- Completion-changing maps identify smooth solutions and their linearized kernels and cokernels by elliptic regularity.
- The section and parameter projection satisfy their stated finite derivative budgets; reparametrization comparisons retain the lost derivatives.

**Checks.**

- On a disc, u(z)=z has ∂̄u=0 in every W^(r,p) completion in which it lies, whereas u(z)=conj z has ∂̄u=1; completion changes cannot identify these two zero sets.
- At r=1,p=3 one has rp=3>2; at r=1,p=2 equality holds and the C⁰ embedding premise is unavailable.
- For a smooth translation u(z+a), differentiating in a uses du; the constant function has derivative 0 while u(z)=z has derivative 1, detecting the derivative consumed by reparametrization.

*Needs:* F1.1–F1.2's Sobolev and elliptic estimates; F0.0's Banach-manifold floor; the native almost-complex and tame/compatible carriers.

### 2.8 Closed-return genericity for vector fields (F0.6)

Prove the C^k closed-return genericity theorem for general vector
fields on every finite-dimensional Hausdorff second-countable boundaryless
smooth manifold X, compact or noncompact, for each integer k≥1. On
Γ^k(TX) use the compact-open C^k topology defined by a countable relatively
compact chart exhaustion; prove it is an exhaustion-independent complete
metrizable Baire topology. Do not call this noncompact parameter space a
Banach space or apply Banach Sard–Smale to it. Every periodic orbit has
compact image and a locally defined finite-time return germ. Exhaust the
orbit data by compact chart windows with bounded return-time intervals,
positive speed/transversality reserves, and the local-flow/derivative
controls needed for each germ. Use Peixoto, On an approximation theorem
of Kupka and Smale, §2, pp. 214–227, for the compact perturbation route;
the compact-open, noncompact exhaustion and its window-uniform comparisons
are explicit targets here, rather than an identification with the strong
Whitney topology. For each window, prove each window's perturbation set is
open and dense using compactly supported flow-box variations. Construct
the transverse-section fixed-point problem so time translation is removed
and the variable and target dimensions agree; verify C^1 is the required
regularity threshold. For every iterate, prove the finite-iterate
perturbation statement, including the resonant case, rather than assuming
a summed variation automatically makes P^m−id transverse. Intersect over
the countable windows and iterate bounds, and retain the equilibrium and
short-period exclusions and continuation of isolated returns. Own the
local return germ: for a C^k field nonzero along a periodic orbit and
transverse local sections D_p, D_q through orbit points p, q, construct
the C^k hitting-time branch τ near the travel time from p to q by the
implicit function theorem on the local flow, the transition
h(z)=Φ_(τ(z))(z) with its reverse-branch inverse, and the return map
P_Σ(y)=Φ(τ(y),y) (Teschl, *Ordinary Differential Equations and
Dynamical Systems*, §6.4, p. 196, and §12.2, equation (12.9), p. 317).
Prove the conjugacy P_q=h∘P_p∘h⁻¹ of the primitive return germs and
of every positive iterate, hence DP_q=Dh DP_p (Dh)⁻¹: the spectrum of
the normal return derivative, and the eigenvalue-one test, are
independent of the section and the base point (Teschl, Theorem 12.4,
p. 317, for the comparison with the monodromy of the first variational
equation). Only local flows around the compact orbit are used; sections
are open germs and no invariant transverse disc is assumed. MorseNovikov
N5 specifies its own general-field germ; the downstream comparison identifies
that germ with this one before specializing to −α♯. No completeness of every field,
bounded geometry, finite orbit set, or compactness of X is assumed.
The resulting set of fields is dense and residual in Γ^k(TX); every
nonstationary primitive periodic orbit and every positive iterate has a
normal return derivative with no eigenvalue 1. Include dimension zero
(no nonstationary periodic orbit) and dimension one (zero-dimensional
transverse space), independently of any global flow completeness.

Independently of item6's return theorem, for noncompact Morse
applications require the actual hypotheses of
MorseTheory M2's compact bands and of the chosen chain-support model.
Properness and a lower bound are distinct: f=x on ℝ is proper but not
bounded below and has no critical points, while H₀(ℝ;ℤ)=ℤ;
f=arctan(x)+π/2 is bounded below but nonproper and also has no critical
points. Its sublevels are empty for a≤0 and noncompact for every a>0
(the whole line when a≥π). Even proper,
bounded-below f=x²+x⁴ with the complete Euclidean metric has negative
gradient trajectories escaping in finite backward time. Prove the
required compact-band finite-time confinement or rescale to an actually
complete pseudo-gradient, and specify direct-limit/locally-finite support
and relative comparisons before any global homology assertion. Local
Morse attachments assert none
of these extra global hypotheses.


**Return germs and compact-open parameter topology.**

- Local hitting maps have the reverse-branch inverse and conjugate primitive return germs and their positive iterates.
- The compact-window perturbation sets are open dense under the stated reserves, and their countable intersection gives the all-iterate residual conclusion.

**Checks.**

- For P(x)=2x and section transition h(x)=3x, hPh⁻¹(x)=2x and both derivatives have eigenvalue 2; the iterate m has derivative 2^m≠1.
- For P(x)=−x, the primitive derivative −1 avoids 1 but the second iterate has derivative 1; primitive nondegeneracy alone is insufficient.
- For a nonzero field on S¹, the transverse space has dimension 0 and det(I−DP)=1 by the empty determinant convention; a zero-dimensional ambient manifold has no nonstationary orbit.

*Needs:* M.0a's local dynamics and λ-lemma; F0.1–F0.3's function-space and generic-section floors; DifferentialGeometry Layer 3's local flows; F0.S's finite-dimensional Sard theorem; MorseTheory M2's compact bands for the noncompact Morse remark; Teschl §6.4 and §12.2 (source).

### 2.9 Bott transversality and parameter families (F0.7)

For fixed smooth Morse–Bott f on a closed manifold, construct the
C^ℓ metric Banach space with fixed standard normal models near the
critical components. Prove residual/dense componentwise unstable/stable
transversality and simultaneous transversality of all iterated endpoint
fiber products. Construct exponential-weight trajectory charts with
free endpoint variables in TC and TD. Verify F1.5's weighted-tail
membership for every cutoff tangent-end section on the actual Bott
linearizations, with the required spatial and parameter derivatives.
In the fixed standard normal models derive a positive uniform decay
rate κ on each compact family, and choose weights smaller than both κ
and the uniform nonzero normal-Hessian spectral gap. Construct the
actual end-kernel bundles and cutoff maps, then prove the Fredholm index,
extended-domain and split-range statements using F1.3–5. Prove universal
surjectivity for each finite broken string by localized metric variations
in disjoint regular-level windows, then sharp Sard–Smale and a countable
compact-window argument. Keep the finite-order derivative budget explicit,
using ℓ≥k+r+1 for C^k sections at the chosen Sobolev order r.
Group components at a common critical value; no nonconstant trajectory
connects them, so a false strict ordering of all component values is not
presumed. Include relative perturbations preserving the normal models.

Prove the endpoint-fixed one- and two-parameter transversality statements
for continuation and its composition/identity homotopies. Use full
interpolation data on M×ℝ and M×ℝ², constant near parameter ends/faces,
with a parameter potential having the required positive derivative in
each open continuation interval. Prove compact trapping, preservation of
fixed boundary data, extended-end Fredholm and all broken-stratum
transversality. M.7 alone owns the resulting gluing, signed continuation
maps and small-perturbation correspondence. Follow
[Zhou §8.1–8.3](https://arxiv.org/abs/1902.06587), Proposition8.4 and
the relative continuation construction, converting its positive-gradient
and stable-bundle conventions to the negative-gradient conventions here.

Prove genericity of auxiliary Morse functions/metrics transverse to
all cascade beginning/end maps, and face-relative moving-chain
transversality on critical components, with boundaries and homotopies.
[Banyaga–Hurtubise](https://arxiv.org/abs/1110.4609), definitions10–11
and lemma12, supplies the stronger all-fixed-endpoint/submersion case.
For the weaker iterated-transverse data, redo the localized perturbation
and fiber-product argument without assuming a submersion, using the
simultaneous regular-string construction above. No all-fixed-endpoint
genericity theorem is asserted. Arbitrary Bott f also has its small
ordinary Morse perturbation and M.3 homology; M.7 proves comparison
with its Bott constructions.


**Bott parameter spaces and free endpoint operators.**

- Weighted section charts include tangent endpoint variables and impose the specified matching maps on iterated trajectories.
- Relative genericity fixes already regular face data, and the determinant comparison carries the same endpoint and translation factors as M.6.

**Checks.**

- For an isolated critical point dim C=0, the free endpoint space is 0 and the Bott operator reduces to the fixed-end Morse operator.
- For a critical circle with λ_C=2 mapping to a point with λ_D=0, the trajectory dimension is 2−0+1−1=2; omitting TC would give 1.
- For X=Y=T=ℝ with α=β=id, the matching derivative (v,w)↦v−w has kernel dimension 1 and rank 1; for two constant maps its rank is 0, so the transverse fiber-product theorem cannot be applied.

*Needs:* MorseTheory M5's Bott normal form; F1.3–F1.5's weighted-end Fredholm theory and extended operators; F0.0's sharp Sard–Smale; F0.3's universal sections; Zhou §8 and Banyaga–Hurtubise Definitions 10–11 (sources).

### Examples

- The constant map ℝ³→ℝ at k=3 and the curve t↦(t,0) (F0.S): null critical images where the native quadratic bound would not apply.
- The identity on ℝ, t↦(t,0) and the zero map ℝ³→ℝ (F0.0): indices 0, −1 and 2 with the sharp regularity thresholds 1, 1 and 3.
- cos³θ+ε cos θ on S¹ (F0.1): density without openness in C¹.
- f=x, arctan x+π/2 and x²+x⁴ on ℝ (F0.6): properness, lower bounds and completeness are three different hypotheses.

### Dependencies

Mathlib `ContinuousLinearMap.IsFredholm`, the Banach inverse and implicit function theorems and `ContDiffMapSupportedIn`; Tau Ceti `Fredholm.NormalForm`, `Fredholm.Proper`, the Sard–Smale, level-set and parametric-section modules and `parameterProj`; ComplexKahlerGeometry K5a; DifferentialGeometry 10.2 and Layer 3; MorseTheory M2, M3 and M5. Within this roadmap: M.0a's local dynamics, F1.1–F1.5's linear estimates.

## Layer 3: the Cauchy–Riemann elliptic package

[PseudoholomorphicCurveAnalysis](../PseudoholomorphicCurveAnalysis/README.md) (PH) owns the planar and compact
Cauchy–Riemann theory. This layer consumes it, keeps the F1.k names for the consumed
material so that the citations below resolve, and owns the strip, end, weighted, index and
normalization constructions that PH does not cover.

### 3.1 Sobolev surface and bundle adapters (F1.1)

Consume PH1's local vector-valued `W^(k,p)` classes on planar domains and half-discs, with
their products, composition and change-of-variables theorems (PH1.2), and PH6.1's bundle
`W^(k,p)` spaces on compact surfaces with boundary and totally real boundary subspaces.
"F1.1's Sobolev adapters" below means these. Construct here the versions that PH does not
cover: strips `ℝ×[0,1]` and cylindrical ends, with their translation-invariant norms, the
actual transition maps between end charts and compact charts, and parameter dependence of
the norms and composition estimates in the form F0/F2 use.

**Strip and end Sobolev adapters.**

- On every compact piece of a strip or cylindrical end, the translation-invariant norms are equivalent to PH6.1's norms under the stated transition maps between end charts and compact charts.
- Multiplication and nonlinear composition respect the totally real boundary conditions and the specified regularity budgets with constants uniform along the ends; on ends the chosen uniform bounds and weights are retained, and the parameter dependence has the form F0/F2 use.

**Checks.**

- On the strip ℝ×[0,1], a section supported in [0,1]×[0,1] and its translate by s=5 have the same W¹,p norm; a norm built from one fixed compact chart would not see the translate.
- With the totally real boundary ℝ⊂ℂ on both edges of the strip, the constant section 1 satisfies the boundary condition and the constant i fails it.
- For k=1,p=3 the multiplication threshold is kp=3>2; k=1,p=2 gives 2 and does not satisfy the advertised embedding/algebra premise.
- On the infinite cylinder, the constant section has infinite L² norm, while e^(−sqrt(1+s²)) is square-integrable; a finite-chart construction must not silently admit all constants on the ends.

*Needs:* PseudoholomorphicCurveAnalysis Layer 1, PseudoholomorphicCurveAnalysis §6.1; DifferentialGeometry Layer 0's bundle calculus.

### 3.2 Interior estimates, planar operators and the similarity principle (F1.2)

Consume PH's planar theory. The names used below resolve as follows:

- F1.2's interior estimates and their variable-coefficient, lower-order and bundle versions:
  PH3.2–PH3.3;
- F1.2's Hölder Cauchy–Green and Beurling operators and their estimates: PH3.1;
- F1.2's Beltrami inverse and `C^(ℓ+1,α)` coordinates: PH2.4;
- F1.2's boundary flattening, reflection, boundary estimates and bootstrapping: PH2.3, PH3.4
  and PH5.1 (the boundary case of PH5.1 needs `ℓ ≥ 2` and gives `W^(ℓ,p)`);
- F1.2's vector similarity principle, unique continuation and isolated zeros: PH3.5;
- F1.2's formal adjoints, adjoint sections, dual-Sobolev cokernel identification and adjoint
  uniqueness theorem: PH6.3;
- F1.2's real Cauchy–Riemann line-bundle zero count (isolated zeros of positive order whose
  sum is c₁): PH7.2.

Construct the normalized real-boundary disc solver before nonlinear
coordinate changes. For p>2 let X be PH6.1's closed real subspace
W^(2,p)_F(D,ℂ^n) of W^(2,p)(D,ℂ^n), for the totally real subbundle
F=e^(3iθ/2)ℝ^n over the circle, with its inherited Sobolev norm; let
Y=W^(1,p)(D,ℂ^n)×ℂ^n×ℂ^n with product norm. Centre and first-jet
evaluation are bounded by PH6.1's Morrey embedding. The statement that
ξ↦(∂̄ξ,ξ(0),∂sξ(0)) is a bounded real-linear isomorphism X→Y is a
corollary of PH6.3 and PH7.2 and is consumed in that form: by PH7.2's
disc computation (its step 8, componentwise with k=3) the unaugmented ∂̄
is onto Y's first factor with kernel a₀+a₁z+conj(a₁)z²+conj(a₀)z³, of
real dimension 4n, equal to its index nχ(D)+μ=n+3n; the centre and
first-jet constraints read (a₀,a₁) off that kernel, so the augmented map
is injective of index 0, hence an isomorphism, with no boundary analysis
beyond PH6.3. Own here the Hölder version: on the closed boundary
subspace of C^(1,α)(D,ℂ^n), prove the same augmented map is a Banach
isomorphism onto C^α(D,ℂ^n)×ℂ^n×ℂ^n. Use Privalov-type
boundary estimates for existence and C^(1,α) regularity up to the
boundary; the open mapping theorem then bounds the inverse.
Apply this inverse to the inhomogeneous real-boundary operator
∂̄u+A(z)∂u+B(z)u with prescribed center and first jet, small
C^α coefficients and arbitrary C^α forcing, including forcing
outside W^(1,p). Prove its bounded inverse and parameter dependence
by the Neumann series. Export this as a standalone local Hölder boundary-problem API;
identify its Sobolev realization on common data when regularity permits.
These direct disc constructions use no closed-surface RR theorem.

**Planar solution operators and normalized boundary solver.**

- PH3.1's Cauchy–Green and Beurling operators satisfy ∂̄T=id and ∂T=B in the normalization ∂̄=(∂s+i∂t)/2 used here, with boundedness on the stated support/Hölder spaces.
- The augmented real-boundary solver is a bounded isomorphism in the Sobolev form consumed from PH6.3 and PH7.2 and in the Hölder form owned here, and the two realizations agree on common data.

**Checks.**

- For h(z)=1+z³, e^(−3iθ/2)h(e^(iθ))=2 cos(3θ/2) is real, ∂̄h=0, h(0)=1 and ∂s h(0)=0.
- For h(z)=z+z², the same boundary rotation gives 2 cos(θ/2), and the center/first jet are (0,1). Thus center evaluation alone leaves a nonzero kernel.
- In the full kernel a₀+a₁z+conj(a₁)z²+conj(a₀)z³, vanishing center and first jet force a₀=a₁=0 and hence h=0.
- With ∂̄=(∂s+i∂t)/2, ∂̄conj z=1 and ∂̄z=0; omitting the factor 1/2 would give 2 for the first value.

*Needs:* PseudoholomorphicCurveAnalysis §§2.3–2.4, PseudoholomorphicCurveAnalysis Layer 3, PseudoholomorphicCurveAnalysis §6.1, PseudoholomorphicCurveAnalysis §6.3, PseudoholomorphicCurveAnalysis §7.2's disc computation; Mathlib's Cauchy integral
formula and one-variable complex analysis; the Hölder boundary problem and its Neumann-series
perturbation are owned here.

### 3.3 Spectral flow (F1.3)

Own spectral flow for real or complex self-adjoint Fredholm families
on a fixed Hilbert space. Consume
[SelfAdjointSpectralTheory](../OperatorTheory/SelfAdjointSpectralTheory/README.md)'s
unbounded spectral measure SA-E01, its graph-norm/core results and
native `Resolvent.Unbounded`. Construct the common-domain family and
graph-gap transport adapters here under the domain hypotheses below. Construct spectral flow from its finite spectral projections
and prove partition independence, concatenation, direct sum, reversal,
endpoint-fixed homotopy and the regular-crossing formula (positive
crossings count positively). Include unbounded families with common
dense domain D compactly embedded in H, a fixed graph-equivalent
Hilbert norm on D, C¹ dependence in `D→L H`, self-adjointness on D
and limits at ±∞ in L(D,H), invertible as maps D→H. Supply
uniform graph-norm estimates, dichotomies and adjoint-cokernel control.
The operator `∂s−A(s)` on `W¹,²(ℝ;H)∩L²(ℝ;D)` is Fredholm with
index `−SF(A)` (Robbin–Salamon, *The spectral flow and the Maslov index*,
Theorem 4.21, with `D_A=d/dt−A(t)`); prove the actual domain/range estimate and index theorem.
Give graph-gap transport for changes of trivialization satisfying those
domain hypotheses, not an assertion for arbitrary discontinuous domains.
Check A(s)=tanh(s): kernel0, cokernel span(sech(s)), index−1.
At the scalar level (d/ds−tanh s)cosh s=0 and
(−d/ds−tanh s)sech s=0: the terms are sinh s−sinh s=0 and
sinh s/cosh²s−sinh s/cosh²s=0. Here cosh s>0; cosh is not L²,
whereas ∫ℝ sech²s ds=2. The scalar identities alone do not prove
the operator-domain or Fredholm assertions.
Construct escaping approximate kernels when a limiting eigenvalue is0
and prove the resulting failure of Fredholmness. Use finite-time evolution
and dichotomy projections, not a normalized-limit map that loses linearity.


**Spectral flow and its common-domain realization.**

- Spectral flow is additive under concatenation/direct sum, changes sign under reversal and is invariant under endpoint-fixed admissible homotopies.
- The ∂s−A index comparison uses the fixed graph domain, invertible endpoints and the displayed negative sign.

**Checks.**

- A(s)=tanh s crosses upward once, so SF=1 but ind(∂s−A)=−1; the cokernel is ℝ sech s.
- Reversing the path gives SF=−1 and kernel ℝ sech s for ∂s+tanh s, hence index 1.
- For A=1 there are no crossings and SF=0; e^s and e^(−s) are not globally L², giving kernel and cokernel both 0.

*Needs:* SelfAdjointSpectralTheory SA-E01's spectral measure and native `Resolvent.Unbounded`; Mathlib `ContinuousLinearMap.IsFredholm`.

### 3.4 Maslov and Conley–Zehnder conventions and determinant lines (F1.4)

Consume the native loop invariant
[`TauCeti.TotallyRealLoop.maslovIndex`](https://github.com/TauCetiProject/TauCeti/blob/358314d4ab97483df4fc4cb8adcc02e74a8d9f5a/TauCeti/LinearAlgebra/TotallyReal/Maslov/Index.lean),
its phase-degree/half-turn normalization, framed homotopy invariance,
[`maslovIndex_map`](https://github.com/TauCetiProject/TauCeti/blob/358314d4ab97483df4fc4cb8adcc02e74a8d9f5a/TauCeti/LinearAlgebra/TotallyReal/Maslov/Map.lean)
and [`maslovIndex_prod`](https://github.com/TauCetiProject/TauCeti/blob/358314d4ab97483df4fc4cb8adcc02e74a8d9f5a/TauCeti/LinearAlgebra/TotallyReal/Maslov/Prod.lean).
Construct the boundary-loop/frame adapter on this carrier. For
Lagrangian loops compare the native phase-degree integer with the
closed-loop specialization of the Robbin–Salamon path index. For a
general maximal-totally-real loop construct the required homotopy
to Lagrangian planes in a chosen Hermitian trivialization: choose
real-orthonormal frames of its real tautological bundle over the cut
interval, with orthogonal endpoint monodromy, and polar-deform their
complex frames to unitary frames. Prove equivariance under that
monodromy, closed-loop continuity and preservation of the native
phase degree before using the Lagrangian RS comparison. Build the remaining path and
Conley–Zehnder theory with crossing normalization, homotopy,
concatenation, direct sum, trivialization-change and gluing laws.
The path/RS/CZ theory and this native-loop comparison have this single
owner; DGFloer7 consumes its graph/Robbin–Salamon construction. Normalize the CZ index of `exp(t J S)` for sufficiently
small nondegenerate symmetric S to `−signature(S)/2`; in particular
a small positive rotation on ℝ² has index−1. For the Hamiltonian
convention `ι_(X_H)ω=dH` used by DGFloer this gives
`CZ=n−ind_Morse(H)=ind_Morse(−H)−n`. Our CZ is explicitly
`−μ_RS`; retain the standard sign of the Lagrangian Maslov index in
bordered Riemann–Roch. In `(-ω)⊕ω` relative to the diagonal, pin
`CZ(Ψ)=−μ_RS(graph Ψ,Δ)`. Prove the graph/crossing-form comparison.
Check `ω=dx∧dy`, `H=ε(x²+y²)/2`, ε>0 small: X_H is clockwise,
S=−εI and CZ=+1. The small Floer trajectories are negative gradient
trajectories of −H, consistent with the degree shift FH_*≃H_(*+n). For negative-gradient
trajectories use A=−Hess f, yielding index ind(p)−ind(q).
Consume F0.0's single Fredholm determinant line, dual/adjoint,
exact-sequence and orientation-double-cover transport interfaces. Construct
their actual CR/Sobolev-domain and analytic gluing comparisons here,
with translation and parameter factors explicitly ordered as in M.3.
Any linear fibre transport carries its chosen connection/trivialization;
it is not supplied by the orientation transport alone.

**Stabilized linear gluing.** Construct the analytic gluing comparison for
real-linear CR operators D₁,D₂ on the actual cylindrical Sobolev domains
of F1.1, with the matched ends modeled by the same invertible self-adjoint
asymptotic operator A. Fix end coordinates, bundle identifications, neck
cutoffs and the first-order principal symbols. Require exponential convergence
through the spatial and parameter derivatives used by the stated Sobolev/C^k
estimates. Glue the positive end of D₁ to the negative end of D₂ with neck
length 2R. Prove the cutoff/splicing and reverse-cutting bounds, the
commutator error estimates and the uniform estimates on the stabilized
complements specified below, for all sufficiently large R. Uniform family statements retain a compact parameter
set, a common positive end spectral gap and the required coefficient bounds.
No nonlinear moduli-space compactness or regularity is an input.

For each piece choose a finite-dimensional stabilizer Sᵢ in its target,
represented by smooth compactly supported sections and projecting
isomorphically to coker Dᵢ. Construct these representatives using density
and the native Fredholm splitting. Then Dᵢ plus the inclusion of Sᵢ is
surjective, and its kernel identifies with ker Dᵢ. Splice the stabilizers
into the glued target and construct the surjective augmented operator
`D_R ⊕ j_R : X_R ⊕ (S₁⊕S₂) → Y_R`, with a uniformly bounded right
inverse in the specified glued Sobolev norms. Correct the pregluing maps
to obtain a linear isomorphism from `ker D₁⊕ker D₂` to the augmented
kernel E_R. Project E_R to S₁⊕S₂ to obtain the finite obstruction map
b_R. Construct every map and prove the exact sequence

`0 → ker D_R → ker D₁⊕ker D₂ →[b_R] S₁⊕S₂ → coker D_R → 0`.

Consume F0.0's native finite-extension/Fredholm exact-sequence algebra,
including `kerCoprodHom`, `parameterProj` and `parameterToCoker` where their
actual hypotheses apply; the splicing, right inverse and E_R comparison
are analytic targets here. Prove closed range/Fredholmness of D_R and
`ind D_R=ind D₁+ind D₂`, together with the ordered determinant-line
isomorphism and its cutoff, stabilization, parameter and iterated-gluing
compatibilities. Fix the order D₁,D₂ and S₁,S₂ and use F0.0's exact-sequence
Koszul signs. Separate kernel/cokernel direct sums require b_R=0; prove
them under that additional hypothesis. In particular the surjective-piece
case has no obstruction spaces.

For a continuous or C^k operator family, construct the exact-coker
stabilizer subbundles on constant-kernel/cokernel-rank parameter ranges,
with their correspondingly regular splittings and uniformly controlled
inverse maps on compact subsets. These rank hypotheses are additional to
the end gap and coefficient bounds. Retain rank-jumping families: on each
sufficiently small parameter neighborhood choose fixed, possibly larger
finite-dimensional Sᵢ making the augmented pieces surjective. Their
kernels Eᵢ form finite-rank bundles and the analytic gluing constructs
`E₁⊕E₂≃E_R`. The sequence then has E₁⊕E₂ in its middle term, rather
than ker D₁⊕ker D₂. Prove this version's index, determinant, overlap and
refinement comparisons; use a finite cover for compact parameter families.
No family of unaugmented kernels or cokernels is asserted to be a bundle
across a rank jump. The zero-eigenvalue end problem uses F1.5's weights,
free endpoint variables and matching conditions; it is not an application
of this nondegenerate-end statement without those adapters.

**Kernel/cokernel cancellation on a neck.** On the real line take
`D₁=∂s+tanh s` and `D₂=∂s−tanh s`, as bounded maps
`W¹,²(ℝ;ℝ)→L²(ℝ;ℝ)`. Prove their kernel/cokernel dimensions are
respectively `(1,0)` and `(0,1)`, with the nonzero space generated by
`sech s`. The matched asymptotic coefficient in the convention
`D=∂s−a(s)` is −1. For R≥1 define

`a_R(s)=1−tanh(s+R)+tanh(s−R)`, `D_R=∂s−a_R(s)`.

After translating to the two centers, prove convergence in every local
C^k norm to D₁ and D₂ as R→∞, and the required exponential tail bounds.
Both unglued exterior ends of D_R have coefficient +1. Its positive
fundamental solution is
`F_R(s)=exp(s) cosh(s−R)/cosh(s+R)`; prove `F_R'=a_R F_R` and
`F_R(s)/exp(s)→exp(∓2R)` as s→±∞. The adjoint homogeneous solution is
`1/F_R`. Neither is globally square-integrable. Construct the bounded
inverse by
`u(s)=−F_R(s)∫_(s)^∞ f(t)/F_R(t) dt`, first on compactly supported smooth
f and then on L², proving the actual W¹,² estimate for each fixed R.
Thus both glued kernel and cokernel vanish: the one-dimensional b_R is
nonzero and cancels the piece kernel against the piece cokernel.

The inverse norms are not uniform before stabilization. Choose a fixed
smooth real cutoff η equal to1 on [−1,1] and supported in (−2,2), and
normalize `ξ_R(s)=η((s+R)/R) sech(s+R)` in L². Prove its norms before
normalization are bounded below and
`‖D_R ξ_R‖_L²≤C exp(−R)` with C independent of R≥1, after normalization
as well. Hence `‖D_R⁻¹‖_(L²→W¹,²)≥c exp(R)` for a fixed c>0.
Complexify and use the zero Fourier mode to realize the same cancellation
for the actual cylinder CR operators `∂s+i∂t−a(s)` on ℝ×(ℝ/ℤ).
Prove |a_R|≤1 and that all nonzero Fourier modes have a uniform end gap,
so they contribute no kernel or cokernel. The real dimensions of the
complexified piece spaces are2, while both glued spaces remain zero.
These examples validate index additivity and refute separate unqualified
kernel/cokernel additivity.


**Boundary indices, determinant comparison and stabilized gluing.**

- The native loop comparison preserves phase degree; path and CZ indices obey the stated sign, homotopy and concatenation conventions.
- The augmented gluing map identifies E₁⊕E₂ with E_R, and projection to stabilizers gives the displayed exact sequence and ordered determinant isomorphism.
- Only on constant-rank parameter ranges are exact kernel/cokernel bundles asserted; larger local stabilizers handle rank jumps.

**Checks.**

- For a small positive rotation on ℝ², signature(S)=2 and CZ=−1; for H=ε(x²+y²)/2 with ι_Xω=dH the rotation is clockwise and CZ=+1.
- The tanh pieces have dimensions (ker,coker)=(1,0),(0,1), while the glued scalar operator has (0,0); b_R is a nonzero map ℝ→ℝ and 0=1+(−1) is the index sum.
- At R=0 the displayed scalar formulas give a₀=1, F₀=e^s and F₀′=F₀; neither e^s nor e^(−s) lies in L²(ℝ). This calibrates the formula, outside the large-neck estimate.
- For the finite family T_t:ℝ→ℝ, x↦tx, kernel/cokernel dimensions jump from (0,0) to (1,1) at 0; augmenting by ℝ gives a one-dimensional kernel for every t, excluding an unaugmented bundle across the jump.

*Needs:* F1.1's actual cylindrical Sobolev domains and norms; F1.2's local elliptic and cutoff/commutator estimates; F1.3's common-domain end estimates and spectral flow; Tau Ceti `maslovIndex`, `maslovIndex_map` and `maslovIndex_prod`; F0.0's determinant lines and orientation transport; Robbin–Salamon's path index (source).

### 3.5 Cauchy–Riemann Riemann–Roch and weighted ends (F1.5)

Consume PH7.2's closed and bordered real Cauchy–Riemann Riemann–Roch,
`ind_R D=nχ(Σ)+2c₁(E)[Σ]` in the closed case and
`ind_R D=nχ(Σ)+μ(E,F)` for a totally real rank-n boundary subbundle, with PH7.1's
Maslov index of a bundle pair. "F1.5's closed index" below means PH7.2. In PH7.2, χ is the
Euler characteristic of the finite CW model AlgebraicTopology Stage 8.7's
`compactManifoldFiniteCWType` supplies, identified with the alternating Betti sum through
CharacteristicClasses C2.3 and AlgebraicTopology Stage 7.1, and `c₁(TΣ)[Σ]=χ(Σ)` is
C3.2's `c₁=e` read through C2.3; HF consumes these identifications and proves none of them
again. The weighted formula below uses the same convention for χ(Σ̇), computed by Stage 7.1
on the compact bordered surface obtained from the punctured surface by cutting off open end
collars. This uses no Morse homology or nonlinear moduli.
Build relative c₁ from end/boundary trivializations and its independence,
excision and clutching laws, consuming CharacteristicClasses C3.2's
c₁ and determinant-line comparison. Own the elementary symplectic-bundle
clutching construction independently of DGFloer: prove triviality over
a disc and over an oriented surface minus a disc from connectedness of
Sp(2n), choose compatible complex/unitary structures and the transition
g expressing the complement frame in the disc frame along the positively
oriented disc boundary. Define the number by `wind(det g)` and prove
choice/homotopy independence and equality with topological c₁ pairing.
Pin the graph-loop Maslov number as twice this winding. For frame
change e′(t)=e(t)g(t), prove `CZ_(e′)=CZ_e+2wind(det g)`, using
the coordinate path g(t)⁻¹Ψ(t)g(0) and CZ=−μ_RS. Check c₁(TS²)[S²]=2.
DGFloer consumes this construction/comparison and supplies no input to it. Extend to punctured surfaces with ends
`(s,t)∈[R,∞)×S¹` positive and `(-∞,-R]×S¹` negative, with complex
orientation ds∧dt, `A_e=−J∂t−S_e(t)` and `D=∂s−A_e` asymptotically.
For complex rank n and the CZ convention of F1.4 prove
`ind_R D=nχ(Σdot)+2c₁^τ(E)−Σ_(e positive)CZ^τ(A_e)+Σ_(e negative)CZ^τ(A_e)`.
Define CZ(A_e) by the symplectic path solving `Ψ'=J S_e Ψ`, using
that convention. For the decay weight exp(δ_e|s|), conjugation replaces
A_e by A_e+δ_e at a positive end and A_e−δ_e at a negative end;
use those shifted operators in the same formula. As a decay weight
increases through one exceptional value, the Fredholm index decreases
by the crossed real eigenspace multiplicity, at either end. Prove the
formula by gluing to PH7.2's compact formula and test scalar crossing, trivial cylinder, capped
disk and constant closed sphere. When A_e has a zero eigenspace,
choose positive weights smaller than every nonzero end spectral gap.
Fix the actual end trivializations and cutoff extension E_e(v)=χ_e v
of each v∈ker A_e. Before adjoining these variables, require and prove
the weighted-tail condition `D(E_e(v))∈W^(r−1,p)_δ` and its bounded
linear dependence on v, with the required C^k parameter estimates.
A sufficient geometric hypothesis is convergence of the operator
coefficients and trivializations to their limiting forms at rates
κ_e>δ_e through every spatial and parameter derivative needed by
those estimates; prove the resulting bounds. An exponential rate
with no relation to δ_e is insufficient. The explicit weighted-tail
condition also covers operators not specified by one decay rate.
On constant-nullity parameter ranges construct the actual kernel
bundles, cutoff maps and these estimates uniformly on compact
parameter sets. Handle nullity changes by the separate spectral/weight
crossing theorem, rather than asserting a fixed-rank kernel bundle.

For a specified subset S of ends define the bounded operator
`D_extended(ξ,(v_e))=Dξ+Σ_(e∈S)D(E_e(v_e))`
on `W^(r,p)_δ ⊕ ⊕_(e∈S)ker A_e`, with the unchanged weighted target.
Construct its exact kernel/cokernel sequence relative to D_weighted,
prove Fredholmness and
`ind D_extended=ind D_weighted+Σ_(e∈S)dim_R ker A_e`, and derive the
determinant-line comparison from that sequence, with the end factors
ordered by the declared end labels. Prove independence under admissible
cutoff/trivialization changes by actual bounded families. Use precisely
the chosen free endpoint variables in each Bott application; F0.7
verifies the weighted-tail conditions before consuming this theorem.
These linear theorems precede
the moduli-space dimension and orientation applications.

**Boundary-loop and weighted-end index adapters.**

- The closed and bordered index maps agree with the chosen Chern and native Maslov carriers, with direct-sum and gluing compatibility.
- Exponential weights shift the asymptotic spectrum, and free endpoint variables and matching conditions contribute their actual finite dimensions.

**Checks.**

- For the trivial complex line on S², χ=2 and c₁=0 give real index 2; for its tangent line c₁=2 the index is 2+4=6.
- On the disc with constant real boundary, n=1, χ=1 and μ=0 give index 1, agreeing with the real constant kernel.
- For the boundary line e^(3iθ/2)ℝ, μ=3 and the disc index is 4, agreeing with the four real coefficients in the F1.2 kernel; using twice the native Maslov index would give 7.

*Needs:* PseudoholomorphicCurveAnalysis Layers 6–7; F1.2's local estimates and similarity principle; F1.3–F1.4; CharacteristicClasses C2.3 and C3.2; AlgebraicTopology Stage 7.1 and Stage 8.7; F0.0's determinant gluing.

### Examples

- A(s)=tanh s (F1.3): kernel 0, cokernel span(sech s), index −1.
- The real-boundary disc operator (F1.2): kernel a₀+a₁z+conj(a₁)z²+conj(a₀)z³, killed by the centre and first-jet constraints.
- c₁(TS²)[S²]=2 and the small positive rotation of ℝ² with CZ=−1 (F1.4–F1.5).

### Dependencies

PseudoholomorphicCurveAnalysis PH1–PH7, which consume PDE Lane A; DifferentialGeometry Layer 0's bundle calculus; Tau Ceti `maslovIndex`, `maslovIndex_map`, `maslovIndex_prod`; SelfAdjointSpectralTheory SA-E01 and `Resolvent.Unbounded`; CharacteristicClasses C3.2; AlgebraicTopology Stage 7.1 and Stage 8.7; Mathlib's one-variable complex analysis; Robbin–Salamon (sources). Within this roadmap: F0.0's determinant lines.

## Layer 4: J-holomorphic curves

This layer builds the J-holomorphic analysis that the Floer strips need: symplectic and
almost-complex foundations, local theory, compactness, transversality and gluing for
strips (4.1–4.5), then the sphere domains, simple maps, energy, degree and
four-dimensional curve theory of 4.6. The arrangement is this roadmap's own; each
target cites its source (McDuff–Salamon, *J-holomorphic Curves and Symplectic Topology*,
2nd ed., for closed curves; Oh for boundary conditions; Floer–Hofer–Salamon for
transversality, adapted from cylinders to strips).

### 4.1 Symplectic and almost-complex foundations (F2.1)

Prove Darboux's local
normal form on the native smooth symplectic form carrier
(`exists_darbouxChart`) and its standard Euclidean version
(`exists_standardDarbouxChart`). Consume Tau Ceti's
compatible/tame J, J-holomorphic maps and the implemented
`Geometry/Symplectic/Manifold/Energy` and `JHolomorphic/Energy` theory.
State the new form calculus on DifferentialGeometry 0.4's common
`SmoothForm I M ℝ 2` carrier; consume its migration comparison
with the pinned `SmoothTwoForm`. Consume exterior derivative in 1.1 and
pullback in 0.3, with its exterior-derivative naturality in 1.2, Lie
derivative/Cartan in 1.4, autonomous flow domain/smoothness/composition in 3.2–3.4 and local
exactness in 6.1–6.2. Write the interior product `ι_Xω=ω(X,·)` as
DifferentialGeometry 0.1's interior product, Mathlib's `curryLeft` on
alternating maps, whose calculus that layer builds.
Build the shared strongly nondegenerate contraction inverse and smooth base
dependence required here: this prerequisite is an explicit F2.1 target in
Tau Ceti's shared symplectic API, and the Hamiltonian df case and the
generic-form migration consume that same construction. The inverse prototypes pin
the transport interface. Prove their comparison
through the generic-form migration. Its linear-equivalence
interface acts on arbitrary covectors. For
`J : TopologicalSpace.Opens ℝ`, give this construction on the vertical tangent
bundle over `↥J × M` for a smooth two-form family with nondegenerate slices;
prove joint smoothness of the inverse. Pin its df specialization, the
Hamiltonian vector field X_f with `ι_(X_f)ω=df`, and use that same inverse on
general one-forms to construct the Moser field.

Prove the **domain-local Moser lemma**: for a smooth symplectic family
ω_t and smooth one-form family α_t on an open time interval containing
[0,1], with `∂_tω_t=dα_t`, the time-dependent field determined by
`ι_(X_t)ω_t=−α_t` has `φ_t*ω_t=ω_0` wherever its flow exists through
[0,1]. Represent families by smooth forms on `↥J × M`, where
`J : TopologicalSpace.Opens ℝ` contains [0,1],
with slice forms obtained by `mpullback` along x↦(t,x); define their
time derivative slice-wise; closedness and nondegeneracy apply to these
vertical slices. Consume DG 3.5's time-dependent local existence and
DG 3.2–3.4's autonomous maximal-flow calculus. Construct the maximal
two-time flow Φ(t,s,x) by the autonomous suspension (1,X_t) on J×M,
with its open domain of triples whose solution exists from s to t.
Prove uniqueness, joint smoothness, Φ(s,s,x)=x, the two-time composition
law and inverse Φ(s,t,·) wherever defined. If a solution has a finite
endpoint in J and stays in a fixed compact subset of M, prove extension
across that endpoint by the autonomous escape criterion on a compact
time interval times that subset. Deduce existence through [0,1] on compact M;
for noncompact M retain this compact-containment hypothesis. These are
constructions from the suspension, not extra premises of local existence
(Lee, Introduction to Smooth Manifolds, second edition, Theorem 9.48
and Lemma 9.19). Prove the time-dependent pullback differentiation
identity and the corresponding restriction/naturality statements.
Derive the smooth-parameter local primitive corollary from DG 5.4's
homotopyOperator under radial chart contraction centred at x₀, with
primitive vanishing at x₀, using its smooth regularity and slice naturality.
Darboux uses the affine form path and one such
primitive; the parameterized lemma is the interface for C4's families. Tau Ceti's
`TauCeti.exists_diffeomorph_eventually_compContinuousLinearMap_fderiv_eq`
(`Geometry/Symplectic/Darboux/Basic.lean`) is Darboux on an open subset of a
finite-dimensional normed space; transfer it through charts to prove **Darboux** on
finite-dimensional boundaryless manifolds, using this local Moser lemma only for the
parameterized families, and shrink the domain to guarantee flow through [0,1].
Every point has a partial diffeomorphism pulling back a constant
nondegenerate form to ω. Consume
`LinearMap.BilinForm.IsAlt.exists_basis_toMatrix_eq_J`, `IsAlt.even_finrank`
and `exists_basis_apply_eq_J_inl_zero_eq` from Tau Ceti's symplectic-basis API.
Build the continuous-linear symplectic transport to `stdSymplecticForm` on
`EuclideanSpace ℝ (Fin n) × EuclideanSpace ℝ (Fin n)`: send b(inr a) to
(e_a,0) and b(inl a) to (0,e_a), so both forms evaluate to +1 in that order.
Compose this transport with the local Darboux chart to give the standard-model
Darboux corollary.

Prove **global Moser** on compact finite-dimensional Hausdorff manifolds with
boundaryless model (`[T2Space M]` and `[I.Boundaryless]`): the given
families produce an isotopy from the identity with `φ_t*ω_t=ω_0`.
Prove smooth-family primitive selection for exact positive-degree forms
on compact manifolds as a separate target, by Hodge theory. Orient M by
ωⁿ, fix a Riemannian metric g, and consume ComplexKahlerGeometry K5a's
harmonic projection H, Green operator G, orthogonal splitting
`Ω^k=ℋ^k⊕dΩ^(k−1)⊕d*Ω^(k+1)` and de Rham Hodge theorem on the compact
oriented Riemannian manifold (M,g), identified with DG 8.5's de Rham
cohomology. Define the primitive selector `S=d*∘G` on all smooth k-forms;
it is linear, so `S(0)=0`. For exact η the harmonic part Hη vanishes and
`dGη=Gdη=0`, so `dSη=dd*Gη=η−Hη−d*dGη=η`: S is a linear right inverse of
d on exact forms, and exactness enters only there. Prove that S is
continuous in the compact-source C-infinity topology with the finite
derivative loss `r_k=⌊dim M/2⌋`, that is `‖Sη‖_(C^k)≤C_k‖η‖_(C^(k+r_k))`,
by deriving `‖Gη‖_(H^(s+2))≤C‖η‖_(H^s)` from K5a's Laplacian estimate and bounded Green inverse on the harmonic complement
(two derivatives gained by G, one lost by d*) and the Sobolev embedding
`H^s⊂C^k` for `s>k+dim M/2` on compact M. For a jointly smooth family
`η_t` of k-forms over a finite-dimensional parameter manifold, prove that
`σ_t=Sη_t` is jointly smooth: the C^k estimates applied to the difference
quotients `η_(t+h)−η_t−h∂_tη_t` give differentiability in t in every C^k
norm with `∂_tσ_t=S∂_tη_t`, and induction on the order of the t-derivative
gives joint smoothness; no cover, partition of unity or Čech complex
enters. For a cohomologous symplectic path, the harmonic part `Hω_t` is
the Hodge representative of the constant de Rham class, so it is constant;
H is continuous linear, so `H(∂_tω_t)=∂_t(Hω_t)=0`, and the closed form
`∂_tω_t` with zero harmonic part is exact by the splitting. Applying the
primitive selector gives the path corollary. Class equality without a
symplectic path does not suffice. Prove continuity of the Moser solution
and flow in every Ck norm, uniformly on compact time and compact parameter
subsets, from the seminorm estimates of S. Assemble continuity in
C-infinity; testing only smooth finite-dimensional parameter families
does not establish it. Include support-controlled global flow when the
field vanishes outside one fixed compact set on a noncompact manifold.

Construct the spaces of smooth tame and compatible J on a finite-dimensional
symplectic manifold using the native bundle carriers. Prove nonemptiness,
a contraction fixing a chosen compatible J₀, and extension of prescribed
smooth finite-parameter families relative to closed parameter faces and
closed spatial regions with an open neighborhood of prescribed data.
Give the pointwise linear-algebra homotopies, smooth bundlewise assembly,
finite-Ck estimates and C-infinity continuity on compact sources. Retain
tameness/compatibility as the corresponding distinct hypotheses. These
constructions precede closed-sphere transversality and group applications.

On a smooth symplectic four-manifold, give ω its symplectic orientation.
For a smooth Riemannian metric g, prove that there exists a smooth
ω-compatible J with `g(u,v)=ω(u,Jv)` if and only if `*_g ω=ω` and
`|ω|_g=√2` pointwise; such J is unique. This is an almost
complex statement, without an integrability hypothesis. Use the exterior
two-form norm fixed by `ω∧*_gω=|ω|²_g vol_g`, with the wedge basis
eⁱ∧eʲ, i<j, orthonormal. For self-dual ω the norm condition is equivalent
to `vol_g=ω∧ω/2`. Define A by
`g(Au,v)=ω(u,v)`; in an oriented g-orthonormal coframe expand a self-dual
form as `a(e¹²+e³⁴)+b(e¹³−e²⁴)+c(e¹⁴+e²³)`.
Prove `|ω|²=2(a²+b²+c²)` and `A²=−(a²+b²+c²)Id`, hence J=A under the
norm condition, and establish frame independence and smooth assembly.
Conversely derive the star and norm identities from a compatible
orthonormal frame. Consume CKG's real Hodge star on DG's generic forms.
The 4×4 Gram matrix of ω in the orthonormal coframe, its transpose
relation to the matrix of A, the identity A²=−(a²+b²+c²)I and the
normalization |ω|²=2(a²+b²+c²) are the Check values of this construction.
CotangentLagrangian C4 owns only submanifold-relative primitive selection
and its neighbourhood refinements, consuming the domain-local lemma here.
Cite the Darboux-by-Moser development in `t4v1/damian_formalizare`,
`MorseFloer/Part2/Darboux.lean`, as existing work.

The constructions above have the following compatibility laws.

- Contraction inversion acts on arbitrary covectors and depends smoothly on the base and the specified two-form family.
- The maximal two-time flow, primitive selector and pullback differentiation obey their domain restrictions; Moser uses the negative primitive in its defining contraction.

**Checks.**

- For X_t(x)=x², Φ(t,s,x)=x/(1−(t−s)x) on its maximal interval. At x=1,s=0 there is a pole at t=1; local existence does not give a flow through [0,1]. At x=0 the solution is constantly 0.
- For X_t(x)=t on ℝ, Φ(t,s,x)=x+(t²−s²)/2 and Φ(s,t,Φ(t,s,x))=x; composition through r adds (r²−s²)/2+(t²−r²)/2=(t²−s²)/2.
- For X_t=0 on a compact M, Φ(t,s,x)=x for every t,s∈J and the suspended time coordinate advances at speed 1. Escape from J at a finite endpoint is excluded by requiring that endpoint to lie in J.

- On ℝ² with ω=dx∧dy the Darboux chart at the origin is the identity, form₀ is ω itself and the standard model has m=1; on ℝ² with ω=e^x dx∧dy the chart (x,y)↦(e^x−1,y) pulls dx∧dy back to ω, so a theorem returning only linear charts would fail.
- On ℝ⁴ the closed form x₁dx₁∧dx₂+dx₃∧dx₄ is degenerate along x₁=0, so no Darboux chart exists at the origin; the pointwise nondegeneracy hypothesis excludes it, and the odd-dimensional ℝ³ carries no nondegenerate two-form at all.
- On T² the path ω_t=(1+t)dθ∧dφ has classes (1+t)[dθ∧dφ] that are not constant, so no isotopy with φ_t*ω_t=ω₀ exists; the exactness hypothesis ∂_tω_t=dα_t excludes it, while ω_t=dθ∧dφ+(t/2) d(sin θ dφ)=(1+(t/2)cos θ)dθ∧dφ is symplectic for every t∈[0,1], satisfies it, and Moser's isotopy exists.
- On the flat T² with the product metric and orientation dθ∧dφ, the exact form η=cos θ dθ∧dφ has Δη=dd*η=η and η⊥dθ∧dφ, so Gη=η and the primitive selector gives Sη=d*η=−*d*η=sin θ dφ, with dSη=η; the opposite sign convention for d* would return −sin θ dφ, whose differential is −η. The harmonic part of (1+(t/2)cos θ)dθ∧dφ is dθ∧dφ for every t, while that of (1+t)dθ∧dφ is (1+t)dθ∧dφ, which is why the first path is cohomologous and the second is not.

*Needs:* Tau Ceti `SmoothTwoForm`, `IsSymplectic`, `stdSymplecticForm`, the symplectic-basis API and the tame/compatible carriers; DifferentialGeometry 0.1, 0.3, 0.4, 1.1–1.4, 3.2–3.5, 5.4, 6.1–6.2 and 8.5; ComplexKahlerGeometry K5a's harmonic projection, Green operator, Hodge splitting and Sobolev-scale elliptic estimate on compact oriented Riemannian manifolds, and its real Hodge star for the four-dimensional statement; McDuff–Salamon, *Introduction to Symplectic Topology*, §3.2 (source, by locator).

### 4.2 Local theory (F2.2)

McDuff–Salamon, Chapter 2. Construct the following local analytic
floor, before branched-cover normalization, using F1.2's vector Carleman
similarity principle and elliptic regularity:
a. For J of class C¹ and a nonconstant C¹ curve on a connected
   domain, first obtain W^(2,p) regularity, p>2, from PH5.1 with ℓ=1. Prove local unique
   continuation and isolated point-preimages. Apply the similarity
   principle also to its differentiated CR equation after trivializing
   the pulled-back complex tangent bundle; prove isolated critical points.
   Compact closed domains therefore have finite critical sets and finite
   fibers, hence finite u⁻¹(u(Crit u)) (MS Lemma2.4.1).
b. Straighten an embedded reference disc to (a,0) with J(a,0)=i,
   choose a J-complex basis {∂_su₀,Z₂,…,Z_n} along the disc,
   and use its complex normal frame in the local coordinate map
   Φ(a,x+iy)=u₀(a)+Σ_(j=2)^n(x_jZ_j(a)+y_jJ(u₀(a))Z_j(a)), a=w₁,
   in a real target chart. Retain
   the finite-regularity budget: for C^ℓ J, ℓ≥2, the chart is
   C^(ℓ−1). Prove the transverse Lipschitz/normal derivative control
   of the transformed J directly from this frame-linear construction; do not
   infer full C¹ coefficients from an arbitrary C¹ chart (Lemma2.4.2).
c. Prove the local accumulation-to-factorization lemma (Lemma2.4.3):
   if u₀(0)=u₁(0), du₀(0)≠0, J is C², and exact coincidences
   u₀(z_ν)=u₁(ζ_ν) have z_ν,ζ_ν→0 with ζ_ν≠0, then locally
   u₁=u₀∘φ for holomorphic φ with φ(0)=0. The second branch may
   be critical. In b's adapted coordinates write u₁=(a,b). The normal
   coefficient control gives |∂̄b|≤C|b||du₁|. Set
   C̃=−(∂̄b)b*/|b|² where b≠0 and0 otherwise; it is bounded
   on a smaller compact disc and ∂̄b+C̃b=0. F1.2's vector
   similarity writes b=Gσ with G invertible and σ holomorphic.
   The accumulating zeros force σ=0; the tangential curve equation
   then makes φ=a holomorphic. This proof uses no full Micallef–White
   normal form, root-of-unity exclusion or simple-branch isolation.
F2.6b constructs the genus-zero factorization through a simple sphere
and the simple/somewhere-injective comparison from this local floor; the
arbitrary-genus closed-source normalization is a downstream generalization
(AnalyticStableMaps §0.5 consumes this floor, see Downstream consumers).
Construct Oh's boundary-injectivity for totally real boundary separately.

**Local branch and adapted-coordinate comparisons.**

- Local multiplicities and similarity factorizations are independent of coordinates, and isolated zeros are asserted only for a nonzero solution.
- The adapted normal coefficients have the stated transverse control, and the accumulation factorization retains its stronger C² hypothesis.

**Checks.**

- For u(z)=z², du=2z vanishes only at 0 and the local covering degree is 2; confusing criticality with a constant map would lose this branch.
- For u₀(z)=(z,0), u₁(ζ)=(ζ²,0), the coincidence factorization is φ(ζ)=ζ², whose derivative at 0 is 0; the second branch need not be immersed.
- The constant zero map has an entire disc of zeros and critical points, so the nonconstant hypothesis excludes it from the isolated-zero statement.

*Needs:* F1.2's vector similarity principle (PseudoholomorphicCurveAnalysis §3.5) and PseudoholomorphicCurveAnalysis §5.1's elliptic regularity; F1.1's Sobolev adapters; McDuff–Salamon Lemmas 2.4.1–2.4.3 (source, by locator).

### 4.3 Compactness (F2.3)

(MS Chapter4, including Theorem4.1.2, Lemmas4.3.1/4.3.4/4.5.1 and Exercises4.5.2/4.5.5). Construct interior and boundary mean-value/ε-regularity estimates, monotonicity, and finite-Dirichlet-energy puncture removal on almost complex manifolds of real dimension2n, under compact-image and uniform geometry hypotheses. Supply a smooth symplectic form ω taming J on a neighborhood of the fixed compact target-image set K. At boundary punctures use a native `SmoothEmbedding` i:L→M with closed image, and the native `TauCeti.IsMaximalTotallyReal` condition pointwise on `i.tangentRange`. Compare it with dim_ℝL=n and TL⊕JTL=TM|L through the native complement/finrank API. Require all boundary images in a specified compact K_L⊂L, with uniform smooth geometry on fixed neighborhoods; compact L is the case K_L=L. Include Lagrangian boundary as a specialization; the maximal totally real branch does not require ω|TL=0.

Construct a smooth auxiliary J-Hermitian metric making JTL orthogonal to TL and with vanishing Levi-Civita second fundamental form near K_L. Consume [HopfRinow Layer1](../../Completed/HopfRinow/README.md#layer-1-the-geodesic-equation-the-flow-and-the-exponential-map)'s Levi-Civita regularity and pullback/along-curve differentiation, and [RiemannianGeometry R1/R5a](../RiemannianGeometry/README.md#r5a-immersion-geometry-and-first-variation)'s curvature and second fundamental form, with DG's metric/partition calculus. Own the two-parameter pullback-connection adapter, torsion-free identity ∇_t u_s=∇_s u_t, and chart energy/curvature calculation here. Use adapted submanifold coordinates and local metric jets, patched by cutoffs whose derivatives in JTL vanish along L. Prove Δw≥−c w² and zero normal derivative of w=|u_s|²=|du|²/2. Reflect the scalar density evenly and prove the boundary mean-value estimate.

Consume GT Layer 1's normal-bundle neighborhood diffeomorphism.
Construct here its orthogonal exponential realization for the initial smooth
metric g₀ with TL⊥JTL, using HopfRinow Layer 1's exponential map.
For a closed embedded L in a finite-dimensional Hausdorff second-countable
ambient manifold, identify the normal quotient with the g₀-orthogonal complement
and prove `(tangentRange)ᗮ=J(tangentRange)`. Construct a positive smooth
radius function ρ on L such that exp restricted to |ν|<ρ(y) is a
diffeomorphism onto a neighborhood of L. Prove exp(y,0)=i(y) and, in the
zero-section splitting, d exp_(y,0)(v,ν)=di_y(v)+ν. Prove smoothness of
the inverse, shrink ρ over the compact K_L to a positive uniform radius,
and compare bundle norm with distance to L on the resulting compact core.
These exponential, derivative and radius comparisons are targets here;
a neighborhood diffeomorphism alone does not specify them. The proof
uses HopfRinow Layer 1's derivative of exp at zero, the inverse-function
theorem and the radius-shrinking argument of Lee, Introduction to Smooth
Manifolds, second edition, Theorem 6.24, pp. 139–140; Lee's stated
Euclidean-ambient theorem is the model for this general-ambient adapter. Use its native `RiemannianBundle`/`IsContMDiffRiemannianBundle` and compatible `IsRiemannianManifold` length/edist comparison. On this J-normal tube put β_(y,ν)(ζ)=−g_L(J⁻¹ν,dπ ζ), ν∈JT_yL. Prove β vanishes on the zero section, dβ tames J after shrinking the core, and |β|≤C dist(·,L). Consume the native linear Liouville pairing/sign; this analytic primitive is constructed on the normalized tube above.

For a finite-energy punctured half-disc, boundary mean-value makes all small semicircle arc lengths tend to0 and places the tail in the tube core, since its arc endpoints lie in K_L. Stokes on punctured half-annuli, with β|TL=0 and vanishing inner-arc action, gives E(u;B_r∩H)≤c length(u(r e^(iθ)))²≤c′rE′(r). Construct the integration adapter from DG5.6's Green identity on inset regions and C¹ limits at each nonpunctured boundary arc. Derive power decay E≤Cr^(2μ) and |du|≤Cr^(μ−1), for some μ>0, hence du∈L^p for some p>2. Radial lengths and angular diameters give a continuous limit, with boundary value in closed L. In one target chart the bounded map and L^p derivatives give W^(1,p) on the open half-disc, distributional CR equation there, and the Sobolev trace agrees with its continuous L-valued values on the straight edge. Construct the trace/chart comparison with F1.2's weak boundary-bootstrap formulation and obtain smooth extension and the extended CR equation.

Include finite-regularity versions with explicit derivative budgets: for each integer m≥3, smoothness through C^(m+2) of J and the auxiliary metric and C^(m+3) of the embedded boundary data suffices for a C^m extension, under the same energy/compact-image conditions and C³ regularity of the original solution up to the nonpunctured edge. In the scalar reflection step retain at least C³ for u and C² for J/metric. The smooth-data case gives a smooth extension. Construct the interior removal branch using the supplied taming form and uniform compact-image localization of its short-loop action/monotonicity estimates. Prove the plane/sphere and half-plane/disc end identifications on the same fixed-domain carriers.

Then construct Gromov compactness for strips/discs with maximally totally real boundary under energy bounds and these compact-image/uniform-geometry hypotheses, bubbling into trees of discs and spheres. Prove the rescaling, boundary charts and named estimate/removal comparisons before using the bubble conclusion. The domain scope is fixed genus-zero surfaces.


**Normalized tube and compactness/removal adapters.**

- The exponential tube fixes the zero section, has differential (v,ν)↦di(v)+ν there, and has a smooth inverse on the chosen positive-radius domain.
- The boundary primitive vanishes along TL and satisfies its distance bound; rescaling and removal preserve the compact-image and regularity hypotheses.

**Checks.**

- For L=ℝ⊂ℂ with the Euclidean metric, exp(x,iy)=x+iy and its vertical derivative is i; composing with fiber dilation 2 gives 2i and fails the required normalization.
- In that model β=−y dx and dβ=dx∧dy, with |β|=|y|=dist(x+iy,L); the opposite sign would give a negative taming form.
- A constant half-disc has energy 0 and extends constantly across its puncture. For u(z)=1/z the energy near 0 diverges, so finite-energy removal cannot be applied.

*Needs:* F1.1–F1.2; F2.2's unique continuation; Tau Ceti `SmoothEmbedding`, `IsMaximalTotallyReal` and `tangentRange`; HopfRinow Layer 1; RiemannianGeometry R1 and R5a; GeometricTopology Layer 1's tube; DifferentialGeometry 5.6's Green identity; Mathlib's Hofer lemma.

### 4.4 Transversality (F2.4)

(McDuff–Salamon Chapter 3, §§3.1–3.2, the regular-structure and universal-moduli-space
theorems, by locator; for Hamiltonian cylinders `ℝ × S¹ → M`, Floer–Hofer–Salamon,
*Transversality in elliptic Morse theory for the symplectic action*, Duke Math. J. 80 (1995),
251–292, §5, by locator, whose unique-continuation and injective-point route is adapted here
to strips with totally real boundary, using the boundary injective-point argument of Y.-G. Oh,
*Fredholm theory of holomorphic discs under the perturbation of boundary conditions*, Math. Z.
222 (1996), 505–520, by locator): universal moduli spaces over Banach spaces of `J`'s,
Sard–Smale via somewhere-injectivity.


**Universal holomorphic section and regular moduli.**

- The universal derivative is split-surjective only under the specified injective-point and allowed-variation hypotheses.
- The parameter projection identifies its regular values with regular curves at the stated Fredholm index and derivative budget.

**Checks.**

- For an embedded complex line the preimage of a regular image point has size 1, permitting an isolated local variation.
- For z↦z² on the sphere, a generic image point has two preimages; it fails the somewhere-injective hypothesis.
- A constant map has du=0, so its J-variation term Y∘du∘j is 0; the injective-point argument supplies no surjectivity for it.

*Needs:* F0.0's sharp Sard–Smale and F0.5's finite-C^ℓ almost-complex parameter spaces; F2.2's somewhere injectivity; F1.2's adjoint identification.

### 4.5 Gluing (F2.5)

(Schwarz, *Morse Homology*, as the finite-dimensional model, then McDuff–Salamon
Chapter 10, its gluing theorem and surjectivity sections, by locator): pregluing, uniformly bounded
right inverses, quadratic estimates, Newton iteration, *including* surjectivity
onto neighborhoods of broken configurations, the historically under-written
half.


**Nonlinear gluing map.**

- The correction solves the nonlinear section with the fixed asymptotic and matching data, and is unique in the stated controlled neighborhood.
- The gluing charts cover a neighborhood of the broken stratum and their overlaps and ordered determinant maps respect iterated gluing.

**Checks.**

- For two rigid pieces with one breaking parameter, the glued dimension is 0+0+1=1; counting a translation parameter twice would give 2.
- For three rigid pieces there are two independent neck parameters, so the corner has codimension 2, not 3.
- In the linear surjective-piece case both obstruction spaces are 0, so the augmented sequence gives ker D_R≃ker D₁⊕ker D₂; the tanh cancellation example has obstruction dimension 1 and is excluded from this special case.

*Needs:* F1.5's extended-end operators and weights; F0.0's determinant gluing; F2.3's compactness; F1.2's estimates.

**Closed spheres and rational symplectic applications (F2.6).**
This block constructs closed genus-zero curves and their zero/one-marked
moduli on the same analytic substrate. Use compact connected finite-dimensional
Hausdorff symplectic targets, with countable atlases and no boundary, unless
an explicit common compact image set and uniform geometry are supplied.
All map/manifold hypotheses, regularity conditions and family bounds remain
in the statements. The complex orientation and F1.5's closed index
`ind_R D=nχ+2c₁` are fixed throughout. F2.2a–c is the local
analytic floor preceding part b. Part e's local normal-form construction
uses this floor, without quotient moduli. Part b proves the
no-open-noninjective-set lemma;
part e's simple-branch isolation consumes that lemma. The local normal form
uses no quotient moduli, compactness, transversality, intersection positivity
or global adjunction.

### 4.6a Sphere domains and automorphisms (F2.6a)

Use `OnePoint ℂ` with its native
complex charts, ComplexKahlerGeometry K1's real restriction and K7.1's
projectivization comparison. Fix `(0,1,∞)`, complex orientation and the
integral-one Fubini–Study form; scale this same form for other areas.
Reuse native `PSL(2,ℂ)` and its faithful algebraic action. Construct the
jointly continuous/holomorphic Möbius action, including infinity, and its
comparison with biholomorphic self-maps. Compare the SL/center quotient
topology with the open determinant-nonzero locus in ℂP³. Normalize determinants
by local square-root branches and descent; no global continuous square root
on ℂ* is used. Sharp triple transitivity is Tau Ceti's
`OnePoint.existsUnique_psl_smul_zero_one_infty_eq` at K=ℂ; prove
the biholomorphism from PSL to ordered triples of distinct sphere points. For surjectivity onto all
automorphisms, normalize infinity, use degree/local multiplicity one and
Cauchy estimates to show the resulting entire map is affine.

Construct full stabilizers of one, two and three points, their orbit maps,
and first/second jet coordinates with their source/target chart or connection
transition laws. The one-point stabilizer is ℂ⋊ℂ*, not Mathlib's unipotent
`Matrix.SpecialLinearGroup.lineStab`. Construct PSU(2)⊂PSL(2,ℂ) as the Fubini–Study isometry subgroup
and identify it with the image of the native SU(2) under its inclusion
into SL(2,ℂ) and center quotient. Prove that inclusion continuous and
identify its kernel after quotienting as {±I}. Use the finite closed
center argument for T2Space on PSL(2,ℂ), using
`Matrix.SpecialLinearGroup.finite_center` and the native quotient topology,
before compact-to-Hausdorff comparisons.
Through K7.1's projectivization map, send a complex line to its orthogonal
rank-one projector P and then √2(P−I/2), a unit traceless Hermitian matrix
for the Frobenius real inner product `Re tr(A*B)`. Use the orthonormal
Pauli basis `σ_i/√2`, with its orientation chosen to match the complex
orientation of the sphere, for the isometry to ℝ³ and prove equivariance with
LieGroups' SU(2) adjoint SO(3) cover, including the center quotient and
complex/outward sphere orientation. Compare the normalized area-one
Fubini–Study metric g_FS with the unit round sphere metric:
`g_round=4π g_FS`, where g_FS=ω_FS(·,j·) and ∫ω_FS=1. Construct
UT(S²,g_round)≃SO(3) by the oriented frame `(x,v,x×v)` and transport it
to this same OnePoint carrier and round metric. These comparisons
pin the rotational subgroup and unit frames used in part h.
Identify the quotient of four ordered distinct points by the
cross ratio, pinning the convention `(0,1,∞,z)↦z` and its permutation laws,
so `M(0,4)=OnePoint ℂ∖{0,1,∞}`.

For a compact connected complex Riemann surface of topological genus zero,
construct a biholomorphism to this fixed sphere. Build O(p) by transition
functions, its degree/c₁=1 comparison and holomorphic sections using
ComplexKahlerGeometry K4's bundle carrier. Apply closed linear RR to obtain
complex index2. Construct the canonical section of O(p) vanishing once at p;
choose an independent section and divide by that canonical section. The
ratio is a nonconstant meromorphic function with exactly one simple pole. Construct the
native finite holomorphic map, identify degree1 and consume
`TauCeti.RiemannSurface.biholomorphOfDegreeEqOne`. The complex atlas is an
input; a normalization atlas needed below is constructed there.
Construct the Euler/genus input independently: F1.5 on the trivial complex
line has real indexχ and is complex linear, so χ is even. On a compact
connected complex Riemann surface, holomorphic functions are constants by the
maximum principle; its complex kernel dimension1 gives χ≤2. Use
FuchsianOrbifolds Layer5's independent branched-cover Euler formula
`2=dχ(Σ′)−R`, d>0,R≥0. It makes χ(Σ′)>0; evenness and the bound give
χ(Σ′)=2 and topological genus0, before applying the O(p) construction.
This order precedes nonlinear moduli and uses no nonlinear uniformization
or GW theorem.

The constructions above have the following compatibility laws.

- The Möbius action and its marked normalizations agree on the native projective-line carrier, including the infinity chart.
- The ordered triple, first jet and second jet parametrizations retain their distinctness and nonzero-derivative hypotheses and commute with their stated stabilizers.

**Checks.**

- The unique Möbius map with (0,1,∞)↦(1,0,∞) is z↦1−z and the unique one with (0,1,∞)↦(1,∞,0) is z↦1/(1−z); a definition allowing all of ℂ⋊ℂ* to fix three points would not have uniqueness.
- Under the convention (0,1,∞,z)↦z, the quadruple (1,0,∞,z) has cross ratio 1−z, since z↦1−z carries (1,0,∞) to (0,1,∞); the quadruple (0,1,∞,∞) is excluded because its points are not distinct.
- z↦e^(iθ)z fixes 0 and ∞ and lies in PSU(2), while z↦2z fixes 0 and ∞, lies in the one-point stabilizer ℂ⋊ℂ* of ∞, and is not an isometry of the round metric; so the rotational subgroup is the unitary one, not the full stabilizer.

*Needs:* Mathlib `Matrix.SpecialLinearGroup.lineStab`; Tau Ceti `OnePoint ℂ` charts, `PSL(2,ℂ)`, `Matrix.SpecialLinearGroup.finite_center` and `biholomorphOfDegreeEqOne`; ComplexKahlerGeometry K1, K4 and K7.1; LieGroups Layers 3–5 and 9; FuchsianOrbifolds Layer 5; F1.5's closed index.

### 4.6b Simple maps and the quotient (F2.6b)

Define P_A as the entire smooth class-A
J-holomorphic sphere locus with somewhere-injectivity, where A is an integral
spherical homology class and ω(A)>0. Reuse native almost-complex structures,
`IsPseudoholomorphic`, actual map differentials and section bundles. Construct
its C-infinity topology and comparisons to sufficiently high W(k,p), p>2,
with the derivative budget from F0.

Own the genus-zero factorization through a simple sphere, built from this
roadmap's F2.2a–c local vanishing/coincident-germ and F2.3 removal floors
(Wendl, *Lectures on holomorphic curves in symplectic and contact geometry*,
arXiv:1011.1690v2 (internal Version 3.2), Proposition 4.3 and Definitions 4.4–4.5, printed p. 121;
McDuff–Salamon, second edition, Proposition 2.5.1, by locator). For a
nonconstant J-holomorphic sphere u with finite exceptional set
B=u⁻¹(u(Crit u)), define on S²∖B the relation Γ₀: two points are related
when the two branches of u near them differ by a holomorphic change of
source coordinate, the diagonal included. Prove from F2.2c that Γ₀ is a
closed equivalence relation whose first projection is a proper finite
covering of constant fibre cardinality d≥1, that its closure Γ in S²×S²
is an equivalence relation with finite classes and B is Γ-invariant, and
construct positive local multiplicities e_z, equal to 1 off B, with
`Σ_(ζ∼z) e_ζ=d`. Construct holomorphic charts on the quotient Σ₀=S²/Γ
from the local branch-product coordinate, prove the quotient is a compact
connected Riemann surface and π:S²→Σ₀ a finite holomorphic branched cover
of degree d with local degree e_z, and descend u to a continuous v with
u=v∘π, pseudoholomorphic off the finitely many exceptional values and
extended across them by F2.3's removal of singularities. Prove that the
coincident-germ multiplicity of v is 1. Use FuchsianOrbifolds Layer5's
degree/Riemann–Hurwitz formula and part a's independent genus-zero
identification to identify Σ₀ with the fixed sphere: 2=dχ(Σ₀)−R, d>0 and
R≥0 imply χ(Σ₀)>0, hence genus0. Transport the actual map, degree, class
and complex orientation through that biholomorphism and prove
u_*[S²]=d v_*[S²] integrally. Compare π with the pinned
`FiniteHolomorphicMap` carrier: its `degree` is d and its local
multiplicities are e_z.

Define a nonconstant sphere to be simple when it does not factor through a
holomorphic map S²→S² of degree greater than 1. Prove the equivalence of
simplicity, d=1 in the construction above, and the existence of an
injective regular point (a point z with du(z)≠0 and u⁻¹(u(z))={z});
prove that for a simple sphere the noninjective locus
`{z : du(z)=0 or #u⁻¹(u(z))>1}` is at most countable with accumulation
only at critical points, hence finite on the closed sphere. Prove
uniqueness of the simple factor up to a unique biholomorphism compatible
with π. Construct the identification of this simple locus with P_A and
the map, topology and source-reparametrization comparisons required below. Retain the full critical-value
preimage B=u⁻¹(u(Crit u)) in this application; isolated crossings of distinct
branches are not identified by the coincident-germ relation. Nonconstant
curves with nonprimitive class may still be simple. Primitivity rules out a
multiple cover but does not rule out splitting into different positive-energy
classes. No four-dimensional intersection-positivity theorem or part e branch
normal form is a premise of this factorization/sphere-identification application.

The right action is `(u,g)↦u∘g`. Prove that simple-map stabilizers are trivial
using an injective regular point and holomorphic uniqueness. Prove properness
on the nonconstant simple-map locus: an escaping PSL sequence has a normalized
rank-one limit and converges to a constant off one point, contradicting
smooth convergence of both maps in the properness test. Establish the actual
metrizability, countable charts and properness criteria used.
For regular solutions construct slices through three distinct injective
points with codimension-two image incidence constraints. Prove chart
independence and a Hausdorff second-countable smooth quotient. Reparametrization
loses derivatives: prove C^r dependence from W(k+r,p) to W(k,p), then
bootstrap finite-dimensional solution slices; no smooth action on a single
fixed Banach completion is assumed. Orient det(D) by deformation to complex
linear CR operators and give the complex orbit orientation, orbit-first
quotient convention and naturality. The unmarked dimension is
`2n+2c₁(A)−6`.

Construct the one-marked quotient `(P_A×S²)/PSL` under
`(u,z)·g=(u∘g,g⁻¹z)`. It is the associated sphere bundle over unmarked
moduli, with dimension `2n+2c₁(A)−4` on the regular locus and smooth
well-defined evaluation `[u,z]↦u(z)`. Construct target-symplectomorphism,
parameter, marking and representative-change comparisons. Nonregular
loci retain their actual topology, without an asserted manifold structure.

The constructions above have the following compatibility laws.

- The factorization has a positive-degree branched cover, a simple factor and the stated uniqueness up to reparametrization.
- The marked quotient and evaluation respect representative changes; manifold dimensions are asserted only on the regular locus.

**Checks.**

- For u(z)=(z²,0) composed with an embedded line, d=2 and R=2 (ramification e=2 at 0 and at ∞), so 2=2·2−2 and u_*[S²]=2[line]; the simple factor is the line itself.
- The parametrization t↦(t²−1, t(t²−1)) of the nodal cubic is simple (d=1) but not injective, since t=±1 both map to the origin; its noninjective set {±1} is finite and the two branches at the node are separate Γ-classes, so simplicity is weaker than injectivity.
- A constant sphere has no simple factor and the theorem is not applied to it; a definition applying the factorization to it would need d=0, and a definition taking B to be Crit(u) alone would miss the noncritical partner of a critical point for z↦z²(z−1) composed with a line.

*Needs:* §4.2; F2.3's removal of singularities; F2.6a's genus-zero identification and `PSL(2,ℂ)` action; Tau Ceti `FiniteHolomorphicMap` and `degree`; FuchsianOrbifolds Layer 5; F0.0's determinant orientation; F1.1's reparametrization regularity; Wendl Proposition 4.3 (source).

### 4.6c Energy and compactness (F2.6c)

Construct the global closed-surface energy
as half the integrated raw norm-square of du for the associated tame metric
and a conformal domain metric. Prove chart/conformal invariance, equality
with `∫u*ω=ω(A)` for J-holomorphic maps, and the integral-homology/de Rham
comparison. Include Stokes, positivity, zero-energy constancy, degree scaling
and product projections. The native energy-density identity is a local input.
For ω-compatible J with `g(v,w)=ω(v,Jw)` prove the degree-two Wirtinger
inequality on each tangent space: `ω(v,w)≤|v∧w|_g`, where
`|v∧w|_g²=g(v,v)g(w,w)−g(v,w)²`, with equality for linearly independent
v, w exactly when `w=av+bJv` with `b>0`, that is, when the oriented plane
(v,w) is J-complex with its complex orientation. The proof is
Cauchy–Schwarz: `ω(v,w)=g(Jv,w)`, Jv is g-orthogonal to v and of the same
length, and only the component of w orthogonal to v contributes to either
side. This pointwise linear statement needs no integrability and no
closedness. Deduce the pointwise chain
`(1/2)|du|²≥|∂_su∧∂_tu|_g≥ω(∂_su,∂_tu)` for a map u from a conformal
surface, the first with equality exactly when du is conformal and the
second exactly when rank du≤1, or rank du=2 and its image plane is
J-complex and positively oriented,
both together exactly when `∂_tu=J∂_su`; integrating gives
`E(u)≥Area_g(u)≥ω(A)`, with equality throughout exactly for J-holomorphic
u. For merely tame J only the energy identity for J-holomorphic maps above
is used; the area inequality is stated for compatible J alone.

For K compact in the C-infinity topology on smooth tame J and a=ω(A)>0,
assume explicitly that every
nonconstant J-sphere, for every J∈K, has area at least a. Prove compactness
of the zero/one-marked class-A quotient over K. Extend the fixed-domain
analytic compactness construction to the closed sphere: uniform elliptic and
mean-value estimates, rescaling, removal, finite energy quantization,
no-neck energy and neck oscillation/diameter control. Construct integral
class splitting `A=Σd_i A_i` by homotopy and capping in small target charts;
vanishing real ω area alone does not identify an integral class.
The area bound permits exactly one positive-energy component and excludes
its multiple covering. Recenter by Möbius maps if the principal component
is constant. With at most one mark, prove by tree valence/stability that
there is no stable constant subtree; collapse unstable constants and pass
the mark to its limit on the surviving sphere. Establish C-infinity
quotient convergence and family/evaluation continuity, then compactness
from the countable metrizable models. Include the standard ℂP² line
moduli, dual-projective-plane and line-point incidence identifications.

The constructions above have the following compatibility laws.

- Closed-surface energy is conformally invariant; precomposition with a holomorphic branched cover of degree d≥1 multiplies it by d. For compatible J it equals symplectic area on J-holomorphic maps, and zero energy on a connected source forces constancy.
- Under the minimum-area hypothesis, the quotient convergence and evaluation retain integral homology class and rule out multiple positive components.

**Checks.**

- For u(s,t)=s in ℂ, the energy density is 1/2, wedge area is 0 and symplectic area is 0. The second inequality is an equality at rank one, while the first is strict and u_t=0≠i=Ju_s.
- For a constant map all three densities are 0, rank du=0 and u_t=Ju_s=0; the combined equality criterion includes this case.

- On ℂ with ω=dx∧dy, J=i and the Euclidean metric, v=1 and w=i give ω(v,w)=1=|v∧w|, equality with (a,b)=(0,1); w=−i gives ω(v,w)=−1<1=|v∧w|, so a model with J replaced by −J, whose equality planes are (v,−Jv), fails this witness; w=1+i gives ω(v,w)=1 and |v∧w|²=1·2−1²=1, equality with (a,b)=(1,1), so equality does not force w⊥v.
- The holomorphic map z↦z² has ∂_su=2z, ∂_tu=2iz and ½|du|²=|∂_su∧∂_tu|=ω(∂_su,∂_tu)=4|z|² at every point, while z↦z̄ has ½|du|²=|∂_su∧∂_tu|=1 and ω(∂_su,∂_tu)=−1: its image planes are complex but negatively oriented, so its area equals the domain's while ∫u*ω is the negative; the orientation clause of the equality case separates the two.
- The map x+iy↦x+2iy has ∂_su=1, ∂_tu=2i, so |∂_su∧∂_tu|=2=ω(∂_su,∂_tu) (its image planes are J-complex) but ½|du|²=5/2>2: area equality without energy equality, and u is not J-holomorphic, so the two equality cases are distinct.

*Needs:* Tau Ceti's energy carriers; F2.3's fixed-domain compactness; F2.6a–b; F2.1's compatible-J carriers; the Wirtinger inequality above; DifferentialGeometry Layer 8; McDuff–Salamon, *J-holomorphic Curves and Symplectic Topology*, Lemma 2.2.1 (source, by locator).

### 4.6d Transversality and degree (F2.6d)

Construct universal simple-sphere
sections and localized J variations with F0's split Fredholm range and
finite-order Sard–Smale budget, first in C^ℓ tame J spaces. In the tame
case variations anti-commute with J; for compatible J add the symplectic
symmetry condition `ω(v,Yw)=ω(w,Yv)`. Prove in each of these actual tangent
spaces the localized cokernel-surjectivity linear algebra. Establish the
smooth-J residual theorem by a countable exhaustion of compact pieces
with uniform image/derivative/injectivity bounds: regularity is open on
each piece, finite-C^ℓ perturbations give density, and smooth approximation
relative to the prescribed region plus the Taubes countable-intersection
argument gives a residual subset of smooth J. Use the quantitative
simple-point condition at some z,
`inf_(ζ≠z) d(u(z),u(ζ))/d(z,ζ)≥1/K`, together with `‖du‖∞≤K`;
for a spatially relative theorem also bound the image point's distance
from the fixed region below by1/K. Prove these pieces cover every relevant
simple curve for some K. PH5.2's uniform elliptic bootstrapping makes the bounded
pieces compact; this gives openness and the C^ℓ-regular/smooth-approximation
density argument of McDuff–Salamon §3.2, printed54–56. Carry the same
budgets, compact-piece estimates and endpoint-relative smoothing to paths. Prove
surjectivity modulo map variations
by pairing a nonzero adjoint section with a J variation near an injective
point, including the anti-commuting endomorphism linear algebra and bump
extension. Prove the relative theorem when each relevant map has an
injective point in the allowed open perturbation region. For a prescribed
compact inner ball and collar inside an exact open ball, Stokes excludes a
nonconstant sphere lying wholly there; the dense injective locus supplies
an allowed point outside the fixed region.

For regular endpoint J's and generic smooth paths fixed near their endpoints,
construct the compact oriented one-marked universal cobordism under part c's
uniform area bound. Use parameter-first orientation; its boundary is the
final moduli minus the initial moduli. Construct evaluation pushforward and
degree invariance using AlgebraicTopology's relative fundamental classes.
Degree+1 implies surjectivity. Nonregular endpoints require a regular
approximation/compactness passage or another explicit regularity theorem.
The path interior need not keep a spatial germ fixed when only its final
endpoint has that prescribed germ.


**Universal sphere evaluation and degree.**

- The marked evaluation map descends under reparametrization, and the oriented universal family has boundary final minus initial moduli.
- Localized variations and endpoint-relative smoothing preserve the allowed perturbation region; the evaluation degree is unchanged along the stated compact cobordisms.

**Checks.**

- On S²×S² with product J, the one-marked A-ruling evaluation is the identity parametrization of the product, with degree +1.
- A constant path gives equal endpoint degrees 1−1=0, matching the total oriented boundary degree.
- Reversing the orientation of the same evaluation domain changes degree +1 to −1 without changing its image; a rank-only test would miss the sign.

*Needs:* F0.0 and F0.5; F2.6b–c; F1.2's adjoint sections; AlgebraicTopology's relative fundamental classes; McDuff–Salamon §3.2 (source, by locator).

### 4.6e Four-dimensional curves and regularity (F2.6e)

Construct positive local
intersection multiplicities of distinct simple J-branches, their chart
invariance, isolation, tangency and critical-branch cases, and the global
integral homological intersection formula. Assume no common open image
component when comparing two curves. Construct the Micallef–White
simultaneous normal form for a J-holomorphic map nonconstant on every
component meeting Ω, where Ω has compact closure and x₀∈u(Ω) lies
outside u(∂Ω). Prove finiteness of u⁻¹(x₀)∩Ω from isolated preimages
and compactness. For its points z_i construct pairwise disjoint U_i⊂Ω,
C² source charts φ_i:(U_i,z_i)→(ℂ,0), and one C¹ target chart
Ψ:(W,x₀)→(ℂ^n,0). With u_i=Ψ∘u∘φ_i⁻¹ obtain polynomial branches
`L_i u_i(z)=z^k_i(1,p_i(z))`,
with p_i(0)=0, Ψ_*J(x₀)=J₀, and the same unitary L for equal tangent
lines. Prove local injectivity of simple critical branches using part b's
no-open-noninjective-set lemma to exclude root-of-unity identifications.
For isolation
of distinct branches, use the lower bound on `|λa+μb|` when the leading
tangent vectors are independent, and the root-of-unity polynomial identity
when they are dependent. The linear similarity principle alone
does not supply this normal form.

Define the local index using compact source neighborhoods U_i and a
compact contractible target neighborhood W whose boundary contains no
intersection under consideration and with `W∩u_i(∂U_i)=∅`; perturb
transversely inside the preimages of W, keeping the images there inside W. Construct the cutoff perturbation replacing z^k by
`Π_(j=0)^(k−1)(z+jε)`, first giving a C¹ immersion with positive pulled-back
compatible two-form, then a smooth transverse immersion equal to u outside a prescribed
neighborhood of the noninjective set, including critical points and
nontransverse intersections between immersed branches. The form used for this local perturbation need not be
closed. Prove the local-index comparison, positivity and the strict
contribution from every critical branch; tangent immersed branches and
critical branches require these separate arguments. Use McDuff–Salamon,
*J-holomorphic Curves and Symplectic Topology*, second edition,
Theorem E.1.1 and E.2.1–E.2.4, printed655–663, for this construction.
Construct the simultaneous normal-form proof here, including its
Hartman–Wintner asymptotic expansion input and the C¹ simultaneous target
coordinate change, following the proof in Appendix E.5–E.7. The original
source is Micallef–White, [Annals141(1995),35–85](https://doi.org/10.2307/2118627).
Build the required local analytic package in the following order,
using F1.2's explicit Hölder Cauchy/Beurling estimates and Banach inversion.
Consume its normalized two-dimensional Beltrami inverse: C^(1+α)
coefficients give C^(2+α) coordinates for 0<α<1, with smooth
coefficients giving smooth coordinates. Here construct the
isothermal-coordinate/elliptic-principal-part comparison; the
full higher-dimensional Newlander–Nirenberg theorem remains CKG K1.
Prove Hartman–Wintner's [elliptic finite-order expansion](https://doi.org/10.2307/2372496)
for C² vector-valued u with u(0)=0 and
`|a u_ss+2b u_st+c u_tt|≤C(|u|+|du|)`, where a,b,c are real C^(1+α),
a,c>0 and ac−b²>0: either u vanishes identically or it has a nonzero
homogeneous leading polynomial together with its derivative asymptotic.
Use the flattened Laplacian, annular Cauchy–Green formulas, weighted
bootstrap estimates and the limiting derivative coefficient. This leading
polynomial is real homogeneous; holomorphicity needs the next CR argument.

Construct the punctured-disc symbol classes with every derivative bounded
by `|z|^(ℓ−order)` and prove their product/composition/inverse and
Cauchy-solution/removability rules. For ℓ≥2 prove the symbol inclusion
into local W^(2,∞), justifying weak derivative extension across the origin;
then C^(1,1) embeds into C^(1,α) on smaller discs for 0<α<1.
For E.6.4 prove the coefficient deviations a−1,b,c−1 have order k+1;
adding back the constants gives the required C^(1,α) elliptic coefficients.
The C² regularity of H=F₂−F₁ comes separately from E.5.10's C²
source reparametrizations and normal components; symbol order alone
does not imply C² at the origin. Retain that premise before using
Hartman–Wintner.
Obtain the single-branch form
`(z^k,F(z))` with F of order k+1. Construct E.6.2's smooth block
normalization using F1.2's actual Sobolev spaces X,Y and disc solver.
On the open set of u∈X with image in the J chart, use
F(u)=(½(∂s u+J(u)∂t u),u(0),∂s u(0)); its derivative at0 is the
normalized solver. Choose a sufficiently small nonzero ξ₀ in the chosen
complex tangent line and transverse centers x with (0,x,ξ₀) in the
inverse's domain. The discs u_x=F⁻¹(0,x,ξ₀), elliptic bootstrapping and
parameter estimates give smooth Φ(z,x)=u_x(z). Its derivative at(0,0)
is (ζ,ξ)↦ζξ₀+ξ, an isomorphism. For Ψ=Φ⁻¹ prove Ψ(x₀)=0,
dΨ(Π₀)=ℂ×0 and Ψ_*J=[[i,J₃],[0,J₄]], with J₃(0)=0 and J₄(0)=i.
Derive this differential from u_x(0)=x, ∂s u_x(0)=ξ₀ and J(0)=i,
with the Sobolev parameter estimates and their Morrey comparisons.
Prove E.6.5's leading-difference transformation law: the invertible
normal differential block transports the coefficient, preserving its
nonvanishing and order, with the source reparametrizations included.
For same-tangent branches, reduce their
difference consistently as H=F₂−F₁ to a uniformly elliptic inequality;
the CR coefficient-order estimate then makes its first nonzero homogeneous
term holomorphic. Finally construct the finite root-of-unity invariant
branch families, their order-separation averages, supported corrections
with derivative zero at the origin and their C¹ inverse estimates.
Treat equal orders, then a common multiple of differing orders, then
combine corrections in disjoint cones for distinct tangent directions.
These constructions give one simultaneous C¹ target change, not separate
incompatible charts for different branches. Follow Appendix E.3–E.7,
printed664–694, for this complete local proof route.

Prove singular adjunction for
a simple normalized curve in a real four-manifold:
`c₁(TX)(A)=χ(Σ)+A·A−2δ(u)`, δ≥0, with δ=0 exactly for embeddings.
Here δ is the total algebraic singularity number, the sum of signed
unordered local indices of the controlled transverse immersed perturbation.
Prove its nonnegativity from the local-index comparison and the strictly
positive total contribution in each critical-branch neighborhood; positivity
of a two-form on an immersed surface alone does not make every crossing positive. Prove
its independence of perturbations by the normal Euler/self-intersection
and Chern-class identities. Distinguish it from the cardinal count of
distinct self-intersection pairs: tangencies have higher weight and
critical branches contribute even without distinct preimages. Prove
the corresponding cardinal inequality and equality precisely for
immersions with transverse self-intersections. Consume CharacteristicClasses'
Euler, normal self-intersection and Whitney-sum comparisons.

For an embedded sphere construct the quotient real CR operator on its normal
line N using `TS²→u*TX→N`; retain the upper-triangular coupling and its exact
kernel/cokernel comparison. For a real CR line operator of degree d, F1's
zero count and RR give automatic surjectivity when d≥−1. At d=−1 the kernel
vanishes and index0 gives zero cokernel. At d≥0 evaluate the kernel at d+1
distinct points: zero counting makes this injective, while index2(d+1)
forces it to be an isomorphism and the cokernel to vanish. Prove the Sobolev
trace and finite-codimension restriction statement: one-point evaluation
of the kernel is onto, so a solution can be adjusted by a kernel section
to meet a zero point constraint. No smooth divisor-twist of a general
real-linear zeroth-order term is presumed. The tangent sphere operator
has degree2; the normal operator has degree A·A.

For square0 and c₁(A)=2, normal evaluation is an isomorphism of real
2-dimensional spaces, giving a local diffeomorphism of one-marked evaluation.
Prove finite-parameter smoothness and C-infinity dependence with estimates.
Compute the source tests: smoothing/genus/index changes from δ, and an
embedded Lagrangian S² has square−2 because J's tangent-to-normal
identification reverses the induced normal orientation.


**Local intersections and four-dimensional regularity.**

- Local intersection numbers are invariant under the allowed relative perturbations and add to the integral homological intersection number.
- The normal operator and its adjoint carry their stated Chern/zero-count identifications; common image components are excluded from isolated intersection counts.

**Checks.**

- The two coordinate complex lines in ℂ² meet with local intersection +1; reversing one real orientation would give −1 and is incompatible with complex orientation.
- The graphs w=0 and w=z² meet with multiplicity 2 at 0, whereas w=0 and w=z meet with multiplicity 1.
- Coincident graphs w=0 and w=0 have a whole complex line of intersections, so no isolated finite local number is assigned.

*Needs:* F1.2's Hölder Cauchy/Beurling estimates, Beltrami inverse and disc solver; F2.2's local floor and F2.6b's no-open-noninjective-set lemma; F1.5's line Riemann–Roch; CharacteristicClasses' Euler and Whitney-sum comparisons; Micallef–White and Hartman–Wintner (sources).

### 4.6f Nonsqueezing (F2.6f)

Prove `nonsqueezing`: for n≥1 and r,R>0, a
smooth symplectic embedding of the open Euclidean ball B(r)⊂ℂⁿ into
{z∈ℂⁿ | |z₀|<R} forces r≤R (Gromov, *Pseudo holomorphic curves in
symplectic manifolds*, §0.3.A, Corollary, pp. 310–311). The symplectic
form is Im⟨v,w⟩ over ℂ, equal to Σdx_j∧dy_j. Only the restriction of
the total function f to B(r) is required to be smooth and an embedding;
its derivative preserves that form at every point of B(r).
For the proof route first take each compact inner ball 0<r′<r.
Embed its bounded image into `S²(a)×T^(2n−2)` with a=πR²+ε and torus
periods large enough to avoid seams. Construct these symplectic embeddings
and normalizations. Prove from π₂(T)=0 and π₂(S²)=ℤ that all spherical
areas are integer multiples of a. Thus every positive area is at least a
for every tame J. The ruling class has c₁=2.
For product J identify all class-A curves by constant torus projection and
degree-one sphere projection, prove regularity using F1's line RR/zero count,
and identify one-marked evaluation with the identity with degree+1.

Extend the pushed-forward standard J near the inner ball by F2.1's relative
construction. Choose a constrained regular endpoint and an endpoint-relative
generic path from product J; part d and compactness give a sphere through
the center. Holomorphic monotonicity in the standard ball gives area at
least π(r′)², including positive local multiplicity at a critical point.
Its total area is a. Pass ε→0 and r′→r to obtain r≤R. Product-sphere
compactifications require their full spherical-area subgroup calculation;
large unrelated factor areas alone do not establish the same area gap.

*Needs:* F2.1's relative compatible-structure extension; Layer 3's line
Riemann–Roch; F2.6c–d's compactness and evaluation degree; F2.2's
holomorphic monotonicity with local multiplicity.

The constructions above have the following compatibility laws.

- The compactification and evaluation construction retains the specified class, marked point and common compact image; it identifies the limiting curve through that point.

**Checks.**

- For n=1 and f=id, r=R=1 is allowed: ω(1,i)=Im(i)=1 on both sides,
  and every point of the open unit ball has coordinate norm <1.
- The dilation f(z)=2z gives ω(2,2i)=4 while ω(1,i)=1, so it fails
  symplecticity. The compression f(z)=z/2 sends B(2) into the unit
  cylinder but gives 1/4 instead of 1, so it also fails.
- For r=2,R=1 the identity preserves ω, but z=(3/2,0,…,0) has
  norm 3/2<2 and first-coordinate norm 3/2>1, violating containment.
- At n=0 there is no first coordinate; at r=0 the ball is empty.
  The positive dimension and radius hypotheses exclude these vacuous models.

Before the ruling applications, prove the four-dimensional mixed-wedge
lemma: if ω₀ is a product symplectic form on complementary oriented
2-planes and a symplectic form β is positive on each plane, then
`ω₀∧β>0`. Evaluate on a product symplectic basis. Together with positive
ω₀² and β² this proves the whole convex path nondegenerate. Include
naturality under oriented linear changes of coordinates.

### 4.6g Rulings and relative recognition (F2.6g)

On equal-area S²×S², the two
ruling classes have square0, c₁=2 and minimum positive area. Parts b–e give
simple compact moduli, embeddedness, automatic regularity and evaluation
local diffeomorphisms. Evaluation degree+1 gives existence; intersection
positivity gives disjointness of distinct leaves in each class and a
unique transverse intersection between opposite leaves. Construct smooth
rulings, their family dependence, and the product diffeomorphism by
intersections, with smooth inverse. The raw map pulls ω back positively on both
coordinate planes: they map to the oriented J-ruling planes, with the
orientation fixed at the standard seeds and extended by nondegeneracy
and connectedness. A degree-one map alone is insufficient.

Let X be connected, noncompact, symplectic of dimension4 with H₂(X;ℤ)=0,
and a given symplectic end identification with standard ℝ⁴ outside a
compact set. Construct an extension agreeing with that map on a smaller
end. Choose a larger equal-area polydisc, a rounded compact cut and a
collared gluing to the product-sphere cap. Prove compactness of the cut
core, Hausdorffness and the smooth symplectic atlas of X′ from the closed
collared gluing; an open-overlap gluing alone does not ensure Hausdorffness.
Compute H₂(X′), its intersection form and equal area pairings by the actual
excision/Mayer–Vietoris maps. Fix product J on a neighborhood of
`(U×S²)∪(S²×U)`, where U is a round disc centered at ∞ in the chosen
cap coordinate.
The two transverse cap spheres are standard there; their embedded adjunction
gives c₁=2. They seed the two moduli spaces. On this X′, compactness and
evaluation local diffeomorphisms make the evaluation image open and closed;
connectedness and the seed imply surjectivity. Intersection positivity gives
one sheet. This argument does not assume that X′ is a product beforehand.
Construct the intersection diffeomorphism F using the standard seed
parametrizations. It fixes the two seeds and U×U and maps the cap-strip
coordinate leaves to themselves. It need not equal the end identification
on those strips. Normalize it as follows, in the cap coordinates.
On S²×U write `F(z,w)=(φ(z,w),w)`, where each φ(·,w) is an
orientation-preserving diffeomorphism, φ(z,w)=z for z∈U or w=∞, and
w↦φ(z,w) is holomorphic. The corresponding form on U×S² is
`F(z,w)=(z,θ(z,w))`, with each θ(z,·) an orientation-preserving
diffeomorphism, z↦θ(z,w) holomorphic and θ(z,w)=w for w∈U or z=∞. Prove these identities from the standard cap curves
and their transverse intersections, rather than assuming F is a product map.

Choose a smaller concentric round disc D compactly inside U and a smooth map ρ:S²→S²
which is constant∞ on D, is the identity off U, maps U to U, and has
nonnegative Jacobian. In a disc coordinate centered at∞ take
`ρ(ζ)=b(|ζ|)ζ` with b nondecreasing, zero near D and one near∂U;
prove smoothness, the support conditions and
`det(dρ)=b(r)(b(r)+r b′(r))≥0`. On
`(S²∖U)×U` replace F by `(φ(z,ρ(w)),w)`; on
`U×(S²∖U)` replace it by `(z,θ(ρ(z),w))`. Leave it equal to F
elsewhere. On the overlaps U×U both formulas are the identity, and
near the strip boundaries ρ is the identity. Prove the resulting F′
is a global diffeomorphism by its fiberwise diffeomorphism inverses,
is isotopic to F through these same formulas with radial interpolations,
and equals the end identification on `(D×S²)∪(S²×D)`.
For the moved graph direction, holomorphic dependence composed with ρ
has nonnegative Jacobian and the other component is the identity;
for the fiber direction use the orientation-preserving fiber map.
Thus F′*ω remains positive on both coordinate planes, including on the
transition annuli. This is the relative adjustment of McDuff–Salamon,
*J-holomorphic Curves and Symplectic Topology*, second edition,
Theorem9.4.7(ii), printed340–341; construct both symmetric strip maps.

To obtain a symplectomorphism, use the mixed-wedge lemma above for
β=F′*ω; the isotopy from F shows F′ preserves orientation, so β²>0
in the product orientation. This gives the symplectic form path. Compute
the relative cohomology difference and construct a primitive vanishing on
`(D′×S²)∪(S²×D′)` for a smaller concentric disc D′ compactly inside D. From a global primitive, use H¹=0 on the chosen neighborhood
of the two transverse cap spheres to subtract an extended exact primitive.
Prove H¹(U)=0 for U=(D×S²)∪(S²×D) by Mayer–Vietoris and
DifferentialGeometry's open-manifold de Rham comparison. For a global
primitive α choose f on U with df=α|U, take a smooth cutoff χ equal1
on a smaller cap neighborhood and supported in U, and extend χf by0.
Then α′=α−d(χf) has the same exterior derivative and vanishes on
that smaller neighborhood. Prove these extension/collar/support assertions
for this cap union and apply F2.1's compact-support Moser flow. Restrict
to the end-fixed symplectomorphism X≃ℝ⁴.


**Ruling and relative recognition maps.**

- The two ruling evaluations and their transverse intersections determine the product identification, with the seed and cap normalizations retained.
- The radial modification fixes the smaller caps and the resulting primitive vanishes there before the relative Moser flow is used.

**Checks.**

- For A=[S²×pt] and B=[pt×S²], A²=B²=0 and A·B=1; swapping a self-intersection for the mixed one would lose uniqueness of leaf intersections.
- For the radial cutoff with b=0 near the inner cap, det dρ=0; for b=1 near the outer boundary, det dρ=1. Nonnegative Jacobian does not imply that ρ itself is a diffeomorphism.
- If α=df on the cap neighborhood and χ=1 there, α−d(χf)=0 there and d(α−d(χf))=dα globally; merely multiplying α by a cutoff would add an unwanted dχ∧α term.

*Needs:* F2.6b–f; F2.1's compact-support Moser flow; DifferentialGeometry's open-manifold de Rham comparison; AlgebraicTopology's Mayer–Vietoris sequence and intersection forms; McDuff–Salamon Theorem 9.4.7 (source, by locator).

### 4.6h The equal-area group (F2.6h)

Consume
[GeometricTopology Layer3](../GeometricTopology/README.md)'s
compact-source weak Whitney C-infinity topology and topological-group
construction on the native `Diffeomorph` carrier, including inversion
and evaluation.
Construct the symplectic subgroup with the shared pullback predicate and
its action on integral H₂. Define G₀ as the kernel of that action. Fix the
product round J₀ and p₀=∞. Let E consist of `(J,u,v)` where u and v
parametrize respectively an A and a B leaf and `u(p₀)=v(p₀)`.
At J₀ identify the fiber with PSL(2,ℂ)² by
`(a,b)↦(z↦(az,bp₀),w↦(ap₀,bw))`. Independent reparametrization does not
preserve the common-value incidence; at a fixed value the fiber uses the
one-point stabilizers.

Construct a deformation of E relative to standard rotations onto
K=SO(3)×SO(3), acting on OnePoint through part a's explicit PSU/adjoint
and unit-frame comparisons. Over the common value x, identify parametrizations by
nonzero complex first derivatives in the two ruling lines and their
second covariant jets, using chosen smooth complex connections and part a's
jet inverse. Prove all transition laws and smooth/continuous inverse
dependence. Normalize derivative lengths and contract the affine second-jet
directions to zero, leaving the two unit-frame bundles over X. Transport
these frames along F2.1's contraction of tame J to J₀ using metric
connections/projections and ODE estimates. At J₀ they are the round tangent
unit-frame bundles, hence K. Choose connections and normalization fixing
every rotational parametrization. Prove actual C-infinity continuity and
the K-relative property. Contractibility of the J base and a fiber homotopy
type alone are insufficient.

Construct the deformation retraction of PSL(2,ℂ) onto PSU(2),
followed by the adjoint homeomorphism to SO(3), on the native groups.
LieGroups Layer9 owns the general Cartan decomposition. Here construct
its explicit determinant-one2×2 computation: for g∈SL(2,ℂ), set
H=g* g and P=(H+I)/sqrt(tr H+2), using the positive real trace
and square root, embedded in ℂ. By Cayley–Hamilton prove P²=H,
P positive and det P=1. Identify P with native CFC.sqrt H using
MatrixOrder and CFC.sqrt_unique; this gives the standard polar factor,
rather than another square-root construction. Prove U=gP⁻¹∈SU(2)
and continuous dependence directly from the explicit formula. Contract
P to I by Q_s=((1−s)P+sI)/sqrt(det((1−s)P+sI)), with positive
real determinant and root. Prove Q_s positive, det Q_s=1, Q₀=P
and Q₁=I, so g_s=UQ_s stays in SL(2,ℂ) and fixes SU(2).
Prove −g=(−U)P. The center-quotient SL→PSL is open, hence its
product with [0,1] is a quotient map; use this for joint continuous
descent of the homotopy. Its image is part a's PSU(2). Consume
LieGroups' worked SU(2)/SO(3) acceptance example, based on Layers3–5:
the surjective adjoint cover Ad:SU(2)→SO(3), with kernel{±I}; derive the center-quotient
homeomorphism used in part a. No second matrix group or double cover is introduced.

Define A:G₀→E by pushforward of the standard data and reconstruct F:E→Diff(X)
by intersections of leaves. Prove joint C-infinity continuity, inverse
continuity, finite-parameter smoothness and FA=id. The form β=F*ω is
positive on both standard coordinate planes, so the earlier mixed-wedge
lemma proves every `(1−t)ω+tβ` symplectic. The named H₂ basis
and equal areas give `[β]=[ω]`. Apply F2.1's continuous primitive selector
S and Moser field `ι_(X_t)ω_t=−S(β−ω)`. If ψ_t*ω_t=ω, put
B(e)=F(e)∘ψ₁(e). Prove B maps to G₀, BA=id by S(0)=0, and B fixes K.
For the K-relative deformation H of E, the homotopy BHA deforms G₀ onto K.
Only then identify G₀ with the identity component. For the full group,
compute the intersection/area-preserving integral H₂ actions as identity
and swap, realize swap by factor exchange and prove the split homotopy
comparison with `(SO(3)×SO(3))⋊ℤ/2`.


**Symplectic subgroup and relative deformation.**

- The subgroup topology and action on integral H₂ use the native diffeomorphism topology; G₀ is the kernel of that action.
- The frame/jet normalization and polar deformation fix the rotation subgroup pointwise and respect the quotient by the center.

**Checks.**

- At g=I, H=I and P=(H+I)/sqrt(tr H+2)=2I/2=I; the deformation fixes I.
- For g=diag(2,1/2), H=diag(4,1/4), sqrt(tr H+2)=5/2 and P=diag(2,1/2), with P²=H and det P=1.
- The equal-area factor swap sends A to B and B to A, so its H₂ matrix is [[0,1],[1,0]] and it is outside G₀; a product rotation acts by I and lies in G₀.

*Needs:* GeometricTopology Layer 3's Diff topology; F2.6g's rulings; F2.6a's PSU/adjoint comparisons; LieGroups Layer 9 and the SU(2)/SO(3) example; F2.1's primitive selector and Moser field; Mathlib `CFC.sqrt`.

### 4.7 Compact Lagrangians and forced holomorphic discs (F2.7)

For n≥1 and a nonempty compact smooth embedded boundaryless Lagrangian L in standard ℂⁿ, construct a nonconstant standard-holomorphic disc u:(D,∂D)→(ℂⁿ,L), smooth up to its boundary. Prove existence with boundary in each nonempty connected component of L. The domain is the fixed parametrized closed unit disc; no automorphism quotient is taken.
The componentwise headline is `exists_nonconstant_holomorphic_disc_in_component`;
choosing a point gives its unpointed nonempty corollary.

Use native `SmoothEmbedding`, with the dimension-n real manifold model for L and pointwise isotropy expressed by `mfderiv`, transported by `NormedSpace.fromTangentSpace ℝ`. Prove this agrees with isotropy of the native `tangentRange`. Transport that
range into the doubled-real model and prove equivalence with native
`stdSymplecticForm.IsLagrangian` using the dimension-n hypothesis and
`SymplecticForm.IsIsotropic.isLagrangian_of_finrank`; include the range
finrank and orthogonal-complement comparisons. Under the real-linear identification (x,y)↦x+iy, prove `stdSymplecticForm(v,w)=Im⟨v,w⟩_ℂ=ω₀(v,w)`, where ω₀=Σdx_j∧dy_j, J₀=i and the real Euclidean inner product is Re⟨·,·⟩_ℂ. Include the differential of this identification. Orient D by ds∧dt and its boundary counterclockwise; set |du|²=|u_s|²+|u_t|². The operator below is 2∂bar in F1.2's convention. Put α=(1/2)Σ(x_jdy_j−y_jdx_j); construct dα=ω₀ and d(i*α)=0 from the standard linear differential-form and native Liouville comparison before the energy calculation.

1. **Boundary mapping spaces and index.** Specialize F2.3's normalized exponential tube to the Euclidean metric, with its smooth inverse, projection to L, and positive uniform radius for compact L. Composing the inverse tube with its base projection gives a smooth retraction near i(L), with r_L∘i=id; its restriction supplies smooth lifts of boundary maps to L. Do not identify the native quotient normal-space construction with this tube theorem.

   Construct the boundary-adapted local-addition adapter and W^(1,p) mapping-space charts, p>2, in the component of constant maps. Use the smooth tube retraction r_L and smooth orthogonal projections P_T(y),P_N(y). For q=i(y)+ν in a small tube put y′=r_L(i(y)+P_T(y)v) and
   `B(q,v)=i(y′)+P_N(y′)(ν+P_N(y)v)`.
   Prove B(q,0)=q, and J_q=D_v B(q,0) is Id for q∈i(L), hence invertible on a smaller tube. Normalize to B(q,J_q⁻¹v), whose v-derivative at0 is Id throughout that tube. Blend with q+v by a smooth base cutoff equal to1 near i(L); prove the resulting addition has an open zero-section domain and that (q,v)↦(q,A(q,v)) is a diffeomorphism onto a neighborhood of the diagonal. Prove, for q∈i(L) and small v, A(q,v)∈i(L) iff v∈T_q i(L), by invertibility of the nearby normal projection restricted to N_yL. Expose trace compatibility, chart inverses and transitions, and smooth evaluation at a fixed boundary mark. Consume F1.1's Sobolev trace/Nemytskii estimates and F0's Banach-manifold floor. For each component of L use the open-and-closed mapping-space part whose boundary lies there, rather than construct a new component embedding. Inherit second countability of L from its embedding into ℂⁿ before applying the tube supplier.

   For a real-valued H(λ,z,w) define the section `S(H,λ,u)=u_s+i u_t−∇_w H(λ,z,u)`. Derive all map/Hamiltonian/parameter derivatives and the totally-real boundary linearization. Consume F1.4's single Maslov construction and homotopy invariance to give the constant relative class A₀ index μ(A₀)=0, and F1.5's bordered Riemann–Roch to give fixed-λ Fredholm index n and parameterized index n+1. For integers r≥2, k≥n+2 and ℓ≥k+r+2, prove the section W^(r,p)→W^(r−1,p) is jointly C^k, including boundary charts and the target-gradient derivative. Compare W^(1,p) solutions and these completions by F1.2's linear and nonlinear boundary regularity before invoking Sard–Smale.

2. **Forcing and image bounds.** Put R=max_(x∈L)|i(x)| and C=2R; prove R>0 from the positive-dimensional embedding and nonemptiness. Fix |a|>C. Begin with H_base(λ,z,w)=λ Re⟨a,w⟩_ℂ, so ∇_w Re⟨a,w⟩_ℂ=a. Keep H(0,z,w)=0, H(1,z,w)=Re⟨a,w⟩_ℂ and H(λ,z,w)=λ Re⟨a,w⟩_ℂ for |w|≥C, with smooth extensions across the parameter endpoints.

   Specialize [DG5.6.3's planar Green theorem](../DifferentialGeometry/README.md#layer-56-greens-theorem-for-planar-regions-and-curves). Apply it componentwise on discs D_r with r<1, where u is smooth on a neighborhood, and pass to r→1 using C¹ continuity up to the boundary. F1.1's W^(r,p) embedding for r≥2,p>2 and F1.2's bootstrap supply that regularity. This radial-limit adapter uses the open discs and the stated boundary continuity. If u_s+i u_t=a with u(∂D)⊂i(L), the identity on D_r is `πr²a=r∫₀^(2π)e^(iθ)u(re^(iθ))dθ`; hence `πa=∫₀^(2π)e^(iθ)u(e^(iθ))dθ` and |a|≤2R. Thus the λ=1 solution space is empty. Where |u|>C the forcing is constant, so u is harmonic and |u|² is subharmonic. The boundary has |u|≤R<C; use [PDE C13's weak maximum principle](../PDE/README.md#32-maximum-principles-the-hopf-lemmas-and-the-aleksandrovbakelmanpucci-estimate-c13) on each positive superlevel component to prove |u|≤C everywhere. The exclusion estimate uses radius R, while the image estimate uses radius C.

3. **Energy and fixed-disc compactness.** Consume native `SymplecticForm.stdComplexLineEnergyDensity_sub_two_mul_symplecticForm` and the `stdComplexLineEnergy` integral carrier. Instantiate the density identity with the real differential and the forcing equation, and prove the finite-integrability comparison with its real integral; retain signed symplectic area rather than the native integral of its positive part for arbitrary differentials. Derive the square-completion identity `(1/2)∫_D|du|²=∫_D u*ω₀+(1/2)∫_D|∇_w H(λ,z,u)|²`. The same DG5.6.3 radial-limit adapter gives ∫_D u*ω₀=∮_(∂D)u*α. The boundary loop is null-homotopic in L in the constant relative class. Construct the factorization of closed-form periods through singular H₁ from DG8.4's smooth-chain integration and DG8.5's comparison, and apply it to i*α to obtain area0; no smooth extension of a mapping-space homotopy is presumed. The image bound and bounded forcing therefore give uniform energy. Extend F2.3's fixed-domain rescaling construction to these inhomogeneous sections: the bounded forcing tends to zero after interior or boundary rescaling. A derivative blowup produces a nonconstant standard-holomorphic plane or half-plane, with the compact-image and uniform totally-real geometry hypotheses retained. Use F2.3's interior and boundary puncture-removal theorem to obtain a sphere or disc bubble. Spheres in ℂⁿ are constant by exactness/Stokes and the holomorphic energy identity; also give the coordinate maximum-principle proof.

   Under the contradiction assumption that no nonconstant disc with boundary in the chosen component exists, prove compactness without bubbling in the original parametrized solution space. For a fixed smooth H obtain smooth convergence up to the boundary. For H varying in nearby bounded C^ℓ families, prove the finite-order W^(r,p) compactness and continuous operator dependence needed for openness of transversality. No varying-domain compactification is used.

   At λ=0 area0 and the holomorphic energy identity imply all solutions are constant. Prove their real-boundary ∂bar linearization is onto with kernel T_xL and boundary-mark evaluation the identity on that kernel. Thus the combined derivative (section,evaluation) in the map variable is an isomorphism. This endpoint calculation precedes the family construction below.

4. **Perturbations, duality and smooth regular families.** Under that contradiction assumption, first apply compactness and item3's endpoint linearization to the base family. Choose 0<δ<1/4 so the endpoint collars are already regular near0 and have no solutions near1, uniformly for sufficiently small perturbations. Fix C′=3R/2 and the compact convex product `K=[δ,1−δ]×Metric.closedBall (0:ℂ) 2×Metric.closedBall (0:EuclideanSpace ℂ (Fin n)) C′`.

   Regard E=ℝ×ℂ×EuclideanSpace ℂ (Fin n) as a finite-dimensional real normed space, with the target factor's Euclidean norm retained under scalar restriction. Package K as a native compact set. Use the existing `ContDiffMapSupportedIn E ℝ ℓ K` carrier and its native derivative sup seminorms. Construct a designated Banach norm synonym whose norm is the maximum of those seminorms for0≤j≤ℓ, with the identity linear homeomorphism to the native topology; do not introduce a competing function carrier or global topology. Prove completeness by uniform convergence of all derivatives and closedness of support in K, and separability by the derivative embedding into a finite product of C(K,V_j). Construct the fixed-support finite-C^ℓ smooth-density adapter here, using native ContDiffBump and convolution ingredients: contract support toward an interior point of the convex K, then mollify inside the resulting margin and prove convergence of derivatives through ℓ. The native smooth compact-open approximation theorem alone is not this finite-C^ℓ result. All functions are global, so this construction assumes no extension theorem on a domain with corners. Add these perturbations to H_base in a small norm ball; the endpoint and exterior data remain fixed. Choose the endpoint collars overlapping the support boundary so that all remaining nonregular parameters lie in (δ,1−δ).

   Run the annihilator argument first at W^(1,p)→L^p, with dual exponent q. A boundary value has |u|≤R<C′; continuity gives an open interior collar with |u|<C′. At an interior point of this collar arbitrary domain-dependent Hamiltonian gradients, supported near (λ,z,u(z)) inside K, span the target. Use F1.2's adjoint identification and interior unique continuation to annihilate the cokernel on the whole connected disc. The independent z variable allows this for multiply-covered maps. Instantiate F0.3's generic closed/split-range lemma for a Fredholm map-linearization plus the bounded Hamiltonian-variation operator: the quotient by the closed map range is finite-dimensional, and the preceding annihilator computation gives surjectivity onto it. F0.3 supplies the bounded finite-complement lifting/right inverse and split universal kernel. This application owns the Hamiltonian computation and the transfer to W^(r,p) by boundary regularity, not another generic splitting lemma.

   Apply F0's Sard–Smale theorem with the preceding C^k budget to the projection from the universal solution manifold to this separable Hamiltonian space. Use uniform no-bubbling compactness to prove regularity is open in a sufficiently strong finite-C^ℓ norm. Smooth density within that open regular set gives a smooth regular family. Do not infer smooth genericity by intersecting a finite-C^ℓ residual set with C∞.

5. **Evaluation and the endpoint contradiction.** Use item3's endpoint computation. Construct the smooth (n+1)-dimensional solution manifold for 0<λ<1 by the Banach implicit-function theorem. For a regular value x₀ of its boundary-mark evaluation into the chosen component of L, construct its one-dimensional constrained manifold using native `levelSetChartedSpace`/`isManifold_levelSet` for the combined (S,ev) map in each Banach chart, with the section bundle trivialized and evaluation in a chart of L. Own the local-to-global input adapter: use the total native chart maps and bundle trivializations to write a total ambient formula agreeing with (S,ev) on its open chart domain, then extend that formula by a constant different from the specified level value outside that domain, and retain all level-set germs and pointwise smooth/strict-derivative hypotheses. The native theorems require those hypotheses only on their level set. This adapter introduces no extra level points. Finite-dimensional Sard applies with the stated k budget.

   Build the boundary chart at (0,constant x₀) directly: the combined derivative of section and evaluation in the map variable is an isomorphism. The parameterized implicit-function theorem over an open λ interval gives a unique curve u=U(λ); restricting it to λ≥0 supplies a half-interval chart. There is no λ=1 endpoint. Assemble the interior charts and this endpoint chart into `ChartedSpace (EuclideanHalfSpace 1) Z` and `IsManifold (𝓡∂ 1) ∞ Z`: transport interior one-dimensional vector charts into the open half-space and prove all interior–interior transitions and their smooth transitions with the IFT chart, where λ is a coordinate with derivative1. Give Z its solution-subspace topology, inherit Hausdorffness and metrizability, and derive second countability from compact metrizability. Use compactness and the unique λ=0 point to confine all λ-small constrained solutions to the IFT neighborhood. Identify the intrinsic boundary with {(0,constant x₀)} and give its collar by λ. This constructs the actual compact boundary-manifold carrier needed below, without assuming a general boundary regular-value theorem.

   Consume [AT Stage6.3's canonical twisted relative fundamental class and outward-first boundary formula](../AlgebraicTopology/README.md), together with Stage2.3/2.6's pair exact sequence and coefficient-system naturality, and Stage6.1/6.3's coefficient-change comparison. In this application reduce the integral orientation local system to constant ℤ/2 by sending either local orientation generator to1; prove compatibility with transport and the boundary identification. This sends [Z,∂Z] to its mod2 relative class, whose connecting image is the sum of boundary point generators. Pair exactness gives i_*∂[Z,∂Z]=0 in H₀(Z;ℤ/2), whereas the single point maps to1 under total-coefficient augmentation. Derive the contradiction. This application constructs that coefficient reduction and count, consuming the existing fundamental class; it does not introduce a second generic degree or one-manifold classification theory.

6. **Periods and exact Lagrangians.** For α=(1/2)Σ(x_jdy_j−y_jdx_j), prove dα=ω₀ and d(i*α)=0. The DG5.6.3 radial-limit Stokes identity of items2–3 and positive holomorphic area give `∫_(∂D)u*α=∫_D u*ω₀>0`. Lift the smooth boundary loop to L using the smooth tube retraction of item1. Use [DG8.4's integration on smooth chains and DG8.5's normalized de Rham comparison](../DifferentialGeometry/README.md#layer-8-the-de-rham-theorem), on AT's existing singular carriers. The nonzero period proves both that this loop has nonzero real H₁ class and that [i*α]≠0 in de Rham H¹. Export nonzero real H₁ for each component.

   Define exactness by i*α=dF for a smooth real F on L and deduce that no nonempty compact embedded exact Lagrangian exists in ℂⁿ. DG6.2's star-convex Poincaré lemma (using DG5.4's homotopy operator) on ℂⁿ proves this condition is independent of the primitive of ω₀. Identify `StrongDual ℝ (EuclideanSpace ℝ (Fin n))` with its Euclidean vector space by `InnerProductSpace.toDual`. With native cotangent coordinates (q,p)=(x,y), λ_can=Σy_jdx_j and ω_can=−dλ_can, prove α=−λ_can+(1/2)dΣx_jy_j and ω₀=ω_can. Thus (q,p)↦q+ip is symplectic for the native cotangent sign convention. The course primitive Σx_jdy_j differs from α by (1/2)dΣx_jy_j and has the same periods.


**Forced-disc section and Liouville-period comparison.**

- The boundary section spaces and parameterized operators retain their center/jet normalization, common image bound and finite regularity.
- The period map is constructed through smooth-chain integration and the singular comparison; it detects a nonzero real H₁ class in the specified component.

**Checks.**

- For L=S¹⊂ℂ and u(z)=z, α=(x dy−y dx)/2 gives ∮α=π=∫_D dx∧dy>0.
- For a constant disc both area and boundary period are 0, so it cannot witness the nonconstant conclusion.
- For L=ℝ⊂ℂ, compactness fails; reflection or the harmonic imaginary-part maximum principle makes every disc with boundary in ℝ constant, showing that compactness cannot be dropped.

*Needs:* F2.3's normalized tube; F1.1, F1.2, F1.4 and F1.5; F0.0 and F0.3's Sard–Smale and splitting; F2.3's rescaling and removal; DifferentialGeometry 5.4, 5.6.3, 6.2 and 8.4–8.5; PDE Lane C.13; AlgebraicTopology Stages 2.3, 2.6, 6.1 and 6.3; Tau Ceti `SmoothEmbedding`, `stdSymplecticForm`, `levelSetChartedSpace` and `isManifold_levelSet`; Mathlib `ContDiffMapSupportedIn`.

### Examples

- Darboux on (ℝ², dx∧dy) is the identity chart; on ℝ⁴ a form degenerate along a hyperplane has no Darboux chart there (F2.1).
- The self-dual coframe form with (a,b,c)=(1,0,0) has |ω|²=2 and A²=−I (F2.1).
- z↦z² composed with a line: d=2, R=2 (F2.6b); the nodal cubic parametrization: simple, not injective.
- Nonsqueezing for f=id with r=R=1, and the failing dilations z↦2z and z↦z/2 (F2.6f).
- Equal-area S²×S²: rulings of square 0 and c₁=2, the group (SO(3)×SO(3))⋊ℤ/2 (F2.6g–h).
- The unit circle in ℂ bounds the holomorphic disc z↦z of area π; the circle y=c in T*S¹ shows exactness fails for shifted circles (F2.7).

### Dependencies

Tau Ceti `SmoothTwoForm`, `IsSymplectic`, `stdSymplecticForm`, the symplectic-basis API, `IsPseudoholomorphic`, the energy modules, `SmoothEmbedding`, `IsMaximalTotallyReal`, `tangentRange`, `FiniteHolomorphicMap`, `degree`, `biholomorphOfDegreeEqOne`, `PSL(2,ℂ)`, `levelSetChartedSpace` and `isManifold_levelSet`; Mathlib `Matrix.SpecialLinearGroup.lineStab`, `CFC.sqrt`, Hofer's lemma and `ContDiffMapSupportedIn`; DifferentialGeometry Layers 0, 1, 3, 5, 5.6, 6 and 8; ComplexKahlerGeometry K1, K4, K5a and K7.1–K7.2; LieGroups Layers 3–5 and 9; FuchsianOrbifolds Layer 5; CharacteristicClasses; HopfRinow Layer 1; RiemannianGeometry R1 and R5a; GeometricTopology Layers 1 and 3; AlgebraicTopology Stages 2 and 6; PDE Lane C.13. Within this roadmap: F0.0, F0.3, F0.5, F1.1–F1.5.

## Layer 5: Lagrangian Floer homology, exact case

### 5.1 Liouville setting and no-escape confinement (F3)

Construct exact strip theory on a finite-type Liouville completion X of a
specified compact domain, with primitive λ, ω=dλ and outward Liouville field.
Use compact boundaryless embedded exact Lagrangians L_i, λ|L_i=df_i, with
relative-spin/orientation-line data for integral counts, the actual path and
reference-cap sectors, and transverse nondegenerate end chords. Hamiltonians
and all continuation/parameter variations are constant-plus-compactly supported
in a common compact region on each compact parameter sector; subtract their
spatial constants explicitly in the action. On the end λ=ρ α, choose cylindrical
compatible J with dρ∘J=−λ, uniformly in every parameter and constant on the
prescribed asymptotic blocks. This is geometric input, not a conclusion of exactness.
The strip complex, its differential and the invariance theorem in the exact
case follow Auroux, *A beginner's introduction to Fukaya categories*,
arXiv:1301.7056v1, §1.2 and Theorem 1.5, pp. 3–5, with Remark 1.7, p. 6,
for the exact-case coefficients and Proposition 1.13, p. 14, for
HF(L,L)≅H*(L); the no-escape step at the boundary of the Liouville domain is
the Stokes/maximum-principle argument of Abouzaid–Seidel, arXiv:0712.3177v2,
Lemma 7.2, p. 55.

Before compactification prove uniform no escape for differential strips,
continuation strips and the one-/two-parameter families used for chain maps,
inverses and compositions. Put all compact branes, end data and supports inside
{ρ<R}; outside it the equation is J-holomorphic and Δ(ρ∘u)≥0. Use finite-energy
asymptotics and the maximum principle to exclude an exterior maximum, uniformly
for those families. Construct the collar/radial formula and the resulting fixed
compact image K before invoking F2.3. Its proof consumes isolated Liouville
geometry and F1/F2 local estimates, not a later Floer count or FK category.

Also construct the proper cylindrical exact-pair sector with disjoint
Legendrian ends, fixed exterior geometry and compactly supported deformations.
Prove its boundary maximum principle using λ|TL=0 on the ends, its actual
finite/nondegenerate chord condition and uniform confinement on compact
parameter sectors. Export the general conditional strip construction for
specified exact pairs equipped with a proved common compact-image theorem,
the stated finite nondegenerate generators and all F1/F2 regularity/gluing
hypotheses; both declared geometric sectors instantiate this interface.
Hamiltonian invariance carries those allowed-family witnesses.


**Liouville and confined strip data.**

- The cylindrical end records the radial coordinate, contact-type structure and exact boundary primitives; the chosen supports lie below a fixed radial level.
- The no-escape estimate supplies one compact image set for the actual differential and continuation families before curve compactness is applied.

**Checks.**

- For the zero section of T*S¹, λ restricts to 0 and the primitive can be 0; for y=c its period is 2πc, nonzero when c≠0.
- A constant strip at a generator inside {ρ<R} has energy 0 and stays there; exactness alone would also hold for constants placed arbitrarily far out in the ambient end, so fixed asymptotics matter.
- For a subharmonic radial function with boundary and asymptotic values at most R, an interior maximum R+1 contradicts the maximum principle; a formula with the opposite Laplacian sign would not give this conclusion.

*Needs:* Layers 3–4's local estimates, removal and fixed-domain compactness (F2.3); the Liouville-domain geometry stated here; PDE Lane C.13's maximum principle; Abouzaid–Seidel Lemma 7.2 (source).

### 5.2 Action, energy, the strip complex and invariance (F3)

Use this lane's Hamiltonian convention ι_(X_H)ω=dH. For a chord x from L_0 to
L_1 in a fixed reference sector put
A_H(x)=−∫x*λ−∫_0^1 H_t(x(t))dt+f_1(x(1))−f_0(x(0)),
with the stated reference constant. Derive negative action gradient
∂_s u+J(∂_t u−X_H)=0 and
E=A_(H_-)(x_-)−A_(H_+)(x_+)−∫ℝ×I(∂_sH_s)(u),
including the separately derived moving-primitive/end-reference terms when
these vary. Require finite uniform absolute derivative/extra-term bounds.
Exactness and positive area exclude nonconstant sphere and boundary-disc
bubbles; it does not supply the preceding image bound. Construct the signed
complex, ∂²0, continuation and its relative homotopies from these actual compact
moduli and gluing. Keep closed-base cotangent zero sections and their compactly
supported Hamiltonian images as the self-Morse computation models, with
HF(L,φ(L))≅H_*(L) on the declared grading/local-coefficient conventions.

For the arity-one overlap with FukayaTheory FK4.2, set H_FK=−H_HF, identify
primitive/action/reference and determinant data, and account for its positive-end
cochain input versus this homological strip readout. F3 supplies the strip
construction independently; FK owns its categorical/polygon/self-comparison
applications and their own confinement. No F3 prerequisite is a later FK count.
The special nonexact Heegaard continuation below has its own admissibility and
energy package; no general monotone chapter is required as its replacement.

The constructions above have the following compatibility laws.

- The action and continuation-energy identities use the chosen reference, primitive and Hamiltonian sign data.
- The strip differential, continuation and composition homotopies preserve those data and compare with the actual Morse complex in the small exact-graph model.

**Checks.**

- For L₀ the zero section of T*S¹ and L₁ a Hamiltonian image meeting it in two transverse points, the complex has two generators and the two strips between them cancel (opposite signs over ℤ, an even count over 𝔽₂), so HF(L₀,L₁) has rank 2=rank H_*(S¹); a count that did not cancel would give rank 0.
- For L₁ the graph of ε df with f Morse on the closed base N and ε small, the generators are the critical points and the strip differential is the Morse differential, so HF(L,φ(L))≅H_*(N) on the stated conventions.
- In T*S¹ the circle y=c with c≠0 is Lagrangian but not exact (λ=y dx restricts to c dx, whose period is 2πc≠0) and is disjoint from the zero section, so the complex is zero although H_*(S¹)≠0; the hypothesis λ|L=df excludes it.

*Needs:* §5.1's confinement theorem; F0.0's Sard–Smale; F1.4's Maslov and Conley–Zehnder conventions; F2.4–F2.5's transversality and gluing; M.3–M.5 for the self-Morse computation model; Auroux §1.2, Theorem 1.5 and Proposition 1.13 (sources).

### Examples

- HF(L₀,φ(L₀)) in T*S¹ of rank 2 (F3).
- The graph of ε df over a closed base: the Floer complex is the Morse complex (F3).

### Dependencies

PDE Lane C.13; Auroux and Abouzaid–Seidel (sources). Within this roadmap: F0.0, F1.4, F2.3–F2.5, M.3–M.5.

## Layer 6: Heegaard Floer homology, holomorphically

Ozsváth–Szabó ([arXiv:math/0101206](https://arxiv.org/abs/math/0101206)) §§2–4
over 𝔽₂, consuming F0–F2's analytic/orientation foundations, F3's
formal strip/gluing arguments on independently verified hypotheses, and the
diagram combinatorics of the combinatorial roadmap's Lane H.1. The following
geometric and topological producers precede the analytic counts and their
interpretation as manifold invariants.

### 6.1 Geometric pointed diagrams and the represented manifold (F4.A)

Before
putting a count on incidence data, construct geometric cut-system diagrams.
Use Ozsváth–Szabó, arXiv:math/0101206v4, §2.1, pp. 5–7,
for the geometric diagram and Morse description; Proposition 7.1, p. 51,
supplies pointed-move connectivity. The based markings and comparison
maps specified here remain part of the construction.
For a connected closed oriented smooth surface Σ of genus g, take two actual
handlebodies with boundary identifications, complete systems of compression
discs and their boundary curves, and a basepoint z outside the curves. Curves
within one family are disjoint; opposite families are transverse. Record
orientations, local corner order, complementary regions and their Euler data.
Glue the handlebodies by the specified orientation-reversing boundary
identification. Construct the resulting closed oriented based three-manifold
Y and its based marking. Prove extraction from a smooth based Heegaard
splitting and reconstruction recover that splitting and Y up to the stated
based oriented diffeomorphism. Reconstruction is on the geometric realizable
subclass, not a realization theorem for every abstract region system.

Extract the native `HeegaardRegionSystem`, its generator and domain carriers,
basepoint multiplicities and corner measures. Construct the generator
bijection with T_α∩T_β, the integral two-chain/domain comparison and its
boundary, periodicity, Euler-measure and multiplicity laws. If the chosen
native arc enumeration requires intersections on every curve, arrange them
by explicit small finger isotopies away from z before extracting, and prove
the comparison with the unmodified geometric diagram. Do not impose that
extra combinatorial presentation as a restriction on three-manifolds.
Construct the Mayer–Vietoris identification
H₁(Y;ℤ)=H₁(Σ;ℤ)/⟨[α_i],[β_j]⟩ independently. Map native `CurveHomology`
injectively to its appropriate image in this quotient, with the native
ε(x,y) represented by α arcs from x to y followed by β arcs from y to x.
Its image can be proper; it is not the whole H₁(Y) by definition.

Consume [GeometricTopology Layer9](../GeometricTopology/README.md)'s ordinary
splitting-existence/genus construction and M.5's Cerf/handle comparisons.
Construct the pointed conversion: choose adapted Morse functions and gradient
data relative to the marked point, identify their compression discs, and
translate critical-value exchanges, handle creation/cancellation and changes
of disc systems into surface isotopies, α/β handleslides and genus
stabilizations/destabilizations. Prove disc-system connectivity in each
handlebody by outermost-disc surgery, decreasing the intersection number
with a reference complete disc system. Translate the based Cerf path into a
finite cut-system move sequence after those disc slides. Construct the
converse based diffeomorphism for every move. Track markings, generators,
domain maps and basepoints; the resulting presentation theorem connects any
two diagrams for the same based oriented Y. A path moving the basepoint has
its specified basepoint-moving map, not an identity imposed by quotienting.

The constructions above have the following compatibility laws.

- The smooth realization and reconstruction preserve the oriented represented manifold, cut-system labels and basepoint under each allowed geometric move.

**Checks.**

- On ℝ²/ℤ² with α=(1,0) and β=(0,1) there is one generator and H₁(Y)=ℤ²/⟨(1,0),(0,1)⟩=0: the diagram presents S³.
- With α=(1,0) and β=(1,3) there are three generators (the determinant 3) and H₁=ℤ/3: the diagram presents L(3,1).
- With β a parallel copy of α=(1,0) isotoped to meet it twice there are two generators and H₁=ℤ²/⟨(1,0)⟩=ℤ, presenting S¹×S²; before the isotopy the curves are disjoint and the generator set is empty although Y is unchanged, so the generator set is not an invariant of Y.

*Needs:* GeometricTopology Layer 9's splittings; M.5's Cerf/handle comparisons; Tau Ceti `HeegaardRegionSystem` and `epsilon`; CombinatorialHeegaardFloer Lane H.1; AlgebraicTopology's Mayer–Vietoris sequence; Ozsváth–Szabó §2.1 and Proposition 7.1 (sources).

### 6.2 Spinᶜ, periodic surfaces and the grading carrier (F4.B)

Construct Turaev's
nonvanishing-vector-field model and s_z(x) by modifying the adapted Morse
field along the trajectories selected by x. Construct c₁ of its oriented
orthogonal two-plane field and the affine H²(Y;ℤ) action. With the arc
orientation in F4.A prove s_z(y)−s_z(x)=PD(ε(x,y))
(Ozsváth–Szabó, arXiv:math/0101206v4, Definition 2.11, p. 11,
and Lemma 2.19, pp. 16–17). Reversal negates both sides.
For a basepoint arc from z₁ to z₂ disjoint from the β curves, crossing
α_i with intersection number +1 and all other α curves with number 0,
prove s_(z₂)(x)−s_(z₁)(x)=α_i*, with α_i* the Poincaré dual
of the corresponding positive-crossing cycle (the same lemma).
Retain the actual traced cycle in the general basepoint-change comparison.
Construct the topological Spinᶜ torsor and all
its structures, even if a particular diagram has no generator in a chosen
structure; never define Spinᶜ(Y) as the image of its generators.

For a periodic domain P normalized by n_z(P)=0, cap its α/β boundary by the
actual compression discs and smooth the seams to construct
H(P)∈H₂(Y;ℤ). Prove independence of caps up to homology, additivity and
naturality for each pointed move. For singly pointed diagrams identify this
normalized periodic-domain group with H₂(Y;ℤ); give the corresponding exact
sequence when unnormalized domains include the whole surface. Prove by
relative Euler obstruction on the capped surface that
⟨c₁(s_z(x)),H(P)⟩=e(P)+2n_x(P)
(Lipshitz, arXiv:math/0502404v2, Lemma 4.11, p. 984, which attributes the
statement to Ozsváth–Szabó, arXiv:math/0105202, Proposition 7.5, the
primary source).
Compare F1's clutching/spectral-flow index for an actual Whitney class φ
with the geometric domain formula
μ(φ)=e(D(φ))+n_x(D(φ))+n_y(D(φ))
(Lipshitz, arXiv:math/0502404v2, Corollary 4.10, p. 983,
with the index argument corrected by arXiv:1301.4919v1).
Use the actual Euler data extracted in
F4.A. Establish its integrality on these geometric classes and its
concatenation, reversal and periodic-translation laws. Native
`maslovIndex` is a rational additive expression with an Euler-data argument;
integrality and this analytic comparison are additional theorems, not
properties of an arbitrary incidence record. For a general periodic
Whitney class the identity is
μ(P)−2n_z(P)=⟨c₁(s_z(x)),H(P−n_z(P)Σ)⟩
(Ozsváth–Szabó, arXiv:math/0101206v4, Theorem 4.9, p. 37,
with its periodic-class normalization).
Prove the relative-homotopy/domain exact sequence and the sphere-class
ambiguity in the genera where it applies. Verify the genus-zero/one/two
variants or their specified stabilization comparisons before using the
higher-genus sphere generator, whose μ=2 and n_z=1.

For fixed s let d(s)≥0 generate the image of the c₁(s) pairing on H₂(Y;ℤ).
Construct the relative grading by
gr(x)−gr(y)=μ(φ)−2n_z(φ) modulo d(s), whenever x,y have structure s.
Prove existence of the required connecting class in the declared geometric
range and use the preceding exact sequence in the exceptional cases.
Independence follows from the Chern-period identity and sphere calculation.
Use a relative ℤ/d(s) grading, interpreted as a relative ℤ grading if d(s)=0;
no origin in either torsor is supplied by this construction. Extend to the
flavor generators with gr([x,i])=gr(x)+2i, so U lowers degree by two.
Prove ∂ has degree −1 and allowed continuation/move maps degree zero with
the transported Spinᶜ and relative grading data. Construct these laws before
using a graded invariant; the first ungraded 𝔽₂ complex remains an earlier
milestone. This construction precedes the absolute rational lift in item5.

The comparison API includes:

- Under a geometric generator identification, transport ε and the affine
  difference in the same order y minus x; concatenation adds those differences.
- Reversing an allowed basepoint crossing changes its Spinᶜ increment from
  α_i* to −α_i*; a path constant at the basepoint has increment zero.
- A Whitney class from x to y in one Spinᶜ summand retains the grading
  difference gr(x)−gr(y)=μ(φ)−2n_z(φ); the Spinᶜ difference convention
  does not reverse this grading convention.

The constructions above have the following compatibility laws.

- Generator and periodic-domain extraction commute with the stated Spinᶜ, Chern and basepoint-change comparisons, including the low-genus branches.

**Checks.**

- In the genus-one diagram on ℝ²/ℤ² with α=(1,0), β=(1,3),
  x=(0,0) and y=(1/3,0), take the α displacement (1/3,0) and returning
  β displacement (−1/3,−1). Their sum is (0,−1). In
  H₁(Y)=ℤ²/⟨(1,0),(1,3)⟩=ℤ/3, write b=[(0,1)] and choose PD(b)=1.
  Then ε(x,y)=2 and s_z(y)−s_z(x)=2, whereas s_z(x)−s_z(y)=1;
  the reversed pair gives 1=1, and a self-pair gives 0=0.
- For the genus-one S¹×S² presentation, take a positive basepoint arc
  across α and away from β, with α* the generator of H²(Y;ℤ).
  Identifying α* with 1 gives increment +1, its reverse −1, and the
  constant path 0. This distinguishes basepoint motion from reversing
  a generator pair; the endpoint basepoints need not be in the same region.
- In one Spinᶜ summand an index-one disk with n_z=0 has
  gr(x)−gr(y)=1−0=1, so its differential lowers degree by one.
  In the higher-genus sphere-class range, μ=2 and n_z=1 give 2−2=0;
  multiplication by U changes gr([x,i]) by 2(i−1)−2i=−2.
  These tests do not impose an absolute origin or a connecting disk
  between the distinct Spinᶜ summands of the order-three example.

*Needs:* F4.A's geometric domain and arc comparison; F1.4–F1.5's
Maslov and Cauchy–Riemann index comparisons; the capped periodic surfaces,
vector-field Spinᶜ action and relative-homotopy comparison constructed in
F4.B. These inputs precede the differential and its grading laws.

### 6.3 Admissible presentations and globally connecting moves (F4.C)

Define weak
admissibility for a fixed s using nonzero normalized periodic P with
⟨c₁(s),H(P)⟩=0: P has positive and negative coefficients. Define strong
admissibility for fixed s by requiring that every nonzero normalized P with
⟨c₁(s),H(P)⟩=2r≥0 has a coefficient greater than r. Keep these distinct
from native `WeaklyAdmissible`, which tests all normalized periodic domains
(Ozsváth–Szabó, arXiv:math/0101206v4, Definition 4.10 and Remark 4.11,
pp. 37–38, for the fixed-Spinᶜ conditions).
Give the precise implication from that stronger incidence condition and
the comparison on the zero-pairing sublattice; do not identify the
predicates by their names.

Construct winding away from z along finitely many auxiliary curves dual to
the relevant periodic-domain lattice. Choose an integral lattice basis,
bound the c₁ functional by its basis coefficients and construct winding
regions whose positive and negative coefficients detect a norm on that
lattice. Prove the resulting coefficient estimates uniformly for every
lattice element, including elements with unbounded coefficients. Choose
the winding amounts to dominate the c₁ bound; a finite check of basis
domains alone is not strong admissibility. This gives weak and strong
admissible presentations for each fixed Spinᶜ structure and simultaneous
ones for a specified finite set of structures. State separate bounds for
the weak zero-pairing sublattice and the strong inequality.

Prove relative winding with prescribed endpoint diagrams and a finite
ordinary move sequence: add common auxiliary windings away from the
supports, transport them across each elementary move, and compare the
endpoints by admissible unwinding/rewinding moves. Construct a connecting
sequence whose intermediate diagrams and required triples satisfy the
appropriate fixed-s admissibility, with the finite lattice estimates for
each stage. Arbitrary unmodified Cerf paths need not stay admissible.
Track the Spinᶜ, domain, basepoint and based-manifold marking maps. Supply
the compatible triangle and compact-parameter versions consumed by F4.3a;
prove their topological winding part without using later Floer counts.
Then item3 proves the positive-domain finiteness and analytic energy
bounds on these data. This is the global presentation/connectivity input
(Ozsváth–Szabó, arXiv:math/0101206v4, Lemmas 5.2 and 5.4,
pp. 44–46, Lemmas 5.6 and 5.8, p. 47, and Proposition 7.2, p. 52,
for the single-structure existence and move theorems).
The finite-set, family and marking comparisons above are additional
construction targets with their stated uniform estimates. Use this input
for promoting the specified move equivalences of item4 to HF̂(Y,s).

The constructions above have the following compatibility laws.

- Admissible presentation changes preserve the selected Spinᶜ conditions and maintain the declared weak or strong periodic-domain bounds.

**Checks.**

- For the S¹×S² diagram in which α and β meet twice, the two bigons D₁, D₂ between them give the periodic domain P=D₁−D₂ with coefficients +1 and −1, so the diagram is weakly admissible.
- For disjoint parallel α and β the annulus between them is a periodic domain with coefficient +1 only, so the diagram is not weakly admissible; its empty generator set would wrongly give HF̂(S¹×S²)=0 instead of 𝔽².
- For the genus-one diagrams of L(p,q) there is no nonzero periodic domain, since H₂(Y)=0, so every such diagram is vacuously weakly and strongly admissible.

*Needs:* F4.A–B; Tau Ceti `WeaklyAdmissible`; Ozsváth–Szabó Lemmas 5.2–5.8 and Proposition 7.2 (sources).

### 6.4 Balanced multipointed geometry shared with R1 (§8.1) (F4.M)

The mod-two homology comparisons use Ozsváth–Stipsicz–Szabó,
arXiv:0912.0830v3, Theorems 10.2–10.3, p. 91; its Theorem 10.4 on the
same page is the rational-homology-sphere twisted comparison. The
chain-level maps, coherent integral orientations and naturality demanded
below are additional constructions, not conclusions attributed to those
mod-two homology statements. For
b≥1 marked points use k=g+b−1 curves in each family: compressing along
either complete family gives b spheres, or cutting the corresponding
handlebody along its discs gives b balls, each containing exactly one
marked point. Construct the equivalent balanced geometric definition and
its incidence extraction. Use Sym^k(Σ), T_α,T_β of dimension k and all
divisors V_(z₁),…,V_(z_b). The hat differential avoids every divisor.
Prove the multipointed index and periodic-domain comparisons on this
carrier, rather than apply the singly pointed sphere calculation unchanged:
in the higher-degree symmetric-product range a sphere generator has
μ=2b and n_(z_i)=1 for every i. The grading expression uses
μ−2∑_i n_(z_i), and each individual U_i lowers degree by two when
the corresponding polynomial version is constructed. Relate its periodic
and relative grading data to the auxiliary singly pointed presentation in
R1.twisted, keeping the actual extra H₂ classes and low-degree exceptions.
Construct pointed extraction/reconstruction, based moves, relative
period and admissibility comparisons for this balanced carrier, including
g=0,k=0 and the explicit low-genus stabilizations. Forgetting marks in an
unbalanced tuple is not a basepoint-stabilization theorem.

Construct the local basepoint-addition operation, adding one α curve,
one β curve and one point, and its inverse together with the comparison
of represented Y. Prove the raw chain homotopy equivalence
CF̂_(b+1)(Y)≃CF̂_b(Y)⊗W, where W has two generators, zero differential
and relative degree difference one. Keep the actual choices and grading
shifts attached to the maps; b=1 recovers the ordinary theory. Ordinary
genus stabilization, basepoint addition and connected sum with S¹×S²
have different presentation data even where chain comparisons relate
them. Construct those comparisons rather than equate the operations.

Consume the combinatorial carriers and nice-diagram moves of
[CombinatorialHeegaardFloer LaneH](../CombinatorialHeegaardFloer/README.md).
Here construct their smooth balanced realization, niceification by
admissible pointed moves, and the holomorphic-count bridge: an index-one
class avoiding all z_i in a nice diagram contributes exactly when its
nonconstant domain is an empty embedded bigon or rectangle, with the
specified constant coordinates; each such domain contributes one over
𝔽₂ and all other domains contribute zero. Prove existence, uniqueness
modulo translation and regularity in the two local models by the surface
holomorphic mapping argument, the product/symmetric-product comparison
and F1/F2 estimates; exclude other domains by positivity and the index
formula. This local surface argument does not require the cylindrical
moduli-of-domains package of F5. Nice-diagram combinatorics alone is not
this analytic identification. Its integral version includes coherent
orientations and the actual signs. This early balanced hat construction
also supplies the relevant underlying geometry to F5, without consuming
its later link-hypercube or bordered pairing theorems.


**Balanced multipointed geometric adapters.**

- The smooth realization retains every labelled basepoint and compares its domains, divisor multiplicities and represented manifold with the balanced combinatorial data.
- Basepoint changes and stabilization maps distinguish raw, stable and twisted coefficient models and commute with their declared comparisons.

**Checks.**

- For the twice-pointed S³ model, raw hat rank is 2, while the once-pointed rank is 1; one W factor accounts for the ratio 2.
- For a balanced sphere class with b basepoints the Maslov index is 2b: at b=1 it is 2, at b=2 it is 4.
- The twisted differential 1+t becomes 0 at t=1, so augmentation restores two generators; it cannot be applied to quotient homology as though it were exact.

*Needs:* F4.A–C; CombinatorialHeegaardFloer Lane H; Layers 3–4's local estimates for the bigon/rectangle count; Ozsváth–Stipsicz–Szabó Theorems 10.2–10.4 (sources).

### 6.5 Symmetric-product geometry and the Lagrangian realization (F4.1)

Construct the smooth complex structure (elementary symmetric
functions), totally real Heegaard tori T_α,T_β, π₂ and relative-period
calculations (including the low-genus exceptions before using the g>2
formula), the basepoint divisor V_z and positivity n_z≥0. Construct
Perutz's Lagrangian realization rather than infer exactness: choose a small
λ>0 and a positive surface area form satisfying the handleslide area
equation ∫_D α=(1+λ)∫_A α−2λ in the source's fixed η,θ normalization
(Perutz, arXiv:0801.0564v2, Theorem 1.2(2), p. 4, where it is the exact condition for
the two Heegaard tori to be Hamiltonian isotopic).
Construct the smooth taming/Kähler form in class η+λθ agreeing with the
product form near the relevant tori (Perutz, Proposition 1.1, p. 3). Preserve disjointness from the divisor
and make both tori Lagrangian for this form. Totally-real boundary analysis
remains the general F1/F2 input; it does not substitute for the Lagrangian
form needed by this Hamiltonian-handleslide route.

**Symmetric product and geometric tori.**

- The symmetric-product charts and divisor agree under permutation and include the collision locus; the product torus realization retains its Lagrangian and divisor-avoidance conditions.
- The chosen form has the stated cohomology class and product behavior near the tori, with area balance retained for the handleslide.

**Checks.**

- For genus 1, Sym¹(Σ)=Σ and V_z={z}; there is no nontrivial permutation quotient.
- For two local points z₁,z₂, coordinates (z₁+z₂,z₁z₂) are unchanged by their swap; at z₁=z₂=0 both vanish and the collision remains in the symmetric product.
- On a product of two circles, a product tangent basis has ω(v₁,v₂)=0 for the split form, while a torus meeting V_z fails the required basepoint-divisor avoidance even if isotropic.

*Needs:* ComplexKahlerGeometry K1 for complex-manifold charts and holomorphic transitions; F4.A–B; Perutz, arXiv:0801.0564v2, Proposition 1.1 and Theorem 1.2 (source).

### 6.6 Geometric index and Spinᶜ comparison (F4.2)

Consume F4.A/B's actual
extraction, s_z, capped periodic surface and relative grading maps.
Compare the native rational expression `e(D)+n_x(D)+n_y(D)` with the
analytic index of each actual Whitney class using F1's boundary
clutching/spectral-flow construction. Record geometric integrality,
the Chern-period and sphere identities and the low-genus variants
before using them for finiteness or graded counts (Lipshitz,
arXiv:math/0502404v2, Corollary 4.10, with the index corrections of
arXiv:1301.4919v1, §§1.1–1.2; Ozsváth–Szabó, arXiv:math/0101206v4,
Lemma 3.3, p. 22, and Theorem 4.9, for the sphere and Chern-period laws). This milestone
supplies the comparison; a formal rational expression is not its proof.


**Geometric index comparison.**

- The actual Whitney-class extraction identifies the analytic index with the rational domain expression and proves its integrality on represented classes.
- Chern-period, sphere and change-of-generator comparisons respect their low-genus hypotheses and basepoint multiplicities.

**Checks.**

- A bigon has e=1/2 and two point averages 1/4, giving μ=1; replacing averages by counts changes this value.
- In the annular-basepoint S¹×S² diagram, the signed bigon difference has coefficients (0,1,−1) and μ=0, while the positive sum (0,1,1) fails 1+1=2·0.
- In the stated higher-genus sphere-class range, μ=2 and n_z=1, so μ−2n_z=0; this is not an assertion of that sphere carrier in genus 1.

*Needs:* F4.A–B; F1.4–F1.5; Tau Ceti `maslovIndex`.

### 6.7 Nearly-symmetric J, admissibility and the triangle floor (F4.3)

Instantiate F0/F1's actual
universal-section and Oh/Sard–Smale hypotheses, keeping V_z holomorphic and
the required product behavior; prove the comparison with the chosen smooth
symplectic form. On F4.C's actual fixed-Spinᶜ weak/strong admissible
data construct positive-domain/periodic-domain finiteness and energy
bounds with fixed asymptotics, Maslov index and n_z before
compactification (Ozsváth–Szabó, arXiv:math/0101206v4, Lemmas 4.13–4.14,
pp. 38–39; triangle admissibility and finiteness in Definition 8.8
and Lemmas 8.9–8.11, pp. 67–68). Compare the native all-periodic finiteness theorem
only where its stronger hypothesis holds; prove the zero-Chern-slice
version needed by the stated weak condition. Give uniform
compact-parameter versions.

**F4.3a. The handleslide triangle/degeneration floor.** Before handleslide
counts, construct the actual admissible pointed triple
(α,α′,β,z), its distinguished α–α′ corner and the relative-period map.
Establish precisely the periodic-domain/admissibility restrictions needed
to make the nonnegative triangle classes finite at fixed index and n_z;
construct compatible admissible choices from the endpoint diagrams. Prove
the resulting area bound, including the moving-boundary disc class and
its area determined by the relative-period/Maslov/divisor data. Construct
the strip-to-triangle-plus-disc degeneration and smoothing of relative
classes, with additive area and bounded connection-curvature contribution.
Verify low-genus variants separately rather than reuse π₂=ℤ outside its
range. This early finiteness/energy floor is independent of the later
triangle cobordism-map counts. An exact-strip theorem is not this input.


**Admissible analytic data and triangle floor.**

- The nearly-symmetric parameter spaces preserve the divisor and product restrictions, and their universal section has the stated allowed variations.
- Weak and strong admissibility give their respective finiteness conclusions on the actual Spinᶜ slice; triangle gluing preserves relative area and index data.

**Checks.**

- For a periodic domain with coefficients (0,1,−1) and zero Chern pairing, both signs occur; its nonzero multiples still have both signs.
- A nonzero zero-Chern periodic domain with coefficients (0,1,0) has no negative coefficient and violates weak admissibility; the zero domain is excluded from that test.
- Adding k copies of a nonnegative zero-area/index periodic domain would give infinitely many nonnegative candidates at the same constraints; the admissibility condition is what rules out this pattern, not positivity alone.

*Needs:* F0.0 and F0.3's universal sections and Sard–Smale; F4.C's admissibility; F4.2's index; F2.3's boundary compactness.

### 6.8 HF̂ over 𝔽₂ and allowed Heegaard continuation (F4.4)

Construct ∂²0 with
the actual divisor/boundary-degeneration analysis. For a handleslide use
Perutz, arXiv:0801.0564v2, Proposition 1.1 and Theorem 1.2, pp. 3–4,
and the two-intersection local pattern, the area-balanced Lagrangian form and
basepoint outside the sliding region; construct its Hamiltonian isotopy
and fixed-end reparametrization. Build moving-boundary section spaces,
operators and determinant identifications, converting the generator sign
to ι_(X_H)ω=dH. Construct the Hamiltonian-fibration coupling form and check
its actual boundary restrictions; derive the energy identity and uniform
bounds using F4.3a, then compactness, regularity, gluing and all oriented
boundary formulas. Prove chain-map, inverse and composition homotopies
with the same energy bounds and divisor control. Construct comparison
with nearly-symmetric J and the original diagram complex. The hat map
uses n_z0. Track the CF∞ lattice/subcomplex/quotient maps producing CF−
and CF+, and their integral orientation-system extension in item5.
Prove isotopy, auxiliary/form and stabilization comparisons on their
actual allowed data (Ozsváth–Szabó, arXiv:math/0101206v4, Theorem 7.3,
p. 53, Theorem 9.5, pp. 84–85, and Theorems 10.1–10.2, pp. 91–92). Compare the handleslide map with the triangle map
on the declared admissible triples by the section gluing/degeneration
comparison, including its chain homotopy and orientation/divisor data;
do not claim that
the citation eliminates the triangle-finiteness proof or reduces this
nonexact application to F3's exact continuation.
Use F4.A/C's based presentation theorem and admissible connecting
sequences to promote these specified diagram equivalences to the
invariant of the represented oriented based Y. Retain the chosen
move maps; coherent independence of arbitrary paths and nontrivial
basepoint actions are the JTZ milestone, not a quotient declaration.

**Hat complex and allowed continuation maps.**

- The differential counts the declared index-one, n_z=0 classes and squares to zero by the compactified boundary analysis.
- Allowed move maps are chain equivalences with inverse and composition homotopies, and their triangle comparison preserves divisors, gradings and coefficient conventions.

**Checks.**

- The minimal genus-one S³ diagram has one generator and no nonconstant n_z=0 index-one disc, giving hat rank 1.
- The standard L(3,1) diagram has three generators in different Spinᶜ structures and zero differential, giving rank 3; unpointed rank alone would not test their labels.
- The annular-basepoint S¹×S² diagram has two bigons from the same source to target, so their count is 1+1=0 over 𝔽₂, giving rank 2.

*Needs:* F4.3 and F4.3a; F2.3–F2.5; F4.1's Lagrangian form; F4.A and F4.C's presentation theorem; F1.4's Conley–Zehnder convention; Perutz, arXiv:0801.0564v2, Theorem 1.2 (source).

### 6.9 Orientation systems, flavors, triangles and absolute gradings (F4.5)

Construct orientation systems and the integral signed
theory; CF^∞ and its actual subcomplex/quotient giving HF^− and HF^+
(including the boundary degenerations of Ozsváth–Szabó, arXiv:math/0101206v4, Theorem 3.15, p. 31); holomorphic
triangles and cobordism maps; surgery exact triangles; normalized
absolute rational gradings and correction terms; and JTZ naturality.
Each stage has its own construction and does not block the initial
ungraded/relatively graded hat invariant. Retain all non-torsion Spinᶜ
and positive-b₁ versions of the flavors with their actual relative
grading sets; an absolute ℚ grading is not asserted for non-torsion c₁.

**F4.5q. Absolute grading before numerical d.** For torsion Spinᶜ
structures construct the absolute rational lift, normalized by the
generator of HF̂(S³) having degree zero and U having degree −2
(Ozsváth–Szabó, arXiv:math/0110169v2, Theorem 7.1, pp. 57–58).
Start from surgery presentations and adapted pointed triples for
reference cobordisms, their topological Spinᶜ extensions and F4.B's
integral triangle/Whitney index comparisons. Construct the grading
of every generator using the index of a reference triangle class,
basepoint multiplicities and the topological cobordism correction;
a class need not have a nonzero counted map to define its index.
Construct reference classes and prove independence from the chosen
class, presentation, auxiliary generators and Spinᶜ extension using
periodic-domain identities, handle moves and triple gluing. Compute
the standard generators on #^r(S¹×S²) with their exterior-algebra
degree shifts; do not choose an arbitrary origin in each relative
torsor. Display the triangle grading formula on the actual carriers
and derive its normalization from the zero-, one- and two-handle
models, rather than assuming a desired absolute lift as input.

Prove that the lift refines F4.B's relative grading and that maps for
an oriented cobordism W with torsion boundary Spinᶜ restrictions are
homogeneous of degree
(c₁(t)²−2χ(W)−3σ(W))/4
(arXiv:math/0110169v2, Theorem 7.1, equation (11), p. 57).
Define the rational square using a rational relative lift of c₁(t),
prove independence, and handle disconnected boundary/handle
normalizations with the specified tensor factors. Prove composition,
orientation-reversal and auxiliary-choice laws with the same triangle
and topological index computations. No numerical d is defined before
this normalization and its invariance are available.

For a rational homology sphere and its Spinᶜ structure, construct the
HF^∞→HF^+ comparison and its tower/finite-generation theorem, and
define d as the least absolute grading of a nonzero class in its
image in the usual tower convention (Ozsváth–Szabó, arXiv:math/0110170v2,
Definition 4.1, p. 21). Prove existence of that least
grading, the S³ value zero, orientation and cobordism laws. Treat
positive-b₁ correction-term variants in their own milestones with
the specified tower, exterior-action and torsion hypotheses; do not
use the rational-homology-sphere definition without them. Naturality
then constructs the coherent based systems and the actual
nontrivial basepoint-moving actions on these normalized theories.

**Flavors, absolute grading and correction terms.**

- The U-subcomplex and quotient maps respect the differential and the chosen orientation system; triangle maps retain the declared admissibility data.
- The torsion-Spinᶜ absolute grading is normalized by reference cobordisms and the tower image defines d only in its specified range.

**Checks.**

- For the product cobordism of a rational homology sphere, χ=σ=c₁²=0, so the grading shift is 0.
- For S³ the tower image has lowest grading 0 and d(S³)=0; shifting every generator by 1 preserves relative grading but fails this normalization.
- For a single blowup with c₁²=−1, χ increased by 1 and σ decreased by 1, the change in the shift numerator is −1−2+3=0, fixing the signature coefficient.

*Needs:* F4.4; F0.0's orientation systems; F4.B's index comparisons; F5.3's gluing where polygons are used; Ozsváth–Szabó, arXiv:math/0101206v4, Theorem 3.15, arXiv:math/0110169v2, Theorem 7.1, and arXiv:math/0110170v2, Definition 4.1 (sources).

### Examples

- The genus-one diagrams of S³, L(3,1) and S¹×S² (F4.A, F4.C): generator counts 1, 3 and 2 or 0, H₁ equal to 0, ℤ/3 and ℤ, and the periodic domains deciding admissibility.
- The order-three torus example (F4.B): ε(x,y)=2, s_z(y)−s_z(x)=2, and the reversed pair 1=1.
- HF̂(L(p,q))=𝔽^p from the genus-one diagram, with every count a bigon; HF̂(S³) in absolute degree 0; #^r(S¹×S²) with its exterior-algebra degrees (F4.4–F4.5).

### Dependencies

CombinatorialHeegaardFloer Lane H; Tau Ceti `HeegaardRegionSystem`, `WeaklyAdmissible`, `maslovIndex` and `epsilon`; GeometricTopology Layer 9; ComplexKahlerGeometry K1; AlgebraicTopology Stage 6.3; Ozsváth–Szabó, Lipshitz, Ozsváth–Stipsicz–Szabó and Perutz (sources). Within this roadmap: F0–F3, M.5, in the order F4.A, F4.B, F4.C, F4.M, F4.1–F4.5.

## Layer 7: cylindrical, bordered and knot Floer constructions

Construct the following stages in order. They extend F1–F4 with moving punctured
and bordered domains; they are not applications of fixed-domain compactness
without a domain comparison. Use [Lipshitz's cylindrical account](https://arxiv.org/html/math/0502404)
and its [erratum](https://arxiv.org/html/1301.4919),
[BEHWZ](https://arxiv.org/html/math/0308183),
[LOT's bordered construction](https://arxiv.org/abs/0810.0687) and
[its bimodule sequel](https://arxiv.org/abs/1003.0598) for the specified classical
curve sectors. Polyfolds and virtual techniques are not premises of these stages.
Every regularity, compactness and gluing statement below is a construction target;
a citation or an expected dimension is not a regularity witness.

### 7.0 Carriers, domains and dependency order (F5.0)

Reuse F0's Fredholm,
parameter and orientation APIs, F1's bundle-valued Sobolev/CR and weighted-end
interfaces, F2's local estimates, removal and intersection positivity, and
F4's pointed diagrams, domains, Spin^c structures and Heegaard moves.
Own the domain interfaces of the punctured and bordered sectors used in
F5.1–F5.5: labelled nodal domains with punctures and boundary and their
actual automorphism arrows, universal normalization families,
finite-dimensional domain deformation and plumbing charts with
base-change/forgetting laws, stable-domain compactness, map normalization,
the uniform energy threshold and varying-domain map compactness. Take the
smooth and nodal stable punctured domains, their decorations at the nodes
and the convergence of decorated nodal surfaces from
Bourgeois–Eliashberg–Hofer–Wysocki–Zehnder, arXiv:math/0308183v3, §4.1,
p. 811, §4.4, p. 813, and the convergence definition, pp. 815–816, stating
the stabilizing-mark and protected-collar hypotheses with each theorem.
These are construction interfaces, not an existing native bordered-moduli
package, and a closed-source theorem at arbitrary genus is not a premise: the
arbitrary-genus closed stable-map carrier is built downstream
(AnalyticStableMaps, ComplexCurveModuli) from this roadmap's F2 floor.
Construct here the additional bordered/punctured normalizations,
end coordinates, asymptotic markers, boundary labels and matching maps. A closed-source theorem is not already a theorem with Lagrangian
boundary or cylindrical ends. Construct finite-dimensional local domain-moduli
slices with automorphism arrows, low-genus stabilizing marks and their
forgetting maps; keep these auxiliary marks separate from the original marked
points. For these slices construct the actual Sobolev bundles, CR sections,
completion changes and elliptic regularity/finite-order budgets before applying
F0. Keep ordinary moduli and their regular loci distinct.

Reuse [DGAInfinity Layers0–4](../DGAInfinity/README.md)'s DG/A-infinity
algebras, modules, bimodules, bar tensor, suspension signs and comparison maps;
F5 owns their **bordered geometric** inputs and type-D specialization below.
Reuse [CombinatorialHeegaardFloer LaneALG and LaneG](../CombinatorialHeegaardFloer/README.md)
for filtered/bigraded complexes and grid constructions. The holomorphic
comparison is owned here. F3's cotangent strip construction remains earlier
than its comparison with FukayaTheory FK4.2: that comparison consumes the
actual shared compact-image, sign, cap and grading data and does not supply
F3's analytic construction by a reverse dependency. None of the bordered
counts is obtained merely by invoking a generic Fukaya category.


**Labelled domains, normalization and plumbing.**

- Normalization retains two branch flags for each node, all original marks and end labels, and its automorphism arrows respect those labels.
- Plumbing and forgetting auxiliary marks are compatible with base change and the stated stability/convergence conditions; each analytic completion uses these actual domains.

**Checks.**

- A genus-zero constant component with three special points has stability value 2g−2+n=1>0 and finite automorphism group.
- With two special points the value is 0 and the sphere fixing 0,∞ still has automorphisms z↦az for every a≠0; finite stability fails.
- Two spheres joined at one node, each with two other marks, each have n=3 and stability value 1. Counting the node only once leaves one branch with value 0, incorrectly destabilizing it.

*Needs:* F0, F1, F2 and F4 as listed; BEHWZ §4 (source); DGAInfinity Layers 0–4; CombinatorialHeegaardFloer Lanes ALG and G.

### 7.1 Cylindrical curves and corrected indices (F5.1)

For an admissible pointed
Heegaard diagram of a closed oriented three-manifold, construct
`W=Sigma x [0,1]_s x R_t`, with boundary conditions
`alpha_i x {1} x R` and `beta_i x {0} x R`. Generators are the unordered
g-tuples of transverse alpha/beta intersections occupying each attaching
circle once. At the two ends use the associated g-tuples of interval chords,
with specified negative and positive asymptotics. Work with genus g>1 in the
analytic model and construct stabilization/low-genus comparison maps, so this
condition does not restrict the represented three-manifolds.

Construct the tame, translation-invariant cylindrical almost complex structures:
split near the chosen region/basepoint cylinders, preserving the Sigma tangent
planes in the split branch and satisfying **`J partial_s=partial_t`**. For the
relaxed distribution branch used by the boundary-degeneration argument construct
its actual taming, symmetry and adjusted-end comparisons. Require finite energy,
no projection-constant source component, one boundary arc for each attaching
circle, the specified end limits and the embedded-curve condition in the
cylindrical count. Domains may be disconnected. Prove exponential convergence
and that the projection to the strip is a degree-g branched covering. Construct
the relative homology/domain carrier, concatenation, local intersection
multiplicities and the dictionaries with F4's Whitney classes; do not discard
topology or label data when passing between them.

The Banach map space is formed in the boundaryless ambient
`Sigma x R_s x R_t` with the same boundary constraints. Prove by the holomorphic
projection and end conditions that actual solutions lie in the strip. Use
finite-dimensional domain-moduli parameters, not all complex structures on the
source as extra unquotiented directions. Construct the actual linearized
operator, domain-deformation quotient, finite-dimensional end-translation
summands and determinant comparison with F1. Prove transversality for the
somewhere-injective/embedded sectors used in the counts using allowed local
J-variations and F0's sharp theorem with its actual budget; a multiply covered
component cannot be assigned regularity by that argument.

For a class A define Euler measure `e(A)` and the quadrant-average endpoint
multiplicities `n_x(A),n_y(A)`. Construct the fixed-topology Fredholm formula
`ind(u)=g-chi(S)+2e(A)`. For an embedded holomorphic representative prove
`chi(S)=g-n_x(A)-n_y(A)+e(A)` and hence
`mu(A)=e(A)+n_x(A)+n_y(A)`, with the translation quotient reducing dimension
by one on its free locus. For the **topological representatives used in the
proof**, allow transverse positive and negative double points and prove
`chi(S)=g-n_x(A)-n_y(A)+e(A)+2(d_+-d_-)`; the diagonal intersection includes
both ramification and `2(d_+-d_-)`. Construct those representatives, the
addition-of-Sigma/stabilization reduction and the index comparison. Do not
assume every positive domain has an embedded topological representative, or
that a g=1 representative construction proves the g>1 argument.

Construct weak/strong admissibility, admissible moves and the actual finiteness
lemmas on each declared Spin^c/coefficient version. Weak admissibility controls
nonzero periodic domains with zero c1 pairing; strong admissibility uses the
positive c1 bound and its coefficient inequality. Transport area, basepoint
multiplicity and index constraints to prove finiteness of each coefficient in
the selected hat/minus/plus/infinity chain carrier, with its stated support or
completion. Positivity alone does not imply that finiteness.

The constructions above have the following compatibility laws.

- The cylindrical domain extraction preserves asymptotics and basepoint multiplicities, and its index comparison includes the corrected signed double-point contribution.

**Checks.**

- For the genus-one bigon domain A with two acute corners, e(A)=1−2·(1/4)=1/2 and n_x(A)=n_y(A)=1/4, so μ(A)=1/2+1/4+1/4=1 and ind(u)=g−χ(S)+2e(A)=1−1+1=1 for the embedded disc source S.
- For the constant class with g=1 the source is a single trivial strip, so χ(S)=1, e=n_x=n_y=0 and both formulas give 0; a formula omitting g would give −1.
- In the genus-one S¹×S² diagram with basepoint in the annulus, both positive bigons A and B run from x to y. Their sum has region coefficients (0,1,1), which fail the periodicity equation D₁+D₂=2D₀ since 2≠0. Concatenate A with the inverse class of B, a signed class with no positive holomorphic representative: A−B has coefficients (0,1,−1), e=0 and both point averages 0, so μ(A*B⁻¹)=0=1+(−1). This agrees with the native periodic-domain calculation in Tau Ceti, LowDimTopology/Heegaard/CircleTimesSphere.lean.

*Needs:* F5.0; F4.A–C; F1.3–F1.5's weighted ends and indices; F0.0's sharp Sard–Smale; Lipshitz §§2–4 and the erratum (sources).

### 7.2 Varying-domain compactness with ends and boundary (F5.2)

Define the topology
of convergence to labelled nodal, multilevel buildings: convergence on compact
subsets away from nodes/punctures after the actual domain reparametrizations,
neck lengths, compatible asymptotic markers and independent level translations,
plus matching along limiting chords or periodic orbits. Define stability,
constant components, trivial cylinders, level equivalence, omega-energy/action
balance and homology conservation. The supremum defining end energy is not
asserted additive under breaking. Prove Hausdorffness and the sequential-to-topological compactness
passage on the declared countable presentations, rather than assuming the
quotient is a manifold.

Build the symmetric cylindrical-end compactness theorem in the BEHWZ regime
(Bourgeois–Eliashberg–Hofer–Wysocki–Zehnder, arXiv:math/0308183v3,
Theorems 10.1–10.3, p. 849; the sequential formulations are
Theorems 10.4–10.6, pp. 849–850).
The end datum on a closed oriented (2m-1)-manifold V is a stable-Hamiltonian
pair `(lambda,omega_V)`: omega_V is closed of rank2m-2,
`lambda wedge omega_V^(m-1)` is positive, and its normalized characteristic
field R satisfies `lambda(R)=1`, `i_R omega_V=0`, `i_R d lambda=0`.
On `R_a x V` require translation-invariant J with `J partial_a=R`,
J preserving `xi=ker lambda` and `omega_V|xi` compatible with J|xi.
The contact case is `omega_V=d lambda`; also retain the closed-lambda/Levi-flat
case used by cylindrical HF. In the HF product convention the end dictionary
is `a=-t`, `lambda=ds`, `omega_V=dA`, `R=partial_s` before its separate boundary
adapter; do not identify a with t and reverse the corrected F5.1 sign.
Use a compact symplectic core with these adjusted ends, fixed source
signature/marked asymptotic components, and nondegenerate or Morse–Bott
periodic data (smooth period-T orbit manifolds with tangent kernel of the
return map minus identity and locally constant restricted omega rank).
For `u=(a,f)` use `E_omega=integral f*omega_V` on the ends, adding core
symplectic area, and Hofer end energy
`E_lambda=sup_phi integral (phi o a) da wedge f*lambda`, for smooth
nonnegative compactly supported phi of integral1; use the corresponding
independent test functions on the two half-ends. Require a uniform bound
on `E_omega+E_lambda`, not merely ambient area or E_omega alone. Construct
its positivity, omega-energy additivity, action bounds and compact-parameter
comparison estimates, with the actual Morse/Morse–Bott asymptotic estimates.
Prove thick/thin domain decomposition, controlled stabilization, gradient
bounds, interior bubbles, no residual neck energy, finite level/graph bounds,
removal and convergence to a stable building. For splitting/stretching a
closed target along a cooriented hypersurface prove the corresponding
symmetry/adjusted hypotheses and the one-parameter compactness statement.
Theorems 10.1 and 10.2 concern closed cylindrical cross-sections;
Theorem 10.3 concerns splitting a closed target with its adjusted symmetric
neck. Their energy bound is the total-energy bound just specified.
These closed-end results do not themselves supply Lagrangian boundary
compactness. Construct the **additional** boundary monotonicity and rescaling,
boundary removal, strip/chord asymptotics and corner/flag matching for the
cylindrical HF and bordered HF models. Use actual collar/product data and
totally real boundary conditions; any reflection/doubling argument constructs
its extended equation and regularity instead of presuming the reflected J
is smooth. For compact parameter families prove all estimates uniformly.

For the cylindrical HF degree-g embedded sectors prove which closed, boundary
and projection-constant components can occur in the limiting building. Use
positivity, admissibility, degree/multiplicity and the corrected index to
exclude precisely the unwanted codimension-one bubbles for the differential
and continuation moduli. Retain the boundary-degeneration terms where F4's
plus/minus/infinity and triangle constructions require them. A generic
energy bound or the absence of bubbles in an exact cotangent application is
not a proof of those exclusions. For each zero/one-dimensional moduli space
state the selected regular components and prove its compactification has
exactly the asserted finite set of broken/boundary strata. Higher or covered
strata remain part of compactness and are excluded from these counts only by
the proved dimension/positivity argument, not by deleting them from the
compactified carrier.

For the closed cylindrical sector, use the following APIs with the
source's stability and energy conventions (BEHWZ §5.3, pp. 820–821;
§7.1–7.3, pp. 831–838). A constant connected component with genus h
and n special points is stable precisely when 2h−2+n>0. A cylindrical
level must contain a component other than an unmarked trivial cylinder;
trivial cylinders can occur alongside other components. The compact-core
and bordered stability conditions retain their own domain data.

- For stability, prove invariance under labelled domain isomorphisms and
  the allowed level translations. Retain both flags of each node and
  each original mark when counting special points on a constant component.
- For the energies, prove nonnegativity and invariance under domain
  reparametrization and cylindrical translation. The omega-energy of
  a trivial cylinder is zero, whereas its end energy is the positive
  action of its orbit, counted with covering multiplicity. Retain
  omega-energy additivity without inferring additivity of the end-energy
  supremum.
- For the topology, construct convergence on the stable building classes
  with their labels and matching data, independently of representatives.
  Prove uniqueness of the limiting equivalence class and the metric
  comparison in the closed cylindrical sector (BEHWZ Appendix B,
  Proposition B.4); the corresponding boundary/corner comparison is an
  additional F5.2 target with F5.0's domain and asymptotic data.

The constructions above have the following compatibility laws.

- Building equivalences preserve labels and matching asymptotics; convergence respects integral homology and the stated energy/action balance.
- The compactness theorem retains stability, common compact-image geometry and all end hypotheses, and does not assert additivity of a supremum energy.

**Checks.**

- A constant sphere has E_omega=E_lambda=0. With two special points,
  2h−2+n=0 and it is unstable; with three distinct special points this
  number is 1; when these are three individually labelled marks,
  its marked-domain automorphism group is trivial.
  For a constant torus, no marks give 0 and one mark gives 1; energy
  zero is therefore not itself a stability criterion.
- For an orbit γ of period T>0 with λ(γdot)=1, the cylinder
  u(s,t)=(Ts,γ(Tt)), with t in ℝ/ℤ, has E_omega=0 and
  E_lambda=T²∫_ℝ φ(Ts) ds=T. Its translates by a=2 and a=−3
  represent the same level class and have the same energy T. As a
  standalone unmarked level it fails the nontrivial-component stability
  condition; it remains a valid energy and level-equivalence test.
- The k-fold cylinder for k≥1 has E_omega=0 and
  E_lambda=(kT)²∫_ℝ φ(kTs) ds=kT. At T=1, k=1,2,3 give end
  energies 1,2,3 despite the common omega-energy 0. Thus an omega-energy
  bound alone cannot bound action when asymptotics vary; this does not
  assert failure of compactness with fixed asymptotic data.
- For a constant rational component with a self-node and one ordinary
  mark, the node has two distinct flags, so n=3 and 2h−2+n=1.
  Counting the node only once would give 0 and wrongly declare this
  component unstable. Conversely, erasing the pairing leaves a smooth
  three-marked sphere, not the same nodal-domain class; convergence
  must retain that pairing as well as the constant target image.
- Two three-marked constant spheres at different V-points of distance 1
  have the same stable domain and energies (0,0), but their projected
  maps have uniform distance 1. They represent distinct building classes;
  domain convergence and energy convergence alone cannot identify their
  limits. Level translations change the a-coordinate, not these V-points.

*Needs:* F5.0's labelled-domain, stabilization and plumbing interfaces;
Layer 3's weighted-end estimates and zero-mode matching; Layer 4's local energy,
monotonicity and removal results; F4.C's admissibility for the exclusions
in the HF count; F5.1's corrected indices, degree and boundary conditions.
The topology and stability use domain data before the regular-count
exclusions, and the boundary extension requires its own stated estimates.

### 7.3 Gluing, counts and the symmetric-product comparison (F5.3)

For each regular
broken configuration in those compactifications construct the weighted
pregluing, cutoff/error estimates, matched finite-dimensional kernels and
uniform right inverses on complements. Choose the weight below the actual
end spectral gap; retain zero modes as matching variables. Prove contraction,
uniqueness, surjectivity onto an end neighborhood and compatibility with
translation, domain automorphisms and overlapping gluing charts. Construct
the determinant gluing maps using F0/F1, with ordered end, domain and neck
parameters, and prove the two-break/corner signs. This yields d squared zero,
continuation/homotopy maps and isotopy/handleslide/stabilization comparisons,
including polygons and the boundary degenerations in their stated versions.
F0's canonical orientation-cover transport does not supply a chosen linear
parallel transport on determinant fibers.

Construct the cylindrical-to-symmetric-product map from a degree-g branched
cover of the strip and its Sigma map by taking the unordered fibre, retaining
multiplicities. Construct its inverse as the **normalization of the pulled-back
universal divisor**, with the actual extension over branch points and the
diagonal. Prove the equivalence on the precise J/domain sectors used to count,
including finite energy, boundary/end data, domain classes, basepoint
multiplicities, index, regularity and compactified convergence. Do not assume
an ordered lift across the diagonal is a covering without proving its local
normalization and ramification assertions. Construct split/nearly-symmetric
J continuation and gluing comparisons with F4's chosen regular model, rather
than claiming all arbitrary almost complex structures correspond literally.
The chain maps, inverse homotopies and determinant-line/coherent-orientation
comparisons prove equivalence first over F2 and then with the declared integral
orientation systems; prove compatibility with U actions, Spin^c splitting,
relative/absolute gradings where defined, triangles and the Heegaard moves.
A bijection of generators alone proves none of these chain comparisons.
Lipshitz, *Geometry & Topology* 10 (2006), Proposition 13.2, p. 1058,
and Propositions 13.4–13.7, p. 1059 (orientation proof from p. 1060),
supply the branched lift, compactness, split-structure regularity, moduli
comparison and coherent orientation comparison. Preserve their
quasi-nearly-symmetric/split hypotheses and the erratum's index corrections.
The based naturality and all family/polygon compatibility statements here
require the separate continuation and gluing comparisons specified above.


**Gluing counts and cylindrical comparison.**

- The gluing maps preserve labels, asymptotic conditions and determinant orientations and cover the prescribed neighborhoods of broken curves.
- The cylindrical/symmetric-product chain comparison identifies generators, divisor multiplicities and counts, not just homology dimensions.

**Checks.**

- For genus 1 an embedded bigon has χ=1, e=1/2 and index 1−1+2·(1/2)=1 in the cylindrical formula.
- A trivial strip has χ=1, e=0 and index 1−1=0; dropping the source-Euler term would give 1.
- For two successive index-one pieces the index sum is 2, and quotienting the common translation leaves a one-dimensional moduli space whose ends are the broken pairs.

*Needs:* F5.1–F5.2; F0.0 and F1.4's determinant gluing; F4.4's regular model; Lipshitz Propositions 13.2–13.7 and the erratum (sources).

### 7.4 The bordered algebra and finite tensor interface (F5.4)

Use a pointed matched
circle Z: an oriented circle with basepoint and 4k other points paired so
surgery on the pairs gives one circle (Lipshitz–Ozsváth–Thurston,
arXiv:0810.0687v6, §3.2, pp. 33–37, for matched circles and their algebras;
§3.1 and Definition 3.2, pp. 29–30, for the strands algebra; §3.3, p. 38,
for the gradings; equation (2.29), p. 22, for the box tensor differential).
Construct its genus-k surface with
parametrized distinguished disk, orientation reversal and based surface
identification. Over F2 construct the strands algebra with basis partial
upward bijections `phi:S->T`, multiplication by composable concatenation only
when inversion counts add, and differential resolving one inversion with
inversion count decreased by one. Prove the product/unit/idempotent laws,
d squared zero and Leibniz. Construct the matched subalgebra by the sums over
matched horizontal-strand completions; prove it is closed under differential
and multiplication and identify its primitive idempotents. Retain the occupancy
summands `A(Z,i)`, the connected-boundary summand i=0 and the additional summands
needed by the specified two-boundary gluing. Construct the actual orientation
reversal/opposite and noncommutative grading-group/idempotent-refinement maps;
do not replace their grading sets by an unqualified integer grading.

DGAInfinity's generic hierarchy is uncurved and integer-cohomologically
graded. Construct the **bordered F2 specialization**, not an identification
of a relative grading set with Z. Its underlying carrier is an idempotent
F2-module with square-zero differential; retain the actual central Maslov
shift lambda in the noncommutative grading group and its module/bimodule
grading sets, with differential shifting by lambda inverse in the homological
convention. Construct the supported component families, balanced grading-set
tensors over the idempotents, ordered group-action laws, suspension and the
component formulas for products, operations, morphisms and homotopies. Prove
these specializations commute with forgetting the grading, tensor associators
and the finite bar/box differential. Reuse the generic multilinear and bar
mechanisms wherever their hypotheses apply, transporting their equations to
this particular carrier; an integer grading is not inferred from a central
Z-action. Only when an actual compatible integer lift has been supplied,
construct its Z-cochain specialization, using cohomological degree = minus
homological degree, and compare all suspension signs and maps with the
DGAInfinity modules/bimodules and derived tensor. Keep the relative grading-set
version independently, including its grading-refinement change maps.
Construct the type-D interface
`delta1:N->A tensor_I N` over the idempotent ring I, its iterates and the
structure equation `(d_A tensor 1)delta1+(mu tensor 1)(1 tensor delta1)delta1=0`,
with the stated grading conversion. Prove its induced DG-module and bar
comparison, morphism/homotopy laws and strict units. Construct the box tensor
of a right type-A module M with a compatible type-D structure N over I:
`d(x tensor y)=sum_k (m_(k+1) tensor 1)(x tensor delta^k(y))`.
Prove finite evaluation whenever the actual boundedness hypotheses hold,
d squared zero and comparison with the derived/bar tensor. Store the
hypotheses for each tensor: finiteness of the generator set alone is not
boundedness of all iterated structure maps. Prove associativity and
homotopy-invariance with their actual one-/two-sided boundedness conditions;
an infinite formal sum is not an ordinary tensor differential.

The constructions above have the following compatibility laws.

- Strand multiplication respects composability and crossing-number additivity; resolving one crossing defines the differential with its square-zero and Leibniz laws.
- The matched-circle and grading-set adapters preserve primitive idempotents, boundary orientation and the declared coefficient conventions.

**Checks.**

- In A(4,2) the product of φ=(1↦3, 2↦2) and ψ=(2↦4, 3↦3), each with one inversion, is the composition (1↦3, 2↦4) with no inversion; since 0≠1+1 the product is zero, whereas in A(3,1) the product of (1↦2) and (2↦3) is (1↦3) with 0=0+0 and is nonzero.
- In A(3,2), d(1↦3, 2↦2)=(1↦2, 2↦3): the crossing is resolved and the inversion count drops from 1 to 0, and the differential of the result is zero; A(2,2) is spanned by the identity alone, since a crossing pair would need a downward strand.
- The genus-one pointed matched circle, with points 1–4 matched (1,3),(2,4), gives the eight-dimensional algebra with idempotents ι₀, ι₁ and chords ρ₁, ρ₂, ρ₃, ρ₁₂, ρ₂₃, ρ₁₂₃, in which ρ₁ρ₂=ρ₁₂ but ρ₂ρ₁=0 and the differential vanishes; a product ignoring the idempotent constraint would make ρ₂ρ₁ nonzero.

*Needs:* DGAInfinity Layers 0–4; CombinatorialHeegaardFloer Lane ALG; Lipshitz–Ozsváth–Thurston §§2–3 (sources).

### 7.5 Bordered curves, modules and pairing (F5.5)

Construct provincially admissible
bordered Heegaard diagrams with parametrized boundary, alpha arcs/circles,
beta circles and generator occupancy. Complete the cylindrical surface at
the boundary and define the east punctures and ordered Reeb-chord lists,
height/evaluation maps, domain classes and multiplicity constraints. Construct
the allowed almost complex structures, weighted Fredholm/domain-moduli
carriers and index formulas, including the actual boundary monotonicity and
embeddedness conditions used by the counts. Prove admissibility/finiteness,
regularity of the selected sectors and compactness by F5.2's **bordered**
adapter. Classify every end of the relevant one-dimensional moduli: breaking,
chord collisions/joining/splitting and boundary degeneration. Match these
with the strand differential/product and the type-A/type-D equations.

For boundary parametrized by F(Z), construct the right module CFA over A(Z)
and the type-D structure CFD over A(-Z), with their actual idempotent and
Spin^c/relative grading data. Construct admissible winding/move comparisons,
inverse homotopies and invariance under the allowed bordered moves and
based reparametrizations. For a strongly bordered cobordism with two labelled
boundaries construct AA, DD and DA bimodules by the arced/drilling models and
explicitly compare their moduli, coefficient actions, grading refinements and
one-/two-sided boundedness. These are concrete specializations of the generic
bimodule algebra; they do not commission a second generic hierarchy.

Prove the pairing equivalence
`CFhat(Y1 union_F Y2) ~= CFA(Y1) box_A(Z) CFD(Y2)` for compatible parametrized
boundaries `partial Y1=F=-partial Y2`, with admissible representatives making
the tensor defined (Lipshitz–Ozsváth–Thurston, arXiv:0810.0687v6,
Theorem 1.3, p. 5). Identify generators, then construct neck-stretching
matched curves, simultaneous chord-height constraints and their rescaling/
gluing maps; prove the finite sums match the box differential and continuation
maps. Construct the bimodule gluing comparisons, mapping-cylinder identity
and composition homotopies, including the grading and boundary-orientation
maps. Construct the torus-boundary solid-torus models, filling and surgery
triangle comparisons and their knot-complement applications. Keep these
classical F2 bordered constructions distinct from F4's integral orientation
systems; an integral enhancement requires its actual signed chord/strand
and gluing comparisons and is not inferred from the F2 pairing theorem.

The constructions above have the following compatibility laws.

- The type-A and type-D structures obey their equations and grading conventions, with boundedness sufficient to make the box differential a finite sum.
- The pairing identifies generators and differential counts over the same algebra after boundary reversal; mapping-cylinder and bimodule compositions retain their parametrizations.

**Checks.**

- The same two solid tori glued along the three boundary parametrizations of the genus-one splittings of S³, S¹×S² and L(p,1) must give pairing homology of rank 1, 2 and p; a pairing theorem that ignored the boundary parametrization would return one answer for all three.
- The one-generator type-D structure δ¹(x)=ρ₁₂⊗x over the torus algebra satisfies the structure equation (dρ₁₂=0 and ρ₁₂²=0) but is unbounded, since δ^k(x)=ρ₁₂⊗⋯⊗ρ₁₂⊗x≠0 for every k; paired with a type-A module whose m_(k+1)(y,ρ₁₂,…,ρ₁₂) is nonzero for every k, the box differential would be an infinite sum, so one-sided boundedness is a hypothesis of the tensor.
- With ∂Y₁=F(Z) and ∂Y₂=F(−Z), CFA(Y₁) is right type A over A(Z), while CFD(Y₂) is left type D over A(−(−Z))=A(Z): both factors use the same algebra. In genus one the idempotent ring is 𝔽₂×𝔽₂; right and left generators y and x supported at the same primitive idempotent give y⊗x≠0 and differential 0 when their differentials and higher operations vanish. Opposite primitive idempotents give y⊗x=0. Boundary reversal is essential, but it must not be mistaken for a mismatch of the tensor algebra (LOT Theorem 1.3, p. 5).

*Needs:* F5.4; F5.1–F5.3's bordered adapters; F4.A–C; Lipshitz–Ozsváth–Thurston Theorem 1.3 (source).

### 7.6 Doubly pointed knots, filtrations and the grid comparison (F5.6)

Construct
an oriented knot from a doubly pointed Heegaard diagram and prove its agreement
with the geometric knot carrier and the allowed based Heegaard moves. Retain
relative Spin^c structures for knots in closed oriented Y; for null-homologous
knots choose a Seifert class to normalize Alexander grading and prove its
change-of-choice law. Keep absolute Maslov gradings restricted to their
actual torsion/canonical-normalization hypotheses. Define the w/z
multiplicities, prove positivity and the relative Alexander formula
`A(x)-A(y)=n_z(phi)-n_w(phi)`, with the U exponent and filtration shift
included (Ozsváth–Szabó, *Holomorphic disks and knot invariants*,
arXiv:math/0209056v4, Lemma 2.5, p. 10, for the relative Spinᶜ difference
`(n_z(phi)-n_w(phi))·PD[μ]`, and the filtered differential
`[y,i-n_w(phi),j-n_z(phi)]` with its ℤ[U]-action, p. 13). Construct CFK-minus/infinity/plus and hat subquotients on their
actual coefficient/support carriers, prove d squared zero and filtered
invariance by the F5.2–F5.3 compactification/gluing argument, and identify
the underlying singly pointed HF complex after forgetting the knot
filtration. Distinguish the **filtered** differential, which weights the w
multiplicities, from its Alexander associated graded, which retains the
zero-z contribution. Construct the graded Euler characteristic/Alexander
normalization and the S3 tau definition and filtered maps used by the
combinatorial reconciliation.

For the S3 knot/link grid comparison use the multipointed toroidal diagram
with the actual extra attaching curves and one w/z pair in every complement
component. Compare its generators, Spin^c/Alexander/Maslov data and polynomial
variables with CombinatorialHeegaardFloer's LaneG/ALG carriers. Prove that
index-one contributions in the specified zero-X sector are exactly the
appropriate empty embedded rectangles and have the asserted mod-two count;
construct the index and domain arguments excluding every other contribution.
For the full filtered complex allow the X multiplicities prescribed by its
filtration, rather than silently using the associated-graded differential.
Prove analytic maps for grid commutation/stabilization and compare them with
the combinatorial maps and homotopies. Treat multipointed destabilization
and variable identifications explicitly: the all-variables-zero hat HFK
comparison includes the factor `V^(n-1)` for an n-pointed knot grid, where
V has bigradings (0,0) and (-1,-1) (Manolescu–Ozsváth–Sarkar,
arXiv:math/0607691v2, Theorem 1.1, p. 5). Construct the single-variable hat/minus
and full filtered comparisons separately; do not cancel those factors
without the pointed stabilization theorem. For links retain component
variables and Alexander multigradings and the corresponding basepoint
factors. Reconciliation3 consumes these chain-level comparisons and their
grading/filtration conventions, not just an equality of homology ranks.

The constructions above have the following compatibility laws.

- The Alexander and Maslov differences, basepoint filtrations and associated-graded differential agree with the specified Spinᶜ and Seifert-class normalization.

**Checks.**

- The standard genus-one doubly pointed diagram of the right-handed trefoil has three generators in Alexander gradings 1, 0, −1 and Maslov gradings 0, −1, −2 with vanishing hat differential, so HFK̂ has rank 3 and the graded Euler characteristic is t−1+t⁻¹; the generators of gradings 1 and 0 are joined by a Whitney disc with n_z−n_w=1, which the hat differential does not count.
- The unknot's genus-zero diagram has one generator in bigrading (0,0): rank 1 and Alexander polynomial 1.
- The 2×2 grid of the unknot has two generators and grid homology of rank 2=1·2¹, the factor V^(n−1) for n=2; identifying grid homology with HFK̂ without that factor would be off by a factor of two in rank.

*Needs:* F5.1–F5.3; F4.B's Spinᶜ structures and gradings; CombinatorialHeegaardFloer Lanes G and ALG; Ozsváth–Szabó, arXiv:math/0209056, and Manolescu–Ozsváth–Sarkar (sources).

### Examples

- The genus-one bigon with μ=1/2+1/4+1/4=1 (F5.1).
- Trivial cylinders with E_ω=0 and E_λ=kT, and the stability counts 2h−2+n (F5.2).
- The eight-dimensional torus algebra, the zero product ρ₂ρ₁ and the zero product of two one-inversion strands (F5.4).
- The three gluings of two solid tori with pairing ranks 1, 2 and p (F5.5).
- The trefoil with HFK̂ of rank 3 and the 2×2 unknot grid of rank 2 (F5.6).

### Dependencies

DGAInfinity Layers 0–4; CombinatorialHeegaardFloer Lanes ALG and G; Lipshitz and the erratum, BEHWZ, Lipshitz–Ozsváth–Thurston and its bimodule sequel, Ozsváth–Szabó's knot paper and Manolescu–Ozsváth–Sarkar (sources). Within this roadmap: F0, F1, F2, F4 and the order F5.0–F5.6.

## Layer 8: reconciliations

These are the "the two definitions agree" theorems that join each combinatorial
invariant (built in the
[combinatorial roadmap](../CombinatorialHeegaardFloer/README.md)) to its holomorphic
counterpart built here. Each comparison uses the holomorphic complexes and maps constructed above
and the stated combinatorial supplier; the comparisons are owned here.

### 8.1 Raw, stable and twisted nice-diagram comparisons (R1)

Construct three
different comparisons on F4.M's balanced b-pointed geometry and all
its basepoint divisors, with k=g+b−1. The coefficient field here is
𝔽=𝔽₂; the integral signed extension remains a separate target.

**R1.raw.** Identify the combinatorial nice complex with the
holomorphic complex by the actual generator/domain bijections and
F4.M's empty-bigon/rectangle count theorem. For a connected Y prove
H(CF̂_b(Y))≅HF̂(Y)⊗W^(⊗(b−1)), with W the two-dimensional zero-
differential factor and its relative grading difference one.
Construct chain-level basepoint-addition and comparison maps, their
inverses up to homotopy and their compatibility with the transported
markings and Spinᶜ structures. This factor remains for rational
homology spheres: b₁(Y)=0 does not remove extra basepoints.

**R1.stable.** Construct the stable object represented by a complex
together with its point count, using the specified equivalences
(C,b)↦(C⊗W,b+1). Prove nice-move invariance and identify this object
with the Ozsváth–Stipsicz–Szabó stable invariant of
[arXiv:0912.0830](https://arxiv.org/abs/0912.0830), using R1.raw and
admissible connectivity. Keep the tensor-factor/point-count maps;
cancellation of a vector-space rank is not a canonical ordinary HF̂
identification. All identifications carry their actual relative
gradings and later F4.5q's absolute normalizations where defined.

**R1.twisted.** Construct the auxiliary singly pointed presentation
of Y_b=Y#^(b−1)(S¹×S²) associated to the balanced diagram and identify
its generators/counts with the relevant all-divisor model. Identify
H₂(Y_b;ℤ), its periodic domains and the additional point-stabilization
classes explicitly. Use the group ring R=𝔽[H₂(Y_b;ℤ)], not an
unannounced identification with 𝔽[H₂(Y;ℤ)]. For each Spinᶜ sector
choose reference generators, paths and caps and construct an
additive assignment A(φ)∈H₂(Y_b;ℤ) on Whitney classes. Prove
A(φ*ψ)=A(φ)+A(ψ), its periodic-domain normalization and its vanishing
on the relevant sphere ambiguity. Weight a rigid class by the
group-ring basis element t^A(φ). Prove finiteness and ∂²=0 over R
using admissibility and the actual additive labels on broken ends.
Changing references gives the explicit diagonal monomial chain
isomorphism x↦t^a(x)x, with its inverse and compatibility with the
induced homology-group/ring identifications. Construct the weighted
nice-count, move, stabilization and coefficient-change chain maps;
prove their gluing and choice-change laws. Fixing an additive
assignment is data, not a consequence of abstract incidence alone.

For rational-homology-sphere Y and the summand s#s₀ on Y_b, prove
the separate twisted comparison: the auxiliary S¹×S² factors have
the Koszul differential t_i+1, so the twisted homology is HF̂(Y,s)
with R acting through the augmentation on those free H₂ factors.
Construct this connected-sum/weighted-chain comparison and its
coefficient action, rather than infer it from R1.raw. Other Spinᶜ
sectors and positive-b₁ manifolds retain their own twisted groups;
make only the comparison established on their actual coefficients.

In the twice-pointed S³ example the raw complex has two generators
and zero differential over 𝔽, hence rank two. Its twisted comparison
has R=𝔽[t,t⁻¹] and differential multiplication by 1+t; this is
injective, and its homology R/(1+t) has 𝔽-rank one. Augmenting
t↦1 at the chain level produces the rank-two raw complex. Prove the
derived coefficient-change/Tor comparison that accounts for the
extra class; do not commute homology and nonflat augmentation.
These are three distinct theorems, all owned here; none is replaced
by the other two or by a bare rank calculation.


**Raw, stable and twisted comparison maps.**

- The raw comparison retains its basepoint factors, the stable comparison records them explicitly, and the twisted comparison respects its coefficient labels.
- Coefficient change is performed on chain complexes with the required derived comparison; naturality is attached to specified diagram identifications.

**Checks.**

- The twice-pointed S³ raw complex has rank 2=1·dim W; forgetting W would incorrectly predict 1.
- Over R=𝔽₂[t,t⁻¹], multiplication by 1+t has kernel 0 and cokernel R/(1+t)≃𝔽₂.
- After t=1 the chain differential is 0, giving two 𝔽₂ groups; Tor₁^R(R/(1+t),𝔽₂)=𝔽₂ accounts for the extra group lost by underived homology substitution.

*Needs:* F4.M; CombinatorialHeegaardFloer Lane H; F4.C's admissible connectivity; Ozsváth–Stipsicz–Szabó Theorems 10.2–10.4 (source).

### 8.2 Completed lattice/surgery comparison and its extension problems (R2)

The source-backed first theorem is for an integrally weighted spherical
plumbing TREE G, Y(G)=∂X(G) with outward-boundary orientation, over
𝔽₂[[U]]. Construct the full lattice chain complex, not only its
lattice-degree-zero/cohomological invariant. Fix the characteristic
labels, their restriction to Spin^c(Y), actual [K,E] generators, U weights
and grading conventions with combinatorial Lane L. Construct both chain
completions and continuous maps before passing to homology. Prove the
completed 𝔽₂[[U]]-module isomorphism; preserve the source's relative
grading conclusion for b₁(Y)=0. Do not assert the b₁>0 exterior-H₁ action
compatibility without its separate comparison theorem.

**R2a. Actual surgery engine.** Construct multi-pointed link complexes,
sublink localizations, Alexander/Spin^c decompositions, explicit arc
systems, admissible complete hyperboxes and their compression. Define all
higher polygon arrows and prove the full hypercube differential and
comparison homotopies, using F4's actual multi-diagram energy,
compactification, orientations and gluing. Prove the completed link
surgery formula, its framing/basepoint/arc changes and naturality; a
surgery exact triangle is only its one-dimensional case. Construct the
Hopf-link and rooted-tree gluing/merge models and the pairing
comparisons. Supply the finite-generation/continuous tensor hypotheses
before replacing the pair-of-pants model by the merge model; retain the
additional homology-action terms when both summands are essential.
These are explicit F4.5/F5 application targets, not an assumed general
bordered theorem or input from a later reconciliation.

**R2b. Filtered perturbation/completion.** Construct chain contractions
with πi=id, iπ−id=dh+hd and h²=πh=hi=0 in the declared coefficient
category. Transfer all hypercube arrows by finite sums over strictly
increasing cube paths, with continuous extension on the completed
carriers and actual signs in the integral version. For the mod2 tree
theorem construct the appropriate Hopf-filtered model and prove higher
transferred arrows vanish, using its filtration behavior; an arbitrary
Hopf model need not have that property. Treat b₁0 and b₁>0 reductions
with their different pairing hypotheses. Prove the grading and Spin^c
comparison and the homology/completion passage; no unrestricted equality
of H(C) completed with H(completed C) is assumed. Recover polynomial,
torsion-sector or reduced statements only by a proved faithful graded
completion/descent theorem on their actual finite-generation hypotheses.

**R2c. Integral and broader-graph scope.** Lane L retains integral
lattice (co)chains and arbitrary declared plumbing graph/surface data.
Their HF relationship is a separate explicit extension problem, not a
theorem supplied by the cited mod2 tree result. Construct coherent
integral polygon orientations, signed surgery hypercubes, signed lattice
contractions and their coefficient/Spin^c comparison; prove the analogue
of the higher-arrow cancellation before asserting an integral isomorphism.
Compare reduction of the CHAIN complexes, including Tor/derived and
completion comparisons; reducing integral homology is not that theorem.
For every finite declared plumbing graph, including cycles and
positive-genus vertex surfaces, construct its framed Kirby surgery link,
explicit arc/Spin^c/H₁ dictionaries and completed signed surgery
hypercube. Its full total complex, with every higher polygon arrow,
is the definite corrected computation output; prove its comparison with
completed HF⁻ by R2a's surgery theorem. Retain vertex/sublink chain
blocks when no continuous chain contraction has been constructed.
For supplied continuous contractions to chosen free/projective chain
replacements, construct R2b's transferred differential by all increasing
paths and prove the filtered chain-homotopy comparison; no contraction
onto nonprojective homology is presumed.

Compare this output with Lane L's ordinary lattice complex on the
actual graph/coefficient hypotheses: construct the leading filtered
identification where it exists, compute the higher transferred arrows,
and define the successive chain-map lifting obstructions in the
corresponding filtered Hom complexes. Prove that vanishing obstructions
together with the specified acyclic comparison-cone/convergence data
gives the filtered quasi-isomorphism. Compute these arrows and tests for
the spherical-tree, single-cycle and one-positive-genus-vertex examples,
retaining their explicit H₁ and coefficient data. The signed surgery
complex remains the computation when the ordinary-lattice comparison
conditions fail. The integral analogue of the tree isomorphism and an
uncorrected ordinary-lattice equality for broader graphs are comparison
problems, not conclusions of the cited theorem. See [the precise tree
theorem and its proof](https://arxiv.org/html/2111.14962v4).


**Completed lattice and surgery comparison.**

- The comparison is defined on the completed coefficient and support carriers and is compatible with the surgery maps and declared filtrations.
- Contractions satisfy the stated homotopy sign and continuity, so extension and convergence arguments apply to the actual completed complexes.

**Checks.**

- A single −1-framed plumbing vertex has boundary S³ and completed minus homology one 𝔽₂[[U]] tower; replacing the completion by polynomials changes the carrier.
- In 𝔽₂[[U]], (1+U)(1+U+U²+⋯)=1, whereas no polynomial is an inverse of 1+U in 𝔽₂[U].
- For the two-term acyclic pair with differential 1 and h=−1, dh+hd=−id=ip−id for i=p=0; the opposite homotopy sign gives +id over ℤ.

*Needs:* F4.5's flavors, triangles and surgery maps; Layer 7's multi-diagram hypercubes; CombinatorialHeegaardFloer Lane L; Zemke (source).

### 8.3 Grid homology equals knot Floer homology (R3)

Manolescu–Ozsváth–Sarkar ([arXiv:math/0607691](https://arxiv.org/abs/math/0607691)): the combinatorial grid
invariant agrees with `HFK̂`, computed holomorphically from doubly-pointed
diagrams via the cylindrical reformulation of Lane F5. Depends on F5 and the
combinatorial Lane G.


**Grid and holomorphic knot comparison.**

- The rectangle-to-disc comparison preserves Alexander and Maslov gradings, the filtered differential and the stated stabilization factors.
- The induced isomorphisms intertwine the specified moves and basepoint data; a rank equality is not the natural comparison.

**Checks.**

- For an n=2 unknot grid the rank is 2=1·2^(n−1); at n=3 it is 4, detecting a missing stabilization factor.
- The two V generators have bidegrees (0,0) and (−1,−1), so tensoring lowers both gradings on the second summand, not Maslov alone.
- For the trefoil generators with (A,M)=(1,0),(0,−1),(−1,−2), the graded Euler polynomial is t−1+t⁻¹; forgetting Maslov parity would give t+1+t⁻¹.

*Needs:* F5.6; CombinatorialHeegaardFloer Lane G; Manolescu–Ozsváth–Sarkar Theorem 1.1 (source).

The first seam crossed end to end is the genus-1 computation below: `HF̂(L(p,q))`
read off the holomorphic theory matches the combinatorial Lane H answer. ⚠ State
each reconciliation naturality-ready (JTZ): the agreement is an isomorphism attached
to a specific identification of the two complexes, not a bare rank equality.

### Examples

- The twice-pointed S³ diagram: raw rank 2, stable class with one W factor, twisted differential 1+t with quotient homology R/(1+t) of rank 1 (R1).
- A spherical plumbing tree: the completed lattice complex against HF⁻ over 𝔽₂[[U]] (R2).
- The trefoil grid: grid homology against HFK̂ with the V factors tracked (R3).

### Dependencies

CombinatorialHeegaardFloer Lanes H, G, L and ALG; Zemke, Ozsváth–Stipsicz–Szabó and Manolescu–Ozsváth–Sarkar (sources). Within this roadmap: F4.M, F4.5, F5.6.

## Downstream consumers

The following are intended downstream comparisons, with the existing
consumer scopes distinguished from the interfaces constructed here.
None is an input to this roadmap.

- **DGFloer Layer 1 items 2–3** specifies ordinary Serre and general
  filtered-complex spectral sequences. Compare its finite-filtration
  specialization with M.8 on the same filtered complex, including the
  homological differential and induced filtration. Its broader convergence
  and multiplicative theory remains there. Its Lane 7 uses the F0/F1/F2
  analytic substrate with its own action/index convention transport.
- **MorseNovikov N5** already specifies a general C^k local return germ,
  independent of Novikov support hypotheses. Identify it with F0.6 by the
  unique local hitting-time branch; under a change of section both have
  P_q=h P_p h⁻¹ and DP_q=Dh DP_p Dh⁻¹, hence the same derivative spectrum.
  Its closed-one-form application and local fixed-point index remain there.
  Compare its N7 orientation-free Poincaré–Hopf result with M.9 after the
  ordinary Morse/singular comparison.
- **AnalyticStableMaps §0.5** uses F2.2–F2.3 for its arbitrary-genus
  normalization; compare the genus-zero restriction with F2.6b.
  **ComplexCurveModuli** uses the genus-zero domain model of F2.6a.
  **GromovWittenTheory** uses the F1/F2 analytic substrate directly as well
  as the stable-map and domain constructions of those two roadmaps.
- **ConvexityToric T2** obtains moment-map perfection from MorseTheory M5
  and characteristic classes. Compare with M.7–M.8 only under the actual
  invariant regular-current hypotheses there. **CotangentLagrangian C4**
  and **HamiltonianReduction** use relative Moser constructions;
  their specialization of F2.1 must retain the primitive and domain data.
- **HamiltonianFloerOperations H7** constructs its Morse-incidence quantum
  comparison. The ordinary constant-class endpoint is to be compared with
  M.9a's cup product, including coefficients and signs.
  **FukayaTheory FK4.2** compares its arity-one operation with F3 using the
  same compact-image, cap and grading hypotheses.
- **InstantonFloerTheory**, **SeibergWittenTheory**, **TaubesGromov**,
  **SymplecticFieldTheory** and **GaugeQuiltFieldTheory** have their own
  analytic applications. The determinant, regular-value and CR interfaces
  here are available at their stated hypotheses; this does not assert that
  each consumer imports every F0–F2 construction. **FourManifolds** names
  F0 as its analytic input.
- **RiemannianGeometry** assigns ordinary Morse homology to Lane M;
  **CombinatorialHeegaardFloer Lanes H, G and L** supplies the complexes
  compared with the holomorphic theories in R1–R3.

## Worked examples

Concrete checks that rule out vacuous or mis-stated definitions:

- **Morse homology:** `S^n` and `T^n` from standard Morse functions; the
  isomorphism with Mathlib's singular homology (Lane M's reconciliation).
- **Exact Floer:** `HF(L₀, φ(L₀))` in `T*S¹` has rank 2 = `rank H_*(S¹)`; the
  Arnold-type intersection bound in the exact case.
- **`HF̂` computes:** `HF̂(L(p,q))` over 𝔽₂ from the genus-1 diagram (every moduli
  count a bigon) gives `𝔽^p`, one generator per spin^c structure.
- **The two definitions meet:** `HF̂(L(p,q))` computed analytically from the genus-1
  diagram agrees with the combinatorial roadmap's Lane H computation: the first
  reconciliation seam crossed end to end.
- **Pointed adequacy and grading:** reconstruct the based oriented manifold
  after each disc slide/genus stabilization, while retaining the prescribed
  basepoint-moving map. Test normalized periodic surfaces and the Chern
  pairing, relative ℤ versus ℤ/d(s), and the higher-genus sphere-class
  μ=2,n_z=1 identity; check the balanced sphere μ=2b separately. Normalize
  HF̂(S³) in absolute degree zero and verify the cobordism degree formula
  before evaluating d(L(p,q)).
- **Raw/stable/twisted separation:** the twice-pointed S³ diagram has raw
  rank two, represents the stable class with one W factor and has twisted
  differential 1+t with rank-one quotient homology. Verify the augmented
  chain complex and its nonzero Tor contribution, and that the pointed
  stabilization/choice-change maps carry the stated coefficient labels.

## References

- A. Sard, *The measure of the critical values of differentiable maps*,
  Bull. Amer. Math. Soc. 48 (1942), 883–890, Theorems 4.1 and 7.2:
  F0.S's sharp finite-order theorem.
- M. Gromov, *Pseudo holomorphic curves in symplectic manifolds*,
  Invent. Math. 82 (1985), 307–347, §0.3.A, Corollary, pp. 310–311:
  F2.6f's nonsqueezing theorem.


- P. Ozsváth, Z. Szabó,
  [arXiv:math/0101206](https://arxiv.org/abs/math/0101206) and
  [arXiv:math/0105202](https://arxiv.org/abs/math/0105202) (Ann. of Math. 2004):
  the holomorphic theory; Lane F4's text; Theorem 3.15 of the first, p. 31 (v4):
  the boundary degenerations (F4.5).
- P. Ozsváth, Z. Szabó, *Holomorphic triangles and invariants for smooth
  four-manifolds*, [arXiv:math/0110169v2](https://arxiv.org/abs/math/0110169),
  Theorem 7.1, pp. 57–58: the absolute ℚ-grading and its cobordism degree shift;
  *Absolutely graded Floer homologies and intersection forms for four-manifolds
  with boundary*, [arXiv:math/0110170v2](https://arxiv.org/abs/math/0110170),
  Definition 4.1, p. 21: the correction term d (F4.5).
- E. Witten, *Supersymmetry and Morse theory*, J. Differential Geom. 17 (1982),
  661–692, §2, by locator: the deformed differential, the Witten Laplacian, the
  harmonic-oscillator model and the Morse inequalities (M.10). B. Helffer,
  J. Sjöstrand, *Puits multiples en mécanique semi-classique IV: étude du complexe de
  Witten*, Comm. Partial Differential Equations 10 (1985), 245–340, by locator: the
  localization estimates, the spectral gap and the comparison of the low-lying
  spectral subcomplex with the Morse complex (M.10).
- A. Floer, H. Hofer, D. Salamon, *Transversality in elliptic Morse theory for the
  symplectic action*, Duke Math. J. 80 (1995), 251–292, §5, by locator: transversality
  for Hamiltonian cylinders, adapted to strips (F2.4). Y.-G. Oh, *Fredholm theory of
  holomorphic discs under the perturbation of boundary conditions*, Math. Z. 222 (1996),
  505–520, by locator: generic regularity of discs with totally real boundary through
  boundary injective points (F2.4).
- M. Audin, M. Damian, *Théorie de Morse et homologie de Floer*, EDP Sciences,
  2010, Théorème 2.2.5, pp. 37–38, and Lemme 2.2.8, p. 38: Smale's slab-by-slab
  route for M.0c.
- M. Audin, M. Damian, *Morse Theory and Floer Homology*, April 23, 2013
  author draft, Proposition 2.1.5, p. 28; M. Schwarz, *Morse Homology*,
  Birkhäuser, 1993; K. Wehrheim,
  [arXiv:1205.0713v1](https://arxiv.org/abs/1205.0713v1), Theorem 2.3,
  Remark 2.4, Theorem 2.6 and Corollary 2.9, pp. 6–11: Lane M.
- M. Hutchings, *Lecture notes on Morse homology (with an eye towards
  Floer theory and pseudoholomorphic curves)*, §§2.2–3.2 and 6.2–6.4,
  pp. 8–14 and 33–41: trajectory orientations and the geometric Morse/Bott route.
- D. McDuff, D. Salamon, *J-holomorphic Curves and Symplectic Topology*, 2nd ed.,
  AMS Colloquium Publications 52, 2012: Lanes F0–F2 (Appendices A–C and Chapters
  2–4, 9–10 and Appendix E); Y.-G. Oh, *Symplectic Topology and Floer Homology* I–II, Cambridge,
  2015: the boundary-condition versions and Lane F3.
- M. J. Micallef, B. White, [*The structure of branch points in minimal surfaces
  and in pseudoholomorphic curves*](https://doi.org/10.2307/2118627), Ann. of Math.
  141(1995),35–85; P. Hartman, A. Wintner,
  [*On the local behavior of solutions of non-parabolic partial differential equations*](https://doi.org/10.2307/2372496),
  Amer. J. Math.75(1953),449–476: F2.6e's local normal-form and elliptic expansion.
- J. Robbin, D. Salamon, *The Maslov index for paths*, Topology 32 (1993);
  *The spectral flow and the Maslov index*, Bull. LMS 27 (1995), 1–33, Theorem 4.21
  (index `D_A = −μ(A)`): F1.3.
- T. Perutz, [arXiv:0801.0564v2](https://arxiv.org/abs/0801.0564), Proposition 1.1,
  p. 3, and Theorem 1.2, p. 4: the Lagrangian Heegaard tori and handleslides as
  Hamiltonian isotopies under the area equation (F4.1, F4.4).
- R. Lipshitz, [arXiv:math/0502404](https://arxiv.org/abs/math/0502404) with
  erratum [arXiv:1301.4919](https://arxiv.org/abs/1301.4919); Lipshitz–Ozsváth–
  Thurston [arXiv:0810.0687](https://arxiv.org/abs/0810.0687): Lane F5.
- I. Zemke, [arXiv:2111.14962](https://arxiv.org/abs/2111.14962); Manolescu–
  Ozsváth–Sarkar [arXiv:math/0607691](https://arxiv.org/abs/math/0607691): the
  reconciliation targets (lattice = `HF⁻`, grid = HFK), owned by this roadmap.
- A. Juhász, D. Thurston, I. Zemke,
  [arXiv:1210.4996](https://arxiv.org/abs/1210.4996): naturality, the capstone.
- C. Wendl, *Lectures on holomorphic curves in symplectic and contact geometry*,
  [arXiv:1011.1690v2](https://arxiv.org/abs/1011.1690v2), internal Version 3.2, Proposition 4.3 and
  Definitions 4.4–4.5, printed p. 121: the factorization through a simple curve (F2.6b).
- D. McDuff, D. Salamon, *Introduction to Symplectic Topology*, third edition,
  Oxford, 2017, §3.2: Darboux's theorem (F2.1), by locator.
- G. Teschl, *Ordinary Differential Equations and Dynamical Systems*, AMS GSM 140,
  2012, author's version, §6.4, p. 196, §12.2, equation (12.9), Lemma 12.2 and
  Theorem 12.4, p. 317: the return-map germ and its section independence (F0.6).
- F. Bourgeois, Y. Eliashberg, H. Hofer, K. Wysocki, E. Zehnder, *Compactness
  results in symplectic field theory*, Geom. Topol. 7 (2003), 799–888,
  [arXiv:math/0308183v3](https://arxiv.org/abs/math/0308183), §4, pp. 811–817,
  §5.3, pp. 820–821, §7, pp. 831–838, Theorems 10.1–10.6, pp. 849–850, and
  Appendix B: the punctured-domain and cylindrical-end compactness inputs (F5.0, F5.2).
- P. Ozsváth, Z. Szabó, *Holomorphic disks and knot invariants*,
  [arXiv:math/0209056v4](https://arxiv.org/abs/math/0209056), Lemma 2.5, p. 10,
  and the filtered differential, p. 13: knot Floer gradings and filtrations (F5.6).
- P. Ozsváth, A. Stipsicz, Z. Szabó, *Combinatorial Heegaard Floer homology and
  nice Heegaard diagrams*, [arXiv:0912.0830v3](https://arxiv.org/abs/0912.0830),
  Theorems 10.2–10.4, p. 91: the stable and twisted comparisons (F4.M, R1).
- D. Auroux, *A beginner's introduction to Fukaya categories*,
  [arXiv:1301.7056v1](https://arxiv.org/abs/1301.7056), §1.2, Theorem 1.5,
  Remark 1.7 and Proposition 1.13, pp. 3–14: the exact strip complex (F3).
- M. Abouzaid, P. Seidel, *An open string analogue of Viterbo functoriality*,
  [arXiv:0712.3177v2](https://arxiv.org/abs/0712.3177), Lemma 7.2, p. 55: the
  boundary maximum principle on a Liouville domain (F3).
- S. Mescher, [arXiv:1611.07916v1](https://arxiv.org/abs/1611.07916), §§1–5 and
  Appendix A: the perturbed-flow-tree cup product (M.9a). Z. Zhou,
  [arXiv:1902.06587](https://arxiv.org/abs/1902.06587), §8.1–8.3 and
  Proposition 8.4; A. Banyaga, D. Hurtubise,
  [arXiv:1110.4609](https://arxiv.org/abs/1110.4609), Definitions 10–11 and
  Lemma 12: Bott continuation and cascade genericity (F0.7).
- P. Kronheimer, T. Mrowka, *Monopoles and Three-Manifolds*, Cambridge, 2007: not
  a target, but the gold standard of analytic completeness the analytic lanes
  should hold themselves to.

- S. Smale, *An Infinite Dimensional Version of Sard's Theorem*, Amer. J. Math.
  87 (1965), 861–866, Theorem (1.3) and its local proof, pp. 862–863:
  F0.0's sharp Fredholm regular-value theorem.
- A. Zinger, *The Determinant Line Bundle for Fredholm Operators: Construction,
  Properties, and Classification*, [arXiv:1304.6368v4](https://arxiv.org/abs/1304.6368v4),
  Theorem 1, p. 14, §4.3 and §§5.1–5.2: F0.0's determinant families.
- J. Lee, *Introduction to Smooth Manifolds*, second edition, Springer, 2013,
  Theorem 9.48 and Lemma 9.19: the suspension and escape route in F2.1;
  Theorem 6.24, pp. 139–140: the Euclidean tube and radius argument used
  with HopfRinow's exponential differential for F2.3's normalized tube.
- M. M. Peixoto, *On an approximation theorem of Kupka and Smale*,
  Journal of Differential Equations 3 (1967), 214–227, §2: F0.6's
  compact-window genericity route, cited by locator; the noncompact
  compact-open extension is constructed in F0.6.
