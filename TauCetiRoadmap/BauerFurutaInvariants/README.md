# Roadmap: Bauer–Furuta invariants, finite-dimensional approximation of the monopole map, and Furuta's 10/8 inequality

**Summary.** On a closed oriented Riemannian four-manifold `X` with a Spinᶜ structure, the
Seiberg–Witten equations are the zero set of the *monopole map*, a map between Hilbert bundles
over the Picard torus of `X` which is the sum of a family of linear Fredholm operators and a
compact quadratic term, and which is equivariant for the circle of constant gauge
transformations. Such a map has more structure than its zero set: its restrictions to large
finite-dimensional subbundles extend to maps of spheres, and their equivariant stable homotopy
class does not depend on the choices. This roadmap builds that class for Fredholm maps with
compact perturbation in general, applies it to the monopole map, where the class is the
*Bauer–Furuta invariant*, adds the `Pin(2)` symmetry that a spin structure provides, and derives
the two restrictions on the intersection form of a smooth four-manifold that follow from
equivariant K-theory.

The headline theorems are these.

- **Finite-dimensional approximation.** Let `G` be a compact Lie group, `Y` a compact `G`-space,
  `E′` a `G`-Hilbert bundle over `Y`, `H` an orthogonal `G`-Hilbert space, and `f = l + c : E′ → H`
  an equivariant map, where `l` is fibrewise linear and Fredholm and `c` is continuous and maps
  bounded sets to relatively compact sets. If preimages of bounded sets under `f` are bounded, then
  `f` is proper, it extends to the fibrewise one-point compactifications, and it determines a
  class `[f]` in the equivariant stable cohomotopy set `π⁰_G(Y; l)`, a colimit of sets of pointed
  `G`-homotopy classes of maps from Thom spaces of the finite-rank bundles `l⁻¹(V)` to the spheres
  `V⁺`. The class does not depend on the decomposition `f = l + c`, it is invariant under
  homotopies with a uniform bound, and it is trivial if `f` has no zero.
- **The Bauer–Furuta invariant.** For a closed connected oriented smooth four-manifold `X` and a
  Spinᶜ structure `𝔰`, the monopole map has the boundedness property, and its class
  `BF(X, 𝔰) ∈ π⁰_{S¹}(T; l)` over the Picard torus `T` is independent of the Riemannian metric, the
  reference connection and the Sobolev order. If `b⁺ > b₁ + 1`, a homology orientation determines
  a map from this set to `ℤ` which sends `BF(X, 𝔰)` to the Seiberg–Witten invariant of `𝔰`.
- **Characteristic classes of definite manifolds.** If `b⁺(X) = 0`, then
  `c₁(𝔰)² + b₂(X) ≤ 0` for every Spinᶜ structure `𝔰`, and consequently `κ·κ + b₂(X) ≤ 0` for
  every characteristic element `κ` of the intersection form. There is no hypothesis on the
  fundamental group or on `b₁`.
- **Furuta's theorem.** Let `X` be a closed connected oriented smooth four-manifold which admits
  a spin structure, with second Betti number `b₂` and signature `σ`. If `b₂ ≠ 0`, then
  `b₂ ≥ (10/8)|σ| + 2`. In Mathlib's vocabulary for the intersection form: if `X` is simply
  connected, its intersection form is even and `b₂ ≠ 0`, then `4 b₂ ≥ 5|σ| + 8`.

The [SeibergWittenTheory](../SeibergWittenTheory/README.md) roadmap supplies the configuration
space, the global Coulomb slice, the Weitzenböck formula, the a priori estimates, the family of
Dirac operators over the Picard torus and the Seiberg–Witten invariants. The
[TopologicalKTheory](../TopologicalKTheory/README.md) roadmap supplies equivariant K-theory, the
Thom isomorphism for representations and the K-theoretic degree of a map of representation
spheres. The [SpinGeometry](../SpinGeometry/README.md) roadmap supplies the quaternionic
structures on the spinor bundles of a spin four-manifold, and
[IndexTheory](../IndexTheory/README.md) supplies Fredholm normal forms and Rokhlin's theorem. The
[FourManifolds](../FourManifolds/README.md) roadmap supplies Spinᶜ structures and the
intersection form, and it combines the inequality for definite manifolds proved here with
Elkies' theorem from
[OddUnimodularLatticesAndShadows](../OddUnimodularLatticesAndShadows/README.md) into Donaldson's
theorem for arbitrary fundamental group.

Layer 1 treats Fredholm maps with compact perturbation over a base and their stable cohomotopy
classes, including Kuiper's theorem. Layer 2 constructs the monopole map on the Coulomb slice,
proves its boundedness property, defines the Bauer–Furuta invariant and compares it with the
Seiberg–Witten invariant. Layer 3 proves the inequality for definite manifolds. Layer 4 treats
`Pin(2)` and proves Furuta's theorem.

## Conventions

- **Manifolds.** `X` is a nonempty, connected, compact, boundaryless, oriented smooth
  four-manifold with a smooth Riemannian metric `g`, as in SeibergWittenTheory. `b₁` is its first
  Betti number, `b⁺` and `b⁻` are the dimensions of maximal positive and negative definite
  subspaces of the cup form on `H²(X; ℝ)`, `b₂ = b⁺ + b⁻` and `σ = b⁺ − b⁻`.
- **Spinᶜ data.** `𝔰` is a Spinᶜ structure with spinor bundles `W⁺`, `W⁻` and determinant line
  `L`; `c₁(𝔰) = c₁(L) ∈ H²(X; ℤ)` and `c₁(𝔰)² = ⟨c₁(𝔰) ⌣ c₁(𝔰), [X]⟩`. Clifford multiplication,
  the map `C` on self-dual forms, the quadratic map `q : W⁺ → iΛ⁺`, the gauge action
  `(A, ψ) ↦ (A − 2u⁻¹du, uψ)`, the rule `∇_{A+a} = ∇_A + a/2` on spinors for a change `a` of the
  connection on `L`, and the curvature normalisation `c₁(L) = [iF_A/2π]` are those of
  SeibergWittenTheory. The Seiberg–Witten equations are `D_A⁺ψ = 0` and `F_A⁺ = q(ψ)`.
- **The Dirac index.** `δ(𝔰) = ind_ℂ D_A⁺ = (c₁(𝔰)² − σ)/8`, an integer of either sign.
- **Sobolev order.** `s` is an integer with `s ≥ 5`. Configurations lie in `H^s` and the equations
  take values in `H^{s−1}`. SeibergWittenTheory allows every `s ≥ 3`, and each statement quoted
  from it is used here at an order `s ≥ 5`, which it covers. The stronger condition is used in
  one place, §2.2: the boundedness property concerns the inhomogeneous equations
  `μ(e) = (φ, ω)` with an arbitrary right side in `H^{s−1}`, and its pointwise argument needs
  `D⁻φ ∈ H^{s−2} ⊂ C⁰` and `ψ ∈ C²`, both of which hold exactly when `s − 2 > 2`.
  SeibergWittenTheory §§5.2 and 5.3 treat `φ = 0` with a perturbation `η ∈ H^s`, where a
  bootstrap from `L^p` bounds suffices and `s ≥ 3` is enough. The comparison of §2.4 takes the
  moduli spaces, the regular perturbations and the invariants of SeibergWittenTheory at the same
  order `s ≥ 5` as the monopole map, so no comparison between different orders is needed.
- **Sobolev norms.** The fibre of a Sobolev bundle over the point `[A₀ + h]` of the Picard torus
  carries the `H^s` norm defined by the covariant derivatives of the connection `A₀ + h`. A gauge
  transformation `u` carries the norm of `A₀ + h` to that of `A₀ + h − 2u⁻¹du`, so the harmonic
  gauge transformations act by fibrewise isometries. For a fixed `h` this norm is equivalent to
  the one of SeibergWittenTheory §4.1, uniformly over a compact set of `h`.
- **Groups.** `G` is a compact Lie group. `S¹` is the group of unit complex numbers. `Pin(2)` is
  the subgroup `S¹ ∪ j S¹` of the unit quaternions `Sp(1)`; in it `j² = −1` and `j z j⁻¹ = z̄`.
- **Representations.** Representations on real Hilbert spaces are orthogonal and continuous for
  the strong operator topology. `ℝ` is the trivial representation; `ℂ` is the representation of
  `S¹` by multiplication; `ℝ̃` is the real line on which `Pin(2)` acts through
  `Pin(2)/S¹ = {±1}`; `ℍ` is the quaternions with `Pin(2)` acting by left multiplication. In the
  complex representation ring of `Pin(2)`, `c̃ = ℝ̃ ⊗ ℂ` and `h` is `ℍ` with the complex structure
  of right multiplication by `i`.
- **Hilbert bundles.** A *Hilbert bundle* is a locally trivial bundle whose fibre is a separable
  real Hilbert space and whose transition maps are continuous into the orthogonal group with the
  norm topology. In a `G`-Hilbert bundle over a `G`-space, `G` acts continuously by fibrewise
  linear isometries covering the action on the base.
- **Spheres.** For a real Hilbert space `H`, `H⁺ = H ∪ {∞}` has the topology in which the
  neighbourhoods of `∞` are the complements of the closed bounded sets; for finite-dimensional
  `V` it is the one-point compactification `S^V`, Mathlib's `OnePoint V`. For a Hilbert bundle
  `E′` over a compact space, `T(E′) = E′ ∪ {∞}` is topologised in the same way, and for a vector
  bundle of finite rank it is the Thom space. The base point is `∞`. `[A, B]^G` is the set of
  pointed `G`-homotopy classes of pointed `G`-maps.
- **Fredholm maps.** A bounded linear map is *Fredholm* when its kernel and cokernel are
  finite-dimensional (Mathlib's `ContinuousLinearMap.IsFredholm`); its index is
  `dim ker − dim coker` over `ℝ`. A *compact map* is a continuous, in general nonlinear, map
  which sends bounded sets to relatively compact sets.
- **Degrees.** The degree of a pointed map `S^m → S^n` is the usual integer if `m = n`, and is
  defined to be `0` if `m ≠ n`.

## Layer 1: Fredholm maps with compact perturbation and their stable classes

Throughout this layer `Y` is a compact Hausdorff `G`-space, `E′ → Y` a `G`-Hilbert bundle and
`H` a separable orthogonal `G`-Hilbert space. A *Fredholm family* is a `G`-map `l : E′ → H`
which is linear on each fibre, with each `l_y` Fredholm, and which in local trivialisations of
`E′` is continuous into the bounded operators with the norm topology.

### 1.1 Boundedness and properness

Let `l` be a Fredholm family and `c : E′ → H` a compact `G`-map, and put `f = l + c`. Say that
`f` has the *boundedness property* when for every `R` there is `R′` with `‖e‖ ≤ R′` whenever
`‖f(e)‖ ≤ R`. Prove (Bauer and Furuta, Lemma 2.2, for `Y` a point; the parametrised case is the
same argument over a compact base):

- The restriction of `f` to a closed set of bounded fibre norm is proper: it is a closed map with
  compact fibres.
- If `f` has the boundedness property, then `f` is proper, and it extends to a continuous
  pointed `G`-map `f⁺ : T(E′) → H⁺`.
- If `l − l′` is fibrewise a compact operator and `c′ = c + l − l′`, then `l′` is a Fredholm
  family, `c′` is a compact map and `f = l′ + c′`; conversely any two decompositions of `f` are
  related in this way, and `(1 − t) l + t l′` is a Fredholm family over `Y × [0, 1]`.

*Route.* For a sequence `eₙ` of bounded norm with `f(eₙ)` convergent, pass to a subsequence with
`c(eₙ)` convergent; then `l(eₙ)` converges, and since `l` is Fredholm, with a bounded inverse on
the orthogonal complement of its kernel, the components of `eₙ` in that complement converge and
those in the finite-dimensional kernel have a convergent subsequence.

**Checks.**
- `H′ = H = ℝ`, `l = 1`, `c(x) = −x + arctan x`: `l` is Fredholm and `c` is a compact map, but
  `f = arctan` has bounded image, the boundedness property fails, the preimage of `[−2, 2]` is
  `ℝ`, and `f` is not proper. Its restriction to each `[−R, R]` is proper, as the first statement
  says.
- The Fredholm hypothesis is needed: for `l = 0` on an infinite-dimensional space and `c` a
  compact map, the preimage under `f = c` of the compact closure of the image of the unit ball
  contains the unit ball, which is not compact.
- If `f(e) ≠ 0` for all `e` and `f` is proper, then `inf ‖f‖ > 0`, because the image of `f` is
  closed.

*Needs:* IndexTheory §1.1; Mathlib `ContinuousLinearMap.IsFredholm`, `IsCompactOperator`,
`IsProperMap`, `OnePoint`.

### 1.2 Admissible subspaces and stabilised kernels

Call a finite-dimensional `G`-invariant subspace `V ⊆ H` *admissible* for `l` when
`V + im(l_y) = H` for every `y ∈ Y`. Prove:

- Admissible subspaces exist, every finite-dimensional invariant subspace containing an
  admissible one is admissible, and every finite-dimensional subspace of `H` lies within any
  given distance of an invariant finite-dimensional subspace. Hence the admissible subspaces form
  a directed set whose union is dense in `H`.
- For admissible `V`, `F(V) = l⁻¹(V) ⊆ E′` is a `G`-vector bundle over `Y` of rank
  `ind l + dim V`, and the class `[F(V)] − [Y × V]` in the equivariant real K-theory of `Y` does
  not depend on `V`. It is the *index bundle* `ind l`.
- For admissible `V ⊆ W` with `U = V^⊥ ∩ W`, the map `pr_U ∘ l` restricts to an isomorphism from
  the orthogonal complement of `F(V)` in `F(W)` onto `Y × U`. This gives an isomorphism
  `F(W) ≅ F(V) ⊕ (Y × U)` of `G`-vector bundles and a pointed `G`-homeomorphism
  `T F(W) ≅ U⁺ ∧ T F(V)`, compatible with a third subspace `W ⊆ W′`.

**Checks.**
- `Y` a point, `l` surjective: `V = 0` is admissible and `F(0) = ker l`.
- `Y` a point, `l` injective with cokernel of dimension `b`: an admissible `V` has dimension at
  least `b`, and `F(V)` has dimension `dim V − b`.
- If the dimension of `ker l_y` jumps, `ker l` is not a bundle while `F(V)` is.

*Needs:* §1.1; TopologicalKTheory T6.1, T6.5; IndexTheory §1.1.

### 1.3 Equivariant stable cohomotopy sets

For a Fredholm family `l` define

```text
π⁰_G(Y; l) = colim_V [ T F(V), V⁺ ]^G,
```

the colimit over the admissible subspaces of §1.2, where for `V ⊆ W = U ⊕ V` the transition map
sends the class of `φ` to the class of `id_{U⁺} ∧ φ` under `T F(W) ≅ U⁺ ∧ T F(V)`. Prove:

- The transition maps are well defined and compose, so the colimit exists as a pointed set, with
  base point the class of the constant map.
- **Homotopy invariance.** For a Fredholm family `l` over `Y × [0, 1]` the restrictions to the two
  ends are bijections `π⁰_G(Y × [0, 1]; l) → π⁰_G(Y; l_i)`. Consequently a path of Fredholm
  families induces a bijection between the sets of its ends, and paths that are homotopic
  relative to their ends induce the same bijection.
- **Functoriality.** A `G`-map `Y′ → Y` of compact spaces and a closed subgroup `K ≤ G` induce
  restriction maps `π⁰_G(Y; l) → π⁰_G(Y′; l|_{Y′})` and `π⁰_G(Y; l) → π⁰_K(Y; l)`, compatible
  with each other and with homotopy invariance.
- **Stabilisation.** For a `G`-Hilbert space `H₁` the family `l ⊕ id` from `E′ ⊕ (Y × H₁)` to
  `H ⊕ H₁` has `π⁰_G(Y; l ⊕ id) ≅ π⁰_G(Y; l)`, and likewise with `id` replaced by a family of
  linear isomorphisms.
- **A point.** For `Y` a point and `l : H′ → H`, an element of `π⁰_G(pt; l)` is represented by a
  pointed `G`-map `(l⁻¹V)⁺ → V⁺` between representation spheres.
- If the fixed space `H^G` is infinite-dimensional, `π⁰_G(Y; l)` is an abelian group under the
  pinch sum in a fixed coordinate.

**Checks.**
- `G` trivial, `Y` a point, `l = id`: the set is `colim_V [V⁺, V⁺] = ℤ`, by the degree.
- `G` trivial, `Y` a point, `l` surjective with kernel of dimension `1`: the set is
  `colim_n [S^{n+1}, S^n] = ℤ/2`.
- `G = S¹`, `Y` a point, `l = id` on a Hilbert sum of copies of `ℂ`: the classes are those of
  pointed `S¹`-maps `(ℂⁿ)⁺ → (ℂⁿ)⁺`, and restriction to the trivial subgroup sends the class of
  the identity to `1 ∈ ℤ`.

*Needs:* §1.2; TopologicalKTheory T6.1, T6.2; Tau Ceti `TauCeti.thomSpace`.

### 1.4 The class of a map with the boundedness property

Let `f = l + c` have the boundedness property. For a finite-dimensional invariant `W ⊆ H`, let
`S(W^⊥)` be the unit sphere of the orthogonal complement and `ρ_W : H⁺ ∖ S(W^⊥) → W⁺` the
`G`-equivariant retraction of the form `ρ_W(x) = λ(x) · pr_W(x)` with `λ(x) > 0` for
`x ∉ W^⊥`, which sends `x ∈ W^⊥` to `0` if `‖x‖ < 1` and to `∞` if `‖x‖ > 1`. Prove (Bauer and
Furuta, Lemmas 2.3 and 2.5 and Theorem 2.6):

- **Suspension lemma.** There is an admissible `V` such that for every finite-dimensional
  invariant `W = U ⊕ V ⊇ V`: `f⁺(T F(W))` does not meet `S(W^⊥)`, and
  `ρ_W ∘ f⁺|_{T F(W)}` is pointed `G`-homotopic to `id_{U⁺} ∧ (ρ_V ∘ f⁺|_{T F(V)})`.
- **The class.** The class `[f] ∈ π⁰_G(Y; l)` of `ρ_V ∘ f⁺|_{T F(V)}` does not depend on `V`.
- **Independence of the decomposition.** If `f = l + c = l′ + c′`, the bijection
  `π⁰_G(Y; l) ≅ π⁰_G(Y; l′)` of the path `(1 − t) l + t l′` carries one class to the other.
- **Homotopy invariance.** If `f_t = l_t + c_t` is a map over `Y × [0, 1]` of the same kind with
  the boundedness property, the classes of `f₀` and `f₁` correspond under the bijection of §1.3.
- **Naturality.** `[f]` restricts to the class of the restricted map along `Y′ → Y` and along
  `K ≤ G`, and `[f ⊕ A] = [f]` under the stabilisation bijection of §1.3 for a family `A` of
  linear isomorphisms.
- **Zeros.** If `f(e) ≠ 0` for every `e ∈ E′`, then `[f]` is the base point.

*Route.* On a disc bundle `D` containing `f⁻¹` of the unit ball, `c(D)` is relatively compact, so
for large `V` every `c(e)` with `e ∈ D` is within `1/2` of `V`. For `e ∈ F(W)`,
`(1 − pr_W) f(e) = (1 − pr_W) c(e)`, which has norm less than `1` on `D`, and `‖f(e)‖ > 1` off
`D`; so `f(e) ∉ S(W^⊥)`. The homotopy of the lemma is the linear homotopy between `c` and its
projection to `V`. For the last statement `inf ‖f‖ = ε > 0` by §1.1, and for large `V` the map
`ρ_V ∘ f⁺` does not take the value `0`, so it is homotopic to the constant map through the
contraction of `V⁺ ∖ {0}` to `∞`.

**Checks.**
- A linear isomorphism `f = l`: `V = 0`, `F(0) = 0`, and `[f]` is the class of the identity of
  `S⁰`.
- `H′ = H = ℝ`, `f(x) = x³ − x`, with the decompositions `l = −1`, `c(x) = x³` and `l′ = 1`,
  `c′(x) = x³ − 2x`. For `V = ℝ` the representative is `f⁺` itself, of degree `1`, in both cases,
  and the path `(1 − t) l + t l′` consists of Fredholm maps because every linear map of `ℝ` is
  Fredholm. Relative to `V = 0`, where the class of a linear isomorphism is the identity of `S⁰`,
  the class of `f` is `−1` times that of `l` and `+1` times that of `l′`: the transition from
  `V = 0` to `V = ℝ` is twisted by `l`.
- `f(x) = x² + 1` on `ℝ` with `l = 0` is proper and has no zero; `V = ℝ` is the only admissible
  subspace, and the class is the degree `0` of `f⁺`, the base point.

*Needs:* §§1.1–1.3.

### 1.5 Kuiper's theorem and trivialisations of the target

Prove **Kuiper's theorem**: for an infinite-dimensional separable Hilbert space `ℋ` over `ℝ` or
`ℂ`, the group of orthogonal, respectively unitary, operators of `ℋ` with the norm topology is
contractible (Kuiper, *The homotopy type of the unitary group of Hilbert space*). Deduce:

- Every Hilbert bundle with fibre `ℋ` over a finite CW complex `Y` is trivial, and any two
  trivialisations are homotopic through trivialisations. The construction is cell by cell and
  uses only the vanishing of the homotopy groups of the structure group.
- Let `G = S¹` act trivially on `Y`, and let `E = E_ℂ ⊕ E_ℝ` be the sum of a complex Hilbert
  bundle with `S¹` acting by scalars and a real Hilbert bundle with trivial action, both with
  infinite-dimensional fibres. Then `E` has an `S¹`-equivariant trivialisation `E ≅ Y × H`, unique
  up to homotopy.
- For a Fredholm family `l : E′ → E`, a compact map `c` and `f = l + c` with the boundedness
  property, all over a finite CW complex with trivial action as above, the set
  `π⁰_{S¹}(Y; τ ∘ l)` and the class `[τ ∘ f]` do not depend on the equivariant trivialisation
  `τ`, up to the bijection of §1.3 induced by a homotopy of trivialisations. They are written
  `π⁰_{S¹}(Y; l)` and `[f]`.

**Checks.**
- The statement fails in finite dimensions: `π₁(U(n)) = ℤ`, and the complex line bundle of
  degree `1` over `S²` is not trivial.
- Over the circle, the real Hilbert bundle with clutching map `−1` is trivial: writing `ℋ` as a
  Hilbert sum of planes, rotation by `πt` in every plane is a norm-continuous path from `1` to
  `−1`. In finite odd dimension `−1` has determinant `−1` and no such path exists.
- The second statement uses both the complex and the real case of the theorem, since an
  `S¹`-equivariant isometry of `H_ℂ ⊕ H_ℝ` is a pair of a unitary and an orthogonal operator.

*Needs:* §§1.3, 1.4; TopologicalKTheory T6.4; IndexTheory §1.5.

### Examples

For `Y` a point, `G` trivial and `f = l + c` with the boundedness property, `[f]` is the element
of the stable homotopy group of spheres of degree `ind l` that Schwarz attached to `f`. For
`ind l = 0` it is the Leray–Schauder degree of `f`.

### Dependencies

IndexTheory §§1.1, 1.5 for Fredholm normal forms and the unitary group; TopologicalKTheory T6.1,
T6.2, T6.4, T6.5 for equivariant bundles, principal bundles and stabilised kernels.

## Layer 2: the monopole map

### 2.1 The monopole map over the Picard torus

Fix a smooth reference connection `A₀` on `L`. Let `ℋ¹_i × B × F` be the Coulomb slice of
SeibergWittenTheory §4.3: `ℋ¹_i` the imaginary harmonic one-forms, `B` the coexact imaginary
one-forms of class `H^s` and `F = H^s(W⁺)`. Put `𝒲 = H^{s−1}(W⁻) × H^{s−1}(iΛ⁺)` and define

```text
μ̃(h, β, ψ) = ( D⁺_{A₀+h+β} ψ ,  F⁺_{A₀} + d⁺β − q(ψ) ).
```

Prove:

- **Residual symmetry.** `μ̃` is equivariant for the group `S¹ × ℤ^{b₁}` of constants and of the
  harmonic gauge transformations `u_n` of SeibergWittenTheory §4.3, acting by
  `z · (h, β, ψ) = (h, β, zψ)`, `u_n · (h, β, ψ) = (h − 2u_n⁻¹du_n, β, u_nψ)` on the source and by
  `(φ, ω) ↦ (zφ, ω)`, `(φ, ω) ↦ (u_nφ, ω)` on the target.
- **The bundles.** The quotients `𝒜 = (ℋ¹_i × B × F)/ℤ^{b₁}` and `𝒞 = (ℋ¹_i × 𝒲)/ℤ^{b₁}` are
  `S¹`-Hilbert bundles over the Picard torus `T` of SeibergWittenTheory §9.1, with the norms of
  the Conventions, for which `ℤ^{b₁}` acts by isometries. Over a small ball in `ℋ¹_i` the
  identity maps between the fibres over its points are linear isomorphisms depending
  norm-continuously on `h`, and their orthogonal parts in the polar decomposition are the local
  trivialisations. `S¹` acts
  trivially on `T`, by scalars on the spinor summands and trivially on the form summands. The
  spinor summands are the Sobolev bundles of the Dirac family of SeibergWittenTheory §9.2, and
  `μ̃` descends to a fibre-preserving `S¹`-map `μ : 𝒜 → 𝒞`, the *monopole map*.
- **Decomposition.** `μ = l + c` with `l_h(β, ψ) = (D⁺_{A₀+h}ψ, d⁺β)` and
  `c_h(β, ψ) = (β·ψ/2, F⁺_{A₀} − q(ψ))`, where `β·ψ` is Clifford multiplication. Here `l` is a
  Fredholm family, and `c` is a compact
  map: it is the constant `F⁺_{A₀}` plus a continuous quadratic map into `H^s`, followed by the
  compact inclusion `H^s ⊂ H^{s−1}`.
- **Index.** `d⁺ : B → H^{s−1}(iΛ⁺)` is injective with closed range and cokernel the self-dual
  harmonic forms `ℋ⁺`, of dimension `b⁺`. The index bundle of `l` is the realification of the
  index class of the Dirac family minus the trivial bundle `ℋ⁺`, and its rank is `2δ(𝔰) − b⁺`.
- **Fixed points.** On the fixed set `ψ = 0` of `S¹`, `μ` is the affine map
  `β ↦ F⁺_{A₀} + d⁺β` in each fibre.
- **The form of Bauer and Furuta.** Their monopole map is defined over the same torus on all
  one-forms `a`, with the two additional components `a_harm` and `d*a`. In the Hodge
  decomposition `a = a_harm + df + β` and with `y = (a_harm, df)` it is
  `(β, ψ; y) ↦ (g(β, ψ, y), Λy)`, where `Λ(a_harm, df) = (a_harm, d*df)` is a linear isomorphism
  and `g(β, ψ, 0) = μ(β, ψ)` at the connection `A₀ + h`. The homotopy `(g(β, ψ, τy), Λy)` has the
  boundedness property uniformly in `τ` (§2.2, with the closed form `τy` added to the
  connection), and by the homotopy invariance and the stabilisation of §1.4 the two maps have
  the same class.

**Checks.**
- Equivariance of the Dirac component: `D_{A − 2u⁻¹du}(uψ) = u D_Aψ`, since the change of the
  spinor connection is `−u⁻¹du` and `du·ψ − u (u⁻¹du)·ψ = 0`.
- `d⁺β = 0` for coexact `β` gives `0 = ∫ dβ ∧ dβ = −‖dβ‖²` because `dβ` is anti-self-dual, so
  `β` is closed and coexact, hence `0`.
- The rank of the index bundle is `d + 1 − b₁`, where `d = 2δ + b₁ − 1 − b⁺` is the expected
  dimension of the moduli space: the zero set of `μ` fibres over `T` with fibres of that
  dimension and carries the free circle action away from `ψ = 0`.
- K3 with its spin structure: `δ = 2`, `b⁺ = 3`, rank `1`, and `d = 0`.

*Needs:* §1.1; SeibergWittenTheory §§1.3, 2.3, 3.1, 3.3, 3.4, 4.1, 4.3, 9.1, 9.2;
ComplexKahlerGeometry §5.7.

### 2.2 The boundedness property

Prove that the monopole map has the boundedness property of §1.1, uniformly over `T`: for every
`R` there is `R′`, depending on `R`, `g`, `A₀` and `s`, such that `‖μ(e)‖_{H^{s−1}} ≤ R` implies
`‖e‖_{H^s} ≤ R′` (Bauer and Furuta, Proposition 3.1). The same holds uniformly for a compact
smooth family of metrics and reference connections, and with `A₀` replaced by `A₀ + y′` for
closed imaginary one-forms `y′` in a bounded subset of `H^s`.

*Route.* Let `μ(h, β, ψ) = (φ, ω)` with `A = A₀ + h + β`. The Weitzenböck formula of
SeibergWittenTheory §3.2 with `F_A⁺ = q(ψ) + ω` gives at a maximum of `|ψ|²`

```text
Scal |ψ|²/4 + |ψ|⁴/4 ≤ |D_A⁻φ| |ψ| + |ω| |ψ|²/√2,
```

where `|D_A⁻φ| ≤ |D⁻_{A₀+h}φ| + |β| |φ|/2`. Since `s − 2 > 2`, the Sobolev embedding bounds
`D⁻_{A₀+h}φ`, `φ` and `ω` in `C⁰` by `R`. The estimate
`‖β‖_{W^{1,p}} ≤ C ‖d⁺β‖_{L^p}` for coexact `β` and some `p > 4`, with
`d⁺β = ω − F⁺_{A₀} + q(ψ)`, bounds `‖β‖_{C⁰}` by `C(1 + R + ‖ψ‖²_{C⁰})`. Together these give a
polynomial inequality `‖ψ‖⁴_{C⁰} ≤ C(R)(1 + ‖ψ‖³_{C⁰})`, hence a bound on `‖ψ‖_{C⁰}` and on
`‖β‖_{C⁰}`. The bootstrap of SeibergWittenTheory §5.3, applied to the elliptic operator
`D⁺_{A₀+h} ⊕ d⁺` with the quadratic terms on the right, raises this to `H^s`. The harmonic
parameter `h` ranges over a compact parallelotope.

**Checks.**
- On `ψ = 0`: `‖β‖_{H^s} ≤ C ‖d⁺β‖_{H^{s−1}}`, the elliptic estimate on coexact forms, with no
  condition on `b⁺` or `b₁`.
- The quartic term is needed: for the map `(β, ψ) ↦ (D⁺_{A₀+β}ψ, d⁺β)` without `q`, the preimage
  of `0` contains `{0} × ker D⁺_{A₀}`, which is unbounded when `δ > 0`.
- With `φ = 0` and `ω = 0` the inequality is `|ψ|² ≤ −Scal` at a maximum, the bound of
  SeibergWittenTheory §5.2 at `η = 0`.
- The condition `s ≥ 5` is used for `H^{s−2} ⊂ C⁰` in dimension four.

*Needs:* §2.1; SeibergWittenTheory §§3.2, 5.2, 5.3; ComplexKahlerGeometry §5.7.

### 2.3 The Bauer–Furuta invariant

Define `BF(X, 𝔰) = [μ] ∈ π⁰_{S¹}(T; l)` by §§1.4 and 1.5, the target `𝒞` being trivialised by
Kuiper's theorem. Prove (Bauer and Furuta, Theorem 1.1 and Corollary 3.2):

- **Invariance.** The class does not depend on `A₀` or on the metric `g`, where the sets for
  two choices are identified by the bijection of §1.3 along a path of choices; the space of
  these choices is contractible, so the identification is canonical. It does not depend on
  `s ≥ 5`, the sets for `s` and `s + 1` being identified by the inclusions of the Sobolev
  completions. An orientation-preserving
  diffeomorphism carrying `𝔰′` to `𝔰` carries `BF(X′, 𝔰′)` to `BF(X, 𝔰)`.
- **A fibre.** For `t ∈ T` the restriction `BF(X, 𝔰)|_t ∈ π⁰_{S¹}(pt; l_t)` is the class of the
  fibre of `μ` over `t`. There are natural numbers `a` and `n` with `n + δ(𝔰) ≥ 0` and a pointed
  `S¹`-map

  ```text
  φ : (ℝ^a ⊕ ℂ^{n+δ})⁺ → (ℝ^{a+b⁺} ⊕ ℂⁿ)⁺
  ```

  representing it, whose restriction to the fixed points `(ℝ^a)⁺ → (ℝ^{a+b⁺})⁺` is pointed
  homotopic to the one-point compactification of an injective linear map. If `b⁺ = 0`, that
  restriction has degree `±1`.
- **Zeros.** If `BF(X, 𝔰)` is not the base point, then the Seiberg–Witten equations of `𝔰` have a
  solution for every metric.

*Route for the fibre.* An admissible `V = V_ℝ ⊕ V_ℂ` in `H^{s−1}(iΛ⁺) ⊕ H^{s−1}(W⁻)` gives
`F(V) = (d⁺)⁻¹(V_ℝ) ⊕ (D⁺)⁻¹(V_ℂ)`, of dimensions `dim V_ℝ − b⁺` and `dim_ℂ V_ℂ + δ`. On the fixed
points the map is `β ↦ ρ_V(F⁺_{A₀} + d⁺β)`, a positive rescaling of an injective affine map, and
scaling the constant term to `0` is a homotopy through proper maps.

**Checks.**
- `X = S⁴` with the round metric: `T` is a point, `δ = 0`, `b⁺ = 0` and `l` is an isomorphism.
  The maps `l + t·c`, `0 ≤ t ≤ 1`, have the boundedness property uniformly in `t`, because the
  term `Scal |ψ|²/4` of §2.2 is positive and the quartic term becomes `t²|ψ|⁴/4 ≥ 0`; so the
  class is that of `l`, the identity of `S⁰`.
- The fixed-point map for `b⁺ > 0` is not surjective, so it is null-homotopic as a map of
  spheres; this is the reducible solutions being avoided after perturbation.
- A change of `A₀` by a harmonic form translates `T` and does not change the family.

*Needs:* §§1.3, 1.4, 1.5, 2.1, 2.2; SeibergWittenTheory §§4.3, 9.1, 9.2.

### 2.4 Comparison with the Seiberg–Witten invariant

Let `b⁺ > b₁ + 1` and let `o` be a homology orientation of `X` in the sense of
SeibergWittenTheory §7.1, an orientation of `H⁰ ⊕ H¹ ⊕ H⁺`. Define `t_o : π⁰_{S¹}(T; l) → ℤ` as
follows (Bauer and Furuta, Proposition 3.3 and its proof). Let `d = 2δ + b₁ − 1 − b⁺`. If `d` is
negative or odd, `t_o = 0`. If `d = 2m ≥ 0`, represent a class by a pointed `S¹`-map
`φ : T F(V) → V⁺` and compose with the inclusion `V⁺ → (V ⊕ ℂ^m)⁺`, where `S¹` acts on `ℂ^m` by
scalars. The fixed points of the source have dimension `b₁ + a` and those of the target
`a + b⁺ ≥ b₁ + a + 2`, so the composite is equivariantly homotopic, by a homotopy unique up to
homotopy, to a map `φ′` which is smooth near its zeros, sends the fixed points off `0` and is
transverse to `0`; the preimage of `0` is a finite set of free `S¹`-orbits, and `t_o` is the sum
of their signs, defined as follows.

*The sign of an orbit.* Let `e ∈ F(V)_t` be a zero of `φ′` and `ξ_e` the velocity at `e` of the
action of `S¹`. The map

```text
Λ_e : T_t T ⊕ F(V)_t → ℝe₀ ⊕ V ⊕ ℂ^m,    Λ_e(v) = ( ⟨ξ_e, v⟩ e₀ , dφ′_e(v) )
```

is a linear isomorphism. Write `V = V_ℝ ⊕ V_ℂ` and `F(V)_t = F_ℝ ⊕ F_ℂ` for the fixed and the
complex parts. The model map `Λ⁰ = 0 ⊕ (pr_V ∘ l_t) : T_t T ⊕ F(V)_t → ℝe₀ ⊕ V ⊕ ℂ^m` has
kernel `T_t T ⊕ ker D⁺ = iH¹ ⊕ ker D⁺` and cokernel `ℝe₀ ⊕ iℋ⁺ ⊕ coker D⁺ ⊕ ℂ^m`, since
`d⁺ : F_ℝ → V_ℝ` is injective with cokernel `iℋ⁺`. Orient its determinant line
`det(iH¹) ⊗ det(ℝe₀ ⊕ iℋ⁺)* ⊗ (complex part)` by `h ⊗ (e₀ ∧ e₊)*` and the complex
orientations, where `e₀ ∧ h ∧ e₊` is the homology orientation `o`: this is the rule by which
SeibergWittenTheory §7.1 orients `det T`, with the same order of the summands and the same
conventions for stabilisations and exact sequences. The determinant line of `Λ_e` is identified
with that of `Λ⁰` along the segment `(1 − τ)Λ⁰ + τΛ_e`, a path of linear maps between two fixed
finite-dimensional spaces; it is also canonically `ℝ`, because `Λ_e` is an isomorphism. The sign
of the orbit is `+1` if these two orientations agree and `−1` otherwise. It does not depend on
the point `e` of the orbit.

Prove:

- `t_o` is well defined on the colimit, and `t_{−o} = −t_o`.
- `t_o(BF(X, 𝔰))` equals the component `r = 0` of the Seiberg–Witten invariant of
  SeibergWittenTheory §8.2, `⟨μ^m, [M]⟩` with the orientation of the moduli space `M` of §7.1
  there for the same `o` and with the class `μ` of §7.2 there. No further sign enters: both
  sides are defined by the same orientation rule, applied on one side to the linearisation `ℒ`
  of SeibergWittenTheory §3.5 and on the other to `Λ_e`.
- If `BF(X, 𝔰)` is the base point, every Seiberg–Witten invariant `SW^0` of `𝔰` vanishes.

*Route.* For a regular wall-free perturbation `η`, the map `μ − (0, η)` has the same class as
`μ`, and its zero set is the preimage of the compact moduli space in the slice. For large
admissible `V` the zero set of the approximation `pr_V ∘ (μ − (0, η))|_{F(V)}`, cut by `m`
generic sections of the standard-character line, is `C¹`-close to the corresponding cut of the
moduli space, so the two sets of orbits correspond. For the signs, three comparisons are needed.
First, at a point of the Coulomb slice the operator `ℒ = d₀* ⊕ d₁` of SeibergWittenTheory §3.5
is, after the homotopies of §7.1 there, the sum of the positive operator `d₀*d₀` on the
directions of the gauge orbits, which §7.1 there cancels, and of the map
`v ↦ (⟨ξ, v⟩ e₀, dμ(v))` on the tangent space of the slice, where `ξ = (0, iψ)` is the velocity
of the circle action and `⟨ξ, v⟩ e₀` is the component of `d₀*v` in the constants; this is the
infinite-dimensional form of `Λ_e`, with target in the order `iΩ⁰`, `iΩ⁺`, `W⁻` of §3.5 there.
Second, restriction to `F(V)` and projection to `V` is a finite stabilisation in the sense of
§7.1 there, under which determinant lines and their orientations correspond. Third, the `m`
sections of the standard-character line `(x, v) ∼ (u · x, u(x₀) v)` are `S¹`-maps to `ℂ^m` with
`S¹` acting by scalars, and the zero set of a transverse section of a complex line bundle, with
the complex orientation of its normal bundle, is dual to the first Chern class; this is the
positive normalisation of `μ` in SeibergWittenTheory §7.2. The orientation by `o` of Bauer and
Furuta is an orientation of `H¹ ⊕ H⁺`; it corresponds to `o` here by placing the canonical
generator `1` of `H⁰` first.

**Checks.**
- Dimensions: the free part of `T F(V)` has dimension `b₁ + a + 2(n + δ)` and the target
  `a + b⁺ + 2n + 2m`, so the preimage of a point has dimension `d + 1 − 2m = 1`, a union of
  circles, and `Λ_e` is a map between spaces of the same dimension `b₁ + a + 2(n + δ)`.
- The cone on the Hopf map, `φ : (ℂ²)⁺ → (ℝ³)⁺` with `φ(ψ) = (|ψ₁|² − |ψ₂|², 2 ψ₁ψ̄₂)` in
  `ℝ ⊕ ℂ = ℝ³`, has the shape of the representative for `b₁ = 0`, `δ = 2`, `b⁺ = 3`, `a = n = 0`,
  `m = 0`. The preimage of a nonzero point of `ℝ³` is one free orbit, so `t_o` of its class is
  `±1`; composing `φ` with a reflection of `ℝ³` changes the sign of `det dφ′_e` on the complement
  of `ξ_e` and hence the sign of the orbit, and so does replacing `o` by `−o`.
- `ℂP²` has `b⁺ = 1` and `b₁ = 0`, so the hypothesis fails; there the Seiberg–Witten invariant
  depends on a chamber (SeibergWittenTheory §8.3) while `BF` does not, and no `t_o` exists.
- For `d < 0` the regular moduli space is empty and the invariant is `0`, in agreement with
  `t_o = 0`.
- The order of the summands matters only for the real parts: moving the complex summands `V_ℂ`
  and `ℂ^m` past real summands changes no sign, because they have even real dimension.

*Needs:* §2.3; SeibergWittenTheory §§3.5, 6.3, 7.1, 7.2, 8.2, 8.3; Tau Ceti
`ContMDiff.isMeagre_image_criticalPoints_of_isFredholm`.

### Examples

For the K3 surface with its spin structure, `T` is a point and the representing map is
`(ℝ^a ⊕ ℂ^{n+2})⁺ → (ℝ^{a+3} ⊕ ℂⁿ)⁺`; `d = 0`, and `t_o(BF) = ±1` is the Seiberg–Witten invariant
of the canonical class.

### Dependencies

Layer 1; SeibergWittenTheory Layers 1 to 5 for the configuration space and the estimates, and
§§7.1, 7.2, 8.2, 9.1, 9.2 for orientations, the invariant and the Picard family.

## Layer 3: definite manifolds

### 3.1 Circle-equivariant maps with nonzero degree on fixed points

Let `a`, `m`, `n` be natural numbers and `φ : (ℝ^a ⊕ ℂ^m)⁺ → (ℝ^a ⊕ ℂⁿ)⁺` a pointed `S¹`-map
whose restriction to the fixed points `(ℝ^a)⁺ → (ℝ^a)⁺` has nonzero degree. Prove `m ≤ n`
(Bauer and Furuta, Lemma 3.8, the inequality).

*Route.* The map `φ ∧ φ` is an `S¹`-map between the spheres of the complex representations
`a·1 ⊕ m(t ⊕ t⁻¹)` and `a·1 ⊕ n(t ⊕ t⁻¹)`, and its fixed-point map has degree `D² ≠ 0`, where
`D` is the degree of the fixed-point map of `φ`. With `u = (1 − t)(1 − t⁻¹)`, the restriction
identity of TopologicalKTheory T6.10 reads `α · u^m = D² · uⁿ` in `R(S¹) = ℤ[t, t⁻¹]`, where `α`
is the K-theoretic degree. If `m > n` then `α · u^{m−n} = D²`, which is false at `t = 1`.

**Checks.**
- For `m ≤ n` the inclusion is such a map, of degree `1` on fixed points.
- The constant map to `∞` is equivariant for every `m` and `n`; its fixed-point degree is `0`.
- `a = 0`: a pointed `S¹`-map `(ℂ^m)⁺ → (ℂⁿ)⁺` with `φ(0) = 0` exists only for `m ≤ n`, a form
  of the Borsuk–Ulam theorem for the circle.
- `m = n` and `φ = g ∧ id` with `g` a map of `(ℝ^a)⁺` of degree `2`: the identity reads
  `α · uⁿ = 4 uⁿ`, and `α = 4` is the K-theoretic degree of `φ ∧ φ`.

*Needs:* TopologicalKTheory T6.2, T6.7, T6.10.

### 3.2 The inequality for definite manifolds

Let `X` be a closed connected oriented smooth four-manifold with `b⁺(X) = 0`. Prove (Bauer and
Furuta, Corollary 3.9):

- For every Spinᶜ structure `𝔰` on `X`, `δ(𝔰) ≤ 0`, that is `c₁(𝔰)² + b₂(X) ≤ 0`.
- For every characteristic element `κ` of the cup form on `H²(X; ℤ)` modulo torsion, that is,
  every `κ` with `κ·x ≡ x·x (mod 2)` for all `x`: `κ·κ + b₂(X) ≤ 0`.
- If instead `b⁻(X) = 0`, then `κ·κ ≥ b₂(X)` for every characteristic element `κ`.
- **On Tau Ceti's cup pairing.** Let `Q` be the form
  `TauCeti.HomologicalOrientation.cupPairing` of `X` on `H²(X; ℤ)`, for the identity map and
  degree two. If `Q(x, x) ≤ 0` for all `x`, then every `κ ∈ H²(X; ℤ)` with
  `Q(κ, x) ≡ Q(x, x) (mod 2)` for all `x` satisfies `Q(κ, κ) + rank H²(X; ℤ) ≤ 0`. This is the
  second statement, since `Q` is negative semidefinite exactly when `b⁺ = 0` and `Q` factors
  through `H²(X; ℤ)` modulo torsion; it is the declaration
  `intersectionForm_self_add_finrank_le_zero` of `Suggested.lean`.

No hypothesis is made on `π₁(X)` or on `b₁(X)`.

*Route.* By §2.3 the fibre of `BF(X, 𝔰)` over a point of `T` is represented by an `S¹`-map
`(ℝ^a ⊕ ℂ^{n+δ})⁺ → (ℝ^a ⊕ ℂⁿ)⁺` of degree `±1` on fixed points, so `n + δ ≤ n` by §3.1, and
`c₁² − σ = c₁² + b₂`. For the second statement, the image of `c₁(𝔰)` modulo torsion is
characteristic by the Wu formula, the characteristic elements form one coset of twice the
lattice, and twisting `𝔰` by a line bundle of class `x` changes `c₁` by `2x`; so every
characteristic element is the image of some `c₁(𝔰)` (FourManifolds §§4.1, 4.2). The third
statement is the second for `X` with the opposite orientation.

**Checks.**
- `X = #ₙ(−ℂP²)`: the characteristic elements are `Σ aᵢeᵢ` with all `aᵢ` odd, and
  `κ·κ = −Σ aᵢ² ≤ −n`, with equality for `aᵢ = ±1`.
- `S¹ × S³`: `b₁ = 1`, `b₂ = 0`, `κ = 0`, and the inequality is `0 ≤ 0`.
- The form `−E₈` has the characteristic element `0`, and `0 + 8 > 0`: no closed oriented smooth
  four-manifold has `b⁺ = 0` and intersection form `−E₈`, whatever its fundamental group.
- `ℂP²` has `b⁺ = 1` and `κ = h`, with `h·h + b₂ = 2 > 0`: the hypothesis `b⁺ = 0` is needed.

*Needs:* §§2.3, 3.1; SeibergWittenTheory §3.3; FourManifolds §§4.1, 4.2; Tau Ceti
`TauCeti.HomologicalOrientation.cupPairing`.

### Examples

For `X = (−ℂP²) # (S¹ × S³)` the Picard torus is a circle, `b⁺ = 0`, and the characteristic
elements `(2k + 1)e` satisfy `−(2k + 1)² + 1 ≤ 0`.

### Dependencies

Layer 2; TopologicalKTheory T6.10 for the K-theoretic degree; FourManifolds Layer 4 for Spinᶜ
structures and characteristic elements.

## Layer 4: the `Pin(2)` symmetry and Furuta's theorem

### 4.1 The group `Pin(2)` and its representation ring

Prove:

- **Irreducible representations.** The irreducible continuous complex representations of
  `Pin(2)` are the trivial one `1`, the sign `c̃`, and for each `k ≥ 1` the two-dimensional
  representation `h_k` induced from the character `t^k` of `S¹`; `h₁ = h` is the restriction of
  the standard representation of `SU(2) = Sp(1)`. The representation ring `R(Pin(2))` is free
  abelian on these classes.
- **Products.** `c̃² = 1`, `c̃ h_k = h_k`, and `h_k h_l = h_{k+l} + h_{|k−l|}` with
  `h₀ = 1 + c̃`.
- **Restriction to `S¹`.** `1, c̃ ↦ 1` and `h_k ↦ t^k + t^{−k}`; the kernel of
  `R(Pin(2)) → R(S¹)` is `ℤ · (1 − c̃)`.
- **Characters at `j`.** `χ_1(j) = 1`, `χ_{c̃}(j) = −1`, `χ_{h_k}(j) = 0`.
- **Exterior powers.** `Λ²h = 1`, so `λ₋₁(h) = 2 − h` and `λ₋₁(c̃) = 1 − c̃`; both `c̃` and `h` are
  self-dual.
- **Real forms.** `ℝ̃ ⊗_ℝ ℂ = c̃` and `ℍ ⊗_ℝ ℂ ≅ 2h`.

**Checks.**
- `h² = h₂ + 1 + c̃`: dimensions `4 = 2 + 1 + 1`; restricted to `S¹`,
  `(t + t⁻¹)² = t² + t⁻² + 2`; at `j`, `0 = 0 + 1 − 1`.
- `Λ²h` is `1` and not `c̃`: `j` acts on `h` with eigenvalues `i` and `−i`, of product `1`.
- The element `1 − c̃` has character `0` on `S¹` and `2` on `jS¹`.

*Needs:* CompactGroups §§2.2, 6.1, 6.2; TopologicalKTheory T6.2; Mathlib `Quaternion`,
`Circle`.

### 4.2 The `Pin(2)`-equivariant monopole map of a spin structure

Let `𝔰₀` be a spin structure on `X`, regarded as a Spinᶜ structure with trivialised determinant
line, let `A₀` be the trivial connection, so that `F_{A₀} = 0` and `D_{A₀}` is the spin Dirac
operator, and let `J⁺`, `J⁻` be the quaternionic structures of SpinGeometry §6.7 on `W⁺`, `W⁻`.
Let `j` act by `(h, β, ψ) ↦ (−h, −β, J⁺ψ)` on the Coulomb slice and by `(φ, ω) ↦ (J⁻φ, −ω)` on
`𝒲`. No condition is imposed on `b₁(X)` anywhere in this section. Prove:

- `J⁻(a·ψ) = −a·(J⁺ψ)` for an imaginary one-form `a` acting by Clifford multiplication, and
  `q(J⁺ψ) = −q(ψ)`.
- `μ̃(j · x) = j · μ̃(x)`, and with the action of `S¹` this is an action of `Pin(2)` for which
  `μ̃` is equivariant; `j` covers the inversion `h ↦ −h` of `ℋ¹_i` and of the Picard torus. The
  inversion of `T` fixes the `2^{b₁}` classes of the `h` with `2h` in the lattice
  `4πi H¹(X; ℤ)`, and a fibre of `μ` is carried to itself by `j` exactly over these classes. The
  class of `h = 0`, the spin connection, is one of them.
- **The fibre at the spin connection.** The subspace `{0} × B × F` of the slice is invariant
  under `Pin(2)`, and the restriction of `μ̃` to it is the `Pin(2)`-map

  ```text
  μ₀ : B × F → 𝒲,    μ₀(β, ψ) = ( D⁺_{A₀+β} ψ ,  d⁺β − q(ψ) ),    μ₀(0, 0) = 0.
  ```

  It is `l₀ + c₀` with `l₀(β, ψ) = (D⁺_{A₀}ψ, d⁺β)` and `c₀(β, ψ) = (β·ψ/2, −q(ψ))`, both
  `Pin(2)`-equivariant; `l₀` is Fredholm, `c₀` is a compact map, and `μ₀` has the boundedness
  property.
- **Representations.** `j` acts by `−1` on `B` and on `H^{s−1}(iΛ⁺)`, which are therefore Hilbert
  sums of copies of `ℝ̃`. On `F` and on `H^{s−1}(W⁻)` the scalars of `S¹` and the maps `J^±`
  make each a left module over `ℍ`, and each is a Hilbert sum of copies of `ℍ`. The harmonic
  forms `ℋ⁺ ⊂ H^{s−1}(iΛ⁺)` are `ℝ̃^{b⁺}`.
- **Index.** `D⁺_{A₀}` commutes with the quaternionic structures, so its kernel and cokernel are
  quaternionic vector spaces; `δ(𝔰₀) = −σ/8` is even, and with `k = −σ/16` the quaternionic
  index of `D⁺_{A₀}` is `k`. The operator `d⁺ : B → H^{s−1}(iΛ⁺)` is injective with cokernel
  `ℋ⁺`. Hence the index of `l₀` is `ℍ^k − ℝ̃^{b⁺}` in the real representation ring of `Pin(2)`.
  The number `b₁` does not occur.
- **The class.** `BF^{Pin(2)}(X, 𝔰₀) = [μ₀] ∈ π⁰_{Pin(2)}(pt; l₀)` is independent of the metric,
  and its restriction to `S¹` is the fibre of `BF(X, 𝔰₀)` over the point `h = 0` of `T`. There
  are natural numbers `a` and `n` with `n + k ≥ 0` and a pointed `Pin(2)`-map

  ```text
  φ : (ℝ̃^a ⊕ ℍ^{n+k})⁺ → (ℝ̃^{a+b⁺} ⊕ ℍⁿ)⁺
  ```

  representing it, with `φ(0) = 0`.

*Route.* The four steps that involve `b₁` are these.

*Equivariance of the restricted map.* The slice is `ℋ¹_i × B × F` and `j` preserves each of the
three factors, acting on the first by `−1`; so `{0} × B × F` is invariant, and the equivariance
of `μ₀` is that of `μ̃`. Over a point `h ≠ 0` the map `j` carries the fibre over `h` to the fibre
over `−h`, which is the same fibre of `μ` only if `2h` lies in the lattice, and then only after
composition with a harmonic gauge transformation.

*The linearisation and the harmonic projection.* In the slice the harmonic part of the
connection is the coordinate `h` of the base, and the fibre contains only the coexact forms
`B`; no harmonic one-form lies in the source of `μ₀`, and `d⁺` is injective on `B`. In the
formulation of Bauer and Furuta (§3, before Proposition 3.1) the source over a connection
contains all one-forms `a`, and the map has the further components `pr_harm(a)` and `d*a`; in
that of Furuta and Kametani (§10) it contains the co-closed one-forms and has the further
component `π(a) = pr_harm(a)`. With the Hodge decomposition `a = a_harm + df + β` the first map
is `(β, ψ; y) ↦ (g(β, ψ, y), Λy)` with `y = (a_harm, df)`,
`Λ(a_harm, df) = (a_harm, d*df)` a linear isomorphism onto `ℋ¹_i ⊕ {mean-zero functions}`, and
`g(β, ψ, 0) = μ₀(β, ψ)`; the second is the case `df = 0`. All of `a_harm`, `df` and their
targets are sums of copies of `ℝ̃`, since `j` acts by `−1` on forms and functions. The homotopy
`(g(β, ψ, τy), Λy)`, `0 ≤ τ ≤ 1`, has the boundedness property uniformly in `τ`: a bound on `Λy`
bounds `y` in `H^s`, and the estimate of §2.2 holds for the connections `A₀ + y′ + β` uniformly
for closed forms `y′` in a bounded subset of `H^s`, the form `y′` entering only through the
term `|y′| |φ|/2` of the pointwise inequality. So by the homotopy invariance and the
stabilisation of §1.4 that map and `μ₀` have the same class, and their indices agree: the
summand `ℝ̃^{b₁}` of harmonic one-forms occurs once in the source and once in the target.

*The index.* `J⁻ D⁺_{A₀} = D⁺_{A₀} J⁺` (SpinGeometry §6.7), so `ker D⁺_{A₀}` and
`coker D⁺_{A₀}` are modules over `ℍ`, of quaternionic dimensions differing by
`ind_ℂ D⁺_{A₀} / 2 = −σ/16` (IndexTheory §7.5). A finite-dimensional `Pin(2)`-invariant subspace
`V ⊂ 𝒲` is `V_ℝ ⊕ V_ℍ` with `V_ℝ ⊂ H^{s−1}(iΛ⁺)` and `V_ℍ ⊂ H^{s−1}(W⁻)`, because `ℝ̃` and `ℍ` are
non-isomorphic irreducible real representations, and `V_ℍ ≅ ℍⁿ`. For admissible `V`,
`F(V) = (d⁺)⁻¹(V_ℝ) ⊕ (D⁺_{A₀})⁻¹(V_ℍ) ≅ ℝ̃^a ⊕ ℍ^{n+k}` with `a = dim V_ℝ − b⁺`, so
`V ≅ ℝ̃^{a+b⁺} ⊕ ℍⁿ`. The representative is `φ = ρ_V ∘ μ₀⁺|_{F(V)⁺}` of §1.4, and `φ(0) = 0`
because `μ₀(0) = 0` and `ρ_V(0) = 0`.

*Boundedness on the fibre.* The estimate of §2.2 is proved fibre by fibre: for
`μ₀(β, ψ) = (φ, ω)` it uses the Weitzenböck formula for the connection `A₀ + β`, the pointwise
inequality at a maximum of `|ψ|²`, and the elliptic estimate `‖β‖_{W^{1,p}} ≤ C‖d⁺β‖_{L^p}`,
which holds on the coexact forms `B` for every value of `b₁`, since `B` is the orthogonal
complement of the kernel `ℋ¹_i ⊕ {exact forms}` of `d⁺` on one-forms.

**Checks.**
- The Dirac component: `D_{A₀−a}(Jψ) = D_{A₀}Jψ − a·Jψ/2 = J D_{A₀}ψ + J(a·ψ)/2 =
  J D_{A₀+a}ψ`.
- The curvature component: `d⁺(−β) − q(Jψ) = −(d⁺β − q(ψ))`, which uses `F⁺_{A₀} = 0`; for a
  Spinᶜ structure with `c₁ ≠ 0` no connection has this symmetry.
- `j² = −1` acts by `ψ ↦ −ψ` and trivially on forms, as the element `−1` of `S¹` does, and
  `j z j⁻¹ = z̄` because `J` is conjugate-linear.
- K3: `σ = −16`, `k = 1`, `b⁺ = 3`; `S² × S²`: `k = 0`, `b⁺ = 1`.
- The four-torus: `k = 0`, `b⁺ = 3`, `b₁ = 4`. The representative is
  `(ℝ̃^a ⊕ ℍⁿ)⁺ → (ℝ̃^{a+3} ⊕ ℍⁿ)⁺`; the four harmonic one-forms are the coordinates of `T` and do
  not enter. `h = 0` is one of the `2⁴` fixed points of the inversion of `T`, which correspond to
  the `2⁴` spin structures of the torus.
- On `S¹ × S³` with `A₀ + h`, `h = 4πi t α` as in SeibergWittenTheory §4.3, the map `j` sends `t`
  to `−t`; the classes fixed in `T = ℝ/ℤ` are `t = 0` and `t = 1/2`, and over `t = 1/4` the map
  `j` exchanges the fibre with the fibre over `t = 3/4`.
- For the map `Λ` of the route, `d*d` is injective on mean-zero functions and its image is the
  mean-zero functions, so `Λ` has neither kernel nor cokernel; omitting the component
  `pr_harm(a)` would leave a kernel `ℝ̃^{b₁}` and change the index to `ℍ^k − ℝ̃^{b⁺ − b₁}`.
- `σ ≡ 0 (mod 16)` is Rokhlin's theorem, IndexTheory §7.5.

*Needs:* §§1.2, 1.3, 1.4, 2.1, 2.2, 2.3; SpinGeometry §6.7; IndexTheory §7.5; SeibergWittenTheory
§§1.2, 2.3, 4.3; ComplexKahlerGeometry §5.7.

### 4.3 `Pin(2)`-equivariant maps of representation spheres

Let `a`, `b`, `n` be natural numbers with `b ≥ 1`, let `k` be an integer with `n + k ≥ 0`, and
let `φ : (ℝ̃^a ⊕ ℍ^{n+k})⁺ → (ℝ̃^{a+b} ⊕ ℍⁿ)⁺` be a pointed `Pin(2)`-map with `φ(0) = 0`. Prove
`2k + 1 ≤ b` (Furuta, Proposition 5.1 with Lemma 4.1, for `k > 0`; the proof below is that of
Bryan, §3.4, which replaces Furuta's use of Adams operations in Lemma 5.4 by the restriction to
fixed points).

*Route.* Let `α ∈ R(Pin(2))` be the K-theoretic degree of `φ ∧ φ`, a map between the spheres
of the complex representations `a c̃ ⊕ 2(n + k) h` and `(a + b) c̃ ⊕ 2n h` (§4.1). For the
subgroup `S¹` the fixed spaces have complex dimensions `a` and `a + b`, which differ, so the
restriction identity of TopologicalKTheory T6.10 gives
`α|_{S¹} · ((1 − t)(1 − t⁻¹))^{2(n+k)} = 0`, hence `α|_{S¹} = 0` and `α = α₀(1 − c̃)` with
`α₀ ∈ ℤ`. For the cyclic subgroup generated by `j` both fixed spaces are `0`, the fixed-point
map is the identity of `S⁰` because `φ(0) = 0`, and the character formula gives

```text
χ_α(j) = χ_{λ₋₁((a+b)c̃ ⊕ 2n h)}(j) / χ_{λ₋₁(a c̃ ⊕ 2(n+k) h)}(j) = 2^{a+b+2n} / 2^{a+2n+2k} = 2^{b−2k}.
```

Since `χ_α(j) = 2α₀`, the integer `α₀` equals `2^{b−2k−1}`, so `b − 2k − 1 ≥ 0`.

**Checks.**
- `b ≥ 1` is needed: for `b = 0` and `k = 0` the identity map satisfies every other hypothesis
  and `2k + 1 ≤ b` fails.
- `φ(0) = 0` is needed: the constant map to `∞` is a pointed `Pin(2)`-map for all `a`, `b`, `n`,
  `k`.
- The bound is attained: the K3 surface gives a map with `k = 1` and `b = 3` (§4.2).
- For `k ≤ 0` the statement is `b ≥ 1` or weaker.

*Needs:* §4.1; TopologicalKTheory T6.2, T6.7, T6.10.

### 4.4 Furuta's theorem

Let `X` be a closed connected oriented smooth four-manifold which admits a spin structure.
Prove:

1. If `b⁺(X) ≥ 1`, then `b⁺(X) ≥ −σ(X)/8 + 1`. If `b⁻(X) ≥ 1`, then `b⁻(X) ≥ σ(X)/8 + 1`.
2. If `b⁺(X) = 0` or `b⁻(X) = 0`, then `b₂(X) = 0`.
3. **Furuta's theorem.** If `b₂(X) ≠ 0`, then `b₂(X) ≥ (10/8)|σ(X)| + 2`, that is
   `4 b₂(X) ≥ 5|σ(X)| + 8`.
4. **In Mathlib's vocabulary for the form.** Let `X` be closed, connected, simply connected,
   oriented and smooth, and suppose that `⟨x ⌣ x, [X]⟩` is even for every `x ∈ H²(X; ℤ)`. If
   `H²(X; ℤ)` is not zero, with rank `b₂` and with signature `σ` of the form
   `(x, y) ↦ ⟨x ⌣ y, [X]⟩`, then `4 b₂ ≥ 5|σ| + 8`.

5. **On Tau Ceti's cup pairing.** Let `X` be closed, connected, oriented and smooth, with no
   hypothesis on the fundamental group, and let `Q` be the form
   `TauCeti.HomologicalOrientation.cupPairing` on `H²(X; ℤ)`. Suppose that `x ⌣ x = 0` for
   every `x ∈ H²(X; 𝔽₂)`, and let `P`, `N` be subgroups of `H²(X; ℤ)` on which `Q` is positive,
   respectively negative, definite, with `rank P + rank N = rank H²(X; ℤ) ≠ 0`. Then
   `4 rank H²(X; ℤ) ≥ 5 |rank P − rank N| + 8`. This is the declaration
   `five_mul_abs_signature_add_eight_le` of `Suggested.lean`.

No hypothesis is made on `b₁(X)` in statements 1 to 3 and 5. Statement 3 is Theorem 1 of
Furuta's paper, which is stated there for every closed oriented spin four-manifold whose form is
not definite; its proof assumes `b₁ = 0` after a reduction by surgery along loops (§2, first
paragraph), and Bryan's Theorem 1.1 states the case `b₁ = 0`. Statement 1 for indefinite forms
and every `b₁` is contained in Corollary 3 of Furuta and Kametani, proved from the monopole map
over the whole Jacobian torus (§10 there). The route here uses neither surgery nor the family over the torus:
§4.2 restricts the monopole map to the fibre at the spin connection, which is the fibre over
the origin of the family of Furuta and Kametani.

*Route.* For 1, apply §4.3 to the map of §4.2 with `b = b⁺` and `k = −σ/16`, and reverse the
orientation for the second half. For 2, `κ = 0` is characteristic for a spin manifold, so §3.2
gives `b₂ ≤ 0` when `b⁺ = 0`. For 3, by 2 both `b⁺` and `b⁻` are at least `1`; if `σ ≤ 0` then
`b₂ = 2b⁺ − σ ≥ −σ/4 + 2 − σ`, and symmetrically if `σ ≥ 0`. For 4, a simply connected
four-manifold with even form is spin (FourManifolds §4.2). For 5, the Wu class `v₂` of a closed
four-manifold is characterised by `⟨v₂ ⌣ x, [X]⟩ = ⟨x ⌣ x, [X]⟩` for `x ∈ H²(X; 𝔽₂)`, and
`v₂ = w₂` when `X` is orientable (FourManifolds §4.2); by Poincaré duality over `𝔽₂` the cup
square vanishes on `H²(X; 𝔽₂)` exactly when `w₂ = 0`, that is, when `X` admits a spin structure.
A subgroup on which `Q` is definite is torsion-free and its real span in `H²(X; ℝ)` is definite
of the same rank, since the radical of a semidefinite rational form is defined over `ℚ`; so
`rank P ≤ b⁺` and `rank N ≤ b⁻`, with equality when the ranks add up to `b₂`.

**Checks.**
- K3: `b₂ = 22`, `σ = −16`, and `22 = 20 + 2`. `S² × S²`: `2 = 0 + 2`. `K3 # K3`:
  `44 ≥ 40 + 2`.
- The even unimodular form `2(−E₈) ⊕ 2H` has `b₂ = 20`, `|σ| = 16` and `20 < 22`: it is not the
  form of a closed simply connected smooth four-manifold, while `2(−E₈) ⊕ 3H` is the form of K3.
- The Enriques surface has even form `−E₈ ⊕ H` on `H²` modulo torsion, with `b₂ = 10` and
  `|σ| = 8`, and `10 < 12`; it is not spin, since `w₂ ≠ 0` (FourManifolds §4.1), so in statement
  4 the hypothesis on the fundamental group cannot be dropped.
- `ℂP²`: `H²(ℂP²; 𝔽₂)` is generated by `x` with `x ⌣ x ≠ 0`, so the hypothesis of statement 5
  fails, as it must: `b₂ = 1`, `|σ| = 1` and `4 < 13`. For the Enriques surface the cup square
  on `H²(X; 𝔽₂)` is likewise nonzero although the integral form is even.
- In statement 5 the condition on the ranks is needed: with `P = 0` and `N` of rank `1` in
  `H²(K3; ℤ)` the conclusion would read `88 ≥ 13`, which holds, but with `P = 0` and `N` of
  rank `19` it would read `88 ≥ 103`.
- The inequality `b₂ ≥ (11/8)|σ|` is not claimed.

*Needs:* §§3.2, 4.2, 4.3; FourManifolds §§4.1, 4.2; IndexTheory §7.5; Tau Ceti
`TauCeti.HomologicalOrientation.cupPairing`, `TopCat.singularCup`.

### Examples

For `X = K3 # (S¹ × S³)`, with `b₁ = 1`, `b₂ = 22` and `σ = −16`, statement 3 holds with
equality.

### Dependencies

Layers 1 to 3; SpinGeometry §6.7; IndexTheory §7.5; TopologicalKTheory T6.10; CompactGroups
Layers 2 and 6.

## Scope and ownership

This roadmap owns:

- Fredholm families with compact perturbation over a compact base, the boundedness property, the
  equivariant stable cohomotopy sets `π⁰_G(Y; l)` and the class of a map (Layer 1, §§1.1–1.4);
- Kuiper's theorem and the triviality of Hilbert bundles over finite CW complexes (§1.5);
- the monopole map on the Coulomb slice, its boundedness property, the Bauer–Furuta invariant
  and its comparison with the Seiberg–Witten invariant (Layer 2);
- the inequality `c₁(𝔰)² + b₂ ≤ 0` for `b⁺ = 0` (Layer 3);
- the representation ring of `Pin(2)`, the `Pin(2)`-equivariant monopole map of a spin structure
  and Furuta's theorem (Layer 4).

The following belong elsewhere.

- The configuration space, the gauge group, the Coulomb slice, the Weitzenböck formula, the
  a priori estimates, compactness, transversality, orientations and the Seiberg–Witten
  invariants belong to SeibergWittenTheory. §2.2 here is the estimate for the inhomogeneous
  equations `μ = (φ, ω)`, which SeibergWittenTheory §5.2 states for `φ = 0`.
- Equivariant K-theory, the Thom isomorphism for representations and the K-theoretic degree with
  its character formula belong to TopologicalKTheory T6. The connectedness of the general linear
  group of a Hilbert space belongs to IndexTheory §1.5; §1.5 here proves the vanishing of all
  homotopy groups.
- The theorem that a definite intersection form of a closed oriented smooth four-manifold is
  diagonalisable belongs to FourManifolds §5.4, which combines §3.2 with
  OddUnimodularLatticesAndShadows §4.1.
- Representations of general compact groups, characters and their orthogonality belong to
  CompactGroups; §4.1 is the single group `Pin(2)`.
- The equivariant stable homotopy category, spectra and the general theory of equivariant
  cohomotopy are not built here: `π⁰_G(Y; l)` is defined directly as a colimit of homotopy
  classes, and only the properties listed in §1.3 are proved.
- The computations of the groups `π⁰_{S¹}(pt; l)` through the stable cohomotopy of projective
  spaces, the resulting refinements of the Seiberg–Witten invariant for `b₁ = 0`, and Bauer's
  theorems on connected sums are not part of this roadmap.
- The `Pin(2)`-equivariant class over the whole Picard torus with its inversion is not part of
  this roadmap: §4.2 uses only the fibre at the spin connection.
- Seiberg–Witten Floer stable homotopy types of three-manifolds, the relative invariants of
  four-manifolds with boundary, and the improvements of Furuta's inequality by `Pin(2)`-equivariant
  stable homotopy theory are not part of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/Normed/Operator/Fredholm/Basic.lean`: `ContinuousLinearMap.IsFredholm`.
  `Mathlib/Analysis/Normed/Operator/Compact/Basic.lean`: `IsCompactOperator`.
- `Mathlib/Topology/Compactification/OnePoint/Basic.lean`: `OnePoint`, `OnePoint.map`.
  `Mathlib/Topology/Maps/Proper/Basic.lean`: `IsProperMap`.
- `Quaternion`, `Circle`, and `unitary` of the bounded operators of a Hilbert space with the norm
  topology. Mathlib has no Kuiper theorem, no equivariant homotopy classes of maps and no
  representation ring of `Pin(2)`.

### From Tau Ceti

- `TauCeti/Topology/VectorBundle/Thom/Space.lean`: `TauCeti.thomSpace`, the Thom space of a
  vector bundle as the quotient of the disc bundle by the sphere bundle; §1.2 compares it with
  the one-point compactification of the total space over a compact base.
- `TauCeti/Geometry/Manifold/Sard/Fredholm.lean`:
  `ContMDiff.isMeagre_image_criticalPoints_of_isFredholm`, used in finite dimensions in §2.4.
- `TauCeti/AlgebraicTopology/Cohomology/Cup/Pairing.lean`:
  `TauCeti.HomologicalOrientation.cupPairing`, the form `(x, y) ↦ ⟨x ⌣ y, f_*[N]⟩` on integral
  cohomology, which for the identity map of `X` in degree two is the intersection form on
  `H²(X; ℤ)`, for the cup-pairing forms of §§3.2 and 4.4.
  `TauCeti/AlgebraicTopology/Cohomology/Cup/Basic.lean`: `TopCat.singularCup`, for the cup square
  on `H²(X; 𝔽₂)` in §4.4.

### From SeibergWittenTheory

- §§1.3, 2.3, 3.1–3.4: Spinᶜ connections, the quadratic map `q` with its Sobolev bounds, the
  Dirac operator, the Weitzenböck formula with the term `C(F_A⁺)/2`, the index
  `δ = (c₁² − σ)/8`, and the operator `d⁺` with its index.
- §§4.1, 4.3: the Sobolev completions for `s ≥ 3`, the decomposition
  `G_{s+1} ≃ S¹ × ℤ^{b₁} × E₀` and the Coulomb slice `ℋ¹_i × B × F`.
- §§5.2, 5.3: the maximum principle and the bootstrap, for §2.2.
- §§6.3, 7.1, 7.2, 8.2, 8.3: regular perturbations, the orientation of the determinant line, the
  class `μ`, the invariants `SW^r` and their invariance for `b⁺ > 1`, for §2.4.
- §§9.1, 9.2: the Picard torus `T`, the Hilbert bundles of the Dirac family over it and its index
  class.

### From TopologicalKTheory

- T6.1 (equivariant bundles, metrics and the density of `G`-finite vectors), T6.2 (`R(G)` and
  `K_G(pt) ≃ R(G)`), T6.4 (principal bundles and sections), T6.5 (stabilised kernel bundles),
  T6.7 (the Thom isomorphism `R(G) ≃ K_{G,c}(V)` for a complex representation `V`).
- T6.10: the K-theoretic degree `α_f` of a pointed `G`-map of complex representation spheres,
  the restriction identity `α_f|_C · e(V_C^⊥) = d(f^C) · e(W_C^⊥)` for a closed subgroup `C`, and
  the character formula.

### From SpinGeometry

- §6.7: the conjugate-linear parallel maps `J⁺`, `J⁻` with `J² = −1`, commuting with Clifford
  multiplication by real covectors, and the quaternionic structure of `ker D⁺` and `ker D⁻`.

### From IndexTheory

- §1.1: orthogonal normal forms of Fredholm maps. §1.5: connectedness of the unitary group.
- §7.5: `8 · ind_ℂ D⁺ = −σ` for a closed spin four-manifold and Rokhlin's theorem.

### From FourManifolds

- §4.1: Spinᶜ structures form a torsor under `H²(X; ℤ)`, `c₁(L)` reduces to `w₂`, twisting by a
  line bundle of class `x` changes `c₁(L)` by `2x`, and compatibility with orientation reversal.
- §4.2: the Wu formula, the parity of characteristic elements, and that an even form implies
  spin when `H₁` has no 2-torsion.

### From CompactGroups

- §2.2 (complete reducibility), §§6.1, 6.2 (characters determine representations and are
  orthonormal), for §4.1.

## References

- S. Bauer and M. Furuta, *A stable cohomotopy refinement of Seiberg–Witten invariants: I*,
  Invent. Math. 155 (2004), 1–19, [arXiv:math/0204340](https://arxiv.org/abs/math/0204340):
  Theorem 1.1; §2, Lemmas 2.2, 2.3 and 2.5 and Theorem 2.6; §3, Proposition 3.1, Corollary 3.2,
  Proposition 3.3, Lemma 3.8 and Corollary 3.9.
- J. Bryan, *Seiberg–Witten theory and `ℤ/2^p` actions on spin 4-manifolds*, Math. Res. Lett. 5
  (1998), 165–183, [arXiv:dg-ga/9704010](https://arxiv.org/abs/dg-ga/9704010): Theorem 1.1
  (Furuta's theorem for `b₁ = 0`); §3.3, Theorem 3.3 (the K-theoretic degree and the character
  formula); §3.4 (the proof of `2k + 1 ≤ b`).
- M. Furuta, *Monopole equation and the 11/8-conjecture*, Math. Res. Lett. 8 (2001), 279–291:
  Theorem 1 (the inequality `b₂ ≥ (5/4)|σ| + 2` for a closed oriented spin four-manifold whose
  form is not definite, with no hypothesis on `b₁`); §2 (the `Pin(2)` symmetry and the reduction
  to `b₁ = 0`); Lemma 4.1 and Theorem 4.2 (the representations `ℍ^{k+m} ⊕ ℝ̃ⁿ` and
  `ℍ^m ⊕ ℝ̃^{b⁺+n}`); Proposition 5.1 and Lemmas 5.2 to 5.4 (the K-theoretic degree and
  `2k + 1 ≤ b⁺`).
- M. Furuta and Y. Kametani, *Equivariant maps between sphere bundles over tori and KO-degree*,
  [arXiv:math/0502511](https://arxiv.org/abs/math/0502511): Corollary 3 (the inequality
  `b⁺ ≥ −σ/8 + 1` and its refinement, for every connected closed oriented spin four-manifold
  with indefinite form); §10 (the `Pin(2)`-equivariant monopole map over the Jacobian torus for
  `b₁ > 0`, with the component `π(a)` of harmonic projection).
- N. H. Kuiper, *The homotopy type of the unitary group of Hilbert space*, Topology 3 (1965),
  19–30.
- N. D. Elkies, *A characterization of the ℤⁿ lattice*, Math. Res. Lett. 2 (1995), 321–326,
  [arXiv:math/9906019](https://arxiv.org/abs/math/9906019), for the use of §3.2 in
  FourManifolds §5.4.
