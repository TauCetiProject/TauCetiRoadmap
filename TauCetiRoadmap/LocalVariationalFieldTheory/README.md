# Roadmap: local variational field theory

**Summary.** A classical field theory starts from a Lagrangian, a density depending on a field and finitely many of its derivatives. Its field equations, conservation laws and gauge identities come from varying it and integrating by parts.

The roadmap builds this calculus on a smooth fiber bundle π: E → M with finite-dimensional real base and fiber, on Hausdorff second-countable smooth manifolds; n is the dimension of M and fields are local smooth sections. Its objects are the jet bundles JʳE of a field and its derivatives up to order r, and the variational bicomplex of forms on them, with horizontal (base) and vertical (field) degrees. Globally the forms make a sheaf with jet order bounded on compact subsets of E.

The first main theorem is the first variation formula: for a Lagrangian L of order r, δL is the pairing of its Euler expression E(L) with the field variation δu, plus the divergence of a boundary term Θ. E(L) is density-valued, of order at most 2r; for L = u₂²/2 in one variable, E(L) = u₄. Every Lagrangian also has a global Lepage equivalent: an n-form with horizontal part L whose exterior derivative has the Euler source form as its one-contact component.

Conversely, over a star-shaped ball in the base and a star-shaped fiber patch, and for n > 0, a Lagrangian with zero Euler expression is a total divergence. Globally, n-form Lagrangians with zero Euler expression, modulo divergences, form a group isomorphic to `Hⁿ_dR(E)`. For density-valued Lagrangians on an unoriented base the twisted group `Hⁿ(E; π^*o_M)` replaces it. On E = S¹ × ℝ, dθ has zero Euler expression and integral 2π, so it is not globally a divergence.

In Noether's first theorem, a finite-order vertical variation Q changes L by the divergence of some K; the current Θ − K then has divergence minus the pairing of E(L) with Q. The second concerns a gauge generator R, a finite-order operator on parameter sections ε with coefficients local in the field u. For n ≥ 1, the variation of a Lagrangian λ along Rε is the pairing of Rᵗ E(λ) with ε plus the divergence of one current operator B(u, ε), linear in the jets of ε; Rᵗ is the formal transpose. So Rᵗ E(λ) = 0 holds off shell exactly when the gauge variation is the divergence of one such operator, not of a primitive chosen for each ε.

The roadmap also builds the Koszul–Tate resolution of the stationary algebra: local functions on jets modulo the Euler expressions and all their total derivatives. Its positive homology vanishes for pure Yang–Mills on a fixed principal bundle with finite-dimensional Lie group and a nondegenerate Ad-invariant symmetric pairing. Here n ≥ 2, and the base has a fixed nondegenerate metric, of any signature, and a positive density. It also vanishes for scalar electrodynamics on a connected four-dimensional Minkowski domain. The equations' regularity is proved with explicit jet coordinates, not assumed.

The spinor part uses the real Clifford algebra and Spin group of v₀² + v₁² + v₂² − v₃² already in Tau Ceti. A fixed signed permutation passes to time-first coordinates with metric g = diag(+1, −1, −1, −1), where each vector x has a 4×4 complex Dirac matrix C(x) with C(x)² = g(x)·I. One theorem gives a real algebra homomorphism from the Clifford algebra to these matrices sending x to −i C(x); restricted to Spin ≅ SL₂(ℂ) it is the Weyl representation A ↦ diag(A, (A†)⁻¹). Another says Clifford multiplication is Spin-equivariant and that the Weyl action preserves the indefinite Hermitian Dirac pairing.

Within Tau Ceti the roadmap builds on [DifferentialGeometry](../DifferentialGeometry/README.md) for forms, Stokes' theorem and de Rham cohomology, and on [SmoothBundlesConnections](../SmoothBundlesConnections/README.md) for connections and curvature. Its jets and transposes extend the linear ones of [PseudodifferentialOperators](../PseudodifferentialOperators/README.md) to nonlinear bundles and jet-dependent coefficients. [RelativisticQuantumFieldTheory](../RelativisticQuantumFieldTheory/README.md) uses its sourced Maxwell model and finite Dirac module.

Layer 1 builds jets and the bicomplex, and Layer 2 the first variation and variational cohomology. Layer 3 holds formal adjoints, the canonical bracket of Cauchy-data functionals, and the model calculations. Layers 4 and 5 prove the Noether theorems, Layer 5 ending with Koszul–Tate. Layer 6 treats stress-energy, metric variation and the global Dirac action.

## How to read the build

Layers 1 and 2 construct jets and first variation. Layer 3's transpose and Cauchy
constructors are independent of the Noether theorems in Layers 4 and 5; its finite
Dirac matrices use only native algebra. The model current and gauge comparisons
in Layer 3 are read after those generic Noether theorems, as specified in their
own dependencies. Layer 5's equation coordinates precede identity presentations
and the Koszul–Tate contraction. Layer 6 then constructs global spinor variation
and stress. The labels LVF1–LVF6 refer to these six layers. Suggested.lean states
the native finite Dirac headlines and identifies the missing carriers for all
other headlines; the model calculations below are Checks.

## Conventions

Work on a smooth fiber bundle π:E→M with finite-dimensional real base and fiber,
on Hausdorff second-countable smooth manifolds. Fields are local smooth sections;
compactness, boundary, support and integrability are imposed only where stated.
Complex fields are realified unless a polynomial or complex-bilinear carrier is
explicitly chosen. Modules and bundles may have rank zero; scalar divisions use ℝ
or ℂ. Boundary integrals use smooth boundary domains or the declared collar branch.

For an N-dimensional fiber over an n-manifold, use symmetric multi-indices (equivalently, unordered multisets of base indices) for jet coordinates. A derivative indexed by an ordered tuple is the same coordinate, not a distinct jet variable; translate the ordered-index sums in Borcherds p.37 by the corresponding multiplicities. Write `u^a_I`, `|I|≤r`, for coordinates of `J^rE`, and `D_μ u^a_I=u^a_(I+e_μ)`. Let `θ^a_I=du^a_I−Σ_μ u^a_(I+e_μ)dx^μ`. The contact generator with `|I|=r` is realized on `J^(r+1)E`; its exterior derivative and contact splitting are realized on `J^(r+2)E`.

Define the finite-stage modules `Ω_r^{p,q}` by local coefficients on `J^rE`, horizontal generators `dx^μ`, and contact generators `θ_I` of order at most r, with the above raised-stage realization. Transition maps are pullback along truncations. At finite stages,

`d_H f = Σ_μ dx^μ D_μ f`, `d_H dx^μ=0`, `d_H θ_I=Σ_μ dx^μ∧θ_(I+e_μ)`;

`d_V f=Σ_(a,I)(∂f/∂u^a_I)θ^a_I`, `d_V dx^μ=0`, `d_V θ_I=0`.

The sign is fixed by these equations and graded Leibniz. Stagewise `d_H` raises coefficient/contact order at most one, `d_V` stays at the coefficient stage while its ordinary realization uses the raised jet stage, and the pullback squares commute. Thus the filtered colimit of stages has `d_H²=d_V²=d_Hd_V+d_Vd_H=0`; no fixed finite stage is claimed closed. For `n≥1` and at least one field component, the finite-order presheaf `U↦colim_r Ω_r(U)` need not be a sheaf on noncompact U. Use open subsets of the total field bundle E as the base of the finite-order presheaf: stage-r forms lie over their inverse images under `J^rE→E`. The global carrier is its sheafification on E, whose sections are locally finite-order forms. Prove bounded order on each compact subset of E and a finite-stage representative on a neighborhood of that compact; relatively compact opens have this bound when the section is defined on a neighborhood of their closure. No uniform bound is claimed on an arbitrary base-open subset containing unbounded field values. State whether each theorem concerns a finite stage, the locally finite-order sheaf, or compact-supported sections.

On an oriented chart the Lagrangian is `L dⁿx`, a top form. On an unoriented base it is a density. The Euler target is a section over `J^{2r}E` of the pullback of the dual vertical-field bundle tensored with the density line, globally; on an oriented base identify that line with `ΛⁿT*M` by the selected orientation and positive density. Currents and horizontal forms in degree n−1 use `Λ^(n−1)T*M ⊗ o_M` (equivalently the density-twisted horizontal complex), not untwisted forms. Prove the density comparison, twisted Stokes theorem, and the orientation-chart sign. The density-twisted global obstruction is `Hⁿ(E;π^*o_M)`. For a vector bundle, prove that its zero section and fiberwise contraction induce the comparison with `Hⁿ(M;o_M)`; for other contractible fibers, construct the requisite homotopy-equivalence comparison before using the base obstruction. Do not replace the twisted cohomology by ordinary de Rham cohomology on nonorientable M. For the separate untwisted top-form complex, state the corresponding `Hⁿ_dR(E)` obstruction only on its own carrier.

For even real fields the Euler expression is `E_a(L)=Σ_I (−D)_I(∂L/∂u^a_I)`. For a complex field use its underlying real field pair; where the source varies `ψ, ψ̄` independently, prove the equivalent Wirtinger equations for a real density modulo a horizontal divergence. For LVF3.FiniteDirac's flat non-Hermitian Dirac density, prove its explicit `Re L=L+d_HB` identity below. For LVF6.GlobalDirac retain the independent metric-compatible spin connection and use its explicitly symmetrized real action; the comparison with the unsymmetrized density includes the specified torsion-trace/density term and is a pure divergence only under the stated vanishing condition. For odd fields fix the coefficient algebra `C∞(even jets)⊗Λ(odd jet coordinates)` at each finite order, left/right derivatives, and the bigraded Koszul sign (including the `(-1)^(pq+ab)` convention when bidegrees are used). Odd first variation is an algebraic identity with Grassmann-valued variation parameters; do not apply the real-valued fundamental lemma or speak of characteristic-zero coefficients of a real algebra. Prove chart independence, `E∘d_H=0`, and the Euler chain rule through the algebraic interior Euler projection over this coefficient algebra (`I²=I`, `I∘d_H=0`, `E=I∘d_V`), not by the real fundamental lemma. Pin the graded involution and reversal rule, including `(θ₁θ₂)^*=θ₂^*θ₁^*`, before taking real parts of odd Dirac densities. Distinguish commuting spinors from Grassmann-valued fields.

**Pairing and fermion conventions.** The Euler/source-form pairing is the bilinear
vertical-dual evaluation, with no complex conjugation; complex fields are first real pairs,
and Wirtinger equations use independent ψ and ψ̄ slots. For a nondegenerate Hermitian bundle pairing use
`h(s,t)=s†Ht`, conjugate-linear in s and linear in t; its Hermitian adjoint is a separate
comparison with the bilinear Euler transpose. For a homogeneous graded operator a of parity
|a|, define its supertranspose by `B(au,v)=(-1)^(|a||u|) B(u,a^st v)` for homogeneous u.
Base total derivatives are even. For odd algebraic coordinates use left derivatives defined
by `δF=Σ δu^a (∂^L F/∂u^a)` and right derivatives by
`δF=Σ (∂^R F/∂u^a) δu^a`; convert by the fixed Koszul rule. For an even density the
left and right odd Euler coefficients differ by the sign `(-1)^|u^a|`.
The source's classical Dirac example below uses commuting complex spinors. Its separate
Grassmann-valued extension uses the already declared exterior coefficient algebra and
reversal involution; it retains the same even phase transformations, gamma matrices and
ordered bilinears, with graded integration by parts and right odd canonical momenta.

## Layer 1: jet-local differential algebra

### 1.1 General jets and holonomic prolongation

Construct `J^rE` from equivalence classes of local smooth sections at x: two
sections have the same value and the same symmetric derivatives through order r
in a bundle chart. Prove independence of base and fiber charts using the full
chain rule, including nonlinear fiber-coordinate changes depending on x.
Build the smooth finite-dimensional bundle charts from these derivative tuples,
their Faà di Bruno transitions and cocycles. Prove `J^0E=E`, smooth surjective
truncations, their composition laws and compatibility with restriction and
smooth bundle isomorphisms. For r≥1, prove `J^rE→J^(r−1)E` is an affine bundle
modeled on the pullback of `Sym^r(T*M)⊗VE`; the vertical tangent is taken at the
underlying field value in E. The top-order difference of two jets is this tensor,
while lower-order nonlinear terms are fixed. No vector-space structure or
canonical zero jet is imposed on a general fiber bundle. A connection gives a
first-jet splitting; prove its transformation and difference laws and distinguish
it from a canonical splitting. For a vector bundle prove the comparison with
P1.0's linear jet construction, its truncation sequences and differential-operator
factorization. Define holonomic prolongation `j^r s`, prove its local chain rule
and restriction identities, and characterize the contact ideal by its pullback
vanishing on every prolonged local section, with the required raised jet stage.


Use Anderson, Chapter 1 §A, for jet coordinates and prolongation; the nonlinear finite-stage chart and affine comparisons are the construction specified here.

*Needs:* smooth bundle charts; PseudodifferentialOperators P1.0 for the vector-bundle comparison.

The defining construction has the following API.

- Prove jet equivalence is chart independent, truncations compose, and every finite jet is locally realized by a smooth section.
- For positive order, identify the difference of jets over a fixed lower jet with the symmetric vertical tensor; compare prolongation, restriction and contact pullback.

**Checks.**

- For u(x)=x² at x=1, the second jet is (1,2,2) and θ₀ on its prolonged tangent is 2−2=0; on a vertical unit tangent it is 1.
- On u>0 under v=u², the jet (u,u₁,u₂)=(2,3,5) becomes (4,12,38); changing only u₂ from 5 to 6 changes v₂ by 4, not by 1.
- The section a+bx+cx²/2 has jet (a,b,c) at zero; a cutoff equal to one nearby leaves that jet unchanged. For order zero the jet is just the field value a.


### 1.2 Real descent and field evaluations

For the real/complex field correspondence, use a complex module Φ with
`StarAddMonoid Φ` and `StarModule ℂ Φ`, and its real fixed subspace `selfAdjoint Φ`.
Use the supplier's equivalence z⊗v↦z•v and inverse
x↦1⊗realPart(x)+i⊗imaginaryPart(x). Construct the functors on real modules and
complex modules with conjugation, their natural unit/counit and triangle identities,
using the native base-change conjugation law. Transport the correspondence to
polynomial field jets: extend conjugation to coefficients and generators, prove
compatibility with total derivatives, and compare real and conjugate-paired field
evaluations. No Hermitian metric is part of this correspondence.


The new assertion is categorical and polynomial-jet compatibility of the native maps, with Borcherds p.35 as the source-model comparison.

*Needs:* the real-descent and conjugation supplier contracts; tensor and symmetric algebras.

The defining construction has the following API.

- Construct natural realification/complexification functors with unit, counit and triangle identities from the supplied equivalence.
- Extend conjugation through polynomial jets and prove it commutes with total derivatives and field evaluation.

**Checks.**

- For Φ=ℂ with conjugation, 1⊗2+i⊗3 maps to 2+3i, while i⊗1 maps to i; the zero map fails the latter.
- For Φ=0, ℂ, ℂ², the real fixed ranks and complex ranks are (0,0), (1,1), (2,2); underlying real dimensions would instead be 0,2,4.
- For f(w)=2w and i⊗3, both naturality composites give 6i; conjugation gives −3i before and −6i after f.


### 1.3 Finite stages, contact forms and the locally finite-order sheaf

Build the finite-stage field algebra, horizontal/contact forms, symmetric-index operations, pullback maps, and a locally finite-order sheaf via sheafification of the filtered presheaf. Prove bounded order on compact subsets of E with the specified neighborhood hypothesis, restriction, coordinate-change, and product compatibility. Define the prolongation of sections and prove jet-surjectivity: for each `z∈J^k_xE` a local smooth section has jet z (using a trivialization and a polynomial with a bump function). Define the stagewise differentials above and prove transition compatibility, bicomplex identities, and finite stage-order estimates. Include the polynomial model using either `MvPolynomial` over the full indexed family of field-jet variables or explicit stage algebras with transition maps: a fixed finite variable set is not closed under total derivatives. Define total derivatives as derivations raising the stage, then construct the polynomial Kähler differentials and the exterior/de Rham complex as an LVF-owned layer (Mathlib’s Kähler differential carrier alone is not a de Rham complex). Map polynomial expressions into the smooth jet algebra and state precisely which identities are preserved. This is a model, not an equality of polynomial and smooth theories.


Use Anderson, Chapter 1 and Chapter 2 §B, for the bicomplex identities; finite stages and sheafification retain the explicitly stated order obligations.

*Needs:* §1.1; DifferentialGeometry Layers 0–1; native polynomial and Kähler carriers.

The defining construction has the following API.

- Prove raised-stage pullback compatibility for both differentials and their squares and anticommutator.
- Construct sheafification, products and coordinate changes; prove locally bounded order and a finite bound near each compact set under the stated neighborhood hypothesis.
- Construct the higher polynomial differential complex and its map to smooth contact forms.

**Checks.**

- For f=xu₀² at (x,u₀,u₁)=(1,2,3), Df=4+12=16. A derivative omitting the jet term gives 4.
- For f=u₀, d_Vd_Hf=−dx∧θ₁ and d_Hd_Vf=dx∧θ₁; their sum is zero. In two base dimensions d_H²u₀=(u₁₂−u₂₁)dx¹∧dx²=0.
- On disjoint base intervals escaping to infinity, nonzero bump multiples χ_k u_k require orders 1,2,3,…; each compact meets finitely many. A global uniform bound would fail.
- Under x↦−x, dx changes to −dx and the positive density is unchanged; the orientation twist contributes the second minus sign.


### 1.4 Polynomial generators, completion and differential comparison

**LVF1.SourcePolynomialComparison — real form, formal series and the course's two differentials.** In the source's affine-base polynomial model, Φ is the finite-dimensional complex space of **field generators**, with conjugate-linear involution c. Put W=fix(c). A real classical field is a real-linear evaluation `W→C∞(ℝ^d,ℝ)`, equivalently a section of `ℝ^d×W*`; it is not a W-valued field under this generator convention. Fix complex coefficients for the source algebra: use `Sym_ℂ(⊕_(0≤k≤r) Sym^k(T_ℂ)⊗Φ)` at jet order r, where T is the constant translation space, and compare it with the complexification of the real polynomial algebra on the dual of the real W*-valued jet space. The symmetric differential-operator generators act by total derivations, not as extra scalar coefficients. All these tensors are over the stated scalar field.

For `e:ℂ⊗[ℝ]W≃ₗ[ℂ]Φ`, `e(z⊗w)=zw`, prove `c∘e=e∘tmulConj`, first on pure tensors and then by tensor induction. Construct the unit/counit comparisons, naturality for real-linear maps and conjugation-preserving complex-linear maps, and both inverse identities; the target is the functorial polynomial-jet comparison. Transport them to the symmetric jet-generator algebra and its field evaluations. Constant vector fields generate T; all smooth vector fields form a larger coefficient module.

For the p.35 formal-series remark, restrict to this polynomial linear-field model, or its vector-bundle specialization with fibre-linear transition maps, and complete at its zero-jet section in the field-degree filtration at each finite jet stage. Fibre-linear transitions, including their base derivatives, preserve this filtration; general nonlinear fibre coordinates need not. This completion is not asserted for LVF1’s arbitrary nonlinear field bundle. Prove the degree-k product coefficient is the finite sum over degree splits and that total derivatives preserve this filtration while raising jet order by at most one, giving continuous coefficientwise maps to the next-stage completion. Extend the finite-stage first-variation/Euler identities coefficientwise: a field partial derivative lowers the filtration by one, total derivatives preserve it, and the Euler expression uses the stated raised jet stage. Prove these continuity/filtration shifts before using the formal identities. Keep a smooth base-coefficient algebra and its base derivatives when potentials depend on position. Formal evaluation means a formal coefficient identity or evaluation in a nilpotent target; evaluation as an actual smooth function requires a separately stated convergence hypothesis. Consume the existing odd-jet involution and bigraded sign conventions for the fermionic extension.

For p.49 use the relative polynomial Kähler complex over the base coefficients, with the independent symmetric jet generators and the lifted commuting total derivatives. Denote its vertical differential by `d_alg`; its full exterior algebra and `d_alg²=0` are part of LVF1, beyond the native degree-one Kähler module. In the source's affine coordinate chart, α carries all smooth base coefficients. In its vertical-first notation use `α∈Ω_alg^q` and a **constant-coefficient** `β∈Λ^p((ℝ^d)*)`, tensored over ℂ after complexification, and put `D_H⁰(α⊗β)=Σ_μD_μα⊗(dx^μ∧β)`. Prove `(D_H⁰)²=0` and `d_alg D_H⁰=D_H⁰ d_alg`. Under the contact substitution `d_alg u_I↦θ_I` and vertical-first wedge map `α⊗β↦α∧β`, prove the actual LVF horizontal differential is `d_H=(-1)^qD_H⁰`, while `d_V=d_alg`. Thus `d_V+d_H` squares to zero and the comparison has exactly the bicomplex signs fixed above. For the horizontal-first map `α⊗β↦β∧α=(-1)^(pq)α∧β`, prove instead `d_H=D_H⁰`, `d_V=(-1)^p d_alg`, and the corresponding signed total formula. Horizontal constant forms have field parity zero, so the same displayed bidegree signs hold for odd generators under the pinned `(-1)^(pq+ab)` braiding; their field parity signs enter the vertical coefficient algebra. This supplies the source's double-differential comparison without assuming that two unsigned commuting differentials anticommute.


These are the polynomial/formal comparisons to Borcherds pp.35 and 49; the sign comparison also follows from Anderson, Chapter 1, on the declared wedge order.

*Needs:* §§1.1–1.3; native symmetric algebra, Kähler derivation and conjugation.

The defining construction has the following API.

- Compare field generators with the dual-valued field evaluations, including real forms.
- Construct the zero-section degree completion for fibre-linear transitions; prove finite convolution, continuity and the derivative filtration shifts.
- Identify both wedge-order conventions with the signed horizontal and vertical differential.

**Checks.**

- For W=ℝ² and evaluation (2,3), e₁ maps to 2, e₂ to 3 and 2e₁ to 4; values are covectors on W.
- For (1+u+u²+…)(1−u), degree zero is 1 and every positive-degree coefficient is 1−1=0. For ε²=0 the series gives 1+ε; at u=2 its partial sums 1,3,7 diverge.
- D(u₀²)=2u₀u₁ has degree two, whereas ∂u₀(u₀²)=2u₀ has degree one. Translation u↦u+1 sends u to an expression with constant term 1 and does not preserve the zero-section filtration.
- For α=d_alg u₀ and q=1, vertical-first D_H⁰ gives θ₁∧dx=−dx∧θ₁; multiplying by −1 gives d_Hθ₀. For p=1, d_V(u₀dx)=−dx∧θ₀ fixes the horizontal-first sign.


### Examples

The nonlinear change v=u², the compact-order example and the formal nilpotent evaluation distinguish the three jet carriers.

### Dependencies

§§1.1–1.4; DifferentialGeometry Layers 0–2; SmoothBundlesConnections Layer 2; PseudodifferentialOperators P1.0; native real descent and polynomial algebra.

## Layer 2: first variation and Euler operator

### 2.1 Euler source, first variation and Lepage equivalents

For order-r `L`, define the first variation density and the section `E(L)∈V(E)^*⊗Density(M)` using repeated finite multi-index integration by parts. Prove the order bound `ord E(L)≤2r`. Prove the coordinate identity

`δL = ⟨E(L),δu⟩ + d_H Θ_L`,

where each term is a density-valued horizontal n-form; keep the integral/action equation separate and add compact support or boundary integrals only when used. Boundary terms are local choices; compute their overlap and improvement law and construct a global first-variation boundary form (Anderson, §5A, Corollary 5.3, printed p.197). Define a Lepage equivalent ρ as an n-form on a specified finite jet stage (or locally finite-order carrier) whose horizontalization is λ and whose one-contact component of dρ is the Euler source form. Construct it globally and prove gluing, the contact-component identities and explicit order bounds (Anderson, §5A, Corollary 5.5, printed p.200; the finite-order bounds are the LVF extension). Give the canonical first-order Poincaré–Cartan form on `J¹E` and its contact structure. Distinguish this full Lepage class from the boundary form `Θ∈Ω^{n−1,1}` in the first-variation identity. In the locally finite-order boundary-form class, local positive-contact exactness makes Θ unique for n=1 and gives the ambiguity `Θ↦Θ+d_Hη`, `η∈Ω^{n−2,1}`, for n≥2, already for first-order L when no order restriction is imposed. In base dimension n=1 an n-form has no two-contact component: in this full Lepage class, the difference is a `(0,1)`-form with zero d_H, so positive-contact exactness at horizontal degree zero gives uniqueness. For n≥2, adding an n-form of contact degree at least two also preserves the defining horizontal and one-contact components. State uniqueness of any selected finite-order/contact-normalized representative within its explicitly defined class, and derive it from the coefficient identities.


The global locators are Anderson, §5A, Corollaries 5.3 and 5.5, pp.197 and 200.

*Needs:* Layer 1; finite integration by parts; DifferentialGeometry Layers 0–1.

The defining construction has the following API.

- Construct the density-dual Euler source of order at most 2r and its first-variation boundary form.
- Prove horizontalization and one-contact identities for a global Lepage equivalent, the n=1 uniqueness and the stated higher-contact ambiguities.

**Checks.**

- For L=u₁²/2, E=−u₂ and D(u₁δu)=u₂δu+u₁δu₁, so Eδu+D(u₁δu)=u₁δu₁.
- For L=u₂²/2, E=D²u₂=u₄ and the order is 4=2r; a first-order formula would give zero.
- For n=1 and L=u₁²/2, the Lepage form is u₁du−u₁²dx/2 and its horizontalization is u₁²dx/2. In n=2 the addition θ¹∧θ² has zero horizontal and one-contact derivative components, excluding unrestricted uniqueness.


### 2.2 Source-form uniqueness and local homotopies

For even commuting fields, apply `IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero` to locally integrable coefficients in each open frame domain. For continuous coefficients and a positive smooth density, full support upgrades almost-everywhere vanishing to pointwise vanishing; prove the bundle/source-form adapter using arbitrary compactly supported smooth tests. Prove uniqueness of source forms from that lemma and jet-surjectivity; use uniqueness for chart independence, `E(d_HB)=0`, and the Euler chain rule. For odd fields use the algebraic interior-Euler argument specified above instead. For the local converse, state the horizontal homotopy with both bidegrees. On a local bundle trivialization restricted to a star-shaped base ball and a star-shaped fiber-coordinate patch, and for **positive contact degree** `q≥1`, the horizontal rows are locally exact below top degree: for `0≤p<n`, `h_H^{p+1,q}d_H+d_Hh_H^{p,q}=id`. At `p=0` this formula is valid because `q≥1`; do not extend it to the unaugmented zero-contact row, where `d_H`-closed horizontal functions include constants and the row begins with `ℝ→Ω^{0,0}`. At top horizontal degree, use the augmented contact row `Ω^{n−1,q}→Ω^{n,q}→F_q→0`: `ω=I_q(ω)+d_H h_H^{n,q}ω`, with `I_q²=I_q`, `I_q d_H=0`, and `F_q=im I_q`. Thus `ker I_q=im d_H` at top degree; do not say the unaugmented top contact row is acyclic. For zero contact degree, the top row is augmented by the Euler operator `E:Ω^{n,0}→F₁`, with `E∘d_H=0`; on these star-shaped total-space patches and for `n>0`, `ker E=im d_H`. Its bottom augmentation is the locally constant functions. In contact degree one, the interior Euler projection `I₁:Ω^{n,1}→F₁` has image the source forms and `E=I₁∘d_V`. On such a fiber patch, choose its center and the vertical-fiber scaling cylinder `s:[0,1]×J→J`; global scaling of a general fiber bundle is not assumed. Define `Kω=∫₀¹ι_(∂t)s*ωdt` and prove `d_VK+Kd_V=id−s₀*` and `Kd_H=−d_HK`. Combine this with the base radial homotopy on a star-shaped coordinate ball to prove `E(L)=0 ⇒ L=L₀(x)+d_HB`; for n>0, `L₀` is locally exact, while n=0 is separately stated.


Use Anderson, §2B, Definition 2.11, Theorem 2.12 and Corollary 2.13(i), pp.44–49; §4A, Propositions 4.1–4.3, pp.114–115.

*Needs:* §2.1; Layer 1 jet-surjectivity; the native test theorem; DifferentialGeometry homotopy integration.

The defining construction has the following API.

- Upgrade almost-everywhere vanishing to pointwise source uniqueness under continuity and a full-support positive density.
- Construct the positive-contact horizontal homotopy and interior Euler projection, with top-degree augmentation.
- Construct vertical scaling only on a star-shaped fibre patch; prove its homotopy identity and signed horizontal commutation.

**Checks.**

- A coefficient f=1 against a nonnegative smooth compact test of integral 1 gives 1, while f=0 gives 0 for every test.
- For L=u₀²u₁, E=2u₀u₁−D(u₀²)=0; for L=u₀, E=1, so the entire image of E is not an equation ideal.
- For q=0, d_H1=0 but id(1)=1; the unaugmented horizontal homotopy cannot hold there. For Kdu=u, d_VKdu=du while both sides of id−s₀* on 1 are zero.


### 2.3 Global variational cohomology and density twisting

Globalize on the locally finite-order sheaf on E using these total-space patches. For `q≥1`, prove exactness of the contact row through its image `F_q=im I_q`, including `ker I_q=im d_H` at top degree. For `q=0`, the Euler–Lagrange complex is `ℝ→Ω^{0,0}→⋯→Ω^{n,0}→F₁→F₂→⋯`, where the next map `F₁→F₂` is the Helmholtz operator. Prove exactness through `Ω^{n,0}` (`ker E=im d_H` locally); do not assert `E:Ω^{n,0}→F₁` is onto, since Helmholtz conditions make its image proper. Prove the relevant sheaves fine and the asserted rows exact before using fine-sheaf acyclicity; fineness alone does not make an unaugmented complex exact. Use a global Lepage construction and [SmoothBundlesConnections B6.0–B6.1](../SmoothBundlesConnections/README.md#layer-6-circle-bundles-integral-classes-and-flat-ambiguity)'s locally finite good covers and Čech–de Rham double complex `D=δ+(-1)^p d`. Keep two global complexes separate. For the untwisted complex on a fiber bundle `π:E→M`, horizontal cohomology below top degree is `H^p_dR(E)` and the Euler–Lagrange complex has top variational cohomology `ker(E:Ω^{n,0}→F₁)/im(d_H:Ω^{n−1,0}→Ω^{n,0})≅H^n_{dR}(E)`; the raw quotient `Ω^{n,0}/im d_H` is not this cohomology (Anderson, §5A, Theorem 5.9, printed pp.203–204, interpreted using its Euler-augmented complex (5.25)). For density-valued Lagrangians and currents on an unoriented base, use the orientation-local-system complex twisted by `π^*o_M`; its horizontal cohomology below top degree is `H^p(E;π^*o_M)` and its top variational cohomology is `H^n(E;π^*o_M)`, which for a vector bundle is `H^n(M;o_M)`. On an oriented base the selected orientation trivializes the twist and recovers the untwisted statement. The density-twisted Čech–de Rham comparison is an LVF-owned local-system construction; B6.1 only supplies the constant-coefficient good-cover complex. In both carriers the top obstruction need not vanish. For positive-contact augmented rows, prove exactness at every term including `ker I_q` in top degree, then use the specified locally finite sheaf hypotheses to globalize. Give the mapping-cone/open-pair formulation when relative boundary data are used; do not identify relative forms with a kernel for arbitrary open pairs.


Use Anderson, §5A, Theorem 5.1, p.191 and Theorem 5.9, pp.203–204; orientation twisting and the locally finite-order comparison are the stated LVF extensions.

*Needs:* §2.2; Layer 1 sheafification; DifferentialGeometry Layer 6; SmoothBundlesConnections B6.0–B6.1.

The defining construction has the following API.

- Construct the Euler-augmented complex and its untwisted de Rham comparison through top degree.
- Construct the orientation-local-system comparison and mapping-cone relative version with its boundary maps; prove zero-section comparison for vector bundles.

**Checks.**

- On E=S¹×ℝ, λ=dθ has E(λ)=0 and integral 2π; a globally exact current has integral zero, so the obstruction is nonzero.
- For λ=u₀dθ, E(λ)=1: its class in the raw quotient by divergences is not a class in ker E/im d_H.
- Under orientation reversal in dimension one, both dx and the orientation generator change sign, so their product is unchanged. Omitting the twist gives −dx instead.


### 2.4 Polynomial nonlinearity comparison

**LVF2.SourceNonlinearityQualification.** For the p.37 free/nonlinear shorthand, in the polynomial linear-field or vector-bundle model with fibre-linear transitions, prove degree at most two in the field-jet variables gives an affine-linear Euler expression; it is homogeneous linear only after eliminating its linear-source term. Degree greater than two alone does not imply a nonlinear Euler expression: `u²D₁u=D₁(u³/3)` has zero Euler operator. Compute the actual quartic interaction's cubic term separately in the Source scope and boundaries calculations below. These qualifications do not change any physical massive sign or normalization.


This qualifies Borcherds p.37 using the Euler formula of §2.1.

*Needs:* §2.1 and the fibre-linear polynomial model of §1.4.

The defining construction has the following API.

- Prove degree at most two gives an affine-linear Euler expression and identify its linear-source term.
- Distinguish nonlinear density from nonlinear Euler expression by calculating the actual latter.

**Checks.**

- E(u²/2)=u is homogeneous linear; E(u²/2+3u)=u+3 is affine, not homogeneous.
- E(u²u₁)=2uu₁−D(u²)=0 despite cubic degree.
- E(−λu⁴/24)=−λu³/6, giving −4 when λ=3,u=2.


### Examples

The order-two density u₂²/2, the circle period and the n=1 Lepage form distinguish general variation from first-order coordinate calculations.

### Dependencies

Layer 1; DifferentialGeometry Layers 5–6; SmoothBundlesConnections B6.0–B6.1; the native analytic test theorem.

## Layer 3: formal adjoints, field redefinitions, and models

### 3.1 Jet-coefficient transpose and differential redefinition

**LVF3.FormalAdjoints — density-dual and graded jet-coefficient transpose.**

For `A=Σ_I a_I D_I` between finite-rank bundles, use the canonical density-dual
transpose `A^t=Σ_I(−D)_I∘a_I^T` in a frame with coordinate density dx, with the
coefficient transpose inside each composition. This is the bilinear transpose used
in the Euler pullback. A specified positive density ρdx and invertible Hermitian matrices H_E,H_F give
the separate Hermitian adjoint
`A†=ρ⁻¹H_E⁻¹ Σ_I(−D)_I∘(ρ overline(a_I)^T H_F)`.
Writing `b_E(s)=ρ s†H_E` for the conjugate-linear identification `Γ(E)→Γ(E*⊗Dens)` defined by the Hermitian pairing and density (and `b_F` likewise), prove the adapter `A†=b_E⁻¹∘A^t∘b_F`; expanding it gives the displayed formula. The intrinsic `A^t` is the operator acting on density-valued Euler sources; `A†` is used only after these identifications.
Prove this Green identity before transporting to bundle coordinates; derivative terms
of a variable density/pairing are retained. With constant unit-density/pairing frames
it reduces to the familiar coefficient Hermitian transpose inside the same composition.
Use the pinned graded transpose for odd coefficients. For smooth base-coefficient operators, prove that the bilinear density-dual transpose agrees with P1.0's density transpose and that A† agrees with P1.0's metric/density formal adjoint under the same Hermitian pairings and positive density. These are comparisons to P1.0's two existing operations, not new generic adjoint owners. For jet-dependent coefficients, evaluate on a smooth section and prove both comparisons using the total-derivative chain rule and Green identities against compactly supported test sections, retaining all derivatives of coefficients, density and pairing. Use jet-surjectivity and source-form uniqueness to turn equality on all sections into a jet identity. For finite-order `v=ψ(j^s u)`, define its linearization `ℓ_ψ`; prove `E_u(L∘j^rψ)=ℓ_ψ^t(E_v(L)∘j^kψ)` with the density-dual transpose `ℓ_ψ^t` acting on the density-valued Euler source, with k=2r, a valid order bound for E_v(L), and the derived prolongation bound. A conservative bound is `2r+2s`: composition with ψ raises the order-2r Euler expression by s, then the order-s transpose raises it by s again; sharpen only with proof. A pointwise Jacobian is only order zero. If ψ has a finite-order differential inverse, prove equivalence of stationary equations;
otherwise claim only the pullback identity unless an explicit injectivity domain is supplied.
For the example on ℝ×Y, `v=u+αD₁u` with a nonzero real constant α, `ℓ=1+αD₁` and `ℓ^t=1−αD₁`.
On all smooth fields this is a noninvertible example: ℓ has kernel
`c(x′)exp(−x₁/α)` and `ℓ^t` has kernel `c(x′)exp(x₁/α)`, so the formal inverse
Σ_(n≥0)(−αD₁)^n is not a finite-order differential inverse. In particular
`L(v,x)=exp(x₁/α)v` has `E_v(L)=exp(x₁/α)` but `E_u(L∘ψ)=0`.
For a field u define `q_u=E_v(L)∘j^{2r}ψ` evaluated along the prolonged u;
this is the Euler expression of L composed with the differential substitution,
not the Euler expression of the pulled-back density. The chain rule gives
`E_u(L∘j^rψ)(u)=(1−αD₁)q_u`. If this left side is0 and q_u tends to0
at both x₁ ends for every fixed transverse x′, then
`q_u∈ker ℓ^t={c(x′)exp(x₁/α)}` and the decay forces q_u=0.
Conversely q_u=0 implies the left side is0 without decay. Thus on this
explicit q_u-decay domain the stationary equations are equivalent at the
corresponding fields. At α=0 the map is the identity. Keep `v=u²` as a separate
nonlinear example: its transpose factor2u loses invertibility at u=0, while a fixed
nonzero-sign branch has a local order-zero inverse.

Use Anderson, §2B, first variation and interior Euler projection; compare the integration-by-parts transpose with Barnich–Fulp–Lada–Stasheff, §3.2, equations (25)–(26), p.16.

*Needs:* Layers 1–2; PseudodifferentialOperators P1.0.

The construction has the following API.

- Construct the density-dual transpose and Green current, then compare the separate Hermitian adjoint using the actual density and pairing.
- Construct the linearization of a differential substitution; prove the Euler chain rule with order at most 2r+2s and the stationary converse under an inverse or the stated decay condition.

**Checks.**

- For A=xD, Aᵗ1=−D(x)=−1; moving x outside the derivative would give 0.
- For A=D, ρ=e^x and H=1, A†1=−e^(−x)D(e^x)=−1; the unit-density value is 0.
- For v=u+u′ and L=e^xv, E_v=e^x but E_u=(1−D)e^x=0. The kernel ce^x decays at both ends only for c=0.
- For v=u² and L=v, E_u=2u vanishes at u=0 although E_v=1; this excludes a stationary converse across the singular point.


### 3.2 Model equations and cyclic solution modules

Give complete coordinate calculations for the vibrating string with fixed-endpoint variations, real Lorentzian Klein–Gordon field, polynomial scalar interaction, complex scalar, first-order Abelian gauge potential with `F=dA`, and an odd quadratic model checking left/right signs. Compare the one-dimensional mechanics case with [IntegrableSystems I3](../SymplecticGeometry/IntegrableSystems/README.md#i3-hamiltonian-and-lagrangian-mechanics), which owns particle mechanics. LVF owns this comparison for arbitrary smooth finite-dimensional configuration manifolds Q, first-order time-dependent Lagrangians and fixed-endpoint variations: identify the density-valued jet Euler expression and endpoint term with I3's intrinsic Euler–Lagrange and Cartan-form formulas. Compare its quasi-invariant current with `⟨FL,ξ_Q⟩−B_ξ`, retaining the regular/local versus hyperregular/global Legendre hypotheses; no regularity assumption is needed for the first-variation comparison itself. Include Borcherds' Ω(V)/Kähler-differential current calculation, Lagrangians modulo divergences, current ambiguity by `d` of an `(n−2)`-form, and Stokes charge conservation. Define the Euler–Lagrange differential ideal and solution homomorphisms commuting with total derivatives; state its relation to the polynomial model.

**LVF3.SourceCyclicODE — smooth cyclic-module comparison.** For the p.40 linear analogy, additionally prove the exact elementary cyclic-module theorem. For a unital complex algebra A, P∈A and a left A-module N, evaluation on the class of 1 gives the natural ℂ-linear bijection `Hom_A(A/(A·P),N)≃{u∈N:P·u=0}`. The kernel is taken as a complex vector subspace, which need not be A-stable. Here A·P is a left ideal and the quotient is a left module; the inverse sends u to `[a]↦a·u`. Prove well-definedness, naturality and both inverse identities. Realize the displayed ODE on `N=C∞(ℝ,ℂ)` using multiplication X by x and differentiation D, with `DX−XD=1`, and the concrete unital operator algebra they generate in `End_ℂ(N)`. For `P=XD²+D+X`, prove its action is `x f″+f′+xf`, so the cyclic-module bijection is precisely the smooth solution correspondence. Continuous functions alone do not form this differentiation module. The statement does not require a holonomic classification or an identification with a universal Weyl algebra. For the nonlinear comparison retain the separate differential-algebra evaluation theorem and the fixed prolonged Euler ideal `I_∞(L)=(D_I E_a(L))`; the image of the Euler operator on every possible density is not this ideal (`E_a(u^a)=1`).

The scalar/ODE comparisons are Borcherds pp.37–40; the cyclic bijection follows directly from the stated left-module universal property.

*Needs:* §3.1; IntegrableSystems Layer 3; native module quotients; the prolonged Euler ideal of Layer 2.

The construction has the following API.

- Compare mechanics first variation and endpoint terms on arbitrary configuration manifolds, with regularity required only for Legendre inversion.
- Construct the cyclic-module solution bijection, its inverse and naturality; compare smooth differential-operator actions and nonlinear solution homomorphisms.

**Checks.**

- For the oscillator, m=2,u=1,u₂=6 gives E=−(4+6)=−10. For the two-coordinate Klein–Gordon check, m=2,u=3,u₀₀=7,u₁₁=2 gives E=−7+2−12=−17.
- For P=0 the cyclic Hom space is N, and for P=1 both the quotient and kernel are zero. These distinguish the left ideal A·P from a two-sided quotient.
- In A=M₂(ℂ), P=diag(1,0), the vector e₂ is killed by P but e₁₂e₂=e₁ is not; the kernel is not an A-submodule.
- For f=x², (XD²+D+X)f=2x+2x+x³=4x+x³, equal to 5 at x=1; (DX−XD)f=f.


### 3.3 Cauchy phase bundles and admissible domains

**LVF3.CauchyPhase — classical Cauchy data and domains.** Before the field Hamiltonians and canonical generators below, construct their classical functional carrier here. Fix a smooth Hausdorff second-countable spatial manifold Σ of finite dimension, and a smooth finite-dimensional configuration bundle `E_Σ→Σ`. A time-dependent model supplies its actual product/slicing `I×Σ` and jet/velocity comparison; no Cauchy slicing of an arbitrary Lorentzian spacetime is presumed. Write `Dens_Σ` for the density line. The phase bundle over `E_Σ` is `P_Σ=V*E_Σ⊗π_E*Dens_Σ`; a phase section consists of a smooth field q and a smooth vertical-covector-density momentum p along q. Construct its manifold-fibre bundle charts, coordinate changes and restriction/pullback laws from LVF1 and SBC. In field coordinates its tautological vertical one-form is `θ=p_a δq^a`, with values in the pulled-back density line. Construct `ω=−d_vert θ`, the fibrewise nondegenerate density-valued two-form whose coordinate expression is `δq^a∧δp_a`. Prove invariance under base-dependent nonlinear field coordinates, including the inhomogeneous momentum-variation terms. Its inverse identifies vertical covector densities with vertical phase vectors without a metric on the fields. All differential statements use actual finite-dimensional phase-bundle jets and smooth finite-parameter families of sections, with their support bounds; no strong symplectic form or unrestricted inverse on a manifold of all smooth functionals is assumed.

For an affine configuration bundle, in particular `Conn(P)` on a fixed principal bundle, use its actual affine model and dual-density momenta. A reference connection gives affine coordinates; construct the cotangent translation between any two references and prove preservation of θ, ω, functional derivatives and brackets. For a nonlinear configuration bundle use the cotangent coordinate changes above, and local-addition charts around a reference section when differentiating section families. These charts have arbitrary compactly supported vertical test directions. A vector-space structure or global zero field is not imposed on a general configuration bundle.

Keep three explicit domains and their comparisons. **(i)** For closed Σ, including a spatial three-torus, all smooth phase sections and finite-order smooth density integrands are integrable; parameter differentiation is justified on compact parameter sets by compactness and the relevant jet bounds. Periodicity means smooth sections on that torus, with the induced periodic kernels. **(ii)** On noncompact Σ choose a smooth reference phase section s₀. The compact-perturbation domain consists of sections equal to s₀ off some compact set, with smooth finite-parameter families equal to s₀ off one common compact on each compact parameter neighborhood. A background-normalized local density h satisfies `h(j^r s₀)=0` outside a fixed compact set and both components of its intrinsic Euler covector density at s₀ vanish outside a fixed compact set. These are explicit jet/equality conditions, not a definition saying that its bracket works. They imply finite integrals and compactly supported Hamiltonian variations on this domain; prove those consequences by locality. Densities with fixed compact spatial coefficient support are an initial full class, but not the only one. Integrability alone is insufficient: `∫q` on compactly supported fields has derivative1 and generates a noncompact momentum shift. It is not in this noncompact admissible Hamiltonian class unless it is smeared with supported coefficients. Constant background actions are treated by subtracting the reference value on the actual density carrier, not by taking the difference of divergent integrals.

**(iii)** Construct the decay/flux branch used by the flat scalar/Maxwell models on ℝ³ separately. Fix an exterior trivialization of the actual vector/affine phase bundle and a smooth reference with specified asymptotic electric flux. The perturbations and all their spatial derivatives are Schwartz in those coordinates; smooth parameter families have locally uniform Schwartz seminorm bounds. Prove chart/reference comparisons when their transition derivatives and inverse derivatives have the stated polynomial bounds; do not assert that an arbitrary nonlinear smooth fibre change preserves a Schwartz class. For a finite-order density h impose the background normalization and zero Euler-covector conditions outside a compact set above, and polynomial bounds in x on every differentiated coefficient on bounded perturbation-jet ranges, with polynomial growth in the perturbation jets. Prove that its evaluated density and Euler covectors are integrable and Schwartz relative to the reference, and that its Hamiltonian vector field and bracket preserve this domain. Compact perturbations embed in it. Local smooth potentials without these growth bounds retain the compact/compact-perturbation variational theory; no decay Hamiltonian is asserted solely from their local smoothness.

For the charged Maxwell branch supply the reference data explicitly: a smooth electric background E₀ with divergence supported in a compact set, prescribed finite flux, and an exterior potential Φ₀ with `E₀+∇Φ₀=0` and `curl E₀=0` outside that set; the scalar field and its momentum vanish there. The standard Coulomb tails, smoothly extended through the interior, give the nonzero-flux examples. The total Hamiltonian uses the matching A₀ background Φ₀, so its first Euler covector vanishes on that reference outside the compact set; it does not produce an inadmissible bare E₀ momentum shift in A. Prove the actual cancellation and the polynomial bounds for the model Hamiltonians, multipliers and smeared gauge generators before applying this domain theorem. If a reference is time dependent, include the explicit coordinate-transport term in the evolution and construct the corresponding normalized Hamiltonian; changing the reference is not an equality of bare Hamiltonians. Gauss restricts the allowed charged data, but is not imposed before constructing the ambient functional bracket. Rapidly decaying perturbations preserve the selected asymptotic flux. Different flux sectors and boundary charges are kept distinct, rather than forcing all electric data to have compact support or zero charge.

For compact Σ with smooth boundary construct a full explicit boundary branch on all smooth phase sections: fix a collar and take density integrands independent of every positive-order phase jet on that collar. Spatially differentiated densities supported away from the collar and arbitrary order-zero collar densities belong to this class. Prove zero first-variation boundary term, closure of the canonical bracket and smooth tangent variations on this unrestricted phase domain; in the collar the bracket is the pointwise order-zero bracket. Also construct the support-relative branch with variations and Hamiltonian vector fields zero near the boundary and its restriction to interior tests. A derivative-dependent bare Maxwell or scalar Hamiltonian at the boundary is not thereby admitted: a model using it must supply its actual trace/compatibility conditions, boundary variation and tangent closure, rather than claiming every boundary condition yields a Hamiltonian domain. Nonvanishing boundary or asymptotic gauge parameters use the full differentiable bulk-plus-charge generator constructed in CauchyConstraints below. This retains their explicit finite-boundary and flux examples without calling a nonzero boundary variation zero, and does not impose compact support on the general local variational or global stress-energy theory.

The phase construction is the vertical cotangent-density construction; the domain extensions are proved here from Layer 2 and Stokes, not inferred from a global divergence quotient. The local bracket comparison is Barnich–Fulp–Lada–Stasheff, §3.2, equation (27), p.17.

*Needs:* Layers 1–2; SmoothBundlesConnections Layers 2–4; DifferentialGeometry §5.5a density integration.

The construction has the following API.

- Construct the vertical cotangent-density phase bundle, tautological form and nondegenerate vertical two-form; prove affine-reference and nonlinear-coordinate invariance.
- Construct closed, compact-perturbation, Schwartz/flux and collar domains, with their tangent and differentiated coefficient estimates.
- Prove reference-transport comparisons, preserving the flux sector and including time-dependent transport terms.

**Checks.**

- For Q=q² on q>0 and P=p/(2q), P dQ=p dq. At q=2,p=6, Q=4,P=3/2 and dQ∧dP=dq∧dp; ignoring the q-derivative of P would spoil general variations.
- For compactly supported q on ℝ, ∫q is finite but its Euler covector is 1 everywhere and X=(0,−1) is not a compact perturbation; integrability alone fails the domain test.
- Outside a ball let Φ₀=c/r and E₀=c x/r³. Then E₀+∇Φ₀=0 and flux is 4πc; c=1 retains nonzero flux while the normalized Hamiltonian derivative vanishes on the reference.
- On [0,1], the variation of ∫q′ is δq(1)−δq(0), equal to 1 for δq=x. An order-zero collar integrand q² instead has no boundary variation.


### 3.4 Actual integral functionals and their derivative

**LVF3.CauchyFunctionals — densities, equality and spatial first variation.** On each preceding domain construct finite-order spatial jet density integrands h, evaluated integral functionals `F_h(s)=∫_Σ h(j^r s)`, their addition/scalar operations and pullback/restriction maps with the declared support, reference and boundary data. Derive spatial first variation from LVF2, not from an infinite-dimensional symplectic inverse: `dF_h(s)[v]=∫_Σ⟨E_Σ(h)(j^k s),v⟩` when the explicit boundary term vanishes. Construct the intrinsic vertical phase Euler covector density and its field-coordinate formula with a finite order bound; prove compatibility with affine/nonlinear phase charts, variation of a momentum whose base field changes, and smooth finite-parameter differentiation. For nonzero boundary terms keep the trace term as part of the derivative and determine whether it has an admitted Hamiltonian representative.

In spatial dimension zero the divergence space is zero and integration reduces to its admitted point/finite-sum carrier. For positive spatial dimension define admissible divergences by actual global spatial `(dimΣ−1)` currents on the chosen phase-jet carrier with zero boundary integral on every admitted section: compact support, boundary-zero pullback, periodicity, or the proved decay estimate supplies that condition. Stokes gives equality of functionals after adding such a divergence, with explicit boundary correction when it does not vanish. Keep the quotient of density integrands by these divergences and its map to integral functionals separate from the functional carrier, which is the image of the integral map, equivalently the quotient by equality of integrals on the actual phase domain. Prove that equality of functionals forces equality of Euler covectors on its admitted jet locus, using arbitrary compactly supported test directions, the fundamental lemma and the local realization of those jets. Consequently derivatives and Hamiltonian vectors descend to actual functionals. Do not assert that the kernel of the integral map equals all global divergences without a theorem at those precise bundle/domain/topological hypotheses. On contractible total-space patches construct the LVF2 homotopy comparison; for global or relative carriers retain its de Rham/orientation and boundary obstruction, reference normalization and any componentwise constant functional. Restricting to a Gauss constraint surface is a later operation and cannot supply the arbitrary test directions used in this argument.

Use Anderson, §5A, Theorem 5.9 for the global obstruction and Barnich–Fulp–Lada–Stasheff, §3.2, pp.15–17 for the contractible local-functional comparison.

*Needs:* §3.3; Layer 2 spatial first variation and fundamental lemma; DifferentialGeometry Stokes.

The construction has the following API.

- Construct the image of the evaluated integral map, equivalently quotient by equality on the actual phase domain, and prove derivatives descend.
- Construct the separate divergence quotient and its comparison; retain global periods, boundary traces and componentwise constants.

**Checks.**

- On a circle of length 2π, adding Dq changes the integral by 0, while adding the constant density 1 changes it by 2π despite zero Euler derivative.
- On [0,1], ∫Dq=q(1)−q(0), equal to 1 for q=x; it is not the zero functional on unrestricted boundary data.
- On a single spatial point, F(q,p)=q²/2 has derivative qδq and there is no degree-minus-one current or divergence quotient.


### 3.5 Canonical bracket, grading and multilocal algebra

**LVF3.CauchyBracket — canonical bracket and locality.** For an admissible F in the even real branch define its vertical phase vector field by `ι_(X_F)ω=dF` in the preceding density-valued variational sense. This is the pointwise finite-dimensional inverse of the Euler covector, with its tangent/support estimates proved for the chosen domain. In vector or affine coordinates it is `X_F=(δF/δp,−δF/δq)`. Define

`{F,G}=dF[X_G]=∫_Σ[(δF/δq^a)(δG/δp_a)−(δF/δp_a)(δG/δq^a)]`.

Construct the paired density contractions without multiplying two density lines; the p-derivative is a vertical field and the q-derivative its dual density. Prove independence of local representatives and charts, finite-order and domain closure, bilinearity, antisymmetry and Jacobi. In coordinates use spatial integration by parts and symmetry of the second variation with its actual support/boundary estimates; equivalently construct the closed canonical-form identity on finite-parameter variations and prove its equality to that coordinate calculation. For the convention `δ_G F={F,G}`, prove `[X_F,X_G]=−X_{ {F,G} }` with the usual vector-field commutator. Do not silently exchange this sign by using the opposite convention for Hamiltonian vectors. Prove the derivation/evolution comparison for the actual Hamiltonians and generator transformations, not a global flow-existence theorem for every local functional.

On a trivial real pair set `Q_f=∫f q`, `P_g=∫g p` with the density pairings and compatible test weights; prove `{Q_f,P_g}=∫f g`, and the two same-kind brackets are zero. Construct their bundle-valued frame-natural analogues. Define the displayed unsmeared delta relations as the distributional kernel of these smeared bilinear identities, using test densities and the periodic kernel on a torus. Point evaluation on a smooth-field carrier is not thereby given a smooth Hamiltonian vector. Prove that local integral functionals form a Lie algebra. Construct the separate algebra of finite sums and products of these functionals as actual functions on phase data, extending the bracket by the Leibniz rule; show relations between such functions are preserved by their Hamiltonian derivations. Products live in this multilocal algebra and are not asserted to be finite-order local integrals.

The parity extension uses the finite-stage exterior coefficient algebra, reversal and left/right variations already fixed above. For each pair q^a,p_a give both the same parity ε_a. Retain the right-momentum tautological order `θ=Σ p_a δq^a`; with the stated bigraded braiding derive `ω=−d_vertθ=Σ(−1)^(ε_a)δq^a∧δp_a`. Construct the even canonical bracket from that ordered variation pairing, with the coordinate formula

`{F,G}=∫_Σ Σ_a[(δ^R F/δq^a)(δ^L G/δp_a)−(−1)^(ε_a)(δ^R F/δp_a)(δ^L G/δq^a)]`.

Prove its consistency with `{q^a,p_b}=δ^a_b`, `{p_b,q^a}=−(−1)^(ε_a)δ^a_b`, the graded antisymmetry, graded Leibniz and graded Jacobi, using the specified derivative and product orders. For even Hamiltonians and gauge generators retain `δ_G F={F,G}` and prove agreement with `ι_(X_G)ω=dG`; it gives the actual right-odd momentum equations. For general homogeneous G distinguish this right bracket action from the left graded derivation `L_G(F)={G,F}`, related by ` {F,G}=−(−1)^(|F||G|)L_G(F)`. Give the corresponding parameter-parity/Koszul conversion rather than asserting the ordinary ungraded Hamiltonian-vector convention for odd generators. Extend to the density/module charts and supported finite-parameter coefficient tests. Real odd fields are not points of an ordinary real smooth manifold and do not use a real fundamental lemma in their odd coordinates; the exterior-coefficient identities and the even smooth coefficient tests supply the extension. For commuting complex fields realify first and derive the π,π̄ convention and cross brackets below from the real bracket, not by independently postulating four complex brackets.

Use Barnich–Fulp–Lada–Stasheff, §3.2, equation (27), p.17; the graded and domain-preserving extensions use the specific preceding constructions.

*Needs:* §§3.3–3.4; Layer 1 graded coefficient algebra; second variation with the declared support estimates.

The construction has the following API.

- Prove representative independence, chart/domain closure, graded antisymmetry, Leibniz and Jacobi; compare the Hamiltonian-vector commutator with its fixed sign.
- Construct smeared brackets and their distributional kernel; extend the bracket to actual finite sums/products of local functionals.

**Checks.**

- On one even phase pair, {q,p}=1 and {p,q}=−1; for one odd pair both values are 1. The opposite sign fails graded antisymmetry.
- For F=q²/2 and G=p²/2, {F,G}=qp and [X_F,X_G]=(−q,p)=−X_(qp), not X_(qp).
- On a circle of length 2π, f=2,g=3 gives {Q_f,P_g}=12π, while {Q_f,Q_g}={P_f,P_g}=0.
- The mixed second variation of (∫q)² on disjoint supports is 2(∫h)(∫k), equal to 2 for unit-integral h,k; a local integral has zero such mixed variation.


### 3.6 Primary constraints and differentiable generators

**LVF3.CauchyConstraints — actual primary and gauge interfaces.** For each singular model used, construct the actual Legendre image as a subset of its ambient phase domain, supply its primary equations and prove equality with their zero set in that model. Do not assert that the image of an arbitrary singular Legendre map is a smooth submanifold or a finite zero set. Construct the model’s differentiated constraints, vanishing ideal and Hamiltonian-derivation tangency tests. A constraint surface is not automatically a Poisson submanifold. Define the total Hamiltonian with its multiplier fields, prove preservation/secondary constraints by its derivatives and brackets, and specify changes of multiplier in time-dependent generators. Supply differentiability, support, boundary and reference comparisons before calling a displayed spatial integral a generator. For Maxwell and Yang–Mills parameters nonzero at the boundary construct the surface charge with the sign fixed by integration by parts. Prove that the bulk-plus-charge generator equals the integral of the order-zero-in-phase expression pairing momentum with the actual gauge variation (and its matter term); derivatives of the external parameter are allowed coefficients. This belongs to the unrestricted collar branch above even when the bare divergence constraint integral does not. Prove its derivative/tangent vector and compute brackets of these full differentiable generators, including the actual parameter Lie bracket and any specified boundary contribution. A surface charge alone need not be an ambient smooth Hamiltonian functional; its comparison on a constraint surface uses the constructed presymplectic/constraint interface and only a proved reduction, not an assumed Poisson-submanifold restriction. A constant-at-infinity parameter and a fixed-flux sector retain their actual surface term and decay estimates; it is not discarded by a compact-support argument.

Apply this construction to the scalar–Maxwell model below with the independent pair `(A₀,Π_(A₀))`, its primary constraint and subsequent Gauss constraint, on the full ambient phase space first. Compute the Abelian constraint bracket and full time-dependent generator and multiplier variation using CauchyBracket, then compare its transformations to LVF5's joint-parameter Noether identity. External fixed A has no dynamical Maxwell constraint imposed on it. The Dirac model application consumes the independently constructed FiniteDirac matrix/Spin data below; that application is not a premise of the generic Cauchy construction. For the commuting or Grassmann Dirac model construct independent spinor/momentum variables and the actual singular-Legendre image. Specify whether its density is the flat unsymmetrized complex density or its Hermitian real representative. On the formal complexified phase carrier compute the primary equations for independent ψ,ψ̄, including the unsymmetrized right odd `π_ψ=iψ†` convention and its conjugate-slot equation. On the real phase carrier use the real density and derive its actual primary equations separately. Construct the momentum translation induced by the time-boundary current when changing representatives, its spatial-boundary comparison and its conjugation/reversal and real-locus laws; do not reuse the unsymmetrized complex primary equations as the unchanged constraints of a different real action. Derive multiplier/consistency and the field-equation comparison on each actual carrier with the appropriate graded bracket. Do not eliminate those constraints and retain an undeclared canonical bracket on the remaining spinors; a reduced Dirac bracket requires its own constraint-matrix/inverse/domain comparison if used. CAR and quantum operator ordering remain with the named quantum consumers.

This classical Cauchy theory is owned by LVF and consumes LVF1–2, LVF3.FormalAdjoints, the actual bundle/density foundations and the stated integration estimates. It does not consume generic Noether II or later quantum constructions. Finite-dimensional particle mechanics remains with IntegrableSystems I3. The source comparison with [Barnich–Fulp–Lada–Stasheff, *The sh Lie structure of Poisson brackets in field theory*, §3.2 equation(27)](https://arxiv.org/html/hep-th/9702176v1), uses the variational-derivative bracket and descent modulo divergences only at their proved domain hypotheses; its contractible horizontal-resolution model is not an unrestricted global quotient theorem here. The later Gauss/Noether comparison and primary-constraint examples consume this constructed carrier rather than the delta notation as a premise.

The definitions follow the explicit Legendre images and Green boundary terms; compare the field-equation and gauge identities with Barnich–Brandt–Henneaux, §6.6.

*Needs:* §§3.3–3.5; the specified model Legendre maps; finite Dirac data for its spinor application.

The construction has the following API.

- Construct each model Legendre image and prove its equality with the displayed primary zero set; derive tangency, secondary constraints and multiplier variation.
- Construct full differentiable bulk-plus-charge generators with their boundary terms, and compare real versus complex Dirac primary equations by the actual momentum translation.

**Checks.**

- For L=v²/2 the Legendre image has p=v; for L=0 it has p=0 for every v. The second example admits no velocity inverse.
- For Maxwell, the momentum of A₀ is 0; preservation produces Gauss, whereas an external fixed A has no such dynamical constraint.
- For constant α on [0,1], ∫α p′−[αp]₀¹=0; p=x,α=1 gives 1−1=0. Dropping the surface term gives the wrong generator.
- For a commuting spinor, the symmetrized kinetic density has coefficients iψ̄Γ⁰/2 and −iΓ⁰ψ/2 in the two velocity slots; the unsymmetrized density has iψ̄Γ⁰ and 0.


### 3.7 Legendre interaction comparison

Include decay-at-infinity separately from compact support, with its own boundary-term hypotheses. Define the field Hamiltonian on its declared Legendre domain. A sufficient theorem for
`H_int=−L_int` is `L=L₀+L_int`, where L_int is independent of every time-derivative jet
and L₀ has an invertible Legendre map in the time velocities: π=π₀, the inverse velocity
is unchanged, and `H(φ,π)=H₀(φ,π)−L_int`. Treat higher time-derivative theories only on
their separately declared Ostrogradsky/constraint carrier. For the first-order Dirac
model use its primary-constraint Hamiltonian carrier (ordinary commuting, or right odd
momentum `π_ψ=iψ†` in the Grassmann extension), not a nonexistent invertible Legendre
map; a velocity-independent interaction leaves those kinetic constraints unchanged.
Give the counterexample `L₀=v²/2`, `L_int=g v²`, with constant g and1+2g≠0:
π=(1+2g)v and `H=π²/(2(1+2g))`, whereas `H₀−L_int` evaluated at the old inverse
v=π is `(1/2−g)π²`, generally different. Allocate the UNSW scalar-field
Hamiltonian/current/charge examples on pp.13–14 and Dirac bilinear/current examples on
pp.19–20 explicitly; no identity is asserted for arbitrary velocity dependence.

These are the stated interaction comparison and the UNSW pp.13–14 and p.41 model tests.

*Needs:* §§3.3–3.6; IntegrableSystems Layer 3 for regular finite-dimensional Legendre comparison.

The construction has the following API.

- For a velocity-independent interaction prove unchanged momenta/inverse velocities and H_int=−L_int.
- For singular kinetic actions retain the actual primary-constraint Hamiltonian and distinguish it from the regular case.

**Checks.**

- For L=v²/2−u², p=v and H=p²/2+u², so H_int=−L_int=u².
- For L=v²/2+gv² with g=1,p=3, the exact H=9/6=3/2 while substitution into H₀−L_int at v=p gives −9/2.
- At g=−1/2 the kinetic coefficient is 0 and p=0 for every velocity; the division by 1+2g is excluded.


### 3.8 Scalar electrodynamics and the gauge comparison

**LVF3.UNSW41ScalarLegendre — classical canonical comparison.** On a flat time-first Minkowski domain with `η=(+---)` and the coordinate density `dt d³x`, take a commuting complex scalar `φ=x+iy`, a real smooth electromagnetic potential with lower components A_μ, real e and m, and `D_μ=∂_μ+ieA_μ`. Initially treat A as an external background. For `L=(D₀φ)̄D₀φ−Σ_i(D_iφ)̄D_iφ−m²φ̄φ`, use the real canonical covector: if `p_x=∂L/∂dot x`, `p_y=∂L/∂dot y`, put `π=(p_x−ip_y)/2`, `π̄=(p_x+ip_y)/2`, so `π δφ+π̄ δφ̄=p_x δx+p_y δy`. Prove `π=dot φ̄−ieA₀φ̄`, `π̄=dot φ+ieA₀φ`, and invert this scalar velocity map explicitly. The Legendre density is
`H=ππ̄+ieA₀(φ̄π̄−φπ)+Σ_i(D_iφ)̄D_iφ+m²φ̄φ`.
With `L=L₀+L_int` relative to A=0 and `H₀=ππ̄+Σ_i∂_iφ̄∂_iφ+m²φ̄φ`, prove the exact identity
`H−H₀=−(L_int evaluated at dot φ=π̄ and dot φ̄=π)+e²A₀²φ̄φ`.
Here the substitution is into the interaction density alone, using the free inverse velocity map. UNSW p41's literal `H_int=−L_int` therefore needs this correction in a general background; its minimally coupled scalar interaction is velocity dependent. At A₀=0 this correction vanishes on the restricted carrier, but that is not a general gauge or sourced-Maxwell statement. Expand `L_int=−e j_free^μA_μ+e²A_μA^μφ̄φ` with `j_free^μ=i(φ̄∂^μφ−∂^μφ̄ φ)`; retain separately p41's missing i in its printed derivative bilinear.
For a dynamical Maxwell field retain its primary constraint `Π_(A₀)=0`; do not infer invertibility of the full scalar–Maxwell Legendre map from the scalar block. With lower spatial A_i and `Π_A^i=F_(0i)`, derive the canonical density and its integration-by-parts boundary term. On a spatial three-torus with periodic smooth data, or on ℝ³ with the declared compact-support/decay and boundary-flux domain, the bulk A₀ multiplier is `A₀ C`, where `C=e j_can^0−∂_iΠ_A^i` and `j_can^0=i(φ̄π̄−φπ)`. Derive the Gauss constraint `C=0` independently of LVF5. Its constrained Cauchy data must satisfy Gauss and the chosen flux conditions; on a torus the total charge is zero and harmonic modes are separate. Noncompact charged sectors require their appropriate nonzero flux at infinity, not compactly supported electric data. Define integrated Hamiltonians only when all densities and boundary terms meet the declared integrability hypotheses.
**LVF3.UNSW41GaugeComparison** consumes the earlier CauchyPhase/CauchyFunctionals/CauchyBracket/CauchyConstraints constructors and LVF5’s joint-parameter theorem; it is not a prerequisite of the generic Noether theorem. Its unsmeared bracket formulas below mean the proved smeared distribution-kernel comparisons on the actual phase domain. Pin the real canonical convention `{q,p}=1` and `δf={f,G}`. Its complex-linear extension gives `{φ(x),π(y)}={φ̄(x),π̄(y)}=δ_Σ(x,y)`, the cross brackets zero, and `{A_i(x),Π_A^j(y)}=δ_i^jδ_Σ(x,y)`; on the torus use its periodic delta. For smooth real α periodic in space, or compactly supported away from a spatial boundary so integration by parts has no charge term, prove that `G_α=−∫_Σ α C` gives `δφ=ieαφ`, `δφ̄=−ieαφ̄`, `δA_i=−∂_iα`, with `δπ=−ieαπ`, `δπ̄=ieαπ̄` and `δΠ_A^i=0`. This is the `D=∂+ieA`, `A↦A−dα`, `φ↦exp(ieα)φ` convention. The same transformation is LVF5's converted `A↦A+dε`, `φ↦exp(−ieε)φ` convention with ε=−α; equivalently its positive generator `+∫_Σ ε C` uses ε as its own parameter. For time-dependent α include the canonical pair `(A₀,Π_(A₀))`: derive `G_α^full=−∫_Σ(α C+(∂_tα)Π_(A₀))`, hence `δA₀=−∂_tα`, and `δΠ_(A₀)=0`. For `H_total=H_inv+∫_Σ(A₀ C+u Π_(A₀))`, prove the Abelian consistency identities and `δu=−∂_t²α`; this states the full time-dependent canonical flow convention. Prove the Abelian constraint brackets, preservation and differentiability of these generators on the declared domain. Gauge parameters nonzero at a spatial boundary require their own boundary charge; the bare bulk generator is not asserted there. This comparison applies to dynamical Maxwell; an external fixed A is not subjected to its Gauss constraint.
Keep any A₀=0 gauge choice and its constraint-preservation proof separate from the general singular Legendre map. RQFT9 consumes this classical comparison and owns the matched regulated action/Hamiltonian/CCR construction, quantum operator domains/order, dynamical photon/Coulomb constraints, projected contact terms and coefficientwise continuum comparison with the covariant action-derived one-photon/seagull rules; those quantum statements do not follow from this Legendre identity.

The Lorentzian Klein–Gordon model uses `η=diag(+1,−1,−1,−1)`, `□=∂₀²−Σᵢ∂ᵢ²`, and `L=( (∂₀φ)²−Σᵢ(∂ᵢφ)²−m²φ² )/2`. Under this README's convention `E(L)=∂L/∂φ−D_μ(∂L/∂(∂_μφ))`, derive `E(L)=−∂₀²φ+Σᵢ∂ᵢ²φ−m²φ`; its zero set is exactly `(□+m²)φ=0`. Borcherds p.44 uses twice this density but omits φ after m² in its final variation parentheses; derive the correct `−2δφ(□φ+m²φ)` coefficient and keep that literal omission separate. This agrees with [RelativisticQuantumFieldTheory RQFT0–RQFT1](../RelativisticQuantumFieldTheory/README.md#layer-0-conventions-test-functions-and-exact-solution-carriers), which fixes signature `(+---)` and owns the Lorentzian equation/causal Green-operator bridge. Check the pinned stress convention against this model by deriving the nonnegative energy density stated in LVF6.

The scalar comparison is UNSW p.41; its gauge-identity comparison uses Barnich–Brandt–Henneaux, §6.6, equation (6.27), p.48.

*Needs:* §§3.3–3.7; the scalar block of the Legendre map; Layer 5 only for the final Noether-II comparison.

The construction has the following API.

- Prove the complex canonical coordinate and Legendre identities, the A₀-dependent correction and the actual Gauss constraint.
- Compute the full time-dependent generator, its momentum transformations and multiplier change under the fixed gauge convention.

**Checks.**

- For p_x=2,p_y=4, π=1−2i and π̄=1+2i; with δφ=3+5i both real and complex pairings give 26.
- For φ=1,π=π̄=0,e=A₀=1 and zero spatial/mass terms, H=H₀=0 while −L_int at the free velocity is −1; the correction +1 restores equality.
- For α=t², the full primary generator gives δA₀=−2t and δu=−2; omitting the primary term would give δA₀=0.
- On a torus ∫div Π=0, so Gauss gives total charge zero; a noncompact Coulomb reference with flux 4π permits total charge 4π in the corresponding normalization.


### 3.9 Quadratic normalization and sourced Maxwell

**LVF3.Borcherds52Quadratic — operator, Euler derivative and source normalization.** In p52's flat scalar example take compactly supported smooth real φ and test variation h, or state boundary conditions making the displayed integration by parts valid. Put `P=□+m²`, `A=−P/2`, and use the source's bilinear pairing `(f,g)=∫f g d⁴x`, with no complex conjugation. Prove `S(φ)=∫((∂φ)²−m²φ²)/2=(φ,Aφ)`, formal symmetry of A on this test domain, `dS_φ(h)=2(h,Aφ)` and `E(S)=2Aφ=−Pφ`; the functional Hessian is the bilinear operator `2A=−P`. The source labels Aφ itself “Euler–Lagrange equation”: Aφ=0 has the same stationary zero set, but Aφ is half the pinned Euler coefficient. For the complex-bilinear extension retain this pairing rather than silently replacing it by a Hermitian inner product; real-valued action/real-field or realification hypotheses must be stated separately. For `S+(J,φ)` derive the Euler coefficient `2Aφ+J` and the corresponding stationary equation. RQFT5 consumes this exact quadratic/Hessian/source dictionary in its finite Gaussian formulas; RQFT6 owns any infinite-dimensional realization on its stated Green-kernel source/solution or boundary/quotient carrier. No inverse of A on all smooth fields is asserted.

**LVF3.MaxwellSourceAdapter — fixed currents and Noether-II comparison.**

For the sourced Maxwell model fix a smooth external current J and compactly supported variations of A. With density `L_J=−F_{μν}F^{μν}/4−J^μA_μ`, prove `E^ν(L_J)=∂_μF^{μν}−J^ν` in the pinned (+---) convention. For compactly supported gauge parameters χ, prove
`δ_χ S_J=∫χ ∂_μJ^μ`, hence gauge invariance for all such parameters iff the fixed
smooth external J is conserved, by the fundamental lemma. Consume LVF5's Noether-II
identity to prove the p.48 direction separately: gauge invariance of L_A up to a
divergence gives `∂_νE^ν(L_A)=0` off shell; for a coupling−A·J with J independent of A,
the A-equation `E(L_A)=J` therefore implies conservation of J. If J is a dynamical
matter current, use the full coupled LVF5 identity and its matter equations instead
of asserting off-shell conservation of that current. Derive J=0 as the source-free
specialization. UNSW p31 displays only the vacuum density but claims the sourced equation: retain that omission separately and use the derived coupling/sign. RQFT1 consumes this local variation model and owns its causal solution/constraint realization.

The source normalizations are Borcherds pp.46–48 and 52; the conservation comparison uses Barnich–Brandt–Henneaux, §6.6.

*Needs:* §3.1 and Layers 1–2; Layer 5 only for the generic Noether-II comparison.

The construction has the following API.

- Compare quadratic action, Euler coefficient and Hessian with the bilinear operator A=−(□+m²)/2.
- Derive the sourced Maxwell Euler expression, gauge variation and conservation equivalence for fixed smooth J; retain the separate coupled-matter identity.

**Checks.**

- For a unit-normalized real mode with Pφ=4φ and φ-amplitude 1, S=−2 and its amplitude derivative is −4; Aφ=−2φ is half the Euler coefficient.
- Adding a source J=3 on that mode gives Euler coefficient −4+3=−1, not −2+3=1.
- For fixed J with div J=1 and a compact χ of integral 1, δχS_J=1; for div J=0 it is 0 for every χ. This tests both directions of the conservation criterion.


### 3.10 Finite Dirac Clifford and Spin comparison

**LVF3.FiniteDirac — native Weyl carrier and pinned local variational model.**

The Lorentzian Dirac example is owned here as a finite-dimensional module and local
variational model. Consume `TauCeti.realSpinThreeOneEquivSpecialLinear`,
`TauCeti.realSpinThreeOneEquivSpecialLinear_action` and
`TauCeti.realCliffordThreeOneVectorEquivHermitian` from
`TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Real.ThreeOne` and
`TauCeti.LinearAlgebra.CliffordAlgebra.RealForm.ThreeOne`. Native coordinates v are
 time-last, `Q(v)=v₀²+v₁²+v₂²−v₃²`. Fix once
`P(x₀,x₁,x₂,x₃)=(x₃,−x₂,x₁,x₀)`: `Q(Px)=−g(x)` for time-first
`g=diag(+1,−1,−1,−1)`, and det P=−1. The native Hermitian matrix becomes
`X(x)=[[x₀+x₁,x₂−ix₃],[x₂+ix₃,x₀−x₁]]`, fixing the Pauli order
(σ₃,σ₁,σ₂), not an unspecified spatial permutation. The p107 Pauli order
(σ₁,σ₂,σ₃) uses `(y₁,y₂,y₃)=(x₂,x₃,x₁)`, an orientation-preserving spatial cycle;
the spinor-coordinate comparison with its gamma matrices is pinned below.

On the conjugate Weyl carrier S_L⊕S_R with S_L=S_R=ℂ² use `ρ_conj(A)=diag(A,bar A)`, A∈SL₂(ℂ),
and `ε=[[0,1],[−1,0]]`. Prove `ε bar(A) ε⁻¹=(A†)⁻¹`.
Under `T(l,r)=(l,εr)` put `ρ_W(A)=Tρ_conj(A)T⁻¹=diag(A,(A†)⁻¹)`; the invariant
Hermitian pairing has matrix H₀=`[[0,I],[I,0]]`; on the original coordinates it is
`T†H₀T=[[0,ε],[−ε,0]]`. First define the physical **vector** Clifford map
`C(x)=[[0,X(x)],[adj(X(x)),0]]`, with C(x)²=g(x)I and
`C(Λx)=ρ_W(A) C(x) ρ_W(A)⁻¹` for the Hermitian-congruence vector action Λ.
The acceptance definitions `timeFirstToNative`, `diracVector` and `diracWeyl`
are respectively P, the matrix C evaluated at native v=P x, and ρ_W evaluated
through the native Spin–SL₂ equivalence. The headline
`diracClifford_spin_comparison` asserts existence of a real algebra homomorphism
with the stated vector images and exact Spin restriction;
`dirac_covariance_and_pairing` asserts C(s·v)ρ_W(s)=ρ_W(s)C(v) and
ρ_W(s)†H₀ρ_W(s)=H₀ for every native Spin element and physical vector.
Their four-dimensional matrix carrier is indexed by the two Weyl summands.

Define the real-algebra Clifford representation c by `CliffordAlgebra.lift` of
`c(Px)=−iC(x)`, acting on the complex4-dimensional carrier with scalars restricted
to ℝ. Prove that its Spin restriction agrees with ρ_W through the actual native
ThreeOne equivalence (using its even-matrix/generator equations), not only that
these matrices have the required squares or implement the same vector conjugation.

The Dirac coefficients are the **dual-frame** operators
`Γ^μ=Σ_ν η^{μν}C(e_ν)`: Γ⁰=H₀ and Γ^i=−C(e_i), with
`{Γ^μ,Γ^ν}=2η^{μν}I`. Prove
`Γ^μ ρ_W(A)(Λ⁻¹)^ν_μ=ρ_W(A)Γ^ν`, the covariance identity for
`ψ'(x)=ρ_W(A)ψ(Λ⁻¹x)`. Using C(e_i) itself as the coefficient of∂_i would
conflate vector and covector indices. To compare p107's gamma blocks, use the fixed
Weyl swap U=H₀ as well as y=(x₂,x₃,x₁): `UΓ⁰U⁻¹=H₀`, and UΓ^iU⁻¹ has
the source upper-σ/lower-minus-σ block in that Pauli order. Transport the Spin
representation by the same U and coordinate isometry. All bilinears below use these
dual-frame Γ matrices and `ψ̄=ψ†Γ⁰` in T coordinates; pull back by T for the
original coordinates.

Pin `Γ⁵=iΓ⁰Γ¹Γ²Γ³=diag(I,−I)`. It squares to1 and anticommutes with every Γ^μ.
Let `b_j=Pi.single j 1` be the ordered native time-last coordinate basis;
the e_μ above remain the physical time-first basis. Define
`ω=c(b₀)c(b₁)c(b₂)c(b₃)=c(Pe₃)c(−Pe₂)c(Pe₁)c(Pe₀)`.
Then `ω=Γ⁰Γ¹Γ²Γ³`, so `Γ⁵=iω` and ω²=−1; in contrast,
`c(Pe₀)c(Pe₁)c(Pe₂)c(Pe₃)=−ω`. Under U and the stated spatial cycle,
Γ⁵ becomes `γ_phys⁵=diag(−I,I)`, derived from the four p107 gamma matrices;
p107 does not print a chirality matrix. Preserve p115's literal
`γ₅=γ₀γ₁γ₂γ₃` separately from p118's claim `γ⁵²=1`.
With the declared (+---) index lowering, that lower-index product is
`+iγ_phys⁵=diag(−iI,iI)`, whereas the upper-index product
`γ⁰γ¹γ²γ³=−iγ_phys⁵=diag(iI,−iI)`. Both unmultiplied products square to−1;
neither is the physical chirality involution without its stated phase.
These comparisons fix our index conventions without resolving any additional
source glyph uncertainty. For the commuting source model with real m use
`L_D=iψ̄Γ^μ∂_μψ−mψ̄ψ` and prove
`Re L_D=L_D−(i/2)∂_μ(ψ̄Γ^μψ)`. Its Hermitian representative is thus fixed
modulo this explicit divergence, with the bilinear Euler/Wirtinger conventions above. With Noether current `j=Θ−K`
for `δL=Eδu+∂Θ=∂K`, the phase variations
`δψ=iψ`, `δψ̄=−iψ̄` give `j_V^μ=−ψ̄Γ^μψ`.
For m=0 the axial variations are `δψ=iΓ⁵ψ`, `δψ̄=+iψ̄Γ⁵`, giving
`j_A^μ=−ψ̄Γ^μΓ⁵ψ`; prove conservation on shell. Derive the paired equations `(iΓ^μ∂_μ−m)ψ=0` and
`−i(∂_μψ̄)Γ^μ−mψ̄=0`. For m=0 define
`j_±^μ=−ψ̄Γ^μ((1±Γ⁵)/2)ψ=(j_V^μ±j_A^μ)/2`, prove conservation and
vanishing on the opposite-chirality input. Reversing the phase parameter
reverses these currents, explaining the conventional positive-current version,
including UNSW p20's positive vector-current normalization.
The separate Grassmann extension uses the same ordered bilinears and even phase
parameters with the declared graded derivative/involution rules; prove its EL,
Noether and primary-constraint comparisons, not an ungraded reuse by notation.

Consume [SpinRepresentations Layer7](../RepresentationTheory/SpinRepresentations/README.md#layer-7-real-clifford-algebras-bott-periodicity-and-spinp-q)'s full real N=±1 covers for both signatures and
compare their actions with native norm-one pinGroup; RQFT2 owns Lorentz phase twists
and P/C/T. RQFT2 consumes this finite module for gamma covariance and RQFT1 owns the
causal Dirac equation bridge. This local model is not itself a Poincaré representation,
causal field theory or full relativistic supplier.

The proof order separates these targets: LVF1’s joint-jet carriers, LVF2's first variation
and LVF3.FormalAdjoints precede LVF4/LVF5's generic Noether theorems. Independently,
CauchyPhase→CauchyFunctionals→CauchyBracket→CauchyConstraints precedes the field
Hamiltonian and primary-constraint examples; it consumes no generic Noether-II conclusion. MaxwellSourceAdapter, the current part
of FiniteDirac and LVF3.UNSW41GaugeComparison consume those outputs. The scalar
UNSW41ScalarLegendre calculation and its Legendre/Gauss core are independent of
LVF5; only the later gauge-generator comparison uses that generic interface and
the pinned real canonical/primary-constraint conventions. FiniteDirac's matrix/Spin
construction uses the native suppliers independently of the Noether theorems. No
generic Noether theorem depends on these worked model currents or generators.

The algebra comparison uses the pinned ThreeOne generator formulas. The field/source comparisons are Borcherds pp.107, 110 and 115–118 and UNSW pp.19–20.

*Needs:* the native ThreeOne Spin/Clifford contracts; Layer 2 for variation and Layer 4 only for model currents.

The construction has the following API.

- For `timeFirstToNative`, prove the metric/permutation dictionary; for `diracVector`, prove linearity and the exact Clifford square, with dual-frame and chirality comparisons.
- For `diracWeyl`, prove the group law and pairing invariance; prove the two acceptance headlines and the explicit T and U transports.
- Compare the real flat density, paired equations, phase/axial currents and their separate Grassmann extension.

**Checks.**

- P e₀ is the native timelike basis b₃ and Q(P e₀)=−1. Its Hermitian matrix is I₂, so C(P e₀)=H₀ and C(P e₀)²=I₄; the zero Clifford map fails.
- P e₁=b₂ gives X=diag(1,−1); C(P e₁)²=−I₄. For x=e₀+e₁, X=diag(2,0) and C(P x)²=0, while C(P x) is nonzero.
- For A=diag(2,1/2), the lower Weyl block is diag(1/2,2), giving ρ†H₀ρ=H₀. For A=[[1,1],[0,1]], the lower block is [[1,0],[−1,1]]; replacing it by bar A fails this identity.
- For every basis pair b_i,b_j, compare −C(b_i)C(b_j) with the native even-Clifford product: b₃² gives −I₄, while b₂b₃ gives diag(−σ₃,σ₃). This pins the actual Spin restriction.
- With spatial order (σ₃,σ₁,σ₂), Γ⁵=diag(I₂,−I₂) and (Γ⁵)²=I₄; the unphased four-gamma product squares to −I₄. Weyl swapping changes Γ⁵ to diag(−I₂,I₂).


### Examples

The oscillator, noninvertible substitution, charged reference and finite Dirac matrices test distinct interfaces.

### Dependencies

Generic constructors use Layers 1–2, the exact bundle/integration/transpose contracts and native Spin algebra. Only the labelled model current and gauge comparisons use later layers, as stated in each of their sections; none supplies a premise of those generic Noether theorems.

## Layer 4: Noether I and symmetry currents

### 4.1 Evolutionary symmetries, currents and improvement

Define a finite-order evolutionary characteristic and its prolongation, and prove first variation for a vertical symmetry up to a horizontal divergence. State the current as an `(n−1)`-form with the fixed convention `j↦Σ_μ(−1)^(μ−1)j^μ dx¹∧…∧dx̂^μ∧…∧dxⁿ`, twisted by orientation when needed. Prove current transformation under adding `d_HB` and improvement modulo `d_H`-exact `(n−2)`-forms. Include Abelian, scalar-electrodynamics and non-Abelian gauge examples, with all jet-dependent generator coefficients. Define `δ=d†` and the gauge-covariant formal adjoint `D_A†` by LVF3’s actual Green identity for the fixed metric/density and invariant fibre pairing. With the pinned negative gauge action `L=−F²/4`, its metric-identified Euler one-form is `e=−δdA`, respectively `e_A=−D_A†F_A`; the intrinsic Euler source remains density-dual-valued and is compared through the chosen pairing/density identifications. In flat coordinates this is exactly the displayed `E^μ=∂_νF^{νμ}`, respectively `D_νF^{νμ}`, not its negative. The zero sets alone are not the sign convention. Represent a connection on the affine bundle `Conn(P)` relative to an arbitrary reference connection `A₀` by `A=A₀+a`; derive the jet formula and prove the Euler/Noether identities are independent of the chosen reference connection. A base vector field ξ with field variation φ has evolutionary characteristic `Q=φ−ξ^μu_μ`; translation and Lorentz transformations are not mislabeled as vertical variations. Derive their currents and on-shell conservation under explicit constant-coefficient/metric-preservation assumptions. For Maxwell with `L=−F_{μν}F^{μν}/4`, `E^μ=∂_νF^{νμ}`, and `δA_μ=∂_με`, derive `J^μ_ε=∂_ν(εF^{νμ})−εE^μ`, so the superpotential is `U^{νμ}_ε=εF^{νμ}`. For Yang–Mills with the fixed invariant pairing, `E^μ=D_νF^{νμ}` and `δA_μ=D_με`, derive `J^μ_ε=∂_ν⟨ε,F^{νμ}⟩−⟨ε,E^μ⟩`, with `U^{νμ}_ε=⟨ε,F^{νμ}⟩`; state boundary and pairing conventions. A current's charge is conserved only when the domain, support/decay and boundary flux hypotheses justify Stokes.

Use Anderson, §5A, Corollary 5.3, pp.197–198, and Barnich–Brandt–Henneaux, §6.6 for the current identity; Stokes retains the stated flux hypotheses.

*Needs:* Layers 1–2; §3.1; SmoothBundlesConnections Layers 3–4; DifferentialGeometry Stokes.

The construction has the following API.

- Construct finite-order evolutionary prolongation and the current Θ−K; prove divergence equals minus the Euler pairing and derive the improvement law.
- Construct gauge superpotentials with density-dual versus metric-identified Euler comparison, including affine reference independence.
- On a positive Riemannian metric with a positive definite Ad-invariant Lie-algebra pairing κ, compare the all-signature action with the curvature-norm density `|F_A|²`: −F²/4 is −one-half of `|F_A|²`, whose first variation `2⟨F_A,d_A a⟩` has Euler one-form `2D_A†F_A` through the Green identity, so the action's Euler one-form is −D_A†F_A.

**Checks.**

- For L=u₁²/2 and constant shift δu=1, j=u₁ and Dj=u₂=−E; reversing the sign of j fails.
- For L→L+D(u²/2), the shift boundary term increases by u and K increases by u, so Θ−K stays u₁.
- For an Abelian field with F¹⁰=f(x¹) and ε=x¹, J⁰=∂₁(x¹f)−x¹∂₁f=f; with f=2 both sides are 2.
- For a positive two-plane curvature F₁₂=a with Abelian pairing κ(u,v)=uv, |F|²=a² and −F²/4=−a²/2; their amplitude derivatives are 2a and −a. At a=3 they are 6 and −3. With κ(u,v)=−uv the same curvature gives −F²/4=+a²/2, which is not −one-half of a norm.


### Examples

The oscillator and gauge superpotentials fix the current sign; the positive two-plane test fixes the Yang–Mills normalization.

### Dependencies

Layers 1–2 and §3.1; SmoothBundlesConnections B3–B4; DifferentialGeometry Stokes. No Cauchy constraint or KT exactness is a premise.

## Layer 5: Noether II, reducibility, and identities

### 5.1 Joint-parameter Noether II

Define a gauge generator `R_u` as a finite-order operator in sections ε of a fixed smooth parameter vector bundle `P→M`, with jet-local coefficients in the physical section u and values in its vertical variation bundle. Form the joint bundle `E×_M P→M`, prove its finite-jet comparison with the fibre product of field and parameter jets, and prolong the variation on that carrier. For base dimension n≥1, a density of field order r and an operator of parameter order s whose coefficients have field order a, construct **one** current operator `B_L,R(j^N u,j^N ε)`, linear and homogeneous in the parameter jets. It takes values in the density-twisted horizontal `(n−1)`-forms; it is not a separate primitive chosen after each ε. Use LVF2's selected global first-variation/Lepage data and LVF3's Green current to construct it with a definite finite-stage bound; `N=2r+2a+2s+2` is a conservative common stage to prove. Show restriction, bundle/parameter-frame change and refinement compatibility, with the change-of-Lepage improvement law. For locally finite-order data construct the same single sheaf operator with locally bounded order, not a global order bound on arbitrary noncompact field values.

Use the intrinsic density-dual transpose `R^t` on the Euler source. Prove the universal joint-jet identity

`δ_(R_u ε)λ=⟨R^t(E(λ)),ε⟩+d_H B_L,R(u,ε)`.

Thus `R^t(E(λ))=0` holds off shell iff there exists one finite-order joint-local current operator of this linear homogeneous type making `δ_(R_u ε)λ=d_H B(u,ε)` a universal identity. For the reverse direction integrate against arbitrary compactly supported parameter sections, prove the field-dependent current remains supported in `supp ε` after evaluation, use the real fundamental lemma on each parameter component and the local test/jet-realization comparison, and conclude the actual jet identity. The converse constructs B from the displayed first-variation/Green formula. A local current normalized at ε=0 gives the same formulation only after constructing its linearization in the parameter and proving the identity and order/support laws for that linearization. Do not replace these quantifiers by `∀ε,∃B_ε` on the physical-field coefficient algebra. Explicit dependence on x can encode a nonlocal primitive of a fixed ε in that weaker carrier and does not prove invariance.

Prove `supp(B(u,ε))⊆supp ε` and its compact-supported parameter-family version by linear homogeneity and locality of every parameter derivative. Separate the density identity from the integral action identity; retain integrability of the action or its compactly supported variation, smooth boundary/decay assumptions, and the actual boundary term for nonvanishing boundary parameters. For even real fields the preceding fundamental-lemma argument applies; for the graded extension use the fixed exterior coefficient algebra and the algebraic Euler/parameter-jet identities coefficientwise, with the declared transpose signs, rather than a real-valued test lemma for odd variables. After the explicit metric/pairing/density identifications the identity becomes `R†e=0`, with all density/pairing derivatives retained. A syzygy Q in the converse is a finite-order differential operator with local coefficients; its transpose acts on the arbitrary parameter on these same joint carriers. The primary comparison is [Barnich–Brandt–Henneaux, §6.6, equation(6.27)](https://arxiv.org/abs/hep-th/0002245v3)'s enlarged ε-jet definition; the basic identity does not assume the later model-specific regularity/KT theorem.


In base dimension n=0 there is no horizontal current of degree−1: set the divergence term to zero and prove the finite-dimensional algebraic identity `δ_(Rε)λ=⟨R^tE(λ),ε⟩`. Vanishing for every parameter is equivalent to `R^tE(λ)=0` by the ordinary dual pairing, or its graded coefficient version; do not apply a compact-support integration argument or adjoin a degree−1 form. The pure Yang–Mills n=0 resolution below remains separate.

Use Barnich–Brandt–Henneaux, §6.6, equation (6.27), p.48, for the enlarged parameter-jet formulation; the finite-stage bound and sheaf/global adapters are required here.

*Needs:* Layers 1–2; §3.1; Layer 4 first-variation current.

The construction has the following API.

- Construct joint field/parameter jets and one linear homogeneous current operator with the stated order bound and restriction/frame laws.
- Prove both directions of the universal divergence/transpose identity, retaining parameter support and the separate algebraic n=0 case.

**Checks.**

- For λ=u dx and Rε=ε in n=1, RᵗE=1 and δλ=ε dx; a chosen primitive ∫ε dx for each ε is nonlocal and does not satisfy the joint-local conclusion.
- For λ=u₁²dx/2 and Rε=Dε, δλ=u₁ε″, RᵗE=u₃ and B=u₁ε′−u₂ε; u₃ε+DB=u₁ε″.
- For ε=0 all parameter jets and B vanish. If ε is zero on an open set, every derivative and B vanish there too; an added parameter-independent constant current violates this normalization.
- In n=0, λ=u²/2 and Rε=2ε give δλ=2uε=⟨RᵗE,ε⟩ with no current; at u=3,ε=4 both sides equal 24.


### 5.2 Gauge identities and configuration stabilizers

Use three explicit model complexes; their hypotheses are part of the theorem statements, not a generic regularity escape clause.

* **Free Abelian electrodynamics on four-dimensional flat Minkowski space.** For a potential `A∈Ω¹(M)`, take `R(ε)=dε`, `e(A)=−δdA`, and the Noether operator `N(e)=δe`; fix the Lorentz metric and formal-adjoint convention so `N∘e=−δ²d=0`. The gauge-parameter complex is `ℝ→C∞(M) --d→ Ω¹(M)`, exact at `C∞` on each connected chart; the configuration stabilizer is `ker d`, locally constant parameters; it vanishes under compact support on connected noncompact Minkowski space. This fixed-configuration kernel is not a local reducibility operator. For the constant-coefficient identity calculation, let `S=ℝ[ξ₀,…,ξ₃]`, `q(ξ)=ξ₀²−ξ₁²−ξ₂²−ξ₃²`, and the mixed-index symbol `M(ξ)^μ_ν=q(ξ)δ^μ_ν−ξ^μξ_ν`. Its left kernel is generated by the covector `ξ_μ`. Prove `ker_S(·M)=S·ξ` by cancelling the relatively-prime factors `q` and `ξ_μ`, and prove exactness of the Koszul complex on `(ξ₀,…,ξ₃)` at `S⊗Λ^kℝ⁴` for `k>0`. This fixes the generator and relations of the translation-invariant Noether-identity module; the proof does not claim the same classification for arbitrary variable-coefficient operators without a separate filtered argument.
* **Scalar electrodynamics on a connected four-dimensional Minkowski domain.** Fix `D_μ=∂_μ+ieA_μ` and `δ_εA=dε`, `δ_εφ=−ieεφ`, `δ_εφ̄=ieεφ̄` (or state and prove the equivalent all-sign-reversed convention). For `L=−F²/4+(D_μφ)̄D^μφ−V(x,φ̄φ)` with real smooth gauge-invariant V, use the paired complex-field Euler expressions and derive the exact identity `−∂_μE_A^μ−ieφE_φ+ieφ̄E_{φ̄}=0` by formal adjunction of this `R_φ`. At a fixed configuration the stabilizer is `{ε : dε=0 ∧ εφ=0}` (with `e≠0`), hence on a connected domain it is the constants `c` with `cφ=0`. Keep this configuration stabilizer separate from local reducibility of the gauge generator.
* **Yang–Mills on a fixed principal bundle.** With connection `A`, curvature `F_A`, invariant pairing, `R_A(ε)=D_Aε`, and `e_A=−D_A†F_A`, derive `D_A†e_A=0` from gauge invariance with the fixed adjoint/density comparison; do not assume `(D_A†)²=0` on arbitrary forms. Keep every base dimension: the regular n≥2 and degenerate n=0,1 equation resolutions are distinguished below. At a fixed connection the stabilizer is the parallel-section space `ker D_A`; it vanishes for compact support on a connected noncompact chart, while globally it depends on the stabilizer of A. This configuration stabilizer is distinct from a local differential reducibility operator. Gauge fixing changes both the generator complex and identity module; derive its new complex separately. For boundary parameters, replace compact support by the exact boundary domain and retain the boundary charge term.

Use Barnich–Brandt–Henneaux, §§5.1.3–5.2 and §6.6; the polynomial-symbol comparison uses the stated regular coordinate sequence.

*Needs:* §5.1; the fixed Maxwell/scalar/Yang–Mills actions; §3.1 transposes.

The construction has the following API.

- Construct the actual gauge-parameter and identity complexes and distinguish configuration kernels from finite-order reducibility operators.
- For the translation-invariant Maxwell symbol prove its polynomial left-kernel presentation and positive-degree Koszul exactness.

**Checks.**

- For a flat U(1) connection, D_A1=0; a compactly supported constant on connected noncompact space must instead be 0.
- In scalar electrodynamics with e≠0, φ=0 permits constant stabilizers; φ=1 forces ε=0. For e=0 that latter conclusion would fail.
- At ξ=(1,0,0,0), M=diag(0,1,1,1) and ξM=0; at ξ=(1,1,0,0), q=0 and M has rank one, so its pointwise left kernel is larger than the polynomial-module rank-one presentation.
- For non-Abelian covariant differentiation, D_A²ε=[F_A,ε]; in sl₂(ℝ), F_A=E₁₂ and ε=E₂₁ give diag(1,−1), not zero. Thus the Noether identity cannot come from asserting D_A²=0 on all inputs.


### 5.3 Equation Koszul complex and stationary coefficients

**LVF5.StrictKoszul — carriers before completeness.** Work first in an even real local field chart (complex scalar fields are real pairs), with symmetric multi-indices and the LVF1 stage maps. For these second-order models let `A_r=C∞(J^rE|_U,ℝ)`, `r≥2`, and let `e_(a,I)` be odd generators of antifield number1 for `|I|+2≤r`. They are the local equation-antifield jets, with the density-dual frame-change law of the Euler coefficients. The initial complex is the actual graded-commutative algebra `K_r=ExteriorAlgebra A_r (labels_r→₀A_r)`, written `Λ_(A_r)(e_(a,I))`, with `δ_K A_r=0`, `δ_K e_(a,I)=D_Iℰ_a`, graded Leibniz and `δ_K²=0`. Put `I_r=(D_Iℰ_a : |I|+2≤r)` and `Ā_r=A_r/I_r`. Transition maps and total derivatives respectively preserve and raise this jet budget; the local finite-order colimit and its sheafification are the LVF1 carriers, not one fixed finite jet algebra. All module statements below concern these coefficients and strict equalities, before any quotient by horizontal divergences.

A differential identity `Q(ℰ)=Σ_(a,I)q^(a,I)D_Iℰ_a=0` corresponds to the degree-one cycle `Σq^(a,I)e_(a,I)`. Prove the normal-form/operator-to-cycle comparison by arbitrary test-section jet-surjectivity, with the dual-density and frame transformations; distinguish formal differential operators from their value on this particular ℰ. The trivial syzygies are precisely the degree-one boundaries from the equation-only degree-two exterior products. In particular `δ_K(e_b z)=ℰ_b z` for a degree-one cycle z, and the same holds for prolonged equations. Thus `H₁(K)` is naturally a module over the **stationary ring** `Ā=F_loc/I_∞`, `I_∞=(D_Iℰ_a)`. An `F_loc` presentation must retain these equation-ideal annihilator relations. They are not stage-1 differential reducibility operators and do not disappear when the physical gauge generator is strictly irreducible.

Use Barnich–Brandt–Henneaux, §5.2, Theorem 5.1, pp.33–34; the strict stationary-coefficient presentation and stage bookkeeping are as specified here.

*Needs:* Layer 1 stages; §5.2 model Euler coefficients; native exterior algebra.

The construction has the following API.

- Construct equation-antifield jets with δe=D_Iℰ, their frame/stage laws and square-zero differential.
- Identify strict operators with degree-one cycles, trivial syzygies with boundaries, and equation-ideal annihilation of homology.

**Checks.**

- With two equations L₁=x,L₂=y, δ(e₁e₂)=xe₂−ye₁ and δ²(e₁e₂)=xy−yx=0.
- For a cycle z and δe=x, δ(ez)=xz; hence x[z]=0 in homology although x need not vanish in the original coefficient ring.
- At r=2 there are equation antifields with |I|=0 and no |J|+3≤r gauge antifields; at r=3 first equation derivatives and J=0 gauge labels enter. A fixed-stage total derivative would exceed the budget.


### 5.4 Regular equation coordinates

**LVF5.RegularCoordinates — an explicit regularity theorem.** The Maxwell and scalar-electrodynamics models above are the four-dimensional Minkowski models. The following pure Yang–Mills construction is required on every smooth n-dimensional base with `n≥2`, every fixed principal bundle with finite-dimensional Lie group, a nondegenerate `Ad`-invariant symmetric Lie-algebra pairing κ, a fixed smooth nondegenerate metric of any signature, and a fixed positive smooth density `ρ|dx|`. It is local and reference-connection independent. It asserts no regularity for arbitrary modified/higher-derivative Lagrangians. On a bundle/base chart put `A=A_μdx^μ`, retain `L=−κ(F_μν,F^{μν})/4`, and use density Euler coefficients `ℰ_a^μ` defined by `δS=∫ℰ_a^μ δA_μ^a dx` plus the boundary term. Prove explicitly their invertible comparison with the metric-identified one-form `−D_A†F`: locally `ℰ_a^μ=ρ κ_ab g^{μν}(−D_A†F)^b_ν`. This is the component basis for the following split; it is not the raw lowered one-form basis.

At each base point choose coordinates, then shrink the chart, so `a=g^{00}≠0` and `b=g^{00}g^{11}−(g^{01})²≠0`. Their existence follows by choosing two members of a nondegenerate orthogonal cotangent basis at that point. No global time coordinate or simultaneous diagonalization of the variable metric is required. Define `B_ij=g^{00}g^{ij}−g^{0i}g^{0j}` for `i,j≥1`; prove `det B=(g^{00})^(n−2)det(g^{μν})≠0`. After the invertible κ/ρ normalization, the principal coefficient block of `(ℰ^0,ℰ^i)` on the leaders `(A_(0,11),A_(j,00))` is

`[[b,0],[C_i,B_ij]]`,  `C_i=g^{11}g^{0i}−g^{1i}g^{01}`.

Keep the `C_i` terms: solve the first row and substitute its leader before inverting B. This also states the Schur/block elimination needed when the metric has mixed time-space entries. Derive the entire quasilinear Euler expression, including derivatives of ρ/g and the connection commutators, before applying this principal calculation.

For every r split the prolonged equations of order at most r into

`L_ind={D_Iℰ^i : i≥1, |I|≤r−2} ∪ {D_Iℰ^0 : I₀=0, |I|≤r−2}`,

`L_dep={D_Iℰ^0 : I₀≥1, |I|≤r−2}`.

The associated field-jet leaders are `A_(i,I+2e₀)` for i≥1 and all I, and `A_(0,I+2e₁)` with `I₀=0`, within order r. All other jets are free coordinates y: in particular every A₀ jet with at least one 0-index remains parametric, even if it also has two or more 1-indices; spatial-component jets with at most one 0-index remain parametric. Prove a compatible smooth triangular change from the leaders to `L_ind`, with y fixed: order by total jet order first, solve the no-time A₀ leaders by increasing number of 1-indices, then solve the spatial-component leaders by increasing number of 0-indices and the displayed B block. In the density `ℰ^0` row, antisymmetry removes every `A_(j,00)` coefficient; spatial prolongations retain that property. The other same-order terms have lower leader rank in this ordering. Derivatives of metric/density coefficients and nonlinear Yang–Mills terms involve strictly lower maximal field-jet order. For gauge rank d and m real scalar components, there are `N_r=d((n−1)binom(n+r−2,n)+binom(n+r−3,n−1))+m binom(n+r−2,n)` scalar leaders (m=0 for pure Yang–Mills, n=4 and m=2 for scalar electrodynamics). The inverse uses at most N_r scalar leader replacements in this ordering, only field jets of order at most r, background metric/density derivatives through r−1, and the reference-connection r-jet if that affine description is used. This is an explicit invertible coordinate construction, not an assumption that the Euler equations are regular.

For the four-dimensional scalar-electrodynamics model, add all prolonged real-pair scalar equations to `L_ind` and the leaders `φ_(I+2e₀)` for each real scalar component. Fix its standard action `−F²/4+(D_μφ)̄D^μφ−V(x,φ̄φ)` with real smooth gauge-invariant V and the stated gauge signs. The scalar principal block is a fixed invertible real-pair kinetic matrix times `g^{00}`. Its potential, mass and minimal-coupling terms have lower maximal jet order; the Maxwell matter current has at most first scalar derivatives. Prove the resulting simultaneous triangular construction for every field value, including zero scalar field. No `φ=0/φ≠0` stratification or assumed regularity is used. The free Maxwell case is the Abelian, matter-free specialization. Any claimed extension to a degenerate kinetic form or a different action must compute its own actual equation/identity complex; it does not inherit this theorem by its name.

Compare the flat split with Barnich–Brandt–Henneaux, §5.1.3, equations (5.10)–(5.13), pp.31–32. Mixed metrics and the finite-stage smooth coordinate theorem are the explicitly owned extension.

*Needs:* §§5.1–5.3; smooth metric/density and bundle charts; finite-dimensional smooth inversion.

The construction has the following API.

- Prove invertibility of the mixed-metric principal block and construct the smooth triangular equation-coordinate change with the stated order budget.
- Include the scalar kinetic block without excluding zero scalar values and prove reference/frame independence.

**Checks.**

- For inverse metric [[2,1],[1,3]], a=2,b=5,B=[5],C₁=0 and det B=5=2⁰det g. No diagonal-metric assumption is needed.
- For inverse metric [[2,1,1],[1,3,0],[1,0,4]], B=[[5,−1],[−1,7]], det B=34=2·17 and C=(0,3). Omitting C₂ loses the coefficient 3 of the A₀ leader.
- In n=2,r=2,d=1,m=0 there are N_r=2 leaders; in n=4,r=2,d=1,m=2 there are 6. At φ=0 the two scalar kinetic coefficients remain nonzero.
- In null coordinates with g⁰⁰=0 the proposed inversion is undefined; choosing a nondegenerate orthogonal cotangent basis supplies an admissible chart instead of excluding that metric.


### 5.5 Identity normal form and stationary presentation

**LVF5.IdentityNormalForm — stationary coefficients and all relations.** In the density basis the pure Yang–Mills identity is `R^t(ℰ)=−D_μℰ^μ=0`; scalar electrodynamics has exactly the displayed matter terms as well. For r≥3 and `|J|≤r−3`, express `D_J(R^tℰ)` as a linear combination of the finite `L_ind,L_dep`. Its coefficient on `D_(J+e₀)ℰ^0` is minus the identity; all other dependent equations have strictly smaller total derivative order. Prove the finite triangular matrix is invertible, including every connection, metric/density-adapter and matter coefficient. Eliminating a dependent equation `D_Iℰ^0` recursively lowers its total derivative order at every substitution, so each branch of the recursion has depth at most `|I|≤r−2`; no equation or field jet of order above r enters. It follows that the dependent equations are smooth linear combinations of `L_ind`; do not replace this assertion by independence of the gauge principal symbol alone.

Apply the same invertible matrix to equation antifields. Write η for those belonging to `L_ind` and `z_J=D_J(R^t(e))` for the resulting odd cycles. Prove the actual `A_r`-algebra chain comparison

`K_r ≃ K_(A_r)(L_ind;η) ⊗_(A_r) Λ_(A_r)(z_J)`.

On an adapted-coordinate product, with the independent-equation domain star-shaped about zero, or on such product germs around a stationary point, the coordinate Koszul complex has homology `Ā_r` in degree0 and zero in positive degree. Prove this by the explicit smooth Hadamard contraction in the equation coordinates; off the stationary locus an invertible equation gives the contraction. Therefore

`H₁(K_r) ≃ ⊕_(|J|+3≤r) Ā_r·[z_J]`.

This is a **local stationary-coefficient** presentation, with the adjoint-bundle component index included in J. Over `A_r` its kernel of coefficients is exactly `I_r·A_r^(J)`; over `Ā_r` this particular normal-model basis has no further relations. It is not a relation-free `F_loc` presentation, nor a global scalar cyclic module on a nontrivial bundle. Pass to the compatible locally finite-order/sheaf version with sheafified direct sums and chart-change comparisons. Keep the separate translation-invariant Maxwell result `ker_S(·M)=S·ξ≃S` on its polynomial-symbol carrier; its generator is the row ξ, not the identically zero expression `ξ_μℰ^μ` viewed as an ordinary function.

Use Barnich–Brandt–Henneaux, §5.2, Theorem 5.1, pp.33–34, for the contracting-pair route; the finite-stage stationary presentation follows from §5.4 rather than a symbol-only argument.

*Needs:* §5.4 equation coordinates; §5.1 density-basis identity; §5.3 Koszul complex.

The construction has the following API.

- Construct the invertible equation/antifield basis transformation and identify dependent equations through lower-order triangular substitution.
- Prove the local stationary-coefficient presentation, its equation-ideal kernel over the original coefficients, and sheaf/frame comparisons.

**Checks.**

- For the abelian identity −D₀ℰ⁰−D_iℰⁱ=0, the coefficient of D₀ℰ⁰ is −1, and solving gives D₀ℰ⁰=−D_iℰⁱ.
- For one independent coordinate L and one closed odd z, δ=L∂η gives H₁=(A/(L))z; the coefficient L produces the boundary δ(ηz)=Lz.
- At r=2 the dependent identity-label set is empty, so its displayed direct sum is zero; at r=3, J=0 supplies one basis cycle per Lie-algebra component. For gauge rank zero both sets are empty.


### 5.6 Koszul–Tate resolution and contraction

**LVF5.KTResolution — order-controlled contracting pairs.** Add even antifields `c_J` of antifield number2 and jet budget `|J|+3≤r`, with `δ_KT c_J=z_J`; coefficients have differential zero. In the preceding coordinates the differential is

`δ_KT=Σ_a L_a ∂/∂η_a + Σ_J z_J ∂/∂c_J`.

Construct the graded radial contraction using `h=Σ_a η_a∂/∂L_a+Σ_J c_J∂/∂z_J` and simultaneous scaling of these paired variables, obtaining `δH+Hδ=id−ιπ`, where π sets all paired variables to zero and retains y. The actual carrier is the graded tensor product of the native exterior algebra on odd labels and the native symmetric algebra on even labels over `A_r`. Antifield variables are polynomial graded generators (odd exterior, even symmetric), not a completed or unrestricted BRST algebra. This homotopy is real-linear, and on a coordinate product `C∞(y)`-linear; it is **not** asserted `A_r`-linear and need not commute with total derivatives. Its underlying exactness proves the claimed `A_r`-module homology statement.

Prove every displayed coordinate/basis change, inverse and H stays within stage r with the weighted budgets above, and is compatible with truncation pullbacks. `D_μ` raises the stage by at most one and commutes with δ; no fixed finite stage is closed under all total derivatives. Use exactness of filtered colimits and sheafification to obtain `H₀=F_loc/I_∞` and `H_p=0` for every p>0, hence H₂=0, for these normal models on the locally finite-order sheaf. Prove frame/reference-connection independence. Local contractions preserve the base point and hence base-support restrictions; a claim on compact-supported/global sections must state the partition-of-unity/gluing and locally bounded-order argument. No uniform jet bound is claimed over arbitrary noncompact field values, no support in the higher-jet directions is promised, and no compact-support assumption repairs an algebraic missing identity. The finite-stage contraction and its smooth-coordinate version are LVF5-owned developments on the native exterior/symmetric algebra carriers, not a claim that a cited regular-sequence API already supplies this jet-sheaf theorem.

Use Barnich–Brandt–Henneaux, §5.2, Theorem 5.1 and its paired-variable proof, pp.33–34; the smooth/order/sheaf version is the construction here.

*Needs:* §5.5 normal form; native exterior and symmetric algebras; filtered colimits and sheafification.

The construction has the following API.

- Construct the even degree-two antifields, differential and smooth radial contraction on the declared equation-coordinate products.
- Prove H₀ is the stationary algebra and all positive homology vanishes, preserving jet budgets, chart changes and the stated support scope.

**Checks.**

- For δc=z, δz=0 and h=c∂z, (δh+hδ)c=c and (δh+hδ)z=z; on c² it is 2c², so the radial normalization divides by degree two.
- For δη=L, the normalized homotopy satisfies H(L)=η and δH(L)=L. But H(1)=0, so H is not A-linear: H(L·1)≠L H(1).
- For a constant f(y), both δH+Hδ and id−ιπ give 0; for Lη the latter gives Lη. Off the stationary locus L=1 gives the contraction δ(ηf)=f for a cycle f.
- At r=3 the pair c₀,z₀ lies within the budget; a total derivative moves it to r=4. No equality asserts closure inside r=3.


### 5.7 Dimensions zero and one, and reducibility

**LVF5.LowDimensions — pure Yang–Mills is retained.** In n=1, curvature and the pure Yang–Mills Euler expressions vanish identically. Thus `I_∞=0`, `δ_K e_(a,I)=0`, and the complete initial identity module is the free module on **every** equation-antifield jet, including order0. The equation-antifield resolution adds even degree-two `b_(a,I)` with `δb_(a,I)=e_(a,I)`; these pairs give `H₀=F_loc`, `H_p=0` for p>0, with jet budget `|I|+2` for both generators. The physical gauge identity `D_J(R_A^t e)` factors through these complete zeroth-order identities. It is not their full list: for the flat one-dimensional U(1) control, the gauge-only differential `δc_k=−e_(k+1)` leaves `e_0` nonboundary. If one retains the redundant physical-gauge antifields c as well as b, add odd degree-three t with `δt_J=c_J−D_J(R_A^t b)`; the transformed c/t are another contractible pair. Prove these statements and order bounds directly, without identifying identity-resolution generators with a larger physical gauge-parameter group.

In n=0 the pure connection bundle has no one-form field components or Euler equations. Its minimal equation resolution is `F_loc` in degree0, with no equation/gauge antifields. If one retains redundant degree-two gauge antifields c with δc=0, pair each with a degree-three s, δs=c, before claiming acyclicity. The physical gauge action is zero, so its parameter module is its stabilizer and the order-zero operator `Z=id` is a strict reducibility of that zero action; do not apply the n≥1 irreducibility claim. Adding a gauge antifield for the zero identity would create spurious positive homology. These are the pure Yang–Mills low-dimensional branches; they assert no universal regularity for an arbitrary zero-dimensional scalar potential or arbitrary degenerate action in LVF1's more general theory.

For n≥1 the physical generators d, the stated scalar generator, and `D_A` have no nonzero **strict finite-order operator** stage-1 reducibility: use a coordinate component with monic derivative principal part and arbitrary parameter jets. This does not imply a zero configuration stabilizer or completeness/KT exactness; the latter comes from the coordinate/identity constructions above. A separately labelled on-shell reducibility is a class of operators modulo coefficients in the differential ideal `I_∞` and the specified Koszul-trivial identities, not every raw operator which becomes zero after imposing the equations. In particular, coefficients in `I_∞` supply trivial weak operators and do not automatically require new antifields. Gauge fixing and boundary parameter domains keep their separately specified complexes/charge terms. The full unbounded BRST/BV theory is outside scope.

Compare the flat normal-form and contracting-pair route with [Barnich–Brandt–Henneaux, §§5.1.3–5.2](https://arxiv.org/abs/hep-th/0002245), equations(5.10)–(5.13). Their metric convention is not used to change the action sign here. The variable-metric/density, finite-order/sheaf and explicit low-dimensional comparisons just stated remain owned theorem targets, not results certified by that citation.


These low-dimensional equation resolutions are proved directly; the two-direction split in Barnich–Brandt–Henneaux, §5.1.3, does not cover them.

*Needs:* §5.3; §5.6 paired-variable contraction; the n=0 and n=1 pure Yang–Mills actions.

The construction has the following API.

- Construct the complete equation resolution in n=1 from all zeroth-order equation identities and eliminate redundant gauge pairs.
- Construct the n=0 minimal resolution and its redundant-pair comparison; distinguish strict operator reducibility from stabilizers and weak identities.

**Checks.**

- In n=1, F=0 and ℰ=0, so δe₀=0; using only δc_k=−e_(k+1) leaves the class of e₀ nonzero.
- Adding b₀ with δb₀=e₀ kills that class; with redundant c_J, δ(c_J−D_J(Rᵗb))=z_J−z_J=0 and a t_J preimage kills it.
- In n=0 there are zero one-form components, and the minimal resolution is A in degree zero. A redundant even c with δc=0 gives a nonzero H₂ class until δs=c is imposed.
- For n≥1 the symbol ξ₀Z(ξ)=0 forces polynomial Z=0; in n=0 the physical gauge operator is zero and Z=id is a nonzero strict reducibility.


### Examples

The mixed-metric block, stationary annihilator and n=0,1 complexes distinguish the resolution claims.

### Dependencies

Layers 1–2, §3.1, Layer 4 and the fixed model actions; SmoothBundlesConnections Layers 3–4; native exterior/symmetric algebras. Regular coordinates precede identity normal form and the KT contraction.

## Layer 6: background geometry and stress-energy

### 6.1 Hilbert stress and the global Dirac bundle

For a base vector field with a specified field-bundle lift derive the density Lie derivative and balance law, keeping background-field terms. Define Hilbert stress-energy by `δS=(1/2)∫√|g| T_{μν}δg^{μν}=−(1/2)∫√|g|T^{μν}δg_{μν}` for compactly supported metric variations; pin signature, density and pairing conventions and derive the equivalence by varying the inverse metric and density. Pin the canonical translation tensor as `T^μ_ν=(∂L/∂(∂_μu^a))∂_νu^a−δ^μ_νL`, summing field components. Check `T^{00}=((∂₀φ)²+|∇φ|²+m²φ²)/2≥0` for real Klein–Gordon with `m²≥0`. For Maxwell with `L=−F²/4`, prove the **Hilbert/Belinfante** tensor is `T^H_{μν}=−F_{μα}F_ν{}^α+(1/4)g_{μν}F²`, with `T_H^{00}=(|E|²+|B|²)/2≥0`. The canonical tensor is gauge dependent: with `F^{i0}=E^i` and `A₀=Φ`, prove `T_can^0_0=T_H^0_0+E·∇Φ`; on free shells this difference is `∇·(ΦE)`. Prove the corresponding integrated-energy equality under the stated boundary/decay condition, rather than pointwise positivity of the canonical tensor. Preserve Borcherds p.47’s literal `−¼δ^μ_νF²` separately as a source-side sign error; the canonical Maxwell term in the pinned convention is `+¼δ^μ_νF²`. Relate Hilbert to canonical translation current only on shell and with the explicit improvement. Prove Belinfante under Lorentz invariance of a first-order Lagrangian, specified spin current, and metric-compatible connection, deriving the superpotential and its sign from the pinned variation convention. Include Dirac fields in this full metric/Hilbert scope through **LVF6.GlobalDirac**, on a smooth Hausdorff paracompact Lorentzian four-manifold with chosen orientation, time orientation and a chosen smooth Spin lift `P→Fr⁺↑_g(TM)`. The lift is data, not a consequence of orientability alone. Use the native norm-one ThreeOne Spin group and LVF3.FiniteDirac's fixed signature/permutation dictionary to its `SO₀(+---)` vector action and complex Dirac representation; consume [SpinRepresentations Layer7](../RepresentationTheory/SpinRepresentations/README.md#layer-7-real-clifford-algebras-bott-periodicity-and-spinp-q) for the smooth cover/Lie-algebra comparison. Its full norm-±1 covers supply the separately specified disconnected Lorentz transformations. Construct the global associated bundle `S=P×_ρℂ⁴`, invariant Dirac pairing and Clifford multiplication with restriction, pullback and change-of-spin-frame laws. Lift each metric-compatible principal `SO₀(+---)` connection uniquely to P through the differential of the covering map, and induce its Clifford connection using SmoothBundlesConnections B2–B4. Prove Clifford compatibility and `∇^S_μ=∂_μ+ρ_*(ω_μ)` in local frames, hence the curved dual-frame Dirac operator. Local coframes trivialize this global construction; no global coframe or trivial spin bundle is assumed.

Use Bär–Gauduchon–Moroianu, §6, pp.16–17, for spinor stress and §5 for the connection comparison; the scalar/Maxwell tensors follow from the specified actions.

*Needs:* Layers 1–4; §3.10; SmoothBundlesConnections Layers 2–4; SpinRepresentations Layer 7.

The construction has the following API.

- Construct Hilbert and canonical stresses with the fixed inverse-metric convention, and derive their on-shell improvement comparison.
- Construct the associated global Dirac bundle, invariant pairing and lifted Clifford connection with restriction/pullback and spin-frame laws.

**Checks.**

- For scalar jets ∂₀φ=2, spatial gradient norm 3, m=1,φ=4, T⁰⁰=(4+9+16)/2=29/2.
- For |E|=2, |B|=3, Maxwell T_H⁰⁰=13/2; when E·∇Φ=−10 the canonical value is −7/2. Pointwise positivity of the latter is false.
- On the trivial Spin lift with constant coframe and zero connection, ∇^S=∂ and the Dirac matrix is the §3.10 one; changing spin frame by A=diag(2,1/2) preserves H₀ by ρ†H₀ρ=H₀.
- For a pure gauge A=dχ, F=0 and the Hilbert Maxwell tensor is zero, whereas gauge-dependent canonical formulas must be compared through their actual improvement.


### 6.2 Real Dirac action with independent connection

**LVF6.DiracRealAction — independent connections and the torsion trace.** Pin the real global action, for real m, by the Hermitian density

`λ_sym=[(i/2)(ψ̄Γ^μ∇^S_μψ−(∇^S_μψ̄)Γ^μψ)−mψ̄ψ]ρ_g`,

where `ρ_g=dvol_g`, the dual spinor connection is induced by the invariant Dirac pairing, and Γ^μ are LVF3.FiniteDirac's (+---) dual-frame Clifford coefficients transported to the chosen spin bundle. Prove `(Γ^μ)†H=HΓ^μ`, compatibility of the spin connection with H and Clifford multiplication, and the resulting global reality and spin-frame/pullback laws. The commuting model uses ψ̄=ψ†H and real-pair variations; the separate Grassmann extension uses the declared reversal involution and ordered bilinears, with even base derivatives and graded first variation. It must prove the same reality/comparison identity under those rules, not introduce an extra sign by silently commuting two odd factors.

The independent ω induces a metric-compatible affine connection through the solder form; do not assume its torsion vanishes. Fix the convention `∇_μV^λ=∂_μV^λ+Γ^λ_(μν)V^ν`, `T^λ_(μν)=Γ^λ_(μν)−Γ^λ_(νμ)` and `t_ν=T^μ_(μν)`. For `V^μ=ψ̄Γ^μψ`, `λ_uns=[iψ̄Γ^μ∇^S_μψ−mψ̄ψ]ρ_g`, and `J_g=ι_Vρ_g`, prove the exact identities

`∇_μV^μ=ρ_g⁻¹∂_μ(ρ_gV^μ)+t_νV^ν`,

`λ_sym=Re λ_uns=λ_uns−(i/2)d_HJ_g−(i/2)t_νV^νρ_g`.

Thus the old flat divergence identity is recovered for Levi–Civita connections, or more generally zero torsion trace; torsion need not itself vanish. Retain all independent metric-compatible connections and their torsionful coframe/connection variations. If a different positive density `ρ=fρ_g` is selected, replace `t` throughout this comparison by `t_ρ=t−d(log f)` and use `J_ρ=ι_Vρ`; do not omit that density correction. These are identities of local/global horizontal densities and currents before any boundary integral.

Derive the paired density Euler expressions of λ_sym, including the trace term: after the invariant pairing/density comparison the ψ equation is `[iΓ^μ∇^S_μ−(i/2)(t_ρ)_μΓ^μ−m]ψ=0` and its paired equation is `−i(∇^S_μψ̄)Γ^μ+(i/2)(t_ρ)_μψ̄Γ^μ−mψ̄=0`. This is the symmetrized independent-connection model; the flat Minkowski specialization with constant coframe, constant density and trivial spin connection recovers LVF3's flat equations. For `ρ=ρ_g`, vanishing torsion trace removes the explicit trace term; for a general positive density its vanishing condition is `t_ρ=0`. These conditions retain the curved Clifford coefficients and spin covariant derivative. A claim that the unsymmetrized and symmetrized actions have the same Euler expressions requires the displayed bulk correction to vanish or to be included explicitly. Compact support removes an integrated divergence, not that bulk term. The coframe/connection Euler terms and Levi–Civita-restricted variation below refer to this pinned λ_sym.

Bär–Gauduchon–Moroianu, §5, treats metric-induced Dirac variation. The independent torsionful connection and density correction here are derived from the displayed divergence/Green identity.

*Needs:* §6.1; §3.1 Green identity; Layer 2 graded variation; density divergence adapter of §6.3.

The construction has the following API.

- Construct the Hermitian density, compare it to the unsymmetrized density with the torsion-trace/density correction, and prove global reality.
- Derive both paired Euler equations and spin-frame/reversal laws, retaining independent metric-compatible connections.

**Checks.**

- For torsion trace t=0 and ρ=ρ_g, the difference from the unsymmetrized density is −(i/2)d_HJ; the bulk correction is 0.
- At a point with div_ρg V=0 and t(V)=2, ∇_μV^μ=2 and the bulk comparison is −iρ_g; compact support alone does not change this pointwise value.
- For ρ=e^xρ_g with t=0, t_ρ=−dx; the Dirac Euler trace term is +(i/2)Γ^xψ. Omitting the density derivative would give 0.
- For two real odd generators, (θ₁θ₂)*=θ₂θ₁=−θ₁θ₂; an unreversed involution would give +θ₁θ₂.


### 6.3 Metric transport, coframe variation and reduced stress

For compactly supported smooth metric variations near g₀, take a sufficiently small parameter interval on which g_t has the same Lorentzian signature and agrees with g₀ outside a fixed compact set. Construct A_t by g_t(v,w)=g₀(A_t v,w), and the near-identity real-analytic inverse-square-root b_t=A_t^(-1/2). Prove existence, uniqueness in the chosen near-identity branch, g₀-self-adjointness, smooth dependence on (t,x), invertibility and g_t(b_t v,b_t w)=g₀(v,w). Build this matrix/bundle comparison here, using smooth inversion and the local inverse-function or convergent power-series construction; auxiliary positive norms only control convergence, not the spacetime signature. Compactness of the support supplies one small interval, and uniqueness/naturality of the branch glues chartwise constructions; b_t=id off the support. Transport the spin lift P₀ by f↦b_t∘f, keeping the abstract P₀ and associated S=P₀×_ρℂ⁴ fixed while soldering, Clifford multiplication, connection and Dirac operator vary. Prove transported local formulas, pairing/density comparisons and first variation on this fixed global carrier. Every compactly supported symmetric metric direction h is realized by g₀+t h for sufficiently small t. On noncompact M integrate the compactly supported Lagrangian difference or assume action integrability.

For a general smooth parameter family retain the full fixed-signature metric-family connection target below. Its global spinor version carries a chosen compatible relative Spin lift over parameter×M; construct the associated relative spinor/Clifford-connection bundles, restrictions and pullback comparisons. Any fixed-carrier differentiation along a parameter path additionally supplies or constructs actual comparison transport from the chosen initial lift. The near-identity construction supplies it for the metric variations above. No canonical global trivialization over arbitrary metric parameter spaces, or comparison of arbitrary equal-signature endpoint metrics, is presumed.

For independent variables use a solder form e on this fixed principal Spin bundle and an independent principal spin connection ω, with `g_{μν}=e^a_μe^b_ν η_{ab}` in local frames. Construct their global variation spaces, coframe/connection Euler terms, spin current and local Lorentz Noether identity. Construct `e↦(e,ω_LC(e))` using the general metric-family supplier below, and prove the reduced-action chain rule `δS_red=(δ_e S)(δe)+(δ_ω S)(Dω_LC[e]δe)` plus spinor variation, with integration by parts and boundary terms. Compute `Dω_LC` from connection variation and the moving-frame comparison. Derive the Hilbert/spin-current/Belinfante comparison with precise on-shell and improvement qualifications; holding ω fixed is not the Levi–Civita-restricted metric variation. Give the higher-order comparison using LVF2’s Lepage boundary term and LVF4’s current-improvement law.

For positive-definite metrics consume Mathlib's `CovariantDerivative.leviCivitaConnection`, `CovariantDerivative.IsLeviCivitaConnection` and Koszul/uniqueness API, together with Tau Ceti's `CovariantDerivative.contMDiffOn_leviCivitaConnection` and `CovariantDerivative.instContMDiffCovariantDerivativeLeviCivitaConnection`; compare on differentiable local fields. The pinned source interfaces are [Mathlib LeviCivita](https://github.com/leanprover-community/mathlib4/blob/6b7abb3c7686292736be2955bd3eb9ebf63b456a/Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita.lean) and [Tau Ceti LeviCivita.Regularity](https://github.com/TauCetiProject/TauCeti/blob/a91d3aafa8cd3e6bc33dfde0d7677ed0f1625039/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Regularity.lean). Their `RiemannianBundle` hypotheses do not supply an indefinite metric or a varying metric parameter.

Consume **[Hopf–Rinow L1](../../Completed/HopfRinow/README.md#layer-1-the-geodesic-equation-the-flow-and-the-exponential-map)'s nondegenerate Levi–Civita supplier** for smooth symmetric nondegenerate sections of `Hom(TM,Hom(TM,ℝ))`. This general contract owns smooth musical isomorphisms and inverses, the Koszul construction, torsion-free/metric-compatible uniqueness on differentiable local fields, chart overlap/restriction/naturality and along-curve comparisons, and positive-definite native agreement. It also owns jointly smooth metric families, fixed signature on each component, joint parameter/base smoothness of Christoffel coefficients and the tensorial identity `2g((∂_t∇)_X Y,Z)=(∇_Xh)(Y,Z)+(∇_Yh)(X,Z)−(∇_Zh)(X,Y)` for `h=∂_t g_t` and parameter-independent X,Y,Z. Use that contract on its native covariant-derivative/bilinear-form carriers without a Riemannian distance, completeness or positive-definiteness premise.

Consume [SmoothBundlesConnections B3–B4](../SmoothBundlesConnections/README.md#layer-3-connections-and-covariant-differentiation)'s principal/associated-bundle connections, `CovariantDerivative.curvatureOperator`, structure equation and Bianchi identities when curvature enters. LVF6 owns the metric/family adapter to index operations, `|det g|^(1/2)|dx¹…dxⁿ|`, divergence and integration by parts, including `δg⁻¹=−g⁻¹hg⁻¹` and `δ(dvol_g)=(1/2)tr_g(h)dvol_g`. Prove chart compatibility and consume DifferentialGeometry Stokes. This applies to every finite-dimensional base and nondegenerate signature in the standing setting; the four-dimensional GlobalDirac example is a specialization. Prove agreement with DifferentialGeometry 12.3/12.4 on positive-definite metrics. No positive-definite Hodge or Laplacian theorem supplies a Lorentzian claim.

Use Bär–Gauduchon–Moroianu, §5, Theorem 5.1, p.14, for the fixed-transport variation route and §6 for stress; general connection variation is the named HopfRinow input.

*Needs:* HopfRinow Layer 1 nondegenerate metric families; §6.1; Layer 2 and Layer 4; native smooth inversion.

The construction has the following API.

- Construct near-identity metric square-root transport with branch uniqueness, compact-support uniform interval and relative Spin-lift comparisons.
- Construct density/index variation, solder/connection variation and the Levi–Civita-restricted chain rule; derive the qualified Hilbert/spin-current/Belinfante comparison.

**Checks.**

- For g_t=(1+t)g₀ near t=0, A_t=(1+t)Id and b_t=(1+t)^(−1/2)Id; g_t(b_tv,b_tw)=g₀(v,w) and b′₀=−Id/2.
- For h=g₀ in dimension four, δg⁻¹=−g₀⁻¹ and δρ=2ρ; differentiating (1+t)²ρ gives the same 2ρ.
- For a variable conformal direction h=f g at a flat point, 2g((δ∇)_X Y,Z)=X(f)g(Y,Z)+Y(f)g(X,Z)−Z(f)g(X,Y); with orthogonal unit X=Y and Z, the last term is −Z(f), which is lost by fixing the connection.
- For g_t=g₀ outside the compact support, A_t=b_t=Id there; the other square-root branch −Id fails the near-identity normalization.


### Examples

Scalar and Maxwell energies, torsion trace and the conformal metric path fix the stress and action conventions.

### Dependencies

Layers 1–5; §3.10 finite Dirac algebra; HopfRinow Layer 1; SmoothBundlesConnections Layers 2–4; SpinRepresentations Layer 7; DifferentialGeometry Stokes/density comparison. Construct the metric/density adapter in §6.3 before using it in §6.2; it uses no Dirac variation conclusion.

## Worked examples

Compute the literal scalar examples on Borcherds pp.35/37/38 separately from the physical massive convention. Their positive mass terms under the stated `(+−)` metric give `□φ=m²φ`; the physical massive target uses a negative mass term and `(□+m²)φ=0`. The p.37 interaction line writes `∂_μ∂^μφ` instead of the kinetic product expected by its subsequent variation; preserve that source typo and derive the target from `L=(1/2)∂φ·∂φ−(m²/2)φ²−(λ/4!)φ⁴`. Record the normalized cubic coefficient λ/3! and the source's unnormalized coefficient2λ distinctly. For pp115–117 distinguish the literal L+h.c. from ReL=(L+L†)/2. Prove L+h.c.=2ReL and compute its explicit divergence comparison with2L for the flat source model in the chosen graded involution. In the independent-connection global extension consume LVF6.DiracRealAction's additional torsion-trace/density term; do not promote the flat divergence comparison to every metric-compatible connection. Multiplying the full density by2 preserves its Euler zero-set but rescales the action and Noether current; pin that normalization before comparing source currents. On pp.117–118 differentiate the finite phase symmetries: `δψ=iψ`, `δψ̄=−iψ̄`, and for the axial phase `δψ=iΓ⁵ψ`, `δψ̄=+iψ̄Γ⁵`, using the physical gamma convention of LVF3. The source omits i in its infinitesimal generators. Derive the vector/axial Noether currents with the declared variation sign. Converting the source's axial order uses the valid identity `ψ̄γ⁵γ^μψ=−ψ̄γ^μγ⁵ψ`; that reordering identity is not a source error.

For Borcherds p.40's literal `L=∂φ·∂φ−m²φ²−λφ⁴`, compute the actual
partial derivative `∂L/∂φ=−2m²φ−4λφ³` and Euler expression
`E(L)=−2(□φ+m²φ+2λφ³)`. Only after division of its zero equation by−2 is the
cubic coefficient2λ, whereas the note's displayed equation has λφ³. This is distinct
from p.37's internally correct2λ in its intended unnormalized plus-sign model.
Preserve the literal transcript and corrected Euler normalization separately.

**Literal-source model adapters.** Preserve p.35's `+λφ⁴/4!` and p.54's
`+λφ⁴/4!` against the chosen physical interaction−λφ⁴/4!: changing the interaction
sign changes every perturbative vertex coefficient. P.54's exponential expansion also
drops its declared i and4! factors; RQFT5 owns the exact polarized coefficient rules.
P.47 first retains the minus coupling in its literal line “E-L equations of
`L−A_μJ^μ` are `∂_νF^{μν}=J^μ`”. The reversed F indices change the sign
relative to p46's `∂_μF^{μν}=J^ν` after renaming dummy indices: with our
`E^μ(L_A)=∂_νF^{νμ}`, the p47 displayed equation reads `−E^μ(L_A)=J^μ`,
although variation of the stated minus coupling gives `E^μ(L_A)=J^μ`.
Record this discrepancy separately from p47's later switch to
`L_A+A_μJ^μ+L_J`. With J independent of A, that plus coupling gives
`E(L_A)=−J`, not the p48 line `E(L_A)=J`. Either fixed source sign yields
conservation through the LVF5 off-shell identity; they are distinct source
coupling/index statements. LVF3 owns this local source adapter; LVF5 owns the general Noether-II theorem.
LVF6 already owns the canonical, gauge-dependent p.47 stress tensor and its Hilbert/
Belinfante improvement, including its literal F² sign error; do not treat that canonical
formula as the gauge-invariant Hilbert tensor. P.46's matrix carries the source warning
“signs might not be quite right”; as `F^{μν}` it agrees with `F^{i0}=E^i`,
`F^{ij}=−ε^{ijk}B^k` in (+---), but an unspecified index placement does not fix those
signs. Retain the blotted minus/cyclic-index uncertainty and prove instead
`∂_λF_{μν}+∂_μF_{νλ}+∂_νF_{λμ}=0` from F=dA with the declared indices.

The source editions used for coverage are the complete collection artifacts labelled `Quantum Field Theory - Borcherds.pdf` (121 physical pages, 5,634,883 bytes; inventory SHA-256 `9e1f914a5a9ddf776b03c726012a476252131d50c565fc3da43ae1444867247a`) and `Quantum Field Theory -UNSW.pdf` (62 physical pages, 2,121,006 bytes; inventory SHA-256 `b9251b85889102a5366fec3b3654a7ab736961fa817a49b6afeccda2e95b51c2`). The first contains dated handwritten 2001 notes and a p26 course-home reference to [Berkeley Math275](https://math.berkeley.edu/~reb/courses/275/index.html); the second begins “Assignment on Quantum Field Theory. 1999”. These filenames are collection labels: authorship and institutional attribution are not established solely by a filename or course URL. Physical paginations and inventory version identifiers fix the editions used here. The Berkeley page provides related course context, without identifying an exact public copy of either scan; Barnard's different typed notes remain a distinct supplementary source. All source page numbers refer to these physical-page editions, with the stated glyph uncertainties retained. LVF scope includes the local variational, polynomial/differential-algebra, EL-ideal, current, charge, field-Hamiltonian, gauge, stress and Dirac material listed above, including Borcherds pp.35–49, 107, 110, 115–118 and UNSW pp.1–4, 11–14, 19–20, 23–24, 27–35, 40–41, 45, 51, 60. Include every exercise and side calculation within this local variational scope, with its pinned field, support, domain and sign hypotheses and the exact prerequisite owners named above.

## Downstream consumers

[PseudodifferentialOperators P1.0](../PseudodifferentialOperators/README.md#p10-differential-operator-core) owns the smooth-base linear differential-operator, vector-bundle jet and transpose layer. [SmoothBundlesConnections B6.0–B6.1](../SmoothBundlesConnections/README.md#layer-6-circle-bundles-integral-classes-and-flat-ambiguity) owns its locally finite good-cover and Čech–de Rham interface. [IntegrableSystems I3](../SymplecticGeometry/IntegrableSystems/README.md#i3-hamiltonian-and-lagrangian-mechanics) owns finite-dimensional mechanics. [Hopf–Rinow L1](../../Completed/HopfRinow/README.md#layer-1-the-geodesic-equation-the-flow-and-the-exponential-map) owns the nondegenerate metric/family/connection-variation contract stated in LVF6, separately from its positive-definite distance theory. LVF6 owns the density/index adapter, global Lorentzian spin lift, fixed-carrier metric variation and independent-connection-to-Levi–Civita comparison. LVF owns general fiber-bundle and joint field/parameter jets, their vector-bundle comparison, the jet-coefficient variational/formal-adjoint calculus, and the classical Cauchy phase/functionals/canonical-bracket/constraint construction with its support, boundary, affine/nonlinear and graded comparisons. Its Noether-II theorem uses one joint-local current operator. These classical producers precede the field-theory and quantum consumer bridges. [NoncompactQuantumSymmetry M4–M6](../NoncompactQuantumSymmetry/README.md) owns covered Poincaré representations, little groups and selected one-particle models; it supplies no local fields. [QuantumFoundations' QF Fock-operator API and QF4–QF6](../QuantumFoundations/README.md#layer-6-composite-systems-fock-models-and-ccr-representations) own their tensor/Fock operator carriers and selected operational model interfaces, while [OperatorAlgebraDynamics D8](../OperatorAlgebraDynamics/README.md#d8-car-weyl-algebras-and-free-equilibrium-states) owns CAR/Weyl algebras and free Fock carriers. [UnboundedOperators UO1–UO5](../OperatorTheory/UnboundedOperators/README.md#milestone-names-and-dependency-order) owns operator domains, closures, spectral calculus, cores and evolution. [RelativisticQuantumFieldTheory RQFT0–RQFT1](../RelativisticQuantumFieldTheory/README.md#layer-0-conventions-test-functions-and-exact-solution-carriers) owns distributional Lorentzian KG/Dirac/Maxwell equations and causal propagators; [RQFT2–RQFT4](../RelativisticQuantumFieldTheory/README.md#layer-2-lorentz-spinors-and-classical-to-quantum-field-bridges) owns spinor-field bridges, free fields, Wightman/Haag–Kastler axioms and their theorem hypotheses; [RQFT5–RQFT6](../RelativisticQuantumFieldTheory/README.md#layer-5-graph-combinatorics-amplitudes-and-formal-perturbation-theory) owns graph distributions, products and renormalization; [RQFT9](../RelativisticQuantumFieldTheory/README.md#layer-9-electromagnetic-examples-and-perturbative-qed) owns perturbative QED examples. Infinite-dimensional path-integral measures are not defined by those formal perturbation targets or by a local action. Coulomb-gauge reachability and Fourier/distribution estimates belong to the explicit RQFT1/RQFT0 targets and their stated PDE/Fourier inputs.

## Scope and ownership

LVF owns general nonlinear field-bundle jets, joint field/parameter jets, jet-dependent
variational transposes, orientation-twisted variational cohomology, admissible classical
Cauchy functionals and their graded bracket, model equation resolutions, and the
Lorentzian Dirac/stress adapters. These extend the linear vector-bundle jets and
smooth-base transposes of PseudodifferentialOperators P1.0. LVF also owns the
all-signature local Yang–Mills equation and identity theory with its positive-metric
comparison (§4.1 above): for a positive metric and a positive definite pairing its
density is −one-half of the curvature-norm density `|F_A|²`, so its Euler one-form is
−D_A†F_A. The Yang–Mills energy on a closed Riemannian manifold and its global
variational calculus are not LVF's: the Scope and ownership of SmoothBundlesConnections
leaves them to SmoothBundlesConnections, Part II.

DifferentialGeometry Layers 0–2, 5–6 and 12 own ordinary forms, orientation, Stokes,
de Rham cohomology and the positive metric/density comparison. SmoothBundlesConnections
B2–B4 owns principal/associated bundles, densities, connections and curvature;
B6.0–B6.1 owns good covers and the constant-coefficient Čech–de Rham comparison.
HopfRinow Layer 1 owns the general nondegenerate metric/family Levi–Civita theory.
IntegrableSystems I3 owns particle mechanics, and SpinRepresentations Layer 7 owns
the real Spin covers. None of these constructions is replanned here.

Real descent and rank are already in Tau Ceti: consume the fixed-point equivalence,
its pure-tensor and inverse formulas, and the rank theorem in
`TauCeti/LinearAlgebra/Complex/Conjugation.lean`. LVF owns the category and polynomial-jet
comparisons. The analytic test-function core of the fundamental lemma is already in
Mathlib; LVF owns its continuous bundle/source-form and jet-realization adapters.
Quantum fields, causal propagators, Fock/operator domains and quantum constraints
remain with the downstream roadmaps named above; they are not prerequisites.

## Exact supplier contracts

**From Mathlib.** Use `ContDiff`, `ContMDiff`, `fderiv`, `FiberBundle`,
`VectorBundle` and `ContMDiffVectorBundle` for smooth finite-dimensional charts and
bundle calculus. Use `MvPolynomial`, `KaehlerDifferential` and `KaehlerDifferential.D`
(`Mathlib/RingTheory/Kaehler/Basic.lean`) for polynomial coefficients and their
universal degree-one derivation; the higher differential complex is constructed in
Layer 1. Use `ExteriorAlgebra` and `SymmetricAlgebra` for the two antifield parities,
`CliffordAlgebra.ι` and `CliffordAlgebra.lift` for the real Clifford representation,
and `Matrix.fromBlocks`, `Matrix.adjugate`, `Matrix.conjTranspose` for its matrices.
The analytic test input is `IsOpen.ae_eq_zero_of_integral_contDiff_smul_eq_zero`
(`Mathlib/Analysis/Distribution/AEEqOfIntegralContDiff.lean`): its coefficient is
locally integrable on an open finite-dimensional real domain and its conclusion
is almost-everywhere vanishing. Everywhere vanishing additionally uses continuity
and full support of the chosen positive smooth density. The positive-metric
comparison uses `CovariantDerivative.leviCivitaConnection` and
`CovariantDerivative.IsLeviCivitaConnection` from
`Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita.lean`, with
its Riemannian bundle hypotheses.

**From Tau Ceti.** Use `TauCeti.realPoints`, `TauCeti.realPointsEquiv`,
`TauCeti.realPointsEquiv_tmul`, `TauCeti.realPointsEquiv_symm_apply`,
`TauCeti.finrank_realPoints`, `TauCeti.finrank_selfAdjoint_submodule`, `TauCeti.tmulConj`
and `TauCeti.tmulConj_baseChange` from `TauCeti/LinearAlgebra/Complex/Conjugation.lean`. The fixed-point carrier
requires a conjugate-linear map; descent requires its involutivity. For a native
star module take `(starLinearEquiv ℂ).toLinearMap` with `star_star`; fixed points
are `selfAdjoint`. The rank identity is valid even without finite dimensionality,
with the native zero finrank in infinite dimension. Use the real/imaginary parts
and decomposition in `Mathlib/LinearAlgebra/Complex/Module.lean` for this adapter.
For finite Dirac use `TauCeti.realCliffordForm`,
`TauCeti.realCliffordThreeOneVectorEquivHermitian`,
`TauCeti.realCliffordThreeOneEvenEquivComplexMatrix_ι`,
`TauCeti.realSpinThreeOneEquivSpecialLinear` and
`TauCeti.realSpinThreeOneEquivSpecialLinear_action` from
`TauCeti/LinearAlgebra/CliffordAlgebra/RealForm/ThreeOne.lean` and
`TauCeti/LinearAlgebra/CliffordAlgebra/Spin/Real/ThreeOne.lean`.
The positive-metric smooth comparison uses
`CovariantDerivative.contMDiffOn_leviCivitaConnection` and
`CovariantDerivative.instContMDiffCovariantDerivativeLeviCivitaConnection` from
`TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/LeviCivita/Regularity.lean`.

**From TauCetiRoadmap.DifferentialGeometry.** Layers 0–2 provide forms, exterior
derivative and orientation; §§5.2–5.5 provide top-form/density integration, Stokes
and homotopy; Layer 6 gives ordinary de Rham cohomology; §§12.3–12.4 provide the
positive metric/divergence/density comparison. Each integral retains that
supplier's support, orientation and boundary hypotheses.

**From TauCetiRoadmap.SmoothBundlesConnections.** B2.1 and B2.4–B2.5 supply
associated bundles, density measures and frames; B3.1–B3.3 and B4.1–B4.2 supply
principal/associated connections, curvature and gauge transformations. B6.0–B6.1
supplies locally finite good covers and constant-coefficient Čech–de Rham
comparison.

**From TauCetiRoadmap.PseudodifferentialOperators.** P1.0 supplies linear
vector-bundle jets, differential-operator factorization, density-dual transpose
and formal adjoint with fixed pairings and positive density. Its coefficients
are smooth base coefficients; evaluation of LVF jet coefficients is compared to it.

**From TauCetiRoadmap.HopfRinow.** Layer 1 supplies smooth nondegenerate
Levi–Civita connections and metric families, including the tensorial connection
variation identity. LVF imposes no completeness or positive signature on this input.

**From TauCetiRoadmap.SymplecticGeometry.IntegrableSystems.** I3 supplies intrinsic
first variation, Cartan form and quasi-invariant currents for time-dependent
particle mechanics; Legendre comparison is local under regularity and global
under hyperregularity.

**From TauCetiRoadmap.RepresentationTheory.SpinRepresentations.** Layer 7 supplies
real Spin covers, their vector action and smooth Lie-algebra comparison; its
norm-±1 covers and the native norm-one subgroup are distinguished.

## References

Ian M. Anderson, [*The Variational Bicomplex* (1989)](https://ncatlab.org/nlab/files/AndersonVariationalBicomplex.pdf), is the primary mathematical source for the infinite-jet variational bicomplex. Chapter 2, §B, Definition 2.11 (printed p44) defines the interior Euler operator; Theorem 2.12 (pp46–47) gives its projection, local horizontal-exact decomposition and naturality, and Corollary 2.13(i), equation(2.42) (p49), gives `E=I∘d_V`; Chapter 4, §A gives the local homotopy for the augmented horizontal rows on a trivial bundle `ℝⁿ×ℝᵐ→ℝⁿ`, explicitly with positive contact degree `q≥1`; Chapter 5, §A globalizes horizontal cohomology on a general fiber bundle, including top-degree Euler augmentation and de Rham obstructions `H^p_{dR}(E)`; Chapter 5, §A, Corollary 5.3 (printed p.197) gives global first variation and Corollary 5.5 (p.200) gives global Lepage existence and uniqueness in dimension one; Theorem 5.9 (pp.203–204) compares the Euler-augmented complex with de Rham cohomology. Chapter 5, §C treats generalized Poincaré–Cartan forms and naturality. These are infinite-jet source results. Their finite-stage filtered-colimit and locally finite-order sheaf versions, including the stated compact-order and fineness hypotheses, are separate LVF obligations rather than consequences of the citation. [Tau Ceti DifferentialGeometry](../DifferentialGeometry/README.md), [PseudodifferentialOperators](../PseudodifferentialOperators/README.md), [SmoothBundlesConnections](../SmoothBundlesConnections/README.md), [IntegrableSystems](../SymplecticGeometry/IntegrableSystems/README.md), and [HopfRinow](../../Completed/HopfRinow/README.md) are the precise named interfaces above.

For LVF6.GlobalDirac metric-path transport and Dirac variation use Bär–Gauduchon–Moroianu, [*Generalized Cylinders in Semi-Riemannian and Spin Geometry*, arXiv:math/0303095v1](https://arxiv.org/abs/math/0303095v1), §5 and Theorem5.1, with §6 for spinor stress-energy. Prove the sign/Clifford and Spin-cover comparison with LVF3.FiniteDirac's conventions; this reference does not replace that adapter.

Barnich–Brandt–Henneaux, [*Local BRST cohomology in gauge theories*, arXiv:hep-th/0002245v3](https://arxiv.org/abs/hep-th/0002245v3), §5.1.3, equations (5.10)–(5.13), pp.31–32; §5.2, Theorem 5.1, pp.33–34; §6.6, equation (6.27), p.48.

Barnich–Fulp–Lada–Stasheff, [*The sh Lie structure of Poisson brackets in field theory*, arXiv:hep-th/9702176v1](https://arxiv.org/abs/hep-th/9702176v1), §3.2, especially equation (27), p.17, on its stated local-functional/horizontal-resolution domain.
