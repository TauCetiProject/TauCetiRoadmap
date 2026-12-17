<!--tauceti-status:v1 {"roadmap":"GenericQuantumGroupTensorCategories","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"specialisation U_q ≅ k⊗_A U_A over any field and the tensor equivalence with the type-1 FiniteHopfModuleCat subcategory","state":"untouched"},{"id":"Layer 1","remaining":"transport of the locally finite quasi-R operator, braiding, pivot and ribbon twist to the generic model","state":"untouched"},{"id":"Layer 2","remaining":"coalgebra/Hopf structure on the coefficient span, O_q and its Peter-Weyl decomposition, comodule equivalence and r-form","state":"partial"}],"readme_sha":"0d45acfdbe6cb297a82a36a092328e9f876586c2e3a576c9a474f55fb460f4d7","roadmap":"GenericQuantumGroupTensorCategories","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: GenericQuantumGroupTensorCategories

This file documents the status of the GenericQuantumGroupTensorCategories roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the general matrix-coefficient layer under §2.1 exists so far. It works for an arbitrary bialgebra or Hopf algebra and its modules, and proves the multiplication, unit, factorization and antipode identities that will define `O_q`. Nothing specific to the generic quantum group exists yet: no type-1 model comparison, no transported R-operator, no `O_q` and no comodule equivalence.

### Named results

- **Coefficient multiplication**: in the convolution dual, the product of two matrix coefficients is the coefficient of the tensor product module, `c_{φ,m} c_{ψ,n} = c_{φ⊗ψ,m⊗n}`. This is the identity that makes the coefficient space a subalgebra ([`matrixCoefficient_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/Module/MatrixCoefficient.html#TauCeti.ConvolutionDual.matrixCoefficient_mul), with closure of the span in [`matrixCoefficientSubmodule_mul_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/Module/MatrixCoefficient.html#TauCeti.ConvolutionDual.matrixCoefficientSubmodule_mul_le)).
- **The coefficient factorization**: over a finite basis `bᵢ` of `M`, `c_{φ,m}(xy) = Σᵢ c_{φ,bᵢ}(x) c_{bᵢ*,m}(y)`. This is the evaluation-level form of the comultiplication that §2.1 prescribes ([`matrixCoefficient_apply_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/Module/MatrixCoefficient.html#TauCeti.ConvolutionDual.matrixCoefficient_apply_mul)).
- **Antipode on coefficients**: precomposing a coefficient with the antipode gives a coefficient of the contragredient module, so the coefficient space is stable under the transposed antipode ([`matrixCoefficient_dual`](https://taucetiproject.org/docs/TauCeti/Algebra/HopfAlgebra/Module/MatrixCoefficient.html#TauCeti.ConvolutionDual.matrixCoefficient_dual)).

### Notable definitions and infrastructure

- The [matrix coefficient](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/Module/MatrixCoefficient.html#TauCeti.ConvolutionDual.matrixCoefficient) `a ↦ φ(a·m)` and the [span of all coefficients](https://taucetiproject.org/docs/TauCeti/Algebra/Bialgebra/Module/MatrixCoefficient.html#TauCeti.ConvolutionDual.matrixCoefficientSubmodule) of a module, inside the full convolution dual. This is the ambient space in which the README asks for `O_q` to be built, without a restricted dual of `U_q`. The span is natural in module maps. It gains nothing from submodules (over a field), quotients or isomorphic copies, and it is additive over products.
- The supplier algebra is already present: the [quantized enveloping algebra](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/Basic.html#TauCeti.QuantizedEnvelopingAlgebra) of a symmetrizable Cartan datum, with its Hopf structure and Lusztig's integral form. The [base-change isomorphism](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantizedEnvelopingAlgebra/IntegralForm/BaseChange.html#TauCeti.QuantizedEnvelopingAlgebra.integralFormBaseChangeEquiv) for that integral form is proved over the fraction field of `ℤ[v,v⁻¹]` only, not at a specialised parameter.

### Roadmap coverage

Layer 2 is partial. The parts of §2.1 that do not depend on `U_q` are proved for any bialgebra: coefficient multiplication, the unit coefficient, the factorization formula and antipode closure. Still missing from §2.1 are a coalgebra or Hopf structure on the coefficient span, `O_q` itself and its decomposition `⊕_{λ∈X⁺} V(λ)*⊗V(λ)`. All of §2.2 is also missing: the comodule equivalence, the `r`-form and the coquasitriangular identities. Layers 0 and 1 are untouched. The index has no specialisation comparison `U_q ≅ k⊗_A U_A` over an arbitrary field, no tensor equivalence with a type-1 subcategory of `FiniteHopfModuleCat`, and no transported quasi-R, pivotal or ribbon operators.

## The frontier

- **The coefficient coalgebra (§2.1)**: build the comultiplication and counit on the coefficient span from the proved factorization formula. Independence of the basis and presentation can go through the injective map `U*⊗U*→(U⊗U)*`. The result should then be packaged, with the antipode closure already proved, as a Hopf algebra in its own right. This needs no quantum-group input.
- **The generic specialisation comparison (§0.1)**: prove `U_q ≅ k⊗_A U_A` for `q` of infinite order over any field, through the localized ring `ℤ[v,v⁻¹,(vⁿ−1)⁻¹]`. The integral form and its base change to `ℚ(v)` exist, but only over the fraction field. For the half algebra, a [localized Serre presentation specialises](https://taucetiproject.org/docs/TauCeti/QuantumGroups/HalfAlgebra/Serre/Localized.html#TauCeti.SerreCoefficientRing.halfSerreBaseChangeEquiv) to every generic field parameter. No such comparison exists yet for the full algebra.
- **The type-1 module category of `U_q(D)`**: a tensor equivalence with the finite-dimensional type-1 subcategory of `FiniteHopfModuleCat`, compatible with both duals. `O_q` and every later target depend on this carrier, which comes from QuantumGroupsAtRootsOfUnity and which the index does not hold.
- **The locally finite R-operator (§1.1)**: transport `Θ`, `D` and `c = τDΘ` from QuantumGroupsAtRootsOfUnity to the generic module model. It is blocked on that supplier's quasi-R construction and on Layer 0.
- **The comodule equivalence (§2.2)**: blocked on `O_q` and on its decomposition into matrix coalgebras, which requires the split-density argument and generic semisimplicity from the suppliers.
