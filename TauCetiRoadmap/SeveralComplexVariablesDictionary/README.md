# Roadmap: several complex variables, a dictionary

**Summary.** Research papers in several complex variables state their main theorems in a shared
vocabulary drawn from four corners of the subject: microdifferential operators and the modules over
them on a complex contact manifold, the flexibility notions of Oka theory, the geometry of bounded
domains in `ℂⁿ`, and the topology of isolated hypersurface singularities. This roadmap is a
dictionary of that vocabulary. It states each definition in the generality the papers use, with the
few elementary facts that show the formal definition is the intended one and Checks that separate it
from its plausible wrong variants, and it states as targets the existence and independence theorems
a definition needs before it makes sense. It proves no research theorem of the papers.

The standing objects are complex manifolds (and, where the papers ask for them, reduced complex
spaces), holomorphic maps between them, and germs of holomorphic functions at a point of `ℂⁿ⁺¹`. The
headline theorems are these.
- **Kashiwara's theorem.** On every complex contact manifold there is a microdifferential algebroid,
  locally equivalent, through contact embeddings into projectivized cotangent bundles, to the
  half-twisted formal microdifferential operators, and any two are equivalent. On `P*X` the formal
  microdifferential operators form a sheaf of filtered algebras whose principal symbols multiply, and
  an operator is invertible exactly where its principal symbol does not vanish.
- **The Kobayashi pseudodistance.** On a complex manifold it is the largest extended pseudodistance
  that every holomorphic disc contracts for the Poincaré distance; every holomorphic map contracts
  it; and on the polydisc `Δⁿ` it is the largest of the Poincaré distances of the coordinates.
- **Shilov's theorem.** If `K` is a nonempty compact Hausdorff space and `A` a subalgebra of
  `C(K, ℂ)` separating the points of `K`, the intersection of all closed boundaries of `A` is a closed
  boundary. For a bounded domain `D ⊆ ℂⁿ` with `n ≥ 1`, this Shilov boundary of the algebra of
  functions continuous on `D̄` and holomorphic on `D` lies in `∂D`.
- **Milnor's theorems and the geometric genus.** In a small closed ball a complex analytic set germ is
  homeomorphic to the cone over its link. For a holomorphic germ `f` at a point of a complex manifold
  of dimension `n + 1`, the Milnor fibre has the homotopy type of a finite CW complex and a
  diffeomorphism type independent of the choices. For a holomorphic germ `f` at `0` of `ℂⁿ⁺¹` with
  `f(0) = 0`, the map `f/|f|` from a small sphere about `0` minus the zero set of `f` to the circle is
  a smooth locally trivial fibration, the Milnor fibration. For a normal surface singularity, the
  geometric genus is finite and does not depend on the resolution.

The roadmap builds on ComplexManifolds, whose holomorphic cotangent and canonical bundles carry the
microlocal layer; on WrappedFukayaCategoriesDictionary, whose complex contact manifolds and complex
symplectizations it uses for `P*X`; on ComplexComparisonPartII, whose complex spaces, coherent
modules, holomorphic vector fields and submersions, direct image theorem and resolution of analytic
germs carry the flexibility layer and the geometric genus; on Tau Ceti's Poincaré distance of the
disc, which normalizes the Kobayashi pseudodistance; and on DonaldsonThomasTheoryDictionary, which
defines the Milnor fibre that the singularity layer uses.

## How to read the build

Layer 1 below builds holomorphic differential operators, `P*X`, formal and convergent
microdifferential operators, algebroids, Kashiwara's microdifferential algebroid, holonomic, regular
and simple microdifferential modules, de Rham microlocalization along a Legendrian and the WKB
operators. Layer 2 builds complete holomorphic vector fields and the density property, sprays,
elliptic and Oka manifolds, the Oka property of a submersion and non-autonomous basins. Layer 3 builds
the Kobayashi pseudodistance, bounded symmetric domains with irreducibility and tube type, the Shilov
boundary, the complex tangent space of a real hypersurface and Kohn's finite type. Layer 4 builds
isolated hypersurface singularities, links, Milnor fibres and fibrations, embedded topological type
and the geometric genus. The four layers are independent of one another except that the link of §4.2
uses the complex tangent space of §3.6.

## Conventions

1. **Complex manifolds.** A complex manifold of dimension `n` is a Mathlib manifold modelled on
   `𝓘(ℂ, E)` with `E` a complex normed space of `finrank ℂ E = n`, smooth for that model; holomorphic
   maps are `MDifferentiable` maps for complex models (equivalently `ContMDiff` of every order). A
   statement that needs the manifold Hausdorff, second countable or connected says so; none of
   these is imposed by the carrier. The structure sheaf `𝒪_X` is Tau Ceti's
   `TauCeti.holomorphicStructureSheaf`.
2. **Complex spaces.** A complex space is an object of Tau Ceti's `TauCeti.ComplexAnalyticSpace`
   (ComplexComparisonPartII §C-1.1): a locally ringed space over `ℂ` locally isomorphic to the zero
   locus of finitely many holomorphic functions on an open subset of some `ℂᴺ` with the quotient
   structure sheaf. It is reduced when its stalks are reduced rings. A complex manifold is a complex
   space by `TauCeti.ComplexAnalyticSpace.ofManifold`. A holomorphic map of complex spaces is a
   morphism of locally ringed spaces over `ℂ`.
3. **Cotangent bundles.** `T*X` is the holomorphic cotangent bundle of ComplexManifolds §7.5, with
   base coordinates `x = (x₁, …, x_n)` and fibre coordinates `ξ = (ξ₁, …, ξ_n)`; `0_X` is the zero
   section and `Ṫ*X = T*X ∖ 0_X`. The Liouville form is `λ = Σ ξᵢ dxᵢ`, the symplectic form is
   `ω = dλ = Σ dξᵢ ∧ dxᵢ`, and the Poisson bracket of functions is
   `{f, g} = Σ (∂f/∂ξᵢ ∂g/∂xᵢ − ∂f/∂xᵢ ∂g/∂ξᵢ)`. *Witness:* on `T*ℂ`, `{ξ, x} = 1`, matching the
   commutator `[∂_x, x] = 1` of §1.3 under the symbol `∂_x ↦ ξ`. `ℂ^×` acts on `T*X` by fibre
   scaling; `𝒪_{T*X}(m)` is the sheaf of holomorphic functions on conic open subsets of `Ṫ*X`
   homogeneous of degree `m ∈ ℤ`, `f(x, cξ) = cᵐ f(x, ξ)`. The antipodal map is `a(x, ξ) = (x, −ξ)`.
   The real structure `Re λ` of WrappedFukayaCategoriesDictionary §10.3 relates this form to the
   real cotangent conventions of CotangentLagrangian §1.2; nothing below depends on that comparison.
4. **Projectivization.** `P*X` is the bundle of lines of covectors (`Ṫ*X/ℂ^×`), with projections
   `γ : Ṫ*X → P*X` and `π : P*X → X` (and `π` also for `T*X → X`). SchemeAndStackFoundations §5.4
   writes `ℙ(E) = Proj Sym(E^∨)`, the bundle of lines of `E`; with `E = Ω¹_X` this is `P*X` in the
   algebraic case. `𝒪_{P*X}(m)` is the sheaf whose sections over `V` are the sections of
   `𝒪_{T*X}(m)` over `γ⁻¹(V)`.
5. **Total symbols.** Differential and microdifferential operators are written with their
   coefficients on the left. The total symbol of `Σ a_α(x) ∂_x^α` is `Σ a_α(x) ξ^α`, and the product
   of operators with total symbols `p` and `q` has total symbol `Σ_α (1/α!) ∂_ξ^α p ∂_x^α q`.
   *Witness:* `∂_x ∘ x` has total symbol `xξ + 1`, the operator `x ∂_x + 1`.
6. **Lie brackets.** Brackets of vector fields are Mathlib's `VectorField.mlieBracket`, so that
   `[V, W] f = V(W f) − W(V f)`. *Witness:* on `ℂ`, `[∂_z, z ∂_z] = ∂_z`.
7. **The Poincaré distance.** The Poincaré distance of the unit disc `Δ` is Tau Ceti's
   `TauCeti.hyperbolicDist`, `ρ(z, w) = artanh(|z − w|/|1 − w̄ z|)`, the distance of the metric
   `|dz|/(1 − |z|²)`. *Witness:* `ρ(0, 1/2) = artanh(1/2) = (log 3)/2`. It is half the distance of
   the curvature `−1` metric; Completed/ConformalMapping §2.1 compares it with Mathlib's upper
   half-plane distance, which is twice it. Kobayashi pseudodistances (§3.1) inherit this
   normalization.
8. **Balls and spheres.** In `ℂᴺ`, `⟨z, w⟩ = Σ zⱼ w̄ⱼ`, `B_ε(x)` and `B̄_ε(x)` are the open and closed
   Euclidean balls and `S_ε(x)` the sphere; `B_ε = B_ε(0)`.
9. **Orientations.** A complex manifold carries the canonical orientation of ComplexManifolds
   Milestone 2, and the boundary of a manifold with boundary is oriented by the outward normal first.
10. **Extended values.** Kobayashi pseudodistances take values in `[0, ∞]`; the value `∞` occurs
    exactly between points that no chain of holomorphic discs joins. Kohn types take values in
    `ℕ ∪ {∞}`.
11. **Coherence.** For a sheaf of rings `𝒜` on a topological space, not necessarily commutative, an
    `𝒜`-module is locally finitely generated when it is locally a quotient of a free module of
    finite rank, and locally finitely presented when it is locally the cokernel of a map between two
    such (Mathlib's `SheafOfModules.IsFiniteType` and `SheafOfModules.IsFinitePresentation`). It is
    **coherent** when it is locally finitely generated and every locally defined morphism to it from
    a locally finitely presented module has a locally finitely generated kernel (this second
    condition, pseudo-coherence, is equivalent to: every locally defined, locally finitely generated
    submodule is locally finitely presented); `𝒜` is a coherent ring
    when it is coherent over itself, and **Noetherian** when it is coherent, its stalks are left
    Noetherian and, on every open set, every increasing filtered family of coherent left ideals is
    locally stationary (KS12 §1.1, pp. 12–13); for a module over a ring, with no topology, these are
    Tau Ceti's `Module.IsCoherent` and `TauCeti.IsCoherentRing`. A locally finitely generated
    submodule of a coherent module is coherent, and over a coherent ring the coherent modules are
    exactly the locally finitely presented ones. The sheaves `D_X` (KS12 §6.1, p. 133), `Ê_X(0)` and
    `Ê_X` (KS12 Remark 1.6.9 and the paragraph after it, pp. 47–48, which bring them under Theorem
    1.2.5 and Lemma 1.4.10) and `E_X` (KV14 §2, after Sato–Kawai–Kashiwara) are Noetherian sheaves
    of rings, and so is `E_X(0)` (§1.4). So a locally finitely generated `Ê_X(0)`-submodule `M₀` of
    a coherent `Ê_X`-module is coherent: near a point of `P*X`, `Ê_X = ⋃_b s^{−b} Ê_X(0)` for an
    operator `s` of order `−1` with nowhere vanishing principal symbol, and the relations over
    `Ê_X(0)` of finitely many generators of `M₀` form the increasing union over `b` of the coherent
    modules of the `v` with `s^b v` in the `Ê_X(0)`-span of finitely many relations of order at most
    `0` that generate the relations over `Ê_X`; that union is locally stationary. The same holds for
    `E_X(0)` and `E_X`. For modules over the structure sheaf of a complex space these notions are
    ComplexComparisonPartII §C0.1.

## Layer 1: Microdifferential operators and microlocal modules

Throughout this layer `X` is a complex manifold of dimension `n`. The layer builds the sheaves of
operators on `P*X`, glues them over a general complex contact manifold, and defines the classes of
modules the papers use.

### 1.1 Holomorphic differential operators and their half-twists

Define the sheaf `D_X` of holomorphic differential operators as the subsheaf of the sheaf of
`ℂ`-linear endomorphisms of `𝒪_X` whose sections have finite order, where the operators of order at
most `m` are defined inductively: `D_X(−1) = 0`, and `P ∈ D_X(m)` when the commutator `[P, f]` lies in
`D_X(m − 1)` for every local holomorphic function `f` (GS26 §3.1 and §3.3; KS12 Example 2.1.2). For a
holomorphic line bundle `L`, define the `L`-twisted operators `D_X^L = L ⊗ D_X ⊗ L⁻¹`, the
differential operators acting on sections of `L` (KS12 Example 2.1.2). For the half-twist, glue the
sheaves `L_U^{1/2} ⊗ D_U ⊗ L_U^{−1/2}` built from square roots of `L` over simply connected open
sets `U` (coordinate balls): two square roots of `L` over such a `U` are isomorphic, compatibly with
their squares, by an isomorphism unique up to sign, and conjugation by `±1` is the identity, so the
local sheaves glue to a sheaf of rings `D_X^{L^{1/2}}` on `X` that exists
whether or not `L` has a global square root (GS26 §3.3, Remark 3.7). Write `D_X^{√v}` for
`D_X^{K_X^{1/2}}`, with `K_X` the canonical bundle of ComplexManifolds §7.5.

- In a chart, `D_X(m)` consists of the operators `Σ_{|α| ≤ m} a_α(x) ∂_x^α` with holomorphic
  coefficients, and `[∂_{xᵢ}, xⱼ] = δᵢⱼ`.
- `D_X(m) · D_X(m′) ⊆ D_X(m + m′)`. The principal symbol `σ_m : D_X(m) → π_*𝒪_{T*X}(m)`,
  `σ_m(Σ a_α ∂^α) = Σ_{|α| = m} a_α ξ^α`, is multiplicative, has kernel `D_X(m − 1)`, and
  `σ_{m+m′−1}([P, Q]) = {σ_m(P), σ_{m′}(Q)}` for `P ∈ D_X(m)` and `Q ∈ D_X(m′)`.
- The formal adjoint is the anti-isomorphism `P ↦ P*` from `D_X` to `K_X ⊗ D_X ⊗ K_X⁻¹` with
  `f* = f` for functions and `(PQ)* = Q*P*`, determined in a chart with `K_X` trivialized by
  `dx₁ ∧ ⋯ ∧ dx_n` by `(∂_{xᵢ})* = −∂_{xᵢ}`. On `D_X^{√v}` it is an anti-involution, and a vector
  field `v`, acting by Lie derivative, satisfies `v* = −v` (GS26 §3.3).
- For a smooth complex algebraic variety `Y`, the sheaf `D_{Y^an}` is
  `𝒪_{Y^an} ⊗_{𝒪_Y} D_Y` for the algebraic `D_Y` of ComplexComparisonPartII §C5.1, the operators
  that SpringerResolutionAndCharacteristicCycles §8.1 uses, compatibly with the order filtrations,
  under the analytification of ComplexComparisonPartII §C-1.3; on sections this is the analytic
  comparison of operators of ComplexComparisonPartII §C5.1.

**Checks.**
- On `X = ℂ` with `K_X` trivialized by `dx`, `(x ∂_x)* = (∂_x)* x* = −∂_x x = −x ∂_x − 1`, and
  applying `*` again returns `x ∂_x`. A model of the adjoint that negates the derivatives term by term
  and keeps the coefficients in place would give `−x ∂_x`, which is not an anti-homomorphism: it fails
  `(∂_x x)* = x*(∂_x)*`.
- On `X = ℂ`, `[∂_x, x²] = 2x` has order `0 = 1 + 0 − 1`, and `σ_0([∂_x, x²]) = 2x = {ξ, x²}`.
- Translation `f(x) ↦ f(x + 1)` on entire functions is `ℂ`-linear but is not a differential
  operator: `[T, x] = T` for the translation `T`, so the iterated commutators with `x` never vanish.
- On `𝔸¹`, `D_{𝔸¹} = ℂ[x]⟨∂_x⟩`, and its analytification is the sheaf of operators
  `Σ a_k(x) ∂_x^k` with entire, or locally holomorphic, coefficients.

*Needs:* ComplexManifolds §§7.3 and 7.5 (line bundles, the canonical bundle); ComplexKahlerGeometry
§4.1 (sheaves of holomorphic sections); Tau Ceti `TauCeti.holomorphicStructureSheaf`;
ComplexComparisonPartII §§C-1.3 and C5.1 and SpringerResolutionAndCharacteristicCycles §8.1 (for the
comparison with algebraic operators only).

### 1.2 The projectivized cotangent bundle

For `n ≥ 1`, `P*X = Ṫ*X/ℂ^×` is a holomorphic `ℙ^{n−1}`-bundle over `X` and a complex manifold of
dimension `2n − 1`; for `n = 0` it is empty. The Liouville form `λ` on `Ṫ*X` is homogeneous of degree
one (`m_c^*λ = cλ` for the scaling `m_c`) and vanishes on the Euler field `Σ ξᵢ ∂_{ξᵢ}`, so it descends
to a holomorphic one-form `θ` on `P*X` with values in `𝒪_{P*X}(1)`. Prove that `θ ∧ (dθ)^{n−1}` is
nowhere zero, computed in any local trivialization of `𝒪_{P*X}(1)`, so that `ker θ` is a holomorphic
contact structure and `P*X` is a complex contact manifold in the sense of
WrappedFukayaCategoriesDictionary §10.3 (GS26 §1.1, §3.1; DS07 Definition 5.1). Prove that the
complex symplectization of `P*X` is `Ṫ*X`, with `γ` as its projection and `λ` as its canonical
one-form. The one-jet space `J¹X = T*X × ℂ`, with coordinate `t` on `ℂ` and contact form `dt − λ`,
embeds as the open subset `{τ ≠ 0}` of `P*(X × ℂ)`, where `τ` is the fibre coordinate dual to `t`, by
sending `(x, p, t)` to the line of the covector `dt − p` at `(x, t)`; prove that this is a contact
embedding (GS26 Example 1.3, whose embedding of symplectizations is
`(x, p, t, τ) ↦ (x, t, pτ, −τ)`).

A **Legendrian submanifold** of a complex contact manifold of dimension `2n − 1` is a complex
submanifold of dimension `n − 1` tangent to the contact structure; a **Legendrian subvariety** is a
closed analytic subset of pure dimension `n − 1` whose regular locus is Legendrian (the empty set
counts as one). For `Λ ⊂ P*X`, the **homogeneous lift** `Λ̃ = γ⁻¹(Λ) ⊂ Ṫ*X` is its conic
Lagrangian.

- `Λ ↦ γ⁻¹(Λ)` is a bijection between Legendrian subvarieties of `P*X` and closed conic analytic
  subsets of `Ṫ*X` of pure dimension `n` on whose regular locus `ω` vanishes (GS26 §§1.1, 3.1).
- For a closed complex submanifold `Z ⊂ X` of positive codimension, the projectivized conormal
  bundle `P*_Z X`, the lines of covectors vanishing on `TZ`, is a Legendrian submanifold with
  homogeneous lift `Ṫ*_Z X` (GS26 §1.1).
- A holomorphic map `X → X′` that is a biholomorphism onto an open subset induces a contact
  embedding `P*X → P*X′`.

**Checks.**
- For `X = ℂ²` with covectors `ξ dx + η dy`, the chart `η = 1`, `ξ = −p` of `P*X` has coordinates
  `(x, y, p)` and contact form `dy − p dx`.
- The contact condition `θ ∧ (dθ)^{n−1} ≠ 0` holds in such charts: for `n = 2`,
  `(dy − p dx) ∧ (dx ∧ dp) = dy ∧ dx ∧ dp ≠ 0`.
- For a smooth complex variety `X`, the analytification of SchemeAndStackFoundations §5.4's
  projective bundle of lines in `T*X` (that is, `Proj Sym T_X`) is `P*X`.
- For `X = ℂ`, `P*ℂ ≅ ℂ` (a `ℙ⁰`-bundle) has dimension `1 = 2n − 1`, and the contact condition is
  `θ ≠ 0`, the case `n − 1 = 0`; this agrees with the `P*X` Check of
  WrappedFukayaCategoriesDictionary §10.3.
- For `X = ℂⁿ` and `Z = {0}`, `P*_0 X ≅ ℙ^{n−1}` has dimension `n − 1` and `θ` vanishes on it, since
  `dx` vanishes on the fibre over `0`.

*Needs:* ComplexManifolds §7.5 (holomorphic cotangent bundle); WrappedFukayaCategoriesDictionary
§10.3 (complex contact manifolds and complex symplectizations); ComplexKahlerGeometry §1.2
(holomorphic submanifolds); SchemeAndStackFoundations §5.4 and ComplexComparisonPartII §C-1.3 (for
the third Check only).

### 1.3 Formal microdifferential operators

On a conic open subset `V` of `Ṫ*X` over a coordinate chart, a **formal microdifferential operator of
order at most `m`** is a formal sum `P = Σ_{j ≤ m} p_j(x, ξ)` of holomorphic functions `p_j` on `V`
homogeneous of degree `j` in `ξ`, with arbitrarily many terms of negative degree and no growth
condition; `Ê_X(m)` is the sheaf of these and `Ê_X = ⋃_m Ê_X(m)` (GS26 §3.1; PS04 §5, (5.1)). The
product is the Leibniz product `P ∘ Q = Σ_α (1/α!) ∂_ξ^α P ∂_x^α Q`, whose homogeneous component of
each degree is a finite sum. Prove that this makes `Ê_X` a sheaf of `ℂ`-algebras filtered by the
`Ê_X(m)`; that a holomorphic change of coordinates induces an isomorphism of these chartwise algebras
compatible with orders, principal symbols and the embedding of differential operators, satisfying
the cocycle condition, so that the chartwise sheaves glue to a sheaf on `Ṫ*X`; and that this sheaf is
constant along the `ℂ^×`-orbits, so that it is also a sheaf on `P*X` (PS04 §5; GS26 §3.1). The
principal symbol `σ_m : Ê_X(m) → 𝒪_{T*X}(m)` takes `P` to `p_m`.

- `gr Ê_X ≅ ⊕_{m ∈ ℤ} 𝒪_{T*X}(m)` through the principal symbols, which multiply:
  `σ_{m+m′}(P ∘ Q) = σ_m(P) σ_{m′}(Q)`.
- `σ_{m+m′−1}([P, Q]) = {σ_m(P), σ_{m′}(Q)}` for `P ∈ Ê_X(m)` and `Q ∈ Ê_X(m′)`.
- Sending an operator to its total symbol embeds `π⁻¹D_X` in `Ê_X` as a filtered subsheaf of rings,
  with `D_X(m) = π⁻¹D_X ∩ Ê_X(m)` (GS26 §3.1).
- A section of `Ê_X` over `V` is invertible exactly when its principal symbol vanishes nowhere on `V`
  (PS04 §5).
- `Ê_X(0)` is a subsheaf of rings, the operators of order at most `0`.

**Checks.**
- On `X = ℂ`, `∂_x` has the inverse `∂_x⁻¹` with total symbol `ξ⁻¹`: `ξ ∘ ξ⁻¹ = 1`, since every higher
  Leibniz term differentiates in `x` a symbol that does not depend on `x`.
- `[∂_x, x] = 1` in `Ê_ℂ` by the Leibniz rule, recovering the Weyl relation of `D_ℂ`.
- Principal symbols multiply, `σ_{m+m′}(P ∘ Q) = σ_m(P) σ_{m′}(Q)`, and `σ_{m+m′−1}([P, Q])` is the
  Poisson bracket of the principal symbols; for `P = ∂_x` and `Q = x`, `σ_0([P, Q]) = 1 = {ξ, x}`.
- On `Ṫ*ℂ`, `x` is invertible over `{x ≠ 0}` and not over any neighbourhood of a point with `x = 0`,
  since `σ_0(x) = x`; so `Ê_ℂ/Ê_ℂ x` is supported on `{x = 0}`.

*Needs:* §1.1; §1.2.

### 1.4 Microdifferential operators

The sheaf `E_X ⊆ Ê_X` of **microdifferential operators** consists of the formal operators
`Σ_{j ≤ m} p_j` that satisfy the growth condition of Sato–Kawai–Kashiwara: for every compact subset
`K` of the domain there is `C_K > 0` with `sup_K |p_{−j}| ≤ C_K^{j+1} j!` for all `j ≥ 0` (PS04 §5,
(5.3), which writes the same condition as `sup_K |p_j| ≤ C_K^{−j} (−j)!` for `j < 0`; the two define
the same sheaf after enlarging the constant). Prove that `E_X` is a filtered subsheaf of rings of
`Ê_X`, closed under the Leibniz product and under inverses of operators with nowhere vanishing
principal symbol, containing `π⁻¹D_X`; that `E_X(m) = E_X ∩ Ê_X(m)` has the same graded pieces as
`Ê_X(m)`; and that `Ê_X(m)` is the completion `lim_k E_X(m)/E_X(m − k)` (PS04 §5; GS26 Remark 3.1).
Prove also that the subring `E_X(0) = E_X ∩ Ê_X(0)` is a Noetherian sheaf of rings in the sense of
Conventions 11. Route: the classical proof that the structure sheaf of a complex manifold is a
coherent and Noetherian sheaf of rings by the Weierstrass preparation and division theorems, with the
preparation and division theorems for microdifferential operators (SKK73 Chapter II, the locator KV14
§4 gives for them, after Lemma 4.3) in place of the classical ones, and the exact symbol sequence
`0 → E_X(−1) → E_X(0) → 𝒪_{P*X}(0) → 0` relating an operator to its principal symbol. The criterion
of KS12 Remark 1.6.9, which gives the property for `Ê_X(0)`, does not apply: it needs a ring complete
for its filtration, and the partial sums of the second Check below converge in `Ê_X(0)` to an
operator outside `E_X(0)`; KV14 §2 records the property for `E_X` and `Ê_X`, after SKK73. Define the
**microlocalization** of a coherent `D_X`-module `M` as `E_X ⊗_{π⁻¹D_X} π⁻¹M`, and its formal
version with `Ê_X`.

**Checks.**
- Differential operators, which have finitely many terms, and `∂_x⁻¹` on `ℂ` lie in `E_X`.
- `Σ_j (j!)² ξ^{−j}` lies in `Ê_ℂ` but not in `E_ℂ`: on a compact set where `|ξ| ≤ R`,
  `sup |p_{−j}| ≥ (j!)² R^{−j}`, and `(j!)² R^{−j} ≤ C^{j+1} j!` fails for large `j` because `j!`
  outgrows every geometric sequence.
- The operators of order at most `0` form a subring `E_X(0) = E_X ∩ Ê_X(0)`.
- The operator with total symbol `Σ_{j ≥ 0} ξ^{−j}/j!` (each term homogeneous of degree `−j`) lies in
  `E_ℂ`: on a compact set where `|ξ| ≥ r > 0`, `sup |p_{−j}| ≤ r^{−j}/j! ≤ C^{j+1} j!` for
  `C = max(1, 1/r)`; so the growth condition is not "finitely many terms".

*Needs:* §1.3; Mathlib `SheafOfModules.IsFiniteType` and `SheafOfModules.IsFinitePresentation`
(coherent modules, Conventions 11).

### 1.5 Algebroids

For a commutative ring `K` and a topological space `Y`, a **`K`-algebroid** on `Y` is a stack of
`K`-linear categories on `Y` that is locally nonempty and in which any two objects over an open set
are locally isomorphic (KS12 §2.1). A sheaf `A` of `K`-algebras gives the algebroid `A⁺`, the stack
associated with `U ↦` the one-object category with endomorphism ring `A(U)`; conversely an algebroid
with a global object `σ` is equivalent to `End(σ)⁺` (KS12 §2.1). The stack property is Mathlib's
`CategoryTheory.Pseudofunctor.IsStack` for the pseudofunctor of categories on the site of open sets, with the
`K`-linear structure added to the categories and functors. The modules over an algebroid `𝒜` are the
`K`-linear functors of stacks from `𝒜` to the stack of sheaves of `K`-modules (KS12 (2.1.4)), and the
opposite algebroid is `𝒜^op(U) = 𝒜(U)^op`.

- **Gluing data.** For an open cover `{U_i}`, a gluing datum consists of sheaves of `K`-algebras
  `A_i` on `U_i`, algebra isomorphisms `f_ij : A_j → A_i` on `U_ij` and invertible sections `a_ijk` of
  `A_i` on `U_ijk` with `f_ij ∘ f_jk = Ad(a_ijk) ∘ f_ik` and `a_ijk a_ikl = f_ij(a_jkl) a_ijl`. On a
  paracompact `Y`, every gluing datum comes from an algebroid with objects `σ_i ∈ 𝒜(U_i)` and
  isomorphisms `σ_j ≅ σ_i`, unique up to an equivalence that is unique up to unique isomorphism
  (KS12 Proposition 2.1.3).
- Every algebroid arises from a gluing datum on some cover, by choosing local objects (KS12 (2.1.2)).
- For a sheaf of algebras `A`, the modules over `A⁺` are equivalent to the sheaves of `A`-modules
  (KS12 §2.1, after (2.1.4)), and `(A^op)⁺ ≃ (A⁺)^op`.

**Checks.**
- On a manifold `X` with a holomorphic line bundle `L`, the algebras `D_X` and `D_X^L` of §1.1 need not
  be isomorphic, but the algebroids `D_X⁺` and `(D_X^L)⁺` are equivalent (KS12 Example 2.1.2): the
  algebroid forgets which local generator was chosen.
- A gluing datum with all `a_ijk = 1` is a descent datum for sheaves of algebras and glues to a
  sheaf of algebras `A` with `𝒜 ≃ A⁺`.
- For `Y` a point, a `K`-algebroid is a `K`-linear category whose objects are all isomorphic, which
  is equivalent to the one-object category of any of its endomorphism rings.

*Needs:* Mathlib `CategoryTheory.Pseudofunctor.IsStack`.

### 1.6 Quantized contact transformations and the microdifferential algebroid

The **half-twisted** formal operators are `Ê_X^{√v} = π⁻¹K_X^{1/2} ⊗ Ê_X ⊗ π⁻¹K_X^{−1/2}` on `P*X`,
glued from local square roots as in §1.1, and similarly `E_X^{√v}`; the adjoint of §1.1 extends to an
anti-involution `*` of these sheaves on `P*X` (on `Ṫ*X` it is an anti-isomorphism with the pullback by
the antipodal map) (GS26 §3.3; PS04 §5, (5.4)). For open sets `V_X ⊆ P*X` and `V_Y ⊆ P*Y` and a
contactomorphism `ψ : V_X → V_Y`, a **quantized contact transformation** over `ψ` is an isomorphism
of sheaves of filtered `ℂ`-algebras `Ψ : Ê_Y|_{V_Y} → ψ_* Ê_X|_{V_X}` that induces on graded algebras
the pullback of homogeneous functions by the homogeneous symplectic lift of `ψ` to the
symplectizations; it is **`*`-preserving** when it is defined on the half-twisted sheaves and
intertwines `*` (GS26 Definitions 3.12–3.13; PS04 Definition 5.2).

On a complex contact manifold `Y` with symplectization `γ : Ỹ → Y`, a **microdifferential algebroid**
is a `ℂ`-algebroid `Ê_Y` on `Y` together with, for every open `U ⊆ Y` and contact embedding
`U → P*X` into a projectivized cotangent bundle, an equivalence `Ê_Y|_U ≃ (Ê_X^{√v}|_U)⁺`, such that
on the overlap of two such charts the composite equivalence is induced by a `*`-preserving quantized
contact transformation, with inner conjugations on triple overlaps (GS26 §3.6). The convergent
algebroid `E_Y` is defined in the same way from `E_X^{√v}`.

- **Local existence of quantized contact transformations.** For every contactomorphism `ψ` and
  every point, there is, on a neighbourhood, a `*`-preserving quantized contact transformation over
  `ψ` (PS04 Lemma 5.3(iii); GS26 §3.5).
- **Kashiwara's theorem.** On every complex contact manifold a microdifferential algebroid exists,
  and any two are equivalent (GS26 §3.6; PS04 Theorem 6.1, which states it for the stacks of
  modules; DS07 §5).
- The anti-involution globalizes to an equivalence `Ê_Y ≃ Ê_Y^op`, so left and right modules
  correspond (GS26 §3.6).
- The principal symbols of the local algebras glue to an identification of the graded algebroid
  with `⊕_m 𝒪_Ỹ(m)` on the symplectization.

**Checks.**
- For `Y = P*X` the microdifferential algebroid is equivalent to `(Ê_X^{√v})⁺`, with the identity
  chart; no gluing is needed.
- The anti-involution reverses products, `(P ∘ Q)* = Q* ∘ P*`, and on `X = ℂ` with `K` trivialized by
  `dx` it sends `∂_x` to `−∂_x` and `x` to `x`; hence it sends `x ∂_x` to `−x ∂_x − 1`, as in §1.1.
- The principal-symbol functor identifies the graded algebroid with the sheaves of homogeneous
  functions on the symplectization independently of the local embeddings, because a quantized
  contact transformation over `ψ` induces the pullback by the lift of `ψ` on graded algebras.
- A quantized contact transformation over the identity of `V ⊆ P*X` need not be the identity: for an
  invertible `Q ∈ Ê_X(0)`, conjugation `P ↦ Q P Q⁻¹` is a quantized contact transformation over the
  identity, which is why the algebroid, not a sheaf of algebras, is the glued object.

*Needs:* §§1.1–1.5; WrappedFukayaCategoriesDictionary §10.3 (complex contact manifolds).

### 1.7 Holonomic and regular holonomic microdifferential modules

A coherent module `M` over `Ê_X` (or `E_X`) on an open subset of `P*X` is **holonomic** if its support
is a Legendrian subvariety `Λ` (§1.2). For a Legendrian subvariety `Λ`, put
`I_Λ = {P ∈ Ê_X(1)|_Λ : σ_1(P) vanishes on Λ̃}`, and let `Ê_{Λ/X}` be the subalgebra of `Ê_X|_Λ` it
generates. A holonomic module `M` is **regular holonomic** if locally there are a coherent
`Ê_X(0)`-submodule `M₀ ⊆ M` and a Legendrian subvariety `Λ` containing the support of `M` with
`I_Λ M₀ ⊆ M₀` and `Ê_X M₀ = M` (GS26 Definitions 3.2–3.3, after Kashiwara–Kawai). Prove that both
notions are local and invariant under quantized contact transformations, so that they define
holonomic and regular holonomic modules over `Ê_Y` and `E_Y` on a complex contact manifold (GS26
§3.6; DS07 §5).

- The zero module is regular holonomic, its support being the empty Legendrian subvariety.
- On a complex manifold `X`, a coherent `D_X`-module `M` is called **holonomic**, respectively
  **regular holonomic**, when its formal microlocalization `Ê_X ⊗_{π⁻¹D_X} π⁻¹M` (§1.4) is
  holonomic, respectively regular holonomic, on `P*X`; this is how GS26 Remark 3.4 characterizes the
  Kashiwara–Kawai notions. For a coherent module `M` over the algebraic differential operators `D_Y`
  of a smooth complex variety `Y` (SpringerResolutionAndCharacteristicCycles §8.1), its
  analytification `M^an = 𝒪_{Y^an} ⊗_{𝒪_Y} M`, a coherent `D_{Y^an}`-module by §1.1, is holonomic
  exactly when `M` is holonomic in the sense of SpringerResolutionAndCharacteristicCycles §9.4, that
  is `dim Ch(M) ≤ dim Y` for the characteristic variety `Ch(M)` of
  SpringerResolutionAndCharacteristicCycles §8.5. Route: the support of
  `Ê_{T*Y^an} ⊗_{π⁻¹D} π⁻¹M^an`, with `Ê_{T*Y^an}` the formal microdifferential operators on the
  whole cotangent bundle (those of §1.3 off the zero section), is the characteristic variety of
  `M^an`, a closed conic analytic subset of `T*Y^an` that is involutive (KS12 §6.1, p. 135), and it
  is the analytification of `Ch(M)`, a good filtration of `M` analytifying to one of `M^an`; so the
  support of the formal microlocalization on `P*Y^an` is the image of the analytification of `Ch(M)`
  off the zero section. By involutivity every component of `Ch(M)` off the zero section has
  dimension at least `dim Y`; so `dim Ch(M) ≤ dim Y` (the part on the zero section, the support of
  `M`, always has dimension at most `dim Y`) exactly when `Ch(M)` off the zero section is empty or
  of pure dimension `dim Y`, hence conic Lagrangian, which by the first bullet of §1.2 is exactly
  when its image is a Legendrian subvariety of `P*Y^an`. Regularity does not compare in the same
  way: the notion here is local on `Y^an` and does not see the points at infinity of the variety,
  which the regularity of SpringerResolutionAndCharacteristicCycles §9.7 does (Checks).

**Checks.**
- On `X = ℂ`, `M = E/E·x`, the microlocalization of the `D`-module of the delta function at `0`, is
  supported on `Λ = {x = 0}` and is regular holonomic with `M₀ = E(0)·u`, `u` the class of `1`: an
  operator of `I_Λ` has the form `b(x) x ∂_x + Q` with `Q` of order at most `0`, and
  `x ∂_x u = ∂_x x u − u = −u`, so `I_Λ M₀ ⊆ M₀`.
- On `X = ℂ`, `E/E(x ∂_x − λ)` is regular holonomic along `{x = 0}`: `x ∂_x` has order `1` with
  principal symbol `xξ`, which vanishes on `Λ̃ = {x = 0, ξ ≠ 0}`, and `x ∂_x u = λu` keeps `E(0)·u`
  stable.
- `Ê_X` itself is not holonomic for `n ≥ 1`: its support is all of `P*X`, of dimension `2n − 1`, not
  `n − 1`.
- `𝒪_X` is a regular holonomic `D_X`-module: `𝒪_X = D_X/Σᵢ D_X ∂_{xᵢ}` in a chart, and `∂_{x₁}` has
  principal symbol `ξ₁`, so on the part of `P*X` where `ξ₁ ≠ 0` it is invertible and kills the
  generator of the microlocalization; the other `ξᵢ` cover the rest of `P*X`, so the formal
  microlocalization is zero, with empty Legendrian support.
- On `𝔸¹`, the module `D/D(∂_x − 1)` of `eˣ` is holonomic and not regular in the sense of
  SpringerResolutionAndCharacteristicCycles §9.7: in the coordinate `w = 1/x` at infinity,
  `∂_x = −w² ∂_w`, so the connection form `−dw/w²` has a pole of order two. Its analytification is
  regular holonomic in the sense above, its formal microlocalization being zero as for `𝒪_X`, since
  `∂_x − 1` has principal symbol `ξ`. A comparison claiming that the two regularities agree would
  fail here.

*Needs:* §§1.1–1.4 and 1.6; Mathlib `SheafOfModules.IsFiniteType` and
`SheafOfModules.IsFinitePresentation` (coherent modules, Conventions 11); ComplexComparisonPartII §C0.1
(coherent analytic modules, the case of the structure sheaf); SpringerResolutionAndCharacteristicCycles
§§8.1, 8.5, 9.4 and 9.7 (for the comparison with algebraic `D`-modules and its Check only).

### 1.8 De Rham microlocalization along a Legendrian

Let `Λ ⊆ P*X` be a Legendrian submanifold with homogeneous lift `γ : Λ̃ → Λ`. Filter `Ê_X|_Λ` by
`Ê_{Λ/X}(m) = Ê_{Λ/X} · Ê_X(m)|_Λ` and let `gr_Λ Ê_X` be the graded algebra. Put
`K_{Λ̃|X} = K_{Λ̃} ⊗ π*K_X⁻¹` and let `D_{Λ̃}^{K^{1/2}}` be the sheaf of differential operators on `Λ̃`
twisted by `K_{Λ̃|X}^{1/2}` (§1.1). Kashiwara–Kawai's embedding identifies `gr_Λ Ê_X` with the
twisted operators polynomial along the fibres of `γ`, and the Lie derivative along the Euler field
lifts to an operator `θ′ ∈ Ê_{Λ/X}`, unique modulo `Ê_{Λ/X}(−1)` (GS26 §3.2). For a regular holonomic
module `M` and a local section `u`, there is a nonzero polynomial `b_u` with
`b_u(θ′) u ∈ Ê_{Λ/X}(−1) u`; the order `ord_Λ(u) ⊂ ℂ` is the set of roots of the monic generator of
these polynomials, and for a fixed `α ∈ ℝ` the **canonical V-filtration** is
`V_Λ^k M = {u : Re ord_Λ(u) ≤ α − k}` (GS26 §3.2, from Kashiwara–Kawai). With `gr_Λ M` its graded
module, the **de Rham microlocalization** is
`μ_Λ^{dR}(M) = D_{Λ̃}^{K^{1/2}} ⊗_{γ⁻¹ gr_Λ Ê_X} γ⁻¹ gr_Λ M`, a monodromic regular holonomic twisted
`D_{Λ̃}`-module (GS26 Definition 3.6). The case of a coherent module regular along `Λ`
(§1.9) is the one the papers use; for half-twisted modules the same construction gives a
`D_{Λ̃}^{√v}`-module, and it globalizes over the microdifferential algebroid of a complex contact
manifold, because quantized contact transformations preserving `*` commute with it (GS26
Proposition 3.14, §3.6).

- `μ_Λ^{dR}` is a functor from regular holonomic modules to twisted `D_{Λ̃}`-modules, and an
  isomorphism of modules induces an isomorphism of microlocalizations.

**Checks.**
- For `X = ℂⁿ` and `Λ = P*_0 X ≅ ℙ^{n−1}`, `Λ̃ = T*_0 X ∖ 0 ≅ ℂⁿ ∖ 0`, and
  `K_{Λ̃|X} = K_{Λ̃} ⊗ π*K_X⁻¹` is trivialized by `dξ₁ ∧ ⋯ ∧ dξ_n ⊗ (dx₁ ∧ ⋯ ∧ dx_n)⁻¹`, which has
  weight `n` under `ξ ↦ cξ`; so a square root exists as a line bundle but has `ℂ^×`-weight `n/2`,
  half-integral for odd `n`.
- For `n = 1`, `Λ̃ = ℂ^×` with coordinate `ξ`, the Euler field is `ξ ∂_ξ`, and its Lie derivative acts
  on `dξ` with eigenvalue `1` and on the half-form `(dξ)^{1/2}` with eigenvalue `1/2`, the weight `n/2`
  of the first Check.

*Needs:* §§1.1, 1.2, 1.3, 1.6 and 1.7.

### 1.9 Modules regular and simple along a Legendrian

Let `Λ ⊆ P*X` be a Legendrian submanifold. A coherent `Ê_X`-module `M` supported on `Λ` is **regular
along `Λ`** if locally there is a coherent `Ê_{Λ/X}`-submodule `M₀` of `M` generating it over `Ê_X`
(GS26 Definition 3.8); equivalently, a coherent `Ê_X(0)`-submodule `M₀` generating `M` with
`M₀/Ê_X(−1)M₀` an `𝒪_Λ(0)`-module (DS07 Definition 4.1). It is **simple along `Λ`** if it is locally
generated by a section `u` whose annihilator ideal has principal symbols generating the reduced ideal
of `Λ̃` (DS07 Remark 4.2). Prove that this holds exactly when `M` is regular along `Λ` and
`μ_Λ^{dR}(M)` has rank one (GS26 Definition 3.9 takes the second form as the definition), and exactly
when `M₀/Ê_X(−1)M₀` is locally free of rank one over `𝒪_Λ(0)` for a lattice `M₀` as above (DS07
Definition 4.1). A **simple generator** is a section `u` as in the first form. For a simple generator
`u`, the order `ord_Λ(u)` of §1.8 is a single number `λ ∈ ℂ`, that is `(θ′ − λ) u ∈ Ê_{Λ/X}(−1) u`;
this `λ` is the **order** of `u`, and the **order of `M` along `Λ`** is the class of `λ` in `ℂ/ℤ`,
which does not depend on the simple generator (GS26 §§3.2 and 3.4; DS07 Definition 4.3). The
definitions for `Ê_X^{√v}`, `E_X`, and over the algebroids of §1.6 are the same.

- **The symbol.** For `P` in `I_Λ` of `Ê_X^{√v}`, the **transport operator** `L(P)` acts on half-forms
  on `Λ̃` as the Lie derivative along the Hamiltonian field `H_{σ_1(P)}` (with `H_f g = {f, g}` as in
  Conventions 3; it is tangent to `Λ̃`) plus multiplication by the restriction to `Λ̃` of the
  subprincipal term `p_0 − ½ Σᵢ ∂²p_1/∂xᵢ∂ξᵢ`, where `p_1 + p_0 + ⋯` is the total symbol of `P` in a
  chart; it extends to the algebra generated by `I_Λ` (DS07 §4, (4.3), the half-twisted form of the
  embedding of §1.8). For a simple generator `u`, the half-forms killed by `L(P)` for every `P` of that
  algebra with `P u = 0` form a rank-one local system; a local generator, defined up to a locally
  constant factor, is the **symbol** `σ_Λ(u)`, and it is homogeneous of degree `λ` for the Euler
  field, `λ` the order of `u` (DS07 (4.4) and Definition 4.3; GS26 §3.4).
- If `u` is a simple generator of order `λ` and `P ∈ Ê_X(m)` has principal symbol nowhere zero on
  `Λ̃`, then `P u` is a simple generator of order `λ + m`, with symbol `σ_m(P) σ_Λ(u)` (GS26 §3.4; DS07
  (4.5)).
- A module regular along `Λ` is regular holonomic, and its de Rham microlocalization `μ_Λ^{dR}(M)`
  (§1.8) is lisse: its underlying `𝒪_{Λ̃}`-module is a vector bundle of finite rank (GS26 §3.4, after
  Definition 3.8).

**Checks.**
- `E/E·x` on `X = ℂ` is simple along the conormal of `0`, with simple generator the class `u` of `1`:
  the annihilator is `E·x`, whose principal symbols form the ideal generated by `x`, the reduced
  ideal of `Λ̃ = {x = 0}`.
- `E/E·x²` is not simple: `x u` generates a proper submodule isomorphic to `E/E·x` with quotient
  `E/E·x`, so the module has length two, and `μ^{dR}` has rank two; for the generator `u` the symbol
  ideal is generated by `x²`, which is not reduced.
- The order of the simple generator `u` of `E/E·x`, with `K_ℂ` trivialized by `dx`, is `1/2`. The
  operator `∂_x x = x ∂_x + 1` kills `u`; its principal symbol `xξ` has Hamiltonian field
  `x ∂_x − ξ ∂_ξ`, equal to `−ξ ∂_ξ` on `Λ̃ = {x = 0}`, and its subprincipal term is `1 − ½ = ½`, so its
  transport operator `−ξ ∂_ξ + ½` kills exactly the constant multiples of `(dξ)^{1/2}`, homogeneous of
  degree `1/2`. Equivalently, `θ′ = −x ∂_x − ½` has transport operator the Euler field `ξ ∂_ξ`, and
  `θ′ u = u − u/2 = u/2`. The generator `∂_x u` has order `3/2`, as the second bullet predicts:
  `x ∂_x² u = ∂_x² x u − 2∂_x u = −2∂_x u`, so `θ′ ∂_x u = (3/2) ∂_x u`. The order of `E/E·x` is the
  class of `1/2`, the weight `n/2` of the half-forms in the Checks of §1.8; a lift of the Euler field
  that dropped the subprincipal term, `−x ∂_x`, would give the integer `1`.

*Needs:* §§1.3, 1.6, 1.7 and 1.8.

### 1.10 WKB-differential operators

Let `Ê_{X×ℂ}` be the formal microdifferential operators on `P*(X × ℂ)` and `J¹X ⊆ P*(X × ℂ)` the open
set `{τ ≠ 0}` of §1.2, with projection `ρ : J¹X → T*X`, `(x, p, t) ↦ (x, p)`. The sheaf of **formal
WKB-differential operators** is `Ŵ_X = ρ_* Ŵ_{X,t̂}`, where `Ŵ_{X,t̂}` is the subsheaf of `Ê_{X×ℂ}|_{J¹X}`
of operators commuting with `∂_t`; with `ℏ = ∂_t⁻¹` it is a sheaf of `ℂ((ℏ))`-algebras on `T*X`,
filtered by the orders `Ŵ_X(k)` induced from `Ê_{X×ℂ}` (GS26 §4.1; PS04 Definition 8.1). The
half-twisted version `Ŵ_X^{√v}` is defined in the same way from `Ê_{X×ℂ}^{√v}`, and the anti-involution
restricts to it with `ℏ* = −ℏ` (GS26 §4.1).

- `Ŵ_X(0)` is a `ℂ[[ℏ]]`-lattice, `ℏ Ŵ_X(k) = Ŵ_X(k − 1)`, and the principal symbol gives an isomorphism
  of sheaves of algebras `Ŵ_X(0)/ℏ Ŵ_X(0) ≅ 𝒪_{T*X}` (GS26 Remark 4.3).
- The centre of `Ŵ_X` is the constant sheaf `ℂ((ℏ))` (PS04 Lemma 8.5).
- **Along the zero section.** Expanding total symbols in the fibre variable embeds the restriction of
  `Ŵ_X` to the zero section `X ⊆ T*X` in `D_X((ℏ))`, the formal Laurent series in `ℏ` with
  coefficients in `D_X`, as a subalgebra that contains `D_X[ℏ, ℏ⁻¹]` and, for `n ≥ 1`, is strictly
  smaller (for `n = 0` both are `ℂ((ℏ))`). In a chart, with `τ = ℏ⁻¹` and `u = ξ/τ`, a section has
  total symbol `Σ_{j ≤ m} p̃_j(x; u) τ^j` with every `p̃_j` holomorphic on one neighbourhood of the
  zero section (PS04 (8.3)), and the operator with symbol `f(x) u^a τ^j` is `f(x) ℏ^{|a| − j} ∂_x^a`;
  so the image consists of the series `Σ_{k ≥ −m} ℏ^k P_k`, for some `m ∈ ℤ`, with
  `P_k = Σ_{|a| ≤ k + m} g_{k,a}(x) ∂_x^a` of order at most `k + m`, such that the power series
  `p̃_j = Σ_a g_{|a| − j, a}(x) u^a` converge on a common neighbourhood of the zero section (PS04
  (8.3)–(8.5); compare GS26 Example 4.2).
- **The WKB algebroid.** On a holomorphic symplectic manifold `S` there is a `ℂ((ℏ))`-algebroid `Ŵ_S`,
  locally equivalent through symplectic embeddings `U → T*X` to `(Ŵ_X^{√v}|_U)⁺`, with transitions
  given by `*`-preserving quantized symplectic transformations; it is unique up to equivalence, and
  its anti-involution is an equivalence `Ŵ_S ≃ Ŵ_S^op` sending `ℏ` to `−ℏ` (GS26 §4.2; PS04 Theorem 9.1,
  which states it for the stacks of modules).

**Checks.**
- On `X = ℂ`, `x` and `ℏ ∂_x` lie in `Ŵ(0)`, and `[ℏ ∂_x, x] = ℏ`. With the embedding of §1.2, the
  covector of `(x, p, t)` is `(ξ, τ) = (−p, 1)` up to scale, so the principal symbol of `ℏ ∂_x`,
  `ξ/τ`, is the function `−p`, and that of `x` is `x`: the symbols are the coordinates of `T*ℂ` up to
  the sign of `p`. PS04 §8 identifies `{τ ≠ 0}` with `T*X` by `u = ξ/τ` instead, under which the
  symbol of `ℏ ∂_x` is `u`; the two identifications differ by the fibre negation of `T*X`.
- `ℏ = ∂_t⁻¹` commutes with `∂_t` and has order `−1`, so multiplication by `ℏ` maps `Ŵ(k)` into
  `Ŵ(k − 1)`.
- The principal symbol of an order-zero operator is homogeneous of degree `0` on the cone over `J¹X`
  and does not depend on `t`, hence is a holomorphic function on `T*X`.
- `ℏ* = −ℏ`, since `(∂_t)* = −∂_t` and `*` reverses products, so `(∂_t⁻¹)* = ((∂_t)*)⁻¹ = −∂_t⁻¹`.
- Along the zero section of `T*ℂ`, `x`, `ℏ ∂_x` (symbol `u`) and `∂_x = ℏ⁻¹ · ℏ ∂_x` (symbol `u τ`) are
  WKB operators, with `m = 0, 0, 1`. The series `Σ_{k ≥ 0} ℏ^k ∂_x^{2k}` of `D_ℂ((ℏ))` is not: its term
  `ℏ^k ∂_x^{2k}` has symbol `u^{2k} τ^k`, so its total symbol has terms `τ^k` of every positive degree
  `k`, and `P_k = ∂_x^{2k}` has order `2k > k + m` for `k > m`. Nor is `Σ_{k ≥ 0} (k!)² ℏ^k ∂_x^k`, which
  meets the order bound with `m = 0` but has `p̃_0 = Σ_k (k!)² u^k`, convergent at no `u ≠ 0`. The same
  series in `∂_{x₁}` show that for `n ≥ 1` the restriction to the zero section is not all of `D_X((ℏ))`.

*Needs:* §§1.2, 1.3, 1.5 and 1.6.

### Examples

On `X = ℂ`: the operators `x`, `∂_x`, `∂_x⁻¹` and `Σ_j ξ^{−j}/j!`, the modules `E/E·x`,
`E/E(x∂_x − λ)` and `E/E·x²`, and the WKB operators `x` and `ℏ∂_x`. On `X = ℂ²`: the chart `(x, y, p)`
of `P*X` with contact form `dy − p dx`. On `ℂⁿ`: the Legendrian `P*_0 ℂⁿ ≅ ℙ^{n−1}`.

### Dependencies

§1.1 uses ComplexManifolds §§7.3 and 7.5, ComplexKahlerGeometry §4.1 and Tau Ceti's structure sheaf,
and for its comparison ComplexComparisonPartII §§C-1.3 and C5.1 and
SpringerResolutionAndCharacteristicCycles §8.1. §1.2 uses
ComplexManifolds §7.5, ComplexKahlerGeometry §1.2 and WrappedFukayaCategoriesDictionary §10.3, and
for a Check SchemeAndStackFoundations §5.4. §1.5 uses Mathlib's stacks. §1.6 uses
WrappedFukayaCategoriesDictionary §10.3. §§1.4 and 1.7 use Mathlib's finitely generated and finitely
presented sheaves of modules. §1.7 uses ComplexComparisonPartII §C0.1 and, for a
comparison and its Check, SpringerResolutionAndCharacteristicCycles §§8.1, 8.5, 9.4 and 9.7. The other
sections use earlier sections of this layer only.

## Layer 2: Holomorphic vector fields, sprays, Oka manifolds and non-autonomous basins

This layer states the flexibility notions of Oka theory: complete holomorphic vector fields and the
density property, sprays and ellipticity, Oka manifolds and the Oka property of a submersion, and the
non-autonomous basins built from sequences of automorphisms. Holomorphic vector fields on complex
manifolds and reduced complex spaces, the Lie algebra `𝔛_𝒪(Y)` they form with its compact-open
topology, holomorphic submersions of complex spaces and vertical fields are those of
ComplexComparisonPartII §C-1.6.

### 2.1 Complete holomorphic vector fields

A holomorphic vector field `V` on a complex manifold or reduced complex space `Y` is
**`ℂ`-complete** if it has a global holomorphic flow: a holomorphic map `Φ : ℂ × Y → Y` with
`Φ(0, y) = y`, `Φ(s + t, y) = Φ(s, Φ(t, y))` and `∂_t Φ(t, y) = V(Φ(t, y))`, the last read on a
complex space as `∂_t (f ∘ Φ)(t, y) = (V f)(Φ(t, y))` for local holomorphic `f`; equivalently, `V` is
the infinitesimal generator of a holomorphic action of `(ℂ, +)` on `Y` by automorphisms (FK22 §1;
Kus24 §1).

- On a Hausdorff complex manifold the flow of a `ℂ`-complete field is unique (uniqueness of integral
  curves, Mathlib `IsMIntegralCurve`), and `V` is `ℂ`-complete exactly when the underlying real vector fields of
  `V` and of `iV` are both complete in the sense of Tau Ceti's `TauCeti.IsCompleteVectorField` on the
  realification (ComplexManifolds §1.1): their real flows commute, since `[V, iV] = 0`, and
  `Φ(s + iu, y)` is the composite of the time-`s` flow of `V` and the time-`u` flow of `iV`.
- The `ℂ`-complete fields are invariant under biholomorphisms, and a field is `ℂ`-complete exactly
  when `cV` is, for every nonzero `c ∈ ℂ`.

**Checks.**
- On `ℂⁿ` the linear field `z ↦ Az` is complete with flow `e^{tA} z`, and a shear `f(z₂) ∂/∂z₁` on `ℂ²`,
  `f` entire, is complete with flow `(z₁ + t f(z₂), z₂)`.
- `z² ∂/∂z` on `ℂ` is not complete: its flow `z/(1 − tz)` is undefined at `t = 1/z`.
- On a compact Hausdorff complex manifold every holomorphic vector field is complete: the real flows
  of `V` and `iV` exist for all times by compactness.
- On the upper half-plane, `∂_z` is complete as a real vector field (its real flow `z + t`, `t ∈ ℝ`,
  stays in the half-plane) but not `ℂ`-complete (`z − is` leaves it for `s > Im z`): real completeness
  of `V` alone does not suffice.

*Needs:* ComplexComparisonPartII §C-1.6 (holomorphic vector fields on complex manifolds and reduced
complex spaces); Mathlib `IsMIntegralCurve`; Tau Ceti `TauCeti.IsCompleteVectorField`;
ComplexManifolds §1.1 (the underlying real manifold).

### 2.2 The density property

A complex manifold `Y` has the **density property** if the Lie subalgebra of `𝔛_𝒪(Y)` generated by the
`ℂ`-complete holomorphic vector fields is dense in `𝔛_𝒪(Y)` for the compact-open topology (FK22
Definition 1.2; Kus24 §1). A holomorphic submersion `π : Y → B` of reduced complex spaces has the
**fibred density property** if the Lie algebra generated by the `ℂ`-complete vertical fields is dense
in the Lie algebra of vertical fields (Kus24 Definition 3.1, after Andrist–Kutzschebauch); it has it
**locally over `B`** if every point of `B` has an open neighbourhood `U` such that `π⁻¹(U) → U` has the
fibred density property. The absolute notion is the case of the projection to a point. The volume
density property is a separate variant, not defined here.

- The density property, absolute and fibred, is invariant under biholomorphisms of `Y` over `B`.

**Checks.**
- A compact Hausdorff complex manifold has the density property trivially, all its holomorphic vector
  fields being complete (§2.1).
- `ℂ` does not have it: the flow maps of a complete field are automorphisms of `ℂ`, hence affine, so
  the complete fields are the `(az + b) ∂/∂z`, which span a closed two-dimensional Lie algebra, while
  `z² ∂/∂z` is holomorphic.
- For `B` a point, the fibred density property of `Y → B` is the density property of `Y`.
- A bounded domain `D ⊆ ℂⁿ` of positive dimension does not have the density property: for a complete
  field with flow `Φ`, each orbit `t ↦ Φ(t, y)` is a bounded entire map, hence constant (Liouville), so
  `V = 0`, while `∂/∂z₁` is a nonzero holomorphic field on `D`.

*Needs:* §2.1; ComplexComparisonPartII §C-1.6 (the Lie algebra of holomorphic vector fields with
its topology, holomorphic submersions and vertical fields); Mathlib
`Differentiable.apply_eq_apply_of_bounded` (Liouville; for the last Check only).

### 2.3 Holomorphic sprays and dominating sprays

A **holomorphic spray** on a complex manifold `Y` is a holomorphic vector bundle `p : E → Y` of finite
rank (ComplexManifolds Milestone 7) with a holomorphic map `s : E → Y` such that `s(0_y) = y` for every
`y`; it is **dominating at `y`** if the differential at `0_y` of the restriction of `s` to the fibre
`E_y` maps `E_y` onto `T_y Y`, and **dominating** if it is dominating at every point (FL11 Definition
5.1; Kus24 §1, before Definition 1.1).

- Sprays pull back along biholomorphisms, and the product of sprays `s₁ : E₁ → Y₁` and `s₂ : E₂ → Y₂`
  is the spray `(v₁, v₂) ↦ (s₁(v₁), s₂(v₂))` on the exterior direct sum `E₁ ⊞ E₂`; it is dominating
  when both are.
- The set of points at which a spray is dominating is open.

**Checks.**
- On `ℂⁿ`, `E = ℂⁿ × ℂⁿ` with `s(z, v) = z + v` is a dominating spray: the fibre differential is the
  identity.
- On a complex Lie group `G`, `E = G × 𝔤` with `s(g, v) = exp(v) g` is dominating, since the
  differential of `exp` at `0` is the identity (Tau Ceti `lieExp` for the underlying real group).
- `E = Y × {0}` with `s` the projection is a spray, dominating only when `dim Y = 0`.

*Needs:* ComplexManifolds §7.1 (holomorphic vector bundles); Tau Ceti `lieExp` (for the second Check
only).

### 2.4 Elliptic manifolds

A complex manifold `Y` is **(Gromov) elliptic** if it admits a dominating holomorphic spray defined on
some holomorphic vector bundle of finite rank over `Y`, and **nonelliptic** otherwise (FL11 Definition
5.1; Kus24 §1).

**Checks.**
- `ℂⁿ` and every complex Lie group are elliptic, by the sprays of §2.3.
- Ellipticity is invariant under biholomorphisms, and a product of two elliptic manifolds is elliptic,
  by the product spray on `E₁ ⊞ E₂`.
- A bounded domain `D ⊆ ℂⁿ` of positive dimension is not elliptic: for any spray, `v ↦ s(v)` on a
  fibre `E_y ≅ ℂ^r` is a bounded entire map, hence constant, so its differential at `0_y` vanishes and
  is not onto `T_y D ≠ 0`.
- A complex manifold of dimension `0` is elliptic, with the zero bundle.

*Needs:* §2.3; Mathlib `Differentiable.apply_eq_apply_of_bounded` (for the third Check only).

### 2.5 Oka manifolds

A complex manifold `Y` is an **Oka manifold** if it has the convex approximation property: for every
`m ≥ 1`, every nonempty compact convex `K ⊆ ℂᵐ` and every holomorphic map `f` from an open
neighbourhood of `K` to `Y`, there are holomorphic maps `fₖ : ℂᵐ → Y` whose restrictions to `K`
converge to that of `f` in `C(K, Y)` with the compact-open topology, which for a metrizable `Y` is
uniform convergence on `K` for any metric inducing its topology (Kus24 Definition 1.1; FL11, the
convex approximation property and Definition 3.4). The requirement that `K` be nonempty makes the empty
manifold Oka; with `K = ∅` allowed no map `ℂᵐ → ∅` would exist. Allowing `m = 0`, as §2.6 does,
changes nothing: `K` is then the point `ℂ⁰` and `f` is its own approximant.

- Being Oka is invariant under biholomorphisms.

**Checks.**
- `ℂⁿ` is Oka: a holomorphic map near a compact convex `K` is a uniform limit on `K` of polynomial
  maps, by Oka–Weil approximation (RealAnalyticGeometry §3.1), compact convex sets being
  polynomially convex (Tau Ceti `TauCeti.IsPolynomiallyConvex`: for `b ∉ K` a complex linear `λ` with
  `Re λ(b) > max_K Re λ` gives `|e^{λ(b)}| > max_K |e^{λ}|`).
- The unit disc is not Oka: entire maps `ℂ → Δ` are constant (Liouville), so the inclusion of a
  neighbourhood of the closed disc of radius `1/2` is not a uniform limit on it of entire maps into
  `Δ`: a constant `c` is at distance at least `1/2` from it there, attained at `z = ±1/2`.
- A holomorphic retract of an Oka manifold is Oka: compose the approximating maps with the retraction.
- A complex manifold of dimension `0` is Oka: a holomorphic map from a neighbourhood of a convex, hence
  connected, `K` to a discrete space is constant on `K`.

*Needs:* RealAnalyticGeometry §3.1 (Oka–Weil approximation); Tau Ceti `TauCeti.IsPolynomiallyConvex`;
Mathlib `ContinuousMap.compactOpen`, `Differentiable.apply_eq_apply_of_bounded`.

### 2.6 The Oka property of a holomorphic submersion

A holomorphic submersion `π : Y → B` of reduced complex spaces has the **Oka property**, in the
lifting–approximation form, if for all `m, n ≥ 0`, every bounded convex domain `Ω ⊆ ℂᵐ`, every
nonempty compact convex `K ⊆ Ω × ℂⁿ`, every holomorphic `F : Ω → B` and every continuous
`f : Ω × ℂⁿ → Y` that is holomorphic on a neighbourhood of `K` and satisfies `π ∘ f(z, w) = F(z)`, `f`
is a limit, uniformly on `K` (in `C(K, Y)` with the compact-open topology), of holomorphic maps
`f̃ : Ω × ℂⁿ → Y` with `π ∘ f̃(z, w) = F(z)` (Kus24 §2, the paragraph after Definition 2.2). An Oka map
in the sense of FL11 Definition 6.3 additionally requires `π` to be a Serre fibration, which is not
imposed here.

**Checks.**
- The identity `B → B` has it: the lifts are `f = F ∘ pr`, already holomorphic.
- A trivial projection `ℂᵏ × B → B` has it: approximate the `ℂᵏ`-component of a lift on the convex set
  `K` by polynomial maps (Oka–Weil), keeping the `B`-component `F ∘ pr`.
- A submersion `Y → pt` onto a point has the Oka property exactly when `Y` is Oka (§2.5), as Kus24
  §2 records: one direction restricts entire approximants to `Ω × ℂⁿ`; for the other, given `f`
  holomorphic near `K ⊆ ℂᵐ`, compose `f` with the nearest-point retraction of `ℂᵐ` onto a compact
  convex neighbourhood `C` of `K` on which `f` is defined, obtaining a continuous map on `ℂᵐ`
  holomorphic near `K`, and apply the Oka property with `Ω` a point.

*Needs:* §2.5; ComplexComparisonPartII §C-1.6 (holomorphic submersions of complex spaces); RealAnalyticGeometry §3.1 (for the second Check only).

### 2.7 Non-autonomous basins of attraction

For a topological space `Z`, a sequence `(fₙ)_{n ≥ 1}` of maps `Z → Z` and a point `p ∈ Z`, put
`Fₙ = fₙ ∘ fₙ₋₁ ∘ ⋯ ∘ f₁` (`f₁` applied first, `F₀ = id`). The **non-autonomous basin of attraction** of
`(fₙ)` at `p` is `{z ∈ Z : Fₙ(z) → p as n → ∞}` (Mathlib `Filter.Tendsto`). The case the papers use is a
sequence of holomorphic automorphisms of `ℂᵏ` with the common fixed point `p` (BV24 §1; AAF16 §1).

- The basin of `(fₙ)` is `f₁⁻¹` of the basin of the shifted sequence `(fₙ₊₁)`.
- If every `fₙ` fixes `p`, the basin contains `p`.

**Checks.**
- For a constant sequence `fₙ = f` with `p` an attracting fixed point, it is the basin of attraction of
  `f`; for `f(z) = z/2` on `ℂᵏ` it is all of `ℂᵏ`.
- For `fₙ = id` on `ℂᵏ` it is `{p}`; on a space that is not `T₁` it can be larger (on a two-point
  indiscrete space it is everything), which is why the Check is stated on `ℂᵏ`.
- The shift of the first bullet goes through `f₁⁻¹`, not `f₁`: on `ℂ` with `p = 0`, `f₁(z) = z − 1`
  and `fₙ = id` for `n ≥ 2`, the shifted sequence has basin `{0}` and `(fₙ)` has basin
  `{1} = f₁⁻¹({0})`, while `f₁({0}) = {−1}`. For `fₙ(z) = z/(n + 1)`, `Fₙ(z) = z/(n + 1)!` and the
  shifted sequence has `Gₙ(z) = 2z/(n + 2)!`, so `F_{n+1} = Gₙ ∘ f₁` and both basins are `ℂ`.

*Needs:* Mathlib `Filter.Tendsto`.

### 2.8 Uniformly attracting sequences of automorphisms

A sequence `(fₙ)_{n ≥ 1}` of holomorphic automorphisms of `ℂᵏ` fixing `0` is **uniformly attracting** if
there are `r > 0` and `0 < A < B < 1` with `A‖z‖ ≤ ‖fₙ(z)‖ ≤ B‖z‖` for all `n ≥ 1` and all `‖z‖ < r`; its
non-autonomous basin at `0` is then called a **uniform non-autonomous basin** (BV24 §1, (1.1)).

- A uniform basin contains the ball `B(0, r)`, and it is the increasing union of the open sets
  `Fₙ⁻¹(B(0, r))`; it is open and connected.

**Checks.**
- A constant sequence `fₙ(z) = Lz`, with `L` linear and all singular values of `L` in `[A, B]`, is
  uniformly attracting.
- `fₙ(z) = (1 − 1/(n + 1)) z` is not uniformly attracting (no `B < 1` bounds `n/(n + 1)` for all `n`),
  although its basin is `ℂᵏ`, since `∏_{j ≤ N} j/(j + 1) = 1/(N + 1) → 0`.
- A uniform basin contains `B(0, r)`: for `‖z‖ < r`, `‖Fₙ(z)‖ ≤ Bⁿ‖z‖` by induction; it is the
  increasing union of the sets `Fₙ⁻¹(B(0, r))`, each the biholomorphic preimage of a ball, hence open and
  connected, and all containing `0`.

*Needs:* §2.7.

### Examples

`ℂⁿ` (elliptic and Oka), the unit disc and bounded domains (neither), the shear `f(z₂) ∂/∂z₁`, the
non-complete field `z² ∂/∂z`, the half-plane field `∂_z`, and the sequences `z/2`, `Lz` and
`(1 − 1/(n + 1)) z`.

### Dependencies

§§2.1, 2.2 and 2.6 use ComplexComparisonPartII §C-1.6 (holomorphic vector fields and holomorphic
submersions of complex spaces).
§2.1 also uses Tau Ceti's complete real vector fields and ComplexManifolds §1.1. §2.3 uses
ComplexManifolds §7.1 and, for a Check, Tau Ceti's `lieExp`. §2.5 uses RealAnalyticGeometry §3.1 and
Tau Ceti's polynomial convexity. §2.6 uses §2.5. §§2.7–2.8 use Mathlib only.

## Layer 3: Bounded domains, symmetric domains and boundary geometry

This layer states the invariant distance of Kobayashi, Cartan's bounded symmetric domains with their
irreducibility and tube type, the Shilov boundary of a uniform algebra, and the boundary geometry of
real hypersurfaces: the complex tangent space and Kohn's finite type.

### 3.1 The Kobayashi pseudodistance

Let `X` be a complex space. A **chain of holomorphic discs** from `p` to `q` is a finite sequence of
holomorphic maps `f₀, …, f_k : Δ → X` from the unit disc with points `aᵢ, bᵢ ∈ Δ` such that
`p = f₀(a₀)`, `fᵢ(bᵢ) = fᵢ₊₁(aᵢ₊₁)` and `f_k(b_k) = q`; its length is `Σ_{i=0}^{k} ρ(aᵢ, bᵢ)`, with `ρ`
the Poincaré distance of Conventions 7. The **Kobayashi pseudodistance** `d_X(p, q) ∈ [0, ∞]` is the
infimum of the lengths of the chains from `p` to `q` (`∞` when there is none), and `X` is **Kobayashi
hyperbolic** when `d_X(p, q) > 0` for all `p ≠ q` (Dem20 §1.A, (1.1′), (1.1′′) and Definition 1.3,
stated for complex spaces). On a complex manifold `M` modelled on `E` (Conventions 1) the chains are
`HolomorphicDiscChain`, whose discs are maps `ℂ → M` holomorphic on the open unit disc, and the
pseudodistance is `kobayashiPseudodist`; these use only the charts of `M`, so they and the three
bullets below that name them are stated for any topological space with charts to a complex normed
space `E`, with no compatibility of charts and no finiteness of dimension assumed (composing,
reversing and concatenating discs needs neither).

- `d_X` is an extended pseudodistance: `d_X(p, p) = 0`, it is symmetric and satisfies the triangle
  inequality, and it is finite on each connected component of a complex manifold.
- `d_X` is the largest extended pseudodistance `δ` on `X` for which every holomorphic map `(Δ, ρ) → X`
  is distance-decreasing: every holomorphic `f : Δ → X` has `d_X(f(a), f(b)) ≤ ρ(a, b)`, and every such
  `δ` satisfies `δ ≤ d_X`, by the triangle inequality along chains. On a complex manifold this is
  `isGreatest_kobayashiPseudodist`, which also records the pseudodistance laws of the first bullet.
- Holomorphic maps `F : X → Y` satisfy `d_Y(F(x), F(y)) ≤ d_X(x, y)`, by composing chains with `F`;
  biholomorphisms are isometries (Dem20 (1.4)). For complex manifolds this is
  `kobayashiPseudodist_map_le`.
- **The polydisc.** For `n ≥ 0` and `z, w` in the polydisc `Δⁿ`, the open unit ball of `ℂⁿ` for the
  supremum norm, `d_{Δⁿ}(z, w) = max_j ρ(z_j, w_j)` (`0` for `n = 0`), which is
  `kobayashiPseudodist_polydisc`. Route: `≥` because each coordinate projection maps `Δⁿ` into `Δ`, so
  by Schwarz–Pick `(z, w) ↦ ρ(z_j, w_j)` is one of the `δ` of the second bullet; `≤` by a single disc,
  for `j` a coordinate with `ρ(z_j, w_j)` largest: `ζ ↦ (φ₁(ζ), …, φ_n(ζ))` with `φ_j = id` and, for
  `i ≠ j`, `φᵢ : Δ → Δ` holomorphic with `φᵢ(z_j) = zᵢ` and `φᵢ(w_j) = wᵢ`, which exists by two-point
  Schwarz–Pick since `ρ(zᵢ, wᵢ) ≤ ρ(z_j, w_j)` (move `z_j` and `zᵢ` to `0` by automorphisms of `Δ`, then
  take `ζ ↦ (b/a)ζ` with `|b| ≤ |a|`; if `a = 0`, then `b = 0` as well and the constant map `0` serves,
  and in fact `z = w`). For `n = 1` this is `d_Δ = ρ`.

**Checks.**
- `d_Δ = ρ`: Schwarz–Pick (Tau Ceti `TauCeti.hyperbolicDist_map_le`) makes `ρ` one of the
  pseudodistances of the second bullet, so `ρ ≤ d_Δ`, and the identity disc gives `d_Δ ≤ ρ`. In
  particular `d_Δ(0, 1/2) = (log 3)/2`.
- `d_ℂ ≡ 0`: the disc `ζ ↦ p + Rζ(q − p)` passes through `p` at `0` and `q` at `1/R`, and
  `ρ(0, 1/R) → 0`; so `ℂ` is not hyperbolic.
- For `F(z) = z²` on `Δ`, `d_Δ(F(0), F(1/2)) = ρ(0, 1/4) = artanh(1/4) = (log(5/3))/2 ≈ 0.255`, below
  `d_Δ(0, 1/2) = (log 3)/2 ≈ 0.549`, as the third bullet requires; for the rotation `z ↦ iz`, a
  biholomorphism, `ρ(0, i/2) = ρ(0, 1/2)`, with equality.
- On the bidisc, `d((z₁, z₂), (w₁, w₂)) = max(ρ(z₁, w₁), ρ(z₂, w₂))`: `≥` by the two projections; `≤`
  by a single disc `ζ ↦ (ζ, φ(ζ))` when `ρ(z₂, w₂) ≤ ρ(z₁, w₁)`, with `φ : Δ → Δ` holomorphic,
  `φ(z₁) = z₂` and `φ(w₁) = w₂`, which exists by two-point Schwarz–Pick (move `z₁` and `z₂` to `0` by
  automorphisms, then take `ζ ↦ (b/a)ζ` with `|b| ≤ |a|`, or the constant `0` when `a = b = 0`). This is
  the case `n = 2` of the polydisc
  bullet. For `z = (0, 0)` and `w = (1/2, 1/3)` it gives `ρ(0, 1/2) = (log 3)/2`, not the sum
  `(log 3)/2 + (log 2)/2` of the two coordinate distances, which a product-of-metrics guess would give.
- A complex manifold of dimension `0` with two points has `d(p, q) = ∞` for `p ≠ q`, since every disc
  is constant: it is hyperbolic, and the value `∞` is needed.
- Every chain has at least one disc: a formalization that also admitted a chain with no disc, whose
  endpoint conditions are then vacuous, would give `d_X(p, q) = 0` for all `p` and `q`, and the
  two-point manifold of the previous Check would not be hyperbolic.

*Needs:* Tau Ceti `TauCeti.hyperbolicDist`, `TauCeti.hyperbolicDist_map_le`; Mathlib
`MDifferentiableOn` and `TopologicalSpace.Opens` (holomorphic discs in a complex manifold and the
polydisc as one); Tau Ceti `TauCeti.ComplexAnalyticSpace` (for the general form).

### 3.2 Bounded symmetric domains

A **bounded symmetric domain** is a bounded connected open subset `D` of a finite-dimensional complex
vector space such that every `a ∈ D` is an isolated fixed point of an involutive biholomorphism `s_a`
of `D` (MilSVI §1, the example "Bounded symmetric domains", which asks for a transitive
biholomorphism group and a symmetry at one point, whence a symmetry at every point by conjugation;
Kim25 §2.1). Finite products of bounded symmetric domains are
bounded symmetric, and the zero-dimensional domain `{0} ⊆ ℂ⁰` is allowed as a trivial factor.

- The symmetry `s_a` is unique and its differential at `a` is `−id`: an involution is linearized near a
  fixed point by `h = (id + ds_a ∘ s_a)/2`, so an isolated fixed point forces `ds_a = −id`, and two
  symmetries at `a` compose to a biholomorphism fixing `a` with differential `id`, which is the identity
  by H. Cartan's uniqueness theorem (BallQuotientsAndComplexHyperbolicLattices §2.1).
- A bounded domain whose biholomorphism group is transitive and which has a symmetry at one point is
  bounded symmetric, by conjugating the symmetry.
- Products: `s_{(a,b)} = s_a × s_b`.

**Checks.**
- The unit disc is bounded symmetric, with `s₀(z) = −z` conjugated by Möbius maps, and so is the unit
  ball of `ℂⁿ`, with `s₀ = −id` conjugated by the transitive biholomorphism group of
  BallQuotientsAndComplexHyperbolicLattices §2.1.
- The polydisc `Δⁿ` is bounded symmetric with `s_a = (s_{a₁}, …, s_{a_n})`.
- The type-I domain `D_{p,q} = {Z ∈ M_{p×q}(ℂ) : 1 − ZZ* > 0}`, equivalently `1 − Z*Z > 0` (both say that
  the operator norm of `Z` is less than `1`; Kim25 §2.1 writes the second), is bounded symmetric, with
  symmetry `Z ↦ −Z` at `0` transported by its automorphisms (Kim25 §2.1, where `D_{p,q}` is the
  noncompact Hermitian symmetric space of type one, homogeneous under the group preserving the form).
- The punctured disc `Δ ∖ {0}` is not symmetric at any point: its biholomorphisms extend across `0`
  (Riemann's removable singularity theorem) to automorphisms of `Δ` fixing `0`, which are rotations
  (Schwarz); the involutive rotations are the identity, whose fixed points are not isolated, and
  `z ↦ −z`, which has no fixed point in `Δ ∖ {0}`.

*Needs:* BallQuotientsAndComplexHyperbolicLattices §2.1 (Cartan's uniqueness theorem and the
biholomorphisms of the ball); Mathlib `Complex.UnitDisc`.

### 3.3 Irreducible bounded symmetric domains

A bounded symmetric domain of positive dimension is **irreducible** if it is not biholomorphic to a
product of two bounded symmetric domains of positive dimension, and **reducible** otherwise (MilSVI
§1, the paragraph before Example 1.2, p. 10, which defines irreducibility for hermitian symmetric
spaces as not being a product of two of lower dimension; the irreducible hermitian symmetric domains
are classified in MilSVI Theorem 1.25, p. 20).

**Checks.**
- The unit disc is irreducible, having dimension one.
- The bidisc `Δ × Δ` is reducible.
- The ball `𝔹²` is irreducible: a decomposition would have two one-dimensional factors, each a
  hermitian symmetric domain for its Bergman metric (MilSVI Theorem 1.3 and the paragraph after its
  proof, p. 11) and hence biholomorphic to `Δ` (MilSVI Theorem 1.25), and `𝔹²` is not biholomorphic
  to `Δ × Δ` (Poincaré): their isotropy groups at a point are not isomorphic, `U(2)` for the ball
  (BallQuotientsAndComplexHyperbolicLattices §2.1) and, for the bidisc, the torus of diagonal unitary
  maps extended by the swap (biholomorphisms of a bounded circular domain fixing `0` are linear, by
  Cartan's uniqueness theorem applied to `r_θ⁻¹ ∘ F⁻¹ ∘ r_θ ∘ F` with `r_θ(z) = e^{iθ} z`).

*Needs:* §3.2; BallQuotientsAndComplexHyperbolicLattices §2.1.

### 3.4 Domains of tube type

A bounded symmetric domain is **of tube type** if it is biholomorphic to a tube domain `V + iC ⊆ V ⊗_ℝ ℂ`
over a finite-dimensional real vector space `V` and an open convex cone `C ⊆ V` containing no affine
line (Mathlib `ConvexCone`). Tube domains over arbitrary such cones need not be symmetric. Kim25
Lemma 2.2 uses the type-I case `D_{q,q}`; FKW24 Corollary 3.3.19 uses tube type through the condition
`c(Σ) = Σ` on the restricted roots, whose equivalence with this definition this roadmap does not state.

**Checks.**
- The disc is of tube type: the Cayley transform `z ↦ i(1 + z)/(1 − z)` maps it onto `ℝ + i(0, ∞)`.
- `D_{n,n}` is of tube type: `Z ↦ W = i(1 + Z)(1 − Z)⁻¹` maps it onto the tube over the cone of positive
  definite Hermitian `n × n` matrices, since `(W − W*)/(2i) = (1 − Z*)⁻¹(1 − Z*Z)(1 − Z)⁻¹`, and
  `1 − Z` is invertible because `‖Z‖ < 1`.
- Products of tube-type domains are of tube type (`V₁ ⊕ V₂`, `C₁ × C₂`), so the polydisc is.
- `𝔹²` is not of tube type: an open convex cone in `ℝ²` containing no line is an open sector of angle
  less than `π`, linearly equivalent to the open quadrant, so a two-dimensional tube domain is
  biholomorphic to the product of two upper half-planes, hence to `Δ × Δ`, which `𝔹²` is not (§3.3).

*Needs:* §§3.2–3.3; Mathlib `ConvexCone`.

### 3.5 The Shilov boundary

Let `K` be a compact Hausdorff space. A **closed boundary** of a set `A` of continuous functions
`K → ℂ` is a closed `S ⊆ K` on which every `f ∈ A` attains `max_K |f|` (`IsClosedBoundary`), and the
**Shilov boundary** `∂A` is the intersection of all closed boundaries (`shilovBoundary`). A uniform
algebra on `K` is a subalgebra of `C(K, ℂ)`, closed for the supremum norm, that contains the constants
and separates the points of `K`. **Shilov's theorem**, a target here: if `K` is nonempty and `A` is a
subalgebra of `C(K, ℂ)` (so containing the constants) that separates the points of `K`, a uniform
algebra for instance, then `∂A` is itself a closed boundary, hence the smallest one (CJ21 §2, after
Shilov); this is `isClosedBoundary_shilovBoundary`. Closedness of `A` is not needed: a closed boundary
of `A` is one of its closure. For domains: for a bounded domain `D ⊆ ℂⁿ`, the functions continuous on
`D̄` and holomorphic on `D` form a uniform algebra `A(D)` on `D̄`, and its Shilov boundary is called the
Shilov boundary of `D`; Kim25 §§1 and 2.1 use the name for the closed boundary orbit of a bounded
symmetric domain (last Check). In `boundedDomainAlgebra` the elements of `A(D)` are the
continuous functions on `D̄` that agree there with a function holomorphic on `D`, which for an open `D`
is the same algebra.

- A **peak point** of `A`, a point `x` with some `f ∈ A`, `f(x) = 1` and `|f| < 1` on `K ∖ {x}`, lies in
  every closed boundary, hence in `∂A` (CJ21 §2).
- `A(D)` is a uniform algebra: uniform limits on `D̄` of its elements are holomorphic on `D`, and the
  coordinate functions separate points.
- For `n ≥ 1` and a bounded domain `D` (a nonempty connected bounded open set), `∂A(D) ⊆ ∂D`, which is
  `shilovBoundary_boundedDomainAlgebra_subset_frontier`. Route: every `f ∈ A(D)` attains `max |f|` at a
  point of the compact `D̄`; if that point lies in `D`, the maximum modulus principle (Mathlib
  `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`) makes `f` constant on the connected `D`, hence on
  `D̄`. So `max |f|` is attained on `∂D`, which is nonempty because `D` is a nonempty bounded open subset
  of `ℂⁿ` with `n ≥ 1`, and `∂D` is a closed boundary.
- A homeomorphism `D̄ → D̄′` that is biholomorphic from `D` to `D′` maps `∂A(D)` onto `∂A(D′)`, since
  composition identifies the algebras.

**Checks.**
- For the polydisc `Δⁿ` it is the torus `Tⁿ`: `Tⁿ` is a boundary by the one-variable maximum principle
  in each variable, and each `a ∈ Tⁿ` is a peak point of `∏ⱼ (1 + āⱼ zⱼ)/2`, whose factors have modulus
  `1` on `D̄` only at `zⱼ = aⱼ`.
- For the unit ball it is the whole sphere: each `p ∈ S^{2n−1}` is a peak point of `(1 + ⟨z, p⟩)/2`.
- The disc automorphism `φ(z) = (z − a)/(1 − āz)`, `|a| < 1`, extends to a homeomorphism of the
  closed disc with `|φ(e^{iθ})| = 1`, since `|1 − ā e^{iθ}| = |e^{iθ} − a|`, so it maps the Shilov
  boundary `T` onto itself, as the fourth bullet says; the scaling `(z₁, z₂) ↦ (z₁, z₂/2)` maps `T²`
  onto `T × {|z₂| = 1/2}`, the Shilov boundary of `Δ × {|z₂| < 1/2}`, whose points are peak points of
  `(1 + ā₁z₁)/2 · (1 + 4ā₂z₂)/2`.
- The hypothesis `n ≥ 1` is needed for `∂A(D) ⊆ ∂D`: in `ℂ⁰` the domain `D = {0}` is bounded with
  `∂D = ∅`, while `A(D) = ℂ` has Shilov boundary `{0}`.
- Shilov's theorem needs `K` nonempty: on the empty space no set is a closed boundary, since the
  constant `1` attains its maximum at no point of it, so the intersection of all closed boundaries is
  the whole (empty) space and is not one. It needs the separation of points: for the constants on a
  two-point space `{x, y}`, `{x}` and `{y}` are closed boundaries and their intersection `∅` is not.
- For `D_{p,q}` with `q ≤ p`, Kim25 §2.1 calls the closed boundary orbit `S_{p,q,0}`, the matrices with
  `Z*Z = 1`, the Shilov boundary. Each such `Z` is a peak point of `(1 + tr(Z*W)/q)/2` on `D̄_{p,q}`:
  for `‖W‖ ≤ 1` the contraction `Z*W` has trace `q` only when `Z*W = 1`, and then
  `‖Wv‖² = ‖v‖² + ‖(1 − ZZ*)Wv‖²` forces `W = Z`. So `S_{p,q,0}` lies in the Shilov boundary of
  `A(D_{p,q})` by the first bullet. Conversely `S_{p,q,0}`, which is closed, is a closed boundary: write
  `W ∈ D̄_{p,q}` as `U diag(σ) V*` with `U*U = 1_q`, `V` unitary and `σ ∈ [0, 1]^q` (singular values);
  the matrix `U diag(ζ) V*` has operator norm `max_j |ζ_j|`, so the linear map `ζ ↦ U diag(ζ) V*`
  sends the closed polydisc `Δ̄^q` into `D̄_{p,q}`, the open one into `D_{p,q}` and the torus `T^q` into
  `S_{p,q,0}`. For `g ∈ A(D_{p,q})` the composite lies in `A(Δ^q)`, so by the first Check
  `|g(W)| ≤ max_{T^q} |g(U diag(ζ) V*)| ≤ max_{S_{p,q,0}} |g|`. Hence `∂A(D_{p,q}) = S_{p,q,0}`, and
  Kim's name agrees with the definition above. For `q = 1`, `D_{p,1}` is the unit ball of `ℂᵖ`,
  `S_{p,1,0}` the unit sphere and the peak functions those of the second Check.

*Needs:* Mathlib `ContinuousMap`, `Subalgebra.SeparatesPoints`,
`Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`.

### 3.6 The complex tangent space of a real hypersurface

Let `Y` be a complex manifold of dimension `n ≥ 1`. A **real `C¹` hypersurface** `X ⊆ Y` is a subset
such that each `x ∈ X` has an open neighbourhood `U` and a real `C¹` function `ρ : U → ℝ` with
`X ∩ U = ρ⁻¹(0)` and `dρ ≠ 0` on `X ∩ U` (a local defining function). Its real tangent space is
`T_x X = ker dρ_x` in the tangent space of the underlying real manifold, and its **complex tangent
space** is `H_x X = T_x X ∩ J(T_x X)`, the largest complex subspace of `T_x X`, of real dimension
`2n − 2`. Its `(1,0)` part is `T^{1,0}_x X = {v : ∂ρ_x(v) = 0}`, in `ℂⁿ` the vectors with
`Σⱼ ∂ρ/∂zⱼ(x) vⱼ = 0`; the complexification of `H_x X` is `T^{1,0}_x X ⊕ T^{0,1}_x X`; and `x ↦ H_x X` is
the **Levi (CR) distribution** `HX` (SX25 §2, (2.1), in the case `Y = ℂⁿ`). For `C²`
defining functions, the **Levi form** at `x` is the restriction of the complex Hessian of `ρ` to
`T^{1,0}_x X` (SX25 (2.1)): Tau Ceti's `TauCeti.manifoldLeviForm` of `ρ` at `x`, which is
`TauCeti.leviForm` of `ρ` read in a holomorphic chart and does not depend on the chart.

- `T_x X`, `H_x X` and `T^{1,0}_x X` do not depend on the defining function, and the Levi form changes
  by the positive factor `h(x)` when `ρ` is replaced by `hρ` with `h > 0`.
- `T^{1,0}_x X` is the image of `H_x X` under `v ↦ (v − iJv)/2`, the `(1,0)` eigenbundle projection of
  ComplexKahlerGeometry §1.3.
- For a section `L` of `T^{1,0}X` near `x`, the Levi form evaluated on `L_x` is `∂ρ([L, L̄])(x)`, the
  `∂ρ`-component of the bracket transverse to `HX ⊗ ℂ`. SX25 (2.1) writes this identity with the
  opposite sign; with the bracket of Conventions 6 the sign is `+` (Checks).

**Checks.**
- For `S³ ⊆ ℂ²` at `(1, 0)`, `ρ = |z₁|² + |z₂|² − 1` gives `T^{1,0} = {v : v₁ = 0}`, and the Levi form
  there is `|v₂|²`, positive.
- `T^{1,0}_x X` does not depend on `ρ`: another defining function `hρ`, `h > 0`, has `∂(hρ) = h ∂ρ`
  on `X`.
- A biholomorphism `F` with `F(X) = X′` maps `H_x X` onto `H_{F(x)} X′`, since `dF` is complex linear.
- For `n = 1`, `H_x X = 0`: a real curve in `ℂ` has no complex tangent directions.
- Sign of the bracket identity: for `ρ = Re z₂ + |z₁|²` and `L = ∂_{z₁} − 2z̄₁ ∂_{z₂}`, which spans
  `T^{1,0}X`, `[L, L̄] = 2(∂_{z₂} − ∂_{z̄₂})`, so `∂ρ([L, L̄]) = 2 · ∂ρ/∂z₂ = 1`, and the Levi form on `L_0 = (1, 0)`
  is `∂²ρ/∂z₁∂z̄₁ = 1`; the opposite sign would make this strongly pseudoconvex point Levi-negative.

*Needs:* ComplexKahlerGeometry §1.3 (the eigenbundles of the complexified tangent bundle); Tau Ceti
`TauCeti.leviForm`, `TauCeti.manifoldLeviForm`; Mathlib `VectorField.mlieBracket`.

### 3.7 Kohn's finite type

Let `X` be a smooth real hypersurface in a complex manifold `Y` of dimension `n ≥ 2` (for instance the
boundary of a smoothly bounded domain). The recursion runs on modules of vector fields: let `𝓗¹` be
the `C^∞(X)`-module of smooth sections of `HX`, let `𝓗^{j+1}` be the `C^∞(X)`-module spanned by `𝓗^j`
and the brackets `[V, W]` with `V ∈ 𝓗^j` and `W ∈ 𝓗¹`, and let `H^j_x ⊆ T_x X` be the space of the
values at `x` of the fields of `𝓗^j` (SX25 (2.2), which writes the recursion on the distributions
`HX^j`). The **Kohn (commutator) type** of `x ∈ X` is the least `r` with `H^r_x = T_x X`, and `∞` if
there is none; equivalently, the least `r` such that the values at `x` of the smooth sections of
`T^{1,0}X ⊕ T^{0,1}X` and of their iterated Lie brackets of length at most `r` span `ℂ ⊗ T_x X`. The
point `x` is **of finite type** when its type is finite, and a domain is of finite type when the
maximum of the types over its boundary is finite (SX25 §2; BG77, for the agreement with Bloom–Graham's
type).

- The type is at least `2` at every point, since `HX ≠ TX`; it is `2` exactly where the Levi form of
  §3.6 is nonzero.
- `x ↦ r(x)` is upper semicontinuous (spanning is an open condition), so on a compact `X` finite type at
  every point gives a finite maximum.
- In `ℂ²` this type agrees with D'Angelo's type and Bloom–Graham's (SX25 §2; BG77).

**Checks.**
- Strongly pseudoconvex points, such as every point of `S³`, have type `2`: `[L, L̄]` has a nonzero
  component transverse to `HX`.
- For `X = {Re z₂ + |z₁|^{2k} = 0}`, `k ≥ 1`, the point `0` has type `2k`: with
  `L = ∂_{z₁} − 2k z₁^{k−1} z̄₁^k ∂_{z₂}`, `[L, L̄] = 2k²|z₁|^{2(k−1)}(∂_{z₂} − ∂_{z̄₂})`, and the first
  bracket whose transverse coefficient is nonzero at `0` applies `k − 1` further `L`'s and `k − 1`
  further `L̄`'s, of length `2k`.
- The recursion is on modules of fields, not on the spaces `H^j_x`. For `k = 2` above, in the
  coordinates `(z₁, y₂)` on `X`, `z₁ = x₁ + iy₁`, `y₂ = Im z₂`, with `T = ∂_{y₂}`: the field `L` is
  `∂_{z₁} + 2i z₁ z̄₁² T`, `[L, L̄] = −8i |z₁|² T`, so `𝓗²` is spanned by `𝓗¹` and `|z₁|² T`, and
  `H²_x = T_x X` exactly where `z₁ ≠ 0`. The field `(Re z₁) T` takes its values in `H²_x` at every
  point but is not in `𝓗²` (along `y₁ = 0` it would force `x₁ = c x₁²` with `c` smooth), and its
  bracket with the section `L + L̄ = ∂_{x₁} + 4y₁|z₁|² T` of `HX` is `−T`; a recursion through every
  field with values in the `H^j_x` would give the type `3` at `0`, not `4`.
- The Levi-flat hypersurface `{Im z₂ = 0}` has infinite type everywhere: `T^{1,0}X` is spanned by
  `∂/∂z₁`, the frame `∂/∂z₁, ∂/∂z̄₁` of `HX ⊗ ℂ` has vanishing brackets, so every bracket of sections of
  `T^{1,0}X ⊕ T^{0,1}X` is again a section of it, `𝓗^j = 𝓗¹` and `H^j_x = H_x X` for every `j`. Not
  every bracket vanishes: `[z̄₁ ∂_{z₁}, ∂_{z̄₁}] = −∂_{z₁}`.
- For `n = 1` the definition gives `∞` everywhere, since `HX = 0`: hence `n ≥ 2`.

*Needs:* §3.6; Mathlib `VectorField.mlieBracket`.

### Examples

The disc, bidisc, polydisc, ball and `D_{p,q}`; the Cayley transforms; the tori `Tⁿ` and spheres as
Shilov boundaries; the sphere `S³`, the hypersurfaces `Re z₂ + |z₁|^{2k} = 0` and the Levi-flat
`Im z₂ = 0`.

### Dependencies

§3.1 uses Tau Ceti's hyperbolic distance and Schwarz–Pick and Mathlib's holomorphic maps on open sets
and open subsets. §§3.2–3.3 use BallQuotientsAndComplexHyperbolicLattices §2.1, and §3.2 Mathlib's unit
disc. §3.4 uses Mathlib's convex cones. §3.5 uses Mathlib's
continuous functions and maximum modulus principle. §3.6 uses ComplexKahlerGeometry §1.3 and Tau Ceti's
Levi form. §3.7 uses §3.6.

## Layer 4: Isolated hypersurface singularities, links and Milnor fibrations

This layer states the local topology of complex singularities: isolated hypersurface singularities,
links with their contact structure, Milnor fibres and fibrations, embedded topological type, and the
geometric genus of a normal surface singularity. Germs live at a point of `ℂᴺ` or, through charts, of a
complex manifold; analytic germs and their singular loci are those of ComplexKahlerGeometry §3.4.

### 4.1 Isolated hypersurface singularities

Let `f : (ℂ^{n+1}, 0) → (ℂ, 0)` be a holomorphic germ with `f(0) = 0`, `df(0) = 0` and `df ≠ 0` on a
punctured neighbourhood of `0` (an isolated critical point). The germ at `0` of `V = f⁻¹(0)` is then an
**isolated hypersurface singularity**: an `n`-dimensional analytic germ that is smooth away from `0`
(KLMM26 §1.1; PP16 Definitions 2.1–2.2 and Proposition 2.10). The same definition applies at a point
`x` of a complex manifold of dimension `n + 1` through a chart; it does not depend on the chart.

- For `n ≥ 1`, `f` is reduced (not divisible by the square of a non-unit, since such a factor would
  make the critical locus positive-dimensional) and `V` is singular at `0`: a generator with nonzero
  differential would give `df(0) ≠ 0`.
- `V` has pure dimension `n` (ComplexKahlerGeometry §3.4). For `n ≥ 1` its regular locus is `V ∖ {0}`
  near `0`, by the first bullet and `df ≠ 0` off `0`. For `n = 0`, `f` is `zᵏ` times a unit with
  `k ≥ 2`, and `V = {0}` is a point, regular as an analytic set, although `f` is not reduced.

**Checks.**
- `f = z₀² + ⋯ + z_n²` (the `A₁` singularity) and the cusp `f = x² + y³` have isolated critical points
  at `0`: their gradients `(2z₀, …, 2z_n)` and `(2x, 3y²)` vanish only there.
- `f = x²y` does not: `df = (2xy, x²)` vanishes along the `y`-axis.
- Multiplying `f` by a unit or composing with a biholomorphism of `(ℂ^{n+1}, 0)` preserves the
  property: the second by the chain rule; for the first, `uf` is constant on each irreducible
  component of its reduced critical locus (DonaldsonThomasTheoryDictionary §0.3), and near `0` every
  such component passes through `0`, where `uf` vanishes; so `f = 0` on the critical locus of `uf` near
  `0`, there `u df = d(uf) − f du = 0`, and it lies in the critical locus `{0}` of `f`.
- A regular point (`df(0) ≠ 0`) is not an isolated hypersurface singularity, and neither is `z₀²` for
  `n ≥ 1`, whose critical locus is the hyperplane `z₀ = 0`.
- For `n = 0` the definition admits `f = z²` on `ℂ`, since `df = 2z dz` vanishes only at `0`; then
  `V = {0}`, whose regular locus is `V` itself and not `V ∖ {0} = ∅`, and `f` is not reduced. This is
  why the reducedness, the singular point and the regular locus `V ∖ {0}` are stated for `n ≥ 1` only.

*Needs:* ComplexKahlerGeometry §3.4 (analytic germs, dimension, singular loci);
DonaldsonThomasTheoryDictionary §0.3 (local constancy on the critical locus; for the third Check
only).

### 4.2 The link of an isolated singularity

Let `(V, 0) ⊆ (ℂᴺ, 0)` be a complex analytic germ of pure dimension `n ≥ 1` with at most an isolated
singular point at `0`. For small `ε > 0` the **link** is `L = V ∩ S_ε`, a closed smooth
`(2n − 1)`-manifold oriented as the boundary of `V ∩ B̄_ε`, carrying the **contact structure of complex
tangencies** `ξ = TL ∩ i·TL`: `L` is a real hypersurface of the complex manifold `V ∖ {0}`, cut out by
`|z|² − ε²`, and `ξ` is its complex tangent space (§3.6), a contact structure because `|z|²` is strictly
plurisubharmonic (PP16 §3.3, Definition 3.23, and §5, Proposition 5.11; KLMM26 §2.2.1). The following
theorems are targets:
- **Transversality.** There is `ε₀ > 0` such that every sphere `S_ε` with `0 < ε ≤ ε₀` meets
  `V ∖ {0}` transversally (Milnor; Sea19 Theorem 3.1).
- **Conic structure.** For every complex analytic set germ `(V, 0) ⊆ (ℂᴺ, 0)`, isolated singularity or
  not, there is `ε₀ > 0` such that for `0 < ε ≤ ε₀` the pair `(B̄_ε, V ∩ B̄_ε)` is homeomorphic to the cone
  over `(S_ε, V ∩ S_ε)`; realizing the cone radially in `B̄_ε`, there is a homeomorphism of `B̄_ε` onto
  itself carrying `V ∩ B̄_ε` onto the union of `0` and the segments from `0` to the points of `V ∩ S_ε`
  (Milnor for an isolated singular point, Burghelea–Verona in general; Sea19 Theorems 3.1 and 3.2 (2),
  the latter for a Whitney stratification in which `V` is a union of strata). For
  `V` the common zero set of finitely many functions holomorphic near `0` and vanishing at `0`, this is
  `conicStructure`.
- **Independence of the link.** The oriented diffeomorphism type of `L` does not depend on `ε ≤ ε₀`
  nor on the embedding of the germ (PP16 §3.3, after Definition 3.23; Sea19 §3).
- **Independence of the contact structure.** The contactomorphism type of `(L, ξ)`, up to isotopy, does
  not depend on `ε` nor on the embedding (Varchenko; PP16 §6.1, Definition 6.1; CNPP06 §1, Definition
  1.1).

**Checks.**
- At a smooth point (`V = ℂⁿ`) the link is the standard contact sphere `S^{2n−1}`.
- For `x² + y³ = 0` the link is the `(2,3)` torus knot: with the parametrization `(t³, −t²)`,
  `L = {(r³ e^{3iθ}, −r² e^{2iθ})}` for the `r > 0` with `r⁶ + r⁴ = ε²`.
- For `x² + y² + z² = 0` and `ε = 1`, writing `z = a + ib` with `a, b ∈ ℝ³`, the link is
  `{|a| = |b| = 1/√2, a ⊥ b}`, the unit tangent bundle of `S²`, that is `ℝP³`.
- For the node `xy = 0` the link is two disjoint circles (the Hopf link), and for the cusp one circle.
- The cone of the conic structure contains its vertex: for `V = {0}`, or in `ℂ⁰`, the link is empty and
  `V ∩ B̄_ε = {0}`, which is the cone over the empty link only when the vertex is counted; the union of
  the segments alone would be empty.

*Needs:* §3.6; ComplexKahlerGeometry §3.4 (analytic germs); ComplexComparisonPartII §C-1.1 (complex
analytic germs); ContactGeometry §1.2 (contact structures); Mathlib `AnalyticAt` and `Homeomorph`.

### 4.3 Milnor fibres

The Milnor fibre `MF_x(f) = B_ε(x) ∩ f⁻¹(f(x) + δ)`, for a holomorphic germ `f` at a point `x` of a
complex manifold of dimension `n + 1` and `0 < |δ| ≪ ε ≪ 1` (balls in a chart), is the one of
DonaldsonThomasTheoryDictionary §0.3, which states the independence of its homotopy type from the
choices. This section adds the targets the papers use (FT24, through the Behrend function, (67);
KLMM26 §1.1), after two tools of local analytic geometry on which their routes rest:
- **Thom stratifications.** Let `f` be holomorphic near a point `x` of `ℂⁿ⁺¹` and put `V_x = f⁻¹(f(x))`.
  There are an open ball `W` about `x`, on which `f` has no critical point outside `V_x`, and a Whitney
  stratification of `W` in the sense of AlgebraicTopologyPartII §16.1a with finitely many strata, each
  a connected complex submanifold of `W` whose closure and frontier in `W` are complex analytic subsets
  of `W`, such that `{x}` is a stratum, `V_x ∩ W` is a union of strata, the strata off `V_x` are open in
  `W`, and Thom's condition `(a_f)` holds along every stratum `S ⊆ V_x`: whenever points `y_k ∈ W ∖ V_x`
  converge to `y ∈ S` and the tangent spaces at `y_k` of the level sets `f⁻¹(f(y_k))` converge to a
  hyperplane `τ` (convergence as in AlgebraicTopologyPartII §16.1a), `T_y S ⊆ τ` (Hironaka; HL73
  Theorem (1.2.1), after Pham, and the remark after its proof; Sea19 §4, the proof of Theorem 4.2).
  That `f` has no critical point off `V_x` near `x` is DonaldsonThomasTheoryDictionary §0.3: `f` is
  constant on each irreducible component of its reduced critical locus, and near `x` every such
  component passes through `x`. Biholomorphisms carry Whitney stratifications and condition `(a_f)` to
  the same, so the statement holds at a point of a complex manifold of dimension `n + 1`, in a chart.
- **Curve selection.** Let `A ⊆ ℝᵐ` be semianalytic at a point `a` in the closure of `A ∖ {a}` (Tau
  Ceti `TauCeti.SemianalyticAt`: near `a`, a finite Boolean combination of sets `{g = 0}` and `{g > 0}`
  with `g` real analytic). There are `δ > 0` and a real analytic map `p : (−δ, δ) → ℝᵐ` with `p(0) = a`
  and `p(s) ∈ A ∖ {a}` for `0 < s < δ` (Milnor's curve selection lemma; HL73 Lemma (1.3.3), for a
  semianalytic set and a point of its closure, applied to `A ∖ {a}`, which is semianalytic at `a` as
  `{a}` is the zero set of `|· − a|²`; Sea19 §§3–4 names it as the tool of Milnor's and Durfee's
  proofs, and CNPP06 applies it in the proof of Proposition 3.8; for a
  one-dimensional `A` with `A ∖ {a}` locally connected at `a`, BM88 Lemma 6.3 (1) gives such a `p`,
  with `p((0, δ))` a neighbourhood of `a` in `A ∖ {a}`). This is real curve selection, not the
  holomorphic curve selection of ComplexComparisonPartII §C-1.5, which produces holomorphic curves for
  complex analytic data.
- **Independence of the diffeomorphism type.** For `ε` small enough there is `δ₀(ε) > 0` such that for
  `0 < |δ| < δ₀` the diffeomorphism type of `MF_x(f)` does not depend on `ε`, `δ` or the chart (Milnor).
  For an isolated critical point and a fixed Milnor ball, PP16 §4.1 gives the independence of `δ`.
  For a general germ, Sea19 §4 gives, for each fixed Milnor radius `ε`, the `δ₀(ε)` and the
  independence of `δ` (the proof of Theorem 4.2, by a Thom stratification adapted to `f`, the first
  target above) and the identification of the fibre with that of Milnor's form on `S_ε` (the paragraph
  after Theorem 4.2). For the rest, fix a Thom stratification of a ball `W` about `x`, read in a chart,
  and put `ρ₀ = |· − x|²` and `F_δ = W ∩ f⁻¹(f(x) + δ)`. Every small sphere `S_r(x)` is transverse to
  every stratum other than `{x}` (as in Sea19 Theorem 3.2 (1)): the points of a stratum at which the
  restriction of `ρ₀` is critical form a set semianalytic at `x`, cut out by minors built from the
  differentials of `ρ₀` and of local equations of the closure of the stratum, and if `x` were in its
  closure, curve selection would give an arc `p` in it issuing from `x`, along which `(ρ₀ ∘ p)′ = 0`,
  so that `ρ₀ ∘ p` would be constant, equal to `ρ₀(x) = 0`, although `p(s) ≠ x`. By Thom's condition
  and compactness, for `|δ|` small the fibre `F_δ` is then transverse to every sphere `S_r(x)` with `r`
  in the closure of an open interval `I` of small radii: otherwise points of fibres `F_δ`, `δ → 0`, at
  which the fibre is tangent to the sphere through them would accumulate at a point `y ≠ x` of a
  stratum `S ⊆ V_x`, where a limit `τ` of the tangent spaces of the fibres would lie in the tangent
  space of the sphere through `y` and contain `T_y S`, against the transversality of `S`. For every
  germ, isolated or not, the independence of `ε` follows. On the closed subset
  `{(r, y) : y ∈ F_δ, ρ₀(y) ≤ r²}` of `I × F_δ`, stratified by its interior and its boundary (a Whitney
  stratification in the sense of AlgebraicTopologyPartII §16.1a, the interior being open and the
  boundary `{ρ₀(y) = r²}` a hypersurface, as `d(r² − ρ₀)` has the component `2r dr ≠ 0`), the
  projection to `r` is proper and a submersion on both strata, on the boundary by the transversality,
  since there `dr` is nonzero on the kernel of `2r dr − dρ₀` exactly when `dρ₀` is nonzero on the
  tangent space of `F_δ`; so Thom's first isotopy lemma (AlgebraicTopologyPartII §16.1e, embedded
  form, whose trivializations restrict to diffeomorphisms on each stratum) makes the interiors
  `F_δ ∩ B_r(x)`, `r ∈ I`, diffeomorphic to one another. The independence of the chart, for every
  germ, is the same argument applied to the family `ρ_t = (1 − t)ρ₀ + tρ₁`, `t ∈ [0, 1]`, where `ρ₀`
  and `ρ₁` are the squared distances to `x` in the two charts. The strata are transverse to the small
  level sets of
  `ρ₀` and of `ρ₁` (as above, in each chart), and near `x` the restrictions of `dρ₀` and `dρ₁` to a
  stratum other than `{x}` are never negative multiples of each other. The set of points of a stratum
  where they are is semianalytic at `x` (the same minors, with `dρ₁` added), and curve selection gives,
  if `x` is in its closure, a real analytic arc `p(s)` in it issuing from `x`; along that arc
  `d/ds ρ₀(p(s))` and `d/ds ρ₁(p(s))` would have opposite signs or vanish, while both functions, real
  analytic, zero at `s = 0` and positive for `s > 0`, have positive derivative for small `s > 0`. So no
  `ρ_t` has a critical point on a stratum other than `{x}` near `x`, the level sets `{ρ_t = r²}` for
  small `r` are transverse to the strata, and hence, by Thom's condition and compactness, for `|δ|`
  small uniformly in `t ∈ [0, 1]`, to `F_δ`. With `χ : ℝ → [0, 1]` smooth, `0` on `(−∞, 0]` and `1` on
  `[1, ∞)`, the isotopy lemma, applied as above to the projection to `t` on
  `{(t, y) : y ∈ F_δ, ρ_{χ(t)}(y) ≤ r²}` (here the transversality of `F_δ` to the level sets of
  `ρ_{χ(t)}` gives both that the boundary is a hypersurface and that the projection is a submersion on
  it, since `∂ρ_{χ(t)}/∂t` may vanish), makes the fibres `{ρ_t < r²} ∩ F_δ`, `t ∈ [0, 1]`,
  diffeomorphic, which joins the ball of radius `r` of the first chart to that of the second. The two
  classical inputs of this route, the existence of a Thom stratification adapted to `f` and the curve
  selection lemma for real semianalytic sets, are the first two targets of this section.
  In a chart this is `milnorFibre_diffeomorph`: let `f` be holomorphic near a point `x` of `ℂⁿ⁺¹`
  and let `φ` be holomorphic near a point `x′`, with `φ(x′) = x` and invertible derivative at `x′`
  (a change of chart). Then for all small `ε, ε′ > 0` there is `δ₀ > 0` such that for
  `0 < |δ|, |δ′| < δ₀` the value `f(x) + δ` is a regular value of `f` on `B_ε(x)` and the value
  `f(φ(x′)) + δ′` a regular value of `f ∘ φ` on `B_ε′(x′)`, and the two Milnor fibres
  `B_ε(x) ∩ f⁻¹(f(x) + δ)` and `B_ε′(x′) ∩ (f ∘ φ)⁻¹(f(φ(x′)) + δ′)`, smooth manifolds of real
  dimension `2n` for Tau Ceti's atlas of a regular level `TauCeti.regularLevelChartedSpace`, are
  diffeomorphic. Taking `φ` the identity gives the independence of `ε` and `δ`.
- **Finite CW type.** For `ε` small enough there is `δ₀(ε) > 0` such that for `0 < |δ| < δ₀`,
  `MF_x(f)` has the homotopy type of a finite CW complex (Milnor; Sea19 §6, after Example 6.1), so its
  Euler characteristic `χ(MF_x(f))` is defined, as Tau Ceti's `TauCeti.eulerChar` (AlgebraicTopology
  §7.1). In a chart, for `f` holomorphic near a point `x` of `ℂⁿ⁺¹`, this is
  `milnorFibre_finiteCWType`, with Tau Ceti's `TauCeti.FiniteCWType`.

**Checks.**
- At a regular point (`df(x) ≠ 0`) the Milnor fibre is a ball: in a chart where `f = z₀ + f(x)` it is
  `B_ε ∩ {z₀ = δ}`, an open `2n`-ball, with `χ = 1`.
- For `f(z) = zᵏ` on `ℂ` it is the `k` points `δ^{1/k}`, with `χ = k`, as in DonaldsonThomasTheoryDictionary
  §0.3.
- For `f = z₀² + ⋯ + z_n²` it is diffeomorphic to the open unit disc bundle of `TSⁿ` (Sea19 §6, Example
  6.1 and the paragraph after it), with `χ = χ(Sⁿ) = 1 + (−1)ⁿ`; for `n = 1` this is `xy` up to a linear
  change of coordinates, with fibre `ℂ^×` and `χ = 0`.
- The point stratum is needed in a Thom stratification. For `f = x² + y² − 2xz²` on `ℂ³` (HL73 Example
  (1.1.4)), `f` vanishes on the `z`-axis; at the points `(t², 0, t)`, where `f = −t⁴ ≠ 0` for `t ≠ 0`,
  the gradient `(2x − 2z², 2y, −4xz)` is `(0, 0, −4t³)`, so the tangent spaces of the level sets are the
  plane `{v_z = 0}`, which does not contain the tangent line of the `z`-axis. A stratification of
  `V_0` with the whole `z`-axis as one stratum therefore fails `(a_f)` at `0`; with `{0}` a stratum the
  limit point `0` lies in a stratum of dimension `0`, and near the other points of the axis the
  gradient tends to a multiple of `(1, 0, 0)`, whose level planes contain the axis.
- The arc of curve selection need not be immersed at `a`. For `A = {(u, v) ∈ ℝ² : v² = u³, v > 0}` and
  `a = 0`, `p(s) = (s², s³)` serves; for any real analytic arc in `A`, if `u` has order `k` at `0` then
  `v² = u³` gives `v` the order `3k/2`, so `k` is even, `k ≥ 2` and `p′(0) = 0`. A form of the lemma
  asking for `p′(0) ≠ 0` would be false.

*Needs:* DonaldsonThomasTheoryDictionary §0.3 (the Milnor fibre; local constancy on the critical
locus); AlgebraicTopology §7.1 (Euler characteristics of spaces of finite CW type);
AlgebraicTopologyPartII §§16.1a and 16.1e (Whitney stratifications; Thom's first isotopy lemma in its
embedded form); ComplexKahlerGeometry §3.4 (complex analytic sets); RealAnalyticGeometry §1.0
(semianalytic sets and their Boolean operations); Tau Ceti `TauCeti.eulerChar`, `TauCeti.FiniteCWType`,
`TauCeti.SemianalyticAt`, `TauCeti.IsRegularValue`, `TauCeti.regularLevelChartedSpace`; Mathlib
`AnalyticAt`, `Diffeomorph`.

### 4.4 The Milnor fibration

Let `f : (U, 0) → (ℂ, 0)` be holomorphic on an open `U ⊆ ℂ^{n+1}`, with `L_V = f⁻¹(0) ∩ S_ε`. The
following are targets:
- **Milnor's form** (any `f`). For small `ε`, `f/|f| : S_ε ∖ L_V → S¹` is a smooth locally trivial
  fibration (Sea19 Theorem 4.1). Its fibre is a smooth manifold of real dimension `2n`, since
  `S_ε ∖ L_V` has dimension `2n + 1`. Read on the unit sphere through the scaling `z ↦ εz`, as the map
  `z ↦ f(εz)/|f(εz)|` from the open set where `f(ε ·)` does not vanish to Mathlib's `Circle`, this is
  `milnorFibration_sphere`.
- **Tube form** (any `f`). For `0 < δ ≪ ε` small, `f` restricted to `B̄_ε ∩ f⁻¹(∂D_δ)` is a smooth
  locally trivial fibration over the circle `∂D_δ` with compact fibres, isomorphic to Milnor's form
  after restriction to the open ball (Sea19 Theorem 4.2 and the paragraph after it).
- **The isolated case** (an isolated critical point, §4.1). For `0 < δ ≪ ε` small, the restriction of `f` to
  `B̄_ε ∩ f⁻¹(D_δ ∖ {0})` is a smooth locally trivial fibration over the punctured disc, canonically
  trivial near `∂B_ε`, whose fibre `F = f⁻¹(t) ∩ B̄_ε` is the **closed Milnor fibre**, a compact
  `2n`-manifold with boundary diffeomorphic to the link of §4.2; the monodromy around the circle is the
  **geometric monodromy**, a diffeomorphism of `F` fixing a neighbourhood of `∂F`, well defined up to
  isotopy rel boundary (KLMM26 §1.1, (1); PP16 §4.1). Its existence and its independence of `ε` and `δ`
  are targets.

Local triviality is in the sense of Mathlib's `Bundle.Trivialization` with smooth trivializations:
the map has an atlas of trivializations that are diffeomorphisms onto their images, Tau Ceti's
`TauCeti.MapFiber.Atlas` with `TauCeti.MapFiber.Atlas.IsContMDiff`.

**Checks.**
- For `f(z) = zᵏ` on `ℂ` (`n = 0`) it is the `k`-fold covering of the punctured disc by the punctured
  disc of radius `δ^{1/k}`, with monodromy a cyclic permutation of the `k` points of a fibre; Milnor's
  form `z ↦ zᵏ/|zᵏ|` on the circle `S_ε` is the same `k`-fold covering.
- For `f = x² + y²` on `ℂ²` the fibre is an annulus: in the coordinates `u = x + iy`, `v = x − iy`, it is
  `{uv = t} ∩ B̄_ε`, and `u` identifies it with a closed annulus in `ℂ^×`.
- The interior of the closed Milnor fibre is the Milnor fibre `MF_0(f)` of §4.3.

*Needs:* §§4.1–4.3; Mathlib `Bundle.Trivialization`, `Circle` and the smooth atlas of the unit sphere
`EuclideanSpace.instChartedSpaceSphere`; Tau Ceti `TauCeti.MapFiber.Atlas`,
`TauCeti.MapFiber.Atlas.IsContMDiff`.

### 4.5 Embedded topological type

Two germs of analytic subsets `(V, 0)` and `(W, 0)` of `(ℂⁿ, 0)` have the **same embedded topological
type** if there is a homeomorphism `Φ` between open neighbourhoods of `0` in `ℂⁿ` with `Φ(0) = 0` mapping
`V` onto `W` as germs at `0`. Holomorphic germs `f, g` are of the same topological type when their zero
sets are (FdBP24 §1.3, Question 1.2 and the definition after it). This is weaker than topological
right-equivalence `f = g ∘ Φ` of defining functions, which maps `V(f)` onto `V(g)` by `Φ`.

**Checks.**
- It is an equivalence relation, and biholomorphically equivalent germs have the same type.
- Any two smooth hypersurface germs have the same type, both being straightened to a hyperplane by the
  holomorphic implicit function theorem.
- The cusp `x² + y³ = 0` and the node `xy = 0` have different types: the number of connected components
  of `V ∩ B_ε ∖ {0}` for small `ε`, equal by the conic structure (§4.2) to the number of components of
  the link, is preserved by homeomorphisms of germs, and it is `2` for the node and `1` for the cusp.
- The germs `x` and `x²` on `ℂ` have the same zero set, hence the same embedded topological type, but are
  not topologically right-equivalent: `x = Φ(x)²` would make the injective `x ↦ x` two-to-one near `0`.

*Needs:* §4.2; ComplexKahlerGeometry §§1.2 and 3.4.

### 4.6 The geometric genus of a normal surface singularity

A **normal surface singularity** is a germ `(V, x)` of a normal complex space of dimension `2`: its
local ring is an integrally closed domain (Mathlib `IsIntegrallyClosed` with `IsDomain`), and then its
singular point is isolated (PP16 Definition 2.19 and Theorem 2.20). A holomorphic map is **proper**
when inverse images of compact sets are compact. The representatives `V` of a germ used below, open
neighbourhoods of `x`, have Hausdorff and second countable underlying spaces; every germ has such
representatives, for instance a neighbourhood of `x` isomorphic to a local model of
ComplexComparisonPartII §C-1.1, a closed analytic subset of an open subset of some `ℂᴺ`. A
**resolution** of such a `V` is a proper holomorphic map `π : Ṽ → V` from a complex manifold `Ṽ` whose
underlying space is Hausdorff, biholomorphic over `V ∖ Sing V` and bijective on irreducible components
(PP16 Definition 2.32, whose complex analytic sets are Hausdorff by PP16 §2.1;
ComplexComparisonPartII §C0.8); the resolutions used below are composites of blow-ups along closed
complex submanifolds over the singular locus, the blow-up of a submanifold of a manifold being PP16
Definition 2.41 and that of a singular space the strict transform of Definition 2.38
(ComplexComparisonPartII §C0.8). For a resolution of a sufficiently small representative (for
instance `V ∩ B_ε` in a Milnor ball, a Stein space), the **geometric genus** is
`p_g = dim_ℂ (R¹π_* 𝒪_Ṽ)_x = dim_ℂ H¹(Ṽ, 𝒪_Ṽ)`, and the singularity is **rational** when `p_g = 0`
(PP16 Definitions 3.31–3.32; KLMM26 §2.2.1). The following theorems are targets:
- **Finiteness.** `(R¹π_*𝒪_Ṽ)_x` is finite-dimensional: `R¹π_*𝒪_Ṽ` is coherent, by Grauert's direct image
  theorem (ComplexComparisonPartII §C1.10; SY25 Theorem 0.1, with its earlier proofs and Shen–Yu's
  route in the two paragraphs after it; GR84 Chapter 10), and supported at `x`, since `π` is
  biholomorphic elsewhere.
  A representative of every normal surface singularity has a resolution, by the resolution of complex
  analytic germs (ComplexComparisonPartII §C0.8; Hironaka's theorem for germs, PP16 Theorem 2.40 and
  the remark after Definition 2.41 that Hironaka's proof extends to complex analytic germs), so `p_g`
  is defined for every normal surface singularity.
- **Factorization of modifications of surfaces.** Let `S` and `T` be two-dimensional complex manifolds
  whose underlying spaces are Hausdorff, and let `u : S → T` be a proper holomorphic map that is
  biholomorphic from the complement of a nowhere dense analytic subset of `S` onto the complement of a
  nowhere dense analytic subset of `T` (a proper modification), and whose exceptional locus, the set
  of points of `S` at which `u` is not locally biholomorphic, is compact. Then `u` is the composite of
  finitely many blow-ups of points of two-dimensional complex manifolds with Hausdorff underlying
  spaces, none when `u` is biholomorphic (PP16 Proposition 3.12, for the Hausdorff complex analytic
  sets of PP16 §2.1). Route:
  the exceptional locus is the compact analytic subset where the Jacobian determinant of `u` vanishes,
  of dimension at most one, with finitely many irreducible components; when it is not empty, it
  contains a smooth rational curve `D` of self-intersection `−1`, and `u = ψ ∘ h` with `h` the blow-up
  of a point whose exceptional curve is `D` and `ψ` a proper modification of two-dimensional complex
  manifolds with Hausdorff underlying spaces (PP16 Proposition 3.12 (1)–(2)), whose exceptional locus
  is compact with one irreducible component fewer; when it is
  empty, `u` is a proper local biholomorphism whose fibres have exactly one point over a dense open
  subset of `T`; as `S` and `T` are Hausdorff, the number of points of a fibre is locally constant on
  `T`, so it is one everywhere and `u` is a biholomorphism.
- **Independence.** `p_g` does not depend on the representative nor on the resolution, and equals
  `dim H¹(Ṽ, 𝒪_Ṽ)` for a conic representative, one cut out by a squared distance function such as
  `V ∩ B_ε` in a Milnor ball above (PP16 §3.4, after Definition 3.31, citing Wagreich).
  Route: two resolutions `π₁ : Ṽ₁ → V` and `π₂ : Ṽ₂ → V` of a representative with only `x` singular
  are dominated by a third. The union of the irreducible components (ComplexComparisonPartII §C0.6)
  of the reduced fibre product `Ṽ₁ ×_V Ṽ₂` that are not contained in the fibre over `x` is the closure
  of the graph of `π₂⁻¹ ∘ π₁` over `V ∖ {x}`, proper over `V`; its normalization
  (ComplexComparisonPartII §C0.6) is a normal surface, whose singular points are isolated (PP16
  Theorem 2.20) and lie in the compact fibre over `x`, hence are finitely many; resolving their germs
  (ComplexComparisonPartII §C0.8) gives a complex manifold `Ṽ₃` with proper maps to `Ṽ₁` and `Ṽ₂`
  that are biholomorphic over `V ∖ {x}`. The fibre product is Hausdorff and second countable, as
  ComplexComparisonPartII §C0.6 asks of a space whose global irreducible components it constructs: it
  is closed in `Ṽ₁ × Ṽ₂`, and each `Ṽᵢ` is a manifold with Hausdorff underlying space covered by the
  compact preimages of countably many compact sets covering `V`, hence second countable. The underlying
  space of `Ṽ₃` is Hausdorff, because the normalization and the sources of the resolutions that replace
  disjoint neighbourhoods of its finitely many singular points are. The normalization is finite over a
  Hausdorff space, so points over distinct points are separated by the inverse images of disjoint open
  sets; and over a small neighbourhood of a point `y` it is the disjoint union of the normalizations of
  representatives of the branches at `y`, each with one point over `y`: by the stalk description of
  ComplexComparisonPartII §C0.6, the integral closure of the local ring at `y` in its total ring of
  fractions is the product of the integral closures of the local rings of the branches (PP16
  Proposition 2.23 for the count).
  The maps `Ṽ₃ → Ṽ₁` and `Ṽ₃ → Ṽ₂` are proper modifications whose exceptional loci lie in the compact
  fibre of `Ṽ₃` over `x`, so each is a composite of finitely many blow-ups of points (the
  factorization above), and the blow-up `b` of a point of a two-dimensional complex manifold has
  `b_*𝒪 = 𝒪` and `R¹b_*𝒪 = 0`, so composing with it does not change `R¹π_*𝒪`.

**Checks.**
- A smooth point has `p_g = 0` (take `π = id`).
- The `A₁` singularity `x² + y² + z² = 0` has `p_g = 0`: one blow-up resolves it, with exceptional curve
  `E ≅ ℙ¹` of self-intersection `−2`, and `H¹(Ṽ, 𝒪) = 0`.
- The cone `x³ + y³ + z³ = 0` has `p_g = 1`: blowing up the vertex gives an exceptional elliptic curve `E`
  with normal bundle of degree `−3`, and `H¹(Ṽ, 𝒪) ≅ H¹(E, 𝒪_E) ≅ ℂ`, the higher thickenings contributing
  nothing because `H¹(E, 𝒪_E(k)) = 0` for `k ≥ 1`.
- The order of the blow-ups in the factorization is forced. Blowing up the origin of `ℂ²` and then a
  point of the exceptional curve `E₁` gives a proper modification of `ℂ²` whose exceptional locus is
  the strict transform of `E₁`, of self-intersection `−1 − 1 = −2`, and the second exceptional curve,
  of self-intersection `−1`. Only the second is the exceptional curve of a point blow-up (PP16
  Proposition 3.11 gives `−1` for it), so the route of the factorization contracts it first.
- The Hausdorff hypothesis on `S` in the factorization cannot be dropped. Glue two copies of `ℂ²` along
  `ℂ² ∖ {0}` to a two-dimensional complex manifold `S` whose two origins have no disjoint
  neighbourhoods, and let `u : S → ℂ²` be the identity on each copy. The inverse image of a compact set
  is the union of its two copies, hence compact; `u` is biholomorphic from the complement of the two
  origins onto `ℂ² ∖ {0}`; and `u` is locally biholomorphic at every point, so its exceptional locus is
  empty. But `u` is two-to-one over `0`, so it is not biholomorphic, and it is no composite of one or
  more blow-ups of points either: such a composite maps the exceptional curve of the blow-up with
  source `S` to a point, so it is not locally biholomorphic there.
- For an algebraic normal surface singularity, rationality in the sense of JetSchemesAndArcSpaces §7.4
  (`R^i g_* 𝒪 = 0` for `i > 0`) is `p_g = 0`: the `R^i` vanish for `i ≥ 2` because the fibres have
  dimension at most one, and `R¹` analytifies to the sheaf above (the exchange map of
  ComplexComparisonPartII §C0.5, an isomorphism for proper maps by ComplexComparisonPartII §C1.9).

*Needs:* ComplexKahlerGeometry §3.4 (analytic germs, singular loci); Mathlib `IsIntegrallyClosed`
(normality of the local ring); ComplexComparisonPartII §§C-1.1 and C0.1 (complex spaces and coherent
modules); ComplexComparisonPartII §C0.6 (irreducible components and normalization of reduced complex
spaces, for the independence); ComplexComparisonPartII §C0.8 (the resolution of
complex analytic germs); ComplexComparisonPartII §C1.10 (Grauert's direct image theorem);
ResolutionOfSingularitiesCharacteristicZero §7.5 (strong resolution of quasi-excellent schemes, the
algebraic input of the resolution of germs); JetSchemesAndArcSpaces §7.4 and ComplexComparisonPartII
§§C0.5 and C1.9 (for the last Check only).

### Examples

`z₀² + ⋯ + z_n²`, the cusp `x² + y³`, the node `xy`, `zᵏ`, `x²y` (non-isolated), the cone
`x³ + y³ + z³`, and the germs `x` and `x²`.

### Dependencies

§4.1 uses ComplexKahlerGeometry §3.4 and, for a Check, DonaldsonThomasTheoryDictionary §0.3. §4.2
uses §3.6, ComplexKahlerGeometry §3.4, ComplexComparisonPartII §C-1.1 and ContactGeometry §1.2. §4.3
uses DonaldsonThomasTheoryDictionary §0.3, AlgebraicTopology §7.1, AlgebraicTopologyPartII §§16.1a
and 16.1e (Whitney stratifications and Thom's first isotopy lemma, for the Thom stratifications and the
route of the independence target), ComplexKahlerGeometry §3.4 and RealAnalyticGeometry §1.0 (for the
Thom stratifications and curve selection), and Tau Ceti's atlases of regular levels and Mathlib's
diffeomorphisms (for the independence target in a chart). §4.4 uses §§4.1–4.3, Mathlib's
trivializations, circle and atlas of the unit sphere, and Tau Ceti's smooth atlases of
trivializations of a map. §4.5 uses
§4.2. §4.6 uses ComplexKahlerGeometry §3.4, Mathlib's integrally closed domains,
ComplexComparisonPartII §§C-1.1, C0.1, C0.5, C0.6, C0.8, C1.9 and C1.10 (§§C0.5 and C1.9 for a
Check; §C0.8 for the resolution of complex analytic germs and §C1.10 for Grauert's direct image
theorem), JetSchemesAndArcSpaces §7.4 (for a Check), and ResolutionOfSingularitiesCharacteristicZero
§7.5.

## Downstream consumers

The research theorems this vocabulary serves belong to roadmaps that would consume it:
- a roadmap on deformation quantization and perverse sheaves (GS26) would consume Layer 1, the
  microdifferential and WKB algebroids with their regular holonomic and simple modules;
- a roadmap on Oka theory (Kusakabe's Oka property of complements of holomorphically convex sets,
  Kus24 Theorem 1.2) would consume §§2.1–2.6, and one on non-autonomous basins (BV24 Theorem 1.1)
  §§2.7–2.8;
- a roadmap on proper holomorphic maps between bounded symmetric domains (Kim25) would consume
  §§3.1–3.5, and one on Bergman metrics of pseudoconvex domains (SX25) §§3.6–3.7;
- a roadmap on the monodromy of surface singularities (KLMM26) would consume §§4.1–4.4 and 4.6, and one
  on the Zariski multiplicity question (FdBP24) §§4.1, 4.4 and 4.5;
- a roadmap on entire curves in varieties of general type would compare its chain pseudo-distance on
  a punctured cone with the Kobayashi pseudodistance of the image in projective space, which is §3.1
  here for a projective variety.

## Scope and ownership

This roadmap owns the definitions of Layers 1–4 above at the generality stated there, the elementary
facts and Checks attached to them, and the existence and independence theorems each section lists as
targets. It also owns the supporting notions its definitions need: holomorphic differential
operators on a complex manifold with their twists and half-twists (§1.1), whose algebraic
counterpart is ComplexComparisonPartII §C5.1, the operators of
SpringerResolutionAndCharacteristicCycles §8.1; Legendrian subvarieties of a complex contact
manifold and their homogeneous lifts (§1.2); algebroids in the sense of Kashiwara–Schapira (§1.5),
stacks of linear categories rather than the ∞-categorical stacks of EnhancedDerivedSheaves; the
complex tangent space and Levi form of a real hypersurface in a complex manifold (§3.6); and the tools
of local analytic geometry that the routes of Layer 4 rest on, in the form those routes use: Thom
stratifications of a holomorphic germ and the real curve selection lemma for sets semianalytic at a
point (§4.3), and the factorization of proper modifications of two-dimensional complex manifolds with
Hausdorff underlying spaces and compact exceptional locus into blow-ups of points (§4.6).

What it leaves to other roadmaps:
- holomorphic vector fields on complex manifolds and reduced complex spaces, with their Lie algebra
  and its compact-open topology, holomorphic submersions of complex spaces and vertical fields are
  ComplexComparisonPartII §C-1.6;
- the Milnor fibre `MF_x(f)` itself is DonaldsonThomasTheoryDictionary §0.3; §4.3 adds the targets the
  papers use and does not define it again;
- complex contact manifolds and the complex symplectization are WrappedFukayaCategoriesDictionary §10.3,
  which has `P*X` only as a Check; microsupport and microsheaves are its Layers 9–10;
- algebraic differential operators, with their order filtration and their analytic comparison, are
  ComplexComparisonPartII §C5.1; good filtrations, characteristic varieties and holonomic and regular
  holonomic `D`-modules are SpringerResolutionAndCharacteristicCycles §§8.1–8.6, 9.4 and 9.7;
  the Kashiwara–Malgrange filtration is MixedHodgeModulesAndIrregularHodgeTheory §4.2;
- symmetric cones are EuclideanJordanAlgebras Layer 3; Hermitian symmetric domains of Shimura data and
  their bounded realizations are ShimuraVarieties §P.2; the ball, its models and its biholomorphisms are
  BallQuotientsAndComplexHyperbolicLattices §§1.3 and 2.1;
- the Poincaré distance and Schwarz–Pick are Completed/ConformalMapping Layer 2, realized in Tau Ceti;
  Stein manifolds and Oka–Weil approximation are SteinFunctionAlgebras §0.2 and RealAnalyticGeometry
  §3.1;
- the real counterparts of §1.2 are ContactGeometry §§4.1 and 5.3 (the real symplectization, real
  one-jet spaces and Legendrians) and CotangentLagrangian §1.2 (the real Liouville form); conic sheaves
  and microfunctions on the cotangent bundle of a real-analytic manifold are Hyperfunctions Layer 3a;
  Riemannian symmetric spaces are RealSemisimpleLieGroups Layer 5; complex Morse theory is
  AffineMorseLefschetz;
- Whitney stratifications with condition (b), and Thom's first isotopy lemma, are AlgebraicTopologyPartII
  §§16.1a and 16.1e; semianalytic sets and their local normal decomposition are RealAnalyticGeometry
  §§1.0–1.0a, whose semianalytic presentations Tau Ceti realizes (`TauCeti.SemianalyticAt`);
- Bergman spaces and Bergman kernels are SingularHermitianMetricsAndL2Methods §3.6;
- rational singularities of algebraic varieties are JetSchemesAndArcSpaces §7.4; algebraic Milnor fibres
  and nearby cycles are LefschetzPencilsAndVanishingCycles §0.5; Milnor numbers of tame polynomials are
  AlgebraicTopologyPartII §§4.1–4.2;
- the coherence of higher direct images under proper holomorphic maps (Grauert's direct image
  theorem) is ComplexComparisonPartII §C1.10, and the resolution of complex analytic germs is
  ComplexComparisonPartII §C0.8, which rests on the resolution of quasi-excellent schemes of
  ResolutionOfSingularitiesCharacteristicZero §7.5.

This roadmap does not treat: quantized contact transformations beyond their definition and local
existence; the structure of modules regular along a Legendrian and microlocal Riemann–Hilbert (GS26
Theorems 3.10 and 3.16); the Andersén–Lempert theorem and the Oka principles, among them Gromov's
theorem that elliptic manifolds are Oka and Kusakabe's characterization by convex ellipticity (Kus24
Definitions 2.1–2.2 and Theorem 2.3); the volume density property; the classification of bounded
symmetric domains (MilSVI Theorem 1.25, used only in a Check of §3.3) and the root-theoretic description
of tube type; the theorems of Catlin and D'Angelo on finite type; Milnor's bouquet theorem and Milnor
numbers; and the geometric genus of singularities of dimension greater than two.

## Exact supplier contracts

### From Mathlib

- `VectorField.mlieBracket` (brackets of vector fields, Conventions 6; §§3.6 and 3.7).
- `ContinuousMap.compactOpen` (the compact-open topology; §2.5).
- `IsMIntegralCurve` (integral curves; uniqueness of flows in §2.1).
- `MDifferentiableOn` and `TopologicalSpace.Opens` (holomorphic discs in a complex manifold, and the
  polydisc as an open subset of `ℂⁿ`; §3.1; the Milnor balls as open subsets of `ℂⁿ⁺¹`, §4.3).
- `Complex.UnitDisc` (the disc of §3.2).
- `ConvexCone` (the cones of §3.4).
- `ContinuousMap`, `Subalgebra.SeparatesPoints` and `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`
  (algebras of continuous functions separating points, and the maximum modulus principle in §3.5).
- `AnalyticAt` and `Homeomorph` (holomorphic germs and the homeomorphism of the conic structure;
  §§4.2–4.3).
- `Differentiable.apply_eq_apply_of_bounded` (Liouville's theorem; Checks of §§2.2, 2.4, 2.5).
- `Filter.Tendsto` (§2.7).
- `Bundle.Trivialization` (local triviality in §4.4).
- `Circle` and `EuclideanSpace.instChartedSpaceSphere` (the unit circle and the smooth atlas of the
  unit sphere, the base and the total space of Milnor's form in §4.4).
- `Diffeomorph` (diffeomorphisms of manifolds, for the independence of the Milnor fibre in §4.3).
- `CategoryTheory.Pseudofunctor.IsStack` (the stack condition in §1.5).
- `IsIntegrallyClosed` and `IsDomain` (normal local rings in §4.6).
- `SheafOfModules.IsFiniteType` and `SheafOfModules.IsFinitePresentation` (locally finitely generated
  and locally finitely presented modules over a sheaf of rings, Conventions 11; §§1.4 and 1.7).

### From Tau Ceti

- `TauCeti.holomorphicStructureSheaf` (the sheaf `𝒪_X`, Conventions 1; §1.1).
- `TauCeti.ComplexAnalyticSpace` and `TauCeti.ComplexAnalyticSpace.ofManifold` (complex spaces,
  Conventions 2; §3.1).
- `TauCeti.IsCompleteVectorField` (completeness of real flows, compared in §2.1).
- `lieExp` (the exponential map of a real Lie group, for a Check of §2.3).
- `TauCeti.IsPolynomiallyConvex` (polynomial convexity, for the Checks of §2.5).
- `TauCeti.hyperbolicDist` and `TauCeti.hyperbolicDist_map_le` (the Poincaré distance and
  Schwarz–Pick, Conventions 7; §3.1).
- `TauCeti.leviForm` and `TauCeti.manifoldLeviForm` (the complex Hessian in a chart and on a complex
  manifold, §3.6).
- `TauCeti.FiniteCWType` and `TauCeti.eulerChar` (spaces of finite CW type and their Euler
  characteristics, §4.3).
- `TauCeti.SemianalyticAt` (sets semianalytic at a point, for curve selection in §4.3).
- `TauCeti.IsRegularValue` and `TauCeti.regularLevelChartedSpace` (regular values, and the smooth
  atlas of a regular level `f⁻¹(c)` of a map `f` that is `C¹` along it, modelled on `Fin m → ℝ` for
  `m` the difference of the dimensions; the smooth structure of the Milnor fibre in §4.3).
- `TauCeti.MapFiber.Atlas` and `TauCeti.MapFiber.Atlas.IsContMDiff` (an atlas of trivializations of a
  map `P → B` with fibre `F`, and the condition that each of them is a `C^k` diffeomorphism from an
  open set of `P` onto an open set of `B × F`; smooth local triviality in §4.4).
- `Module.IsCoherent` and `TauCeti.IsCoherentRing` (coherent modules and coherent rings, the
  ring-level form of Conventions 11).

### From TauCetiRoadmap.ComplexManifolds

§1.1 (the underlying real manifold; §2.1), §§7.1, 7.3 and 7.5 (holomorphic vector bundles, line bundles,
the holomorphic cotangent and canonical bundles; §§1.1, 1.2, 2.3).

### From TauCetiRoadmap.ComplexKahlerGeometry

§1.2 (holomorphic submanifolds and the implicit function theorem; §§1.2 and 4.5), §4.1 (sheaves of holomorphic sections; §1.1), §1.3 (the
eigenbundles of the complexified tangent bundle; §3.6), §3.4 (analytic germs, dimension, singular loci
and reduced analytic subsets; Layer 4, among them the complex analytic closures and frontiers of the
strata of the Thom stratifications of §4.3).

### From TauCetiRoadmap.ComplexComparisonPartII

§C-1.1 (complex spaces as local models; §§4.2 and 4.6), §C-1.3 (analytification; Checks of
§§1.1–1.2), §C-1.6 (holomorphic vector fields on complex manifolds and on reduced complex spaces, the
Lie algebra `𝔛_𝒪(Y)` with its topology, holomorphic submersions of reduced complex spaces in
local-product form and their vertical fields, which form a closed Lie subalgebra; §§2.1, 2.2 and 2.6),
§C0.1 (coherent modules; §§1.7, 4.6), §C0.5 (the exchange map for higher direct images; a Check of
§4.6), §C0.6 (global irreducible components and the finite analytic normalization of reduced complex
spaces; the independence of the geometric genus in §4.6), §C0.8 (every germ of a reduced complex
space has a representative with a resolution whose source has Hausdorff underlying space, a composite
of finitely many blow-ups along closed complex submanifolds over the singular locus; the existence of
resolutions in §4.6), §C1.9 (the invertibility of that exchange map for proper morphisms,
`properSchemeGagaPushforward`; the Check of §4.6), §C1.10 (Grauert's direct image theorem: for a
proper holomorphic map of complex spaces with Hausdorff underlying spaces and a coherent module `F`,
every `R^q f_* F` is coherent; the finiteness of the geometric genus in §4.6) and §C5.1 (the
order-filtered sheaf of algebraic differential operators and its analytic comparison; the comparison
in §1.1).

### From TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero

§7.5 (strong non-embedded resolution of generically reduced noetherian quasi-excellent `ℚ`-schemes by
blow-ups in regular centres over the singular locus; the algebraic input of the resolution of complex
analytic germs of ComplexComparisonPartII §C0.8, used in §4.6).

### From TauCetiRoadmap.WrappedFukayaCategoriesDictionary

§10.3: complex contact manifolds of dimension `2n − 1` with a maximally non-integrable holomorphic
hyperplane field, and their complex symplectizations `(TV/H)^∨ ∖ 0` (§§1.2, 1.6).

### From TauCetiRoadmap.DonaldsonThomasTheoryDictionary

§0.3: the Milnor fibre `MF_f(x) = B_ε(x) ∩ f⁻¹(c + δ)` of a holomorphic function on a complex manifold,
with the independence of its homotopy type (§4.3), and the local constancy of a holomorphic function
on its reduced critical locus (a Check of §4.1, and the absence of critical points off the fibre
through the point in the Thom stratifications of §4.3).

### From TauCetiRoadmap.SpringerResolutionAndCharacteristicCycles

§8.1 (coherent modules over the algebraic differential operators, which it takes from
ComplexComparisonPartII §C5.1; the comparisons in §§1.1 and 1.7), §8.5 (the characteristic
variety; the comparison in §1.7), §9.4 (holonomic `D`-modules; the comparison in §1.7) and §9.7
(regular holonomic `D`-modules; a Check of §1.7).

### From TauCetiRoadmap.SchemeAndStackFoundations

§5.4 (projective bundles `ℙ(E) = Proj Sym(E^∨)`; a Check of §1.2).

### From TauCetiRoadmap.RealAnalyticGeometry

§3.1 (Oka–Weil approximation on Stein manifolds, for `O(X)`-convex compact sets; §§2.5–2.6), §1.0
(semianalytic sets at a point, their Boolean operations and analytic preimages; curve selection and
its use in §4.3).

### From TauCetiRoadmap.BallQuotientsAndComplexHyperbolicLattices

§2.1 (H. Cartan's uniqueness theorem for bounded domains and the biholomorphisms of the ball; §§3.2–3.3).

### From TauCetiRoadmap.ContactGeometry

§1.2 (contact structures as hyperplane fields with local contact forms; §4.2).

### From TauCetiRoadmap.AlgebraicTopology

§7.1 (the Euler characteristic of a space of finite CW type, Tau Ceti `TauCeti.eulerChar`; §4.3).

### From TauCetiRoadmap.AlgebraicTopologyPartII

§16.1a (Whitney stratifications of a closed subset of a smooth manifold with condition (b), the
convergence of tangent spaces, and its first Check, that an open stratum satisfies (b) over every stratum
below it; the Thom stratifications of §4.3 and the two-stratum sets of its route) and §16.1e (Thom's
first isotopy lemma in its embedded form: a smooth map proper on a closed Whitney stratified subset and
a submersion on every stratum is locally trivial by stratum-preserving homeomorphisms that restrict
to diffeomorphisms on each stratum; the route of the independence of the Milnor fibre in §4.3).

### From TauCetiRoadmap.JetSchemesAndArcSpaces

§7.4 (rational singularities of algebraic varieties; a Check of §4.6).

## References

- **GS26** Sam Gunningham, Pavel Safronov, *Deformation quantization and perverse sheaves*, Duke Math.
  J. 175 (2026), no. 6; arXiv:2312.07595v3, cited in its arXiv numbering.
- **Kus24** Yuta Kusakabe, *Oka properties of complements of holomorphically convex sets*, Ann. of Math.
  199 (2024), no. 2; arXiv:2005.08247v2.
- **Kim25** Sung-Yeon Kim, *Rationality of proper holomorphic maps between bounded symmetric domains of
  type one*, Duke Math. J. 174 (2025), no. 8; arXiv:2305.01875v1 ("of the first kind").
- **KLMM26** Hokuto Konno, Jianfeng Lin, Anubhav Mukherjee, Juan Muñoz-Echániz, *On four-dimensional
  Dehn twists and Milnor fibrations*, Duke Math. J. 175 (2026), no. 17; arXiv:2409.11961v1.
- **BV24** Sayani Bera, Kaushal Verma, *Uniform non-autonomous basins of attraction*, Invent. Math. 238
  (2024), no. 3; arXiv:2211.15169v4.
- **SX25** Nikhil Savale, Ming Xiao, *Kähler–Einstein Bergman metrics on pseudoconvex domains of
  dimension two*, Duke Math. J. 174 (2025), no. 9; arXiv:2309.10595v2.
- **FKW24** Benson Farb, Mark Kisin, Jesse Wolfson, *Essential dimension via prismatic cohomology*, Duke
  Math. J. 173 (2024), no. 15; arXiv:2110.05534v2.
- **FT24** Soheyla Feyzbakhsh, Richard P. Thomas, *Rank r DT theory from rank 0*, Duke Math. J. 173
  (2024), no. 11; arXiv:2103.02915v3.
- **FdBP24** Javier Fernández de Bobadilla, Tomasz Pełka, *Symplectic monodromy at radius zero and
  equimultiplicity of μ-constant families*, Ann. of Math. 200 (2024), no. 1; arXiv:2204.07007v5.
- **PS04** Pietro Polesello, Pierre Schapira, *Stacks of quantization-deformation modules on complex
  symplectic manifolds*, Int. Math. Res. Not. 2004, no. 49; arXiv:math/0305171v2.
- **KS12** Masaki Kashiwara, Pierre Schapira, *Deformation quantization modules*, Astérisque 345
  (2012); arXiv:1003.3304v3.
- **KV14** Masaki Kashiwara, Kari Vilonen, *Microdifferential systems and the codimension-three
  conjecture*, Ann. of Math. (2) 180 (2014), no. 2, 573–620; arXiv:1209.5124v3, cited in its arXiv
  numbering.
- **SKK73** Mikio Sato, Takahiro Kawai, Masaki Kashiwara, *Microfunctions and pseudo-differential
  equations*, Hyperfunctions and Pseudo-Differential Equations (Katata, 1971), Lecture Notes in Math.
  287, Springer (1973), 265–529 (cited by its locator).
- **DS07** Andrea D'Agnolo, Pierre Schapira, *Quantization of complex Lagrangian submanifolds*, Adv.
  Math. 213 (2007); arXiv:math/0506064v2.
- **FL11** Franc Forstnerič, Finnur Lárusson, *Survey of Oka theory*, New York J. Math. 17a (2011);
  arXiv:1009.1934v3.
- **FK22** Franc Forstnerič, Frank Kutzschebauch, *The first thirty years of Andersén–Lempert theory*,
  Anal. Math. 48 (2022); arXiv:2111.08802v2.
- **AAF16** Alberto Abbondandolo, Leandro Arosio, John Erik Fornæss, Pietro Majer, Han Peters, Jasmin
  Raissy, Liz Vivas, *A survey on non-autonomous basins in several complex variables*,
  arXiv:1311.3835v2.
- **Dem20** Jean-Pierre Demailly, *Recent results on the Kobayashi and Green–Griffiths–Lang
  conjectures*, arXiv:1801.04765v2.
- **MilSVI** James S. Milne, *Introduction to Shimura varieties*, author's notes (2017).
- **CJ21** Yun Sung Choi, Mingu Jung, *Boundaries for Gelfand transform images of Banach algebras of
  holomorphic functions*, arXiv:2110.07196.
- **BG77** Thomas Bloom, Ian Graham, *On type conditions for generic real submanifolds of ℂⁿ*, Invent.
  Math. 40 (1977), 217–243 (cited by its locator).
- **Sea19** José Seade, *On Milnor's fibration theorem and its offspring after 50 years*, Bull. Amer.
  Math. Soc. 56 (2019); arXiv:1810.08673v1.
- **PP16** Patrick Popescu-Pampu, *Complex singularities and contact topology*, Winter Braids Lect.
  Notes 3 (2016), Exp. no. III.
- **CNPP06** Clément Caubel, András Némethi, Patrick Popescu-Pampu, *Milnor open books and Milnor
  fillable contact 3-manifolds*, Topology 45 (2006); arXiv:math/0409160v2.
- **HL73** Helmut A. Hamm, Lê Dũng Tráng, *Un théorème de Zariski du type de Lefschetz*, Ann. Sci. École
  Norm. Sup. (4) 6 (1973), 317–366: good stratifications, Definition (1.1.3), Example (1.1.4) and
  Theorem (1.2.1), printed pp. 321–324; the curve selection lemma, Lemma (1.3.3), printed p. 325.
- **BM88** Edward Bierstone, Pierre D. Milman, *Semianalytic and subanalytic sets*, Publ. Math. IHÉS 67
  (1988), 5–42: Lemma 6.3, printed p. 33.
- **SY25** Shu Shen, Jianqing Yu, *Grauert's direct image theorem via superconnections and
  desingularizations*, arXiv:2511.12211v1.
- **GR84** Hans Grauert, Reinhold Remmert, *Coherent analytic sheaves*, Grundlehren 265, Springer
  (1984) (cited by its locator).
