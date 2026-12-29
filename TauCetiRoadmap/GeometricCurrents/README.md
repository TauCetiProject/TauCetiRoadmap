# Integral currents, geometric homology and minimizing hypersurfaces

Build a reusable theory of currents on finite-dimensional smooth real Riemannian
manifolds: test forms, mass, integer rectifiability, boundary, pushforward, products,
slicing, integral homology, deformation and compactness, Plateau and homological
minimization, and interior regularity of codimension-one minimizers. The same
integral carrier supports geometric-chain comparisons in Morse theory and the
minimizing-hypersurface input to nonspin positive mass in ambient dimensions 3–7.
Every construction includes its restriction, locality, naturality, change-of-chart
and normalization API. [Suggested.lean](Suggested.lean) states the Euclidean
headline theorems of G4b, G5 and G7 and names the other headline theorems with the carriers
the pinned libraries lack to state them; this README is definitive.

The ambient manifold M is Hausdorff, second countable, smooth, boundaryless and
finite dimensional, with a chosen smooth positive-definite Riemannian metric.
Compact domains with boundary sit inside this ambient manifold. Integration sources
may be compact oriented smooth manifolds with boundary or corners. Relative
homology also includes the closed neighborhood-retract subsets specified in G3.
This roadmap also owns Lipschitz singular chains on arbitrary metric spaces, their
mass and their filling volumes (G3a); on the ambient manifold they are G3's
Lipschitz chains. It also owns Ambrosio–Kirchheim metric currents on complete metric
spaces with their integer-rectifiable and integral classes (G3b–G3c), integral flat
chains and local flat seminorms (G4c), polyhedral and flat chains in ℝⁿ with coefficients
in a complete normed abelian group (G4d), flat chains, mass, integral currents and
supports modulo p (G4e–G4g), cycle spaces with integer and mod-p coefficients (G4h),
tangent currents and tangent cones (G4i), blow-down limits and tangent cones at infinity
(G4j), regular, singular and flat singular points of currents (G4k), strictly minimizing
cones (G6.5a) and the varifolds of currents modulo p (G6.7).
Use [HopfRinow L0](../../Completed/HopfRinow/README.md)'s induced-distance and native
`IsRiemannianManifold` interfaces. No orientation, connectedness, completeness
or compactness of M is assumed unless
a theorem needs it. Use native `ModelWithCorners`, `ChartedSpace`, `IsManifold`,
`TangentSpace`, `RiemannianBundle` and `IsContMDiffRiemannianBundle`. Distances used
for Lipschitz statements are the induced Riemannian distance on connected components,
with the native induced extended distance for disconnected manifolds; build the
chart-local bi-Lipschitz comparisons. An unrelated pre-existing metric on the same
type is not silently identified with the Riemannian distance.

The regularity headline is **interior**, codimension one and locally mass minimizing:
an integral (n−1)-current with no boundary in an open set of a smooth Riemannian
n-manifold has smooth embedded minimal support there when 2≤n≤7. Multiplicity is
retained. This is not a theorem about every stable varifold, about higher codimension,
or about arbitrary behavior at a prescribed boundary. All-dimensional nonspin
positive mass, spacetime/Jang theory, and generic Morse/Bott trajectory compactification
are application theories, not consequences built into this headline.

## Carriers, conventions and suppliers

Use one intrinsic real-current carrier `Current k M`, acting continuously and
real-linearly on compactly supported smooth **k-forms**, and its integer-rectifiable,
locally integral, finite integral and compactly supported integral subgroups. These
are subobjects of the same current theory, not independent models. Metric currents
(G3b–G3c), polyhedral and flat chains with coefficients (G4d) and flat chains modulo p
with their integral classes and supports (G4e–G4g) are carriers of their own; each of
these sections states its relation to `Current k M` where it has one. Put
`A_k = Λ^k T* M`, let `D = DensityBundle M`, and put `V_k = A_k* ⊗ D`.
Consume the early real finite-rank `BundleTest(V_k* ⊗ D)` foundation of
[ComplexKahlerGeometry K5a](../ComplexKahlerGeometry/README.md) (§5.1).
The canonical evaluation/bidual and density-dual cancellation give
`V_k* ⊗ D ≃ A_k`. G1 specializes this test space to forms and owns its
current-specific differential, boundary and mass. In a Euclidean chart the test
forms compare with native `TestFunction Ω (E [⋀^Fin k]→L[ℝ] ℝ) ⊤`.
No complex structure, orientation or compactness is required for this real
specialization. The real ambient vector space of currents does not make its
integral subgroup an ℝ-vector space.

Pin

`∂T(ω)=T(dω)`,

with no additional sign, and outward-first orientation on a smooth boundary.
For a degree-k current, `∂(T×S)=∂T×S+(−1)^k T×∂S`. Interval-first products give
`∂([0,1]×T)={1}×T−{0}×T−[0,1]×∂T`. Use nonnegative extended masses and the
normalized Euclidean Hausdorff measure
[`MeasureTheory.Measure.euclideanHausdorffMeasure`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Geometry/Euclidean/Volume/Measure.html#MeasureTheory.Measure.euclideanHausdorffMeasure),
written Hᵏ below: H⁰ is counting measure and Hᵏ agrees with Lebesgue volume in
real Euclidean dimension k. Prove all raw-Hausdorff conversion factors explicitly.
For rectifiable Jacobians use native `LinearMap.normDet`; pointwise form norms and
simple-vector volume agree through CalibratedGeometry C1's comass/Gram comparison.

For smooth geometry use RiemannianGeometry's conventions
`R(X,Y)Z=∇_X∇_Y Z−∇_Y∇_X Z−∇_[X,Y]Z`,
`B(X,Y)=(∇^N_X df(Y))^⊥`, `S_νX=−(∇^N_Xν)^⊤`,
`H=(tr B)/m` for m>0, and `Δ⁺=−div grad`.
The outward unit sphere has `B=−gν` and averaged `H=−ν`.
Scalar curvature is full trace, `Scal=2Σ_(i<j)K_ij`.

Consume the following suppliers at their indicated item boundaries:

| Supplier | Input used here |
| --- | --- |
| [ComplexKahlerGeometry K5a early real bundle-test foundation](../ComplexKahlerGeometry/README.md) (§5.1) | Density line, compactly supported smooth finite-rank bundle tests, fixed-compact derivative seminorms, canonical LF topology, native chart/frame extension maps and their linear universal property, restriction/gluing and real scalar compatibility. G1 owns the real form specialization below; no later PDO, elliptic, Hodge or complex-current comparison is an input. |
| [GeometricMeasureTheory G2–G6](../GeometricMeasureTheory/README.md) | Countable rectifiability, approximate tangents/tangential differentiation, weighted area/coarea, BV/local perimeter, De Giorgi structure, trace and Gauss–Green. Build their manifold/chart and current comparison here. The perimeter, perimeter measure and reduced boundary for a Riemannian metric, with their chart description, are GeometricMeasureTheory §7.1–§7.3; the comparison with currents is built here. GMT does not own currents or minimizing-current regularity. |
| [DifferentialGeometry0–2,5,8–9,12](../DifferentialGeometry/README.md) | Generic alternating form bundles, exterior derivative/pullback, orientation, outward-first integration/Stokes/corners, smooth simplices, real smooth-chain comparison and induced metrics/densities. Use its actual form and simplex carriers. |
| [CalibratedGeometry C1/C2](../CalibratedGeometry/README.md) | Comass; the **single integral finite smooth-chain complex** on DG8.3's `SmoothSimplex →₀ ℤ`, integral smooth-to-singular comparison, and finite oriented relative fundamental chains from GT's smooth triangulation. G2–G3 build their evaluation into currents, not another integral smooth complex. |
| [AlgebraicTopology2–4/6](../AlgebraicTopology/README.md) | Native singular homology with integral coefficients, subdivision/excision/relative sequences, orientation local systems and manifold fundamental classes. No current homology is assumed. |
| [DGFloer0](../DGFloer/README.md) | Normalized cubical chains, products, simplicial comparison and coherent topological corner fundamental chains. The smooth/Lipschitz evaluation adapter and rank-drop theorem are constructed here. |
| [GeometricTopology Layer 1 and Layer 11.3](../GeometricTopology/README.md) | Native-compatible embedded normal bundles/tubes, collars and actual ordered locally finite/relative smooth triangulations. These do not supply current compactness. |
| [MorseTheory M3](../MorseTheory/README.md) | Its early smooth proper bounded-below exhaustion from compact exhaustion and a smooth partition of unity, before Morse approximation. G2 proves the integral sublevel/tail comparisons; no Morse differential or Bott theorem is used. |
| [TopologicalKTheory T1.5](../TopologicalKTheory/README.md) | The finite coordinate real Grassmannian/submodule carrier used for the auxiliary tangent-plane bundle; GC constructs its intrinsic fibre comparison and proves compactness; no bundle classification or Bott theorem is needed. |
| [RiemannianGeometry R5](../RiemannianGeometry/README.md) | Earlier immersion geometry B/S/H, Gauss/Codazzi/Ricci and first volume variation; R5a.1's density-volume theorem and R5b's general smooth normal Hessian/Jacobi/stability and Dirichlet API. |
| [CalibratedGeometry C3](../CalibratedGeometry/README.md) | C3's calibration-minimum/stability consequence and oriented-chain comparison, consuming R5a.1's orientation-free C² relative-volume theorem. C6 retains its specialized Lagrangian Hessian. |
| [PDE scalar Sobolev/trace, harmonic theory, ABP and non-divergence estimates](../PDE/README.md) | Lane A Sobolev/trace and Hölder carriers; B.8–10 interpolation and Mihlin–Hörmander/CZ bounds; C.12–13 harmonic comparison and the single generic strong-solution ABP/contact engine with GMT's area input; D16–19 variational/represented operators; the **non-divergence Calderón–Zygmund** and **non-divergence Schauder/classical Dirichlet** families (E26, §5.7, and E25, §5.6). G6 constructs the additional Hessian-intersection/common-fixed-point and nonlinear graph upgrade. Divergence-form estimates are not substituted for those non-divergence families. |
| [RiemannianGeometry R5b](../RiemannianGeometry/README.md) | R5b's normal second variation, hypersurface Jacobi operator and full-scalar stability, its Dirichlet realization of the normal Jacobi operator on W¹,²₀ through Tau Ceti's coercive-form solution operator, its boundary H² estimate and its Dirichlet-domain identification. Use that finite-chart Riemannian metric/normal-bundle specialization, not another generic spectral or Jacobi construction. A compact-boundaryless PDO theorem is not a Dirichlet boundary theorem. All geometric excess/height/iteration and nonlinear minimizing-graph constructions remain targets here. |

[CalibratedGeometry C2](../CalibratedGeometry/README.md#layer-2-calibrated-immersions-and-integral-smooth-chains-c2)
supplies the integral smooth-to-singular quasi-isomorphism: integer generator
maps and both face-compatible chain homotopies from DG8.3's simplex-level
smoothing data, with coefficient-change agreement to DG's real-only operators.
GC constructs the evaluation/current and Lipschitz comparisons on that same
integral smooth complex.

[RiemannianGeometry R5a.1](../RiemannianGeometry/README.md)
supplies the C² relative-volume theorem through native orientation-free densities,
including finite relative volume for variations fixed outside a compact interior
set on a noncompact source. R5a.2 supplies first variation; R5b supplies the
normal Hessian/Jacobi/full-scalar stability and normal-Dirichlet comparison used
in G6. Calib C3 consumes the same R5a.1 volume lemma. G1–G5 and ordinary current
homology use none of the general second-variation/Dirichlet results.

## Native floor and design direction

Consume Mathlib's LF test functions, distributions, continuous alternating maps,
flat `extDeriv`/`extDerivWithin` and their C² square-zero and pullback theorems;
normalized Hausdorff measure, `LinearMap.normDet` and its linear-image/Gram formulas;
Rademacher's theorem, Jacobian change of variables, signed/vector measures and
variation, Riesz–Markov–Kakutani, Radon–Nikodym, Bochner integration and native
homological complexes/singular homology. A distribution testing scalar functions,
a tangent distribution in Frobenius theory, a vector measure or an exterior form
is not an integral-current carrier.

Consume Tau Ceti's orientation-free
[`TauCeti.riemannianVolume`](https://github.com/TauCetiProject/TauCeti/blob/a91d3aafa8cd3e6bc33dfde0d7677ed0f1625039/TauCeti/Geometry/Manifold/Riemannian/VolumeDensity/Volume.lean),
chart Gram-density/overlap/isometry laws and local finiteness; and its native
covariant-derivative curvature/Ricci/full-scalar contractions, specialized to
the Levi-Civita connection for the geometric formulas. The volume construction
uses a continuous RiemannianBundle, Borel structure, C¹ manifold and Lindelöfness;
it does not require orientation. Compare hypersurface measure and smooth integration
with this same volume, without defining another Riemannian measure.

Consume Tau Ceti's Euclidean chart model of currents on an open Ω of a
finite-dimensional real normed space: the exterior derivative of test forms
`TestFunction.extDerivCLM`, with `TestFunction.extDerivCLM_extDerivCLM`
(`TauCeti/Analysis/Distribution/TestFunction/ExtDeriv.lean`), so that the boundary
of a current T is `T∘d`; the extended mass `Distribution.mass`, the local mass
`Distribution.localMass`, locally finite mass `Distribution.HasLocallyFiniteMass`
and the unit mass of a degree-zero point current `Distribution.mass_apply_finZero`
(`TauCeti/Analysis/Distribution/Mass/Basic.lean`); and the mass measure of G1. Its
pointwise norm on forms is the operator norm, which is the comass when Ω lies in an
inner-product space. G1 builds the manifold carrier and compares it with this model
in charts.

Follow [Mathlib's area-formula design #39120](https://github.com/leanprover-community/mathlib4/pull/39120)
and [the Hausdorff/(co)area discussion](https://leanprover.zulipchat.com/#narrow/stream/287929-mathlib4/topic/Hausdorff%20measure%2C%20spherical%20measure%2C%20and%20%28co%29area%20formula),
with Mathlib's normalized Hausdorff measure `MeasureTheory.Measure.euclideanHausdorffMeasure`
(`Mathlib/Geometry/Euclidean/Volume/Measure.lean`).
Use Tau Ceti's `TauCeti.CountablyRectifiable` and its closure API
(`TauCeti/Geometry/MeasureTheory/Rectifiable/Basic.lean`) for GMT's underlying predicate. Tau Ceti's area formula with
multiplicity for Lipschitz maps between finite-dimensional real inner product spaces,
with no rank hypothesis on the derivative, is
`LipschitzWith.lintegral_normDet_fderiv_mul_eq_lintegral_tsum`
(`TauCeti/MeasureTheory/Function/AreaFormula/Multiplicity.lean`). Implement the required
generality in Tau Ceti following those shapes; no target waits for an upstream merge.

## G1. Test forms, currents and mass

Define `TestForm k M` as K5a's compactly supported smooth real bundle tests
`BundleTest(V_k* ⊗ D)`, transported through the canonical smooth fibre isomorphism
`c_k : V_k* ⊗ D ≃ A_k`. Its pointwise formula is bidual evaluation followed by
`D* ⊗ D → ℝ`; prove it and its inverse commute with every chart and frame change.
Use the same construction on each open subset. Prove that postcomposition with
`c_k` and its inverse gives mutually inverse real continuous-linear test maps,
preserves the exact support and each permitted extension by zero, and commutes
with restriction and locally finite gluing. On every fixed compact support,
compare the derivative seminorms in both directions using smoothness of `c_k`
and bounded derivatives of it and its inverse on finitely many charts. Thus the
transported topology is exactly the supplier's LF topology, independent of atlas,
frame, auxiliary connection and partition of unity; do not define a second generic
LF topology or repeat its general foundation.

Pin the native chart map: a smooth local frame sends a native
`TestFunction Ω F ⊤` to the corresponding compactly supported section by
extension by zero, with precisely that pointwise formula and support. In a
Euclidean open chart with the standard form frame, prove `TestForm` is
real topologically linearly equivalent to
`TestFunction Ω (E [⋀^Fin k]→L[ℝ] ℝ) ⊤`; both maps preserve evaluation,
fixed-compact supports and their derivative seminorms. Use K5a's final locally
convex universal property to prove continuity of these maps and their inverse,
rather than the raw final topology of topological spaces. Prove the induced
compact-convergence dual equivalence with real `BundleDistribution(V_k)`;
G4's weak test-evaluation convergence remains a distinct topology.

G1 owns continuous exterior derivative and smooth multiplication on these same
form tests, consuming DG's form operations and K5a's chart seminorm estimates;
prove the actual pointwise, chart and restriction equations. Form pullbacks
retain their actual regularity and support hypotheses. All these constructions
are real and precede ComplexComparisonPartII C5.4's downstream real/complex current comparison; neither
that comparison nor K5a's later distribution-operator/Hodge theory is an input.

Define real currents as continuous real-linear functionals on these tests.
Develop evaluation/extensionality, zero/addition/scalars, restriction to open sets,
locality, gluing on locally finite covers, support and its closedness, and
diffeomorphism transport; orientation signs are specified for integration currents. Define boundary by dual
exterior derivative, prove linearity/locality/support and `∂²=0`, and use zero boundary
in degree zero. Extend the graded current complex by zero in negative degrees
when stating boundary/slicing identities at the degree-zero endpoint. A zero-current has augmentation only when the support/finite-mass
hypotheses allow evaluation against a cutoff equal to one near its support; prove
independence of cutoff. No constant noncompact test function is inserted into its
domain without that extension.

Define extended mass as the supremum of absolute evaluations on tests with pointwise
comass≤1. Define local finite mass by uniform order-zero bounds on tests supported
in each compact subset. Prove equivalent variational characterizations and
restriction/localization. **For locally finite-mass currents** construct the unique
locally finite Radon mass measure ‖T‖ with minimal evaluation domination. Its measure
on an open set is the corresponding local supremum, and its total mass is M(T).
An arbitrary higher-order current need not have such a Radon representation.
On a Euclidean open Ω the mass measure is Tau Ceti's `Distribution.massMeasure`
(`TauCeti/Analysis/Distribution/Mass/Measure.lean`), with its values on open sets
`Distribution.massMeasure_preimage_coe`, total mass `Distribution.massMeasure_univ`,
domination `Distribution.enorm_apply_le_lintegral_massMeasure`, and minimality and
uniqueness among outer regular measures `Distribution.massMeasure_le_of_enorm_apply_le`
and `Distribution.eq_massMeasure_of_preimage_coe`; it lives on Ω and need not be
locally finite at the frontier of Ω in the ambient space.

Prove the local measure-valued representation in the **native normed dual of
the comass-form fibre**. Its dual norm is the k-vector mass norm. Identify its
underlying vector space with native exteriorPower, prove finite-dimensional
comparison with its coefficient Hilbert norm, and equality on simple vectors;
do not install a competing global norm on native forms or equate these two
vector norms. Use the dual-comass norm for vector-measure variation and a.e.
unit polar density. Coordinate trivializations need not be isometric: construct
the metric-dependent density/transition comparison and the intrinsic mass measure.
Native globally finite-valued vector measures apply to finite-mass restrictions;
local finite mass uses compatible relatively compact restrictions, not an
infinite-valued Banach-space vector measure on the entire manifold. Build the extension to compactly supported continuous
forms, Borel restrictions and locally bounded Borel weights, preserving evaluation,
locality and the mass bounds. A Borel restriction of a finite-mass current is again
a finite-mass current; its boundary need not have locally finite mass. Define `LocallyNormalCurrent` by local finite mass of both T and ∂T,
`NormalCurrent` by the two global finite masses, and the compactly supported
normal subgroup separately. No compact support is implicit in the first two names. For k≥1 smooth weights satisfy
`∂(fT)=f∂T−T⌞df`, with `T⌞df(ω)=T(df∧ω)`; the degree-zero identity uses
zero boundary and zero negative-degree contraction.

Include positivity/finiteness conversion lemmas, mass zero iff current zero,
triangle/integer-scaling inequalities and scalar homogeneity for real currents,
support and null-set restrictions, compact-support finite-mass consequences,
weak lower semicontinuity and smooth submanifold comparisons. Forms/currents above
ambient dimension vanish; degree-zero forms and currents have explicit evaluations.
Do not infer finite global mass from local finiteness or stationarity. The mass of a
metric current is G3b's, that of a polyhedral or flat chain with coefficients G4d's, and
the mass modulo p of a flat chain modulo p G4e's.

Own the real constancy theorem: on a connected oriented open m-manifold,
a real m-current with zero boundary is a constant real multiple of its
oriented integration current. Include distributional currents, localization,
orientation reversal, the degree-zero case, and restriction/naturality.
On a connected open subset of an oriented real vector space of dimension m ≥ 1 it is
Tau Ceti's `Orientation.existsUnique_eq_smul_integrationCurrent_of_comp_extDerivCLM_eq_zero`,
with its local form `Orientation.existsUnique_comp_monoCLM_eq_smul_integrationCurrent`
and its degree-zero case `Orientation.existsUnique_eq_smul_integrationCurrent_of_finrank_eq_zero`
(`TauCeti/Analysis/Distribution/Constancy/Current.lean`), with no order-zero or
finite-mass hypothesis. Prove the manifold theorem from it through the chart
comparison of test forms above, then glue the constants along connected overlaps.
G1 supplies the constancy criterion behind it in Tau Ceti's form, not rebuilt here:
a Banach-valued distribution on a connected open subset of a finite-dimensional real
normed space whose directional derivatives all vanish is integration against a unique
constant, for any additive Haar measure
(`Distribution.existsUnique_eq_ofFun_const_of_forall_lineDerivOp_eq_zero`), with its
version for functionals on finite-dimensional vector-valued tests
(`TestFunction.existsUnique_eq_integralAgainstBilinCLM_of_forall_lineDeriv_eq_zero`,
both in `TauCeti/Analysis/Distribution/Constancy/Basic.lean`) and its local-to-global
step `Distribution.existsUnique_eq_ofFun_const_of_locally`
(`TauCeti/Analysis/Distribution/LocalConstancy.lean`).

## G2. Integer rectifiability, integration, pushforward and slicing

An integer-rectifiable current is represented by a countably k-rectifiable set,
a measurable oriented unit simple approximate-tangent k-vector, and locally
integrable integer multiplicity. Use GMT G2's approximate tangent plane and Hᵏ;
prove the manifold/chart comparison and representation independence under null
changes, changes of parametrization and simultaneous orientation/multiplicity
reversal. Prove its mass is absolute multiplicity times Hᵏ and supply the
rectifiable density, restriction, sum and orientation APIs. The unweighted set,
its parameterized cover and the resulting current are distinct objects.

Define a locally integral current by integer rectifiability of T and ∂T with the
local mass bounds. Construct their ℤ-linear subgroups of real currents. The boundary-rectifiability equivalence for integer-rectifiable normal
currents is a later G4b theorem; G2 does not use it. Distinguish
`IntegralCurrent` with finite global mass and boundary mass,
`LocallyIntegralCurrent`, and `CompactlySupportedIntegralCurrent`; the latter is
the chain group in G3. Prove the inclusions, boundary preservation and degree-zero
integer-atomic representation. Compactly supported finite-mass integral 0-currents
are finite integer sums of point masses; their augmentation is the sum of those
integers. Noncompact locally integral 0-currents need only be locally finite.
On a Euclidean open Ω the integer-rectifiable, locally integral, integral and compactly
supported integral currents are Tau Ceti's `Distribution.IsIntegerRectifiable`
(`TauCeti/Analysis/Distribution/Rectifiable/IntegerRectifiable.lean`),
`Distribution.IsLocallyIntegral`, `Distribution.IsIntegralCurrent` and
`Distribution.IsCompactlySupportedIntegralCurrent`, with their subgroups and the boundary
preservation of the last three (`TauCeti/Analysis/Distribution/Rectifiable/Integral/Basic.lean`).
Ambrosio–Kirchheim's integral currents on a complete metric space are G3c's, a carrier
of their own, and integral currents modulo p are G4f's.

Prove integral constancy with integer coefficient. In particular, a locally
integral k-current supported in a connected oriented embedded k-submanifold,
closed in an open U and with ∂T=0 in U, is a single constant integer multiple
of that submanifold's integration current in U. Prove the local and global
intrinsic/supported comparisons. The orientation-coefficient
extension is constructed in G3.

Construct the current of a compact oriented smooth source P, including boundary and
corners, by integration. Prove
`∂[[P]]=Σ_faces [[face]]` with outward-first orientation, multiplicity and shared
corner cancellation; identify its mass measure with native Riemannian volume for an
isometric embedding. For immersions distinguish parameterized volume from the mass
of the pushed current when sheets cancel. Evaluate Calib C2's integral smooth chains
on DG's same `SmoothSimplex` carrier as currents. Prove generator, boundary,
coefficient-change, orientation, subdivision and smooth-map naturality formulas and
agreement of integration with DG. This is a map from C2's existing complex, not
another integral smooth-chain definition.

First construct products with a finite-dimensional smooth integration factor
(and smooth weights) for arbitrary real currents, by parameterized test-form
pairing and integration. Include compact oriented factors with boundary/corners
and locally finite versions with the exact proper-support bounds. In particular,
construct `[[a,b]]×T` for real T and prove the boundary/homotopy formulas as
identities of currents. For locally normal T prove local mass/boundary bounds;
for finite normal T prove
`M([[a,b]]×T)≤|b−a|M(T)` and
`M(∂([[a,b]]×T))≤2M(T)+|b−a|M(∂T)`, with oriented endpoint cancellation when a=b.
These real/normal products precede their use in Lipschitz approximation and
real mollification; they are not restricted to integer-rectifiable currents.

Construct oriented simplex/cube/interval currents and general products of integral
currents on the same real carrier. Prove the integral subgroups are closed under
the smooth-factor product, and supply product mass bounds, associativity, the
point unit, swap sign `(−1)^(kl)`, boundary Leibniz and pushforward compatibility.

Construct smooth pushforward by test-form pullback, with cutoffs and properness on
support when required; prove cutoff independence, identity/composition, evaluation,
support, boundary and mass formulas. Extend pushforward to locally Lipschitz maps
on the support for normal currents by locally compatible smooth chart
approximation, proving cutoff/overlap independence, locality, composition,
boundary naturality and compatibility with the smooth definition. For integral
currents prove agreement with the direct rectifiable tangential construction. Characterize the extension by smooth
approximating maps converging uniformly on a neighborhood of the support of a
fixed **compactly supported** normal/integral T, with uniform Lipschitz bounds
there and a common compact image: their pushforwards converge weakly.
For this controlled compact region construct decompositions
`f_j#T−f#T=R_j+∂S_j` with `M(R_j)+M(S_j)→0` and the corresponding support
and mass/boundary bounds; G4a later identifies this as flat convergence.
For currents without compact support, including finite-mass normal currents,
require uniform properness of the approximating maps on the relevant support,
so target-compact preimages remain in a common source compact set, together
with uniform local Lipschitz bounds; this gives the target-local statement.
Under the preceding uniform properness on support, finite global mass and
boundary mass, and a uniform global Lipschitz bound, locally uniform convergence
of the maps gives global decompositions
`f_j#T−f#T=R_j+∂S_j` with `M(R_j)+M(S_j)→0`. Prove this by cutting T off
on a compact region, applying the compact homotopy comparison there, and
bounding the two pushforwards of the remaining tail by its mass. For normal
currents use smooth cutoffs; for integral currents choose almost-everywhere
integral sublevel restrictions of a smooth proper exhaustion, using G2 slicing,
so R_j and S_j remain integral. Use G2's local slicing on these compact sublevels:
the smooth exhaustion is locally Lipschitz and need not be globally Lipschitz
on an incomplete manifold. Consume [MorseTheory M3](../MorseTheory/README.md)'s
early smooth proper bounded-below exhaustion, before its Morse approximation;
prove the required sublevel restriction and tail-mass comparisons here.
Finite mass alone does not remove the properness needed for boundary naturality
on an incomplete source manifold. Quantitative bounds in terms of the uniform
map distance are separate: prove them for
Euclidean/chart targets, or under explicit geometric control: let r_conv>0 be a
uniform convexity-radius bound and require the r_conv/2-tube of the images to
lie in a neighborhood with sectional curvature at most κ. Require map distance
at most `½ min(r_conv,π/√κ⁺)`, with the second term interpreted as ∞ when κ≤0.
The chosen short geodesics stay in this tube. Prove the resulting uniform
differential bound for their interpolation, with this fixed comparison margin,
and include it in the estimate's constant. Do not assert a target-independent
small-distance homotopy estimate on arbitrary Riemannian manifolds.
Local Lipschitz control alone does not bound magnification of a small mass tail. Prove
independence of the approximation using the small homotopy fillings and their
estimates; existence of the local smooth approximation is part of the construction.
A merely Lipschitz pullback is not assumed
to be a smooth test form. Compact support needs no global properness; locally finite
currents require properness on support and local bounds. Prove

`M(f#T) ≤ ∫ J_k(D^Tan f) d‖T‖ ≤ Lip(f)^k M(T)`

in the respective rectifiable/global-Lipschitz regimes, with local versions and
integer cancellation. Own `integralCurrentPushforward_eq_zero_of_tangentialRank_lt`:
rank less than k at ‖T‖-a.e. approximate tangent point implies `f#T=0`.
Derive factorization through a lower-dimensional smooth/Lipschitz manifold and
include zero-dimensional edge cases. This does not kill the corresponding raw
singular chain. Maps with different properness/regularity assumptions carry those
assumptions in their theorem statements.

The parameterized interval has
`∂[[a,b]]=δ_b−δ_a`, also for a>b and a=b. An interval-first Lipschitz homotopy
H induces the actual homotopy current for normal T (and its integral restriction), with
`∂H#([0,1]×T)+H#([0,1]×∂T)=H_1#T−H_0#T`.
Compact-support or proper-support bounds must make every term defined.

Own weighted coarea on rectifiable sets before defining slices. For a Borel
countably k-rectifiable S with locally finite Hᵏ, Lipschitz u on an ambient neighborhood of S with values in ℝʳ, 0≤r≤k,
and nonnegative measurable weight h, prove

`∫_S h J_r^S u dHᵏ = ∫_(ℝʳ) (∫_(S∩u⁻¹(y)) h dH^(k−r)) dy`.

Construct the measurable tangential Jacobian and prove a.e. fibre
(k−r)-rectifiability and `Tan_(k−r)(S∩u⁻¹(y),x)=Tan_k(S,x)∩ker D^S u(x)`
at the full-rank points, with the critical part null for a.e. fibre. Include
r=0, rank-deficient, weighted/local, change-of-parameter and manifold/chart
versions. Derive this theorem from GMT's Euclidean area/coarea and tangential
differentiation by countable rectifiable parametrizations and null-set control;
GMT's tangential area formula alone is not this coarea theorem.

For a locally normal k-current T and scalar locally Lipschitz u fix

`⟨T,u,t⟩=∂(T⌞{u<t})−(∂T)⌞{u<t}`.

Prove a.e. existence and measurability, integrality for locally integral T,
the support-in-level-set
statement, local/integrated mass bounds, boundary law
`∂⟨T,u,t⟩=−⟨∂T,u,t⟩`, ordered iterated slicing and permutation signs,
restriction and pushforward/change-of-variables comparisons. Pin the order
recursively by `⟨T,(u₁,…,u_r),y⟩=⟨⟨T,u₁,y₁⟩,(u₂,…,u_r),(y₂,…)⟩`,
with the r=0 slice T. Thus the wedge order is du₁∧…∧du_r; simultaneous
permutation of coordinates and parameters contributes sign(π), and boundary
commutation has sign `(−1)^r`. For k≥1 and a global
Lipschitz constant C prove `∫ M(⟨T,u,t⟩) dt ≤ C M(T)`, with its local weighted
version; ordered r-fold slicing has the corresponding product/Jacobian bound
for r≤k, and negative degrees are zero. Prove
`⟨f#T,u,t⟩=f#⟨T,u∘f,t⟩` a.e. under the exact proper-support hypotheses.
Construct sublevel
restrictions with integral boundary for a.e. parameter, using this rectifiable coarea theorem and GMT's
perimeter theory; do not assert it for every Borel restriction. Own submanifold intersection/pullback on the **given** finite smooth-chain
domain for which every face is transverse to a specified smooth cooriented
submanifold and intersection supports are compact. Fix the normal-first
fiber-product orientation and prove boundary signs, change of coorientation,
presentation independence and comparison to slicing. In normal coordinates,
face transversality gives continuous slice evaluation near the prescribed
regular level; prove the a.e. slice descends to that level and is independent
of the presenting chain. Give naturality and homotopy comparison when the
supplied homotopy has those facewise transversality/support hypotheses.
GC does not choose a Morse-specific transverse subcomplex or prove its moving
lemma; a Morse/Floer consumer must construct it outside this roadmap. A.e. slices alone do not
define an intersection with every fixed unstable manifold. The noncooriented version is constructed among G3's coefficient applications.

## G3. Ordinary integral-current homology and chain comparisons

Form `ChainComplex (ModuleCat ℤ) ℕ` from compactly supported integral currents.
Use pairs `(X,A)` with `A⊆X⊆M`, where X and A are closed subsets with specified
locally Lipschitz neighborhood-deformation-retract data in the ambient manifold.
For each subset S the data consist of an open U containing S, a locally Lipschitz
retraction U→S and a locally Lipschitz homotopy from its inclusion/composite to
id_U, fixed on S. Include smooth closed embedded submanifolds, compact smooth
domains and the pairs `(D,∂D)` using GT's collar data. Prove the controlled local
contractions needed for both X and A.

Define `I^c_*(X)` as the subgroup of ambient integral currents supported in X,
and the relative complex as `I^c_*(X)/I^c_*(A)`. Prove boundary/inclusion properties,
quotient maps, long exact sequences and connecting signs. For smooth embedded
subsets prove the intrinsic versus supported integral-current equivalence;
no intrinsic classical test-form theory on a nonsmooth retract is assumed.
On a Euclidean open Ω the complexes `I^c_*(X)` and `I^c_*(X)/I^c_*(A)` are Tau Ceti's
`Distribution.compactlySupportedIntegralCurrentChainComplex` and
`Distribution.relativeCompactlySupportedIntegralCurrentChainComplex`
(`TauCeti/Analysis/Distribution/Rectifiable/ChainComplex.lean`).
Naturality uses ambient locally Lipschitz maps on neighborhoods sending X to X′
and A to A′, with the relevant compact/proper support hypotheses.

Own `integralCurrentHomologySingularIso` with **integral** coefficients on M and
these pairs. On M and the open pairs in DG8.3, consume Calib C2's integral
smooth-to-singular quasi-isomorphism
with its actual integer generator maps and face-compatible smoothing/chain
homotopies; their real coefficient changes agree with DG8.3's operators. GC constructs the smooth-chain-to-current
comparison and proves it induces isomorphisms in that smooth/open-pair scope,
using local chart contractions/cone fillings, subdivision, G4a deformation/
approximation and relative gluing. For the closed retract pairs (X,A), use the
Lipschitz subcomplex below; do not assume smooth simplices recover the homology
of a nonsmooth closed retract. The Lipschitz singular
complex used in this proof is G3a's Lipschitz chain complex (below) of M with its
induced distance, or of X with the restricted distance; build its evaluation
into currents here; GC proves that G3a's inclusion into singular chains is an integral
quasi-isomorphism by local contractions/subdivision and compatibility with
C2's integer smooth comparison. Do not redefine the already-owned integral smooth-to-singular
comparison. Prove compact smooth simplices are locally/globally Lipschitz on their
compact source in the relevant charts and retain all boundary orientations.

Prove fundamental-class, augmentation and relative-boundary normalization;
naturality for locally Lipschitz maps, independence of chosen charts/triangulations,
and compatibility with Calib C2's smooth singular comparison. Continuous-map
functoriality of homology is transported through singular homology, not defined by
an unsupported continuous current pushforward. A locally finite current complex
has a different support convention and is not identified with ordinary homology.
No comparison on arbitrary metric spaces is assumed: the necessary local Lipschitz
contraction/deformation facts must be proved for every space to which it is applied.

For Bott orientation coefficients extend this same test-form/current construction
by an AT2.6 local system L, a functor from the fundamental
groupoid to **free ℤ-modules of rank one**, each isomorphic to ℤ. Restrict
this ambient local system to the pairs (X,A) used above. GC constructs its locally constant ±1-transition
cocycle after local generators are chosen, proves the gauge/cocycle independence,
and compares it with the corresponding orientation-cover/line construction.
Construct its signed real line bundle and dual test forms on DG's bundle carrier, by signed local descent using AT's local-system
transport and native bundle gluing. Local exterior derivative glues because
the transition signs are locally constant; prove its flat square-zero,
boundary, lattice/integrality, mass, restriction and compact-support APIs from
the same local current theory. Construct external products with coefficients
in the external tensor product of two such integral lines, interval homotopies
with the pulled-back line, and slicing/restriction with their coefficient and
Koszul signs; prove them by local trivializations and integral signed descent. Compare its integral homology to AT's singular homology
with L and prove pullback/transport, coefficient-compatible pushforward and
orientation-normalization laws. Construct the L-twisted Lipschitz subcomplex of AT2.6's twisted singular
chains: a simplex σ carries its coefficient in L_(σ(e₀)), with the first-face
transport along σ's edge e₀→e₁ and the other face maps exactly as in AT2.6.
Build its boundary, degeneracies, subdivision, relative and coefficient-transport
APIs by restricting AT3's local-coefficient subdivision/prism operators. Map a
Lipschitz simplex with its coefficient to the twisted current by transporting
that coefficient over the contractible simplex; prove independence of its
local trivializations and compatibility with every transported face.
Prove both the inclusion into twisted singular chains and the evaluation into
twisted currents are integral quasi-isomorphisms. Use local trivialization on
contractible charts, the **ordinary G3 comparison already proved above**, and
local contractions/subdivision with local-coefficient relative gluing. Include
the supported relative-pair versions. This constructs the twisted chain route;
it is not inferred merely from the existence of an untwisted chain map.

The nonorientable supported-submanifold constancy
and noncooriented transverse-chain intersection theorems belong here, after the
coefficient construction. For a connected embedded k-submanifold Σ closed in an
open U, an L-twisted locally integral k-current supported in Σ with ∂T=0 in U
is an integer multiple of the canonical twisted fundamental current after an
identification `L|Σ≅o(TΣ)`; if no such identification exists it is zero. Pin the
normal-first determinant comparison
`o(TM)|Σ≅o(NΣ)⊗o(TΣ)` and the resulting identification
`o(TΣ)≅o(TM)|Σ⊗o(NΣ)`. These are ungraded integral orientation lines: tensor
symmetry has no Koszul sign, and the normal-line self-pairing contracts
`e⊗e↦1` for either local orientation generator e. Recover the displayed tangent
line by this pairing on the two normal factors. Changing the chosen
identification `L|Σ≅o(TΣ)` by −1 negates its fundamental current. Keep these
line symmetries distinct from chain-degree Koszul signs.
Prove the same boundary/slicing/transport identities
for the noncooriented intersection construction. Do not assert a nonzero untwisted top
current with zero boundary in a connected nonorientable sheet.
Do not average over the orientation double cover or divide by 2; describe any
cover comparison through the actual signed descent/coinvariant construction
and prove it integrally. The trivial system recovers the ordinary carrier.
This is the coefficient specialization of one current theory, not another
geometric-chain model. Arbitrary nonisometric higher-rank coefficients are
not assumed. A Bott consumer must construct the identification of its negative-determinant
system with this supplied orientation coefficient; that consumer extension is
outside this roadmap.

Give the cubical adapter on the subcomplex of DGF0's normalized chains generated by locally Lipschitz
cubes, with all faces/degeneracies and products in that subcomplex.
Prove compatibility with its cubical/simplicial homotopy comparison and with the
corner fundamental chains. Coordinate-degenerate cubes vanish, but the rank-drop
relation is established through G2 and the current map, not inserted into normalized
cubical singular homology without proof. A merely topological corner compactification
has no evaluation current until the application proves the required regularity.

The current comparison is independent of Morse differential/unstable-cell evaluation.
Check integer point/interval/circle/disk/sphere and relative fundamental classes,
and the ℤ/2 torsion class of RP². A comparison only to real homology would fail this
last check: allowing arbitrary real fillings is not integral-current homology.

### G3a. Lipschitz chains in metric spaces, mass and filling volume

Here `Y` is an arbitrary metric space with its Borel σ-algebra; an extended metric
space is allowed, which covers a disconnected manifold with its induced extended
distance (a Lipschitz simplex lies in one component). Hᵈ is the normalized
`euclideanHausdorffMeasure` fixed above, on Y.

**Lipschitz chains.** A singular d-simplex of Y in native `singularChainComplexFunctor`
is a continuous map from `SimplexCategory.toTop.obj ⦋d⦌`, whose points are the weight
vectors of `StdSimplex ℝ (Fin (d+1))`. Call it Lipschitz when it is Lipschitz for the
distance of a norm on `Fin (d+1) → ℝ` transported along the weight embedding; all norms
give the same simplices, and constants below use the Euclidean norm, so Δᵈ is the
Euclidean simplex in its affine hyperplane. Define the group `C^Lip_d(Y)` of Lipschitz
d-chains, the subgroup of integral singular d-chains spanned by Lipschitz simplices (free
on them), and the Lipschitz chain complex `C^Lip_•(Y)`, a subcomplex in
`ChainComplex (ModuleCat ℤ) ℕ`, with the singular boundary `∂σ=Σᵢ(−1)ⁱ σ∘δᵢ`; the face maps `SimplexCategory.toTop.map (δ i)` are affine,
so faces of Lipschitz simplices are Lipschitz. Prove the inclusion chain map into
singular chains, the unique expression `α=Σₖ cₖσₖ` with nonzero integers and distinct
simplices, the compact support `supp α=⋃ₖ σₖ(Δᵈ)`, and pushforward `f_#` along Lipschitz
`f : Y → Y′`, functorial and commuting with ∂ and with the inclusion
(Riedweg–Schäppi, §2.2, Definition 2.4, pp. 4–5; Leuzinger–Young, §2.4, p. 15). On a
smooth Riemannian manifold with its induced distance, and on G3's closed retracts with
the restricted distance, this complex is the Lipschitz subcomplex of G3: one carrier,
not a second one.

**Volume and mass.** For a Lipschitz d-simplex σ define its volume
`vol(σ) = ∫⁻ y, #σ⁻¹(y) dHᵈ(y)`, the Hᵈ-measure of the image counted with
multiplicity in ℕ∪{∞}. For `α=Σₖ cₖσₖ` as above define its mass
`mass(α) = Σₖ |cₖ| vol(σₖ)`, the weighted integral
`∫_α φ = Σₖ |cₖ| ∫ φ(y) #σₖ⁻¹(y) dHᵈ(y)` for bounded Borel φ, and
`mass_Z(α) = ∫_α 1_Z` for Borel Z (Leuzinger–Young, §2.4, pp. 15–16, define
these on manifolds and simplicial complexes through the Jacobian; on a manifold the two
agree by the area formula below). The value depends
only on the map σ, not on an affine model of Δᵈ, and two distinct simplices with the
same image are distinct generators. Prove the Lipschitz bound for volume: for
L-Lipschitz `f : Y → Y′`, `vol(f∘σ) ≤ Lᵈ vol(σ)`. Route: take the closed simplices B
of the n-th barycentric subdivision of Δᵈ, the images of the simplices of Tau Ceti's
`TauCeti.AffineChain.subdivision` iterated n times on the identity simplex. Prove that
they cover Δᵈ, that each lies in a simplex of the previous subdivision, and that a point
off their (d−1)-dimensional faces lies in exactly one of them; their diameters tend to
zero, since their vertices are at distance at most `(d/(d+1))ⁿ` in the sup metric of
the weights (`TauCeti.AffineChain.dist_weights_le_of_mem_support_subdivision_iterate`).
So `Σ_B 1_σ(B)` increases with n to the multiplicity function off the image of these
faces, which is Hᵈ-null as a countable union of Lipschitz images of (d−1)-simplices;
hence `vol(σ) = lim Σ_B Hᵈ(σ(B))` by monotone convergence, the same holds for `f∘σ`,
and native `LipschitzWith.hausdorffMeasure_image_le`, rescaled to Hᵈ, bounds each term
for `f∘σ` by Lᵈ times the term for σ. Derive `vol(σ) ≤ Lip(σ)ᵈ Hᵈ(Δᵈ) < ∞`
(the identity simplex of Δᵈ has multiplicity one), `mass(0) = 0`,
`mass(nα) = |n| mass(α)`, the triangle inequality,
`mass(f_#α) ≤ Lᵈ mass(α)` (composites of distinct simplices may
coincide, then the triangle inequality applies) and `∫_α φ ≤ sup|φ| · mass(α)`.

Prove the Riemannian area formula: for Y a smooth Riemannian manifold with its induced
distance, `vol(σ) = ∫_Δᵈ √det(Dσₓ* Dσₓ) dx`, with Dσₓ the a.e. derivative
(native `LipschitzWith.ae_differentiableAt` in charts) from the tangent space
`{Σᵢtᵢ=0}` of Δᵈ to `T_σ(x)M` and dx Lebesgue measure on the affine hyperplane; this is
the formula Leuzinger–Young use as the definition (§2.4, p. 16). Route: GMT G2's area
formula with multiplicity in charts and G2's chart comparisons. On a general metric
space the integrand is the Jacobian of the metric differential (Ambrosio–Kirchheim,
§9, item (2), formulas (9.2)–(9.3), stated for Lipschitz maps from ℝᵈ into any metric
space, where the metric differential exists almost everywhere); that metric form is not a
target here, since only the definition by multiplicity is used. For Y = M, the
compactly supported integral current `[α] = Σₖ cₖ σₖ#[[Δᵈ]]` (G2's Lipschitz pushforward
of the oriented simplex current; G3's evaluation of Lipschitz chains) satisfies
`∂[α]=[∂α]` and `M([α]) ≤ mass(α)`, by G2's `M(f#T) ≤ ∫ J_k(D^Tan f) d‖T‖`
and the area formula; the inequality is strict when sheets cancel.

**Filling volume.** For d≥1 and a Lipschitz (d−1)-cycle α define its filling volume
`FV_d(α) = ⨅ {mass(β) | β ∈ C^Lip_d(Y), ∂β=α}` in [0,∞], the
infimum of the empty set being ∞, and for V≥0 the filling volume function
`FV_d(Y, V) = ⨆ {FV_d(α) | ∂α=0, mass(α) ≤ V}`
(Leuzinger–Young, §2.4, p. 16). Leuzinger–Young define this function only for
(d−1)-connected Y; here it is the same supremum without that hypothesis, so it is ∞ as
soon as a cycle of mass at most V does not bound (Checks below). Prove that any filling
bounds it, `FV_d(α) ≤ mass(β)` whenever `∂β=α`; that `FV_d(α) < ∞` exactly when α is a
boundary in `C^Lip_•(Y)`; `FV_d(0) = 0`, subadditivity, `FV_d(f_#α) ≤ Lᵈ FV_d(α)`
for L-Lipschitz f with L > 0 (for L = 0 it can fail in degree one, Checks below),
and monotonicity of `FV_d(Y, V)` in V. On a smooth
Riemannian manifold, and on G3's retracts, a Lipschitz (d−1)-cycle has finite filling
volume iff its singular homology class vanishes, by G3's quasi-isomorphism. Quasi-isometry
invariance of these functions and the filling invariants of groups acting geometrically
are not targets of this roadmap.

Checks:
- Degree zero: Δ⁰ is a point and H⁰ is counting measure, so every Lipschitz 0-simplex
  has volume one and the mass of a 0-chain is the sum of the absolute values of its
  coefficients.
- Normalization: for the inclusion of Δ² in `EuclideanSpace ℝ (Fin 3)`,
  `vol(σ) = √3/2`, the area of the equilateral triangle of side √2; the raw
  `μH[2]` would give `(4/π)(√3/2) = 2√3/π`.
- Multiplicity: the loop σ(s)=(cos 4πs, sin 4πs) in ℝ², parametrized by the second
  barycentric coordinate s of Δ¹, is a cycle of mass 4π, while H¹ of its image is 2π.
  A definition by the measure of the image fails this.
- Mass is not a norm and is not the mass of a current: a constant 1-simplex is a
  nonzero cycle of mass zero. For an affine segment σ in ℝⁿ of length ℓ>0 and
  σ′ = σ∘ρ with ρ(1−s,s)=(1−s²,s²), the chain σ−σ′ is a cycle of mass 2ℓ whose current
  is zero, and its filling volume `FV_2(σ−σ′)` is zero: a prism homotopy inside the
  segment, completed by constant 2-simplices on the constant edges, fills it with
  simplices whose images have zero H².
- In ℝⁿ, writing ⟨y⟩ for the point 0-simplex at y,
  `FV_1(⟨y₁⟩−⟨y₀⟩) = |y₁−y₀|`, attained by the affine segment. For a filling
  `β=Σₖcₖσₖ` let p be the 1-Lipschitz orthogonal projection onto the line through y₀, y₁,
  identified isometrically with ℝ so that y₀<y₁. Since `∂σₖ=⟨σₖ(e₁)⟩−⟨σₖ(e₀)⟩`, every
  t∈(y₀,y₁) has `Σₖcₖ(1_{pσₖ(e₁)>t}−1_{pσₖ(e₀)>t}) = 1`, and p∘σₖ takes the value t at
  least `|1_{pσₖ(e₁)>t}−1_{pσₖ(e₀)>t}|` times. Integrating over t gives
  `Σₖ|cₖ| vol(p∘σₖ) ≥ |y₁−y₀|`, and the left side is at most
  `mass(β)` by the Lipschitz bound for volume.
- Degree one, on any nonempty Y: a point 0-cycle ⟨y⟩ has mass 1, while every boundary
  `∂σ=⟨σ(e₁)⟩−⟨σ(e₀)⟩` of a 1-simplex has coefficient sum 0, so ⟨y⟩ does not bound and
  `FV_1(Y, V) = ∞` for V≥1, also for connected Y; for V<1 the zero chain is the only
  0-cycle of mass at most V, so `FV_1(Y, V) = 0`. A constant map f is 0-Lipschitz and
  sends ⟨y⟩ to a point 0-cycle, so `FV_1(f_#⟨y⟩) = ∞` while `0¹·FV_1(⟨y⟩) = 0·∞ = 0` with
  the convention 0·∞ = 0 of [0,∞]: the Lipschitz bound for filling volume needs L > 0.
- Without (d−1)-connectedness: on the unit circle S¹ ⊂ ℝ² with the restricted
  distance, the loop s ↦ (cos 2πs, sin 2πs), parametrized by the second barycentric
  coordinate s of Δ¹, is a 1-cycle of mass 2π whose singular homology class generates
  `H₁(S¹;ℤ) ≅ ℤ`. It is not even a singular boundary, so `FV_2(S¹, V) = ∞` for
  V≥2π; S¹ is not 1-connected, and Leuzinger–Young do not define the function there.

### G3b. Metric currents

Here X and Y are complete metric spaces with their Borel σ-algebras, Lip(π) is the least
Lipschitz constant of π, and Lip_b(X) is the space of bounded Lipschitz functions X → ℝ.
For k ≥ 0 a **metric k-current** on X (Ambrosio–Kirchheim, Definitions 2.2, 2.6 and 3.1)
is a function T(f, π₁, …, π_k) of f ∈ Lip_b(X) and Lipschitz π₁, …, π_k : X → ℝ that is

- multilinear in (f, π₁, …, π_k);
- continuous: `T(f,π^j) → T(f,π)` whenever `π_i^j → π_i` pointwise for every i, with `sup_(i,j) Lip(π_i^j) < ∞`;
- local: `T(f,π) = 0` when some π_i is constant on a neighbourhood of {f ≠ 0};
- of finite mass: some finite Borel measure μ on X satisfies `|T(f,π)| ≤ ∏ᵢ Lip(πᵢ) ∫ |f| dμ` for all (f, π).

For k = 0 the continuity and locality conditions are empty. Prove that among the measures
μ of the last condition there is a least one; it is the **mass measure** ‖T‖, and the
**mass** is M(T) = ‖T‖(X). No concentration of μ on a σ-compact set is assumed
(Ambrosio–Kirchheim obtain it for every finite Borel measure from a hypothesis on
cardinals, their Lemma 2.9); a statement that needs ‖T‖ concentrated on a σ-compact set,
as it is when X is separable, says so. The metric k-currents form a real vector space
𝐌_k(X) on which M is a norm. Prove that T(f, π) extends uniquely to bounded Borel f, continuously for the
L¹(‖T‖) distance of f, and that the restriction `(T⌞A)(f,π) = T(f 1_A, π)` to a Borel set
A is a metric k-current with ‖T⌞A‖ = ‖T‖⌞A. For k ≥ 1 the boundary is
`∂T(f,π₁,…,π_(k−1)) = T(1,f,π₁,…,π_(k−1))`; prove that ∂T is multilinear, continuous and
local, so that it is a metric (k−1)-current exactly when it has finite mass. T is
**normal** when M(T) + M(∂T) < ∞; every metric 0-current is normal. For Lipschitz
φ : X → Y the pushforward is `φ#T(f,π) = T(f∘φ, π∘φ)`; prove φ#T ∈ 𝐌_k(Y) with
`‖φ#T‖ ≤ Lip(φ)^k φ#‖T‖`, hence `M(φ#T) ≤ Lip(φ)^k M(T)`, and `∂φ#T = φ#∂T` and
`(ψ∘φ)# = ψ#φ#`. For u ∈ L¹(ℝᵏ) the metric current of ℝᵏ is
`[[u]](f,π) = ∫ u f det(∇π) dx`, with ∇π the almost-everywhere derivative of
π = (π₁, …, π_k) : ℝᵏ → ℝᵏ; prove that it is a metric k-current with ‖[[u]]‖ = |u|ℒᵏ,
ℒᵏ being Lebesgue measure (Ambrosio–Kirchheim, Example 3.2). For k ≥ 2 its continuity is
the weak-* continuity of minors: if π^j → π pointwise on ℝⁿ with bounded Lipschitz
constants, π^j, π : ℝⁿ → ℝᵐ and m ≤ n, then every m × m minor of ∇π^j converges to that of
∇π weakly-* in L^∞(ℝⁿ); prove it by induction on m, expanding a minor along its first row
as `Σ_j ∂_j(π₁ C_j)` with C_j its cofactors, whose divergence `Σ_j ∂_j C_j` vanishes.
Boundary, pushforward, restriction and normal currents are Ambrosio–Kirchheim's
Definitions 2.3–2.5 and 3.4. Metric currents are a carrier of their own: their comparison
with G1's currents on a Riemannian manifold is not a target of this roadmap.

*Needs:* Mathlib Lipschitz maps, finite Borel measures and Rademacher's theorem `LipschitzWith.ae_differentiableAt`.

Checks:
- On X = ℝ, `T = [[1_[0,1]]]` is `T(f,π) = ∫₀¹ f π′ dx`. It is continuous: integrating by
  parts, `T(f,π) = f(1)π(1) − f(0)π(0) − ∫₀¹ f′π dx`, and pointwise convergence with
  bounded Lipschitz constants is uniform on [0,1]. Its mass measure is ℒ¹⌞[0,1] (the
  lower bound from π(x) = x), so M(T) = 1, and `∂T(f) = T(1,f) = f(1) − f(0)`: ∂T = δ₁ − δ₀,
  of mass 2, where `δ_x(f) = f(x)` is the metric 0-current of mass measure δ_x and mass 1.
- For k ≥ 2, ∂∂T = 0 by locality alone: `∂∂T(f,π₁,…) = T(1,1,f,π₁,…)`, whose first
  Lipschitz argument is constant.
- For φ(x) = 2x on ℝ, `φ#[[1_[0,1]]](f,π) = ∫₀¹ f(2x)·2π′(2x) dx = [[1_[0,2]]](f,π)`, of
  mass 2 = Lip(φ)·M([[1_[0,1]]]): the pushforward bound is attained.
- The metric mass is not G1's mass. On ℝ⁴ with the unit cube Q let
  `T(f,π₁,π₂) = ∫_Q f ⟨dπ₁∧dπ₂, e₁∧e₂ + e₃∧e₄⟩ dx`, the sum of the minors of ∇(π₁,π₂) in
  the coordinate pairs (1,2) and (3,4); it is a metric 2-current, continuous by the
  weak-* continuity of minors. The integrand is `⟨J∇π₁, ∇π₂⟩` for the rotation
  J(a,b,c,d) = (−b,a,−d,c), at most |∇π₁||∇π₂| ≤ Lip(π₁)Lip(π₂), with equality for
  π = (x₁, x₂); so ‖T‖ = ℒ⁴⌞Q and M(T) = 1. The current of G1 with the same 2-vector field
  has mass 2, the form dx₁∧dx₂ + dx₃∧dx₄ having comass 1 and value 2 on e₁∧e₂ + e₃∧e₄.

### G3c. Integer-rectifiable and integral metric currents

Let X be a complete metric space, k ≥ 0, and Hᵏ the normalized Hausdorff measure of G3a on
X. A metric k-current T (G3b) is **integer rectifiable** when ‖T‖ is concentrated on a
countably k-rectifiable Borel set (Tau Ceti's `TauCeti.CountablyRectifiable`), ‖T‖
vanishes on Borel sets of Hᵏ-measure zero, and for every Lipschitz φ : X → ℝᵏ and every
open A ⊆ X, `φ#(T⌞A) = [[θ]]` for some θ ∈ L¹(ℝᵏ; ℤ); for k = 0, ℝ⁰ is a point and [[θ]]
is θ times its point mass. An **integral metric current** is an integer-rectifiable T with
M(∂T) < ∞ when k ≥ 1; every integer-rectifiable 0-current is integral (Ambrosio–Kirchheim,
Definition 4.2, for k ≥ 1). Prove that both classes are ℤ-submodules of 𝐌_k(X), that the condition on φ#(T⌞A) then holds for every
Borel A, that integer rectifiability passes to Borel restrictions and both classes pass
to Lipschitz pushforwards, and that the integer-rectifiable 0-currents are the sums
Σᵢθᵢδ_(xᵢ) with θᵢ ∈ ℤ and Σᵢ|θᵢ| < ∞. The definition asks only that ∂T have finite mass;
that ∂T is then integer rectifiable is Ambrosio–Kirchheim's boundary rectifiability
theorem (their Theorem 8.6), which is not a target of this roadmap, and neither is the
comparison of these currents with G2's integral currents on a Riemannian manifold.

*Needs:* G3b; Tau Ceti `TauCeti.CountablyRectifiable`; Mathlib `MeasureTheory.Measure.euclideanHausdorffMeasure`.

Checks:
- δ_x is an integral 0-current, while ½δ_x is normal and not integer rectifiable: for the
  map φ from X to the point ℝ⁰, φ#(½δ_x) is half the point mass, not [[θ]] for an integer θ.
- On X = ℝ, [[½·1_[0,1]]] is normal (its boundary ½δ₁ − ½δ₀ has mass 1), and its mass
  measure ½ℒ¹⌞[0,1] is concentrated on [0,1] and vanishes on H¹-null sets, but it is not
  integer rectifiable: for φ = id and A = ℝ, φ#T = [[½·1_[0,1]]], and [[u]] = [[v]] only if
  u = v almost everywhere (test with π(x) = x). Only the integrality condition separates it
  from [[1_[0,1]]].

## G4. Weak and flat convergence, deformation and compactness

### G4a. Weak/flat topology, deformation and local fillings

Define weak convergence by convergence on each fixed test form. Compare it with
its induced weak topology; do not silently use a continuous-linear-map operator or
bounded-convergence topology as the weak topology. Prove boundary continuity,
localization and pushforward continuity with the exact uniform support and
regularity bounds. Construct extended flat mass by decompositions `T=R+∂S`, retaining
whether R,S are real normal or integral and where their supports lie.
The real flat norm is finite on compactly supported finite normal currents;
an arbitrary current can have infinite flat mass. Prove the test-form bound
`|T(ω)|≤Flat(T) max(sup‖ω‖,sup‖dω‖)` in its finite regime. Construct the
flat completion using native completion and its evaluation/current comparison.
Keep the integral-decomposition flat metric and its completion distinct until
the relevant comparison has been proved; no identity with a real filling norm
is assumed. Prove
nondegeneracy, triangle/scaling, locality, completeness of the appropriate flat
completion, compatibility maps and boundary continuity. The finite-mass integral identification inside a completion is proved only
after closure in G4b; completion does not automatically preserve integer
rectifiability.

Build the Euclidean deformation theorem with explicit grid/polyhedral chains,
remainder/filling and mass/support estimates, and the compatible relative/local
versions. Separate real chart mollification, which approximates normal currents by smooth
real currents, from integral polyhedral approximation, which retains integer
coefficients with controlled mass, support, boundary error and the explicit
R+∂S approximation estimates. Real mollification is not an integral approximation.
Prove the compatible rectifiable approximation and isoperimetric filling
estimates with constants, dimensions, scaling and zero-dimensional augmentation
constraints. Extend by finite charts/partition of unity with **integral** gluing:
real partition weights by themselves do not preserve integer multiplicity. Supply
the integral cutting/slicing and filling comparisons that replace that shortcut.
Prove small-cycle filling/class-closedness on compact regions of a smooth manifold.
Construct the local cone operator in a Lipschitz-contractible chart, its
homotopy boundary formula including the degree-zero augmentation term, and
for a Euclidean cone with radius bound r the estimate
`M(cone T)≤r M(T)/(k+1)` for a k-current. State the exact cone center/support
and cycle hypotheses used for filling. These estimates precede G3.

### G4b. Compactness and closure

Prove Federer–Fleming compactness and closure: with supports in one fixed compact
K and uniform bounds on both M(T_i) and M(∂T_i), a sequence of integral currents
has a subsequence converging weakly to an integral current with the boundary and
support limit specified. On a finite-dimensional real inner product space, for currents of
positive degree with Tau Ceti's integral currents, this theorem is
`exists_isIntegralCurrent_tendsto_subseq` (Simon, *Lectures on Geometric Measure Theory*,
Theorem 27.3, p. 148, applied to the currents and to their boundaries). Give the flat
convergence comparison in the proved
Euclidean/manifold support setting, permitting a fixed neighborhood for filling
supports when needed. Derive mass lower semicontinuity and convergence of boundary
currents. The local/exhaustion version states local mass/boundary bounds and the
diagonal compactness/tightness assumptions; no global finite-mass conclusion is
inferred. Point currents escaping to infinity demonstrate why a global mass bound
alone is not confinement or tightness.

After closure prove the boundary-rectifiability theorem for an integer-rectifiable
locally normal current, with its finite and localized versions. Establish the
resulting equivalence with G2's explicit integral definition and the finite-mass
integral-current identification in the flat completion: in the proved support
regime its integral flat chains with both finite mass and finite boundary mass
are precisely finite integral currents. Finite mass alone is not the normality
hypothesis. G2's slice integrality
uses its rectifiable coarea representation directly, not this theorem.

### G4c. Integral flat chains, local flat seminorms and flat distance

Let U ⊆ M be open; U = M is allowed, and M = ℝⁿ gives the Euclidean notions. A **locally
integral flat k-chain** in U is a current `T = A + ∂B` with A and B integer-rectifiable
currents in U (G2) of degrees k and k + 1. It is an **integral flat chain** when A and B can
be chosen of finite mass with compact support, and it is supported in a compact K ⊆ U when
they can be chosen with supports in K. These form ℤ-submodules
`𝐅_k^loc(U) ⊇ 𝐅_k(U) ⊇ 𝐅_(k,K)(U)` of the real k-currents, closed under ∂ since
`∂(A + ∂B) = 0 + ∂A`, containing respectively the locally integral currents, the
compactly supported integral currents and the integral currents supported in K. They are
currents. On 𝐅_(k,K)(U) the **flat norm with supports in K** is

`F_K(T) = inf{M(A) + M(B) : T = A + ∂B, A and B integer rectifiable of finite mass with supports in K}`.

On an integral current supported in K it is G4a's integral-decomposition flat mass with
fillings in K, since in any such decomposition A and B are integral (∂A = ∂T and
∂B = T − A). Prove that (𝐅_(k,K)(U), F_K) is complete: along a sequence with
`F_K(T_(i+1) − T_i) < 2^(−i)` choose `T_(i+1) − T_i = A_i + ∂B_i` with
`M(A_i) + M(B_i) < 2^(−i)` and supports in K; then ΣA_i and ΣB_i converge in mass, a mass
limit of integer-rectifiable currents supported in K is one (carriers in a countable
union, multiplicities an L¹ limit of integer functions), and `T_1 + ΣA_i + ∂ΣB_i` is the
limit. Hence G4a's integral flat completion of the integral currents supported in K, with
fillings in K, whose elements G4b calls integral flat chains, is identified through G4a's
evaluation into currents with the F_K-closure of these currents in 𝐅_(k,K)(U). That this
closure is all of 𝐅_(k,K)(U) is not a target of this roadmap. On 𝐅_k^loc(U), for a Borel
set W ⊆ U, the **local flat seminorm** is

`F_W^loc(T) = inf{‖A‖(W) + ‖B‖(W) : T = A + ∂B}`,

over decompositions `T = A + ∂B` with A and B integer-rectifiable currents in U, with values
in [0, ∞]. A sequence converges **locally flat** in U when `F_K^loc(T_i − T) → 0` for every
compact K ⊆ U. The flat distance of T and T′ is
F_K(T − T′), or F_W^loc(T − T′) for the region W in question. Replacing integer-rectifiable
A and B by real currents of locally finite mass gives the real local flat seminorms. Prove
that F_K and F_W^loc are group seminorms (subadditive, symmetric and zero at 0), monotone
in K and W, that `F_K(∂T) ≤ F_K(T)` and `F_W^loc(∂T) ≤ F_W^loc(T)`, that F_K^loc ≤ F_K on
chains supported in K, and that F_M and F_M^loc agree on 𝐅_k(M) when M is compact.
For U = ℝⁿ, 𝐅_(k,K)(U) and F_K are the integral flat chains and the flat norm of
Marchese–Stuvard (§2.3, (2.2)–(2.3)).

*Needs:* G1, G2, G4a.

Checks:
- For a test form ω supported in a compact K ⊆ U,
  `|T(ω)| ≤ F_K^loc(T) max(sup‖ω‖, sup‖dω‖)`: in every decomposition
  `|A(ω)| ≤ ‖A‖(K) sup‖ω‖` and `|∂B(ω)| = |B(dω)| ≤ ‖B‖(K) sup‖dω‖` by G1's domination by
  the mass measure. So locally flat convergence implies weak convergence, and T = 0 when
  F_K^loc(T) = 0 for every compact K.
- In ℝⁿ the point currents [[x_j]] with |x_j| → ∞ converge locally flat to 0, since
  F_K^loc([[x_j]]) = 0 once x_j ∉ K (take A = [[x_j]], B = 0), while
  F_(ℝⁿ)^loc([[x_j]]) = 1 for every j: in a decomposition with M(A) + M(B) < ∞,
  A = Σᵢθᵢ[[yᵢ]] with Σᵢ|θᵢ| < ∞ (G2), and cutoffs χ_R equal to 1 on the ball B_R with
  |dχ_R| ≤ 2/R give `1 = A(χ_R) + B(dχ_R) → Σᵢθᵢ`, so M(A) ≥ 1.
- Weak convergence does not give locally flat convergence without boundary bounds: in
  U = ℝ the integral 1-currents `T_j = Σ_(i<j) (−1)^i [[i/j, (i+1)/j]]` converge weakly
  to 0, while F_K^loc(T_j) = ‖T_j‖(K) = 1 for K = [0,1], since in top degree B = 0 and
  A = T_j; here M(∂T_j) = 2j.

### G4d. Polyhedral and flat chains with coefficients

Let G be an abelian group with a norm |·| (|g| = 0 only for g = 0, |−g| = |g| and
|g + h| ≤ |g| + |h|) for which it is complete; the cases used are ℤ and ℝ with the absolute
value, and ℤ/p for p ≥ 2 with |g| the least absolute value of an integer in the class g.
An oriented k-simplex of ℝⁿ is an affine k-simplex σ = [v₀, …, v_k] (Mathlib's
`Affine.Simplex`) with the orientation of its vertex order up to even permutations. The
group 𝒫_k(ℝⁿ; G) of **polyhedral k-chains** is generated by symbols g[[σ]], g ∈ G,
subject to `g[[σ]] + h[[σ]] = (g + h)[[σ]]`, to g[[σ′]] = −g[[σ]] for σ′ the simplex σ
with the opposite orientation, and to g[[σ]] = Σⱼ g[[τⱼ]] whenever finitely many
k-simplices τⱼ, oriented as σ, have union σ and pairwise disjoint relative interiors. A
**locally finite polyhedral k-chain** is a formal sum Σᵢ gᵢ[[σᵢ]] in which every compact set
meets only finitely many σᵢ, modulo locally finite sums of these relations; they form
𝒫_k^loc(ℝⁿ; G). Prove that every chain has a representation whose simplices have pairwise
disjoint relative interiors; from it define the **mass measure** `‖P‖ = Σᵢ |gᵢ| Hᵏ⌞σᵢ`
and the **mass** M(P) = ‖P‖(ℝⁿ), and prove that they do not depend on the representation. The
boundary is `∂[[v₀,…,v_k]] = Σⱼ (−1)ʲ [[v₀,…,v̂ⱼ,…,v_k]]` for k ≥ 1, extended G-linearly,
and ∂ = 0 for k = 0; prove that it respects the relations and that ∂∂ = 0. The **flat
norm** of P ∈ 𝒫_k(ℝⁿ; G) is

`F(P) = inf{M(Q) + M(R) : P = Q + ∂R, Q ∈ 𝒫_k(ℝⁿ; G), R ∈ 𝒫_(k+1)(ℝⁿ; G)}`,

the **flat distance** of P and P′ is F(P − P′), and on 𝒫_k^loc(ℝⁿ; G) the local flat
seminorm `F_W^loc(P) = inf{‖Q‖(W) + ‖R‖(W)}` is taken over locally finite decompositions
P = Q + ∂R, for Borel W ⊆ ℝⁿ. Prove that F is a group norm on 𝒫_k(ℝⁿ; G) (subadditive,
symmetric and zero only at 0) and that P = 0 when F_K^loc(P) = 0 for every compact K.
The **flat chains** 𝐅_k(ℝⁿ; G) with coefficients in G are the completion of (𝒫_k(ℝⁿ; G), F), and the **locally flat chains** the completion of
𝒫_k^loc(ℝⁿ; G) for the seminorms F_K^loc, K compact; ∂ extends to both, since
F(∂P) ≤ F(P) and F_W^loc(∂P) ≤ F_W^loc(P). The mass of a flat chain A is the lower
semicontinuous relaxation `M(A) = inf{liminf_i M(P_i) : P_i → A}` over polyhedral P_i,
and its mass in an open V is `inf{liminf_i ‖P_i‖(V) : P_i → A locally flat}`; prove that
they extend the polyhedral masses. For G = ℤ and G = ℝ, sending Σᵢgᵢ[[σᵢ]] to the sum of
G2's oriented simplex currents is a chain map into currents that preserves mass measures
and does not increase flat norms, F_(ℝⁿ)^loc ≤ F with G4c's integral or real seminorm; by
G4c's test-form bound it extends continuously to flat chains, with values in currents.
The identification of flat ℤ-chains with G4a's integral flat completion is not a target
of this roadmap. The polyhedral chains with their mass and the flat norm are those of White
(*Rectifiability of flat chains*, §1.1, p. 168), where the completion over all of ℝⁿ is
recorded as Fleming's definition of the flat chains.

*Needs:* G2, G4c; Mathlib `Affine.Simplex` and `MeasureTheory.Measure.euclideanHausdorffMeasure`.

Checks:
- In ℝ, over ℤ, `[[0,1]] + [[1/2,3/2]] = [[0,1/2]] + 2[[1/2,1]] + [[1,3/2]]` after
  subdividing both segments, of mass 2 and boundary `[[1]] + [[3/2]] − [[0]] − [[1/2]]`;
  over ℤ/2 the same sum is `[[0,1/2]] + [[1,3/2]]`, of mass 1, since 2 = 0.
- Over ℤ, `∂[[v₀,v₁,v₂]] = [[v₁,v₂]] − [[v₀,v₂]] + [[v₀,v₁]]`, whose boundary
  `([[v₂]] − [[v₁]]) − ([[v₂]] − [[v₀]]) + ([[v₁]] − [[v₀]])` is 0; over ℤ/2 the signs and
  the orientation of a simplex are immaterial, since −g = g.
- For x ≠ y in ℝⁿ and e = (x − y)/|x − y|, `F([[x]] − [[y]]) = min(2, |x − y|)` over ℤ and
  `F([[x]] + [[y]]) = min(2, |x − y|)` over ℤ/2. Upper bounds: Q = P, or R the segment
  [[y,x]]. Over ℤ, a smooth φ with |φ| ≤ 1 and |dφ| ≤ 1 gives
  `φ(x) − φ(y) = Q(φ) + R(dφ) ≤ M(Q) + M(R)`, and such φ approach the clamped function
  max(−1, min(1, ⟨z − (x + y)/2, e⟩)), for which φ(x) − φ(y) = min(2, |x − y|). Over ℤ/2
  the number of points of Q is even, as for [[x]] + [[y]] and for every boundary of a
  segment, so M(Q) = 0 or M(Q) ≥ 2. If Q = 0, write R as a sum of segments with
  coefficient 1 and pairwise disjoint relative interiors and put f(z) = ⟨z − y, e⟩: for
  0 < t < |x − y| off the values of f at their endpoints, the number of segments crossing
  {f = t} is, modulo 2, the number of points of ∂R = [[x]] + [[y]] with f < t, which is 1;
  integrating over t gives M(R) ≥ |x − y|.

### G4e. Flat chains and mass modulo p

Fix an integer p ≥ 2 and an open U ⊆ M. For a compact K ⊆ U, T ∈ 𝐅_(k,K)(U),
T′ ∈ 𝐅_k^loc(U) (G4c) and a Borel set W ⊆ U put

`F_K^p(T) = inf{F_K(T − pQ) : Q ∈ 𝐅_(k,K)(U)}` and `F_W^(p,loc)(T′) = inf{F_W^loc(T′ − pQ) : Q ∈ 𝐅_k^loc(U)}`.

Integral flat chains T, T′ ∈ 𝐅_k(U) are **congruent modulo p**, `T ≡ T′ mod p`, when
F_K^p(T − T′) = 0 for some compact K ⊆ U. Prove that this is an equivalence relation
(F_K^p decreases as K grows), compatible with sums, with ∂ and with G2's smooth
pushforward under maps proper on supports, and that it implies F_K^(p,loc)(T − T′) = 0 for
every compact K ⊆ U. The classes are the **flat chains modulo p**; they form a group
𝐅_k^p(U) with boundary. Since pT ≡ 0 for every T ∈ 𝐅_k(U), 𝐅_k^p(U) is a quotient of
𝐅_k(U)/p𝐅_k(U), and for p = 2 every chain is congruent to its negative and orientation is
lost; that 𝐅_k^p(U) is 𝐅_k(U)/p𝐅_k(U) itself, as it is when every p𝐅_(k,K)(U) is
F_K-closed in 𝐅_(k,K)(U), is not a target of this roadmap. Locally integral flat chains
converge **locally flat modulo p** when `F_K^(p,loc)(T_i − T) → 0` for every compact
K ⊆ U. The augmentation of T ∈ 𝐅_(0,K)(U)
is T(χ) for a cutoff χ equal to 1 near K (G1); it is an integer, and it is well defined
modulo p on classes: prove it.

**Mass modulo p.** The **mass modulo p** of T ∈ 𝐅_k^p(U) is the relaxed mass

`M^p(T) = inf_(K,T₀) lim_(ε↓0) inf{M(R) : R integer rectifiable of finite mass, spt R ⊆ K, F_K^p(T₀ − R) < ε}`,

the outer infimum over compact K ⊆ U and representatives T₀ ∈ 𝐅_(k,K)(U) of T, with the
value +∞ allowed. Let R be an integer-rectifiable current of finite mass with compact
support, with carrier Γ, orientation ξ and multiplicity θ (G2). A **reduced representative** R₀ of R has
carrier Γ, orientation ξ and multiplicity θ₀ ∈ (−p/2, p/2] with θ₀ ≡ θ mod p. Then
R − R₀ = pQ with Q integer rectifiable, so R₀ ≡ R, and changing the representation (ξ, θ)
of R changes R₀ only where θ₀ = p/2. Prove that `‖R₀‖⌞V ≤ ‖R′‖⌞V` for every open V ⊆ U
and every integer-rectifiable current R′ in V with F_K^(p,loc)(R − R′) = 0 for every
compact K ⊆ V, the restrictions of R and R′ to V being compared, and that
`M^p(T) = M(R₀) = ∫_Γ dist(θ, pℤ) dHᵏ` for the class T of R. Thus
`‖T‖^p = ‖R₀‖ = dist(θ, pℤ) Hᵏ⌞Γ` depends only on T: it is the **mass measure modulo p**,
and ‖T‖^p(V) is the mass modulo p of T in an open V ⊆ U. The same definition gives a
reduced representative R₀ of every integer-rectifiable current R in U, of finite mass and
compact support or not, again with R − R₀ = pQ and Q integer rectifiable in U. In ℝⁿ, lifting the
coefficients of a polyhedral ℤ/p-chain P (G4d) to integers gives integer polyhedral chains P̃, all
congruent modulo p; the identification of G4d's flat ℤ/p-chains with flat chains modulo p
is not a target of this roadmap. For U = ℝⁿ the congruence, the flat chains and the mass
modulo p above are those of Marchese–Stuvard (§3.1, (3.1), and §3.2, (3.3)); their §3.3 takes reduced
multiplicities in (−p/2, p/2] and records `M^p(T) = M(R₀)` as (3.7).

*Needs:* G1, G2, G4c, G4d.

Checks:
- For a point x and an integer m, `M^p(mδ_x) = dist(m, pℤ)`. The reduced representative
  θ₀δ_x gives ≤. If F_K^p(mδ_x − R) < 1, a decomposition `mδ_x − R − pQ = A + ∂B` with
  M(A) < 1 has A of augmentation 0, so the augmentation of R is ≡ m mod p, and
  M(R) ≥ dist(m, pℤ) as R is a finite sum of integer point masses (G2). In particular
  F_K^2(2δ_x) = 0, while F_K(2δ_x) = 2 for every compact K containing x.
- In ℝⁿ, let P = Q + ∂R be a polyhedral decomposition over ℤ/p with simplices in a compact
  K. Lifting the coefficients of Q and R to integers of least absolute value keeps their
  masses and leaves `P̃ − Q̃ − ∂R̃` equal to p times an integer polyhedral chain, so
  `F_K^p(P̃) ≤ M(Q) + M(R)`; lifting therefore does not increase flat norms.

### G4f. Integral currents modulo p

With p and U as in G4e, a class T ∈ 𝐅_k^p(U) is **rectifiable modulo p** when it contains
an integer-rectifiable current of finite mass with compact support, and it is an
**integral current modulo p** when T and ∂T are rectifiable modulo p. These form
subgroups `𝐑_k^p(U) ⊇ 𝐈_k^p(U)` with `∂𝐈_k^p(U) ⊆ 𝐈_(k−1)^p(U)`; the class of a
compactly supported integral current lies in 𝐈_k^p(U), and M^p(T) + M^p(∂T) < ∞ for
T ∈ 𝐈_k^p(U). For p = 2 and the class T of an integer-rectifiable current R, a reduced
representative has multiplicity one on the set Γ where the multiplicity of R is odd; T
depends only on Γ up to Hᵏ-null sets, by G4e it determines Γ up to such sets, and
M²(T) = Hᵏ(Γ). An integer-rectifiable current R in U represents a **locally integral
current modulo p** when some integer-rectifiable current S in U has
F_K^(p,loc)(∂R − S) = 0 for every compact K ⊆ U; two such representatives R, R′ give the
same one when F_K^(p,loc)(R − R′) = 0 for every compact K ⊆ U. For integer-rectifiable
currents R, R′ of finite mass with compact support this agrees with G4e's congruence: G4e's
comparison applied to R − R′ and 0 makes the reduced representative of R − R′ zero, so
R − R′ = pQ with Q integer rectifiable, and F_K^p(R − R′) = 0 for a compact K containing
the supports. For U = ℝⁿ, 𝐑_k^p(U) and 𝐈_k^p(U) are the rectifiable and integral currents
modulo p of Marchese–Stuvard (§3.3, (3.5) and the definition after Theorem 3.2).

*Needs:* G2, G4e.

Checks:
- A smoothly embedded Möbius band B ⊆ ℝ³ is the image of a map F of [0,1] × [−1,1],
  injective on [0,1) × [−1,1], with F(1,s) = F(0,−s). Put c = F({0} × [−1,1]) oriented by
  increasing s, and γ₁ = F([0,1] × {−1}) and γ₂ = F([0,1] × {1}) oriented by increasing
  first coordinate, so that γ₁ runs from F(0,−1) to F(0,1), γ₂ back to F(0,−1), and
  γ₁ ∪ γ₂ = ∂B. The integral current T = F#[[[0,1] × [−1,1]]] of B ∖ c has
  `∂T = [[γ₁]] − [[γ₂]] − 2[[c]]`, both vertical edges being carried onto c from F(0,1) to
  F(0,−1). Over ℤ the boundary carries the cut twice and the two arcs of ∂B with opposite
  signs; modulo 2, `∂T ≡ [[γ₁]] + [[γ₂]]`, the circle ∂B with multiplicity one, so the
  class of T is an integral current modulo 2 whose boundary is the boundary circle.
- For a closed disc D′ in the interior of the closed unit disc D ⊆ ℝ², R = [[D]] − 2[[D′]],
  which is [[D]] with the orientation reversed on D′, is congruent to [[D]] modulo 2 and
  has `∂R = [[∂D]] − 2[[∂D′]]`: two integral representatives of one class, with different
  boundaries, whose boundary class is that of [[∂D]].

### G4g. Support modulo p

The support of a current is G1's. With p and U as in G4e, for T ∈ 𝐅_k^p(U) the
**support modulo p** is
`spt^p T = ⋂{spt S : S ∈ 𝐅_k(U), S ∈ T}`, the intersection of the supports of the
representatives of T, and for a locally integral current modulo p (G4f) it is the
intersection of the supports of its representatives. It is closed and contained in the
support of every representative. Prove that spt^p ∂T ⊆ spt^p T and that spt^p T = spt R₀
for a reduced representative R₀ (G4e) when T is rectifiable modulo p: a representative S
vanishes on an open V disjoint from spt S, so G4e's comparison on V gives ‖R₀‖(V) = 0.
For U = ℝⁿ this is the support modulo p of Marchese–Stuvard (§3.2, (3.4)), and
spt^p T = spt R₀ is part of their (3.7).

*Needs:* G1, G4e, G4f.

Checks:
- For a nondegenerate k-simplex σ, spt 2[[σ]] = σ while spt²(2[[σ]]) = ∅, the zero chain
  being a representative: the support modulo p can be much smaller than the support of a
  representative.
- For the Möbius band of G4f, spt ∂T = ∂B ∪ c, while [[γ₁]] + [[γ₂]] represents the class
  of ∂T modulo 2, so spt²(∂T) ⊆ ∂B; by the second target it equals ∂B.
- spt^p(T + T′) ⊆ spt^p T ∪ spt^p T′: for representatives S of T and S′ of T′, S + S′
  represents T + T′, and `⋂_(S,S′) (spt S ∪ spt S′) = spt^p T ∪ spt^p T′`.

### G4h. Cycle spaces

Let M be compact, k ≥ 0, and G = ℤ or G = ℤ/p with p ≥ 2. Write 𝐈_k(M; ℤ) for the
integral k-currents on M and 𝐈_k(M; ℤ/p) = 𝐈_k^p(M) (G4f). The **cycle space** is
`Z_k(M; G) = {T ∈ 𝐈_k(M; G) : ∂T = 0}`, which is all of 𝐈_0(M; G) for k = 0, and the
null-homologous cycles form `B_k(M; G) = ∂𝐈_(k+1)(M; G)`. The **flat topology** on them
is that of the metric F_M(T − T′) for G = ℤ (G4c) and F_M^p(T − T′) for G = ℤ/p (G4e);
the **mass topology** is that of M(T − T′), respectively M^p(T − T′). A topology on
Z_k(M; G) other than these is specified by its metric. Prove that these are metrics, that
the mass topology is finer than the flat one, and that ∂ : 𝐈_(k+1)(M; G) → B_k(M; G) is
continuous for the flat topologies. For G = ℤ these are the cycles and boundaries of G3's
complex of compactly supported integral currents on M; for G = ℤ/2 and k = dim M − 1 they
are the mod-two hypersurface cycles. When M is isometrically embedded in ℝᴺ, G3's
intrinsic-versus-supported comparison identifies 𝐈_k(M; ℤ) with the integral currents of
ℝᴺ supported in M. Compare, for G = ℤ/2 and M isometrically embedded in a Euclidean space,
the mod 2 cycle spaces with their flat and mass topologies of Marques–Neves (§2.1).

*Needs:* G3, G4c, G4e, G4f.

Checks:
- For M = S¹, k = 0 and G = ℤ/2, the class of δ_(x₁) + … + δ_(x_2m) for distinct points
  lies in B_0, as the boundary of m disjoint arcs joining them in pairs, while that of δ_x
  does not:
  a boundary ∂U has a representative ∂R with R integer rectifiable, of augmentation
  R(dχ) = 0 for χ ≡ 1, and G4e's augmentation modulo 2 of δ_x is 1.
- On the flat torus M = ℝ³/ℤ³ let U_ε = {1/4 − ε < |x| < 1/4 + ε}, 0 < ε < 1/4, be a
  shell about a point, with the ambient orientation, and T_ε = ∂[[U_ε]] ∈ B_2(M; ℤ). Then
  `F_M(T_ε) ≤ M([[U_ε]]) = (4π/3)((1/4 + ε)³ − (1/4 − ε)³) → 0`, while
  `M(T_ε) = 4π((1/4 + ε)² + (1/4 − ε)²) → π/2`, twice the area of the sphere of radius
  1/4: T_ε → 0 in the flat topology but not in the mass topology. The same holds modulo 2,
  since F_M² ≤ F_M and T_ε, of multiplicity one, is its own reduced representative (G4e),
  so that M²(T_ε) = M(T_ε).

### G4i. Tangent currents and tangent cones

Let E be a finite-dimensional real inner-product space, U ⊆ E open, T a k-current in U and
q ∈ U, and put η_(q,r)(x) = (x − q)/r for r > 0. Then (η_(q,r))#T, G2's pushforward under a
diffeomorphism, is a current in (U − q)/r, and every compact subset of E lies in
(U − q)/r for small r. A **weak tangent current** of T at q is a k-current C on E with
(η_(q,r_i))#T → C weakly (G4a), on each test form of E, along some sequence r_i ↓ 0. For a
locally integral flat chain T in U (G4c), in particular a locally integral current, a
**tangent current** of T at q is a locally integral flat chain C on E with
`F_K^loc((η_(q,r_i))#T − C) → 0` for every compact K ⊆ E along some sequence r_i ↓ 0, the
seminorm being that of (U − q)/r_i, which contains K for large i; by G4c's first Check it is
a weak tangent current, hence the only tangent current along that sequence. For an
integer-rectifiable T representing a locally integral current modulo p (G4f), a **tangent
current modulo p** of T at q is a locally integral flat chain C on E with
`F_K^(p,loc)((η_(q,r_i))#T − C) → 0` for every compact K ⊆ E along some sequence r_i ↓ 0,
in the same open sets. Chains C and C′ on E are **locally congruent modulo p** when
`F_K^(p,loc)(C − C′) = 0` for every compact K ⊆ E. Prove that the tangent currents modulo p
along one sequence are the chains locally congruent modulo p to one of them, with the fact
this rests on: F_K^loc(S) and F_K^(p,loc)(S) do not change when the open set in which they
are computed is replaced by a smaller one containing K, and S by its restriction. Route:
for decompositions S = A + ∂B in the smaller set and S = A′ + ∂B′ in the larger, B − B′ is
a locally integral current near K, and for u the distance from K and almost every small
t > 0, `B″ = B′ + (B − B′)⌞{u < t}` and `S − ∂B″` decompose S in the larger set and agree
with B and A near K, by G2's slicing; modulo p, cut off Q in the same way. The pushforward already carries the
Jacobian: no factor r^(−k) is applied. C is a **cone** when (η_(0,λ))#C = C for every
λ > 0, and a **cone modulo p** when (η_(0,λ))#C and C are locally congruent modulo p for
every λ > 0. A **tangent cone** of T at q is a tangent current that is a cone, and a
**tangent cone modulo p** is a tangent current modulo p that is a cone modulo p. A tangent
cone is **flat** when its support lies in a k-dimensional linear subspace of E, and a
tangent cone modulo p is flat when the support of some chain locally congruent to it
modulo p does. The point q may lie in the support of ∂T. Prove that if T is locally
integral and `r^(−k)‖T‖(B_(ρr)(q))` and `r^(1−k)‖∂T‖(B_(ρr)(q))` stay bounded as
r ↓ 0 for every ρ > 0, then every sequence r_i ↓ 0 has a subsequence along which the
blow-ups converge weakly to a locally integral current, by G4b's local compactness and
closure, and also locally flat, by G4b's flat convergence comparison; so every weak tangent
current of such a T is a tangent current and a locally integral current. G4c's third Check
and the fourth Check below show that weak convergence alone does not give locally flat
convergence. G6.2 constructs the tangent cones of locally minimizing currents at interior
points of a Riemannian manifold in its blow-up coordinates; in Euclidean space they are
tangent cones in this sense. Compare, for currents area minimizing modulo p, the blow-ups
(Definition 7.2) and the tangent cones modulo p (Corollary 7.3) of
De Lellis–Hirsch–Marchese–Stuvard, also with no factor r^(−k).

*Needs:* G2, G4a, G4b, G4c, G4e, G4f.

Checks:
- For an oriented k-plane P through q, (η_(q,r))#[[P]] = [[P − q]] for every r, so the
  oriented linear plane P − q with multiplicity one is the unique tangent current; a factor
  r^(−k) would make the blow-ups diverge. For an oriented C¹ k-submanifold Σ closed in U
  and q ∈ Σ, Σ is near q the graph over q + T_qΣ of a C¹ map u with u(q) = 0 and
  Du(q) = 0, the blow-ups are the graphs of x ↦ u(q + rx)/r, which tend to 0 in C¹ on
  compact sets, and the unique tangent current of [[Σ]] at q is [[T_qΣ]].
- For the closed unit disc D ⊆ ℝ² with its standard orientation and q ∈ ∂D,
  (η_(q,r))#[[D]] = [[(D − q)/r]], and the indicator of
  `(D − q)/r = {x : 2⟨q,x⟩ + r|x|² ≤ 0}` converges to that of the half-plane
  H = {x : ⟨x,q⟩ < 0} off the line q^⊥. So the unique tangent current at this boundary
  point is [[H]], whose boundary is the line q^⊥ oriented as the boundary of H.
- In ℝ², let ρ_v = {tv : t ≥ 0} for a unit vector v, oriented away from 0, so that
  ∂[[ρ_v]] = −δ₀. For unit vectors v ≠ w, C = [[ρ_v]] − [[ρ_w]] is a cone with ∂C = 0, its
  own unique tangent cone at 0, and it is flat exactly when w = −v, being then the line ℝv
  oriented by v. For unit u, v, w at mutual angles 2π/3, the triple junction
  Y = [[ρ_u]] + [[ρ_v]] + [[ρ_w]] has ∂Y = −3δ₀: Y is a cycle modulo 3, but not modulo 2,
  since G4e's augmentation of −3δ₀ is odd, nor over ℤ; it is its own tangent cone at 0
  modulo 3, and it is not flat.
- A weak tangent current need not be a tangent current. On U = E = ℝ let T be the
  integer-rectifiable 1-current with multiplicity (−1)^i on the i-th of m + 1 equal
  subintervals of [2^(−m−1), 2^(−m)], i = 0, …, m, for every m ≥ 0, and 0 off (0, 1]: G4c's
  third Check moved onto these intervals. It has mass 1 and is a locally integral flat chain
  (A = T, B = 0), not locally integral, ∂T having infinite mass near 0. Along r_i = 2^(−i)
  the blow-up at 0 has i + s + 1 alternating subintervals on [2^(−s−1), 2^(−s)] for s ≥ −i
  and mass ε on [0, ε], so it converges weakly to 0. But in top degree B = 0, so F_K^loc of
  the blow-up is its mass in K, which is 1/2 for K = [1/2, 1]: 0 is a weak tangent current
  at 0, and no tangent current exists along this sequence or any subsequence of it.

### G4j. Blow-down limits and tangent cones at infinity

Let E be as in G4i, T a k-current on E, B_ρ the open ball of radius ρ about 0, and
η_(0,R)(x) = x/R for R > 0. For T of locally finite mass,
`‖(η_(0,R))#T‖(B_ρ) = R^(−k)‖T‖(B_(ρR))`: the pushforward carries the Jacobian, and no
factor R^k is applied. With G4i's three convergences along a sequence R_j → ∞ in place of
r_i ↓ 0: a **weak blow-down limit** of T is a weak limit C of (η_(0,R_j))#T; for a locally
integral flat chain T on E, a **blow-down limit** is a locally integral flat chain C on E
with `F_K^loc((η_(0,R_j))#T − C) → 0` for every compact K ⊆ E; and for an
integer-rectifiable T representing a locally integral current modulo p on E (G4f), a
**blow-down limit modulo p** is a locally integral flat chain C on E with
`F_K^(p,loc)((η_(0,R_j))#T − C) → 0` for every compact K ⊆ E, determined up to local
congruence modulo p (G4i). A **tangent cone at infinity** of T is a blow-down limit that is
a cone, and a **tangent cone at infinity modulo p** a blow-down limit modulo p that is a
cone modulo p (G4i). Prove:

- Rescaling: for a blow-down limit C along R_j and λ > 0, (η_(0,λ))#C is a blow-down limit
  along λR_j, since η_(0,λ)∘η_(0,R) = η_(0,λR) and
  `F_K^loc((η_(0,λ))#S) ≤ max(λ^(−k), λ^(−k−1)) F_(λK)^loc(S)`; the same holds modulo p.
- Existence: if T is locally integral and `R^(−k)‖T‖(B_R)` and `R^(1−k)‖∂T‖(B_R)` stay
  bounded as R → ∞, then every sequence R_j → ∞ has a subsequence along which the
  blow-downs converge weakly and locally flat to a locally integral current, by G4b's local
  compactness, closure and flat convergence comparison, as in G4i.
- Independence of the centre: for x₀ ∈ E and η_(x₀,R)(x) = (x − x₀)/R, a blow-down limit C
  along R_j that is a locally integral current is also the limit of (η_(x₀,R_j))#T, and the
  same holds modulo p for a blow-down limit modulo p locally congruent modulo p to a locally
  integral current. Here (η_(x₀,R))#T is the translate of (η_(0,R))#T by −x₀/R, and for a
  locally integral current C, a ∈ E and τ_a(x) = x + a, G2's homotopy formula for
  h(t, x) = x + ta gives `F_K^loc((τ_a)#C − C) ≤ |a|(‖C‖ + ‖∂C‖)(K_|a|)`, K_|a| being the
  closed |a|-neighbourhood of K. Under the bounds of the existence item, which hold about
  x₀ when they hold about 0, every blow-down limit is a locally integral current, so the
  blow-down limits and the tangent cones at infinity do not depend on the centre.

Compare Simon's tangent cones at ∞, which are varifold limits, of a complete minimal
hypersurface of finite density at ∞ (*A Liouville-type theorem for stable minimal
hypersurfaces*, 1.9 and Lemma 2.9 with its proof, pp. 3 and 6).

*Needs:* G1, G2, G4b, G4c, G4e, G4f, G4i.

Checks:
- A cone is its own unique blow-down limit, its blow-downs being constant. For an oriented
  affine k-plane P = P₀ + v, P₀ linear and v ⊥ P₀, (η_(0,R))#[[P]] = [[P₀ + v/R]], and the
  slab of the homotopy formula between P₀ and P₀ + v/R gives
  `F_K^loc([[P₀ + v/R]] − [[P₀]]) ≤ (|v|/R) Hᵏ(P₀ ∩ K_(|v|/R))`: the unique blow-down limit
  and tangent cone at infinity of [[P]] is [[P₀]], which passes through 0 although P need not.
- For k ≥ 1 and T integer rectifiable of finite mass, a locally integral flat chain with
  A = T and B = 0, `F_K^loc((η_(0,R))#T) ≤ M((η_(0,R))#T) = R^(−k) M(T) → 0`: the blow-down
  limit is 0. For k = 0 this fails: δ_x blows down to δ₀, since the segment from 0 to x/R
  gives `F_K^loc(δ_(x/R) − δ₀) ≤ |x|/R`.
- The catenoid Σ = {x₁² + x₂² = cosh² x₃} ⊆ ℝ³ with a unit normal gives [[Σ]] = ±∂[[Ω]] for
  Ω = {x₁² + x₂² > cosh² x₃}. For Rρ ≥ 1 the set (Ω/R) ∩ B_ρ lies in
  {|x₃| ≤ arcosh(Rρ)/R}, of volume at most 2πρ² arcosh(Rρ)/R → 0, so
  `F_K^loc((η_(0,R))#[[Σ]]) ≤ ‖[[Ω/R]]‖(K) → 0` for K ⊆ B_ρ: the blow-down limit of the
  current [[Σ]] is 0. Its two ends carry opposite orientations of the plane {x₃ = 0} and
  cancel, while the varifold of Σ blows down to that plane with multiplicity 2 (Varifolds §8.3).

### G4k. Regular, singular and flat singular points

Let E be as in G4i, U ⊆ E open, r ∈ {1, 2, …} ∪ {∞}, and T either a locally integral
k-current in U or an integer-rectifiable current in U representing a locally integral
current modulo p (G4f). In the second case spt T and spt ∂T below mean the supports modulo
p (G4g) of the current modulo p that T represents and of its boundary, the intersections of
the supports of the integer-rectifiable currents S in U with
`F_K^(p,loc)(T − S) = 0`, respectively `F_K^(p,loc)(∂T − S) = 0`, for every compact
K ⊆ U, and tangent cones are tangent cones modulo p (G4i). A point x ∈ spt T ∖ spt ∂T is
**C^r-regular** when some open U′ ∋ x in U has spt T ∩ U′ a C^r embedded k-submanifold of
U′, and **C^r-singular** otherwise; reg^r T and sing^r T are the sets of these points. A
C^r-singular point x is a **C^r-flat singular point** of T when some tangent cone of T at x
is Q[[π]], or in the second case is locally congruent modulo p to Q[[π]], for an oriented
k-dimensional linear subspace π of E and an integer Q with Q ≥ 1, in the second case with
1 ≤ Q ≤ p/2; Sing_f^r T is the set of these points. A tangent cone m[[π]] with m ≢ 0 mod p
is locally congruent modulo p to Q[[π]] or to Q[[−π]] for Q = dist(m, pℤ), −π being π
with the opposite orientation. Uniqueness of the tangent cone is not asked, and the
definition asks no minimality of T. Prove that reg^r T is open in spt T, that
`sing^r T ⊆ sing^(r′) T` and `Sing_f^r T ⊆ Sing_f^(r′) T` for r ≤ r′, and that a locally
integral T is, near each point of reg^∞ T, a nonzero integer multiple of the integration
current of spt T with a local orientation, by G2's integral constancy. Compare, for currents
area minimizing modulo p, the regular and singular points of De Lellis–Hirsch–Marchese–Stuvard
(Definition 1.3) and their flat singular points (Conjecture 1.5), whose flat tangent cones
are Q[[π]] with Q ∈ ℤ ∩ [−p/2, p/2] (Corollary 7.3(v)).

*Needs:* G1, G2, G4e, G4f, G4g, G4i.

Checks:
- For distinct lines L₁, L₂ through 0 in ℝ², oriented, [[L₁]] + [[L₂]] is a cone with zero
  boundary; 0 is C^r-singular for every r, and the only tangent cone there is the current
  itself, not a multiple of one line: 0 is not a flat singular point. Every point of
  2[[L₁]] is C^∞-regular: multiplicity alone makes no singular point.
- In ℂ² = ℝ⁴ let T = F#[[ℂ]] for F(s) = (s², s³), the current of the curve {w² = z³} with
  multiplicity one. The blow-ups at 0 are (F_r)#[[ℂ]] with F_r(s) = F(√r s)/r = (s², √r s³).
  For K ⊆ B_ρ and R₀² > ρ, the affine homotopy from F₀(s) = (s², 0) to F_r on the disc
  |s| ≤ R₀ moves points by at most √r R₀³, and each of its maps has first coordinate s², so
  maps |s| ≥ R₀ outside B_ρ; G2's homotopy formula gives `F_K^loc((F_r)#[[ℂ]] − (F₀)#[[ℂ]]) → 0`, and
  (F₀)#[[ℂ]] = 2[[{w = 0}]], s ↦ s² being an orientation-preserving double cover of
  ℂ ∖ {0}. The support is not a C¹ surface at 0: it would be a graph over its tangent plane
  {w = 0} there, and it has the two points (z, ±z^(3/2)) over each z ≠ 0. So 0 is a
  C^r-flat singular point with Q = 2 for every r.
- Modulo 2, every tangent cone modulo 2 of the same T at 0 is locally congruent modulo 2
  to 2[[{w = 0}]], hence to 0, since F_K^(2,loc) ≤ F_K^loc; and no [[π]] is locally
  congruent to 0 modulo 2, by G4e's comparison on the unit ball applied to [[π]]⌞B₁, its
  own reduced representative. So 0 is not a flat singular point of T modulo 2; with Q = p
  allowed, the cone condition would hold there.

### G4l. Constancy modulo p

With p as in G4e, let U ⊆ M be a connected open set, m = dim M ≥ 1, and T a locally integral
m-current modulo p in U (G4f) with ∂T = 0 modulo p in U: for a representative R of T,
`F_K^(p,loc)(∂R) = 0` for every compact K ⊆ U. Prove the **constancy theorem modulo p**. If U is
oriented, T is the class of c[[U]] for an integer c, unique modulo p. If U is not orientable, T
is the class of an integer-rectifiable current with carrier U, a measurable orientation of U and
constant multiplicity c, for an integer c with 2c ≡ 0 mod p, and this class does not depend on
the measurable orientation chosen: changing the orientation on a measurable set A ⊆ U changes the
current by 2c[[A]], which is congruent to 0. So on a nonorientable U every such T is 0 when p is
odd, T is 0 or the class [[U]] of multiplicity one when p = 2, and c ≡ 0 or c ≡ p/2 when p is
even. Conversely each of these classes has boundary 0 modulo p in U: c[[U]] has boundary 0 in U
when U is oriented, and on a nonorientable U an orientation that is smooth off a smooth
hypersurface Σ closed in U, reversing across Σ, gives the boundary ±2c[[Σ]] ≡ 0 mod p.

Route: in an oriented coordinate ball B ⋐ U a representative is R = θ[[B]] with θ integer valued
and locally integrable (G2). By G4e and G4c, for each ε > 0 there are integer-rectifiable A, B₁
and a locally integral flat chain A′ + ∂B′ with `∂R − p(A′ + ∂B′) = A + ∂B₁` and
‖A‖(K) + ‖B₁‖(K) < ε on a compact neighbourhood K of B. Then `R − B₁ − pB′ = φ[[B]]` has boundary
pA′ + A of locally finite mass, so φ is an integer-valued BV function on B whose jumps that are
not multiples of p have total Hᵐ⁻¹-measure at most ‖A‖(K) < ε, by G4e's comparison for the mass
modulo p of pA′ + A. Each residue set {φ ≡ r mod p} then has perimeter less than ε in B, so by
the relative isoperimetric inequality (for m = 1, because a set of perimeter less than 1 in an
interval is null or of full measure there) one residue fills B up to a set whose measure tends to 0
with ε; θ ≡ φ mod p off the support of the multiplicity of B₁, of measure less than ε. Hence θ is
almost everywhere constant modulo p on B. On a connected U these local constants agree in the
oriented case, and they change sign along a loop that reverses orientation, which forces
2c ≡ 0 mod p. For flat chains with coefficients this is the constancy theorem of De Pauw–Hardt
(*Some basic theorems on flat G chains*, J. Math. Anal. Appl. 418 (2014), Theorem 7.6), which
De Lellis–Hirsch–Marchese–Spolaor–Stuvard (*Fine structure of the singular set of
area-minimizing hypersurfaces modulo p*, Section 12.4) apply modulo p, with the loop argument on
nonorientable components.

*Needs:* G2, G4c, G4e, G4f; GeometricMeasureTheory §§3.1–3.3 (integer-valued BV functions, their
derivative measures, and the one-dimensional case used for m = 1) and GeometricMeasureTheory Layer 4
(the scalar coarea formula and the relative isoperimetric inequality), and GeometricMeasureTheory
§§5.3 and 5.4 (De Giorgi's structure theorem, Federer's theorem and the bound of a perimeter by
Hᵐ⁻¹ of the essential boundary, for the superlevel and residue sets of φ).

Checks:
- Let M = U be the open Möbius band B ∖ ∂B of G4f, a nonorientable 2-manifold. The current T of
  G4f, read on M, is integration over M with the orientation induced by F, which reverses across
  the arc c, and its boundary in M is −2[[c]], since γ₁ and γ₂ lie in ∂B. For p = 2 this is
  congruent to 0, and the class of T is the class [[U]] of multiplicity one. For p = 3 it is not,
  and the theorem leaves only the class 0, since 2c ≡ 0 mod 3 forces c ≡ 0.
- For p = 4 on the same M, 2T has boundary −4[[c]] ≡ 0 mod 4 in M, and its class is not 0: its
  multiplicity 2 lies in (−2, 2], so 2T is its own reduced representative (G4e), of mass modulo 4
  twice the area of M. This is the case c = p/2.

### G4m. Small fillings modulo p

Let M be a compact boundaryless Riemannian manifold, p as in G4e and 0 ≤ k < dim M. Prove that
there are ν > 0 and C, depending on M, k and p, such that every cycle T ∈ Z_k(M; ℤ/p) (G4h) with
F_M^p(T) < ν is ∂S for some S ∈ 𝐈_(k+1)(M; ℤ/p) with `M^p(S) ≤ C F_M^p(T)`; in particular
T ∈ B_k(M; ℤ/p). Hence B_k(M; ℤ/p) is open and closed in Z_k(M; ℤ/p) for the flat topology: a
cycle T with F_M^p(T − ∂U₀) < ν is ∂(U₀ + S) for the filling S of the cycle T − ∂U₀, and a cycle
in the closure of B_k(M; ℤ/p) lies within flat distance ν of one of its elements. This is the
mod-p form of G4a's small-cycle filling and class-closedness on compact regions.

Route: if F_M^p(T) = 0 then T = 0, F_M^p being a metric (G4h), and S = 0 serves. Otherwise, by
the definition of F_M^p (G4e, with G4c's flat norm), T is the class of A + ∂B for
integer-rectifiable A and B on M with M(A) + M(B) < 2F_M^p(T), and A is then a k-cycle modulo p,
since ∂A ≡ ∂T = 0. For k = 0 take ν ≤ 1/2: a 0-chain modulo p of mass less than 1 is 0, a point
mass mδ_x having mass modulo p dist(m, pℤ) (G4e), so S = B serves. For k ≥ 1 identify M with
its image under a smooth embedding in a Euclidean space ℝᴸ with injective differential (Mathlib's
`exists_embedding_euclidean_of_compact`). As M is compact, its Riemannian metric and the metric
induced from ℝᴸ are comparable, so the masses modulo p of k- and (k + 1)-currents on M computed
with the two metrics differ by factors depending only on M, k and the embedding, which C and ν
absorb. Prove the isoperimetric inequality modulo p in ℝᴸ: a k-cycle modulo p of mass modulo p
at most 1 is
the boundary modulo p of an integral (k + 1)-current modulo p of mass modulo p at most
`C(L, k) M^p(A)^((k+1)/k)`, supported within distance `C(L, k) M^p(A)^(1/k)` of spt^p A (G4g),
by the deformation theorem for flat chains modulo p, with M^p in place of M, proved as a step of
this section by running G4a's deformation theorem with the masses modulo p of G4e. The
nearest-point retraction onto M, smooth on a neighbourhood of M (Tau Ceti's
`TauCeti.exists_contMDiffOn_nearestPoint_retraction_of_injective`), then carries the filling,
which lies in that neighbourhood once ν is small, into M, multiplying its mass by at most the
(k + 1)-st power of its Lipschitz constant on a compact neighbourhood of M (G2), and
`M^p(A)^((k+1)/k) ≤ M^p(A)` once
M^p(A) ≤ 1. For p = 2 and k = dim M − 1 this is Almgren's isoperimetric lemma (*The homotopy
groups of the integral cycle groups*, Topology 1 (1962), Theorem 2.4), in the form Marques–Neves
use it (*Existence of infinitely many minimal hypersurfaces in positive Ricci curvature*,
Section 3.1).

*Needs:* G2, G4a, G4c, G4e, G4f, G4g, G4h, and G4l (in the second Check); Mathlib
`exists_embedding_euclidean_of_compact`; Tau Ceti
`TauCeti.exists_contMDiffOn_nearestPoint_retraction_of_injective`.

Checks:
- For k = 0 the constant is C = 2: T is the class of ∂B with M(B) < 2F_M^p(T).
- On M = S¹ with k = 0 and p = 2, let x and y be at arc distance d < 1. Then F_M²(δ_x + δ_y) = d:
  the shorter arc gives ≤, and in a decomposition of mass less than 1 the 0-dimensional part
  vanishes, so the 1-dimensional part has odd multiplicity on one of the two arcs. The class
  bounds two arcs modulo 2, of lengths d and 2π − d, which differ by [[S¹]] as G4l says; only the
  shorter one satisfies the bound once (C + 1)d < 2π.
- On the flat torus M = ℝ²/ℤ² with k = 1 and p = 2, the class of the closed geodesic
  γ = (ℝ/ℤ) × {0} is a cycle with F_M²([[γ]]) = 1 that is not a boundary. The projection
  π(x, y) = x onto the circle ℝ/ℤ is 1-Lipschitz and π_♯ of a 2-current is 0 there, so a
  decomposition [[γ]] ≡ A + ∂B gives π_♯A ≡ [[ℝ/ℤ]] modulo 2, hence M(A) ≥ M²(π_♯A) = 1, and
  [[γ]] ≡ ∂S would give [[ℝ/ℤ]] ≡ ∂π_♯S = 0. So on this torus the theorem holds only with ν ≤ 1:
  the smallness of F_M^p(T) cannot be dropped.

## G5. Plateau and homological minimizers

For a compactly supported integral (k−1)-boundary B with a nonempty filling class,
construct mass-minimizing integral fillings in Euclidean space. Prove competitors
can be confined to a common compact convex trap by a mass-nonincreasing Lipschitz
projection fixing B, with the empty-boundary case separate, and apply G4.
On a finite-dimensional real inner product space, with Tau Ceti's compactly supported
integral currents, this existence theorem is `exists_massMinimizing_integralFilling`.
The k=1 boundary has augmentation zero; arbitrary integral 0-currents do not all
bound. Prove support, boundary, infimum attainment, lower semicontinuity and
invariance under isometries/scaling. Do not state that every cycle bounds on an
arbitrary manifold.

For this confinement, after G4's closure theorem construct the extension of G2's
pushforward to **finite-mass normal currents in complete Euclidean space** under
a globally Lipschitz map, even when that map is not proper on the support.
Choose radial cutoffs χ_R=1 on B_R, supported in B_(2R), with
`|dχ_R|≤C/R`. The already-constructed compact-support pushforwards of χ_R T
are Cauchy in mass; their boundaries converge to the pushforward of ∂T because
`∂(χ_R T)=χ_R ∂T−T⌟dχ_R` and the extra term has mass at most
`(C/R) M(T⌞(B_(2R)\B_R))`, before the appropriate Lipschitz power.
Use finite mass of both T and ∂T to prove cutoff independence, boundary
naturality and `M(f_*T)≤Lip(f)^k M(T)`, with the degree-zero boundary separate.
For integral currents use a.e. integral ball restrictions and choose radii in
[R,2R] by coarea so their slice boundary errors are bounded by the same vanishing
annular mass/R estimate. Their pushforwards are integral, and G4 closure identifies
the same limit as integral; smooth real cutoffs are not claimed to preserve
integrality. Prove composition and agreement with G2's proper-support definition.
For a convex projection, Lip≤1 and it fixes B, so this extension preserves the
boundary and does not increase mass, giving equality of confined and unconfined
infima. Completeness of this Euclidean source and finite mass/boundary mass are
part of this adapter: G2's general incomplete-source properness/support conditions
remain in force. No arbitrary noncompact homology constraint is transported
without its own constraint-preserving map and proof.

On a compact Riemannian manifold construct minimizing integral representatives
of each fixed integral homology class. Pin the trapped versions as separate
theorems. Let K be a compact locally Lipschitz neighborhood retract in M,
let B be an integral boundary supported in K, and supply T₀ supported in K
with ∂T₀=B. Minimize both over the fixed-boundary class
`{T′ : support T′⊆K, ∂T′=B}` and over the fixed integral-homology class
`{T′ : support T′⊆K, T′−T₀=∂Q for an integral Q supported in K}`.
The latter condition implies the fixed boundary. Prove constraint closedness
under G4b convergence using G4a's small-cycle fillings **in K**, obtained from
the supplied retract/contraction bounds; weak closure of ∂T=0 alone is insufficient.
Include nonzero-class nontriviality and positive minimum mass, integer multiplicity
and the degree-zero/augmentation cases. The compact manifold case is K=M.

For a noncompact ambient M these fixed compact traps give the same existence
theorems. A theorem minimizing over a larger unconfined class must include an
actual mass-nonincreasing confinement map into this class which preserves the
specified boundary/homology constraint; prove equality of infima through that map.
G7's exhaustion theorem supplies local limits instead of presuming unconfined
mass infima are attained. A trap-constrained minimizer is locally minimizing
only where its admissible competitors stay in the trap; barriers provide the
additional support conclusions.

Define local area minimization by comparisons with `T+∂Q`, Q an integral current
of one higher dimension with compact support in a relatively compact variation
domain; compare masses on a region containing the changed support. Prove locality,
restriction and the implication from the homological minimizers above. For
**k≥1**, prove agreement with fixed-boundary minimization on sufficiently small
contractible balls for competitors agreeing outside a compact subset of the ball:
the difference is a compactly supported k-cycle, and the local cone/homotopy
operator fills it inside the ball. This comparison is interior to any admissible
trap, not a claim that all manifold cycles bound.

For **k=0** retain the ordinary differential `∂_0=0`. The corresponding
fixed-boundary comparison must also impose **equal augmentation** on the compactly
supported difference. Prove that the degree-zero cone formula fills precisely
augmented-zero differences. The augmentation is evaluated against a smooth cutoff
equal to1 near the changed support and is independent of that cutoff; no constant
noncompact test is inserted into the LF domain. Retain ordinary H_0, relative
homology and all degree-zero targets. For the rank-one integral local-system
version in G3, trivialize over this ball and impose vanishing of the transported
coefficient sum; the zero condition is independent of the trivialization.

As an acceptance regression, for p in an interval of ℝ, the point current δ_p
is minimizing against every compactly supported boundary perturbation: its
augmentation remains1, so the mass is at least1. The current0 has the same ordinary
boundary and agrees outside the interval, but has mass0 and different augmentation.
It is excluded from the equal-augmentation class, not from the ordinary current
complex. The homotopy/product formula makes smooth compactly supported variations
admissible; their first variation and smooth stability consequences are proved in
G6, not assumed here. No positive-mass or Morse comparison theorem is an input
to these existence results.

## G6. First variation, normal stability and interior regularity

The headline is [G6.6](#g66-interior-regularity-through-ambient-dimension-seven).
The following subitems share the G1–G5 current carrier. Each gives a theorem or
comparison that can be claimed and checked on its own.

### G6.1. Intrinsic varifolds and variation

*Needs:* G1–G2; G5 admissible flow variations; Calib C1; TopK T1.5;
Riem R5a/R5b; PDE C13 for smooth one-sided comparison.

Construct the associated mass/tangent-plane measure of an integral current, on the
Grassmann bundle. Construct its unoriented fibre from Calib C1's
finite-dimensional inner-product oriented carrier, using only its topological/
frame-quotient construction, by quotienting by
orientation reversal (including the two degree-zero orientation rays). Compare
this quotient with TopK T1.5 transported along a chosen linear isometry; prove
isometry independence through its actual orthogonal-group action and chart
transition laws. Derive compactness from orthonormal-frame quotients before
using it for the Grassmann bundle.
Give the auxiliary rectifiable varifold's restriction, weight, integer multiplicity,
weak measure convergence and pushforward API needed by this proof. Prove the
Grassmann bundle is compact over compact base regions and establish the Radon
compactness/local tightness comparisons. This auxiliary theory is constructed here;
a measure on M alone is not a tangent-plane varifold.

Define weak first variation under compactly supported smooth ambient flows. Prove
its tangent-divergence formula, metric/change-of-chart laws and agreement with
Riem R5a on a smooth current, with multiplicity. Prove local minimizers are
stationary.

Prove the smooth-current/minimizer first-variation comparison. On a
smooth minimizing sheet, transport the R5b normal Hessian via R5a.1 and
deduce its nonnegativity from local minimality.

Consume Riem R5a.1's C² relative volume and R5b's normal second variation,
hypersurface Jacobi operator, full-scalar Gauss equation and full-scalar stability
inequality on the same smooth normal bundle. For a two-sided regular minimizing sheet
with unit normal ν, use their normalization
`L=Δ⁺−(|A|²+Ric_N(ν,ν))` and `Q(φ,ψ)=∫φ Lψ`; the trace-mean-curvature
linearization is `−Lφ`, with averaged version `−Lφ/m` for m>0. R5b's full-scalar
Gauss identity gives the stability inequality

`∫(2|∇φ|²+Scal_Σ φ²) ≥ ∫(Scal_N+|A|²)φ²`.

Transport these smooth formulas to the regular current support with its integer
multiplicity and native mass/volume comparison. On each relatively compact
smooth domain of the regular sheet, use R5b's W¹,²₀ form extension, boundary
H² estimate and Dirichlet-domain identification to identify the
Dirichlet realization and deduce nonnegative spectrum from minimizing stability.
This is an application of the single R5b operator, not another Jacobi construction.
For one-sided sheets use normal sections or deck-odd scalar tests on the normal
cover. All variations here are compactly supported in the interior. In dimension
2, Scal_Σ=2K gives the surface coefficient 1/2 after dividing the displayed
inequality by 2.

Own the strong one-sided maximum principle for smooth minimal hypersurfaces
before using it to identify coincident sheets: through local minimal graph
coordinates reduce to PDE's scalar elliptic strong maximum/comparison principle,
with the actual uniform ellipticity and common metric hypotheses. Establish the
weak tangent-divergence barrier principle needed for constrained minimizers.
G7 consumes these results rather than supplying a premise of the G6 headline.

**Check.** For a smooth embedded sheet with constant signed multiplicity `q`,
compare the variation of its current mass under a compactly supported ambient
flow with `|q|` times the variation of its induced volume. Establish the equality
for the actual mass measures and use it to transport normal stability on a
regular minimizing sheet, including the normal-section formulation on a
one-sided sheet.

### G6.2. Minimizing limits and perimeter layers

*Needs:* G6.1; G4a–G4b splicing, fillings and compactness; G5 local mass
minimization; GMT finite-perimeter structure and coarea;
GeometricMeasureTheory §7.1–§7.3 (perimeter, perimeter measure and their charts for a
Riemannian metric).

Develop density, monotonicity with actual Riemannian error bounds,
rescaling, tangent cones and rectifiable/integral limit comparisons; identify the
Euclidean blow-up metric and orientation/multiplicity normalization.

On an open U, let smooth metrics g_i converge in C∞ on compact subsets to g
on the same current carrier. Let T_i be locally integral currents, locally
minimizing for g_i, with ∂T_i=0 in U and locally uniform mass bounds. After the G4b local subsequence,
prove the limit is locally minimizing and its mass measures converge against
compactly supported continuous tests. Use G4a splicing/fillings and minimality
to prove this no-cancellation/mass-convergence statement; weak convergence
alone is insufficient.

Use GMT’s finite-perimeter structure to build the current-to-perimeter
comparison, orientation and minimizing-set localization. In a relatively
compact chart ball on which a locally integral current T of codimension one is locally
minimizing with ∂T = 0, construct the local integer BV height of T and show that each
superlevel boundary is a minimizing perimeter layer. Construct a finite family
of layers whose sum agrees with the current on all
test forms in a smaller ball. Prove the same chart comparisons for the smooth
metric and its rescaled metrics, with their actual pointwise comasses.

Prove the Euclidean form of this comparison for sets. Let U be an open subset of a
finite-dimensional oriented real inner product space of dimension n, let E be a Lebesgue
measurable set with locally finite perimeter in U, and let ⟦E⟧ be the restriction to E of the
n-dimensional integration current of U. Then ∂⟦E⟧ is a locally integral (n−1)-current in U
with zero boundary, carried by the reduced boundary of E with multiplicity one and oriented
by the outer normal, and its mass on every open subset of U is the perimeter of E there
(Simon, *Lectures on Geometric Measure Theory*, Theorem 14.3, p. 72, and Remark 27.7,
pp. 151–152; Tau Ceti's `Orientation.localMass_massRestrict_integrationCurrent_comp_extDerivCLM_eq_perimeter`).
Moreover ∂⟦E⟧ is locally mass minimizing in U in G5's sense if and only if
`P(E; V) ≤ P(F; V)` for every open V ⊆ U, every compact K ⊆ V and every Lebesgue measurable F
with `F ∆ E ⊆ K`. For the forward implication compare with `∂⟦F⟧ = ∂⟦E⟧ + ∂(⟦F⟧ − ⟦E⟧)`. For
the converse, a competitor is `∂(⟦E⟧ + Q)` with Q given by an integer-valued BV function q
with compact support; by the decomposition into the superlevel sets of `χ_E + q`, valid for
every integer-valued function of locally bounded variation (Simon, Theorem 27.6, p. 151; Tau
Ceti's `TauCeti.totalVariationOn_intCast_eq_tsum_perimeter`), its mass on V is at least the
perimeter in V of `F = {χ_E + q ≥ 1}`, and `F ∆ E` lies in the support of q. The theory of such sets in
the language of perimeter (density estimates, tangent and blow-down cones of sets, the
singular set and its dimension, entire minimizers, and the Bernstein problem for graphs) is
owned by MinimalConesAndBernsteinProblem, which applies G6.1 and G6.3–G6.6 through this
equivalence.

**Check.** For a sequence with varying metrics as above, identify the limit as
a locally integral minimizer and prove local weak convergence of its mass
measures. Apply this to rescalings at an interior support point to construct a
nonzero locally minimizing tangent cone with the stated oriented multiplicity.
For a perimeter layer, retain its realization as a set boundary in the limit.

### G6.3. Excess decay and graphical ε-regularity

*Needs:* G6.2; PDE B.8, A.7 and C.12–13; the native covering and differentiation
theorems.

Use PDE C.12–13 explicitly for harmonic mean-value/regularity and maximum
principles. Consume PDE B.8's maximal-function theorem with its measure hypotheses and
native Vitali/Besicovitch coverings for the Lipschitz-approximation selection
estimates; construct the actual geometric selection and bounds here before
the excess-decay argument.

Establish blow-up compactness, Caccioppoli/excess and height estimates, Lipschitz
approximation, harmonic approximation, excess decay, ε-regularity and
C1,α graphical representations.
For harmonic approximation, control the normalized squared error against the
harmonic approximant on a smaller region, with quantitative control of the
region omitted by Lipschitz selection. Use the harmonic estimates and the
reverse inequality for the tilt to prove excess improvement on a fixed smaller
scale, including a metric error that decays upon rescaling. Iterate the
improvement while tracking the change in comparison planes.

**Acceptance theorem.** In ambient dimension `m+1`, for `m ≥ 1`, consider the
multiplicity-one boundary current of a locally perimeter-minimizing set in a
smooth metric `g` on the Euclidean unit ball. Write `ω_m` for the volume of the
unit `m`-ball. Assume `0` is in the support, `g(0)` is the Euclidean metric, and
`‖g−Id‖_{C²}`, the tilt excess relative to a linear `m`-plane `P`, and the upper
mass-ratio excess `‖T‖_g(B₁)/ω_m−1` are below the smallness threshold. The tilt
excess here is the integral on `B₁` of the squared operator norm of the difference
between the Euclidean projections onto the approximate tangent plane and `P`,
against Euclidean current mass. Produce dimension-dependent `ε>0`, `0<α<1`
and `0<ρ<1/2` for which these bounds with threshold `ε` give a single `C^{1,α}`
graph over the `ρ`-disk in `P`, in its height-`ρ` cylinder. Identify the whole
current there with the oriented graph current of multiplicity one, oriented
by the set. For the graph function `u`, bound
`ρ⁻¹‖u‖_∞ + ‖Du‖_∞ + ρ^α[Du]_{C^{0,α}}` by a dimension-dependent modulus tending
to zero with the tilt excess, the positive part of the upper mass-ratio excess,
and the metric error. For radius `r`, state the equivalent inputs with the
rescaled metric and the `r⁻ᵐ` normalization. Prove that convergence to a
multiplicity-one plane in G6.2 supplies the smallness hypotheses on an interior
scale. Simon (*Lectures on Geometric Measure Theory*, Theorem 23.1, p. 120, under the
hypotheses 22.4, p. 114) proves the corresponding Euclidean theorem for rectifiable varifolds
of multiplicity near one whose generalized mean curvature lies in Lᵖ, p > m.

### G6.4. Smooth regularity of minimizing graphs

*Needs:* the graph and its weak area equation from G6.3; PDE A.7, B10, C13,
E25 and E26. The analytic upgrades can be proved on their stated scalar inputs.

Use PDE A.7's Hölder carriers. For a C1,α minimal graph first prove the
interior W²,² estimate by quasilinear difference quotients, using the uniform
convexity of the area integrand in its bounded-slope regime. Rewrite its equation
in strong nondivergence form with C0,α principal coefficients and right-hand side.
Define `W^{j,p}_loc(Ω)` and `C^{j,α}_loc(Ω)` using membership after restriction
to every open V with compact closure contained in Ω, in PDE A's same domain
Sobolev/Hölder carriers. Include restriction, overlap and derivative compatibility.
Prove finite-cover gluing: membership on balls forming a finite cover of V̄ inside
Ω implies membership on V. Use a smooth partition of unity for Sobolev derivatives;
for Hölder seminorms use a Lebesgue number δ for close pairs and
`2 sup|Dʲu| δ^(−α)` for pairs separated by at least δ. These are local versions
of the same spaces, not new weak-derivative definitions.
Prove C² functions belong to `W^{2,p}_loc` for every finite `1≤p<∞`, with matching
classical/weak derivatives. Consume native
`TauCeti.hasWeakFDerivOn_of_differentiableOn` at each derivative stage and the
native Sobolev constructors; bounded derivatives on compact subsets supply the
local Lᵖ bounds.

Construct `strongSolution_interiorSchauderUpgrade`: on a Euclidean open set of
dimension m≥1, for `0<α<1`, symmetric locally uniformly elliptic
`aⁱʲ∈C^{k,α}_loc`, `f∈C^{k,α}_loc` and continuous `u∈W²,²_loc` satisfying
`aⁱʲDᵢDⱼu=f` a.e., prove `u∈C^{k+2,α}_loc` for every integer k≥0. Build the
following analytic steps explicitly, using PDE's estimates and solvability as
inputs rather than assuming they already assert this qualitative upgrade.

- Consume PDE C13's single generic strong-solution ABP/contact theorem and export
  its instance `strongSolution_abp_maximumPrinciple` on a positive-radius ball B
  in ℝᵐ, m≥1. For measurable symmetric `λI≤a≤ΛI`, `0<λ≤Λ`, and
  `w∈W^{2,m}_loc(B)∩C⁰(B̄)` satisfying `aⁱʲDᵢDⱼw≥g` a.e. with
  `g⁻∈Lᵐ(B)`, obtain
  `sup_B w≤sup_∂B w⁺+(C_m/λ)diam(B)‖g⁻‖_{Lᵐ(B)}`.
  The generic convex envelope/contact set, gradient-image inclusion,
  determinant/ellipticity bound, GMT G2 area estimate and Sobolev approximation
  are owned by PDE C13, not constructed a second time here. Match its sign by
  applying the lower-bound formulation to −w, with the same λ and actual
  Lebesgue/Lᵐ norm; track the ball dilation and dimension-only constant C_m.
  If the chosen supplier formulation requires an explicit localization adapter,
  own only that adapter: for ε>0 the set
  `{w≥sup_∂B w⁺+ε}` is compactly contained in B. On a neighborhood of its
  relevant contact pieces the local W²,ᵐ hypotheses give the supplier's
  approximation inputs; extend by cutoff there, apply its compact contact
  inequality, and let ε↓0. Prove the estimates independent of the cutoff and
  exhaustion; do not assume the positive part of a W²,ᵐ function is itself
  W²,ᵐ. No new convex-envelope, area or generic ABP engine is assigned to GC.
  Apply both signs with g=0 to deduce uniqueness for boundary-zero strong
  homogeneous solutions with p≥m, using local finite-volume inclusion when p>m.
  This is the named non-divergence comparison used below, with precisely the
  local-Sobolev/continuous-boundary solution class just stated.
- Construct `constCoeffHessianOperator A₀ p`, abbreviated R_A₀, as a bounded
  linear map from scalar Lᵖ to matrix-valued Lᵖ using PDE B10's singular-integral
  bounds and its **non-divergence Calderón–Zygmund** constant-coefficient theorem
  (PDE E26, §5.7). For a symmetric positive-definite A₀ its multiplier is
  `ξᵢξⱼ/(A₀ξ·ξ)` away from ξ=0, with value zero there, using the fixed PDE
  Fourier convention. Prove its Lᵖ bounds for `1<p<∞`, real-valued restriction,
  Hessian/inverse identity for compactly supported W²,ᵖ functions,
  coordinate-change comparison and agreement on intersections of Lᵖ spaces.
  Localize `ηu` on a ball where `sup|a−A₀|` is below both the Lᵖ and Lᑫ
  contraction thresholds. For `h=D²(ηu)`, write the actual equation
  `h=R_A₀[χ_B(A₀−a):h+g_η]`, where
  `g_η=ηf+2aⁱʲ(Dᵢη)(Dⱼu)+u aⁱʲDᵢDⱼη`, extended by zero outside B.
  When g_η lies in Lᵖ∩Lᑫ, Neumann iteration converges in both spaces;
  compatibility and uniqueness of the Lᵖ fixed point identify the Lᑫ limit
  with h. Use PDE A's Sobolev embeddings for the cutoff terms involving u,Du,
  and iterate exponents on nested balls, including the p=m case, to reach every
  finite `1<q<∞` from p=2. Export `strongSolution_interiorW2pUpgrade`:
  for continuous symmetric locally uniformly elliptic a, finite `1<q<∞`,
  `f∈Lᑫ_loc` and `u∈W²,²_loc` satisfying `a:D²u=f` a.e., prove
  `u∈W²,ᑫ_loc`. For q≤2 use local finite-volume inclusion; for q>2 the
  iteration stops at q. No W²,ᵖ Dirichlet theorem is assumed here.
- On a smaller ball use PDE's **non-divergence Schauder/classical Dirichlet**
  theorem (PDE E25, §5.6) for `C^{2,α}` Dirichlet solvability with smooth
  approximations of the continuous boundary data. Apply the consumed ABP theorem
  with g=0 to both signs of the difference of classical approximants; their
  sup-norm difference is bounded by that of the boundary data. This and the same
  non-divergence interior estimates give a `C^{2,α}_loc` solution with those boundary
  values. The strong-solution ABP instance above identifies it with u. Prove the
  approximation, compactness and localization steps, using native Arzelà–Ascoli
  for the functions and derivatives on smaller compact balls and preserving the
  α-seminorm by its pairwise difference inequality at limits. This gives k=0.
- For higher orders use coordinate difference quotients on nested interior balls:
  `aⁱʲDᵢDⱼ(δ_hu)=δ_hf−(δ_haⁱʲ)DᵢDⱼu(·+h)`.
  The same non-divergence Schauder interior estimates bound the quotients uniformly
  in `C^{2,α}` when a,f are `C^{1,α}`. Pass to the derivative limit, retaining the
  α-seminorm bound; iterate this difference-quotient argument at each order. Do not
  assume a differentiated solution already has the Sobolev regularity one is proving.

Apply the upgrade first at k=0 to the C1,α graph after the geometric W²,² step.
Its C2,α regularity makes `aⁱʲ(x,u,Du)` and the geometric forcing C1,α; repeat
with the higher-order theorem to obtain C∞.
Construct the geometric weak-to-strong
and coefficient/forcing comparisons, including the ambient metric terms,
in these same chart Sobolev and Hölder spaces.
The geometric iteration and nonlinear graph estimates are targets, not an
uncited consequence of a scalar linear PDE theorem.

**Check.** Starting with a `C^{1,α}` minimizing graph in a smooth ambient
metric, prove classical `C^∞` interior regularity on its graph domain, with the
coordinate mean-curvature equation and the same induced geometric data. The
first differentiability gain is the `W²,²_loc` conclusion on the weak graph.

### G6.5. Minimizing-cone descent and flatness

*Needs:* G6.1 normal stability; G6.2 minimizing tangent cones and perimeter
layers; G6.3–G6.4 regularity from multiplicity-one planar limits; RiemannianGeometry
R5a Gauss and Codazzi equations.

Prove Simons’ identity and inequality with the chosen curvature and `B` signs.
For a Euclidean locally mass-minimizing codimension-one integral cone `C`
with `∂C=0` and dimension at least two, take any tangent current cone `D`
at a nonzero support point `p` of `C`. With `v = p/‖p‖` and the orthogonal identification
`(t,y) ↦ tv+y`, construct a locally integral cycle `S` on `v⊥` and identify `D`
with the oriented product `⟦ℝ⟧ × S` as a current. Identify the associated weight
and tangent planes, prove conicality of `S`, and prove local mass minimality of
`S` by lifting compact integral competitors on long bounded intervals with the
end corrections controlled. When `D` comes from a minimizing perimeter layer,
recover the corresponding perimeter layer in the transverse space. Simon (*Lectures on
Geometric Measure Theory*, Lemma 35.5, p. 205) splits a minimizing cycle that is invariant
under the translations along a subspace as the product of that subspace with a minimizing
cycle, conical when the first is a cone; the argument for the invariance of `D` along `v`
is in his proof of Theorem A.4, p. 259.

**Check.** Under the product identification a plane containing `v` gives its
oriented transverse plane with the corresponding multiplicity. For the
classification, start with the one-dimensional hypersurface case and induct on
ambient dimension. At nonzero support points of a multiplicity-one minimizing
boundary cone, apply lower-dimensional flatness to the transverse cone, then
G6.3–G6.4 to obtain regularity away from the vertex. Use stability on the cone’s
regular part in Simons’ rigidity theorem for cones with smooth link, through
hypersurface dimension six. Use perimeter layers and their local comparisons to
show that every nonzero boundaryless minimizing integral hypercone through
ambient dimension seven is a hyperplane with constant integer multiplicity.

### G6.5a. Strictly minimizing cones

Let n ≥ 1 and let C be a locally integral n-current in ℝ^(n+1) that is a cone (G4i), has
∂C = 0 and is locally mass minimizing in G5's sense: an area-minimizing hypercone, as in
G6.5. Write B_r for the open ball of radius r about 0. C is **strictly minimizing** when
there is c > 0 with

`M(S) ≥ M(C⌞B₁) + c εⁿ`

for every ε ∈ (0,1) and every compactly supported integral n-current S on ℝ^(n+1) with
∂S = ∂(C⌞B₁) and spt S ∩ B_ε = ∅. Here C⌞B₁ is G1's Borel restriction, and its boundary
is G2's slice of C by |x| at 1, an integral current because the slices of the cone at all
radii are dilates of one another and G2 makes almost all of them integral. The
competitors carry integer multiplicities and orientations, as C does. Simon (*A
Liouville-type theorem for stable minimal hypersurfaces*, 1.12, p. 4) states the corresponding
condition for a cone with an isolated singularity, with smooth competitors in B₁ ∖ B_ρ for
ρ ∈ (0, 1/2].

*Needs:* G1, G2, G4i, G5.

Checks:
- Asking the inequality only for ε below some ε₀ ∈ (0,1) gives the same notion: a
  competitor for ε ≥ ε₀ is one for ε₀, so c ε₀ⁿ serves as the constant for every
  ε ∈ (0,1).
- The condition is dilation invariant: x ↦ λx carries C⌞B₁ to C⌞B_λ and competitors
  avoiding B_ε to those avoiding B_(λε), multiplying masses by λⁿ, so it reads
  `M(S) ≥ M(C⌞B_λ) + c (λε)ⁿ` at every scale λ > 0 with the same c.
- Requiring also spt S ⊆ B̄₁ gives the same notion: the nearest-point retraction π onto
  the closed ball B̄₁ is 1-Lipschitz and the identity on B̄₁ ⊇ spt ∂S, so π#S is a
  competitor with M(π#S) ≤ M(S) and spt π#S ⊆ B̄₁ ∖ B_ε. Without the avoidance condition
  no c > 0 works, C⌞B₁ itself being a competitor.

### G6.6. Interior regularity through ambient dimension seven

*Needs:* G6.1–G6.5. Use cone flatness on the minimizing perimeter layers, then
use one-sided comparison to identify sheets of nested layers that meet. Retain
the sign and local constancy of the resulting integer coefficient.

Prove `locallyMinimizingIntegralHypersurface_regular`: for a locally integral
(n−1)-current T in a smooth Riemannian n-manifold, locally minimizing as in G5,
with ∂T=0 on U and **2≤n≤7**, every point of `support T ∩ U` has a neighborhood
on which T is a nonzero constant integer multiple of the integration current of
a smooth embedded minimal hypersurface. Retain chart/metric regularity, locality,
orientation, integer multiplicity and the equality of weight/area. Smooth sources
of dimension 0 give the elementary ambient 1 case separately. Prove the normal
orientation/two-sidedness conclusion when the ambient orientation and current
orientation supply it; without ambient orientability retain the normal-line or
orientation-cover formulation. G7 constructs the minimizing singular Simons cone in ambient 8 as the
sharpness theorem; this headline does not assume its minimality as an example. Higher-codimension integral/calibrated currents are not covered.

An arbitrary stable integral varifold is not a minimizing current. Any stable-varifold
regularity theorem used in the proof must have its structural/no-classical-singularity
hypotheses explicitly proved for the objects to which it is applied.

### G6.7. Varifolds of currents modulo p

Let T be a class rectifiable modulo p (G4f) and R₀ a reduced representative (G4e), with
carrier Γ and multiplicity θ₀. The **associated varifold** of T is the associated
tangent-plane measure of G6.1, constructed as there for the integer-rectifiable current
R₀: the image of ‖T‖^p = |θ₀| Hᵏ⌞Γ on G6.1's unoriented Grassmann bundle under
x ↦ (x, Tan_k(Γ, x)), with integer multiplicity |θ₀| ≤ p/2 and weight ‖T‖^p. Prove that it
does not depend on the choice of R₀, by G4e's comparison of reduced representatives; it
forgets orientation, and for p = 2 its multiplicity is one on the set where the
multiplicity of a representative is odd. For currents in a Euclidean space it is the varifold
v(R₀) of De Lellis–Hirsch–Marchese–Stuvard (§3), R₀ being a representative modulo p in the
sense of their (4.1).

*Needs:* G4e, G4f, G6.1.

Checks:
- For a nondegenerate k-simplex σ and an integer m, the class of m[[σ]] modulo 2 has the
  multiplicity-one varifold of σ when m is odd and the zero varifold when m is even,
  whereas G6.1's varifold of the integral current m[[σ]] has multiplicity |m|.
- Modulo 3 the class of 2[[σ]] has the reduced representative −[[σ]], so its varifold is
  the multiplicity-one varifold of σ, as for the class of [[σ]]: the varifold forgets the
  sign of the reduced multiplicity.

## G7. Barriers, smooth convergence and application comparisons

Let K be the closure of a relatively compact smooth domain in an n-manifold,
n≥2, with smooth outward unit normal ν and
`⟨tr B_(∂K),ν⟩<0` everywhere. For a G5 fixed-boundary or fixed-homology
minimizing (n−1)-current supported in K, prove
`support T ∩ ∂K ⊆ support(∂T)`. If the prescribed boundary lies in int K,
derive a positive collar distance of the compact support from ∂K. Use the
weak one-sided barrier/maximum principle and actual admissible inward variations;
strict inward mean curvature has the sphere sign `−(n−1)/r`. Construct the
barrier vector field with an appropriate monotone reparametrization φ(d) of
signed distance, controlling planes with a normal component; negative mean
curvature only controls the tangential trace of Hess d and is not by itself
a bound on every (n−1)-plane. Identify prescribed
boundary currents from their smooth/collar data. A collar of the ambient trap is
not a smooth collar of its Plateau minimizer. General prescribed-boundary
regularity is outside this interior package; the smooth-limit regions below
stay away from the current boundary.

Own `minimizingHypersurface_smoothLocalLimit`: for smooth g_i→g in C∞_loc on U,
2≤n≤7, locally integral (n−1)-currents locally minimizing for g_i with ∂T_i=0 in U and
uniform local mass bounds have, after subsequence, the integral limit and Radon
mass convergence proved in G6. On each relatively compact coordinate patch of
a nonzero regular limit sheet, prove graphical/sheet convergence with total
integer multiplicity equal to that sheet's multiplicity, and C∞ convergence
of the graphs after local labeling. The multiplicity-one case gives a single
graph; no global labeling is asserted on a nontrivial normal cover. Establish
the curvature, area, height and sheeting estimates that yield this conclusion.
If the limit is zero, use monotonicity and mass convergence to prove supports
eventually avoid every compact subset. Transport induced metrics, normal
orientations and the smooth stability inequality. Uniform ambient metric/curvature
and boundary-distance bounds must be explicit in the estimates.

Give the exhaustion version on U_j increasing to M, with compact subsets
contained in U_j away from ∂T_j for all sufficiently large j, smooth local metric
convergence, local mass bounds and local minimizing comparisons there. Construct
the diagonal subsequence and compatibility of restrictions/slices, and conclude
the same local minimizing, regularity and stability results. A separate properness/
completeness conclusion requires the stated geometric hypotheses and proof;
it is not inferred from weak convergence.

Extend the smooth calibration comparison to rectifiable/integral currents with a
closed form of comass≤1 and the explicit integrability/support conditions.
For finite mass and the defined extended evaluation prove `T(φ)≤M(T)`;
equality holds exactly when `sgn(θ) φ(τ)=1` at ‖T‖-a.e. point of nonzero
integer multiplicity in the rectifiable representation. An equality of two
infinite quantities gives no such conclusion. For compactly supported competitors
with `T−T′=∂S`, S compactly supported integral, use a cutoff equal to one near
all three supports and closedness to prove Stokes/naturality and minimizing
comparison. For locally finite competitors require `T−T′=∂S` with S a compactly
supported integral current. Compare their finite masses on any relatively compact
open W containing `spt S`, using a cutoff equal to one near that support; outside
it the currents agree. Do not subtract infinite total masses or infer the bounding
condition from agreement outside a compact region. Compare with Calib C2–C4 on the same smooth chains
and complex calibration. This extends its competitor class; it does not supply
smoothness of a higher-codimension calibrated minimizer.

Own the ambient 8 sharpness construction as a theorem, not a presumed example.
In Rᵐ×Rᵐ with m≥4 put a=|x|², b=|y|², E={a>b} and
`Y=(−a x,b y)/sqrt(a³+b³)` away from 0, the negative of the unit field of
De Philippis–Paolini (2009, (10)–(11), pp. 238–239). Prove |Y|=1, Y is the outward
normal of E along the cone away from 0, and
`div Y=−(a−b)(a+b)((m−1)(a²+b²)−(m+2)ab)/(a³+b³)^(3/2)`, whose last factor is
nonnegative for all a,b≥0 exactly when m≥4 and is `3(a−b)²` for m=4
(De Philippis–Paolini 2009, Proposition 2.1, pp. 239–240).
Prove its local weak-divergence identity through the origin by the vanishing
small-sphere flux, and its opposite divergence signs inside/outside E.
For every locally finite-perimeter F with F∆E compactly contained, apply GMT
Gauss–Green to the smooth cutoff field `(1−η_ε)Y` with an outer cutoff equal to
one near the changed set, then let ε→0. Prove the error bound
`∫|∇η_ε|=O(ε^(2m−1))` uniformly for the competitor; a weak identity only against
smooth tests is not a Gauss–Green theorem for χ_F. This proves the
Bombieri–De Giorgi–Giusti theorem `perimeter_simonsRegion_le` (Bombieri–De Giorgi–Giusti
1969, Theorem A, p. 244): for m≥4, E, the set `simonsRegion m`, is locally perimeter
minimizing, that is, `P(E;Ω) ≤ P(F;Ω)` for
every open Ω and every null-measurable F with F∆E inside a compact subset of Ω,
where P is Tau Ceti's perimeter `TauCeti.perimeter` for Lebesgue measure
(`TauCeti/Analysis/BoundedVariation/Perimeter.lean`). For m=4, the ambient 8 case, the integral
height/BV layer decomposition then proves `∂[[E]]` minimizes against **all**
compactly supported integral-current perturbations, not only set boundaries.
With Tau Ceti's currents, `simonsConeCurrent` is `∂[[E]]` for an orientation of ℝ⁸, the
boundary of the Borel restriction `Distribution.massRestrict` to E of the integration
current `Orientation.integrationCurrent` of ℝ⁸, and `localMass_simonsConeCurrent_le` is
this minimality: for every compactly supported integral 8-current Q and every open W
containing its support, the mass of `∂[[E]]` in W is at most that of `∂[[E]] + ∂Q`.
Construct the cone's local integrality, multiplicity, smooth link S³×S³,
stationarity/stability and singularity at 0. This explicit subcalibration route
supplies the Bombieri–De Giorgi–Giusti minimality needed for the sharpness claim.

Outside this roadmap, a Morse/Hutchings consumer must construct compactified
evaluation maps and their
smooth/Lipschitz regularity, generic-face-transverse/moving-lemma domain, oriented
intersections and actual A/D/F identities after G2–G3. In particular, rank drop in
G2 must be applied to the actual tangential derivative of the evaluated geometric
chain. A Morse/Floer consumer must construct the unstable-cell CW/evaluation comparison,
half-trajectory and broken-face compactifications, determinant signs and
`AD=id`, `dF+Fd=DA−id` outside this roadmap. These are required application
extensions outside G1–G7.
Bott-current correspondences require its critical-manifold/orientation-local-system
fiber products and all boundary identities. The cascade route is a distinct
comparison and does not discharge those current formulas.

[PositiveMass §3.1](../PositiveMass/README.md) constructs the compact stable-slice
torus obstruction using G3, G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7 and R5b's full-scalar stability.
PositiveMass §3.2 owns the harmonic end capping/Kelvin transform and concave truncation, the
degree-one map to a torus and its compact positive-scalar-curvature contradiction.
PositiveMass §3.3, independent of §3.2, constructs the coordinate-plane Plateau problems and
confining barriers, AE asymptotics, induced end/mass estimates and the n=3
logarithmic cutoff, applying G3, G3a, G4–G4b, G5, G6.1–G6.5, G6.6 and G7 and G7's sheeting interface. GC supplies the
stated current and regularity interfaces, not these end or compactification
constructions. Yamabe Y7's low-dimensional lane consumes the corresponding
nonspin positive-mass result; its LCF lane uses the separate spin theorem. Their own
conclusions cannot be inputs to G1–G7.

## Dependency order and acceptance examples

The item graph is

`{native analysis, DG form/density bundles, K5a early real BundleTest LF, Calib C1 comass algebra, HopfRinow L0} → G1 form specialization/d/boundary/mass`,
`{G1, GMT G2–6, Calib C2 evaluation, HopfRinow L0, Morse M3 early smooth exhaustion} → G2`,
`{G2, AT local chart topology} → G4a`,
`{G2, G4a, Calib C2, AT/GT, DGF0 adapter} → G3`,
`{native singular chains, normalized Hausdorff measure, Lipschitz maps, Tau Ceti's barycentric subdivision of Δᵈ} → G3a chains, mass and filling volume → G3's Lipschitz subcomplex`,
`{G2, GMT G2 area, G3, G3a chains} → G3a area formula, current comparison and finiteness of filling volume`,
`{G2, G4a, G3 ordinary comparison, AT2.6/AT3, DG bundles} → G3 orientation-line coefficients → twisted constancy/intersection`,
`{native Lipschitz maps, finite Borel measures and Rademacher's theorem} → G3b metric currents → G3c integer-rectifiable and integral metric currents`,
`{G2, G4a} → G4b`, `{G3, G4a, G4b} → G5`,
`{G1, G2, G4a} → G4c integral flat chains and local flat seminorms → G4d polyhedral and flat chains with coefficients`,
`{G4c, G4d} → G4e flat chains and mass modulo p → G4f integral currents modulo p → G4g support modulo p`,
`{G3, G4c, G4e, G4f} → G4h cycle spaces`, `{G2, G4a–G4c, G4e, G4f} → G4i tangent currents and cones`,
`{G1, G2, G4b, G4c, G4e, G4f, G4i} → G4j blow-down limits and tangent cones at infinity`,
`{G1, G2, G4e–G4g, G4i} → G4k regular, singular and flat singular points`,
`R5a immersion geometry → R5a.1 C²-density volume → R5a.2/R5b`,
`{PDE A Sobolev, GMT G2 area} → PDE C13 generic ABP → G6 compact-contact/local-class instance`,
`{PDE A Sobolev, B10 multipliers/non-divergence CZ} → constCoeffHessianOperator → simultaneous-exponent interior W²,p upgrade`,
`{consumed ABP instance, interior W²,p upgrade, non-divergence Schauder/classical Dirichlet} → strong-solution Schauder upgrade`,
`{G1–G2, G5, R5a/R5b, PDE C13, Calib C1 quotient topology/TopK T1.5} → G6.1`,
`{G6.1, G4a–G4b, G5, GMT perimeter} → G6.2`,
`{G6.2, PDE harmonic estimates, covering and differentiation} → G6.3`,
`{G6.3, strong-solution upgrades} → G6.4`,
`{G6.1–G6.4, Riem R5 Gauss/Codazzi} → G6.5 → G6.6`,
`{G1, G2, G4i, G5} → G6.5a strictly minimizing cones`, `{G4e, G4f, G6.1} → G6.7 varifolds modulo p`,
`{G6.1, G6.2, G6.6, GT collars, Calib C2–C4 comparison} → G7`.

K5a's early real density/test foundation precedes all its PDO/elliptic/Hodge
applications and ComplexComparisonPartII C5.4's real/complex current comparison. Only
that early cut enters G1; ComplexComparisonPartII C5.4 later consumes the G1 specialization. R5b's normal Jacobi operator and its
Dirichlet realization do not require current regularity. The finite Euclidean nonproper confinement adapter uses G4
closure before G5, so its integral limit does not assume Plateau existence.

The local current homology proof uses its deformation/filling portion of G4 before
G4's compactness theorem; G4's geometric deformation construction uses G1–G2 and
AT's local chart topology, **not** the conclusion of G3. G3's global current/singular
comparison is then available for G5's homology constraint. This item-level ordering
separates deformation from compactness and prevents a G3/G4 cycle. R5a.1's early
volume lemma uses only native density/DG12 calculus and earlier immersion
geometry; it has no Calib/current-regularity input. Calib C3 consumes it.
The tangent-plane fibre uses Calib C1's general-E real subspace/Grassmannian
oriented carrier, its GC unoriented quotient, and the isometry-independent comparison with
TopK T1.5's coordinate subtype. Derive compactness from orthonormal-frame
quotients (or its finite CW structure) before Grassmann-bundle compactness. No later smooth graph-chart or
classifying-space/Bott comparison is required for this fibre construction.
C1's later smooth comparison targets also consume GenCoh G4.0b and CC C1.1a;
those comparisons are not prerequisites of its earlier
comass algebra or oriented-frame quotient topology used here. The integral
smooth-chain part of C2 uses DG/AT/GT independently of its calibration bound.
No characteristic/Bott theorem is a prerequisite of these early constructions. The ordinary Morse and Bott-current comparison consumers follow G3, whereas minimizing
regularity and PMT follow G6–G7.

Acceptance includes: point currents with integer coefficients and augmentation;
the point-versus-zero small-ball example distinguishing ordinary fixed boundary
from equal augmentation, its augmented-zero cone filling and its rank-one local-system
transport; agreement of finite Euclidean nonproper projection with proper compact
truncations and its mass/boundary limits; fixed-compact K5a/native-test evaluation,
support and LF comparison equations, including degree0 and above-dimension zero
form fibres; the ABP sign/ball-rescaling/local-class instance and two-exponent
common Hessian fixed point; interval endpoint signs, oriented cube faces and product/Koszul signs; unit disk and
sphere fundamental currents and relative connecting maps; reversal and cancellation
of two identical oppositely oriented sheets; a folded/repeated circle's parameter
mass versus current mass; tangential-rank-deficient pushforward zero; a Borel
restriction with nonintegral boundary and its a.e. slicing correction; the RP²
integral torsion class; compactly supported Plateau/homological minimizers;
escaping point-current failure of naive compactness; smooth hypersurface Gauss/stability
and normal reversal with the full-scalar coefficient; local minimizing regularity
through ambient 7 and the ambient 8 Simons cone; confined smooth stable limits and
calibration equality with multiplicity; and the R⁴ bivector
`e₀∧e₁+e₂∧e₃`, whose dual-comass mass is 2 and native Hilbert norm is √2. Each example tests the actual constructed
maps and carriers, not just abstract isomorphic groups.

## References

- H. Federer, *Geometric Measure Theory*, §§4.1–4.2 and 5.3–5.4: currents,
  deformation, compactness, existence and minimizing regularity.
- L. Simon, *Lectures on Geometric Measure Theory*, and *Introduction to Geometric
  Measure Theory*: first variation, monotonicity, tangent cones and minimizing
  codimension-one regularity; the *Lectures* (Proc. Centre Math. Anal. Austral. Nat. Univ. 3,
  1983) are cited at Theorem 27.3 (G4b), Theorems 14.3 and 27.6 and Remark 27.7 (G6.2),
  Theorem 23.1 with 22.4, Lemma 35.5 and Theorem A.4 (G6.3, G6.5).
- L. Ambrosio and B. Kirchheim, [*Currents in metric spaces*](https://www.mis.mpg.de/publications/preprint-repository/article/2000/issue-21):
  metric-functional/Euclidean comparison and closure/boundary rectifiability;
  Definitions 2.2–2.6, 3.1, 3.4 and 4.2, Example 3.2, Lemma 2.9 with the remark after it,
  and Theorem 8.6: metric currents, their mass, normal, integer-rectifiable and integral
  classes, and the hypothesis on cardinals that G3b does not make (G3b–G3c); numbered as
  in MPI MiS preprint 21/2000 (8 March 2000). This roadmap's primary carrier is the classical manifold test-form dual; any
  metric-functional model used in a proof must be compared to that same carrier.
- C. Riedweg and D. Schäppi, [*Singular (Lipschitz) homology and homology of integral
  currents*](https://arxiv.org/abs/0902.3831); A. Mitsuishi,
  [*The coincidence of the homologies of integral currents and of integral singular
  chains, via cosheaves*](https://arxiv.org/abs/1304.0152): precise local-contraction
  hypotheses and comparison maps.
- E. Leuzinger and R. Young, [*Filling functions of arithmetic groups*](https://arxiv.org/abs/1710.00732v1),
  §2.4, pp. 15–17: Lipschitz chains, their mass and filling volume functions; page
  locators are to this arXiv version.
- B. White, [*Rectifiability of flat chains*](https://arxiv.org/abs/math/9907209), Ann. of
  Math. (2) 150 (1999), 165–184, §1.1, p. 168: normed coefficient groups, polyhedral chains,
  their mass, the flat norm and flat chains (G4d).
- A. Marchese and S. Stuvard, [*On the structure of flat chains modulo p*](https://arxiv.org/abs/1607.05138v2),
  Adv. Calc. Var. 11 (2018), 309–323, §2.3, (2.2)–(2.3), and §§3.1–3.3, (3.1)–(3.7): integral
  flat chains and the flat norm; congruence, flat chains, mass, support, representatives, and
  rectifiable and integral currents modulo p (G4c, G4e–G4g); numbered as in arXiv v2.
- C. De Lellis, J. Hirsch, A. Marchese and S. Stuvard, [*Regularity of area minimizing
  currents mod p*](https://arxiv.org/abs/1909.05172v3), Geom. Funct. Anal. 30 (2020),
  1224–1336, Definitions 1.3 and 7.2, Conjecture 1.5, Corollary 7.3, §3 and (4.1): regular,
  singular and flat singular points, blow-ups and tangent cones modulo p, and the varifold
  of a representative modulo p (G4i, G4k, G6.7); numbered as in arXiv v3.
- F. C. Marques and A. Neves, [*Existence of infinitely many minimal hypersurfaces in
  positive Ricci curvature*](https://arxiv.org/abs/1311.6501v2), Invent. Math. 209 (2017),
  577–616, §2.1: mod 2 cycle spaces with the flat and the mass topologies (G4h); numbered as
  in arXiv v2.
- L. Simon, [*A Liouville-type theorem for stable minimal hypersurfaces*](https://arxiv.org/abs/2101.06404v2),
  Ars Inveniendi Analytica (2021), Paper No. 5, 1.9, 1.12 and Lemma 2.9, pp. 3–6: finite
  density at ∞, strictly minimizing cones and tangent cones at ∞ (G4j, G6.5a).
- E. Bombieri, E. De Giorgi and E. Giusti, [*Minimal cones and the Bernstein
  problem*](https://eudml.org/doc/141966), Invent. Math. 7 (1969), 243–268,
  Theorem A, p. 244: for m≥4 the region `{|x|² > |y|²}` of ℝᵐ×ℝᵐ minimizes perimeter
  against compactly supported perturbations (G7).
- G. De Philippis and E. Paolini, [*A short proof of the minimality of Simons
  cone*](https://www.numdam.org/item/RSMUP_2009__121__233_0/), Rend. Sem. Mat. Univ.
  Padova 121 (2009), 233–241, (10)–(11) and Proposition 2.1, pp. 238–240: the unit
  field and the sign of its divergence for m≥4 used in G7's subcalibration route.
- N. Wickramasekera, [*A general regularity theory for stable codimension-one integral
  varifolds*](https://annals.math.princeton.edu/2014/179-3/p02): structural hypotheses
  for a stable-varifold proof route; they are not removed here.
- M. Hutchings, *Lecture notes on Morse homology (with an eye towards Floer theory)*:
  geometric-chain comparison and Bott-current consumers; the analytic Morse/Bott
  construction itself remains with HeegaardFloer/MorseTheory.
