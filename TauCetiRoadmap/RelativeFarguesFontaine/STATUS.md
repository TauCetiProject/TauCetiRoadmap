<!--tauceti-status:v1 {"roadmap":"RelativeFarguesFontaine","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Lubin-Tate lift (0.14); Frobenius comparison of period charts (0.15); root-extension charts, integral period spaces and gluing, Cohen lifts (0.16-0.23)","state":"partial"},{"id":"Layer 1","remaining":"all-E radius and annulus comparison (1.2); continuity on spectra (1.3); Frechet and union Robba rings (1.4); 1.5-1.18 not audited","state":"partial"},{"id":"Layer 2","remaining":"sheafiness of the structure presheaf over a perfectoid base (2.1); diamond formula and map to the base (2.2); 2.3-2.5 not audited","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"flat-completion glueing pair (Stacks 15.92.8); tensor and dual data and Tate-square comparison (6.1); modifications and B-pairs (6.6-6.16)","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"465f37e7a1f7e2a8319a66a081b556324068420aa038a2560435f8661b4e24ca","roadmap":"RelativeFarguesFontaine","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: RelativeFarguesFontaine

This file documents the status of the RelativeFarguesFontaine roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebraic patching under the modification theorems is essentially complete. This includes Kedlaya–Liu's exact-square gluing, for finite projective modules and for finite étale algebras, and the non-noetherian Beauville–Laszlo theorem in all three parts. Layers 0, 1, 2 and 6 are partial. Nothing has landed for modifications of vector bundles or of `G`-bundles, and Layers 3–5 and 7 have not been audited.

### Named results

- **The Beauville–Laszlo theorem for glueing pairs** — for `(R → R′, f)` a glueing pair, the canonical datum is [an equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/BeauvilleLaszlo.html#TauCeti.GlueingPair.glueablePatchingEquiv) from glueable modules to patching data. Both [flatness](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Descent.html#TauCeti.GlueingPair.flat_iff) and [finite projectivity](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Descent.html#TauCeti.GlueingPair.finite_and_projective_iff) are detected on the two pieces. Neither needs a noetherian hypothesis.
- **Finite étale gluing (Kedlaya–Liu 1.3.10)** — over an exact square with universal comparison surjectivity whose corners cover the maximal ideals, base change is [an equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteEtale.html#TauCeti.ExactSquare.finiteEtalePatchingEquiv) from finite étale algebras to finite étale patching data.
- **The finite projective patching equivalence (Kedlaya–Liu 1.3.8–1.3.9)** — under the same hypotheses, [the canonical datum is an equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective/Equivalence.html#TauCeti.ExactSquare.finiteProjectivePatchingEquiv) from finite projective modules to finite projective patching data. Its sections [commute with base change](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/BaseChange.html#TauCeti.ExactSquare.bijective_sectionsBaseChange).
- **Gauss norms define the weak topology (Fargues–Fontaine 1.4.11)** — the Gauss-norm balls [form a neighbourhood basis](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/GaussNorm/Topology.html#TauCeti.RamifiedWittVector.hasBasis_nhds_adicTopology_gaussNorm) for the `(π, [ϖ])`-adic topology on ramified Witt vectors.
- **Expansions in `Q`-Teichmüller digits** — every ramified Witt vector has [a unique `V`-adic expansion](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Expansion.html#TauCeti.RamifiedWittVector.existsUnique_verschiebung_twistedTeichmuller) in `Q`-Teichmüller digits.

### Notable definitions and infrastructure

- **[Exact squares](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/ExactSquare.html#TauCeti.ExactSquare) and [patching data](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Data.html#TauCeti.PatchingData)** — the topology-free setting for every gluing statement in Layer 6. Zariski squares and glueing pairs are special cases.
- **[Gauss norms](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/GaussNorm/Basic.html#TauCeti.RamifiedWittVector.gaussNorm) and [interval rings `B_[r,s]`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/IntervalRing/Basic.html#TauCeti.RamifiedWittVector.IntervalRing)** — the norms are multiplicative for multiplicative coefficient seminorms, and functions glue across overlapping annuli. They are the analytic ground for Layer 1.
- **[Integral period chart rings](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Ramified/PeriodChart.html#TauCeti.RamifiedWittVector.PeriodChart)** — `Bₙ = W⟨πⁿ/[ϖ]⟩[1/[ϖ]]` is a Tate Huber pair with integrally closed plus ring. It has [the universal property](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Ramified/PeriodChart.html#TauCeti.RamifiedWittVector.existsUnique_periodChartPair_hom) of the rational subset `|π|ⁿ ≤ |[ϖ]| ≠ 0`.

### Roadmap coverage

**Layer 0 is partial.** §§0.1, 0.2 and 0.11–0.13 are done. Uniqueness of `[a]_Q` is stated only over `π`-torsion-free algebras. §0.15 is done except the Frobenius comparison between charts. Nothing was found for §0.14 or §§0.16–0.23.

**Layer 1 is partial.** In §1.2 the [radius](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Radius.html#TauCeti.FarguesFontaine.radius) exists only on the `p`-typical domain. There it is continuous and positive, and it is multiplied by `p` under Frobenius. The all-`E` version and the comparison with annuli are missing. §1.3 is done except continuity on spectra. The Fréchet and union Robba rings of §1.4 were not found, and §§1.5–1.18 have not been audited.

**Layer 2 is partial.** For §2.1, the tree has [the quotient `𝒳 = 𝒴/φ^ℤ` as an adic space](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.spaXAdicSpace) whenever `𝒪_𝒴` is a sheaf, with affinoid charts on wandering windows. [Sheafiness](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AdicSpace/FarguesFontaine/Adic.html#TauCeti.FarguesFontaine.isSheaf_spaYPresheaf) is proved only over the valuation ring of a perfect field, not over a perfectoid base `S`. No diamond comparison (§2.2) was found.

**Layer 6 is partial.** §§6.2–6.5 are done except the flat-completion glueing pair (Stacks 15.92.8). Exactness for flat modules in §6.5(c) follows from the exact-square lemmas: the diagonal [is injective for flat modules](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/ExactSquare.html#TauCeti.ExactSquare.injective_patchingDiagonal), and the sequence is always exact in the middle and on the right. §6.1 now has base change along maps of squares. Tensor products and duals of data, and the comparison with Tate glueing squares, are missing. §§6.6–6.16 have only a ring-level [Beauville–Laszlo bijection on lattices](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Lattice.html#TauCeti.GlueingPair.latticeEquiv).

**Layers 3–5 and 7 are unassessed.** Layer 3 has generic inputs: [symmetric powers of sheaves](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SymmetricPower.html#TauCeti.CategoryTheory.symmetricPowerSheaf) with concatenation, and distinguished generators of `ker θ_Q`. No divisor moduli were found.

## The frontier

- **Flat completions (Stacks 15.92.8)** — show that `(R, f)` is a glueing pair whenever `R → R̂` is flat. This is the last open item of §§6.4–6.5.
- **Tensor products and duals of patching data (§6.1)** — define them componentwise, and compare sections for effective finite projective data. §6.9's exact tensor equivalence needs them.
- **Modifications at a relative Cartier divisor (§§6.6–6.7)** — the module-level Beauville–Laszlo theorem is now available, so lift it to vector bundles and `B⁺`-lattices. This also needs the divisor and completion inputs of Layer 3.
- **The Lubin–Tate lift (§0.14)** — the weak topology is in place, so build the weak limit `[x]_LT` and prove its compatibility with the formal group law.
- **The all-`E` radius and relative annuli (§1.2)** — carry the `p`-typical radius over to ramified `𝒴` with Frobenius factor `q`, and compare the rational opens `Y_[a,b]` with the interval rings.
