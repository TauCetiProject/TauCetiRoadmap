# Progress log: FieldOfNorms

An append-only record of what landed on the FieldOfNorms roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"b60b1ab7a60e9e8042f674f0dad88e5eade5de8e","prs":[46618],"roadmap":"FieldOfNorms","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## FieldOfNorms: 2026-11-27 to 2026-12-05 (`b60b1ab` to `1b93b9e`)

The roadmap's first result is the description of open subgroups above `G_L` that Layer 0 starts from. For a separable extension `L/K` inside a normal extension `Ω/K`, [taking fixing subgroups](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/OpenSubgroup.html#IntermediateField.finiteSubextensionEquivOpenSubgroup) is an inclusion-reversing bijection from the finite subextensions of `L/K` onto the open subgroups of `Gal(Ω/K)` containing `L.fixingSubgroup`. The inverse takes the separable part of the fixed field (TauCeti#46618). Two supporting facts come with it: [the degree of a separable subextension equals the index of its fixing subgroup](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/OpenSubgroup.html#IntermediateField.finrank_eq_fixingSubgroup_index_of_le_separableClosure), and [such a subextension has an open fixing subgroup exactly when it is finite over `K`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/OpenSubgroup.html#IntermediateField.isOpen_fixingSubgroup_iff_of_le_separableClosure).

This is the half of target 0.0 that the definition of APF extensions needs: it is how each open `G_K(u)·G_L` becomes a finite subextension `E_u`. The other half, the isomorphism of `Field.absoluteGaloisGroup L` with `L.fixingSubgroup` as topological groups, has not landed. APF extensions, Herbrand functions and the field of norms itself have not been started.
