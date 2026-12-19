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
  `N⁻¹ ∑_{n < N} ∏_j f_j ∘ T^{jn}` has upper limit at most `max ℓ (√k) * |||f_ℓ|||_k` for each
  `ℓ`, so at most `k * min_ℓ |||f_ℓ|||_k`. So these averages are unchanged in the limit when
  each `f_j` is replaced by its conditional expectation on `Z_{k-1}`.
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
- **Cube spaces.** `X^[k]` is `Cube k X = (Fin k → Bool) → X` with the product σ-algebra, and `Γ`
  acts on it diagonally, `(g • x) ω = g • x ω`, which is Mathlib's `Pi.instSMul`. The space
  `X^[0]` is identified with `X` by `x ↦ fun _ ↦ x`. The *halves* of `x : X^[k+1]` are
  `x' = fun ω ↦ x (Fin.cons false ω)` and `x'' = fun ω ↦ x (Fin.cons true ω)` in `X^[k]`
  (`halves`), and `x ↦ (x', x'')` identifies `X^[k+1]` with `X^[k] × X^[k]`, with inverse
  `unhalve`.
- **Averages.** A *Følner sequence* of `Γ` is a left Følner sequence of finite sets in the sense of
  ClassicalErgodicTheory §2.5; one exists because a countable commutative group is amenable
  (Tau Ceti `TauCeti.Amenable.of_commGroup`, `TauCeti.amenable_iff_exists_seq`). For a Følner
  sequence `(F_n)`, `Av_g a(g)` denotes the limit of `#(F_n)⁻¹ ∑ g ∈ F_n, a g` when it exists.
  Every statement with `Av_g` asserts that the limit exists for every Følner sequence and names the
  mode of convergence.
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

(Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, §2.1 and Definition 2.1, and
Definition 3.2 for the side transformations.)

*Needs:* Mathlib `Fin.cons`, `Fin.consEquiv`, `MeasurableEquiv.piFinSuccAbove`,
`StandardBorelSpace`; Tau Ceti `TauCeti.DiscreteCube.conjPow`, `TauCeti.DiscreteCube.prod_cons`.

**Checks.**

- `X^[1]` is `X × X` with `x' = x_false` and `x'' = x_true`; `sideSMul 0 g (x, y) = (x, g • y)`;
  the reflection swaps the two coordinates.
- In `X^[2]`, `sideSMul 0 g` moves the two vertices with first coordinate `true` and
  `sideSMul 1 g` those with second coordinate `true`; their composite moves the vertex
  `(true, true)` by `g * g`. So the composite is not the diagonal action of `g`, and the vertex
  `0` is fixed by every side transformation.
- For a noncommutative group `Γ` acting on itself by left multiplication, `sideSMul 0 g` commutes
  with the diagonal action of `h` only when `g` and `h` commute: on `X^[1]` the two composites send
  `(x, y)` to `(h * x, g * h * y)` and to `(h * x, h * g * y)`. For an action that is not free
  this can fail: for `Equiv.Perm (Fin 3)` acting on `Bool` through the sign, the two composites
  agree for all `g` and `h`.

### 0.2 The cube measures

Let `(X, μ)` be a system. Define measures `cubeMeasure Γ μ k` on `X^[k]`, written `μ^[k]`, by
recursion: `μ^[0]` is the image of `μ` under `x ↦ fun _ ↦ x`, and `μ^[k+1]` is the image under
the inverse `unhalve` of the half map of the measure `∫ κ_x × κ_x dμ^[k](x)` on `X^[k] × X^[k]`
(the step `cubeStep`), where `κ = TauCeti.actionComponentKernel Γ μ^[k]` is the conditional law
given the σ-algebra `𝓘^[k] = TauCeti.aeSMulInvariants Γ μ^[k]` of invariant sets of the diagonal
action. The recursion uses that `μ^[k]` is a probability measure invariant under the diagonal
action, which is proved with it. Prove (Host–Kra, *Nonconventional ergodic averages and
nilmanifolds*, §§3.1–3.2 and formulas (3), (5) and (7), for an ergodic transformation;
Bergelson–Tao–Ziegler, Appendix A):

- `μ^[k]` is a probability measure (`isProbabilityMeasure_cubeMeasure`), invariant under the
  diagonal action of `Γ` (`smulInvariantMeasure_cubeMeasure`);
- **defining formula.** For bounded measurable `F', F''` on `X^[k]`,
  `∫ F'(x') * F''(x'') dμ^[k+1](x) = ∫ E(F' | 𝓘^[k]) * E(F'' | 𝓘^[k]) dμ^[k]`. So `μ^[k+1]` is the
  relatively independent self-joining of `(X^[k], μ^[k])` over its invariant σ-algebra, and it does
  not depend on the choice of the kernel;
- **marginals.** The image of `μ^[k]` under each coordinate `x ↦ x ω` is `μ`
  (`map_eval_cubeMeasure`), and the image under each half is `μ^[k-1]`;
- `μ^[1] = ∫ μ_x × μ_x dμ(x)` for the ergodic decomposition `x ↦ μ_x` of `μ`. If `μ` is ergodic,
  `μ^[1] = μ.prod μ`, and in the halves `μ^[2] = ∫ μ_s × μ_s dm_Z(s)` for the ergodic
  decomposition `μ.prod μ = ∫ μ_s dm_Z(s)` of ExtensionsAndCocyclesOfMeasurePreservingSystems
  §1.4;
- **iteration.** Under the identification of `(X^[k])^[ℓ]` with `X^[k+ℓ]` that splits a vertex of
  the `(k+ℓ)`-cube into its first `ℓ` and last `k` coordinates, the `ℓ`-th cube measure of the
  system `(X^[k], μ^[k])` with the diagonal action is `μ^[k+ℓ]`;
- **ergodic decomposition.** If `x ↦ μ_x` is the ergodic decomposition of `μ`, then
  `μ^[k] = ∫ (μ_x)^[k] dμ(x)` for every `k`;
- **weak mixing.** If the system is weakly mixing, `μ^[k]` is the product measure
  `Measure.pi fun _ ↦ μ` for every `k`.

*Needs:* §0.1; ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.1, 1.4; ClassicalErgodicTheory
§§0.8, 2.4; GeometryOfNumbersAndQuadraticArithmetic §4.2; Mathlib `MeasureTheory.Measure.bind`,
`ProbabilityTheory.condExpKernel`, `MeasureTheory.Measure.pi`; Tau Ceti
`TauCeti.actionComponentKernel`, `TauCeti.aeSMulInvariants`.

**Checks.**

- For the trivial action of `Γ`, every set is invariant, `κ_x` is the point mass at `x`, and
  `μ^[k]` is the image of `μ` under the diagonal map `x ↦ fun _ ↦ x` for every `k`.
- For `N ≥ 2` and the rotation `x ↦ x + 1` of `ZMod N` with the uniform measure, `μ^[1]` is
  uniform on `ZMod N × ZMod N`; its invariant sets are the unions of the lines `{y - x = c}`; and
  `μ^[2]` is the uniform measure on the `N³` points `(x, x + a, x + b, x + a + b)`. It is not the
  product measure, which has `N⁴` atoms.
- The measure `∫ κ_x × κ_x dμ^[k]` is not `μ^[k] × μ^[k]`, which is its value only when
  `μ^[k]` is ergodic for the diagonal action.

### 0.3 Side transformations and symmetries

Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, Lemma 3.3,
Propositions 3.4 and 3.7 and Corollaries 3.5 and 3.8, for an ergodic transformation;
Bergelson–Tao–Ziegler, Appendix A):

- `μ^[k]` is invariant under every side transformation `sideSMul i g`
  (`map_sideSMul_cubeMeasure`). *Route:* for `i = 0` the measure `κ_x × κ_x` is invariant under
  `id × g`, since `κ_x` is invariant under the diagonal action; for `i.succ`, the map
  `sideSMul i g` of `X^[k]` preserves `μ^[k]` by induction and commutes with the diagonal action,
  hence preserves `𝓘^[k]`, and the defining formula of §0.2 is preserved;
- `μ^[k]` is invariant under the symmetries of the cube of §0.1. *Route:* induction on the
  dimension, for every system at once. The symmetries are generated by the reflection in the
  coordinate `0`, the symmetries fixing the coordinate `0`, and the transposition of the coordinates
  `0` and `1`. The reflection in the coordinate `0` swaps the halves, which preserves
  `∫ κ_x × κ_x dμ^[k]`. A symmetry fixing the coordinate `0` acts on both halves by one symmetry `S`
  of `X^[k]`; `S` preserves `μ^[k]` by induction and commutes with the diagonal action, hence
  preserves `𝓘^[k]`, and the defining formula is preserved. For the transposition `τ` of the
  coordinates `0` and `1` of `X^[k+2]`:
  1. by the iteration item of §0.2 with `ℓ = 2`, `μ^[k+2]` is the measure `ν^[2]` of the system
     `(Y, ν) = (X^[k], μ^[k])` with the diagonal action, and `τ` is the map
     `(y_00, y_01, y_10, y_11) ↦ (y_00, y_10, y_01, y_11)` of `Y^[2]`, the first index being the
     coordinate `0`; so it suffices that `ν^[2]` is `τ`-invariant for every system `(Y, ν)`;
  2. by the ergodic decomposition item of §0.2, `ν^[2] = ∫ (ν_y)^[2] dν(y)` with `ν_y` ergodic,
     and `τ` is one measurable map, so it suffices to take `ν` ergodic;
  3. for ergodic `ν`, with `(Z, c)` and `ν_s` as in §0.2 and
     ExtensionsAndCocyclesOfMeasurePreservingSystems §1.4, `ν^[2] = ∫ ν_s × ν_s dm_Z(s)`, so
     for bounded `f_00, f_01, f_10, f_11` on `Y`, writing `f̃ = E(f | Z)` as a function on `Z`
     and substituting `w = t * z`, `∫ ⨂ f_ω dν^[2]` is the integral over `(z, s, t)` with
     respect to `m_Z × m_Z × m_Z` of
     `f̃_00 z * f̃_01 (s * z) * f̃_10 (t * z) * f̃_11 (s * t * z)` (Host–Kra formula (9));
  4. this expression is symmetric under exchanging `f_01` and `f_10`, by exchanging `s` and `t`,
     `Z` being commutative; as the products `⨂ f_ω` of bounded functions determine a finite
     measure on `Y^[2]`, `ν^[2]` is `τ`-invariant. The steps use the iteration, ergodic
     decomposition and `μ^[2]` items of §0.2, none of which uses this one;
- **faces.** The image of `μ^[k]` under restriction to any `ℓ`-dimensional face of §0.1 is
  `μ^[ℓ]`. *Route:* a symmetry of the cube carries the face to the face on which the first
  `k - ℓ` coordinates are `false`, restriction to which is the half map `x ↦ x'` applied `k - ℓ`
  times; use the previous item and the marginals of the halves in §0.2;
- **ergodicity.** If `μ` is ergodic, then `μ^[k]` is ergodic for the action of the group
  `Γ × (Fin k → Γ)` generated by the diagonal action and the side transformations. *Route:* a
  bounded function `F` on `X^[k]` invariant under this group is invariant under every
  `sideSMul i g`, so by the item **functions of the vertex `0`** below it is almost everywhere
  `φ (x 0)`; as the law of `x 0` under `μ^[k]` is `μ` (§0.2), the invariance of `F` under the
  diagonal action makes `φ` invariant under `Γ` modulo `μ`, and `φ` is almost everywhere constant
  because `μ` is ergodic;
- a bounded measurable `F : X^[k+1] → ℂ` with `F ∘ sideSMul 0 g =ᵐ[μ^[k+1]] F` for all
  `g` is `μ^[k+1]`-almost everywhere equal to a function of the half `x'`; if it is also invariant
  under the diagonal action, that function of `x'` is measurable with respect to `𝓘^[k]`.
  *Route:* approximate `F` in `L²(μ^[k+1])` by finite sums `∑ F_i(x') * G_i(x'')` of bounded
  functions; averaging over `sideSMul 0 g`, `g` in a Følner set, which fixes `F` and acts on `x''`
  alone, the mean ergodic theorem replaces each `G_i` by `E(G_i | 𝓘^[k])`, and by the defining
  formula of §0.2, `E(G_i | 𝓘^[k])(x'') = E(G_i | 𝓘^[k])(x')` for `μ^[k+1]`-almost every `x`;
- **functions of the vertex `0`.** A bounded measurable `F : X^[k] → ℂ` with
  `F ∘ sideSMul i g =ᵐ[μ^[k]] F` for all `i : Fin k` and `g : Γ` is `μ^[k]`-almost everywhere equal
  to `fun x ↦ φ (x 0)` for a bounded measurable `φ : X → ℂ`. *Route:* induction on `k`, the case
  `k = 0` being the identification of `X^[0]` with `X`. For `k + 1`, the previous item makes `F` a
  function `H` of `x'`; since `sideSMul i.succ g` acts on the half `x'` as `sideSMul i g` (§0.1) and
  the image of `μ^[k+1]` under `x ↦ x'` is `μ^[k]`, `H` is invariant under the side transformations
  of `X^[k]`, and the vertex `0` of `X^[k+1]` is the vertex `0` of `x'`.

*Needs:* §§0.1–0.2; ExtensionsAndCocyclesOfMeasurePreservingSystems §§1.3, 1.4;
ClassicalErgodicTheory §2.5; Mathlib `MeasureTheory.MeasurePreserving`; Tau Ceti
`TauCeti.aeSMulInvariants`.

**Checks.**

- For the rotation of `ZMod N`, the group generated by the diagonal action and the two side
  transformations acts on the points `(x, x + a, x + b, x + a + b)` by translating `x`, `a` and
  `b` independently, hence transitively, in agreement with ergodicity.
- For `N ≥ 2`, `μ^[2]` for the same rotation is not invariant under the map applying `x ↦ x + 1` to
  the single vertex `(true, true)`: the image of `(x, x + a, x + b, x + a + b)` is not of that form.
  Only transformations of whole sides preserve the cube measure.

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
formulas (10) and (11), Lemma 3.9 and Lemma 4.5 (2), for bounded functions):

- `hostKraInner Γ μ k (fun _ ↦ f)` is real and nonnegative: for `k = j + 1` it equals
  `∫ ‖E(⨂_{ω : Fin j → Bool} conjPow ω ∘ f | 𝓘^[j])‖ ^ 2 dμ^[j]`;
- **Gowers–Cauchy–Schwarz.** `‖hostKraInner Γ μ k f‖ ≤ ∏_ω |||f ω|||_k`
  (`norm_hostKraInner_le`). *Route:* by the defining formula and the Cauchy–Schwarz inequality,
  `‖∫ F'(x') * conj (F''(x'')) dμ^[k]‖² ≤ (∫ F' ⊗ conj F') * (∫ F'' ⊗ conj F'')`; apply this in
  each of the `k` coordinates in turn, using the invariance of `μ^[k]` under permutations of the
  coordinates;
- `|||·|||_k` is a seminorm on `L^{2^k}(μ)`: `|||f + f'|||_k ≤ |||f|||_k + |||f'|||_k`
  (`hostKraSeminorm_add_le`) and `|||c • f|||_k = ‖c‖ * |||f|||_k`; and
  `|||conj ∘ f|||_k = |||f|||_k`, `|||g · f|||_k = |||f|||_k` for `g : Γ`;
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
  `μ` is ergodic, `|||f|||_1 = ‖∫ f dμ‖` (`hostKraSeminorm_one`);
- **`k = 2`, ergodic.** Let `μ` be ergodic and choose for each `λ` in the eigenvalue group
  `eigenvalueGroup Γ μ` an eigenfunction `e_λ` of modulus `1`
  (ExtensionsAndCocyclesOfMeasurePreservingSystems §1.1). For `f ∈ L⁴(μ)`,
  `|||f|||_2 ^ 4 = ∑' λ, ‖∫ f * conj e_λ dμ‖ ^ 4` (Host–Kra, *Nonconventional ergodic averages and
  nilmanifolds*, §3.2, formula (9), expanded in characters of the Kronecker factor). So
  `|||f|||_2 = 0` exactly when `f` is orthogonal to every eigenfunction, that is, when
  `E(f | kroneckerFactor Γ μ) = 0`.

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

(Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, formula (10) and the last step of
the proof of Theorem 12.1; Bergelson–Tao–Ziegler, Appendix A),
and for `k = 0`, with `f ∈ L²(μ)`,
`|||f|||_1 ^ 2 = Av_g ∫ f * conj (g · f) dμ`.

*Route.* With `F = ⨂_ω conjPow ω ∘ f` on `X^[k]`, which lies in `L²(μ^[k])`, the defining
formula gives `|||f|||_{k+1} ^ 2^(k+1) = ‖E(F | 𝓘^[k])‖²`, and the mean ergodic theorem for the
diagonal action on `L²(μ^[k])` gives `‖E(F | 𝓘^[k])‖² = Av_g ∫ F * conj (g · F) dμ^[k]`.

*Needs:* §1.1; ClassicalErgodicTheory §2.5; Tau Ceti `TauCeti.amenable_iff_exists_seq`,
`TauCeti.Amenable.of_commGroup`.

**Checks.**

- For `Γ = Multiplicative ℤ` and the Følner sequence of intervals this is
  `|||f|||_{k+1} ^ 2^(k+1) = lim N⁻¹ ∑_{n < N} |||f * conj (f ∘ T^n)|||_k ^ 2^k`.
- For a finite rotation `ZMod N` it is the inductive formula
  `‖f‖_{U^{k+1}} ^ 2^(k+1) = 𝔼_h ‖Δ_h f‖_{U^k} ^ 2^k` of GowersUniformityNorms §3.2.

### 1.4 Dual functions

For `k ≥ 1` and `f ∈ L^{2^k}(μ)`, the function
`G_f x = ∏_{ω ≠ 0} conjPow ω (conj (f (x ω)))` on `X^[k]` lies in `L^q(μ^[k])` for
`q = 2^k / (2^k - 1)`, with `‖G_f‖_q ≤ ‖f‖_{L^{2^k}} ^ (2^k - 1)`, by Hölder's inequality for its
`2^k - 1` factors with exponent `2^k` and the coordinate marginals of §0.2. Define the *dual
function* of `f`, written `𝒟_k f`, as the function on `X`, unique up to `μ`-null sets, with
`𝒟_k f (x 0) = E(G_f | x 0)(x)` for `μ^[k]`-almost every `x`, the right-hand side being the
conditional expectation on the σ-algebra generated by the coordinate `x ↦ x 0`, whose law is
`μ`. Equivalently, since `conj ∘ conjPow ω ∘ conj = conjPow ω`,

`∫ h * conj (𝒟_k f) dμ = ∫ h (x 0) * ∏_{ω ≠ 0} conjPow ω (f (x ω)) dμ^[k](x)` for all
`h ∈ L^{2^k}(μ)`.

This is the convention of GowersUniformityNorms §3.3. Prove (Bergelson–Tao–Ziegler, Appendix A,
Definition A.24, Remark A.25 with formulas (A.6)–(A.8), and Remark A.28, for bounded functions;
there the dual function is paired with `f` without complex conjugation):

- `𝒟_k f ∈ L^q(μ)` with `‖𝒟_k f‖_q ≤ ‖f‖_{L^{2^k}} ^ (2^k - 1)`, and
  `‖𝒟_k f‖_∞ ≤ ‖f‖_∞ ^ (2^k - 1)` for bounded `f`, conditional expectation being a contraction
  of `L^q` and of `L^∞`;
- `∫ f * conj (𝒟_k f) dμ = |||f|||_k ^ 2^k`: by the displayed identity with `h = f` the left-hand
  side is `hostKraInner Γ μ k fun _ ↦ f`, since `conjPow 0` is the identity, and this is real and
  nonnegative by §1.1;
- `‖∫ h * conj (𝒟_k f) dμ‖ ≤ |||h|||_k * |||f|||_k ^ (2^k - 1)` for `h ∈ L^{2^k}(μ)`: the
  left-hand side is `‖hostKraInner Γ μ k F‖` for the family `F` with `F 0 = h` and `F ω = f` for
  `ω ≠ 0`, and Gowers–Cauchy–Schwarz (§1.1) applies. Hence
  `|||f|||_k = sup {‖∫ f * conj (𝒟_k h) dμ‖ | h ∈ L^{2^k}(μ), |||h|||_k ≤ 1}`, the supremum being
  attained at `h = |||f|||_k⁻¹ • f` when `|||f|||_k ≠ 0`, because
  `𝒟_k (c • f) = c ^ (2^k - 1) • 𝒟_k f` for real `c ≥ 0`;
- `𝒟_1 f = E(f | 𝓘)`: for `k = 1` the displayed identity reads
  `∫ h * conj (𝒟_1 f) dμ = ∫ h (x') * conj (f (x'')) dμ^[1](x)`, the halves of `x : X^[1]` being
  points of `X^[0] = X`, which by the defining formula of §0.2 with `k = 0` is
  `∫ E(h | 𝓘) * conj (E(f | 𝓘)) dμ = ∫ h * conj (E(f | 𝓘)) dμ`;
- `𝒟_k (g · f) = g · 𝒟_k f` for `g : Γ`, by the substitution `x ↦ g⁻¹ • x` in `μ^[k]` and in `μ`,
  both invariant under the diagonal action;
- **factor maps.** For a factor map `π : X → Y` and `f ∈ L^{2^k}(ν)`,
  `𝒟_k (f ∘ π) = (𝒟_k f) ∘ π` `μ`-almost everywhere. *Route:* first, for `j : ℕ`, bounded `h` on
  `X` and bounded `Φ` on `Y^[j]`,
  `∫ h (x 0) * Φ (π^[j] x) dμ^[j] = ∫ E(h | π⁻¹(Y)) (x 0) * Φ (π^[j] x) dμ^[j]`. For `j = 0` this
  is the defining property of the conditional expectation. For `j + 1` it suffices, by density in
  `L²(ν^[j+1])` (§0.4), to take `Φ (y) = Φ' (y') * Φ'' (y'')`; the defining formula of §0.2 and
  `E(Φ'' ∘ π^[j] | 𝓘^[j](X)) = E(Φ'' | 𝓘^[j](Y)) ∘ π^[j]` (§0.4) turn both sides into integrals
  over `μ^[j]` of the form of the case `j`, with `Φ' * E(Φ'' | 𝓘^[j](Y))` in place of `Φ`. Then,
  for bounded `f` and bounded `h` on `X`, write `E(h | π⁻¹(Y)) = h' ∘ π`; the identity for `j = k`
  and §0.4 give `∫ h * conj (𝒟_k (f ∘ π)) dμ = ∫ h' * conj (𝒟_k f) dν
  = ∫ h * conj ((𝒟_k f) ∘ π) dμ`. General `f` follow by density: writing the difference of the two
  products as a telescoping sum, Hölder's inequality as in the first item shows that `𝒟_k` is
  continuous from `L^{2^k}` to `L^q`;
- **recursion.** For bounded `f` and every Følner sequence,
  `𝒟_{k+1} f = Av_g (g · f) * 𝒟_k (f * conj (g · f))`, the averages converging weakly in
  `L²(μ)`. *Route:* let `h` be bounded and split a vertex of the `(k+1)`-cube as `Fin.cons b ω`.
  Since `|Fin.cons true ω| = |ω| + 1` and the vertex `0` of `X^[k+1]` is the vertex `0` of `x'`,
  `∫ h * conj (𝒟_{k+1} f) dμ = ∫ A (x') * conj (B (x'')) dμ^[k+1](x)`, where
  `A y = h (y 0) * ∏_{ω ≠ 0} conjPow ω (f (y ω))` and `B = ⨂_ω conjPow ω ∘ f` on `X^[k]`. The
  defining formula of §0.2 makes this `∫ A * conj (E(B | 𝓘^[k])) dμ^[k]`. By the mean ergodic
  theorem for the diagonal action on `L²(μ^[k])`, `E(B | 𝓘^[k])` is the limit in `L²(μ^[k])` of
  the averages over `g` in `F_n` of `B ∘ (g • ·) = ⨂_ω conjPow ω ∘ (g · f)`, and
  `A * conj (⨂_ω conjPow ω ∘ (g · f))` is the function
  `y ↦ (h * conj (g · f)) (y 0) * ∏_{ω ≠ 0} conjPow ω ((f * conj (g · f)) (y ω))`, whose integral
  is `∫ h * conj ((g · f) * 𝒟_k (f * conj (g · f))) dμ` by the displayed identity for `𝒟_k`. So
  `∫ h * conj (φ_n) dμ → ∫ h * conj (𝒟_{k+1} f) dμ` for the averages `φ_n` of the right-hand
  side, which are bounded by `‖f‖_∞ ^ (2^(k+1) - 1)`; as bounded functions are dense in `L²(μ)`,
  `φ_n → 𝒟_{k+1} f` weakly.

*Needs:* §§0.2, 0.4, 1.1; ClassicalErgodicTheory §2.5; Mathlib `MeasureTheory.condExp`,
`MeasureTheory.MemLp`.

**Checks.**

- For the trivial action, `𝒟_k f = ‖f‖ ^ (2^k - 2) * f`.
- For an ergodic system and `k = 2`, with the notation of §1.2,
  `𝒟_2 f = ∑' λ, ‖c_λ‖ ^ 2 * c_λ • e_λ` where `c_λ = ∫ f * conj e_λ dμ`; pairing with `f` gives
  `∑' λ, ‖c_λ‖ ^ 4`.

## Layer 2: the factors `Z_k`

### 2.1 Construction

For `k : ℕ` define `hostKraFactor Γ μ k`, written `Z_k` or `Z_k(X)`, as the collection of
measurable sets `A ⊆ X` such that `∫ x in A, h x dμ = 0` for every bounded measurable `h` with
`|||h|||_{k+1} = 0`. Write a point of `X^[k+1]` as `x = (x 0, x̃)`, with `x̃` the family of the
coordinates `x ω`, `ω ≠ 0`, and let `𝓒` be the σ-algebra on `X^[k+1]` generated by the maps
`x ↦ x ω`, `ω ≠ 0`. Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*,
Definition 4.1, Lemmas 4.2–4.3 and Corollary 4.4, for an ergodic transformation;
Bergelson–Tao–Ziegler, Appendix A):

- **description in the cube.** A measurable set `A ⊆ X` belongs to `Z_k` if and only if
  `{x : X^[k+1] | x 0 ∈ A}` is `μ^[k+1]`-almost everywhere equal to a `𝓒`-measurable set;
- `Z_k` is a σ-algebra and a factor σ-algebra of `X`, and for bounded measurable `f`,
  `|||f|||_{k+1} = 0` if and only if `E(f | Z_k) = 0` (`hostKraSeminorm_succ_eq_zero_iff`).
  Moreover `|||f|||_{k+1} = |||E(f | Z_k)|||_{k+1}` for bounded `f`, by the triangle inequality,
  and `|||·|||_{k+1}` is a norm on `L^∞(Z_k)`;
- **dual functions.** For bounded `f`, `𝒟_{k+1} f` is `Z_k`-measurable, and the linear span of
  the functions `𝒟_{k+1} f`, `f` bounded, is dense in `L¹(Z_k)`;
- **monotonicity.** `Z_k ≤ Z_{k+1}`, because `|||h|||_{k+2} = 0` implies `|||h|||_{k+1} = 0`
  (§1.1);
- `Z_0 = TauCeti.aeSMulInvariants Γ μ` (`hostKraFactor_zero`), since a bounded `h` has
  `|||h|||_1 = 0` exactly when `E(h | 𝓘) = 0` (§1.2). If `μ` is ergodic, `Z_0` is trivial and
  `Z_1 = kroneckerFactor Γ μ mod μ`, by §1.2;
- **ergodic decomposition.** A bounded `f` has `E(f | Z_k) = 0` for `μ` if and only if it has
  `E(f | Z_k(μ_x)) = 0` for almost every ergodic component `μ_x`, by the second item for `μ` and
  for each `μ_x` and the ergodic decomposition of `|||f|||_{k+1} ^ 2^(k+1)` in §1.1.

*Route* for the first three items, valid for every system. Let `Z'` be the collection of
measurable `B ⊆ X` for which `{x | x 0 ∈ B}` is `μ^[k+1]`-almost everywhere equal to a
`𝓒`-measurable set.

1. `Z'` is a σ-algebra, it contains every measurable set that is `μ`-almost everywhere equal to
   one of its members, since the law of `x 0` under `μ^[k+1]` is `μ`, and it is a factor
   σ-algebra, since the diagonal action preserves `μ^[k+1]` and maps `𝓒`-measurable sets to
   `𝓒`-measurable sets.
2. (Host–Kra Lemma 4.2, formula (13).) For bounded `f` on `X` and bounded `𝓒`-measurable `G` on
   `X^[k+1]`, `∫ f (x 0) * G x dμ^[k+1] = ∫ E(f | Z') (x 0) * G x dμ^[k+1]`. The countable
   commutative group `Fin (k+1) → Γ` acts on `X^[k+1]` by the side transformations; they fix
   `x 0`, preserve `μ^[k+1]` (§0.3) and map `𝓒`-measurable functions to `𝓒`-measurable ones. By
   the mean ergodic theorem along a Følner sequence of this group (ClassicalErgodicTheory §2.5),
   `G` may be replaced by its conditional expectation `G₀` on the invariant σ-algebra of this
   action without changing either side. Being a limit of `𝓒`-measurable functions, `G₀` is
   almost everywhere equal to a `𝓒`-measurable function, and by the item **functions of the
   vertex `0`** of §0.3 it is almost everywhere equal to `φ (x 0)` for a bounded measurable `φ`;
   so `φ ⁻¹' U ∈ Z'` for every Borel `U ⊆ ℂ`, `φ` is `Z'`-measurable, and both sides equal
   `∫ f * φ dμ`.
3. (Host–Kra Lemma 4.3.) For bounded `f`, `E(f | Z') = 0` if and only if `|||f|||_{k+1} = 0`. If
   `E(f | Z') = 0`, step 2 with `G x = ∏_{ω ≠ 0} conjPow ω (f (x ω))` gives
   `hostKraInner Γ μ (k+1) (fun _ ↦ f) = 0`. Conversely, if `|||f|||_{k+1} = 0`,
   Gowers–Cauchy–Schwarz (§1.1) for the family with `f` at the vertex `0` and
   `conjPow ω ∘ f_ω` at `ω ≠ 0` gives `∫ f (x 0) * ∏_{ω ≠ 0} f_ω (x ω) dμ^[k+1] = 0` for all
   bounded measurable `f_ω`; the linear span of these products is dense in `L²` of the
   restriction of `μ^[k+1]` to `𝓒`, so `f (x 0)` is orthogonal to every `𝓒`-measurable function
   in `L²(μ^[k+1])`, and in particular `∫_B f dμ = 0` for `B ∈ Z'`.
4. `Z_k = Z'`. If `B ∈ Z'` and `|||h|||_{k+1} = 0`, then `E(h | Z') = 0` by step 3, so
   `∫_B h dμ = 0`. If `B ∈ Z_k`, the bounded function `h = 1_B - E(1_B | Z')` has
   `E(h | Z') = 0`, hence `|||h|||_{k+1} = 0` by step 3, and `0 = ∫_B h dμ = ‖h‖²_{L²(μ)}`; so `B`
   is almost everywhere equal to a set of `Z'`, and `B ∈ Z'` by step 1.
5. Dual functions. By the displayed identity of §1.4 and step 2,
   `∫ h * conj (𝒟_{k+1} f) dμ = ∫ E(h | Z_k) * conj (𝒟_{k+1} f) dμ` for bounded `h`, so
   `𝒟_{k+1} f = E(𝒟_{k+1} f | Z_k)`. If the span were not dense in `L¹(Z_k)`, the Hahn–Banach
   theorem would give a bounded `Z_k`-measurable `ψ ≠ 0` with `∫ ψ * conj (𝒟_{k+1} f) dμ = 0` for
   every bounded `f`; taking `f = ψ`, §1.4 gives `|||ψ|||_{k+1} = 0`, so `ψ = E(ψ | Z_k) = 0` by
   step 3.

*Needs:* §§0.3, 1.1, 1.2, 1.4; ClassicalErgodicTheory §2.5;
ExtensionsAndCocyclesOfMeasurePreservingSystems §§0.1, 1.1; Mathlib `MeasureTheory.condExp`;
Tau Ceti `TauCeti.Amenable.of_commGroup`, `TauCeti.amenable_iff_exists_seq`.

**Checks.**

- For the trivial action every `|||·|||_k` is a norm and `Z_k` is the full σ-algebra for all
  `k`.
- For a weakly mixing system `Z_k` is trivial for all `k`.
- For an ergodic rotation of a compact abelian group `Z_1` is everything, so `Z_k` is everything
  for `k ≥ 1`, and `Z_0` is trivial.
- For Anzai's skew product `(x, y) ↦ (x + a, y + x)` of the torus, `Z_1` is the first coordinate
  and `Z_2` is everything: the function `exp (2πi y)` has `|||·|||_2 = 0` and `|||·|||_3 = 1`.

### 2.2 Relative independence and functoriality

Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, Propositions 4.6 and 4.7
and formula (14), for an ergodic transformation):

- **Relative independence.** For bounded `f_ω`, `ω : Fin (k+1) → Bool`,
  `∫ ⨂_ω f_ω dμ^[k+1] = ∫ ⨂_ω E(f_ω | Z_k) dμ^[k+1]`, and `Z_k` is the smallest factor σ-algebra `𝓐`
  modulo `μ` for which this identity holds with `𝓐` in place of `Z_k`;
- **Invariant sets.** Every set in `𝓘^[k]` is `μ^[k]`-almost everywhere equal to a set measurable
  with respect to the σ-algebra generated by the maps `x ↦ x ω` to `(X, Z_k)`;
- **Functoriality.** For a factor map `π : X → Y`, `π⁻¹(Z_k(Y))` is the meet modulo `μ` of
  `Z_k(X)` and `π⁻¹(Y)`. So `π` induces a factor map from the factor of `Z_k(X)` to the factor of
  `Z_k(Y)`, and `E(f ∘ π | Z_k(X)) = E(f | Z_k(Y)) ∘ π` for `f ∈ L¹(ν)`
  (`condExp_comp_hostKraFactor`);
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
Definition 4.10, Proposition 4.11 and Corollary 4.12, for an ergodic transformation):

- the system is of order `k` if and only if `|||f|||_{k+1} = 0` implies `f = 0` almost everywhere
  for bounded `f` (`isOfOrder_iff`);
- a system of order `k` is of order `k + 1` (`IsOfOrder.succ`);
- a factor of a system of order `k` is of order `k`, and the factor of `Z_k(X)` is of order `k`;
- every factor of `X` that is of order `k` is contained in `Z_k(X)` modulo `μ`: `Z_k(X)` is the
  largest factor of order `k`. Together with the previous item: for a factor map `π : X → Y`,
  `(Y, ν)` is of order `k` if and only if `π⁻¹(Y) ≤ Z_k(X) mod μ`
  (`isOfOrder_iff_comap_le_hostKraFactor`);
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

Let `𝕜` be `ℝ` or `ℂ` (`RCLike 𝕜`) and `H` an inner product space over `𝕜`, with inner product
`⟪·, ·⟫` conjugate-linear in the first argument as in Mathlib. Prove (Host–Kra, *Nonconventional
ergodic averages and nilmanifolds*, Lemmas D.1 and D.2):

- **finite form.** For `x : ℤ → H`, `M : ℤ` and `N L : ℕ`,
  `L² ‖∑_{M < n ≤ M + N} x n‖² ≤ (N + L - 1) * (L ∑_{M < n ≤ M + N} ‖x n‖² + 2 Re R)`, where
  `R = ∑_{h = 1}^{L - 1} (L - h) ∑_{M < n ≤ M + N - h} ⟪x n, x (n + h)⟫`
  (`sq_mul_norm_sum_Ioc_sq_le_inner`). For `H = 𝕜` this is Tau Ceti
  `TauCeti.sq_mul_norm_sum_Ioc_sq_le`, since `⟪b n, b (n + h)⟫ = b (n + h) * conj (b n)`, and its
  proof applies verbatim: `L ∑ x n` is the sum of the `N + L - 1` window sums
  `∑_{M < n ≤ M + N, m - L < n ≤ m} x n`, the Cauchy–Schwarz inequality bounds its square by
  `N + L - 1` times the sum of their squared norms, and expanding these squared norms gives the
  second factor;
- **limit form.** For a bounded sequence `ξ : ℕ → H`,
  `limsup_N ‖N⁻¹ ∑_{n < N} ξ n‖ ^ 2 ≤ limsup_M M⁻¹ ∑_{m < M} γ m`, where
  `γ m = limsup_N ‖N⁻¹ ∑_{n < N} ⟪ξ (n + m), ξ n⟫‖` (`limsup_norm_average_sq_le`). *Route:* divide
  the finite form for fixed `L` by `L² N²` and let `N → ∞`: the diagonal term contributes at most
  `L⁻¹ sup_n ‖ξ n‖²`, the truncated correlation sums differ from the full ones by at most `h`
  terms, and `2 L⁻² ∑_{h < L} (L - h) γ h = 2 L⁻² ∑_{m = 1}^{L} m * (m⁻¹ ∑_{h < m} γ h)` has
  upper limit at most `limsup_M M⁻¹ ∑_{m < M} γ m` as `L → ∞`, the `γ h` being nonnegative and
  bounded. In particular, if `M⁻¹ ∑_{m < M} γ m → 0`, then `N⁻¹ ∑_{n < N} ξ n → 0` in norm;
- the same two statements for averages over `n ∈ [a_N, b_N)` for natural numbers `a_N ≤ b_N` with
  `b_N - a_N → ∞`, with `γ m = limsup_N ‖(b_N - a_N)⁻¹ ∑_{a_N ≤ n < b_N} ⟪ξ (n + m), ξ n⟫‖`.

*Needs:* Mathlib `InnerProductSpace`, `Filter.limsup`; Tau Ceti
`TauCeti.sq_mul_norm_sum_Ioc_sq_le`.

**Checks.**

- For `H = ℂ` and `ξ n = exp (2πi n a)` with `a` irrational, `γ m = 1` for every `m`; the lemma
  gives nothing, although the averages of `ξ` tend to `0`. For `ξ n = exp (2πi n² a)`,
  `γ m = 0` for `m ≥ 1` and the lemma applies.
- For a constant sequence `ξ n = v` both sides are `‖v‖²`.

### 3.2 Arithmetic progressions

Let `T : X ≃ᵐ X` be an ergodic measure-preserving map of a standard Borel probability space, with
`Γ = Multiplicative ℤ` acting by its powers. Prove (Host–Kra, *Nonconventional ergodic averages
and nilmanifolds*, Theorem 12.1 and its proof, and the first paragraph of §12.2):

- for `k ≥ 1`, measurable `f_1, …, f_k` with `‖f_j‖_∞ ≤ 1` and every `ℓ`,
  `limsup_N ‖N⁻¹ ∑_{n < N} ∏_{j=1}^k f_j ∘ T^(j n)‖_{L²(μ)} ≤ max ℓ (√k) * |||f_ℓ|||_k`
  (`limsup_norm_average_le_hostKraSeminorm`). Theorem 12.1 there states the constant `ℓ`; its
  written proof treats `ℓ ≥ 2` and calls the case `ℓ = 1` similar. Carried out as below, the
  case `ℓ = 1` passes through the case `ℓ = k` for `T⁻¹` and yields `√k`, and the case `ℓ = 2`
  uses the case `ℓ = 1` one dimension lower, so this argument yields `max ℓ (√k)`, which is `ℓ`
  for `ℓ ≥ √k` and at most `k` always. For `k = 2` the constant `1` for `ℓ = 1` also follows by
  Fourier analysis on the Kronecker factor (§1.2). *Route:* induction on `k`. For `k = 1` the
  averages converge to `E(f_1 | 𝓘)` (ClassicalErgodicTheory §2.5), whose norm is
  `|||f_1|||_1` (§1.2). For the step from `k` to `k + 1` fix `ℓ ≤ k + 1`, put
  `ξ n = ∏_{j=1}^{k+1} f_j ∘ T^(j n)` in `L²(μ)` and, for `h : ℕ`,
  `g_j = f_j * conj (f_j ∘ T^(j h))`, so that `‖g_j‖_∞ ≤ 1` and
  `⟪ξ (n + h), ξ n⟫ = ∫ ∏_j g_j ∘ T^(j n) dμ`. If `ℓ ≥ 2`, composing with `T^(-n)` writes this as
  `∫ g_1 * ∏_{i=1}^{k} g_{i+1} ∘ T^(i n) dμ`, and the Cauchy–Schwarz inequality and the inductive
  hypothesis for `g_2, …, g_{k+1}` with the index `ℓ - 1` give
  `γ h ≤ c * |||g_ℓ|||_k` with `c = max (ℓ - 1) (√k)`, `γ` as in §3.1. If `ℓ = 1`, composing with
  `T^(-(k+1) n)` writes it as `∫ g_{k+1} * ∏_{i=1}^{k} g_{k+1-i} ∘ T^(-i n) dμ`; the map `T⁻¹`
  has the same invariant σ-algebras on every `X^[j]` as `T`, hence the same cube measures and
  seminorms, and the inductive hypothesis for `T⁻¹` and `g_k, …, g_1` with the index `k` gives
  `γ h ≤ c * |||g_1|||_k` with `c = max k (√k) = k`. In both cases
  `|||g_ℓ|||_k = β (ℓ h)` with `β m = |||f_ℓ * conj (f_ℓ ∘ T^m)|||_k`, and as the numbers `β m`
  are nonnegative, for every `M ≥ 1`
  `M⁻¹ ∑_{h < M} β (ℓ h) ≤ ℓ * (ℓ M)⁻¹ ∑_{m < ℓ M} β m`.
  By the power mean inequality and §1.3 for the intervals `[0, M)`, the upper limit of the right
  side as `M → ∞` is at most `ℓ * |||f_ℓ|||_{k+1} ^ 2`. So §3.1 gives
  `limsup_N ‖N⁻¹ ∑_{n < N} ξ n‖ ^ 2 ≤ c * ℓ * |||f_ℓ|||_{k+1} ^ 2`, and
  `c * ℓ ≤ (max ℓ (√(k + 1))) ^ 2`: for `ℓ = 1` it is `k`; for `ℓ ≥ 2` it is `(ℓ - 1) * ℓ` when
  `ℓ - 1 ≥ √k`, and otherwise `√k * ℓ`, which is at most `k` when `ℓ ≤ √k` and less than `ℓ ^ 2`
  when `ℓ > √k`;
- **characteristic factor.** If `E(f_ℓ | Z_{k-1}) = 0` for some `ℓ`, the averages tend to `0` in
  `L²(μ)`. Hence for bounded `f_j`,
  `N⁻¹ ∑_{n < N} (∏_j f_j ∘ T^(j n) - ∏_j E(f_j | Z_{k-1}) ∘ T^(j n)) → 0` in `L²(μ)`
  (`tendsto_average_sub_condExp_hostKraFactor`);
- the same statements for averages over `n ∈ [a_N, b_N)` with `b_N - a_N → ∞`;
- for `k = 1` this is the mean ergodic theorem, and for `k = 2` it is the statement that the
  Kronecker factor is characteristic for `N⁻¹ ∑ (f_1 ∘ T^n) * (f_2 ∘ T^(2n))`.

*Needs:* §§1.1, 1.2, 1.3, 2.1, 3.1; ClassicalErgodicTheory §§0.1, 2.5.

**Checks.**

- The index of the seminorm cannot be lowered. For Anzai's skew product
  `T (x, y) = (x + a, y + x)` and `f (x, y) = exp (2πi y)`,
  `f (T^n p) ^ 3 * conj (f (T^(2n) p)) ^ 3 * f (T^(3n) p) = f p` for every `n` and `p`. So for
  `k = 3` and `f_1 = f ^ 3`, `f_2 = conj f ^ 3`, `f_3 = f` the averages are constantly `f`, of
  norm `1`, although `|||f_3|||_2 = 0`; and `|||f_ℓ|||_3 = 1` for each `ℓ`, in agreement with
  the bound.
- For a weakly mixing `T` the right-hand side is `max ℓ (√k) * ‖∫ f_ℓ‖`, and the averages converge
  to `∏_j ∫ f_j`.

## Layer 4: comparison with Gowers norms

### 4.1 Rotations of compact abelian groups

Let `K` be a compact metrizable abelian group, written additively, with Haar probability measure
`m_K`, and let `c : Γ →* Multiplicative K` have dense range, so that `g • x = c g + x` is an
ergodic system (ExtensionsAndCocyclesOfMeasurePreservingSystems §1.2). Prove (Host–Kra,
*Nonconventional ergodic averages and nilmanifolds*, §3.2, formula (9) and the paragraph after
it, for the cube measure with `k = 2` and one transformation; Bergelson–Tao–Ziegler,
Example A.17, for the cube measures of a finite group `K` acting on itself by translations; the
general case by the route below):

- `(m_K)^[k]` is the image of `m_K.prod (Measure.pi fun _ : Fin k ↦ m_K)` under
  `(x, h) ↦ fun ω ↦ x + DiscreteCube.shift ω h` (`cubeMeasure_rotation`); it is the Haar
  probability measure of the closed subgroup of `K^[k]` that is the image of this map;
- for `f ∈ L^{2^k}(m_K)` and `k ≥ 1`,
  `hostKraSeminorm Γ m_K k f = MeasureTheory.gowersNorm m_K k f` and
  `hostKraInner Γ m_K k f = MeasureTheory.gowersInner m_K k f`, the right-hand sides being those
  of GowersUniformityNorms §3.2;
- the dual function `𝒟_k f` of §1.4 for `m_K` is `MeasureTheory.gowersDual m_K k f` almost
  everywhere (GowersUniformityNorms §3.3).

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
  and `shift` are its §0.1. GowersUniformityNorms builds no seminorms of measure-preserving
  systems; §4.1 above compares the seminorms of rotations with its Gowers norms.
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

- `Mathlib/MeasureTheory/Group/Defs.lean`: `MeasureTheory.SMulInvariantMeasure`.
  `Mathlib/Dynamics/Ergodic/Action/Basic.lean`: `ErgodicSMul`.
- `Mathlib/Probability/Kernel/Condexp.lean`: `ProbabilityTheory.condExpKernel`.
  `Mathlib/MeasureTheory/Measure/GiryMonad.lean`: `MeasureTheory.Measure.bind`.
- `Mathlib/MeasureTheory/Constructions/Pi.lean`: `MeasureTheory.Measure.pi`.
  `Mathlib/MeasureTheory/MeasurableSpace/Embedding.lean`: `MeasurableEquiv.piFinSuccAbove`.
- `Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean`: `MeasureTheory.MemLp`.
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
- `TauCeti/GroupTheory/Amenable/Abelian.lean`: `TauCeti.Amenable.of_commGroup`.
- `TauCeti/GroupTheory/Amenable/DiscreteFoelner.lean`: `TauCeti.amenable_iff_exists_seq`.
- `TauCeti/NumberTheory/ExponentialSum/VanDerCorput.lean`: `TauCeti.sq_mul_norm_sum_Ioc_sq_le`, the
  finite van der Corput inequality for scalar sequences.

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
  (2005), 397–488: §§2–4 (Definitions 2.1, 3.2, 4.1, 4.10; Lemmas 3.3, 3.9, 4.2, 4.3, 4.5;
  Propositions 3.4, 3.7, 4.6, 4.7, 4.11; Corollaries 3.5, 3.8, 4.4, 4.12; formulas (3), (5), (7),
  (9)–(11), (13), (14)), §12 (Theorem 12.1) and Appendix D (Lemmas D.1, D.2). The section,
  result and formula numbers cited in this roadmap are those of this paper, as in the authors'
  version at `https://sites.math.northwestern.edu/~kra/papers/convnil.pdf`.
- B. Host and B. Kra, *Nilpotent Structures in Ergodic Theory*, Mathematical Surveys and
  Monographs 236, American Mathematical Society, 2018: Ch. 8 *Cubes in ergodic theory*, Ch. 9
  *The structure factors* and Ch. 21 *The method of characteristic factors*.
