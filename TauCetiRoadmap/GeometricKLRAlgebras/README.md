# Roadmap: Lusztig's perverse sheaves on quiver representation spaces and the geometric realization of KLR algebras

**Summary.** Let `Γ` be a quiver with finite vertex set `I` and no loops, and let `𝐟` be Lusztig's
algebra for the symmetric Cartan matrix `aᵢⱼ = 2δᵢⱼ − hᵢⱼ − hⱼᵢ` (`hᵢⱼ` the number of arrows
`i → j`), with its integral form `_𝒜𝐟` over `𝒜 = ℤ[q, q⁻¹]`. For an `I`-graded vector space `V` the
group `G_V = Πᵢ GL(Vᵢ)` acts on the space `E_V = ⊕_(h : i → j) Hom(Vᵢ, Vⱼ)` of representations of
`Γ` on `V`, and for every sequence `𝐢` of vertices the variety `F̃_𝐢` of pairs (representation,
complete flag of subrepresentations of type `𝐢`) maps properly to `E_V`. Lusztig's sheaves are the
direct images `L_𝐢` of the constant sheaves along these maps. By the decomposition theorem they
are direct sums of shifted simple perverse sheaves; the simple perverse sheaves that occur form a
finite set `𝒫_V`, and their shifts span an additive category `𝒬_V`. Induction and restriction
along the varieties of short exact sequences make `⊕_V K(𝒬_V)` a twisted bialgebra over `𝒜`.

This roadmap builds that theory and its algebraic shadow. Its headline theorems are these.

- *Lusztig's theorem.* `θᵢ^(m) ↦ [L_(i^(m))]` extends to an isomorphism of `𝒜`-algebras
  `_𝒜𝐟 ≅ ⊕_V K(𝒬_V)`, independent of the orientation of `Γ`; it commutes with the bar
  involutions and matches the geometric pairing and restriction with Lusztig's form and coproduct
  conjugated by the bar involutions. The classes of the simple perverse sheaves form an
  `𝒜`-basis, Lusztig's canonical basis `𝐁`.
  Every `L ∈ 𝒫_V` is Verdier self-dual, so each `b ∈ 𝐁` is bar-invariant; the structure constants
  of multiplication and comultiplication lie in `ℕ[q, q⁻¹]`, and the form takes values in
  `δ_(bb′) + qℕ[[q]]`.
- *Comparison with Kashiwara* (Grojnowski–Lusztig). `𝐁` is Kashiwara's global basis
  `{G(b) : b ∈ B(∞)}`, and for dominant `Λ` the nonzero `b·v_Λ` are the global basis of `V(Λ)`.
  In particular, in every symmetric type the global basis is an `𝒜`-basis of `_𝒜𝐟`.
- *Geometric realization* (Varagnolo–Vasserot, Rouquier). Over `ℂ` with `ℚ̄_ℓ` coefficients, the
  KLR algebra `R(ν)` with the parameters `Qᵢⱼ(u, v) = (−1)^(hᵢⱼ)(u − v)^(hᵢⱼ+hⱼᵢ)` is isomorphic,
  as a graded algebra, to the `G_V`-equivariant Ext algebra of `⊕_𝐢 L_𝐢[dim F̃_𝐢]`, by an
  isomorphism sending `e(𝐢)` to the projection onto `L_𝐢`, the dots to Chern classes of the
  tautological line bundles and duality of modules to Verdier duality.
- *The Varagnolo–Vasserot theorem.* Over any field of characteristic `0`, with these parameters,
  the categorification isomorphism `γ : _𝒜𝐟 ≅ K₀(R)` maps `𝐁` onto the set of classes of the
  indecomposable graded projective `R(ν)`-modules `P` with `P ≅ P^#`; every indecomposable
  graded projective is such a `P` shifted, uniquely. The graded simple modules give the dual
  basis. `R(ν)` is graded Morita equivalent to a non-negatively graded algebra with semisimple
  degree-zero part.
- *Cyclotomic consequence.* For dominant `Λ`, the isomorphism `V_𝒜(Λ) ≅ K₀(R^Λ)` maps the global
  basis of `V(Λ)` onto the classes of the self-dual indecomposable projective `R^Λ(ν)`-modules, and
  the divided-power operators act on it with coefficients in `ℕ[q, q⁻¹]`.
- *Weighted KLR algebras* (Webster). For a weighting `ϑ` of the arrows, Webster's weighted KLR
  algebra `W^ϑ(ν)` has a basis of permutation type, and for parameters `Q_e(u, v) = u − v` it is the
  equivariant Ext algebra of the direct images from varieties of loaded flags; it is graded Morita
  equivalent to a non-negatively graded algebra with semisimple degree-zero part, and so is its
  reduced quotient for a Crawley-Boevey quiver.

**Neighbouring roadmaps.** **KLRAlgebras** supplies the KLR algebras, their gradings and
symmetries, induction and restriction, simple modules, the categorification `_𝒜𝐟 ≅ K₀(R)` and the
cyclotomic quotients with `V_𝒜(Λ) ≅ K₀(R^Λ)`; this roadmap identifies the bases.
**KacMoodyPartII** supplies Kashiwara's crystals and global bases, which Layer 3 compares with the
geometric basis. **EtaleDualityAndPerverseSheaves** supplies perverse sheaves, intersection
complexes, weights, the decomposition theorem over `𝔽̄_q` and over `ℂ`, and the transfer between
them. **FourierDeligneTransform** supplies the transform that changes the orientation of `Γ`.
The **CyclotomicHeckeAlgebras** and **TensorProductAlgebrasAndKnotHomology** roadmaps consume
Layers 3, 5, 6 and 8.

**Layers.**

- **Layer 0** builds equivariant cohomology and Borel–Moore homology of varieties with an action of
  a product of general linear groups, through finite-dimensional approximations, with Chern
  classes, pushforward, pullback, localization to torus-fixed points, equivariant formality for
  paved varieties, and convolution algebras with their comparison to Ext algebras.
- **Layer 1** builds the representation spaces, the quiver flag varieties and the varieties of
  pairs of flags, with their stratification by relative position.
- **Layer 2** builds Lusztig's sheaves, the categories `𝒬_V`, induction, restriction, the
  geometric pairing and the Fourier–Deligne transform between orientations, over `𝔽̄_p`.
- **Layer 3** proves Lusztig's theorem, constructs the canonical basis, its positivity and its
  compatibility with the integrable modules, compares it with Kashiwara's global basis, and
  transfers everything to `ℂ`.
- **Layer 4** proves the geometric realization of KLR algebras and its non-equivariant
  quotient.
- **Layer 5** proves the Varagnolo–Vasserot theorem over every field of characteristic `0`, and
  its consequences for simple modules and positivity.
- **Layer 6** proves the cyclotomic consequence.
- **Layer 7** defines Webster's weighted KLR algebras and proves their basis theorem.
- **Layer 8** proves the geometric realization of weighted KLR algebras and their reduced
  quotients.

## Conventions

- **Quivers.** A quiver is `Γ = (I, H, s, t)` with `I` and `H` finite and `s(h) ≠ t(h)` for every
  arrow. `hᵢⱼ = #{h : s(h) = i, t(h) = j}`, `aᵢⱼ = 2` if `i = j` and `−hᵢⱼ − hⱼᵢ` otherwise, and all
  symmetrizers are `1`, so `(αᵢ, αⱼ) = aᵢⱼ`. This is the Cartan datum of KLRAlgebras with `dᵢ = 1`,
  a `TauCeti.SymmetrizableDatum` (`LooplessQuiver` and `quiverCartan` in `Suggested.lean`). Every
  symmetric generalized Cartan matrix on a finite set arises from some quiver. For `ν ∈ ℕ[I]`,
  `|ν| = Σνᵢ`, and the Euler form is `⟨ν, ν′⟩ = Σᵢ νᵢν′ᵢ − Σ_h ν_(s(h))ν′_(t(h))`, with
  `(ν, ν′) = ⟨ν, ν′⟩ + ⟨ν′, ν⟩`.
- **Infinite vertex sets.** KLRAlgebras works with an arbitrary index type. A statement of Layers
  5–6 in degree `ν` concerns only the finite full subquiver on the support of `ν` (KLRAlgebras,
  Conventions and §6.1), so for a quiver with infinitely many vertices and finitely many arrows
  between any two (such as the linear quiver with vertex set `ℤ`) the statements below hold degree
  by degree.
- **Geometric parameters.** For a quiver `Γ` over a commutative ring `k`, the *geometric KLR
  parameters* are `tᵢⱼ = (−1)^(hᵢⱼ)` and, for `p + q = −aᵢⱼ` with `0 < p` and `0 < q`,
  `sᵢⱼ^(pq) = (−1)^(hᵢⱼ + q) binom(−aᵢⱼ, p)`, the others zero, so that
  `Qᵢⱼ(u, v) = (−1)^(hᵢⱼ)(u − v)^(hᵢⱼ+hⱼᵢ)` (Varagnolo–Vasserot §3.3(c); Rouquier, *Quiver Hecke
  algebras*, §3.2.4; Webster, *Canonical bases*, (8.21)); in `Suggested.lean` they are
  `geometricParameters`, a `TauCeti.KLR.Parameters`, with this `Q` (`geometricParameters_Q`). They
  are homogeneous (`geometricParameters_isHomogeneous`). Reversing arrows
  changes them by a rescaling of KLRAlgebras §1.3 (`κᵢⱼ = −1` for one ordering of each pair whose
  arrow count `hᵢⱼ` changes parity), so `R(ν)` depends up to graded isomorphism only on the
  underlying graph; every statement below is invariant under that isomorphism, because it
  commutes with `ω` and with induction.
- **Geometry.** `𝕜` is an algebraically closed field, `ℓ` a prime invertible in `𝕜`, and `D(X)`
  the bounded constructible derived category of `ℚ̄_ℓ`-sheaves on a separated `𝕜`-scheme `X` of
  finite type, as in EtaleDualityAndPerverseSheaves §§3.1 and 3.3, with the six operations of
  EtaleCohomologyFoundations §§F.1, F.2.1–F.2.5 and F.5, Verdier duality `D`, the middle perverse
  `t`-structure (EtaleCohomologyFoundations §F.8) and shift `[n]`. Tate twists are suppressed over
  `𝕜`; over a finite field `𝔽_q` they are kept and `[n]` is accompanied by `(n/2)` as in Lusztig,
  for a fixed square root of `q` in `ℚ̄_ℓ`. Varieties are reduced separated schemes of finite type
  over `𝕜`.
- **Graded Ext.** `Ext^•(A, B) = ⊕_n Hom(A, B[n])`, with `Hom(A, B[n])` in degree `n` and Yoneda
  product `Ext^•(B, C) × Ext^•(A, B) → Ext^•(A, C)`. For a graded algebra `E` acting on the left of
  `Ext^•(A, −)` by precomposition, `Ext^•(A, B)` is a graded right `E`-module; Layer 4 makes it a
  left module over `E^op`, and pins which side is used.
- **`q`, `v` and shifts.** KLRAlgebras writes `𝒜 = ℤ[q, q⁻¹]` with `[M⟨1⟩] = q[M]`, `M⟨1⟩_d =
  M_(d−1)`, and identifies KacMoodyPartII's parameter as `v = q⁻¹`. On `K(𝒬_V)` this roadmap lets
  `v = q⁻¹` act by `[L] ↦ [L[1]]` (Lusztig's and Schiffmann's convention, `vⁿb_P = b_(P[n])`).
  Then `Ext^•(A, B[1])` is `Ext^•(A, B)⟨−1⟩` as a graded vector space, so the functors of Layer 5
  are `𝒜`-linear. The bar involution of `𝐟` fixes every `θᵢ^(m)` and is semilinear for `q ↦ q⁻¹`;
  on `K(𝒬_V)` it is `[L] ↦ [DL]`.
- **Independence of the `q`-convention.** If `λ : K(𝒬) → _𝒜𝐟` is an isomorphism of algebras,
  linear for `v`, with `λ[L_(i^(m))] = θᵢ^(m)` (each `L_(i^(m))` self-dual), then `λ ∘ ¯`, with `¯`
  the bar involution of `K(𝒬)`, is an isomorphism of rings, linear for `v ↦ v⁻¹`, with the same
  values on the self-dual objects. Since every `L ∈ 𝒫_V` is self-dual (§3.2), both send `[L]` to
  the same element. So the subset `𝐁 ⊂ _𝒜𝐟` does not depend on whether `v` or `v⁻¹` is matched with
  the shift, and the same holds for the sets of classes of self-dual indecomposable projectives in
  Layers 5–6. The forms are pinned: KLRAlgebras' form has `(θᵢ, θᵢ) = (1 − q²)⁻¹`, Lusztig's
  `(θᵢ, θᵢ)_L = (1 − v⁻²)⁻¹`, and they agree under `v = q⁻¹` (KLRAlgebras, Conventions).
- **Self-dual modules.** For a graded `R(ν)`-module `M`, finite-dimensional or projective,
  `M^#` is the graded dual twisted by `ω` (KLRAlgebras §4.3) for finite-dimensional modules, and
  `P^# = Hom_(R(ν))(P, R(ν))^ω` for finitely generated graded projectives, so that
  `R(ν)e(𝐢)^# ≅ R(ν)e(𝐢)` and `[P^#] = [P]‾` in `K₀(R) ≅ _𝒜𝐟`. "Self-dual" means `M ≅ M^#` with no
  shift.

## Layer 0: equivariant cohomology, Borel–Moore homology and convolution (GKLR0)

Throughout, `G` is a product `Π_(i ∈ I) GL_(nᵢ)` over `𝕜`, or a parabolic subgroup, Levi subgroup
or maximal torus of one, and a *`G`-variety* is a `G`-stable locally closed subvariety of `P × W`,
where `P` is a product of partial flag varieties of the `𝕜^(nᵢ)` (AlgebraicModuliForArithmeticGeometry
§1.3) and `W` a finite-dimensional linear representation of `G`. Every variety of Layers 1, 2, 4
and 8 is of this kind, and nothing else is needed.

### 0.1 Approximation spaces and the Borel model

For `N ≥ max nᵢ`, put `U_N = Πᵢ Inj(𝕜^(nᵢ), 𝕜^N)`, an open subvariety of a representation of
`G` with complement of codimension `N − max nᵢ + 1`, on which `G` acts freely with quotient the
product of Grassmannians `Πᵢ Gr(nᵢ, N)`. For a `G`-variety `X ⊂ P × W`, the *mixed space*
`X_N = X ×^G U_N` is the corresponding locally closed subscheme of the relative product of the
flag bundles of the tautological bundles with the vector bundle `U_N ×^G W` over `Πᵢ Gr(nᵢ, N)`;
for a subgroup `G′ ⊂ G` of the listed kinds, `U_N` is used with its restricted action and quotient
`U_N/G′`, a partial flag bundle over `Πᵢ Gr(nᵢ, N)` (for a maximal torus, the complete flag bundle
composed with the frame bundle of lines, `Πᵢ (ℙ^(N−1))^(nᵢ)` up to an affine bundle). Define

    H^j_G(X) = H^j(X_N),   H^G_j(X) = H^(BM)_(j + 2 dim(U_N/G))(X_N)    for N ≫ j,

with `H^(BM)_j(Y) = H^(−j)(Y, D_Y)` and `D_Y` the dualizing complex (EtaleCohomologyFoundations
§F.5). Prove that the transition maps along `U_N ⊂ U_(N+1)` (restriction to the open subset of
`X_(N+1)` where the injections stay injective after projecting `𝕜^(N+1)` onto its first `N`
coordinates, which is a vector bundle over `X_N`, followed by the inverse of the pullback along that
bundle) are isomorphisms in each fixed degree once `N` exceeds a bound
depending on the degree, so that the groups are well defined; that they are independent of the
choice of `(P, W)` presenting `X`; and that `H^*_G(X)` is a graded ring and `H^G_*(X)` a graded
`H^*_G(pt)`-module. For a complex `K` on `X` that is a direct sum of shifts of `G`-equivariant
perverse sheaves (§2.1), the same construction gives `H^j_G(X, K)` (Schiffmann §1.5 uses the same
mixed spaces, with `Γ = U_N`, but indexes the degrees in the reverse direction; see §2.5).
Gradings: `H^G_*` is graded homologically as displayed, so `H^G_j(pt) = H^(−j)_G(pt)` and the
fundamental class of an irreducible `X` of dimension `d` lies in `H^G_(2d)(X)`.
Varagnolo–Vasserot (1.4) grade cohomologically, `H^G_j(X)^(VV) = H^j_G(X, D_X)`, which is
`H^G_(−j)(X)` here.

*Needs:* AlgebraicModuliForArithmeticGeometry §1.3; EtaleCohomologyFoundations §§F.2.2, F.2.5, F.5,
F.6; EtaleDualityAndPerverseSheaves §4.4.

**Checks.** `G = GL₁`: `X_N = ℙ^(N−1)` for `X` a point, so `H^*_(GL₁)(pt) = ℚ̄_ℓ[c]` with `deg c = 2`
in the limit; truncating at a fixed `N` would make `c^N = 0`. `X = 𝔸¹` with weight-one action:
`X_N = O(−1)` over `ℙ^(N−1)`, and `H^(GL₁)_*(𝔸¹)` is free of rank one over `ℚ̄_ℓ[c]`, generated by the
fundamental class in degree `2`.

### 0.2 The equivariant cohomology of a point and Chern classes

Prove `S_G := H^*_G(pt) ≅ ⊗ᵢ ℚ̄_ℓ[c₁, …, c_(nᵢ)]` with `deg c_r = 2r`, the Chern classes of the
tautological bundles; for the maximal torus `T`, `P_T := H^*_T(pt) = ℚ̄_ℓ[χ₁, …, χ_m]` with the
`χ`'s the first Chern classes of the coordinate characters (degree `2`); and restriction
`S_G → P_T` is an isomorphism onto the invariants of the Weyl group `Πᵢ S_(nᵢ)` (Varagnolo–Vasserot
(2.2)). Define equivariant Chern classes of `G`-equivariant vector bundles on `X` as the Chern classes
of the induced bundles on `X_N` (EtaleDualityAndPerverseSheaves §1.2). For a `G`-variety `X`, prove
that forgetting from `G` to `T` gives `H^G_*(X) ≅ H^T_*(X)^W` (Varagnolo–Vasserot (2.3)), using that
`X ×^T U_N → X ×^G U_N` is a `G/T`-bundle and `H^*(G/T)` is the regular representation of `W` in
characteristic `0`.

*Needs:* §0.1; EtaleDualityAndPerverseSheaves §§1.2, 4.4.

**Checks.** `G = GL₂`, `T` diagonal: `P_T = ℚ̄_ℓ[χ₁, χ₂]`, `S_G = ℚ̄_ℓ[χ₁ + χ₂, χ₁χ₂]`, and
`P_T` is free of rank `2` over `S_G` with basis `1, χ₁`.

### 0.3 Pushforward, pullback, fundamental classes and Gysin maps

For a `G`-equivariant proper map `f : X → Y` define `f_* : H^G_*(X) → H^G_*(Y)`; for `f` smooth of
relative dimension `d`, `f^* : H^G_j(Y) → H^G_(j+2d)(X)`; for `X` of pure dimension `d` the cap
product `H^j_G(X) → H^G_(2d−j)(X)`, an isomorphism for `X` smooth, and the fundamental class `[X]`,
the image of `1`; the fundamental class of a `G`-stable closed subvariety in `H^G_*` of the ambient
space, defined from the union of its top-dimensional components (Varagnolo–Vasserot §1.2); and for
a regular embedding of smooth `G`-varieties the Gysin map. Prove functoriality, base change for
proper `f` against smooth `g`, the projection formula, and the self-intersection formula
`i^*i_*a = e(N) ∪ a` for the zero section of a `G`-equivariant vector bundle with normal bundle `N`.
All are the corresponding statements on the mixed spaces `X_N`, compatible with the transition maps.

*Needs:* §0.1; EtaleCohomologyFoundations §§F.2.1, F.5, F.6, F.7.

### 0.4 Pavings and equivariant formality

A *`G`-paving* of a `G`-variety `X` is a filtration by closed `G`-stable subvarieties
`∅ = X₋₁ ⊂ X₀ ⊂ ⋯ ⊂ X_r = X` such that each `X_k ∖ X_(k−1)` is a `G`-equivariant affine-space
bundle over a variety `G/B_k` or `G ×^(B_k) pt` with `B_k` a Borel subgroup containing `T`. Prove:
for `X` with a `G`-paving, `H^(BM)_*(X)` vanishes in odd degrees, the long exact sequences of the
filtration split, and `H^G_*(X)` is a free graded `S_G`-module of rank `|W|` times the number of
strata, `W` the Weyl group of `G` (`Πᵢ S_(nᵢ)` for `G = Πᵢ GL_(nᵢ)`): a stratum
`G ×^(B_k) F_k`, `F_k` an affine space, contributes `H^(B_k)_*(F_k) ≅ P_T` up to a shift of
degree, and `P_T` is free of rank `|W|` over `S_G = P_T^W` (§0.2); likewise `H^T_*(X)` is a free
`P_T`-module (Varagnolo–Vasserot Lemma 2.18(a) for the varieties of §1.4); and forgetting the
action gives an isomorphism
`(S_G/S_G^+) ⊗_(S_G) H^G_*(X) ≅ H^(BM)_*(X)` (Varagnolo–Vasserot §4.10, citing Chriss–Ginzburg
Ch. 6 and Goresky–Kottwitz–MacPherson §1 for the method). Over `𝔽̄_q`, prove moreover that the
geometric Frobenius acts on `H^(BM)_(2j)(X)` by `q^(−j)` for a paving defined over `𝔽_q`.

*Needs:* §§0.1–0.3; EtaleDualityAndPerverseSheaves §4.4.

**Checks.** `X = ℙ¹` with `GL₂` acting: `H^(GL₂)_*(ℙ¹) = H^(T)_*(pt)` up to the degree shift, free of
rank `2` over `S_(GL₂)`; the forgetful map sends it onto `H^(BM)_*(ℙ¹)`, of rank `2`. `X = 𝔾_m` with
the trivial action of `GL₁` admits no paving, and `H^(BM)_1(𝔾_m) ≠ 0`. Over `𝔽_q`,
`H^(BM)_2(𝔸¹) = ℚ̄_ℓ(1)`, on which the geometric Frobenius acts by `q⁻¹`
(EtaleDualityAndPerverseSheaves, Conventions) and the arithmetic one by `q`.

### 0.5 Localization to torus-fixed points

For a `T`-variety `X` with finite fixed-point set `X^T` and `i : X^T → X`, prove that
`i_* : H^T_*(X^T) → H^T_*(X)` becomes an isomorphism after inverting the nonzero characters
appearing in the tangent representations at the fixed points; for `X` smooth at `x ∈ X^T`, the
self-intersection `i_x^*i_(x*)1` is the Euler class `eu(T_xX)`, the product of the `T`-weights
of the tangent space, so `[X] = Σ_x i_(x*)1/eu(T_xX)` after localization (Varagnolo–Vasserot
§§2.10, 2.17, whose `eu(X, x)` is the Euler class of the cotangent space `T*_xX`, equal to
`(−1)^(dim X) eu(T_xX)`; the tangent-space convention is the one used here). Combined with §0.4,
`H^T_*(X)` is torsion-free over `P_T` and embeds into `⊕_(x ∈ X^T) Frac(P_T)` (Varagnolo–Vasserot Lemma 2.18).

*Needs:* §§0.1–0.4.

**Checks.** `X = ℙ(𝕜²)` with the diagonal torus: the fixed points are the coordinate lines
`L₁ = 𝕜e₁`, `L₂ = 𝕜e₂`, the tangent space at `L` is `Hom(L, 𝕜²/L)`, of weight `χ₂ − χ₁` at `L₁`
and `χ₁ − χ₂` at `L₂`, so `[ℙ¹] = ([L₁] − [L₂])/(χ₂ − χ₁)`; applying the pushforward to a point,
of degree `−2` in `P_T`-degrees, gives `(1 − 1)/(χ₂ − χ₁) = 0`, as it must, since `H^T_2(pt) = 0`.

### 0.6 Convolution algebras and Ext algebras

Let `M₁, M₂, M₃` be smooth `G`-varieties, `π_a : M_a → N` proper `G`-maps to a `G`-variety `N`, and
`Z_(ab) = M_a ×_N M_b`. Define the convolution product
`H^G_*(Z₁₂) × H^G_*(Z₂₃) → H^G_*(Z₁₃)`, `c ⋆ c′ = p₁₃*(p₁₂^*c ∩ p₂₃^*c′)`, with the refined
intersection relative to the smooth `M₁ × M₂ × M₃` (Chriss–Ginzburg §2.7, as cited by Webster,
*Weighted KLR algebras*, §4.2). Prove associativity, that `[Δ_(M_a)]` is the unit of
`H^G_*(Z_(aa))`, and that `H^G_*(M_a)` (with `Z_(a,pt) = M_a`) is a left module. With `d_a = dim M_a`
(each `M_a` of pure dimension), convolution maps `H^G_i(Z₁₂) × H^G_k(Z₂₃)` to `H^G_(i+k−2d₂)(Z₁₃)`.

*Equivariant Ext.* For `G`-equivariant complexes `A`, `B` on `N` that are direct sums of shifts of
`π_(a!)ℚ̄_ℓ` and of `G`-equivariant perverse sheaves, let `A_N`, `B_N` be the complexes they descend
to on the mixed space `N_N = N ×^G U_N` (pull back to `N × U_N` and descend along the principal
`G`-bundle `N × U_N → N_N`, §2.1; for `A = π_(a!)ℚ̄_ℓ`, `A_N = π_(a,N!)ℚ̄_ℓ` with
`π_(a,N) : M_(a,N) → N_N`), and define `Ext^j_G(A, B) = Hom(A_N, B_N[j])` for `N ≫ j`, with the
transition maps of §0.1 and Yoneda composition. This is the only equivariant Ext group used, and
no equivariant derived category is built.

*The comparison.* Prove that for every `j`

    Ext^j_G(π_(a!)ℚ̄_ℓ, π_(b!)ℚ̄_ℓ) ≅ H^G_(2d_b − j)(Z_(ab)),

with Tate twist `(−d_b)` on the right over a finite field, such that `1 ∈ Ext⁰_G(π_(a!)ℚ̄_ℓ, π_(a!)ℚ̄_ℓ)`
goes to `[Δ_(M_a)]` and Yoneda composition goes to convolution, in the order for which
`Ext^•_G(π_(a!)ℚ̄_ℓ, π_(a!)ℚ̄_ℓ)` and `H^G_*(Z_(aa))` act compatibly on the left of
`Ext^•_G(π_(a!)ℚ̄_ℓ, D_N) ≅ H^G_*(M_a)` (Varagnolo–Vasserot (1.7)–(1.9) and Lemma 1.8). For
`L_a = π_(a!)ℚ̄_ℓ[d_a]` it reads `Ext^j_G(L_a, L_b) ≅ H^G_(d_a + d_b − j)(Z_(ab))`. In the
non-equivariant case this is Chriss–Ginzburg Prop. 8.6.35 and Thm. 8.6.7, as cited by
Varagnolo–Vasserot Lemma 1.8(b) and Webster, *Weighted KLR algebras*, §4.2 and proof of Thm. 4.5;
both state that the proof extends to the equivariant case without writing it out, and it is
written out here. Route: on the mixed spaces, `π_(a,N)` is proper and `M_(a,N)` is smooth of
dimension `d_a + u_N`, `u_N = dim(U_N/G)`, and `Z_(ab,N) = M_(a,N) ×_(N_N) M_(b,N)`. Adjunction,
proper base change `π_(a,N)^! π_(b,N!) ≅ p_(a!) p_b^!` for the projections `p_a, p_b` of
`Z_(ab,N)` (EtaleCohomologyFoundations §§F.2.1, F.5), and `p_b^!ℚ̄_ℓ ≅ D_(Z_(ab,N))[−2(d_b + u_N)](−d_b − u_N)`
(smoothness of `M_(b,N)`, EtaleCohomologyFoundations §F.6) give
`Hom(π_(a,N!)ℚ̄_ℓ, π_(b,N!)ℚ̄_ℓ[j]) ≅ H^(BM)_(2d_b + 2u_N − j)(Z_(ab,N)) = H^G_(2d_b − j)(Z_(ab))`.
These isomorphisms are built from base change and duality, which commute with the open
restrictions and smooth pullbacks of the transition maps, so they pass to the limit. Compatibility
with composition is checked on each `Z_(ab,N)` exactly as in the non-equivariant proof, which uses
only these base-change isomorphisms, the Künneth formula and the projection formula
(EtaleCohomologyFoundations §§F.2.1, F.2.7, F.5).

*Needs:* §§0.1–0.3, 2.1; EtaleCohomologyFoundations §§F.2.1, F.2.7, F.5, F.6.

**Checks.** `M₁ = M₂ = N` smooth of dimension `d` and `π` the identity: `Z = N`, convolution is cup
product, and the comparison is Poincaré duality `H^j_G(N) ≅ H^G_(2d−j)(N)`. `G` trivial, `N = pt`,
`M = ℙ¹`: `π_!ℚ̄_ℓ = ℚ̄_ℓ ⊕ ℚ̄_ℓ[−2]`, so `Ext^j` has dimensions `1, 2, 1` for `j = −2, 0, 2`, and
`H_(2−j)(ℙ¹ × ℙ¹)` has dimensions `1, 2, 1` for the same `j` (`H₄`, `H₂`, `H₀`); with
`L = π_!ℚ̄_ℓ[1]` the degrees `d_a + d_b − j = 2 − j` are the same, and the degree `−2` class
`[ℙ¹ × ℙ¹]` is the nilHecke crossing of §4.3. A grading off by `2d_a` (for instance reading the
right side cohomologically, as Varagnolo–Vasserot do, who note that their isomorphism is not
homogeneous) fails this count.

### Dependencies

Layer 0 uses EtaleCohomologyFoundations §§F.1–F.8, EtaleDualityAndPerverseSheaves §§1.2, 4.4 and
AlgebraicModuliForArithmeticGeometry §1.3.

## Layer 1: representation spaces and quiver flag varieties (GKLR1)

Layer 1 is algebraic geometry over any algebraically closed `𝕜`.

### 1.1 Representation spaces

For an `I`-graded vector space `V` with dimension vector `ν`, define `E_V = ⊕_h Hom(V_(s(h)), V_(t(h)))`
with the action `(g·x)_h = g_(t(h)) x_h g_(s(h))⁻¹` of `G_V = Πᵢ GL(Vᵢ)`. Prove
`dim E_V − dim G_V = −⟨ν, ν⟩` (Schiffmann Lemma 1.2), that `G_V`-orbits are the isomorphism
classes of representations of dimension `ν`, and that the nilpotent representations form a closed
`G_V`-stable subvariety. An isomorphism `V ≅ V′` of graded spaces induces compatible isomorphisms
`E_V ≅ E_(V′)`, `G_V ≅ G_(V′)`.

*Needs:* Mathlib `Module.finrank`, Mathlib `LinearMap`.

**Checks.** `Γ` of type `A₂` (`1 → 2`), `ν = α₁ + α₂`: `E_V = 𝕜`, `G_V = 𝔾_m²`, two orbits, and
`dim E_V − dim G_V = −1 = −⟨ν, ν⟩`.

### 1.2 Flag types and the varieties `F̃_𝐲`

Let `Y_ν` be the set of pairs `𝐲 = (𝐢, 𝐚)` of a sequence `𝐢 = (i₁, …, i_k)` in `I` and positive
integers `𝐚` with `Σ a_l α_(i_l) = ν`; `I^ν ⊂ Y_ν` those with all `a_l = 1`, identified with
KLRAlgebras' `Seq(ν)`. A flag of type `𝐲` in `V` is `V = V_k ⊃ ⋯ ⊃ V₀ = 0` of graded subspaces
with `V_l/V_(l−1)` of dimension `a_l α_(i_l)` (Varagnolo–Vasserot §1.1). Define the smooth
projective `G_V`-homogeneous variety `F_𝐲`, the smooth variety `F̃_𝐲 ⊂ E_V × F_𝐲` of pairs
`(x, φ)` with `φ` `x`-stable, a vector bundle over `F_𝐲`, its dimension `d_𝐲`, the proper map
`π_𝐲 : F̃_𝐲 → E_V`, and for `𝐢 ∈ I^ν` the tautological line bundles `O_(F̃_𝐢)(l)` with fibre
`V_l/V_(l−1)`. The flag `φ` is `x`-stable if `x_h(V_l) ⊂ V_l` for all `h` and `l`, that is, every
`V_l` is a subrepresentation (Varagnolo–Vasserot §1.1). Prove the dimension formula
`d_𝐢 = ℓ_ν + Σ_h #{(l′, l) : l′ < l, i_l = s(h), i_(l′) = t(h)}` for `𝐢 ∈ I^ν`, with
`ℓ_ν = dim F_𝐢 = Σᵢ νᵢ(νᵢ − 1)/2` (Varagnolo–Vasserot §1.1) and the second term the rank of the
bundle of `x` stabilizing a fixed flag, and the isomorphism `F̃_𝐢 ≅ G_V ×^(B_𝐢) e_𝐢` with
`e_𝐢 ⊂ E_V` the subspace of representations stabilizing a fixed flag and `B_𝐢` its stabilizer, a
Borel subgroup of `G_V` (Varagnolo–Vasserot §2.11).

*Needs:* §1.1; AlgebraicModuliForArithmeticGeometry §1.3.

**Checks.** `A₂` (one arrow `1 → 2`), `ν = α₁ + α₂`: for `𝐢 = (1, 2)` the flag is
`0 ⊂ V₁ ⊂ V` with `V₁` the vertex-`1` space, and stability forces `x = 0`, so `F̃_(12)` is a point,
`d_(12) = 0` and `π_(12)` is the inclusion of `0`; for `𝐢 = (2, 1)` every `x` stabilizes the flag,
`d_(21) = 1` and `π_(21)` is an isomorphism onto `E_V = 𝔸¹`. Both agree with the formula for `d_𝐢`.

### 1.3 Pairs of flags and their stratification

For `𝐲, 𝐲′ ∈ Y_ν` put `Z_(𝐲𝐲′) = F̃_𝐲 ×_(E_V) F̃_(𝐲′)` (reduced) and `Z_V = ⊔_(𝐢,𝐢′ ∈ I^ν) Z_(𝐢𝐢′)`.
The `G_V`-orbits on `F_𝐢 × F_(𝐢′)` are indexed by relative position, a permutation `w ∈ S_m`
(`m = |ν|`) with `w(𝐢′) = 𝐢` in the convention of Varagnolo–Vasserot §2.3; let `Z^w` be the closure
of the preimage of the orbit `O^w` and `Z^(≤w)` the union over the Bruhat interval. Prove
(Varagnolo–Vasserot §§2.5–2.8, Lemma 2.6; Rouquier, *Quiver Hecke algebras*, §5.3.6): the
restriction of `Z_(𝐢𝐢′) → F_𝐢 × F_(𝐢′)` to each orbit is a vector bundle; `Z^(≤w)` is a closed
`G_V`-stable subvariety; the closure of `O^s` for a simple reflection `s` is smooth, equal to
`O^s ∪ O^e`, and isomorphic to `G_V ×^(B) (P/B)` for the corresponding minimal parabolic; and the
`T_V`-fixed points of `O^w` are the pairs of coordinate flags in relative position `w`.

The relative position of two complete flags in a vector space is the elementary linear-algebra
statement that `GL_n`-orbits on pairs of complete flags are indexed by `S_n` (the dimensions
`dim(V_a ∩ V′_b)`), with the orbit closures given by the rank conditions; it is proved here, not
imported.

*Needs:* §1.2.

### 1.4 Freeness and graded ranks

Prove that `Z_V` admits a `G_V`-paving in the sense of §0.4 refining the stratification of §1.3;
hence `H^(G_V)_*(Z_(𝐢𝐢′))` is a free graded `S_V`-module (`S_V = S_(G_V)`), the classes `[Z^w]`
over the `w` with `w(𝐢′) = 𝐢` form a basis over `H^*_(G_V)(F_𝐢)` in the sense of Webster,
*Weighted KLR algebras*, Lemma 4.9, and its graded rank is the one computed by Rouquier, *Quiver
Hecke algebras*, §5.3.6 (the sum over `w ∈ S_m` with `w(𝐢′) = 𝐢` of `q` to the power of the
dimension count there, times the Poincaré series of `G_V/T_V`). Prove that
`(S_V/S_V^+) ⊗_(S_V) H^(G_V)_*(Z_V) ≅ H^(BM)_*(Z_V)` (§0.4) and that `H^(T_V)_*(F̃_V)` and
`H^(T_V)_*(Z_V)` are free over `P_V = P_(T_V)` (Varagnolo–Vasserot Lemma 2.18(a)).

*Needs:* §§1.3, 0.4, 0.5.

**Checks.** One vertex, `ν = 2α`: `E_V = 0`, `Z_V = F × F` with `F = ℙ¹`, two strata, and
`H^(GL₂)_*(ℙ¹ × ℙ¹)` is free of rank `4` over `S_(GL₂)`, matching `NH₂` free of rank `4 = (2!)²`
over its centre (KLRAlgebras Layer 2).

### 1.5 Varieties of extensions

For `ν = ν′ + ν″` and `V = V′ ⊕ V″` define, as in Schiffmann §1.3 (diagrams (1.10) and (1.13))
but with the first factor on the subrepresentation, as the flags of §1.2 are numbered from the
bottom (Schiffmann's first factor is the quotient): the variety `E_(ν′,ν″)` of pairs `(x, W)` with
`W ⊂ V` an `x`-stable graded subspace of dimension `ν′`, its maps `q : E_(ν′,ν″) → E_V` (proper)
and `q′` to the Grassmannian (a vector bundle); the variety `E^(1)_(ν′,ν″)` with chosen
isomorphisms `W ≅ V′`, `V/W ≅ V″`, the principal `G_(V′) × G_(V″)`-bundle `r : E^(1) → E_(ν′,ν″)`
and the smooth map `p : E^(1) → E_(V′) × E_(V″)`, with `dim p = dim G_V − ⟨ν″, ν′⟩` (Schiffmann
Lemma 1.5); and for restriction, the closed subvariety `F_(ν′,ν″) ⊂ E_V` of representations
preserving a fixed `W₀` of dimension `ν′`, its inclusion `ι` and the vector bundle
`κ : F_(ν′,ν″) → E_(V′) × E_(V″)` of rank `Σ_h ν″_(s(h))ν′_(t(h)) = Σᵢ ν′ᵢν″ᵢ − ⟨ν″, ν′⟩`
(Schiffmann (1.14)).
Prove the iterated versions (Schiffmann (1.24)–(1.27)) identifying the two composites of three
steps with one diagram of chains `U ⊂ W ⊂ V`, and the compatibility `F̃_𝐲 ×` (extension diagram)
`= F̃_(𝐲𝐲′)` used in §2.3.

*Needs:* §§1.1–1.2.

### Dependencies

Layer 1 uses Layer 0 only in §1.4.

## Layer 2: Lusztig's sheaves and the categories `𝒬_V` (GKLR2)

Throughout this layer `𝕜 = 𝔽̄_p` with the `𝔽_p`-structures of all varieties of Layer 1 (they are
defined over `ℤ`), `ℓ ≠ p`, and the coefficients and weights of EtaleDualityAndPerverseSheaves
§§5.1–5.6. This is the setting of Lusztig 1991 and of Schiffmann's lectures; Layer 3.7 transfers
the results to `ℂ`.

### 2.1 Equivariant perverse sheaves and semisimple complexes

For a connected group `G` acting on `X`, call a perverse sheaf `L` on `X` *`G`-equivariant* if
`a^*L ≅ pr^*L` on `G × X` (a property, not a structure). Prove: equivariance is preserved by
subquotients and extensions in the perverse heart, intermediate extension of an equivariant local
system on a `G`-stable stratum is equivariant, and for a principal `H`-bundle `r : X → Y` of
`G`-varieties with `H` connected, `r^*[dim H]` is fully faithful on perverse sheaves and its essential
image consists of the `H`-equivariant ones (EtaleDualityAndPerverseSheaves §2.7, BBD 4.2.5–4.2.6).
Define the additive category `D(X)^ss_G` of finite direct sums of shifts of simple `G`-equivariant
perverse sheaves (with morphisms in `D(X)`), and for `r` as above the functor `r_#` on objects:
`r_#(r^*L[dim H]) = L` for each `G`-equivariant simple perverse `L` on `Y`, extended additively and
by shifts, well defined on isomorphism classes (Schiffmann §1.3, with `r_# = r^♭[−dim r]`).

*Needs:* EtaleDualityAndPerverseSheaves §§2.7, 2.10, 3.3.

### 2.2 Lusztig's sheaves, `𝒫_V` and `𝒬_V`

Define `L_𝐲 = π_(𝐲!)ℚ̄_ℓ[d_𝐲]` on `E_V` for `𝐲 ∈ Y_ν` (Varagnolo–Vasserot (1.5) writes `δL_𝐲` for
this normalization and `L_𝐲` for the unshifted one; Schiffmann (1.28) writes `L_(α₁,…,α_n)`). Prove:
`L_𝐲`, with its `𝔽_q`-structure, is pure of weight `0` (proper direct image, EtaleDualityAndPerverseSheaves §5.6
decomposition theorem); over `𝔽̄_p` it is a finite direct sum of shifts of simple `G_V`-equivariant
perverse sheaves; it is Verdier self-dual; and for `𝐲 = (𝐢, 𝐚)` with expansion `𝐢′ ∈ I^ν` (each
`i_l` repeated `a_l` times), with `S_𝐚 = Π_l S_(a_l)` and `N_𝐚 = Σ_l a_l(a_l − 1)/2`,

    L_(𝐢′) ≅ ⊕_(w ∈ S_𝐚) L_𝐲[N_𝐚 − 2ℓ(w)],   and over 𝔽_q   L_(𝐢′) ≅ ⊕_(w ∈ S_𝐚) L_𝐲[N_𝐚 − 2ℓ(w)]((N_𝐚 − 2ℓ(w))/2),

where over `𝔽_q` the sheaves are `L_𝐲 = π_(𝐲!)ℚ̄_ℓ[d_𝐲](d_𝐲/2)`, pure of weight `0`. Route: the
forgetful map `F̃_(𝐢′) → F̃_𝐲` is a bundle of products of complete flag varieties of the
`a_l`-dimensional subquotients (the refined flags are automatically `x`-stable, as `Γ` has no
loops), so `d_(𝐢′) = d_𝐲 + N_𝐚`, and its direct image is `⊕_w ℚ̄_ℓ[−2ℓ(w)](−ℓ(w))` by the Bruhat
cells (Varagnolo–Vasserot Remark 1.5, for the unshifted complexes, citing Lusztig,
*Introduction to quantum groups*, §8.1.6; Lusztig 1991 §2.4, as cited in the proof of
Varagnolo–Vasserot Prop. 1.4). Hence `[L_(𝐢′)] = [𝐚]! [L_𝐲]` in `K(𝒬_V)` with `v[L] = [L[1]]`,
`[m] = (v^m − v^(−m))/(v − v^(−1))`,
`[n]! = [1]⋯[n]` and `[𝐚]! = Π_l [a_l]!` (Varagnolo–Vasserot (4.7)); since `[n]!` is
bar-invariant this does not depend on the matching of `v` with the shift. Define `𝒫_V` as the set of isomorphism classes of simple perverse sheaves `L`
such that some shift `L[r]` is a summand of some `L_𝐢`, `𝐢 ∈ I^ν` (equivalently of some `L_𝐲`), and
`𝒬_V` as the full subcategory of finite direct sums of shifts of members of `𝒫_V`
(Varagnolo–Vasserot §4.6; Schiffmann §1.4). Every member of `𝒫_V` is `G_V`-equivariant and
supported on the nilpotent representations; `𝒫_V` is finite; an isomorphism `V ≅ V′` induces
bijections `𝒫_V ≅ 𝒫_(V′)`.

*Needs:* §§1.2, 2.1; EtaleDualityAndPerverseSheaves §§2.10, 5.3, 5.6; DeligneWeightsAndPurity §8.12.

**Checks.** One vertex: `E_V = 0` and `𝒫_V = {ℚ̄_ℓ}` for every `ν = nα`, and
`L_(α,…,α) = H^*(Fl_n)[ℓ_n]`, whose Poincaré polynomial `[n]!` (in `v`) recovers
`θ^n = [n]!θ^(n)`. For `n = 2`: `𝐲 = ((i), (2))` has `F̃_𝐲 = pt`, `d_𝐲 = 0`, `L_𝐲 = ℚ̄_ℓ`, while
`F̃_(ii) = ℙ¹`, `d_(ii) = 1`, `N_𝐚 = 1`, and `L_(ii) = H^*(ℙ¹)[1] = ℚ̄_ℓ[1] ⊕ ℚ̄_ℓ[−1]`, the two terms
`w = e`, `w = s` of the formula; over `𝔽_q` the twists `(1/2)` and `(−1/2)` make both summands
pure of weight `0`. Without the shift by `d_𝐲` (Varagnolo–Vasserot's unshifted `π_!ℚ̄_ℓ`) the
classes would be `1 + v⁻²` rather than `[2] = v + v⁻¹`, and not bar-invariant. `A₂`, `ν = α₁ + α₂`: `𝒫_V` has two elements, the skyscraper at `0` and the
constant sheaf `ℚ̄_ℓ[1]` on `E_V = 𝔸¹`; `IC` of the open orbit with a nontrivial local system does not
occur (the orbit is `𝔾_m`, whose equivariant fundamental group under `G_V = 𝔾_m²` is trivial).

### 2.3 Induction

For `ν = ν′ + ν″` define the induction `L′ ⋆ L″ = q_! r_# p^*(L′ ⊠ L″)[dim p]` on objects of
`D(E_(V′))^ss × D(E_(V″))^ss` with equivariant summands (§§1.5, 2.1; Schiffmann (1.11), whose
`m(P ⊠ Q)` is `Q ⋆ P` here, since §1.5 puts the first factor on the subrepresentation; likewise
Schiffmann's Lusztig sheaf `L_(α₁,…,α_n)` of (1.28), numbered from the top, is
`L_(α_n,…,α₁)` here). Prove:
`⋆` is associative up to isomorphism (Schiffmann Prop. 1.9, via §1.5); it commutes with Verdier
duality (Schiffmann Lemma 1.7); `L_𝐲 ⋆ L_(𝐲′) ≅ L_(𝐲𝐲′)` (Schiffmann (1.28) and the proof of Prop. 1.11); and `𝒬` is stable under
`⋆`. The shift is pinned by self-duality: `L_𝐲 ⋆ L_(𝐲′)` is `q_!` of a constant sheaf on the smooth
variety `F̃_(𝐲𝐲′)` up to a shift, and is self-dual because `⋆` commutes with `D` and `L_𝐲`, `L_(𝐲′)`
are self-dual, while a nonzero shift of a nonzero self-dual semisimple complex is not self-dual;
so the shift is `d_(𝐲𝐲′)`. Varagnolo–Vasserot's product `⊛`, Lusztig's induction shifted by
`m_(ν,ν′)` (Varagnolo–Vasserot §4.6), satisfies the same identity (their (4.6)) and so induces the
same product on `K(𝒬)`, which is spanned over `𝒜` by the `[L_𝐲]` by Lusztig's theorem. With Frobenius structures,
`⋆` preserves purity of weight `0` (Schiffmann proof of Prop. 3.23).

*Needs:* §§1.5, 2.1, 2.2; EtaleCohomologyFoundations §§F.2.1–F.2.2.

**Checks.** `A₂` (one arrow `1 → 2`): `L_(1) ⋆ L_(2)` lives on `E_(α₁,α₂)`, the pairs `(x, W)` with
`W` the vertex-`1` line `x`-stable, which forces `x = 0`; so it is the skyscraper `L_(12)` at `0`
(§§1.2, 2.2, Checks), as `L_𝐲 ⋆ L_(𝐲′) ≅ L_(𝐲𝐲′)` requires. With the first factor on the quotient
it would be the constant sheaf `L_(21) = ℚ̄_ℓ[1]` on `E_V = 𝔸¹`.

### 2.4 Restriction

Define `Δ_(ν′,ν″)(L) = κ_! ι^*L[−⟨ν″, ν′⟩]` with the diagram of §1.5 (Schiffmann (1.15) for
`Δ_(ν″,ν′)`, followed by exchanging the two factors). Prove coassociativity (Schiffmann
Prop. 1.9), the formula of Schiffmann Lemma 1.12 for the restriction of a Lusztig sheaf as a direct
sum of external products of Lusztig sheaves with explicit shifts, hence that `𝒬` is stable under
`Δ` (Schiffmann Prop. 1.11), and `Δ_(α,β)(1_γ) = 1_α ⊠ 1_β[−⟨α, β⟩]` for constant sheaves
(Schiffmann Lemma 1.8). For one arrow `1 → 2` this gives `Δ_(α₁,α₂)(1_γ) = 1_(α₁) ⊠ 1_(α₂)[1]` and
`Δ_(α₂,α₁)(1_γ) = 1_(α₂) ⊠ 1_(α₁)`.

*Needs:* §§1.5, 2.2, 2.3.

### 2.5 The geometric pairing

For `P, Q ∈ 𝒬_V` define `{P, Q} = Σ_j dim Ext^j_(G_V)(P, DQ) v^j` (§0.6). This is Schiffmann's
pairing (1.33), which is written with the equivariant cohomology of `P ⊗ Q` indexed in the
reverse direction to §0.1 (Schiffmann §1.5 puts `H^j_G` in degree `2 dim(Γ/G) − j` of the mixed
space); with the indexing of §0.1, `Σ_j dim H^j_(G_V)(E_V, P ⊗ Q) v^j` would scale by `v^(−n)`
under `P ↦ P[n]`. Prove symmetry, additivity and `{P[n], Q} = vⁿ{P, Q}` (Schiffmann (1.34)); for
simple `P, P′`, `{P, P′} ∈ 1 + vℕ[[v]]` if `P ≅ DP′` and `∈ vℕ[[v]]` otherwise, so
`{P, Q} ∈ ℕ((v))` (Schiffmann Prop. 1.14, citing Grojnowski–Lusztig); and adjunction
`{P ⋆ Q, R} = {P ⊠ Q, Δ(R)}` (Schiffmann Prop. 1.15). Schiffmann refers Prop. 1.14 to
Grojnowski–Lusztig; the proof route here is: `Ext^•_(G_V)(P, DP′)` vanishes in
negative degrees and has degree-zero part `Hom(P, DP′)` by perversity and equivariance (§2.1),
and the series has non-negative coefficients because it is a Poincaré series.

*Needs:* §§0.1, 2.1–2.4; EtaleCohomologyFoundations §F.5.

**Checks.** One vertex, `ν = α`: `{1_α, 1_α} = Σ_j dim H^j(BGL₁) v^j = 1/(1 − v²)`, Schiffmann (3.2),
which is Lusztig's `(θ, θ)_L = (1 − v⁻²)⁻¹` after `v ↦ v⁻¹` and KLRAlgebras' `(1 − q²)⁻¹` at `v = q⁻¹`:
the three conventions of the Conventions section are consistent on this example. `A₂`,
`ν = α₁ + α₂`, `P = ℚ̄_ℓ[1]` on `E_V = 𝔸¹` (simple and self-dual): `{P, P} = Σ_j dim H^j_(G_V)(𝔸¹) v^j
= (1 − v²)⁻² ∈ 1 + vℕ[[v]]`, while `Σ_j dim H^j_(G_V)(E_V, P ⊗ P) v^j = v⁻²(1 − v²)⁻²` with the
indexing of §0.1.

### 2.6 Change of orientation

For two orientations `Γ, Γ′` of the same graph, prove that the Fourier–Deligne transform along the
arrows that differ (FourierDeligneTransform §§3.2, 3.4–3.6, 4.2) gives an equivalence
`Θ : D(E_V)^ss_(G_V) → D(E′_V)^ss_(G_V)` commuting with `⋆` up to isomorphism (Schiffmann
Prop. 3.14), sending `L_𝐲` to `L′_𝐲` and restricting to a bijection `𝒫_V ≅ 𝒫′_V` and an equivalence
`𝒬_V ≅ 𝒬′_V` (Schiffmann Thm. 3.13, Cor. 3.16), commuting with Verdier duality up to the Tate twist
of Schiffmann Thm. 3.13.

*Needs:* §§2.2–2.3; FourierDeligneTransform §§3.2, 3.4, 3.5, 3.6, 4.2.

### 2.7 The source and sink stratifications

For a source `i` of `Γ` and `d ≥ 0`, let `E_V^(i;d)` be the locally closed set of `x` with
`dim Ker(⊕_(s(h) = i) x_h : Vᵢ → ⊕_h V_(t(h))) = d`, and `𝒫_(V,i;d)` the members of `𝒫_V` whose
support meets `E^(i;d)` densely, in the sense of Schiffmann (3.36). Prove (Schiffmann §3.5, proof
of Thm. 3.9 and Lemma 3.20, with the factors of §§2.3–2.4): `E^(i;d) ≅ E^(i;0)_(V − dαᵢ) ×^(P) G_V`
is smooth; for `P ∈ 𝒫_(V,i;d)` there is `R ∈ 𝒫_(V−dαᵢ,i;0)` with
`Δ_(dαᵢ, ν−dαᵢ)(P) ≅ 1_(dαᵢ) ⊠ R ⊕ Q′` and `1_(dαᵢ) ⋆ R ≅ P ⊕ T` with `Q′`, `T` in `𝒬` supported on
`E^(i;≥1)`, resp. `E^(i;≥d+1)`; `P ↦ R` is a bijection `𝒫_(V,i;d) ≅ 𝒫_(V−dαᵢ,i;0)`; and every
member of `𝒫_V`, `ν ≠ 0`, lies in `𝒫_(V,i;≥1)` for the reorientation (§2.6) making `i₁` a source,
`i₁` the first entry of a sequence `𝐢` with `L` a summand of `L_𝐢`, since `L_𝐢` is supported on the
representations with a subrepresentation `S_(i₁)` (Schiffmann, proof of Thm. 3.6, with a sink, his
flags being numbered from the top). State also the sink version (Schiffmann (3.37)–(3.38),
Lemma 3.19), with `codim(Σ_(t(h) = i) Im x_h ⊂ Vᵢ) = d`, `Δ_(ν−dαᵢ, dαᵢ)(P) ≅ R ⊠ 1_(dαᵢ) ⊕ Q′` and
`R ⋆ 1_(dαᵢ) ≅ P ⊕ T`.

*Needs:* §§2.2–2.4, 2.6.

### Dependencies

Layer 2 uses Layers 0–1 and EtaleDualityAndPerverseSheaves §§2.7, 2.10, 3.3, 5.3, 5.6.

## Layer 3: Lusztig's canonical basis (GKLR3)

`K(𝒬_V)` is the split Grothendieck group of `𝒬_V`, an `𝒜`-module by `v[L] = [L[1]]`, `v = q⁻¹`;
`K(𝒬) = ⊕_ν K(𝒬_V)` over one `V` for each `ν`, the transition isomorphisms of §2.2 making it
independent of the choices (Varagnolo–Vasserot §4.6). `b_P = [P]` for `P ∈ 𝒫`.

### 3.1 The twisted bialgebra `K(𝒬)`

Prove that `⋆` (with Lusztig's normalization of §2.3) and `Δ` make `K(𝒬)` an associative algebra
and coassociative coalgebra over `𝒜` (Schiffmann Prop. 3.1), that `[L] ↦ [DL]` with `v ↦ v⁻¹` is a
ring involution (Schiffmann Prop. 3.2), that `{−, −}` is a Hopf pairing (Schiffmann Prop. 3.4), and
the positivity of the structure constants of `⋆`, `Δ` and `{−,−}` in the basis `{b_P}`
(Schiffmann (3.3)–(3.5)): they lie in `ℕ[v, v⁻¹]`, `ℕ[v, v⁻¹]` and `ℕ((v))`, because products and
restrictions of members of `𝒫` are direct sums of shifts of members of `𝒫` and §2.5. Prove the
quantum Serre relations in `K(𝒬)` (Schiffmann (3.12)–(3.13)) from the rank-two computation of
Schiffmann §2.2.

*Needs:* §§2.3–2.5.

### 3.2 Lusztig's theorem and the canonical basis

Prove (Lusztig; Schiffmann Thm. 3.6, whose proof is in §3.5; Lusztig 1993, Thm. 13.2.11, as cited
by Varagnolo–Vasserot (4.5)): there is a unique isomorphism of `𝒜`-algebras
`λ : K(𝒬) ≅ _𝒜𝐟` with `λ[L_(𝐲)] = θ_𝐲 = θ_(i₁)^(a₁) ⋯ θ_(i_k)^(a_k)` for every `𝐲`; it
intertwines the bar involutions, and, as `λ` matches Lusztig's `v` with the shift while
Schiffmann's Thm. 3.6 matches the pairing with Lusztig's form for `v⁻¹`, it carries the pairing
and the restriction to Lusztig's form `(−,−)_L` and coproduct `r` conjugated by the bar
involutions: `{x, y}(v) = (λ(x̄), λ(ȳ))_L(v⁻¹)` and `(λ ⊗ λ)(Δx) = (¯ ⊗ ¯)(r(λ(x̄)))` for
`x, y ∈ K(𝒬)`; so `{b_P, b_(P′)}(v) = (λb_P, λb_(P′))_L(v⁻¹)` for `P, P′ ∈ 𝒫`. Route:
Schiffmann §3.5. Injectivity from the Hopf pairing and the
nondegeneracy of Lusztig's form on `𝐟` (QuantumEnvelopingAlgebras §1.0); surjectivity by induction
on `ν` using §2.7 and descending induction on `d`. Define the *canonical basis*
`𝐁 = {λ(b_P) : P ∈ 𝒫}`, an `𝒜`-basis of `_𝒜𝐟`, `𝐁_ν = 𝐁 ∩ _𝒜𝐟_ν`. Prove: every `P ∈ 𝒫` is
Verdier self-dual (Schiffmann Prop. 3.3), so every `b ∈ 𝐁` is bar-invariant; `𝐁` does not depend
on the orientation (Schiffmann Thm. 3.7, from §2.6); `θᵢ^(n) ∈ 𝐁`, and for pairwise distinct
`i₁, …, iₙ` every `θ_(i₁)^(a₁) ⋯ θ_(iₙ)^(aₙ)` lies in `𝐁` (Schiffmann Example 3.11). The resulting
`𝐁` is the same subset of `_𝒜𝐟` for either matching of `v` with the shift (Conventions).

*Needs:* §§2.6–2.7, 3.1; QuantumEnvelopingAlgebras §§1.0, 1.3a.

**Checks.** `A₂`, degree `α₁ + α₂`: `𝐁 = {θ₁θ₂, θ₂θ₁}` (KacMoodyPartII §5.3, Checks), the classes
of the two members of `𝒫_V` of §2.2, Checks. One vertex: `𝐁 = {θ^(n)}`. One vertex, `ν = α`:
`{1_α, 1_α} = (1 − v²)⁻¹` (§2.5) and `(θ, θ)_L(v⁻¹) = (1 − v²)⁻¹`, whereas `(θ, θ)_L = (1 − v⁻²)⁻¹`;
`A₂` (one arrow `1 → 2`): `Δ[L_(21)]` has the components `[L_(2) ⊠ L_(1)]` and `v[L_(1) ⊠ L_(2)]`
(§2.4), and `r(θ₂θ₁)` has `θ₂ ⊗ θ₁` and `v⁻¹θ₁ ⊗ θ₂`, so `Δ` matches `(¯ ⊗ ¯) ∘ r ∘ ¯`, not `r`.

### 3.3 Almost orthonormality, positivity and the characterization

Prove, for `b, b′ ∈ 𝐁` (Schiffmann (3.19)–(3.21), in Lusztig's normalization with `ν = v⁻¹` there):
`bb′ ∈ ⊕_(b″) ℕ[v, v⁻¹]b″`; `r(b) ∈ ⊕ ℕ[v, v⁻¹] b′ ⊗ b″`; `(b, b)_L ∈ 1 + v⁻¹ℕ[[v⁻¹]]` and
`(b, b′)_L ∈ v⁻¹ℕ[[v⁻¹]]` for `b ≠ b′`. In KLRAlgebras' normalization the last two read
`(b, b′) ∈ δ_(bb′) + qℕ[[q]]`. Prove Lusztig's characterization
`𝐁 ∪ −𝐁 = {x ∈ _𝒜𝐟 : x̄ = x, (x, x)_L ∈ 1 + v⁻¹ℤ[[v⁻¹]]}` (Schiffmann Thm. 3.8, citing Lusztig
1993 Thm. 14.2.3; the proof is the leading-coefficient argument of KacMoodyPartII §5.6).

*Needs:* §§3.1–3.2.

### 3.4 String compatibility

For `i ∈ I` and `n ≥ 0`, prove that `θᵢ^(n)𝐟 = ⊕_(b ∈ 𝐁_(i;≥n)) ℚ(v) b` and
`𝐟θᵢ^(n) = ⊕_(b ∈ 𝐁^(i;≥n)) ℚ(v)b` for subsets `𝐁_(i;≥n)`, `𝐁^(i;≥n)` of `𝐁`, the same statements
over `𝒜` for `_𝒜𝐟` (Schiffmann, proof of Thm. 3.9, with `i` a source: his left ideal
`U(n⁺)E_i^(k)` is the right ideal `θᵢ^(k)𝐟` for the product of §2.3); and that
for `b ∈ 𝐁_(i;d)` there is a unique `b₀ ∈ 𝐁_(i;0)` with `b − θᵢ^(d)b₀ ∈ θᵢ^(d+1)𝐟`, and
`b ↦ b₀` is a bijection `𝐁_(i;d) ≅ 𝐁_(i;0) ∩ 𝐟_(ν−dαᵢ)`. Route: make `i` a source by §2.6; then `1_(dαᵢ)
⋆ R ≅ P ⊕ T` of §2.7 gives `θᵢ^(d)b_R = b_P + b_T` with `T` supported on `E^(i;≥d+1)`. The image of
`θᵢ^(d) ⋆ −` is supported on `E^(i;≥d)` (a representation with a subrepresentation `S_i^(⊕d)`
at a source), so
`θᵢ^(d)𝐟` lies in the span of `𝐁_(i;≥d)`; conversely each `b_P`, `P ∈ 𝒫_(i;≥d)`, lies in
`θᵢ^(d)𝐟` by descending induction on the stratum, since `E^(i;d′) = ∅` for `d′ > νᵢ`. The side
(left or right ideal) on which `θᵢ^(n)` acts is fixed by the convention of §2.3 for `⋆`; the other
side follows by applying the anti-automorphism of `𝐟` fixing the `θᵢ`, under which `𝐁` is stable
(Lusztig's `σ`; its geometric form is the transpose duality `E_V ≅ E_V^*` of the opposite quiver
composed with §2.6).

*Needs:* §§2.6–2.7, 3.2.

### 3.5 Integrable modules

For dominant `Λ` (the KacMoodyPartII §1.2 module `V(Λ)` at `v = q⁻¹`, as in KLRAlgebras §6.1),
prove that the nonzero elements `b·v_Λ`, `b ∈ 𝐁`, form an `𝒜`-basis `𝐁(Λ)` of `V_𝒜(Λ)` and the
others span the kernel `Σᵢ _𝒜𝐟 θᵢ^(⟨hᵢ,Λ⟩+1)` (Schiffmann Thm. 3.9, with its proof via §3.4). In
KLRAlgebras' convention, where `_𝒜𝐟 → V_𝒜(Λ)` is `x ↦ σ(x)v_Λ` (KLRAlgebras §6.2), the same holds for
`σ(b)v_Λ`, since `σ(𝐁) = 𝐁` (§3.4).

*Needs:* §3.4; KacMoodyPartII §§1.2, 5.2; KLRAlgebras §6.1.

### 3.6 Comparison with Kashiwara's global basis

Prove (Grojnowski–Lusztig 1993, as stated by Schiffmann Thms. 4.3 and 4.7 and the paragraph after
them): `𝐁 = {G(b) : b ∈ B(∞)}` as subsets of `𝐟`, with KacMoodyPartII's `G` of §5.3 transported by
`v = q⁻¹`; and `𝐁(Λ) = {G_Λ(b) : b ∈ B(Λ)}`. Consequences, in every symmetric type: `{G(b)}` is an
`𝒜`-basis of `_𝒜𝐟`, `{G_Λ(b)}` an `𝒜`-basis of `V_𝒜(Λ)`, and Lusztig's characterization of §3.3
holds for `{G(b)}`. KacMoodyPartII §§5.5–5.6 prove these three for every symmetrizable datum
without geometry; the route below gives a geometric proof in symmetric type.

Route, by induction on the height of `ν`, the case `ν = 0` being `1 = G(1)`. Let `b ∈ 𝐁_ν`,
`ν ≠ 0`. By §2.7 and §3.4 there are `i` and `d ≥ 1` with `b ∈ 𝐁_(i;d)`, `b − θᵢ^(d)b₀ ∈ θᵢ^(d+1)𝐟`
and `b₀ ∈ 𝐁_(i;0)`; by induction `b₀ = G(b̃₀)`, and `b₀ ∉ θᵢ𝐟 = ⊕_(εᵢ(b′) ≥ 1) ℚ(v)G(b′)`
(KacMoodyPartII §5.5 with `*`) gives `εᵢ(b̃₀) = 0`. By the string property of KacMoodyPartII §5.5,
`θᵢ^(d)G(b̃₀) ≡ G(f̃ᵢ^d b̃₀)` modulo `θᵢ^(d+1)𝐟`. Hence
`b − G(b̃) = Σ_(εᵢ(b′) ≥ d+1) c_(b′)G(b′)` with `b̃ = f̃ᵢ^d b̃₀`, and the `c_(b′)` lie in
`ℚ[v, v⁻¹]` (both sides lie in `𝐟_(𝒜_ℚ)`, of which the `G(b′)` are a basis by KacMoodyPartII §5.5)
and are bar-invariant. Write `(−,−)` for KacMoodyPartII's form, for which
`(G(b′), G(b″)) ∈ δ + vA₀` (KacMoodyPartII §§3.3, 5.6) and `(b, b) ∈ 1 + vℤ[[v]]` (§3.3 with the
dictionary of KacMoodyPartII §5.4). If some `c_(b′)` has a pole of order `m ≥ 1` at `v = 0`, the
coefficient of `v^(−2m)` in `(b, b)` is a positive sum of squares of rationals, a contradiction;
so the `c_(b′)` are constants, and comparing constant terms gives `Σ c_(b′)² = 0`. So `b = G(b̃)`,
with the sign. Distinct `b` give distinct `b̃` because both families are bases. The statement for
`V(Λ)` follows from §3.5 and KacMoodyPartII §5.5 (`κ(G(b))u_Λ = G_Λ(π_Λ b)` or `0`).

*Needs:* §§2.7, 3.3–3.5; KacMoodyPartII §§3.3, 5.3, 5.4, 5.5, 5.6.

**Checks.** `A₂`: both sides of degree `α₁ + α₂` are `{θ₁θ₂, θ₂θ₁}`. A negative control for the
integrality step: KacMoodyPartII §5.6, Checks, gives the bar-invariant almost orthonormal
`(3θ₁θ₂ + 4θ₂θ₁)/5`, which is not in `_𝒜𝐟`; the route uses that each `b ∈ 𝐁` lies in `_𝒜𝐟`.

### 3.7 Transfer to `ℂ`

Prove that Layers 2–3 hold verbatim over `𝕜 = ℂ` with `ℚ̄_ℓ` coefficients, with the same
`𝐁 ⊂ _𝒜𝐟`: for each `ν`, the finitely many varieties `F̃_𝐲` and maps `π_𝐲` and the diagrams of §1.5
are defined over `ℤ`; choose a finitely generated `A ⊂ ℂ` and a stratification of `E_V` adapted to
all `L_𝐲` (the `G_V`-orbit stratification refined as needed) and apply the restricted specialization
equivalences of EtaleDualityAndPerverseSheaves §5.9, which are compatible with `π_!`, `⊗`, `RHom`,
the perverse `t`-structure, Verdier duality and the finitely many operations of §§2.3–2.4. They send
`L_𝐲` over `ℂ` to `L_𝐲` over `𝔽̄_p`, so they match `𝒫_V`, `⋆`, `Δ` and `{−,−}` and the map `λ`
(Schiffmann Remark 3.27 states this transfer). The decomposition theorem over `ℂ` used for `L_𝐲`
is EtaleDualityAndPerverseSheaves §5.10. With `ℂ ≅ ℚ̄_ℓ` and EtaleDualityAndPerverseSheaves §3.5,
the same holds with complex coefficients in the analytic topology, the setting of
Varagnolo–Vasserot.

*Needs:* §§3.1–3.2; EtaleDualityAndPerverseSheaves §§3.5, 5.9, 5.10.

### Dependencies

Layer 3 uses Layer 2, KacMoodyPartII §§1.2, 3.3, 5.2–5.6, QuantumEnvelopingAlgebras §§1.0, 1.3a
and KLRAlgebras §6.1 as listed per section.

## Layer 4: the geometric realization of KLR algebras (GKLR4)

Throughout, `𝕜 = ℂ`, coefficients `ℚ̄_ℓ` (Rouquier, *Quiver Hecke algebras*, §5.3.1) or, through
§3.7, complex coefficients (Varagnolo–Vasserot §1.2), and `R(ν)` is KLRAlgebras' algebra over
`ℚ̄_ℓ` with the geometric parameters. `δL_𝐢 = L_𝐢` of §2.2 and `δL_V = ⊕_(𝐢 ∈ I^ν) δL_𝐢`.

### 4.1 The Ext algebra and its Morita class

Define the graded algebra `δZ_V = Ext^•_(G_V)(δL_V, δL_V)` (§0.6; Varagnolo–Vasserot §1.9) with its
idempotents `1_𝐢`, the projections onto `δL_𝐢`, and `δZ′_V` the same for `⊕_(𝐲 ∈ Y_ν) δL_𝐲`.
Prove that `δZ_V` and `δZ′_V` are graded Morita equivalent (Varagnolo–Vasserot Prop. 1.4, from
§2.2), and by §0.6 that `δZ_V ≅ H^(G_V)_*(Z_V)` with convolution, the grading of
Varagnolo–Vasserot (1.11) (`δZ_(𝐢𝐢′) = Z_(𝐢𝐢′)[d_𝐢 − d_(𝐢′)]`), compatible with the action on
`δF_V = Ext^•_(G_V)(δL_V, D) ≅ ⊕_𝐢 H^*_(G_V)(F̃_𝐢)` up to shifts (Varagnolo–Vasserot (1.7)–(1.11),
Lemma 1.8).

*Needs:* §§0.6, 1.4, 2.2, 3.7.

### 4.2 The polynomial representation

Prove `H^*_(G_V)(F̃_𝐢) = ℚ̄_ℓ[x_𝐢(1), …, x_𝐢(m)]`, `x_𝐢(l) = c₁(O(l))` (Varagnolo–Vasserot §2.14),
so that `δF_V = ⊕_𝐢 ℚ̄_ℓ[x_𝐢]`; that `δF_V` is a faithful `δZ_V`-module (Varagnolo–Vasserot
Lemma 1.8(a), Remark 2.21, by §0.5 and §1.4); and compute the action of the classes
`1_𝐢 = [Z^e_(𝐢𝐢)]`, `κ_𝐢(k)` (multiplication by `x_𝐢(k)`) and `σ_𝐢(l) = [Z^(s_l)_(s_l𝐢, 𝐢)]` on
`δF_V` by localization to `T_V`-fixed points: `σ_𝐢(l)` acts by the Demazure operator
`(x(l+1) − x(l))⁻¹(s_l − 1)` when `s_l𝐢 = 𝐢` and by
`(x_(s_l𝐢)(l+1) − x_(s_l𝐢)(l))^(h_𝐢(l)) s_l` otherwise, where `h_𝐢(l)` is the number of arrows
`i_l → i_(l+1)` when `s_l𝐢 ≠ 𝐢` and `h_𝐢(l) = −1` when `s_l𝐢 = 𝐢` (Varagnolo–Vasserot (2.15),
Prop. 2.23, (3.2)).

*Needs:* §§0.2, 0.5, 1.4, 4.1.

### 4.3 The isomorphism `R(ν) ≅ δZ_V`

Prove (Varagnolo–Vasserot Thm. 3.6; Rouquier, *Quiver Hecke algebras*, Thm. 5.7): there is a
unique isomorphism of graded `S_V`-algebras `Ψ_V : R(ν) → δZ_V` with `e(𝐢) ↦ 1_𝐢`,
`y_r e(𝐢) ↦ κ_𝐢(r)` and `ψ_r e(𝐢) ↦ (−1)^(h_𝐢(r)) σ_𝐢(r)`, with `h_𝐢` of §4.2
(Varagnolo–Vasserot §3.3(c)). Through `Ψ_V`, `R(ν)` acts on `δF_V = ⊕_𝐢 ℚ̄_ℓ[x_𝐢]`, identified
with `⊕_𝐢 ℚ̄_ℓ[y]e(𝐢)` by `x_𝐢(r) ↔ y_r e(𝐢)`, by §4.2: `y_r` by multiplication, `ψ_r e(𝐢)` by
`−∂_r` when `i_r = i_(r+1)` and by `s_r` followed by multiplication by
`(y_r − y_(r+1))^(h_(i_r i_(r+1)))` otherwise. This is the polynomial representation of
KLRAlgebras Layer 2 when the arrows between any two vertices all point one way and their source
is put first; when two vertices are joined by arrows in both directions it is none of those
representations (Checks). Route (Varagnolo–Vasserot §§3.4–3.8): `Ψ_V` is well defined and
injective because `δF_V` is a faithful `δZ_V`-module (§4.2) and `R(ν)` acts faithfully by these
operators. Indeed, fix an order of the vertices and let `g_𝐢 = Π (y_b − y_a)^(h_(i_a i_b))` over
the positions `a < b` with `i_a` after `i_b` in that order; multiplying the summand of `e(𝐢)` by
`g_𝐢` carries these operators to those of the polynomial representation of KLRAlgebras Layer 2
with the earlier vertex first, which is faithful, and this multiplication is injective with image
containing `D` times the whole module, for the central `D = Π_(a≠b)(y_a − y_b)^N`, `N` large. So
the operators satisfy the defining relations and act faithfully. Surjectivity by comparing the
filtrations
`R^(≤x)` (KLRAlgebras' basis) and `Z^(≤x)` (§1.3) and the freeness of §1.4, the leading terms
`[Z^w]` being reached by products of the `σ_𝐢(l)` along reduced words (Varagnolo–Vasserot
Lemmas 2.9, 2.27, 3.7, 3.8). Rouquier's route instead identifies the `Hom`-spaces of the monoidal
category generated by the `L_i` by the graded rank count of §1.4. Restricting the action to
`S_V ⊂ ℚ̄_ℓ[x]` identifies `S_V` with the centre of `R(ν)` (KLRAlgebras Layer 2).

*Needs:* §§1.3–1.4, 4.1–4.2; KLRAlgebras §§1.1, 1.3, Layer 2.

**Checks.** One vertex, `ν = 2α`: `E_V` is a point, `δL_V = H^*(ℙ¹)[1]`, and
`δZ_V = H^(GL₂)_*(ℙ¹ × ℙ¹) ≅ End_(S_(GL₂))(P_T)`, which is `NH₂` (KLRAlgebras §0.3); the crossing `σ` has degree `−2`.
`A₂`, `ν = α₁ + α₂`: `δZ_V` is `End` of `ℚ̄_ℓ_0 ⊕ ℚ̄_ℓ[1]` on `𝔸¹` equivariantly, with
`Ext^•(δL_(12), δL_(21))` and `Ext^•(δL_(21), δL_(12))` each free of rank one over `S_V` generated in
degree `1`, matching `ψ₁e(12)`, `ψ₁e(21)` of degree `−(α₁, α₂) = 1`, and their composite `Q₁₂(y₁, y₂)`
of degree `2`. In the same example `h_(12)(1) = 1` and `h_(21)(1) = 0`, so `ψ₁e(12)` acts by
`(y₁ − y₂)s₁` and `ψ₁e(21)` by `s₁`, and `ψ₁²e(12)` by `y₂ − y₁ = Q₁₂(y₁, y₂)`, as the relation
requires; counting the arrows `i_(l+1) → i_l` instead would give `y₁ − y₂`. These are the
operators of KLRAlgebras Layer 2 with `1` first (`Q₁₂(y₂, y₁) = y₁ − y₂`). With one arrow in
each direction between `1` and `2`, `ψ₁e(21)` acts by `(y₁ − y₂)s₁` and `ψ₁e(12)` by
`(y₁ − y₂)s₁`, while KLRAlgebras Layer 2 lets `ψ₁e(21)` act by `s₁` with `1` first and `ψ₁e(12)`
by `s₁` with `2` first.

### 4.4 Duality

Prove that under `Ψ_V`, Verdier duality on `D(E_V)^ss` corresponds to the anti-involution `ω`
(Webster, *Weighted KLR algebras*, Thm. 4.5, last sentence, for the weighted case; Rouquier,
*Quiver Hecke algebras*, §5.4.2 with the duality `Δ` of B(Γ)): for `L ∈ 𝒬_V`,
`Ext^•_(G_V)(δL_V, DL) ≅ Ext^•_(G_V)(δL_V, L)^#` as graded `R(ν)`-modules, with `#` of Conventions.

*Needs:* §4.3; EtaleCohomologyFoundations §F.5.

### 4.5 The non-equivariant quotient and mixedness

Let `R⁰(ν) = (S_V/S_V^+) ⊗_(S_V) R(ν)` and `R¹(ν) = Ext^•(δL_V, δL_V)` (non-equivariant). Prove
(Varagnolo–Vasserot Lemma 4.8, §4.10): forgetting the action induces `R⁰(ν) ≅ R¹(ν)`, by §1.4. Write
`δL_V ≅ ⊕_(L ∈ 𝒫_V, r ∈ ℤ) M_(L,r) ⊗ L[r]` with finite-dimensional multiplicity spaces; prove
`R¹(ν) ≅ ⊕_(L, L′) Hom(M_(L′), M_L) ⊗ Ext^•(L′, L)` with `M_L = ⊕_r M_(L,r)`, a finite-dimensional
algebra that is non-negatively graded after the regrading by `r`, with degree-zero part
`⊕_L End(M_L)` semisimple (Varagnolo–Vasserot §4.7, after Lemma 4.8). Deduce *mixedness*: there is a
complete family `(e_a, m_a)` of orthogonal primitive idempotents `e_a` of `R(ν)₀` with `Σ e_a = 1`
and integers `m_a`, such that `e_a R(ν)_d e_c = 0` for `d < m_c − m_a`, and every nonzero element
of `e_a R(ν)_(m_c−m_a) e_c` has a right inverse in `e_c R(ν)_(m_a−m_c) e_a` (so the `e_a` are
primitive, and `End(⊕_a R(ν)e_a⟨−m_a⟩)` is non-negatively graded with semisimple degree-zero
part) (equivalently, `R(ν)` is graded Morita equivalent to a
non-negatively graded algebra with semisimple degree-zero part; `IsMixedGrading` in `Suggested.lean`;
Webster, *Weighted KLR algebras*, Cor. 4.7, for the weighted case, and *Canonical bases*,
Def. 1.11 and the remark after it).

*Needs:* §§1.4, 2.2, 4.3; EtaleDualityAndPerverseSheaves §§2.10, 5.10.

**Checks.** One vertex, `ν = 2α`: `R⁰ = NH₂/(sym⁺) ≅ End(H^*(ℙ¹)[1]) ≅ Mat₂(ℚ̄_ℓ)`, of
dimension `4` (`NH₂` is free of rank `4` over its centre, §1.4, Checks), in degrees `−2, 0, 0, 2`;
after the regrading by `r` it is `End(M_L)` with `M_L` two-dimensional, concentrated in degree `0`
and semisimple. `Mat₂(H^*(ℙ¹))` would have dimension `8`. `NH₂` itself has elements of degree
`−2`, so the regrading is needed. The sign of the shift:
`R(2α)` has the orthogonal degree-zero idempotents `e₁ = 1 + y₁ψ₁`, `e₂ = −y₁ψ₁`, with
`R(2α)e₁ ≅ P⟨1⟩` and `R(2α)e₂ ≅ P⟨−1⟩` for `P` of §5.2, Checks; `e₁R(2α)_d e₂` vanishes below
`d = −2` and `e₂R(2α)_d e₁` below `d = 2`, so the conditions hold with `m = (1, −1)`, and
`R(2α)e₁⟨−1⟩ ⊕ R(2α)e₂⟨1⟩ = P ⊕ P` has the non-negatively graded endomorphism algebra
`Mat₂(End(P))`, while `R(2α)e₁⟨1⟩ ⊕ R(2α)e₂⟨−1⟩ = P⟨2⟩ ⊕ P⟨−2⟩` has an endomorphism of degree
`−4`.

### Dependencies

Layer 4 uses Layers 0–3 and KLRAlgebras §§1.1, 1.3, Layer 2.

## Layer 5: indecomposable projectives and the canonical basis (GKLR5)

### 5.1 The functor `Y`

Over `ℚ̄_ℓ` and `𝕜 = ℂ`, define `Y_V : 𝒬_V → R(ν)`-proj, `L ↦ Ext^•_(G_V)(δL_V, L)` with the
`R(ν)`-action through `Ψ_V` (Varagnolo–Vasserot §4.7). Prove: `Y_(L ⊕ L′) = Y_L ⊕ Y_(L′)`,
`Y_(L[1]) = Y_L⟨−1⟩` (Conventions), `Y_(δL_𝐢) ≅ R(ν)e(𝐢)` (Varagnolo–Vasserot (4.8)), and
`Y_(δL_𝐲) ≅ R(ν)e(𝐲)` for the divided-power idempotent of KLRAlgebras Layer 3 shifted as there
(Varagnolo–Vasserot Remark 4.9(a)); `Y_V` is fully faithful on graded morphisms
(`Ext^•_(G_V)(L, L′) ≅ Hom^•_(R(ν))(Y_L, Y_(L′))`) and essentially surjective onto graded projectives
(Rouquier, *Quiver Hecke algebras*, Thm. 5.7 and §5.4.7; Varagnolo–Vasserot Remark 4.9(c)); `Y_(L ⋆
L′) ≅ Y_L ∘ Y_(L′)` (Varagnolo–Vasserot Remark 4.9(b)); and `Y_(DL) ≅ Y_L^#` (§4.4). For
`L ∈ 𝒫_V`, `Y_L` has simple head `M_L` (§4.5), so it is indecomposable (Varagnolo–Vasserot §4.7).

*Needs:* §§2.3, 4.3–4.5; KLRAlgebras Layer 3.

### 5.2 The Varagnolo–Vasserot theorem over `ℚ̄_ℓ`

Prove (Varagnolo–Vasserot Thm. 4.5; Rouquier, *Quiver Hecke algebras*, Cor. 5.8): `[Y_L] =
γ(λ[L])` for `L ∈ 𝒬_V`, with `γ` of KLRAlgebras §5.1; hence `γ(b)`, `b ∈ 𝐁_ν`, is the class of an
indecomposable graded projective `P_b = Y_L`, `b = λ[L]`, with `P_b ≅ P_b^#`; every indecomposable
graded projective `R(ν)`-module is `P_b⟨m⟩` for a unique `(b, m)`; and the self-dual indecomposable
graded projectives are exactly the `P_b`. Route: `μ = [Y] ∘ λ⁻¹` is `𝒜`-linear and agrees with the
algebra map `γ` on the `θ_𝐢`, which span `𝐟` over `ℚ(q)`, and `_𝒜𝐟`, `K₀(R)` are torsion-free
(KLRAlgebras §5.2), so `μ = γ`; indecomposability is §5.1; exhaustion because `γ` is surjective
(KLRAlgebras §5.2) and the `[P]` of indecomposables are a basis; self-duality from `DL ≅ L` (§3.2)
and §4.4. The pairing `([P], [P′]) = gdim(P^ω ⊗ P′)` gives `(γb, γb′) ∈ δ_(bb′) + qℕ[[q]]`, the
form of §3.3 (KLRAlgebras §5.1).

*Needs:* §§3.2, 5.1; KLRAlgebras §§5.1, 5.2.

**Checks.** `A₂`, `ν = α₁ + α₂`: `R(ν)e(12)` and `R(ν)e(21)` are indecomposable, self-dual, with
classes `γ(θ₁θ₂)`, `γ(θ₂θ₁)`, the two elements of `𝐁_ν`. One vertex, `ν = 2α`:
`R(2α)e(1,1) ≅ P⟨1⟩ ⊕ P⟨−1⟩` with `P = P(α^(2))` self-dual of class `θ^(2)`, and `θ² = [2]θ^(2)`.

### 5.3 Every field of characteristic `0`

Prove the statement of §5.2, and the mixedness of §4.5, for `R(ν)` over every field `k` of
characteristic `0`, with the geometric parameters (for `R_n = ⊕_(|ν| = n) R(ν)` on a finite vertex
set, `isMixedGrading_quiverHeckeGrading` in `Suggested.lean`, on Tau Ceti's
`TauCeti.KLR.QuiverHeckeAlgebra` with the grading `quiverHeckeGrading` by the degrees
`generatorDegree` of KLRAlgebras §1.2). Route, written out here and not in the sources: over a
field, KLRAlgebras
§4.3 makes every graded simple module absolutely irreducible, so projective covers of simples
are absolutely indecomposable and base change along a field extension `k ⊂ k′` gives a bijection
on isomorphism classes of indecomposable graded projectives, compatible with `#`, with `γ` and with
`K₀(R_k) ≅ K₀(R_(k′))` (both are `_𝒜𝐟` by KLRAlgebras §5.2). The parameters are defined over `ℚ`;
apply this to `ℚ ⊂ ℚ̄_ℓ` and to `ℚ ⊂ k`. For the parameters of another orientation, compose with the
isomorphism of KLRAlgebras §1.3 (Conventions). Mixedness: graded `Hom` spaces between finitely
generated graded projectives commute with these field extensions, so the graded dimension of
`Hom(P_b, P_(b′))` is the same over `k` as over `ℚ̄_ℓ`, where it is that of `Ext^•_(G_V)(L, L′)`
(§5.1, `P_b = Y_L`, `P_(b′) = Y_(L′)`): zero in negative degrees and `δ_(bb′)` in degree `0`. So
`End(⊕_b P_b)` is non-negatively graded with degree-zero part `k^(𝐁_ν)`. Varagnolo–Vasserot state
the theorem for any field of characteristic `0` with coefficients in that field
(Varagnolo–Vasserot §0, before §1).

*Needs:* §5.2; KLRAlgebras §§1.3, 4.3, 5.2.

### 5.4 The global-basis form

Combine §§3.6, 5.3: for a quiver without loops with finite vertex set `J`, a field `k` of
characteristic `0` and the geometric parameters, `γ : _𝒜𝐟 → K₀(R)` sends each element `G(b)` of the
global basis of KacMoodyPartII §5.3 to the class of an indecomposable graded projective module
`P_b ≅ P_b^#`, and every indecomposable graded projective `R(ν)`-module is `P_b⟨m⟩` for a unique `b`
and `m`. By the Conventions on infinite vertex sets the same holds degree by degree for a quiver
with infinitely many vertices and finitely many arrows between any two.

*Needs:* §§3.6, 5.3.

### 5.5 Simple modules, the dual canonical basis and positivity

Over a field of characteristic `0` with the geometric parameters, prove:

- The heads `L_b` of the `P_b` are the self-dual graded simple modules (KLRAlgebras §4.3), and under
  `G₀(R) ≅ _𝒜𝐟*` (KLRAlgebras §5.2) the classes `[L_b]` form the basis dual to `𝐁` for the pairing
  `([P], [M]) = gdim(P^ω ⊗_R M)`.
- The structure constants of `𝐁` for the product and for `r` lie in `ℕ[q, q⁻¹]` (from
  `P_b ∘ P_(b′)` and `Res P_b` being graded projective, KLRAlgebras Layer 3), and the graded
  multiplicities `[M : L_b⟨m⟩]` of a finite-dimensional module are the coefficients of `[M]` in
  the dual basis, so the characters of the `L_b` have coefficients in `ℕ[q, q⁻¹]`.
- The orthodox basis (classes of self-dual indecomposable projectives) is canonical for the
  pre-canonical structure (bar involution, standard basis of monomials `θ_𝐢`, KLRAlgebras form) if
  and only if `R` is mixed (Webster, *Canonical bases*, Lemma 1.13, Def. 1.12); here it is both
  (§§4.5, 5.2), and Webster, *Canonical bases*, Cor. 1.14, gives the resulting positivity.

*Needs:* §§4.5, 5.2–5.3; KLRAlgebras §§4.3, 5.2, Layer 3.

### Dependencies

Layer 5 uses Layers 3–4 and KLRAlgebras Layers 3–5 and §1.3.

## Layer 6: cyclotomic quotients (GKLR6)

Fix a quiver without loops, a field `k` of characteristic `0`, the geometric parameters and a
dominant `Λ : I → ℕ`, with `R^Λ(ν)` and `V_𝒜(Λ) ≅ K₀(R^Λ)` of KLRAlgebras §6.2.

### 6.1 Projective covers over the cyclotomic quotient

Let `K_ν = ker(R(ν) → R^Λ(ν))` and `P` an indecomposable graded projective `R(ν)`-module with
simple head `L`. Prove: `R^Λ(ν) ⊗_(R(ν)) P = P/K_νP`; if `K_νL = 0` it is the projective cover of `L`
over `R^Λ(ν)`; if `K_νL = L` it is `0`; every graded simple `R^Λ(ν)`-module is a simple `R(ν)`-module
killed by `K_ν`; so `P ↦ P/K_νP` is a bijection from the indecomposable projectives whose head is
killed by `K_ν` onto the indecomposable projective `R^Λ(ν)`-modules, preserving heads and shifts,
and compatible with `#` (KLRAlgebras §6.2 for the finite-dimensionality of `R^Λ(ν)`). The argument
is the elementary one: a simple quotient of `P/K_νP` is a quotient of `P` killed by `K_ν`, hence
`≅ L` with `K_νL = 0`.

*Needs:* KLRAlgebras §§4.2, 6.2.

### 6.2 The cyclotomic theorem

Prove: the isomorphism `V_𝒜(Λ) ≅ K₀(R^Λ)` of KLRAlgebras §6.2 maps `{G_Λ(b) : b ∈ B(Λ)}` onto the
classes of the self-dual indecomposable graded projective `R^Λ(ν)`-modules, and every indecomposable
graded projective is one of them shifted, uniquely. Route, written out here (Rouquier, *Quiver
Hecke algebras*, the paragraph after Cor. 5.12, states the unlabelled form through Zheng's sheaves;
Webster, *Canonical bases*, Thm. 8.5, states it through Lemma 1.15): `_𝒜𝐟 → K₀(R) → K₀(R^Λ) ≅
V_𝒜(Λ)` is `x ↦ σ(x)v_Λ` (KLRAlgebras §6.2); by §5.4 it sends `G(b)` to `[P_b/K_νP_b]`, which is a
self-dual indecomposable projective or `0` by §6.1; by §3.5 and §3.6 (`σ(G(b)) = G(b*)` and
`G(b*)v_Λ` is `G_Λ(b′)` or `0`, every `G_Λ(b′)` arising once, KacMoodyPartII §5.5) the nonzero
images are exactly the `G_Λ(b′)`.

The graded simple `R^Λ(ν)`-modules that are self-dual give the basis of `G₀(R^Λ)` dual to
`{G_Λ(b)}` for the pairing `⟨[P], [M]⟩ = gdim Hom(P, M)` of KLRAlgebras §6.2, which is the upper
global basis of `V(Λ)` for the transported form `⟨−,−⟩_Λ` of KLRAlgebras §6.2.

*Needs:* §§3.5–3.6, 5.4, 6.1; KLRAlgebras §6.2; KacMoodyPartII §5.5.

**Checks.** `A₁`, `Λ = 2ϖ`: `R^Λ(α) = k[y]/(y²)` is local, with one indecomposable projective,
self-dual after the shift of KLRAlgebras §6.2, matching `G_Λ = Fv_Λ`;
`R^Λ(2α)` is a matrix algebra over `k` up to grading, one self-dual indecomposable projective,
matching `F^(2)v_Λ`; `R^Λ(3α) = 0`, matching `F^(3)v_Λ = 0`. `A₂` with `Λ = ϖ₁`, degree
`α₁ + α₂`: `e(21) ∈ K` (the cyclotomic relation `y₁^(Λ₂)e(2, …) = e(2, …)` with `Λ₂ = 0`), so
`P(21)/K = 0`, while `P(12)/K ≠ 0`; on the other side `θ₂θ₁ ↦ σ(θ₂θ₁)v_Λ = f₁f₂v_Λ = 0` and
`θ₁θ₂ ↦ f₂f₁v_Λ`, which is the global basis element of weight `ϖ₁ − α₁ − α₂`.

### 6.3 Positivity and mixedness of cyclotomic quotients

Prove: the divided-power operators `Eᵢ^(n)`, `Fᵢ^(n)` act on `{G_Λ(b)}` with matrix coefficients in
`ℕ[q, q⁻¹]` (the functors of KLRAlgebras §6.2 send projectives to projectives, and §6.2); and
`R^Λ(ν)` is mixed in the sense of §4.5 (Webster, *Canonical bases*, Lemma 1.15 applied to
`R(ν)`-proj `→ R^Λ(ν)`-proj, which is full and essentially surjective and intertwines `#`).

*Needs:* §6.2; KLRAlgebras §6.2.

### Dependencies

Layer 6 uses Layers 3 and 5, KLRAlgebras §§4.2, 6.2 and KacMoodyPartII §5.5.

## Layer 7: weighted KLR algebras (GKLR7)

Layer 7 is algebra over a commutative ring `k`. In this layer a locator with no author (Def. 2.1,
Prop. 2.7, …) is to Webster, *Weighted Khovanov–Lauda–Rouquier algebras* (arXiv:1209.2463v4).

### 7.1 Weightings, loadings and the algebra

A *weighted graph* is a quiver `(I, Ω)` without loops, as in the Conventions, written with the tail
`t(e)` (the source) and the head `h(e)` (the target) of each arrow `e`, together with multiplicities
`c_e, c_ē ≥ 0` symmetrizable by positive integers `dᵢ` (`d_(h(e))c_e = d_(t(e))c_ē`), a weighting
`ϑ : Ω → ℝ`, and for each arrow a polynomial `Q_e ∈ k[u, v]`, homogeneous of degree `d_(h(e))c_e`
when `u` has degree `d_(h(e))` and `v` degree `d_(t(e))`, whose coefficients of the pure powers of
`u` and of `v` are units (Webster, *Weighted KLR algebras*, §2.1); for the reversed arrow `ē`
(`h(ē) = t(e)`, `t(ē) = h(e)`) put `Q_ē(u, v) = Q_e(v, u)`. A *loading* is a finite set of points of
`ℝ` labelled by elements of `I` (a finitely supported map `ℝ → I ∪ {0}`, Def. 2.1); its *content* is
the sum of the simple roots of its labels. The *ghost* for `e` of a point labelled `h(e)` is the point
`ϑ_e` to its right (to its left if `ϑ_e < 0`). A loading is *generic* if no point labelled `t(e)` lies
on a ghost for `e` and no two ghosts for arrows of different weights coincide (Def. 2.1). Assume that no two arrows with the same
tail and head have the same weight and that no arrows `i → j` and `j → i` have opposite weights
(Webster's assumption (†)); in general such arrows are first merged into one arrow carrying the
product of their polynomials, after reversing one of a pair `i → j`, `j → i` as below (Def. 2.6).

A *wKLR diagram* (Def. 2.3) is a finite set of strands in `ℝ × [0, 1]`, each the graph of a smooth
function of the height, labelled by `I`, with distinct endpoints on each boundary line and finitely
many dots; each strand labelled `h(e)` carries, for each arrow `e`, a ghost, its translate by `ϑ_e`.
Strands and ghosts have no tangencies and no triple points, no dot lies on a crossing, and diagrams
are taken up to isotopy through such diagrams. The bottom and the top of a diagram are loadings, and
`ab` stacks `a` on top of `b`, or is `0` when the bottom of `a` is not the top of `b`. The *degree* of
a diagram is the sum of `2dᵢ` for each dot on a strand labelled `i`, `−2dᵢ` for each crossing of two
strands labelled `i`, and `d_(h(e))c_e` for each crossing of a strand labelled `t(e)` with a ghost for
`e`; every other crossing has degree `0`. The value `d_(h(e))c_e` is the one that makes relation (2)
below homogeneous.

For a finite set `B` of generic loadings, define `W^ϑ_B` as the span of the diagrams with bottom and
top in `B` modulo the following local relations (Def. 2.4); equivalently, a category whose objects
are the loadings in `B`. Write `y_m` for a dot on the `m`-th strand from the left.

1. Dots commute with crossings of differently labelled strands and with crossings of a strand and a
   ghost. At a crossing of two strands with the same label, moving a dot along the strand that
   starts on the left (resp. right) from below the crossing to above it subtracts (resp. adds) the
   diagram in which the two strands do not cross.
2. A bigon of the `m`-th strand, labelled `t(e)`, with the ghost for `e` of the `n`-th strand is
   removed at the cost of the factor `Q_e(y_n, y_m)`. A strand not labelled `t(e)` passes ghosts for
   `e` freely.
3. A bigon of two strands is removed if their labels differ, and is `0` if they agree.
4. Strands and ghosts pass through triple points freely, with two exceptions. When the ghost for `e`
   of the `m`-th strand passes the crossing of the `n`-th and `(n+1)`-st strands, both labelled `t(e)`,
   the diagram with the ghost on the left minus the one with it on the right is
   `(Q_e(y_m, y_n) − Q_e(y_m, y_(n+1)))/(y_n − y_(n+1))` times the diagram in which those two strands
   do not cross. When the `m`-th strand, labelled `t(e)`, passes the crossing of the ghosts for `e` of
   the `n`-th and `(n+1)`-st strands, the diagram with that strand on the left minus the one with
   it on the right is `(Q_e(y_n, y_m) − Q_e(y_(n+1), y_m))/(y_n − y_(n+1))` times that diagram.

Reflection of diagrams in a horizontal line is an anti-automorphism `a ↦ a*`. Prove that reversing an
arrow `e`, with weight `−ϑ_e` and polynomial `Q_e(v, u)`, gives an isomorphism of the algebras that
leaves the diagrams unchanged (the "Fourier transform", Prop. 2.5).

*Needs:* Mathlib `FreeAlgebra`, Mathlib `RingQuot`; KLRAlgebras §1.1.

### 7.2 Polynomial representation and basis

Prove that `W^ϑ_B` acts on `⊕_(𝐢 ∈ B) k[y₁, …, y_n]`, a polynomial ring for each loading in `B`
with one variable for each of its `n` points, numbered from the left, as follows when a diagram is
read from bottom to top (Prop. 2.7): a dot on the `j`-th strand multiplies by `y_j`; the `j`-th
strand, labelled `t(e)`, passing from the left of the ghost for `e` of the `l`-th strand to its right
multiplies by `Q_e(y_l, y_j)`, and every other passage of a strand through a ghost acts as the
identity; a crossing of the `j`-th and `(j+1)`-st strands acts by the transposition `s_j` if their
labels differ and by the Demazure operator `(s_j − 1)/(y_(j+1) − y_j)` if they agree. Prove that the
action is faithful, and that for each pair of loadings and each choice of diagrams `b_π`, one for
each permutation `π` relating their labels, `e_𝐢W^ϑe_𝐣` is free over `k[y₁, …, y_n]` on the `b_π`
(Thm. 2.8, with its proof: spanning by reducing double crossings and triple points, independence by
the leading term in the smash product with the rational functions). Prove that the degree of §7.1
makes `W^ϑ` a graded algebra.

*Needs:* §7.1; KLRAlgebras Layer 0.

### 7.3 Equivalent loadings and the standard algebra `W^ϑ(ν)`

Call two loadings *equivalent* if, for every arrow `e` and all `f` and `g`, the ghost for `e` of the
`f`-th point labelled `h(e)` lies on the same side of the `g`-th point labelled `t(e)` in both
(Def. 2.9). Prove: equivalent loadings give isomorphic projectives, through the diagram that moves
the points along straight lines (Prop. 2.11); identifying the loadings of content `ν` with points of
the product over `i ∈ I` of the cones `x₁ < ⋯ < x_(νᵢ)`, the equivalence classes are the connected
components of the complement of the hyperplanes on which a point labelled `t(e)` lies on the ghost
for `e` of a point labelled `h(e)` (Prop. 2.12), finitely many; `W^ϑ(ν)` built on a set `B(ν)` of
generic representatives (Def. 2.13) is well defined up to canonical isomorphism, and adding loadings
gives a Morita equivalent algebra; for every `ϑ`, the loadings `B_s` spaced more than `max |ϑ_e|`
apart give the KLR algebra with `Qᵢⱼ(u, v) = Π_(h(e)=i, t(e)=j) Q_e(u, v)`, the product over the
arrows and the reversed arrows (Prop. 2.14), which for `Q_e = u − v` on every arrow is the KLR
algebra with the geometric parameters of Conventions; changing `ϑ` by the coboundary of a function
`I → ℝ` gives an isomorphic algebra (Prop. 2.15), so for a tree `W^ϑ(ν)` is Morita equivalent to
`R(ν)` (Cor. 2.16).

*Needs:* §§7.1–7.2; KLRAlgebras §1.1.

**Checks.** The Kronecker quiver with weights `±1` and `ν = α₀ + α₁` has three classes of loadings
(Webster Example 2.10), of which `B_s` meets two; so `W^ϑ(ν)` is not Morita equivalent to `R(ν)`
there, unlike the tree case.

### 7.4 Crawley-Boevey quivers and reduced quotients

For a quiver `Γ` and `w : I → ℕ`, define the Crawley-Boevey quiver `Γ^w` with a new vertex `0` and
`wᵢ` arrows `0 → i`, all with `c = 1` and `Q = u − v` (Webster §3.1); for dominant `λ`, `Γ^λ` with
`wᵢ = ⟨hᵢ, λ⟩`. For a weighting `ϑ` of `Γ^w` and `ν̃ = ν + α₀`, define the *reduced quotient*
`W̄^ϑ(ν̃)` of `W^ϑ(ν̃)` by the ideal generated by the dots on the strand labelled `0`, and the
*tensor product weightings* of Webster §3.2 (the weights on the new arrows chosen as in the
statement of Thm. 3.5 there, in increasing order for the factors `λ₁, …, λ_ℓ` with `Σλ_j = λ`).

*Needs:* §§7.1–7.3.

### Dependencies

Layer 7 uses KLRAlgebras Layers 0–2.

## Layer 8: the geometric realization of weighted KLR algebras (GKLR8)

Throughout, `𝕜 = ℂ` with `ℚ̄_ℓ` coefficients (or complex ones, §3.7), the quiver is
multiplicity-free with `c_e = 1` and `Q_e(u, v) = u − v` on every arrow (multiple arrows allowed),
as in Webster, *Weighted KLR algebras*, §4.

### 8.1 Loaded flags

For a loading `𝐢` of content `ν` define the variety `Fl_𝐢` of `𝐢`-loaded flags on `V`, real-indexed
flags `(F_a)` of graded subspaces with the dimension jumps prescribed by `𝐢` (Def. 4.1); the variety
`X_𝐢 = {(f, F) ∈ E_V × Fl_𝐢 : f_e(F_a) ⊂ F_(a−ϑ_e)}` (Def. 4.2), smooth, a vector bundle over
`Fl_𝐢`; the proper map `p : X_𝐢 → E_V`; the integer `u(𝐢) = dim X_𝐢/G_V` of Webster §4.1; and
`Y_𝐢 = p_*ℚ̄_ℓ[u(𝐢)]`, a direct sum of shifts of simple `G_V`-equivariant perverse sheaves by the
decomposition theorem. For `ϑ = 0` the `X_𝐢` are the `F̃_𝐢` of §1.2. Prove the analogues of §§1.3–1.4
for `Z = ⊔_(𝐢,𝐣 ∈ B(ν)) X_𝐢 ×_(E_V) X_𝐣`: stratification by relative position of the unloadings, each
stratum an affine bundle over a `G_V`-orbit, a `G_V`-paving, and the basis of classes `[X^τ_(𝐢;𝐣)]`
over `H^*_(G_V)(Fl_𝐢)` (Webster Lemma 4.9).

*Needs:* §§0.4, 1.1–1.4; EtaleDualityAndPerverseSheaves §5.10.

### 8.2 The isomorphism

Prove (Webster, *Weighted KLR algebras*, Thm. 4.5): there are isomorphisms of graded algebras

    Ext^•_(G_V)(⊕_(𝐢 ∈ B(ν)) Y_𝐢, ⊕ Y_𝐢) ≅ H^(G_V)_*(Z) ≅ W^ϑ(ν),

the second sending `e_𝐢b₁e_𝐣 ↦ [X¹_(𝐢;𝐣)]`, `e_𝐢ψ_ke_𝐣 ↦ [X^(s_k)_(𝐢;𝐣)]`, `y_k ↦ c₁(L_k)`, and
intertwining Verdier duality with `a ↦ a*`. Route: the first isomorphism is §0.6; the second is
constructed on the polynomial representations (§7.2 and §4.2 for loaded flags, Webster Lemma 4.10)
and is upper unitriangular in the bases `b_τ` and `[X^τ_(𝐢;𝐣)]` (proof of Webster Thm. 4.5). For
`ϑ = 0` it is §4.3. Deduce the fully faithful functor `W^ϑ(ν)`-proj `→ D(E_V)`, `W^ϑ e_𝐢 ↦ Y_𝐢`
(Webster Cor. 4.11).

*Needs:* §§0.6, 4.3, 7.2–7.3, 8.1.

### 8.3 Mixedness

Prove that `W^ϑ(ν)` is mixed in the sense of §4.5 (Webster, *Weighted KLR algebras*, Cor. 4.7):
there is a graded projective generator with no negative-degree endomorphisms whose degree-zero
endomorphisms are spanned by the projections onto its indecomposable summands, chosen to contain
every indecomposable summand `P` of a `W^ϑ e_𝐢` such that no other grading shift of `P` is a summand
of that `W^ϑ e_𝐢`. Route as in §4.5: replace `⊕ Y_𝐢` by `⊕_L L[−dim G_V]`, over the simple perverse
sheaves `L` occurring in some `Y_𝐢`. Since `u(𝐢) = dim X_𝐢 − dim G_V` and `X_𝐢` is smooth, relative
hard Lefschetz for the projective map `p` (EtaleDualityAndPerverseSheaves §5.10) shows that
`L[−dim G_V + r]` and `L[−dim G_V − r]` occur in `Y_𝐢` with the same multiplicity; so a summand
`P` as above comes from `r = 0` and is a summand of the generator.

*Needs:* §§4.5, 8.1–8.2; EtaleDualityAndPerverseSheaves §5.10.

**Checks.** `ϑ = 0`, one vertex, `ν = 2α`: `W^ϑ(ν) = R(2α)` and `R(2α)e(1,1) ≅ P⟨1⟩ ⊕ P⟨−1⟩`
(§5.2, Checks), so neither summand is required, and the generator `P` has non-negatively graded
endomorphisms with degree-zero part `ℚ̄_ℓ`; a generator containing both `P⟨1⟩` and `P⟨−1⟩` would have
a nonzero homomorphism `P⟨1⟩ → P⟨−1⟩` of degree `−2`.

### 8.4 Reduced quotients and tensor product weightings

For `Γ` a quiver as above and the Crawley-Boevey quiver `Γ^w` (§7.4), let `G′_ν ⊂ G_(ν̃)` be the
subgroup acting only on the old vertices, of codimension one. Prove (Webster, *Weighted KLR
algebras*, Cor. 4.12): with `Y′_𝐢` the pullback of `Y_𝐢` to the `G′_ν`-equivariant setting,
`Ext^•_(G′_ν)(⊕Y′_𝐢, ⊕Y′_𝐢) ≅ ⊕ H^(BM,G′_ν)_*(X_𝐢 ×_(E) X_𝐣) ≅ W̄^ϑ(ν̃)`, the dot on the `0`-labelled
strand corresponding to the Chern class killed by passing to `G′_ν`; the isomorphism intertwines
Verdier duality with `*`; and `W̄^ϑ(ν̃)` is mixed (§8.3 for `G′_ν`). For a tensor product weighting
this is the geometric input of Webster, *Canonical bases*, Prop. 8.6 and Thm. 8.7, once the
algebra `T̃^λ` there is identified with `W̄^ϑ(ν̃)` (Webster, *Weighted KLR algebras*, Thm. 3.5).

*Needs:* §§7.4, 8.2–8.3.

### Dependencies

Layer 8 uses Layers 0, 1, 4 and 7 and EtaleDualityAndPerverseSheaves §5.10.

## Downstream consumers

- **CyclotomicHeckeAlgebras**: its §4.1 (Ariki's categorification theorem in
  graded form) consumes §6.2 (with §§5.4 and 6.1 behind it) for the cyclic quiver `Γ_e` (`e ≥ 2`)
  and the linear quiver (`e = 0`), and its §3.4 consumes §3.6.
- **TensorProductAlgebrasAndKnotHomology**: its Layer 10 consumes §§5.2–5.3
  for `ℓ = 1`, §§8.2–8.4 for the geometric realization of `T̃^λ` with Webster, *Weighted KLR
  algebras*, Thm. 3.5, and §5.5 for the orthodox–canonical comparison.

## Scope and ownership

This roadmap owns:

- Layer 0: equivariant cohomology and Borel–Moore homology of varieties with actions of products of
  general linear groups and their parabolic, Levi and torus subgroups, in the Borel model with
  explicit approximation spaces; Chern classes, pushforward, pullback, pavings and equivariant
  formality, localization, convolution and the Ext comparison, to the extent used here.
- Layer 1: representation spaces of quivers, quiver flag varieties, pairs of flags, extension
  varieties.
- Layers 2–3: Lusztig's sheaves, `𝒫_V`, `𝒬_V`, induction, restriction, pairing, change of
  orientation, the source and sink stratifications, Lusztig's theorem, the canonical basis with its
  positivity, characterization, string compatibility and integrable modules, the identification
  with Kashiwara's global basis, with the geometric proof of its integrality in every symmetric type
  that it gives, and the transfer to `ℂ`.
- Layers 4–6: the geometric realization of KLR algebras with the geometric parameters, the
  Varagnolo–Vasserot theorem over every field of characteristic `0`, simple modules as the dual
  canonical basis, positivity and mixedness, and the cyclotomic theorem.
- Layers 7–8: weighted KLR algebras, their basis theorem, reduced quotients for Crawley-Boevey
  quivers, and their geometric realization and mixedness.
  They are here because the geometric realization of the reduced quotients (§8.4) is the input
  TensorProductAlgebrasAndKnotHomology needs for the canonical bases of tensor products, and it
  is proved by the same quiver-flag geometry as Layer 4 (for `ϑ = 0`, §8.2 is §4.3). KLRAlgebras
  excludes weighted KLR algebras, and TensorProductAlgebrasAndKnotHomology uses them only through
  this geometric input, so no other roadmap owns them; the algebraic Layer 7 is limited to what
  Layer 8 and that input use.

What this roadmap leaves to named roadmaps:

- KLRAlgebras owns KLR algebras for every symmetrizable datum and all parameters, their basis
  theorem, induction and restriction, simple modules, the categorification `_𝒜𝐟 ≅ K₀(R)` and
  cyclotomic quotients with `V_𝒜(Λ) ≅ K₀(R^Λ)`. Its Scope names geometric realizations as the
  subject of this roadmap.
- KacMoodyPartII owns crystals, global bases, their integrality over `𝒜` and the algebraic
  characterization of the canonical basis, for every symmetrizable datum; §3.6 here proves the
  identification with the geometric basis in symmetric type, which KacMoodyPartII lists as not
  treated.
- QuantumEnvelopingAlgebras owns `𝐟`, its form and the Serre presentation.
- EtaleCohomologyFoundations and EtaleDualityAndPerverseSheaves own constructible complexes, the six
  operations, perverse sheaves, intersection complexes, weights, the decomposition theorem and the
  transfer between `𝔽̄_q` and `ℂ`; FourierDeligneTransform owns the transform.
- TwoKacMoodyAlgebras owns the 2-categories and Rouquier's and
  Kang–Kashiwara's universality; Rouquier's Cor. 5.12 and Zheng's sheaves are therefore not used
  here, and Layer 6 proves the cyclotomic theorem algebraically.
- TensorProductAlgebrasAndKnotHomology owns the tensor product algebras
  `T^λ`, `T̃^λ` and their identification with reduced steadied quotients of weighted KLR algebras;
  CyclotomicHeckeAlgebras owns cyclotomic Hecke algebras and the
  Brundan–Kleshchev isomorphism.

This roadmap does not specify the following. They are natural subjects for their own roadmaps;
work on them is welcome, and a roadmap specifying one of them cites this one for the material
above.

- Equivariant derived categories in the sense of Bernstein–Lunts and the six operations on quotient
  stacks; here equivariant Ext groups of semisimple complexes are defined through the Borel model
  (§0.6) and only used there.
- Non-symmetric Cartan matrices (quivers with automorphisms, Lusztig's folding) and quivers with
  loops (generalized Kac–Moody algebras).
- The Hall algebra and the trace map to it (Schiffmann Thm. 3.24), purity of the stalks (Lusztig's
  Thm. 3.25–3.26 in Schiffmann), Lusztig's Lagrangian and the Kashiwara–Saito crystal on its
  irreducible components, and singular supports.
- Parity sheaves, positive characteristic coefficients and the failure of the
  Varagnolo–Vasserot theorem there (Williamson's examples), and KLR algebras over `ℤ`.
- Nakajima quiver varieties, Zheng's sheaves and the geometric 2-representations of Rouquier's
  §5.5; quiver Schur algebras; the steadied quotients of weighted KLR algebras and their categorical
  actions (Webster, *Weighted KLR algebras*, §§2.6–3.1), apart from the reduced quotients of §7.4.
- PBW and cuspidal theory of KLR algebras in symmetric affine type (Kato, McNamara).

## Exact supplier contracts

### From Mathlib

`Module.finrank`, `LinearMap`, `FreeAlgebra`, `RingQuot`, `MvPolynomial`, `Module.Grassmannian`,
`DirectSum.Decomposition`, `IsIdempotentElem`.

### From Tau Ceti

`TauCeti.SymmetrizableDatum` with `TauCeti.SymmetrizableDatum.crossingDegree`;
`TauCeti.KLR.Parameters` with `TauCeti.KLR.Parameters.Q`, `TauCeti.KLR.Parameters.IsHomogeneous`
and `TauCeti.KLR.edgeDegree`; `TauCeti.KLR.QuiverHeckeAlgebra` (the algebra `R_n` on all sequences
of length `n` over a finite vertex set, with the relations of KLRAlgebras §1.1), its generators
`TauCeti.KLR.QuiverHeckeAlgebra.Generator`, `TauCeti.KLR.QuiverHeckeAlgebra.mkAlgHom` and
`TauCeti.KLR.QuiverHeckeAlgebra.e`. These carry the statements of `Suggested.lean`.

The pinned Tau Ceti has the grading of `TauCeti.KLR.QuiverHeckeAlgebra`, in
`TauCeti/RepresentationTheory/KLR/Grading.lean`: `TauCeti.KLR.QuiverHeckeAlgebra.generatorDegree`
(the degree of a coloured generator), `TauCeti.KLR.QuiverHeckeAlgebra.coloredGenerator` (a
presentation generator followed by a sequence idempotent) and
`TauCeti.KLR.QuiverHeckeAlgebra.gradedPiece` (the span of words in coloured generators of total
degree `d`). For homogeneous parameters, `P.IsHomogeneous`, the pieces grade the algebra
(`TauCeti.KLR.QuiverHeckeAlgebra.isInternal_gradedPiece`), and under `Fact P.IsHomogeneous` they
form a `GradedAlgebra` (`TauCeti.KLR.QuiverHeckeAlgebra.instGradedAlgebra`). `Suggested.lean`
states `isMixedGrading_quiverHeckeGrading` on its own `generatorDegree` and `quiverHeckeGrading`,
which are the library's `generatorDegree` and `gradedPiece` under local names, with the same
degrees and the same spans; they differ in form: the local `generatorDegree A g i` takes the
generator and the colour sequence as two arguments, with `n` implicit, where the library's
`generatorDegree A n (g, i)` takes them as a pair, with `n` explicit.

### From TauCetiRoadmap.KLRAlgebras

§1.1 (presentation), §1.2 (`ω`, grading), §1.3 (rescalings and orientation signs),
Layer 0 (Demazure operators), Layer 2 (faithful polynomial representation, basis, centre), Layer 3
(induction, restriction, divided-power idempotents), §4.2 (projective covers), §4.3 (absolute
irreducibility, duality `#`), §5.1 (`γ` and the form), §5.2 (surjectivity of `γ`, `G₀(R) ≅ _𝒜𝐟*`),
§6.1 (`V_𝒜(Λ)` for arbitrary `I`), §6.2 (`R^Λ`, its functors, `V_𝒜(Λ) ≅ K₀(R^Λ)`, `x ↦ σ(x)v_Λ`, the
form `⟨−,−⟩_Λ`).

### From TauCetiRoadmap.KacMoodyPartII

§1.2 (`V(λ)`), §3.3 (`L(∞)`, `B(∞)`, orthonormality), §5.2 (`V_A(λ)`), §5.3 (global bases), §5.4
(Lusztig's normalization), §5.5 (bar and `*` invariance, `κ(G(b))u_λ`, string property, the ideals
`θᵢ^m𝐟`, `𝐟θᵢ^m`), §5.6 (almost orthonormality).

### From TauCetiRoadmap.QuantumEnvelopingAlgebras

§1.0 (`𝐟` and its form), §1.3a (Serre presentation).

### From TauCetiRoadmap.EtaleCohomologyFoundations

§F.1 (derived sheaves), §§F.2.1–F.2.5 (base change, compact supports), §F.5 (exceptional inverse
image and duality), §F.6 (purity, Gysin maps, cycle classes), §F.7 (projective bundles), §F.8
(perverse `t`-structures).

### From TauCetiRoadmap.EtaleDualityAndPerverseSheaves

§1.2 (Chern classes), §§2.7, 2.10 (smooth pullback, intersection complexes), §§3.1, 3.3 (ℓ-adic
coefficients), §3.5 (Betti comparison), §4.4 (projective and flag bundles), §5.3 (purity of
intersection complexes), §5.6 (decomposition theorem over `𝔽̄_q`), §5.9 (specialization), §5.10
(decomposition theorem over `ℂ`).

### From TauCetiRoadmap.DeligneWeightsAndPurity

§8.12 (proper direct image preserves purity).

### From TauCetiRoadmap.FourierDeligneTransform

§§3.2, 3.4, 3.5, 3.6 (the transform, inversion, duality, functoriality), §4.2 (equivalence of
hearts).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§1.3 (Grassmannians and partial flag schemes).

## References

- M. Varagnolo and E. Vasserot, *Canonical bases and KLR-algebras*, J. reine angew. Math. 659 (2011),
  67–100, arXiv:0901.3992v2. Numbering of arXiv v2: §§1.1–1.9, Prop. 1.4, Lemma 1.8, §§2.3–2.27,
  Lemma 2.18, Prop. 2.23, §3.3, Thm. 3.6, §§4.1–4.10, Thm. 4.5, Lemma 4.8, Remark 4.9.
- R. Rouquier, *Quiver Hecke algebras and 2-Lie algebras*, Algebra Colloq. 19 (2012), 359–410,
  arXiv:1112.3619v1: §3.2.4, §5.3, Thm. 5.7, Cor. 5.8, Cor. 5.12 and the paragraph after it.
- O. Schiffmann, *Lectures on canonical and crystal bases of Hall algebras*, arXiv:0910.4460v1:
  Lemma 1.2, §1.3 (Lemmas 1.5, 1.7, 1.8, Prop. 1.9, Lemma 1.10), §1.4 (Prop. 1.11, Lemma 1.12),
  §1.5 (Props. 1.14, 1.15), §3.1 (Props. 3.1–3.4, (3.3)–(3.5)), §3.2 (Thms. 3.6–3.9, (3.19)–(3.22),
  Example 3.11), §3.4 (Thm. 3.13, Prop. 3.14, Cor. 3.16), §3.5 (Lemma 3.19, proofs of Thms. 3.6, 3.7,
  3.9, Prop. 3.3), Remark 3.27, Thms. 4.3, 4.7.
- G. Lusztig, *Quivers, perverse sheaves, and quantized enveloping algebras*, J. Amer. Math. Soc. 4
  (1991), 365–421. Cited through Schiffmann and Varagnolo–Vasserot.
- G. Lusztig, *Introduction to quantum groups*, Birkhäuser, 1993: Thm. 13.2.11 (as cited by
  Varagnolo–Vasserot §4.6), Thm. 14.2.3 (as cited by Schiffmann Thm. 3.8).
- I. Grojnowski and G. Lusztig, *A comparison of bases of quantized enveloping algebras*, Contemp.
  Math. 153 (1993), 11–19. Cited through Schiffmann Thms. 4.3, 4.7 and Prop. 1.14.
- N. Chriss and V. Ginzburg, *Representation theory and complex geometry*, Birkhäuser, 1997: §2.7,
  §8.6, Prop. 8.6.35 (as cited by Varagnolo–Vasserot and Webster).
- B. Webster, *Weighted Khovanov–Lauda–Rouquier algebras*, Doc. Math. 24 (2019), arXiv:1209.2463v4:
  §2 (Defs. 2.1–2.6, 2.9, 2.13, Props. 2.5, 2.7, 2.11–2.15, Thm. 2.8, Cor. 2.16, Example 2.10),
  §3.1, Thm. 3.5, §4 (Defs. 4.1–4.2, Thm. 4.5, Cor. 4.7, Lemmas 4.9–4.10, Cors. 4.11–4.12).
- B. Webster, *Canonical bases and higher representation theory*, Compos. Math. 151 (2015),
  arXiv:1209.0051: Def. 1.11, Def. 1.12, Lemma 1.13, Cor. 1.14, Lemma 1.15, (8.21), Thm. 8.5,
  Prop. 8.6, Thm. 8.7.
- J. Bernstein and V. Lunts, *Equivariant sheaves and functors*, LNM 1578, Springer, 1994
  (background for §0.6; not used as a supplier).
- M. Goresky, R. Kottwitz and R. MacPherson, *Equivariant cohomology, Koszul duality, and the
  localization theorem*, Invent. Math. 131 (1998), 25–83, §1 (as cited by Varagnolo–Vasserot §4.10).
