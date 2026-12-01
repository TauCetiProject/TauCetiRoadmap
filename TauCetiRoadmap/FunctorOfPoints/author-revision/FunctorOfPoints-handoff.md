# Functor of Points Roadmap Handoff

Please process the revised [detailed roadmap](FunctorOfPoints-roadmap.md) into
`TauCetiRoadmap/FunctorOfPoints/` on [PR 2465](https://github.com/TauCetiProject/TauCetiRoadmap/pull/2465).
The detailed roadmap specifies the mathematical targets. The accompanying
[reading outline](FunctorOfPoints-reading-outline.md) is a concise guide to all 37 numbered
sections, not a replacement specification. Preserve the x.y numbering in both documents.

These revisions substantially change the foundations and dependency structure. Please
update the README, proposed Lean signatures, supplier contracts and affected cross-references
together, and return the processed changes and fresh review results to James Borger before
merging. The earlier approval does not cover this revised specification.

## Mathematical decisions

- Develop FOP schemes independently of LRS-schemes. A FOP scheme is a Zariski sheaf with
  an open affine cover; its morphisms are natural transformations. LRS equivalences are
  comparison theorems. Native definitions and foundational proofs must not depend on them.
- Layer 0 defines the affine topologies algebraically. The Zariski topology is generated
  by principal-localization covers. Its alternative flat-epimorphism description includes
  finite presentation and a faithfully flat product. Equality with the topologies induced
  along `algSpec` is a Layer 4 comparison.
- Layer 1 develops fibred categories, pseudofunctors and stacks in categories, including
  the groupoid and discrete cases. Algebraic stacks remain outside scope.
- Layer 2 develops modules and algebras on arbitrary functors, their finiteness properties
  and descent. Use the existing Beck comonadicity application to faithfully flat extension
  of scalars. The comparison with ordinary cocycle descent data is an explicit target,
  followed by the module stack theorem and presheaf invariance. LRS module descent is
  compared later; it is not a native proof input.
- Layer 3 develops FOP schemes and geometry natively. In §3.5, define quasi-compactness,
  separatedness and quasi-separatedness functorially, then construct associated spaces and
  local rings from prime spectra and localization. Prove the correspondence between open
  subfunctors and open subsets. No LRS structure sheaf is needed for these constructions.
- Section 3.6 includes nonaffine LFT/LFP morphisms and the relative filtered-colimit
  criterion. The criterion is a cartesian naturality square, not absolute preservation
  of colimits by the source. Finite presentation additionally requires quasi-compactness
  and quasi-separatedness. Native module and algebra consequences belong to §3.7.
- Layer 4 is the bridge to the ringed space definition. Include comparison of the actual
  points functor, immersions, spaces, local rings, residue fields, quasi-coherent modules,
  relative spectra and geometric properties.
- Layer 5 is The infinitesimal theory. Include formal properties and smooth/étale/unramified
  morphisms, with the finiteness conditions specified in §5.4. Unramified uses LFT;
  smooth and étale use LFP. Infinitesimal linearity must include the three-direction
  calculation needed for associativity.
- Layer 6 proves valuative criteria natively. Section 6.1 now states the quasi-separatedness
  hypotheses for the converses concerning separatedness and properness. The locally
  Noetherian DVR criteria retain the distinct hypotheses of §6.2.
- Layer 7 constructs the moduli examples natively and then compares them with LRS objects.
  Grassmannian local representability holds for arbitrary modules in the chosen universe;
  finite generation is not required. Reuse algebraic chart algebras and localization
  results. General chart pullbacks are ideal-valued open loci; a scalar determinant
  description requires a trivialization of the quotient.

## Processing instructions

1. Replace the old README specification with the revised detailed roadmap, adapting local
   links to the destination folder. Keep the mathematical definitions, hypotheses, scope
   and separation of native theory from comparisons intact. Retain the repository's
   required overview, conventions, layer, scope, supplier and reference organization.
2. Rework `Suggested.lean` against the destination repository's dependency pins. The current
   PR version defines its Zariski topology through `algSpec`, so it cannot be retained as
   the native definition. Use genuine algebraic definitions with real bodies. Do not hide
   missing native structures behind LRS aliases, vacuous predicates or admitted data-valued
   definitions. Explicitly document headline signatures that require as-yet undeveloped
   native carriers. The README remains definitive; its illustrative snippets are not
   already compiled declarations.
3. Separate native and comparison modules. Audit the transitive imports of reused algebraic
   and categorical suppliers; importing all of Mathlib into a native core module would
   defeat the requested import separation. Generic results should use their existing
   categorical and algebraic namespaces.
4. Synchronize names, layer comments, hypotheses, module documentation, metadata and supplier
   contracts. Retain `topic = "math.AG"`. Update incoming references from other roadmaps,
   especially SemiringSchemes, using the section map below. Keep scheme-level supplier
   dependencies on the comparison side, and check for cycles after reordering.
5. Update the PR description around the revised intrinsic FOP theory and the actual processed
   files. Remove historical claims about unresolved findings, old layer numbers, a
   reflexivity theorem removed from `Suggested.lean`, and build results for earlier heads.
6. Check the precise bibliographic locators at theorem targets. This pass checked the key
   Stacks finiteness, filtered-colimit, infinitesimal and valuative references, the relevant
   Strickland definitions/propositions, and local algebraic Grassmannian suppliers.
   Demazure–Gabriel, Jantzen and Eisenbud–Harris book locators have not been independently
   rechecked against copies. Preserve this distinction; use verified alternative references
   where appropriate, without inventing precise locators or narrowing the mathematics.
7. Run the targeted Lean build, topic validator, whitespace checks and a fresh mathematical
   review of the processed head. In particular, review the new native descent route, the
   nonaffine filtered-colimit criterion, native geometric constructions and the absence of
   LRS dependencies in foundational proofs. Report the results before James's merge review.

## Section map from the earlier PR

This map refers to PR head `684de563c4452781b390637b980cf2141717d446`. Splits identify
both the native target and its comparison; links should point to the part actually used.

| Earlier section | Revised section |
|---|---|
| 0.1 Affine topologies | 0.1 Native algebraic sites; 4.1 LRS site comparisons |
| 0.2 Points functor | 4.1 |
| 0.3 Sheaf equivalence | 4.2 |
| 1.1 Affine open and closed subfunctors | 3.1 |
| 1.2 General open and closed subfunctors | 3.2; LRS comparisons in 4.3 |
| 1.3 Immersion dictionary | 4.3 |
| 2.1 Locally representable functors | 3.3 |
| 2.2 Scheme equivalence | 4.4 |
| 2.3 Closure properties | 3.5; LRS comparisons in 4.4 |
| 2.4 Absolute case | 3.3 Native category; 4.5 LRS comparison |
| 2.5 Presheaves on all schemes | 4.6 |
| 3.1 Tangent spaces | 5.1 |
| 3.1b Tangent functor | 5.2 |
| 3.2 Infinitesimal lifting | 5.3; finiteness-enhanced properties in 5.4 |
| 4.1 Valuative lifting | 6.1 |
| 4.2 DVR criteria | 6.2 |
| 5.1 Affine space | 7.1 |
| 5.2 Grassmannians | 7.2 |
| 5.3 Projective space | 7.3 |
| 5.4 Weil restriction | 7.4 |
| 6.1 Modules over a functor | 2.1 |
| 6.2 Affine module equivalence | 2.2 |
| 6.3 Quasi-coherent sheaf comparison | 4.7 |
| 6.4 Module descent | 2.3; LRS comparisons in 4.7 |
| 6.5 Vector bundles and line bundles | 2.5; LRS comparisons in 4.7 |
| 6.6 Algebras and affine morphisms | 2.6; geometric dictionary in 3.7 and comparisons in 4.7 |

Layer 1 and §§2.4, 2.7, 3.4, 3.6–3.7, 5.4 supply substantial new material rather than
renumbering old sections.

## Review comment dispositions

Checked the PR conversation, submitted review and inline comments on 1 December 2026.
The latest AI review is the [approval of the earlier head](https://github.com/TauCetiProject/TauCetiRoadmap/pull/2465#issuecomment-7265986699),
posted 30 November 2026. The following dispositions refer to that review's identifiers.

| Comment | Disposition for the revised roadmap |
|---|---|
| C01 Grassmannian finiteness | Removed the unnecessary finite-generation hypothesis. Keep the native algebraic chart proof; the proposed LRS proof route is comparison only. Update the Lean signature accordingly. |
| C02 Ineffective descent check | Already replaced by the inclusion `2ℤ → ℤ`, which is an isomorphism on only one member of the stated cover. |
| C03 Descent dependency direction | Section 2.3 explicitly orders comonadicity, ordinary descent-data comparison, stack property and presheaf invariance. |
| C04 Spurious tangent dependency | Algebra/affine descent in §2.6 has no tangent-functor dependency. The build guide agrees. |
| C05 Claimed downstream dependencies | Overview and downstream wording now say the roadmaps share examples, without claiming FlagVarieties or SchubertGeometry depend on this roadmap. |
| C06 Stale PR description | Replacement instructions above describe the revised scope. Update the external PR description when processing. |
| N01 Proposed names | Naming conventions now explicitly distinguish proposed interfaces from existing declarations. |
| N02 Reference mismatch | Synchronized Stacks links in the body and bibliography; added the precise LFP proposition 01ZC. |
| N03 Missing locators | Added the checked affine module locator, retained existing locators and recorded the remaining book-locator verification in the processing instructions. |
| N04 Stale dependencies and labels | Native and comparison suppliers are separated; obsolete tangent/valuative dependencies are absent from native inputs. Updated ModularCurves references and replaced legacy AlgebraicVectorBundles labels with its scope and supplier contracts. |

Both [inline review comments](https://github.com/TauCetiProject/TauCetiRoadmap/pull/2465#discussion_r4630175398)
are addressed: §4.3 retains the total sheaf's projection to the base, and §7.2 uses the
[ideal-valued chart locus](https://github.com/TauCetiProject/TauCetiRoadmap/pull/2465#discussion_r4630175460).

The author's existing choice to define module families for arbitrary functors, with global
sections in the larger universe, remains explicit in §2.1. Human scope and provenance
questions from the earlier reviews were already answered at the author's direction in the
[earlier response](https://github.com/TauCetiProject/TauCetiRoadmap/pull/2465#issuecomment-6939677453).
No renewed author decision is requested on those points.

## Handoff status

The local specification and reading outline are ready for TauCeti processing. They have
received a consistency and source check, not a compiled Lean implementation or independent
review of the revised head. The build results and approval quoted in the old PR apply to
the old specification. All 37 section numbers match the outline; declared native section
dependencies point earlier and exclude Layer 4; Stacks links match between the body and
bibliography; local companion links and whitespace checks pass. The SemiringSchemes roadmap and its separate to-do items were not
changed in this pass. The author revision is supplied for processing and fresh review;
James's approval is required before merging.
