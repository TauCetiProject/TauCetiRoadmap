<!--tauceti-status:v1 {"roadmap":"PivotalSpherical","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.5 canonicalAlgebra, C ≌ H and Hopf-bimodule comparison; 6.6 unimodularity; 6.7 Radford; 6.8 along Radford; 6.9 pivot-free nonvanishing; 6.3","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"the canonical pivotal structure (8.2), the sphericity criterion chi^2 = 1 (8.3) and the indicators (8.4)","state":"partial"},{"id":"Layer 9","remaining":"9.1: the universal grading group of Vec^omega_G is G, waiting on Layer 8","state":"partial"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","remaining":"pivot-free char-zero semisimplicity (11.3) and dimension normGlobalDim_center (11.4) of the centre, waiting on 6.9","state":"partial"}],"readme_sha":"6736fbc2a1551939f37a31e519593a79eae51c2e64a3190ae7bdd5e2ead223fc","roadmap":"PivotalSpherical","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: PivotalSpherical

This file documents the status of the PivotalSpherical roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3, 5, 7 and 10 are done. The Drinfeld-centre layer now has every target in some form, including the Frobenius–Perron square formula. Its characteristic-zero forms still need a pivotal structure, or assume that the centre is semisimple. Layer 6 has the general machinery for the canonical algebra, but not the algebra itself, and nothing yet on unimodularity, the Radford isomorphism or pivot-free nonvanishing. The pivotal theory of `Vec^ω_G` is partial.

### Named results

- **Maschke's theorem for the Drinfeld centre**: the centre of a fusion category with nonzero global dimension is finite semisimple with finitely many simple classes. No pivotal structure is assumed ([`Center.isFiniteSemisimpleCategory_of_normGlobalDim_ne_zero`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Semisimple.html#CategoryTheory.Center.isFiniteSemisimpleCategory_of_normGlobalDim_ne_zero)).
- **The Frobenius–Perron dimension of the centre**: if the centre of a fusion category is finite semisimple, then `FPdim Z(C) = (FPdim C)²`. This needs no pivotal, spherical or pseudo-unitary structure ([`frobeniusPerronGlobalDim_center`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/FrobeniusPerron.html#TauCeti.frobeniusPerronGlobalDim_center)).
- **The dimension of the centre**: for a pivotal fusion category over an algebraically closed field whose centre is finite semisimple, `dim Z(C) = (dim C)²` (Müger, Etingof–Nikshych–Ostrik) ([`Center.endAlgEquivOfSimple_globalDim`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Semisimple.html#CategoryTheory.Center.endAlgEquivOfSimple_globalDim)).
- **Nonvanishing of the global dimension**: a pivotal fusion category over an algebraically closed field of characteristic zero has `dim C ≠ 0` (Etingof–Nikshych–Ostrik) ([`globalDim_ne_zero`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Character.html#TauCeti.globalDim_ne_zero)). The version without a pivotal structure is still open.
- **The canonical pivotal structure of a pseudo-unitary category**: a pseudo-unitary complex fusion category has exactly one pivotal structure whose left dimensions are the Frobenius–Perron dimensions, and that structure is spherical ([`IsPseudoUnitary.existsUnique_pivotalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/PseudoUnitary/Existence.html#TauCeti.IsPseudoUnitary.existsUnique_pivotalCategory)). Pseudo-unitarity is still defined relative to a chosen pivotal structure.

### Notable definitions and infrastructure

- **The [Deligne product](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/DeligneProduct/Basic.html#TauCeti.DeligneProduct)** is monoidal, rigid and, for finite semisimple factors, [finite semisimple](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/DeligneProduct/Semisimple.html#TauCeti.DeligneProduct.instIsFiniteSemisimpleCategory). Two-sided tensoring `X ⊗ Z ⊗ Y` now [extends to it](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/TwoSided/Basic.html#TauCeti.DeligneProduct.twoSidedTensorFunctor), giving the action of `C ⊠ Cᴹᵒᵖ` on `C` from which the canonical algebra is to be built.
- **Internal Homs for monoidal actions.** For a representable action, the [internal endomorphism object is an algebra](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/InternalHom/End.html#CategoryTheory.MonoidalCategory.MonoidalLeftAction.internalEndMonObj). The [internal Hom lands in right modules over it](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/InternalHom/RightMod.html#CategoryTheory.MonoidalCategory.MonoidalLeftAction.internalHomRightModFunctor). This is the abstract half of the right-module reconstruction in 6.5.
- **The [pivotalization](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Pivotalization.html#TauCeti.Pivotalization)** along a monoidal isomorphism from the identity to the fourth dual is rigid and tautologically pivotal. Along the Radford isomorphism, it should remove the pivotal hypothesis from nonvanishing.

### Roadmap coverage

Layers 0, 1 and 4 are supplied, and Layers 2, 3, 5, 7 and 10 are done.

- **Layer 11** is partial. 11.1, 11.2, 11.5 and now 11.6 are done; 11.6 is stated with finite semisimplicity of the centre as a hypothesis, as the roadmap specifies. 11.3 holds for nonzero global dimension and for pivotal categories in characteristic zero. 11.4 holds only for the pivotal global dimension.
- **Layer 6** is partial. 6.1, 6.2 and 6.4 are done. 6.5 has the two-sided action and the general internal-End and right-module machinery. It lacks `canonicalAlgebra`, the equivalence `C ≌ H`, kernel composition and `hopfBimoduleComparison`. 6.8 has pivotalization along an arbitrary fourth-dual isomorphism, but not the construction along the Radford isomorphism. 6.3, 6.6, 6.7 and 6.9 are untouched.
- **Layers 8 and 9** are partial. 8.1 is done over commutative rings. 8.2 has the description of pivotal structures as a torsor under characters, but not the canonical structure. 8.3 and 8.4 are untouched. The general grading theory of Layer 9 is done, and 9.1 waits on Layer 8.

## The frontier

- **The canonical pivotal structure on `Vec^ω_G` (8.2).** It remains to prove that the components `ω(g, g⁻¹, g)` are monoidal, by the cocycle computation the roadmap gives. Sphericity `χ² = 1`, the indicators and `U(Vec^ω_G) = G` follow on from it.
- **The canonical algebra (6.5).** The action of `C ⊠ Cᴹᵒᵖ` on `C` and the abstract internal-End algebra are in place. What remains is to prove representability for this action, specialize to `A = internalEnd(𝟙_ C)` with its split-semisimple description, and prove the reconstruction equivalence `C ≌ H`. Kernel composition and the Hopf-bimodule comparison follow.
- **Unimodularity and the Radford isomorphism (6.6, 6.7).** Both need 6.5. Then the pivotalization along `radfordIso` must be shown to be fusion and spherical (6.8).
- **Pivot-free nonvanishing (6.9, then 6.3).** This needs 6.8, together with the algebraicity and base-change transport through presentations of monoidal categories.
- **The centre without a pivotal structure (11.3, 11.4).** This means characteristic-zero semisimplicity of the centre and `normGlobalDim (Center C) = (normGlobalDim C)²`, and it waits on 6.9. Once semisimplicity is available, the Frobenius–Perron square formula applies unconditionally in characteristic zero.
