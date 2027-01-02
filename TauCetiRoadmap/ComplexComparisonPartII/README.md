# Roadmap: complex comparison, part II — coherent, de Rham–Betti and étale comparison

**Summary.** A complex algebraic scheme X has an analytification X^an: a complex analytic space
whose underlying space carries the classical topology. Coherent, de Rham and étale cohomology each
have an algebraic version on X and an analytic or topological version on X^an, and under suitable
hypotheses the classical comparison theorems say that the two agree. This roadmap constructs complex
analytic spaces, nilpotents included, and the analytification of complex schemes and algebraic
spaces. It then proves the comparisons, each through a named canonical map. Unless a
statement names another base, schemes are locally of finite type over ℂ.

The first theme is Serre's GAGA, in Grothendieck's form. For a proper morphism f : X → Y of complex
schemes and a coherent sheaf F on X, the canonical map from `(R^q f_* F)^an` to `R^q f^an_* F^an` is
an isomorphism for every q ≥ 0. Y need not be proper, nor even quasi-compact. On a proper
complex scheme or algebraic space of finite type, analytification is an equivalence between coherent
algebraic and coherent analytic sheaves. Properness cannot be dropped: on the affine line the
analytic function exp(z) is not algebraic.

The roadmap proves Remmert's theorem: under a proper holomorphic map of finite-dimensional analytic
spaces, the image of a closed analytic subset is closed analytic. With the image theorems and GAGA it
proves Chow's theorem with nilpotents. Every closed analytic subspace of projective space defined by
a coherent ideal, radical or not, is the analytification of a unique closed subscheme. GAGA also
algebraizes maps. If X is a proper scheme over ℂ and Y a separated scheme of finite type over ℂ,
nilpotents allowed on both, every holomorphic map X^an → Y^an comes from a unique morphism X → Y;
Y need not be proper.

The second theme is de Rham cohomology. For a smooth proper scheme X over ℂ, projective or not,
Grothendieck's theorem gives a canonical ℂ-linear isomorphism `H^q_dR(X/ℂ) ≅ H^q_sing(X^an, ℂ)` for
every q ≥ 0, natural in X. Its proof combines a form of GAGA for complexes whose differentials are
differential operators with two analytic theorems. The holomorphic Poincaré lemma says that on a
coordinate ball of a complex manifold every closed holomorphic p-form with p ≥ 1 is exact on a
smaller ball. The second identifies sheaf cohomology with constant coefficients in any abelian group
with singular cohomology, on every space in which each neighbourhood of a point contains a smaller
one whose inclusion is null-homotopic, Hausdorff or not. The theme continues with Hodge theory,
plurisubharmonic functions, Lelong numbers, multiplier ideals and singular Hermitian metrics on line
bundles, and Deligne's Riemann–Hilbert correspondence.

The third theme is étale cohomology. Riemann's existence theorem holds for every scheme X locally of
finite type over ℂ, singular, nonreduced or nonseparated: analytification is an equivalence between
finite étale X-schemes and finite topological covering spaces of X^an. Artin's comparison theorem
takes X of finite type over ℂ and a finite commutative ring Λ. For a bounded complex K of étale
sheaves of Λ-modules with constructible cohomology sheaves, the canonical map from the étale
cohomology of K to the cohomology of its analytification is an isomorphism. No smoothness,
properness or separatedness is assumed.

A companion Lean file states nine of the results, with proofs left open: Montel's theorem in several
variables, Schwartz's finiteness theorem for Fréchet spaces, the two analytic steps of the de
Rham comparison in forms the libraries allow, and, on open subsets of ℂⁿ, Hörmander's `L²` theorem
for `∂̄u = g` with `g` a `(0,1)`-form, its form with the datum measured by the Levi form of a smooth
weight, Skoda's division theorem, the Ohsawa–Takegoshi extension theorem and the strong openness of
multiplier ideals. Most of the others need objects missing from the libraries it is written against,
such as analytic spaces, coherent analytic sheaves, Kähler manifolds and forms of every bidegree with
distribution coefficients; the layers specify them.

The roadmap builds on ComplexKahlerGeometry, which supplies Weierstrass preparation, local Dolbeault
theory and holomorphic bundles. RealAnalyticGeometry supplies the weighted `L²` estimate for `∂̄` and
Cartan's theorems on manifolds, extended here to analytic spaces; the `L²` estimate is also extended here
to plurisubharmonic weights and singular metrics, with Skoda's division theorem, the Ohsawa–Takegoshi
extension theorem and Nadel's vanishing theorem. EtaleCohomologyFoundations supplies
Nagata compactification and the étale coefficient categories. LefschetzPencilsAndVanishingCycles uses
the Artin comparison and Riemann existence, and MotivesAndAlgebraicCycles uses the de Rham–Betti
comparison.

The first two of the nine layers build analytic spaces, analytification and coherent analytic
sheaves. The third proves Cartan's theorem B, the Cartan–Serre finiteness theorem and GAGA. The
fourth draws consequences for projective families, and the fifth proves derived GAGA for proper
algebraic spaces. The sixth proves the image theorems and Chow's theorem, the seventh is the de Rham
layer, the eighth the étale layer, and the ninth extends the weighted `L²` estimate to plurisubharmonic
weights and singular metrics, with its consequences for division, extension, multiplier ideals and the
approximation of plurisubharmonic functions.

## How to read the build

C-1 uses ComplexKahlerGeometry K3's convergent local algebra to build analytic local models, scheme and space analytification,
completed-stalk comparison and SNC coordinates, and proves the curve selection lemma for holomorphic germs. C0 puts coherent sheaf theory on the analytic spaces of §§C-1.1–C-1.2: the coherent category, ideals with nilpotents, holomorphic bundles, the analytification
functors on coherent modules of schemes and algebraic spaces and the exchange maps for higher
direct images, which every later comparison uses. C1.1–C1.8 compute coherent analytic cohomology: local and
weighted Dolbeault theory (with the Hermitian and Kähler linear algebra it needs) give Cartan's
theorem B, functional analysis gives Cartan–Serre finiteness, and Čech computations on projective
space give twist cohomology and Serre's analytic generation and vanishing. These are the analytic
half of Serre's projective comparison; C1.9 uses them to prove projective and proper coherent
GAGA. They also feed Chow's theorem in C4. C2 states the projective
consequences of GAGA that families need (projection and base change, dictionaries for ideals,
sections and bundles). C0.7 constructs coherent analytic étale descent before C1.9. C3 constructs the quasi-coherator on
the quasi-coherent derived category of an algebraic space, derived limits and proper-support
effectivity, coherent/Picard algebraicity and component/formal-parameter interfaces, and Hall's derived GAGA. C4 proves the
analytic image theorems and uses them, with EtaleCohomologyFoundations §§G.1–G.3’s compactification objects, Nagata theorem and
refinements, to algebraize analytic subspaces and
holomorphic maps out of proper schemes, and compares connected components and irreducibility of
complex schemes with those of their analytifications. C5 is the
de Rham layer, in eight parts: ordinary proper comparison (C5.1), families (C5.2), geometric Hodge
theory (C5.3), integration over analytic cycles (C5.4) with plurisubharmonic functions, Lelong numbers,
singular Hermitian metrics, multiplier ideals and smooth regularisation (C5.4a–C5.4j), logarithmic
structures (C5.5), regular
singular connections and the Riemann–Hilbert correspondence (C5.6), curves with the proper
logarithmic comparison (C5.7), and Griffiths's residue description of the Hodge filtration of a
hypersurface (C5.8). C6 develops stratified topology and topological coefficients,
Riemann existence, finite-level ordinary/compact-support/relative Artin comparison, then adic
comparison using the supplied normalized étale systems, and ends with direct images of local
systems along fibre bundles (C6.7). C6.0–C6.5 use the finite-level
foundations independently of adic realization. C7 extends the weighted estimate of C1.4 to plurisubharmonic
weights, twisted estimates and singular metrics, and proves with it Skoda's division theorem, the
Ohsawa–Takegoshi extension theorems, the coherence, restriction, subadditivity and strong openness of
multiplier ideals, Demailly's approximation, Siu's analyticity theorem and Nadel vanishing; it uses the
plurisubharmonic functions, multiplier ideals, regularisations and singular metrics of C5.4a–C5.4j.
Each layer ends with its checks and dependencies.

## Conventions

- **Analytic spaces.** A complex analytic space is an object of `ComplexAnalyticSpace`: locally
  finite complex dimension, with a uniform dimension bound only where a target explicitly requires
  one; structure sheaf locally a quotient `O_U/I` of the holomorphic sheaf of an open
  `U ⊆ ℂⁿ` by a finitely generated ideal sheaf `I`, which need not be radical. Nilpotents are never
  discarded: a closed analytic subspace is given by a coherent ideal, not by its zero set.
- **Dimensions.** The empty analytic fibre has dimension `−∞`, so the zeroth
  fibre-dimension locus in the target is the image of the map, rather than the entire base.
- **Manifolds and analytic cohomology.** Manifolds in C1, C5 and C7 are finite-dimensional,
  Hausdorff, second countable and without boundary. Strongly 1-complete spaces and the compact
  analytic spaces of C1 are Hausdorff and second countable; the coherent categories and descent
  of C0 and C3 also apply to the non-Hausdorff analytic spaces of the supplier.
- **Algebraic schemes** are locally of finite type over `ℂ` unless a target names another base;
  algebraic spaces are locally separated and locally of finite type over `ℂ`, and of finite type
  where a target says so (the quotient construction of §C-1.2, C0.7 and the proper spaces of C1.9
  and C3).
- **Compactification geometry** in EtaleCohomologyFoundations §§G.1–G.3 is over any qcqs base `S` with `f : X → S`
  separated and finite type. In Lean, finite type is `LocallyOfFiniteType f` together with
  `QuasiCompact f`, and qcqs is `CompactSpace S` together with `QuasiSeparatedSpace S`.
- **Finite and adic coefficients.** C6 uses a finite commutative ring `Λ`, killed by an integer
  `N ≥ 1`; invertibility is required only by the particular geometric input using it (over `ℂ`
  it is automatic). `Dᵇ_ctf` means bounded constructible cohomology and finite Tor amplitude,
  not just constructibility. Adic objects have coherent derived reductions at all levels and
  uniform cohomological and Tor intervals. Arithmetic fibre transport requires a specified
  family and an étale path or specialization datum.
- **Classical topology.** C6 uses the underlying space of §C-1.1's
  `complexSchemeAnalytification` on finite-type complex schemes; §C6.2's Riemann existence
  and the direct-image clauses (i)–(ii) of §C6.5 also admit schemes locally of finite type. Forgetting the ring sheaf supplies the topological carrier;
  its nilpotents remain in the analytic object. Global Hausdorff/paracompact and compact-support
  claims carry separatedness; arbitrary finite-type schemes retain the affine-local topology
  and ordinary comparison.
- **Analytification of modules.** For a scheme `X` with `φ_X : X^an → X`, and an `O_X`-module `F`,
  `F^an = O_{X^an} ⊗_{φ_X⁻¹O_X} φ_X⁻¹F`: Mathlib's pullback of sheaves of modules along the
  morphism of ringed spaces `φ_X`. It is never an independently chosen analytic module.
- **Coherence** of an analytic module means local finite presentation over a coherent structure
  sheaf (equivalently, finite type with locally finitely generated relation sheaves); Noetherian
  stalks alone do not give it.
- **Cohomology** is Mathlib's `Sheaf.H` (Ext from the constant sheaf) and the derived categories of
  sheaves of modules; Čech complexes are Mathlib's `cechComplexFunctor`, compared with derived
  cohomology through SchemeAndStackFoundations §2.2 `cech_to_cohomology`.
  DiamondsAndVStacks D0.19 uses this same general theorem on perfectoid sites; the analytic
  application here uses the general supplier directly.
- **Linearity of differentials.** Exterior derivatives, connections and differential operators are
  `ℂ`-linear (relative ones `f⁻¹O_S`-linear), never `O_X`-linear. A de Rham complex is a complex of
  sheaves of `ℂ`-vector spaces whose terms happen to be coherent `O_X`-modules; its comparison runs
  through differential operators and principal parts (C5.1), not through coherent GAGA applied to
  the differential.
- **Periods and Chern classes.** The positively oriented unit circle gives `∮ dz/z = 2πi`. The first
  Chern form of a Hermitian holomorphic line bundle is `(i/2π)Θ`; the normalised Fubini–Study form
  represents `c₁(O(1))` and integrates to `1` over a projective line. The integral first
  Chern class of a holomorphic line `L` is CharacteristicClasses C1.5's class of the
  underlying complex line, normalised so that `c₁(O(−1))` on `P¹` pairs to `−1` with the
  complex orientation; C5.4 identifies it with the connecting image of `[L]` under
  ComplexKahlerGeometry K4.P's exponential sequence `0 → ℤ → O → O^× → 0` with `u ↦ exp(2πiu)`.
- **Hermitian pairing.** Smooth bundle metrics use Mathlib's convention, conjugate-linear in
  the first slot: `h(s,t) = s* H t` in column coordinates. The pairing displayed in the Hodge
  star identity is `⟨α,β⟩ = h(β,α)`, linear in the first slot. Transport this swap when
  comparing ComplexKahlerGeometry K4's Chern connection with CharacteristicClasses C4's
  curvature forms and with K5a's geometric L² pairing.
  ComplexKahlerGeometry uses `d^c = i(∂̄−∂)`; for this roadmap's convention
  `d_c = d^c/(4π)`, hence `dd_c = (i/2π)∂∂̄`. C1.3 proves these scalar-factor
  comparisons on the supplied operators.
- **Hodge star and Laplacian.** The Hodge star on complex forms is `ℂ`-linear, defined by
  `α ∧ *β̄ = ⟨α, β⟩ vol`; complex conjugation sits in the Hermitian pairing, not in `*`. The Hodge
  Laplacian `Δ = dδ + δd` is nonnegative; on functions it is the negative of DifferentialGeometry's
  `laplaceBeltrami = div ∘ grad` (in `ℝ³`, `Δ(x₁²) = −2`).
- **Residues and monodromy.** For the connection `d + a dz/z` the residue at `0` is `a` and the
  monodromy along the positive loop is `exp(−2πia)`. Canonical logarithmic extensions use the
  residue strip `0 ≤ Re λ < 1`; tensor products of canonical extensions need integer residue
  adjustment, while the unipotent extension is tensor compatible.
- **Log structures** are monoid sheaves with a multiplicative structure map to `(O, ·)`; charts may
  send non-units to `0` (the standard log point `ℕ → ℂ`, `1 ↦ 0`). "Fine" means integral and
  finitely generated; saturation is a separate condition and is never assumed silently.
- **Lean.** The names below specify target declarations in
  `TauCetiRoadmap.ComplexComparisonPartII`, except for the explicitly supplied APIs.
  `Suggested.lean` states `montelTheorem` and `schwartzFiniteness` (C1.6),
  `holomorphicPoincare` in its stalkwise positive-degree form on Tau Ceti's smooth forms,
  `nonempty_sheafSingularComparison` (C5.1), and, on open subsets of `ℂⁿ`, `hormanderL2` and
  `hormanderL2_strict` (C7.1), `hormanderL2_leviNorm` (C7.2), `skodaDivision` (C7.6),
  `ohsawaTakegoshi` (C7.7) and `strongOpenness` (C7.12), with the definitions `IsPlurisubharmonicOn`
  (C5.4a), `IsPseudoconvex` and `dbarDistribution` (C7.1), against the pinned libraries. The geometric
  comparison targets require complex analytic spaces, analytification, algebraic-space derived
  categories, sheaf complexes of algebraic and holomorphic forms, connection complexes,
  locally constant sheaves of local systems or constructible étale coefficients
  that are not available at the pins, and the other headline targets of C7 require `∂̄` on forms of
  every bidegree with distribution coefficients, Kähler manifolds and coherent analytic sheaves;
  their statements are specified in this README, and the module docstring of `Suggested.lean`
  names, target by target, the carrier each lacks.
- **Universes.** Schemes are `X : Scheme.{u}` over `Spec (CommRingCat.of (ULift.{u} ℂ))`, and
  finite coefficient rings are `Λ : Type u`. Analytic spaces, the analytification `X^an` and its
  underlying space `T_X`, a `TopCat.{u}`, live in the same universe `u`. Étale sheaves in
  `Sheaf X.smallEtaleTopology (ModuleCat.{u} Λ)` and sheaves on `T_X` with values in
  `ModuleCat.{u} Λ` are therefore compared without lifting coefficients. The universe-zero local
  models of `ℂⁿ` are transported along `ULift` once, inside the definition of
  `ComplexAnalyticSpace`; for `u = 0`, `ULift.ringEquiv` identifies the base with
  `Spec (CommRingCat.of ℂ)`. Mathlib's `smoothSheafCommRing` requires the manifold and its
  coefficient ring to lie in one universe, and Tau Ceti's `TauCeti.holomorphicStructureSheaf`,
  which `TauCeti.holomorphicStructureSheaf.smoothSheafIso` identifies with it, is stated for a
  manifold `X : Type` only; so for complex manifolds both sheaves exist in universe zero only,
  and C1.9 states the Riemann-surface comparison on section rings in every universe. Tau Ceti's
  field of meromorphic functions and its divisor sheaves `𝒪_D` are universe-polymorphic.

## Layer C-1: Analytic local foundations

### C-1.1 Analytic local models and scheme analytification

Use Mathlib's `AlgebraicGeometry.LocallyRingedSpace` and the holomorphic commutative
ring sheaf of ComplexKahlerGeometry K3–K4. Write `HolomorphicStructureSheaf n` for that
supplied sheaf on `ℂⁿ`, using K3.0's identification of complex smooth and analytic
sections. Its RingCat version is K4's sheaf underlying `smoothSheafCommRing`.
Its stalk comparison identifies its native stalk with
K3's convergent-germ ring `ConvergentGerm n a`; its restriction, coordinate-section and
local-ring laws identify
restriction, coordinate sections and the maximal ideal with those supplied by K3–K4.
All these identifications preserve ring maps and germs; for `n = 1`, identify the underlying
sheaf of types with the pinned `TauCeti.holomorphicSheaf`. This is a carrier comparison,
using pointwise evaluation and equality of analytic germs (Freitag, *Complex Spaces*,
2017, I §§1–2, pp. 1–6). *Needs:* ComplexKahlerGeometry K3–K4; Mathlib
`smoothSheafCommRing`; Tau Ceti `TauCeti.holomorphicSheaf`.

**Checks.**

- `n=0` gives `ℂ`, with zero maximal ideal.
- `exp(z)` is a section on `ℂ` although it is not a polynomial.
- `z` is in the maximal ideal at zero, whereas `1−z` is a unit in that stalk; its inverse need not extend across `z=1`.

Consume ComplexKahlerGeometry K3's Weierstrass division and preparation, Noetherian
convergent-germ rings and primitive Oka relations, through the preceding stalk isomorphism.
The regular last-variable order `d`, monic degree, vanishing lower coefficients, unique
quotient/remainder and order-zero unit case retain the supplier's hypotheses. For the
completed-stalk comparison prove that completion of this analytic stalk at the coordinate
maximal ideal is `ℂ[[z₁,…,zₙ]]`: Taylor truncation identifies its quotients by powers of that
ideal, and the compatible limit is the formal power-series ring. Consume
RealAnalyticGeometry R3.2 item 0's translation of K3's primitive relations to native
coherence. Identify it on the preceding stalk isomorphism and pass to finitely generated
ideal quotients, retaining their nilpotents, independently of C0.1's analytic-space descent (Freitag I,
Theorems 3.3–3.4, pp. 7–8; §4, pp. 12–14; Theorem 10.3 and Lemma 10.4, pp. 29–33).
*Needs:* ComplexKahlerGeometry K3–K4; RealAnalyticGeometry R3.2 item 0; native sheaf kernels and stalks.

**Checks for convergent local algebra.**

- Order `d=0` gives a unit times the degree-zero polynomial 1, with zero division remainder.
- Dividing by `z²` gives a remainder `a+bz` and completion `ℂ[[z]]`; the quotient germ ring `ℂ{z}/(z²)` retains `z`.
- For the row `(z,w)`, the relation `(−w,z)` is a local generator of its relation module; this tests coherence beyond functions in one variable.

Define `ComplexAnalyticSpace` as a locally `ℂ`-ringed space locally isomorphic to `(V(I), (O_U/I)|_(V(I)))`, for an open `U` in `ℂⁿ` and a finitely generated ideal sheaf `I` of analytic functions. For each universe `u`, use the full subcategory of Mathlib's `Over ((Spec (CommRingCat.of (ULift.{u} ℂ))).toLocallyRingedSpace)` in `LocallyRingedSpace.{u}` selected by this local-model condition, the models being transported to universe `u` along `ULift`; its morphisms are local ringed-space morphisms commuting with the structure maps to `Spec ℂ`. No Hausdorff axiom is imposed globally. Local charts are Hausdorff. Its API constructs coherent closed quotients, open restrictions, open gluing and fibre products, and proves coherence of the structure sheaf. Fibre products are locally the product of the ambient charts with the pulled-back defining ideals and the equality equations for the two maps; the sheaf quotient supplies the universal property. Open gluing reuses the ringed-space gluing and preserves the local-model predicate. These operations retain nilpotents. A smooth manifold structure alone does not supply this category. (Freitag II, Definitions 2.1–2.3 and Remark 2.4, pp. 47–48; the finite-limit and open-gluing assertions follow from the given local models.)

**Checks.**

- `I=(z²)` in `ℂ` gives one point with stalk `ℂ[ε]/(ε²)`, and `ε` is nonzero.
- The unit ideal gives the empty space; the zero ideal leaves `U` unchanged.
- `I=(xy)` has two tangent directions at zero and is not a smooth one-dimensional manifold there.
- Gluing two lines along `ℂ ∖ {0}` gives a locally analytic non-Hausdorff space.

Define `complexSchemeAnalytification`, for each universe `u`, as a functor from the full subcategory of `Over (Spec (CommRingCat.of (ULift.{u} ℂ)))`, whose objects are schemes `X : Scheme.{u}`, selected by `LocallyOfFiniteType` on the structure morphism to `ComplexAnalyticSpace` in the same universe; morphisms are over `ℂ`. The underlying space of `X^an` is the set of complex points of `X`, a `TopCat.{u}`, and its ring sheaf is `CommRingCat.{u}`-valued (*Conventions*, Universes). Its value `X^an` has a canonical local `ℂ`-ringed-space morphism `φ_X:X^an→X`, where `X` is viewed as a locally ringed space over `Spec ℂ`. For `Spec(ℂ[x₁,…,xₙ]/I)`, take the coherent analytic quotient by `I` in `ℂⁿ`, without radicalizing `I`; polynomial evaluation defines `φ_X`. Principal algebraic opens become analytic opens because a germ is invertible exactly when its value is nonzero. Glue these local models over any affine open cover, including infinite covers. No global finite-type, separatedness, reducedness or smoothness assumption is imposed. (SGA 1 XII, Theorem and Definition 1.1 and its construction, retyped pp. 239–241, original pp. 312–315.)

Its universal property is the bijection `Hom_an(A,X^an) ≃ Hom_{lrs,ℂ}(A,X)`, given by composition with `φ_X`, for every complex analytic space A, natural in A and `X`. The right-hand side is the Hom set in the same locally ringed-space over category after forgetting A's local-model condition and `X`'s scheme structure. It proves uniqueness of the ringed construction, independence of affine presentations and covers, and determines the functor on morphisms. The functor laws hold, and the naturality equation `φ_Y∘f^an=f∘φ_X`. These are equalities of local ringed-space morphisms, including the sheaf maps. (SGA 1 XII, 1.1–1.2, retyped pp. 239–241.)

The identity on `X(ℂ)` identifies the underlying topological space of the analytification with ReductiveGroups §3A.5c's classical topology on `X(ℂ)`: on each affine chart both are the zero-locus subspace topology in `ℂⁿ`, glued along the algebraic opens. It supplies natural isomorphisms of analytic spaces for open restrictions, closed quotients by the extended coherent ideal, and `X×_Z Y`, for locally finite-type complex schemes `X,Y,Z`. These isomorphisms commute with `φ` and the defining inclusions and projections. It identifies `(X_red)^an` with `(X^an)_red`; the underlying topological spaces agree, while `X^an` itself keeps the full analytic ring sheaf. (SGA 1 XII, 1.1(a), 1.2 and Proposition 2.1, retyped pp. 240–242.)

On points, `φ_X` sends a complex point, a section `p : Spec ℂ → X` of the structure morphism, to the image under `p` of the point of `Spec ℂ`; on an affine chart this is `a ↦ (x₁ − a₁, …, xₙ − aₙ)`, the polynomial evaluation above. Prove that the image of `φ_X` is `closedPoints X`, the set of closed points of `X`, and that `φ_X` is injective on points. Both follow from Mathlib's `AlgebraicGeometry.pointEquivClosedPoint`, the bijection, for `X` locally of finite type over an algebraically closed field `K`, between the sections of the structure morphism and the closed points, applied with `K = ULift.{u} ℂ`. That `ULift.{u} ℂ` is algebraically closed is proved here: Mathlib has `Complex.isAlgClosed` and no instance for `ULift.{u} ℂ`, and `IsAlgClosed.of_ringEquiv` transports algebraic closedness only between two fields of the same universe, so map a monic irreducible polynomial over `ULift.{u} ℂ` to `ℂ` along `ULift.ringEquiv`, take a root there and map it back (`IsAlgClosed.of_exists_root`). The finite-type hypothesis is needed: the `Spec ℂ(t)` Check below has a closed point and no complex point.

It turns an étale morphism into a local biholomorphism of analytic ringed spaces, by the analytic inverse theorem on a standard étale presentation and gluing. The analytic inverse is supplied by `AnalyticAt.exists_openPartialHomeomorph` in Tau Ceti’s `TauCeti.Analysis.Analytic.Inverse`. It identifies analytification of a smooth morphism locally with a projection from a product of an analytic open in the base with an open polydisc. This is an isomorphism of analytic ringed spaces even when the base is singular or nonreduced; for a smooth complex scheme the identity on `X(ℂ)` identifies these product charts with ReductiveGroups §3A.5d's complex charts. Separated `X` has Hausdorff `X^an`, because its underlying space is §3A.5c's Hausdorff `X(ℂ)`. It carries finite and proper morphisms, respectively, to finite and proper analytic morphisms. Here relative separatedness means that the analytic diagonal is a closed immersion. A proper analytic morphism is relatively separated and, over every Hausdorff analytic open chart of the base, has compact inverse images of compact subsets; a finite analytic morphism is proper with finite fibres. These chart conditions do not require the whole base to be Hausdorff. The analytic diagonal of a separated morphism is a closed immersion by the fibre-product and closed-quotient comparisons above, and the compactness of inverse images is §3A.5c's properness comparison read through the identification. The schemes need only be locally of finite type over `ℂ`; finite and proper algebraic morphisms are themselves of finite type, as required for this comparison. All these comparisons use the same functor and ring sheaf. (SGA 1 XII, Propositions 3.1–3.2, retyped pp. 244–247, original pp. 321–325.)

This roadmap owns the analytic local models, their category, arbitrary open gluing and
`complexSchemeAnalytification` with its analytic ring sheaf, its identifications with
ReductiveGroups §3A.5's carriers and the ringed-space comparisons above.
The construction uses ComplexKahlerGeometry K3–K4's holomorphic sheaf and convergent-germ
theory through this section's carrier comparisons,
Mathlib's locally ringed spaces and the cited Tau Ceti analytic inverse theorem.
For every complex scheme `X` locally of finite type, the classical topology on `X(ℂ)`, with its
Hausdorff, fibre-product, reduction and properness comparisons, is ReductiveGroups §3A.5c's; for
smooth `X` its complex charts are §3A.5d's, and for a group scheme `G` of finite type over `ℂ`
the complex Lie group `G(ℂ)` is §3A.5e's. The identity on `X(ℂ)` identifies the underlying space
of `X^an` with §3A.5c's space and the product charts above with §3A.5d's charts; this section
adds the analytic ring sheaf.
Coherent and topological consumers take the ring sheaf and topological carrier from this same
analytic space, respectively; its locally finite-type domain
includes infinite affine covers, and its analytic ring sheaf retains nilpotents on singular and
nonseparated schemes.

FormalConnectionsOpers F2.4 takes this functor's complex-points, open-subspace, fibre-product, smooth-chart and
étale-local-isomorphism comparisons on separated smooth finite-type
complex schemes of constant differential dimension. Its fixed-model manifold realization
is compared by the identity on `X(ℂ)`: the coordinate holomorphic functions identify its
function sheaf with this analytic ring sheaf, and the comparison intertwines restrictions,
scheme maps, products and étale local inverses. Fixed-model maximal atlases, second
countability, tangent/derivation, toric, group and gauge comparisons belong to F2.4.
The coherent-module and connection adapters use C0.4 and C5.1–C5.2's prefix;
none of these constructions uses proper GAGA.

*Needs:* ComplexKahlerGeometry K3–K4; ReductiveGroups §3A.5c–3A.5e (classical topology, smooth charts, `G(ℂ)`); Mathlib `AlgebraicGeometry.LocallyRingedSpace`, sheaves of modules, `AnalyticAt ℂ`, analytic power-series and local-ring APIs; Mathlib `AlgebraicGeometry.pointEquivClosedPoint`, `Complex.isAlgClosed`, `IsAlgClosed.of_exists_root` and `ULift.ringEquiv` (complex points are the closed points); Tau Ceti `AnalyticAt.exists_openPartialHomeomorph` in `TauCeti.Analysis.Analytic.Inverse`.

**Checks.**

- The analytified affine line admits `exp(z)` as a holomorphic section and its classical topology is the usual topology on `ℂ`.
- On `A¹`, the complex point `a` goes to the closed point `(z − a)`, so `φ` maps `ℂ` bijectively onto the closed points. The generic point is not in the image: a section `ℂ[z] → ℂ` sends `z` to some `a` and so has the nonzero kernel `(z − a)`. A map whose image missed a closed point `b` would pull the nonempty locally closed subset `{b}` back to the empty set, which the C4.5 route excludes.
- `Spec ℂ(t)` is not locally of finite type over `ℂ`: its only point is closed, with residue field `ℂ(t) ≠ ℂ`, and `Spec ℂ(t)` has no complex point, because a `ℂ`-algebra map `ℂ(t) → ℂ` would send the unit `t − a` to `0`, where `a` is the image of `t`. So the closed-point clause needs the finite-type hypothesis.
- The dual-number point has one topological point, while its identity and the map `ε↦0` induce different ring-sheaf maps.
- The smooth affine line over `Spec ℂ[ε]/(ε²)` has analytic product charts retaining `ε` in the base ring sheaf.
- On `G_m`, the identity on complex points identifies F2.4's smooth charts with these
  ringed-space charts; for `z ↦ zⁿ`, `n > 0`, both étale comparisons give the same local
  inverse branches and pullbacks of holomorphic functions.

### C-1.2 Complex analytic quotients and completed stalks

Use the category and scheme analytification built in §C-1.1, including singularities, nilpotents and possibly non-Hausdorff underlying spaces. Its open-immersion, fibre-product and étale-local-isomorphism comparisons are prerequisites of this quotient. The new definition `complexSpaceAnalytification X` is constructed here for a locally separated algebraic space of finite type over `ℂ`; §C-1.3 extends it to locally finite type by gluing. Choose an étale atlas `U→X` that is a finite disjoint union of affine schemes, and its scheme equivalence relation `R=U×_X U`. The affine choice makes the individual scheme analytic charts Hausdorff; it does not force the quotient to be Hausdorff. Analytify both schemes using the scheme functor and take the quotient of `U^an` by `R^an`. The quotient's ring sheaf is the sheaf obtained by gluing `O_(U^an)` along the local biholomorphisms of this relation. It retains the nilpotent ideals, rather than attaching the reduced function sheaf to the point quotient. Its presentation independence, universal property and functoriality are `analytification_descent` in §C-1.3. The final Hausdorff assertion requires separated `X`.

Prove `analyticRelationLocalChart`, the point at which local separatedness is used. For `u ∈ U(ℂ)`, the diagonal `U→R` is an open immersion because `U→X` is étale. The relation `R→U×U` is an immersion because `X` is locally separated. Near `(u,u)`, the diagonal open in `R` is therefore the intersection of `R` with an ambient open neighbourhood of `(u,u)`. Choose a sufficiently small product neighbourhood `V×V` inside it. Only identity arrows of `R` then have both endpoints in `V`. The quotient map restricted to `V` is injective. The saturation of every open of `V` is open, since the source and target maps of `R^an` are local biholomorphisms; the restricted quotient is thus a homeomorphism onto an open in the quotient. On two such chart images, the unique relation arrow gives the local biholomorphism identifying the analytic sheaves, with the triple equation supplied by composition in `R`. Gluing the local analytic subspace models gives the analytic space. For separated `X`, the relation is closed in the Hausdorff scheme chart products; its open quotient is Hausdorff. (Conrad–Temkin, §1.1, p. 1, identifies the complex local-separatedness boundary; the local relation argument here proves the stated extension from the scheme analytification construction.)

**Checks.**

- The identity atlas of a finite-type affine complex scheme returns its existing analytification, including the dual-number point. Its topology has one point but `ε≠0` and `ε²=0` in its ring sheaf.
- An atlas with two identical chart copies has a relation identifying the copies; the quotient has one copy, rather than their disjoint union. The identity and cross-copy arrows satisfy the triple equation.
- The affine line with doubled origin is locally separated and has a non-Hausdorff analytification. It satisfies chart existence and fails the Hausdorff conclusion, whose separatedness hypothesis excludes it.
- `z↦z²` at zero has derivative zero and is not locally injective. It is not an étale chart, so it cannot replace a relation's local biholomorphism.

Define `completedAnalyticStalkComparison` for a complex scheme `X` locally of finite type and a complex point `x`. It is the canonical map `O_(X,x)→O_(X^an,x)`, with the API: the local hom, its isomorphism on maximal-ideal completions, flatness and exact analytification of coherent modules. These are extensions of the scheme analytification construction, which does not itself promise these assertions. On an affine space both completions are the same formal-power-series ring; on a closed subspace the quotient by its finitely generated ideal gives the comparison, including nilpotent equations. Localization and analytic restriction give the general chart, and flatness follows from the Noetherian local completion criterion. For a locally separated space, use the analytic and algebraic étale charts to identify the two stalks at a chosen complex point and descend this comparison. (SGA 1, Exposé XII, Theorem and Definition 1.1 and proof, retyped pp. 239–241, original pp. 312–315; Proposition 1.3.1, retyped pp. 241–242.)

**Checks.**

- At zero on `A¹`, the algebraic local ring is `ℂ[z]_(z)`, the analytic stalk is `ℂ{z}`, and both completions are `ℂ[[z]]`. The analytic and algebraic local rings themselves are not equated.
- For the dual-number point the completion is `ℂ[ε]/(ε²)`, not `ℂ`; the comparison retains `ε`.
- At the origin of `xy=0`, both completions are `ℂ[[x,y]]/(xy)`, and both tangent spaces have dimension two.
- Choosing another étale point chart gives the same canonical comparison after the common-refinement identifications, rather than a chart-dependent power-series substitution.

*Needs:* §C-1.1; AlgebraicModuliForArithmeticGeometry Layer 3 and §§7.6.1/7.7 (algebraic-space atlases and ringed étale sites); SchemeAndStackFoundations §§1.1, 1.3, 1.5–1.10 (descent, algebraic spaces and étale atlases, étale equivalence relations and their quotients, points, fibre products and étale-local properties, local separatedness and separatedness, the small étale site), and Noetherian local completion and flatness criteria.

### C-1.3 Complex space analytification and local comparison

This section states the presentation independence and functoriality of §C-1.2's
`complexSpaceAnalytification` and extends it from finite type to locally finite type. Complex
scheme analytification and its analytic ring sheaf are those of §C-1.1; the quotient construction
is §C-1.2's and is not repeated.

Prove `analytification_descent`. Let `X` be a locally separated complex algebraic space of finite
type and `R⇉U` any étale scheme presentation of `X`, not necessarily the affine one chosen in
§C-1.2. Then `U^an → X^an` is a surjective local biholomorphism with `R^an ≅ U^an ×_{X^an} U^an`,
and maps out of `X^an` are exactly the maps out of `U^an` that equalize the two arrows of `R^an`;
so the quotient is independent of the presentation up to unique canonical isomorphism, and when
`X` is a scheme it is §C-1.1's analytification, structure sheaf included. A morphism of such spaces
induces a canonical analytic morphism, independent of chart refinements; analytification sends
identities to identities, composites to composites and fibre products to fibre products, and
sends étale morphisms to local biholomorphisms.

Extend `complexSpaceAnalytification` to every locally separated complex algebraic space `X`
locally of finite type. Its quasi-compact open subspaces are of finite type; the open immersions
between them analytify to open embeddings by `analytification_descent`, and the analytifications
of the quasi-compact opens glue along these embeddings, with the cocycle condition given by
functoriality. The conclusions of `analytification_descent` pass to the glued space, nilpotents
included.

([Grothendieck et al.](https://arxiv.org/abs/math/0206203), Exposé XII, Theorem and Definition 1.1 and Proposition 1.2, retyped pp. 239–241 (original pp. 312–315); Proposition 1.3.1, retyped pp. 241–242. Complex scope: D. Knutson, *Algebraic Spaces*, Ch. I, 5.17 ff., as summarized in [Brian Conrad and Michael Temkin](https://math.stanford.edu/~conrad/papers/analgpaper.pdf), Introduction §1.1, p. 1. Their Theorem 2.2.3, pp. 7–8, and §2.3, pp. 11–13 (Theorem 2.3.1 and Example 2.3.2), are the nonarchimedean analogue of the quotient-independence and functoriality argument; over a nonarchimedean field local separatedness does not suffice for existence, so those results are cited for the shape of the argument only.)

For the proof, use the common refinement of two étale presentations and the quotient universal property; then lift morphisms on refinements and descend them; uniqueness gives identity and composition; then apply the scheme fibre-product theorem to charts and descend the resulting comparison.

*Needs:* §§C-1.1–C-1.2; SchemeAndStackFoundations §§1.4–1.5/1.14 (algebraic-space presentations and descent).

**Checks.**

- For the scheme `⊔_{n∈ℕ} A¹`, locally of finite type but not quasi-compact, the glued
  analytification is the disjoint union of countably many copies of `ℂ`, the same as
  §C-1.1's; a construction defined only in finite type would not apply to it.
- The affine line with doubled origin, presented by its two affine lines or by those two lines
  together with an extra copy of `G_m` mapping to the common open, gives one non-Hausdorff
  analytic space through the common-refinement isomorphism, not a presentation-dependent one;
  the two analytified inclusions of `A¹` are open embeddings whose images contain different
  origins with no disjoint neighbourhoods.
- Presenting `Spec ℂ[ε]/ε²` by two copies of itself, the relation identifies the copies and
  the analytic local ring still contains `ε ≠ 0` with `ε² = 0`, rather than the reduced point.

Prove `complex_local_comparison`. For finite-type complex schemes at complex points, isomorphic analytic germs imply isomorphic completed local `ℂ`-algebras and hence a common pointed étale neighbourhood with residue-field isomorphisms. Conversely a common pointed étale neighbourhood yields an isomorphism of analytic germs. These conclusions extend to locally separated finite-type complex algebraic spaces by choosing étale charts and descending the local analytic identifications.

Both directions concern finite-type complex objects, retain their nonreduced analytic structure and respect the chosen complex points. The particular formal automorphism need not itself analytify.

([Michael Artin](https://www.numdam.org/item/PMIHES_1969__36__23_0.pdf), Corollary 2.6, pp. 28–29; [Grothendieck et al.](https://arxiv.org/abs/math/0206203), Exposé XII, Theorem and Definition 1.1 and Proposition 1.2, retyped pp. 239–241 (original pp. 312–315); Proposition 1.3.1, retyped pp. 241–242; [Brian Conrad and Michael Temkin](https://math.stanford.edu/~conrad/papers/analgpaper.pdf), Introduction, p. 1; Example 2.3.2, pp. 11–12 (nonarchimedean analogue)).

For the proof, import the analytic/algebraic completed-stalk identification from the scheme analytification substrate; then apply the common étale neighbourhood theorem over `ℂ` to the chart completions; then étale analytification gives local biholomorphisms; compare refinements to descend the germ statement for spaces.

*Needs:* AlgebraicModuliForArithmeticGeometry §6.1 `common_etale_neighbourhood`; §C-1.2 `completedAnalyticStalkComparison`; `analytification_descent` of this section.

**Checks.**

- The identity pointed étale neighbourhood of `A¹` at zero yields the same analytic germ and completed ring `ℂ[[z]]`.
- The nonreduced point `Spec ℂ[ε]/(ε²)` retains `ε` in both its analytic germ and its completion.
- Replacing a pointed étale chart by a common refinement preserves the comparison and the residue-field identification; an arbitrary formal automorphism is not asserted convergent.

### C-1.4 Holomorphic SNC coordinates

Consume ResolutionOfSingularitiesCharacteristicZero §6.2's SNC compactification
and §6.4's SNC coordinates. For a smooth quasi-projective finite-type complex variety `U`,
the former supplies a smooth projective compactification containing the given `U`
unchanged, with reduced strict-SNC boundary and globally smooth labelled components.
The latter supplies étale coordinates with boundary equation `t₁⋯t_b=0`, with each
incident label assigned to a distinct `t_i`; it applies to any smooth finite-type
complex scheme with a labelled strict-SNC divisor, without a compactness hypothesis.

Do not define a new analytic inverse-function theorem. At the Mathlib pin, `AnalyticAt.hasStrictFDerivAt` gives the strict derivative of an analytic map; `HasStrictFDerivAt.toOpenPartialHomeomorph`, `HasStrictFDerivAt.mem_toOpenPartialHomeomorph_source`, `HasStrictFDerivAt.eventually_left_inverse` and `HasStrictFDerivAt.eventually_right_inverse` provide its local inverse when the derivative is a continuous linear equivalence. `OpenPartialHomeomorph.analyticAt_symm'` proves that this inverse is analytic. The linear equivalence and the complete normed-space assumptions are material. These declarations apply to finite-dimensional complex coordinates with their normed-space structures. Inverse uniqueness lets the resulting analytic germs glue. A nonzero derivative is required in dimension one; in dimension `n` the full Jacobian must be invertible.

Define `sncPolydiscChart` for a smooth finite-type complex scheme or locally separated space `M`, a finite ordered SNC divisor `E`, a point `x`, and the `b` distinct components of `E` through `x`. Its data are an analytic neighbourhood of `x`, positive radii `r_i`, and a biholomorphism to a polydisc in `ℂⁿ` taking `x` to zero and the labelled boundary components to `z₁=0,…,z_b=0`. In particular `b≤n`. Its API states equality of the reduced boundary, the complement isomorphism, restriction to smaller positive radii, equivariance under relabelling, and transport along an étale chart. Define the punctured polydisc using the product of open metric balls and the inequalities `z_i≠0` for `1≤i≤b`. No separate competing notion of a complex manifold or polydisc is introduced.

Prove `snc_exists_polydiscChart`: ResolutionOfSingularitiesCharacteristicZero §6.4's SNC coordinates supply, on an étale chart, regular parameters whose first `b` entries define the labelled components. Their Jacobian at `x` is invertible. Analytification and the analytic inverse theorem produce local holomorphic coordinates; shrink the target neighbourhood to a product of discs with positive radii, avoiding every boundary component not through `x`. Its inverse image is the desired chart, and the vanishing equations identify `E`. Restricting the same biholomorphism identifies the complement with `(Δ*)^b×Δ^(n−b)`. This argument includes dimension zero and empty boundary. For a space, first use the local analytic quotient chart from §C-1.2. The existence assertion is local and assumes no compactness; it is a chart result, not an algebraization theorem or a Borel extension theorem. For smooth quasi-projective varieties, the compactification is supplied by that roadmap's §6.2 SNC compactification and retains the given smooth open unchanged. (Deligne, Théorie de Hodge II, (3.1.2), p. 31, the proof of (3.1.9), pp. 33–34, and (3.2.1), pp. 34–35; [Edward Bierstone and Pierre D. Milman](https://arxiv.org/abs/alg-geom/9508005), §3, Definition 3.2 and Lemma 3.3, preprint p. 22 (regular coordinate systems and their Jacobian criterion), Lemma 3.5, p. 23 (expansion in regular coordinates), and the normal-crossings convention of §1, Theorem 1.10, p. 7, for the analytic deduction from the supplied algebraic coordinates by the inverse-function theorem; Mathlib's analytic inverse APIs just cited.)

**Checks.**

- `n=b=0` gives the point chart; `b=0` in any dimension leaves the full polydisc as complement.
- `n=b=1` gives `Δ*`; `z↦2z+z²` has derivative two at zero and inverse linear coefficient `1/2`. Replacing it by `z²` at zero fails invertibility.
- `n=b=2` and `E:xy=0` gives `(Δ*)²`. The complement condition `xy≠0` is `x≠0` and `y≠0`, not removal only of the origin.
- `(u,v)↦(u+v²,v)` has inverse `(u,v)↦(u−v²,v)`; both composites give `(u,v)`. The nonlinear sign is detected by this two-term coordinate witness.
- `xy=0` as the ambient curve is singular at zero; it is not a smooth two-dimensional SNC ambient chart. The definition distinguishes the boundary divisor from its ambient space.

*Needs:* §§C-1.1–C-1.3; ResolutionOfSingularitiesCharacteristicZero §1.3 (birth-ordered SNC boundary), §6.2 (SNC compactification) and §6.4 (SNC coordinates) for algebraic SNC boundaries, compactifications and étale coordinate charts; Mathlib analytic inverse APIs cited above and `OpenPartialHomeomorph.hasFPowerSeriesAt_symm`; Tau Ceti `TauCeti.ContDiffOn.exists_openPartialHomeomorph`.

### C-1.5 Curve selection for holomorphic germs

Let `f, g_1, …, g_r` be germs at `0 ∈ ℂⁿ` of holomorphic functions vanishing at `0`, and put
`|g| = (Σ_j|g_j|²)^{1/2}`. A *germ of analytic curve* through `0` is a holomorphic map `γ` from a disc about `0 ∈ ℂ`
to `ℂⁿ` with `γ(0) = 0`. Prove:

(a) `|f| ≤ C|g|` holds on a neighbourhood of `0` for some constant `C` iff for every germ of analytic curve `γ`
through `0` there is a constant `C_γ` with `|f∘γ| ≤ C_γ|g∘γ|` near `0`;

(b) if `|f| ≤ C|g|` holds on no neighbourhood of `0` for any `C`, there is a germ of analytic curve `γ` through `0`
with `f∘γ ≢ 0` such that each quotient `(g_j∘γ)/(f∘γ)`, holomorphic on a punctured disc, extends holomorphically
across `0` with value `0` there.

(Demailly, VIII.10.7, pp. 396–397, and *Analytic Methods*, (12.20), p. 122, for (a); (b) is the construction in
their proof, stated as Guan–Zhou, *A proof of Demailly's strong openness conjecture*, Lemma 2.11, p. 9 of
arXiv:1311.3781v1.)

*Route.* The forward implication of (a) holds with `C_γ = C`. For the converse, the curve of (b) has
`|g∘γ(t)| ≤ C′|t|·|f∘γ(t)|` near `0` and `f∘γ(t) ≠ 0` for small `t ≠ 0`, so no `C_γ` serves it. For (b), let
`(A, 0) ⊂ (ℂ^{n+r}, 0)` be the germ of the analytic set `{(z, w) : g_j(z) = f(z)w_j for every j}`. There are points
`z_ν → 0` with `f(z_ν) ≠ 0` and `|g(z_ν)| ≤ |f(z_ν)|/ν`, so the points `(z_ν, g(z_ν)/f(z_ν))` of `A` tend to `0`.
Infinitely many of them lie on one irreducible component `(Y, 0)` of `(A, 0)`, of dimension `k ≥ 1`, on which `f` is
not identically zero. Project `(Y, 0)` finitely onto a polydisc of `ℂ^k` and choose a complex line `L` through `0`
that lies neither in the ramification locus nor in the image of `Y ∩ {f = 0}`, both proper analytic subsets. An
irreducible component of the curve germ of `Y` over `L` is parametrised by a holomorphic `γ̃ = (γ, w)` on a disc with
`γ̃(0) = 0` (Demailly, II.4.27, pp. 98–99: a connected finite covering of a punctured disc is `t ↦ t^q`, and the
lift extends across `0` by Riemann's extension theorem). Then `f∘γ ≢ 0`, and `(g_j∘γ)/(f∘γ) = w_j` with `w_j(0) = 0`.

*Needs:* ComplexKahlerGeometry K3 (§3.4: irreducible components of analytic germs, local parametrisation by finite
branched projections, elimination under finite projections, the smaller dimension of proper analytic subgerms; §3.5:
Riemann's extension theorem); Mathlib path and homotopy lifting for covering maps (`IsCoveringMap.liftPath`,
`IsCoveringMap.liftHomotopy`).

**Checks.**

- `n = 2`, `f = z₁`, `g = (z₂)`: `|z₁| ≤ C|z₂|` fails near `0`. The curve `t ↦ (t, t)` satisfies the curve inequality
  with `C_γ = 1`, and `t ↦ (t, 0)` violates it with `(g∘γ)/(f∘γ) = 0`: (a) quantifies over every curve, not over one.
- `n = 2`, `f = z₂²`, `g = (z₂² − z₁³)`: the inequality holds along every complex line through `0` (with `C_γ = 2`
  on `z₂ = az₁`, `a ≠ 0`, once `|z₁| ≤ |a|²/2`), but on `t ↦ (t², t³)` the function `g∘γ` vanishes while
  `f∘γ = t⁶`, so `|f| ≤ C|g|` fails: lines do not suffice in (a).

### C-1.6 Holomorphic vector fields and holomorphic submersions of complex spaces

On a finite-dimensional complex manifold `Y`, a Mathlib manifold modelled on `𝓘(ℂ, E)` with `E` a
finite-dimensional complex normed space, define a *holomorphic vector field* as a section `V` of the
tangent bundle (whose fibres `TangentSpace 𝓘(ℂ, E) y = E` are the holomorphic tangent spaces) that is
holomorphic as a map from `Y` to the total space. With Mathlib's
`VectorField.mlieBracket`, so that `[V, W] f = V(W f) − W(V f)`, they form a complex Lie algebra
`𝔛_𝒪(Y)`; give it the compact-open topology of maps from `Y` to the tangent bundle, which in charts is
locally uniform convergence of the components. On a reduced complex space `Y` of §C-1.1 (its stalks
are reduced rings, so that its sections are continuous functions), define a holomorphic vector field
as a `ℂ`-linear derivation `V : O_Y → O_Y` of the structure sheaf, `V(fg) = f V(g) + g V(f)` on local
sections, with the bracket of derivations, and give the Lie algebra `𝔛_𝒪(Y)` of these the coarsest
topology for which `V ↦ V(f)` is continuous into the sections over `U` with locally uniform
convergence, for every open `U ⊆ Y` and every `f ∈ O_Y(U)`. (Kusakabe, *Oka properties of complements
of holomorphically convex sets*, Ann. of Math. 199 (2024), arXiv:2005.08247v2, §1, the paragraph after
Theorem 1.2, and Forstnerič–Kutzschebauch, *The first thirty years of Andersén–Lempert theory*, Anal.
Math. 48 (2022), arXiv:2111.08802v2, §1, use these Lie algebras and this topology.)

Define a holomorphic map `π : Y → B` of reduced complex spaces to be a *holomorphic submersion* when
every point of `Y` has an open neighbourhood `U` such that `π(U)` is open in `B` and there is an
isomorphism of complex spaces from `U` onto `π(U) × D` over `π(U)`, for some open `D ⊆ ℂᵏ`, the product
being the fibre product of §C-1.1 over the point. A holomorphic vector field `V` on `Y` is *vertical*
for `π` when it annihilates `π^*O_B`: `V(f ∘ π) = 0` for every local section `f` of `O_B`. (Kusakabe,
Definition 2.1, the paragraph after Definition 2.2 and Definition 3.1, uses holomorphic submersions
between complex spaces and states their Oka property and fibred density property.) Prove:

- on a finite-dimensional complex manifold `Y`, sending a holomorphic section `V` of the tangent
  bundle to the derivation `f ↦ df(V)` of Tau Ceti's `TauCeti.holomorphicStructureSheaf` is a
  bijection onto the `ℂ`-linear derivations of `O_Y`, which carries `VectorField.mlieBracket` to the
  bracket of derivations and is a homeomorphism for the two topologies above;
- on a finite-dimensional complex manifold the bracket is jointly continuous for the compact-open
  topology, by the Cauchy estimates in charts, so `𝔛_𝒪(Y)` is a topological Lie algebra; on a reduced
  complex space the vertical fields of a holomorphic submersion form a Lie subalgebra of `𝔛_𝒪(Y)`
  that is closed, as the intersection of the kernels of the continuous maps `V ↦ V(f ∘ π)`;
- for finite-dimensional complex manifolds `Y` and `B`, `π` is a holomorphic submersion exactly when
  it is a submersion in the sense of Mathlib's `Manifold.IsSubmersion` for the complex models, that
  is, when its complex differential is surjective at every point: the forward direction
  differentiates the local product, and the converse is the holomorphic implicit function theorem of
  ComplexKahlerGeometry §1.2.

*Needs:* §C-1.1 (`ComplexAnalyticSpace`, reduced spaces, open subspaces and fibre products);
ComplexKahlerGeometry §1.2 (holomorphic implicit maps); Mathlib `VectorField.mlieBracket`,
`ContinuousMap.compactOpen`, `Manifold.IsSubmersion`; Tau Ceti `TauCeti.holomorphicStructureSheaf`.

**Checks.**

- On `ℂ`, `[∂_z, z ∂_z] = ∂_z`, `[z ∂_z, z² ∂_z] = z² ∂_z` and `[∂_z, z² ∂_z] = 2z ∂_z`, so `∂_z`,
  `z ∂_z` and `z² ∂_z` span a copy of `𝔰𝔩₂`; the opposite sign convention for the bracket would give
  `[∂_z, z ∂_z] = −∂_z`.
- The projection `(z₁, z₂) ↦ z₂` of `ℂ²` is a holomorphic submersion, with vertical fields the
  `f(z₁, z₂) ∂_{z₁}`; the map `z ↦ z²` of `ℂ` is not a submersion at `0`, where its differential
  vanishes, and no neighbourhood of `0` is a product over its image, the fibres near `0` having two
  points and the fibre over `0` one.
- On the reduced cusp `{y² = x³}` the field `2x ∂_x + 3y ∂_y` of `ℂ²` sends `y² − x³` to
  `6(y² − x³)`, so it preserves the ideal and induces a derivation of the structure sheaf of the
  cusp, vanishing at the singular point; the field `∂_x` sends `y² − x³` to `−3x²`, outside the ideal,
  and induces no derivation.
- Finite dimension cannot be dropped from the first bullet: on the Banach space `c₀` of null
  sequences, whose dual is `ℓ¹`, the element `v = (1, 1, 1, …)` of `ℓ^∞ = (ℓ¹)*` gives the derivation
  `f ↦ (x ↦ v(Df(x)))` of the holomorphic functions, which is `f ↦ df(V)` for no vector field `V`: on
  a continuous linear `f = ℓ` it would give `v(ℓ) = ℓ(V(x))` for every `ℓ ∈ ℓ¹`, so `v` would be the
  image in `ℓ^∞` of `V(x) ∈ c₀`, which `(1, 1, 1, …)` is not.

### Examples

- The dual-number point `Spec ℂ[ε]/(ε²)` analytifies to one topological point whose ring sheaf
  keeps `ε ≠ 0` with `ε² = 0`; its completed stalk is `ℂ[ε]/(ε²)`, and the identity and the map
  `ε ↦ 0` are different ring-sheaf maps over the same map of points.
- At zero on `A¹`, the algebraic local ring `ℂ[z]_(z)` and the analytic stalk `ℂ{z}` are
  different rings (`exp(z)` lies only in the second), and both completions are `ℂ[[z]]`. At the
  origin of the node `xy = 0` both completions are `ℂ[[x,y]]/(xy)`, with two-dimensional
  tangent space.
- The affine line with doubled origin is locally separated; its analytification is a
  non-Hausdorff analytic space in which the two origins have no disjoint neighbourhoods.
- `⊔_{n∈ℕ} A¹` is locally of finite type and not quasi-compact; its analytification is the
  disjoint union of countably many copies of `ℂ`.
- For `n = b = 2` and the boundary `xy = 0` in `ℂ²`, the SNC polydisc chart has complement
  `(Δ*)²`, cut out by `x ≠ 0` and `y ≠ 0`; the coordinate change `(u,v) ↦ (u + v², v)` has
  inverse `(u,v) ↦ (u − v², v)`.

### Dependencies

ComplexKahlerGeometry K3–K4; RealAnalyticGeometry R3.2 item 0; ReductiveGroups §3A.5c–3A.5e
(classical topology, smooth charts, `G(ℂ)`); AlgebraicModuliForArithmeticGeometry
Layer 3, §6.1 and §§7.6.1/7.7; SchemeAndStackFoundations Layer 1 (§§1.4–1.5/1.14);
ResolutionOfSingularitiesCharacteristicZero §§1.3, 6.2 and 6.4; Mathlib locally ringed spaces,
sheaves of modules, `smoothSheafCommRing`, analytic power series, local rings, Noetherian
completion and flatness, the analytic inverse APIs cited in §C-1.4, path and homotopy lifting for covering
maps (§C-1.5), and closed points of schemes over an algebraically closed field
(`AlgebraicGeometry.pointEquivClosedPoint`); Tau Ceti
`TauCeti.holomorphicSheaf`, `AnalyticAt.exists_openPartialHomeomorph` and
`TauCeti.ContDiffOn.exists_openPartialHomeomorph`.

## Layer C0: Coherent analytic modules and coherent analytification

Work on a complex analytic space `T` in the sense of §C-1.1,
whose structure sheaf is coherent by the coherent-structure assertion of `ComplexAnalyticSpace`. For a scheme `X`
locally of finite type over `ℂ`, write `φ_X : X^an → X` for the canonical morphism of locally
ringed spaces of `complexSchemeAnalytification`.

### C0.1 Coherent analytic modules

Use RealAnalyticGeometry R3.2 item 0's native coherent module predicate and
its finite-presentation equivalence: over a coherent ring sheaf it identifies
the conjunction of finite type and finite-type kernels of every local finite free row
map with `SheafOfModules.IsFinitePresentation`. Extend that same category to a complex analytic
space `T` using its local closed embeddings into manifold charts and sheaf descent.
Here `CoherentAnalyticModule T` is its finite-presentation form, the full subcategory of
Mathlib's `SheafOfModules` over `O_T` on finitely presented objects, with all `O_T`-linear
morphisms. The coherent structure sheaf of C-1.1 makes the supplied identification apply
on every analytic chart, including nonreduced ones; it is compatible with chart changes.
R3.2 item 0's finite free presentations take a local exact presentation
`O^p → O^q → F → 0` to an object. Prove, for the
descended category, that restrictions to an open cover determine a morphism.
The finite-presentation form over any locally ringed space uses
`TauCeti.SheafOfModules.ringCatSheaf`; it represents coherent modules when the
structure sheaf is coherent (Demailly, II.3.11–3.16, pp. 87–88; II §9.4, p. 124).
For the locally ringed space underlying a scheme `X`, this is the pinned
`TauCeti.AlgebraicGeometry.FinitelyPresentedSheaf X`. This full subcategory extends that
category to every locally ringed space, including C-1.1's analytic spaces.
*Needs:* RealAnalyticGeometry R3.2 item 0 (predicate, its finite-presentation
equivalence and manifold calculus); Mathlib `SheafOfModules.IsFinitePresentation`;
§C-1.1 `ComplexAnalyticSpace` (coherent structure sheaf).

**Checks.**

- `O_T^r` is an object, and it is Mathlib's free sheaf of modules of
  rank `r` (rank `0` included); a definition that forgot the module structure would fail the
  comparison.
- The zero sheaf is an object, with a presentation of ranks `0` and
  `0`.
- `O_ℂ/(z)` (the skyscraper `ℂ` at `0`) is coherent but not
  locally free at `0`; a definition by local freeness would exclude it.

Prove `coherentOperations` as analytic-space descent of RealAnalyticGeometry R3.2's
manifold calculus: on a complex analytic space, kernels, cokernels, images and extensions
of coherent modules are coherent, the internal Hom of two coherent modules is coherent,
restriction to an open preserves coherence, and coherent modules with
compatible gluing isomorphisms on an open cover glue to a coherent module. Consequently
`CoherentAnalyticModule T` is an abelian full subcategory of all `O_T`-modules, closed under
extensions. Finite tensor products are already coherent by
`TauCeti.SheafOfModules.isMonoidal_isFinitePresentation`, and use that declaration.
On a closed chart `i : T ↪ Ω`, identify coherent `O_T`-modules with coherent
`O_Ω`-modules annihilated by the defining ideal. The supplied manifold operations give
kernels, cokernels and Hom in this subcategory; tensor products are taken over `O_T`.
For a short exact sequence of `O_T`-modules, apply the supplied coherence theorem to
its ambient pushforward; its middle term already has the given `O_T`-module structure. Identify the operations
on chart overlaps and glue by sheaf descent. The pinned tensor supplier constructs the
tensor product as a cokernel by tensoring a finite presentation of the first argument with the
second. The general monoidal structure
and internal Hom of sheaves of modules are AlgebraicVectorBundles'; this theorem adds coherence of
the outputs (Demailly, II.3.13–3.16, pp. 87–88, for kernels, images, cokernels and extensions;
II §9.4, p. 124, for analytic spaces with nilpotents; II, Exercise 11.3 c), p. 127, for Hom; the
tensor product is the cokernel argument just given). *Needs:* `CoherentAnalyticModule`;
RealAnalyticGeometry R3.2 item 0; TauCetiRoadmap.AlgebraicVectorBundles (sheaf-module tensor and internal Hom).

Identify the supplied manifold restriction calculus with the analytic-space restriction
of `coherentOperations`. Use K4's RingCat holomorphic sheaf `R_W` and C-1.1's
ring-sheaf isomorphism. Transport RealAnalyticGeometry R3.2 item 0's module equivalences
on opens and over-sites through this isomorphism, with its unit comparisons, section,
stalk and germ maps and naturality for nested opens and iterated slices. Its preservation
of finite free modules, kernels, finite type, local freeness and finite presentation,
and its stalk-generator and finite-relation shrinking statements are inputs.
Prove that these maps agree with restriction and germs on C-1's analytic-space carrier
and descend on closed quotient charts and their overlaps. In particular a quotient by
`I` uses sections and stalks of `O/I`, rather than its reduced quotient. Use RealAnalyticGeometry R3.2 item 0's
finite-presentation equivalence in each chart; the same identification then
holds globally by locality (Demailly, II.3.11–3.16, pp. 87–88; II §9.4, p. 124).
*Needs:* RealAnalyticGeometry R3.2 item 0 (native restriction and section/stalk/germ
comparisons); ComplexKahlerGeometry K4; C-1.1's analytic-space charts and ring-sheaf
comparison; Mathlib sheaf-module restriction and continuous-pushforward APIs.

**Checks for the manifold restriction interface.**

- Restricting `O_W/(z²)` to a neighborhood of zero preserves its length-two stalk and the
  germ of `z`; the over-site equivalence does not replace the ideal by `(z)`.
- For `V ⊆ U ⊆ W`, successive restriction and direct restriction give the same germ map,
  finite free generators and presentation matrix, under the canonical associativity isomorphism.
- The kernel of `O_ℂ → O_ℂ/(z)` is `(z)` and is of finite type; on `O_ℂ/(z²)`,
  multiplication by `z` has the nonfree coherent kernel `(z)/(z²)`.

### C0.1a The strong Noetherian property

Prove the strong Noetherian property: for a coherent analytic module `F` on a complex manifold `M` and an increasing
sequence `F_1 ⊆ F_2 ⊆ ⋯` of coherent submodules, the sequence is stationary on every compact subset of `M` (Demailly,
II.3.22, p. 90). Prove with it that the submodule generated by any family of sections of `F` is coherent, and that the
intersection of any family of closed analytic subsets is analytic.
*Needs:* C0.1 (`CoherentAnalyticModule`, `coherentOperations`); ComplexKahlerGeometry K3 (analytic subsets).

### C0.2 Coherent analytic ideals and nilpotent quotients

Define `CoherentAnalyticIdeal T` as the coherent `O_T`-submodules `I ⊆ O_T`. Its closed analytic
subspace is the closed subspace of `ComplexAnalyticSpace` of §C-1.1, with
underlying set the zero locus of `I` and structure sheaf `O_T/I`; `I` is never replaced by its
radical. Its API: the structure sheaf of the closed subspace is `O_T/I`; `O_T → O_T/I` is surjective with kernel exactly `I`; and for a morphism `g : T' → T`, the pullback of `O_T/I` is `O_{T'}/I·O_{T'}`: pullback extends the ideal, it does not take the preimage of the zero set (Demailly, II.9.10–9.13, p. 124). *Needs:* `coherentOperations`;
RealAnalyticGeometry R3.2 item 0 (coherent ideals and quotient presentations); §C-1.1 `ComplexAnalyticSpace` (closed subspaces).

**Checks.**

- For `I = (z²)` on `ℂ`, the stalk of the quotient at `0` is
  `ℂ{z}/(z²)`, with basis `1, z`, `z ≠ 0` and `z² = 0`; replacing `I` by its radical `(z)` gives
  the reduced point and fails.
- `I = 0` gives `T` with its whole structure sheaf.
- `I = O_T` gives the empty analytic subspace.

### C0.3 Holomorphic vector bundles and locally free modules

Prove `holomorphicBundleDictionary` as the identification of ComplexKahlerGeometry K4's
native bundle–sheaf equivalences, at fixed rank and componentwise varying rank, with the finite locally free subcategory of
`CoherentAnalyticModule M`. Here `M` is a finite-dimensional complex manifold, with
`IsManifold 𝓘(ℂ, EM) ω M`, viewed as an analytic space via its zero-ideal charts.
The ring-sheaf isomorphism of C-1.1 and C0.1's open/module transports identify K4's
holomorphic section sheaf on each open with this same native `SheafOfModules` object.
For each `r : ℕ`, the supplied equivalence uses native `VectorBundle ℂ` with model
`Fin r → ℂ` and holomorphic transitions and AlgebraicVectorBundles L0B's
`isFiniteLocallyFreeOfRank` predicate. Identify its unit, counit, morphism and pullback
maps after the ring-sheaf transport. For arbitrary locally constant finite
rank, K4.ComponentwiseFiniteRankAssembly supplies the varying-rank equivalence between
componentwise native holomorphic bundles, with rank function `r : ConnectedComponents M → ℕ`
and all holomorphic fibrewise linear maps, and locally free `O_M`-modules of locally constant
finite rank, through the section sheaf on the open component cover. This section uses the
rank-stratum presentation: a locally constant `ρ : M → ℕ` and a bundle with model fibre
`Fin r → ℂ` on each clopen stratum `M_r = {x | ρ x = r}`, a morphism being a holomorphic
bundle map on each intersection of rank strata (source and target ranks may differ). Each
`M_r` is a union of components, so restricting to components with `r C = ρ` on `C` gives an
equivalence of the stratum presentation with K4's componentwise category; prove that it
preserves section sheaves, so that composing with K4's assembly identifies the full finite locally
free category, with no global bound on `ρ` or connectedness assumption, with the finite
locally free subcategory of `CoherentAnalyticModule M` after the ring-sheaf transport. Tensor products use the common rank-stratum refinement
and pointwise product of ranks; duals preserve ranks, exterior powers use binomial ranks,
determinants have rank one, and pullback uses `ρ ∘ f`. Compare determinants on fixed-rank
subcategories and on the core of all objects, as in AlgebraicVectorBundles L0C. Prove that these operations correspond
to the module operations of AlgebraicVectorBundles. K4's section/reconstruction equivalence and componentwise assembly supply the unit and
counit; this section constructs no other section functor or bundle gluing, and adds only the
stratum/component comparison and the operation comparisons just stated (Demailly, II.3.1–3.6,
pp. 83–86).
*Needs:* `coherentOperations`; RealAnalyticGeometry R3.2 item 0's coherence and
finite-presentation comparison; C-1.1's native ring-sheaf comparison;
ComplexKahlerGeometry K4 (fixed-rank section/reconstruction equivalence and
K4.ComponentwiseFiniteRankAssembly); AlgebraicVectorBundles L0B–L0C (finite local freeness and operations).

**Checks.**

- Rank zero: the model fibre `Fin 0 → ℂ` gives the zero section sheaf, and its determinant is `O_M`.
- Fixed positive rank: the trivial model bundle `M × (Fin r → ℂ)` has section sheaf `O_M^r`;
  its dual and pullbacks agree with the fixed-rank dictionary.
- Replacing module frames by holomorphic matrices `h_i` replaces transition matrices by
  `h_i⁻¹ g_ij h_j`; the supplier's change-of-frame isomorphism induces the same section-sheaf
  isomorphism and the same dictionary counit.
- On `M = ℂ ⊔ ℂ`, glue rank one on the first component and rank two on the second to obtain
  `O ⊔ O²`. No single fixed-model-fibre bundle on all of `M` represents this object; the
  clopen-stratum carrier does, and its second exterior power has ranks `(0,1)`.
- On `M = ℂ ⊔ ℂ` with rank one on both components, the stratum `M_1` is all of `M` while
  K4's componentwise object has rank function `(1,1)`; the stratum/component comparison
  sends the single stratum bundle to its two restrictions, with the same section sheaf `O_M`.

### C0.4 Coherent analytification

Define `CoherentAnalytification X` for `X` locally of finite type over `ℂ`: the functor from
coherent `O_X`-modules (Tau Ceti's `TauCeti.AlgebraicGeometry.FinitelyPresentedSheaf` carrier over
a locally Noetherian scheme) to `CoherentAnalyticModule X^an` sending `F` to
`F^an = O_{X^an} ⊗_{φ_X⁻¹O_X} φ_X⁻¹F`, i.e. Mathlib's pullback along `φ_X`. A local finite
presentation of `F` pulls back to one of `F^an`, and `O_{X^an}` is coherent, so `F^an` is coherent.
Its exactness is the exact-analytification assertion of `completedAnalyticStalkComparison`. Its API: the displayed tensor pullback; pullback of morphisms, preserving identities and composition; `(F ⊗ G)^an ≅ F^an ⊗ G^an`, natural; and `(O_X/I)^an ≅ O_{X^an}/I·O_{X^an}` for a coherent ideal `I` (SGA 1, Exposé XII, §1.3, printed
p. 241). *Needs:* Tau Ceti `TauCeti.AlgebraicGeometry.FinitelyPresentedSheaf`;
§C-1.1 `complexSchemeAnalytification`; `CoherentAnalyticModule`.

**Checks.**

- `(O_X)^an = O_{X^an}` canonically.
- `(O_X^r)^an = O_{X^an}^r`, including `r = 0`.
- For `X = Spec ℂ[ε]/(ε²)`, `(O_X)^an` is the
  length-two algebra `ℂ[ε]/(ε²)` on one point; an analytification of the reduced space would give
  `ℂ`.

On F2.4's smooth finite-type domain, its bundle analytification is the finite locally
free specialization of `CoherentAnalytification`, reconstructed through C0.3's
`holomorphicBundleDictionary`. In local frames both use the same analytified transition
matrices. The identification commutes with restriction, pullback along scheme maps and
change of frame, including locally varying rank; it needs no properness assumption.

Prove `coherentAnalytification_faithful`: for `X` locally of finite type over `ℂ`, coherent
analytification is faithful and reflects isomorphisms and zero objects. A nonzero coherent module
has a closed point in its support (finite type over `ℂ` is Jacobson), closed points are complex
points (§C-1.1, by `AlgebraicGeometry.pointEquivClosedPoint`), and at a complex point
`O_{X,x} → O_{X^an,x}` is a flat local homomorphism, hence faithfully flat, so the stalk of the
analytification is nonzero; apply this to kernels, cokernels and images
(SGA 1, XII, Proposition 1.3.1 and its proof, printed pp. 241–242). The functor is not full when `X`
is not proper: on `A¹` multiplication by `exp(z)` is an endomorphism of `O_{A¹,an}` that is not
algebraic (Serre, *GAGA*, n° 12, Remarque 1, printed p. 20, notes that the comparison theorems fail
for affine varieties).
*Needs:* `CoherentAnalytification`; §C-1.2
`completedAnalyticStalkComparison` (flatness); Mathlib (a flat local homomorphism of local rings is
faithfully flat); Mathlib `JacobsonSpace` (schemes locally of finite type over a field); §C-1.1
(the image of `φ_X` is the set of closed points) with Mathlib `AlgebraicGeometry.pointEquivClosedPoint`.

Prove `coherentPullbackOperations`: analytification commutes, by the canonical maps, with tensor
products and internal Hom of coherent modules, with dual and determinant of finite locally free
modules, with restriction to opens, with direct image along closed immersions and with short exact
sequences. For internal Hom present the first argument by two finite free modules and use exactness
of analytification on the resulting kernel; tensor, exterior powers and determinants follow from
the monoidal structure of pullback and local frames (Serre, *GAGA*, n° 14, Lemma 6 and its proof,
printed p. 22; SGA 1, XII, 1.1 a) and 1.3, printed pp. 240–241). *Needs:* `coherentAnalytification_faithful`;
`coherentOperations`; `completedAnalyticStalkComparison` (exact analytification).

### C0.5 The exchange map for higher direct images

Define `HigherImageComparison f F`. For a morphism `f : X → S` of schemes locally of finite type
over `ℂ`, the square formed by `φ_X`, `φ_S`, `f` and `f^an` commutes, and for every `O_X`-module `F`
there is a canonical morphism in the derived category of `O_{S^an}`-modules
`θ_{f,F} : φ_S^*(Rf_*F) → Rf^an_*(F^an)`, the adjoint of `F → Rφ_{X*}φ_X^*F` pushed forward along
`f`; on cohomology sheaves it gives `θ^q_{f,F} : (R^q f_*F)^an → R^q f^an_* F^an` whenever the left
side is defined as an analytification (for instance when `R^q f_*F` is coherent). The map is defined
for all `f`; properness is only used to prove it invertible, which is
`properSchemeGagaPushforward`. Its API: `θ⁰` is the pullback–pushforward adjunction map; a morphism of modules gives commuting squares in every degree; for an open `V ⊆ S` with `f_V : f⁻¹(V) → V`, the restriction of `θ_{f,F}` to `V^an` is `θ_{f_V,F|f⁻¹(V)}` under the identifications of both direct images with their restrictions and of `V^an` with the open `φ_S⁻¹(V)`; and for composable `f`, `g` the derived `θ` of `g ∘ f` is the composite of the exchange maps, compatibly with the Leray edge maps (SGA 1, XII, 4.1 and (4.1.1), printed pp. 247–248, for the degreewise maps `θ^q` and
their invertibility for proper `f` in Theorem 4.2, pp. 248–249; the derived form and the
composition law are the construction given here). *Needs:* `CoherentAnalytification`;
SchemeAndStackFoundations §2.1 `Sheaf.higherDirectImage`, §2.2 `leray_spectral_sequence`.

**Checks.**

- For `f = id`, `θ⁰` is the identity and all positive higher
  images vanish on both sides.
- For `P¹ → Spec ℂ` and `O(−2)`, `θ¹` sends the class of the inverse
  Laurent monomial `z₀⁻¹z₁⁻¹` in the algebraic Čech complex of the standard cover to the same class
  in the analytic Čech complex; a comparison built from arbitrary chosen isomorphisms in each degree
  would not be pinned by this.
- For `Spec ℂ[ε]/(ε²) → Spec ℂ`, `θ⁰` is the identity of the
  two-dimensional algebra and keeps `ε ≠ 0`.

### C0.6 Fibre-dimension loci

Define and prove `analyticSetGeometry` on reduced complex analytic spaces: local dimension,
finite decompositions of analytic germs into irreducible branches, the closed analytic singular
locus and dense open manifold regular locus. On Hausdorff second-countable spaces, construct the
locally finite global irreducible components, distinguishing them from branches at a point.
For each irreducible germ of dimension `d`, construct a finite projection of a sufficiently small
representative onto a polydisc in `ℂᵈ`, an analytic discriminant, and a constant positive sheet number
off that discriminant. Construct finite analytic normalization, its isomorphism over the regular
locus and its stalk description by integral closure in the total ring of fractions. Prove
compatibility with open restriction and invariance of local dimension under nilpotent reduction.
Consume ComplexKahlerGeometry K3's reduced analytic-set geometry and finite projections on
ambient chart domains. This target descends them to the analytic-space carrier of C-1.1,
proves chart independence and constructs the finite normalization there, using the supplied
Weierstrass and coherence APIs (Demailly, II §§4–7, pp. 90–115, especially II.4.7,
II.4.19, II.4.31, II.5.3 and II.7.9–7.15). *Needs:* §C-1.1
(`ComplexAnalyticSpace` and its coherent-structure-sheaf assertion); ComplexKahlerGeometry K3's reduced chart geometry
and Weierstrass division.

**Checks.**

- A reduced point has dimension zero, is regular and is its own normalization; a nilpotent
  thickening of the point still has dimension zero.
- The node `xy = 0` has two branches at zero, singular locus `{0}`, and normalization the disjoint
  union of the two lines.
- The cusp `y² = x³` has one branch at zero and a nontrivial normalization
  `t ↦ (t²,t³)`; projection to `x` has two sheets away from zero.

Prove `fibreDimensionLoci` (Cartan–Remmert): for a holomorphic map `f : T → S` of finite-dimensional
complex analytic spaces and `k ≥ 0`, the set
`A_k = {x ∈ T : dim_x f⁻¹(f(x)) ≥ k}` is a closed analytic subset of `T` (with its reduced
structure). Properness is not assumed. Upper semicontinuity of the fibre dimension (Demailly,
II.8.2, p. 116) shows `A_k` is closed; analyticity is the stronger statement (Peterzil–Starchenko,
*Complex analytic geometry in a nonstandard setting*, Theorem 7.2 and Lemma 8.2, author PDF
pp. 21–23, where analyticity of `A_k` is quoted from Whitney, *Complex Analytic Varieties*,
Theorem 9F, p. 240, whose proof is the one relied on). Nilpotents do not change local fibre
dimensions. Only the `B_k` statement of `remmertProperImage` (C4.1) uses the analyticity; elsewhere
closedness suffices. *Needs:* §C-1.1
(`ComplexAnalyticSpace` and its fibre products); `analyticSetGeometry`.

### C0.7 Coherent analytification on algebraic spaces

Prove `analyticEtaleDescent`. Let `X` be a locally separated algebraic space of finite type over `ℂ`,
`U → X` an étale presentation by a scheme, `R = U ×_X U`. Then `U^an → X^an` (from
`complexSpaceAnalytification`) is a surjective local biholomorphism with
`R^an ≅ U^an ×_{X^an} U^an`, and pullback identifies coherent analytic modules on `X^an` with
coherent analytic modules on `U^an` equipped with effective descent data along `R^an ⇉ U^an`.
Defining `F^an` for a coherent `O_X`-module `F` as the descent of `(F|_U)^an` with the analytified
descent datum gives a functor `SpaceCoherentAnalytification X`, independent of the presentation up
to canonical isomorphism, extending `CoherentAnalytification` on schemes, exact and faithful, and
compatible with the algebraic étale descent of AlgebraicModuliForArithmeticGeometry Layer 3 and
SchemeAndStackFoundations Layer 1. The charts `U` need not be proper and no GAGA statement is made about
them (Hall, *GAGA theorems*, Example 9.8, pp. 23–24, for the analytification of locally separated
algebraic spaces, under which étale morphisms become local isomorphisms; SGA 1, XII, §1, printed
pp. 239–242, and §3, 3.1 (iii), 3.2 (i) and Remark 3.3 a), printed pp. 244–247, for étale and
surjective morphisms of schemes; the effective descent of coherent modules along the surjective
local biholomorphism `U^an → X^an` is sheaf gluing on the analytic side and is proved here). *Needs:* §C-1.2 `complexSpaceAnalytification`;
`CoherentAnalytification`; `coherentAnalytification_faithful`; SchemeAndStackFoundations §§1.1, 1.3,
1.6, 1.8, 1.9 and 1.11 (descent, étale presentations, fibre products, local separatedness and
quasi-coherent modules on algebraic spaces with `QCoh.presentationEquiv`);
AlgebraicModuliForArithmeticGeometry Layer 3.

The functor preserves tensor, coherent internal Hom, open restriction and closed
pushforward by descent of C0.4's comparisons. Finite local presentations and flat analytic
stalk maps compare every coherent local Ext sheaf; this does not assert global Ext or
cohomology isomorphisms on nonproper charts. Glue the canonical morphism of ringed sites
and the adjunction construction of C0.5 to define cohomology and derived exchange maps
for morphisms of these spaces. Their pullbacks to étale charts agree with the scheme maps;
prove compatibility with refinement, composition and local-to-global Ext spectral sequences.
Invertibility under properness is C1.9. Algebraic descent is specifically
AlgebraicModuliForArithmeticGeometry §3.5 `ModuliDescent.coherentPresentationDescent`,
using [Stacks 04W8](https://stacks.math.columbia.edu/tag/04W8),
[07UB](https://stacks.math.columbia.edu/tag/07UB) and
[07UC](https://stacks.math.columbia.edu/tag/07UC) for the locally Noetherian
coherent category. Analytic descent is local gluing along local biholomorphisms, with
C0.1's native restrictions, and uses no proper GAGA theorem.
*Needs:* C0.1–C0.5; §C-1.2; AlgebraicModuliForArithmeticGeometry §3.5 and §7.7;
SchemeAndStackFoundations §§1.10–1.11 and §2.2.

**Checks.**

- For a scheme `X` with the identity presentation the functor is
  `CoherentAnalytification X`, including on the dual-number point, where `(O_X)^an = ℂ[ε]/(ε²)`.
- For the presentation `U ⊔ U → X` by two copies of the same
  chart, the restriction of the descended module to either copy of `U^an` is `(F|_U)^an`;
  the descent isomorphism identifies the two pullbacks rather than doubling the module.
  For `z ↦ z² : G_m → G_m` and `F = O/(t−1)`, the descended support is `{t=1}` on the base,
  while its pullback to either chart has support `{z=±1}`.
- On the affine line with doubled origin (a locally
  separated, non-separated algebraic space) the structure sheaf analytifies to the structure sheaf of
  the non-Hausdorff analytic space; the construction does not require separatedness.

### C0.8 Resolution of complex analytic germs

Let `V` be a reduced complex analytic space of §C-1.1 whose underlying space is Hausdorff and second
countable, with the singular locus `Sing V`, the regular locus `V ∖ Sing V` and the global irreducible
components of §C0.6. A *resolution* of `V` is a holomorphic map `π : Ṽ → V` from a complex manifold
`Ṽ` whose underlying space is Hausdorff, proper in that inverse images of compact sets are compact (for
a Hausdorff source and target these are the proper analytic morphisms of §C-1.1), that restricts to a
biholomorphism from `Ṽ ∖ π⁻¹(Sing V)` onto `V ∖ Sing V` and induces a
bijection from the irreducible components of `Ṽ`, which are its connected components, onto those of `V`
(Popescu-Pampu, *Complex singularities and contact topology*, Winter Braids Lect. Notes 3 (2016),
Exp. III, Definition 2.32). Construct the *blow-up* of a complex manifold `M` whose underlying space is
Hausdorff along a closed complex submanifold `C` of positive codimension: near a point of `C`, in
holomorphic coordinates on a neighbourhood `U′ × U″ ⊆ ℂˢ × ℂᵐ`, `s ≥ 1`, in which `C` is `{0} × U″`
(ComplexKahlerGeometry §1.2), it is `b⁻¹(U′) × U″` with the map `b × id`, where `b : E → ℂˢ` is the
incidence blowup of `0 ∈ ℂˢ` of ComplexKahlerGeometry §7.4. Prove that a holomorphic change of such
coordinates lifts to a biholomorphism between these charts, so that they glue, with `M ∖ C`, to a
complex manifold whose underlying space is Hausdorff, with a proper holomorphic map to `M` that is
biholomorphic over `M ∖ C` and under which the preimage of `C` is a smooth hypersurface (Demailly,
VII.12.1–12.3, pp. 354–356; Popescu-Pampu, Definition 2.41). For a closed complex submanifold `C` of
`V` that contains no irreducible component of `V`, the *blow-up* of `V` along `C` is, over an open set
where `V` is a closed analytic subset of an open `Ω ⊆ ℂᴺ` in which `C` is a closed submanifold, the
closure of the preimage of `V ∖ C` in the blow-up of `Ω` along `C`: the strict transform of `V`
(Popescu-Pampu, Definitions 2.38 and 2.41). Prove that these local models do not depend on the
embedding and glue to a reduced complex space whose underlying space is Hausdorff, with a proper
holomorphic map to `V`, biholomorphic over `V ∖ C`.

Prove: every germ `(V, x)` of a reduced complex analytic space has a representative, an open
neighbourhood `V` of `x`, with a resolution `π : Ṽ → V` that is the composite of finitely many blow-ups
along closed complex submanifolds, each lying over the singular locus of `V` (Hironaka; Popescu-Pampu,
Theorem 2.40, and the remark after Definition 2.41 that Hironaka's proof applies to complex analytic
germs).

*Route.* The analytic local ring `O_{V,x}` is a reduced Noetherian local `ℚ`-algebra, a quotient of a
convergent power series ring, whose completion is the corresponding quotient of the formal power
series ring (§C-1.2). Prove that it is quasi-excellent: its formal fibres are regular by the Jacobian
criterion in characteristic zero, the derivations `∂/∂zᵢ` of the convergent power series ring
extending to its completion. ResolutionOfSingularitiesCharacteristicZero §7.5 then resolves
`Spec O_{V,x}` by a finite sequence of blow-ups in regular centres over the singular locus. Each
scheme of the sequence is the projective spectrum over `O_{V,x}` of a finitely generated graded
algebra, so each centre is cut out by finitely many homogeneous equations whose coefficients are
germs at `x`; over a small representative these define a closed analytic subspace of the
corresponding analytic blow-up, by a coherent ideal (§C0.2). At a point over `x` the analytic local
ring of the analytic blow-up and the local ring of the scheme-theoretic blow-up at the corresponding
closed point have the same completion, so regularity passes from the algebraic centres and the
algebraic source to their analytic counterparts near the fibre over `x`. That fibre is compact, so
after shrinking the representative every centre is a closed submanifold and the last space is a
complex manifold. The composite is biholomorphic over the regular locus because every centre lies
over the singular locus, and bijective on irreducible components because the regular locus is dense
in each component (§C0.6).

*Needs:* §C-1.1 (`ComplexAnalyticSpace`, reduced spaces and local models); §C-1.2 (completed stalks);
§C0.2 (coherent analytic ideals and closed subspaces); §C0.6 (`analyticSetGeometry`: singular and
regular loci, global irreducible components); ComplexKahlerGeometry §1.2 (holomorphic submanifolds);
ComplexKahlerGeometry §7.4 (the incidence blowup of `0 ∈ ℂˢ`);
ResolutionOfSingularitiesCharacteristicZero §7.5 (strong resolution of quasi-excellent schemes).

**Checks.**

- A complex manifold is resolved by its identity map, with no blow-up.
- The cusp `y² = x³` is resolved by one blow-up of the origin: in the chart `y = vx` of the blow-up of
  `ℂ²` its strict transform is the smooth curve `v² = x`, and the composite with the blow-down is the
  normalization `t ↦ (t², t³)`.
- The node `xy = 0` is resolved by one blow-up of the origin, whose strict transform is two disjoint
  lines: the resolution has two connected components, as the node has two irreducible components; the
  normalization of one branch alone is proper and biholomorphic over the regular locus of that branch
  but misses the other component.
- The blow-up of a point of `ℂ²` is proper and an isomorphism off the point, but it is not a
  resolution of `ℂ²`: a resolution is biholomorphic over the whole regular locus, so its centres lie
  over the singular locus.
- The source of a resolution must be Hausdorff: over the node `xy = 0`, map the line with doubled
  origin onto the axis `y = 0` by `t ↦ (t, 0)` on each copy, and a further line onto the axis `x = 0` by
  `t ↦ (0, t)`. This map `π` has compact inverse images of compact sets, is biholomorphic over the regular
  locus and is bijective on irreducible components, but for every polydisc `B` about the origin,
  Mayer–Vietoris over the two copies of the disc `D = B ∩ {y = 0}` gives `H¹(π⁻¹(B), O) ≅ O(D*)/O(D)`
  for the punctured disc `D*`, in which the classes of `t⁻ⁿ`, `n ≥ 1`, are independent; for the
  resolution of the node above this group is zero.

### Examples

- On `ℂ`, multiplication by `z` on `O/(z²)` has kernel `zO/(z²)` and cokernel `O/(z)`, both coherent;
  the kernel is not free of rank one over `O`.
- For `f : ℂ² → ℂ`, `(z, w) ↦ zw`, every fibre has local dimension one, so `A₁ = ℂ²` and `A₂ = ∅`;
  for the blow-up of `ℂ²` at `0`, `A₁` is the exceptional curve and `A₀` is the whole source.
- The locally finite-type scheme `∐_{n≥0} Aⁿ_ℂ` analytifies to `∐_{n≥0} ℂⁿ`, with locally
  finite dimension and no uniform dimension bound.
- On `A¹`, the holomorphic endomorphism of `O_{A¹,an}` given by multiplication by `exp(z)` is not the
  analytification of an algebraic endomorphism: analytification is exact and faithful but not full
  on nonproper schemes.
- On `P¹`, the analytic dual of `O(1)^an` is `O(−1)^an` and the determinant of `O(1) ⊕ O` is `O(1)`.

### Dependencies

§§C-1.1–C-1.2; ComplexKahlerGeometry K3–K4; RealAnalyticGeometry R3.2 item 0;
AlgebraicModuliForArithmeticGeometry §3.5 and §7.7; SchemeAndStackFoundations Layers 1–2; Mathlib `JacobsonSpace`; TauCetiRoadmap.AlgebraicVectorBundles; Mathlib sheaves of modules and vector bundles; Tau
Ceti `FinitelyPresentedSheaf`.

## Layer C1: Analytic coherent cohomology and GAGA

Sections C1.1–C1.8 compute coherent analytic cohomology by analysis alone, providing the
inputs for coherent GAGA in C1.9 and Chow's theorem in C4. Their outputs are Cartan's theorem B on strongly 1-complete spaces, Cartan–Serre finiteness on compact
spaces, the cohomology of analytic twisting sheaves on projective space in every degree, and
Serre's analytic generation, vanishing and finite twist presentations. Smooth forms on open subsets
of `ℂⁿ` use Mathlib's `ContDiff ℝ ∞` functions; `∂̄ = d''` is the `(0,1)`-part of the real
derivative, `∂f/∂z̄ⱼ = ½(∂f/∂xⱼ + i ∂f/∂yⱼ)`.

### C1.1 The supplied local Dolbeault resolution

Consume ComplexKahlerGeometry K2's parameter-dependent one-variable `∂̄` solver, which K2
builds from the scalar compact-support Cauchy–Green and finite-rank Runge inputs it consumes; this roadmap consumes no
scalar solution operator from elsewhere. It supplies smooth `(p,q)` primitives for `q ≥ 1` on polydiscs, with jointly
smooth holomorphic parameters, and the fine resolution of holomorphic `p`-forms on a
finite-dimensional Hausdorff second-countable complex manifold.
Prove `localDolbeault` as the comparison of that supplied resolution with C0's sheaves:
under C-1.1's ring-sheaf identification and `holomorphicBundleDictionary`, its degree-zero
kernel is the same native module `Ω^p`, its augmentation is the holomorphic-section
inclusion, and its restrictions and pullbacks commute with those of C0. The induced
Dolbeault/sheaf-cohomology isomorphism is K2's Ext-based comparison on this carrier.
For a holomorphic finite-rank bundle use K4's section sheaf and K2's bundle-valued
comparison, stratum by stratum when ranks vary. This proves equality of the comparison
maps through local frames and their change-of-frame equations (Demailly, I.3.29, p. 28;
Serre, *Faisceaux analytiques sur l'espace projectif*, exposé 18, §1, nos. 1–3,
pp. 18-1–18-4, for holomorphic parameters).
*Needs:* ComplexKahlerGeometry K2 (parameter-dependent solver and fine resolution), K3–K4;
C-1.1; C0.1–C0.3. No local scalar solution operator is constructed here.

**Checks.**

- In degree `(0,0)` the kernel consists of the same holomorphic functions as K4's ring
  sheaf; on `ℂ` the function `exp(z)` is included.
- With no parameters, for a smooth compactly supported function `g` on `ℂ` equal to one near
  zero, the supplied solution `u` of `∂̄u = g` has `∂̄u(0) = 1`; the Cauchy kernel
  `1/(π(z−w))` with Lebesgue area realizes it, and the kernel `1/(z−w)` without the factor
  `1/π` would give `∂̄u(0) = π`.
- If the input depends holomorphically on a parameter, the transported primitive retains
  that dependence; a partition of unity in that complex parameter is not permitted.
- A bundle of ranks one and two on `ℂ ⊔ ℂ` gives the supplied resolution on each component,
  with the same sheaf restriction maps as C0.3.

### C1.2 Supplied Hodge operators and their normalization

Use ComplexKahlerGeometry K5a's pointwise real star and its complex-linear extension on
DifferentialGeometry's actual exterior/alternating bundles, with the supplied Riemannian
volume density and geometric L² pairing. Under the conjugate-first metric convention,
`α ∧ *β̄ = h(β,α) vol`; the conjugation belongs to the pairing, not to the linear star.
Use the supplied codifferential `δ = (−1)^{m(r+1)+1} * d *` and nonnegative Laplacian
`Δ_d = dδ + δd`. K5b.0 supplies the type-form adjoint and Dolbeault symbol, and K6.0
supplies `[Λ,∂̄] = −i∂*`, `[Λ,∂] = i∂̄*` and `Δ_d = 2Δ_∂ = 2Δ_∂̄` on Kähler
manifolds. These are local identities; no compactness assumption is used. General
Hermitian manifolds retain their torsion terms (Demailly, VI.3.1–3.14, pp. 291–294;
VI.6.1–6.9, pp. 304–307).
*Needs:* ComplexKahlerGeometry K5a pointwise/formal-adjoint layer, K5b.0 and K6.0.

**Checks for the supplied normalization.**

- The star on a positively oriented point is `id`, and on a negatively oriented point
  it is `−id`, agreeing with Mathlib's signed degree-zero volume forms.
- On the positively oriented Euclidean plane, `*dx = dy`, `*dy = −dx`, and
  `*(iα) = i(*α)`; reversing orientation changes the star's sign.
- On real two-dimensional one-forms, `δ = −*d*`; on functions the supplied nonnegative
  `Δ_d` is `−laplaceBeltrami`, and in `ℝ³` takes `x₁²` to `−2`.

For the Euclidean adapter `hodgeLaplacianFun`, prove compatibility with the function
part of the supplied Laplacian, complexification, and linearity on twice differentiable
real functions. It is the negative of Mathlib's `Laplacian.laplacian` and of
DifferentialGeometry's `laplaceBeltrami` (Demailly, VI.3.9–3.14, pp. 292–294).
*Needs:* ComplexKahlerGeometry K5a's function-Laplacian comparison;
Mathlib `Laplacian.laplacian`.

**Checks for `hodgeLaplacianFun`.**

- Constants have value zero.
- On `ℝ³`, the value on `x₁²` is `−2`.
- On a zero-dimensional Euclidean space every function is constant and the operator is zero.

### C1.3 Supplied Chern connection and curvature conventions

Use ComplexKahlerGeometry K4's unique Chern connection on a native finite-rank
holomorphic bundle with smooth Hermitian metric, through C0.3's section-sheaf
identification. Identify its `(0,1)` operator with C1.1's transported Dolbeault operator.
The conjugate-first local metric is `h(s,t) = s* H t`, so the supplied connection and
curvature are `D = d + H⁻¹∂H` and `Θ = ∂̄(H⁻¹∂H)`. Its `(1,1)` curvature, metric
compatibility and tensor/dual/pullback laws use K4's native maps (Demailly, V.10.3 and
V.12.1–12.2, pp. 267–269). Prove the convention comparisons on these maps: the Hodge
pairing is `h(β,α)`, a line metric `e^{−φ}` has `Θ = ∂∂̄φ`, and the normalized real
Chern form is `(i/2π)Θ`. With the supplier's `d^c = i(∂̄−∂)` and this roadmap's
`d_c = d^c/(4π)`, prove `dd_c = (i/2π)∂∂̄`; these operators are related by a scalar
comparison, not definitional equality.

Consume ComplexKahlerGeometry K6.0's local Bochner–Kodaira identity on Kähler manifolds:
`Δ''_E = Δ'_E + [iΘ(E),Λ]`. The corresponding compact-support energy identity uses
K5a's geometric L² pairing, K5b.0's adjoint and these same curvature conventions
(Demailly, VII.1.1–1.3, pp. 329–331). Verify its transport through the section/type
comparisons; all torsion terms vanish under the stated Kähler hypothesis.
*Needs:* `holomorphicBundleDictionary`; `localDolbeault`; ComplexKahlerGeometry
K4, K5a's local formal adjoints, K5b.0 and K6.0.

**Checks.**

- The trivial line with constant metric has `D = d` and `Θ = 0` under both section carriers.
- The metric `e^{−|z|²}` has `Θ = dz ∧ dz̄` and positive `iΘ`; its Chern form is
  `(i/2π)dz ∧ dz̄ = dd_c |z|²`, fixing the `4π` adapter.
- On `ℂ²`, the curvature commutator of this Gaussian line is `−id` on `(0,1)`
  and `+id` on `(2,1)` for `ω = iΣ dzⱼ ∧ dz̄ⱼ`; positivity cannot be moved between
  bidegrees without the canonical-bundle twist.

### C1.4 The weighted L² estimate

Prove `weightedDolbeaultEstimate` as the transport of RealAnalyticGeometry R3.1's
weighted theorem through C0.3's bundle–sheaf dictionary. Let `(M, ω)` be a complete
Kähler manifold of positive complex dimension `n`, Hausdorff, second countable and without
boundary, and `E` a finite-rank holomorphic bundle with a smooth Hermitian metric. For `1 ≤ k ≤ n`, a smooth real weight `φ` and pointwise
positive definite `B = [iΘ(E) + i∂∂̄φ ⊗ id_E, Λ]` on `(n,k)`-forms,
distributionally closed weighted L² data `f` with finite inverse-curvature integral
admit the minimal solution with
`∂̄u = f` and `∫ |u|²e^{−φ} ≤ ∫ h(B⁻¹f,f)e^{−φ}`.
If `B ≥ ε id` for a constant `ε > 0`, then
`‖u‖_φ ≤ ε^(−1/2) ‖f‖_φ`; pointwise positivity alone supplies no uniform
closed-range constant. Use R3.1's maximal distributional domain, adjoint, graph-domain
density and weighted local regularity, including smoothness for smooth data; their
construction belongs to that supplier (Demailly, VIII.3.2–3.3, pp. 368–369;
VIII.4.5–4.8, pp. 371–372).

Identify the bundle-valued `(0,k)` Dolbeault complex with the `(n,k)` complex valued
in `E ⊗ K_M⁻¹`, with its induced metric. Prove that C0.3's section-sheaf transport
intertwines this supplied canonical identification, its `∂̄`, norms and curvature
operator with C1.1–C1.3's geometric conventions. The metric curvature of `K_M⁻¹`
remains in `B`; retain positivity and finite inverse-energy hypotheses on that twisted
bundle. The distributional equation commutes with open restriction: the global solution
restricts to a solution, whose integrals on that open obey the global bound. Minimality
and the adjoint's boundary domain need not persist on restriction. Applying the theorem
anew on an open set requires a complete metric there.
*Needs:* RealAnalyticGeometry R3.1 (weighted theorem, canonical twist, graph-domain
density and regularity); C0.3; C1.1–C1.3; ComplexKahlerGeometry K4 (Chern connection) and
K5a (geometric L² sections and the bundle Sobolev scale).

**Checks for the weighted comparison.**

- `B = 0` is outside the positive-definite hypothesis. For zero data the minimal solution
  is nevertheless zero; the comparison does not assert solvability for arbitrary data
  with zero curvature.
- On complete `ℂⁿ` with a Gaussian line metric, the `(n,k)` curvature eigenvalue is `k`
  in the `ω = iΣ dzⱼ ∧ dz̄ⱼ` convention, giving the bound `k^(−1/2)` for `k ≥ 1`.
- A positive curvature eigenvalue tending to zero gives a pointwise inverse-weight
  estimate, with no asserted constant `ε`; restricting to an incomplete open ball
  does not by itself satisfy the complete-metric hypothesis.
- For scalar `(0,k)` data the canonical identification uses `E ⊗ K_M⁻¹` with its
  induced metric; the Ricci contribution remains in `B`.

### C1.5 Strongly 1-complete spaces and Cartan A/B

Use `SteinManifold M` for RealAnalyticGeometry R3.0–R3.1's Stein predicate on a
finite-dimensional Hausdorff second-countable complex manifold: holomorphic convexity,
global point separation and holomorphic local coordinates supplied by global functions.
Transport its holomorphic functions, compact hulls, separating functions and coordinate
maps through C-1.1's structure-sheaf comparison. The holomorphic hull of a compact `K`
is `{x : ∀ f ∈ O(M), |f(x)| ≤ sup_K |f|}`; the empty hull is empty.
Use R3.1's equivalence with a smooth strictly plurisubharmonic exhaustion, including
its countable-discrete dimension-zero case (Demailly, I.6.6–6.8 and I.6.13–6.18, pp. 47–51).
*Needs:* RealAnalyticGeometry R3.0–R3.1 (Stein predicate and exhaustion criterion);
§C-1.1 `HolomorphicStructureSheaf`.

**Checks.**

- `ℂⁿ`, including `n = 0`, is Stein: coordinates separate points and bound compact hulls.
- A polydisc with positive radii is Stein; its compact hull stays inside a smaller closed polydisc.
- `P¹` is holomorphically convex but not Stein: its global holomorphic functions are constant,
  so they neither separate distinct points nor supply local coordinates.

Define `StronglyOneComplete T` for a Hausdorff second-countable complex analytic space `T`: there is a smooth exhaustion
function `ψ : T → ℝ` (all sublevel sets relatively compact) that is strictly plurisubharmonic,
meaning that `T` is covered by local embeddings into opens `Ω ⊆ ℂᴺ` on which `ψ` extends to a smooth
function with positive definite complex Hessian. Its API: a closed analytic subspace of a strongly 1-complete space is strongly 1-complete, by restricting `ψ`; products, with `ψ₁ + ψ₂`; and a Stein manifold is strongly 1-complete (Demailly, I.6.13–6.18,
pp. 49–51, for manifolds; IX.2.1, IX.2.5 and IX.2.7, pp. 409–410, for analytic schemes).
*Needs:* §C-1.1 (`ComplexAnalyticSpace`, local embeddings);
`SteinManifold` and RealAnalyticGeometry R3.1's exhaustion theorem for
the Stein case of `StronglyOneComplete`.

**Checks.**

- A polydisc `∏ {|zᵢ| < rᵢ}` is strongly 1-complete with
  `ψ = |z|² − Σ log(rᵢ² − |zᵢ|²)`.
- `ℂᵃ × (ℂ*)ᵇ` is strongly 1-complete with
  `ψ = |z|² + |w|² + Σ (log|wⱼ|)²`; `|z|² + |w|²` alone is not an exhaustion near `wⱼ = 0`.
- A compact space of positive dimension, such as `P¹`, is not
  strongly 1-complete (a strictly plurisubharmonic function has no interior maximum on a positive
  dimensional space); the point is.

Prove the complete-Kähler-metric assertion of `StronglyOneComplete` as the manifold transport of
RealAnalyticGeometry R3.1's complete exhaustion metric. Given a smooth strictly
plurisubharmonic exhaustion `ψ`, identify its supplied complete Kähler metric
`i∂∂̄χ(ψ)` on C-1's manifold carrier, for the increasing convex `χ` chosen by that
supplier. For nonnegative `ψ`, the choice `χ(t) = t + t²` gives
`ω̂ = i∂∂̄ψ + i∂∂̄(ψ²)` and the bound by `2i∂ψ ∧ ∂̄ψ` controls the lengths of
escaping paths. Compare the metric, Levi form and path lengths under the transport
(Demailly, VIII.2.4, pp. 366–367, and VIII.5.2, p. 372).
*Needs:* `StronglyOneComplete`; RealAnalyticGeometry R3.1 (complete metric and
length bound); DifferentialGeometry's metric, forms and length APIs.

**Checks.**

- On `ℂⁿ`, `ψ = |z|²` gives a metric dominating the complete Euclidean metric.
- On the unit disc, `ψ = −log(1 − |z|²)` gives infinite length to every escaping path,
  including a radial path approaching the boundary.
- In dimension zero the forms vanish and the resulting metric is complete; on a positive
  dimensional compact manifold no strictly plurisubharmonic exhaustion exists.

Prove `cartanTheoremB`: on a strongly 1-complete complex analytic space `T` (finite-dimensional,
Hausdorff, second countable, nilpotents allowed), `H^q(T, F) = 0` for every coherent analytic module `F` and
every `q ≥ 1`. In particular this holds on polydiscs, on `ℂᵃ × (ℂ*)ᵇ`, on their closed analytic
subspaces and on Stein manifolds. A finite open cover by itself proves nothing of the kind. The
manifold case is RealAnalyticGeometry R3.2's coherent Cartan B, transported through
C0.1–C0.3; its Stein hypothesis is supplied by R3.1's exhaustion criterion.
For analytic spaces, extend that theorem using local free resolutions in ambient
manifold charts and a countable exhaustion by sublevels with Runge approximation.
Use the supplier's approximation and exact section maps on the manifold charts;
prove the overlap and exhaustion-limit comparisons for the analytic-space restrictions,
including modules annihilated by nonradical chart ideals. No Laplacian is placed on a
singular or nilpotent locus (Demailly, IX.4.1, pp. 419–420;
IX.4.10–4.11 with `q = 1`, p. 425; IX.4.12–4.13, pp. 426–428).
*Needs:* RealAnalyticGeometry R3.1–R3.2 (Stein criterion, approximation, coherent
Cartan B and exact sections); `StronglyOneComplete`; `coherentOperations`;
C0.1–C0.3's chart and manifold transports.

**Checks for the manifold input and analytic-space Cartan B.**

- On `ℂ²` with `ω = iΣ dzⱼ ∧ dz̄ⱼ`, the trivial line with metric `e^{−|z|²}` has
  `[iΘ,Λ] = −id` on `(0,1)`-forms and `+id` on `(2,1)`-forms; the canonical twist fixes the degree.
- For `F = O_M`, the identification is `A^{0,q}(O_M) ≅ A^{n,q}(K_M⁻¹)` and preserves `∂̄`.
- On the nonreduced closed subspace `(z² = 0)` of a polydisc, Cartan B applies to
  the whole structure sheaf and its coherent ideals; it does not discard the class of `z`.

Prove `cartanTheoremA`: for a finite-dimensional Hausdorff second-countable strongly
1-complete complex analytic space `T`, nilpotents allowed, and coherent `F`, global sections
generate each stalk. Equivalently the evaluation
`Γ(T,F) ⊗_(Γ(T,O_T)) O_{T,x} → F_x` is onto for every `x`.
Apply `cartanTheoremB` to the coherent kernel of
`F → F/𝔪_xF`, lift a basis of the finite-dimensional fibre, and use Nakayama at `x`.
Consequently finitely many global sections generate near any specified compact subset;
no finite global generating tuple on an arbitrary noncompact space is asserted.
If a specified finite global tuple generates `F` everywhere, B applied to its coherent
relation kernel gives global coefficient lifting for every section. These evaluation and
coefficient maps commute with the open restriction/germ maps of C0.1 (Demailly,
II.3.13–3.16, pp. 87–88, and IX.4.10–4.13 with `q = 1`, pp. 425–428; the
skyscraper-kernel argument gives A from B).
*Needs:* RealAnalyticGeometry R3.2 (manifold Cartan A and coefficient lifting);
`cartanTheoremB`; `coherentOperations`; coherent point ideals and Nakayama.

**Checks for Cartan A and coefficient lifting.**

- The skyscraper `O_ℂ/(z)` is globally generated although it is not locally free at zero.
- On the dual-number analytic point, the stalk and evaluation retain the nonzero
  nilpotent; generating only the reduced quotient does not give the evaluation map itself.
- On a compact subset, a finite subcover selects finitely many global generators;
  this compactness argument supplies no such bound for an arbitrary noncompact set.

On manifolds, identify the evaluation, coefficient lifting and exact global-section
maps of `cartanTheoremA` and `cartanTheoremB` with RealAnalyticGeometry R3.2's
maps on the native K4 ring/module carriers. Transport its coherent approximation:
for `F` coherent on the whole Stein manifold, a section near a holomorphically convex
compact is approximable there by global sections. The topology is the supplied
finite-presentation quotient topology, independent of presentation. Prove that these
maps and topologies agree under C0's ring-sheaf comparison, that restriction is
continuous, and that section-to-stalk and germ maps commute with those identifications
(Demailly, IX.4.6, p. 422, and IX.4.10–4.13, pp. 425–428).
*Needs:* RealAnalyticGeometry R3.1–R3.2 (Stein approximation and coherent Cartan maps);
C0.1–C0.3's restriction and manifold transports.

**Checks for the manifold comparison.**

- On a countable discrete complex manifold the exhaustion and point separation are
  direct, and every coherent stalk is generated without a positive-dimensional estimate.
- The Gaussian example in C1.3 is negative on `(0,1)` but positive on `(2,1)`;
  the scalar/bundle comparison includes `K_M⁻¹` and its metric curvature.
- Restriction from a Stein manifold to an open set preserves coherent presentations
  and germ maps. Cartan A/B on the open set requires that open set itself to be Stein;
  its inherited metric need not be complete.

### C1.6 Montel, Schwartz and Cartan–Serre finiteness

Prove `montelTheorem`: for an open `Ω ⊆ ℂⁿ`, a sequence of holomorphic functions on `Ω` that is
uniformly bounded on every compact subset has a subsequence converging uniformly on compact
subsets, and the limit is holomorphic; equivalently, for `Ω' ⋐ Ω` the restriction map between the
Fréchet spaces of holomorphic functions is compact (Demailly, I.3.12, p. 23). It differs from Tau
Ceti's `TauCeti.montel` only in allowing several variables: Cauchy estimates on polydiscs give
equicontinuity on compacts and the Arzelà–Ascoli argument of the one-variable proof applies
unchanged. *Needs:* Tau Ceti `TauCeti.montel` (the one-variable case and its compactness
argument); Mathlib Arzelà–Ascoli, Cauchy estimates.

Prove `frechetOpenMapping`: every continuous complex-linear surjection between complete
metrizable Hausdorff locally convex complex vector spaces is open. No separability or normability
is assumed. Use Baire category and absorbing balanced neighbourhoods to obtain a neighbourhood
in the closure of each image, then successive approximation in a decreasing neighbourhood basis
to remove the closure (Demailly, IX.1.7–1.10, pp. 405–408, for the open-mapping input and its uses;
the Baire and approximation argument is part of this target). *Needs:* Mathlib Baire category,
complete uniform additive groups, locally convex spaces and continuous linear maps.

**Checks.**

- A surjection of complex Banach spaces recovers Mathlib's Banach open mapping theorem.
- The shift `(z₀,z₁,…) ↦ (z₁,z₂,…)` on `ℂ^ℕ` with its complete product topology is open;
  this topology is not normable.
- The continuous bijection from finitely supported sequences with the `ℓ¹` norm to the same
  space with the `ℓ²` norm is not open: completeness cannot be omitted.

Prove `schwartzFiniteness` (L. Schwartz): let `E`, `F` be Fréchet spaces, `g : E → F` a continuous
linear surjection and `h : E → F` a compact linear map. Then `g + h` has closed image of finite
codimension (Demailly, IX.1.8–1.9, pp. 406–407). The statement in `Suggested.lean`
retains this Fréchet generality. *Needs:* `frechetOpenMapping`; Mathlib `IsCompactOperator`.

Prove `cartanSerreFiniteness`: for a compact Hausdorff second-countable complex analytic space `T` (nilpotents allowed) and a
coherent analytic module `F`, every `H^q(T, F)` is a finite-dimensional complex vector space, and
`H^q(T, F) = 0` for `q > dim T`. The sections of a coherent module on a distinguished chart carry a
Fréchet topology induced from a local presentation; construct this topology and its
independence of presentation using `frechetOpenMapping`; for finite covers `U'_α ⋐ U_α` by strongly
1-complete charts both Čech complexes compute `H^q` (Cartan B and SchemeAndStackFoundations §2.2), the refinement map is
compact by Montel and surjective on cohomology, and Schwartz's theorem gives finite dimension
(Demailly, IX.4.6–4.8 and proof, pp. 422–424; vanishing above the dimension IX.4.15, p. 428).
*Needs:* `montelTheorem`; `frechetOpenMapping`; `schwartzFiniteness`; `cartanTheoremB`; SchemeAndStackFoundations §2.2 `cech_to_cohomology`.

### C1.7 Projective charts and analytic twisting sheaves

Prove `projectiveLerayCover`: on the analytification of `Pʳ`, the standard affine charts
`Uᵢ = {Zᵢ ≠ 0}` and all their finite intersections (repeated indices allowed) are isomorphic to
`ℂᵃ × (ℂ*)ᵇ`, hence strongly 1-complete; so for every coherent analytic module on `Pʳ_an`, or on a
closed analytic subspace, the alternating Čech complex of this cover computes `Sheaf.H` in every
degree (Serre, exposé 18, §2, no. 5, Proposition 4 and its corollary, pp. 18-5–18-6, for the standard
cover; that the intersections are products of affine and punctured lines is read off the charts).
*Needs:* `cartanTheoremB`; SchemeAndStackFoundations §2.2 `cech_to_cohomology`; Mathlib
`cechComplexFunctor`, `Sheaf.H`.

Define `AnalyticTwist r k` for `r ≥ 0`, `k ∈ ℤ`: the invertible analytic module `O(k)` on `Pʳ_an`
whose sections over `V` are the holomorphic functions on the cone over `V` in `ℂ^{r+1} ∖ {0}` that
are homogeneous of degree `k`; equivalently, glued from `O_{Uᵢ}` with transition factor
`(Zⱼ/Zᵢ)ᵏ` from the frame on `Uᵢ` to the frame on `Uⱼ`. Its API: the transition factor is `(Zⱼ/Zᵢ)ᵏ`; `O(k) ⊗ O(l) ≅ O(k + l)`; and the analytification of the algebraic `O(k)` of AlgebraicModuliForArithmeticGeometry Layer 1 is `O(k)`, by the same homogeneous frames (Serre, exposé 18, §2, nos. 5–6, pp. 18-5–18-8; Serre, *GAGA*, n° 16, printed p. 24, for
the analytification of the algebraic twists). *Needs:* `coherentOperations`;
`CoherentAnalytification`.

**Checks.**

- `O(0) ≅ O`.
- On `P¹_an`, `H⁰(O(1))` is two-dimensional with basis `Z₀, Z₁`.
  This fixes the direction of the transition factor: the reversed factor `(Zᵢ/Zⱼ)ᵏ` glues `O(−1)`,
  which has no nonzero global section, and a definition ignoring `k` gives the one-dimensional
  `H⁰(O)`. (The duality `O(k)^∨ ≅ O(−k)` does not detect the direction, since it also holds for
  the reversed convention.)
- `Zᵢ` is a global section of `O(1)` whose zero scheme is the
  reduced hyperplane `Zᵢ = 0`.

Prove `analyticTwistCohomology`: for `r ≥ 1` and `k ∈ ℤ`, `H^q(Pʳ_an, O(k)) = 0` unless `q = 0` or
`q = r`; `H⁰` has the basis of monomials of degree `k` (zero for `k < 0`), so
`h⁰ = binom(k + r, r)` for `k ≥ 0`; `H^r` has the basis of Laurent monomials `Z^a` with every
`aᵢ ≤ −1` and `Σ aᵢ = k` (zero for `k > −r − 1`), so `h^r = binom(−k − 1, r)` for `k ≤ −r − 1`.
For `r = 0`, `H⁰(P⁰, O(k)) = ℂ` and higher cohomology vanishes. The map from the algebraic Čech
complex (Laurent polynomials) to the analytic one (convergent Laurent series on the chart
intersections) is a quasi-isomorphism and identifies these bases, products and connecting maps. The
proof expands sections on the Čech intersections in convergent Laurent series and splits by the sign
pattern of the exponents: every pattern except "all nonnegative" and "all negative" gives an
acyclic piece (Serre, exposé 18, §2, no. 5, Proposition 4, pp. 18-5–18-7; no. 7, Proposition 7,
and Remarks 1–2 (Remark 2 is this Laurent-series method),
the hyperplane sequence and Remark 1, pp. 18-9–18-10). *Needs:* `AnalyticTwist`;
`projectiveLerayCover`; SchemeAndStackFoundations §2.6 `projectiveSpace_cohomology` (the
algebraic calculation).

### C1.8 Serre's analytic theorems on projective space

Prove `analyticSerreGeneration` (Serre's analytic theorem A): for a coherent analytic module `F` on
`Pʳ_an` (supported on any closed analytic subspace, nilpotents allowed) there is `k₀` such that for
every `k ≥ k₀` the twist `F(k)` is generated by finitely many global sections. The proof is a
joint induction on `r` with `analyticSerreVanishing`. By compactness it suffices to generate the
stalk at one point `x` for large `k`. Choose a hyperplane `H ∋ x` with equation `z₀`;
multiplication by `z₀` gives `0 → P → F(−1) → F → Q → 0` with `P` and `Q` coherent and supported on
`H ≅ P^{r−1}`. Vanishing on `H` for large twists makes `dim H¹(F(k))` (finite by Cartan–Serre)
nonincreasing, hence eventually constant, and then `H⁰(F(k)) → H⁰(Q(k))` is surjective; generation
of `Q(k)` on `H` and Nakayama at `x` give generation of `F(k)_x` (Serre, *Faisceaux analytiques sur
l'espace projectif (suite)*, Séminaire Henri Cartan 6 (1953–54), exposé 19, §3, no. 8,
pp. 19-1–19-4; the statement is exposé 18, no. 7, p. 18-8). It uses no algebraization. *Needs:*
`cartanSerreFiniteness`; `AnalyticTwist`; `coherentOperations`; `analyticSerreVanishing` on
`P^{r−1}` (the joint induction).

Prove `analyticSerreVanishing` (Serre's analytic theorem B): for `F` as above there is `k₁` with
`H^q(Pʳ_an, F(k)) = 0` for all `q ≥ 1` and `k ≥ k₁`; one `k₁` can be chosen for finitely many
modules at once. Generation gives `O(−a)ⁿ → F → 0`; descending induction on `q` from `q > r`
(vanishing above the dimension) with the coherent kernel and `analyticTwistCohomology` closes the
argument (Serre, exposé 19, §3, no. 9, pp. 19-4–19-5). *Needs:*
`analyticSerreGeneration`; `analyticTwistCohomology`.

Prove `twistPresentations`: every coherent analytic module `F` on `Pʳ_an` has an exact sequence
`O(−b)^m → O(−a)^n → F → 0` with finite `a, b, m, n`, and the construction iterates to any
prescribed finite length of a resolution by sums of twists. No global finite locally free
resolution is claimed on a singular or nonreduced support (Serre, exposé 19, §3, nos. 8–9,
pp. 19-1–19-5; Serre, *GAGA*, nos. 16–17, Lemma 8 and the finite presentation, printed pp. 24–27).
*Needs:* `analyticSerreGeneration`; `coherentOperations`.

### C1.9 Projective and proper coherent GAGA

Prove `projectiveComplexGaga`. (i) For a scheme `S` locally of finite type over `ℂ`, the projection `π:P^r_S→S` and a coherent `F` on `P^r_S`, the exchange map `θ^q_{π,F}:(R^qπ_*F)^an→R^qπ^an_*F^an` of ComplexComparisonPartII C0.5 (`HigherImageComparison`) is an isomorphism of `O_(S^an)`-modules for every `q≥0`. (ii) For a closed subscheme `X⊂P^r_ℂ`, coherent analytification `Coh(X)→Coh(X^an)` is an equivalence of categories, and `H^q(X,F)≅H^q(X^an,F^an)` for every coherent `F`. The base in (i) is any scheme locally of finite type, not only a point and not necessarily quasi-compact, and nilpotents are allowed in `S`, `X` and `F`.

The comparison maps in (i) and (ii) are the canonical ones of Layer C0.

(SGA 1, Exposé XII, proof of Theorem 4.2 in the projective case, retyped pp. 247–249, original pp. 326–329; Serre, *Géométrie algébrique et géométrie analytique*, §3, Théorèmes 1–3, with the analytic inputs of Serre, Séminaire Cartan 6, exposés 18–19, as specified in ComplexComparisonPartII C1.7–C1.8.)

For the proof, in order: (1) twist cohomology over a parameter base: the question in (i) is local on `S^an`, so take `V` a closed analytic subspace of a polydisc in an ambient chart of `S^an`; the charts `U_i×V` of `P^r×V` and all their intersections are closed subspaces of products of `ℂ^a×(ℂ^*)^b` with polydiscs, hence strongly 1-complete (by the closed-subspace, product, polydisc and torus-product laws of `StronglyOneComplete`), so by `cartanTheoremB` the Čech complex of this cover computes `H^q(P^r×V,O(n))`; expanding sections in convergent Laurent series in the fibre coordinates with coefficients holomorphic on `V`, as in `analyticTwistCohomology`, identifies it with `H^q(P^r,O(n))⊗_ℂ O(V)`, which is the analytification of the algebraic computation AlgebraicModuliForArithmeticGeometry Layer 1 `ProjectiveBundles.projectiveBundle.projectiveSpaceCechComparison`, so `θ^q` is an isomorphism for `F=O(n)`; (2) locally on `S` every coherent `F` has an algebraic presentation `O(−b)^m→O(−a)^n→F→0` (`relativeSerre`); analytification is exact (`completedAnalyticStalkComparison` (exact analytification)), both sides vanish for `q>r`, and descending induction on `q` with the five lemma gives (i); (3) for (ii), (i) applied to the coherent Hom sheaves and their cohomology, with local Ext compared through the flat stalk map, gives full faithfulness; for essential surjectivity push an analytic coherent module to `P^r_an`, take a presentation `O(−b)^m→O(−a)^n→F→0` by `twistPresentations`, identify the analytic twists with analytified algebraic twists (the analytification law of `AnalyticTwist`), and use full faithfulness to make the presentation matrix algebraic; `F` is the analytification of the algebraic cokernel, supported on `X`.

*Needs:* ComplexComparisonPartII C0 (`CoherentAnalytification`, `HigherImageComparison`), ComplexComparisonPartII C1.5 (`StronglyOneComplete`, `cartanTheoremB`), ComplexComparisonPartII C1.7 (`projectiveLerayCover`, `AnalyticTwist`, `analyticTwistCohomology`), ComplexComparisonPartII C1.8 (`twistPresentations`), §C-1.2 `completedAnalyticStalkComparison`, AlgebraicModuliForArithmeticGeometry §1.2 `relativeSerre`, AlgebraicModuliForArithmeticGeometry §1.2 `ProjectiveBundles.projectiveBundle.projectiveSpaceCechComparison`, SchemeAndStackFoundations §2.6.

**Checks.**

- For `S=A¹_ℂ` and `F=O(−2)` on `P¹_S`, `R¹π_*F=O_S`, and the comparison is an isomorphism of `O_(S^an)`-modules onto `R¹π^an_*O(−2)=O_(S^an)`; its coefficient functions are all holomorphic functions of `s`, such as `exp(s)`, not only polynomials, so a fibrewise dimension count does not prove (i).
- For `X=V(Z₀²)⊂P¹`, `Coh(X)` is the category of modules over `ℂ[ε]/(ε²)`, and analytification retains the nonzero nilpotent `ε`.
- On `P¹_an` the skyscraper at a point has the twist presentation `0→O(−1)→O→O_p→0` and is the analytification of the algebraic `O_p`; the presentation map is the algebraic section of `O(1)` vanishing at `p`.

Prove `properSchemeGagaPushforward` for a proper morphism `f : X → Y` of complex schemes locally of finite type and a coherent `F`: the canonical map `(R^q f_*F)^an→R^q f^an_*F^an` is an isomorphism for all `q≥0`. By C0.5's open-restriction law the assertion is local on `Y`, so `Y` may be taken affine of finite type, and then `X` is of finite type because `f` is. The projective case is `projectiveComplexGaga`(i), applied to a closed subscheme of `P^r_S`. A projective Chow modification, Leray and coherent dévissage by smaller closed supports give the proper case. The comparison is the canonical map, so its compatibility with composition and the coherent exact sequences is retained. Properness is on f; the base need not be proper. Consequently coherent cohomology and local-to-global Ext comparison hold on a proper complex scheme. Local Ext comparison follows from finite coherent presentations and the flat analytic stalk map, and the local-to-global Ext spectral sequence plus coherent cohomology comparison gives every global Ext group. (SGA 1, Exposé XII, Theorem 4.2 and proof and Corollary 4.3, retyped pp. 247–250, original pp. 326–330; Theorem 4.2 takes `f` proper between complex schemes locally of finite type.)
*Needs:* `projectiveComplexGaga`, AlgebraicModuliForArithmeticGeometry §2.3 `devissageViaChow`, §C-1.2 `completedAnalyticStalkComparison`, ComplexComparisonPartII C0 (`HigherImageComparison`), SchemeAndStackFoundations §4.12, SchemeAndStackFoundations §2.2.

**Checks for proper pushforward.**

- For `f=id`, the degree-zero exchange is the identity and all positive higher images vanish.
- For `P¹_(A¹_ℂ)→A¹_ℂ` and `O(−2)`, `R¹` is `O_(A¹_ℂ)`; its analytic comparison allows every holomorphic coefficient on the base.
- For `Y = ⊔_{k∈ℕ} A¹_ℂ`, which is locally of finite type but not quasi-compact, `X = P¹_Y` and `F = O(−2)`, `R¹f_*F = O_Y` and `θ¹` is an isomorphism, restricting on the `k`-th component to the previous Check; this is also clause (i) of `projectiveComplexGaga` for `S = Y`. A finite-type hypothesis on the base would exclude this `Y`.
- Pushing the structure sheaf of the proper dual-number point to `Spec ℂ` compares `ℂ[ε]/(ε²)` in degree zero and zero in positive degrees, retaining `ε`.

Prove `properSchemeGagaEquivalence` and `properSpaceComplexGaga`: on a proper finite-type complex scheme or algebraic space, analytification is an equivalence of coherent categories and compares coherent cohomology and proper pushforward. The projective start is `projectiveComplexGaga`(ii); for a proper scheme or space, a projective Chow modification reduces to it. On each closed support, comparison of coherent Hom and cohomology proves full faithfulness. For essential surjectivity of an analytic coherent `F`, pull it to the projective modification, algebraize there, and push down, using the just-proved proper pushforward comparison. The canonical map from `F` to this pushforward has kernel `K` and cokernel `L` on smaller closed supports. Induction algebraizes `K` and `L`. Full faithfulness algebraizes the map from the pushforward to `L`, hence its kernel `I`. Finally the extension `0→K→F→I→0` algebraizes because **`Ext¹` comparison** identifies its class with an algebraic extension of I by `K`. This last step is required; comparison of `H⁰` and kernels alone would not recover `F`. Nilpotent thickenings are handled by finite coherent ideal filtrations. The same support induction proves the proper-space pushforward comparison, with space coherent direct images and étale local flatness from AlgebraicModuliForArithmeticGeometry §7.7. This complex result is distinct from the nonarchimedean proper-space comparison in AlgebraicModuliForArithmeticGeometry §7.4. (SGA 1, Exposé XII, Theorem 4.4 and proof, retyped pp. 249–250, original pp. 329–331; Stacks, More on Morphisms of Spaces, Theorem 76.42.11, tag 08BE, whose proof gives the algebraic-space Chow/dévissage pattern; the analytic extension is proved by the stated induction.)
*Needs:* `projectiveComplexGaga`, `properSchemeGagaPushforward`, §C-1.2 `complexSpaceAnalytification`, §C-1.2 `completedAnalyticStalkComparison`, C0.7 (`analyticEtaleDescent`, `SpaceCoherentAnalytification`, its coherent Hom, local Ext, cohomology and exchange comparisons), ComplexComparisonPartII C0 (`CoherentAnalytification`), AlgebraicModuliForArithmeticGeometry §3.5 `ModuliDescent.coherentPresentationDescent` and §7.7, SchemeAndStackFoundations §4.12.

**Checks.**

- The reduced and dual-number proper points give equivalences of their actual coherent module categories; the latter retains nonzero nilpotent modules.
- A nonzero `Ext¹` class is carried to its corresponding analytic extension, including its injection and quotient, rather than replaced by a split direct sum.
- `H¹(P¹,O(−2))` and its analytic counterpart are one-dimensional, while `H⁰` is zero; both degrees use the same canonical comparison.
- On `A¹`, the analytic function `exp(z)` is not algebraic. Full faithfulness of coherent analytification on arbitrary nonproper spaces fails, so properness cannot be removed.

**The Riemann surface of a smooth complex curve.** Let `C : Scheme.{u}` be separated, smooth
(Mathlib `AlgebraicGeometry.Smooth` on its structure morphism) and of finite type over `ℂ`, of
pure dimension one, and let `T_C` be the underlying space of `C^an` (§C-1.1). Define
riemannSurfaceAtlas C, a Mathlib `ChartedSpace ℂ T_C`. Its atlas consists of the small
restrictions of `t^an` for étale coordinates `t : U → A¹` on opens `U ⊆ C`: §C-1.1 makes each
`t^an` a local biholomorphism, so these restrictions are homeomorphisms onto opens of `ℂ`. The
chart at a point is an arbitrary member of the atlas; `IsManifold`, `MDifferentiableOn` and every
statement below depend only on the atlas, never on that choice. Prove `IsManifold 𝓘(ℂ) ω T_C`:
on an overlap two étale coordinates differ by a holomorphic map with holomorphic inverse, by
§C-1.1's analytic inverse. Prove that `T_C` is Hausdorff (§C-1.1's separatedness clause), compact
when `C` is proper, and connected when `C` is proper and connected, because
`properSchemeGagaPushforward` in degree zero identifies the idempotents of `H⁰(C^an, O)` with those
of `H⁰(C, O_C)`.

Prove riemannSurfaceComparison C: the identity of `T_C` is an isomorphism of locally `ℂ`-ringed
spaces from `C^an` to the analytic space of this complex manifold given by C0.3's zero-ideal
charts. On sections, a function on an open `V ⊆ T_C` lies in §C-1.1's analytic ring sheaf exactly
when it is `MDifferentiableOn 𝓘(ℂ) 𝓘(ℂ)` on `V`, compatibly with restriction to opens and with
étale maps of curves; ComplexKahlerGeometry K3.0 identifies complex-differentiable and analytic
sections. In universe zero the manifold side is Tau Ceti's
`TauCeti.holomorphicStructureSheaf 𝓘(ℂ) T_C`, the sheaf of `C^ω` functions, which
`TauCeti.holomorphicStructureSheaf.smoothSheafIso` identifies with the sheaf
`smoothSheafCommRing 𝓘(ℂ) 𝓘(ℂ) T_C ℂ` of Mathlib's manifold locally ringed space, and the
comparison is an isomorphism of ring sheaves. Both sheaves are stated for `T_C : Type` only; for
`u > 0` neither library has such a sheaf (*Conventions*, Universes), and the comparison is the
stated equality of section rings, with the same proof. This is the dimension-one case of §C-1.1's smooth-chart comparison. Every curve
statement of this roadmap uses this one Riemann-surface structure on `C(ℂ)` and transports along
this isomorphism; none introduces a second atlas. (SGA 1, Exposé XII, Propositions 3.1–3.2,
retyped pp. 244–247, for étale and smooth morphisms under analytification; the atlas and the
comparison are constructed here.) *Needs:* §C-1.1 `complexSchemeAnalytification` (étale,
smooth-chart, separatedness and properness comparisons); `properSchemeGagaPushforward`; C0.3's
analytic space of a complex manifold; ComplexKahlerGeometry K3.0; Mathlib `ChartedSpace`,
`IsManifold`, `MDifferentiableOn`, `smoothSheafCommRing`; Tau Ceti
`AnalyticAt.exists_openPartialHomeomorph`, `TauCeti.holomorphicStructureSheaf` and
`TauCeti.holomorphicStructureSheaf.smoothSheafIso`.

**Checks for the Riemann surface.**

- On `P¹`, the coordinates `z` on `A¹` and `w = 1/z` on `P¹ ∖ {0}` are charts with transition
  `z ↦ 1/z` on `ℂ*`; a function near `∞` is a section of the analytic ring sheaf exactly when
  `w ↦ f(1/w)` is holomorphic near `0`.
- On `G_m` the étale map `z ↦ z²` restricts near every point to a chart, while on `A¹` the same
  map is not étale at `0` and gives no chart there, as in §C-1.2's check.
- The nodal cubic `y² = x²(x + 1)` has an analytic space but is not smooth at the node and receives
  no Riemann-surface structure; the smoothness hypothesis is used.
- The affine line with doubled origin is smooth of dimension one but not separated, and its `T_C`
  is not Hausdorff; separatedness is what makes the Riemann surface Hausdorff.

**Curve GAGA as named maps.** Let `C : Scheme.{u}` be a smooth proper curve over `ℂ`:
`C.IsCurveOver (ULift.{u} ℂ)` (integral, proper, one-dimensional) with `AlgebraicGeometry.Smooth`
structure morphism. Properness makes `C` separated, so riemannSurfaceAtlas C applies and its
Riemann surface `T_C` is compact and connected, with `IsManifold 𝓘(ℂ) ω T_C` and hence
`IsManifold 𝓘(ℂ) 1 T_C`. The meromorphic functions on `T_C` are Tau Ceti's
`TauCeti.RiemannSurface.MeromorphicFunction T_C`, a field and a `ℂ`-algebra, with the order
`TauCeti.RiemannSurface.MeromorphicFunction.order x` at each point, computed in any chart of the
maximal atlas, and the order system `TauCeti.RiemannSurface.MeromorphicFunction.orderSystem T_C`;
none of these is redefined. The codimension-one points of `C` are its closed points, which are
its complex points (§C-1.1, by `AlgebraicGeometry.pointEquivClosedPoint`), which are the points of
`T_C` (§C-1.1): write `p ↦ p^an` for this bijection
`TauCeti.AlgebraicGeometry.CodimensionOnePoint C ≃ T_C`, and `D ↦ D^an` for the transport of a
`SchemeWeilDivisor C` along it to a `TauCeti.AlgebraicGeometry.WeilDivisor T_C`.

Define functionFieldToMeromorphic C : `C.functionField →+* MeromorphicFunction T_C`. A rational
function `f` is regular on a dense open `U ⊆ C`; riemannSurfaceComparison C makes `f|_U` a
holomorphic function on `U^an`, which is extended by `0` to the finite set `T_C ∖ U^an`. Near a
missing point `p^an` the function is `g / tᵐ` with `g` regular at `p` and `t` a local parameter,
and `t^an` is a chart coordinate with a simple zero at `p^an` (riemannSurfaceAtlas C), so the
extension is `TauCeti.RiemannSurface.MeromorphicAt` every point, and
`MeromorphicFunction.ofMeromorphic` turns it into a meromorphic function. By `ofMeromorphic_congr`
the result depends neither on `U` nor on the values chosen off `U^an`, and `ofMeromorphic_add`,
`ofMeromorphic_mul` and `ofMeromorphic_const` make the map a ring homomorphism which is the
identity on the constants `ℂ`. Prove:

1. for `p : CodimensionOnePoint C` and a nonzero rational function `f`,
   `MeromorphicFunction.order p^an (functionFieldToMeromorphic C f)` is the integer
   `SchemeWeilDivisor.orderAt p f`, because the local parameter at `p` analytifies to a chart
   coordinate with a simple zero at `p^an`, so the chart expression of the image of `g / tᵐ` has
   order `ord_p g − m`; consequently the principal divisor
   `(MeromorphicFunction.orderSystem T_C).principalDivisor` of the image of `f` is the transport
   `((WeilDivisor.OrderSystem.ofScheme C).principalDivisor f)^an` of its algebraic principal
   divisor;
2. functionFieldToMeromorphic C is bijective, and functionFieldMeromorphicEquiv C is
   `RingEquiv.ofBijective` applied to it. Injectivity holds because the source is a field and the
   target is nontrivial. For surjectivity, let `h` be a nonzero meromorphic function on `T_C`. By
   `MeromorphicFunction.finite_setOf_eq_infty` it has finitely many poles, so the function `E` on
   `T_C` with `E x = max(0, −ord_x h)` is a `WeilDivisor T_C`, and `−E x ≤ order x h` at every
   `x`; `divisorSections.mem_range_toMeromorphic_iff` then writes `h` as the image under
   `divisorSections.toMeromorphic E` of a global section of `divisorSheaf E`. Let
   `D : SchemeWeilDivisor C` be the divisor with `D^an = E`. The divisor clause of
   picardAnalytification below identifies the global sections of `divisorSheaf E` with those of
   `O_C(D)^an`, `properSchemeGagaPushforward` in degree zero for `C → Spec ℂ` identifies these
   with `H⁰(C, O_C(D))`, and `SchemeWeilDivisor.globalSectionsEquivRiemannRochSpace` (whose
   hypotheses a smooth proper curve satisfies, `ValuativeCriterion.Existence` by
   `UniversallyClosed.eq_valuativeCriterion`) identifies the latter with the rational functions
   whose poles are bounded by `D`. The composite of these identifications is
   functionFieldToMeromorphic C on such functions, so `h` is the image of one of them.

For an analytic space `T`, define analyticPicardGroup T: the isomorphism classes (Mathlib
`CategoryTheory.Skeleton`) of invertible analytic modules, the rank-one finite locally free objects
of `CoherentAnalyticModule T` (C0.3), a commutative group under tensor product with the dual as
inverse. For `X` locally of finite type over `ℂ`, define picardAnalytification X :
`LineBundleClass X →* analyticPicardGroup X^an` by `[L] ↦ [L^an]`; it is well defined and a group
homomorphism by `CoherentAnalytification` and the tensor, dual and unit clauses of
`coherentPullbackOperations`. Prove:

1. if `X` is proper, picardAnalytification X is bijective. Full faithfulness in
   `properSchemeGagaEquivalence` gives injectivity. Essential surjectivity gives a coherent `L`
   with `L^an` invertible, and `L` is invertible because local freeness of rank one descends along
   the faithfully flat stalk maps of `completedAnalyticStalkComparison`. The agreement of Picard
   groups in C2.2 is this bijection;
2. for a smooth proper curve `C` as above and `D : SchemeWeilDivisor C`, with `O_C(D)` the sheaf
   `SchemeWeilDivisor.sheaf D`, the sheaf of complex vector spaces underlying `O_C(D)^an` is
   isomorphic to Tau Ceti's `divisorSheaf D^an`, by an isomorphism that is linear over the
   holomorphic functions (a section of `divisorSheaf D^an` times a holomorphic function is again
   one, by the `IsDivisorSectionAt` clauses) and that on a section `s` of `O_C(D)` over an open
   `V`, a rational function with `ord_p s ≥ −D(p)` on `V` (`SchemeWeilDivisor.sheafι`), is the
   chart expression of functionFieldToMeromorphic C s normalised to the value `0` at the points
   where `D^an > 0`. Near `p^an` both sides are `t^{−D(p)} · O`: `O_C(D)` is generated by
   `t^{−D(p)}` near `p`, so `O_C(D)^an` is generated by `(t^an)^{−D(p)}`, and
   `IsDivisorSectionAt` near `p^an` is exactly divisibility by that power, by item 1 of the
   function-field map. Hence `divisorSheaf D^an` with this `O_{T_C}`-module structure is an
   invertible analytic module, and picardAnalytification C sends
   `SchemeWeilDivisor.toLineBundleClass D` to its class. With function-field bijectivity and the
   principal-divisor clause of item 1, the principal divisors of the two sides agree, so every
   holomorphic line bundle on `T_C` has a nonzero meromorphic section.

The description of analyticPicardGroup through `H¹(X^an, O^×)` is a theorem about this group
and not its definition; on complex manifolds it is ComplexKahlerGeometry K4.P's, which C5.4
transports to this group through `holomorphicBundleDictionary`. Neither curve comparison is stated
as the existence of an isomorphism: consumers use the named maps and their inverses. (SGA 1,
Exposé XII, Theorem 4.4 and its proof, retyped pp. 249–250, for GAGA; the function-field, order
and divisor statements follow by the arguments given.) *Needs:* riemannSurfaceAtlas C and
riemannSurfaceComparison C (above); §C-1.1 `complexSchemeAnalytification` (the points of `T_C`,
and the closed points as the complex points, by Mathlib `AlgebraicGeometry.pointEquivClosedPoint`);
`properSchemeGagaPushforward`; `properSchemeGagaEquivalence`; `CoherentAnalytification`;
`coherentPullbackOperations`; C0.3 (`holomorphicBundleDictionary`); §C-1.2
`completedAnalyticStalkComparison`; Tau Ceti `TauCeti.RiemannSurface.MeromorphicFunction` (with
`ofMeromorphic`, `order`, `orderSystem` and `finite_setOf_eq_infty`),
`TauCeti.RiemannSurface.divisorSheaf`, `TauCeti.RiemannSurface.divisorSections.toMeromorphic`,
`AlgebraicGeometry.Scheme.IsCurveOver`, `TauCeti.AlgebraicGeometry.LineBundleClass`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.orderAt`,
`TauCeti.AlgebraicGeometry.WeilDivisor.OrderSystem.ofScheme`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.toLineBundleClass`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.globalSectionsEquivRiemannRochSpace`; Mathlib
`AlgebraicGeometry.Scheme.functionField`, `CategoryTheory.Skeleton`, `RingEquiv.ofBijective`,
`AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion`.

**Checks for curve GAGA.**

- The Riemann surface of `P¹` is the sphere `OnePoint ℂ`: the charts `z` on `A¹` and `w = 1/z`
  of riemannSurfaceAtlas P¹ are those of Tau Ceti's `OnePoint.instChartedSpace`, so the two
  atlases have one maximal atlas. The composite of functionFieldMeromorphicEquiv P¹ with the
  inverse of `MeromorphicFunction.ratFuncEquiv` identifies `P¹.functionField` with `RatFunc ℂ`,
  sending the coordinate `z` to `RatFunc.X`, whose image `MeromorphicFunction.coordinate` has
  `order 0 = 1` and `order ∞ = −1`, the values of `SchemeWeilDivisor.orderAt` of `z` at `0` and
  `∞`. The function `exp(z)`, holomorphic on the chart `ℂ`, has an essential singularity at `∞`,
  so it is neither a `MeromorphicFunction (OnePoint ℂ)` nor a rational function.
- Properness is used: on the affine line, `exp` is an element of `MeromorphicFunction ℂ` on
  `T_{A¹} = ℂ` with no poles, and it is the restriction to `ℂ` of no meromorphic function on
  `OnePoint ℂ`; so the rational functions regular on `A¹` map injectively to
  `MeromorphicFunction ℂ`, by restriction of functionFieldMeromorphicEquiv P¹, without reaching
  `exp`.
- For the projective closure `E` of `y² = x³ − x`, the images of `x` and `y` have `order ∞`
  equal to `−2` and `−3`, and `x` has `order (0, 0)` equal to `2`, where `y` is a local
  parameter; `(orderSystem T_E).principalDivisor` of the image of `x` is `2(0, 0) − 2∞`, of degree
  zero, the transport of the algebraic principal divisor of `x`.
- The sign of the divisor sheaf: on `P¹` with `D = ∞`, the global sections of `divisorSheaf D^an`
  are the functions `a + b z` normalised to `0` at `∞` (`mem_range_toMeromorphic_iff`: order at
  least `−1` at `∞`, at least `0` elsewhere), of dimension two, matching `H⁰(P¹, O(1))`; the
  opposite sign `ord ≥ D` would leave only the functions vanishing at `∞`, of dimension zero.
- On `P¹`, picardAnalytification sends the class of `O(1)`, which is
  `SchemeWeilDivisor.toLineBundleClass` of one point, to the class of `AnalyticTwist 1 1`, with
  two-dimensional `H⁰`; the class of `O(−1)` has none. So the map on `Pic = ℤ` is the identity on
  degrees, not its negative.
- For `D = 0` in universe zero, the divisor clause composed with `divisorSheafZeroIso` is the
  comparison `O_C^an ≅ holomorphicStructureSheafModules 𝓘(ℂ) T_C` underlying
  riemannSurfaceComparison C, so the two comparisons agree on the structure sheaf.
- For the affine curve `E ∖ {∞}`, the algebraic Picard group is `Pic⁰(E) ≅ E(ℂ)`, while every
  holomorphic line bundle on the noncompact Riemann surface `T_E ∖ {∞}` is trivial; without
  properness picardAnalytification is not injective.

### C1.10 Grauert's direct image theorem

Let `f : X → Y` be a holomorphic map of complex analytic spaces of §C-1.1 whose underlying spaces are
Hausdorff (nilpotents allowed), proper in that inverse images of compact sets are compact (for Hausdorff
`X` and `Y` these are the proper analytic morphisms of §C-1.1), and let `F` be a coherent analytic
module on `X` (§C0.1).
Prove that for every `q ≥ 0` the higher direct image `R^q f_* F`, the sheaf associated with
`W ↦ H^q(f⁻¹(W), F)` (SchemeAndStackFoundations §2.1 `Sheaf.higherDirectImage`, for the morphism of
ringed spaces underlying `f`), is a coherent analytic module on `Y` (Grauert 1960; Shen–Yu, *Grauert's
direct image theorem via superconnections and desingularizations*, arXiv:2511.12211v1, Theorem 0.1;
Grauert–Remmert, *Coherent analytic sheaves*, Grundlehren 265, Springer (1984), Chapter 10). For `Y` a
point, `R^q f_* F` is `H^q(X, F)` and the theorem is `cartanSerreFiniteness` of §C1.6.

The acceptance theorem `grauertDirectImage` uses `TauCeti.ComplexAnalyticSpace` and the
finite-presentation form of coherence from §C0.1. Its `analyticRing` is the structure sheaf
viewed in `RingCat`; `analyticPushforward` is Mathlib's module-sheaf pushforward along the
structure-sheaf map of `f`, with additivity `analyticPushforward_additive`, and
`analyticHigherDirectImage f q` is its degree-`q` right derived functor.

*Route.* Coherence is local on `Y`. For `Y` a point the theorem is `cartanSerreFiniteness`, whose
proof runs: two finite covers `U'_α ⋐ U_α` of the compact space `X` by strongly 1-complete charts both
compute `H^q(X, F)` (`cartanTheoremB`, §C1.5), the restriction between their Čech complexes of Fréchet
spaces is compact (`montelTheorem`) and onto on cohomology, and `schwartzFiniteness` gives finite
dimension. That argument does not pass to an open `W ⊆ Y` that is not a point: `f⁻¹(W)` need not
be compact, a cover of `f⁻¹(W)` shrinks only to a cover of `f⁻¹(W')` for some `W' ⋐ W`, so the
restriction of Čech complexes computes `H^q(f⁻¹(W), F) → H^q(f⁻¹(W'), F)`, which is in general not an
isomorphism, and the finite codimension of a `ℂ`-linear image says nothing about finite generation
over `O_Y`. The passage from a point to a base is a relative finiteness theorem for complexes of
Fréchet modules over the algebra `O(W)` of a polydisc `W` in a local embedding of `Y` into some `ℂᴺ`,
from which the finite generation, and then the coherence, of `R^q f_* F` over a smaller polydisc
`W' ⋐ W` follow; it is part of this target and is not `schwartzFiniteness`. Most of the known proofs
work in this functional-analytic setting, with nuclear spaces and the homological algebra of Fréchet
complexes (Shen–Yu, the first paragraph after Theorem 0.1, which lists them; one is given in
Grauert–Remmert, Chapter 10). Shen–Yu give a route that avoids it, by antiholomorphic superconnections in the smooth
case and Hironaka's desingularization in general (Shen–Yu, the second paragraph after Theorem 0.1).

*Needs:* §C-1.1 (`ComplexAnalyticSpace` and holomorphic maps); §C0.1 (`CoherentAnalyticModule`,
`coherentOperations`); §C1.5 (`cartanTheoremA`, `cartanTheoremB`); §C1.6 (`montelTheorem`,
`frechetOpenMapping`, `schwartzFiniteness`, `cartanSerreFiniteness`); SchemeAndStackFoundations §2.1
`Sheaf.higherDirectImage`.

**Checks.**

- For the map from `P¹` to a point and `F = O(−2)`, `R¹f_*F = H¹(P¹, O(−2))` is one-dimensional, a
  coherent module on the point, and `R⁰f_*F = 0`.
- For `z ↦ w = z²` on `ℂ`, a finite map, `f_*O_ℂ` is free of rank two over `O_ℂ` with basis `1, z`, since
  every convergent series in `z` splits as `g(z²) + z h(z²)`, and `R^q f_*O_ℂ = 0` for `q ≥ 1`.
- Properness cannot be dropped: for the inclusion `j : ℂ^× → ℂ`, the stalk of `j_*O_{ℂ^×}` at `0` is
  the module of germs of functions holomorphic on punctured discs about `0`. It is nonzero and `z` acts
  on it invertibly, so by Nakayama's lemma it is not finitely generated over `ℂ{z}`, and `j_*O_{ℂ^×}`
  is not coherent.
- Hausdorffness cannot be dropped: the compact non-Hausdorff space obtained by gluing two copies of `P¹`
  along `P¹ ∖ {0}`, mapped to a point, has `H¹(O) ≅ O(ℂ)/ℂ`, which is infinite-dimensional (the
  Examples of Layer C1).

### Examples

- On `C × C*` the structure sheaf has no positive-degree cohomology; a skyscraper `ℂ` at a point has
  `H⁰ = ℂ` and no higher cohomology.
- On `P¹`: `h⁰(O(2)) = 3`, `h¹(O(−2)) = 1` with generator the class of `(Z₀Z₁)⁻¹` on the overlap
  `ℂ*`, and `O(−1)` is acyclic in all degrees; `O(−2)(k) = O(k − 2)` is globally generated for
  `k ≥ 2` and has no higher cohomology for `k ≥ 1`, while `H¹(O(−2)) ≠ 0`.
- For the double point `2p ⊂ P¹`, `0 → O(−2) → O → O_{2p} → 0` is a twist presentation whose
  cokernel has length two (the reduced point would have length one); `H⁰(O_{2p}) = ℂ[ε]/(ε²)` has
  dimension two and there is no higher cohomology.
- The compact non-Hausdorff space obtained by gluing two copies of `P¹` along `P¹ ∖ {0}`
  has `H¹(O) ≅ O(ℂ)/ℂ`, which is infinite-dimensional: the two `P¹` charts have only constant
  global functions and their overlap has all entire functions. This excludes dropping
  Hausdorffness from Cartan–Serre finiteness.
- The weighted estimate needs completeness (or a separate boundary argument): it is not applied
  formally on an incomplete ball.
- On `P¹`, the analytification of the line bundle `O(1)` has two-dimensional `H⁰` and that of
  `O(−1)` has none, so the proper Picard comparison of C1.9 is the identity on degrees of
  `Pic = ℤ`. On the affine curve `E ∖ {∞}` of an elliptic curve `E`, the algebraic Picard group
  is `Pic⁰(E) ≅ E(ℂ)`, while every holomorphic line bundle on the noncompact Riemann surface is
  trivial; properness cannot be dropped.

### Dependencies

C0; §C-1.1; RealAnalyticGeometry R3.1–R3.2; ComplexKahlerGeometry K2–K4,
K5a local estimates, K5b.0 and K6.0; AlgebraicModuliForArithmeticGeometry Layer 1; SchemeAndStackFoundations Layer 2;
SchemeAndStackFoundations §2.2 `cech_to_cohomology`; Tau Ceti `TauCeti.montel`; TauCetiRoadmap.DifferentialGeometry (Layers 0–2, 5
and 12); Mathlib analysis
(smooth functions, integration, Arzelà–Ascoli, open mapping theorem).
C1.9 also uses §C-1.2's space analytification and completed-stalk comparison,
AlgebraicModuliForArithmeticGeometry §2.3 (dévissage via Chow), §3.5 (coherent presentation
descent) and §7.7, and SchemeAndStackFoundations §§2.6 and 4.12. Its Riemann-surface and curve
maps also use Mathlib manifolds and Tau Ceti's analytic inverse function theorem, meromorphic
functions, divisor sheaves, holomorphic structure sheaf and curve, Weil-divisor and line-bundle
carriers listed in *Exact supplier contracts*.

## Layer C2: Projective and proper consequences of coherent GAGA

Coherent GAGA for proper schemes — the isomorphism `θ` of C0.5 for proper morphisms, and the exact
equivalence `Coh(X) ≃ Coh(X^an)` for proper `X` with comparison of cohomology and Ext — is
`properSchemeGagaPushforward` and `properSchemeGagaEquivalence` of
§C1.9; the projective case is Serre's theorem, whose analytic
inputs are `analyticTwistCohomology`, `analyticSerreVanishing` and `twistPresentations` of C1. This
layer states the compatibilities and dictionaries that families and moduli problems use on top of
it.

### C2.1 Projection formula and base change

Prove `gagaBaseChange`. Let `f : X → S` be a proper morphism of schemes locally of finite type over
`ℂ` and `F` a coherent `O_X`-module. Then:

1. (projection) for a finite locally free `O_S`-module `E`, the comparison `θ_{f, F ⊗ f^*E}`
   corresponds to `θ_{f,F} ⊗ E^an` under the algebraic and analytic projection formulas;
2. (flat base change) for a flat morphism `g : S' → S` locally of finite type over `ℂ`, with
   `f' : X' = X ×_S S' → S'`, the comparison maps `θ_{f',g'^*F}` and `g^{an*}θ_{f,F}` agree under the
   algebraic flat base-change isomorphism and its analytic counterpart;
3. (derived base change) for an arbitrary `g : S' → S` such that `X` and `S'` are Tor-independent over
   `S`, the derived exchange maps are compatible in the same sense, for the complexes to which
   SchemeAndStackFoundations §2.18 `torIndependent_baseChange` applies.

An isomorphism `(R^q f_*F)|_{S'} ≅ R^q f'_*(F|_{X'})` in a single degree is asserted only under the
hypotheses of the algebraic cohomology-and-base-change theorem (flatness of `F` over `S` and the
surjectivity conditions of JacobianChallenge Layer C and StableReduction Layer 2), never for jumping
cohomology. All three statements are diagram chases on the derived exchange maps before taking
cohomology, using that finite locally free factors commute with pullback and pushforward (SGA 1,
Exposé XII, 4.1–4.2, printed pp. 247–249, for the exchange maps and their invertibility; the
compatibilities themselves are the diagram chases just described and are not stated there). *Needs:* `HigherImageComparison`;
§C1.9 `properSchemeGagaPushforward`; SchemeAndStackFoundations
§2.18 `torIndependent_baseChange`; TauCetiRoadmap.JacobianChallenge (Layer C);
TauCetiRoadmap.StableReduction (Layer 2).

### C2.2 Ideals, sections and bundles

Prove `projectiveGeometricDictionaries`. Let `X` be a proper scheme over `ℂ` (in particular a
projective one), nilpotents allowed. Then:

1. every coherent ideal of `O_{X^an}` is `I^an` for a unique coherent ideal `I ⊆ O_X`, so closed
   analytic subspaces of `X^an` are exactly the analytifications of closed subschemes of `X`, with
   their nilpotent structure;
2. global sections, morphisms of coherent modules, invertible modules and finite locally free
   modules correspond under analytification, and the Picard groups agree;
3. a coherent module `F` is finite locally free if and only if `F^an` is, and the dual and
   determinant agree with those of `coherentPullbackOperations`.

For (1) algebraize the ideal as a coherent submodule of `O_X` and its inclusion by full faithfulness;
the ideal property and the quotient are checked by faithfulness. For (3) use that finite projectivity
descends along the faithfully flat local maps of C0 (SGA 1, XII, Corollary 4.3, Theorem 4.4 and
Corollary 4.5, printed pp. 249–251, for (1) and (2); the descent argument for (3) is the one just
given).
*Needs:* §C1.9 `properSchemeGagaEquivalence`;
`CoherentAnalyticIdeal`; `coherentAnalytification_faithful`; `coherentPullbackOperations`;
`holomorphicBundleDictionary`.

### Examples

- For `P¹ × S → S` and `O(−2)`, `R¹f_*O(−2) ≅ O_S` and the comparison commutes with flat base change
  and with tensoring by a line bundle on `S`.
- The doubled hyperplane `(Z₀²) ⊂ Pʳ` and its quotient algebraize together, with the square ideal;
  algebraizing only the reduced support fails.
- On `P¹` the analytic `O(1)` has algebraic dual `O(−1)` and `O(1) ⊗ O(−1) ≅ O`.
- For `S = A¹` and `X = P¹ × S`, the comparison holds for algebraic coefficients; the analytic
  function `exp(s)` on `S^an` is not thereby algebraic: nothing here algebraizes analytic data over a
  nonproper base.

### Dependencies

C0, C1; §C-1.2 and §C1.9; SchemeAndStackFoundations Layer 2;
TauCetiRoadmap.JacobianChallenge (Layer C); TauCetiRoadmap.StableReduction (Layer 2).

## Layer C3: Algebraic spaces — analytic descent and derived GAGA

The abelian GAGA theorem for proper algebraic spaces is `properSpaceComplexGaga` of
§C1.9, proved by Chow modification and support induction.
Coherent analytification and its descent comparisons are constructed in C0.7, before that
abelian theorem. This layer supplies the quasi-coherator on the quasi-coherent derived category `spaceDQCoh` of
AlgebraicModuliForArithmeticGeometry §7.7, and Hall's derived GAGA, which upgrades the abelian
equivalence to bounded coherent derived categories without a projective reduction.

### C3.1 Abelian inputs for the derived comparison

Use C0.7's `analyticEtaleDescent` and `SpaceCoherentAnalytification`, including their
presentation comparisons, and C1.9's `properSpaceComplexGaga`. These supply the functor on
hearts and its proper cohomology/exchange isomorphisms before the derived construction below.

### C3.2 The quasi-coherator of an algebraic space

The quasi-coherent derived category of an algebraic space `X` is `spaceDQCoh X` of
AlgebraicModuliForArithmeticGeometry §7.7: the full subcategory of Mathlib's derived category
`D(X_ét, O_X)` of `O_X`-modules on the ringed small étale site of SchemeAndStackFoundations Layer 1
whose cohomology sheaves are quasi-coherent, with its perfect objects `spacePerfect X`, its derived
pullback, pushforward and tensor product, and its comparison `spaceDQCoh.schemeEtaleEquivalence`
with SchemeAndStackFoundations §2.18 `DQCoh` for schemes. This layer uses that category and its API
as stated there and adds the quasi-coherator.

Define `spaceQuasiCoherator X` for a quasi-compact quasi-separated algebraic space `X`: the right
adjoint `RQ_X : D(X_ét, O_X) → spaceDQCoh X` of the inclusion, with `M → RQ_X M` an isomorphism for
`M` in `spaceDQCoh X`. For a morphism of ringed topoi `c : 𝔛 → X_ét`, `Rc_{qc,*} = RQ_X ∘ Rc_*` is
right adjoint to `Lc^*` restricted to `spaceDQCoh X`, and the projection morphism
`M ⊗ᴸ Rc_{qc,*}N → Rc_{qc,*}(Lc^*M ⊗ᴸ N)` is an isomorphism for `M` in `spacePerfect X` (Hall, §4,
the quasi-coherator and Lemma 4.3, pp. 10–11). Its API: the right adjoint `RQ_X`; `M ≅ RQ_X M` on `spaceDQCoh X`; and the projection isomorphism for perfect `M`. *Needs:*
AlgebraicModuliForArithmeticGeometry §7.7 `spaceDQCoh`, `spacePerfect`,
`spaceDQCoh.schemeEtaleEquivalence`, `spaceDQCoh.tensor`; SchemeAndStackFoundations Layer 1
(algebraic spaces and étale sites) and §2.18 `DQCoh`, §2.18 `perfect_generator`; Mathlib
`DerivedCategory`.

**Checks.**

- For `X = Spec A` an affine scheme, `RQ_X K` is the quasi-coherent
  complex of `RΓ(X_ét, K) ∈ D(A)` (the adjunction of `O_X ⊗ᴸ_A −` with `RΓ(X_ét, −)`), so through
  `spaceDQCoh.schemeEtaleEquivalence` and Layer 2's affine equivalence `spaceDQCoh X ≃ D(A)` it is
  the identity on `spaceDQCoh X` (Stacks, Tag 08D9, on the Zariski site).
- For the empty space, `spaceDQCoh X` is the zero category and
  `RQ_X = 0`.
- For `X = Spec A`, `A` a DVR with generic point `η`, the
  extension by zero `j_!O_η` of the structure sheaf of the open point `j : {η} → X` is not
  quasi-coherent (its global sections vanish, since a nonzero section over `{η}` does not have
  closed support in `X`, while its restriction to `{η}` is `O_η ≠ 0`), so the counit
  `RQ_X(j_!O_η) → j_!O_η` is not an isomorphism; a quasi-coherator equal to the identity of
  `D(X_ét, O_X)` would make it one.

Prove `pseudoCoherenceDetection`. Let `A` be a ring and `X → Spec A` a quasi-compact, separated,
pseudo-coherent morphism of algebraic spaces. A complex `M` in `spaceDQCoh X` is pseudo-coherent (étale
locally quasi-isomorphic to a bounded-above complex of finite free modules), respectively
pseudo-coherent and bounded, as soon as `RHom(P, M) ∈ D(A)` is pseudo-coherent (and bounded) for
every `P` in `spacePerfect X`. Consequently, for `c : 𝔛 → X_ét` such that `RΓ(𝔛, −)` sends bounded
pseudo-coherent complexes to bounded pseudo-coherent `A`-complexes, `Rc_{qc,*}` preserves bounded
pseudo-coherent complexes (Hall, Theorem 3.8, p. 8, and Proposition 4.1, p. 10). *Needs:*
`spaceQuasiCoherator`; AlgebraicModuliForArithmeticGeometry §7.7 `spaceDQCoh`, `spacePerfect`;
SchemeAndStackFoundations §2.18 `perfect_generator`.

### C3.2a Derived products and inverse limits of quasi-coherent complexes

Prove `spaceDerivedLimits` for a quasi-compact quasi-separated algebraic space `X`, using
C3.2's `spaceQuasiCoherator` `RQ_X`, the right adjoint of the inclusion
`i : spaceDQCoh X → D(O_X)`. Specialize EnhancedDerivedSheaves §§0.1–0.4's
`ClassicalDerived.enhancedCategory`, `ClassicalDerived.replacements`,
`ClassicalDerived.inverseLimits` and `ClassicalDerived.functorCoherence` to the ringed
small étale site `(X_ét,O_X)`. Use its ambient derived products and coherent limits.
For any set-indexed family `M_j` in `spaceDQCoh X`, construct its intrinsic product as
`RQ_X(∏ᴿ_j iM_j)`, with the product universal property. Construct the enhanced
quasi-coherent full subcategory and lift the quasi-coherator adjunction to it, with
homotopy-category image the adjunction of C3.2. For a coherent countable inverse sequence
`M_n`, use the shared enhanced limit and the right adjoint to obtain the canonical comparison

`R lim_(spaceDQCoh X) M_n ≅ RQ_X(R lim_(D(O_X)) iM_n)`.

Identify its homotopy-category image with the fibre of `1−shift` on the intrinsic derived
products, with shift induced by the given transition maps. This is the fibre presentation
of the shared limit, with its projections and transition homotopies.
The product and comparison assertions of `spaceDerivedLimits` give these intrinsic
constructions and comparisons with their actual projections.

The boundedness assertion of `spaceDerivedLimits` gives an integer `N(X)≥0` such that, if `H^i(U,L)=0`
outside `[a,b]` for every affine étale `U→X` and `L∈D(O_X)`, then `H^i(RQ_X L)=0` outside
`[a,b+N(X)]`. In particular, for an inverse sequence of quasi-coherent modules in degree
zero, affine étale cohomology of the ambient derived limit vanishes outside `[0,1]`, so
its intrinsic derived limit lies in degrees `[0,1+N(X)]`. This proves the bounded,
nonnegative assertion used in `strongProperSupportExistence` for the closed pushforwards
of `F_n`. For `X` over `Spec A` and `E` perfect, the perfect-test assertion of `spaceDerivedLimits` identifies
`RHom_X(E,R lim_(spaceDQCoh X) M_n)` with `R lim RHom_X(E,M_n)` in `D(A)`, compatibly with
every projection and transition map; the global-sections tensor version follows using `E^∨`.

([Stacks](https://stacks.math.columbia.edu/tag/079P), Theorem 19.12.6, and
[Stacks](https://stacks.math.columbia.edu/tag/07D9), Lemma 19.13.4, for the supplied
ambient replacements and products; [Stacks](https://stacks.math.columbia.edu/tag/0CST),
Example 75.19.5; [Stacks](https://stacks.math.columbia.edu/tag/0CSS), Lemma 75.19.4;
[Stacks](https://stacks.math.columbia.edu/tag/0CX5), Lemma 77.12.2;
[Stacks](https://stacks.math.columbia.edu/tag/0CX6), Lemma 77.12.3, proof.)

For the enhanced adjunction, use affine étale descent to prove that the quasi-coherent
full subcategory is presentable and its inclusion preserves small colimits. Apply
EnhancedDerivedSheaves E3.2's `adjointFunctorTheorem`; its mapping-space adjunction
induces the adjunction of C3.2 on homotopy categories. The enhanced right adjoint
preserves limits. For boundedness, use the affine description of `RQ_X` and induction
through elementary distinguished étale squares, with the finite cohomological dimension
of quasi-compact open pushforward. Perfect duality and the right-adjoint property of
global sections make perfect-test functors preserve these limits. All comparisons are
induced by those adjunctions and the shared limit, including their projections.

*Needs:* EnhancedDerivedSheaves §§0.1–0.4 (`ClassicalDerived.enhancedCategory`,
`ClassicalDerived.replacements`, `ClassicalDerived.inverseLimits`,
`ClassicalDerived.functorCoherence`) and E3.2 (`adjointFunctorTheorem`);
AlgebraicModuliForArithmeticGeometry §7.7
(`spaceDQCoh`, `spacePerfect`); C3.2 (`spaceQuasiCoherator`, its adjunction and perfect projection isomorphism); SchemeAndStackFoundations §2.18 and Layer 1
(affine étale charts and distinguished squares).

**Checks.**

- A constant sequence of quasi-coherent modules with identity maps has that module as its intrinsic derived limit, in degree zero; its projection to each term is the identity.
- On the empty algebraic space both the ambient and intrinsic derived limits are zero.
- For `A=k[[t]]`, `X=Spec A` and `M_n=O_X/t^n`, the ordinary inverse-limit sheaf has sections A on `X` but zero on `D(t)`, and is not quasi-coherent. The limit in `spaceDQCoh X` corresponds under `D_qc(Spec A)≃D(A)` to `lim A/t^n=A`, so is `O_X` in degree zero and has sections `k((t))` on `D(t)`.

### C3.2b Strong existence with proper support

Prove `strongProperSupportExistence`. Let `(A_n)` be an inverse system of rings with surjective transition maps whose kernels are locally nilpotent, `A = lim A_n`, and `X` a separated algebraic space of finite presentation over `A`, with `X_n = X ×_A A_n`. Let `F_n` be finitely presented `O_{X_n}`-modules, flat over `A_n` with support proper over `A_n`, with isomorphisms `F_n ⊗ O_{X_(n−1)} ≅ F_(n−1)`. Then there is a finitely presented `O_X`-module `F`, flat over A with support proper over `A`, with `F ⊗ O_{X_n} ≅ F_n` compatibly with the given isomorphisms.

The rings `A_n` are arbitrary, and `A` need not be Noetherian, local or complete.

([Stacks](https://stacks.math.columbia.edu/tag/0CXB), Theorem 77.12.8, with Situation 77.12.1 (tag 0CX4) and Lemmas 77.12.2–77.12.7 (tags 0CX5–0CXA); [Stacks](https://stacks.math.columbia.edu/tag/0CTJ), Lemma 38.28.8).

For the proof, in order: (1) push each `F_n` forward along the closed immersion `X_n→X` and form `K = RQ_X(R lim F_n in D(O_X))`, using ComplexComparisonPartII C3.2's `spaceQuasiCoherator`. By `spaceDerivedLimits` this is the limit in `spaceDQCoh X`, bounded with cohomology in degrees at least zero; the ambient limit is not assumed quasi-coherent. (2) For every perfect `E` on `X`, EnhancedDerivedSheaves E1.9's `perfect_proper_pushforward` on `X_n` gives perfect `M_n=RΓ(X_n,F_n⊗ᴸE|_(X_n))` with the derived transition isomorphisms `M_(n+1)⊗ᴸ_(A_(n+1))A_n≅M_n`. Apply DerivedModuleAlgebra §1.E.1's `perfectInverseSystemEffectivity`, with every `M_n` perfect and the locally nilpotent transition kernels, to obtain a perfect limit and its canonical derived reductions. Retain the tower's projections and derived transition maps in these comparisons. The perfect-test comparison of `spaceDerivedLimits` identifies this limit with `RΓ(X,K⊗ᴸE)`; applying it to `E^∨` identifies `RHom_X(E,K)` as well. (3) Hence `K` is pseudo-coherent relative to `A`, and for every étale `U→X` with `U` quasi-compact and quasi-separated one has `RΓ(U,K)⊗ᴸ_A A_n≅RΓ(U_n,F_n)` ([Stacks](https://stacks.math.columbia.edu/tag/0CX8), Lemma 77.12.5). Such a `U` is of finite presentation over `A`, so `RΓ(U,−)` is a homotopy colimit of `RΓ(X,−⊗ᴸE_m)` for perfect `E_m` (Stacks, Lemmas 75.25.7 and 75.27.3, and More on Morphisms of Spaces, Lemma 76.51.4). Affine étale `U` suffice for steps (4)–(6). Quasi-separatedness of `U` is needed for this description; see the non-quasi-separated Check of `strongProperSupportExistence` below. (4) There is an open `W⊂X` containing all points over `Spec A_1` on which `K` is `H⁰(K)`, finitely presented and restricting to every `F_n`, and after shrinking `W` its support is proper over A. (5) By `universalFlatteningProperSupport` the universal flattening of `H⁰(K)|_W` is a monomorphism of finite presentation through which every `Spec A_n→Spec A` factors, so it is all of `Spec A` by Lemma 38.28.8 and `F=H⁰(K)|_W` is flat. (6) Its proper support makes extension by zero to `X` the required module. The perfect objects in (2) are test complexes `E`; the modules `F_n` themselves need not be perfect.

*Needs:* EnhancedDerivedSheaves E1.9 `perfect_proper_pushforward`, DerivedModuleAlgebra §1.E.1 `perfectInverseSystemEffectivity`, AlgebraicModuliForArithmeticGeometry §7.3 `universalFlatteningProperSupport`, §C3.2a `spaceDerivedLimits`, AlgebraicModuliForArithmeticGeometry §7.7 `spaceDQCoh`, AlgebraicModuliForArithmeticGeometry §7.7 `spacePerfect`, ComplexComparisonPartII C3.2 (`spaceQuasiCoherator`), SchemeAndStackFoundations §2.18, SchemeAndStackFoundations Layer 1.

**Checks.**

- For the constant system `A_n = A` with identity transitions, `F = F_1`.
- For a complete Noetherian local A and `A_n = A/m^n`, the theorem gives on objects the effectivity of compatible proper-support towers of `properSpaceCompletionEquivalence`; morphisms are not part of this statement.
- For `A=∏_{i∈ℕ}ℂ` with coordinate idempotents `e_i`, `X=Spec A` and `W=⋃_i D(e_i)`, glue two copies of `X` along `W` to get a quasi-compact étale `p : U→X` with `U` not quasi-separated. For an `A`-module `M` the two-chart Mayer–Vietoris complex gives `RΓ(U,p*M̃) ≃ [M⊕M → ∏_i e_i M]`. For `M=⊕_{j∈ℕ}A` the diagonal element `(δ_ij)` of `∏_i ⊕_j ℂ` is not a difference of sections, so `H¹ ≠ 0`, while `H¹=0` for `M=A`. Thus `RΓ(U,p*−)` does not preserve direct sums, whereas every homotopy colimit of the functors `RΓ(X,−⊗ᴸE_m)` with `E_m` perfect does; step (3) cannot be extended to this `U`.
- Over `A = k[[t]]` with `A_n = k[t]/(t^n)` and `X = A¹_A`, the module `O_X/(tx − 1)` restricts to zero on every `X_n`, as does 0; only 0 has proper support, so the output is determined only among modules with proper support.

### C3.2c Algebraicity of the coherent-sheaf stack

Prove `cohStack_algebraic`. Let `f : X → B` be a separated morphism of finite presentation between
algebraic spaces. The stack `Coh_{X/B}` over `B`, whose fibre over `T → B` is the groupoid of finitely
presented `T`-flat quasi-coherent modules on `X_T` with support proper over `T`, is an algebraic stack,
quasi-separated and locally of finite presentation over `B`. No flatness of f is required, and no
Noetherian hypothesis on `B`.

The base `B` is an arbitrary algebraic space, and the modules are modules on the ringed small étale site of `X_T` (AlgebraicModuliForArithmeticGeometry §7.7).

([Stacks](https://stacks.math.columbia.edu/tag/09DS), Theorem 99.6.1 and proof, tag 09DS; the flat case is Section 99.5, Lemmas 99.5.3–99.5.10, tags 08W6, 08KC, 08KD, 08LQ, 08W8, 08W9; [Stacks](https://stacks.math.columbia.edu/tag/0DLZ), Lemma 108.4.2).

For the proof, in order: (1) by `cohStackFiniteTypeModel` it suffices to treat `B = S = Spec Λ` with `Λ` of finite type over `ℤ`, so `S` is Noetherian and its local rings are G-rings (SchemeAndStackFoundations §0.21); (2) verify the hypotheses of `artin_stack_criterion` (AlgebraicModuliForArithmeticGeometry §7.1): Coh is a stack by fpqc descent of quasi-coherent modules (`spaceFpqcQuasicoherentDescent`), which preserves finite presentation, flatness and properness of support; `coherentModuleIsom`, constructed from `coherentModuleHom`, identifies every base change of its relative diagonal and makes that diagonal affine of finite presentation; it is limit preserving because finitely presented flat modules with proper support spread out; it has RS* because flat modules glue along the pushout of a thickening and an affine morphism; and at a finite-type field point its tangent and infinitesimal-automorphism spaces are `Ext¹` and Hom of the module, finite dimensional by proper support; (3) effectivity of formal objects over complete Noetherian local rings with finite-type residue field is `properSpaceCompletionEquivalence` (AlgebraicModuliForArithmeticGeometry §7.8); (4) openness of versality is `openness_of_versality_strongEffective` (AlgebraicModuliForArithmeticGeometry §7.1), whose strong effectiveness hypothesis is `strongProperSupportExistence`. Quasi-separatedness and local finite presentation over `B` follow from the affine finitely presented diagonal and limit preservation. Openness of versality is not obtained from an obstruction complex of the module: `perfect_proper_pushforward` needs a perfect first argument, and the module `k` on `Spec k[ε]/(ε²)` is not perfect.

*Needs:* AlgebraicModuliForArithmeticGeometry §7.3 `cohStackFiniteTypeModel`, AlgebraicModuliForArithmeticGeometry §7.3 `coherentModuleHom`, AlgebraicModuliForArithmeticGeometry §7.3 `coherentModuleIsom`, AlgebraicModuliForArithmeticGeometry §7.1 `artin_stack_criterion`, AlgebraicModuliForArithmeticGeometry §7.1 `openness_of_versality_strongEffective`, §C3.2b `strongProperSupportExistence`, AlgebraicModuliForArithmeticGeometry §7.8 `properSpaceCompletionEquivalence`, AlgebraicModuliForArithmeticGeometry §3.1 `spaceFpqcQuasicoherentDescent`, SchemeAndStackFoundations §0.21, SchemeAndStackFoundations Layer 1.

**Checks.**

- For `X = B` the stack `Coh_{B/B}` is the stack of finite locally free modules
  of finite rank, the disjoint union of the classifying stacks `B GL_r` over `r ≥ 0`; the component
  `r = 0` is the zero module, with its identity automorphism only.
- For the closed immersion `Spec 𝔽_p → Spec ℤ`, the restriction of Coh to
  `𝔽_p`-schemes `T` is the stack of finite locally free `O_T`-modules of every rank, including rank zero,
  since `X_T = T` there. Over `ℤ[1/p]` the source `X_T` is empty and its only module is zero, so the
  restriction to `ℤ[1/p]`-schemes is the terminal stack, not the empty one. A substack of modules of
  fixed positive rank would have empty restriction there; it is a different stack. f need not be flat.
- On `X = A¹_k` the module `O_X` is not a point, since its support is not
  proper over `k`.
- On `X = Spec k[ε]/(ε²)` over `B = Spec k`, the residue module `k` is a
  point of Coh, but `Ext^n(k,k) = k` for every `n ≥ 0` by the periodic resolution by multiplication by `ε`,
  so its derived self-Hom is not perfect; the openness argument must not use a perfect deformation
  complex of the module.

### C3.2d.1 Algebraicity of the Picard stack

Prove `picard_stack_algebraic`. If `f:X→B` is proper, flat and finitely presented, the Picard stack is algebraic, quasi-separated and locally of finite presentation over `B`. It is the open substack of `Coh_{X/B}` consisting of invertible modules.

No global section, Noetherian base or projectivity is required. The ambient coherent-sheaf stack parametrizes finitely presented `T`-flat modules with support proper over `T`.

([Stacks](https://stacks.math.columbia.edu/download/quot.pdf), Lemma 99.10.1, tag 0D03, and Proposition 99.10.2, tag 0D04, p. 26; [Stacks](https://stacks.math.columbia.edu/download/moduli.pdf), Lemma 108.8.2, p. 13).

For the proof, apply `cohStack_algebraic`; then invertibility is open in a flat finitely presented family; the complement of its locus has proper image in `T`; then restrict the coherent-sheaf stack to that open substack and import its local finite presentation and quasi-separatedness.

*Needs:* AlgebraicModuliForArithmeticGeometry §7.3 `PicardStackSpaces`, §C3.2c `cohStack_algebraic`, EnhancedDerivedSheaves E1.9 `perfect_proper_pushforward`, SchemeAndStackFoundations Layer 1.

**Checks.**

- For `X=B`, invertible modules give `B G_m` inside the stack of vector bundles.
- For `X=B=Spec k[ε]/(ε²)`, line bundles retain their unit automorphisms, including `1+ε`.
- A length-one skyscraper on `P¹` over a field is a coherent-stack point but is excluded from the invertible open substack.

### C3.2d.2 Representability of the relative Picard sheaf

Prove `relative_picard_algebraicSpace`. If `f:X→B` is proper, flat and finitely presented and `O_T→(f_T)_*O_{X_T}` is an isomorphism for every `T→B`, its relative fppf Picard sheaf is an algebraic space, quasi-separated and locally of finite presentation over `B`. It remains the sheafification of line-bundle classes modulo base classes; arbitrary `T`-points need not be represented by a line bundle.

The isomorphism `O_T→(f_T)_*O_{X_T}` (universal functions) is required after every base change `T→B`. Neither a section nor geometrically integral fibres are required.

([Stacks](https://stacks.math.columbia.edu/download/quot.pdf), Proposition 99.11.8, p. 30; [Stacks](https://stacks.math.columbia.edu/download/moduli.pdf), Lemma 108.9.3, p. 14).

For the proof, fppf locally on `B` obtain sections by covering from `X` and use the rigidified Picard stack; then universal functions kills its rigidified automorphisms, so the stack is an algebraic space and agrees with the relative class sheaf by the prior splitting theorem; then descend algebraic-space representability and local finite presentation; use the diagonal description for quasi-separatedness.

*Needs:* AlgebraicModuliForArithmeticGeometry §7.6.1 `relativePicardSheaf`, AlgebraicModuliForArithmeticGeometry §7.6.1 `relativePicardBaseChange`, AlgebraicModuliForArithmeticGeometry §7.6.1a `sectionPicardSplit`, §C3.2d.1 `picard_stack_algebraic`, AlgebraicModuliForArithmeticGeometry §7.3 `rigidification_gm_torsor`, SchemeAndStackFoundations §1.14a `spaceFppfDescent`, SchemeAndStackFoundations §§1.3, 1.8 and 1.9 (algebraic spaces, local finite presentation, quasi-separatedness), SchemeAndStackFoundations §1.20 `setoid_criterion`.

**Checks.**

- For `X=B` the fppf relative class sheaf is terminal, although the Picard stack has `Gₘ` stabilizers.
- For `P¹_B` the relative Picard sheaf is the constant degree group `ℤ_B`.
- A section identifies rigidified line-bundle classes with the relative sheaf; without a section the sheafification is retained.

### C3.2d.3 The Picard diagonal and separatedness

Prove `relative_picard_separated`. Under the preceding Picard hypotheses its diagonal is a quasi-compact immersion, hence it is locally separated. If every geometric fibre of `X→B` is integral, the Picard space is separated over `B`.

The separatedness statement requires integral geometric fibres and does not add normality; the universal-functions hypothesis remains in force.

([Stacks](https://stacks.math.columbia.edu/download/quot.pdf), Lemma 99.11.9, pp. 30–31; [Stacks](https://stacks.math.columbia.edu/download/moduli.pdf), Lemmas 108.9.2–108.9.4, pp. 14–15).

For the proof, express the diagonal as the locus of relative equality of line-bundle classes, computed by sections of `L` and `L⁻¹`; then use perfect pushforward and rank loci for its immersion and quasi-compactness; then for a valuation-ring test, two positive section spaces on an integral fibre force a line bundle generically trivial and relatively equal to zero; conclude the properness of the diagonal.

*Needs:* §C3.2d.2 `relative_picard_algebraicSpace`, EnhancedDerivedSheaves E1.9 `perfect_proper_pushforward`, SchemeAndStackFoundations §§1.8 and 1.9 (immersions and quasi-compactness of morphisms of spaces, local separatedness and separatedness), Mathlib `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion` (valuation-ring criterion for quasi-compact morphisms of schemes, applied to the base change of the diagonal along each test scheme `T → Pic_{X/B} ×_B Pic_{X/B}`, a quasi-compact immersion; no Noetherian base is needed).

**Checks.**

- The Picard space of `P¹_B` is `ℤ_B` and is separated.
- A smooth proper geometrically integral pointed curve has separated Picard space, including every degree component.
- After arbitrary base change of a universally cohomologically flat proper flat family, the diagonal comparison is the pullback of the equality-of-class locus; geometric integrality is required for its separated conclusion.

### C3.2d.4 The Brauer obstruction to a Picard representative

Prove `picard_brauer_obstruction`. For proper flat finitely presented `f:X→T` with universal functions, the fppf Leray spectral sequence for `Gₘ` gives `0→Pic(T)→Pic(X)→Pic_{X/T}(T)→H²_fppf(T,Gₘ)→H²_fppf(X,Gₘ)`. The image of a relative class has zero obstruction exactly when it is represented by a line bundle on `X`. With a section the obstruction vanishes and the sequence recovers the prior split Picard comparison.

Here `H²_fppf(−,Gₘ)` is cohomological Brauer data; no assertion is made that every class is Azumaya or torsion over every base.

([Stefan Schröer](https://arxiv.org/pdf/2004.07025), Lemma 1.1 and proof, p. 5).

For the proof, use universal functions to identify `f_*Gₘ` with `Gₘ`; then use Hilbert 90 and invertible-module descent to identify `R¹f_*Gₘ` with the relative Picard sheaf; then read the Leray five-term sequence; the section gives a retraction on cohomology and hence zero boundary.

*Needs:* SchemeAndStackFoundations §2.2, SchemeAndStackFoundations §2.11, JacobianChallenge Layer D and SchemeAndStackFoundations §2.22, AlgebraicModuliForArithmeticGeometry §7.6.1 `relativePicardKernel`, AlgebraicModuliForArithmeticGeometry §7.6.1a `sectionPicardSplit`, §C3.2d.2 `relative_picard_algebraicSpace`.

**Checks.**

- A section retracts the cohomology pullback and makes the obstruction zero.
- For `X=T` the relative class group and obstruction map vanish.
- For a nonsplit smooth conic over a field the geometric degree-one relative class has the nonzero conic Brauer obstruction; its double is represented by a line bundle.

### C3.2d.5 Finite Cartier-dual torsors and Picard classes

Prove `finite_picard_cartier_torsors`. Let `f:X→B` be proper flat finitely presented with universal functions, `M` a finite locally free commutative group scheme over `B` and `D(M)` its Cartier dual. There is a natural isomorphism of fppf sheaves `R¹f_*(D(M)_X)≅Hom_B(M,Pic_{X/B})`. Thus a homomorphism into the Picard sheaf gives fppf-locally on `B` a `D(M)`-torsor on `X`. With a section, rigidifying the torsor along it gives the pointed global correspondence. Without a section there can be a base `H²(D(M))` obstruction to a global representative.

Finite locally free includes flatness and finite presentation, and `M` may be non-étale (for example `μ_p` over a base of characteristic `p`). Sheafified torsors and global torsors are kept distinct.

([Michel Raynaud](https://www.numdam.org/article/PMIHES_1970__38__27_0.pdf), Proposition 6.2.1, pp. 50–51, and Lemma 6.2.2 (fppf-local splitting of extensions of M by Gₘ), p. 51; [Stefan Schröer](https://arxiv.org/pdf/2004.07025), Section 5, pp. 14–15).

For the proof, use ModularCurves §0B’s Cartier duality on `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme S` over an arbitrary base scheme `S`, with its biduality, rank and arbitrary-base-change comparisons, which §0B glues from Tau Ceti’s affine dualities along `TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.cartierDualBaseChangeIso`; on affine bases compare with the pinned Hopf-algebra duality. For an algebraic-space base `B`, apply this supplier on affine étale charts and glue by its base-change comparison and Layer 3 descent; this chart-gluing bridge is part of the present target; then push out a `D(M)`-torsor by each character to obtain the corresponding Picard homomorphism; then use fppf-local splitting of extensions of `M` by `Gₘ` to reverse this construction as in Raynaud 6.2.1; then apply Leray for `D(M)` to distinguish sheaf points, globally realized torsors and pointed rigidifications.

*Needs:* ModularCurves §0.2 (Cartier duality on `FiniteFlatCommGroupScheme S` over an arbitrary base scheme and its base-change comparison), AlgebraicModuliForArithmeticGeometry Layer 3 descent, Tau Ceti `TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.cartierDualBaseChangeIso` and `TauCeti.FiniteLocallyFreeBicommutativeHopfAlgCat.cartierDuality`, SchemeAndStackFoundations §§2.3–2.4, §C3.2d.4 `picard_brauer_obstruction`, §C3.2d.2 `relative_picard_algebraicSpace`, SchemeAndStackFoundations Layer 1.

**Checks.**

- For `M=0` both sheaves in the correspondence are terminal.
- For `M=(ℤ/n)_B` its dual is `μ_n`; on the relative fppf sheaf the correspondence recovers `n`-torsion Picard classes, including residue characteristics dividing `n`.
- Rigidifying along a supplied section removes base torsors and gives the pointed global correspondence; forgetting the rigidification recovers the sheaf correspondence.

### C3.2e Torsion components of the Picard scheme

Prove `picardTorsionComponent`. Let `B` be a locally Noetherian scheme and `f : X → B` a morphism of schemes, projective Zariski-locally on `B`, flat and with geometrically integral fibres. Then `Pic^τ_{X/B}`, consisting of classes with a positive multiple fibrewise algebraically equivalent to zero, is an open and closed subgroup scheme of `Pic_{X/B}` of finite type over `B`, and its formation commutes with every base change `B′ → B` with `B′` locally Noetherian. Over a field `Pic⁰` is the identity component and `Pic^τ_{P¹/k} = 0`. The general proper-flat algebraic-space hypotheses of the Picard representability theorem alone are not the hypotheses of this result, and no statement is made here over a base that is not locally Noetherian.
(Kleiman, The Picard scheme, arXiv:math/0504020, Theorem 6.16, pp. 58–59 (published numbering 9.6.16), whose standing conventions on p. 15 restrict all schemes to be locally Noetherian; the projective Zariski-local, flat and geometrically integral hypotheses are explicit there.)
*Needs:* §§C3.2d.1–C3.2d.3; SchemeAndStackFoundations §2.11.

**Checks.**

- `Pic^τ_{P¹/k} = 0` although `Pic_{P¹/k} = ℤ`.
- For an elliptic curve `E` over `k`, `Pic^τ = Pic⁰ ≅ E`, the degree-zero part.
- For an Enriques surface over an algebraically closed field of characteristic different from 2, `Pic⁰ = 0` while `Pic^τ ≅ ℤ/2` is generated by the canonical class, so `Pic^τ` is not the identity component.

### C3.2f.1 The identity-component Picard sheaf

Define `picardZeroSheaf`. For the quasi-separated represented relative Picard sheaf `P`, define `Pic⁰(T)` as the subgroup of `P(T)` whose value at every geometric point `t` of `T` lies in the connected component containing zero in `P_t`. Keep the full induced scheme or algebraic-space structure when this subfunctor is represented; do not replace a nonreduced component by its reduction.

Here `P` is a group algebraic space locally of finite presentation over `B`, and the condition is tested at every geometric point of every `T`.

([Steven L. Kleiman](https://arxiv.org/pdf/math/0504020), Proposition 5.10, pp. 41–42, and Proposition 5.20, pp. 47–48; [Stefan Schröer](https://arxiv.org/pdf/2004.07025), Section 4, classification table, p. 13).

Its API: `Pic⁰` includes naturally into the relative Picard sheaf as a subgroup; for every `B′→B`, the pullback of this subfunctor is canonically the identity-component subfunctor of `P_B′`, naturally in test schemes; the neutral component of a fibre is geometrically connected because it has the identity point; on geometric fibres the sheaf is exactly the identity component, with its full structure; a section of `P` and proofs that all its geometric values lie in the identity components determine a section of `Pic⁰`; membership is equivalent to the identity-component condition at every geometric point of `T`; addition, zero and inverses are specified from `P` and preserve the fibrewise identity-component condition; sections are equal exactly when their images in `P` are equal; no reduction of the represented component is used.

*Needs:* §C3.2d.2 `relative_picard_algebraicSpace`, SchemeAndStackFoundations §1.13, SchemeAndStackFoundations §§1.3, 1.7 and 1.8 (algebraic spaces, points and connected components of fibres, fibre products and local finite presentation).

**Checks.**

- For `P¹/k` the relative Picard sheaf is the constant degree group `ℤ` and `Pic⁰` is zero.
- For a smooth proper pointed curve `Pic⁰` agrees with the existing JacobianChallenge identity component.
- For an ordinary Enriques surface Y over an algebraically closed field `k` of characteristic 2, `Pic^τ=μ₂` is connected, hence `Pic⁰=μ₂`. Its coordinate ring `k[t]/((t−1)²)` retains a nonzero nilpotent `t−1`; the reduced identity component would be the trivial group.

### C3.2f.2 Representability of the identity component

Prove `picardZeroCriterion`. Assume `B` is locally Noetherian and `P` is the quasi-separated relative Picard group algebraic space locally of finite presentation over `B`. If its geometric identity components are smooth of locally constant dimension, `picardZeroSheaf` is represented by an open group subspace `P⁰` of finite type over `B`. It is smooth over reduced `B`. Over a nonreduced `B`, formal smoothness of `P` along `P⁰` is an additional sufficient hypothesis for smoothness. If the geometric identity components are proper and `P` is separated over `B`, `P⁰` is proper over `B` and closed in `P`. Formation of `P⁰` commutes with arbitrary base change, including nonreduced new bases. For scheme-represented `P` this is the group subscheme criterion. ([Steven L. Kleiman](https://arxiv.org/pdf/math/0504020), Proposition 5.20 and proof, pp. 47–48; the algebraic-space extension is AlgebraicModuliForArithmeticGeometry §7.9 `spaceSectionComponentCriterion`.)

*Needs:* §C3.2f.1 `picardZeroSheaf`, §C3.2d.3 `relative_picard_separated`, AlgebraicModuliForArithmeticGeometry §7.3 `picard_infinitesimal_lifting`, AlgebraicModuliForArithmeticGeometry §7.9 `spaceSectionComponentCriterion`, SchemeAndStackFoundations §§1.7, 1.8, 1.9 and 1.13 (open subspaces, smooth, finite-type and base-changed morphisms of spaces, separatedness and properness, group spaces), JacobianChallenge Layer D.


Apply AlgebraicModuliForArithmeticGeometry §7.9 `spaceSectionComponentCriterion`, including its étale descent, reduced-base flatness and nonreduced-base formal-smoothness argument, to the identity section. Translation gives the group subspace and its finite-type and properness conclusions.
**Checks.**

- `P=0` gives `P⁰=0`, smooth and proper of dimension zero, over reduced and nonreduced bases.
- For an elliptic scheme `P⁰` is its smooth proper dual of dimension one; no `H²=0` test is imposed on higher-dimensional abelian schemes.
- `μ₂` over characteristic two has a nonreduced connected component, different from its reduced identity point; replacing `P⁰` by its reduction changes the group functor.
- After `B′→B`, including `B′=Spec(k[ε]/(ε²))` over `B=Spec k`, `P⁰_B′` represents the same fibrewise subfunctor of `P_B′`; this comparison carries the full ring sheaf.
- `Spec(B_red)→Spec B` has smooth point fibres but is not flat when `B=k[ε]/(ε²)`. The formal-smoothness test excludes this morphism; fibre smoothness alone does not prove the stated nonreduced-base conclusion.

### C3.2g Formal parameters for relative Picard classes

Prove `picardParameter_formalEquiv`, the Picard instantiation of AlgebraicModuliForArithmeticGeometry §8.3 `ParameterFormalExports`. Let `S` be locally Noetherian and `X→S` proper, flat and finitely presented with universal functions. Let `P` be the represented relative fppf Picard sheaf of §C3.2d.2, and `p` a finite-type point. Choose a pointed étale scheme chart `(U,u)→(P,p)` inducing the same residue field. The completion `Ô_(U,u)` represents the framed deformation functor of the relative Picard class `p` on local Artinian `S`-algebras with that residue field. The framing fixes the special-fibre class. This is a set-valued class functor; it does not classify the arrows of the Picard stack.

Transport the representation through `schemeFramedCompletionEquiv` and `spaceFramedEtaleCompletionEquiv`. The Picard instantiation of `ParameterFormalExports` (its classification, universal class and naturality) retains the universal relative class, compatibility with Artinian pullback, and the canonical comparisons under pointed étale refinement. A chart with a residue extension changes the coefficient problem.

([Stacks](https://stacks.math.columbia.edu/download/artin.pdf), Lemma 98.12.3, pp. 18–19; §98.3, pp. 4–5.)

*Needs:* §C3.2d.2; AlgebraicModuliForArithmeticGeometry §8.3 (`ParameterFormalExports`, `schemeFramedCompletionEquiv`, `spaceFramedEtaleCompletionEquiv`); Mathlib `CategoryTheory.yoneda`; SchemeAndStackFoundations Layer 1.

**Checks.**

- For `X=Spec A` over itself the relative Picard sheaf is terminal, while the trivial line in the Picard stack has automorphism group `A×`.
- Transporting the represented Picard functor by the identity representation classifies actual arrows to `P` and takes `id_P` to the universal relative class.
- Classification of an Artinian composition is pullback of the relative class; changing the pointed étale chart by a common refinement gives the same framed deformation.

### C3.3 Derived GAGA for proper algebraic spaces

Prove `derivedGagaProperSpace`. Let `X` be a proper algebraic space of finite type over `ℂ`, nilpotents
allowed, and `c : X^an → X_ét` the morphism of ringed topoi given by the étale charts of
`complexSpaceAnalytification`. Then `Lc^* : D^b_coh(X) → D^b_coh(X^an)` is a t-exact equivalence of
triangulated categories. On hearts it is the coherent analytification of C0.7, so it recovers the
abelian equivalence and the cohomology comparison of `properSpaceComplexGaga`, and on a proper scheme
it agrees with `properSchemeGagaEquivalence`. The proof checks the hypotheses of Hall's
Tor-independent GAGA theorem (Theorem 9.1) with the family of closed points: `RΓ(X^an, −)` has finite-dimensional
cohomology on bounded coherent complexes (`cartanSerreFiniteness`); `c` is flat and Tor-independent
of each closed point (flatness in `completedAnalyticStalkComparison`); at a closed point the residue fields
agree and pullback is an equivalence on the residue-field modules (its completion isomorphism); `O_X` is
coherent (and `O_{X^an}` is coherent by Oka's theorem, through `ComplexAnalyticSpace`); and
the residue fields of the closed points form a pseudo-conservative family on both sides (Nakayama on
top cohomology and the Jacobson property). Full faithfulness and essential surjectivity then follow
from the adjunction of C3.2 (Hall, Theorem 9.1 and the proof of Theorem A, pp. 20–21; Lemma 5.5,
p. 12; Examples 7.1–7.2, p. 18, and Lemma 7.4, p. 19, for pseudo-conservative families). *Needs:* `spaceQuasiCoherator`;
`pseudoCoherenceDetection`; `analyticEtaleDescent`; `cartanSerreFiniteness`;
§C-1.2 `completedAnalyticStalkComparison`, `properSpaceComplexGaga`.

### Examples

- For the degree-two étale map `G_m → G_m`, `z ↦ z²`, coherent descent along the analytified chart
  uses the deck cocycle on `(G_m ×_{G_m} G_m)^an`; both charts are nonproper and no GAGA statement is
  applied to them.
- For a proper scheme viewed as an algebraic space, `derivedGagaProperSpace` restricts on hearts to the
  scheme GAGA functor; for the doubled closed point `Spec ℂ[ε]/(ε²)`, the residue-field test detects the
  nonzero nilpotent module `ε·ℂ[ε]/(ε²)`.
- An étale chart of a proper algebraic space need not be proper; nothing in this layer applies
  absolute GAGA to it.

### Dependencies

C0, C1; AlgebraicModuliForArithmeticGeometry Layer 3 and §7.7; §C-1.2 and §C1.9; SchemeAndStackFoundations
Layer 1 and Layer 2; Mathlib derived categories.

## Layer C4: Analytic images, Chow algebraization and morphism comparison

This layer proves the classical image theorems of complex analytic geometry and uses them, with
coherent GAGA, to algebraize closed analytic subspaces of projective space (keeping nilpotents),
coherent modules with proper support, and holomorphic maps out of proper schemes. It ends with the
comparison of connected components and irreducibility of a complex scheme locally of finite type
with those of its analytification, and its affine-curve case. Borel's algebraicity of
maps from nonproper sources into arithmetic quotients and definable Chow are not consequences of
anything here.

### C4.1 Remmert's theorems

Prove `remmertProperImage`: for a proper holomorphic map `f : T → S` of finite-dimensional complex
analytic spaces and a closed analytic subset `A ⊆ T`, the image `f(A)` is a closed analytic subset of
`S` (with its reduced structure); properness of `f|_A` suffices. Nilpotent structure on images is
handled separately through coherent ideals. In particular, for proper `f` the sets
`B_k = {s ∈ S : dim f⁻¹(s) ≥ k} = f(A_k)` are closed analytic, by `fibreDimensionLoci`. The proof is
the simultaneous induction on dimension with `remmertSteinExtension`: away from a lower-dimensional
critical image the image is described by finite projections and symmetric functions of the sheets,
and the extension theorem fills in the critical image; closedness is topological properness
(Demailly, II.8.8 with the simultaneous proof of II.8.7, pp. 118–121, using the semicontinuity
results II.8.2–8.6, pp. 116–118). *Needs:* §C-1.1
(`ComplexAnalyticSpace` and its coherent-structure-sheaf assertion, ComplexKahlerGeometry K3's Weierstrass preparation);
`analyticSetGeometry`; `fibreDimensionLoci` for the `B_k` statement.

Prove `remmertSteinExtension`: let `T` be a complex analytic space, `E ⊆ T` a closed analytic subset
of dimension at most `p`, and `Z` an analytic subset of `T ∖ E` with `dim_x Z > p` at every
`x ∈ Z`. Then the closure of `Z` in `T` is analytic (Demailly, II.8.7 and the simultaneous proof,
pp. 118–121). The strict inequality cannot be weakened: a sequence of points converging to a point
of a zero-dimensional `E` has non-analytic closure (see the Examples). *Needs:* `remmertProperImage` (in the simultaneous
induction); `analyticSetGeometry`; ComplexKahlerGeometry K3's Weierstrass preparation.

### C4.2 Chow's theorem with nilpotents

Prove `projectiveChowNonreduced`: every closed analytic subspace `Z ⊆ Pʳ_an` defined by a coherent
ideal `I`, radical or not, is `W^an` for a unique closed subscheme `W ⊆ Pʳ`, and `I = I_W^an`. For
reduced `Z` this is Chow's theorem. The proof generates `I(k)` for large `k` by finitely many global
sections (`analyticSerreGeneration`), identifies them with homogeneous polynomials
(`analyticTwistCohomology` in degree `0`), and algebraizes the inclusion and the quotient, keeping every
nilpotent order; the reduced statement can also be read off from `remmertSteinExtension` applied to
the cone in `ℂ^{r+1}` (Serre, exposé 19, §4, no. 10, Propositions 8–9 and the corollary,
pp. 19-5–19-7; Demailly, II.8.10,
p. 121). It says nothing about closed analytic subsets of `Aⁿ`. *Needs:* `analyticSerreGeneration`;
`analyticTwistCohomology`; `projectiveGeometricDictionaries`; `remmertSteinExtension`.

### C4.3 Compactification and algebraization with proper support

Use the compactification objects, Nagata theorem and common refinements of
EtaleCohomologyFoundations §§G.1–G.3. Every compactification in this coherent application has base `Spec ℂ`;
for quasi-projective schemes projective closure supplies a choice.

Prove `properSupportAlgebraization`: let `Y` be a separated scheme of finite type over `ℂ` and `G` a
coherent analytic module on `Y^an` whose support is compact. Then `G ≅ F^an` for a coherent `O_Y`-module
`F` with proper support and a specified isomorphism `F^an ≅ G`; this pair is unique up to
unique isomorphism compatible with the specified identification, and morphisms between such
modules algebraize uniquely. In particular a closed analytic subspace of `Y^an` with compact support is `W^an`
for a unique closed subscheme `W ⊆ Y`, proper over `ℂ`, nilpotents included. For `Y = A¹_ℂ`,
the analytic module `O_{Y^an}` has noncompact support and is not covered. Choose a compactification `Y ⊆ Ȳ` (EtaleCohomologyFoundations §G.2 `nagataCompactification`); the support of `G` is closed
in `Ȳ^an`, so `G` extended by zero is coherent; apply `properSchemeGagaEquivalence` on `Ȳ`;
faithfulness puts the support of the algebraic module inside `Y`, and full faithfulness, applied on a
common refinement of two compactifications (EtaleCohomologyFoundations §G.3 `compactificationCommonRefinement`), makes the result independent of
the compactification (SGA 1, XII, Theorem 4.4, printed pp. 249–250, applied on `Ȳ`; Serre, *GAGA*,
n° 19, Proposition 14, printed p. 29, for reduced compact analytic subsets; the reduction to a
compactification is the argument just given).
*Needs:* EtaleCohomologyFoundations §§G.1–G.3 (`Compactification`, `nagataCompactification`,
`compactificationCommonRefinement`); §C1.9 `properSchemeGagaEquivalence`; `coherentAnalytification_faithful`; §C-1.1 `complexSchemeAnalytification` (open subspaces).

**Checks.**

- On `A¹_ℂ`, the analytic structure sheaf has support `ℂ`, which is not compact.
- On `P¹_ℂ`, the analytic structure sheaf has compact support and algebraizes to `O_{P¹}`.
- On `Spec ℂ`, the structure sheaf is covered and algebraizes to the rank-one module `ℂ`.

### C4.4 Holomorphic maps out of proper schemes

Prove `properSourceMorphismAlgebraicity`: for a proper scheme `X` over `ℂ` and a separated scheme
`Y` of finite type over `ℂ`, nilpotents allowed on both, the map
`Hom_ℂ(X, Y) → Hom(X^an, Y^an)` is bijective; `Y` need not be proper. The graph of a holomorphic
`h : X^an → Y^an` is a closed analytic subspace of `(X × Y)^an` isomorphic to `X^an`, hence with
compact support; `properSupportAlgebraization` makes it `Γ^an` for a closed subscheme
`Γ ⊆ X × Y`; the first projection `Γ → X` is proper and quasi-finite, hence finite, and the map
`O_X → p_*O_Γ` becomes an isomorphism after analytification, hence is one by faithfulness; compose its
inverse with the second projection (SGA 1, XII, Corollary 4.5 and its graph argument, printed
pp. 250–251, for `X` and `Y` both proper; Serre, *GAGA*, n° 19, Propositions 14–15, printed
pp. 29–30, for reduced complete `X` and arbitrary `Y`; the general case is the graph argument just
given). *Needs:*
`properSupportAlgebraization`; `CoherentAnalyticIdeal`; `coherentAnalytification_faithful`;
§C1.9 `properSchemeGagaEquivalence`, `complexSchemeAnalytification` (universal property, fibre products).

Prove `algebraicGraphRegular`: let `X`, `Y` be reduced schemes of finite type over `ℂ` and
`h : X^an → Y^an` holomorphic. If the graph of `h` is (the analytification of) a locally closed
algebraic subvariety `Γ ⊆ X × Y`, then `h` is the analytification of a morphism `X → Y`. Neither
properness nor smoothness of `X` is assumed; for nonreduced sources the graph must be algebraic as a
subspace. The first projection `Γ → X` is bijective on complex points and an analytic isomorphism;
Serre's comparison of the usual and Zariski closures of an image (*GAGA*, n° 7, Proposition 7,
printed p. 12) makes it a homeomorphism for the Zariski topology, a count of generic fibre degrees
makes it birational on components, and the flat local comparison identifies the local rings (Serre,
*GAGA*, n° 8, Propositions 8–9 and proofs,
printed pp. 13–15). This is the second step of the definable-Chow route of Bakker–Klingler–Tsimerman
(Theorem 4.12, printed p. 933), whose first step — making a nonproper graph algebraic by o-minimal definability — is outside
this roadmap. *Needs:* §C-1.2 `completedAnalyticStalkComparison`; `coherentAnalytification_faithful`; AlgebraicModuliForArithmeticGeometry
Layer 2; SchemeAndStackFoundations §1.1 (faithfully flat descent of modules and morphisms).

Prove `familyMorphismInterface`: (1) if `X → S` and `Y → S` are morphisms of schemes of finite type over
`ℂ` with `X` proper over `ℂ` and `Y` separated, every holomorphic `S^an`-morphism `X^an → Y^an` is the
analytification of a unique `S`-morphism; (2) for a projective family `X → S` and `Y → S` with
`Hom_S(X, Y)` represented as in AlgebraicModuliForArithmeticGeometry Layer 3, at every complex point
`s` of `S` the fibre `Hom(X_s, Y_s) → Hom(X_s^an, Y_s^an)` is bijective, while a holomorphic section of
`Hom_S(X, Y)^an` over a nonproper `S^an` need not be algebraic; (3) for abelian varieties `A`, `B`
over `ℂ`, every holomorphic group homomorphism `A^an → B^an` is the analytification of a unique
homomorphism of abelian varieties, and an analytic isogeny algebraizes together with its finite
kernel and degree. Group-law diagrams are checked by faithfulness (SGA 1, XII, §4.5, printed
pp. 250–251; Bakker–Klingler–Tsimerman, Theorem 4.12, printed p. 933, for the separate graph
interface). *Needs:* `properSourceMorphismAlgebraicity`; `algebraicGraphRegular`; `gagaBaseChange`;
AlgebraicModuliForArithmeticGeometry Layer 3.

### C4.5 Connected components and irreducibility under analytification

Prove `affineCurveCompletionInterface`: let `U` be a connected component of a smooth affine curve
over `ℂ`. AlgebraicCurves Layer 12B–12C gives its smooth projective model `C` (unique up to unique
isomorphism). Construct `U → C` here by extending the identity of function fields to the
DVR stalks of the regular affine curve, using Layer 2's normal affine charts and the proper model's
valuative criterion. The local maps glue by separatedness; prove that the birational morphism
between regular curves is an open immersion. Then `D = C ∖ U` is a finite set of closed points
(a proper closed subset of an irreducible
one-dimensional Noetherian scheme), and `U^an = C^an ∖ D` as an open analytic subspace. Holomorphic
functions on `U^an` are not the coordinate ring of `U` (AlgebraicCurves, Layers 2 and 12B–12C, for
the affine chart dictionary and model; SGA 1, XII, 1.1 a), printed p. 240, for open immersions under
analytification). *Needs:* TauCetiRoadmap.AlgebraicCurves
(Layers 2 and 12B–12C); §C-1.1 `complexSchemeAnalytification` (open subspaces);
Mathlib `topologicalKrullDim`.

**Checks.**

- For `U = A¹`, the model is `P¹`, the immersion is the standard affine chart and the complement
  is the single point `∞`.
- For `U = G_m`, the same model has complement `{0,∞}`.
- For an elliptic curve with its origin removed, the model is that elliptic curve and the
  complement is the origin; the construction is not restricted to rational function fields.

Prove `puncturedRiemannSurfaceConnected`: if `M` is a connected Riemann surface (a connected
Hausdorff complex manifold of dimension one: Mathlib `ChartedSpace ℂ M` with `IsManifold 𝓘(ℂ) ω M`)
and `D ⊆ M` is finite, then `M ∖ D` is connected and path-connected. Connected manifolds are path
connected; a path meeting `D` is rerouted around each point of `D` inside a punctured coordinate disc,
which is path connected because the real dimension is two. The statement fails for real intervals.
Its form on smooth analytic spaces of every dimension is analyticSubsetComplementConnected below
(SGA 1, XII, Lemma 2.5, printed p. 244, proves the form for normal analytic spaces: the complement of
a nowhere dense closed analytic subset of a connected normal analytic space is connected). *Needs:*
Mathlib manifolds and path connectedness.

Prove `affineCurveConnectedness`: a smooth affine curve `U` over `ℂ` is connected if and only if
`U^an` is connected. It is the case `X = U` of `analyticConnectednessComparison` below, and it has
the following direct route, which uses neither resolution nor analytic subsets of dimension above
zero. Work component by component: for a connected `U` the projective model `C` is
connected, so `H⁰(C, O_C)` has no nontrivial idempotents; `properSchemeGagaEquivalence` identifies
these with the idempotents of `H⁰(C^an, O)`, so `C^an` is connected; `puncturedRiemannSurfaceConnected`
removes `D`. Conversely a decomposition of `U` into open and closed pieces analytifies. No full
faithfulness on the nonproper `U` is used, and the false claim that every holomorphic function on an
affine variety is algebraic is not invoked (SGA 1, XII, Proposition 2.4, printed pp. 243–244).
*Needs:* `affineCurveCompletionInterface`; `puncturedRiemannSurfaceConnected`; §C1.9
`properSchemeGagaEquivalence`.

Prove analyticSubsetComplementConnected: let `T` be a connected complex analytic space (§C-1.1) that
is smooth, every point having an open neighbourhood isomorphic as a `ℂ`-ringed space to an open
subset of some `ℂⁿ` with its sheaf of holomorphic functions, and let `A ⊆ T` be a closed analytic
subset, the zero locus of a `CoherentAnalyticIdeal T` (§C0.2), with `A ≠ T`. Then `A` has empty
interior and `T ∖ A` is connected. The interior of `A` is open; it is also closed, because at a point
of its closure a connected chart on which `A` is the common zero set of `g₁, …, g_N` contains a
nonempty open set on which every `gᵢ` vanishes, and the identity theorem makes every `gᵢ` vanish on
the chart. As `T` is connected and `A ≠ T`, the interior is empty. If `T ∖ A` were the disjoint union
of nonempty open sets `Ω₀` and `Ω₁`, the function equal to `0` on `Ω₀` and to `1` on `Ω₁` would be a
bounded holomorphic function on `T ∖ A`; the extension of locally bounded holomorphic functions
across a nowhere dense analytic subset, applied in each chart (an open subset of `ℂⁿ`), extends it
to a section `e` of `O_T` with `e² = e` on the dense set `T ∖ A`, hence everywhere. Every stalk of
`O_T` is a local ring, so `e` is locally constant with values `0` and `1`, hence constant on the
connected `T`, which contradicts `Ω₀` and `Ω₁` both being nonempty. No Hausdorff or countability
hypothesis is used (Demailly, II, Definition (4.1) and Remark (4.2), p. 91; I, Corollaries
(5.25)–(5.26), p. 45). *Needs:* §C-1.1 (`ComplexAnalyticSpace` and its smooth charts); §C0.2
`CoherentAnalyticIdeal` (closed analytic subspaces and their zero loci); Mathlib
`AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero` (the identity theorem);
ComplexKahlerGeometry K3 (the extension of locally bounded holomorphic functions across a nowhere
dense analytic subset of a complex manifold).

**Checks.**

- In `ℂ²`, `A = {z₁z₂ = 0}` is reducible and singular at the origin, has empty interior, and its
  complement `(ℂ*)²` is connected; `A` need not be smooth or irreducible.
- `A = T` is excluded: its interior is `T`, and the complement is empty, which is not connected
  (Mathlib's `ConnectedSpace` includes nonemptiness).
- For the disconnected `T = ℂ ⊔ ℂ`, `A = ∅` has the disconnected complement `T`, and `A` the first
  copy has nonempty interior, so that `T ∖ A` is not dense; connectedness of `T` is needed for both
  conclusions.
- The real analogue fails: `{0} ⊂ ℝ` is the zero set of a real-analytic function and `ℝ ∖ {0}` is
  disconnected, while `{0} ⊂ ℂ` has real codimension two and `ℂ*` is connected.
- On the analytification of the affine line with doubled origin, which is connected and not
  Hausdorff, removing both origins leaves `ℂ*`, which is connected.

Prove `analyticConnectednessComparison`: let `X : Scheme.{u}` be locally of finite type over `ℂ`,
with `φ_X : X^an → X` and `T_X` the underlying space of `X^an` (§C-1.1). Then:

1. the map `π₀(T_X) → π₀(X)` that the continuous map underlying `φ_X` induces on Mathlib
   `ConnectedComponents` (`Continuous.connectedComponentsMap`) is a bijection; in particular `X` is
   connected (Mathlib `ConnectedSpace`, which includes nonemptiness) if and only if `T_X` is;
2. `X` is irreducible (Mathlib `IrreducibleSpace` on the underlying space of `X`) if and only if
   `X^an` is analytically irreducible: `T_X` is nonempty and is not the union of two closed analytic
   subsets of `X^an` (zero loci of `CoherentAnalyticIdeal`s, §C0.2), each different from `T_X`.

Mathlib's `IrreducibleSpace` on `T_X` is not the analytic notion: `T_{A¹} = ℂ` is Hausdorff with
more than one point, so it is not an irreducible topological space, although `A¹` is irreducible.
No separatedness, quasi-compactness, reducedness or smoothness of `X` is assumed (SGA 1, XII,
Proposition 2.4 and Corollary 2.6, printed pp. 243–244, for `X` locally of finite type over `ℂ`).
For proper `X` the connectedness clause is the degree-zero GAGA argument that §C1.9 uses for proper
curves.

The route has three steps.

- *Algebraic side.* `X` is a Jacobson space (`AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace`,
  the base ring `ULift ℂ` being a field), so every nonempty locally closed subset of `X` contains a
  closed point (`nonempty_inter_closedPoints`), and the closed points of `X` are exactly the image
  of `φ_X` (`AlgebraicGeometry.pointEquivClosedPoint`, with §C-1.1's identification of the points
  of `T_X` with the complex points of `X`). Hence a decomposition of `X` into two disjoint nonempty
  open subsets pulls back to one of `T_X`; every connected component of `X`, open because `X` is locally Noetherian,
  meets the image of `φ_X`, so the map of item 1 is surjective; and a decomposition `X = X₁ ∪ X₂`
  into proper closed subsets gives `T_X = T_{X₁} ∪ T_{X₂}`, where the closed analytic subsets
  `T_{Xᵢ}` (analytifications of the reduced closed subschemes, §C-1.1) differ from `T_X`. This
  proves the "if" directions.
- *Reductions.* `T_X = T_{X_red}`, with the same closed analytic subsets (§C-1.1 identifies
  `(X_red)^an` with `(X^an)_red`), so `X` may be taken reduced. A connected `X` is the union of its
  irreducible components, a locally finite family in which any two points are joined by a finite
  chain of components with consecutive members meeting; meeting components have analytifications
  meeting in a complex point, by the first step, so it suffices that each irreducible component has
  connected analytification. Injectivity in item 1 follows by applying this to each connected
  component `C` of `X`, whose analytification is the open and closed subset `φ_X⁻¹(C)` of `T_X`. An
  irreducible `X` is covered by nonempty affine opens that pairwise meet, so their analytifications
  pairwise meet; it therefore suffices to treat an integral affine `X`, provided that for each such
  open `U` a closed analytic subset of `T_U` with nonempty interior is all of `T_U` (this glues
  irreducibility across the cover, and is proved with the last step).
- *Integral affine `X`.* Take the reduced projective closure `X̄` of `X ⊆ Aⁿ ⊆ Pⁿ`
  (ResolutionOfSingularitiesCharacteristicZero §6.1), integral and projective with `X` as a dense
  open, and a resolution `π : Y → X̄` (§5.5 there): `Y` is smooth, and `π` is proper, surjective and
  an isomorphism over a dense open `V ⊆ X̄` with `π⁻¹(V)` dense, so `Y` is irreducible and proper
  over `ℂ`. Then `H⁰(Y, O_Y)` has no idempotents other than `0` and `1`, `properSchemeGagaPushforward`
  in degree `0` identifies it with `H⁰(Y^an, O)`, and an idempotent holomorphic function is locally
  constant, so `T_Y` is connected. `W = π⁻¹(X)` is a nonempty open of `Y`; its complement `Z` has
  `T_Z ≠ T_Y` by the first step, and `T_Y` is smooth by §C-1.1's smooth-chart comparison, so
  analyticSubsetComplementConnected makes `T_W = T_Y ∖ T_Z` connected and every closed analytic
  subset of `T_W` other than `T_W` nowhere dense. Two such subsets cannot cover `T_W`, since a union
  of two closed sets with empty interior has empty interior, so `T_W` is analytically irreducible.
  The restriction `W → X` of `π` is surjective, and surjective on complex points: the fibre over a
  complex point `x` is nonempty and of finite type over `κ(x) = ℂ`, so it has a closed point, which
  is a complex point of the fibre (`AlgebraicGeometry.pointEquivClosedPoint`, §C-1.1) and hence a
  complex point of `W` over `x`; so
  `T_X = π^an(T_W)` is connected. Inverse images of closed analytic subsets are closed analytic
  (§C0.2's pullback of ideals), so a cover `T_X = A ∪ B` pulls back to a cover of `T_W`, one member
  of which is `T_W`, and `T_X` lies in `A` or in `B`; likewise a closed analytic subset of `T_X` with
  nonempty interior pulls back to all of `T_W`, hence is `T_X`.

SGA 1's proof of Proposition 2.4 instead normalizes `X`, embeds it in a normal projective
compactification and applies its Lemma 2.5 on normal analytic spaces, which needs the normality of
the analytification of a normal scheme and the extension theorem on normal analytic spaces; the
route above replaces these by the projective closure and resolution of
ResolutionOfSingularitiesCharacteristicZero, a supplier of §C-1.4 as well, and by
analyticSubsetComplementConnected. *Needs:* §C-1.1 (`complexSchemeAnalytification`: complex
points and their identification with the closed points, open and closed subspaces, reduction,
smooth charts, properness); §C0.2
`CoherentAnalyticIdeal`; §C1.9 `properSchemeGagaPushforward`; analyticSubsetComplementConnected;
ResolutionOfSingularitiesCharacteristicZero §6.1 (projective closure) and §5.5 (local-isomorphism
resolution); Mathlib `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace`,
`nonempty_inter_closedPoints`, `AlgebraicGeometry.pointEquivClosedPoint`, `ConnectedComponents`,
`Continuous.connectedComponentsMap` and `IrreducibleSpace`.

**Checks.**

- `A¹ ⊔ A¹` has two connected components on each side, matched by `φ`, and `T_X = ℂ ⊔ ℂ`.
- The node `xy = 0` in `A²` is connected and reducible on both sides, with components `{x = 0}` and
  `{y = 0}` on each side; it is neither smooth nor irreducible, so no curve or smooth case covers it.
- The affine nodal cubic `y² = x²(x + 1)` is irreducible, and `T_X` is analytically irreducible, the
  image of `ℂ` under `t ↦ (t² − 1, t(t² − 1))`, although its germ at the origin has the two branches
  `y = ±x√(1 + x)`; requiring every germ to be irreducible would declare it reducible.
- `A² ∖ {0}` is connected on both sides, `T_X = ℂ² ∖ {0}` being homotopy equivalent to `S³`; it has
  dimension two and is outside `affineCurveConnectedness`.
- `⊔_{k∈ℕ} A¹` is locally of finite type and not quasi-compact, with `π₀ = ℕ` on both sides; a
  finite-type hypothesis would exclude it.
- The dual-number point `Spec ℂ[ε]/(ε²)` has one point, one component and is irreducible on both
  sides; nilpotents change neither side.
- The affine line with doubled origin is connected and irreducible, and `T_X` is connected and
  analytically irreducible but not Hausdorff; no separatedness is assumed.

### Examples

- The projection `P¹ × P¹ → P¹` maps a compact analytic subset to an analytic subset; the
  non-proper map `ℂ² → ℂ²`, `(x, y) ↦ (x, xy)` has image `{x ≠ 0} ∪ {(0, 0)}`, which is not closed.
- The closure of `ℂ* ⊂ ℂ` across `E = {0}` is analytic since `1 > 0`; a sequence of points converging
  to `0` (dimension `0`, not greater than `dim E = 0`) has a closure that is not analytic at `0`.
- The double hyperplane cut out by `L²`, `L` a linear form, keeps the square ideal under Chow.
- A finite-length analytic module supported at `0 ∈ A¹` algebraizes with its nilpotents; `O_{A¹,an}`
  does not satisfy the compact-support hypothesis.
- Maps `Spec ℂ[ε]/(ε²) → Y` keep their tangent vectors under analytification; every holomorphic map
  `P¹_an → A¹_an` is constant, consistent with `Hom(P¹, A¹) = ℂ`.
- `A¹` and `G_m` analytify to the connected `ℂ` and `ℂ*`; the disjoint union of two affine lines stays
  disconnected; `P¹ ∖ {0, ∞}` is path connected, an interval minus an interior point is not.
- The surface `A² ∖ {0}` and the node `xy = 0` are connected on both sides, and the node is reducible
  on both sides; neither is a smooth curve, and both are instances of `analyticConnectednessComparison`.

### Dependencies

C0–C2; §§C-1.1–C-1.2 and C1.9; AlgebraicModuliForArithmeticGeometry Layers 1–3;
SchemeAndStackFoundations Layer 1 and §0.9; EtaleCohomologyFoundations §§G.1–G.3
(`Compactification`, `nagataCompactification`, `compactificationCommonRefinement`);
StableReduction Layer 4 and SchemeAndStackFoundations §4.11 for compactification geometry;
TauCetiRoadmap.AlgebraicCurves (Layers 2 and 12B–12C); ResolutionOfSingularitiesCharacteristicZero
§§5.5 and 6.1 and ComplexKahlerGeometry K3 (extension across nowhere dense analytic subsets) for
C4.5; Mathlib schemes, Jacobson spaces, closed points (`AlgebraicGeometry.pointEquivClosedPoint`),
connected components and manifolds.

## Layer C5: de Rham–Betti comparison, Hodge theory and logarithmic comparison

The de Rham layer. Its eight parts are: the ordinary comparison for proper smooth schemes (C5.1);
families, the Gauss–Manin connection and Ehresmann's theorem (C5.2); geometric Hodge theory (C5.3);
integration over analytic cycles and the Chern normalisation (C5.4), with plurisubharmonic functions, Lelong
numbers, singular Hermitian metrics on line bundles, multiplier ideals and smooth regularisation (C5.4a–C5.4j);
logarithmic structures (C5.5);
regular singular connections and Deligne's Riemann–Hilbert theory (C5.6); curves and the proper
logarithmic comparison (C5.7); Griffiths's residue description of the Hodge filtration of a
hypersurface (C5.8). Throughout, de Rham complexes are complexes of sheaves of
`ℂ`-vector spaces (relative ones of `f⁻¹O_S`-modules) whose terms are coherent, and they are compared
through differential operators, never by applying coherent GAGA to a `ℂ`-linear differential.

### C5.1 The ordinary comparison

Define `AlgebraicDeRham X` for a smooth scheme `X` over `ℂ` (more generally over a field `k` of
characteristic zero), by sheafifying DerivedDeRhamCohomology Layer 2's ordinary
`DeRham.complex k A` on affine opens `Spec A` and gluing along its localization pullbacks
`DeRham.complexMap`. Thus `Ω^p_{X/ℂ} = Λ^p Ω¹_{X/ℂ}`, with the shared `ℂ`-linear differential determined by
`d(a₀ da₁ ∧ ⋯ ∧ da_p) = da₀ ∧ da₁ ∧ ⋯ ∧ da_p`. It satisfies `d² = 0` and the graded Leibniz rule and is
not `O_X`-linear. Forgetting the module structures gives a complex of sheaves of `ℂ`-vector spaces in
degrees `p ≥ 0` with finite locally free terms; `H^q_dR(X/ℂ)` is its hypercohomology. Near a point
`x` the module `Ω¹_{X/ℂ}` is free of rank `dim_x X`, so `Ω^p_{X/ℂ} = 0` for `p > dim X`: the complex
is bounded when `X` is finite-dimensional, in particular when `X` is of finite type, and finite local
freeness of each term does not bound it in general. Its API: the displayed formula; `d ∘ d = 0`; a morphism of smooth schemes induces pullback of forms commuting with `d`; and `Ω^p_{X/ℂ} = 0` for `p > dim X` when `X` is finite-dimensional (Grothendieck, *On the de Rham cohomology of algebraic varieties*, Publ. Math.
IHÉS 29 (1966), notation (1)–(4), printed pp. 95–96; Stacks, §10.132, tag 0FKF;
Deligne, *Équations différentielles à points
singuliers réguliers*, LNM 163 (1970), I.2.20.3–2.21, printed pp. 13–14). *Needs:*
DerivedDeRhamCohomology §§2.10, 2.11, 2.12 and 2.19 (`DeRham.d_squared`, `DeRham.d_leibniz`,
`DeRham.complex`, `DeRham.complexMap`); Mathlib `KaehlerDifferential.D`,
`exteriorPower.ιMulti`; TauCetiRoadmap.AlgebraicVectorBundles (L0C exterior powers of locally free
sheaves); Mathlib `DerivedCategory` (hypercohomology of a bounded-below complex of sheaves of
`ℂ`-vector spaces on the Zariski site, as morphisms from the constant sheaf in the derived category).

**Checks.**

- On `Spec A`, sections on each principal open recover `DeRham.complex k A_f`; restriction
  is the supplier's localization complex map. For `z ↦ z²` on `k[z]`, the affine pullback is
  `DeRham.complexMap` and sends `dz` to `2z dz`.
- For `Spec ℂ` the complex is `ℂ` in degree `0`.
- On `A¹ = Spec ℂ[z]`, `d(zⁿ) = n zⁿ⁻¹ dz`.
- On `G_m = Spec ℂ[z, z⁻¹]`, `dz/z` is closed and not exact (it is not
  `d` of any Laurent polynomial), so `H¹_dR(G_m) ≠ 0`; a complex that forgot the units would miss it.
- `X = ⊔_{n ≥ 0} Aⁿ_ℂ` is smooth and locally of finite type over `ℂ`,
  and `Ω^p_X ≠ 0` for every `p` (restrict to the component `A^p_ℂ`), so its de Rham complex is not
  bounded; the boundedness assertion of `AlgebraicDeRham` needs `dim X < ∞`.

Define `HolomorphicDeRham T` for a complex manifold `T`: `Ω^p_T` the coherent sheaf of holomorphic
`p`-forms (the locally free module of the holomorphic cotangent bundle's `p`-th exterior power, by
`holomorphicBundleDictionary`) with the holomorphic exterior derivative, a bounded complex of sheaves of
`ℂ`-vector spaces with `Ω⁰_T = O_T` and `ℂ`-linear, not `O_T`-linear, differential. Its API: `Ω⁰_T = O_T`; `d² = 0`; holomorphic maps induce pullbacks commuting with `d` (Deligne 1970,
I.2.10–2.15, printed pp. 9–11, with the canonical connection `∇f = df` of I.2.7.3, p. 8); and over
each open `U`, `Ω^p_T(U)` is the space of smooth `ℂ`-valued forms on `U` of type `(p,0)` with
`∂̄ = 0`, restriction is pullback along the open inclusion and `d` is the exterior derivative of
forms (a holomorphic section of the `p`-th exterior power of the holomorphic cotangent bundle is
such a form, by evaluation on tangent vectors). *Needs:* `holomorphicBundleDictionary`; TauCetiRoadmap.AlgebraicVectorBundles
(L0C); Tau Ceti `TauCeti.SmoothForm`, `TauCeti.SmoothForm.IsOfType`,
`TauCeti.SmoothAlmostComplexStructure.delBar`, `TauCeti.mextDerivₗ`, `TauCeti.SmoothForm.mpullback`.

**Checks.**

- On a point the complex is `ℂ` in degree `0`.
- `d(zᵢ) = dzᵢ` in a holomorphic chart, and `d(fg) = f dg + g df`.
- On `ℂ*` the closed form `dz/z` integrates to `2πi` over the
  positively oriented unit circle (Mathlib `circleIntegral.integral_sub_inv_of_mem_ball`), so it is not
  exact on `ℂ*`.
- On `ℂ`, the closed form `dz̄ = d(z̄)` has type `(0,1)`, not `(1,0)`: it is `d` of the smooth
  function `z̄`, but of no holomorphic function, since `df = ∂f` has type `(1,0)` for holomorphic
  `f`. It is closed with `∂̄(dz̄) = 0`, so the holomorphic Poincaré lemma needs its hypothesis that
  the closed form has type `(k+1,0)`; the radial homotopy centred at `0` sends it to the
  primitive `∫₀¹ z̄ dt = z̄`, which is not holomorphic.
- On `ℂ²`, the radial homotopy centred at `0` sends `dz₁∧dz₂` to
  `∫₀¹ t(z₁dz₂ − z₂dz₁) dt = (z₁dz₂ − z₂dz₁)/2`, a primitive of type `(1,0)`; adding `d|z₁|²`
  gives another smooth primitive, also vanishing at `0`, with the `(0,1)`-component `z₁dz̄₁`, so
  the type `(k,0)` of the primitive is a real requirement, implied neither by `dη = α` nor by
  vanishing at the centre.

Prove `holomorphicPoincare`: on a complex manifold `T`, the inclusion of the constant sheaf `ℂ` into
`Ω^•_T` is a quasi-isomorphism. On a coordinate ball every closed holomorphic `p`-form with `p ≥ 1` is
exact on a smaller ball, and the kernel of `d : O → Ω¹` is the sheaf of locally constant functions.
The radial homotopy `K` with `dK + Kd = id − ev₀` proves it, the parameter integral preserving
holomorphy (Deligne 1970, I.2.19 and I.2.23 (ii) with 2.23.2–2.23.3, printed pp. 13–17, where the
homotopy integrates power series term by term). Since a map of complexes of sheaves is a
quasi-isomorphism exactly when it is one on stalks, the theorem is the conjunction of two local
statements, and `Suggested.lean` states the positive-degree one on Tau Ceti's forms. Let `M` be a
complex manifold modelled on a complex normed space `E`; a holomorphic `(k+1)`-form on `M` is a
smooth `ℂ`-valued form `α` of type `(k+1,0)` for the complex structure of `M` with `∂̄α = 0`. If
moreover `dα = 0`, then every `x ∈ M` has an open neighbourhood `U` with a smooth form `η` on `U`
of type `(k,0)`, `∂̄η = 0` and `dη = α|_U`. This local statement needs none of the standing
manifold hypotheses (finite dimension, Hausdorff, second countable). In a chart at `x`, where the
complex structure of `M` is multiplication by `i` because coordinate changes are holomorphic, `α`
becomes a smooth form on an open subset of `E` whose value at each point is complex-linear in
each argument. Take a ball `B` in the chart's target about the image `c` of `x`, which is open and
star-convex about `c`, let `U` be its inverse image, and let `η` be `TauCeti.poincareHomotopy c`
of that form: it is smooth on `B` by `StarConvex.contDiffOn_poincareHomotopy`, and `dη = α` on
`B` by `StarConvex.extDeriv_poincareHomotopy` (the coefficients `ℂ` are complete; `E` need not
be). By `TauCeti.poincareHomotopy_apply`, `η(y)` is the integral over `t ∈ [0,1]` of `tᵏ` times
the value of `α` at `c + t(y − c)` with `y − c` inserted in its first slot. Inserting a vector
keeps complex-linearity in the remaining arguments, and complex-linearity in each argument is the
vanishing of continuous real-linear functionals of the form, which commute with the integral, so
every `η(y)` is complex-linear in each argument and `η` has type `(k,0)`. The bare existence of a
primitive (`StarConvex.exists_contDiffOn_forall_extDeriv_eq`) does not give this: its primitive
is only required to vanish at the centre, which the second `ℂ²` primitive of the Checks above
does without having type `(1,0)`. Finally `∂̄η` is the `(k,1)`-component of `dη = α`, which
vanishes. The degree-zero statement, that a function with zero differential is
locally constant, is Tau Ceti's `TauCeti.mextDeriv_ofFunction_eq_zero_iff`. Through the section
description in the API of `HolomorphicDeRham`, the two local statements are exactness of
`ℂ_T → Ω^•_T` on stalks. *Needs:* `HolomorphicDeRham`; Tau Ceti `TauCeti.SmoothForm`,
`TauCeti.SmoothForm.IsOfType`, `TauCeti.SmoothAlmostComplexStructure.ofComplexManifold`,
`TauCeti.SmoothAlmostComplexStructure.delBar`, `TauCeti.mextDerivₗ`,
`TauCeti.SmoothForm.mpullback`, `TauCeti.mextDeriv_ofFunction_eq_zero_iff` and the real Poincaré
homotopy operator `TauCeti.poincareHomotopy` with `TauCeti.poincareHomotopy_apply`,
`StarConvex.contDiffOn_poincareHomotopy` and `StarConvex.extDeriv_poincareHomotopy`.

**Shared algebraic operators and principal parts — `IsDifferentialOperator`.**
This is the ordinary algebraic foundation, and C5.1 is its single owner. FormalConnectionsOpers
F2.2 consumes from here the order predicate, the relation module spanned by iterated diagonal
differences, the principal-parts quotient, the universal jet, the universal bijection, the
composition maps and localization; it retains symbols, the Atiyah sequence and Lie–Rinehart
PBW on top of them.
It uses no analytification or GAGA, so it precedes the analytic adapter below and
F2.4's connection applications. For arbitrary commutative
`k`, a commutative `k`-algebra `A`, arbitrary `A`-modules `M`, `N` and a `k`-linear map
`D : M → N`, `IsDifferentialOperator k A m D` means order at most `m`: order zero is
`A`-linearity, and order at most `m+1` means every commutator
`commutatorWith k a D = D ∘ (a·) − a·D` has order at most `m`.
Prove additivity in `D` and `a`, the commuting criterion, the order-zero equivalence,
monotonicity, sums at a common order, the composition bound (orders add) and
localization/sheafification on schemes.
This elementary interface has no characteristic, smoothness or projectivity hypothesis.

The principal-parts interface is all-order: with
`I = ker(A ⊗_k A → A)`, use `P^m_A/k(M) = ((A ⊗_k A)/I^(m+1)) ⊗_(A,right) M`,
with the left `A`-action and universal jet `s ↦ 1 ⊗ s`. Prove the bijection between
`A`-linear maps `P^m_A/k(M) → N` and operators of order at most `m`, natural in the
coefficient modules. Supply order-transition quotients and the composition maps
`P^(m+n)(M) → P^m(P^n(M))` carrying the universal jet to the iterated jet.
Prove their unit, associativity and order-transition compatibilities, restriction to opens,
and compatibility with localization and the sheafified universal property on schemes.
Every individual finite-order operator extends uniquely to localized coefficient modules;
an identification of the localized Hom module with all Hom maps after localization requires
finite presentation of `P^m_A/k(M)`. No such finiteness is needed for the order predicate or
its universal factorization. Lie–Rinehart PBW, which assumes projectivity, and its
identification with ordinary differential operators under smoothness and characteristic zero,
are not part of this interface.
(Source: EGA IV₄, §16.7 for the sheaves of principal parts, printed pp. 36–39, and §16.8,
especially (16.8.1)–(16.8.4), Proposition (16.8.8), Proposition (16.8.9) and its composition
map (16.8.9.2), printed pp. 39–44.)
*Needs:* Mathlib modules, tensor products, `KaehlerDifferential.ideal` (the diagonal ideal)
and localization.

**Checks for shared algebraic operators and principal parts.**

- Multiplication by `a ∈ A` has order zero; every commutator of two multiplication maps vanishes.
- On `ℂ[z]`, `[d/dz, z]` is the identity, and `d/dz` has order one but not zero.
- The zero map has order zero and every higher order, including on the zero module; order bounds
  express “at most”, rather than exact order.
- For `A = k[z]`, `P^m_A/k(A) = A[t]/(t^(m+1))`, with jet `f(z) ↦ f(z+t)`;
  the composition map sends `t` to `t₁+t₂`, with `t₁^(m+1)=t₂^(n+1)=0`.
- Over `𝔽_p[z]`, the coefficient of `t^p` in `f(z+t)` is an operator of order `p`
  taking `z^p` to `1`, although the `p`-fold ordinary derivative vanishes. The universal
  factorization requires no division by `p!`. For `p = 2` this operator sends `z²` to `1`
  while `(d/dz)²(z²) = 2 = 0`; for `p = 3` it sends `z³` to `1` and `z⁴` to `4z = z`, while
  `(d/dz)³` is zero on `𝔽₃[z]`.

Define `DifferentialOperatorAnalytification`: for coherent `F`, `G` on `X` of finite type over `ℂ`
and an algebraic differential operator `D` of order at most `m`, compare the analytification
of the supplied algebraic `P^m(F)` with the analytic principal-parts module, constructed
locally from the analytic diagonal ideal. The comparison carries universal jets,
order transitions and composition maps to their analytic counterparts and commutes with
open restriction and pullback of the principal-parts diagrams along scheme maps.
Analytify the `O`-linear universal factorization to obtain the analytic operator
`D^an : F^an → G^an`, independent of the chosen `m`.
Its API: order-zero operators go to the analytification of `O`-linear maps; `(D ∘ E)^an = D^an ∘ E^an`, orders adding; and the analytification of the algebraic exterior derivative is the holomorphic one (Deligne 1970, II.6.6,
printed pp. 100–101, stated there for proper `X`; the construction through principal parts is
local). This analytic adapter and `boundedOperatorHyperGaga` belong here; F2.4's connection
applications use the adapter without the proper comparison theorem.
*Needs:* `IsDifferentialOperator` and its all-order principal parts;
`CoherentAnalytification`; `CoherentAnalyticIdeal` (the diagonal ideal);
`coherentPullbackOperations`.

**Checks.**

- Multiplication by an algebraic function `f`
  analytifies to multiplication by `f^an`.
- `d/dz` on `ℂ[z]` analytifies to the holomorphic
  derivative on `O_ℂ`, with `exp(z) ↦ exp(z)`.
- For `D = d/dz`, `D(z · 1) − z D(1) = 1`, so `D`
  has order exactly `1` and is not `O`-linear; a construction that analytified it as an `O`-linear map
  fails.

Prove `boundedOperatorHyperGaga`: for a proper scheme `X` over `ℂ` and a bounded complex `K` of
coherent `O_X`-modules whose differentials are `ℂ`-linear differential operators, the canonical map
`RΓ(X, K) → RΓ(X^an, K^an)` is a quasi-isomorphism; more generally, for a proper morphism `f : X → S`
and a bounded complex of coherent modules with `f⁻¹O_S`-linear differential operators as
differentials, `(Rf_*K)^an → Rf^an_* K^an` is a quasi-isomorphism (on cohomology sheaves after
analytification of coherent hypercohomology sheaves). Compatible short exact sequences of such
complexes give compatible triangles and connecting maps. Induct on the length of `K` with the
brutal truncation triangles `σ^{≥p+1}K → σ^{≥p}K → K^p[−p] →`, which analytification respects
because the analytified operators are the differentials of `K^an`; the terms are compared by
`properSchemeGagaPushforward`, and the five lemma closes the induction (equivalently, the first pages
of the spectral sequences of the stupid filtration agree and boundedness gives convergence)
(Deligne 1970, II.6.5–6.6 and proof, printed pp. 100–101, for the absolute statement; the relative
statement is proved here by the same induction, with `properSchemeGagaPushforward` for the terms;
Qian, *Ordinarity of local Galois representation arising from Dwork motives*, arXiv:2103.00106,
Proposition 3.6, pp. 18–19, applies it to logarithmic de Rham complexes). *Needs:* `DifferentialOperatorAnalytification`; `HigherImageComparison`;
§C1.9 `properSchemeGagaPushforward`; SchemeAndStackFoundations
§2.1 `Sheaf.higherDirectImage` (higher direct images); Mathlib `DerivedCategory` (its triangulated
structure, for the truncation triangles).

Define `SmallSingularCochains T A` for a topological space `T` and an abelian group `A` (Sella's
construction). A nesting assigns an open set to every finite sequence of points of `T`, the whole
space to the empty sequence and a neighbourhood of `x₁` to `(x₁, …, x_n)` whenever `x₁` lies in the
set assigned to `(x₂, …, x_n)`; the set of a sequence lies in the set of every sequence obtained from
it by a nondecreasing reindexing, in particular of every subsequence. A
singular simplex is small for the nesting when, for every chain of faces `σ₁ ⊂ ⋯ ⊂ σ_m` of it, the
face `σ₁` lies in the set assigned to the images of the barycentres of `σ₁, …, σ_m`. Small
`A`-valued cochains, taken in the directed colimit over refinements of nestings, form a complex of
flasque sheaves on `T` with degree-zero augmentation from the constant sheaf `A`. Use Tau Ceti's singular cochain complex as the
complex of all cochains. On Hausdorff CW representatives consume CharacteristicClasses
C1.2b's locally acyclic singular-cochain sheaf resolution from `cechSingularCWTypeComparison`, with its constant-sheaf
augmentation and small-chain restriction maps. Construct the nesting-small extension to
general semilocally contractible spaces here. On the common CW domain identify the two
augmented resolutions in the derived category by their quasi-isomorphisms from the same
constant sheaf. Prove that the comparison commutes with the maps from ordinary singular
cochains, using common small-chain refinements and the subdivision homotopies. Retain
restriction, coefficient naturality and homotopy coherence; thus the canonical
sheaf–singular map agrees with the supplier's map on that domain. Its Čech-refinement
and CW-type transport theorems remain in CharacteristicClasses C1.2b. Its API: on a semilocally contractible `T`, the degree-zero cocycles are the locally constant `A`-valued functions; on a totally path-disconnected space every function is a cocycle; every restriction map of the cochain sheaves is surjective, so the sheaves are flasque; and for each nesting on an open, the small chains include into all singular chains by a chain homotopy equivalence, built from subdivision and prism homotopies corrected on faces; in the colimit over nestings the map from all singular cochains to the small ones is a quasi-isomorphism (Sella, *Comparison of sheaf cohomology and singular
cohomology*, arXiv:1602.06674v3, the definition of nestings, p. 6, Lemma 0.1, pp. 2–4, and
Steps 1–3, pp. 7–19). *Needs:* CharacteristicClasses C1.2b, `cechSingularCWTypeComparison`'s locally acyclic
singular-cochain sheaf resolution on Hausdorff CW representatives; Tau Ceti `TopCat.singularCochainComplex` and
`TauCeti.smallSingularChainHomotopyEquiv` (the open-cover construction);
TauCetiRoadmap.AlgebraicTopology (Stage 6, cochain products); Mathlib `AlgebraicTopology.singularChainComplexFunctor`.

**Checks.**

- On a point the cohomology of global sections is `A` in degree `0`
  and zero in positive degrees.
- On the empty space every cochain group is zero.
- On the CW circle with coefficients `ℤ`, the shared resolution and the nesting extension
  identify the same degree-one generator evaluated as `1` on the positive loop; restrictions
  to open arcs and coefficient reduction `ℤ → ℤ/n` commute with this identification.
- On Sella's five-point locally contractible non-Hausdorff
  space, the map from singular `1`-cochains to global sections of the sheafification of the presheaf
  of all singular `1`-cochains is not surjective, so an argument through the naive sheafification
  breaks down there, while the nesting construction still has surjective restriction maps (Sella,
  Example 0.3, p. 5).

Prove `nonempty_sheafSingularComparison`: for a space `T` in which every neighbourhood of every point contains a
smaller neighbourhood whose inclusion is null-homotopic (semilocal contractibility, which is Mathlib's
`LocallyContractibleSpace`; manifolds satisfy it through coordinate balls, and C6.0 supplies it
for finite-type complex schemes), and for every abelian group `A`, the canonical map
`Sheaf.H(T, A) → H^q_sing(T, A)` is an isomorphism in every degree, natural in `T` and `A`.
`Suggested.lean` states the existence of an additive isomorphism; the canonical map and its
naturality are specified here. No Hausdorff assumption on `T` and no finiteness assumption on `A`
is made. The small cochains are a
flasque resolution of the constant sheaf (`TauCeti.Topology.subsingleton_H_succ_of_isFlasque` makes
it acyclic), and their global sections are quasi-isomorphic to the singular cochains (Sella, the
Theorem, p. 2, and Lemma 0.1, pp. 2–4; the subdivision construction and proof, pp. 6–19). This is additive;
compatibility with cup products is `multiplicativePeriodInterface`. *Needs:*
`SmallSingularCochains`; Tau Ceti `TauCeti.Topology.subsingleton_H_succ_of_isFlasque`; Mathlib
`Sheaf.H`, `LocallyContractibleSpace`; TauCetiRoadmap.AlgebraicTopology (Stage 6).

Prove `properDeRhamBetti` (Grothendieck): for a smooth proper scheme `X` over `ℂ` and every `q ≥ 0`
there is a canonical `ℂ`-linear isomorphism `H^q_dR(X/ℂ) ≅ H^q_sing(X^an, ℂ)`, natural for morphisms of
smooth proper schemes. It is the composite of `boundedOperatorHyperGaga` for `Ω^•_X` (bounded by
the boundedness assertion of `AlgebraicDeRham`, since `X` is of finite type; its analytification is `Ω^•_{X^an}` by local
coordinates), `holomorphicPoincare` and
`nonempty_sheafSingularComparison`. Projectivity is not assumed (Grothendieck 1966, Theorem 1′ and the remark
on complete schemes, printed p. 96); smoothness is, since the ordinary de Rham complex of a singular
scheme does not compute Betti cohomology in general. *Needs:* `AlgebraicDeRham`; `HolomorphicDeRham`;
`boundedOperatorHyperGaga`; `holomorphicPoincare`; `nonempty_sheafSingularComparison`.

Prove `multiplicativePeriodInterface`: the isomorphism of `properDeRhamBetti` is compatible with
pullback, carries the wedge product to the cup product (through DifferentialGeometry's de Rham theorem
and its multiplicativity, and AlgebraicTopology's cup product), and carries the de Rham trace in top
degree, `∫_{X^an}` with the complex orientation, to the manifold trace. Keep `H^q_sing(X^an, ℤ)`, its
torsion subgroup and its image in `H^q_sing(X^an, ℂ)` distinct: the image of integral cohomology is a
lattice of full rank in the real subspace, and the coefficient-change map `H_ℤ ⊗ ℂ → H_ℂ` is the named
comparison; finite generation of `H_ℤ` uses that compact manifolds are of finite CW type. The period
of the positively oriented loop on `G_m` against `dz/z` is `2πi`, the integral
`circleIntegral.integral_sub_inv_of_mem_ball` (Grothendieck 1966, Theorem 1, printed p. 95, for the
comparison on the affine `G_m`; the product, trace and period compatibilities are assembled here from
the suppliers named below). *Needs:* `properDeRhamBetti`; TauCetiRoadmap.DifferentialGeometry
(Layers 5, 8 and 9); Tau Ceti `TauCeti.deRhamCohomology` and `TauCeti.deRhamCohomology.wedge`;
TauCetiRoadmap.AlgebraicTopology (Stages 6 and 8).

### C5.2 Families, Ehresmann and the Gauss–Manin connection

Use the ordinary connection carrier of CrystallineCohomology CR.1.3, “Modules with integrable
connection and their de Rham complexes”, sheafified for a smooth scheme `X` over a field `k` of characteristic zero and a
coherent `O_X`-module `E`: a `k`-linear sheaf map `∇ : E → Ω¹_X ⊗ E` with
`∇(a s) = da ⊗ s + a ∇s`. It extends uniquely to `∇ : Ω^p ⊗ E → Ω^{p+1} ⊗ E` with the graded Leibniz rule;
its curvature `∇ ∘ ∇ : E → Ω² ⊗ E` is `O_X`-linear, and `∇` is integrable (flat) when the curvature
vanishes, equivalently when `(Ω^• ⊗ E, ∇)` is a complex — the de Rham complex of `(E, ∇)`. Its API: the displayed rule; `∇_E ⊗ 1 + 1 ⊗ ∇_F` on `E ⊗ F`, and the dual connection when `E` is finite locally free; and zero curvature iff the extended `∇` squares to zero; the trivial connection is `(A, d)` (Deligne 1970, I.2.3–2.15, printed pp. 6–11, for holomorphic bundles, and I.2.20.3–2.21, pp. 13–14,
for smooth schemes). On complex manifolds use its analytic sheafification on coherent
holomorphic modules; analytification transports algebraic connections to this carrier.
Its finite locally free specialization is identified with K4's holomorphic bundle connections
by `holomorphicConnectionDictionary` below. For a holomorphic submersion `f : T → S`, use
the same sheafified carrier with
relative holomorphic forms `Ω¹_{T/S}`, the relative exterior derivative and
`f⁻¹O_S`-linearity. On an affine `Spec A`, use the supplier's ordinary `Ω¹_{A/k}` case and
its tensor order `E ⊗ Ω¹`; tensor symmetry identifies this with `Ω¹ ⊗ E` in the
geometric formula. Additivity and the Leibniz rule imply `k`-linearity because `d` kills
base scalars. Extension, curvature, tensor and dual connections are the CR.1.3 operations,
using `DeRham.complex` from DerivedDeRhamCohomology Layer 2. Sheafify by localization
and analytify via `DifferentialOperatorAnalytification`; prove that tensor symmetry and
restriction identify the coefficient complexes and their curvature with those of the shared
carrier. *Needs:* CrystallineCohomology CR.1.3, “Modules with integrable connection and their
de Rham complexes” (the connection carrier with its extension, curvature, tensor, Hom and
base-change operations); `AlgebraicDeRham`; `coherentOperations`; `DifferentialOperatorAnalytification`;
Mathlib `Derivation`, `KaehlerDifferential`.

**Checks.**

- On `O_X` the exterior derivative `d` is an integrable connection.
- On `Spec k` every connection is zero, with zero curvature.
- On `O_{G_m}`, `∇ = d + a dz/z` is integrable for every
  `a ∈ ℂ`, its horizontal sections on `ℂ*` are the branches of `z^{−a}`, and its monodromy along the
  positive loop is `exp(−2πia)`.

**Holomorphic connection carrier comparison — `holomorphicConnectionDictionary`.** On a
finite-dimensional complex manifold `M`, identify the analytic sheafification of CR.1.3's
ordinary connection carrier on finite locally free `O_M`-modules with ComplexKahlerGeometry
K4's holomorphic bundle-connection carrier. Apply `holomorphicBundleDictionary` on each
clopen rank stratum and their common refinements for source and target. In a holomorphic
frame both operators are `s ↦ ds + A s`; the CR.1.3 coefficient-first output is moved to
`Ω¹ ⊗ E` by tensor symmetry. Equality on frames and the gauge law
`A′ = g⁻¹Ag + g⁻¹dg` identify the operators, not just their underlying bundles.
Prove compatibility with curvature, pullback, tensor symmetry, tensor, dual and Hom
connections, and identify the kernels of the connection maps and their inclusions as the
same horizontal sheaves. The morphisms are all horizontal `O_M`-linear maps, including
noninvertible maps between different ranks. The connection comparison also applies to
nonflat connections; flatness is preserved and reflected. The coherent-module extension,
algebraic analytification and relative connection construction remain the sheafifications
above (Deligne 1970, I.2.3–2.15, printed pp. 6–11, and I.2.17–2.19, pp. 12–13).
*Needs:* `holomorphicBundleDictionary`; CrystallineCohomology CR.1.3's ordinary connection
operations; ComplexKahlerGeometry K4's holomorphic connections, gauge formulas and absolute
flat correspondence.

For FormalConnectionsOpers F2.4's smooth curve specialization, the algebraic-to-holomorphic
comparison is the composite of C-1.1's analytification, C0.4's coherent pullback,
C5.1's differential-operator adapter and this dictionary. It uses CR.1.3's shared algebraic
connection operations. Restriction, scheme pullback, curvature and horizontal sections
commute with this composite by the same local frame equations; its monodromy is the
K4 transport specified in `analyticFlatConnectionLocalSystem`. Only these foundational
prefixes enter the curve comparison, independently of proper GAGA.

**Checks.**

- The trivial bundle with `d` gives the same operator and horizontal sheaf under both
  carriers; this includes rank zero and ranks one and two on `ℂ ⊔ ℂ`.
- On the trivial line over `ℂ²`, `d + z dw` has curvature `dz ∧ dw` on both carriers;
  the carrier comparison does not assume integrability.
- Changing a line frame by a nowhere zero holomorphic `g` changes `A` to
  `A + g⁻¹dg` in both carriers, and takes the same horizontal sections to their new coordinates.
- F2.4's left gauge `h` is the frame change `g = h⁻¹`; substituting in the same matrix
  formula gives `A′ = Ad(h)A − (dh)h⁻¹` and the same horizontal sheaf.

Prove `analyticFlatConnectionLocalSystem`: let `f : T → S` be a holomorphic submersion of
complex manifolds and `(E, ∇)` a finite locally free holomorphic module with integrable relative
connection on the shared carrier above. Its horizontal sheaf `V = ker ∇` is an `f⁻¹O_S`-module
locally isomorphic, on a product chart, to the inverse image of a finite locally free module on
an open of `S`, with the same local rank as `E`. The canonical evaluation map
`O_T ⊗_{f⁻¹O_S} V → E`, `a ⊗ v ↦ av`, is an isomorphism carrying the connection
`d_{T/S} ⊗ 1` to `∇`. Conversely, for an `f⁻¹O_S`-module `V` locally of this form,
the unit `V → (O_T ⊗_{f⁻¹O_S} V)^{d_{T/S}⊗1}` is an isomorphism. These maps give
quasi-inverse functors between such relative local systems and finite locally free holomorphic
modules with integrable relative connection; prove naturality for horizontal morphisms,
compatibility with tensor products and duals, and pullback along diagrams of holomorphic
submersions with extension of base scalars. For `S` a point this is the equivalence of
categories with finite-dimensional complex local systems, preserving the locally constant
rank function of C0.3. Under `holomorphicConnectionDictionary`, its core is K4's absolute
groupoid equivalence: tensor symmetry identifies `O_M ⊗_ℂ V` with K4's `V ⊗_ℂ O_M`,
`d ⊗ 1` with `1 ⊗ d` followed by the forms-first symmetry, the unit `v ↦ 1 ⊗ v`
with `v ↦ v ⊗ 1`, and evaluation with K4's `v ⊗ a ↦ av`. The stalk comparison sends
a horizontal germ to its value, and horizontal transport is K4's source-to-target transport
`T_γ`; in a frame `e` its monodromy is `e⁻¹T_γe`. Prove these map identities. Over a point,
the full category equivalence, with all horizontal morphisms, rank zero, the empty base and
unbounded ranks across components, is K4.ComponentwiseFiniteRankAssembly's flat holomorphic
equivalence; prove that the specialization of the relative functors agrees with it under these
identifications. The relative construction adds the holomorphic parameters.

Construct the local horizontal frames with holomorphic parameters: for a holomorphic matrix
`A(z,t)` and holomorphic initial matrix `G₀(t)`, solve `∂G/∂z = −A(z,t)G`,
`G(0,t) = G₀(t)`, uniquely on a smaller product polydisc; with invertible initial matrix the
solution is invertible after shrinking. Starting with the identity on the zero section, extend
a frame successively in the fibre variables, using the preceding frame as initial value at each
step. Integrability and uniqueness make each extension horizontal in the preceding variables. The frames identify evaluation with
multiplication in a free module; horizontal morphisms have coefficients pulled back from the base,
which proves the functorial assertions (Deligne 1970, I.2.22–2.23(iii) and proof, printed
pp. 14–19, especially the Cauchy problem with parameters and induction on pp. 17–18).
*Needs:* `holomorphicConnectionDictionary`; `HolomorphicDeRham`; ComplexKahlerGeometry K4's
absolute flat correspondence, K4.ComponentwiseFiniteRankAssembly and sheaf/stalk/monodromy comparison; CrystallineCohomology CR.1.3's
shared connection operations and their holomorphic/relative sheafification above.

**Checks.**

- Rank zero gives the zero horizontal sheaf and the zero evaluation isomorphism; for
  `(O_T^r, d_{T/S})` the horizontal sheaf is `(f⁻¹O_S)^r` and evaluation is the usual free-module
  isomorphism.
- On a disc, `d + dz` has the nowhere vanishing horizontal frame `exp(−z)`.
  The scalar radial operator gives `K(∇1) = K(dz) = z`, whereas `(id − ev₀)(1) = 0`;
  the coefficient contraction is obtained by conjugating through the horizontal frame.
- For `T = D_z × D_t → D_t`, `d_z + t dz` has frame `exp(−tz)`, holomorphic in both variables,
  normalized to one at `z = 0`; its horizontal sheaf is the inverse image of `O_{D_t}`.
- Gluing local frames `z^{−a}` for `d + a dz/z` on `ℂ*` gives monodromy
  `exp(−2πia) = localMonodromy a` along the positive loop, matching K4's transport and C5.6.
- Over a point base, the horizontal projection `(O_M²,d) → (O_M,d)`, `(s₁,s₂) ↦ s₁`,
  induces the constant local-system projection `ℂ² → ℂ`. Evaluation and the units commute
  with this noninvertible morphism under the K4 carrier comparison.

Prove `relativePoincare`: for a holomorphic submersion `f : T → S` of complex manifolds, the relative
holomorphic de Rham complex `Ω^•_{T/S}` (with `f⁻¹O_S`-linear differential) is a resolution of
`f⁻¹O_S`; with coefficients in a finite locally free holomorphic module with integrable relative
connection it resolves its horizontal sheaf `V`. The scalar degree-zero kernel is `f⁻¹O_S`.
Apply the radial homotopy in the fibre coordinates of a local product chart for scalar forms;
the parameter integral keeps holomorphic dependence on the base. For coefficients, first use
`analyticFlatConnectionLocalSystem` to identify `(E, ∇)` with
`(O_T ⊗_{f⁻¹O_S} V, d_{T/S} ⊗ 1)` and transport the scalar contraction through its evaluation
isomorphism (Deligne 1970, I.2.23(ii)–(iii) and proof, printed pp. 15–19).
*Needs:* `HolomorphicDeRham`; `holomorphicPoincare`; `analyticFlatConnectionLocalSystem`.

Prove `ehresmannFibration`, the holomorphic application of Ehresmann's fibration theorem.
The smooth form is SmoothBundlesConnections B1.5 and is consumed, not restated: a proper
surjective smooth submersion `f : T → S` of finite-dimensional Hausdorff second-countable
real smooth manifolds without boundary is, on each connected component of `S`, a locally
trivial smooth fibre bundle with model fibre `f⁻¹(s)` for one chosen point `s` of that
component, with product charts `f⁻¹(V) ≃ V × f⁻¹(s)` over coordinate balls `V` whose first
projection is `f`, smooth in both directions, with fibrewise diffeomorphisms between the
fibres of one component, with pullback and restriction of the Ehresmann connection and its
horizontal–vertical splitting, and with the regular fibres carrying B1.0's submanifold
structure (tom Dieck, *Differential Manifolds*, January 2009, Theorems 2.2.1 and 2.2.3 and
Corollary 2.2.4, pp. 52–53, for the statement consumed).

Holomorphic application: for a proper surjective holomorphic submersion `f : T → S` of
finite-dimensional Hausdorff second-countable complex manifolds without boundary, use
ComplexManifolds Milestone 1's restriction-of-scalars structures and functorial
map/derivative comparison to prove `Manifold.IsSubmersion I J ∞ f` for the underlying real
models, which are manifolds of B1.5's kind; the native continuous map has the same properness
and surjectivity, so B1.5 applies and gives, componentwise on `S`, a smooth `FiberBundle`
atlas of `Trivialization` charts. Compare the total-space identification with the original
`T`; both chart maps are smooth for the underlying real models. For a proper smooth
surjective morphism of smooth separated finite-type complex schemes, prove these hypotheses
for its analytification using §C-1.1's properness and local analytic submersion comparisons.

For a holomorphic base map `g : S′ → S` between these manifolds, identify the native
pullback bundle with `T ×_S S′ → S′` on its submersion fibre-product manifold. Pull back
each chart along `g` with Mathlib's `Bundle.Trivialization.pullback`, retaining the projection
square and fibre map; prove the identity and composition comparisons. The trivializations
after base change are the pullbacks of the chosen ones, not chosen independently: the
pulled-back charts are the pullbacks of B1.5's charts, with the identity and composition
comparisons. This theorem supplies `relativeBettiLocalSystem` (Deligne 1970, I.2.24–2.25,
p. 19).
*Needs:* SmoothBundlesConnections B1.5 (the proper-submersion trivialization, its
componentwise model fibre, product charts; pullback and restriction of the connection);
ComplexManifolds Milestone 1's realification and atlas-transport maps; §C-1.1; Mathlib
`Manifold.IsSubmersion`, `FiberBundle`, `Trivialization`, `Bundle.Trivialization.pullback`.

**Checks.**

- `P¹ × S → S` uses the product smooth chart, and its pullback to `S′` is the same product
  chart with the base coordinate changed by `g`.
- Over two disjoint base components, the families with fibres `P¹` and an elliptic curve have
  componentwise bundle models; both fibres have complex dimension one, but they are not
  diffeomorphic, so no single fixed fibre is asserted for both components.
- For `z ↦ zⁿ` on `ℂ*`, `n ≥ 1`, the proper holomorphic submersion has `n`-point fibres;
  its smooth trivializations and those of its pullback give the same fibre permutations.
- For the map `z ↦ iz` on `ℂ`, the underlying real derivative is the matrix
  `[[0,−1],[1,0]]`; realification, composition and restriction give the supplier's same map.

Prove `relativeBettiLocalSystem`: for a proper smooth holomorphic map `f : T → S` of complex manifolds
(proper surjective submersion) and an abelian group `A`, `R^q f_* A` is a locally constant sheaf with
stalk `H^q_sing(f⁻¹(s), A)` at `s`; for `A = ℂ` (or `ℚ`) it has finite rank, and for `A = ℤ` finitely
generated stalks. Local triviality comes from `ehresmannFibration`; on a trivialized `V × F` with `V`
contractible, `R^q f_*A|_V` is the constant sheaf `H^q(F, A)` by `nonempty_sheafSingularComparison` and homotopy
invariance; finiteness uses that the compact fibre has finite CW type (Deligne 1970, I.2.24–2.25,
printed p. 19, for the stalks of `R^q f_*`; tom Dieck, Corollary 2.2.4, p. 53). *Needs:* `ehresmannFibration`;
`nonempty_sheafSingularComparison`; TauCetiRoadmap.AlgebraicTopology (Stage 8, finite CW type).

Prove `coherentFlatConnection_locallyFree`: a coherent module with an integrable ordinary
connection on a smooth scheme over a characteristic-zero field is finite locally free.
Over `ℂ`, first establish the horizontal-frame equivalence on arbitrary coherent analytic
coefficients: locally the module is the structure sheaf tensored with a finite-dimensional
horizontal vector space (Deligne 1970, I.2.22–2.23(iii), pp. 14–19, with the coherent-presentation
argument in the proof). This argument does not assume freeness or use the finite locally free equivalence
`analyticFlatConnectionLocalSystem`. Analytify the coherent
algebraic module and connection, then descend freeness along C0's faithfully flat analytic stalk
maps, using `Module.Flat.of_flat_tensorProduct` and `Module.free_of_flat_of_isLocalRing`.
Over any characteristic-zero field, work on affine charts and descend the smooth algebra,
finite presentation, connection and integrability to a finitely generated subfield of `k` over `ℚ`;
embed that subfield in `ℂ`, apply the complex case, and use faithful scalar extension and pullback
to `k`. Include this descent of finite connection data in the target; smoothness descends
with the finite presentation. Sheafify the CR.1.3 connection carrier on coherent coefficients before
constructing
`GaussManin`; apply this freeness theorem only after constructing its integrable connection.
*Needs:* CrystallineCohomology CR.1.3, “Modules with integrable connection and their de Rham complexes”; `CoherentAnalytification`;
`coherentPullbackOperations`; `completedAnalyticStalkComparison` (flatness); Mathlib
`Module.Flat.of_flat_tensorProduct`, `Module.free_of_flat_of_isLocalRing`;
SchemeAndStackFoundations §0.9 (spreading out to a finitely generated subfield), SchemeAndStackFoundations
§0.11 (descent along field extensions); Mathlib localization and affine gluing.

**Checks.**

- The zero module with its zero connection is locally free of rank zero.
- `(O_X^r,d)` is locally free of rank `r`, including disconnected rank strata.
- On `A¹` in characteristic zero, `O/(t)` cannot carry a connection: applying Leibniz to
  `t·1 = 0` would give `dt ⊗ 1 = 0`. In characteristic `p`, `O/(t^p)` does carry the induced
  integrable connection and is not locally free, so the characteristic hypothesis is necessary.

Define `GaussManin f` for a smooth proper morphism `f : X → S` of smooth schemes over a field `k` of
characteristic zero: filter the absolute de Rham complex `Ω^•_{X/k}` by the subcomplexes generated by
`p` forms pulled back from `S`; smoothness makes the graded pieces `f^*Ω^p_S ⊗ Ω^•_{X/S}[−p]`. The
connecting map of the two-step quotient is
`∇ : H^q_dR(X/S) → Ω¹_S ⊗ H^q_dR(X/S)` (with `H^q_dR(X/S) = R^q f_*Ω^•_{X/S}`, coherent because `f` is proper, then finite locally free by
`coherentFlatConnection_locallyFree` after constructing the integrable connection below). It
is a connection, and it is integrable: the first page of the spectral sequence of the filtration is
`Ω^p_S ⊗ H^q_dR(X/S)` with differential the extension of `∇`, and its square is zero. Its API: the connecting-map definition; zero curvature; and over `ℂ`, the analytic horizontal sections of `(H^q_dR(X/S)^an, ∇^an)` form the local system `R^q f^an_* ℂ` (Katz–Oda, *On the differentiation of
de Rham cohomology classes with respect to parameters*, J. Math. Kyoto Univ. 8 (1968), §1,
pp. 199–201, §2, Theorem 1 and proof, pp. 201–204, and §3, sequence (13), pp. 204–205, for the
filtration construction and integrability; Deligne 1970, II.7.7, printed p. 117, for
`horizontalComparison`, and II.7.8, pp. 117–118). *Needs:* `AlgebraicDeRham`; CrystallineCohomology CR.1.3's ordinary connection carrier; `coherentFlatConnection_locallyFree`;
`relativePoincare`; `analyticFlatConnectionLocalSystem`; `relativeBettiLocalSystem`;
`boundedOperatorHyperGaga`; SchemeAndStackFoundations §2.1 `Sheaf.higherDirectImage`, SchemeAndStackFoundations §2.6 (quasi-coherent and coherent higher direct images).

**Checks.**

- For `X = F × S`, `H^q_dR(X/S) = H^q_dR(F) ⊗ O_S` and `∇` differentiates
  only the `O_S`-coefficients.
- For a family with geometrically connected fibres, `H⁰_dR(X/S) = O_S` with
  `∇ = d`.
- `∇(a v) = da ⊗ v + a ∇v`; an `O_S`-linear map fails this already for
  `a = t` on `S = A¹`.

Prove `relativeDeRhamBetti`: for a smooth proper morphism `f : X → S` of smooth schemes over `ℂ`, the
canonical map `(R^q f_*Ω^•_{X/S})^an → R^q f^an_* ℂ ⊗_ℂ O_{S^an}` is an isomorphism of locally free
holomorphic modules carrying `∇^an` to the connection `1 ⊗ d`, followed by tensor symmetry
into `Ω¹_{S^an} ⊗ (R^q f^an_* ℂ ⊗_ℂ O_{S^an})`: on a locally constant section `v`,
`v ⊗ a ↦ da ⊗ (v ⊗ 1)`. Its horizontal sections are
`R^q f^an_* ℂ`, compatible with base change and with the fibrewise `properDeRhamBetti`. No projectivity
is assumed. Compare the relative operator complexes by `boundedOperatorHyperGaga` over each
quasi-compact open `V ⊆ S`, over which `Ω^•_{X/S}` is bounded (`f` is quasi-compact and `Ω¹_{X/S}` is
finite locally free, so its rank on `f⁻¹(V)` is bounded), resolve
`f^{an,−1}O_{S^an}` by `relativePoincare`, and use `relativeBettiLocalSystem` with the projection
formula; identify the horizontal sheaf and its evaluation map by
`analyticFlatConnectionLocalSystem` (Deligne 1970, I.2.27–2.29, printed pp. 19–21, and II.7.7, p. 117; Deligne, *Théorème de
Lefschetz et critères de dégénérescence de suites spectrales*, Publ. Math. IHÉS 35 (1968), Theorem 5.5,
printed pp. 123–125, for local freeness). *Needs:* `GaussManin`;
`relativePoincare`; `analyticFlatConnectionLocalSystem`; `relativeBettiLocalSystem`;
`boundedOperatorHyperGaga`.

**Checks for `relativeDeRhamBetti`.**

- For the identity family on `A¹_ℂ` in degree zero, the section `1 ⊗ t` has derivative
  `dt ⊗ (1 ⊗ 1)`, with the derivative acting on the holomorphic-function factor.
- For `F × S → S`, a locally constant Betti class `v` gives the horizontal section
  `v ⊗ 1`; the connection sends `v ⊗ a` to `da ⊗ (v ⊗ 1)`.
- On a point base the connection is zero and the comparison is `properDeRhamBetti`;
  tensor symmetry identifies its unit and evaluation with K4's absolute correspondence.

**Artin-base relative comparison — `artinDeRhamBetti`.** Let `A` be a finite-dimensional
commutative local `ℂ`-algebra with maximal ideal `m` and specified residue identification `A/m ≅ ℂ`,
and let `f : X → Spec A` be smooth and proper, with special fibre `X₀`. Sheafify the shared
`DeRham.complex A B` on affine opens of `X` to form `Ω^•_{X/A}`; analytify its terms and relative
operators to obtain `Ω^•_{X^an/(Spec A)^an}` on the nilpotent-retaining analytic ringed space.
Its underlying topological space is `X₀^an`, whereas its structure sheaf and relative forms retain
`A`. Prove that the canonical augmentation from the constant sheaf `A` is a quasi-isomorphism,
and that it gives canonical `A`-linear isomorphisms, natural for morphisms over `A` and compatible
with extension of these Artin coefficient algebras,

```text
A_const → Ω^•_{X^an/(Spec A)^an},
H^n_dR(X/A) ≅ H^n_sing(X₀^an, A) ≅ H^n_sing(X₀^an, ℂ) ⊗_ℂ A.
```

In particular `H^n_dR(X/A)` is free of rank `dim_ℂ H^n_sing(X₀^an, ℂ)` and
`length_A H^n_dR(X/A) = length_A(A) · dim_ℂ H^n_sing(X₀^an, ℂ)`.
No freeness or base-change hypothesis on the individual Hodge cohomology modules is used.
Smoothness makes the relative forms flat over `A`: analytified étale coordinates identify them
locally with `A ⊗_ℂ Ω^•` on a polydisc. For the finite `m`-adic filtration,
`gr_m^i Ω^•_{X^an/(Spec A)^an} ≅ (m^i/m^{i+1}) ⊗_ℂ Ω^•_{X₀^an/ℂ}`.
The associated graded augmentation is a quasi-isomorphism by `holomorphicPoincare`; induction
through this finite filtration proves the augmentation over `A`. Apply
`boundedOperatorHyperGaga` to the bounded relative complex (properness bounds the relative
dimension), then `nonempty_sheafSingularComparison` with coefficients in the additive group of `A`.
Finite-dimensional coefficient extension gives the final tensor isomorphism and the length
formula (Deligne 1968, Lemma (5.5.3) and equation (5.5.4), printed p. 124).
*Needs:* DerivedDeRhamCohomology §§2.12 and 2.19 (`DeRham.complex`, `DeRham.complexMap`);
§§C-1.1–C-1.2 and C1.9 (`ComplexAnalyticSpace`,
`complexSchemeAnalytification`, its nilpotent and étale comparisons, `properSchemeGagaPushforward`);
`DifferentialOperatorAnalytification`; `boundedOperatorHyperGaga`; `holomorphicPoincare`;
`nonempty_sheafSingularComparison`; AlgebraicTopology Stage 8 (finite CW type of the compact special fibre);
Mathlib `Module.length`.

**Checks.**

- For `A = ℂ`, the maps recover `holomorphicPoincare` and `properDeRhamBetti`.
- For `A = ℂ[ε]/(ε²)` and `X = P¹_A`, degrees zero and two are each free rank-one `A`-modules
  of length two, and degree one is zero. Reduction sends these modules to the corresponding
  one-dimensional `ℂ`-cohomology; discarding `ε` before comparison loses their length.
- For `X = Spec A` over itself, the relative complex is `A` in degree zero and zero otherwise;
  its augmentation is the identity. For any local coefficient map `A → B` of the stated type,
  this comparison becomes the identity on `B` after tensoring with `B`.

### Examples (C5.1–C5.2)

- `H¹_dR(G_m)` is one-dimensional, spanned by `dz/z`; its period on the positive loop is `2πi`, so the
  rational Betti lattice is `ℚ · (2πi)⁻¹[dz/z]` under the comparison.
- For the product of a compact Riemann surface of genus `g` with a smooth base, `R¹f_*ℤ` has stalks
  `ℤ^{2g}` and trivial monodromy; `R¹f_*ℂ` has rank `2g` (a complex dimension, not a generation count).
- For a constant elliptic family `E × S → S`, a fixed fibre class times a holomorphic coefficient is
  carried to the corresponding Betti class times that coefficient, and `∇` differentiates the
  coefficient.
- A singular proper scheme (the nodal cubic) is not assigned the ordinary de Rham comparison.

### C5.3 Geometric Hodge theory

Use ComplexKahlerGeometry K5a–K5b.1's bundle distributions, Sobolev spaces,
local estimates, compact harmonic projections and Green operators on their native
geometric L² carriers. Prove `compactEllipticHodge` as the extension of K5a's nonnegative
compact spectral package to a formally self-adjoint second-order operator `P` with
principal symbol `|ξ|² id` on a Hermitian bundle over a compact boundaryless manifold.
The Hodge Laplacian is its supplied nonnegative instance. In these same Sobolev norms:
(1) there are operator-dependent `c > 0`, `λ ≥ 0` with
`c ‖u‖²_{H¹} ≤ Re h(Pu,u) + λ ‖u‖²_{L²}`;
(2) `u ∈ L²` and weak `Pu ∈ Hˢ`, integer `s ≥ 0`, imply `u ∈ H^{s+2}` with
`‖u‖_{H^{s+2}} ≤ C_s(‖Pu‖_{Hˢ} + ‖u‖_{L²})`;
(3) `H^{s+1} → Hˢ` is compact; and
(4) `ker P` is finite-dimensional and smooth, and `P` is invertible on its smooth
orthogonal complement, with inverse bounded from `Hˢ` to `H^{s+2}` there.
Use K5a's local estimates and compactness directly for (1)–(3). For (4), choose `λ`
large enough that `Q = P + λ id` is nonnegative and apply its supplied compact spectral
theorem. Recover `ker P` as Q's `λ`-eigenspace, not Q's zero eigenspace; invert the
spectral values `μ−λ` off that eigenspace. Thus the kernel and inverse are those of P.
For the Hodge Laplacian the shifted energy estimate allows `λ = 1` after adjusting c
(Demailly, VI.1.5–1.8 and VI.2.1–2.4, pp. 288–290). The Sobolev spaces, adjoints and
compact Hodge operators themselves are the supplier's constructions.
*Needs:* ComplexKahlerGeometry K5a's local estimates and nonnegative compact spectral
package, K5b.1 for Dolbeault applications; C1.2's normalization comparisons.

**Checks.**

- For the nonnegative Hodge Laplacian on the standard circle, integration by parts gives
  `⟨Pu,u⟩ = ‖u'‖²_{L²}` and the usual `H¹` norm satisfies (1) with `c = λ = 1`.
- For `P = −d²/dθ² − 2 id` on the trivial line bundle over the standard circle and `u = 1`,
  `Re ⟨Pu,u⟩ + ‖u‖²_{L²} = −‖u‖²_{L²}`. The coefficient-one estimate fails, while
  `λ = 3`, `c = 1` gives (1) for every smooth section with the usual `H¹` norm.
- For `P = −d²/dθ² − id`, `ker P` is spanned by the modes `e^{iθ}`, `e^{-iθ}`.
  The shift `λ = 2` makes (1) coercive but gives `ker(P + 2 id) = 0`; the inverse in (4)
  still excludes the original two modes.

Use K5a's supplied harmonic projection `H` and Green map `G`, with
`ΔG = GΔ = id−H`, their commutation with `d,δ`, and the de Rham harmonic-representative
isomorphism. Use K5b.1's Dolbeault harmonic isomorphism and K6.1's `∂∂̄` lemma on compact
Kähler manifolds. The latter requires d-closed pure-type forms and says that d-, ∂-,
∂̄- and `∂∂̄`-exactness agree, with negative bidegrees interpreted as zero
(Demailly, VI.3.15–3.17, pp. 294–295, and VI.8.6, p. 311).
*Needs:* ComplexKahlerGeometry K5a, K5b.1, K6.0–K6.1.

**Checks for the supplied harmonic maps.**

- On a point, `H₀ = id` and `G₀ = 0`; a closed degree-zero exact form is zero.
- On the unit circle harmonic functions are constants and harmonic one-forms are the
  span of `dθ`, agreeing with the supplied de Rham comparison.
- On `P¹`, harmonic one-forms vanish and the Fubini–Study form has positive integral,
  hence is neither d-exact nor `∂∂̄`-exact.

Prove `kaehlerHodgeDecomposition` as compatibility of ComplexKahlerGeometry K6.1's
supplied compact Kähler decomposition with C0's coherent modules and C5.1's integration
comparison. For a compact Kähler manifold `T`, the supplied summands `ℋ^{p,q}` identify
with `H^q(T,Ω^p_T)` through `localDolbeault` and K5b.1's harmonic maps. Show that their
sum in degree `n` identifies the supplied Hodge filtration with the image of the
hypercohomology of `Ω_T^{≥p}`. The induced rational cohomology map uses C5.1's canonical
singular integration, including products and conjugation. Hence the
`TauCeti.Hodge.HodgeStructureOn` and `TauCeti.Hodge.Conjugation` transported through
this comparison agree with K6.1's structure; they are not independently chosen Hodge
structures. The comparison follows from the augmentation maps of the supplied
Dolbeault double complex, its type-preserving harmonic projections and the supplied
`∂∂̄` lemma (Demailly, VI.8.1–8.6, pp. 310–311). On a general compact complex manifold,
`E₁`-degeneration alone does not imply Hodge symmetry or harmonic type splitting
(Demailly, VI.11.3 and VI.12.5, pp. 322–326).
*Needs:* ComplexKahlerGeometry K5b.1 and K6.1; `localDolbeault`;
`HolomorphicDeRham`; `nonempty_sheafSingularComparison`; C5.1's integration comparison;
Tau Ceti `TauCeti.Hodge.HodgeStructureOn`, `TauCeti.Hodge.Conjugation`.

**Checks for the geometric Hodge compatibility.**

- On a point the only piece is `(0,0)`, and the integration and coherent comparison
  both send the unit to the unit.
- On `P¹`, the Fubini–Study class lies in type `(1,1)` and integrates to one with
  the Chern normalization fixed in the conventions; no rescaling is inserted into the comparison map.
- On an elliptic curve the holomorphic one-form gives the `(1,0)` piece and its
  conjugate the `(0,1)` piece under the same de Rham–Betti map.

Prove `properPureHodge`: for a smooth proper scheme `X` over `ℂ`, projective or not, `H^n_sing(X^an, ℚ)`
carries a pure Hodge structure of weight `n` whose Hodge filtration is, under `properDeRhamBetti`, the
filtration of `H^n_dR(X/ℂ)` by form degree (the image of the hypercohomology of `Ω^{≥p}_X`). A
nonprojective `X^an` need not be Kähler, so the structure is transported: Chow's lemma and resolution of
singularities in characteristic zero give a smooth projective `Y` with a birational proper `π : Y → X`;
`π^*` is injective on cohomology with a retraction given by the trace (Poincaré duality on Betti
cohomology). On Hodge cohomology specialize SchemeAndStackFoundations §§2.19–2.20's coherent
duality and smooth dualizing modules to construct the derived trace and its induced maps
`Tr_π : H^q(Y, Ω_Y^p) → H^q(X, Ω_X^p)` with `Tr_π ∘ π^* = id`, by transposing pullback under
Serre duality. The derived composite induces an endomorphism of the locally free sheaf `Ω_X^p`
which is the identity on a dense open, hence everywhere (Deligne 1968, (4.2) and Proposition 4.3,
printed p. 120). Pullback is compatible with the algebraic filtrations, and the Kähler
Hodge structure of `Y^an` restricts (Deligne 1968, Proposition 5.3, printed pp. 121–123). The completed HodgeStructures roadmap
supplies only the linear algebra; no geometric theorem is attributed to it. *Needs:*
`kaehlerHodgeDecomposition`; `properDeRhamBetti`; `multiplicativePeriodInterface` (trace);
AlgebraicModuliForArithmeticGeometry Layer 2 (`devissageViaChow`);
ResolutionOfSingularitiesCharacteristicZero §§5.2, 5.5 and 6.2 (embedded and local-isomorphism resolution, SNC compactification);
SchemeAndStackFoundations §§2.19–2.20 (coherent duality, trace and Serre duality), §4.12
(Chow's lemma); Tau Ceti `TauCeti.Hodge.HodgeStructureOn`.

Prove `relativeHodgeBundles` (Deligne): let `f : X → S` be smooth and proper with `S` an arbitrary
scheme over `ℚ` (no Noetherian hypothesis; `f` is of finite presentation); `S` may be nonreduced. Then each `R^q f_*Ω^p_{X/S}` is finite
locally free and its formation commutes with arbitrary base change `S' → S`; the relative
Hodge-to-de Rham spectral sequence `E₁^{p,q} = R^q f_*Ω^p_{X/S} ⇒ R^{p+q} f_*Ω^•_{X/S}` degenerates at
`E₁`, and each step of the Hodge filtration of `H^n_dR(X/S)` is a locally direct summand compatible with
base change. If a finite group whose order is invertible on `S` acts on `X` over `S`, each isotypic
summand cut out by a character idempotent with values in `Γ(S, O_S)` is again finite locally free and inherits the filtration and the comparison.
Reduce by Noetherian approximation to `S` of finite type over `ℚ`, then by completion and formal functions
to Artin local thickenings of points. Choose a coefficient field in the equicharacteristic Artin
ring, descend the finite data to a finitely generated characteristic-zero subfield and embed that
subfield into `ℂ`; faithful field extension reduces to the Artin `ℂ`-algebras of `artinDeRhamBetti`.
That comparison supplies the total de Rham length. The bounds
`length_A H^q(X, Ω^p_{X/A}) ≤ length_A(A) · dim_ℂ H^q(X₀, Ω^p_{X₀/ℂ})`, with equality forcing
freeness, together with the spectral-sequence length inequality and `properPureHodge` on `X₀`,
force equality in every bound, degeneration and freeness. Coherent base change and formal
functions then give local freeness and arbitrary base change on `S`; idempotents of the group
algebra cut out direct summands (Deligne 1968, Theorem 5.5 and proof, printed pp. 123–125; the
character summands are the argument just given, and Qian, *Potential automorphy for `GL_n`*, Lemma
3.10(2), printed p. 1266, applies them to the Dwork family). *Needs:* `properPureHodge`;
`artinDeRhamBetti`; TauCetiRoadmap.JacobianChallenge (Layer C, cohomology and base change,
formal functions); SchemeAndStackFoundations §0.9 (Noetherian approximation);
Mathlib `SheafOfModules.IsLocallyFree`.

### C5.4 Integration over analytic cycles and the Chern normalisation

**Test forms and current calculus — `CurrentCalculus`.** On the same smooth complex manifolds
`M` as the forms API, finite-dimensional Hausdorff and second countable, of complex dimension
`n`, use ComplexKahlerGeometry K5a's `BundleTest` and `BundleDistribution` on the complexified
real exterior bundle `E_k = (Λ^k T* M) ⊗_ℝ ℂ`, for `0 ≤ k ≤ 2n`. Scalar-extend K5a's
real density line to `ℂ`. The complex orientation identifies complex top forms with complex
densities, and the bilinear wedge pairing gives the smooth bundle isomorphism
`Λ^{2n−k} T* M ⊗_ℝ ℂ ≅ E_k* ⊗ DensityBundle M`, sending `η` to
`(α ↦ density(α ∧ η))`. No conjugation or Hermitian metric enters this pairing.
Prove it induces a continuous `ℂ`-linear equivalence between complementary-degree compactly
supported test forms and K5a's `BundleTest(E_k* ⊗ DensityBundle M)`, preserving support and
the fixed-compact derivative seminorm topologies. Transport K5a's inductive-limit topology
through this equivalence. A degree-`k` current is the continuous `ℂ`-linear dual of these
test forms, with compact-convergence topology; the induced dual equivalence identifies it
with `BundleDistribution(E_k)`. Weak convergence means convergence on each test form.

Use K5a's chart, restriction, test extension by zero and partition-of-unity gluing maps;
prove the two equivalences intertwine them. Use its real/complex scalar comparison on
exterior bundles: in real charts the current coefficients are Mathlib
`Distribution Ω ℂ ⊤`, acting on real-valued `TestFunction Ω ℝ ⊤`. The inverse comparison
extends a coefficient functional `U` by `U_ℂ(φ + iψ) = U(φ) + iU(ψ)` for real tests
`φ, ψ`. Identify this comparison with the one induced by the wedge pairing, as a
continuous linear equivalence, not a definitional equality of the test carriers.

Pin degree `k` versus dimension `2n − k`, and bidegree `(a,b)` versus bidimension `(n−a,n−b)`;
a current of bidegree `(a,b)` acts on test forms of type `(n−a,n−b)`. Transport K5a's
distributional differential-operator action on `E_k` through the wedge/density equivalence
and prove that the exterior derivative has the current sign
`(dT)(η) = (−1)^{k+1} T(dη)`, with the same duality sign for `∂T` and `∂̄T`, the type components
of `dT`. Prove `d² = ∂² = ∂̄² = 0` and `∂∂̄ + ∂̄∂ = 0`, continuity and compatibility with
restriction and weak limits. Embed locally integrable forms by `T_α(η) = ∫_M α ∧ η`, injectively
up to almost-everywhere equality; for smooth forms `dT_α = T_{dα}`, also for `∂` and `∂̄`.
For a smooth form `β`, set `(T ∧ β)(η) = T(β ∧ η)`; prove graded commutation with left wedge,
the graded Leibniz laws and `supp(T ∧ β) ⊆ supp T ∩ supp β`. Construct the integration current
of a closed smooth oriented submanifold by the existing manifold integral, with its Stokes
identity `d[Z] = (−1)^{2n−dim_ℝ Z+1}[∂Z]` when `Z` has smooth boundary. This supplies the
integration-by-parts pairing used by the cycle and Poincaré–Lelong targets.

For every `0 ≤ p ≤ n`, strongly positive `(p,p)`-forms are sums with nonnegative coefficients
of `iα₁ ∧ ᾱ₁ ∧ ⋯ ∧ iα_p ∧ ᾱ_p`, where the `α_j` have type `(1,0)`;
positive forms pair nonnegatively with complementary
strongly positive forms. A positive current of bidimension `(p,p)` acts nonnegatively on
strongly positive test forms; a strongly positive current acts nonnegatively on positive test
forms. Keep these cones distinct in intermediate degrees and prove compatibility with smooth
forms, restriction and weak limits. Prove that positive currents have order zero, hence
locally finite complex Radon-measure coefficients in charts. For a Hermitian metric with
fundamental form `ω = (i/2)Σ h_jk dz_j ∧ dz̄_k`, define its trace mass measure by
`T ∧ ω^p/p!`. On compact sets this controls the total variations of all coefficient measures,
and two such metrics give comparable mass measures. Thus finiteness near a deleted closed set
is independent of the metric. For an order-zero current on `M ∖ E` with coefficient variations
finite near `E`, extend those measures by zero to construct a coordinate-independent current
on `M`, assigning no mass to `E`; positivity is preserved. Closedness of this extension is the
separate theorem `closedCurrentExtension`.

In complex coordinate opens construct convolution regularization by nonnegative smooth kernels of
integral one, on smaller opens. Prove weak convergence, commutation with `d`, `∂`, `∂̄`,
preservation of positivity and closedness there, and local mass bounds. Include dominated
convergence for bounded smooth cutoffs tending to one off `E` in the finite-mass zero extension,
and the positive-current Cauchy–Schwarz bounds for the mixed test forms used in Skoda–El Mir.
Use the same convolution to regularize locally integrable plurisubharmonic functions (C5.4a) on smaller
complex coordinate opens, retaining plurisubharmonicity and their distributional derivatives
(Demailly, I §2.A–B, pp. 13–16, I §2.D.3, p. 19, I (3.20), p. 25; III (1.1)–(1.14),
pp. 129–133, (1.21)–(1.22), pp. 135–136; III (2.2)–(2.3) and proof, pp. 138–140).
*Needs:* ComplexKahlerGeometry K5a's `BundleTest`, `BundleDistribution`, density bundle,
real/complex and chart comparisons and restriction/gluing, and K5a.DistributionalAction's
distributional operator action;
DifferentialGeometry Layers 0–2 and 5 (forms, orientation, partitions of unity,
integration and Stokes); Mathlib `TestFunction`, `Distribution`, `Distribution.lineDerivCLM`,
`Distribution.ofFun`, `Distribution.delta`, convolution and Radon measures.

**Checks.**

- For a smooth `k`-form `α`, `(dT_α)(η) = (−1)^{k+1}∫ α ∧ dη = ∫ dα ∧ η`.
  In a chart a scalar coefficient derivative is Mathlib's negative transpose
  `Distribution.lineDerivCLM`, transported from K5a's operator action.
- On `ℂ` with orientation `dx ∧ dy`, `α = a dx + b dy` and
  `η = φ dx + ψ dy` give `α ∧ η = (aψ − bφ) dx ∧ dy`. Thus the test identification
  sends `η` to the dual-density coefficients `(ψ,−φ)`; for scalar chart tests,
  `U_ℂ(iφ) = iU(φ)`, with no conjugation in either comparison.
- The point current `[a]`, of bidimension `(0,0)` and bidegree `(n,n)`, is `f ↦ f(a)`;
  its chart coefficient is the complexification of `Distribution.delta a` (its image under `Distribution.mapCLM Complex.ofRealCLM`), it is positive and has trace mass one.
- For the closed coordinate submanifold `Z = ℂ^p × {0} ⊂ ℂ^n`, `[Z](η)` is the
  DifferentialGeometry integral of the restricted form, is closed and strongly positive,
  and its trace mass for the Euclidean metric is the usual volume on `Z`.
- Extending the positive measure `|z|⁻² dx dy` from a punctured disc by zero fails the local
  finite-mass hypothesis at zero; positivity on the complement alone does not provide an extension.

**Real/complex current comparison — `realComplexCurrentComparison`.** For a finite-dimensional
Hausdorff second-countable smooth real manifold `N` without boundary and `q ∈ ℕ`,
consume GeometricCurrents G1's identification of its compactly supported real `q`-form
tests with K5a's real `BundleTest(V_q* ⊗ DensityBundle N)`, where
`V_q = (Λ^q T* N)* ⊗ DensityBundle N`, through the evaluation and dual-line cancellation
`V_q* ⊗ DensityBundle N ≅ Λ^q T* N`, which needs no orientation of `N`; G1 also gives the
equality of the LF topologies and the compact-convergence dual equivalence between
`Current q N` and the real `BundleDistribution(V_q)`. G1's standing Riemannian metric exists
on such `N` (partitions of unity) and enters only G1's comass mass, none of these test-side
statements. Evaluation, support, restriction,
extension by zero on tests, gluing and G1's boundary are used as G1 states them; none of
them is restated here.

For a complex `n`-manifold `M` as in `CurrentCalculus`, put `N = M_ℝ`. For
`0 ≤ q ≤ 2n` construct the real topological linear equivalence `J_q` from real
dimension-`q` currents to the conjugation-fixed complex degree-`(2n−q)` currents,
using the LF real/imaginary test decomposition and
`J_q(T)(φ + iψ) = T(φ) + i T(ψ)` for real compactly supported `q`-forms `φ, ψ`.
Conjugation here is `κS(η) = conj(S(conj η))`; the inverse on fixed points restricts
to real tests. Every complex current is uniquely `J_q(T₁) + i J_q(T₂)`.
Prove the comparison agrees with K5a's scalar comparison and C5.4's wedge/density
transport. It preserves support, commutes with restriction and gluing, and sends the
real integration current of a closed smooth oriented `q`-submanifold to its complex
integration current, including sources with smooth boundary and their outward-first
boundary orientation.

For `1 ≤ q ≤ 2n`, the differential identity is
`d J_q(T) = (−1)^(2n−q+1) J_(q−1)(∂T)`, where `∂T(η) = T(dη)` is G1's boundary.
This follows by evaluation on real and imaginary test forms; it is the degree sign
of `CurrentCalculus`. Extend the real dimension grading by zero below zero and the
complex degree grading by zero above `2n`; then `∂T = 0` for `q = 0` and
`d J_0(T) = 0`. No negative-degree form is inserted into the test space.

For a smooth Hermitian metric use its underlying real Riemannian metric, with
`ω = (i/2)Σ h_jk dz_j ∧ dz̄_k`. Give complex `q`-form tests the comass obtained
by taking absolute values on real unit simple `q`-vectors. The corresponding
variational mass of `J_q(T)` equals G1's real comass mass of `T`, locally and globally:
real tests give one inequality, and taking the real part after a constant unit-complex
rotation of each complex test gives the other. For locally finite mass, identify the
Radon mass measures by their values on opens. If `q = 2p` and `J_q(T)` is positive
of bidimension `(p,p)`, prove two-sided comparison on each compact set between this
mass measure and the trace measure `J_q(T) ∧ ω^p/p!`, using coefficient-norm
equivalence and the positive-current coefficient bounds. For integration over complex
`p`-submanifolds both equal their induced Riemannian volume. An arbitrary current
need not have locally finite mass or a trace mass, and neither complexification nor
positivity implies integer rectifiability (Demailly, I (2.1)–(2.7), pp. 13–15;
III (1.14)–(1.15), pp. 133–134, and (1.21)–(1.22) with Wirtinger's formula (1.24),
pp. 135–136; GeometricCurrents, conventions and G1's test-form identification, boundary
and mass definitions).
*Needs:* `CurrentCalculus`; ComplexKahlerGeometry K5a's real bundle tests,
distributions, density duality and scalar comparison; GeometricCurrents G1 (test-form
identification, dual equivalence with `BundleDistribution`, boundary and mass);
ComplexManifolds Milestone 1's realification.

**Checks for the real/complex comparison.**

- On the nonorientable manifold `ℝP²`, `q = 0` gives `V_0 = DensityBundle N`;
  under G1's identification its dual-density tests are scalar functions, so point currents
  require no ambient orientation.
- On the oriented closed unit disc `D ⊂ ℂ`, `q = 2` gives
  `d J_2([D]) = −J_1([∂D])`, with the counterclockwise boundary orientation.
- On an oriented segment from `a` to `b` in `ℂ`, `q = 1` gives
  `d J_1([a,b]) = J_0(δ_b − δ_a)`, with the opposite sign to the disc case.
- For a point mass `δ_a`, `J_0(δ_a)(φ + iψ) = φ(a) + iψ(a)` and its
  differential is zero, including when `n = 0`.
- For `Z = ℂ^p × {0} ⊂ ℂ^n`, `J_(2p)([Z])` is the complex integration current;
  its Euclidean comass and trace masses both equal volume on `Z`, locally finite
  even when its total mass is infinite.
- The positive current `½δ_a` has mass `½` and is outside G1's integer-rectifiable
  subgroup. On `ℂ`, a nonzero coordinate derivative of a point mass is a current
  without locally finite mass.

Prove `closedCurrentExtension` (Skoda–El Mir): let `E` be a closed complete pluripolar subset of a
complex manifold `M` (C5.4c: locally `{v = −∞}` for a plurisubharmonic `v`; analytic subsets qualify) and `Θ` a
closed positive current on `M ∖ E` with locally finite mass near every point of `E`. Then the extension
of `Θ` by zero across `E` is a closed positive current on `M`. Finite mass cannot be dropped. Use cutoffs
built from the plurisubharmonic function with pole set `E` (smoothed locally by convolution); Stokes and
Cauchy–Schwarz bound the error by the mass on shrinking neighbourhoods (Demailly, III.2.3 and its proof,
pp. 138–140). *Needs:* `CurrentCalculus`; `remmertSteinExtension` (local structure of analytic sets);
TauCetiRoadmap.DifferentialGeometry (forms, Stokes); Mathlib convolution.

**Finite mass on compact subsets — `analyticSetLocalFiniteMass`.** Prove the globalization
of ComplexKahlerGeometry K6.1's chart-local Lelong finite-mass estimates: for a pure
`d`-dimensional closed analytic subset `Z` of any finite-dimensional Hausdorff second-countable
complex manifold `M`, the induced volume of `Z_reg ∩ K` is finite for every compact
`K ⊆ M` and every smooth Hermitian metric. The supplied local estimate is the finite-sheet
projection bound near each singular point; at regular points use a relatively compact
submanifold chart. A finite cover of `K` by these neighborhoods gives the global bound.
Prove compatibility with restriction and holomorphic chart change. If two metrics satisfy
`c g ≤ h ≤ C g` near `K`, with `c,C > 0`, their induced `2d`-volumes there satisfy
`c^d μ_g ≤ μ_h ≤ C^d μ_g`; compact-local metric comparison gives metric independence of
local finiteness. Neither `M` nor `Z` is required to be compact or Kähler.
Use K5a's L¹ extension and its comparison with the native Riemannian-volume integral;
compact ambient support need not pull back to compact support on `Z_reg`
(Demailly, III.2.5–2.6, p. 140).
*Needs:* ComplexKahlerGeometry K6.1's chart-local Lelong estimates and K5a's L¹ integration
comparison; the induced regular-locus metric and volume. The local projection estimate
is the supplier's theorem; the restriction, metric comparison and globalization are the adapter here.

**Checks.**

- A coordinate line in `ℂ²` has finite mass on compact subsets and infinite total Euclidean mass.
- Near the node `xy = 0` in `ℂ²`, the mass is the sum of the two branch areas, with no point mass at the node.
- A compactly supported smooth ambient form nonzero at the node can restrict to a form whose support accumulates
  at the missing node on `Z_reg`; the L¹ integral still exists.

Define `AnalyticCycleIntegration` for a pure `d`-dimensional analytic subset `Z` of a complex manifold
`M`: the current `[Z](η) = ∫_{Z_reg} η` on compactly supported smooth `2d`-forms, with the complex
orientation of `Z_reg`. The integral converges near the singular locus and `[Z]` is a closed positive
current of bidimension `(d,d)`; for a cycle `Σ mᵢZᵢ` take `Σ mᵢ[Zᵢ]`. Nilpotent structure enters only
through the multiplicities of the cycle. Use `analyticSetLocalFiniteMass` and
K5a's L¹ integration comparison; closedness follows from `closedCurrentExtension` applied
across `Z_sing`. Its API: on a closed submanifold it is the manifold integral of DifferentialGeometry; additivity in multiplicities; and `[Z](dη) = 0` (Demailly, III.2.1–2.3, pp. 138–140, and
III.2.5–2.7, p. 140). *Needs:* `analyticSetGeometry`; `CurrentCalculus`; `closedCurrentExtension`; `remmertSteinExtension`;
`analyticSetLocalFiniteMass`; ComplexKahlerGeometry K5a (L¹ integration comparison);
TauCetiRoadmap.DifferentialGeometry (integration, Layer 5).

**Checks.**

- For a reduced point `Z = {a}`, `[Z](f) = f(a)` on functions.
- For the coordinate line `{z₂ = 0} ⊂ ℂ²` and
  `η = χ(|z₁|² + |z₂|²) (i/2) dz₁ ∧ dz̄₁` with `χ ≥ 0` smooth and compactly supported and `χ(0) > 0`,
  `[Z](η) > 0`: the complex orientation `dx ∧ dy = (i/2)dz ∧ dz̄` is used, not its negative.
- The cycle `2[L]` integrates to twice `[L]`; integrating over the
  reduced regular locus of the double line would lose the multiplicity.

Prove the compact Kähler specialization of `AnalyticCycleIntegration`: for a compact Kähler manifold `M`,
a pure `d`-dimensional analytic cycle `Z = Σ mᵢZᵢ` and a real smooth closed `2d`-form `α`,
`[Z](α_ℂ) = ι(Σ mᵢ ∫_((Zᵢ)_reg) α)`, where `ι : ℝ → ℂ` is scalar inclusion and
`α_ℂ` is the complexification of `α`. The right side is the complex image of K6.1's
real analytic-set de Rham functional, extended with the same multiplicities. Use the
complex orientation on each regular component and the shared L¹ integral, including
when the restricted form lacks compact support on the regular locus. The equality
descends to de Rham classes and is independent of the induced metric
(Demailly, III.2.5–2.7, p. 140; ComplexKahlerGeometry K5a and K6.1).
*Needs:* `AnalyticCycleIntegration`; ComplexKahlerGeometry K5a (real/complex L¹ comparison)
and K6.1 (real analytic-set integral and de Rham functional).

**Checks.**

- For a smooth projective curve the equality is the real/complex manifold integral comparison.
- For a nodal projective curve `C ⊂ P²`, evaluation on the Fubini–Study form equals
  the complex image of the real L¹ integral over `C_reg`, including forms nonzero at the node.
- For `2[C]` both sides are twice their values on `C`; the singular point contributes no atom.

Prove `semipositiveWedge`: with the complex orientation, products of semipositive real `(1,1)`-forms
are positive, and if `α`, `β` and `α − β` are semipositive `(1,1)`-forms on a neighbourhood of a pure
`d`-dimensional analytic set `Z`, then `∫_Z χ βᵈ ≤ ∫_Z χ αᵈ` for every nonnegative compactly supported
smooth `χ`; every mixed term `(α − β)^j ∧ β^{d−j}` integrates nonnegatively. Pointwise this is
`det B ≤ det A` for Hermitian matrices `0 ≤ B ≤ A` (Demailly, III.1.7–1.12, pp. 131–132;
Dimitrov–Gao–Habegger, proof of Proposition 4.2, display (4.3), PDF p. 17). *Needs:*
`AnalyticCycleIntegration`;
Mathlib `Matrix.PosSemidef`.

Prove `lelongPoincareSection`: let `M` be a complex manifold, `(L, h)` a Hermitian holomorphic line
bundle on `M` with Chern curvature `Θ(L, h)` (ComplexKahlerGeometry K4's Chern connection) and `c₁(L, h) = (i/2π)Θ(L, h)`, and
`s` a meromorphic section of `L` vanishing identically on no connected component of `M`. Its divisor
`div s = Σ mⱼZⱼ` runs over the irreducible components `Zⱼ` of the zero and pole sets, `mⱼ` the order
of vanishing (negative along poles) of the coefficient of `s` in a local frame at a generic point of
`Zⱼ`. Then `log ‖s‖_h` is locally integrable and, as currents of bidegree `(1,1)`,
`(i/π)∂∂̄ log ‖s‖_h = [div s] − c₁(L, h)`, with `[div s] = Σ mⱼ[Zⱼ]` (`AnalyticCycleIntegration`).
The local and the global equation differ. For a local meromorphic coefficient `f` (a function,
`s = f e` in a holomorphic frame `e` on an open `Ω`, `f` vanishing identically on no component of
`Ω`) the equation is `(i/π)∂∂̄ log|f| = [div f]`, with no curvature term; for the global section `s`
the
curvature term is present, since `log ‖s‖_h = log|f| + log ‖e‖_h` and
`(i/π)∂∂̄ log ‖e‖_h = −c₁(L, h)` on `Ω` (from C1.3's supplied line-curvature comparison with
`‖e‖²_h = e^{−φ}`). Consequently `[div s]` and `c₁(L, h)` agree on closed forms:
`Σ mⱼ ∫_{Zⱼ} η = ∫_M c₁(L, h) ∧ η` for every closed compactly supported smooth `(2n − 2)`-form `η`,
`n = dim_ℂ M`, because the left side of the equation is `d((i/π)∂̄ log ‖s‖_h)`. The function equation is
proved near a regular point of a component, in coordinates where it is `w₁ = 0` and `f = u w₁^{mⱼ}` with
`u` invertible (ComplexKahlerGeometry K3's Weierstrass preparation), from the one-variable identity
`(i/π)∂∂̄ log|z| = [0]` (Cauchy's formula for `1/z`); the difference of the two sides is then a
closed current of order zero (away from the zero and pole sets both sides vanish) supported in the
singular locus of the support of the divisor, of dimension `< n − 1`, and it vanishes by the first
support theorem (a normal current of bidimension `(p,p)` supported in an analytic set of dimension
`< p` is zero), which is proved with this target (Demailly, III.2.10–2.11, p. 141, for the support
theorem; III.2.15 and proof, pp. 143–144, for meromorphic functions;
V.13.1–13.4, p. 271, for sections of Hermitian line bundles, equation (13.2) and Theorem 13.4).
*Needs:* `CurrentCalculus`; `AnalyticCycleIntegration`; ComplexKahlerGeometry K4's Chern connection (C1.3 conventions); ComplexKahlerGeometry K3's Weierstrass preparation through §C-1.1; TauCetiRoadmap.DifferentialGeometry (forms, Stokes);
Mathlib `circleIntegral`.

**Checks.**

- For `O(1)` on `P¹` with the Fubini–Study metric and the
  section `z₀`, vanishing simply at one point, the left side integrates to `0` over `P¹` (it is `d` of
  a current on a compact manifold), `[div z₀]` to `1` and `c₁(O(1), h)` to `1`
  by the affine-chart integral below; the function equation applied to the section would assert `0 = 1`.
- For the trivial bundle on `ℂ` with constant metric, `f = zᵐ`
  gives `m[0]` and `f = z/(z − 1)` gives `[0] − [1]`; poles count negatively.
- For a nowhere vanishing holomorphic `e` with `‖e‖²_h = e^{−|z|²}` on
  `ℂ`, `(i/π)∂∂̄ log ‖e‖_h = −(i/2π) dz ∧ dz̄ = −c₁(L, h)`, and `c₁(L, h)` is positive, matching
  C1.3's supplied line-curvature comparison.

Define `integralLineBundleChernClass L ∈ H²_sing(M, ℤ)` for a holomorphic line bundle `L`
on a complex manifold `M` by forgetting to Mathlib's native smooth complex
`VectorBundle`/`ContMDiffVectorBundle` carrier, the carrier ComplexKahlerGeometry K4 and
CharacteristicClasses use, and taking CharacteristicClasses C1.5's first Chern class of the
underlying complex line: the pullback of its universal degree-two class under a classifying
map, normalised so that `c₁(O(−1))` on `P¹` pairs to `−1` with the complex orientation.
Construct this forgetful adapter from C0.3's holomorphic bundle dictionary by restricting
scalars on the base charts; its maps remain fibrewise complex-linear. Prove compatibility
with pullback, tensor (additivity), dual (negation) and the trivial line (zero) from the
supplier's universal laws.

ComplexKahlerGeometry §4.5 (K4.P) supplies, on every complex manifold `M`, the class
`[L] ∈ H¹(M, O_M^×)` of the `O_M^×`-torsor of local holomorphic frames of `L` and the group
isomorphism `Pic_hol(M) ≃ H¹(M, O_M^×)`, `L ↦ [L]`, with its tensor, dual, trivial-line and
pullback laws; the exact sequence `0 → ℤ → O_M → O_M^× → 0` with `u ↦ exp(2πiu)` and its
connecting map `δ : H¹(M, O_M^×) → H²(M, ℤ)`; and the identification of `δ[L]` with the
integral first Chern class of the underlying smooth line, SmoothBundlesConnections B6.2's
exponential class, under which `O(1)` on `P¹` has Chern number `1`. None of these is restated
here. Through `holomorphicBundleDictionary` in rank one, analyticPicardGroup of C1.9, for `M`
regarded as an analytic space, is K4.P's `Pic_hol(M)`, compatibly with tensor, dual and pullback.
Prove that `δ[L]` is the image of `integralLineBundleChernClass L` under
`nonempty_sheafSingularComparison`: CharacteristicClasses C1.5's comparison with B6 on smooth
bases identifies K4.P's class of the underlying smooth line with `integralLineBundleChernClass L`.
The cocycle convention is K4.P's: `g_αβ` changes β-coordinates to α-coordinates in local
holomorphic frames of `L`, and if `g_αβ = exp(2πiu_αβ)` on a cover fine enough for logarithms,
the connecting image has the integer Čech representative `δu`, where
`(δu)_αβγ = u_βγ − u_αγ + u_αβ`. The sign between B6's dual-character convention and the class
of the underlying line is the one fixed in C1.5's comparison, and the frame direction of `g_αβ`
is pinned by the `O(1)` Check below. No metric or meromorphic section is part of the integral
class.

Rank-one curvature comparison. For C1.3's Chern connection of a Hermitian metric `h` on `L`
(conjugate-linear in the first slot, `h(s,t) = s* H t`), the form `(i/2π)Θ(L,h)` is closed
and its de Rham class under DifferentialGeometry Layer 8's `deRhamEquiv` is the real image
of `integralLineBundleChernClass L`: this is CharacteristicClasses C4.2's rank-one
singular/de Rham comparison, applied to the Chern connection as one connection on the
underlying smooth line (C4.1's connection independence), with the supplier's Chern form
`(i/2π)F` for the curvature `F` of the chosen connection. Prove that C1.3's curvature
`Θ(L,h)` is the supplier's curvature of the same connection, with the conjugate-first metric
convention. Changing the metric `h` to `h' = e^{φ}h` changes the curvature representative
by the exact form `−(i/2π)∂∂̄φ` (Demailly, V.8.2 and V.9.2–9.5, printed pp. 264–265; IV.6.11
for the Čech–de Rham sign; V.12.1–12.2, pp. 268–269 for the Chern connection).
*Needs:* `holomorphicBundleDictionary`; ComplexKahlerGeometry K4's Chern connection (C1.3
conventions) and §4.5 (K4.P); `nonempty_sheafSingularComparison`;
CharacteristicClasses C1.5, C3 and C4.1–C4.2; SmoothBundlesConnections B6.2;
DifferentialGeometry Layer 8 (`deRhamEquiv`); Tau Ceti `TauCeti.deRhamCohomology`.

**Checks.**

- The trivial holomorphic line has integral class zero. On `ℂ`, the metric
  `‖1‖² = e^{−|z|²}` has the nonzero exact normalized curvature `(i/2π) dz ∧ dz̄`, still with
  integral class zero.
- For `O(1)` on `P¹`, `integralLineBundleChernClass O(1)` is the positive generator of
  `H²(P¹, ℤ) ≅ ℤ`, pairing to one with the complex orientation by the affine-chart integral
  below; `O(−1)` gives the negative generator. The reversed exponential `u ↦ exp(−2πiu)` in
  the connecting map, or the reversed transition direction, would exchange the two.
- The dual of `L` has class `−integralLineBundleChernClass L`, and `L ⊗ L∨` has integral
  class zero: for `g_αβ = exp(2πiu_αβ)` the dual has cocycle `−u` and `δ(−u) = −δu`.
- On an elliptic curve `E` with distinct points `p`, `q`, the line `O(p − q)` has no nonzero
  global section (it would be a meromorphic function with at most a simple pole at `p` and no
  other pole, vanishing at `q`; with a pole it would have degree one onto `P¹`, impossible in
  genus one, and without one it is a constant vanishing at `q`, hence zero), so it is not
  trivial and `[O(p − q)] ≠ 1` in `H¹(E, O_E^×)`,
  while its degree, hence `δ[O(p − q)]`, is zero. The bijection `L ↦ [L]` therefore carries
  information that `δ` loses; a description of `[L]` through `δ[L]` alone would fail here.
- For a flat line bundle given by a character `χ : π₁(M) → μ_n`, with locally constant
  transition functions `exp(2πiu_αβ)` and `u_αβ ∈ (1/n)ℤ`, the class `δu` is the Bockstein
  of `χ` regarded in `H¹(M, ℤ/n)`, and its real image vanishes although the class need not:
  on an Enriques surface the canonical bundle is such a bundle with `n = 2` and nonzero
  class. Equality only after real coefficient change would miss this test.

Prove `chernFubiniStudyIntersection`: for a Hermitian holomorphic line bundle `L` on a complex
manifold, the form `(i/2π)Θ(L)` of its Chern connection is closed and its de Rham class is the image of the integral
first Chern class `integralLineBundleChernClass L`; on `Pʳ` the normalised Fubini–Study form
represents `c₁(O(1))` and integrates to `1` over a line (in the affine chart, `∫_ℂ π⁻¹(1 + |z|²)⁻² dλ = 1`);
and for a projective `d`-dimensional algebraic cycle `Z` (with multiplicities) and a
line bundle `L`, `∫_Z c₁(L, h)ᵈ` equals the algebraic intersection degree `(c₁(L)ᵈ · Z)`, with mixed
degrees and Segre pullbacks normalised the same way. The assertion on any complex manifold uses
the integral class and Čech–curvature comparison of `integralLineBundleChernClass`.
For the projective intersection assertion, `lelongPoincareSection` identifies the class of
the curvature form with that of the divisor current — for a global section `s` of `(L, h)` through
`(i/π)∂∂̄ log ‖s‖_h = [div s] − c₁(L, h)`, not through the function equation
`(i/π)∂∂̄ log|f| = [div f]`, which holds only for a local coefficient `f` — and induction on dimension
cuts by divisors (Demailly, V.9.2–9.5, pp. 264–265; V.13.2–13.9, pp. 271–273; V.15.8, V.15.10
and V.15.12 and proofs, pp. 279–281). *Needs:*
`AnalyticCycleIntegration`; `semipositiveWedge`; `lelongPoincareSection`; ComplexKahlerGeometry K4's Chern connection (C1.3 conventions);
`integralLineBundleChernClass`; `multiplicativePeriodInterface`;
`projectiveChowNonreduced`; SchemeAndStackFoundations §§5.1–5.3 and 5.6 (cycles, degrees, first Chern
classes and intersection products); AlgebraicModuliForArithmeticGeometry §1.1 (projective spaces and
`O(1)`).

Prove `dghIntegrationApplication`: in the setting of Dimitrov–Gao–Habegger, Proposition 4.2, the volume
estimate on an analytic component is obtained as follows: represent the line bundle on the product of
projective spaces by the Segre pullback of the normalised Fubini–Study form, keep the pullback along
the paper's second projection (the bundle `O(0,1,1)` on the triple product, not `O(1,1,1)`), apply
`semipositiveWedge` to the semipositive difference of the two forms compared there, with compact
support supplied by a cutoff pulled back from the base and the integrals over the smooth locus made
finite by Lelong's theorem (`AnalyticCycleIntegration`), and identify the total with the algebraic
intersection degree by `chernFubiniStudyIntersection` after discarding the contribution of the
lower-dimensional boundary (Dimitrov–Gao–Habegger, Proposition 4.2 and proof, PDF pp. 16–19, with
the integration–intersection identity at (4.9), p. 18).
*Needs:* `AnalyticCycleIntegration`; `semipositiveWedge`; `chernFubiniStudyIntersection`.

### Examples (C5.3–C5.4)

- For an elliptic curve `E`, `H¹(E, ℂ)` splits into the one-dimensional `(1,0)` part spanned by the
  invariant differential and its conjugate; for `P¹`, `H¹ = 0` and `H²` has type `(1,1)`.
- A dual-number base `Spec ℂ[ε]/(ε²)` satisfies the local freeness and base change of
  `relativeHodgeBundles`; dimension counting on reduced fibres is not a proof of it. An averaging
  projector is used only when the group order is invertible; a character projector also requires
  the corresponding character to be defined over the coefficient field.
- On `P¹`, the normalised curvature of `O(1)` integrates to `1` and that of `O(m)` to `m`; a doubled cycle
  contributes twice its reduced degree.
- For `α = tω`, `β = sω` with `t ≥ s ≥ 0`, `∫_Z χ βᵈ = sᵈ ∫_Z χ ωᵈ ≤ tᵈ ∫_Z χ ωᵈ`.
- The integration current of a complex line extends across a deleted point (finite mass) and stays
  closed.

### C5.4a Plurisubharmonic functions

Let `M` be a complex manifold (Conventions: finite-dimensional, Hausdorff, second countable, without boundary) and
`U ⊆ M` open.

*Means.* Let `v` be an upper semicontinuous function on a circle with values in `[−∞, ∞)`. Its *mean* is the infimum
of the means of the continuous functions `≥ v`. It equals `∫v⁺ − ∫v⁻` (normalised arc length) when `∫v⁻ < ∞`, and is
`−∞` otherwise.

*Definition.* A function `u : M → [−∞, ∞)` is *plurisubharmonic* on `U` if it is upper semicontinuous on `U` and, for
every holomorphic map `g` from a neighbourhood of the closed unit disc into `U`, `u(g(0))` is at most the mean of
`u ∘ g` on the unit circle. In a chart this is equivalent to: the restriction of `u` to every complex line is
subharmonic or `≡ −∞` on each component of the intersection. The notion is invariant under biholomorphisms and local
on `M`, and the constant `−∞` is plurisubharmonic. On an open subset of a complex normed space, `IsPlurisubharmonicOn`
states the definition with the affine discs `z ↦ a + zξ` in place of all holomorphic discs, which in finite dimension
is the same notion by the chart criterion; the mean enters as the circle average of every continuous majorant.

Prove that plurisubharmonic functions on `U` are closed under:

- sums and nonnegative multiples;
- maxima of finitely many;
- the upper semicontinuous regularisation `(sup_α u_α)^*` of a family that is locally uniformly bounded above;
- limits of decreasing sequences;
- `χ ∘ u` for `χ : ℝ → ℝ` convex and nondecreasing, extended by `χ(−∞) = lim_{t→−∞} χ(t) ∈ [−∞, ∞)`.

Prove also that `log|f|` and `log Σⱼ |fⱼ|^{aⱼ}` (`aⱼ > 0`) are plurisubharmonic for holomorphic `f`, `fⱼ`, and that
a function of class `C²` is plurisubharmonic iff its Levi form is nonnegative at every point. The Levi form is Tau Ceti's
`TauCeti.leviForm` on a complex normed space and `TauCeti.manifoldLeviForm` on a complex manifold, read in a chart.

Prove also that on an open subset of `ℂⁿ = ℝ²ⁿ` a plurisubharmonic function is subharmonic in the sense of PDE §3.2a:
the mean over a sphere is an average of the means over the circles cut out by the complex lines through the centre
(Demailly, I (5.2)–(5.3)). Hence a plurisubharmonic function on a connected open set that is not `≡ −∞` is locally
integrable, the set where it is `−∞` is Lebesgue null, its ball and sphere means are nondecreasing in the radius and
tend to its value, and it obeys the maximum principle.

A plurisubharmonic `u ∈ L¹_loc` is *strictly plurisubharmonic* if every point has a chart neighbourhood `V` and a
constant `ε > 0` such that `u − ε|z|²` is plurisubharmonic on `V`. Equivalently, `i∂∂̄u ≥ θ` as currents for a
continuous positive definite `(1,1)`-form `θ`. For smooth `u` this is positive definiteness of the Levi form at every
point (Tau Ceti's `TauCeti.IsManifoldStrictlyPlurisubharmonicAt` at each point), the notion used in C1.5.

(Demailly, I.5.1, I.5.4, I.5.6 and I.5.7 with Choquet's lemma I.4.23, the Levi-form criterion stated before I.5.8,
and I.5.20; Choquet, *Lectures on Analysis*.)

Prove moreover, for an open `U ⊆ ℂⁿ`:

(a) Let `u` be plurisubharmonic on `U` and not `≡ −∞` on any component, and let `ρ ≥ 0` be a smooth radial mollifier
with integral one, supported in the unit ball. Then `u_ε = u ∗ ρ_ε` is smooth and plurisubharmonic on
`U_ε = {x : B(x, ε) ⊆ U}`, and decreases to `u` pointwise as `ε ↓ 0`. This completes C5.4's convolution
regularisation of plurisubharmonic functions.

(b) A real distribution `T` on `U` with `i∂∂̄T ≥ 0` (a positive current, C5.4) is a locally integrable function. It
agrees almost everywhere with a unique plurisubharmonic function `u`, namely `u(x) = lim_{r→0}` of the mean of `T` on
`B(x, r)`. Conversely, a plurisubharmonic `u` that is not `≡ −∞` on any component of `U` is locally integrable and
`i∂∂̄u ≥ 0`.

(c) For a holomorphic map `F` between complex manifolds and `u` plurisubharmonic on the target, `u ∘ F` is
plurisubharmonic.

((a), (b) and (c): Demailly, I.5.5, I.5.8 and I.5.11, pp. 39–40.)

*Route.* The sub-mean-value inequality along discs makes all the closure properties formal, except the regularised
supremum; Choquet's lemma reduces that to countable families. The `C²` criterion holds because the Laplacian of
`u ∘ g` on a disc is the Levi form in the direction `g′`. The subharmonicity on `ℝ²ⁿ` is the averaging over complex
lines stated above, and the listed consequences are PDE §3.2a.

(a) Monotonicity in `ε` comes from the radial means and the radial symmetry of `ρ`; plurisubharmonicity of `u_ε`
comes from that of each translate.

(b) Mollify `T`. The mollifiers are smooth with nonnegative Levi form, hence plurisubharmonic, and they decrease in
`ε` by (a)'s argument. Their decreasing limit is the representative, and C5.4's convolution of positive currents
gives the commutation with `∂∂̄`.

(c) `F` sends holomorphic discs to holomorphic discs, and `u ∘ F` is upper semicontinuous.

*Needs:* C5.4 (`CurrentCalculus`: positive currents and local convolution); PDE §3.2a (upper semicontinuous
subharmonic functions with values in `[−∞, ∞)`: local integrability, monotone means, the maximum principle);
ComplexKahlerGeometry §3.1 (K3.0) (charts and several-variable calculus); Mathlib `UpperSemicontinuous`, `EReal`,
`Real.circleAverage`, `Distribution`, convolution; Tau Ceti `TauCeti.leviForm`, `TauCeti.manifoldLeviForm` and
`TauCeti.IsManifoldStrictlyPlurisubharmonicAt` (Levi forms and strict plurisubharmonicity of `C²` functions).

C5.4a and C5.4c use of C5.4 only the currents, positivity and convolution of currents of `CurrentCalculus`;
`CurrentCalculus`'s convolution of plurisubharmonic functions and `closedCurrentExtension` use the definitions of
C5.4a and C5.4c. Named target by named target the order is: currents of `CurrentCalculus`, then C5.4a and C5.4c, then
the remaining targets of C5.4.

### C5.4b Quasi-plurisubharmonic functions

A function `u` on a complex manifold `X` is *quasi-plurisubharmonic* if locally `u = v + ψ` with `v` plurisubharmonic
(C5.4a) and `ψ` smooth. For a continuous real `(1,1)`-form `γ`, `u` is *`γ`-plurisubharmonic* if it is
quasi-plurisubharmonic and `γ + i∂∂̄u ≥ 0` as currents (C5.4); these functions form `PSH(X, γ)`. Prove:

(a) for fixed `γ`, `PSH(X, γ)` is closed under convex combinations, finite maxima, upper semicontinuous
regularisations of suprema of families that are locally uniformly bounded above, and limits of decreasing sequences.
The decreasing limit lies in `PSH(X, γ)` or is `≡ −∞` on a connected component. Quasi-plurisubharmonic functions are
closed under sums, nonnegative multiples and finite maxima.

(b) let `X` be compact and connected.

- If `X` is Kähler with Kähler form `ω` and `γ` is closed with continuous local potentials, then
  `{u ∈ PSH(X, γ) : sup_X u = 0}` is compact in `L¹(X)`. Moreover every `u ∈ PSH(X, γ)` has
  `sup_X u ≤ ∫_X u dV_ω/∫_X dV_ω + C(X, ω, γ)`, where `dV_ω = ωⁿ/n!` (Guedj–Zeriahi, Propositions 1.3, 1.6 and 1.7,
  the last on p. 6 of arXiv:math/0401302v2).
- If `ω` is the form of a Hermitian metric on `X`, not necessarily closed, then `{u ∈ PSH(X, ω) : sup_X u = 0}` is
  bounded in `L¹(X)` (Dinew–Kołodziej, Proposition 2.1).

For functions of class `C²` and every continuous `γ`, the `L¹` bound is ComplexHessianEquations §5.4.

*Route.* (a) is local. Near a point `x₀`, in a chart, let `q` be the quadratic polynomial with `i∂∂̄q = γ(x₀)`. For
`δ > 0`, continuity of `γ` gives a ball `B_δ ∋ x₀` on which
`γ(x₀) − δ·i∂∂̄|z|² ≤ γ ≤ γ(x₀) + δ·i∂∂̄|z|²`. So `u + q + δ|z − x₀|²` is plurisubharmonic on `B_δ` for every
`u ∈ PSH(X, γ)`: one function serves the whole class.

Apply C5.4a to the shifted functions. The lower inequality gives `γ + i∂∂̄w ≥ −2δ·i∂∂̄|z|²` on `B_δ` for the
resulting `w`. Letting `δ → 0` gives `γ + i∂∂̄w ≥ 0`, since positivity of currents is local. For finite maxima of
quasi-plurisubharmonic `uᵢ = vᵢ + ψᵢ`, add `C|z|²` with `i∂∂̄(ψᵢ + C|z|²) ≥ 0` for all `i`.

(b) Cover `X` by finitely many coordinate balls on which `γ ≤ i∂∂̄g` for a smooth `g`; on each, `u + g` is
plurisubharmonic. Hartogs' lemma on each ball, with connectedness, excludes the alternative `u_k → −∞` under the
normalisation `sup u_k = 0`. The limits are `γ`-plurisubharmonic by C5.4a (b). That the limits again have supremum `0`
follows from the sub-mean-value inequality at maximum points and the limit of the ball means (PDE §3.2a (a)). The
bound of the supremum by the mean follows from the compactness: on the compact set `{sup_X u = 0}` the integral
`∫_X u dV_ω` is bounded below.

*Needs:* C5.4a; C5.4 (positive currents); PDE §3.4a (b) (Hartogs' lemma) and §3.2a.

### C5.4c Pluripolar sets and the Grauert–Remmert extension

A subset `E` of a complex manifold `M` is *pluripolar* if every point of `M` has a connected open neighbourhood `W`
carrying a plurisubharmonic `v ≢ −∞` with `E ∩ W ⊆ {v = −∞}`. It is *complete pluripolar* if moreover
`E ∩ W = {v = −∞}`. Prove:

- pluripolar sets have Lebesgue measure zero in charts;
- nowhere dense closed analytic subsets are complete pluripolar, with `v = log Σⱼ |gⱼ|²` on a connected chart
  neighbourhood, the `gⱼ` local generators of the ideal, not all identically zero there;
- the Grauert–Remmert extension: let `E` be a closed pluripolar subset of an open `U ⊆ M`, and `u` plurisubharmonic on
  `U ∖ E` and locally bounded above near `E`. Then `u` extends uniquely to a plurisubharmonic function on `U`, namely
  `ũ(x) = limsup_{y→x, y∉E} u(y)`.

(Grauert–Remmert 1956; Demailly, I.5.22 and the remark after it, I.5.23–5.24, pp. 44–45, and III §2 for analytic
subsets.)

*Route.* Measure zero: `E ∩ W ⊆ {v = −∞}` is null on the connected `W` (C5.4a), and countably many witness
neighbourhoods cover `E`.

The extension is local. Take a connected witness neighbourhood `W` of a point of `E`, shrunk so that `u` is bounded
above on `W ∖ E` and `v` on `W`. Then `u + εv` is plurisubharmonic on `W ∖ E` and tends to `−∞` at `E ∩ W`, so it
extends by `−∞`. Let `ε ↓ 0` and regularise (C5.4a).

Uniqueness and the formula: `E` is null, so `U ∖ E` is dense. An extension `w` has `w(x) ≥ limsup_{y→x, y∉E} w(y)` by
upper semicontinuity. Also `w(x)` is at most its mean over `B(x, r)`, which is its mean over `B(x, r) ∖ E`, and so at
most `sup_{B(x,r)∖E} u`.

*Needs:* C5.4a; PDE §3.2a (null `−∞` sets, monotone means); ComplexKahlerGeometry K3 (analytic subsets and local
generators of their ideals).

### C5.4d Plurisubharmonic functions on reduced complex spaces

Let `Y` be a reduced complex analytic space (§C-1.1) and `U ⊆ Y` open. A function `u : U → [−∞, ∞)` is
*plurisubharmonic* if it is upper semicontinuous and, for every holomorphic map `g` from a neighbourhood of the closed
unit disc into `U`, `u(g(0))` is at most the mean (C5.4a) of `u ∘ g` on the unit circle. Prove:

(a) for a local closed embedding `V ↪ W` of an open `V ⊆ Y` into an open `W ⊆ ℂᴺ`, the restriction to `V` of a
plurisubharmonic function on `W` is plurisubharmonic on `V`; on a complex manifold the definition is C5.4a's;

(b) the composite of a plurisubharmonic function with a holomorphic map of reduced complex spaces is
plurisubharmonic.

In particular, for a resolution `π : Ỹ → Y` by a complex manifold, `u ∘ π` is plurisubharmonic on `Ỹ`. Consider a
continuous metric on a holomorphic line bundle over `Y` whose local weights are, locally, restrictions of
plurisubharmonic functions under local closed embeddings. It pulls back to a continuous metric on `Ỹ` with
plurisubharmonic weights.

The converse, that every function plurisubharmonic in this sense is locally such a restriction, is the theorem of
Fornæss and Narasimhan (1980, Theorem 5.3.1, p. 64); the statements above do not use it. (Grauert–Remmert 1956;
Fornæss–Narasimhan 1980.)

*Route.* A holomorphic disc in `V` is a holomorphic disc in `W`, and composites of holomorphic maps with holomorphic
discs are holomorphic discs; upper semicontinuity is preserved.

*Needs:* C5.4a; §C-1.1 (`ComplexAnalyticSpace`, reduced spaces, local embeddings); C0.3 (line bundles).

### C5.4e Lelong numbers, Skoda's integrability theorem and the complex singularity exponent

Let `X` be a complex manifold of dimension `n ≥ 1`. For `u` plurisubharmonic near `x ∈ X` (C5.4a), its *Lelong
number* is `ν(u, x) = liminf_{z→x} u(z)/log|z − x|`, computed in a holomorphic chart centred at `x`. The same formula
defines `ν(u, x)` for `u` quasi-plurisubharmonic near `x` (C5.4b), and `ν(v + ψ, x) = ν(v, x)` for `v`
plurisubharmonic and `ψ` smooth. Thus `ν(log|f|², x) = 2·ord_x f`.

*Lelong numbers.* Prove:

(a) `ν(u, x)` does not depend on the chart;

(b) `ν(u, x) = lim_{r→0} (sup_{|z−x|=r} u)/log r = sup{c ≥ 0 : u(z) ≤ c·log|z − x| + O(1) near x}`, and for `u`
plurisubharmonic near `x` the function `r ↦ sup_{|z−x|=r} u` is convex and nondecreasing in `log r`;

(c) if `u` is not `≡ −∞` near `x`, then `ν(u, x) = lim_{r→0} σ_T(B(x, r))/(r^{2n−2}π^{n−1}/(n−1)!)` for the closed
real current `T = (i/π)∂∂̄u`, where `σ_T = T ∧ ω^{n−1}/(n−1)!` with `ω = (i/2)Σⱼ dzⱼ ∧ dz̄ⱼ`. In general `σ_T` is a
signed measure; it is C5.4's trace mass measure when `T` is positive. For quasi-plurisubharmonic `u = v + ψ` the current
`T` need not be positive, and the limit is that of `(i/π)∂∂̄v`;

(d) `ν(u + v, x) = ν(u, x) + ν(v, x)`, `ν(max(u, v), x) = min(ν(u, x), ν(v, x))`, and `ν(cu, x) = cν(u, x)` for
`c ≥ 0`;

(e) `x ↦ ν(u, x)` is upper semicontinuous;

(f) for a complex submanifold `S ∋ x` of positive dimension with `u|_S ≢ −∞`, `ν(u|_S, x) ≥ ν(u, x)`.

(Lelong 1957; Demailly, III.5.11 for (e), III.6.9 for (b) and (c), III.7.2 for (a); Demailly, *Analytic Methods*,
Theorem 2.8.)

*Skoda's theorem.* For `u` plurisubharmonic near `x`, in a chart:

(g) if `ν(u, x) < 2`, then `e^{−u}` is integrable on a neighbourhood of `x`;

(h) if `ν(u, x) ≥ 2n`, then `e^{−u}` is integrable on no neighbourhood of `x`;

(i) if `ν(u, x) ≥ 2(n + s)` for an integer `s ≥ 0`, then every holomorphic germ `f` with `|f|²e^{−u}` integrable near
`x` vanishes to order at least `s + 1` at `x`.

(Skoda 1972 (Bull.), Proposition 7.1, p. 389, for the potential of a closed positive current; in the form (g)–(i),
with a weight half of the one here, Demailly, *Analytic Methods*, Lemma 5.6, pp. 35–36.)

Uniformly: (j) for `A > 0` there are `α = α(n, A) > 0` and `C` such that `∫_{B(0,1)} e^{−αu} dλ ≤ C` for every
plurisubharmonic `u ≤ 0` on `B(0, 2) ⊆ ℂⁿ` with `∫_{B(0,2)} (−u) dλ ≤ A` (Hörmander, *An Introduction to Complex
Analysis in Several Variables*, chapter IV).

*The complex singularity exponent.* The complex singularity exponent of `u` at `x` is
`c(u, x) = sup{t ≥ 0 : e^{−tu} is integrable near x} ∈ [0, ∞]`.

(k) If `ν(u, x) > 0`, then `2/ν(u, x) ≤ c(u, x) ≤ 2n/ν(u, x)`; and `c(u, x) = ∞` iff `ν(u, x) = 0` (Demailly–Kollár
2001, §1, property (8), stated there in their normalisation, after Skoda).

*Route.* Lelong numbers of plurisubharmonic `u`:

- (b) Hadamard's three-circles argument on complex lines, with the maximum principle.
- (c) The Riesz measure of `u` and Lelong's monotonicity of the normalised mass, by Stokes' theorem with the form
  `i∂∂̄ log|z − x|²` (the Jensen–Lelong formula, Demailly, III.6.9).
- (a) follows from (c), after comparing two charts by `C^{−1}|z − x| ≤ |z′ − x| ≤ C|z − x|` in (b).

Quasi-plurisubharmonic `u = v + ψ` on a ball with `v ≢ −∞`:

- `|sup_{|z−x|=r} u − sup_{|z−x|=r} v − ψ(x)| = O(r)`;
- the condition `u ≤ c·log|z − x| + O(1)` is the same for `u` and `v`;
- the trace measure of `(i/π)∂∂̄ψ` has mass `O(r^{2n})` on `B(x, r)`.

So (a)–(f) for `u` reduce to the same statements for `v`.

Skoda's theorem:

- (g) for `n = 1`. Normalise the Riesz measure `μ` of `u` so that `log|z|` has `2πδ₀`; then `μ` has point mass
  `2πν(u, x)` at `x`. So there is a disc `B ∋ x` with `μ(B) = 2πm`, `m < 2`, and
  `u = h + (1/2π)∫_B log|z − w| dμ(w)` near `x` with `h` harmonic. If `m = 0`, `u = h` near `x`. Otherwise Jensen's
  inequality for the probability measure `μ/(2πm)` bounds `e^{−u}` by `C·∫_B |z − w|^{−m} dμ(w)/(2πm)`, which is
  integrable because `m < 2`.
- (g) for `n ≥ 2` is Skoda's theorem cited above.
- (h) `u ≤ ν·log|z − x| + C` near `x`, and `|z|^{−2n}` is not integrable.
- (i) Near `x`, `e^{−u} ≥ c|z − x|^{−2(n+s)}`. If `f` has order `k ≤ s` at `x`, its leading homogeneous form is nonzero
  on an open cone `Γ` of directions, so `|f|² ≥ c|z − x|^{2k}` on `Γ` near `x`, and
  `∫_Γ |z − x|^{2k−2(n+s)} dλ` diverges.
- (j) is ComplexHessianEquations §7.1's local estimate for `C²` plurisubharmonic functions, extended to all
  plurisubharmonic functions by C5.4a (a) and Fatou's lemma.

The exponent: (k) is (g) and (h) applied to `tu`; for `ν = 0`, apply (g) for every `t`.

*Needs:* C5.4a, C5.4b; C5.4 (`CurrentCalculus`, trace measures); PDE §3.4a (a) (the Riesz representation on discs
of `ℝ²`); ComplexHessianEquations §7.1 (the local exponential integrability estimate for `C²` plurisubharmonic
functions).

**Checks.**

- On `ℂⁿ` and for `c > 0`, `u = c·log|z|²` has `ν(u, 0) = 2c`, and `e^{−tu} = |z|^{−2tc}` is integrable near `0` iff
  `tc < n`, so `c(u, 0) = n/c = 2n/ν`. The function `u = c·log|z₁|²` also has `ν(u, 0) = 2c`, while `|z₁|^{−2tc}` is
  integrable near `0` iff `tc < 1`, so `c(u, 0) = 1/c = 2/ν`. The two attain the bounds of (k); with weights `e^{−2u}`
  the exponents would be `n/ν` and `1/ν`.

### C5.4f Singular Hermitian metrics on line bundles

Let `L` be a holomorphic line bundle over a complex manifold `X` of dimension `n`.

*Definition.* A *singular Hermitian metric* `h` on `L` assigns to each local holomorphic frame `e` on an open `U` a
weight `φ_e ∈ L¹_loc(U)`, taken up to equality almost everywhere, with `|e|²_h = e^{−φ_e}` and `φ_{ge} = φ_e − log|g|²`
for holomorphic invertible `g`. Its *curvature current* is `iΘ_h(L) = i∂∂̄φ_e` and its *Chern current* is
`c₁(L, h) = (i/2π)∂∂̄φ_e`. These are closed real `(1,1)`-currents (C5.4), independent of the frame because `log|g|²` is
pluriharmonic. Smooth Hermitian metrics are the singular metrics with smooth weights, with C1.3's conventions:
`e^{−φ}` has `Θ = ∂∂̄φ` and Chern form `(i/2π)Θ`. (Demailly, *Singular Hermitian metrics on positive line bundles*,
Definition 2.1; Demailly, *Analytic Methods*, Definition 3.12 and the lines after it.)

*Representatives.* The metric has *quasi-plurisubharmonic* (resp. *plurisubharmonic*) weights if every local weight
class contains a quasi-plurisubharmonic (resp. plurisubharmonic) function; that function is unique (C5.4a (b)).
Pointwise values, the polar set (the union of the sets `{φ_e = −∞}`) and the Lelong numbers of `h` refer to these
functions. If `iΘ_h(L) ≥ 0`, the weights are plurisubharmonic (C5.4a (b)). (Existence and uniqueness of the
representative: C5.4a (b).)

Prove:

(a) *Chern class.* For every singular metric `h` and every closed compactly supported smooth `(2n − 2)`-form `η`,
`c₁(L, h)(η) = ∫_X c₁(L, h₀) ∧ η` for any smooth metric `h₀`. Hence on compact `X` the pairing of `c₁(L, h)` with
closed forms is the de Rham class of the real image of `integralLineBundleChernClass L` (C5.4) (Demailly, *Analytic
Methods*, Definition 3.12 and the lines after it).

(b) *Poincaré–Lelong.* Suppose `h` has quasi-plurisubharmonic weights and `s ∈ H⁰(X, L)` vanishes identically on no
connected component of `X`. Then `log ‖s‖_h ∈ L¹_loc(X)` and `(i/π)∂∂̄ log ‖s‖_h = [div s] − c₁(L, h)` as currents.
This extends C5.4's `lelongPoincareSection` to such metrics (Lelong 1957; Demailly, *Analytic Methods*, (1.20), (3.11),
p. 26, Definition 3.12 and Example 3.13).

(c) *Analytic singularities.* A metric `h` with quasi-plurisubharmonic weights has *analytic singularities* with
coefficient `c ≥ 0` if locally its weights are `φ = c·log Σⱼ |gⱼ|² + w`, with holomorphic `gⱼ` not all identically zero
on any component and `w` bounded on the complement of `V(gⱼ)`. Prove:

- for `c > 0` the polar set `{φ = −∞}` is `V(gⱼ)`; for `c = 0` it is empty;
- `h` is smooth on `X ∖ V(gⱼ)` when `w` is smooth;
- for `n ≥ 1`, `ν(φ, x) = 2c·min_j ord_x gⱼ` (C5.4e), which is `2c` times the order at `x` of the ideal `(gⱼ)`.

(Demailly, *Analytic Methods*, Definition 1.10, p. 8, with §§2 and 5.)

(d) *Positivity.* Let `X` be compact with a Hermitian form `ω`.

- `L` is *pseudoeffective* if it carries a singular metric with `iΘ_h(L) ≥ 0`.
- `L` is *analytically nef* if for every `ε > 0` it carries a smooth metric with `iΘ ≥ −εω`.

Prove, for every compact connected Riemann surface `S` and holomorphic map `f : S → X`:

- if `L` is analytically nef, `deg f*L ≥ 0`;
- if `L` is pseudoeffective with such a metric `h` and `f(S)` is not contained in the polar set of `h`,
  `deg f*L ≥ 0`.

Prove also that for a compact irreducible curve `C ⊂ X` its normalisation `τ : C̃ → C ⊂ X` (C0.6) is a compact
connected Riemann surface. Hence, `deg τ*L ≥ 0` if `L` is analytically nef, and also if `L` is pseudoeffective
with a metric `h` as above and `C` is not contained in the polar set of `h`.

Prove also: if `X` is connected and is the analytification of a smooth projective complex variety, and `L` is big
(AlgebraicModuliForArithmeticGeometry §1.6 `bigLineBundle`, through C1.9), then `L` carries a singular metric with
analytic singularities and `iΘ_h(L) ≥ εω` for some `ε > 0`.

(Demailly, *Analytic Methods*, Definitions 6.2 and 6.11, Proposition 6.10 and the proof of Theorem 6.17; Lazarsfeld,
I, §2.2, for Kodaira's lemma.)

*Route.*

(a) `h = e^{−ψ}h₀` for a global `ψ ∈ L¹_loc(X)`. Then `c₁(L, h) − c₁(L, h₀) = (i/2π)∂∂̄ψ = d((i/2π)∂̄ψ)` is an exact
current, which vanishes on closed forms by C5.4's sign conventions. C5.4's rank-one curvature comparison gives the
class of `c₁(L, h₀)`.

(b) With `h = e^{−ψ}h₀`, `ψ` is a global quasi-plurisubharmonic function, hence locally integrable (C5.4a–C5.4b).
Moreover `log ‖s‖²_h = log ‖s‖²_{h₀} − ψ`. `lelongPoincareSection` gives the formula for `h₀`, and
`c₁(L, h) = c₁(L, h₀) + (i/2π)∂∂̄ψ`.

(c) Off `V(gⱼ)`, `φ ≥ c·log Σⱼ|gⱼ|² − sup|w| > −∞` near each point. At `x ∈ V(gⱼ)` the means of `φ` over small balls are
at most `c·log sup_{B(x,r)} Σⱼ|gⱼ|² + sup|w| + o(1) → −∞`. `φ(x)` is their limit, because the ball means of a
plurisubharmonic function tend to its value (C5.4a, PDE §3.2a), applied to `φ` plus a local smooth function, so
`φ(x) = −∞` when `c > 0`. For the Lelong numbers: the bounded `w` does not change the `liminf`,
`log Σⱼ|gⱼ|² = log maxⱼ|gⱼ|² + O(1)`, and C5.4e (d) gives `ν(log maxⱼ|gⱼ|², x) = minⱼ 2·ord_x gⱼ`.

(d), degrees. Pull the metric back along `f`. The weights `φ_e ∘ f` are plurisubharmonic on `S` (C5.4a (c)). They are
not `≡ −∞` when `f(S)` is not in the polar set, hence locally integrable. Then (a) on `S`, with `η = 1`, gives
`deg f*L = ∫_S c₁(f*L, f*h) ≥ 0`, the mass of a positive current. For analytically nef `L`, the smooth metrics give
`deg f*L ≥ −(ε/2π)∫_S f*ω` for every `ε > 0`. For a curve `C`, apply this to `f = τ`.

(d), big `L`, by Kodaira's lemma. Take a very ample `A` and a member `D ∈ |A|`. Along sufficiently divisible `m`,
`h⁰(mL)` grows like `mⁿ` while `h⁰((mL)|_D) = O(m^{n−1})`, so `h⁰(mL − A) > 0` for some `m`. Write `mL = A + E` with `E`
effective, and take `h = (h_A ⊗ |s_E|^{−2})^{1/m}`, where `h_A` is the pull-back of a Fubini–Study metric under the
embedding by `A`. With `s_E = f_E e`, its local weights are `(1/m)(log|f_E|² + φ_A)`, so it has analytic
singularities. Its curvature is `iΘ_h = (1/m)(iΘ_{h_A} + 2π[E]) ≥ (1/m)iΘ_{h_A} ≥ εω`.

*Needs:* C5.4 (`CurrentCalculus`, `integralLineBundleChernClass` and the rank-one curvature comparison,
`lelongPoincareSection`, `AnalyticCycleIntegration`); C5.4a, C5.4b, C5.4e; PDE §3.2a (ball means); C1.3 (curvature
conventions); C0.3 (line bundles); C0.6 (`analyticSetGeometry`: finite analytic normalization); C1.9 and C2.2
(algebraicity of line bundles and of their sections on projective manifolds); ComplexKahlerGeometry K3 (analytic
subsets) and §7.2 (K7.2) (Fubini–Study metrics); AlgebraicModuliForArithmeticGeometry §§1.5–1.6 (Hilbert polynomials,
`bigLineBundle`).

### C5.4g The multiplier ideal of a quasi-plurisubharmonic weight

Let `X` be a complex manifold of dimension `n` and `φ` quasi-plurisubharmonic on `X` (C5.4b). Its *multiplier ideal*
`J(φ) ⊆ O_X` is the ideal sheaf of the germs `f` at points `x` such that `|f|²e^{−φ}` is integrable, in a chart and for
Lebesgue measure, on a neighbourhood of `x`. Its zero set is `V(J(φ)) = {x : J(φ)_x ≠ O_x}`. For a singular Hermitian
metric `h` with quasi-plurisubharmonic weights on a holomorphic line bundle (C5.4f), `J(h)` is the multiplier ideal of
its local weights; it does not depend on the frame, since the weights of two frames differ by `log|g|²` with `g`
holomorphic and invertible.

Prove:

(a) if `φ₁ ≤ φ₂ + C` near `x` for a constant `C`, then `J(φ₁)_x ⊆ J(φ₂)_x`; in particular `J(φ + ψ) = J(φ)` for every
bounded `ψ` with `φ + ψ` quasi-plurisubharmonic, so `J(φ)` depends only on the singularity class of `φ`;

(b) `J(c′φ) ⊆ J(cφ)` for real `0 ≤ c ≤ c′`;

(c) `J(φ)_x = O_x` if and only if `e^{−φ}` is integrable near `x`;

(d) for `n ≥ 1`, `V(J(φ))` contains `{x : ν(φ, x) ≥ 2n}` and is contained in `{x : ν(φ, x) ≥ 2}` (Lelong numbers of
C5.4e); and if `ν(φ, x) ≥ 2(n + s)` for an integer `s ≥ 0`, then `J(φ)_x ⊆ 𝔪_x^{s+1}`.

(Nadel 1990; Demailly, *Analytic Methods*, §5, the definition of the multiplier ideal sheaf and Lemma 5.6 (a)–(c),
with a weight half of the one here; after Skoda 1972 (Bull.).)

*Route.* (a)–(c) are immediate from the definition, `φ` being bounded above near every point. For (d), write
`φ = v + ψ` near `x` with `v` plurisubharmonic and `ψ` smooth. Then `J(φ)_x = J(v)_x` by (a) and `ν(φ, x) = ν(v, x)`
(C5.4e), so (d) is Skoda's theorem C5.4e (g)–(i) for `v`: (g) gives `J(φ)_x = O_x` when `ν(φ, x) < 2`, (h) gives
`1 ∉ J(φ)_x` when `ν(φ, x) ≥ 2n`, and (i) is the last clause.

*Needs:* C5.4b (quasi-plurisubharmonic functions); C5.4e (Lelong numbers, Skoda's theorem); C5.4f (singular Hermitian
metrics).

### C5.4h Multiplier ideals of ideals: comparison with algebraic multiplier ideals

(a) Let `X` be a smooth complex algebraic variety, `a ⊂ O_X` a nonzero coherent ideal and `c ≥ 0` rational. On an
open subset of `X^an` where `a` has generators `g_1, …, g_N`, the function `c·log Σ_j|g_j|²` is plurisubharmonic, and
by C5.4g (a) its multiplier ideal does not depend on the generators; these ideals glue to an ideal `J(c·log|a|²)` of
`O_{X^an}`. Prove `J(c·log|a|²) = (algebraicMultiplierIdeal a c)^an`, with AlgebraicModuliForArithmeticGeometry
§9.10's `algebraicMultiplierIdeal`.

(b) *Analytic principalisation.* Let `X` be a complex manifold, `x ∈ X`, and `g_1, …, g_N` holomorphic germs at `x`, not
all zero. Prove: there are a connected neighbourhood `V` of `x` and a proper holomorphic map `π : V′ → V` from a complex
manifold, biholomorphic over `V ∖ V(g_j)`, such that `(g_j)·O_{V′} = O_{V′}(−F)` is invertible, locally generated by a
monomial in holomorphic coordinates, and the support of `F` together with the exceptional set has simple normal
crossings. For such `π`, with `K_{V′/V}` the divisor of the Jacobian determinant of `π`, and for every rational
`c ≥ 0` and every `φ = c·log Σ_j|g_j|² + O(1)` on `V`, prove `J(φ) = π_*O_{V′}(K_{V′/V} − ⌊cF⌋)` on `V`.

(c) With `x` and `g_j` as in (b): if all `g_j` vanish at `x`, the complex singularity exponent of `log Σ_j|g_j|²` at
`x` (C5.4e) is a positive rational number (the log canonical threshold of the ideal `(g_j)` at `x`); if some
`g_j(x) ≠ 0`, it is `+∞`.

(Lazarsfeld, *Positivity in Algebraic Geometry II*, chapter 9; Demailly, *Analytic Methods*, Proposition 5.8 and
Remark 5.9, with Hironaka's principalisation for analytic germs as cited there.)

*Route.* (a) On a principalisation (log resolution) `π : Y → X` of `a` (ResolutionOfSingularitiesCharacteristicZero
§§5.1–5.2), `a·O_Y = O_Y(−F)` with `F` of simple normal crossings support, together with the exceptional divisor.
Analytify. The change of variables
`∫|f|²e^{−φ}dλ = ∫|f ∘ π|²|Jac π|²e^{−φ∘π}dλ`, with `φ ∘ π = c·log|monomial of F|² + bounded` and
`|Jac π|² = |monomial of K_{Y/X}|² × unit`, reduces integrability to monomials, and `∫|z|^{2a}` near `0` in `ℂ` is
finite if and only if `a > −1`. Integrability near `x` is integrability near the compact fibre `π^{−1}(x)`, so
`J(c·log|a|²) = π^an_*O(K_{Y/X} − ⌊cF⌋)^an`. Proper coherent GAGA (C1.9) identifies this with the analytification of
`π_*O_Y(K_{Y/X} − ⌊cF⌋)`, which is the definition of `algebraicMultiplierIdeal a c`.

(b) The principalisation is Hironaka's theorem for analytic germs, cited from its published proof (Hironaka 1964, as
used in *Analytic Methods*, Remark 5.9). The formula for `J(φ)` is then the computation of (a) on `V`.

(c) For rational `t`, by (b) the integrability of `e^{−t·log Σ_j|g_j|²}` near `x` is decided by the integer
multiplicities of `F` and `K_{V′/V}` along the components of `F` that meet `π^{−1}(x)`, so the exponent is rational; it
is positive by C5.4e (k). If some `g_j(x) ≠ 0`, the function is bounded near `x` and its Lelong number is `0`
(C5.4e (k)).

*Needs:* C5.4g; C5.4e; §C-1.1 (scheme analytification); C0 (analytification of coherent modules); C1.9 (proper
coherent GAGA); AlgebraicModuliForArithmeticGeometry §9.10 (`algebraicMultiplierIdeal`);
ResolutionOfSingularitiesCharacteristicZero §§5.1–5.2 (principalisation); ComplexKahlerGeometry K3 (holomorphic
germs).

### C5.4i Regularised maxima and Richberg's approximation

A *regularised maximum* with parameter `η > 0` is a family of smooth functions `M_η` on `ℝ^k`, `k ≥ 1`, each convex on
`ℝ^k` and nondecreasing in each argument, with `M_η(t) = t` for `k = 1`,
`M_η(t₁ + c, …, t_k + c) = M_η(t₁, …, t_k) + c` for constants `c`, `max ≤ M_η ≤ max + η`, and such that an argument at
least `2η` below the maximum of the others may be omitted (Demailly, I.5.18). Prove that one exists for every `η > 0`,
and that `M_η(u_1, …, u_k)` is plurisubharmonic (resp. strictly plurisubharmonic) when the `u_j` are smooth and
plurisubharmonic (resp. strictly plurisubharmonic).

Prove *Richberg's theorem*: let `u` be a continuous strictly plurisubharmonic function on a complex manifold `M`
(C5.4a). For every continuous function `δ > 0` on `M` there is a smooth strictly plurisubharmonic `v` on `M` with
`u ≤ v ≤ u + δ`. (Richberg 1968; Demailly, I.5.18 and I.5.21, pp. 43–44.)

*Route.* Regularised maxima: convolve `max(t₁ + h₁, …, t_k + h_k)` with a product of mollifiers `θ(h_j/η)/η`,
`θ ≥ 0` supported in `[−1, 1]`, of integral one and of mean zero. The (strict) plurisubharmonicity of the composite
follows from the chain rule, from the convexity of `M_η` on `ℝ^k`, its monotonicity in each argument and the
translation rule. Richberg: on a locally finite cover by coordinate balls, local convolutions of `u` (C5.4a (a)) plus
a small multiple of a local strictly plurisubharmonic function are smooth, strictly plurisubharmonic and uniformly
close to `u` on compact sets, `u` being continuous; glue them by regularised maxima, with cut-off corrections whose
Hessians the strict positivity absorbs.

*Needs:* C5.4a (strictly plurisubharmonic functions, convolution).

### C5.4j Smooth regularisation in Kähler classes, with vanishing Lelong numbers, and on Stein manifolds

Prove:

(a) if `X` is a compact complex manifold and `ω` a positive continuous `(1,1)`-form, every `ω`-plurisubharmonic
function (C5.4b) is the limit of a decreasing sequence of smooth `ω`-plurisubharmonic functions (Błocki–Kołodziej
2007, Theorem 1);

(b) let `X` be a compact complex manifold with a Hermitian form `ω`, `γ` a continuous real `(1,1)`-form and
`φ ∈ PSH(X, γ)` with `ν(φ, x) = 0` for every `x ∈ X` (C5.4e). Then there are numbers `ε_k ↓ 0` and smooth functions
`φ_k` decreasing to `φ` with `γ + i∂∂̄φ_k ≥ −ε_kω` (Błocki–Kołodziej 2007, Theorem 2; Demailly 1994, Theorem 1.1,
whose loss is bounded by the Lelong numbers);

(c) on a Stein manifold (C1.5) every plurisubharmonic function is the limit of a decreasing sequence of smooth strictly
plurisubharmonic functions (Fornæss–Narasimhan 1980, Theorem 5.5, p. 65, for Stein spaces).

*Route.* (b) is Błocki and Kołodziej's Theorem 2. For a plurisubharmonic `u` on an open subset of `ℂⁿ` with
vanishing Lelong numbers and a biholomorphic change of chart `F`, the convolution `u ∗ ρ_δ` and the convolution
computed in the other chart, `((u ∘ F⁻¹) ∗ ρ_δ) ∘ F`, differ by a quantity that tends to `0` locally uniformly as
`δ → 0`: the maxima of `u` over balls are convex in the logarithm of the radius (C5.4e (b)), so their increments over
a bounded ratio of radii tend to `0` locally uniformly when the Lelong numbers vanish, and convolutions are compared
with these maxima through spherical means. On finitely many charts with smooth `f_α` such that
`γ ≤ i∂∂̄f_α ≤ γ + εω`, the functions `(φ + f_α) ∗ ρ_δ − f_α`, corrected by small multiples of cut-off functions, are
glued by a regularised maximum (C5.4i); the result is smooth, decreases to `φ` as `δ ↓ 0` and loses at most a
multiple of `εω`. (a) is their Theorem 1: `max(φ, −j)` is bounded and `ω`-plurisubharmonic because `ω ≥ 0`; (b) gives
smooth approximants in `PSH(X, λ_jω)` with `λ_j ↓ 1`, and division by `λ_j` returns to `PSH(X, ω)`. (c) is the
theorem of Fornæss and Narasimhan cited.

*Needs:* C5.4a (convolution); C5.4b; C5.4e (b); C5.4i; C1.5 (`SteinManifold`); PDE §3.2a (sphere and ball means).

### C5.5 Logarithmic structures

The algebraic carrier and its basic API are supplied by CrystallineCohomology
CR.5:log-algebra.1–.4 and CR.5.1, over arbitrary characteristics. On algebraic sites the
names `PrelogStructure`, `LogStructure`, `AssociatedLog`, `LogPullback`, `FineLogChart`,
`DivisorialLog`, `LogSmooth`, `logChartCriterion` and `LogDeRham` below are this roadmap's
names for the supplier's paragraph-level objects (prelog rings, étale log structures,
associated and inverse-image log structures, log charts, divisorial log structures, log smooth
morphisms, the Kato chart criterion and log de Rham complexes), specialized to the sites used
here. Their formulas and checks specify the shared interface, rather than
separate constructions. Complex analytic spaces use the same monoid-sheaf, logification
and log-pullback constructions. Their differentials use the holomorphic cotangent
sheaf and the analytic log-derivation property specified by `AnalyticLogDifferentials`.
This roadmap owns that analytic adapter, `logAnalytification`, the SNC identification
and boundedness of the specialized complex, and `logDifferentialTransitivitySplit`
on the algebraic carrier.

**Analytic cotangent and logarithmic differentials.** Define `AnalyticLogDifferentials`
for a morphism `f : X → S` of fine log complex analytic spaces, retaining nilpotents.
First construct the coherent relative holomorphic cotangent sheaf `Ω¹_hol(X/S)`.
On an absolute germ chart `A = ℂ{z₁, …, z_n}/I`, its presentation is
`(⊕ᵢ A dzᵢ)/(d_hol h : h ∈ I)`, with
`d_hol h = Σᵢ [∂h/∂zᵢ] dzᵢ`; the relative quotient also kills differentials of
functions pulled back from `S`. Prove independence of chart presentations and
compatibility with restriction and analytic base change, using convergent substitution
and the chain rule. On manifolds this is C5.1's holomorphic cotangent sheaf, with its
relative version for a holomorphic map.

For any `O_X`-module sheaf `F`, an analytic derivation is an `f⁻¹O_S`-linear
derivation `D : O_X → F` satisfying the convergent chain rule: in the chart above,
`D([h]) = Σᵢ [∂h/∂zᵢ] D([zᵢ])` for every convergent germ `h`.
Prove that `Ω¹_hol(X/S)` represents these derivations. Define the analytic log
module as the quotient of `Ω¹_hol(X/S) ⊕ (O_X ⊗_ℤ M_X^gp)` by
`d_hol α(m) − α(m) ⊗ m` and `1 ⊗ q` for local sections `q` from `f⁻¹M_S`.
Its pair `(d_hol, dlog)` represents analytic logarithmic derivations: such a `D`
and an additive map `δ : M_X^gp → F` with `Dα(m) = α(m) δ(m)` and
`δ(f⁻¹M_S) = 0`. Its API: this representing property; `dα(m) = α(m) dlog m` for a section `m` of the monoid sheaf; and `dlog(mm') = dlog m + dlog m'`.
Prove coherence, logification invariance, restriction and analytic base change.
Exterior powers carry the holomorphic log de Rham differential, determined by
the holomorphic exterior derivative, `d(dlog m) = 0` and the graded Leibniz rule;
prove that it respects the relations and squares to zero. The ordinary cotangent
carrier represents analytic derivations; unrestricted algebraic derivations of
the analytic structure rings have a different representing module.
(Freitag, *Complex Spaces*, I.2, pp. 2–5, I.6, pp. 16–18, and II.2, pp. 47–48,
for convergent substitution and analytic quotient charts; the presentations and
representing properties follow from the chain rule and quotient relations;
Kato, §§1.7–1.9, pp. 195–196, for the algebraic log relations and exterior
extension; Deligne 1970, I.2.10–2.15, pp. 9–11, and I.2.22, p. 14,
for holomorphic forms and their relative differential.) *Needs:* `ComplexAnalyticSpace`;
`HolomorphicDeRham`; `coherentOperations`; CrystallineCohomology
CR.5:log-algebra.1 (monoid sheaves, logification and log pullback).

**Checks.**

- With trivial log structures on the analytic affine line, the module is
  `O_ℂ dz` and `d_hol(exp z) = exp z · dz`. In the germ ring `A = ℂ{z}`, an
  algebraic derivation into `Frac(A)` can have `D(z) = 0`, `D(exp z) = 1`;
  it fails the analytic chain rule and does not factor through this cotangent sheaf.
- On the nonreduced chart `A = ℂ{z, ε}/(ε²)` with trivial logs,
  `Ω¹_hol(A/ℂ) = A dz ⊕ (A/(ε)) dε`: `dε ≠ 0` and `ε dε = 0`.
  Relative to `ℂ[ε]/(ε²)`, the module is `A dz` and `ε dz ≠ 0`.
- The standard analytic log point over the trivial point has module `ℂ · dlog t`;
  relative to itself the base-monoid relation makes the module zero.

Define and prove `logAnalytification`: for a fine log scheme `X` locally of finite type
over `ℂ`, transport the shared étale monoid sheaf to `X^an` and logify its structure map
along `φ_X`. On an étale chart `P → O_X`, this is the associated analytic log structure
of `P → O_{X^an}`; analytified étale charts are local biholomorphisms, and their descent
identifications make this construction independent of charts. It commutes with log
pullback. For a morphism `X → S` of schemes locally of finite type over `ℂ`, prove
the cotangent isomorphism of `logAnalytification`:
`(Ω¹_{X/S})^an ≅ Ω¹_hol(X^an/S^an)`, compatible with the ordinary derivations.
Use finite algebraic presentations and their holomorphic conormal presentations,
including nonreduced charts. For a morphism of fine log schemes with these underlying
schemes, prove the log-differentials isomorphism of `logAnalytification`:
`(Ω¹_log(X/S))^an ≅ AnalyticLogDifferentials(X^an/S^an)`, carrying `(d, dlog)`
to `(d_hol, dlog)`. On finite charts `Q → P`, apply the ordinary cotangent comparison
and exact coherent analytification to the relation quotient; logification invariance
and chart descent make these maps canonical. Exterior powers and
`DifferentialOperatorAnalytification` identify the algebraic and holomorphic log
de Rham complexes, including their differentials and pullbacks.
For an SNC pair, identify this log structure with the analytic divisorial structure and
the complex with `Ω^•_{X^an}(log D^an)`. Residue along a labelled component puts its
`dlog` factor first: `Res_z(dlog z ∧ η) = η|_{z=0}`. These compare the supplier's
algebraic carrier with the holomorphic analytic carrier (Kato, §§1.3–1.9,
pp. 193–196, for logification, inverse image and the algebraic quotient;
Freitag, I.6, pp. 16–18, and II.2, pp. 47–48, for the analytic chart presentations;
Deligne 1970, II.6.6, pp. 100–101, for local differential-operator analytification;
the cotangent, chart-descent and residue comparisons follow from the presentations).
*Needs:* `AnalyticLogDifferentials`; CrystallineCohomology
CR.5:log-algebra.1–.4 and CR.5.1; `CoherentAnalytification`;
`DifferentialOperatorAnalytification`; §C-1.1
(`complexSchemeAnalytification`, étale local isomorphisms) and §C-1.4 (`snc_exists_polydiscChart`).

**Checks.**

- Trivial log structures compare the algebraic Kähler module with the holomorphic
  cotangent sheaf and `AlgebraicDeRham` with the holomorphic complex. On algebraic
  affines the differential and pullback are `DeRham.complex` and `DeRham.complexMap`;
  on the analytic affine line the transported differential sends `exp z` to `exp z · dz`.
- The standard log point over the trivial complex point has `ℂ · dlog t` in degree one,
  while its identity relative differential module is zero, on both sides of analytification.
- For the SNC coordinate boundary `xy = 0` in the smooth plane, the shared absolute
  log complex has basis `dlog x`, `dlog y`, with
  `Res_x(dlog x ∧ dlog y) = dlog y` and `Res_y(dlog x ∧ dlog y) = −dlog x`.
  These conventions persist in the analytic complex used in C5.6–C5.7.
- For `Spec ℂ[z, ε]/(ε²)` with trivial logs, the cotangent comparison gives
  `A dz ⊕ (A/(ε)) dε` at the origin, where `A = ℂ{z, ε}/(ε²)`; the
  relation `2ε dε = 0` persists and the chart is not replaced by its reduction.

Use the shared prelog carrier as `PrelogStructure T`: a sheaf of commutative monoids `M` with a morphism of sheaves of monoids
`α : M → (O_T, ·)`. Non-units, including `0`, are allowed in the image. On a ring `A` with a chart
monoid `P` this is a monoid homomorphism `P → (A, ·)`, not an additive map and not a map into `Aˣ`.
Morphisms commute with the structure maps. Its API: multiplicative, `α(1) = 1`; morphisms of monoid sheaves compatible with `α`; and restriction to opens (Kato, *Logarithmic structures of Fontaine–Illusie*,
in *Algebraic Analysis, Geometry, and Number Theory* (1989), §1.1, printed p. 192). *Needs:*
CrystallineCohomology CR.5:log-algebra.1, “Prelog rings” and “Étale log structures”
(prelog rings); SchemeAndStackFoundations §1.10 (étale sites of schemes);
Mathlib monoid homomorphisms and sheaves of monoids.

**Checks.**

- The one-element monoid maps its unit to `1`.
- `ℕ → ℂ[z]`, `n ↦ zⁿ`, is a prelog structure on the affine line.
- `ℕ → ℂ`, `n ↦ 0ⁿ` (so `0 ↦ 1` and `n ↦ 0` for `n ≥ 1`) is a
  prelog structure; restricting targets to units would exclude this standard log point.

Use the shared log carrier as `LogStructure T`: a prelog structure for which `α` restricts to an isomorphism
`α⁻¹(O_T^×) → O_T^×` (tested on sections, equivalently on stalks). A morphism of log ringed spaces is a
morphism of ringed spaces with a compatible map from the pulled-back monoid sheaf. Its API: the inverse-image unit map is the stated isomorphism; the trivial log structure `O_T^× ⊆ O_T`; and restriction preserves the unit condition. On a ring the condition reads: every unit has exactly one preimage
(the unit condition of the supplier's étale log structure on the one-point site of the ring, called
the ring log condition below; the standard-point chart map
is `standardLogPoint`) (Kato, §1.2–1.5(2), printed pp. 193–194). *Needs:* CrystallineCohomology CR.5:log-algebra.1,
“Étale log structures” (the unit condition and its geometric-stalk test);
`PrelogStructure`.

**Checks.**

- For the trivial log structure the characteristic monoid
  `M/O_T^×` is the one-element monoid.
- On a field the trivial log structure is its unit group.
- The raw chart `ℕ → ℂ[z]` is not a log structure (it misses the units of
  `ℂ[z]`, namely `ℂ^×`); logification adds them.

The ring log condition on a prelog-ring chart has the API that the map on inverse images of units is
bijective, hence a monoid isomorphism, is invariant under chart isomorphisms, and agrees with the
sheaf condition on a one-point ringed site. The specialization `standardLogPoint` is
`powersHom ℂ 0`; its API evaluates the identity to `1`, every positive exponent to `0`, and
identifies its logification with `ℂˣ × ℕ` (Kato, §§1.2–1.3, pp. 193–194).

**Checks for chart log structures and the standard point.**

- The inclusion `Aˣ → A` satisfies the ring log condition, including the zero ring where its unit
  group and its multiplicative monoid both have one element.
- The raw standard-point chart does not satisfy the ring log condition: the unit `2 ∈ ℂˣ` has no
  preimage. Its logification adds those missing units.
- The projection from `ℂˣ × Multiplicative (ZMod 2)` to `ℂ` maps onto every unit but has two
  preimages for each one, so it fails the ring log condition; surjectivity alone does not suffice.

**Checks for `standardLogPoint`.**

- Exponent `0` maps to `1`; sending every exponent to zero is not a monoid homomorphism.
- Every positive exponent, including `1` and `2`, maps to `0`, so this chart includes non-units.
- Its logification has monoid `ℂˣ × ℕ` and characteristic monoid `ℕ`; logifying it as the
  trivial log structure would lose the nonzero characteristic generator.

Use shared logification as `AssociatedLog`: for a prelog structure `α : M → O_T`, the log structure
`M^a = M ⊕_{α⁻¹(O_T^×)} O_T^×`, the pushout of commutative monoid sheaves (sheafified), with the induced
map to `O_T`. It is left adjoint to forgetting a log structure to its prelog structure. Its API: the canonical prelog map `M → M^a`; prelog maps to a log structure factor uniquely through `M^a`; and logification of a log structure is itself (Kato, §1.3 with the pushout description, printed p. 193). *Needs:*
CrystallineCohomology CR.5:log-algebra.1, “Associated log structures”; `LogStructure`.

**Checks.**

- Logifying the one-element chart gives `O_T^×`, the trivial log
  structure.
- Logifying `ℕ → O`, `n ↦ zⁿ` on a disc gives characteristic monoid `ℕ` at
  `z = 0` and `0` elsewhere.
- A chart whose generators all map to units logifies to the trivial log
  structure.

Use shared inverse image as `LogPullback`: for a morphism of ringed sites `f : T → S` and a log structure `M` on `S`,
`f^*M` is the logification of `f⁻¹M → f⁻¹O_S → O_T`. It is not `f⁻¹M`: units of `O_T` may come from
non-units of `O_S`. Its API: a chart pulls back by composing with the ring map and logifying; and the canonical identity and composition isomorphisms
(Kato, §1.4 and §1.6, printed pp. 193–195). *Needs:* CrystallineCohomology
CR.5:log-algebra.1, “Inverse image log structures”; `AssociatedLog`.

**Checks.**

- The divisorial structure of `z = 0` on a disc pulls back to the trivial
  structure on `{z ≠ 0}`.
- Its pullback to the origin is the standard log point `ℕ → ℂ`, `1 ↦ 0`.
- The pullback of a trivial log structure is trivial.

Use the shared fine-chart carrier as `FineLogChart`. A commutative monoid is integral if it is cancellative (equivalently, it injects
into its group completion `GrothendieckGroup`), fine if integral and finitely generated, saturated if
integral and `x ∈ P^gp`, `nx ∈ P` for some `n ≥ 1` imply `x ∈ P`. A chart for a log structure `M` is a
fine monoid `P` with a map `P → M` whose logification is an isomorphism (kept as data); `M` is fine if
such charts exist étale locally. Fine does not imply saturated. Its API: integral monoids embed in their group completion; the chosen chart logifies to `M`; and fine charts exist étale locally and pull back along `LogPullback`; the monoid conditions are
the supplier's fine and saturated monoid conditions (“Fine monoids”, “Saturated monoids”) (Kato, §2.1–2.5 and §2.9–2.10, printed pp. 197–200, for
integral and fine monoids and charts; Kato does not use saturation, which is recorded here only to
make explicit that nothing below assumes it). For the fine-monoid condition, the API projects cancellation
and finite generation, transports fineness along monoid isomorphisms, and proves fineness of
finite products. For `IsSaturatedSubmonoid`, the API identifies it with
`AddSubmonoid.NSMulSaturated` in the generated subgroup, transports it along group isomorphisms,
and agrees with the supplier's saturated-monoid condition for the multiplicative form of the
submonoid. These use the intrinsic group, rather than any chosen larger ambient group.
*Needs:* CrystallineCohomology CR.5:log-algebra.1, “Integral monoids”, “Fine monoids”,
“Saturated monoids” and “Log charts”; `AssociatedLog`; `LogPullback`; Mathlib `Monoid.FG`, `GrothendieckGroup`.

**Checks.**

- `ℕʳ` is fine and saturated, including `r = 0`.
- The submonoid of `ℤ` generated by `2` and `3` is fine but not saturated
  (`1 ∈ P^gp` and `2·1 ∈ P`, but `1 ∉ P`).
- Saturation is intrinsic: `2ℕ ⊆ ℤ` is saturated in its generated group `2ℤ`, despite
  `2·1 ∈ 2ℕ` and `1 ∉ 2ℕ`. Testing roots in all of `ℤ` would wrongly exclude it.
- The additive monoid `ℕ ∪ {∞}` with `∞` absorbing is finitely
  generated (by `1` and `∞`) but not integral, since `0 + ∞ = 1 + ∞` while `0 ≠ 1`.

Specialize the supplier's divisorial log structure (CR.5:log-algebra.4, “Divisorial log structures”) as `DivisorialLog D` for a smooth scheme `X` with a strict normal crossings divisor `D` and
`j : U = X ∖ D → X`: the subsheaf `M_D ⊆ (O_X, ·)` of functions invertible on `U`. Locally, with
`D = {z₁ ⋯ z_r = 0}`, it is the logification of `ℕʳ → O_X`, `eᵢ ↦ zᵢ`, so it is fine and saturated. Its
API: at an `r`-fold crossing the chart is `ℕʳ`; it is trivial on `U`; and multiplying a local
equation by a unit gives the same structure (Kato, §1.5(1), printed p. 194, and Example 2.5(1), pp. 197–198). *Needs:*
CrystallineCohomology CR.5:log-algebra.4, “Divisorial log structures”; `FineLogChart`;
ResolutionOfSingularitiesCharacteristicZero §6.2 (SNC compactification, SNC boundaries).

**Checks.**

- The empty divisor gives the trivial log structure.
- At a smooth boundary point the characteristic monoid is `ℕ`.
- At the origin of `xy = 0 ⊂ A²` the characteristic monoid is `ℕ²`, not `ℕ`.

On the algebraic side use the logarithmic differentials of CrystallineCohomology CR.5.1, “Logarithmic differentials”: for a morphism of prelog rings `(A, Q) → (B, P)` (structure maps
`α : P → B`, `β : Q → A`), `Ω¹_log = (Ω¹_{B/A} ⊕ (B ⊗_ℤ P^gp)) / R`, where `R` is generated by
`dα(p) − α(p) ⊗ p` for `p ∈ P` and `1 ⊗ q` for `q` in the image of `Q`; write `dlog p` for the class of
`1 ⊗ p`. It carries the universal pair `(d, dlog)` with `dα(p) = α(p) dlog p` and
`dlog(pp') = dlog p + dlog p'`; it glues on the ringed site, is invariant under logification, satisfies
log base change, and is coherent for fine charts of finite type. Its API: maps out classify log derivations; `dα(p) = α(p) dlog p`; and `dlog(pp') = dlog p + dlog p'`, with the supplier's log base-change isomorphism (Kato,
§1.7–1.8, pp. 195–196, and §2.1, p. 197; Qian, arXiv:2103.00106, Proposition 3.6,
pp. 18–19). *Needs:* CrystallineCohomology CR.5.1, “Logarithmic differentials”;
`PrelogStructure`; `AssociatedLog`; `FineLogChart`; Mathlib `KaehlerDifferential`,
`GrothendieckGroup`.

**Checks.**

- For trivial log structures `Ω¹_log = Ω¹_{B/A}`.
- For the standard log point over `ℂ` with trivial structure,
  `Ω¹_log = ℂ · dlog t` although `Ω¹_{ℂ/ℂ} = 0`.
- For the identity of the standard log point the relative module
  is `0`; omitting the base relation `1 ⊗ q` gives `ℂ · dlog t` and fails.

The algebraic quotient and its relation submodule are the supplier's construction.
The log-differentials isomorphism of `logAnalytification` compares them with the quotient
built from the holomorphic cotangent sheaf, through the analytic log-derivation pair. For a chart
`Q → P`, the base relation kills the image of `Q`, not an independently selected subgroup.
On the standard log point it kills `dlog t` for the identity base map, while the trivial
base imposes no such relation (Kato, §1.7–1.8, pp. 195–196).

Use the supplier's log smooth morphisms (CR.5:log-algebra.3, “Log smooth morphisms”) as `LogSmooth`: a morphism of fine log schemes `f : X → Y` is log smooth if its underlying map is
locally of finite presentation and every square-zero lifting problem with an exact closed immersion
(the source log structure is the pullback of the target's) on the left has a solution étale locally on
the test object; log étale if the solution is moreover unique. Fibre products are taken in the fine
category (integralizing when needed). Its API: the lifting property; for strict `f`, log smooth iff smooth; and stable under fine base change (Kato, Definitions 3.1–3.3, pp. 200–201; Proposition 3.8, p. 203, for the strict
case; (2.8), p. 199, for fine fibre products). *Needs:* CrystallineCohomology
CR.5:log-algebra.2–.3, “Log fiber products” and “Log smooth morphisms”; `FineLogChart`;
CrystallineCohomology §CR.5.1, “Logarithmic differentials”; Mathlib `Algebra.FormallySmooth`.

**Checks.**

- The identity of a fine log scheme is log étale.
- With trivial log structures, log smooth is smooth.
- `Spec ℂ[x, y, t]/(xy − t)` with chart `ℕ²` over the base chart
  `ℕ → ℕ²`, `1 ↦ (1, 1)` is log smooth over the `t`-line with its divisorial structure, although its
  central fibre `xy = 0` is singular.

Use the Kato chart criterion of CrystallineCohomology CR.5:log-algebra.3 as `logChartCriterion`: a morphism of fine log schemes `f : X → Y` with a chart `Q → M_Y` is
log smooth if and only if étale locally on `X` there is a chart `Q → P` of `f` such that the kernel and
the torsion part of the cokernel of `Q^gp → P^gp` are finite of order invertible on `X`, and
`X → Y ×_{Spec ℤ[Q]} Spec ℤ[P]` is étale; `f` is log étale if and only if the same holds with the
whole cokernel finite of invertible order. Log smoothness implies that `Ω¹_log(X/Y)` is finite
locally free. No saturation is assumed (Kato,
Proposition 3.4, pp. 201–202, Theorem 3.5, p. 202, with Remark 3.6 and the proof 3.13,
pp. 202–205; Proposition 3.10, p. 203). *Needs:*
CrystallineCohomology CR.5:log-algebra.3, “Kato chart criterion”, and CR.5.1,
“Logarithmic differentials”; `LogSmooth`.

On log schemes specialize the supplier's log de Rham complex (CR.5.1, “Log de Rham complexes”) as `LogDeRham`: for a fine log morphism, `Ω^p_log = Λ^p Ω¹_log` with the differential extending the
universal log derivation by `d(dlog p) = 0` and the graded Leibniz rule; it is a complex of
`f⁻¹O_Y`-modules (`ℂ`-linear in the complex case), with finite locally free terms when `f` is log
smooth. It is bounded when moreover `X` is quasi-compact, since the locally constant rank of
`Ω¹_log` then takes finitely many values; log smoothness alone does not bound it (with trivial log
structures, `⊔_{n ≥ 0} Aⁿ_ℂ` over `Spec ℂ` is log smooth, see the disjoint-union Check of `AlgebraicDeRham`). For
a divisorial structure with SNC boundary it is the classical `Ω^•_X(log D)` generated by the
`dzᵢ/zᵢ` and the remaining `dzⱼ`. Its API: `d(dlog p) = 0`; `d² = 0`; and agreement with `Ω^•_X(log D)` (Kato, §1.9, p. 196,
and Proposition 3.10, p. 203; the agreement with `Ω^•_X(log D)` follows from the chart formula (1.8),
p. 196; Qian, Proposition 3.6, pp. 18–19, uses it over the standard log point). *Needs:* CrystallineCohomology CR.5.1,
“Log de Rham complexes” and “Logarithmic differentials”; `logChartCriterion`;
`AlgebraicDeRham`. Its analytic counterpart is the exterior complex of
`AnalyticLogDifferentials`, identified by the log-differentials isomorphism of `logAnalytification`
and the differential-operator comparison.

**Checks.**

- For a trivial structure it is the ordinary de Rham complex.
- On the log line, `dz = z dlog z` and `dlog z` is closed.
- On the smooth plane with SNC boundary `xy = 0`, `Ω¹_log` is free on `dlog x`, `dlog y`, and `Ω²_log` on
  `dlog x ∧ dlog y`.

Prove `logDifferentialTransitivitySplit`: for morphisms of fine log schemes `X → Y → S` with `X → Y`
log smooth, `0 → f^*Ω¹_log(Y/S) → Ω¹_log(X/S) → Ω¹_log(X/Y) → 0` is exact and locally split, with
`Ω¹_log(X/Y)` finite locally free; no smoothness of `Y → S` is needed. Taking exterior powers over the
standard log point gives the short exact sequence of log de Rham complexes used in C5.7 (Kato,
Propositions 3.10 and 3.12, printed pp. 203–204). *Needs:* CrystallineCohomology CR.5.1, “Logarithmic differentials”; `LogSmooth`;
`logChartCriterion`.

**Checks for `logDifferentialTransitivitySplit`.**

- For an identity `X → X → S`, the last term is zero and the first map is the identity.
- With trivial log structures and `A²_ℂ → A¹_ℂ → Spec ℂ` the sequence splits as
  `ℂ[x,y] dx ⊕ ℂ[x,y] dy`, recovering ordinary smooth cotangent transitivity.
- For the log-smooth node `xy = 0` over the standard log point, the absolute module is
  free on `dlog x`, `dlog y`; the base generator maps to `dlog x + dlog y`, and the
  relative quotient imposes that sum equal to zero. Individual component residues
  are defined on the absolute module and do not descend to this relative quotient.

### C5.6 Regular singular connections and Deligne's Riemann–Hilbert theory

Define `RegularSingular`: an integrable algebraic connection `(E, ∇)` (finite locally free `E`) on a
smooth variety `U` of finite type over `ℂ` is regular singular if for every smooth curve `C` with a map
`C → U`, the pulled-back connection has, at each point at infinity of the smooth completion of `C`, a
lattice on which it has at most a logarithmic pole (Deligne 1970, II.4.1–4.6, printed pp. 85–91).
*Needs:* CrystallineCohomology CR.1.3's ordinary connection carrier; `DivisorialLog`; CrystallineCohomology §CR.5.1, “Logarithmic differentials”;
C4.5 `affineCurveCompletionInterface` on affine curve charts.

The internal order is the curve-condition definition, the analytic `CanonicalLogExtension`, then
the curve/logarithmic-lattice equivalence and compactification independence. The analytic extension
is constructed for every finite-rank complex local system, independently of algebraic regularity.

**Checks.**

- `(O_U, d)` is regular singular on every smooth `U`.
- `d + a dz/z` on `G_m` has logarithmic lattices at `0` and at `∞`.
- `d + dz` on `A¹` is integrable but not regular singular at `∞`
  (in `w = 1/z` it is `d − dw/w²`, a double pole), so integrability does not imply regularity.

Define `CanonicalLogExtension`: for a local system `V` of finite rank on `U^an`, `U = X ∖ D` with `X`
smooth proper and `D` SNC, and a set-theoretic section `τ` of `ℂ → ℂ/ℤ` (for instance
`0 ≤ Re λ < 1`), the unique locally free extension `(Ē, ∇)` of `(V ⊗ O_{U^an}, d)` to `X^an` with
logarithmic poles whose residues along each component of `D` have eigenvalues in `τ`.
The initial bundle and its identification with the horizontal local system use the inverse and
unit of `analyticFlatConnectionLocalSystem`. Local monodromy
along a positive loop is conjugate to `exp(−2πi Res)`: the section `τ` excludes nonzero
integral differences between distinct residue eigenvalues. A matrix equality uses the chosen
fibre identification from the local logarithmic model, with its change-of-frame compatibility.
The extension is exact in `V`; tensor products need integer
shifts of residues, while the unipotent extension (nilpotent residues) is tensor compatible. Choose
logarithms of the commuting local monodromies with eigenvalues in `τ` and twist multivalued flat frames
by the corresponding exponentials; moderate growth glues and characterizes the extension. Its API: residue eigenvalues in `τ`; the conjugacy above, and equality with a retained fibre identification; rank-one scalar `localMonodromy`; strip representatives `residueStripRep`; and uniqueness of an extension with the strip condition (Deligne 1970, II.5.1–5.6, printed pp. 91–96: the choice of `τ` in II.5.3, misnumbered
4.3 in print, and Proposition 5.4, p. 94; the monodromy in Corollary 5.6, p. 96).
*Needs:* `analyticFlatConnectionLocalSystem`; `DivisorialLog`; `AnalyticLogDifferentials`;
`logAnalytification`;
§C-1.4 (`snc_exists_polydiscChart`).

**Checks.**

- With `D = ∅` the extension is `(V ⊗ O, d)` itself.
- Residue `a` has monodromy `exp(−2πia)`.
- Under independent changes of basis on the boundary and nearby fibres, the two matrices
  need not be equal; their conjugacy class is unchanged.
- Residues `3/4` and `3/4` add to `3/2`, whose strip representative
  is `1/2`; so the canonical extension with the strip `[0,1)` is not an unadjusted tensor functor.

Prove the logarithmic-lattice criterion for `RegularSingular`: on a smooth proper compactification
`X ⊇ U` with SNC boundary `D`, the curve condition is equivalent to the existence of a finite locally
free extension of `E` to `X` with logarithmic connection `Ē → Ω¹_X(log D) ⊗ Ē`, and it is independent
of the compactification. Use the analytic `CanonicalLogExtension` of the horizontal local system:
the curve condition makes its identification with `E^an` meromorphic along the boundary, by a
uniform pole bound from Baire category and extension across codimension two; proper GAGA then
algebraizes the lattice and connection. Its API: restriction to an open; pullback along morphisms of smooth varieties; and tensor products and duals (Deligne 1970, II.4.1–4.6, printed pp. 85–91,
and II.5.1–5.9, pp. 91–98, with the replacement proof of II.4.1 in the author's 1971 erratum,
pp. 1–3). *Needs:* the curve-condition `RegularSingular` definition; `CanonicalLogExtension`;
`analyticFlatConnectionLocalSystem`; `DifferentialOperatorAnalytification`;
ResolutionOfSingularitiesCharacteristicZero §6.2 (SNC compactification);
§C1.9 (`properSchemeGagaEquivalence`).

The residue-strip functions also have an elementary API. For `a ∈ ℂ`,
`residueStripRep a = a − floor(Re a)`; prove membership in the half-open
strip and integer difference, and include invariance under integer translation and
idempotence. The imaginary part is preserved. For `localMonodromy a = exp(−2πia)`,
prove integer invariance, nonvanishing and the
addition-to-multiplication law. These are the scalar normalizations of Deligne's residue
construction (II.5.3–5.6, pp. 94–96).

**Checks for residue-strip representatives.**

- At `a = 0` the representative is `0`; at `a = 1` it is again `0`, so the upper boundary is excluded.
- At `a = −1/4` it is `3/4`, with no change in the imaginary part for a non-real residue.
- At `a = 3/4 + 3/4` it is `1/2`, detecting the tensor carry.

**Checks for local monodromy.**

- Residue zero has monodromy `1`, as does every integer residue.
- Residue `1/2` has monodromy `−1`.
- Residue `1/4` has monodromy `−i`; this detects the negative sign in the exponent.

Prove `deligneRiemannHilbert`: for a smooth variety `U` of finite type over `ℂ`, analytification followed
by horizontal sections is an equivalence between the category of regular singular integrable algebraic
connections on `U` and the category of local systems of finite-dimensional complex vector spaces on
`U^an`; it is exact, fully faithful and compatible with tensor products and duals. In particular a
horizontal analytic morphism between regular singular algebraic connections is algebraic. Descent of
such tensors to a smaller field of definition is an additional arithmetic input not supplied here.
Use `analyticFlatConnectionLocalSystem` for the analytic horizontal-section functor, its rank
property, unit and evaluation counit, and its tensor/dual compatibility. On a smooth quasi-projective
`U`, take the canonical logarithmic extension on an SNC compactification
(ResolutionOfSingularitiesCharacteristicZero §6.2), algebraize it and its logarithmic connection by proper GAGA
(`properSchemeGagaEquivalence` and `DifferentialOperatorAnalytification`), and algebraize horizontal
maps by moderate growth; a general `U` is covered by quasi-projective opens (Deligne 1970, II.5.7–5.9
and proof, printed pp. 96–98, with the corrected II.4.1; Caraiani–Scholze, *On the generic part of the
cohomology of compact unitary Shimura varieties*, arXiv:1511.02418v1, §2.3, PDF p. 17, which uses it
on a Hodge-type Shimura variety to make horizontal Hodge tensors algebraic).
*Needs:* `CanonicalLogExtension`; `analyticFlatConnectionLocalSystem`; `relativePoincare`;
`DifferentialOperatorAnalytification`;
§C1.9 `properSchemeGagaEquivalence`; ResolutionOfSingularitiesCharacteristicZero §6.2 (SNC compactification);
SchemeAndStackFoundations §1.1 (gluing of sheaves and quasi-coherent modules along open covers).

Prove `regularSingularDeRhamComparison`: for a smooth variety `U` of finite type over `ℂ` and a regular
singular integrable connection `(E, ∇)` with local system `V = (E^an)^∇`, `H^q_dR(U, (E, ∇)) ≅ H^q(U^an, V)`
for all `q`. For a smooth proper SNC compactification `j : U → X` and a logarithmic extension `Ē` whose
residue eigenvalues are not positive integers, `Ω^•_X(log D) ⊗ Ē → Rj_*(Ω^•_{U^an} ⊗ E^an)` is a
quasi-isomorphism (after analytification); an arbitrary logarithmic lattice need not compute the same
cohomology. On a boundary polydisc expand in Laurent series and contract the negative-exponent part with
the inverses of `k + Res` (available because no residue eigenvalue is a positive integer); then apply
`boundedOperatorHyperGaga` and the coefficient Poincaré lemma (Deligne 1970, Theorem II.6.2, printed
p. 98, and II.6.7–6.10 and proof, pp. 101–105, with II.3.13–3.15, pp. 80–85, for the passage from
logarithmic to meromorphic forms). *Needs:* `deligneRiemannHilbert`; `boundedOperatorHyperGaga`; `LogDeRham`;
`nonempty_sheafSingularComparison`; `analyticFlatConnectionLocalSystem`; `relativePoincare`.

**Checks for `regularSingularDeRhamComparison`.**

- For the trivial connection on `G_m = P¹ ∖ {0, ∞}`, choose `z⁻¹ℂ{z}` at `0` and the
  unshifted lattice `ℂ{w}`, `w = 1/z`, at `∞`. The residues `(−1,0)` meet the comparison
  condition. Both terms of the logarithmic complex are `O_{P¹}(1)` and have no higher
  cohomology. In the global bases `(1,z⁻¹)` and `(dz/z,z⁻¹ dz/z)`, its differential has
  matrix `diag(0,−1)`, giving `H⁰ = H¹ = ℂ`.
- Replacing only the first lattice by `zℂ{z}` gives residues `(1,0)`. Both terms of the
  logarithmic complex are `O_{P¹}(−1)` and have zero cohomology, so its hypercohomology is zero.
- Using `e′ = z⁻¹` as a global frame instead gives residues `(−1,+1)`. Both terms are
  `O_{P¹}` and their global differential is multiplication by `−1` in the basis `dz/z`;
  this logarithmic complex is acyclic despite trivial monodromy at both boundaries.

### C5.7 Curves and the proper logarithmic comparison

Define `CurveLogComplex` for a smooth projective curve `C` over `ℂ`, a reduced finite set `D` of points
and `U = C ∖ D`: the logarithmic complex `Ω^•_C(log D) = [O_C → Ω¹_C(D)]` and the compact-support complex
`Ω^•_C(log D)(−D) = [O_C(−D) → Ω¹_C]`, with `ℂ`-linear differentials. The first computes `H^•_dR(U)`, the
second `H^•_c(U)`, and the inclusion of the second into the first induces the natural map
`H¹_c(U) → H¹(U)`, whose image is the parabolic cohomology. The local logarithmic Poincaré lemma
identifies the first complex with `Rj_*ℂ`. The second is identified with `j_!ℂ` by a local
computation: at `p ∈ D` with coordinate `z`, `d` maps `zℂ{z}` isomorphically onto `ℂ{z} dz`
(`z^{n+1} ↦ (n+1)zⁿ dz`), so the stalk at `p` is acyclic, as is `(j_!ℂ)_p`. Its API: the ordinary complex has terms `O_C`, `Ω¹_C(D)`; the compact-support complex has terms `O_C(−D)`, `Ω¹_C`; and parabolic `H¹` is the image of `H¹_c → H¹` (Grothendieck 1966, Theorem 2, printed p. 97, for the
meromorphic de Rham complex; Deligne 1970, II.6.9–6.10, printed pp. 102–105, for the logarithmic
one; the compact-support identification is the computation just given). *Needs:* `LogDeRham`; `regularSingularDeRhamComparison`;
`affineCurveCompletionInterface`.

**Checks.**

- For `D = ∅` the two complexes coincide with `Ω^•_C`.
- For `U = P¹ ∖ {∞}`, `H¹(U) = 0` and `H²_c(U)` is one-dimensional.
- For `U = P¹ ∖ {0, ∞}`, `H¹(U)` is spanned by `dz/z` and the parabolic `H¹`
  is `0`.

Prove `curveResidueLocalization`: in the setting of `CurveLogComplex`,
`0 → Ω^•_C → Ω^•_C(log D) → ⊕_{p ∈ D} ℂ_p[−1] → 0` is exact with `Res_p(a dz/z) = a` in a local
coordinate `z` at `p`. Its hypercohomology sequence is the de Rham localization sequence. Let `comp`
be the comparison given by `holomorphicPoincare` (`Ω^•_{C^an} ≃ ℂ`) and `CurveLogComplex`
(`Ω^•_C(log D)^an ≃ Rj_*ℂ`), and let the Betti residue `res_B : (R¹j_*ℂ)_p → ℂ` be evaluation on the
positively oriented loop around `p`. The analytified sequence maps to the Betti triangle
`ℂ_C → Rj_*ℂ → ⊕_{p ∈ D} (R¹j_*ℂ)_p[−1]` by `comp` on the first two terms and, on the third, by the
map whose composite with `res_B` is `2πi · Res_p`:
the square

```
H¹_dR(U)      ──Res──→  ⊕_{p ∈ D} ℂ
   │ comp                    │ 2πi
   ↓                         ↓
H¹(U^an, ℂ)  ──res_B──→  ⊕_{p ∈ D} ℂ
```

commutes, that is `res_B ∘ comp = 2πi · Res`, equivalently `Res = (2πi)⁻¹ · res_B ∘ comp`, and the
same factor `2πi` on the residue terms makes the connecting maps into `H²` of the two localization
sequences correspond under `comp`. The factor is the period `∮ dz/z = 2πi` of
the torus period of `HolomorphicDeRham`; the residue convention and the monodromy `exp(−2πia)` are unchanged.
The sum of residues of a global logarithmic form is `0`, compatibly with the trace; and
the pairing between compact-support and ordinary `H¹` induces the nondegenerate pairing on parabolic
`H¹` with the same normalisations (Deligne 1970, II.3.5–3.7, printed pp. 75–78, for the Poincaré
residue, and II.6.10, p. 105, for the identification with `Rj_*ℂ`; Grothendieck 1966, Theorem 2,
printed p. 97; the factor `2πi` is the stalk computation at `p`, where `H¹` of the logarithmic complex
is spanned by `dz/z`). *Needs:* `CurveLogComplex`; `holomorphicPoincare`;
`multiplicativePeriodInterface`; `boundedOperatorHyperGaga`.

**Checks.**

- On a disc around `p` with coordinate `z`, `dz/z` has de
  Rham residue `1` and Betti residue `∮ dz/z = 2πi`, so `res_B ∘ comp = 2πi · Res`; the reversed
  statement `Res = 2πi · res_B ∘ comp` would give `1 = (2πi)²`.
- On `G_m = P¹ ∖ {0, ∞}`, `dz/z` has de Rham residues `(1, −1)` at
  `(0, ∞)` and positive local-loop periods `(2πi, −2πi)`; the positive loop around `∞` (positive in
  `w = 1/z`) is the circle `|z| = R` traversed clockwise.
- On `P¹ ∖ {0, 1, ∞}`, `a dz/z + b dz/(z − 1)` has residues `a`,
  `b`, `−(a + b)` at `0`, `1`, `∞`, which sum to `0`.

Prove `properLogGagaMonodromy`: let `X` be a proper fine log-smooth log scheme over the standard log
point `0^† = (Spec ℂ, ℕ → ℂ, 1 ↦ 0)`. Through
the log-differentials isomorphism of `logAnalytification` and the differential-operator comparison,
analytification compares the hypercohomology of the relative log de Rham complex
`Ω^•_{X/0^†}` with the holomorphic exterior complex of `AnalyticLogDifferentials`
in every degree, and compares the exact
sequence of complexes `0 → Ω^•_{X/0^†}[−1] → Ω^•_{X/ℂ} → Ω^•_{X/0^†} → 0` (absolute log differentials
relative to the trivial base; the first map is `dlog t ∧ −`) together with its connecting endomorphism
`N` of `H^q(X, Ω^•_{X/0^†})`. The exactness comes from `logDifferentialTransitivitySplit`, the terms are
coherent with differential-operator differentials, the complexes are bounded because `X` is proper,
hence quasi-compact, and `boundedOperatorHyperGaga` applies; the sign of
`N` is fixed by the `dlog t ∧ −` map. This is a de Rham statement: no Kato–Nakayama Betti comparison is
claimed (Qian, arXiv:2103.00106, Theorem 1.8, pp. 3–4, and Proposition 3.6 and proof, pp. 18–19).
*Needs:* `LogDeRham`; `logAnalytification`; `logDifferentialTransitivitySplit`; `boundedOperatorHyperGaga`;
`DifferentialOperatorAnalytification`.

### C5.8 Griffiths's residue description of the Hodge filtration of a hypersurface

Prove: let `X = {f = 0}` be a smooth hypersurface of degree `d ≥ 1` in `ℙ^(m+1)_ℂ`, `m ≥ 1`, with
`f ∈ ℂ[X₀, …, X_(m+1)]` homogeneous, let `U = ℙ^(m+1) ∖ X`, let
`Ω₀ = Σ_i (−1)^i X_i dX₀ ∧ ⋯ ∧ dX_i^ ∧ ⋯ ∧ dX_(m+1)` (the factor `dX_i` omitted), let `h ∈ H²(X, ℂ)` be
the image of `integralLineBundleChernClass` of the analytification of `O_X(1)`, and let
`H^m(X, ℂ)_prim` be the kernel of `h ∪ − : H^m(X, ℂ) → H^(m+2)(X, ℂ)`, with the Hodge filtration `F`
of `properPureHodge`. The Poincaré residue `Res : H^(m+1)(U, ℂ) → H^m(X, ℂ)` is the map on
hypercohomology of the residue `Ω^•_(ℙ^(m+1))(log X) → Ω^(•−1)_X`, `dlog z ∧ η ↦ η|_X` for a local
equation `z` of `X` (the convention of `logAnalytification`), read through
`regularSingularDeRhamComparison` for `(O_U, d)` and `properDeRhamBetti` for `X`. For `0 ≤ q ≤ m` and
`P` homogeneous of degree `(q + 1)d − m − 2`, the form `P·Ω₀/f^(q+1)` is a closed algebraic
`(m+1)`-form on `U`; `Res` of its de Rham class lies in `F^(m−q)H^m(X, ℂ)_prim`, and the induced map
from the degree-`((q + 1)d − m − 2)` piece of the Jacobian ring
`ℂ[X₀, …, X_(m+1)]/(∂f/∂X₀, …, ∂f/∂X_(m+1))` to `gr_F^(m−q) H^m(X, ℂ)_prim` is an isomorphism of
complex vector spaces. A negative degree gives the zero piece on both sides. This is Griffiths's
theorem. Batyrev–Cox prove it for quasi-smooth ample hypersurfaces of complete simplicial toric
varieties outside the middle degree; in the middle degree they give an exact sequence whose extra term
vanishes when cup product with the class of the hypersurface maps the ambient cohomology of degree
`m − 1` isomorphically onto that of degree `m + 1`, as it does on `ℙ^(m+1)` (BC, Theorem 10.13 and
Remark 10.14, p. 34).

The section also proves two inputs of its route. On `ℙ^N_ℂ`, `N ≥ 1`, the Euler sequence
`0 → Ω¹ → O(−1)^(N+1) → O → 0` is exact: the first map sends `dg`, for `g` a homogeneous rational
function of degree `0`, to `(∂g/∂X₀, …, ∂g/∂X_N)`, and the second, `(s_i) ↦ Σ_i X_i s_i`, kills that
vector by Euler's identity. Its exterior powers give exact sequences
`0 → Ω^j(k) → O(k − j)^C(N+1, j) → Ω^(j−1)(k) → 0` for `1 ≤ j ≤ N + 1`, where `Ω^(N+1) = 0`. So
`Ω^N ≅ O(−N − 1)`, generated by the form `Ω₀` in `N + 1` variables, and descending induction on `j`,
with the cohomology of `O(n)` of AlgebraicModuliForArithmeticGeometry §1.2, gives Bott's vanishing
`H^i(ℙ^N, Ω^j(k)) = 0` for `i > 0` and `k > 0`, and `H^i(ℙ^N, Ω^j) = ℂ` for `i = j ≤ N`, `0` for
`i ≠ j`. For a smooth divisor `D` of a smooth complex variety `Y`, the residue gives an exact sequence
of complexes `0 → Ω^•_Y → Ω^•_Y(log D) → Ω^(•−1)_D → 0`, with `Ω^•_Y(log D)` as in `LogDeRham`, which
maps `Ω^(≥p)_Y(log D)` onto `Ω^(≥p−1)_D` and satisfies `Res(β ∧ ω) = (−1)^(deg β) β|_D ∧ Res(ω)` for
forms `β` on `Y`; and after analytification the inclusion of `Ω^•_Y(log D)`, filtered by the
truncations `Ω^(≥p)`, into the complex of forms meromorphic along `D`, filtered by pole order (in
degree `k`, poles of order at most `k − p + 1`), is a filtered quasi-isomorphism (Deligne, Théorie
de Hodge II, (3.1.5.2), p. 32, and (3.1.11), p. 34).

Route: `U = D_+(f)` is affine, so `regularSingularDeRhamComparison` for `(O_U, d)` computes
`H^(m+1)(U, ℂ)` by global algebraic forms on `U`, in degree `m + 1` the forms `A·Ω₀/f^k`, and, with
residue `0`, by the hypercohomology of `Ω^•(log X)` on `ℙ^(m+1)`. Let `H` be the class of `O(1)` on
`ℙ^(m+1)`. By the Hodge numbers above and `chernFubiniStudyIntersection` (`∫ H^(m+1) = 1`), the
cohomology of `ℙ^(m+1)` is spanned by the powers `H^j`, `j ≤ m + 1`, none of them zero; `H` restricts
to `0` on `U`, where `f` trivializes `O(d)`; and `X` is connected, since `H¹(ℙ^(m+1), O(−d)) = 0`. In
the long exact sequence of the residue sequence, the restriction `H^(m+1)(ℙ^(m+1)) → H^(m+1)(U)`
therefore vanishes, so `Res` is injective, and the connecting map `δ` sends `1 ∈ H⁰(X)` to a nonzero
multiple of `H`. As `h ∪ Res(α) = ±Res(H|_U ∪ α) = 0`, the image of `Res`, which is the kernel of `δ`
on `H^m(X)` with target `H^(m+2)(ℙ^(m+1))`, zero for `m` odd and a line for `m` even, is
`H^m(X, ℂ)_prim` (for `m` even `h ∪ h^(m/2) ≠ 0`, since `∫_X h^m = d`). The Hodge-to-de Rham
degeneration of `relativeHodgeBundles` over a point, for `ℙ^(m+1)` and for `X`, in the long exact
sequences of the truncated residue sequences, shows that the map from
`H^(m+1)(ℙ^(m+1), Ω^(≥p)(log X))` to `H^(m+1)(U, ℂ)` is injective and that `Res` maps its image onto
`F^(p−1)H^m(X, ℂ)_prim`. For the injectivity, `H^(m+1)(ℙ^(m+1), Ω^(≥p))` is zero unless `m` is odd
and `p ≤ (m + 1)/2`, and then `δ(h^((m−1)/2)) = H^((m−1)/2) ∪ δ(1)` spans it, with `h^((m−1)/2)` in
`F^(p−1)` because `h` has a `(1,1)` curvature representative. By the pole-order comparison and Bott's
vanishing (every term of the truncated pole-order complex has a positive twist), with
`boundedOperatorHyperGaga`, `H^(m+1)(ℙ^(m+1), Ω^(≥p)(log X))` is `H⁰(Ω^(m+1)((m + 2 − p)X))` modulo
`d H⁰(Ω^m((m + 1 − p)X))`.
For `p = m + 1 − q` its quotient by the next step is the degree-`((q + 1)d − m − 2)` piece of
`ℂ[X₀, …, X_(m+1)]` modulo `f` times the degree-`(qd − m − 2)` piece and the image of `d`, which
Griffiths's reduction of pole order identifies with the Jacobian ideal in that degree (`f` lies in it
by Euler's identity), and `Res` carries this quotient isomorphically onto `gr_F^(m−q) H^m(X, ℂ)_prim`
(BC, Theorem 10.6 and its proof, pp. 31–32).
*Needs:* `properPureHodge`; `relativeHodgeBundles`; `regularSingularDeRhamComparison`; `LogDeRham`;
`logAnalytification`; `properDeRhamBetti`; `multiplicativePeriodInterface`;
`integralLineBundleChernClass`; `chernFubiniStudyIntersection`; `boundedOperatorHyperGaga`;
AlgebraicModuliForArithmeticGeometry §1.2 (`ProjectiveBundles.projectiveBundle.projectiveSpaceCechComparison`);
Mathlib `AlgebraicGeometry.Proj.basicOpenIsoSpec`.

**Checks.**

- For a smooth quartic surface (`m = 2`, `d = 4`) the Jacobian ring of four variables has Hilbert
  series `(1 + t + t²)⁴ = 1 + 4t + 10t² + 16t³ + 19t⁴ + 16t⁵ + 10t⁶ + 4t⁷ + t⁸`; the degrees `0, 4, 8`
  (`q = 0, 1, 2`) give `gr_F²`, `gr_F¹`, `gr_F⁰` of `H²(X)_prim` of dimensions `1, 19, 1`, which are the
  Hodge numbers of the primitive cohomology of a K3 surface (`h^(1,1) = 20` less the hyperplane class).
- For a smooth plane cubic (`m = 1`, `d = 3`) the degrees `0` and `3` give `gr_F¹` and `gr_F⁰` of
  `H¹(X)`, each of dimension `1`, the genus, and the Jacobian ring `(1 + t)³` has dimension `1` in
  both degrees.
- For a smooth quadric (`d = 2`) the Jacobian ring is `ℂ` in degree `0`, and the degree
  `2(q + 1) − m − 2 = 2q − m` vanishes only for `q = m/2`: for `m` even `H^m(X)_prim` is one line of
  type `(m/2, m/2)`, and for `m` odd it is zero, as the middle cohomology `H^m` of an odd-dimensional
  quadric is.
- The pole order cannot be lowered: with `f^q` in place of `f^(q+1)` the case `q = 0` would ask for a
  nonzero regular `(m+1)`-form on `ℙ^(m+1)`, and there is none, whereas `H^(m,0)(X)` is nonzero for
  `d ≥ m + 2`.

### Examples (C5.5–C5.7)

- On `P¹`, `dz/z` has residues `1` at `0` and `−1` at `∞`; on `G_m` the ordinary `H¹` is `ℂ`, its
  parabolic part is `0`, and the Betti residue of `comp[dz/z]` at `0` is `2πi` times its de Rham
  residue.
- For the identity of the standard log point the relative complex is `ℂ` in degree `0` and `N = 0`;
  over the standard log point the first map of the transitivity sequence is multiplication by `dlog t`.
- The semistable chart `xy = t` is log smooth with a singular central fibre, and the chart
  criterion does not require saturation.

### Dependencies

C0–C4; §§C-1.1–C-1.4/C1.9; AlgebraicModuliForArithmeticGeometry Layers 1–3 and §9.10
(`algebraicMultiplierIdeal`, for C5.4h); ResolutionOfSingularitiesCharacteristicZero Layers 1–6 (resolution and SNC
compactification);
SchemeAndStackFoundations (Layer 1, Layer 2 including §§2.19–2.20, §4.12, Layer 5); TauCetiRoadmap.DifferentialGeometry (Layers 0–2,
5, 8, 9 and 12); ComplexKahlerGeometry K3–K4 (with §4.5, K4.P), K5a–K5b.1, K6.1 and §7.2 (K7.2);
TauCetiRoadmap.SmoothBundlesConnections (B1.5, B6.2); TauCetiRoadmap.AlgebraicTopology (Stages 6 and 8); TauCetiRoadmap.PDE (Lanes A,
D and E; §§3.2a and 3.4a); TauCetiRoadmap.AlgebraicVectorBundles (L0C);
CharacteristicClasses C1.5, C3, C4.1–C4.2; TauCetiRoadmap.ComplexHessianEquations (§§5.4 and 7.1);
TauCetiRoadmap.JacobianChallenge (Layer C);
Tau Ceti `TauCeti.Hodge.HodgeStructureOn`, `TauCeti.Hodge.Conjugation`,
`TauCeti.Topology.subsingleton_H_succ_of_isFlasque`, `TauCeti.deRhamCohomology`, the smooth-form,
type and `∂̄` API of *Exact supplier contracts* (`TauCeti.SmoothForm`, `TauCeti.SmoothForm.IsOfType`,
`TauCeti.SmoothAlmostComplexStructure.delBar`) and the Poincaré homotopy operator
`TauCeti.poincareHomotopy` (`TauCeti.poincareHomotopy_apply`, `StarConvex.contDiffOn_poincareHomotopy`,
`StarConvex.extDeriv_poincareHomotopy`); Mathlib Kähler differentials, exterior powers,
derivations, monoids and group completions, `circleIntegral`, `UpperSemicontinuous`, `EReal`, distributions
and convolution. C5.8 also uses Mathlib's
`AlgebraicGeometry.Proj.basicOpenIsoSpec`.

## Layer C6: Stratified topology, Riemann existence and Artin comparison

Use `complexSchemeAnalytification` from §C-1.1 on
finite-type complex schemes (locally of finite type in §C6.2 and for the base of §C6.5's
direct-image clauses), and write `T_X` for its
underlying topological space. This layer
owns the finite-stalk sheaf/native-local-system dictionary and constructible coefficients,
finite-cover equivalence, comparison-site morphism
and finite/adic Artin equivalences on that analytic carrier. Its algebraic coefficient and
operation suppliers are EtaleCohomologyFoundations §§F.0–F.4 and
EnhancedDerivedSheaves’ generic enhancement; coherent `O_X`-modules and de Rham complexes
retain the comparisons of C0–C5. The nearby-cycle and inertia compatibility of
LefschetzPencilsAndVanishingCycles §0.8a consumes these general equivalences.

### C6.0 Stratified topology of complex algebraic schemes

**Stratified topology of complex algebraic schemes — `complexAlgebraicTopology`.**
For separated finite-type `X/ℂ` and any prescribed finite algebraic stratification, construct
a finite compatible triangulation of `T_X`: a homeomorphism from a union of open simplices
in a finite simplicial complex, with each stratum a union of those simplices. In the proper
case the union is a finite subcomplex, giving a compact finite-polyhedron model of the reduced
carrier. No smoothness, irreducibility or reducedness is required for the topological theorem.
Prove that `T_X` is Hausdorff, locally compact, second countable, paracompact, locally
contractible and locally path-connected, has finite cohomological dimension for finite
coefficients, and is homotopy equivalent to a finite CW complex. Finite CW type means a
homotopy equivalence, not compactness of `T_X`.

Use `TauCeti.IsSemialgebraic` and its Boolean, product and polynomial inverse-image API,
and `TauCeti.IsSemialgebraicOn` for maps. Consume RealAlgebraicGeometry's cell and projection
theory and AffineMorseLefschetz Layer 5 (A4.1), §5.1 `finite_semialgebraic_triangulation`:
for a compact semialgebraic `S` and finitely many semialgebraic subsets of `S`, closed or not,
its output is a finite simplicial complex `K` and a semialgebraic homeomorphism `|K| ≅ S` under
which each marked subset is a union of open-simplex images. Its compatible subdivision maps
realize the identity on `S` and preserve the marked unions. The dimension comparison is that
section's API; no locally finite duality or Lefschetz application is consumed.

Construct here the extension to noncompact semialgebraic sets with finitely many locally
closed strata. Embed the set by a bounded semialgebraic homeomorphism onto its image (for
example `x ↦ x/√(1+|x|²)` on `ℝᴺ`), take the compact closure of the image, and apply §5.1 to
it with the image and each stratum as marked subsets, so that each is a union of open
simplices. Retain the ambient finite complex and the selected open
simplices, rather than asserting that this union is compact. Construct common compatible
refinements, with realization homeomorphisms over the original space and subdivision maps
on cochains commuting with stratum restrictions. Pass from affine algebraic charts in
`ℂⁿ = ℝ²ⁿ` to separated schemes by finite gluing: identify chart-overlap maps with the
algebraic coordinate changes, refine on the overlaps, and prove that the resulting realization
maps glue to a homeomorphism over `T_X`. Prove cover/refinement independence and the finite
CW and finite-cohomological-dimension consequences used by Artin comparison. For arbitrary finite-type `X`
use finite affine covers to prove local compactness, local contractibility and local path
connectedness, and also second countability and finite cohomological dimension via the
finite-cover cohomology bound. Hausdorffness, global triangulation and the preceding global
finiteness package are asserted for separated `X`.

*Source:* Hironaka, *Triangulations of algebraic sets*, Proc. Sympos. Pure Math. 29 (1975),
165–185; Bochnak–Coste–Roy, *Real Algebraic Geometry*, §9.2, Theorem 9.2.1
(triangulation compatible with a finite family); SGA 1 XII §§1–3 for analytification's
local topology and separatedness.
*Needs:* §C-1.1; the pinned semialgebraic carriers;
RealAlgebraicGeometry Layers 3, 6; AffineMorseLefschetz Layer 5 (A4.1), §5.1
`finite_semialgebraic_triangulation`; AlgebraicTopology's simplicial and CW topology. The
bounded embedding of noncompact sets, algebraic chart gluing, common refinements and
finiteness consequences just specified are constructed here.

**Checks.**

- A nodal complex curve is locally contractible at its singular point.
- `A¹_ℂ` has the homotopy type of a point despite being noncompact; its finite ambient
  triangulation selects open simplices, not a compact realization of the whole ambient complex.
- On `P¹` stratified by `{0}`, `{∞}` and `ℂ*`, the point strata are subcomplexes and the
  open stratum `ℂ*` is a union of open simplices of the same marked triangulation, although it
  is not a subcomplex; a triangulation compatible only with closed marks would not realize it
  without a further difference step. The two affine charts have
  inversion as overlap map; their compatible refinement maps realize that same identification.
- The affine line with doubled origin has the stated local topology and is not Hausdorff.

### C6.1 Local-coefficient and constructible topological cohomology

**Local-coefficient and constructible topological cohomology — `topologicalCoefficientComparison`.**
For finite commutative `Λ`, build the category of finite `Λ`-local systems as locally
constant topological module sheaves. On locally path-connected, semilocally simply connected
spaces identify it with `FiniteModuleLocalSystem Λ T`, the finite-stalk full subcategory of
`TauCeti.LocalCoefficientSystem Λ T`, not a separate functor carrier. The unit/counit identify
the actual sheaf stalk at each vertex with `L.obj x` and match path maps with native
`transport`; use a basepoint only for a based representation statement. Supply stalks,
pullback, finite limits/colimits, extensions, tensor, dual and path-change coherence using
the native constant/evaluation/monodromy and identity/composition/homotopy pullback maps.

Consume AlgebraicTopology Stage 6.1's direct coefficient complex: in degree `n` it is
`∏_σ L.obj(σ(v₀))`. Its first face term is transported from `σ(v₁)` back to `σ(v₀)`
by the inverse of the native first-edge transport; the other face terms keep `v₀` and the
alternating signs. The supplier owns the square-zero, pullback, homotopy, pair, excision,
Mayer–Vietoris and tensor-paired cup identities. Its comparison with the pinned Hom-from-
twisted-chains complex identifies cochains for the dual system with that Hom complex;
identifying direct `L` with a double dual requires a displayed reflexivity isomorphism.
No projectivity or reflexivity is imposed on finite coefficients here or in Artin comparison.
For constant coefficients consume C5.1's `SmallSingularCochains` and `nonempty_sheafSingularComparison`
and Tau Ceti's ordinary singular complex and cup product.

On locally contractible paracompact spaces construct the sheaf resolution by direct
small local cochains using C5.1’s neighbourhood nestings: trivialize the local system on
small opens, use the constant resolution there, and glue using its actual transport maps. Prove the augmentation preserves
vertex fibres, local exactness, acyclicity and the quasi-isomorphism from the supplier's
all-singular direct complex to global sections. This gives the natural derived sheaf/singular
comparison for these local systems. C6.1 owns this sheaf/native-functor dictionary and
resolution on this domain; AlgebraicTopology Stages 2.6 and 6.1 own generic coefficient
functors and direct cochains. Apply the bridge to the analytic carrier and constructible strata.
For a finite triangulation compatible with a finite constructible stratification, construct
stratified cochains using the sheaf's restriction
and specialization maps, and prove their derived comparison with sheaf cohomology for
bounded constructible complexes. These coefficients need not be locally constant across
strata. Prove compatibility with restriction and finite open-cover descent; the local-system
resolution and descent also give ordinary comparison on the possibly non-Hausdorff `T_X`
of a finite-type complex scheme using its finite affine cover.

On locally compact Hausdorff spaces construct the topological compact-support theory here.
For an open inclusion `j : U ↪ X`, extension by zero `j_!` is the pinned Tau Ceti left adjoint
to open restriction on the preorder site of opens (`SheafExtensionByZero`), which is exact;
prove its stalks (`F_x` on `U`, zero off `U`), its section formula (sections of `F` over
`V ∩ U` whose support is closed in `V`), restriction, composition for nested opens, base
change along open inclusions and coefficient maps, keeping `j_!`, `j^*` and `j_*` distinct.
Construct c-soft resolutions from module-linear injective or flabby resolutions, prove that
compact-support sections lift along them and that extension by zero to the one-point
compactification `X⁺` is section-acyclic; define `RΓ_c(X, −)` through c-soft resolutions and
prove `RΓ_c(X, F) ≅ RΓ(X⁺, j_!F)` for `j : X ↪ X⁺` (including compact `X`, where
`RΓ_c = RΓ`, and `X = ∅`), `RΓ_c(U, F|_U) ≅ RΓ_c(X, j_!F)` for an open `U`, and the
localization triangle `RΓ_c(U, F|_U) → RΓ_c(X, F) → RΓ_c(Z, F|_Z)` for the closed
complement `Z`, with its actual restriction and extension maps and boundary signs. No
paracompactness of `X` is inserted. These are the canonical sheafified extension by zero and
derived compact-support functor. Hyperfunctions HF3a states the same constructions, with
`f_!`, proper base change and the projection formula, for sheaves of `ℂ`-modules on
finite-dimensional locally compact Hausdorff spaces; this variant is for sheaves of modules
over an arbitrary commutative ring without finite-dimensionality, and on finite-dimensional
spaces with `ℂ`-coefficients prove that the two agree, including their localization
triangles.
For locally proper separated continuous maps between such spaces that are also paracompact
and locally contractible, construct `Rf_!` here with composition, proper agreement, base
change and the open/localization specializations above. On the finitely triangulated
constructible domain prove comparison with compactly supported stratified cochains and,
for local systems, compact singular cochains. On finite-dimensional locally finite Hausdorff
CW pairs prove the compact-support sheaf/singular bridge here: identify the latter map with
the comparison from c-soft derived compact-support sections to CharacteristicClasses C1.2a
S0–S4's compact-relative singular cochains, through C5.1's constant resolution and
AlgebraicTopology's supported cellular comparison, including the actual augmentations and
compact-support enlargement maps. Compare pair triangles under S5's controlled-collar
hypotheses and retain their connecting signs and coefficient naturality.
The complexes are bounded with finite cohomology over `Λ`; they are perfect when the
coefficient complex has a uniform finite Tor interval at its stalks. All maps retain
coefficient change, cup/external products and coherent finite group actions.

*Source:* Dimca, *Sheaves in Topology*, §§2.1–2.5, §3.2 and §4.1 (local systems,
proper supports and constructibility); Sella, Theorem and Lemma 0.1, pp. 2–4, for the
constant ordinary resolution used in C5.1; Hatcher, §3.H, printed pp. 333–334, for direct
local cochains. The transport-preserving sheaf equivalence, local-system resolution and
stratified cochain construction are the extensions specified here.
*Needs:* §C6.0; the native `TauCeti.LocalCoefficientSystem` and its finite-stalk restriction;
AlgebraicTopology Stages 2.6 and 6.1; UniversalCovers Stages 0–2 (cover classification over the fundamental groupoid); C5.1; the singular suppliers
in *Exact supplier contracts*; EnhancedDerivedSheaves §§0.1–0.4 on topological
module sheaves, including `ClassicalDerived.tensorHom` and `ClassicalDerived.functorCoherence`;
Tau Ceti `TauCeti.CategoryTheory.SheafExtensionByZero` (the exact left adjoint `j_!`);
SchemeAndStackFoundations §§2.1–2.2 (injective and flabby resolutions, Čech comparison);
Hyperfunctions HF3a (the `ℂ`-module case, for the identification); CharacteristicClasses
C1.2a S0–S5; AlgebraicTopology's supported cellular comparison.

**Checks.**

- A rank-one `𝔽₃`-local system on `ℂ*` with monodromy `−1` is retained as a nonconstant
  object; its degree-zero global sections are zero.
- On `ℂ*`, a rank-one `𝔽₅` system with positive-loop transport `2` has dual transport
  `3 = 2⁻¹`. The sheaf/native unit identifies transport `2` itself, while direct cochains'
  first-face term uses the reverse-edge transport `3`. Testing just the vanishing cohomology
  groups would not distinguish the two systems.
- Constant coefficients retain C5.1's augmentation and the ordinary singular cup product.
- On a point, the finite nonprojective module `ℤ/2` over `ℤ/4` has direct degree-zero
  cochains and sheaf sections equal to that module, and higher cohomology zero; the comparison
  requires no projectivity. It does not replace the coefficient module by its dual.
- A skyscraper at a closed point uses its point stratum and has no local-system extension
  across that point as a locally constant sheaf.
- For `j : (0,1) ↪ ℝ`, `j_!Λ` has zero stalk at each endpoint. Its compact-support
  comparison uses the extension functor and the localization triangle constructed here,
  rather than a local-system extension over the endpoints: for `(0,1) ⊂ [0,1]` with closed
  complement `{0,1}`, the triangle gives `H⁰_c((0,1), Λ) = 0` and `H¹_c((0,1), Λ) = Λ`, the
  cokernel of the diagonal `Λ → Λ²`, whereas `H¹((0,1), Λ) = 0`.
- On the oriented interval pair `([0,1],{0,1})`, the compact-support bridge and the singular
  comparison send the relative fundamental interval to boundary `[1]−[0]`; every coefficient
  map preserves this sign and the connecting map.
- On a point, `ℤ/2` over `Λ = ℤ/4` has bounded cohomology but is not perfect.

### C6.2 Riemann existence for complex schemes locally of finite type

**Riemann existence for complex schemes locally of finite type — `riemannExistence`.**
For every scheme `X` locally of finite type over `ℂ`, analytification induces an equivalence
between finite étale `X`-schemes and finite topological covering spaces of `T_X`. Include
singular, nonreduced, disconnected, nonseparated and non-quasi-compact `X`. Construct full faithfulness and essential surjectivity
by finite-cover analytic algebraization, building extension across compactification
boundaries, finite analytic algebras, and descent to singular charts as needed for that
construction. Glue the affine-local equivalences over an arbitrary, possibly infinite, affine
open cover: full faithfulness is local on `X`, and finite étale covers and finite topological
covers both glue along open covers. The local topology of §C6.0 applies on the finite-type
opens. Use the existing analytification functor and UniversalCovers' topological covering API (Stages 0–2).

The equivalence commutes with pullback, fibre products, disjoint unions and connected
components (for a finite étale `Y → X`, the components of the cover `T_Y` correspond to those of
`Y` through §C4.5 `analyticConnectednessComparison` applied to `Y`), identifies Galois covers and
deck groups, and identifies finite lisse
`Λ`-sheaves with finite topological local systems. For a connected nonempty `X`, `T_X` is connected
by the same target, and for a
chosen complex point identify the étale fundamental group with the profinite completion
of the topological fundamental group, using the same fibre functor and deck-action
convention. Unbased and disconnected statements use groupoids; identity and composite
path changes, tensor operations and coefficient changes commute with this equivalence.

*Source:* SGA 1 XII, Théorème 5.1, retyped p. 251, stated there for `X` locally of finite type
over `ℂ`, with Proposition 2.4 and Corollary 2.6 (retyped pp. 243–244) for components and §3 for
finite/étale analytification.
*Needs:* §C-1.1; §§C6.0–C6.1; §C4.5 `analyticConnectednessComparison`;
EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2 / `VanishingCycles.finiteEtaleGaloisCategory`,
`VanishingCycles.constructibleEtale`; UniversalCovers Stages 0–2; the coherent algebraization tools
of C0–C2 and C4 for the finite-cover analytic algebraization constructed in this target.

**Checks.**

- `z ↦ zⁿ` on `ℂ*`, `n ≥ 1`, gives the cyclic degree-`n` cover and its cyclic deck group.
- A nilpotent thickening induces the same finite-cover category on both sides.
- A disconnected finite cover retains its components and their fibrewise cardinalities.
- On `X = ⊔_{n≥1} G_m`, locally of finite type and not quasi-compact, the cover that is
  `z ↦ zⁿ` on the `n`-th copy is finite étale of unbounded degree and corresponds to the
  topological cover with `n`-point fibres over the `n`-th component of `T_X`. A finite-type
  hypothesis would exclude this `X`, and a notion of finite cover with globally bounded degree
  would exclude this cover.

### C6.3 Finite-level Artin comparison for constructible coefficients

**Finite-level Artin comparison for constructible coefficients — `artinComparison`.**
For every `X : Scheme.{u}` of finite type over `ℂ`, finite commutative `Λ : Type u` and
`K ∈ Dᵇ_c(X_ét,Λ)`, construct
the site morphism `ε_X : (T_X)_lh → X_ét` by analytifying étale maps as local
homeomorphisms. The small local-homeomorphism site with jointly surjective covers has
the same sheaf category as the open-set site of `T_X`; prove and use this equivalence.
Define `K^an = ε_X^*K`, preserving stalks, finite lissity and constructibility.
Its derived tensor and coefficient-change maps retain the Tor bounds needed to stay
bounded; dual comparisons carry the supplier's perfect-source hypotheses. The unit of
`ε_X^* ⊣ Rε_{X*}` gives the canonical comparison artinComparisonMap X K :
`RΓ_ét(X,K) → RΓ(T_X,K^an)`, specified at the end of this section; `artinComparison` is the
statement that this named map is an isomorphism (`IsIso`) in the derived category of
`Λ`-modules, natural in `X` and `K`, so that its lift to the enhancement is an equivalence.
No smoothness, properness or separatedness hypothesis is imposed on `X`.

Prove comparison through elementary fibrations. Construct `U ⊂ Ubar → S` with
`Ubar → S` a smooth projective relative curve with geometrically connected fibres and
`Ubar ∖ U → S` finite étale with nonempty fibres. For every point of a positive-dimensional
smooth complex variety of dimension `d`, build a Zariski neighbourhood admitting such a
fibration over a smooth base of dimension `d−1`: supply the projective embedding,
normalization, generic projection, shrinking and boundary arguments. Dimension zero
is the separate point/finite-disjoint-union base case. For finite lisse coefficients
prove degree-zero/one fibre and higher-direct-image comparison, higher vanishing and
monodromy agreement. Leray and dimension induction give the smooth lisse comparison.
Noetherian stratification, finite direct images, localization and induction give the
constructible case. Use bounded truncations to export this comparison on `Dᵇ_c`.
Its restriction to `Dᵇ_ctf` is the same canonical map; arbitrary truncations are not
asserted to remain ctf. The ctf restriction supplies the Tor-sensitive tensor/Künneth,
relative and adic interfaces below, with their stated additional hypotheses.

Supply ordinary singular corollaries for finite local systems and constant finite abelian
groups from the ambient `Dᵇ_c` theorem and C6.1, viewing a finite abelian `A` as a finite
`ℤ/n`-module for an annihilator `n`; this does not assert finite Tor dimension over `ℤ/n`.
State the comparison and its inverse, and coherent compatibility with coefficient maps,
localization and its connecting morphisms, twists and finite group actions throughout
`Dᵇ_c`. Cup/external products, ordinary Künneth and derived coefficient reduction retain
the supplier's Tor and boundedness hypotheses. These maps agree on the ctf restriction.

*Source:* SGA 4 XI §3, Définition 3.1 and Proposition 3.3, p. 549 (elementary fibrations
and their existence), XI §4, Théorème 4.4 and Variante 4.6, pp. 552–553 (the comparison for
smooth schemes), and XVI §4, Théorème 4.1, p. 638 (comparison of direct images);
Milne, *Lectures on Étale Cohomology*, §21, Theorems 21.1, 21.5, Definition 21.7 and
Proposition 21.8, pp. 130–134, for the smooth induction.
*Needs:* §§C6.0–C6.2 and §C-1.1;
EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3 (the constructible/ctf categories, cohomology, base-change,
local-acyclicity, fibre-transport, dimension, finiteness and ordinary Künneth contracts above);
SchemeAndStackFoundations §§2.1–2.2 (site functors and Leray);
EnhancedDerivedSheaves §§0.1–0.4 and EtaleCohomologyFoundations §0.7 / `ClassicalAlgebraic.supportLocalization`.
Its localization and finite-open Mayer–Vietoris use étale module coefficients.

**Checks.**

- On `G_m`, `H¹(ℤ/n) = ℤ/n`; with `ζ_n = exp(2πi/n)` the Kummer class of the coordinate
  evaluates as `1` on the positive loop through the root-of-unity coordinate.
- A singular finite-type complex scheme is admitted without choosing a manifold structure.
- On `Spec ℂ` with `ℤ/2` coefficients the comparison is the canonical identity in degree zero.
- On `Spec ℂ`, take `Λ = ℤ/4` and `K = (ℤ/2)[0]`. The periodic free resolution with
  differential multiplication by `2` gives `Tor_i^Λ(ℤ/2,ℤ/2) = ℤ/2` for every `i ≥ 0`.
  Thus `K` lies in `Dᵇ_c` and comparison is the identity, while `K` is outside `Dᵇ_ctf`.
- The constant group `ℤ/2 ⊕ ℤ/4`, viewed over its annihilator ring `ℤ/4`, also lies outside
  ctf and is covered by the ambient theorem and its singular corollary.
- On `G_m = Spec ℂ[z, z⁻¹]` take `Λ = ℤ/n` with `n ≥ 3` and `K = Λ(1)`, which is `μ_n` by
  EtaleCohomologyFoundations §F.0.3. Both `H¹_ét(G_m, Λ(1))` and `H¹(ℂ*, μ_n)` are free of rank
  one over `ℤ/n`, so isomorphisms between them exist and are not unique: the negative of one is
  another. In degree one artinComparisonMap sends the Kummer class of the coordinate `z` to the
  class of the topological `μ_n`-torsor of `n`-th roots of `z`, whose transport along the
  positive loop is multiplication by `exp(2πi/n)`. The negated isomorphism sends it to the class
  with transport `exp(−2πi/n) ≠ exp(2πi/n)`. So the comparison on `G_m` is the canonical map,
  which a statement of the form `Nonempty (_ ≃ _)` would not determine; in degree zero both
  sides are `μ_n(ℂ)` and the map is the identity.

**The comparison as `IsIso` of a named unit map.** The carriers are those of *Conventions*,
Universes: `X : Scheme.{u}` over `Spec (CommRingCat.of (ULift.{u} ℂ))` and `Λ : Type u`. The
étale side is EtaleCohomologyFoundations' carrier `Sheaf X.smallEtaleTopology (ModuleCat.{u} Λ)`,
`D(X,Λ)` is Mathlib's `DerivedCategory` of it, and `K` satisfies that roadmap's §F.1 object
property for `Dᵇ_c` (bounded with constructible cohomology sheaves). The topological side is
`Sheaf (Opens.grothendieckTopology T_X) (ModuleCat.{u} Λ)` on the `TopCat.{u}` space `T_X`, so
both sides live in one universe and no lift occurs in the statement. The pullback `ε_X^*` is exact
and induces `D(X,Λ) ⥤ D(T_X,Λ)` through Mathlib's `CategoryTheory.Functor.mapDerivedCategory`;
its right adjoint `Rε_{X*}` and the derived adjunction come from EnhancedDerivedSheaves §§0.1–0.4.
Define etaleAnalyticUnit X K : `K ⟶ Rε_{X*} ε_X^* K`, the unit of that adjunction in `D(X,Λ)`,
and artinComparisonMap X K : `RΓ_ét(X,K) ⟶ RΓ(T_X, ε_X^* K)`, the image of the unit under
`RΓ_ét` followed by the canonical isomorphism `RΓ_ét ∘ Rε_{X*} ≅ RΓ(T_X, −)`. The headline
`artinComparison` is `IsIso (artinComparisonMap X K)` for every `K` in `Dᵇ_c`. Applied to the
affine étale `U → X`, which are of finite type over `ℂ` and form Mathlib's dense subsite
`AlgebraicGeometry.Scheme.AffineEtale`, it is equivalent to `IsIso (etaleAnalyticUnit X K)`.
The degree-`q` comparison of cohomology groups is the map induced by artinComparisonMap X K. For a
sheaf `F` in degree zero, after forgetting to abelian groups, it is the map on Mathlib's `Sheaf.H`
given by `CategoryTheory.Abelian.Ext.mapExactFunctor` of the exact functor `ε_X^*`, which sends
the constant sheaf to the constant sheaf. The inverse comparison is `CategoryTheory.inv` of the
named map, or `CategoryTheory.asIso` where an isomorphism is required. Neither this theorem nor its singular corollaries nor the compact-support,
relative and adic comparisons of §§C6.4–C6.6 is stated as `Nonempty (_ ≅ _)`, as an existential
over isomorphisms, or through an isomorphism recovered by `Classical.choose`; in those sections an
exchange map being an equivalence means `IsIso` of that named map, built from the same adjunction.
An abstract isomorphism between the
two sides carries no class, product, trace or connecting map, while Kummer, Chern and cycle
classes, traces and monodromy are transported along this one map. (SGA 4 XVI §4, for the
comparison morphism induced by the morphism of topoi `ε_X`.)
*Needs:* §C-1.1 (universe-`u` analytification); EtaleCohomologyFoundations Conventions and §F.1
(the étale carrier, `D(X,Λ)` and the `Dᵇ_c` object property); EnhancedDerivedSheaves §§0.1–0.4
(derived adjunction); Mathlib `AlgebraicGeometry.Scheme.smallEtaleTopology`, `DerivedCategory`,
`CategoryTheory.Functor.mapDerivedCategory`, `Opens.grothendieckTopology`, `CategoryTheory.IsIso`.

### C6.4 Compact-support Artin comparison

**Compact-support Artin comparison — `artinComparisonCompactSupport`.**
For separated finite-type `X/ℂ`, finite commutative `Λ` and `K ∈ Dᵇ_c(X_ét,Λ)`,
construct the canonical equivalence
`RΓ_c,ét(X,K) → RΓ_c(T_X,ε_X^*K)` using EtaleCohomologyFoundations §§G.1–G.3's compactifications,
proper analytic comparison and the exchange with topological `j_!`. Prove independence
of compactification by the refinement comparisons and their cocycle. The same exchange is an
equivalence for every `K ∈ D⁺(X_ét,Λ)`, constructible or not, by the proper comparison on the
compactification for an arbitrary torsion sheaf and the exchange with `j_!` (SGA 4 XVI
Théorème 4.1(i), p. 638, and XVII Corollaire 5.3.5, p. 705). Supply the
local-system and constant compact singular corollaries from this ambient theorem via §C6.1.
The ctf restriction uses the same exchange map and refinement comparisons, and supplies
the finite-Tor compact-support and adic interfaces. The source and target are the
compact-support constructions, not the cohomology of coherent modules with proper support.

The equivalence commutes with proper pushforward, open extension by zero, localization
triangles and their connecting maps, coefficient maps, twists and finite group actions
on `Dᵇ_c`. Compact-support external products/Künneth and derived coefficient change
carry their supplier's Tor and boundedness hypotheses; all compatibilities restrict
to ctf. For complex conjugation use the
conjugate scheme and the transported coefficient object together with the induced continuous
homeomorphism; track its action on orientation and root-of-unity coordinates. Arbitrary
abstract field automorphisms of `ℂ` do not supply continuous maps on the classical topology.

*Source:* SGA 4 XVII §§3–5; SGA 4½, *Théorèmes de finitude*, §§1–2;
SGA 4 XVI §4's comparison applied to a proper compactification.
*Needs:* §§C6.0–C6.3; EtaleCohomologyFoundations §§G.1–G.3; §C-1.1’s analytic
properness API; EtaleCohomologyFoundations §§F.2.1–F.2.7, F.3.0, F.3 /
`VanishingCycles.etaleCompactSupports`, `VanishingCycles.compactSupportCohomology`,
`VanishingCycles.compactSupportFiniteness`, `VanishingCycles.etaleKunnethCompactSupport`;
EtaleCohomologyFoundations §§0.7–0.8 / `ClassicalAlgebraic.supportLocalization`,
`ClassicalAlgebraic.properSupports` with EtaleCohomologyFoundations §F.2.1's
`VanishingCycles.properBaseChange`.

**Checks.**

- `H⁰_c(A¹,Λ) = 0` on both sides, although ordinary `H⁰` is `Λ`.
- On the proper point `Spec ℂ`, compact comparison for `Λ = ℤ/4` and `K = (ℤ/2)[0]`
  is the same identity as ordinary comparison; its infinite Tor dimension excludes only
  the ctf restriction, not the compact singular corollary.
- The localization sequence for `G_m ⊂ A¹` has the same connecting map after comparison.
- Conjugation on `P¹` reverses its complex orientation; the comparison transports the
  coefficient/twist coordinate with this action, rather than declaring it trivial.

### C6.5 Direct-image and lower-shriek relative Artin comparison

**Direct-image and lower-shriek relative Artin comparison — `relativeArtinComparison`.**
Let `f : X → Y` be a morphism of finite type between complex schemes locally of finite type
and `Λ` finite commutative. (i) For every `K ∈ Dᵇ_c(X_ét,Λ)` the canonical exchange
`ε_Y^* Rf_*K → R(f^an)_* ε_X^*K` is an equivalence; `f` need not be proper. (ii) If `f` is
proper, the same exchange is an equivalence for every `K ∈ D⁺(X_ét,Λ)`, constructible or not.
(iii) If moreover `Y` is of finite type over `ℂ` and `f` is separated, the lower-shriek exchange `ε_Y^* Rf_!K → R(f^an)_! ε_X^*K`, the
composite of the exchange for `j_!` with the exchange (ii) for `Rp_*` along a compactification
`f = p∘j`, is an equivalence for every `K ∈ D⁺(X_ét,Λ)`. Every sheaf of `Λ`-modules is torsion
because `Λ` is finite. On a scheme locally of finite type, `ε` and `K ↦ ε^*K` are §C6.3's
constructions, which only analytify étale maps and need no quasi-compactness; on a finite-type
open they restrict to §C6.3's. Both direct-image exchanges commute with restriction to opens of `Y`,
so clauses (i) and (ii) reduce to `Y` affine of finite type, where `X` is of finite type;
clause (iii) keeps the finite-type base, which is qcqs, on which EtaleCohomologyFoundations
§0.8 `ClassicalAlgebraic.properSupports` defines `Rf_!` by compactification. Clause (i) is proved for a constructible sheaf and extended to `Dᵇ_c` by
truncation triangles; clauses (ii) and (iii) are proved for a sheaf and extended to `D⁺` by the
way-out argument used in the proof of SGA 4 XVII 5.3.3. On `Dᵇ_ctf` these are the same maps, and
that restriction supplies the Tor-sensitive interfaces. For nonseparated `Y`, construct
the analytic lower-shriek functor and exchange on Hausdorff affine base opens, where `X`
is separated over `ℂ`, and prove effective gluing with identity/composition coherence.
Thus no global Hausdorff hypothesis on `Y` is added to the relative theorem.

The three equivalences identify fibre/stalk comparisons, coefficient maps, cups, twists and
finite group actions and commute with base-change transformations and composition. On a
lisse higher-direct-image stratum, intertwine transport along a supplied topological/étale
path under §C6.2. A path choice is retained; no canonical comparison of unrelated fibres
is inferred. Proper agreement identifies the two exchanges when `f` is proper.

*Source:* SGA 4 XVI Théorème 4.1, p. 638 (`f` of finite type between schemes locally of finite
type over `ℂ`; case (ii), a constructible sheaf, for clause (i); case (i), `f` proper and any
torsion sheaf, for clause (ii)); SGA 4 XVII
Théorème 5.3.3 and Variante 5.3.4(i), pp. 704–705, for clause (iii); SGA 4 XII for the
base-change arrows and XVII §§3–5 for the lower-shriek functor; the stalk proof uses
§§C6.3–C6.4 and proper/lower-shriek base change.
*Needs:* §§C6.0–C6.4; EtaleCohomologyFoundations §§F.2.1–F.2.7, F.3.0, F.3 /
`VanishingCycles.properBaseChange`, `VanishingCycles.smoothBaseChange`,
`VanishingCycles.localAcyclicity`, `VanishingCycles.lisseDirectImageTransport`,
`VanishingCycles.etaleCompactSupports`, `VanishingCycles.etaleFiniteness`,
`VanishingCycles.compactSupportFiniteness`; EnhancedDerivedSheaves §§0.1–0.4 /
`ClassicalDerived.functorCoherence`; EtaleCohomologyFoundations §§0.7–0.8 /
`ClassicalAlgebraic.supportLocalization` and `ClassicalAlgebraic.properSupports`.

**Checks.**

- For proper `f`, the lower-shriek exchange agrees with the ordinary proper exchange.
- For an open immersion the theorem gives the topological `j_!` exchange.
- For `j : G_m ↪ A¹`, `Λ = ℤ/n` and `K = μ_n`, clause (i) applies although `j` is not proper.
  On both sides `j_*μ_n = μ_n`, `R^q j_*μ_n = 0` for `q ≥ 2`, and the stalk of `R¹j_*μ_n` at
  `0` is free of rank one over `ℤ/n`: generated by the Kummer class of the coordinate (tame
  inertia `Ẑ(1)` acting on `n`-th roots) on the étale side, and by the `μ_n`-torsor of `n`-th
  roots on a punctured disc analytically. The exchange sends the first generator to the second,
  whose transport along the positive loop is `exp(2πi/n)`, as in §C6.3; a statement for proper
  `f` only says nothing here.
- For `j : ⊔_{k∈ℕ} G_m ↪ ⊔_{k∈ℕ} A¹` and `K = μ_n`, `j` is a quasi-compact open immersion, hence
  of finite type, between schemes locally of finite type that are not quasi-compact. Clause (i)
  applies, and on the `k`-th component both sides are those of the previous Check. A
  finite-type hypothesis on `Y` would exclude this `j`.
- Constructibility in (i) is needed. For `f : A¹ → Spec ℂ` and the non-constructible sheaf
  `K = ⊕_{x ∈ A¹(ℂ)} (i_x)_*Λ`, étale `H⁰` is the finitely supported functions `A¹(ℂ) → Λ`,
  since `A¹` is quasi-compact, while `H⁰(ℂ, ε^*K)` contains the indicator function of
  `ℤ ⊂ ℂ`, which has infinite discrete support; so the exchange is not surjective. For proper
  `P¹ → Spec ℂ` clause (ii) applies to the same kind of sheaf, and both sides are the finitely
  supported functions because `P¹(ℂ)` is compact.
- For a smooth proper family, the comparison commutes with the transport along each
  specified path, including a loop with nontrivial monodromy.

**Smooth trace under Artin comparison — `artinSmoothTrace`.**
For a separated smooth morphism `f : X → Y` of relative pure dimension `d` between
finite-type complex schemes, `n > 0` and `Λ = ℤ/n`, prove that the lower-shriek exchange
of `relativeArtinComparison` identifies EtaleCohomologyFoundations §0.11's
`ClassicalAlgebraic.smoothTrace : Rf_!Λ_X(d)[2d] → Λ_Y` with the topological trace:
`ε_Y^*(Tr_f) = Tr_(f^an) ∘ Ex_!` after the twist and shift identifications.
Construct the topological trace by the relative complex orientation on smooth analytic
charts and oriented fibre integration in sheaf cohomology, with descent over Hausdorff
affine base opens as in the relative exchange. Use the Kummer coordinate
`exp(2πi/n)` of C6.3 and degree `+1` point classes, so the positive orientation generator
of `H²_c(ℂ,Λ(1))` has trace `1`. Prove compatibility with open restriction, base change,
composition and coefficient reduction `ℤ/n → ℤ/m` for `m > 0` dividing `n`.
The comparison follows from the Kummer/localization normalization on the affine line,
products for affine space, finite étale trace as summation and smooth étale charts.

*Source:* SGA 4 XVI §4 and XVIII §§2–3, especially 2.8–2.10 and Theorem 3.2.5
(trace normalization, composition and smooth charts).
*Needs:* §§C6.3–C6.5 (`relativeArtinComparison`, cups, Kummer and localization);
EtaleCohomologyFoundations §0.11 (`ClassicalAlgebraic.smoothTrace`); §C6.1's
sheaf–cochain comparison and the relative complex orientation.

**Checks.**

- The identity morphism in relative dimension zero has identity trace on both sides.
- On `P¹ → Spec ℂ`, `c₁(O(1))` has trace `1`; open restriction gives the positive
  compact-support generator on `A¹`, with the same sign.
- On `A¹ ⊔ A¹ → Spec ℂ`, `H²_c(Λ(1)) = Λ²` and trace is addition, including when
  `n = 2`; trace is not an isomorphism for disconnected fibres when `n > 1`.
- For `A² → A¹ → Spec ℂ`, the composite trace equals the iterated trace and this
  identity survives every coefficient reduction.

### C6.6 Integral and rational Artin comparison

The topological adic realization and both integral and rational Artin equivalences are owned
here. The étale normalized-system category and classical/pro-étale realizations are those of
EtaleCohomologyFoundations §F.4, and the generic limit/completion operations are those
of EnhancedDerivedSheaves §0.3.

**Integral and rational Artin comparison — `adicArtinComparison`.**
Fix a prime `ℓ`, finite-type `X/ℂ` and a normalized system `K_n ∈ Dᵇ_ctf(X_ét,ℤ/ℓⁿ)`,
`n ≥ 1`, with coherent derived reduction equivalences and uniform cohomological and Tor
intervals. Use EtaleCohomologyFoundations §F.4's unique étale adic category and
classical/pro-étale realizations. Construct the corresponding topological system
`ε_X^*K_n`, its derived `ℓ`-complete realization `K_Zℓ^an = Rlim_n ε_X^*K_n`, all
derived reductions and the rational object `K_Qℓ^an = K_Zℓ^an ⊗ᴸ_Zℓ Qℓ`.
These topological coefficient objects carry coherent maps and operations, not just a
sequence of unrelated sheaves.

Prove the canonical integral ordinary equivalence
`RΓ_ét(X,K_Zℓ) ≃ RΓ(T_X,K_Zℓ^an)`, and the compact-support equivalence for
separated `X`, then their rationalizations. Establish on the topological side the
cohomology/derived-limit comparisons and reduction equivalences using §C6.0's finite
triangulations and the uniform ctf bounds, keeping Milnor `lim¹`. Ordinary comparison
for possibly nonseparated `X` follows by finite affine-open descent of the separated
comparisons and their coherent limits. Rationalization commutes with these cohomology
functors on this bounded constructible domain. Preserve cups, ordinary and compact
Künneth on their proved domains, reduction at every level, twists, finite group actions
and lattice comparison when two lattices define the same rational coefficient object.
Carry `artinSmoothTrace` through the normalized systems: for separated smooth `f` of
relative pure dimension `d`, the compatible traces at `ℤ/ℓⁿ` define the integral
`Rf_!ℤ_ℓ(d)[2d] → ℤ_ℓ` comparison and, by rationalization, the `ℚ_ℓ` comparison.
Use §F.4's adic lower-shriek realization and the topological realization constructed
here; retain compatibility with every derived reduction, composition and base change.

For the constant system deduce integral and rational singular-cohomology corollaries;
the `Zℓ` and `Qℓ` coefficients on that side are the derived-limit and scalar-extension
constructions just given. On the finite CW/triangulated domain compare these with the
ordinary constant singular coefficient complex. Keep geometric fibre comparisons and
path-dependent transport separate from Frobenius or any identification of unrelated fibres.

*Source:* Bhatt–Scholze, *The pro-étale topology for schemes*, §§5–6, especially §§6.5,
6.7–6.8 (normalized realization, continuity and rationalization), combined with
§§C6.3–C6.5's finite comparisons and §C6.1's finite topological cochain construction.
*Needs:* §§C6.0–C6.5; EtaleCohomologyFoundations §§F.4.0–F.4.6 /
`VanishingCycles.normalizedAdicSystems`, `VanishingCycles.classicalAdicRealization`,
`VanishingCycles.etaleProetaleAdicComparison`, `VanishingCycles.adicFiniteness`,
`VanishingCycles.rationalAdicRealization`, `VanishingCycles.adicFunctoriality`;
EnhancedDerivedSheaves §0.3 / `ClassicalDerived.inverseLimits`,
`ClassicalDerived.derivedCompletion`; the finite-level operations of
EtaleCohomologyFoundations §§F.0.1–F.0.4, F.0.A1, F.0.A0, F.0.A2, F.1, F.2.1–F.2.7, F.3.0, F.3.

**Checks.**

- Every reduction modulo `ℓⁿ` of integral comparison is the finite comparison, and the
  squares for adjacent derived reductions commute.
- A torsion integral coefficient object becomes zero after rationalization on both sides.
- On `P¹`, degree two has rank one and the same Tate/orientation coordinate after comparison;
  its integral and rational traces send `c₁(O(1))` to `1`, reducing to `artinSmoothTrace` at every level.

### C6.7 Direct images of local systems along fibre bundles

Let `A` be `ℂ` or a finite-dimensional commutative `ℂ`-algebra. Extend the dictionary and the
sheaf/singular comparison of §C6.1 to these coefficients: on a locally path-connected, semilocally
simply connected space `T`, locally constant sheaves of `A`-modules correspond to the objects of
`TauCeti.LocalCoefficientSystem A T`, stalks to fibres and parallel transport to `transport`, and on
a locally contractible paracompact space their sheaf cohomology is the singular cohomology with
these local coefficients. Let `f : T → S` be a smooth fibre bundle of manifolds, with fibre
`F_s = f⁻¹(s)` over `s ∈ S`, and `V` a locally constant sheaf of finite free `A`-modules on `T`.
Prove:

- for every `q ≥ 0` the sheaf `R^q f_* V` is locally constant and the restriction map
  `(R^q f_* V)_s → H^q(F_s, V|_{F_s})` is an isomorphism for every `s`; when `F_s` is connected and
  aspherical, this stalk is the group cohomology `H^q(π₁(F_s, t), V_t)` for every `t ∈ F_s`;
- for a locally constant sheaf `W` of finite free `A`-modules on `S`, the natural map
  `R^q f_* V ⊗_A W → R^q f_*(V ⊗_A f^*W)` is an isomorphism (the projection formula).

Route: over a contractible open `U ∋ s` a trivialization identifies `f⁻¹(U)` with `U × F_s`, and `V`
with the pullback of `V|_{F_s}`, since the inclusion of `F_s` is a homotopy equivalence; by the
homotopy invariance of cohomology with local coefficients (Hatcher, §3.H, printed pp. 333–334) the
restriction from `f⁻¹(U′)` to `F_s` is an isomorphism for every contractible open `U′ ∋ s` in `U`, so
`R^q f_* V` is constant on `U` with value `H^q(F_s, V|_{F_s})`. For `F_s` connected and aspherical,
let `F̃` be its universal cover, on which `π₁(F_s, t)` acts freely by deck transformations. `F̃` is
simply connected and the covering map is an isomorphism on `π_n` for `n ≥ 2` (UniversalCovers
Stage 3, item 10; Tau Ceti's `IsCoveringMap.homotopyGroupMulEquiv`), so every homotopy group of `F̃`
vanishes. By the absolute Hurewicz theorem (AlgebraicTopology §8.3; Tau Ceti's
`HomotopyGroup.bijective_hurewicz`, and `TauCeti.HurewiczOne.hurewiczHomologyAddEquiv` in degree
one) the reduced integral homology of `F̃` vanishes, and, the integral singular chain groups being
free, so does its reduced homology with coefficients in `A`. The singular chains of `F̃` with
coefficients in `A` are free over the group ring `A[π₁(F_s, t)]`, the action on singular simplices
being free (`TauCeti.projective_singularChainsRep_X`), so they are a projective resolution of the
trivial module `A`. The local system `V|_{F_s}` is the one associated with its monodromy
representation on `V_t` (`TauCeti.UniversalCover.associatedLocalSystemMonodromyIso`), and the direct
cochains of `F_s` with values in it are the `π₁(F_s, t)`-equivariant maps from these chains to `V_t`
(`IsQuotientCoveringMap.cochainComplexIsoLinearYonedaObj`), whose cohomology is the group cohomology
`H^q(π₁(F_s, t), V_t)` (Mathlib's `groupCohomologyIso`, for this resolution). On a
contractible `U` the sheaf `W` is isomorphic to `A^n`, both sides of the projection formula are
`(R^q f_* V)^n` there, and the natural map is that identification. For `V` constant and `f` proper the
first statement is the stalk description of §C5.2's `relativeBettiLocalSystem`; here `f` need not be
proper.
*Needs:* §C6.1; the native `TauCeti.LocalCoefficientSystem`; AlgebraicTopology Stages 2.6 and 6.1
(cohomology with local coefficients and its homotopy invariance); UniversalCovers Stages 0–2 and
Stage 3, item 10 (the universal cover, its deck action, and its higher homotopy groups);
AlgebraicTopology §8.3 (the absolute Hurewicz theorem); Tau Ceti's
`IsCoveringMap.homotopyGroupMulEquiv`, `HomotopyGroup.bijective_hurewicz`,
`TauCeti.HurewiczOne.hurewiczHomologyAddEquiv`, `TauCeti.projective_singularChainsRep_X`,
`TauCeti.UniversalCover.associatedLocalSystemMonodromyIso` and
`IsQuotientCoveringMap.cochainComplexIsoLinearYonedaObj`; Mathlib's `groupCohomologyIso`;
SchemeAndStackFoundations §§2.1–2.2 (direct images and their stalks).

**Checks.**

- For `f : ℂ^× → pt` and `V` of rank one over `A = ℂ` with monodromy `a` along the positive loop,
  `f_* V = ker(a − 1)` and `R¹f_* V = coker(a − 1)`, the group cohomology of `ℤ`: both are `ℂ` for
  `a = 1` and both vanish for `a ≠ 1`, whereas cohomology that ignores the monodromy would give `ℂ`
  in degrees zero and one for every `a`.
- Freeness of `W` is needed: for `A = ℂ[x, y]/(x, y)²`, `f : ℂ^× → pt`, `V = A` with monodromy
  `1 + x` and `W = A/𝔪_A`, one has `f_* V = 𝔪_A` of dimension two, so `f_* V ⊗_A W = 𝔪_A/𝔪_A²` has
  dimension two while `f_*(V ⊗_A W) = ℂ` has dimension one.
- Properness is not needed: for the projection `f : ℂ × ℂ^× → ℂ` and `V = ℂ`, `R¹f_* V` is the
  constant sheaf `ℂ`, although `f` is not proper.

### Examples

- On `G_m`, `H¹(ℤ/n) = ℤ/n` on both sides; the Kummer class of the coordinate in `H¹(μ_n)` is
  the `μ_n`-torsor of `n`-th roots, whose transport along the positive loop is multiplication by
  `exp(2πi/n)`, so it evaluates to `1` under `ζ_n = exp(2πi/n)`. For `j : G_m ↪ A¹`, the stalk
  of `R¹j_*μ_n` at `0` is free of rank one over `ℤ/n` on both sides, generated by that class.
- `H⁰_c(A¹, Λ) = 0` on both sides, while `H⁰(A¹, Λ) = Λ` and `H²_c(A¹, Λ(1)) = Λ`.
- On `X = ⊔_{n≥1} G_m`, the cover that is `z ↦ zⁿ` on the `n`-th copy is finite étale of
  unbounded degree, with `n`-point fibres over the `n`-th component.
- On `A¹ ⊔ A¹ → Spec ℂ`, `H²_c(Λ(1)) = Λ²` and the trace is `(a, b) ↦ a + b`; on `P¹` the trace
  of `c₁(O(1))` is `1` at every finite, integral and rational level.
- A rank-one `𝔽₃`-local system on `ℂ*` with monodromy `−1` has no nonzero global sections, and
  the constant sheaf `ℤ/2` on a point, over `Λ = ℤ/4`, is constructible with
  `Tor_i^Λ(ℤ/2, ℤ/2) = ℤ/2` for every `i ≥ 0`, hence of infinite Tor dimension.

### Dependencies

§C-1.1 supplies analytification; C0–C4 supply the
coherent algebraization used in §C6.2; C5.1 supplies the constant ordinary resolution.
EtaleCohomologyFoundations §§G.1–G.3 supply compactification geometry. C6.0–C6.5 use only the finite-level
étale foundations of EtaleCohomologyFoundations §§F.0–F.3, generic site cohomology
and Leray from SchemeAndStackFoundations §§2.1–2.2, and the enhancement/support functors
of EnhancedDerivedSheaves §§0.1–0.4 and EtaleCohomologyFoundations §§0.7–0.8. C6.6 additionally uses §F.4's adic
realizations and EnhancedDerivedSheaves’ generic derived limits/completion. UniversalCovers Stages 0–2,
RealAlgebraicGeometry Layers 3, 6, AffineMorseLefschetz Layer 5 (A4.1) §5.1
and AlgebraicTopology Stages 2.6 and 6.1 supply the specified topology. C6.1’s
`FiniteModuleLocalSystem` restricts the native functor carrier to finite fibres.
LefschetzPencilsAndVanishingCycles §0.8a consumes C6 for its nearby-cycle/inertia application.
C6.7 uses §C6.1, AlgebraicTopology Stages 2.6 and 6.1 and §8.3, UniversalCovers Stages 0–2 and
Stage 3, item 10, and SchemeAndStackFoundations §§2.1–2.2.

## Layer C7: L² estimates for ∂̄ with plurisubharmonic weights

This layer extends C1.4's weighted `L²` estimate, which is for smooth weights on complete Kähler manifolds, to
plurisubharmonic weights and singular metrics, and draws its analytic consequences. Its parts are: Hörmander's theorem
on pseudoconvex domains and the estimate with the datum measured by the Levi form (C7.1–C7.2); the twisted
Bochner–Kodaira–Nakano estimate (C7.3); complete Kähler metrics on complements of analytic subsets and the estimate for
metrics smooth off them (C7.4–C7.5); Skoda's division theorem (C7.6); the Ohsawa–Takegoshi extension theorems
(C7.7–C7.8); Nadel's coherence of multiplier ideals, the restriction theorem, subadditivity and strong openness
(C7.9–C7.12); Demailly's approximation of plurisubharmonic functions by functions with analytic singularities and Siu's
analyticity theorem (C7.13–C7.15); the regularisation of quasi-plurisubharmonic functions on Kähler manifolds
(C7.15a); Demailly's estimate for singular metrics, Nadel vanishing and the separation of points and jets
(C7.16–C7.18). It uses the plurisubharmonic functions, multiplier ideals, regularisations and singular metrics of
C5.4a–C5.4j, the strong Noetherian property of C0.1a and the curve selection lemma of §C-1.5. Weights are those of C5.4f (`|e|²_h = e^{−φ}`); where a
source writes `e^{−2φ}`, its weights are half of these, and thresholds are stated in this roadmap's normalisation. On
open subsets of `ℂⁿ`, `dλ` is Lebesgue measure and forms are normed as in C7.1. No earlier layer uses this one.

### C7.1 Hörmander's theorem on pseudoconvex domains

An open set `Ω ⊆ ℂⁿ` is *pseudoconvex* if it has a continuous plurisubharmonic exhaustion function (C5.4a), that is, one
whose sublevel sets are relatively compact in `Ω` (`IsPseudoconvex`, for open subsets of finite-dimensional complex
normed spaces). In this section and in C7.2, pointwise norms of forms on open
subsets of `ℂⁿ` are those of the Kähler form `i∂∂̄|z|² = iΣⱼ dzⱼ ∧ dz̄ⱼ`, so that `|dz̄ⱼ| = 1`; `dλ` is Lebesgue measure,
and `∂̄` acts in the sense of distributions. With coordinates `zⱼ = xⱼ + iyⱼ`, the operator
`∂T/∂z̄ⱼ = ½(∂T/∂xⱼ + i∂T/∂yⱼ)` on complex-valued distributions `T` on an open `Ω ⊆ ℂⁿ` is built from Mathlib's
distributional derivatives along the real directions `eⱼ` and `ieⱼ` (`dbarDistribution`). For a `(0,1)`-form
`g = Σⱼ gⱼ dz̄ⱼ` with locally integrable coefficients, `∂̄u = g` means `∂u/∂z̄ⱼ = gⱼ` for every `j`, and `∂̄g = 0`
means `∂gⱼ/∂z̄_k = ∂g_k/∂z̄ⱼ` for all `j, k`.

Prove: let `Ω ⊆ ℂⁿ` be pseudoconvex and `φ` plurisubharmonic on `Ω`.

(a) For every `(0,1)`-form `g` with `∂̄g = 0` and `∫_Ω |g|² e^{−φ} dλ < ∞` there is `u` with `∂̄u = g` and
`∫_Ω |u|² e^{−φ}(1 + |z|²)^{−2} dλ ≤ ∫_Ω |g|² e^{−φ} dλ` (`hormanderL2`).

(b) If `i∂∂̄φ ≥ c·i∂∂̄|z|²` as currents for a constant `c > 0`, that is, if `φ − c|z|²` is plurisubharmonic on `Ω`,
the same holds with `∫_Ω |u|² e^{−φ} dλ ≤ (1/c)∫_Ω |g|² e^{−φ} dλ` (`hormanderL2_strict`).

The same holds for `(p,q)`-forms, `q ≥ 1`, with the constant `1/(qc)` in (b). ((a): Hörmander 1965; Hörmander, *An
Introduction to Complex Analysis in Several Variables*, chapter IV. (b), for `(n,q)`-forms and hence for
`(p,q)`-forms: Demailly, VIII.6.5 with (6.4), pp. 377–378, for smooth `φ`, and for plurisubharmonic `φ` by the
regularisation of the route, as in the last step of the proof of Demailly, VIII.6.9, p. 379. That theorem is the form
of (a) with the factors `(1 + |z|²)` and `(1 + |z|²)^{−ε}` and the constant `4/(qε²)`.)

*Route.* Exhaust `Ω` by relatively compact pseudoconvex open sets with smooth strictly plurisubharmonic exhaustions.
On each, replace `φ` by its convolutions `φ ∗ ρ_ε`, smooth plurisubharmonic functions decreasing to it (C5.4a (a));
for (b) they keep `φ − c|z|²` plurisubharmonic, because `|z|² ∗ ρ_ε − |z|²` is constant for the radial `ρ`. Then apply
`weightedDolbeaultEstimate` (C1.4) to the complete Kähler metrics `i∂∂̄|z|² + δω̂`, `δ > 0`, where `ω̂` is the complete
metric of the exhaustion (C1.5). For `(n,q)`-forms neither the norm `|g|²_ω dV_ω` nor the curvature term
`⟨B⁻¹g, g⟩ dV_ω` increases when `ω` increases, so the estimate for `i∂∂̄|z|²` follows as `δ → 0`. Weak limits in the
weighted `L²` spaces, with monotone convergence for the decreasing weights, give the solution on `Ω`. For (a), add
`2 log(1 + |z|²)` to `φ`: its Levi form is at least `2(1 + |z|²)^{−2}·i∂∂̄|z|²`.

*Needs:* C5.4a (plurisubharmonic functions and their regularisation); C1.4 (`weightedDolbeaultEstimate`); C1.5 (the
complete Kähler metric of an exhaustion); RealAnalyticGeometry R3.1; Mathlib `Distribution`,
`Distribution.lineDerivCLM` and `Distribution.ofFun` (`dbarDistribution` and the equation `∂̄u = g`).

**Checks.**

- On `ℂ`, `∂z̄/∂z̄ = ½(1 + i·(−i)) = 1` and `∂z/∂z̄ = ½(1 + i·i) = 0`. The operator `½(∂/∂x − i∂/∂y)`, which is
  `∂/∂z`, gives `0` and `1` instead, and dropping the factor `½` gives `2` and `0`.

### C7.2 The estimate with the datum measured by the Levi form

Let `θ = Σ_{j,k} θ_{jk̄} i dzⱼ ∧ dz̄_k ≥ 0` be a real `(1,1)`-form at a point of an open subset of `ℂⁿ`, and
`v = Σ_k v_k dz̄_k` a `(0,1)`-covector there. Put `|v|²_θ = sup_{ξ≠0} |Σ_k v_k ξ̄_k|²/Σ_{j,k} θ_{jk̄} ξⱼ ξ̄_k ∈ [0, ∞]`, with
`0/0 = 0` and `c/0 = ∞` for `c > 0`. This is the least `H` with `i·v̄ ∧ v ≤ H·θ`; for `θ = i∂∂̄|z|²` it is the norm of
C7.1.

Prove: let `Ω ⊆ ℂⁿ` be pseudoconvex (C7.1) and `φ` a smooth plurisubharmonic function on `Ω`. Let `v` be a
`(0,1)`-form with `L²_loc` coefficients, `∂̄v = 0` and `∫_Ω |v|²_{i∂∂̄φ} e^{−φ} dλ < ∞`. Then there is `u` with `∂̄u = v`
and `∫_Ω |u|² e^{−φ} dλ ≤ ∫_Ω |v|²_{i∂∂̄φ} e^{−φ} dλ`, and the solution of least norm in `L²(Ω, e^{−φ}dλ)` is one
(`hormanderL2_leviNorm`; for `θ = i∂∂̄φ`, `Σ_{j,k} θ_{jk̄} ξⱼ ξ̄_k` is the value at `(ξ, ξ)` of Tau Ceti's
`TauCeti.leviForm φ z`). No lower bound for `i∂∂̄φ` is assumed, only the finiteness of the right side (Hörmander
1965). For a square-integrable datum this is the case of the trivial line bundle with weight `φ` of Demailly's
estimate for semipositive bundles on a manifold carrying a complete Kähler metric (Demailly, VIII.6.1, p. 376); for
`L²_loc` data it is Demailly 1982, Théorème 5.1, p. 475.

*Route.* As for C7.1, without regularising `φ`. Take a relatively compact pseudoconvex `Ω_k ⋐ Ω` with a smooth
strictly plurisubharmonic exhaustion. Use the weight `φ_ε = φ + ε|z|²`, whose Levi form is `≥ ε·i∂∂̄|z|²`; the
`(n,1)`-form `v ∧ dz₁ ∧ ⋯ ∧ dzₙ`; and the complete Kähler metrics `ω_δ = i∂∂̄φ_ε + δω̂_k`, with `ω̂_k` complete on
`Ω_k` (C1.5).

For `(n,1)`-forms the curvature term `⟨[i∂∂̄φ_ε, Λ_ω]^{−1}g, g⟩ dV_ω` is nonincreasing in `ω`. At `ω = i∂∂̄φ_ε`,
`[i∂∂̄φ_ε, Λ_ω]` is the identity on `(n,1)`-forms, and the term is `|v|²_{i∂∂̄φ_ε}` times the factor `2ⁿ dλ`. The
same factor is carried by `|u|² dV_ω` on `(n,0)`-forms, for every `ω`.

C1.4 gives `∫_{Ω_k} |u|² e^{−φ_ε} dλ ≤ ∫_{Ω_k} |v|²_{i∂∂̄φ_ε} e^{−φ_ε} dλ ≤ ∫_Ω |v|²_{i∂∂̄φ} e^{−φ} dλ`. The last
inequality holds because the dual norm decreases when the form increases. Weak limits as `δ → 0`, `k → ∞` and
`ε → 0` give a solution on `Ω`, and the solution of least norm has no larger norm.

*Needs:* C7.1 (pseudoconvex open sets, `dbarDistribution`); C5.4a; C1.4 (`weightedDolbeaultEstimate`); C1.5;
RealAnalyticGeometry R3.1; Tau Ceti `TauCeti.leviForm`.

**Checks.**

- `Ω = ℂ`, `φ = |z|²`, `g = dz̄`: the solution of least norm is `z̄`, and `∫|z̄|²e^{−|z|²} dλ = π = ∫e^{−|z|²} dλ`,
  equality in C7.1 (b) with `c = 1` and in C7.2.

### C7.3 The twisted Bochner–Kodaira–Nakano estimate

Let `(X, ω)` be a Kähler manifold of dimension `n`, `E` a holomorphic bundle with a smooth Hermitian metric, and
`η > 0`, `ϑ > 0` smooth functions on `X`. Notation:

- `‖·‖` and `⟨⟨·,·⟩⟩` are the `L²` norm and inner product of `E`-valued forms for `ω` and the metric of `E`;
- `∂̄*` is the formal adjoint (ComplexKahlerGeometry K5b.0);
- `Λ` is the adjoint of `ω ∧ ·`;
- `B_{η,ϑ} = [η·iΘ(E) − i∂∂̄η − iϑ^{−1}∂η ∧ ∂̄η, Λ]`.

Prove: for every compactly supported smooth `E`-valued `(n,q)`-form `u`,

`‖(η + ϑ)^{1/2}∂̄*u‖² + ‖η^{1/2}∂̄u‖² ≥ ⟨⟨B_{η,ϑ}u, u⟩⟩`.

Consequently, if `B_{η,ϑ}` is positive definite on `(n,q)`-forms and `η + ϑ` is bounded on `X`:

(a) if `ω` is complete, every `g ∈ L²` with `∂̄g = 0` and `∫⟨B_{η,ϑ}^{−1}g, g⟩ dV_ω < ∞` is `∂̄u` for some `u ∈ L²` with
`∫(η + ϑ)^{−1}|u|² dV_ω ≤ ∫⟨B_{η,ϑ}^{−1}g, g⟩ dV_ω`;

(b) for `q = 1` the same holds when `X` carries some complete Kähler metric, `ω` itself not necessarily complete.

(c) In the settings of (a) and of (b), suppose only that `B_{η,ϑ} + δ·id` is positive definite on `(n,q)`-forms for
some constant `δ > 0`. Prove: every `g ∈ L²` with `∂̄g = 0` and `M(δ) = ∫⟨(B_{η,ϑ} + δ)^{−1}g, g⟩ dV_ω < ∞` is
`g = ∂̄u + w` with `u, w ∈ L²` and `∫(η + ϑ)^{−1}|u|² dV_ω + δ^{−1}∫|w|² dV_ω ≤ M(δ)` (Demailly 2015,
Proposition 3.12).

For `η ≡ 1` the operator is C1.4's `[iΘ(E), Λ]`. (Demailly 2015, Lemma 3.6, (3.10) and Propositions 3.11 and 3.12;
Lemma 3.6 is attributed there to Ohsawa. The twisting is that of Ohsawa and Takegoshi 1987.)

*Route.* Apply ComplexKahlerGeometry K6.0's Bochner–Kodaira–Nakano identity to `η^{1/2}u`. Integrate the cross terms
in `∂η` by parts and absorb them by the Cauchy–Schwarz inequality with weight `ϑ`.

(a), the inequality for all `v ∈ Dom ∂̄ ∩ Dom ∂̄*`. There are compactly supported smooth `v_k → v` with `∂̄v_k → ∂̄v` and
`∂̄*v_k → ∂̄*v` in `L²`, by graph-norm density for the complete `ω` (RealAnalyticGeometry R3.1). As
`η ≤ η + ϑ ≤ M`, the left sides converge, and Fatou's lemma gives the inequality for `v`.

(a), existence. For `v ∈ Dom ∂̄*` write `v = v₁ + v₂` with `v₁ ∈ ker ∂̄` and `v₂ ∈ (ker ∂̄)^⊥ ⊆ ker ∂̄*`. The inequality
for `v₁` and the Cauchy–Schwarz inequality give `|⟨⟨v, g⟩⟩|² ≤ ∫⟨B_{η,ϑ}^{−1}g, g⟩·‖(η + ϑ)^{1/2}∂̄*v‖²`. The Riesz
theorem then gives `f ∈ L²` with `‖f‖² ≤ ∫⟨B_{η,ϑ}^{−1}g, g⟩` and `⟨⟨v, g⟩⟩ = ⟨⟨∂̄*v, (η + ϑ)^{1/2}f⟩⟩`. Since `η + ϑ`
is bounded, `u = (η + ϑ)^{1/2}f` lies in `L²`, and `∂̄u = g`.

(b) For `q = 1`, positivity of `B_{η,ϑ}` on `(n,1)`-forms is Nakano positivity of the twisted curvature, which does not
involve the metric. For a second Kähler metric `ω̂ ≥ ω`, the quantities `⟨B_{η,ϑ}^{−1}g, g⟩ dV` on `(n,1)`-forms and
`|u|² dV` on `(n,0)`-forms are the same for `ω` and `ω̂`, while `|g|² dV` does not increase. So (a) for the complete
metric `ω + ω̂` gives (b).

(c) The argument of (a) with `B_{η,ϑ} + δ` in place of `B_{η,ϑ}`: the functional is bounded by
`M(δ)^{1/2}(‖(η + ϑ)^{1/2}∂̄*v‖² + δ‖v‖²)^{1/2}`.

*Needs:* ComplexKahlerGeometry K6.0 (the Bochner–Kodaira–Nakano identity and the Nakano bound) and K5b.0 (formal
adjoint); RealAnalyticGeometry R3.1 (graph-norm density on complete Kähler manifolds); C1.3–C1.4.

**Checks.**

- `η ≡ 1` gives C1.4's operator, and C1.4's constant as `ϑ → 0`.

### C7.4 Complete Kähler metrics on complements of analytic subsets

Let `(X, ω)` be a Kähler manifold that is *weakly pseudoconvex*: it has a smooth exhaustion `ψ` whose Levi form is
semipositive (a smooth plurisubharmonic exhaustion). Let `Z ⊂ X` be a closed analytic subset. Prove:

(i) `X` carries a complete Kähler metric `≥ ω`;

(ii) if an open `Ω ⋐ X` carries a complete Kähler metric, so does `Ω ∖ Z`. In particular, every sublevel set
`{ψ < c}` and its complement of `Z` carry complete Kähler metrics `≥ ω`;

(iii) if `ψ` is strictly plurisubharmonic outside a compact subset of `X`, in particular if `X` is compact or Stein,
`X ∖ Z` carries a complete Kähler metric `≥ ω`.

(Demailly 1982: Théorème 0.1 = 1.3 for (i); Théorème 1.5 with Remarque 1.6 for (ii) and Proposition 1.6 for (iii),
pp. 464–465; Théorème 0.2 for `X` compact or Stein.)

*Route.* (i) For a convex increasing `χ` of fast growth, `ω + i∂∂̄χ(ψ)` is a complete Kähler metric, by the length
bound of C1.5 (RealAnalyticGeometry R3.1's construction). The term `ω` replaces strict plurisubharmonicity of `ψ`.

(ii) Glue local generators of the ideal of `Z` by a locally finite partition of unity into a smooth function
`|g|² ≥ 0` that vanishes exactly on `Z` and has `i∂∂̄ log|g|² ≥ −Aω` on `X ∖ Z` for a continuous function `A ≥ 0`
(Demailly 1982, Proposition 1.4 and its proof, pp. 462–463). On `Ω ⋐ X`, `A` is bounded, and after scaling
`|g| < e^{−1}` on `Ω`. Let `ω̂ ≥ ω` be a complete Kähler metric on `Ω` and `ℓ = −log|g|²`. Then
`i∂∂̄(−log ℓ) = i∂∂̄ log|g|²/ℓ + i∂ℓ ∧ ∂̄ℓ/ℓ² ≥ −Aω̂ + i∂ log ℓ ∧ ∂̄ log ℓ`. So for a large constant `C`,
`Cω̂ + i∂∂̄(−log ℓ) ≥ ω̂ + i∂ log ℓ ∧ ∂̄ log ℓ` is a Kähler metric on `Ω ∖ Z`.

It is complete. A path of finite length that leaves every compact subset of `Ω ∖ Z` cannot leave every compact subset
of `Ω`, because `ω̂` is complete. It cannot accumulate at `Z` either: `log ℓ → ∞` there, while the variation of
`log ℓ` along the path is bounded by its length. The sublevel set `{ψ < c}` carries the complete metric of the
exhaustion `ψ − log(c − ψ)`, as in (i).

(iii) is Demailly 1982, Proposition 1.6, with Théorème 0.2 for `X` compact or Stein.

*Needs:* C1.5 (the complete Kähler metric of an exhaustion and its length bound); RealAnalyticGeometry R3.1;
ComplexKahlerGeometry K3 (analytic subsets and local generators of their ideals); `SteinManifold` (C1.5) for the
Stein case.

### C7.5 The L² estimate for metrics smooth off an analytic subset

Hypotheses and notation:

- `(X, ω)` is a Kähler manifold of dimension `n`.
- `Z ⊂ X` is a nowhere dense closed analytic subset such that `X ∖ Z` carries a complete Kähler metric (C7.4 gives
  cases).
- `h` is a singular Hermitian metric on a holomorphic line bundle `L` (C5.4f). It has quasi-plurisubharmonic weights,
  is smooth on `X ∖ Z`, and satisfies `iΘ_h(L) ≥ εω` on `X ∖ Z` for a constant `ε > 0`.
- `|·|_{h,ω}` is the pointwise norm of `L`-valued forms, and `dV_ω = ωⁿ/n!`.

Prove: for `q ≥ 1`, every `L`-valued `(n,q)`-form `g` on `X` with `∂̄g = 0` and `∫_X |g|²_{h,ω} dV_ω < ∞` is `∂̄u` with
`∫_X |u|²_{h,ω} dV_ω ≤ (1/(qε))∫_X |g|²_{h,ω} dV_ω`.

More generally, let `ε > 0` be a continuous function on `X` with `iΘ_h(L) ≥ εω` on `X ∖ Z`. Then every such `g` (so
`∫|g|²_{h,ω} dV_ω < ∞`) with `∫ε^{−1}|g|²_{h,ω} dV_ω < ∞` is `∂̄u` with
`∫|u|²_{h,ω} dV_ω ≤ (1/q)∫ε^{−1}|g|²_{h,ω} dV_ω`.

(Demailly 1982, Théorème 4.1 with Remarque 4.2, p. 472, applied to `X ∖ Z`, and Lemme 6.9, p. 485; the paper uses
the two together on p. 485, in the proof of its Théorème 6.2.)

*Route.* Let `ω̂` be a complete Kähler metric on `X ∖ Z` and `ω̂_δ = ω + δω̂`. It is complete for `δ > 0`, so C1.4
applies on `X ∖ Z`.

For `L`-valued `(n,q)`-forms, `|g|²_{ω̂_δ} dV_{ω̂_δ} ≤ |g|²_ω dV_ω`. Because `iΘ_h ≥ εω`, the curvature term
`⟨[iΘ_h, Λ_{ω̂_δ}]^{−1}g, g⟩ dV_{ω̂_δ}` is bounded pointwise by `(1/(qε))|g|²_ω dV_ω`. This is the monotonicity used
in C7.1; since the bound is pointwise, `ε` may be a function.

The solutions are bounded uniformly in `δ`, and a weak limit as `δ → 0` solves `∂̄u = g` on `X ∖ Z` with the bound
for `ω`. The weights are locally bounded above, so `u` and `g` are `L²_loc` on `X`, and the equation extends across
`Z` (ComplexKahlerGeometry §3.5a).

*Needs:* C1.4 (`weightedDolbeaultEstimate`); C7.1 (monotonicity in the metric); C5.4b and C5.4f
(quasi-plurisubharmonic weights, singular Hermitian metrics); ComplexKahlerGeometry §3.5a (extension of `L²_loc`
`∂̄`-equations across nowhere dense analytic subsets).

### C7.6 Skoda's division theorem

Let `Ω ⊆ ℂⁿ` be pseudoconvex (C7.1), `φ` plurisubharmonic on `Ω` and not `≡ −∞` on any component,
`g = (g_1, …, g_p)` holomorphic on `Ω` and not all identically zero on any component, `|g|² = Σ_j|g_j|²`, and
`q = min(n, p − 1)`. Prove: for every real `α > 1` and every holomorphic `f` on `Ω` with
`I = ∫_Ω|f|²|g|^{−2(αq+1)}e^{−φ}dλ < ∞` there are holomorphic `h_1, …, h_p` on `Ω` with `f = Σ_j g_jh_j` and
`∫_Ω Σ_j|h_j|²·|g|^{−2αq}e^{−φ}dλ ≤ (α/(α − 1))·I` (`skodaDivision`; the powers of `|g|²` are taken in `[0, ∞]`,
so they are `∞` on the common zeros of the `g_j`, a null set).

(Skoda 1972 (Ann.), Théorème 1, pp. 555–556; Demailly, VIII.9.10, p. 392, with `m = q ≥ 1` and `m + ε = αq`, so
that `1 + m/ε = α/(α − 1)`.)

*Route.* Skoda's proof.

- *Reductions.* Reduce to smooth `φ` by decreasing approximation (C5.4a (a)) on relatively compact pseudoconvex
  `Ω_k ⋐ Ω`, with weak limits as in C7.1. Work on `Ω′ = Ω_k ∖ {g_{l₀} = 0}` for some `g_{l₀} ≢ 0` on each component:
  `Ω′` carries complete Kähler metrics (C7.4 (ii)), and `g` has no common zero on it. For `p = 1`, `h = f/g`; let
  `p ≥ 2`.
- *The kernel bundle.* On `Ω′` let `S = ker(g : O^p → O)` with the metric induced by the flat metric, and `β` its second
  fundamental form (ComplexKahlerGeometry §4.2a). The section `h⁰ = f·ḡ/|g|²` satisfies `Σ_j g_jh⁰_j = f` and
  `|h⁰|² = |f|²/|g|²`. It is pointwise orthogonal to `S` and lifts the section `f` of the quotient `O^p/S ≅ O`. The
  `(0,1)`-part of the flat connection applied to `h⁰` is `∂̄h⁰`; in the block form of the connection its `S`-component
  is `−β*(h⁰)` and its quotient component is `∂̄f = 0`. So `∂̄h⁰ = −β*(h⁰)` is an `S`-valued `(0,1)`-form.
- *Skoda's inequality.* For every `S`-valued `(n,1)`-form `u = Σ_j u_j dz_1 ∧ ⋯ ∧ dz_n ∧ dz̄_j`, in coordinates
  orthonormal for the Kähler form `ω` at the point, `|Σ_jβ_ju_j|² ≤ q·⟨[i∂∂̄log|g|², Λ_ω]u, u⟩`; equivalently
  `⟨[iΘ_S, Λ_ω]u, u⟩ ≥ −q·⟨[i∂∂̄log|g|², Λ_ω]u, u⟩` (Skoda 1972 (Ann.), Lemme 1, p. 552, a scalar inequality; in
  bundle form Demailly, VIII, proof of Lemma 9.5, p. 390, of which this is the case of a flat bundle and a quotient of
  rank one). At a point, the two sides are `|tr M|²/|g|²` and `q‖M‖²_{HS}/|g|²` for an endomorphism `M` of `S_z` of
  rank at most `q`, and `|tr M|² ≤ (rank M)·‖M‖²_{HS}` by the Cauchy–Schwarz inequality.
- *The estimate.* Give `S` the induced metric times `e^{−ψ}`, `ψ = φ + αq·log|g|² + ε|z|²` (`ε > 0`; without it the
  curvature operator is only semidefinite, as `i∂∂̄log|g|²` has rank `≤ q`). By Skoda's inequality and `i∂∂̄φ ≥ 0`, its
  curvature operator on `S`-valued `(n,1)`-forms satisfies `B = [iΘ_S + i∂∂̄ψ, Λ] ≥ (α − 1)q·[i∂∂̄log|g|², Λ] + ε`, and
  `|⟨∂̄h⁰, u⟩|² = |⟨h⁰, Σ_jβ_ju_j⟩|² ≤ |h⁰|²·q·⟨[i∂∂̄log|g|², Λ]u, u⟩ ≤ (|h⁰|²/(α − 1))·⟨Bu, u⟩`, hence
  `⟨B^{−1}∂̄h⁰, ∂̄h⁰⟩ ≤ |h⁰|²/(α − 1)` pointwise.
- *Solving.* `∂̄h⁰` need not be square integrable on `Ω′` for the weight of `S`, so exhaust `Ω′` by relatively compact
  pseudoconvex `Ω′_j ⋐ Ω′`, on which `∂̄h⁰` is smooth up to the boundary and the weights are bounded. C7.3 (b), with
  `η ≡ 1`, gives `S`-valued `v_j` on `Ω′_j` with `∂̄v_j = ∂̄h⁰` and
  `∫_{Ω′_j}|v_j|²|g|^{−2αq}e^{−φ−ε|z|²} ≤ I/(α − 1)`. A diagonal subsequence converges weakly in `L²_loc(Ω′)` to an
  `S`-valued `v` with `∂̄v = ∂̄h⁰` and the same bound. Then `h = h⁰ − v` is holomorphic on `Ω′` with `Σ_jg_jh_j = f`,
  and, `h⁰` and `v` being pointwise orthogonal, `∫|h|²|g|^{−2αq}e^{−φ−ε|z|²} ≤ I + I/(α − 1) = (α/(α − 1))·I`.
- *Limits.* Let `ε → 0` (weak limits on the bounded `Ω_k`), extend across `{g_{l₀} = 0}` by ComplexKahlerGeometry
  §3.5a (`h` is locally `L²` there, the weight `|g|^{−2αq}e^{−φ}` being locally bounded below), and let `k → ∞`.

*Needs:* C7.1 (pseudoconvex domains, exhaustions, weak limits); C7.3 (the twisted estimate, case (b)); C7.4 (complete
Kähler metrics off analytic subsets); C5.4a (regularisation); ComplexKahlerGeometry §4.2a (curvature of sub-bundles
and quotient bundles), K6.0 (the curvature operator `[iΘ, Λ]` on `(n,1)`-forms) and §3.5a (extension of `L²_loc`
`∂̄`-equations across analytic subsets).

### C7.7 The Ohsawa–Takegoshi extension theorem from a hyperplane, with the optimal constant

For a bounded domain `D ⊂ ℂ` and `p ∈ D`, the *Green function* of `D` with pole `p` is
`G_D(ζ, p) = log|ζ − p| − h_p(ζ)`, where `h_p` is the Perron solution of PDE §3.4 on `D` for the bounded continuous
boundary datum `ζ ↦ log|ζ − p|`. Prove: `G_D(·, p)` is harmonic on `D ∖ {p}` and subharmonic on `D`, negative on `D`,
and `G_D(·, p) − log|· − p|` extends to a bounded harmonic function on `D`;
`c_D(p) = exp lim_{ζ→p}(G_D(ζ, p) − log|ζ − p|)` exists and is positive; and on the disc of radius `r` centred at `p`,
`G_D(ζ, p) = log(|ζ − p|/r)`, so `c_D(p) = 1/r`. The number `c_D(p)` is the *logarithmic capacity* of the complement
of `D` with respect to `p`. On a disc, `G_D` is `−2π` times the planar Green kernel of PDE §3.4. These properties
follow from harmonicity and boundedness of `h_p`, from `h_p ≥ log|· − p|` and from the maximum principle on the
connected `D ∖ {p}`.

Let `D ⊂ ℂ` be a bounded domain containing `0`. Let `Ω ⊂ ℂ^{n−1} × D` be a pseudoconvex
domain (C7.1), `H = {z_n = 0}`, `φ` plurisubharmonic on `Ω`, and `f` holomorphic on `Ω ∩ H` with
`∫_{Ω∩H}|f|²e^{−φ}dλ_{n−1} < ∞`. Prove: there is `F` holomorphic on `Ω` with `F|_{Ω∩H} = f` and
`∫_Ω|F|²e^{−φ}dλ_n ≤ (π/c_D(0)²)·∫_{Ω∩H}|f|²e^{−φ}dλ_{n−1}`. For `n = 1` (`Ω = D`, `Ω ∩ H = {0}`, `f` a value at `0`)
the right side is `(π/c_D(0)²)·|f(0)|²e^{−φ(0)}`. For the disc `D = {|z| < r}`, `c_D(0) = 1/r` and the constant is
`πr²`. In `ohsawaTakegoshi`, `ℂ^{n−1} × D` is a subset of `ℂ^m × ℂ` with `m = n − 1`, and `1/c_D(0)² = e^{2h₀(0)}` is
written with Tau Ceti's `TauCeti.perronSolution`.

(Błocki 2013, Theorem 1, p. 150; Guan–Zhou 2015 (Ann. 181), an `L²` extension theorem with an optimal estimate;
with an unspecified constant, Ohsawa–Takegoshi 1987.)

*Route.* Błocki's proof.

- *Reduction to smooth data.* Suppose the statement holds for the smooth strongly pseudoconvex sublevel sets
  `Ω_j ⋐ Ω` of a smooth strictly plurisubharmonic exhaustion and the smooth strictly plurisubharmonic weights
  `φ_δ = φ ∗ ρ_δ + δ|z|²`, which decrease to `φ` (C5.4a (a)). Each `Ω_j` lies in `ℂ^{n−1} × D` with the same `D`, so
  the right sides `(π/c_D(0)²)·∫_{Ω_j∩H}|f|²e^{−φ_δ}` are at most `(π/c_D(0)²)·∫_{Ω∩H}|f|²e^{−φ}`, as `φ_δ ≥ φ`. The
  extensions are bounded in `L²` on each `Ω_j`, because `e^{−φ_δ} ≥ e^{−sup_{Ω_j}φ_{δ₀}}` for `δ ≤ δ₀`. A locally
  uniform limit as `δ → 0`, then `j → ∞` (diagonally), still restricts to `f` on `H`, and Fatou's lemma for the fixed
  weight `φ_{δ₀}`, then monotone convergence as `δ₀ → 0`, give the bound for `(Ω, φ)`.
- *The smooth case.* Błocki's proof (Błocki 2013, §2: Theorem 2, p. 152, and the proof of Theorem 1, pp. 153–157).
  It rests on C7.2, used also for plurisubharmonic weights `φ̃` that are not smooth, the datum being measured by any
  locally bounded function `K` with `i·v̄ ∧ v ≤ K·i∂∂̄φ̃` as currents (Błocki 2013, p. 152; in this form, with the
  absolutely continuous part of the Levi form, Demailly 1982, Théorème 5.1, p. 475). From it the paper derives a
  bound for the solution of least norm in `L²(Ω, e^{ψ−φ̃})` when `|∂̄ψ|²_{i∂∂̄φ̃} ≤ K < 1` (its Theorem 2). With
  `G = G_D(z_n, 0)`, the datum is `∂̄(f(z′)χ(−2log|z_n|))` for a cut-off `χ` supported where `|z_n| ≤ ε`, and the
  weights are `φ̃ = φ + 2G + η(−2G)` and `ψ = γ(−2G)` for two explicit functions on `(0, ∞)`, `η` convex and
  decreasing, that satisfy an ordinary differential inequality. The solution vanishes on `H` because the weight is not
  integrable along `H`, and the constant comes from `|ζ|²e^{−2G_D(ζ,0)} → c_D(0)^{−2}` as `ζ → 0`.

*Needs:* C7.1 (pseudoconvex domains, weak limits); C7.2; C5.4a (convolution); C5.4i (Richberg, for a smooth strictly
plurisubharmonic exhaustion); PDE §3.4 (Perron's solution, for the Green function; the planar Green kernels of
discs).

**Checks.**

- Unit polydisc, `φ = 0`, `f = 1`: every extension has `∫|F|² ≥ π·vol(Δ^{n−1})`, with equality for `F = 1`.

### C7.8 The Ohsawa–Takegoshi–Manivel extension theorem

(a) Let `X` be a weakly pseudoconvex complex manifold (C7.4) of dimension `n` with a Kähler metric `ω`, `L` a Hermitian
holomorphic line bundle, `E` a Hermitian holomorphic vector bundle of rank `r`, and `s ∈ H⁰(X, E)` generically
transverse to the zero section. Let `Y = {x : s(x) = 0, Λ^r ds(x) ≠ 0}`, of dimension `n − r`, and write `{iΘ(E)s, s}`
for the real `(1,1)`-form obtained by pairing `iΘ(E)s` with `s` in the metric of `E`. Assume that
`iΘ(L) + r·i∂∂̄log|s|²` is semipositive and that there is a continuous function `α ≥ 1` with
`iΘ(L) + r·i∂∂̄log|s|² ≥ α^{−1}{iΘ(E)s, s}/|s|²` and `|s| ≤ e^{−α}` on `X`. Prove: every holomorphic section `f` of
`K_X ⊗ L` over `Y` with `∫_Y |f|²/|Λ^r(ds)|² dV_{Y,ω} < ∞` extends to a holomorphic section `F` of `K_X ⊗ L` over `X`
with `∫_X |F|²/(|s|^{2r}(−log|s|)²) dV_{X,ω} ≤ C_r ∫_Y |f|²/|Λ^r(ds)|² dV_{Y,ω}`, where `C_r` depends only on `r`.

(Ohsawa–Takegoshi 1987; Manivel 1993; Demailly 2000; in this form Demailly, *Analytic Methods*, Th. 13.6,
pp. 125–126, stated there for `∂̄`-closed `(0,q)`-forms, of which this is the case `q = 0`.)

(b) *Plurisubharmonic weights on bounded domains.* Let `Ω ⊂ ℂⁿ` be a bounded pseudoconvex domain, `E` a Hermitian
holomorphic vector bundle of rank `r` on `Ω` with bounded curvature tensor, and `s ∈ H⁰(Ω, E)` transverse to the zero
section at every point of `Y = s^{−1}(0)`, with `|s| ≤ e^{−1}` on `Ω`. Prove: there is a constant `C > 0` depending
only on `E` such that for every plurisubharmonic `φ` on `Ω` and every holomorphic function `f` on `Y` with
`∫_Y |f|²e^{−φ}/|Λ^r(ds)|² dV_Y < ∞` there is a holomorphic `F` on `Ω` with `F|_Y = f` and
`∫_Ω |F|²e^{−φ}/(|s|^{2r}(−log|s|)²) dV_Ω ≤ C ∫_Y |f|²e^{−φ}/|Λ^r(ds)|² dV_Y`; volumes and the norm of `Λ^r(ds)` are
those of the Euclidean metric of C7.1. (Demailly, *Analytic Methods*, Cor. 13.9, p. 132.)

*Route.* (a) The method of Ohsawa–Takegoshi, Manivel and Demailly. Extend `f` to a smooth section `F̃` near `Y` and put
`G_ε = θ(|s|²/ε²)F̃` with a cut-off `θ`. On each `X_c ∖ {s = 0}`, where `X_c = {ψ < c}` is a sublevel set of a smooth
plurisubharmonic exhaustion and which carries a complete Kähler metric (C7.4 (ii)), solve `∂̄u_ε = ∂̄G_ε` for
`L`-valued `(n,1)`-forms with the weight `r·log|s|²` added to that of `L`, by the twisted estimate of C7.3 with `η`,
`ϑ` functions of `log(|s|² + ε²)`. The weight forces `u_ε = 0` on `Y`, the bounds are uniform in `c` and `ε`, and the
limits `ε → 0` and `c → ∞` with ComplexKahlerGeometry §3.5a conclude. The curvature operator `B` obtained this way is
only semidefinite, so the proof uses C7.3 (c) and removes the error term in the limit `δ → 0` (*Analytic Methods*,
Remark 13.5, p. 125, and the proof of Th. 13.6, pp. 126–130).

(b) `Ω` is Stein: for a continuous plurisubharmonic exhaustion `ψ`, Richberg's theorem (C5.4i) makes `ψ + |z|²` smooth
and strictly plurisubharmonic up to a bounded error, and R3.1's criterion (C1.5) applies. For smooth `φ` apply (a) to
the trivial line bundle with the metric `e^{−φ−A|z|²}` and `α ≡ 1`: since `i∂∂̄log|s|² ≥ −{iΘ(E)s, s}/|s|²` and the
curvature of `E` is bounded, a constant `A` depending only on that bound gives both hypotheses of (a), and
`e^{−A|z|²}` is bounded above and below on `Ω` (*Analytic Methods*, proofs of Cor. 13.8 and 13.9, p. 132). For a
general `φ`, take smooth plurisubharmonic `φ_k` decreasing to `φ` (C5.4j (c)) and pass to the limit:
`e^{−φ_k} ≤ e^{−φ}`, so the smooth case gives extensions `F_k` with norms bounded by the right side for `φ`. For
fixed `k₀` and `k ≥ k₀`, `e^{−φ_{k₀}} ≤ e^{−φ_k}`: the `F_k` are bounded in the space weighted by `e^{−φ_{k₀}}`, a
weak limit `F` extends `f` and satisfies the bound with `φ_{k₀}`, and `k₀ → ∞` by monotone convergence.

*Needs:* C7.1 (the Euclidean metric); C7.3 (the twisted estimate, (c)); C7.4 (weakly pseudoconvex manifolds, complete
metrics off analytic subsets); C5.4i, C5.4j (c) (regularisation on Stein manifolds); C1.5 (`SteinManifold`);
RealAnalyticGeometry R3.1; ComplexKahlerGeometry K4 (vector bundles and their curvature) and §3.5a (extension of
`L²_loc` `∂̄`-equations across analytic subsets).

### C7.9 Nadel's coherence theorem

Let `X` be a complex manifold of dimension `n` and `φ` quasi-plurisubharmonic on `X`. Prove that the multiplier ideal
`J(φ)` (C5.4g) is a coherent ideal sheaf. More precisely, let `B` be a bounded pseudoconvex open subset of a chart (for
instance a ball) such that `φ = v + ψ` on a neighbourhood of `B̄`, with `v` plurisubharmonic and `ψ` smooth; then on
`B`, `J(φ)` is the ideal generated by the Hilbert space `H(B, φ) = {f ∈ O(B) : ∫_B|f|²e^{−φ}dλ < ∞}`. (Nadel 1990;
Demailly, *Analytic Methods*, Prop. 5.7, p. 37, for plurisubharmonic `φ`.)

Prove also that `H(B, φ)` is a closed subspace of `L²(B, e^{−φ}dλ)` on which evaluation at each point of `B` is
continuous, so that it is a Hilbert space; the same holds for every bounded open `B ⊆ ℂⁿ` and every upper
semicontinuous `φ : B → [−∞, ∞)`, the case C7.13 uses. Indeed `φ` is bounded above, by `M_K` say, on the compact
`r`-neighbourhood of a compact `K ⊂ B`, `r > 0`, and `|f|²` is subharmonic, so for `f` holomorphic and `z ∈ K`,
`|f(z)|² ≤ (πⁿr^{2n}/n!)^{−1}·e^{M_K}·∫_{B(z,r)}|f|²e^{−φ}dλ`. Hence `L²(e^{−φ}dλ)`-Cauchy sequences in `H(B, φ)`
converge locally uniformly on `B`, and their limits are holomorphic. In the same generality (`B ⊆ ℂⁿ` bounded open,
`φ` upper semicontinuous), prove moreover that `H(B, φ)` is separable and that, for every orthonormal basis
`(σ_k)` of `H(B, φ)` and every `z ∈ B`, the reproducing kernel of `H(B, φ)` on the diagonal is the
squared norm of evaluation at `z`: `Σ_k|σ_k(z)|² = sup{|f(z)|² : f ∈ H(B, φ), ‖f‖ ≤ 1}`, so that the sum does not
depend on the basis. Given the continuity of evaluation, both are Hilbert-space theory. C7.13 uses them on a bounded
pseudoconvex domain `Ω` with the plurisubharmonic weight `mφ`.

*Route.* Fix `C` with `i∂∂̄ψ ≥ −C·i∂∂̄|z|²` near `B̄`. Then `φ̃ = φ + C|z|²` is plurisubharmonic on `B` and differs from
`φ` by a bounded smooth function, so it has the same multiplier ideal and the same weighted `L²` spaces on `B`
(C5.4g (a)). The logarithmic pole added below is plurisubharmonic but does not compensate a negative Levi form of `ψ`,
which is why `C|z|²` is added first.

- `H(B, φ)` generates a coherent ideal `I`, by the strong Noetherian property of coherent sheaves (C0.1a), as in the
  published proof (*Analytic Methods*, proof of Prop. 5.7, p. 37); and `I ⊆ J(φ)` on `B`.
- Let `x ∈ B`, `f ∈ J(φ)_x` with `∫_V|f|²e^{−φ} < ∞` on a neighbourhood `V ⊂ B` of `x`, `k ≥ 0`, and `θ` a cut-off
  equal to `1` near `x` with support in `V`. C7.1 (a) on the pseudoconvex `B`, with the plurisubharmonic weight
  `φ̃ + 2(n + k)log|z − x|`, gives `u` with `∂̄u = f∂̄θ`: the datum is supported where `|z − x| ≥ δ > 0`, so its weighted
  norm is at most a constant times `∫_V|f|²e^{−φ}`.
- `F = θf − u` is holomorphic on `B`; since `φ̃ + 2(n + k)log|z − x| ≤ φ + C′` on `B`, `∫_B|u|²e^{−φ} < ∞` and
  `F ∈ H(B, φ)`. Near `x`, `u = f − F` is holomorphic with `∫|u|²|z − x|^{−2(n+k)} < ∞` (`φ` is bounded above near
  `x`), so `u` vanishes to order `≥ k + 1` at `x`, as `∫_{|z|<ρ}|z|^{2j−2(n+k)}dλ = ∞` for `j ≤ k` (the computation in
  the route of C5.4e (i)).
- So `f ∈ I_x + 𝔪_x^{k+1}` for every `k`, and Krull's intersection theorem gives `J(φ)_x ⊆ I_x`.

Krull's theorem also shows that an ideal `𝔞` of `O_x` is closed under locally uniform limits of its elements: `𝔞 + 𝔪_x^l`
is the preimage of a subspace of the finite-dimensional `O_x/𝔪_x^l`, so it is closed, and `⋂_l(𝔞 + 𝔪_x^l) = 𝔞` by
Krull's theorem. C7.11 and C7.13 use this.

*Needs:* C0.1a (the strong Noetherian property); C5.4a, C5.4b, C5.4e, C5.4g; C7.1 (a); PDE §3.2a (the sub-mean-value
inequality on balls); ComplexKahlerGeometry K3 (coherence, Noetherianity of the local rings); Mathlib `HilbertBasis` and
`MeasureTheory.Lp` (the Hilbert space `H(B, φ)`, its separability and its orthonormal bases).

### C7.10 The restriction theorem

Let `Y` be a complex submanifold of a complex manifold `X` and `φ` plurisubharmonic on `X` with `φ|_Y ≢ −∞` on every
component of `Y`, so that `φ|_Y` is plurisubharmonic (C5.4a (c)). Prove `J(φ|_Y) ⊆ J(φ)·O_Y`, the image of `J(φ)` in
`O_Y`. (Demailly–Ein–Lazarsfeld 2000; Demailly, *Analytic Methods*, (15.1), p. 158.)

*Route.* *A hypersurface.* At `x ∈ Y = H`, take coordinates with `H = {z_n = 0}` and a polydisc `P = P′ × Δ_r` around
`x` on which `φ` is plurisubharmonic. For a germ `f ∈ J(φ|_H)_x`, shrink `P` so that `f` is holomorphic on `P ∩ H` with
`∫_{P∩H}|f|²e^{−φ} < ∞`. C7.7 on the pseudoconvex `P ⊂ ℂ^{n−1} × Δ_r` gives `F` holomorphic on `P` with
`F|_{P∩H} = f` and `∫_P|F|²e^{−φ} ≤ πr²∫_{P∩H}|f|²e^{−φ} < ∞`, so `F ∈ J(φ)_x`. *A submanifold of codimension `k`.*
Near `x`, `Y` is the last term of a chain `X = H_0 ⊃ H_1 ⊃ ⋯ ⊃ H_k = Y` of submanifolds, each a hypersurface in the
previous one. The restrictions of `φ` are plurisubharmonic (C5.4a (c)) and not `≡ −∞` near `x`, since `φ|_Y` is not;
apply the hypersurface case `k` times.

*Needs:* C7.7; C5.4a (restriction of plurisubharmonic functions); C5.4g.

### C7.11 Subadditivity of multiplier ideals

Prove `J(φ + ψ) ⊆ J(φ)·J(ψ)` for plurisubharmonic `φ, ψ` on a complex manifold `X`. (Demailly–Ein–Lazarsfeld 2000;
Demailly, *Analytic Methods*, Th. 15.2 (b), p. 159.)

*Route.* On `X × X` put `(φ ⊠ ψ)(x, y) = φ(x) + ψ(y)`. Then `J(φ ⊠ ψ) = J(φ) ⊠ J(ψ)`, the ideal generated by the
products: on a product of balls, `H(B₁ × B₂, φ ⊠ ψ)` is the Hilbert tensor product of `H(B₁, φ)` and `H(B₂, ψ)`
(Fubini), and C7.9, with the closedness of ideals under locally uniform limits proved there, gives the equality.
Restrict to the diagonal, which is cut out by `n` hypersurfaces, by C7.10: `(φ ⊠ ψ)` restricted to the diagonal is
`φ + ψ`.

*Needs:* C7.9, C7.10; C5.4g.

### C7.12 Strong openness

Prove `J(φ) = ⋃_{ε>0} J((1 + ε)φ)` for every plurisubharmonic `φ` on a complex manifold. (Guan–Zhou, *A proof of
Demailly's strong openness conjecture*, 2015, Theorem 1.1, pp. 1–2 of arXiv:1311.3781v1; another proof is Hiep 2014.)
The statement is local; `strongOpenness` states it on stalks at a point of an open subset of `ℂⁿ`, in terms of the
integrability of `|F|²e^{−φ}` and `|F|²e^{−(1+ε)φ}` near the point.

*Route.* The inclusion `⊇` is C5.4g (b). The inclusion `⊆` is a statement on stalks, and adding a constant to `φ`
changes neither side (C5.4g (a)), so at a point it is Guan and Zhou's theorem for a negative plurisubharmonic function
on the unit polydisc of `ℂⁿ`, cited from their published proof (Guan–Zhou 2015, Theorem 1.1, pp. 1–2 of
arXiv:1311.3781v1).

*Needs:* C5.4g; for the cited proof: an `L²` extension theorem from a hypersurface with a constant independent of
the domain and of the weights (C7.7 in the case of a coordinate hyperplane; the paper uses the form with negligible
weights on Stein manifolds, its Theorem 2.8), C7.9, ComplexKahlerGeometry K3 (local parametrisation of analytic
germs); §C-1.5 (the curve selection lemma for holomorphic germs, with the curve of (b), the paper's Lemma 2.11), and
C0.1a (the strong Noetherian property).

### C7.13 Demailly's approximation by Bergman kernels

Let `Ω ⊂ ℂⁿ` be a bounded pseudoconvex domain and `φ` plurisubharmonic on `Ω`, not `≡ −∞`. For `m ≥ 1` let
`(σ_{m,k})_k` be an orthonormal basis of the Hilbert space `H(Ω, mφ) = {f ∈ O(Ω) : ∫_Ω|f|²e^{−mφ}dλ < ∞}` (C7.9), and put
`φ_m = (1/m)log Σ_k|σ_{m,k}|²`, the logarithm of the diagonal of the (unweighted) reproducing kernel of `H(Ω, mφ)`.
Prove: there are constants `C₁, C₂` depending only on `n` and the diameter of `Ω` such that

(a) `φ(z) − C₁/m ≤ φ_m(z) ≤ sup_{|ζ−z|<r}φ(ζ) + (1/m)log(C₂/r^{2n})` whenever `B(z, r) ⊂ Ω`;

(b) `ν(φ, x) − 2n/m ≤ ν(φ_m, x) ≤ ν(φ, x)` for every `x ∈ Ω` (C5.4e);

(c) `φ_m → φ` pointwise and in `L¹_loc(Ω)`;

(d) the `σ_{m,k}` generate the multiplier ideal `J(mφ)` (C5.4g) on `Ω`.

(Demailly 1992; Demailly, *Analytic Methods*, Th. 14.2, pp. 136–137, for (a)–(c), with a weight half of the one here,
and Prop. 5.7 for (d).)

*Route.* `Σ_k|σ_{m,k}(z)|² = sup{|f(z)|² : f ∈ H(Ω, mφ), ‖f‖ ≤ 1}`, the squared norm of evaluation at `z`.

- *Upper bound.* `|f|²` is plurisubharmonic (C5.4a). The sub-mean-value inequality on `B(z, r)`, with the constant
  weight `m·sup_{B(z,r)}φ`, which dominates `mφ` there, gives
  `|f(z)|²e^{−m sup_{B(z,r)}φ} ≤ (n!/(πⁿr^{2n}))∫_{B(z,r)}|f|²e^{−mφ}dλ`, so `C₂ = n!/πⁿ`.
- *Lower bound.* At a point `z` with `φ(z) > −∞`, C7.7 applied `n` times, along coordinate hyperplanes through `z` (the
  bounded `Ω` lies in `ℂ^{n−1} × D` for a disc `D`), gives `f ∈ H(Ω, mφ)` with `f(z) = 1` and `‖f‖² ≤ C·e^{−mφ(z)}`,
  `C` depending on `n` and the diameter, so `Σ_k|σ_{m,k}(z)|² ≥ e^{mφ(z)}/C`.
- (b) follows from (a) and C5.4e (b): the upper bound of (a) gives `ν(φ_m, x) ≥ ν(φ, x) − 2n/m`, the lower bound gives
  `ν(φ_m, x) ≤ ν(φ, x)`. (c) follows from (a), letting `m → ∞` and then `r → 0` (upper semicontinuity of `φ`), and
  dominated convergence.
- (d) The argument of C7.9, on `Ω` with C7.1 (a) and the weight `mφ`, shows that `H(Ω, mφ)` generates `J(mφ)`. Each
  element of `H(Ω, mφ)` is an `L²` limit, hence a locally uniform limit, of finite combinations of the `σ_{m,k}`, so by
  the closedness of ideals of `O_x` (C7.9) the `σ_{m,k}` generate the same ideal.

*Needs:* C7.1 (a); C7.7; C7.9 (the separable Hilbert space `H(Ω, mφ)` and the diagonal of its reproducing kernel as
the squared norm of evaluation, for the route's first line; its argument and the closedness of ideals of `O_x`, for
(d)); C5.4a, C5.4e, C5.4g; PDE §3.2a (the sub-mean-value inequality); Mathlib `HilbertBasis`.

### C7.14 Siu's analyticity theorem

Let `X` be a complex manifold and `φ` plurisubharmonic on `X`. Prove: for every `c > 0` the set
`E_c(φ) = {x ∈ X : ν(φ, x) ≥ c}` is a closed analytic subset of `X`. The same holds for quasi-plurisubharmonic `φ`, a
smooth term changing no Lelong number (C5.4e). In particular, for a singular Hermitian metric with
plurisubharmonic weights on a line bundle (C5.4f), the set where the Lelong number `ν(φ, x)/2` of its Chern current
`(i/2π)∂∂̄φ` (C5.4e (c)) is at least `c` is a closed analytic subset. (Siu 1974; Demailly, *Analytic Methods*,
Cor. 14.3, p. 138.)

*Route.* The question is local, and a smooth term changes no Lelong number (C5.4e), so let `φ` be plurisubharmonic on
a ball `Ω`, with the `φ_m` of C7.13. By C7.13 (b), `E_c(φ) ∩ Ω = ⋂_{m≥m₀}{x : ν(φ_m, x) ≥ c − 2n/m}`. For
`φ_m = (1/m)log Σ_k|σ_{m,k}|²`, the set `{x : ν(φ_m, x) ≥ a}` is the common zero set of the derivatives of order
`< ma/2` of all `σ_{m,k}`, an analytic set. A decreasing intersection of analytic sets is analytic (C0.1a).

*Needs:* C7.13; C5.4e; C0.1a (intersections of analytic subsets); ComplexKahlerGeometry K3 (analytic subsets).

### C7.15 Demailly's global approximation by functions with analytic singularities

Let `X` be a compact complex manifold of dimension `n` with a Hermitian metric `ω`, `α` a smooth closed real
`(1,1)`-form, `γ` a continuous real `(1,1)`-form, and `φ` quasi-plurisubharmonic on `X` with `α + i∂∂̄φ ≥ γ`. Prove:
there are quasi-plurisubharmonic functions `φ_m` on `X` with analytic singularities of coefficient `1/m` (locally
`φ_m = (1/m)·log Σ_j|g_j|² + w` with `w` bounded, as in C5.4f (c)) and numbers `ε_m → 0` such that
`φ ≤ φ_m ≤ sup_{|ζ−x|<r} φ(ζ) + C(|log r|/m + r + ε_m)` in the coordinate open sets of a finite cover of `X`, with
`φ(x) < φ_m(x)` wherever `φ(x) > −∞`, `φ_m → φ` pointwise and in `L¹(X)`, `α + i∂∂̄φ_m ≥ γ − ε_mω`, and
`ν(φ, x) − 2n/m ≤ ν(φ_m, x) ≤ ν(φ, x)` for every `x ∈ X`. (Demailly 1992, Proposition 3.7; Demailly, *Analytic
Methods*, Th. 14.12, pp. 142–143, with a weight half of the one here.)

*Route.* Demailly's proof. Cover `X` by finitely many small coordinate balls `B_j` with centres `x_j`. Write
`α = i∂∂̄g_j` on `B_j` and choose a quadratic polynomial `q_j` with `i∂∂̄q_j = −γ(x_j)`. Since `γ` is continuous,
`ψ_j = φ + g_j + q_j + δ_j|z − x_j|²` is plurisubharmonic on `B_j` once `δ_j` exceeds the oscillation of `γ` on `B_j`
(in the coordinates); it is to `ψ_j`, not to `φ + g_j`, that C7.13 applies. The local approximants
`(1/m)log Σ_k|σ_{m,k}|² − g_j − q_j − δ_j|z − x_j|²` lose a constant multiple of `δ_j` in curvature against `γ`. They
are glued as in Demailly's proof: with cut-offs `θ_j` equal to `1` on smaller concentric balls,
`φ_m = (1/m)log Σ_j θ_j² e^{m·v_j}`, where `v_j` is the `j`-th local approximant plus a small multiple of
`ρ² − |z − x_j|²` (`ρ` the radius of the smaller ball), which makes it smaller near the boundary of its ball than the
approximants of the neighbouring balls; the Hessian of this expression is bounded below by those of the `v_j` up to an
error controlled by the cut-offs (Demailly 1992, Lemma 3.5; *Analytic Methods*, Lemma 14.11, pp. 140–141). That two
local approximants differ on an overlap by an error tending to `0` after division by `m` is Demailly 1992, Lemma 3.6,
proved there in §4 (*Analytic Methods*, Lemma 14.10, p. 140): a function of one weighted space is corrected to a
function of the other with the same value at a given point by solving `∂̄` with C7.1 for a weight with a logarithmic
pole at that point. The balls shrink as `m → ∞`, so that `ε_m → 0`. The comparison C7.13 (a) alone does not suffice
for the gluing: its two sides differ by `sup_{B(z,r)}φ − φ(z)`, which is unbounded near the poles.

Each local approximant has analytic singularities. Fix `x₀` and `N` such that `σ_{m,1}, …, σ_{m,N}` generate, at `x₀`,
the ideal of all `σ_{m,k}` (Noetherianity of `O_{x₀}`). Let `σ*(ζ) = conj(σ(ζ̄))`. The partial sums of
`K(z, ζ) = Σ_kσ_{m,k}(z)σ*_{m,k}(ζ)` lie in the ideal of `O_{ℂ^{2n},(x₀,x̄₀)}` generated by the `σ_{m,i}(z)σ*_{m,j}(ζ)`,
`i, j ≤ N`, and converge locally uniformly (Cauchy–Schwarz, and Dini's theorem for `Σ_k|σ_{m,k}|²`), so by the
closedness of ideals (C7.9) `K = Σ_{i,j≤N}a_{ij}(z, ζ)σ_{m,i}(z)σ*_{m,j}(ζ)` with `a_{ij}` holomorphic near `(x₀, x̄₀)`.
At `ζ = z̄`, by Cauchy–Schwarz, `Σ_{k≤N}|σ_{m,k}|² ≤ Σ_k|σ_{m,k}|² ≤ (sup‖(a_{ij})‖)·Σ_{k≤N}|σ_{m,k}|²` near `x₀`. The
glued function is the logarithm of a locally finite sum of such exponentials with bounded factors, so it has analytic
singularities, and bounded corrections change no Lelong number, so the bounds of C7.13 (b) pass to `φ_m`.

*Needs:* C7.1, C7.9, C7.13; C5.4b, C5.4e, C5.4f (analytic singularities).

**Checks.**

- On `X = ℙ¹` (`n = 1`) with `γ = 0`, let `h` be the Fubini–Study metric on `O(1)`, `s` a section with a simple zero
  at `x`, `φ = log|s|²_h` and `α = iΘ_h(O(1))`, so that `α + i∂∂̄φ = 2π[x] ≥ 0` (C5.4f (b)). Then `ν(φ, x) = 2`, so
  `ν(φ_m, x) ≥ 2 − 2/m > 0` for `m ≥ 2`, and a positive Lelong number forces the value `−∞` (C5.4e (b)):
  `φ_m(x) = −∞ = φ(x)`. The lower bound `φ ≤ φ_m` cannot be strict at `x`.

### C7.15a Regularisation of quasi-plurisubharmonic functions on Kähler manifolds

Let `(X, ω)` be a Kähler manifold, `φ` quasi-plurisubharmonic on `X` and `θ` a continuous real `(1,1)`-form with
`i∂∂̄φ ≥ θ`. Prove: there are smooth functions `φ_t` on `X` (`0 < t ≤ 1`), increasing in `t` and tending to `φ`
pointwise as `t → 0`, continuous real `(1,1)`-forms `γ_t ≥ θ` and continuous functions `λ_t`, increasing in `t`, with
`i∂∂̄φ_t ≥ γ_t − λ_tω`; `γ_t` tends almost everywhere to the absolutely continuous part of `i∂∂̄φ`; `λ_t(a) → 0` at
every point `a` with `ν(φ, a) = 0`, hence almost everywhere; and `λ_t → 0` uniformly on compact sets if all Lelong
numbers of `φ` vanish (Demailly 1982, Théorème 9.1, p. 504).

*Needs:* C5.4b (quasi-plurisubharmonic functions); C5.4e (Lelong numbers); C5.4 (`CurrentCalculus`: positive
currents).

### C7.16 Demailly's estimate for singular metrics

Let `(X, ω)` be a weakly pseudoconvex Kähler manifold (C7.4) of dimension `n`, `L` a holomorphic line bundle with a
singular Hermitian metric `h` whose local weights are quasi-plurisubharmonic (C5.4f), and suppose `iΘ_h(L) ≥ εω` as
currents for a constant `ε > 0`. Prove: for every `q ≥ 1` and every `L`-valued `(n,q)`-form `g` with `∂̄g = 0` and
`∫_X|g|²_{h,ω}dV_ω < ∞` there is an `(n,q−1)`-form `u` with `∂̄u = g` and
`∫_X|u|²_{h,ω}dV_ω ≤ (1/(qε))∫_X|g|²_{h,ω}dV_ω`. More generally, if `iΘ_h(L) ≥ εω` for a continuous function `ε > 0` on
`X`, the same holds with `ε^{−1}` inside both integrals: every such `g` with `∫_Xε^{−1}|g|²_{h,ω}dV_ω < ∞` is `∂̄u` with
`∫_X|u|²_{h,ω}dV_ω ≤ (1/q)∫_Xε^{−1}|g|²_{h,ω}dV_ω`.

(Demailly 1982, Théorème 5.1, p. 475; *Analytic Methods*, Th. 5.2 with the remark after it, p. 34, and Cor. 5.3,
p. 35.)

*Route.* Demailly's proof (Demailly 1982, §5: Théorème 5.1, p. 475, proved on pp. 476–480). `X` carries a complete
Kähler metric (C7.4 (i)). Write `h = e^{−φ}h₀` with `h₀` smooth and `φ` quasi-plurisubharmonic. The absolutely
continuous part of `iΘ_h(L)` is `≥ εω` almost everywhere, so the datum measured by it is at most
`(1/q)ε^{−1}|g|²_{h,ω}` pointwise (the comparison used in C7.5; Demailly 1982, Lemme 3.2 (3.4), p. 469). The proof
approximates `h` from below by an increasing sequence of metrics of class `C²` converging to `h` almost everywhere,
whose curvature is bounded below by continuous forms converging almost everywhere to that absolutely continuous part,
up to a loss `λ_μω` with `λ_μ → 0` almost everywhere and `λ_μ` bounded by one continuous function; the
regularisation of quasi-plurisubharmonic functions on Kähler manifolds supplies such a sequence (C7.15a; Demailly
1982, Théorème 9.1 with Remarque 9.2, pp. 504–505). For each approximating metric the a priori inequality behind C1.4
is used for complete metrics `ω + δω̂`, with the loss as an error term, by induction on `n − q`; weak limits give the
solution and the bound.

*Needs:* C7.4 (i); C7.5 (the pointwise comparison); C1.4; C5.4b, C5.4f; for the cited proof, C7.15a (the
regularisation theorem).

### C7.17 Nadel's vanishing theorem

Let `(X, ω)` be a weakly pseudoconvex Kähler manifold (for instance compact Kähler) and `h` a singular Hermitian
metric on a holomorphic line bundle `L` with quasi-plurisubharmonic weights and `iΘ_h(L) ≥ εω` for a continuous
function `ε > 0` on `X` (for instance a constant). Prove `H^q(X, K_X ⊗ L ⊗ J(h)) = 0` for every `q ≥ 1`. (Nadel 1990;
Demailly, *Analytic Methods*, Th. 5.11, p. 39.)

*Route.* The sheaves `𝓛^{n,q}` of `L`-valued `(n,q)`-forms `u` with `|u|²_h` and `|∂̄u|²_h` locally integrable form a
fine resolution of `K_X ⊗ L ⊗ J(h)`, a coherent sheaf (C7.9): in degree zero by the definition of `J(h)` (C5.4g), and
in positive degree by C7.16 on small balls, where every weight is plurisubharmonic up to a smooth term with curvature
`≥ εω`. A `∂̄`-closed global section `g` of `𝓛^{n,q}` satisfies `∫_X|g|²_{h,ω}dV_ω < ∞` and
`∫_Xε^{−1}|g|²_{h,ω}dV_ω < ∞` after the weight is multiplied by `e^{−χ(ψ)}`, for a smooth plurisubharmonic exhaustion
`ψ` and a convex increasing `χ` of fast growth;
this only increases the curvature and does not change `J(h)`. C7.16, in its form with a continuous `ε`, then solves
`∂̄u = g` globally, and fine resolutions compute sheaf cohomology (ComplexKahlerGeometry K2).

*Needs:* C7.16; C7.9; C5.4g; ComplexKahlerGeometry K2 (fine resolutions, the Dolbeault theorem).

### C7.18 Separation of points and jets by multiplier ideals

In the setting of C7.17, let `Z = V(J(h))` and let `x_1, …, x_r` be pairwise distinct isolated points of `Z`. Prove that
the restriction map `H⁰(X, K_X ⊗ L) → ⊕_i (K_X ⊗ L ⊗ O_X/J(h))_{x_i}` is surjective. In particular, if
`J(h)_{x_i} = 𝔪_{x_i}` for each `i`, sections of `K_X ⊗ L` separate the points `x_1, …, x_r`; and if `J(h)_x ⊆ 𝔪_x^{s+1}`
with `x` isolated in `Z`, they generate all `s`-jets at `x`, since `O_{X,x}/J(h)_x` maps onto `O_{X,x}/𝔪_x^{s+1}`.
(Demailly, *Analytic Methods*, Cor. 5.12, p. 40.)

*Route.* The exact sequence `0 → K_X ⊗ L ⊗ J(h) → K_X ⊗ L → K_X ⊗ L ⊗ O_X/J(h) → 0` and
`H¹(X, K_X ⊗ L ⊗ J(h)) = 0` (C7.17) make `H⁰(K_X ⊗ L) → H⁰(K_X ⊗ L ⊗ O_X/J(h))` surjective. `O_X/J(h)` is supported on
`Z`, and the stalks at the distinct isolated points `x_1, …, x_r` form a direct summand `⊕_i (K_X ⊗ L ⊗ O_X/J(h))_{x_i}`
of its global sections, each point counted once.

*Needs:* C7.17; C7.9 (coherence of `J(h)`).

### Dependencies

§C-1.5 (curve selection); C0.1a (the strong Noetherian property); C1.3–C1.5 (curvature conventions, `weightedDolbeaultEstimate`,
`SteinManifold` and the complete Kähler metric of an exhaustion); C5.4 (`CurrentCalculus`) and C5.4a–C5.4j;
RealAnalyticGeometry R3.1; ComplexKahlerGeometry K2 (fine resolutions and the Dolbeault theorem), K3 (analytic
subsets, coherence, Noetherianity of the local rings), K4 (holomorphic vector bundles and their curvature), §4.2a
(curvature of holomorphic sub-bundles and quotient bundles), K5b.0, K6.0, and §3.5a (extension of `L²_loc`
`∂̄`-equations across nowhere dense analytic subsets); PDE §3.2a (the sub-mean-value inequality for subharmonic
functions with values in `[−∞, ∞)`) and §3.4 (Perron's solution, for the Green function of C7.7); Mathlib
`HilbertBasis` and `MeasureTheory.Lp`. No section of Layers C-1 to C6 uses this layer.

## Worked examples

These computations cross the layers and fix the normalisations that consumers rely on. Each one is
an instance of the named targets, not a separate theorem.

1. **Twists and nilpotent points.** On `P¹`: `h⁰(O(2)) = 3`, `h¹(O(−2)) = 1`, `O(−1)` acyclic, both
   algebraically and analytically, with `HigherImageComparison` matching the Laurent bases
   (`analyticTwistCohomology`). The double point `Spec ℂ[ε]/(ε²) ⊂ P¹` has `H⁰(O) = ℂ[ε]/(ε²)` of
   length two, and multiplication by `ε` is a nonzero square-zero endomorphism that analytification
   keeps (`CoherentAnalytification`, `projectiveGeometricDictionaries`).
2. **An elliptic curve.** For an elliptic curve `E` over `ℂ`, taken as a proper smooth connected
   `ℂ`-scheme of dimension one with `dim H¹(E, O_E) = 1` and a marked `ℂ`-point, `H⁰(E, Ω¹)` is the
   one-dimensional space of invariant differentials, it is the `(1,0)` part of `H¹_dR(E) ≅ H¹(E^an, ℂ)` (`properDeRhamBetti`, `kaehlerHodgeDecomposition`), and
   `H¹(E^an, ℤ)` is free of rank two with the alternating intersection form (`multiplicativePeriodInterface`).
   A holomorphic isogeny of the analytifications is the analytification of an algebraic isogeny,
   with its group law, finite kernel and degree (`familyMorphismInterface`). No uniformization
   theorem is proved here. The description of `E` excludes the nearest wrong carriers, each by the
   one clause it fails: the dimension excludes `E × P¹`, which has `h¹(O) = 1`; the value of `h¹(O)`
   excludes `P¹` and a genus-two curve, which have `h¹(O) = 0` and `2`; connectedness excludes
   `E ⊔ P¹`, which has dimension one and `h¹(O) = 1`; smoothness excludes the projective nodal cubic
   `y²z = x³ + x²z`, which has `h¹(O) = 1` but whose analytification, a sphere with two points
   identified, has `H¹` of rank one.
3. **The logarithmic loop.** On `G_m`, `Res₀(dz/z) = 1` and the positive loop period is `2πi`
   (`curveResidueLocalization`, the torus period of `HolomorphicDeRham`). `Ω^•(log D)(−D)` computes compact
   support cohomology and its image in `H¹` is the parabolic part, which vanishes for `G_m`
   (`CurveLogComplex`).
4. **Modular normalisation.** With `q = e^{2πiτ}`, `dq/q = 2πi dτ`: the factor `2πi` is the period
   of `dz/z` fixed above (the torus period of `HolomorphicDeRham`), and the comparison maps of this roadmap
   carry it unchanged. A downstream Kodaira–Spencer identification, such as that of
   ModularCurvesPartII matching `f(q)(du/u)²` (with `du/u` the relative differential of the Tate
   curve) to `f(q) dq/q` on the base, is not constructed or used here.
5. **Proper moduli fibres.** The proper ambient spaces of PEL moduli and of Baily–Borel
   compactifications, with their nilpotent coherent ideals, use the analytic carrier of C0; the
   proper-source comparison keeps graph projections (`properSourceMorphismAlgebraicity`), while the
   nonproper definable Chow step is outside this roadmap.
6. **Relative Hodge and characters.** Over the dual numbers in characteristic zero, the relative Hodge
   bundles are free and commute with base change (`relativeHodgeBundles`); for a finite group of
   invertible order, each character idempotent cuts out a vector-bundle summand. For the identity of
   the standard log point the relative log de Rham complex is `ℂ` in degree `0` and its monodromy is
   `N = 0` (`properLogGagaMonodromy`).
7. **Integral realization.** The algebraic de Rham realization, its rational and integral Betti
   coefficient maps, products and trace (`properDeRhamBetti`, `multiplicativePeriodInterface`) are
   compatible; torsion stays in `H_ℤ` and is killed only by the named coefficient change.

## Downstream consumers

| Consumer | Supplied targets and coefficient boundary |
| --- | --- |
| LefschetzPencilsAndVanishingCycles §0.8a | §§C6.0–C6.6 / `complexAlgebraicTopology`, `topologicalCoefficientComparison`, `riemannExistence`, `artinComparison`, `artinComparisonCompactSupport`, `relativeArtinComparison`, `artinSmoothTrace`, `adicArtinComparison` supply general comparisons, including the finite/integral/rational smooth trace with the complex orientation; nearby-cycle/inertia compatibility is its application. |
| InverseGaloisAndArithmeticFundamentalGroups §§IG.3.1, IG.5.5 and its Hurwitz topology | Uses C6's finite covers/local coefficients, ordinary comparison on finite-type complex schemes and compact/rational comparison on separated ones. Its puncture, ramification, opposite-group and chosen-path adapters retain their own conventions. |
| SchemeAndStackFoundations' finite/adic comparison boundary | §§C6.3–C6.6 supply Artin comparison; its generic site and pro-étale topos foundations remain the inputs to the coefficient owners. |

- **MotivesAndAlgebraicCycles, MC.2** use the algebraic de
  Rham and Betti realizations with `properDeRhamBetti`, `multiplicativePeriodInterface` and
  `chernFubiniStudyIntersection` (functoriality, coefficient change, products, trace, first Chern class
  and intersection normalisation).
- **AlgebraicModuliForArithmeticGeometry §§9.10–9.11** uses CrystallineCohomology
  CR.5:log-algebra.4/CR.5.1's algebraic divisorial-log and log de Rham core for its
  algebraic residue and vanishing results. C5.5–C5.7 supply the complex analytic and
  Hodge comparison adapters on that shared core.
- A theory of variations of Hodge structure can import the ordinary connection and curvature,
  canonical logarithmic extensions and the Gauss–Manin comparison, the proper logarithmic comparison
  with its monodromy triangle and residue normalisation, and the geometric pure Hodge structure and
  relative Hodge bundles; variations, period maps and limiting Hodge structures are not built here.
- **AbelianSchemesAndArithmeticModuli**, **PELModuli**, **ShimuraVarieties**,
  **ShimuraCompactifications**, **AutomorphicBundles** and **AlgebraicModularFormsAndSerreWeights** use
  coherent analytification, the GAGA dictionaries and the proper-source morphism comparison; Borel's
  algebraicity of nonproper maps is ShimuraVarieties' own V3.
- **K3Surfaces §1.1** and **GeometricQuantization §3.3** use C5.4's identification of the
  connecting image of a holomorphic line-bundle class under ComplexKahlerGeometry K4.P's
  exponential sequence with `integralLineBundleChernClass` in singular cohomology; the
  frame-torsor bijection onto `H¹(M,O_M^×)` and the exponential segment they read on line-bundle
  classes are K4.P's.
- **MordellLawrenceVenkatesh**, **InverseGaloisAndArithmeticFundamentalGroups**,
  **Polylogarithms**, **PeriodsAndSpecialValues** and
  **LefschetzPencilsAndVanishingCycles** use the analytic image theorems, Chow's theorem, the affine
  curve comparison, the Gauss–Manin connection, the residue and period normalisations and the
  integration of C5.4.
- **MordellLawrenceVenkatesh §3.10** uses C4.5's `analyticConnectednessComparison`, the comparison
  of connected components and irreducibility for every complex scheme locally of finite type, which
  C4.5 owns; **InverseGaloisAndArithmeticFundamentalGroups** and **ModularCurvesPartII** use C4.5's
  affine-curve interfaces `affineCurveCompletionInterface`, `puncturedRiemannSurfaceConnected` and
  `affineCurveConnectedness`.
- **MordellLawrenceVenkateshPartII §8.6** uses C5.8's residue description of the Hodge filtration of
  a smooth projective hypersurface by the graded pieces of its Jacobian ring.
- **MappingClassGroupsAndCanonicalRepresentations §§4.5, 5.4, 5.6, 5.7, 5.9 and 6.3** use C6.7's
  direct images of local systems of `A`-modules along the punctured universal curve, their fibre
  and group-cohomology descriptions and the projection formula.
- **SeveralComplexVariablesDictionary §§2.1, 2.2 and 2.6** use C-1.6's holomorphic vector fields and
  holomorphic submersions of complex spaces, and its **§4.6** uses C0.8's resolution of complex
  analytic germs and C1.10's direct image theorem for the geometric genus of a normal surface
  singularity; it also uses §§C-1.1, C-1.3, C0.1, C0.5, C0.6, C1.9 and C5.1.

## Existing formalizations outside Tau Ceti

This section records provenance only; it changes no target, owner or hypothesis above.

[AxiomMath/Stacks](https://github.com/AxiomMath/Stacks/tree/c496df0d9beea9deaeabcea8492605f9a0a2313b)
is an Apache-2.0 Lean formalization of the Stacks Project whose declarations carry `@[stacks TAG]`,
so every Stacks tag cited in this roadmap can be looked up there. It is not a Lake dependency and
has its own Lean and Mathlib pins, and the directories below lie in its AI-written
`StacksFrontier` tier, not its human-reviewed `StacksCore`. A statement read there is compared
with the target here before use; a proof adapted rather than rewritten keeps the Apache-2.0
attribution, and porting a file is agreed with that repository's maintainers first. The Stacks
Project has no complex analytic geometry, so C-1–C2, C4, C6, C7 and every analytic or Betti statement
of C5 have no counterpart there; the overlap is with the algebraic inputs.

- **[`AlgebraicGeometry/DeRham`](https://github.com/AxiomMath/Stacks/tree/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/DeRham).**
  [`SchemeComplex.lean`](https://github.com/AxiomMath/Stacks/blob/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/DeRham/SchemeComplex.lean)
  (tag 0FKQ) is the relative de Rham complex of any morphism of schemes, of which C5.1's
  `AlgebraicDeRham` is the case of a smooth scheme over a field of characteristic zero.
  [`GaussManinConnection.lean`](https://github.com/AxiomMath/Stacks/blob/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/DeRham/GaussManinConnection.lean)
  (tag 0FMN) is the Katz–Oda construction of C5.2's `GaussManin`, over a general base and assuming
  the de Rham cohomology sheaves flat;
  [`ArtinianRigidity/LocallyFreeRat.lean`](https://github.com/AxiomMath/Stacks/blob/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/DeRham/ArtinianRigidity/LocallyFreeRat.lean)
  proves them finite locally free for proper smooth morphisms over `ℚ`-schemes by rigidity over
  Artinian `ℚ`-algebras, an algebraic alternative to the Artinian step of C5.3's
  `relativeHodgeBundles`, which takes its lengths from `artinDeRhamBetti`.
  [`HodgeFiltration`](https://github.com/AxiomMath/Stacks/tree/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/DeRham/HodgeFiltration)
  builds the Hodge-to-de Rham spectral sequence, and
  [`HodgeSpreadingOut/CharZero.lean`](https://github.com/AxiomMath/Stacks/blob/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/DeRham/HodgeSpreadingOut/CharZero.lean)
  deduces its numerical degeneration over a field of characteristic zero from the Deligne–Illusie
  theorem, which it takes as a hypothesis; C5.3 proves degeneration over `ℚ`-bases from
  `properPureHodge`.
  [`LogPoles`](https://github.com/AxiomMath/Stacks/tree/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/DeRham/LogPoles)
  builds de Rham complexes with log poles along an effective Cartier divisor and their residue
  sequences, overlapping CrystallineCohomology CR.5.1's log de Rham core and C5.7's
  `CurveLogComplex`. Its cup-product files give the wedge product that
  `multiplicativePeriodInterface` compares, and its trace and duality files bear on the
  Hodge-cohomology trace of `properPureHodge`, which this roadmap builds from
  SchemeAndStackFoundations §§2.19–2.20; its Künneth, Gysin and Weil-cohomology files meet no
  target here.
- **[`AlgebraicGeometry/FormalGeometry`](https://github.com/AxiomMath/Stacks/tree/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/FormalGeometry).**
  Coherent adic systems, Grothendieck's existence and algebraization theorems for schemes, formal
  functions and derived completion on ringed sites. This roadmap consumes that material from
  AlgebraicModuliForArithmeticGeometry §7.8 (`properSpaceCompletionEquivalence`), JacobianChallenge
  Layer C and EnhancedDerivedSheaves §§0.1–0.4, so the overlap lies with those suppliers. Two
  algebraic-space theorems this roadmap owns are in sibling directories:
  [`Spaces/GrothendieckExistence/FlatExistenceTheorem.lean`](https://github.com/AxiomMath/Stacks/blob/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/Spaces/GrothendieckExistence/FlatExistenceTheorem.lean)
  (tag 0CXB) for C3.2b's `strongProperSupportExistence` and
  [`Quot/CoherentStackIsAlgebraic.lean`](https://github.com/AxiomMath/Stacks/blob/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/Quot/CoherentStackIsAlgebraic.lean)
  (tag 09DS) for C3.2c's `cohStack_algebraic`.
- **[`AlgebraicGeometry/Algebraization`](https://github.com/AxiomMath/Stacks/tree/c496df0d9beea9deaeabcea8492605f9a0a2313b/StacksFrontier/AlgebraicGeometry/Algebraization).**
  Material from the Stacks chapter *Algebraic and Formal Geometry*: algebraization of coherent
  formal modules on punctured spectra and Lefschetz-type completion equivalences. It shares no
  target with this roadmap, whose algebraization theorems (C1.9, C4.2–C4.4) start from analytic
  objects.

## Scope and ownership

The roadmap owns C-1's extension of supplied manifold local algebra to analytic spaces with
nilpotents and their analytification, proper coherent GAGA of C1.9,
and the algebraicity and component targets of C3.2a–C3.2g, as well as the analytic-space descent
of RealAnalyticGeometry R3.2's coherent module interface and operations, the curve selection lemma for holomorphic
germs, and the strong Noetherian property of coherent analytic modules on complex manifolds; coherent
ideals and their nilpotent quotients; the identification of ComplexKahlerGeometry K4's
bundle–sheaf dictionary with this coherent category, including locally varying finite rank; the analytification functor on coherent algebraic modules with its
faithfulness and its tensor, Hom, dual and determinant comparisons; the canonical exchange map for
higher direct images; the Cartan–Remmert fibre-dimension loci. The comparison of the supplied Dolbeault resolution with this coherent category, the
complex-geometric transports of RealAnalyticGeometry R3.1's weighted theorem and
R3.2's manifold Cartan A/B to the strongly 1-complete analytic-space setting,
Montel's and Schwartz's theorems, Cartan–Serre finiteness, analytic projective twisting sheaves with their
cohomology, and Serre's analytic generation, vanishing and twist presentations. The base-change and
dictionary consequences of projective GAGA. Coherent analytic descent on étale presentations, the
quasi-coherator of an algebraic space (on AlgebraicModuliForArithmeticGeometry's `spaceDQCoh`),
its intrinsic products and limits obtained from EnhancedDerivedSheaves §§0.1–0.4's ringed-site
enhancement, replacements and coherent limits, Hall's
pseudo-coherence detection and derived GAGA for proper algebraic spaces. Remmert's and
Remmert–Stein's theorems, Chow's theorem with nilpotents, algebraization
with proper support, algebraicity of holomorphic maps from proper sources and of maps with algebraic
graphs, the morphism interfaces for families, and the comparison of connected components and
irreducibility under analytification for complex schemes locally of finite type, with its
affine-curve case. In
Layer C5: sheafification of the shared algebraic de Rham complex and the holomorphic de Rham complex, the holomorphic and relative Poincaré
lemmas, the analytic equivalence between flat connections and local systems with holomorphic
parameters, the nilpotent-retaining Artin-base de Rham–Betti comparison, analytification of differential
operators and proper hypercohomology comparison for operator complexes, small singular cochains and the sheaf–singular comparison for arbitrary abelian
coefficients, the proper de Rham–Betti comparison with its multiplicative and integral structure,
the identification of finite locally free holomorphic connections with ComplexKahlerGeometry
K4's carrier and absolute correspondence, the underlying-smooth analytification adapter for
Ehresmann fibrations and Betti local systems, the Gauss–Manin connection and the relative
comparison, the compatibility of supplied compact elliptic/Hodge theory with geometric
comparison maps, pure Hodge structures on proper smooth schemes, Deligne's relative Hodge theorem,
the complementary-form specialization of ComplexKahlerGeometry K5a's bundle tests and distributions
and its current calculus with positivity, mass and local regularization, plurisubharmonic,
quasi-plurisubharmonic and γ-plurisubharmonic functions on manifolds and reduced spaces with their
regularization, distributional characterization and Grauert–Remmert extension, Lelong numbers, Skoda's
integrability theorem and the complex singularity exponent, singular Hermitian metrics on line bundles with their
Chern currents, Poincaré–Lelong formula, analytic singularities and positivity notions, analytic multiplier ideals
with their comparison with algebraic multiplier ideals and analytic principalisation, regularised maxima,
Richberg's approximation, smooth regularisation in Kähler classes, with vanishing Lelong numbers and on Stein
manifolds, integration over analytic
cycles, positivity of (1,1)-forms, the integral first Chern class of a holomorphic line bundle
and the identification of the connecting image of ComplexKahlerGeometry K4.P's holomorphic
exponential sequence with it in singular cohomology, and the Chern normalisation, sheafification and analytification of
shared ordinary connections,
regular singularities, canonical logarithmic extensions, Deligne's Riemann–Hilbert equivalence and
nonproper comparison, the curve logarithmic and compact-support complexes with residues, and the
specializations and analytic adapters for shared logarithmic structures and de Rham complexes,
split log cotangent transitivity, and the proper logarithmic comparison over the standard log point. In Layer
C7: the extensions of C1.4's weighted theorem to plurisubharmonic weights on pseudoconvex domains, to the datum
measured by the Levi form, to the twisted Bochner–Kodaira–Nakano estimate and to metrics smooth off an analytic
subset; complete Kähler metrics on complements of analytic subsets; Skoda's division theorem; the Ohsawa–Takegoshi
extension theorem from a hyperplane with the optimal constant and the Ohsawa–Takegoshi–Manivel theorem, with its
form for plurisubharmonic weights on domains; Nadel's coherence of multiplier ideals, the restriction theorem,
subadditivity and strong openness; Demailly's approximation by Bergman kernels and by functions with analytic
singularities, and Siu's analyticity theorem; the regularisation of quasi-plurisubharmonic functions on Kähler
manifolds; Demailly's estimate for singular metrics, Nadel vanishing and the separation of points and jets by
multiplier ideals.

EtaleCohomologyFoundations §§G.1–G.3 owns `Compactification`, `DenseCompactification`,
their category, dense replacement, base change, Nagata existence and common refinements
for separated finite-type maps over qcqs bases, in namespace `TauCeti.AlgebraicGeometry`.
C4.3 uses this geometry with coherent coefficients. The étale support functors are
EtaleCohomologyFoundations §§0.7–0.8's constructions.

C6 owns the noncompact and algebraic-gluing extensions of AffineMorseLefschetz Layer 5
(A4.1) §5.1's finite marked-family triangulation of compact semialgebraic sets. It owns finite locally constant
module sheaves and their fibre-preserving equivalence with the finite-stalk full subcategory
of the native `TauCeti.LocalCoefficientSystem`, constructible topological coefficients,
their sheaf–cochain comparisons, Riemann existence,
the analytic-to-étale site morphism, and ordinary, compact-support and relative finite Artin
comparison. These use §C-1.1's analytic-space carrier
and analytification functor. InverseGaloisAndArithmeticFundamentalGroups uses the same cover
equivalence and comparison maps for its puncture, ramification and Hurwitz-space adapters.
C5.1's constant sheaf–singular comparison retains arbitrary abelian coefficients and its
non-Hausdorff domain; on Hausdorff CW spaces it uses and compares with CharacteristicClasses
C1.2b's locally acyclic singular-cochain sheaf resolution from `cechSingularCWTypeComparison`. C6 uses this shared constant
resolution and constructs the local-system sheaf resolution, stratified comparisons and
their support adapters. C6.1 owns the topological compact-support theory it uses:
extension by zero along an open inclusion is the pinned Tau Ceti exact left adjoint
`SheafExtensionByZero`, and C6.1 adds its stalk and section formulas, c-soft resolutions,
derived compact-support sections, the one-point-compactification comparison, localization
triangles and the compact-support sheaf/singular bridge on CW pairs through
CharacteristicClasses C1.2a. Hyperfunctions HF3a states extension by zero, `f_!`, c-soft
resolutions, the localization triangle, proper base change and the projection formula for
sheaves of `ℂ`-modules on finite-dimensional locally compact Hausdorff spaces; C6.1's
variant is for sheaves of modules over an arbitrary commutative ring (finite `Λ` in use)
without finite-dimensionality, and is identified with HF3a's on the common domain.
Generic direct local-system cochains and their topological identities come from
AlgebraicTopology Stage 6.1.

C6.6 is the single owner of the topological realization of normalized adic systems, its derived
inverse limit and rationalization, and integral/rational ordinary and compact-support Artin
comparison. EtaleCohomologyFoundations §§F.0–F.4 owns the finite/adic étale coefficient
categories and their geometric operations; EnhancedDerivedSheaves §§0.1–0.4 owns generic
enhancements, derived limits and completion. The dependency order is §§F.0–F.3 → C6.0–C6.5,
with §F.4 additionally supplying C6.6, followed by the nearby-cycle and inertia application
in LefschetzPencilsAndVanishingCycles §0.8a. C6 does not use that application to construct its comparisons.

The analytic ownership and stage order are:

| Interface | Owner and supplied stage | What this roadmap adds and what the supplier retains |
| --- | --- | --- |
| Parameter-dependent one-variable `∂̄` solver, local Dolbeault lemma and fine Dolbeault resolution | ComplexKahlerGeometry K2 | C1.1 compares K2's fine resolution with C0's sheaves. The scalar compact-support Cauchy–Green operator and the finite-rank Runge operator are scalar inputs K2 consumes; this roadmap does not consume them |
| Proper-submersion trivialization (Ehresmann's theorem) on real manifolds | SmoothBundlesConnections B1.5; ComplexComparisonPartII C5.2 `ehresmannFibration` | The smooth form (a proper surjective submersion is, on each connected component of the base, a locally trivial smooth fibre bundle with product charts; pullback and restriction of the Ehresmann connection) is SmoothBundlesConnections B1.5 and is not restated. C5.2 applies it to holomorphic submersions and to analytified proper smooth morphisms, with the base-change clause, and later roadmaps consume that holomorphic application from here |
| Integral first Chern class of holomorphic line bundles, the holomorphic exponential sequence and its curvature comparison | ComplexKahlerGeometry §4.5 (K4.P) (on every complex manifold, the unit sheaf, `Pic_hol(M) ≃ H¹(M,O_M^×)` by frame torsors with its tensor, dual, trivial-line and pullback laws, the holomorphic exponential sequence, the identification of its connecting map with the integral first Chern class of the underlying smooth line, and its curvature compatibility); CharacteristicClasses C1.5/C3 (the class of the underlying complex line, with C1.5's comparison with SmoothBundlesConnections B6 on smooth bases) and C4.1–C4.2 (rank-one curvature comparison); SmoothBundlesConnections B6.2 (the exponential first Chern class of circle bundles); ComplexComparisonPartII C5.4 | C5.4 defines `integralLineBundleChernClass` by the holomorphic-to-smooth forgetful adapter and CharacteristicClasses C1.5, identifies C1.9's analyticPicardGroup of a manifold with K4.P's `Pic_hol`, proves that K4.P's connecting image of `[L]` is the image of `integralLineBundleChernClass L` under `nonempty_sheafSingularComparison`, and identifies the Chern-connection form `(i/2π)Θ` with the real image of that class by CharacteristicClasses C4.2. The group of holomorphic line-bundle classes, its description in `H¹(M,O_M^×)` and the exponential sequence are K4.P's and are not restated |
| Native holomorphic sheaf, convergent local algebra and primitive Oka relations | ComplexKahlerGeometry K2–K4 | C-1 adds analytic quotients, nilpotents and gluing; RealAnalyticGeometry R3.2 supplies native coherence; C0 descends it to analytic spaces |
| Algebraic strict-SNC compactifications and labelled étale coordinates | ResolutionOfSingularitiesCharacteristicZero §1.3 (birth-ordered SNC boundary), §6.2 (SNC compactification), §6.4 (SNC coordinates) | The prescribed smooth quasi-projective open is unchanged in a smooth projective compactification with globally smooth labelled boundary components and local equation `t₁⋯t_b=0`; C-1.4 supplies `sncPolydiscChart` and `snc_exists_polydiscChart` by analytification and the analytic inverse-function theorem |
| Scheme analytification and its algebraic-to-holomorphic prefix | ComplexComparisonPartII C-1.1, C0.4 and C5.1–C5.2 | FormalConnectionsOpers F2.4 uses the same complex points, ring sheaf, open restrictions, fibre products, smooth charts and étale local isomorphisms. F2.4 retains fixed-model maximal atlases, second countability, tangent/derivation, toric, group and gauge comparisons; these use the prefix without proper GAGA |
| Ordinary algebraic differential operators and all-order principal parts | ComplexComparisonPartII C5.1 | C5.1 states the characteristic-free order predicate, commutator/order laws, localization and all-order principal parts with their universal property, and owns their analytic comparison. C5.1 is the single owner of these characteristic-free definitions and their laws. FormalConnectionsOpers F2.2 consumes from C5.1 the order predicate, relation module, principal-parts quotient, universal jet, composition maps and universal property; C5.1 does not consume FormalConnectionsOpers, which itself uses C-1.1, C0.3–C0.4 and C5.1–C5.2. The stage order is: the algebraic interface (no analytification or GAGA) → C5.1's `DifferentialOperatorAnalytification` → FormalConnectionsOpers F2.4's connection applications. F2.2 retains symbols, Atiyah sequences and Lie–Rinehart PBW, which assumes projectivity |
| Bundle–sheaf equivalence at fixed and componentwise varying rank, holomorphic connections and the absolute flat category equivalences | ComplexKahlerGeometry K4 on native Mathlib bundles and `SheafOfModules`, including K4.ComponentwiseFiniteRankAssembly (all connection-preserving maps, rank zero, the empty base and unbounded ranks across components) | C0.3 identifies K4's componentwise assembly with the finite locally free subcategory of `CoherentAnalyticModule`, comparing its clopen rank-stratum presentation with K4's componentwise one on the same section sheaf; C1.3 fixes Chern curvature conventions; C5.2's `holomorphicConnectionDictionary` identifies the analytic connection carriers with K4's and transports the algebraic connection operations; `analyticFlatConnectionLocalSystem` adds holomorphic parameters and specializes over a point to K4's full category equivalence |
| Bundle test sections and distributions | ComplexKahlerGeometry K5a's `BundleTest` and `BundleDistribution` | C5.4 transports these through the complex orientation and exterior wedge pairing; its bidegrees, positive cones, mass and complex-current extension theory use that same substrate |
| Local analytic-set mass and L¹ integration | ComplexKahlerGeometry K6.1's chart-local Lelong estimates and K5a's L¹ integration comparison | C5.4's `analyticSetLocalFiniteMass` globalizes the supplied estimates to pure-dimensional analytic subsets in arbitrary manifolds, without compactness or a Kähler hypothesis, and compares metrics and restrictions; C5.4 glues the general cycle current and proves closedness. C5.4 identifies the compact Kähler specialization of `AnalyticCycleIntegration` with K6.1's real de Rham functional, with the same orientation and multiplicities |
| Real dimension-graded currents and complex degree-graded currents | GeometricCurrents G1's real carrier, test-form identification and boundary; C5.4's `realComplexCurrentComparison` | K5a owns the general LF bundle-test/distribution foundation. G1 identifies its tests with K5a's real exterior-dual/density specialization without an ambient orientation, with equal LF topologies and the dual equivalence with `BundleDistribution`; C5.4 supplies the complex extension with the grading sign and the mass comparison. GeometricCurrents retains rectifiability, integral subgroups and minimizing-current geometry; C5.4 retains complex type, positivity, analytic cycles and comparison applications |
| Local bundle elliptic regularity, adjoints and symbols | ComplexKahlerGeometry K5a local estimates and K5b.0; K6.0 supplies local Kähler/Bochner identities | RealAnalyticGeometry R3.1 supplies their complete-metric weighted existence theorem, consumed in C1.4; the local inputs precede compact Hodge theory and use no C5.3 result |
| Compact bundle Sobolev, harmonic and Green theory | ComplexKahlerGeometry K5a–K5b.1; K6.1 supplies compact Kähler decomposition | C5.3 identifies the supplied maps with coherent and de Rham–Betti comparisons |
| Native coherent analytic module predicate, finite-presentation comparison and manifold calculus | RealAnalyticGeometry R3.2 item 0, over ComplexKahlerGeometry K4's ring sheaf | K3 retains primitive Oka relations and ideal generators; K3/K4 use R3.2's native predicate. C0.1–C0.3 uses the supplied predicate and its finite-presentation equivalence, descends it through analytic quotient charts, and identifies open/over-site, section/stalk/germ and bundle transports with C-1's analytic-space carriers |
| Complete-metric weighted theorem, graph-domain density, weighted regularity, Stein criteria and approximation; coherent manifold Cartan A/B | RealAnalyticGeometry R3.1–R3.2 | C1.4 transports the positive-definite `(n,k)` theorem to C0.3's bundle/sheaf dictionary and scalar forms; C1.5 uses the supplied Stein criteria, complete metrics, approximation and coherent Cartan package to obtain strongly 1-complete analytic-space A/B, retaining nilpotents. Real-analytic complexification, p-functions and neighborhood constructions remain in R3–R5 |
| Coherent analytification on algebraic spaces | ComplexComparisonPartII C0.7 | C1.9 uses its exact functor, coherent operations and canonical cohomology/exchange maps; C3 gives the derived upgrade |
| Subharmonic functions with values in `[−∞, ∞)` on Euclidean domains, the Riesz representation on balls and Hartogs' lemma | PDE §§3.2a and 3.4a | C5.4a–C5.4c, C5.4e, C5.4f and C5.4j read them for plurisubharmonic and quasi-plurisubharmonic functions on manifolds, and C7.13 uses the sub-mean-value inequality; the subharmonic statements are the supplier's and are not restated |
| Exponential integrability of `C²` plurisubharmonic functions and the `L¹` bound of `C²` quasi-plurisubharmonic functions | ComplexHessianEquations §§5.4 and 7.1 | C5.4e extends §7.1's local estimate to all plurisubharmonic functions; C5.4b states compactness and `L¹` bounds for quasi-plurisubharmonic functions that need not be `C²` |
| Extension of `∂̄`-equations with `L²_loc` data across nowhere dense analytic subsets | ComplexKahlerGeometry §3.5a | C7.5, C7.6 and C7.8 apply it to solutions on complements of analytic subsets |
| Curvature of holomorphic sub-bundles and quotient bundles (second fundamental form) | ComplexKahlerGeometry §4.2a | C7.6 applies it, with Skoda's inequality, to the kernel bundle of `g` in the route of Skoda's division theorem |
| Algebraic multiplier ideals on smooth varieties of characteristic zero | AlgebraicModuliForArithmeticGeometry §9.10 (`algebraicMultiplierIdeal`) | C5.4h proves that the analytic multiplier ideal of `c·log|a|²` is its analytification; the algebraic definition, its API and its vanishing are the supplier's |

Thus ComplexKahlerGeometry K2/K3/K4 → RealAnalyticGeometry R3.2 item 0 → C-1/C0.
K5a's local regularity, K5b.0 and K6.0 supply RealAnalyticGeometry R3.1's
weighted theorem independently of compact Hodge theory. R3.1 supplies C1.4's weighted
and scalar-form transports; R3.1–R3.2 supplies C1.5's Stein and coherent manifold
inputs. C0 uses R3.2's finite-type/relation predicate and its finite-presentation
equivalence (R3.2 item 0) on the shared native category.
Its additional descent and comparison maps concern C-1's analytic spaces, rather than
another manifold coherent category. RealAnalyticGeometry R3 uses neither C0 nor C1.
The ring-sheaf, primitive relation and local Bochner suppliers use neither the coherent
Cartan package nor its real-analytic applications.
The compact Kähler input follows the separate path RealAnalyticGeometry R3–R5 →
ComplexKahlerGeometry K6.1 → C5.3. Neither C0 nor C1 uses K6.1 or its triangulation inputs.
Every supply in this table runs in one direction: a supplier stage of another roadmap named
here uses no stage of this roadmap.

**Built in other roadmaps and cited.**

- *EtaleCohomologyFoundations, §§G.1–G.3.* Scheme compactification objects, dense
  replacement, Nagata compactification over qcqs bases, common refinements, cofilteredness
  and coherent choice comparison for coefficient functors that invert refinement arrows.

- *ReductiveGroups, §3A.5c–3A.5e.* The classical topology on complex points, the smooth charts of
  smooth complex schemes and the complex Lie group `G(ℂ)`; C-1.1 identifies them with the
  underlying space and charts of `X^an` and adds the analytic ring sheaf.
- *DerivedDeRhamCohomology, Layer 2, §§2.1–2.19.* The ordinary algebraic de Rham
  differential, its square-zero and graded Leibniz laws (`DeRham.d_squared`,
  `DeRham.d_leibniz`), `DeRham.complex A B`, and its pullback and complex-map API
  (`DeRham.pullback`, `DeRham.complexMap`) over arbitrary commutative rings. C5.1 sheafifies
  this core; its affine differential and functoriality are the supplier's constructions.
- *CrystallineCohomology, CR.1.3, “Modules with integrable connection and their de Rham
  complexes”.* The ordinary connection carrier over arbitrary commutative base rings, with
  extension, curvature, coefficient de Rham complex, base change, tensor and Hom. C5.2 uses the ordinary Kähler-differential case,
  sheafifies it on smooth schemes, and analytifies it; no PD or quasi-nilpotence condition
  enters the complex comparison.
- *CrystallineCohomology, CR.5:log-algebra.1–.4 and CR.5.1.* The paragraphs “Prelog rings”,
  “Étale log structures” (with the geometric-stalk test of the unit condition), “Associated log
  structures”, “Inverse image log structures”, “Integral monoids”, “Fine monoids”, “Saturated
  monoids” and “Log charts” of CR.5:log-algebra.1; “Log fiber products” of CR.5:log-algebra.2;
  “Log smooth morphisms” and “Kato chart criterion” of CR.5:log-algebra.3; “Divisorial log
  structures” of CR.5:log-algebra.4; and “Logarithmic differentials” and “Log de Rham
  complexes” of CR.5.1. These own the all-characteristic algebraic core. C5.5 uses that carrier on algebraic sites and builds
  its analytic adapter `logAnalytification`. The order is the ordinary Layer 2 core →
  CR.1.3 ordinary connections and CR.5 logarithmic cores → C5.1–C5.2 sheafification and
  C5.5 analytic adapters → C5.6–C5.7 comparisons. No supplier uses C5's GAGA or Hodge theory
  to construct these cores; the supplier section order between the crystalline and derived
  roadmaps is retained.
- *ResolutionOfSingularitiesCharacteristicZero, §§1.3, 5.5, 6.1, 6.2, 6.4.* The birth-ordered SNC
  boundary (§1.3), SNC compactification (§6.2) and SNC coordinates (§6.4), all prose targets
  of that roadmap: a smooth quasi-projective finite-type variety
  in characteristic zero embeds unchanged as a dense open in a smooth projective variety
  with reduced strict-SNC complement, globally smooth labelled components and local étale
  equations `t₁⋯t_b=0`. §C-1.4 supplies the analytic polydisc charts from this algebraic datum.
  For C4.5: the projective closure (§6.1), a reduced projective scheme containing a given reduced
  quasi-projective scheme as a dense open; and local-isomorphism resolution (§5.5), a proper
  surjective morphism from a smooth scheme onto a reduced finite-type characteristic-zero scheme,
  an isomorphism over its smooth locus and over a dense open whose inverse image is dense.
- *AlgebraicModuliForArithmeticGeometry, Layers 1–3.* Algebraic projective bundles, twisting sheaves and relative Serre
  generation and vanishing (Layer 1); coherent dévissage `coherentDevissage` and
  `devissageViaChow` (Layer 2, §2.3); effective étale descent on algebraic spaces and the
  algebraic Hom/Isom representability for projective families (Layer 3).
- *AlgebraicModuliForArithmeticGeometry, §7.7.* `spaceDQCoh X`, the full subcategory of the derived category of
  `O_X`-modules on the ringed small étale site of an algebraic space with quasi-coherent cohomology
  sheaves, and `spacePerfect X`, with `spaceDQCoh.chartRestriction`,
  `spaceDQCoh.schemeEtaleEquivalence`, `spaceDQCoh.derivedPullback`,
  `spaceDQCoh.derivedPushforward`, `spaceDQCoh.tensor` and `spaceDQCoh.cohomologyComparison`. C3.2
  builds the quasi-coherator on this category.
- *AlgebraicModuliForArithmeticGeometry, §9.10.* `algebraicMultiplierIdeal` of a nonzero coherent ideal on a smooth
  variety of characteristic zero, with its API; C5.4h identifies the analytic multiplier ideal with its
  analytification.
- *DerivedModuleAlgebra, §1.E.1.* `perfectInverseSystemEffectivity` supplies effectivity
  of compatible perfect complexes over surjective inverse ring systems with locally nilpotent
  transition kernels, with the given derived reductions and projections.
- *EnhancedDerivedSheaves, E1.9.* `perfect_proper_pushforward` supplies perfect pushforward
  of a perfect complex tensored with a bounded finitely presented, target-flat complex
  with proper support, and its arbitrary derived base-change comparison on algebraic spaces.
- *EtaleCohomologyFoundations, §§F.0–F.3.* Finite étale covers and monodromy,
  finite/constructible module sheaves, the bounded constructible finite-Tor category, finite
  cohomology and products, proper/smooth base change, compact supports, finiteness and Künneth.
  C6.2–C6.5 use these inputs, with their precise coefficient and geometric hypotheses.
  Its §F.4 supplies normalized adic systems and their classical/pro-étale realizations for C6.6.
- *EnhancedDerivedSheaves §§0.1–0.4 and EtaleCohomologyFoundations §§0.7–0.8.* Enhanced module-sheaf categories,
  K-injective/K-flat replacements, ambient derived products, canonical derived functors,
  coherent derived limits/completion, étale support localization and
  compactification-defined proper supports. These use the geometry of EtaleCohomologyFoundations §§G.1–G.3;
  coherent proper-support algebraization in C4.3 uses the same geometry with `O_X`-modules.
- *[RealAnalyticGeometry, R3.1–R3.2](../RealAnalyticGeometry/README.md#r31-weighted-estimates-stein-criteria-and-approximation).* R3.1 supplies the noncompact complete-Kähler
  positive-definite `(n,k)` weighted theorem, maximal domains, graph-domain density,
  weighted regularity, complete exhaustion metrics, Stein criteria, jet interpolation
  and Oka–Weil approximation. R3.2 item 0 supplies the native coherent module predicate,
  its finite-presentation equivalence, operations and manifold open/over-site,
  section/stalk/germ comparisons; R3.2 supplies coherent Cartan A/B, exact sections and
  coherent approximation. C0 extends these to analytic-space charts and descent; C1.4–C1.5
  retains their complex-geometric transports and analytic-space consequences.
- *ComplexKahlerGeometry, K2–K5 and K6.0–K6.1.* K2 supplies the parameter Dolbeault
  resolution and native sheaf-cohomology comparison, K3 the convergent local algebra and
  primitive Oka relations, K4 the native holomorphic sheaf, bundle–sheaf equivalence and
  Chern connection, holomorphic connection carrier and the absolute flat-connection/local-system
  equivalence of full categories, with all connection-preserving maps and natural
  transformations, including the componentwise finite-rank assembly. C5.2 identifies the
  algebraic and analytic connection carriers with K4's and adds the relative comparison with
  holomorphic parameters. K5a supplies `BundleTest`,
  `BundleDistribution`, their topologies, coefficient comparisons and operator action for
  C5.4's complementary-form specialization. K5a local estimates, K5b.0's adjoint/symbol layer and K6.0's local Kähler/Bochner
  identity feed RealAnalyticGeometry R3.1's weighted theorem, used in C1.4. K5's compact harmonic/Green theory and
  K6.1's compact Kähler decomposition feed C5.3. K6.1 supplies the chart-local
  Lelong finite-mass estimates; C5.4 globalizes them as `analyticSetLocalFiniteMass`.
  K5a supplies the L¹ integration comparison used by C5.4's cycle currents and their
  compact Kähler specialization.
- *GeometricCurrents, G1.* The real dimension-graded continuous-dual current carrier, the
  identification of its LF test forms with K5a's real exterior-dual/density specialization
  and the dual equivalence with `BundleDistribution`, unsigned boundary, support and comass
  mass. C5.4's `realComplexCurrentComparison` supplies the complex extension, compares it
  with complex currents and retains the differential sign. The general
  bundle-test foundation belongs to K5a; integral subgroups and minimizing-current
  geometry belong to GeometricCurrents.
- *ComplexManifolds, Milestones 1 and 7.1–7.3.* Functorial realification and native
  holomorphic cocycle gluing underlie ComplexKahlerGeometry K4. C0.3 consumes K4's
  fixed-rank equivalence and K4.ComponentwiseFiniteRankAssembly; C5.2 specializes realification to holomorphic submersions and
  analytification.
- *CharacteristicClasses, C1.2b, `cechSingularCWTypeComparison`'s locally acyclic
  singular-cochain sheaf resolution.* The shared constant-coefficient small-chain sheaf
  resolution on Hausdorff CW representatives.
  C5.1 supplies the nesting extension to semilocally contractible spaces and identifies
  its CW specialization with that resolution; Čech refinement and transport to CW-type
  bases remain in the supplier.
- *Hyperfunctions, HF3a, “Conic sheaves and geometric derived functors”.* Extension by
  zero for open inclusions, closed-inclusion direct image, direct image with proper support
  `f_!` through c-soft resolutions, their acyclicity and resolution independence, the
  support localization triangle, proper base change and the projection formula, for sheaves
  of `ℂ`-modules on finite-dimensional locally compact Hausdorff spaces. C6.1 states the
  variant for module sheaves over an arbitrary commutative ring on arbitrary locally compact
  Hausdorff spaces and identifies the two on the common domain.
- *CharacteristicClasses, C1.2a S0–S5.* Compact-relative singular cochains with
  module-valued local coefficients on locally compact Hausdorff closed pairs, their
  enlargement and cofinality, proper pullback and open extension, jointly proper homotopy
  invariance and support excision with the pair triangle. C6.1 builds on them the
  compact-support sheaf/singular bridge on finite-dimensional locally finite Hausdorff CW
  pairs, with its augmentations, coefficient maps and boundary signs; the general locally
  proper lower shriek and the constructible comparisons are C6.1's.
- *AffineMorseLefschetz, Layer 5 (A4.1), §5.1 `finite_semialgebraic_triangulation`.* The finite
  triangulation of a compact semialgebraic set compatible with finitely many semialgebraic
  subsets, which need not be closed: each marked subset is a union of open-simplex images, and
  closed marks are subcomplexes; with restrictions, compatible subdivisions and the dimension
  API. C6.0 constructs the bounded embedding of noncompact sets, the separated algebraic chart
  gluing, common refinements and the finiteness consequences. Only this section is consumed,
  not the locally finite duality of Layer 4 (A4.0) or the Lefschetz applications.
- *RealAlgebraicGeometry (completed roadmap), Layers 3 and 6.* Semialgebraic descriptions by
  polynomial sign conditions (Layer 3) and cylindrical cell decompositions of `ℝⁿ` with their
  projection theory (Layer 6). C6.0 uses them with the triangulation above.
- *UniversalCovers (completed roadmap), Stages 0–2.* Covering classification over Mathlib's
  fundamental groupoid and monodromy functor (covers as functors out of the groupoid, and the
  pointed and unpointed subgroup correspondences), lifting and deck transformations for C6's
  finite topological covers and local systems.
- *ModularCurves, §0B.* Cartier duality on finite locally free commutative group schemes over an
  arbitrary base scheme, with biduality, rank and base change. C3.2d.5 extends it to
  algebraic-space bases for its Cartier-dual torsors.
- *SchemeAndStackFoundations.* Algebraic spaces, their étale sites and descent (Layer 1); site
  cohomology functoriality, higher direct images, Leray and Čech-to-cohomology (§2.1 `Sheaf.H.pullback`,
  §2.1 `Sheaf.higherDirectImage`, §2.2 `leray_spectral_sequence`, §2.2 `cech_to_cohomology`),
  quasi-coherent higher direct images, cohomology of line bundles on projective space and Serre
  vanishing (§2.6 `qcoh_higherDirectImages`, §2.6 `projectiveSpace_cohomology`,
  §2.6 `ample_serre_vanishing`), the quasi-coherent derived category of a scheme with derived
  pullback and pushforward, its perfect generator and Tor-independent base change
  (§2.18 `DQCoh`, §2.18 `derivedPullback`, `totalDirectImage`,
  §2.18 `perfect_generator`, §2.18 `torIndependent_baseChange`); coherent duality and its trace
  (§2.19 `upperShriek`, `trace`; §2.20 `relativeDualizingModule_smooth`, `cm_serre_duality`,
  `sheafified_grothendieck_duality`), used for the Hodge-cohomology retraction in C5.3;
  Chow's lemma (§4.12).

**Further Tau Ceti roadmaps this roadmap builds on.** The ownership table and the list above cite
suppliers by section, and *Exact supplier contracts* states what is consumed from every supplier.
This roadmap also builds on AlgebraicVectorBundles (general sheaf-module tensor
product, internal Hom, finite local freeness, exterior powers, duals and determinants); DifferentialGeometry (smooth differential forms on
manifolds, wedge product, exterior derivative, integration and Stokes, the de Rham theorem, Poincaré
duality, the Laplace–Beltrami operator; smooth de Rham cohomology itself and its wedge product are
Tau Ceti's `TauCeti.deRhamCohomology`); AlgebraicTopology (singular chains and cochains with
arbitrary coefficients, cup products, manifold duality and trace); PDE (scalar elliptic estimates on
Euclidean domains; subharmonic functions with values in `[−∞, ∞)`, the Riesz representation on balls and Hartogs'
lemma); ComplexHessianEquations (exponential integrability of `C²` plurisubharmonic functions and `L¹` bounds of
`C²` quasi-plurisubharmonic functions); JacobianChallenge (relative coherent cohomology and base change);
AlgebraicCurves
(normal affine charts in Layer 2 and the smooth projective model of a function field in
Layers 12B–12C; C4.5 constructs the affine completion immersion); StableReduction (coherent curve
theory); and the completed HodgeStructures roadmap
(abstract pure Hodge structures, implemented in Tau Ceti as `TauCeti.Hodge.HodgeStructureOn` and
`TauCeti.Hodge.Conjugation`). No supplier is re-planned; where this roadmap needs holomorphic submersion adapters or geometric comparison
compatibilities, the additional target is stated here with its exact relation to the supplier.
Shared manifold Hodge and Chern constructions come from ComplexKahlerGeometry.

**Already in the Tau Ceti library.** Montel's theorem for open subsets of `ℂ` is `TauCeti.montel`
(at the pinned commit); `montelTheorem` in C1.6 is its several-variable form. The pinned library
also supplies singular cohomology with coefficients and its cup product
(`TopCat.singularCohomology`, `TopCat.singularCup`), the complex of singular chains small for an
open cover with its inclusion equivalence (`TopCat.smallSingularSubcomplex`,
`TauCeti.smallSingularChainHomotopyEquiv`), and the stability of Fredholm operators under compact
perturbation (`ContinuousLinearMap.IsFredholm.add_of_isCompactOperator`), together with the Riesz
theory of a compact perturbation of the identity on a Banach space over `ℝ` or `ℂ`
(`IsCompactOperator.isClosed_range_pow_one_sub`, applied with exponent `1`, and
`IsCompactOperator.finiteDimensional_quotient_range_one_sub`:
`1 − K` has closed range and finite-dimensional cokernel for compact `K`). These are used, not
restated: `SmallSingularCochains` (C5.1) measures smallness by a nesting of neighbourhoods attached
to the barycentres of the faces of a simplex rather than by one open cover, and `schwartzFiniteness` (C1.6) perturbs a surjection
whose kernel may be infinite-dimensional, so it is not a statement about Fredholm operators;
the two Riesz theorems are its complex Banach case `g = id`, `h = −K`, and the headline extends them to
an arbitrary continuous surjection `g` between Fréchet spaces.
The cochain and cup suppliers are in `TauCeti.AlgebraicTopology.Cohomology.Basic` and
`TauCeti.AlgebraicTopology.Cohomology.Cup.Basic`; subdivision and the inclusion equivalence are in
`TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Homotopy` and
`TauCeti.AlgebraicTopology.Singular.Subdivision.Small.Equiv`. The Fredholm supplier is in
`TauCeti.Analysis.Fredholm.CompactPerturbation` and the Riesz theorems are in
`TauCeti.Analysis.Normed.Operator.Compact.RieszTheory`. The native local-system carrier is
`TauCeti.LocalCoefficientSystem Λ T` (ring first), with evaluation, path transport,
monodromy and pullback in `TauCeti.AlgebraicTopology.LocalCoefficient`. Its finite-stalk
full subcategory is `FiniteModuleLocalSystem Λ T` in C6.1. The pinned
`TauCeti.LocalCoefficientSystem.twistedCochainComplex` in
`TauCeti.AlgebraicTopology.Cohomology.Twisted.Basic` takes Hom from twisted chains;
with scalar target it computes dual-system cochains. C6.1 consumes AlgebraicTopology
Stage 6.1's direct cochains with the actual coefficient fibres.

Outside this scope are definable Chow and o-minimal algebraization; Borel's algebraicity theorem for maps into arithmetic
quotients (ShimuraVarieties, V3), which needs an extension theorem and does not follow from proper
GAGA; the Kato–Nakayama Betti space of a log scheme; crystalline sites, divided-power envelopes,
the full cotangent complex and derived de Rham cohomology (CrystallineCohomology,
DerivedDeRhamCohomology, which supply the ordinary and logarithmic cores used in C5); variations of
Hodge structure, period maps, limiting Hodge structures and nilpotent orbits (a later Hodge-theoretic
consumer can import the connection, canonical-extension, Gauss–Manin, proper-log and geometric-Hodge
outputs of C5); rigid and dagger de Rham cohomology (AdicSpacesPartII); the Kodaira–Spencer
normalisation of modular curves (ModularCurvesPartII, R12.5).

C1.9 also owns the Riemann-surface structure of the analytification of a smooth separated
complex curve on Mathlib's manifold carrier, its comparison with §C-1.1's analytic ring sheaf,
and the named curve comparison maps from rational functions to meromorphic functions and from
line-bundle classes to analytic Picard classes. The field of meromorphic functions of a connected
Riemann surface with its orders and order system, the sheaf `𝒪_D` of a divisor on a Riemann
surface, the holomorphic structure sheaf of a complex manifold and the rational-function field of
the sphere are Tau Ceti's (`TauCeti.RiemannSurface` and `TauCeti.holomorphicStructureSheaf`, see
*Exact supplier contracts*), as are the algebraic curve, Weil-divisor and line-bundle carriers;
none is redefined. C6.3 owns the named unit map of Artin comparison; the compact-support, relative and
adic comparisons of C6.4–C6.6 are its exchange-map variants.

Renamed target: the C5.1 constant-sheaf/singular comparison, which consuming roadmaps cite as
sheafSingularComparison, is stated as `nonempty_sheafSingularComparison` (its `Nonempty` form,
as explained in C5.1); the two names denote the same target.

## Exact supplier contracts

### From Mathlib (pinned)

- Sheaves of modules: `SheafOfModules`, `SheafOfModules.IsFinitePresentation` (finite presentation
  by quasi-coherent data), `SheafOfModules.IsLocallyFree`, pullback along morphisms of ringed sites,
  `AlgebraicGeometry.LocallyRingedSpace`, `AlgebraicGeometry.Scheme.Modules`.
- Cohomology: `CategoryTheory.Sheaf.H F n` (Ext from the constant sheaf; needs sheafification and
  `HasExt`), `CategoryTheory.cechComplexFunctor`, derived categories `DerivedCategory`, and
  `CategoryTheory.Abelian.Ext.mapExactFunctor` (the map on Ext induced by an exact additive functor).
- Commutative algebra: `KaehlerDifferential` with `KaehlerDifferential.D : Derivation R S Ω[S⁄R]`,
  `Derivation`, `exteriorPower` with `exteriorPower.ιMulti`, `Module.Flat`,
  `Module.FaithfullyFlat.of_flat_of_isLocalHom` (a flat local homomorphism of local rings is
  faithfully flat), `MvPowerSeries`, `Monoid.FG`, `AddMonoid.FG`, group completion
  `Algebra.GrothendieckGroup` (group completion of a commutative monoid);
  `AddSubmonoid.NSMulSaturated` (root saturation in the given ambient additive monoid).
  C5.5 applies the latter to the chart submonoid inside its generated subgroup.
- Schemes: `AlgebraicGeometry.IsProper`, `IsSeparated`, `LocallyOfFiniteType`, `IsOpenImmersion`
  (a `MorphismProperty`), `IsLocallyNoetherian`; `QuasiCompact`, `CompactSpace`,
  `QuasiSeparatedSpace`, `IsSchemeTheoreticallyDominant`, `Scheme.Hom.ker`, `Flat`,
  `CategoryTheory.Over` and scheme pullbacks for compactification geometry.
- Points and components (§C-1.1, C0.4, C1.9, C4.5):
  `AlgebraicGeometry.LocallyOfFiniteType.jacobsonSpace` (a scheme locally of finite type over a
  Jacobson space is a Jacobson space), `nonempty_inter_closedPoints` (in a Jacobson space every
  nonempty locally closed subset contains a closed point),
  `AlgebraicGeometry.pointEquivClosedPoint` (for `X` locally of finite type over an algebraically
  closed field `K`, the sections `Spec K → X` of the structure morphism correspond bijectively to
  the closed points of `X`, a section going to the image of the point of `Spec K`; it needs
  `IsAlgClosed K`), `Complex.isAlgClosed`, `IsAlgClosed.of_exists_root` (a field over which every
  monic irreducible polynomial has a root is algebraically closed) and `ULift.ringEquiv` (Mathlib
  has no `IsAlgClosed (ULift.{u} ℂ)` instance, and `IsAlgClosed.of_ringEquiv` requires both fields
  in one universe, so §C-1.1 proves that instance for every `u`),
  `ConnectedComponents` with `Continuous.connectedComponentsMap` (the map on connected components
  induced by a continuous map), `ConnectedSpace` (which includes nonemptiness) and `IrreducibleSpace`,
  used on the scheme side only; `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`
  (an analytic function vanishing near one point of a preconnected set vanishes on it).
- Analysis: `AnalyticAt`, `Filter.Germ.valueRingHom`, `ContDiff`, `fderiv`, the multivariable inverse
  function theorem `ContDiffAt.to_localInverse` (valid at analytic smoothness `ω`), Montel-type
  compactness via Arzelà–Ascoli, `circleIntegral` with
  `circleIntegral.integral_sub_inv_of_mem_ball` (`∮ (z − w)⁻¹ = 2πi`), Lebesgue measure on `ℂ`,
  `Matrix.PosSemidef`, `Matrix.det`, `UpperSemicontinuous` and `EReal` (functions with values in `[−∞, ∞)`,
  C5.4a–C5.4j); `Real.circleAverage` (the circle means of `IsPlurisubharmonicOn`, C5.4a) and `EReal.exp` (the weights
  `e^{−φ}` with values in `[0, ∞]` of C7.1, C7.6, C7.7 and C7.12); `HilbertBasis` (weighted Bergman spaces, C7.9–C7.13) and
  `MeasureTheory.Lp` (Layer C7).
  `TestFunction` has the locally convex inductive-limit
  topology of compactly supported smooth functions; `Distribution Ω F ⊤` is the compact-convergence
  continuous real-linear dual of real-valued test functions, with values in `F`.
  `Distribution.lineDerivCLM`, `Distribution.ofFun` and `Distribution.delta` supply the
  chartwise derivative, locally integrable coefficients and Dirac distribution for `CurrentCalculus`;
  the first two also give C7.1's `dbarDistribution` and the equations `∂̄u = g` of C7.1–C7.2, the
  complex scalars acting on `Distribution Ω ℂ ⊤` through the values;
  `Distribution.delta a` is real-valued (in `𝓓'^{n}(Ω, ℝ)`), and the `ℂ`-valued chart
  coefficients of C5.4 use its complexification, its image under `Distribution.mapCLM` along
  `Complex.ofRealCLM`.
  Module lengths use `Module.length`; `DualNumber ℂ` is the square-zero algebra in the Artin check.
- Manifolds: `ModelWithCorners`, `𝓘(ℂ, E)`, `IsManifold I ω M` (complex manifolds),
  `ContMDiffVectorBundle`, `topologicalKrullDim`, `LocallyContractibleSpace` (a predicate).
- Singular chains: `AlgebraicTopology.singularChainComplexFunctor` (singular cohomology itself is
  not in Mathlib at the pin; see AlgebraicTopology below).
- Fundamental groupoid and covering transport: `FundamentalGroupoid` and, for a covering map `p`,
  `IsCoveringMap.monodromyFunctor` (the functor from `FundamentalGroupoid X` to types sending `x`
  to the fibre `p⁻¹{x}` and a path class to its lifting bijection). UniversalCovers' covering
  classification, below, is stated over them.
- Riemann surfaces and curves (C1.9): `ChartedSpace` with `chartAt`, `IsManifold`,
  `MDifferentiableOn`, `smoothSheafCommRing` (manifold and coefficient ring in one universe),
  `AlgebraicGeometry.Scheme.functionField`, the morphism class `AlgebraicGeometry.Smooth`,
  `CategoryTheory.Skeleton`, `RingEquiv.ofBijective`, `ULift.ringEquiv` and
  `AlgebraicGeometry.UniversallyClosed.eq_valuativeCriterion` (a proper morphism satisfies
  `ValuativeCriterion.Existence`). Meromorphic functions on a Riemann surface are Tau Ceti's,
  below.
- Étale and topological carriers of Artin comparison (C6.3): `AlgebraicGeometry.Scheme.smallEtaleTopology`,
  `AlgebraicGeometry.Scheme.AffineEtale`, `Opens.grothendieckTopology`, `DerivedCategory`,
  `CategoryTheory.Functor.mapDerivedCategory` (an exact functor on derived categories),
  `CategoryTheory.IsIso`, `CategoryTheory.inv` and `CategoryTheory.asIso`.
- Projective spectra (C5.8): `AlgebraicGeometry.Proj.basicOpenIsoSpec`, the basic open `D_+(f)` of a
  homogeneous element of positive degree as the spectrum of the degree-zero part of the localization.
- Group cohomology (C6.7): `groupCohomologyIso`, the group cohomology of a representation as the
  cohomology of `Hom` from any projective resolution of the trivial representation into it.
- Vector fields and submersions (C-1.6): `VectorField.mlieBracket` (the Lie bracket of vector fields
  on a manifold), `Manifold.IsSubmersion` (a map that is the projection `(u, v) ↦ u` in charts about
  every point) and `ContinuousMap.compactOpen` (the compact-open topology on continuous maps).

### From Tau Ceti (pinned)

- `TauCeti.SheafOfModules.ringCatSheaf R` in
  `TauCeti.Algebra.Category.ModuleCat.Sheaf.Defs`: the sheaf of rings underlying a sheaf of
  commutative rings on any site. Applied to a locally ringed space's structure sheaf, this is the
  ring sheaf used in C0.1.
- `TauCeti.SheafOfModules.isMonoidal_isFinitePresentation` in
  `TauCeti.Algebra.Category.ModuleCat.Sheaf.Quasicoherent.Monoidal`: the monoidal unit is finitely
  presented and tensor products of finitely presented modules are finitely presented. These parts
  of `coherentOperations` use that supplier; kernels, internal Hom, extensions and analytic gluing
  are supplied on manifolds by RealAnalyticGeometry R3.2 and extended to analytic spaces in C0.1.
- `TauCeti.Topology.subsingleton_H_succ_of_isFlasque`: positive-degree `Sheaf.H` of a flasque sheaf of
  abelian groups on a topological space vanishes.
- `TauCeti.deRhamCohomology I M k` in `TauCeti.Geometry.Manifold.DeRham.Basic`: the degree-`k`
  homology of the complex of smooth real differential forms, for manifolds of class `C²` with
  corners, without finite-dimensionality or separation hypotheses; with the wedge product
  `TauCeti.deRhamCohomology.wedge` in `TauCeti.Geometry.Manifold.DeRham.Wedge` and smooth
  pullback `TauCeti.deRhamCohomology.map` in `TauCeti.Geometry.Manifold.DeRham.Map`. The de Rham
  theorem and Poincaré duality are DifferentialGeometry Layers 8–9.
- Smooth forms with values in a normed space and their types on a complex manifold, used by
  `holomorphicPoincare`: `TauCeti.SmoothForm I M F k` (smooth fixed-coefficient `k`-forms, in
  `TauCeti.Geometry.Manifold.DifferentialForm.Smooth`), the exterior derivative
  `TauCeti.mextDerivₗ` (`…DifferentialForm.Regularity`), pullback along a smooth map
  `TauCeti.SmoothForm.mpullback` (`…DifferentialForm.Pullback.Smooth`), the type predicate
  `TauCeti.SmoothForm.IsOfType φ J p q` (`p + q = k` and the `J`-derivation acts by
  `(p − q)i`, in `…DifferentialForm.AlmostComplexType`), the complex structure
  `TauCeti.SmoothAlmostComplexStructure.ofComplexManifold E M` of a manifold modelled on
  `𝓘(ℂ, E)` (`TauCeti.Geometry.Manifold.Complex.AlmostComplexStructure`), viewed over `𝓘(ℝ, E)`
  through the scoped instance `TauCeti.ComplexManifold.isManifold_real`
  (`TauCeti.Geometry.Manifold.Complex.Orientation`), and
  `TauCeti.SmoothAlmostComplexStructure.delBar`, the `(p,q+1)`-component of `d` on a form of
  type `(p,q)` (`…DifferentialForm.Dolbeault.Basic`), with
  `TauCeti.SmoothAlmostComplexStructure.mextDerivₗ_eq_del_add_delBar_ofComplexManifold`
  (`d = ∂ + ∂̄` on a complex manifold, `…Dolbeault.ComplexManifold`); none of these assumes a
  finite-dimensional model. Also `TauCeti.mextDeriv_ofFunction_eq_zero_iff` (a differentiable
  function has `d f = 0` exactly when it is locally constant, `…DifferentialForm.ExtDeriv`) and
  the real Poincaré homotopy operator of `TauCeti.Analysis.Calculus.DifferentialForm.Poincare`:
  for a `(k+1)`-form `ω` on a real normed space with values in a real normed space,
  `TauCeti.poincareHomotopy x₀ ω` is the `k`-form given by `TauCeti.poincareHomotopy_apply` as
  `x ↦ ∫₀¹ tᵏ ω(x₀ + t(x − x₀))(x − x₀, ·) dt`; `StarConvex.contDiffOn_poincareHomotopy` (if `ω`
  is `C^r` on an open set `s` star-convex about `x₀`, so is the operator) and
  `StarConvex.extDeriv_poincareHomotopy` (with complete coefficients, the operator is a
  primitive on `s` of a closed `C¹` form `ω`). There is no sheaf of holomorphic
  `p`-forms at the pin; `HolomorphicDeRham` builds it.
- `TauCeti.CategoryTheory.SheafExtensionByZero.preservesFiniteLimits_sheafPullback` in
  `TauCeti.CategoryTheory.Sites.ExtensionByZero`: on a preorder site, the left adjoint of
  restriction to a lower interval preserves finite limits; applied to the opens of a space
  this is extension by zero `j_!` along an open inclusion for `AddCommGrpCat` sheaves, exact
  as a left adjoint preserving finite limits. The functor itself is Mathlib's `sheafPullback`
  of the forgetful functor from the over category, left adjoint to open restriction by
  `sheafAdjunctionContinuous`. C6.1 adds its stalk and section formulas, c-soft resolutions
  and derived compact-support sections.
- `TauCeti.AlgebraicGeometry.FinitelyPresentedSheaf X`: the full subcategory of finitely presented
  `X.Modules`, the algebraic coherent category on a locally Noetherian scheme.
- `TauCeti.Hodge.Conjugation W` (an antilinear involution of a complex vector space) and
  `TauCeti.Hodge.HodgeStructureOn W ω n` (a decreasing filtration `F` with `F^p` and the conjugate of
  `F^{n+1−p}` complementary): the abstract pure Hodge structure that C5.3 instantiates.
- `TauCeti.holomorphicSheaf E`: the sheaf of `E`-valued holomorphic functions on `ℂ` (one variable;
  types-valued), used only as a sanity check for the `n = 1` holomorphic sheaf.
- `TauCeti.montel`: Montel's theorem for a locally bounded sequence of holomorphic maps from an open
  subset of `ℂ` to a proper complex normed space (subsequence converging locally uniformly, with
  holomorphic limit); C1.6 extends it to open subsets of `ℂⁿ`.
- `TopCat.singularCochainComplex R k M` and `TopCat.singularCohomology R k M q`:
  the complex of `k`-linear coefficient morphisms from singular chains with coefficient object
  `R` to `M`, and its degree-`q` cohomology in `ModuleCat k`. For abelian coefficients take
  `C = ModuleCat ℤ`, `R = ℤ` and `M = A`; for complex coefficients take `C = ModuleCat ℂ`.
  `TopCat.singularCup` uses a coefficient diagonal `T → R ⊗ S` and a product `M ⊗ N → P`,
  is natural, associative and unital (the scalar cases use their usual diagonal and product).
  The small-chain suppliers are `TopCat.smallSingularSubcomplex`,
  `TauCeti.smallSingularSubdivisionHomotopy` (subdivision is homotopic to the identity on
  cover-small chains), and `TauCeti.smallSingularChainHomotopyEquiv` (their inclusion into
  all chains is a chain homotopy equivalence). They require an open family covering the space.
- `TauCeti.LocalCoefficientSystem Λ T := FundamentalGroupoid T ⥤ ModuleCat Λ` in
  `TauCeti.AlgebraicTopology.LocalCoefficient`, with `constantFunctor`, `fiberFunctor`,
  `transport`, `monodromyRepresentation`, `pullback` and the identity/composition/homotopy comparisons.
  `FiniteModuleLocalSystem Λ T` is its full subcategory cut out by
  `∀ x, Finite (L.obj x)`; finite means finite underlying sets, not finite projectivity.
  Sheaf equivalence identifies these modules and their path maps themselves.
  `TauCeti.LocalCoefficientSystem.twistedCochainComplex` is Hom from twisted chains,
  hence dual-valued with scalar target; it is used only with that convention.
- `ContinuousLinearMap.IsFredholm.add_of_isCompactOperator` (compact perturbations of Fredholm
  operators are Fredholm), for Banach spaces. This supplies the finite-kernel case;
  `schwartzFiniteness` treats a surjection with no finite-kernel hypothesis.
- `IsCompactOperator.isClosed_range_pow_one_sub` (every power of `1 − K` has closed range; the
  exponent `1` is used) and `IsCompactOperator.finiteDimensional_quotient_range_one_sub` in
  `TauCeti.Analysis.Normed.Operator.Compact.RieszTheory`: for a compact operator `K` on a
  Banach space over `ℝ` or `ℂ` (an `IsRCLikeNormedField`, the space complete), `1 − K` has
  closed range and finite-dimensional cokernel. The kernel of `1 − K` is finite-dimensional by
  `ContinuousLinearMap.finiteDimensional_ker_of_compact_estimate` in
  `TauCeti.Analysis.Normed.Operator.Compact.Estimate`, applied to `T = 1 − K`, the compact
  error `K`, and the constant `1` of the triangle inequality `‖x‖ ≤ ‖(1 − K)x‖ + ‖Kx‖`.
  Over `ℂ` this is the case `g = id`, `h = −K` of `schwartzFiniteness`, which extends it to an arbitrary
  continuous surjection `g` between Fréchet spaces.
- `TauCeti.IsSemialgebraic`, `TauCeti.IsSemialgebraicOn`, `TauCeti.IsSemialgebraicMap` in
  `TauCeti.Geometry.RealAlgebraic.Semialgebraic.Basic` and `.Function`: polynomial sign sets,
  finite Boolean operations, polynomial inverse images and graph-defined maps. C6.0 extends
  AffineMorseLefschetz Layer 5 (A4.1) §5.1's compact marked-family triangulations using these
  carriers.
- Curves, Weil divisors and line bundles, used by C1.9's curve maps:
  `AlgebraicGeometry.Scheme.IsCurveOver k` in `TauCeti.AlgebraicGeometry.Curves.Basic` (integral,
  proper and one-dimensional over a field `k : Type u`); `TauCeti.AlgebraicGeometry.LineBundleClass X`
  in `TauCeti.AlgebraicGeometry.LineBundle.Class` (isomorphism classes of line bundles, a
  commutative group under tensor product); `TauCeti.AlgebraicGeometry.SchemeWeilDivisor X` in
  `TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.Basic` (finitely supported integer functions on
  `TauCeti.AlgebraicGeometry.CodimensionOnePoint X`, the points of coheight one), with
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.orderAt` (the order of a nonzero rational function
  at a codimension-one point of an integral locally Noetherian scheme),
  `TauCeti.AlgebraicGeometry.WeilDivisor.OrderSystem.ofScheme` (these orders as an order system on
  an integral Noetherian scheme; its `principalDivisor` is the divisor of a nonzero rational
  function), `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.sheaf` (the sheaf `O_X(D)`, a subsheaf of
  the rational functions on an integral locally Noetherian scheme),
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.toLineBundleClass` (the class of `O_X(D)`, on an
  integral Noetherian scheme whose points have coheight at most one and whose codimension-one local
  rings are discrete valuation rings) and
  `TauCeti.AlgebraicGeometry.SchemeWeilDivisor.globalSectionsEquivRiemannRochSpace` (global
  sections of `O_X(D)` as the Riemann–Roch space of the rational functions with poles bounded by
  `D`, a `k`-linear equivalence, under `IsIntegral X`, `X.Over (Spec k)` for a field `k`,
  `X.IsSeparated`, `IsLocallyNoetherian X`, discrete valuation rings as the stalks at the
  codimension-one points, `ValuativeCriterion.Existence` for the structure morphism and coheight
  at most one at every point). A smooth proper curve over `ULift.{u} ℂ` satisfies every one of
  these hypotheses.
- Meromorphic functions and divisors on Riemann surfaces, used by C1.9's curve maps, all in
  `TauCeti.Analysis.Complex.RiemannSurface` and stated for a manifold `X` in any universe with
  `ChartedSpace ℂ X` and `IsManifold 𝓘(ℂ) 1 X`: `TauCeti.RiemannSurface.MeromorphicAt` and
  `TauCeti.RiemannSurface.meromorphicOrderAt` (meromorphy and order of a function `X → ℂ` read in
  the chart at a point, the same in every chart of the maximal atlas by
  `TauCeti.RiemannSurface.meromorphicAt_iff_of_mem_maximalAtlas` and
  `TauCeti.RiemannSurface.meromorphicOrderAt_eq_of_mem_maximalAtlas`);
  `TauCeti.RiemannSurface.MeromorphicFunction X` (the holomorphic maps `X → OnePoint ℂ` not
  identically `∞`), a field and a `ℂ`-algebra when `X` is connected
  (`TauCeti.RiemannSurface.MeromorphicFunction.instField` and `instAlgebra`), with
  `TauCeti.RiemannSurface.MeromorphicFunction.ofMeromorphic` (the meromorphic function of a
  function `X → ℂ` meromorphic at every point; additive and multiplicative by `ofMeromorphic_add`
  and `ofMeromorphic_mul`, and unchanged by a modification off punctured neighbourhoods by
  `ofMeromorphic_congr`), `TauCeti.RiemannSurface.MeromorphicFunction.order x` (the order at `x`,
  an additive valuation to `WithTop ℤ`, negative exactly at the poles),
  `TauCeti.RiemannSurface.MeromorphicFunction.finite_setOf_eq_infty` (finitely many poles on a
  compact connected surface) and `TauCeti.RiemannSurface.MeromorphicFunction.orderSystem X` (the
  orders as an order system on a compact connected surface, whose `principalDivisor` is the divisor
  of a nonzero meromorphic function, a `TauCeti.AlgebraicGeometry.WeilDivisor X`, that is a
  finitely supported integer function on `X`); for `D : WeilDivisor X`,
  `TauCeti.RiemannSurface.divisorSheaf D` (the sheaf `𝒪_D` of complex vector spaces on
  `TopCat.of X`, whose sections over `U` are the functions `U → ℂ` that are meromorphic of order
  at least `−D x` at every `x`, holomorphic where `D x ≤ 0` and normalised to the value `0` where
  `0 < D x`: `TauCeti.RiemannSurface.IsDivisorSectionAt`), `TauCeti.RiemannSurface.divisorSheafMapOfLE`
  (the inclusion `𝒪_D ⟶ 𝒪_E` for `D ≤ E`), `TauCeti.RiemannSurface.divisorSections.toMeromorphic`
  (the injective linear map from global sections of `𝒪_D` to meromorphic functions) and
  `TauCeti.RiemannSurface.divisorSections.mem_range_toMeromorphic_iff` (its image is the
  meromorphic functions of order at least `−D` at every point); on the sphere,
  `OnePoint.instChartedSpace` and `OnePoint.instIsManifold` in
  `TauCeti.Geometry.Manifold.Instances.OnePoint.Basic` (the charts `z` and `1/z`),
  `TauCeti.RiemannSurface.MeromorphicFunction.coordinate` (the identity `z`, with a simple pole at
  `∞`) and `TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv : RatFunc ℂ ≃ₐ[ℂ]
  MeromorphicFunction (OnePoint ℂ)`, which sends `RatFunc.X` to the coordinate.
- The holomorphic structure sheaf, used by C1.9's Riemann-surface comparison:
  `TauCeti.holomorphicStructureSheaf I X : TopCat.Sheaf CommRingCat (TopCat.of X)` in
  `TauCeti.Geometry.Manifold.Complex.StructureSheaf.Basic` (the sheaf of `C^ω` functions to `ℂ`
  on a complex manifold `X : Type`, universe zero only), `TauCeti.holomorphicStructureSheafModules`
  (the same as a sheaf of complex vector spaces),
  `TauCeti.holomorphicStructureSheaf.smoothSheafIso` in
  `TauCeti.Geometry.Manifold.Complex.StructureSheaf.SmoothComparison` (its isomorphism with the
  sheaf `smoothSheafCommRing I 𝓘(ℂ) X ℂ` of Mathlib's `ChartedSpace.locallyRingedSpace`, for a
  boundaryless model on a finite-dimensional space and `IsManifold I 1 X`) and
  `TauCeti.RiemannSurface.divisorSheafZeroIso` (`𝒪_0` is `holomorphicStructureSheafModules`, for
  `X : Type`).
  C-1.6 uses `TauCeti.holomorphicStructureSheaf` for the derivations of the structure sheaf of a
  complex manifold.
- The inverse function theorems used by C-1.1, C-1.4 and C1.9: `AnalyticAt.exists_openPartialHomeomorph`
  in `TauCeti.Analysis.Analytic.Inverse` (over a nontrivially normed field, with complete source
  space: a map analytic at `a` whose derivative at `a` is a continuous linear equivalence agrees
  with an `OpenPartialHomeomorph` whose source is a neighbourhood of `a` inside any prescribed
  neighbourhood, which is analytic on its source and has analytic inverse on its target) and
  `TauCeti.ContDiffOn.exists_openPartialHomeomorph` in
  `TauCeti.Analysis.Calculus.InverseFunctionTheorem` (over `ℝ` or `ℂ`, with complete source space:
  a map `C^n` on an open set `s`, `1 ≤ n`, whose derivative at `a ∈ s` is a continuous linear
  equivalence agrees with an `OpenPartialHomeomorph` with source in `s` containing `a` and `C^n`
  inverse on its whole target).
- Finite locally free group schemes and affine Cartier duality, used by C3.2d.5:
  `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme S` in
  `TauCeti.AlgebraicGeometry.GroupScheme.FiniteFlat` (a scheme over `S` with finite, flat, locally
  finitely presented structure morphism and a commutative group-object structure in `Over S`);
  `TauCeti.FiniteLocallyFreeBicommutativeHopfAlgCat.cartierDuality` in
  `TauCeti.Algebra.HopfAlgebra.FiniteDual.CartierDuality.Basic` (finite dualization as an
  anti-equivalence of finite locally free bicommutative Hopf algebras over a commutative ring, with
  inverse finite dualization and unit and counit the double-dual evaluation); and
  `TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat.cartierDualBaseChangeIso` in
  `TauCeti.AlgebraicGeometry.AffineGroupScheme.CartierDuality.BaseChange` (for a ring map `R → R′`,
  the Cartier dual of the pullback along `Spec R′ ⟶ Spec R` is the pullback of the Cartier dual).
  These are affine statements; their globalization to an arbitrary base scheme is ModularCurves
  §0B's construction, and to an algebraic-space base it is part of C3.2d.5.
- Levi forms, used by C5.4a and C7.2: `TauCeti.leviForm` in `TauCeti.Analysis.Complex.LeviForm.Basic` (the Levi form of a real
  function on a complex normed space, the sesquilinear form built from its second real derivative) and
  `TauCeti.manifoldLeviForm` with `TauCeti.IsManifoldStrictlyPlurisubharmonicAt` in
  `TauCeti.Geometry.Manifold.Complex.LeviForm` (the Levi form in the preferred chart of a complex manifold, chart
  independent for `C²` functions, and its positive definiteness at a point).
- `TauCeti.perronSolution` in `TauCeti.Analysis.PDE.Perron.Basic`: the supremum of the functions subharmonic on a set,
  continuous on its closure and below the boundary datum on its frontier; on a bounded open set it is harmonic when
  the datum is bounded above on the frontier and that family is nonempty
  (`TauCeti.harmonicOnNhd_perronSolution`). It is PDE §3.4's Perron solution, from which C7.7 and
  `ohsawaTakegoshi` build the Green function of a bounded planar domain.
- Covers, Hurewicz and group cohomology, used by C6.7: `IsCoveringMap.homotopyGroupMulEquiv` in
  `TauCeti.Topology.Homotopy.HomotopyGroup.Covering` (a covering map is an isomorphism on `π_n` for
  `n ≥ 2`); `HomotopyGroup.bijective_hurewicz` in `TauCeti.AlgebraicTopology.Homotopy.Hurewicz.Absolute`
  and `TauCeti.HurewiczOne.hurewiczHomologyAddEquiv` in
  `TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Basic` (the absolute Hurewicz theorem for spaces in
  `Type`, and its degree-one form `π₁ᵃᵇ ≅ H₁` for path-connected spaces);
  `TauCeti.projective_singularChainsRep_X` in `TauCeti.AlgebraicTopology.Singular.ModuleChains.Resolution`
  (the singular chains of a space with a free action of a group `G` by homeomorphisms are
  projective representations of `G`); `TauCeti.UniversalCover.associatedLocalSystemMonodromyIso` in
  `TauCeti.AlgebraicTopology.LocalCoefficient.UniversalCover` (on a path-connected, locally
  path-connected, semilocally simply connected space, a local system is the one associated with its
  monodromy representation through the universal cover); and
  `IsQuotientCoveringMap.cochainComplexIsoLinearYonedaObj` in
  `TauCeti.AlgebraicTopology.Cohomology.Twisted.Direct.GroupCohomology` (for the quotient covering of
  an action of `G` and a representation `M` of `G`, the direct cochains of the base with values in the
  associated local system are `Hom_G` from the singular chains of the cover to `M`).

### From TauCetiRoadmap roadmaps

- **ComplexKahlerGeometry K2–K4.** K2's parameter-dependent one-variable `∂̄` solver
  (jointly smooth in smooth parameters, holomorphic in holomorphic parameters, with no
  partition of unity in the holomorphic parameter), its whole-polydisc Dolbeault lemma,
  and its fine Dolbeault resolution and Ext-based sheaf-cohomology comparison use native
  type forms; the scalar compact-support Cauchy–Green operator with kernel `1/(π(z−w))`
  and the finite-rank Runge operator are scalar inputs K2 consumes for its construction and are not consumed
  by this roadmap; K3 compares analytic germs with
  `smoothSheafCommRing` stalks and proves Weierstrass and primitive Oka relations, and the
  extension of locally bounded holomorphic functions across a nowhere dense analytic subset of a
  complex manifold (consumed by C4.5);
  K4 supplies the RingCat holomorphic sheaf by forgetting commutativity, its native
  open restrictions and germs, the section/reconstruction equivalence on fixed finite-rank
  `VectorBundle ℂ` with holomorphic transitions, and the Chern connection.
  C-1 and C0 use those carriers and prove the analytic-space and coherent-category adapters.
  §4.5 (K4.P) supplies, on every complex manifold, `Pic_hol(M) ≃ H¹(M, O_M^×)` by frame torsors
  with its tensor, dual, trivial-line and pullback laws, the holomorphic exponential sequence
  with `u ↦ exp(2πiu)` and the identification of its connecting map with the integral first
  Chern class of the underlying smooth line, in the frame convention `e_j = e_i g_ij`; C5.4
  consumes them.
- **ComplexKahlerGeometry K5a, K5b.0, K6.0.** On arbitrary open manifold domains, K5a
  supplies bundle distributions, Sobolev scales and local Laplace-type regularity, K5b.0
  the geometric L² formal adjoint and Dolbeault symbol `½|ξ|² id`, and K6.0 the local
  Kähler/Bochner identities. RealAnalyticGeometry R3.1 supplies their noncompact weighted
  domain and existence theory to C1.4.
  On compact boundaryless bases K5a/K5b.1 supplies harmonic projections and Green maps;
  K6.1 supplies the compact Kähler decomposition used by C5.3.
- **ComplexKahlerGeometry §3.5a, §4.2a, K2 and §7.2 (K7.2).** §3.5a's extension across nowhere dense analytic
  subsets in its `L²_loc` form (a `∂̄`-equation between forms with `L²_loc` coefficients that holds off such a subset
  holds across it), consumed by C7.5; §7.2's Fubini–Study metrics, consumed by C5.4f (d). §3.5a's extension is also
  used in C7.6 and C7.8. §4.2a's curvature of holomorphic sub-bundles and quotient bundles (the second fundamental
  form and the curvature of a sub-bundle) is consumed by C7.6, and K2's fine resolutions by C7.17.
- **ComplexKahlerGeometry §1.2 and §7.4.** §1.2's holomorphic implicit maps and holomorphic
  submanifolds give C-1.6's comparison of holomorphic submersions and C0.8's coordinates along a
  submanifold; §7.4's incidence blowup of the origin of a complex vector space is the local model of
  C0.8's blow-up of a complex manifold along a closed submanifold.
- **RealAnalyticGeometry R3.1–R3.2.** R3.1 supplies weighted existence on complete
  Kähler manifolds, graph-domain density and regularity, Stein criteria and approximation.
  R3.2 supplies native coherence and its finite-presentation identification, manifold
  restriction/stalk calculus and coherent Cartan A/B. C0 descends the supplied category
  on analytic-space quotient charts; C1 transports its weighted and coherent conclusions.
- **ComplexManifolds.** Milestones 7.1–7.3 supply native holomorphic gluing to
  ComplexKahlerGeometry K4; Milestone 1 supplies C5.2's functorial realification.
- **ReductiveGroups §3A.5c–3A.5e.** The classical topology on `X(ℂ)` for every complex scheme
  `X` locally of finite type, with its Hausdorff, fibre-product, reduction and properness
  comparisons (3A.5c); the complex charts of every smooth complex scheme (3A.5d); the complex Lie
  group `G(ℂ)` for every group scheme `G` of finite type over `ℂ` (3A.5e). C-1.1 identifies them
  with the underlying space and product charts of `X^an` by the identity on `X(ℂ)` and adds the
  analytic ring sheaf; the analytification of schemes locally of finite type over `ℂ` is C-1.1's.
- **CharacteristicClasses.** C1.2b supplies, inside `cechSingularCWTypeComparison`, the
  locally acyclic constant singular-cochain sheaf resolution on Hausdorff CW representatives.
  C5.1 identifies its nesting-small extension with this resolution, preserving
  augmentation, restrictions and coefficient maps. The supplier owns Čech refinement
  and homotopy transport to paracompact Hausdorff CW-type bases. C1.5 and C3 supply the
  integral first Chern class of complex line bundles on Mathlib's bundle carrier, with its
  pullback, tensor and dual laws and its normalisation on `P¹`, and C1.5 compares that class
  with SmoothBundlesConnections B6 on smooth bases; C4.1–C4.2 supply connection
  independence of curvature classes and the rank-one singular/de Rham comparison, consumed
  by C5.4. C1.2a S0–S5 supplies compact-relative singular cochains with local coefficients on
  locally compact Hausdorff closed pairs, their enlargement, cofinality, proper pullback,
  open extension, jointly proper homotopy invariance and support excision, consumed by C6.1.
- **GeometricCurrents.** G1: on a smooth manifold `N`, real `q`-form tests identified with
  ComplexKahlerGeometry K5a's real bundle tests `BundleTest(V_q* ⊗ DensityBundle N)`, where
  `V_q = (Λ^q T* N)* ⊗ DensityBundle N`, with equal LF topologies and the compact-convergence
  dual equivalence of `Current q N` with `BundleDistribution(V_q)`; real dimension-graded
  currents as their continuous duals, the boundary dual to the exterior derivative with
  `∂² = 0`, support and comass mass. C5.4's `realComplexCurrentComparison` extends currents to
  complex coefficients with the grading sign and compares masses; rectifiability, integral
  currents and minimizing currents stay with the supplier.
- **Hyperfunctions.** HF3a, “Conic sheaves and geometric derived functors”: for sheaves of
  `ℂ`-modules on finite-dimensional locally compact Hausdorff spaces, extension by zero along open
  inclusions, closed-inclusion direct image, the proper-support direct image `f_!` derived through
  c-soft resolutions with their acyclicity and resolution independence, the support localization
  triangle, proper base change and the projection formula. C6.1 states the variant for module
  sheaves over an arbitrary commutative ring without finite-dimensionality and identifies the two
  on the common domain.
- **AlgebraicVectorBundles.** L0A: the closed symmetric monoidal category of sheaves of modules,
  internal Hom (an isomorphism on stalks for finitely presented sources), strong monoidal pullback;
  L0B: finite locally free sheaves, duals, `Hom(E, F) ≅ E^∨ ⊗ F`; L0C: symmetric and exterior powers
  and `determinant`. C0 and C5 use these for coherent and locally free analytic modules.
- **DifferentialGeometry.** Layers 0–1: differential forms on manifolds, wedge and exterior
  derivative; Layer 2: orientations; Layer 5: integration of top forms and Stokes; Layer 8: the
  de Rham theorem `deRhamEquiv`; Layer 9: Poincaré duality and
  the finite-dimensionality of `H^k_dR(M)` for compact `M`; Layer 12: Riemannian metrics and
  `laplaceBeltrami = div ∘ grad`. All over `ℝ`; ComplexKahlerGeometry K2–K5 supplies the
  complex/Hermitian and Hodge adapters.
- **SmoothBundlesConnections.** B1.5, Ehresmann's fibration theorem: a proper surjective
  smooth submersion of finite-dimensional Hausdorff second-countable boundaryless real
  manifolds is, on each connected component of the base, a locally trivial smooth fibre bundle
  with model fibre the fibre over one chosen point of that component, with smooth product
  charts `π⁻¹(U) ≃ U × π⁻¹(b)` whose first projection is the submersion, fibrewise
  diffeomorphisms between the fibres of a component, and pullback and restriction of the
  Ehresmann connection and its horizontal–vertical splitting; different components may have
  non-diffeomorphic fibres, and the regular fibres carry B1.0's submanifold structure. C5.2's
  `ehresmannFibration` applies this to holomorphic submersions and to analytified proper smooth
  morphisms and adds nothing to the smooth statement. B6.2: the first Chern class of a principal
  circle bundle as the exponential connecting class of its dual-character line, normalised by
  `⟨c₁(Hopf),[ℂP¹]⟩ = 1`; C5.4 reaches it through ComplexKahlerGeometry K4.P's identification of
  the holomorphic connecting map and CharacteristicClasses C1.5's comparison with B6.
- **AlgebraicTopology.** Stage 6: singular cochains with coefficients in an arbitrary module
  (abelian groups over `ℤ`), universal coefficients, cup and cap products, orientation and
  fundamental class, Poincaré duality; Stage 6.1: direct local-system cochains, relative
  cochains, coefficient maps, homotopy/excision/Mayer–Vietoris and constant-system comparison,
  with no projectivity assumption. Its tensor-paired products supply C6.1's cup identities.
  C6.1 owns the locally constant sheaf/native-functor dictionary and its sheaf resolution;
  this supplier owns the generic direct complex. Stage 8: compact smooth manifolds are of finite CW type.
- **AffineMorseLefschetz.** Layer 5 (A4.1), §5.1 `finite_semialgebraic_triangulation`: for a
  compact semialgebraic `S ⊂ ℝⁿ` and finitely many semialgebraic subsets of `S`, closed or not,
  a finite simplicial complex `K` and a semialgebraic homeomorphism `|K| ≅ S` under which each
  marked subset is a union of open-simplex images (closed marks being subcomplexes), with
  restrictions, compatible subdivisions and dimension comparison. C6.0 extends that model to
  noncompact sets and owns its comparison with separated complex algebraic charts. Neither the
  locally finite duality of Layer 4 (A4.0) nor any Lefschetz theorem is an input to these
  extensions.
- **PDE.** Lane A: Sobolev spaces and Rellich compactness on bounded Euclidean domains; Lane D:
  Gårding's inequality, Lax–Milgram and the Fredholm alternative for scalar elliptic operators;
  Lane E: interior regularity. §3.2a: upper semicontinuous subharmonic functions with values in `[−∞, ∞)` on
  Euclidean domains (local integrability unless `≡ −∞`, monotone ball and sphere means, the maximum principle);
  §3.4a: the Riesz representation on balls and Hartogs' lemma; C5.4a–C5.4c, C5.4e, C5.4f and C5.4j read them for
  plurisubharmonic functions, and C7.13 uses the sub-mean-value inequality. §3.4: Perron's harmonic solution for
  bounded boundary data on bounded open sets; C7.7 defines the Green function of a bounded planar domain with it.
  Scalar and Euclidean only; ComplexKahlerGeometry K5a owns the local and compact bundle extensions.
- **ComplexHessianEquations.** §7.1, the local estimate: for `n ≥ 1` and `A > 0` there are `α = α(n, A) > 0` and
  `C = C(n)` such that every plurisubharmonic `u ∈ C²(B(0, 2))`, `B(0, 2) ⊂ ℂⁿ`, with `u ≤ 0` and
  `∫_{B(0,2)} (−u) ≤ A` satisfies `∫_{B(0,1)} e^{−αu} ≤ C`; C5.4e (j) extends it to all plurisubharmonic functions.
  §5.4: the `L¹` bound, normalised by the supremum, for `C²` functions `ψ` with `ω̂ + i∂∂̄ψ ≥ 0` on a compact
  connected Hermitian manifold; C5.4b cites it as the `C²` case.
- **JacobianChallenge.** Layer B: coherent cohomology over a field (affine acyclicity, Čech equals
  derived, finiteness for proper schemes); Layer C: proper flat pushforward, flat base change,
  cohomology and base change and semicontinuity, formal functions.
- **StableReduction.** Layer 2: coherent sheaves over locally Noetherian bases, proper pushforward,
  cohomology and base change, relative dualizing sheaves of curves.
- **AlgebraicCurves.** Layer 12B–12C: the regular projective model of a function field and the
  anti-equivalence with regular projective curves (algebraic only; the comparison with compact
  Riemann surfaces is excluded there and is built in C1.9 and C4 here); Layer 2: normal affine charts
  and their DVR/place dictionary. C4.5 constructs the open immersion into the projective model.
- **ModularCurves.** §0B: Cartier duality as a contravariant anti-equivalence on
  `FiniteFlatCommGroupScheme S` over an arbitrary base scheme `S`, glued from the pinned affine
  dualities above along their base-change isomorphisms, with evaluation, biduality, preservation of
  rank, arbitrary base change and `((ℤ/n)_S)ᴰ ≅ μ_n`. C3.2d.5 consumes it on scheme bases; its
  extension to algebraic-space bases by étale charts is part of C3.2d.5.
- **DerivedDeRhamCohomology.** Layer 2, §§2.1–2.19: for an algebra `B` over an arbitrary
  commutative ring `A`, the ordinary algebraic de Rham complex `DeRham.complex A B`, its
  differential with `DeRham.d_squared` and the graded Leibniz rule `DeRham.d_leibniz`, the
  pullback `DeRham.pullback` along algebra maps and the induced map of complexes
  `DeRham.complexMap`. C5.1 sheafifies this affine core on schemes and analytifies it; the
  affine differential and its functoriality are the supplier's.
- **CrystallineCohomology.** CR.1.3, “Modules with integrable connection and their de Rham
  complexes”: connections on modules over an arbitrary ring map, integrability, the coefficient de
  Rham complex, base change, tensor product and Hom, used by C5.2 in the ordinary
  Kähler-differential case. CR.5:log-algebra.1–.4 and CR.5.1: prelog rings, étale log structures,
  charts and fine and saturated monoids, log fibre products, log smoothness with the Kato chart
  criterion, divisorial log structures, logarithmic differentials and log de Rham complexes, on
  which C5.5 builds `logAnalytification`. No divided-power or quasi-nilpotence hypothesis enters
  the complex comparison.
- **Completed HodgeStructures.** Abstract pure, polarized and mixed Hodge structures, Tate twists and
  morphisms, implemented as the Tau Ceti declarations above.

### Algebraic-space, resolution, derived-module and scheme suppliers

- **AlgebraicModuliForArithmeticGeometry.** Layers 1–3 supply algebraic projective
  bundles and twists, `relativeSerre`, projective-space Čech comparison, `coherentDevissage`,
  `devissageViaChow`, effective étale/fpqc quasi-coherent descent and projective Hom/Isom representability.
  Layer 6 supplies module obstruction theory and common étale neighbourhoods. §§7.1–7.3 supply Artin criteria, independent coherent-stack approximation, module Hom/Isom,
  `universalFlatteningProperSupport`, general Picard
  sheaves, base change, rigidification and infinitesimal lifting. §7.2 supplies perfect-complex
  rank loci; §§7.6.1–7.8 supply `spaceDQCoh`, `spacePerfect`, the ringed étale carriers and `properSpaceCompletionEquivalence`. §7.9 supplies
  `spaceSectionComponentCriterion`; §8.3 supplies generic parameter transport and the two
  framed-completion equivalences.
  The analytic local models are §§C-1.1–C-1.4, coherent GAGA is §C1.9, and derived limits,
  coherent/Picard algebraicity and components are §§C3.2a–C3.2g here. §1.5's Hilbert polynomials and §1.6's
  `bigLineBundle` are used in C5.4f (d), and §9.10's `algebraicMultiplierIdeal` in C5.4h.
- **ResolutionOfSingularitiesCharacteristicZero.** Layers 1–6 supply algebraic resolution and
  SNC compactification.
  §7.5 supplies the strong non-embedded resolution of quasi-excellent schemes, which the route of
  C0.8 applies to the analytic local rings of a reduced complex space.
- **DerivedModuleAlgebra §1.E.1 and EnhancedDerivedSheaves E1.9.**
  `perfectInverseSystemEffectivity` and `perfect_proper_pushforward`, respectively, supply
  the ring-complex effectivity and geometric perfect-test inputs of C3.2b. The latter also
  supplies the Picard cohomology inputs of C3.2d.1 and C3.2d.3. Ambient enhancement,
  replacements and limits for C3.2a come from EnhancedDerivedSheaves §§0.1–0.4.
- **SchemeAndStackFoundations.** Layer 1 (algebraic spaces, étale sites, effective descent); Layer 2 (the site-cohomology, quasi-coherent cohomology and derived
  quasi-coherent declarations named in *Scope and ownership*), including §§2.19–2.20's coherent
  duality, smooth dualizing module, trace and Serre duality for C5.3; §4.12 (Chow's lemma).

### Compactification, finite and adic étale, and topological suppliers

- **EtaleCohomologyFoundations §§G.1–G.3.** `Compactification`,
  `DenseCompactification`, `nagataCompactification`, `compactificationCommonRefinement`,
  `denseCompactification_cofiltered` and `denseCompactification_hom_unique` supply the
  common geometry and categorical refinement comparison used in C4.3 and C6.4–C6.5.

- **EtaleCohomologyFoundations §F.0.** `VanishingCycles.constructibleEtale`,
  `VanishingCycles.finiteEtaleGaloisCategory` and `VanishingCycles.etaleTateTwists` supply
  finite module sheaves, finite covers, étale paths and twists. Constructibility is globally
  finitely stratified on Noetherian schemes and affine-local on locally Noetherian schemes.
  Cover classification and pure constructibility impose no coefficient invertibility;
  twists use SchemeAndStackFoundations §§2.9, 2.11's roots of unity and Kummer with invertible `N`.
- **Its §F.1.** `VanishingCycles.constructibleDerivedCategory` and
  `VanishingCycles.finiteCoefficientCohomology` use the common enhanced module-sheaf category
  and retain the distinction between constructible and ctf complexes, coefficient modules,
  cups and coherent finite group actions. The underlying abelian `D⁺` cohomology agrees with
  SchemeAndStackFoundations §§2.1–2.2, which supply the generic site functors and Leray.
- **Its §F.2.** `VanishingCycles.properBaseChange` covers arbitrary torsion on the proper
  `D⁺` domain without invertibility; `VanishingCycles.smoothBaseChange` uses invertible
  torsion in the rotated smooth/qcqs square. `VanishingCycles.localAcyclicity`,
  `VanishingCycles.etaleKunneth`, `VanishingCycles.etaleCompactSupports`,
  `VanishingCycles.compactSupportCohomology` and `VanishingCycles.etaleKunnethCompactSupport`
  supply finite-level exchange, ULA and ordinary/compact products on their stated domains.
  The lower-shriek construction itself is EtaleCohomologyFoundations §0.8's
  `ClassicalAlgebraic.properSupports`, using EtaleCohomologyFoundations §§G.1–G.3.
- **Its §F.3.** `VanishingCycles.etaleCohomologicalDimension`, `VanishingCycles.etaleFiniteness`,
  `VanishingCycles.affineArtinVanishing`, `VanishingCycles.lisseDirectImageTransport`
  and `VanishingCycles.compactSupportFiniteness`
  supply geometric bounds, affine Artin vanishing, constructibility and finite/perfect
  cohomology. For `Rf_!` preservation of ctf use separated finite type between Noetherian
  schemes and invertible `N`; geometric finiteness is over a separably closed field.
- **Its §F.4.** `VanishingCycles.normalizedAdicSystems`, `VanishingCycles.classicalAdicRealization`,
  `VanishingCycles.etaleProetaleAdicComparison`, `VanishingCycles.adicFiniteness`,
  `VanishingCycles.rationalAdicRealization` and `VanishingCycles.adicFunctoriality` supply
  coherent uniform ctf towers, derived-complete realization, all reductions and continuous
  actions. C6.6 applies them over `ℂ`, with compact support for separated schemes, and uses
  rationalization of this integral object. LefschetzPencilsAndVanishingCycles §0.8a
  consumes the resulting comparisons.
- **EnhancedDerivedSheaves §§0.1–0.4 and EtaleCohomologyFoundations §§0.7–0.8.** `ClassicalDerived.tensorHom`,
  `ClassicalDerived.functorCoherence`, `ClassicalDerived.inverseLimits`,
  `ClassicalDerived.derivedCompletion`, `ClassicalAlgebraic.supportLocalization` and
  `ClassicalAlgebraic.properSupports` give the enhancement, canonical transformations,
  derived products/limits, reduction conservativity, étale localization and proper supports.
  Constructibility and geometric isomorphism theorems come from the preceding suppliers.
- **UniversalCovers** Stages 0–2 supply, over Mathlib's `FundamentalGroupoid` and
  `IsCoveringMap.monodromyFunctor`, the covering classification (used here for finite covers)
  on locally path-connected, semilocally simply connected spaces, with deck groups and
  basepoint-change transport. **RealAlgebraicGeometry Layers 3, 6** supply the
  polynomial-sign, cell decomposition and projection theory; **AlgebraicTopology** supplies
  simplicial/CW topology and ordinary constant singular coefficients. C6.0 adds triangulation;
  C6.1 adds local and stratified cochains on these existing foundations.
- **UniversalCovers Stage 3, item 10, and AlgebraicTopology §8.3.** C6.7 uses the first (a covering
  map is an isomorphism on `π_n` for `n ≥ 2`) and the absolute Hurewicz theorem of the second to see
  that the universal cover of a connected aspherical manifold has vanishing reduced homology.

## References

- J.-P. Demailly, *Complex Analytic and Differential Geometry*, author's public version
  (<https://www-fourier.univ-grenoble-alpes.fr/~demailly/manuscripts/agbook.pdf>); cited by chapter
  (roman), statement number and page.
- E. Freitag, *Complex Spaces*, lecture notes, Heidelberg, 2017, author's public version
  (<https://www.mathi.uni-heidelberg.de/~freitag/skripten/complexspaces.pdf>); cited by chapter
  (roman), section, statement number and page.
- J.-P. Serre, *Géométrie algébrique et géométrie analytique*, Ann. Inst. Fourier 6 (1956), 1–42
  (<https://www.numdam.org/item/AIF_1956__6__1_0.pdf>).
- J.-P. Serre, *Faisceaux analytiques sur l'espace projectif* and *(suite)*, Séminaire Henri Cartan 6
  (1953–54), exposés 18 and 19 (<https://www.numdam.org/item/SHC_1953-1954__6__A18_0.pdf>,
  <https://www.numdam.org/item/SHC_1953-1954__6__A19_0.pdf>).
- A. Grothendieck and M. Raynaud, *Revêtements étales et groupe fondamental (SGA 1)*, Exposé XII,
  *Géométrie algébrique et géométrie analytique*, revised edition arXiv:math/0206203v2, printed page
  numbers of that edition.
- D. Knutson, *Algebraic Spaces*, Lecture Notes in Math. 203, Springer 1971, Ch. I, 5.17 ff.
- M. Artin, *Algebraic approximation of structures over complete local rings*, Publ. Math. IHÉS 36
  (1969), 23–58 (<https://www.numdam.org/item/PMIHES_1969__36__23_0.pdf>); Corollary 2.6,
  pp. 28–29.
- E. Bierstone and P. D. Milman, *Canonical desingularization in characteristic zero by blowing up
  the maximum strata of a local invariant*, Invent. Math. 128 (1997), 207–302; cited from the
  authors' preprint arXiv:alg-geom/9508005v2 by its section, statement and page numbers.
- B. Conrad and M. Temkin, *Non-archimedean analytification of algebraic spaces*, author's version
  (<https://math.stanford.edu/~conrad/papers/analgpaper.pdf>); cited for its Introduction and as a
  nonarchimedean analogue.
- M. Artin, A. Grothendieck and J.-L. Verdier, *Théorie des topos et cohomologie étale des
  schémas (SGA 4)*, Exposés XI, XII, XVI, XVII and XVIII, cited by the page numbers of the
  retyped edition (<https://www.normalesup.org/~forgogozo/SGA4/tomes/SGA4.pdf>); P. Deligne,
  *Cohomologie étale (SGA 4½)*, *Théorèmes de finitude*, §§1–2.
- J. S. Milne, *Lectures on Étale Cohomology*, version 2.21 (2013), §21
  (<https://www.jmilne.org/math/CourseNotes/LEC.pdf>).
- H. Hironaka, *Triangulations of algebraic sets*, Proc. Sympos. Pure Math. 29 (1975), 165–185;
  J. Bochnak, M. Coste and M.-F. Roy, *Real Algebraic Geometry*, Springer 1998, §9.2.
- A. Dimca, *Sheaves in Topology*, Springer 2004, §§2.1–2.5, §3.2 and §4.1.
- A. Hatcher, *Algebraic Topology*, Cambridge University Press 2002, author's public version
  (<https://pi.math.cornell.edu/~hatcher/AT/AT.pdf>), §3.H, printed pp. 333–334.
- B. Bhatt and P. Scholze, *The pro-étale topology for schemes*, Astérisque 369 (2015), 99–201,
  §§5–6 (<https://arxiv.org/abs/1309.1198>).
- The Stacks Project (<https://stacks.math.columbia.edu/>), cited by tag: 04W8, 079P, 07D9, 07UB,
  07UC, 08BE, 08D9, 08KC, 08KD, 08LQ, 08W6, 08W8, 08W9, 09DS, 0CSS, 0CST, 0CTJ, 0CX4–0CXB, 0D03,
  0D04, 0DLZ and 0FKF; and by statement number: Lemmas 75.25.7 and 75.27.3, Lemma 76.51.4 and
  Theorem 76.42.11 (*More on Morphisms of Spaces*), §98.3 and Lemma 98.12.3 (*Artin's Axioms*),
  Lemmas 99.10.1 and 99.11.9 and Propositions 99.10.2 and 99.11.8 (*Quot*), and Lemmas 108.4.2,
  108.8.2 and 108.9.2–108.9.4 (*Moduli Stacks*).
- A. Grothendieck and J. Dieudonné, *Éléments de géométrie algébrique IV₄*, Publ. Math. IHÉS 32
  (1967), §16.7, printed pp. 36–39, and §16.8, printed pp. 39–46
  (<https://www.numdam.org/item/PMIHES_1967__32__5_0.pdf>).
- A. Grothendieck, *On the de Rham cohomology of algebraic varieties*, Publ. Math. IHÉS 29 (1966),
  95–103 (<https://www.numdam.org/article/PMIHES_1966__29__95_0.pdf>).
- P. Deligne, *Théorème de Lefschetz et critères de dégénérescence de suites spectrales*, Publ. Math.
  IHÉS 35 (1968), 107–126 (<https://www.numdam.org/item/PMIHES_1968__35__107_0.pdf>).
- P. Deligne, *Théorie de Hodge II*, Publ. Math. IHÉS 40 (1971), 5–57
  (<https://www.numdam.org/item/PMIHES_1971__40__5_0.pdf>); (3.1.2), (3.1.9) and (3.2.1),
  pp. 31–35. C5.8 cites (3.1.5.2), p. 32, and (3.1.11), p. 34.
- P. Deligne, *Équations différentielles à points singuliers réguliers*, Lecture Notes in Math. 163,
  Springer 1970 (<https://publications.ias.edu/sites/default/files/Number9.pdf>), with the author's
  1971 erratum (<https://publications.ias.edu/sites/default/files/Erratum%20to%20SLN%20163.pdf>).
- N. Katz and T. Oda, *On the differentiation of de Rham cohomology classes with respect to
  parameters*, J. Math. Kyoto Univ. 8 (1968), 199–213.
- K. Kato, *Logarithmic structures of Fontaine–Illusie*, in *Algebraic Analysis, Geometry, and Number
  Theory*, Johns Hopkins Univ. Press 1989, 191–224.
- M. Raynaud, *Spécialisation du foncteur de Picard*, Publ. Math. IHÉS 38 (1970), 27–76
  (<https://www.numdam.org/article/PMIHES_1970__38__27_0.pdf>); Proposition 6.2.1 and
  Lemma 6.2.2, pp. 50–51.
- S. L. Kleiman, *The Picard scheme*, arXiv:math/0504020v1 (2005); Propositions 5.10 and 5.20,
  pp. 41–42 and 47–48, and Theorem 6.16, pp. 58–59 (published numbering 9.6.16).
- S. Schröer, *There is no Enriques surface over the integers*, Ann. of Math. 197 (2023), 1–63;
  arXiv:2004.07025v3, Lemma 1.1, p. 5, §4, p. 13, and §5, pp. 14–15.
- J. Hall, *GAGA theorems*, author's version
  (<https://bpb-ap-se2.wpmucdn.com/blogs.unimelb.edu.au/dist/5/501/files/2021/05/get.pdf>).
- Y. Sella, *Comparison of sheaf cohomology and singular cohomology*, arXiv:1602.06674v3.
- T. tom Dieck, *Differential Manifolds*, author's notes, January 2009
  (<https://www.uni-math.gwdg.de/tammo/GT03.pdf>).
- Y. Peterzil and S. Starchenko, *Complex analytic geometry in a nonstandard setting*, author's version
  (<http://math.haifa.ac.il/kobi/Newton.pdf>); H. Whitney, *Complex Analytic Varieties*,
  Addison-Wesley 1972, Theorem 9F, p. 240 (quoted there).
- L. Qian, *Ordinarity of local Galois representation arising from Dwork motives*, arXiv:2103.00106v1;
  L. Qian, *Potential automorphy for `GL_n`*, Invent. Math. 231 (2023), 1239–1275; NSF public access
  version (<https://par.nsf.gov/servlets/purl/10388233>).
- V. Dimitrov, Z. Gao and P. Habegger, *Uniformity in Mordell–Lang for curves*, Ann. of Math. 194
  (2021); arXiv:2001.10276v3.
- B. Bakker, B. Klingler and J. Tsimerman, *Tame topology of arithmetic quotients and algebraicity of
  Hodge loci*, J. Amer. Math. Soc. 33 (2020), 917–939.
- A. Caraiani and P. Scholze, *On the generic part of the cohomology of compact unitary Shimura
  varieties*, Ann. of Math. 186 (2017); arXiv:1511.02418v1.
- J.-P. Demailly, *Analytic Methods in Algebraic Geometry*, Surveys of Modern Mathematics 1 (2012), author's public
  version (<https://www-fourier.univ-grenoble-alpes.fr/~demailly/manuscripts/analmeth_book.pdf>); cited as *Analytic
  Methods*, by statement number and page of that version.
- J.-P. Demailly, *Estimations L² pour l'opérateur ∂̄ d'un fibré vectoriel holomorphe semi-positif au-dessus d'une
  variété kählérienne complète*, Ann. Sci. École Norm. Sup. (4) 15 (1982), 457–511
  (<http://www.numdam.org/item/ASENS_1982_4_15_3_457_0.pdf>); Théorèmes 4.1 and 5.1, pp. 472 and 475; Lemme 6.9,
  p. 485; Théorème 9.1, p. 504; cited as Demailly 1982.
- J.-P. Demailly, *Singular Hermitian metrics on positive line bundles*, in *Complex Algebraic Varieties* (Bayreuth,
  1990), Lecture Notes in Math. 1507, Springer, 1992, 87–104; Definition 2.1.
- J.-P. Demailly, *Extension of holomorphic functions defined on non reduced analytic subvarieties*, in *The legacy of
  Bernhard Riemann after one hundred and fifty years I*, Advanced Lectures in Mathematics 35, International Press
  (2016), 191–222; arXiv:1510.05230v1 (2015), Lemma 3.6, (3.10) and Propositions 3.11 and 3.12; cited as Demailly 2015.
- L. Hörmander, *L² estimates and existence theorems for the ∂̄ operator*, Acta Math. 113 (1965), 89–152.
- L. Hörmander, *An Introduction to Complex Analysis in Several Variables*, 3rd ed., North-Holland Mathematical
  Library 7, North-Holland, 1990, chapter IV.
- T. Ohsawa and K. Takegoshi, *On the extension of L² holomorphic functions*, Math. Z. 195 (1987), 197–204.
- G. Choquet, *Lectures on Analysis*, W. A. Benjamin, 1969 (three volumes) (Choquet's lemma on upper envelopes).
- V. Guedj and A. Zeriahi, *Intrinsic capacities on compact Kähler manifolds*, J. Geom. Anal. 15 (2005), 607–639;
  arXiv:math/0401302v2, Propositions 1.3, 1.6 and 1.7 (p. 6).
- S. Dinew and S. Kołodziej, *Pluripotential estimates on compact Hermitian manifolds*, in *Advances in Geometric
  Analysis*, Advanced Lectures in Mathematics 21 (2012), 69–86; arXiv:0910.3937v1, Proposition 2.1.
- H. Grauert and R. Remmert, *Plurisubharmonische Funktionen in komplexen Räumen*, Math. Z. 65 (1956), 175–194.
- J. E. Fornæss and R. Narasimhan, *The Levi problem on complex spaces with singularities*, Math. Ann. 248 (1980),
  47–72; Theorem 5.3.1, p. 64, and Theorem 5.5, p. 65.
- P. Lelong, *Intégration sur un ensemble analytique complexe*, Bull. Soc. Math. France 85 (1957), 239–262.
- Y.-T. Siu, *Analyticity of sets associated to Lelong numbers and the extension of closed positive currents*,
  Invent. Math. 27 (1974), 53–156.
- H. Skoda, *Sous-ensembles analytiques d'ordre fini ou infini dans ℂⁿ*, Bull. Soc. Math. France 100 (1972),
  353–408; Proposition 7.1, p. 389; cited as Skoda 1972 (Bull.).
- J.-P. Demailly and J. Kollár, *Semi-continuity of complex singularity exponents and Kähler–Einstein metrics on Fano
  orbifolds*, Ann. Sci. École Norm. Sup. (4) 34 (2001), 525–556; arXiv:math/9910118v3, §1.
- R. Lazarsfeld, *Positivity in Algebraic Geometry I*, Ergebnisse der Mathematik (3) 48, Springer, 2004, §2.2
  (Kodaira's lemma).
- H. Skoda, *Application des techniques L² à la théorie des idéaux d'une algèbre de fonctions holomorphes avec poids*,
  Ann. Sci. École Norm. Sup. (4) 5 (1972), 545–579 (<https://www.numdam.org/item/ASENS_1972_4_5_4_545_0.pdf>);
  Lemme 1, p. 552; Théorème 1, pp. 555–556; cited as Skoda 1972 (Ann.).
- Z. Błocki, *Suita conjecture and the Ohsawa–Takegoshi extension theorem*, Invent. Math. 193 (2013), 149–158;
  Theorem 1, p. 150; §2, pp. 151–157.
- Q. Guan and X. Zhou, *A solution of an L² extension problem with an optimal estimate and applications*, Ann. of
  Math. (2) 181 (2015), 1139–1208; cited as Guan–Zhou 2015 (Ann. 181).
- Q. Guan and X. Zhou, *A proof of Demailly's strong openness conjecture*, Ann. of Math. (2) 182 (2015), 605–616;
  arXiv:1311.3781v1, Theorem 1.1, pp. 1–2.
- P. H. Hiep, *The weighted log canonical threshold*, C. R. Math. Acad. Sci. Paris 352 (2014), 283–288.
- L. Manivel, *Un théorème de prolongement L² de sections holomorphes d'un fibré hermitien*, Math. Z. 212 (1993),
  107–122.
- J.-P. Demailly, *On the Ohsawa–Takegoshi–Manivel L² extension theorem*, in the proceedings of the conference in
  honour of P. Lelong, P. Dolbeault et al. (eds.), Progr. Math. 188, Birkhäuser (2000), 47–82.
- A. M. Nadel, *Multiplier ideal sheaves and Kähler–Einstein metrics of positive scalar curvature*, Ann. of Math. (2)
  132 (1990), 549–596.
- J.-P. Demailly, L. Ein and R. Lazarsfeld, *A subadditivity property of multiplier ideals*, Michigan Math. J. 48
  (2000), 137–156.
- R. Lazarsfeld, *Positivity in Algebraic Geometry II*, Ergebnisse der Mathematik (3) 49, Springer, 2004, chapter 9.
- H. Hironaka, *Resolution of singularities of an algebraic variety over a field of characteristic zero I, II*, Ann.
  of Math. (2) 79 (1964), from p. 109 and from p. 205; principalisation for analytic germs, as cited in *Analytic
  Methods*, Remark 5.9.
- J.-P. Demailly, *Regularization of closed positive currents and intersection theory*, J. Algebraic Geom. 1 (1992),
  361–409; Lemmas 3.5 and 3.6, Proposition 3.7.
- J.-P. Demailly, *Regularization of closed positive currents of type (1,1) by the flow of a Chern connection*, in the
  proceedings of the colloquium in honour of P. Dolbeault, H. Skoda and J.-M. Trépreau (eds.), Aspects of Math. E26,
  Vieweg (1994), 105–126; Theorem 1.1.
- Z. Błocki and S. Kołodziej, *On regularization of plurisubharmonic functions on manifolds*, Proc. Amer. Math. Soc.
  135 (2007), 2089–2093; Theorems 1 and 2.
- R. Richberg, *Stetige streng pseudokonvexe Funktionen*, Math. Ann. 175 (1968), 257–286.
- TauCetiRoadmap: every supplier roadmap named in *Exact supplier contracts*, at the sections
  and targets cited there.
- V. V. Batyrev and D. A. Cox, *On the Hodge structure of projective hypersurfaces in toric
  varieties*, arXiv:alg-geom/9306011v1 (1993) (<https://arxiv.org/abs/alg-geom/9306011v1>); cited
  as BC by theorem and page.
