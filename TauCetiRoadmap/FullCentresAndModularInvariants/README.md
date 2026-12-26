# Roadmap: full centres and categorical modular invariants

**Summary.** The full centre of an algebra object A is a commutative algebra
in the Drinfeld centre of the ambient tensor category, characterized by a
universal central map into A. This roadmap develops that universal property,
its construction in fusion categories, and its invariance under equivalence
of categories of internal modules. For simple algebras with nondegenerate
trace pairing in a modular tensor category over ℂ, it proves the
Kong–Runkel theorem: their full centres are isomorphic as algebras exactly
when the original algebras are Morita equivalent. It then extracts the
nonnegative integral matrix associated to a full centre and proves that this
matrix commutes with the modular S and T matrices.

TensorMoritaAndCentres supplies internal module categories, bimodule
witnesses and the Drinfeld-centre adjunction. BraidedFusionAndModularData
supplies the braided product description of a nondegenerate category's
centre and its modular identities. PivotalSpherical supplies duality,
traces, split simple families and the Deligne product. The resulting
algebra-valued invariant explains the categorical input behind numerical
modular-invariant certificates; the matrix alone does not recover its
algebra structure.

**Authorship and sources.** Jin-Cheng Guu selected and reviewed the scope;
Muse Spark and Codex assisted with the source survey, drafting and interface
checks. The mathematical sources used are listed in the references below.

Layer 0 builds central maps, left centres and existence. Layer 1 transports
full centres through module equivalences and identifies the doubled-category
model. Layer 2 proves the Morita classification criterion and the matrix
identities, with explicit tests for their hypotheses and indexing.

## Conventions

- The universal property of §0.1 and the module-centre construction and
  transport in the first two paragraphs of §1.1 are stated for a monoidal
  category whenever the displayed full centres exist. The conditional
  adjoint theorem of §0.2 is stated for a monoidal category in which the
  centre forgetful functor has a right adjoint, the required left centre
  exists and the counit is epic. Existence and the remaining general
  constructions use an algebraically closed field k of characteristic zero
  and a k-linear rigid fusion category C: finite-dimensional Hom spaces,
  finite split simple family, finite direct sums, simple tensor unit and
  bilinear tensor product. The classification and S/T targets use k = ℂ
  and a modular tensor category, meaning a ribbon fusion category with
  nondegenerate braiding. No unitarity or pseudo-unitarity assumption is
  imposed.
- Algebra objects and their maps use the native monoidal-object API;
  categories, functors, natural transformations, adjunctions, limits and
  equivalences use Mathlib's CategoryTheory vocabulary. Preserve actual
  half-braidings, algebra multiplication, unit and compatibility proofs.
  A full centre is an algebra object, not a scalar, a numerical matrix or a
  transparent subcategory.
- Write F : Z(C) → C for the centre-forgetful strong monoidal functor and
  F ⊣ R for its right adjoint. Half-braidings are
  z_X : F(Z) ⊗ X ≅ X ⊗ F(Z). Composition f ∘ g means first g, then f;
  translate it to Lean's `g ≫ f`. Include the actual associators and
  unitors in every typed identity.
- Use right internal modules C_A, with C acting on the left. Algebra
  Morita equivalence means an equivalence of C-module categories, or the
  equivalent two-sided bimodule witnesses with balanced products when
  coequalizers exist and tensoring on each side preserves them. It is
  not mere equivalence of underlying categories or Morita equivalence of
  the ambient tensor categories.
- C^rev has the same tensor product, braiding
  c^rev_X,Y = (c_Y,X)⁻¹ and twist θ^rev_X = θ_X⁻¹. Fix the central tensor
  functor E : C ⊠ C^rev → Z(C) of BraidedFusionAndModularData §0.2,
  with the positive central embedding on the first factor. Do not use
  the opposite category in place of this reversed braiding.
- In the doubled model fix the [KR] tensor-product algebra convention:
  μ_B⊗D = (μ_B ⊗ μ_D) ∘ (id_B ⊗ (c_B,D)⁻¹ ⊗ id_D).
  The middle inverse crossing has domain D ⊗ B and codomain B ⊗ D.
  Verify that this is the multiplication transported from the lax
  adjunction for the specified positive/negative embedding E. Using
  c_D,B instead gives a different product convention and requires an
  explicit comparison; the two crossings are not equal in general.
- Choose simple representatives U_i, indexed by a finite type I with
  U_0 = 𝟙, and a dual permutation i ↦ i*. For a full centre in the doubled
  model define
  M_A(i,j) = dim_ℂ Hom(U_i ⊠ U_j∨, E⁻¹ Z(A)).
  Thus the second index includes a dual. The tensor-unit algebra has
  M_𝟙 = identity. With undualized second-factor labels the same object
  instead has the charge-conjugation matrix. Keep both formulas and the
  reindexing lemma.
- An algebra is **simple** when its regular bimodule is simple, not when
  its underlying object is simple or dim Hom(𝟙,A) = 1. An algebra is
  **trace-nondegenerate** when its categorical regular-multiplication
  trace pairing induces an isomorphism A → A∨. This is different from
  nondegeneracy of C's braiding. Define the pairing using the ribbon
  trace of left multiplication, with the internal duality transpose;
  its specialization in Vec is (a,b) ↦ Tr(L_ab). Use this explicit
  pairing, not an arbitrary Frobenius form.
- For categorical S use the spherical trace of double braiding, with
  S_0i = dim(U_i); rescaling all of S does not change the commutation
  theorem. As in BraidedFusionAndModularData, T is the diagonal matrix of
  inverse ribbon twists. Commutation with T is equivalent to commutation
  with the diagonal matrix of forward twists, but the modular relations use
  the inverse-twist convention. Do not identify
  either matrix with braid-group images or a chosen anomaly-normalized
  linear representation of SL₂(ℤ).

## Layer 0: universal central maps and existence

### 0.1 The full-centre universal property

For an algebra A in C construct the category of pairs (Z,ζ), where
Z is an object of Z(C) and ζ : F(Z) → A satisfies

μ_A ∘ (ζ ⊗ id_A) = μ_A ∘ (id_A ⊗ ζ) ∘ z_A.

A map (Z,ζ) → (W,η) is a morphism f : Z → W in Z(C) with
η ∘ F(f) = ζ. Prove that these conditions define a category, and that
the central-map condition is preserved by precomposition with a
centre morphism. Define a full centre by terminality in this category,
with its map ζ_A. Prove the factorization and uniqueness lemmas and
uniqueness up to the unique ζ-compatible centre isomorphism. Keep the
existence predicate separate from the chosen terminal object.

Construct the multiplication and unit of a chosen full centre from the
central maps on Z(A) ⊗ Z(A) and 𝟙, and prove associativity, the two unit
laws and braided commutativity by terminal uniqueness. Prove that ζ_A
is an algebra morphism and that ζ-compatible comparison isomorphisms
are algebra isomorphisms. For an algebra isomorphism A ≅ B construct the
induced full-centre algebra isomorphism and prove identity/composition
compatibility. Do not assert covariant functoriality for arbitrary algebra
homomorphisms: centrality against all elements of B does not follow from
centrality against the image of A.

*Needs:* Mathlib monoidal algebra objects, structured arrows, terminal
objects and centre half-braidings; TensorMoritaAndCentres §3.1.

The native acceptance signatures `IsCentralMap`, `IsFullCentre` and
`FullCentre` in `Suggested.lean` retain this central-map equation,
terminality and the induced commutative algebra object.

**Check.** In finite-dimensional Vec_k the universal property is the
ordinary algebra centre, with its inclusion into A. The diagonal inclusion
k × k → Mat₂(k) does not induce a compatible covariant map of centres:
e₁₁ is central in k × k but does not commute with e₁₂ in Mat₂(k),
and no map k × k → k can make the two centre inclusions commute.

### 0.2 Left centres and the adjoint construction

For an algebra B in a braided closed finite tensor category construct
its left centre as the universal map i : L → B satisfying
μ_B ∘ (i ⊗ id_B) = μ_B ∘ c_B,B ∘ (i ⊗ id_B).
Realize L by the equalizer of the two transposed maps B → [B,B],
and prove the factorization property, monicity, its inherited
commutative algebra structure and invariance under algebra isomorphisms.
Provide the internal-Hom adjunction and the equalizer comparison,
rather than treating the phrase “largest central subobject” as a
construction.

Give R(A) its algebra structure through the lax monoidal right adjoint
of F. In any monoidal category where F has this right adjoint, assume
that the left centre C_l(R(A)) exists and every component of the
adjunction counit F R → Id is epic. Construct its terminal central map
and prove the canonical algebra isomorphism Z(A) ≅ C_l(R(A)). Prove existence of the
left centre and the counit's epimorphism hypothesis in the fusion setting
by the finite simple-object model of R, including its tensor-unit summand.
Compare that model to the existing centre adjunction by the adjunction
isomorphism. This proves existence for every algebra A in the fusion
scope of the conventions. The conditional theorem retains both the
left-centre-existence and epic-counit hypotheses outside that scope.
The acceptance theorem `fullCentre_exists` explicitly retains the field,
algebraic closure, characteristic zero, linear and monoidal-linear
structures, and finite-dimensional Hom spaces from the fusion conventions.

For trace-nondegenerate algebras in a ribbon fusion category construct
the canonical symmetric Frobenius coproduct and counit from the inverse
trace-pairing transpose, and prove μ ∘ Δ = id. Prove equivalence between
trace-nondegeneracy and this canonical normalized Frobenius structure,
and prove that algebra isomorphisms preserve it. Construct the
left-centre projector from the Frobenius maps and braiding; specify it
by its typed composite, prove idempotence, and identify its split image
with the equalizer construction. These are reusable algebra APIs, not
an unspecified projector supplied to the headline theorem.

*Needs:* §0.1; Mathlib closed monoidal adjunctions, finite limits and
split idempotents; TensorMoritaAndCentres §3.1; PivotalSpherical
§§2.1, 3.1–3.4, 11.1.

**Check.** Mat_n(ℂ), n > 0, has ordinary regular trace pairing
n Tr(ab); its full centre is ℂ. Its underlying vector-space dimension
is n², so replacing algebra simplicity with object simplicity excludes
this basic example. Do not claim the adjoint construction for arbitrary
categories merely from the existence of F ⊣ R.

## Layer 1: module invariance and the doubled model

### 1.1 The centre of a module category and Morita transport

For a C-module category M in the general monoidal scope of the conventions,
whenever the terminal object below exists, construct the strong monoidal
action functor
E_M : Z(C) → End_C(M). Its component sends Z to F(Z) ⊗ −, with
C-module constraint supplied by z. Form the category of pairs
(Z,τ : E_M(Z) → Id_M), with τ a C-module natural transformation.
Define its terminal object and prove its unique commutative algebra
structure using composition of endofunctors and the central interchange
identity. This is an algebra in Z(C); it is not the Drinfeld centre of
an underlying category of modules.

For M = C_A prove the equivalence of this category with the central-map
category of §0.1. Send ζ to the action on each module and recover ζ
from its component at the regular module A and the unit of A. Prove
both composites, including C-module naturality, compatibility with
module homomorphisms and the regular-module calculation. Transport
terminality and identify the resulting algebra with Z(A).

For a C-module equivalence H : M ≃ N, transport action endofunctors and
their transformations using the specified quasi-inverse and the unit
and counit. Prove that this gives an equivalence of the two terminal
object problems and an algebra isomorphism between their centres.
Prove independence from the choices by the unique compatible
isomorphism, and compatibility with composed module equivalences.
Deduce Z(A) ≅ Z(B) for algebra Morita witnesses A,B. Compare the
module-equivalence construction with the balanced-bimodule witness,
including the natural identification of their maps. For the bimodule form
assume that coequalizers exist and tensoring on either side preserves them,
so that its balanced products are defined. The acceptance signature
`nonempty_fullCentre_iso_of_morita` asserts existence of an isomorphism
of the chosen commutative algebra objects; it does not choose that isomorphism.

*Needs:* §§0.1–0.2; TensorMoritaAndCentres §§0.1–0.2;
FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1; Mathlib functor
categories, natural transformations and equivalence coherence;
coequalizers preserved by tensoring on both sides for the bimodule form.

**Check.** The standard Vec-module equivalence for Mat_n(ℂ) and ℂ
induces the algebra isomorphism ℂ ≅ ℂ on their full centres, although
the original algebra objects have different dimensions when n > 1.

### 1.2 The nondegenerate braided product model

For a nondegenerate braided fusion C use the specified equivalence
E : C ⊠ C^rev ≃ Z(C). Take the canonical algebra in C ⊠ Cᴹᵒᵖ,
including its internal-End multiplication, dual-basis formula and
independence from choices, from PivotalSpherical §6.5. Transport its second
factor along the braided monoidal identification Cᴹᵒᵖ ≃ C^rev. Prove
that the transported algebra is isomorphic as an algebra to
Q = E⁻¹ R(𝟙), with the multiplication and unit induced by the lax
centre adjunction, and prove its commutativity in C ⊠ C^rev. Thus its
underlying object is ⨁_i U_i ⊠ U_i∨; no second construction of its
dual-basis multiplication is made here.

Prove the algebra isomorphism E⁻¹ R(A) ≅ (A ⊠ 𝟙) ⊗ Q, using the
projection formula, with the braided tensor-product multiplication.
Consequently identify E⁻¹ Z(A) with
C_l((A ⊠ 𝟙) ⊗ Q). Prove this agrees with the universal central map
of §0.1 after transport. In the ribbon setting provide the transported
twist and Frobenius comparisons, including the precise choice of
positive embedding on the A factor.

*Needs:* §§0.2, 1.1; BraidedFusionAndModularData §§0.2, 1.2;
PivotalSpherical §§3.1–3.4, 6.4–6.5; TensorMoritaAndCentres §3.1.

**Check.** Z(𝟙) transports to Q, with one copy of each
U_i ⊠ U_i∨. For Vec_ℂ the equivalence is the usual vector-space
one and the model reduces to the ordinary centre. If C is degenerate,
do not infer that E is an equivalence or replace Z(C) by the product.

## Layer 2: Morita classification and matrix invariants

### 2.1 The Kong–Runkel classification criterion

For a modular tensor category C over ℂ and simple trace-nondegenerate
algebras A,B prove

A and B are algebra Morita equivalent ⇔ Z(A) ≅ Z(B) as algebras.

The forward implication is the algebra comparison of §1.1. For the
converse construct a bimodule Morita witness from the full-centre
algebra isomorphism. Develop the reconstruction used in [KR]:
split relative tensor products by the canonical Frobenius idempotents;
construct the algebra obtained by applying the tensor-product functor
F ∘ E : C ⊠ C^rev → C
to the doubled full centre; decompose it into internal endomorphism
algebras of simple A-modules; and prove that each resulting simple
summand is Morita equivalent to A. Show that the full-centre
isomorphism identifies the relevant reconstructed algebras and yields
the required pair of bimodules. Prove their two balanced-product
isomorphisms and action compatibility.

Prove that every such A has a haploid trace-nondegenerate Morita
representative, using a simple internal module and its internal
endomorphism algebra. Prove
dim Hom(𝟙,Z(A)) = dim End_A-A(A) = 1 and
dim Z(A) = Dim(C), with the categorical global dimension, and that
Z(A) is commutative, trace-nondegenerate and normalized-special
symmetric Frobenius. Deduce an injective map from the Morita classes
in this scope to isomorphism classes of these full-centre algebras.
The target of the injection retains algebra multiplication and unit.

*Needs:* §§0.2, 1.1–1.2; TensorMoritaAndCentres §§0.1–0.2;
FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1;
PivotalSpherical §§3.1–3.4, 6.2.

**Check.** All Mat_n(ℂ), n > 0, belong to the same class in Vec_ℂ.
Haploidity is not an assumption on A: Mat_n(ℂ) is simple as an
algebra but dim Hom(𝟙,A) = n². The theorem concerns isomorphism
of full-centre algebras, not equality of dimensions or of multiplicity
matrices.

### 2.2 The categorical modular-invariant matrix

In the scope of §2.1 define M_A by the dual-index convention and prove
independence from isomorphic representatives, natural reindexing and
invariance under algebra Morita equivalence. Develop the finite-simple
decomposition of the doubled full centre and prove its coefficients
are exactly these Hom-space dimensions. In particular all entries
are natural numbers and M_A(0,0) = 1.

Prove S M_A = M_A S and T M_A = M_A T. Build the identities at the
actual algebra level: prove triviality of the full-centre twist in the
product ribbon category; expand the Frobenius left-centre projector
using split dual bases; and establish the double-braiding trace
intertwiner by applying the completeness identity to this expansion.
Identify the resulting coefficients with the two finite matrix
products, retaining the dual permutation in the second factor.
For T, trivial twist forces every nonzero coefficient to have equal
twists on its two original labels. For S, give the trace-intertwiner
lemma and its calculation as a named reusable result, rather than
assuming modular invariance of an arbitrary commutative algebra.
Compare these formulas with the undualized convention of [KR], using
charge conjugation and its commutation with S,T.

Prove the dimension identity
Σ_i,j M_A(i,j) dim(U_i) dim(U_j) = Dim(C), and compute the complete
matrix for the unit algebra. Define realization of a numerical matrix
by existence of a full-centre algebra of the specified kind, together
with its coefficient identification. This theorem supplies necessary
conditions for realization; it does not assert that nonnegativity,
M(0,0) = 1 and S/T commutation suffice. It does not recover the
Morita class from the matrix without the algebra structure.

*Needs:* §§1.2, 2.1; BraidedFusionAndModularData §§1.1, 2.1–2.2;
PivotalSpherical §§2.1, 3.1–3.4, 10.1; Mathlib finite
matrices, finite-dimensional Hom spaces and sums.

**Check.** M_𝟙(i,j) = δ_i,j, whereas the undualized coefficients
are δ_i,j*. In a pointed modular category on ℤ/3 with a generator
not isomorphic to its dual, these matrices differ. This detects an
omitted second-factor dual. In Vec_ℂ every Mat_n(ℂ) gives the one-entry
matrix [1], independent of n, rather than [n²].

## Scope and ownership

This roadmap owns full centres of algebra objects, central-map terminal
categories, their left-centre realization, module-centre algebra
transport, the stated simple trace-nondegenerate algebra classification
criterion, and coefficient matrices of those full centres. It builds
the Frobenius and reconstruction lemmas needed for these statements.
It does not introduce another category of half-braidings, another
notion of internal algebra/module, or a replacement for general
module-category Morita theory.

TensorMoritaAndCentres owns the Drinfeld centre and the braided-centre
criterion for Morita equivalence of *tensor categories*. Its canonical
central algebra R(𝟙) is reused. PivotalSpherical §6.5 owns the canonical
algebra and its fusion-product/dual-basis model; this roadmap owns only
the braided transport and comparison with E⁻¹R(𝟙).
TensorGroupActionsAndEquivariantization owns commutative
algebras and categories of local modules; its references to the entire
transparent centre do not mean the full centre of an algebra.
BraidedFusionAndModularData owns nondegeneracy and S/T identities.

Numerical admissibility and enumeration belong to
ModularDataClassificationCertificates. This roadmap's realization
relation retains the actual full-centre algebra. Classification of all
numerical commuting matrices, the surjectivity theorem onto all
Lagrangian algebra classes, group-theoretical character tables, and
analytic construction of full conformal field theories are separate
mathematical targets and are outside this specification.

## Exact supplier contracts

### From TensorMoritaAndCentres

§§0.1–0.2 supply balanced internal algebra tensor products, module
functors and their equivalence with bimodules. §3.1 supplies the finite
Drinfeld centre, the strong monoidal forgetful functor, its right
adjoint and projection formula. The epic-counit proof, left-centre
comparison and module-centre universal property are targets here.

### From FiniteTensorAndExactModuleCategories

§§1.1–1.2 supply algebra actions, internal modules and their finite
abelian categories; §3.1 supplies internal Homs and endomorphism
algebras. The reconstruction in §2.1 supplies its specific simple
module decompositions and Frobenius splittings.

### From BraidedFusionAndModularData

§0.2 supplies the positive/negative central tensor functor, §1.2 its
equivalence for nondegenerate braided fusion categories, and §1.1
the trace/fusion identities and charge conjugation. §§2.1–2.2 supply
the categorical S-matrix identities used by §2.2; the T-matrix convention
is fixed in that roadmap's conventions. The full-centre trace
intertwiner proving matrix commutation is a target here.

### From PivotalSpherical

§2.1 supplies scalar traces; §§3.1–3.4 supply composition pairings,
dual bases and split simple decompositions; §§6.2, 6.4 supply global
dimension and the finite Deligne product. §6.5 supplies the canonical
algebra, its internal-End and dual-basis multiplications and its
independence from choices. §10.1 supplies ribbon
compatibility and §11.1 the fusion centre-adjoint model.

### From Mathlib and Tau Ceti

Reuse the native centre category, monoidal objects, adjunctions and
lax monoidal functors; finite limits, internal-Hom transposition and
split idempotents; natural transformations, functor equivalences,
finite-dimensional linear maps and finite matrix operations. The
central-map and module-transformation subcategories introduced here
carry their actual commutation laws. No private placeholder carriers
or unrestricted proposition fields substitute for those laws.

For the Vec specialization reuse Mathlib's existing
`Coalgebra.IsFrobenius`. Follow the proposed `FrobeniusAlgebra` design in
[M1], and the proposed explicit-functional interfaces `IsSymmAlg` and
`IsSeparatingLeftAlg` in [M2], as prior art for interfaces not present at
the pin.
The canonical regular trace in this roadmap is a specified choice of
functional; it does not assert that every Frobenius functional equals
that trace. Extend the categorical structure through native monoidal
algebra/coalgebra objects, and prove the Vec comparison. Use native Mathlib
interfaces wherever present; otherwise build the required local interfaces
in the cited proposed shape.

## References

- [D] Alexei Davydov, [Centre of an algebra](https://arxiv.org/abs/0908.1250),
  §4 (the terminal central-map property and commutative algebra),
  Theorem 5.4 (left centre of the right adjoint, with epic counit),
  Theorem 6.2 and Corollary 6.3 (module centre and Morita invariance),
  §8 (the semisimple doubled model).
- [KR] Liang Kong and Ingo Runkel,
  [Morita classes of algebras in modular tensor categories](https://arxiv.org/abs/0708.1897),
  Theorem 1.1 and Remark 1.2; §2.1 (trace-nondegeneracy and normalized
  symmetric Frobenius structures), §§2.2–2.3 (the canonical algebra
  and full centre), §§3–4 (both directions of the Morita criterion).
  Proposition 2.7 quotes the S-intertwining identity rather than proving
  it: the coefficient comparison is [FFRS] Appendix A, equation (A.3),
  combined with [FRS1] equation (5.65) and Theorem 5.1; the vacuum
  multiplicity is [FFRS] equation (A.2). Use those primary proofs for
  the trace-intertwiner target of §2.2.
- [FFRS] Ingo Runkel, Jens Fjelstad, Jürgen Fuchs and Christoph Schweigert,
  [Topological and conformal field theory as Frobenius algebras](https://arxiv.org/abs/math/0512076),
  Contemporary Mathematics **431** (2007), 225–247.
  Section 3.5 fixes symmetric special Frobenius conventions and defines
  the object `Z(A)` of equation (3.9) by its bimodule-Hom multiplicities.
  Appendix A, equations (A.1)–(A.3), identifies it, as an object, with
  the left centre. The universal property and algebra structure of the
  full centre are separate statements. The special Frobenius structures
  are normalized by multiplication after coproduct being the identity.
- [FRS1] Jürgen Fuchs, Ingo Runkel and Christoph Schweigert,
  [TFT construction of RCFT correlators I: Partition functions](https://arxiv.org/abs/hep-th/0204148),
  Nuclear Physics B **646** (2002), 353–497.
  Section 5.3, Theorem 5.1 and its ribbon-graph proof (S/T commutation for the
  partition matrix of a symmetric special Frobenius algebra), and
  §5.4, equation (5.65) (the alpha-induced bimodule-Hom coefficient
  comparison). Retain the dual-label permutation and Frobenius
  normalization when transporting these identities to M_A.
- [DG] Alexei Davydov,
  [Modular invariants for group-theoretical modular data I](https://arxiv.org/abs/0908.1044),
  §§2.4–2.6 (full centres, algebra realizations and modular invariants).
  Its conventions for second-factor labels are compared explicitly
  here; use [D] and [KR] for the canonical doubled algebra with duals.
- [EGNO] Pavel Etingof, Shlomo Gelaki, Dmitri Nikshych and Victor Ostrik,
  [Tensor Categories](https://bookstore.ams.org/surv-205), AMS 2015,
  §§7.12–7.16 (module Morita theory and centres), §§8.13–8.17
  (modular data), and §§8.20–8.21 (centralizers and nondegeneracy).
- [M1] Monica Omar,
  [Frobenius algebra interface](https://github.com/themathqueen/mathlib4/blob/950c34ab99503f8a2388ef96ccde1cd4966459bd/Mathlib/RingTheory/FrobeniusAlgebra/Basic.lean),
  the proposed `FrobeniusAlgebra` interface; the pairing is defined from a
  chosen linear functional composed with multiplication. The pinned Mathlib
  already contains `Coalgebra.IsFrobenius`.
- [M2] JX-Mo,
  [Symmetric nondegenerate algebra and trace representative interfaces](https://github.com/JX-Mo/mathlib4/blob/26019737e61465134b5416f55e5e6e1efea111cf/Mathlib/RepresentationTheory/AlgebraRepresentation/SymmNondegenAlg.lean),
  proposed interfaces in which symmetry and separation retain an explicit
  functional parameter.
