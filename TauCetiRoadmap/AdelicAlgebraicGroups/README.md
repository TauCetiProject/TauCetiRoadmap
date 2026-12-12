# Roadmap: adelic algebraic groups and arithmetic quotients

**Summary.** An algebraic group `G` over a number field `F` has points in every completion of `F`.
The adele ring `𝔸_F` gathers these completions into one locally compact ring, so `G(𝔸_F)` records
the real geometry of `G` and its congruence conditions at once. The rational points `G(F)` form a
discrete subgroup, and automorphic forms live on the quotient `G(F)\G(𝔸_F)`. This roadmap builds
these adelic groups, their Haar and Tamagawa measures, and their arithmetic quotients. An affine
algebraic group is given by a finite-type commutative Hopf algebra, and its points carry the
evaluation topology. Connectedness, reductivity and simple connectedness are hypotheses where
stated, not assumptions on every affine group.

Three theorems of reduction theory are at the centre. The first is finiteness of class numbers:
for every linear algebraic group `G` over `F` and every compact open subgroup `U` of the finite
adelic points `G(𝔸_{F,f})`, the double coset space `G(F)\G(𝔸_{F,f})/U` is finite. For `GL₁` and
the integral units `U = Ô^×`, this is the ideal class group of `F`. The second concerns volume.
Write `G(𝔸_F)^1` for the subgroup of adelic points on which every `F`-rational character of `G` has
idele norm one. For every connected `G`, the quotient `G(F)\G(𝔸_F)^1` has finite positive
volume. The full quotient `G(F)\G(𝔸_F)` of a connected `G` has finite volume
exactly when `G` has no nontrivial `F`-rational character; for `GL₁` over `ℚ` the split factor
`ℝ_{>0}` makes that volume infinite. The third is a compactness criterion. For connected reductive
`G`, the quotient `G(F)\G(𝔸_F)^1` is compact exactly when `G(F)` contains no nontrivial unipotent
element, that is, when the derived group of `G` is anisotropic over `F`. Thus `F^×\𝔸_F^1` is
compact, while `SL₂(F)\SL₂(𝔸_F)` is not.

Approximation comes next. A connected semisimple simply connected group `G` has weak
approximation: `G(F)` is dense in the product of its points over any finite set of places. Let `S`
be a finite set of places containing the archimedean ones, such that every `F`-simple factor of `G`
has noncompact points over `S`. Then `G` has strong approximation: `G(F)` is dense in the adelic
points away from `S`. When `S` consists of the archimedean places, `G(F)\G(𝔸_{F,f})/U` is a single
point for every compact open `U`. The noncompactness hypothesis cannot be dropped, as the
norm-one group of a definite quaternion algebra over `ℚ` shows.

An element of `G(F)` is neat when the eigenvalues of its image under a faithful algebraic
representation generate a torsion-free subgroup of `ℂ^×`. A compact open `U` is a neat level when
every `G(F) ∩ xUx⁻¹` consists of neat elements. Every compact open subgroup contains a neat level
that is normal of finite index. If `U` is a neat level and `U′ ⊂ U` is compact open, the map
`X_{U′} → X_U` between the level quotients `X_U = G(F)\G(𝔸_F)/K_∞U` is a finite covering of
degree `[U : U′]`. Here `K_∞` is a closed archimedean subgroup satisfying two explicit conditions,
which hold for connected reductive `G` when `K_∞` contains the positive split centre `A_G(ℝ)^0`
and is compact modulo it. For `GL₂` over `ℚ` and `K_∞ = ℝ^× SO(2)`, the level quotient is
homeomorphic to a disjoint union of quotients of the upper half-plane, one for each class `c` in
`ℚ_{>0}\𝔸_f^×/det U`. The copy indexed by `c` is the quotient by `GL₂(ℚ)^+ ∩ gUg⁻¹`, for a chosen
`g` of determinant `c`.

The roadmap builds on Mathlib's restricted products and on Tau Ceti's groups of points of Hopf
algebras. The Global number fields roadmap provides the adeles and the idele norm. The
ReductiveGroups roadmap and its second part provide parabolics, relative roots and local
integration. AnalyticNumberTheoryPartII provides the restricted product of Haar measures and
Weil's quotient measures. Downstream, automorphic forms on reductive groups use the measures and
the reduction theory. Locally symmetric spaces and Shimura varieties use the neat levels, the
covering maps and the Hecke correspondences.

Layer 0 builds the convergent products of local Haar measures from which every adelic measure
comes. Layer 1 identifies the finite adelic points with a restricted product of local groups
through an integral model. Layer 2 treats characters, quotient measures and Tamagawa measures.
Layer 3 is reduction theory and Layer 4 approximation and levels. Layer 5 works out `GL₁`, `GL₂`
over `ℚ` and definite quaternion groups.

## How to read the build

`README.md` is normative; `Suggested.lean` states headline milestones against the pinned
Mathlib and Tau Ceti, with the auxiliary definitions needed to state them. It is not exhaustive.
Each target's *Lean:* line identifies its statement or auxiliary definitions there; *Lean:* none
means that the target is specified in this README. Checks are mathematical examples in prose.
The RG2.0 analytic chart suppliers precede RG2.4 local integration,
which is an input to §1.5 and §2.2. The AA layers are built in order, with the
number-field level definitions of §5.2 preceding §5.5's local factors; their
quotient applications follow Layer 4. Layer 0 is the Borel
structure of a restricted product, the convergent rescaling of the restricted Haar products of
AnalyticNumberTheoryPartII §5.3f, and the Haar measures of the adeles and ideles; everything
measure-theoretic later is an instance of it. AA.1 takes the adelic points of a Hopf algebra
with Tau Ceti's point topology, compares them with a restricted product of local groups through
an integral model, and
establishes the discrete rational diagonal, Weil restriction, the concrete groups, unimodularity
and compact open levels, with the stabilizers of lattices. AA.2 separates the positive split
centre from the norm-one subgroup
through the character lattice, applies the right-Haar quotient integration of
AnalyticNumberTheoryPartII §5.3k to rational and central quotients, and fixes the Tamagawa normalization through gauge forms and convergence
factors, and extends them to top forms on varieties, groups with a unipotent radical and
homogeneous spaces. AA.3 is reduction theory: rational parabolics and Iwasawa integration, real
Siegel coordinates for a fixed maximal compact, the primitive `GL_n` and closed-orbit reductions,
their adelic consequences (finite class sets, finite volume, compactness), heights, cusps and
subgroup orbit maps, with the Tamagawa numbers of `G_m` and of groups with a unipotent radical.
AA.4 is approximation, neatness, level quotients, Hecke maps and the residual quotient, with
Ono's formula for tori, strong approximation for finite sets of places that need not contain
the archimedean ones, and class-set integration on groups compact at infinity. AA.5 works the
conventions out on `GL_1`, `GL_2` over `ℚ` and definite quaternion groups. In *Needs* clauses,
`AA.k.n` and a bare `§k.n` are subsections of this roadmap, a slug
in italics such as *local-haar-character* is the target of that name, and roadmap layers are
cited as in the supplier contracts.

## Conventions

- **Groups and points.** `F` is a number field and `𝒪_F` its ring of integers. An affine
  algebraic `F`-group `G` is represented by a finite-type commutative Hopf `F`-algebra `H`.
  Coordinate morphisms are contravariant; `G(R)` is the existing convolution group of
  `F`-algebra maps `H → R`. Affine points carry the evaluation topology, Tau Ceti's point
  topology `TauCeti.PointTopology.instTopologicalSpaceWithConv`, and every homogeneous
  or double quotient carries the quotient topology. Finite exceptional sets contain the infinite
  places; integral-model indices refer to their finite part. Smoothness, connectedness,
  reductivity and simple connectedness are hypotheses where stated, not assumptions on every
  affine group.
- **Adeles and normalizations.** `𝔸_F`, `𝔸_{F,f}`, `F_∞` and `𝔸_F^S` are the full adeles, the
  finite adeles, the product of the infinite completions and the adeles away from `S`. Absolute
  values satisfy the product formula; at complex places the ordinary modulus is squared.
  Additive measures are normalized by `vol(𝒪_v) = 1`, `dx` at real places and `2 dx dy` at
  complex places. Ordinary multiplicative idele Haar measure has `vol(𝒪_v^×) = 1`; the form
  measure `|dx/x|` instead gives that subgroup volume `1 − q_v⁻¹`.
- **Modular characters and parabolic coordinates.** Mathlib's modular character `Δ` is fixed by
  `(right multiplication by g)_* μ_left = Δ(g) μ_left`. For mutually inversion-normalized Haar
  measures, `dμ_left = Δ⁻¹ dμ_right`. Integration on `H\G` uses right Haar measures on `H` and
  `G`, with `Δ_G` restricted to `H` equal to `Δ_H`. For a parabolic `P = N ⋊ M` put
  `δ_P(m) = |det(Ad(m) | Lie N)|_𝔸`; then `Δ_P(nm) = δ_P(m)`, left Haar measure in `(n, m)`
  coordinates is `δ_P(m)⁻¹ dn dm` and right Haar measure is `dn dm`. These conventions also govern
  the inversion bridge to Mathlib's right-coset unfolding.
- **Characters and the split centre.** For connected reductive `G`, `X*_F(G)` is the
  rational-character lattice and `a_G = Hom_ℤ(X*_F(G), ℝ)`. `A_G` is the largest `ℚ`-split central
  torus of `Res_{F/ℚ} G`, and `A_G(ℝ)^0` its positive real part. Its dimension is the
  rational-character rank; it need not be the whole archimedean centre. `G(𝔸)^1 = ker H_G`.
  Identifying `G(𝔸)^1` with `G(𝔸)/A_G(ℝ)^0` transports the quotient measure; it does not
  identify `G(𝔸)^1` with `G(F_∞)^1 × G(𝔸_f)`.
- **Gauge forms.** A gauge form is a nonzero invariant top-degree form,
  obtained from the top exterior power of the identity cotangent space. Basis-dependent scalar
  Jacobians at individual places are retained until the global discriminant identity is applied.
- **Siegel sets and neatness.** For real Siegel sets the maximal compact `K` is fixed throughout a
  comparison. Cartan compatibility is part of subgroup containment. Neatness is defined through a
  faithful algebraic representation, a closed immersion, at one fixed embedding `F → ℂ`; it is
  independent of that embedding. It differs from applying neatness after restriction of scalars
  to `ℚ`. A neat level means that every rational intersection `G(F) ∩ xUx⁻¹` is neat.
- **Standing analytic inputs.** The targets below include their intermediate mathematical
  bridges, and these bridges are mathematical prerequisites of the corresponding statements, not
  implicit consequences of the rank-one examples. Gauge measures require nonarchimedean analytic
  charts and change of variables, finite-field order estimates, and the positivity and induction
  of the Artin leading coefficient (AnalyticNumberTheoryPartI §2.18a). Approximation
  requires the `p`-adic analytic closed-subgroup theorem, Borel density, local torsor vanishing
  and the simply connected Hasse principle. Arithmetic closures over general number fields need
  native-field Lie algebras and exclusion of graphs linking distinct completions;
  `ℚ_p`-Zariski density alone is insufficient. Reduction requires general-dimensional
  Hermite–Minkowski reduction, finite overlap, closed-orbit weight bounds and a
  geometry-of-numbers count for rational coordinates; discreteness and compactness alone do not
  give a polynomial counting estimate. Parabolic integration must include Levi and unipotent
  factors and disconnected reductive cases where stated. Cholesky bounds, separation of deep
  parabolic ends and reductive subgroup pullback are separate bridges.
- **Locators.** Throughout the layers, a source locator attaches to the precise target beside
  it. The bibliography fixes the editions; arXiv page numbers and journal page numbers are
  distinguished. Derivations from a source's special case are identified as such. Local notation
  in a target supplements these standing conventions.

The unvalued relative-root core is the `AlgebraicRelativeRoots` layer of the
ReductiveGroupsPartII README (RG2.1), refining ReductiveGroups layer 7.
The characters, roots and relative weight spaces of AA.3.1 use that core's characters and
counit-derivation weight spaces. The relative root data of AA.3.1 identify their finite
support with the same root subtype by the identity on characters. AA adds positive systems,
`a_P`, logarithms and reduction interfaces; RG2 adds valuations and buildings.
AA's local modulus (the product over positive relative roots) agrees with RG2's: the two
products are formed on the identical torus, positive-root set, absolute value and point,
with the same weight multiplicities.

**Checks.** The two local moduli agree on the shared carrier; the empty positive set gives
one, and a single weight of multiplicity two contributes the square.

## Layer 0: restricted products of Haar measures

For the measure targets let `ι` be countable, `G_i` second countable locally compact Hausdorff
groups with their Borel sigma algebras, and `B_i` open subgroups compact at almost every index.
Measures `μ_i` are left Haar unless a target explicitly allows general measures. Purely topological finite-splitting results
allow arbitrary index sets. Use the restricted-product carrier and topology already in Mathlib,
and build its Borel structure from countably many open principal pieces. The restricted product
of Haar measures, glued from probability measures on the compact tails, is
AnalyticNumberTheoryPartII §5.3f. The convergent rescaling construction
handles the non-unit local volumes needed for Tamagawa measure.

### 0.1 Borel structure and local normalization

- **The restricted product of countably many second countable groups is second countable.** Let
  `ι` be countable, let each `G i` be a second countable topological group and each `B i` an open
  subgroup of `G i`. Prove that `Πʳ i, [G i, B i]` is second countable, and consequently that its
  Borel σ-algebra is generated by the boxes `Π i, C i` with `C i` open in `G i` and `C i = B i`
  for all but finitely many `i`. Both statements are this roadmap's deduction from the two
  Mathlib inputs below; [Sutherland], §23.3, p. 6, uses such boxes to define the adelic measure.
  *Needs:* Mathlib
  `RestrictedProduct.topologicalSpace_eq_iSup`, `RestrictedProduct.isOpenEmbedding_inclusion_principal`.
  *Lean:* none; specified in the README only.
- **Borel structure on a restricted product.** For the data of AA.0, give
  `Πʳ i, [G i, B i]` the Borel σ-algebra, making it a `BorelSpace`, and write
  `box C = {x | ∀ i, x i ∈ C i}` for a family of subsets `C i ⊆ G i`. Prove that each coordinate
  map `x ↦ x i` is measurable; that for Borel `C i` with `C i = B i` for all but finitely many
  `i`, the box `{x | ∀ i, x i ∈ C i}` is measurable; that the inclusion of each principal piece
  `Πʳ i, [G i, B i]_[𝓟 S]` is measurable; and that for countable `ι` the Borel σ-algebra is
  generated by the boxes with open factors. With it the
  restricted product is a Borel space in which every open subgroup `U_S`, every such box and
  every inclusion of a principal piece is measurable ([Sutherland], §23.3, p. 6). *Needs:* AA.0.1;
  Mathlib `RestrictedProduct.topologicalSpace_eq_iSup`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The set `{x | ∀ i, x i ∈ B i}` is measurable.
  - For `ι = ℕ`, `G i = ℤ/4` and `B i = 2ℤ/4`, the singleton `{0}` is neither open nor a box with
    cofinitely trivial factors, but it is measurable: it is the decreasing intersection over `n`
    of the boxes with factor `{0}` at the indices below `n` and `B i` elsewhere.
  - A σ-algebra generated by the open subgroups `U_S` and their cosets alone would not contain
    that singleton; a definition built from them fails this test.
  - `box univ = univ`, a box with one empty factor is empty, and the integral box equals
    the empty level.
- **Normalized local Haar measures and their character.** (*local-haar-character*)
  For any field `E` with `IsNonarchimedeanLocalField E`, let `q = Nat.card 𝓀[E]` and let
  `v_E : E^× → ℤ` be the additive reading of `TauCeti.normalizedValuation E`, with
  `v_E(ϖ) = 1`. Prove uniqueness of regular additive Haar measure `μ_E` with
  `μ_E(𝒪[E]) = 1`, and
  `MeasureTheory.distribHaarChar E a = q^{−v_E(a)}` for `a ∈ E^×`. Consequently
  `map (a * ·) μ_E = q^{v_E(a)} • μ_E`. For the pinned norm on `v.adicCompletion K`,
  this character is `‖a‖₊`, since that norm uses `q = Ideal.absNorm v.asIdeal`
  ([Platonov–Rapinchuk–Rapinchuk], §3.5, pp. 186–187; [Sutherland], §23.3, p. 6). At a finite
  place of a number field `μ_E` is the normalized measure `dx_v` of AnalyticNumberTheoryPartII
  §5.3f.
  *Needs:* Tau Ceti `IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion`,
  `TauCeti.normalizedValuation`; Mathlib `MeasureTheory.distribHaarChar`,
  `MeasureTheory.distribHaarChar_mul`, `MeasureTheory.Subgroup.index_mul_measure`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - A uniformizer has character `q⁻¹`; its multiplication map pushes `μ_E` to `q • μ_E`.
  - Every valuation-ring unit has character `1` and preserves additive Haar measure.
  - For `E = 𝔽_q((t))` the character of `t` is `q⁻¹`, in positive characteristic too.
  - At a prime of residue degree `f` in a number field, a uniformizer has character
    `p^{−f}`, rather than `p⁻¹` when `f > 1`.

- **Linear Haar change of variables on module spaces.** (*linear-haar-change-of-variables*)
  Let `E` be as above, `V` a finite-dimensional `E`-vector space with its module topology,
  `μ` a regular additive Haar measure on `V`, and `T : V ≃ₗ[E] V`. Prove
  `map T μ = |det T|_E⁻¹ • μ`, where `|·|_E = TauCeti.normalizedAbsoluteValue E`.
  Transport the coordinate-space formula through a basis and prove independence of that
  basis and of the Haar normalization. The coordinate formula is supplied by
  ReductiveGroupsPartII, RG2.0, *smooth-group-analytic-charts* in characteristic zero and
  *equal-characteristic-smooth-group-analytic-charts* in positive characteristic; this target is
  its basis-independent module-space adapter ([Platonov–Rapinchuk–Rapinchuk], §3.5,
  pp. 186–187, modulus of an automorphism; apply the coordinate formula to `T⁻¹`).
  *Needs:* those RG2.0 targets; Mathlib `Module.Basis`, `LinearMap.det`, `IsModuleTopology`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - On `E²`, `diag(ϖ,1)` has image factor `q⁻¹` and pushforward factor `q`.
  - A change of integral basis in `GL_d(𝒪[E])` preserves the normalized lattice measure.
  - For `dim V = 0`, the empty determinant is `1` and the map preserves the Haar measure.

### 0.2 Compatible measures on principal pieces

- **Restricted product of Haar measures.** (*restricted-haar-product*) For left Haar measures
  `μ i` on `G i` with `μ i (B i) = 1` for all but finitely many `i`, write `∏ʳ μ i` for the
  restricted product of Haar measures on `Πʳ i, [G i, B i]` of AnalyticNumberTheoryPartII §5.3f,
  in its multiplicative form; its level subgroups are `U_S = Π_{i∈S} G i × Π_{i∉S} B i` for
  finite `S` containing the indices with `μ i (B i) ≠ 1` or `B i` not compact. Prove that if
  every `μ i` is also right invariant then so is `∏ʳ μ i` (an owned deduction from the box
  formula and uniqueness of §5.3f).
  *Needs:* AnalyticNumberTheoryPartII §5.3f; AA.0.1.
  *Lean:* none here; AnalyticNumberTheoryPartII states the additive form as
  `TauCetiRoadmap.AnalyticNumberTheoryPartII.exists_unique_restrictedAddHaar`.

### 0.3 Products, transport and changes of normalization

- **Change of local normalizations.** If `μ′_i = c_i μ_i`, where `0 < c_i < ∞` and `c_i = 1`
  outside a finite set, prove that the normalized restricted Haar products satisfy
  `∏ʳ μ′_i = (∏ᶠ c_i) ∏ʳ μ_i` ([Rosengarten], §1, p. 2). An infinitely rescaled family needs the
  separately stated convergent-product construction below; finite rescaling alone gives no such
  theorem. *Needs:* AnalyticNumberTheoryPartII §5.3f.
  *Lean:* none; specified in the README only.

  **Checks.**
  - Unit local scalars preserve the measure.
  - Rescaling one local factor by `2` rescales the adelic measure by `2`.
  - Rescaling two distinct local factors by `2` and `1/2` preserves the measure.

- **Changing the restricting subgroups at finitely many places.** Let `B' i ≤ G i` be open
  subgroups with `B' i = B i` for all but finitely many `i`. Prove that the identity on
  `Π i, G i` restricts to an isomorphism of topological groups
  `Πʳ i, [G i, B i] ≃ₜ* Πʳ i, [G i, B' i]`, under which `∏ʳ μ i` corresponds to `∏ʳ μ i` (the
  normalization condition being cofinite); thus the restricted product and its measure depend
  only on the `B i` up to finitely many indices ([Conrad], Theorem 3.6, p. 6). *Needs:* AnalyticNumberTheoryPartII §5.3f;
  Mathlib `RestrictedProduct.topologicalSpace_eq_iSup`, `RestrictedProduct.continuous_dom`.
  *Lean:* none; specified in the README only.
- **Fubini for restricted product measures.** Under the finite splitting, prove that `∏ʳ_ι μ i`
  corresponds to `(Measure.pi (fun i : S => μ i)).prod (∏ʳ_{ι∖S} μ i)`, hence that for `f`
  integrable on `Πʳ i, [G i, B i]` for `∏ʳ μ i`,

  `∫ f ∂(∏ʳ μ i) = ∫_{Π_{i∈S} G i} ∫_{Πʳ_{ι∖S}} f(x_S, x^S) dμ^S dμ_S`

  ([Borel], §5.5, p. 21). *Needs:* AA.0.3; AnalyticNumberTheoryPartII §5.3f; Mathlib
  `MeasureTheory.Measure.isMulLeftInvariant_eq_smul`, `MeasureTheory.integral_prod`.
  *Lean:* none; specified in the README only.
- **Integral of a factorizable function.** Let `f i : G i → ℂ` be integrable, with `f i` the
  indicator of `B i` for all but finitely many `i`. Prove that `f(x) = ∏ i, f i (x i)` is a
  well-defined integrable function on `Πʳ i, [G i, B i]` and that
  `∫ f ∂(∏ʳ μ i) = ∏ᶠ i, ∫ f i ∂μ i` (derived from the restricted-product measure of AnalyticNumberTheoryPartII §5.3f, using [Platonov–Rapinchuk–Rapinchuk], Lemma 3.63 and the measure construction following it, pp. 188–189). *Needs:* AA.0.3; AnalyticNumberTheoryPartII §5.3f.
  *Lean:* none; specified in the README only.

  **Checks.**
  - With no factors, the integral of the empty product over the one-point group is `1`.
  - On one copy of `C₂` with counting measure, the constant function `2` has integral `4`.
  - On two copies of `C₂`, constants `2` and `3` have product integral `4 · 6 = 24`.
    These finite measures are sigma-finite and the functions integrable;
    probability normalization would incorrectly give `2` and `6` in the last two cases.

- **Restricted products of unimodular groups are unimodular.** If every `G i` is unimodular
  (`modularCharacter G i = 1`), prove that `Πʳ i, [G i, B i]` is unimodular; more generally the
  modular character of the restricted product is `x ↦ ∏ᶠ i, Δ_{G i}(x i)`, a finite product
  because `x_i` belongs to `B_i` at almost every index and those `B_i` are compact at almost every
  index ([Borel], §5.5, p. 21). *Needs:* AnalyticNumberTheoryPartII §5.3f; Mathlib `MeasureTheory.Measure.modularCharacter`.
  *Lean:* none; specified in the README only.
- **Functoriality of restricted product measures.** Let `φ i : G i ≃ₜ* G' i` be isomorphisms of
  topological groups with `φ i (B i) = B' i` for all but finitely many `i`. Prove that the
  induced isomorphism `Φ = RestrictedProduct.map φ` of restricted products satisfies
  `Φ_*(∏ʳ μ i) = ∏ʳ (φ i)_* μ i`. This is an owned deduction from the box formula and
  uniqueness of AnalyticNumberTheoryPartII §5.3f: inverse images of boxes have coordinate inverse images, so the
  pushforward has the required box masses. [Rosengarten], Lemma 3.5, p. 26, gives the
  specialization induced by a morphism of affine finite-type schemes over a global field.
  *Needs:* AnalyticNumberTheoryPartII §5.3f; Mathlib
  `RestrictedProduct.mapAlong_continuous`, `MeasureTheory.Measure.isMulLeftInvariant_eq_smul`.
  *Lean:* none; specified in the README only.
  **Checks.**
  - The identity family preserves every box mass.
  - On one copy of `C₄` with counting measure, inversion preserves the mass `2` of `{0,2}`.
  - On one copy of the additive real group, `x ↦ 2x` sends Lebesgue measure to half
    Lebesgue measure; the interval `[0,2]` has pushforward mass `1`.

- **Convergent restricted products of local Haar measures.** Let `ι` be countable, each `G_i` a
  second countable locally compact Hausdorff group with a left Haar measure `μ_i`, `B_i ≤ G_i`
  open subgroups, and `S ⊂ ι` finite with `B_i` compact for every `i ∉ S`. Put
  `a_i = μ_i(B_i) ∈ (0, ∞)` for `i ∉ S`, suppose `∑_{i∉S} |a_i − 1| < ∞`, and let
  `C_S = ∏_{i∉S} a_i > 0`. Define the convergent Haar product as `C_S` times the
  normalized restricted Haar product of `μ_i` for `i ∈ S` and `a_i⁻¹ μ_i` for `i ∉ S`. Prove
  that enlarging the finite
  exceptional set leaves the measure unchanged, so the construction is independent of `S`;
  that the convergent product is a nonzero
  Haar measure; and that if `C_i = B_i` off finite
  `T ⊃ S`, its box mass is `(∏_{i∈T} μ_i(C_i)) · ∏_{i∉T} a_i` (derived from the restricted-product measure of AnalyticNumberTheoryPartII §5.3f, using [Platonov–Rapinchuk–Rapinchuk], Lemma 3.63 and the measure construction following it, pp. 188–189;
  Mathlib summable series and logarithms supply the convergence). When `a_i = 1` for all but
  finitely many `i`, the convergent product is the restricted product `∏ʳ μ_i` of
  AnalyticNumberTheoryPartII §5.3f, by finite rescaling. *Needs:* AnalyticNumberTheoryPartII §5.3f; AA.0.3; Mathlib
  summable series and logarithms.
  *Lean:* `RestrictedHaar.exists_unique_convergentHaarProduct`.

  **Checks.**
  - When every tail mass `a_i = 1`, the measure equals the restricted product `∏ʳ μ_i`.
    Its integral box has mass `∏_{i∈S} μ_i(B_i)`, which is one when all exceptional integral
    masses are one. A single `C₄` factor with counting measure, `B = {0,2}` and `S` the
    whole index set has empty tail and integral box mass `2`.
  - For `SL_2` good factors `a_v = 1 − q_v⁻²`, the tail contributes their positive infinite
    product, strictly less than `1` for a nonempty tail. The full integral box mass also
    includes the exceptional integral masses; eventual equality to `1` is unnecessary.
  - Rescaling exactly one normalized factor by `c > 0` multiplies the whole measure by `c`.
  - The normalized family (`μ_i` for `i ∈ S`, `a_i⁻¹ μ_i` for `i ∉ S`) leaves a factor in the
    exceptional set unchanged.
  - A factor whose integral subgroup has mass `1` is unchanged even in the tail.
  - A tail factor of mass `2` becomes `(1/2)μ`, while the global product retains the compensating
    factor `2`.

- **Independence under finite changes of integral subgroups.** With `ι` countable, each `G_i` a
  second countable locally compact Hausdorff group with a left Haar measure `μ_i`,
  `B_i, B′_i ≤ G_i` open subgroups, `S ⊂ ι` finite with `B_i = B′_i` compact for every `i ∉ S`,
  and `∑_{i∉S} |μ_i(B_i) − 1| < ∞`, prove that changing the compact open `B_i` at finitely many
  indices transports the convergent Haar product to the same measure on the canonically
  identified restricted product (derived from the restricted-product measure of AnalyticNumberTheoryPartII §5.3f, using [Platonov–Rapinchuk–Rapinchuk], Lemma 3.63 and the measure construction following it, pp. 188–189). *Needs:* AA.0.3.
  *Lean:* none; specified in the README only.


  **Checks.**
  - On one copy of `C₄`, the identity change preserves counting measure of total mass `4`.
  - Changing its restricting subgroup from `C₄` to `{1}` still transports counting measure
    of mass `4`.
  - On two copies, changing both restricting subgroups from `C₄` to `{1}` preserves mass `16`.
    The exceptional set is the full finite index set in these examples;
    normalizing the changed subgroups would give the wrong masses.

### 0.4 Adeles and ideles

- **Second countability and the adelic Borel structure.** (*adelic-borel-structure*)
  For every number field `K`, prove and register `SecondCountableTopology` for
  `𝔸_{K,f}`, `K_∞`, `𝔸_K`, their native units groups, and `GL_n` over each ring for every
  finite `n`. Give the finite and infinite adeles their Borel σ-algebras and the full
  adeles their product σ-algebra; prove `BorelSpace` for this product. On units and matrix
  units use the Borel σ-algebra of the native units topology. The embedding
  `u ↦ (u,u⁻¹)` transfers second countability from the product, including for the adelic
  rings where units do not carry the subspace topology of the ring. These are proved
  instances, with no second-countability or Borel-agreement assumptions left to consumers.
  The finite-place proof uses the countable dense image of `K` in each metrizable completion
  and AA.0.1; the infinite-place proof uses the finite product of real and complex completions
  ([Platonov–Rapinchuk–Rapinchuk], Lemma 3.63, pp. 188–189, countable restricted-product
  topology; Mathlib `Units.isEmbedding_embedProduct` and `Prod.borelSpace`).
  *Needs:* AA.0.1; GlobalNumberFields, layers 4–5; Tau Ceti
  `TauCeti.GeneralLinear.pointsContinuousMulEquiv` for the comparison with algebraic-group points.
  *Lean:* none; specified in the README only.

  **Checks.**
  - A product of an infinite Borel set and a finite-adele Borel set is adelic Borel.
  - For `n = 1`, the matrix-units topology and Borel structure agree with those of the ideles.
  - For `n = 0`, `GL₀(𝔸_K)` is a singleton and is second countable.

- **Normalized Haar measure on the finite adeles.** (*finite-adele-haar*) For a number field `K`,
  let `μ_f` on `𝔸_{K,f} = FiniteAdeleRing (𝓞 K) K` be
  the additive Haar measure normalized by `μ_f(∏_v 𝒪_v) = 1` (Mathlib's `addHaarMeasure` at the
  compact open subring `∏_v 𝒪_v`); by AnalyticNumberTheoryPartII §5.3f it is the restricted
  product of the local measures `μ_v = dx_v` with `μ_v(𝒪_v) = 1`. Prove that for a finite
  idele `a`, `map (a * ·) μ_f = (∏_v |a_v|_v)⁻¹ • μ_f` (derived from the restricted-product measure of AnalyticNumberTheoryPartII §5.3f, using [Platonov–Rapinchuk–Rapinchuk], Lemma 3.63 and the measure construction following it, pp. 188–189).
  *Needs:* AnalyticNumberTheoryPartII §5.3f; Mathlib `IsDedekindDomain.FiniteAdeleRing`; Tau Ceti
  `IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion`;
  GlobalNumberFields, layer 4; AA.0.1.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For a nonzero ideal `𝔞` of `𝓞 K`, the closure of `𝔞` in `∏_v 𝒪_v` has measure
    `(Ideal.absNorm 𝔞)⁻¹`.
  - `μ_f` is not a finite measure: `𝔸_{K,f}` is a disjoint union of infinitely many
    translates of `∏_v 𝒪_v`.
  - For a prime above `2` in `ℚ`, the box with factor `2ℤ₂` and integral factors elsewhere has mass `1/2`.

- **Normalized Haar measure on the adeles.** For a number field `K`, define
  `μ_∞`, the measure on `K_∞ = ∏_{w|∞} K_w` given by Lebesgue measure at
  real places and twice Lebesgue measure at complex places, as `2^{r₂}` times the transport of
  the mixed-space volume, and the measure `μ_𝔸` on `𝔸_K = K_∞ × 𝔸_{K,f}`, as
  the product of this archimedean measure with the finite-adele measure of *finite-adele-haar*.
  Prove that `μ_𝔸` is an additive Haar measure; by
  definition it is the product of the archimedean measure and `μ_f`, and the
  archimedean factor is `2^{r₂}` times the transport of the mixed-space volume (derived from the restricted-product measure of AnalyticNumberTheoryPartII §5.3f, using [Platonov–Rapinchuk–Rapinchuk], Lemma 3.63 and the measure construction following it, pp. 188–189). *Needs:* AA.0.4; Mathlib
  `NumberField.AdeleRing`, `NumberField.mixedEmbedding.volume_fundamentalDomain_stdBasis`,
  `MeasureTheory.Measure.prod`; AA.0.1; GlobalNumberFields, layer 6, additive strong
  approximation; Mathlib `ZSpan.isAddFundamentalDomain` and
  `NumberField.mixedEmbedding.volume_fundamentalDomain_latticeBasis`
  (`NumberTheory/NumberField/Discriminant/Basic.lean`, line 91).
  The adelic fundamental-domain assertion is an owned deduction: additive strong approximation
  moves the finite component into `∏_v 𝒪_v`, and translation by `𝓞_K` then moves the infinite
  component into its integral-basis parallelotope. Two rational translates intersect only when
  their difference is integral, where `ZSpan.isAddFundamentalDomain` gives uniqueness.
  Its mass follows from the cited lattice-volume formula and the factor `2^{r₂}` in
  `μ_∞`. [Sutherland], §23.3, p. 6, supplies the local-measure normalization.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `K = ℚ` the set `[0,1) × ∏_p ℤ_p` has measure `1`.
  - The product of the mixed-space fundamental parallelotope of `𝓞_K` (transported to `K_∞`)
    with `∏_v 𝒪_v` is a fundamental domain for `K` in `𝔸_K` and has measure `|d_K|^{1/2}`: the
    archimedean factor is `2^{r₂}` times the mixed volume `2^{−r₂} |d_K|^{1/2}`.
  - So `vol(𝔸_K/K) = |d_K|^{1/2}`, which differs from the value `1` of the self-dual
    normalization (AnalyticNumberTheoryPartII §5.3h) whenever `|d_K| > 1`; omitting the factor `2` at complex places would give
    `2^{−r₂} |d_K|^{1/2}`. At the complex place of an imaginary quadratic field the unit square
    has mass `2`, where `dx dy` would give `1`.
- **The idele norm is the additive Haar character.** (*idele-haar-character*)
  For a number field `K` and `x ∈ 𝔸_K^×`, prove
  `MeasureTheory.distribHaarChar 𝔸_K x = TauCeti.GlobalNumberFields.ideleNorm x` (coerced to
  `ℝ≥0`), and hence `map (x * ·) μ_𝔸 = ‖x‖⁻¹ • μ_𝔸`. The norm-one subgroup is
  exactly the kernel of this character, equivalently the ideles whose multiplication
  preserves `μ_𝔸`. The product formula makes every principal idele measure preserving.
  For finite ideles the analogous character is `∏ᶠ_v ‖x_v‖₊` and multiplication pushes
  `μ_f` forward by its reciprocal. These identities concern the additive groups
  of the rings ([Platonov–Rapinchuk–Rapinchuk], §3.5, pp. 186–189: local modulus and
  restricted Haar products).
  *Needs:* AA.0.1, AnalyticNumberTheoryPartII §5.3f, *finite-adele-haar*; GlobalNumberFields, layer 6;
  Tau Ceti `TauCeti.GlobalNumberFields.coe_ideleNorm`,
  `TauCeti.GlobalNumberFields.ideleNorm_unitEmbedding`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The idele concentrated at a finite uniformizer has character `q_v⁻¹`.
  - At a complex place the character is `|z|²`; multiplication by `2` has character `4`.
  - The principal idele `2` over `ℚ` has character `1`: its finite part has character `1/2`
    and pushes finite-adele Haar measure to twice itself; its real part has character `2`.
- **Normalized Haar measure on the ideles.** For a number field `K`, define
  the measure `d^×x` on the idele group `𝔸_K^×` as the restricted
  product, through the topological isomorphism `𝔸_K^× ≅ Πʳ v, [K_v^×, 𝒪_v^×]` (finite part) times
  `∏_{w|∞} K_w^×`, of the Haar measures `d^×x_v` with `vol(𝒪_v^×) = 1` at finite places, `dx/|x|`
  at real places and `2 dx dy/(x² + y²)` at complex places. Prove that it is a Haar measure on
  the idele group and that `d^×x` of
  `∏_v 𝒪_v^×` times a box at infinity is the archimedean volume of the box. The normalization
  `vol(𝒪_v^×) = 1` is this roadmap's convention; [Rosengarten], §1, p. 2, forms restricted products
  of local Haar measures on adelic points. It is `|d_K|^{1/2}` times the measure `d^×x` of
  AnalyticNumberTheoryPartII §5.3j, which has the same archimedean factors and gives `𝒪_v^×` the
  mass `N(𝔇_v)^{−1/2}`, `𝔇_v` the local different, so the two differ only at the finitely many
  places dividing the different, where `∏_v N(𝔇_v) = |d_K|`. The archimedean factor `d^×x_∞` is fixed
  by an equation: carried to `K_∞`, it is the additive measure
  `μ_∞` (`dx`, `2 dx dy`) restricted to the units with density `∏_w |x_w|_w⁻¹`, the
  normalized absolute value being squared at complex places (Mathlib
  `NumberField.mixedEmbedding.norm`). Without this equation the statement about `∏_v 𝒪_v^×` would only tie
  `d^×x` to an archimedean measure left unspecified. *Needs:* AnalyticNumberTheoryPartII §5.3f,
  and §5.3j for the comparison; Mathlib
  `NumberField.IdeleGroup`, `RestrictedProduct.unitsEquiv`, `NumberField.mixedEmbedding.norm`;
  GlobalNumberFields, layer 6.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `K = ℚ`, `d^×x(∏_p ℤ_p^× × [1, e]) = 1`.
  - At a finite place, the measure `|dx/x|_v` built from the additive normalization gives
    `𝒪_v^×` volume `1 − q_v⁻¹`, so `d^×x` is the product of `(1 − q_v⁻¹)⁻¹ |dx/x|_v`.
  - For `K = ℚ`, the set with `x_2 ∈ 1 + 4ℤ_2`, `x_p ∈ ℤ_p^×` for odd `p` and `x_∞ ∈ [1, e]` has
    `d^×x` mass `(1 − 2⁻¹)⁻¹ · 4⁻¹ = 1/2`; without the factor at `2` it would be `1/4`.
  - At the complex place of an imaginary quadratic field the annulus `1 ≤ |z| ≤ e` has
    `d^×x_∞` mass `2 · 2π · log e = 4π`; the density `dx dy/(x² + y²)` would give `2π`.
  - Over `ℚ(i)`, `∏_v 𝒪_v^×` times that annulus has mass `4π` here and `2π` under the
    measure of AnalyticNumberTheoryPartII §5.3j: the different of `ℤ[i]` is `(2) = (1+i)²`, of
    norm `4 = |d_{ℚ(i)}|`, so the finite masses there multiply to `4^{−1/2} = 1/2`. Over `ℚ` the
    two measures agree.
- **Products of form measures need convergence factors.** For `K = ℚ` and `ω = dx/x` on `G_m`,
  prove that the local measures `|ω|_p` built from the additive normalization `μ_p(ℤ_p) = 1` give
  `vol(ℤ_p^×) = 1 − p⁻¹`, and that `∏_p (1 − p⁻¹)` diverges to `0`. Hence the family `|ω|_p` does
  not satisfy the normalization hypothesis of *restricted-haar-product* (cofinitely volume `1`),
  and no rescaling by a single constant makes it do so; the Tamagawa measure of `G_m` uses the
  convergence factors `λ_p = (1 − p⁻¹)⁻¹`. The analogous statement for a number field `K` uses the
  pole of the Dedekind zeta function at `s = 1` ([Rosengarten], §1, p. 2; [Borel], §5.5, p. 21).
  *Needs:* AA.0.4; Mathlib `Nat.Primes.not_summable_one_div`; AnalyticNumberTheoryPartII §5.3f.
  *Lean:* none; specified in the README only.

### Examples

The `ℤ/4` examples of AA.0.1 separate the Borel σ-algebra from the σ-algebra of
the open subgroups. For `K = ℚ`,
`[0,1) × ∏_p ℤ_p` has `μ_𝔸` mass `1` and `∏_p ℤ_p^× × [1, e]` has `d^×x` mass `1`;
`vol(𝔸_K/K) = |d_K|^{1/2}` for every number field; and the divergence of `∏_p (1 − p⁻¹)` shows
that the form measures `|dx/x|_p` are not a restricted product of Haar measures.

### Dependencies

Mathlib's restricted products, product and Haar measures, and number-field adeles; Tau Ceti's
nonarchimedean local fields at finite places; GlobalNumberFields, layers 4 and 6, for the finite
adeles and the ideles; AnalyticNumberTheoryPartII §5.3f for the restricted product of Haar
measures, and §§5.3h and 5.3j for the self-dual normalizations compared in AA.0.4.

## Layer 1: adelic points of algebraic groups

Take Hopf-algebra points with Tau Ceti's point topology and compare points over the adelic
algebra with a restricted product of local groups. Finite presentation controls the choice of
integral model. Preserve coefficient naturality, topology and the actual rational diagonal through
every comparison.

### 1.1 Affine points and integral models

- **Adelic points of an affine algebraic group.** For a finitely generated commutative Hopf
  algebra `H` over a number field `F`, define `AdelicPoints H := WithConv (H →ₐ[F] 𝔸_F)`, the
  group `G(𝔸_F)` of `F`-algebra maps `H → 𝔸_F` under convolution
  (`TauCeti.HopfAlgebra.points H 𝔸_F`), with Tau Ceti's point topology
  `TauCeti.PointTopology.instTopologicalSpaceWithConv`, induced from `𝔸_F^H` by evaluation (the
  weakest topology making every evaluation `x ↦ x(h)` continuous, which is
  `TauCeti.PointTopology.continuous_eval_ofConv`), under which it is a topological group
  (`TauCeti.PointTopology.isTopologicalGroup`). Likewise
  `G(𝔸_{F,f})`, `G(F_∞) = G(F ⊗_ℚ ℝ)` and `G(F_v)`. Define `AdelicPoints.diagonal`, the diagonal
  `ι : G(F) →* AdelicPoints H` given by the coefficient map (Tau Ceti `AlgHom.mapValue`, equivalently
  `mapPoints`) along `algebraMap F 𝔸_F`, and
  the homomorphism `p_v : AdelicPoints H →* G(F_v)` given by the coefficient map along the
  projection `𝔸_F → F_v`, continuous by Tau Ceti `AlgHom.continuous_mapValue`; the finite and
  archimedean components are
  `AdelicPoints.finiteProjection` and `AdelicPoints.infiniteProjection`, and the diagonals into
  `G(𝔸_{F,f})` and `G(F_∞)` are `AdelicPoints.finiteDiagonal` and the coefficient map along
  `F → F_∞`.
  Prove that `p_v (diagonal g)` is the image of `g` in `G(F_v)`. Define `finiteEmbed`, the
  finite-supported homomorphism `G(𝔸_f) → G(𝔸)`, `x ↦ (1, x)`, under the canonical
  archimedean/finite splitting — an embedding of point groups, not a ring inclusion with
  archimedean coordinate zero — and prove that the finite projection of
  `finiteEmbed x` equals `x` and that the infinite projection of
  `finiteEmbed x` equals `1` ([Conrad], Proposition 2.1, p. 2; [Arthur], §2, p. 11). *Needs:*
  Tau Ceti `TauCeti.HopfAlgebra.points`, `TauCeti.HopfAlgebra.mapPoints`,
  `TauCeti.HopfAlgebra.pointsFunctor`; Mathlib `NumberField.AdeleRing`,
  `IsDedekindDomain.FiniteAdeleRing`, `RestrictedProduct.evalRingHom`; Tau Ceti
  `TauCeti.PointTopology.instTopologicalSpaceWithConv`, `TauCeti.PointTopology.isTopologicalGroup`,
  `AlgHom.continuous_mapValue`; GlobalNumberFields, layer 4.
  *Lean:* `AdelicPoints`, `characterValue`; in `AdelicPoints`,
  `FiniteAdelicPoints`, `InfinitePoints`, `LocalPoints`, `diagonal`, `finiteDiagonal`,
  `finiteProjection`, `infiniteProjection` are the carriers and maps used by the headline statements.

  **Checks.**
  - For `H = F[T]` with additive comultiplication, `AdelicPoints H ≃ₜ+ 𝔸_F`
    (using the multiplicative type synonym; see *ga-adelic*).
  - For `H = F[T, T⁻¹]` the topology is not the subspace topology of `𝔸_F`: the inversion map is
    not continuous for the subspace topology on `𝔸_F^×`, so evaluation at `T` is injective but
    not an embedding.
  - For the trivial coordinate Hopf algebra `H = F`, `AdelicPoints F F` is a subsingleton.

- **Integral models over `S`-integers.** For finitely generated `H` and a finite set `S` of places
  of `F` containing the archimedean ones, define `IntegralModel`: an integral model of `H` away
  from `S` is a finitely presented commutative Hopf algebra `𝓗` over the `S`-integers `𝒪_{F,S}`
  (`SIntegers F S`, the elements of `F` integral at every finite place outside `S`)
  together with a specified isomorphism of Hopf algebras `F ⊗_{𝒪_{F,S}} 𝓗 ≅ H` (`S` is finite and
  all infinite places are understood to be included). For `v ∉ S` define
  `IntegralModel.localPoints`, the subgroup `𝓗(𝒪_v) = Hom_{𝒪_{F,S}}(𝓗, 𝒪_v) ⊂ G(F_v)`, and
  `IntegralModel.level`, the restricting subgroup at `v`: `𝓗(𝒪_v)` for `v ∉ S` and `G(F_v)` for
  `v ∈ S`. Define the enlargement, the base-changed model over `𝒪_{F,S′}` for `S ⊆ S′`, with
  local points unchanged at `v ∉ S′` and coordinate algebra `𝒪_{F,S′} ⊗_{𝒪_{F,S}} 𝓗`, by a Hopf
  isomorphism under which the generic-fibre identifications agree. The second clause is needed: the product of
  `𝓗` with the non-reduced group scheme `𝒪_{F,S′}[ε]/(ε^p, pε)` (`ε` primitive, `p` a prime outside
  `S′`) has the same generic fibre and the same `𝒪_v`-points, since `ε` is `p`-torsion, but its fibre
  at `p` is not reduced, so reductivity of the enlargement would fail for it. Prove that the map
  `𝓗(𝒪_v) → G(F_v)` induced by the injection `𝒪_v → F_v` is injective ([Conrad], Remark 3.5 and
  §3, p. 6). *Needs:* Tau Ceti `TauCeti.HopfAlgebra.points`,
  `TauCeti.CommHopfAlgCat.baseChangePointsMulEquiv`; Mathlib `Set.integer`.
  *Lean:* `SIntegers`, `IntegralModel`, `IntegralModel.localPoints`, `IntegralModel.level`.

  **Checks.**
  - For the standard model of `GL_n`, `localPoints v = GL_n(𝒪_v)` (invertible determinant), not
    all integral matrices with nonzero determinant.
  - For `G_a` (`H = F[T]`) and the model `𝒪_{F,S}[X]` identified with `H` by `X ↦ cT`, where
    `c ∈ 𝒪_{F,S}` is nonzero, `localPoints v` is `{a ∈ F_v : c·a ∈ 𝒪_v} = c⁻¹𝒪_v`.
  - For `c = p` and `v | p` (`v ∉ S`) this is `p⁻¹𝒪_v ⊋ 𝒪_v`, so the integral points depend on the
    specified Hopf identification and not only on the abstract Hopf algebra.
- **Global integral points of a specified model.** For any number field `F`, finite sets
  `S₀ ⊆ S` containing infinity, and `M : IntegralModel F H S₀`, define
  `Γ(M,S) = IntegralModel.globalPoints M S` as the image of
  `𝒢_M(𝒪_{F,S}) → G(F)` under the specified generic-fibre identification, where
  `𝒢_M = Spec M.coordinate`. Prove injectivity of this map and that its image consists
  exactly of the rational points whose values on the integral coordinate algebra lie in
  `𝒪_{F,S}`. Prove the away-`S` characterization
  `g ∈ Γ(M,S) ↔ ∀ finite v ∉ S, g_v ∈ IntegralModel.localPoints M v`. Enlarging `S` increases the subgroup and
  base-changing `M` to `𝒪_{F,S}` gives the same subgroup. Construct a model over `𝒪_F`
  by taking the schematic closure of a faithful closed matrix representation; its coordinate
  algebra is torsion-free over the Dedekind base, and the Hopf operations restrict to it.
  Thus a model exists over every `𝒪_{F,S}`. This assertion does not require a reductive or
  smooth model ([Conrad], Theorems 3.4 and 3.6, pp. 5–6; [Milne], §4, pp. 42–43,
  including footnote 28, with the same closure construction over `𝒪_F`).
  *Needs:* AA.1.1; ReductiveGroups, layer 1 (faithful finite-dimensional representations);
  Mathlib `Set.integer`; Tau Ceti base change of Hopf-algebra points.
  *Lean:* `IntegralModel.globalPoints` (the subgroup used in the arithmetic covolume criterion).

  **Checks.**
  - The standard additive model gives `Γ(M,S) = 𝒪_{F,S}`. Over `ℚ` this is
    `ℤ[S_f⁻¹]`, and `S_f = ∅` gives `ℤ`.
  - For the additive model with coordinate `X ↦ cT`, `Γ(M,S) = c⁻¹𝒪_{F,S}`.
    Over `ℚ`, `c = p` gives `p⁻¹ℤ` at `S = {∞}`, and enlarging `S` to include `p`
    gives `ℤ[1/p]` for both this model and the standard one.
  - The standard multiplicative model gives `Γ(M,S) = 𝒪_{F,S}^×`:
    the coordinate and its inverse must both be integral. Over `ℚ` and `S = {∞}`
    this is `{±1}`, whereas `p` belongs when `p ∈ S`.

- **Spreading Hopf structure and its identities.** Prove that a finitely presented affine
  `F`-algebra with Hopf structure descends to a finitely presented Hopf algebra over `𝒪_{F,S}`
  after enlarging finite `S`, and that a prescribed finite collection of Hopf morphisms and
  their identities descends simultaneously; the integral generic-fibre identifications are Hopf
  isomorphisms ([Conrad], Theorem 3.4(1)–(2), pp. 5–6; Remark 3.5, p. 6). *Needs:* Mathlib finite
  presentation and localization.
  *Lean:* none; specified in the README only.
- **Spreading out.** Prove that every finitely generated commutative Hopf algebra `H` over `F`
  has an integral model away from some finite set `S` of places ([Conrad], Theorem 3.4(1), p. 5).
  *Needs:* AA.1.1.
  *Lean:* none; specified in the README only.
- **Reductive models outside finitely many places.** Call an integral model `M` reductive when
  its coordinate algebra is `Algebra.Smooth` over the `S`-integer base and Tau Ceti's
  `reductiveCommHopfAlgProperty` holds on every field-valued fibre `k ⊗ M.coordinate`.
  The generic fibre is the specified Hopf algebra through `M.baseChangeIso`.
  Prove that reductivity passes to the generic fibre and to every enlargement, and that
  a finite-type connected reductive `F`-group has such a
  model for some finite `S`. Prove that the standard model of `GL_n` is reductive in every rank
  ([Conrad RGS], Definition 3.1.1, p. 81; Corollary 3.1.11, pp. 88–89).
  *Needs:* AA.1.1; Tau Ceti's field-valued reductivity predicate; Mathlib `Algebra.Smooth`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The rank-zero general linear model is reductive.
  - The rank-one model is the smooth multiplicative group with torus fibres.
  - No integral model of `G_a` is reductive: its specified
    generic fibre is a nontrivial connected unipotent group.
  - Enlarging the standard `GL_n` model keeps it reductive; the
    non-reduced twist described above keeps the local points and fails this.

- **Uniqueness of integral models up to enlarging `S`.** For finitely generated `H`, prove that
  two integral models `𝓗`, `𝓗′` of `H` (away from `S` and `S′`) become isomorphic, compatibly
  with their identifications with `H`, after base change to `𝒪_{F,S″}` for some finite
  `S″ ⊇ S ∪ S′`; consequently `𝓗(𝒪_v) = 𝓗′(𝒪_v)` inside `G(F_v)` for all but finitely many `v`
  ([Conrad], Theorem 3.4(3), p. 5). *Needs:* AA.1.1.
  *Lean:* none; specified in the README only.

The primitive thickening `𝒪_{F,S′}[ε]/(ε^p, pε)` used above satisfies all three Hopf-ideal
conditions for the relations `ε^p` and `pε`:
`Δ(ε)=ε⊗1+1⊗ε`, `counit(ε)=0`, and `S(ε)=−ε`. The intermediate
binomial coefficients in `Δ(ε^p)` are divisible by the prime `p`, and each
mixed monomial is killed by `pε`; this is a direct binomial calculation.
*Lean:* none; specified in the README only.

**Checks.**

- Both defining relations vanish under primitive comultiplication at `p=3`.
- For `𝔽₃[ε]/ε²`, the proposed
  comultiplication gives `Δ(ε²)=2ε⊗ε≠0`; hence the square-zero integral example
  cannot carry that Hopf structure at `p=3`.
- For `A = 𝒪_{F,S′}[ε]/(ε^p,pε)`, inverting `p` gives
  `A[1/p] ≅ 𝒪_{F,S′}[1/p]`; its generic fibre is `A ⊗ F ≅ F`.
  With base ring `ℤ` and `p=3`, the localization is `ℤ[1/3]`, which has no `1/2`
  and is not `ℚ`. Torsion-free integral points kill `ε`; in a characteristic-`p`
  fibre, `ε` is a nonzero nilpotent. These point and fibre properties accompany the Hopf-ideal test.

### 1.2 Restricted-product realization

- **Points over a product of rings.** For a commutative Hopf algebra `H` over `F` and
  commutative `F`-algebras `R₁`, `R₂` (and more generally a finite product), prove
  `WithConv (H →ₐ[F] R₁ × R₂) ≃* WithConv (H →ₐ[F] R₁) × WithConv (H →ₐ[F] R₂)`, naturally and as
  topological groups for the point topology. The underlying bijection is Mathlib
  `AlgHom.prodEquiv`, and convolution is computed coordinatewise in `R₁ × R₂`; the homeomorphism
  is this roadmap's deduction from `(R₁ × R₂)^H = R₁^H × R₂^H`, the point topology being the
  subspace topology from `R^H` ([Conrad], Proposition 2.1, p. 2). The bijection for a product of
  coefficient rings is the map (3.6.2) in the proof of [Conrad], Theorem 3.6, p. 7.
  *Needs:* AA.1.1; Mathlib `AlgHom.prod`, `AlgHom.prodEquiv`; Tau Ceti
  `TauCeti.PointTopology.continuous_withConv_iff`.
  *Lean:* none; specified in the README only.

  **Checks.** The projections of a pair recover its two point coordinates; the rational diagonal
  maps to the pair of rational diagonals; a finite embedded point has archimedean coordinate `1`.
- **Finite adeles as a directed union of `S`-adeles.** For finite sets `S` of finite places, prove
  that the `S`-adeles `𝔸_{F,S} = ∏_{v∈S} F_v × ∏_{v∉S} 𝒪_v` are open subrings of `𝔸_{F,f}`
  forming a directed union, and that every `F`-algebra map `H → 𝔸_{F,f}` from a finitely
  generated `H` with integral model `𝓗` restricts to a map of models `𝓗 → 𝔸_{F,S}` for `S`
  large: `G(𝔸_{F,f}) = ⋃_S 𝓗(𝔸_{F,S})`; the integral generic-fibre identifications are Hopf
  isomorphisms ([Conrad], Remark 3.5, p. 6). *Needs:* AA.1.1; Mathlib
  `RestrictedProduct.isOpenEmbedding_inclusion_principal`.
  *Lean:* none; specified in the README only.
- **The restricted-product bijection on `S`-adelic points.** For a fixed affine finitely presented
  model `𝓗` over `𝒪_{F,S}` whose generic-fibre identification is a Hopf isomorphism, prove that
  the evaluation map from its `S′`-adelic points to `∏_{v∈S′} G(F_v) × ∏_{v∉S′} 𝓗(𝒪_v)`, for
  finite `S′ ⊃ S`, is a bijection. This is a set and group statement; the topology is proved
  separately ([Conrad], Theorem 3.6, p. 6). *Needs:* AA.1.1; AA.1.2; Tau Ceti
  `TauCeti.PointTopology.range_integralPoints`.
  *Lean:* none; specified in the README only.
- **Topology of the restricted-product comparison.** Prove that the bijection
  `G(𝔸_{F,f}) → ∏ʳ_v [G(F_v), B_v]` induced by coordinate projections is a homeomorphism: on each
  `S`-integral principal piece it is the product homeomorphism of affine points, and the
  principal pieces are open on both sides; the integral generic-fibre identifications are Hopf
  isomorphisms ([Conrad], Theorem 3.6, pp. 7–8; §4, p. 9). *Needs:* AA.1.2; Tau Ceti
  `TauCeti.PointTopology.isOpenEmbedding_mapValue_integer`,
  `TauCeti.PointTopology.continuous_withConv_iff`; Mathlib
  `RestrictedProduct.topologicalSpace_eq_iSup`.
  *Lean:* none; specified in the README only.
- **Adelic points as a restricted product.** (*restricted-product-comparison*) Let `H` be
  finitely generated and `𝓗` an integral model of `H` away from `S`. Prove that
  `x ↦ (p_v(x))_v` is an isomorphism of topological groups
  `G(𝔸_{F,f}) ≃ₜ* Πʳ v, [G(F_v), B_v]`, where `B_v = 𝓗(𝒪_v)` for `v ∉ S` and `B_v = G(F_v)` for
  the finitely many finite `v ∈ S`, and that `G(𝔸_F) ≃ₜ* G(F_∞) × G(𝔸_{F,f})` ([Conrad],
  Theorem 3.6, p. 6; [Borel], §1.2, p. 7). *Needs:* AA.1.1; Mathlib
  `RestrictedProduct.topologicalSpace_eq_iSup`; AA.0.3; Tau Ceti
  `TauCeti.PointTopology.instTopologicalSpaceWithConv`; AA.1.2.
  *Lean:* `IntegralModel.exists_restrictedProductEquiv` (finite adelic comparison).
- **Independence of the model and of the exceptional set.** For finitely generated `H`, prove
  that the topological group structure on `Πʳ v, [G(F_v), 𝓗(𝒪_v)]` obtained from
  *restricted-product-comparison* does not depend on the integral model `𝓗` or on `S`: for two
  models the identity of `G(𝔸_{F,f})` corresponds to the canonical isomorphism
  `restrictedProductCongr` of Tau Ceti, and enlarging `S` does not change it ([Conrad],
  Theorem 3.6, p. 6). *Needs:* AA.1.2; AA.1.1; AA.0.3.
  *Lean:* none; specified in the README only.
- **Archimedean points are a Lie group with finitely many components.** Let `𝐇` be an affine
  algebraic group over `ℝ` with finitely generated Hopf algebra, and give `𝐇(ℝ)` the evaluation
  topology of §1.1; §1.7 carries this to `G(F_∞)` for `G` over a number field `F`. Prove that a
  closed embedding `𝐇 ↪ GL_N` over `ℝ` (one exists for every affine
  algebraic group of finite type, ReductiveGroups, layer 1) identifies `𝐇(ℝ)` with a closed
  subgroup of `GL_N(ℝ)`, the point topology being the subspace topology from the matrix
  entries and the inverse determinant (Tau Ceti
  `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`
  and `TauCeti.GeneralLinear.pointsContinuousMulEquiv`); that `𝐇(ℝ)` is therefore
  a real Lie group by the closed-subgroup theorem, with a smooth structure independent of the
  embedding because the identity map between the structures of two embeddings is a continuous
  homomorphism of Lie groups, hence smooth; that `𝐇(ℝ)` is second countable, locally compact and
  σ-compact; and that `𝐇(ℝ)` has finitely many connected components, so that its identity
  component `𝐇(ℝ)⁰` is an open subgroup of finite index. The finiteness is Whitney's theorem on
  the components of a real algebraic set, applied to the image of `𝐇(ℝ)` under
  `g ↦ diag(g, det(g)⁻¹)`, a Zariski closed subgroup of `SL_{N+1}(ℝ)` ([Witte Morris], Theorem
  A4.6, p. 435). *Needs:* §1.1;
  ReductiveGroups, layer 1 (the embedding theorem); Tau Ceti
  `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`,
  `TauCeti.GeneralLinear.pointsContinuousMulEquiv`,
  `TauCeti.PointTopology.instLocallyCompactSpaceWithConv`,
  `TauCeti.PointTopology.instSecondCountableTopologyWithConv`;
  RepresentationTheory/LieGroups, layer 2 (the closed-subgroup theorem and the automatic
  smoothness of continuous homomorphisms).
  *Lean:* none; specified in the README only.

  **Checks.**
  - `𝔾_m(ℝ) = ℝ^×` has two components and `𝔾_a(ℝ) = ℝ` one; `μ_2(ℝ) = {±1}` is a
    zero-dimensional Lie group with two components, so finiteness of the component group does not
    mean connectedness.
  - For the binary forms `x² − y²` and `x² + y²`, `SO(f)(ℝ)` is `ℝ^×` with two components and
    `SO(2)` with one: the number of components depends on the real form, although both groups
    become `𝔾_m` over `ℂ`.
  - `SL₂(ℝ)` is connected while `PGL₂(ℝ)` has two components, the image of `SL₂(ℝ)` being
    `PSL₂(ℝ) = PGL₂(ℝ)⁰` of index two: the component group is not an isogeny invariant.
  - Non-example: the closed subgroup `ℤ ≤ ℝ = 𝔾_a(ℝ)` is a Lie group with infinitely many
    components; it is not the group of real points of any closed subgroup of `𝔾_a`, since the
    Zariski closure of `ℤ` in `𝔾_a` is `𝔾_a` itself.
- **Splitting off finitely many places.** For finitely generated `H` and a finite set `S` of
  places, prove `G(𝔸_F) ≃ₜ* G(F_S) × G(𝔸_F^S)`, with `G(F_S) = ∏_{v∈S} G(F_v)` and `G(𝔸_F^S)` the
  adelic points away from `S`; in particular `G(𝔸_F) ≃ₜ* G(F_∞) × G(𝔸_{F,f})`. The diagonal
  `G(F)` maps to the pair of diagonals ([Borel], §1.2, p. 7). *Needs:* AA.1.2; AA.0.3.
  *Lean:* none; specified in the README only.

  **Checks.** Splitting no places retains the original group; splitting all infinite places
  gives the archimedean/finite pair; the rational diagonal projects to each local diagonal.

### 1.3 Rational points and functoriality

- **Rational points are discrete in the full adeles.** For finitely generated `H`, prove that
  the diagonal `G(F) → G(𝔸_F)` is injective, that its image is a discrete subgroup, and that the
  image is closed ([Conrad], Example 2.3, p. 3; [Borel], §1.2, p. 7). *Needs:* AA.1.1; Tau Ceti
  `TauCeti.GlobalNumberFields.discreteTopology_principalSubgroup`,
  `TauCeti.GlobalNumberFields.isClosed_principalSubgroup`; Mathlib `Subgroup.isClosed_of_isDiscrete`;
  Tau Ceti `NumberField.AdeleRing.instT2Space`,
  `TauCeti.PointTopology.isClosedEmbedding_eval_generators`.
  *Lean:* none; specified in the README only.
- **Discreteness in the finite adeles alone.** For finitely generated `H`, prove that `G(F)` is
  discrete in `G(𝔸_{F,f})` if and only if `G(F) ∩ U` is finite for one (equivalently every)
  compact open subgroup `U ⊂ G(𝔸_{F,f})`. In particular `G_a(F) = F` is not discrete in
  `𝔸_{F,f}` because `F ∩ Ô_F = 𝒪_F` is infinite, `SL_2(ℚ)` is not discrete in `SL_2(𝔸_{ℚ,f})`
  because `SL_2(ℤ)` is infinite, and `ℚ^×` is discrete in `𝔸_{ℚ,f}^×` because
  `ℚ^× ∩ ∏_p ℤ_p^× = {±1}`. The equivalence is this roadmap's deduction from a fact about any
  subgroup `Γ` of a Hausdorff topological group with a compact open subgroup `U`: a discrete `Γ` is
  closed (Mathlib `Subgroup.isClosed_of_isDiscrete`), so `Γ ∩ U` is compact and discrete, hence
  finite; conversely, if `Γ ∩ U` is finite, then `U` minus its finitely many nonidentity points is
  an open neighbourhood of `1` meeting `Γ` only in `1` (Mathlib
  `discreteTopology_iff_isOpen_singleton_one`). [Borel], §1.8, p. 9, is the companion statement
  for the `S`-component: the image of the `S`-integral rational points in `G_S` is discrete.
  *Needs:* AA.1.3; AA.1.2 (compact open subgroups exist and `G(𝔸_{F,f})` is Hausdorff).
  *Lean:* none; specified in the README only.
- **Functoriality of adelic points.** For finitely generated `H` and a homomorphism of affine
  algebraic groups `φ : G → G′` over `F` (a Hopf algebra map `φ* : H′ → H`), define
  `φ_𝔸 : AdelicPoints H →* AdelicPoints H′`, `x ↦ x ∘ φ*`. Prove
  that `φ_𝔸` is continuous, that the identity induces the identity,
  that `(φ ∘ ψ)_𝔸 = φ_𝔸 ∘ ψ_𝔸` for composable group morphisms `ψ : G₀ → G`,
  `φ : G → G′` (with `(φ ∘ ψ)* = ψ* ∘ φ*` on Hopf algebras), that
  `φ_𝔸 (diagonal g) = diagonal (φ g)` and that `p_v ∘ φ_𝔸 = φ_v ∘ p_v`. Under
  *restricted-product-comparison* it is the restricted product of the local maps `φ_v`, which
  send `𝓗(𝒪_v)` into `𝓗′(𝒪_v)` for almost all `v` ([Borel], §1.3, p. 7). *Needs:* AA.1.1; Tau
  Ceti `TauCeti.CommHopfAlgCat.pointsFunctor`; AA.1.2; Mathlib
  `RestrictedProduct.mapAlong_continuous`; Tau Ceti `TauCeti.GeneralLinear.determinantCoordinateMap`,
  `TauCeti.GeneralLinear.pointsMulEquiv_determinantPoints`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `GL_1`, the adelic determinant point map corresponds under the canonical `GL_1`-to-units
    identification to the identity on the idele group; explicitly its `G_m` unit is the
    one-by-one matrix determinant.
  - For `G_m` over `ℚ` the image `(𝔸_ℚ^×)²` of the squaring map is closed and has infinite
    index.
  - That image is not open: every basic identity neighbourhood allows arbitrary units at almost
    all odd primes, including nonsquare units. Thus the adelic squaring map need not be
    surjective or open.
- **The centre on adelic points.** For finitely generated `H`, let `Z ⊂ G` be the centre
  (`centerDefiningIdeal`). Prove that `Z(𝔸_F)` is a closed subgroup of `G(𝔸_F)` contained in the
  centre of `G(𝔸_F)`, and that `Z(F) = Z(𝔸_F) ∩ G(F)`. The closed embedding follows from [Conrad],
  Proposition 2.1, p. 2, and the centre Hopf-ideal API below. The rational intersection
  is an owned closed-subgroup deduction: injectivity of `F → 𝔸_F` means a rational
  point kills the defining ideal after coefficient extension exactly when it kills it over `F`.
  *Needs:* AA.1.3; Tau
  Ceti `TauCeti.CommHopfAlgCat.centerDefiningIdeal`,
  `TauCeti.CommHopfAlgCat.centerPointsSubgroup_eq_center`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_m`, every adelic point belongs to the centre subgroup.
  - For `GL₂`, scalar invertible matrices lie in `Z(𝔸_F)`, while `[[1,1],[0,1]]` does not.
  - For `SL₂/ℚ`, the rational intersection is `{±I}`; `diag(2,1/2)` is outside it.

### 1.4 Restriction of scalars and concrete groups

- **Local factors of restriction of scalars.** For `E/F` finite and `G_E` affine over `E`, prove
  that under *base-change-adelic* the projection to `F_v` corresponds to
  `Res(F_v) ≃ ∏_{w|v} G_E(E_w)`, and that for almost all `v` the integral points of a model of
  `Res` correspond to `∏_{w|v} 𝓗_E(𝒪_w)`. The Weil restriction and the completion/adelic
  base-change maps are the natural adjunction and canonical tensor-product maps; arbitrary point
  equivalences are excluded, and the integral generic-fibre identifications are Hopf
  isomorphisms ([Borel], §1.4, p. 8). *Needs:* AA.1.4 *base-change-adelic*; GlobalNumberFields,
  layer 8; Tau Ceti `TauCeti.Algebra.WeilRestriction.homEquiv` (read at `T = F_v` and, for the
  integral clause, at `T = 𝒪_v` for a model over `𝒪_{F,S}` restricted along the finite
  projective `𝒪_{F,S} → 𝒪_{E,S'}`) and `TauCeti.Algebra.WeilRestriction.pointsMulEquiv_naturality`.
  *Lean:* none; specified in the README only.
- **Naturality of adelic restriction of scalars.** Let `k ⊆ F ⊆ E` be number fields with `E/F`
  and `F/k` finite, `G_E` an affine algebraic group over `E` (a finite-type commutative Hopf
  `E`-algebra) with morphisms `G_E → G′_E` over `E`, `Res_{E/F}` with its natural point isomorphism
  `Res_{E/F}G(R) ≃* G(E ⊗_F R)` (Tau Ceti `TauCeti.Algebra.WeilRestriction.pointsMulEquiv`), and
  the canonical continuous isomorphism
  `E ⊗_F 𝔸_F ≅ 𝔸_E` with its local factors from GlobalNumberFields layer 8. Prove that the adelic
  comparison commutes with every algebraic group morphism, the diagonal `F → 𝔸_F`, projections
  to `F_v`, and the canonical tensor associator for towers `E/F/k` ([Conrad], Examples 2.4 and
  4.2, pp. 3 and 9–10). *Needs:* AA.1.4; Tau Ceti
  `TauCeti.Algebra.WeilRestriction.pointsMulEquiv_naturality`,
  `TauCeti.Algebra.WeilRestriction.pointsMulEquiv_mapDomain_mapBialgHom`,
  `TauCeti.Algebra.WeilRestriction.homEquiv_compAlgEquiv`; GlobalNumberFields, layer 8, with Tau
  Ceti `TauCeti.GlobalNumberFields.adeleBaseChangeEquiv_tower`.
  *Lean:* none; specified in the README only.
- **Restriction of scalars on adelic points.** (*base-change-adelic*) Let `E/F` be a finite
  extension of number fields and `G_E = Spec H_E` an affine algebraic group over `E` (`H_E` of
  finite type, equivalently of finite presentation, over the field `E`), and let
  `Res = Res_{E/F} G_E` be the Tau Ceti Weil restriction `TauCeti.Algebra.WeilRestriction F E H_E`
  with its Hopf structure `TauCeti.Algebra.WeilRestriction.instHopfAlgebra`. Prove that the point
  isomorphism `TauCeti.Algebra.WeilRestriction.pointsMulEquiv`, `Res(𝔸_F) ≃* G_E(E ⊗_F 𝔸_F)`,
  followed by post-composition with the coefficient isomorphism `E ⊗_F 𝔸_F ≃ 𝔸_F ⊗_F E ≃ 𝔸_E`
  (Mathlib `Algebra.TensorProduct.comm`, then Tau Ceti
  `TauCeti.GlobalNumberFields.adeleBaseChangeAlgEquiv`), is an isomorphism of topological groups
  `Res(𝔸_F) ≃ₜ* G_E(𝔸_E)`; that it carries the diagonal of `Res(F) = G_E(E)` to the diagonal of
  `G_E(E)`; that it is natural in homomorphisms `G_E → G′_E`; and that in a tower `F ⊂ E ⊂ L` the
  isomorphism for `L/F` is the composite of those for `L/E` and `E/F`. The coefficient map is
  `E`-linear because `adeleBaseChangeAlgEquiv` sends `1 ⊗ x` to the diagonal `x`, so
  post-composition with it sends `E`-algebra maps `H_E → E ⊗_F 𝔸_F` to `E`-algebra maps
  `H_E → 𝔸_E` and is a group isomorphism for convolution. Continuity in both directions:
  `TauCeti.Algebra.WeilRestriction.homHomeomorph` with `E ⊗_F 𝔸_F` in its `𝔸_F`-module topology,
  the `𝔸_F`-linear swap of factors, and `TauCeti.GlobalNumberFields.adeleBaseChangeEquiv`, a
  homeomorphism for that module topology, with `AlgHom.continuous_mapValue` for post-composition.
  Arbitrary point equivalences are excluded, and the integral generic-fibre identifications are
  Hopf isomorphisms ([Conrad], Example 4.2, pp. 9–10, the affine case through Example 2.4, p. 3;
  [Arthur], §2, p. 11). The isomorphism `Res_{E/F} Res_{L/E} H ≃ Res_{L/F} H` used in the tower
  clause is Tau Ceti `TauCeti.Algebra.WeilRestriction.compAlgEquiv` (its finite and projective
  instances for `L/F` default to transitivity), fixed by its effect on points,
  `TauCeti.Algebra.WeilRestriction.homEquiv_compAlgEquiv`: on `R`-points both sides give the
  same `L`-algebra map out of `H`, through `L ⊗_E (E ⊗_F R) ≃ L ⊗_F R` (Mathlib
  `Algebra.TensorProduct.cancelBaseChange`). It is a Hopf isomorphism, by Yoneda, because on
  `R`-points it is the composite of the group isomorphisms `pointsMulEquiv` and post-composition
  with an `L`-algebra isomorphism. A Hopf isomorphism twisted by an automorphism of the group
  (inversion on `G_m`) satisfies every other clause but would make the tower clause false.
  *Needs:* AA.1.1; Tau Ceti `TauCeti.Algebra.WeilRestriction.instHopfAlgebra`,
  `TauCeti.Algebra.WeilRestriction.pointsMulEquiv`,
  `TauCeti.Algebra.WeilRestriction.pointsMulEquiv_mapDomain_mapBialgHom`,
  `TauCeti.Algebra.WeilRestriction.homHomeomorph`, `TauCeti.Algebra.WeilRestriction.compAlgEquiv`,
  `TauCeti.Algebra.WeilRestriction.homEquiv_compAlgEquiv`, `AlgHom.continuous_mapValue`;
  GlobalNumberFields, layer 8, with Tau Ceti `TauCeti.GlobalNumberFields.adeleBaseChangeAlgEquiv`,
  `TauCeti.GlobalNumberFields.adeleBaseChangeEquiv` and
  `TauCeti.GlobalNumberFields.adeleBaseChangeEquiv_tower`; Mathlib `Algebra.TensorProduct.comm`,
  `Algebra.TensorProduct.cancelBaseChange`.
  *Lean:* `exists_weilRestriction_adelicPointsEquiv` (the isomorphism with its coefficient formula;
  the diagonal, naturality and tower clauses are specified here).

  **Checks.**
  - For `G_E = G_m`, the isomorphism is `(E ⊗ 𝔸_F)^× ≃ 𝔸_E^×`.
  - `Res_{E/F}(G_E)` is not the base change of `G_E`: for `E = ℚ(i)`, `Res G_m(ℚ) = ℚ(i)^×` while
    `G_m(ℚ) = ℚ^×`.
  - For `E = F`, the map on coefficient values is the tensor unit equivalence `F ⊗_F 𝔸_F ≃ 𝔸_F`.
  - For the tower `ℚ ⊂ ℚ ⊂ ℚ` and `G_m`, the tower isomorphism is the identity on points up to the
    unit equivalences; the inversion-twisted isomorphism sends the
    point `2` to `1/2` and fails.
  - For `E = ℚ(i)`, `F = ℚ` and `G_E = G_a`, the diagonal image in `Res(𝔸_ℚ)` of
    `i ∈ Res(ℚ) = ℚ(i)` is, under `pointsMulEquiv`, the point `t ↦ i ⊗ 1` of `G_a(ℚ(i) ⊗ 𝔸_ℚ)`; the
    swap sends `i ⊗ 1` to `1 ⊗ i` and the base change sends that to the diagonal
    `i ∈ 𝔸_{ℚ(i)}`. The Galois-conjugate coefficient map `x ⊗ a ↦ x̄ a` would give `−i`; it is
    `ℚ`-linear but not `ℚ(i)`-linear, so it does not send points over `ℚ(i)` to points over
    `ℚ(i)`.

- **The additive group.** (*ga-adelic*) For `G = G_a` (`H = F[T]` with `T` primitive), the
  evaluation at `T` is a homeomorphism `G(𝔸_F) → 𝔸_F` by Tau Ceti
  `TauCeti.PointTopology.polynomialHomeomorph` (transported along `WithConv.ofConv`). Prove that it
  is additive for the convolution of the primitive Hopf structure, giving `G(𝔸_F) ≃ₜ+ 𝔸_F`, that
  the diagonal is `algebraMap F 𝔸_F`, and that *restricted-product-comparison* recovers
  `FiniteAdeleRing` as a restricted product ([Arthur], §2, p. 11). *Needs:* AA.1.1; Tau Ceti
  `TauCeti.PointTopology.polynomialHomeomorph`; Mathlib `NumberField.AdeleRing`,
  `IsDedekindDomain.FiniteAdeleRing`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The convolution identity corresponds to the zero adele.
  - A rational point with value `a` corresponds to the diagonal adele of `a`.
  - The point with archimedean value zero and finite value one corresponds to `(0,1)` in the adelic product.
- **The multiplicative group and the ideles.** For `G = G_m`, the isomorphism of topological
  groups `G(𝔸_F) ≃ₜ* NumberField.IdeleGroup (𝓞 F) F = 𝔸_F^×`, with the units topology, is Tau
  Ceti `TauCeti.MultiplicativeGroup.pointsContinuousMulEquiv` at `A = 𝔸_F`, whose underlying group
  isomorphism is `TauCeti.MultiplicativeGroup.pointsMulEquiv`. Prove that under
  *restricted-product-comparison* the finite part is `Πʳ v, [F_v^×, 𝒪_v^×]` via
  `RestrictedProduct.unitsEquiv` ([Borel], §1.3, p. 7).
  *Needs:* AA.1.1; Tau Ceti `TauCeti.MultiplicativeGroup.pointsContinuousMulEquiv`,
  `TauCeti.MultiplicativeGroup.pointsMulEquiv`; Mathlib `NumberField.IdeleGroup`,
  `RestrictedProduct.unitsEquiv`; GlobalNumberFields, layer 6.
  *Lean:* none; specified in the README only.
- **The general linear group.** For `G = GL_n` with `n ≥ 1`, the isomorphism of topological
  groups `G(𝔸_F) ≃ₜ* GL_n(𝔸_F) = (Matrix (Fin n) (Fin n) 𝔸_F)ˣ`, with the units topology, is Tau
  Ceti `TauCeti.GeneralLinear.pointsContinuousMulEquiv` at `R = 𝔸_F`. Prove that its finite part
  is the restricted product `Πʳ v, [GL_n(F_v), GL_n(𝒪_v)]` ([Arthur], §2, p. 11). Both
  comparisons are the matrix of coordinates. *Needs:* AA.1.1; Tau Ceti
  `TauCeti.GeneralLinear.pointsMulEquiv`, `TauCeti.GeneralLinear.pointsContinuousMulEquiv`; AA.1.2;
  AA.1.4.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The inverse transpose `g ↦ (gᵀ)⁻¹` is also an isomorphism of topological groups
    `G(𝔸_{F,f}) ≃ GL_n(𝔸_{F,f})`; at `n = 1` it is inversion and differs from the comparison at
    every finite idele of order greater than two.
  - In rank one the matrix comparison agrees with the multiplicative-group comparison to the ideles.
  - A rational matrix maps to its entrywise diagonal adelic matrix, with neither transpose nor inversion.

### 1.5 Unimodularity and compact open levels

- **The modular character on compact and central elements.** For a locally compact group `G`,
  prove that the modular character `Δ : G → ℝ_{>0}` (a homomorphism, Mathlib
  `MeasureTheory.Measure.modularCharacter`) is trivial on every compact subgroup and on the
  centre of `G`. This is an owned deduction: `Δ` is continuous, so the image of a compact
  subgroup is a compact subgroup of `ℝ_{>0}`, which is `{1}`; for central `z` and a left Haar
  measure `μ`, `μ(Ez) = μ(zE) = μ(E)`, so `Δ(z) = 1`. *Needs:* Mathlib
  `MeasureTheory.Measure.modularCharacter`,
  `MeasureTheory.Measure.map_right_mul_eq_modularCharacterFun_smul`; Tau Ceti
  `TauCeti.continuous_modularCharacter`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - On the upper Borel subgroup of `GL₂(ℝ)`, with left Haar measure `da db dd/(a²|d|)` in the
    coordinates `[[a, b], [0, d]]`, Mathlib's convention `map (· * g) μ = Δ(g) • μ` gives
    `Δ(diag(a, d)) = |a/d|`: `1` on the central `diag(a, a)` and on the compact subgroup
    `{diag(±1, ±1)}`.
  - Compactness cannot be weakened to closedness: on the closed subgroup `{diag(a, 1)}` of that
    Borel subgroup, `Δ(diag(2, 1)) = 2`.
  - On the `ax + b` group `{[[a, b], [0, 1]]}` the centre is trivial and `Δ` is `|a|`; on the
    compact subgroup `{diag(±1, 1)}` it is `1`.
- **Weyl orbit products lie in the split centre up to finite index.** Let `A` be a maximal split
  torus of a connected reductive group over a field and `W` its relative Weyl group. For
  `a ∈ A(E)`, prove that the product `∏_{w∈W} w(a)` lies in `(Z(G) ∩ A)(E)` up to an element of
  a finite group; in particular some power of it lies in the identity component `(Z(G) ∩ A)°`.
  The product is `W`-invariant; a reflection `r_α ∈ W` fixing an element `b` forces
  `α(b)² = 1`, so `b²` lies in `⋂_α ker α`, whose identity component is `(Z(G) ∩ A)°` and whose
  component group is finite ([Borel–Tits], Théorème 5.3, p. 96, for
  `(⋂_α ker α)° = (Z(G) ∩ A)°` and for `W` being generated by the reflections `r_α`; the
  `W`-invariance step is an owned deduction).
  *Needs:* ReductiveGroups, layer 7; ReductiveGroupsPartII, RG2.1.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `GL₂`, `A` the diagonal torus and `a = diag(2,1)`, the product over `W = S₂` is
    `diag(2,1)·diag(1,2) = 2·I`, central; for `SL₂` and `a = diag(2, 1/2)` it is `I`.
  - For `G = A` a split torus, `W` is trivial and the product is `a` itself, which is central;
    the finite group is trivial.
  - The passage to the square cannot be dropped: in `PGL₂` the class `b` of `diag(−1, 1)` is
    `W`-invariant with `α(b) = −1`, so `b ∉ Z(G) ∩ A = 1` while `b² = 1`; and for `SL₂`,
    `⋂_α ker α = Z(G) ∩ A = {±I}` has trivial identity component, so the finite group in the
    statement is not always trivial.
- **Local unimodularity of reductive groups.** For a connected reductive group `G` over a local
  field `E` of characteristic `0`, prove that the locally compact group `G(E)` is unimodular
  ([Oesterlé], Chapter I, proof of Proposition 5.3 and Corollary 5.4, p. 23).
  *Needs:* Mathlib `MeasureTheory.Measure.modularCharacter`;
  ReductiveGroupsPartII, RG2.4 (`Decomposition.modularCharacter_eq_one`, nonarchimedean);
  RepresentationTheory/LieGroups, layer 9 (archimedean); AA.1.5.
  *Lean:* none; specified in the README only.
- **Adelic groups of reductive groups are unimodular.** For a connected reductive group `G` over
  a number field `F`, prove that `G(𝔸_F)`, `G(𝔸_{F,f})` and `G(F_∞)` are unimodular ([Oesterlé],
  Chapter I, Proposition 5.3 and Corollary 5.4, p. 23). *Needs:* AA.1.5; AA.0.3; AA.1.2.
  *Lean:* none; specified in the README only.
- **Compact open subgroups and product levels.** For finitely generated `H`, prove that every
  compact open subgroup `U ⊂ G(𝔸_{F,f})` contains a product subgroup `∏_v U_v` with
  `U_v ⊂ G(F_v)` compact open and `U_v = 𝓗(𝒪_v)` for all but finitely many `v`, and is contained
  in such a product; and that any two compact open subgroups are commensurable ([Borel], §1.7,
  p. 8). *Needs:* AA.1.2; AA.0.1; Tau Ceti `TauCeti.PointTopology.isOpenEmbedding_mapValue_integer`,
  `TauCeti.PointTopology.isCompact_range_mapValue_integer`.
  *Lean:* none; specified in the README only.
- **Conjugation changes a level at finitely many places.** For finitely generated `H`,
  `g ∈ G(𝔸_{F,f})` and an integral model `𝓗`, prove that `g_v ∈ 𝓗(𝒪_v)` for all but finitely
  many `v`; hence for a product level `U = ∏_v U_v`, the conjugate `gUg⁻¹ = ∏_v g_v U_v g_v⁻¹`
  agrees with `U` at all but finitely many `v`, and `g` can be written as `g_B · u` with `g_B`
  supported on a finite set `B` of places and `u ∈ ∏_v 𝓗(𝒪_v)` ([Borel], §1.2, p. 7). *Needs:*
  AA.1.2; AA.1.5.
  *Lean:* none; specified in the README only.

### 1.5a Lattice stabilizers

In this subsection `F` is a number field, `G = Spec H` an affine algebraic group over `F` with `H`
finitely generated, `V` a finite-dimensional `F`-vector space of dimension `n` and
`ρ : G → GL(V)` a closed immersion (a faithful algebraic representation). An `𝒪_F`-lattice in `V`
is a finitely generated `𝒪_F`-submodule spanning `V` (Mathlib `Submodule.IsLattice`); at a finite
place `v`, an `𝒪_v`-lattice in `V_v = V ⊗_F F_v` is a finitely generated `𝒪_v`-submodule spanning
`V_v`, and `L_v` is the closure of an `𝒪_F`-lattice `L` in `V_v`. For an `𝒪_v`-lattice `M_v` put
`Stab_G(M_v) = {g ∈ G(F_v) : ρ(g)M_v = M_v}`; for a family `M = (M_v)_v` of `𝒪_v`-lattices, one at
every finite place, put `Stab_G(M) = {g ∈ G(𝔸_{F,f}) : ρ(g_v)M_v = M_v for every finite v}`, and
`Stab_G(L) = Stab_G((L_v)_v)`.

- **Lattice stabilizers are compact open.** (*lattice-stabilizers*) Prove:
  (a) `Stab_G(M_v)` is compact open in `G(F_v)` (that a compact subgroup of `GL_n(ℚ_p)` preserves
  a full `ℤ_p`-lattice is *Stable lattices for compact p-adic matrix groups*, AA.4.3);
  (b) for an `𝒪_F`-lattice `L ⊂ V` and a family `M` of `𝒪_v`-lattices with `M_v = L_v` for all but
  finitely many `v`, `Stab_G(M)` is a compact open subgroup of `G(𝔸_{F,f})`; in particular
  `Stab_G(L)` is;
  (c) for an `𝒪_F`-lattice `L ⊂ V`, every compact open subgroup `U ⊂ G(𝔸_{F,f})` lies in
  `Stab_G(M)` for a family `M` of `𝒪_v`-lattices with `M_v = L_v` for all but finitely many `v`
  ([Borel], §2.1, p. 11, for lattices and their completions, and §8.7, pp. 28–29, for the
  stability groups of the completions of a lattice, which are open and compact, and for the
  stable lattice obtained as the sum of the finitely many transforms of a lattice under a compact
  group).

  *Route.* (a) `ρ` gives a closed embedding `G(F_v) → GL(V_v)` (Tau Ceti
  `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`), and `Stab_G(M_v)` is the preimage
  of the compact open subgroup `GL(M_v)`, which is `GL_n(𝒪_v)` in an `𝒪_v`-basis of `M_v`.
  (b) Choose an `F`-basis of `V` and `d ∈ 𝒪_F ∖ 0` with `d·𝒪_F^n ⊆ L ⊆ d^{−1}𝒪_F^n` in that basis;
  then `M_v = L_v = 𝒪_v^n` for all but finitely many `v`, so `∏_v GL(M_v)` is a compact open
  subgroup of `GL_n(𝔸_{F,f})` (AA.1.4, *The general linear group*), and `Stab_G(M)` is its preimage
  under the closed embedding `G(𝔸_{F,f}) → GL_n(𝔸_{F,f})` induced by `ρ`. (c) Let `U_v` be the
  projection of `U` to `G(F_v)`, a compact subgroup. As `U` is compact and `Stab_G(L)` is open,
  finitely many cosets `u_j Stab_G(L)` cover `U`, so `U_v ⊆ Stab_G(L_v)` for all but finitely many
  `v`. Put `M_v = Σ_{c ∈ U_v/(U_v ∩ Stab_G(L_v))} ρ(c)L_v`, a finite sum, stable under `U_v` and
  equal to `L_v` when `U_v ⊆ Stab_G(L_v)`; then `U ⊆ ∏_v U_v ⊆ Stab_G(M)`.
  *Needs:* AA.1.2; AA.1.3 (*Functoriality of adelic points*); AA.1.4 (*The general linear
  group*); AA.1.5 (*Compact open subgroups and product levels*); Tau Ceti
  `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`; Mathlib `Submodule.IsLattice`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `GL₂/ℚ`, `L = ℤ²` and `U = g GL₂(ℤ̂) g^{−1}` with `g` equal to `diag(p, 1)` at `p` and `1`
    elsewhere, `U` fixes `M_p = pℤ_p ⊕ ℤ_p` and `M_ℓ = ℤ_ℓ²` for `ℓ ≠ p`, but not `ℤ_p²`: its
    elements at `p` have the lower-left entry `c/p` for `c ∈ ℤ_p`. The family of (c) need not be
    that of `L`.

### 1.6 Local components and product levels

- **Local components and inclusions at a finite place.** For finitely generated `H` and a finite
  place `v`, write `p_v : G(𝔸_{F,f}) →* G(F_v)` for the coefficient map along the evaluation
  `𝔸_{F,f} → F_v` (Mathlib `RestrictedProduct.evalRingHom`), the local component of
  *restricted-product-comparison*: Tau Ceti `TauCeti.AdelicPoints.finiteLocalProjection`,
  continuous by `continuous_finiteLocalProjection` of the same namespace. The projection `p_v` of
  AA.1.1 on `AdelicPoints H` is its composite with `AdelicPoints.finiteProjection`. Write
  `G(𝔸_{F,f}^v)` for the points over the finite adeles away from `v`
  (`TauCeti.AdelicPoints.FiniteAwayPoints` at `S = {v}`) and
  `σ_v : G(𝔸_{F,f}) ≃ₜ* G(F_v) × G(𝔸_{F,f}^v)` for the splitting
  `TauCeti.AdelicPoints.finiteAwayContinuousMulEquiv` at `S = {v}`
  (`TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Away.lean`), the finite-adelic form of
  *Splitting off finitely many places* (AA.1.2): `σ_v(x)` is `p_v(x)` together with the
  restriction of `x` away from `v`. Define the inclusion at `v`, `ι_v : G(F_v) → G(𝔸_{F,f})`,
  `ι_v(g) = σ_v⁻¹(g, 1)`, the `F`-algebra map `H → 𝔸_{F,f}` whose coordinate at `v` is `g` and
  whose coordinate at every finite `w ≠ v` is the counit `ε : H → F ⊂ F_w`, the identity point of
  `G(F_w)`; and the identity extension `e_v : G(𝔸_{F,f}^v) → G(𝔸_{F,f})`, `e_v(y) = σ_v⁻¹(1, y)`.
  Write `G^{(v)} = ker p_v`. Prove:
  - `p_v(ι_v(g)) = g`, and `p_w(ι_v(g)) = 1` for every finite `w ≠ v`;
  - extensionality: `x = y` iff `p_w(x) = p_w(y)` for every finite `w`; and a family
    `(g_w) ∈ ∏_w G(F_w)` is the family of local components of an element of `G(𝔸_{F,f})` iff, for
    some (equivalently every) integral model `𝓗` of `H`, `g_w ∈ 𝓗(𝒪_w)` for all but finitely many
    `w`;
  - `ι_v` is a group homomorphism; `ι_v(g)` commutes with every element of `G^{(v)}`, so
    `ι_v(g) ι_w(g′) = ι_w(g′) ι_v(g)` for finite `w ≠ v`; the `x` with `p_w(x) = 1` for
    every finite `w ≠ v` are exactly those of `ι_v(G(F_v))`; and for a finite set `T` of finite
    places and `g_w ∈ G(F_w)` (`w ∈ T`), the product of the `ι_w(g_w)` in any order is the
    element with component `g_w` at each `w ∈ T` and `1` elsewhere;
  - `ι_v` is a closed embedding with image `⋂_{w≠v} ker p_w`, `e_v` is an isomorphism of
    topological groups from `G(𝔸_{F,f}^v)` onto `G^{(v)}`, and `x ↦ (p_v(x), ι_v(p_v(x))⁻¹ x)` is
    an isomorphism of topological groups `G(𝔸_{F,f}) ≃ₜ* G(F_v) × G^{(v)}`, with inverse
    `(g, y) ↦ ι_v(g) y`, which is `σ_v` followed by `e_v` on the second factor;
  - under *restricted-product-comparison*, `p_v` and `ι_v` are Mathlib
    `RestrictedProduct.evalMonoidHom` and `RestrictedProduct.mulSingleMonoidHom` at `v`;
  - naturality: for a homomorphism `φ : G → G′` and its finite adelic map `φ_f : x ↦ x ∘ φ*`
    (defined as in AA.1.3), `p_v ∘ φ_f = φ_v ∘ p_v` and `φ_f ∘ ι_v = ι_v ∘ φ_v`;
  - for `G = GL_n`, under the matrix comparison of AA.1.4, `ι_v` is Tau Ceti
    `IsDedekindDomain.FiniteAdeleRing.ofAdicCompletionGL`, the matrix with component `g` at `v`
    and `I_n` at every other finite place, and `p_v` is the map of entries along
    `IsDedekindDomain.FiniteAdeleRing.proj`.

  This is an owned deduction. Extensionality is injectivity of `𝔸_{F,f} → ∏_w F_w`, applied to
  each value `x(h)`; the identities and the homomorphism property follow by comparing components;
  the description of the families of components is *restricted-product-comparison* together with
  *Conjugation changes a level at finitely many places* (AA.1.5), integral models existing by
  AA.1.1. As `σ_v` is an isomorphism of topological groups, `ι_v` and `e_v` are isomorphisms of
  topological groups onto `σ_v⁻¹(G(F_v) × 1)` and `σ_v⁻¹(1 × G(𝔸_{F,f}^v)) = G^{(v)}`; the first
  is closed because `G(𝔸_{F,f}^v)` is Hausdorff, and it is `⋂_{w≠v} ker p_w` by extensionality.
  The splitting of *s-arithmetic-double-cosets* (AA.4.4) is `σ_v`, and the identity extensions of
  *quaternion-norm-one-strong-approximation* (AA.4.2) are `ι_v` and `e_v`. For `GL_n` the
  components, range, continuity and commutation of `ofAdicCompletionGL` are Tau Ceti
  `IsDedekindDomain.FiniteAdeleRing.map_proj_ofAdicCompletionGL_self`,
  `IsDedekindDomain.FiniteAdeleRing.map_proj_ofAdicCompletionGL_of_ne`,
  `IsDedekindDomain.FiniteAdeleRing.range_ofAdicCompletionGL`,
  `IsDedekindDomain.FiniteAdeleRing.continuous_ofAdicCompletionGL` and
  `IsDedekindDomain.FiniteAdeleRing.commute_of_forall_map_proj_eq_one_or`, and its extensionality
  is `IsDedekindDomain.FiniteAdeleRing.generalLinearGroup_ext`
  (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/GeneralLinearGroup.lean`).

  *Needs:* §§1.1–1.5; GlobalNumberFields Layer 4; Mathlib `RestrictedProduct.evalRingHom`,
  `RestrictedProduct.evalMonoidHom`, `RestrictedProduct.mulSingleMonoidHom`; Tau Ceti
  `TauCeti.AdelicPoints.finiteLocalProjection` with its continuity lemma
  `continuous_finiteLocalProjection`, `TauCeti.AdelicPoints.FiniteAwayPoints`,
  `TauCeti.AdelicPoints.finiteAwayContinuousMulEquiv`, `TauCeti.PointTopology.instT2SpaceWithConv`,
  `IsDedekindDomain.FiniteAdeleRing.proj`, `IsDedekindDomain.FiniteAdeleRing.ofAdicCompletionGL`,
  `IsDedekindDomain.FiniteAdeleRing.map_proj_ofAdicCompletionGL_self`,
  `IsDedekindDomain.FiniteAdeleRing.map_proj_ofAdicCompletionGL_of_ne`,
  `IsDedekindDomain.FiniteAdeleRing.range_ofAdicCompletionGL`,
  `IsDedekindDomain.FiniteAdeleRing.continuous_ofAdicCompletionGL`,
  `IsDedekindDomain.FiniteAdeleRing.commute_of_forall_map_proj_eq_one_or`,
  `IsDedekindDomain.FiniteAdeleRing.generalLinearGroup_ext`.

  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_a` (`H = F[T]`), `ι_v(a)` has coordinate `a` at `v` and `0` elsewhere, while for `G_m`
    the idele `ι_v(a)` has coordinate `1` away from `v`: the coordinates away from `v` are those of
    the identity point. Extension by `0` gives no idele for `G_m`.
  - For `G_m` over `ℚ` and `v = p`, the diagonal image of `p ∈ ℚ^×` has component `p` at every
    prime, while `ι_p(p)` has component `1` at every prime `q ≠ p`.
  - In `GL₂(ℚ_p)` the matrices `[[1,1],[0,1]]` and `[[1,0],[1,1]]` do not commute, so neither do
    their images under `ι_p`; commutation needs distinct places.

- **Product levels at a finite place.** For finitely generated `H`, a finite place `v` and a
  subgroup `U ≤ G(𝔸_{F,f})`, put `U_v = ι_v⁻¹(U) ≤ G(F_v)` and `U^{(v)} = U ∩ G^{(v)}`. Prove:
  - `ι_v(p_v(u)) ∈ U` for every `u ∈ U` iff `p_v(U) = U_v`, iff `U = ι_v(A) B` for some
    subgroups `A ≤ G(F_v)` and `B ≤ G^{(v)}`; then `A = U_v` and `B = U^{(v)}`, and the
    isomorphism `G(𝔸_{F,f}) ≃ₜ* G(F_v) × G^{(v)}` of the preceding target carries `U` onto
    `U_v × U^{(v)}`;
  - `p_v(U) = U_v` for `U` equal to `G(𝔸_{F,f})`, to the trivial subgroup, to any `ι_v(A)` or to
    any subgroup of `G^{(v)}`; for subgroups `V_w ≤ G(F_w)`, one for each finite `w`, the subgroup
    `U = {x : p_w(x) ∈ V_w for every finite w}` has `p_v(U) = U_v = V_v` at every finite `v`;
  - if `p_v(U_i) = (U_i)_v` for every member of a family `(U_i)` of subgroups, then
    `U = ⋂_i U_i` has `p_v(U) = U_v = ⋂_i (U_i)_v` and `U^{(v)} = ⋂_i U_i^{(v)}`;
  - for every `U` and `x ∈ G(𝔸_{F,f})`, `ι_v⁻¹(xUx⁻¹) = p_v(x) U_v p_v(x)⁻¹` and
    `xUx⁻¹ ∩ G^{(v)} = y U^{(v)} y⁻¹`, where `y = ι_v(p_v(x))⁻¹ x ∈ G^{(v)}`, so conjugation by an
    `x` with `p_v(x) = 1` keeps `U_v` and conjugation by an `x ∈ ι_v(G(F_v))` keeps `U^{(v)}`;
    and if `p_v(U) = U_v`, then `p_v(xUx⁻¹) = ι_v⁻¹(xUx⁻¹)`;
  - if `U` is compact open, then `U_v` is compact open in `G(F_v)` and
    `U^{(v)}` is compact open in `G^{(v)}`; conversely `ι_v(A) B` is compact open for compact open
    `A ≤ G(F_v)` and `B ≤ G^{(v)}`;
  - for compact open `U` and an integral model `𝓗` of `H`, `p_v(U) = U_v = 𝓗(𝒪_v)` for all but
    finitely many finite `v`.

  This is an owned deduction from the preceding target. The last clause is Tau Ceti
  `Subgroup.eventually_comap_mulSingle_eq_and_map_eval_eq`
  (`TauCeti/Topology/Algebra/RestrictedProduct/ProductLevel.lean`), for a compact open subgroup of
  a restricted product of groups with open reference subgroups, transported along
  *restricted-product-comparison* with the reference subgroups `𝓗(𝒪_w)`, open by Tau Ceti
  `TauCeti.PointTopology.isOpenEmbedding_mapValue_integer`, and `G(F_w)` at the finitely many
  exceptional `w`: by the preceding target, `U_v` and `p_v(U)` are the inverse image of `U` along
  `RestrictedProduct.mulSingleMonoidHom` and its image along `RestrictedProduct.evalMonoidHom`,
  and both are `𝓗(𝒪_v)` for all but finitely many `v`.

  *Needs:* §1.2; Mathlib `RestrictedProduct.mulSingleMonoidHom`, `RestrictedProduct.evalMonoidHom`;
  Tau Ceti `Subgroup.eventually_comap_mulSingle_eq_and_map_eval_eq`,
  `TauCeti.PointTopology.isOpenEmbedding_mapValue_integer`.

  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_m` over `ℚ`, let `χ_3` and `χ_5` be the nontrivial quadratic characters of `ℤ_3^×` and
    `ℤ_5^×`, and `U ≤ ℤ̂^×` the kernel of `x ↦ χ_3(x_3) χ_5(x_5)`, a compact open subgroup of index
    two. It has `p_q(U) = U_q = ℤ_q^×` at every prime `q ∉ {3, 5}`, but `p_3(U) ≠ U_3`: the idele
    with component `−1` at `3`, `2` at `5` and `1` elsewhere lies in `U`, while `ι_3(−1)` does
    not. There `p_3(U) = ℤ_3^×` and `U_3 = 1 + 3ℤ_3`.
  - `U = GL_n(Ô_F)` has `p_v(U) = U_v = GL_n(𝒪_v)` at every finite place; the `GL₂` levels
    `U = K(N) ≤ K₁(N) ≤ K₀(N)` of AA.5.2 have `p_v(U) = U_v`, equal to the local factors of
    *local-congruence-levels*.
  - For `GL₂` over `ℚ`, `U = GL₂(ℤ̂)` and `x = ι_p(diag(p, 1))`,
    `ι_p⁻¹(xUx⁻¹) = diag(p, 1) GL₂(ℤ_p) diag(p, 1)⁻¹ ≠ GL₂(ℤ_p)` and
    `xUx⁻¹ ∩ G^{(p)} = U^{(p)}`.

- **Prescribed and hyperspecial local factors.** For a finite place `v`, let `G_{F_v}` be the
  `F_v`-group with Hopf algebra `F_v ⊗_F H`, whose `F_v`-points are `G(F_v)` (Tau Ceti
  `TauCeti.CommHopfAlgCat.baseChangePointsMulEquiv`). A hyperspecial subgroup of `G_{F_v}` is
  the group of `𝒪_v`-points of a reductive `𝒪_v`-model, Tau Ceti
  `TauCeti.IntegralModel.IsHyperspecialSubgroup` at `O = 𝒪_v`, `K = F_v`
  (`TauCeti/Algebra/AlgebraicGroup/IntegralModel/Reductive.lean`), the predicate
  *reductive-model* of ReductiveGroupsPartII §RG2.3.1. Prove, with the notation of the preceding
  targets:
  - for subgroups `U`, `U′ ≤ G(𝔸_{F,f})` and `K_v`, `K′_v ≤ G(F_v)`, if `p_v(U) = U_v = K_v` and
    `p_v(U′) = U′_v = K′_v`, then `p_v(U ∩ U′) = (U ∩ U′)_v = K_v ∩ K′_v`; and if
    `p_v(U) = U_v = K_v`, then `p_v(xUx⁻¹) = ι_v⁻¹(xUx⁻¹) = K_v` whenever `p_v(x)` normalizes
    `K_v`, in particular when `p_v(x) = 1`;
  - for a reductive integral model `𝓗` of `H` away from `S` (AA.1.1) and a finite `v ∉ S`,
    `𝓗(𝒪_v)` is hyperspecial: the base change `𝒪_v ⊗_{𝒪_{F,S}} 𝓗` is a smooth model
    (`TauCeti.IntegralModel.SmoothModel`) of `G_{F_v}`, its fibres over `F_v` and over the residue
    field are fibres of `𝓗` over fields and hence connected reductive, and its `𝒪_v`-points are
    `𝓗(𝒪_v)`;
  - for an isomorphism of `F_v`-groups `φ : G_{F_v} ≅ GL_{n,F_v}` (a splitting at `v`), the
    subgroup `φ⁻¹(GL_n(𝒪_v))` is hyperspecial, as the `𝒪_v`-points of the reductive model
    `GL_{n,𝒪_v}` with generic fibre identified with `G_{F_v}` through `φ`; for `φ` the identity
    this is Tau Ceti `TauCeti.IntegralModel.SmoothModel.isHyperspecialSubgroup_generalLinear`
    (`TauCeti/Algebra/AlgebraicGroup/IntegralModel/GeneralLinear.lean`);
  - for connected reductive `G` and compact open `U`, `p_v(U) = U_v` and `U_v` is a hyperspecial
    subgroup of `G_{F_v}` for all but finitely many finite `v`: `H` has a reductive integral model
    away from some finite `S` (AA.1.1), to which the preceding target and the second clause apply.

  For the unit group `GL_1(D)` of a quaternion algebra `D` (AA.5.3) split at `v`, an
  `F_v`-algebra isomorphism `D ⊗_F F_v ≅ M₂(F_v)` induces such a `φ` with `n = 2`.

  *Needs:* §1.1; ReductiveGroupsPartII §RG2.3.1; Tau Ceti
  `TauCeti.CommHopfAlgCat.baseChangePointsMulEquiv`, `TauCeti.IntegralModel.SmoothModel`,
  `TauCeti.IntegralModel.IsHyperspecialSubgroup`,
  `TauCeti.IntegralModel.SmoothModel.isHyperspecialSubgroup_generalLinear`.

  *Lean:* none; specified in the README only.

  **Checks.**
  - For the standard model of `GL_n`, `U = GL_n(Ô_F)` has `p_v(U) = U_v = GL_n(𝒪_v)`, a
    hyperspecial subgroup, at every finite place. For `GL₂` and `N ≠ 𝒪_F`, `U = K₀(N)` has
    `p_v(U) = U_v`, equal to `GL₂(𝒪_v)` exactly at the `v ∤ N`; at `v | N`, `U_v` is the proper
    subgroup of *local-congruence-levels*.
  - For `G_m` over `ℚ`, `ℤ_q^×` is the only hyperspecial subgroup of `ℚ_q^×`
    (ReductiveGroupsPartII §RG2.3.1, split tori); the level `U` of the preceding Checks has
    `p_q(U) = U_q = ℤ_q^×` at every `q ∉ {3, 5}`, and `p_q(U) ≠ U_q` at `3` and at `5`.

- **Double cosets of elements supported at a place.** With the notation of the preceding
  targets, let `U ≤ G(𝔸_{F,f})` be a subgroup with `p_v(U) = U_v`, `U′ ≤ G(𝔸_{F,f})` a subgroup
  containing `U^{(v)}`, `U′_v = ι_v⁻¹(U′)`, and `a ∈ G(F_v)`. Prove that `b U′_v ↦ ι_v(b) U′` is a well-defined injective map
  `G(F_v)/U′_v → G(𝔸_{F,f})/U′`, equivariant for left multiplication through `ι_v`, and that it
  restricts to a bijection `U_v a U′_v/U′_v ≃ U ι_v(a) U′/U′`. Hence if
  `U_v a U′_v = ⊔_{i∈I} a_i U′_v` with `a_i ∈ G(F_v)`, then `U ι_v(a) U′ = ⊔_{i∈I} ι_v(a_i) U′`,
  with representatives in `ι_v(G(F_v))`.
  For `U′ = U`, `[U : U ∩ ι_v(a) U ι_v(a)⁻¹] = [U_v : U_v ∩ a U_v a⁻¹]`, and `[a] ↦ [ι_v(a)]` is
  an injective map `U_v\G(F_v)/U_v → U\G(𝔸_{F,f})/U`. This is an owned deduction: `x ∈ U` is
  `ι_v(p_v(x)) y` with `y ∈ U^{(v)} ≤ U′` commuting with `ι_v(a)`, so
  `x ι_v(a) U′ = ι_v(p_v(x) a) U′`; and `p_v(U) = U_v` gives the injectivity on double cosets. For
  `g = ι_v(a)` the degree `[U : U ∩ gUg⁻¹]` of the Hecke correspondence `T_g` of AA.4.5 is thus
  the local index `[U_v : U_v ∩ a U_v a⁻¹]`. For `U′ = U` the index identity and the injectivity
  on double cosets are Tau Ceti `DoubleCoset.decompQuotientEquivOfInf`
  (`TauCeti/NumberTheory/HeckeRing/Basic.lean`) and `HeckeCoset.map_bijective_of_inf`
  (`TauCeti/NumberTheory/HeckeRing/Map/SubgroupExtension.lean`) in `G(𝔸_{F,f})`, with
  `H′ = U`, `P = ι_v(G(F_v))` and `H = U ∩ P = ι_v(U_v)`; their hypothesis that `H` meets every
  left coset of `U ∩ ι_v(a) U ι_v(a)⁻¹` in `U` is the factorization `x = ι_v(p_v(x)) y` above.

  *Needs:* Tau Ceti `DoubleCoset.decompQuotientEquivOfInf`,
  `HeckeCoset.map_bijective_of_inf`.

  *Lean:* none; specified in the README only.

  **Checks.**
  - For `GL₂` over `ℚ`, `U = GL₂(ℤ̂)`, `v = p` and `a = diag(p, 1)`, the double coset is the union
    of the `p + 1` cosets `ι_p(a_i) U` with `a_i = [[p, j],[0, 1]]` (`0 ≤ j < p`) and
    `a_i = diag(1, p)`, one for each sublattice `a_i ℤ_p²` of index `p` in `ℤ_p²`: the count of
    the corresponding Check of AA.4.5.
  - For commutative `G`, `U_v a U_v = a U_v`, and `U ι_v(a) U = ι_v(a) U` is a single coset.
  - With `p_v(U)` in place of `U_v` the coset map is not well defined: for the `G_m` level `U` of
    the Checks above, `−1 ∈ p_3(U)` while `ι_3(−1) U ≠ U`.

### 1.7 Archimedean points over a number field

- **Archimedean points of a group over a number field.** For an affine algebraic group `G` over
  a number field `F` with finitely generated Hopf algebra, *Archimedean points are a Lie group
  with finitely many components* (§1.2) covers `G(F_∞) = (Res_{F/ℚ} G)(ℝ)` ([Borel], §1.4, (2),
  p. 8) through §1.4: applied to `Res_{F/ℚ} G`, its conclusions hold for `G(F_∞)`. *Needs:* §1.2
  (*Archimedean points are a Lie group with finitely many components*); §1.4 (restriction of
  scalars).
  *Lean:* none; specified in the README only.

### Examples

`G_a(𝔸_F)` is `𝔸_F` and `G_m(𝔸_F)` is the idele group, with their finite parts the restricted
products of AA.0; the `GL_n` finite part is `Πʳ v, [GL_n(F_v), GL_n(𝒪_v)]`. The model `𝒪_{F,S}[X]`
with `X ↦ pT` shows that integral points depend on the Hopf identification. `ℚ^×` is discrete in
`𝔸_{ℚ,f}^×` while `SL_2(ℚ)` is not discrete in `SL_2(𝔸_{ℚ,f})`. The adelic squaring map of `G_m`
over `ℚ` has closed image of infinite index that is not open. `Res_{ℚ(i)/ℚ} G_m(ℚ) = ℚ(i)^×`.

### Dependencies

Layer AA.0; Tau Ceti's Hopf-algebra points, point topology, concrete-group comparisons, Weil
restriction and adelic base change; ReductiveGroupsPartII, RG2.1 and RG2.4;
GlobalNumberFields, layers 4, 5, 6 and 8; RepresentationTheory/LieGroups, layers 2 and 9;
ReductiveGroups, layers 1 and 7; Mathlib's lattices in vector spaces (`Submodule.IsLattice`),
for AA.1.5a. §1.6 also uses ReductiveGroupsPartII §RG2.3.1 for
hyperspecial subgroups, and Tau Ceti's adelic points at one finite place, single-index maps of
restricted products, matrices at one finite place, hyperspecial subgroups and Hecke cosets along
a subgroup intersection.

## Layer 2: characters, quotient measures and Tamagawa measures

The character lattice separates the positive split centre from the norm-one subgroup. Apply the
right-Haar quotient integration of AnalyticNumberTheoryPartII §5.3k to rational quotients; a
discrete subgroup with a fundamental domain of finite Haar measure forces unimodularity, which is
the modular-character hypothesis of those quotient measures. Gauge forms
and convergence factors then fix a global normalization which respects the product formula and
restriction of scalars. The same measures extend to top forms on smooth varieties over local
fields, to groups with a unipotent radical and to homogeneous spaces (AA.2.6).

### 2.1 Characters, logarithms and the split centre

- **`F`-rational characters.** For `G = Spec H` an affine algebraic group over `F` with `H`
  finitely generated, use Mathlib’s `GroupLike F H` as the commutative group
  `X*_F(G)` of homomorphisms `G → G_m` defined over `F`, realized as the group-like elements
  `χ ∈ H` (`Δχ = χ ⊗ χ`, `ε(χ) = 1`) under multiplication; `χ(x)` is the
  action on points, `χ x := x χ ∈ Rˣ` for a point `x : H →ₐ[F] R`. Prove
  that `χ (x * y) = χ x * χ y` for the convolution product; construct
  the multiplicative equivalence of `GroupLike F H` with the bialgebra maps `F[T,T⁻¹] → H` under
  Mathlib's convolution product on `WithConv (F[T,T⁻¹] →ₐc[F] H)`, with value equation:
  the map attached to `χ` sends `T` to `χ`; and construct the base change of rational characters
  to an algebraic closure, with value equation: the base change of `χ` is
  `1 ⊗ χ ∈ F̄ ⊗_F H`. Prove that base change injects rational
  characters into Tau Ceti's geometric character group; that for
  finite-type smooth geometrically reduced and geometrically connected `G`, the rational
  character group is free abelian of finite rank; and that over
  a field `F` of characteristic zero, in particular a number field, the image of rational
  characters in the geometric character group is exactly the subgroup fixed by
  `Field.absoluteGaloisGroup F`; so `X*_F(G)` is equivalently the Galois-fixed subgroup of the
  geometric character group `X*(G_{F̄})` ([Arthur], §3, p. 16; [Borel], §1.3, p. 7). The two
  value equations are part of the specification: inversion `χ ↦ χ⁻¹` composed with the correct
  maps gives an injective base-change map with the same Galois-fixed range, and a multiplicative
  bijection onto the bialgebra maps, so injectivity, range and multiplicativity alone do not fix
  either map. *Needs:* Mathlib `GroupLike`, `GroupLike.instCommGroup`, the convolution monoid on
  `WithConv (C →ₐc[R] A)` (`Mathlib/RingTheory/Bialgebra/Convolution.lean`); Tau Ceti
  `TauCeti.CommHopfAlgCat.geometricCharacterGroup`,
  `TauCeti.CommHopfAlgCat.instGeometricCharacterGroupGaloisAction`,
  `TauCeti.GeneralLinear.determinantGroupLike`, `TauCeti.GeneralLinear.pointsMulEquiv_determinantPoints`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `n ≥ 1`, `X*_F(GL_n) ≃ ℤ` and the actual generic determinant is sent to `1`, so every
    character is its unique integral power.
  - For `G_m`, the tautological character `T` corresponds to the identity map of `F[T,T⁻¹]`,
    and its base change is `1 ⊗ T ≠ 1 ⊗ T⁻¹`; the inversion-twisted maps fail both.
  - For `E = ℚ(i)`, the rational characters of `Res_{E/ℚ} G_m` have rank `1`, not the rank `2` of
    the geometric character group.
  - The rational character group of `SL_n` is trivial, including `n = 0` and `n = 1`.

- **Rational characters form a lattice.** (*rational-characters-free*) For `G = Spec H` affine
  algebraic over `F` with `H` finitely generated, `G` geometrically connected, smooth and
  geometrically reduced (automatic in characteristic zero by Cartier's theorem, a standing input
  of the Reductive groups roadmap), prove that `X*_F(G)` is a free abelian group of finite rank,
  and that for connected reductive `G`, restriction of `F`-rational characters to the identity
  component of the centre is injective with finite cokernel. For the lattice statement,
  base change to an algebraic closure and restrict to a maximal torus. This restriction is
  injective: characters kill unipotents, and Jordan decomposition and conjugacy of maximal
  tori determine their values on all geometric points. Geometric reducedness then determines
  the character morphism. The character group embeds in the finite-free torus lattice;
  subgroup theory over `ℤ` gives finite freeness. These are owned deductions from
  ReductiveGroups, layers 4, 5 and 7, and the torsion-free API below. [Borel], Lemma 5.9,
  p. 22, supplies only the characteristic-zero finite-cokernel assertion, applied to the
  connected centre; injectivity for connected reductive groups follows from the central
  isogeny with the derived group ([Arthur], §5, p. 24).
  *Needs:* AA.2.1; Tau Ceti
  `TauCeti.CommHopfAlgCat.isMulTorsionFree_geometricCharacterGroup`
  (`CommHopfAlgCat/CharacterLattice/Torsion.lean`, theorem at line 74); ReductiveGroups, layers 4, 5 and 7; Tau
  Ceti `TauCeti.geometricallyReducedCommHopfAlgProperty`,
  `TauCeti.geometricallyConnectedCommHopfAlgProperty`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - `G_m` has lattice `ℤ`, generated by `T`.
  - `G_a` has zero character lattice, although it has dimension one.
  - For `GL₂`, restriction of `det` to the scalar centre is the square character:
    the injective map `ℤ → ℤ` has cokernel `ℤ/2`, rather than being onto.
- **The real vector space `a_G`.** For `G = Spec H` affine algebraic over `F` with `H` finitely
  generated and `G` geometrically connected, define
  `a_G = Hom_ℤ(Additive X*_F(G), ℝ)`, the finite-dimensional real vector space
  `a_G`, with scalar multiplication on the codomain and the finite-dimensional topology from
  *rational-characters-free*; its dual is `a_G^* = X*_F(G) ⊗_ℤ ℝ` and its complexification
  `a_{G,ℂ}^* = X*_F(G) ⊗ ℂ`. Define the pairing
  `a_G × X*_F(G) → ℝ`, and the linear map `a(φ) : a_G → a_{G′}` given by a
  coordinate Hopf map `φ : H′ → H` by precomposition with character pullback. Prove
  that `finrank ℝ a_G` is the rank of `X*_F(G)`,
  that `a(φ) a χ′ = a (φ χ′)` (the pulled-back character being
  group-like by Mathlib `IsGroupLikeElem.map`), that the map induced by
  the identity coordinate Hopf map is the identity on `a_G`, and that
  for coordinate Hopf maps `φ : H′ → H` and `ψ : H″ → H′`, `a(φ∘ψ) = a(ψ)∘a(φ)`
  ([Arthur], §3, p. 16). Functoriality alone does not fix `a(φ)`: conjugating it by rescalings of
  the spaces `a_G` (by `2` on `a_{G_m}`, by `1` elsewhere) preserves the identity and composition
  laws and breaks the naturality `H_{G′} ∘ φ_𝔸 = a(φ) ∘ H_G` of the Harish-Chandra map for the
  diagonal `G_m → G_m²`. *Needs:* AA.2.1; Mathlib `IsGroupLikeElem.map`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `GL_n` with `n ≥ 1`, the rational character lattice is `ℤ·det` and `a_G` has real
    dimension `1`.
  - For `E = ℚ(i)` and `G = Res_{E/ℚ} G_m`, `finrank a_G = 1`, not `2`.
  - For `SL_n`, the real character space is zero.
  - For the squaring map of `G_m` (coordinate map `T ↦ T²`), `a(φ)` is multiplication by `2` on
    `a_{G_m} ≅ ℝ`.
  - For the diagonal `G_m → G_m²`, the first coordinate character of `G_m²` pulls back to `T`, so
    `a(φ) a` takes the value `a(T)` on it; the functor conjugated by the rescaling
    `2` on `a_{G_m}` and `1` on `a_{G_m²}` satisfies the identity and composition laws and gives `a(T)/2`.

- **The Harish-Chandra map `H_G`.** For `G = Spec H` affine algebraic over `F` with `H` finitely
  generated and `G` geometrically connected, define `H_G`, the continuous
  homomorphism `H_G : AdelicPoints H →* Multiplicative a_G` (an additive map to `a_G`) with
  `⟨H_G(x), χ⟩ = log ‖χ(x)‖` for `χ ∈ X*_F(G)`, where `χ(x) = χ_𝔸(x) ∈ 𝔸_F^×` and `‖·‖` is the
  idele norm `∏_v |·|_v` (Tau Ceti `TauCeti.GlobalNumberFields.ideleNorm`). Prove that
  `⟪H_G x, χ⟫ = Real.log ‖χ x‖`, that `H_G` is continuous,
  that `H_G (diagonal g) = 0` (the product formula),
  that `H_G ∘ φ_𝔸 = a(φ) ∘ H_G`, and
  that `H_G` vanishes on every compact subgroup ([Arthur], §3,
  p. 16). *Needs:* AA.2.1; AA.1.3; AA.1.4; GlobalNumberFields, layer 6; Tau Ceti
  `TauCeti.GlobalNumberFields.normalizedAbsValue`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G = G_m`, `H_G` is the logarithm of the idele norm.
  - `H_G` is not computed from the archimedean component alone: for `F = ℚ`, the ideles `1`
    and (`p` at the place `p`, `1` elsewhere) have the same archimedean component but norms `1`
    and `p⁻¹`.
  - For `SL_n`, every value of `H_G` is `1` in the multiplicative type tag, hence `0` in `a_G`.
  - The actual Hopf algebra `ℚ[ℤ^(ℕ)] = AddMonoidAlgebra ℚ (ℕ →₀ ℤ)` is not finite type,
    and its `H_G` is not continuous for the specified module topology.
    Give the `n`th generator the positive archimedean value
    `exp 1`, every other generator value `1`, and all finite values `1`. These adelic points
    tend to the identity because every polynomial uses finitely many generators. Their
    logarithms are the coordinate vectors `e_n`. A linear functional on the character dual
    sending every `e_n` to `1` extends from their span and is continuous for `moduleTopology`,
    so these logarithms do not tend to zero. This is a failure on a specified Hopf carrier,
    not a conclusion inferred merely from infinite dimension. The topology fact is
    Mathlib `IsModuleTopology.continuous_of_linearMap`
    (`Topology/Algebra/Module/ModuleTopology.lean`).

- **`H_G` vanishes on rational points.** For `G = Spec H` affine algebraic over `F` with `H`
  finitely generated, prove `H_G(g) = 0` for `g ∈ G(F)` ([Arthur], §3, p. 16). *Needs:* AA.2.1; Tau
  Ceti `TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_eq_one`; Mathlib
  `NumberField.prod_abs_eq_one`.
  *Lean:* none; specified in the README only.
- **The norm-one subgroup `G(𝔸)^1`.** For `G = Spec H` affine algebraic over `F` with `H` finitely
  generated and `G` geometrically connected, define `normOne`,
  `normOne H = ker H_G`, so that
  `G(𝔸_F)^1 = ker H_G = ⋂_{χ ∈ X*_F(G)} ker ‖χ‖`. Prove that `normOne` is closed,
  that it is normal, that `diagonal g ∈ normOne`,
  that `x ∈ normOne` iff `‖χ x‖ = 1` for every rational character `χ`,
  and that if `X*_F(G) = 0` then `normOne = ⊤`; it
  is a closed normal subgroup containing `G(F)`, every compact subgroup and the commutator
  subgroup ([Arthur], §3, p. 16; [Borel], §5.8, p. 22). *Needs:* AA.2.1.
  *Lean:* `normOne` (the intersection of the rational-character norm kernels).

  **Checks.**
  - For `G_m`, `normOne` is the kernel of the idele norm of GlobalNumberFields layer 6; its image
    in the idele class group is that layer's `IdeleClassGroup.normOne`.
  - `normOne` is not `G(F_∞)^1 × G(𝔸_f)`: for `GL_1(𝔸_ℚ)` the idele (`p_∞ = p`, `p_p = p`, `1`
    elsewhere) has norm `1` but its archimedean component has `|p|_∞ ≠ 1`.
  - For `SL₂`, the norm-one subgroup is the full adelic group.

- **The split component `A_G`.** For a connected reductive group `G` over `F`, let
  `G₁ = Res_{F/ℚ} G`; `A_G` is the largest `ℚ`-split torus in the centre of `G₁`. Define
  the subgroup `A_G(ℝ)^0` of `AdelicPoints H` (supported at the archimedean
  places), the identity component of the real points of `A_G` inside
  `G₁(ℝ) = G(F ⊗ ℝ) = G(F_∞) ⊂ G(𝔸_F)`, isomorphic to `(ℝ_{>0})^k` with `k = rank X*_F(G)`. Prove
  that `H_G` restricts to an isomorphism of topological groups
  `A_G(ℝ)^0 ≃ a_G`, that `A_G(ℝ)^0` is central in `G(𝔸)`, and
  that `A_G(ℝ)^0 ∩ G(𝔸)^1 = {1}` ([Arthur], §3, pp. 15–16; [Borel],
  §1.5, Proposition, p. 8). These clauses do not determine the subgroup. For `G = G_m × T¹` over
  `ℚ`, with `T¹` the norm-one torus of a real quadratic field (anisotropic over `ℚ`, split over
  `ℝ`), the graph `{(t, φ(t))}` of a nontrivial homomorphism `φ : ℝ_{>0} → T¹(ℝ)^0` is central,
  archimedean, meets `G(𝔸)^1` trivially and is carried isomorphically onto `a_G` by `H_G`, but it is
  not `A_G(ℝ)^0 = ℝ_{>0} × {1}`. The defining clause: if the Hopf ideal `I` cuts out the maximal
  central `F`-split torus `S` of `G`, then `A_G(ℝ)^0` consists of the archimedean points of `S` at
  which every character of `S` takes one positive real value `t` at all archimedean places
  (the maximal `ℚ`-split torus of `Res_{F/ℚ} S` has the real points of `S` with real scalar
  character values). For `G_m` this is the group of positive reals embedded diagonally at the
  archimedean places, `AdelicExamples.GL1.posRealsDiag` (AA.5.1). *Needs:* AA.2.1;
  AA.1.4; AA.1.3; Tau Ceti `TauCeti.HopfIdeal.IsCentral`, `TauCeti.splitTorusCommHopfAlgProperty`.
  *Lean:* `AdelicExamples.GL1.posRealsDiag` for `G_m`; the general target is specified in the README.

  **Checks.**
  - For `GL_n` with `n ≥ 1`, `a_G` is one-dimensional and `A_G(ℝ)^0` (the positive real
    scalars at `∞` for `F = ℚ`) is homeomorphic to `ℝ`; `GL₀` is trivial and its split
    component is a point.
  - For `G_m` over a number field `F`, `a_G` and `A_G(ℝ)^0` are one-dimensional, whereas
    `(F ⊗ ℝ)^×_{>0}` has dimension `r₁ + r₂`: for `F` real quadratic the anti-diagonal direction
    is not split over `ℚ`.
  - For a connected reductive group with no rational characters, the split component is trivial.
  - In a real quadratic field (exactly two infinite places, both real), the idele with infinite
    components `2` and `1/2` and finite component `1` has norm `1` and lies outside
    `A_G(ℝ)^0`: its character value is not a
    scalar. This tests the subgroup, not just its dimension; the one-place subgroup
    `{(t, 1)}`, which passes the group-theoretic clauses, fails the defining clause.

- **`H_G` on the split centre.** (*log-height-split-centre-iso*) For a connected reductive group
  `G` over `F`, prove that the restriction of `H_G` to `A_G(ℝ)^0` is an isomorphism of
  topological groups onto `a_G`; in particular `H_G` is surjective ([Arthur], (5.1), p. 24).
  *Needs:* AA.2.1.
  *Lean:* none; specified in the README only.
- **`G(𝔸) = G(𝔸)^1 × A_G(ℝ)^0`.** (*split-centre-decomposition*) For a connected reductive group
  `G` over `F`, prove that multiplication `G(𝔸_F)^1 × A_G(ℝ)^0 → G(𝔸_F)` is an isomorphism of
  topological groups ([Arthur], §3, p. 16). *Needs:* AA.2.1.
  *Lean:* none; specified in the README only.
- **Two normalizations of the quotient.** (*quotient-norm-one-comparison*) For a connected
  reductive group `G` over `F`, prove that the inclusion `G(𝔸_F)^1 → G(𝔸_F)` induces a
  homeomorphism `G(F)\G(𝔸_F)^1 ≃ G(F)\G(𝔸_F)/A_G(ℝ)^0`, equivariant for `G(𝔸_F)^1` acting on the
  right. It is a theorem, not a definitional identity, and it fails if `A_G(ℝ)^0` is replaced by
  a larger central subgroup such as `Z(F_∞)^0` ([Arthur], §6, p. 30). *Needs:* AA.2.1; AA.1.3.
  *Lean:* none; specified in the README only.


  **Checks.**
  - The identity norm-one class maps to the identity split quotient class.
  - For `x ∈ G(𝔸)^1` and `a ∈ A_G(ℝ)^0`, the representatives `x` and `xa` give the same image.
  - Over a real quadratic field, the `(2,1/2)` idele with finite part `1` is nontrivial modulo
    rational points in the norm-one quotient, but becomes trivial after quotienting by the
    entire infinite centre.

### 2.2 Parabolic modulus and homogeneous integration

- **Modulus character of a parabolic.** For a finite-type affine `F`-group `P` with
  finite-dimensional identity cotangent space, define its modulus as the idele
  norm of the determinant of its adjoint action on the scalar extension of its Lie algebra
  to `𝔸_F`. In particular, for a parabolic `P = M_P N_P` of a connected reductive group,
  the Levi adjoint determinant is one, so this is
  `δ_P(p) = ‖det(Ad(p) | Lie N_P)‖`. The determinant is the unit-valued determinant of
  `Derivation.adjointAction`, not an arbitrary character supplied as data. Prove
  that it takes the value `1` on rational points by the product formula, and
  that it is identically `1` when `P` itself is connected reductive
  ([Arthur], §5, p. 25). *Needs:* AA.2.1; Tau Ceti `Derivation.adjointAction`;
  Mathlib `LinearEquiv.det`; the idele norm of GlobalNumberFields.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The trivial group has modulus `1`.
  - `G_m` has modulus `1` on every idele; the modulus is not the tautological character.
  - On `O(GL₂)/(X₁₀)`, with finite components the identity, the real matrices `diag(2,1)`
    and `diag(1,2)` have moduli `2` and `1/2`, but both ambient determinants have norm `2`.
- **Modular function of `P(𝔸)`.** For a parabolic `P` of a connected reductive `G` over a number
  field `F`, prove that Mathlib's modular character (`map (·p) μ_l = Δ(p) μ_l`) on `P(𝔸_F)` is
  `δ_P`; with mutually inversion-normalized left and right Haar measures,
  `dμ_l(p) = δ_P(p)⁻¹ dμ_r(p)`. For a proper parabolic `δ_P` is nontrivial; for `P = G` it is `1`
  ([Arthur], §5, p. 25). The statement holds for every
  finite-type `F`-group with finite-dimensional identity cotangent space: Mathlib's modular
  character of `P(𝔸_F)` is the modulus, the idele norm of the adjoint determinant. For the upper
  and lower Borel subgroups of `GL₂` over a number field this is the Borel modulus of
  AnalyticNumberTheoryPartII §5.3l.
  *Needs:* AA.2.2; AA.1.5; AA.1.3; Tau Ceti `TauCeti.Cocharacter.leviDecompositionMulEquiv`;
  Mathlib `MeasureTheory.Measure.modularCharacter`; AA.0.3;
  ReductiveGroupsPartII RG2.4, *parabolic-adjoint-determinant*.
  *Lean:* none; specified in the README only.

  The nonarchimedean inputs are ReductiveGroupsPartII RG2.4
  `LocalIntegration.modularCharacter_eq_adjointModulus` for the general adjoint determinant,
  and RG2.4 *parabolic-adjoint-determinant* for the algebraic comparison
  `det(Ad(p)|Lie P) = det(Ad(p)|Lie N)`, with the supplier contract above.
  AA owns the existence of points supported at a single finite place and their modulus: a point
  supported at a finite place has exactly the local adjoint modulus after scalar extension.
  Multiplication gives the finite-support product comparison; continuity and the integral
  compact-open subgroups give the restricted-product statement. Archimedean factors use
  the real/complex analytic change of variables. SR consumes the RG2 theorem directly
  and changes coefficients under its residue-cardinality invertibility hypotheses.
  No square root occurs here; a choice of square root belongs to normalized induction.

  **Checks.**
  - In the upper and the lower Borel of `GL₂`, put `diag(3,1)`
    at a residue-cardinality-three place of `ℚ`, with every other coordinate the identity:
    the adelic moduli are `1/3` and `3`. In general a point supported at one place
    has the local Haar modular character after base change. RG2's Checks for RG2.4
    *iwasawa-integration-and-unimodularity* (over `ℚ₃` and `𝔽₃((t))`, upper and lower Borel)
    check these same local numbers in both characteristics.

  - For the upper triangular Borel of `GL₂/ℚ`, the real point `diag(2, 1)` has modular character
    `2`, not `1/2`: right translation by it doubles left Haar
    measure, as `(a, x) ↦ (2a, x)` does for `da dx/a²` in the coordinates `n(x) diag(a, 1)`.
  - For `P = G`, the unipotent radical is trivial and both adjoint determinants are `1`;
    the adelic modular character is trivial.
- **Compact sets lift to a closed homogeneous quotient.** For a second countable locally compact
  Hausdorff topological group `G` and a closed subgroup `H ≤ G` acting by left multiplication,
  let `H\G` be the orbit space `MulAction.orbitRel.Quotient H G` with the quotient topology and
  `q : G → H\G` the projection. That `H\G` is Hausdorff, locally compact and second countable
  and that `q` is open is the supplier contract *Homogeneous quotient topology*. Prove that over
  each compact subset `C ⊆ H\G` there is a compact `D ⊆ G` with `C ⊆ q(D)`. This is this
  roadmap's deduction: every `g ∈ G` has a compact neighbourhood `N_g`, and `q(interior N_g)` is
  an open neighbourhood of `q(g)` because `q` is open; as `q` is surjective these sets cover `C`,
  finitely many of them suffice, and `D` is the union of the corresponding `N_g`.
  *Needs:* Mathlib `isOpenMap_quotient_mk'_mul`,
  `WeaklyLocallyCompactSpace.exists_compact_mem_nhds`, `IsCompact.elim_finite_subcover`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `H = {1}`, `q` is the identity and `D = C` works.
  - For `G = ℝ` and `H = ℤ`, `H\G` is the circle and `D = [0, 1]` lies over all of it; for
    `H = G` the quotient is a point and any nonempty compact `D` works.
  - Openness of `q` is used: the map `ℝ_d → ℝ` from the reals with the discrete topology is a
    continuous surjection of locally compact groups, but its compact sets are finite and their
    images never contain `[0, 1]`.
- **Invariant measure on a coset space.** (*quotient-measure*) For `G` a second countable
  locally compact Hausdorff group, `H ≤ G` a closed subgroup with `Δ_G` restricted to `H` equal
  to `Δ_H`, and right Haar measures `dg`, `dh` on the Borel sigma algebras, let `dġ` be the
  quotient measure on the right coset space `H\G` of AnalyticNumberTheoryPartII §5.3k, with its
  integration formula, its extensions to nonnegative Borel and to integrable functions, its
  scaling in `dh` and its composition in stages. Prove that every `G`-invariant Radon measure on
  `H\G` is a scalar multiple of `dġ` ([Platonov–Rapinchuk–Rapinchuk], Theorem 3.64, pp. 189–190;
  use inversion to pass from the book's left action on `G/H` to our right action on `H\G`). For a
  discrete subgroup whose quotient carries a nonzero finite invariant measure, carried to `G/Γ` by
  the inversion below, the normalized form of this uniqueness is ProbabilisticAndMetricNumberTheory
  §4.9a (`lattice_invariant_probability_unique`). *Needs:* AnalyticNumberTheoryPartII §5.3k;
  AA.2.2; Mathlib `MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported`,
  `MeasureTheory.Measure.isMulLeftInvariant_eq_smul`.
  *Lean:* none here; AnalyticNumberTheoryPartII states the existence and uniqueness of `dġ` as
  `TauCetiRoadmap.AnalyticNumberTheoryPartII.exists_unique_quotientMeasure`.

  **Checks.**
  - The source quotient carries its Borel sigma algebra. On a two-point discrete space, the
    identity from the trivial sigma algebra to the full sigma algebra is not measurable; an
    arbitrary measurable-space instance does not suffice.
  - For `H = ⊥` with its normalized counting measure, the quotient measure transported to `G`
    equals `dg`.
  - For `G = SL_2(ℝ)` and `H` its upper triangular Borel, `Δ_G|_H ≠ Δ_H`; the canonical
    homogeneous quotient `ℙ¹(ℝ)` has no nonzero invariant Radon measure.

- **Inversion between left and right quotient conventions.** For any topological group `G` and
  subgroup `H`, define the homeomorphism `H\G ≃ₜ G/H` by `Hg ↦ g⁻¹H`. For a countable discrete
  subgroup `Γ` of a second countable locally compact Hausdorff unimodular group it is the
  inversion of AnalyticNumberTheoryPartII §5.3k, which carries the quotient measure and the
  unfolding of the left convention to those of Mathlib's right `Γ.op`-orbit convention.
  *Needs:* AnalyticNumberTheoryPartII §5.3k.
  *Lean:* none; specified in the README only.

### 2.3 Rational quotients

- **Borel fundamental domains for countable discrete subgroups.** For a countable discrete
  subgroup of a second countable locally compact Hausdorff group, use
  `MeasureTheory.Measure.exists_isFundamentalDomain_of_properlyDiscontinuousSMul`
  (`TauCeti/MeasureTheory/Group/ProperlyDiscontinuous.lean`). Translation is free, so its
  free-locus hypothesis is automatic. With the Borel sigma algebra, the supplied measurable
  domain is Borel. The construction by first occurrence in a countable cover meets every orbit.
  *Lean:* none; specified in the README only.
- **Finite covolume forces unimodularity.** (*finite-covolume-unimodular*) Let `T` be a second
  countable locally compact Hausdorff group, `μ` a left Haar measure on its Borel sigma algebra
  (regular, since `T` is σ-compact and metrizable: Mathlib
  `MeasureTheory.Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure`) and `Λ ≤ T` a
  discrete subgroup acting on `T` by left multiplication. Suppose that some
  measurable fundamental domain `D` of this action has `μ(D) < ∞`; this holds whenever `Λ\T` is
  compact. Prove that `T` is unimodular: Mathlib's modular character `Δ_T` is identically `1`.
  Consequently `μ` is also right invariant, `Λ` is closed in `T` (a discrete subgroup of a
  Hausdorff group: Mathlib `Subgroup.isClosed_of_discreteTopology`), and `Δ_T` restricted to `Λ`
  equals `Δ_Λ = 1` (the counting measure of the discrete group `Λ` is invariant on both sides).
  So *quotient-measure* (AA.2.2) applies to `Λ ≤ T` with `dg = μ` and `dh` the counting measure
  on `Λ`, and gives a `T`-invariant measure `dġ` on `Λ\T` of total mass `μ(D)`: the integration
  formula of AnalyticNumberTheoryPartII §5.3k for the nonnegative Borel function `1_D` has inner
  sum `Σ_λ 1_D(λt)`, which equals `1` off a `Λ`-invariant `μ`-null set, and the image of such a
  set in `Λ\T` is `dġ`-null by the same formula.
  This is this roadmap's deduction; [Witte Morris], Proposition 4.1.18, pp. 46–47, argues through
  a strict fundamental domain in the same way, for Lie groups and for lattices that carry a
  finite invariant measure by definition (Definition 4.1.16, p. 46). `Λ` is countable,
  being discrete in a second countable space, so countably many translates `λD` cover `T` and
  `μ(D) > 0`. For `t ∈ T`, right multiplication by `t` commutes with the left `Λ`-action and
  preserves `μ`-null sets, so `Dt` is again a fundamental domain and has the measure of `D`; right
  translation also gives `μ(Dt) = Δ_T(t)⁻¹ μ(D)`, and `0 < μ(D) < ∞` forces `Δ_T(t) = 1`. When
  `Λ\T` is compact, *Compact sets lift to a closed homogeneous quotient* (AA.2.2) gives a compact
  `K ⊆ T` with `ΛK = T`, and the Borel fundamental domain `D` of *Borel fundamental domains for
  countable discrete subgroups* satisfies `μ(D) ≤ Σ_λ μ(λK ∩ D) = μ(K) < ∞`.
  *Needs:* AA.2.2 (*Compact sets lift to a closed homogeneous quotient*; *quotient-measure*, for
  the invariant measure on `Λ\T`); AnalyticNumberTheoryPartII §5.3k (the integration formula for
  nonnegative Borel functions, for its total mass `μ(D)`); AA.2.3 (*Borel
  fundamental domains for countable discrete subgroups*); Mathlib
  `Subgroup.isClosed_of_discreteTopology` (closedness of `Λ`, which both AA.2.2 targets assume),
  `MeasureTheory.Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure`,
  `MeasureTheory.Measure.modularCharacter`,
  `MeasureTheory.IsFundamentalDomain.measure_ne_zero`,
  `MeasureTheory.IsFundamentalDomain.image_of_equiv`, `MeasureTheory.IsFundamentalDomain.measure_eq`,
  `MeasureTheory.IsFundamentalDomain.measure_eq_tsum`; Tau Ceti
  `MeasureTheory.Measure.quasiMeasurePreserving_mul_right_of_regular`,
  `MeasureTheory.Measure.measure_preimage_mul_right_eq_modularCharacter_mul_of_regular`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `ℤ ≤ ℝ` and `D = [0, 1)`, every right translate `[t, t + 1)` is again a fundamental
    domain of Lebesgue measure `1`, and `Δ = 1`.
  - A nonabelian case: in the Heisenberg group of matrices `[[1, x, z], [0, 1, y], [0, 0, 1]]`
    with Haar measure `dx dy dz`, the integral points act on the left by
    `(a, b, c)·(x, y, z) = (a + x, b + y, c + z + a y)`, and `[0, 1)³` is a fundamental domain
    of measure `1`; the group is unimodular, as it must be.
  - Negative control: in the `ax + b` group `{[[a, b], [0, 1]] : a > 0}` with left Haar measure
    `da db/a²`, `Λ` generated by `(2, 0)` acts by `(a, b) ↦ (2a, 2b)`, the strip `[1, 2) × ℝ` is a
    fundamental domain of mass `∫_1^2 ∫_ℝ db da/a² = ∞`, and `Λ\T ≅ (ℝ_{>0}/2^ℤ) × ℝ` through
    `(a, b) ↦ (a mod 2^ℤ, b/a)` is not compact. Here `Δ(2, 0) = 2`, so the finiteness
    hypothesis cannot be dropped.
  - The direction of the scaling: in the same group `[1, 2) × [0, 1)` has mass `1/2` and its right
    translate by `(2, 0)` is `[2, 4) × [0, 1)`, of mass `1/4 = Δ(2, 0)⁻¹ · 1/2`.
  - The hypothesis is sufficient, not necessary: for `Λ = 1` and `T = ℝ` every fundamental
    domain is `ℝ` up to a null set, of infinite measure, although `ℝ` is unimodular; for `Λ = 1`
    and compact `T` it is `T` up to a null set, and the statement is the unimodularity of compact
    groups.
  - The normalization of the total mass: in the finite group `T = S₃` with counting measure `μ`
    and `Λ = A₃`, the set `D = {1, (12)}` meets each of the two cosets `Λt` once, so `μ(D) = 2`.
    With the counting measure on `Λ` the integration formula for `f = 1` reads `6 = 3 · dġ(Λ\T)`,
    giving total mass `2 = μ(D)`; the normalized counting measure on `Λ` would give `6`.
- **Fundamental domains for rational points.** For `G = Spec H` affine algebraic over `F` with
  `H` finitely generated, prove that `G(F)` acting on `G(𝔸_F)` (or `G(𝔸_F)^1`) by left
  translation admits a Borel fundamental domain for left Haar measure. When the ambient group
  is unimodular — for instance `G` connected reductive, by AA.1.5 and *split-centre-decomposition* —
  prove that the quotient measure on
  `G(F)\G(𝔸_F)` equals the pushforward of the restriction of Haar measure to any measurable
  fundamental domain, independently of the choice (existence is the preceding Tau Ceti supplier;
  the quotient-measure identity is Mathlib's
  `IsFundamentalDomain.quotientMeasure_eq`, with unimodularity identifying the left and right
  Haar conventions). *Needs:*
  AA.1.3; AA.1.2; Mathlib `MeasureTheory.IsFundamentalDomain.quotientMeasure_eq`,
  `MeasureTheory.QuotientMeasureEqMeasurePreimage`; AA.2.2; AA.2.3.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_a/ℚ`, `[0,1) × ∏ ℤ_p` is a fundamental domain.
  - For the trivial group, the singleton is a fundamental domain.
  - For `G_m/ℚ`, a Borel fundamental domain exists despite the infinite volume of the full quotient.

- **The measure on the automorphic quotient.** For connected reductive `G` with a Haar measure
  `dx` on `G(𝔸_F)` and Lebesgue measure on `a_G` (normalized by the lattice dual to `X*_F(G)`),
  define the measure on `[G]^1 = G(F)\G(𝔸_F)^1` attached to `dx`:
  the quotient (*quotient-measure*) of the measure on `G(𝔸)^1` induced via
  *split-centre-decomposition*; and its transport to
  `G(F)A_G(ℝ)^0\G(𝔸_F)` by *quotient-norm-one-comparison*. Prove
  right `G(𝔸)^1`-invariance for ordinary translation `[x]·g := [xg]` with
  `x,g ∈ G(𝔸)^1`. This action satisfies `([x]·g)·h = [x]·(gh)`; in Lean it is a left action
  of the opposite group `G(𝔸)^1ᵐᵒᵖ`. A multiplier with `H_G(g) ≠ 0` does not preserve the
  carrier, since `H_G(xg) = H_G(g)` for norm-one `x`. Prove
  that scaling `dx` by `c` scales the quotient measure by `c`, and the
  normalization: with `λ` the Haar measure on `a_G` giving
  the fundamental domains of the integral lattice `Hom(X*_F(G), ℤ)` mass one, a
  measurable `A ⊆ G(𝔸)^1` meeting each `G(F)`-orbit at most once and a measurable `E ⊆ a_G`
  satisfy `dx(A · (H_G|_{A_G(ℝ)^0})⁻¹(E)) = vol([A]) · λ(E)` ([Borel], Theorem 5.8, p. 22;
  [Arthur], §3, p. 16).
  Invariance and linearity in `dx` also hold for `c(G) · vol` with a constant depending only on
  `G`; the normalization fixes the constant. *Needs:* AA.2.1; AA.2.2; AA.2.3; AA.1.5; AA.1.3
  (*Rational points are discrete in the full adeles*: `G(F)` is discrete and closed in `G(𝔸_F)`,
  hence in the closed subgroup `G(𝔸_F)^1` containing it, as *quotient-measure* requires).
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G` without rational characters (for instance semisimple `G`), `G(𝔸)^1 = G(𝔸)`, so the
    measure lives on `G(F)\G(𝔸)`.
  - For `GL_1`, the norm-one quotient has finite volume while the split component `ℝ_{>0}` is
    not compact, so `ℚ^×\𝔸^×` has infinite volume.
  - The idele `u_∞ = −1`, `u_p = 1` for every finite prime has norm one and is not principal:
    a rational element with all finite components `1` must be `1`, whose real component is `1`.
    Thus `[1]·u ≠ [1]`.
  - The positive split-central idele `g_∞ = 2`, `g_p = 1` has logarithmic height `log 2 ≠ 0`;
    ordinary translation by it leaves the norm-one carrier.
  - The lattice condition fixes the scale of `λ`: doubling `λ` gives a fundamental domain mass
    `2`. Over a quadratic field the positive scalar `t` has
    `H_G(t) = 2 log t`, so `λ` corresponds to `2 dt/t` on `A_{G_m}(ℝ)^0`, not `dt/t`.

### 2.4 Gauge forms and Tamagawa normalization

- **Invariant top-degree forms.** For a field `k` and a smooth affine algebraic group `G` of
  dimension `d` over `k` with finite-type coordinate Hopf algebra `H`, derive finite
  dimensionality of its identity cotangent space. For any commutative Hopf algebra whose
  identity cotangent space is finite-dimensional, define `ω_G`, with `d` the cotangent
  dimension, as the top exterior-power line `ω_G = ∧^d_k (𝔪_ε/𝔪_ε²)` of the cotangent
  module `(ker ε)/(ker ε)²` at the
  identity, the space of left-invariant top-degree differential forms; a gauge form is a nonzero
  vector in it. Prove `dim_k ω_G = 1`,
  that `ω_G` commutes with base change `k → k′`, through the canonical
  map `c ⊗ (dh₁ ∧ ⋯ ∧ dh_d) ↦ c • (d(1 ⊗ h₁) ∧ ⋯ ∧ d(1 ⊗ h_d))`
  (both sides are lines, so a linear equivalence alone could be any rescaling of it), and
  that right pullback by `g` acts on the left-invariant top-form line by
  `det(Ad(g))⁻¹` ([Rosengarten], §1.1, pp. 2–3). *Needs:* Tau Ceti `TauCeti.Bialgebra.CotangentSpace`,
  `Derivation.adjointPointRepresentation`; Mathlib `Ideal.Cotangent`, `Bialgebra.counitAlgHom`,
  `exteriorPower.ιMulti`; Tau Ceti `Derivation.adjointAction`; Mathlib `Module.evalEquiv`,
  `TensorProduct.lid`, `exteriorPower.map`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_m` the cotangent space at `1` is one-dimensional, spanned by the class of `T − 1`, so
    `ω_G` is spanned by `dT/T`.
  - For the upper triangular Borel of `GL_2`, right pullback by `diag(a,d)` multiplies a
    left-invariant gauge form by `(a/d)⁻¹`; for `a/d ≠ 1` it is not invariant.
  - For the trivial group, the degree-zero exterior power has dimension `1`, so the top-form line is the scalar field.
  - The canonical degree-zero identification sends the empty wedge to `1`
    and sends twice it to `2`. Over `ℚ`, these fixed forms have real absolute values `1`, `2`
    and 2-adic absolute values `1`, `1/2`. Over a finite extension `E/ℚ`, the empty-basis
    form with value `a` restricts with scalar `Algebra.norm ℚ a`.
  - The infinite torus `ℚ[ℕ →₀ ℤ]` has independent cotangent classes `T_i − 1` at every
    index; it fails the finite-dimensional hypothesis and has no `ω_G` in this API.
  - On the concrete Hopf quotient `O(GL₂)/(X₁₀)`, `diag(2,1)` has adjoint determinant `2`,
    cotangent determinant `1/2` and right pullback `ω ↦ (1/2)ω`.
  - `diag(1,2)` reverses these factors: `1/2`, `2` and `ω ↦ 2ω`.
    Thus pullback uses the inverse determinant.
  - The upper unipotent `[[1,1],[0,1]]` has both determinants `1` and fixes every invariant
    top form. These examples also check the adjoint action and the right action on the
    cotangent space of the named group, using the identity cotangent of the quotient Hopf algebra.
  - Along `ℚ → ℝ`, `1 ⊗ dT/T` for `G_m` goes to `d(1 ⊗ T)`, the class of `1 ⊗ T − 1` in the
    identity cotangent space; the rescaled equivalence, twice the base-change map, would send it
    to twice that class.

- **The Haar measure of a gauge form over a local field.** For a nondiscrete locally
  compact field `K` of characteristic zero, a smooth affine algebraic `K`-group `G` of
  dimension `d`, and a nonzero left-invariant top form `ω` defined over `K`, construct
  the measure `|ω|`: in a chart with `ω = f dx₁ ∧ ⋯ ∧ dx_d`, integrate
  `|f|_K` against the product additive Haar measure. Prove chart independence, left
  invariance and the change-of-variables formula. Use `vol(𝒪_K) = 1` at nonarchimedean
  fields, `dx` over `ℝ`, and `2 dx dy` over `ℂ`, with normalized absolute value
  `|z|_ℂ = z̄z`. [Platonov–Rapinchuk–Rapinchuk], Theorem 3.71, p. 196, and its
  construction on pp. 192–196 supply this statement under the standing characteristic-zero
  hypothesis of §3.1, p. 125. Their complex additive measure is `dx dy`; our measure
  is consequently `2^d` times theirs over `ℂ`.

  Prove `|cω| = |c|_K • |ω|` and, for every `g ∈ G(K)`,
  `Measure.map (· * g) |ω| = |det Ad(g)|_K • |ω|`.
  A scalar multiplies a top form once, regardless of `d`: the exponent `d`
  printed in the scalar-rescaling sentence of the proof of Theorem 5.22, p. 315,
  is incompatible with the chart construction and is not used here.
  The latter translation identity is a consequence of change of variables and
  `R_g^*ω = det Ad(g)⁻¹ • ω`; pullback and measure pushforward have reciprocal factors.
  In the nonarchimedean case these statements are made for arbitrary characteristic-zero
  nonarchimedean local fields with a specified valuation relation and a finite-type coordinate
  Hopf algebra. For a number field `F`, finite `v` and `G/F`, the local measure `|ω|_v` is
  the specialization to the scalar extension of `ω` to `F_v`;
  prove that it agrees with the local-field construction through the point adjunction, and that it
  is a Haar measure, scales by `|c|_v` and satisfies the translation formula (for rational `g`).
  For a finite-type `F`-group over the number
  field `F`, the archimedean product
  `∏_{w|∞} |ω|_w` on `G(F ⊗ ℝ)` is a Haar measure, a scalar `c ∈ F` multiplies it by
  `∏_w |c|_w`, squared at complex places, and for `G_a` it is
  `μ_∞`. These clauses determine the measures attached to `G_a` and to `G_m`; for
  a general group the constant is fixed by the chart construction or, at finite places, by
  Weil's formula below for smooth integral models, with `GL_n` as a normalization check.
  The archimedean constant comes from the chart construction. *Needs:* AA.2.4; Tau Ceti
  `TauCeti.PointTopology.instTopologicalSpaceWithConv` (point topology); ReductiveGroupsPartII,
  RG2.0 *smooth-group-analytic-charts*, as specified in the local analytic supplier contract.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_a` with coordinate `T`, the image of `|dT|_v` under `x ↦ x(T)` is the
    standard Haar measure of `F_v` (`𝒪_v` of volume `1`).
  - `|dT/T|_v` on `ℚ_p^×` is not the normalized idele measure of AA.0.4: they differ
    by the factor `1 − p⁻¹ ≠ 1`.
  - For `G_m`, the actual mass of integral units is `1 − q_v⁻¹`, in particular `1/2` when `q_v = 2`.

  - For `G_a/ℂ` and `ω = dz`, the unit square has mass `2`; for `G_a²/ℂ`
    the product square has mass `4`; replacing `2 dx dy` by `dx dy` would give `1` in both cases.
  - The square `[0,2] × [0,2]` has mass `8`, four times the
    unit square's mass. The real segment `[0,1] × {0}` has mass zero.
    Both test the complex coordinate measure itself.

- **Weil's volume formula for integral points.** Let `𝓗` be a smooth affine group scheme of
  relative dimension `d` over `𝒪_v` with residue field `k_v` of order `q_v`, and `ω` a gauge form
  of the generic fibre that extends to a generator of the invariant top forms of `𝓗`. Prove
  `|ω|_v(𝓗(𝒪_v)) = #𝓗(k_v) · q_v^{−d}` ([Gordon], §2.1, equation (1), p. 3). For the standard
  model of `GL_n` and the wedge of the coordinate classes `d(X_ij − δ_ij)` this
  fixes the scale of the local measure on `GL_n`, which the
  scaling and translation clauses leave open. *Needs:* AA.2.4; AA.1.1.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_a/𝒪_v` with `ω = dT`, the formula gives `q_v · q_v⁻¹ = 1`.
  - For `G_m/𝒪_v` with `ω = dT/T`, it gives `(q_v − 1) q_v⁻¹ = 1 − q_v⁻¹`.
  - For `GL₂` at `q_v = 2`, `|ω|_v(GL₂(𝒪_v)) = 6/16 = 3/8`; a measure
    normalized by `vol(GL₂(𝒪_v)) = 1` satisfies the other clauses and gives `1`.
- **Convergence factors from the character module.** (*convergence-factors*) For `G = Spec H`
  affine algebraic over `F` with `H` finitely generated and `G` connected, let
  `X = X*(G_{F̄}) ⊗ ℂ` with its continuous finite-image Galois action. The local Artin
  factor `L_v(X,s) = det(1 − q_v^{−s} Frob_v | X^{I_v})⁻¹` and the global `L`-function `L(X,s)` are
  those of AnalyticNumberTheoryPartI §2.18a for this representation; since `X` is realized over
  `ℚ`, its Brauer continuation gives `(s−1)^r L(X,s)` a finite positive limit at `s = 1`, where
  `r = dim X^Gal`. These are the character-module local factors and leading coefficient of
  the Artin product formula for the Tamagawa measure.
  The split specialization is
  `L_v^split(r,s) = (1 − q_v^{−s})^{−r}` and
  `ρ_F^split(r) = (Res_{s=1} ζ_F)^r`; the split formulas remain
  specializations of the character-module ones.
  A partial Euler product has the full leading coefficient multiplied by the deleted
  factors' inverses at one; restoring those factors recovers the full coefficient.
  *Needs:* Tau Ceti `TauCeti.CommHopfAlgCat.geometricCharacterGroup`,
  `TauCeti.CommHopfAlgCat.instGeometricCharacterGroupGaloisAction`; AA.2.1;
  AnalyticNumberTheoryPartI §2.18a;
  Mathlib `NumberField.dedekindZeta_residue_pos`,
  `NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT`;
  Tau Ceti `TauCeti.dedekindZeta_eulerProduct_hasProd`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - Rank zero gives `L_v^split(0,s) = 1`, including at `s = 1`.
  - For a place of residue cardinality `2`, rank one at `s = 1` gives `2`, as for `G_m`.
  - At the same place rank two gives `4`, as for `G_m²`. This interface applies only to trivial Galois action.
  - `ρ_F^split(0) = 1`;
    `ρ_F^split(1) = Res_{s=1} ζ_F`;
    `ρ_F^split(2)` is the square of that residue.
    The local rank-two factor and double-pole coefficient both use the exponent `2`.

- **Orders of connected reductive groups over finite fields.** For a connected reductive
  group `H/𝔽_q`, choose a Frobenius-stable Borel pair `(B,T)` over the algebraic closure.
  Put `W = W(H,T)`, `N = #Φ⁺` and let `F*` act on `X*(T)`. Prove
  `#H(𝔽_q) = q^N · #T(𝔽_q) · ∑_{w∈W^F} q^{ℓ(w)}` and
  `#T(𝔽_q) = |det(F* − 1 | X*(T) ⊗ ℚ)|`.
  Use absolute Weyl-group length. These are [Dudas–Michel], Proposition 7.12(iii),
  p. 27, and the character-lattice cokernel argument in Proposition 7.14, p. 28;
  the absolute value makes the determinant the lattice index. Build this input here
  from ReductiveGroups, layer 7 (Bruhat decomposition), and ReductiveGroupsPartII,
  RG2.3.7, *lang-theorem*, `Lang.lang_surjective` (Lang's theorem for smooth geometrically
  connected finite-type groups over finite fields).
  *Lean:* none; specified in the README only.

  **Checks.** Split rank one at `q = 2` gives `|2 − 1| = 1`; nonsplit rank one
  gives `|−2 − 1| = 3`, not `−3`.
  For split `SL₂/𝔽₂`, the formula gives `2 · 1 · (1 + 2) = 6`.

- **Absolute convergence of the corrected volumes.** For connected reductive `G` with an
  integral model `𝓗` smooth with connected reductive fibres away from `S` (`𝓗` reductive over
  `𝒪_{F,S}`), prove that the product `∏_{v∉S} λ_v #𝓗(k_v) q_v^{−d}` converges absolutely, and that
  for every such `G` the corrected factors are `1 + O(q_v^{−2})`, with a constant
  independent of `v`; for semisimple `G`, `λ_v = 1`. Derive this from the preceding
  order formula: writing `F* = qθ`, the `q⁻¹` coefficient of the normalized torus
  order is `−tr θ` on `X*(T)`, while the Bruhat sum contributes the trace on the
  simple-root span. The difference is minus the trace on `X*(H)`, cancelled by
  `L_v(X*(G),1)`. Higher coefficients are uniformly bounded by the fixed root datum.
  Sum `q_v⁻²` using the Dedekind zeta Euler product at `2`. This is a derivation,
  not an assertion of [Rosengarten], §3, p. 25. *Needs:* AA.2.4;
  AA.1.1 (reductive models outside finitely many places); ReductiveGroups, layer 7;
  `TauCeti.dedekindZeta_eulerProduct_hasProd`.
  *Lean:* none; specified in the README only.
- **Tamagawa measure.** For `G = Spec H` affine algebraic over `F` with `H` finitely generated,
  `G` smooth connected of dimension `d`, `ρ_G` existing by *convergence-factors*, finite and
  strictly positive, and the product of corrected integral volumes absolutely convergent and
  nonzero, define the Tamagawa measure `τ_G` on `AdelicPoints H`,
  `τ_G = |d_F|^{−d/2} ρ_G⁻¹` times the convergent Haar product of `μ_v = λ_v |ω|_v`. At finite
  `v`, `λ_v = L_v(X*(G_{F̄}) ⊗ ℂ, 1)`, including ramified inertia invariants; at infinite `v`,
  `λ_v = 1`. Use the specified additive normalizations `dx`, `2 dx dy` and `vol(𝒪_v) = 1`.
  Connected reductive groups satisfy the separate convergence target above. If the geometric
  character lattice is zero, `λ_v = ρ_G = 1`, but the gauge integral masses still need the
  convergent-product construction. Prove that `τ_G` is a Haar measure. Prove the Artin product
  formula for every connected reductive group, with the character-module local factors and
  leading coefficient: on a product of finitely many local sets and almost all `𝓗(𝒪_v)`, `τ_G` is
  `|d_F|^{−d/2} ρ_G⁻¹ ∏ λ_v |ω|_v(C_v)`. Its split-character specialization covers groups whose
  geometric characters are all rational (base change of rational characters surjective), where
  `λ_v = L_v^split(r,1)` and `ρ_G = ρ_F^split(r)`, with the
  archimedean factor `∏_{w|∞} |ω|_w`. Prove that for `G_a` the measure is
  `|d_F|^{−1/2} • μ_𝔸`, and prove compatibility with restriction of
  scalars (*tamagawa-restriction-scalars*). The Haar-product construction is
  [Platonov–Rapinchuk–Rapinchuk], proof of Theorem 5.22, p. 315; the canonical
  Artin and scalar-restriction normalizations use the named suppliers in
  *convergence-factors* and AA.2.5. [Gordon], equation (48), p. 32, checks the
  imaginary-quadratic restriction torus, not the general normalization theorem. *Needs:* AA.2.4; AnalyticNumberTheoryPartII §5.3f; AA.0.3;
  AA.0.4.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_a` over `ℚ`, `τ_G` of the `ℚ\𝔸` fundamental domain `[0,1) × ℤ̂` is `1`.
  - For `G_m` the naive product `∏ |dT/T|_p` does not give a nonzero Haar measure on `𝔸^×`: the volumes `1 − p⁻¹`
    have product `0` because `Σ_p 1/p` diverges; `τ_G` uses `λ_v = (1 − q_v⁻¹)⁻¹` and
    `ρ = Res ζ_F`.
  - For the trivial group and any nonzero form, the measure is the unit point mass.
  - For `G_m`, `λ_v · |dT/T|_v(𝒪_v^×) = (1 − q_v⁻¹)⁻¹ (1 − q_v⁻¹) = 1` at every finite place,
    so the integral factors in the split product formula are `1`; with
    `λ_v = 1` their product over all `v` would be `0`.
  - Over an imaginary quadratic field, scaling the form by `2` scales the archimedean factor by
    `|2|_ℂ = 4`; the measure `dx dy` at the complex place
    would also give `4`, but a factor `|c|` instead of `|c|²` would give `2`.

- **Independence of the gauge form.** For `G = Spec H` affine algebraic over `F` with `H`
  finitely generated, prove that `τ_G` does not depend on the gauge form `ω`: replacing `ω` by
  `cω` with `c ∈ F^×` multiplies each `|ω|_v` by `|c|_v`, and `∏_v |c|_v = 1` ([Rosengarten], §1,
  p. 2). *Needs:* AA.2.4; Tau Ceti `TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_eq_one`;
  AA.0.3.
  *Lean:* none; specified in the README only.
- **Corrected volumes for `GL_n` and `SL_n`.** For `n ≥ 1` and the standard models of `GL_n` and `SL_n` over
  `𝒪_F` and their standard gauge forms, prove that at every finite place `v`,
  `λ_v · #GL_n(k_v) q_v^{−n²} = ∏_{i=2}^{n} (1 − q_v^{−i})` with `λ_v = (1 − q_v^{−1})^{−1}`, and
  `#SL_n(k_v) q_v^{−(n²−1)} = ∏_{i=2}^{n} (1 − q_v^{−i})`; both products over `v` converge
  absolutely (derive from the preceding order formula; [Platonov–Rapinchuk–Rapinchuk],
  Example 5.23, p. 316, computes the `SL₂/ℚ` case). *Needs:* AA.2.4.
  *Lean:* none; specified in the README only.
  **Checks.** At `q = 2`, `#GL₂(𝔽₂) = 6`, so the corrected volume is
  `2 · 6/16 = 3/4`. In rank zero the group has one element and dimension zero;
  the GL correction would give `2`, whereas the empty product is `1`. Thus the
  displayed corrected GL formula requires `n ≥ 1`. There is no field of cardinality one.

- **Tamagawa number.** For connected reductive `G`, define the Tamagawa number in `ℝ≥0∞`,
  `τ(G) = vol(G(F)\G(𝔸_F)^1)` for the measure on `G(𝔸)^1` induced by `τ_G` and the Lebesgue
  measure on `a_G` normalized by the lattice `Hom(X*_F(G), ℤ)` (through
  *split-centre-decomposition* and *log-height-split-centre-iso*), with counting measure on
  `G(F)`, as an element of `[0, ∞]`. Prove that `τ(G) > 0` and
  that `τ(Res_{E/F} G) = τ(G)`; its finiteness is
  AA.3.4 ([Rosengarten], §1, p. 3). *Needs:* AA.2.4; AA.2.3; AA.2.1.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For the trivial group `τ = 1`.
  - Replacing the auxiliary gauge form by twice that form leaves `τ(G)` unchanged:
    its local scaling factors have product one.
  - Replacing the Lebesgue measure on `a_G` by twice that measure divides the induced
    norm-one quotient measure by two; the lattice normalization excludes this change.
  - `vol(G_m(F)\G_m(𝔸)) = ∞` because the split component `ℝ_{>0}` is not compact; `τ` uses the
    norm-one quotient.

**Checks.** For the diagonal positive scalar `t` in `G_m/F`, the idele norm is
`t^[F:ℚ]`. At degree two, `t = 2` gives norm `4` and
logarithm `2 log 2`. Consequently the lattice-normalized logarithmic measure is `2 dt/t` in
this case.

### 2.5 Scalar Jacobians and restriction of scalars

The linear measure input in the next target is MassFormula, Layer 2:
for a complete discretely valued field with finite residue field, use its lattice
index and regular-Haar scaling laws, extending integral invertible matrices to
arbitrary invertible matrices by a scalar denominator. Pushforward has inverse
absolute determinant. AA additionally compares the additive measures of a finite
extension and a chosen base-field basis, then handles nonlinear analytic charts,
gauge forms and the global discriminant; these are not supplied by the linear law.

- **Finite-place scalar Jacobian for a chosen basis.** (*restriction-finite-jacobian*) For
  `E/F` a finite extension of number fields of degree `n`, `v` a finite place of `F`, `β` an
  `F`-basis of `E` read as `β : F_v^n ≃ E ⊗ F_v ≅ ∏_{w|v} E_w`, and Haar measures on `F_v` and
  every `E_w` giving the valuation rings volume `1`, let `L_{β,v} = ∑_j 𝒪_v β_j`. Prove
  `j_{β,v} = vol_{∏ E_w}(L_{β,v})⁻¹`; in particular `j_{β,v} = 1` when `β` is an `𝒪_v`-basis of
  `∏_{w|v} 𝒪_w`. Derive this from uniqueness of additive Haar measure
  ([Platonov–Rapinchuk–Rapinchuk], Theorem 3.60, p. 186): the basis map sends the
  unit box of mass one to `L_{β,v}`, which fixes the reciprocal factor. *Needs:* AA.0.1; AA.1.4.
  *Lean:* none; specified in the README only.
- **Archimedean scalar Jacobian for a chosen basis.** (*restriction-infinite-jacobian*) For
  `E/F` a finite extension of number fields of degree `n`, `v` an infinite place of `F`, and `β`
  an `F`-basis of `E` read as the real-linear map `F_v^n → E ⊗ F_v ≅ ℝ^a × ℂ^b` (`F_v = ℝ`) or
  `ℂ^n` (`F_v = ℂ`), with measures `dx` on `ℝ` and `2 dx dy` on `ℂ` on both sides: if `F_v = ℝ`
  and `E ⊗ F_v = ℝ^a × ℂ^b`, let `D_{β,v}` be the real determinant of the basis map in real and
  imaginary coordinates and prove `j_{β,v} = 2^{−b} |D_{β,v}|⁻¹`; if `F_v = ℂ`, prove
  `j_{β,v} = |det_ℂ β|^{−2}`. This is the ordinary real change-of-variables
  calculation in the chart construction preceding [Platonov–Rapinchuk–Rapinchuk],
  Theorem 3.71, pp. 192–196, with the `2 dx dy` convention above: the target has
  `b` extra factors of two in the real-place case; at a complex place both sides
  have `n` such factors and they cancel.
  *Needs:* AA.0.4; AA.1.4.
  *Lean:* none; specified in the README only.
- **Global scalar Jacobian and absolute discriminants.** For `E/F` a finite extension of number
  fields of degree `n`, an `F`-basis `β` of `E`, `j_{β,v}` as defined in
  *restriction-finite-jacobian* and *restriction-infinite-jacobian*, and `d ≥ 0`, prove that the
  positive factors `j_{β,v}` equal `1` at almost all finite `v` and that
  `∏_v j_{β,v} = |d_F|^{[E:F]/2} |d_E|^{−1/2}`; thus `|d_F|^{−nd/2} ∏_v j_{β,v}^d = |d_E|^{−d/2}`.
  This global product formula is deduced from the two local Jacobians.
  Use `NumberField.discr_eq_of_integralBasis` to identify the integral trace
  determinant, `Algebra.discr_of_matrix_vecMul` for the square of a basis-change
  determinant, and `AddSubgroup.index_eq_natAbs_det` on global `ℤ`-lattices
  after clearing denominators. Decompose their finite quotient into its primary
  parts to obtain the local lattice indices; no local integer ring is assumed
  finite over `ℤ`. At real places the embedding determinant has
  the factor `2^b` already present in the complex Haar normalization. Multiply
  these equalities and use
  `TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_eq_one` on the nonzero
  basis-change determinant to remove the choice of basis. Thus no arbitrary
  basis is assumed integral at every place. This is an owned deduction from
  these exact APIs, not a generalization of the quadratic-torus calculation.
  *Needs:* the preceding finite and infinite Jacobians; NumberFieldArithmetic,
  layer 4; the exact trace, index and product-formula suppliers above.
  *Lean:* none; specified in the README only.

- **Gauge forms under restriction of scalars.** For a finite extension of number fields `E/F`,
  a smooth connected affine `E`-group `G_E` of dimension `d ≥ 0` and a gauge form `ω_E`, choose
  an `F`-basis `β` of `E` and any `E`-basis `e_1, …, e_d` of `Lie(G_E)`. Put
  `a = ω_E(e_1, …, e_d) ∈ E^×`. Define the invariant `F`-top form `ω_β` by
  `ω_β((β_j e_i)_{i,j}) = N_{E/F}(a)`, ordering first by `i`, then by `j`.
  A change of `E`-basis by `M` multiplies `a` by `det_E M` and the restricted basis determinant
  by `N_{E/F}(det_E M)` (`LinearMap.det_restrictScalars`), so the form is independent of `e`.
  Scaling `ω_E` by `c ∈ E^×` scales `ω_β` by `N_{E/F}(c)`. In dimension zero the empty basis
  gives `a = ω_E ∈ E^×` and `ω_β = N_{E/F}(ω_E)` in the degree-zero exterior-power line.
  At `v`, transport `|ω_β|_v` to `G_E(∏_{w|v} E_w)` and prove that it equals
  `j_{β,v}^d ∏_{w|v} |ω_E|_w`, where `j_{β,v}` is defined by
  `(β-coordinates)_* μ_{F_v}^{[E:F]} = j_{β,v} ∏_{w|v} μ_{E_w}`. It depends on `β` and is not an
  unspecified square root of a local discriminant. This is a chartwise deduction
  from `|N_{E/F}(a)|_v = ∏_{w|v} |a|_w`, the preceding local Jacobians and [Platonov–Rapinchuk–Rapinchuk],
  Theorem 3.71, p. 196; it does not use a general scalar-restriction assertion
  from [Rosengarten], §1, p. 2. *Needs:* AA.2.4;
  AA.1.4; GlobalNumberFields, layer 0; AA.2.5; Mathlib `LinearMap.det_restrictScalars`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For the trivial group and `ω_E = 1`, both forms give the one-point group mass one at every
    place, including the real and 2-adic places of `E = F = ℚ`.
  - For the trivial group over `E = F = ℚ` and `ω_E = 2`, the restricted form is `2`, with mass
    `2` at infinity and `1/2` at 2. The scalar Jacobian contributes `j_{β,v}^0 = 1`, and the
    product formula cancels the gauge scaling globally.
  - For the trivial group over `ℚ(i)/ℚ`, the gauge `1+i` restricts to the scalar
    `N_{ℚ(i)/ℚ}(1+i) = 2`. The complex mass is `2`, and the mass at the place above 2 is `1/2`,
    agreeing with the real and 2-adic masses of the restricted form.
  - For `E = F`, `G = G_a`, `ω_E = dx` and `β = (b)`, the construction gives `ω_β = b⁻¹ dx`
    and `j_{β,v} = |b|_v⁻¹`.
- **Tamagawa measures and restriction of scalars.** (*tamagawa-restriction-scalars*) Let `E/F`
  be a finite extension of number fields and `G_E` a connected reductive `E`-group of dimension
  `d`, with the Artin leading coefficients and Haar products having the existence and
  convergence proved in the named inputs. Prove that the canonical topological group isomorphism
  `Res_{E/F} G_E(𝔸_F) → G_E(𝔸_E)`, together with the induced character-space map and its
  integral-lattice Lebesgue normalization, transports Tamagawa measures and norm-one quotient
  measures; in particular the Tamagawa numbers agree. The extension to connected nonreductive
  groups requires the Levi/unipotent integration input of AA.3 (for the Tamagawa numbers of a
  group with a unipotent radical, AA.3.4a *tamagawa-number-unipotent-radical*). This is an owned
  deduction from the two preceding comparisons; its inputs are the induction identity of
  AnalyticNumberTheoryPartI §2.18a, which equates the Artin `L`-function over `F` of the induced
  character module of `Res_{E/F} G_E` with that over `E` of the character module of `G_E`, so
  that their leading coefficients (*convergence-factors*) agree, the nonvanishing of those leading
  coefficients, the global scalar Jacobian and the Artin product formula for `τ_G` (AA.2.4).
  [Gordon], equation (48), p. 32, is a quadratic-torus Check only. The two statements are
  that the isomorphism of *base-change-adelic* carries `τ_{Res G_E}` to `τ_{G_E}` and that
  `τ(Res_{E/F} G_E) = τ(G_E)`,
  for arbitrary nonzero gauge forms on the two sides, which is legitimate because `τ` does not
  depend on the form (*Independence of the gauge form* and the one-dimensional top-form line,
  `dim ω_G = 1`).
  *Needs:* AA.2.4; AA.1.4; GlobalNumberFields, layer 0; NumberFieldArithmetic, layer 4; AA.2.5;
  AnalyticNumberTheoryPartI §2.18a.
  *Lean:* none; specified in the README only.

  **Checks.**
  - `E = F` gives the identity transport on measures and character spaces.
  - Restriction of the trivial group preserves its one-point measure of mass one.
  - `τ(Res_{E/F} G_m) = τ(G_m)` although `Res_{E/F} G_m` has dimension `[E : F]`.
    Without the factors `|d|^{−d/2}` the two sides would be multiplied by
    `|d_F|^{[E:F]/2}` and `|d_E|^{1/2}`, which are `1` and `2` for `ℚ(i)/ℚ`.

### 2.6 Top forms on varieties, groups with a unipotent radical and homogeneous spaces

This subsection extends the gauge measures and Tamagawa measures of AA.2.4 to the measure of a top
form on the points of a smooth variety over a local field, to the Tamagawa measure of a group with
a unipotent radical, and to invariant gauge forms on a homogeneous space, with the comparison of
the local and Tamagawa measures when the stabilizer is a normal subgroup. In it `K` is a
nondiscrete locally compact field of characteristic zero (`ℝ`, `ℂ` or a finite extension of some
`ℚ_p`), with the additive Haar measures and the normalized absolute value of AA.2.4
(`vol(𝒪_K) = 1`, `dx` on `ℝ`, `2 dx dy` on `ℂ` with `|z|_ℂ = z̄z`). A group is unimodular in
the algebraic sense when `det Ad` on its Lie algebra is `1`.

- **The measure of a top form on a smooth variety.** (*top-form-measure*) Let `Y` be a smooth
  quasi-affine `K`-variety (a smooth locally closed subvariety of an affine space over `K`) of pure
  dimension `d`, and `ω` a nowhere vanishing algebraic `d`-form on `Y` defined over `K`. `Y(K)` is a
  `K`-analytic manifold of dimension `d`, with charts given near each point by `d` of the ambient
  coordinates. Define the measure `|ω|` on `Y(K)`: in a chart in which `ω = f dx_1 ∧ ⋯ ∧ dx_d`, it
  is `|f|_K` times the additive Haar measure of `K^d`. Prove: chart independence; `|cω| = |c|_K|ω|`
  for `c ∈ K^×`; `φ^*|ω| = |φ^*ω|` for an isomorphism `φ : Y′ → Y` of smooth quasi-affine
  varieties (that is, `φ` carries `|φ^*ω|` to `|ω|`); compatibility with restriction to open
  subvarieties; and, for a smooth affine `K`-group and a gauge form, that `|ω|` is the measure of
  AA.2.4. For a smooth morphism `π : Y → Y′` of smooth quasi-affine varieties and nowhere vanishing
  top forms `ω` on `Y`, `ω′` on `Y′`, the relative form `ω/π^*ω′` is the top form on each fibre
  `Y_y = π^{−1}(y)` with `ω = (ω/π^*ω′) ∧ π^*ω′` along `Y_y` (through
  `det T^*Y = det T^*Y_y ⊗ π^*det T^*Y′`).
  ([Weil], Chapter II, §2.2, for the measure of a gauge form on the points of a smooth variety
  over a local field, archimedean or not. [Oesterlé], Chapter I, 2.3 and Theorem 2.4, p. 18,
  treats the `𝒪_K`-points of a smooth `𝒪_K`-scheme at a nonarchimedean `K` and computes the
  density against the canonical measure; for groups, [Platonov–Rapinchuk–Rapinchuk],
  Theorem 3.71, p. 196, with the construction on pp. 192–196, as in AA.2.4.)

  *Route.* Near a point of `Y ⊆ 𝔸^N`, smoothness and the Jacobian criterion give `N − d` local
  equations with independent differentials, so the implicit function theorem over the complete
  field `K` (Mathlib `ImplicitFunctionData.implicitFunction`) makes `d` of the coordinates a chart
  of `Y(K)` (for `K = ℂ`, a chart of the complex manifold of ReductiveGroups 3A.5d). Transition maps
  between such charts are `K`-analytic, and the coefficients of `ω` in two charts differ by the
  Jacobian determinant, whose absolute value is the change-of-variables factor of the additive
  Haar measure (the analytic change of variables of ReductiveGroupsPartII RG2.0); so the local
  measures agree on overlaps and glue along a countable cover by compact chart domains. The
  scaling, functoriality and restriction clauses are the same computation. For a group the charts
  of RG2.0 *smooth-group-analytic-charts* are charts of this kind, so the measure is that of
  AA.2.4.
  *Needs:* AA.2.4; ReductiveGroupsPartII RG2.0 (*smooth-group-analytic-charts* and its analytic
  change of variables); ReductiveGroups 3A.5d (complex charts), at `K = ℂ`; Mathlib
  `ImplicitFunctionData.implicitFunction`, `MeasureTheory.Measure.addHaarMeasure` (the Haar measure
  normalized on a positive compact set; on `𝒪_K` at a nonarchimedean `K`, so that `vol(𝒪_K) = 1`,
  as AnalyticNumberTheoryPartII §5.3f fixes it).
  *Lean:* none; specified in the README only.

  **Checks.**
  - `Y = G_m ⊂ 𝔸^1` with `ω = dT/T`: `|ω|_p(ℤ_p^×) = 1 − p^{−1}`, the value of AA.2.4.
  - Replacing `ω` by `2ω` multiplies `|ω|` by `2` over `ℝ`, by `4` over `ℂ` and by `1/2` over `ℚ_2`.

- **Groups with a unipotent radical: the Tamagawa measure.** (*tamagawa-measure-unipotent-radical*)
  Let `F` be a number field and `G = M ⋉ N` a connected linear algebraic `F`-group with `N`
  unipotent and normal and `M` connected reductive (a Levi decomposition, given as data; one exists
  for every smooth connected affine `F`-group by ReductiveGroups Layer 6A). Prove:
  `X*(G_{F̄}) = X*(M_{F̄})` as Galois modules (geometric characters are trivial on `N`); `G`
  satisfies the hypotheses of the Tamagawa measure of AA.2.4, with the convergence factors and the
  leading coefficient of `M`; for gauge forms with `ω_G = ω_M ∧ ω_N` (through `M × N ≅ G`,
  `(m, n) ↦ mn`), `∫_{G(𝔸)} f dτ_G = ∫_{M(𝔸)} ∫_{N(𝔸)} f(mn) dτ_N(n) dτ_M(m)`, which is a left Haar
  measure of `G(𝔸)`; the modular character of `G(𝔸)` is `mn ↦ |χ(m)|_𝔸` for the `F`-rational
  character `χ = det Ad|_{Lie N}` of `M`; and `G(𝔸)^1 = M(𝔸)^1·N(𝔸)`, a closed normal subgroup of
  `G(𝔸)`, is unimodular: its modular character is the restriction of that of `G(𝔸)`, which is
  trivial on it. For a parabolic `P = M_P ⋉ N_P` of a connected reductive group, AA.3.1
  *Parabolic Haar Jacobian* gives this left Haar measure and modular character in the coordinates
  `(n, m)`.
  ([Oesterlé], Chapter I, Definition 4.7, p. 22, defines the Tamagawa measure of a connected linear
  group over a global field, and Proposition 5.3, p. 23, gives the modulus of `G(𝔸)` as
  `g ↦ |det Ad(g)|_𝔸^{−1}` in Bourbaki's convention, the inverse of the modular character used
  here; Chapter III, Theorem 3.3, p. 37, compares the Tamagawa measures of the terms of an exact
  sequence such as `1 → N → G → M → 1`.)

  *Route.* `N` has a filtration `N = N_0 ⊃ N_1 ⊃ ⋯ ⊃ 1` by subgroups normal in `G` (the lower
  central series) whose quotients are vector groups on which `M` acts linearly (characteristic
  zero; ReductiveGroups Layer 6A, item 1); a character of `G` is trivial on the unipotent `N`, so
  `X*(G_{F̄}) = X*(M_{F̄})` and `X*_F(G) = X*_F(M)`. Choose `ω_N` compatible with the filtration and
  `ω_G = ω_M ∧ ω_N`. Spread `G = M ⋉ N` and the filtration out over `𝒪_{F,S}` (AA.1.1); for almost
  all `v` the smooth model of `N` is an iterated extension of vector groups, with `q_v^{dim N}`
  points over `k_v`, so `|ω_N|_v(N(𝒪_v)) = 1` by Weil's volume formula (AA.2.4), and
  `G(𝒪_v) = M(𝒪_v)N(𝒪_v)` gives `λ_v|ω_G|_v(G(𝒪_v)) = λ_v|ω_M|_v(M(𝒪_v))` with the same `λ_v`
  (*convergence-factors*): the convergence hypotheses of `τ_G` are those of `τ_M`. In the
  coordinates `(m, n)` the measure `|ω_M|_v ⊗ |ω_N|_v` is left invariant (left translation by `n′`
  changes `n` into `(m^{−1}n′m)n`), and the products over `v` give the integration formula (AA.0.3).
  The modular character is AA.2.2 (*Modular function of `P(𝔸)`*, stated for every finite-type
  `F`-group): it is the idele norm of `det Ad` on `Lie G = Lie M ⊕ Lie N`, which is `|χ(m)|_𝔸`
  because `det Ad_{Lie M} = 1` for reductive `M` and `Ad(n)` is unipotent. As `χ` is `F`-rational,
  it has norm one on `M(𝔸)^1`, and `G(𝔸)^1 = M(𝔸)^1N(𝔸)` because rational characters are trivial
  on `N`. `G(𝔸)^1` is the kernel of the continuous `H_G`, hence closed and normal; for a closed
  normal subgroup `C` of a locally compact group `B`, `f ↦ ∫_{B/C} ∫_C f(bc) dc dḃ` is a left Haar
  measure of `B`, and right translation by `c_0 ∈ C` multiplies it by the modular character of `C`
  at `c_0`, so the modular character of `C` is the restriction of that of `B`.
  *Needs:* AA.0.3; AA.1.1; AA.2.1; AA.2.2 (*Modular function of `P(𝔸)`*); AA.2.4 (Weil's volume
  formula, *convergence-factors*, Tamagawa measure); ReductiveGroups Layer 6A (Levi complements;
  item 1, the filtration).
  *Lean:* none; specified in the README only.

  **Checks.**
  - The upper triangular Borel subgroup `B = G_m ⋉ G_a` of `SL_2`: `χ(diag(t, t^{−1})) = t²`, so
    the modular character `|t|_𝔸²` of `B(𝔸)` is nontrivial, while it is `1` on `B(𝔸)^1`;
    `X*(B_{F̄}) = X*(G_{m,F̄}) = ℤ`.
  - `M = 1`, `N = G_a`: the statement is the `G_a` clause of AA.2.4, `τ_{G_a} = |d_F|^{−1/2}μ_𝔸`.

- **Gauge forms and quotient measures on homogeneous spaces.** (*homogeneous-gauge-measure*) Let `k`
  be a field of characteristic zero, `G` a smooth connected affine `k`-group acting on an affine
  `k`-variety `Y`, `x ∈ Y(k)` with smooth connected stabilizer `H`, `Ξ = G·x ⊆ Y` its orbit (a
  smooth locally closed subvariety, ReductiveGroups Layer 3A), and `π : G → Ξ`, `π(g) = g^{−1}x`,
  which identifies the right coset space `H\G` with `Ξ` (`Hg ↦ g^{−1}x`). Assume that `G` and `H`
  are unimodular in the algebraic sense: `det Ad_{Lie G} = 1` on `G` and `det Ad_{Lie H} = 1` on
  `H`. This holds for connected reductive groups, for unipotent groups, and for `M ⋉ N` as in
  *tamagawa-measure-unipotent-radical* when `M` acts on `Lie N` with determinant one; by AA.2.4 it
  makes every left-invariant gauge form also right-invariant. Prove:
  (i) `Ξ` carries a `G`-invariant nowhere vanishing top form, unique up to `k^×`; for gauge forms
  `ω_G`, `ω_H` there is a unique `G`-invariant `ω_Ξ = ω_G/ω_H` such that
  `ω_G(e) = ω_H(e) ⊗ ω_Ξ(x)` under the isomorphism `det(Lie G)^∨ ≅ det(Lie H)^∨ ⊗ det(T_xΞ)^∨` given
  by `0 → Lie H → Lie G → T_xΞ → 0` (`dπ_e`), and then the relative form `ω_G/π^*ω_Ξ`
  (*top-form-measure*) on each fibre `π^{−1}(g^{−1}x) = Hg` is the transport of `ω_H` by
  `h ↦ hg`;
  (ii) if `H` is normal in `G`, so that `Ξ` is the quotient group, and `k = K` is `ℝ`, `ℂ` or a
  nonarchimedean local field of characteristic zero, `Hg ↦ g^{−1}x` is an open embedding of
  `H(K)\G(K)` into `Ξ(K)` (its image, the orbit `G(K)·x`, may be smaller than `Ξ(K)`), and the
  quotient of `|ω_G|` by `|ω_H|` (AA.2.2 *quotient-measure*; here both are left and right Haar
  measures) is the pullback of the restriction of `|ω_Ξ|` (*top-form-measure*):
  `∫_{G(K)} f |ω_G| = ∫_{H(K)\G(K)} ( ∫_{H(K)} f(hg) |ω_H|(h) ) |ω_Ξ|(g^{−1}x)`;
  (iii) if `H` is normal in `G`, `k = F` is a number field, the restriction
  `X*(G_{F̄}) → X*(H_{F̄})` of geometric characters is injective with finite cokernel, and the
  Tamagawa measures `τ_G`, `τ_H` exist (AA.2.4; for `H` with a unipotent radical,
  *tamagawa-measure-unipotent-radical*), then, for an integral model of `G` over `𝒪_{F,S}` and the
  closure of `H` in it, `H(F_v) ∩ G(𝒪_v) = H(𝒪_v)` for almost all `v`; the local orbit maps identify
  `H(𝔸)\G(𝔸)` with the restricted product of the open sets `H(F_v)\G(F_v) ⊆ Ξ(F_v)` with respect to
  the compact open images `G(𝒪_v)·x` of the `G(𝒪_v)`; the product of the masses `|ω_Ξ|_v(G(𝒪_v)·x)`
  converges absolutely to a nonzero limit; and, for every `F`-rational `G`-invariant gauge form
  `ω_Ξ`, the quotient `μ_Ξ` of `τ_G` by `τ_H` (AA.2.2) is given on boxes: for Borel sets
  `C_v ⊆ H(F_v)\G(F_v)` of finite `|ω_Ξ|_v`-measure with `C_v = G(𝒪_v)·x` for almost all `v`,
  `μ_Ξ(∏_v C_v) = |d_F|^{−dim Ξ/2} ∏_v |ω_Ξ|_v(C_v)`, an absolutely convergent product. These boxes
  generate the Borel σ-algebra of `H(𝔸)\G(𝔸)`, so the formula determines `μ_Ξ`; equivalently,
  `∫ ⊗_v f_v dμ_Ξ = |d_F|^{−dim Ξ/2} ∏_v ∫ f_v |ω_Ξ|_v` for nonnegative Borel `f_v` with
  `f_v = 1_{G(𝒪_v)·x}` for almost all `v`. A measure on such a restricted product given on boxes by
  a product of local measures in this way is called the restricted product of the local measures.
  Without the hypothesis on characters, if the Tamagawa measure `τ_{G/H}` of the quotient group
  `G/H = Ξ` exists as well (AA.2.4), the quotient of `τ_G` by `τ_H` is, under the orbit maps, the
  restriction of `τ_{G/H}` to the open image of `H(𝔸)\G(𝔸)` in `(G/H)(𝔸)`.
  ([Weil], Chapter II, §2.4, for gauge forms on the group, on the subgroup and on the homogeneous
  space matching algebraically, as in (i). For a normal subgroup `H`, where `Ξ` is the quotient
  group, [Oesterlé], Chapter III, 3.1–3.2, pp. 36–37, proves the local comparison (ii) at every
  place by Fubini's theorem, and Theorem 3.3, p. 37, compares the Tamagawa measures (iii) on the
  open image of `G(𝔸)`, with the convergence factors of the three groups and no hypothesis on
  characters.)

  *Route.* (i) The `G`-invariant top forms on `Ξ` correspond to their values at `x`, which must be
  fixed by `H`; for `h ∈ H`, `h·π(g) = π(gh^{−1}) = π(hgh^{−1})` (as `h^{−1}x = x`), so `H` acts on
  `T_xΞ = Lie G/Lie H` through `Ad`, hence on `det(T_xΞ)^∨` by
  `det Ad_{Lie H}/det Ad_{Lie G}|_H = 1`: the invariant forms are a line, and `ω_Ξ(x)` is defined by
  the displayed isomorphism. Right translation `R_g` carries `H` to `Hg` and satisfies
  `π ∘ R_g = g^{−1}·π`; it preserves `ω_G` (right invariance, from unimodularity) and `ω_Ξ` is
  `G`-invariant, so the decomposition at `e` is carried to `g`. (ii) `π`, the orbit map composed
  with inversion, is smooth (in characteristic zero the orbit map of an affine group onto its
  orbit is smooth: ReductiveGroups Layer 3A, after base change to `k̄`), so the orbit map
  `G(K) → Ξ(K)` is a submersion of `K`-analytic manifolds with open image (at every `K`, by the
  Jacobian criterion and the implicit function theorem over the complete field `K`, in the charts
  of *top-form-measure*: the differential of a smooth morphism of smooth varieties is onto at
  every `K`-point; at `K = ℂ` this is also ReductiveGroups 3A.5f), and `H(K)\G(K) → Ξ(K)` is
  injective, continuous and open. The quotient of `|ω_G|` by `|ω_H|` and the pullback of `|ω_Ξ|`
  are `G(K)`-invariant Radon measures on `H(K)\G(K)` (`ω_Ξ` is `G`-invariant, and
  *top-form-measure* is functorial), hence proportional by the uniqueness in AA.2.2
  *quotient-measure*; for gauge forms matched as in (i) the constant is `1` ([Oesterlé],
  Chapter III, 3.2, p. 37, by Fubini's theorem).
  (iii) The local convergence factors and the leading coefficients depend only on the Galois
  representations `X*(G_{F̄}) ⊗ ℂ` and `X*(H_{F̄}) ⊗ ℂ` (*convergence-factors*), which the
  restriction identifies (it is injective with finite cokernel), so they agree for `G` and `H`,
  and the discriminant factors `|d_F|^{−dim/2}` of AA.2.4 divide to `|d_F|^{−dim Ξ/2}`. Spread `G`,
  `H` and the action out over `𝒪_{F,S}` (AA.1.1): for almost all `v` the closure of `H` is a smooth
  model of `H`, an `𝒪_v`-point of `G` lying in `H(F_v)` is an `𝒪_v`-point of the closure, and so
  `H(F_v) ∩ G(𝒪_v) = H(𝒪_v)`; this gives injectivity of `H(𝔸)\G(𝔸) →` the restricted product (if
  `g′_vg_v^{−1}` lies in `H(F_v)` for all `v` and `g_v, g′_v ∈ G(𝒪_v)` for almost all `v`, then
  `g′g^{−1} ∈ H(𝔸)`), surjectivity is the lift of local representatives `g_v ∈ G(𝒪_v)` at almost
  all `v`, and the map is open because each local orbit map is open and carries `G(𝒪_v)` onto
  `G(𝒪_v)·x`. By (ii) with `f = 1_{G(𝒪_v)}`,
  `|ω_Ξ|_v(G(𝒪_v)·x) = |ω_G|_v(G(𝒪_v))/|ω_H|_v(H(𝒪_v))`; the corrected volumes
  `λ_v|ω_G|_v(G(𝒪_v))` and `λ_v|ω_H|_v(H(𝒪_v))`, with the same `λ_v`, have absolutely convergent
  products with nonzero limits (the hypotheses of AA.2.4), hence so has their quotient. For the box
  formula, take `S` finite and large: on the open subgroup of `S`-adelic points
  `∏_{v∈S} G(F_v) × ∏_{v∉S} G(𝒪_v)` (AA.1.2), `τ_G` is `|d_F|^{−dim G/2}ρ_G^{−1}` times the product
  of the measures `λ_v|ω_G|_v` (AA.0.3), and likewise `τ_H` on the intersection of `H(𝔸)` with this
  subgroup, `∏_{v∈S} H(F_v) × ∏_{v∉S} H(𝒪_v)`; the image of this subgroup in `H(𝔸)\G(𝔸)` is the
  open set of points with `v`-component in `G(𝒪_v)·x` for `v ∉ S`, on which `μ_Ξ` is the quotient
  of these two product measures, which by the uniqueness of AA.2.2 is the product of the local
  quotients, the measures `|ω_Ξ|_v` of (ii); the factors `λ_v` cancel, the constants divide to
  `|d_F|^{−dim Ξ/2}`, and every box lies in such an open set. The boxes are a family closed under
  intersection that generates the Borel σ-algebra of the second countable restricted product, and
  countably many boxes of finite measure cover it, so they determine `μ_Ξ`. Replacing `ω_Ξ` by
  `cω_Ξ`, `c ∈ F^×`, changes nothing by the product formula (*Independence of the gauge form*).
  Without the hypothesis on characters, the sequence
  `0 → X*((G/H)_{F̄}) ⊗ ℂ → X*(G_{F̄}) ⊗ ℂ → X*(H_{F̄}) ⊗ ℂ → 0` is exact (the restriction has
  kernel `X*((G/H)_{F̄})` and finite cokernel: [Oesterlé], Appendix 1, A.1.4, p. 81), so the `λ_v`, the leading coefficient and the discriminant factor of
  `G` are those of `H` times those of `G/H`; for almost all `v`, `G(𝒪_v)` maps onto `Ξ(𝒪_v)`
  (Lang's theorem on the connected smooth special fibre of the closure of `H`, then Hensel
  lifting), so the image of the open subgroup of `S`-adelic points of `G` is the open subgroup
  `∏_{v∈S} G(F_v)·x × ∏_{v∉S} Ξ(𝒪_v)` (by (ii)), and the image of `G(𝔸)` is open ([Oesterlé],
  Chapter I, 3.6, p. 20); on it the computation above, with these products in place of the
  cancellation, gives `τ_{G/H}` ([Oesterlé], Chapter III, Theorem 3.3, p. 37).
  *Needs:* AA.0.3; AA.1.1 (integral models, spreading out); AA.2.2 (*quotient-measure*); AA.2.4
  (gauge forms, *convergence-factors*, Tamagawa measure, *Independence of the gauge form*);
  AA.2.6 *top-form-measure*, *tamagawa-measure-unipotent-radical*; ReductiveGroups Layer 3A (orbits
  and orbit maps) and 3A.5f (complex orbit maps); ReductiveGroupsPartII, RG2.3 (Lang and smooth
  lifting); Mathlib `ImplicitFunctionData.implicitFunction`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - Unimodularity of `G` is needed. Let `B ⊂ SL_2` be the upper triangular Borel subgroup acting on
    `G_m` through its character `n(u)a(t) ↦ t` (`n(u)` unipotent, `a(t) = diag(t, t^{−1})`), `x = 1`,
    so `H = N = {n(u)}` and `Ξ = N\B ≅ G_m`. Here `det Ad_{Lie B}|_N = 1 = det Ad_{Lie N}`, but
    `det Ad_{Lie B}(a(t)) = t² ≠ 1`. In the coordinates `n(u)a(t)` the left-invariant gauge form of
    AA.2.4 is `du ∧ dt/t³`, the right-invariant one `du ∧ dt/t`, `ω_N = du`, and the invariant form
    of `Ξ` is `dt/t`. The left Haar measure `|du ∧ dt/t³|` disintegrates over `N\B` with base
    measure `|t|^{−3}|dt|`, which is not invariant; only the right-invariant form gives `|dt/t|`.
  - Unimodularity of `H` is needed. `G = SL_2 × G_m` acts linearly on `Y = 𝔸²` by
    `(g, s)·y = s^{−1}gy`; the stabilizer of `x = e_1` is `H = {([[s, u], [0, s^{−1}]], s)} ≅ B`,
    with `det Ad_{Lie H} = s² ≠ 1`, and the orbit is the open set `Ξ = 𝔸² ∖ 0`. An invariant top
    form `f dy_1 ∧ dy_2` has `f` constant (`SL_2` preserves `dy_1 ∧ dy_2` and is transitive on `Ξ`),
    and `(1, s)` multiplies `dy_1 ∧ dy_2` by `s^{−2}`: `Ξ` has no `G`-invariant gauge form, as the
    route of (i) predicts (`H` acts on `det(T_xΞ)^∨` by `det Ad_{Lie H}/det Ad_{Lie G}|_H = s² ≠ 1`).
  - Without unimodularity there may be no invariant form at all, even when the stabilizer is
    unimodular: the affine group `G = {y ↦ ay + b}` of the line acting on `Y = 𝔸^1`, `x = 0`, has
    stabilizer `H = G_m` and orbit `Ξ = 𝔸^1`; `y ↦ ay + b` multiplies `dy` by `a`, so `Ξ` has no
    invariant gauge form. Here `det Ad_{Lie G}(y ↦ ay + b) = a`, so `G` is not unimodular, and
    `det Ad_{Lie G}|_H = a ≠ 1 = det Ad_{Lie H}`.
  - (iii) with a restriction that is not an isomorphism: `GL_2` acting on the affine variety
    `PGL_2` by left translation, `x = e`, `H` the scalars. `det` restricts to `t ↦ t²`, so
    `X*(GL_{2,F̄}) = ℤ → X*(H_{F̄}) = ℤ` is injective with cokernel `ℤ/2`; the convergence factors
    `(1 − q_v^{−1})^{−1}` and the leading coefficients `Res_{s=1}ζ_F` agree, and
    `|ω_Ξ|_v(PGL_2(𝒪_v)) = (1 − q_v^{−1})(1 − q_v^{−2})/(1 − q_v^{−1}) = 1 − q_v^{−2} = #PGL_2(k_v)q_v^{−3}`:
    (iii) says that `τ_{GL_2}` is the product of `τ_{G_m}` and the Tamagawa measure
    `|d_F|^{−3/2}∏_v|ω_Ξ|_v` of `PGL_2`.

### Examples

for `n ≥ 1`, `X*_F(GL_n) ≃ ℤ`, generated by the determinant, and `a_{GL_n}` is one-dimensional
(for `n = 0` both are zero); for
`Res_{ℚ(i)/ℚ} G_m` the rational rank is `1` while the geometric rank is `2`. The norm-one idele
`(p, p, 1, …)` separates `G(𝔸)^1` from `G(F_∞)^1 × G(𝔸_f)`. `ℙ¹(ℝ) = B\SL_2(ℝ)` has no nonzero
invariant Radon measure, while `H = ⊥` recovers Haar measure. `|dT/T|_p` on `ℚ_p^×` differs from
the idele normalization by `1 − p⁻¹`, `τ_{G_a}` of `[0,1) × ℤ̂` for `G_a/ℚ` is `1`, and
`L_v^split(1,1)` is `2` at residue cardinality `2`, and rank two gives `4`.

### Dependencies

Layers AA.0 and AA.1; Mathlib's group-like elements, modular character,
fundamental domains, `L²` spaces, exterior powers and Dedekind zeta residues; Tau Ceti's geometric
characters with their Galois action, cotangent spaces, adjoint representation, dynamic parabolics,
Euler product, measurable fundamental domains and right translation of regular Haar measures;
ReductiveGroups, layers 3A, 4, 5, 6A and 7; ReductiveGroupsPartII, RG2.0, RG2.1, RG2.3 (Lang's theorem) and RG2.4 (adjoint-modulus comparison);
GlobalNumberFields, layers 0 and 6; NumberFieldArithmetic, layer 4;
AnalyticNumberTheoryPartI §2.18a (finite-image Artin L-functions); AnalyticNumberTheoryPartII
§5.3f (restricted products of Haar measures, for the Tamagawa measure) and §5.3k (quotient
measures and the two quotient conventions); Mathlib's implicit function theorem, for AA.2.6.

## Layer 3: reduction and arithmetic quotients

Begin with rational parabolic data, real Siegel coordinates and the primitive `GL_n` and
closed-orbit reductions. Their adelic consequences give finite class sets, finite volume and
compactness criteria. Heights quantify growth; the fixed-`K` real theory controls cusps and
subgroup orbit maps. The finiteness of volumes gives the Tamagawa numbers of `G_m` and of groups
with a unipotent radical (AA.3.4a).

### 3.1 Rational parabolics and Iwasawa integration

- **Algebraic Levi decompositions.** For a finite-type commutative Hopf algebra `H/F`
  and a Hopf ideal `P` cutting out a closed subgroup, define a Levi decomposition of `P`:
  Hopf ideals `N` and `M` containing `P`; the corresponding closed subgroups are smooth
  unipotent and connected reductive, respectively. On every commutative `F`-algebra `R`,
  `N(R)` is normal in `P(R)` and each `p ∈ P(R)` has a unique expression `n m`.
  These point groups are `TauCeti.CommHopfAlgCat.quotientPointsSubgroup`, so the multiplication
  equation is in the original group `G(R)`. For `char F = 0` and geometrically connected
  `P`, prove that a Levi decomposition exists ([Borel], §1.13, p. 11).
  This structure records algebraic subgroups; the dynamic point decomposition above remains
  the supplier for cocharacter parabolics. *Needs:* Tau Ceti Hopf ideals and quotient points.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_m`, `N` is the identity and `M` the whole group.
  - For `G_a` in characteristic zero, `N` is the whole group and `M` the identity.
  - For `GL_2`, `M` is the whole group and `N` the identity.

- **Relative roots with their adjoint realization.** For a connected reductive `F`-group
  represented by `H`, construct its relative root data. Their maximal split torus
  `S₀` is a Hopf ideal with the existing `TauCeti.splitTorusCommHopfAlgProperty`; maximality
  reverses the ideal order. Set `X = X*(S₀) = Additive (GroupLike F (H/S₀))` and
  `X_* = Hom(X, ℤ)`. The lattice is finite free. In the actual adjoint module
  `Derivation F H (CounitAlgebra F H F̄)`, define
  `g_χ = {v : Ad(s)v = χ(s)v for every s ∈ S₀(F̄)}` and require the internal direct sum
  `Lie(G) ⊗ F̄ = ⨁_χ g_χ`. The finite root set is characterized by
  `χ ∈ Φ ↔ χ ≠ 0 ∧ g_χ ≠ 0`; put `m_χ = dim_F̄ g_χ`.
  The zero weight is the Lie algebra of `Z_G(S₀)`. It need not be nonzero when `G = 1`.

  The Weyl group is the actual quotient `N_G(S₀)(F)/Z_G(S₀)(F)`, using normalizers and
  centralizers that test the subgroup scheme on every coefficient algebra. Its faithful
  action on `X` is pinned by `(wχ)(s) = χ(n⁻¹sn)`. A `RootPairing` has these very roots,
  with pairing given by evaluation against `X_*`; its reflections are realized in the
  rational Weyl quotient, act by `χ ↦ χ − ⟨χ,α∨⟩α`, and generate that quotient.
  Thus the roots form a crystallographic root system in their span; reducedness is not
  imposed. Choose linearly independent simple roots `Δ₀ ⊂ Φ`; the positive roots are exactly
  the roots that are nonnegative integral sums of `Δ₀`, and every root has exactly one sign.
  Prove existence for every maximal split torus, Weyl invariance of multiplicities and
  positivity of the multiplicity exactly at the roots away from zero. These are realization
  conditions, not a free choice
  of an unrelated abstract root pairing. Sources: [Borel–Tits](https://www.numdam.org/item/PMIHES_1965__27__55_0.pdf),
  §5.3, p. 96 and §5.8, p. 98; [Platonov–Rapinchuk–Rapinchuk], §2.1.14, pp. 75–76.
  The latter's §2.1.11 is the regular-semisimple section, not the relative-root locator.
  *Needs:* Tau Ceti split tori, Hopf quotient points, counit derivations and adjoint action;
  Mathlib `RootPairing` and `DirectSum.IsInternal`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The diagonal torus of split `GL_n` has roots `e_i − e_j`, `i ≠ j`,
    multiplicity one and Weyl group `Equiv.Perm (Fin n)`, including `n = 0,1`.
  - `G_m` has no roots, trivial Weyl group and zero-weight dimension one;
    the trivial group instead has zero-weight dimension zero.
  - The diagonal torus of `SL₂` has roots `±α`, both with multiplicity one.
  - For a quadratic field extension `E/F` in characteristic zero with
    nontrivial involution, the special unitary group of the antidiagonal Hermitian form
    has roots `±α, ±2α`, multiplicities `2,1`, and Weyl group of order two. This includes
    an unramified quadratic extension of a nonarchimedean local field. Its carrier is cut
    out inside `Res_{E/F} GL₃` by `det A = 1` and `τ(A)ᵀ J A = J`, using Tau Ceti's Weil restriction
    `TauCeti.Algebra.WeilRestriction` with its Hopf structure. The identity, a diagonal element and
    the exclusion of a nonidentity scalar distinguish this group from all of `Res GL₃`.

  **Checks for the realization maps.** The zero character gives the constant unit,
  the negative of a character gives reciprocal evaluation, and every nonzero character is
  detected on geometric points. The centralizer of a torus is the whole torus; for
  `GL₂` and `GL₃` the centralizer of the maximal torus is the torus itself, with Weyl orders
  two and six. The root-ray group of the upper root of `GL₂` is the upper additive subgroup;
  opposite rays intersect trivially; doubling a root
  retains the same contraction ray (the ray group is not the
  smaller long-root group in a nonreduced system). The
  unconstrained zero-character intersection is the whole group; zero is excluded from
  the root set and from every use as a root subgroup.

- **Minimal rational parabolics and standard parabolics.** For a connected reductive group `G`
  over `F`, fix a minimal `F`-parabolic `P_0 ⊂ G` with Levi decomposition `P_0 = M_0 N_0`, `M_0`
  the centralizer of a maximal `F`-split torus `S_0`: define the minimal parabolic data
  `P_0, M_0, N_0, S_0` with the Levi decomposition. A standard parabolic is an
  `F`-parabolic `P ⊇ P_0`; it has a unique Levi component `M_P ⊇ M_0`, unipotent radical `N_P`,
  and split component `A_P = A_{M_P}`: define the finite type of
  standard parabolics with `M_P`, `N_P`, `A_P`. Prove that the standard parabolics are in
  bijection with `Finset Δ_0`, the subsets of the simple relative roots,
  that every `F`-parabolic is `G(F)`-conjugate to a unique
  standard parabolic, and that `P ≤ P′` iff the corresponding
  subsets satisfy `Δ_0^P ⊆ Δ_0^{P′}`, with the convention that the subset lists the simple roots
  of `M_P`; so the standard parabolics are finite in number ([Arthur], §4, p. 22). *Needs:*
  ReductiveGroups, layer 7; Tau Ceti `TauCeti.Cocharacter.parabolic`,
  `TauCeti.Cocharacter.unipotent`, `TauCeti.Cocharacter.leviDecompositionMulEquiv`; AA.2.1.
  *Lean:* none; specified in the README only.

  The defining equations hold on **every** coefficient algebra: for a regular dominant
  cocharacter of `S₀`, `P₀(R) = Cocharacter.parabolic R λ`,
  `N₀(R) = Cocharacter.unipotent R λ`, and `M₀(R) = Cocharacter.levi R λ`.
  Moreover `M₀ = Z_G(S₀)`. The cocharacter's pullback sends `χ` to `T^{⟨χ,λ⟩}` and
  has strictly positive pairing with every simple root. **Checks:** the dominant cocharacter
  kills the torus ideal, gives a positive Laurent exponent on each
  simple character, and is not the constant cocharacter when roots exist. The subset for `P` consists of
  the simple roots whose negative root-ray group is contained in `P`, on every algebra.
  Here the root-ray group is the intersection of the cocharacter contraction groups with
  positive pairing against that root; in a nonreduced system it includes the double root.
  The Levi decomposition of a standard parabolic is the unique one containing `M₀`.
  Borel–Tits §5.9, p. 98 and §§5.12, 5.14, p. 99 give the positive-system and conjugacy
  classification. The order is subgroup inclusion, hence reverse inclusion of Hopf ideals.

  **Checks.**
  - A torus has one standard parabolic.
  - For `GL_2/ℚ` there are exactly two standard parabolics: the upper Borel and `GL_2`.
  - For `GL_3` there are `4` standard parabolics.
  - For `GL_2` over `ℚ` the lower triangular Borel is a parabolic that is not standard; it is
    conjugate to the standard one by the Weyl element.
- **Relative chambers and the spaces `a_P`.** For a connected reductive group `G` over `F` and
  standard `P`, define the real vector space `a_P = a_{M_P}` (AA.2.1), with
  `a_0 = a_{P_0}`; for `P_1 ⊆ P_2`, the canonical linear projection
  `a_{P_1} → a_{P_2}` dual to restriction of rational characters, whose kernel is the relative
  space `a_{P_1}^{P_2}`; `ρ_P = (1/2) ∑_{α∈Φ_P} (dim 𝔫_α) α ∈ (a_P^G)^*`;
  `Δ_P ⊂ (a_P^G)^*`, the restrictions of `Δ_0 ∖ Δ_0^P`, a basis; and
  the positive chamber `a_P^+ = {H | ∀ α ∈ Δ_P, 0 < α H}`. The roots `Φ_P` of `(P, A_P)`
  lie in `(a_P^G)^*`. Prove the splitting: for `P₁ ≤ P₂`, restriction of rational
  characters induces the canonical projection `π : a_{P₁} → a_{P₂}` and
  `a_{P₁} ≃ₗ a_{P₂} × ker π`, with the splitting induced by the split centres (the split exact
  sequences `a_{P_1} = a_{P_2} ⊕ a_{P_1}^{P_2}` and dually); the kernel is `0` for `P₁ = P₂`
  ([Arthur], §5, p. 24; [Arthur], §5, p. 25). *Needs:* AA.3.1; AA.2.1; ReductiveGroupsPartII,
  RG2.1; ReductiveGroups, layer 7.
  *Lean:* none; specified in the README only.

  For algebraic Levi data `D`, the carrier equation is
  `a_P = Hom_ℤ(Additive X*_F(M), ℝ)`, the real character space of the Levi quotient.
  Restriction along a specified inclusion of Levi groups, with coordinate map
  `i : O(M₂) → O(M₁)`, is the character map fixed by `(i_* a)(χ) = a(i(χ))`.
  For standard parabolics the map `i` must be the inclusion determined by `M₀`;
  an arbitrary algebraic homomorphism does not specify the projection `a_{P_1} → a_{P_2}`.
  The Levi inclusion and the restriction to the split component send the class of a coordinate
  function to its class in the smaller quotient. One equation uniquely specifies the lift
  `a_P → Hom(X,ℝ)`: it agrees with evaluation on restricted Levi characters and vanishes
  on the simple Levi roots. Evaluating that lift on `α` gives the root functional;
  the simple roots are linearly independent, and they span
  when `G` has no rational characters. `Δ_P` removes duplicate restrictions, and `ρ_P` is the multiplicity-weighted
  half-sum of positive roots (Levi roots restrict to zero).
  The inclusion `a_{P_2} → a_{P_1}` is fixed in coordinates; the splitting is
  `a ↦ (πa, a − inclusion(πa))`.

  **Checks for the splitting.**
  - The identity projection and inclusion are identities.
  - The Borel-to-group projection of `GL₂` is `(a,d) ↦ a+d`, and its central
    lift is `z ↦ (z/2,z/2)`; the factor one half cannot be omitted.
  - For full `SL₂`, the target character space is zero.

  **Checks for the character-space carrier.**
  - For `G_m`, its dimension is one.
  - For `G_a` in characteristic zero, its Levi character space is zero.
  - For the full `SL_2`, its character space is zero.

  **Checks for restriction of characters.**
  - The identity inclusion induces a map with zero kernel.
  - The square map on `G_m` doubles a nonzero real character coordinate and is not
    the identity.
  - A homomorphism pulling every character back to `1` induces the zero map.

  **Checks for roots and chambers.**
  - For a torus, `P = G`, `a_P = a_G`, the relative space is zero and `Δ` is empty.
  - For the Borel of `GL_2`, `ρ = (1/2)(e_1 − e_2)`.
  - For `GL_3`, `a_0^+` is cut out by the two simple roots; positivity of `e_1 − e_3` alone does
    not imply membership.
- **Admissible maximal compact subgroup of `G(𝔸)`.** For a connected reductive group `G` over `F`,
  define admissibility: a maximal compact subgroup `K = ∏_v K_v` of `G(𝔸_F)` is
  admissible relative to `M_0` if `K_v = 𝓗(𝒪_v)` is hyperspecial for all but finitely many `v`,
  each `K_v` is a special maximal compact subgroup in good position relative to `M_0` at finite
  `v` and a maximal compact subgroup of `G(F_v)` at archimedean `v`. Prove
  `G(F_v) = P_0(F_v) K_v` at every place, finite and archimedean. Define the compact subgroup
  `∏_v K_v` of `G(𝔸)`, and prove that it is compact and
  that an admissible `K` exists for every minimal parabolic
  data ([Arthur], §4, p. 23; [Arthur], §4, p. 24). *Needs:* AA.1.1; AA.1.2;
  ReductiveGroupsPartII, RG2.3 (reductive-model, hyperspecial-vertices); ReductiveGroupsPartII,
  RG2.4 (iwasawa-parabolic-integral); RepresentationTheory/LieGroups, layer 9.
  *Lean:* none; specified in the README only.

  In an admissible `K`, good position is the equation
  `K_v ∩ P = (K_v ∩ N_P)(K_v ∩ M_P)` for every standard `P`. The finite-place special
  condition is expressed intrinsically: a local maximal split torus contains `S₀`, and
  each element of its rational relative Weyl group has a normalizer representative in
  `K_v`. Compare this characterization with special points of the RG2 apartment.
  The almost-everywhere condition uses reductive integral models (AA.1.1), including smoothness
  and reductive fibres, and equality with that model's integral points. The global
  subgroup is the intersection of the comaps of all these local subgroups.

  **Checks.**
  - For `GL_n` over `ℚ`, `O(n) × ∏_p GL_n(ℤ_p)` is admissible.
  - For the trivial group, the compact is the whole group.
  - A proper subgroup of any larger compact subgroup fails maximality.
  - The Iwahori subgroup (upper triangular modulo `p`) is a proper subgroup of `GL_2(ℤ_p)`, so a
    product of Iwahori subgroups is not maximal compact and not admissible
    (including residue characteristic two).
- **Adelic Iwasawa factorization.** For connected reductive `G/F`, minimal-parabolic data and
  an admissible `K`, prove that multiplication
  `N_P(𝔸) × M_P(𝔸)^1 × A_P(ℝ)^0 × K → G(𝔸)` is surjective and open for each standard `P`, and
  that at almost all finite places it restricts to the integral Iwasawa factorization; this
  integrality permits assembling local choices into restricted-product elements ([Arthur], §4,
  pp. 23–24). *Needs:* AA.3.1; AA.2.1; ReductiveGroupsPartII, RG2.3 (reductive-model);
  ReductiveGroupsPartII, RG2.4 (iwasawa-parabolic-integral); RepresentationTheory/LieGroups,
  layer 9.
  *Lean:* none; specified in the README only.
- **Parabolic Haar Jacobian.** For `F` a number field, `G` a connected reductive group over
  `F`, `P = N_P ⋊ M_P` an `F`-parabolic with its Levi decomposition on `𝔸`-points, and `dn`, `dm`
  Haar measures on `N_P(𝔸)` and the unimodular `M_P(𝔸)`, write `P = N ⋊ M` and
  `δ_P(m) = |det(Ad(m) | Lie N)|_𝔸`. Prove that with left Haar measures `dn`, `dm`, the measure
  `δ_P(m)^{−1} dn dm` in coordinates `(n, m)` is a left Haar measure of `P(𝔸)`; that Mathlib's
  modular character of `P(𝔸)` (`map (·p) μ_l = Δ_P(p) μ_l`, equivalently
  `map (p·) μ_r = Δ_P(p)^{−1} μ_r` for `μ_r` the inversion image of `μ_l`) is `Δ_P(nm) = δ_P(m)`;
  and that `dn dm` is a right Haar measure in the same coordinates ([Arthur], §4, p. 21).
  *Needs:* AA.2.2.
  *Lean:* none; specified in the README only.
- **Iwasawa integration through the compact factor.** For `F` a number field, `G` a connected
  reductive group over `F`, `P = N ⋊ M` a standard `F`-parabolic, `K` admissible with `dk` its
  Haar probability measure, and `dn`, `dm` Haar measures on `N(𝔸)`, `M(𝔸)` with
  `vol(N(𝒪_v)) = vol(M(𝒪_v)) = 1` at almost all `v`, prove that the functional

  `f ↦ ∫_K ∫_M ∫_N f(nmk) δ_P(m)^{−1} dn dm dk`

  on compactly supported continuous `f` is a positive functional invariant under right
  translation by `G(𝔸)` (left `P`-invariance and right `K`-invariance are immediate); since
  `G(𝔸)` is unimodular it is the Haar measure of `G(𝔸)`. Equivalently use the compact
  homogeneous space `(P ∩ K)\K`, whose measure is quasi-invariant under `G` with the parabolic
  Radon–Nikodym cocycle. No invariant measure on `P\G` is asserted ([Arthur], §7, p. 32, for the
  compatible-measure formula in `mnk` order, from which the substitution `n ↦ m n m⁻¹` gives the
  `nmk` order with `δ_P(m)^{−1}`; [Arthur], §4, pp. 21–23, carries out the `GL₂` case).
  *Needs:* AA.3.1; AA.0.3; ReductiveGroupsPartII, RG2.4; RepresentationTheory/LieGroups, layer 9;
  AA.1.5.
  *Lean:* none; specified in the README only.
- **Adelic Iwasawa decomposition and integration formula.** For a connected reductive group `G`
  over `F`, admissible `K` and standard `P`, prove
  `G(𝔸_F) = P(𝔸_F)K = N_P(𝔸) M_P(𝔸)^1 A_P(ℝ)^0 K`, and for `f ∈ L¹(G(𝔸))`,

  `∫_{G(𝔸)} f(x) dx = ∫_K ∫_{M_P(𝔸)} ∫_{N_P(𝔸)} f(nmk) δ_P(m)^{−1} dn dm dk`

  for compatible Haar measures ([Arthur], §4, p. 24, for the decomposition; [Arthur], §7, p. 32,
  for the integration formula and its measure normalization, stated in `mnk` order, the
  substitution `n ↦ m n m⁻¹` giving the `nmk` order with `δ_P(m)^{−1}`). Arthur works over `ℚ`;
  the statement over `F` passes through *base-change-adelic*. For `GL₂` over a number field, its
  upper Borel and `K = ∏_v K_v` with `K_v` equal to `O(2)`, `U(2)` or `GL₂(𝒪_v)`, this is the
  Iwasawa decomposition and Haar measure of AnalyticNumberTheoryPartII §5.3l. *Needs:* AA.3.1; AA.1.4.
  *Lean:* none; specified in the README only.
- **The map `H_P`.** For a connected reductive group `G` over `F`, standard `P` and admissible `K`,
  define `H_P : AdelicPoints H → a_P`, `H_P(nmk) = H_{M_P}(m)` for `n ∈ N_P(𝔸)`,
  `m ∈ M_P(𝔸)`, `k ∈ K`, and write `H_0 = H_{P_0}`. Prove that
  `H_P(n * m * k) = H_{M_P}(m)`, that `H_P(p * x) = H_P(p) + H_P(x)` for
  `p ∈ P(𝔸)`, that `H_P` is continuous, and that
  `H_P(diagonal γ * x) = H_P(x)` for `γ ∈ P(F)` ([Arthur], §4, p. 24). *Needs:* AA.3.1; AA.2.1.
  *Lean:* none; specified in the README only.

  The equation `H_P(nmk) = H_{M_P}(m)` pins the function on the whole adelic group by Iwasawa
  surjectivity, and includes its normalization at the identity. The dependence on `K`
  is explicit in the statement.

  **Checks.**
  - For the upper Borel and `O₂(ℝ)·∏ GL₂(ℤ_p)`, the simple-root
    coordinate of `H_P(diag(y,1))` is `log y`, with `y > 0` at infinity and finite
    component one. The full vector is `(log y,0)`, not a scalar.
  - The orthogonal Weyl representative has height zero.
  - `w diag(2,1)` has simple-root height `−log 2`; additivity on
    the whole group would give `log 2`.
  - Compact factors have zero height,
    the split logarithm is retained, and rational parabolic translation leaves it unchanged.
  - For `x` in `P(𝔸)`, the pairing of `H_P(x)` with each rational character `χ` of `P` is
    `log ‖χ(x)‖`; for `GL_2` and the Borel, `H_P(diag(a, d)) = (log ‖a‖, log ‖d‖)`.
  - `H_P` is not a homomorphism on `G(𝔸)`: for `GL_2`, `H_P(w) = 0` for the Weyl element `w ∈ K`,
    but `H_P` of a product of upper and lower unipotents can be nonzero.

**Checks for local coefficient comparison.** The comparison of local points under base change
preserves one, evaluates the inverse comparison by `a⊗h ↦ a·g(h)`, and
retains distinct points. These pin the comparison in
addition to its evaluation equation on `1⊗h`.

The adelic integration normalization is fixed by a measure equation, not by an unspecified
choice of Haar measure. Put `δ_P(m) = exp(2ρ_P(H_M(m)))` for the Levi modulus. The parabolic
product map is `(n,m) ↦ nm` into the represented parabolic; its pushforward of
`δ⁻¹ dn dm` is left Haar and its pushforward of `dn dm` is right invariant.
The Iwasawa measure attached to `P, K, dn, dm, dk` is the pushforward of `δ⁻¹ dn dm dk` by `(n,m,k) ↦ nmk`.
For Haar `dn,dm` and Haar probability `dk`, it is Haar on `G`; the Iwasawa integration formula uses this
precise normalization, and its right `G`-invariance is part of the target.
The adelic Iwasawa factorization adds openness to surjectivity; its integral form factors
`K_v ∩ P(F_v) = (K_v ∩ N_P(F_v))(K_v ∩ M_P(F_v))` at each good place and supplies the
integral-factor statement at places outside the model's exceptional set.
The nontrivial extraction criterion: for `n ∈ N(F_v)`
and `m ∈ M(F_v)`, `nm ∈ G(𝒪_v)` if and only if both factors are integral.

**Checks for the Jacobian and measures.**

- For a torus `δ=1`; for `GL₂` at root logarithm `log 2`, `δ=2` and `density=1/2`;
  `δ` is positive and inversion gives its reciprocal.
- The parabolic product sends `(1,1)` to one; multiplication
  is bijective; reversing two noncommuting factors changes it.
- Zero input gives zero; doubling `dn` doubles
  the output; three Dirac masses at one give the Dirac mass at one.
- Evaluating the infinite
  points of `GL₂/ℚ` at its real place preserves one and is bijective onto `GL₂(ℝ)`.

**Checks for the parabolic product and integral intersection.**
In `GL₂`,
`[[1,1],[0,1]] [[2,0],[0,1]] = [[2,1],[0,1]]`, whereas reversing the factors gives
`[[2,2],[0,1]]`. The determinant-one Weyl matrix
`[[0,−1],[1,0]]` belongs to `GL₂(ℤ_p)` but is not upper triangular. Thus the
integral factorization has `K_v ∩ P` on the left, not all of `K_v`.

### 3.2 Real Siegel coordinates and reduced positive forms

- **Horospherical decomposition for a fixed maximal compact.** Let `𝐆` be connected semisimple
  over `ℚ`, `G = 𝐆(ℝ)^+`, `K ⊂ G` a maximal compact subgroup with Cartan involution `θ`, and `𝐏`
  a `ℚ`-parabolic with unipotent radical `𝐍_P` and Levi quotient `𝐋_P`. With `S_P` the split
  centre of `𝐋_P`, `A_P = S_P(ℝ)^0` and `M_P` the full real points of
  `⋂_{χ∈X*_ℚ(𝐋_P)} ker χ²`, prove that there is a unique `θ`-stable real Levi lift of
  `(𝐋_P)_ℝ`. Regard `A_P` and `M_P` as subgroups of `𝐆(ℝ)` through this lift and put
  `M_P^+ := M_P ∩ G`. Prove `𝐏(ℝ) = N_P A_P M_P`,
  `𝐏(ℝ) ∩ G = N_P A_P M_P^+` and the diffeomorphism
  `N_P × A_P × (M_P^+ K) → G`, whose inverse supplies the horospherical coordinates.
  `M_P^+` is the intersection with the ambient identity component, not the identity component
  of `M_P`. Define the horospherical data `N_P, A_P, M_P, M_P^+, M_P^+ K`, the
  homeomorphism `G ≃ₜ N_P × A_P × (M_P^+ K)` for fixed `K` and `𝐏`, and the simple
  roots. Prove that left multiplication by `p_0 = n_0 a_0 m_0 ∈ 𝐏(ℝ) ∩ G`, with
  `m_0 ∈ M_P^+`, acts
  by `(n, a, m) ↦ (n_0 · (a_0 m_0) n (a_0 m_0)⁻¹, a_0 a, m_0 m)`, that
  conjugation by `g ∈ 𝐆(ℚ)` carries the decomposition for `(𝐏, K)` to that for
  `(g𝐏g⁻¹, gKg⁻¹)`, and that for `K′ = uKu⁻¹` with `u ∈ N_P` and
  the Levi lifts identified by conjugation by `u`, the `A`-coordinate satisfies
  `a_{K′}(g) = a_K(gu)`, equivalently `H_{P,K′}(g) = H_{P,K}(gu)`; it need not equal `a_K(g)`
  ([BKT], §2.2, p. 8; [BKT], (2.2), p. 8). *Needs:* AA.3.1; RepresentationTheory/LieGroups,
  layer 9; Tau Ceti `TauCeti.Cocharacter.parabolic`, `TauCeti.Cocharacter.leviDecompositionMulEquiv`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For the upper Borel of `SL₂`, `M_P = M_P^+ = {±I}` although `M_P^0 = {I}`;
    the residual factor is `SO(2)`, and `(x, a, k) ↦ n(x) diag(√a, 1/√a)k`.
  - For `P = 𝐆 = PGL₂`, `M_P = PGL₂(ℝ)` whereas `M_P^+ = PGL₂(ℝ)^+`;
    the class of `diag(−1,1)` belongs only to the full `M_P`.
  - For `P = 𝐆 = G_m`, the same squared-character construction gives `M_P = {±1}`,
    `M_P^+ = {1}` and `A_P = ℝ_{>0}`.
  - In `SL₂(ℝ)`, take `u = n(1)`, `k = [[0, −1], [1, 0]] ∈ SO(2)`. The upper-half-plane height of
    `ki` is `1` whereas that of `k(1 + i)` is `1/2`. Thus `a_K(k) = 1` but `a_{uKu⁻¹}(k) = 1/2` under
    the parameter `diag(√a, 1/√a)`.
- **Simple roots of P and truncated tori.** `Φ(A_P, N_P)` is the set of characters of `A_P` on
  `Lie N_P`; define `Δ(A_P, N_P) = {α_1, …, α_r}` as a `Finset`
  of positive characters of `A_P`, the unique set of `dim A_P` linearly independent roots of
  which every root is a nonnegative integral combination. For `t > 0` define
  the truncated torus `A_{P,t} = {a ∈ A_P : a^α > t for all α ∈ Δ(A_P, N_P)}`, and
  the corner coordinates `e_P(a) = (a^{−α_1}, …, a^{−α_r}) : A_P ≃ (Fin r → ℝ_{>0})`. Prove
  that `e_P` is a semialgebraic diffeomorphism and that
  `e_P '' A_{P,t} = Set.pi univ (fun _ => Ioo 0 t⁻¹)`, that is `e_P(A_{P,t}) = (0, 1/t)^r`
  ([BKT], §2.2, p. 8; §2.3, equation (2.4), p. 9). *Needs:* AA.3.2; ReductiveGroups, layer 7.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `SL_2` and the Borel, `Δ = {α}` with `diag(a, a⁻¹)^α = a²`.
  - For the Borel of `SL_3` the root `α_1 + α_2` is positive but not simple; truncating by it
    alone does not give `A_{P,t}`.
- **Siegel set for a fixed maximal compact.** For a `ℚ`-parabolic `𝐏`, a fixed maximal compact
  `K ⊂ G = 𝐆(ℝ)^+`, `t > 0` and bounded (relatively compact open semialgebraic) `U ⊂ N_P`,
  `W ⊂ M_P^+ K`, define the Siegel set `𝔖(𝐏, K, U, t, W) ⊂ G`,
  `𝔖 = U × A_{P,t} × W ⊂ G` in horospherical coordinates associated to `𝐏` and `K`; for a
  connected compact `M ⊂ K`, a Siegel set of `G/M` associated to `K` is the image of such a set.
  The set carrier itself permits arbitrary `U,W` and
  arbitrary quotient subgroup; the semialgebraicity statement adds the semialgebraic hypotheses
  in a faithful matrix realization. Any
  relatively compact pair of windows enlarges to relatively compact open semialgebraic windows,
  which therefore supplies these choices in the translation and finite-covering conclusions.
  `K` is fixed once and for all (BKT Definition 2.5 as
  corrected by the 2023 erratum). Prove the membership criterion in horospherical
  coordinates and that the Siegel set is monotone in `U`, `W` and antitone in `t`
  ([BKT], Definition 2.3, p. 8; [BKT erratum], §1.1, p. 1). *Needs:* AA.3.2.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `SL_2` and `K = SO(2)`, the image in `ℍ` is `{x + iy : x ∈ U, y > t}` when
    `W = M_P^+ K = K`.
  - For the upper Borel of `SL₂`, `U = {n(x) : −1 < x < 1}`, `t = 1` and the full residual
    window `W = K`, the image is `{x + iy : −1 < x < 1, y > 1}`; it excludes `i`
    and `2 + 2i`. The full residual window gives right
    `K`-invariance and retains both restrictions.
  - Siegel sets for different `K` are not interchangeable: for `SL_2`, `P` upper triangular and
    `x ≠ i` in `ℍ`, a Siegel set `B_N B_A K_x` is not contained in finitely many
    `SL_2(ℤ)`-translates of Siegel sets for `K_i` (erratum §1.6.1).
- **Translating and conjugating Siegel sets.** Prove that for `g ∈ 𝐆(ℚ)`, `g𝔖g⁻¹` is a Siegel
  set associated to `g𝐏g⁻¹` and `gKg⁻¹`; for `g ∈ G`, `𝔖g` is contained in a Siegel set for `𝐏` and `g⁻¹Kg`;
  and for `g ∈ 𝐏(ℝ) ∩ G`, `g𝔖` is contained in a Siegel set for `𝐏` and `K` (exactly, for the sets `U a A_{>0} W`
  of the erratum; for Definition 2.3's `A_{P,t}`, up to containment). Consequently, for
  `γ ∈ 𝐆(ℚ)^+`, `γ𝔖` is contained in a Siegel set associated to `γ𝐏γ⁻¹` and the same `K`
  ([BKT], Lemma 2.4, p. 8; [BKT erratum], Remark 1.1(1), p. 2). *Needs:* AA.3.2.
  *Lean:* none; specified in the README only.
- **Reduced positive forms.** For a finite-dimensional `ℚ`-vector space `V` with an ordered
  basis `e = (e_i)` of `V_ℚ` (integral bases of `V_ℤ` in BKT), `C > 0` and a positive definite
  symmetric form `b` on `V_ℝ`, call `b` `(e, C)`-reduced when its Gram matrix
  `B = (b(e_i, e_j))_{i,j}` in the basis `e` satisfies `RealSiegel.IsReduced C B`, that is,
  (1) `|b(e_i, e_j)| < C b(e_i, e_i)` for all `i, j`; (2) `b(e_i, e_i) < C b(e_j, e_j)` for `i < j`;
  (3) `∏_i b(e_i, e_i) < C det(B)`. Prove
  `IsReduced C B → C ≤ C′ → IsReduced C′ B`, and
  `IsReduced C B ↔ IsReduced C (λ • B)` for `λ > 0`; prove that for
  fixed dimension `n` and `C > 0` there is a constant `R(n, C) > 0` such that every `C`-reduced
  positive Gram matrix `b = Nᵀ diag(d) N` with `N` unit upper triangular and `d_i > 0` satisfies
  `|N_ij| ≤ R` for `i < j` and `d_i ≤ R d_{i+1}` for `0 ≤ i < n − 1` (the bound is uniform over
  `b`), and conversely that for fixed `n` and `R > 0` there is
  `C(n, R) > 1` such that every positive Gram matrix `b = Nᵀ diag(d) N` with `N` unit upper
  triangular, positive pivots `d_i`, `|N_ij| ≤ R` above the diagonal and `d_i ≤ R d_{i+1}` for
  `i < n − 1` is `C`-reduced ([BKT], Definition 4.11, p. 17). *Needs:* Tau Ceti `TauCeti.cholesky`.
  *Lean:* none; specified in the README only.

  The uniform Cholesky bounds are owned deductions from that definition, not
  claims stated in Definition 4.11. Writing `b_i = B_ii`, use
  `d_i ≤ b_i`, `∏ d_i = det B` and `∏ b_i < C det B` to obtain `b_i/C < d_i`.
  The triangular recursion for `N_ij` and `b_k < C b_i` for `k < i` then bound
  all entries by induction on `i`; `d_i/d_{i+1} < C²`. Conversely, bounded `N`
  and adjacent pivot ratios bound `b_i/d_i` by a finite geometric sum depending
  only on `n,R`, which supplies all three reducedness inequalities after enlarging `C`.
  Rank zero uses the empty product and requires `C > 1` for reducedness.

  **Checks.**
  - The identity matrix of size `n` is `(std, 2)`-reduced.
  - `diag(4, 1)` is not `(std, 2)`-reduced (condition (2) fails) although `diag(1, 4)` is.
  - In dimension one, every positive matrix is reduced for `C > 1`.

- **Scalar invariance of reduced forms.** For a positive definite real symmetric `n × n` matrix
  `B` (the Gram matrix of `b` in the basis `e`), `C > 0` and real `a > 0`, prove that `B` is
  `(e, C)`-reduced iff `aB` is `(e, C)`-reduced; consequently determinant normalization preserves
  reducedness ([BKT], §4.5, Definition 4.11, pp. 17–18 (arXiv v2)). *Needs:* AA.3.2.
  *Lean:* none; specified in the README only.
  **Checks.**
  - At `C = 2`, both one-dimensional forms `[1]` and `2[1]` are reduced.
  - The zero multiple of `[1]` is not reduced.
  - The multiple `−[1]` is not reduced.

- **The set `T_{e,C}` of reduced forms.** Define the set of reduced positive definite matrices
  `T_{e,C} = {b ∈ X : b is (e, C)-reduced} ⊂ X`, the space of positive definite forms on `V_ℝ`.
  Prove that it is semialgebraic in matrix-entry coordinates, that it is monotone in `C`, and
  that `T_{ge,C} = g·T_{e,C}` for `g ∈ GL(V_ℚ)` ([BKT], §4.5, p. 18 (arXiv v2); JAMS p. 933). *Needs:*
  AA.3.2; Tau Ceti `TauCeti.cholesky_mul_transpose`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - `1 ∈ T_{std,2}`.
  - `diag(1, 4) ∈ T_{std,2}` but its inverse `diag(1, 1/4)` is not.
  - In dimension one and `C > 1`, the reduced set is exactly the set of positive definite matrices.

- **Reduced forms and Siegel sets.** For a lattice `V_ℤ` in `V_ℚ`, an ordered integral basis `e`
  and `C > 0`, prove that the set of `(e, C)`-reduced positive definite forms lies in the image
  of a `GL_n(ℝ)` Siegel set in `GL_n(ℝ)/O(n)`, and that each such Siegel set has reduced-form
  image for some `C`. Restricting to Gram determinant one gives the corresponding statement for
  `SL_n(ℝ)/SO(n)`; for `n>0`, normalize an arbitrary form `B` by `det(B)^{−1/n} B`. Rank zero is a point. Rational bases are
  handled by the matching rational change of basis ([BKT], §4.5, p. 18 (arXiv v2); JAMS p. 933).
  The statement comprises the cofinality of reduced forms with the standard real Siegel domain of
  AA.3.3 in both directions, its determinant-one version, the fibres of the Gram map, and the
  identification of the standard domain with a Siegel-triple domain of AA.3.7.
  *Needs:* AA.3.2; Tau Ceti `TauCeti.cholesky`, `TauCeti.cholesky_mul_transpose`.
  *Lean:* none; specified in the README only.
- **Lower bound by diagonal entries.** Let `B` be a positive definite real symmetric `n × n`
  matrix with diagonal `d_k = B_kk` and `D ≥ 1` with `∏_k d_k ≤ D det B`. Prove that for every
  real vector `a` and every `k`, `aᵀ B a ≥ a_k² d_k / D`. This is an owned
  quantitative lemma supporting [BKT], Definition 4.11 and its following paragraph,
  pp. 17–18: the cofactor formula and Hadamard inequality give
  `(B⁻¹)_kk ≤ D/d_k`; Cauchy–Schwarz for the `B` inner product gives the result. *Needs:* Tau Ceti `TauCeti.cholesky_mul_transpose`.
  *Lean:* none; specified in the README only.
- **Transferring off-diagonal bounds to another basis.** Let `B` be the Gram matrix in an
  ordered basis `e′` of a positive definite form `b` with `|B_ab| ≤ C′ d_a` for all `a, b`, with
  `d_a ≤ C′ d_b` for `a < b`, and `∏ d_a ≤ C′ det B` (`C′ ≥ 1`). For a fixed basis
  `e_i = ∑_a A_ai e′_a` put `k_i = max{a : A_ai ≠ 0}`, `m_i = |A_{k_i,i}|`, `L_i = ∑_a |A_ai|`. Prove
  `|b(e_i, e_j)| ≤ C′³ L_i L_j m_i⁻² b(e_i, e_i)` for all `i, j`.
  This quantitative bound is our deduction supporting [BKT], Definition 4.11,
  pp. 17–18: summing the entry bounds gives `C′² L_i L_j d_{k_i}`;
  the preceding lower bound gives `b(e_i,e_i) ≥ m_i² d_{k_i}/C′`. *Needs:* AA.3.2.
  *Lean:* none; specified in the README only.
- **Basis change with determinant control.** Let `e`, `e′` be bases of `V_ℚ` (`m = dim V`) and
  `C, C′ ≥ 1`. Prove that if `b` is `(e′, C′)`-reduced and `∏_i b(e_i, e_i) ≤ C det(b in e)`, then
  `b` is `(σe, C″)`-reduced for the ordering `σ` of `e` that sorts the values `b(e_i, e_i)`, with
  `C″` depending only on `C`, `C′` and the change-of-basis matrix; hence `b` lies in one of the
  `m!` sets `T_{σe,C″}`. The sorting permutation is part of the conclusion ([BKT], §4.5, p. 18
  (arXiv v2); JAMS p. 933). The conclusion requires `C″>1` and
  monotonicity of the permuted diagonal.
  *Needs:* AA.3.2.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The sorting clause is needed. For `N ≥ 2`, `b = diag(1, N)` is `(std, 2)`-reduced
    (condition (1): `1 < 2`, `N < 2N`; (2): `1 < 2N`; (3): `N < 2N`), and in the swapped basis
    `e = (e₂, e₁)` its Gram matrix `diag(N, 1)` satisfies the determinant hypothesis with `C = 2`
    (`N ≤ 2N`). In `e` it is `(e, C″)`-reduced only for `C″ > N`, since condition (2) reads
    `N < C″·1`; as the change of basis is the same swap for every `N`, no `C″` depending on `C`,
    `C′` and the change-of-basis matrix alone works without re-sorting. Sorting the diagonal gives
    `σe = std`, where `b` is `(std, 2)`-reduced.
  - Rank zero: condition (3) for the empty basis reads `1 < C″·1` (empty product, determinant
    one), so the conclusion holds exactly for `C″ > 1`.

The connected real carrier `G` is the identity component of the existing infinite points over `ℚ`.
The real unipotent subgroup `N` lies in `G`. The real groups `A` and `M` are
conjugates by `u ∈ N(ℝ)` of the rational Levi's positive split component and full real norm-one
subgroup in the ambient infinite points. Put `M^+ = M ∩ G`; the residual factor is `M^+ K`.
The horospherical data require a continuous involutive group automorphism with fixed subgroup
`K`, inversion on `A`, preservation of `M^+`, and a coordinate homeomorphism whose inverse is
**multiplication**. Its logarithm on `A`
is pinned on every element of `A` by an equation using the Levi's rational
characters. The three coordinates have smooth local extensions
in every faithful rational matrix realization; the inverse is matrix multiplication.
The four-block graph `(g,n,a,m)` lies in the polynomial
set algebra. Thus regularity is a conclusion about the actual coordinates.
The corner chart is smooth and semialgebraic, and together with the pinned
homeomorphism below gives the stated smooth semialgebraic corner chart. The formula for the corner chart is
`a ↦ (exp(−α(log a)))_α`. Both the truncation formula and
the homeomorphism onto the positive orthant assume `X*(G)=0`; the latter pins the homeomorphism into
the positive orthant by its value on every element. Central split directions cannot be
recovered from root coordinates. **Check:** take `G=G_m`:
`A=ℝ_{>0}` has distinct elements, but every corner tuple is empty.

**Checks for these definitions and translations.**

| Interface | Checks |
|---|---|
| The real groups `N`, `A`, `M`, `M^+`, `M^+ K`, the horospherical data, the decomposition and the logarithm | `N=A=1` and `log=0` at one; `N=A=1` on `K`; a split element retains its `A`-coordinate |
| Fixed compact dependence | the Weyl element sends `i` to height 1 but `1+i` to height 1/2; the change-of-compact formula identifies this with the new compact's coordinate |
| Simple roots, truncated torus, corner chart | at `t=1` the identity is excluded if roots exist, corner `tuple=1`; in rank zero there are no inequalities and an empty tuple; root value 2 gives corner coordinate 1/2 and membership at `t=1` |
| Siegel sets and their quotient images | empty `U` gives empty set; the strict wall excludes one; for the upper Borel of `SL₂` with `U=n((−1,1))`, `t=1` and `W=K` the image is `−1<x<1`, `y>1`, excluding `i` and `2+2i`; the quotient is the literal image under the quotient map |
| Translation | no change at one; left `N`-translation moves exactly the `N`-window; the full `M^+ K`-window absorbs right `K`-translation |

The conjugation statements for the decomposition and for Siegel sets compare actual rationally
conjugate Hopf-ideal parabolics and conjugate compacts. The three coordinates conjugate separately, and the
conjugate Siegel set uses the conjugated windows with the same threshold. Right translation
and parabolic left translation are stated as containment with a possibly smaller positive
common threshold. Different root coordinates can require different shifts, so exact equality
requires the root-by-root translated cones in the erratum's convention.

**Checks for the quotient Siegel set.** An empty
window has empty image; the quotient by the identity subgroup
preserves membership; a nonempty Siegel set maps onto the
one-point quotient by the whole group. These check the literal-image definition
independently of any fundamental-domain assertion.

### 3.3 Primitive reduction and closed orbits

Use the points `WithConv (B →ₐ[F] R)` of a finite-type affine
Hopf group with coordinate algebra `B`. A rational representation is a coordinate
bialgebra map `r : O(GL_n) → B`; its matrix points over `R` are evaluation followed by
`GeneralLinear.pointsMulEquiv`. A closed embedding means `r` is surjective.
The real comparison identifies the infinite points `AdelicPoints.InfinitePoints ℚ B` with the
real points by evaluation
at the unique real place, using that place's completion equivalence. These are the
AA.1 point carriers, with Tau Ceti's point topology.
*Lean:* none; specified in the README only.

**Checks.** The trivial group's points are a singleton; the nontrivial element of order
two in `G_m(ℝ)` is retained; nontrivial `G_a` points over the dual numbers are retained.
The matrix points give the
supplier's `GL_n` identification, the constant identity representation of the trivial
group, and injectivity for a closed embedding. The real comparison is tested on
the identity, the rational
diagonal and equality of infinite points.

The standard real Siegel domain `Σ_n(u,t)` is the full real domain

`Σ_n(u,t) = {v diag(a) k : v upper unitriangular, |v_ij| ≤ u (i<j), a_i>0, a_i/a_(i+1) ≥ t, kᵀk=1}.`

Theorems about reduction use `u,t>0`. Both determinant signs occur through `O(n)`.
This is [Orr], §2.A, pp. 5–6; inversion converts [Platonov–Rapinchuk–Rapinchuk],
§4.2, pp. 205–208, from `KAU` with right arithmetic action to this `UAK` domain.
`gram g = (g⁻¹)ᵀg⁻¹` records the Gram matrix of the columns of `g⁻¹`.
These are positive forms, and equal
forms mean `h=gk` for an orthogonal `k`. The domain is cofinal
with the reduced sets `T_{e,C}` of AA.3.2 in both directions, changing the positive constants,
and this exact set is a domain of the triple defined
in AA.3.7, with its standard orthogonal compact. [BKT], §4.5, pp. 17–18.
*Lean:* none; specified in the README only.

**Checks.** The domain is a singleton in rank zero; in rank one it is
all of `GL_1(ℝ)`, including negative scalars. For `SL₂`,
`g=[[√y,x/√y],[0,1/√y]]`, `y>0`, lies in `Σ_2(u,t)` exactly when `|x|≤u` and
`y≥t`; its upper half-plane coordinate is `x+iy`.
The identity has the identity form; columns `(1,0),(1,2)` of `g⁻¹` give `[[1,1],[1,5]]`;
`g=diag(a,a⁻¹)`, `a≠0`, gives `diag(a⁻²,a²)`.

A reductive group with finite component group, over a characteristic-zero field, is a smooth
group every normal smooth unipotent subgroup of whose geometric fibre is trivial.
It allows finite component groups. Connected reductive groups in the supplier's sense
(`TauCeti.reductiveCommHopfAlgProperty`) are examples. [Borel], §5.3, p. 20.
*Lean:* none; specified in the README only.

**Checks.** `G_m` qualifies; `μ₂` qualifies
in characteristic zero; `G_a` does not.

For a Hopf ideal `I` defining `H⊆G`, an affine quotient consists of a finite-type
commutative coordinate algebra `A`, a faithfully flat map `π:A→O(G)` and a
coefficient-natural right action of `G`. Its pinning equations, for every `F`-algebra
`R`, are

`σ_R(g)=g∘π;  σ_R(g)=σ_R(h) ↔ gh⁻¹∈H(R); x·1=x;  (x·g)·h=x·(gh);  σ_R(g)·h=σ_R(gh).`

Thus the points `(A →ₐ[F] R)` of the quotient also define rational and adelic points.
Faithful flatness supplies local lifts; it does not assert that every rational
quotient point lifts rationally. The existence of the affine quotient assumes
both groups reductive with finite component groups. The closed-orbit realization uses a surjection
`F[X₁,…,X_n]→A` and the equation `j(x·g)=ρ(g⁻¹)j(x)`. This is a closed immersion;
faithful flatness and the fibre equation identify its geometric image with the
closed orbit of `j(σ(1))` and its scheme stabilizer with `H`.
[BHC], §3.8, p. 501; [Borel], §5.3, pp. 19–20, includes disconnected groups.
*Lean:* none; specified in the README only.

**Checks.** `G\G` is a point. The
projection for the identity subgroup is bijective on every coefficient algebra.
For `G_m` modulo `μ₂` there is a quotient coordinate pulling back to `T²` on `G_m`
and a rational quotient point taking value `2` that cannot lift to `G_m(ℚ)`.

A closed-orbit datum has a rational algebraic `GL_n` representation, a real vector `w`,
and two hypotheses: its complex orbit is the common zero locus of a set of complex
polynomials, and its real stabilizer is transpose-stable. Its action is `g ↦ ρ(g)w`.
For a rational basis `b`, the lattice of `b` consists exactly of the real
vectors `∑_j z_j b_j` with integer coefficients. The compact weight-bound and
lattice-finiteness theorems assume this carrier, positive `u,t`, and this full
rational lattice; the latter also allows a fixed rational left translate `cΣ`.
No boundedness or finiteness of the orbit intersection is a carrier axiom.
[BHC], §§5.3–5.4, pp. 504–506.
*Lean:* none; specified in the README only.

**Checks.** The zero orbit is admitted; the punctured affine line is excluded;
the action of `1` gives `w`.
The zero vector is fixed; weights `+1,−1` act at
`(1,1)` as `(a,a⁻¹)`, fixing the left-action convention.
The lattice is `{0}` in dimension zero; it has integer
coordinates in the standard basis; for the basis vector `1/2` it contains `1/2` but excludes
`1/4`.

The primitive region attached to `r, a, u, t, C` is the inverse image in the actual `AdelicPoints ℚ B`
of `⋃_{c∈C} c(Σ_n(u,t)a × GL_n(ℤ̂))`, using the real comparison and
the integral level of the standard `GL_n` model. Its reduction theorem assumes a closed
embedding, reductivity with finite component group, `det a=1`, transpose-stability of `aG(ℝ)a⁻¹`,
positive `u,t`, and the real covering `GL_n(ℝ)=GL_n(ℤ)Σ_n(u,t)`.
[Borel], Theorem 4.5, pp. 17–18.

**Checks.** `C=∅` gives the empty region;
the region includes the identity for `C={1}`, `a=1`, `u≥0`, `t≤1`;
for `G=GL_n`, `a=1`, `C={1}`, membership is equivalent
to membership of the real component in `Σ_n(u,t)` and of the finite component
in the standard integral level.

- **Reduction for `GL_n(ℝ)`.** (*gln-real-reduction*) For `n ≥ 1`, prove that there are `C > 0`
  and a standard Siegel set `𝔖 ⊂ GL_n(ℝ)` (with respect to `O(n)` and the upper triangular
  Borel) such that `GL_n(ℝ) = GL_n(ℤ)·𝔖`; equivalently every positive definite form is
  `GL_n(ℤ)`-equivalent to an `(e, C)`-reduced form for the standard basis `e`
  ([Platonov–Rapinchuk–Rapinchuk], Theorem 4.12, pp. 206–208, and Theorem 4.20,
  p. 220). The book uses a right arithmetic action and `KAU` coordinates;
  apply inversion to obtain our left action and `UAK` convention. This also
  reverses the simple-root ratios; do not carry the book's truncation sign
  unchanged into our coordinates. *Needs:* AA.3.2; Mathlib `ModularGroup.exists_smul_mem_fd`.
  *Lean:* `RealSiegel.exists_reduced_GLZ`, using `RealSiegel.IsReduced` (the reduced-form version).
- **`GLₙ` finite class number one over `ℚ`.** For `n ≥ 1` over the ground field `ℚ` (`ℤ` a PID; over
  a number field the double coset set is the class group), prove
  `GL_n(𝔸_{ℚ,f}) = GL_n(ℚ) GL_n(ℤ̂)`, and that the rational intersection with `GL_n(ℤ̂)` is
  `GL_n(ℤ)` ([Borel], §2.1–2.2, pp. 11–12; §4.4, p. 17). *Needs:* AA.1.4; AA.1.1.
  *Lean:* none; specified in the README only.
- **Adelic reduction for `GL_n` over `ℚ`.** For `n ≥ 1` and a standard Siegel domain `𝔖` of
  `GL_n(ℝ)` with `GL_n(ℝ) = GL_n(ℤ)·𝔖` (*gln-real-reduction*), prove
  `GL_n(𝔸_ℚ) = GL_n(ℚ) · (𝔖 × GL_n(ℤ̂))` ([Borel], Lemma 4.4, p. 17). *Needs:* AA.3.3.
  *Lean:* none; specified in the README only.
- **Real `GLₙ` Siegel overlap.** For `n ≥ 1`, an integer `d ≥ 1` and a standard Siegel domain `Σ`
  of `GL_n(ℝ)` in the left-quotient convention of *gln-real-reduction*, prove that the set of
  `γ ∈ GL_n(ℚ)` with `γ, γ⁻¹ ∈ d^{−1} M_n(ℤ)` and `γΣ ∩ Σ ≠ ∅` is finite; the same holds for two
  fixed rational translates of such domains, with `c_1, c_2 ∈ GL_n(ℚ)` fixed and the overlap
  condition `γc_1Σ ∩ c_2Σ ≠ ∅` ([Borel], §3.1 Lemma, p. 14; §3.3, p. 15). *Needs:* AA.3.3.
  *Lean:* none; specified in the README only.
- **Simultaneous self-adjointness.** For `n ≥ 1` and a finite nested chain
  `G_1 ⊃ G_2 ⊃ ⋯ ⊃ G_m` (`m ≥ 1`) of reductive real algebraic subgroups of `GL_n(ℝ)`, prove that
  one `a ∈ SL_n(ℝ)` makes every `a G_i(ℝ) a⁻¹` stable under transpose ([BHC], Theorem 1.9,
  p. 492). *Needs:* RepresentationTheory/LieGroups, layer 9.
  *Lean:* none; specified in the README only.
- **Reductive homogeneous spaces as closed orbits.** For a field `F` of characteristic `0`, a
  reductive (not necessarily connected) linear algebraic group `G` over `F` and a reductive
  closed `F`-subgroup `H ⊂ G`, prove that `H\G` is affine and has a `G`-equivariant closed
  immersion into a finite-dimensional rational `G`-representation, taking the identity coset to
  `w ∈ V(F)` with stabilizer `H`, and that the orbit of `w` is closed ([BHC], §3.8, p. 501; [Borel], §5.3, pp. 19–20 for disconnected groups). *Needs:* ReductiveGroups, layer 3; ReductiveGroups, layer 6.
  *Lean:* none; specified in the README only.
- **Closed-orbit weight bounds in a real Siegel domain.** (*closed-orbit-weight-bound*) Let
  `V` be a finite-dimensional rational representation of `GL_n` over `ℚ`, `w ∈ V(ℝ)` with closed
  `GL_n(ℂ)`-orbit and transpose-stable stabilizer in `GL_n(ℝ)`, `Γ ⊂ V(ℚ)` a lattice, and let
  `GL_n(ℝ)` act on the left with `Σ = ω·A_t·O(n)` a standard real Siegel domain for the upper
  triangular Borel and `O(n)` in the left-quotient convention of *gln-real-reduction* (BHC §5.3
  uses the equivalent right action `v·g = g⁻¹·v` and the inverse domain `O(n)·A_t⁻¹·ω⁻¹`). Prove
  that there is a compact `Q ⊂ GL_n(ℝ)` such that `Σ·w ∩ Γ ⊂ Q·w`; in particular the norms of
  these lattice points are uniformly bounded ([BHC], §5.3–5.4, pp. 504–506). *Needs:* AA.3.3.
  *Lean:* none; specified in the README only.
- **Closed-orbit lattice finiteness.** Under the hypotheses of *closed-orbit-weight-bound*
  (rational `GL_n`-representation `V` over `ℚ`, `w ∈ V(ℝ)` with closed orbit and
  transpose-stable stabilizer, `Γ ⊂ V(ℚ)` a lattice, `Σ` a left-convention standard Siegel
  domain), prove that `Σ·w ∩ Γ` is finite, and that the same holds for any other lattice of
  `V(ℚ)`, in particular after replacing `Σ` by `c·Σ` for fixed `c ∈ GL_n(ℚ)`, since
  `c·Σ·w ∩ Γ = c·(Σ·w ∩ c⁻¹Γ)` ([BHC], Lemma 5.4, pp. 505–506). *Needs:* AA.3.3.
  *Lean:* none; specified in the README only.
- **Compact finite parts give bounded denominators.** For `F` a number field, `G` a linear
  algebraic group over `F` with a rational representation `ρ : G → GL(V)` over `F`, `w ∈ V(F)`
  and compact `C ⊂ G(𝔸_{F,f})`, prove that there is a fractional `𝒪_F`-lattice `L ⊂ V(F)` such
  that `wρ(C) ∩ V(F) ⊂ L`; likewise (for `G = GL_n` and `ρ` the identity) a compact `C` bounds
  denominators of all entries of `g` and `g⁻¹` for `g ∈ C ∩ GL_n(F)` ([Borel], Lemma 4.3, p. 17).
  In a rational basis there is a nonzero
  `d ∈ 𝒪_F` with `d v_i ∈ 𝒪_F` for every rational vector in `wρ(C)`; the lattice can
  therefore be chosen as `d⁻¹𝒪_F^n`. Likewise one nonzero `d` simultaneously
  clears all entries of `ρ(γ)` and `ρ(γ)⁻¹` for rational `γ` whose finite diagonal lies in `C`.
  *Needs:* AA.1.2; AA.1.5.
  *Lean:* none; specified in the README only.
- **Reduction for reductive subgroups of `GL_n`.** Let `G ⊂ GL_n` be reductive over `ℚ` with
  `a(G(ℝ))a⁻¹` self-adjoint for some `a ∈ SL_n(ℝ)` (the self-adjoint embedding), and let `𝔖` be
  the left-quotient standard Siegel domain of *gln-real-reduction*. Prove that there are
  finitely many `c_i ∈ GL_n(ℚ)` such that `Ω = ⋃_i (c_i·(𝔖a × GL_n(ℤ̂)) ∩ G(𝔸))` satisfies
  `G(𝔸) = G(ℚ)·Ω` and `{γ ∈ G(ℚ) : γΩ ∩ Ω ≠ ∅}` is finite, and that the finite projection of `Ω`
  has compact closure (Borel §4.5 states the inverse set `⋃_i (a⁻¹𝔖⁻¹·GL_n(ℤ̂)·c_i⁻¹ ∩ G(𝔸))` for right
  quotients) ([Borel], Theorem 4.5, p. 17). *Needs:* AA.3.3.
  *Lean:* none; specified in the README only.
- **Rational points on closed orbits.** For `F` a number field, `G` a reductive `F`-group (not
  necessarily connected), `H ⊂ G` a reductive `F`-subgroup and `σ : G → H\G`, prove that
  `σ_𝔸(G(𝔸)) ∩ (H\G)(F)` is a finite union of `G(F)`-orbits ([Borel], Theorem 5.4, p. 20).
  *Needs:* AA.3.3; AA.1.4.
  *Lean:* none; specified in the README only.

### 3.4 Adelic reduction and arithmetic quotients

- **Adelic Siegel sets.** For a connected reductive group `G` over `F`, admissible `K`,
  `T_1 ∈ a_0` and a compact subset `ω ⊂ N_0(𝔸) M_0(𝔸)^1`, define
  the Siegel set `𝔖(T₁, ω) ⊂ AdelicPoints H`,

  `𝔖(T_1, ω) = {p a k : p ∈ ω, a ∈ A_0(ℝ)^0, k ∈ K, β(H_0(a) − T_1) > 0 for all β ∈ Δ_0}.`

  Prove that `x ∈ 𝔖(T₁, ω)` iff `x = p a k` with the stated
  conditions, that the Siegel set is antitone in `T₁`, coordinatewise for `Δ_0`, and
  monotone in `ω`, that `𝔖(T₁, ω) K = 𝔖(T₁, ω)`, and that it is
  stable under `A_G(ℝ)^0` ([Arthur], §8, p. 37). *Needs:* AA.3.1.
  *Lean:* none; specified in the README only.

  **Checks.**
  - In the real split-torus case, there are no root inequalities; with the whole compact
    residual factor the Siegel set is the whole real torus. Adelic compact windows need
    not give the whole adelic torus: for `G_m/ℚ`, `ω = {1}` and the usual maximal compact,
    a finite idele with nonzero valuation lies outside `ω A_G K`.
  - The modular fundamental domain is contained in `|x| < 1`, `y > 1/2`,
    while `3i/4` belongs to that strip but not to
    the fundamental domain.
  - `|x| ≤ 1/2`, `y ≥ √3/2` covers every modular orbit.
    With the strict convention of this roadmap, the strict inequality `y > √3/2` excludes the
    elliptic boundary orbit at `1/2 + i√3/2`; `y > t` covers
    for `0 < t < √3/2`. The same scalar quotient check applies to `GL₂/ℚ` with its standard
    compact. Changing a strict threshold to the critical value is not legitimate.
  - For `SL_2/ℚ`, some Siegel set with compact `ω` meets every `SL_2(ℚ)`-orbit in `SL_2(𝔸)` (at
    `∞` it contains the standard fundamental domain of `SL_2(ℤ)`).
  - For `SL₂/ℚ` choose the finite factor `SL₂(ℤ̂)`, real `N`-window `[−1, 1]`, and `A`-parameter
    `y > 1/2`. Both the identity and `n(1)` lie in this Siegel set; their ratio is a nontrivial
    rational element. Thus this specified Siegel set cannot be a fundamental domain with
    disjoint rational translates (the real coordinates already show this).
- **Siegel sets cover `G(F)\G(𝔸)`.** For a connected reductive group `G` over `F` and admissible
  `K`, prove that there are `T_1` and `ω` such that `G(𝔸_F) = G(F) 𝔖(T_1, ω)`
  (Borel–Harish-Chandra) ([Arthur], Theorem 8.1, p. 37; [Borel], Theorem 4.6, p. 18). For `GL₂`
  over a number field with its upper Borel this is the Siegel-set covering of
  AnalyticNumberTheoryPartII §5.3m. *Needs:*
  AA.3.4; AA.3.2; AA.1.4; Mathlib `ModularGroup.exists_smul_mem_fd`; AA.3.3.
  *Lean:* none; specified in the README only.
- **Siegel property.** For a connected reductive group `G` over `F`, admissible `K` and a Siegel
  set `𝔖 = 𝔖(T_1, ω)`, prove that `{γ ∈ G(F) : γ𝔖 ∩ 𝔖 ≠ ∅}` is finite (the finiteness condition
  of a fundamental set, [Borel], Definition 4.1, p. 17, which the Siegel-set fundamental sets of
  [Borel], Theorem 4.6, p. 18 satisfy; the real-group forms are [BKT], Proposition 2.7(2), p. 9,
  for connected semisimple `G` over `ℚ`, stated in AA.3.6, and [Orr], Theorem 2.3, p. 8, for the
  Siegel triples of connected reductive `G` over `ℚ`, stated in AA.3.7 as
  *triple-fundamental-set*; both depend on this subsection and are not inputs to it). *Needs:*
  AA.3.4; AA.3.3; AA.1.4.
  *Lean:* none; specified in the README only.
- **Finiteness of class numbers.** (*class-number-finite*) For every linear algebraic group `G`
  over `F` and every compact open subgroup `U ⊂ G(𝔸_{F,f})`, prove that the double coset space
  `G(F)\G(𝔸_{F,f})/U` is finite; equivalently `G(𝔸_F) = ⋃_{i=1}^h G(F) x_i G(F_∞) U` for finitely
  many `x_i` ([Borel], Theorem 5.1, p. 19; [Milne], Lemma 5.12, p. 57). For `GL₂` over a number
  field this is the class-number finiteness of AnalyticNumberTheoryPartII §5.3m, which for
  `U = GL₂(Ô_F)` counts the classes as `h_F` (`gl2_classNumber`). *Needs:* AA.1.5; AA.1.4;
  AA.3.4; AA.1.2; AA.3.3.
  *Lean:* `Reduction.finite_classes`.
- **Unipotent groups have class number one.** For a unipotent group `N` over `F` and compact
  open `U ⊂ N(𝔸_f)`, prove `N(𝔸_f) = N(F)U` ([Borel], Corollary 2.5, p. 13). *Needs:*
  GlobalNumberFields, layer 6; AA.1.3.
  *Lean:* none; specified in the README only.
- **Class numbers of semidirect products.** If `G = H ⋉ N` over `F` with `N` unipotent, prove
  that every double coset `G(F)\G(𝔸_f)/U` meets `H(𝔸_f)`, and that `G(F)\G(𝔸_f)/U` is finite if
  `H(F)\H(𝔸_f)/(U ∩ H(𝔸_f))` is finite for all compact open `U` ([Borel], Proposition 2.7, p. 13).
  The general statement assumes a normal
  smooth unipotent Hopf subgroup `N` and bijectivity of `N(R)×H(R)→G(R)` on every
  coefficient algebra. No reductivity of the complement is assumed.
  The Levi decomposition gives its Levi specialization. The induced surjection
  from the complement's double cosets gives the finiteness implication.
  *Needs:* AA.3.4; AA.1.3.
  *Lean:* none; specified in the README only.
- **S-arithmetic subgroups and independence of the model.** For any affine algebraic
  group `G/F` and finite `S ⊇ ∞`, define `Reduction.IsSArithmetic S Γ` for
  `Γ ≤ G(F)` to mean that `Γ` is commensurable with `Γ(M,S)` for some finite
  `S₀ ⊆ S` and `M : IntegralModel F H S₀`. Arithmetic means `S = ∞` (empty finite
  part). For any models `M` and `N` and fixed `S` containing both exceptional sets,
  prove that their global integral groups are
  commensurable. Their local compact open groups agree away from finitely many places;
  at the remaining places their intersections have finite index in each. Pulling these
  conditions back to `G(F)` proves the claim without enlarging the fixed `S`.
  Prove that every rational point commensurates every `S`-arithmetic subgroup, and that commensurability preserves
  `S`-arithmeticity. For any compact open `W ≤ G(𝔸_F^S)`, the rational subgroup
  `Γ_W = G(F) ∩ (G(F_S) × W)` is `S`-arithmetic; conversely every `S`-arithmetic
  subgroup is commensurable with such a `Γ_W`. In particular the `levelArithmetic`
  groups below are congruence-type arithmetic examples, not a definition of all arithmetic
  subgroups ([Conrad], Theorem 3.4(3), p. 5; [Milne], §3, p. 33 and §4,
  pp. 42–43, Proposition 4.1; [Platonov–Rapinchuk], §4.4, pp. 205–206).
  *Needs:* AA.1.1 (global integral points and existence of a model over `𝒪_F`);
  AA.1.2; Tau Ceti `TauCeti.PointTopology.isOpenEmbedding_mapValue_integer`,
  `TauCeti.PointTopology.isCompact_range_mapValue_integer` (compact open local integral points).
  *Lean:* `Reduction.IsSArithmetic` (the definition used in the arithmetic covolume criterion).

  **Checks.**
  - For `G_a/ℚ`, `ℤ` and `p⁻¹ℤ` are distinct commensurable arithmetic subgroups;
    their intersection has indices `1` and `p`.
  - A finite-index noncongruence subgroup of `SL₂(ℤ)` is arithmetic and is not
    `levelArithmetic 1 U` for any compact open `U ≤ SL₂(𝔸_f)` ([Milne], §4, p. 42).
  - For the standard `SL₂` model over `F = ℚ(√2)`, `π = 3+√2`, `π′ = 3−√2`,
    the groups `SL₂(𝒪_F[1/π])` and `SL₂(𝒪_F[1/7])` have infinite relative index.
    Model independence holds at fixed `S`; it does not assert commensurability after
    adding another place. Conjugation by any fixed `g ∈ SL₂(F)` does commensurate
    the first group without inverting `π′`.

- **Borel–Harish-Chandra criterion for arithmetic covolume.**
  For a connected reductive group `G` over any
  number field `F` and an arithmetic subgroup `Γ ≤ G(F)` (`Reduction.IsSArithmetic ∅ Γ`
  in the finite-place convention), prove that its diagonal image in `G(F_∞)` is discrete
  and `Γ\G(F_∞)` has finite invariant volume if and only if `X*_F(G) = 0`.
  For `F = ℚ` this is `Γ\G(ℝ)`; the general case follows by restriction of scalars,
  including the identification of rational character groups. The quotient retains the full
  split central direction. This criterion is separate from the norm-one adelic finite-volume
  theorem and from *arithmetic-quotient-finite-volume*, which divides out `A_G(ℝ)^0`
  ([Milne], Theorem 3.3(a), pp. 33–34). For `SL₂` over `ℚ` and `Γ = SL₂(ℤ)` the finite covolume
  is ProbabilisticAndMetricNumberTheory §4.9b (`modularQuotient_existsUnique_invariant`).
  *Needs:* AA.1.1; AA.1.4 (restriction of scalars); AA.2.2–AA.2.3;
  AA.3.4 (reduction theory and the arithmetic definition).
  *Lean:* `Reduction.arithmetic_finite_volume_iff`.

  **Checks.**
  - For `G_m/ℚ` and the standard model, `Γ(M,{∞}) = {±1}` and
    `{±1}\ℝ^×` has infinite multiplicative Haar volume. Dividing also by `ℝ_{>0}` gives a point.
  - For `SL₂/ℚ`, `SL₂(ℤ)\SL₂(ℝ)` is noncompact; its finite volume is the case of
    ProbabilisticAndMetricNumberTheory §4.9b.
  - For the norm-one group of a definite quaternion division algebra over `ℚ`,
    the real group is compact and its arithmetic quotients have finite volume.

- **Arithmetic subgroups attached to a level.** For any affine algebraic group `G` over the number field `F`,
  compact open `U ⊂ G(𝔸_{F,f})` and `x ∈ G(𝔸_{F,f})`, define
  `Reduction.levelArithmetic x U : Subgroup (G(F)) := G(F) ∩ x U x⁻¹`, `Γ_{x,U}`, viewed in
  `G(F_∞)` through the diagonal. Prove that its image in
  `G(F_∞)` is discrete, that
  `levelArithmetic (γ x u) U = γ (levelArithmetic x U) γ⁻¹` for `γ ∈ G(F)`, `u ∈ U`, and
  that for compact open `U′ ≤ U`, `levelArithmetic x U′` has finite
  index in `levelArithmetic x U`;
  for all `x, x′` and compact open `U, U′` the groups `Γ_{x,U}`
  and `Γ_{x′,U′}` are commensurable ([Milne], Lemma 5.13, p. 57).
  These groups are arithmetic by the preceding compact-open comparison. Discreteness needs
  only compactness of `U`; the finite-index and
  commensurability applications here use compact open levels.
  KleinianGroups, Layer 3, `isDiscrete_bianchi`
  states the imaginary-quadratic Bianchi special case, reconciled with this theorem by the
  integral-level and finite-centre adapter in **Downstream consumers**. *Needs:* §1.3; §1.5; §1.2.
  *Lean:* `Reduction.levelArithmetic` (the subgroup used to define neat levels).

  **Checks.**
  - For `GL_2/ℚ`, `levelArithmetic 1 GL_2(ℤ̂) = GL_2(ℤ)`.
  - `levelArithmetic x U` depends on `x` and not only on `U`: for `GL_2/ℚ` and `x = diag(p, 1)` at
    the place `p`, `levelArithmetic x GL_2(ℤ̂) = diag(p,1) GL_2(ℤ) diag(p,1)⁻¹ ≠ GL_2(ℤ)`.
  - For `GL₁/ℚ`, the level `ℤ̂^×` gives rational arithmetic group `{±1}`; the
    principal congruence level of modulus `3` gives `{1}`.
  - For `G_a/ℚ`, `x = 1` (the identity), `U = ℤ̂` and the compact non-open subgroup
    `U′ = {0}`, the rational intersections are `ℤ` and `{0}`. Their index is infinite,
    so compactness of `U′` alone does not give finite index.
  - At `x = 1` membership is the finite diagonal condition, and the
    whole finite group as level gives all rational points.

- **Component decomposition of a level quotient.** For any affine algebraic group `G` over the number field `F`,
  compact open `U` and representatives `x_1, …, x_h` of `G(F)\G(𝔸_{F,f})/U`
  (*class-number-finite*), prove that `[g_∞] ↦ [(g_∞, x_i)]` induces a homeomorphism
  `⊔_i Γ_{x_i,U}\G(F_∞) ≃ G(F)\G(𝔸_F)/U`, equivariant for the right action of `G(F_∞)`; the
  archimedean factor and the split centre are retained, and the finite set `G(F)\G(𝔸_f)/U` is in
  general not the whole quotient ([Milne], Lemma 5.13, p. 57; [Arthur], §2, p. 13). *Needs:*
  AA.3.4; AA.1.2. The right-action equation holds
  through the two induced quotient maps.
  *Lean:* none; specified in the README only.
  **Checks:** the finite representative is retained at the base point;
  different class indices stay separate; points within a component are identified
  exactly by the arithmetic left action.
- **Exponential integrability on the relative chamber.** For `r ≥ 0`, `a₀^G` a real vector
  space of dimension `r` with a Haar (Lebesgue) measure, `β_1, …, β_r` a basis of its dual,
  `c_1, …, c_r > 0` with `2ρ = Σ c_i β_i`, and `T ∈ a₀^G`, prove in independent root coordinates that the integral of
  `exp(−2ρ(H))` over `β_i(H) > β_i(T)` is finite. For `r = 0` the domain is the zero-dimensional
  point and has the chosen finite Haar mass. In the coordinates `x_i = β_i(H)`,
  the integral is `J ∏_i exp(−c_i β_i(T))/c_i`, where `J > 0` is the Haar Jacobian.
  This follows from Mathlib `integral_exp_mul_Ioi` and finite-product integration
  (`Mathlib/Analysis/SpecialFunctions/ImproperIntegrals.lean`, `integral_exp_mul_Ioi`). *Needs:* AA.3.1.
  *Lean:* none; specified in the README only.
  **Checks.**
  - In rank zero, coordinate Lebesgue measure gives integral `1`;
    a Haar measure with point mass `J` gives `J`.
  - On `x > 0`, `∫ exp(−x) dx = 1`, whereas `∫ exp(−2x) dx = 1/2`;
    the rate belongs in the denominator.
  - On `x > log 2`, `∫ exp(−x) dx = 1/2`, fixing the sign of
    the truncation parameter.

- **Siegel sets in `G(𝔸)^1` have finite measure.** For `G` connected reductive, `ω` compact and
  an adelic Siegel set `𝔖 = 𝔖(T₁, ω)`, prove that the measure of `𝔖 ∩ G(𝔸)^1` is finite
  (an owned deduction from the exponential chamber integral and the Iwasawa Jacobian,
  using the Siegel sets of [Arthur], §8, Theorem 8.1, p. 37).
  *Needs:* AA.3.4; AA.3.1; AA.2.2.
  *Lean:* none; specified in the README only.
- **Finite volume of `G(F)\G(𝔸)^1`.** For every connected linear algebraic group `G/F`,
  prove that `G(F)\G(𝔸_F)^1` has finite positive volume for the invariant quotient measure: [Platonov–Rapinchuk–Rapinchuk],
  Theorem 5.24, pp. 318–321, treats every connected linear algebraic group.
  Supply its characteristic-zero Levi decomposition (*Algebraic Levi decompositions*, AA.3.1),
  the compactness of the adelic quotient of a unipotent group, and product
  integration as owned inputs. The general statement is the existence of a finite invariant
  measure on the norm-one quotient; the reductive case
  retains the specified normalization. For a non-reductive `G` that measure is not given in
  advance: the Haar form of the conclusion (a fundamental domain for `G(F)` in `G(𝔸_F)^1` of
  finite Haar measure, as in the Lean statement) makes `G(𝔸_F)^1` unimodular by
  *finite-covolume-unimodular* (AA.2.3), which is the modular-character hypothesis of
  *quotient-measure* (AA.2.2) for the discrete subgroup `G(F)`.
  *Needs:* AA.3.4; AA.2.3; AA.2.1; AA.2.2; AA.3.1; AA.1.3 (*Rational points are discrete in the
  full adeles*: `G(F)` is discrete and closed, as *finite-covolume-unimodular* and
  *quotient-measure* require).
  *Lean:* `Reduction.exists_fundamentalDomain_normOne_lt_top` (connected linear algebraic groups).
- **Tamagawa numbers are finite.** For connected reductive `G`, prove that the Tamagawa number
  `τ(G)` of AA.2.4 is finite and positive ([Rosengarten], §1, p. 3). *Needs:* AA.3.4; AA.2.4.
  *Lean:* none; specified in the README only.
- **When `G(F)\G(𝔸)` has finite volume.** For a linear algebraic group `G` over `F`, prove that
  `G(F)\G(𝔸_F)` carries a nonzero `G(𝔸)`-invariant Radon measure of finite volume iff
  `X*_F(G°) = 0`, with `G°` represented by
  the largest geometrically connected closed subgroup: its Hopf ideal is minimal among
  those with geometrically connected quotient, and its existence is part of the target;
  `Reduction.finite_volume_iff` is the connected specialization (finite volume in the form of a
  fundamental domain of finite Haar measure).
  [Platonov–Rapinchuk–Rapinchuk], Theorem 5.22(2), pp. 314–316.
  **Checks:** the ideal is zero for connected `G`;
  the identity component of any
  finite characteristic-zero group has no characters; `G_m` retains its nonzero
  characters. *Needs:* AA.3.4; AA.2.1.
  *Lean:* `Reduction.finite_volume_iff` (connected groups).
- **Anisotropic groups have compact quotients.** For connected reductive `G` over `F` whose
  derived group is `F`-anisotropic (equivalently, `G` has no proper `F`-parabolic subgroup;
  equivalently, every rational cocharacter `G_m → G` is central),
  prove that `G(F)\G(𝔸_F)^1` is compact ([Borel], Theorem 5.8, p. 22; [Arthur], §4, p. 21).
  The Lean statement is the equivalence: a compact set meets every `G(F)`-orbit of `G(𝔸_F)^1`
  exactly when every rational cocharacter is central (on every coefficient algebra, its points
  commute with all points of `G`).
  *Needs:* AA.3.4; AA.3.1; ReductiveGroups, layer 7.
  *Lean:* `Reduction.exists_compact_normOne_iff` and `Reduction.IsCentralCocharacter`.

  **Checks.**
  - `F^×\𝔸_F^1` is compact.
  - The trivial cocharacter (the counit followed by the unit of `F[T,T⁻¹]`) is central for every
    `H`.
  - For `G_m` every cocharacter `T ↦ T^k` is central.
  - For `GL₂` the cocharacter with coordinate map `X₁₁ ↦ T`, `X₂₂ ↦ 1`, `X₁₂, X₂₁ ↦ 0` (so
    `det⁻¹ ↦ T⁻¹`) is not central: over `R = F` its point `diag(2, 1)` does not commute with
    `[[1,1],[0,1]]`, the two products being `[[2,2],[0,1]]` and `[[2,1],[0,1]]`.
- **Isotropic groups have noncompact quotients.** For connected reductive `G` over `F` with a
  proper `F`-parabolic subgroup, prove that `G(F)\G(𝔸_F)^1` is not compact; precisely,
  `G(F)\G(𝔸)^1` is compact iff `G(F)` has no nontrivial unipotent element iff `G^der` is
  `F`-anisotropic ([Borel], Theorem 5.8, p. 22; [Arthur], §4, p. 21). *Needs:* AA.3.1; AA.1.3;
  ReductiveGroups, layer 7; AA.2.1.
  *Lean:* `Reduction.exists_compact_normOne_iff`.

  **Checks.**
  - `SL₂(F)\SL₂(𝔸_F)` is not compact.
- **Cocompact arithmetic groups contain no unipotents.** Let `G` be connected reductive over
  `ℚ` and `Γ = G(ℚ) ∩ U` for a compact open `U ⊂ G(𝔸_f)`. Prove that if `Γ\G(ℝ)` is compact then
  `Γ` contains no nontrivial unipotent element ([BKT], Remarks 1.4(1), p. 5). *Needs:* AA.3.4.
  *Lean:* none; specified in the README only.
- **S-arithmetic subgroups are lattices.** Let `G` be connected reductive over `F` with
  `X*_F(G)=0` (in particular, connected semisimple), `S` a
  finite set of places containing the archimedean ones, and `Γ_S ≤ G(F)` an
  `S`-arithmetic subgroup as defined above. Prove that its diagonal image is a lattice in
  `G(F_S) = ∏_{v∈S} G(F_v)`, cocompact iff `G` is `F`-anisotropic. This applies in particular
  to `Γ(M,S)` for `M : IntegralModel F H S₀`, `S₀ ⊆ S`, and to
  `G(F) ∩ (G(F_S) × U^S)` for compact open `U^S ≤ G(𝔸_F^S)`
  ([Rapinchuk], §2.6, p. 16; [Borel], Introduction, p. 6; §8, pp. 26–30).
  *Needs:* AA.3.4; AA.1.2; AA.1.3.
  *Lean:* none; specified in the README only.

  **Checks.**
  - At `S = ∞`, the standard `SL₂` model gives an arithmetic lattice at infinity;
    every subgroup commensurable with it is also a lattice.
  - Over `ℚ`, `SL₂(ℤ[1/p])` is a lattice in `SL₂(ℝ) × SL₂(ℚ_p)` and is not cocompact.
  - For the standard multiplicative model, `{±1}` in `ℝ^×` has infinite covolume;
    the rational-character hypothesis cannot be removed.

- **Arithmetic lattices in a real Lie group.** Let `G` be a real Lie group with finitely many
  connected components and identity component `G⁰`, and let `Γ ≤ G` be a lattice: a discrete
  subgroup with a `MeasureTheory.IsFundamentalDomain` of finite Haar measure, as in AA.2.3.
  Semisimplicity of `G⁰` is not a hypothesis of the predicate; it is a consequence of it (see the
  Checks). Define `Γ` to be an *arithmetic lattice* when there exist a connected semisimple
  group `𝐇` over `ℚ` (AA.1.1, with `𝐇(ℝ)` carrying the evaluation topology, under which it is a
  real Lie group with finitely many connected components and `𝐇(ℝ)⁰` is an open subgroup of
  finite index, by *Archimedean points are a Lie group with finitely many components* in
  AA.1.2), a continuous surjective homomorphism `p : 𝐇(ℝ)⁰ → G⁰` with compact kernel, and an
  arithmetic subgroup `Γ_𝐇 ≤ 𝐇(ℚ)` (`Reduction.IsSArithmetic ∅ Γ_𝐇`) such that
  `p(Γ_𝐇 ∩ 𝐇(ℝ)⁰)` is commensurable with `Γ ∩ G⁰`. Prove that the condition does not depend on
  the choice of `Γ_𝐇` within its commensurability class (model independence above:
  commensurable `Γ_𝐇` have commensurable images), that it depends only on the commensurability
  class of `Γ`, and that it is stable under the automorphisms of `G` (compose `p` with the
  automorphism, which preserves `G⁰`). Prove that `p(Γ_𝐇 ∩ 𝐇(ℝ)⁰)` is a lattice in `G⁰`:
  `Γ_𝐇 ∩ 𝐇(ℝ)⁰` has finite index in `Γ_𝐇` because `𝐇(ℝ)⁰` has finite index in `𝐇(ℝ)`, so it
  is commensurable with `Γ_𝐇` and is itself an arithmetic subgroup of `𝐇(ℚ)` (commensurability
  preserves arithmeticity, *S-arithmetic subgroups and independence of the model*), hence a
  lattice in `𝐇(ℝ)` by *S-arithmetic subgroups are lattices* at `S = ∞` (its hypothesis
  `X*_ℚ(𝐇) = 0` holds because `𝐇` is semisimple); it is then a lattice in the open subgroup
  `𝐇(ℝ)⁰` for the restricted Haar measure, because the intersection with `𝐇(ℝ)⁰` of a
  fundamental domain `D` for `Γ_𝐇 ∩ 𝐇(ℝ)⁰` in `𝐇(ℝ)` is a fundamental domain for
  `Γ_𝐇 ∩ 𝐇(ℝ)⁰` in `𝐇(ℝ)⁰` (the translate into `D` of an element of `𝐇(ℝ)⁰` by an element
  of `Γ_𝐇 ∩ 𝐇(ℝ)⁰` stays in `𝐇(ℝ)⁰`; the exceptional null set of `D` meets `𝐇(ℝ)⁰` in a null
  set). This restriction step is applied to a fundamental domain for the subgroup
  `Γ_𝐇 ∩ 𝐇(ℝ)⁰`, not for `Γ_𝐇` (see the Checks). Next, `p` is open by
  `MonoidHom.isOpenMap_of_sigmaCompact` (`𝐇(ℝ)⁰` is σ-compact and `G⁰` is locally compact
  Hausdorff) and has compact kernel, hence is proper, so it carries the discrete subgroup
  `Γ_𝐇 ∩ 𝐇(ℝ)⁰` to a discrete subgroup, and the surjection
  `(Γ_𝐇 ∩ 𝐇(ℝ)⁰)\𝐇(ℝ)⁰ → p(Γ_𝐇 ∩ 𝐇(ℝ)⁰)\G⁰`, whose fibres are orbits of the compact group
  `ker p`, carries finite volume to finite volume by the quotient-measure identity of AnalyticNumberTheoryPartII §5.3k
  applied to `G⁰ = 𝐇(ℝ)⁰/ker p` ([Milne], Proposition 3.6, pp. 34–35, whose argument this is).
  For `𝐇 = Res_{k/ℚ} 𝐇′` with `𝐇′` absolutely simple over a totally real field `k`,
  `𝐇(ℝ) = ∏_σ 𝐇′^σ(ℝ)` over the real embeddings `σ` of `k` (AA.1.4), and when `G⁰` is simple
  compactness of `ker p` forces all factors but one to be compact
  ([Milne], §3, pp. 33–35; [Borel], §8, pp. 26–30). *Needs:* AA.1.1; AA.1.2 (*Archimedean
  points are a Lie group with finitely many components*); AA.1.4 (restriction of scalars);
  AA.1.5 (*The modular character on compact and central elements*: the modular characters of
  `𝐇(ℝ)⁰` and of the compact `ker p` are both trivial on `ker p`, as the quotient-measure
  identity requires);
  AnalyticNumberTheoryPartII §5.3k (quotient measures); AA.2.3; AA.3.4 (`Reduction.IsSArithmetic`, model independence
  and commensurability preserving arithmeticity, *S-arithmetic subgroups are lattices*); Mathlib
  `MeasureTheory.IsFundamentalDomain`, `MonoidHom.isOpenMap_of_sigmaCompact`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G = PSL₂(ℝ)`, `𝐇 = SL₂/ℚ` and `p` the projection, `PSL₂(ℤ)` and every subgroup
    commensurable with it are arithmetic lattices; for subgroups of `GL₂(ℝ)` commensurable
    with `SL₂(ℤ)` this is Mathlib's `Subgroup.IsArithmetic`.
  - For `n ≥ 2`, `G = SO₀(n,1)`, `k` totally real and `f` a quadratic form over `k` in `n+1`
    variables of signature `(n,1)` at the identity embedding and definite at every other real
    embedding, `SO(f)(𝒪_k) ∩ G` is an arithmetic lattice with `𝐇 = Res_{k/ℚ} SO(f)`: `SO(f)` is
    connected semisimple because `n+1 ≥ 3`, `𝐇(ℝ)⁰ = SO₀(n,1) × ∏_{σ≠id} SO(n+1)`, and `ker p`
    is the product of the definite factors, so the definition cannot require `ker p = 1`.
  - The passage to the identity component: for `𝐇 = PGL₂/ℚ` and `Γ_𝐇 = PGL₂(ℤ)`,
    `𝐇(ℝ)⁰ = PSL₂(ℝ)` has index two in `PGL₂(ℝ)` and `Γ_𝐇 ∩ 𝐇(ℝ)⁰ = PSL₂(ℤ)` has index two
    in `PGL₂(ℤ)`. A fundamental domain `D₀` for `PSL₂(ℤ)` in `PSL₂(ℝ)` is also one for `PGL₂(ℤ)`
    in `PGL₂(ℝ)`, since `PGL₂(ℤ)` meets both components, while `D₀ ∪ γD₀` with
    `γ = [diag(−1,1)]` is one for `PSL₂(ℤ)` in `PGL₂(ℝ)`, of twice the measure; its
    intersection with `PSL₂(ℝ)` is `D₀`. So the covolume of `Γ_𝐇 ∩ 𝐇(ℝ)⁰` in `𝐇(ℝ)⁰` equals
    the covolume of `Γ_𝐇` in `𝐇(ℝ)` here, and a definition that compared `p(Γ_𝐇)` instead of
    `p(Γ_𝐇 ∩ 𝐇(ℝ)⁰)` would not even have a map to apply.
  - Negative control for the restriction step: the restricted set must come from a fundamental
    domain for the subgroup `Γ_𝐇 ∩ 𝐇(ℝ)⁰`. For `𝐇 = 𝔾_m`, `Γ_𝐇 = {±1}` and
    `D = ((0,∞) ∖ [1,2]) ∪ −[1,2]`, `D` is a fundamental domain for `{±1}` in `ℝ^×`, but
    `D ∩ ℝ_{>0} = (0,∞) ∖ [1,2]` misses `[1,2]` and is not a fundamental domain for
    `{±1} ∩ ℝ_{>0} = {1}` in `ℝ_{>0}`; the fundamental domain `D ∪ −D = ℝ^×` for `{1}`
    restricts to the whole of `ℝ_{>0}`, as it must.
  - Negative control: the predicate forces `G⁰` to be semisimple, since `G⁰ ≅ 𝐇(ℝ)⁰/ker p` has
    Lie algebra a quotient of the semisimple Lie algebra of `𝐇`. For `G = ℝ` and
    `Γ = ℤ = 𝔾_a(ℤ)`, `Γ` is a lattice and an arithmetic subgroup of `𝔾_a(ℚ)`
    (`Reduction.IsSArithmetic ∅`), but not an arithmetic lattice: a continuous homomorphism from
    a connected semisimple Lie group to `ℝ` is trivial. Likewise at `n = 1`: for `k = ℚ(√2)` and
    `f = x² − √2 y²`, `SO(f)` is the one-dimensional norm-one torus of `ℚ(2^{1/4})/ℚ(√2)`, so
    `𝐇 = Res_{k/ℚ} SO(f)` is a torus; `SO(f)(𝒪_k) ∩ SO₀(1,1)` is the group of relative norm-one
    units of `ℚ(2^{1/4})` positive at the chosen real place, infinite cyclic (unit ranks `2` and
    `1`), a cocompact lattice in `SO₀(1,1) ≅ ℝ_{>0}` that is not an arithmetic lattice.

- **Finitely many `G(𝒪)`-orbits on rational flags.** For `F` a number field, `G` connected
  reductive over `F` (Borel 7.3 allows any connected `G`; the consumers need only reductive `G`)
  and `P` parabolic over `F`, prove that `(G/P)(F)` is a finite union of orbits of an arithmetic
  subgroup; equivalently `G(F) = ⋃_{i∈I} Γ x_i P(F)` with `I` finite ([Borel], Lemma 7.2 and
  Theorem 7.3, p. 25). *Needs:* AA.3.4; AA.3.1.
  *Lean:* none; specified in the README only.
- **Arithmetic quotients have finite volume.** (*arithmetic-quotient-finite-volume*) For
  connected reductive `G` over `F` and `Γ = G(F) ∩ U` with `U ⊂ G(𝔸_{F,f})` compact open, prove
  that `Γ \ (G(F_∞)/A_G(ℝ)^0)` has finite invariant volume ([Borel], Theorem 5.6, p. 21). *Needs:*
  AA.3.4; AA.2.1.
  *Lean:* none; specified in the README only.
- **Arithmetic quotients of anisotropic groups are compact.** For `G` connected reductive, in
  the setting of *arithmetic-quotient-finite-volume*, prove that `Γ \ (G(F_∞)/A_G(ℝ)^0)` is compact
  iff `G^der` is `F`-anisotropic; for `H = SL_1(D)` with `D` a central division algebra of degree
  `≥ 2` over `F`, `H(F)\H(𝔸_F)` and `Γ\H(F_∞)` are compact ([Borel], Theorem 5.6(ii), p. 21).
  The general division-algebra statement assumes connected
  reductivity, no rational characters, a closed matrix embedding, and a rational basis
  identifying every rational matrix with left multiplication by a unit of a
  finite-dimensional division algebra. It concludes compactness of both full quotients.
  For `SL₁(D)`, the left regular embedding and semisimplicity provide these hypotheses;
  nilpotence of `a−1` in a division algebra forces `a=1`.
  *Needs:* AA.3.4.
  *Lean:* none; specified in the README only.

**Checks for the window carrier.** The chosen window `ω = {1}` contains one.
For `SL₂/ℚ`, the allowed window `ω = {n(1)}` and the empty window exclude one.
`H_P` vanishes throughout every allowed window, so a positive split component with nonzero
logarithm is excluded. The subgroup inclusions in these formulas are the original
quotient-coordinate pullbacks.

The adelic Siegel-set carrier allows arbitrary windows; compactness and
`ω ⊆ N_P(𝔸) M_P(𝔸)^1` are explicit hypotheses of the reduction theorems.
The covering, finite-overlap and finite-measure theorems use the minimal
standard parabolic (the Hopf ideal of `P` equal to that of `P₀`); no covering or finiteness is
assumed as input. The finite-measure theorem measures the set in the **norm-one subgroup**, not its
ambient Haar measure. Empty relative roots are identified with the absence of
nontrivial `F`-cocharacters in the actual derived Hopf quotient, equivalently with the centrality
of every rational cocharacter. Compactness of the norm-one quotient is characterized both in the
anisotropic-derived form and through the actual dynamic parabolic
predicate. Finiteness of rational flags is finiteness of the arithmetic/parabolic double cosets.

**Checks for the adelic set definition.** An empty
window gives the empty set. One lies in the singleton-window set exactly when every simple
root evaluates negatively on T. For `G_m/ℚ`, `A K ≠ G_m(𝔸)` for the singleton
window, detecting the finite idele valuations that root inequalities alone miss.

For the S-arithmetic target, the `S`-points are the product of all infinite factors
and the finite factors indexed by `S`, and the projection and the diagonal evaluate precisely
these factors. The congruence-type `S`-arithmetic group of a finite level `U` consists of
rational points whose finite components outside `S` agree with some element of `U`; this is
`Γ_W` for the projection `W` of `U` to the away-`S` factors. General `S`-arithmetic
subgroups are those commensurable with a model's `Γ(M,S)`. The target states discreteness,
finite covolume and the anisotropy criterion for compactness. Finite covolume and compactness require
`X*_F(G)=0`, which includes the semisimple setting in the target.

**Checks.** `S = ∞` recovers `levelArithmetic 1 U`;
the `GL₁` rational element `p` is `S`-arithmetic when `S` contains `p` but
not at the ordinary integral level; for the trivial group the `S`-arithmetic group is everything.

For a finite-dimensional **central** division algebra `D/F`, the target
constructs `SL₁(D)` as a Hopf-ideal quotient of the
left regular `GL_n`. A splitting isomorphism `D⊗F̄≃M_d(F̄)` pins its geometric
points: left multiplication by a unit whose determinant in `M_d` is one.
Characteristic zero makes this geometric equation determine the subgroup scheme.
The target supplies semisimplicity and compactness of both the full adelic quotient
and every compact-open-level arithmetic quotient at infinity. The splitting
isomorphism is supplied by Mathlib's algebraically closed Wedderburn theorem;
the descended Hopf ideal and arithmetic conclusion are owned here.
[Platonov–Rapinchuk–Rapinchuk], §2.3.1, pp. 90–91, Proposition 2.29,
Example 4.46, pp. 252–253, and Theorem 5.24.

**Checks.** `D=F` gives the identity group;
`diag(2,1/2)` has reduced norm one after splitting;
reduced norm `−1` on `diag(−1,1)` is distinguished
from determinant `1` of left multiplication on `M₂`. The latter determinant
cannot replace the reduced norm in the defining equation.

### 3.4a Tamagawa numbers of `G_m` and of groups with a unipotent radical

In this subsection `κ_F = Res_{s=1} ζ_F(s)` (Mathlib `NumberField.dedekindZeta_residue`), and `ν_T`
is Tate's measure on `𝔸_F^×`, the measure `d^×x` of AnalyticNumberTheoryPartII §5.3j, with local
factors `ν_{T,v}`; it is `|d_F|^{−1/2}` times the measure `d^×x` of AA.0.4.

- **The Tamagawa number of `G_m`.** (*tamagawa-multiplicative-group*) For every number field `F`,
  prove `τ(G_m) = 1` for the Tamagawa measure of AA.2.4 (convergence factors
  `(1 − q_v^{−1})^{−1}`, leading coefficient `κ_F`). Equivalently: let `𝔸_F^1` carry the measure
  `μ^1` with `ν_T = μ^1 ⊗ d|x|/|x|` under `𝔸_F^× = 𝔸_F^1 × ℝ_{>0}` (AA.2.1,
  *split-centre-decomposition* for `G = G_m`, where `A_{G_m}(ℝ)^0` is `ℝ_{>0}` embedded diagonally
  at the archimedean places), `|x|` being the idele norm; in the diagonal coordinate `t` the norm
  is `t^{[F : ℚ]}`, so `d|x|/|x| = [F : ℚ]·dt/t`. This `μ^1` is the measure induced by `ν_T` and
  the Lebesgue measure on `a_{G_m}` normalized by the lattice `Hom(X*_F(G_m), ℤ) = ℤ`, the
  logarithm being `H_{G_m}(x) = log|x|`. Then `μ^1(F^×\𝔸_F^1) = κ_F`. Consequently
  `τ(Res_{E/F}G_m) = 1` for every finite extension `E/F` of number fields.
  ([Tate], §4.3: the volume `κ_F` of the norm-one idele classes, for the measure with `dt/t` in the
  coordinate `t = |x|`; §4.4: the residue of the zeta integral; [Oesterlé], Chapter I, Example 5.14
  (2), p. 25, for the reading `τ(G_m) = 1`; [Oesterlé], Chapter II, Theorem 1.3, p. 27, with
  Chapter I, Example 5.14 (2), for `τ(Res_{E/F}G_m) = 1`, as in Chapter IV, proof of Theorem 3.2,
  p. 56.)

  *Route.* Take `f = ⊗_v f_v ∈ S(𝔸_F)` (AnalyticNumberTheoryPartII §5.3h) with `f_v ≥ 0`,
  `f_v = 1_{𝒪_v}` for almost all `v`, and `f̂(0) = ∫_{𝔸_F} f ≠ 0` for the self-dual measure (for
  instance the standard Gaussians at the archimedean places and `1_{𝒪_v}` at every finite place).
  The zeta integral `Z(f, s) = ∫_{𝔸_F^×} f(x)|x|^s dν_T(x)` converges for real `s > 1`, and both
  computations below are for real `s > 1` only. First, split at `|x| = 1`, write
  `ν_T = μ^1 ⊗ d|x|/|x|` and apply Poisson summation (AnalyticNumberTheoryPartII §5.3h, for the
  idele acting by scalars) to `Σ_{ξ∈F} f(ξx)` on `|x| < 1`:
  `Z(f, s) = I(s) + μ^1(F^×\𝔸_F^1)·(f̂(0)/(s − 1) − f(0)/s)`, where
  `I(s) = ∫_{|x|≥1} (f(x)|x|^s + f̂(x)|x|^{1−s}) dν_T(x)` converges for every `s` and is continuous
  in `s`, and the volume is finite because `F^×\𝔸_F^1` is compact (AA.3.4, *Anisotropic groups
  have compact quotients*); so `(s − 1)Z(f, s) → μ^1(F^×\𝔸_F^1)·f̂(0)` as `s → 1^+`.
  Second, `Z(f, s) = ∏_v z(f_v, 1, s)` for the local zeta integrals of AnalyticNumberTheoryPartII
  §5.3j. Let `S` be the finite set of the archimedean places, of the places with `𝔇_v ≠ 𝒪_v` and
  of those with `f_v ≠ 1_{𝒪_v}`; for `v ∉ S`, `z(1_{𝒪_v}, 1, s) = (1 − q_v^{−s})^{−1}`, so the
  Euler product (Tau Ceti `TauCeti.dedekindZeta_eulerProduct_hasProd`) gives
  `Z(f, s) = ζ_F(s)·∏_{v∈S} z(f_v, 1, s)L_v(s)^{−1}`, with `L_v(s) = (1 − q_v^{−s})^{−1}` at finite
  `v` and `L_v = 1` at archimedean `v`. Each of these finitely many factors is holomorphic on
  `Re s > 0` (AnalyticNumberTheoryPartII §5.3j), and at `s = 1` it is `∫ f_v dx_v` for the
  self-dual measure (the factor `(1 − q_v^{−1})^{−1}` of `ν_{T,v}` cancels `L_v(1)^{−1}`), while
  `∫ 1_{𝒪_v} dx_v = 1` for `v ∉ S`. With Mathlib `NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT`,
  `(s − 1)Z(f, s) → κ_F·f̂(0)`. Comparing the two limits, `μ^1(F^×\𝔸_F^1) = κ_F`. Finally,
  `∏_v λ_v|dx/x|_v` is the measure `d^×x` of AA.0.4 (`λ_v|dx/x|_v` gives `𝒪_v^×` volume one at
  finite `v`; `dx/|x|` on `ℝ`, `2 dx dy/|z|_ℂ` on `ℂ`), which is `|d_F|^{1/2}ν_T`, so
  `τ_{G_m} = |d_F|^{−1/2}κ_F^{−1}∏_v λ_v|dx/x|_v = κ_F^{−1}ν_T`; `H_{G_m}` carries the
  lattice-normalized Lebesgue measure of `a_{G_m}` to `d|x|/|x|`, so the measure induced on
  `𝔸_F^1` is `κ_F^{−1}μ^1`, and `τ(G_m) = 1`. Over `E`, `τ(G_m) = 1` and AA.2.5
  *tamagawa-restriction-scalars* give `τ(Res_{E/F}G_m) = 1`.
  *Needs:* AA.0.4; AA.2.1; AA.2.4; AA.2.5 (*tamagawa-restriction-scalars*); AA.3.4;
  AnalyticNumberTheoryPartII §§5.3h, 5.3j; Tau Ceti `TauCeti.dedekindZeta_eulerProduct_hasProd`;
  Mathlib `NumberField.dedekindZeta_residue`, `NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - `F = ℚ`: `κ_ℚ = 1`; `ℚ^×\𝔸_ℚ^1` has the fundamental domain `{1} × ℤ̂^×`, of `μ^1`-measure
    `∏_p ν_{T,p}(ℤ_p^×) = 1 = κ_ℚ`; and directly, the Tamagawa factors
    `(1 − p^{−1})^{−1}|dx/x|_p(ℤ_p^×) = 1` give `τ(G_m) = 1`.
  - `F = ℚ(i)`: `κ_F = 2π·R·h/(w·√|d_F|) = 2π/(4·2) = π/4` (`r_2 = 1`, `R = h = 1`, `w = 4`,
    `|d_F| = 4`). As `h = 1`, `F^×\𝔸_F^1` is the quotient of `S^1 × ∏_v 𝒪_v^×` by `μ_4`. At the
    complex place `2 dx dy/|z|_ℂ = dθ ⊗ d|z|_ℂ/|z|_ℂ`, so `μ^1` is `dθ` times the product of the
    `ν_{T,v}` on the `𝒪_v^×`, of total mass `∏_v N(𝔇_v)^{−1/2} = 1/2`, and
    `μ^1(F^×\𝔸_F^1) = 2π·(1/2)/4 = π/4 = κ_F`. In the diagonal coordinate `t` (positive reals at the
    complex place) the norm is `t²`; normalizing with `dt/t` instead of `d|x|/|x|` would double `μ^1`
    and give `π/2`. Without the factor `ρ_{G_m}^{−1} = κ_F^{−1}`, the Tamagawa volume would be `π/4`
    instead of `1`.

- **Groups with a unipotent radical: the Tamagawa number.** (*tamagawa-number-unipotent-radical*)
  For `G = M ⋉ N` as in AA.2.6 *tamagawa-measure-unipotent-radical*, give `a_G = a_M` the Lebesgue
  measure `du` normalized by `Hom(X*_F(G), ℤ) = Hom(X*_F(M), ℤ)` (the normalization of AA.2.4
  *Tamagawa number*), and let `μ^1` be the Haar measure of `G(𝔸)^1` with
  `∫_{G(𝔸)} f dτ_G = ∫_{a_G} ∫_{G(𝔸)^1} f(s(u)g) dμ^1(g) du`
  for nonnegative Borel `f` and a section `s` of `H_G : G(𝔸) → a_G` (the translate is on the left:
  `A_M(ℝ)^0` is not central in `G(𝔸)`, and `τ_G` is only a left Haar measure); equivalently
  `μ^1 = τ^1_M ⊗ τ_N` under `(m, n) ↦ mn`, with `τ^1_M` the measure on `M(𝔸)^1` of AA.2.4
  *Tamagawa number*. It depends neither on `s` nor on the Levi subgroup. When `det Ad|_{Lie N}` has
  absolute value one on `M(𝔸)` (for instance when `M` has no nontrivial `F`-rational character),
  `G(𝔸)` is unimodular, and `τ_G`, which is `τ_M ⊗ τ_N` under `(m, n) ↦ mn` (AA.2.6), is also
  `τ_N ⊗ τ_M` under `(n, m) ↦ nm`. Define `τ(G) = μ^1(G(F)\G(𝔸)^1)`, with counting measure on
  `G(F)`; for `N = 1` this is the Tamagawa number of AA.2.4, which it extends. It is finite by AA.3.4
  (*Finite volume of `G(F)\G(𝔸)^1`*). Prove: `τ(N) = 1` and `τ(G) = τ(M)`; in particular
  `τ(G_a) = 1`; and, for a finite extension `E/F` of number fields and `G = M ⋉ N` as above over
  `E`, `τ(Res_{E/F}G) = τ(G)`.
  ([Oesterlé], Chapter I, Definitions 5.9, p. 24, and 5.12, p. 25, for the measure on `G(𝔸)^1` and
  the Tamagawa number of a connected linear group, and Example 5.14 (1), p. 25, for `τ(G_a) = 1`;
  Chapter III, Theorem 5.3, p. 41, relates the Tamagawa numbers of the terms of an exact sequence,
  which gives `τ(N) = 1` for unipotent `N` over a number field along a composition series with
  quotients `G_a`, as its Introduction, p. 13, observes; Chapter II, Theorem 1.3, p. 27, gives the
  invariance under restriction of scalars for every connected linear group.)

  *Route.* The measure: by AA.2.6, `τ_G = ∫_{M(𝔸)}∫_{N(𝔸)} f(mn) dτ_N dτ_M`, and
  `τ_M = τ^1_M ⊗ du` through `M(𝔸) = M(𝔸)^1 × A_M(ℝ)^0` with `A_M(ℝ)^0` central in `M(𝔸)` (AA.2.1,
  AA.2.4); with `s(u) ∈ A_M(ℝ)^0` this is the displayed formula for `μ^1 = τ^1_M ⊗ τ_N`, a Haar
  measure of `G(𝔸)^1` because conjugation by `M(𝔸)^1` preserves `τ_N` (its modulus `|χ(m)|_𝔸` is
  `1` there). For another section `s′(u) = s(u)g_u`, `g_u ∈ G(𝔸)^1`, the formula is unchanged by
  left invariance of `μ^1`, and the formula determines `μ^1`; so `μ^1` depends neither on `s` nor on
  the Levi subgroup. `τ(N) = 1` by induction along the filtration of AA.2.6: `N(R) → (N/N_1)(R)` is
  onto for `R = F, F_v, 𝔸` (vector groups have trivial `H^1`; for `R = F, F_v`, ReductiveGroups
  Layer 6A, item 1), `N(F)\N(𝔸)` fibres over `(N/N_1)(F)\(N/N_1)(𝔸)` with fibre `N_1(F)\N_1(𝔸)`,
  the quotient measures compose in stages (AnalyticNumberTheoryPartII §5.3k), and `τ(G_a) = 1` (the
  Tamagawa measure of `G_a` is the self-dual measure, AA.2.4, for which `F\𝔸_F` has volume one,
  AnalyticNumberTheoryPartII §5.3h). For `G`: `G(F) = M(F)N(F)`, so `G(F)\G(𝔸)^1` fibres over
  `M(F)\M(𝔸)^1` (in the coordinates `mn`) with fibre `m^{−1}N(F)m\N(𝔸)` over the class of `m`;
  conjugation by `m` scales `τ_N` by `|det(Ad(m)|_{Lie N})|_𝔸^{±1} = |χ(m)|_𝔸^{±1}`, which is `1` on
  `M(𝔸)^1`, so every fibre has volume `τ(N)`; Fubini for `μ^1 = τ^1_M ⊗ τ_N` gives
  `τ(G) = τ(M)τ(N) = τ(M)`. Restriction of scalars: the Weil restriction of `M × N ≅ G` gives
  `Res_{E/F}(M ⋉ N) = Res_{E/F}M ⋉ Res_{E/F}N` (AA.1.4), with `Res_{E/F}N` unipotent and
  `Res_{E/F}M` connected reductive (over an algebraic closure `F̄`,
  `Res_{E/F}G ⊗_F F̄ ≅ ∏_σ G ⊗_{E,σ} F̄` over the embeddings `σ : E → F̄`); so
  `τ(Res_{E/F}(M ⋉ N)) = τ(Res_{E/F}M)` by the clause just proved over `F`,
  `τ(Res_{E/F}M) = τ(M)` by AA.2.5 *tamagawa-restriction-scalars*, and `τ(M) = τ(M ⋉ N)` by the same
  clause over `E`.
  *Needs:* AA.1.4; AA.2.1; AA.2.4; AA.2.5 (*tamagawa-restriction-scalars*); AA.3.4; AA.2.6
  *tamagawa-measure-unipotent-radical*; AnalyticNumberTheoryPartII §§5.3h, 5.3k; ReductiveGroups
  Layer 6A (item 1).
  *Lean:* none; specified in the README only.

  **Checks.**
  - The Borel subgroup `B = G_m ⋉ G_a` of `SL_2`: `τ(B) = τ(G_m) = 1` (with
    *tamagawa-multiplicative-group*), while `B(F)\B(𝔸)` has infinite volume and `B(𝔸)` is not
    unimodular; `τ` is taken on `B(𝔸)^1`.
  - The Heisenberg group `1 → G_a → N_3 → G_a² → 1`: two steps of the filtration give
    `τ(N_3) = 1·1 = 1`.
  - `M = 1`, `N = G_a` over `E`: an `F`-basis of `E` gives `Res_{E/F}G_a ≅ G_a^{[E:F]}`, and both
    sides of the restriction clause are `1`.
  - The side of the translate matters. For the affine group `{y ↦ ay + b} = G_m ⋉ G_a` of the
    line, with `(a, b)(a′, b′) = (aa′, ab′ + b)`, the left Haar measure `da db/a²` of its real
    points (`a > 0`) is `(da/a)·db′` in the coordinates `(a, 0)(1, b′)` but `(da/a)·(db/a)` in the
    coordinates `(1, b)(a, 0)`: only the left translate gives a product of `da/a` with the Haar
    measure `db′` of the normal factor.

### 3.5 Algebraic heights

- **Rational-point Arakelov comparison.** Identify
  the adelic height on `g ∈ G(F)` with DiophantineApproximationAndTranscendence's
  relative projective `arakelovMulHeight`
  of the tuple indexed by `Bool × Fin m × Fin m`, containing the entries of
  `ρ(g)` and `ρ(g)⁻¹`. Its finite factors use normalized `|π_v|=N(v)⁻¹`; at infinity
  they use the `ℓ²` norm to exponent `mult(v)`. For `d=[F:ℚ]`, the absolute
  Arakelov height is `height(Δg)^(1/d)`, equivalently the adelic height is the
  d-th power of the absolute height. For `m=0`, the empty tuple and the adelic
  representation both have height one; raw `height2` is zero on this tuple.
  Consume `arakelovMulHeight_eq_height2` and the extension-power consequence of
  `height2_baseExtension`: for an embedding `f : F → E` of number fields and any finite tuple `y`,
  `arakelovMulHeight (f ∘ y) = arakelovMulHeight y ^ [E:F]`, including at zero.
  The supplier is DiophantineApproximationAndTranscendence §2.5,
  **Relative Euclidean projective normalization**, which owns the tuple-height carrier on
  finite index types and the extension transport; no tuple height is pinned in Tau Ceti.
  This comparison uses its relative height and the formula of *adelic-height*.
  *Needs:* DiophantineApproximationAndTranscendence §2.5, **Relative Euclidean projective
  normalization**; AA.3.5 (*adelic-height*).
  *Lean:* none; specified in the README only.

  **Checks.**
  - Rank zero gives one for both the adelic height and the relative projective height
    of the empty tuple; raw `height2` gives zero.
  - The entry tuple of `(I₂,I₂⁻¹)` gives relative height `2^[F:ℚ]` and absolute
    height two, including over quadratic `F`.
  - The rational `GL₁` point 2 gives `sqrt(17)`: the tuple `(2,1/2)` has archimedean
    factor `sqrt(17)/2` and 2-adic factor 2.
  - After base change of the same point to a quadratic field `E`, the relative height of
    `(2,1/2)` is `sqrt(17)² = 17`, while the absolute height stays `sqrt(17)`.

- **Local polynomial comparison for algebraic heights.** Define the local height at a finite
  place as the maximum of the normalized absolute values of entries of `r(g)` and its inverse,
  and at an infinite place as their combined Hilbert–Schmidt norm to the
  archimedean multiplicity. Both are one in rank zero. For `F` a number field, `G` an affine
  algebraic group over `F`, closed immersions `σ : G → GL_m` and `τ : G → GL_{m′}` over `F`, and
  local norms as in *adelic-height* applied to `σ ⊕ σ^∨` and `τ ⊕ τ^∨` (dual-augmented norms),
  prove that there are integers `N ≥ 1` and positive `c_v`, with `c_v = 1` at almost all finite
  places, such that `‖τ(g)‖_v ≤ c_v ‖σ(g)‖_v^N`; the statement includes inverse coordinates
  and is stated at finite and at infinite places ([Arthur], §13, p. 70). *Needs:* AA.1.1; AA.1.5.
  *Lean:* none; specified in the README only.

  **Checks.**
  - Rank zero gives local height one at every place.
  - The identity gives one at finite places and `sqrt(2m)^mult` at infinity.
  - Local heights are unchanged by inversion. These local formulas agree with the factors in
    the height formula of *adelic-height*.
- **Properness of dual-augmented adelic height.** For `F` a number field, `G` an affine
  algebraic group over `F`, `σ : G → GL_n` a closed immersion over `F`, `r` containing `σ ⊕ σ^∨`,
  and local norms normalized as in *adelic-height*, prove that the product height of
  *adelic-height* has compact sublevel sets: at infinity it bounds both `σ(g)` and `σ(g)⁻¹`; at
  finite `v` its value is `≥ 1` and, when not integral in both directions, is `≥ q_v`. A height
  bound therefore allows only finitely many exceptional finite places ([Arthur], §13, p. 70).
  *Needs:* AA.1.2; AA.1.3; AA.3.5.
  *Lean:* none; specified in the README only.
- **Polynomial count of rational coordinates.** For a number field `F`, an integer `d ≥ 1`,
  absolute values normalized for the product formula (`|·|_v = |·|^{[F_v:ℝ]}` at archimedean
  `v`) and `R ≥ 1`, prove that the number of `a ∈ F^d` with
  `∏_v max(1, |a₁|_v, …, |a_d|_v) ≤ R` is at most `C R^N`, for constants `C, N` depending only on
  `F, d` ([Arthur], §13, p. 70). *Needs:* GlobalNumberFields, layer 6.
  *Lean:* none; specified in the README only.
- **Height functions on `G(𝔸)`.** (*adelic-height*) For an affine algebraic group `G` over the number field `F`,
  choose a faithful `F`-algebraic representation `r : G → GL_m` containing a representation and
  its dual (and, if needed, a trivial summand), so the resulting height is proper and each local
  norm is at least `1`; arbitrary abstract faithful point representations do not suffice. Define
  the height `‖·‖_r : AdelicPoints H → ℝ`, `‖x‖_r = ∏_v ‖r(x)_v‖_v`, using the entrywise maximum
  of normalized absolute values at finite `v` and the Hilbert–Schmidt norm raised to the
  archimedean multiplicity `[F_v:ℝ]` at infinity; the height of `r` already uses
  `r ⊕ r^∨`, and the displayed product is its defining formula in positive rank (the inequalities
  below are also satisfied by `‖·‖_r²` or any power, so they do not fix the function). Prove
  `‖x y‖_r ≤ ‖x‖_r ‖y‖_r`, that
  `‖x⁻¹‖_r ≤ C ‖x‖_r^N` for some `C, N`, that
  `{x | ‖x‖_r ≤ t}` is compact for a suitable `r`, and that
  the sublevel set in `G(F)` is finite and `#{γ ∈ G(F) | ‖γ‖_r ≤ t} ≤ C t^N`, using the proper-height and counting results of this
  subsection ([Arthur], §13, p. 70). *Needs:* AA.1.1; AA.1.5; AA.1.3; AA.1.4; AA.3.5.
  *Lean:* none; specified in the README only.

  Arthur's formulas (13.2)–(13.4), p. 70, use a matrix height over `ℚ`.
  The extension here to affine algebraic groups uses closed immersions and polynomial
  expressions in matrix entries and inverse entries; properness and rational counting are
  supplied by the preceding targets for affine groups. Restriction of scalars gives the
  number-field version;
  adjoining the dual fixes inversion symmetry, and normalized local absolute values
  supply the stated exponents. These normalizations are part of the height formula, rather
  than a quotation of Arthur's chosen embedding.

  **Checks.**
  - The zero-dimensional representation has height `1`; the empty Hilbert–Schmidt norm
    itself is `0`, so this case is defined separately. A counting assertion includes
    finiteness: Lean assigns `Set.ncard = 0` to the infinite set `ℕ`.
  - For `GL₁/ℚ` with the standard character `r(x) = [x]`, so `r ⊕ r^∨ = diag(x, x⁻¹)`, `‖x⁻¹‖ = ‖x‖`; the real local factor is
    `sqrt(x² + x⁻²)`, and each finite factor is `max(|x|_p, |x⁻¹|_p)`.
  - If `G(F_∞)` is noncompact the height is unbounded on `G(𝔸)`; a height built from finite
    places only would be bounded on `G(F_∞)` and fail the compactness of height balls.
  - For `GL₂/ℚ` with the standard representation, `‖1‖ = √4 = 2`; `‖·‖²`
    satisfies all the inequalities above and gives `4`.
  - For `G_a/ℚ` embedded by `t ↦ [[1,t],[0,1]]`, the dual-augmented local factors are
    `sqrt(4 + 2t²)` at infinity and `max(1, |t|_p)` at finite places. This nonreductive
    group has the same proper-height construction and polynomial comparison.
- **Comparison of heights.** For any affine algebraic group `G` over the number field `F` and two proper
  `F`-algebraic height representations `r, r′` satisfying *adelic-height* (both algebraic and
  defining proper heights controlling their inverses), prove that there are `C, N > 0` with
  `‖x‖_{r′} ≤ C ‖x‖_r^N` for every `x ∈ G(𝔸_F)`, and conversely; and that multiplication on either
  side by a fixed compact subgroup changes these heights by bounded factors ([Arthur], §13,
  p. 70). *Needs:* AA.3.5.
  *Lean:* none; specified in the README only.
- **Heights on Siegel sets.** The statement uses a positive-definite real
  seminorm on the existing `a_P` vector space (so its addition is not replaced). For a connected reductive group `G` over `F` and a Siegel set
  `𝔖(T_1, ω)`, prove that there are `c, C > 0` such that for `x = pak`,
  `c e^{c‖H_0(a)‖} ≤ ‖x‖ ≤ C e^{C‖H_0(a)‖}` (any norm on `a_0`); in particular `log‖x‖` and
  `‖H_0(x)‖` are comparable on `𝔖 ∩ G(𝔸)^1` up to constants ([Arthur], §13, p. 70). *Needs:*
  AA.3.5; AA.3.4; AA.3.1.
  *Lean:* none; specified in the README only.

### 3.6 Cusps for one fixed maximal compact

- **Finitely many cusps.** The statement uses actual rational
  conjugation of Hopf ideals on every coefficient algebra. For `G` connected reductive over a number field `F` and the arithmetic subgroup
  `Γ=levelArithmetic 1 U` for compact open `U`, prove that there are only finitely many `Γ`-conjugacy classes of `F`-parabolic
  subgroups ([BKT], Proposition 2.7(1), p. 9; [Borel], Theorem 7.3, p. 25). *Needs:* AA.3.1; AA.3.4.
  *Lean:* none; specified in the README only.
- **Finitely many fixed-`K` Siegel sets cover.** The statement
  supplies a complete irredundant list of arithmetic conjugacy classes of rational
  parabolics, their fixed-`K` data, relatively compact open windows and positive thresholds,
  covering the connected real group modulo its level arithmetic group. The window enlargement
  of AA.3.2 supplies semialgebraic windows without changing this list or losing coverage; the
  covering of a connected reductive group by the domains of one Siegel triple is
  *triple-fundamental-set* (AA.3.7). For `G` connected semisimple over `ℚ`, `Γ`
  arithmetic, `K` fixed and `M ⊂ K` compact, let `𝐏_1, …, 𝐏_k` represent the `Γ`-conjugacy
  classes of `ℚ`-parabolics. Prove that there are Siegel sets `𝔖_i = U_i × A_{𝐏_i,t_i} × W_i`
  associated to `𝐏_i` and the same `K` whose images cover `Γ\G/M` ([BKT], Proposition 2.7(1),
  p. 9; [BKT erratum], §1.1, p. 1). *Needs:* the preceding bullet; AA.3.2; AA.3.4.
  *Lean:* none; specified in the README only.
- **Finite overlaps of Siegel sets.** The statement allows two
  parabolics and independently chosen positive thresholds, at the same `K`. For Siegel sets `𝔖_1, 𝔖_2` associated to the same `K`,
  prove that `{γ ∈ Γ : γ𝔖_1 ∩ 𝔖_2 ≠ ∅}` is finite, and that the same holds for the relatively
  compact closures of their unipotent and Levi factors ([BKT], Proposition 2.7(2), p. 9).
  *Needs:* AA.3.2; AA.3.3.
  *Lean:* none; specified in the README only.
- **Deep Siegel sets of distinct parabolics are disjoint.**
  The statement compares distinct Hopf ideals. For distinct `ℚ`-parabolics
  `𝐏_1 ≠ 𝐏_2` and fixed bounded `U_i`, `W_i` (one `K`), prove that the Siegel sets `𝔖_1, 𝔖_2` are
  disjoint once `t_1, t_2` are sufficiently large ([BKT], Proposition 2.7(5), p. 9). *Needs:*
  AA.3.2; ReductiveGroups, layer 7.
  *Lean:* none; specified in the README only.
- **Inequivalent cusps separate.** The statement
  quantifies over the actual arithmetic image in the real identity component. If `𝐏_1` and `𝐏_2` are not `Γ`-conjugate, prove that for
  fixed `U_i`, `W_i` and all sufficiently large `t_1, t_2`, `γ𝔖_1 ∩ 𝔖_2 = ∅` for every `γ ∈ Γ`
  ([BKT], Proposition 2.7(3), p. 9). *Needs:* the preceding bullets; AA.3.2.
  *Lean:* none; specified in the README only.
- **Deep self-intersections come from the parabolic.**
  The statement concludes membership in the original parabolic. For fixed `U`, `W` and sufficiently
  large `t`, prove that a Siegel set `𝔖` for `𝐏` and `K` satisfies `γ𝔖 ∩ 𝔖 = ∅` for every
  `γ ∈ Γ ∖ Γ_𝐏`, where `Γ_𝐏 = Γ ∩ 𝐏(ℚ)` ([BKT], Proposition 2.7(4), p. 9). *Needs:* the
  preceding bullets; AA.3.2.
  *Lean:* none; specified in the README only.
- **Comparison of Siegel-set conventions.** Fix a triple compact `K`. For a standard
  rational parabolic `P` above its minimal `P₀`, relatively compact `U,W`, and `t>0`,
  prove that the horospherical domain lies inside one triple
  domain. For `P=P₀`, prove cofinality in both directions on
  the real identity component, with `K⁺=K∩G(ℝ)⁺` and changed positive thresholds.
  The converse is not asserted for a larger parabolic: for `P=G=SL₂` the domain from a bounded
  horospherical window cannot contain a noncompact minimal-parabolic domain.
  Prove that any triple domain for `K` lies inside a single rational
  translate of one for another fixed minimal parabolic and the same `K`.
  [BKT], §2.2, p. 8; [Orr], §§2.B–2.C, pp. 6–7. *Needs:* AA.3.2; AA.3.1.
  *Lean:* none; specified in the README only.

### 3.7 Subgroup containment and orbit maps

All groups in this subsection are connected reductive algebraic groups over `ℚ`;
real points may be disconnected. The general objects below are specified in the README only;
the compact norm-one torus below provides matrix Checks.

An algebraic Cartan datum on a group with coordinate algebra `B` specifies a faithful rational
matrix representation `ρ`, a positive
real form `b`, and a real algebraic involution `θ` of `G_ℝ` with the equation
`ρ(θ(g))=b⁻¹ρ(g⁻¹)ᵀb`. Its compact subgroup is exactly `Fix(θ)` and is maximal
among compact subgroups. This inverse-adjoint realization imposes algebraic Cartan
compatibility, in addition to compactness. Such data exist for
every connected reductive group. The LieGroups roadmap's `CartanInvolution` instead
uses smooth manifolds and the Lie algebra; this carrier records the algebraic
realization needed for rational parabolics. [BHC], §§1.1, 1.6–1.9, pp. 486, 489–492.

**Checks.**
- In the standard representation of `SL₂` with `b = I`,
  `θ(diag(2,1/2)) = diag(1/2,2)`.
- Its compact subgroup `K = SO₂(ℝ)` contains `[[0,−1],[1,0]]`.
- The upper unipotent `[[1,1],[0,1]]` is outside `K`.
- The reflection `diag(−1,1)` lies in `O₂(ℝ)` but is outside `SL₂(ℝ)`.

A Siegel triple consists of relative root data (AA.3.1), its minimal parabolic,
a Cartan datum, and `u∈N(ℝ)`. Its real split torus, positive component and norm-one
Levi factor are pinned by

`S = u S₀(ℝ) u⁻¹,      θ(S)=S,      A=S⁰, M = u {m∈M₀(ℝ) : |χ(m)|=1 for every χ∈X*_ℚ(M₀)} u⁻¹, logA(a)(χ) = log |χ(u⁻¹au)|  (χ∈X*_ℚ(M₀)),`

where `M₀ = Z_G(S₀)` is the rational minimal Levi of AA.3.1.

The equation for `S` also specifies its real algebraic group: base change the
rational split torus, then conjugate by the real point `u` on every real algebra.
Thus `logA : A → a₀ = a_{P₀} = a_{M₀}`, the full minimal-Levi character space of AA.3.1,
central split directions included; it does not take values in the ambient `a_G`, and the
projection `a₀ → a_G` of AA.3.1 is a separate map. A root `α` of `S₀` need not be a rational
character of `M₀`, so `logA(a)(α)` means the value at `α` of the canonical lift
`a₀ → Hom(X*(S₀), ℝ)` of AA.3.1. A triple exists with
a given Cartan compact and a given rational minimal parabolic.
Its `N` is the actual real unipotent radical; the window group is `N M⁰`, where `M⁰` is
`M`'s own identity component. This differs from `M_P^+ = M_P ∩ 𝐆(ℝ)^+` in AA.3.2:
for the upper Borel of `SL₂`, `M⁰={I}` while `M_P^+={±I}`.
[Orr], Lemma 2.1 and §2.B, pp. 6–7.

**Checks.** For `G_m`, `S=G_m(ℝ)` with no simple roots;
for the trivial group `A=N=1`; with `K=SO₂` the tilted torus is excluded.
For the standard `SL₂` triple (`u=1`, diagonal `S₀`), `a_{SL₂}=0` while `a₀≅ℝ`, and
`logA(diag(2,1/2))(α) = log 4` for the simple root `α(diag(t,t⁻¹)) = t²`.
For `G_m`, `logA(a)(id) = log|a|` is the untruncated central direction of `a₀≅ℝ`;
for the trivial group `a₀=0`.
The defining stability equation is checked as well. For `G_m`, `N=M⁰=1` and `NM⁰={1}`; for the
trivial group that set is the whole one-point group; for a standard `SL₂` triple,
`N={[[1,x],[0,1]]}`, `M⁰=1`, and `NM⁰=N`.

A window of a triple is a compact `Ω⊆NM⁰` together with `t>0`. The two set definitions
are the cone `{a∈A : exp(logA(a)(α))≥t for all simple α}` and
the domain `Ω·cone(t)·K`. These use weak inequalities; the comparison with the horospherical
Siegel sets of AA.3.2 changes thresholds when passing to their strict inequalities. Membership in
the domain is the literal three-factor formula, and the domain grows when the window is enlarged
and the threshold lowered. [Orr], §2.B, item (4), pp. 6–7.

**Checks.** The empty
and singleton-identity windows are allowed at `t=1`, and `t=−1` is excluded.
The cone leaves all central split directions
untruncated, includes `1` at `t=1`, and excludes it at `t=2` when roots exist.
An empty window gives an empty domain; the domain contains `1` when `1∈Ω` and
`t≤1`; it is `AK` when roots are absent and `Ω={1}`.

An embedding of groups with coordinate algebras `B` and `H` is a surjective coordinate bialgebra
map `B→H`, with its point maps. Compatibility of triples `T_H`, `T_G` along it requires compact
inclusion `K_H⊆K_G`, torus inclusion `S_H⊆S_G`, `N_H⊆N_G`, and a homomorphism
`res:X*(S_G)→X*(S_H)`. Its character equation is
`χ_G(u_G⁻¹e(u_H s u_H⁻¹)u_G)=res(χ_G)(s)` for every real split-torus point.
Thus restriction and the dual real-character-space map are fixed by the
algebraic embedding; they are not independent maps of abstract root systems. The ambient
Cartan involution stabilises `S_H`. Full-torus intersections can have finite components
outside `S_H`; character restriction uses the inclusion alone.
[Orr], §§4.B–4.C, pp. 17–22; [Orr–Schnell], §§A,E.

**Checks.**

- The identity embedding is the identity on every coefficient algebra.
- A closed embedding is injective on points, and the identity group has trivial image.
- For `H=G` the character restriction is the identity.
- A vanishing restriction evaluates to `1`.
- For `H=G_m` the root system is empty.

**Checks for the compact norm-one torus.** Take `G=SL₂/ℚ` and
`H=ker(N_{ℚ(i)/ℚ}:Res_{ℚ(i)/ℚ}G_m→G_m)`, embedded as
`[[a,−b],[b,a]]` with `a²+b²=1`. Then `H(ℝ)=SO₂(ℝ)` is compact, `H` is
`ℚ`-anisotropic, and its triple has `P_H=H`, `S_H=N_H=1`, `K_H=H(ℝ)`.
The standard ambient Cartan involution fixes `H` pointwise. Direct matrix calculation
in the standard `SL₂` triple gives:

- `diag(t,t⁻¹)` belongs to `H(ℝ)` exactly when `t=±1`, so the full algebraic
  intersection is `μ₂` while `S_H=1`.
- `−I` belongs to `H` and to every full ambient maximal split torus: these tori
  are real conjugates of the diagonal torus and `−I` is central. It is distinct from `I`.
- With `Ω_H=H(ℝ)`, the subgroup domain is `SO₂(ℝ)` and lies in the standard ambient
  domain with `Ω_G={1}` and threshold `1`; the positive ambient torus meets `H(ℝ)` in `{I}`.

For the rational-split intermediate statements below, the hypothesis `u=1` on the subgroup
triple chooses the
rational torus as the Cartan-stable lift. The compatible-parabolic statement produces `Q`
with Levi `Z_G(S_H)`, `N_H⊆R_u(Q)`, and `P_G⊆Q`. The root-cone statement gives
finitely many real normalizer representatives and `0<t′≤1`, preserving the
required inclusions of `N_H` and `N_Z=N_G∩Z_G(S_H)`. In the Weyl-representative statement,
the specified `u∈N_Z(ℝ)` sends `S_G` to the rational split torus of the ambient triple's root
data; a rational normalizer point `n` gives `w_Q=u⁻¹nu`. The hypotheses require
`N_H,N_Z⊆w_Q N_G w_Q⁻¹`. The conclusions supply `w_K∈K_G`,
`w_Q⁻¹w_K∈Z_G(S_G)(ℝ)⁰`, and `n⁻¹w_Q∈N_G`.
The uniform-window statement takes a finite family of these representatives, including
their connected-centralizer condition, and gives a single ambient compact window
and compact `B_w⊆A_G` satisfying the inclusion below.

An orbit-map datum for `H` in dimension `n` specifies a faithful algebraic representation into `SL_n`, with
the determinant equation on every coefficient algebra, a positive form `b₀`, and
a compatible Cartan datum on `H`. It defines

`value(g)=ρ(g⁻¹)ᵀ b₀ ρ(g⁻¹),      quotient(gK_H)=value(g).`

Equality of values is exactly `g⁻¹h∈K_H`, and
this pins the quotient map. Its values have determinant `det(b₀)`.
The carrier is constructed from the original Lie hypothesis:
for dual-number points with `ρ(g)=1+εX`, the tangent matrices are stable under
`X↦b₀⁻¹Xᵀb₀`. The negative sign in the Cartan differential is immaterial for a
linear subspace. The carrier theorem assumes connected reductivity, faithfulness,
the determinant equation and positive definiteness. [BKT], §4.5, pp. 17–18;
[BKT erratum], §1.5, p. 3.

**Checks.**

- `value(1)=b₀`, and its determinant is `det(b₀)`.
- With `b₀=1`, the `G_m→SL₂` orbit takes `diag(a,a⁻¹)` to `diag(a⁻²,a²)`.
- The quotient map sends the base coset to the base form and distinguishes distinct compact
  cosets.
- Degenerate forms are not in its image.

Three explicit Hopf ideals fix the failure cases on every coefficient algebra.
The tilted torus in `SL₂` has points `[[x,x⁻¹−x],[0,x⁻¹]]`, for a unit `x`.
Its whole real point group is a triple domain, its compact
factor is `{±1}`, and its image in the upper half-plane is `(1−y)+iy`, `y>0`.
No finite union of rational translates of a Siegel set with compact `SO₂`
contains it. The nonsplit torus has points `[[a,2b],[b,a]]`, `a²−2b²=1`.
Its rational split torus is trivial, so it meets the torus-stability condition
while the standard ambient Cartan involution does not preserve the group.
[Orr–Schnell], Remark 2 and §B, pp. 1231–1233.

**Checks.**

- The tilted torus contains `1` and `[[2,−3/2],[0,1/2]]` (the point `x=2`).
- It excludes the transpose `[[2,0],[−3/2,1/2]]`, and its image is the ray `(1−y)+iy`.
- The nonsplit torus contains `1` and `[[3,4],[2,3]]` (`9−2·4=1`).
- It excludes `[[3,2],[4,3]]`.

For the semisimple example, set
`η=[[3/2,0,−1/2],[0,1,0],[−1/2,0,3/2]]` and
`B=η[[0,0,1],[0,1,0],[1,0,0]]ηᵀ`.
The twisted orthogonal group is the subgroup of `SL₃` cut out by `gBgᵀ=B` on every
coefficient algebra. It is semisimple, and it has a triple
with compact factor contained in `SO₃` whose domain escapes every finite
union of rational translates of any fixed-`SO₃` ambient triple domain.
Every `SL_n` has a triple with the standard orthogonal compact.
[Orr–Schnell], §C, pp. 1233–1234.

**Checks.**

- The twisted group contains `1`.
- It contains `η diag(2,1,1/2)η⁻¹=[[35/16,0,9/16],[0,1,0],[−9/16,0,5/16]]`.
- It excludes the transpose of that matrix.
- `(ηᵀη)₁₃=−3/2`, the off-diagonal obstruction.

- **Triple domains are fundamental sets.** (*triple-fundamental-set*) Let `𝐆` be connected
  reductive over `ℚ`, `(P, S, K)` a Siegel triple for `𝐆` and `Γ ≤ 𝐆(ℚ)` an arithmetic subgroup
  (`Reduction.IsSArithmetic ∅ Γ`), and write `𝔖(Ω, t) = Ω·cone(t)·K` for the domain of a window
  `(Ω, t)`. Prove that there are a window `(Ω, t)` and a finite `C ⊂ 𝐆(ℚ)` with
  `𝐆(ℝ) = Γ·C·𝔖(Ω, t)`, and that for every window `(Ω, t)`, every finite `C ⊂ 𝐆(ℚ)` and every
  `δ ∈ 𝐆(ℚ)` the set `{γ ∈ Γ : γC𝔖(Ω, t) ∩ δC𝔖(Ω, t) ≠ ∅}` is finite ([Orr], §2.D,
  Theorems 2.2 and 2.3, p. 8, which restate Borel's covering and Siegel-property theorems with
  the Cartan-stability condition on `S` that the second needs). For connected semisimple `𝐆`,
  the fixed-`K` Siegel sets of AA.3.6 give the covering parabolic by parabolic. Route:
  conjugation by the point `u ∈ N(ℝ)` of the triple moves `S` to the rational split torus and
  keeps windows inside `N M⁰`; intersect the adelic covering and Siegel property of AA.3.4, at an
  admissible level, with `𝐆(ℝ)` times that level, the finitely many rational points that return
  a point to the level forming `C`, and pass to `Γ` by commensurability. *Needs:* AA.3.4
  (*Siegel sets cover `G(F)\G(𝔸)`*, *Siegel property*, *S-arithmetic subgroups and independence
  of the model*); AA.3.1; AA.3.7 (Siegel triples, windows and domains).
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_m/ℚ`, `Γ = {±1}` and its triple (`S = G_m(ℝ)`, `K = {±1}`, no roots), the window
    `({1}, 1)` has domain `ℝ_{>0}·{±1} = ℝ^×`, so `C = {1}` covers; the finiteness clause holds
    because `Γ` is finite.
  - For `SL₂/ℚ`, `Γ = SL₂(ℤ)`, the standard triple, `Ω = {[[1,x],[0,1]] : |x| ≤ 1/2}` and
    `C = {1}`, the domain consists of the `g` with `g·i = x + iy`, `|x| ≤ 1/2` and `y ≥ t`. It
    covers for `t = 3/4`, since every orbit meets `|x| ≤ 1/2`, `y ≥ √3/2`. It does not cover for
    `t = 1`: `0.45 + 0.9i` lies in the standard fundamental domain (`|x| ≤ 1/2` and
    `|z|² = 1.0125 ≥ 1`), so its imaginary part `0.9` is the largest in its orbit.
  - Arithmeticity is used: for the `S`-arithmetic `Γ = SL₂(ℤ[1/2])` and the `SL₂` window above
    with `t = 3/4`, the identity and `diag(2^k, 2^{−k})` both lie in the domain for every
    `k ≥ 0`, so infinitely many `γ ∈ Γ` satisfy `γ𝔖 ∩ 𝔖 ≠ ∅`.

- **Compatible parabolic and torus for a subgroup.** (*containment-parabolic-torus*) For
  `H ⊂ G` reductive `ℚ`-groups, a Siegel triple `(P_H, S_H, K_H)` for `H` with `S_H` `ℚ`-split
  (the general case reduces to this by conjugating with an element of `R_u(P_H)(ℝ)`, [Orr], §4.A,
  p. 16), and `K_G ⊂ G(ℝ)` maximal compact with `K_H ⊂ K_G` whose Cartan involution stabilises
  `S_H`, choose a parabolic `ℚ`-subgroup `Q ⊂ G` with Levi `Z_G(S_H)` and `N_H ⊂ R_u(Q)`, then a
  minimal `P_G ⊂ Q`. Prove that its Cartan-stable Siegel torus `S_G` contains `S_H` and
  `N_H ⊂ N_G` ([Orr], §4.B, Lemmas 4.2–4.5, pp. 17–19; [Orr–Schnell], §§A,E,
  pp. 1232, 1236). *Needs:* AA.3.1; AA.3.2; ReductiveGroups, layer 7.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `H=G`, choose the original triple and `Q=P_H`.
  - For the trivial subgroup, take `Q=G` and any ambient minimal parabolic.
  - For the compact norm-one torus above, `Q=G`, `S_H=N_H=1`, and `S_G∩H=μ₂`.
- **Finite root-cone comparison.** (*containment-finite-root-cones*) In the notation and under
  the hypotheses of *containment-parabolic-torus* (`S_H` `ℚ`-split, `K_H ⊂ K_G`, Cartan
  involution of `K_G` stabilising `S_H`), with `Z = Z_G(S_H)`, `N_Z = R_u(P_G ∩ Z)` and `t > 0`,
  prove that there is `t′ ∈ (0, 1]` such that every `a ∈ A_{H,t}` belongs to `w A_{G,t′} w⁻¹` for
  some `w` in the finite Weyl group of `S_G` satisfying `N_H, N_Z ⊂ w N_G w⁻¹`. Roots of `S_G`
  vanishing on `S_H` take the value `1 ≥ t′` on `a`, so they impose no further condition ([Orr],
  §4.C, Proposition 4.7 and Lemmas 4.8–4.9, pp. 19–22; [Orr–Schnell], §§A,E, pp. 1232, 1236).
  *Needs:* AA.3.7; ReductiveGroups, layer 7.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `H=G`, the identity Weyl element works with `t′=min(t,1)`.
  - For the trivial subgroup, `a=1` lies in every ambient cone with `t′≤1`.
  - For the compact norm-one torus, all ambient roots restrict trivially and take value `1`
    on `A_H={1}`.
- **Rational and compact Weyl representatives.** (*containment-weyl-representatives*) In the
  notation and under the hypotheses of *containment-finite-root-cones*, with `w` ranging over
  the finite set of Weyl elements of `S_G` with `N_H, N_Z ⊂ w N_G w⁻¹`, `u ∈ N_Z(ℝ)` with
  `u S_G u⁻¹` a maximal `ℚ`-split torus of `P_G ∩ Z`, and the maximal real split torus containing
  `S_G` chosen stable under the Cartan involution of `K_G`: for each admissible `w`, choose a
  compact representative `w_K ∈ K_G` and a representative `w_Q = u⁻¹ w′_Q u` with `w′_Q ∈ G(ℚ)`
  and `w′_Q⁻¹ w_Q ∈ N_G(ℝ)`, and prove that their quotient can be chosen in the identity component
  of `Z_G(S_G)(ℝ)` ([Orr], §4.D, Lemmas 4.10–4.11, pp. 22–23; [Orr–Schnell], §§A,E, pp. 1232,
  1236). *Needs:* AA.3.7; ReductiveGroups, layer 7; RepresentationTheory/LieGroups, layer 9.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The identity Weyl element has `w′_Q=w_Q=w_K=1`.
  - In standard `SL₂` with `H` the diagonal split torus, the nonidentity Weyl element has
    rational compact representative `[[0,−1],[1,0]]`.
  - For the compact norm-one torus, `N_Z=N_G` leaves only the identity Weyl element
    admissible, and the connected-centralizer quotient is `1`.
- **Uniform compact factors for subgroup Siegel sets.** In the notation and under the
  hypotheses of *containment-weyl-representatives*, with `Ω_H ⊆ N_H M_H⁰` compact and
  `K_Z = K_G ∩ Z_G(S_H)(ℝ)` (maximal compact in `Z_G(S_H)(ℝ)` by the Cartan hypothesis), prove
  that one can choose a compact `Ω_G ⊆ N_G M_G⁰` and, for every admissible `w`, a compact
  `B_w ⊂ S_G(ℝ)^0` such that `w′_Q⁻¹ Ω_H ⊂ Ω_G w_K⁻¹ B_w K_Z`; all these choices range over a
  finite Weyl set ([Orr], §4.E, Lemmas 4.12–4.13, pp. 23–24; [Orr–Schnell], §§A,E, pp. 1232,
  1236). *Needs:* AA.3.7; AA.3.2.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For trivial groups take every compact factor to be `{1}`.
  - For `H=G` and the identity representative take `Ω_G=Ω_H`, `B_w={1}`.
  - For the compact norm-one torus take `Ω_G=B_w={1}` and `K_Z=SO₂(ℝ)` for its full compact
    window.
  - For `H=G=SL₂` with the standard upper-Borel triple, `M_H⁰=M_G⁰={I}`; the singleton `{-I}`
    is not a window in either group, while `-I ∈ K_G=SO₂(ℝ)`.
- **Containment of subgroup Siegel sets.** (*orr-schnell-containment*) Let `𝐇 ⊂ 𝐆` be
  reductive `ℚ`-groups, `(𝐏_H, 𝐒_H, K_H)` a Siegel triple for `𝐇` and `𝔖_H = Ω A_t K_H` a Siegel
  set. Let `K_G ⊂ 𝐆(ℝ)` be maximal compact with `K_H ⊂ K_G` and whose Cartan involution
  `θ_{K_G}` stabilises `𝐒_H`. Prove that there are a Siegel triple `(𝐏_G, 𝐒_G, K_G)`, a Siegel
  set `𝔖_G` for it and a finite `C ⊂ 𝐆(ℚ)` with `𝔖_H ⊂ C·𝔖_G`; moreover `R_u(𝐏_H) ⊂ R_u(𝐏_G)` and
  `𝐒_H ⊆ 𝐒_G` ([Orr–Schnell], Theorem 1, pp. 1231–1232; §§A,E; [Orr], §4.F, Proposition 4.14,
  p. 24; [Orr], §4, Theorem 4.1, p. 15). *Needs:* AA.3.7; AA.3.6.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `H=G`, take the original domain and `C={1}`.
  - For the trivial subgroup, its nonempty domain is `{1}`, contained in an ambient domain
    with threshold `1`.
  - For the compact norm-one torus, the domain `SO₂(ℝ)` is contained with `C={1}`,
    although the full-torus intersection is `μ₂`.
- **Stability of the subgroup under the Cartan involution suffices.** In the setting of
  *orr-schnell-containment* with `K_H ⊂ K_G`, prove that if the Cartan involution `Θ` of `𝐆` for
  `K_G` stabilises `𝐇`, then `Θ|_𝐇` is the Cartan involution of `𝐇` for `K_H` and `Θ` stabilises
  the torus `𝐒_H` of every Siegel triple, so the theorem applies. The converse fails for
  `𝐆 = SL_2`, `𝐇 = {(a, 2b; b, a) : a² − 2b² = 1}`,
  `K_G = SO_2(ℝ)`, `K_H={±1}`, `𝐒_H = {1}` ([BKT erratum], Proof of Theorem 1.2, p. 3; [Orr–Schnell],
  Remark 2, pp. 1231–1232). *Needs:* AA.3.7; RepresentationTheory/LieGroups, layer 9.
  *Lean:* none; specified in the README only.
- **Intersecting Siegel sets with a subgroup.** Let `𝐇 ⊂ 𝐆` be reductive over `ℚ`,
  `K_H = K_G ∩ 𝐇(ℝ)` maximal compact, and assume every `K_H`-Siegel set lies in finitely many
  `𝐆(ℚ)`-translates of a `K_G`-Siegel set (the conclusion of *orr-schnell-containment*, taken as
  the forward-containment hypothesis). Prove that for every `K_G`-Siegel set `𝔖_G` there are a
  `K_H`-Siegel set `𝔖_H` and a finite `F ⊂ 𝐇(ℚ)` with `𝔖_G ∩ 𝐇(ℝ) ⊂ F 𝔖_H` ([BGST], §28,
  Proposition 28.1, pp. 14–15; [BKT erratum], §1.5, p. 3). *Needs:* AA.3.7
  (*triple-fundamental-set*, for the covering of `𝐇(ℝ)` and the Siegel property in `𝐆(ℝ)`);
  AA.3.6; AA.3.2.
  *Lean:* none; specified in the README only.
- **Compact inclusion alone does not give Siegel containment.** Prove that there are
  inclusions of reductive (even semisimple) `ℚ`-groups `𝐇 ⊂ 𝐆` with `K_H ⊂ K_G` for which some
  `𝐇`-Siegel set is not covered by finitely many `𝐆(ℚ)`-translates of `K_G`-Siegel sets; the
  Cartan compatibility hypothesis of *orr-schnell-containment* cannot be removed ([Orr–Schnell],
  §§B–C, pp. 1232–1234). The examples are the tilted torus of `SL₂` and the twisted orthogonal
  group above. *Needs:* AA.3.7; AA.3.6.
  *Lean:* none; specified in the README only.
- **Preimages of Siegel sets under orbit maps.** (*orbit-map-siegel-preimage*) Let `𝐇 ⊂ SL(V)`
  be reductive over `ℚ`, `x_0 ∈ X = SL(V_ℝ)/SO(b_0)` with `K_H = Stab_{𝐇(ℝ)}(x_0)` and the Cartan
  involution of `x_0` stabilising `Lie 𝐇`, and `ι : 𝐇(ℝ)/K_H → X` the orbit map. Prove that for
  every Siegel set `𝔖 ⊂ X`, `ι⁻¹(𝔖)` is contained in finitely many Siegel sets of `𝐇(ℝ)/K_H`
  associated to `K_H`. In the Gram realization, fix a rational
  ordered basis and `C>0`; the reduced-form preimage is covered by finitely many
  `H(ℚ)`-translates of a single triple domain with this compact ([BKT], §4.5, pp. 17–18 (arXiv v2);
  JAMS pp. 932–933, for the reduction to the preimage statement; the preimage statement itself is
  [BKT erratum], §1.5, p. 3, replacing the real-Siegel-domain step of [BKT], §4.5, p. 17, by
  [BGST], §28, Proposition 28.1, pp. 14–15). The Cartan hypothesis on `x_0` gives the forward
  containment that Proposition 28.1 assumes, through *orr-schnell-containment* and *Stability of
  the subgroup under the Cartan involution suffices*, and
  `K_H = K_G ∩ 𝐇(ℝ)` with `K_G = SO(b_0)` is its compact-subgroup hypothesis. *Needs:* AA.3.7
  (*orr-schnell-containment*; *Intersecting Siegel sets with a subgroup*); AA.3.2.
  *Lean:* none; specified in the README only.
- **Images of Siegel sets under orbit maps.** In the setting of *orbit-map-siegel-preimage*,
  prove that every Siegel set of `𝐇(ℝ)/K_H` is mapped by `ι` into finitely many Siegel sets of
  `X`. In the Gram realization, there are one `C>0` and finitely many rational
  ordered bases in which every image form is `C`-reduced ([BKT], §4.5, p. 18 (arXiv v2); JAMS p. 933). *Needs:* AA.3.7; AA.3.2; AA.3.6.
  *Lean:* none; specified in the README only.

**Further carrier Checks.** Discriminating Checks for each auxiliary object.

| Object | Three discriminating Checks |
|---|---|
| The splitting `a_{P₁} ≃ a_{P₂} × a_{P₁}^{P₂}` (AA.3.1) | equal parabolics give `(a,0)`; a relative vector gives `(0,a)`; a lifted quotient vector gives `(a,0)` |
| The infinite diagonal `G(F) → G(F_∞)` | identity; the actual scalar coordinate; distinct rational points stay distinct |
| Ordinary right translation on the norm-one quotient, by `G(𝔸)^1` as in AA.2.3 | identity multiplier; `([x]·g)·h=[x]·(gh)`; the idele with `u_∞=−1` and `u_p=1` for all finite `p` moves the base class over `ℚ`; the idele with `g_∞=2` and `g_p=1` is excluded since `xg` has nonzero height |
| Unipotent rational points | identity; `[[1,1],[0,1]]`; exclusion of `diag(2,1/2)` |
| The `S`-projection and `S`-diagonal (AA.3.4) | identity; unchanged infinite factor; exact value at every retained finite place |

The real regularity targets use `TauCeti.IsSemialgebraic`'s defining polynomial set
algebra, written out in finite matrix coordinates. The checks of the horospherical coordinates
at the identity, on `K` and on a split element
fix the smooth coordinate map; the empty-window and truncation-wall Checks
also apply to the semialgebraicity of Siegel sets. Root value two fixes the corner chart, and
the `G_m` check excludes the missing-character hypothesis.

**Checks for the horospherical logarithm.** `log(1)=0`;
`log(ab)=log(a)+log(b)`; the logarithm is nonzero
at every nonidentity positive split point, including a central torus direction.
These check the logarithm itself, beyond its simple-root evaluations.

**Checks for coordinate and subgroup helpers.**

| Object | Checks |
|---|---|
| Cocharacters of a split torus (AA.3.1) | zero degree; doubling doubles the pairing; a primitive degree pairs to one. |
| The adjoint action (AA.3.1) | identity operator; torus action is trivial; a nonzero root vector is doubled. |
| The Levi inclusion of standard parabolics | equal parabolics; original quotient coordinates; every smaller-Levi coordinate occurs. |
| Restriction to the split component | original torus coordinates; every torus function occurs; a proper torus inclusion has nonzero kernel. |
| The root coordinates of `a_P` | zero; actual character value; central directions survive. |
| Subgroup points in the ambient group | identity; exact quotient evaluation; distinct subgroup points remain distinct. |
| The split component `A_P` | contains one; finite projection is one; unique positive split-Levi preimage. |
| The real identity component | one point for the trivial group; negative component of `G_m` excluded; all real `SL₂` points included. |
| Real subgroup points in the ambient real group | identity; exact quotient evaluation; distinct real subgroup points remain distinct. |
| The real groups `N`, `A`, `M`, `M^+`, `M^+ K` | one-point factors for the trivial group; for `G_m`, `N=1`, `M={±1}`, `M^+=1`, `A=G⁺` and `M^+ K=K`; at `P=𝐆=PGL₂`, `N=A=1`, `M=PGL₂(ℝ)`, `M^+=G` and `M^+ K=G`; for the upper Borel of `SL₂`, `M=M^+={±I}` while `M⁰=1`; nonempty simple roots force `N≠1`. |
| `Reduction.levelArithmetic` | the whole level gives all rational points; the trivial level gives only one; exact finite diagonal membership at `x = 1`. |

### Examples

`GL_3` has four standard parabolics, and the lower triangular Borel of `GL_2` is conjugate to the
standard one. `O(n) × ∏_p GL_n(ℤ_p)` is admissible for `GL_n/ℚ` while a product of Iwahori
subgroups is not. In `SL_2(ℝ)` the `A`-coordinate of `k = [[0, −1], [1, 0]]` changes from `1` to
`1/2` when `K` is conjugated by `n(1)`, and the Siegel sets of distinct `K` are not
interchangeable. `diag(4, 1)` is not `(std, 2)`-reduced while `diag(1, 4)` is, and
`T_{std,2}` is not closed under inversion. For `SL_2/ℚ` the Siegel set with `N`-window
`[−1, 1]` and `y > 1/2` contains `1` and `n(1)`, so it is not a fundamental domain, and
`levelArithmetic (diag(p, 1)) GL_2(ℤ̂) ≠ GL_2(ℤ)`. The `GL_1` height for the standard character, augmented by its dual, has
`‖x⁻¹‖ = ‖x‖` and is unbounded on `G(𝔸)` because of the archimedean factor. The
tilted split torus of `SL_2` shows that Cartan stability of the Siegel torus is not implied
by `K_H ⊂ K_G`; the norm-one torus of `ℚ(√2)` distinguishes stability of the split torus
from stability of the whole subgroup.

### Dependencies

Layers AA.1 and AA.2; Mathlib's modular-group fundamental domain; Tau Ceti's Cholesky lemmas and
dynamic parabolics; ReductiveGroups, layers 3, 6, 6A and 7; ReductiveGroupsPartII, RG2.1, RG2.3 and
RG2.4; RepresentationTheory/LieGroups, layer 9; GlobalNumberFields, layer 6; the cusp theory of
AA.3.6 uses the adelic Siegel property of AA.3.4 and feeds the containment theorems of AA.3.7;
the reductive fundamental sets of AA.3.7 (*triple-fundamental-set*) use the adelic covering and
Siegel property of AA.3.4; AA.3.4a uses AA.0.4, AA.2.6, AnalyticNumberTheoryPartII §§5.3h,
5.3j and 5.3k, Tau Ceti's Euler product and Mathlib's Dedekind zeta residue.

## Layer 4: approximation, neat levels and Hecke maps

Weak and strong approximation have different hypotheses and obstructions. Develop torsors and
arithmetic closure lemmas explicitly, then construct neat levels, actual topological level
quotients, stabilizer-aware fibre formulas and Hecke maps. The final abelian calculations isolate
quaternion norms and compact abelian Fourier limits. Ono's formula relates the Tamagawa numbers
of tori to their torsors (AA.4.1a); a simply connected absolutely almost simple group has strong
approximation with respect to every nonempty finite set `S` of places for which
`∏_{v∈S} G(F_v)` is noncompact (AA.4.2a); on groups compact at infinity, integration along the
class set gives the mass (AA.4.5a).

### 4.1 Weak approximation and torsors

- **Weak approximation.** For an affine algebraic group `G` over `F` and a finite set `S` of
  places, define `Approximation.HasWeakApproximation G S : Prop := DenseRange (diagonal G(F) → G(F_S))`, weak approximation with respect to `S`, where `G(F_S) = ∏_{v∈S} G(F_v)` (the
  archimedean factors `G(F_w)` and the diagonal `diagonal on S`); `G` has weak
  approximation if this holds for every finite `S`. Prove that
  weak approximation for `S` implies it for every `S′ ⊆ S`,
  that weak approximation for `G` and `H` gives it for
  `G × H`, and that it is invariant under isomorphisms of
  `F`-groups ([HW], §1 (notation and conventions), p. 6). *Needs:* AA.1.2; Tau Ceti
  `TauCeti.GlobalNumberFields.weakApproximation_denseRange`.
  *Lean:* `Approximation.HasWeakApproximation` (the density predicate).

  **Checks.**
  - `G_a` has weak approximation for every finite `S` (`weakApproximation_denseRange`).
  - `μ_2` over `ℚ` fails weak approximation for `S = {∞, 2}`: the diagonal image
    `{(1,1), (−1,−1)}` is not dense in `{±1}²`.
  - For the empty set of places, the target product is a point and every affine group has weak approximation.

- **Weak approximation for `GL_n`, `SL_n` and split tori.** (*weak-approximation-gln*) Prove that
  `GL_n`, `SL_n`, `G_a` and split tori `G_m^r` over `F` have weak approximation (use field weak approximation on the open affine variety `GL_n`; use elementary matrices
  for `SL_n`, and products for split tori). The `SL₂` elementary-matrix calculation is
  [Rapinchuk], Lemma 1.2, p. 3; field weak approximation is supplied by the exact contract
  below. *Needs:* AA.4.1; Tau Ceti
  `TauCeti.GlobalNumberFields.weakApproximation_denseRange`; AA.1.4; GlobalNumberFields, layer 1.
  *Lean:* none; specified in the README only.

  **Checks.**
  - `GL₀` and a split torus of rank zero have singleton point groups.
  - `G_m` has weak approximation at `{∞,2}` even though strong approximation away from infinity fails.
  - For `SL₂`, elementary matrices allow simultaneous approximation while preserving determinant one.
- **Torsors under an affine group over a field.** For a field `k` and an affine algebraic group
  `G` over `k` (Hopf algebra `H`), define the structure of a `G`-torsor:
  a nonzero finitely generated commutative `k`-algebra `A` with a coaction `A → A ⊗ H` making
  `Spec A` a right `G`-space such that `A ⊗_k k̄ ≅ H ⊗_k k̄` as comodule algebras (the
  isomorphism is of comodule algebras; geometric points alone are insufficient for nonreduced
  group schemes); the structure holds the algebra, the coassociative counital coaction, and bijectivity of
  `A ⊗_k A → A ⊗_k H`, `a ⊗ b ↦ (a ⊗ 1)ρ(b)`. Nonzero algebras over a field are faithfully
  flat; this canonical-map condition is equivalent to the stated geometric trivialization. Call
  `X` trivial when `A →ₐ[k] k` is nonempty
  (that is, `X(k) ≠ ∅`), and define its base change along a field
  extension `k → k′`, with coordinate algebra `k′ ⊗_k A`;
  `X_{k′}` is trivial iff `X` has a `k′`-valued point
  `A →ₐ[k] k′`. The Hasse principle below is stated through base change, so these equations
  carry its content: a base change returning the trivial torsor would make every torsor
  locally trivial. Prove that `X` is trivial iff `X` is
  isomorphic to `G` acting on itself (SchemeAndStackFoundations `Torsor.trivial_iff_section`; the statement is
  elementary). *Needs:* Tau Ceti
  `TauCeti.HopfAlgebra.points`.
  *Lean:* none; specified in the README only.

  **Coordinate/geometric comparison.** AA owns the equivalence
  between coordinate torsors (with equivariant algebra isomorphisms reversed)
  and geometric torsors for `Spec H` on the fppf site of `Spec k`.
  The coaction presents a right action, while the owner's actions are on the left; the comparison
  uses the left action `g · x := x · g⁻¹`, whose coaction is the right coaction followed by the
  antipode `S` on the `H` factor and the tensor swap. Inversion `x ↦ x⁻¹` identifies `G` acting
  on itself by this rule with the owner's trivial torsor. The comparison of base change and of
  equivariant isomorphisms is stated in this convention.
  It compares tensor extension with the owner's
  `Torsor.baseChange`, identifies algebra maps
  `A →ₐ[k] k` with sections and hence with `Torsor.trivial_iff_section`,
  and compares equivariant isomorphisms.
  The induced class comparison identifies coordinate isomorphism classes with
  `torsorClasses G = NonabelianH1 (fppfTopology.over (Spec k)) h_G`, preserving
  the distinguished class and base change. Affine fppf descent supplies
  representability ([Stacks], Tag 0245 for effective affine descent; Tags 04TY
  and 04SK for the geometric torsor and algebraic-space formulation; SchemeAndStackFoundations
  §§1.15, 2.3). The class-comparison contract expresses this class-set
  comparison; the coaction of the base change
  fixes the comodule presentation, and the class of a base change
  fixes scalar extension on classes. Base change of sections and of isomorphisms,
  the triviality of isomorphic torsors, and the characterization of the distinguished class describe
  the coordinate compatibilities. The Hasse principle is stated
  for an abstract class set with the comparison and local-class compatibility
  as hypotheses; specializing to `torsorClasses` gives the canonical statement.

  **Checks.**
  - `G` acting on itself is trivial.
  - `G_m` acting on `A¹` by scaling is not a torsor: `A¹(k̄)` has two orbits.
  - The algebra `ℚ[x]/(x² − 2)` with coaction `x ↦ x ⊗ g` is a nontrivial `μ₂`-torsor: a rational point would give a rational square root of `2`.
  - Its base change along `ℚ → ℚ` is still nontrivial and its base change along `ℚ → ℝ` is trivial;
    a base change returning `G_{k′}` fails the first clause.
  - For the constant group `S₃` acting on itself on the right, the swapped rule `g · x := x · g`
    fails the left action law `(gh) · x = g · (h · x)` at two non-commuting transpositions, while
    `g · x := x · g⁻¹` satisfies it.
  - Under the class comparison, the square-root torsor has nontrivial class,
    its identity base change still has nontrivial class, and its real base
    change has the distinguished class.

- **Canonical `μ₂` class and scalar extension.** The target
  uses SchemeAndStackFoundations's group space `G = GroupSpace.ofGroupScheme (Spec ℚ[ℤ/2])` and
  `torsorClasses G = NonabelianH1 (fppfTopology.over (Spec ℚ)) h_G`. Its class is
  `torsorClasses.mk` of `Spec ℚ[t]/(t²−2)` with coaction `t ↦ t⊗g`; it is not the
  identity class. Pullback along the identity of `Spec ℚ` fixes this nontrivial
  class, while pullback along `Spec ℝ → Spec ℚ` gives the identity. Use geometric
  `Torsor.baseChange` and its section comparison, then `torsorClasses.mk_eq_base_iff`;
  coefficient `pushforward` is a different map.
  These are equalities in the canonical class set, independently of an arbitrary C.
  Source interfaces are SchemeAndStackFoundations §1.13 (`GroupSpace.ofGroupScheme`), §1.15
  (`torsorClasses.mk`, `torsorClasses.mk_eq_base_iff`, `Torsor.baseChange` and the section
  comparison `Torsor.trivial_iff_section`) and §2.3 (`NonabelianH1`). Only
  `Torsor.trivial_iff_section` is stated in its `Suggested.lean`; the others are targets of its
  README.
  *Lean:* none; specified in the README only.

  **Checks.** This concrete
  affine torsor has no sections over `ℚ`, and none after identity
  scalar extension; it has sections after extension
  to `ℝ`. The canonical `torsorClasses.mk_eq_base_iff` turns these into exactly the three class
  assertions of the target; the class-comparison Checks above remain transport tests.

- **Local H¹ vanishing.** For connected semisimple simply connected `G` over a
  characteristic-zero nonarchimedean local field, prove
  `H¹(E,G)=1`. The source is [Platonov–Rapinchuk], Theorem 6.4, pp. 284–285, with proofs in
  §§6.7–6.8. Reduce by restriction of scalars and products to absolutely simple groups;
  construct twisting and central isogeny sequences, reduced norms and Hermitian-form
  invariants for classical types, and the exceptional-type arguments, including `E₈`.
  The quaternion norm-one case in [Khayutin], §2.3, is one specialization.
  *Needs:* AA.4.1 coordinate/geometric comparison; ReductiveGroups simple-factor structure;
  ClassFieldTheory, layers 5, 10 and 13 (local Brauer group, global Brauer sequence, cyclic
  Hasse norm theorem); GlobalQuadraticForms' form invariants.
  *Lean:* none; specified in the README only.
- **Hasse kernel and injectivity.** Prove, over number
  fields for semisimple simply connected `G`, that a torsor is trivial iff it is trivial at every
  real place. [Platonov–Rapinchuk], Theorem 6.6, p. 286 and §§6.7–6.8
  supplies the Hasse kernel; local vanishing removes finite places and algebraic
  closedness removes complex places. To compare *two* classes, twist by one torsor and
  apply the kernel theorem to the resulting simply connected inner form. The target
  records that injectivity direction: two torsors are isomorphic iff they are at every real
  place. Supply compatibility
  of twisting with base change and preservation of semisimple simply connected structure.
  The abstract class-set Hasse statement only transports basepoint detection through an assumed
  class comparison; it does not prove full bijectivity or construct the canonical carrier.
  *Lean:* none; specified in the README only.
- **Real-class realization.** Prove that every family of real
  torsors is realized by a global torsor. Use [Platonov–Rapinchuk], Proposition 6.17,
  pp. 337–339: represent real classes in maximal tori, approximate those tori globally, then
  use real-localization surjectivity for tori (§7.3, Corollary 2). Combined with twisting
  injectivity this gives bijectivity of real localization on SchemeAndStackFoundations's
  canonical fppf class set.
  The affine comparison uses SchemeAndStackFoundations §1.15: `torsorClasses.surjective_mk`,
  `torsorClasses.mk_eq_base_iff`, `torsorRepresentability` and `Torsor.baseChange`.
  *Lean:* none; specified in the README only.
- **Weak approximation.** `Approximation.hasWeakApproximation_of_simplyConnected` holds
  for every finite set of places. [Platonov–Rapinchuk], Theorem 7.8, p. 415, proof in §7.3, uses
  reduction theory, local Kneser–Tits, the Hasse principle, and weak approximation for
  suitable tori. Build these inputs separately; strong approximation is not an input.
  A torsor trivial at real places has a global point by the kernel theorem; translation
  transfers weak approximation from `G`. This proves property `(⋆)` used by [HW],
  Theorem 6.1, p. 21. HW Lemma 6.3 only propagates that property through fibrations.
  The anisotropic-factor step of AA.4.2 consumes this weak-approximation theorem.
  *Lean:* `Approximation.hasWeakApproximation_of_simplyConnected` (semisimple simply connected groups).

  **Checks.** Over a totally imaginary number
  field every torsor is trivial; two torsors with the same real classes are isomorphic
  (the twisting/injectivity direction); every family of real classes is realized (the independent
  realization direction). The
  `μ₂` Checks above test comparison and scalar extension only: `μ₂` is not semisimple simply
  connected and cannot satisfy the Hasse-kernel conclusion.

### 4.1a Tamagawa numbers of tori

- **Ono's formula.** (*tamagawa-torus-ono*) Let `T` be a torus over a number field `F`, and
  `X*(T_{F̄})` its geometric character lattice with its continuous finite-image Galois action (Tau
  Ceti `TauCeti.CommHopfAlgCat.geometricCharacterGroup`,
  `TauCeti.CommHopfAlgCat.instGeometricCharacterGroupGaloisAction`). Let `H¹(F, X*(T_{F̄}))` be its
  first Galois cohomology group, computed on the group `Gal(L/F)` of a finite Galois extension
  `L/F` through which the action factors (Mathlib `groupCohomology`; inflation makes it independent
  of `L`), and let `Ш¹(F, T)` be the set of torsor classes of `T` over `F` (AA.4.1,
  `torsorClasses`) whose base change to `F_v` is the distinguished class at every place `v`. Prove
  that `H¹(F, X*(T_{F̄}))` and `Ш¹(F, T)` are finite and that
  `τ(T) = #H¹(F, X*(T_{F̄}))/#Ш¹(F, T)` for the Tamagawa number of AA.2.4 ([Ono]; [Oesterlé],
  Chapter IV, Corollary 3.3, p. 56).

  *Route* ([Oesterlé], Chapter IV, 3.2–3.3, pp. 53–56). The quotient of `τ(T)` by
  `#H¹(F, X*(T_{F̄}))/#Ш¹(F, T)` is multiplicative in exact sequences of tori, by the
  exact-sequence formula for Tamagawa numbers ([Oesterlé], Chapter III, Theorem 5.3, p. 41),
  proved as part of this target, and the Tate–Nakayama duality for tori (Chapter IV, 2.5 and 2.7);
  it is `1` for `Res_{E/F}G_m` (AA.3.4a, Shapiro's lemma and Hilbert 90); and a function of tori
  with values in a torsion-free commutative group that is multiplicative in exact sequences and
  trivial on the tori `Res_{E/F}G_m` is trivial ([Ono]). [Oesterlé] defines `Ш¹(F, T)` as the
  kernel of the localization map on the first Galois cohomology of `T` (Chapter IV, 3.1, p. 53);
  its identification with the set of torsor classes above, a comparison of the torsor classes of
  AA.4.1 with the Galois cohomology of points, is proved as part of this target.
  *Needs:* AA.2.4 (*convergence-factors*, *Tamagawa number*); AA.2.5
  (*tamagawa-restriction-scalars*); AA.2.6 (*homogeneous-gauge-measure* (iii), without the
  hypothesis on characters, for the exact-sequence formula); AA.3.4 (*Tamagawa numbers are
  finite*); AA.3.4a (*tamagawa-multiplicative-group*); AA.4.1 (torsor classes and their base change);
  ClassFieldTheory, layers 0 (the Tate–Nakayama theorem) and 11 (the global class formation);
  Mathlib `groupCohomology`, `groupCohomology.coindIso`, `groupCohomology.H1ofAutOnUnitsUnique`;
  Tau Ceti `TauCeti.CommHopfAlgCat.geometricCharacterGroup`,
  `TauCeti.CommHopfAlgCat.instGeometricCharacterGroupGaloisAction`; the exact-sequence formula
  for Tamagawa numbers and the comparison of the torsor classes of AA.4.1 with the Galois
  cohomology of points are proved as part of this target.
  *Lean:* none; specified in the README only.

  **Checks.**
  - `T = G_m`: the Galois action on `X*(T_{F̄}) = ℤ` is trivial, `H¹(F, ℤ) = 0` and `Ш¹` is a point,
    so the formula gives `τ(G_m) = 1`, as in AA.3.4a *tamagawa-multiplicative-group*.

- **The norm-one torus of a quadratic extension.** (*tamagawa-quadratic-norm-torus*) For a
  quadratic extension `E/F` of number fields let
  `R¹_{E/F}G_m = ker(N_{E/F} : Res_{E/F}G_m → G_m)`, the norm-one torus. Prove
  `τ(R¹_{E/F}G_m) = 2` ([Ono]; [Oesterlé], Chapter IV, Corollary 3.3, p. 56: the case of
  *tamagawa-torus-ono* whose two orders are computed in the Route).

  *Route.* Over `E`, `E ⊗_F E ≅ E × E` makes `R¹_{E/F}G_m ⊗_F E = {(z_1, z_1^{−1})} ≅ G_m`, and the
  nontrivial element of `Gal(E/F)` exchanges the two factors, hence maps the character
  `(z_1, z_1^{−1}) ↦ z_1` to its inverse: it acts on `X*(R¹_{E/F}G_m ⊗ F̄) = ℤ` by `−1`, and
  `H¹(F, X*)` has order `2`. The torsor classes of `R¹_{E/F}G_m` are `F^×/N(E^×)`, compatibly with
  base change to every `F_v` (the sequence `1 → R¹_{E/F}G_m → Res_{E/F}G_m → G_m → 1` given by the
  norm, Hilbert 90, Mathlib `groupCohomology.H1ofAutOnUnitsUnique`, and Shapiro's lemma, Mathlib
  `groupCohomology.coindIso`, for `Res_{E/F}G_m`, through the comparison of torsor classes with
  Galois cohomology proved as part of *tamagawa-torus-ono*), so `Ш¹(F, R¹_{E/F}G_m)` is a point by
  the cyclic Hasse norm theorem (ClassFieldTheory, layer 13). *tamagawa-torus-ono* gives `τ = 2/1`.
  *Needs:* *tamagawa-torus-ono*; AA.1.4; AA.4.1; ClassFieldTheory, layer 13 (cyclic Hasse norm
  theorem); Mathlib `groupCohomology.H1ofAutOnUnitsUnique`, `groupCohomology.coindIso`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - Directly for `ℚ(i)/ℚ`, with the gauge form `ω` of `R¹G_m` for which `dx ∧ dy/(x² + y²)` on
    `Res_{ℚ(i)/ℚ}G_m` is `(dt/t) ∧ ω` along `z ↦ z/z̄`, whose kernel is `G_m`: `R¹G_m(ℝ)` has
    volume `π`; `R¹G_m(ℚ_2)` has volume `2` (the image of `ℤ_2[i]^×` has volume `1` and index two,
    `i = (1 + i)/(1 − i)` not being `z/z̄` for a unit `z`); the corrected factors at odd `p` are `1`;
    the inverse leading coefficient is `L(1, η)^{−1} = 4/π` for the quadratic character `η` of
    `ℚ(i)/ℚ`; and `R¹G_m(ℚ)\R¹G_m(𝔸_f)/R¹G_m(ℤ̂)` is a point with stabilizer `μ_4`. So
    `τ(R¹G_m) = (4/π)·π·2/4 = 2`.

### 4.2 Strong approximation and arithmetic closures

- **Quaternion norm-one strong approximation at a split place.**
  (*quaternion-norm-one-strong-approximation*)
  Let `D` be a quaternion algebra over a number field `F` and `v` a specified finite
  place where `D` splits. For the algebraic group `D¹ = ker Nrd`, prove strong
  approximation away from `S = ∞ ∪ {v}`. In particular, for any compact open
  `U^{v,1} ≤ D¹(𝔸_{F,f}^v)`, prove
  `D¹(𝔸_{F,f}) = D¹(F) · D¹(F_v) · U^{v,1}`, using identity extensions of the last
  two factors. The splitting identifies `D¹(F_v)` with the noncompact `SL₂(F_v)`;
  geometrically `D¹` is simply connected and absolutely almost simple. This is the
  quaternion specialization of *strong-approximation-sufficiency* below
  ([Rapinchuk], Theorem 2.3, p. 12). The norm is the base-change-natural unit norm `Nrd_A` of
  the supplier table, built on the pinned `QuaternionAlgebra.normForm`; total definiteness is not
  required.
  *Needs:* AA.4.2 *strong-approximation-sufficiency*; AA.1.2; Tau Ceti `QuaternionAlgebra.normForm`
  and `TauCeti.QuaternionAlgebra.baseChange`;
  ReductiveGroups, layer 6, simply connected forms of `SL₂`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `D = M₂(F)`, this is strong approximation for `SL₂` away from `∞ ∪ {v}`.
  - A totally definite quaternion algebra still satisfies this assertion at a split finite
    `v`, although its norm-one group is compact at every infinite place.
  - For such a definite algebra, replacing `S` by just `∞` fails the noncompactness
    criterion; removing the split finite place is not an allowed simplification.

- **Strong approximation.** For an affine algebraic group `G = Spec H` over `F` and a finite
  set `S` of places containing every archimedean place, write `S = ∞ ∪ S_f`, let
  `G(F_S) ⊂ G(𝔸_F)` be the subgroup of adelic points whose component at every finite place
  outside `S_f` is `1`, and define `Approximation.HasStrongApproximation F H S_f : Prop` to say
  that `G(F)G(F_S)` is dense in `G(𝔸_F)`: strong approximation with respect to `S`. Prove that
  this holds iff the image of `G(F)` is dense in `G(𝔸_F^S)`, the adelic points away from `S` (the
  projection `G(𝔸_F) → G(𝔸_F^S)` is open, continuous and surjective, and `G(F)G(F_S)` is the
  preimage of the image of `G(F)`); that it gives `G(𝔸_F^S) = G(F)U` for every open subgroup
  `U ⊂ G(𝔸_F^S)`; that strong approximation for `S` implies it for every finite `S′ ⊇ S`; and
  that if it holds for `S` the archimedean places then `G(F)\G(𝔸_{F,f})/U` is a point for every
  compact open `U` ([Rapinchuk], §2.1, Definition, p. 7; restated in Theorem 2.3, p. 12;
  [Borel], §2.6, p. 13, in the form `G(F)G(F_∞)` dense in `G(𝔸_F)`).
  *Needs:* AA.1.2 (*restricted-product-comparison*); AA.0.3 (the splitting of finitely many
  factors of a restricted product).
  *Lean:* `Approximation.HasStrongApproximation` (the density predicate).

  **Checks.**
  - `G_a` over `F` has strong approximation for `S` the archimedean places (GlobalNumberFields
    layer 6): `F + (F_∞ × {0})` is dense in `𝔸_F` because `F` is dense in `𝔸_{F,f}`.
  - `G_m` over `ℚ` fails for `S = {∞}`: `ℚ^× ∩ ℤ̂^× = {±1}` with `ℤ̂^×` open, so `ℚ^×` is
    discrete in `𝔸_f^×` (AA.1.3). Concretely, for `x` the finite idele with component `2` at `2`
    and `1` elsewhere and `U = (1 + 5ℤ_5) × ∏_{p≠5} ℤ_p^×`, a rational point of `xU` has
    valuation one at `2` and zero elsewhere, so it is `±2`, whose residues mod `5` are `2` and
    `3`, not `1`: the open set `xU` contains no rational point.
  - For `SL₂/ℚ` and `S = {∞}`, strong approximation holds; this applies to `SL_n`
    over every number field.
  - The trivial group has strong approximation for every `S`, its adelic points being one point.
  - For `G_m` over `ℚ` and `v` the place of a prime `p`, the adelic point with component `p` at
    `v` and `1` at every other place, the archimedean one included, lies in `G(F_S)` for
    `S_f = {v}` and not for `S_f = ∅`.
  - Every point whose finite component is `1` lies in `G(F_∞)`, the subgroup for `S_f = ∅`.

- **Strong approximation for unipotent groups.** Every unipotent group `N` over the
  number field `F` has dense rational points in `N(𝔸_F^S)` for every nonempty set `S`
  of places, with no requirement that `S` be finite or contain infinity
  ([Platonov–Rapinchuk–Rapinchuk], Lemma 5.7, pp. 301–302; Theorem 1.13, p. 15).
  The statement is density
  of `N(F)N(F_S)` on the full adelic carrier, with separate arbitrary sets of infinite and finite
  places; its `S = ∞ ∪ S_f` specialization is
  `Approximation.HasStrongApproximation`.
  **Check.** `G_a/ℚ` is dense away from `{2}` although infinity is retained; it is not
  dense in all adeles when `S` is empty, since the rational diagonal is discrete;
  the complementary space is a point when `S` is every place.
  *Needs:* AA.4.2; AA.0.3; GlobalNumberFields, layer 6; AA.3.4.
  *Lean:* none; specified in the README only.
- **Tori never have strong approximation for finite S containing infinity.** For a nontrivial torus `T` over `F`
  and a finite set `S` of places containing all archimedean places, prove that `T(F)` is not dense in `T(𝔸^S)`, and that the
  quotient of `T(𝔸^S)` by the closure of `T(F)` has infinite exponent. Weak approximation for
  tori is asserted only for split tori (*weak-approximation-gln*) ([Rapinchuk], Proposition 2.1,
  p. 9). *Needs:* AA.4.2; AA.1.3; AA.1.4; Chebotarev, layer 10.
  *Lean:* none; specified in the README only.
- **Closed subgroups of p-adic Lie groups.** Build the analytic structure on each closed
  subgroup `C` of a finite-dimensional `ℚ_p`-analytic Lie group `L`, with its induced
  topology, and prove that continuous homomorphisms of such groups are analytic
  ([Platonov–Rapinchuk–Rapinchuk], Theorem 3.12, p. 136). Identify `Lie(C)` as a
  `ℚ_p`-Lie subalgebra of `Lie(L)`, and prove that equality implies openness and
  zero Lie algebra implies discreteness, using local exponential charts. Construct
  compact open subgroups with a saturated integral `p`-valuation ([Schneider],
  Theorem 27.1, pp. 192–194); closed subgroups have finite rank by Exercise 26.2,
  p. 181, and acquire their analytic structure by Corollary 29.6, p. 205, and
  Theorem 29.8, pp. 206–208. This analytic input is work in AA.4.2.
  *Lean:* none; specified in the README only.

  **Checks.** `ℤ_p ⊂ ℚ_p` has full Lie algebra and is open; `{0}` has zero Lie
  algebra and is discrete. For a proper finite extension `E/ℚ_p`, the closed subgroup
  `ℚ_p ⊂ (E,+)` has a one-dimensional `ℚ_p` Lie algebra, not an `E`-linear one.
  Thus neither closedness nor `E`-Zariski density supplies an `E`-analytic subgroup.

- **Closures of Zariski-dense subgroups are open.** Let `G` be connected absolutely almost
  simple over `ℚ_p`, and `Γ ⊂ G(ℚ_p)` a Zariski-dense nondiscrete subgroup. Prove that its
  closure is open in `G(ℚ_p)`, using the `p`-adic analytic closed-subgroup theorem. This
  statement does not extend to arbitrary `E/ℚ_p` with `E`-Zariski density alone ([Rapinchuk],
  Lemma 2.7, p. 16; more generally the Lie-ideal argument is
  [Platonov–Rapinchuk–Rapinchuk], Proposition 3.11, p. 136). *Needs:* AA.4.2,
  closed subgroups of p-adic Lie groups.
  *Lean:* none; specified in the README only.
- **Borel density for S-arithmetic groups.** For `G` connected absolutely almost simple over
  any number field `F`, `M : IntegralModel F H S₀`, and finite `S ⊇ S₀ ∪ ∞`
  with `G_S` noncompact, prove that `Γ(M,S)` is infinite and Zariski dense in `G`.
  The same conclusion holds for every subgroup commensurable with `Γ(M,S)`
  ([Rapinchuk], Theorem 2.3, remark after it, p. 12). *Needs:* AA.1.1; AA.3.4.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The standard model of `SL₂/ℚ` with `S = {∞}` gives the Zariski-dense `SL₂(ℤ)`.
  - The norm-one group of a definite quaternion algebra over `ℚ` has finite integral
    group at `S = {∞}` (the `24` norm-one units of the Hurwitz order); the noncompactness
    hypothesis fails.
  - For that norm-one group, adding a split finite place makes `G_S` noncompact and
    the model's `S`-integral group infinite and Zariski dense.
- **Open subgroups of finite covolume have finite index.** If `Δ` is an open subgroup of a
  locally compact group `H` such that `H/Δ` carries a nonzero finite `H`-invariant Radon measure,
  prove that `Δ` has finite index in `H` ([Rapinchuk], §2.6, p. 16). *Needs:* AA.2.2.
  *Lean:* none; specified in the README only.
- **Strong approximation through finitely many places.** For an affine algebraic group
  `G` over any number field `F`, `M : IntegralModel F H S₀`, and finite
  `S ⊇ S₀ ∪ ∞`, prove that `G` has strong approximation with respect to `S` iff for every
  finite set `S₁` disjoint from `S`, the image of `Γ(M,S ∪ S₁)` is dense in
  `G_{S₁} = ∏_{v∈S₁} G(F_v)` ([Rapinchuk], §2.6, p. 16).
  *Needs:* AA.1.1 (away-`S` characterization); AA.4.2; AA.1.5.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For the standard `SL₂/ℚ` model, `SL₂(ℤ[1/p])` is dense in `SL₂(ℚ_p)`.
  - For `G_a/ℚ`, the model `X ↦ pT` gives `Γ(M,{∞,p}) = ℤ[1/p]` and the same
    density in `ℚ_p` as the standard model.
  - For the standard `G_m/ℚ` model, `Γ(M,{∞,p}) = {±p^n : n ∈ ℤ}` is not dense in
    `ℚ_p^×`, detecting failure of strong approximation.
- **S-arithmetic groups are not discrete at an extra place.** For any number field `F`,
  connected absolutely almost simple `G/F`, `M : IntegralModel F H S₀`, finite
  `S ⊇ S₀ ∪ ∞` with `G_S` noncompact, and finite nonempty `S₁` disjoint from `S`,
  prove that the image of `Γ(M,S ∪ S₁)` in `G_{S₁}` is not discrete and is infinite
  ([Rapinchuk], §2.6, p. 16). *Needs:* AA.1.1; AA.3.4 (the `S`-arithmetic lattice theorem).
  *Lean:* none; specified in the README only.

  **Checks.**
  - For the standard `SL₂/ℚ` model and `S₁ = {p}`, the upper unipotents with entries
    `p^n` are distinct elements tending to the identity in `SL₂(ℚ_p)`.
  - At two extra primes the image is nondiscrete in the product; integrality away from
    their union still uses the same model.
  - For the definite quaternion norm-one group with `S = {∞}`, `G_S` is compact
    and the group at an extra split prime is discrete; the noncompactness assumption matters.
- **Finite covolume of a projection closure.** (*projection-finite-covolume*) Let `A` and `B`
  be second countable locally compact Hausdorff groups, `Γ ⊂ A × B` a lattice (a discrete
  subgroup with a nonzero finite `(A × B)`-invariant Radon measure on `Γ \ (A × B)`), and `Δ` the
  closure of its `B`-projection; `B` acts on `Γ \ (A × B)` and on `Δ\B` by right translation in the
  second factor. Prove that `Δ\B` carries a nonzero finite `B`-invariant Radon measure
  (push forward the finite quotient measure; [Platonov–Rapinchuk–Rapinchuk],
  Lemma 3.66, pp. 191–192, uses this construction with extra assumptions
  for its nondiscreteness conclusion). *Needs:* AA.2.2.
  *Lean:* none; specified in the README only.
- **Lie algebra of an arithmetic closure over `ℚ`.** For `G` connected absolutely almost
  simple over `ℚ`, `M : IntegralModel ℚ H S₀`, finite `S ⊇ S₀ ∪ {∞}` with
  `G(ℚ_S)` noncompact, and a finite nonempty set `S₁` of rational primes disjoint from `S`,
  the closure of `Γ(M,S ∪ S₁)` in `∏_{p∈S₁} G(ℚ_p)` has full `ℚ_p` Lie algebra in each factor.
  Borel density makes each projected Lie algebra an ideal, and nondiscreteness makes it
  nonzero. Distinct primes are separated by the pro-`p` subgroups of compact opens
  ([Platonov], Proposition 3.2, pp. 1144–1145; [Rapinchuk], Lemma 2.7, p. 16 and §3,
  pp. 17–18). *Needs:* AA.3.4; AA.4.2, closed subgroups of p-adic Lie groups and Borel density
  for S-arithmetic groups.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The standard `SL₂` model has closure Lie algebra `sl₂(ℚ_p)` at one extra prime.
  - At two distinct primes the Lie algebras form the full product; compact pro-`p`
    and pro-`q` subgroups separate the factors.
  - Replacing the standard model by its conjugate under `diag(p,1)` changes the integral
    subgroup but not the full closure Lie algebra.

- **Number-field arithmetic closure.** (*number-field-arithmetic-closure*)
  For any number field `F`, connected absolutely almost simple `G/F`,
  `M : IntegralModel F H S₀`, finite `S ⊇ S₀ ∪ ∞` with `G_S` noncompact,
  and finite `S₁` disjoint from `S`, let `Δ` be the closure of `Γ(M,S ∪ S₁)`
  in `∏_{v∈S₁} G(F_v)`.
  Prove that for every rational prime
  `p`, the Lie algebra of the projection closure in
  `∏_{v∈S₁,v|p} Res_{F_v/ℚ_p} G(F_v)` is the entire product as a `ℚ_p` Lie
  algebra. First establish that
  `Γ(M,S ∪ S₁)` is `ℚ`-Zariski dense in `Res_{F/ℚ} G`, including when `S`
  contains only some places over a rational prime. Prove that `Δ` is open and of finite index.
  Establish density by a commensurator argument, extending the proof of [Platonov–Rapinchuk],
  §4.4, pp. 205–206. Put `R=Res_{F/ℚ}G`, which is `ℚ`-simple, and let `Γ` be the
  actual partial-place group `Γ(M,S ∪ S₁)`. Reduction theory and `G_S` noncompact
  make `Γ` infinite. The commensuration target says that every element
  of `G(F)=R(ℚ)` commensurates `Γ`: outside the chosen places, conjugation changes
  only finitely many integral compact opens, whose intersections have finite index.
  Thus the identity component `J` of the `ℚ`-Zariski closure of `Γ` is positive
  dimensional and normalized by `R(ℚ)`. Rational-point Zariski density in connected
  groups ([Platonov–Rapinchuk], Theorem 2.2) makes `J` normal in `R`; `ℚ`-simplicity gives `J=R`.
  This proves the Zariski density without enlarging `S` or asserting
  finite index in a rational-prime-saturated group.
  After base change to `ℚ_p`, the algebraic stabilizer of the closure Lie algebra
  contains `Γ`, so it contains the whole restricted group, including every factor
  over `p`. Project to the factors in `S₁`; the Lie algebra is an ideal in that entire
  product. Each restricted simple
  factor is `ℚ_p`-simple (after algebraic closure its simple factors are
  transitively permuted by the local Galois group); nondiscreteness at each
  place makes every projected ideal nonzero. Ideals in a direct sum of simple
  Lie algebras are sums of factors, excluding diagonal graphs even when two
  places lie over the same `p`. Separate distinct primes using compact
  pro-`p` subgroups, then use the finite-covolume theorem.
  This extends the ideal argument of [Rapinchuk], Lemma 2.7, p. 16 and §3,
  pp. 17–18, with the scalar-restriction decomposition of AA.1.4; it does not
  infer openness from factorwise surjectivity alone.
  *Needs:* AA.1.1; AA.3.4,
  infinitude from reduction theory,
  rational-point Zariski density and `ℚ`-simplicity of the restriction; local restriction of
  scalars, closed-subgroup Lie theory, extra-place nondiscreteness,
  *projection-finite-covolume*.
  *Lean:* none; specified in the README only.

  **Checks.** Two distinct places of `F` over the same `p` can both be present
  in `S₁`; the diagonal Lie subalgebra in two copies
  of `sl₂(ℚ_p)` surjects to each factor but is not an ideal.
  One of two places over `p` may lie in `S` and the other
  in `S₁`. For `F=ℚ(√2)`, write `π=3+√2`, `π′=3−√2`: `ππ′=7`.
  A Check gives pairwise distinct additive cosets of
  `π′^(−n)` modulo `𝒪_F[1/π]`. The corresponding upper-unipotent matrices give
  infinitely many cosets of `SL₂(𝒪_F[1/π])` in `SL₂(𝒪_F[1/7])`.
  This rules out transferring density by finite index from the saturated group.


- **Openness in a finite product of rational completions.** For connected absolutely almost
  simple `G/ℚ`, `M : IntegralModel ℚ H S₀`, finite `S ⊇ S₀ ∪ {∞}` with
  `G(ℚ_S)` noncompact, and finite nonempty `S₁` disjoint from `S`, prove that the closure
  of `Γ(M,S ∪ S₁)` is open in `∏_{p∈S₁} G(ℚ_p)` and has finite index, by its finite
  covolume ([Platonov], Propositions 3.2–3.3, pp. 1144–1145).
  *Needs:* AA.1.1; AA.4.2; *projection-finite-covolume*.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For the standard `SL₂/ℚ` model the closure is the whole product.
  - Changing the model at fixed `S ∪ S₁` preserves openness and finite index by
    commensurability; it need not preserve an arbitrary subgroup's exact closure.
  - For a definite quaternion norm-one group with `S = {∞}`, the closure at a split
    extra prime is discrete, so the assertion without noncompactness would fail.
- **Anisotropic factors from weak approximation.** For `G/F` connected absolutely almost
  simple and simply connected over any number field, `S` finite containing infinity
  with `G(F_S)` noncompact, let `T` be the finite set of anisotropic finite places outside `S`. Once the closure of
  `G(F)G(F_S)` contains each isotropic local factor, closedness and density of the
  finite-support subgroup show that it contains the whole adelic factor away from `T`.
  Weak approximation makes its projection to `∏_{v∈T} G(F_v)` dense. Apply
  the following topological lemma: for groups `A, B` with
  topologies and a closed subgroup `C ≤ A × B`, if `A × {1} ⊆ C` and the projection of
  `C` to `B` is dense, then `C = A × B`. Thus the adelic closure is the whole group
  ([Platonov addendum], §§1–2, pp. 784–785, with the preceding number-field
  closure argument). *Needs:* AA.4.1 `hasWeakApproximation_of_simplyConnected`; AA.4.2;
  ReductiveGroupsPartII, RG2.4 (kneser-tits-local).
  *Lean:* none; specified in the README only.
- **Arithmetic closure at one isotropic place.** Let `F` be any number field, `G` connected,
  absolutely almost simple and simply connected over `F`, `S` finite, containing the archimedean
  places, with `G_S` noncompact, `v ∉ S` a finite place at which `G` is `F_v`-isotropic, and
  `W ⊂ G(𝔸_F^{S∪{v}})` a compact open subgroup. Prove that the image of
  `Γ_W = G(F) ∩ (G_S × G(F_v) × W)` is dense in `G(F_v)`; consequently the closure of `G(F)G_S` in
  `G(𝔸_F)` contains `G(F_v)`, placed at `v` ([Platonov], §3.4, p. 1145; [Rapinchuk], §2.6, pp. 16–17; [Rapinchuk], Remark 1
  after Theorem 2.3, p. 12). *Needs:* AA.3.4; AA.4.2; ReductiveGroupsPartII, RG2.4
  (kneser-tits-local); the openness of the arithmetic closure over `F` (*number-field-arithmetic-closure*). For each compact-open
  condition `W` and any `M : IntegralModel F H S₀` with `S₀ ⊆ S`,
  `Γ_W` is commensurable with `Γ(M,S ∪ {v})` by AA.3.4's compact-open comparison.
  Apply the whole-product Lie-ideal argument before local Kneser–Tits; separate
  rational primes with pro-p subgroups. No saturation of `S` is used.
  *Lean:* none; specified in the README only.
  **Checks.**
  - For `SL₂/ℚ`, `S = {∞}` and the standard integral level away from `p`,
    `Γ_W = SL₂(ℤ[1/p])` is dense in `SL₂(ℚ_p)`.
  - Replacing `W` by an open subgroup of finite index preserves this density;
    the isotropic simply connected local group has no proper subgroup of finite index.
  - For a definite quaternion norm-one group, `S = {∞}` has compact `G_S` and
    its group integral away from a split `p` is discrete at `p`; adding a different
    split place to `S` satisfies the noncompactness hypothesis and gives density at `p`.

- **Almost all local factors are isotropic.** (*isotropic-almost-everywhere*) For `F` a number
  field and `G` a connected semisimple group over `F` with `dim G > 0`, prove that `G` is
  quasi-split, hence isotropic, over `F_v` for all but finitely many places `v`; in particular,
  for finite `S` the set of places `v ∉ S` at which `G` is `F_v`-anisotropic is finite ([Arthur],
  §16, p. 89). *Needs:* AA.1.1 (reductive models outside finitely many places);
  ReductiveGroupsPartII, RG2.3, reductive-model (over the complete discrete valuation ring
  `𝒪_v` with finite residue field, a reductive model gives an unramified, hence quasi-split group);
  ReductiveGroups, layer 7.
  *Lean:* none; specified in the README only.
- **Strong approximation: sufficiency.** (*strong-approximation-sufficiency*) Let `G` be
  connected, absolutely almost simple and simply connected over a number field `F`, and `S` a
  finite set of places containing the archimedean ones with `G_S = ∏_{v∈S} G(F_v)` noncompact.
  Prove that `G` has strong approximation with respect to `S` ([Rapinchuk], Theorem 2.3, p. 12;
  [Rapinchuk], Remark 1 after Theorem 2.3, p. 12). Route: by *isotropic-almost-everywhere* and
  the arithmetic closure at one isotropic place, the closure of `G(F)G_S` contains `G(F_v)` for
  every `F_v`-isotropic `v ∉ S`; the anisotropic-factors argument with weak approximation then
  gives the whole of `G(𝔸_F)`. *Needs:* AA.4.2; AA.4.1.
  *Lean:* none; specified in the README only.

  **Checks.**
  - `SL₂` over `ℚ` with `S = {∞}`: `SL₂(ℝ)` is noncompact, and the conclusion gives the
    surjectivity of `SL₂(ℤ) → SL₂(ℤ/Nℤ)` for every `N ≥ 1`: every coset of the open kernel of
    `SL₂(ℤ̂) → SL₂(ℤ/Nℤ)` contains a rational point, which lies in `SL₂(ℚ) ∩ SL₂(ℤ̂) = SL₂(ℤ)`
    (Tau Ceti `Matrix.SpecialLinearGroup.map_intCast_zmod_surjective`).
  - Simple connectedness cannot be dropped: `PGL₂` over `ℚ` with `S = {∞}` has noncompact
    `PGL₂(ℝ)`, but the determinant modulo squares is continuous with open kernel, and the open
    set of finite adelic points with component in `PGL₂(ℤ_p)` at every `p ≠ 5` and determinant
    class `2` at `5` contains no rational point. The determinant class of such a point has even
    valuation at every prime, so it is `±1`, and both `1` and `−1 ≡ 4` are squares mod `5`
    while `2` is not.
  - Noncompactness cannot be dropped: the norm-one group of a definite quaternion algebra over
    `ℚ` is simply connected with compact `G_∞`; its integral group at the Hurwitz order is the
    finite group of `24` units, so it is discrete in `G(𝔸_{ℚ,f})` and not dense.
- **Strong approximation: necessity.** For `G` connected absolutely almost simple over `F` and
  `S` finite containing all archimedean places, in the setting of
  *strong-approximation-sufficiency* without its hypotheses, prove
  that if `G` has strong approximation with respect to `S` then `G_S` is noncompact and `G` is
  simply connected ([Rapinchuk], §2.3, p. 11). *Needs:* AA.4.2; AA.1.3; Chebotarev, layer 10; Tau
  Ceti `TauCeti.simplyConnectedSemisimpleCommHopfAlgProperty`.
  *Lean:* none; specified in the README only.
- **Strong approximation for semisimple groups.** Let `G` be connected semisimple simply
  connected over `F` and `S ⊇` archimedean places finite such that `G′(F_S)` is noncompact for
  every `F`-simple factor `G′` of `G`. Prove that `G` has strong approximation with respect to
  `S`, equivalently `G(𝔸_F) = G(F)·G(F_S)·U` for every compact open `U ⊂ G(𝔸_F^S)`; in
  particular `G(F)\G(𝔸_{F,f})/U` is a single point when `S` is the set of archimedean places
  ([Arthur], Theorem 2.1(a), p. 12). The equivalence holds because the compact open subgroups
  form a neighbourhood basis of `1` in `G(𝔸_F^S)`. Route: `G` is the product of its `F`-simple
  factors, each `Res_{E/F} G₁` with `G₁` absolutely almost simple simply connected over a number
  field `E` (ReductiveGroups, layer 6); strong approximation for `Res_{E/F} G₁` with respect to
  `S` is strong approximation for `G₁` with respect to the places of `E` above `S` (AA.1.4),
  where *strong-approximation-sufficiency* applies. *Needs:* AA.4.2; AA.1.4; ReductiveGroups,
  layer 6.
  The factorwise noncompactness condition is equivalently noncompactness of `Q(F_S)` for every
  nontrivial connected semisimple quotient `Q` of `G`. In coordinates these quotients are
  injective Hopf maps `O(Q) → O(G)`; nontriviality is failure of surjectivity of the scalar map
  `F → O(Q)`. A nontrivial semisimple quotient has a simple factor, while each simple factor
  of `G` occurs as a quotient up to a central isogeny. Central isogenies preserve compactness
  of local point groups, so the two conditions agree.
  *Lean:* `Approximation.hasStrongApproximation_of_simplyConnected` (all number fields and finite `S = ∞ ∪ S_f`).

  **Checks.**
  - `SL_n` for `n ≥ 2` has noncompact archimedean points and satisfies strong approximation
    away from infinity; ranks zero and one give the trivial group, with no nontrivial quotient.
  - For a definite quaternion algebra over `ℚ`, its norm-one group is compact at infinity;
    omitting this noncompactness hypothesis would falsely give strong approximation there.
  - For a product of `SL₂` and that definite norm-one group, the full real point group is
    noncompact but the second quotient is compact. Noncompactness of the whole group alone
    does not imply strong approximation.

### 4.2a Strong approximation for an arbitrary finite set of places

- **Strong approximation away from any finite set of places.** (*strong-approximation-any-places*)
  Let `G` be connected, absolutely almost simple and simply connected over a number field `F`, and
  `S` a nonempty finite set of places of `F`, archimedean or not (`S` need not contain the
  archimedean places), with `G_S = ∏_{v∈S} G(F_v)` noncompact, embedded in `G(𝔸_F)` with component
  `1` outside `S`. Prove that `G(F)·G_S` is dense in `G(𝔸_F)`, the full adele group ([Rapinchuk],
  Theorem 2.3, p. 12, stated for any finite set of places and attributed there to [Kneser] and
  [Platonov] in characteristic zero). When `S` contains
  the archimedean places this is *strong-approximation-sufficiency* (AA.4.2), and the density is
  `Approximation.HasStrongApproximation`; for the other `S`, `G_S` lacks the factors at the
  archimedean places outside `S`, and the density at those places is proved as part of this target.
  *Needs:* AA.4.2 (*strong-approximation-sufficiency*, which is the case of an `S` containing the
  archimedean places); AA.1.2; AA.0.3; for the other `S`, the density at the archimedean places
  outside `S` is proved as part of this target ([Platonov–Rapinchuk], §7.4).
  *Lean:* none; specified in the README only.

  **Checks.**
  - For the norm-one group `D¹` of a definite quaternion algebra `D` over `ℚ` and `S = {p}` with
    `p` split in `D`, `D¹(ℚ_p) ≅ SL₂(ℚ_p)` is noncompact
    (*quaternion-norm-one-strong-approximation*), so `D¹(ℚ)·D¹(ℚ_p)` is dense in `D¹(𝔸_ℚ)`,
    although `S` contains no archimedean place and `D¹(ℝ)` is compact; for `S = {∞}` the
    noncompactness hypothesis fails (Checks of *strong-approximation-sufficiency*).
  - `S = ∅` is excluded: `G_∅` is trivial, hence compact, and `G(F)` is discrete in `G(𝔸_F)`
    (AA.1.3), so it is not dense when `G` is nontrivial.

### 4.3 Neat elements and levels

- **Eigenvalues of algebraic tensor subquotients.** For `k` a field of characteristic `0` with
  algebraic closure `k̄`, `G` an affine group scheme of finite type over `k`, `ρ : G → GL(V)` a
  closed immersion (a closed faithful algebraic representation), `σ : G → GL(W)` an algebraic
  representation and `g ∈ G(k)`, prove that every eigenvalue of `σ(g)` over `k̄` lies in the
  multiplicative subgroup generated by the eigenvalues of `ρ(g)` ([Milne], §3, p. 34). *Needs:*
  ReductiveGroups, layer 1.
  *Lean:* none; specified in the README only.
- **Neat elements.** For a number field `F` with a fixed embedding `τ : F → ℂ` and a linear
  algebraic group `G`, define `Neat.IsNeatAut α : Prop` for `α ∈ GL(V)`, `V` over a subfield of
  `ℂ`: `α` is neat if its eigenvalues in `ℂ` generate a torsion-free subgroup of `ℂ^×`; and
  neatness of `g ∈ G(F)`: `g` is neat if `ρ(g)` is neat for one faithful
  `F`-representation `ρ`, via a chosen faithful representation; a neat subgroup is a
  subgroup all of whose elements are neat. The notion does not depend on `τ`, since an
  automorphism of `ℂ` carries one eigenvalue group isomorphically onto the other. It is weaker
  than neatness of `g` as an element of `(Res_{F/ℚ}G)(ℚ)`, whose eigenvalues include all Galois
  conjugates: `√2 ∈ G_m(ℚ(√2))` is neat, but `±√2` generate a group containing `−1`. The group
  representation is algebraic and faithful, rather than merely injective as a map on
  `F`-rational points; in Hopf coordinates it is induced by a surjective `GL_n`-coordinate
  morphism `O(GL_n) → O(G)`. Define `Neat.algebraicPointMap` (for a `GL_n` coordinate bialgebra
  morphism `r : O(GL_n) → O(G)` and an embedding `F → ℂ`, evaluate `r` on `F`-points through Tau
  Ceti `GeneralLinear.pointsMulEquiv` and extend matrix entries to `ℂ`), the predicate that
  the point homomorphism is induced by such an algebraic coordinate morphism, using the
  specified coefficient embedding, and `Neat.IsFaithfulAlgebraicPointHom` (the point
  homomorphism is induced by a surjective coordinate morphism, hence a closed algebraic
  immersion; this is stronger than injectivity on rational points). Prove that if
  `g` is neat then so is `g^n`, and that a neat element of finite order
  is `1` ([Milne], §3, p. 34). *Needs:* AA.1.3.
  *Lean:* `Neat.IsNeatAut`, `Neat.algebraicPointMap`, `Neat.IsFaithfulAlgebraicPointHom`
  (definitions used by the existence and covering theorems).

  **Checks.**
  - `diag(2, 1/2) ∈ SL_2(ℚ)` is neat.
  - The order-`3` element `(0 −1; 1 −1)` of `SL_2(ℤ)` is not neat.
  - Nor is a torsion-free element whose eigenvalue group contains `ζ_3`, such as
    `(0 −1; 1 1)·(scalar 2)` in `GL_2(ℚ)`: its determinant is `4`, so it has infinite
    order, while the ratio of its eigenvalues is a nontrivial cube root of unity.
  - For `r` the identity of `O(GL_n)`, `Neat.algebraicPointMap τ n r` is
    `Matrix.GeneralLinearGroup.map τ` composed with `TauCeti.GeneralLinear.pointsMulEquiv`,
    and satisfies `Neat.IsFaithfulAlgebraicPointHom` since its coordinate map is surjective.
  - The trivial group has a faithful dimension-zero representation: the surjective counit
    `O(GL₀) → F` induces a point map satisfying `Neat.IsFaithfulAlgebraicPointHom`.
  - Over `ℚ`, the coordinate map `X ↦ T³` of the cube map `G_m → GL₁` has point map `x ↦ x³`,
    injective on `ℚ^×`, but that point map is not `Neat.IsFaithfulAlgebraicPointHom`: a surjective
    bialgebra map `O(GL₁) → ℚ[T,T⁻¹]` sends `X` to `T` or `T⁻¹`, with point map `x ↦ x^{±1}`.
  - The trivial point action of `G_m` is not `Neat.IsFaithfulAlgebraicPointHom`, since a
    surjective coordinate map makes the point map injective on `F^×`.
- **Neatness does not depend on the representation.** For a finite-type linear algebraic group
  `G` over the number field `F`, `ρ` a faithful algebraic representation (a closed immersion),
  `σ` an algebraic representation defined over a subfield of `ℂ`, and the compared complex point
  actions using the same embedding `F → ℂ`, prove that if `ρ(g)` is neat then `σ(g)` is neat.
  Arbitrary homomorphisms of the abstract rational-point group are excluded ([Milne], §3,
  p. 34). *Needs:* AA.4.3.
  *Lean:* none; specified in the README only.
- **Neatness is stable under subgroups, conjugation and homomorphisms.** For `G, G′` linear
  algebraic over `F`, prove that subgroups of neat subgroups are neat, that conjugates of neat
  subgroups by elements of `G(F)` are neat, and that for a homomorphism `φ : G → G′` of linear
  algebraic groups the image `φ(Γ)` of a neat subgroup `Γ` is neat ([Milne], §3, p. 34). *Needs:*
  AA.4.3.
  *Lean:* none; specified in the README only.
- **Neat groups are torsion free.** For `G` linear algebraic, prove that a neat subgroup of
  `G(F)` is torsion free ([Milne], §3, p. 34). *Needs:* AA.4.3.
  *Lean:* none; specified in the README only.
- **Neat compact open levels.** For `G` linear algebraic over `F`, define
  `Neat.IsNeatLevel`: a compact open
  subgroup `U ⊂ G(𝔸_{F,f})` is neat if `G(F) ∩ x U x⁻¹ = levelArithmetic x U` is neat for every
  `x ∈ G(𝔸_{F,f})`, for the chosen faithful representation
  (convention: all rational intersections, not every element of `U`). Prove
  that a compact open subgroup of a neat level is neat,
  that conjugates of neat levels are neat, and
  that all `levelArithmetic x U` are torsion free ([Milne], §5, p. 58). *Needs:* AA.4.3; AA.3.4.
  *Lean:* `Neat.IsNeatLevel` (the predicate used by the existence and covering theorems).

  **Checks.**
  - The level `K(3) ⊂ GL_2(ℤ̂)` is neat: every `GL_2(ℚ) ∩ xK(3)x⁻¹` (`x ∈ GL_2(𝔸_f)`) is neat by
    *neat-criterion-one-prime* at `p = 3`.
  - For `x = 1` this group is `Γ(3) = SL_2(ℤ) ∩ K(3)`, since a determinant in `{±1}` congruent to
    `1` mod `3` equals `1`.
  - `GL_2(ℤ̂)` is not neat: it contains `−1 ∈ GL_2(ℤ)`.
- **Stable lattices for compact p-adic matrix groups.** For a prime `p`, `n ≥ 1` and a compact
  subgroup `C ⊂ GL_n(ℚ_p)`, prove that `C` preserves a full `ℤ_p`-lattice `Λ ⊂ ℚ_p^n`, hence is
  conjugate into `GL_n(ℤ_p)`. This is an owned deduction from compactness and the DVR lattice
  theory of LocalFieldsRamification, layer 0 (the auxiliary input to the congruence argument
  of [Milne], Proposition 3.5, p. 34): the union of the orbits of standard basis vectors is
  bounded, so its `ℤ_p`-span lies between `ℤ_p^n` and `p^{−r}ℤ_p^n` for some `r`.
  Noetherianity makes the span finitely generated, and torsion-free modules over the DVR
  are free. The group permutes these orbits, hence preserves the span.
  *Needs:* AA.1.5; LocalFieldsRamification, layer 0.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The trivial subgroup preserves the standard lattice.
  - `GL_n(ℤ_p)` preserves `ℤ_p^n`.
  - The order-two matrix `[[0,p],[p⁻¹,0]]` preserves `pℤ_p × ℤ_p`, but not `ℤ_p²`.
- **Distance of p-adic roots of unity from one.** For a prime `p`, `ℚ̄_p` an algebraic closure
  of `ℚ_p` with the unique extension of `|·|_p`, and `ζ ∈ ℚ̄_p` a root of unity with `ζ ≠ 1`,
  prove `|ζ − 1|_p ≥ p^{−1/(p−1)}`; more precisely a primitive `p^k`-th root (`k ≥ 1`) has
  distance `p^{−1/(p^{k−1}(p−1))}`, while a nontrivial root of order prime to `p` has distance
  one. This is an owned cyclotomic deduction in the congruence argument of [Milne],
  Proposition 3.5, p. 34: reduction preserves the order of prime-to-`p` roots, while
  `Φ_{p^k}(1) = p` is the product of the `φ(p^k)` conjugate differences with equal
  extended valuation. For mixed order, the nontrivial prime-to-`p` part gives distance one.
  *Needs:* LocalFieldsRamification, layer 0 (valuation extension) and layer 1 (residue units).
  *Lean:* none; specified in the README only.

  **Checks.**
  - At `p = 2`, `|−1 − 1|₂ = 1/2`, attaining the lower bound.
  - A primitive cube root at `p = 3` has distance `3^{−1/2}`.
  - A primitive cube root at `p = 2` has distance one.
- **Eigenvalue bound for congruence matrices.** For a prime `p`, `a ≥ 1` and
  `M ∈ 1 + p^a M_n(ℤ_p)`, with eigenvalues taken in `ℚ̄_p` with the extended absolute value, prove
  that every eigenvalue `λ` of `M` satisfies `|λ − 1|_p ≤ p^{−a}`; the eigenvalues and their
  inverses then lie in the multiplicative open ball used by *padic-ball-torsion-free* when
  `p ≥ 3, a ≥ 1` or `p = 2, a ≥ 2`. This is an owned deduction in the congruence argument
  of [Milne], Proposition 3.5, p. 34: write `M = I + p^a A`; the eigenvalues of the integral
  matrix `A` satisfy a monic integral characteristic polynomial and have absolute value at
  most one. If a root had absolute value greater than one, its leading power would
  strictly dominate all other terms, contradicting their sum being zero.
  *Needs:* AA.4.3; LocalFieldsRamification, layer 0.
  *Lean:* none; specified in the README only.

  **Checks.**
  - `M = I` has `λ − 1 = 0`.
  - The scalar matrix `(1+p^a)I` attains the bound `p^{−a}` in positive dimension.
  - `[[1,p^a],[0,1]]` has only eigenvalue `1`, although the matrix is not the identity.
- **Principal units of small radius are torsion free.** (*padic-ball-torsion-free*) For a prime
  `p`, prove that in an algebraic closure of `ℚ_p` the multiplicative group
  `{λ : |λ − 1|_p < p^{−1/(p−1)}}` contains no root of unity other than `1`; in particular
  eigenvalues of elements of `1 + pM_n(ℤ_p)` (`p ≥ 3`) or `1 + 4M_n(ℤ_2)` generate a torsion-free
  group. This is an owned deduction from *Distance of p-adic roots of unity from one* and
  *Eigenvalue bound for congruence matrices*, the auxiliary argument for [Milne],
  Proposition 3.5, p. 34: the ultrametric inequality makes this strict ball closed under
  multiplication, and `|λ|_p = 1` gives closure under inversion. The distance bound excludes
  every nonidentity torsion element.
  *Needs:* AA.4.3.
  *Lean:* none; specified in the README only.

  **Checks.**
  - At `p = 3`, `4` lies in the strict ball and has infinite multiplicative order.
  - At `p = 2`, `5` lies in the strict ball and has infinite multiplicative order.
  - At `p = 2`, `−1` lies on the boundary and has order two; a closed ball would fail.
- **A one-prime criterion for neatness.** (*neat-criterion-one-prime*) Let `ρ : G ↪ GL_n` be a
  faithful algebraic representation over the number field `F` and `U ⊂ G(𝔸_{F,f})` compact.
  Prove that if, at one place `v` above a prime `p`, every element of `U` acts through `ρ` in
  `1 + p^e M_n(𝒪_v)` with `e ≥ 1` for `p ≥ 3` and `e ≥ 2` for `p = 2`, then every rational
  intersection `G(F) ∩ xUx⁻¹` is neat. This is an owned deduction from the preceding
  eigenvalue bound and strict torsion-free ball, giving the number-field level form of the
  congruence argument of [Milne], Proposition 3.5, p. 34. For a rational point in this
  intersection, local conjugacy preserves eigenvalues; the strict ball contains the group
  they generate. Embed their algebraic splitting field at `v` to transport any complex
  multiplicative torsion relation to this ball.
  The same monic-polynomial argument works over `𝒪_v`. The congruence is modulo the rational
  prime power, so `|λ − 1|_p ≤ p^{−e} < p^{−1/(p−1)}` whatever the ramification of `v`.
  *Needs:* AA.4.3; AA.1.5; LocalFieldsRamification, layer 0.
  *Lean:* none; specified in the README only.

  **Checks.**
  - Modulo `2` alone the criterion fails: `−1 = 1 + 2·(−1)` lies in `K(2)` and is a nontrivial
    torsion element, whereas `−1 ∉ 1 + 4ℤ`.
  - `K(3) ⊂ GL₂(ℤ̂)` satisfies the criterion at `3`; all its rational conjugate intersections
    are neat.
  - Even over a ramified completion above `2`, congruence modulo `4` gives distance at most
    `1/4 < 1/2`; congruence modulo a uniformizer alone need not give this bound.
- **Neat levels exist.** For `G` linear algebraic over `F`, prove that every compact open
  `U ⊂ G(𝔸_{F,f})` contains a neat normal open subgroup of finite index, and that every
  arithmetic subgroup of `G(F)` contains a neat subgroup of finite index defined by congruence
  conditions (Borel) ([Milne], Proposition 3.5, p. 34). *Needs:* AA.4.3; AA.1.5.
  *Lean:* `Neat.exists_isNeatLevel_le`.

### 4.4 Double cosets and level topology

- **S-arithmetic decomposition at a finite place.** (*s-arithmetic-double-cosets*)
  Let `G` be an affine finite-type group over a number field `F`, `v` a specified finite
  place, and `U = U_v × U^v` under
  `G(𝔸_{F,f}) ≃ G(F_v) × G(𝔸_{F,f}^v)`, with `U_v` and `U^v` compact open. Choose
  representatives `g_j^v` for `J = G(F)\G(𝔸_{F,f}^v)/U^v`. Let `Γ_j` be the image in
  `G(F_v)` of `{γ ∈ G(F) | γ^v ∈ g_j^v U^v (g_j^v)⁻¹}`. Prove the homeomorphism
  `⊔_{j∈J} Γ_j\G(F_v)/U_v ≃ G(F)\G(𝔸_{F,f})/U`, sending `[x]` to `[(x,g_j^v)]`,
  with quotient topologies and discrete `J`. Prove that `J` is finite using AA.3.4's
  class-number finiteness for linear algebraic groups. Changing a representative conjugates
  the stabilizer and gives the compatible equivalence of its summand. Discreteness of `Γ_j`
  is not needed.
  This is the double-coset calculation of [Milne], Lemma 5.13, p. 57, with `G(F_v)/U_v`
  in place of the archimedean homogeneous space; the away-factor splitting is AA.0.3.
  *Needs:* AA.0.3; AA.1.2; AA.3.4 for finiteness; Mathlib `DoubleCoset.Quotient`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_a/ℚ` and integral `U^p`, `Γ = ℤ[1/p]` is dense in `ℚ_p`, so a general
    discreteness assertion about these stabilizers would fail.
  - For a quaternion norm-one group split at `v`, the preceding strong approximation
    target makes `J` a singleton for every `U^{v,1}`.
  - A level coupling residues at two places need not split as `U_v × U^v` and does
    not satisfy the hypothesis of this formula.

- **Nested-level map on double cosets.** For a group `G` and subgroups `H, K′ ≤ K ≤ G`, define
  the map `DoubleCoset.Quotient H K′ → DoubleCoset.Quotient H K`,
  `π : H\G/K′ → H\G/K`, `[g] ↦ [g]`, and for each `g` the map `K ⧸ K′.subgroupOf K → π⁻¹{[g]}`, `kK′ ↦ [g k]`. Prove that `π [g] = [g]`, that `π` is
  surjective, that the fibre map is surjective for each `g`, and
  that the maps for `K″ ≤ K′ ≤ K` compose; no normality is assumed
  (Tau Ceti `DoubleCoset.quotientMapOfLELeft_apply_mk`,
  `DoubleCoset.quotientMapOfLELeft_refl`, `DoubleCoset.quotientMapOfLELeft_trans`,
  `DoubleCoset.quotientMapOfLELeft_surjective`, `GroupTheory/DoubleCoset/Map.lean`, lines 34–76;
  `TauCeti.cosetToOrbitRelMapFiber_surjective`,
  `GroupTheory/DoubleCoset/Fiber.lean`, lines 57–78). Transport the left-level maps through
  inversion to change the right level; choose the inverse coset representative so the fibre
  formula is `[gk]`. *Needs:* Mathlib `DoubleCoset.Quotient`, `DoubleCoset.eq`;
  Tau Ceti `DoubleCoset.quotientMapOfLELeft`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `K′ = K`, `π` is the identity.
  - For `H = G` and `[K : K′] = 2` there is one fine class, so the fibre size `1` is not the
    index `2`.
  - For `H = 1`, the fibre has exactly `[K : K′]` elements, unlike the `H = G` case above.

  - In `S₃`, with `H = K′ = 1`, `K = S₃`, `g = (01)` and `k = (12)`,
    the fibre map takes `[k]` to `[gk]`; `(gk)(0) = 1` whereas `(kg)(0) = 2`.

- **Finite-index bound for level changes.** For `K′ ≤ K` of finite index `N`, prove that every
  fibre of `H\G/K′ → H\G/K` has at most `N` elements, and that if `H\G/K` is finite of
  cardinality `h` then `H\G/K′` is finite of cardinality at most `Nh`
  (the conclusion states finiteness as well as the bound). No
  normality, freeness or neatness is assumed. This is an owned deduction from the
  preceding fibre surjection and Tau Ceti
  `TauCeti.finite_fiber_orbitRel_map_of_isFiniteRelIndex`,
  `GroupTheory/DoubleCoset/Fiber.lean`, lines 80–90: a quotient of `N` cosets is finite
  with cardinality at most `N`; sum this bound over the `h` coarse classes.
  *Needs:* AA.4.4.
  *Lean:* none; specified in the README only.

  **Checks.**
  - `Nat.card ℤ = 0`, so `Nat.card X ≤ Nh` holds for every infinite `X`; the bound alone does not
    give finiteness.
  - With `H = 1` and `[K : K′] = 2`, every fibre has size `2`, attaining the bound.
  - With `H = G` and the same index, both double-coset spaces are singletons and the
    fibre has size `1`, strictly below the bound.
- **Conjugate levels give equivalent double-coset sets.** For a group `G`, `H, K ≤ G` and
  `a ∈ G`, prove that `[g] ↦ [ga]` is a bijection `H\G/(aKa⁻¹) ≃ H\G/K` with inverse
  `[x] ↦ [xa⁻¹]`; `a` need not normalize `H` ([LT], §3.2, pp. 11–16 (conjugate lattice
  stabilizers; the abstract bijection is a direct double-coset calculation)). *Needs:* Mathlib
  `DoubleCoset.eq`, `DoubleCoset.Quotient`.
  *Lean:* none; specified in the README only.
  **Checks.**
  - For `a = 1`, the representative is unchanged.
  - In `S₃`, `g = (01)`, `a = (12)` gives `(ga)(0) = 1`, whereas `(ag)(0) = 2`;
    the bijection uses the former.
  - With `g = (01)` and `a = (01)(12)`, `(ga)(0) = 0`, whereas `(ga⁻¹)(0) = 2`;
    the forward map uses `a`.

- **Index of product subgroups with finite exceptional support.** For groups `H_v` with
  subgroups `S_v ≤ H_v` equal to `H_v` outside a finite set `B` and of finite index for `v ∈ B`,
  prove `(∏ H_v)/(∏ S_v) ≃ ∏_{v∈B} H_v/S_v` and `[∏ H_v : ∏ S_v] = ∏_{v∈B} [H_v : S_v]`; in
  particular for compact open product levels in `G(𝔸_f)`, `[∏ K_v : ∏ K′_v] = ∏_v [K_v : K′_v]`
  as an owned finite-support deduction from Mathlib `Subgroup.index_pi`
  (`GroupTheory/Index.lean`, lines 643–649). Split the index set into `B` and its complement;
  the subgroup on the complement is the full product and its coset space is a point.
  Coordinate restriction and extension by identity give the displayed equivalence. For varying
  groups, apply the finite product-index formula inductively using `Subgroup.index_prod`.
  [LT], §3.2.1, (20), p. 14, is the lattice-counting application.
  *Needs:* AA.1.5; Mathlib `Subgroup.index_prod`, `Subgroup.index_pi`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `B = ∅`, every subgroup is the whole group, and the coset space is a singleton.
  - In `∏_{n∈ℕ} ℤ`, take `S₀ = 2ℤ`, `S₁ = 3ℤ` and all other `S_n = ℤ`; the index is `6`.
  - If `S_n = 2ℤ` for every `n∈ℕ`, the quotient has infinitely many cosets; the finite-support
    hypothesis fails, and no finite product of the local indices gives its index.
- **Level quotients.** For a connected reductive group `G` over `F`, compact open
  `U ⊂ G(𝔸_{F,f})` and a closed subgroup `K_∞ ⊂ G(F_∞)` (for example a maximal compact subgroup
  times `A_G(ℝ)^0`, or trivial), define `LevelMaps.LevelQuotient U K∞ : Type`, the level
  quotient `X_U = G(F)\G(𝔸_F)/K_∞U` (the quotient of `G(𝔸_F)` by the double-coset
  relation `x ∼ γ x k` for `γ ∈ G(F)` and `k` in `LevelMaps.levelSubgroup`, the subgroup
  `K∞ × U`) with the quotient topology, with
  the projection `mk : G(𝔸) → LevelQuotient U K∞`, and the homeomorphism
  `LevelQuotient (g U g⁻¹) K∞ ≃ₜ LevelQuotient U K∞`, the right action of `G(𝔸_f)` by Hecke
  translation `X_{gUg⁻¹} ≃ X_U`, `[x] ↦ [xg]`. For `U′ ≤ U`, `[x] ↦ [x]` is the level map
  `X_{U′} → X_U` (`LevelMaps.levelMap`). Prove that
  `mk (diagonal γ * x) = mk x` ([Milne], §5, footnote 40, p. 57). *Needs:* AA.3.4; AA.1.2.
  *Lean:* `LevelMaps.levelSubgroup`, `LevelMaps.LevelQuotient`, `LevelMaps.levelMap`
  (the native double quotient and its level map).

  **Checks.**
  - For `GL_1/ℚ`, `U = ℤ̂^×` (the maximal compact open subgroup) and `K∞ = ℝ^×`,
    `LevelQuotient` is a point.
  - For `SL_2/ℚ` with `K∞ = 1` and `U = SL_2(ℤ̂)`, `LevelQuotient` is `SL_2(ℤ)\SL_2(ℝ)` (strong
    approximation, *strong-approximation-sufficiency*), not the one-point set `SL_2(ℚ)\SL_2(𝔸_f)/U`.

- **Compact kernel of height on an archimedean level.** (*compact-kernel-split-centre*) For
  connected reductive `G/F`, let `K∞ ⊂ G(F_∞)` be closed, contain `A_G(ℝ)^0`, and be compact
  modulo it, with `G(F_∞)` inside `G(𝔸_F)` as the adeles with finite component `1`. Prove that
  `K∞ ∩ ker H_G` is compact, and that multiplication gives an isomorphism of topological groups
  `A_G(ℝ)^0 × (K∞ ∩ ker H_G) ≃ K∞`. This is this roadmap's deduction from
  *split-centre-decomposition*, the product `G(𝔸_F) = G(𝔸_F)^1 × A_G(ℝ)^0` ([Arthur], §3,
  pp. 15–16): for `k ∈ K∞` with components `k = k¹a`, `a ∈ A_G(ℝ)^0 ⊆ K∞` gives
  `k¹ = ka⁻¹ ∈ K∞ ∩ ker H_G`, so the product restricts to `K∞`; then
  `k ↦ k¹` is a continuous bijection from the compact group `K∞/A_G(ℝ)^0` onto
  `K∞ ∩ ker H_G`. *Needs:* AA.2.1 (*split-centre-decomposition*).
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `G_m/ℚ` and `K∞ = ℝ_{>0} = A_G(ℝ)^0`, the kernel `K∞ ∩ ker H_G` is `{1}`; for
    `K∞ = ℝ^×` it is `{±1}`, and `ℝ^× = ℝ_{>0} × {±1}`.
  - For `SL₂/ℚ`, `A_G(ℝ)^0` is trivial, so `K∞` is compact and equals its own kernel part.
  - Containing `A_G(ℝ)^0` is used: for `G_m/ℚ` and the compact `K∞ = {±1}`, which does not
    contain `ℝ_{>0}`, the product `A_G(ℝ)^0 · (K∞ ∩ ker H_G)` is `ℝ^×`, not `K∞`.
- **Finite full rational stabilizers.** (*rational-stabilizer-finite*) For `F` a number field,
  `G` connected reductive over `F` (more generally `G` of finite type), `K∞ ⊂ G(F_∞)` a subgroup
  such that `K∞ ∩ ker H_G` is compact — that is, the adelic points with archimedean component in
  `K∞`, finite component `1` and `H_G = 0` form a compact set; this holds for instance when `K∞` is
  closed, contains `A_G(ℝ)^0` and is compact modulo it (*compact-kernel-split-centre*) —
  `U ⊂ G(𝔸_{F,f})` compact open and `g ∈ G(𝔸_F)`, prove that
  `A_x = G(F) ∩ gK∞Ug⁻¹` is finite. Here `A_x` is the full stabilizer, before division by any
  rational central subgroup. Route: as `G(F) ⊆ G(𝔸)^1` and `H_G` vanishes on `U`, `A_x` is the
  intersection of the discrete subgroup `G(F)` with the compact set `g(K∞ ∩ ker H_G)Ug⁻¹`
  ([Arthur], §1, p. 8, for the finiteness of such an intersection; §2, p. 13, for the discrete
  arithmetic subgroups cut out by a compact open level). *Needs:* AA.4.4; AA.1.3; AA.2.1; AA.1.2.
  *Lean:* none; specified in the README only.
- **Proper arithmetic action on the level space.** For `F` a number field, `G` connected
  reductive over `F`, `K∞ ⊂ G(F_∞)` closed, containing `A_G(ℝ)^0` and compact modulo it,
  `U ⊂ G(𝔸_{F,f})` compact open, and `G(F)` acting on `G(𝔸)/K∞U` by left multiplication, prove
  under *rational-stabilizer-finite* that the discrete group `G(F)` acts properly
  discontinuously on `G(𝔸)/K∞U` with its canonical quotient topology: for compact `C, D` only
  finitely many `γ` satisfy `γC ∩ D ≠ ∅` ([Arthur], §1, p. 8, for the finiteness of a discrete
  group meeting a compact set). *Needs:* AA.4.4; AA.2.2; AA.2.1; AA.1.3.
  *Lean:* none; specified in the README only.
- **Level quotients are Hausdorff.** For compact open `U` and `K_∞` containing `A_G(ℝ)^0` and
  compact modulo it, prove that the level quotient `X_U` is Hausdorff and locally compact, and
  that `G(F)` acts properly discontinuously on `G(𝔸)/K_∞U` ([Milne], Lemma 5.13, p. 57). *Needs:*
  AA.4.4; AA.2.2; Mathlib `ProperlyDiscontinuousSMul`, `isOpenMap_quotient_mk'_mul`.
  *Lean:* none; specified in the README only.

  **Checks.** For `SL₂/ℚ` and compact `K∞` the height conditions are automatic; for `G_m/ℚ`
  the positive real subgroup has trivial height kernel and full height image; the real quadratic
  lattice in the covering-map Checks has compact height kernel but insufficient height image,
  and its fine level quotient is not Hausdorff.
- **Free action of finite level groups at neat level.** For neat compact open `U`, normal open
  `U′ ⊂ U`, and `K∞` containing `A_G(ℝ)^0` and compact modulo it, prove that the full group
  `U/U′` acts freely and properly discontinuously on `X_{U′}`. Rational stabilizers are finite,
  and neatness makes them trivial; the central rational kernel is trivial in this scope. This is
  this roadmap's deduction from *rational-stabilizer-finite* and neatness; [Milne], §5, p. 58,
  makes the arithmetic groups at small level neat. *Needs:* AA.4.4; AA.4.3.
  *Lean:* none; specified in the README only.
- **Covering maps between neat levels.** For a connected reductive group `G` over `F` (more
  generally `G` of finite type), `U′ ⊂ U` compact open with `U` neat, and `K∞ ⊂ G(F_∞)` closed
  such that `K∞ ∩ ker H_G` is compact and `H_G(K∞) = H_G(G(𝔸))` (every value of `H_G` is taken at
  an adele with archimedean component in `K∞` and finite component `1`), prove that
  `X_{U′} → X_U` is a finite covering of degree `[U : U′]`, and that if `U′` is normal in `U`, the
  canonical `U/U′` action is free and transitive on each fibre, so this is a principal `U/U′`
  covering. For connected reductive `G` both conditions hold when `K∞` contains `A_G(ℝ)^0` and is
  compact modulo it (*compact-kernel-split-centre*, *log-height-split-centre-iso*). The second
  condition gives `G(𝔸) = G(𝔸)^1K∞`, and as `H_G` vanishes on `U`, `K∞U ∩ G(𝔸)^1 = (K∞ ∩ ker H_G)U`; so `G(𝔸)/K∞U` is `G(𝔸)^1/(K∞ ∩ ker H_G)U`, a quotient by a compact subgroup, on
  which the discrete group `G(F)` acts properly discontinuously. The first condition alone gives
  finite rational stabilizers (*rational-stabilizer-finite*), which neatness makes trivial, but
  not properness. Equality of `U/U′` with the full deck-transformation group additionally
  requires the usual connectedness hypotheses (in particular connected total space). The degree,
  freeness and fibre transitivity are this roadmap's deduction from the stabilizer and neatness
  inputs above; [Milne], §5, p. 58, supplies the inverse system of level quotients and its right
  action. *Needs:* AA.4.4; AA.4.3; AA.2.1; Mathlib
  `isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul`; Tau Ceti
  `IsQuotientCoveringMap.isCoveringMap_of_comp`; Mathlib `ProperlyDiscontinuousSMul`.
  *Lean:* `LevelMaps.isCoveringMap_levelMap`.

  **Checks.**
  - For `GL_1/ℚ`, put `U(N) = ker(ℤ̂^× → (ℤ/N)^×) = ℤ̂^× ∩ (1 + Nℤ̂)` for `N ≥ 1`.
    With `K∞ = ℝ_{>0} = A_G(ℝ)^0`, `U = U(3)` and `U′ = U(9)`, the decomposition
    `𝔸^× = ℚ^× × ℝ_{>0} × ℤ̂^×` makes `X_U` and `X_{U′}` the discrete sets `(ℤ/3)^×` and
    `(ℤ/9)^×` of cardinalities two and six, and every fibre has `[U : U′] = 3` points.
    The affine set `1 + 3ℤ̂` itself contains an element with zero 2-adic component
    (take `z₂ = −1/3` and `z_p = 0` for `p ≠ 2` in `1 + 3z`), so it is not a subgroup of ideles.
  - For `SL_2/ℚ`, `a_G = 0` and the two conditions say that `K∞` is compact. With `K∞ = SO(2)` and
    `U(N) = ker(SL_2(ℤ̂) → SL_2(ℤ/N))`, the map `X_{U(9)} → X_{U(3)}` is `Γ(9)\ℍ → Γ(3)\ℍ`, of
    degree `27 = |ker(SL_2(ℤ/9) → SL_2(ℤ/3))|`.
  - The first condition alone does not suffice. Over `F = ℚ(√2)` let `G = G_m`,
    `η = 17 + 12√2 = (1 + √2)^4`, `L = log η`, `U` and `U′` the kernels of reduction of
    `𝒪̂_F^×` modulo `4` and `8` (`U` is neat: its rational points are the powers of `η`), and
    `K∞ = exp Λ` for the lattice `Λ = ℤ(L, 0) + ℤ(√2L, L)` in `ℝ² = log (F ⊗ ℝ)^×_{>0}`. Then `K∞`
    is closed, `H_G(K∞) = L(ℤ + (1 + √2)ℤ)` and `K∞ ∩ ker H_G = 1`, but `H_G(K∞) ≠ ℝ`. As
    `η ∈ U ∖ U′`, the classes of `1` and `(η_∞, 1)` in `X_{U′}` are distinct (a rational element
    relating them is a unit `γ ∈ U′` with `γ_∞⁻¹η_∞ ∈ K∞ ∩ ker H_G`, so `γ = η`) and have the same
    image in `X_U`. As `η² ∈ U′`, `t ↦ [(exp t, 1)]` on `ℝ²/Λ` is invariant under translation by
    `2(L, −L)`; modulo `Λ`, `(L, −L) ≡ √2(L, 0)` lies on the circle `ℝ(L, 0)/ℤ(L, 0)`, on which
    this translation is an irrational rotation. So the two classes are topologically
    indistinguishable and `X_{U′} → X_U` is not a covering map.
- **Fibre mass for full stabilizers.** For `F` a number field, `G` connected reductive over
  `F`, `K∞ ⊂ G(F_∞)` closed, `U′ ⊂ U ⊂ G(𝔸_{F,f})` compact open, and `x = [g] ∈ X_U` with
  `A_x = G(F) ∩ gK∞Ug⁻¹` finite (for example by *rational-stabilizer-finite*), prove for the
  full stabilizers `A_y = G(F) ∩ hK∞U′h⁻¹` at the points `y = [h]` above `x` that
  `∑_{y↦x} 1/|A_y| = [U : U′]/|A_x|`. This is this roadmap's deduction by orbit–stabilizer, for
  the action of `K∞U` on `G(F)\G(𝔸)` by inverse right translation, whose stabilizer at `G(F)g`
  is `g⁻¹A_x g`. The fibre over `x` is the orbit set of `A_x`, acting through conjugation by `g`
  on the `[U : U′]` cosets `U/U′`, the coset `uU′` giving the point `[gu]` (Tau Ceti
  `TauCeti.stabilizerOrbitRelQuotientEquivOrbitRelMapFiber`,
  `GroupTheory/DoubleCoset/Fiber.lean`, lines 92–107). The number of cosets giving `[gu]`, times
  `|A_{[gu]}|`, is `|A_x|` (Tau Ceti
  `TauCeti.card_fiber_orbitOfCosetTranslate_mul_card_stabilizer_inv_smul`,
  `GroupTheory/DoubleCoset/Orbits.lean`, line 351). So `1/|A_y|` is the number of cosets giving
  `y` divided by `|A_x|`, and these numbers add up to `[U : U′]` over the fibre. *Needs:*
  AA.4.4; the two Tau Ceti declarations above.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `GL_1/ℚ`, `K∞ = ℝ_{>0}`, `U = U(3)` and `U′ = U(9)`, every rational stabilizer is
    `ℚ^× ∩ ℝ_{>0}U(3) = {1}`, and the three points of each fibre give `3 = [U : U′]/1`.
  - For `SL_2/ℚ`, `K∞ = SO(2)`, `U = SL_2(ℤ̂)`, `U′` the kernel of reduction modulo `2` and
    `x` the class of `i`, `A_x = ⟨(0 −1; 1 0)⟩` has order `4` and acts on the six cosets
    `SL_2(𝔽₂)` through its image of order `2`, freely. The fibre has three points with
    stabilizers `{±1}`, and `3 · 1/2 = 6/4`; counting points instead of weighting them gives
    `3 ≠ 6/4`.
- **Fibre mass of a level map with stabilizers.** For a connected reductive group `G` over `F`,
  `U′ ⊂ U` compact open, and `K∞ ⊂ G(F_∞)` closed, containing `A_G(ℝ)^0` and compact modulo it (so
  that `A_x`, `Z(F) ∩ K∞U` and `Z(F) ∩ K∞U′` are finite by *rational-stabilizer-finite*), without
  neatness, prove for `x ∈ X_U` with finite stabilizer group
  `Γ_x = (G(F) ∩ g K_∞U g⁻¹)/(Z(F) ∩ K_∞U)` that the fibre of `X_{U′} → X_U` over `x` satisfies

  `∑_{y ↦ x} 1/|Γ_y| = [U : U′] / (|Γ_x| · [Z(F) ∩ K_∞U : Z(F) ∩ K_∞U′])`

  ([LT], §3.2, pp. 11–16 (level-counting context; the displayed mass formula is derived from
  finite-group orbit–stabilizer)). *Needs:* AA.4.4.
  *Lean:* none; specified in the README only.
- **Quotient groupoids at non-neat level.** For a connected reductive group `G` over `F`,
  compact open `U` and closed `K∞`, define the action groupoid `𝒳_U`
  of `G(F)` on `G(𝔸)/K∞U`. Prove that the automorphism group of the
  object `x` is `G(F) ∩ x K∞U x⁻¹` (identified through Mathlib's
  `CategoryTheory.ActionCategory.stabilizerIsoEnd`, the automorphism attached to `γ` being the
  morphism `γ`), that the isomorphism classes are
  `≃ LevelQuotient U K∞`, the class of the object `[g]` going to `[g]`,
  and that every automorphism group is
  finite if `U` is compact open and `K∞` contains `A_G(ℝ)^0` and is compact modulo it; at neat
  `U` they are trivial. No finiteness assertion is made for general closed `K∞`: the
  automorphism groups need not be finite (real quadratic unit stabilizers when `K∞` is the full
  archimedean centre). The stabilizer description and finiteness are this roadmap's deduction
  from *rational-stabilizer-finite*; [Milne], §5, p. 58, gives the neat small-level case.
  *Needs:* AA.4.4; Mathlib
  `CategoryTheory.ActionCategory`; AA.1.3.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `SL_2/ℚ`, `K∞ = SO(2)`, `U = SL_2(ℤ̂)`, the automorphism group of the object over `i` is
    `⟨(0 −1; 1 0)⟩` of order `4` (for `K∞ = 1` it would be trivial).
  - The groupoid is not determined by `X_U`: `Y(1)` and the coarse space of the groupoid agree,
    but the groupoid remembers the stabilizers of orders `4` and `6`.
  - The automorphism attached to `γ` has underlying group element `γ`;
    postcomposing the canonical identification with conjugation by a stabilizer element `h`
    sends `γ` to `hγh⁻¹` and moves it exactly when `h` and `γ` do not commute.
    For every noncentral `γ`, some stabilizer element `h` moves it.
  - For `GL₂/ℚ`, `U = GL₂(ℤ̂)` and `K∞ = ℝ_{>0}O(2)`, the object represented by `1` has
    stabilizer `O₂(ℤ)`, the dihedral group of order eight. With `h = diag(1,−1)` and
    `r = [[0,−1],[1,0]]`, conjugation by `h` fixes the noncentral element `h` and sends
    `r` to `r⁻¹ ≠ r`.
  - For `GL₂/ℚ`, `U = GL₂(ℤ̂)` and `K∞ = ℝ_{>0}SO(2)`, the objects over `i` and
    `ρ = −1/2 + (√3/2)i` have automorphism groups of orders `4` and `6`.
    The latter uses the conjugate of `K∞` by `[[√3/2,−1/2],[0,1]]`.
    With `K∞ = ℝ_{>0}O(2)` the orders are instead `8` and `12`.
    The central element `−1` is retained; the effective `PSL₂` stabilizers in the
    `SO(2)` case have orders `2` and `3`. At neat level the full automorphism group is trivial.

### 4.5 Hecke correspondences, volumes and abelianization

- **Degree of a Hecke correspondence.** For compact open `U` and `g ∈ G(𝔸_f)`, `UgU` is the
  disjoint union of the `[U : U ∩ gUg⁻¹]` cosets `u g U`, `u` running over representatives of
  `U/(U ∩ gUg⁻¹)` (left cosets in the convention of Tau Ceti `HeckeCoset.degree`): this is Tau
  Ceti `DoubleCoset.doubleCoset_eq_iUnion_leftCosets` with the distinctness
  `DoubleCoset.mk_out_mul_injective`, and the count is `HeckeCoset.degree_eq_relIndex`. Prove that
  in the compact-modulo-`A_G` neat scope, `p₁ : X_{U∩gUg⁻¹} → X_U` is a covering of exactly that
  degree, and that the rational central kernel is trivial. This is this roadmap's deduction from
  *Covering maps between neat levels* (AA.4.4) at `U′ = U ∩ gUg⁻¹`, which is compact open because
  conjugation by `g` is a homeomorphism of `G(𝔸_f)`. *Needs:* Tau Ceti
  `DoubleCoset.doubleCoset_eq_iUnion_leftCosets`, `DoubleCoset.mk_out_mul_injective`,
  `HeckeCoset.degree_eq_relIndex`; AA.4.4.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `GL₂/ℚ`, `U = GL₂(ℤ̂)` and `g = diag(p, 1)` at `p` (and `1` elsewhere),
    `gUg⁻¹ ∩ U` is the subgroup of `GL₂(ℤ̂)` whose upper-right entry at `p` lies in `pℤ_p`, of
    index `p + 1`: `UgU` is `p + 1` cosets, one for each index-`p` sublattice of `ℤ_p²`.
  - For `g = 1`, or `g ∈ U`, the degree is `1`.
  - For `g` central (a scalar idele at `p`), `gUg⁻¹ = U` and the degree is `1`, although
    `UgU = gU ≠ U`.
- **Hecke correspondences.** For a connected reductive group `G` over `F`, `g ∈ G(𝔸_{F,f})` and
  compact open `U`, put `U_g = U ∩ gUg⁻¹` and define the Hecke correspondence
  `T_g` as the pair of maps `X_U ←p₁ X_{U_g} →p₂ X_U`. Prove that
  `p₁(mk x) = mk x` (the first map is the level map), that
  `p₂(mk x) = mk (x * g)`, that
  `T_g` depends only on `UgU`, and that at neat level, for `K∞` as in *Covering maps between neat
  levels*, `p₁` is a covering of degree `[U : U_g]`, the degree of the double coset `UgU`
  (`HeckeCoset.degree_eq_relIndex`). The second map is the right translation
  `T(g) : [x, a] ↦ [x, ag]` of [Milne], §5, p. 58, from level `U_g` to level `g⁻¹U_g g ⊆ U`,
  followed by the level map to `U`; the covering clause is *Degree of a Hecke correspondence*.
  These correspondences realize on `X_U` the action of the Hecke algebra of [Arthur], §2, p. 13.
  *Needs:* AA.4.4; AA.4.5.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `g = 1` both maps are the identity.
  - `T_g` and `T_{g⁻¹}` are transposes, not equal in general. For `GL₂/ℚ` with
    `U = GL₂(ℤ_p) × U^p` and `g` equal to `diag(p,1)` at `p` and `1` elsewhere,
    `T_{g⁻¹}` is `T_g` composed with translation by the central idele `p⁻¹` at `p`.
  - With `U = GL_2(ℤ̂)` and `K∞ = SO(2)` this translation rescales the archimedean component
    (`|det x_∞|` is multiplied by `p²`), so `T_{g⁻¹} ≠ T_g`; if `K∞ ⊇ ℝ_{>0}` the translation is
    trivial on `X_U` and the two coincide.
  - At `U = K₀(p)`, let `I=U_p` be upper triangular modulo `p`. The reductions of
    `I diag(p,1) I` have zero first column and nonzero lower-right entry; those of
    `I diag(1,p) I` have zero bottom row and nonzero upper-left entry. The double cosets
    are disjoint, so `I diag(p,1) I ≠ I diag(1,p) I`.
- **Cartesian squares of level maps.** For a connected reductive group `G` over `F`,
  `U′, L ⊂ U` compact open with `U` neat, `K∞` containing `A_G(ℝ)^0` and compact modulo it, and
  `U′L = U`, prove that the square `X_{U′∩L} → X_L`, `X_{U′∩L} → X_{U′}`, `X_{U′} → X_U`,
  `X_L → X_U` is Cartesian. For `L = U_g` this identifies this one leg of a Hecke pullback only
  when the product condition holds; `U′` normal does not imply that condition, and `U′ ∩ U_g` is
  generally different from `U′ ∩ gU′g⁻¹`. The Cartesian property is this roadmap's deduction from
  the covering degrees and neat-level freeness above; [Milne], §5, p. 58, supplies the inverse
  system of level maps. *Needs:* AA.4.4; AA.4.5; Tau Ceti
  `HeckeCoset.degree_eq_relIndex`.
  *Lean:* none; specified in the README only.
- **Volume of a level quotient.** For a connected reductive group `G` over `F` and compact open
  `U`, with a Haar measure `dg_f` on `G(𝔸_f)`, `dg_∞` on `G(F_∞)` and the product measure on
  `G(𝔸)` (AA.0.3), prove

  `vol(G(F)\G(𝔸)^1) = vol(U) ∑_i vol(Γ_i\G(F_∞)/A_G(ℝ)^0)`

  for representatives `x_i` of `G(F)\G(𝔸_f)/U`, where `Γ_i = G(F) ∩ x_iUx_i⁻¹`, the measure on
  `G(𝔸)^1` is transported from `G(𝔸)/A_G(ℝ)^0` (AA.2.1) and `G(F_∞)/A_G(ℝ)^0` carries the quotient
  measure. (`G(𝔸)^1` is not `G(F_∞)^1 × G(𝔸_f)`: finite ideles have nontrivial norms.) ([Arthur],
  (2.1), p. 13). *Needs:* AA.3.4; AA.2.3; AA.2.1; AA.2.2; AA.0.3.
  *Lean:* none; specified in the README only.
- **Volumes under finite-index level change.** For a connected reductive group `G` over `F` and
  compact open `U′ ⊂ U`, prove
  `∑_j vol(Γ′_j\G(F_∞)/A_G(ℝ)^0) = [U : U′] ∑_i vol(Γ_i\G(F_∞)/A_G(ℝ)^0)`. This is this
  roadmap's deduction from *Volume of a level quotient* at both levels and
  `vol(U) = [U : U′] vol(U′)`; the class-count inequality on [LT], §3.2.3, p. 16, is its counting
  analogue.
  *Needs:* AA.4.5; Mathlib `MeasureTheory.Subgroup.index_mul_measure`.
  *Lean:* none; specified in the README only.
- **Integral lifting for reductive abelianization.** (*abelianization-integral-lifts*) For
  connected reductive `G/F` with simply connected derived group and `ν : G → D = G/G^der`, prove
  that there is a finite set `B` such that smooth reductive models over `𝒪_{F,B}` extend `ν` and
  `ν : G(𝒪_v) → D(𝒪_v)` is surjective for every finite `v ∉ B` ([Milne], Lemma 5.21(b), p. 61).
  The lift follows from Lang’s theorem on the connected smooth special fibre and
  Hensel lifting along the smooth fibre of `ν`. *Needs:* AA.1.1; ReductiveGroupsPartII, RG2.3
  (Lang and smooth lifting).
  *Lean:* none; specified in the README only.
- **Surjectivity of finite adelic abelianization.** For `F` a number field, `G` connected
  reductive over `F` with `G^der` simply connected, `D = G/G^der` and `ν : G → D` the quotient
  morphism with its restricted-product map on finite adelic points, prove under
  *abelianization-integral-lifts* and local simply connected `H¹` vanishing that
  `ν : G(𝔸_f) → D(𝔸_f)` is surjective with kernel `G^der(𝔸_f)`; it is the actual
  restricted-product homomorphism induced by `ν` ([Milne], Lemma 5.21, p. 61). *Needs:* AA.4.5;
  AA.4.1; AA.1.3.
  *Lean:* none; specified in the README only.
- **Class sets of groups with simply connected derived group.** Let `G` be connected reductive
  over `F` with `G^der` simply connected and `G^der(F_∞)` noncompact on each `F`-simple factor,
  and `ν : G → D = G/G^der`. For compact open `U ⊂ G(𝔸_{F,f})`, prove that `ν` induces a bijection
  `G(F)\G(𝔸_{F,f})/U ≃ ν(G(F))\D(𝔸_{F,f})/ν(U)`. This is this roadmap's deduction from strong
  approximation for `G^der` away from the infinite places (AA.4.2) and *Surjectivity of finite
  adelic abelianization*, generalizing [LT], §3.2.2, (21), p. 14, which treats the group
  `GL_d(D) × ∏_i Res_{K_i/ℚ} GL_{n_i}` over `ℚ` at one level. *Needs:* AA.4.2;
  AA.4.1; AA.1.3; AA.1.5; AA.4.5.
  *Lean:* none; specified in the README only.

### 4.5a Class-set integration on groups compact at infinity

- **Class-set integration and the mass.** (*class-set-integration*) Let `G` be a connected
  reductive group over `F` such that `G(F_∞)/A_G(ℝ)^0` is compact, `U ⊂ G(𝔸_{F,f})` compact open,
  `x_1, …, x_h` representatives of `G(F)\G(𝔸_{F,f})/U` (*class-number-finite*) and
  `Γ_i = G(F) ∩ x_iUx_i^{−1}`, finite by *rational-stabilizer-finite* (AA.4.4) with
  `K∞ = G(F_∞)`. Take the Haar measures `dg_f`, `dg_∞`, the product measure on `G(𝔸)`, the measure
  on `G(𝔸)^1` and the quotient measure on `G(F_∞)/A_G(ℝ)^0` of *Volume of a level quotient*, and
  view a function on `G(F)\G(𝔸)^1` as a function on `G(F)\G(𝔸)/A_G(ℝ)^0`
  (*quotient-norm-one-comparison*). Prove that for every integrable function `f` on
  `G(F)\G(𝔸)^1` that is right invariant under `U`,

  `∫_{G(F)\G(𝔸)^1} f = vol(U) Σ_i |Γ_i|^{−1} ∫_{G(F_∞)/A_G(ℝ)^0} f(g_∞x_i) dg_∞`,

  and, if `f` is moreover right invariant under `G(F_∞)`,
  `∫_{G(F)\G(𝔸)^1} f = vol(U)·vol(G(F_∞)/A_G(ℝ)^0)·Σ_i |Γ_i|^{−1} f(x_i)`. Define the mass
  `mass(U) = Σ_i |Γ_i|^{−1}`. Prove that it does not depend on the representatives, that
  `vol(G(F)\G(𝔸)^1) = vol(U)·vol(G(F_∞)/A_G(ℝ)^0)·mass(U)`, and that
  `mass(U′) = [U : U′]·mass(U)` for compact open `U′ ⊂ U` (the finite groups `Γ_i` are those of
  [Gross], who treats the groups whose arithmetic subgroups are finite; his Proposition 1.4 makes
  `G(F)` discrete in `G(𝔸_{F,f})` when `G(F_∞)` is compact, as [Loeffler], Proposition 3.1.2 and
  Remark 3.1.6, p. 15, cites both; the integration formula is this roadmap's
  deduction from *Component decomposition of a level quotient* (AA.3.4), which [Arthur], (2.1),
  p. 13, states for spaces of square-integrable functions under a noncompactness hypothesis).

  *Route.* `G(F)\G(𝔸)/A_G(ℝ)^0` is the disjoint union over `i` of the open images of
  `G(F_∞)x_iU` (*Component decomposition of a level quotient*, AA.3.4), and the stabilizer of
  `G(F_∞)x_iU` in `G(F)` is `Γ_i`; `Γ_i` acts freely on `(G(F_∞)/A_G(ℝ)^0) × x_iU`
  through its finite component. Unfolding (AnalyticNumberTheoryPartII §5.3k) writes the integral
  over the piece of `x_i` as `|Γ_i|^{−1}` times the integral over `(G(F_∞)/A_G(ℝ)^0) × x_iU`, and
  right `U`-invariance leaves `vol(U)` times the integral over `G(F_∞)/A_G(ℝ)^0`. The volume is
  the case `f = 1`, which is *Volume of a level quotient*. The mass does not depend on the
  representatives because `Γ_{γx_iu} = γΓ_iγ^{−1}` (AA.3.4, *Arithmetic subgroups attached to a
  level*). The index statement is the sum over the classes `x` of *Fibre mass for full
  stabilizers* (AA.4.4) with `K∞ = G(F_∞)`.
  *Needs:* AA.4.5 (*Volume of a level quotient*); AA.4.4 (*compact-kernel-split-centre*,
  *rational-stabilizer-finite*, *Fibre mass for full stabilizers*); AA.3.4 (*class-number-finite*,
  *Arithmetic subgroups attached to a level*, *Component decomposition of a level quotient*);
  AA.2.1 (*quotient-norm-one-comparison*); AA.2.2; AA.0.3; AnalyticNumberTheoryPartII §5.3k.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `GL₁/ℚ`, `A_G(ℝ)^0 = ℝ_{>0}`, `G(ℝ)/A_G(ℝ)^0 = {±1}` and `U = ℤ̂^×`: one class, `Γ = {±1}`,
    `mass(U) = 1/2`, and `vol(ℚ^×\𝔸_ℚ^1) = vol(ℤ̂^×)·vol(ℝ^×/ℝ_{>0})/2`; integrating over
    `ℚ^×\𝔸^×` instead would give an infinite volume. Dropping the weight `|Γ|^{−1}` would double
    the integral of every `U`-invariant function.
  - For `G` the norm-one torus of an imaginary quadratic field `k` over `ℚ` (compact at infinity,
    no rational character) and `U = G(ℤ̂)`: `G` is commutative, so every stabilizer is
    `G(ℚ) ∩ U = μ(k)`, and `mass(U) = |G(ℚ)\G(𝔸_f)/U|/|μ(k)|`.
  - `U′ ⊂ U` of index `2`, one class for `U` with `Γ = {±1}` acting nontrivially on `U/U′`: there
    is one class for `U′`, with trivial stabilizer, and `mass(U′) = 1 = 2·(1/2)`.

### 4.6 Compact abelian quotients and quaternion norms

- **Reduced norms of a quaternion algebra over a number field.** (*quaternion-norm-images*)
  For a quaternion algebra `D` over a number field `F`, take the reduced norm `Nrd_A` of the
  supplier table on a presentation `D ≃ ℍ[F,a,b]`; it is multiplicative on units and
  independent of the presentation by the pinned `normForm_mul` and `normForm_eq_of_algEquiv`.
  Prove that it is natural for `D ⊗[F] A` under commutative coefficient-algebra maps and equal
  to the determinant under every splitting `D ⊗[F] A ≃ M₂(A)`. Prove that `Nrd(D_v^×) = F_v^×`
  at every finite place and every complex place; at a real place the image is `ℝ^×` when split
  and `ℝ_{>0}` when ramified.
  Prove the global image formula
  `Nrd(D^×) = {a ∈ F^× | τ(a) > 0 at every real place τ ramified in D}`
  (Hasse–Schilling–Maass). For quaternion algebras the local–global step is the
  representation theorem for their quadratic norm forms
  ([Platonov–Rapinchuk–Rapinchuk], Theorem 1.34, pp. 43–44, with the split matrix case;
  [Khayutin], §2.3, arXiv v3 pp. 15–16, for `ℚ`).
  *Needs:* Tau Ceti `QuaternionAlgebra.normForm`, `QuaternionAlgebra.normForm_mul`,
  `QuaternionAlgebra.normForm_eq_of_algEquiv`, `TauCeti.QuaternionAlgebra.baseChange`;
  GlobalQuadraticForms, layer 5; AA.4.1.
  *Lean:* `QuaternionNorms.nrd_image` (the global norm-image formula over every number field,
  on Mathlib’s `QuaternionAlgebra` carrier).

  **Checks.**
  - In the split algebra, `Nrd(diag(a,1)) = a`, including negative real `a`.
  - For Hamilton's algebra over `ℚ`, every nonzero rational norm is positive.
  - In a real quadratic field with a quaternion algebra ramified at exactly one real
    place and one finite place, positivity is required only at that real place, not both.
  - On a split quaternion algebra left multiplication has determinant `Nrd(x)²`;
    it cannot replace the unit norm in its kernel or in the image formula.
- **Compact idele classes modulo squares.** (*idele-class-square-compact*) For a number field
  `F`, `C_F = F^×\𝔸_F^×` the idele class group with the quotient topology and `C_F²` its subgroup
  of squares, using the idele norm and the compactness of `C_F^1` from GlobalNumberFields
  layer 6, prove that `C_F/C_F²` is compact Hausdorff: the norm decomposition
  `C_F ≃ ℝ_{>0} × C_F¹` identifies it with the quotient of compact `C_F¹` by its square image
  ([Khayutin], proof of Proposition 3.6, arXiv v3 p. 25 (compactness of `ℚ^×\𝔸^×/𝔸^{×2}`);
  Definition 3.1, p. 22, for `G_res`). *Needs:* GlobalNumberFields, layer 6.
  *Lean:* `compactSpace_ideleClassGroup_quotient_squares`.

  **Checks.**
  - The class of `x²` is the identity for every actual idele class `x`.
  - The positive infinite scalar `2` also dies: its positive square root is an idele.
    Thus the noncompact norm direction disappears.
  - Over `ℚ`, the idele with component `−1` at `3` and `1` everywhere else survives:
    `−1` is not a square in `ℚ₃`, and a principal factor
    with even finite valuations and positive real component is a rational square.

- **Pushforward of a homogeneous measure to a compact abelian quotient.** Let `G` be a second
  countable locally compact Hausdorff group, `C` a compact
  Hausdorff, second countable abelian group with its Borel sigma algebra, so that Mathlib's Haar
  uniqueness `isMulLeftInvariant_eq_smul` applies, `π : G → C` a
  continuous surjective homomorphism, `T ≤ G` a closed subgroup with `Λ ≤ T` discrete, `Λ\T`
  compact (for example, `T(F)\T(𝔸_F)` for an `F`-anisotropic torus `T`) and `π(Λ) = 1`, and
  `g ∈ G`. Let `ν` be the `T`-invariant probability measure on `Λ\T` and `μ` its image under the
  continuous injection `Λt ↦ Λtg` of `Λ\T` onto the orbit `Λ\Tg ⊆ Λ\G`; `μ` is invariant under
  right translation by `g⁻¹Tg`, hence under `T` when `g` normalizes `T`, but not in general.
  Prove that the image `π_*μ`
  under the map `Λ\G → C` induced by `π` is the Haar probability measure of the coset `π(T)·π(g)`
  of the closed subgroup `π(T)` ([Khayutin], Definition 3.1, arXiv v3 p. 22; Annals p. 169).
  *Needs:* AA.2.3 (*finite-covolume-unimodular*: compactness of `Λ\T` makes `T` unimodular);
  AA.2.2 (*quotient-measure*, which then gives the invariant probability measure `ν` on the
  compact quotient `Λ\T`); Mathlib `Subgroup.isClosed_of_discreteTopology` (`Λ` is closed in
  the Hausdorff group `T`, as *quotient-measure* requires),
  `MeasureTheory.Measure.isMulLeftInvariant_eq_smul`.
  *Lean:* none; specified in the README only.
  **Checks.**
  - For `G_m/ℚ`, the quotient by the algebraic centre is trivial, but
    `ℚ^×\𝔸_ℚ^×` is noncompact: the idele norm descends by the product formula to a
    continuous surjection onto `ℝ_{>0}`. An idele with real component `t > 0` and all
    finite components `1` has norm `t`. Anisotropy modulo the centre therefore does
    not imply compactness of the unreduced quotient.
  - The source quotient carries its Borel sigma algebra. On a two-point discrete space,
    the identity from the trivial sigma algebra to the full sigma algebra is not measurable;
    an arbitrary measurable-space instance does not suffice.
  - For `G = C₄`, `π = id`, `T = Λ = {1}` and translating by `1 ∈ ℤ/4`, the pushforward
    is a point mass.
  - With `T = C₄` and `Λ = {1}`, its singleton masses are `1/4`.
  - With `T = {0,2}` and `Λ = {1}` in multiplicative notation, translation by `1 ∈ ℤ/4`
    gives mass `1/2` at each of `1,3` and zero off that coset.
    All three tests use the orbit quotient, its Borel sigma algebra and its normalized counting
    measure. The two-point sigma-algebra non-example above explains the Borel hypothesis.
  - The invariance group is `g⁻¹Tg`, not `T`: in `G = S₃` with `Λ = 1`, `T = {1, (12)}`,
    `g = (13)` and `π` the sign onto `C = {±1}`, right translation by `g⁻¹Tg = {1, (23)}` fixes
    the orbit `Tg`, while `(12)` carries it to the disjoint set `Tg(12)` because `g` does not
    commute with `(12)`; so `μ` is not `T`-invariant. Still `π_*μ` gives mass `1/2` to each of
    `±1`, the Haar probability of the coset `π(T)π(g) = {±1}`.
  - Hausdorffness is necessary for the closed-image assertion: take discrete `G = C₂`,
    indiscrete `C = C₂`, the identity homomorphism `π`, and `T = Λ = {1}`, `g = 1`.
    The singleton orbit is compact and carries its probability measure, but `π(T) = {1}`
    is not closed in `C`.

### 4.7 Fourier limits on compact abelian groups

- **Fourier convergence of quadratic-character kernels.** Let `C` be a compact Hausdorff
  abelian group with a second countable topology and its Borel sigma algebra,
  `χ_i : C → {±1}` pairwise distinct nontrivial continuous characters, and `m_i`
  the Haar probability of the closed subgroup `ker χ_i`, viewed on `C`. Prove that for each fixed
  character `ψ` of `C`, `m_i` integrates `ψ` to zero unless
  `ψ = 1` or `ψ = χ_i`, and prove weak convergence of the
  `m_i` to Haar probability on `C` ([Khayutin],
  Proposition 3.6, arXiv v3 p. 24, and its proof with Remark 3.7, p. 25). *Needs:*
  RepresentationTheory/CompactGroups, layer 0 (Haar probability on a compact group and its
  invariance) and layer 5 (density of the span of characters).
  *Lean:* `CompactFourier.tendsto_quadraticKernel_haar` (weak convergence).

  **Checks.**
  - On `∏_n {±1}`, the coordinate characters are distinct and their kernel Haar probabilities converge to product Haar.
  - The trivial character and the defining quadratic character both have coefficient `1` on its kernel.
  - Repeating a fixed nontrivial character leaves its coefficient equal to `1`, so distinctness cannot be omitted.
- **Limits of measures invariant under character kernels.** Let `C` be a second countable
  compact Hausdorff abelian group and `(χ_i)` a sequence of pairwise distinct continuous
  characters `C → {±1}`. Prove that any weak-* limit
  of probability measures invariant under `ker χ_i` is `C`-invariant ([Khayutin],
  Proof of Proposition 3.6, arXiv v3 p. 25; Annals pp. 172–173). *Needs:* AA.4.7;
  RepresentationTheory/CompactGroups, layer 5.
  *Lean:* `CompactFourier.isMulLeftInvariant_of_tendsto`.

  **Checks.**
  - Kernel Haar probabilities give the Haar limit of the preceding target.
  - Translates of these kernel Haar probabilities have the same limit, even if the translating points vary.
  - Repeating one character allows its kernel Haar probability as a limit, which is not invariant under the full group.

### Examples

`μ_2` over `ℚ` fails weak approximation at `{∞, 2}` and `G_m` over `ℚ` fails strong approximation
at `{∞}`, while `G_a` has both. `diag(2, 1/2)` is neat and the order-`3` element of `SL_2(ℤ)` is
not; `K(3)` is a neat `GL₂` level and `GL_2(ℤ̂)` is not. The `SL_2/ℚ` level quotient with `K∞ = 1` is
`SL_2(ℤ)\SL_2(ℝ)`; with `K∞ = SO(2)`, the groupoid over `i` has automorphism group of order `4`. For
`GL₂/ℚ`, `U = GL_2(ℤ̂)` and `g` equal to `diag(p, 1)` at `p` and `1` elsewhere, the correspondences
`T_g` and `T_{g⁻¹}` differ at `K∞ = SO(2)` and agree once `K∞ ⊇ ℝ_{>0}`; at the Iwahori level
`K₀(p)` the double cosets of `diag(p, 1)` and `diag(1, p)` at `p` are already distinct. The
positive scalar direction disappears in idele classes modulo squares, while a nonsquare unit at
`3` survives over `ℚ`.

### Dependencies

Layers AA.1–AA.3; Mathlib's double cosets, action categories, properly discontinuous actions and
covering maps; Tau Ceti's Hecke degrees, covering-map composition and quaternion norm form;
ReductiveGroups, layers 1, 6 and 7; ReductiveGroupsPartII, RG2.3 and RG2.4; GlobalNumberFields,
layers 1 and 6; Chebotarev, layer 10; GlobalQuadraticForms, layer 5; ClassFieldTheory, layers 0,
5, 10, 11 and 13;
LocalFieldsRamification, layer 0; RepresentationTheory/CompactGroups, layers 0 and 5; the
`p`-adic closed-subgroup development in AA.4.2; Mathlib's group cohomology (AA.4.1a);
AnalyticNumberTheoryPartII §5.3k (AA.4.5a).

## Layer 5: worked examples

Work out the quotient topology, connected components, cohomology and level changes in concrete
groups. These examples test the centre, determinant, measure and stabilizer conventions of the
preceding layers; each item is a target with its own locator.

### 5.1 `GL₁` and logarithmic tori

- **The `GL_1` quotient is the idele class group.** For `G = G_m` over a number field `F`, prove
  `G(F)\G(𝔸_F) ≃ₜ* IdeleClassGroup F`; that `G(𝔸_F)^1` is the group `𝔸_F^1` of norm-one ideles;
  that `A_G(ℝ)^0 = ℝ_{>0}` embedded diagonally at the archimedean places; that
  `𝔸_F^× = 𝔸_F^1 × ℝ_{>0}`; and that `F^×\𝔸_F^1` is compact while `F^×\𝔸_F^×` is not ([Arthur],
  §3, p. 16; [Borel], §5.8, p. 22). *Needs:* AA.1.4; Mathlib `NumberField.IdeleClassGroup`;
  AA.2.1; AA.3.4; GlobalNumberFields, layer 6; Tau Ceti
  `TauCeti.MultiplicativeGroup.pointsMulEquiv_mapValue`.
  *Lean:* `AdelicExamples.GL1.archComponent`, `AdelicExamples.GL1.posRealsDiag`
  (the archimedean scalar subgroup used by the torus theorem).

  **Checks.** Write `a_∞(t)` for the idele with value `t ≠ 0` at every infinite place
  and value one at every finite place.

  - `a_∞(1) = 1`.
  - `a_∞(2) a_∞(3) = a_∞(6)`.
  - `a_∞(−1) ∉ A_{G_m}(ℝ)^0`.
- **Units at level `U_Q` form a lattice of rank `r₁ + r₂ − 1`.** For a compact open `U ⊂ Ô^×`,
  prove that `Γ_U = F^× ∩ U` is a finite-index subgroup of `𝒪_F^×`, and that its image under the
  logarithmic embedding is a lattice of rank `r₁ + r₂ − 1` in the trace-zero hyperplane of
  `ℝ^{r₁+r₂}` ([CG], §8.2, p. 78 (the rank; finite index is a direct deduction from compactness
  of `Ô^×`)). *Needs:* Mathlib `NumberField.Units.unitLattice_rank`,
  `NumberField.Units.rank`, `NumberField.Units.instZLattice_unitLattice`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - Over `ℚ` the level `ℤ̂^×` gives `{±1}`.
  - Over `ℚ` the principal level `{x ∈ ℤ̂^× : x ≡ 1 mod 3}` gives `⊥`, since `−1 ≢ 1 mod 3`.
  - At the full level `U = Ô^×`, `Γ_U = 𝒪_F^×`.
- **Canonical logarithmic torus at `GL₁` level.** For `F` a number field with `r₁` real and `r₂`
  complex places, `Q` a finite set of finite places, `p` a prime and `n ≥ 1` with
  `N(v) ≡ 1 mod p^n` for `v ∈ Q`, and `U_Q = K_∞ × ∏_v U_{Q,v}` with `K_∞` and `A_∞^0` as in
  *gl1-XQ-components*, prove that the identity component is the logarithmic quotient `W/Λ_Q`,
  where `W = ℝ^{r₁+r₂}/ℝ·(1, …, 1)`, `F_+^×` is the group of totally positive elements of `F^×`,
  `Γ_Q⁺ = F_+^× ∩ U_{Q,f}` is the group of totally positive congruence units and
  `Λ_Q = log(Γ_Q⁺)`; it is a compact real torus of dimension `r₁ + r₂ − 1`. The complex
  circle factors have already been divided out by `K_∞` ([CG], §8.2, pp. 78–79). The statement
  asserts a homeomorphism, without
  naming one. *Needs:* AA.5.1.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `F = ℚ(√2)` and `Q = ∅`, the unit `ε = 1 + √2` has norm `−1`, so `Γ_Q⁺ = ⟨ε²⟩` and
    `Λ_Q` is generated by the image of `(2 log ε, −2 log ε)`; the logarithmic image of all units
    `F^× ∩ U_{Q,f} = ⟨−1, ε⟩` contains it with index two, so dropping total positivity gives the
    wrong lattice.
  - For `F = ℚ(√3)` and `Q = ∅`, the fundamental unit `2 + √3` is totally positive, and `Λ_Q` is
    the full logarithmic unit lattice.
  - For `F = ℚ` or `F` imaginary quadratic, `r₁ + r₂ − 1 = 0` and the identity component is a
    point.
- **Geometry of the `GL_1` arithmetic quotients `X_Q`.** (*gl1-XQ-components*) For a finite set `Q`
  of finite places with `N(v) ≡ 1 mod p^n`, let `U_Q = K_∞ × ∏_v U_{Q,v}`, where
  `K_∞ ≅ (S¹)^{r₂}` is the identity component of the maximal compact subgroup of `(F ⊗ ℝ)^×`,
  `U_{Q,v} = 𝒪_v^×` for `v ∉ Q` and the index-`p^n` subgroup of `𝒪_v^×` for `v ∈ Q`, and
  `X_Q = F^×\𝔸_F^×/U_Q A_∞^0` with `A_∞^0 = A_{G_m}(ℝ)^0`. Prove that each connected component of
  `X_Q` is a compact torus `(S¹)^{r₁+r₂−1}`, and that
  `π_0(X_Q) = F^×\𝔸_F^×/U_Q (F ⊗ ℝ)^{×,0}`, an extension of the narrow class group of `F` by a
  quotient of `∏_{v∈Q} 𝒪_v^×/𝒪_v^{×p^n}` (not, in general, the maximal exponent-`p^n` quotient of
  the ray class group) (correcting the sentence of [CG], §8.2, p. 79, which holds only when the
  narrow class group has exponent dividing `p^n`). The identification
  of `π_0(X_Q)` sends the component of the class of an idele `x` to the
  class of `x`; a bijection permuting the components would satisfy every
  other clause. *Needs:* AA.5.1; AA.3.4; Mathlib `NumberField.Units.rank`,
  `NumberField.Units.unitLattice_rank`; GlobalNumberFields, layer 6.
  *Lean:* `AdelicExamples.GL1.nonempty_connectedComponent_homeomorph`, with
  `AdelicExamples.GL1.levelQ` and `AdelicExamples.GL1.XQ` (the torus homeomorphism).

  **Checks.**
  - An idele of `(F ⊗ ℝ)^{×,0}` lies in the identity component.
  - `levelQ F ∅ p n` does not depend on `p` and `n`.
  - For `F = ℚ`, `Q = {3}`, `p = 2` and `n = 1`, the idele with component `4` at `3` and `1` at
    every other place lies in `levelQ` (`4 = 2²` with `2 ∈ ℤ_3^×`); the idele with component `2`
    at `3` does not, since `2` is not a square mod `3`.
- **The invariant `l0` for `GL_1`.** Prove that every connected component of `X_Q` has dimension
  `r₁ + r₂ − 1 = NumberField.Units.rank F`, the value of Calegari–Geraghty's invariant `l0` for
  `G = GL_1/F`; in particular its cohomology vanishes above degree `r₁ + r₂ − 1` ([CG], §8.2,
  p. 77). *Needs:* AA.5.1; Mathlib `NumberField.Units.rank`; AlgebraicTopology, stage 6.
  *Lean:* none; specified in the README only.
- **Degree-zero cohomology of `X_Q`.** Prove that the `ℤ_p`-module of locally constant functions
  `X_Q → ℤ_p` is free on `π_0(X_Q)`: `H^0(X_Q, ℤ_p) ≅ ℤ_p[π_0(X_Q)]` ([CG], §8.2, p. 79), the
  isomorphism evaluating `f` at a point of each component. *Needs:* AA.5.1; AA.3.4.
  *Lean:* none; specified in the README only.
- **Hecke and diamond operators for `GL_1`.** Prove that for `v ∉ Q` the `GL₁` Hecke operator of
  the finite idele `π_v` is right translation, and that for `v ∈ Q` a unit `α` gives the diamond
  translation; each permutes `π₀(X_Q)` by its finite idele class. Under the natural
  exterior-power identification of torus cohomology, translation induces the identity within
  the torus factor and the indicated permutation of the component factors in every degree
  ([CG], §8.2, p. 79). *Needs:* AA.4.5; AA.5.1; AlgebraicTopology, stage 6.
  *Lean:* none; specified in the README only.

### 5.2 `GL₂` over `ℚ` and principal levels

- **Number-field congruence levels and membership.** (*number-field-congruence-levels*)
  For a number field `F`, put `Ô_F = ∏_{v finite} 𝒪_v ⊂ 𝔸_{F,f}`, and let `N ≠ 0`
  be an integral ideal of `𝒪_F`. Define `NÔ_F` as the image of `N ⊗[𝒪_F] Ô_F`.
  Prove `NÔ_F = ∏_v N𝒪_v` and the diagonal ring isomorphism
  `𝒪_F/N ≃ Ô_F/NÔ_F`, using ideal factorization and the Chinese remainder theorem.
  Thus the quotient is finite. Take `Ô_F` to be Tau Ceti's integral finite adeles
  `IsDedekindDomain.FiniteAdeleRing.integralAdeles (𝓞 F) F`, an open compact subring of
  `𝔸_{F,f}`. Define the principal level `K(N)` as the image in `GL₂(𝔸_{F,f})`, along
  `TauCeti.GeneralLinear.pointsContinuousMulEquiv` (an isomorphism of topological groups onto
  `GL₂(Ô_F)` with its units topology) and the inclusion `Ô_F ⊂ 𝔸_{F,f}`, of Tau Ceti's
  congruence subgroup `TauCeti.HopfAlgebra.congruenceSubgroup 𝒪_F
  (TauCeti.GeneralLinear.coordinateHopfAlgebra 𝒪_F 2) (NÔ_F)` of the `Ô_F`-points of `GL₂`, so
  that `K(N) = {g ∈ GL₂(Ô_F) : g − I₂ ∈ M₂(NÔ_F)}`; define `K₀(N)` and `K₁(N)` as the subgroups of
  `GL₂(Ô_F) ⊂ GL₂(𝔸_{F,f})` with `c ∈ NÔ_F`, respectively `c ∈ NÔ_F, d − 1 ∈ NÔ_F`.
  Express membership entrywise: integral entries, integral inverse entries, and the stated
  congruence conditions on all entries, on `c`, and on `c` and `d − 1` respectively, and prove
  equivalence with the subgroup membership predicates; for `K(N)` the congruence condition is
  Tau Ceti `TauCeti.GeneralLinear.mem_congruenceSubgroup_iff`. Ring maps
  `Ô_F → R` carrying `NÔ_F` into an ideal `J` carry these entry conditions to their
  counterparts modulo `J`; for `K(N)` this is
  `TauCeti.HopfAlgebra.congruenceSubgroup_le_comap_mapValue`. Prove compactness, openness, the
  inclusions `K(N) ≤ K₁(N) ≤ K₀(N)`, and the inclusion of each `M`-level in the
  corresponding `N`-level whenever `M ⊆ N`. For `K(N)`, openness in `GL₂(Ô_F)` is
  `TauCeti.HopfAlgebra.isOpen_congruenceSubgroup`, `NÔ_F` being open in `Ô_F` for `N ≠ 0`
  (it is `∏_v N𝒪_v`, with `N𝒪_v = 𝒪_v` for the cofinitely many `v ∤ N`), and `K(M) ≤ K(N)` for
  `M ⊆ N` is
  `TauCeti.HopfAlgebra.congruenceSubgroup_mono`; `K₀(N)`, `K₁(N)` and the completed-ideal
  comparison are this roadmap's. No generator of `N` is chosen.
  These levels extend the congruence-subgroup convention of [Milne], §4, p. 42, and
  the product-level topology of [Borel], §1.7, p. 8.
  *Needs:* GlobalNumberFields, layer 4, finite adeles; Mathlib ideal factorization and
  `Ideal.quotientInfRingEquivPiQuotient`; AA.1.2; AA.0.3's single-place factor splitting; Tau
  Ceti `TauCeti.PointTopology.isOpenEmbedding_mapValue_integer`,
  `TauCeti.PointTopology.isCompact_range_mapValue_integer` (integral points); Tau Ceti
  `IsDedekindDomain.FiniteAdeleRing.integralAdeles`,
  `TauCeti.GeneralLinear.pointsContinuousMulEquiv`, `TauCeti.HopfAlgebra.congruenceSubgroup`,
  `TauCeti.GeneralLinear.mem_congruenceSubgroup_iff`,
  `TauCeti.HopfAlgebra.congruenceSubgroup_le_comap_mapValue`,
  `TauCeti.HopfAlgebra.isOpen_congruenceSubgroup`, `TauCeti.HopfAlgebra.congruenceSubgroup_mono`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `N = 𝒪_F`, all three groups are `GL₂(Ô_F)`.
  - For `N` proper, `[[1,1],[0,1]]` lies in `K₁(N)` but not `K(N)`.
  - A nonprincipal nonzero ideal defines the same entrywise subgroups without any
    principal-ideal hypothesis; over `ℚ`, `N = (n)` gives the existing natural-number levels.
  - At the zero ideal the entry conditions still make sense, but the principal level is
    `{I₂}` and is not open; compact openness is asserted only for `N ≠ 0`.

- **Integral adelic congruence.** For `N : ℕ` and finite adeles `x,y`, define
  congruence of `x` and `y` modulo `N` by `x − y ∈ Nℤ̂`. For `N > 0` this is
  equivalent to `(x − y)/N ∈ ℤ̂` ([Milne], §4, definition of congruence subgroups,
  p. 42). The `N = 0` extension is an owned deduction from divisibility: `0ℤ̂ = {0}`.
  *Lean:* none; specified in the README only.
  **Checks.** Modulo zero it is equality; `1 ≡ 0 mod 1`; `1` is not
  congruent to `0` modulo `2`. The inverse-based expression at `N = 0`
  equals zero even for the pair `(1,0)`, so it cannot define congruence modulo zero.
- **Raw Möbius action and the Mathlib folded action.** For `g ∈ GL₂(ℝ)` and `z ∈ ℂ` with
  `Im z ≠ 0`, prove that the raw Möbius maps of `GL₂(ℝ)` induce an action on `ℍ± = ℂ ∖ ℝ`, that
  folding the lower half-plane by conjugation is equivariant for this action and Mathlib's
  `glAction` on `ℍ`, and that for positive determinant the raw and folded formulas coincide;
  `diag(1, −1)` sends `i` to `−i` in the raw action and fixes `i` in `glAction`.
  This is an owned matrix deduction from Mathlib `UpperHalfPlane.denom_ne_zero_of_im`,
  `UpperHalfPlane.moebius_im`, `UpperHalfPlane.coe_smul` and
  `UpperHalfPlane.coe_smul_of_det_pos`
  (`Analysis/Complex/UpperHalfPlane/MoebiusAction.lean`, lines 58–88 and 188–194).
  *Needs:* these four declarations; Mathlib `UpperHalfPlane.glAction`,
  `Matrix.GeneralLinearGroup.det`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For `diag(1, −1)`, the raw image of `i` is `−i` and its folded image is `i`.
  - For `[[1,1],[0,1]]`, the raw image of `i` is `1+i`, agreeing with the folded action.
  - For `[[2,0],[0,1]]`, the raw image of `−i` is `−2i`; folding it gives `2i`, the
    folded action on the folded input.
- **`GL_2(ℝ)` modulo `ℝ^× SO(2)`.** Prove that `GL_2(ℝ)/ℝ^× SO(2)` is homeomorphic to `ℍ^± = ℂ ∖ ℝ`
  through `g ↦ g·i`, equivariantly for the Möbius action, and that `GL_2(ℝ)^+` acts transitively
  on `ℍ` with stabilizer `ℝ^× SO(2)` at `i`. This is an owned matrix deduction from the
  raw action and Mathlib `UpperHalfPlane.denom_ne_zero_of_im` and `UpperHalfPlane.moebius_im`
  (`Analysis/Complex/UpperHalfPlane/MoebiusAction.lean`, lines 58–88): the stabilizer equation
  is `g·i = i` iff `g = [[a,b],[−b,a]]` with `a²+b² > 0`, giving `ℝ^× SO(2)`.
  The continuous section `x+iy ↦ [[y,x],[0,1]]` for `y ≠ 0` gives the orbit-quotient
  homeomorphism; `y > 0` gives positive-determinant transitivity. *Needs:* AA.5.2,
  raw Möbius action; the two cited Mathlib declarations.
  *Lean:* none; specified in the README only.

  **Checks.**
  - The matrix `[[0,1],[−1,0]]` fixes `i` and lies in `SO(2)`.
  - The section at `2+3i` is `[[3,2],[0,1]]`, of determinant `3`, and sends `i` to `2+3i`.
  - The section at `−i` has determinant `−1`; the positive-determinant orbit of `i`
    therefore excludes `−i`.
- **Congruence groups of the `GL₂` components.** For compact open subgroups `U′ ⊂ U` of
  `GL₂(𝔸_f)`, `g ∈ GL₂(𝔸_f)`, `q ∈ GL₂(ℚ)` with `det q > 0` and `u ∈ U`, put
  `Γ_{g,U} = GL₂(ℚ)^+ ∩ gUg⁻¹`, with `GL₂(ℚ)` embedded diagonally. Prove that every element of
  `Γ_{g,U}` has determinant `1`: `det U` is a compact subgroup of `𝔸_f^×`, hence lies in `ℤ̂^×`,
  and `ℚ_{>0} ∩ ℤ̂^× = {1}`; thus `Γ_{g,U} = SL₂(ℚ) ∩ gUg⁻¹`. Prove that if
  `K(M) = ker(GL₂(ℤ̂) → GL₂(ℤ/M))` lies in `gUg⁻¹` (such `M` exists because these kernels form a
  neighbourhood basis of `1`), then `Γ(M) ⊂ Γ_{g,U}`, and `Γ_{g,U} ∩ SL₂(ℤ)` has finite index in
  both `Γ_{g,U}` and `SL₂(ℤ)`; hence the image of `Γ_{g,U}` in `GL₂(ℝ)` is arithmetic in Mathlib's
  sense, discrete, and acts properly discontinuously on `ℍ`; its image in `PSL₂(ℝ)` is a Fuchsian
  group, and the orbit space `Γ_{g,U}\ℍ` with the quotient topology is Hausdorff and is the
  coarse quotient Riemann surface of the Fuchsian orbifolds roadmap. Prove that
  `Γ_{qgu,U} = qΓ_{g,U}q⁻¹` and that `z ↦ q·z` induces a biholomorphism
  `Γ_{g,U}\ℍ → Γ_{qgu,U}\ℍ`; and that `Γ_{g,U′}` has finite index in `Γ_{g,U}`, so that `z ↦ z`
  induces a finite holomorphic map `Γ_{g,U′}\ℍ → Γ_{g,U}\ℍ` ([Milne], §4, definition of
  congruence subgroups, p. 42, and Proposition 4.1, p. 43; Lemma 5.13 and the remarks after it,
  pp. 57–58. The determinant argument is a direct computation). *Needs:* AA.5.2; AA.4.4; Mathlib
  `Subgroup.IsArithmetic`, `Subgroup.IsArithmetic.conj`,
  `Subgroup.IsArithmetic.properlyDiscontinuous`, `Subgroup.IsArithmetic.discreteTopology`,
  `CongruenceSubgroup.Gamma`, `t2Space_of_properlyDiscontinuousSMul_of_t2Space`;
  FuchsianOrbifolds, layers 0, 1 and 4.
  *Lean:* in `AdelicExamples.GL2`, `diag`, `toReal`, `componentGroup`, `componentGroupReal`
  define the groups used by the upper-half-plane decomposition.

  **Checks.**
  - At principal level `1`, the component of `1` has group `Γ(1) = SL₂(ℤ)`.
  - The scalar `−1` belongs to the component group at principal level `2`, but not at
    principal level `3`.
  - The matrix `[[1,1],[0,1]]` belongs to `Γ₀(3)` and `Γ₁(3)` but not `Γ(3)`.

- **The `GL_2/ℚ` quotient and the upper half-plane.** For `G = GL_2` over `ℚ`, `K_∞ = ℝ^× SO(2)`
  and `U ⊂ GL_2(𝔸_f)` compact open, prove

  `G(ℚ)\G(𝔸)/K_∞U ≃ ⊔_{c ∈ ℚ_{>0}\𝔸_f^×/det U} Γ_c\ℍ,`

  where `Γ_c = GL_2(ℚ)^+ ∩ g_c U g_c⁻¹` for `g_c ∈ GL_2(𝔸_f)` with `det g_c = c`, acting on `ℍ` by
  Möbius transformations; for `det U = ℤ̂^×` there is a single component ([Milne], Lemma 5.13,
  p. 57; Lemma 5.11, p. 56, supplies the rational orientation reduction from `ℍ±` to `ℍ`).
  The Lean statement (`AdelicExamples.GL2.exists_componentHomeomorph`) works in the model
  `GL_2(ℚ)^+ \ (ℍ × GL_2(𝔸_f)/U)` (`AdelicExamples.GL2.LevelSpace`) over `FiniteAdeleRing ℤ ℚ`; its identification with
  `LevelMaps.LevelQuotient` for `GL_2` (finite adeles over `𝓞_ℚ`, `K∞ = ℝ^×SO(2)`), sending
  `[(g_∞, g_f)]` with `det g_∞ > 0` to `[(g_∞ · i, g_f)]`, is part of this target and is
  specified in the README only. *Needs:* AA.3.4; AA.4.5; AA.4.2 (strong approximation for
  `SL₂`); Tau Ceti
  `Matrix.SpecialLinearGroup.map_intCast_zmod_surjective`; AA.5.2, including the congruence
  groups of the components; Mathlib `Matrix.GeneralLinearGroup.det`; AA.4.4.
  *Lean:* `AdelicExamples.GL2.exists_componentHomeomorph`, with `AdelicExamples.GL2.Af`,
  `AdelicExamples.GL2.ratPos`, `AdelicExamples.GL2.Components`, `AdelicExamples.GL2.levelSetoid`
  and `AdelicExamples.GL2.LevelSpace`.

  **Checks.**
  - For `U = GL₂(ℤ̂)`, there is one component, `SL₂(ℤ)\ℍ`.
  - For `U = K(3)`, there are two components, each `Γ(3)\ℍ` when the representatives lie
    in `GL₂(ℤ̂)`.
  - The rational reflection `diag(1,−1)` sends the raw pair `(−i,1)` to
    `(i,diag(1,−1))`; orientation reduction acts on the finite factor as well.
- **Principal congruence level.** For `N ≥ 1` and `U = K(N) = ker(GL_2(ℤ̂) → GL_2(ℤ/N))`, prove
  `det K(N) = {x ∈ ℤ̂^× : x ≡ 1 mod N}`, that the components are indexed by `(ℤ/N)^×`, and that
  each `Γ_c` is `Γ(N) = ker(SL_2(ℤ) → SL_2(ℤ/N))` when the representatives `g_c` are chosen in `GL₂(ℤ̂)` (other choices give conjugate groups) (Mathlib `CongruenceSubgroup.Gamma`) ([Milne],
  Lemma 5.13, p. 57). The
  canonical bijection is the determinant map on components followed by reduction of `det` modulo
  `N`, and no other bijection is singled out. *Needs:* AA.5.2; Mathlib `CongruenceSubgroup.Gamma`; AA.3.4.
  *Lean:* none; specified in the README only.
- **Riemann-surface structure and change of level for `GL₂` quotients.** Let
  `X_U = G(ℚ)\G(𝔸)/K_∞U` for `G = GL₂` over `ℚ`, `K_∞ = ℝ^× SO(2)`, `U′ ⊂ U` compact open subgroups
  of `GL₂(𝔸_f)`, `h ∈ GL₂(𝔸_f)` and `N ≥ 1`. Transport the Riemann-surface structures of the
  components `Γ_c\ℍ` along the homeomorphism of the upper half-plane decomposition and prove
  that the resulting complex structure on `X_U` does not depend on the representatives `g_c`.
  Prove that the projection `X_{U′} → X_U` is holomorphic: if `g′ = qgu` with `q ∈ GL₂(ℚ)^+` and
  `u ∈ U`, it maps the component `Γ_{g′,U′}\ℍ` to `Γ_{g,U}\ℍ` by `z ↦ q⁻¹·z`; and that right
  translation `[x, a] ↦ [x, ah]` is a biholomorphism `X_U → X_{h⁻¹Uh}`. Let `K₀(N)` and `K₁(N)` be
  the matrices `(a b; c d) ∈ GL₂(ℤ̂)` with `c ≡ 0 mod N`, respectively with `c ≡ 0` and
  `d ≡ 1 mod N`. Prove that their determinants fill `ℤ̂^×`, so `X_{K₀(N)}` and `X_{K₁(N)}` are
  connected, isomorphic to `Γ₀(N)\ℍ` and `Γ₁(N)\ℍ` as Riemann surfaces, and that the projections
  `X_{K(N)} → X_{K₁(N)} → X_{K₀(N)}` restrict on the component of `1` to the natural maps
  `Γ(N)\ℍ → Γ₁(N)\ℍ → Γ₀(N)\ℍ` ([Milne], Lemma 5.13, p. 57, and the maps `Sh_{K′} → Sh_K` and
  `T(g)`, p. 58; `π₀` at principal level, p. 63. The `K₀(N)` and `K₁(N)` cases are direct
  computations from the component decomposition). *Needs:* AA.5.2; AA.4.4; Mathlib
  `CongruenceSubgroup.Gamma0`, `CongruenceSubgroup.Gamma1`, `CongruenceSubgroup.Gamma`;
  FuchsianOrbifolds, layers 1, 4 and 5.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For each `u ∈ ℤ̂^×`, `diag(u,1)` lies in both `K₀(N)` and `K₁(N)` and has determinant `u`.
  - At `N = 1`, both levels equal `GL₂(ℤ̂)` and give the connected modular quotient.
  - At `N = 3`, these determinant images contain `−1`, whereas the determinant image of `K(3)` does not.

- **`GL₂` components for `O(2)` and `SO(2)`.** For `G = GL₂` over `ℚ`, `N ≥ 1` and principal finite
  level `K(N) = ker(GL₂(ℤ̂) → GL₂(ℤ/N))`, prove that the quotient with `K∞ = ℝ^× SO(2)` (the raw
  Möbius action on `ℍ±`) has components `(ℤ/N)^×` and raw real symmetric space `ℍ±` before
  rational orientation reduction, and that with `K∞ = ℝ^× O(2)` (the folded action on `ℍ`) the
  real space is the folded `ℍ` and the component set is `(ℤ/N)^×/{±1}`.
  At `N = 3` these cardinalities are respectively two
  and one ([Milne], Theorem 5.17, pp. 59–61; zero-dimensional example, p. 63). *Needs:* AA.5.2.
  *Lean:* none; specified in the README only.

### 5.3 Definite quaternion groups

- **Class sets and compactness for a quaternion algebra.** (*quaternion-class-sets*) For a
  quaternion algebra `D` over a number field `F`, realize `GL_1(D)` as the closed subgroup of the
  left-regular `GL(D)` cut out by commuting with right multiplication by a basis of `D`, so that
  its points in every commutative `F`-algebra `A` are `(D ⊗[F] A)^×`, naturally in `A`. At
  `A = 𝔸_{F,f}` identify the point topology of AA.1.1 with the units topology of the finite free
  `𝔸_{F,f}`-algebra `D ⊗[F] 𝔸_{F,f}`, and the diagonal with the inclusion of `D^×`. For every
  compact open `U ⊂ (D ⊗_F 𝔸_{F,f})^×`, deduce from *class-number-finite*
  (`Reduction.finite_classes`) for this group that `Cl(U) = D^× \ (D ⊗_F 𝔸_{F,f})^× / U` is
  finite, with representatives `x_1, …, x_h` and factorizations `g = γ x_i u`, and that the
  refinement map `Cl(U′) → Cl(U)` is surjective for `U′ ⊂ U`. Deduce compactness of
  `D^× \ (D ⊗_F 𝔸_{F,f})^×` as the finite union of the images of the compact sets `x_i U`.
  Neither a division hypothesis nor definiteness is used. Full-adelic norm-one compactness uses
  AA.3.4. *Needs:* AA.1.2; AA.1.5; AA.3.4 (*class-number-finite*); Mathlib `DoubleCoset`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For Hamilton's algebra over `ℚ` at the Hurwitz maximal-order level, `Cl(U)` has one element:
    every right ideal of the Hurwitz order is principal ([Voight], Lemma 11.2.1 and
    Proposition 11.3.4).
  - For `D = M₂(ℚ)` and `U = GL₂(ℤ̂)`, `Cl(U)` has one element: AnalyticNumberTheoryPartII
    §5.3m (`gl2_classNumber`) counts it as `h_ℚ = 1`, the `GL₂` case of *class-number-finite*.
  - Openness cannot be dropped: at `U = {1}`, which is compact, the class set is
    `D^× \ (D ⊗ 𝔸_{ℚ,f})^×`, a quotient of an uncountable group by a countable one, so it is
    infinite.
- **Stabilizers at compact levels for a totally definite quaternion algebra.**
  (*definite-quaternion-stabilizers*) Let `F` be totally real, `D` totally definite (ramified
  at every real place), `U ⊂ (D ⊗_F 𝔸_{F,f})^×` a compact subgroup and `x` a finite adelic
  unit. Put `Γ_x = D^× ∩ xUx⁻¹`, the group `Reduction.levelArithmetic x U` of `GL_1(D)`, and
  `Z_x = Γ_x ∩ F^×`, which equals `F^× ∩ U` because `F^×` is central. Prove that `Z_x` is
  central in `Γ_x`, that `Γ_x / Z_x` is finite, and that `Γ_x` is finite when `F = ℚ`. Conjugation
  by `x` identifies `Γ_x` with `x⁻¹D^×x ∩ U`.
  The proof is owned here. A compact subgroup lies in a compact open subgroup `U′` (intersect the
  finitely many `U`-conjugates of a compact open subgroup and multiply by `U`), and
  `Γ_x ∩ F^× = Z_x`, so `Γ_x / Z_x` injects into the quotient for `U′`; assume `U` compact open.
  The norm-one group `D¹(F ⊗ ℝ)` is a product of copies of the Hamilton norm-one group, hence
  compact, and `D¹(F)` is discrete in `D¹(𝔸_F)` (AA.1.3), so `Γ_x ∩ D¹` is finite. The reduced
  norm sends `Γ_x` into `𝒪_F^×` and `Z_x` onto `Z_x²`; `Z_x` has finite index in `𝒪_F^×`
  (AA.5.1), so `Z_x²` has finite index in the finitely generated group `𝒪_F^×`. If
  `Nrd(γ) = Nrd(z)` with `z ∈ Z_x`, then `γz⁻¹ ∈ Γ_x ∩ D¹`; hence `Γ_x / Z_x` is finite. Over
  `ℚ`, `ℚ^× ∩ U` lies in the compact subgroup `U ∩ 𝔸_{ℚ,f}^×` of `𝔸_{ℚ,f}^×`, hence in `ℤ̂^×`,
  so it lies in `ℚ^× ∩ ℤ̂^× = {±1}`
  ([Loeffler], Proposition 3.1.4, arXiv v3 p. 15, for compact open levels of a group that is
  compact modulo its centre at infinity).
  *Needs:* *quaternion-class-sets*; AA.1.3; AA.4.6 (*quaternion-norm-images*); AA.5.1
  (units at level `U_Q`); Mathlib `NumberField.Units.rank`.
  *Lean:* none; specified in the README only.

  **Checks.**
  - For Hamilton's algebra over `ℚ` at the Hurwitz maximal-order level, the stabilizer of the
    single class is the unit group of the Hurwitz order, of order 24 ([Voight], Lemma 11.2.1 and
    Proposition 11.3.4),
    with `Z_x = {±1}` and quotient of order 12.
  - For `D = ℍ ⊗ ℚ(√2)`, totally definite over the real quadratic field `ℚ(√2)`, the maximal-order
    level gives `Z_x = 𝒪_F^×`, which contains `1 + √2` of infinite order, so `Γ_x` is infinite;
    `Γ_x / Z_x` is still finite. The finiteness of the whole stabilizer is special to `ℚ`.
  - Compactness cannot be dropped: for Hamilton's algebra at the noncompact level
    `U = (D ⊗ 𝔸_{ℚ,f})^×`, `Γ_x = D^×` contains `ℚ^×`, and `D^× / ℚ^×` is infinite because the
    units `1 + n i`, `n ∈ ℕ`, are pairwise non-proportional over `ℚ`.
- **Volume comparison under level change for a definite quaternion algebra.** For `D` definite
  over `ℚ` and compact open `U′ ⊂ U ⊂ (D ⊗ 𝔸_f)^×`, with `Γ_x = (D^× ∩ xUx⁻¹)/(ℚ^× ∩ U)` the
  finite stabilizers and `Cl(U) = D^× \ (D ⊗ 𝔸_f)^×/U`, prove

  `∑_{x ∈ Cl(U′)} 1/|Γ′_x| = ([U : U′] / [ℚ^× ∩ U : ℚ^× ∩ U′]) · ∑_{x ∈ Cl(U)} 1/|Γ_x|`

  This is this roadmap's deduction: take `K∞ = (D ⊗ ℝ)^×`, which contains `A_G(ℝ)^0 = ℝ_{>0}` and
  is compact modulo it, so that `X_U = Cl(U)`, `Z(ℚ) ∩ K∞U = ℚ^× ∩ U` and the stabilizers of
  *Fibre mass of a level map with stabilizers* (AA.4.4) are the `Γ_x` above, and sum its fibre
  formula over `x ∈ Cl(U)`. *Needs:* *quaternion-class-sets*; *definite-quaternion-stabilizers*,
  specialized to `F = ℚ`; AA.4.4.
  *Lean:* none; specified in the README only.

  **Checks.**
  - At `U′ = U` the level and central indices are both one.
  - If `ℚ^× ∩ U′ = ℚ^× ∩ U`, the weighted sum is multiplied by `[U : U′]`.
  - For Hamilton's algebra at the Hurwitz maximal-order level, every right ideal of the
    Hurwitz order is principal and its unit group has order 24 ([Voight], Lemma 11.2.1 and
    Proposition 11.3.4), so the single class has a stabilizer of order 24 and a central
    subgroup `{±1}`, giving weighted sum `1/12`. Fix an identification of the Hurwitz order
    at 3 with `M₂(ℤ₃)` and let `U₁(9)` be the level with bottom row `≡ (0,1) mod 9` at 3.
    Its index is the number `9² − 3² = 72` of primitive rows mod 9, and `ℚ^× ∩ U₁(9) = 1`, so the
    central index is two. A unit fixing a primitive row mod 9 has
    `nrd(γ − 1) = 2 − trd(γ) ≡ 0 mod 9`; the unit traces are `−2, −1, 0, 1, 2`, so only
    `γ = 1` does. The 24 units act freely on the 72 rows, giving three classes with trivial
    stabilizers, and the formula gives `3 = (72/2) · (1/12)`. This detects the central-index
    denominator.

### 5.4 `GL₂` over a number field: levels, arithmetic groups and components

- **Determinants, normality and indices of the number-field levels.** Let `F` be a number field,
  `N ≠ 0` an integral ideal of `𝒪_F` and `K(N) ≤ K₁(N) ≤ K₀(N) ≤ GL₂(Ô_F)` the levels of
  *number-field-congruence-levels*. Put `Ô_F^×(N) = {x ∈ Ô_F^× : x − 1 ∈ NÔ_F}` and
  `q_𝔭 = |𝒪_F/𝔭|` for a nonzero prime `𝔭`. In Tau Ceti these levels are
  `IsDedekindDomain.FiniteAdeleRing.principalLevel`, `IsDedekindDomain.FiniteAdeleRing.level1`
  and `IsDedekindDomain.FiniteAdeleRing.level0` at `R = 𝒪_F`
  (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel.lean`), the images under
  `IsDedekindDomain.FiniteAdeleRing.integralGL` of the kernel of reduction modulo `NÔ_F` and of
  `TauCeti.GL2K1 (NÔ_F)` and `TauCeti.GL2K0 (NÔ_F)` in `GL₂(Ô_F)`; their determinants
  `det GL₂(Ô_F) = det K₀(N) = det K₁(N) = Ô_F^×` and `det K(N) = Ô_F^×(N)` are
  `IsDedekindDomain.FiniteAdeleRing.map_det_level0` (at `N = 𝒪_F` for `GL₂(Ô_F)`),
  `IsDedekindDomain.FiniteAdeleRing.map_det_level1` and
  `IsDedekindDomain.FiniteAdeleRing.map_det_principalLevel`
  (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel/Determinant.lean`). Prove:
  - reduction modulo `NÔ_F`, followed by the isomorphism `Ô_F/NÔ_F ≃ 𝒪_F/N` of AA.5.2 (the
    inverse of Tau Ceti `IsDedekindDomain.FiniteAdeleRing.quotientEquivQuotientCompletedIdeal`),
    is a surjective homomorphism `GL₂(Ô_F) → GL₂(𝒪_F/N)` with kernel `K(N)`, and `K₀(N)` and
    `K₁(N)` are the preimages of the matrices `(a b; c d)` with `c = 0`, respectively `c = 0` and
    `d = 1`; so `K(N)` is normal in `GL₂(Ô_F)`, in `K₀(N)` and in `K₁(N)`, of index
    `|GL₂(𝒪_F/N)|` in `GL₂(Ô_F)`;
  - `(a b; c d) ↦ d mod N` is a surjective homomorphism `K₀(N) → (𝒪_F/N)^×` with kernel `K₁(N)`;
    so `K₁(N)` is normal in `K₀(N)`, with quotient `(𝒪_F/N)^×`;
  - `GL₂(Ô_F)` acts transitively on the right of `ℙ¹(𝒪_F/N)`, the unimodular rows over `𝒪_F/N`
    modulo `(𝒪_F/N)^×`, through `r ↦ r ḡ` with `ḡ` the reduction of `g`, and `K₀(N)` is the
    stabilizer of the class of `(0, 1)`; hence
    `[GL₂(Ô_F) : K₀(N)] = |ℙ¹(𝒪_F/N)| = ∏_{𝔭^e ∥ N} q_𝔭^{e−1}(q_𝔭 + 1)`.

  For `F = ℚ` the determinants are those of AA.5.2. This is a deduction from AA.5.2,
  *local-congruence-levels* and Tau Ceti's levels `K₁(I) = TauCeti.GL2K1 I` and
  `K₀(I) = TauCeti.GL2K0 I` of `GL₂(A)` for a commutative ring `A` and an ideal `I`
  (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level.lean`): the lower-right
  entry modulo `I`, `TauCeti.GL2K0.lowerRight`, is surjective from `K₀(I)` onto `(A/I)^×`
  (`TauCeti.GL2K0.lowerRight_surjective`) with kernel `K₁(I)` (`TauCeti.GL2K1.subgroupOf_GL2K0`);
  the bottom row modulo `I` identifies the right cosets of `K₀(I)` with `ℙ¹(A/I)` when
  unimodular rows over `A/I` lift to bottom rows (`TauCeti.GL2K0.rightCosetEquiv`), as they do for
  finite `A/I`; `[GL₂(A) : K₀(I)] = |ℙ¹(A/I)|` (`TauCeti.GL2K0.index_eq_card`); and at `A = 𝒪_F`,
  `I = N` this index is `∏_{𝔭^e ∥ N} q_𝔭^{e−1}(q_𝔭 + 1)`
  (`TauCeti.GL2K0.index_eq_prod_absNorm_pow_mul`). The last two clauses transport these from
  `A = Ô_F`, `I = NÔ_F` along `integralGL` and the isomorphism `Ô_F/NÔ_F ≃ 𝒪_F/N`, and compare
  with `A = 𝒪_F`, `I = N`. For the surjectivity, a matrix over `Ô_F/NÔ_F = ∏_{v|N} 𝒪_v/N𝒪_v`
  lifts to one with entries in `𝒪_v` at `v | N` and equal to `I₂` at `v ∤ N`; its determinant is
  a unit at `v | N` because `N𝒪_v` lies in the maximal ideal.

  *Needs:* §1.5; §5.2; §5.5; Mathlib
  `Ideal.quotientInfRingEquivPiQuotient`; Tau Ceti `TauCeti.GL2K0`, `TauCeti.GL2K1`,
  `IsDedekindDomain.FiniteAdeleRing.principalLevel`,
  `IsDedekindDomain.FiniteAdeleRing.level1`, `IsDedekindDomain.FiniteAdeleRing.level0`,
  `IsDedekindDomain.FiniteAdeleRing.integralGL`, `IsDedekindDomain.FiniteAdeleRing.map_det_level0`,
  `IsDedekindDomain.FiniteAdeleRing.map_det_level1`,
  `IsDedekindDomain.FiniteAdeleRing.map_det_principalLevel`,
  `IsDedekindDomain.FiniteAdeleRing.quotientEquivQuotientCompletedIdeal`,
  `TauCeti.GL2K0.lowerRight`, `TauCeti.GL2K0.lowerRight_surjective`,
  `TauCeti.GL2K1.subgroupOf_GL2K0`, `TauCeti.GL2K0.rightCosetEquiv`, `TauCeti.GL2K0.index_eq_card`,
  `TauCeti.GL2K0.index_eq_prod_absNorm_pow_mul`.

  *Lean:* none; specified in the README only.

  **Checks.**
  - For `N = 𝒪_F` all three levels are `GL₂(Ô_F)` and `Ô_F^×(N) = Ô_F^×`; `𝒪_F/N` is the zero
    ring, whose `ℙ¹` is a point and whose unit group is trivial.
  - Over `ℚ` with `N = 4`, `[GL₂(ℤ̂) : K₀(4)] = 2 · 3 = 6 = |ℙ¹(ℤ/4)|`; the product of the
    `q_𝔭 + 1` alone would give `3`.
  - Over `ℚ(i)`, `N = (1 + i)` has `q = 2` and index `3`, and the inert `N = (3)` has `q = 9` and
    index `10`.
  - Over `ℚ` with `N = 3`, `−1 ∈ det K₀(3)` but `−1 ∉ det K(3)`.

- **Changing the level at one prime.** For a nonzero prime `𝔮` of `𝒪_F`, a uniformizer `ϖ_𝔮` of
  `F_𝔮` and `η_𝔮 = ι_𝔮(diag(ϖ_𝔮, 1))` (AA.1.6), prove for every nonzero integral ideal `N`:
  - `K₀(N𝔮) = K₀(N) ∩ η_𝔮⁻¹ K₀(N) η_𝔮`, `K₁(N) ∩ η_𝔮⁻¹ K₁(N) η_𝔮 = K₁(N) ∩ K₀(N𝔮)` and
    `K(N) ∩ η_𝔮⁻¹ K(N) η_𝔮 = K(N) ∩ K₀(N𝔮)`; the second group contains `K₁(N𝔮)`;
  - `K₀(N) ∩ η_𝔮 K₀(N) η_𝔮⁻¹` is the subgroup of `K₀(N)` whose upper right entry at `𝔮` lies in
    `𝔮𝒪_𝔮`;
  - these groups depend only on `𝔮`, not on `ϖ_𝔮`, and conjugation by `ι_𝔮(diag(1, ϖ_𝔮))` is
    conjugation by `η_𝔮⁻¹`;
  - `[K₀(N) : K₀(N𝔮)] = [K₀(N) : K₀(N) ∩ η_𝔮 K₀(N) η_𝔮⁻¹]`, which is `q_𝔮 + 1` if `𝔮 ∤ N` and
    `q_𝔮` if `𝔮 | N`; correspondingly (AA.1.6) `K₀(N) η_𝔮 K₀(N)` is the disjoint union of the
    cosets `ι_𝔮([[ϖ_𝔮, j],[0, 1]]) K₀(N)`, `j` running over representatives in `𝒪_𝔮` of
    `𝒪_F/𝔮`, and, exactly when `𝔮 ∤ N`, the coset `ι_𝔮(diag(1, ϖ_𝔮)) K₀(N)`.

  This is an entrywise deduction from the local factors of *local-congruence-levels*, each of the
  three levels `U` having `p_v(U) = U_v` at every finite place (AA.1.6). `g ∈ η_𝔮⁻¹ K η_𝔮` iff
  `η_𝔮 g η_𝔮⁻¹ ∈ K`, and at `𝔮` this conjugation replaces `(a b; c d)` by
  `(a ϖ_𝔮b; ϖ_𝔮⁻¹c d)`, leaving the other local components unchanged; `diag(1, ϖ_𝔮)` is the
  central `ϖ_𝔮` times `diag(ϖ_𝔮, 1)⁻¹`. By the first target of this section, the index is the
  ratio of the sizes of `ℙ¹(𝒪_F/N𝔮)` and `ℙ¹(𝒪_F/N)`. The local computations at `𝔮` are Tau Ceti's, with `R = 𝒪_𝔮` and `K = F_𝔮`: for
  `w ∈ GL₂(𝒪_𝔮)`, `diag(ϖ_𝔮, 1) w diag(ϖ_𝔮, 1)⁻¹` lies in `K₀(I)` iff the lower left entry of `w`
  lies in `ϖ_𝔮 I`, and in `K₁(I)` iff moreover its lower right entry is `1` modulo `I`
  (`TauCeti.diagGL_mul_map_mul_inv_mem_map_GL2K0_iff`,
  `TauCeti.diagGL_mul_map_mul_inv_mem_map_GL2K1_iff`); `[GL₂(𝒪_𝔮) : K₀(𝔮^e𝒪_𝔮)]` is
  `q_𝔮^{e−1}(q_𝔮 + 1)` for `e ≥ 1` (`TauCeti.GL2K0.index_maximalIdeal_pow`); and the local double
  cosets `L diag(ϖ_𝔮, 1) L` are decomposed into right cosets with lower triangular representatives
  by `TauCeti.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep_union_rightCoset` at
  `L = GL₂(𝒪_𝔮)` and `TauCeti.GL2K0.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep` at
  `L = K₀(𝔮^t𝒪_𝔮)`, `t ≥ 1`.
  The adelic statements and the decomposition into left cosets are this target.

  *Needs:* §§1.5–1.6; §5.2; §5.5; Tau Ceti
  `TauCeti.diagGL_mul_map_mul_inv_mem_map_GL2K0_iff`,
  `TauCeti.diagGL_mul_map_mul_inv_mem_map_GL2K1_iff`, `TauCeti.GL2K0.index_maximalIdeal_pow`,
  `TauCeti.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep_union_rightCoset`,
  `TauCeti.GL2K0.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep`.

  *Lean:* none; specified in the README only.

  **Checks.**
  - Over `ℚ` with `N = 1` and `𝔮 = (p)`, `K₀(p) = GL₂(ℤ̂) ∩ η_p⁻¹ GL₂(ℤ̂) η_p`, and the double
    coset is the union of the `p + 1` cosets of the Check in AA.1.6.
  - Over `ℚ` with `N = p`, `K₀(p) η_p K₀(p)` is the union of `p` cosets; `diag(1, p)` at `p` lies
    outside it, as in the Iwahori Check of AA.4.5.
  - The direction of conjugation matters: over `ℚ` with `N = 1`, `ι_p([[1,1],[0,1]])` lies in
    `K₀(p)` but not in `GL₂(ℤ̂) ∩ η_p GL₂(ℤ̂) η_p⁻¹`.
  - Over `ℚ` with `N = 1` and `𝔮 = (5)`, `ι_5(diag(1, 2))` lies in `K₁(1) ∩ K₀(5) = K₀(5)` but not
    in `K₁(5)`.

- **Arithmetic groups of the `GL₂` components over a number field.** Let `F` be a number field
  with `r₁` real places, `F_+^×` the elements of `F^×` positive at every real place (all of `F^×`
  when `r₁ = 0`), `𝒪_{F,+}^× = 𝒪_F^× ∩ F_+^×`, and `GL₂(F)^+ = {ξ ∈ GL₂(F) : det ξ ∈ F_+^×}`, a
  normal subgroup of index `2^{r₁}`: Tau Ceti `NumberField.totallyPositiveUnits`,
  `NumberField.totallyPositiveIntegerUnits` and `TauCeti.HilbertModularForm.gl2Pos F`, with
  `[F^× : F_+^×] = 2^{r₁}` (`NumberField.index_totallyPositiveUnits`). For compact open
  `U ≤ GL₂(𝔸_{F,f})` and `g ∈ GL₂(𝔸_{F,f})` put `Γ_{g,U} = GL₂(F)^+ ∩ gUg⁻¹`, with `GL₂(F)`
  embedded diagonally: the intersection of `GL₂(F)^+` with `Reduction.levelArithmetic g U` of
  AA.3.4, so that its image in `GL₂(F_∞)` is discrete, and for `F = ℚ` the group `Γ_{g,U}` of
  AA.5.2, which is Tau Ceti `TauCeti.AdelicExamples.GL2.componentGroup U g` over
  `FiniteAdeleRing ℤ ℚ`, with determinant `1`, monotonicity in `U`, the conjugation formula and
  finite relative index (`TauCeti.AdelicExamples.GL2.det_eq_one_of_mem_componentGroup`,
  `TauCeti.AdelicExamples.GL2.componentGroup_mono`,
  `TauCeti.AdelicExamples.GL2.componentGroup_mul_mul`,
  `TauCeti.AdelicExamples.GL2.relIndex_componentGroup_ne_zero`;
  `TauCeti/NumberTheory/ModularForms/AdelicComponentGroup.lean`). For `t ∈ 𝔸_{F,f}^×` write
  `(t) = ∏_v 𝔭_v^{ord_v(t_v)}` for its fractional ideal (GlobalNumberFields Layer 4), Tau Ceti
  `IsDedekindDomain.FiniteAdeleRing.toFractionalIdeal t`. Prove:
  - `det Γ_{g,U} ≤ 𝒪_{F,+}^× ∩ det U`, where `det U ≤ Ô_F^×` is Tau Ceti
    `TauCeti.map_det_le_integralUnits_of_isCompact`;
  - for compact open `U′ ≤ U`, `Γ_{g,U′}` has finite index in `Γ_{g,U}`; and `Γ_{g,U}` has index
    at most `2^{r₁}` in `Reduction.levelArithmetic g U`;
  - `Γ_{qgu,U} = q Γ_{g,U} q⁻¹` for `q ∈ GL₂(F)` and `u ∈ U`, and `Γ_{gz,U} = Γ_{g,U}` for a scalar
    `z ∈ 𝔸_{F,f}^×`; so the `GL₂(F)^+`-conjugacy class of `Γ_{g,U}` depends only on the double
    coset `GL₂(F)^+ g U`;
  - for `t ∈ 𝔸_{F,f}^×` with `𝔱 = (t)`: `Γ_{diag(t,1),K₀(N)}` is the group of
    `ξ = (α β; γ δ) ∈ GL₂(F)` with `α, δ ∈ 𝒪_F`, `β ∈ 𝔱`, `γ ∈ N𝔱⁻¹` and `αδ − βγ ∈ 𝒪_{F,+}^×`,
    that is, `TauCeti.HilbertModularForm.gl2Pos F ⊓ TauCeti.Gamma0Component N 𝔱⁻¹`;
    `Γ_{diag(t,1),K₁(N)}` is its subgroup with `δ − 1 ∈ N`; and `Γ_{diag(t,1),K(N)}` is the group of
    those `ξ` with `α − 1, δ − 1 ∈ N`, `β ∈ N𝔱`, `γ ∈ N𝔱⁻¹` and `αδ − βγ ∈ 𝒪_{F,+}^×`. They depend
    on `t` only through `𝔱`.

  This is an owned deduction. `F^× ∩ Ô_F^× = 𝒪_F^×` is Tau Ceti
  `IsDedekindDomain.FiniteAdeleRing.comap_unitEmbedding_integralUnits`. Finite index is AA.3.4 for
  `levelArithmetic`; the signs of the determinant at the real places map `levelArithmetic g U` to
  `{±1}^{r₁}` with kernel `Γ_{g,U}`, and `GL₂(F)^+` is normal in `GL₂(F)`. Tau Ceti
  `TauCeti.Gamma0Component N 𝔞`
  (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Component.lean`) is the group
  of `(a b; c d) ∈ GL₂(F)` with `a, d ∈ 𝒪_F`, `b ∈ 𝔞⁻¹`, `c ∈ 𝔞N` and determinant in `𝒪_F^×`, and
  at `N = 𝒪_F` the conjugate `diag(t,1) GL₂(Ô_F) diag(t,1)⁻¹` is Tau Ceti
  `TauCeti.finiteAdelicRowStabilizer 𝔱`
  (`TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/RowStabilizer.lean`), the matrices with
  entries in `[[Ô_F, 𝔱Ô_F], [𝔱⁻¹Ô_F, Ô_F]]` and determinant in `Ô_F^×`. For the entries,
  `ξ ∈ diag(t,1) U diag(t,1)⁻¹` iff `diag(t,1)⁻¹ ξ diag(t,1) = (α t⁻¹β; tγ δ) ∈ U`, and an element
  of `F` lies in `tÔ_F`, respectively `Nt⁻¹Ô_F`, iff it lies in `𝔱`, respectively `N𝔱⁻¹`.
  [Dasgupta–Kakde], §7.2.1, p. 44, presents the level-`N` groups of Hilbert modular forms over a
  totally real `F` by the `K₁(N)` conditions with `b ∈ (𝔱_λ𝔡)⁻¹` and `c ∈ 𝔱_λ𝔡N`, for a
  fractional ideal `𝔱_λ` in each narrow class `λ` and the different `𝔡`; these are the groups
  `Γ_{diag(t,1),K₁(N)}` with `(t) = (𝔱_λ𝔡)⁻¹`.

  *Needs:* §3.4; §5.2; GlobalNumberFields Layer 1;
  GlobalNumberFields Layer 4; Tau Ceti `NumberField.totallyPositiveUnits`,
  `NumberField.totallyPositiveIntegerUnits`, `NumberField.index_totallyPositiveUnits`,
  `TauCeti.HilbertModularForm.gl2Pos`,
  `TauCeti.AdelicExamples.GL2.componentGroup`,
  `TauCeti.AdelicExamples.GL2.det_eq_one_of_mem_componentGroup`,
  `TauCeti.AdelicExamples.GL2.componentGroup_mono`,
  `TauCeti.AdelicExamples.GL2.componentGroup_mul_mul`,
  `TauCeti.AdelicExamples.GL2.relIndex_componentGroup_ne_zero`,
  `IsDedekindDomain.FiniteAdeleRing.toFractionalIdeal`,
  `TauCeti.map_det_le_integralUnits_of_isCompact`,
  `IsDedekindDomain.FiniteAdeleRing.comap_unitEmbedding_integralUnits`,
  `TauCeti.Gamma0Component`, `TauCeti.finiteAdelicRowStabilizer`.

  *Lean:* none; specified in the README only.

  **Checks.**
  - For `F = ℚ`, `𝒪_{ℚ,+}^× = {1}`, so `Γ_{g,U} ≤ SL₂(ℚ)`; for `t = 1` the three groups are
    `Γ₀(N)`, `Γ₁(N)` and `Γ(N)` (Mathlib `CongruenceSubgroup.Gamma0`, `CongruenceSubgroup.Gamma1`,
    `CongruenceSubgroup.Gamma`).
  - Over `ℚ(√3)` the unit `2 + √3` is totally positive and not the square of a unit, so
    `diag(2 + √3, 1) ∈ Γ_{1,GL₂(Ô_F)}` lies outside `𝒪_F^× · SL₂(𝒪_F)`, whose determinants are
    squares of units.
  - `levelArithmetic 1 GL₂(ℤ̂) = GL₂(ℤ)` contains `diag(−1, 1)`, which is not in
    `Γ_{1,GL₂(ℤ̂)} = SL₂(ℤ)`; the index is `2 = 2^{r₁}`.
  - Since `diag(1, t) = t · diag(t⁻¹, 1)` with `t` central, `Γ_{diag(1,t),K₀(N)}` has `β ∈ 𝔱⁻¹`
    and `γ ∈ N𝔱`.

- **Components of `GL₂(𝔸_{F,f})` at a compact open level.** For a number field `F` and compact
  open `U ≤ GL₂(𝔸_{F,f})`, prove:
  - `det` induces a bijection `GL₂(F)^+\GL₂(𝔸_{F,f})/U ≃ F_+^×\𝔸_{F,f}^×/det U`;
  - `Ô_F^×(M)` is open in `𝔸_{F,f}^×` for `M ≠ 0`, so `det U` is an open subgroup of `Ô_F^×`: it
    lies in `Ô_F^×` (Tau Ceti `TauCeti.map_det_le_integralUnits_of_isCompact`) and contains
    `det K(M) = Ô_F^×(M)` (`IsDedekindDomain.FiniteAdeleRing.map_det_principalLevel`) for every
    `M ≠ 0` with `K(M) ≤ U`, and such `M` exist
    (`IsDedekindDomain.FiniteAdeleRing.hasBasis_nhds_one_principalLevel`);
  - sending `x` to the class of the idele with archimedean component `1` and finite component `x`
    identifies `F_+^×\𝔸_{F,f}^×/det U` with `F^×\𝔸_F^×/(F_{∞,+}^× det U)`, where
    `F_{∞,+}^×` is the group of archimedean ideles positive at every real place; when `K(M) ≤ U`
    this is the quotient of the ray class group of the modulus with finite part `M` and every real
    place by the image of `det U`, a finite abelian group, through Tau Ceti
    `TauCeti.GlobalNumberFields.rayClassQuotient` (GlobalNumberFields Layers 2 and 7), whose
    kernel `TauCeti.GlobalNumberFields.ker_rayClassQuotient` is the image of
    `F_{∞,+}^× Ô_F^×(M)`;
  - for `U = GL₂(Ô_F)`, `K₀(N)` or `K₁(N)` the component set is the narrow class group (the
    modulus `TauCeti.GlobalNumberFields.narrowModulus F`, whose ray class group is
    `NumberField.NarrowClassGroup F` by `TauCeti.GlobalNumberFields.narrowEquivNarrowClassGroup`),
    and `t ↦ (t)` (`IsDedekindDomain.FiniteAdeleRing.toFractionalIdeal`, surjective with kernel
    `Ô_F^×`) identifies `F_+^×\𝔸_{F,f}^×/Ô_F^×` with the fractional ideals modulo the principal
    ideals with a generator in `F_+^×`; for `U = K(N)` it is the ray class group of the modulus
    with finite part `N` and every real place;
  - for representatives `t_λ ∈ 𝔸_{F,f}^×` of the classes `λ ∈ F_+^×\𝔸_{F,f}^×/det U`,
    `GL₂(𝔸_{F,f}) = ⊔_λ GL₂(F)^+ diag(t_λ, 1) U`, a disjoint union; for `g` in the `λ`-th double
    coset, `Γ_{g,U}` is `GL₂(F)^+`-conjugate to `Γ_{diag(t_λ,1),U}`, which for the three standard
    levels the preceding target describes with `𝔱 = (t_λ)`.

  Surjectivity in the first clause holds because `det diag(x, 1) = x`. Injectivity is this
  roadmap's deduction from strong approximation for `SL₂` with respect to the archimedean places:
  `SL₂` is simply connected and absolutely almost simple and `SL₂(F_∞)` is noncompact, so
  *strong-approximation-sufficiency* and the strong approximation predicate give
  `SL₂(𝔸_{F,f}) = SL₂(F) V` for every open subgroup `V` (AA.4.2), `SL₂(𝔸_{F,f})` being the kernel
  of `det` with the subspace topology since closed subgroups give closed embeddings. If
  `det g′ ∈ F_+^× det(g) det U`, replace `g′` by `diag(a, 1)⁻¹ g′` with `a ∈ F_+^×` and `g` by `gu`
  with `u ∈ U` so that `det g′ = det g`; then `g′ = gs` with `s ∈ SL₂(𝔸_{F,f})`, and writing
  `gsg⁻¹ = γv` with `γ ∈ SL₂(F)` and `v ∈ V = SL₂(𝔸_{F,f}) ∩ gUg⁻¹` gives
  `g′ = γ g (g⁻¹vg) ∈ SL₂(F) g U`. With `GL₂(F)` and `F^×` in place of `GL₂(F)^+` and `F_+^×` the
  same argument gives `GL₂(F)\GL₂(𝔸_{F,f})/U ≃ F^×\𝔸_{F,f}^×/det U`, the case `G = GL₂`,
  `ν = det` of *Class sets of groups with simply connected derived group* (AA.4.5), which the
  first clause refines. The identification with idele classes uses the surjectivity of the signs
  at the real places on `F^×` (GlobalNumberFields Layer 1; Tau Ceti
  `NumberField.fieldUnitSignature_surjective`). `Ô_F^×(M)` is open because `Ô_F^×` is open in
  `𝔸_{F,f}^×` and `1 + MÔ_F` is open in `𝔸_{F,f}`. The component sets of the standard levels
  follow from their determinants, recalled in the first target of this section.

  *Needs:* §4.2; §5.2; GlobalNumberFields Layer 1; GlobalNumberFields Layer 2;
  GlobalNumberFields Layer 4; GlobalNumberFields Layer 7; ReductiveGroups Layer 6; Tau Ceti
  `IsDedekindDomain.FiniteAdeleRing.hasBasis_nhds_one_principalLevel`,
  `IsDedekindDomain.FiniteAdeleRing.map_det_principalLevel`,
  `TauCeti.map_det_le_integralUnits_of_isCompact`,
  `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`,
  `TauCeti.GlobalNumberFields.rayClassQuotient`, `TauCeti.GlobalNumberFields.ker_rayClassQuotient`,
  `TauCeti.GlobalNumberFields.narrowModulus`,
  `TauCeti.GlobalNumberFields.narrowEquivNarrowClassGroup`, `NumberField.NarrowClassGroup`,
  `IsDedekindDomain.FiniteAdeleRing.toFractionalIdeal`, `NumberField.fieldUnitSignature_surjective`,
  `TauCeti.HilbertModularForm.gl2Pos`.

  *Lean:* none; specified in the README only.

  **Checks.**
  - Over `ℚ` the narrow class group is trivial, so `GL₂(ℤ̂)`, `K₀(N)` and `K₁(N)` have one
    component, and the ray class group of the modulus `N∞` is `(ℤ/N)^×`, the component set of
    `K(N)` in AA.5.2.
  - Over `ℚ(√3)` the class number is `1` and the narrow class number is `2`: the totally positive
    units are the powers of `2 + √3`, and no unit has norm `−1`. So `GL₂(Ô_F)` has two components
    for `GL₂(F)^+`, while `GL₂(F)\GL₂(𝔸_{F,f})/GL₂(Ô_F)` is a point. Over `ℚ(√2)`, where
    `1 + √2` has norm `−1`, there is one component.
  - For `F` imaginary quadratic there is no real place, `GL₂(F)^+ = GL₂(F)`, and the component set
    of `GL₂(Ô_F)` is the class group; it has two elements for `ℚ(√−5)`.
  - With `GL₂(ℚ)` in place of `GL₂(ℚ)^+`, the level `K(3)` would have the single class
    `(ℤ/3)^×/{±1}`, not the two classes of `(ℤ/3)^×`.

### 5.5 Local factors of congruence levels

- **Local factors of number-field congruence levels.** (*local-congruence-levels*)
  Let `F` be a number field, `N ≠ 0` an ideal of `𝒪_F`, and `v` an explicitly specified
  finite place. Extend matrices in `GL₂(F_v)` by the identity away from `v`, giving a
  continuous homomorphism `ι_v : GL₂(F_v) → GL₂(𝔸_{F,f})`; it is the inclusion `ι_v` at `v` of
  §1.6 for `GL₂`. Define the local level-zero,
  level-one and principal levels as the subgroup comaps of §5.2's number-field levels
  along `ι_v`. Prove that they are compact open and have the entry descriptions
  `c ∈ N𝒪_v`, respectively `c ∈ N𝒪_v, d−1 ∈ N𝒪_v`, respectively every entry of `g − I₂`
  in `N𝒪_v`, in each case inside `GL₂(𝒪_v)`. Prove that the global level-one group is the product of
  these local subgroups, with full `GL₂(𝒪_v)` at `v ∤ N`, and similarly for the other
  two levels. This is an entrywise deduction from the restricted-product comparison and
  §5.2's completed-ideal comparison; no choice of a place above a rational prime occurs
  ([Milne], §4, p. 42, congruence subgroups; [Borel], §1.7, p. 8, product levels).
  The local comap and product formulas are this roadmap's.
  *Needs:* §1.2; §1.6; §5.2 *number-field-congruence-levels*; GlobalNumberFields, layer 4; Tau Ceti
  `TauCeti.PointTopology.isOpenEmbedding_mapValue_integer`,
  `TauCeti.PointTopology.isCompact_range_mapValue_integer` (compact open integral points);
  Tau Ceti `TauCeti.HopfAlgebra.congruenceSubgroup` and
  `TauCeti.GeneralLinear.mem_congruenceSubgroup_iff` (congruence kernels and their entrywise
  form).
  *Lean:* none; specified in the README only.

  **Checks.**
  - If `N = 𝒪_F`, all three local subgroups are `GL₂(𝒪_v)`.
  - If `v ∤ N`, the local factor is full even when the level is proper elsewhere.
  - If `N𝒪_v = ϖ_vⁿ𝒪_v` with `n > 0`, the upper unipotent with entry `1` belongs
    to the level-one group but not the principal level; the lower unipotent with entry `1`
    belongs to neither.
  - Two distinct places above the same rational prime have independent local factors.

### Examples

The layer is itself the worked-example layer: `F^×\𝔸_F^1` is compact while `F^×\𝔸_F^×` is not;
the `GL_1` level quotients `X_Q` are disjoint unions of `(S¹)^{r₁+r₂−1}` indexed by an extension
of the narrow class group; `diag(1, −1)` distinguishes the raw and folded half-plane actions;
`X_{K(N)}` has `(ℤ/N)^×` components for `SO(2)` and `(ℤ/N)^×/{±1}` for `O(2)` (two and one at
`N = 3`); and a totally definite quaternion algebra has compact norm-one quotient, its
stabilizers at compact open levels are finite modulo their intersection with the central units
`F^×`, and the full stabilizers are finite over `ℚ`.

### Dependencies

Layers AA.1–AA.4; Mathlib's idele class group, unit lattice, upper half-plane action, arithmetic
subgroups, congruence subgroups and quaternion algebras; Tau Ceti's congruence subgroups and its
`G_m` and `SL_2` comparison lemmas; GlobalNumberFields, layers 4 and 6; AlgebraicTopology,
stage 6; FuchsianOrbifolds, layers 0, 1, 4 and 5; Tau Ceti's quaternion norm form and its base
change. §5.4 also uses GlobalNumberFields Layer 1; GlobalNumberFields Layer 2; GlobalNumberFields
Layer 7; ReductiveGroups Layer 6; and Tau Ceti's adelic congruence levels, `GL₂` levels over a
commutative ring, totally positive elements and ray class quotients. §5.5 uses the number-field
congruence levels of §5.2.

## Downstream consumers

Automorphic forms on reductive groups consume the adelic groups, Haar and Tamagawa measures,
quotient integration, the norm-one subgroup and the reduction theory of AA.1–AA.3; their
representation and spectral theory lie outside this roadmap. Locally symmetric spaces, Shimura
data and Shimura varieties consume the neat levels, level quotients, covering maps and Hecke
correspondences of AA.4 and the `GL_2` identification of AA.5.2, and add their own geometric
applications. The Fourier limits of AA.4.7 apply to specified compact abelian quotients.
Function-field applications consume Layer AA.0
unchanged, since it is stated for countable families of second countable locally compact groups.
The Calegari–Geraghty `GL_1` computations of AA.5.1 are the base case for the invariant `l0` in
modularity-lifting roadmaps. Within this roadmap, AA.3.4 consumes the real reduction of AA.3.2–3.3;
AA.3.6 consumes AA.3.4, AA.4.2 consumes its lattices, and AA.4.4–AA.4.5 consume
the neat levels of AA.4.3.

| Consumer | Supplied target | Consumer bridge |
|---|---|---|
| AutomorphicLFunctionsAndLocalFactors, AL.2, *gl2-newvectors* | §0.1 *local-haar-character*; §5.2 *number-field-congruence-levels*; §5.5 *local-congruence-levels* | Its local newvector `K₀` and last-row `K₁` are compared with the single-place comaps; its representation theory uses the same Haar normalization. |
| GL2AutomorphicRepresentationsAndTransfer, R16.1.3 | §0.4 *adelic-borel-structure*, *idele-haar-character*; §5.5 *local-congruence-levels* | Its local-to-adelic level comparison uses the product factors and native units topology. |
| HilbertModularVarietiesAndShimuraCurves, R18.3 | §4.2 *quaternion-norm-one-strong-approximation*; §4.4 *s-arithmetic-double-cosets* | Quaternionic components use the specified split finite place and the actual away-level stabilizers. |
| AutomorphicFormsOnReductiveGroups, §0.3 | §0.1 *linear-haar-change-of-variables*; §0.4 *adelic-borel-structure*, *idele-haar-character* and `μ_𝔸` | Integration uses the single product Borel structure and the normalized Haar measure; the additive rational fundamental domain has mass `\|d_F\|^{1/2}`. |
| ClassicalArithmeticCompletion, §§7.26, 7.44 | §1.2 *restricted-product-comparison*; §3.4 the norm-one group `SL₁(D)` of a central division algebra; §4.2 the strong approximation predicate with `G(𝔸^S) = G(F)U` for every open `U`, strong approximation for semisimple groups (`Approximation.hasStrongApproximation_of_simplyConnected`) and its absolutely almost simple case *strong-approximation-sufficiency* | §7.26 constructs the norm-one groups `SL₁(C)` of the simple components itself, for every central simple `C`, as the kernel of the reduced norm, and identifies its `SL₁(D)` with §3.4's for a central division algebra `D`; §7.44 restates the predicate and the theorem for semisimple groups, citing §4.2 as their owner, and applies strong approximation to the norm-one groups `SL₁(C)` of the components satisfying Eichler's condition, with `S` the archimedean places. Its finite-image Artin functions (§7.30) are AnalyticNumberTheoryPartI §2.18a, which §2.4 consumes. |
| KleinianGroups, Layer 3, `isDiscrete_bianchi` | §3.4 arithmetic discreteness for the integral `SL₂` level over an imaginary quadratic field | KleinianGroups identifies the integral level and the chosen complex embedding, then passes through the finite centre to its Bianchi subgroup of `PSL₂(ℂ)`. |

For this specialization take `x = 1` and the compact open level `∏_{v finite} SL₂(𝒪_v)`;
identify its rational preimage with `SL₂(𝒪_F)`. KleinianGroups uses its explicit
`ι : F →+* ℂ` to identify `F_∞` with `ℂ` and transport the archimedean subgroup topology.
It derives projective discreteness by passing through the finite centre of `SL₂(ℂ)` to
its image `bianchi F ι` in `PSL₂(ℂ)`; this adapter consumes AA.3.4 rather than giving a
second arithmetic-discreteness proof.

**Algebraic Cartan comparison for locally symmetric spaces.**
ArithmeticLocallySymmetricSpaces, ALS.0.1–0.3
owns the following downstream bridge. For a connected reductive `ℚ`-group `G`, an AA.3.7
inverse-adjoint datum induces `LocallySymmetric.IsCartanInvolution` on `G_ℝ`: its twisted real
form embeds as a closed subgroup of the unitary group of the realizing positive form.
Conversely, every real algebraic involution of `G_ℝ` satisfying that predicate admits an AA.3.7
realization with a faithful rational representation and a positive real form. The compact
subgroup on both presentations is literally `Fix(θ) ⊂ G(ℝ)`, including all its components.
For rational groups, AA.3.7 owns existence of the inverse-adjoint datum; ALS obtains its
number-field existence statement by applying this theorem to `Res_{F/ℚ} G` and the forward
comparison. The converse uses conjugacy of Cartan involutions and transports the positive form
in the same rational representation. ALS retains existence for arbitrary real groups.
[Milne], Theorem 1.16 and Example 1.17(b)–(c), p. 15; [BHC], §§1.6–1.9, pp. 489–492.
*Needs in ALS:* AA.3.7; the predicate and conjugacy API of ALS.0.1.
*Lean:* none; specified as a downstream contract in the README only.

**Checks.**
- For `GL_n`, inverse transpose with the identity form gives the compact twist `U(n)` and
  the real fixed subgroup `O(n)`, including its two components when `n ≥ 1`.
- For `SL₂`, the compact twist is `SU(2)` and both fixed subgroups are `SO(2)`.
- For `G_m`, inversion has compact twist `S¹` and fixed subgroup `{±1}`; the identity
  involution has noncompact twist `ℝ^×` and satisfies neither Cartan presentation.

The generic adelic quotient and Tamagawa-measure interfaces referenced as `TamagawaMeasures`
in IntegralLattices are supplied here by AA.1–AA.2 and the finite-volume targets of AA.3.4.
Among the downstream orthogonal applications,
GeometryOfNumbersAndQuadraticArithmetic, §3.3
owns the number-field Tamagawa theorem for `SO(Q)` in rank at least three, the orthogonal gauge
forms and their comparisons, maximal integral models and their canonical local volumes, the
adelic mass identity (its §3.3.4: for `Q` totally positive over a totally real field, the case of
*class-set-integration* (AA.4.5a) for `G = SO(Q)` and `U` the stabilizer of a lattice) and the
maximal-lattice mass formula. Its
Scope and ownership
places strong approximation for `Spin`, Eichler's theorem, mass formulas for arbitrary genera
and dyadic density formulas for arbitrary lattices, extending the maximal case, in
OrthogonalTamagawaAndLatticeMass. That consumer uses the shared inputs with their rank and
maximality hypotheses.
The finite-image Artin factors, their induction identity, Brauer continuation and leading
coefficients are owned by AnalyticNumberTheoryPartI §2.18a; AA.2.4 consumes them for the
convergence factors of the character module. These ownership assignments concern the stated generic-measure and
finite-image targets, rather than all subjects envisaged under either successor name.

## Scope and ownership

The roadmap owns:

- the shared measure theory of restricted products (Layer AA.0): the Borel structure of a
  restricted product, the convergent rescaling that absorbs non-unit local volumes, and the
  normalized Haar measures on the adeles and ideles of a number field, built on the restricted
  product `∏ʳ μ i` of Haar measures of AnalyticNumberTheoryPartII §5.3f. This layer is written for
  countable families of second countable locally compact groups so that function-field
  applications can use it unchanged;
- the adelic points of an affine algebraic `F`-group (carrying Tau Ceti's point topology),
  integral models, the restricted-product comparison, the discreteness of the rational diagonal, the
  Lie group structure and the finiteness of the component group of the archimedean points, Weil
  restriction and the concrete groups `G_a`, `G_m`, `GL_n`, unimodularity, compact open levels
  and lattice stabilizers (Layer AA.1);
- rational characters, the Harish-Chandra map `H_G`, the split component `A_G(ℝ)^0` and the
  norm-one subgroup, right-Haar quotient integration on the quotient measures of
  AnalyticNumberTheoryPartII §5.3k, rational quotient measures,
  gauge forms and the convergence factors of the character module, consuming the finite-image
  Artin L-functions of AnalyticNumberTheoryPartI §2.18a; Tamagawa measures
  and scalar transport with the Artin and discriminant supplier theorems of AA.2.4–2.5; the
  measures of top forms on smooth varieties over local fields, the Tamagawa measure of a group
  with a unipotent radical, and invariant gauge forms on homogeneous spaces, with the comparison
  of local and Tamagawa measures for a normal stabilizer (Layer AA.2);
- the generic adelic reduction theory: rational parabolics and Iwasawa integration, real Siegel
  coordinates for one fixed maximal compact, primitive `GL_n` and closed-orbit reduction, adelic
  Siegel sets, finiteness of class numbers, finite volume and compactness criteria, algebraic
  heights, cusps and the Orr–Schnell containment of subgroup Siegel sets; the Tamagawa numbers
  of `G_m` and of groups with a unipotent radical (Layer AA.3);
- weak and strong approximation with their torsor and arithmetic-closure bridges, the strong
  approximation predicate, Borel density for `S`-arithmetic subgroups and strong approximation
  for simply connected semisimple groups, neat elements
  and neat compact open levels, level quotients with their covering and fibre formulas, Hecke
  correspondences, volumes under level change, reductive abelianization, quaternion norms,
  idele classes modulo squares and Fourier limits on compact abelian groups; Ono's formula for
  the Tamagawa numbers of tori, strong approximation with respect to finite sets of places that
  need not contain the archimedean ones, and class-set integration with the mass on groups
  compact at infinity (Layer AA.4);
- the analytic identification of the `GL_2` level quotients over `ℚ` with quotients of the upper
  half-plane by congruence groups, together with its behaviour under change of level, and the
  `GL_1` and definite-quaternion checks of the centre, determinant, measure and stabilizer
  conventions (Layer AA.5).
- the local components and inclusions at a finite place, product levels with prescribed and
  hyperspecial local factors, and the double cosets of elements supported at one place (AA.1.6);
  and, for `GL₂` over a number field, the reduction maps, normality, indices and one-prime level
  changes of the adelic congruence levels, the arithmetic groups `Γ_{g,U}` and the component set
  `F_+^×\𝔸_{F,f}^×/det U` (AA.5.4).

Locally symmetric spaces, Shimura data and Shimura varieties build on the neat levels of AA.4
and add their own geometric applications. Automorphic forms on reductive groups use the adelic
groups, measures and reduction theory of this roadmap; their representation and spectral theory
lie outside it. The compact abelian Fourier results apply to a specified compact quotient;
constructing a quaternion residual quotient and identifying arithmetic torus images in it lies
outside this scope. The comparison of the `GL_2` quotients with algebraic modular curves lies
outside this roadmap. The finite-image Artin L-functions, with their local factors, their
induction identity, the one-dimensional comparison with Hecke L-functions, Brauer continuation
and the leading coefficients at one, are AnalyticNumberTheoryPartI §2.18a; this roadmap consumes
them for the convergence factors of AA.2.4.

Moved: AA.2.4 finite-image Artin functions (the local factors on inertia invariants with
arithmetic Frobenius, the induction identity at ramified places, the one-dimensional Artin–Hecke
comparison, Brauer assembly and the leading coefficient at one, formerly owned by
*convergence-factors*) → AnalyticNumberTheoryPartI §2.18a.

The shared Haar-character, congruence-level and S-arithmetic interfaces draw on the API
organization of the Imperial College London FLT project.

Mathlib supplies restricted-product carriers and topologies, finite and probability product
measures, Haar uniqueness, the modular character, fundamental-domain integration, the
Hausdorff, locally compact, second countable and open quotient of a group by a closed subgroup,
double cosets, and action groupoids. Tau Ceti supplies convolution groups of Hopf-algebra points,
their coefficient maps, concrete `GL_n` and `G_m` comparisons, algebraic centres, geometric
characters, cotangent/adjoint constructions, principal congruence subgroups of points, the Weil
restriction of affine group schemes with its point isomorphism and point homeomorphism, and the
adelic base change `𝔸_F ⊗_F E ≃ 𝔸_E`. This roadmap extends those objects rather than
defining substitutes. In particular, an algebraic equivalence does not by itself supply a
homeomorphism or an identity of pushed measures.

Algebraic structure belongs to the
[Reductive groups roadmap](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ReductiveGroups/README.md)
and to **ReductiveGroupsPartII**. ReductiveGroups supplies the finite-dimensional
comodule/tensor dictionary (layer 1), closed subgroups and quotients with affineness of `G/H` for
reductive `H` (layer 3; the closed-orbit embedding `H\G ↪ V` is derived in AA.3.3 from layers 1
and 3), character lattices of groups of multiplicative type (layer 4), the centre, derived group
and simply connected covers (layer 6), rational parabolics, Levi decompositions and relative
roots (layer 7), orbits of algebraic actions with the smoothness of orbit maps in characteristic
zero (layer 3A), and Levi complements with the filtration of a normal unipotent subgroup
(layer 6A). ReductiveGroupsPartII supplies, in RG2.0, the local analytic
chart/cotangent/Haar-Jacobian bridge specified in the supplier contracts below (the congruence
subgroups of points and the Weil restriction of affine groups are Tau Ceti's); in RG2.1, the
valuation map of the maximal split central torus at the finite places (the torus itself is
ReductiveGroups, layers 6–7); in RG2.3, reductive
integral models, hyperspecial subgroups and Lang's theorem with Hensel lifting; in RG2.4, the
local decompositions and integration, the Iwasawa decomposition `G(F_v) = K_v P(F_v)` with
`K_v ∩ P(F_v) = P(𝒪_v)` for an arbitrary parabolic and a hyperspecial `K_v`
(`iwasawa-parabolic-integral`), and the Kneser–Tits theorem over a local field
(`kneser-tits-local`), and the algebraic parabolic adjoint determinant comparison
(*parabolic-adjoint-determinant*). Quasi-splitness at almost all places (AA.4.2,
*isotropic-almost-everywhere*) is proved in this roadmap from those inputs.

The
[Global number fields roadmap](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GlobalNumberFields/README.md)
supplies places and the product formula (layer 0), weak approximation (layer 1), finite adeles
(layer 4), full adeles and the discrete rational diagonal (layer 5), additive strong
approximation and idele norm structure (layer 6), and scalar extension of adeles (layer 8).
NumberFieldArithmetic, layer 4, supplies the discriminant identities used in scalar Jacobians.
RepresentationTheory/LieGroups supplies the closed-subgroup theorem and the automatic smoothness
of continuous homomorphisms (layer 2, the Lie group structure of archimedean points in AA.1.2)
and Cartan and Iwasawa theory (layer 9); simultaneous self-adjointness of a nested chain is proved
in AA.3.3. GlobalQuadraticForms, layer 5,
supplies local and global quadratic isotropy. Chebotarev, layer 10, supplies the density input
for approximation obstructions. ClassFieldTheory supplies the global norm-index theorem
(layer 12), the cyclic Hasse norm theorem (layer 13), the local Brauer group with the global
Brauer sequence (layers 5 and 10), and the Tate–Nakayama theorem and the global class formation
(layers 0 and 11) for AA.4.1a. AnalyticNumberTheoryPartI §2.18a supplies the
finite-image Artin L-functions: local factors on inertia invariants, the induction identity at
every finite place, the one-dimensional comparison with Hecke L-functions and Brauer
continuation with the leading coefficient at one; AA assembles the convergence factors of the
character module from them (*convergence-factors*). AnalyticNumberTheoryPartII supplies the
restricted product of Haar measures (§5.3f) and the quotient measures with their two conventions
(§5.3k). The `GL₂` targets of AnalyticNumberTheoryPartII §§5.3l–5.3m and the lattice targets of
ProbabilisticAndMetricNumberTheory §§4.9a–4.9b are special cases of statements here, cited where
those statements specialise to them.
RepresentationTheory/CompactGroups,
layer 5, supplies compact abelian Fourier theory, and its layer 0 supplies the Haar probability
measure of a compact group; on a compact open factor `B_i` it is the restriction of a local Haar
measure normalized as in AA.0. AlgebraicTopology, stages 5–6, supplies the integral cohomology
of products of circles. LocalFieldsRamification, layers 0 (valuations) and 1 (residue units), supplies the local-field
input for the distance of `p`-adic roots of unity from one (AA.4.3). SmoothRepresentationsOfLocalGroups supplies ring-valued Haar measures (SR.1.1);
the arbitrary-characteristic local modulus is supplied by RG2.4,
`LocalIntegration.modularCharacter_eq_adjointModulus`. IntegralLattices, 2F–2G, supplies
Minkowski reduction for integral lattices. The
[Fuchsian orbifolds roadmap](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/FuchsianOrbifolds/README.md)
supplies the coarse quotient Riemann surface `Γ\ℍ` of a Fuchsian group (layers 0–1), its cusp
compactification and the maps induced by conjugation and finite-index inclusions (layer 4), and
degree theory for finite holomorphic maps (layer 5); AA.5 identifies the `GL_2` components with
these quotients for its congruence groups.

Tau Ceti already provides the topological splitting of finitely many factors of a restricted
product (`awayDecomposition`, module `Topology/Algebra/RestrictedProduct/Away/Decomposition`) and
the homeomorphism of the infinite adeles with the mixed space
(`InfiniteAdeleRing.homeomorphMixedSpace`, module `NumberTheory/NumberField/Global/Adeles/Basic`);
AA.0 consumes both and adds only their measure clauses. The
[restricted-products roadmap](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/Completed/RestrictedProducts/README.md)
specifies the completed topological interfaces; the pinned declarations and their measure
extensions are listed below.

The supplier contracts include positive convergent products of reals with summable error: Mathlib
`Real.multipliable_one_add_of_summable`, `Real.rexp_tsum_eq_tprod` and
`Multipliable.tprod_mul_tprod_compl` (the product over a set times the product over its
complement, under multipliability of both restrictions, in a commutative topological monoid: the
multiplicative reals are not a group, so the group-valued splitting lemma over a finite set does
not apply to them). The extension to factor masses that are only summably close
to one is this roadmap's deduction from these lemmas; AnalyticNumberTheoryPartII §5.3f supplies
the normalized product of local Haar measures on boxes whose almost-all factors have mass one.
The point topology on `WithConv (H →ₐ[F] R)` for every topological `F`-algebra `R`, its
topological-group structure, its Hausdorff, second-countable and locally compact instances (the
last two for finite-type `H`) and its functoriality are Tau Ceti's (`TauCeti.PointTopology`,
listed in the supplier table); at `R = 𝔸_F, 𝔸_{F,f}, F_∞, F_v` they make the adelic, finite
adelic, archimedean and local points of a finite-type group second countable, locally compact,
Hausdorff topological groups ([Borel], §1.2, p. 7), the coefficient rings being second countable
by Tau Ceti `TauCeti.instSecondCountableTopologyOfIsNonarchimedeanLocalField` for `F_v` and by
AA.0.4 *adelic-borel-structure* for `𝔸_F`, `𝔸_{F,f}` and `F_∞`. Integral points of a model are
compact open in `G(F_v)`: Tau Ceti
`TauCeti.PointTopology.isOpenEmbedding_mapValue_integer` and
`TauCeti.PointTopology.isCompact_range_mapValue_integer` at the local field `F_v`, whose integer
ring is `𝒪_v` by `IsDedekindDomain.HeightOneSpectrum.integer_eq_adicCompletionIntegers`. Closed
subgroups give closed embeddings of adelic points, and `(G × G′)(𝔸_F) ≃ G(𝔸_F) × G′(𝔸_F)`:
Tau Ceti `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective` and
`TauCeti.PointTopology.tensorProductHomeomorph` (for every T1, respectively every topological,
coefficient ring), with Tau Ceti `quotientPointsSubgroup` and
`TauCeti.AffineGroup.Product.pointsMulEquiv` — the closed-subgroup statement is [Conrad],
Proposition 2.1, p. 2, with Tau Ceti `TauCeti.CommHopfAlgCat.quotientPointsSubgroup` and
`NumberField.AdeleRing.instT2Space`, the closed-image clause being [Conrad], Example 2.3, p. 3;
the product statement is [Conrad], Proposition 2.1, proof, p. 2, with
`TauCeti.AffineGroup.Product.pointsMulEquiv`.
Volumes of commensurable compact open subgroups, `μ(U)/μ(U′) = [U : U ∩ U′]/[U′ : U ∩ U′]`
([Borel], §1.7, p. 8): SmoothRepresentationsOfLocalGroups, SR.1.1 (ring-valued Haar measures) and
Mathlib `MeasureTheory.Subgroup.index_mul_measure`, applied with AA.1.5 and
AnalyticNumberTheoryPartII §5.3f. A division ring has no unipotent unit other than `1`
([Milne], §3, Example 3.4, p. 34, in the setting of Mathlib `QuaternionAlgebra`): Mathlib
`IsNilpotent.eq_zero`. The `GL_1` class number, `F^×\𝔸_{F,f}^×/Ô^× ≃ Cl(𝒪_F)` ([Borel],
Proposition 2.2, p. 11, with Mathlib `NumberField.classNumber`): Tau Ceti
`IsDedekindDomain.FiniteAdeleRing.quotientEquivClassGroup` (with `integralUnits`), also
GlobalNumberFields, layer 4, consumed through AA.1.4 and AA.3.4.

The following Tau Ceti and roadmap statements are the local or algebraic halves of targets that
remain here, which add only the adelic or measure clause: `restrictedProductCongr` and
`restrictedProductCongrRight` with their continuity (AA.0.3); Tau Ceti's point topology with its
local compactness and functoriality, `TauCeti.CommHopfAlgCat.centerPointsSubgroup_eq_center`, and
the `G_a`, `G_m`, `GL_n` homeomorphisms `TauCeti.PointTopology.polynomialHomeomorph`,
`TauCeti.MultiplicativeGroup.pointsContinuousMulEquiv` and
`TauCeti.GeneralLinear.pointsContinuousMulEquiv`, at `R = 𝔸_F` (AA.1); Tau Ceti's Weil-restriction
point isomorphism `TauCeti.Algebra.WeilRestriction.pointsMulEquiv` and point homeomorphism
`TauCeti.Algebra.WeilRestriction.homHomeomorph` with the adelic base change
`TauCeti.GlobalNumberFields.adeleBaseChangeEquiv` (AA.1.4); Tau Ceti's principal congruence
subgroups `TauCeti.HopfAlgebra.congruenceSubgroup` with their membership, monotonicity, coefficient
functoriality and openness (§5.2, §5.5); local unimodularity and the local Iwasawa factorization
and integration formula of RG2.4.4 (§1.5, §3.1); the modulus character of a local parabolic,
RG2.4 `LocalIntegration.modularCharacter_eq_adjointModulus` (§2.2); Mathlib's `QuotientGroup` instances and
`inducedMeasure` for normal subgroups, and `QuotientGroup.integral_eq_integral_automorphize` for
discrete ones (AA.2.2–AA.2.3); Tau Ceti `exists_isFundamentalDomain_of_properlyDiscontinuousSMul`
(AA.2.3); Minkowski reduction for integral lattices, IntegralLattices 2F–2G (AA.3.2); the local
Kneser–Tits input of RG2.4.4 (AA.4.2); Tau Ceti `log_unitFiltration_injective` (AA.4.3); Tau Ceti
`DoubleCoset.quotientMapOfLELeft`, `cosetToOrbitRelMapFiber_surjective`,
`finite_fiber_orbitRel_map_of_isFiniteRelIndex` and `HeckeCoset.degree_eq_relIndex`
(AA.4.4–AA.4.5); `IdeleClassGroup.isCompact_normOne`, `ideleClassNorm_surjective`,
`unitsCongruenceSubgroup_finiteIndex`, Mathlib `isPretransitiveGL2R` and FuchsianOrbifolds
layer 4 (AA.5). Tau Ceti's `ideleNorm`, `ratFundamentalDomain`, `weakApproximation_denseRange`
and `FiniteAdeleRing.denseRange_algebraMap` are the idele norm, the fundamental domain
`[0,1) × ∏ ℤ_p` and the `G_a` cases of approximation used above.

## Exact supplier contracts

| Object | Exact supplier and file | Use here |
|---|---|---|
| Relative roots and weights | RG2.1 targets `AlgebraicRelativeRoots.Character`, `.Root`, `.weightSpace`; `ReductiveGroupsPartII/README.md` | Shared algebraic carriers extending ReductiveGroups layer 7; AA adds reduction data. The local modulus is RG2.4 `LocalIntegration.modularCharacter_eq_adjointModulus`, `ReductiveGroupsPartII/Suggested.lean`. |
| Geometric torsors and classes | SchemeAndStackFoundations, §§1.13, 1.15, 2.3: `GroupSpace.ofGroupScheme` (§1.13); `Torsor.baseChange`, `Torsor.trivial_iff_section`, `Torsor.hom_isIso`, `torsorRepresentability`, `torsorClasses G := NonabelianH1 (fppfTopology.over S) h_G`, `torsorClasses.mk`, `torsorClasses.mk_eq_base_iff`, `torsorClasses.surjective_mk` (§1.15); `NonabelianH1` (§2.3). Its `Suggested.lean` states `Groups.Torsor.trivial_iff_section` and `Groups.torsorRepresentability`; the other names are targets of its README | AA.4.1 owns the affine coordinate comparison, its naturality and the class-set Hasse statement; no second geometric torsor owner. |
| Finite-image Artin L-functions | AnalyticNumberTheoryPartI §2.18a, specified in its README without a Lean statement: the local factors `L_v(ρ,s)` on inertia invariants with arithmetic Frobenius, the induction identity at every finite place including the ramified ones, the one-dimensional comparison with presented Hecke L-functions, and Brauer continuation with order `dim V^G` and a nonzero leading coefficient at one, positive for representations realized over `ℚ` | The character-module factors and leading coefficient of *convergence-factors*, the Artin product formula for `τ_G` and its transport under restriction of scalars (AA.2.5). |
| Linear Haar scaling | MassFormula, Layer 2 | One generic DVR lattice-index theorem (`q^length`) and linear Haar image law `μ(M A)=\|det M\| μ(A)`; arbitrary measurable sets require regular Haar measure. AA constructs gauge measures using RG2.0's nonlinear charts and change of variables; gauge forms, scalar-restriction Jacobians and the global discriminant assembly belong to AA. |
| Rational tuple heights | [DiophantineApproximationAndTranscendence, §2.5](../DiophantineApproximationAndTranscendence/README.md#25-absolute-twisted-heights-and-subspace-weights), **Relative Euclidean projective normalization**: its targets `height2`, `arakelovMulHeight` and `arakelovMulHeight_eq_height2` on tuples indexed by a finite type, and `height2_baseExtension` with the relative extension-power transport. This roadmap is the sole supplier; no tuple height is pinned in Tau Ceti. | The relative finite-sup/archimedean-`ℓ²` projective height of the entry tuple of `(ρ(g),ρ(g)⁻¹)` agrees with the adelic height of AA.3.5 (*adelic-height*) on rational points. Its value on the empty tuple is one. AA retains the adelic extension, properness, compact-translation estimates and quantitative counting. |
| Restricted products of Haar measures | AnalyticNumberTheoryPartII §5.3f: `TauCetiRoadmap.AnalyticNumberTheoryPartII.exists_unique_restrictedAddHaar`; `AnalyticNumberTheoryPartII/Suggested.lean` | The measure `∏ʳ μ i` of AA.0.2 with its box formula, its restriction to the level subgroups `U_S` and its Haar property, in the multiplicative and the additive form (the Lean statement there is additive). AA.0 adds the Borel structure, right invariance, the convergent rescaling and the adelic and idelic normalizations. |
| Quotient measures | AnalyticNumberTheoryPartII §5.3k: `TauCetiRoadmap.AnalyticNumberTheoryPartII.exists_unique_quotientMeasure`; `AnalyticNumberTheoryPartII/Suggested.lean` | Weil's quotient measure on `H\G` for right Haar measures with matching modular characters, its extension to nonnegative Borel and to integrable functions, its scaling and composition in stages, and the inversion between the left and right conventions for countable discrete subgroups of unimodular groups. AA.2.2 adds uniqueness among all invariant Radon measures; AA.2.3 applies the measure to rational and central quotients. |
| Homogeneous quotient topology | `t2Space_quotient_mulAction_of_properSMul`, `Mathlib/Topology/Algebra/ProperAction/Basic.lean`, the left multiplication action of a closed subgroup being proper by instance inference from the same file; `IsOpenQuotientMap.locallyCompactSpace`, `Mathlib/Topology/Compactness/LocallyCompact.lean`; `MulAction.isOpenQuotientMap_quotientMk`, `isOpenMap_quotient_mk'_mul`, `ContinuousConstSMul.secondCountableTopology`, `Mathlib/Topology/Algebra/ConstMulAction.lean` | For a closed subgroup `H` of a second countable locally compact Hausdorff group `G`, the orbit space `MulAction.orbitRel.Quotient H G` of left multiplication is Hausdorff, locally compact and second countable, and the projection is an open quotient map. AA.2.2 adds the lifting of compact sets and the quotient measures. |
| Trace discriminants and lattice indices | `NumberField.discr_eq_of_integralBasis`, `TauCeti/NumberTheory/NumberField/Discriminant/OfIntegralBasis.lean`; `Algebra.discr_of_matrix_vecMul`, `Mathlib/RingTheory/Discriminant.lean`; `AddSubgroup.index_eq_natAbs_det`, `Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean` | The local lattice covolumes and archimedean determinants in AA.2.5. |
| Scheme centralizers, normalizers and character evaluation | RG2.1 targets `BruhatTits.GeometricRoots.characterValue`, `BruhatTits.GeometricRoots.characterValue_coe`, `centralizer`, `normalizer`, `centralizerIdeal`, `centralizerIdeal_points_iff`; `TauCetiRoadmap/ReductiveGroupsPartII/README.md` | AA.3.1 spells the same contracts on the unbundled coordinate algebra `H` and the pinned `quotientPointsSubgroup`. The root-ray helper additionally accepts non-root characters and uses the pinned dynamic contraction subgroups. |
| Arithmetic level carrier | `TauCetiRoadmap.AdelicAlgebraicGroups.Reduction.levelArithmetic`; `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` | `Neat.IsNeatLevel` is stated through it; the arithmetic discreteness, neatness and component results consume the same subgroup. |
| Algebraically closed central-simple splitting | Mathlib `IsSimpleRing.exists_algEquiv_matrix_of_isAlgClosed`, `Mathlib/RingTheory/SimpleModule/IsAlgClosed.lean`; `Algebra.IsCentral`, `Mathlib/Algebra/Central/Defs.lean`; `Module.Basis.baseChange`, `Mathlib/LinearAlgebra/TensorProduct/Basis.lean`. | The `SL₁(D)` target of AA.3.4 uses this matrix splitting and the extended regular basis; its reduced-norm-one Hopf ideal and compact arithmetic quotients are the additional targets. |
| Semialgebraic sets | `TauCeti.IsSemialgebraic`, `TauCeti.isSemialgebraic_def`; `TauCeti/Geometry/RealAlgebraic/Semialgebraic/Basic.lean` | AA.3.2 uses this exact polynomial set algebra on matrix-entry coordinates; the new assertions concern the horospherical graph, windows and reduced forms. |
| Adjoint weight spaces | `Derivation.adjointWeightSpace`, `Derivation.mem_adjointWeightSpace_iff_universalPointAction`, `Derivation.isInternal_adjointWeightSpace`; `TauCeti/Algebra/AlgebraicGroup/Tangent/RootSpace.lean` | The relative weight spaces of AA.3.1 instead realize the geometric weight space inside counit derivations for a Hopf-ideal split torus; the supplier uses the cotangent dual and a specified split-torus coordinate map. |
| Derived subgroup | `TauCeti.CommHopfAlgCat.derivedDefiningIdeal`; `TauCeti/Algebra/AlgebraicGroup/Derived/Basic.lean`; RG2.1 tests `ZExtension.derivedIdeal_gl_n`, `ZExtension.derivedIdeal_sl_n`, `TauCetiRoadmap/ReductiveGroupsPartII/README.md` | The anisotropy criterion of AA.3.4 specifies the derived Hopf ideal by this universal property (largest ideal killed by every algebra-valued commutator) and tests all rational cocharacters; no independent derived-subgroup definition. |
| Geometric identity component | `TauCeti.HopfAlgebra.identityComponentHopfIdeal`; `TauCeti/Algebra/AlgebraicGroup/Connected/Comultiplication.lean` | This supplier assumes an algebraically closed field. The finite-volume criterion of AA.3.4 gives the number-field descent by the largest geometrically connected closed subgroup; the disconnected case of that criterion uses its ideal. |
| Constant-form matrix subgroup | `TauCeti.ConstantForm.definingHopfIdeal`, `TauCeti.ConstantForm.mem_definingPointsSubgroup_iff`; `TauCeti/Algebra/AlgebraicGroup/ConstantForm/Basic.lean` | The twisted orthogonal group of AA.3.7 is the determinant-one restriction of this equation for its explicit rational form; it does not define another general orthogonal-group construction. |
| Connected reductivity | `TauCeti.reductiveCommHopfAlgProperty`; `TauCeti/Algebra/AlgebraicGroup/Reductive/Basic.lean` | The reductive groups with finite component groups of AA.3.3 drop connectedness in characteristic zero for the Borel–Harish-Chandra statements. |
| Homogeneous quotient sheaf | `CommHopfAlgCat.fppfHomogeneousQuotient`; `TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/Homogeneous/Basic.lean` | The affine quotients of AA.3.3 add an affine faithfully flat realization with exact scheme fibres. Inversion identifies the supplier’s `G/H` convention with `H\G` here. |
| Point topology | `TauCeti.PointTopology.instTopologicalSpaceWithConv`, `TauCeti.PointTopology.continuous_eval_ofConv`, `TauCeti.PointTopology.continuous_withConv_iff`, `TauCeti.PointTopology.isTopologicalGroup`, `AlgHom.continuous_mapValue`, `BialgHom.continuous_mapDomain`, `TauCeti.PointTopology.instT2SpaceWithConv`, `TauCeti.PointTopology.instSecondCountableTopologyWithConv`, `TauCeti.PointTopology.instLocallyCompactSpaceWithConv`, `TauCeti.PointTopology.locallyCompactSpace_of_finiteType`, `TauCeti.PointTopology.isClosedEmbedding_eval_generators`, `TauCeti.PointTopology.isClosedEmbedding_comap_of_surjective`, `TauCeti.PointTopology.tensorProductHomeomorph`, `TauCeti.PointTopology.isOpenEmbedding_mapValue_integer`, `TauCeti.PointTopology.isCompact_range_mapValue_integer`; `TauCeti/Topology/Algebra/PointTopology/{Basic,Functoriality,Group,Separation,IntegralPoints}.lean` | The topology of AA.1.1 on `G(R)` for `R = 𝔸_F, 𝔸_{F,f}, F_∞, F_v`: the coarsest topology making every evaluation `x ↦ x(h)` continuous, induced from `R^H`. Coefficient maps along continuous algebra maps are continuous homomorphisms; the Hausdorff instance needs `R` Hausdorff, second countability needs `R` second countable and `H` of finite type, local compactness needs `R` locally compact and T1 and `H` of finite type. `Suggested.lean` uses this instance; AA adds the restricted-product comparison and the adelic clauses. |
| Concrete point homeomorphisms | `TauCeti.PointTopology.polynomialHomeomorph`; `TauCeti/Topology/Algebra/PointTopology/Basic.lean`. `TauCeti.MultiplicativeGroup.pointsContinuousMulEquiv`; `TauCeti/Algebra/AlgebraicGroup/MultiplicativeGroup/Topology.lean`. `TauCeti.GeneralLinear.pointsContinuousMulEquiv`; `TauCeti/Algebra/AlgebraicGroup/GeneralLinear/Topology.lean` | The topological identifications of `G_a(R)` with `R`, of `G_m(R)` with `Rˣ` and of `GL_n(R)` with `GL (Fin n) R`, each unit group carrying the topology induced by `g ↦ (g, g⁻¹)`, at `R = 𝔸_F` in AA.1.4; AA adds the diagonal and restricted-product clauses. |
| Weil restriction | `TauCeti.Algebra.WeilRestriction`, `TauCeti.Algebra.WeilRestriction.homEquiv`; `TauCeti/RingTheory/WeilRestriction/Basic.lean`. `TauCeti.Algebra.WeilRestriction.instHopfAlgebra`, `TauCeti.Algebra.WeilRestriction.pointsMulEquiv`, `TauCeti.Algebra.WeilRestriction.pointsMulEquiv_naturality`, `TauCeti.Algebra.WeilRestriction.mapBialgHom`, `TauCeti.Algebra.WeilRestriction.pointsMulEquiv_mapDomain_mapBialgHom`; `TauCeti/Algebra/HopfAlgebra/WeilRestriction.lean`. `TauCeti.Algebra.WeilRestriction.compAlgEquiv`, `TauCeti.Algebra.WeilRestriction.homEquiv_compAlgEquiv`; `TauCeti/RingTheory/WeilRestriction/Composition.lean`. `TauCeti.Algebra.WeilRestriction.homHomeomorph`; `TauCeti/Topology/Algebra/PointTopology/WeilRestriction.lean` | `Res_{E/F}` of a finitely presented Hopf `E`-algebra along a finite projective `F → E`: the Hopf structure for which `(Res G)(T) ≃* G(E ⊗_F T)` is a group isomorphism natural in `T` and in `G`, the tower isomorphism `Res_{E/F} Res_{L/E} ≃ Res_{L/F}` fixed by its effect on points, and the point homeomorphism when `E ⊗_F T` carries its `T`-module topology. AA.1.4 adds the adelic comparison `exists_weilRestriction_adelicPointsEquiv`, its local factors and its integral clauses. |
| Adelic base change | `TauCeti.GlobalNumberFields.adeleBaseChangeAlgEquiv`, `TauCeti.GlobalNumberFields.adeleBaseChangeEquiv`, `TauCeti.GlobalNumberFields.adeleBaseChangeEquiv_tower`; `TauCeti/NumberTheory/NumberField/Global/Adeles/BaseChange.lean` | The `𝔸_F`-algebra isomorphism `𝔸_F ⊗_F E ≃ 𝔸_E`, a homeomorphism for the `𝔸_F`-module topology on the source, and its compatibility with towers: the coefficient half of AA.1.4. |
| Congruence subgroups | `TauCeti.HopfAlgebra.congruenceSubgroup`, `TauCeti.HopfAlgebra.mem_congruenceSubgroup_iff`, `TauCeti.HopfAlgebra.congruenceSubgroup_mono`, `TauCeti.HopfAlgebra.congruenceSubgroup_top`, `TauCeti.HopfAlgebra.congruenceSubgroup_bot`, `TauCeti.HopfAlgebra.congruenceSubgroup_le_comap_mapValue`; `TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Basic.lean`. `TauCeti.HopfAlgebra.isOpen_congruenceSubgroup`, `TauCeti.HopfAlgebra.hasBasis_nhds_one_congruenceSubgroup`; `TauCeti/Algebra/AlgebraicGroup/CongruenceSubgroup/Topology.lean`. `TauCeti.GeneralLinear.mem_congruenceSubgroup_iff`; `TauCeti/Algebra/AlgebraicGroup/GeneralLinear/CongruenceSubgroup.lean`. `IsDedekindDomain.FiniteAdeleRing.integralAdeles`, `IsDedekindDomain.FiniteAdeleRing.isOpen_integralAdeles`, `IsDedekindDomain.FiniteAdeleRing.isCompact_integralAdeles`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Basic.lean` | The kernel `G(R)_I` of reduction `G(R) → G(R/I)` for an ideal `I` of any commutative coefficient ring `R`: membership tested against the identity point, monotone in `I`, all of `G(R)` at `I = R` and trivial at `I = 0`, carried along coefficient maps sending `I` into `J`, open for an open level and finite-type `H`, and entrywise for `GL_n`. §5.2 takes `R = Ô_F` (the integral finite adeles) and `I = NÔ_F` and adds `K₀(N)`, `K₁(N)` and the completed-ideal comparison; §5.5 adds the local product formulas. |
| Matrix points | `TauCeti.GeneralLinear.pointsMulEquiv`, `BialgHom.mapDomain`; `TauCeti/Algebra/AlgebraicGroup/GeneralLinear/FunctorOfPoints.lean`, `TauCeti/Algebra/AlgebraicGroup/Hopf/Map.lean` | The matrix points of a rational representation in AA.3.3 are their composition for a specified coordinate representation, not a separate point construction. |
| Quaternion reduced norm | `QuaternionAlgebra.normForm`, `QuaternionAlgebra.normForm_apply`, `QuaternionAlgebra.normForm_mul`; `TauCeti/Algebra/Quaternion/NormForm.lean`. `QuaternionAlgebra.normForm_eq_of_algEquiv`; `TauCeti/Algebra/Quaternion/AlgEquiv.lean`. `TauCeti.QuaternionAlgebra.baseChange`; `TauCeti/Algebra/Quaternion/BaseChange.lean` | The norm-image theorems use this quadratic form directly. For a presentation `D ≃ ℍ[F,a,b]` and a commutative `F`-algebra `A`, the unit norm `Nrd_A : (D ⊗[F] A)^× → A^×` is `normForm` over `A` transported along `baseChange`; it is multiplicative by `normForm_mul` and independent of the presentation by `normForm_eq_of_algEquiv`, since `2` is invertible in `F`. AA.4.6 (*quaternion-norm-images*) owns its naturality in `A` and the determinant comparison under a splitting. |
| Idele norm | `TauCeti.GlobalNumberFields.ideleNorm`, `TauCeti.GlobalNumberFields.continuous_ideleNorm`, `TauCeti.GlobalNumberFields.ideleNorm_unitEmbedding`; `TauCeti/NumberTheory/NumberField/Global/Ideles/Norm/Basic.lean` | `H_G` takes the real logarithm of this norm; multiplicativity and positivity come from the supplier's homomorphism into positive units. |
| Compact norm-one idele classes | `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne`; `TauCeti/NumberTheory/NumberField/Global/Ideles/Norm/Compact.lean` | Supplies the compactness assertion in Layer 5 directly. |
| Finite-factor decomposition | `TauCeti.awayDecomposition`, `TauCeti.continuous_awayDecomposition`, `TauCeti.continuous_awayDecomposition_symm`; `TauCeti/Topology/Algebra/RestrictedProduct/Away/Decomposition.lean` | The finite splitting of AA.0.3 and AA.1.2 bundles these as a topological group equivalence on finset-indexed factors; the new assertion is measure compatibility. |
| Restricted-product coordinate maps | `TauCeti.restrictedProductCongr_apply`; `TauCeti/Topology/Algebra/RestrictedProduct/Congr/Basic.lean`. `TauCeti.awayDecomposition_fst`, `TauCeti.awayDecomposition_snd`, `TauCeti.awayDecomposition_symm_apply_of_mem`, `TauCeti.awayDecomposition_symm_apply_of_notMem`; `TauCeti/Topology/Algebra/RestrictedProduct/Away/Decomposition.lean` | Supply the coordinate formulas of the bundled topological equivalences. |
| Modular character under conjugation | `MeasureTheory.Measure.modularCharacter`; `Mathlib/MeasureTheory/Group/ModularCharacter.lean`, with `map_mul` and `map_inv` | Its commutative codomain makes conjugation invariance a general homomorphism identity. |
| Measurable fundamental domains | `MeasureTheory.Measure.exists_isFundamentalDomain_of_properlyDiscontinuousSMul`; `TauCeti/MeasureTheory/Group/ProperlyDiscontinuous.lean` | Apply to the countable discrete rational subgroup acting freely by translation; its Borel domain supplies the existence statement directly. |
| Right translation of Haar measure | `MeasureTheory.Measure.quasiMeasurePreserving_mul_right_of_regular`, `MeasureTheory.Measure.measure_preimage_mul_right_eq_modularCharacter_mul_of_regular`; `TauCeti/MeasureTheory/Group/ModularCharacter.lean`. `MeasureTheory.IsFundamentalDomain.measure_ne_zero`, `MeasureTheory.IsFundamentalDomain.image_of_equiv`, `MeasureTheory.IsFundamentalDomain.measure_eq`, `MeasureTheory.IsFundamentalDomain.measure_eq_tsum`; `Mathlib/MeasureTheory/Group/FundamentalDomain.lean` | For a regular left Haar measure `μ`, right translation by `g` preserves null sets and satisfies `μ(S g⁻¹) = Δ(g) μ(S)` for every set `S`; a fundamental domain of a countable group acting with an invariant measure has nonzero measure, its images under commuting quasi-measure-preserving bijections are fundamental domains, any two have equal measure, and `μ(K) = Σ_g μ(gK ∩ D)` for a fundamental domain `D` and every set `K`. AA.2.3 (*finite-covolume-unimodular*) combines these. |
| Exponential tail integral | `integral_exp_mul_Ioi`; `Mathlib/Analysis/SpecialFunctions/ImproperIntegrals.lean` | Finite-product integration gives the relative-chamber integral. |
| Change of double-coset level | `DoubleCoset.quotientMapOfLELeft`; `TauCeti/GroupTheory/DoubleCoset/Map.lean` | The level map here changes the right subgroup; its defining equation sends the class of `g` to the class of the same `g`. |
| Adelic points at one finite place | `TauCeti.AdelicPoints.finiteLocalProjection` with its continuity lemma `continuous_finiteLocalProjection` of the same namespace; `TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Basic.lean`. `TauCeti.AdelicPoints.FiniteAwayPoints`, `TauCeti.AdelicPoints.finiteAwayContinuousMulEquiv`; `TauCeti/NumberTheory/NumberField/Global/AdelicPoints/Away.lean` | The component `p_v : G(𝔸_{F,f}) → G(F_v)` and, at `S = {v}`, the splitting `G(𝔸_{F,f}) ≃ₜ* G(F_v) × G(𝔸_{F,f}^v)` into the component at `v` and the restriction away from `v`. AA.1.6 adds the inclusion `ι_v`, the identity extension onto `ker p_v`, extensionality over the finite places and product levels. |
| Single-index maps of restricted products | Mathlib `RestrictedProduct.evalMonoidHom`, `RestrictedProduct.mulSingleMonoidHom`; `Mathlib/Topology/Algebra/RestrictedProduct/Basic.lean`. `Subgroup.eventually_comap_mulSingle_eq_and_map_eval_eq`; `TauCeti/Topology/Algebra/RestrictedProduct/ProductLevel.lean` | Under *restricted-product-comparison* the first two are `p_v` and `ι_v` of AA.1.6. A compact open subgroup of a restricted product of groups with open reference subgroups has inverse image along `mulSingleMonoidHom` and image along `evalMonoidHom` equal to the reference subgroup at almost every index; AA.1.6 transports this to product levels of `G(𝔸_{F,f})`. |
| Matrices at one finite place | `IsDedekindDomain.FiniteAdeleRing.proj`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Place.lean`. `IsDedekindDomain.FiniteAdeleRing.ofAdicCompletionGL`, `IsDedekindDomain.FiniteAdeleRing.map_proj_ofAdicCompletionGL_self`, `IsDedekindDomain.FiniteAdeleRing.map_proj_ofAdicCompletionGL_of_ne`, `IsDedekindDomain.FiniteAdeleRing.range_ofAdicCompletionGL`, `IsDedekindDomain.FiniteAdeleRing.continuous_ofAdicCompletionGL`, `IsDedekindDomain.FiniteAdeleRing.commute_of_forall_map_proj_eq_one_or`, `IsDedekindDomain.FiniteAdeleRing.generalLinearGroup_ext`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/GeneralLinearGroup.lean` | The element of `GL_n(𝔸_{F,f})` with component `g` at `v` and `1` elsewhere, with its components, range, continuity and commutation, and extensionality in `GL_n(𝔸_{F,f})`: the `GL_n` case of AA.1.6, which identifies it with `ι_v` under the matrix comparison of AA.1.4. |
| Hyperspecial subgroups | `TauCeti.IntegralModel.SmoothModel`; `TauCeti/Algebra/AlgebraicGroup/IntegralModel/Basic.lean`. `TauCeti.IntegralModel.IsHyperspecialSubgroup`; `TauCeti/Algebra/AlgebraicGroup/IntegralModel/Reductive.lean`. `TauCeti.IntegralModel.SmoothModel.isHyperspecialSubgroup_generalLinear`; `TauCeti/Algebra/AlgebraicGroup/IntegralModel/GeneralLinear.lean` | Smooth affine models over a local ring `O` of an affine group over `K`, the integral points of a model with connected reductive generic and special fibres (the predicate of ReductiveGroupsPartII §RG2.3.1), and `GL_n(O)` among them. AA.1.6 takes `O = 𝒪_v`, `K = F_v` and adds the hyperspecial local factors of adelic levels. |
| Hecke cosets along a subgroup intersection | `DoubleCoset.decompQuotientEquivOfInf`; `TauCeti/NumberTheory/HeckeRing/Basic.lean`. `HeckeCoset.map_bijective_of_inf`; `TauCeti/NumberTheory/HeckeRing/Map/SubgroupExtension.lean` | For `H = H′ ⊓ P`, `g ∈ P` and `H` meeting every left coset of `H′ ∩ gH′g⁻¹` in `H′`, the left cosets in `HgH` and in `H′gH′` correspond, and the double cosets `HgH`, `g ∈ P`, correspond bijectively to the double cosets `H′gH′`. AA.1.6 applies them with `H′ = U` and `P = ι_v(G(F_v))`. |
| Adelic congruence levels over a number field | `IsDedekindDomain.FiniteAdeleRing.principalLevel`, `IsDedekindDomain.FiniteAdeleRing.level1`, `IsDedekindDomain.FiniteAdeleRing.level0`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel.lean`. `IsDedekindDomain.FiniteAdeleRing.map_det_level0`, `IsDedekindDomain.FiniteAdeleRing.map_det_level1`, `IsDedekindDomain.FiniteAdeleRing.map_det_principalLevel`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel/Determinant.lean`. `IsDedekindDomain.FiniteAdeleRing.hasBasis_nhds_one_principalLevel`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CongruenceLevel/NhdsBasis.lean`. `IsDedekindDomain.FiniteAdeleRing.integralGL`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/IntegralGL.lean`. `IsDedekindDomain.FiniteAdeleRing.quotientEquivQuotientCompletedIdeal`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/CompletedIdeal.lean`. `TauCeti.map_det_le_integralUnits_of_isCompact`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/Topology.lean`. `IsDedekindDomain.FiniteAdeleRing.toFractionalIdeal`, `IsDedekindDomain.FiniteAdeleRing.comap_unitEmbedding_integralUnits`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/ClassGroup.lean`. `TauCeti.finiteAdelicRowStabilizer`; `TauCeti/RingTheory/DedekindDomain/FiniteAdeleRing/RowStabilizer.lean` | The levels `K(N) ≤ K₁(N) ≤ K₀(N)` of AA.5.2 as images of subgroups of `GL₂(Ô_F)`, their determinants `Ô_F^×` and `Ô_F^×(N)`, the neighbourhood basis of the `K(M)`, the isomorphism `𝒪_F/N ≃ Ô_F/NÔ_F`, the determinants of compact subgroups, the fractional ideal of a finite idele, `F^× ∩ Ô_F^× = 𝒪_F^×`, and the stabilizer of `Ô_F ⊕ 𝔱Ô_F`. AA.5.4 adds reduction, normality, indices, one-prime level changes, the arithmetic groups `Γ_{g,U}` and the component sets. |
| `GL₂` levels over a commutative ring | `TauCeti.GL2K0`, `TauCeti.GL2K1`, `TauCeti.GL2K0.lowerRight`, `TauCeti.GL2K0.lowerRight_surjective`, `TauCeti.GL2K1.subgroupOf_GL2K0`, `TauCeti.GL2K0.rightCosetEquiv`; `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level.lean`. `TauCeti.GL2K0.index_eq_card`; `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Index.lean`. `TauCeti.GL2K0.index_eq_prod_absNorm_pow_mul`; `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DedekindDomain.lean`. `TauCeti.GL2K0.index_maximalIdeal_pow`; `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Index/Local.lean`. `TauCeti.diagGL_mul_map_mul_inv_mem_map_GL2K0_iff`, `TauCeti.diagGL_mul_map_mul_inv_mem_map_GL2K1_iff`, `TauCeti.GL2K0.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep`; `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/DoubleCoset.lean`. `TauCeti.doubleCoset_diagGL_eq_iUnion_rightCoset_lowerTriRep_union_rightCoset`; `TauCeti/NumberTheory/HeckeRing/GLn/LowerTriCosets.lean`. `TauCeti.Gamma0Component`; `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Congruence/Level/Component.lean` | The levels `K₁(I) ≤ K₀(I)` of `GL₂(A)` for an ideal `I` of a commutative ring `A`: the lower-right character with kernel `K₁(I)`, the right cosets of `K₀(I)` as `ℙ¹(A/I)` and the index formulas; conjugation by `diag(ϖ, 1)` and the right-coset decompositions of its double cosets over a local field; and the groups `Γ₀(𝔫, 𝔞) ≤ GL₂(K)`. AA.5.4 transports them to the adelic levels and to the arithmetic groups `Γ_{g,U}`. |
| Totally positive elements and `GL₂(F)^+` | `NumberField.totallyPositiveUnits`, `NumberField.totallyPositiveIntegerUnits`; `TauCeti/NumberTheory/NumberField/TotallyPositive.lean`. `NumberField.fieldUnitSignature_surjective`, `NumberField.index_totallyPositiveUnits`; `TauCeti/NumberTheory/NumberField/Units/Signature/Surjective.lean`. `TauCeti.HilbertModularForm.gl2Pos`; `TauCeti/NumberTheory/ModularForms/Hilbert/Domain.lean`. `TauCeti.AdelicExamples.GL2.componentGroup`, `TauCeti.AdelicExamples.GL2.det_eq_one_of_mem_componentGroup`, `TauCeti.AdelicExamples.GL2.componentGroup_mono`, `TauCeti.AdelicExamples.GL2.componentGroup_mul_mul`, `TauCeti.AdelicExamples.GL2.relIndex_componentGroup_ne_zero`; `TauCeti/NumberTheory/ModularForms/AdelicComponentGroup.lean` | `F_+^×` and `𝒪_{F,+}^×`, the surjectivity of the real signs on `F^×` with `[F^× : F_+^×] = 2^{r₁}`, the group `GL₂(F)^+`, and the group `Γ_{g,U}` for `F = ℚ` with its determinant, monotonicity, conjugation and finite-index lemmas. AA.5.4 treats `Γ_{g,U}` over every number field. |
| Ray class quotients of the ideles | `TauCeti.GlobalNumberFields.narrowModulus`; `TauCeti/NumberTheory/NumberField/Global/RayClass/Modulus.lean`. `TauCeti.GlobalNumberFields.rayClassQuotient`, `TauCeti.GlobalNumberFields.ker_rayClassQuotient`; `TauCeti/NumberTheory/NumberField/Global/Ideles/Ray/ClassQuotient.lean`. `TauCeti.GlobalNumberFields.narrowEquivNarrowClassGroup`; `TauCeti/NumberTheory/NumberField/Global/RayClass/Narrow/Basic.lean`. `NumberField.NarrowClassGroup`; `TauCeti/NumberTheory/NumberField/NarrowClassGroup/Basic.lean` | GlobalNumberFields Layers 2 and 7: the ray class group of a modulus as the idele class group modulo the image of its idele congruence subgroup, and the narrow class group as the ray class group of the narrow modulus. The component sets of AA.5.4 are their quotients by the image of `det U`. |

All names in this section are part of the dependency contract. Each is cited again in the
*Needs* clause of the target that consumes it.

### Local analytic and parabolic suppliers

The local charts, their cotangent comparison and their Haar change of variables belong to
ReductiveGroupsPartII RG2.0. RG2.4 then supplies the local adjoint-modulus theorem and its
parabolic determinant reduction; AA.2.2 consumes these local results, and AA.2.4 consumes the
same RG2.0 charts for gauge measures. SmoothRepresentationsOfLocalGroups SR.2.2 consumes RG2.4
and supplies the change to coefficient-valued moduli and the square root for normalized induction.
The local supplier order is RG2.0 charts → RG2.4 local modulus → AA.2.2 and SR.2.2;
AA.2.4 gauge measures use RG2.0 charts independently. The roadmap dependency order is
ReductiveGroupsPartII before AdelicAlgebraicGroups and SmoothRepresentationsOfLocalGroups;
AA's local modulus comparison has no dependency on SR.

**Local analytic chart supplier.** (RG2.0, *smooth-group-analytic-charts*) For every
nondiscrete locally compact field `K` of characteristic zero and smooth affine finite-type
`K`-group `G = Spec H` of dimension `d`, construct an analytic manifold structure on `G(K)`
inducing the point topology (Tau Ceti `TauCeti.PointTopology.instTopologicalSpaceWithConv`).
Construct charts from smooth local parameters
using the local inverse function theorem; multiplication and inversion are analytic.
Identify the tangent space at the identity with the `K`-linear dual of
`TauCeti.Bialgebra.CotangentSpace K H`, with the derivative of a coordinate function equal
to evaluation on its cotangent class. Prove analytic change of variables for analytic
isomorphisms of open chart domains, with normalized absolute determinant and product
additive Haar measure. ReductiveGroupsPartII RG2.0 owns this bridge
([Platonov–Rapinchuk–Rapinchuk], §3.1,
Theorem 3.2 and Proposition 3.3, pp. 128–130, and the local-parameter and measure
constructions on pp. 192–196).
*Needs:* Tau Ceti `TauCeti.PointTopology.instTopologicalSpaceWithConv` (point topology),
`TauCeti.Bialgebra.CotangentSpace` and `Derivation.cotangentLinearEquiv` (cotangent duality),
`Algebra/AlgebraicGroup/Tangent/Cotangent.lean`; Mathlib additive Haar measure and
`HasStrictFDerivAt.toOpenPartialHomeomorph`. The product additive measure is formed locally;
no adelic measure or RG2.4 modulus theorem is an input. At a nonarchimedean place use
`vol(𝒪_K) = 1`, over `ℝ` use `dx`, and over `ℂ` use `2 dx dy` and the squared modulus.
For a Borel set `B` in the source of an analytic chart isomorphism `f`, the image law is
`μ_d(f(B)) = ∫_B |det Df(x)|_K dμ_d(x)`; for a linear isomorphism `A`, its pushforward
is `A_*μ_d = |det A|_K⁻¹ μ_d`.
*Lean:* none; specified in the README only.

**Checks.**

- `G_a(K)` has its standard coordinate, whose derivative is the identity.
- `G_m(K)` is the open subset `K^×` with coordinate `T`; at `1` its derivative is
  dual to the class of `T − 1`.
- On `ℚ₃`, multiplication by `3` has image factor `1/3` and pushforward factor `3`.
  RG2.0 *equal-characteristic-smooth-group-analytic-charts* gives the same two factors
  for multiplication by `t` on `𝔽₃((t))`, with no characteristic-zero argument.
- The trivial group has dimension zero; its chart is the singleton `K^0` and the
  empty Jacobian determinant is `1`.

**Parabolic adjoint determinant supplier.** (RG2.4, *parabolic-adjoint-determinant*)
For a connected reductive group `G` over a field `E`, a parabolic `P = M ⋉ N` and
`p ∈ P(E)`, supply the algebraic identity
`det(Ad(p)|Lie P) = det(Ad(p)|Lie N)`. Use the `P`-stable exact sequence
`0 → Lie N → Lie P → Lie M → 0`, where the action on the quotient factors through
`P → M`. The adjoint determinant of the connected reductive Levi is the trivial
algebraic character: after scalar extension to an algebraic closure, its maximal-torus
weights consist of zero weights and opposite root pairs, whose product is one; a
character of a connected reductive group trivial on that torus is trivial. Descend the
identity to `E`. This proves equality in `Eˣ` in every characteristic, before taking
absolute values; local Haar unimodularity alone only gives an absolute-value identity.
This is a deduction from [Conrad RGS], §1.2, equation (1.2.1), p. 16
(the root-weight decomposition in arbitrary characteristic), and Proposition 1.4.7,
pp. 35–36 (parabolics and Levi factors), with ReductiveGroups layer 7's parabolic/Levi
theory. Together with `LocalIntegration.modularCharacter_eq_adjointModulus`
it gives the local formula `Δ_P(p) = |det(Ad(p)|Lie N)|_E` used by AA and SR
([Casselman], §1.5, p. 16). *Needs:* ReductiveGroups layers 4, 6–7 (characters,
reductive structure, root spaces and Levi decomposition); RG2.1's shared adjoint-weight
carriers; Tau Ceti `Derivation.adjointAction`; Mathlib `LinearEquiv.det`.
*Lean:* none; specified as a supplier contract in the README only.

**Checks.**

- For the upper Borel of `GL₂`, the determinants on `Lie P` and `Lie N` at
  `diag(a,d)` are both `a/d`, even though `Lie P` has dimension three and `Lie N` one.
- For the lower Borel they are both `d/a`; at `diag(3,1)` over `ℚ₃` the
  absolute determinants are `3`, while the upper Borel gives `1/3`. At `diag(t,1)`
  over `𝔽₃((t))` the same lower and upper values are `3` and `1/3`.
- For `P = G`, `N = 1`: the determinant on the zero Lie algebra is one, and the
  adjoint determinant of `G` is one as an algebraic character.

### From Mathlib

Restricted products: `RestrictedProduct.topologicalSpace_eq_iSup`,
`RestrictedProduct.isOpenEmbedding_inclusion_principal`, `RestrictedProduct.continuous_dom`,
`RestrictedProduct.mapAlong_continuous`, `RestrictedProduct.locallyCompactSpace_of_group`,
`RestrictedProduct.isTopologicalGroup`, `RestrictedProduct.unitsEquiv`,
`RestrictedProduct.evalRingHom`. Measure theory: `MeasureTheory.Measure.haarMeasure`,
`MeasureTheory.Measure.IsHaarMeasure`, `MeasureTheory.Measure.pi`,
`MeasureTheory.Measure.prod`, `MeasureTheory.integral_prod`,
`MeasureTheory.Measure.isMulLeftInvariant_eq_smul`, `MeasureTheory.Measure.modularCharacter`,
`MeasureTheory.Measure.map_right_mul_eq_modularCharacterFun_smul`,
`MeasureTheory.Subgroup.index_mul_measure`,
`MeasureTheory.IsFundamentalDomain`, `MeasureTheory.IsFundamentalDomain.quotientMeasure_eq`,
`MeasureTheory.IsFundamentalDomain.measure_eq`, `MeasureTheory.IsFundamentalDomain.measure_ne_zero`,
`MeasureTheory.IsFundamentalDomain.image_of_equiv`, `MeasureTheory.IsFundamentalDomain.measure_eq_tsum`,
`MeasureTheory.Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure`,
`MeasureTheory.QuotientMeasureEqMeasurePreimage`, `QuotientGroup.integral_eq_integral_automorphize`,
`MeasureTheory.Measure.ext_of_integral_eq_on_compactlySupported`,
`MeasureTheory.Lp`, `MonoidHom.isOpenMap_of_sigmaCompact`, and the general theory of locally
compact groups, quotient topologies and summable series. Number fields: `NumberField.AdeleRing`,
`IsDedekindDomain.FiniteAdeleRing`, `NumberField.IdeleGroup`, `NumberField.IdeleClassGroup`,
`NumberField.mixedEmbedding.volume_fundamentalDomain_stdBasis`, `NumberField.mixedEmbedding.norm`,
`NumberField.prod_abs_eq_one`,
`Nat.Primes.not_summable_one_div`, `Real.rexp_tsum_eq_tprod`,
`Multipliable.tprod_mul_tprod_compl`, `NumberField.dedekindZeta_residue`,
`NumberField.dedekindZeta_residue_pos`, `NumberField.tendsto_sub_one_mul_dedekindZeta_nhdsGT`,
`NumberField.classNumber`, `NumberField.Units.rank`, `NumberField.Units.unitLattice_rank`,
`NumberField.Units.instZLattice_unitLattice`, `Set.integer`, `QuaternionAlgebra`,
`IsNilpotent.eq_zero`, `Real.multipliable_one_add_of_summable`, finite presentation and
localization. Hopf and linear algebra: `AlgHom.prod`, `GroupLike`, `GroupLike.instCommGroup`, `Subgroup.index_pi`,
`IsGroupLikeElem.map`, the convolution monoid on `WithConv (C →ₐc[R] A)`,
`AddMonoidAlgebra.mapDomainBialgHom`, `Algebra.TensorProduct.cancelBaseChange`,
`Ideal.Cotangent`, `Bialgebra.counitAlgHom`, `exteriorPower.ιMulti`, `exteriorPower.map`,
`Module.evalEquiv`, `TensorProduct.lid`, `Subgroup.index_prod`, `Subgroup.isClosed_of_isDiscrete`,
`Subgroup.isClosed_of_discreteTopology`.
Double cosets, actions and quotients: `DoubleCoset.Quotient`, `DoubleCoset.eq`,
`CategoryTheory.ActionCategory`, `CategoryTheory.ActionCategory.stabilizerIsoEnd`, `ProperlyDiscontinuousSMul`, `isOpenMap_quotient_mk'_mul`,
`isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul`,
`t2Space_of_properlyDiscontinuousSMul_of_t2Space`. Modular groups and the upper half-plane:
`ModularGroup.exists_smul_mem_fd`, `UpperHalfPlane.glAction`, `UpperHalfPlane.moebius_im`,
`UpperHalfPlane.denom_ne_zero_of_im`, `UpperHalfPlane.coe_smul`, `Matrix.GeneralLinearGroup.det`,
`isPretransitiveGL2R`, `CongruenceSubgroup.Gamma`, `CongruenceSubgroup.Gamma0`,
`CongruenceSubgroup.Gamma1`, `Subgroup.IsArithmetic`, `Subgroup.IsArithmetic.conj`,
`Subgroup.IsArithmetic.properlyDiscontinuous`, `Subgroup.IsArithmetic.discreteTopology`.

Lattices, implicit functions and group cohomology: `Submodule.IsLattice` (AA.1.5a),
`ImplicitFunctionData.implicitFunction` and `MeasureTheory.Measure.addHaarMeasure` (AA.2.6),
`groupCohomology`, `groupCohomology.coindIso` and `groupCohomology.H1ofAutOnUnitsUnique`
(AA.4.1a).

Mathlib has no measure on a restricted product (AnalyticNumberTheoryPartII §5.3f builds it), no
evaluation topology on the points of a Hopf algebra (Tau Ceti's `TauCeti.PointTopology` supplies
it), no Harish-Chandra map, no Tamagawa measure, no Siegel sets and no neatness; the others are
built here on the carriers listed above.

### From Tau Ceti

Hopf-algebra points and coordinates: `TauCeti.HopfAlgebra.points`,
`TauCeti.HopfAlgebra.mapPoints`, `TauCeti.HopfAlgebra.pointsFunctor`,
`TauCeti.CommHopfAlgCat.pointsFunctor`, `TauCeti.CommHopfAlgCat.baseChangePointsMulEquiv`,
`TauCeti.CommHopfAlgCat.quotientPointsSubgroup` (also cited as `quotientPointsSubgroup`),
`TauCeti.AffineGroup.Product.pointsMulEquiv`, `TauCeti.CommHopfAlgCat.centerDefiningIdeal`,
`TauCeti.CommHopfAlgCat.centerPointsSubgroup_eq_center`,
`TauCeti.CommHopfAlgCat.geometricCharacterGroup`,
`TauCeti.CommHopfAlgCat.instGeometricCharacterGroupGaloisAction`,
`TauCeti.CommHopfAlgCat.isMulTorsionFree_geometricCharacterGroup`,
`TauCeti.geometricallyReducedCommHopfAlgProperty`,
`TauCeti.geometricallyConnectedCommHopfAlgProperty`,
`TauCeti.simplyConnectedSemisimpleCommHopfAlgProperty`, `TauCeti.Bialgebra.CotangentSpace`,
`Derivation.adjointPointRepresentation`, `Derivation.adjointAction`. Concrete groups:
`TauCeti.GeneralLinear.pointsMulEquiv`, `TauCeti.GeneralLinear.pointsMulEquiv_determinantPoints`,
`TauCeti.GeneralLinear.determinantCoordinateMap`, `TauCeti.GeneralLinear.determinantGroupLike`,
`TauCeti.MultiplicativeGroup.pointsMulEquiv`, `TauCeti.MultiplicativeGroup.pointsMulEquiv_mapValue`.
Point topology: `TauCeti.PointTopology.instTopologicalSpaceWithConv` with the instances, maps and
integral-point theorems of the supplier table, and the concrete homeomorphisms
`TauCeti.PointTopology.polynomialHomeomorph`, `TauCeti.MultiplicativeGroup.pointsContinuousMulEquiv`
and `TauCeti.GeneralLinear.pointsContinuousMulEquiv`.
Weil restriction and adelic base change: `TauCeti.Algebra.WeilRestriction` with the Hopf structure,
point isomorphism, tower isomorphism and point homeomorphism of the supplier table, and
`TauCeti.GlobalNumberFields.adeleBaseChangeEquiv`. Congruence subgroups:
`TauCeti.HopfAlgebra.congruenceSubgroup` with the membership, monotonicity, functoriality and
openness theorems of the supplier table, and the integral finite adeles
`IsDedekindDomain.FiniteAdeleRing.integralAdeles`.
Parabolics: `TauCeti.Cocharacter.parabolic`, `TauCeti.Cocharacter.unipotent`,
`TauCeti.Cocharacter.leviDecompositionMulEquiv`. Their modules are
`Algebra/AlgebraicGroup/Dynamic/Parabolic.lean` and
`Algebra/AlgebraicGroup/Dynamic/LeviDecomposition/Basic.lean`; the latter's
`leviDecompositionMulEquiv_apply` pins multiplication of the unipotent and Levi factors.
`TauCeti.Cocharacter.levi` is the centralizer factor in the same dynamic API.
`TauCeti.splitTorusCommHopfAlgProperty` comes from
`Algebra/AlgebraicGroup/SplitTorus/Basic.lean`; `RootPairing` is Mathlib's abstract root carrier.
AA.3.1 adds its realization in counit derivations, with characters and the rational normalizer
quotient of the specified maximal split torus. Tau Ceti supplies the point and Weil-restriction
carriers; ReductiveGroupsPartII's abstract valued root data, apartments and parahorics remain
local suppliers, rather than replacements for this adjoint realization.
These are point-functor decompositions. The algebraic Levi data of AA.3.1 additionally
specify closed subgroup schemes by Hopf ideals and their unipotence and reductivity.
Global number fields:
`IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion`,
`NumberField.AdeleRing.instT2Space`, `TauCeti.GlobalNumberFields.discreteTopology_principalSubgroup`,
`TauCeti.GlobalNumberFields.isClosed_principalSubgroup`,
`TauCeti.GlobalNumberFields.normalizedAbsValue`,
`TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_eq_one`,
`TauCeti.GlobalNumberFields.weakApproximation_denseRange`,
`TauCeti.dedekindZeta_eulerProduct_hasProd`,
`IsDedekindDomain.FiniteAdeleRing.quotientEquivClassGroup`, `QuaternionAlgebra.normForm`,
`Matrix.SpecialLinearGroup.map_intCast_zmod_surjective`. Reduction and levels: `TauCeti.cholesky`,
`TauCeti.cholesky_mul_transpose`, `HeckeCoset.degree_eq_relIndex`,
`DoubleCoset.quotientMapOfLELeft`, `IsQuotientCoveringMap.isCoveringMap_of_comp`,
`exists_isFundamentalDomain_of_properlyDiscontinuousSMul`,
`MeasureTheory.Measure.quasiMeasurePreserving_mul_right_of_regular`,
`MeasureTheory.Measure.measure_preimage_mul_right_eq_modularCharacter_mul_of_regular`,
`log_unitFiltration_injective`,
`awayDecomposition`, `InfiniteAdeleRing.homeomorphMixedSpace`.

### From TauCetiRoadmap.ReductiveGroups

Layer 1 (finite-dimensional comodules and the tensor dictionary), layer 3 (closed subgroups and
quotients, affineness of `G/H` for reductive `H`), layer 4 (character lattices of groups of
multiplicative type), layer 6 (centre, derived group, simply connected covers) and layer 7
(rational parabolics, Levi decompositions, relative roots, maximal split tori and relative Weyl
groups); layer 3A (orbits of algebraic actions and the smoothness of orbit maps in
characteristic zero; 3A.5d, complex charts; 3A.5f, complex orbit maps are submersions) and
layer 6A (Levi complements in characteristic zero; item 1, the filtration of a normal
unipotent subgroup), for AA.2.6 and AA.3.4a. Cartier's theorem, that every affine group in
characteristic zero is smooth and
geometrically reduced, is a standing input of that roadmap and is assumed here wherever
`rational-characters-free` is applied.

### From TauCetiRoadmap.ReductiveGroupsPartII

RG2.0 (the local analytic charts, *smooth-group-analytic-charts*; the point topology itself,
its local compactness and functoriality, the compact open integral points, the congruence
subgroups of points and the Weil restriction of affine groups with its point isomorphism, tower
isomorphism and point homeomorphism are Tau Ceti's); RG2.1 (the valuation map of the maximal split
central torus at the finite
places); RG2.3 (reductive integral models, `reductive-model`, which is local over a discrete
valuation ring and gives that a group with a reductive `𝒪_v`-model is unramified, hence
quasi-split at `v`; hyperspecial subgroups, `hyperspecial-vertices`; Lang's theorem with Hensel
lifting); RG2.4 (local unimodularity, the local Iwasawa factorization and integration formula of
RG2.4.4, `iwasawa-parabolic-integral`, and the local Kneser–Tits theorem, `kneser-tits-local`).

### From TauCetiRoadmap.GlobalNumberFields

Layer 0 (places and the product formula), layer 1 (weak approximation for `G_a`), layer 4 (finite
adeles), layer 5 (full adeles and the discrete rational diagonal), layer 6 (additive strong
approximation, the idele norm and its structure, `IdeleClassGroup.normOne`, and the compactness
of `C_F^1`), and layer 8 (scalar extension of adeles,
`adeleBaseChangeEquiv`, with its local factors). The component sets of AA.5.4 use
GlobalNumberFields Layer 1 (the surjectivity of the real signs on `F^×`),
GlobalNumberFields Layer 2 (ray class groups and the narrow class group),
GlobalNumberFields Layer 4 (the finite-idele description of fractional ideals) and
GlobalNumberFields Layer 7 (`TauCeti.GlobalNumberFields.rayClassQuotient`).

### From TauCetiRoadmap.AnalyticNumberTheoryPartI

§2.18a (finite-image Artin L-functions: the local factors on inertia invariants, their
independence of the Frobenius lift and of the place above, multiplicativity, the induction
identity at every finite place including the ramified ones, the one-dimensional comparison with
presented Hecke L-functions, and Brauer continuation with the order `dim V^G` and the leading
coefficient at one, positive for representations realized over `ℚ`). It has no Lean statement
there; *convergence-factors* and AA.2.5 consume it.

### From TauCetiRoadmap.AnalyticNumberTheoryPartII

§5.3f (restricted products of Haar measures,
`TauCetiRoadmap.AnalyticNumberTheoryPartII.exists_unique_restrictedAddHaar`: the unique Haar
measure with the box formula, its restriction to the level subgroups and the normalized local
measures `dx_v`), consumed by AA.0; §5.3k (quotient measures and the two quotient conventions,
`TauCetiRoadmap.AnalyticNumberTheoryPartII.exists_unique_quotientMeasure`), consumed by
AA.2.2–AA.2.3 and the quotient-measure arguments of AA.3.4; §5.3h (the self-dual measure on
`𝔸_F`, under which `𝔸_F/F` has volume one) and §5.3j (the multiplicative measure `d^×x` on
`𝔸_F^×` built from the self-dual local measures), against which AA.0.4 compares its own
normalizations, and which AA.3.4a uses, with the local zeta integrals of §5.3j, for
`τ(G_m) = 1`; AA.3.4a and AA.4.5a also use the unfolding and the composition in stages of
§5.3k.

### From other roadmaps

NumberFieldArithmetic, layer 4 (discriminant identities). RepresentationTheory/LieGroups, layer 2
(the closed-subgroup theorem for finite-dimensional real Lie groups and the automatic smoothness
of continuous homomorphisms, which give `𝐇(ℝ)` its Lie group structure in AA.1.2) and layer 9
(Cartan and Iwasawa theory). RepresentationTheory/CompactGroups, layer 0 (Haar probability on a
compact group) and layer 5 (compact abelian Fourier theory). GlobalQuadraticForms, layer 5 (local
and global quadratic isotropy). Chebotarev, layer 10 (the density input for approximation
obstructions only). ClassFieldTheory, layers 12–13
(the global norm-index theorem; the cyclic Hasse norm theorem), layers 5 and 10 (the local
Brauer group and the global Brauer sequence) and layers 0 and 11 (the Tate–Nakayama theorem;
the global class formation; for AA.4.1a). AlgebraicTopology,
stages 5–6 (integral cohomology of products of circles). LocalFieldsRamification, layers 0–1
(valuations and residue units, the input for the distance of `p`-adic roots of unity from one).
SmoothRepresentationsOfLocalGroups, SR.1.1; RG2.4 local integration. IntegralLattices, 2F–2G. FuchsianOrbifolds,
layers 0, 1, 4 and 5.

### Analytic and integral dependencies

AA.2.4 builds the finite reductive-group order formula from [Dudas–Michel],
Propositions 7.12(iii) and 7.14, pp. 27–28. AA.4.2 builds the `ℚ_p`-analytic
closed-subgroup input of [Platonov–Rapinchuk–Rapinchuk], Theorem 3.12, p. 136. The integral
models in AA.4.6 and *isotropic-almost-everywhere* require reductive fibres after
inverting finitely many primes. These inputs need the generality specified at each use.

## References

The locators above refer to the following editions. Rosengarten is cited for statements that
hold over number fields as well as function fields; the analytic normalizations of AA.2 use the
number-field sources named there.

- **Arthur**: James Arthur, *An introduction to the trace formula*. Clay Mathematics Proceedings 4
  (2005), pp. 1–263. <https://www.claymath.org/library/cw/arthur/pdf/62.pdf>
- **Borel**: Armand Borel, *Some finiteness properties of adele groups over number fields*.
  Publications mathématiques de l'IHÉS 16 (1963), pp. 5–30.
  <http://www.numdam.org/item/PMIHES_1963__16__5_0.pdf>
- **Borel–Tits**: Armand Borel and Jacques Tits, *Groupes réductifs*. Publications mathématiques
  de l'IHÉS 27 (1965), pp. 55–150. <https://www.numdam.org/item/PMIHES_1965__27__55_0.pdf>
- **Witte Morris**: Dave Witte Morris, *Introduction to Arithmetic Groups*. Deductive Press,
  2015; locators use the printed page numbers of arXiv:math/0106063v6.
  <https://arxiv.org/abs/math/0106063v6>
- **Conrad**: Brian Conrad, *Weil and Grothendieck approaches to adelic points*. L'Enseignement
  Mathématique 58 (2012), pp. 61–97; locators use the author's preprint pagination.
  <https://math.stanford.edu/~conrad/papers/adelictop.pdf>
- **Conrad RGS**: Brian Conrad, *Reductive group schemes*. In *Autour des schémas en groupes*,
  Panoramas et Synthèses 42–43 (2014), pp. 93–444; locators use the author's preprint.
  <https://math.stanford.edu/~conrad/papers/luminysga3.pdf>
- **Platonov–Rapinchuk**: V. Platonov and A. Rapinchuk, *Algebraic Groups and Number Theory*,
  Pure and Applied Mathematics 139, Academic Press, 1994. Locators use printed pages.
- **Platonov–Rapinchuk–Rapinchuk**: V. Platonov, A. Rapinchuk and I. Rapinchuk,
  *Algebraic Groups and Number Theory*, Volume I, second edition, Cambridge Studies
  in Advanced Mathematics 205, Cambridge University Press, 2023. Locators use printed pages.
- **Schneider**: P. Schneider, *p-Adic Lie Groups*, Grundlehren der mathematischen
  Wissenschaften 344, Springer, 2011. Locators use printed pages.
- **Dudas–Michel**: Olivier Dudas and Jean Michel, *Lectures on finite reductive groups
  and their representations*, BICMR, 23 April–3 June 2015.
  <https://webusers.imj-prg.fr/~jean.michel/papiers/lectures_beijing_2015.pdf>
- **Rapinchuk**: Andrei S. Rapinchuk, *On strong approximation for algebraic groups*. MSRI
  Publications 61 (2014), pp. 269–298; locators use arXiv:1207.4425.
  <https://arxiv.org/abs/1207.4425>
- **Platonov**: V. P. Platonov, *The problem of strong approximation and the Kneser–Tits
  conjecture for algebraic groups*. Mathematics of the USSR-Izvestiya 3 (1969), pp. 1139–1147.
  <https://www.mathnet.ru/eng/im2220>
- **Platonov addendum**: V. P. Platonov, *The problem of strong approximation and the
  Kneser–Tits conjecture for algebraic groups: Addendum*. Mathematics of the USSR-Izvestiya
  4 (1970), pp. 784–786. <https://www.mathnet.ru/eng/im2446>
- **Milne**: J. S. Milne, *Introduction to Shimura varieties*. Author's revision of 16 September
  2017 of the Clay Mathematics Proceedings 4 (2005) article.
  <https://www.jmilne.org/math/xnotes/svi.pdf>
- **Rosengarten**: Zev Rosengarten, *Tamagawa numbers and other invariants of pseudo-reductive
  groups over global function fields*. arXiv:1806.10723v3 (31 January 2020); published in
  Algebra & Number Theory 15 (2021), pp. 1865–1920; locators use the arXiv edition.
  <https://arxiv.org/abs/1806.10723v3>
- **Sutherland**: Andrew V. Sutherland, *18.785 Number theory I, Lecture 23: The ring of adeles,
  strong approximation*. MIT 18.785 lecture notes, Fall 2016.
  <https://math.mit.edu/classes/18.785/2016fa/LectureNotes23.pdf>
- **BKT**: Benjamin Bakker, Bruno Klingler, Jacob Tsimerman, *Tame topology of arithmetic
  quotients and algebraicity of Hodge loci*. Journal of the American Mathematical Society 33
  (2020), pp. 917–939; arXiv:1810.04801v2, with the 2023 erratum.
  <https://arxiv.org/abs/1810.04801v2>
- **Khayutin**: Ilya Khayutin, *Joint equidistribution of CM points*. Annals of Mathematics 189
  (2019), pp. 145–276; arXiv:1710.04557v3. <https://arxiv.org/abs/1710.04557v3>
- **CG**: Frank Calegari, David Geraghty, *Modularity lifting beyond the Taylor–Wiles method*.
  Inventiones Mathematicae 211 (2018), pp. 297–433; arXiv:1207.4224v2.
  <https://arxiv.org/abs/1207.4224v2>
- **LT**: Michael Lipnowski, Jacob Tsimerman, *How large is `A_g(F_q)`?*. Duke Mathematical
  Journal 167 (2018); locators use arXiv:1511.02212v1. <https://arxiv.org/abs/1511.02212v1>
- **HW**: Yonatan Harpaz, Olivier Wittenberg, *Zéro-cycles sur les espaces homogènes et problème
  de Galois inverse*. Journal of the American Mathematical Society 33 (2020), pp. 775–805;
  arXiv:1802.09605v2. <https://arxiv.org/abs/1802.09605v2>
- **BKT erratum**: Benjamin Bakker, Bruno Klingler, Jacob Tsimerman, *Erratum: Tame topology of
  arithmetic quotients and algebraicity of Hodge loci*. Journal of the American Mathematical
  Society 36 (2023), DOI 10.1090/jams/1025; locators use the four-page author copy.
  <https://benjamin-bakker.github.io/DefArithErr.pdf>
- **Gordon**: Julia Gordon, with an appendix by Matthew Koster, *Orbital integrals and
  normalizations of measures*. arXiv:2205.02391v1 (2022). <https://arxiv.org/pdf/2205.02391v1>
- **BHC**: Armand Borel and Harish-Chandra, *Arithmetic subgroups of algebraic groups*. Annals of
  Mathematics 75 (1962), pp. 485–535.
- **BGST**: Benjamin Bakker, Thomas W. Grimm, Christian Schnell and Jacob Tsimerman, *Finiteness
  for self-dual classes in integral variations of Hodge structure*. Author PDF, 2021 edition,
  including §28 and Proposition 28.1. <https://benjamin-bakker.github.io/finiteness.pdf>
- **Orr–Schnell**: Martin Orr and Christian Schnell, *Correction to the article Height bounds and
  the Siegel property*. Algebra & Number Theory 17 (2023), pp. 1231–1237.
  <https://msp.org/ant/2023/17-6/ant-v17-n6-p04-s.pdf>
- **Orr**: Martin Orr, *Height bounds and the Siegel property*. arXiv:1609.01315v6, 19 July 2023,
  with the Orr–Schnell 2023 corrections; locators use its lettered subsections and pagination.
  <https://arxiv.org/abs/1609.01315v6>
- **Loeffler**: David Loeffler, *Overconvergent algebraic automorphic forms*. Proceedings of
  the London Mathematical Society 102 (2011), pp. 193–228; locators use arXiv:0901.2279v3.
  <https://arxiv.org/abs/0901.2279v3>
- **Voight**: John Voight, *Quaternion Algebras*, Graduate Texts in Mathematics 288,
  Springer, 2021, Chapter 11, §§11.2–11.3. Locators use printed numbering.

- **Casselman**: W. Casselman, *Introduction to the theory of admissible representations of
  p-adic reductive groups*. Draft of 1 May 1995; locators use its printed pages.
  <https://personal.math.ubc.ca/~cass/research/pdf/p-adic-book.pdf>
- **Stacks**: The Stacks Project, Tags [0245](https://stacks.math.columbia.edu/tag/0245),
  [04TY](https://stacks.math.columbia.edu/tag/04TY) and
  [04SK](https://stacks.math.columbia.edu/tag/04SK).
- **Dasgupta–Kakde**: Samit Dasgupta, Mahesh Kakde, *On the Brumer–Stark Conjecture*,
  arXiv:2010.00657 (2020); locators use arXiv:2010.00657v3. <https://arxiv.org/abs/2010.00657>
- **Gross**: B. H. Gross, *Algebraic modular forms*. Israel Journal of Mathematics 113 (1999),
  pp. 61–93.
- **Kneser**: M. Kneser, *Starke Approximation in algebraischen Gruppen. I*. J. reine angew. Math.
  218 (1965), pp. 190–203.
- **Ono**: T. Ono, *On the Tamagawa number of algebraic tori*. Annals of Mathematics 78 (1963),
  pp. 47–73.
- **Oesterlé**: J. Oesterlé, *Nombres de Tamagawa et groupes unipotents en caractéristique p*.
  Inventiones Mathematicae 78 (1984), pp. 13–88. <https://eudml.org/doc/143164>
- **Tate**: John Tate, *Fourier analysis in number fields and Hecke's zeta-functions*. Thesis
  (1950); in J. W. S. Cassels and A. Fröhlich (eds.), *Algebraic Number Theory*, Academic Press
  (1967), pp. 305–347; sections are those of this printing.
- **Weil**: André Weil, *Adeles and Algebraic Groups*. Institute for Advanced Study (1961);
  Progress in Mathematics 23, Birkhäuser (1982).
