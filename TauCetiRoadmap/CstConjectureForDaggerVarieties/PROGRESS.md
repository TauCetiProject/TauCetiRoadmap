# Progress log: CstConjectureForDaggerVarieties

An append-only record of what landed on the CstConjectureForDaggerVarieties roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"2b4fecef4daece1a0b7b6b02e23829dcb81d832b","prs":[46497],"roadmap":"CstConjectureForDaggerVarieties","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
## CstConjectureForDaggerVarieties: 2026-11-27 to 2026-12-05 (`2b4fece` to `1b93b9e`)

The first work for this roadmap is linear algebra for the tensor product of two de Rham lattices, which the roadmap needs in Layer 0 to tensor filtered modules (M,L)⊗(M′,L′) (TauCeti#46497). For a free full lattice L and any submodule L′, the natural map from L⊗L′ into the tensor product of the ambient spaces is [injective](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorProduct/Lattice.html#Submodule.tensorProductMap_injective), and [the resulting isomorphism](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorProduct/Lattice.html#Submodule.tensorProductEquiv) identifies the abstract tensor product with the span of the pure tensors l⊗l′. Over a fraction field, or more generally [over a localization](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorProduct/Lattice.html#Submodule.isFullLattice_map₂_tensorProductMk_of_isLocalization), that span of two full lattices is again a full lattice, and it is [free without any PID hypothesis](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/TensorProduct/Lattice.html#Submodule.free_map₂_tensorProductMk). In the intended use, B_dR⁺ is the ring and B_dR its fraction field. The filtered (φ,N)-modules themselves, their bundles on the Fargues–Fontaine curve and every later layer have not been started.
