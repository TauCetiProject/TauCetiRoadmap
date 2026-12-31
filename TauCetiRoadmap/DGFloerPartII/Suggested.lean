module

public import Mathlib
public import TauCeti.AlgebraicTopology.EilenbergMacLane.Basic
public import TauCeti.AlgebraicTopology.Singular.LocalHomology.FundamentalClass
public import TauCeti.Geometry.Diffeomorphism.Topology
public import TauCeti.Geometry.Manifold.Instances.ComplexProjectiveSpace.Basic
public import TauCeti.Geometry.Manifold.Instances.QuaternionicProjectiveSpace
public import TauCeti.Geometry.Manifold.Instances.Stiefel
public import TauCeti.Geometry.Manifold.IsManifold.RestrictScalars
public import TauCeti.Geometry.Manifold.SmoothEmbedding.NormalSpace.Topology
public import TauCeti.Geometry.Symplectic.Capacity.HoferZehnder
public import TauCeti.Geometry.Symplectic.Cotangent.Bundle.Codisc
public import TauCeti.Geometry.Symplectic.Cotangent.Bundle.Liouville
public import TauCeti.Geometry.Symplectic.Hamiltonian.AlmostExistence
public import TauCeti.Topology.Homotopy.HomotopyGroup.Map

/-!
# DG Floer theory, Part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`.

Stated here:

* the product criterion of README 1.0: the product of a compactly generated space with a
  locally compact Hausdorff space is compactly generated;
* Theorem B in its general form, Theorem 5.14 of the source (README 3.2), on the carriers of the
  base roadmap's Theorem A: `TauCeti.CotangentBundle.symplecticForm`,
  `TauCeti.SmoothTwoForm.HasContractibleAlmostExistence`, and Mathlib's singular homology for the
  map `H_n(U; ℤ) → H_n(Q; ℤ)`;
* the finiteness `c°_HZ(D*Q) < ∞` of Theorem I (README 4.2, 4.5), for every smooth Riemannian
  metric, on `TauCeti.SmoothTwoForm.contractibleHZCapacity` and
  `TauCeti.CotangentBundle.codiscBundle`: for the closed connected oriented manifolds that admit a
  fibered family of 2-spheres, a map `p : S → Q` locally trivial through Mathlib
  `Trivialization`s, with closed oriented total space and fibre, and a map `S → C(S², Q)` over `Q`
  whose fibre class, Tau Ceti's `HomologicalOrientation.mapFundamentalClass` in the based mapping
  space `{f | f(s₀) = q₀}`, is nonzero; for the closed manifolds homeomorphic to the unit-sphere
  bundle of a real vector bundle of rank `n + 1` with a continuous fibre metric (Mathlib
  `VectorBundle` and `IsContinuousRiemannianBundle`), over a `2n`-connected base for even `n ≥ 2`
  and, with two independent vertical fields, over an `(n+1)`-connected base for `n ≡ 3 (mod 4)`;
  for the spheres `Sⁿ`, `n ≥ 2`; for the closed connected oriented manifolds that are
  `ℓ`-covered by diffeomorphisms, on Tau Ceti's `C^∞` topology
  `Diffeomorph.weakWhitneyTopology`, under the homotopy hypothesis of Propositions 6.29 and 6.33;
  for the compact connected Lie groups that are not aspherical; and for the complex and
  quaternionic projective spaces `TauCeti.ComplexProjectiveSpace` and
  `TauCeti.QuaternionicProjectiveSpace`, the quotients of unit spheres by the unit complex numbers
  and the unit quaternions;
* Theorem G, Theorem 7.1 of the source (README 4.6), on the carriers of Theorem B, with the
  embedded sphere and the transverse submanifold given by Tau Ceti's `TauCeti.SmoothEmbedding`,
  transversality by their tangent ranges `Manifold.IsImmersion.tangentRange`, and the
  triviality of the normal bundle by a linear Mathlib `Bundle.Trivialization` over the whole
  submanifold of Tau Ceti's intrinsic normal bundle `Manifold.IsImmersion.NormalSpace`.

Not statable at the pins, and stated in the README only:

* Theorem H and the abundance conclusions of Propositions 6.13, 6.15, 6.29, 6.31, 6.33, 6.34,
  6.36, 6.38 and 6.39 (README 4.1–4.5): abundance with 2-spheres needs classes of
  `H_*(Map(S², Q))` living over the fundamental class, that is the shriek map
  `H_*(Map(S², Q)) → H_(*−n)(Ω²Q)` of the evaluation fibration, which neither library has.
* Theorem I for products with an abundant factor (README 4.1, 4.5): its hypothesis is abundance
  itself. The homogeneous spaces of Proposition 6.36 (README 4.4) need the smooth structure of
  `G/H` for a closed subgroup `H`, absent at the pins.
-/

@[expose] public section

namespace TauCetiRoadmap.DGFloerPartII

open TauCeti AlgebraicTopology Bundle CategoryTheory
open scoped Manifold Topology ContDiff Quaternion

universe u

/-! ## Layer 1: compactly generated spaces -/

/-- The product of a compactly generated space with a locally compact Hausdorff space is
compactly generated, so it is the convenient product (README 1.0; Strickland, *The category of
CGWH spaces*, Proposition 2.6). The Hausdorff hypothesis is needed: with `X` a point the
statement says that the locally compact factor is itself compactly generated, which Mathlib
proves for Hausdorff spaces. -/
theorem compactlyGeneratedSpace_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactlyGeneratedSpace X] [LocallyCompactSpace Y] [T2Space Y] :
    CompactlyGeneratedSpace (X × Y) :=
  sorry

/-! ## Layer 3: multiple realization and Theorem B -/

/-- **Theorem B of the source, in its general form Theorem 5.14** (README 3.2). Let `Q` be a
closed connected `n`-manifold such that either `π₂(Q) ≠ 0` or some `π_ℓ(Q)`, `ℓ ≥ 3`, is not a
torsion group. Let `F : T*Q → ℝ` be smooth with compact sublevel sets and `c` a regular value of
`F`, so that the hypersurface `F⁻¹(c)` bounds the relatively compact domain `U = {F < c}`, and
assume that the projection `U → Q` induces a nonzero map `H_n(U; ℤ) → H_n(Q; ℤ)` on singular
homology. Then `F⁻¹(c)` has the contractible almost existence property for the canonical
symplectic form. The source's orientability of `Q` follows from the hypothesis on `U`, since
`H_n(Q; ℤ) = 0` for a closed connected nonorientable `Q`. The proof realizes a multiple of a
class of `H_n(U; ℤ)` by a closed oriented manifold (Thom) and applies the base roadmap's
Theorem 5.10. -/
theorem hasContractibleAlmostExistence_of_map_singularHomology_ne_zero {E Q : Type}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace Q]
    [T2Space Q] [ChartedSpace E Q] [IsManifold 𝓘(ℝ, E) ∞ Q] [CompactSpace Q] [ConnectedSpace Q]
    (q : Q) (hQ : Nontrivial (π_ 2 Q q) ∨ ∃ ℓ : ℕ, ¬ IsMulTorsion (π_ (ℓ + 3) Q q))
    (F : CotangentBundle 𝓘(ℝ, E) Q → ℝ)
    (hF : ContMDiff (𝓘(ℝ, E).prod 𝓘(ℝ, E →L[ℝ] ℝ)) 𝓘(ℝ) ∞ F)
    (hFc : ∀ b : ℝ, IsCompact (F ⁻¹' Set.Iic b)) {c : ℝ}
    (hc : IsRegularValue (𝓘(ℝ, E).prod 𝓘(ℝ, E →L[ℝ] ℝ)) 𝓘(ℝ) F c)
    (hU : ((singularHomologyFunctor (ModuleCat.{0} ℤ) (Module.finrank ℝ E)).obj
        (ModuleCat.of ℤ (ULift.{0} ℤ))).map (TopCat.ofHom
          ((⟨Bundle.TotalSpace.proj, FiberBundle.continuous_proj _ _⟩ :
            C(CotangentBundle 𝓘(ℝ, E) Q, Q)).restrict {z | F z < c})) ≠ 0) :
    (CotangentBundle.symplecticForm 𝓘(ℝ, E) Q).HasContractibleAlmostExistence Set.univ F c :=
  sorry

/-! ## Layer 4: manifolds abundant with 2-spheres -/

/-- **Theorem I for fibered families of 2-spheres** (README 4.2 and 4.5; Definition 6.14 and
Proposition 6.15 with Theorem H). Let `Q` be a closed connected oriented manifold and `p : S → Q`
a fibre bundle, locally trivial with fibre `F`, whose total space `S` and fibre `F` are closed
oriented manifolds, `F` of positive dimension. Let `σ : S → Map(S², Q)` be continuous and lie
over `Q`, `σ(x)(s₀) = p(x)`, and let its fibre class be nonzero: over a point `q₀`, read through a
trivialization `e₀` at `q₀`, `σ` restricts to a map `j` from `F` into the based mapping space
`{f | f(s₀) = q₀}`, the double loop space `Ω²Q`, with `j_*[F] ≠ 0`. Then for every smooth
Riemannian metric the unit codisc bundle `D*Q` has finite `π₁`-sensitive Hofer–Zehnder capacity.
The source asks for a smooth fibration and leaves the orientability of `S` implicit; its
Corollary 2.13, through which Proposition 6.15 runs, needs it and uses only local triviality.
The orientation `oF` and the trivialization `e₀` are arbitrary, so for a disconnected fibre the
hypothesis is weaker than that of Definition 6.14, whose fibre carries the orientation induced by
`oS` and `oQ`: the proof first passes to a component of the fibre with nonzero class, on the
finite covering of `Q` by the components of the fibres, and descends the finiteness of the
capacity from that covering (the source's Remark 6.2). -/
theorem contractibleHZCapacity_codiscBundle_lt_top_of_fiberedFamily {E Q ES S EF F : Type}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace Q]
    [T2Space Q] [ChartedSpace E Q] [IsManifold 𝓘(ℝ, E) ∞ Q] [CompactSpace Q] [ConnectedSpace Q]
    [RiemannianBundle (fun x : Q ↦ TangentSpace 𝓘(ℝ, E) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, E) ∞ E (fun x : Q ↦ TangentSpace 𝓘(ℝ, E) x)]
    (oQ : HomologicalOrientation Q E (Module.finrank ℝ E))
    [NormedAddCommGroup ES] [NormedSpace ℝ ES] [FiniteDimensional ℝ ES] [TopologicalSpace S]
    [T2Space S] [ChartedSpace ES S] (oS : HomologicalOrientation S ES (Module.finrank ℝ ES))
    [NormedAddCommGroup EF] [NormedSpace ℝ EF] [FiniteDimensional ℝ EF] [TopologicalSpace F]
    [T2Space F] [ChartedSpace EF F] [CompactSpace F]
    (oF : HomologicalOrientation F EF (Module.finrank ℝ EF)) (hF : 0 < Module.finrank ℝ EF)
    (p : S → Q) (hp : ∀ q, ∃ e : Trivialization F p, q ∈ e.baseSet)
    (s₀ : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)
    (σ : C(S, C(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1, Q))) (hσ : ∀ x, σ x s₀ = p x)
    (q₀ : Q) (e₀ : Trivialization F p) (he₀ : q₀ ∈ e₀.baseSet)
    (j : C(F, {f : C(Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1, Q) // f s₀ = q₀}))
    (hj : ∀ v, (j v).1 = σ (e₀.toOpenPartialHomeomorph.symm (q₀, v)))
    (hσj : oF.mapFundamentalClass rfl j ≠ 0) :
    (CotangentBundle.symplecticForm 𝓘(ℝ, E) Q).contractibleHZCapacity
      (CotangentBundle.codiscBundle 𝓘(ℝ, E) Q) < ⊤ :=
  sorry

/-- **Theorem I for sphere bundles over highly connected bases, even fibres** (README 4.2 and 4.5;
Proposition 6.23 with Proposition 6.15 and Theorem H). Let `V → B` be a real vector bundle of rank
`n + 1`, `n ≥ 2` even, with a continuous fibre metric, over a `2n`-connected space `B`, and let `Q`
be a closed manifold homeomorphic to its unit-sphere bundle `S(V)`, the form of an `Sⁿ`-bundle
with structure group `O(n+1)` (Remark 6.25). Then for every smooth Riemannian metric on `Q` the
unit codisc bundle `D*Q` has finite `π₁`-sensitive Hofer–Zehnder capacity. -/
theorem contractibleHZCapacity_codiscBundle_lt_top_of_sphereBundle_even {E Q B : Type} {n : ℕ}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace Q]
    [T2Space Q] [ChartedSpace E Q] [IsManifold 𝓘(ℝ, E) ∞ Q] [CompactSpace Q]
    [RiemannianBundle (fun x : Q ↦ TangentSpace 𝓘(ℝ, E) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, E) ∞ E (fun x : Q ↦ TangentSpace 𝓘(ℝ, E) x)]
    [TopologicalSpace B] {V : B → Type} [∀ b, NormedAddCommGroup (V b)]
    [∀ b, InnerProductSpace ℝ (V b)]
    [TopologicalSpace (TotalSpace (EuclideanSpace ℝ (Fin (n + 1))) V)]
    [FiberBundle (EuclideanSpace ℝ (Fin (n + 1))) V]
    [VectorBundle ℝ (EuclideanSpace ℝ (Fin (n + 1))) V]
    [IsContinuousRiemannianBundle (EuclideanSpace ℝ (Fin (n + 1))) V]
    (h : Q ≃ₜ {v : TotalSpace (EuclideanSpace ℝ (Fin (n + 1))) V // ‖v.2‖ = 1})
    (hn : Even n) (h2 : 2 ≤ n)
    (hB : PathConnectedSpace B ∧
      ∀ (b : B) (i : ℕ), i + 1 ≤ 2 * n → Subsingleton (π_ (i + 1) B b)) :
    (CotangentBundle.symplecticForm 𝓘(ℝ, E) Q).contractibleHZCapacity
      (CotangentBundle.codiscBundle 𝓘(ℝ, E) Q) < ⊤ :=
  sorry

/-- **Theorem I for sphere bundles over highly connected bases, fibres `S^(4k−1)`** (README 4.2
and 4.5; Proposition 6.23 with Proposition 6.15 and Theorem H). Let `V → B` be a real vector
bundle of rank `n + 1`, `n ≡ 3 (mod 4)`, with a continuous fibre metric, over an `(n+1)`-connected
space `B`, with two vertical vector fields on its unit-sphere bundle `S(V)` that are everywhere
linearly independent: continuous families `u(x), w(x) ∈ V_b` orthogonal to `x ∈ S(V_b)`, the
tangent space at `x` to the sphere fibre. Let `Q` be a closed manifold homeomorphic to `S(V)`.
Then for every smooth Riemannian metric on `Q` the unit codisc bundle `D*Q` has finite
`π₁`-sensitive Hofer–Zehnder capacity. -/
theorem contractibleHZCapacity_codiscBundle_lt_top_of_sphereBundle_odd {E Q B : Type} {n : ℕ}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace Q]
    [T2Space Q] [ChartedSpace E Q] [IsManifold 𝓘(ℝ, E) ∞ Q] [CompactSpace Q]
    [RiemannianBundle (fun x : Q ↦ TangentSpace 𝓘(ℝ, E) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, E) ∞ E (fun x : Q ↦ TangentSpace 𝓘(ℝ, E) x)]
    [TopologicalSpace B] {V : B → Type} [∀ b, NormedAddCommGroup (V b)]
    [∀ b, InnerProductSpace ℝ (V b)]
    [TopologicalSpace (TotalSpace (EuclideanSpace ℝ (Fin (n + 1))) V)]
    [FiberBundle (EuclideanSpace ℝ (Fin (n + 1))) V]
    [VectorBundle ℝ (EuclideanSpace ℝ (Fin (n + 1))) V]
    [IsContinuousRiemannianBundle (EuclideanSpace ℝ (Fin (n + 1))) V]
    (h : Q ≃ₜ {v : TotalSpace (EuclideanSpace ℝ (Fin (n + 1))) V // ‖v.2‖ = 1})
    (hn : n % 4 = 3)
    (hB : PathConnectedSpace B ∧
      ∀ (b : B) (i : ℕ), i + 1 ≤ n + 1 → Subsingleton (π_ (i + 1) B b))
    (u w : ∀ x : {v : TotalSpace (EuclideanSpace ℝ (Fin (n + 1))) V // ‖v.2‖ = 1}, V x.1.proj)
    (hu : Continuous fun x ↦ TotalSpace.mk' (EuclideanSpace ℝ (Fin (n + 1))) x.1.proj (u x))
    (hw : Continuous fun x ↦ TotalSpace.mk' (EuclideanSpace ℝ (Fin (n + 1))) x.1.proj (w x))
    (huw : ∀ x, inner ℝ x.1.2 (u x) = 0 ∧ inner ℝ x.1.2 (w x) = 0 ∧
      LinearIndependent ℝ ![u x, w x]) :
    (CotangentBundle.symplecticForm 𝓘(ℝ, E) Q).contractibleHZCapacity
      (CotangentBundle.codiscBundle 𝓘(ℝ, E) Q) < ⊤ :=
  sorry

/-- **Theorem I for spheres** (README 4.5; Examples 6.16 and 6.20 and Proposition 6.34 with
Theorem H). For every smooth Riemannian metric on the unit sphere `Sⁿ ⊂ ℝⁿ⁺¹`, `n ≥ 2`, the unit
codisc bundle `D*Sⁿ` has finite `π₁`-sensitive Hofer–Zehnder capacity. The circle is excluded:
`S¹` is a torus and `c°_HZ(D*S¹) = ∞`. -/
theorem contractibleHZCapacity_codiscBundle_sphere_lt_top (n : ℕ) (hn : 2 ≤ n)
    [RiemannianBundle (fun x : Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 ↦
      TangentSpace (𝓡 n) x)]
    [IsContMDiffRiemannianBundle (𝓡 n) ∞ (EuclideanSpace ℝ (Fin n))
      (fun x : Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 ↦ TangentSpace (𝓡 n) x)] :
    (CotangentBundle.symplecticForm (𝓡 n)
        (Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1)).contractibleHZCapacity
      (CotangentBundle.codiscBundle (𝓡 n)
        (Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1)) < ⊤ :=
  sorry

/-- **Theorem I for compact Lie groups** (README 4.5; Proposition 6.31 with Theorem H). For a
compact connected Lie group `G` that is not aspherical, equivalently not a torus (the base
roadmap's torus criterion), and every smooth Riemannian metric on `G`, invariant or not, the unit
codisc bundle `D*G` has finite `π₁`-sensitive Hofer–Zehnder capacity. -/
theorem contractibleHZCapacity_codiscBundle_lieGroup_lt_top {E G : Type} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace G] [ChartedSpace E G] [Group G]
    [LieGroup 𝓘(ℝ, E) ∞ G] [CompactSpace G] [ConnectedSpace G]
    [RiemannianBundle (fun x : G ↦ TangentSpace 𝓘(ℝ, E) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, E) ∞ E (fun x : G ↦ TangentSpace 𝓘(ℝ, E) x)]
    (hG : ¬ IsAspherical G 1) :
    (CotangentBundle.symplecticForm 𝓘(ℝ, E) G).contractibleHZCapacity
      (CotangentBundle.codiscBundle 𝓘(ℝ, E) G) < ⊤ :=
  sorry

open scoped TauCeti.DiffeomorphWeakWhitney in
/-- **Theorem I for manifolds covered by diffeomorphisms** (README 4.5; Propositions 6.29 and
6.33 with Theorem H). Let `M` be a closed connected oriented `n`-manifold with base point `x₀`, and
`ℓ > 0` such that `M` is `ℓ`-covered by diffeomorphisms: some class `A` of `H_n(Diff(M); ℤ)`, for
the `C^∞` topology on `Diff(M)`, has `ev_* A = ℓ • [M]` under evaluation at `x₀`. Assume that
`π₂(M) ≠ 0`, or that the first nontrivial `π_k(M)`, `k ≥ 2`, has an element not annihilated by
`ℓ`; for `ℓ = 1` this says exactly that `M` is not aspherical. Then for every smooth Riemannian
metric the unit codisc bundle `D*M` has finite `π₁`-sensitive Hofer–Zehnder capacity. -/
theorem contractibleHZCapacity_codiscBundle_lt_top_of_covered {E M : Type}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace M]
    [T2Space M] [ChartedSpace E M] [IsManifold 𝓘(ℝ, E) ∞ M] [CompactSpace M] [ConnectedSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, E) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, E) ∞ E (fun x : M ↦ TangentSpace 𝓘(ℝ, E) x)]
    (o : HomologicalOrientation M E (Module.finrank ℝ E)) (x₀ : M) {ℓ : ℕ} (hℓ : 0 < ℓ)
    (hcov : ∃ A, (((singularHomologyFunctor (ModuleCat.{0} ℤ) (Module.finrank ℝ E)).obj
        (ModuleCat.of ℤ (ULift.{0} ℤ))).map (TopCat.ofHom
          ⟨fun f : M ≃ₘ^∞⟮𝓘(ℝ, E), 𝓘(ℝ, E)⟯ M ↦ f x₀,
            Diffeomorph.continuous_eval_const x₀⟩)).hom A =
        (ℓ : ℤ) • o.mapFundamentalClass rfl (ContinuousMap.id M))
    (hM : Nontrivial (π_ 2 M x₀) ∨ ∃ k : ℕ, (∀ j < k, Subsingleton (π_ (j + 2) M x₀)) ∧
      ∃ x : π_ (k + 2) M x₀, x ^ ℓ ≠ 1) :
    (CotangentBundle.symplecticForm 𝓘(ℝ, E) M).contractibleHZCapacity
      (CotangentBundle.codiscBundle 𝓘(ℝ, E) M) < ⊤ :=
  sorry

/-- Complex projective space `CPᵈ` as a real smooth manifold: Tau Ceti's complex manifold
structure on `TauCeti.ComplexProjectiveSpace d`, the quotient of the unit sphere of `ℂᵈ⁺¹` by the
unit complex numbers, modelled on `𝓘(ℂ, Fin d → ℂ)` by the homogeneous-coordinate charts, with its
scalars restricted to `ℝ`. -/
instance instIsManifoldRealComplexProjectiveSpace (d : ℕ) :
    IsManifold 𝓘(ℝ, Fin d → ℂ) ∞ (ComplexProjectiveSpace d) :=
  IsManifold.restrictScalars ℝ
    (inferInstance : IsManifold 𝓘(ℂ, Fin d → ℂ) ∞ (ComplexProjectiveSpace d))

/-- **Theorem I for complex projective spaces** (README 4.5; Proposition 6.38 with Theorem H).
For every smooth Riemannian metric on `CPᵈ`, the unit codisc bundle `D*CPᵈ` has finite
`π₁`-sensitive Hofer–Zehnder capacity. For `d = 0` the space is a point, whose codisc bundle has
capacity `0`. -/
theorem contractibleHZCapacity_codiscBundle_complexProjectiveSpace_lt_top (d : ℕ)
    [RiemannianBundle (fun x : ComplexProjectiveSpace d ↦ TangentSpace 𝓘(ℝ, Fin d → ℂ) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, Fin d → ℂ) ∞ (Fin d → ℂ)
      (fun x : ComplexProjectiveSpace d ↦ TangentSpace 𝓘(ℝ, Fin d → ℂ) x)] :
    (CotangentBundle.symplecticForm 𝓘(ℝ, Fin d → ℂ)
        (ComplexProjectiveSpace d)).contractibleHZCapacity
      (CotangentBundle.codiscBundle 𝓘(ℝ, Fin d → ℂ) (ComplexProjectiveSpace d)) < ⊤ :=
  sorry

/-- **Theorem I for quaternionic projective spaces** (README 4.5; the quaternionic half of
Proposition 6.39 with Theorem H). For every smooth Riemannian metric on `HPᵈ`, the unit codisc
bundle `D*HPᵈ` has finite `π₁`-sensitive Hofer–Zehnder capacity. For `d = 0` the space is a
point, whose codisc bundle has capacity `0`. -/
theorem contractibleHZCapacity_codiscBundle_quaternionicProjectiveSpace_lt_top (d : ℕ)
    [RiemannianBundle (fun x : QuaternionicProjectiveSpace d ↦ TangentSpace 𝓘(ℝ, Fin d → ℍ) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, Fin d → ℍ) ∞ (Fin d → ℍ)
      (fun x : QuaternionicProjectiveSpace d ↦ TangentSpace 𝓘(ℝ, Fin d → ℍ) x)] :
    (CotangentBundle.symplecticForm 𝓘(ℝ, Fin d → ℍ)
        (QuaternionicProjectiveSpace d)).contractibleHZCapacity
      (CotangentBundle.codiscBundle 𝓘(ℝ, Fin d → ℍ) (QuaternionicProjectiveSpace d)) < ⊤ :=
  sorry

/-! ## Layer 4: knotted hypersurfaces -/

/-- **Theorem G of the source, Theorem 7.1** (README 4.6). Let `Q` be a closed orientable
`n`-manifold, `n = dim E`, containing an embedded sphere `X = s(Sᵏ)`, `k ≥ 2`, and a closed
orientable `(n − k)`-submanifold `Y = y(Y)` that meets `X` in the single point `s a = y b`,
transversely: the tangent spaces of `X` and `Y` there span the tangent space of `Q`. Assume that
`Y` is `ℓ`-connected, with `ℓ = 2k − 2` for even `k` and `ℓ = k − 1` for odd `k`, and that its
normal bundle is trivial. Let `S` be a closed oriented `(n − k)`-manifold and `φ : S → T*Q` a
continuous map into `π⁻¹(Y)`, with `π ∘ φ = y ∘ g` and `g : S → Y` of degree `d ≠ 0`. Then every
regular level `F⁻¹(c)` of a smooth `F : T*Q → ℝ` with compact sublevel sets whose domain
`U = {F < c}` contains `φ(S)` has the contractible almost existence property for the canonical
symplectic form. The proof produces a class `α` with `i_(Q*)α = 0` and `j_(Y!)α` not torsion from
the Pontryagin–Thom collapse onto the trivial normal disc bundle of `Y` (Proposition 7.5,
Lemmas 7.6 and 7.7) and applies the base roadmap's cotangent criterion. -/
theorem hasContractibleAlmostExistence_of_knottedSphere {E Q F' Y S : Type}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [TopologicalSpace Q] [T2Space Q] [ChartedSpace E Q] [IsManifold 𝓘(ℝ, E) ∞ Q] [CompactSpace Q]
    (oQ : HomologicalOrientation Q E (Module.finrank ℝ E)) (k : ℕ) (hk : 2 ≤ k)
    (s : SmoothEmbedding (𝓡 k) 𝓘(ℝ, E) ∞
      (Metric.sphere (0 : EuclideanSpace ℝ (Fin (k + 1))) 1) Q)
    [NormedAddCommGroup F'] [NormedSpace ℝ F'] [FiniteDimensional ℝ F']
    [TopologicalSpace Y] [T2Space Y] [ChartedSpace F' Y] [IsManifold 𝓘(ℝ, F') ∞ Y]
    [CompactSpace Y] (hdim : Module.finrank ℝ F' + k = Module.finrank ℝ E)
    (oY : HomologicalOrientation Y F' (Module.finrank ℝ F'))
    (y : SmoothEmbedding 𝓘(ℝ, F') 𝓘(ℝ, E) ∞ Y Q)
    (a : Metric.sphere (0 : EuclideanSpace ℝ (Fin (k + 1))) 1) (b : Y)
    (hab : Set.range s ∩ Set.range y = {y b}) (has : s a = y b)
    (htr : (s.isImmersion.tangentRange a (WithTop.coe_ne_zero.2 ENat.top_ne_zero) : Submodule ℝ E) ⊔
      (y.isImmersion.tangentRange b (WithTop.coe_ne_zero.2 ENat.top_ne_zero) : Submodule ℝ E) = ⊤)
    (hY : PathConnectedSpace Y ∧
      ∀ i : ℕ, i + 1 ≤ (if Even k then 2 * k - 2 else k - 1) → Subsingleton (π_ (i + 1) Y b))
    (htriv : ∃ e : Trivialization (EuclideanSpace ℝ (Fin k))
          (TotalSpace.proj : TotalSpace (EuclideanSpace ℝ (Fin k))
            (fun x ↦ y.isImmersion.NormalSpace x (WithTop.coe_ne_zero.2 ENat.top_ne_zero)) → Y),
        e.IsLinear ℝ ∧ e.baseSet = Set.univ)
    [TopologicalSpace S] [T2Space S] [ChartedSpace F' S] [IsManifold 𝓘(ℝ, F') ∞ S]
    [CompactSpace S] (oS : HomologicalOrientation S F' (Module.finrank ℝ F'))
    (φ : C(S, CotangentBundle 𝓘(ℝ, E) Q)) (g : C(S, Y)) (hφ : ∀ x, (φ x).proj = y (g x))
    {d : ℤ} (hd : d ≠ 0)
    (hdeg : (((singularHomologyFunctor (ModuleCat.{0} ℤ) (Module.finrank ℝ F')).obj
        (ModuleCat.of ℤ (ULift.{0} ℤ))).map (TopCat.ofHom g)).hom
          (oS.mapFundamentalClass rfl (ContinuousMap.id S)) =
        d • oY.mapFundamentalClass rfl (ContinuousMap.id Y))
    (F : CotangentBundle 𝓘(ℝ, E) Q → ℝ)
    (hF : ContMDiff (𝓘(ℝ, E).prod 𝓘(ℝ, E →L[ℝ] ℝ)) 𝓘(ℝ) ∞ F)
    (hFc : ∀ r : ℝ, IsCompact (F ⁻¹' Set.Iic r)) {c : ℝ}
    (hc : IsRegularValue (𝓘(ℝ, E).prod 𝓘(ℝ, E →L[ℝ] ℝ)) 𝓘(ℝ) F c)
    (hφU : ∀ x, F (φ x) < c) :
    (CotangentBundle.symplecticForm 𝓘(ℝ, E) Q).HasContractibleAlmostExistence Set.univ F c :=
  sorry

end TauCetiRoadmap.DGFloerPartII
