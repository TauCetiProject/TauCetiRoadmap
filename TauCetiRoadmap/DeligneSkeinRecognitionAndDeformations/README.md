# Roadmap: Deligne skein recognition and deformations

**Summary.** Construct the reduced-generator skein categories Sₜ over commutative
rings, with morphism bases indexed by partitions without singleton blocks.
The generator has dimension t−1. For t invertible, additive and idempotent
completion gives Deligne Rep(Sₜ); raw S₀ remains a different model from
Deligne's raw S₀ category. Recognition works over rings with 2 invertible:
the specified diagram bases through four points and a free rank-one negative
rotation eigenspace yield a ribbon functor from Sₜ after an invertible rescaling.
Over ℂ every finite-free marked infinitesimal ribbon deformation of raw Sₜ comes from
changing t. The build includes finite-order deformations and coherent formal
families, retaining their reduction markings and actual comparison maps.

DiagrammaticCoherence supplies free ribbon categories and their interpretation
functors. SpidersAndWebs supplies linear presentations and tensor-ideal quotients.
TemperleyLieb supplies additive/Karoubi envelopes and monoidal extension.
DeligneInterpolationCategories supplies the partition model and completed
symmetric interpolation category. Tau Ceti pivotal theory supplies duals,
traces and rotation. Layers 0–1 build marked diagrams, lifting and Frobenius
models; Layer 2 constructs the reduced generator and basis; Layers 3–4
prove recognition and the nilpotent/formal comparisons.

## Conventions

R is a commutative ring. “Finite-free category” means each Hom module is
finitely generated free, not finitely many objects or simple objects.
Use specified finite bases, not numerical ranks as a replacement for them.
The zero ring is allowed in diagram constructions; numerical rank uniqueness
carries nontriviality. Deformation classification is over ℂ, with
Aₙ=ℂ[h]/(hⁿ⁺¹).

Use native Category, MonoidalCategory, Preadditive, Linear, monoidal
linearity, RigidCategory and ribbon structures, and Tau Ceti PivotalCategory.
Right duals are primary. Write p_X : X → X**; symmetric self-duality
s : X ≅ X* satisfies s*∘p_X=s. Composition f∘g applies g first and is
g ≫ f in Lean. Include actual associators/unitors in tensor composites.

A marked trivalent category has a generator X, symmetric s and a rotationally
invariant τ : X⊗X → X. Every object is isomorphic to Xⁿ for some natural n.
Its box space is Hom(Xⁿ,𝟙); use bending to compare Hom(Xᵐ,Xⁿ) with
the (m+n)-box space. A marked functor is R-linear and strong pivotal monoidal,
or ribbon, with F(X)≅X′ preserving s,τ. Marked equivalence is stronger
than ordinary monoidal equivalence.

For four-box diagrams, label boundary flags counterclockwise 0,1,2,3 starting
at the upper right. A is {0,3}|{1,2}, B is {0,1}|{2,3}. I is the
two-vertex tree with cherries {0,1} and {2,3}, H its positive quarter-turn.
C is the crossing {0,2} with {1,3}, the latter over the former.
Quarter-turn sends C to its inverse; half-turn fixes these named diagrams
by ribbon isotopy and rotational vertex symmetry. This is not an
involutivity axiom for arbitrary four-box rotation.

Every deformation retains a specified reduction equivalence. Rescaling by
units is allowed in deformation equivalence only when both reduce to 1.
Raw categories and additive/idempotent completions are distinct. Formal
families are compatible towers of finite-free categories at every level, with
fixed Hom ranks and coherent specified bases, and their
h-adically complete inverse-limit category, not unrelated finite-order
equivalences.

## Layer 0: marked presentations and lifting

### 0.1 Trivalent categories and marked evaluation

Construct the native-data marked trivalent interface. Vertex rotation is τ:
insert coevaluation into X⊗X, apply s⊗τ⊗s⁻¹ and evaluate the first two
factors, giving the coherent map
X⊗X → X⊗X⊗X⊗X* → X*⊗X⊗X → X.
The first box bases have sizes 1,0,1,1: identity of 𝟙, empty basis,
bent identity of X, bent vertex.

Specialize DiagrammaticCoherence §7.1's free ribbon category to the tensor
signature with one object X, a self-duality isomorphism s : X ≅ X*, and
a coupon τ : X⊗X → X. Apply SpidersAndWebs §0.1's monoidal R-linearization
and §0.2's generated tensor-ideal quotient to impose symmetric self-duality
and vertex-rotation invariance; call the resulting category RibTri_R.
Use DiagrammaticCoherence §§0.1–0.3's signature, congruence and interpretation
APIs, rather than constructing another free ribbon or isotopy quotient.
For planar evaluations specialize SpidersAndWebs §0.3's pivotal presentation.
Construct the trivalent specialization, tensor-power skeleton on natural
number objects, cyclic vertex orders, boundary flags and marked evaluation.
Transport composition, tensor, cups, caps, framed crossings and native
pivotal/ribbon structures from these suppliers. Generation means marked
evaluation is full: every morphism is a finite R-linear combination of diagrams.
Construct marked functors, transformations, composition, inverses and
extensionality. Do not add nondegenerate trace pairings.

*Needs:* DiagrammaticCoherence §§0.1–0.3, 7.1; SpidersAndWebs §§0.1–0.3;
Tau Ceti native pivotalIsoApp,
pivotalRotate and right-dual APIs; Mathlib monoidal categories, Finsupp,
Linear and finite bases.

Source: [SS] §2.1, trivalent categories and trivalent functors. The native
pivotal vocabulary uses `TauCeti.PivotalCategory`, `TauCeti.pivotalIsoApp`
and `TauCeti.pivotalRotate`.

### 0.2 Integral rescaling autoequivalences

For units u,v and D : m → n with V vertices, define the coefficient
u^((m−n−V)/2)v^V. Prove parity by edge incidences, including closed
components, gluing/tensor additivity and isotopy/pivotal/ribbon compatibility.
Use integer exponents of units, not natural subtraction or a square root.
Construct the inverse at u⁻¹,v⁻¹.

Caps X⊗X → 𝟙 scale by u and cups 𝟙 → X⊗X by u⁻¹.
The vertex τ : X⊗X → X scales by v; its bent version X → X⊗X
scales by u⁻¹v. A bigon X → X scales by u⁻¹v².
Construct ordinary equivalence after replacing
(s,τ) by (us,vτ), together with the evaluation comparison and marked data.
It is not an unqualified marked equivalence preserving the old s,τ.

*Needs:* §0.1; Mathlib integer parity and powers of units.

Source: [SS] §2.1, Definition 2.6 and Lemma 2.7.

### 0.3 Nilpotent lifting and base change

Construct scalar extension on Hom modules, induced composition/tensor and
native pivotal/ribbon structure, reduction and iterated-base-change
comparisons. For a nilpotent ideal J, prove a map of finite projective
A-modules that is an isomorphism modulo J is an isomorphism. Lifts of a
finite basis modulo J form a basis. Use projective splitting and Nakayama
on the kernel; finite generation alone is not this isomorphism hypothesis.

Construct reduction of corners and nilpotent lifting of idempotents,
conjugacy of lifts and lifting of corner isomorphisms. Compare completion
of a deformation with deformation of completion. Functors whose reduction
is a marked equivalence become fully faithful by the actual Hom lifting
hypotheses; lift object isomorphisms for essential surjectivity.

*Needs:* §0.1; Mathlib tensor products, finite/projective modules, ideals,
quotient rings, Nakayama, matrices and idempotents; TemperleyLieb §§7.1, 8.1.

Source: [SS] §2.1, Lemma 2.2, and §2.2. For idempotent lifting use
Mathlib `exists_isIdempotentElem_eq_of_ker_isNilpotent` in
`Mathlib/RingTheory/Idempotents.lean`: the ring homomorphism has nil kernel,
the idempotent belongs to its range, and the conclusion is an idempotent lift.
A nilpotent quotient map has these hypotheses; corner comparisons remain
construction targets here. Lifting and conjugacy up to 1+J are also
[EGHLSVY] Proposition 9.1.1, pp.213–214.

## Layer 1: two-parameter Frobenius models

### 1.1 Frobenius cobordism presentation

Construct Cob(R,a,b), symmetric R-linear ribbon, on a commutative Frobenius
object U with μ : U⊗U → U, η : 𝟙 → U, Δ : U → U⊗U, ε : U → 𝟙.
Specify associativity/unit, coassociativity/counit, commutativity/cocommutativity
and both identities Δμ=(μ⊗id)(id⊗Δ)=(id⊗μ)(Δ⊗id), with associators.
Require εη=a·id_𝟙 and μΔ=b·id_U.
Construct self-duality from cap=εμ and cup=Δη, triangle identities,
symmetry and trivial twist. Circle is ab and lollipop is b times the
one-valent vertex.

Give the oriented two-dimensional cobordism presentation with sphere a
and handle b times cylinder, and prove its equivalence with the
generator/relations presentation. Construct the quotient ideal, universal
property on functors and monoidal natural isomorphisms, and base change.

*Needs:* §§0.1–0.2; SpidersAndWebs §§0.1–0.3; Mathlib MonObj, ComonObj,
symmetric monoidal categories and linear maps.

Source: [SS] §4, Definition 4.1 and its cobordism interpretation.

### 1.2 Partition bases and rescaling

For every partition π of the m+n flags, construct B_π by left-associated
trees, a one-valent vertex for a singleton and earlier lexicographic blocks
over later ones. Prove these are an R-basis of Hom(m,n).
Give composition and trace coordinates by connected components/genus,
and compatibility with presentation and base change.

For z∈Rˣ construct Cob(R,a,b)≃Cob(R,za,z⁻¹b).
A diagram with T trivalent and P one-valent vertices has coefficient
z^((n−m+T−P)/2). Prove parity, gluing, tensor, relations and inverse.
Compare Cob(R,t,1) with the raw special Frobenius partition model,
including generators and the universal property's transformations.
The diagram basis B_π differs from Deligne’s exact-equality-pattern basis:
construct their unitriangular change of coordinates under refinement,
retaining the distinction when transporting composition and traces.

*Needs:* §1.1; DeligneInterpolationCategories §§0.1, 2.1; Mathlib finite
partitions, bases and powers of units.

Source: [SS] §4, Definition 4.5, Lemma 4.7 and rescaling Lemma 4.3 and Remark 4.8; [EGNO] §9.12.

## Layer 2: reduced generator and basis

### 2.1 Complementary idempotent and corners

For a∈Rˣ define P=id_U−a⁻¹ηε.
Prove P²=P, Pη=0, εP=0 and id−P=a⁻¹ηε.
Split id−P through 𝟙 and construct U≅𝟙⊕X in the native
additive/Karoubi envelope, with X=(U,P). Construct Cob′, the full category
on Xⁿ, actual corner Hom modules and identities P_n.

Boundary restriction Res(D)=P_out D P_in is linear and tensor-compatible.
Compute its composition defect
Res(E)Res(D)−Res(ED)=P_out E(P_mid−id)D P_in.
It is not a functor. Construct instead trivalent diagram evaluation with
P on every edge, including each internal edge.

*Needs:* §§0.1, 1.1–1.2; TemperleyLieb §§7.1, 8.1; Mathlib Karoubi,
finite biproducts and linear corner maps.

**Check.** Over ℚ with εη=2, Res(η)=Res(ε)=0, but
Res(εη)=2·id_𝟙. Functorial boundary restriction gives a false equality.

Source: [SS] §4, P and the warning following Definition 4.9.

### 2.2 Reduced presentation and its functor

Construct S(R,a,b), a∈Rˣ, with circle ab−1, lollipop 0,
bigon (ab−2)/a, trivial cup/vertex twist, crossing equal to inverse
crossing and H−I+a⁻¹(A−B)=0. These are actual Hom relations in the
native linear tensor ideal, with the boundary convention above.

Prove the relations under internal-edge projection evaluation.
Construct the marked ribbon functor S(R,a,b) → Cob′(R,a,b),
its generator action and universal property on marked functors.
Expand the two internal projections for the bigon:
b−a⁻¹−a⁻¹+0=(ab−2)/a.

*Needs:* §§0.1–0.2, 2.1; Mathlib linear quotient modules and tensor ideals.

Source: [SS] §4, Lemma 4.11 and Proposition 4.12.

### 2.3 Singleton-free bases and equivalence

Construct D_π for singleton-free π by the deterministic trees/crossings
in S(R,a,b), and its genuine functor image D′_π. Prove spanning by
cycle reduction and tree reassociation. Prove Res(B_π) for singleton-free
π is a Cob′ basis: singleton blocks vanish and boundary projector
expansion gives echelon pivots B_π and terms with singletons.
Expand internal projectors to obtain
D′_π=Res(B_π)+Σ_(σ<π)c_(π,σ)Res(B_σ)
over strict singleton-free refinements. Construct the finite
unitriangular transition and inverse. Deduce D_π is a basis and
§2.2's functor is a marked ribbon equivalence.

Give base change, scalar coordinates and traces.
Define Sₜ(R)=S(R,1,t): circle t−1, bigon t−2, H−I+A−B=0.
The box counts start 1,0,1,1,4,11,41.
Its ordered four-box basis is (A,B,I,C), with rotation
A↦B, B↦A, I↦I−A+B, C↦C. Prove its square is id and, with
2 invertible, negative eigenspace basis A−B.

*Needs:* §§1.2, 2.1–2.2; Mathlib finite partial orders, bases, matrices
and triangular linear equivalences.

**Check.** Sₜ has 11 five-box basis elements, not G₂'s 10.
Four-box dimension 4 alone does not identify the rotation eigenspace.

Source: [SS] §4, Proposition 4.12 and Lemmas 4.15–4.16; §5.

## Layer 3: ribbon recognition

### 3.1 Recognition from four-box data

Let (C,X,s,τ) satisfy §0.1 over commutative R with 2∈Rˣ.
Specify first box bases of sizes 1,0,1,1,4, the fourth (A,B,I,C);
the negative eigenspace of four-box quarter-turn is free of rank one.
Define t by circle=(t−1)·id and write H=y₁A+y₂B+y₃I+y₄C.
If y₁∈Rˣ, construct the marked ribbon functor
Sₜ(R) → (C,X,−y₁⁻¹s,−y₁⁻¹τ).

Prove rotation/twist calculations on actual coherent diagrams.
The negative-eigenspace condition gives I−H=r(A−B) and
C−C⁻¹=ρ(A−B), with y₁=−r. Normalize by r⁻¹.
Slide a vertex through a crossing and compare the four named basis
coefficients to force vertex twist β=1, then cup twist α=1.
Capping gives the bigon relation; compose with the basis vertex to
get ρ=0. Deduce all relations and the universal-property functor.
Four-box recognition alone asserts a functor, not equivalence.

*Needs:* §§0.1–0.2, 2.2–2.3; Mathlib bases and units.

Source: [SS] §5, Theorem 6 and equations (1)–(2) in its proof.

### 3.2 Marked infinitesimal ribbon classification

Define a marked infinitesimal deformation as a finite-free marked trivalent
ribbon category over A₁, with a specified marked reduction equivalence to
Sₜ(ℂ). Every Hom module is finitely generated free over A₁, including all
box spaces beyond the first four. Specify bases compatible with the reduction
marking; numerical ranks alone are insufficient. Deformation equivalences
allow rescalings only by units reducing to 1.
Lift the named bases through four boxes by §0.3.
Set t′=1+circle; y₁′≡−1 gives −(y₁′)⁻¹≡1 modulo h.

Prove rotation²=id on the named four-box basis by ribbon isotopy,
not an ambient axiom. The idempotent e₋=(id−rotation)/2 has
finite-projective image, reducing to the rank-one module of §2.3.
Lift its basis, apply §3.1 and lift the functor's map on every box
to an isomorphism, using finite freeness on both sides for every Hom,
not just the low-box modules. Bending and lifted object isomorphisms give marked
ribbon equivalence with Sₜ′(A₁), compatible with reduction.
Construct morphism maps and monoidal natural transformations.

*Needs:* §§0.3, 2.3, 3.1; Mathlib finite-projective summands and quotient
rings.

**Check.** y₁′=−1+3h has correct scale 1+3h.
Dropping the minus sign gives reduction −1 and breaks the marking.
The raw theorem includes t=0.
For A₁=ℂ[h]/(h²), the module A₁/(h) reduces to the same one-dimensional
ℂ-module as A₁, but h annihilates it, whereas h·1≠0 in A₁. It is not
free over A₁; a reduction isomorphism without finite-free Hom hypotheses
cannot justify the all-Hom lifting step.

Source: [SS] Definition 2.8 and §5, Corollary 5.3 and its proof.

## Layer 4: completion and coherent families

### 4.1 Deligne completion and the zero parameter

For t∈Rˣ rescale at z=t to compare Cob(R,1,t) and Cob(R,t,1).
Use U≅𝟙⊕X to prove that the full subcategory on Xⁿ has the same
additive/idempotent completion: expand Uⁿ and transport all retracts.
Combine §§1.2 and 2.3 to identify completed Sₜ(R) with the supplied
Deligne Rep(Sₜ,R), preserving generator/duality/symmetry/traces.

For ℂ and t≠0 transport §3.2 to finite-free ribbon deformations of the
completed Deligne category,
identifying its permutation generator with 𝟙⊕X. Lift the unit
splitting and idempotents and retain reduction marking.
At t=0 keep Cob(1,0), Cob(0,1), Cob(0,0) distinct; derive their
unit/counit/handle data and prove their inequivalence over ℂ.
Only Cob(0,1) is Deligne's raw Rep₁(S₀).
The invertible-parameter construction supplies no completed S₀ comparison.

For ordinary finite-free categorical ribbon deformations retaining a fixed reduction
marking and lift of X, but no prescribed lift of s,τ, construct symmetric
self-duality and rotational-vertex lifts when 6∈Rˣ. Use order-two/order-three
averaging, nilpotent lifting and Hom generation. Compare the marked
deformation groupoid and native completion groupoids; retain the
object-lift and marking data explicitly, together with finite freeness of
every Hom module. Neither completion nor low-box freeness supplies this
hypothesis automatically.

*Needs:* §§0.1–0.3, 2.1–2.3, 3.2; DeligneInterpolationCategories §§1.1, 2.1;
TemperleyLieb §§7.1, 8.1; Mathlib biproducts, idempotents and finite sums.

Source: [SS] §§2.2 and 4, Remark 4.4; [EGNO] Definition 9.12.4, p.307, for the
Deligne completion. Idempotent lifting uses the Mathlib theorem named in §0.3.

### 4.2 Finite-order and formal ribbon families

For each n≥1 construct groupoids of finite-free marked trivalent ribbon
deformations over Aₙ, with specified reduction markings and bases on every
Hom module, and
reduction functors. Apply the §3.2 argument with nilpotent ideal (h)
to get equivalence with Sₜₙ(Aₙ), tₙ≡t modulo h.
Construct the canonical circle coordinate and normalization from the
named four-box coefficients, and prove their reduction compatibility.

For a compatible tower of these finite-free deformations, with markings,
reduction functors, fixed Hom ranks and specified bases whose reductions
are the preceding level’s bases on every Hom, construct the h-adically complete ℂ[[h]]-linear
inverse-limit category on the tensor-power skeleton.
Use coherent bases to construct its finite topologically free Hom
modules, composition, tensor, duality and ribbon structure.
Prove compatibility of normalizing units, evaluation functors and inverse
Hom maps across all truncations. Their limit gives a marked continuous
ribbon equivalence with the completed-Hom Sₜ(h)(ℂ[[h]]), t(h)≡t modulo h,
including natural transformations. If t≠0 apply §4.1 to the Deligne
completion family. Unrelated finite-order equivalences are not input.

*Needs:* §§0.3, 2.3, 3.1–3.2, 4.1; Mathlib power series, inverse limits,
quotient rings, tensor products, linear maps and h-adic completeness.

Source: [SS] §5, Remark 5.4; the coherent tower and inverse-limit
construction are explicit extension targets of its finite-order argument.

## Suggested signatures

`Suggested.lean` uses the namespace
`TauCetiRoadmap.DeligneSkeinRecognitionAndDeformations`.
`UnitSplitting`, `complementProjector`,
`complementProjector_idempotent`, `unit_comp_complementProjector` and
`complementProjector_comp_counit` are §2.1 projector sanity signatures.
`recognitionScale` and `recognitionScale_mul` record §3.1’s signed
normalization. Their four `sorry` proofs are prototype obligations, not
proofs of the roadmap’s headline theorems.

The singleton-free basis and S(R,a,b)≃Cob′(R,a,b) in §2.3 need the
trivalent, cobordism and skein carriers constructed in §§0.1, 1.1 and 2.2.
The recognition functor in §3.1 needs the marked trivalent/ribbon functor
carrier of §0.1. The deformation classification in §§3.2 and 4.2 needs
the finite-free marked deformation groupoids constructed there.
The Deligne comparison in §4.1 needs the completed comparison carriers
from the envelope suppliers and §§0.3 and 4.1. These remain explicit
construction targets, not unstated conditions encoded as bare propositions.

## Scope and ownership

This roadmap owns two-parameter Frobenius models, the reduced presentation,
singleton-free basis, marked recognition and nilpotent/formal ribbon
comparison. Partition interpolation, generic labels, specialization and
abelian envelopes belong to DeligneInterpolationCategories. Presentation
and envelope foundations belong to their cited suppliers.

The one-colour G₂ basis/recognition, quantum-parameter adapter and
root-of-unity tilting comparison are separate mathematics, not inputs
here. General quantum-group and arbitrary multi-parameter deformation
classification are outside this roadmap. These categories need not be
fusion or semisimple; fusion rigidity does not replace Hom-basis lifting.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use CategoryTheory.Mat_, CategoryTheory.Idempotents.Karoubi, native
monoidal/rigid/symmetric categories, Preadditive, Linear, units, ideals,
modules, bases, idempotents and tensor products.
Use TauCeti.PivotalCategory, pivotalIsoApp, pivotalRotate and native
right duals/traces for coherent bending and rotation; use explicit
dual-convention comparisons, not a second pivotal class.

### From DiagrammaticCoherence

§§0.1–0.3 supply tensor signatures, typed congruences and structure-preserving
interpretations; §7.1 supplies the free ribbon category on the full tensor
signature and the framed-tangle comparison, including coupons and functor
groupoids. Section 0.1 here specializes to one symmetrically self-dual
object and a rotational vertex, then linearizes and quotients using
SpidersAndWebs. It does not duplicate free ribbon coherence.

### From SpidersAndWebs

§0.1 supplies monoidal linearization, §0.2 generated tensor ideals and
§0.3 planar pivotal presentations. Section 0.1 here applies these to the
supplied free ribbon signature, imposes trivalent relations and constructs
marked evaluation. G₂ confluence and
quantum comparison are not inputs.

### From TemperleyLieb

§7.1 supplies native additive/Karoubi envelopes and fully faithful
inclusions; §8.1 monoidal/rigid extension and monoidal natural
isomorphism comparisons. Sections 0.3 and 4.1 here construct nilpotent
base-change/splitting comparisons and specific ribbon markings.

### From DeligneInterpolationCategories

§0.1 supplies partitions, §2.1 the special commutative Frobenius
universal property and transformations, §1.1 completed symmetric
interpolation. Section 1.2 identifies the raw Cob(R,t,1) model,
and §4.1 builds the reduced-generator envelope comparison.
Generic semisimplicity is not an input.

## References

- [SS] Noah Snyder and Benjamin Spencer, [Skein theory and deformations](https://arxiv.org/abs/2609.19329v1), 2026, original TeX source:
  §2.1 (Lemma 2.2, Definitions 2.6 and 2.8, Lemma 2.7), §2.2;
  §4 (Definitions 4.1, 4.5 and 4.9; Lemmas 4.3, 4.7, 4.11 and
  4.15–4.16; Proposition 4.12; Remark 4.4);
  §5 (Theorem 6, Corollary 5.3 and Remark 5.4).
- [EGNO] Pavel Etingof, Shlomo Gelaki, Dmitri Nikshych and Victor Ostrik,
  Tensor Categories, Mathematical Surveys and Monographs 205, AMS 2015,
  [author-hosted published version](https://math.mit.edu/~etingof/egnobookfinal.pdf),
  §9.12, especially Definition 9.12.4, p.307.
- [EGHLSVY] Pavel Etingof, Oleg Golberg, Sebastian Hensel, Tiankai Liu,
  Alex Schwendner, Dmitry Vaintrob and Elena Yudovina, Introduction to
  representation theory, AMS 2011,
  [author-hosted version](https://math.mit.edu/~etingof/reprbook.pdf),
  Proposition 9.1.1, pp.213–214 (lifting and conjugacy of idempotents).
- Jonathan Comes and Victor Ostrik, [On blocks of Deligne's category
  Rep(S_t)](https://arxiv.org/abs/0910.5695v2), §2.
- Pierre Deligne, La catégorie des représentations du groupe symétrique
  S_t, lorsque t n'est pas un entier naturel, in Algebraic groups and
  homogeneous spaces, TIFR Studies in Mathematics, 2007, pp. 209–273.
  The partition/Frobenius comparison uses the supplier and [SS];
  this citation does not claim a direct read of original §8.3.

Prepared aided by Muse Spark and Codex.
