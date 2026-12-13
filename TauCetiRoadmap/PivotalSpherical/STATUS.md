<!--tauceti-status:v1 {"roadmap":"PivotalSpherical","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8","ts":"2026-12-10T06:51:49Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"6.5 canonical algebra, 6.6 unimodularity, 6.7 Radford, 6.8 along Radford, 6.9 pivot-free nonvanishing, 6.3","state":"partial"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","remaining":"the canonical pivotal structure (8.2), the sphericity criterion chi^2 = 1 (8.3) and the indicators (8.4)","state":"partial"},{"id":"Layer 9","remaining":"9.1: the universal grading group of Vec^omega_G is G, waiting on Layer 8","state":"partial"},{"id":"Layer 10","state":"done"},{"id":"Layer 11","remaining":"pivot-free char-zero semisimplicity (11.3) and dimension (11.4) of the centre, waiting on 6.9; FP dimension of the centre (11.6)","state":"partial"}],"readme_sha":"bfd53530a356f78c3ece953ae4949a710a6769eeed64e053f4e7a2c3e80425c5","roadmap":"PivotalSpherical","to_sha":"6aee8e6b5fa1e9e5eb743d6010cc6623ef6370a8"}-->
# Status: PivotalSpherical

This file documents the status of the PivotalSpherical roadmap up until `6aee8e6` (2026-12-10T06:51:49Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 3, 5, 7 and 10 are done, and the Drinfeld-centre layer is nearly finished, although its characteristic-zero forms still assume a pivotal structure. On the pivot-free road, the Deligne product is now complete and the pivotalization has begun. The canonical algebra, unimodularity, the Radford isomorphism and pivot-free nonvanishing have not begun. The pivotal theory of `Vec^ω_G` is partial.

### Named results

- **Maschke's theorem for the Drinfeld centre**: the centre of a fusion category with nonzero global dimension is finite semisimple with finitely many simple classes. No pivotal structure is assumed, and the proof goes through the averaging identity ([`Center.isFiniteSemisimpleCategory_of_normGlobalDim_ne_zero`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Semisimple.html#CategoryTheory.Center.isFiniteSemisimpleCategory_of_normGlobalDim_ne_zero)).
- **The dimension of the centre**: for a pivotal fusion category over an algebraically closed field whose centre is finite semisimple, `dim Z(C) = (dim C)²` (Müger, Etingof–Nikshych–Ostrik) ([`Center.endAlgEquivOfSimple_globalDim`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Semisimple.html#CategoryTheory.Center.endAlgEquivOfSimple_globalDim)).
- **Nonvanishing of the global dimension**: a pivotal fusion category over an algebraically closed field of characteristic zero has `dim C ≠ 0` (Etingof–Nikshych–Ostrik) ([`globalDim_ne_zero`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Character.html#TauCeti.globalDim_ne_zero)). The version without a pivotal structure is still open.
- **Spherical implies ribbon**: in a braided spherical finite semisimple category whose simple objects have scalar endomorphisms, the induced twist is ribbon. Neither a simple unit nor finitely many simple classes is assumed (Henriques–Penneys–Tener) ([`ribbonCategory_of_sphericalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Ribbon/OfSpherical.html#TauCeti.ribbonCategory_of_sphericalCategory)).
- **The canonical pivotal structure of a pseudo-unitary category**: a pseudo-unitary complex fusion category has exactly one pivotal structure whose left dimensions are the Frobenius–Perron dimensions, and that structure is spherical ([`IsPseudoUnitary.existsUnique_pivotalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/PseudoUnitary/Existence.html#TauCeti.IsPseudoUnitary.existsUnique_pivotalCategory)). Pseudo-unitarity is still defined relative to a chosen pivotal structure.

### Notable definitions and infrastructure

- **The [Deligne product](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/DeligneProduct/Basic.html#TauCeti.DeligneProduct)** is the additive envelope of the `k`-linear tensor product. It has its universal property and monoidal and rigid structures. For finite semisimple factors it is [finite semisimple](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/DeligneProduct/Semisimple.html#TauCeti.DeligneProduct.instIsFiniteSemisimpleCategory) and its [simple classes are pairs](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Linear/DeligneProduct/Semisimple.html#TauCeti.DeligneProduct.simpleClassesEquiv) of simple classes. Together with the [rigid](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Opposite/Rigid.html#CategoryTheory.MonoidalOpposite.rigidCategory), finite semisimple monoidal opposite, it is the ambient category `C ⊠ Cᴹᵒᵖ` for the canonical algebra.
- **The [pivotalization](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Pivotalization.html#TauCeti.Pivotalization)** is taken along a monoidal isomorphism from the identity to the fourth dual. It is rigid with a tautological pivotal structure, and its forgetful functor [preserves squared norms](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Pivotal/Pivotalization.html#TauCeti.Pivotalization.squaredNorm_iso). Along the Radford isomorphism, it will remove the pivotal hypothesis from nonvanishing.
- **[`Vec^ω_G` over a commutative ring](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted.html#TauCeti.VecTwisted)** has finite projective components. Its [monoidal automorphisms of the identity are the characters of `G`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/MonoidalAut.html#TauCeti.VecTwisted.monoidalAutCharacterEquiv), so its pivotal structures form a torsor under `G →* Rˣ`.

### Roadmap coverage

Layers 0, 1 and 4 are supplied, and Layers 2, 3, 5, 7 and 10 are done.

- **Layer 6** is partial. 6.1, 6.2 and 6.4 are done; the fusion statement for `C ⊠ D` holds as separate instances, since the roadmap has no bundled fusion class. 6.8 has the pivotalization along an arbitrary isomorphism to the fourth dual and the count of lifts in characteristic other than two. It does not yet have the construction along the Radford isomorphism, or its fusion and sphericity. 6.3, 6.5–6.7 and 6.9 are untouched.
- **Layer 11** is partial. 11.1, 11.2 and 11.5 are done. 11.3 holds for nonzero global dimension and for pivotal categories in characteristic zero, and 11.4 holds for the pivotal global dimension. The pivot-free characteristic-zero forms of 11.3 and 11.4 wait on 6.9. The newly added 11.6, the Frobenius–Perron dimension of the centre, has not landed.
- **Layer 8** is partial. 8.1 is done over commutative rings. 8.2 has the character description and the torsor, but not the canonical pivotal structure. 8.3 and 8.4 are untouched.
- **Layer 9** is partial: the general grading theory is done, and 9.1 waits on Layer 8.

## The frontier

- **The canonical algebra (6.5).** Its prerequisites, the semisimple Deligne product and the rigid, finite semisimple `Cᴹᵒᵖ`, are in place. What remains is the action of `C ⊠ Cᴹᵒᵖ` on `C`, the algebra `⨁ S ⊠ ᘁS` with its multiplication, and the equivalence of `C` with its right modules.
- **Unimodularity and the Radford isomorphism (6.6–6.7).** These need 6.5.
- **Pivot-free nonvanishing (6.8 completed, 6.9, then 6.3).** This needs the pivotalization along the Radford isomorphism to be fusion and spherical.
- **The canonical pivotal structure on `Vec^ω_G` (8.2–8.4, then 9.1).** The first step is to prove that the components `ω(g, g⁻¹, g)` are monoidal. After that come the sphericity criterion `χ² = 1`, the indicators and `U(Vec^ω_G) = G`.
- **The centre without a pivotal structure (11.3, 11.4, 11.6).** This means `normGlobalDim (Center C) = (normGlobalDim C)²` and the square formula for Frobenius–Perron global dimension, both in characteristic zero. They need 6.9 for semisimplicity of the centre.
