# Roadmap: Host–Kra seminorms and cube measures

**Summary.** For a measure-preserving action of a countable commutative group `Γ` on a standard
Borel probability space `(X, μ)`, this roadmap builds the *cube measures* `μ^[k]` on the spaces
`X^[k]` of maps from the vertices of the `k`-dimensional cube to `X`, the *Host–Kra seminorms*
`|||f|||_k` that they define, and the increasing sequence of factors `Z_0 ≤ Z_1 ≤ Z_2 ≤ ⋯` of
`X` that the seminorms single out. The measure `μ^[k+1]` is the relatively independent square of
`μ^[k]` over the invariant sets of the diagonal action on `X^[k]`; the seminorm is
`|||f|||_k ^ 2^k = ∫ ∏_ω C^{|ω|} f(x_ω) dμ^[k](x)`, the product running over the vertices `ω` of
the cube and `C` being complex conjugation.

The headline theorems are these.

- **Gowers–Cauchy–Schwarz.** For functions `f_ω ∈ L^{2^k}(μ)` indexed by the vertices of the
  cube, `|∫ ∏_ω C^{|ω|} f_ω(x_ω) dμ^[k]| ≤ ∏_ω |||f_ω|||_k`. So `|||·|||_k` is a seminorm on
  `L^{2^k}(μ)`, and `|||f|||_k ≤ |||f|||_{k+1} ≤ ‖f‖_{L^{2^{k+1}}}`.
- **The factors `Z_k`.** For each `k` there is a factor σ-algebra `Z_k` of `X` such that a
  bounded function `f` satisfies `|||f|||_{k+1} = 0` exactly when its conditional expectation on
  `Z_k` vanishes. `Z_0` is the σ-algebra of invariant sets, and for an ergodic system `Z_1` is the
  Kronecker factor. The construction is functorial: for a factor map `π : X → Y`, the factor
  `Z_k(Y)` is the part of `Z_k(X)` that is measurable over `Y`.
- **Systems of order `k`.** A system is of order `k` when `Z_k` is everything, equivalently when
  `|||·|||_{k+1}` is a norm on `L^∞(μ)`. Factors and inverse limits of systems of order `k` are of
  order `k`, and `Z_k(X)` is the largest factor of `X` of order `k`.
- **Characteristic factors.** For an ergodic invertible measure-preserving map `T` and functions
  `f_1, …, f_k` bounded by `1`, the `L²` norm of the averages
  `N⁻¹ ∑_{n < N} ∏_j f_j ∘ T^{jn}` has upper limit at most `min_ℓ ℓ * |||f_ℓ|||_k`. So these
  averages are unchanged in the limit when each `f_j` is replaced by its conditional expectation
  on `Z_{k-1}`.
- **Comparison with Gowers norms.** For an ergodic rotation of a compact metrizable abelian group
  `K`, the measure `μ^[k]` is the image of Haar measure of `K × K^k` under
  `(x, h) ↦ (x + ω·h)_ω`, and `|||f|||_k` is the Gowers norm of `f` on `K`.

[ExtensionsAndCocyclesOfMeasurePreservingSystems](../ExtensionsAndCocyclesOfMeasurePreservingSystems/README.md)
supplies factor σ-algebras, inverse limits, the Kronecker factor and the invariant sets of a
product. [ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) supplies factor maps and the
mean ergodic theorem along Følner sequences, and
[GeometryOfNumbersAndQuadraticArithmetic](../GeometryOfNumbersAndQuadraticArithmetic/README.md)
the ergodic decomposition. [GowersUniformityNorms](../GowersUniformityNorms/README.md) owns the
Gowers norms on compact abelian groups, with which §4.1 compares the seminorms of this roadmap.

Layer 0 builds the cube spaces and cube measures and their symmetries. Layer 1 builds the
seminorms and the dual functions. Layer 2 builds the factors `Z_k` and the systems of order `k`.
Layer 3 proves the van der Corput lemma in a Hilbert space and the theorem on characteristic
factors. Layer 4 is the comparison with Gowers norms.

## Conventions

- **Systems.** `Γ` is a countable commutative group with the discrete topology:
  `[CommGroup Γ] [Countable Γ]`. A *system* is a standard Borel space `X` with a probability
  measure `μ`, an action `[MulAction Γ X]` with `[MeasurableConstSMul Γ X]`, and
  `[SMulInvariantMeasure Γ X μ]`, as in ExtensionsAndCocyclesOfMeasurePreservingSystems. Systems
  are not assumed ergodic unless a statement says so. Factor maps, factor σ-algebras, the relations
  `≤ mod μ` and `= mod μ` between σ-algebras, and the notations `L²(𝓐)` and `E(f | 𝓐)` are those
  of that roadmap's Conventions and §0.1. Layer 3 takes `Γ = Multiplicative ℤ` acting by the
  powers of an invertible measure-preserving map `T : X ≃ᵐ X`.
- **Why commutative.** The side transformations of §0.3 preserve `μ^[k]` because they commute with
  the diagonal action, which uses commutativity of `Γ`. The theory for one transformation is that
  of Host and Kra; for a countable commutative group it is Appendix A of Bergelson, Tao and
  Ziegler.
- **Cubes.** The vertex set of the `k`-dimensional cube is `Fin k → Bool`, as in
  GowersUniformityNorms. For a vertex `ω`, `|ω|` is the number of coordinates equal to `true`
  (`hammingNorm ω`), and `conjPow ω : ℂ →+* ℂ` is the identity when `|ω|` is even and complex
  conjugation when it is odd (Tau Ceti `TauCeti.DiscreteCube.conjPow`), written `C^{|ω|}`. The
  vertex `0` is `fun _ ↦ false`. A vertex of the `(k+1)`-cube is written `Fin.cons b ω` with
  `b : Bool` its coordinate `0` and `ω : Fin k → Bool` the others.
- **Cube spaces.** `X^[k]` is `(Fin k → Bool) → X` with the product σ-algebra, and `Γ` acts on it
  diagonally, `(g • x) ω = g • x ω`, which is Mathlib's `Pi.instSMul`. The space `X^[0]` is
  identified with `X` by `x ↦ fun _ ↦ x`. The *halves* of `x : X^[k+1]` are
  `x' = fun ω ↦ x (Fin.cons false ω)` and `x'' = fun ω ↦ x (Fin.cons true ω)` in `X^[k]`, and
  `x ↦ (x', x'')` identifies `X^[k+1]` with `X^[k] × X^[k]`.
- **Averages.** A *Følner sequence* of `Γ` is a left Følner sequence of finite sets in the sense
  of ClassicalErgodicTheory §2.5; one exists because a countable commutative group is amenable
  (Tau Ceti `Amenable.of_commGroup`, `amenable_iff_exists_seq`). For a Følner sequence `(F_n)`,
  `Av_g a(g)` denotes the limit of `#(F_n)⁻¹ ∑ g ∈ F_n, a g` when it exists. Every statement with
  `Av_g` asserts that the limit exists for every Følner sequence and names the mode of
  convergence.
- **Functions.** `g · f = f ∘ (g • ·)` for `g : Γ`. For functions `f_ω` on `X` indexed by the
  vertices, `⨂_ω f_ω` is the function `x ↦ ∏_ω f_ω (x ω)` on `X^[k]`.

## Layer 0: cube spaces and cube measures

### 0.1 Cube spaces, faces and their transformations

For `k : ℕ` and a type `X` define the cube space `X^[k]` and its halves as in Conventions. Prove:

- the half map `X^[k+1] ≃ᵐ X^[k] × X^[k]` is a measurable equivalence and commutes with the
  diagonal actions, and `X^[k]` is standard Borel when `X` is;
- **faces.** For an injective map `ι : Fin ℓ → Fin k` and a vertex `η : Fin k → Bool`, the
  *face* is the map `φ_{ι,η} : (Fin ℓ → Bool) → (Fin k → Bool)` sending `ε` to the vertex with
  coordinates `ε j` at `ι j` and `η i` at the indices `i` outside the range of `ι`. Restriction
  along a face is a measurable map `X^[k] → X^[ℓ]`, equivariant for the diagonal actions. The
  *sides* are the faces with `ℓ = k - 1`; there are `2k` of them, `{ω | ω i = b}` for `i : Fin k`
  and `b : Bool`;
- **side transformations.** For `g : Γ` and `i : Fin k`, the *side transformation*
  `sideSMul i g : X^[k] → X^[k]` applies `g` to the coordinates `ω` with `ω i = true` and fixes
  the others. For fixed `i` these form an action of `Γ` by measurable maps; side transformations
  for different `i` commute, and all commute with the diagonal action, because `Γ` is
  commutative. In the halves, `sideSMul 0 g x = (x', g • x'')` and
  `sideSMul i.succ g x = (sideSMul i g x', sideSMul i g x'')`;
- **symmetries of the cube.** A permutation `σ : Equiv.Perm (Fin k)` acts on `X^[k]` by
  `(σ • x) ω = x (ω ∘ σ)`, and a vertex `η` acts by the *reflection* `(η • x) ω = x (ω xor η)`,
  the exclusive or being taken coordinate by coordinate. These generate an action of the group
  `(Fin k → Bool) ⋊ Equiv.Perm (Fin k)` of symmetries of the cube by measurable equivalences
  commuting with the diagonal action. A symmetry carries faces to faces. Conjugation by a
  permutation of the coordinates carries the side transformations for the index `i` to those for
  its image index, and a reflection in a coordinate other than `i` commutes with
  `sideSMul i g`.

(Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, §2; Host–Kra, *Nilpotent
Structures in Ergodic Theory*, Ch. 6, §1.)

*Needs:* Mathlib `Fin.cons`, `Fin.consEquiv`, `MeasurableEquiv.piFinSuccAbove`,
`StandardBorelSpace`; Tau Ceti `TauCeti.DiscreteCube.conjPow`, `TauCeti.DiscreteCube.prod_cons`.

**Checks.**

- `X^[1]` is `X × X` with `x' = x_false` and `x'' = x_true`; `sideSMul 0 g (x, y) = (x, g • y)`;
  the reflection swaps the two coordinates.
- In `X^[2]`, `sideSMul 0 g` moves the two vertices with first coordinate `true` and
  `sideSMul 1 g` those with second coordinate `true`; their composite moves the vertex
  `(true, true)` by `g * g`. So the composite is not the diagonal action of `g`, and the vertex
  `0` is fixed by every side transformation.
- For a noncommutative group the map `sideSMul 0 g` does not commute with the diagonal action of
  `h` unless `g` and `h` commute.

### 0.2 The cube measures

Let `(X, μ)` be a system. Define measures `cubeMeasure Γ μ k` on `X^[k]`, written `μ^[k]`, by
recursion: `μ^[0]` is the image of `μ` under `x ↦ fun _ ↦ x`, and `μ^[k+1]` is the image under
the inverse of the half map of the measure `∫ κ_x × κ_x dμ^[k](x)` on `X^[k] × X^[k]`, where
`κ = TauCeti.actionComponentKernel Γ μ^[k]` is the conditional law given the σ-algebra
`𝓘^[k] = TauCeti.aeSMulInvariants Γ μ^[k]` of invariant sets of the diagonal action. The recursion
uses that `μ^[k]` is a probability measure invariant under the diagonal action, which is proved
with it. Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, §3.1; Host–Kra,
*Nilpotent Structures in Ergodic Theory*, Ch. 8, §2; Bergelson–Tao–Ziegler, Appendix A):

- `μ^[k]` is a probability measure, invariant under the diagonal action of `Γ`
  (`smulInvariantMeasure_cubeMeasure`);
- **defining formula.** For bounded measurable `F', F''` on `X^[k]`,
  `∫ F'(x') * F''(x'') dμ^[k+1](x) = ∫ E(F' | 𝓘^[k]) * E(F'' | 𝓘^[k]) dμ^[k]`
  (`integral_cubeMeasure_succ`). So `μ^[k+1]` is the relatively independent self-joining of
  `(X^[k], μ^[k])` over its invariant σ-algebra, and it does not depend on the choice of the
  kernel;
- **marginals.** The image of `μ^[k]` under each coordinate `x ↦ x ω` is `μ`, and the image under
  each half is `μ^[k-1]`. More generally the image of `μ^[k]` under restriction to any
  `ℓ`-dimensional face is `μ^[ℓ]` (`map_face_cubeMeasure`; this uses the symmetries of §0.3);
- `μ^[1] = ∫ μ_x × μ_x dμ(x)` for the ergodic decomposition `x ↦ μ_x` of `μ`. If `μ` is ergodic,
  `μ^[1] = μ.prod μ`, and in the halves `μ^[2] = ∫ μ_s × μ_s dm_Z(s)` for the ergodic
  decomposition `μ.prod μ = ∫ μ_s dm_Z(s)` of ExtensionsAndCocyclesOfMeasurePreservingSystems
  §1.4;
- **iteration.** Under the identification of `(X^[k])^[ℓ]` with `X^[k+ℓ]` that splits a vertex of
  the `(k+ℓ)`-cube into its first `ℓ` and last `k` coordinates, the `ℓ`-th cube measure of the
  system `(X^[k], μ^[k])` with the diagonal action is `μ^[k+ℓ]`;
- **ergodic decomposition.** If `x ↦ μ_x` is the ergodic decomposition of `μ`, then
  `μ^[k] = ∫ (μ_x)^[k] dμ(x)` for every `k` (`cubeMeasure_eq_integral_ergodicComponents`);
- **weak mixing.** If the system is weakly mixing, `μ^[k]` is the product measure
  `Measure.pi fun _ ↦ μ` for every `k`.

*Needs:* §0.1; ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.1, 1.4; ClassicalErgodicTheory
§§0.8, 2.4; GeometryOfNumbersAndQuadraticArithmetic §4.2; Mathlib `MeasureTheory.Measure.bind`,
`ProbabilityTheory.condExpKernel`, `MeasureTheory.Measure.pi`; Tau Ceti
`TauCeti.actionComponentKernel`, `TauCeti.aeSMulInvariants`.

**Checks.**

- For the trivial action of `Γ`, every set is invariant, `κ_x` is the point mass at `x`, and
  `μ^[k]` is the image of `μ` under the diagonal map `x ↦ fun _ ↦ x` for every `k`.
- For the rotation `x ↦ x + 1` of `ZMod N` with the uniform measure, `μ^[1]` is uniform on
  `ZMod N × ZMod N`; its invariant sets are the unions of the lines `{y - x = c}`; and `μ^[2]` is
  the uniform measure on the `N³` points `(x, x + a, x + b, x + a + b)`. It is not the product
  measure, which has `N⁴` atoms.
- The measure `∫ κ_x × κ_x dμ^[k]` is not `μ^[k] × μ^[k]`, which is its value only when
  `μ^[k]` is ergodic for the diagonal action.

### 0.3 Side transformations and symmetries

Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, Lemma 3.3 and
Proposition 3.7, for an ergodic transformation; Bergelson–Tao–Ziegler, Appendix A):

- `μ^[k]` is invariant under every side transformation `sideSMul i g`
  (`map_sideSMul_cubeMeasure`). *Route:* for `i = 0` the measure `κ_x × κ_x` is invariant under
  `id × g`, since `κ_x` is invariant under the diagonal action; for `i.succ`, the map
  `sideSMul i g` of `X^[k]` preserves `μ^[k]` by induction and commutes with the diagonal action,
  hence preserves `𝓘^[k]`, and the defining formula of §0.2 is preserved;
- `μ^[k]` is invariant under the symmetries of the cube of §0.1
  (`map_cubeSymmetry_cubeMeasure`). *Route:* the reflection in the coordinate `0` swaps the
  halves; for the transposition of the coordinates `0` and `1`, write `μ^[k+2]` through two
  conditional expectations on the commuting σ-algebras of sets invariant under the diagonal
  action and under `sideSMul 0`;
- **ergodicity.** If `μ` is ergodic, then `μ^[k]` is ergodic for the action of the group
  `Γ × (Fin k → Γ)` generated by the diagonal action and the side transformations
  (`ergodic_cubeMeasure_side`). *Route:* a function invariant under the diagonal action and under
  `sideSMul 0` is invariant under `g × id` and `id × g` on the halves, and the conditional
  measures `κ_x × κ_x` are ergodic for these;
- a bounded function on `X^[k+1]` invariant under `sideSMul 0 g` for all `g` is
  `μ^[k+1]`-almost everywhere equal to a function of the half `x'`; if it is also invariant
  under the diagonal action, that function of `x'` is measurable with respect to `𝓘^[k]`.

*Needs:* §§0.1–0.2; Mathlib `MeasureTheory.MeasurePreserving`; Tau Ceti
`TauCeti.aeSMulInvariants`.

**Checks.**

- For the rotation of `ZMod N`, the group generated by the diagonal action and the two side
  transformations acts on the points `(x, x + a, x + b, x + a + b)` by translating `x`, `a` and
  `b` independently, hence transitively, in agreement with ergodicity.
- `μ^[2]` for the same rotation is not invariant under the map applying `x ↦ x + 1` to the single
  vertex `(true, true)`: the image of `(x, x + a, x + b, x + a + b)` is not of that form. Only
  transformations of whole sides preserve the cube measure.

### 0.4 Functoriality

Let `π : X → Y` be a factor map of systems and `π^[k] : X^[k] → Y^[k]` the map applying `π` to
every coordinate. Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*,
Lemma 4.5):

- `π^[k]` is a factor map from `(X^[k], μ^[k])` to `(Y^[k], ν^[k])` for the diagonal actions
  (`isFactorMapSMul_cubeMap`). *Route:* by induction, with
  `E(F ∘ π^[k] | 𝓘^[k](X)) = E(F | 𝓘^[k](Y)) ∘ π^[k]` from the mean ergodic theorem;
- `π^[k]` intertwines the side transformations and the symmetries of the cube;
- an isomorphism of systems modulo null sets induces one of the cube systems, and for an
  automorphism `S` of the system (a measure-preserving map commuting with `Γ` almost everywhere),
  `S^[k]` preserves `μ^[k]`.

*Needs:* §§0.1–0.2; ClassicalErgodicTheory §§0.1, 2.5; Tau Ceti `TauCeti.IsFactorMapSMul`.

**Checks.**

- For `Y` a point, `π^[k]` maps to a point and the statement is that `μ^[k]` is a probability
  measure.
- For a product system `X = Y × W` with `W` weakly mixing and `π` the first projection,
  `μ^[k]` is the product of `ν^[k]` with the product measure on `W^[k]`.

## Layer 1: the seminorms

### 1.1 The seminorms and the Gowers–Cauchy–Schwarz inequality

For `k ≥ 1` and measurable `f_ω : X → ℂ` in `L^{2^k}(μ)`, `ω : Fin k → Bool`, the function
`⨂_ω conjPow ω ∘ f_ω` is `μ^[k]`-integrable, with integral of modulus at most
`∏_ω ‖f_ω‖_{L^{2^k}(μ)}`, by Hölder's inequality and the marginals of §0.2. Define

`hostKraInner Γ μ k f = ∫ ∏_ω conjPow ω (f ω (x ω)) dμ^[k](x)`

and `hostKraSeminorm Γ μ k f = (hostKraInner Γ μ k fun _ ↦ f).re ^ ((2 ^ k)⁻¹ : ℝ)`, written
`|||f|||_k`. Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, §3.5,
Lemma 3.9; Host–Kra, *Nilpotent Structures in Ergodic Theory*, Ch. 8, §3):

- `hostKraInner Γ μ k (fun _ ↦ f)` is real and nonnegative: for `k = j + 1` it equals
  `∫ ‖E(⨂_{ω : Fin j → Bool} conjPow ω ∘ f | 𝓘^[j])‖ ^ 2 dμ^[j]`;
- **Gowers–Cauchy–Schwarz.** `‖hostKraInner Γ μ k f‖ ≤ ∏_ω |||f ω|||_k`
  (`norm_hostKraInner_le`). *Route:* by the defining formula and the Cauchy–Schwarz inequality,
  `‖∫ F'(x') * conj (F''(x'')) dμ^[k]‖² ≤ (∫ F' ⊗ conj F') * (∫ F'' ⊗ conj F'')`; apply this in
  each of the `k` coordinates in turn, using the invariance of `μ^[k]` under permutations of the
  coordinates;
- `|||·|||_k` is a seminorm on `L^{2^k}(μ)`: `|||f + f'|||_k ≤ |||f|||_k + |||f'|||_k` and
  `|||c • f|||_k = ‖c‖ * |||f|||_k`; and `|||conj ∘ f|||_k = |||f|||_k`,
  `|||g · f|||_k = |||f|||_k` for `g : Γ`;
- `|||f|||_k ≤ ‖f‖_{L^{2^k}(μ)}`, and **monotonicity** `|||f|||_k ≤ |||f|||_{k+1}` for
  `f ∈ L^{2^{k+1}}(μ)` (`hostKraSeminorm_le_succ`), by Gowers–Cauchy–Schwarz in dimension `k + 1`
  for the family with `f` on the vertices `Fin.cons false ω` and `1` on the others;
- **pullback.** For a factor map `π : X → Y` and `f ∈ L^{2^k}(ν)`,
  `|||f ∘ π|||_k = |||f|||_k`, by §0.4;
- **ergodic decomposition.** `|||f|||_k ^ 2^k = ∫ |||f|||_{k, μ_x} ^ 2^k dμ(x)`, where
  `|||·|||_{k, μ_x}` is the seminorm of the ergodic component `μ_x`, by §0.2.

*Needs:* §§0.2–0.4; Mathlib `MeasureTheory.MemLp`; Tau Ceti `TauCeti.DiscreteCube.conjPow`,
`TauCeti.DiscreteCube.integrable_prod_conjPow_comp`.

**Checks.**

- For the trivial action, `|||f|||_k = ‖f‖_{L^{2^k}(μ)}`: the cube measure is diagonal and the
  integrand is `‖f x‖ ^ 2^k`.
- For a weakly mixing system, `|||f|||_k = ‖∫ f dμ‖` for every `k`, the cube measure being a
  product. So `|||·|||_k` is not a norm in general.
- The definition with the product `∏_ω f (x ω)` without conjugations is not nonnegative: for an
  ergodic system, `k = 1` and the constant `f = Complex.I` it gives `(∫ f dμ)² = -1`.

### 1.2 The cases `k = 1` and `k = 2`

Prove:

- `|||f|||_1 = ‖E(f | 𝓘)‖_{L²(μ)}` for `f ∈ L²(μ)`, `𝓘` being the invariant σ-algebra of `X`. If
  `μ` is ergodic, `|||f|||_1 = ‖∫ f dμ‖`;
- **`k = 2`, ergodic.** Let `μ` be ergodic and choose for each `λ` in the eigenvalue group
  `eigenvalueGroup Γ μ` an eigenfunction `e_λ` of modulus `1`
  (ExtensionsAndCocyclesOfMeasurePreservingSystems §1.1). For `f ∈ L⁴(μ)`,
  `|||f|||_2 ^ 4 = ∑' λ, ‖∫ f * conj e_λ dμ‖ ^ 4` (`hostKraSeminorm_two_pow_four`; Host–Kra,
  *Nonconventional ergodic averages and nilmanifolds*, §3.2; Host–Kra, *Nilpotent Structures in
  Ergodic Theory*, Ch. 8, §1). So `|||f|||_2 = 0` exactly when `f` is orthogonal to every
  eigenfunction, that is, when `E(f | kroneckerFactor Γ μ) = 0`.

*Needs:* §1.1; ExtensionsAndCocyclesOfMeasurePreservingSystems §§1.1, 1.3, 1.4;
ClassicalErgodicTheory §2.5.

**Checks.**

- For the rotation of `ZMod N` this is the identity `‖f‖_{U²}⁴ = ∑_ξ ‖f̂ ξ‖⁴` of
  GowersUniformityNorms §4.2.
- For an irrational rotation of the circle and `f x = exp (2πi x)`, `|||f|||_1 = 0` and
  `|||f|||_2 = 1`: monotonicity can be strict.

### 1.3 The inductive formula

Prove, for `k ≥ 1`, `f ∈ L^{2^{k+1}}(μ)` and every Følner sequence of `Γ`:

`|||f|||_{k+1} ^ 2^(k+1) = Av_g |||f * conj (g · f)|||_k ^ 2^k`

(`hostKraSeminorm_succ_pow`; Host–Kra, *Nonconventional ergodic averages and nilmanifolds*,
§3.5; Bergelson–Tao–Ziegler, Appendix A), and for `k = 0`, with `f ∈ L²(μ)`,
`|||f|||_1 ^ 2 = Av_g ∫ f * conj (g · f) dμ`.

*Route.* With `F = ⨂_ω conjPow ω ∘ f` on `X^[k]`, which lies in `L²(μ^[k])`, the defining
formula gives `|||f|||_{k+1} ^ 2^(k+1) = ‖E(F | 𝓘^[k])‖²`, and the mean ergodic theorem for the
diagonal action on `L²(μ^[k])` gives `‖E(F | 𝓘^[k])‖² = Av_g ∫ F * conj (g · F) dμ^[k]`.

*Needs:* §1.1; ClassicalErgodicTheory §2.5; Tau Ceti `amenable_iff_exists_seq`,
`Amenable.of_commGroup`.

**Checks.**

- For `Γ = Multiplicative ℤ` and the Følner sequence of intervals this is
  `|||f|||_{k+1} ^ 2^(k+1) = lim N⁻¹ ∑_{n < N} |||f * conj (f ∘ T^n)|||_k ^ 2^k`.
- For a finite rotation `ZMod N` it is the inductive formula
  `‖f‖_{U^{k+1}} ^ 2^(k+1) = 𝔼_h ‖Δ_h f‖_{U^k} ^ 2^k` of GowersUniformityNorms §3.2.

### 1.4 Dual functions

For `k ≥ 1` and `f ∈ L^{2^k}(μ)` define the *dual function* `hostKraDual Γ μ k f`, written
`𝒟_k f`, as the function on `X` with

`∫ h * conj (𝒟_k f) dμ = ∫ h(x 0) * ∏_{ω ≠ 0} conjPow ω (f (x ω)) dμ^[k](x)` for all bounded `h`;

that is, `𝒟_k f = E(∏_{ω ≠ 0} conjPow ω (conj (f (x ω))) | x 0)`, the conditional expectation of
the function on `X^[k]` on the coordinate at the vertex `0`, regarded as a function on `X`. This
is the convention of GowersUniformityNorms §3.3. Prove (Host–Kra, *Nilpotent Structures in Ergodic
Theory*, Ch. 8, §4):

- `𝒟_k f ∈ L^q(μ)` for `q = 2^k / (2^k - 1)`, with `‖𝒟_k f‖_q ≤ ‖f‖_{L^{2^k}} ^ (2^k - 1)`, and
  `‖𝒟_k f‖_∞ ≤ ‖f‖_∞ ^ (2^k - 1)` for bounded `f`;
- `∫ f * conj (𝒟_k f) dμ = |||f|||_k ^ 2^k` (`integral_mul_conj_hostKraDual`);
- `‖∫ h * conj (𝒟_k f) dμ‖ ≤ |||h|||_k * |||f|||_k ^ (2^k - 1)` for `h ∈ L^{2^k}(μ)`, by
  Gowers–Cauchy–Schwarz; hence
  `|||f|||_k = sup {‖∫ f * conj (𝒟_k h) dμ‖ | |||h|||_k ≤ 1}`;
- `𝒟_1 f = E(f | 𝓘)`;
- `𝒟_k (g · f) = g · 𝒟_k f` for `g : Γ`, and `𝒟_k (f ∘ π) = (𝒟_k f) ∘ π` for a factor map `π`;
- **recursion.** For bounded `f` and every Følner sequence,
  `𝒟_{k+1} f = Av_g (g · f) * 𝒟_k (f * conj (g · f))`, the averages converging weakly in
  `L²(μ)`.

*Needs:* §§1.1, 1.3; ClassicalErgodicTheory §2.5; Mathlib `MeasureTheory.condExp`.

**Checks.**

- For the trivial action, `𝒟_k f = ‖f‖ ^ (2^k - 2) * f`.
- For an ergodic system and `k = 2`, with the notation of §1.2,
  `𝒟_2 f = ∑' λ, ‖c_λ‖ ^ 2 * c_λ • e_λ` where `c_λ = ∫ f * conj e_λ dμ`; pairing with `f` gives
  `∑' λ, ‖c_λ‖ ^ 4`.

## Layer 2: the factors `Z_k`

### 2.1 Construction

For `k : ℕ` define `hostKraFactor Γ μ k`, written `Z_k` or `Z_k(X)`, as the collection of
measurable sets `A ⊆ X` such that `∫ x in A, h x dμ = 0` for every bounded measurable `h` with
`|||h|||_{k+1} = 0`. Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*,
Definition 4.1 and Lemmas 4.2–4.3, where the factors are defined for an ergodic transformation
by the description in the cube below; Bergelson–Tao–Ziegler, Appendix A):

- `Z_k` is a factor σ-algebra of `X` (`isFactorAlgebra_hostKraFactor`), and for bounded `f`,
  `|||f|||_{k+1} = 0` if and only if `E(f | Z_k) = 0` (`hostKraSeminorm_succ_eq_zero_iff`).
  Moreover `|||f|||_{k+1} = |||E(f | Z_k)|||_{k+1}` for bounded `f`, and `|||·|||_{k+1}` is a
  norm on `L^∞(Z_k)`. *Route:* for ergodic `μ`, by the description in the cube of
  the next item, whose sets visibly form a σ-algebra, and which contains the dual functions
  because the functions on `X^[k+1]` invariant under all side transformations are the functions
  of the coordinate `0` (§0.3); in general, by the ergodic decomposition of §1.1;
- **description in the cube.** If `μ` is ergodic, a measurable set `A ⊆ X` belongs to `Z_k` if
  and only if `{x : X^[k+1] | x 0 ∈ A}` is `μ^[k+1]`-almost everywhere equal to a set measurable
  with respect to the coordinates `x ω`, `ω ≠ 0`;
- **dual functions.** For bounded `f`, `𝒟_{k+1} f` is `Z_k`-measurable, and the linear span of
  the functions `𝒟_{k+1} f`, `f` bounded, is dense in `L¹(Z_k)`;
- **monotonicity.** `Z_k ≤ Z_{k+1} mod μ`, by §1.1;
- `Z_0 = TauCeti.aeSMulInvariants Γ μ mod μ`. If `μ` is ergodic, `Z_0` is trivial and
  `Z_1 = kroneckerFactor Γ μ mod μ` (`hostKraFactor_one_eq_kroneckerFactor`), by §1.2;
- **ergodic decomposition.** A bounded `f` has `E(f | Z_k) = 0` for `μ` if and only if it has
  `E(f | Z_k(μ_x)) = 0` for almost every ergodic component `μ_x`.

*Needs:* §§1.1, 1.2, 1.4; ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.1, 1.1; Mathlib
`MeasureTheory.condExp`.

**Checks.**

- For the trivial action every `|||·|||_k` is a norm and `Z_k` is the full σ-algebra for all
  `k`.
- For a weakly mixing system `Z_k` is trivial for all `k`.
- For an ergodic rotation of a compact abelian group `Z_1` is everything, so `Z_k` is everything
  for `k ≥ 1`, and `Z_0` is trivial.
- For Anzai's skew product `(x, y) ↦ (x + a, y + x)` of the torus, `Z_1` is the first coordinate
  and `Z_2` is everything: the function `exp (2πi y)` has `|||·|||_2 = 0` and `|||·|||_3 = 1`.

### 2.2 Relative independence and functoriality

Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, Propositions 4.6 and 4.7):

- **Relative independence.** For bounded `f_ω`, `ω : Fin (k+1) → Bool`,
  `∫ ⨂_ω f_ω dμ^[k+1] = ∫ ⨂_ω E(f_ω | Z_k) dμ^[k+1]` (`integral_cubeMeasure_condExp`), and `Z_k`
  is the smallest factor σ-algebra `𝓐` modulo `μ` for which this identity holds with `𝓐` in place
  of `Z_k`;
- **Invariant sets.** Every set in `𝓘^[k]` is `μ^[k]`-almost everywhere equal to a set measurable
  with respect to the σ-algebra generated by the maps `x ↦ x ω` to `(X, Z_k)`
  (`aeSMulInvariants_cubeMeasure_le`);
- **Functoriality.** For a factor map `π : X → Y`, `π⁻¹(Z_k(Y))` is the meet modulo `μ` of
  `Z_k(X)` and `π⁻¹(Y)` (`comap_hostKraFactor`). So `π` induces a factor map from the factor of
  `Z_k(X)` to the factor of `Z_k(Y)`, and `E(f ∘ π | Z_k(X)) = E(f | Z_k(Y)) ∘ π`;
- **Cube measures of `Z_k`.** If `p : X → W` is the factor map of `Z_k(X)`, then `Z_k(W)` is the
  full σ-algebra of `W` modulo null sets, and `Z_j(W)` corresponds to `Z_j(X)` for `j ≤ k`;
- for an automorphism `S` of the system, `S⁻¹(Z_k) = Z_k mod μ`.

*Needs:* §§0.4, 1.1, 2.1; ExtensionsAndCocyclesOfMeasurePreservingSystems §0.1.

**Checks.**

- For `k = 1` and `μ` ergodic the second item is ExtensionsAndCocyclesOfMeasurePreservingSystems
  §1.4 for `Y = X`: the invariant sets of `X × X` are measurable over the Kronecker factors.
- For `X = Y × W` with `W` weakly mixing, `Z_k(X) = π⁻¹(Z_k(Y)) mod μ`.

### 2.3 Systems of order `k`

A system is *of order `k`* (`IsOfOrder Γ μ k`) when `hostKraFactor Γ μ k` is the full σ-algebra
modulo `μ`. Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*,
Definition 4.10 and Proposition 4.11):

- the system is of order `k` if and only if `|||f|||_{k+1} = 0` implies `f = 0` almost everywhere
  for bounded `f`;
- a system of order `k` is of order `k + 1`;
- a factor of a system of order `k` is of order `k`, and the factor of `Z_k(X)` is of order `k`;
- every factor of `X` that is of order `k` is contained in `Z_k(X)` modulo `μ`: `Z_k(X)` is the
  largest factor of order `k`;
- an inverse limit (ExtensionsAndCocyclesOfMeasurePreservingSystems §0.2) of systems of order `k`
  is of order `k`;
- an ergodic system is of order `0` exactly when `μ` is a point mass modulo null sets, and of
  order `1` exactly when it is a compact system, that is, isomorphic to an ergodic rotation of a
  compact metrizable abelian group (ExtensionsAndCocyclesOfMeasurePreservingSystems §1.3);
- a system is of order `k` if and only if almost every ergodic component is.

*Needs:* §§2.1–2.2; ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.2, 1.1, 1.3.

**Checks.**

- Anzai's skew product is of order `2` and not of order `1`.
- A Bernoulli shift is of order `k` for no `k`.
- The trivial action on a nontrivial space is of order `0` and is not ergodic: order `0` means
  that the action is trivial modulo null sets, not that the space is a point.

## Layer 3: characteristic factors for arithmetic progressions

### 3.1 The van der Corput lemma in a Hilbert space

Let `H` be a real or complex Hilbert space and `ξ : ℕ → H` a bounded sequence. Prove (Host–Kra,
*Nonconventional ergodic averages and nilmanifolds*, Appendix D; Host–Kra, *Nilpotent Structures
in Ergodic Theory*, Ch. 21, §1):

`limsup_N ‖N⁻¹ ∑_{n < N} ξ n‖ ^ 2 ≤ limsup_M M⁻¹ ∑_{m < M} γ m`, where
`γ m = limsup_N ‖N⁻¹ ∑_{n < N} ⟪ξ (n + m), ξ n⟫‖`

(`limsup_norm_average_sq_le`). In particular, if `M⁻¹ ∑_{m < M} γ m → 0`, then
`N⁻¹ ∑_{n < N} ξ n → 0` in norm. Prove the same statements with averages over `n ∈ [a_N, b_N)`
for sequences with `b_N - a_N → ∞`.

*Needs:* Mathlib `InnerProductSpace`, `Filter.limsup`.

**Checks.**

- For `H = ℂ` and `ξ n = exp (2πi n a)` with `a` irrational, `γ m = 1` for every `m`; the lemma
  gives nothing, although the averages of `ξ` tend to `0`. For `ξ n = exp (2πi n² a)`,
  `γ m = 0` for `m ≥ 1` and the lemma applies.
- For a constant sequence `ξ n = v` both sides are `‖v‖²`.

### 3.2 Arithmetic progressions

Let `T : X ≃ᵐ X` be an ergodic measure-preserving map of a standard Borel probability space, with
`Γ = Multiplicative ℤ` acting by its powers. Prove (Host–Kra, *Nonconventional ergodic averages
and nilmanifolds*, Theorem 12.1; Host–Kra, *Nilpotent Structures in Ergodic Theory*, Ch. 21,
§2):

- for `k ≥ 1` and measurable `f_1, …, f_k` with `‖f_j‖_∞ ≤ 1`,
  `limsup_N ‖N⁻¹ ∑_{n < N} ∏_{j=1}^k f_j ∘ T^(j n)‖_{L²(μ)} ≤ min_ℓ ℓ * |||f_ℓ|||_k`
  (`limsup_norm_average_le_hostKraSeminorm`). *Route:* induction on `k` by §3.1 with
  `ξ n = ∏_j f_j ∘ T^(j n)`, the invariance of `μ` under `T^n`, the inductive hypothesis applied to
  the `k - 1` functions `f_j * conj (f_j ∘ T^(j m))`, `j ≥ 2`, after composing with `T^(-n)`, and
  §1.3;
- **characteristic factor.** If `E(f_ℓ | Z_{k-1}) = 0` for some `ℓ`, the averages tend to `0` in
  `L²(μ)`. Hence for bounded `f_j`,
  `N⁻¹ ∑_{n < N} (∏_j f_j ∘ T^(j n) - ∏_j E(f_j | Z_{k-1}) ∘ T^(j n)) → 0` in `L²(μ)`
  (`tendsto_average_sub_condExp_hostKraFactor`);
- the same statements for averages over `n ∈ [a_N, b_N)` with `b_N - a_N → ∞`;
- for `k = 1` this is the mean ergodic theorem, and for `k = 2` it is the statement that the
  Kronecker factor is characteristic for `N⁻¹ ∑ (f_1 ∘ T^n) * (f_2 ∘ T^(2n))`.

*Needs:* §§1.1, 1.3, 2.1, 3.1; ClassicalErgodicTheory §§0.1, 2.5.

**Checks.**

- The index of the seminorm cannot be lowered. For Anzai's skew product
  `T (x, y) = (x + a, y + x)` and `f (x, y) = exp (2πi y)`,
  `f (T^n p) ^ 3 * conj (f (T^(2n) p)) ^ 3 * f (T^(3n) p) = f p` for every `n` and `p`. So for
  `k = 3` and `f_1 = f ^ 3`, `f_2 = conj f ^ 3`, `f_3 = f` the averages are constantly `f`, of
  norm `1`, although `|||f_3|||_2 = 0`; and `|||f_ℓ|||_3 = 1` for each `ℓ`, in agreement with
  the bound.
- For a weakly mixing `T` the right-hand side is `min_ℓ ℓ * ‖∫ f_ℓ‖`, and the averages converge
  to `∏_j ∫ f_j`.

## Layer 4: comparison with Gowers norms

### 4.1 Rotations of compact abelian groups

Let `K` be a compact metrizable abelian group, written additively, with Haar probability measure
`m_K`, and let `c : Γ →* Multiplicative K` have dense range, so that `g • x = c g + x` is an
ergodic system (ExtensionsAndCocyclesOfMeasurePreservingSystems §1.2). Prove:

- `(m_K)^[k]` is the image of `m_K.prod (Measure.pi fun _ : Fin k ↦ m_K)` under
  `(x, h) ↦ fun ω ↦ x + DiscreteCube.shift ω h` (`cubeMeasure_rotation`); it is the Haar
  probability measure of the closed subgroup of `K^[k]` that is the image of this map;
- for `f ∈ L^{2^k}(m_K)` and `k ≥ 1`,
  `hostKraSeminorm Γ m_K k f = MeasureTheory.gowersNorm m_K k f` and
  `hostKraInner Γ m_K k f = MeasureTheory.gowersInner m_K k f`, the right-hand sides being those
  of GowersUniformityNorms §3.2 (`hostKraSeminorm_rotation`);
- `hostKraDual Γ m_K k f = MeasureTheory.gowersDual m_K k f` almost everywhere
  (GowersUniformityNorms §3.3).

*Route.* Induction on `k`. The invariant functions of the diagonal action on the cube subgroup
are the functions of `h`, by density of the range of `c`; so the relatively independent square
over them is the image of Haar measure of `K × K × K^k` under
`(x, x₀, h) ↦ ((x + ω·h)_ω, (x + x₀ + ω·h)_ω)`.

*Needs:* §§0.2, 1.1, 1.4; ExtensionsAndCocyclesOfMeasurePreservingSystems §1.2;
GowersUniformityNorms §§0.1, 0.2, 3.2, 3.3; Tau Ceti `TauCeti.DiscreteCube.shift`.

**Checks.**

- Density of the range is needed: for the trivial homomorphism `c`, `|||f|||_1 = ‖f‖_{L²}`,
  whereas `gowersNorm m_K 1 f = ‖∫ f‖`.
- For `K = ZMod N` and `c` generated by `1`, this is the description of `μ^[2]` in the Checks of
  §0.2.
- By GowersUniformityNorms §4.2 the norm `‖·‖_{U^2}` of a compact abelian group is definite, in
  agreement with `Z_1` being everything for a rotation.

## Downstream consumers

The comparison of §4.1 is the only point of contact with GowersUniformityNorms, which builds no
seminorms on measure-preserving systems.

## Scope and ownership

This roadmap owns:

- the cube spaces `X^[k]` of a measurable space, their faces, side transformations and
  symmetries (§0.1);
- the cube measures `μ^[k]` of a system of a countable commutative group and their invariance
  and functoriality (Layer 0);
- the Host–Kra seminorms, the Gowers–Cauchy–Schwarz inequality for them, the inductive formula
  and the dual functions (Layer 1);
- the factors `Z_k`, their functoriality, and the systems of order `k` (Layer 2);
- the van der Corput lemma for bounded sequences in a Hilbert space, and the characteristic
  factors of the averages along arithmetic progressions for one ergodic transformation
  (Layer 3);
- the identification of the seminorms of a rotation with Gowers norms (Layer 4).

The following belong elsewhere.

- The Gowers norms and box norms of compact abelian groups and of finite sets, with their
  inverse theory, belong to GowersUniformityNorms; the discrete cube `Fin k → Bool`, `conjPow`
  and `shift` are its §0.1.
- Factor σ-algebras, inverse limits, the Kronecker factor, the invariant sets of a product,
  cocycles and group extensions belong to ExtensionsAndCocyclesOfMeasurePreservingSystems.
- Factor maps, joinings, weak mixing and the mean ergodic theorem along Følner sequences belong
  to ClassicalErgodicTheory, and the ergodic decomposition to
  GeometryOfNumbersAndQuadraticArithmetic §4.2.
- The structure of the systems of order `k`, that is, their description as inverse limits of
  nilsystems, the convergence of the averages of §3.2, and the cube measures of nilsystems are
  not part of this roadmap.
- Seminorms for actions of groups that are not commutative, and the seminorms attached to
  several commuting transformations with different transformations in different directions of
  the cube, are not part of this roadmap.
- Characteristic factors for polynomial averages are not part of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/MeasureTheory/Group/Action.lean`: `MeasureTheory.SMulInvariantMeasure`.
  `Mathlib/Dynamics/Ergodic/Action/Basic.lean`: `ErgodicSMul`.
- `Mathlib/Probability/Kernel/Condexp.lean`: `ProbabilityTheory.condExpKernel`.
  `Mathlib/MeasureTheory/Measure/GiryMonad.lean`: `MeasureTheory.Measure.bind`.
- `Mathlib/MeasureTheory/Constructions/Pi.lean`: `MeasureTheory.Measure.pi`.
  `Mathlib/MeasureTheory/MeasurableSpace/Embedding.lean`: `MeasurableEquiv.piFinSuccAbove`.
- `Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean`: `MeasureTheory.MemLp`.
- `Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean`: `MeasureTheory.condExp`.
- `Mathlib/Data/Fin/Tuple/Basic.lean`: `Fin.cons`, `Fin.consEquiv`.
- `Mathlib/Order/LiminfLimsup.lean`: `Filter.limsup`.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/Combinatorics/Additive/GowersNorm/DiscreteCube.lean`: `TauCeti.DiscreteCube.conjPow`,
  `TauCeti.DiscreteCube.shift`, `TauCeti.DiscreteCube.prod_cons`,
  `TauCeti.DiscreteCube.conjPow_cons`.
- `TauCeti/Combinatorics/Additive/GowersNorm/Integrability.lean`:
  `TauCeti.DiscreteCube.integrable_prod_conjPow_comp`, the integrability of a product over the
  vertices of functions in `L^{2^k}` composed with measure-preserving maps.
- `TauCeti/Dynamics/Ergodic/Action/AEInvariants.lean`: `TauCeti.aeSMulInvariants`.
- `TauCeti/Dynamics/Ergodic/Action/ComponentKernel.lean`: `TauCeti.actionComponentKernel` and
  `TauCeti.condExp_aeSMulInvariants_ae_eq_integral_actionComponentKernel`.
- `TauCeti/Dynamics/Ergodic/Action/Factor.lean`: `TauCeti.IsFactorMapSMul`.
- `TauCeti/GroupTheory/Amenable/Abelian.lean`: `Amenable.of_commGroup`.
  `TauCeti/GroupTheory/Amenable/DiscreteFoelner.lean`: `amenable_iff_exists_seq`.

### From TauCetiRoadmap.ExtensionsAndCocyclesOfMeasurePreservingSystems

- §0.1: factor σ-algebras, their realization as factors, the relations modulo null sets, the
  meet modulo `μ`. §0.2: inverse limits of sequences of systems.
- §1.1: `kroneckerFactor`, eigenfunctions and `eigenvalueGroup` of an ergodic action of a
  commutative group. §1.2: ergodicity of a rotation with dense range. §1.3: the Kronecker factor
  as a rotation `(Z, c)` and the classification of compact ergodic systems.
- §1.4: the invariant sets of a product are measurable over the Kronecker factors, and the
  ergodic decomposition `μ.prod μ = ∫ μ_s dm_Z(s)`.

### From TauCetiRoadmap.ClassicalErgodicTheory

- §0.1: factor maps and isomorphism modulo null sets. §0.8: relatively independent joinings.
- §2.4: weak mixing of a system and ergodicity of its products.
- §2.5: the mean ergodic theorem along a Følner sequence of a countable amenable group, with the
  limit identified as the conditional expectation on the invariant σ-algebra.

### From TauCetiRoadmap.GeometryOfNumbersAndQuadraticArithmetic

- §4.2: `ActionErgodicKernel` and `exists_actionErgodicKernel`, the ergodic decomposition of a
  measure-preserving action of a countable group.

### From TauCetiRoadmap.GowersUniformityNorms

- §0.1: the discrete cube. §0.2: measured abelian groups. §3.2: `gowersInner`, `gowersNorm`.
  §3.3: `gowersDual` and its sign convention. §4.2: the Fourier formula for `U²`.

## References

- V. Bergelson, T. Tao and T. Ziegler, *An inverse theorem for the uniformity seminorms
  associated with the action of `F_p^∞`*, Geom. Funct. Anal. 19 (2010), 1539–1596: Appendix A.
- B. Host and B. Kra, *Nonconventional ergodic averages and nilmanifolds*, Ann. of Math. 161
  (2005), 397–488: §§2–4, Theorem 12.1, Appendix D.
- B. Host and B. Kra, *Nilpotent Structures in Ergodic Theory*, Mathematical Surveys and
  Monographs 236, American Mathematical Society, 2018: Ch. 6, §1; Ch. 8, §§1–4; Ch. 9, §§1–2;
  Ch. 21, §§1–2.
