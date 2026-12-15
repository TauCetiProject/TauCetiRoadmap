# Roadmap: FLRW cosmology, ΛCDM and the horizon bridge (`CosmologyFLRW`)

**Summary.** This roadmap brings FLRW cosmology into Tau Ceti in three
stages: (0) the `Time` and `SpeedOfLight` foundations, as subset ports of
the Physlib files carrying exactly the API surface the FLRW development
uses; (1) the FLRW metric data (`SpatialGeometry`, `FLRW`, `CosmicFluid`),
the first- and second-order Friedmann equations, the `FriedmannSolution`
predicate, the Hubble and deceleration parameters, and the tangent-line /
Big-Bang bounds; (2) the exact solutions (power-law, radiation,
Einstein–de Sitter, Milne, Einstein static), the matter content
(continuity equation, density scalings), the density parameters, the
ΛCDM consequences, and the de Sitter solution; (3) the horizon bridge:
de Sitter horizon area and entropy, the entropy and cube cosmological
constants with their Friedmann bridges, and the horizon counting —
consumed downstream by `TightBindingAlphaModel` (§2.2,
`cosmologicalConstantBits`). Layers 0–2 are faithful ports of Physlib
(Joseph Tooby-Smith and co-authors, Apache 2.0); Layer 3 ports the
`nrs3-de-sitter` bridge, whose proofs carry no `sorry`.

**Placement.** Everything lives under
`TauCeti/Geometry/Manifold/Lorentzian/`, following the Lorentzian
precedent (`Lorentzian/Unruh.lean`): `Time/{Basic,InnerProductSpace,
Derivatives}.lean`, `SpeedOfLight.lean`, and
`FLRW/{Basic,Solutions,MatterContent,DensityParameters,FriedmannSolution,
DeSitter,DeSitterHorizon,CubeHorizon,HorizonCount}.lean`. Namespaces are
the source namespaces (`Time`, `SpeedOfLight`, `Cosmology.FLRW`); the
horizon files keep their `nrs3-de-sitter` declaration names.

**Scope note on novelty.** Layers 0–2 make no new physics claims: they
are ports whose statements and proofs follow the cited Physlib files,
with original authors credited on every ported file. Layer 3 ports the
`nrs3-de-sitter` horizon bridge. The only new definition in the
downstream chain, `cosmologicalConstantBits`, belongs to
`TightBindingAlphaModel` (§2.2), which re-anchors to this roadmap.

## Conventions

- **Time.** `Time` is an instant with a fixed but arbitrary unit and
  orientation and no distinguished origin: a structure with one field
  `val : ℝ`, an affine space over `ℝ` (`VAdd`/`VSub`, `AddTorsor`), a
  metric space and a one-manifold, with the order `t₁ ≤ t₂ ↔
  t₁.val ≤ t₂.val` (`Time.le_def`) and the canonical equivalence
  `toRealCLE : Time ≃L[ℝ] ℝ`.
- **Time derivatives.** `Time.deriv (f : Time → M) : Time → M`,
  `∂ₜ f t = fderiv ℝ f t 1`, with scoped notation `∂ₜ`, the bridges
  `hasDerivAt_comp_toRealCLE_symm` /
  `deriv_comp_toRealCLE_of_hasDerivAt` /
  `hasDerivAt_mk_of_differentiableAt` / `deriv_eq_of_hasDerivAt`, and
  `Time.deriv_div`.
- **Speed of light.** `SpeedOfLight` is a structure with `val : ℝ` and
  `pos : 0 < val`, with `Coe SpeedOfLight ℝ`, the simp positivity
  lemmas `val_pos` / `val_nonneg` / `val_ne_zero`, and the `One`
  instance (units with `c = 1`). The `WithDim` sections of the source
  file are not ported.
- **Spatial geometry.** `SpatialGeometry` is `Spherical (k : ℝ)`,
  `Flat`, or `Saddle (k : ℝ)`, with profile `S s r` (`k * sin (r/k)`,
  `r`, `k * sinh (r/k)`) and curvature parameter (`1/k²`, `0`,
  `-1/k²`).
- **`FLRW`.** `FLRW` is the open interval `I` of cosmic time, the scale
  factor `a : Time → ℝ` (positive and twice differentiable on `I`),
  and the `geometry : SpatialGeometry`. `CosmicFluid` is `ρ p : Time →
  ℝ`; `CosmicFluid.empty` is the zero fluid;
  `addCosmologicalConstant` folds `Λ` in as a fluid with `ρ_Λ = Λ c² /
  (8 π G)` and `p_Λ = -ρ_Λ c²`.
- **Friedmann equations.** `FirstOrderFriedmann a ρ k Λ G c t` is
  `(a'/a)² = (8πG/3) ρ - k c²/a² + Λ c²/3`;
  `SecondOrderFriedmann a ρ p Λ G c t` is `a''/a = -(4πG/3)(ρ + 3p/c²)
  + Λ c²/3`. `FLRW.FriedmannSolution U F Λ G c` is the `Prop` that both
  hold on `U.I` with the model's curvature. `hubbleConstant a t = ∂ₜ a
  t / a t`; `decelerationParameter a t = -(∂ₜ∂ₜ a t * a t)/(∂ₜ a t)²`.
- **De Sitter.** `deSitterScaleFactor a₀ σ Λ c : Time → ℝ` is the
  exponential scale factor; `Cosmology.FLRW.deSitter` is the model on
  `I = univ` with flat geometry.
- **Horizon bridge.** `deSitterHorizonRadius Λ = √(3/Λ)`,
  `deSitterHorizonArea Λ = 4π r² = 12π/Λ`,
  `deSitterEntropy Λ ℓ = area/(4ℓ²)`,
  `entropyCosmologicalConstant S ℓ = 3π/(ℓ² S)`, and the cube versions
  `cubeEntropy`, `cubeCosmologicalConstant`, `cubeVacuumEnergyDensity`,
  with their first/second-order Friedmann bridges.

## Layer 0: `Time` and `SpeedOfLight` foundations

### 0.1 `Time`: instants, affine and manifold structure (`Time/Basic.lean`)

Port `Time` (structure, `val_injective`, `Nonempty`, `VAdd`/`VSub`/
`AddTorsor`, `MetricSpace`, `ChartedSpace`, `IsManifold`, chart
lemmas). Imports Mathlib only.
*Source:* `leanprover-community/physlib`,
`Physlib/SpaceAndTime/Time/Basic.lean` (Tooby-Smith).

### 0.2 `Time`: order and the equivalence with `ℝ` (`Time/InnerProductSpace.lean`)

Port the order (`le_def`, `lt_iff`), the `toRealCLE : Time ≃L[ℝ] ℝ`
equivalence and its API, and `val_differentiable`. Imports Mathlib
plus §0.1.
*Source:* `leanprover-community/physlib`,
`Physlib/SpaceAndTime/Time/InnerProductSpace.lean`.

### 0.3 `Time`: derivatives (`Time/Derivatives.lean`)

Port `Time.deriv` with the scoped `∂ₜ` notation and the real-curve
core: the `toRealCLE` bridges of §A.2 (including
`hasDerivAt_mk_of_differentiableAt` and `deriv_eq_of_hasDerivAt`), the
linearity/constant lemmas of §§B–C used by Layers 1–2, and
`Time.deriv_div`. The manifold (§A.3), torsor (§A.4), component (§E)
and `Space`-trajectory (§F) sections are not ported.
*Source:* `leanprover-community/physlib`,
`Physlib/SpaceAndTime/Time/Derivatives.lean` (Kashcheev, Pong,
Tooby-Smith), §§A.1–A.2, B–D excerpts.
*Check:* `∂ₜ (fun s => ∂ₜ U.a s)` elaborates for `U : FLRW`.

### 0.4 `SpeedOfLight` (`SpeedOfLight.lean`)

Port the structure, the `Coe` to `ℝ`, `val_pos` / `val_nonneg` /
`val_ne_zero`, and the `One` instance. The `WithDim` dimension and
value sections (§§D–F.2) are not ported.
*Source:* `leanprover-community/physlib`,
`Physlib/Relativity/SpeedOfLight.lean` (Rai, Tooby-Smith), §§A–C, F.1.

## Layer 1: The FLRW metric data and the Friedmann equations

### 1.1 Spatial geometry (`FLRW/Basic.lean`, part 1)

Port `SpatialGeometry`, the profile `S`, the saddle/sphere limits
(`limit_S_saddle`, `limit_S_sphere`), and `curvature` with its sign
lemmas.
*Source:* `leanprover-community/physlib`,
`Physlib/Cosmology/FLRW/Basic.lean` (Bariuan, Tooby-Smith), part 1.

### 1.2 Models, fluids, and the folded-in Λ (`FLRW/Basic.lean`, part 2)

Port `FLRW`, `CosmicFluid`, `CosmicFluid.empty`,
`cosmologicalConstantDensity`, `cosmologicalConstantPressure`, and
`addCosmologicalConstant`, with `a_ne_zero`, `differentiableAt_a`,
and `differentiableAt_deriv_a`.
*Needs:* §1.1; Layer 0.
*Source:* same file, part 2.

### 1.3 The tangent-line and Big-Bang bounds (`FLRW/Basic.lean`, part 3)

Port `mk_mem_I_of_mem_Icc`, `continuousOn_deriv_scaleFactor_mk`,
`scaleFactor_le_tangent`, `lt_of_mem_I_of_decelerating`, and
`bddBelow_I_of_decelerating`: a decelerating model expanding at `t₀`
has all of `U.I` later than `t₀ - a t₀ / ∂ₜ a t₀`.
*Needs:* §1.2.
*Source:* same file, part 3.

### 1.4 The equations and the Hubble identities (`FLRW/Basic.lean`, part 4)

Port `FirstOrderFriedmann`, `SecondOrderFriedmann`,
`hubbleConstant`, `decelerationParameter`, `deriv_hubbleConstant`,
`decelerationParameter_eq_one_plus_hubbleConstant`,
`deriv_hubbleConstant_eq_neg_sq_mul`,
`deriv_hubbleConstant_neg_iff`, and
`exists_deriv_hubbleConstant_neg_iff`.
*Needs:* §1.2; §0.3 (`Time.deriv_div`).
*Source:* same file, part 4.

### 1.5 `FriedmannSolution` (`FLRW/Basic.lean`, part 5)

Port the `FLRW.FriedmannSolution U F Λ G c : Prop` structure (both
equations on `U.I` with the model's curvature).
*Needs:* §1.4.
*Source:* same file, part 5.

## Layer 2: Exact solutions, matter content, and ΛCDM

### 2.1 Exact solutions (`FLRW/Solutions.lean`)

Port the power-law family with its Friedmann proofs, the radiation,
Einstein–de Sitter and Milne scale factors with theirs, and the
Einstein static density relation.
*Needs:* Layer 1.
*Source:* `leanprover-community/physlib`,
`Physlib/Cosmology/FLRW/Solutions.lean`.

### 2.2 Matter content (`FLRW/MatterContent.lean`)

Port `ContinuityEquation`, its equivalence with the Friedmann pair
(`continuityEquation_of_friedmann`,
`secondOrderFriedmann_of_continuityEquation`,
`FriedmannSolution.continuityEquation`), the barotropic density
scalings (`density_scaling` and the dust / radiation / vacuum
instances), and the Λ-fluid equation forms.
*Needs:* Layer 1.
*Source:* `leanprover-community/physlib`,
`Physlib/Cosmology/FLRW/MatterContent.lean`.

### 2.3 Density parameters (`FLRW/DensityParameters.lean`)

Port the density parameters consumed by §2.4.
*Needs:* Layer 1.
*Source:* `leanprover-community/physlib`,
`Physlib/Cosmology/FLRW/DensityParameters.lean`.

### 2.4 ΛCDM consequences (`FLRW/FriedmannSolution.lean`)

Port `friedmannSolution_iff_addCosmologicalConstant`,
`deriv_deriv_scaleFactor_pos_iff` (with and without `Λ`),
`decelerationParameter_eq_sum`, `decelerationParameter_lambdaCDM`,
`deriv_scaleFactor_ne_zero` / `deriv_scaleFactor_pos`,
`deriv_deriv_scaleFactor_nonpos`, `lt_of_mem_I`, and `bddBelow_I`.
*Needs:* §§2.2–2.3.
*Source:* `leanprover-community/physlib`,
`Physlib/Cosmology/FLRW/FriedmannSolution.lean`.
*Check:* `decelerationParameter_lambdaCDM` is the ΛCDM deceleration
split (matter + radiation + Λ).

### 2.5 The de Sitter solution (`FLRW/DeSitter.lean`)

Port `deSitterScaleFactor` with its derivative lemmas,
`sq_deSitterRate`, both Friedmann proofs, the Hubble and deceleration
readings, the `deSitter` model with `friedmannSolution_deSitter`, and
`not_bddBelow_deSitter_I`.
*Needs:* Layer 1.
*Source:* `leanprover-community/physlib`,
`Physlib/Cosmology/FLRW/DeSitter.lean`.

## Layer 3: The horizon bridge (downstream interface)

### 3.1 De Sitter horizon (`FLRW/DeSitterHorizon.lean`)

Port `deSitterHorizonRadius`, `deSitterHorizonArea` with
`deSitterHorizonArea_eq` (`= 12π/Λ`), `deSitterEntropy`,
`entropyCosmologicalConstant` with its positivity, inversion, and
antitonicity lemmas, and the first/second-order Friedmann bridges
`entropyCosmologicalConstant_firstOrderFriedmann` /
`_secondOrderFriedmann` over the ported §2.5 solution.
*Needs:* §2.5.
*Source:* `nrs3-de-sitter/NRS3DeSitter/DeSitterHorizon.lean` (BACQM,
no `sorry`).
*Check:* at entropy `S = N log 2` the constant reads `3π/(ℓ² N log
2)`, the form `TightBindingAlphaModel` §2.2 consumes.

### 3.2 Cube horizon (`FLRW/CubeHorizon.lean`)

Port `cubeTransverseArea`, `cubeEntropy`, `cubeCosmologicalConstant`
with its Friedmann bridges, positivity, antitonicity and area limit,
and `cubeVacuumEnergyDensity`.
*Needs:* §3.1.
*Source:* `nrs3-de-sitter/NRS3DeSitter/CubeHorizon.lean` (BACQM, no
`sorry`).

### 3.3 Horizon counting (`FLRW/HorizonCount.lean`)

Port the crossing count (`numCross`, centre value, lower bound), the
quantum defect (`quantumDefect`, blind at `d = 2, 3`, positive from
`d = 4`), and the entropy–defect relation.
*Needs:* §§3.1–3.2.
*Source:* `nrs3-de-sitter/NRS3DeSitter/HorizonCount.lean` (BACQM, no
`sorry`).
