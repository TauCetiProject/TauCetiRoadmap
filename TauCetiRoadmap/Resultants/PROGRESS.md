# Progress log: Resultants

An append-only record of what landed on the Resultants roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"1aca01dd65ed3f656d1d4ffcfb4a9aca956f4b58","prs":[73074],"roadmap":"Resultants","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
## Resultants: 2026-12-28 to 2026-12-29 (`1aca01d` to `58c8fb5`)

This is the first work recorded for the roadmap. It is a single step in the graded algebra of Layer 0 (TauCeti#73074): graded extension of scalars now composes as it should. [`extendScalarsCompIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/ExtendScalars/Comp.html#TauCeti.GradedModuleCat.extendScalarsCompIso) identifies extension along `A → B → C` with extension along the composite, naturally in the module, and [`extendScalarsIdIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/ExtendScalars/Basic.html#TauCeti.GradedModuleCat.extendScalarsIdIso) identifies extension along the identity with the identity functor. For an augmentation `A → k` that splits the structure map, [`fiberExtendScalarsIso`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/ExtendScalars/Comp.html#TauCeti.GradedModuleCat.fiberExtendScalarsIso) shows that the fibre of `A ⊗_k Q` is naturally `Q`, with `x` going to `1 ⊗ (1 ⊗ x)`. This is the second statement of §0.5 in the roadmap, and it is what will let one read the coefficient modules `P_α` off `F_i ⊗_A R`.

The rest of §0.5 has not landed. That means the notion of a minimal complex, the theorem that a homotopy equivalence between minimal complexes is an isomorphism, and the vanishing of negative terms.
