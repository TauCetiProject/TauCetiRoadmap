# Functor of Points Roadmap Reading Outline

Planned definitions, constructions, theorems and examples, following the numbering of the
[full roadmap](FunctorOfPoints-roadmap.md). Each bullet names an item without giving its
detailed definition or proof.

**FOP schemes** use the functor-of-points definition. **LRS-schemes** use the locally ringed
space definition. The FOP theory is developed independently; Layer 4 and the explicitly
marked comparisons connect it to LRS theory. Work is over a commutative base ring unless
the absolute case is specified. Projective spaces and Grassmannians use the quotient convention.

## Layer 0 Algebraic affine sites

### 0.1 Algebraic affine sites

- The category of affine test objects and the affine functor associated to an algebra.
- Definition of the Zariski topology by principal-localization covers.
- Base change, composition and refinement of principal-localization covers.
- Characterization of covering sieves by principal-localization families.
- Equivalent Zariski topology from covering families of flat ring epimorphisms of finite presentation.
- Algebraic definitions of the fppf and fpqc topologies and their covering families.
- Comparison of the Zariski, fppf and fpqc topologies.
- Reduction of finite covering families to their product, with the finite-product decomposition.
- Subcanonicity of the three topologies.
- Equalizer criteria for Zariski and fpqc sheaves.
- Examples: the two-factor cover of a product ring; the empty cover of the zero ring.
- Examples distinguishing flatness, faithful flatness and Zariski covering families.

## Layer 1 Fibred categories pseudofunctors and stacks

### 1.1 Fibred categories and cartesian pullback

- Fibred categories, their fibres and cartesian morphisms.
- Pullback functors from choices of cartesian lifts.
- Identity and composition isomorphisms for pullback, with coherence.
- Independence of the choices of cartesian lifts.
- Factorization into a vertical morphism followed by a cartesian morphism.
- Cartesian functors and natural transformations over the base category.

### 1.2 Pseudofunctors and the Grothendieck construction

- Category-valued pseudofunctors, pseudonatural transformations and modifications.
- The Grothendieck construction for a contravariant pseudofunctor.
- Identification of its fibres and proof that its projection is fibred.
- Construction of a pseudofunctor from a fibred category and chosen pullbacks.
- Equivalence of the two descriptions, including morphisms, transformations and coherence.

### 1.3 Groupoid fibres and set-valued functors

- Categories fibred in groupoids and their characterization by vertical isomorphisms.
- Comparison with groupoid-valued pseudofunctors.
- The category of elements of a set-valued presheaf and its discrete fibres.
- Comparison of natural transformations with cartesian functors.
- Equivalence between the sheaf condition and the stack condition for discrete-valued pseudofunctors.
- Examples: the category of elements of a representable functor; automorphisms of one-dimensional vector spaces.

### 1.4 Descent data prestacks and stacks

- Descent data, their morphisms and the cocycle condition on overlaps.
- Comparison of overlap descriptions with general descent data.
- Comparison of descent in fibred-category and pseudofunctor language.
- Prestacks as descent of morphisms; stacks as effective descent of objects as well.
- Full-faithfulness and equivalence criteria for the functor to descent data.
- Invariance under equivalences of pseudofunctors.

### 1.5 The affine test sites and the module pseudofunctor

- Specialization of the categorical foundations to the Zariski, fppf and fpqc affine sites.
- Explicit descent data on localization covers and faithfully flat covers.
- Variance of pullback relative to algebra maps.
- The module pseudofunctor, with extension of scalars as pullback.
- Coherent identity and composition isomorphisms for extension of scalars.

## Layer 2 Modules quasi-coherent sheaves and descent

### 2.1 Modules over a functor

- Definition of a module over a functor and its base-change coherence.
- Morphisms of modules and the category of modules over a functor.
- Comparison with pseudonatural transformations and cartesian sections.
- The structure module.
- Pullback of modules, with identity and composition compatibility.
- Additive structure and pointwise cokernels.
- Tensor products and symmetric monoidal structure.
- Global sections as compatible families, with their scalar action.

### 2.2 The affine case

- Equivalence between modules over an affine functor and modules over its representing algebra.
- Evaluation at the universal point and the inverse construction by extension of scalars.
- Compatibility with tensor products and pullback.

### 2.3 fpqc invariance and descent in presheaf form

- Invariance of the module category under fpqc-local isomorphisms of functors.
- Beck's comonadicity theorem applied to faithfully flat extension of scalars.
- Identification of the resulting comonad and its coalgebras as module coactions.
- Equalizer description of the descended module and recovery after extension of scalars.
- Equivalence between coactions and ordinary isomorphism-and-cocycle descent data, including morphisms.
- Compatibility of the canonical descent functor with the comonad comparison functor.
- The fpqc stack property of the module pseudofunctor.
- Deduction of the general pullback equivalence for modules over functors.
- Examples: real forms of complex vector spaces; the two-piece cover of the integers; failure of descent detection over the rationals alone.

### 2.4 Finite generation and presentation of modules

- Pointwise definitions of finite generation and finite presentation over a functor.
- Distinction between local finiteness and generation by global sections.
- Agreement with ordinary module finiteness on an affine functor.
- Stability under arbitrary base change and pullback.
- Zariski locality, faithfully flat descent and fpqc locality.
- Restriction of descent equivalences to modules satisfying either finiteness condition.
- Finite presentation implies finite generation.
- Stability under finite direct sums, tensor products and pointwise exact extensions.
- Quotients of finitely generated modules and cokernels between finitely presented modules.
- Examples: a cyclic module that is not finitely presented; an infinite-dimensional vector space; finite projective modules.

### 2.5 Vector bundles and line bundles

- Definition of finite locally free modules through finite projective modules at test points.
- Rank on the prime spectra of fibre algebras and compatibility with base change.
- Identification of tensor-invertible modules with rank-one projective families.
- Relation between finite locally free modules and finitely presented flat modules.

### 2.6 Quasi-coherent algebras and affine morphisms

- Definition of a quasi-coherent commutative algebra over a functor.
- Definition of an affine morphism of functors by representability of affine pullbacks.
- Construction of relative spectrum directly in the FOP framework.
- Contravariant equivalence between quasi-coherent algebras and affine morphisms.
- Compatibility with pullback.
- fpqc descent of affine morphisms over arbitrary presheaf bases.
- The terminal-base example: ordinary algebras and their affine functors.

### 2.7 Finiteness conditions for algebras and affine morphisms

- Finite generation as an algebra and finite presentation as an algebra.
- Finiteness and finite presentation of the underlying module, kept distinct from algebra finiteness.
- Agreement with the ordinary algebraic conditions in the affine case.
- Stability under arbitrary base change and pullback.
- Zariski locality, faithfully flat descent and fpqc locality.
- Restriction of algebra descent to the finiteness conditions.
- Finite presentation implies finite type; module-finite algebras are of finite type.
- Examples: a polynomial algebra; a quotient by an infinitely generated ideal; truncated polynomial algebras.

## Layer 3 Open and closed subfunctors and FOP schemes

### 3.1 The affine subfunctors V(I) and D(I)

- Definitions of the affine closed and open subfunctors associated to an ideal.
- Representation of the closed subfunctor by the quotient algebra.
- Representation of a principal open subfunctor by a localization.
- Covering a general open subfunctor by principal opens.
- Lattice laws for intersections, unions and joins of open and closed subfunctors.
- Distinction between pointwise unions and sheaf unions.
- Characterization of equality of open subfunctors by radicals, and of closed subfunctors by ideals.
- Compatibility with base change.
- Examples distinguishing ideal structure from underlying closed sets and nonaffine opens from affine opens.

### 3.2 Open and closed subfunctors of a general functor

- Definitions through pullback to affine test objects.
- Stability under pullback, finite intersections and composition.
- Sheaf properties of open and closed subfunctors.
- Unions of open subfunctors in the category of Zariski sheaves.
- Definitions of open and closed immersions of functors.
- Definition of Zariski-jointly-surjective families and open covers.
- Affine representability of closed pullbacks and the possible nonaffineness of open pullbacks.
- Examples: units, zero, nilpotents and the component subfunctors of the idempotent functor.

### 3.3 FOP schemes and locally representable functors

- Independent definition of a FOP scheme by a Zariski sheaf with an open affine cover.
- The category of FOP schemes, with natural transformations as morphisms.
- Identification of affine FOP schemes with functors represented by algebras.
- The absolute FOP theory on commutative rings, obtained algebraically from the relative theory.

### 3.4 Closed subfunctors and quotient algebras

- Characterization of closed immersions by quotient algebras of the structure module.
- Module-finiteness of the corresponding quotient algebras.
- Finite presentation of quotient algebras and local finite generation of defining ideals.

### 3.5 Closure properties and topological realization

- Fibre products of FOP schemes and their construction from tensor products on affine charts.
- Open and closed FOP subschemes.
- Disjoint unions and Zariski gluing of FOP schemes.
- Base change of FOP schemes along a base-ring map.
- Functorial definitions of quasi-compactness, quasi-separatedness and separatedness.
- Affine-chart and overlap criteria, with base change and composition.
- Construction of underlying spaces by gluing prime spectra of affine charts.
- Independence of charts and functoriality of underlying spaces.
- Correspondence between open subfunctors and open subsets of the underlying space.
- Local rings and residue fields, with independence of charts.
- Agreement of functorial and topological quasi-compactness.
- Locally Noetherian FOP schemes and universal closedness.
- Examples: the idempotent functor, sheafification of the square-unit quotient, and sheafification of isomorphism classes of line modules.

### 3.6 Locally finite type and locally finitely presented morphisms

- Definitions of local finite type and local finite presentation for arbitrary, possibly nonaffine, FOP morphisms.
- Independence of charts and equivalence of affine-atlas tests.
- Locality on source and target, composition and arbitrary base change.
- Agreement with algebraic finite type and finite presentation for affine morphisms.
- Definitions of finite-type and finitely presented morphisms, including the required quasi-compactness and quasi-separatedness.
- Definition of properness.
- The relative filtered-colimit condition for a natural transformation.
- Equivalent characterization by preservation of filtered colimits after affine base change.
- Equivalence of the relative filtered-colimit condition with LFP for FOP morphisms.
- Absolute characterization of LFP FOP schemes by preservation of filtered colimits.
- The affine starting point: finite presentation of an algebra and preservation of filtered colimits by its represented functor.
- Existence at a finite stage and eventual equality of points.
- Examples separating LFP from finite presentation and relative preservation from absolute preservation.

### 3.7 Geometric consequences of module and algebra theory

- Kernels and the abelian category of modules on a FOP scheme, using affine descent.
- Extension properties for module finiteness in that abelian category.
- Global sections computed from a small affine atlas and overlap refinements.
- Testing module and algebra finiteness on affine open atlases.
- Coincidence of finite type and finite presentation over locally Noetherian FOP schemes.
- Local Noetherianity for FOP schemes locally of finite type over a locally Noetherian base.
- Local constancy of vector-bundle rank on the underlying space.
- Correspondence between finite-type algebras and affine morphisms of finite type.
- Correspondence between finitely presented algebras and affine morphisms of finite presentation.
- Definition of finite morphisms and their correspondence with module-finite algebras.
- Finite presentation of closed immersions and local finite generation of their defining ideals.

## Layer 4 The bridge to the ringed space definition

All items in this layer are LRS comparisons.

### 4.1 The LRS points functor

- Construction of the functor of points of an LRS-scheme.
- Comparison of flat epimorphisms of finite presentation with affine open immersions.
- Equality of the algebraic affine topologies with the topologies induced from LRS-schemes.
- Comparison with the existing fppf topology and points sheaf.
- Continuity and cover density of the affine-spectrum functor.
- Sheaf properties, full faithfulness and preservation of limits of the points functor.
- Agreement with the algebraically represented functor in the affine case.
- Comparison with Hopf-algebra points and their group structure.
- Examples: affine-space points, the empty scheme and idempotents for a disjoint union.

### 4.2 Restriction to affines and sheaf categories

- Equivalence between sheaves on the LRS Zariski site and on the algebraic affine Zariski site.
- Corresponding equivalences for fppf and fpqc sheaves.
- Extension from affine test objects using affine opens of an LRS-scheme.
- Compatibility with represented sheaves and the LRS points functor.
- Examples: the affine line, the multiplicative group and non-quasi-compact disjoint unions.

### 4.3 The dictionary with Mathlib immersions

- Correspondence between open LRS-subschemes and open subfunctors.
- Order-reversing correspondence between ideal sheaves and closed subfunctors.
- Characterization of open and closed LRS immersions through their actual maps of points functors.
- Correspondence between open covers and Zariski-jointly-surjective open subfunctors.
- Passage from sheaves over the base LRS-scheme to total sheaves retaining the structure morphism.
- Comparison of the affine ideal formulas with LRS open and closed immersions.
- Examples: points of projective space requiring localization to enter a chart; distinct nonreduced closed subfunctors.

### 4.4 Equivalence of LRS-schemes and FOP schemes

- Equivalence between LRS-schemes over the base and FOP schemes over its ring.
- Identification of the forward functor with the actual LRS points functor.
- Construction and characterization of a representing LRS-scheme for each FOP scheme.
- Compatibility with fibre products, open and closed subschemes, gluing, disjoint unions and base change.
- Comparison of underlying spaces and geometric morphism properties.
- Correspondence between affine FOP schemes and affine LRS-schemes.

### 4.5 The absolute comparison

- Equivalence between the absolute FOP category and the category of LRS-schemes.
- Compatibility with the relative equivalence and the terminal LRS-spectrum of the integers.

### 4.6 Comparison with presheaves on all LRS-schemes

- Restriction of represented functors on LRS-schemes to absolute affine test objects.
- Characterization of representable Zariski sheaves on LRS-schemes by the FOP-scheme condition on their affine restriction.

### 4.7 Comparison with quasi-coherent sheaves

- Equivalence between modules over the points functor and quasi-coherent sheaves on an LRS-scheme.
- Construction in both directions, using affine restriction, extension of scalars and gluing.
- Compatibility with pullback, tensor products, structure modules and global sections.
- Comparison with the existing big-site module construction.
- Comparison of native module descent with LRS fpqc descent.
- Comparison of finite-type and finitely presented modules with the corresponding quasi-coherent sheaves.
- Comparison of finite locally free modules, line bundles and their isomorphism-class groups.
- Comparison of relative spectra and affine descent.
- Comparison of algebra finiteness with finite, finite-type and finitely presented affine LRS morphisms.

## Layer 5 The infinitesimal theory

### 5.1 Tangent spaces via dual numbers

- Definition of tangent spaces at algebra-valued points and differentials of natural transformations.
- Functoriality of differentials.
- Affine descriptions by derivations and Kähler differentials.
- Infinitesimal linearity and the module structure on tangent spaces.
- Infinitesimal linearity of FOP schemes, proved with affine charts and localization.
- Agreement of the intrinsic and affine module structures.
- LRS comparisons with the sheaf of differentials and the classical Zariski tangent space.
- Examples: affine space, the multiplicative group, roots of unity in characteristic p, the cusp and Jacobian kernels.
- The three-direction infinitesimal calculation needed for associativity of tangent addition.

### 5.2 The tangent-bundle functor

- Definition of the tangent functor and its projection to the original functor.
- Identification of its fibres with tangent spaces.
- Construction of the tangent FOP scheme from affine charts.
- Calculation for affine space.
- LRS comparison with the relative spectrum of the symmetric algebra of differentials.

### 5.3 Formal smoothness formal étaleness and formal unramifiedness

- Definition of the infinitesimal lifting map.
- Definitions of formal smoothness, formal étaleness and formal unramifiedness through square-zero lifting.
- Absolute versions and equivalence with testing nilpotent ideals.
- Stability under composition and base change.
- Agreement with the formal properties of algebra maps in the affine case.
- Formal étaleness as formal smoothness together with formal unramifiedness.
- Zariski locality for FOP schemes.
- Separate comparisons with the LRS formal-morphism predicates.
- Examples: coordinate lifting in affine space; the origin in the affine line; dual numbers; failure of formal smoothness for square roots of unity in characteristic two.

### 5.4 Smooth étale and unramified morphisms

- Smooth morphisms as formally smooth morphisms locally of finite presentation.
- Étale morphisms as formally étale morphisms locally of finite presentation.
- Unramified morphisms as formally unramified morphisms locally of finite type.
- Fully functorial smoothness and étaleness criteria using relative filtered colimits and lifting.
- Equivalence with algebraic smoothness, étaleness and unramifiedness on affine charts.
- Independence of charts and inclusion of nonaffine morphisms.
- Stability under composition and arbitrary base change; Zariski locality on source and target.
- Étaleness as smoothness together with unramifiedness.
- Separate LRS comparisons for all three properties.
- Examples: affine space, localizations, the origin in the affine line, and the formally étale but non-LFP map from the rational spectrum to the integer spectrum.

## Layer 6 Valuative criteria in points form

### 6.1 The lifting map

- Definition of the valuation-ring lifting map for a morphism of functors.
- Existence, uniqueness and combined valuative predicates.
- Valuative characterization of universal closedness under quasi-compactness.
- Valuative characterization of separatedness under quasi-separatedness.
- Valuative characterization of properness under finite type and quasi-separatedness.
- Native proofs using affine charts, prime spectra, valuation rings and gluing.
- Separate comparisons with the LRS valuative predicates and geometric criteria.

### 6.2 Discrete valuation rings over a Noetherian base

- The affine-space criterion for universal closedness of a quasi-compact morphism.
- A native Chevalley constructible-image theorem from affine algebra.
- Universal closedness tested by DVR existence for finite-type morphisms to a locally Noetherian target.
- Separatedness tested by DVR uniqueness for locally finite-type morphisms to a locally Noetherian target.
- Properness tested by unique DVR extension for finite-type morphisms to a locally Noetherian target.
- Specialization lifting through DVRs and the diagonal argument for uniqueness.
- Separate comparisons with the corresponding LRS statements.
- Examples: a nonextendible point of the affine line over the integers; extension in projective space; nonuniqueness for the line with doubled origin.

## Layer 7 Moduli examples and representability

### 7.1 Affine space

- Definition of affine space from the FOP perspective.
- Representation by a polynomial algebra.
- Coordinate hyperplanes and their open complements.
- Comparison with LRS affine space.

### 7.2 Grassmannians

- Definition of the Grassmannian from the FOP perspective, for an arbitrary base module.
- The Zariski sheaf property.
- Algebraic chart loci, their openness and affine representability.
- The open chart cover and the resulting FOP scheme.
- Matrix description over local rings using surjections and unit minors.
- Comparison with the existing LRS Grassmannian, compatible with its points correspondence.
- Example distinguishing rank over a fraction field from surjectivity over a local ring.
- Example of an infinite free base module giving a FOP scheme that is not quasi-compact.

### 7.3 Projective space

- Definition of projective space from the FOP perspective, with the quotient convention.
- Descriptions by rank-one projective quotients and their kernels.
- Unimodular coordinates modulo units over local rings.
- Standard affine charts and their covering property.
- The tautological quotient line bundle.
- Native valuative proof of properness.
- LRS comparisons with the Grassmannian, the Proj construction, standard opens and the tautological line bundle.
- Examples: projective dimension zero; points over the zero ring; nonfree rank-one quotients over nonlocal rings.
- Examples: tangent vectors on the projective line; the nontrivial tautological bundle; the blow-up of the affine plane from its associated relative spectrum.

### 7.4 Weil restriction of functors

- Definition of Weil restriction along a finite projective algebra.
- Preservation of Zariski and fpqc sheaves.
- Affine representability using algebraic Weil restriction and its universal property.
- Preservation of closed and open subfunctors.
- LRS comparison for closed Weil restriction.
- Examples: restriction from the complex numbers to the real numbers; restriction of affine space and a principal open along dual numbers.

## Scope boundaries

- General fibred categories and stacks are included; algebraic stacks, their atlases and geometric representability conditions are outside scope.
- Higher deformation theory, derived and spectral geometry, formal schemes, Hilbert and Quot representability are outside scope.
- General nonaffine Weil-restriction representability and relative Grassmannian developments remain assigned to the other roadmaps identified in the full version.
