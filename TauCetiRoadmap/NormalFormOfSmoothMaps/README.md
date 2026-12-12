# Roadmap: The normal form of smooth maps between Banach manifolds

**Summary.** A *generalized inverse* of a continuous linear map `T : X → Y` between Banach
spaces is a continuous linear `S` with `T S T = T`. One exists exactly when the kernel and range
of `T` are closed and have closed complements. Fredholm operators, split injections, split
surjections and every operator of finite rank have one, and between Hilbert spaces having one is
just closedness of the range. An *abstract normal form* is a map `x ↦ T x + s(x)` on a
neighbourhood of `0`, where `T` has a generalized inverse and `ker T ⊕ Coim = X`,
`Coker ⊕ range T = Y` are chosen complements. Its *singular part* `s` takes values in `Coker`,
vanishes on `Coim` and has derivative `0` at `0`.

The headline theorem is the normal form theorem of Diez and Rudolph. Let `f : M → N` be a `C^n` map,
`1 ≤ n ≤ ω`, between real or complex Banach manifolds without boundary. Then `f` reads as an
abstract normal form in `C^n` charts centred at `x` and `f(x)` exactly when the derivative `T_x f`
has a generalized inverse. The linear part can be taken to be `T_x f` itself, and the complements
are arbitrary. Everything else is read off from the normal form rather than proved again:

- the **submersion theorem**: `f` is a submersion at `x` exactly when `T_x f` is a split
  surjection;
- the **immersion theorem**: `f` is an immersion at `x` exactly when `T_x f` is a split injection;
- the **constant rank theorem**: a map whose derivative has the same finite rank near `x` is
  linear in suitable charts;
- the **Kuranishi description** of level sets: near `x`, `f⁻¹(f x)` is the zero set of a map from
  `ker T_x f` to `Coker`, between finite-dimensional spaces of dimensions differing by the index
  when `T_x f` is Fredholm;
- the **relative normal form** with respect to a split submanifold, and with it the
  transverse-preimage theorem.

The roadmap builds on Mathlib's immersions and submersions, its topological complements and its
inverse function theorem on Banach spaces. It also builds on Tau Ceti's smooth inverse function
theorem, slice charts and partial diffeomorphisms. Two existing Tau Ceti constructions become
special cases, with their statements unchanged:

- Tau Ceti's immersion theorem for Banach manifolds;
- Tau Ceti's Lyapunov–Schmidt normal form of Fredholm maps, which its Sard–Smale theorem and the
  HeegaardFloer roadmap consume.

Tau Ceti already has the submersion theorem between finite-dimensional manifolds and the constant
rank theorem for maps out of a finite-dimensional manifold, and for analytic maps into one. The
submersion and constant rank theorems here are their extensions to Banach manifolds, with a
derivative of finite rank in the constant rank case.

Layer 1 is the linear theory of generalized inverses. Layer 2 proves the normal form on
Banach spaces, first one-sided (a Lyapunov–Schmidt chart of the source) and then two-sided.
Layer 3 transports it to manifolds and proves the characterization. Layer 4 derives the
submersion, immersion and constant rank theorems from it. Layer 5 describes level sets, proves the
relative normal form and derives the transverse-preimage theorem.

## Conventions

- **Field and spaces.** `𝕜` is `ℝ` or `ℂ` (`RCLike 𝕜`) in two places. The first is 2.3 onwards,
  where a `C^n` hypothesis with `1 ≤ n` must give a strict derivative (Mathlib's
  `ContDiffAt.hasStrictFDerivAt` is stated over `RCLike`). The second is the finite-rank and
  Hilbert-space items of 1.4. Everything else in Layers 1 and 2, including 2.2 and 2.4, works over
  any nontrivially normed field, with strict differentiability as the hypothesis. *Banach space*
  means a complete normed space.
- **Manifolds.** `M` is a `ChartedSpace H M` with `IsManifold I n M` for a model
  `I : ModelWithCorners 𝕜 E H` with `[I.Boundaryless]` and `E` complete, and likewise
  `N`, `J : ModelWithCorners 𝕜 E' G`. Hausdorffness and second countability are never assumed:
  every statement is local.
- **Regularity.** `n : ℕ∞ω` with `1 ≤ n`, so `n = ∞` and the analytic case `n = ω` are included.
  A map is assumed `C^n` on an open set containing the point, in the form
  `(hf : ContMDiffOn I J n f s) (hs : IsOpen s) (hx : x ∈ s) (hn : 1 ≤ n)` of Tau Ceti's
  immersion theorem; on model spaces, `ContDiffOn 𝕜 n f s`.
- **Complements.** Kernels and ranges of continuous linear maps are `T.ker` and `T.range`.
  Topological complements are Mathlib's `Submodule.IsTopCompl p q`. `p.projectionL q h : M →L M`
  is the projection onto `p` along `q`, and `p.projectionOntoL q h : M →L p` is the same
  projection with values in `p`. *Coimage* and *cokernel* always mean chosen closed complements
  of the kernel and of the range, as subspaces, never quotients.
- **Generalized inverses.** A *generalized inverse* of `T` is a continuous linear `S` with
  `T S T = T`, and `ContinuousLinearMap.HasGeneralizedInverse` says that one exists, in the
  style of Mathlib's `HasLeftInverse` and `HasRightInverse`. Some authors reserve the term for
  reflexive ones (also `S T S = S`) or for the Moore–Penrose inverse; here it means only
  `T S T = T`, and existence is the same for reflexive ones (1.1). Diez–Rudolph call operators
  with a generalized inverse *regular*, and operator theory also says *relatively regular*.
  Neither name is used, since *regular* already means cancellable in Mathlib (`IsRegular`) and
  regular points of maps in Tau Ceti (`TauCeti.IsRegularPoint`). The predicate is defined for
  topological modules over a semiring so that it applies to `mfderiv` between tangent spaces.
  Its algebraic counterpart is Tau Ceti's `LinearMap.exists_comp_comp_eq_self`: every linear map
  `f` of semisimple modules has a linear `g` with `f ∘ g ∘ f = f`, called a pseudo-inverse there.
  For continuous linear maps the point is that `g` can be chosen continuous, which fails in
  general (1.2).
- **Differential hypotheses** use Mathlib's vocabulary for the derivative `mfderiv I J f x`:
  - `ContinuousLinearMap.HasLeftInverse` for a split injection;
  - `ContinuousLinearMap.HasRightInverse` for a split surjection;
  - `ContinuousLinearMap.IsInvertible` for an isomorphism;
  - `ContinuousLinearMap.IsFredholm` for a Fredholm operator.

  There is no new predicate on maps for any of these.
- **Charts.** Normal-form charts are Mathlib `PartialDiffeomorph`s with values in the model
  vector space, `PartialDiffeomorph I 𝓘(𝕜, E) M E n`, centred: they send the base point to `0`.
  On a boundaryless model, `I.symm ∘ φ` is then a chart of the maximal atlas (3.1). This makes
  the bridge to Mathlib's chart-based `IsImmersionAt` and `IsSubmersionAt`.
- **Immersions and submersions** are Mathlib's `Manifold.IsImmersionAt`,
  `Manifold.IsSubmersionAt`, with fixed complement `IsImmersionAtOfComplement F`,
  `IsSubmersionAtOfComplement F`, and the global `IsImmersionOfComplement F`,
  `IsSubmersionOfComplement F`.
- **Rank.** The rank of `mfderiv I J f y` is `Module.rank 𝕜 (mfderiv I J f y).range`, a cardinal.
  *Finite rank* means that this rank is a natural number.
- **Slice charts** are Tau Ceti's `TauCeti.IsSliceChart φ S A`, that is,
  `φ '' (φ.source ∩ A) = φ.target ∩ S`, for a chart `φ : OpenPartialHomeomorph M E`.

## Layer 1: generalized inverses

### 1.1 Definition and closure properties

**Definition** (`ContinuousLinearMap.HasGeneralizedInverse`). For `T : E →L[R] F` between
topological modules over a semiring, `T.HasGeneralizedInverse` means
`∃ S : F →L[R] E, T ∘L S ∘L T = T`. Such an `S` is a *generalized inverse* of `T`. It is
*reflexive* if moreover `S ∘L T ∘L S = S`.

**Theorems.**

- `HasGeneralizedInverse.exists_reflexive`: if `S` is a generalized inverse, then `S T S` is a
  reflexive one.
- `hasGeneralizedInverse_zero`: the zero map has a generalized inverse.
- So do maps with a left inverse (`HasLeftInverse.hasGeneralizedInverse`), maps with a right
  inverse (`HasRightInverse.hasGeneralizedInverse`) and isomorphisms
  (`IsInvertible.hasGeneralizedInverse`).
- Having a generalized inverse is unchanged by composing with continuous linear equivalences on
  either side (`hasGeneralizedInverse_equiv_comp_iff`, `hasGeneralizedInverse_comp_equiv_iff`).
- `HasGeneralizedInverse.prodMap`: it is preserved by `prodMap`.

The invariance under conjugation by equivalences is what 3.1 uses.

Source: [DR, §2.1 and Remark 2.7].

*Route.* Each item is a one-line computation with the given inverse: `S T S` for
`exists_reflexive`, `e.symm ∘ S` and `S ∘ e.symm` for composition with an equivalence `e`, and
`S × S'` for `prodMap`.

**Checks.**

- The unilateral shift `R` on `ℓ²(ℕ, 𝕜)` has the backward shift `L` as a generalized inverse:
  `L R = 1` gives `R L R = R`.
- A continuous linear projection `P` (`P ∘L P = P`) is its own generalized inverse.

### 1.2 Characterizations

**Theorems.**

- `hasGeneralizedInverse_iff` (normed spaces over a nontrivially normed field): `T` has a
  generalized inverse exactly when `Topology.IsStrictMap T`, `T.ker.ClosedComplemented` and
  `T.range.ClosedComplemented` all hold.
- `hasGeneralizedInverse_iff_closedComplemented` (`E`, `F` complete): `T` has a generalized
  inverse exactly when `T.ker.ClosedComplemented` and `T.range.ClosedComplemented` hold.
  Strictness is automatic here.
- `hasGeneralizedInverse_and_injective_iff`: `T.HasGeneralizedInverse ∧ Injective T` holds
  exactly when `T.HasLeftInverse`.
- `hasGeneralizedInverse_and_surjective_iff`: `T.HasGeneralizedInverse ∧ Surjective T` holds
  exactly when `T.HasRightInverse`.
- `hasGeneralizedInverse_and_bijective_iff`: `T.HasGeneralizedInverse ∧ Bijective T` holds
  exactly when `T.IsInvertible`.

Source: [DR, §2.1 (the case `P = {0}` of Definition 2.1), Corollary 2.6, Remark 2.7].

*Route.* Let `S` be a generalized inverse.

- `S T` is a continuous idempotent (Tau Ceti
  `ContinuousLinearMap.isIdempotentElem_comp_of_comp_comp_eq_self`) with kernel `ker T`: if
  `S T x = 0` then `T x = T S T x = 0`. So its range is a closed complement of `ker T`.
- `T S` is a continuous idempotent with range `range T`, since `T x = (T S)(T x)`. So its kernel
  is a closed complement of `range T`.
- For strictness, the inverse of `T` on its range is `y ↦ S y` modulo `ker T`, which is
  continuous.
- Conversely, let `C` and `Q` be closed complements of the kernel and the range. The restriction
  `T|C : C → T.range` is a continuous bijection. It is open: `C` is topologically isomorphic to
  the quotient by `ker T` (it is a topological complement), and strictness says the quotient map
  onto the range is a homeomorphism. Then `S = C.subtypeL ∘ (T|C)⁻¹ ∘ pr_range` is a generalized
  inverse.

In the Banach case the range is closed, hence complete, so `T : E → range T` is open by the open
mapping theorem (Mathlib `ContinuousLinearMap.isOpenMap`). This gives strictness.

When `T` is injective, `S T = 1` follows from `T (S T x − x) = 0`. When `T` is surjective,
`T S = 1`. The converses hold because a left or right inverse is a generalized inverse.

**Checks.**

- The diagonal operator `D e_k = e_k / (k + 1)` on `ℓ²(ℕ, ℝ)` is injective and has dense,
  non-closed range, so it has no generalized inverse. So injectivity gives neither a generalized
  inverse nor `HasLeftInverse`.
- On the finitely supported sequences, the identity from the `ℓ¹` norm to the sup norm is a
  continuous bijection, so its kernel and range are complemented. Its inverse is unbounded, and a
  generalized inverse of a bijection is its inverse, so it has none. So strictness cannot be
  dropped from `hasGeneralizedInverse_iff` when the spaces are not complete.

### 1.3 The core isomorphism and reflexive generalized inverses

**Definitions.**

- `coreEquiv hT hC : C ≃L[𝕜] T.range`, for `hT : T.HasGeneralizedInverse` and
  `hC : T.ker.IsTopCompl C`. This is `T` restricted to `C` (`coe_coreEquiv_apply`), with
  inverse `y ↦ pr_C (S y)` for the generalized inverse `S` chosen from `hT`.
- `generalizedInverse hT hC hQ : F →L[𝕜] E`, for `hQ : Q.IsTopCompl T.range`. It is the
  inclusion of `C` composed with `(coreEquiv hT hC).symm` and the projection onto `T.range`
  along `Q`.

**Theorems.**

- `projectionOntoL_apply_apply_of_comp_comp_eq` and
  `apply_projectionOntoL_apply_of_comp_comp_eq`: for any `S` with `T S T = T`,
  `pr_C (S (T c)) = c` for `c ∈ C` and `T (pr_C (S y)) = y` for `y ∈ T.range`. These are the two
  inverse laws of `coreEquiv`.
- `generalizedInverse_spec`:
  - `generalizedInverse` is a reflexive generalized inverse;
  - `generalizedInverse ∘L T` is the projection onto `C` along `T.ker`;
  - `T ∘L generalizedInverse` is the projection onto `T.range` along `Q`.
- `isTopCompl_of_reflexive`: for any reflexive generalized inverse `S`, `T.ker.IsTopCompl S.range`
  and `S.ker.IsTopCompl T.range`.
- `eq_generalizedInverse_of_reflexive`: `S = generalizedInverse hT hC hQ` for `C = S.range` and
  `Q = S.ker`.

So reflexive generalized inverses correspond exactly to pairs of closed complements of the
kernel and the range.

Source: [DR, (2.3)].

*Route.* `coreEquiv` is the restriction of `T` to `C`, which is a continuous linear bijection onto
`T.range`. Its inverse is continuous: it is `y ↦ pr_C (S y)` for any generalized inverse `S`.
Both inverse laws hold because `S T c − c` lies in `T.ker`, since `T S T = T`. The rest is
algebra with the idempotents of 1.2.

**Checks.**

- Over finite-dimensional inner product spaces, `generalizedInverse` for the orthogonal
  complements `C = T.kerᗮ` and `Q = T.rangeᗮ` is Tau Ceti's Moore–Penrose inverse
  `LinearMap.moorePenroseInverse`.
- For `T = 0`, `C = ⊥` and `Q = ⊤`, so `generalizedInverse = 0`.

### 1.4 Operators with a generalized inverse

**Theorems.**

- `ContinuousLinearMap.IsFredholm.hasGeneralizedInverse` (`[CompleteSpace 𝕜]`, the hypothesis of
  Mathlib's `IsFredholm.closedComplemented_range`): Fredholm operators have a generalized
  inverse.
- `ContinuousLinearMap.FredholmPackage.comp_quasiInverse_comp` and
  `FredholmPackage.hasGeneralizedInverse` (any nontrivially normed field): Mathlib's
  `FredholmPackage.quasiInverse`, which is `decDom.X₁.subtypeL ∘L equiv.symm ∘L decCodom.proj`,
  is a generalized inverse of `T`. Mathlib's `FredholmPackage.isQuasiInverse` says less: that it
  inverts `T` up to maps of finite rank.
- `hasGeneralizedInverse_of_finiteDimensional_range` (`RCLike 𝕜`): operators of finite rank have a
  generalized inverse. This is Tau Ceti's `ContinuousLinearMap.exists_comp_comp_eq_self`, read
  through the predicate of 1.1, and is proved in place.
- `hasGeneralizedInverse_of_finiteDimensional_domain` and
  `hasGeneralizedInverse_of_finiteDimensional_codomain` (`RCLike 𝕜`): the same for a
  finite-dimensional source or target.
- `hasGeneralizedInverse_iff_isClosed_range` (complete inner product spaces): having a
  generalized inverse is closedness of the range.

Source: [DR, Definition 2.9 and the remark after it] for Fredholm operators, [DR, Lemma 2.2]
(the case `P = {0}`) for finite rank; the Hilbert case is the orthogonal decomposition.

*Route.* For a Fredholm package, `T ∘L quasiInverse ∘L T = T` follows from `eq_equiv`, since
`decDom.proj` and `decCodom.proj` are the identity on `decDom.X₁` and `decCodom.X₁`. For
`IsFredholm`, apply
`hasGeneralizedInverse_iff` (1.2) to the fields `isStrictMap` and `closedComplemented_ker` of
Mathlib's `IsFredholm` and to `IsFredholm.closedComplemented_range`. Strictness is needed here,
because `E` and `F` are not assumed complete (Check of 1.2). Finite rank is Tau Ceti's lemma,
and the finite-dimensional source and target are cases of it.

In the Hilbert case the orthogonal complements of `T.ker` and of a closed `T.range` are closed
complements (Mathlib `Submodule.HasOrthogonalProjection`), and 1.2 applies.

**Checks.**

- The operator `D` of 1.2 has non-closed range, consistent with the Hilbert criterion.
- Every linear map `ℝᵐ → ℝⁿ` has a generalized inverse.

### Dependencies

Mathlib's topological complements, `ContinuousLinearMap.HasLeftInverse`, `HasRightInverse`,
`IsInvertible`, `IsFredholm`, strict maps, the open mapping theorem and orthogonal projections;
Tau Ceti's Moore–Penrose inverse (Check only). No earlier target.

## Layer 2: the normal form on Banach spaces

### 2.1 Abstract normal forms

**Definition** (`AbstractNormalForm 𝕜 E F n`). The structure has these fields:

- `linear : E →L[𝕜] F`;
- closed complements `coimage` of `linear.ker` and `cokernel` of `linear.range`, with
  `isTopCompl_ker_coimage` and `isTopCompl_cokernel_range`;
- an open `source ∋ 0`;
- the *singular part* `singular : E → F`, which on `source` takes values in `cokernel`, vanishes
  on `coimage`, is `C^n`, and has `HasFDerivAt singular 0 0`.

The map is `A x = A.linear x + A.singular x` (a `CoeFun`). The singular part vanishes on
`source ∩ coimage`, which is Diez–Rudolph's `f_sing(0, x₂) = 0`. Their `f̂ : Coim → Im` is
`coreEquiv` of `linear`.

**Theorems** (namespace `AbstractNormalForm`).

- `apply_zero`: `A 0 = 0`.
- `hasFDerivAt_zero`: the derivative at `0` is `linear`.
- `contDiffOn`: `A` is `C^n` on `source`.
- `projectionL_range_apply`: the range component of `A x` is `linear x`.
- `apply_mem_range_iff`: `A x ∈ linear.range` exactly when `singular x = 0`.
- `apply_eq_zero_iff`: `A x = 0` exactly when `x ∈ linear.ker ∧ singular x = 0`.
- `singular_eq_zero_of_cokernel_eq_bot` and `singular_eq_zero_of_ker_eq_bot`: the singular part
  vanishes when the cokernel is trivial, and when the kernel is trivial, because then `coimage`
  is everything.
- `hasGeneralizedInverse_linear` (Banach spaces).
- `kuranishiMap A : A.linear.ker → A.cokernel`: the singular part on the kernel, as a map into
  the cokernel. On `source`, the zeros of `A` are the zeros of `kuranishiMap`.

**Immersion and submersion forms** (Banach spaces). These are the bridge from normal forms to
Mathlib's chart-based immersions and submersions: their equations are exactly the chart
equations of `ImmersionAtProp` and `SubmersionAtProp`. Layer 4 uses them for every map with
normal-form charts.

- `immersionEquiv A h : (E × A.cokernel) ≃L[𝕜] F` for `h : A.linear.ker = ⊥`, with
  `immersionEquiv_apply`: `(u, q) ↦ A.linear u + q`. Its bijectivity is `ker_coprod_subtypeL`
  (using `h`) and `range_coprod_subtypeL`.
- `eqOn_immersionEquiv`: `EqOn A (A.immersionEquiv h ∘ (·, 0)) A.source`.
- `submersionEquiv A h : E ≃L[𝕜] F × A.linear.ker` for `h : A.cokernel = ⊥`, with
  `submersionEquiv_apply`: `u ↦ (A.linear u, pr_ker u)`, the projection onto the kernel along
  `coimage`. Its bijectivity is `ker_prod_projectionOntoL` and `range_prod_projectionOntoL`
  (using `h`).
- `eqOn_submersionEquiv`: `EqOn A (Prod.fst ∘ A.submersionEquiv h) A.source`.

Source: [DR, Definition 3.1, (3.2), Proposition 3.3(1) and (2)].

*Route.* Direct from the fields. `apply_eq_zero_iff` uses that `linear x ∈ range` and
`singular x ∈ cokernel` lie in complementary subspaces, and that `linear x = 0` means
`x ∈ ker`.

For the immersion and submersion forms, both maps, `A.linear.coprod A.cokernel.subtypeL` and
`A.linear.prod pr_ker`, are continuous linear bijections between Banach spaces (`cokernel` and
`ker` are closed), so Mathlib's `ContinuousLinearEquiv.ofBijective` (open mapping theorem) makes
them equivalences. `(u, q) ↦ linear u + q` is bijective because `linear` is injective and
`range ⊕ cokernel = F`. `u ↦ (linear u, pr_ker u)` is bijective because `linear` is onto and
restricts to a bijection `coimage → F`. The `eqOn` statements are these formulas together with
`singular_eq_zero_of_ker_eq_bot` and `singular_eq_zero_of_cokernel_eq_bot`.

**Checks.**

- `x ↦ x²` on `ℝ` is an abstract normal form with `linear = 0`, `coimage = ⊥`, `cokernel = ⊤`
  and singular part `x²`. Its zero set is `{0}`.
- `x ↦ (x, x²)` on `ℝ` is not an abstract normal form for its derivative `x ↦ (x, 0)`. The
  kernel is `⊥`, so `coimage = ℝ`, and the cokernel component `x²` does not vanish on it.
- For `linear = (x ↦ (x, 0)) : ℝ → ℝ²` with `cokernel = {0} × ℝ`, `immersionEquiv` is the
  identity of `ℝ × ℝ` up to the identification of `{0} × ℝ` with `ℝ`.

### 2.2 The Lyapunov–Schmidt chart

**Definitions.** Let `E` be complete, `hf : HasStrictFDerivAt f T a` with `T` having a
generalized inverse, and `C`, `Q` closed complements of `T.ker` and `T.range`.

- `lyapunovSchmidtMap f a hT hC hQ x` is
  `pr_ker (x − a) + (coreEquiv hT hC).symm (pr_range (f x − f a))`.
- `lyapunovSchmidtChart hf hT hC hQ : OpenPartialHomeomorph E E` is the local homeomorphism with
  forward map `lyapunovSchmidtMap`, from Mathlib's `HasStrictFDerivAt.toOpenPartialHomeomorph`.
  Its `.symm` is the local inverse.

**Theorems.**

- `hasStrictFDerivAt_lyapunovSchmidtMap`: the derivative of the map at `a` is the identity.
- The chart has `a` in its source and sends `a` to `0`.
- `projectionL_range_apply_lyapunovSchmidtChart_symm`: for `y` in its target,
  `pr_range (f (φ.symm y) − f a) = T y`. This is the *one-sided normal form*: in the new
  coordinates only the cokernel component of `f` is nonlinear.
- `projectionL_ker_lyapunovSchmidtChart_symm`: `pr_ker (φ.symm y − a) = pr_ker y`.
- `contDiffAt_lyapunovSchmidtChart_symm` (any nontrivially normed field, every `n : ℕ∞ω`): at a
  point `y` of the target where `f` is `C^n` at `φ.symm y`, the inverse chart is `C^n` at `y`.
- `contDiffOn_lyapunovSchmidtChart_symm`: the same on the whole target when `f` is `C^n` on the
  source.

Source: [DR, (3.6) and the comparison with Lyapunov–Schmidt reduction after Theorem 3.5], [Ch,
§1.3].

*Route.* The derivative at `a` is `pr_ker + T̂⁻¹ pr_range T = pr_ker + pr_C = 1`. Mathlib's
inverse function theorem gives the chart. Then `pr_C y = T̂⁻¹ pr_range (f x − f a)` for
`y = φ x`, and `T y = T pr_C y` gives the formula. Regularity of the inverse is Tau Ceti's
`HasStrictFDerivAt.contDiffAt_toOpenPartialHomeomorph_symm` (pointwise, any field) and
`HasStrictFDerivAt.contDiffOn_toOpenPartialHomeomorph_symm`. The Lyapunov–Schmidt map is `C^n`
wherever `f` is, since the other terms are continuous linear.

**Checks.**

- If `T` is surjective, then `Q = ⊥` and `f (φ.symm y) = f a + T y`: `f` is linear in the chart.
  Mathlib's `HasStrictFDerivAt.implicitToOpenPartialHomeomorphOfComplemented` is
  `x ↦ (f x, P (x − a))` with `P = Classical.choose hker`. For `C = P.ker`, it equals the
  Lyapunov–Schmidt chart followed by `y ↦ (f a + T y, P y)`.
- If `T = 0`, then `C = ⊥` and the chart is `x ↦ x − a`.

### 2.3 The normal form theorem on Banach spaces

**Theorem** (`exists_normalForm`). Let `E`, `F` be Banach spaces over `RCLike 𝕜`, `f` be `C^n` on
an open `U ∋ a` with `1 ≤ n`, `T = fderiv 𝕜 f a` have a generalized inverse, and `C`, `Q` be closed
complements of `T.ker`, `T.range`. Then there are:

- `κ : PartialDiffeomorph 𝓘(𝕜, E) 𝓘(𝕜, E) E E n` with `a ∈ κ.source ⊆ U`, `κ a = 0` and
  derivative `1` at `a`;
- `ρ : PartialDiffeomorph 𝓘(𝕜, F) 𝓘(𝕜, F) F F n` with `f a ∈ ρ.source`, `ρ (f a) = 0` and
  derivative `1` at `f a`;
- an abstract normal form `A` with `A.linear = T`, `A.coimage = C`, `A.cokernel = Q`,
  `MapsTo f κ.source ρ.source`, `κ.target ⊆ A.source` and `ρ ∘ f ∘ κ.symm = A` on `κ.target`.

Source: [DR, Theorem 3.5, proof].

*Route.* Let `S = generalizedInverse hT hC hQ`.

1. Let `κ` be the Lyapunov–Schmidt chart of 2.2. Shrink its target `V` to
   `V' = V ∩ pr_C⁻¹(V)`, which is open, contains `0` and is stable under `pr_C`. Put
   `g y = f (κ.symm y) − f a` on `V'`. By 2.2, `pr_range (g y) = T y`.
2. Define the target chart by `ρ z = w − pr_Q (g (S w))` with `w = z − f a`, on the open set where
   `S w ∈ V'`.
   - `ρ` is a shear along `Q`: `S` kills `Q`, so `S w` depends only on `pr_range w`, which `ρ`
     preserves. Its inverse is therefore explicit, `w ↦ f a + w + pr_Q (g (S w))`, and no inverse
     function theorem is needed.
   - Its derivative at `f a` is `1 − pr_Q T S = 1`, because `T S` is the projection onto the range.
3. For `y ∈ V'`, `S (g y) = S T y = pr_C y` by `generalizedInverse_spec`. Hence
   `ρ (f (κ.symm y)) = T y + s y` with `s y = pr_Q (g y − g (pr_C y))`. The function `s` is `C^n`,
   is `Q`-valued, vanishes on `C`, and has derivative `pr_Q (T − T pr_C) = pr_Q T pr_ker = 0` at
   `0`.

Package `κ` and `ρ` with Tau Ceti's `TauCeti.PartialDiffeomorph.ofOpenPartialHomeomorph` and
`PartialDiffeomorph.restrOpen`.

**Checks.**

- For `f x = (x, x²)` on `ℝ`, `a = 0`, `C = ℝ` and `Q = {0} × ℝ`, the route gives `κ = id` and
  `ρ (y₁, y₂) = (y₁, y₂ − y₁²)`, and `ρ ∘ f = (x, 0)` has zero singular part.
- The identity target chart cannot work in that example: with `ρ = id`, the cokernel component of
  `f ∘ κ⁻¹` is `κ⁻¹(y)²`, which is nonzero on the coimage `ℝ` for `y ≠ 0`. So the target chart
  must be deformed. The versions in [AMR, Theorem 2.5.14] and [MO, Theorem 5.1.8] keep it fixed,
  and do not give `s = 0` on the coimage [DR, Remarks 3.6(1)].
- `x ↦ x³` at `0` is its own normal form, with `T = 0` and `s = x³`. At `a ≠ 0` the derivative is
  invertible and the normal form is linear.

### 2.4 The Fredholm normal form as a special case

**Theorem** (refactor of `TauCeti.Analysis.Fredholm.NormalForm.Basic`). Re-prove every theorem
of that file from 2.2, keeping its statements unchanged, so that the files built on it
(`NormalForm.Equivariant`, `NormalForm.Determinant` and `SardSmale`) are untouched. Redefine
`ContinuousLinearMap.FredholmPackage.normalFormOpenPartialHomeomorph` as
`lyapunovSchmidtChart` for the complements the package fixes (`C = decDom.X₁` of the kernel
`decDom.X₀`, and `Q = decCodom.X₀` of the range `decCodom.X₁`), followed by the affine
isomorphism `y ↦ (decCodom.proj (f a) + T y, pr_ker y)` onto `decCodom.X₁ × decDom.X₀`.
`obstructionMap` is then the cokernel component of `f` in these coordinates. Also add
`FredholmPackage.normalFormMap_eq`, which expresses `normalFormMap f a` as that affine
isomorphism composed with `lyapunovSchmidtMap`.

The aim is a single construction. The file's statements are kept as they are because
`TauCeti.Analysis.Fredholm.SardSmale` and HeegaardFloer F0.0 consume them:
`apply_normalFormOpenPartialHomeomorph_symm`, `hasStrictFDerivAt_obstructionMap_self`,
`contDiffAt_obstructionMap_self`, `contDiffAt_obstructionSlice_self` and the rest.

Source: [DR, Remark 3.4], [Sm], [MS, Appendix A].

*Route.* `FredholmPackage.hasGeneralizedInverse` (1.4) works over the same fields as the file.
Mathlib's `FredholmPackage.ker_eq` and `FredholmPackage.range_eq` identify the package's
subspaces with the kernel and the range. With these complements, `normalFormMap` is the affine
isomorphism above composed with `lyapunovSchmidtMap`, and the existing lemmas follow from 2.2. The
pointwise `contDiffAt_*_self` lemmas, for every `n`, follow from
`contDiffAt_lyapunovSchmidtChart_symm`.

### Dependencies

Layer 1. Mathlib's `HasStrictFDerivAt.toOpenPartialHomeomorph`, `PartialDiffeomorph` and
`ContinuousLinearEquiv.ofBijective`; Tau Ceti's inverse-regularity lemmas
`HasStrictFDerivAt.contDiffAt_toOpenPartialHomeomorph_symm`,
`HasStrictFDerivAt.contDiffOn_toOpenPartialHomeomorph_symm` and
`TauCeti.ContDiffOn.exists_openPartialHomeomorph`,
`TauCeti.PartialDiffeomorph.ofOpenPartialHomeomorph` and `PartialDiffeomorph.restrOpen`.

## Layer 3: the normal form on Banach manifolds

### 3.1 Normal-form charts

**Definition** (`NormalFormAt I J n f x`). The structure has these fields:

- charts `domChart : PartialDiffeomorph I 𝓘(𝕜, E) M E n` with `x` in its source and
  `domChart x = 0`, and `codChart : PartialDiffeomorph J 𝓘(𝕜, E') N E' n` with
  `codChart (f x) = 0`;
- `MapsTo f domChart.source codChart.source`;
- an `AbstractNormalForm 𝕜 E E' n` called `normalForm`, with
  `domChart.target ⊆ normalForm.source`;
- `codChart ∘ f ∘ domChart.symm = normalForm` on `domChart.target`.

`HasNormalFormAt I J n f x` is `Nonempty (NormalFormAt I J n f x)`.

**Further definitions.**

- `OpenPartialHomeomorph.centredPartialDiffeomorph e he x`, for a chart
  `he : e ∈ IsManifold.maximalAtlas I n M` on a boundaryless model: the partial diffeomorphism
  `y ↦ e.extend I y − e.extend I x` (`centredPartialDiffeomorph_apply`) with source `e.source`
  (`centredPartialDiffeomorph_source`). It sends `x` to `0`, and is the converse of
  `exists_maximalAtlas_extend_eq`. Tau Ceti's `TauCeti.extChartPartialDiffeomorph` is the case of
  the preferred chart, uncentred.
- `NormalFormAt.restr h U hU hxU`: the same charts with `domChart` restricted to an open `U ∋ x`
  by `PartialDiffeomorph.restrOpen`.
- `NormalFormAt.congr h hfg`: for `hfg : f =ᶠ[𝓝 x] g`, normal-form charts of `g`, with `domChart`
  restricted to the interior of `{y | f y = g y}`.

**Theorems.**

- `PartialDiffeomorph.exists_maximalAtlas_extend_eq`: on a boundaryless model, every
  `e : PartialDiffeomorph I 𝓘(𝕜, E) M E n` is the extension of a chart of
  `IsManifold.maximalAtlas I n M`, namely `I.symm ∘ e`. It applies to `domChart` and
  `codChart`.
- `NormalFormAt.exists_maximalAtlas_eqOn`: there are charts `φ ∈ IsManifold.maximalAtlas I n M`
  and `ψ ∈ IsManifold.maximalAtlas J n N` with `φ.extend I = domChart` and
  `ψ.extend J = codChart` as partial equivalences, `x ∈ φ.source`,
  `MapsTo f φ.source ψ.source`, and `(ψ.extend J) ∘ f ∘ (φ.extend I).symm = normalForm` on
  `(φ.extend I).target`. This is the input of Mathlib's chart-based constructors
  `IsImmersionAtOfComplement.mk_of_charts` and `IsSubmersionAtOfComplement.mk_of_charts`.
- `NormalFormAt.mfderiv_eq` (`1 ≤ n`): at every `y ∈ domChart.source`, the chain rule
  identity `D codChart (f y) ∘L mfderiv I J f y = D normalForm (domChart y) ∘L D domChart y`,
  with `D` for `mfderiv` and `fderiv`. The chart derivatives are invertible, and at `y = x` the
  derivative of `normalForm` is `normalForm.linear` (2.1).
- `NormalFormAt.hasGeneralizedInverse_mfderiv`.
- `hasNormalFormAt_congr`: maps that agree near `x` have normal-form charts at `x` together.

Source: [DR, Definition 3.2 and the paragraph after it].

*Route.*

- `exists_maximalAtlas_extend_eq`: Mathlib's
  `OpenPartialHomeomorph.mem_maximalAtlas_of_contMDiffOn`, with `I` a homeomorphism `H ≃ E`
  (`ModelWithCorners.toHomeomorph`).
- `exists_maximalAtlas_eqOn`: `φ = I.symm ∘ domChart` and `ψ = J.symm ∘ codChart` from
  `exists_maximalAtlas_extend_eq`; the equation is the field `eqOn`.
- `centredPartialDiffeomorph`: Mathlib's `contMDiffOn_of_mem_maximalAtlas` and
  `contMDiffOn_symm_of_mem_maximalAtlas`, composed with a translation.
- `mfderiv_eq`: the chain rule on `codChart ∘ f = normalForm ∘ domChart` on `domChart.source`. The
  chart derivatives are invertible because charts of the maximal atlas have invertible derivatives
  (Mathlib `isInvertible_mfderiv_extend`).
- `hasGeneralizedInverse_mfderiv`: `mfderiv_eq`, 2.1 and 1.1.

**Checks.**

- The identity of `M` has normal-form charts with `linear = 1` and singular part `0`.
- A constant map has normal-form charts with `linear = 0`, `coimage = ⊥`, `cokernel = ⊤` and
  singular part `0`.

### 3.2 The normal form theorem

**Theorem** (`ContMDiffOn.hasNormalFormAt_iff`). Let `f` be `C^n` on an open `s ∋ x`,
`1 ≤ n`, between boundaryless Banach manifolds over `RCLike 𝕜`. Then
`HasNormalFormAt I J n f x ↔ (mfderiv I J f x).HasGeneralizedInverse`.

**Theorem** (`ContMDiffOn.exists_normalFormAt`). If moreover `mfderiv I J f x` has a generalized
inverse and `C`, `Q` are closed complements of its kernel and range, there are normal-form charts
`h` such that:

- the derivatives of `h.domChart` at `x` and of `h.codChart` at `f x` are the identity;
- `h.normalForm.linear = mfderiv I J f x`;
- `h.normalForm.coimage = C` and `h.normalForm.cokernel = Q`.

Source: [DR, Theorem 3.5].

*Route.* The forward direction is 3.1. For the converse:

1. Read `f` in the preferred extended charts. On a boundaryless model they are the partial
   diffeomorphisms `TauCeti.extChartPartialDiffeomorph`.
2. `writtenInExtChartAt I J x f` is `C^n` on an open neighbourhood of `extChartAt I x x`. Its
   `fderiv` there is `mfderiv I J f x`, by `mfderiv_abuse` and `I.range_eq_univ`, as in the proof
   of Tau Ceti's `ContMDiffOn.isImmersionAt_of_hasLeftInverse_mfderiv`.
3. Apply 2.3 at `a = extChartAt I x x` with the given complements.
4. Compose with `PartialDiffeomorph.trans`, after restricting with `PartialDiffeomorph.restrOpen`.
   The preferred extended chart has derivative `1` at its base point
   (Mathlib `mfderiv_extChartAt_self`), so the chart derivatives are the identity.

### 3.3 Finite-dimensional source or target

**Theorem** (`ContMDiffOn.hasNormalFormAt_of_finiteDimensional`). If `E` or `E'` is
finite-dimensional, every `C^n` map, `1 ≤ n`, has normal-form charts at every point of its
domain.

Source: [DR, Theorem 3.5 with Lemma 2.2 (the case `P = {0}`)], and [DR, Theorem 3.7, second
sentence] for a finite-dimensional target.

*Route.* 3.2 and 1.4.

### Dependencies

Layers 1–2. Mathlib's maximal atlases, `mfderiv`, `extChartAt`, `PartialDiffeomorph.trans`;
Tau Ceti's `TauCeti.extChartPartialDiffeomorph` and `PartialDiffeomorph.restrOpen`.

## Layer 4: submersions, immersions and constant rank

Every theorem of this layer is derived from 3.2, from the charts of
`NormalFormAt.exists_maximalAtlas_eqOn` (3.1) and from the immersion and submersion forms of 2.1.
None of them constructs charts of its own.

### 4.1 Immersions

**Theorems.**

- `ContMDiffOn.isImmersionAtOfComplement_iff`: `IsImmersionAtOfComplement F I J n f x` holds
  exactly when `mfderiv I J f x` has a left inverse and `F` is isomorphic to a closed complement
  of its range.
- `ContMDiff.isImmersionOfComplement_iff`: the global form, for every `x`.

**Refactor.** Re-prove Tau Ceti's `ContDiffOn.isImmersionAt_of_hasLeftInverse` from 2.3, read
as normal-form charts on the model spaces, and the immersion form of 2.1. That replaces the
separate construction in `TauCeti/Geometry/Manifold/Immersion/Differential.lean`, which adds a
complement to the source and applies the inverse function theorem. Keep all statements of that
file unchanged, including `ContMDiffOn.isImmersionAt_of_hasLeftInverse_mfderiv` and its `_iff_`
forms.

Source: [DR, Proposition 3.3(2), Remarks 3.6(2)], [AMR, Theorem 2.5.12], [La, Chapter II].
For comparison, [Gl, Theorem H] allows a locally convex target, but for a Banach domain it asks
for `C^r` with `r ≥ 2`.

*Route.*

- Normal-form charts `h` with `h.normalForm.linear.ker = ⊥` give
  `IsImmersionAtOfComplement h.normalForm.cokernel I J n f x`: apply Mathlib's
  `IsImmersionAtOfComplement.mk_of_charts` to the charts of `exists_maximalAtlas_eqOn` (3.1),
  with `equiv := immersionEquiv` and the chart equation `eqOn_immersionEquiv` (2.1).
- The `_iff` statements combine this with 3.2 (choosing `Q` as the complement), 1.2, Mathlib's
  `IsImmersionAtOfComplement.congr_F` to replace the complement by an isomorphic space, and the
  forward direction `Manifold.IsImmersionAt.isDiffImmersionAt` of Mathlib.

**Checks.**

- The operator `D` of 1.2 is a `C^∞` map `ℓ² → ℓ²` with injective derivative at every point. It
  is not an immersion at `0`, because an immersion has a split derivative (Mathlib
  `IsImmersionAt.isDiffImmersionAt`). This rules out the plausible hypothesis "injective
  derivative".
- The unilateral shift `R` is an immersion with complement `span {e₀}`.

### 4.2 Submersions

**Theorems.**

- The submersion theorem on Banach spaces, `ContDiffOn.isSubmersionAt_of_hasRightInverse`, with
  `ContDiffOn.isSubmersionAt_iff_hasRightInverse` and
  `ContDiffOn.isSubmersionAt_iff_surjective_fderiv` for a finite-dimensional target. These are
  the companions of Tau Ceti's Euclidean immersion theorems.
- On manifolds, `ContMDiffOn.isSubmersionAt_of_hasRightInverse_mfderiv`,
  `ContMDiffOn.isSubmersionAt_iff_hasRightInverse_mfderiv`,
  `ContMDiffOn.isSubmersionAt_iff_surjective_mfderiv` for a finite-dimensional target model, and
  `ContMDiffOn.isSubmersionAtOfComplement_iff`: `F` is isomorphic to `ker (mfderiv I J f x)`.
- `ContMDiff.isSubmersionOfComplement_iff`: the global form.

With a finite-dimensional source, the submersion theorem is Tau Ceti's
`ContMDiffOn.isSubmersionAtOfComplement_of_surjective_mfderiv`, with
`TauCeti.isSubmersionAt_iff_split_mfderiv` and, on model spaces,
`ContDiffOn.isSubmersionAt_of_surjective_fderiv`. 4.2 drops the finite-dimensional source, and
the finite-dimensional target outside the `_surjective_` forms.

Source: [DR, Proposition 3.3(1)], [AMR, §2.5], [La, Chapter II]. For comparison,
[Gl, Theorem A] allows a locally convex domain, but for a Banach target it asks for `C^r` with
`r ≥ 2`.

*Route.*

- Normal-form charts `h` with `h.normalForm.cokernel = ⊥` give
  `IsSubmersionAtOfComplement h.normalForm.linear.ker I J n f x`: apply Mathlib's
  `IsSubmersionAtOfComplement.mk_of_charts` to the charts of `exists_maximalAtlas_eqOn` (3.1),
  with `equiv := submersionEquiv` and the chart equation `eqOn_submersionEquiv` (2.1).
- The converse directions use Tau Ceti's `Manifold.IsSubmersionAt.hasRightInverse_mfderiv` and
  `Manifold.IsSubmersionAtOfComplement.hasRightInverse_mfderiv`, and Mathlib's
  `IsSubmersionAtOfComplement.congr_F` to replace the complement by an isomorphic space.
- The global form uses Tau Ceti's `Manifold.isSubmersionOfComplement_iff`.
- In finite-dimensional targets, surjectivity gives a right inverse by Mathlib
  `ContinuousLinearMap.HasRightInverse.of_surjective_of_finiteDimensional`.

**Checks.**

- `(x, y) ↦ x` on `ℝ²` is a submersion with complement `ℝ`; it is not an immersion.
- `x ↦ ‖x‖²` on a real Hilbert space `H` is a submersion at every `x ≠ 0`: the derivative
  `2⟪x, ·⟫` is surjective with kernel `xᗮ`, which is closed and complemented. It is not a
  submersion at `0`.
- With invertible derivative, kernel and cokernel are trivial, so the singular part vanishes
  (2.1) and `f = codChart⁻¹ ∘ linear ∘ domChart` near `x`. This recovers Tau Ceti's
  `TauCeti.isLocalDiffeomorphAt_of_mfderiv_eq` on boundaryless models.

### 4.3 Subimmersions and the constant rank theorem

**Definitions.**

- `SubimmersionAtProp I J M N f φ ψ` says that `f` reads, in the charts `φ` and `ψ`, as a
  continuous linear map with a generalized inverse on `(φ.extend I).target`.
- `IsSubimmersionAt I J n f x := LiftSourceTargetPropertyAt I J n f x (SubimmersionAtProp I J M N)`.

The chart framework is that of Mathlib's `IsImmersionAt`. [DR, the paragraph after Definition
3.2] calls a map a subimmersion when it is locally equivalent to a linear map; `SubimmersionAtProp`
adds that this linear map has a generalized inverse. The addition is needed for
`isSubimmersionAt_iff_exists_normalFormAt`, as the operator `D` of 1.2 shows (Checks).

**Theorems.**

- `isSubimmersionAt_iff_exists_normalFormAt`: `f` is a subimmersion at `x` exactly when it has
  normal-form charts whose singular part vanishes.
- `isLocalSourceTargetProperty_subimmersionAtProp`: `SubimmersionAtProp` satisfies Mathlib's
  `Manifold.IsLocalSourceTargetProperty`, which gives the restriction API of
  `LiftSourceTargetPropertyAt`.
- `IsImmersionAt.isSubimmersionAt`, `IsSubmersionAt.isSubimmersionAt`.
- `isSubimmersionAt_const`.
- `IsSubimmersionAt.eventually`: subimmersions at `x` are subimmersions near `x`.
- `IsSubimmersionAt.hasGeneralizedInverse_mfderiv`.
- `IsSubimmersionAt.eventually_rank_eq`: the rank of the derivative is locally constant, as a
  cardinal.
- The **constant rank theorem** `ContMDiffOn.isSubimmersionAt_of_eventually_rank_eq`: if
  `Module.rank 𝕜 (mfderiv I J f y).range = r` for some `r : ℕ` and all `y` near `x`, then `f` is
  a subimmersion at `x`.
- `ContMDiffOn.isSubimmersionAt_iff_eventually_rank_eq`: at a point of finite rank, being a
  subimmersion is local constancy of the rank.

Tau Ceti has the constant rank theorem in two cases: for `C^n` maps out of a finite-dimensional
manifold over `ℝ` or `ℂ` (`ContMDiffOn.exists_openPartialHomeomorph_comp_eq_mfderiv_comp`), and
for analytic maps into a finite-dimensional manifold over a complete field of characteristic zero
(`ContMDiffOn.exists_openPartialHomeomorph_comp_eq_mfderiv_comp_of_omega`). Both give charts in
which `f` is its derivative at `x`. Over `ℝ` and `ℂ`, 4.3 extends them to Banach manifolds on both
sides, for a derivative of finite rank. The rank is `Module.rank` rather than Tau Ceti's
`TauCeti.mfderivRank`. The latter is a `finrank`, which is also `0` when the range is
infinite-dimensional, so it cannot express the hypothesis at rank `0`.

Source: [DR, the paragraph after Definition 3.2, Proposition 3.3(3) and its proof]. For
comparison, [Gl, Theorem F] is the constant rank theorem for a locally convex domain and a
finite-dimensional target.

*Route* (constant rank).

1. Finite rank gives `mfderiv I J f x` a generalized inverse (1.4). Take normal-form charts from
   3.2.
2. In them, for `v₁ ∈ ker` and `v₂ ∈ coimage`,
   `D A(y)(v₁ + v₂) = T v₂ + D s(y)(v₁ + v₂)`, where `T v₂ ∈ range` and `D s(y)(…) ∈ cokernel`.
   So the projection of the range of `D A(y)` onto the range of `T` is onto, and the rank of
   `D A(y)` is at least `rank T`.
3. By `NormalFormAt.mfderiv_eq` at `domChart.symm y` (3.1), the rank of `D A(y)` equals the rank of
   `mfderiv I J f` at `domChart.symm y`, which is `rank T` for `y` near `0`. A finite-dimensional
   space with a surjection onto a space of the same finite dimension maps isomorphically, so the
   range of `D A(y)` is a graph over the range of `T`. Hence `D s(y)(v₁) = 0` for `v₁ ∈ ker`.
4. Take a convex neighbourhood `B'` of `0` that is stable under `pr_C`, for instance
   `B ∩ pr_C⁻¹(B)` for a small ball `B`. For `y ∈ B'` the segment from `pr_C y` to `y` lies in
   `B'` and has direction `pr_ker y`, so the mean value theorem gives `s y = s (pr_C y) = 0`.
5. `isSubimmersionAt_iff_exists_normalFormAt` concludes, after shrinking `domChart` to `B'`.

The converse `eventually_rank_eq` conjugates the linear chart representative by chart
derivatives, as in `NormalFormAt.mfderiv_eq`. In `isSubimmersionAt_iff_exists_normalFormAt`, the
direction from normal form to subimmersion takes the charts of `exists_maximalAtlas_eqOn` (3.1):
with vanishing singular part the chart representative is `linear`, which has a generalized
inverse by `hasGeneralizedInverse_linear` (2.1). The converse direction centres the charts with
`centredPartialDiffeomorph`; a linear map stays linear under the translations.

**Checks.**

- `x ↦ x³` on `ℝ` has rank `0` at `0` and rank `1` nearby. It is not a subimmersion at `0`,
  although it has normal-form charts there (3.3).
- `x ↦ x²` at `0` likewise: finite rank alone, without local constancy, is not enough.
- `(x, y) ↦ (x, 0)` on `ℝ²` is a subimmersion of rank `1` at every point, and neither an
  immersion nor a submersion.
- A constant map is a subimmersion of rank `0`.
- The operator `D` of 1.2, read in the identity charts of `ℓ²`, is a linear map, so it is a
  subimmersion in the sense of [DR]. It is not one here: it has no generalized inverse, hence no
  normal-form charts (3.2).

### Dependencies

Layer 3. Mathlib's `IsImmersionAt`, `IsSubmersionAt` and their complement forms,
`LiftSourceTargetPropertyAt`, `IsImmersionAtOfComplement.mk_of_charts`,
`IsSubmersionAtOfComplement.mk_of_charts`,
`IsImmersionAt.isDiffImmersionAt`, `HasRightInverse.of_surjective_of_finiteDimensional`; Tau
Ceti's submersion and immersion API in `TauCeti/Geometry/Manifold/Submersion.lean` and
`TauCeti/Geometry/Manifold/Immersion/Differential.lean`.

## Layer 5: level sets, Kuranishi models and transversality

### 5.1 Level sets

**Theorems.**

- `NormalFormAt.isSliceChart_preimage`: `h.domChart` is a slice chart of `f⁻¹ {f x}` onto the
  zero set `{y ∈ normalForm.linear.ker | normalForm.singular y = 0}` of the Kuranishi map.
- The local regular value theorem `ContMDiffOn.exists_isSliceChart_preimage`: if
  `mfderiv I J f x` has a right inverse, a `C^n` chart centred at `x` is a slice chart of
  `f⁻¹ {f x}` onto `ker (mfderiv I J f x)`. It is a variant of the Banach split-regular-level
  theorem that LieGroupoidsPoisson G5.2 owns (see Scope and ownership): it is stated on manifolds
  with a centred `PartialDiffeomorph` as slice chart, includes `n = ω`, and is the case `Q = ⊥`
  of 3.2.
- Finite-dimensional reduction, `ContMDiffOn.exists_normalFormAt_of_isFredholm`: if
  `mfderiv I J f x` is Fredholm, there are normal-form charts whose kernel and cokernel are
  finite-dimensional with `dim ker − dim coker = (mfderiv I J f x).toLinearMap.index` (Mathlib
  `LinearMap.index`). The Kuranishi map is then a `C^n` map between finite-dimensional spaces
  whose zero set models `f⁻¹ {f x}` near `x`.

Source: [DR, (3.2), Remark 3.4, the Lyapunov–Schmidt discussion after Theorem 3.5], [Ku].

*Route.*

- For `isSliceChart_preimage`: `codChart` is injective on its source and sends `f x` to `0`, so
  `f (domChart.symm y) = f x` exactly when `normalForm y = 0`. Then apply
  `AbstractNormalForm.apply_eq_zero_iff`.
- The local regular value theorem is `isSliceChart_preimage` for the charts of
  `ContMDiffOn.exists_normalFormAt` with `Q = ⊥`, where the singular part is zero.
- In the Fredholm case the complements are those of 1.4, and the dimensions are those of the
  kernel and of a complement of the range.

**Checks.**

- The unit sphere of a real Hilbert space `H` is the level `1` of `‖·‖²`. At each of its points
  `x` the chart is a slice chart onto `xᗮ`.
- `(x, y) ↦ x² − y²` at `0`: `T = 0`, and the zero set of the Kuranishi map is the union of the
  two diagonals, not a linear subspace.
- `x ↦ x₁²` on `ℝ³` at `0` has kernel `ℝ³`, cokernel `ℝ` and index `3 − 1 = 2`.

### 5.2 Relative normal form and transverse preimages

**Theorems.** Let `T : X →L[𝕜] Y` be a map between Banach spaces and `W.IsTopCompl Z` a
topological complement in `Y`. The *transverse component of `T` relative to `Z`* is
`W.projectionOntoL Z h ∘L T`.

- `ContinuousLinearMap.ker_projectionOntoL_comp`: its kernel is `Z.comap T`.
- `ContinuousLinearMap.hasRightInverse_projectionOntoL_comp_iff`: it is a split surjection
  exactly when `T.range ⊔ Z = ⊤` and `(Z.comap T).ClosedComplemented`. This is linear
  transversality to `Z` with a split preimage.
- `ContMDiffOn.exists_relativeNormalForm`. Let `ψ : PartialDiffeomorph J 𝓘(𝕜, E') N E' n` be
  centred at `f x` and be a slice chart of `P ⊆ N` onto a closed `Z` with closed complement `W`.
  Suppose the transverse component relative to `Z` of `mfderiv I 𝓘(𝕜, E') (ψ ∘ f) x` has a
  generalized inverse. Then there are:
  - `C^n` charts `κ` centred at `x`, with derivative the identity at `x`, and `ρ` centred at
    `f x`, with `ρ` still a slice chart of `P` onto `Z`;
  - an abstract normal form `A` valued in `W` whose linear part is that transverse component;
  - a `C^n` map `g` valued in `Z`,

  such that `ρ ∘ f ∘ κ.symm = A + g` on `κ.target`.
- The transverse-preimage theorem `ContMDiffOn.exists_isSliceChart_preimage_of_transverse`: if
  that transverse component is a split surjection, a `C^n` chart centred at `x` is a slice chart
  of `f⁻¹ P` onto its kernel.

Source: [DR, Theorem 3.15, (3.31)], [La, Chapter II].

*Route.*

1. Apply 3.2 to `f̄ = pr_W ∘ ψ ∘ f` near `x`. It is `C^n` with derivative the transverse
   component. This gives `κ`, a target chart `ρ_W` of `W` and `A`.
2. Set `ρ = (ρ_W ∘ pr_W + pr_Z) ∘ ψ`, a partial diffeomorphism because its derivative at `f x`
   is that of `ψ`.
3. `ρ` is a slice chart of `P` onto `Z`: `ψ n ∈ Z` exactly when `pr_W (ψ n) = 0`, exactly when
   `ρ_W (pr_W (ψ n)) = 0`, exactly when `ρ n ∈ Z`.
4. Then `ρ ∘ f ∘ κ.symm = A + pr_Z ∘ ψ ∘ f ∘ κ.symm`.
5. For the preimage theorem, the transverse component is a split surjection, so the singular
   part of `A` vanishes (2.1). Since `ρ` flattens `P`, `κ` flattens `f⁻¹ P` onto
   `ker A.linear`.

The linear lemmas are 1.2 applied to the transverse component.

**Checks.**

- For `P = {f x}`, `Z = ⊥`, `W = ⊤` and `ψ` a centred chart, the relative normal form is 3.2,
  and the transverse-preimage theorem is the local regular value theorem of 5.1.
- For `P = N`, `Z = ⊤`, every map is transverse and `f⁻¹ P = M` is flattened onto `E`.
- `t ↦ (t, t²)` and `P = ℝ × {0}` at `t = 0`: the transverse component of the derivative is
  `0`, which is not surjective. The relative normal form still applies, with Kuranishi map
  `t ↦ t²` and `f⁻¹ P = {0}`.

### Dependencies

Layers 2–4. Tau Ceti's `TauCeti.IsSliceChart` and `TauCeti.isSliceChart_iff`; Mathlib's
`LinearMap.index` and `Submodule.comap`.

## Scope and ownership

Already in the libraries, and therefore not targets:

- Tau Ceti's continuous pseudo-inverses of operators of finite rank,
  `ContinuousLinearMap.exists_comp_comp_eq_self`, restated in 1.4.
- Tau Ceti's finite-dimensional submersion theorem (`TauCeti.IsDiffSubmersionAt`,
  `TauCeti.submersion_iff_split_mfderiv`), its constant rank theorems on manifolds
  (`ContMDiffOn.exists_openPartialHomeomorph_comp_eq_mfderiv_comp` and its analytic form
  `ContMDiffOn.exists_openPartialHomeomorph_comp_eq_mfderiv_comp_of_omega`) and the level
  manifolds of constant-rank maps (`TauCeti.constantRankFiberChartedSpace`). They come from
  LieGroupoidsPoisson G0.1 and AdicSpacesPartV §6.1. 4.2 and 4.3 extend the first two to Banach
  manifolds; 5.1 builds no level manifolds.

- Mathlib's definitions of immersions and submersions, and the forward directions:
  - an immersion has split derivative (`Manifold.IsImmersionAt.isDiffImmersionAt`, and Tau Ceti's
    `ContMDiffOn.isImmersionAt_iff_injective_mfderiv`);
  - a submersion has split derivative (Tau Ceti `Manifold.IsSubmersionAt.hasRightInverse_mfderiv`,
    `surjective_mfderiv`, and local sections `IsSubmersionAt.exists_contMDiffOn_section`).
- Mathlib's inverse function theorem on Banach spaces, its implicit function theorem with
  complemented kernel (`HasStrictFDerivAt.implicitToOpenPartialHomeomorphOfComplemented`), and Tau
  Ceti's regularity of local inverses and manifold inverse function theorem
  `TauCeti.isLocalDiffeomorphAt_of_mfderiv_eq`. This last one covers manifolds with boundary at
  interior points, and is recovered on boundaryless models in 4.2 as a Check only.
- Tau Ceti's Banach slice chart of a split regular level on model spaces,
  `HasStrictFDerivAt.exists_isSliceChart_preimage_zero`. It is the model-space case of the local
  regular value theorem of 5.1, which is derived from 3.2 instead.
- Tau Ceti's submersion theorem for real-valued functions at regular points,
  `TauCeti.IsRegularPoint.isSubmersionAtOfComplement`, with the kernel of the derivative as
  complement. It is the case of target `ℝ` of 4.2, which has a Banach target and is derived from
  3.2 instead.
- Tau Ceti's slice charts for transverse cuts on a Banach space,
  `TauCeti.exists_isSliceChart_inter_preimage_zero` and
  `TauCeti.exists_isSliceChart_inter_of_span_tangentConeAt_sup_eq_top`. They cut a slice-charted
  set by a transverse regular level set or by a second slice-charted set. 5.2 takes the preimage
  of a slice-charted set under a map between manifolds and is derived from the relative normal
  form instead.
- Tau Ceti's results on top of its Fredholm normal form: the reduction is equivariant for linear
  symmetries that preserve the splittings of the Fredholm package
  (`ContinuousLinearMap.FredholmPackage.eventually_obstructionMap_prodMap`), and it preserves
  Jacobian signs up to one sign
  (`ContinuousLinearMap.FredholmPackage.eventually_sign_det_fderiv_eq`). Their statements survive
  2.4 unchanged. The equivariant normal form of [DR, §4] is not
  treated here.
- Tau Ceti's derivative of a reduced section,
  `HasStrictFDerivAt.exists_hasStrictFDerivAt_schurComplement`: when the unknowns split into fast
  and slow variables with an invertible fast block, the implicit function theorem solves the fast
  equation and the reduced section has the Schur complement as derivative. 2.2 instead reduces
  along the kernel and range of a derivative with a generalized inverse, by a chart.
- Tau Ceti's finite-dimensional regular values (`TauCeti.IsRegularPoint`,
  `regularFiberChartedSpace`), its Fredholm level sets (`TauCeti.levelSetChartedSpace`), and the
  Sard–Smale theorem.

Rebuilt here on the normal form, with their statements kept (2.4, 4.1):

- Tau Ceti's immersion theorems in `TauCeti/Geometry/Manifold/Immersion/Differential.lean`;
- Tau Ceti's Fredholm normal form in `TauCeti/Analysis/Fredholm/NormalForm/Basic.lean`.

Owned elsewhere:

- **LieGroupoidsPoisson G0.1** owns the embedded local image of a constant-rank map and the
  smooth-subbundle API, and **AbelianSchemesAndArithmeticModuliPartII B2.10** the `C^k` and
  real-analytic coordinates and fibre API of Betti fibres, with their route through an invertible
  minor. None of them is built here.
- **LieGroupoidsPoisson G5.2** owns the Banach split-regular-level theorem for `C^k` maps,
  `1 ≤ k ≤ ∞`, proved by the inverse function theorem on a complement of the kernel with the
  level as a `C^k` graph over the kernel, and the split Banach submanifold of admissible paths
  that it gives. The local regular value theorem of 5.1 is a variant: it is stated on manifolds
  with a centred `PartialDiffeomorph` as slice chart, includes `n = ω`, and is the case `Q = ⊥`
  of 3.2. 5.1 builds no global manifold structure on level sets.
- **HeegaardFloer F0.0** owns Fredholm transversality, sharp Sard–Smale and zero manifolds of
  Fredholm sections. It consumes the Fredholm normal form whose statements 2.4 keeps.
- **DeRhamCohomologyAndDuality §5.3** owns the transversality predicate `IsTransverseAt` of two
  maps. This roadmap defines no transversality predicate and states 5.2 with slice charts.
- **AlgebraicTopology §8.13** and **TangentialBordism** own the global finite-dimensional
  transversality theorems (parametric, relative, facewise). Their local step is a case of 5.2.

Not treated here:

- the Banach-target, Banach-domain, tame Fréchet and elliptic normal forms of [DR, §3.2–3.4];
- the equivariant normal form of [DR, §4] and Kuranishi charts of [DR, §5];
- the constant rank theorem for constant infinite rank [AMR, Theorem 2.5.15];
- manifolds with boundary or corners;
- global submanifold structure on images of immersions and on level sets.

**Mathlib.** Where Mathlib has the manifold inverse function theorem or the criterion that a map
with split injective derivative is an immersion, the statements of 4.1 and the Check of 4.2 take
Mathlib's names and hypothesis shapes, and the proofs through 3.2 stay. Slice charts are Tau
Ceti's `IsSliceChart`.

## Exact supplier contracts

### From Mathlib

- **Linear algebra:**
  - `Submodule.IsTopCompl`, `Submodule.projectionL`, `Submodule.projectionOntoL`,
    `Submodule.ClosedComplemented`, `Submodule.ClosedComplemented.of_finiteDimensional`;
  - `ContinuousLinearMap.HasLeftInverse` (with `HasLeftInverse.complement`), `HasRightInverse`
    (with `HasRightInverse.of_surjective_of_finiteDimensional`), `IsInvertible`;
  - `ContinuousLinearMap.ker_closedComplemented_of_finiteDimensional_range`;
  - `ContinuousLinearMap.IsFredholm` (with the fields `isStrictMap` and `closedComplemented_ker`),
    `IsFredholm.closedComplemented_range`,
    `ContinuousLinearMap.FredholmPackage`, `FredholmPackage.ker_eq`, `FredholmPackage.range_eq`,
    `FredholmPackage.quasiInverse`, `FredholmPackage.isQuasiInverse`,
    `LinearMap.index`;
  - `Topology.IsStrictMap`, `ContinuousLinearMap.isOpenMap`, `ContinuousLinearEquiv.ofBijective`,
    `ContinuousLinearEquiv.ofContinuousLinearMap`;
  - `ContinuousLinearMap.codRestrict`, `ContinuousLinearMap.coprod`, `ContinuousLinearMap.prod`,
    `Submodule.IsTopCompl.isClosed`, `IsClosed.completeSpace_coe`;
  - `Submodule.HasOrthogonalProjection`, `Submodule.orthogonal`.
- **Calculus:** `HasStrictFDerivAt.toOpenPartialHomeomorph`, `ContDiffAt.hasStrictFDerivAt`,
  `HasStrictFDerivAt.implicitToOpenPartialHomeomorphOfComplemented`.
- **Manifolds:**
  - `PartialDiffeomorph` with `.symm`, `.trans`, `.toOpenPartialHomeomorph`;
  - `IsManifold.maximalAtlas`, `OpenPartialHomeomorph.mem_maximalAtlas_of_contMDiffOn`,
    `contMDiffOn_of_mem_maximalAtlas`, `contMDiffOn_symm_of_mem_maximalAtlas`,
    `isInvertible_mfderiv_extend`;
  - `extChartAt`, `mfderiv_extChartAt_self`, `writtenInExtChartAt`,
    `MDifferentiableAt.mfderiv_abuse`;
  - `ModelWithCorners.Boundaryless`, `ModelWithCorners.toHomeomorph`,
    `OpenPartialHomeomorph.extend`, `Homeomorph.addRight`;
  - `OpenPartialHomeomorph.contMDiffOn_extend`, `contMDiffOn_extend_symm`,
    `OpenPartialHomeomorph.isOpen_extend_target`, `OpenPartialHomeomorph.extend_target'`;
  - `LiftSourceTargetPropertyAt`, `Manifold.IsLocalSourceTargetProperty`;
  - `Manifold.IsImmersionAt`, `IsImmersionAtOfComplement` (with `.congr_F` and `.mk_of_charts`),
    `IsImmersionOfComplement`, `IsImmersionAt.isDiffImmersionAt`, `IsDiffImmersionAt`;
  - `Manifold.IsSubmersionAt`, `IsSubmersionAtOfComplement` (with `.congr_F` and `.mk_of_charts`),
    `IsSubmersionOfComplement`.

### From Tau Ceti

- **Inverse functions:** `HasStrictFDerivAt.contDiffAt_toOpenPartialHomeomorph_symm`,
  `HasStrictFDerivAt.contDiffOn_toOpenPartialHomeomorph_symm`,
  `TauCeti.ContDiffOn.exists_openPartialHomeomorph`, `TauCeti.isLocalDiffeomorphAt_of_mfderiv_eq`.
- **Partial diffeomorphisms:** `TauCeti.PartialDiffeomorph.ofOpenPartialHomeomorph`,
  `PartialDiffeomorph.restrOpen`, `TauCeti.extChartPartialDiffeomorph`,
  `TauCeti.conj_chartAt_mem_maximalAtlas`.
- **Slice charts:** `TauCeti.IsSliceChart`, `TauCeti.isSliceChart_iff`,
  `HasStrictFDerivAt.exists_isSliceChart_preimage_zero`.
- **Immersions** (statements kept, proofs replaced by 4.1):
  `ContDiffOn.isImmersionAt_of_hasLeftInverse`, `ContDiffOn.isImmersionAt_iff_hasLeftInverse`,
  `ContMDiffOn.isImmersionAt_of_hasLeftInverse_mfderiv`,
  `ContMDiffOn.isImmersionAt_iff_hasLeftInverse_mfderiv`,
  `ContMDiffOn.isImmersionAt_iff_injective_mfderiv`,
  `Manifold.IsImmersionAtOfComplement.of_writtenInExtChartAt`.
- **Submersions:** `Manifold.IsSubmersionAt.hasRightInverse_mfderiv`,
  `Manifold.IsSubmersionAtOfComplement.hasRightInverse_mfderiv`,
  `Manifold.isSubmersionOfComplement_iff`.
- **Fredholm normal form** (statements kept, construction replaced by 2.4):
  `ContinuousLinearMap.FredholmPackage.normalFormMap`,
  `ContinuousLinearMap.FredholmPackage.normalFormOpenPartialHomeomorph`, `obstructionMap`,
  `obstructionSlice`, `apply_normalFormOpenPartialHomeomorph_symm`, and the `contDiffAt_*` and
  `hasStrictFDerivAt_*` lemmas of that file.
- **Moore–Penrose inverse** (Check of 1.3): `LinearMap.moorePenroseInverse`.
- **Pseudo-inverses:** `ContinuousLinearMap.exists_comp_comp_eq_self` (1.4),
  `ContinuousLinearMap.isIdempotentElem_comp_of_comp_comp_eq_self` (1.2).

### From other roadmaps

None: this roadmap uses nothing from other roadmaps. For the roadmaps named under Scope and
ownership whose chart statements follow from results here, see that section.

## References

- [DR] T. Diez and G. Rudolph, *Normal form of equivariant maps in infinite dimensions*, Ann.
  Global Anal. Geom. (2021), doi:10.1007/s10455-021-09777-2. Sections 2 and 3.
- [AMR] J. E. Marsden, T. Ratiu and R. Abraham, *Manifolds, Tensor Analysis, and Applications*,
  3rd ed., Applied Mathematical Sciences, Springer (2002), §2.5.
- [Ch] K.-C. Chang, *Methods in Nonlinear Analysis*, Springer Monographs in Mathematics (2005),
  §1.3.
- [Gl] H. Glöckner, *Fundamentals of submersions and immersions between infinite-dimensional
  manifolds*, arXiv:1502.05795v4 (2016), Theorems A, F and H.
- [Ku] M. Kuranishi, *New proof for the existence of locally complete families of complex
  structures*, Proc. Conf. Complex Analysis (Minneapolis, 1964), Springer (1965), 142–154.
- [La] S. Lang, *Fundamentals of Differential Geometry*, Graduate Texts in Mathematics 191,
  Springer (1999), Chapter II.
- [MO] J. Margalef-Roig and E. Outerelo Domínguez, *Differential Topology*, North-Holland
  Mathematics Studies (1992), Theorem 5.1.8.
- [MS] D. McDuff and D. Salamon, *J-holomorphic Curves and Symplectic Topology*, AMS Colloquium
  Publications 52, 2nd ed. (2012), Appendix A.
- [Sm] S. Smale, *An infinite dimensional version of Sard's theorem*, Amer. J. Math. 87 (1965),
  861–866.
