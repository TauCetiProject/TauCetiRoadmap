# Roadmap: geometric braided functors and braid semisimplicity

**Summary.** This roadmap constructs geometric braided functors from complex
braided fusion categories and proves that every colored pure-braid
representation on a tensor-product multiplicity space is semisimple.
It imposes neither a pivotal structure nor a unitary structure. The proof
deforms all the geometric functor's flat bundles and structural maps
simultaneously to their semisimplifications, then uses fusion-category
rigidity and full faithfulness to identify the original functor with
the semisimple one. Consequently the full braid representations of an
arbitrary tensor power, and their finite-dimensional image algebras,
are semisimple.

PivotalSpherical and BraidedFusionAndModularData supply finite monodromy
levels. SchemeAndStackFoundations supplies root stacks and stable pointed
curves; StableReduction supplies clutching and contraction maps. This
roadmap constructs the twisted stacks and their gluing comparisons. CanonicalTensorDeformationsOfLocalSystems
supplies the analytic deformation and its descent;
OcneanuRigidity supplies rigidity of fusion structures and finiteness of compatible braidings.
The result feeds accessible braid towers and localization necessity.

Layer 0 fixes the representation transfer and finite-level inputs.
Layer 1 constructs the geometric spaces and flat bundles. Layer 2
constructs geometric functors and their fusion-category equivalence.
Layer 3 performs deformation and proves colored semisimplicity.
Layer 4 transfers the result to full braid image algebras.

The geometric construction does not use braid semisimplicity as
an input. Its analytic and finite-index algebraic suppliers are separate
roadmaps. The finite image-algebra conclusion does not assert finite
braid image, property F, unitarizability or localization.

## Conventions

- The field is ℂ. Fusion means finite semisimple, rigid, ℂ-linear,
  abelian, simple unit, and finite-dimensional Hom spaces. No positive
  dimensions, pivotal structure or dagger are part of the hypothesis.
- Use native `Category`, `Linear`, `MonoidalCategory`, `BraidedCategory`,
  `RigidCategory`, `Iso`, `ModuleCat`, `LinearMap`, `AlgHom` and the
  finite-semisimple/simple-family interfaces. Finite-dimensional
  multiplicity representations use `FDRep`/`Representation`, with
  semisimplicity of their group-algebra modules.
- Λ is a finite set of simple labels, with distinguished unit 0 and
  dual-label involution. The model linear category consists of finite
  families of finite-dimensional complex vector spaces indexed by Λ.
  Transport arbitrary fusion categories to this model by a chosen
  simple family and retain the equivalence and reindexing maps.
- Pₙ is the pure braid group, normal in Bₙ with quotient Sₙ. For a
  fixed colored tuple, use Pₙ; arbitrary Bₙ elements permute colors.
  The full Bₙ action is on powers of one object or on the direct sum
  over its permuted colored tuples, not on an arbitrary single tuple.
- Mₙᵇ(r) is the smooth proper stack of stable genus-zero r-twisted
  curves with n non-stacky marked points, one output stacky point of
  order r, and a section at that output. Set M₁ᵇ(r)=point.
  In particular M₂ᵇ(r)=Bμᵣ; it is not an ordinary point.
- A flat bundle is semisimple when its finite-dimensional monodromy
  representation is semisimple. A stack's properness or a connection's
  flatness alone does not imply that assertion.

## Layer 0: algebraic inputs

### 0.1 Semisimplicity transfer and faithful image algebras

Use the native theorem
`Representation.isSemisimpleRepresentation_comp_subtype_iff` in
`TauCeti.RepresentationTheory.Semisimple.Restriction`: the subgroup is normal,
its index is nonzero in the coefficient field, and the representation is
finite-dimensional. Apply `TauCeti.BraidGroup.index_pureSubgroup` in
`TauCeti.GroupTheory.SpecificGroups.Braid.Basic` to Pₙ≤Bₙ, of index n!.
Over ℂ, semisimplicity of a finite-dimensional Bₙ representation is thus
equivalent to semisimplicity of its Pₙ restriction. Neither group is finite.
The nonnormal subgroup control below explains why normality cannot be dropped.

If A⊂Endₖ(V) is the image algebra of a finite-dimensional semisimple
representation, prove that its Jacobson radical annihilates all simple
constituents of V, hence V, and is zero by faithful action. The native Artinian faithful-module adapter
`isSemisimpleRing_of_faithful_semisimple_module` proves the radical step.
Use the finite-dimensional radical criterion and Artin–Wedderburn to construct
the split matrix-block presentation over ℂ, its positive block sizes,
central idempotents and invariant projections.

Source: native normal-subgroup restriction and pure-braid index theorems cited above.

*Needs:* Tau Ceti normal-subgroup restriction and pure-braid index theorems;
RepresentationTheory/SemisimpleAlgebras
§§0.1,2.1; native group-algebra, subgroup, finite-index and representation APIs.

**Checks.** In characteristic p the two-dimensional unipotent representation
of Cₚ restricts semisimply to its trivial subgroup but is not semisimple.
For G=GL₂(𝔽₂) and H generated by a nonidentity unipotent matrix,
the natural two-dimensional representation is simple for G but
nonsemisimple for H, although [G:H]=3 is invertible in 𝔽₂.
The upper-triangular subalgebra of M₂(ℂ) has nonzero radical; the
semisimplicity of the ambient endomorphism algebra proves nothing about it.

### 0.2 One finite level without an initial pivotal structure

Use PivotalSpherical §6.8's finite spherical pivotalization and its
braided forgetful comparison. Apply BraidedFusionAndModularData §4.1's Vafa
finite-order theorem there, and descend the
monodromy identities faithfully to the original category. For unequal
colors the double braiding is c_(Y,X)∘c_(X,Y). Produce one common
positive exponent r working for all the simple-label twists in the
sphericalization and for all the boundary-Dehn-twist relations needed
in every tensor arity, using BraidImageFiniteness §0.1 for the colored
braid actions and full-twist identities. Prove the passage from simple labels to composite
tensor products by their finite simple decompositions; do not replace
this by a separate unrelated exponent at each arity.

Source: [God24] §2.3, p. 14, paragraph before Proposition 2.17;
[EGNO] Corollary 8.18.2(i), pp. 233–234, through the named finite-level supplier.

*Needs:* PivotalSpherical §6.8; BraidedFusionAndModularData §4.1;
BraidImageFiniteness §0.1;
native finite simple families, balanced/ribbon equations and faithful functors.

## Layer 1: twisted curves and geometric realization

### 1.1 Root stacks, output sections and structural maps

Construct Mₙᵇ(r) by the boundary-divisor root construction and the
output tangent-root gerbe. Prove smoothness, properness and the
stated low-arity identifications. Construct gluing a second output
into one input, forgetting a unit-labeled input, and permutation of
inputs. Record their actual pullback comparisons, repeated-gluing
identities and interaction with forgetting and permutation. For a
multiple of r, construct the level-change map and all these comparisons.

Source: [God25] §2.1, Notation 2.6 and Remarks 2.3,2.5,2.7, pp. 5–7.

*Needs:* SchemeAndStackFoundations §§1.18,1.19,1.21,4.15;
StableReduction §§3.3,3.6–3.10; native 2-fibre products and line-bundle roots.

### 1.2 Fundamental groupoids with boundary-level relations

Identify the orbifold fundamental groupoid of Mₙᵇ(r) with that of
n-point disk configurations modulo the normal closure of Tδʳ for
the specified boundary Dehn twists. Construct path comparisons
compatible with gluing, forgetting, permutation and level change.
Take from ReductiveGroups Layer 11A the based comparison
π₁(Confₙ(D),[b])≃Bₙ and the ordered-cover identification
π₁(PConfₙ(D),b)≃Pₙ, compatible with the covering permutation
Bₙ→Sₙ and the positive half-twist generators. Transport the plane
basepoint through its specified Sₙ-equivariant plane-to-disc
homeomorphism, and retain the supplier's loop-product/strand-stacking
convention. This is the Artin-identification supplier, rather than a
native fundamental-group comparison. Here prove the passage to framed
configurations, the boundary full twist and the root-stack van Kampen
quotient. Do not confuse an output section with a forgotten tangent direction.

Construct the orbifold groupoid van Kampen comparison on the
étale-chart realization: include objects, path generators, chart-change
arrows, isotropy and the relations from overlap homotopies. Prove its
universal property for local systems and the passage to a pointed
fundamental-group presentation. For a smooth normal-crossings divisor
root chart use local coordinates z_j=w_j^r and the action of μᵣ on
w_j. Identify the meridian in the open complement with that isotropy
generator and impose its r-th power, retaining commuting relations at
divisor intersections. For the output tangent-root gerbe start from
the nonzero tangent-line bundle and quotient its fiber-rotation
generator by its r-th power. Compare this framed configuration
groupoid with the punctured-disk mapping-class groupoid, retaining
the boundary full twist. These constructions belong here; they are
not supplied by the harmonic-metric theorem.

Source: [God25] Remarks 2.3,2.5,2.7, pp. 5–7;
[BB] §§1.1–1.2, pp. 4–5, through ReductiveGroups Layer 11A.

*Needs:* §1.1; ReductiveGroups §11A;
CanonicalTensorDeformationsOfLocalSystems §3.1;
MappingClassGroupsAndCanonicalRepresentations §§0.2–0.3;
native fundamental groupoids and braid/pure-braid group carriers.

### 1.3 Flat bundles from finite-level representations

Use CanonicalTensorDeformationsOfLocalSystems §3.1 for the
analytic/differentiable realization and its §0.1 local-system/flat-bundle
correspondence, retaining finite stabilizer actions. Apply §0.2 to extend the pure-braid
multiplicity representations across the boundary. Prove pullback,
tensor, sum and dual compatibility, and descent of equivariant bundles
under the permutation action. This controls finite orders of boundary
monodromies; it does not claim that the whole braid image is finite.

Source: [God25] §2.4, p. 11, construction of the quasi-inverse.

*Needs:* §§0.2,1.1–1.2; BraidImageFiniteness §0.1;
CanonicalTensorDeformationsOfLocalSystems §§0.1,3.1–3.2.

## Layer 2: geometric braided functors

### 2.1 The full bundle-valued data and coherence

For each n≥1, μ∈Λ and tuple (λ₁,…,λₙ), supply a flat bundle
N(μ;λ₁,…,λₙ) on Mₙᵇ(r). For n=n₁+n₂, specify the connection-preserving
gluing isomorphism on M_(n₁+1)ᵇ(r)×M_n₂ᵇ(r):

q* N(μ;λ₁,…,λₙ) ≅
⊕ν N(μ;λ₁,…,λ_n₁,ν)⊗N(ν;λ_(n₁+1),…,λₙ).

Specify the inverse, the forgetting comparison
f* N(μ;λ₁,…,λₙ)≅N(μ;λ₁,…,λₙ,0), the fixed trivializations
N(λ;λ)≅𝒪, and the permutation comparisons with pullback.
Impose the unique dual-label condition N(0;λ,μ)≠0 exactly for
μ=λ†. Expand repeated gluing, permutation composition, forgetting
and their mixed commutative diagrams as equations of bundle maps.
Construct the groupoid of such functors, allowing label reindexing
and natural isomorphisms commuting with all the structural maps.
Include n₁=0, n₂≥1 in gluing. Derive the singleton identity
N(μ;λ)=0 for μ≠λ from its idempotent nonnegative rank matrix
and the chosen rank-one diagonal trivializations. Retain the actual
isomorphisms, not only their rank equalities.

Source: [God25] Definition 2.12, pp. 8–9.

*Needs:* §§1.1–1.3; native direct sums, tensor products and flat-bundle isomorphisms.

### 2.2 Extraction of braided weak fusion data

On the Λ-colored vector-space model define
[λ]⊗[μ]=⊕ν N(ν;λ,μ)[ν], using the binary fibers and extending
bilinearly. Extract the associator by gluing comparisons and parallel
transport between the two three-input boundary decompositions. Prove
the pentagon, unit triangles and braided hexagons through configuration
paths and structural identities. This gives braided weak fusion data,
not rigidity. The actual duality maps are constructed in §2.3.

Fix the three-input comparison using ordered marked points
(0,t,1;∞), with t increasing from 0 to 1 and the output tangent
section fixed in coordinate 1/z. Lift using positive real branches
in boundary root charts, and compare the limiting fibers with the
two gluing maps. Construct the four-input path homotopies giving the
pentagon and positive half-twist paths giving the hexagons as
equations of transport maps. Derive the dual-label involution and
its rank-one binary multiplicity from the extracted simple-family
identity and the dual-label condition; they are consequences, not substitutes for
the bundle-valued dual condition.

Extract the braiding from the μ₂r action on the descent of the direct
sum of binary bundles to M₂ᵇ(r)/S₂=Bμ₂r. This description includes
unequal labels and fixes the quotient-generator convention.
The positive generator is exp(iπ/r) in μ₂r; its square is the
generator of the labeled μᵣ stabilizer. Prove the permutation
descent and these subgroup maps, rather than replacing the quotient
gerbe by a point or using only equal-colored braidings.

Source: [God25] §2.4 and Figure 2.1, pp. 10–11;
[God24] §5.1, pp. 32–33, the monoidal structure preceding Proposition 5.3.

*Needs:* §§2.1,1.2–1.3;
Tau Ceti simple-family reconstruction; Mathlib braided coherence.

### 2.3 Rigidity of braided weak fusion data

Construct the weak dual functor of the extracted model category from
(Dual): on a simple label λ its weak dual is
N(0;λ,λ†)∨[λ†]. Prove representability of y↦Hom(1,x⊗y) and that
weak duality is an equivalence, retaining the representing natural
isomorphisms. Compare the arrow/monoidal-opposite convention with the
r-category functor z↦Hom(z⊗x,1). For finite split semisimple categories,
the equivalence of the two conventions is the fusion-multiplicity
criterion in [EP], p. 2, footnote 3.

Prove the extracted category is Cauchy complete, ℂ-linear, Hom-finite,
semisimple with simple unit, End(1)=ℂ, and finitely many simple classes. Establish
moderate growth: for each indecomposable x there are real constants
a,b>0 such that dim End(xⁿ)≤a bⁿ for every n≥0. On the finite
simple-label basis let N_x be the tensor-by-x multiplicity matrix;
the multiplicity vector is N_xⁿe₀ and its squared Euclidean norm is
dim End(xⁿ). Choose b≥max(1,‖N_x‖²) and a≥1. Exponential growth
is eventually smaller than factorial growth, so there is m≥1 with
dim End(xᵐ)<m!. Prove this inequality from the finite multiplicities,
without adding a hypothesis on a chosen associator.
Every simple x is non-negligible: the r-category representing
isomorphism sends id_x to a nonzero map from its weak-dual tensor
product to 1, which splits by semisimplicity. Use the braiding to
match the tensor order in the EP definition. Apply [EP] Theorem 1.1 and Corollary 1.3,
pp. 1–2, to construct actual duality maps satisfying the triangle laws.
Do this for every extracted category C_h of §3.1, including h=0:
weak fusion data alone does not justify entering the rigid fusion locus.

Source: [God24] §5.1, p. 33, paragraph before Proposition 5.3;
[God25] §2.4, p. 10, paragraph before Theorem 2.17; [EP], pp. 1–2.

*Needs:* §§2.1–2.2; Mathlib finite-dimensional linear algebra and braided
monoidal categories; Tau Ceti finite semisimple decomposition and simple objects.

### 2.4 Realization and full faithfulness after rigidity

Apply §2.3 to the braided weak fusion data of §2.2 to obtain actual
left and right duals. Retain the duality maps and triangle identities
in the extracted braided fusion category.

Conversely realize Hom(μ,λ₁⊗⋯⊗λₙ) by §1.3 and define structural
maps by partial composition and the unit. Construct the equivalence
of geometric-functor and braided-fusion-category groupoids. For
fullness, a braided equivalence gives comparisons on standard disks;
conjugate along an identification of an arbitrary configuration with
a standard one. Two choices differ by a braid, so equivariance proves
independence and naturality. Every gluing is conjugate to a standard
one, proving compatibility. Retain all actual inverses and label maps.

Source: [God25] Theorem 2.17 and Figure 2.1, pp. 10–11;
[God24] §§5.1–5.4, Theorems 5.6,5.9, pp. 33–37; the fullness
argument is §5.4, pp. 36–37.

*Needs:* §§2.2–2.3,1.2–1.3; BraidImageFiniteness §0.1;
Tau Ceti simple-family reconstruction and categorical equivalences.

## Layer 3: deformation and colored semisimplicity

### 3.1 Deform bundles and structural maps simultaneously

Apply the canonical tensor/pullback-compatible deformation to every
bundle and map of N. Prove N₁=N, N₀ has semisimple flat bundles,
and every N_h satisfies §2.1. On the point and Bμᵣ low-arity stacks,
finite-group characteristic-zero representations are already semisimple,
so the normalized deformation is constant there. Prove this also
preserves permutation descent to Bμ₂r. Consequently the extracted
categories have identical binary tensor data, units and braiding,
while their associators vary continuously through parallel transport.
Polynomial connection coefficients give continuous holonomy, not
polynomial holonomy.

Source: [God25] Proposition 3.18, pp. 18–19, and §5, p. 21.

*Needs:* §§2.1–2.2; CanonicalTensorDeformationsOfLocalSystems §§2.1–2.2,3.1–3.2,4.1;
native Maschke and finite-stabilizer realization.

### 3.2 Constancy of the braided equivalence class

Apply §2.3 to every C_h before placing the family in the rigid
fusion-data locus, a principal open subset of the finite-dimensional
F-symbol parameter scheme. Use characteristic-zero formal rigidity and the
orbit theorem to identify each gauge orbit with a component. On the
complex-point topology prove these finitely many disjoint components
are open and closed. OcneanuRigidity §8.2 gives finitely many braidings
over each fixed associator, so there are finitely many gauge orbits of
associator/braiding pairs with these dimensions. Each pair orbit has the dimension of the associator orbit; prove
that each is open and closed in the complex topology, and the continuous family over connected ℂ
stays in one braided orbit. Retain compatibility with the fixed unit and braiding;
choose an equivalence between the h=1 and h=0 categories,
using the extracted fusion-category comparison of §2.4. No continuous
choice of an equivalence for all h is required for this endpoint theorem.

Source: [God25] Theorem 4.1 and Corollary 4.2, pp. 20–21.

*Needs:* §§3.1,2.3–2.4; OcneanuRigidity §§7.1–7.3,8.1–8.3,9.1;
PresentationsOfMonoidalCategories §§3.1,4.3.

**Checks.** For fusion rules ℤ/2, the four pairs
(1,±1),(−1,±i) are isolated associator/braiding choices.
Constancy of an associator orbit alone does not specify the braiding.

### 3.3 Every colored pure-braid multiplicity module is semisimple

Use full faithfulness of §2.4 to lift the endpoint braided equivalence
to an isomorphism N₁≅N₀ of geometric functors. Thus for every n,
simple output μ and simple tuple (λ₁,…,λₙ), the Pₙ action on
Hom(μ,λ₁⊗⋯⊗λₙ) is isomorphic to a semisimple representation.
Prove invariance under label choices and category equivalence. Extend
to arbitrary colors and arbitrary output objects by finite simple
decompositions and the resulting equivariant multiplicity formulas.

Source: [God25] Theorem 1.1, p. 3, and §5, p. 21.

*Needs:* §§3.1–3.2,2.4; §0.1; BraidImageFiniteness §0.1; native finite-semisimple decomposition and Hom APIs.

## Layer 4: full braid and image algebras

### 4.1 Full braid semisimplicity and the tower input

For every object X and output S, restrict the Bₙ representation on
Hom(S,Xⁿ) to Pₙ, use §3.3 and finite direct sums, then apply finite-index
ascent. Sum over simple outputs to get a faithful semisimple module
for Aₙ=ρₙ(ℂ[Bₙ])⊂End(Xⁿ). Construct the matrix blocks and their
central idempotents by §0.1, with explicit action/kernel comparisons
and tensor juxtaposition maps. Include n=0,1 and zero multiplicity
spaces without asserting every block has nonzero multiplicity there.
Use the left-associated word `tpow X 0=𝟙` and
`tpow X (n+1)=tpow X n⊗X`. The set `braidGens X n` contains
all adjacent braidings and their inverses, transported with associators;
prove by induction that it generates the supplier's full Artin image.
Identify its complex generated subalgebra
`Algebra.adjoin ℂ (End.of '' braidGens X n)` with Aₙ, including
arities zero and one. The suggested headline is
`braidImageAlgebra_semisimple`; its fusion hypotheses include finite
simple classes separately from finite decomposition of each object.
This is the algebraic supplier for accessible towers; maximal-block
growth, transparent-projector accessibility and localization necessity
are downstream targets and are not used to prove this theorem.

Source: deduction of §3.3 via the native normal finite-index theorem
and the faithful image-algebra criterion of §0.1; no independent source theorem is asserted.

*Needs:* §§3.3,0.1; BraidImageFiniteness §0.1;
Tau Ceti finite semisimple decomposition; Mathlib subalgebras and endomorphism rings.

## Scope and ownership

CanonicalTensorDeformationsOfLocalSystems owns harmonic metrics, DD′ formality,
nilpotent extensions, canonical tensor deformation, projective hypercovers
and connection descent. This consumer owns their simultaneous application
to geometric braided functors and the resulting braid semisimplicity.
Tau Ceti supplies generic normal finite-index transfer; semisimple
algebras owns radical and Wedderburn theory. No proof of property F,
unitarizability or localization follows just from semisimplicity.

## Exact supplier contracts

### From PivotalSpherical

§6.8 constructs the finite braided spherical cover and faithful braided
forgetful functor; §10.1 supplies the ribbon twist upstairs. Neither
puts pivotal data on the original category.

### From BraidedFusionAndModularData

§4.1 supplies Vafa finite order over an algebraically closed field of
characteristic zero, without S invertibility or positive dimensions,
and its common exponent, mixed-color double braiding and boundary-full-twist
refinement. This consumer uses its common exponent and mixed-color monodromy identities.

### From BraidImageFiniteness

§0.1 constructs the tensor-power Artin action, colored action between
permuted tensor lists, associator comparisons, pure restriction and full-twist
identities. It is used in §§0.2,1.3,2.4,3.3,4.1. Generic braid actions
are constructed there, independently of this semisimplicity theorem.

### From CanonicalTensorDeformationsOfLocalSystems

§0.1 supplies flat bundles/local systems; §§2.1–2.2 supply normalized
η_h and polynomial connection coefficients; §§3.1–3.2 supply stack
realization, projective hypercovers, descent and semisimplicity descent;
§4.1 supplies continuous holonomy and coherent finite fiber comparisons.
This consumer applies them simultaneously to all structural maps.

### From OcneanuRigidity

§§7.1–7.3 supply the coordinate schemes and gauge orbit comparison;
§§8.1–8.3 and §9.1 supply characteristic-zero fusion rigidity and finitely
many compatible braidings. Section 2.3 here establishes rigidity of each
C_h before these theorems are applied.

### From PresentationsOfMonoidalCategories

§§3.1,4.3 supply finite presentations and the comparison with finite
coherence coordinates used for associator families.

### From SchemeAndStackFoundations

§§1.18–1.19 supply stackification and algebraic/DM stacks, §1.21 supplies
root stacks, and §4.15 supplies stable pointed curves. The twisted
output gerbe and its gluing comparisons are constructed in §1.1 here.

### From StableReduction

§§3.3,3.6–3.10 supply stable-curve clutching, forgetting and contraction
comparisons; §1.1 here lifts them to the specified twisted stacks.

### From ReductiveGroups

Section 11A of Layer 11 is the unique supplier of ordered and unordered plane and
open-disc configurations, their Sₙ-equivariant homeomorphisms and
based Artin identification. It sends the counterclockwise adjacent
half-twist loop to sigma i and identifies the ordered cover with
pureSubgroup n, with its covering permutation equal to permHom.
Transport the chosen basepoint and loop multiplication as specified
there; include n=0,1. Section 1.2 consumes these comparisons and owns
the additional framed configuration, boundary full-twist and root
quotient calculations. The supplier theorem is a roadmap construction
target, not an assertion that the pinned libraries already prove it.

### From MappingClassGroupsAndCanonicalRepresentations

§§0.2–0.3 supply pure mapping-class actions, Dehn twists and boundary
conventions. Section 1.2 here proves the root-chart orbifold quotient.

### From Tau Ceti representation theory

`Representation.isSemisimpleRepresentation_comp_subtype_iff` and
`TauCeti.BraidGroup.index_pureSubgroup` supply normal finite-index transfer
with its exact field/index and finite-dimensional hypotheses.

### From RepresentationTheory/SemisimpleAlgebras

§0.1 supplies the radical criterion and §2.1 supplies chosen split
matrix-block presentations over ℂ. The Artinian faithful-module adapter
is proved directly from the native Jacobson annihilator criterion.

## References

- [God25] P. Godfard, *Semisimplicity of conformal blocks*,
  arXiv:2507.06318v2, Theorem 1.1 (p. 3), §§2–5 (pp. 5–21).
- [God24] P. Godfard, *Hodge structures on conformal blocks*,
  arXiv:2406.07459v2, §2.3 (p. 14), §§5.1–5.4 (pp. 32–37).
- [BB] J. Birman and T. Brendle, *Braids: A Survey*,
  arXiv:math/0409205v2, §§1.1–1.2 (pp. 4–5), through ReductiveGroups Layer 11A.
- [EP] P. Etingof and D. Penneys, *Rigidity of non-negligible objects
  of moderate growth in braided categories*, arXiv:2412.17681v1,
  Theorem 1.1 and Corollary 1.3 (pp. 1–2).
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik,
  *Tensor Categories*, AMS 2015, §§7.21,8.18,9.1.

The Godfard and Etingof–Penneys sources are the specified preprints.
