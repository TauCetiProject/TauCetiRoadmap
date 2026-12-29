<!--tauceti-status:v1 {"roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"local existence by smoothening (1.7), the differential lattice (1.11), and the elliptic blowup non-example of 1.6","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the Picard normalisation sequence (4.1) and the geometric statements 4.3–4.15","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the converse of 6.5 (needs 2.7), and all of 6.0–6.4d and 6.6–6.15","state":"partial"}],"readme_sha":"e26d7437b637ee38388b58e75f6846a2b1f60cfef6bae1adc3a474c125450fe3","roadmap":"NeronModelsAndSemistableAbelianVarieties","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: NeronModelsAndSemistableAbelianVarieties

This file documents the status of the NeronModelsAndSemistableAbelianVarieties roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for local existence (§1.7), the invariant-differential lattice (§1.11) and one non-example. Abelian schemes are Néron models, abelian varieties spread out over Dedekind bases, and global existence reduces to the local rings. Layer 4's combinatorial §4.2 is done, but none of its geometry is. Layer 6 has one direction of §6.5. Layers 2, 3 and 5 have not begun.

### Named results

- **Abelian schemes are Néron models**: an abelian scheme over a connected Dedekind scheme is the marked Néron model of its generic fibre ([`AbelianScheme.neronModel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/AbelianScheme.html#TauCeti.AlgebraicGeometry.AbelianScheme.neronModel)). The proof uses [Weil's extension theorem for maps into proper group schemes over a Dedekind base](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/WeilExtension/Dedekind.html#TauCeti.AlgebraicGeometry.existsUnique_hom_of_isProper_of_grpObj).
- **Existence of Néron models is local for the local rings of a Dedekind base**: an abelian variety over the function field has a Néron model over `S` exactly when it has one over every local ring of `S` ([`AbelianVariety.nonempty_neronModel_iff_forall_stalk`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Dedekind.html#TauCeti.AlgebraicGeometry.AbelianVariety.nonempty_neronModel_iff_forall_stalk)). It glues the abelian-scheme model over a dense open with the local models (BLR §1.4, Theorem 3).
- **Spreading out over a Dedekind base**: an abelian variety over the function field extends to an abelian scheme over an open whose complement is finite ([`AbelianVariety.exists_abelianScheme_opens_finite_compl`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/SpreadingOut.html#TauCeti.AlgebraicGeometry.AbelianVariety.exists_abelianScheme_opens_finite_compl)).
- **Uniqueness of marked Néron models**: any two Néron models of one generic object are related by exactly one isomorphism compatible with the markings, for an arbitrary `j : η → S` ([`Neron.NeronModel.existsUnique_iso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.existsUnique_iso)).
- **Good reduction of a subvariety is smoothness of its special fibre**: over an integral base whose stalks are valuation rings, a closed subscheme of the generic fibre has good reduction at `s` exactly when the special fibre of its closure is smooth ([`Scheme.IdealSheafData.hasGoodReductionAt_iff_smooth_fiberToSpecResidueField`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GoodReduction/Subscheme.html#AlgebraicGeometry.Scheme.IdealSheafData.hasGoodReductionAt_iff_smooth_fiberToSpecResidueField)).

### Notable definitions and infrastructure

- **Models for a class of test morphisms.** [`Neron.Model`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Model.html#TauCeti.AlgebraicGeometry.Neron.Model) treats Néron and weak Néron models as a single structure. Models can be base-changed along smooth morphisms, [glued](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Gluing.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.glue) and [localized at a point of the base](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Neron/Localization.html#TauCeti.AlgebraicGeometry.Neron.NeronModel.localize), and all of the local-to-global argument runs through these operations.
- **Flat closures and good reduction of subschemes.** Over an integral base with valuation-ring stalks, every closed subscheme of the generic fibre has [exactly one flat extension](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/SchemeTheoreticImage/GenericFiber.html#AlgebraicGeometry.Scheme.IdealSheafData.existsUnique_flat_comap_eq). [`HasGoodReductionAt`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GoodReduction/Subscheme.html#AlgebraicGeometry.Scheme.IdealSheafData.HasGoodReductionAt) tests that extension for smoothness. It has every equivalent form that §1.9a asks for.
- **The lattice side of the monodromy pairing.** [Weighted graphs](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/Weighted.html#TauCeti.WeightedGraph) carry a positive-definite Gram pairing, and the [discriminant pairing](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/LatticePairing/Discriminant.html#TauCeti.LatticePairing.bijective_discriminantPairing) on their component groups is perfect. [Hecke families](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/DualGraph/Hecke.html#TauCeti.WeightedGraph.HeckeFamily) and their matchings act compatibly on cycles and component groups, which is what Layer 4's Hecke-equivariant statements will need.

### Roadmap coverage

**Layer 1** is partial.

- Done: §§1.1–1.5, §1.8, §1.9 and §1.10. §1.9 covers both spreading out and Dedekind gluing.
- §1.9a is done, including the worked elliptic examples on `y² + y = x³ − x`.
- §1.6 is done except for the explicit elliptic blowup non-example.
- Open: §1.7 (smoothening and local existence) and §1.11 (the differential lattice). `DedekindExistence` is therefore not yet proved, though by the locality theorem it reduces exactly to §1.7.

**Layer 4** is partial. §4.2 is done. The Picard-level normalisation sequence of §4.1 is missing, and so are §§4.3–4.15.

**Layer 6** is partial, with only one direction of §6.5.

**Layers 2, 3 and 5** are untouched.

## The frontier

- **Local existence (§1.7)**: this needs smoothening over a complete discrete valuation ring, the upgrade from a group weak model to the full mapping property, and descent from `R̂` to `R`. With these in place, global existence over a Dedekind base follows from the locality theorem above.
- **The converse of §6.5**: this is the claim that good reduction in the abelian-scheme sense implies good reduction of the minimal equation. With §1.8 now in place, the remaining prerequisite is the smooth-locus comparison of §2.7.
- **The identity component and component group (§§2.1–2.2)**: these are defined on any Néron model and need nothing beyond Layer 1's formal theory, but they have not been started.
- **The normalisation sequence (§4.1)**: the tree has a [sheaf-level normalization sequence](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Curves/NodalGluing/Normalization/Sequence.html#TauCeti.NodalGluing.normalizationSequence) for glued nodal curves. The target `0 → T_Γ → Pic⁰(C) → ∏ Jac(C_v) → 0` also needs relative Picard representability (ComplexComparisonPartII).
- **The invariant-differential lattice (§1.11)**: this needs invariant differentials of group schemes over a base (SchemeAndStackFoundations §3.8). For a general abelian variety it also waits on the global Néron model, and so on §1.7.
