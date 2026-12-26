# Representation theory

A connected family of roadmaps for the representation theory of groups, algebras, and Lie algebras,
downstream of Mathlib. Each subdirectory is a self-contained roadmap (a definitive `README.md` plus a
`Suggested.lean` of target signatures); this page is the index and the map of how they fit together.

The organizing principle is the one stated across the roadmaps: build the general theory, and specialize
only where a special case genuinely unlocks the general construction. The module and algebra core is
primary and Mathlib-native; the analytic and categorical layers are introduced where they generalize.

## The roadmaps

- [**Semisimple algebras, Artin-Wedderburn, and module structure**](SemisimpleAlgebras/README.md) - the
  algebra foundation: the Jacobson radical, simple modules and Schur's lemma, the Wedderburn
  decomposition with uniqueness, the density theorem, central simple algebras, Skolem-Noether, and the
  Brauer group. Underpins character theory.
- [**Character theory of finite groups, and computing character tables**](CharacterTheory/README.md) -
  class functions, the group-algebra center and structure constants, completeness and both orthogonality
  relations, the arithmetic of character values, and an executable, proven-correct
  Burnside-Dixon-Schneider algorithm that computes character tables.
- [**Induction, restriction, and Mackey theory**](InductionRestriction/README.md) - induced and
  restricted representations, Frobenius reciprocity, the projection formula, induced characters, the
  Mackey decomposition and irreducibility criterion, and Clifford theory.
- [**Induction theorems in Grothendieck groups of modular representations**](ModularInduction/README.md)
  - the Grothendieck group `G₀(k[G])` over an arbitrary field as a ring with restriction, induction,
  and permutation classes, the reduction of `G`-modules modulo `ℓ`, and Artin's induction theorem in
  `G₀` in every characteristic, including the modular form consumed by the local Euler
  characteristic formula.
- [**Modular characters and blocks**](ModularCharactersAndBlocks/README.md) - Brauer characters,
  decomposition and Cartan matrices, projective characters, integral block idempotents, defect
  groups, and Brauer's three main theorems, with the principal-block and section-orthogonality
  interfaces used in finite-group theory.
- [**Root systems, Weyl groups, and the Cartan-Killing classification**](RootSystems/README.md) - the
  shared combinatorial foundation: root systems, the Weyl group as a Coxeter system, positive roots and
  the fundamental domain, and the Dynkin-diagram classification.
- [**The Ado–Iwasawa theorem and faithful finite-dimensional Lie representations**](AdoIwasawa/README.md)
  - the arbitrary-field embedding of every finite-dimensional Lie algebra in an endomorphism algebra,
  built through finite-dimensional enveloping-algebra targets, derivation-stable cofinite ideals in
  characteristic zero, and central `p`-polynomials with Krull intersection in positive characteristic.
- [**Semisimple Lie algebras: sl₂, highest weight, and the Weyl character formula**](LieHighestWeight/README.md)
  - on top of the native highest-weight theory, Weyl formulas and minuscule Pieri rule: normalized
  tensor comparisons, the split Serre presentation, explicit exceptional models, reductive
  centres with the concrete `gl_n` theory, and affine Weyl geometry.
- [**Finite-dimensional representations of the classical groups**](ClassicalGroups/README.md) - the
  standard representation and its tensor powers, the Weyl construction via Young symmetrizers, highest
  weights, Schur polynomials as characters, the Weyl dimension formula, and branching rules.
- [**The symmetric group, Specht modules, and Schur-Weyl duality**](SchurWeyl/README.md) - partitions and
  tableaux, Young symmetrizers, Specht modules and their classification, the hook-length formula, the
  Murnaghan-Nakayama rule, RSK, and Schur-Weyl duality.
- [**Compact groups, Haar measure, and the Peter-Weyl theorem**](CompactGroups/README.md) - Haar
  averaging and complete reducibility, matrix coefficients, Schur orthogonality in L²(G), the Peter-Weyl
  theorem, characters of compact groups, and the SU(2) and maximal-torus engine.
- [**Compact groups, part II**](CompactGroupsPartII/README.md) - builds on the compact-groups roadmap:
  the Hilbert-Schmidt energy identity for continuous kernels, invariant Hermitian metrics and unitary
  equivalence from equal characters, G-finite vectors in Banach representations, countability and
  metrizability, characters of arbitrary products, compact abelian Fourier theory, global forms with
  their formal characters, and unitary SU(2) actions.
- [**Duflo–Moore operators for square-integrable representations**](DufloMoore/README.md) -
  admissible windows and mixed coefficient orthogonality for irreducible unitary representations
  of locally compact groups, modular covariance and agreement with the scalar formal degree.
- [**Lie groups and the Lie algebra correspondence**](LieGroups/README.md) - the smooth-group side:
  the exponential map and one-parameter subgroups, `Ad`/`ad`, the closed-subgroup theorem, the Lie
  functor and Baker-Campbell-Hausdorff, Lie's third theorem, maximal-torus conjugacy and the general
  Weyl integration formula, complexification and real forms, Borel-Weil, and the Cartan/Iwasawa/KAK
  decompositions.
- [**Smooth vectors in Banach representations of Lie groups**](SmoothBanachRepresentations/README.md) - compact-support integration for arbitrary strongly continuous Banach actions, closed infinitesimal generators and mixed domains, the complete smooth-vector topology, full finite-sum Dixmier–Malliavin, functorial exactness, and smooth Banach-algebra spectral invariance.
- [**Clifford algebras, the Pin and Spin groups, and spin representations**](SpinRepresentations/README.md)
  - Clifford algebras and their structure, the Pin and Spin groups as double covers of O and SO, the
  spin and half-spin representations that supply the fundamental representations of types B and D, the
  low-dimensional exceptional isomorphisms, real Clifford algebras, triality, and Kostant's isotypy
  corollary: Lie algebras acting through the Clifford algebra, with the Clifford algebra of a
  semisimple Lie algebra isotypic for the half-sum of positive roots.
- [**Quiver representations and finite-dimensional algebras**](QuiverRepresentations/README.md) - path
  algebras, representations of a quiver, Krull-Schmidt, Gabriel's theorem (finite type ⇔ ADE Dynkin,
  indecomposables ↔ positive roots), reflection and Coxeter functors, and Auslander-Reiten theory.
- [**Krull-Schmidt categories and Auslander-Reiten theory of Artin algebras**](ArtinAlgebras/README.md) -
  Krull-Schmidt categories, finitely presented functors, Matlis duality over commutative Artinian
  rings, `Ext¹` and almost-split conflations in exact categories, the translate and almost-split
  sequences for Artin algebras, the valued Auslander-Reiten quiver, the classical finiteness
  theorems (the Harada-Sai lemma, Auslander's theorem on components of bounded length, and the first
  Brauer-Thrall conjecture), and Morita theory, global and dominant dimension, and the
  Morita-Tachikawa and Auslander correspondences.

## How they depend on one another

- **Ordinary and modular character theory share the algebraic foundations.** ModularCharactersAndBlocks
  consumes CharacterTheory's ordinary characters, ModularInduction's exact Grothendieck groups,
  SemisimpleAlgebras Layers 0–2 (the radical, simple modules and Artin–Wedderburn),
  QuiverRepresentations Layer 3's projective covers and Cartan matrix, and InductionRestriction
  Layer 6's Brauer induction. It adds the modular systems, decomposition map and block correspondences.
- **Semisimple algebras → character theory.** The Wedderburn structure of the group algebra and the
  count of irreducibles rest on the general semisimple-algebra theory.
- **Induction/restriction and Schur-Weyl feed character theory.** Induced and permutation characters, and
  the Murnaghan-Nakayama rule for symmetric groups, are character-table tools.
- **Root systems → Lie highest weight → classical groups.** Root systems and Weyl groups are the shared
  language; the highest-weight theory of semisimple Lie algebras specializes to the classical groups,
  where Schur-Weyl duality and Young symmetrizers connect to the symmetric group. The highest-weight
  roadmap's reductive `gl_n` layer supplies the Lie-algebra half of the classical-groups dictionary,
  matching `DominantWeight n` up to the non-integral central direction.
- **PBW feeds both Ado–Iwasawa and Lie highest weight.** Both consume Tau Ceti's ordered PBW basis and
  filtration directly. Ado–Iwasawa develops from them the cofinite-quotient machinery that is
  independent of highest weights; the highest-weight roadmap extends the native degreewise
  equivariance of PBW symmetrization to the global map and adds its filtration statement, the
  assembly of the centre symbols and the first-order bracket on the Rees zero fibre.
- **Ado–Iwasawa → Lie's third theorem.** The real specialization supplies the matrix embedding used by the
  Lie-groups roadmap to integrate an arbitrary finite-dimensional real Lie algebra. The full
  arbitrary-characteristic theorem remains algebraic and does not depend on Lie groups.
- **Character theory is the finite case of compact groups.** Peter-Weyl, restricted to a finite group,
  recovers the finite-group character theory, and the two share the orthogonality machinery.
- **Lie highest weight feeds Lie groups; Lie groups feed compact groups.** The highest-weight roadmap
  supplies the split Serre presentation that the Lie-group roadmap's complexification layer consumes.
  The Lie-group roadmap builds the smooth-group ↔ Lie-algebra correspondence that the compact-group
  roadmap presupposes, and abstracts the general Weyl integration formula the compact-group roadmap
  proves only for SU(2).
- **Compact groups → compact groups, part II.** Part II consumes the Haar, unitarization, Peter-Weyl,
  character and SU(2) results of the compact-groups roadmap. For its global forms it consumes the
  Lie-groups roadmap's exponential, automatic smoothness, Lie integration and covering groups (Layers
  0 and 2-5), compact structure theory (Layer 5A), maximal tori, Weyl group and compact real roots
  (Layer 6) and compact simply connected covers (Layer 7), the period and weight dictionary of a
  compact torus from the [convexity and toric roadmap](../SymplecticGeometry/ConvexityToric/README.md)
  (its T1), and the semisimple highest-weight modules already in Mathlib and Tau Ceti. Its
  countability criterion consumes the separability criterion for Hilbert bases of the
  [Banach-space-theory roadmap](../BanachSpaceTheory/README.md) (its B5).
- **Spin representations complete the classical groups.** The spin and half-spin representations are the
  fundamental representations of types B and D that are not realized in tensor powers of the standard
  representation, so they finish the classical-groups picture.
- **Lie highest weight and the spin roadmap meet again at Kostant's corollary.** The spin roadmap's
  Kostant layer states its summit against the highest-weight roadmap's reductive vocabulary (the
  `gl_n` classification and the isotypic decomposition toolkit) and cites its minuscule Pieri rule
  for the `gl_N` worked instance; in return it supplies the Clifford algebra of a Lie algebra with an
  invariant form as the model isotypic module, the Clifford analogue of Hopf-Koszul-Samelson.
- **Artin algebras generalize quiver representations' Auslander-Reiten theory.** The quiver
  roadmap's Layer 6 reads Tau Ceti's Auslander-Reiten theory of finite-dimensional algebras on
  quiver examples; the Artin-algebra roadmap states that theory over a commutative Artinian base
  ring and in Krull-Schmidt exact categories, with the field case as its case `R = k`. Both consume
  Tau Ceti's Krull-Schmidt theorem and radical.
- **Quiver representations meet root systems.** Gabriel's theorem identifies the finite-type quivers with
  the ADE Dynkin diagrams and the indecomposables with the positive roots, tying the finite-dimensional
  algebra theory back to root systems.

Roadmaps in this family also cite roadmaps outside it: the classical-groups and compact-groups roadmaps
border [reductive algebraic groups](../ReductiveGroups/README.md) and
[weighted orthogonal L² bases](../../Completed/OrthogonalL2Bases/README.md), the character-theory roadmap shares the
Frobenius-Schur indicator with [pivotal and spherical categories](../PivotalSpherical/README.md), and the
Schur-Weyl roadmap borders [Temperley-Lieb](../TemperleyLieb/README.md).

## Scope and boundaries

The following ownership boundaries distinguish the modular and ordinary theories and bound
the remaining subjects in this family.

- **Ordinary and modular representations have separate owners.** CharacterTheory owns ordinary
  characters in nonmodular characteristic. GrothendieckEulerForms owns exact K₀; ModularInduction owns its group-algebra specialization and
  modular Artin induction. [ModularCharactersAndBlocks](ModularCharactersAndBlocks/README.md)
  consumes these foundations, imports Brauer characters and their projective pairing from
  GL2AutomorphicRepresentationsAndTransfer §R17.5.11, and owns the Brauer-character basis theorem,
  decomposition matrices, Brauer reciprocity and blocks with defect.
  Family-specific modular representation theory of symmetric groups is outside this family.
- **Unitary representations.** The compact-group roadmaps develop Peter-Weyl theory and compact
  Frobenius-Schur theory. DufloMoore treats square-integrable irreducible representations of
  locally compact groups, including nonunimodular groups. SmoothBanachRepresentations develops
  orbit regularity, infinitesimal domains and compact-support factorization for arbitrary
  finite-dimensional real Lie groups and strong Banach representations, including the unitary
  case. General Plancherel theory, the tempered spectrum and the classification of noncompact
  unitary duals remain outside this family. The Lie-groups roadmap treats the structure of
  noncompact real reductive groups (Cartan involutions, Iwasawa and KAK decompositions) used by
  the compact theory.
- **Finite-type root systems only.** The root-system and highest-weight roadmaps stop at the finite
  (Cartan-Killing) classification: no affine or general Kac-Moody theory, no quantum groups. The
  quiver roadmap's Gabriel dichotomy points at tame/wild phenomena but does not develop them.
