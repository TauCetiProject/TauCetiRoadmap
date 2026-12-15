<!--tauceti-status:v1 {"roadmap":"LogCalabiYauPairs","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 branch schemes, the sheaf Ω^p_X(log D) on schemes with étale descent and strict comparison, §1.3 residues, §1.4 independence of compactification","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"uniqueness and (−1)-curve facts of §5.1, the classification of minimal rational surfaces (§5.2), the boundary classification (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"everything stated for cycle pairs: unimodular rank-10 Picard lattice, R even negative definite, corner blow-up invariance, §§8.2–8.5","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"fc32523afaede4bc909bf88581a5188c734861e08aa88fdd1c06a17c0b0299c3","roadmap":"LogCalabiYauPairs","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: LogCalabiYauPairs

This file documents the status of the LogCalabiYauPairs roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has begun. Its local algebra in a normal crossings chart is in place: the definition of logarithmic forms, freeness, exterior powers, the complex and pullback. The scheme-level sheaf, residues and independence of the compactification have not landed. Layers 5 and 8 are touched only by general surface lemmas from neighbouring roadmaps. Every other layer is untouched.

### Named results

- **Deligne's exterior-power isomorphism.** In normal crossings coordinates the `p`-th exterior power of the logarithmic 1-forms is the module of logarithmic `p`-forms, compatibly with wedge products ([`exteriorPowerLogFormsEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Logarithmic/Basic.html#TauCeti.DeRham.exteriorPowerLogFormsEquiv)).
- **Freeness and rank of logarithmic forms.** In a chart where the divisor is `x_1 ⋯ x_r`, the logarithmic `p`-forms are free of rank `binom(n, p)`. The basis is built from `dx_i/x_i` for `i ≤ r` and `dx_j` for `j > r` ([`finrank_logForms`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Logarithmic/Basic.html#TauCeti.DeRham.finrank_logForms), [`logFormsBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Logarithmic/Basic.html#TauCeti.DeRham.logFormsBasis)).
- **Stability under products.** The wedge product of two logarithmic forms is logarithmic, and the differential preserves logarithmic forms ([`wedge_mem_logForms`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Logarithmic/Basic.html#TauCeti.DeRham.wedge_mem_logForms), [`d_mem_logForms`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Logarithmic/Basic.html#TauCeti.DeRham.d_mem_logForms)).
- **Pullback of logarithmic forms.** A commutative square of algebras that carries `f` to a divisor of `f′` sends forms logarithmic along `f` to forms logarithmic along `f′`. This is the affine core of the pullback statement of §1.4 ([`pullback_mem_logForms_of_dvd`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Logarithmic/Basic.html#TauCeti.DeRham.pullback_mem_logForms_of_dvd)).
- **Top-degree logarithmic forms are the simple-pole forms.** This is the chart-level form of `Ω^n(log D) = ω_X(D)` ([`logForms_top_eq_simplePoleForms`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Logarithmic/Basic.html#TauCeti.DeRham.logForms_top_eq_simplePoleForms)).

### Notable definitions and infrastructure

- **Logarithmic forms by Deligne's characterisation.** A form on `R[1/f]` is logarithmic when `fη` and `f dη` both come from regular forms on `R`. This takes no choice of components, as the README asks, so it is the right input for the étale-local definition of §1.2 ([`logForms`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Logarithmic/Basic.html#TauCeti.DeRham.logForms)).
- **The logarithmic de Rham complex** is a cochain complex with its inclusion into the de Rham complex of `R[1/f]`. The weight filtration and residues of §1.3 will be built on it ([`logComplex`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Logarithmic/Basic.html#TauCeti.DeRham.logComplex)).
- **The logarithmic differential `du/u`** of a unit is closed and additive on products, and it pulls back to the logarithmic differential of the image unit ([`dlogForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/DeRham/Differential.html#TauCeti.DeRham.dlogForm)). It is the generator needed for the generation statement of §1.2.

### Roadmap coverage

**Layer 1** is partial. From §1.2, the chart-level statements are proved: freeness, rank, exterior powers, closure under `d` and wedge, containment in simple-pole forms with equality in top degree, and `log ∅` giving regular forms. From §1.4, the affine pullback is proved. Still missing:

- the normal crossing pairs and ordered branch schemes `D̃_m` of §1.1;
- the sheaf `Ω^p_X(log D)` on a scheme with its étale descent;
- the comparison with the imported complex for strict crossings;
- the generation by `df/f`;
- the weight filtration and Poincaré residues of §1.3;
- independence of the compactification.

**Layer 5** is partial only through supplier lemmas. These are [Castelnuovo's contraction](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/IntersectionNumber/ExceptionalCurve/Castelnuovo.html#AlgebraicGeometry.Scheme.IdealSheafData.IsExceptionalCurveOfFirstKind.exists_contraction_of_isAmple) and the splitting of the [Picard group of a point blow-up](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/Picard.html#AlgebraicGeometry.Scheme.IdealSheafData.picardBlowupEquiv). The minimal-surface classification of §5.2 and the boundary classification of §5.3 are absent.

**Layer 8** is partial in the same sense. For a connected divisor meeting each of its components trivially, the tree has [linear independence of the components](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Boundary.html#TauCeti.AlgebraicGeometry.Chow.linearIndependent_primeDivisorClass) and the [radical of the boundary lattice spanned by `δ`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Boundary.html#TauCeti.AlgebraicGeometry.Chow.boundaryLattice_inf_orthogonal_eq_span_weilToLineBundleClassHom). These are pieces of §8.1. Nothing is stated for cycle pairs.

**Layers 2, 3, 4, 6, 7, 9, 10 and 11** are untouched. I found no discrepancies, dual complexes, tropicalisation, toric models, cycle pairs, periods, elliptic pairs or complex period comparisons in the tree.

## The frontier

- **The sheaf of logarithmic forms on a scheme (§1.2).** Globalise the chart-level `logForms` to a subsheaf of `j_*Ω^p_U` on a normal crossing pair. Prove freeness by étale descent, and compare with the strict-crossings complex of AlgebraicModuliForArithmeticGeometry §9.10.
- **Normal crossing pairs and branch schemes (§1.1).** Prove the relative non-strict notion, its étale-local characterisation, and the schemes `D̃_m` of ordered branches with their free `S_m`-action. The strict-crossings chart is already available as a supplier.
- **Weight filtration and Poincaré residues (§1.3).** These need `D̃_m` from §1.1. The chart-level complex and the basis `dx_i/x_i` are ready to carry the local computation.
- **Independence of the compactification (§1.4).** The affine pullback is done. What remains is the extension over codimension two and the valuative-criterion argument on proper `X`.
- **Log Calabi–Yau pairs and discrepancies (Layer 2).** Nothing has started. This layer needs Layer 1's `Ω^n(log D) = ω_X(D)` at the scheme level.
