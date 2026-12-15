# Roadmap: coalgebra filtrations and the Chevalley property

**Summary.** This roadmap relates finite-length comodules to the coradical filtration of a coalgebra. It constructs socle and Loewy filtrations, the radical/annihilator comparison, pointed coalgebras and skew primitives, and the criterion that injectivity on the first coradical layer implies injectivity. For tensor categories with the Chevalley property, it proves the tensor-product Loewy-length bound and constructs the associated graded tensor category. For pointed Hopf algebras it gives the graded and generator comparisons with their precise hypotheses.

NonsymmetricTannakaReconstruction supplies the native right-comodule realization and matrix coefficients. FiniteTensorAndExactModuleCategories supplies finite algebra models and tensor exactness. The native braided Hopf and centre APIs supply the structures used for Yetter–Drinfeld modules; the Nichols algebra development is a target here. Layers 0–1 establish filtrations and pointed coalgebras; Layer 2 treats tensor compatibility, Layer 3 gives pointed Hopf comparisons and Layer 4 gives the characteristic-zero cocommutative structure theorem.

## Conventions

- Coalgebras are over a field k; pointed and split-simple classification is over algebraically closed k. No finite-dimensionality is imposed on the whole coalgebra. Each use of an annihilator in the algebraic dual distinguishes a finite-dimensional coalgebra from a finite-dimensional subcoalgebra.
- Use Tau Ceti right comodules, with coaction M→M⊗C. A subcoalgebra is the existing Tau Ceti subcoalgebra, not just a subspace.
- Soc⁰(M)=0 and Soc¹(M)=soc(M); Loewy length of 0 is 0. C₀ is the sum of simple subcoalgebras. Define U∧V=Δ⁻¹(U⊗C+C⊗V), using the images of the tensor inclusions, and Cₙ=C₀∧Cₙ₋₁ for n≥1.
- A (g,h)-skew primitive satisfies Δ(x)=g⊗x+x⊗h. The trivial skew-primitive subspace is k(g−h), including the zero subspace when g=h.
- The Chevalley property means that the tensor product of any two semisimple objects is semisimple. It is an extra property of a tensor category, not a consequence of rigidity or exact tensoring.

## Layer 0: finite-length and coalgebra filtrations

### 0.1 Socles, radicals and Loewy layers

Construct socles as sums of simple subobjects and radicals as intersections of maximal subobjects in finite-length linear abelian categories. Construct their iterates, their maps under morphisms, the semisimplicity of successive layers and the least-length characterization. Prove invariance under exact equivalences and duality, and compatibility with finite sums, subobjects and quotients. Prove the finite-algebra descriptions by powers of the Jacobson radical.

Source: EGNO §§1.3, 1.5 and 1.12. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* Mathlib subobjects, finite length and abelian categories; FiniteTensorAndExactModuleCategories §0.1; ArtinAlgebras §2.3 for finite module envelopes.

**Check.** A nonsplit extension of two simple objects has Loewy length 2 even though its composition factors are semisimple.

### 0.2 Wedges, coradicals and exhaustion

Construct the wedge operation, its monotonicity and associativity and the coradical filtration. Prove that C₀ is cosemisimple, every element belongs to some Cₙ and Δ(Cₙ)⊆Σ_(i+j=n) Cᵢ⊗Cⱼ. For finite-dimensional C prove Cₙ=(rad(C*)^(n+1))⊥ and compare comodule socle layers with coefficient support in Cₙ. Establish compatibility with subcoalgebras and passage through finite-dimensional subcoalgebras; supply the local argument instead of identifying an infinite algebraic dual with a finite algebra.

Source: EGNO §1.13. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; Tau Ceti Subcoalgebra, tensor products and finite-dimensional-subcoalgebra existence; NonsymmetricTannakaReconstruction §0.3 for matrix coefficients.

### 0.3 Functoriality and graded coalgebras

Prove the relevant filtration-preservation statements for coalgebra maps: an injective map preserves the coradical filtration and identifies it with the ambient intersection; for a map with f(C₀)⊆D₀ prove f(Cₙ)⊆Dₙ. Supply the image-coradical hypothesis in every use of a noninjective map. Construct gr C=⊕ₙ Cₙ/Cₙ₋₁, its homogeneous comultiplication and counit, and compare its degree zero with C₀. Construct filtered-comodule graded objects, including quotient coactions and map naturality.

Source: EGNO §1.13. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.2; Mathlib quotient modules and direct sums.

## Layer 1: pointed coalgebras and skew primitives

### 1.1 Pointedness and the first layer

Prove the equivalence between pointedness and all simple comodules being one-dimensional. Construct the basis of C₀ indexed by group-like elements. Prove the Taft–Wilson decomposition
C₁/C₀ ≅ ⊕_(g,h) Prim_(g,h)(C)/k(g−h),
including the coactions, independence and exhaustive image statement. Give the correspondence with extensions of one-dimensional comodules, with the (g,h) orientation derived from the displayed right coaction. Prove that a pointed noncosemisimple coalgebra has a nontrivial skew primitive.

Source: EGNO Corollary 1.13.6. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.1–0.2; NonsymmetricTannakaReconstruction §5.3 for group-like/weight-line comparison.

**Check.** The group coalgebra has C₁=C₀. A nonzero multiple of g−h does not by itself exhibit a nontrivial extension.

### 1.2 The first-layer injectivity criterion

For a coalgebra map f:C→D prove that injectivity of f restricted to C₁ implies injectivity of f. Construct the kernel argument using the exhaustive filtration and the first nonzero layer. This criterion does not assume finite-dimensional C.

Source: EGNO Proposition 1.13.8. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.2–0.3; linear kernels and quotient maps.

## Layer 2: tensor compatibility

### 2.1 The Chevalley property and Loewy lengths

Define the semisimple full subcategory of a locally finite tensor category and prove the equivalence between the Chevalley property and its closure under tensor. Under that property prove
Lw(X⊗Y)≤Lw(X)+Lw(Y)−1
for nonzero X,Y, and give the zero-object cases separately. Build the filtration of X⊗Y from the socle filtrations and prove its layers semisimple. Prove that pointed tensor categories have the Chevalley property and that their simple classes form a group under tensor product.

Source: EGNO Definition 4.12.3 and Propositions 4.12.4 and 4.12.6. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §0.1; FiniteTensorAndExactModuleCategories §§0.2, 0.6; native rigid and simple-object APIs.

### 2.2 Reconstruction and associated graded tensor structures

For comodules over a bialgebra compare the Chevalley property with the coradical being a subbialgebra. For a Hopf algebra include antipode stability and the sub-Hopf condition. Under this hypothesis prove CᵢCⱼ⊆Cᵢ₊ⱼ and construct gr H as a graded bialgebra or Hopf algebra. Construct the monoidal category of finite filtered comodules and its associated graded functor, including tensor compatibility. Use integer-indexed filtrations for the dual comparison and prove its reversed filtration formula. For a category equipped with an actual fibre functor, compare these constructions with its comodule model through reconstruction.

Source: EGNO §§4.12 and 5.11. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§0.2–0.3, 2.1; NonsymmetricTannakaReconstruction §§0.2–0.3, 2.1–2.4.

**Check.** A filtration formed without tensor-closed C₀ has no asserted multiplicative associated graded Hopf structure.

### 2.3 Classical Chevalley theorem

For any group or Lie algebra over characteristic-zero k prove that tensor products of simple finite-dimensional representations are semisimple. Construct the finite-image algebraic envelopes and the solvable-radical/reductive reduction, prove the complete-reducibility comparisons needed by that reduction, and give scalar-extension/descent from an algebraic closure. Use the native group and Lie representation carriers. The proof supplies the Chevalley property for these actual representation categories without assuming every representation category is semisimple.

Source: EGNO Theorem 4.12.1. The algebraic-envelope, complete-reducibility and descent adapters are targets here and reuse existing representation theory.

*Needs:* §2.1; Mathlib group representations, LieModule, finite-dimensional algebras and scalar extension; native algebraic-group and Lie representation APIs.

## Layer 3: pointed Hopf comparisons

### 3.1 Yetter–Drinfeld modules and Nichols algebras

Use the native Yetter–Drinfeld/centre interface over a Hopf algebra with bijective antipode. For the left-left convention spell out
δ(h⋅v)=h₁v₋₁S(h₃)⊗h₂⋅v₀
and c(v⊗w)=v₋₁⋅w⊗v₀, and prove the compatibility with the native convention, tensor product and finite duals. Construct the braided tensor Hopf algebra T(V) with V primitive. Define the maximal homogeneous braided Hopf ideal I with I∩(k⊕V)=0 and the Nichols algebra B(V)=T(V)/I. Prove existence, the degree-zero/one identification, its generator and primitive properties and its universal comparison with pre-Nichols algebras. Construct graded morphisms and transport under braided equivalences.

Source: EGNO §8.25. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* Mathlib tensor algebras, direct sums and quotients; Tau Ceti braided Hopf and centre APIs; HopfBraidingAndDoubles §§3.1–3.2 for the native finite double/centre comparison.

### 3.2 Degree-zero projection and bosonization

For pointed H identify (gr H)₀ with k[G(H)], construct the inclusion and degree-zero Hopf projection, and form its braided coinvariant Hopf algebra R. Prove gr H≅R#k[G(H)] with explicit multiplication, comultiplication and antipode comparisons. Identify R₁ with the infinitesimal Yetter–Drinfeld module and construct the Nichols algebra comparison under the degree-one-generation hypothesis. Construct the canonical surjection R→B(R₁) in the degree-one-generated case, and prove it is an isomorphism under the additional primitive-space condition Prim(R)=R₁. A general pre-Nichols algebra is not silently identified with the Nichols algebra.

Source: EGNO §5.11. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§1.1, 2.2, 3.1; NonsymmetricTannakaReconstruction §5.4.

### 3.3 Generation, finite dimension and characteristic

Prove that, over characteristic zero, a finite-dimensional bialgebra has no nonzero primitive elements. Prove that generation of gr H in degrees zero and one implies generation of H by group-likes and skew primitives. Under the explicit hypothesis that the degree filtration generated by H₁ equals the coradical filtration, prove the converse. Give the corresponding tensor-category statement using coefficients of objects of Loewy length at most two, proving both implications where they hold. Compute the group-algebra, Taft and enveloping-algebra examples. State the additional generation hypotheses in the Nichols and lifting comparisons.

Source: EGNO §§5.9 and 5.11. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§1.1, 2.2, 3.2; NonsymmetricTannakaReconstruction §§0.3, 6.2–6.4.

**Check.** U(𝔤) has nonzero primitives when 𝔤≠0 and is infinite-dimensional in characteristic zero. The primitive nilpotent Hopf algebra k[x]/(xᵖ) in characteristic p is a finite-dimensional counterexample to dropping characteristic zero.

## Layer 4: cocommutative Hopf structure in characteristic zero

### 4.1 Enveloping algebras of primitives

Give Prim(H) its commutator Lie algebra and construct the natural Hopf map U(Prim(H))→H. Over characteristic zero prove it is injective, using the primitive-element description of an enveloping algebra, PBW and the first-layer injectivity criterion. Prove compatibility with Hopf maps and identify the induced Lie and algebra maps. Construct any PBW/primitive comparison not supplied by the native enveloping-algebra API here.

Source: EGNO Proposition 5.10.1. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §1.2; Mathlib Lie algebras and universal enveloping algebras; Tau Ceti enveloping-algebra Hopf structure and PBW APIs.

### 4.2 Cartier–Gabriel–Kostant decomposition

For cocommutative H over algebraically closed characteristic-zero k, prove pointedness, let G=G(H) act on Prim(H) by conjugation, and construct the smash-product Hopf isomorphism U(Prim(H))#k[G]≅H. Specify its map u#g↦u g, its inverse and the exhaustive-generation argument through the coradical filtration. Prove the connected case H≅U(Prim(H)) and the finite-dimensional consequence H≅k[G]. Give the functorial comparison of Hopf maps with compatible group and Lie maps.

Source: EGNO Theorem 5.10.2. The additional comparisons and APIs stated here are roadmap targets.

*Needs:* §§1.1, 3.2, 4.1; Mathlib group algebras; the smash-product comparison constructed in this subsection.

**Check.** Characteristic p primitive truncated polynomial Hopf algebras do not satisfy the characteristic-zero decomposition.

## Scope and ownership

This roadmap owns Loewy/coradical comparisons, pointed first layers, the Chevalley filtration and the specified graded comparisons. NonsymmetricTannakaReconstruction owns reconstruction and bosonization; §3.1 owns the Nichols algebra interface and HopfBraidingAndDoubles owns the ordinary finite double. The pointed-generation conjectures in EGNO §5.11 are source context, not unconditional theorem targets.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.

## Exact supplier contracts

### From Tau Ceti and finite algebra models

Use native right comodules, subcoalgebras, matrix coefficients, finite-dimensional subcoalgebras and exact equivalences. Construct the coradical/Loewy adapters here. ArtinAlgebras supplies Jacobson-radical and finite envelope theory; §0.1 supplies its categorical transport.

### From reconstruction and braided Hopf theory

Use NonsymmetricTannakaReconstruction §§0.2–0.3, 5.3–5.4 and 6.2–6.4. The graded projection in §3.2 is constructed here before using bosonization. Use the native braided Hopf and centre structures and HopfBraidingAndDoubles §§3.1–3.2 for its finite-double comparison. §3.1 constructs the Nichols universal property and §3.2 its coradical-filtration comparison.

## References

- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015, §§1.9, 1.12–1.13, 4.12 and 5.9–5.11, especially Propositions 5.10.1 and 1.13.8 and Theorem 5.10.2.
- Taft and Wilson, On antipodes in pointed Hopf algebras, Journal of Algebra 29 (1974).
- Montgomery, Hopf Algebras and Their Actions on Rings, CBMS 82 (1993), coalgebra and pointed Hopf chapters.
- Andruskiewitsch and Schneider, Pointed Hopf algebras, New Directions in Hopf Algebras (2002).
