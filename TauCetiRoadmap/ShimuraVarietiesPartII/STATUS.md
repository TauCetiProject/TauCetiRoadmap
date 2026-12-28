<!--tauceti-status:v1 {"roadmap":"ShimuraVarietiesPartII","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4","ts":"2026-12-06T04:36:03Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the normalized Hodge model S of §0.1, its quotient stacks and prime-to-p tower, and the canonical étale and crystalline tensors","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"143c77cd883527b91501a7a74ac0e2bae80e087e10954425a4e8be0bfe6985b1","roadmap":"ShimuraVarietiesPartII","to_sha":"c84fe6f2cfb75293a286f59ab843813772f665d4"}-->
# Status: ShimuraVarietiesPartII

This file documents the status of the ShimuraVarietiesPartII roadmap up until `c84fe6f` (2026-12-06T04:36:03Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the roadmap's first report. The only work it can see is one piece of general scheme theory feeding Layer 0, and no milestone of any layer is shown to be proved. The supplied material does not cover anything that may have landed before this report's window, so every layer is recorded as unassessed rather than untouched. Nothing reported here bears directly on the summit, the rational common Frobenius class of §7.6.

### Notable definitions and infrastructure

- **Relative normalization is unchanged by an integral change of ambient scheme**: [`normalizationCompIntegralIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Normalization/Integral.html#AlgebraicGeometry.Scheme.Hom.normalizationCompIntegralIso). For X → Y and an integral morphism Y → Z, it identifies the normalization of X in Y with the normalization of X in Z, and the comparison respects the map from X and the projections to both ambient schemes. The integral models in this roadmap are defined as normalizations of Zariski closures in Siegel moduli schemes. The Zarhin comparison of §0.1 shows that the model is the same whether it is formed in the Siegel model of the chosen lattice or, through a finite map, in a principally polarized one, and that argument is an instance of exactly this fact (TauCeti#54253).

### Roadmap coverage

None of the eight layers can be judged from the supplied material. That covers the normalized tower and canonical tensors (Layer 0), the local geometry and canonical integral models of Hodge type (Layer 1), auxiliary Hodge covers and abelian-type descent (Layers 2–3), Newton strata and tensor isogeny groups (Layer 4), functoriality and ordinary special lifts (Layer 5), Kottwitz–Rapoport curves (Layer 6) and the Frobenius classes (Layer 7). The normalization comparison above is a tool for §0.1, not that section's definition of the integral Hodge model. Nothing reported here constructs the model itself.

## The frontier

- **Integral Hodge data and the normalized model (§0.1).** Define S as the normalization of the closure of Sh_K(G,X) in an integral Siegel model, together with the Zarhin comparison that makes it a quasi-projective scheme. The new normalization comparison supplies the general fact that this comparison applies; the properness and quasi-finiteness of the Zarhin map are separate inputs. The single-lattice Siegel models come from PELModuli, and the lattice-chain case waits on the chain-level moduli scheme that the README flags as a gap in ShimuraCompactifications Layer 7.
- **Integral Shimura stacks and the prime-to-p tower (§§0.2–0.3).** Form quotient stacks at non-neat level and finite étale transition maps between neat levels, extending sections across the normal model. These need §0.1 and the stack foundations it cites.
- **Canonical étale and crystalline tensors (§§0.4–0.6).** The crystalline side depends on parallel transport and on extending integral Hodge realizations, both flagged as gaps in other roadmaps (CrystallineCohomology §CR.7.3, ShimuraVarieties §7.0i).
- **Local structure of Hodge-type models (Layer 1).** Adapted deformation rings for normalization branches and the local-model diagram rely on the very-good machinery of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§2.10–2.11 and §§4.3–4.4. They cannot start until Layer 0 provides the model and its tensors.
