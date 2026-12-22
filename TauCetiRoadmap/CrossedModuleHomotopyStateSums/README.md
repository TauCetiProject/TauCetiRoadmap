# Roadmap: crossed-module gradings and homotopy state sums

**Summary.** Construct three-dimensional homotopy quantum field theories
from spherical fusion categories graded by a crossed module χ : E → H,
for arbitrary groups E and H. The input records degrees of both objects
and morphisms, and the output is a symmetric strong monoidal functor on
oriented bordisms carrying maps to the crossed module's classifying space.
Prove independence of geometric skeletons, relative gluing and the
cylinder-projector construction of state spaces. The crossed module
1 → G is compared with the G-state-sum HQFT of a spherical G-fusion
category supplied by GradedCentresAndHQFTComparison.

TuraevViroStateSum supplies realized skeletons, their primary moves and
the ungraded contraction and projector comparisons. PivotalSpherical
supplies scalar traces and split-simple pairing interfaces.
HigherGroupoidClassifyingSpaces supplies the nerve, realization and
homotopy groups of a categorical group; AlgebraicTopology supplies
relative homotopy and geometric realization; GeometricTopology supplies
collars and oriented boundary gluing. The native crossed-module library
supplies the boundary, action and Peiffer laws. Layer 0 constructs
graded categories and the filtered target; Layer 1 constructs graded
graph tensors and closed state sums; Layer 2 constructs the bordism
category and HQFT; Layer 3 proves specializations and explicit
calibration examples.

## Conventions

- The crossed module χ : E → H has arbitrary groups E and H and uses
  the native boundary homomorphism and left action h ▷ e. Thus
  χ(h ▷ e) = hχ(e)h⁻¹ and χ(e) ▷ f = efe⁻¹. Finiteness is imposed
  only where it is used: each `I_h` below is finite, and the finiteness
  and invertibility hypotheses of §3.1 are stated there.
- Layer 0 works over a nonzero commutative ring k. An object is simple
  in a k-linear category when its endomorphism module is free of rank 1
  with basis the identity. Hom modules of the graded categories are then
  free of finite rank, and `D` below is required to be invertible in k.
  Layers 1–3 work over a field k, because TuraevViroStateSum, whose
  skeleton and cylinder constructions they extend, fixes a field. The
  field need not have characteristic zero. Every construction retains
  the stated semisimplicity, invertible simple dimensions and invertible
  neutral dimension hypotheses.
- `Hom^e(X,Y)` is a k-submodule of Hom(X,Y). For f of degree e and
  g of degree d, the Lean composite f ≫ g has degree de. For
  homogeneous X and f : X → Y, g : Z → T of degrees e,d,
  f ⊗ g has degree e(|X| ▷ d). Its target object degree is
  χ(e)|X|χ(d)|Z|. A nonzero homogeneous morphism has a unique
  degree; zero belongs to every homogeneous submodule.
- `C¹` has the same objects as C and only degree 1 morphisms. A
  χ-spherical structure requires equal left/right traces of degree 1
  endomorphisms, equivalently that the pivotal category `C¹` is
  spherical. It does not require equal traces of all morphisms in C.
  Ordinary sphericity of the full category is not substituted for it.
- A χ-fusion category has a finite nonempty family `I_h` of simple
  objects of `C¹` in each degree h ∈ H and degree-e semisimple
  decompositions for every e ∈ E. `C¹₁` is the neutral fusion category.
  Set `D = dim(C¹₁) = Σ_{i∈I₁} d_i²` and require D invertible. The
  dimensions `d_i` are spherical trace dimensions, not FP dimensions.
- Use actual compact oriented PL manifolds and the supplier's
  dimension-three smooth comparison. Bordisms have parametrized,
  collared boundaries. Target maps are continuous filtered maps with
  the specified relative homotopy relation; the underlying manifold
  alone does not determine an HQFT morphism.
- Bχ carries the filtration {∗} ⊂ BH ⊂ Bχ. Source filtrations
  retain the graph on each boundary surface. Use outward-normal-first
  boundary orientation and the opposite surface orientation for
  vertex cyclic orders. Tensor products of multiplicity spaces are
  tensor products of modules, using their symmetric reindexing
  maps, not braidings in C.

## Layer 0: two gradings and the target homotopy type

### 0.1 Hom-graded linear categories and degree-sensitive decompositions

Construct an E-Hom-graded k-linear category as an internal direct-sum
decomposition `Hom(X,Y) = ⊕_e Hom^e(X,Y)`, with identities in degree 1
and composition in the product degree de. Give inclusions, homogeneous
projections, finite-support decomposition, extensionality and uniqueness
of the degree of a nonzero morphism. Construct `C¹` as a k-linear
category. `HomGrading` and `degree_unique` in
[Suggested.lean](Suggested.lean) are the suggested forms of the grading
and of the uniqueness statement.

An e-isomorphism has its forward map in degree e and its inverse in
degree e⁻¹. Prove inverse and composition laws and the linear
pre/post-composition isomorphisms between homogeneous Hom modules.
Define an e-direct sum of `X_a` by projections `p_a : X → X_a` of
degree e⁻¹ and inclusions `q_a : X_a → X` of degree e, with
`p_a q_b = δ_ab` and `Σ_a q_a p_a = id_X`, in ordinary function
composition notation. Give the corresponding typed Lean equations.

Define E-semisimplicity by semisimplicity of `C¹` (finite direct sums
of simple objects, no nonzero maps between non-isomorphic simple
objects) and degree-e decompositions into simples of `C¹` for every e.
Prove that homogeneous Hom modules are free of finite rank, the
multiplicities `N_X^{i,e} = rank_k Hom^e(i,X) = rank_k Hom^{e⁻¹}(X,i)`,
the composition pairing and the basis-independent inverse-pairing
tensor. Prove that `Hom^e(i,j)` is free of rank 1 exactly when
i ≅ₑ j and zero otherwise, and the equivalent characterization of
E-semisimplicity by a unique e-isomorphic representative, equivalently
by a left action of E on simple classes. The ordinary semisimplicity
of C is not the definition here.

Source: [SV] §§3.1–3.6, equations (3)–(5), Lemmas 3.1(ii) and 3.2.

*Needs:* Mathlib k-linear and preadditive categories, submodules,
finite-support functions, internal direct sums and free modules of
finite rank; Tau Ceti split-simple decomposition interfaces.

**Check.** In the linearized crossed-module groupoid, the same object
can have nonzero endomorphisms in several kernel degrees. These are
different homogeneous basis maps. The zero map has no unique degree.

### 0.2 Crossed-module fusion categories and pivotal support

Construct χ-graded monoidal data on §0.1's category: nonzero
homogeneous objects with H-degree; degree-1 decomposition of every
object into them; `Hom^e(X,Y) = 0` unless |Y| = χ(e)|X|;
tensor support |X||Y|; homogeneous unit of degree 1; the tensor
degree law from the Conventions; associators and unitors in degree 1.
Prove invariance of object degree under degree-1 isomorphism,
the H-grading of `C¹` and the coker(χ)-grading of C. Distinguish
these two categories and gradings.

Use the native pivotal structure with homogeneous dual X* of degree
|X|⁻¹ and all evaluations/coevaluations in degree 1. Derive the degree
of dual maps from their actual pivotal formulas. Define χ-sphericity
on `C¹` and χ-fusion by §0.1's E-semisimplicity, a simple unit
in `C¹` and finite nonempty `I_h` for every h. Construct the scalar
identification `End¹(𝟙) ≅ k`. Prove invertibility of simple dimensions,
the common component dimension `Σ_{i∈I_h} d_i² = D` and the
degree-sensitive multiplicity sum in [SV] Lemma 4.1.

Construct the linearization and finite additive completion of the
monoidal quotient groupoid supplied by GrCategoriesAndCrossedModules:
objects h ∈ H, basis maps e with
y = χ(e)x, composition fe, tensor label e(x ▷ f), dual h⁻¹.
Prove its χ-fusion and χ-spherical structure, and D = 1. Use the
native quotient groupoid and crossed-module action; the graded
linear/additive completion is the target here, not a second construction
of that groupoid's monoidal structure.

Source: [SV] §§4.1–4.4, 4.8–4.12, equation (8), Lemma 4.1.

*Needs:* §0.1; GrCategoriesAndCrossedModules §2.1;
PivotalSpherical §§2.1, 3.1–3.3;
Tau Ceti crossed-module boundary/action, quotient groupoid and pivotal
structures; Mathlib monoidal categories and finite additive completion.

**Checks.** χ = (1 → G) recovers ordinary G-grading. For χ =
(A → 1), A abelian, all object degrees are trivial but morphism
degrees still matter. For the conjugation crossed module S₃ → S₃,
the tensor label uses the source object x, not its target χ(e)x.

### 0.3 Classifying-space models and labeled geometric skeletons

Take Bχ to be the realization of the geometric nerve that
HigherGroupoidClassifyingSpaces §§1.1–1.3 constructs, applied to the
monoidal quotient groupoid of GrCategoriesAndCrossedModules §2.1 in
the ordinary categorical-group case of HigherGroupoidClassifyingSpaces
§1.4. Its reduced CW structure, functoriality in crossed-module
morphisms through `TauCeti.CrossedModule.Hom.functor` with its monoidal
comparisons, and the absolute homotopy groups π₁(Bχ) ≅ coker χ,
π₂(Bχ) ≅ ker χ and `π_n(Bχ) = 0` for n ≥ 3 are obtained from those
two suppliers; they are not reconstructed here. The targets of this
section are the reduced subcomplex BH ⊂ Bχ, a classifying space of H
containing all 1-cells of Bχ, the filtration {∗} ⊂ BH ⊂ Bχ, its
naturality in crossed-module morphisms, and the identification of the
boundary map π₂(Bχ,BH) → π₁(BH) with the crossed module χ : E → H.

For realized geometric skeletons P ⊂ M, define H-labels α on regions
and E-labels β on oriented-edge/adjacent-ball flags. For the cyclic
branches `b₁,…,b_n` at an edge and signs `ε_j`, impose

```text
χ(β(e,B)) = α(b₁)^ε₁ ⋯ α(b_n)^ε_n,
β(e,succ B) = α(b₁)^(−ε₁) ▷ β(e,B),
β(−e,B) = β(e,B)⁻¹.
```

This section constructs pre-labelings with their region/edge equations.
The full vertex-labeling condition is defined after the graph-grade
construction, in §1.2.
Construct the gauge group Map(Ball(P),H) × Map(Reg(P),E) with its
semidirect multiplication, the transport arcs between ball centres and
the transported edge labels of [SV] formulas (23)–(24). That these
formulas define a left action on full χ-labelings is proved in §1.2,
where full labelings are available; no action on arbitrary pre-labelings
is asserted.

Retain the actual attaching and flag data for the four primary moves.
The full-labeling map classification, vertex extension and labeled
move completeness belong to §1.2, where graph grade is available.

Source: [SV] §§2.4–2.5, 6.3–6.9, equations (20)–(24),
Lemmas 6.1 and 6.4. The label-to-map comparisons are proved after
the graph-grade construction, not assumed for every pre-labeling.

*Needs:* §0.2; HigherGroupoidClassifyingSpaces §§1.1–1.4;
GrCategoriesAndCrossedModules §2.1; TuraevViroStateSum §0.2;
AlgebraicTopology §§4.7, 8.1–8.2;
Mathlib simplicial objects, fundamental and relative homotopy groups;
Tau Ceti crossed-module morphisms and geometric realization.

**Check.** A lens-space labeling is a pair (h,e) with `χ(e) = h^p`
and h ▷ e = e. Forgetting the second condition need not give a
full labeling. General region surfaces need not represent every
map class until the disk-region refinement is constructed.

## Layer 1: graded graph tensors and state sums

### 1.1 Graded cyclic spaces, graph grade and spherical evaluation

Construct a χ-cyclic set from a finite nonempty cyclic set S with
α : S → H, β : S → E and signs ε. Impose
`χ(β(s)) = ∏_{t starting at s} α(t)^ε(t)` and
`β(succ s) = α(s)^(−ε(s)) ▷ β(s)`. For colors `X_s` of degree α(s),
construct

```text
H_s = Hom^{β(s)}(𝟙, X_s^ε(s) ⊗ ⋯),
```

with the specified parenthesization. Construct pivotal rotation maps
`p_{s,t} : H_s ≅ H_t`, prove their degree law and full coherence, and
take their compatible-family limit H(S). The dual cyclic set reverses
order and signs and has `β^op(s) = β(succ s)⁻¹`. Construct the
nondegenerate pairing with `H(S^op)`, its inverse tensor, and all
rotation/duality comparisons. Use graded partitions from §0.1.

Construct colored χ-graphs and their vertex multiplicity spaces.
For a planar graph use disjoint connecting arcs from the exterior
basepoint to vertex loops; multiply the transported E-labels in
their induced cyclic order to define its grade. Prove this lies in
ker χ and is independent of arcs and ordering, using the Peiffer
identity. Prove disjoint-union multiplicativity and behavior under
orientation reversal. Define a 1-spherical χ-graph on S² by grade 1.
Construct its scalar-valued pivotal evaluation tensor and prove
independence of the point at infinity using χ-sphericity, with all
contractions landing in degree 1. An arbitrary planar graph grade
in ker χ need not be 1.

Source: [SV] §§5.1–5.8, equations (16)–(19), Lemma 5.1.
Rotations and inverse-pairing tensors are specified by evaluation and
coevaluation compositions, not by a braiding or unnamed pictures.

*Needs:* §§0.1–0.3; DiagrammaticCoherence §§4.1, 5.1;
TuraevViroStateSum §0.1; PivotalSpherical §§2.1, 3.1–3.3;
Mathlib finite tensor products, linear duals and limits of coherent
linear isomorphisms.

**Check.** The opposite cyclic set needs the successor-shifted inverse
β-label, not just pointwise β(s)⁻¹. For E = 1, these spaces agree
with the ordinary cyclic spaces, restricted to the given H-degrees.

### 1.2 Full labelings, move completeness and closed state sums

Turn a pre-labeling into a χ-graph on each vertex link and define a
full labeling by requiring grade 1 at every link. Prove that §0.3's
gauge formulas define a left action of the gauge group on full
labelings. Construct the map from gauge classes to [M,Bχ]; prove
injectivity for general region surfaces and bijectivity for
disk-region skeletons. Construct χ-skeletons representing every map
class by disk-region refinement.
Define the local label changes on all four primary moves using their
actual attaching data and §0.3's region/edge equations. For the
[SV] numbering, T₀ (bubble) chooses the new disk's positive-side
H-label and boundary E-label freely, and determines the negative-side
H-label by the boundary equation; T₁ (phantom edge) gives the new
edge E-label 1; T₂ (edge collapse) permits any E-label on the
collapsed edge; T₃ (percolation) chooses the new boundary E-label
and determines the new disk's H-label. Prove that the free choices
give gauge-equivalent labelings. The inverse phantom deletion
requires E-label 1 and compatible orientations; the inverse vertex
stretch determines its new E-label from 1-sphericity. Retain the
one-loop, three-valent boundary condition for inverse percolation.
Prove their
vertex extension, compatibility with the represented map and labeled
move completeness. Include independence of flags, orientations and
disk refinements. A pre-labeling alone need not extend over vertices.

For a χ-skeleton of (M,g), sum only over colors `c(r) ∈ I_{α(r)}`;
there are finitely many because each `I_h` and Reg(P) are finite.
Construct its graded edge spaces, inverse-pairing tensors and vertex
functionals. Contract each unoriented edge once, retaining both flags
of a loop edge, and define

```text
Z_C(M,g) = D^(−b(P)) Σ_c (∏_r d_{c(r)}^Euler(r)) Contr_P(c),
```

where b(P) counts complementary balls. Derive the graded partition
and dimension identities needed for each primary move, including
the finite component sum D, and prove invariance and descent to the
actual homotopy class g. Prove independence of simple representatives
and spherical graded-equivalence transport. Prove disjoint-union
multiplicativity and `Z_C(S³,const) = D⁻¹`, from the constant-map
comparison with the Turaev–Viro invariant of `C¹₁` below and the
supplier's sphere value.

For S¹×S², take a point p ∈ S¹, an embedded loop γ ⊂ S², and the
one-vertex, one-edge skeleton P = ({p}×S²) ∪ (S¹×γ), with two disk
regions, one annulus region and two complementary balls. A χ-labeling
of P is a tuple ℓ = (x,y,z,e) ∈ H³ × E with χ(e) = z⁻¹xzy, where x,y
label the disks and z the annulus; let `g_ℓ` be the class it
represents. Prove `Z_C(S¹×S²,g_ℓ) = 1` for every such ℓ. Because P
has an annulus region, Lemma 6.1 gives only injectivity here: the
classes `g_ℓ` need not exhaust [S¹×S²,Bχ], and no value is asserted
for other classes. §3.1's Check exhibits a class with invariant 0.

Source: [SV] §7.1, formula (27), Theorem 7.1, the remark after it on
constant maps, §6.3 formulas (23)–(24), Examples 7.2–7.3, and §7.6.
The S¹×S² calculation uses Lemma 4.1 and the common component
dimension (8), not the constant-map specialization alone.

*Needs:* §§0.1–0.3, 1.1; TuraevViroStateSum §§1.1–1.2;
Mathlib finite sums, contractions and integer scalar powers.

**Checks.** A constant g gives `TV_{C¹₁}(M)`, not TV of all C.
For the untwisted linearized crossed-module model of §0.2,
`Z_C(M,g) = 1` for every closed (M,g). This does not establish the
general cocycle-twisted cohomological formula conjectured in [SV] §7.4.

## Layer 2: relative target maps and the HQFT

### 2.1 Filtered surface maps and the actual bordism category

For a surface Σ with a graph σ dual to a geometric skeleton, define
`[Σ,Bχ]_σ` as filtered maps (σ₀ ⊂ σ ⊂ Σ) → ({∗} ⊂ BH ⊂ Bχ),
modulo homotopies fixed on σ₀ and remaining in BH on σ. Give the
analogous boundary filtration on compact 3-manifolds, restriction,
homotopy extension and change-of-dual-graph comparisons.

Construct χ-surfaces (Σ,σ,f), their opposites and χ-bordisms with
boundary parametrization −Σ₀ ⊔ Σ₁ ≅ ∂M. Quotient by orientation-
preserving homeomorphisms respecting the parametrization and target
map class. Define gluing by compatible filtered representatives and
prove independence of representatives using the 2-type property.
Prove associativity, the cylinder unit and the symmetric monoidal
disjoint-union laws. Give the smooth/PL comparison on this category.
Define HQFTs as symmetric strong monoidal functors to ModuleCat k.

Construct relative χ-skeletons with prescribed boundary maps and
prove label-to-map and move-completeness statements relative to the
boundary, including the relative version of §1.2's gauge action.
Boundary dual graphs and half-open complementary balls
are retained. Extend §1.2's contraction to boundary vectors in
H(∂M,d), prove relative invariance and the opposite-boundary duality
H(−Σ,d) ≅ H(Σ,d)*. All multiplicity comparisons use §1.1's
compatible-family construction.

Source: [SV] §§8.1–8.8 and 9.1–9.5, Lemmas 9.1–9.2,
Theorem 9.3. Homeomorphism here is realized in the PL category,
with the supplier's smooth comparison, rather than a purely formal
incidence quotient.

*Needs:* §§0.3, 1.1–1.2; TuraevViroStateSum §2.1;
GeometricTopology §§1.1, 1.3, 11.2–11.3;
AlgebraicTopology §4.5; Mathlib categories, linear duals and homotopies.

### 2.2 Outgoing normalization, projector images and functor laws

For ξ : Σ₀ → Σ₁ and boundary colors d₀,d₁, identify the relative
vector with a map Υ : H(Σ₀,d₀) → H(Σ₁,d₁) by incoming duality.
Define

```text
A(ξ;d₀,d₁) = D^v(σ₁) d(d₁)⁻¹ Υ(Z_C(M,σ,g,d₀∪d₁)),
```

where v(σ₁) counts outgoing graph vertices and d(d₁) is the product
of outgoing edge-color dimensions. Prove the typed gluing formula

```text
A(ξ₁ξ₀;d₀,d₁) = Σ_d A(ξ₁;d,d₁) ∘ A(ξ₀;d₀,d).
```

The outgoing argument of the first factor is d₁, not d₀. Track
the changes of complementary balls and region Euler characteristics
under boundary gluing; they supply both normalization factors.

Form `V°(Σ) = ⊕_d H(Σ,d)`, the block map A°(ξ), and the cylinder
projector `p_Σ = A°(id_Σ)`. Use the supplier's cylinder-image interface
to construct `V(Σ) = im p_Σ`, the induced bordism maps and coherent
change-of-graph comparisons. Prove identity and composition on
these images, finite-dimensionality, symmetric strong monoidal
structure and independence of I. Prove that closed-bordism scalars
agree with §1.2. Restriction to mapping cylinders gives an honest
representation of the χ-surface mapping class group; prove isotopy
invariance without claiming image finiteness.

Source: [SV] §§9.6–9.7, equation (38), Lemma 9.4, equation (39)
and Theorem 9.5. The displayed output-color argument corrects the
type mismatch in the printed Lemma 9.4 formula.

*Needs:* §2.1; TuraevViroStateSum §§2.2–2.3;
Mathlib finite direct sums, ranges of linear maps, symmetric monoidal
functors and finite-dimensional vector spaces.

**Check.** The cylinder acts as identity on `im p_Σ`, rather than
on the unprojected sum V°(Σ). Matrix multiplication with two
distinct boundary-color index sets detects the wrong d₀ output
argument in the gluing formula.

## Layer 3: comparisons and explicit inputs

### 3.1 Aspherical targets, constant maps and phantom-map controls

For χ = (1 → G), with G an arbitrary group, construct the comparison
Bχ ≃ BG and the equivalence of χ-surfaces/bordisms with pointed
surfaces/bordisms carrying pointed maps to BG. Compare the filtered
homotopy relation with ordinary pointed homotopy, and the graded
algebra input with ordinary spherical G-fusion categories. Prove that
the closed invariants and the HQFT of §§1.2 and 2.2 agree, with the
same neutral D normalization, with the empty-graph G-state-sum
invariants and HQFT supplied by GradedCentresAndHQFTComparison §3.3.
That supplier owns the arbitrary-G skeleton state sum; this section
constructs only the comparison and does not build a second G-skeleton
state sum.

For any χ, restrict to constant target maps and prove the symmetric
monoidal comparison with the ordinary Turaev–Viro theory of `C¹₁`.
For the native linearized crossed-module model, prove the all-map
closed invariant 1 by the explicit graded contractions.

For a morphism φ = (ψ,ϕ) from χ : E → H to χ' : E' → H' with ψ,ϕ
surjective and ker ψ ∩ ker χ = 1, and ker ϕ finite, construct the
push-forward Hom grading by summing over ψ-fibres, object degrees
through ϕ, and the χ'-fusion/spherical comparisons. Set
`d_φ = |ker ϕ|/|ker ψ|`, prove this is a positive integer and
`D_{φ_*C} = d_φ D_C`. Assume further that ker χ' is finite and that
|ker ϕ|, |ker χ'| and `D_C` are nonzero in k. Prove Theorem 7.2's
formula for connected pointed closed M, the sum running over pointed
classes:

```text
Z_{φ_*C}(M,g') = d_φ⁻¹ Σ_{g ∈ [M,Bχ]_*, Bφ∘g = g'}
  (|π₁(Map_*(M,Bχ'),g')| / |π₁(Map_*(M,Bχ),g)|) Z_C(M,g).
```

Prove finiteness of the sum and of the mapping-space groups, and that
their cardinalities are nonzero in k, before division.
Use this transfer to derive the examples below, rather than a naive
count of free homotopy classes.

For E finite, construct the χ-vect model from H⋉E-graded vector spaces
as in [SV] Example 4.15, with (x,e)(y,f) = (xy,e(x ▷ f)),
ι(e) = (1,e) and ϕ(h,e) = χ(e)h. Construct the push-forward
from the inclusion crossed module ι to χ, and prove D = |E|.
H need not be finite. In characteristic zero prove its Example 7.11
formula

```text
Z_{χ-vect}(M,g) = |π₁(Map_*(M,Bχ),g)| |E|⁻¹
                 |{l ∈ [M,BH]_* : i∘l = g}|,
```

for connected pointed closed M, where i : BH → Bχ is the canonical
inclusion. Construct the finite lift set and mapping-space group in
this expression. Deduce that the invariant is nonzero exactly when
g lifts through i.

Give Example 7.10 with k = ℚ, E = C₂,
H = C₂×C₃, χ(a) = (a,1), and the push-forward to χ' : C₂ → 1.
For target Bχ' ≃ K(C₂,2) compute the RP³ invariant as 1/3 on
the null class and 0 on the other class. Prove H²(C₃,C₂) = 0
by the finite cyclic cohomology comparison with trivial action;
compute H¹(RP³,C₂) and H¹(RP³,C₃) from its cellular complex.
These maps induce trivial maps on homotopy groups; replacing
the target map by its induced π₁/π₂ maps loses information.

Source: [SV] §§4.14–4.15, 7.9–7.12, Theorem 7.2, formula (31);
Remark 4.11, §8.8 and the remark after Theorem 7.1.

*Needs:* §§0.1–0.3, 1.2, 2.1–2.2;
GradedCentresAndHQFTComparison §3.3;
ClassifyingSpaces §§1.1–1.3, 2.2;
AlgebraicTopology §§4.1–4.3, 8.8, 8.10–8.11;
TuraevViroStateSum §§2.1–2.3; CohomologyOfGroups §6.1;
Mathlib finite-group actions, cyclic group cohomology and cardinalities.

**Check.** For χ = (C₂ → 1) and C = χ-vect over ℚ, D = |E| = 2,
Bχ ≃ K(C₂,2) and BH is a point. Compute
[S¹×S²,Bχ] ≅ H²(S¹×S²;C₂) ≅ C₂ from the cellular complex. For the
nonzero class the lift set in the χ-vect formula is empty, so the
invariant is 0. For the null class c, the computation of [SV]
Example 7.10 gives `π₁(Map_*(S¹×S²,Bχ),c)` ≅ H¹(S¹×S²;C₂) ≅ C₂ and the
lift set is a single point, so the invariant is 2·2⁻¹·1 = 1. The value
1 of §1.2 is therefore a statement about the classes `g_ℓ`, not about
every class in [S¹×S²,Bχ].

## Scope and ownership

This roadmap owns Hom grading, χ-grading, the filtered pair
{∗} ⊂ BH ⊂ Bχ with its relative crossed-module comparison, graded
cyclic and graph tensors, labeled-skeleton map comparisons and the
corresponding state-sum HQFT for an arbitrary crossed module. It
extends the ungraded skeleton and cylinder theory without duplicating
those constructions. Generic pivotal traces, ordinary relative homotopy,
PL manifolds and boundary gluing retain their supplier owners. The
native crossed-module groupoid is reused; its monoidal structure is
supplied by GrCategoriesAndCrossedModules. The geometric nerve of the
crossed module's categorical group, its realization and its absolute
homotopy groups are owned by HigherGroupoidClassifyingSpaces. The
graph-free G-skeleton state sum and HQFT of a spherical G-fusion
category for arbitrary G are owned by GradedCentresAndHQFTComparison
§3.3; §3.1 here proves only their comparison with the χ = (1 → G)
specialization. No Gr-category cohomological classification is
required here.

Through χ = (1 → G) the target recovers the Turaev–Virelizier
state-sum invariant and HQFT of a spherical G-fusion category, as
restated in [SV] after Theorem 7.1 and in §8.8. The surgery HQFT,
graded-centre comparison, complete classification of HQFTs, extended
theories with corners and the cocycle-twisted cohomological conjecture
of [SV] §7.4 are outside this specification.

## Exact supplier contracts

### From GrCategoriesAndCrossedModules

§2.1 supplies the monoidal structure on the native crossed-module
quotient groupoid with object product xy and tensor label e(x ▷ f),
its component/cokernel and unit-automorphism/kernel identifications,
and the monoidal functors induced by crossed-module morphisms.
Its Gr-category classification is not needed. The graded linearization
and additive completion are constructed here.

### From HigherGroupoidClassifyingSpaces

§§1.1–1.3 supply the geometric nerve, its reduced one-vertex property,
functoriality for normalized monoidal homomorphisms, realization and
the normalized homotopy-group calculation; §1.4 supplies the ordinary
categorical-group case. Applied to the quotient groupoid above these
give Bχ and π₁(Bχ) ≅ coker χ, π₂(Bχ) ≅ ker χ, with vanishing higher
groups. The subcomplex BH, the filtration and the relative boundary
comparison are constructed here.

### From TuraevViroStateSum

§0.1 supplies ordinary cyclic pairings; §0.2 supplies realized skeletons
and closed/relative primary moves; §§1.1–1.2 supply the ungraded
contraction and normalization comparison, including the sphere value;
§2.1 supplies oriented bordism gluing; §§2.2–2.3 supply the generic
cylinder-image interface and the ordinary state-sum TQFT. Hom degrees,
target maps and graded move identities are constructed here.

### From GradedCentresAndHQFTComparison

§3.3 supplies, for a spherical G-fusion category with invertible D and
an arbitrary group G, the G-skeleton state sum, its cylinder-image
spaces and the empty-graph G-state-sum HQFT. §3.1 here compares the
χ = (1 → G) case with it and does not rebuild it.

### From PivotalSpherical and DiagrammaticCoherence

PivotalSpherical §2.1 supplies scalar trace formulas over a commutative
ring and §§3.1–3.3 composition pairings, dual bases and split-simple
families, applied to `C¹` with its inherited pivotal structure and
`End¹(𝟙) ≅ k`.
These scalar hypotheses are not imposed on the full category C,
whose unit endomorphisms can have several kernel-degree components.
DiagrammaticCoherence §§4.1, 5.1 supplies pivotal evaluation and its
planar isotopy identities. Apply them with the Hom-degree support
proved here; no ordinary full-category spherical hypothesis is added.

### From AlgebraicTopology and ClassifyingSpaces

AlgebraicTopology §4.5 supplies relative homotopy extension,
§4.7 geometric simplicial realization, §§8.1–8.2 relative homotopy
and Kan comparisons, and §§8.8, 8.11 the group-classifying and mapping-
space comparisons. §§4.1–4.3 and 8.10 supply the cellular and ordinary
cohomological representability comparisons used in the RP³ and S¹×S²
examples. The relative crossed module of the filtered pair is an
explicit target here. ClassifyingSpaces §§1.1–1.3
supplies the pointed aspherical comparison for the χ = (1 → G)
specialization, and §2.2 compares BG cohomology with group cohomology.
None of these suppliers is taken to classify all
connected 2-types by itself.

### From CohomologyOfGroups

§6.1 supplies normalized cochains and their cohomology comparison.
Use Mathlib's finite cyclic group cohomology API for the explicit
H²(C₃,C₂) calculation with trivial action. This is not a χ-cocycle
classification or the general conjecture of [SV] §7.4.

### From GeometricTopology and the native libraries

GeometricTopology §§1.1, 1.3 supplies collars and gluing and
§§11.2–11.3 the PL/smooth realization comparisons. Use Mathlib's
linear categories, submodules, free modules, finite direct sums,
simplicial objects, homotopies, linear maps and ModuleCat. Use Tau
Ceti's `TauCeti.CrossedModule.boundary`, `TauCeti.CrossedModule.act`,
`TauCeti.CrossedModule.boundary_act`,
`TauCeti.CrossedModule.act_boundary`, `TauCeti.CrossedModule.Hom`,
`TauCeti.CrossedModule.ker_le_center`,
`TauCeti.CrossedModule.normal_range_boundary` and
`TauCeti.CrossedModule.QuotientCategory`.

## References

- [SV] Sözer and Virelizier, [*Monoidal categories graded by crossed
  modules and 3-dimensional HQFTs*](https://arxiv.org/abs/2207.06534),
  arXiv v3, 29 May 2023. The section/theorem locators refer to this
  version. §§3–5 supply the algebra; §§6–7 labeled closed skeletons
  and state sums; §§8–9 filtered bordisms and the state-sum HQFT.
  Diagram formulas are expanded into typed pivotal compositions in the
  targets.
- Turaev and Virelizier, *On 3-dimensional Homotopy Quantum Field
  Theory, Part I*, International Journal of Mathematics 23 (2012),
  1250094. The aspherical comparison above uses its restatement in
  [SV] Remark 4.11, §8.8 and the remark after Theorem 7.1.
- Sözer and Virelizier, [*3d TQFTs and 3-manifold invariants*](https://arxiv.org/abs/2401.10587),
  arXiv v1, §7.3, for the distinction between homotopy 1-type and
  2-type constructions and the separate graded-centre comparison.

Prepared aided by Muse Spark and Codex.
