# Roadmap: local rigidity of representations

**Summary.** Let `Γ` be a finitely generated group and `G` a group carrying a geometry: a real Lie
group, an affine algebraic group over a field, or the points of a smooth affine group over a
complete valued field. The homomorphisms `Γ → G` form a space `Hom(Γ, G)` on which `G` acts by
conjugation, `(g · ρ)(γ) = g ρ(γ) g⁻¹`. A homomorphism `ρ` is *locally rigid* if every homomorphism
near `ρ` is conjugate to `ρ` by an element near the identity. This roadmap develops the
deformation theory behind this notion once, in the generality the literature supports, and obtains
Weil's rigidity of uniform lattices as a corollary.

The infinitesimal theory works over every commutative ring `k` and every affine group scheme `G`
over `k` with Lie algebra `𝔤`: a first-order deformation of `ρ : Γ → G(k)`, a homomorphism
`Γ → G(k[ε])` reducing to `ρ`, is the same as a `1`-cocycle `c : Γ → 𝔤` for the twisted action
`Ad ∘ ρ`, through `ρ_ε(γ) = (1 + ε c(γ)) ρ(γ)`; conjugating by `1 + εX` changes `c` by a coboundary,
and the first-order deformations up to infinitesimal conjugation form `H¹(Γ, 𝔤_{Ad ∘ ρ})`. When
`Γ` is finitely generated the deformations are the tangent space at `ρ` of the representation
scheme `Hom(Γ, G)`, the infinitesimal conjugations are the tangent space of the conjugation orbit,
and the headline criterion follows.

- **Weil's local rigidity theorem.** If `G` is a real Lie group, `Γ` is finitely generated and
  `H¹(Γ, 𝔤_{Ad ∘ ρ}) = 0`, then `ρ` is locally rigid; near `ρ`, `Hom(Γ, G)` is an embedded
  submanifold of `G^S` (for a finite generating set `S`) equal to the orbit of `ρ`, of dimension
  `dim 𝔤 − dim 𝔤^{Ad ρ(Γ)}`.
- **The algebraic form.** If `G` is a smooth affine algebraic group over any field `k`, `Γ` is
  finitely generated and `H¹(Γ, 𝔤_{Ad ∘ ρ}) = 0` for `ρ ∈ Hom(Γ, G)(k)`, then the representation
  scheme `Hom(Γ, G)` is smooth at `ρ` of local dimension `dim G − dim 𝔤^{Ad ρ(Γ)}`, and the image of
  the orbit morphism `G → Hom(Γ, G)` contains an open neighbourhood of `ρ`. In characteristic zero
  the converse holds: an open orbit at a point where `Hom(Γ, G)` is reduced forces
  `H¹(Γ, 𝔤_{Ad ∘ ρ}) = 0`. Over a complete nontrivially normed field of characteristic zero the
  conclusion holds for the analytic topology on `Hom(Γ, G(k))`.
- **Weil's vanishing theorem and rigidity of uniform lattices.** If `G` is a connected semisimple
  Lie group without compact factors and `Γ` is a discrete subgroup with `G/Γ` compact, then
  `H¹(Γ, 𝔤_{Ad}) = 0` provided the image of `Γ` is dense in `G/G''` for every three-dimensional
  ideal (equivalently, for an irreducible `Γ`, provided `G` is not locally isomorphic to `SL₂(ℝ)`).
  Hence the inclusion `Γ → G` is locally rigid, and, when `G` is the identity component of the real
  points of a semisimple group over a number field `k ⊂ ℝ`, `Γ` is conjugate into the `L`-points
  for some number field `L`.

The roadmap builds on Tau Ceti's tangent spaces of affine group schemes and the first-order
deformation theory of matrix representations (`TauCeti.DualNumberDeformation.equivH1`), on the
representation scheme `Hom(Γ, G)` and its pointwise topology from SurfaceGroupCharacterVarieties
(Layer 4), on the Lie groups, `Ad` and Cartan decompositions of RepresentationTheory/LieGroups and
RealSemisimpleLieGroups, and on the elliptic and Hodge theory of ComplexKahlerGeometry §5.7 for the
harmonic forms of Layer 4. MappingClassGroupsAndCanonicalRepresentations §1.3 and the cusped
hyperbolic deformation theory of GeometricTopologyPartII use the tangent-space identification of
Layer 1.

Layer 1 is the infinitesimal theory: split extensions with abelian kernel, the tangent space of a
representation functor and scheme, and the tangent space of the orbit. Layer 2 proves Weil's lemma
on maps into common level sets and Weil's local rigidity theorem for real Lie groups. Layer 3 is
the algebraic form over every field, its converse in characteristic zero, the analytic form over
complete fields and the number-field rationality of locally rigid representations. Layer 4 is the
application to uniform lattices: group cohomology as cohomology of invariant forms, Hodge theory of
the flat bundle, the Matsushima–Murakami formula, Weil's positivity of the quadratic form, the
vanishing theorem and its corollaries, with the comparison to Calabi–Vesentini, Selberg and Mostow.

## Conventions

- **Groups and homomorphisms.** `Γ` is a group, finitely generated wherever a topology or a scheme
  structure on `Hom(Γ, G)` is used (Mathlib `Group.FG`). `Hom(Γ, G)` is the set `Γ →* G`.
- **The conjugation action** is the left action `(g · ρ)(γ) = g ρ(γ) g⁻¹`, written
  `(MulAut.conj g).toMonoidHom.comp ρ` (Weil 1964, §3, p. 152; Raghunathan, 6.1, p. 89).
  SurfaceGroupCharacterVarieties §4.1 uses the right action `ρ · g = g⁻¹ ρ g`; the orbits are the
  same, its `conjOrbit ρ`, and every statement here is about orbits or about conjugates by elements
  of a neighbourhood of `1`, which is stable under inversion up to shrinking.
- **The topology on `Hom(Γ, G)`** for a topological group `G` is the topology of pointwise
  convergence, induced from the product topology on `Γ → G`: SurfaceGroupCharacterVarieties §4.2's
  `pointwiseTopology` (restated in `Suggested.lean` as `homTopology`). For a finite generating set
  `S`, evaluation on `S` is a homeomorphism onto a closed subset of `G^S` when `G` is Hausdorff
  (Raghunathan, 6.2, p. 89).
- **Lie algebras and the adjoint action.** For an affine group scheme over `k` with coordinate
  Hopf algebra `A`, the Lie algebra is `𝔤 = Derivation k A (Bialgebra.CounitAlgebra k A k)`, the
  counit derivations, identified with the kernel `TauCeti.tangentKer k A k` of
  `G(k[ε]) → G(k)` by `TauCeti.derivationMulEquivTangentKer`, and the points act by
  `Derivation.adRepresentation`. For a real Lie group `G` (Mathlib `LieGroup 𝓘(ℝ, E) ∞ G` with `E`
  finite-dimensional), the Lie algebra is Mathlib's `LeftInvariantDerivation I G` and the adjoint
  action is Tau Ceti's `TauCeti.Lie.Ad`. For `ρ : Γ → G`, `𝔤_{Ad ∘ ρ}` is `𝔤` with `γ` acting by
  `Ad(ρ(γ))`.
- **Cocycles.** Group cohomology is Mathlib's `groupCohomology` of `Rep.of (Ad ∘ ρ)`. A `1`-cocycle
  satisfies `c(γγ') = c(γ) + Ad(ρ(γ)) c(γ')` (Mathlib `IsCocycle₁`, which writes it
  `f (g * h) = g • f h + f g`); a coboundary is `γ ↦ Ad(ρ(γ)) X − X` (Mathlib `IsCoboundary₁`).
  `Z¹`, `B¹` and `H¹` are `cocycles₁`, `coboundaries₁` and `H1`. The hypothesis `H¹ = 0` is
  `Subsingleton (H1 _)`.
- **Tangent vectors along a homomorphism** are trivialized by right translation: a tangent vector
  to `G` at `ρ(γ)` corresponds to the element of `𝔤` obtained by right translation by `ρ(γ)⁻¹`, so
  that a first-order deformation is `ρ_ε(γ) = (1 + ε c(γ)) ρ(γ)` (Weil 1964, §3, p. 152;
  Raghunathan, 6.9, p. 92; Lubotzky–Magid, Proposition 2.2, p. 33; Goldman 1984, §1.2, p. 203).
  With this convention the deformation condition is exactly Mathlib's cocycle identity.
- **Dimensions.** For a scheme `X` of finite type over a field and a rational point `x`,
  `dim_x X` is the Krull dimension of the local ring and `T_x X` the Zariski tangent space, the
  fibre of `X(k[ε]) → X(k)` over `x`; `dim_x X ≤ dim T_x X`, with equality exactly when `X` is
  regular at `x`, which at a rational point is smoothness at `x` (Lubotzky–Magid, pp. 30–31, over
  algebraically closed fields).
- **Uniform lattices.** A uniform lattice in a locally compact group `G` is a discrete subgroup
  `Γ` with `G ⧸ Γ` compact (`DiscreteTopology Γ`, `CompactSpace (G ⧸ Γ)`); Raghunathan writes
  discrete uniform subgroup. A lattice `Γ` in a connected semisimple group without compact factors
  is irreducible when its image in `G/H` is dense, that is `ΓH` is dense in `G`, for every proper
  closed connected normal subgroup `H ≠ 1` (LatticesInLieGroups §4.3, there for centre-free `G`;
  one of the equivalent conditions of Raghunathan, Corollary 5.21).

## Layer 1: tangent spaces of representation functors

### 1.1 Lifts through a split extension with abelian kernel

Let `S` be a Mathlib `GroupExtension N Ĝ G` with a `Splitting` `s` and `N` commutative, so that `G`
acts on `N` by `S.conjAct` through `s` and `N` is a `ℤ[G]`-module (written additively). For a group
`Γ` and `ρ : Γ →* G`, a lift of `ρ` is `σ : Γ →* Ĝ` with `S.rightHom ∘ σ = ρ`.

Tau Ceti classifies lifts for an arbitrary kernel by multiplicative cocycles. The lifts of `ρ` are
the splittings of the pullback of `S` along `ρ` (`GroupExtension.pullbackSplittingEquiv`). The
splittings correspond to nonabelian `1`-cocycles relative to a reference splitting, the reference
going to the trivial cocycle and conjugacy by `N` to cohomology of cocycles
(`GroupExtension.Splitting.cocycleEquiv`, `GroupExtension.Splitting.toCocycle_equiv_iff`,
`GroupExtension.Splitting.nonabelianH1Equiv`, stated with the discrete topology on the quotient,
which imposes no condition). In the form `N ⋊ G`, crossed cocycles for the action through `ρ` are
the lifts of `ρ` by `c ↦ (γ ↦ (c(γ), ρ(γ)))` (`TauCeti.CrossedCocycle.semidirectHomEquiv`), gauge by
`n ∈ N` is conjugation by `n` (`TauCeti.CrossedCocycle.toSemidirectHom_smul`), and restriction
along `f : Γ' →* Γ` matches restriction of cocycles (`TauCeti.CrossedCocycle.toSemidirectHom_comap`).
For commutative `N`, prove the passage to Mathlib's additive cohomology:

- a crossed cocycle of `Γ` in `N`, `Γ` acting through `ρ`, read in `Additive N`, is exactly a
  Mathlib `1`-cocycle, so `σ ↦ (γ ↦ σ(γ) s(ρ(γ))⁻¹)` is a bijection from the lifts of `ρ` onto
  `Z¹(Γ, N)`, sending `s ∘ ρ` to `0`;
- gauge by `n ∈ N` adds `γ ↦ n − ρ(γ) · n`, so the cocycle of `Int(n) ∘ σ` is that of `σ` plus
  this coboundary; two lifts are conjugate by an element of `N` exactly when their cocycles differ
  by a coboundary, and the `N`-conjugacy classes of lifts are in bijection with `H¹(Γ, N)`, the
  class of `s ∘ ρ` going to `0`, compatibly with restriction along `f : Γ' →* Γ`;
- the stabilizer of a lift in `N` is `N^{ρ(Γ)} = H⁰(Γ, N)`.

When `N` is a module over a commutative ring `k` and `G` acts `k`-linearly, the bijection
transports the `k`-module structure of `Z¹(Γ, N)` to the lifts. (Weil 1964, §2, p. 150, in the form
of affine maps `x ↦ ρ(γ)x + z(γ)`; Raghunathan, 6.9, p. 92, in the form of the semidirect product
`N ⋊ G`, which `S.semidirectProductMulEquiv` identifies with `Ĝ`.)

*Needs:* Mathlib `GroupExtension`, `GroupExtension.Splitting`, `GroupExtension.conjAct`,
`GroupExtension.Splitting.semidirectProductMulEquiv`, `Additive`, `groupCohomology.cocycles₁`,
`groupCohomology.coboundaries₁`, `groupCohomology.H1`, `groupCohomology.H0`; Tau Ceti
`GroupExtension.pullbackSplittingEquiv`, `GroupExtension.Splitting.cocycleEquiv`,
`GroupExtension.Splitting.toCocycle_equiv_iff`, `GroupExtension.Splitting.nonabelianH1Equiv`,
`TauCeti.CrossedCocycle.semidirectHomEquiv`, `TauCeti.CrossedCocycle.toSemidirectHom_smul`,
`TauCeti.CrossedCocycle.toSemidirectHom_comap`.

**Checks.**

- `Γ = ℤ`: a lift is determined by `σ(1)`, any element over `ρ(1)`; cocycles are determined by
  `c(1) ∈ N` freely, and `H¹(ℤ, N) = N / (ρ(1) − 1)N`.
- Direction of the trivialization: for `Ĝ = N ⋊ G` with `N = ℝ`, `G = ℝ^×` acting by
  multiplication and `ρ(1) = 2` on `Γ = ℤ`, the lift `σ(1) = (1, 2)` has cocycle `c(1) = 1`;
  conjugating by `n = 1` gives `σ'(1) = (1 + 1 − 2·1, 2) = (0, 2) = s(ρ(1))`, the cocycle changes by
  `n − ρ(1)n = −1`, and `H¹ = ℝ/(2 − 1)ℝ = 0`, so every lift is conjugate to `s ∘ ρ`.
- A non-split extension is excluded: for `ℤ/4 → ℤ/2` with kernel `ℤ/2`, the identity of `ℤ/2`
  has no lift at all, while `Z¹(ℤ/2, ℤ/2)` is nonempty.

### 1.2 The tangent space of a representation functor

Let `k` be a commutative ring, `A` a commutative Hopf `k`-algebra (an affine group scheme `G`), and
`ρ : Γ →* G(k)`, with `G(k) = WithConv (A →ₐ[k] Bialgebra.CounitAlgebra k A k)`. The reduction
`TauCeti.dualNumberReduction k A k : G(k[ε]) → G(k)` is split by the inclusion of constant points
(`AlgHom.mapValue` of `TrivSqZeroExt.inlAlgHom`), with kernel `TauCeti.tangentKer k A k`,
commutative and identified with `𝔤` by `TauCeti.derivationMulEquivTangentKer`; conjugation by a
constant point acts on it by `Derivation.adRepresentation` (`Derivation.snd_conjugate_tangentPoint`).
Prove that this is a split extension with abelian kernel in the sense of §1.1, and deduce:

- the dual-number lifts of `ρ`, homomorphisms `Γ → G(k[ε])` reducing to `ρ`, correspond to
  `Z¹(Γ, 𝔤_{Ad ∘ ρ})`, through `ρ_ε(γ) = (1 + ε c(γ)) ρ(γ)`, the constant lift going to `0`;
- two lifts are conjugate by an element of `tangentKer` exactly when their cocycles differ by a
  coboundary; the classes form `H¹(Γ, 𝔤_{Ad ∘ ρ})`, naturally in `Γ`;
- the `k`-module structure of `Z¹` agrees with the one on lifts given by the `k`-module structure
  of the fibre of `G(k[ε]) → G(k)` (scaling `ε`);
- functoriality in `G`: a morphism of Hopf algebras induces the corresponding maps of lifts and of
  cocycles through its differential.

`Suggested.lean` states the first two items as `exists_dualNumberLifts_equiv_cocycles₁`, with
`DualNumberLifts ρ` the set of dual-number lifts, `constPoints` the inclusion of constant points and
`adRep ρ` the representation `Ad ∘ ρ` on `𝔤`. For
`A = O(GL_n)` the statement is Tau Ceti's `TauCeti.DualNumberLift.cocycleEquiv` and
`TauCeti.DualNumberDeformation.equivH1`; prove that the two agree under the identification of the
Lie algebra of `GL_n` with `n × n` matrices, by which `Derivation.adRepresentation` becomes
`TauCeti.adRepresentation` (Lubotzky–Magid, Proposition 2.2, p. 33, for `GL_n` over an
algebraically closed field of characteristic zero and, in the remark after it, for an affine
algebraic group; Goldman 1984, §1.2, p. 203, for a Lie group).

*Needs:* §1.1; Tau Ceti `TauCeti.dualNumberReduction`, `TauCeti.tangentKer`,
`TauCeti.derivationMulEquivTangentKer`, `Derivation.adRepresentation`,
`Derivation.snd_conjugate_tangentPoint`, `AlgHom.mapValue`, `TauCeti.DualNumberLift.cocycleEquiv`,
`TauCeti.DualNumberDeformation.equivH1`, `TauCeti.adRepresentation`.

**Checks.**

- `G = 𝔾_a` over `k`: `𝔤 = k` with trivial action, lifts of `ρ : Γ → k` are `ρ + ε c` with
  `c ∈ Hom(Γ, k) = Z¹`, and `B¹ = 0`.
- `G = GL_n`, `Γ = ℤ`, `ρ` trivial: lifts are `1 + εX` with `X` arbitrary, `Z¹ = M_n(k)`, `B¹ = 0`,
  `H¹ = M_n(k)`, matching Tau Ceti's `equivH1`.
- The constant-determinant deformations of MappingClassGroupsAndCanonicalRepresentations §1.3 are
  the case `G = GL_n` with the cocycles in trace-zero matrices; when `n` is a unit they are
  `H¹(Γ, 𝔰𝔩_n)` (`TauCeti.DualNumberDeformation.constDetEquivH1`).

### 1.3 The tangent space of the conjugation orbit

In the situation of §1.2, prove: for `X ∈ 𝔤`, conjugating the constant lift of `ρ` by `1 + εX`
gives the lift with cocycle `γ ↦ X − Ad(ρ(γ)) X`; the map `𝔤 → Z¹(Γ, 𝔤_{Ad ∘ ρ})` so defined has
image `B¹` and kernel `𝔤^{Ad ρ(Γ)} = H⁰(Γ, 𝔤_{Ad ∘ ρ})`, the Lie algebra of the scheme-theoretic
centralizer of `ρ(Γ)`. So `0 → H⁰ → 𝔤 → Z¹ → H¹ → 0` is exact, and over a field
`dim Z¹ = dim 𝔤 − dim H⁰ + dim H¹` (Lubotzky–Magid, Proposition 2.3 and Corollary 2.4, pp. 34–35;
Goldman 1984, §1.3, p. 204; Weil 1964, §3, p. 152).

*Needs:* §1.2; Tau Ceti `Derivation.adDerivation_eq_self_iff_commute_tangentPoint`.

**Checks.**

- `ρ` trivial: `Ad ∘ ρ` is trivial, `B¹ = 0`, `H⁰ = 𝔤` and `H¹ = Z¹ = Hom(Γ, 𝔤)`.
- `G = GL₂`, `Γ = ℤ`, `ρ(1) = diag(1, −1)` over `ℚ`: `𝔤^{Ad ρ}` is the diagonal matrices, `B¹` the
  off-diagonal ones, `Z¹ = 𝔤`, so `H¹` is two-dimensional, the deformations of the eigenvalues.

### 1.4 The Zariski tangent space of the representation scheme

Let `Γ` be finitely generated and `Hom(Γ, G)` the representation scheme of
SurfaceGroupCharacterVarieties §4.1, representing `R ↦ Hom(Γ, G(R))`. For `ρ ∈ Hom(Γ, G)(k)`,
prove that the tangent space `T_ρ Hom(Γ, G)`, the fibre of `Hom(Γ, G)(k[ε]) → Hom(Γ, G)(k)` over
`ρ` with its `k`-module structure, is `Z¹(Γ, 𝔤_{Ad ∘ ρ})` by §1.2, and that the differential at `1`
of the orbit morphism `G → Hom(Γ, G)`, `g ↦ g · ρ`, is the map of §1.3, with image `B¹`
(Lubotzky–Magid, Propositions 2.2 and 2.3, pp. 33–34). For a finite presentation, `Z¹` is the
common kernel of the Fox derivatives of the relators evaluated at `ρ` (Weil 1964, §2, equations
(3)–(4), p. 151; Raghunathan, 6.9, p. 93, where `f_x'(φ) = φ(x)`).

*Needs:* §§1.2–1.3; SurfaceGroupCharacterVarieties §4.1.

**Checks.**

- `Γ = F_m` free: `Hom(F_m, G) = G^m`, `Z¹(F_m, 𝔤) = 𝔤^m` (a cocycle is free on the generators) and
  the tangent space of `G^m` at `ρ` is `𝔤^m`.
- `Γ = ℤ/2`, `G = 𝔾_m` over `𝔽₂`: `Hom = Spec 𝔽₂[t]/((t − 1)²)` and `Z¹(ℤ/2, 𝔽₂) = 𝔽₂`, of
  dimension one, matching the nonreduced point of SurfaceGroupCharacterVarieties §4.1's Check; the
  reduced variety has tangent space `0`, so `Z¹` is the tangent space of the scheme, not of the
  variety (Lubotzky–Magid, p. 31, `T_r(R) ⊂ T_r(𝐑)`).

### Dependencies

Mathlib group extensions and group cohomology in low degree; Tau Ceti's crossed cocycles and lifts
through group extensions, tangent spaces of affine group schemes, adjoint representation and
first-order deformations of matrix representations;
SurfaceGroupCharacterVarieties §4.1 for §1.4. Layer 1 supplies Layers 2 and 3.

## Layer 2: Weil's lemma and local rigidity for Lie groups

### 2.1 Weil's lemma

Let `𝕜` be `ℝ` or `ℂ` (`RCLike 𝕜`). Let `U`, `V` and `(W_i)_{i ∈ I}` be finite-dimensional
`C¹` manifolds over `𝕜`, `f : U → V` and `F_i : V → W_i` `C¹` maps with `F_i ∘ f` constant equal to
`c_i`, `X = ⋂_i F_i⁻¹(c_i)`, `a ∈ U` and `b = f(a)`. Put `M = image of df(a)` and
`L = ⋂_i ker dF_i(b)`, so that `M ⊆ L`. Prove **Weil's lemma**: if `L = M`, there is an open
neighbourhood `V₀` of `b` such that for every open `V' ⊆ V₀` containing `b`, `X ∩ V'` is an embedded
submanifold of `V'` of dimension `dim M` and equals `f(f⁻¹(V'))`; in particular `f` maps every
neighbourhood of `a` onto a neighbourhood of `b` in `X`. Route (Weil 1964, Lemma 1 and its proof,
pp. 149–150; Raghunathan, Lemma 6.8, pp. 91–92): since `T_b V` is finite-dimensional, finitely many
coordinate functions of the `F_i` near the `c_i` have linearly independent differentials at `b`
cutting out `L`; by the implicit function theorem their common zeros near `b` form a submanifold `Y`
with `T_b Y = L`, and `X` lies in `Y` near `b`; a submanifold `U₁ ∋ a` transversal to `ker df(a)`
with `dim U₁ = dim M` is mapped by `f` with bijective differential into `Y`, hence onto a
neighbourhood of `b` in `Y` by the inverse function theorem; so near `b`, `Y = f(U₁) ⊆ X ⊆ Y`.

`Suggested.lean` states the chart form, with `U`, `V`, `W_i` normed spaces, as `weil_lemma`.

*Needs:* Mathlib `HasStrictFDerivAt.implicitFunction`, `ContDiffAt.toOpenPartialHomeomorph`,
`IsManifold`, `mfderiv`.

**Checks.**

- With no `F_i` (so `X = V = ℝ` and `L = ℝ`) and `U = ℝ`: for `f(x) = x²`, `M = 0 ≠ L` and the
  image of a neighbourhood of `0` is `[0, ε)`, not a neighbourhood of `0` in `X`; for `f(x) = x³`,
  also `M = 0 ≠ L`, yet `f` is onto, so `L = M` is sufficient and not necessary.
- With `f` constant and `F_i` the coordinates of `V = ℝ²` minus their values at `b`, `L = M = 0`
  and `X = {b}` is a zero-dimensional submanifold.

### 2.2 The space of homomorphisms and local rigidity

Let `G` be a topological group and `Γ` finitely generated. On `Hom(Γ, G)` with
SurfaceGroupCharacterVarieties §4.2's topology of pointwise convergence, prove that the conjugation
action `G × Hom(Γ, G) → Hom(Γ, G)` is continuous (Raghunathan, 6.1, p. 89), and that for Hausdorff
`G` and a finite generating set `S`, evaluation on `S` is a homeomorphism of `Hom(Γ, G)` onto a
closed subset of `G^S`, the intersection of the closed sets `{w = 1}` for the words `w` in the
kernel of `F(S) → Γ` (Raghunathan, 6.2, p. 89). Define:
`ρ` is **locally rigid** (`IsLocallyRigid`) if for every neighbourhood `U` of `1` in `G` the set
`{g · ρ : g ∈ U}` is a neighbourhood of `ρ`; and `ρ` has **open orbit** if `G · ρ` is open in
`Hom(Γ, G)`, Raghunathan's Definition 6.5, p. 90 (Lubotzky–Magid, Definition 2.8, p. 38, call this
*rigid*). Prove that local rigidity implies open orbit, and that the two are equivalent when `G` is
locally compact, Hausdorff and σ-compact, in particular when `G` is a Lie group with countably many
connected components: if `G · ρ` is open, it is open in the closed subset `Hom(Γ, G)` of `G^S`,
hence locally compact Hausdorff and a Baire space; for a neighbourhood `U₀` of `1` choose a compact
neighbourhood `U` with `U⁻¹ U ⊆ U₀`; since `G` is σ-compact, countably many translates `g_n U · ρ`
cover `G · ρ` and are compact, so one, hence `U · ρ`, has an interior point `u · ρ` with `u ∈ U`,
and conjugating by `u⁻¹` gives a neighbourhood of `ρ` inside `U⁻¹ U · ρ ⊆ U₀ · ρ`. A Lie group in
Mathlib's sense need not be σ-compact, and the equivalence fails for one with uncountably many
components (Checks).

*Needs:* SurfaceGroupCharacterVarieties §4.2; Mathlib `BaireSpace`, `SigmaCompactSpace`, `LieGroup`.

**Checks.**

- `G = ℝ`, `Γ = ℤ`: conjugation is trivial, orbits are points, `Hom(ℤ, ℝ) = ℝ`, so no `ρ` is
  locally rigid, while `H¹(ℤ, ℝ) = ℝ ≠ 0`.
- `G` discrete: every `ρ` is locally rigid, since `{ρ}` is open in `Hom(Γ, G) ⊆ G^S` discrete.
- σ-compactness cannot be dropped: let `G = ℝ ⋊ ℝ_δ`, with `ℝ_δ` the reals with the discrete
  topology acting on `ℝ` by `s ↦ eᵗ s`, a one-dimensional Lie group with uncountably many
  components. For `Γ = ℤ` and `ρ(1) = (1, 0)`, conjugation by `(s, t)` gives `(eᵗ, 0)`, so
  `G · ρ = {(x, 0) : x > 0}` is open in `Hom(ℤ, G) = G`; but for `U = (−1, 1) × {0}` the set
  `U · ρ = {ρ}` is not a neighbourhood of `ρ`, so `ρ` has open orbit and is not locally rigid.

### 2.3 Weil's local rigidity theorem

Let `G` be a real Lie group with Lie algebra `𝔤 = LeftInvariantDerivation I G`, `Γ` finitely
generated with finite generating set `S`, and `ρ : Γ →* G` with `H¹(Γ, 𝔤_{Ad ∘ ρ}) = 0`. Prove
**Weil's theorem**: `ρ` is locally rigid; and there is a neighbourhood `V₀` of `ρ` in `G^S` such that
`Hom(Γ, G) ∩ V₀` is an embedded submanifold of `V₀`, of dimension `dim 𝔤 − dim 𝔤^{Ad ρ(Γ)}`, equal
to the intersection of `V₀` with the orbit `G · ρ` (Weil 1964, §3, the theorem on p. 152;
Raghunathan, Theorem 6.7, p. 91, proved in 6.9, pp. 92–93; Lubotzky–Magid, Theorem 2.6, p. 36, over
`ℂ`). Route: apply §2.1 to the orbit map `h : G → G^S`, `h(g) = (g ρ(s) g⁻¹)_s`, and the word maps
`f_x : G^S → G` of the elements `x` of the kernel of `F(S) → Γ`, with `X = ⋂ f_x⁻¹(1) = Hom(Γ, G)`.
In the right-translation trivialization the differential of `f_x` at `ρ` is `φ ↦ φ(x)` for the
unique cocycle `φ` on `F(S)` extending `φ : S → 𝔤`, so `L` is the space of cocycles of `F(S)`
vanishing on the kernel, which is `Z¹(Γ, 𝔤_{Ad ∘ ρ})` (§1.4 read on the Lie group, through §1.1 for
the semidirect product `𝔤 ⋊ G` of the tangent group), and `M = B¹` (§1.3). `L = M` is `H¹ = 0`.

`Suggested.lean` states the first conclusion as `isLocallyRigid_of_subsingleton_H1`, with
`lieAdRep ρ` the representation `Ad ∘ ρ` of `Γ` on `𝔤`.

The converse fails: `H¹(Γ, 𝔤_{Ad ∘ ρ}) = 0` is not necessary for local rigidity (§3.2 for the
algebraic statement, which is an equivalence only for reduced representation schemes).

*Needs:* §1.1; §1.3; §§2.1–2.2; Tau Ceti `TauCeti.Lie.Ad`, `TauCeti.Lie.Ad_apply`; Mathlib
`LeftInvariantDerivation`, `GroupLieAlgebra`, `groupCohomology.H1`.

**Checks.**

- `Γ` finite: `H¹(Γ, V) = 0` for every real representation (averaging over `Γ`), so every
  homomorphism of a finite group into a Lie group is locally rigid.
- Complex Lie groups: a complex Lie group is a real one, and for the real Lie algebra
  `H¹_ℝ(Γ, 𝔤) = H¹_ℂ(Γ, 𝔤)` as real vector spaces, so the theorem applies verbatim.
- Surface groups show the hypothesis is not vacuous: for `Γ = π₁(Σ_g)`, `g ≥ 2`, and `ρ` a
  Fuchsian uniformization in `PSL₂(ℝ)`, `dim Z¹ = (2g − 1) · 3` and `dim B¹ = 3` (centralizer
  trivial), so `dim H¹ = 6g − 6` (Goldman 1984, §1.2, the Proposition on p. 204, and §1.3), the
  dimension of Teichmüller space; `ρ` is not locally rigid.

### Dependencies

Layer 1; SurfaceGroupCharacterVarieties §4.2; Mathlib's manifolds, implicit and inverse function
theorems and Lie groups; Tau Ceti's `TauCeti.Lie.Ad`. Layer 2 supplies Layers 3 and 4.

## Layer 3: the algebraic form

### 3.1 Smoothness and open orbits over any field

Let `k` be a field, `G` a smooth affine algebraic group over `k` (coordinate Hopf algebra `A` of
finite type with `Algebra.Smooth k A`), `Γ` finitely generated and `ρ ∈ Hom(Γ, G)(k)` with
`H¹(Γ, 𝔤_{Ad ∘ ρ}) = 0`. Prove:

1. `Hom(Γ, G)` is smooth over `k` at `ρ`, of local dimension `dim G − dim 𝔤^{Ad ρ(Γ)}`;
2. the image of the orbit morphism `G → Hom(Γ, G)`, `g ↦ g · ρ`, contains an open neighbourhood of
   `ρ`; in particular, after base change to an algebraic closure, the orbit of `ρ` is open in
   `Hom(Γ, G)`.

Route: by §1.4 and §1.3, `dim T_ρ Hom(Γ, G) = dim Z¹ = dim B¹ = dim 𝔤 − dim 𝔤^{Ad ρ(Γ)}`. Base change
to an algebraic closure `k̄` (tangent spaces, `Z¹`, `B¹` and smoothness commute with it). The orbit
`O` of `ρ` with its reduced structure is locally closed and `dim O = dim G − dim Z_G(ρ)`, where
`Z_G(ρ)` is the scheme-theoretic stabilizer; `dim Z_G(ρ) ≤ dim Lie(Z_G(ρ)) = dim 𝔤^{Ad ρ(Γ)}`
(§1.3), and `dim G = dim 𝔤` by smoothness, so
`dim O ≥ dim B¹ = dim T_ρ ≥ dim_ρ Hom(Γ, G) ≥ dim O`. Equality gives regularity, hence smoothness,
of `Hom(Γ, G)` at `ρ`, so `Hom(Γ, G)` is integral near `ρ` and the locally closed `O` of full
dimension contains an open neighbourhood of `ρ`. Over `k`, the image of `G → Hom(Γ, G)` contains the
image of that neighbourhood under the open map `Hom(Γ, G)_{k̄} → Hom(Γ, G)`. Weil states the
algebraic case over a universal domain, of any characteristic (Weil 1964, §3, case (b), p. 152,
with Lemma 1 for non-singular varieties, p. 150, through Chevalley's theorem in Rosenlicht's
form); Lubotzky–Magid prove it for `GL_n` over an algebraically closed field of characteristic zero
by the dimension count above (Theorem 2.6 (a), (c), pp. 36–37, through Lemma 2.5, p. 35). The
smoothness hypothesis on `G` is automatic in characteristic zero (Cartier).

*Needs:* §§1.3–1.4; SurfaceGroupCharacterVarieties §4.1; SchemeAndStackFoundations §0.7; Mathlib
`Algebra.Smooth`, `IsLocalRing`, `ringKrullDim`.

**Checks.**

- The smoothness of `G` cannot be dropped: over `𝔽₃` let `G = μ₃ ⋊ ℤ/2`, the constant group `ℤ/2`
  acting on `μ₃` by inversion, `Γ = ℤ` and `ρ(1) = (1, τ)` with `τ` the generator of `ℤ/2`. Then
  `𝔤 = Lie(μ₃) = 𝔽₃`, `Ad ρ(1) = −1` and `H¹(ℤ, 𝔤) = 𝔽₃/(−1 − 1)𝔽₃ = 0`, yet `Hom(ℤ, G) = G` has
  local ring `𝔽₃[t]/((t − 1)³)` at `ρ`, which is not smooth; the dimension count uses
  `dim G = dim 𝔤`, which fails here (`0` against `1`).
- `Γ` finite of order invertible in `k`: `H¹(Γ, V) = 0` for every representation, so every point of
  `Hom(Γ, G)` is smooth with open orbit and `Hom(Γ, G)` is a finite disjoint union of orbits
  (Lubotzky–Magid, Corollary 2.7, p. 37, for `GL_n`).
- The converse of 2 fails outside characteristic zero: for `Γ = ℤ/2` and `G = 𝔾_m` over `𝔽₂`,
  `Hom(Γ, G)` is the single nonreduced point of §1.4's Check, its orbit is open (it is the whole
  space), and `H¹(ℤ/2, 𝔽₂) = 𝔽₂ ≠ 0` (Lubotzky–Magid, p. 30, note that an orbit can be open
  without `H¹` vanishing).

### 3.2 The converse in characteristic zero

Let `k` be a field of characteristic zero, `G` an affine algebraic group over `k`, `Γ` finitely
generated and `ρ ∈ Hom(Γ, G)(k)`. Prove that `H¹(Γ, 𝔤_{Ad ∘ ρ}) = 0` if and only if `Hom(Γ, G)` is
reduced near `ρ` and, after base change to an algebraic closure, the orbit of `ρ` is open
(Lubotzky–Magid, Theorem 2.6 and its converse, pp. 36–37, for `GL_n` over an algebraically closed
field). Route for the converse: in characteristic zero the orbit map `G → O` is smooth, so
`T_ρ O = B¹` (§1.3); an open orbit in a scheme reduced at `ρ` has `T_ρ O = T_ρ Hom(Γ, G) = Z¹`
(§1.4), so `Z¹ = B¹`.

*Needs:* §3.1; SchemeAndStackFoundations §0.7.

### 3.3 The analytic form over complete fields

Let `k` be a complete nontrivially normed field of characteristic zero (for instance `ℝ`, `ℂ` or a
finite extension of `ℚ_p`), `G` a smooth affine algebraic group over `k`, `Γ` finitely generated and
`ρ : Γ → G(k)` with `H¹(Γ, 𝔤_{Ad ∘ ρ}) = 0`. Give `G(k)` Tau Ceti's point topology
(`TauCeti.PointTopology.topology`) and `Hom(Γ, G(k))` the topology of pointwise convergence. Prove
that `ρ` is locally rigid. Route: §2.1 holds verbatim for `k`-analytic maps between `k`-analytic
manifolds, by the analytic implicit and inverse function theorems over a complete field (Weil 1964,
p. 149, states the lemma for analytic manifolds over any complete valued field); by the Jacobian
criterion `G(k)` is near `1` a `k`-analytic submanifold of `k^N` (for a closed embedding into
affine space) with tangent space `𝔤`, the orbit map and the word maps are polynomial, and the
computation of §2.3 applies with §1.4.

`Suggested.lean` states this as `isLocallyRigid_points_of_subsingleton_H1`. For `k = ℝ` it agrees
with §2.3 applied to the real Lie group `G(ℝ)`, whose Lie algebra is `𝔤` with the same adjoint
action.

*Needs:* §1.3; §1.4; §2.1; §2.3; Tau Ceti `TauCeti.PointTopology.topology`,
`TauCeti.PointTopology.isEmbedding_coeFn`;
Mathlib `HasStrictFDerivAt.implicitFunction`, `HasStrictFDerivAt.toOpenPartialHomeomorph`,
`AnalyticAt`.

**Checks.**

- `k = ℚ_p`, `G = GL₁`, `Γ = ℤ/2`: `Hom(ℤ/2, ℚ_p^×) = {±1}` is discrete, and `H¹ = 0`.

### 3.4 Rationality of locally rigid representations

Let `G` be an affine algebraic group over a number field `k` (coordinate Hopf algebra `A` of
finite type), `K = ℝ` or `ℂ` with `k ⊂ K`, `Γ` finitely generated, and `ρ : Γ → G(K)` with open
orbit in `Hom(Γ, G(K))` (§2.2), `G(K)` carrying Tau Ceti's point topology. Prove that there are a
number field `L` with `k ⊂ L ⊂ K` and `g ∈ G(K)` with `g ρ(γ) g⁻¹ ∈ G(L)` for every `γ ∈ Γ`
(Raghunathan, Proposition 6.6 and its proof, pp. 90–91: near `ρ` the orbit is cut out of `K^m` by
`p` polynomials over `k` with independent differentials, so by the implicit function theorem the
projection to the remaining coordinates is open on it, and points with coordinates in `k̄ ∩ K`
are dense in the orbit).

`Suggested.lean` states this as `exists_numberField_conj_of_isOpen_orbit`, a `K`-point lying in
`G(L)` when all its coordinates lie in `L`.

*Needs:* §2.2; §3.1; Tau Ceti `TauCeti.PointTopology.topology`; Mathlib `NumberField`,
`IntermediateField`, `HasStrictFDerivAt.implicitFunction`.

### Dependencies

Layers 1 and 2; SurfaceGroupCharacterVarieties §4.1; SchemeAndStackFoundations §0.7; Tau Ceti's
point topology. Layer 3 supplies Layer 4.

## Layer 4: uniform lattices

Throughout, `G` is a connected real Lie group with semisimple Lie algebra `𝔤` and `Γ ⊂ G` a uniform
lattice. From §4.2 on, `G` has finite centre (§4.1 reduces §4.6 to this case), `K ⊂ G` is a maximal
compact subgroup, connected, whose Lie algebra is the fixed algebra `𝔨` of a Cartan involution with
Cartan decomposition `𝔤 = 𝔨 ⊕ 𝔭` (RealSemisimpleLieGroups §0.1 and §5.4), and `X = K\G`, a
contractible Riemannian symmetric space on which `G` acts on the right (Raghunathan's convention,
Ch. VII, §3). RealSemisimpleLieGroups §§5.2 and 5.6 build `G/K` with `G` acting on the left; the
diffeomorphism `gK ↦ K g⁻¹` from `G/K` to `K\G` carries the left action of `h` to the right action
of `h⁻¹`, and `Λ\(G/K)` to `(K\G)/Λ` for a subgroup `Λ`. By Tau Ceti's
`Subgroup.fg_of_compactSpace_quotient`, `Γ` is finitely generated, so
Layers 2 and 3 apply to the inclusion `Γ → G`.

### 4.1 Reduction to the adjoint group and to torsion-free lattices

Prove: (a) when `G` has no compact factors, for `π : G → G' = Ad(G)` and `Γ' = π(Γ)`, `Γ'` is a
uniform lattice in `G'`, and every `1`-cocycle `c` of `Γ` in `𝔤_{Ad}` vanishes on `Γ ∩ Z(G)` and
factors through `Γ'`, so `H¹(Γ', 𝔤) → H¹(Γ, 𝔤)` is surjective (Raghunathan, Proposition 7.64,
p. 136, using Corollary 5.18, p. 84). By LatticesInLieGroups §4.2, `ΓZ(G)` is discrete and the
image of `Γ` in `G/Z(G)` is a lattice, cocompact as `Γ` is; and for `z ∈ Γ ∩ Z(G)`, comparing
`c(γz)` with `c(zγ)` puts `c(z)` in `𝔤^{Ad Γ}`, which is `0` by Borel density (LatticesInLieGroups
§4.2: a vector fixed by `Ad Γ` is fixed by `Ad G`, and `𝔤^{Ad G}` is the centre of `𝔤`);
(b) `Γ'` has a torsion-free normal subgroup `Γ₁` of finite index, by
Selberg's lemma for the finitely generated linear group `Γ' ⊂ GL(𝔤)`; (c) restriction
`H¹(Γ', 𝔤) → H¹(Γ₁, 𝔤)` is injective: for a cocycle `c` with `c|_{Γ₁} = (γ ↦ Ad γ X − X)`, the
average of `c(γ) − (Ad γ X − X)` over `Γ'/Γ₁`, which is defined since that cocycle is constant on
cosets of `Γ₁`, exhibits `c` as a coboundary (the corestriction–restriction identity in degree one;
`[Γ' : Γ₁]` is invertible in `ℝ`).

*Needs:* LatticesInLieGroups §4.2; BallQuotientsAndComplexHyperbolicLattices §6.3; Tau Ceti
`Subgroup.fg_of_compactSpace_quotient`, `TauCeti.groupCohomology.corestriction`,
`TauCeti.groupCohomology.map_subtype_id_comp_corestriction`.

### 4.2 Group cohomology as cohomology of invariant forms

For a torsion-free uniform lattice `Γ` and a finite-dimensional real representation `(ρ, F)` of
`G`, `Γ` acts freely and properly on the contractible manifold `X` (RealSemisimpleLieGroups §5.6),
and `M = X/Γ` is a compact manifold with universal cover `X` and fundamental group `Γ`. Prove:

- the complex `A(Γ, X, ρ)` of `F`-valued smooth forms `η` on `X` with `R_γ^* η = ρ(γ)⁻¹ η` computes
  `H^•(Γ, F)` (Raghunathan, Lemma 7.4, p. 108), the forms on the contractible `X` giving, by the
  Poincaré lemma and a partition of unity subordinate to translates of a fundamental domain, a
  resolution of `F` by `Γ`-acyclic modules; and it computes the de Rham cohomology of `M` with
  coefficients in the flat bundle `E(ρ) = X ×_Γ F` (Raghunathan, Lemmas 7.1–7.2, p. 107);
- lifting to `G`, `A(Γ, X, ρ)` is isomorphic to the relative Lie algebra complex
  `C^•(𝔤, K; C^∞(G)^Γ ⊗ F)` with `𝔤` acting by `ρ*(Y) f = Y f + ρ(Y) ∘ f`, so
  `H^p(Γ, F) ≅ H^p(𝔤, K; C^∞(G)^Γ ⊗ F)` (Raghunathan, Proposition 7.18, p. 114).

*Needs:* RealSemisimpleLieGroups §5.2; RealSemisimpleLieGroups §5.4; RealSemisimpleLieGroups §5.6;
ArithmeticLocallySymmetricSpaces
ALS.F.5; DifferentialGeometry Layer 6; DifferentialGeometry Layer 8; Mathlib
`groupCohomology`, `SmoothPartitionOfUnity`.

### 4.3 Hodge theory for the flat bundle

Give `E(ρ)` the metric induced by an inner product on `F` for which `ρ(𝔨)` is skew and `ρ(𝔭)`
symmetric (it exists by Raghunathan, Preliminaries §1.5, and is used in Ch. VII, §5, p. 125), and
`M` the metric of the Killing form on `𝔭`. Prove: the Laplacian `Δ = dδ + δd` on `E(ρ)`-valued forms, `δ` the formal
adjoint of `d` (not of a flat connection compatible with the metric, which need not exist), is a
formally self-adjoint nonnegative Laplace-type operator; so every closed form is cohomologous to a
unique harmonic one, `H^p(M, E(ρ))` is the space of harmonic `p`-forms, and if
`(Δη, η) ≥ c (η, η)` for some `c > 0` and all `p`-forms then `H^p(M, E(ρ)) = 0` (Raghunathan,
Proposition 7.10 and Corollary 7.11, p. 110).

*Needs:* §4.2; ComplexKahlerGeometry §5.7.

### 4.4 The Matsushima–Murakami formula

On the complex `C^•(𝔤, K; C^∞(G)^Γ ⊗ F)` of §4.2, with an orthonormal basis `Y₁, …, Y_N` of `𝔭` for
the Killing form, define the operators `D`, `D*`, `T_ρ` and `T_ρ*` of Raghunathan, Lemma 7.45, p. 129
(equations (7.44) and (7.46)), and prove the **Matsushima–Murakami formula**
`Δ_ρ = D D* + D* D + H_ρ`, where `H_ρ` is the zeroth-order operator given by the action of
`Σ_i ρ(Y_i)²` and the curvature terms `[Y_i, Y_j]` (Raghunathan, Proposition 7.43, p. 128, Lemmas
7.45 and 7.49, and Corollary 7.50, p. 130). Deduce that `Δ_ρ ξ = 0` exactly when `D ξ = 0`,
`D* ξ = 0` and `H_ρ ξ = 0` for compactly supported `ξ`.

*Needs:* §§4.2–4.3; RealSemisimpleLieGroups §0.1; Mathlib `killingForm`.

### 4.5 The quadratic form `Q_ρ` and Weil's positivity

For `p ≥ 1` let `Q_ρ^p` be the quadratic form `ξ ↦ ⟨H_ρ ξ, ξ⟩` on `Hom(∧^p 𝔭, F)`. Prove:

- (Raghunathan, Proposition 7.57, pp. 131–132) if `Q_ρ^p` is positive definite, then
  `(Δ ξ, ξ) ≥ C (ξ, ξ)` for compactly supported `ξ`, and for a uniform lattice `Γ`,
  `H^p(Γ, F) = 0`;
- (Lemma 7.58, p. 132) `Q_{Ad}^1` splits along the simple ideals `𝔤 = ⊕ 𝔤_r`, is positive definite
  on `Hom(𝔭_r, 𝔤_s)` for `r ≠ s` with `𝔤_s` noncompact, and restricts on `Hom(𝔭_r, 𝔤_r)` to the
  form of `𝔤_r`;
- (Lemma 7.59, pp. 132–133) for a real noncompact simple `𝔤`, `𝔨` is abelian exactly when
  `dim 𝔤 = 3`, and then `𝔤 ≅ 𝔰𝔩₂(ℝ)`;
- (Theorem 7.61, pp. 133–134) **Weil's positivity**: if `𝔤` has no compact and no three-dimensional
  simple ideals, `Q_{Ad}^1` is positive definite;
- (Proposition 7.62, p. 135) in general the null space of `Q_{Ad}^1` is
  `Hom(𝔭, 𝔤'') ⊕ ⊕_i Sym₀(𝔭_i)`, with `𝔤''` the maximal compact ideal, `𝔤_i` the three-dimensional
  simple ideals and `Sym₀(𝔭_i)` the trace-zero symmetric endomorphisms of `𝔭_i`.

*Needs:* §4.4; RealSemisimpleLieGroups §0.1; RealSemisimpleLieGroups §0.3; Mathlib
`LieAlgebra.IsSemisimple`, `LieAlgebra.IsSimple`, `killingForm`.

**Checks.**

- `𝔤 = 𝔰𝔩₂(ℝ)`: `𝔨 = 𝔰𝔬(2)` is abelian, `dim 𝔭 = 2`, and `Sym₀(𝔭)` is two-dimensional, so
  `Q_{Ad}^1` has a two-dimensional null space; consistently, `H¹(Γ, 𝔰𝔩₂(ℝ))` has dimension
  `6g − 6 > 0` for a surface group `Γ` of genus `g ≥ 2` (§2.3's Check). The null space does not
  force `H¹ ≠ 0`: for a cocompact Fuchsian group of signature `(g; m₁, …, m_n)`, a cocycle is free
  on the `2g + n` standard generators, each relation `c_j^{m_j} = 1` costs `dim 𝔤^{Ad c_j} = 1`
  (an elliptic element fixes only the Lie algebra of its rotation group) and the product relation
  costs `3`, so `dim H¹ = (6g + 2n − 3) − 3 = 6g − 6 + 2n`, which is `0` for the `(2, 3, 7)`
  triangle group, of signature `(0; 2, 3, 7)`.

### 4.6 Weil's vanishing theorem

Let `G` be a connected semisimple Lie group without compact factors and `Γ` a uniform lattice. For
each three-dimensional ideal `𝔤'` of `𝔤`, let `𝔤''` be its complementary ideal, `G''` the
corresponding connected normal subgroup and `π' : G → G/G''`. Prove **Weil's vanishing theorem**:
if `π'(Γ)` is dense in `G/G''` for every such `𝔤'`, then `H¹(Γ, 𝔤_{Ad}) = 0` (Raghunathan, Theorem
7.65, pp. 136–137). Route: by §4.1 reduce to `G` adjoint and `Γ` torsion-free; by §4.3 a class is a
harmonic `𝔤`-valued `1`-form `ξ`; by §§4.4–4.5, `ξ` vanishes on `Hom(𝔭', 𝔤)` for the sum `𝔭'` of
the non-three-dimensional parts and takes values in `Sym₀(𝔭_i)` on each `𝔭_i`; `Dξ = 0` makes the
`𝔭_i`-component invariant under the normal subgroup `H_i` with Lie algebra the complement of `𝔤_i`,
hence constant by density of `H_i Γ`; and the `K`-equivariance of `ξ` under the one-dimensional
`𝔨_i`, which rotates `𝔭_i`, forces a symmetric trace-zero endomorphism commuting with a rotation to
vanish. Corollaries:

- (Raghunathan, Theorem 7.63, p. 135) if `G` has no compact or three-dimensional factors,
  `H¹(Γ, 𝔤_{Ad}) = 0` for every uniform lattice;
- (Corollary 7.66, p. 137) if `Γ` is irreducible and `G` is not locally isomorphic to `SL₂(ℝ)`,
  `H¹(Γ, 𝔤_{Ad}) = 0`: each `G''` is then a proper closed connected normal subgroup `≠ 1`, so
  `π'(Γ)` is dense in `G/G''` by irreducibility (LatticesInLieGroups §4.3; Raghunathan, Corollary
  5.21, p. 86).

`Suggested.lean` states the first corollary as `subsingleton_H1_ad_of_compactSpace_quotient`, with
`NoCompactOrThreeDimFactors` the hypothesis on the simple ideals of `𝔤`, and the second as
`subsingleton_H1_ad_of_irreducible`.

*Needs:* §§4.1–4.5; RealSemisimpleLieGroups §2.1; LatticesInLieGroups §4.3.

**Checks.**

- Reducible lattices in `SL₂(ℝ) × SL₂(ℝ)`: for `Γ = Γ₁ × Γ₂` with `Γ_i ⊂ SL₂(ℝ)` a lift of a
  cocompact Fuchsian surface group of genus `g_i ≥ 2`, the image
  of `Γ` in either factor is discrete, not dense, and indeed
  `H¹(Γ, 𝔤) ⊇ H¹(Γ₁, 𝔰𝔩₂(ℝ)) ≠ 0` (inflation along the projection), so the density hypothesis
  cannot be dropped; for an irreducible lattice in `SL₂(ℝ) × SL₂(ℝ)` the theorem gives `H¹ = 0`.
- `G = SL₂(ℂ)` viewed as a real group, `𝔤 = 𝔰𝔩₂(ℂ)` of real dimension six and simple: no
  three-dimensional ideal, so `H¹(Γ, 𝔤) = 0` for every uniform lattice, the Lie algebra form of the
  local rigidity of closed hyperbolic `3`-manifold groups.

### 4.7 Local rigidity of uniform lattices

Under the hypotheses of §4.6, prove: (a) the inclusion `Γ → G` is locally rigid, and near it
`Hom(Γ, G)` is the orbit of the inclusion, of dimension `dim 𝔤` (the centralizer of `Γ` is the
centre of `G`, discrete: LatticesInLieGroups §4.2; Raghunathan, Corollary 5.18, p. 84) (§2.3 with
§4.6; Weil, as quoted by Raghunathan, Theorem 6.7 and §5 of Ch. VII); (b) if `G` is the identity
component of `𝐆(ℝ)` for a semisimple algebraic group `𝐆` over a number field `k ⊂ ℝ`, there are a
number field `L` with `k ⊂ L ⊂ ℝ` and `g ∈ G` with `g Γ g⁻¹ ⊂ 𝐆(L)` (Raghunathan, Theorem 7.67,
pp. 137–138). Route for (b): by (a) the orbit of the inclusion is open in `Hom(Γ, G)`, which is open
in `Hom(Γ, 𝐆(ℝ))` because `G` is open in `𝐆(ℝ)`, so §3.4 gives such a `g` in `𝐆(ℝ)`; it can be
taken in `G`, since each of the finitely many components of `𝐆(ℝ)` contains a point of `𝐆(L₀)`
for some number field `L₀ ⊂ ℝ`.

`Suggested.lean` states (a) as `isLocallyRigid_subtype_of_compactSpace_quotient`.

*Needs:* §2.3; §3.4; §4.6; LatticesInLieGroups §4.2.

### 4.8 Comparison with Calabi–Vesentini, Selberg and Mostow

This section fixes how the rigidity statements owned here and elsewhere relate; it has no targets
of its own beyond the Checks.

- Selberg first proved the local rigidity of uniform lattices in `SL_n(ℝ)`, `n ≥ 3`; when `G/K`
  is Hermitian, Calabi and Vesentini first established the vanishing of §4.6, in a form that is
  stronger in that case (Raghunathan, Remark 7.68, p. 138).
- Mostow's strong rigidity is global: for `n ≥ 3`, an isomorphism of fundamental groups of closed
  hyperbolic `n`-manifolds is induced by an isometry (GeometricTopology §7.2). It concerns
  isomorphisms between lattices, so it implies local rigidity of the inclusion, up to the finite
  group `Out` of the lattice in those cases, only together with Weil's theorem that a homomorphism
  near the inclusion of a uniform lattice is injective with discrete cocompact image; §4.7 gives
  local rigidity for every uniform lattice satisfying §4.6, including those to which Mostow's
  theorem as owned there does not apply (Raghunathan, Remark 7.68, p. 138).
- Non-uniform lattices: Garland and Raghunathan prove the analogue of §4.6 for non-uniform lattices
  in groups of real rank one (Raghunathan, Remark 7.68), while non-uniform lattices in `SL₂(ℂ)` are
  not locally rigid: the holonomy of a cusped hyperbolic `3`-manifold deforms in a family of
  complex dimension the number of cusps (GeometricTopologyPartII §3.2, Thurston's hyperbolic Dehn
  surgery).

**Checks.**

- Genus `g ≥ 2` surface groups in `PSL₂(ℝ)`: `G = PSL₂(ℝ)` is three-dimensional, §4.6 does not
  apply, and `dim H¹ = 6g − 6 > 0` (Goldman 1984, §1.2, Proposition, p. 204): the uniformization
  deforms through Teichmüller space, and Mostow's theorem has no analogue in dimension two.

### Dependencies

Layers 2 and 3; RealSemisimpleLieGroups §§0.1, 0.3, 2.1, 5.2, 5.4, 5.6; ArithmeticLocallySymmetricSpaces
ALS.F.5; ComplexKahlerGeometry §5.7; DifferentialGeometry Layers 6 and 8; LatticesInLieGroups
§§4.2–4.3; BallQuotientsAndComplexHyperbolicLattices §6.3; Tau Ceti `Subgroup.fg_of_compactSpace_quotient`,
`TauCeti.groupCohomology.map_subtype_id_comp_corestriction`.

## Downstream consumers

- MappingClassGroupsAndCanonicalRepresentations §1.3: its first item, the bijection between
  constant-determinant first-order deformations and `H¹(G, ad ρ_A)`, is the case `G = GL_r` of
  §1.2 (proved in Tau Ceti as `TauCeti.DualNumberDeformation.constDetEquivH1`).
- GeometricTopologyPartII §3.3 uses the identification of the Zariski tangent space of
  `R(π₁ M̄)` with `Z¹` (§1.4), and the Check of its §3.1 on closed hyperbolic manifolds rests on
  §4.6's `SL₂(ℂ)` Check.

## Scope and ownership

This roadmap owns:

- for a split group extension with abelian kernel, the comparison of the classification of lifts by
  crossed cocycles with Mathlib's additive `Z¹`, `B¹` and `H¹`, and the stabilizer `H⁰` (§1.1);
- the identification of the dual-number lifts of a homomorphism into the points of an affine group
  scheme over any commutative ring with `Z¹(Γ, 𝔤_{Ad ∘ ρ})`, of infinitesimal conjugation with
  `B¹` and of first-order deformations with `H¹`, and its agreement with Tau Ceti's `GL_n` case
  (§§1.2–1.3); the Zariski tangent space of the representation scheme and the differential of the
  orbit morphism (§1.4);
- Weil's lemma (§2.1), local rigidity and open orbits in `Hom(Γ, G)` (§2.2), and Weil's local
  rigidity theorem for real Lie groups with the submanifold structure of `Hom(Γ, G)` near `ρ`
  (§2.3);
- the algebraic form over every field for smooth groups, the converse in characteristic zero, the
  analytic form over complete fields of characteristic zero, and the rationality of locally rigid
  representations over number fields (Layer 3);
- the reduction steps for uniform lattices, group cohomology as cohomology of invariant forms on
  `G/K`, Hodge theory of the flat bundle `E(ρ)` over a compact locally symmetric manifold, the
  Matsushima–Murakami formula, the quadratic form `Q_ρ` with Weil's positivity, Weil's vanishing
  theorem and the local rigidity and rationality of uniform lattices (Layer 4).

It consumes, and does not rebuild: the classification of lifts through a group extension by
crossed cocycles and nonabelian `H¹`, already in Tau Ceti (`TauCeti.CrossedCocycle.semidirectHomEquiv`,
`GroupExtension.Splitting.nonabelianH1Equiv`, `GroupExtension.pullbackSplittingEquiv`); the
representation scheme `Hom(Γ, G)` and its pointwise
topology (SurfaceGroupCharacterVarieties §§4.1–4.2); Lie groups, `Ad`, Cartan decompositions and
the symmetric space `G/K` with quotients by discrete subgroups (RepresentationTheory/LieGroups,
RealSemisimpleLieGroups); Borel density, the centralizer of a lattice and irreducible lattices
(LatticesInLieGroups §§4.2–4.3); Selberg's lemma (BallQuotientsAndComplexHyperbolicLattices §6.3);
relative Lie algebra cochains and invariant forms
(ArithmeticLocallySymmetricSpaces ALS.F.5); elliptic theory and the Hodge theorem for Laplace-type
systems (ComplexKahlerGeometry §5.7); differential forms and the de Rham theorem
(DifferentialGeometry Layers 6 and 8); local dimension and the fibre-dimension formula
(SchemeAndStackFoundations §0.7).

Not owned and not planned here: Mostow strong rigidity (GeometricTopology §7.2 for real hyperbolic
manifolds), Margulis superrigidity and arithmeticity, the analogue of §4.6 for non-uniform lattices
(Garland–Raghunathan) and Raghunathan's vanishing of `H¹(Γ, F)` for nontrivial irreducible `F`, the
deformation theory of cusped hyperbolic structures (GeometricTopologyPartII Layers 3–4), the
symplectic structure on character varieties and the obstruction theory of higher-order
deformations (the bracket `H¹ × H¹ → H²` of Goldman 1984, §1.4), Calabi–Vesentini's theorem for
Hermitian `G/K`, and the deformation theory of Galois representations
(LocalGaloisDeformationRings, GlobalGaloisDeformations), which uses continuous cohomology of
profinite groups.

## Exact supplier contracts

### From Mathlib

`GroupExtension`, `GroupExtension.Splitting`, `GroupExtension.conjAct`,
`GroupExtension.Splitting.semidirectProductMulEquiv`; `groupCohomology.cocycles₁`,
`groupCohomology.coboundaries₁`, `groupCohomology.H1`, `groupCohomology.IsCocycle₁`,
`groupCohomology.IsCoboundary₁`, `Rep.of`; `Group.FG`; `LieGroup`, `LeftInvariantDerivation`,
`GroupLieAlgebra`, `mfderiv`, `IsManifold`; `HasStrictFDerivAt.implicitFunction`,
`HasStrictFDerivAt.toOpenPartialHomeomorph`, `ContDiffAt.toOpenPartialHomeomorph`, `AnalyticAt`;
`Algebra.Smooth`, `Algebra.FiniteType`, `ringKrullDim`; `LieAlgebra.IsSemisimple`, `killingForm`,
`LieAlgebra.SpecialLinear.sl`; `NumberField`, `IntermediateField`; `Additive`, `groupCohomology.H0`;
`BaireSpace`, `SigmaCompactSpace`; `SmoothPartitionOfUnity`.

### From Tau Ceti

- Lifts through group extensions and crossed cocycles
  (`TauCeti/GroupTheory/CrossedCocycle/Splitting.lean`,
  `TauCeti/GroupTheory/GroupExtension/NonabelianH1.lean`,
  `TauCeti/GroupTheory/GroupExtension/Pullback.lean`):
  `TauCeti.CrossedCocycle.semidirectHomEquiv` (crossed cocycles for the action through `η` are the
  lifts of `η` to `H ⋊ Q`, for any group `H`), `TauCeti.CrossedCocycle.toSemidirectHom_smul` (gauge
  is conjugation by `H`), `TauCeti.CrossedCocycle.toSemidirectHom_comap` (restriction),
  `GroupExtension.Splitting.cocycleEquiv`, `GroupExtension.Splitting.toCocycle_equiv_iff`,
  `GroupExtension.Splitting.nonabelianH1Equiv` (splittings and their conjugacy classes against
  nonabelian cocycles and `H¹`), `GroupExtension.pullbackSplittingEquiv` (lifts of `q` are the
  splittings of the pullback along `q`).
- Tangent spaces of affine group schemes (`TauCeti/Algebra/AlgebraicGroup/Tangent/`):
  `TauCeti.Bialgebra.CounitAlgebra`, `TauCeti.dualNumberReduction`, `TauCeti.tangentKer`,
  `TauCeti.derivationMulEquivTangentKer`, `Derivation.adRepresentation`,
  `Derivation.snd_conjugate_tangentPoint`, `Derivation.adDerivation_eq_self_iff_commute_tangentPoint`,
  `AlgHom.mapValue`.
- First-order deformations of matrix representations (`TauCeti/RingTheory/Deformation/FirstOrder.lean`):
  `TauCeti.DualNumberLift.cocycleEquiv`, `TauCeti.DualNumberDeformation.equivH1`,
  `TauCeti.DualNumberDeformation.constDetEquivH1`, `TauCeti.adRepresentation`.
- Lie groups: `TauCeti.Lie.Ad`, `TauCeti.Lie.Ad_apply` (`TauCeti/Geometry/Lie/Adjoint/Derivation.lean`).
- Point topology: `TauCeti.PointTopology.topology`, `TauCeti.PointTopology.isEmbedding_coeFn`.
- Uniform lattices: `Subgroup.fg_of_compactSpace_quotient`
  (`TauCeti/Topology/Algebra/Group/Cocompact.lean`).
- Group cohomology: `TauCeti.groupCohomology.corestriction`,
  `TauCeti.groupCohomology.map_subtype_id_comp_corestriction` (corestriction after restriction is
  multiplication by the index).

### From SurfaceGroupCharacterVarieties

§4.1: the representation scheme `Hom(Γ, G)` of a finitely generated group in an affine group scheme
over a commutative ring, representing `R ↦ Hom(Γ, G(R))`, with the conjugation coaction and
`conjOrbit`. §4.2: the topology of pointwise convergence `pointwiseTopology` on `Hom(Γ, H)` for a
topological group `H`.

### From RealSemisimpleLieGroups

§0.1: Cartan involutions and the Cartan decomposition `𝔤 = 𝔨 ⊕ 𝔭` with its bracket and
Killing-form relations. §0.3: ideals, products and compactness of simple factors. §2.1: real rank,
factors and compact factors of a group. §5.2: the symmetric space `G/K` as a manifold.
§5.4: maximal compact subgroups and their correspondence with Cartan
involutions for connected groups with finite centre. §5.6: for a discrete subgroup `Λ` acting freely, `Λ\X` is a complete locally symmetric manifold with universal
cover `X` and deck group `Λ`.

### From LatticesInLieGroups

For a connected semisimple Lie group `G` without compact factors: §4.2, Borel density (a vector of a
finite-dimensional representation fixed by a lattice `Γ` is fixed by `G`) and its consequences, the
centralizer of `Γ` is the centre `Z(G)`, `ΓZ(G)` is discrete and the image of `Γ` in `G/Z(G)` is a
lattice; §4.3, for centre-free `G`, irreducible lattices, `ΓN` dense in `G` for every connected
closed normal subgroup `N ≠ 1`.

### From BallQuotientsAndComplexHyperbolicLattices

§6.3: Selberg's lemma in eigenvalue form: a finitely generated subgroup of `GL_ι(F)` over a field
has a normal subgroup of finite index whose elements have no nontrivial roots of unity as
eigenvalues, in particular a torsion-free one.

### From ArithmeticLocallySymmetricSpaces

ALS.F.5: the relative Lie algebra complex `C^•(𝔤, K; W)` and the identification of `H`-invariant
`W`-valued forms on `H/K` with it.

### From ComplexKahlerGeometry

§5.7: for a formally self-adjoint nonnegative Laplace-type system on a compact boundaryless
manifold, its self-adjoint realization, spectral decomposition and elliptic regularity, hence the
Hodge decomposition of each degree into harmonic sections and the range of the operator.

### From DifferentialGeometry

Layer 6: the de Rham complex, cohomology and the Poincaré lemma. Layer 8: the de Rham theorem.

### From SchemeAndStackFoundations

§0.7: local dimension of schemes of finite type over a field and the fibre-dimension formula.

## References

- **Weil 1964**: A. Weil, *Remarks on the cohomology of groups*, Ann. of Math. 80 (1964), 149–157.
  Lemma 1 and its proof, pp. 149–150 (analytic, `C^r` and algebraic cases); §2, cocycles as affine
  actions and the Fox-derivative equations (3)–(4), pp. 150–151; §3, the local rigidity theorem for
  Lie groups and algebraic groups, pp. 151–152.
- **Weil 1962**: A. Weil, *On discrete subgroups of Lie groups II*, Ann. of Math. 75 (1962), where
  nos. 6–10 determine `H¹(Γ, 𝔤)`, as Weil 1964, §3, p. 152, states. The vanishing theorem is cited
  here from Raghunathan's account.
- **Raghunathan**: M. S. Raghunathan, *Discrete Subgroups of Lie Groups*, Ergebnisse der Mathematik
  68, Springer (1972). Ch. V: Corollary 5.18, p. 84; Corollary 5.21, p. 86. Ch. VI: 6.1–6.2,
  p. 89; Definition 6.5 and Proposition 6.6, pp. 90–91; Theorem 6.7 and Lemma 6.8, pp. 91–92;
  6.9, pp. 92–93. Ch. VII: Lemmas 7.1–7.4, pp. 107–108; Proposition 7.10 and Corollary 7.11,
  p. 110; Proposition 7.18, p. 114; Proposition 7.43, p. 128; Lemma 7.45, p. 129; Corollary 7.50,
  p. 131; Proposition 7.57, pp. 131–132; Lemmas 7.58–7.59, pp. 132–133; Theorem 7.61, pp. 133–134;
  Proposition 7.62 and Theorem 7.63, p. 135; Proposition 7.64, p. 136; Theorem 7.65, pp. 136–137;
  Corollary 7.66, p. 137; Theorem 7.67, pp. 137–138; Remarks 7.68, p. 138.
- **Lubotzky–Magid**: A. Lubotzky and A. R. Magid, *Varieties of representations of finitely
  generated groups*, Mem. Amer. Math. Soc. 58 (1985), no. 336. §2: tangent spaces and dimensions,
  pp. 30–31; Proposition 2.2 and the remark after it, p. 33; Proposition 2.3 and Corollary 2.4,
  pp. 34–35; Lemma 2.5, p. 35; Theorem 2.6, pp. 36–37; Corollary 2.7, p. 37; Definition 2.8,
  p. 38.
- **Goldman 1984**: W. M. Goldman, *The symplectic nature of fundamental groups of surfaces*, Adv.
  Math. 54 (1984), 200–225. §1.2, the Zariski tangent space `Z¹` and the Proposition on
  `dim Z¹` for surface groups, pp. 203–204; §1.3, the orbit tangent space `B¹`, p. 204; §1.4, the
  obstruction bracket, pp. 205–206.
