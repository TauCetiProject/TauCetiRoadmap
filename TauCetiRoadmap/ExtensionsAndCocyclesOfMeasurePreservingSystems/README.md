# Roadmap: extensions and cocycles of measure-preserving systems

**Summary.** A *system* is a measure-preserving action of a countable group `Γ` on a standard Borel
probability space, and an *extension* is a factor map between two systems. This roadmap builds the
relative structure theory of systems: the cocycles that describe an extension, the two kinds of
extension that occur (compact and relatively weakly mixing), and the tower that every system
carries. Its main objects are measurable cocycles with values in a Polish group and their
cohomology, skew products over a compact group or one of its homogeneous spaces, the Kronecker
factor, the maximal compact extension of a factor inside a system, the Mackey group of a cocycle,
and the distal tower.

The headline theorems are these.

- **The Kronecker factor is a rotation.** An ergodic system all of whose square-integrable
  functions have a relatively compact orbit is isomorphic to the action of `Γ` on a homogeneous
  space `K/L` of a compact metrizable group `K` through a homomorphism `Γ → K` with dense image.
  When `Γ` is commutative, it is a rotation of a compact metrizable abelian group, two such
  systems are isomorphic exactly when they have the same group of eigenvalues, and every countable
  group of characters of `Γ` occurs.
- **Compact extensions are homogeneous skew products.** An extension `X → Y` with `X` ergodic is
  compact, meaning that `L²(X)` is spanned by the `Γ`-invariant `L^∞(Y)`-modules of finite rank,
  exactly when `X` is isomorphic over `Y` to a skew product `Y ×_α K/L` for a cocycle `α` with
  values in a compact metrizable group `K`.
- **The relative dichotomy.** For an extension `X → Y` with `X` ergodic, every invariant set of
  the relatively independent self-joining of `X` over `Y` is measurable with respect to the
  maximal compact extension of `Y` in `X`. So the extension is relatively weakly mixing exactly
  when no factor of `X` strictly larger than `Y` is a compact extension of `Y`.
- **Mackey's theorem.** For a cocycle `α` over an ergodic system `Y` with values in a compact
  metrizable group `K`, there is a closed subgroup `M` of `K`, unique up to conjugacy, such that
  `α` is cohomologous to a cocycle with values in `M` whose skew product by `M` is ergodic. The
  ergodic components of `Y ×_α K` are parametrized by `M\K`. For commutative `K`, the annihilator
  of `M` is the group of characters `χ` for which `χ ∘ α` is a coboundary.
- **The Moore–Schmidt theorem.** A cocycle with values in a compact metrizable abelian group `K`
  is a coboundary if and only if its composite with every character of `K` is a coboundary.
- **The Furstenberg–Zimmer structure theorem.** Every extension `X → Y` with `X` ergodic factors
  uniquely as `X → D → Y` with `D → Y` distal, that is, built from `Y` by a transfinite tower of
  compact extensions and inverse limits indexed by a countable ordinal, and `X → D` relatively
  weakly mixing.

[ClassicalErgodicTheory](../ClassicalErgodicTheory/README.md) supplies factor maps, joinings, the
relatively independent product over a factor, relative weak mixing, and the splitting of a unitary
representation into its finite-dimensional part and its weakly mixing part; nothing of that is
stated again here. [LocallyCompactAbelianGroups](../LocallyCompactAbelianGroups/README.md) supplies
the duality of compact and discrete abelian groups, and
[RepresentationTheory/CompactGroups](../RepresentationTheory/CompactGroups/README.md) the
Peter–Weyl theorem. The Tau Ceti library supplies the disintegration of a measure over a factor,
the relatively independent joining and the Kuratowski–Ryll-Nardzewski selection theorem.
HostKraSeminormsAndCubeMeasures takes from this roadmap factor σ-algebras, inverse limits, the
Kronecker factor and the invariant sets of a product.

Layer 0 sets up factors as σ-algebras, inverse limits, cocycles and skew products. Layer 1 builds
the Kronecker factor and identifies it. Layer 2 treats compact extensions, the Mackey group of a
cocycle with values in a compact group, and the dichotomy. Layer 3 treats extensions by compact
abelian groups and the theorems on coboundaries. Layer 4 builds the distal tower and proves the
structure theorem.

## Conventions

- **Systems.** `Γ` is a countable group with the discrete topology: `[Group Γ] [Countable Γ]`. A
  *system* is a standard Borel space `X` with a probability measure `μ`, an action
  `[MulAction Γ X]` with `[MeasurableConstSMul Γ X]`, and `[SMulInvariantMeasure Γ X μ]`. It is
  *ergodic* when Mathlib's `ErgodicSMul Γ X μ` holds. A single invertible measure-preserving map
  `T : X ≃ᵐ X` is the system of `Γ = Multiplicative ℤ` acting by the powers of `T`, through the
  identification of ClassicalErgodicTheory §0.1. `Γ` is an arbitrary countable group except
  where an item says "commutative `Γ`" or "assume `Γ` commutative"; such items occur in §§1.1,
  1.3, 1.4, 3.1 and 3.3 only.
- **Factors and extensions.** A *factor map* is ClassicalErgodicTheory §0.1's
  `IsFactorMapSMul Γ π μ ν` (Tau Ceti `TauCeti.IsFactorMapSMul`) between two systems. An
  *extension* `X → Y` is a factor map `π : X → Y`; `Y` is the *base*. Two extensions of `Y` are
  *isomorphic over `Y`* when there is an isomorphism modulo null sets of the two systems
  (ClassicalErgodicTheory §0.1; Tau Ceti `TauCeti.IsIsomorphismModNullSMul`) that commutes with
  the two factor maps almost everywhere.
- **σ-algebras modulo null sets.** For sub-σ-algebras `𝓐`, `𝓑` of the σ-algebra of `X`, write
  `𝓐 ≤ 𝓑 mod μ` (`LEModNull 𝓐 𝓑 μ`) when every `𝓐`-measurable set is `μ`-almost everywhere equal
  to a `𝓑`-measurable set, and `𝓐 = 𝓑 mod μ` (`EqModNull 𝓐 𝓑 μ`) when both inequalities hold.
  Every statement that identifies σ-algebras is modulo `μ`. For a factor map `π : X → Y` the
  σ-algebra of the factor is `MeasurableSpace.comap π inferInstance`, written `π⁻¹(Y)`. In Lean
  signatures a sub-σ-algebra argument precedes the measure, as in Mathlib's `μ[f | m]`, so that
  the measure is read for the ambient σ-algebra.
- **Function spaces.** `L²(μ)` is Mathlib's `Lp ℂ 2 μ`, and `L²(𝓐)` is its closed subspace of
  classes with an `𝓐`-measurable representative. The conditional expectation on `𝓐` is Mathlib's
  `μ[f | 𝓐]`, written `E(f | 𝓐)`. `Γ` acts on functions by `g · f = f ∘ (g • ·)`; this is the
  Koopman representation of ClassicalErgodicTheory §0.2 up to its inversion.
- **Groups of values.** A *Polish group* is a topological group `K` with `[PolishSpace K]` and its
  Borel σ-algebra. A *compact group* in this roadmap is a compact Hausdorff second countable
  topological group; its Haar probability measure `m_K` is RepresentationTheory/CompactGroups
  §0.1's. For a closed subgroup `L ≤ K`, the homogeneous space `K ⧸ L` carries the image `m_{K/L}`
  of `m_K`. The circle is Mathlib's `Circle`. A *character* of a compact abelian group `K` is an
  element of `PontryaginDual K`, written `K̂`; it is a countable discrete group.
- **Cocycle convention.** A cocycle `α : Γ → X → K` satisfies `α (g * h) x = α g (h • x) * α h x`,
  and the skew product acts by `g • (x, k) = (g • x, α g x * k)`. For `Γ = Multiplicative ℤ` and
  the map `T`, the cocycle is determined by `ρ = α (ofAdd 1)`, and the skew product is
  `(x, k) ↦ (T x, ρ x * k)`. Vertical rotations act on the right: `(x, k) ↦ (x, k * u⁻¹)`.
- **The name "Kronecker factor".** In this roadmap the Kronecker factor of a system is the
  measure-theoretic one of §1.1, a σ-algebra. ClassicalErgodicTheory §0.11 uses the same words for
  a transitive toral factor map of a smooth action of `ℝ^k × ℤ^ℓ`; the two notions are different
  and neither is used to state the other.

## Layer 0: factors, inverse limits, cocycles and skew products

### 0.1 Invariant σ-algebras and the factors they define

Let `(X, μ)` be a system. A sub-σ-algebra `𝓐` of the σ-algebra of `X` is a *factor σ-algebra*
(`IsFactorAlgebra Γ 𝓐 μ`) when for every `g : Γ` and every `𝓐`-measurable `A` the set
`(g • ·) ⁻¹' A` is `μ`-almost everywhere equal to an `𝓐`-measurable set. Prove:

- For a factor map `π : X → Y`, `π⁻¹(Y)` is a factor σ-algebra. The trivial σ-algebra `⊥` and the
  full σ-algebra are factor σ-algebras, and so is the invariant σ-algebra
  `TauCeti.aeSMulInvariants Γ μ`.
- **Realization.** For every factor σ-algebra `𝓐` there are a system `(Y, ν)` on a compact
  metrizable space, on which `Γ` acts by homeomorphisms, and a factor map `π : X → Y` that is
  equivariant at every point, with `π⁻¹(Y) = 𝓐 mod μ` (`exists_factorMap_comap_eq`). *Route:*
  `L²(𝓐)` is separable, so there are `𝓐`-measurable sets `A_n` generating `𝓐` modulo `μ`; take
  `Y = Γ × ℕ → Bool` with the shift `(h • ω) (g, n) = ω (g * h, n)`,
  `π x (g, n) = decide (g • x ∈ A_n)` and `ν = μ.map π`.
- **Uniqueness and order.** For factor maps `π₁ : X → Y₁` and `π₂ : X → Y₂`,
  `π₁⁻¹(Y₁) ≤ π₂⁻¹(Y₂) mod μ` if and only if there is a factor map `q : Y₂ → Y₁` with
  `q ∘ π₂ =ᵐ[μ] π₁`; such a `q` is unique up to `ν₂`-null sets. If the two σ-algebras are equal
  modulo `μ`, `q` is an isomorphism modulo null sets. So factor σ-algebras modulo `μ` correspond to
  factors of `X` up to isomorphism over `X`, and this roadmap passes between the two freely.
- **Functions.** For a factor map `π`, composition with `π` is an isometric isomorphism of
  `L²(ν)` onto `L²(π⁻¹(Y))`, equivariant for `Γ`, and
  `E(f | π⁻¹(Y)) = (ν-conditional expectation of f) ∘ π`, the latter being the function
  `y ↦ ∫ f d(factorDisintegration π μ y)`. For a factor σ-algebra `𝓐`,
  `E(g · f | 𝓐) = g · E(f | 𝓐)` for every `g : Γ`.
- **Lattice.** The supremum `𝓐 ⊔ 𝓑` of two factor σ-algebras, and the supremum of any family, is
  a factor σ-algebra (the *join*). The *meet modulo `μ`*, the σ-algebra of measurable sets that are
  almost everywhere equal both to an `𝓐`-measurable set and to a `𝓑`-measurable set, is a factor
  σ-algebra, and `L²` of it is `L²(𝓐) ∩ L²(𝓑)`.
- **Relative position.** If `𝓐 ≤ 𝓑 mod μ` are factor σ-algebras with factors `Y_𝓐` and `Y_𝓑`,
  the map `Y_𝓑 → Y_𝓐` of the second item is the extension *of `𝓐` by `𝓑`*. Properties of
  extensions defined in Layers 2 to 4 are stated for a system `X` and a factor σ-algebra `𝓨`,
  and applied to `𝓐 ≤ 𝓑` through this extension.

*Needs:* ClassicalErgodicTheory §0.1; Mathlib `MeasurableSpace.comap`, `StandardBorelSpace`,
`MeasureTheory.condExp`, `MeasurableSpace.CountablyGenerated`; Tau Ceti
`TauCeti.IsFactorMapSMul`, `TauCeti.aeSMulInvariants`, `TauCeti.factorDisintegration`.

**Checks.**

- `⊥` is realized by the one-point system and the full σ-algebra by `X` itself.
- The factor of `TauCeti.aeSMulInvariants Γ μ` carries the trivial action of `Γ`. For the
  identity map on two points of mass `1/2` it is the whole space; for the swap it is one point.
- On `X = Bool × Bool` with the uniform measure and `Γ` trivial, the σ-algebras generated by the
  first coordinate and by the sum of the coordinates are factor σ-algebras, both isomorphic to
  two points of mass `1/2` as systems, and they are not equal modulo `μ`: a factor is determined
  up to isomorphism over `X`, not up to isomorphism.

### 0.2 Inverse limits

An *inverse sequence* of systems is a sequence of systems `(X_n, μ_n)` with factor maps
`p_n : X_{n+1} → X_n`. An *inverse limit* is a system `(X, μ)` with factor maps `π_n : X → X_n`
such that `p_n ∘ π_{n+1} =ᵐ[μ] π_n` for all `n` and `⨆ n, π_n⁻¹(X_n)` is the full σ-algebra of `X`
modulo `μ`. Prove (Host–Kra, *Nilpotent Structures in Ergodic Theory*, Ch. 3, §6):

- **Existence.** Every inverse sequence has an inverse limit. *Route:* replace each `p_n` by a
  map equivariant at every point of an invariant conull set (ClassicalErgodicTheory §0.1), take
  the measurable set of compatible sequences in `∀ n, X_n`,
  which is standard Borel, and the measure whose finite-dimensional marginals are the `μ_n`
  (Tau Ceti `TauCeti.Measure.exists_isProjectiveLimit_nat`).
- **Universal property and uniqueness.** If `W` is a system with factor maps `q_n : W → X_n`
  satisfying `p_n ∘ q_{n+1} = q_n` almost everywhere, there is a factor map `q : W → X`, unique
  modulo null sets, with `π_n ∘ q = q_n` almost everywhere for all `n`. Two inverse limits of the
  same sequence are isomorphic modulo null sets, compatibly with the maps `π_n`.
- **Inside a system.** If `𝓐_n` is an increasing sequence of factor σ-algebras of `X`, the factor
  of `⨆ n, 𝓐_n` is an inverse limit of the factors of the `𝓐_n`, the union of the `L²(𝓐_n)` is
  dense in `L²(⨆ n, 𝓐_n)`, and `E(f | 𝓐_n) → E(f | ⨆ n, 𝓐_n)` in `L²` for `f ∈ L²(μ)`.
- **Permanence.** An inverse limit of ergodic systems is ergodic, and an inverse limit of weakly
  mixing systems (ClassicalErgodicTheory §2.4) is weakly mixing.

*Needs:* §0.1; ClassicalErgodicTheory §§0.1, 2.4; Mathlib `MeasureTheory.tendsto_eLpNorm_condExp`,
`MeasureTheory.IsProjectiveLimit`; Tau Ceti `TauCeti.Measure.exists_isProjectiveLimit_nat`.

**Checks.**

- A constant sequence, with `p_n` the identity, has inverse limit `X_0`.
- For `Γ = Multiplicative ℤ` acting on `ZMod (2 ^ n)` by adding `1`, with the uniform measure and
  the reduction maps, the inverse limit is `ℤ_[2]` with its Haar probability measure and the map
  `x ↦ x + 1`. It is ergodic and it is not a finite system, although every `X_n` is finite.
- The product of the systems `X_0 × ⋯ × X_n` over `n`, with the coordinate projections, has
  inverse limit the infinite product with the product measure.

### 0.3 Cocycles and cohomology

Let `(X, μ)` be a system and `K` a Polish group. A *cocycle* (`IsCocycle Γ μ α`) is a map
`α : Γ → X → K` with every `α g` measurable and, for all `g h : Γ`,
`α (g * h) x = α g (h • x) * α h x` for `μ`-almost every `x`. It is *strict* when the identity
holds for every `x`; a map with the identity at every point is bundled as `StrictCocycle Γ X K`.
Prove:

- `α 1 x = 1` and `α g⁻¹ x = (α g (g⁻¹ • x))⁻¹` almost everywhere.
- **Strictification.** Every cocycle agrees, for each `g` almost everywhere, with a strict
  cocycle (`IsCocycle.exists_strict`). *Route:* the set of points all of whose translates
  satisfy all the identities is invariant and conull, since `Γ` is countable; put `α g x = 1`
  off it.
- **Cohomology.** `α` and `β` are *cohomologous* (`IsCohomologous Γ μ α β`) when there is a
  measurable `φ : X → K` with `β g x = φ (g • x) * α g x * (φ x)⁻¹` almost everywhere for every
  `g`; `φ` is a *transfer function*. This is an equivalence relation. A cocycle cohomologous to
  the constant `1` is a *coboundary* (`IsCoboundary Γ μ α`): `α g x = φ (g • x) * (φ x)⁻¹`.
- **Functoriality.** For a factor map `π : X → Y` and a cocycle `α` on `Y`,
  `fun g x ↦ α g (π x)` is a cocycle on `X` (the *lift* of `α`), and lifts of cohomologous
  cocycles are cohomologous. For a continuous homomorphism `θ : K →ₜ* K'`, `θ ∘ α` is a cocycle,
  and `θ` carries coboundaries to coboundaries.
- **Constant cocycles.** A map `α` with every `α g` constant is a cocycle if and only if
  `g ↦ α g` is a homomorphism `Γ →* K`. A cocycle cohomologous to such a homomorphism is a
  *quasi-coboundary* (`IsQuasiCoboundary Γ μ α`).
- **One transformation.** For `Γ = Multiplicative ℤ` acting by the powers of `T : X ≃ᵐ X`,
  `α ↦ α (ofAdd 1)` is a bijection from cocycles modulo almost everywhere equality onto
  measurable maps `ρ : X → K` modulo almost everywhere equality, with
  `α (ofAdd (n : ℕ)) = TauCeti.cocycle ρ T n` almost everywhere. Under it `α` is a coboundary
  with transfer function `φ` if and only if `ρ x = φ (T x) * (φ x)⁻¹` almost everywhere.
- **Commutative values.** For commutative `K` the cocycles modulo almost everywhere equality form
  a commutative group `Z¹(Γ, μ; K)` under pointwise multiplication, the coboundaries a subgroup
  `B¹(Γ, μ; K)`, and two cocycles are cohomologous exactly when their quotient is a coboundary.
- **The group of measurable maps.** The group `X →ₘ[μ] K` of almost everywhere classes of
  measurable maps, with the topology of convergence in measure, is a Polish group. *Route:* for
  a complete metric `d ≤ 1` inducing the topology of `K`, `D(f, f') = ∫ d (f x) (f' x) dμ` is a
  complete separable metric; a sequence converges for `D` exactly when it converges in measure,
  so the topology does not depend on `d`; multiplication and inversion are continuous by passing
  to almost everywhere convergent subsequences. For each
  `g`, `f ↦ f ∘ (g • ·)` is a continuous automorphism. For commutative `K`, `Z¹(Γ, μ; K)` is a
  closed subgroup of the product `Γ → (X →ₘ[μ] K)`, the coboundary map
  `∂ : (X →ₘ[μ] K) → Z¹(Γ, μ; K)`, `∂φ g = (φ ∘ (g • ·)) / φ`, is a continuous homomorphism,
  its kernel is the group of `Γ`-invariant maps, which is `K` when the system is ergodic, and
  its range `B¹(Γ, μ; K)` is a Borel subgroup (Host–Kra, *Nonconventional ergodic averages and
  nilmanifolds*, Appendices A.1, C.1 and C.3, for one transformation and compact abelian `K`).

*Needs:* ClassicalErgodicTheory §0.1; Mathlib `PolishSpace`, `MeasureTheory.AEEqFun`,
`MeasureTheory.TendstoInMeasure`, `MeasurableSet.image_of_continuousOn_injOn`; Tau Ceti
`TauCeti.cocycle`, `TauCeti.cocycle_add`.

**Checks.**

- Over the one-point system the cocycles are the homomorphisms `Γ →* K`, and two of them are
  cohomologous exactly when they are conjugate by an element of `K`. So for commutative `K` the
  only coboundary is the trivial homomorphism.
- Let `T` be the rotation `x ↦ x + a` of `UnitAddCircle` with `a` irrational, and `c : Circle`.
  The constant map `ρ = c` is a coboundary if and only if `c = exp (2πi n a)` for some `n : ℤ`:
  a transfer function is an eigenfunction of `T` with eigenvalue `c`.
- The identity `α (g * h) x = α h x * α g (h • x)`, with the factors in the other order, is not
  the cocycle identity: for it `g • (x, k) = (g • x, α g x * k)` fails to be an action when `K`
  is not commutative.

### 0.4 Skew products and vertical rotations

Let `(X, μ)` be a system, `K` a compact group, `L ≤ K` a closed subgroup and `α` a strict cocycle
with values in `K`. The *skew product* `X ×_α K ⧸ L` is the space `X × K ⧸ L` with the measure
`μ.prod m_{K/L}` and the action `g • (x, kL) = (g • x, (α g x * k) L)`; for `L = ⊥` it is the
*group extension* `X ×_α K` (`SkewProduct α`, whose points are pairs through
`SkewProduct.toProd`, with the measure `skewMeasure α μ m_K`). Prove:

- `X ×_α K ⧸ L` is a system, the first projection is a factor map onto `X`, and the map
  `X ×_α K → X ×_α K ⧸ L` is a factor map.
- If `β g x = φ (g • x) * α g x * (φ x)⁻¹` then `(x, kL) ↦ (x, (φ x * k) L)` is an isomorphism of
  `X ×_α K ⧸ L` onto `X ×_β K ⧸ L` over `X`.
- **Vertical rotations.** For `u : K` the map `V_u (x, k) = (x, k * u⁻¹)` of `X ×_α K` preserves
  the measure, commutes with the action of `Γ` and with the projection to `X`, and
  `u ↦ V_u` is an action of `K`. The σ-algebra of sets invariant under all `V_u`, `u ∈ L`, is the
  σ-algebra of the factor `X ×_α K ⧸ L` modulo null sets; for `L = K` it is that of `X`.
- **Decomposition of `L²`.** For a continuous finite-dimensional unitary representation `σ` of
  `K` on `V`, let `H_σ ⊆ L²(X ×_α K)` be the closed span of the functions
  `(x, k) ↦ f x * ⟪v, σ k w⟫` with `f ∈ L²(μ)`, `v w : V`. Each `H_σ` is invariant under `Γ`, the
  `H_σ` for pairwise inequivalent irreducible `σ` are mutually orthogonal and their sum is dense.
  For commutative `K` this reads `L²(X ×_α K) = ⨁_{χ ∈ K̂} L²(μ) ⊗ χ`, and on the summand of `χ`,
  identified with `L²(μ)`, `g` acts by `f ↦ (χ ∘ α g) * (f ∘ (g • ·))`.
- **One transformation.** For `Γ = Multiplicative ℤ`, the generator acts on `X ×_α K` by
  `T_ρ (x, k) = (T x, ρ x * k)` with `ρ = α (ofAdd 1)`.

(Host–Kra, *Nilpotent Structures in Ergodic Theory*, Ch. 5, §§1–2; Zimmer, *Extensions of ergodic
group actions*, §3, for the skew product over a compact group and Lemma 3.3 for cohomologous
cocycles.)

*Needs:* §0.3; ClassicalErgodicTheory §0.1; RepresentationTheory/CompactGroups §§0.1, 5.2;
Mathlib `MeasureTheory.Measure.prod`, `QuotientGroup.mk`, `PontryaginDual`.

**Checks.**

- For `α = 1`, `X ×_α K` is the product of `X` with the trivial action on `K`; it is not ergodic
  unless `K` is trivial.
- For the rotation `x ↦ x + a` of `UnitAddCircle` and `ρ x = x`, read in `UnitAddCircle` written
  multiplicatively, `T_ρ (x, y) = (x + a, y + x)` is Anzai's skew product of the torus.
- For a homomorphism `c : Γ →* K` regarded as a constant cocycle over the one-point system,
  `X ×_c K` is `K` with `Γ` acting by left translation through `c`.

### 0.5 Free actions of compact groups

Let `K` be a compact group acting on a system `(X, μ)` *by automorphisms*: a jointly measurable
action (`MeasurableSMul₂ K X`) that preserves `μ` and commutes with the action of `Γ`. The action
is *free* when there are a standard Borel probability space `(Y, ν)` and a measurable
`j : Y × K → X`, injective on a conull set, with `(ν.prod m_K).map j = μ` and
`u • j (y, k) = j (y, k * u⁻¹)` for all `u`, `k` and almost every `y`. Prove:

- The vertical rotations of §0.4 form a free action by automorphisms of `X ×_α K`, and the
  restriction of a free action to a closed subgroup is free (through a Borel section of
  `K → K ⧸ L`, Tau Ceti `IsOpenQuotientMap.exists_measurable_rightInverse`).
- **Criterion.** If `X` is a Polish space with its Borel σ-algebra, the action
  `K × X → X` is continuous, and the stabilizer of `μ`-almost every point is trivial, then the
  action is free. *Route:* the points with trivial stabilizer form an invariant `G_δ` set `X₀`;
  the quotient map `X₀ → X₀ ⧸ K` is open onto a metrizable space, so it has a Borel section
  `s` (Tau Ceti `IsOpenQuotientMap.exists_measurable_rightInverse`), and
  `j (y, k) = k⁻¹ • s y`; an invariant measure on `X₀` is the image of the product of its
  projection with `m_K`.
- **Group extensions.** An extension `π : X → Y` is isomorphic over `Y` to a group extension
  `Y ×_α K → Y` if and only if `K` has a free action by automorphisms of `X` whose σ-algebra of
  invariant sets is `π⁻¹(Y)` modulo `μ`. Under the isomorphism the action is that of the
  vertical rotations.
- **Vanishing of cohomology of a free action.** Let `K` be compact abelian with a free
  measure-preserving action on a standard Borel probability space `(X, μ)`, and let
  `Φ : K → X → Circle` be jointly measurable with `Φ (u * v) x = Φ u x * Φ v (u • x)` for all
  `u`, `v` and almost every `x`. Then there is a measurable `φ : X → Circle` with
  `Φ u x = φ (u • x) / φ x` for every `u` and almost every `x` (Host–Kra, *Nonconventional
  ergodic averages and nilmanifolds*, Lemma C.8).

*Needs:* §§0.3–0.4; Mathlib `MeasurableSMul₂`, `MulAction.stabilizer`,
`QuotientGroup.isOpenQuotientMap_mk`; Tau Ceti
`IsOpenQuotientMap.exists_measurable_rightInverse`.

**Checks.**

- The action of `Circle` on itself by `u • z = u ^ 2 * z` preserves Haar measure and is not free:
  `-1` fixes every point. Its quotient action of `Circle ⧸ {±1}` is free.
- The trivial action of a nontrivial `K` is not free, and its σ-algebra of invariant sets is the
  full one.

## Layer 1: the Kronecker factor

### 1.1 Compact vectors and the Kronecker factor

A vector `f ∈ L²(μ)` is *compact* (`IsCompactVector Γ μ f`) when its orbit `{g · f | g : Γ}` is
totally bounded. Let `H_c ⊆ L²(μ)` be the closed span of the finite-dimensional `Γ`-invariant
subspaces, the first summand of the decomposition of ClassicalErgodicTheory §2.4. The *Kronecker
factor*
`kroneckerFactor Γ μ` is the collection of measurable sets whose indicator is a compact vector.
Prove:

- `f` is compact if and only if `f ∈ H_c`.
- The collection `kroneckerFactor Γ μ` is a σ-algebra (`measurableSet_kroneckerFactor_iff`) and a
  factor σ-algebra (`isFactorAlgebra_kroneckerFactor`), and `L²(kroneckerFactor Γ μ) = H_c`.
  *Route:* the bounded compact vectors form a subalgebra closed under conjugation, absolute value
  and bounded almost everywhere limits, so the level sets of a compact vector have compact
  indicators.
- **Functoriality.** For a factor map `π : X → Y`, a function `f ∈ L²(ν)` is compact if and only
  if `f ∘ π` is, so `π⁻¹(kroneckerFactor Γ ν)` is the meet modulo `μ` of `kroneckerFactor Γ μ` and
  `π⁻¹(Y)`.
- A system is *compact* when `kroneckerFactor Γ μ` is the full σ-algebra modulo `μ`. The factor of
  `kroneckerFactor Γ μ` is compact, and it contains every factor of `X` that is compact.
- **Weak mixing.** The system is weakly mixing (ClassicalErgodicTheory §2.4) if and only if
  `kroneckerFactor Γ μ = ⊥ mod μ`.
- **Commutative `Γ`.** An *eigenfunction* with *eigenvalue* `λ : Γ →* Circle` is a nonzero
  `f ∈ L²(μ)` with `g · f = λ g • f` for all `g`; the set of eigenvalues is `eigenvalueGroup Γ μ`.
  Then `H_c` is the closed span of the eigenfunctions. If the system is ergodic, every
  eigenfunction has constant modulus, each eigenvalue has a one-dimensional eigenspace, and
  `eigenvalueGroup Γ μ` is a countable subgroup of `Γ →* Circle`.
- **One transformation.** For `Γ = Multiplicative ℤ` acting by the powers of `T`, the system is
  compact if and only if `T` has discrete spectrum (`HasDiscreteSpectrum`, ClassicalErgodicTheory
  §2.3), and `λ ↦ λ (ofAdd 1)` identifies `eigenvalueGroup` with the eigenvalue group of that
  section.

(Host–Kra, *Nilpotent Structures in Ergodic Theory*, Ch. 4, §2.)

*Needs:* §0.1; ClassicalErgodicTheory §§0.2, 2.3, 2.4; Mathlib `TotallyBounded`,
`Module.End.HasEigenvector`; Tau Ceti `Ergodic.koopmanEigenvalues`.

**Checks.**

- For the swap of two points of mass `1/2`, every function is compact and the eigenvalues of the
  generator are `1` and `-1`.
- For the two-sided Bernoulli shift on `ℤ → Bool` with the fair coin, the Kronecker factor is
  trivial although the system is not.
- A plausible wrong definition takes the sets `A` with `(g • ·) ⁻¹' A` in a finite family as
  `g` varies. For an irrational rotation of the circle it gives the trivial σ-algebra, whereas
  every set is in the Kronecker factor.

### 1.2 Rotations of compact homogeneous spaces

Let `K` be a compact group, `L ≤ K` a closed subgroup and `c : Γ →* K` a homomorphism. The
*rotation* `(K ⧸ L, c)` is `K ⧸ L` with the measure `m_{K/L}` and the action
`g • kL = (c g * k) L`. Prove:

- It is a compact system: translation by `K` is continuous on `L²(m_{K/L})`, so every orbit lies
  in a compact set.
- It is ergodic if and only if `closure (range c) * L = K`, that is, the closure of the image of
  `Γ` acts transitively on `K ⧸ L`. For `L = ⊥` this says that `c` has dense range.
- For commutative `K` and `L = ⊥`, the characters `χ ∈ K̂` are eigenfunctions with eigenvalue
  `χ ∘ c`; if `c` has dense range they form an orthonormal basis of eigenfunctions and
  `χ ↦ χ ∘ c` is an isomorphism of `K̂` onto the eigenvalue group.

(Host–Kra, *Nilpotent Structures in Ergodic Theory*, Ch. 4, §1.)

*Needs:* §1.1; RepresentationTheory/CompactGroups §§0.1, 5.2; LocallyCompactAbelianGroups §1.2;
Mathlib `MeasureTheory.Measure.IsHaarMeasure`, `DenseRange`.

**Checks.**

- `Γ = Multiplicative ℤ`, `K = Circle`, `c (ofAdd 1) = exp (2πi a)`: ergodic if and only if `a`
  is irrational.
- Let `Γ` be a countable dense subgroup of `SO(3)` acting on the sphere `SO(3) ⧸ SO(2)`. The
  system is compact and ergodic. It is not isomorphic to a rotation `(K', c')` of a compact group
  with `L = ⊥`: in `L²` of such a rotation every irreducible representation of `Γ` that occurs
  has multiplicity equal to its dimension, and in `L²` of the sphere the three-dimensional
  representation on the linear functions occurs once.
- The rotation of `Circle × Circle` by `c (ofAdd 1) = (z, z)` is not ergodic; the closure of the
  range is the diagonal.

### 1.3 The Halmos–von Neumann theorem

Prove:

- **Realization (Mackey).** Every ergodic compact system is isomorphic modulo null sets to a
  rotation `(K ⧸ L, c)` with `c` of dense range (`exists_rotation_of_compact`; Mackey, *Ergodic
  transformation groups with a pure point spectrum*, Theorem 1, which is the case of a one-point
  base of Zimmer, *Extensions of ergodic group actions*, Theorem 4.3). *Route:* take for `K` the
  closure of the image of `Γ` in the unitary group of `L²(μ)` with the strong operator topology,
  which is compact because every orbit is totally bounded; `K` acts on the measure algebra of
  `μ`, and by ergodicity transitively on a point realization.
- **Commutative `Γ`.** Assume `Γ` commutative. Every ergodic compact system is isomorphic modulo
  null sets to a rotation `(K, c)` of a compact abelian group with `c` of dense range, and
  `χ ↦ χ ∘ c` maps `K̂` onto `eigenvalueGroup Γ μ`, injectively because `c` has dense range, so
  that `K` is the dual of the discrete group `eigenvalueGroup Γ μ`
  (`exists_abelian_rotation_of_compact`). *Route:* the eigenfunctions `f_λ` of modulus `1` can be
  chosen with `f_λ * f_λ' = f_(λ * λ')`, because the constants `f_λ f_λ' / f_(λ λ')` form a
  symmetric 2-cocycle of the eigenvalue group with values in the divisible group `Circle`; then
  `x ↦ (λ ↦ f_λ x)` maps `X` to the dual.
- **Classification (Halmos–von Neumann).** Two ergodic compact systems of a commutative group
  `Γ` are isomorphic modulo null sets if and only if their eigenvalue groups are equal as
  subgroups of `Γ →* Circle` (`isIsomorphicModNullSMul_iff_eigenvalueGroup_eq`). Every countable
  subgroup `Λ` of `Γ →* Circle` is the eigenvalue group of a rotation of a compact metrizable
  abelian group by a homomorphism of dense range (`exists_rotation_eigenvalueGroup_eq`), namely
  of the rotation of `PontryaginDual Λ`, `Λ` carrying the discrete topology, by
  `c g = (λ ↦ λ g)`. For one transformation this refines the unitary equivalence of
  ClassicalErgodicTheory §2.3 to an isomorphism of systems.
- **The Kronecker factor as a rotation.** For an ergodic system of a commutative `Γ`, the factor
  of `kroneckerFactor Γ μ` is a rotation `(Z, c)` of a compact abelian group with dense range,
  with a factor map `π_Z : X → Z` satisfying `π_Z (g • x) = c g * π_Z x` almost everywhere
  (`exists_rotation_kroneckerFactor`); the pair `(Z, c)` is determined up to a unique
  isomorphism, and `π_Z` up to translation by an element of `Z`.

(Halmos and von Neumann, *Operator methods in classical mechanics II*; Host–Kra, *Nilpotent
Structures in Ergodic Theory*, Ch. 4, §§1–2.)

*Needs:* §§0.1, 1.1, 1.2; ClassicalErgodicTheory §§0.1, 2.3; LocallyCompactAbelianGroups
§§1.1, 1.2, 1.5; VonNeumannAlgebras §11.12; Mathlib `PontryaginDual`,
`PointwiseConvergenceCLM`; Tau Ceti `TauCeti.IsIsomorphicModNullSMul`.

**Checks.**

- The rotations of `UnitAddCircle` by `a` and by `-a` have the same eigenvalue group
  `{exp (2πi n a)}` and are isomorphic through `x ↦ -x`; the rotations by `a` and by `2a`, for
  `a` irrational, have different eigenvalue groups and are not isomorphic.
- The inverse limit of §0.2 on `ℤ_[2]` has eigenvalue group the roots of unity of order a power of
  `2`, whose dual is `ℤ_[2]`.

### 1.4 Invariant sets of a product

Prove:

- For two systems `(X, μ)` and `(Y, ν)` of `Γ`, every set of `X × Y` invariant modulo
  `μ.prod ν` under the diagonal action is, modulo null sets, measurable with respect to
  `(kroneckerFactor Γ μ).prod (kroneckerFactor Γ ν)` (`aeSMulInvariants_prod_le`). *Route:* an
  invariant function in `L²(μ.prod ν)` is the kernel of a Hilbert–Schmidt operator intertwining
  the two actions, and the eigenspaces of its modulus are finite-dimensional and invariant.
- **Commutative `Γ`, ergodic `X`.** With `(Z, c)` and `π_Z` as in §1.3, the invariant σ-algebra
  of `(X × X, μ.prod μ)` is generated modulo null sets by the map
  `(x, x') ↦ (π_Z x)⁻¹ * π_Z x'` into `Z` (Host–Kra, *Nonconventional ergodic averages and
  nilmanifolds*, §3.2).
- **Ergodic decomposition of the square.** In the same situation, for `s : Z` let `μ_s` be the
  measure on `X × X` with
  `∫ f(x) f'(x') dμ_s = ∫ E(f | Z)(z) * E(f' | Z)(s * z) dm_Z(z)`, the functions
  `E(· | Z)` being regarded as functions on `Z`. Then `μ.prod μ = ∫ μ_s dm_Z(s)`, and `μ_s` is
  invariant and ergodic for the diagonal action for `m_Z`-almost every `s` (the same reference,
  formulas (6) and (7)).

*Needs:* §§1.1, 1.3; ClassicalErgodicTheory §§0.8, 2.4; GeometryOfNumbersAndQuadraticArithmetic
§4.2; Mathlib `MeasureTheory.Measure.prod`; Tau Ceti `TauCeti.aeSMulInvariants`,
`TauCeti.relativeIndependentJoining`.

**Checks.**

- If `X` is weakly mixing, the first item says that `X × Y` has no more invariant sets than `Y`
  has, so `X × Y` is ergodic for every ergodic `Y`.
- For an ergodic rotation `(Z, c)`, `μ_s` is the image of `m_Z` under `z ↦ (z, s * z)`: the
  ergodic components of the square are the translates of the diagonal.

## Layer 2: compact extensions and the Mackey group

### 2.1 Modules of finite rank and compact extensions

Let `π : X → Y` be an extension. A *`Y`-module* is a closed subspace `M ⊆ L²(μ)` with
`(a ∘ π) * f ∈ M` for `f ∈ M` and `a ∈ L^∞(ν)`. It has *finite rank* when there are
`f₁, …, f_r ∈ M` such that the functions `∑ i, (a_i ∘ π) * f_i`, `a_i ∈ L^∞(ν)`, are dense in
`M`. A *generalized eigenfunction* of the extension is an element of a `Γ`-invariant `Y`-module of
finite rank. The extension is *compact* when the generalized eigenfunctions span a dense subspace
of `L²(μ)`. For a factor σ-algebra `𝓨` of `X` the same definitions apply with `L^∞(𝓨)` in place
of `L^∞(ν) ∘ π`: a closed `Γ`-invariant `𝓨`-module `M` of finite rank
(`IsInvariantFiniteRankModule Γ 𝓨 μ M`), the closed span `generalizedEigenspace Γ 𝓨 μ` of the
generalized eigenfunctions, and compactness of `X` over `𝓨` (`IsCompactOver Γ 𝓨 μ`), which says
that this closed span is all of `L²(μ)`. The extension `π` is compact exactly when `X` is compact
over `π⁻¹(Y)`. Prove:

- Over the one-point system, a `Y`-module of finite rank is a finite-dimensional subspace, and the
  extension `X → pt` is compact if and only if `X` is a compact system (§1.1).
- An isomorphism of extensions over `Y` preserves compactness, and `Y → Y` is compact.
- **Intermediate factors.** If `X → W → Y` are extensions and `X → Y` is compact, then `W → Y`
  and `X → W` are compact. *Route:* conditional expectation on `W` carries an invariant
  `Y`-module of finite rank onto one of `W`; the `W`-module generated by an invariant `Y`-module
  of finite rank is invariant of finite rank.
- **Inverse limits.** If `𝓐_n ≥ 𝓨` is an increasing sequence of factor σ-algebras, each compact
  over `𝓨`, then `⨆ n, 𝓐_n` is compact over `𝓨`.
- **Skew products.** For a strict cocycle `α` on `Y` with values in a compact group `K` and a
  closed subgroup `L`, `Y ×_α K ⧸ L → Y` is compact: the functions
  `(y, kL) ↦ f y * ⟪v, σ k w⟫`, with `σ` irreducible and `w` fixed by `σ L`, span invariant
  modules of rank at most `dim σ`.
- **Invariant kernels.** For `X` ergodic, the closed span of the generalized eigenfunctions is
  the closed span of the functions
  `H ∗ f = fun x ↦ ∫ H (x, x') * f x' d(factorDisintegration π μ (π x)) x'`,
  where `f ∈ L²(μ)` and `H` runs over the bounded functions on `X × X` that are invariant modulo
  `relativeSelfJoining π μ` under the diagonal action.
- **Bounded generators.** For `X` ergodic, every nonzero `Γ`-invariant `Y`-module of finite rank
  is generated by finitely many bounded functions `f₁, …, f_r` with
  `E(f_i * conj f_j | π⁻¹(Y)) = δ_ij` almost everywhere, and `∑ i, ‖f_i x‖ ^ 2` is almost
  everywhere constant.

(Glasner, *Ergodic Theory via Joinings*, Ch. 9, §§2–3; Furstenberg, *Recurrence in Ergodic Theory
and Combinatorial Number Theory*, Ch. 6; Zimmer, *Extensions of ergodic group actions*.)

*Needs:* §§0.1, 0.2, 0.4, 1.1; ClassicalErgodicTheory §§0.1, 0.8; Mathlib
`MeasureTheory.condExp`, `MeasureTheory.Lp`; Tau Ceti `TauCeti.factorDisintegration`,
`TauCeti.relativeSelfJoining`.

**Checks.**

- Anzai's skew product `(x, y) ↦ (x + a, y + x)` of the torus, `a` irrational, is a compact
  extension of the rotation `x ↦ x + a`, which is a compact extension of a point. It is not a
  compact extension of a point: its Kronecker factor is the first coordinate. So a composite of
  compact extensions need not be compact.
- A product extension `Y × W → Y` with `W` a nontrivial Bernoulli shift is not compact: the
  generalized eigenfunctions are the functions of the first coordinate.
- Rank is counted over `L^∞(Y)`, not over `ℂ`: for `Y` the irrational rotation and
  `X = Y × Bool` with the trivial action on the second coordinate, `L²(X)` has rank `2` over `Y`
  and infinite dimension.

### 2.2 The Mackey group

Let `Y` be an ergodic system, `K` a compact group and `α` a strict cocycle on `Y` with values in
`K`. Prove the following. Items 1 to 4 are Zimmer, *Extensions of ergodic group actions*, §3;
items 5 and 6 come with routes. Zimmer works with a locally compact second countable group acting
on the right of a Lebesgue space and the cocycle identity `α (s, g h) = α (s, g) α (s g, h)`; his
countable discrete case is the present setting with the order of products reversed, so that his
cosets `k M` become the cosets `M k` below.

1. **Existence.** There are a closed subgroup `M ≤ K` and a strict cocycle `β` cohomologous to
   `α` with `β g y ∈ M` for all `g`, `y`, such that `Y ×_β M` is ergodic
   (`exists_mackeyGroup`). Such an `M` is a *Mackey group* of `α`. (Zimmer, Corollary 3.8 (i)
   and (ii), with Lemma 3.6 for the values in `M` at every point.)
2. **Uniqueness.** Two Mackey groups of `α` are conjugate in `K`, and every conjugate of a
   Mackey group is one. (Zimmer, Corollary 3.8 (iii) and Theorem 3.9: if `Y ×_β M` is ergodic
   then `β` is minimal in his sense also as a cocycle with values in `K`.)
3. **Ergodic components.** With `β` and `M` as in item 1, a function on `Y ×_β K` is invariant
   under `Γ` if and only if it is almost everywhere of the form `(y, k) ↦ F (Mk)` for a
   measurable `F` on the space `M \ K` of right cosets. The ergodic decomposition of
   `ν.prod m_K` for the action of `Y ×_β K` is the family of measures
   `(ν.prod m_M).map fun (y, m) ↦ (y, m * k)` indexed by `Mk`. *Route:* a Borel section of
   `K → M \ K` identifies `Y ×_β K` with the product of `Y ×_β M` and `M \ K`, on which `Γ`
   acts trivially (the proof of Zimmer, Theorem 3.9).
4. **Ergodicity.** `Y ×_α K` is ergodic if and only if `K` is a Mackey group of `α`, if and only
   if `α` is not cohomologous to a cocycle with values in a proper closed subgroup of `K`
   (Zimmer, Theorem 3.5 and Corollary 3.8 (ii)). For a closed subgroup `L`, `Y ×_α K ⧸ L` is
   ergodic if and only if `M * L = K`, that is, `M` acts transitively on `K ⧸ L`; this
   condition does not change when `M` is replaced by a conjugate. *Route:* by item 3 an
   invariant function on `Y ×_α K ⧸ L` is a function on the double coset space `M \ K ⧸ L`,
   and the image of `m_K` there has full support, so it is a point mass exactly when the space
   is a single point.
5. **Intermediate factors.** If `Y ×_α K` is ergodic, the factor σ-algebras between that of `Y` and
   the full one are exactly, modulo null sets, the σ-algebras of sets invariant under the vertical
   rotations `V_u`, `u ∈ L`, for closed subgroups `L ≤ K`; distinct subgroups give distinct
   σ-algebras, and the factor of `L` is `Y ×_α K ⧸ L`. *Route:* let `𝓩` be an intermediate factor
   σ-algebra and `L` the closed subgroup of the `u` with `V_u` fixing every `𝓩`-measurable set
   modulo null sets. The relatively independent self-joining `λ` of `Y ×_α K` over `𝓩` lives on the
   pairs `((y, k), (y, k'))`, and `((y, k), (y, k')) ↦ (y, k, k⁻¹ * k')` carries it to an invariant
   measure on `(Y ×_α K) × K`, `Γ` acting trivially on the last factor. Its conditional measures
   given the last coordinate are invariant with average `ν.prod m_K`, which is ergodic, so `λ` is
   the image of `(ν.prod m_K).prod P` for a probability measure `P` on `K`, and
   `E(F | 𝓩) = ∫ F ∘ V_(u⁻¹) dP(u)` for `F ∈ L²`. For `F` that is `𝓩`-measurable this forces
   `F ∘ V_(u⁻¹) = F` for `P`-almost every `u`, so `P` is carried by `L`; hence every `F` fixed by
   the `V_u`, `u ∈ L`, satisfies `E(F | 𝓩) = F`.
6. **Automorphisms over the base.** If `Y ×_α K` is ergodic, the measure-preserving maps of
   `Y ×_α K` that commute with `Γ` and with the projection to `Y` are, modulo null sets, exactly
   the vertical rotations. *Route:* the graph of such a map `Φ` is a self-joining over `Y`, so
   as in item 5 (whose first steps use only that the self-joining is invariant, lives on pairs
   with the same `y` and has the ergodic marginal `ν.prod m_K`) it is the image of
   `(ν.prod m_K).prod P`. Given the first coordinate, the last coordinate `k⁻¹ * k'` then has
   conditional law `P`, while on a graph it is the function `x ↦ k(x)⁻¹ * k(Φ x)` of the first
   coordinate; so `P` is a point mass `δ_u` and `Φ = V_(u⁻¹)` almost everywhere.

*Needs:* §§0.1, 0.3–0.5; ClassicalErgodicTheory §0.8; GeometryOfNumbersAndQuadraticArithmetic
§4.2; RepresentationTheory/CompactGroups §5.2; Mathlib `Subgroup`, `IsClosed`; Tau Ceti
`TauCeti.exists_measurable_forall_mem`, `IsOpenQuotientMap.exists_measurable_rightInverse`,
`TauCeti.relativeSelfJoining`.

**Checks.**

- For a homomorphism `c : Γ →* K` over the one-point system, the Mackey group is the closure of
  the range of `c`, and item 3 is the decomposition of `K` into right cosets of that closure.
- For the rotation of `UnitAddCircle` by an irrational `a` and the constant `ρ = exp (2πi a)`
  with values in `Circle`, `T_ρ` is the rotation of the torus by `(a, a)`: the Mackey group is
  trivial, `ρ` being the coboundary of `x ↦ exp (2πi x)`, and the ergodic components are the
  translates of the diagonal.
- For Anzai's cocycle `ρ x = exp (2πi x)` over the same rotation the Mackey group is `Circle`.
- Items 3 and 5 use right cosets `Mk` and right-invariance under `L` respectively; with the skew
  product acting on the left, the left cosets `kM` are not invariant.

### 2.3 Compact extensions as homogeneous skew products

Prove, for an extension `π : X → Y` with `X` ergodic:

- **The Mackey–Zimmer theorem.** Let `K` be a compact group, `L ≤ K` a closed subgroup, `α` a
  strict cocycle on `Y` with values in `K`, and `θ : X → K ⧸ L` a measurable map with
  `θ (g • x) = α g (π x) • θ x` for every `g` and `μ`-almost every `x`, such that
  `π⁻¹(Y) ⊔ MeasurableSpace.comap θ inferInstance` is the full σ-algebra modulo `μ` (`X` is a
  *homogeneous extension* of `Y` by `K ⧸ L`). Then there are a closed subgroup `H ≤ K` and a
  strict cocycle `β` on `Y` with values in `H`, cohomologous to `α` as a cocycle with values in
  `K`, such that `Y ×_β H` is ergodic and `X` is isomorphic over `Y` to `Y ×_β H ⧸ (H ⊓ L)`.
  For `L = ⊥` this says that an ergodic group extension is a skew product by a Mackey group of
  its cocycle. (Jamneshan and Tao, *An
  uncountable Mackey–Zimmer theorem*, Theorem 1.6 (ii) for countable `Γ`, standard `Y` and
  metrizable `K`, deduced in §11 there from Theorem 1.7 (ii); the subgroup `H ⊓ L` is fixed in
  §10 there and the cohomology of `β` with `α` in §11.) *Route:* the pairs `(x, k)` with
  `k L = θ x`, with `μ` times the image of `m_L` on the coset `θ x` and the action
  `g • (x, k) = (g • x, α g (π x) * k)`, form a system over `X`; almost every ergodic component
  of it projects to `μ`, which is ergodic, and is an ergodic group extension `X'` of `Y` with
  vertical coordinate `k`. The image of `X'` in `Y ×_α K` is an ergodic invariant measure
  projecting to `ν`, and its average over the vertical rotations is `ν.prod m_K`, so it is an
  ergodic component of `ν.prod m_K`. By §2.2, item 3, after the transfer function from `α` to a
  cocycle with values in a Mackey group `H₀` it is `(ν.prod m_H₀).map fun (y, h) ↦ (y, h * k₀)`
  for some `k₀`. With `H = k₀⁻¹ * H₀ * k₀` and the transfer function multiplied on the left by
  `k₀⁻¹`, this gives `X' ≅ Y ×_β H`, carries `θ` into `H ⧸ (H ⊓ L) ⊆ K ⧸ L`, and so gives
  `X ≅ Y ×_β H ⧸ (H ⊓ L)`.
- **Structure theorem.** `π` is compact, that is, `IsCompactOver Γ π⁻¹(Y) μ`, if and only if there
  are a compact group `K`, a closed subgroup `L ≤ K` and a strict cocycle `α` on `Y` with values in
  `K` such that `X` is isomorphic over `Y` to `Y ×_α K ⧸ L`
  (`isCompactOver_iff_exists_homogeneous`). The triple can be chosen with `Y ×_α K` ergodic.
  (Zimmer, *Extensions of ergodic group actions*, Theorem 4.3, whose hypothesis "relatively discrete
  spectrum" is compactness in the sense of §2.1 by Jamneshan, *An uncountable Furstenberg–Zimmer
  structure theory*, Remark 4.2; the module form is Theorem 5.3 there, and the converse Remark 5.5.)
- Hence every compact extension `X → Y` with `X` ergodic is a factor, over `Y`, of an ergodic
  group extension of `Y`.

*Route for the structure theorem.* `L²(μ)` is separable, so countably many invariant modules of
finite rank `M_i` span a dense subspace. By §2.1 each has bounded generators
`F_i = (f_1, …, f_(r_i))` with `E(f_j * conj f_l | π⁻¹(Y)) = δ_jl` and `∑ j, ‖f_j‖ ^ 2 = r_i`
almost everywhere, and `F_i (g • x) = A_i g (π x) • F_i x` for a cocycle `A_i` with values in
the unitary group `U(r_i)`. Then `θ = (F_i / √r_i)_i` maps `X` to the product of the unit
spheres `U(r_i) ⧸ U(r_i - 1)`, which is `U ⧸ L` for `U = ∏ U(r_i)` and `L = ∏ U(r_i - 1)`;
`π` and `θ` generate the σ-algebra of `X`, and the Mackey–Zimmer theorem applies (Jamneshan, the
proof of Theorem 5.3). The converse is the skew-product item of §2.1.

*Needs:* §§0.3, 0.4, 2.1, 2.2; GeometryOfNumbersAndQuadraticArithmetic §4.2; Mathlib
`Matrix.unitaryGroup`, `MeasureTheory.Measure.prod`; Tau Ceti
`TauCeti.exists_measurable_forall_mem`, `IsOpenQuotientMap.exists_measurable_rightInverse`,
`TauCeti.IsIsomorphismModNullSMul`.

**Checks.**

- For `Y` a point this is the realization theorem of §1.3.
- In the Mackey–Zimmer theorem `H` can be smaller than `K`: for `Y` the rotation of
  `UnitAddCircle` by an irrational `a`, `X = Y` with `π` the identity, `K = Circle`, `L = ⊥`,
  the constant cocycle `α = exp (2πi a)` and `θ x = exp (2πi x)`, the conclusion holds with
  `H = ⊥` and `β = 1`, the transfer function being `x ↦ (θ x)⁻¹`.
- A two-point extension `X = Y × Bool`, with `g • (y, b) = (g • y, b xor ε g y)` for a cocycle
  `ε` with values in `Bool`, is the case `K = ℤ/2`, `L = ⊥`.

### 2.4 The maximal compact extension and relative weak mixing

Let `X` be an ergodic system and `𝓨` a factor σ-algebra. The *maximal compact extension of `𝓨` in
`X`*, `relKroneckerFactor Γ 𝓨 μ`, written `𝒦(X | 𝓨)`, is the collection of measurable sets whose
indicator lies in the closed span of the generalized eigenfunctions over `𝓨`. Prove:

- `𝒦(X | 𝓨)` is a factor σ-algebra containing `𝓨` (`isFactorAlgebra_relKroneckerFactor`),
  `L²(𝒦(X | 𝓨))` is the closed span of the generalized eigenfunctions, `𝒦(X | 𝓨)` is compact
  over `𝓨`, and it contains every factor σ-algebra `𝓦 ≥ 𝓨` that is compact over `𝓨`. *Route:*
  by the bounded generators of §2.1 the bounded generalized eigenfunctions form an algebra closed
  under conjugation.
- `𝒦(X | ⊥) = kroneckerFactor Γ μ` modulo `μ`, for every system, ergodic or not
  (`relKroneckerFactor_bot`), and `𝒦(X | 𝓨) ≤ 𝒦(X | 𝓨') mod μ` for `𝓨 ≤ 𝓨'`.
- For a factor σ-algebra `𝓦 ≥ 𝓨`, the maximal compact extension of `𝓨` in the factor of `𝓦` is
  the meet modulo `μ` of `𝓦` and `𝒦(X | 𝓨)`.
- **Invariant sets of a relative product.** Let `π₁ : X₁ → Y` and `π₂ : X₂ → Y` be extensions
  with `X₁`, `X₂` ergodic. Every set of `X₁ × X₂` invariant under the diagonal action modulo the
  relatively independent joining `relativeIndependentJoining π₁ π₂ μ₁ μ₂` is, modulo that
  measure, measurable with respect to `𝒦(X₁ | Y).prod 𝒦(X₂ | Y)`
  (`aeSMulInvariants_relativeIndependentJoining_le`).
- **Dichotomy.** The extension of `𝓨` by `X` is relatively weakly mixing
  (ClassicalErgodicTheory §1.5) if and only if `𝒦(X | 𝓨) = 𝓨 mod μ`. Over an ergodic base,
  relative weak mixing of a factor map `π : X → Y` is ergodicity of the diagonal action for the
  relative self-product `relativeSelfJoining π μ` (the same section); in this form, for `π` with
  `π⁻¹(Y) = 𝓨 mod μ`, the statement is `ergodicSMul_relativeSelfJoining_iff`. So an extension
  `X → Y` with `X` ergodic that is not relatively weakly mixing has an intermediate extension
  `X → W → Y` with `W → Y` compact and not an isomorphism.
- An extension with `X` ergodic that is both compact and relatively weakly mixing is an
  isomorphism modulo null sets.

(Furstenberg, *Recurrence in Ergodic Theory and Combinatorial Number Theory*, Ch. 6; Glasner,
*Ergodic Theory via Joinings*, Ch. 9, §§4–5; Zimmer, *Ergodic actions with generalized discrete
spectrum*, Theorem 7.3 and Corollary 7.10, with relative weak mixing defined there, Definition
7.9, by ergodicity of the relative product; Jamneshan, *An uncountable Furstenberg–Zimmer
structure theory*, Theorem 1.2.)

*Needs:* §§0.1, 1.1, 1.4, 2.1; ClassicalErgodicTheory §§0.8, 1.5; Tau Ceti
`TauCeti.relativeIndependentJoining`, `TauCeti.relativeSelfJoining`,
`TauCeti.aeSMulInvariants`.

**Checks.**

- For Anzai's skew product over a point, `𝒦(X | ⊥)` is the first coordinate, and
  `𝒦(X | 𝒦(X | ⊥))` is everything.
- For `X = Y × W` with `Y` an ergodic rotation and `W` a Bernoulli shift, `𝒦(X | Y) = Y` and the
  extension is relatively weakly mixing.
- The dichotomy needs the intermediate factor: Anzai's skew product over a point is neither
  compact nor weakly mixing.

## Layer 3: extensions by compact abelian groups and coboundaries

### 3.1 Extensions by compact abelian groups

Let `Y` be an ergodic system, `K` a compact abelian group and `α` a strict cocycle on `Y` with
values in `K`. Prove (Host–Kra, *Nilpotent Structures in Ergodic Theory*, Ch. 5, §2; Host–Kra,
*Nonconventional ergodic averages and nilmanifolds*, Appendix C.1–C.2):

- The set `Λ(α)` of characters `χ : K̂` such that `χ ∘ α` is a coboundary is a subgroup of `K̂`,
  and the subgroup `Λ(α)_⊥ ≤ K` of the elements on which every `χ ∈ Λ(α)` is `1`
  (LocallyCompactAbelianGroups §1.2) is the Mackey group of `α`: for commutative `K` it is a
  single subgroup, not a conjugacy class.
- **Ergodicity.** `Y ×_α K` is ergodic if and only if `χ ∘ α` is not a coboundary for any
  `χ ≠ 1` (`ergodicSMul_skewProduct_iff_forall_character`). The invariant functions in
  `L²(Y ×_α K)` are the closed span of the functions `(y, k) ↦ f y * χ k` with `χ ∈ Λ(α)` and
  `χ (α g y) * f (g • y) = f y`.
- **Intermediate factors.** If `Y ×_α K` is ergodic, the intermediate factor σ-algebras are the
  σ-algebras of sets invariant under the vertical rotations of a closed subgroup `V ≤ K`; the
  factor of `V` is the group extension `Y ×_{α mod V} (K ⧸ V)`, and `Y ×_α K` is the extension of
  it by `V` with a cocycle whose composite with `K → K ⧸ V` is trivial.
- **Eigenfunctions.** Assume `Γ` commutative and `Y ×_α K` ergodic. The eigenfunctions of
  `Y ×_α K` are the functions `(y, k) ↦ f y * χ k` with `χ : K̂` and `f ∈ L²(ν)` nonzero such
  that `f (g • y) * χ (α g y) = λ g * f y` for every `g` and almost every `y`, for a
  homomorphism `λ : Γ →* Circle`, which is then the eigenvalue. Such an `f` exists for `χ` if
  and only if `χ ∘ α` is a quasi-coboundary: `‖f‖` is invariant, hence constant, and the inverse
  of `f / ‖f‖` is a transfer function from `λ` to `χ ∘ α`; conversely the inverse of such a
  transfer function is such an `f`. The cocycle is *weakly mixing* when `Y ×_α K` is ergodic and
  its Kronecker factor is that of `Y`; this holds if and only if `χ ∘ α` is not a
  quasi-coboundary for any `χ ≠ 1`.
- **Joins.** Let `W = Y ×_α K` be ergodic, and let `W` and a system `Y'` be factors of an ergodic
  system `X`, with factor σ-algebras `𝓦`, `𝓨`, `𝓨'` of `X`. Then `𝓦 ⊔ 𝓨'` is, modulo null sets,
  a group extension of `𝓨 ⊔ 𝓨'` by a closed subgroup `V ≤ K`, with the cocycle of `α` lifted to
  `𝓨 ⊔ 𝓨'` and cohomologous to a cocycle with values in `V`. If `χ : K̂` and
  `E(f_χ | 𝓨 ⊔ 𝓨') ≠ 0` for `f_χ (y, k) = χ k`, then `f_χ` is measurable with respect to
  `𝓨 ⊔ 𝓨'` and `χ` is trivial on `V` (the second reference, Lemma C.2).

*Needs:* §§0.3–0.5, 1.1, 2.2; LocallyCompactAbelianGroups §§1.1, 1.2; Mathlib `PontryaginDual`.

**Checks.**

- For Anzai's cocycle `ρ x = exp (2πi x)` over the rotation by an irrational `a`, and
  `χ_n z = z ^ n`, the equation `f (x + a) = exp (2πi n x) f x` has no nonzero solution in `L²`
  for `n ≠ 0`: it gives `‖f̂ (m - n)‖ = ‖f̂ m‖` for all `m`. So `Λ(ρ)` is trivial and the skew
  product is ergodic.
- For the constant `ρ = exp (2πi a)` over the same rotation, `Λ(ρ)` is all of `ℤ` and the Mackey
  group is trivial.
- For the constant `ρ = exp (2πi b)` with `1, a, b` linearly independent over `ℚ`, the skew
  product is the ergodic rotation of the torus by `(a, b)`. Every `χ ∘ ρ` is a quasi-coboundary,
  being constant, and none with `χ ≠ 1` is a coboundary: the cocycle is ergodic and not weakly
  mixing.

### 3.2 The Moore–Schmidt theorem

Let `(X, μ)` be a system, not necessarily ergodic, `K` a compact abelian group and `α` a cocycle
with values in `K`. Prove that `α` is a coboundary if and only if `χ ∘ α` is a coboundary, with
values in `Circle`, for every `χ : K̂` (`isCoboundary_iff_forall_character`). This is Moore and
Schmidt, *Coboundaries and homomorphisms for nonsingular actions and a problem of H. Helson*,
Theorem 4.3, in the form of Jamneshan and Tao, *An uncountable Moore–Schmidt theorem*,
Theorem 1.1: `Γ` countable and discrete, `X` a standard Borel space with a probability measure,
`K` compact metrizable abelian, the cocycle and coboundary identities holding almost everywhere
for each `g`, and no ergodicity. (Theorem 1.6 there drops the countability hypotheses for
actions on measure algebras, and §6 there recovers Theorem 1.1 from it; Host–Kra,
*Nonconventional ergodic averages and nilmanifolds*, Lemma C.1, is the case of one
transformation.)

*Route* (Jamneshan and Tao, §4, with the group of invariant maps in place of the constants).
Choose for each `χ` a measurable `f_χ : X → Circle` with `χ (α g x) = f_χ (g • x) / f_χ x`. Then
`f_(χ * χ') / (f_χ * f_χ')` lies in the group `A` of classes of `Γ`-invariant measurable maps
`X → Circle`, a subgroup of the group `B` of classes of all measurable maps `X → Circle`. The
group `A` is divisible (take measurable `n`-th roots), hence injective, so there is a
homomorphism `w : B → A` that is the identity on `A`. The classes `f_χ / w f_χ` still satisfy
`χ (α g x) = f_χ (g • x) / f_χ x` and are multiplicative in `χ`; since `K̂` is countable, for
almost every `x` they define a character of `K̂`, that is, by duality, a point `φ x ∈ K`, and
`φ` is a transfer function for `α`.

*Needs:* §0.3; LocallyCompactAbelianGroups §1.1; VonNeumannAlgebras §11.12; Mathlib
`PontryaginDual`, `DivisibleBy`, `AddCommGrpCat.injective_of_divisible`.

**Checks.**

- For `K = Circle` the statement is trivial, the identity character being among the `χ`.
- For `K = Circle × Circle` and `α = (α₁, α₂)`, the theorem says that `α` is a coboundary as soon
  as every `α₁ ^ m * α₂ ^ n` is; the transfer functions of `α₁` and `α₂` then combine.
- For a finite group `K = ZMod 2 × ZMod 2`, written multiplicatively, the three nontrivial
  characters are tested; testing the two coordinate characters suffices, the third being their
  product.

### 3.3 Coboundaries, ergodic decomposition and squares

Prove (Host–Kra, *Nonconventional ergodic averages and nilmanifolds*, Appendix C.3–C.4, for one
transformation):

- **Coboundaries on invariant fibres.** Let `(X, μ)` be a system, `p : X → W` a measurable map to
  a standard Borel space with `p (g • x) = p x` almost everywhere for every `g`, and
  `μ_w = factorDisintegration p μ w`. Let `K` be a compact abelian group and `α` a strict cocycle
  with values in `K`. Then `α` is a coboundary for `μ` if and only if it is a coboundary for
  `μ_w` for `μ.map p`-almost every `w` (Corollary C.4 there). In particular a cocycle is a
  coboundary if and only if it is a coboundary on almost every ergodic component. *Route:* by
  §3.2 take `K = Circle`; on `X ×_α Circle` let `P` be the conditional expectation on the
  invariant σ-algebra; for `f` in a countable dense set of bounded functions,
  `P (f ⊗ id) = ψ_f ⊗ id` with `ψ_f (g • x) * α g x = ψ_f x`, and `α` is a coboundary
  for `μ_w` exactly when `μ_w` gives full measure to the union of the invariant sets
  `{ψ_f ≠ 0}`, on which the `ψ_f / ‖ψ_f‖` patch to a transfer function.
- **Cocycles depending on one coordinate of a square.** Assume `Γ` commutative and `X` ergodic.
  Let `K` be a compact abelian group and `α` a cocycle with values in `K`. If
  `(g, (x, x')) ↦ α g x` is a coboundary of the system `(X × X, μ.prod μ)` with the diagonal
  action, then `α` is a coboundary of `X` (Lemma C.6 there).
- **Differences on a square.** Assume `Γ` commutative and `X` ergodic. Let `α` be a cocycle with
  values in a torus `Fin d → Circle`. If `(g, (x, x')) ↦ α g x / α g x'` is a coboundary of
  `(X × X, μ.prod μ)`, then `α` is a quasi-coboundary (Lemma C.5 there, from Moore and Schmidt).

*Route for the last two items.* For `K = Circle` a transfer function `F` on `X × X` is the kernel
of a nonzero Hilbert–Schmidt operator `A` on `L²(μ)` that intertwines the Koopman representation,
respectively the representation `W_g ψ = conj (α g) * (ψ ∘ (g • ·))`, with `W`. A nonzero
eigenspace of `A* A` is finite-dimensional and invariant, so it contains a common eigenvector of
the commutative group `Γ`, whose image under `A` is a function `h` with
`conj (α g x) * h (g • x) = λ g * h x`; `‖h‖` is constant by ergodicity. For the second item the
eigenvector is an eigenfunction `e` of `X` with eigenvalue `λ`, and `h * conj e` is a transfer
function. For general `K` in the second item apply §3.2.

*Needs:* §§0.3, 0.4, 1.1, 3.2; ClassicalErgodicTheory §0.2; GeometryOfNumbersAndQuadraticArithmetic
§4.2; Mathlib `MeasureTheory.condExp`; Tau Ceti `TauCeti.factorDisintegration`,
`TauCeti.aeSMulInvariants`.

**Checks.**

- For the identity map on two points and `ρ` with values `1` and `-1` in `Circle`, `ρ` is not a
  coboundary, and it is not a coboundary on the component where `ρ = -1`.
- In the third item with `d = 1`, take the constant cocycle `α g = λ g` for a homomorphism
  `λ : Γ →* Circle` that is not an eigenvalue of `X`. The quotient `α g x / α g x'` is `1`, a
  coboundary, and `α` is a quasi-coboundary that is not a coboundary: the conclusion cannot be
  strengthened to "coboundary".
- For an ergodic rotation `(Z, c)` and the constant cocycle `α g = χ (c g)`, `χ : Ẑ`, the lifted
  cocycle on the square is the coboundary of `(z, z') ↦ χ z`, and `α` is the coboundary of `χ`.

### 3.4 Cocycles under a group of automorphisms

Let `(X, μ)` be an ergodic system, `K` a compact abelian group with a free action by
automorphisms of `X` (§0.5), and `ρ` a cocycle with values in `Circle` such that for every
`u : K` the cocycle `(g, x) ↦ ρ g (u • x) / ρ g x` is a coboundary. Prove that there are an open
subgroup `K₀ ≤ K` and a cocycle `ρ'` cohomologous to `ρ` with `ρ' g (u • x) = ρ' g x` almost
everywhere for all `g` and all `u ∈ K₀` (Host–Kra, *Nonconventional ergodic averages and
nilmanifolds*, Lemma C.9).

*Route.* The pairs `(u, f)` with `u : K`, `f : X →ₘ[μ] Circle` and
`ρ g (u • x) / ρ g x = f (g • x) / f x` form a closed subgroup `𝒢` of the skew product of `K`
with the Polish group `X →ₘ[μ] Circle` of §0.3. The projection `𝒢 → K` is onto with kernel the
constants `Circle`, by ergodicity, so `𝒢` is compact, and it is nilpotent of class at most `2`
with `Circle` central. The commutator induces a continuous bilinear map `K × K → Circle`, hence
a continuous homomorphism `K → K̂`, whose kernel `K₀` is open because `K̂` is discrete. Over `K₀`
the group is commutative, so it splits as `K₀ × Circle`, giving `u ↦ f_u` with
`f_(u * v) = f_u * (f_v ∘ (u • ·))`; by §0.5 there is `φ` with `f_u = (φ ∘ (u • ·)) / φ`, and
`ρ' g = ρ g * φ / (φ ∘ (g • ·))`.

*Needs:* §§0.3, 0.5; LocallyCompactAbelianGroups §§1.1, 1.5; Mathlib `PontryaginDual`,
`OpenSubgroup`.

**Checks.**

- If `K` is connected then `K₀ = K`.
- If `ρ` is already invariant under `K`, the conclusion holds with `ρ' = ρ` and `K₀ = K`.

## Layer 4: the Furstenberg–Zimmer tower

### 4.1 The distal tower

Let `X` be an ergodic system and `𝓨` a factor σ-algebra. Define, by transfinite recursion on
ordinals, `distalTower Γ 𝓨 μ 0 = 𝓨`, `distalTower Γ 𝓨 μ (ξ + 1) = 𝒦(X | distalTower Γ 𝓨 μ ξ)`
(§2.4), and at a limit ordinal the supremum of the preceding terms. Prove:

- Every term is a factor σ-algebra and the tower is increasing.
- There is a countable ordinal `η` with
  `distalTower Γ 𝓨 μ (η + 1) = distalTower Γ 𝓨 μ η mod μ` (`exists_distalTower_succ_eq`),
  because a strictly increasing chain of closed subspaces of the separable space `L²(μ)` is
  countable (Jamneshan, *An uncountable Furstenberg–Zimmer structure theory*, Remark 5.6). The
  value at such an `η` does not depend on `η`; it is the *maximal distal extension* `𝓓(X | 𝓨)`
  of `𝓨` in `X`, and the least such `η` is the *order* of the tower.
- The extension of `𝓨` by `X` is *distal* when `𝓓(X | 𝓨)` is the full σ-algebra modulo `μ`. This
  holds if and only if there are a countable ordinal `η` and an increasing family of factor
  σ-algebras `(𝓦_ξ)_{ξ ≤ η}` with `𝓦_0 = 𝓨`, `𝓦_η` full, `𝓦_(ξ+1)` compact over `𝓦_ξ`, and
  `𝓦_λ = ⨆ ξ < λ, 𝓦_ξ` at limit ordinals.
- `distalTower Γ ⊥ μ 1 = kroneckerFactor Γ μ`. A compact extension is distal, and a composite of
  distal extensions is distal.
- **Monotonicity.** For factor σ-algebras `𝓨 ≤ 𝓨'`,
  `distalTower Γ 𝓨 μ ξ ≤ distalTower Γ 𝓨' μ ξ mod μ` for all `ξ`; and for `𝓦 ≥ 𝓨`, the tower of
  `𝓨` in the factor of `𝓦` is contained in the tower of `𝓨` in `X`.

*Needs:* §§0.1, 0.2, 2.1, 2.4; Mathlib `Ordinal`, `Ordinal.limitRecOn`,
`TopologicalSpace.SeparableSpace`.

**Checks.**

- Anzai's skew product over a point has tower `⊥`, first coordinate, everything: it is distal of
  order `2`.
- A weakly mixing system has `𝓓(X | ⊥) = ⊥`, of order `0`.
- The supremum at limit ordinals is needed. On `ℕ → UnitAddCircle` with Haar measure let
  `(T x) 0 = x 0 + a` and `(T x) (n + 1) = x (n + 1) + x n`, with `a` irrational, and let `𝓕_n`
  be the σ-algebra of the coordinates `0, …, n - 1`. The system is ergodic, and
  `distalTower Γ ⊥ μ n = 𝓕_n mod μ` for every `n : ℕ`, so `distalTower Γ ⊥ μ ω` is the full
  σ-algebra and the system is distal of order `ω`. Indeed `𝓕_(n+1)` is a circle extension of
  `𝓕_n` with cocycle `x ↦ x (n - 1)` (the constant `a` for `n = 0`), hence compact over it.
  Conversely, `T` carries the character with frequencies `m` to a constant multiple of the
  character with frequencies `m'`, `m' j = m j + m (j + 1)`. If the last nonzero frequency of `m`
  sits at an index `J > n`, the frequency at `J - 1` grows linearly along the orbit, so the
  summands `L²(𝓕_n) ⊗ e` indexed by the frequencies at the indices `≥ n` of such characters `e`
  fall into infinite orbits of `T`. For the bounded generators `f_1, …, f_r` of §2.1 of an
  invariant `𝓕_n`-module of finite rank and `P_q` the projection on the summand `q`, the numbers
  `∑ i, ‖P_q f_i‖ ^ 2` add up to `r` over all `q` and are constant along the orbits of `T`, so
  they vanish on infinite orbits and the module lies in `L²(𝓕_(n+1))`.

### 4.2 The structure theorem

Let `X` be an ergodic system and `𝓨` a factor σ-algebra, with `𝓓 = 𝓓(X | 𝓨)` (§4.1). Prove
(Furstenberg, *Ergodic behavior of diagonal measures and a theorem of Szemerédi on arithmetic
progressions*; Zimmer, *Ergodic actions with generalized discrete spectrum*, where "generalized
discrete spectrum over `Y`", Definition 8.4, is distality over `Y`, and the intermediate factors
item is Theorem 9.11 with Theorem 8.7 and Proposition 8.6; Jamneshan, *An uncountable
Furstenberg–Zimmer structure theory*, Theorem 1.1; Glasner, *Ergodic Theory via Joinings*,
Ch. 10, §3):

- **Structure theorem.** `𝓓` is distal over `𝓨`, and the extension of `𝓓` by `X` is relatively
  weakly mixing.
- **Maximality and uniqueness.** `𝓓` contains every factor σ-algebra `𝓦 ≥ 𝓨` that is distal over
  `𝓨`; and if `𝓦 ≥ 𝓨` is distal over `𝓨` with `X` relatively weakly mixing over `𝓦`, then
  `𝓦 = 𝓓 mod μ`. For a factor map `ρ : X → W` and a factor σ-algebra `𝓨_W` of `W` with
  `ρ⁻¹(𝓨_W) = 𝓨 mod μ`, the two items say together that `ρ⁻¹(W) = 𝓓 mod μ` if and only if `W`
  is distal over `𝓨_W` and `X` is relatively weakly mixing over `W`
  (`eqModNull_distalTower_iff`, with `𝓓` the value of the tower at a stable level).
- **Intermediate factors.** If `X` is distal over `𝓨` and `𝓨 ≤ 𝓦`, then `X` is distal over `𝓦`
  and `𝓦` is distal over `𝓨` (the last reference, Ch. 10, §4, for the second assertion).
- **Absolute case.** For `𝓨 = ⊥`: every ergodic system has a largest distal factor, over which
  it is relatively weakly mixing; it is weakly mixing exactly when that factor is trivial, and
  distal exactly when it is everything.

*Route.* The first item is the dichotomy of §2.4 applied to `𝓓`, since `𝒦(X | 𝓓) = 𝓓`.
Maximality is the monotonicity of §4.1; for uniqueness, the tower of `𝓦` in `X` is constant by
the dichotomy and contains the tower of `𝓨`.

*Needs:* §§2.4, 4.1; ClassicalErgodicTheory §1.5.

**Checks.**

- For `X = Y × W` with `Y` Anzai's skew product and `W` a Bernoulli shift, the largest distal
  factor is `Y`.
- For a nontrivial ergodic rotation the largest distal factor is everything and the tower has
  order `1`; for the one-point system the order is `0`.

## Downstream consumers

HostKraSeminormsAndCubeMeasures uses §0.1 for factor σ-algebras, §0.2 for inverse limits of
systems of finite order, §§1.1 to 1.3 to identify its factor `Z_1` with the Kronecker factor, and
§1.4 for the measure `μ^[2]` and the invariant sets of the cube systems.

## Scope and ownership

This roadmap owns:

- factor σ-algebras and their realization, inverse limits of sequences of systems (Layer 0);
- measurable cocycles, coboundaries and cohomology, the Polish group of measurable maps, skew
  products over compact groups and their homogeneous spaces, vertical rotations and free actions
  of compact groups by automorphisms (Layer 0);
- the measure-theoretic Kronecker factor, rotations of compact homogeneous spaces, Mackey's
  realization and the Halmos–von Neumann classification up to isomorphism, the invariant sets of
  a product (Layer 1);
- compact extensions, the Mackey group, the structure of compact extensions, the maximal compact
  extension and the dichotomy (Layer 2);
- extensions by compact abelian groups, the Moore–Schmidt theorem and the lemmas on coboundaries
  (Layer 3);
- the distal tower and the Furstenberg–Zimmer structure theorem (Layer 4).

The following belong elsewhere.

- Factor maps, isomorphism modulo null sets, joinings, the disintegration over a factor, the
  relatively independent product, and relatively ergodic and relatively weakly mixing extensions
  belong to ClassicalErgodicTheory §§0.1, 0.8 and 1.5. Discrete spectrum of one transformation
  and the Halmos–von Neumann theorem in its spectral form, as a unitary equivalence, belong to
  its §2.3; the splitting of a unitary representation into its finite-dimensional and weakly
  mixing parts to its §2.4. This roadmap restates none of them.
- The Kronecker factors of smooth actions of `ℝ^k × ℤ^ℓ`, which are transitive toral factor maps,
  belong to ClassicalErgodicTheory §0.11.
- The ergodic decomposition of a countable group action belongs to
  GeometryOfNumbersAndQuadraticArithmetic §4.2.
- The cube measures, the Host–Kra seminorms and the factors `Z_k` belong to
  HostKraSeminormsAndCubeMeasures.
- Cocycles of actions of locally compact groups that are not discrete, cocycles with values in
  groups that are not Polish, the Mackey range of a cocycle with values in a noncompact group,
  and orbit equivalence are not part of this roadmap.
- Furstenberg's formulation of compactness of an extension by conditionally almost periodic
  functions, and the multiple recurrence theorem that the structure theorem was first used to
  prove, are not part of this roadmap.
- Extensions of systems that are not ergodic are covered as far as the stated hypotheses allow:
  Layer 0, §§1.1, 1.2, 3.2 and the first item of §3.3 do not assume ergodicity, and the structure
  theorems of Layers 2 to 4 assume the extending system ergodic.

## Exact supplier contracts

### From Mathlib

- `Mathlib/MeasureTheory/Group/Action.lean`: `MeasureTheory.SMulInvariantMeasure`.
  `Mathlib/Dynamics/Ergodic/Action/Basic.lean`: `ErgodicSMul`.
  `Mathlib/MeasureTheory/Group/Arithmetic.lean`: `MeasurableConstSMul`, `MeasurableSMul₂`.
- `Mathlib/MeasureTheory/Constructions/Polish/Basic.lean`: `StandardBorelSpace`,
  `MeasurableSet.image_of_continuousOn_injOn`. `Mathlib/Topology/MetricSpace/Polish.lean`:
  `PolishSpace`.
- `Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean`: `MeasureTheory.condExp`.
  `Mathlib/Probability/Martingale/Convergence.lean`: `MeasureTheory.tendsto_eLpNorm_condExp`.
- `Mathlib/MeasureTheory/Function/AEEqFun.lean`: `MeasureTheory.AEEqFun`.
  `Mathlib/MeasureTheory/Function/ConvergenceInMeasure.lean`: `MeasureTheory.TendstoInMeasure`.
  Mathlib has no topology on `X →ₘ[μ] K`; §0.3 supplies it.
- `Mathlib/MeasureTheory/Constructions/Projective.lean`: `MeasureTheory.IsProjectiveLimit`.
- `Mathlib/Topology/Algebra/PontryaginDual.lean`: `PontryaginDual`.
  `Mathlib/Analysis/Complex/Circle.lean`: `Circle`.
- `Mathlib/MeasureTheory/Measure/Haar/Basic.lean`: `MeasureTheory.Measure.haarMeasure`,
  `MeasureTheory.Measure.IsHaarMeasure`.
- `Mathlib/SetTheory/Ordinal/Arithmetic.lean`: `Ordinal.limitRecOn`.
- `Mathlib/Algebra/Category/Grp/Injective.lean`: `AddCommGrpCat.injective_of_divisible`.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/Dynamics/Ergodic/Action/Factor.lean`: `TauCeti.IsFactorMapSMul`, with
  `IsFactorMapSMul.of_map_smul`, composition and descent of ergodicity.
- `TauCeti/Dynamics/Ergodic/Action/AEInvariants.lean`: `TauCeti.aeSMulInvariants`.
- `TauCeti/Dynamics/Ergodic/Action/IsomorphicModNull.lean`: `TauCeti.IsIsomorphismModNullSMul`
  and `TauCeti.IsIsomorphicModNullSMul`, isomorphism modulo null sets of two actions through
  almost everywhere inverse factor maps.
- `TauCeti/Dynamics/Ergodic/Action/Factor/Disintegration.lean`: `TauCeti.factorDisintegration`,
  its concentration on fibres and its equivariance.
- `TauCeti/Dynamics/Ergodic/Action/Factor/RelativeProduct.lean`:
  `TauCeti.relativeIndependentJoining`, `TauCeti.relativeSelfJoining`.
- `TauCeti/Dynamics/Ergodic/Action/ComponentKernel.lean`: `TauCeti.actionComponentKernel`.
- `TauCeti/Dynamics/Ergodic/Eigenfunction.lean`: `Ergodic.koopmanEigenvalues`, and the constant
  modulus and simplicity of eigenfunctions of an ergodic map.
- `TauCeti/Dynamics/Cocycle/Basic.lean`: `TauCeti.cocycle`, `TauCeti.cocycle_add`.
- `TauCeti/MeasureTheory/MeasurableSpace/Selection.lean`: `TauCeti.exists_measurable_forall_mem`,
  `IsOpenQuotientMap.exists_measurable_rightInverse`.
- `TauCeti/MeasureTheory/Measure/ProjectiveLimit/Nat.lean`:
  `TauCeti.Measure.exists_isProjectiveLimit_nat`.

### From TauCetiRoadmap.ClassicalErgodicTheory

- §0.1: `IsFactorMapSMul`, isomorphism modulo null sets, the invariant conull realization of
  almost everywhere intertwiners of countable actions, the identification of an invertible map
  with its `ℤ`-action.
- §0.2: the Koopman representation of a group action on `L²`.
- §0.8: joinings, `factorDisintegration`, `relativeIndependentJoining`, `relativeSelfJoining` and
  the conditional-integral identity.
- §1.5: relatively ergodic and relatively weakly mixing extensions of countable group actions.
- §2.3: `HasDiscreteSpectrum`, the eigenvalue group of an ergodic map and the spectral form of the
  Halmos–von Neumann theorem.
- §2.4: weak mixing of a unitary representation, the decomposition into the closed span of the
  finite-dimensional invariant subspaces and its weakly mixing complement, and the splitting of
  finite-dimensional unitary representations of commutative groups into characters.

### From TauCetiRoadmap.GeometryOfNumbersAndQuadraticArithmetic

- §4.2: `ActionErgodicKernel` and `exists_actionErgodicKernel`, the ergodic decomposition of a
  measure-preserving action of a countable group on a standard Borel probability space.

### From TauCetiRoadmap.LocallyCompactAbelianGroups

- §1.1: the dual group and its topology. §1.2: annihilators, and the criterion that a subgroup of
  a compact abelian group is dense when its annihilator is trivial. §1.5: the dual of a compact
  group is discrete and conversely.

### From TauCetiRoadmap.VonNeumannAlgebras

- §11.12: the evaluation map `K → PontryaginDual (PontryaginDual K)` is an isomorphism of
  topological groups.

### From TauCetiRoadmap.RepresentationTheory/CompactGroups

- §0.1: the Haar probability measure of a compact group. §5.2: density of the representative
  functions in `C(K)` and in `L²(K)`.

## References

- H. Furstenberg, *Ergodic behavior of diagonal measures and a theorem of Szemerédi on arithmetic
  progressions*, J. Analyse Math. 31 (1977), 204–256.
- H. Furstenberg, *Recurrence in Ergodic Theory and Combinatorial Number Theory*, Princeton
  University Press, 1981: Ch. 6.
- E. Glasner, *Ergodic Theory via Joinings*, Mathematical Surveys and Monographs 101, American
  Mathematical Society, 2003: Ch. 9, §§2–5; Ch. 10, §§3–4.
- P. R. Halmos and J. von Neumann, *Operator methods in classical mechanics II*, Ann. of Math. 43
  (1942), 332–350.
- B. Host and B. Kra, *Nonconventional ergodic averages and nilmanifolds*, Ann. of Math. 161
  (2005), 397–488: §3.2; Appendix A.1; Appendix C, Lemmas C.1, C.2, C.5, C.6, C.8, C.9 and
  Corollary C.4.
- B. Host and B. Kra, *Nilpotent Structures in Ergodic Theory*, Mathematical Surveys and
  Monographs 236, American Mathematical Society, 2018: Ch. 3, §§5–6; Ch. 4, §§1–3; Ch. 5, §§1–3.
- A. Jamneshan, *An uncountable Furstenberg–Zimmer structure theory*, Ergodic Theory Dynam.
  Systems 43 (2023), 2404–2436; cited in the numbering of arXiv:2103.17167v4: Theorems 1.1, 1.2,
  5.3 and Remarks 4.2, 5.5, 5.6.
- A. Jamneshan and T. Tao, *An uncountable Moore–Schmidt theorem*, arXiv:1911.12033v4:
  Theorems 1.1, 1.6; §§4, 6.
- A. Jamneshan and T. Tao, *An uncountable Mackey–Zimmer theorem*, Studia Math. 266 (2022),
  241–289; cited in the numbering of arXiv:2010.00574v4: Theorems 1.6, 1.7; §§10–11.
- G. W. Mackey, *Ergodic transformation groups with a pure point spectrum*, Illinois J. Math. 8
  (1964), 593–600.
- C. C. Moore and K. Schmidt, *Coboundaries and homomorphisms for nonsingular actions and a
  problem of H. Helson*, Proc. London Math. Soc. 40 (1980), 443–475: Theorem 4.3.
- R. J. Zimmer, *Extensions of ergodic group actions*, Illinois J. Math. 20 (1976), 373–409:
  §3 (Lemmas 3.3, 3.6, Theorems 3.5, 3.9, Corollary 3.8) and Theorem 4.3.
- R. J. Zimmer, *Ergodic actions with generalized discrete spectrum*, Illinois J. Math. 20
  (1976), 555–588: Theorem 7.3, Definition 7.9, Corollary 7.10, Definition 8.4, Proposition
  8.6, Theorems 8.7 and 9.11.
