<!--tauceti-status:v1 {"roadmap":"TensorMoritaAndCentres","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"inverse of V ↦ - ⊗_A V and the module-functor/bimodule equivalence (§0.2); coequalizer and preservation hypotheses from finite abelian rigidity (§0.1)","state":"partial"},{"id":"Layer 1","remaining":"linear, abelian and rigid structure on Fun_C(M,M), unit simple iff M indecomposable, and the double-dual comparison of §1.2","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"nonsemisimple right adjoint R, R(X) ⊗_A R(Y) ≅ R(X ⊗ Y), C ≃ RightMod(A), FP dimensions, and all of §§3.2–3.3","state":"partial"}],"readme_sha":"6778a453aba99ea5b4a84e95797b859f2876e50d81e10ca6ca2a2c4bec27c457","roadmap":"TensorMoritaAndCentres","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: TensorMoritaAndCentres

This file documents the status of the TensorMoritaAndCentres roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well along. Relative tensor products of bimodules have their universal property, and bimodules act on right modules by module functors that compose as the relative tensor product predicts. Only the reverse direction of the module-functor/bimodule equivalence is missing. Layers 1 and 3 have their first pieces: the monoidal category of module endofunctors, and the commutative algebra `R(𝟙)` in the centre. Layer 2 has not begun, and none of the roadmap's main theorems (double centralizer, Morita composition, the braided-centre criterion) is proved.

### Named results

- **The universal property of the relative tensor product** — for an `R`-`S`-bimodule `P` and an `S`-`T`-bimodule `Q`, bimodule maps out of `P ⊗_S Q` are exactly the `S`-balanced maps out of `P ⊗ Q` that respect the outer actions, naturally in all three bimodules ([`Bimod.tensorBimodHomEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Bimod.html#Bimod.tensorBimodHomEquiv)).
- **Composition of relative tensoring** — tensoring a right `A`-module with `V` and then with `W` is tensoring with `V ⊗_B W`, `(M ⊗_A V) ⊗_B W ≅ M ⊗_A (V ⊗_B W)`, as module functors ([`Bimod.rightModTensorCompIso`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/RelativeTensor.html#Bimod.rightModTensorCompIso)).
- **Commutativity of the canonical central algebra** — for any right adjoint `R` of the forgetful functor from the Drinfeld centre, `R(𝟙)` is a commutative algebra in the centre ([`Center.rightAdjointCommMon`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/AdjunctionAlgebra.html#CategoryTheory.Center.rightAdjointCommMon)). It is stated for a given adjunction; the finite nonsemisimple `R` is not constructed.

### Notable definitions and infrastructure

- **Relative tensoring as a module functor** — an `A`-`B`-bimodule `V` gives `M ↦ M ⊗_A V` from right `A`-modules to right `B`-modules, a functor of left `C`-module categories ([`Bimod.rightModTensorLeftLinear`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/RelativeTensor.html#Bimod.rightModTensorLeftLinear)), and functorial in `V`. It rests on the earlier identification of right modules with bimodules over the trivial monoid ([`Bimod.rightModEquivalence`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Mod/OneSided.html#Bimod.rightModEquivalence)).
- **Module endofunctors as a monoidal category** — module endofunctors and equivariant transformations form a monoidal category, with composition as the tensor product ([`ModuleFunctor.monoidalCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Action/ModuleFunctor.html#TauCeti.ModuleFunctor.monoidalCategory)). This is the underlying monoidal category of the dual `C*_M`.
- **Right modules over the image of the unit** — a lax monoidal functor `F` lifts to right modules over `F(𝟙)` ([`Functor.toRightModOfUnit`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Functor/RightMod.html#CategoryTheory.Functor.toRightModOfUnit)). It gives the right `A`-action on `R(X)` in §3.1.

### Roadmap coverage

**Layer 0** is partial. §0.1 has the mixed-algebra balanced universal property, the right-module comparison and linear, finite-dimensional bimodule hom spaces. It still assumes, rather than derives from finite abelian rigidity, that the coequalizers exist and that tensoring preserves them. §0.2 has the bimodule-to-functor direction, with composition and the regular bimodule handled. It lacks the inverse (evaluation on the free module and presentations) and the equivalence on objects and transformations. **Layer 1** is partial. The monoidal category of module endofunctors exists, but it has no linear, abelian or rigid structure yet, no unit-simplicity criterion, and nothing of the double-dual comparison of §1.2. **Layer 2** is untouched. The tree index has no relative product `M ⊠_C N` and no Morita witness for tensor categories. Its Morita theorems are for preadditive categories, not this setting. It does split an action of a product of monoidal categories into two commuting one-sided actions, which bimodule categories will need. **Layer 3** is partial only in the thinnest sense. `R(𝟙)` is a commutative algebra and `R(X)` carries its right action, but the nonsemisimple `R`, the tensor equivalence `C ≃ RightMod(A)`, the FP-dimension count and all of §§3.2–3.3 are absent. The fusion-case induction functor ([`Center.induction`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Monoidal/Center/Induction/Basic.html#CategoryTheory.Center.induction)) remains only the semisimple specialization.

## The frontier

- **Module functors versus bimodules (§0.2)** — build the inverse of `V ↦ - ⊗_A V` by evaluating at the free module, and prove the equivalence on objects and natural transformations for right-exact module functors. This needs reconstruction and exactness from FiniteTensorAndExactModuleCategories.
- **Finite-setting hypotheses (§0.1)** — derive the existence and preservation of the defining coequalizers from the finite abelian rigid setting, so the relative tensor product needs no extra assumptions there.
- **The dual tensor category (§1.1)** — add linear and abelian structure and rigidity, with duals from adjoint module functors, to the existing monoidal category of module endofunctors. Then prove that its unit is simple exactly when `M` is indecomposable.
- **The finite central algebra (§3.1)** — construct the right adjoint `R` in the nonsemisimple case through finite ends or algebra models. Then prove `R(X) ⊗_A R(Y) ≅ R(X ⊗ Y)` and `C ≃ RightMod_{Z(C)}(A)`.
- **Relative products of module categories (§2.1)** — `M ⊠_C N` with its balanced universal property, via algebra models and the finite Deligne product from FiniteTensorAndExactModuleCategories. It needs Layer 0 finished.
