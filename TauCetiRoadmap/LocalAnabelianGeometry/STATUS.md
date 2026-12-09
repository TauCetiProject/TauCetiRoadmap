<!--tauceti-status:v1 {"roadmap":"LocalAnabelianGeometry","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.2 is done; the p-adic model (0.1), reciprocity and the transfer (0.3), unit images (0.4), the logarithm (0.5) and spanning (0.6) are not established here","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"5e9d854ab31ea9fba7a0ed33f471537bc3d98c5d39e1f52ba856fdb21e9db5e5","roadmap":"LocalAnabelianGeometry","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: LocalAnabelianGeometry

This file documents the status of the LocalAnabelianGeometry roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The continuous transfer between topological abelianizations (item 0.2) is done, with every property and check the roadmap asks of it. The rest of Layer 0, the group-theoretic constructions of Layer 1, the comparisons with `K`, the Hodge–Tate criteria and the theorems of Mochizuki and Hyeon are not established by the material available here. That means they cannot be judged from it, not that they are known to be missing.

### Named results

- **Transitivity of the continuous transfer** — for `K ≤ H ≤ G` with `K` open of finite index, transferring from `G` to `H` and then to `K` agrees with transferring directly to `K` ([`TopologicalAbelianization.map_transfer_transfer`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.map_transfer_transfer)).
- **Naturality of the continuous transfer** — an isomorphism of topological groups carrying `H` onto `H'` intertwines the transfers to `H` and `H'`. This is the transport-of-structure statement that the Layer 1 constructions built from transfers will rely on ([`TopologicalAbelianization.transfer_topologicalAbelianizationCongr`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.transfer_topologicalAbelianizationCongr)).
- **The image of the transfer is invariant** — for normal `H`, conjugation by `G ⧸ H` on `H^ab` fixes every value of the transfer ([`TopologicalAbelianization.smul_transfer`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.smul_transfer)). On `H` itself the transfer is the norm over `G ⧸ H` ([`TopologicalAbelianization.transfer_mk_of_mem`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.transfer_mk_of_mem)).
- **The transfer followed by inclusion is a power** — composing the transfer with the map `H^ab → G^ab` induced by the inclusion raises every element to the `[G : H]`-th power ([`TopologicalAbelianization.map_subtype_transfer`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.map_subtype_transfer)). For commutative `G` the transfer itself is `x ↦ x^{[G : H]}`, the roadmap's `ℤ_p ≅ pℤ_p` check ([`TopologicalAbelianization.transfer_mk_of_isMulCommutative`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.transfer_mk_of_isMulCommutative)).

### Notable definitions and infrastructure

- **The continuous transfer** `G^ab →ₜ* H^ab`, for `H` open of finite index in `G`. It is Mathlib's transfer of the projection `H → H^ab`, descended to the topological abelianization of `G` because it is continuous ([`TopologicalAbelianization.transfer`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.transfer)). Several later items need it: reciprocity for the transfer (0.3), the transition maps of Kummer sequences (1.2) and of the additive module `(k^m)_+(G)` (1.4). A [factorisation lemma](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/TopologicalAbelianization/Transfer.html#TopologicalAbelianization.lift_transfer_mk) says how the discrete transfer of any continuous homomorphism to a commutative `T1` group passes through it.
- **The discrete transfer on normal subgroups.** Two general facts were added: on a normal subgroup the transfer is the norm over coset representatives ([`MonoidHom.transfer_apply_of_mem`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Transfer/Basic.html#MonoidHom.transfer_apply_of_mem)), and the transfer of a restricted homomorphism is a `[G : H]`-th power ([`MonoidHom.transfer_comp_subtype`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Transfer/Basic.html#MonoidHom.transfer_comp_subtype)). The topological statements above are derived from these.

### Roadmap coverage

Layer 0 is partial. Item 0.2 is complete, but the supplied material does not establish the `p`-adic model of `G_K` (0.1), reciprocity and the transfer (0.3), the images of the unit filtration in `G_K^ab` (0.4), the kernel and image of the logarithm on principal units (0.5), or the spanning lemma for open subgroups of units (0.6). Layers 1 through 6 are unassessed. No earlier report exists for this roadmap, and nothing for those layers is in the evidence here, so whether any of their milestones already exist in Tau Ceti cannot be judged.

## The frontier

- **Reciprocity and the transfer (0.3)** — prove `Ver(Art_K(x)) = Art_L(x)` for `x ∈ Kˣ` on full abelianizations by passing ClassFieldTheory's finite-level ground-inclusion square to the limit. With 0.2 in place, what remains is the ClassFieldTheory input (Layers 4 and 7) and the open subgroup `G_L` from FilteredLocalGaloisGroups §2.0.
- **Kummer sequences and Tate modules (1.2)** — define the Tate module along a Kummer sequence, with transition maps `x ↦ Ver⁻¹(x^ℓ)`, and the character by which `G` acts. Naturality of the transfer gives its transport-of-structure statement.
- **The additive module `(k^m)_+(G)` (1.4)** — the colimit along transfers of `U(H) ⊗ ℚ_p`. It also needs `P(G)` (1.3) and the `ℤ_p`-linearity of the logarithm on all of `U(K,1)` (0.5), which the roadmap records as available in Tau Ceti only on deep units.
- **The `p`-adic model of `G_K` (0.1)** — the isomorphism of `G_K` with a fixing subgroup of `Gal(PadicAlgCl p/ℚ_p)`, which the Hodge–Tate layers need. Its status is not established here.
