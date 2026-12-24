# Roadmap: divisor classes on surfaces over finite fields, part II: Picard functors of pointed varieties and Jacobian retracts

**Summary.** The result this part serves is the finiteness of the Tate–Shafarevich group `Ш(A/K)`,
with the rank and leading-coefficient formula of Birch and Swinnerton-Dyer, for every abelian variety
`A` over a global function field `K`, which DivisorClassesOnSurfacesOverFiniteFields states given named
inputs; it is reached through the planned DivisorClassesOnSurfacesOverFiniteFieldsPartIII, which is to
derive the finiteness of one primary part of `Ш(A/K)`, one of the two inputs of the last step of the
formal route to that formula, from the Brauer group of a surface and the Jacobian retracts built here. This part
builds, over an arbitrary field `k`, the Picard functor of a pointed variety, the group that represents
it, its tangent space, and the retractions of an abelian variety through the Picard group of a curve.

The objects are a variety `X` over `k` with a rational point `x`, and for every `k`-scheme `T` the group
`Pic⁰_x(T)` of line-bundle classes on `X × T` that vanish along `{x} × T` and are algebraically trivial
on every geometric fibre, algebraic triviality meaning one connected family with two rational end
points. A commutative group scheme `D` over `k` with a class `P` on `X × D` *represents* `(X, x)` when
`P` lies in `Pic⁰_x(D)`, respects the group law, and pulls back to every element of every `Pic⁰_x(T)`
along exactly one morphism `T → D`. The headline theorems are these.

- *Representability and tangent space.* If `X` is projective, smooth and geometrically connected over
  `k` and `x ∈ X(k)`, the identity component of the Picard scheme of `X`, with the restricted universal
  class, represents `(X, x)`, and it is projective and geometrically connected over `k`; for every
  variety with a rational point and every group `D` representing it, the tangent space of `D` at the
  origin is `H¹(X, O_X)`, naturally in pointed maps.
- *Abelian quotients and splitting.* Every proper, geometrically connected commutative group scheme
  over `k` is projective and maps onto an abelian variety by a finite, flat, surjective and universally
  injective homomorphism; a finite homomorphism `f : D → A` between two such groups has a homomorphism
  `r : A → D` with `r ∘ f = n·1_D` for some integer `n ≠ 0`.
- *Jacobian retracts.* For every abelian variety `A` over `k` there are a smooth projective geometrically
  connected curve `C` over `k` with a rational point and an integer `n ≠ 0` such that, for every field `K`
  over `k`, additive maps `A(K) → Pic(C_K) → A(K)` compose to multiplication by `n` and commute with
  every endomorphism of `K` over `k`. Over an infinite field the curve is cut out by hypersurface
  sections through a point; over a finite field Poonen's Bertini theorem gives them.

It rests on the Picard scheme of a proper variety in AlgebraicModuliForArithmeticGeometryPartII, which
proves properness of its identity component for smooth `X` and one-family algebraic triviality; on group
schemes over a field in GroupSchemesOverABase, which proves the abelian quotient of a proper group scheme
by a power of Frobenius; on Jacobians and dual abelian varieties in JacobianChallenge; and on Bertini's
theorem in SchemeAndStackFoundations and NeronModelsAndSemistableAbelianVarieties, which prove
hypersurface sections through a rational point, over finite fields too, and pointed curve sections with
finite restriction of Picard varieties.

Layer 1 below defines the representing predicate and derives its formal consequences; Layer 2 proves
representability, computes the tangent space and the degree-zero classes of a pointed curve; Layer 3
proves the abelian quotient and splitting theorems, the finite curve sections and the point-level
statements on Jacobian retracts, torsion classes and projectors, over every field.

## Conventions

- **Fields, schemes, universes.** `k` and `K` are fields and all schemes lie in one universe; the formal
  library OAI26lib works in universe `0`, so its statements are the case of that universe. A *variety*
  over `k` is a scheme separated and of finite type over `k`; `X × T` is `X ×_k T` and `X_K` the base
  change to a field `K` over `k`. A *rational point* is a section of the structure morphism. For a field
  `K` and a `K`-point `i : Spec K → Spec k`, `X′` denotes the base change of `X` along `i`.
- **Schemes over `k` in Lean.** A `k`-scheme is an object of Mathlib's `Over (Spec k)`, whose cartesian
  monoidal structure is the fibre product over `Spec k`: `X ⊗ T` has underlying scheme `X ×_k T`, a
  rational point is a morphism from the unit `Spec k`, and `X ◁ f` is `1 × f`.
- **Projectivity.** A `k`-scheme is *projective* when it is a closed subscheme of a projective space over
  `k`: Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective` of the structure morphism, which is the
  projectivity of a morphism of DivisorClassesOnSurfacesOverFiniteFields §10.1 for the target `Spec k`.
  Smooth, proper, flat, finite, universally injective and geometrically connected are Mathlib's.
- **Group schemes.** A *commutative group scheme over `k`* is a commutative group object of `k`-schemes
  (Mathlib `CategoryTheory.GrpObj` with `CategoryTheory.IsCommMonObj`) whose underlying scheme is a
  variety; the hypotheses of each statement say which finiteness it uses. Homomorphisms are morphisms of
  group objects (Mathlib `CategoryTheory.IsMonHom`), equivalently maps of points natural in ring maps and
  additive. The points of `G` with values in a `k`-scheme `T` form a group under the group law of `G`,
  written additively in the prose and multiplicatively in Lean; `n·1_G` is multiplication by the integer
  `n`.
- **Line classes, cohomology, degree.** `Pic X` is Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass`
  of `X`, written additively in the prose and multiplicatively in Lean, with pullback `f^*`. `Hⁱ(X, F)` is
  the cohomology of quasi-coherent modules of SchemeAndStackFoundations §2.6, Tau Ceti's
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, a `k`-vector space for `X` over `k`; `O_X` is
  the trivial line bundle. `h¹(X, O_X)` is the dimension of `H¹(X, O_X)`, read as `0` when it is
  infinite, as `Module.finrank` reads it. The degree of a line class on a proper curve over `k` is
  `χ(L) − χ(O_X)`, Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree` of JacobianChallenge
  §A.3.
- **Numbering.** Sections are numbered consecutively across the layers: Layer 1 holds §§1.1–1.2,
  Layer 2 §§2.3–2.5 and Layer 3 §§3.6–3.9.
- **Routes.** Every route of §§1.1–3.9 is complete from Mathlib, the pinned Tau Ceti, the cited sections
  of other roadmaps, and earlier sections; none is an outline. The formal library OAI26lib proves the
  statements corresponding to §§1.1–3.8, with §2.5 (c) in place of (c′), for its own line classes,
  cohomology and degree (§1.1); §2.5 (c′) and §3.9 are not in it, its statements of the Jacobian
  retracts and projectors of §3.8 (a) and (c) assuming an infinite field. The section on provenance
  below records where.

## Layer 1: Pointed varieties, neutral families and the representing predicate

### 1.1 Points, commutative group schemes, Lie algebras and line classes

An `R`-point of a `k`-scheme `S` is a morphism `Spec R → S` of `k`-schemes; for a ring map `i : k → R`,
`pointOver` is `Spec R` as a `k`-scheme through `Spec i`, so that the points of `G` over `i` are the
morphisms from `pointOver` of `i` to `G`. For a field `K`, a `K`-point `i` of `Spec k` and a ring
endomorphism `σ` of `K` with `σ ∘ i = i`, define the *transport* `G(σ) : G(i) → G(i)`,
`a ↦ a ∘ Spec σ` (`transport`), and let `σ` act on `Pic X′` by pullback along the endomorphism
`id_X × Spec σ` of `X′` (`baseChangeEndo`), which exists because `Spec i ∘ Spec σ = Spec i`. Call `G`
*good* when it is smooth and geometrically connected over `k`, and an *abelian variety* when it is good
and projective.

The *Lie algebra* `Lie(G)` is the tangent space of FunctorOfPoints §5.1 of the functor of points of `G`
(Tau Ceti `TauCeti.CommAlgCat.pointsFunctor`) at the origin, Tau Ceti's
`TauCeti.FunctorOfPoints.tangentSpace`: the kernel of the reduction `G(k[ε]) → G(k)`, `ε² = 0`, with
`a ∈ k` acting through the endomorphism `ε ↦ aε` of `k[ε]`. In Lean, `dualNumberPoint` is `Spec k[ε]` as
a `k`-scheme, `reduction` restricts a `k[ε]`-point to the closed point, and `lieScalar` is the action
of `a`.

- `Lie(G)` is a `k`-vector space, a homomorphism `f : G → H` induces a `k`-linear `Lie(f)`,
  functorially, and `Lie(G)` is the Zariski tangent space of `G` at its rational origin: FunctorOfPoints
  §5.1 for the functor of points of `G`, which is locally representable (FunctorOfPoints §4.4), with
  its module structure, its linear differential (Tau Ceti `TauCeti.FunctorOfPoints.tangentMapLinear`)
  and its comparison with the Zariski tangent space at a rational point (KLE05, Theorem 5.11 and its
  proof, (5.11.1), p. 42).
- The addition of FunctorOfPoints §5.1 on `Lie(G)` is the group law of `G`: for `v`, `w` in the kernel of
  the reduction, the point of `G(k[ε₁, ε₂])` lying over `v` and over `w` is the product of their images
  under `ε ↦ ε₁` and `ε ↦ ε₂`, because the group law restricts to the identity on `G × {0}` and on
  `{0} × G`, and `ε₁, ε₂ ↦ ε` sends it to `v·w` (KLE05, Theorem 5.11 and its proof, (5.11.2),
  pp. 42–43). So `Lie(G)` is a group under the group law of `G`, with the scalar action `lieScalar`.
  For affine `G` this is Tau Ceti's `TauCeti.derivationMulEquivTangentKer`, stated for the Hopf
  algebra of `G`; the abelian varieties and proper groups of this roadmap are not affine.
- For an abelian variety `A`, `Lie(A)` is Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace`,
  the Zariski tangent space at the origin, of dimension `dim A`
  (`TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim`).
- The abelian varieties are Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety` (proper geometrically
  integral group schemes): projectivity is JacobianChallenge §E.2, a smooth geometrically connected
  group scheme with its origin is geometrically integral (`TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section`),
  and commutativity is Mathlib's `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`.

The formal library OAI26lib works with objects of its own: its line classes are subsheaves of the sheaf
of families of stalk elements, locally the multiples of one unit family, modulo the principal ones; its
cohomology is that of its own Godement resolution; its degree is `χ(L) − χ(O_X)` in that cohomology.
What would identify them with the objects above: the sections of such a line over each open form an
invertible `O_X`-module, every invertible module arises so, two lines give isomorphic modules exactly
when they differ by a global unit family, and the map is additive and commutes with pullback; and an
equivalence between the library's sheaves of abelian groups on the Zariski site and the usual ones,
respecting global sections, `O_X`, `k`-linearity and pullback, for the cohomology. The library proves a
comparison of its cohomology of a sheaf of modules with Mathlib's `CategoryTheory.Sheaf.H` of the
underlying abelian sheaf on the Zariski site, natural in maps of its abelian sheaves. The statements
below are made on the objects above; no statement of this roadmap asserts the identification.

*Needs:* JacobianChallenge §§A.1, A.3 and E.2; SchemeAndStackFoundations §2.6; FunctorOfPoints §§4.4
and 5.1; Tau Ceti `TauCeti.FunctorOfPoints.tangentSpace`, `TauCeti.FunctorOfPoints.tangentMapLinear`,
`TauCeti.CommAlgCat.pointsFunctor`, `TauCeti.AlgebraicGeometry.LineBundleClass`,
`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree`, `TauCeti.AlgebraicGeometry.AbelianVariety`,
`TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace`,
`TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim`,
`TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section`, `TauCeti.AlgebraicGeometry.IsProjective`;
Mathlib `CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`,
`AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral`, `DualNumber`.

**Checks.**

- For `X = Spec k`, `Pic X = 0` and `H¹(X, O_X) = 0`; `Lie(Spec k) = 0`.
- `Lie(𝔾_m)` is `{1 + bε}` with `(1 + bε)(1 + b′ε) = 1 + (b + b′)ε` and `a` acting by
  `1 + bε ↦ 1 + abε`, so `Lie(𝔾_m) ≅ k`; a scalar `a ≠ 0` with `a² ≠ 1`, such as `a = 2` in
  characteristic different from `2` and `3`, multiplies `b` by `a`, not by `a⁻¹`, which pins the direction
  of the scalar action.
- `Lie(μ_p) = k` over a field of characteristic `p`, since `(1 + bε)^p = 1` for every `b`, although
  `μ_p(k̄) = 1`: a definition of `Lie` through points or through the reduced subgroup would give `0`.
- *Direction of the action of `σ`.* For an elliptic curve `E` over `k` with origin `O`, a field `K`
  over `k`, an automorphism `σ` of `K` over `k` and `P ∈ E(K)` with coordinates `(x₀, y₀)`, the transport
  `E(σ)` sends `P` to the point with coordinates `(σx₀, σy₀)`, and pullback along `id × Spec σ` sends
  `O([P] − [O])` to `O([σP] − [O])`, the ideal `(x − x₀, y − y₀)` pulling back to `(x − σx₀, y − σy₀)`; so
  `P ↦ O([P] − [O])` commutes with `σ`. Pushforward of classes, or `σ⁻¹` on points, would intertwine `σ`
  with `σ⁻¹`.

### 1.2 Neutral and based families and the representing predicate

Let `X` be a variety over `k` with a rational point `x`.

(a) *Families.* A family over a `k`-scheme `T` (no finiteness asked of `T`) is a class in `Pic(X × T)`;
a `k`-morphism `f : T′ → T` pulls it back by `1 × f`. A class `L ∈ Pic X` is *algebraically trivial*
(`IsAlgebraicallyTrivial`) if there are a connected variety `T` over `k`, `F ∈ Pic(X × T)` and rational
points `s, t` of `T` with `F|_(X×{s}) = L` and `F|_(X×{t}) = 0`: one family with rational end points, the
one-step form of algebraic equivalence (KLE05, Definition 5.9, p. 41). A class `L ∈ Pic(X × T)` is
*neutral* (`IsNeutral`) if, for every algebraically closed field `K` and every morphism `t : Spec K → T`,
with `i` the `K`-point `Spec K → T → Spec k`, the pullback of `L` to `X′` along `t` is algebraically
trivial over `K`; it is *based* (`IsBased`) if its pullback along `T → X × T`, `τ ↦ (x, τ)`, is `0` in
`Pic T`. Neutral based classes form a subgroup `Pic⁰_x(T)`, functorial in `T`. JacobianChallengePartII
§4.1 defines, for a projective flat `Y → S`, the subgroup `Pic⁰(Y/S)` of `Pic(Y)` by chains of families on
the geometric fibres; for `X` projective with `H⁰(X, O_X) = k`, the neutral classes on `X × T` are the
elements of `Pic⁰(X × T/T)` (§2.3). For a commutative group
scheme `B` over `k`, `Q ∈ Pic(X × B)` is *primitive* (`IsPrimitive`) if
`(1 × m)^*Q = (1 × pr₁)^*Q + (1 × pr₂)^*Q` on `X × B × B`, `m` the group law.

(b) *Representing.* For a commutative group scheme `D` over `k` and `P ∈ Pic(X × D)`, `D` *represents
`(X, x)` with family `P`* (`Represents`) if `P` is neutral, based and primitive and, for every `k`-scheme
`T` and every neutral based `L ∈ Pic(X × T)`, there is exactly one `k`-morphism `f : T → D` with
`(1 × f)^*P = L`. For abelian varieties `A`, `D` over `k`, `D` is *dual to `A` with Poincaré class `P`*
if `D` represents `(A, 0)` with family `P`.

(c) Prove, for `D` representing `(X, x)` with family `P`:

- (i) `f ↦ (1 × f)^*P` is a group isomorphism `D(T) ≅ Pic⁰_x(T)`, natural in `T`;
- (ii) a neutral, based, primitive `Q ∈ Pic(X × B)` is `(1 × g)^*P` for exactly one homomorphism
  `g : B → D`;
- (iii) if `E` represents `(Y, y)` with family `Q` and `u : Y → X` has `u(y) = x`, some homomorphism
  `g : D → E` is compatible with `u`: `(1 × g)^*Q = (u × 1)^*P` on `Y × D`;
- (iv) two representing pairs for `(X, x)` are isomorphic by a unique isomorphism matching the families;
- (v) representing is preserved by base change along every field extension `K/k`: `D_K` represents
  `(X_K, x_K)` with family `P_K`;
- (vi) for every field `K` and `K`-point `i` of `Spec k`, the evaluation `D(i) → Pic X′`, `a ↦` the
  pullback of `P` along `a`, is injective, commutes with the transports `D(σ)` and the action of `σ` on
  `Pic X′` (§1.1), and, for `K` algebraically closed, has as image the algebraically trivial classes;
- (vii) over an algebraically closed field the algebraically trivial classes form a subgroup; over every
  field a family over a geometrically connected variety that vanishes at one rational point is neutral.

(d) *Comparison with the statement-file forms of DivisorClassesOnSurfacesOverFiniteFields Layer 10.*
For an abelian variety `A` over a global function field `K` and the Picard packages of
DivisorClassesOnSurfacesOverFiniteFields §10.1, the `0`-families on `A × T` of
DivisorClassesOnSurfacesOverFiniteFields §10.4 are the neutral classes based at `0`, and its `Dual(D, L)`
is "`D` is dual to `A` with Poincaré class `L`".

The API of the definitions:

- `Pic⁰_x(T)` is a subgroup: a family for `L` over `T` and one for `L′` over `T′` give the external
  product over `T × T′`, connected because both factors are connected with rational points, hence
  geometrically connected (`TauCeti.geometricallyConnected_of_section`), and a product of a
  geometrically connected scheme with a connected one is connected (Mathlib's instance on fibre products
  beside `AlgebraicGeometry.GeometricallyConnected.connectedSpace`); inverses use the inverse family.
- When `X` is proper, geometrically connected and geometrically reduced, `H⁰(X_T, O) = O(T)` for every
  `T`, and the based classes on `X × T` are the classes of line bundles rigidified along `{x} × T`
  (AlgebraicModuliForArithmeticGeometry §7.6.1a, `sectionPicardSplit`): `Pic⁰_x` is a subfunctor of Tau
  Ceti's `TauCeti.AlgebraicGeometry.rigidifiedPicardFunctor` of `X → Spec k` with the section `x`.
- Based, neutral and primitive classes are stable under pullback along `1 × f` and under sums.
- The predicate `Represents` makes sense for every group scheme `D` over `k`, and a group scheme that
  represents `(X, x)` is commutative: the bijections `D(T) → Pic⁰_x(T)` of (c) (i) are homomorphisms by
  primitivity of `P` alone, and the groups `Pic⁰_x(T)` are commutative, so the group law of `D` is
  commutative on points with values in every `T`, hence commutative (Yoneda). The predicate stated
  for every group scheme is therefore the one of (b).

Route for (c). (i) is (b), additivity coming from primitivity:
`(1 × (f + f′))^*P = (1 × (f, f′))^*(1 × m)^*P = (1 × f)^*P + (1 × f′)^*P`. (ii) By (b) there is exactly
one morphism `g` with `(1 × g)^*P = Q`; primitivity of `P` and of `Q` and uniqueness in (b) give
`g ∘ m = m ∘ (g × g)`. (iii) `(u × 1)^*P` is neutral, based at `y` and primitive; apply (ii) to `E`. (iv)
(iii) with `u = id` both ways and the uniqueness of (ii). (v) Families over `X_K ×_K T′` are families over
`X × T′` regarded over `k`, morphisms `T′ → D_K` over `K` are morphisms `T′ → D` over `k`, and neutrality
and basedness correspond. (vi) Injectivity is (i) for `T = Spec K`; equivariance holds because `P` is
pulled back along points and `σ` acts on `D(i)` and on `Pic X′` through `Spec σ`; over an algebraically
closed `K` every class on `X′` is based (`Pic(Spec K) = 0`) and is neutral exactly when it is
algebraically trivial, the base change of a connecting family to an algebraically closed extension
`F/K` still connecting since a connected variety over `K` with a rational point is geometrically
connected. (vii) The first clause is the subgroup statement of the API; for the second, the base change
of the family to each geometric point is a connecting family. Route for (d): the standard Picard package
of DivisorClassesOnSurfacesOverFiniteFields §10.2 (b) is `Pic`; its algebraic triviality (a connected,
separated, quasi-compact `K`-scheme locally of finite type) is algebraic triviality over a connected
variety; and DivisorClassesOnSurfacesOverFiniteFields §10.2 (a) carries the statement to every Picard
package.

*Needs:* §1.1; AlgebraicModuliForArithmeticGeometry §7.6.1a; DivisorClassesOnSurfacesOverFiniteFields
§§10.1, 10.2 and 10.4; Tau Ceti `TauCeti.geometricallyConnected_of_section`,
`TauCeti.AlgebraicGeometry.rigidifiedPicardFunctor`; Mathlib
`AlgebraicGeometry.GeometricallyConnected.connectedSpace`, `CategoryTheory.Over`, `CategoryTheory.yoneda`.

**Checks.**

- For `X = Spec k` the based classes on `X × T = T` are `0`, and `D = Spec k` represents `(X, x)` with
  `P = 0`.
- *Basedness is needed.* For `X = ℙ¹` and `T = ℙ¹`, `pr₂^*O(1)` on `X × T` is neutral, its fibres being
  trivial, but not based, and no morphism `T → Spec k` pulls `P = 0` back to it: without basedness the
  functor would contain `Pic T` and could not be represented.
- *Neutrality is needed.* For `X = ℙ¹`, `pr₁^*O(1)` on `X × T` is based but its fibres have degree `1`,
  while the classes of a connecting family all have the degree of its end point `0`: without neutrality
  the functor would be `T ↦` locally constant integers, represented by `∐_ℤ Spec k`, which is not
  geometrically connected.
- *Primitivity pins the group law.* For an elliptic curve `E` with origin `O`, `x = O`, `D = E` and `P`
  the class of `O(Δ − {O} × E − E × {O})`, the universal property in (b) holds. Give `D` instead the
  group law `y ⋆ z = y + z − O′` with origin `O′ ≠ O`: restricting primitivity to `X × {O′} × {O′}` would
  force `P|_(X×{O′}) = O([O′] − [O])` to vanish, which it does not, so primitivity fails.

### Examples

`X = Spec k` with `D = Spec k`; `ℙ¹` with `D = Spec k`; an elliptic curve with its origin, represented by
itself; the duals of the statement-file forms of DivisorClassesOnSurfacesOverFiniteFields over a global
function field.

### Dependencies

§1.1 uses JacobianChallenge §§A.1, A.3 and E.2, SchemeAndStackFoundations §2.6, FunctorOfPoints §§4.4
and 5.1 and the Tau Ceti carriers.
§1.2 uses §1.1, AlgebraicModuliForArithmeticGeometry §7.6.1a, and, for its comparison (d),
DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2 and 10.4.

## Layer 2: Picard varieties of pointed varieties

### 2.3 Representability for smooth projective pointed varieties

Prove `exists_represents`: for every field `k`, every projective, smooth, geometrically connected
variety `X` over `k` and every rational point `x`, some commutative group scheme `D` over `k`, projective
and geometrically connected, represents `(X, x)` with some family `P`. Smoothness of `D` is not asserted.
The group is the identity component of the Picard scheme: `D = Pic⁰_(X/k)` inside Tau Ceti's
`TauCeti.AlgebraicGeometry.picardScheme` of `X → Spec k`, with the restriction of the universal class
(KLE05, Theorem 5.4, p. 37, for the projectivity).

Prove also that, for every projective `X` over `k` with `H⁰(X, O_X) = k` and every `k`-scheme `T`, a
class on `X × T` is neutral exactly when it lies in the subgroup `Pic⁰(X × T/T)` that
JacobianChallengePartII §4.1 defines, by chains of families on the geometric fibres, for the projective
flat `X × T → T`.

Route. Let `G = Pic_(X/k)`, a separated commutative group scheme locally of finite type, compatible with
field extension and a disjoint union of open quasi-projective subschemes
(AlgebraicModuliForArithmeticGeometryPartII §2.1), and `G⁰` its identity component, open, closed,
quasi-compact and geometrically irreducible, compatible with field extension (GroupSchemesOverABase §4.6).
`H⁰(X, O_X) = k`: it is a finite `k`-algebra `B` with `X → Spec B` surjective
(AlgebraicModuliForArithmeticGeometryPartII §2.2), and `B ⊗ k̄ = H⁰(X_k̄, O)` (SchemeAndStackFoundations
§0.11) is reduced with connected spectrum, so it is `k̄`. By AlgebraicModuliForArithmeticGeometry
§7.6.1a for `X → Spec k`, with `H⁰(X_T, O) = O(T)` by flat base change (SchemeAndStackFoundations §2.6),
`G(T)` is the group of classes on `X × T` trivial on `{x} × T`; by ComplexComparisonPartII §C3.2f.1,
`G⁰(T)` is the subgroup of those whose restriction to `X_Ω` at every geometric point `Spec Ω → T` lies in
`G⁰(Ω)`, so `G⁰` with the restricted universal class `P` represents that subfunctor. By
AlgebraicModuliForArithmeticGeometryPartII §2.13 (ii) for `X_Ω` over each algebraically closed `Ω`, a
fibre lies in `G⁰(Ω)` exactly when it is algebraically trivial; so the subfunctor is `Pic⁰_x` and
`D = G⁰` represents `(X, x)` with family `P`, primitivity holding because the group law of `G` is the
tensor product of rigidified classes. `D` is proper (AlgebraicModuliForArithmeticGeometryPartII §2.13
(i)); being connected it lies in one open quasi-projective piece of `G`, in which it is closed; a proper
quasi-projective `k`-scheme is projective, its immersion into projective space being closed. `D` is
geometrically connected (GroupSchemesOverABase §4.6). No resolution statement, no Weil restriction and no
fpqc descent outside the cited sections enters. For the comparison, let `X` be projective with
`H⁰(X, O_X) = k` and `Spec Ω → T` a geometric point: `X_Ω` is proper with `H⁰(X_Ω, O) = Ω`
(SchemeAndStackFoundations §2.6) and has a Picard scheme `G_Ω` (AlgebraicModuliForArithmeticGeometryPartII
§2.1), and a class on `X_Ω` lies in `G⁰_Ω(Ω)` exactly when chains of families join it to `O`
(JacobianChallengePartII §4.1) and exactly when one family does (AlgebraicModuliForArithmeticGeometryPartII
§2.13 (ii)); that family can be taken over the connected variety `G⁰_Ω`, as the universal class rigidified
at an `Ω`-point of `X_Ω`.

*Needs:* §1.2; AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2 and 2.13;
AlgebraicModuliForArithmeticGeometry §7.6.1a; ComplexComparisonPartII §C3.2f.1; GroupSchemesOverABase
§4.6; SchemeAndStackFoundations §§0.11 and 2.6; JacobianChallengePartII §4.1; Tau Ceti
`TauCeti.AlgebraicGeometry.picardScheme`.

**Checks.**

- `X = Spec k`: `D = Spec k`.
- `X = ℙ¹`: `G = ∐_(d∈ℤ) Spec k` (AlgebraicModuliForArithmeticGeometryPartII §2.1) and `D = Spec k`.
- `X` an elliptic curve with origin `x`: `D ≅ X`, through `z ↦ O([z] − [x])`.
- *Smoothness is not claimed.* For an Enriques surface over an algebraically closed field of
  characteristic `2` of the type with `Pic^τ = μ₂` (AlgebraicModuliForArithmeticGeometryPartII §2.5,
  ComplexComparisonPartII §C3.2f.1), with a rational point, `D = μ₂`: finite, connected, projective and
  not reduced. A statement asserting that `D` is an abelian variety would be false here.

### 2.4 The tangent space of a representing group

Let `X` be a variety over a field `k` with rational point `x`, and `D` a commutative group scheme
representing `(X, x)` with family `P` (no further hypothesis). Prove:

- (a) `exists_lieEquiv_cohomology_one`: there is a `k`-linear isomorphism `Lie(D) ≅ H¹(X, O_X)`; in Lean,
  an injective additive map from `H¹(X, O_X)` to the `k[ε]`-points of `D` whose image is the kernel of
  `reduction` and which carries `a·c` to `lieScalar a` of the image of `c`;
- (b) `exists_lieEquiv_cohomology_one_natural`: the isomorphisms of (a) given by the route below are
  natural: for `(Y, y)`, `E`, `Q`, `u`, `g` as in §1.2 (c) (iii), they carry `Lie(g) : Lie(D) → Lie(E)` to
  the pullback `u^* : H¹(X, O_X) → H¹(Y, O_Y)` (`cohomologyOnePullback`: pullback on cohomology to
  `H¹(Y, u^*O_X)`, then the map induced by the identification `u^*O_X ≅ O_Y`). In Lean, one family of
  maps, indexed by all varieties with a rational point and all pairs representing them, each with the
  clauses of (a), such that the image of `u^*c` under the map for `(Y, y, E, Q)` is `g` applied to the
  image of `c` under the map for `(X, x, D, P)`. The clauses of (a) are part of the statement: the family
  of trivial maps alone satisfies the naturality. (a) is the value of this family at one pair.

In particular `dim_k Lie(D) = h¹(X, O_X)` for every such `X`, both sides read as `0` when infinite; for
`X` smooth and proper, where the Picard scheme exists, this is the classical computation of its tangent
space (KLE05, Theorem 5.11, p. 42).

Route. `X[ε] = X × Spec k[ε]` has the space of `X` and `O_(X[ε]) = O_X ⊕ εO_X`; `a ↦ 1 + εa` gives an exact
sequence of Zariski sheaves of groups `1 → O_X → O_(X[ε])^× → O_X^× → 1`, split by `O_X^× ⊂ O_(X[ε])^×`.
With `Pic = H¹(−, 𝔾_m)` (SchemeAndStackFoundations §2.11, `hilbert90`; JacobianChallenge §A.1) the exact
sequence of SchemeAndStackFoundations §2.3 gives `0 → H¹(X, O_X) → Pic X[ε] → Pic X → 0`, the left map
injective because units of `X[ε]` map onto units of `X`. A class on `X[ε]` vanishing on `X` is based
(`Pic Spec k[ε] = 0`) and neutral (a geometric point of `Spec k[ε]` factors through `Spec k`); by §1.2
(c) (i) for `Spec k[ε]` and `Spec k`, such classes are the `k[ε]`-points of `D` reducing to `0`, that is
`Lie(D)`, the restriction of `P` to `X × {0}` being `0` by primitivity. `a ∈ k` acts on `Lie(D)` through
`ε ↦ aε`, which sends `1 + εb` to `1 + εab`: `k`-linearity. Naturality in `u`, for (b), is that of the
sequence under pullback along `u × 1`. For `X` proper this is the case `X ⊂ X[ε]` of the deformation
statement `picard_infinitesimal_lifting` of AlgebraicModuliForArithmeticGeometry §7.3 (for `X` smooth and
proper, SchemeAndStackFoundations §4.6; for curves, JacobianChallenge §D.6).

*Needs:* §§1.1 and 1.2; SchemeAndStackFoundations §§2.3 and 2.11; JacobianChallenge §A.1; Tau Ceti
`AlgebraicGeometry.Scheme.Hom.cohomologyPullback`, `TauCeti.AlgebraicGeometry.Scheme.Modules.cohomologyMap`,
`TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackTrivialIso`.

**Checks.**

- `X = Spec k`: `H¹ = 0`, `D = Spec k`, `Lie(D) = 0`.
- `X` an elliptic curve: both sides have dimension `1`.
- `X = E₁ × E₂`, a product of elliptic curves with origin: `D = E₁ × E₂` and `h¹(X, O_X) = 2` by Künneth,
  both of dimension `2`.
- For the Enriques surface of the Checks of §2.3, `Lie(μ₂) = k` although `μ₂(k) = 1`: the isomorphism
  sees the non-reduced structure of `D`.
- *Smoothness of `X` is not used.* For the nodal cubic `y² + xy = x³`, whose node at the origin has the
  two rational tangent directions `y = 0` and `y = −x` in every characteristic, with its smooth rational
  point at infinity, `D = 𝔾_m` (AlgebraicModuliForArithmeticGeometryPartII §2.1) and `Lie(𝔾_m) = k`, while
  `h¹(X, O_X) = 1`, the arithmetic genus. (A node with conjugate tangent directions gives a
  one-dimensional non-split torus instead, with the same two values.)

### 2.5 Degree-zero classes on a pointed curve

Let `X` be a smooth, proper, geometrically connected variety over `k` of Krull dimension `1` with rational
point `x`, and let `D`, proper and geometrically connected over `k`, represent `(X, x)` with family `P`.
Let `K` be a field, `i` a `K`-point of `Spec k` and `X′` the base change of `X` along `i`. Prove:

- (a) the image of the evaluation `D(i) → Pic X′` of §1.2 (c) (vi) is the set of classes of degree `0`;
- (b) there is an additive `g : Pic X′ → D(i)`, a left inverse of the evaluation, with
  `g(σ·L) = D(σ)(g(L))` for every endomorphism `σ` of `K` with `σ ∘ i = i`; the evaluation is itself
  equivariant;
- (c) for `k` algebraically closed, `X` with a projective smooth morphism to `Spec k`, connected and of
  Krull dimension `1`, `L ∈ Pic X` of degree `0` and an integer `n` nonzero in `k`, `L = n·M` for some
  `M ∈ Pic X`;
- (c′) `exists_zpow_eq_of_eulerDegree_eq_zero`: the conclusion of (c) holds for every nonzero integer
  `n`; (c) is its case `n ≠ 0` in `k`.

Route. (a) Over an algebraically closed field a class on `X` is algebraically trivial exactly when it
has degree `0`, by AlgebraicModuliForArithmeticGeometryPartII §2.13 (ii), the identity component of the
Picard scheme of the curve being its degree-zero locus (JacobianChallenge §§D.5 and D.6); so `Pic⁰_x` is
the rigidified degree-zero functor, represented by `Pic⁰_(X/k)` (JacobianChallenge §§D.4 and D.5,
rigidified at `x`), and `(D, P)` is that pair by §1.2 (c) (iv). Then `D(i)` is the group of degree-zero
classes of `Pic X′`, the degree being invariant under extension of the field (JacobianChallenge §A.3).
(b) The pullback `[x′]` of the class of `x` has degree `1`; `g(L)` is the point whose evaluation is
`L − deg(L)·[x′]`, additive since degree is and the evaluation injective. `σ` acts on `Pic X′` by
pullback along a base change of `Spec σ`, which preserves degree (JacobianChallenge §A.3, for the
extension `σ : K → K`) and fixes `[x′]`, and the evaluation commutes with `σ` (§1.2 (c) (vi)), hence so
does `g`. (c′) and (c): `X` has a rational point, and by (a) its degree-zero classes are the `k`-points of
`Pic⁰_(X/k)`, an abelian variety (JacobianChallenge §§D.6 and D.7) on which `n·1` is finite and surjective
for every `n ≠ 0` (JacobianChallenge §E.7), hence onto on `k`-points.

*Needs:* §§1.1 and 1.2; JacobianChallenge §§A.3, D.4, D.5, D.6, D.7 and E.7;
AlgebraicModuliForArithmeticGeometryPartII §2.13.

**Checks.**

- `X = ℙ¹`: `D = Spec k`, the image is `{0}`, the degree-zero part of `Pic ℙ¹_K = ℤ`, and `g = 0`.
- `X` an elliptic curve with origin `x`: `D(K) = X(K)`, the evaluation is `z ↦ O([z] − [x])` and `g` sends
  `O([z])` to `z`, since `O([z]) − [x′]` has degree `0`.
- In (c′) the integer may be the characteristic: for a supersingular elliptic curve over `k̄` of
  characteristic `p`, `[p]` is finite and surjective, so every degree-zero class is `p` times a class,
  although `E[p](k̄) = 0`.

### Examples

Projective space and curves (`D = Spec k` for `ℙⁿ`, the curve itself for an elliptic curve); products of
elliptic curves; an Enriques surface in characteristic `2` with non-reduced `D = μ₂`; the nodal cubic
`y² + xy = x³`, whose representing group `𝔾_m` is not proper.

### Dependencies

§2.3 uses §1.2, AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2 and 2.13,
AlgebraicModuliForArithmeticGeometry §7.6.1a, ComplexComparisonPartII §C3.2f.1, GroupSchemesOverABase §4.6
and SchemeAndStackFoundations §§0.11 and 2.6, and, for its comparison with chains of families,
JacobianChallengePartII §4.1.
§2.4 uses §§1.1 and 1.2, SchemeAndStackFoundations §§2.3 and 2.11, JacobianChallenge §A.1 and the Tau Ceti
pullback on cohomology. §2.5 uses §§1.1 and 1.2, JacobianChallenge §§A.3, D.4–D.7 and E.7 and
AlgebraicModuliForArithmeticGeometryPartII §2.13.

## Layer 3: Abelian quotients, finite curve sections and Jacobian retracts

### 3.6 Abelian quotients and splitting of finite homomorphisms

Prove:

- (a) `exists_abelianQuotient`: for a proper, geometrically connected commutative group scheme `D` over
  `k` there are an abelian variety `Q` and a homomorphism `q : D → Q` that is finite, flat, surjective and
  universally injective, so bijective on points over every algebraically closed field; and `D` is
  projective over `k` (BRI16, Theorem 5.2.2 and its proof, pp. 44–45, and Proposition 2.9.2, p. 26);
- (b) `exists_comp_eq_zpow_of_isFinite`: for proper, geometrically connected commutative group schemes
  `D`, `A` over `k` (smoothness not asked) and a finite homomorphism `f : D → A`, there are an integer
  `n ≠ 0` and a homomorphism `r : A → D` with `r ∘ f = n·1_D`.

Route. (a) In characteristic `0`, `D` is smooth (GroupSchemesOverABase §4.5, `smooth_of_charZero`),
hence geometrically integral (GroupSchemesOverABase §4.6) and an abelian variety (JacobianChallenge
§E.2), and `q = id`; in characteristic `p`, GroupSchemesOverABase §4.10 (ii). (b) An isogeny `h : G → H`
(a finite surjective homomorphism) from a commutative group scheme `G` of finite type over `k` onto an
abelian variety `H` has a quasi-inverse. Its kernel `N` is a finite commutative group scheme over `k`,
killed by its rank `m` (ModularCurves §0.2). By GroupSchemesOverABase §4.9
(`exists_flat_closedImmersion_factorization`), `h` is the faithfully flat quotient map `G → G/N` of
GroupSchemesOverABase §4.1 followed by a closed immersion `G/N → H`, which is surjective onto the
reduced `H` and so an isomorphism; `m·1_G` is invariant under `N`, so it factors through the categorical
quotient `G/N` (GroupSchemesOverABase §4.1, SchemeAndStackFoundations §1.17): `m·1_G = e ∘ h` for some
`e : H → G`, and then `h ∘ e = m·1_H` because `h ∘ e ∘ h = h ∘ m·1_G = m·1_H ∘ h` and `h` is an
epimorphism. Take `q_D : D → Q`, `q_A : A → R` by (a) and `e` with `e ∘ q_D = m·1_D`, `q_D ∘ e = m·1_Q`;
`e` is finite, since `q_D ∘ e = m·1_Q` is finite (JacobianChallenge §E.7) and `q_D` is separated.
`φ = q_A ∘ f ∘ e : Q → R` is a finite homomorphism of abelian varieties; its image `B` is an abelian
subvariety and `Q → B` is an isogeny (AbelianSchemesAndArithmeticModuli §§A3.1 and A6.3); `B` has a
complement `B′` with `B × B′ → R` an isogeny (AbelianSchemesAndArithmeticModuli §A6.5), so with
quasi-inverses there is `s : R → Q` with `s ∘ φ = n′·1_Q`, `n′ ≠ 0`. Put `r = e ∘ s ∘ q_A ∘ (m·1_A)`: since
`q_A ∘ f ∘ (m·1_D) = φ ∘ q_D`, `r ∘ f = e ∘ s ∘ φ ∘ q_D = n′m·1_D`.

*Needs:* §1.1; GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9 and 4.10; JacobianChallenge §§E.2 and E.7;
ModularCurves §0.2; SchemeAndStackFoundations §1.17; AbelianSchemesAndArithmeticModuli §§A3.1, A6.3 and
A6.5.

**Checks.**

- `D = μ_p` over `𝔽_p`: `q : μ_p → Spec 𝔽_p`, finite, flat, surjective and universally injective, onto
  the zero abelian variety.
- `D = α_p × E` over a field of characteristic `p`, `E` an elliptic curve: the projection onto `E` is
  finite, flat, surjective and universally injective, and `D(k̄) = E(k̄)`.
- `D = A = Spec k` in (b): `n = 1`.
- *`n = 1` is not always possible.* For `D = μ_p` over `𝔽_p`, `A = Spec 𝔽_p` and `f` the structure map,
  the only `r` is `0` and `r ∘ f = 0 = p·1_(μ_p) ≠ 1_(μ_p)`: the route gives `m = p` and `n = p`.
- *Finiteness of `f` is needed in (b).* For the projection `f : E × E → E` no `r : E → E × E` has
  `r ∘ f = n·1`, since `r ∘ f` kills `{0} × E`.

### 3.7 Pointed curve sections with finite restriction

Prove: let `k` be infinite, `X` a projective, smooth, geometrically connected variety over `k` with
rational point `x`, and `D`, proper over `k`, represent `(X, x)` with family `P`. There are a projective,
smooth, geometrically connected variety `C` over `k` of Krull dimension `1` with rational point `y`, a
morphism `u : C → X` with `u(y) = x`, a projective geometrically connected `E` representing `(C, y)` with
family `Q`, and a homomorphism `g : D → E`, compatible with `u` (§1.2 (c) (iii)), that is finite. This is
the case of infinite `k` of §3.9 (a).

Route. NeronModelsAndSemistableAbelianVarieties §3.15 (a) gives `(C, y, u)` with `u^*` injective on
`H¹(O)`; §2.3 gives `(E, Q)`; §1.2 (c) (iii) gives `g`; by §2.4 the tangent map of `g` at the origin is
`u^*` on `H¹`, injective, so `g` is unramified at the origin (SchemeAndStackFoundations §0.11,
`unramified_criteria`), hence, after extension to `k̄`, at every point by translations, so that
`g_k̄ : D_k̄ → E_k̄` is locally quasi-finite (SchemeAndStackFoundations §0.11); `g_k̄` is proper because
`D` is proper and `E` separated, hence finite (Mathlib
`AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`); and `g` is finite, its base change
along `E_k̄ → E`, which is surjective, flat and quasi-compact, being `g_k̄` (Tau Ceti
`AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`). The method of cutting
a curve out of a variety by hypersurface sections is the one of MILJV, Theorem 10.1 and its proof,
pp. 198–200.

*Needs:* §§1.2, 2.3 and 2.4; SchemeAndStackFoundations §0.11; NeronModelsAndSemistableAbelianVarieties
§3.15; Mathlib `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`; Tau Ceti
`AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`.

**Checks.**

- `dim X = 1`: `C = X`, `u = id`, and `g` is an isomorphism.
- `dim X = 0`: `X = Spec k`, `C = ℙ¹`, `D = E = Spec k`.
- *Injectivity on `H¹` is what makes `g` finite.* For `X = E₁ × E₂` and the curve `E₁ × {0}`,
  `u^* : H¹(X, O_X) → H¹(E₁, O)` goes from dimension `2` to dimension `1`, and the induced
  `E₁ × E₂ → E₁` is the projection, not finite.

### 3.8 Jacobian retracts, Picard varieties and projectors

Prove:

- (a) for every infinite field `k` and every abelian variety `A` over `k` there are a variety `C` over `k`
  with a rational point and an integer `n ≠ 0` such that `C` is projective, smooth, geometrically
  connected of Krull dimension `1` and, for every field `K`, every `K`-point `i` of `Spec k` and every
  base change `C′` of `C` along `i`, there are additive `f : A(i) → Pic C′` and `g : Pic C′ → A(i)` with
  `f(A(σ)a) = σ·f(a)` and `g(σ·L) = A(σ)(g(L))` for every ring endomorphism `σ` of `K` with `σ ∘ i = i`
  (§1.1), and `g(f(a)) = n·a`. `C` and `n` do not depend on `K`; `f` and `g` are maps into and out of the
  whole Picard group of `C′`, nothing relates them for different `K`, and `f` is not asserted injective.
  This is the case of infinite `k` of §3.9 (b);
- (b) `exists_picVar`: for every field `k` and every projective, smooth, geometrically connected `X`
  over `k` with a rational point there is an abelian variety `A` over `k` such that, for every
  algebraically closed `K`, `K`-point `i` and base change `X′`, there are an injective additive
  `f : A(i) → Pic X′`, equivariant as in (a), and an integer `n ≠ 0` with `n·L` in the image of `f` for
  every torsion `L ∈ Pic X′`;
- (c) for every infinite `k` and `X` as in (b) with rational point `x` there are `C` as in (a) with
  rational point `p` and `u : C → X` with `u(p) = x` such that, for every algebraically closed `K`,
  `K`-point `i` and base changes `X′`, `C′`, there are an additive equivariant `f : Pic C′ → Pic X′` and
  an integer `n ≠ 0` with `f(u′^*L) = n·L` for every torsion `L ∈ Pic X′`, `u′` the base change of `u`.
  This is the case of infinite `k` of §3.9 (c).

Route. (a) Let `B` be the dual of `A` with its Poincaré class (JacobianChallenge §E.3). By §2.3 for
`(B, 0)`, `Pic⁰_(B/k)`, the dual of `B` (JacobianChallenge §E.3), with its universal class represents
`(B, 0)`; biduality (JacobianChallenge §E.4) identifies it with `A` and its universal class with the
Poincaré class of `A` with the factors swapped, so `A` with that class represents `(B, 0)`. §3.7 for
`(B, 0)` gives `(C, y, u, E, Q)` and a finite `g₀ : A → E`; §3.6 (b) gives `s : E → A` with `s ∘ g₀ = n·1_A`. Put
`f = (evaluation of Q) ∘ g₀(K)` (§1.2 (c) (vi)) and `g = s(K) ∘ (the retraction of §2.5 (b) for
(C, y, E, Q))`; `g ∘ f = s ∘ g₀ = n` on points, and equivariance follows from §2.5 (b) and the naturality
of homomorphisms on points. (b) Take `D` of §2.3 with its quotient `q` of §3.6 (a), bijective on `K`-points;
`A = Q` and `f` is the evaluation after `q(K)⁻¹`, injective by §1.2 (c) (vi). A torsion class is
numerically trivial, hence a point of `Pic^τ_(X/k)` (AlgebraicModuliForArithmeticGeometryPartII §2.5),
which is of finite type; its component group `Pic^τ/Pic⁰` is a finite étale group
(GroupSchemesOverABase §4.8) whose `K`-points are killed by its rank `n`, so `n·L` lies in `Pic⁰(K)`, the
image of the evaluation (§§2.3 and 1.2 (c) (vi), with AlgebraicModuliForArithmeticGeometryPartII
§2.13 (ii)). (c) §3.7 and §3.6 (b) give `r : E → D` with
`r ∘ g₀ = n₁·1_D`, and (b) an `m` bringing torsion classes into `D(K)`; put
`f = m·(evaluation of P) ∘ r(K) ∘ (the retraction for (C, p))`. For torsion `L` with `m·L` the evaluation
of `d ∈ D(K)`, compatibility of `g₀` with `u` gives that `u′^*(m·L)` is the evaluation of `g₀(d)`, so
`f(u′^*L) = n₁m·L`. That every abelian variety over an infinite field is a quotient of the Jacobian of a
curve section is MILJV, Theorem 10.1 and its proof, pp. 198–200.

*Needs:* §§1.1, 1.2, 2.3, 2.4, 2.5, 3.6 and 3.7; AlgebraicModuliForArithmeticGeometryPartII §§2.5 and
2.13; GroupSchemesOverABase §4.8; JacobianChallenge §§E.3 and E.4.

**Checks.**

- `A = 0`: `C = ℙ¹`, `n = 1`, `f = g = 0`.
- `X = Spec k` in (b): `A = 0` and `Pic X′ = 0`.
- `A = E₀` an elliptic curve with origin: `B = E₀^∨` has dimension one, so §3.7 takes `C = B`, `u = id`,
  and `g₀ : A → E` the isomorphism of §1.2 (c) (iv) between two groups representing `(B, 0)`; then
  `s = g₀⁻¹`, `n = 1` and `g ∘ f` is the identity of `A(i)`.
- *`n` is needed in (b).* For an Enriques surface over an algebraically closed field of characteristic
  different from `2` with a rational point, `Pic⁰ = 0` and `Pic^τ = ℤ/2` (AlgebraicModuliForArithmeticGeometryPartII
  §2.5), so `A = 0`, `f = 0`, and the canonical class is torsion with `2·K_Y = 0` in the image while
  `K_Y` is not: `n = 2` works and `n = 1` does not.

### 3.9 Curve sections and Jacobian retracts over every field

Prove:

- (a) `exists_pointedCurve_finite`: the statement of §3.7 with `k` an arbitrary field, finite fields
  included;
- (b) `exists_jacobianRetract`: the statement of §3.8 (a) with `k` an arbitrary field;
- (c) `exists_picProjector`: the statement of §3.8 (c) with `k` an arbitrary field.

§§3.7, 3.8 (a) and 3.8 (c) are the cases where `k` is infinite.

Route. The routes of §§3.7 and 3.8, with NeronModelsAndSemistableAbelianVarieties §3.15 (a′) in place of
(a): over a finite field the curve section is cut out one hypersurface section at a time by Poonen's
Bertini theorem with a Taylor condition at the rational point (SchemeAndStackFoundations §4.26 (p′);
POO04, Theorem 1.2, p. 2), the degree at each step chosen after the previous section.

*Needs:* §§1.2, 2.3, 2.4, 2.5, 3.6, 3.7 and 3.8; SchemeAndStackFoundations §§0.11 and 4.26;
NeronModelsAndSemistableAbelianVarieties §3.15; JacobianChallenge §§E.3 and E.4; Mathlib
`AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite`; Tau Ceti
`AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`.

**Checks.**

- Over a finite field one degree does not serve every `X`: for every `N ≥ 2` and `d ≥ 1` there is a smooth
  projective hypersurface `X ⊂ ℙ^N` over `𝔽_q` that no form of degree between `1` and `d` cuts in a
  smooth scheme of dimension `N − 2` (POO04, Theorem 3.1, p. 9), so the degrees in (a) depend on `X`, as
  the route chooses them.
- `A = 0` over `𝔽_q`: `C = ℙ¹`, `n = 1`.

### Examples

`μ_p` and `α_p × E` (abelian quotients); products of elliptic curves (curve sections and the failure of
finiteness for a non-injective `H¹`); an elliptic curve as its own Jacobian retract; an Enriques surface
(torsion classes outside `Pic⁰`); projective space over a finite field (curve sections over every field).

### Dependencies

§3.6 uses §1.1, GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.9 and 4.10, JacobianChallenge §§E.2 and E.7,
ModularCurves §0.2, SchemeAndStackFoundations §1.17 and AbelianSchemesAndArithmeticModuli §§A3.1, A6.3
and A6.5. §3.7 uses §§1.2, 2.3 and 2.4, SchemeAndStackFoundations §0.11,
NeronModelsAndSemistableAbelianVarieties §3.15, and the Tau Ceti descent of finiteness.
§3.8 uses §§1.1–3.7, AlgebraicModuliForArithmeticGeometryPartII §§2.5 and 2.13, GroupSchemesOverABase
§4.8 and JacobianChallenge §§E.3 and E.4.
§3.9 uses §§1.2, 2.3–2.5 and 3.6–3.8, SchemeAndStackFoundations §§0.11 and 4.26, JacobianChallenge §§E.3
and E.4, NeronModelsAndSemistableAbelianVarieties §3.15, and the Tau Ceti descent of finiteness.

## Downstream consumers

- DivisorClassesOnSurfacesOverFiniteFieldsPartIII, a planned part, is to use §3.8 (a), the Jacobian
  retract over an infinite field, in its route from Brauer groups of surfaces to the finiteness of one primary part of `Ш(A/K)`
  over a global function field.

## Provenance: the formal library and the manuscript

The formal library OAI26lib (folder lean/OAI, read as text; machine-written and not refereed) proves the
statements of §§1.1–3.8, with §2.5 (c) in place of (c′), for its own line classes, cohomology and
degree; §2.5 (c′) and §3.9 are not in it, its classes JacobianRetract and PicProjector of
PicardSchemes/ProjectSpec.lean assuming an infinite field:

- §1.1 in NumberTheory/Transcendence/MixedTate/AV/Lie.lean, which defines the Lie algebra as the
  relative tangent space at the origin with its vector-space structure, and MixedTate/AV/Dual.lean, which
  identifies it with the `k[ε]`-points reducing to the origin (Lie.dualPt, redDual), additively and
  with the scalar action through `ε ↦ aε`; the comparisons of its line classes with the Picard and Kummer packages
  of DivisorClassesOnSurfacesOverFiniteFields §§10.1–10.2 in FunctionFieldBSD/StatementComparison; and
  the comparison of its cohomology with Mathlib's `CategoryTheory.Sheaf.H` in
  NumberTheory/Transcendence/ToposInterop/SheafCohomology.lean, with no class argument.
- §1.2 in FunctionFieldBSD/PicardSchemes/Spec.lean, Neutral.lean, Eval.lean and Morph.lean, with the
  comparison (d) in FunctionFieldBSD/AbelianVarieties/IsDual.lean and
  FunctionFieldBSD/StatementComparison/Dual.lean, with no class argument.
- §2.3 as the class Picard of FunctionFieldBSD/PicardSchemes/RepSpec.lean, whose instance in
  PicardSchemes/Rep.lean takes three instance arguments (fpqc descent of lines, whose home is
  SchemeAndStackFoundations §1.1; Weil restriction along a finite flat morphism, whose home is
  AbelianSchemesAndArithmeticModuli §A6.30; and the resolution statement (R₀) of
  DivisorClassesOnSurfacesOverFiniteFields §10.6, whose library term is obtained from (R) by the
  implication that ResolutionInPositiveCharacteristic §8.1 states), all three given by the closed term of
  FunctionFieldBSD/Assembly/BirchSwinnertonDyer.lean. Its route: the library's own Picard scheme of a
  connected smooth projective variety over an algebraic closure, its neutral component proper through a
  smooth compactification of an affine source (in characteristic `p` the compactification that
  ResolutionInPositiveCharacteristic §9.4 (c) derives from (R₀), in characteristic `0` the library's own
  resolution term), projectivity through the abelian quotient of §3.6 (a), spreading to a finite
  extension and descent of representability by Weil restrictions and an equaliser, the family obtained by
  fpqc descent of lines. The route of §2.3 takes none of the three as an input.
- §2.4 as the class Tangent of PicardSchemes/TanSpec.lean, which records the equality of dimensions for
  every variety with a rational point and every representing pair, with a closed term
  (PicardSchemes/Tangent.lean, the same units sequence on its own cohomology of units).
- §2.5 (a) and (b) in PicardSchemes/Degree.lean with no class argument (its route for (a): every class on
  a curve over an algebraically closed field is a sum of points, and the diagonal of `X × X` is cut by a
  section of a line bundle with fibres of degree `1`); (c) as the class DegreeDivisible of
  PicardSchemes/DegreeSpec.lean, its instance taking the class Picard.
- §3.6 (a) in PicardSchemes/Projective.lean and ReducedImage.lean with no class argument (through a power
  of relative Frobenius whose image is reduced after perfect base change, and Cartier's theorem in
  characteristic `0`); (b) in PicardSchemes/Project.lean, given the library's classes on duals and on
  isogenies.
- §3.7 as the lemma RepresentsZero.exists_curve of PicardSchemes/Bertini.lean, given the class Picard
  and an infinite field, through the fields pointed and connected of the class Bertini of
  PicardSchemes/BertiniSpec.lean, whose instance is in Bertini.lean: one hypersurface section at a time, a regularity
  bound for `O_X` and a negative-vanishing bound fixing a power `n ≥ 3`, its pointed Bertini class through
  `x`, `ℙ¹` in dimension `0`.
- §3.8 (a), (b) and (c) as the classes JacobianRetract, PicVar and PicProjector of
  PicardSchemes/ProjectSpec.lean: the first with a closed term in Assembly/BirchSwinnertonDyer.lean given
  the classes Picard, DualTheory and IsogenyTheory, the second with one given the class Picard, the third
  with an instance in PicardSchemes/Project.lean and no term in the assembly file; its route for the
  torsion step of (b) is a uniform regularity bound for torsion classes by Bertini cuts and a pigeonhole on
  components.

The manuscript OAI26TCD, in §13.1, states in Lemma 13.1 (p. 62) that a smooth projective surface over a
finite field satisfying the divisor statement at one `ℓ ≠ p` has finite Brauer group, and in
Proposition 13.2 (pp. 62–63) that `Ш(A/K)` is finite for every abelian variety over a global function
field; its proof cuts a smooth complete-intersection curve through `0` out of `A^∨` and embeds `A` into
its Jacobian. Against it, this roadmap and the formal library (1) cut one hypersurface section at a time,
each of a power of a very ample class on the previous section, with vanishing for `O_X` only, where the
manuscript takes a complete intersection of `g − 1` members of one very ample system with vanishing for
every algebraically trivial twist and a Koszul resolution; (2) produce a finite homomorphism of Picard
varieties, not a closed immersion into the Jacobian; (3) retract up to a fixed integer on points over
every field by splitting up to isogeny, where the manuscript controls the kernel on torsors by the rational
points of the quotient and Mordell–Weil, mentioning a reduction up to isogeny that it does not take;
(4) work over every infinite field, not a global function field, and this roadmap alone also over every
field in §3.9; (5) prove the existence of `Pic⁰` and of the tangent space of `Pic⁰`, which the
manuscript uses as known, as it does the dual abelian variety, whose existence the formal library proves
and this roadmap cites (JacobianChallenge §§E.3 and E.4). Lemma 13.1 and the passage to `Ш` are outside
this roadmap; they are planned for DivisorClassesOnSurfacesOverFiniteFieldsPartIII.

## Scope and ownership

This roadmap owns the neutral based families and the representing predicate with its formal
consequences (§1.2), representability for smooth projective pointed varieties (§2.3), the tangent
space of every representing group (§2.4), the degree-zero classes of a pointed curve (§2.5), the abelian
quotient and the splitting theorems for proper geometrically connected commutative group schemes (§3.6),
finite pointed curve sections (§§3.7 and 3.9 (a)) and the point-level statements on Jacobian retracts,
torsion classes and projectors (§§3.8, 3.9 (b) and (c)). The general statements its routes need beyond
these stand in the roadmaps they belong to: AlgebraicModuliForArithmeticGeometryPartII §2.13,
GroupSchemesOverABase §4.10, NeronModelsAndSemistableAbelianVarieties §3.15 and
SchemeAndStackFoundations §4.26.

It leaves to named roadmaps:

- tangent spaces of functors of points through dual numbers, their vector-space structure, linear
  differentials and the comparison with the Zariski tangent space: FunctorOfPoints §5.1, of which
  §1.1 adds only that its addition is the group law of a group scheme;
- the Picard scheme of a proper scheme over a field, its torsion component and its constants, properness
  of its identity component for smooth `X` and algebraic triviality by one family:
  AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.2, 2.5 and 2.13; rigidification and infinitesimal
  lifting of line bundles: AlgebraicModuliForArithmeticGeometry §§7.3 and 7.6.1a; the identity-component
  Picard sheaf: ComplexComparisonPartII §C3.2f.1; the fibrewise Picard subgroup of a projective flat
  family, defined by chains of families: JacobianChallengePartII §4.1, from which the neutral classes of
  §1.2 differ in using one family with rational end points, on `X × T → T` for every variety `X`;
- quotients, identity components, component groups, Cartier's theorem and the abelian quotient of a
  proper group scheme by a power of Frobenius: GroupSchemesOverABase §§4.1, 4.5, 4.6, 4.8, 4.9 and 4.10;
  the image of a high Frobenius over an algebraically closed field: GeometricSatakeAndFusion §4.9, whose
  statement GroupSchemesOverABase §4.10 (i) extends to every field of characteristic `p` by a route that
  does not use it;
- Jacobians, dual abelian varieties, biduality and multiplication by `n`: JacobianChallenge Layers D and E;
  images, isogenies and Poincaré reducibility: AbelianSchemesAndArithmeticModuli §§A3.1, A6.3 and A6.5;
  finite commutative group schemes killed by their rank: ModularCurves §0.2;
- Bertini theorems through a rational point and over finite fields: SchemeAndStackFoundations §4.26, of
  whose clause with Taylor conditions LefschetzPencilsAndVanishingCycles §3.10 quotes, without deriving
  it, the existence statement for a surface and a form not vanishing at one closed point; pointed curve
  sections with injective restriction on `H¹(O)` and finite restriction of Picard varieties:
  NeronModelsAndSemistableAbelianVarieties §3.15;
- abelian varieties as isogeny factors of Jacobians over an infinite field: NeronModelsAndSemistableAbelianVarieties
  §3.10 (`JacobianIsogenyFactor`); the closed immersion of an abelian variety into the Jacobian of a curve
  section of its dual is the section on abelian varieties in Jacobians of curves that
  DivisorClassesOnSurfacesOverFiniteFields adds to JacobianChallenge Layer E, and over every field it is
  Gabber's theorem (GAB01, as reported in POO04, Remark 2 after Theorem 3.7, p. 11). This roadmap uses
  neither: its retract of §3.8 (a) is the point-level statement for which a finite homomorphism and
  splitting up to an integer suffice, and it is stated here, not in NeronModelsAndSemistableAbelianVarieties,
  because its form (maps on points over every field, equivariant, into and out of the whole Picard group)
  is the one the formal route uses;
- the Picard and Kummer packages, the duals of the statement-file forms and the resolution statements:
  DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4 and 10.6; the finiteness of `Ш`, Brauer
  groups of surfaces and the joints of the formal route: DivisorClassesOnSurfacesOverFiniteFields §§5.2,
  10.7 and the planned DivisorClassesOnSurfacesOverFiniteFieldsPartIII.

This roadmap does not treat Tate–Shafarevich or Brauer groups, closed immersions into Jacobians,
smoothness of the representing groups of §§2.3 and 3.6, injectivity of `f` or any relation between
different fields `K` in §3.8 (a), or an identification of the formal library's line classes, cohomology
or degree with Tau Ceti's beyond the description in §1.1. No statement here has a resolution statement,
a statement of fpqc descent or Weil restriction, or a joint statement as a hypothesis.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory.Over`, `CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj`, `CategoryTheory.IsMonHom`
  and the cartesian monoidal structure of `Over S` given by fibre products
  (CategoryTheory/Monoidal/Cartesian/Over.lean): `k`-schemes, commutative group schemes over `k` and
  their homomorphisms; the group of points of a group object (CategoryTheory/Monoidal/Cartesian/Grp.lean).
- `AlgebraicGeometry.GeometricallyConnected.connectedSpace` and the instances beside it
  (Geometrically/Connected.lean): a fibre product of a geometrically connected scheme with a connected
  one is connected.
- `AlgebraicGeometry.isCommMonObj_of_isProper_of_geometricallyIntegral` (Group/Abelian.lean): proper
  geometrically integral group schemes are commutative.
- `AlgebraicGeometry.IsFinite.of_isProper_of_locallyQuasiFinite` (ZariskisMainTheorem.lean): a proper
  locally quasi-finite morphism is finite (§§3.7 and 3.9).
- `DualNumber` and `TrivSqZeroExt.map` (Algebra/TrivSqZeroExt/Basic.lean): `k[ε]` and the endomorphisms
  `ε ↦ aε` (§1.1).
- `topologicalKrullDim`, `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.IsProper`,
  `AlgebraicGeometry.Flat`, `AlgebraicGeometry.IsFinite`, `AlgebraicGeometry.UniversallyInjective`,
  `AlgebraicGeometry.GeometricallyConnected`: the properties named in the statements.

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.LineBundleClass` (AlgebraicGeometry/LineBundle/Class.lean) with its pullback
  (AlgebraicGeometry/LineBundle/Functoriality.lean): `Pic` and `f^*`.
- `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (AlgebraicGeometry/Cohomology/Basic.lean), a
  `k`-vector space for a scheme over `k` (AlgebraicGeometry/Cohomology/Module/Base.lean): the cohomology
  of modules.
- `AlgebraicGeometry.Scheme.Hom.cohomologyPullback` (AlgebraicGeometry/Cohomology/Pullback.lean), the
  pullback `Hⁿ(X, M) → Hⁿ(Y, g^*M)` along `g : Y → X`;
  `TauCeti.AlgebraicGeometry.Scheme.Modules.cohomologyMap` (AlgebraicGeometry/Cohomology/LongExactSequence.lean),
  the map on cohomology induced by a map of modules; and
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.pullbackTrivialIso` (AlgebraicGeometry/LineBundle/Functoriality.lean),
  `g^*O_X ≅ O_Y`: together the pullback `u^*` on `H¹(O)` of §2.4 (b).
- `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree` (AlgebraicGeometry/LineBundle/Degree.lean): the
  degree.
- `TauCeti.AlgebraicGeometry.IsProjective` (AlgebraicGeometry/Morphisms/Projective.lean): projective
  morphisms.
- `TauCeti.AlgebraicGeometry.rigidifiedPicardFunctor` (AlgebraicGeometry/PicardFunctor/Rigidified.lean)
  and `TauCeti.AlgebraicGeometry.picardScheme` (AlgebraicGeometry/PicardFunctor/Scheme.lean): the
  rigidified Picard functor and the Picard scheme.
- `TauCeti.AlgebraicGeometry.AbelianVariety` (AlgebraicGeometry/AbelianVariety/Basic.lean),
  `TauCeti.AlgebraicGeometry.AbelianVariety.TangentSpace` and
  `TauCeti.AlgebraicGeometry.AbelianVariety.finrank_tangentSpace_eq_dim`
  (AlgebraicGeometry/AbelianVariety/TangentSpace.lean): abelian varieties and their tangent spaces.
- `TauCeti.geometricallyConnected_of_section` (AlgebraicGeometry/Geometrically/Connected.lean) and
  `TauCeti.AlgebraicGeometry.Smooth.geometricallyIntegral_of_section`
  (AlgebraicGeometry/Morphisms/Smooth/GeometricallyIntegral.lean): a connected (smooth) scheme over a field
  with a rational point is geometrically connected (integral).
- `TauCeti.CommAlgCat.pointsFunctor` (AlgebraicGeometry/FunctorOfPoints/Comparison/PointsFunctor/Basic.lean),
  `TauCeti.FunctorOfPoints.tangentSpace` (AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean)
  and `TauCeti.FunctorOfPoints.tangentMapLinear`
  (AlgebraicGeometry/FunctorOfPoints/Infinitesimal/InfinitesimallyLinear.lean): the functor of points of a
  `k`-scheme, its tangent space through dual numbers and the linear differential (§1.1); and
  `TauCeti.derivationMulEquivTangentKer` (Algebra/AlgebraicGroup/Tangent/Basic.lean), the affine case
  of the group-law statement of §1.1.
- `AlgebraicGeometry.IsFinite.descendsAlong_surjective_inf_flat_inf_quasiCompact`
  (AlgebraicGeometry/Descent/MorphismProperty.lean): a morphism whose base change along a surjective,
  flat, quasi-compact morphism is finite is finite (§§3.7 and 3.9).

### From TauCetiRoadmap.FunctorOfPoints

§4.4 (the functor of points of a scheme is locally representable) and §5.1 (the tangent space of a
functor at a point through dual numbers, its module structure for a locally representable functor,
the linear differential, and the comparison with the Zariski tangent space at a rational point), for
§1.1.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFields

§10.1 (atlases, lines and the Picard packages, projective morphisms), §10.2 (uniqueness and existence of
the packages) and §10.4 (`0`-families and `Dual(D, L)` over a global function field), for the comparison
§1.2 (d). Its §§5.2 and 10.7 are named in Scope only, and its §10.6 in Scope and in the section on
provenance.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

§2.1 (the Picard scheme of a proper scheme over a field: separated, locally of finite type, a disjoint
union of open quasi-projective subschemes, compatible with field extension), §2.2 (constants and units),
§2.5 (`Pic^τ_(X/k)` open, closed, of finite type, with points the numerically trivial classes), and §2.13
(properness of the Picard variety and algebraic triviality by one family: for `X` proper over `k` with
`H⁰(X, O_X) = k`, (i) the identity component of `Pic_(X/k)` is proper when `X` is smooth, and (ii) over
an algebraically closed field its rational points are the classes joined to `O_X` by one family over a
connected scheme of finite type), for §§2.3, 2.5 and 3.8.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§7.3 (`picard_infinitesimal_lifting`, the torsor form of the tangent space), §7.6.1a (`sectionPicardSplit`:
with a section and universal functions, the relative Picard sheaf is the kernel of restriction along the
section).

### From TauCetiRoadmap.ComplexComparisonPartII

§C3.2f.1 (the identity-component Picard sheaf: membership is the condition at every geometric point).

### From TauCetiRoadmap.GroupSchemesOverABase

§4.1 (the fppf quotient of a group scheme of finite type over a field by a closed subgroup, a categorical
quotient), §4.5 (`smooth_of_charZero`), §4.6 (the identity component over a field), §4.8 (the group of
connected components), §4.9 (`exists_flat_closedImmersion_factorization`), and §4.10 (Frobenius images and
abelian quotients of proper group schemes: in characteristic `p`, the image of a high relative Frobenius
of a group scheme of finite type is smooth, and a proper geometrically connected group scheme maps onto
that abelian variety by a finite, flat, surjective, universally injective homomorphism and is projective),
for §3.6 (a).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.11 (`field_extension_descent`, `unramified_criteria`), §1.17 (categorical quotients), §2.3 (torsors and
the exact sequence of `H¹`), §2.6 (quasi-coherent cohomology, flat base change), §2.11 (`hilbert90`), §4.6
(deformations of line bundles), and §4.26 (Bertini theorems through a rational point and over finite
fields: a dense open set of sections of `L^n` through `x` with smooth zero scheme over an infinite field,
Poonen's theorem with Taylor conditions, and, over a finite field, for every large `n` a section of `L^n`
through `x` with smooth zero scheme), for §3.9 and through NeronModelsAndSemistableAbelianVarieties §3.15.

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

§3.10 (`JacobianIsogenyFactor`, named in Scope), and §3.15 (pointed curve sections and finite restriction
of Picard varieties): its clause (a), a smooth projective geometrically connected curve through `x` with
`u^*` injective on `H¹(O)` over an infinite field, for §3.7, and its clause (a′), the same over every
field, for §3.9. Its clauses (b) and (b′) state the finiteness of the induced homomorphism on the Picard
schemes themselves; §3.7 repeats their argument for an arbitrary representing pair.

### From TauCetiRoadmap.JacobianChallenge

§A.1 (the Picard group), §A.3 (degree, invariant under field extension), §§D.4–D.7 (Picard
representability, the degree-zero piece, the neutral component of a curve, smooth, proper and projective),
§E.2 (abelian varieties are projective), §§E.3–E.4 (the dual abelian variety, Poincaré bundle and
biduality), §E.7 (multiplication by `n ≠ 0` is finite, flat and surjective).

### From TauCetiRoadmap.JacobianChallengePartII

§4.1 (the fibrewise Picard subgroup `Pic⁰(Y/S)` of a projective flat `Y → S`, by chains of families on
the geometric fibres, and its agreement with the identity component on a geometric fibre whose Picard
sheaf is represented), for the comparison of §2.3.

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A3.1 (isogenies), §A6.3 (images of homomorphisms), §A6.5 (Poincaré complete reducibility).

### From TauCetiRoadmap.ModularCurves

§0.2 (a finite locally free commutative group scheme of rank `N` is killed by `N`).

## References

- **KLE05** — Steven L. Kleiman, *The Picard scheme*, in *Fundamental Algebraic Geometry: Grothendieck's
  FGA Explained*, Math. Surveys Monogr. 123, AMS, 2005; arXiv:math/0504020v1, numbering and pages cited:
  Theorem 5.4 (p. 37), Remark 5.6 and Exercise 5.7 (p. 39), Definition 5.9 (p. 41), Proposition 5.10
  (pp. 41–42), Theorem 5.11 with (5.11.1) and (5.11.2) (pp. 42–43).
- **BRI16** — Michel Brion, *Some structure theorems for algebraic groups*, Proc. Sympos. Pure Math. 94
  (2017);
  arXiv:1509.03059v3, numbering and pages cited: Lemma 2.9.1 and Proposition 2.9.2 (p. 26), Theorem 5.2.2
  and its proof (pp. 44–45).
- **POO04** — Bjorn Poonen, *Bertini theorems over finite fields*, Ann. of Math. 160 (2004), 1099–1127;
  arXiv:math/0204002v1, numbering and pages cited: Theorems 1.1 and 1.2 (p. 2), Lemma 2.2 (p. 4), Lemmas 2.4
  and 2.6 (pp. 5–6), Theorem 3.1 (p. 9), Remark 2 after Theorem 3.7 (p. 11).
- **MILJV** — J. S. Milne, *Jacobian varieties*, in G. Cornell and J. H. Silverman (eds.), *Arithmetic
  Geometry*, Springer, 1986, Chapter VII: Theorem 10.1 and its proof (pp. 198–200).
- **GAB01** — O. Gabber, *On space filling curves and Albanese varieties*, Geom. Funct. Anal. 11 (2001),
  1192–1200: the embedding of an abelian variety into the Jacobian of a curve, as reported in POO04,
  Remark 2 after Theorem 3.7 (cited by that report).
- **OAI26TCD** — OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math
  Release preprint, December 19, 2026 edition, not peer reviewed: §13.1, Lemma 13.1 (p. 62) and
  Proposition 13.2 with its proof (pp. 62–63).
- **OAI26lib** — OpenAI, formal library accompanying the OpenAI Math Release preprints (github.com/openai/math,
  folder lean/OAI), machine-written and not refereed, read as text: the files named in the section on
  provenance.
