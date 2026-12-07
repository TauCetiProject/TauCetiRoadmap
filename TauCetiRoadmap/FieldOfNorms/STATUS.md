<!--tauceti-status:v1 {"roadmap":"FieldOfNorms","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the topological isomorphism of 0.0, then APF extensions, Herbrand functions, stability, strictly APF, the elementary tower and abelian extensions (0.1–0.6)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ec2e3e72df3f3ee7eff2a664f98691b2752c2f24eb4573ed1046885bcea14004","roadmap":"FieldOfNorms","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: FieldOfNorms

This file documents the status of the FieldOfNorms roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just started. The only piece in place is the open-subgroup description in Layer 0's target 0.0, a Galois-theoretic prerequisite. APF extensions, Herbrand functions, the field of norms `X_K(L)`, the Galois-group isomorphism, Wintenberger's full faithfulness and the comparison with tilting have not begun.

### Named results

- **The correspondence between finite subextensions and open subgroups**: for `L/K` separable inside a normal `Ω/K`, sending `E` to its fixing subgroup reverses inclusion and is a bijection from the finite subextensions of `L/K` onto the open subgroups of `Gal(Ω/K)` containing `L.fixingSubgroup`. The inverse takes the separable part of the fixed field. ([`IntermediateField.finiteSubextensionEquivOpenSubgroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/OpenSubgroup.html#IntermediateField.finiteSubextensionEquivOpenSubgroup), TauCeti#46618)
- **Degree equals index**: the degree of a separable intermediate field of a normal extension equals the index of its fixing subgroup. ([`IntermediateField.finrank_eq_fixingSubgroup_index_of_le_separableClosure`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/OpenSubgroup.html#IntermediateField.finrank_eq_fixingSubgroup_index_of_le_separableClosure))
- **The openness criterion**: a separable intermediate field has an open fixing subgroup exactly when it is finite over the base. ([`IntermediateField.isOpen_fixingSubgroup_iff_of_le_separableClosure`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/OpenSubgroup.html#IntermediateField.isOpen_fixingSubgroup_iff_of_le_separableClosure))

### Roadmap coverage

Layer 0 is partial, and only barely. Of 0.0, the open-subgroup description is done, but the topological isomorphism `Field.absoluteGaloisGroup L ≃ₜ* L.fixingSubgroup` is not. Targets 0.1–0.6 are untouched: the APF definition, the Herbrand functions `ψ_{L/K}` for closed subgroups, stability, strictly APF extensions with `i(L/K)` and `c(L/K)`, the elementary tower, and abelian extensions. Layers 1–5 are untouched, and the supplied material records nothing for them.

## The frontier

- **The fixing-subgroup model (rest of 0.0)**: the isomorphism `Field.absoluteGaloisGroup L ≃ₜ* L.fixingSubgroup` for every separable algebraic `L`. The README assembles it from existing restriction and extension isomorphisms, so it needs no new mathematics.
- **APF extensions (0.1)**: define APF by openness of every `G_K(u)·G_L`, and use the new correspondence to attach the finite subextension `E_u`. Show that `u ↦ E_u` is monotone with union `L`, and that finite separable extensions are APF. This needs the upper filtration `F_K` from FilteredLocalGaloisGroups Layer 2.
- **Herbrand functions and stability (0.2–0.3)**: extend `ψ_{L/K}` from open subgroups to closed ones with every `G_K(t)·G_L` open. Prove transitivity and the three stability statements, which come down to an index identity.
- **Abelian extensions are strictly APF (0.6)**: this covers the cyclotomic tower and every `ℤ_p`-extension with finite residue extension, which the later layers and worked examples use throughout. It needs Hasse–Arf and the graded embeddings into the residue field from the local-fields ramification roadmap, together with 0.4's definition of strictly APF.
- **The elementary tower (0.4–0.5)**: the invariants `i(L/K)` and `c(L/K)`, elementary extensions and the tower `K_n`. Layer 1's ring `A_K(L)` depends on these, since `r(E)` is defined through `i(L/E)` along the tower.
