# Roadmap: Tensor product algebras and knot homology

**Summary.** For a symmetrizable Kac–Moody algebra `𝔤` and a sequence `λ = (λ₁, …, λ_ℓ)` of
dominant integral weights, Webster's *tensor product algebra* `T^λ` is a graded algebra presented by
Stendhal diagrams: braid-like diagrams of black strands labelled by simple roots, carrying dots,
together with `ℓ` vertical red strands labelled `λ₁, …, λ_ℓ` from left to right, which black
strands may cross but red strands may not. Black strands interact by the KLR relations, a black
`i`-strand pays `λ_r(i)` dots to cross the `r`-th red strand and come back, and a diagram with a
black strand left of every red strand is zero. For `ℓ = 1` it is the cyclotomic KLR algebra
`R^{λ₁}`. This roadmap builds `T^λ` and its unreduced version `T̃^λ` over every commutative ring
and every choice of KLR parameters, and develops their representation theory and the link homology
built from them.

The headline theorems are these.

- *Basis and cyclotomic case.* Over every commutative ring, `T̃^λ` is free with a basis of
  straightened diagrams, and `T^{(Λ)}` is the cyclotomic quotient `R^Λ`. Over a field and for
  homogeneous parameters each weight piece of `T^λ` is finite-dimensional.
- *Categorification of tensor products.* Over a field and for homogeneous parameters, the
  categorified quantum group `𝒰(𝔤)` acts on graded `T^λ`-modules, and the graded split
  Grothendieck group is isomorphic, as a module over the integral quantum group, to the tensor
  product `V_𝒜(λ₁) ⊗ ⋯ ⊗ V_𝒜(λ_ℓ)` of integral highest weight modules over `𝒜 = ℤ[q, q⁻¹]`. The
  Euler form goes to a form characterized by invariance and restriction, standard modules go to
  pure tensors of weight vectors, and simple modules carry the tensor product crystal.
- *Standard stratification.* `T^λ` is standardly stratified, with exact standardization from
  tensor products of the factors `T^{(λ_r)}`. It is quasi-hereditary when every `λ_r` is
  minuscule. With the `𝒰`-action this makes `T^λ`-mod a *tensor product categorification*, and by
  Losev–Webster every tensor product categorification of `V(λ₁) ⊗ ⋯ ⊗ V(λ_ℓ)` is strongly
  equivariantly equivalent to it, with a unique graded lift.
- *Braiding and knot homology.* For finite-dimensional simple `𝔤`, derived tensor products with
  explicit bimodules give braiding equivalences, cup and cap functors, and for every framed
  oriented tangle with components labelled by dominant weights a functor between derived
  categories, independent of the diagram up to isomorphism. For a link the result is a bigraded
  homology, finite-dimensional in each bidegree, whose graded Euler characteristic is the
  Reshetikhin–Turaev invariant for the Snyder–Tingley ribbon structure; it is finite-dimensional
  in total when every label is minuscule.
- *Comparisons.* For `𝔤 = sl₂` and the label `ω` the homology is Khovanov homology up to regrading;
  for `sl_n` and fundamental labels it is the colored `gl(n)` foam homology; small tensor product
  algebras for `sl₂` are Morita equivalent to Koszul duals of arc algebras; for symmetric Cartan
  matrices in characteristic `0`, with Webster's parameters (and with any parameters in finite
  simply-laced type), indecomposable projectives give the canonical basis and simples the dual
  canonical basis, which are Lusztig's when `𝔤` is finite-dimensional or `ℓ = 1`.

The KLRAlgebras roadmap supplies the KLR relations, the cyclotomic quotients `R^Λ` and the
categorification `K₀(R^Λ) ≅ V_𝒜(Λ)`, which are the case `ℓ = 1`. The TwoKacMoodyAlgebras roadmap
supplies the 2-category `𝒰(𝔤)`, Rouquier's 2-representations and the Rickard complexes, and
KacMoodyPartII and QuantumEnvelopingAlgebras supply the quantum group, its integrable modules and
their crystals. StratifiedAlgebras supplies the theory of standardly stratified and quasi-hereditary
algebras, and DiagrammaticCoherence supplies framed tangles and Reshetikhin–Turaev evaluation. On
the link homology side this roadmap feeds comparisons with KhovanovHomology, KhovanovArcAlgebras and
EquivariantGlNLinkHomology.

Guide to the layers. Layer 0 fixes the decategorified targets: tensor products of integral highest
weight modules, the standard and projective vectors, the form and the canonical basis axioms.
Layer 1 presents `T̃^λ` and `T^λ` and proves the basis theorem and the cyclotomic comparison.
Layer 2 builds the `𝒰`-action, Layer 3 the Grothendieck group isomorphism, Layer 4 the standard
modules and the stratification, and Layer 5 Losev–Webster uniqueness and crystals. Layers 6–8
build the braiding, the cup and cap functors and the tangle invariants. Layer 9 compares with
Khovanov homology, arc algebras, foam homology and parabolic category `O`, and Layer 10 identifies
the canonical bases.

## Conventions

1. **Cartan datum and index set.** The Cartan datum is that of KLRAlgebras, Conventions: a
   symmetrizable generalized Cartan matrix `a : I × I → ℤ`, row convention `aᵢⱼ = ⟨αⱼ, hᵢ⟩`,
   with symmetrizer `dᵢ` (Tau Ceti `TauCeti.SymmetrizableDatum`), and `I` a type with
   decidable equality, not assumed finite. As in KLRAlgebras, statements involving the quantum
   group are proved for finite `I` and passed to arbitrary `I` through the finite subsets of `I`
   (KLRAlgebras, Conventions and §6.1); the algebras `T̃^λ(ν)`, `T^λ(ν)` only involve the colours in
   the support of `ν`. Layers 6–9 assume `I` finite and `a` of finite type, so that `𝔤` is a
   finite-dimensional simple Lie algebra.
2. **Dominant weights.** A dominant weight is a function `λ : I → ℕ`, `i ↦ λ(i) = ⟨hᵢ, λ⟩`, as in
   KLRAlgebras §6.1, identified for finite `I` with `Σᵢ λ(i)ϖᵢ` in the realization of KLRAlgebras,
   Conventions. A sequence `λ = (λ₁, …, λ_ℓ)` of dominant weights has `|λ| = λ₁ + ⋯ + λ_ℓ`. Black
   content is `ν ∈ Q⁺ = I →₀ ℕ`, of height `n`; the piece `T^λ(ν)` has weight `|λ| − ν`. Webster
   indexes the same piece as `T^λ_α` with `α = |λ| − ν`.
3. **Parameters.** KLR parameters are those of KLRAlgebras §1.1 (Tau Ceti `TauCeti.KLR.Parameters`,
   the polynomials `Qᵢⱼ` being `TauCeti.KLR.Parameters.Q`), over the base ring. Definitions and the
   basis theorem hold for all parameters; every statement that uses the grading assumes homogeneous
   parameters (`TauCeti.KLR.Parameters.IsHomogeneous`).
4. **Coefficients.** Layer 1 is over an arbitrary commutative ring `k`. From Layer 2 on, the base is
   a field `𝕜` of arbitrary characteristic, not assumed algebraically closed (Webster works over an
   arbitrary field throughout). Layer 9 states its own fields, and Layer 10 is in characteristic `0`.
5. **Stendhal words.** For `ν` of height `n` and `ℓ` red strands, a *Stendhal word* is a function
   `w : {1, …, n + ℓ} → supp(ν) ⊔ {1, …, ℓ}` taking each black colour `i` exactly `ν(i)` times and
   each red label `r` exactly once, with the red labels in increasing order from left to right.
   It is the bottom (or top) of a Stendhal diagram read left to right. Webster encodes the same
   datum as a pair `(𝐢, κ)` of the black sequence `𝐢` and the weakly increasing function
   `κ : {1, …, ℓ} → {0, …, n}` with `κ(r)` the number of black strands left of the red strand `r`
   (Webster, Def. 4.1); this roadmap uses positional words so that crossings are indexed by
   positions, as in KLRAlgebras. A word is *violating* if its first letter is black.
   A *divided-power Stendhal word* is a finite sequence of red labels `1, …, ℓ`, each once and in
   increasing order, and black letters `i^(m)` with `m ≥ 1`, in which `i` occurs with total
   multiplicity `ν(i)` (Webster's Stendhal triples "possibly with divided powers", Def. 4.13 and
   Def. 4.34). Its *expansion* is the Stendhal word obtained by replacing each `i^(m)` by `m`
   consecutive letters `i`; a Stendhal word is the divided-power word with every `m = 1`. A
   divided-power word is violating if its first letter is black.
6. **Diagrams and composition.** Composition is written algebraically and `ab` is `a` stacked above
   `b`, as in KLRAlgebras. `σ_p` is the crossing of the strands in positions `p`, `p + 1`, and
   `σ_p e(w) = e(s_p w) σ_p`.
7. **Grading, shifts and the quantum parameter.** The conventions of KLRAlgebras, Conventions:
   `M⟨1⟩_d = M_{d−1}`, `[M⟨1⟩] = q[M]`, graded dimension `gdim M = Σ_d (dim M_d) q^d`, and the
   quantum group at the parameter `v = q⁻¹` of QuantumEnvelopingAlgebras, so that one QEA instance
   serves throughout. Webster's grading shift `M(i)_d = M_{i+d}` is `M⟨−i⟩`, so his `q` is `v`: a
   formula of Webster in his `q` is read here in `v`. Webster's quantum group has the coproduct
   `Δ(Eᵢ) = Eᵢ ⊗ 1 + K̃ᵢ ⊗ Eᵢ`, `Δ(Fᵢ) = Fᵢ ⊗ K̃ᵢ⁻¹ + 1 ⊗ Fᵢ` and the torus relation
   `K_μEᵢK_{−μ} = q^{⟨αᵢ^∨, μ⟩}Eᵢ`; with `q` read as `v` these are the relations and the coproduct
   of QuantumEnvelopingAlgebras §§1.1–1.2. Tensor products of modules use this coproduct.
8. **Modules.** Modules are graded left modules; "projective" means finitely generated graded
   projective. Webster uses right modules: the anti-automorphism `★` of `T̃^λ` that reflects a
   diagram top to bottom (fixing every `e(w)`, `y_p`, `σ_p`, Layer 1.2) identifies them, and
   Webster's `P^κ_𝐢 = e(𝐢, κ)T^λ` corresponds to `P(w) = T^λ(ν)e(w)`. For a divided-power word `w`
   with expansion `w̄`, `e(w)` is `e(w̄)` multiplied by the divided-power idempotent `e(i^(m))` of
   KLRAlgebras Layer 3 on the `m` consecutive black strands of each letter `i^(m)` (Webster,
   Def. 4.13), and `P(w) = T^λ(ν)e(w)⟨Σ dᵢm(m − 1)/2⟩`, the sum over the black letters `i^(m)` of
   `w`, with the shift of KLRAlgebras Layer 3 for `P(i^(m))`. On Grothendieck groups the
   rightmost strand acts last, as in KLRAlgebras §6.2: `[R^Λ(ν)e(𝐢)] = F_{iₙ} ⋯ F_{i₁}[R^Λ(0)]`.
9. **The bilinear form on weights (Layers 6–9).** For finite type, `(−, −)` is the symmetric form
   on the weight lattice with `(αᵢ, αⱼ) = dᵢaᵢⱼ` and `(αᵢ, μ) = dᵢ⟨hᵢ, μ⟩`, so
   `(ϖᵢ, ϖⱼ) = dᵢ(a⁻¹)ᵢⱼ = dⱼ(a⁻¹)ⱼᵢ`, valued in `(1/D)ℤ` for `D = det a`. Webster writes it
   `⟨−, −⟩` and normalizes it so that the shortest root has `(α, α) = 2`, that is, `dᵢ = 1` for the
   short simple roots of each component; Layers 6–9 use this symmetrizer. `ρ` and
   `ρ^∨` are the half sums of positive roots and coroots, `λ* = −w₀λ`. A dominant `λ` is
   *minuscule* if every weight of `V(λ)` lies in the Weyl group orbit of `λ` (Webster §8.1). Categories in Layers 6–8
   are graded by `(1/D)ℤ` (Webster §7), and their Grothendieck groups are modules over
   `𝒜_D = ℤ[q^{1/D}, q^{−1/D}]`.
10. **Complexes.** Derived categories are Mathlib's `DerivedCategory` of the
    relevant abelian category; Webster's category `C^↑` of complexes (Webster, Def. 4.8) is the full
    subcategory of the derived category of graded modules described in Layer 4.4. Homological
    shift `[1]` is Mathlib's shift.

## Layer 0: the decategorified targets

### 0.1 Tensor products of integral highest weight modules

For finite `I` and dominant `λ₁, …, λ_ℓ`, let `V_𝒜(λ) = V_𝒜(λ₁) ⊗_𝒜 ⋯ ⊗_𝒜 V_𝒜(λ_ℓ)`, with
`V_𝒜(λ_r)` the integral form of KLRAlgebras §6.1 (KacMoodyPartII §5.2), and `V(λ)` its extension to
`ℚ(q)`; `V_𝒜(∅) = 𝒜`. It is a module over Lusztig's divided-power form through the coproduct of
QuantumEnvelopingAlgebras §1.2, graded by weight, and free over `𝒜` with each weight space of finite
rank. For arbitrary `I`, `V_𝒜,I(λ)` is the colimit over finite `J ⊆ I` of the `V_𝒜,J(λ)` along the
maps `x₁v_{λ₁} ⊗ ⋯ ⊗ x_ℓv_{λ_ℓ} ↦ x₁v_{λ₁} ⊗ ⋯ ⊗ x_ℓv_{λ_ℓ}` (`x_r ∈ f_J`), tensor products of the
injective transition maps of KLRAlgebras §6.1, which intertwine the `Eᵢ`, `Fᵢ` for `i ∈ J`. Prove
that the transition maps are well defined, injective and compatible with the divided powers.

For a divided-power Stendhal word `w` (Conventions 5) define two vectors.

- The *projective vector* `p(w)`, by induction on the length of `w` (Webster, the definition before
  Lemma 4.36): `p(∅) = 1 ∈ 𝒜`; if `w` ends in the red letter `m`, then
  `p(w) = p(w⁻) ⊗ v_{λ_m}`; if `w` ends in the black letter `i^(m)`, then `p(w) = Fᵢ^(m) p(w⁻)`,
  where `w⁻` is `w` without its last letter and the divided power `Fᵢ^(m)` acts on the tensor
  product of the modules of the red letters of `w⁻`. A violating word has `p(w) = 0`. Webster
  writes the lowering operator here as `E_{iₙ} = F_{−iₙ}` in his labelling of 1-morphisms; it
  lowers weight by `α_{iₙ}`.
- The *standard vector* `s(w) = F_{𝐢⁽¹⁾}v_{λ₁} ⊗ ⋯ ⊗ F_{𝐢⁽ℓ⁾}v_{λ_ℓ}`, where `𝐢⁽ʳ⁾` is the block of
  black letters between the red letters `r` and `r + 1` and
  `F_{(j₁^(m₁), …, j_t^(m_t))} = F_{j_t}^(m_t) ⋯ F_{j₁}^(m₁)`, for words whose first letter is red
  (Webster, the definition before Prop. 5.6).

Prove that the `s(w)` span `V_𝒜(λ)` over `𝒜`: each `V_𝒜(λ_r)` is spanned by the divided-power
monomials applied to `v_{λ_r}` (KLRAlgebras §6.1). Prove that the `p(w)` also span `V_𝒜(λ)` over
`𝒜`, by induction on `ℓ`: by the coproduct (Conventions 7), for `x ∈ V_𝒜(λ₁, …, λ_{ℓ−1})` and a
divided-power monomial `u` in the `Fᵢ`, `u(x ⊗ v_{λ_ℓ})` is `x ⊗ uv_{λ_ℓ}` plus an `𝒜`-combination
of vectors `u′x ⊗ u″v_{λ_ℓ}` with `u′`, `u″` divided-power monomials and `u″` of smaller degree in
the `Fᵢ`, so the `u(x ⊗ v_{λ_ℓ})` span `V_𝒜(λ)`. Divided powers are needed for both statements
(Checks). For `𝒜`-bases `B_r` of weight vectors of the `V_𝒜(λ_r)`, the pure tensors
`b₁ ⊗ ⋯ ⊗ b_ℓ` (`b_r ∈ B_r`) form an `𝒜`-basis of `V_𝒜(λ)`.

A divided-power word `w` has a *root function* `α_w : {0, …, ℓ} → Q⁺`, the black content of the
block of black letters right of the red letter `r` (and of the letters left of all reds for
`r = 0`); a pure tensor `b₁ ⊗ ⋯ ⊗ b_ℓ` of weight vectors has the root function `r ↦ λ_r − wt b_r`
(`r ≥ 1`), `0 ↦ 0`. Root functions are ordered by *dominance*: `α ≤ α′` iff
`Σ_{r ≤ s} α(r) ≤ Σ_{r ≤ s} α′(r)` in `Q⁺` for all `s` and the totals agree (Webster §5.1).

*Needs:* KLRAlgebras §6.1; KacMoodyPartII §§1.2, 5.2; QuantumEnvelopingAlgebras §§1.1–1.2.

**Checks.**

- `sl₂`, `λ = (ω, ω)`: the words of weight `0` are `(1, i, 2)` and `(1, 2, i)` (red labels in
  boldface omitted), with `p(1, i, 2) = Fv ⊗ v` and `p(1, 2, i) = F(v ⊗ v) = Fv ⊗ K⁻¹v + v ⊗ Fv`,
  which is `q Fv ⊗ v + v ⊗ Fv` (`K` acts on `v` by `v¹ = q⁻¹`, so `K⁻¹v = q v`); and `s(1, i, 2) = Fv ⊗ v`,
  `s(1, 2, i) = v ⊗ Fv`.
- `sl₂`, `λ = (2ω)`, black content `2α`: the only non-violating word without divided powers is
  `(1, i, i)`, with `p(1, i, i) = s(1, i, i) = F²v = [2]F^(2)v`, and `[2] = q + q⁻¹` is not a unit of
  `𝒜`; the divided-power word `(1, i^(2))` gives `p = s = F^(2)v`, a basis vector of `V_𝒜(2ω)`.

### 0.2 The form

Let `τ` be the `q ↦ q⁻¹` semilinear anti-automorphism of `U` with `τ(Eᵢ) = vᵢKᵢFᵢ`,
`τ(Fᵢ) = vᵢKᵢ⁻¹Eᵢ`, `τ(K_y) = K_{−y}` (`Kᵢ = K_{dᵢhᵢ}`): Webster's anti-automorphism (Webster,
(3.30): `τ(Eᵢ) = qᵢ⁻¹K̃_{−i}Fᵢ`, `τ(Fᵢ) = qᵢ⁻¹K̃ᵢEᵢ`, `τ(K_μ) = K_{−μ}`) conjugated by the bar
involution of `U`, as forced by the Euler form of Layer 3. Define `⟨−, −⟩_λ` on `V(λ)`,
conjugate-linear (`q ↦ q⁻¹`) in the first argument and linear in the second, as the unique family of
forms, for all sequences `λ`, such that (a) distinct weight spaces are orthogonal and
`⟨1, 1⟩_∅ = 1`; (b) `⟨ux, y⟩_λ = ⟨x, τ(u)y⟩_λ` for `u` in the divided-power form, so that
`⟨Fᵢx, y⟩_λ = qᵢ^{⟨hᵢ, μ⟩ − 1}⟨x, Eᵢy⟩_λ` for `x` of weight `μ`; (c) the embedding
`x ↦ x ⊗ v_{λ_ℓ}` of `V(λ₁, …, λ_{ℓ−1})` into `V(λ)` is isometric. This is Webster's form
(Webster, Prop. 4.33: nondegenerate, `τ`-Hermitian, and isometric under tensoring with a highest
weight vector), transcribed to the conventions above; for `ℓ = 1` it is the form `⟨−, −⟩_Λ` of
KLRAlgebras §6.2. The form is neither symmetric nor Hermitian (Check). Prove existence, uniqueness, nondegeneracy,
and that it is the form `⟨Θ⁽ˡ⁾x, y⟩` built from the `ℓ`-fold quasi-R-matrix and the factorwise
Shapovalov forms (Webster, the paragraph before Prop. 4.33; Θ from QuantumGroupsAtRootsOfUnity
§2.1 in finite type). For arbitrary `I`, prove that the transition maps of 0.1 are isometric.

*Needs:* 0.1; KLRAlgebras §6.2; QuantumGroupsAtRootsOfUnity §2.1.

**Checks.** `sl₂`, `λ = (ω, ω)`, weight `0`, `x = v ⊗ v`, so `Fx = q Fv ⊗ v + v ⊗ Fv`:
`⟨Fv ⊗ v, Fv ⊗ v⟩ = 1` by (c); `⟨Fx, Fx⟩ = q⟨x, EFx⟩ = q[2] = 1 + q²`; `⟨Fx, Fv ⊗ v⟩ = q`;
`⟨v ⊗ Fv, v ⊗ Fv⟩ = 1`, `⟨Fv ⊗ v, v ⊗ Fv⟩ = 0` and `⟨v ⊗ Fv, Fv ⊗ v⟩ = q − q⁻¹` (the last two from
(b) applied with `E` to `Fv ⊗ Fv`). The factorwise Shapovalov form gives `⟨Fx, Fx⟩ = 2` instead.

### 0.3 The bar involution and canonical bases

Define the bar involution `ψ_λ` on `V_𝒜(λ)`: the unique `q ↦ q⁻¹` semilinear map with
`ψ(u x) = ū ψ(x)` for `u` in the divided-power form and `ψ(x ⊗ v_{λ_ℓ}) = ψ(x) ⊗ v_{λ_ℓ}`, starting
from `ψ(1) = 1` on `V_𝒜(∅)` (Lusztig's `Ψ`; Webster, *Canonical bases and higher representation
theory*, proof of Prop. 7.3(3), which proves uniqueness from these two properties).

Following Webster (*Canonical bases*, Def. 1.1), a *pre-canonical structure* on `V_𝒜(λ)` is `ψ_λ`,
`⟨−, −⟩_λ` and a *standard basis* `{a_c}`, an `𝒜`-basis indexed by a partially ordered set
`(C, ≺)` with `ψ(a_c) ∈ a_c + Σ_{c′ ≺ c} 𝒜 a_{c′}`. A basis `{b_c}` is *canonical* for it
(*Canonical bases*, Def. 1.7) if each `b_c` is `ψ`-invariant, `b_c ∈ a_c + Σ_{c′ ≺ c} 𝒜 a_{c′}`,
and `⟨b_c, b_{c′}⟩_λ ∈ δ_{cc′} + q ℤ[[q]]` (Webster's `q⁻¹ℤ[[q⁻¹]]` in his variable). Prove
uniqueness of a canonical basis for a given pre-canonical structure when it exists (*Canonical
bases*, Prop. 1.10), and define the *dual canonical basis* as the basis dual to it under
`⟨−, −⟩_λ`. Two standard bases are used.

- *Pure tensors.* For finite-dimensional `𝔤`, `a_c = b₁ ⊗ ⋯ ⊗ b_ℓ` for `b_r` in Lusztig's canonical
  basis of `V_𝒜(λ_r)`, with `c′ ≺ c` when the root function (0.1) of `c′` strictly dominates that
  of `c`: Lusztig's standard basis (*Introduction to quantum groups*, 27.3.1–27.3.2), for which
  `ψ_λ` is unitriangular in this order (in the Check of Layer 10,
  `ψ(v ⊗ Fv) = v ⊗ Fv + (q − q⁻¹)Fv ⊗ v`, and `(1, i, 2) ≺ (1, 2, i)`).
- *Stringy.* `a_c = p(w_c)` for the stringy divided-power words `w_c` of Webster, Def. 5.16 (each
  black block the string parametrization of an element of the crystal of the factor, with its
  divided powers), with `c′ ≺ c` when `c′` is greater than `c` in the order of Webster, Def. 5.16
  (dominance of root functions, ties broken in the factors). Each `p(w)` is `ψ`-invariant by the
  two defining properties of `ψ`, so this is a pre-canonical structure once the `p(w_c)` are shown
  to form a basis. Layer 10 proves that they do, and that this structure is the image under `η`
  (Layer 3) of Webster's orthodox structure (*Canonical bases*, Def. 7.2, Lemma 1.6(1)).

*Needs:* 0.1, 0.2; KacMoodyPartII §3.2 (the crystals `B(λ_r)`, whose elements the string
parametrizations of the stringy structure encode), KacMoodyPartII §5.2 (the bar involution of `U`
and of the integral forms), KacMoodyPartII Layer 5 (global bases); QuantumGroupsAtRootsOfUnity
§§2.1, 6.2.

## Layer 1: the algebras

### 1.1 Presentation

Fix a commutative ring `k`, KLR parameters `P` over `k`, `ν ∈ Q⁺` of height `n` and a sequence
`λ = (λ₁, …, λ_ℓ)`. Extend `Q` to all letters by

    Q_{i, r}(u, v) = u^{λ_r(i)},   Q_{r, i}(u, v) = v^{λ_r(i)},   Q_{r, s} = 0

for a black colour `i` and red labels `r`, `s` (`pairQ` in `Suggested.lean`). Define `T̃^λ(ν)` as
the quotient (`RingQuot`) of the free `k`-algebra on the idempotents `e(w)` for Stendhal words `w`
(a finite set even for infinite `I`), the dots `y_p` (`1 ≤ p ≤ n + ℓ`) and the crossings `σ_p`
(`1 ≤ p < n + ℓ`) by the relations of KLRAlgebras §1.1 for the colour sequence of each word, with
`Q` extended as above, together with: `y_p e(w) = 0` when `w_p` is red; `σ_p e(w) = 0` when `w_p`
and `w_{p+1}` are both red; and `σ_p e(w) = e(s_p w) σ_p` only when `w_p`, `w_{p+1}` are not both red
(`s_p w` is then again a Stendhal word). Explicitly, beyond the KLR relations among black strands:

- (red dots, red crossings) as just stated;
- (dots pass red crossings) `σ_p y_{p+1} e(w) = y_p σ_p e(w)` and `y_{p+1} σ_p e(w) = σ_p y_p e(w)`
  when exactly one of `w_p`, `w_{p+1}` is red;
- (cost) `σ_p² e(w) = y_p^{λ_r(i)} e(w)` if `w_p = i` is black and `w_{p+1} = r` red, and
  `σ_p² e(w) = y_{p+1}^{λ_r(i)} e(w)` if `w_p = r` is red and `w_{p+1} = i` black (Webster, (4.2));
- (red triple correction) for `w_p = w_{p+2} = i` black and `w_{p+1} = r` red,

      (σ_{p+1}σ_pσ_{p+1} − σ_pσ_{p+1}σ_p) e(w) = Σ_{a+b = λ_r(i)−1} y_p^a y_{p+2}^b e(w),

  the KLR braid defect `(Q_{i,r}(y_{p+2}, y_{p+1}) − Q_{i,r}(y_p, y_{p+1}))/(y_{p+2} − y_p)`;
- (dumb triples) `(σ_{p+1}σ_pσ_{p+1} − σ_pσ_{p+1}σ_p) e(w) = 0` for every other triple containing
  exactly one red letter.

Define `T^λ(ν)` as the quotient of `T̃^λ(ν)` by the two-sided ideal generated by the `e(w)` with `w`
violating (Webster, Def. 4.6–4.7: the ideal of violated diagrams, which every violated diagram
generates through such an idempotent). `T̃^λ` and `T^λ` denote the direct sums over `ν`.

Webster's presentation (Def. 4.5) is stated diagrammatically, and his same-colour black crossing is
`−1` times the one of KLRAlgebras (KLRAlgebras §1.3). Prove that `σ_p e(w) ↦ −σ_p e(w)` for
`w_p = w_{p+1}` black, the identity on the other generators, is an isomorphism from Webster's algebra,
with his diagrams read by Conventions 6, to the one above, and record the comparison relation by
relation. The signs above are fixed by the polynomial representation of 1.3: same
colour crossings act by `−∂`, as in KLRAlgebras Layer 2, and a black strand crossing a red strand
from left to right multiplies by `y^{λ_r(i)}`.

*Needs:* KLRAlgebras §1.1 (relations; Tau Ceti `TauCeti.KLR.QuiverHeckeAlgebra.Rel`, whose braid
defect is `MvPolynomial.firstDividedDifference` (Tau Ceti) and whose polynomial relations are evaluated by
`TauCeti.orderedProdEval`), §1.3; Mathlib `RingQuot`, `FreeAlgebra`.

**Checks.**

- `ℓ = 0`: the only Stendhal word with no black letter is empty, so `T^∅(0) = k`, and for `ν ≠ 0`
  every word is violating, so `T^∅(ν) = 0`, matching `V_𝒜(∅) = 𝒜`.
- `ν = 0`: `T̃^λ(0) = T^λ(0) = k`, spanned by the unique word `(1, 2, …, ℓ)` of red letters.
- With the right side of the red triple correction negated, the polynomial representation of 1.3
  fails the relation: on `e(i, r, i)` the left side acts by `+Σ_{a+b=λ_r(i)−1} y_p^a y_{p+2}^b`.

### 1.2 Grading, anti-automorphism and red strand operations

- Degrees (Webster, Def. 4.4): `deg e(w) = 0`; a dot on a black `i`-strand has degree `2dᵢ`; a
  crossing of black strands `i`, `j` has degree `−dᵢaᵢⱼ`; a crossing of a black `i`-strand and the
  red strand `r` has degree `dᵢλ_r(i)`. For homogeneous parameters prove that these make `T̃^λ(ν)`
  and `T^λ(ν)` graded algebras (`DirectSum.Decomposition`).
- The anti-automorphism `★` fixing every generator (top-bottom reflection), an involution, graded.
- Adding a red strand on the right: for `λ⁻ = (λ₁, …, λ_{ℓ−1})`, the map `T^{λ⁻} → e_ℓT^λe_ℓ`
  adding the red strand `λ_ℓ` at the right, with `e_ℓ` the sum of the `e(w)` whose last letter is
  red, is an isomorphism (Webster, Prop. 4.19), and the functor `𝔍_{λ_ℓ}(M) = T^λe_ℓ ⊗_{T^{λ⁻}} M`
  with its right adjoint `N ↦ e_ℓN` (Webster, Def. 4.20).
- Splitting red strands: for `λ′ = (λ₁, …, λ_k + λ_{k+1}, …, λ_ℓ)`, the map splitting the `k`-th
  red strand into `λ_k`, `λ_{k+1}` induces isomorphisms `T̃^{λ′} ≅ e_{λ′}T̃^λe_{λ′}` and
  `T^{λ′} ≅ e_{λ′}T^λe_{λ′}`, with `e_{λ′}` the sum of the `e(w)` with the red letters `k`, `k + 1`
  adjacent (Webster, Prop. 4.21). These hold over every commutative ring once 1.3 is proved.
- The graded rank of `T̃^λ(ν)` for homogeneous parameters, read off from the basis of 1.3, whose
  elements are homogeneous.

*Needs:* 1.1 (grading, `★`); 1.3 (the two red strand isomorphisms, the graded rank).

### 1.3 The polynomial representation and the basis theorem

- The polynomial representation (Webster, Lemma 4.12): `T̃^λ(ν)` acts on
  `⊕_w k[y_p : w_p black] e(w)`, dots by multiplication, same-colour black crossings by `−∂` and
  different-colour black crossings by the factorized action of KLRAlgebras Layer 2, and a crossing
  of a black `i`-strand with the red strand `r` by relabelling the variables, multiplied by
  `y^{λ_r(i)}` on that black strand when it moves from left to right. Prove the relations hold.
- The basis theorem (Webster, Prop. 4.16, over a field). For each permutation `σ` of the positions
  fix a reduced word `ŵ(σ)`. For a Stendhal word `w`, call `σ` *admissible for `w`* if it preserves
  the relative order of the red positions of `w`, so that `w ∘ σ⁻¹` is a Stendhal word and no reduced
  word of `σ` crosses two red strands. Then the elements `σ_{ŵ(σ)} y^a e(w)`, for `w` a Stendhal
  word, `σ` admissible for `w` and `a` a monomial exponent supported on the black positions of `w`,
  form a basis of `T̃^λ(ν)`, for every commutative ring `k` and all parameters. Route: spanning
  holds over every `k` by straightening (Webster, Lemma 4.11). Linear independence holds over a
  field (Webster, Prop. 4.16 and its proof): the elements whose top and bottom words have all red
  letters first are the images of the basis of the KLR algebra under the map adding the red strands
  on the left, which is injective by the faithfulness of the polynomial representation (Webster,
  Cor. 4.15); for a linear relation among elements with arbitrary fixed top and bottom words,
  composing on both sides with the diagrams that move the red strands to the far left sends a term
  whose permutation of the black strands is Bruhat-maximal to a red-first element with extra dots,
  up to diagrams with fewer crossings (Webster, Lemma 4.17), so its coefficient vanishes. Over the
  universal parameter ring `k_C` of KLRAlgebras §1.1, a domain, independence follows from its
  fraction field, so the elements form a basis over `k_C`, and the general case follows by base
  change, the presentation commuting with base change.
- Consequences: `e(w′)T̃^λ(ν)e(w)` is free over `k[y_p : w_p black]` of rank `Πᵢ ν(i)!` when `w`
  and `w′` have the same black content.

*Needs:* 1.1; KLRAlgebras Layer 2 (factorized polynomial representation and its faithfulness,
Demazure operators, the KLR basis theorem) and KLRAlgebras §1.1 (universal ring `k_C`); Tau Ceti
`TauCeti.permCoxeterSystem` (reduced words).

**Checks.** `ν = αᵢ`, `λ = (λ₁)`: `T̃^λ(αᵢ)` has basis `y^a e(1, i)`, `y^a e(i, 1)`, `σ₁y^a e(1, i)`,
`σ₁y^a e(i, 1)` (`a ≥ 0`), and `T^λ(αᵢ) = e(1, i)T^λe(1, i) = k[y]/(y^{λ₁(i)})`: the cost relation
`σ₁²e(1, i) = y₂^{λ₁(i)}e(1, i)` factors through the violating word `(i, 1)`. This is
`R^{λ₁}(αᵢ)` (KLRAlgebras §6.2).

### 1.4 The cyclotomic case and small examples

- `T^{(Λ)}(ν) ≅ R^Λ(ν)` (Webster, Thm. 4.18), by adding a red strand on the left of a KLR diagram,
  over every commutative ring and for all parameters, graded for homogeneous parameters. Webster's
  proof (the kernel of `R → T̃^{(Λ)} → T^{(Λ)}` is the cyclotomic ideal, by induction on red-black
  crossings using the cost and red triple relations) uses only the basis of 1.3, which holds over
  every `k`.
- Finite-dimensionality of `T^λ(ν)` over a field, for homogeneous parameters, is stated and proved
  in 4.2, after Webster's Lemma 5.25.

*Needs:* 1.1–1.3; KLRAlgebras §6.2 (Tau Ceti `TauCeti.KLR.CyclotomicQuiverHeckeAlgebra`, the
quotient `R^Λ_n` on `n` strands of a finite colour set, of which `R^Λ(ν)` is the corner at the block
idempotent of `ν`, on the colours of `supp ν`).

**Checks.**

- `sl₂`, `λ = (ω, ω)` (Webster, the examples after Def. 4.7): `T^λ(0) = 𝕜`; `T^λ(α)`, on the words
  `a = (1, i, 2)` and `b = (1, 2, i)`, is five-dimensional, the basic algebra of the regular block of
  category `O` for `sl₂`. A basis is `e(a)`, `e(b)`, the two crossings `a → b`, `b → a` (degree `1`
  each) and their composite `y e(b)` on `b` (degree `2`), so `gdim T^λ(α) = 2 + 2q + q²`. The
  composite on `a` is `y e(a) = σ₁²e(a)`, which factors through the violating word `(i, 1, 2)` and
  vanishes. `T^λ(2α) ≅ Mat₃(𝕜)` as an ungraded algebra.
- `sl₃`, `λ = (ω₁, ω₂)`, weight `0` (`ν = α₁ + α₂`): `T^λ(ν)` is `19`-dimensional (Webster, the
  example after Def. 4.7, via the cellular basis of Stroppel–Webster).

## Layer 2: the action of the categorified quantum group

### 2.1 Induction and restriction

Over `𝕜` and for homogeneous parameters, define on graded `T^λ(ν)`-modules the functors

    𝔉ᵢ M = T^λ(ν + αᵢ) e(ν, i) ⊗_{T^λ(ν)} M,     𝔈ᵢ M = e(ν, i) M ⟨dᵢ(1 − ⟨hᵢ, |λ| − ν⟩)⟩,

where `e(ν, i)` is the sum of the `e(w)` whose last letter is the black letter `i` and `T^λ(ν)` acts
through the map adding a black strand on the right, with the normalization of KLRAlgebras §6.2 for
`Λ = |λ|`. Prove: `T^λ(ν + αᵢ)e(ν, i)` is projective as a right `T^λ(ν)`-module, so `𝔉ᵢ` and `𝔈ᵢ`
are exact and preserve projectives; `𝔉ᵢ P(w) = P(wi)`; `𝔈ᵢ` is right adjoint to `𝔉ᵢ` up to the
stated shift and left adjoint up to the opposite shift; and for `ℓ = 1` these are the functors of
KLRAlgebras §6.2 under 1.4. Define the divided-power functors `𝔉ᵢ^(m)`, `𝔈ᵢ^(m)` by the formulas of
KLRAlgebras §6.2 (induction from `P(i^(m))` and the corresponding restriction), with
`𝔉ᵢ^m ≅ (𝔉ᵢ^(m))^(⊕[m]ᵢ!)`, `𝔈ᵢ^m ≅ (𝔈ᵢ^(m))^(⊕[m]ᵢ!)` and `𝔉ᵢ^(m)P(w) = P(wi^(m))` for
divided-power words. Prove the compatibilities with red strands (Webster, Prop. 4.32):
`𝔍^R𝔍 = id`, `𝔍^R𝔈ᵢ𝔍 = 𝔈ᵢ`, and `𝔍^R𝔉ᵢ𝔍 ≅ 𝔉ᵢ⟨dᵢλ_ℓ(i)⟩`: the comparison map is right
multiplication by the red-black crossing, of degree `dᵢλ_ℓ(i)`. Webster writes the shift as
`(−μ^i)`, which is `⟨μ^i⟩` in Conventions 7; the degree of the crossing his proof uses supplies the
factor `dᵢ`.

*Needs:* Layer 1; KLRAlgebras §6.2.

### 2.2 The 2-representation

Layers 2 and 5 use the convention of Webster and Losev–Webster, in which the quiver Hecke
generators act on the `Fᵢ` and categorifications are highest weight. TwoKacMoodyAlgebras puts the
generators on the `Eᵢ`, with `Fᵢ` right adjoint, and places `R^Λ(β)` in weight `−Λ + β` with `Eᵢ`
acting by induction (its §4.1); its Conventions ("Translating sources") translate the `F`-convention
by `λ ↦ −λ`, `Fᵢ ↔ Eᵢ`, keeping `x`, `τ` and the adjunction data, and its §1.5 (Chevalley
involution) relates the two. Below, "`𝒰(𝔤)` acts" means a 2-representation of `𝒰(𝔤)` of
TwoKacMoodyAlgebras transported by that translation: the object `λ` of this roadmap is the object
`−λ` there, its `Fᵢ` (with the dots and crossings) is the `Eᵢ` there, and its `Eᵢ` is the right
adjoint `Fᵢ` there.

Prove that `𝒰(𝔤)` acts in this sense on `⊕_ν T^λ(ν)-gmod`,
sending the weight `|λ| − ν` to `T^λ(ν)`-gmod, `Fᵢ` and `Eᵢ` to `𝔉ᵢ` and `𝔈ᵢ`, and the dot and
crossing 2-morphisms on `Fᵢ`, `FᵢFⱼ` to right multiplication by the dot and crossing on the new
black strands (Webster, Thm. 4.31), with `y` locally nilpotent on `𝔉ᵢ`. Route (Webster §§4.5–4.6):
the double tensor product algebra `DT^λ` of diagrams with black strands of both orientations and the
red strands `λ` (Webster, Def. 4.26), the action of `𝒰` on `DT^λ`-modules (Thm. 4.28), the
isomorphism `T^λ ≅ e₋DT^λe₋` and the Morita equivalence `DT^λ ∼ T^λ` (Lemma 4.29, Thm. 4.30). For
`ℓ = 1` this is the cyclotomic 2-representation of TwoKacMoodyAlgebras §4.1 transported by that
translation and by 1.4. The action is a Rouquier 2-representation in the sense of
TwoKacMoodyAlgebras §3.1 (after the translation), the form used in Layer 5.

*Needs:* 2.1; TwoKacMoodyAlgebras Conventions, §§1.3–1.6 (the 2-category `𝒰(𝔤)`, its
Khovanov–Lauda diagrammatics, Brundan's comparison, the Chevalley involution, divided powers), §3.1
(2-representations), §3.2 (control theorems), §4.1 (the cyclotomic 2-representation).

## Layer 3: the Grothendieck group

Over `𝕜` and for homogeneous parameters, let `K₀(T^λ)` be the graded split Grothendieck group of
finitely generated graded projective modules (Tau Ceti `TauCeti.LaurentK0` of
`TauCeti.gradedFiniteProjectiveModulesExactStructure`), an `𝒜`-module, with the Euler form
`⟨[P], [P′]⟩ = gdim Hom(P, P′)`, conjugate-linear in `P`.

- `gdim Hom(P(w), P(w′)) = ⟨p(w), p(w′)⟩_λ` for divided-power words (Webster, Lemma 4.36), proved by
  induction on words with the categorified commutation relations (Webster, Lemma 4.35, from 2.2)
  and 2.1, and for divided-power words from `P(w̄) ≅ P(w)^(⊕Π[m]ᵢ!)` (the product over the letters
  `i^(m)` of `w`, `w̄` the expansion), as in KLRAlgebras Layer 3.
- `K₀(T^λ)` is free over `𝒜`, and `[P(w)] ↦ p(w)` defines an isomorphism
  `η : K₀(T^λ) ≅ V_𝒜(λ)` of modules over the divided-power form, intertwining the Euler form with
  `⟨−, −⟩_λ`, with `[𝔉ᵢ]`, `[𝔈ᵢ]` acting by `Fᵢ`, `Eᵢ` and `[𝔍_{λ_ℓ}]` by `x ↦ x ⊗ v_{λ_ℓ}`
  (Webster, Thm. 4.38). For `ℓ = 1` it is the isomorphism of KLRAlgebras §6.2. Route (Webster): the
  classes `[P(w)]` of divided-power words span `K₀(T^λ)` over `𝒜` (Lemma 4.37, by induction on
  `ℓ` and on the number of black strands right of the last red strand, using the `U_𝒜`-invariance
  of their span, which needs the divided-power functors of 2.1; the case `ℓ = 1` is KLRAlgebras
  §6.2), the Euler form matches by the
  previous item, the form `⟨−, −⟩_λ` is nondegenerate (0.2) and the `p(w)` span `V_𝒜(λ)` (0.1), so
  `[P(w)] ↦ p(w)` is a well-defined surjection onto `V_𝒜(λ)`. It is injective because, by induction
  on `ℓ`, `T^λ(ν)` has at most `rank V_𝒜(λ)_{|λ|−ν}` indecomposable projectives up to shift (Webster,
  proof of Thm. 4.38; the blocks of black strands right of the last red strand are counted by the
  indecomposable projectives of `T^{(λ_ℓ)} ≅ R^{λ_ℓ}`, 1.4 and KLRAlgebras §6.2). Without divided
  powers the classes span only a proper submodule in general: for `λ = (2ω)` and `ν = 2α`,
  `T^λ(2α) ≅ Mat₂(𝕜)`, `P(1, i, i) ≅ P⟨1⟩ ⊕ P⟨−1⟩` for the indecomposable projective
  `P = P(1, i^(2))`, and `[P(1, i, i)] = [2][P]`.
- For arbitrary `I`, the colimit statement as in KLRAlgebras §6.2.
- `K₀(T̃^λ) ≅ U^{−}_𝒜 ⊗ V_𝒜(λ)` with the actions of Webster, Prop. 4.39 (the unreduced version, with
  black strands left of all red strands allowed).

*Needs:* Layers 0–2; Tau Ceti `TauCeti.LaurentK0`, `TauCeti.gradedFiniteProjectiveModulesExactStructure`;
KLRAlgebras §§4.2, 6.2.

**Checks.** `sl₂`, `λ = (ω, ω)`, weight `0`, `a = (1, i, 2)`, `b = (1, 2, i)`: `K₀` has rank `2`;
`gdim End(P(b)) = 1 + q² = ⟨p(b), p(b)⟩_λ`, `gdim End(P(a)) = 1 = ⟨p(a), p(a)⟩_λ`, and
`gdim Hom(P(a), P(b)) = gdim Hom(P(b), P(a)) = q`, matching `⟨p(a), p(b)⟩_λ = ⟨p(b), p(a)⟩_λ = q` from
the Checks of 0.1–0.2. For `λ = (ω, ω, ω)` the weight `ω` piece has `K₀` of rank `3`, the dimension of
the weight `ω` space of `V(ω)^{⊗3}`, while `V(3ω)` has a one-dimensional weight `ω` space: `T^λ`
categorifies the tensor product, and its projective-injectives (4.3) the summand `V(3ω)`.

## Layer 4: standard modules and stratification

### 4.1 Root functions and standard modules

- Root functions of words and their dominance order are those of 0.1 (Webster §5.1).
- The *standard module* `S(w) = T̃^λ e(w)/U(w)`, with `U(w)` generated by the images of all maps
  `T̃^λe(w′) → T̃^λe(w)` with `α_{w′} > α_w` (Webster, Def. 5.1); for `α_w(0) = 0` it is a
  `T^λ`-module.
- Standardization (Webster, Prop. 5.3, Def. 5.4): the algebra map
  `R(α(0)) ⊗ T^{(λ₁)}(α(1)) ⊗ ⋯ ⊗ T^{(λ_ℓ)}(α(ℓ)) → End(S_α)` and the functor
  `𝕊^λ(M) = S_α ⊗ M` from modules over the tensor product of the factors to `T̃^λ`-modules, also for
  coarser partitions `λ = (λ⁽¹⁾; …; λ⁽ᵐ⁾)` of the sequence.
- `𝔈ᵢ𝕊(M)` and `𝔉ᵢ𝕊(M)` have filtrations with subquotients `𝕊(ₖ𝔈ᵢM)` and `𝕊(ₖ𝔉ᵢM)` with the shifts
  of Webster, Prop. 5.5 transcribed by Conventions 7; `𝕊` is exact (Webster, Prop. 5.7).
- `η[S(w)] = s(w)` (Webster, Prop. 5.6). More generally `S(w) = 𝕊(P(𝐢⁽¹⁾) ⊠ ⋯ ⊠ P(𝐢⁽ℓ⁾))` for the
  blocks `𝐢⁽ʳ⁾` of `w` (Webster, proof of Prop. 5.17, also for divided-power words), and
  `η[𝕊(P₁ ⊠ ⋯ ⊠ P_ℓ)] = η[P₁] ⊗ ⋯ ⊗ η[P_ℓ]` for projective `T^{(λ_r)}`-modules `P_r`, by exactness of
  `𝕊` and the spanning of Layer 3 for `ℓ = 1`.

*Needs:* Layers 1–3; KLRAlgebras Layer 3 (induction for `R`).

### 4.2 Simple modules and stratification

- Simple modules (Webster, Thm. 5.8): for simple `T^{(λ_r)}`-modules `L_r`, `𝕊(L₁ ⊠ ⋯ ⊠ L_ℓ)` has a
  unique simple quotient, and this is a bijection from tuples of simple modules of the factors to
  simple `T^λ`-modules, up to shift. Every simple module is absolutely irreducible and isomorphic
  to its dual `L^★` (Webster, Prop. 5.11), the dual defined with `★` and `𝕜`-linear duality.
- Standard filtrations of projectives (Webster, Prop. 5.21): `P(w)` has a filtration indexed by the
  set `Φ` of Webster §5.4 with subquotients standard modules.
- *Finite-dimensionality.* Over `𝕜` and for homogeneous parameters (Webster's standing assumption,
  §2.2, used through Prop. 5.21), `T^λ(ν)` is finite-dimensional. Route: the map `P(w) → P(w₀)`
  given by the diagram moving all red strands to the left is injective (Webster, Lemma 5.25,
  transported by `★`), so `e(w′)T^λe(w)` embeds into `e(w₀′)T^λe(w₀)`, where `w₀`, `w₀′` have all
  red letters first; by 1.2 (splitting red strands, in reverse) and 1.4, `e_0T^λe_0 ≅ R^{|λ|}` for
  the idempotent `e_0` of the words with all red letters first (Webster, Prop. 5.31), which is
  finite-dimensional (KLRAlgebras §6.2).
- `T^λ(ν)` and `T̃^λ(ν)` are standardly stratified, with standard modules the standard quotients of
  indecomposable projectives and preorder the dominance order on root functions (Webster,
  Cor. 5.22, Cor. 5.23). In the vocabulary of StratifiedAlgebras, whose preorders sit on individual
  simple labels, this is `IsPrestandardlyStratified` of its S1.2 for the preorder pulled back from
  dominance of root functions; it is not standard stratification in the sense of its S1.2 table
  unless the strata are singletons. Losev–Webster's Def. 2.1 (exact standardization left adjoint)
  holds as well: prove it (Losev–Webster, Rem. 2.2 compares the notions).
- Every standard module has a finite projective resolution (Webster, Cor. 5.24), so modules with
  standard filtrations have classes in `K₀`.
- `End(S_α) ≅ R(α(0)) ⊗ T^{(λ₁)}(α(1)) ⊗ ⋯ ⊗ T^{(λ_ℓ)}(α(ℓ))`, and the subcategories generated by
  standard modules form a semi-orthogonal decomposition of the derived category of `T̃^λ`-modules
  (Webster, Prop. 5.26).
- *Quasi-heredity for minuscule labels.* If every `λ_r` is minuscule, `T^λ(ν)` is quasi-hereditary
  (`IsQuasihereditary`, StratifiedAlgebras S2.2) and of finite global dimension (StratifiedAlgebras
  S2.3). Route (Webster, proof of Prop. 8.3): the preorder is a partial order since weight spaces of
  minuscule modules are one-dimensional, and `End(S) ≅ 𝕜` for every indecomposable standard module
  because each nonzero `T^{(λ_r)}(μ)`-mod is equivalent to the category of vector spaces when `λ_r`
  is minuscule, so `T^{(λ_r)}(μ)` is a matrix algebra over `𝕜`, not necessarily `𝕜` itself (for
  `sl₄`, `λ_r = ω₂` and black content `α₁ + α₂ + α₃` it is `Mat₂(𝕜)`, on the words `(2, 1, 3)`,
  `(2, 3, 1)` after the red letter). A Check shows the hypothesis is needed.

*Needs:* 4.1, 1.2, 1.4; KLRAlgebras §6.2; StratifiedAlgebras S1.2, S1.3, S2.2, S2.3.

**Checks.**

- `sl₂`, `λ = (ω, ω)`, weight `0`: the root functions are `α_a = (0, α, 0)` for `a = (1, i, 2)` and
  `α_b = (0, 0, α)` for `b = (1, 2, i)`, with `α_b < α_a`. So `S(a) = P(a)`, of dimension `2`, and
  `S(b)` is simple, since `U(b)` contains the images of the crossing `b → a` and of `y e(b)`; `P(b)`,
  of dimension `3`, has a standard filtration with top `S(b)` and sub `S(a)`. This is the highest
  weight structure of the regular block of `O` for `sl₂`.
- `sl₂`, `λ = (2ω)`, weight `0`: `T^λ(α) = 𝕜[y]/(y²)`, one simple module and one standard module, the
  regular module; it is standardly stratified and not quasi-hereditary (StratifiedAlgebras, Worked
  examples, the dual numbers), which is why 4.2 assumes minuscule labels for quasi-heredity.

### 4.3 Projective-injectives and the double centralizer

- The projective-injective modules are the summands of `P⁰ = ⊕ P(w)` over words with all red
  letters first, which are the summands of injective hulls of standard modules (Webster, Thm. 5.30).
- `End(P⁰) ≅ R^{|λ|}` (Webster, Prop. 5.31), `P⁰` has the double centralizer property for `T^λ` and
  `R^{|λ|}` (Webster, Cor. 5.32), and `T^λ ≅ End_{R^{|λ|}}(⊕_w y_w R^{|λ|})` for explicit elements
  `y_w` (Webster, Prop. 5.33). Hence `K₀` of the projective-injectives categorifies the summand
  `V(|λ|)` of `V(λ)` (Webster, Thm. C of the introduction).

*Needs:* 4.2; KLRAlgebras §6.2.

### 4.4 Simple modules in the Grothendieck group

Define Webster's `C^↑(T^λ)` (Def. 4.8): complexes `C^•` of finite-dimensional graded
`T^λ`-modules for which there are constants `M`, `N`, depending on the complex, with `C^i_j = 0`
whenever `i ≥ N` or `i + j ≤ M`, where `i` is the cohomological degree and `j` the internal degree
(this is unchanged by the transcription of shifts in Conventions 7, since `j` indexes the graded
pieces themselves). Such complexes are bounded above, so the functors of Layers 6–7 apply, and in
each internal degree only finitely many terms are nonzero. Prove that every simple `T^λ(ν)`-module has a projective
resolution in `C^↑` (Webster, Thm. 5.28), so its class lies in `K₀(T^λ) ⊗_𝒜 ℤ((q))`, and that the
classes of simple modules then form the basis dual to the classes of indecomposable projectives
under the Euler form.

*Needs:* 4.2, 4.3.

**Check.** `sl₂`, `λ = (2ω)`, weight `0`: the simple module `𝕜` of `𝕜[y]/(y²)` (`deg y = 2`) has the
periodic resolution `⋯ → A⟨4⟩ → A⟨2⟩ → A → 𝕜`, with `A⟨2n⟩` in cohomological degree `−n` and
internal degrees `2n`, `2n + 2`, so it lies in `C^↑` with `N = 1`, `M = −1`. Its class is
`(1 − q² + q⁴ − ⋯)[A] = [A]/(1 + q²)` in `ℤ((q))`, not in `𝒜`. The complex with `A⟨−2n⟩` in
cohomological degree `−n` for all `n ≥ 0` and zero differentials is not in `C^↑` (`i + j` is
unbounded below), and its class would not lie in `ℤ((q))`.

## Layer 5: tensor product categorifications

### 5.1 The definition and the main example

- Strongly equivariant functors between categories with Rouquier 2-representations (Losev–Webster,
  Def. 3.1; Webster, Def. 3.23): the morphisms of 2-representations of TwoKacMoodyAlgebras §3.1
  (strong transformations), in the translation of 2.2.
- *Uniqueness of simple categorifications* (Losev–Webster, Prop. 3.2). Let `𝒞` be an artinian and
  noetherian `𝕜`-linear abelian category with a Rouquier 2-representation by exact functors (in
  the convention of 2.2) such that (1) `ℂ ⊗_ℤ K⁰(𝒞) ≅ V(λ)` as `𝔤`-modules, (2) the highest weight
  subcategory `𝒞_λ` has a fixed equivalence with `Vect_𝕜`, sending `𝕜` to an object `V`, and (3) `y`
  acts nilpotently on each `Fᵢ`. Then `𝒞` is strongly equivariantly equivalent to the category of
  finite-dimensional `R^λ`-modules, by `⊕_k F^kV ⊗_{R^λ} −` and `⊕_k Hom(F^kV, −)`. Route, after
  Losev–Webster: Rouquier's universal 2-representation `L(λ)` is realized by projective modules
  over the deformed cyclotomic quotient `B(λ)` (TwoKacMoodyAlgebras §4.2; Rouquier, *Quiver Hecke
  algebras*, Thm. 4.25). The functors `Eᵢ`, `Fᵢ` send projectives to projectives, so the projective
  objects of `𝒞` form a 2-representation, and by Rouquier's structure theorem (TwoKacMoodyAlgebras
  §4.2; Rouquier, *2-Kac–Moody algebras*, Cor. 5.7) it is obtained from `L(λ)` by a base change,
  one sending the deformation parameters to `0`. Hence the projectives of `𝒞` are equivalent to the
  projective `R^λ`-modules, and this equivalence of additive categories induces the equivalence
  of abelian categories.
- *Tensor product categorification* of `V(λ₁) ⊗ ⋯ ⊗ V(λ_ℓ)` over an infinite field `𝕜`
  (Losev–Webster §3.2): an abelian artinian `𝕜`-linear category whose blocks are module categories
  of finite-dimensional algebras, with a Rouquier 2-representation by exact functors in which `y` is
  locally nilpotent on each `Fᵢ`, and a standardly stratified structure in the sense of
  Losev–Webster, Def. 2.1, such that (TPC1) the poset is the set of `ℓ`-tuples `(μ₁, …, μ_ℓ)` of
  weights of the factors with the inverse dominance order, (TPC2) the associated graded category
  carries a categorical `𝔤^{⊕ℓ}`-action categorifying `V(λ₁) ⊗ ⋯ ⊗ V(λ_ℓ)` with the weight-`μ`
  piece the subquotient `𝒞_{≤μ}/𝒞_{<μ}` and the top piece equivalent to vector spaces, and (TPC3)
  `Eᵢ𝕊_μ(M)` and `Fᵢ𝕊_μ(M)` have standard filtrations with subquotients `𝕊(ⱼEᵢM)`, `𝕊(ⱼFᵢM)`,
  `j = 1, …, ℓ`.
- `T^λ`-mod, with 2.2 and 4.2, is a tensor product categorification (Webster, Cor. 5.27;
  Losev–Webster, Thm. 3.11), and so is `(T^λ)^{op}`-mod with the opposite structure (Losev–Webster,
  Prop. 3.9).

*Needs:* Layers 2, 4; TwoKacMoodyAlgebras §3.1 (morphisms of 2-representations), §§4.1–4.2
(cyclotomic and universal 2-representations, Rouquier's structure theorem); KLRAlgebras §6.2.

### 5.2 Uniqueness

- Every tensor product categorification of `V(λ₁) ⊗ ⋯ ⊗ V(λ_ℓ)` is strongly equivariantly
  equivalent to `T^λ`-mod by an equivalence of standardly stratified categories preserving the
  labels of simple objects (Losev–Webster, Thm. 6.1; Thm. A of the introduction). Route
  (Losev–Webster §§4–6): the splitting theorems (Thm. 4.10, Cor. 4.11), the double centralizer
  theorem (Thm. 5.1) and the induction on `ℓ`.
- For homogeneous parameters every tensor product categorification has a unique graded lift with
  a homogeneous action, unique up to unique isomorphism (Losev–Webster, Cor. 6.3).
- Tensor product categorifications for different orderings of the same factors have equivalent
  derived categories (Losev–Webster, Cor. 6.4), and every tensor product action extends to an action
  of the 2-category of Cautis and Lauda (Losev–Webster, Cor. 6.5), with Cautis–Lauda's theorem on
  strong 2-representations supplied by TwoKacMoodyAlgebras §3.2.

*Needs:* 5.1 (including Losev–Webster, Prop. 3.2, used in the induction); TwoKacMoodyAlgebras §§3.1–3.2.

### 5.3 Crystals

- `ẽᵢL = cosoc 𝔈ᵢL` and `f̃ᵢL = cosoc 𝔉ᵢL` are simple or zero (Webster, Prop. 5.12), and make the
  classes of simple modules a perfect basis (Webster, Thm. 5.14), hence a crystal in the sense of
  KacMoodyPartII §0.3.
- The bijection of 4.2 is a crystal isomorphism with the factors reversed: the map sending
  `b_ℓ ⊗ ⋯ ⊗ b₁ ∈ B(λ_ℓ) ⊗ ⋯ ⊗ B(λ₁)`, with Kashiwara's tensor product rule of KacMoodyPartII §0.3,
  to the simple head of `𝕊(L_{b₁} ⊠ ⋯ ⊠ L_{b_ℓ})` is an isomorphism of crystals (Webster,
  Thm. 5.15; Losev–Webster, Thm. 7.2, which proves it for every tensor product categorification).
  Equivalently, `B(λ₁) × ⋯ × B(λ_ℓ)` carries Losev–Webster's signature rule (their Def. 7.1 and the
  paragraph after it: `f̃ᵢ` acts in the factor holding the rightmost uncrossed `+`), which is
  Kashiwara's rule with the factors reversed.
- Stringy words and projective covers (Webster, Def. 5.16, Prop. 5.17).

*Needs:* 4.2, 5.1; KacMoodyPartII §§0.3, 2.3, 3.2 (`B(λ)`).

**Check.** `sl₂`, `λ = (ω, ω)`: four simple modules up to shift, labelled by pairs `(b₁, b₂)` with
`b_r ∈ B(ω) = {b₊, b₋}`. `𝔉` sends the simple module `𝕜` of `T^λ(0)` to `P(1, 2, i)` (2.1), whose
head is `S(1, 2, i)` (4.2, Checks), with root function `(0, 0, α)`; so `f̃(b₊, b₊) = (b₊, b₋)`. In
KacMoodyPartII §0.3, `f̃(b₀ ⊗ b₀) = b₁ ⊗ b₀` (its Check), and `(b₊, b₋)` corresponds to
`b₋ ⊗ b₊ ∈ B(λ₂) ⊗ B(λ₁)`, as the reversal requires; without the reversal the image would be
`(b₋, b₊)`, the head of `P(1, i, 2) = S(1, i, 2)`, which is wrong.

## Layer 6: braiding

From here on `𝔤` is finite-dimensional simple and categories are `(1/D)ℤ`-graded (Conventions 9).

- `w`-Stendhal diagrams, in which the red strands trace a reduced diagram of a permutation `w` of the
  red labels, and the bimodules `𝔅_w` over `T^λ` and `T^{wλ}` (Webster, Def. 6.1–6.3), with the
  basis of Webster, Prop. 6.4 and composition `𝔅_w ⊗ 𝔅_{w′} ≅ 𝔅_{ww′}` for reduced products
  (Webster, Lemma 6.5). The grading of Webster, Def. 6.3 gives red-red crossings rational degrees,
  which is why this layer uses `(1/D)ℤ`-gradings.
- The functors `𝔹_w = − ⊗^L 𝔅_w` on bounded above derived categories (Webster, Def. 6.6), strongly
  equivariant for `𝒰` (Webster, Prop. 6.7), commuting with standardization (Lemma 6.9), with
  `𝔹_jP⁰ ≅ P⁰⟨−(λ_j, λ_{j+1})⟩` (Cor. 6.8, Webster's `(⟨λ_j, λ_{j+1}⟩)`) and the action on standard
  modules of Prop. 6.10.
- `[𝔹_k]` is the braiding of `V(λ_k) ⊗ V(λ_{k+1})` (Webster, Cor. 6.11): precisely, of the two
  braidings `c_{V,W}` and `c_{W,V}⁻¹` of the braided category of QuantumGroupsAtRootsOfUnity §2.2 for
  `V = V(λ_k)`, `W = V(λ_{k+1})`, it is the one sending `v_{λ_k} ⊗ v_{λ_{k+1}}` to
  `v^{(λ_k, λ_{k+1})} v_{λ_{k+1}} ⊗ v_{λ_k}` (Prop. 6.10 with `α = 0`), acting on the adjacent factors
  of `V(λ)`.
- `𝔹_τ P(w)`, for `τ` the longest permutation, are tilting modules, and every indecomposable tilting
  module is a summand of one (Webster, Thm. 6.14); `𝔹_w` is an equivalence of the categories `C^↑`
  for every `w` (Webster, Thm. 6.15); for a braid `σ` the functor `𝔹_σ` built from any factorization
  into powers of `τ` and minimal positive lifts is independent of the factorization up to
  isomorphism (Webster, Def. 6.16, Cor. 6.17), so the braid group acts up to isomorphism.
- The Ringel dual of `T^λ`-mod, the category of modules over the endomorphism algebra of a tilting
  generator (a module `M` is tilting if it has a filtration by standard modules `𝕊(P)`, `P`
  projective, and `M^★` one by standardizations `𝕊(Q)`: Webster, the definition before Thm. 6.14),
  is `T^{τλ}`-mod (Webster, Cor. 6.19, from Thm. 6.14); `𝔹_σ` mutates the semi-orthogonal
  decomposition of 4.2 (Webster, Prop. 6.20); the right Serre functor of the perfect derived category
  is `ℜ𝔖′` (Webster, Prop. 6.21).

*Needs:* Layers 1–5; QuantumGroupsAtRootsOfUnity §2.2; Mathlib `DerivedCategory`.

**Check.** `sl₂`, `λ = (ω, ω)`: `[𝔹₁]` on the weight `2ω` space acts by `v^{1/2}` (`(ω, ω) = 1/2`), and
on the weight `0` space it has eigenvalues `v^{1/2}` and `−v^{−3/2}` (on `V(2ω)` and `V(0)`), the
eigenvalues of the R-matrix of `V(ω) ⊗ V(ω)` with this normalization; the inverse braiding would give
`v^{−1/2}` on weight `2ω`.

## Layer 7: cups, caps and the ribbon functor

- For a dominant `λ`, the sequence `𝐢^λ_𝐰` attached to a reduced word `𝐰` of `w₀` (Webster, Def. 7.1),
  with `2ρ^∨(λ)` black strands; `P⁰(𝐢^λ_𝐰)` over `T^{(λ)}` is irreducible and independent of `𝐰`
  (Webster, Prop. 7.2).
- The simple module `L_λ` over `T^{(λ, λ*)}` in weight `0`, the unique simple quotient of
  `S(1, 𝐢^λ, 2)`, the standardization of `P⁰(𝐢^λ) ⊠ P(∅)`, with root function `(0, λ + λ*, 0)`
  (Webster, Lemma 7.3, where the superscript `(0, 2ρ^∨(λ))` is his `κ`: `2ρ^∨(λ)` black strands
  left of the second red strand and none left of the first).
- Coevaluation and evaluation (Webster, Def. 7.4, Prop. 7.5): `𝕂 = RHom_𝕜(L̇_λ, −)⟨−2(λ, ρ)⟩[−2ρ^∨(λ)]`
  from the category of `T^∅ = 𝕜` to `T^{(λ, λ*)}`, and `𝔼 = − ⊗^L L̇_{λ*}`, categorify the
  coevaluation `𝒜_D → V(λ) ⊗ V(λ*)` and the evaluation `V(λ*) ⊗ V(λ) → 𝒜_D` (Webster's shift
  `(2⟨λ, ρ⟩)` transcribed). They preserve `C^↑` by 4.4. The standard resolution of Webster,
  Prop. 7.6, and Cor. 7.7–7.10.
- `𝔹_{σ₁}L_λ ≅ L_{λ*}[−2ρ^∨(λ)]⟨(2(λ, ρ) + (λ, λ))⟩` (Webster, Prop. 7.11, with
  `(−2⟨λ,ρ⟩ − ⟨λ,λ⟩)` transcribed).
- The ribbon functor `ℜ_i M = M[2ρ^∨(λ_i)]⟨−(2(λ_i, ρ) + (λ_i, λ_i))⟩` (Webster, Def. 7.12), with
  `𝔹²L_λ ≅ ℜ₁⁻²L_λ`.
- Quantum trace and cotrace (Webster, Prop. 7.13) for the Snyder–Tingley ribbon structure of
  Layer 8.1; the general coevaluation and trace functors `𝕂^{λ⁺}_λ`, `𝕋^{λ⁺}_λ` inserting a cup or cap
  at any position (Webster, Def. 7.14–7.18, Lemma 7.19), categorifying the coevaluation and quantum
  trace (Prop. 7.20), strongly equivariant (Prop. 7.21), and the S-move (Prop. 7.22).

*Needs:* Layers 4–6; KacMoody §2.1 (reduced words of `w₀`).

**Check.** `sl₂`, `λ = ω`: `2ρ^∨(ω) = 1` and `(ω, ρ) = 1/2`, `(ω, ω) = 1/2`, so `ℜ` is
`[1]⟨−3/2⟩`, acting on `K₀` by `−v^{3/2}`: the Snyder–Tingley twist on `V(ω)`, which is `−1` times the
standard twist `v^{(ω, ω + 2ρ)} = v^{3/2}` of QuantumGroupsAtRootsOfUnity §2.3.

## Layer 8: tangle invariants

### 8.1 The Snyder–Tingley ribbon category

On the braided category of finite-dimensional type-1 `U`-modules over `ℚ(v^{1/D})`
(QuantumGroupsAtRootsOfUnity §§2.2–2.3, Layer 3), with the braiding normalized as in Layer 6, define
the *Snyder–Tingley ribbon structure*: the twist of QuantumGroupsAtRootsOfUnity §2.3 multiplied by
the monoidal central automorphism acting on each weight space of weight `μ` by
`(−1)^{⟨2ρ^∨, μ⟩}`. Equivalently, if `φ` is the pivotal structure that `TauCeti.pivotalOfBalanced`
attaches to the twist of QuantumGroupsAtRootsOfUnity §2.3 and `χ` is that sign automorphism, it is
the twist that `TauCeti.balancedOfBraidedPivotal` attaches to `χ • φ`
(`TauCeti.PivotalCategory.instMulAction`), so it is balanced once `χ` is a monoidal automorphism of
the identity functor, and what remains of the ribbon property is compatibility with duals
(`TauCeti.RibbonCategory`). Prove that this is a ribbon structure (the sign is monoidal because `⟨2ρ^∨, αᵢ⟩`
is even, and compatible with duals), that on `V(λ)` it acts by `(−1)^{2ρ^∨(λ)}` times the standard
twist, and Webster, Prop. 8.8: the invariants of a framed link `L` with components `Lᵢ` labelled
`λᵢ` for the two ribbon structures differ by `Πᵢ (−1)^{2ρ^∨(λᵢ)(wr(Lᵢ) − 1)}`, where `wr` is the
framing.

*Needs:* QuantumGroupsAtRootsOfUnity §§2.2–2.3, 3.1–3.2; DiagrammaticCoherence §§7.1, 8.1–8.2; Tau Ceti
`TauCeti.pivotalOfBalanced`, `TauCeti.balancedOfBraidedPivotal`, `TauCeti.PivotalCategory.instMulAction`,
`TauCeti.RibbonCategory`.

### 8.2 The functor of a tangle diagram

Represent a framed oriented tangle, with components labelled by dominant weights, by a Morse word
of DiagrammaticCoherence §1.5 in the blackboard framing with recorded framing corrections
(DiagrammaticCoherence §7.1): slabs of positive and negative crossings, cups, caps and twists, with
a downward strand labelled `λ` read as an upward strand labelled `λ*`. Assign to each slab the
functor of Layers 6–7 (`𝔹_k^{±1}`, `𝕂`, `𝕋`, `ℭ`, `𝔼`, `ℜ^{±1}`) between the categories `C^↑` for
the sequences of labels at its boundary, and to the word the composite `Φ(T)`.

- Independence of the diagram (Webster, Thm. 8.6): `Φ(T)` depends, up to isomorphism, only on the
  framed isotopy class of `T`. Route: by the framed Reidemeister/Morse theorem of
  DiagrammaticCoherence §7.1, it suffices to check the local moves; RI is Prop. 7.11 with the ribbon
  functor, RII and RIII are Thm. 6.15 and Cor. 6.17, the S-move is Prop. 7.22, and the pitchfork
  move is Webster, Lemma 8.7, with strong equivariance for the moves away from the cups and caps.
- Decategorification (Webster, Prop. 8.1): `[Φ(T)]` is the Reshetikhin–Turaev map of `T` for the
  ribbon category of 8.1, the evaluation of DiagrammaticCoherence §8.1, with the positive crossing of
  DiagrammaticCoherence §1.4 sent to `[𝔹_k]`.
- For a link `L`, `Φ(L)(𝕜)` is a complex of `(1/D)ℤ`-graded vector spaces whose cohomology is
  finite-dimensional in each homological degree and each internal degree has finite-dimensional
  total cohomology, and the Poincaré series `φ(L)(q, t) = Σᵢ (−t)^{−i} gdim Hⁱ(Φ(L)(𝕜))` lies in
  `ℤ[q^{1/D}, q^{−1/D}]((t))` (Webster, Thm. 8.2, with `dim_q` transcribed). Its value at `t = 1`
  is the quantum invariant of 8.1 (Webster, Thm. A.1 of the introduction).
- If every label is minuscule, `Φ(T)(𝕜)` has finite-dimensional total cohomology (Webster,
  Prop. 8.3), by the quasi-heredity and finite global dimension of 4.2.
- For a minuscule `λ`, the Serre functor sends `L_λ` to `L_λ⟨4(λ, ρ)⟩[−4ρ^∨(λ)]`, so `𝕂` and `𝕋` are
  biadjoint up to shift, and `A_λ = Ext^•(L_λ, L_λ)[2ρ^∨(λ)]⟨−2(λ, ρ)⟩` carries a symmetric
  Frobenius trace (Webster, Thm. 8.11, with `(2⟨λ, ρ⟩)` transcribed).

*Needs:* 8.1, Layers 6–7; DiagrammaticCoherence §§1.4, 1.5, 7.1, 8.1.

**Checks.**

- The unknot labelled `2ω` for `sl₂` (Webster, Prop. 8.4): `φ = q⁻²t² + 1 + q²t⁻² +
  (q⁻² − q⁻²t)/(1 − t²q⁻⁴)` in Webster's variable `q = v`; at `t = 1` it gives `q⁻² + 1 + q² = [3]`,
  the quantum dimension, and the homology is infinite-dimensional, so the minuscule hypothesis of
  the finiteness item cannot be dropped.
- The unknot labelled `ω` for `sl₂` with framing `0`: `Φ` is `L_ω` paired with itself, of
  homology `𝕜` in two bidegrees, with Euler characteristic `−[2]` for the Snyder–Tingley structure
  (Prop. 8.8 with `wr = 0`: the sign `(−1)^{1·(0−1)} = −1` relative to the standard value `[2]`).

## Layer 9: comparisons

### 9.1 Khovanov homology

For `𝔤 = sl₂`, labels `ω` and a field `𝕜`, `Φ(L)` agrees with Khovanov homology of KhovanovHomology
§3.4 over `𝕜`, up to the regrading `(i, j) ↦ (i + j, j)` from Webster's bidegree (homological `i`,
internal `j`) to Bar-Natan's (homological, internal) (Webster, *Tensor product algebras,
Grassmannians and Khovanov homology*, Thm. 1.1). Route (*ibid.* §4): the functors
`𝕂ᵢ`, `𝔼ᵢ` define a strict 2-representation of Bar-Natan's 2-category on `D^b(T^{ω^ℓ}-gmod)`
(*ibid.* Thm. 4.9, Chatav; Mackaay–Webster, Prop. 4.21), sending the crossing complex to `𝔹ᵢ`
(*ibid.* Thm. 4.10), with Bar-Natan's 2-category from Foams §4.2 and the formal tangle complexes of
KhovanovHomology §3.6, evaluated on closed diagrams by KhovanovHomology §3.7. Also prove, for the
`sl₂` tensor product algebras `T^{ω^ℓ}`: the graded cellular basis (*ibid.* Thm. 2.5, from
Stroppel–Webster, Thm. 5.17) and quasi-heredity (*ibid.* Cor. 2.8), the faithful representation
(Lemma 2.12) and `Ext^•(L₁, L₁) ≅ H^*(S²; 𝕜)` (Prop. 4.6).

*Needs:* Layers 6–8; KhovanovHomology §§3.4, 3.6, 3.7, Layer 4; Foams §4.2.

**Check.** The unknot: Khovanov homology `𝕜` in bidegrees `(0, ±1)`; `Φ` gives `L_ω` in two
bidegrees whose regrading by the rule above gives the same.

### 9.2 Arc algebras

For `sl₂` and `λ = (ω, …, ω)` with `2m` entries, the weight `0` piece `T^λ(mα)` is Morita equivalent to
the Koszul dual (DGAInfinity §11.2) of the reversed-graded Brundan–Stroppel algebra `K_{Λ(m, m)}` of
KhovanovArcAlgebras §§3.1, 4.3, which is Stroppel's extended arc algebra `𝒦^m` (Webster, *Tensor
product algebras, Grassmannians and Khovanov homology*, Thm. 3.7; it is proved there through the
isomorphism of `T^λ` with a convolution algebra of Grassmannian correspondences, Thm. 3.1). Prove the
identification of `𝒦^m` with `K_{Λ(m, m)}` as part of this item.

*Needs:* 4.2, 9.1; KhovanovArcAlgebras §§1.3, 3.1, 4.3; DGAInfinity §11.2.

**Check.** `m = 1`: `T^λ(α)` (Layer 1.4 Check) and `K_{Λ(1,1)}` (KhovanovArcAlgebras §3.1 Check) are
both five-dimensional with two simple modules.

### 9.3 Foam homology in type A

Over `ℂ` (the setting of EquivariantGlNLinkHomology, Scope), for `𝔤 = sl_n` and labels the
fundamental weights `ω_a`, Webster's homology of a framed link agrees, up to the regrading of
Mackaay–Webster, Thm. 5.10 (`𝒲^{i, j + wwr(L)}(L) ≅ 𝒬ℛ^{i+j, −j}(L)`), with the colored `gl(n)` homology
`KhR_n(L; φ)` of EquivariantGlNLinkHomology §2.3 for `φ : Λ_n → ℂ` with `P_φ = xⁿ`. Route
(Mackaay–Webster): the `sl_ℓ × sl_n` skew Howe action on `D^b(T^p)` (Thm. B, Thm. 4.20), the foam
2-functor to bimodules (Prop. 4.21), and the identification of the Rickard complex with the braiding
functor (Thm. 5.3, Cor. 5.5), against the categorified skew Howe duality of the TwoKacMoodyAlgebras
roadmap, whose foam 2-representation is the one through which EquivariantGlNLinkHomology §2.2 and
GlNLinkHomologyFunctoriality Layer 2 build crossing complexes from ladder webs. The route passes
through parabolic category `O` by 9.4: Mackaay–Webster, Lemma 4.11, uses the equivalence of
Webster, Cor. 9.10, and the Koszul duality of parabolic and singular blocks (BGGCategoryO §6.3), and
their Thm. 3.29 takes the Koszulity of `T^λ` for `sl_n` and fundamental weights from Webster,
Prop. 9.14 (stated in 9.4), and the t-exactness of Zuckerman and inclusion functors for the
t-structure whose heart is the linear complexes of projectives from their Koszul duality with
translation functors (BGGCategoryO §7.5).

*Needs:* Layers 6–8; 9.4; TwoKacMoodyAlgebras §§3.4, 5.1–5.3 (Rickard complexes, categorified skew Howe duality with foams);
EquivariantGlNLinkHomology §§2.2–2.3; GlNLinkHomologyFunctoriality §§0.3, 2.2; Foams §4.1;
BGGCategoryO §§6.3, 7.5.

### 9.4 Parabolic category O

Over `ℂ`, for `𝔤 = sl_n`: `T^{(ω_{π₁}, …, ω_{π_ℓ})}`-mod is equivalent to a sum of blocks `O^𝔭_n` of
parabolic category `O` for `gl_N` (Webster, Cor. 9.10), and for general dominant `λ` to the
subcategory `O^𝔭_λ` (Webster, Prop. 9.11); the equivalence has a graded lift (Webster, Cor. 9.15) and
`T^λ_μ` is Koszul for fundamental labels (Webster, Prop. 9.14); braiding functors match twisting
functors for `λ = (ω₁, …, ω₁)`, where the parabolic is the Borel subalgebra (Webster, Prop. 9.18,
which assumes these labels), and cups and caps match Enright–Shelton functors for fundamental labels
(Webster, Prop. 9.20), and the
invariants agree with those of Sussan and Mazorchuk–Stroppel for labels `ω₁`, `ω_{n−1}` (Webster,
Prop. 9.21). Independently, this sum of blocks `O^𝔭_n`, for `𝔭 ⊂ gl_N` the block upper-triangular
parabolic with blocks of sizes `π₁, …, π_ℓ` (`N = π₁ + ⋯ + π_ℓ`), spanned by the parabolic Verma
modules whose `ρ`-shifted highest weights (Webster §9) have all entries in `{1, …, n}`, is a tensor
product categorification of `⋀^{π₁}ℂ^n ⊗ ⋯ ⊗ ⋀^{π_ℓ}ℂ^n` (Losev–Webster, Def. 3.12 and the paragraph after it), so the equivalence also follows from 5.2.
For `gl_{n|m}`, Brundan–Losev–Webster prove existence and uniqueness of `sl_I`-tensor product
categorifications of tensor products of exterior powers of the natural module and its dual, with
unique graded lifts (Brundan–Losev–Webster, Thm. 2.12, Thm. 5.12; Thm. B of the introduction), over
an algebraically closed field of characteristic `0`; for finite intervals `I` the categorification
is `T^λ`-mod by 5.2 and the comparison of their axioms (TP1)–(TP3) with (TPC1)–(TPC3), which this item
proves.

Category `O` and its parabolic subcategories `O^𝔭` for `gl_N` over `ℂ`, with their generalized
Verma modules and their simple objects of highest weight in `ℤ^N` (the weights of Webster §9), are
those of LocallyAnalyticRepresentationsOfLocalGroups §§4.2–4.3 for `GL_N`. BGGCategoryO supplies
the block decompositions of `O` and `O^𝔭` (§§2.1, 7.4, for `gl_N` through the reductive form of
§0.1), parabolic Verma modules, projectives in `O^𝔭` and Zuckerman functors (§§7.1–7.3),
translation, projective and twisting functors (§§3.1, 3.3–3.4), and the Koszul gradings of the
blocks of `O` and of the integral blocks of `O^𝔭` (§§6.2, 7.5). The Brundan–Kleshchev isomorphism
between blocks of cyclotomic Hecke algebras and cyclotomic KLR algebras, used in
Webster, Thm. 9.5 and Prop. 9.6, and its grading are CyclotomicHeckeAlgebras §§1.3, 1.5. Category
`O` for `gl_{n|m}` and the Enright–Shelton functors, which BGGCategoryO places outside its scope,
are supplied by a roadmap not yet written, named under Exact supplier contracts.

*Needs:* Layers 4–8; LocallyAnalyticRepresentationsOfLocalGroups §§4.2–4.3; BGGCategoryO §§0.1,
2.1, 3.1, 3.3–3.4, 6.2, 7.1–7.5; CyclotomicHeckeAlgebras §§1.3, 1.5; the roadmap on category `O`
for `gl_{n|m}` and Enright–Shelton functors of Exact supplier contracts; KLRAlgebras §6.2.

## Layer 10: canonical bases

- The orthodox pre-canonical structure on `K₀(T^λ)` (Webster, *Canonical bases*, Def. 7.2, from
  Def. 1.1 and Lemma 1.6(1), with the structures of the discussion after Def. 1.4): the bar
  involution induced by `★` and duality, the standard basis of the classes `[P(w_c)]` of the
  stringy divided-power words of 0.3, and the Euler form. Prove that the `[P(w_c)]` form an
  `𝒜`-basis of `K₀(T^λ)`, unitriangular with the classes of indecomposable projectives (Webster,
  *Knot invariants*, Prop. 5.17: `P(w_c)` is the projective cover of the simple labelled `c` plus
  summands labelled by greater `c′`), and that `η` of Layer 3 matches this structure with the
  stringy structure `(ψ_λ, {p(w_c)}, ⟨−, −⟩_λ)` of 0.3 (*Canonical bases*, Prop. 7.3(3) for `ψ` and
  the form). By 4.1, `η` sends the classes `[𝕊(P₁ ⊠ ⋯ ⊠ P_ℓ)]` of standardized indecomposable
  projectives to the pure tensors of the orthodox bases of the factors, which are Lusztig's
  standard basis of 0.3 when the factors' orthodox bases are canonical (*Canonical bases*, the
  discussion after Thm. 8.7).
- If the classes of indecomposable projectives (the *orthodox basis*) form a canonical basis, then
  the classes of simple modules form the dual canonical basis (*Canonical bases*, Cor. 2.4, with the
  simple classes from 4.4).
- For finite-dimensional `𝔤`, Lusztig's canonical basis of `V(λ₁) ⊗ ⋯ ⊗ V(λ_ℓ)` (Lusztig,
  *Introduction to quantum groups*, Thm. 27.3.2, as restated by Bao–Wang, the paragraph before
  Thm. 4.26), the basis of QuantumGroupsAtRootsOfUnity §6.2, is canonical in the sense of 0.3 for
  the pure tensor structure (Lusztig's theorem) and for the stringy structure (*Canonical bases*,
  Thm. 7.4, case (3) of the list before Prop. 7.3, which assumes `𝔤`
  finite-dimensional). For `ℓ = 1` and every symmetrizable datum the same holds for the global basis
  of KacMoodyPartII Layer 5 (case (2) of that list with the first weight `0`).
- For a symmetric Cartan matrix, a field of characteristic `0` and the parameters `Qᵢⱼ` of
  *Canonical bases* (eq. (8.21)), the orthodox basis of `V_𝒜(λ)` is canonical (*Canonical bases*,
  Thm. 8.7), hence, for finite-dimensional `𝔤` or `ℓ = 1`, equals Lusztig's basis by uniqueness; for finite simply-laced `𝔤` and arbitrary
  parameters in characteristic `0` as well (*Canonical bases*, Cor. 8.10, through the rescalings of
  KLRAlgebras §1.3 and field extension, Thm. 7.8). The proof rests on the geometric realization of
  weighted KLR algebras and the decomposition theorem (*Canonical bases*, Prop. 8.6, from Webster,
  *Weighted Khovanov–Lauda–Rouquier algebras*, Cor. 4.12 with Thm. 4.5 in arXiv v4, cited in
  *Canonical bases* as 4.9 of an earlier version). GeometricKLRAlgebras §8.4 supplies it for the
  reduced quotient `W̄^ϑ(ν̃)`, `ν̃ = ν + α₀`, of the weighted KLR algebra of a weighting `ϑ` of the
  Crawley-Boevey quiver of `|λ|` (GeometricKLRAlgebras §7.4), over `ℚ̄_ℓ`: an isomorphism with an
  equivariant Ext algebra intertwining duality with Verdier duality, and mixedness; field extension
  (*Canonical bases*, Thm. 7.8) passes to every field of characteristic `0`. Take `ϑ` zero on the
  old arrows and equal to `ϑ_r` on the `λ_r(i)` new arrows `0 → i` of the factor `λ_r`, with
  `ϑ₁ > ⋯ > ϑ_ℓ`: the tensor product weighting of GeometricKLRAlgebras §7.4 for the reversed
  sequence `(λ_ℓ, …, λ₁)`. A black `i`-strand at `x` carries its ghost for such an arrow at
  `x + ϑ_r` (GeometricKLRAlgebras §7.1), so it interacts with the strand labelled `0`, at `x₀`,
  where it passes `x₀ − ϑ_r`, and these positions carry `λ₁, …, λ_ℓ` from left to right. Let `B`
  be the set of generic loadings of content `ν̃`, one for each Stendhal word `w` of `ν`, with the
  point labelled `0` at `x₀` and the black points in the order of `w`, placed relative to the
  positions `x₀ − ϑ_r` as `w` places its black letters relative to its red letters. Prove, as part
  of this item, the identification `T̃^λ(ν) ≅ W̄^ϑ_B` with the reduced quotient of the weighted KLR
  algebra on `B` (*Weighted Khovanov–Lauda–Rouquier algebras*, Thm. 3.5, for Webster's
  presentation, composed with the comparison isomorphism of 1.1). Route (*ibid.*, proof of
  Thm. 3.5): drawing the red strand `λ_r` along the translate by `−ϑ_r` of the strand labelled `0`,
  forgetting that strand, and sending every diagram with a dot on it to `0` respects the relations,
  the bigon and triple point corrections of the new arrows becoming the red-black relations of
  Webster's presentation once that dot is `0`; the map is onto, and it carries the diagram basis
  elements of `W^ϑ_B` with no dot on the strand labelled `0` (GeometricKLRAlgebras §7.2), which
  span `W̄^ϑ_B`, bijectively onto the basis of 1.3 up to the signs of 1.1. Every generic loading of
  content `ν̃` is equivalent to one in `B`, and the dot on the strand labelled `0` is central, so
  `W̄^ϑ_B` is Morita equivalent to `W̄^ϑ(ν̃)` (GeometricKLRAlgebras §7.3) by a graded equivalence
  compatible with the anti-automorphisms `*`, which carries the conclusions of
  GeometricKLRAlgebras §8.4 to `T̃^λ(ν)`. The two algebras are not isomorphic in general (Checks).
- Consequently, under these hypotheses, indecomposable projectives map to Lusztig's canonical basis
  and simple modules to the dual canonical basis. For other parameters or in positive
  characteristic the orthodox basis need not be canonical: for `𝔤 = ŝl₂` and `Q₀₁(u, v) = u² + v²`
  the categorification of `U̇` is not mixed (*Canonical bases*, Example 7.9 and the discussion after
  Prop. 8.4). For non-symmetric Cartan matrices this roadmap claims nothing.

*Needs:* Layers 0, 3, 4; 1.1, 1.3; KacMoodyPartII Layer 5; QuantumGroupsAtRootsOfUnity §§6.1–6.2;
GeometricKLRAlgebras §§7.1–7.4 and 8.2–8.4.

**Checks.**

- `sl₂`, `λ = (ω, ω)`, weight `0`: the canonical basis is `{Fv ⊗ v, v ⊗ Fv + q Fv ⊗ v}`, the
  classes `p(a)`, `p(b)` of `P(1, i, 2)` and `P(1, 2, i)`: both are `ψ`-invariant, unitriangular in
  the pure tensor standard basis `{Fv ⊗ v, v ⊗ Fv}` for `a ≺ b` (the root function `(0, α, 0)` of
  `a` strictly dominates `(0, 0, α)`), and have Gram matrix `[[1, q], [q, 1 + q²]]`, which is
  `δ` modulo `qℤ[[q]]`. The pure tensor `v ⊗ Fv` is not `ψ`-invariant
  (`ψ(v ⊗ Fv) = v ⊗ Fv + (q − q⁻¹)Fv ⊗ v`), so the standard basis is not canonical.
- `sl₃` with colours `i`, `j`, `λ = (ωᵢ)`, `ν = αⱼ`: no arrow joins `0` and `j`, so all generic
  loadings of content `α₀ + αⱼ` are equivalent, `W^ϑ(ν̃) = 𝕜[y₀, y_j]` on one loading, and
  `W̄^ϑ(ν̃) ≅ 𝕜[y]` has rank `1` over `𝕜[y]`. `B` has the loadings of the words `(1, j)` and
  `(j, 1)`, and `W̄^ϑ_B ≅ T̃^λ(αⱼ)` has rank `4` over `𝕜[y]` (Check of 1.3): it is `M₂(𝕜[y])`,
  since `λ₁(j) = 0` makes the red-black bigon equal to `1`. So `T̃^λ(ν)` is Morita equivalent to
  `W̄^ϑ(ν̃)` but not isomorphic to it.

## Scope and ownership

This roadmap owns the tensor product algebras `T̃^λ`, `T^λ`, their double tensor product algebras and
their bimodules for braids, cups and caps; their representation theory (Layers 1–5); the knot and
tangle invariants built from them (Layers 6–8); and the comparisons of Layers 9–10, including the
identification of `T̃^λ` with the reduced quotient of a weighted KLR algebra on the loadings of
the Stendhal words (Layer 10). It owns
Losev–Webster's uniqueness of simple categorifications (5.1), the abelian-category consequence of
TwoKacMoodyAlgebras' universality that the tensor product theory uses. It owns the
decategorified objects of Layer 0 that no supplier builds: tensor products of the modules
`V_𝒜(λ)` over an arbitrary index set, the vectors `p(w)` and `s(w)`, Webster's form and the canonical
basis axioms.

The suppliers own: the KLR algebras, their polynomial representation, the cyclotomic quotients
`R^Λ` and `K₀(R^Λ) ≅ V_𝒜(Λ)` (KLRAlgebras); the 2-category `𝒰(𝔤)`, Rouquier and Khovanov–Lauda
2-representations and their comparison, their morphisms (strongly equivariant functors), Rouquier's
universality and structure theorems, Cautis–Lauda's strong 2-representations, Rickard complexes and categorified skew Howe duality with foams
(TwoKacMoodyAlgebras); the quantum group, its integral forms, `V(λ)`, crystals and global bases
(QuantumEnvelopingAlgebras, KacMoodyPartII); the braided ribbon category of `U`-modules, `Θ` and
Lusztig's based modules in finite type (QuantumGroupsAtRootsOfUnity); stratified and quasi-hereditary
algebras (StratifiedAlgebras); framed tangles, Morse words and Reshetikhin–Turaev
evaluation (DiagrammaticCoherence); Khovanov homology and Bar-Natan's formal complexes
(KhovanovHomology, Foams); arc algebras (KhovanovArcAlgebras); colored `gl(N)` homology
(EquivariantGlNLinkHomology, GlNLinkHomologyFunctoriality); category `O`, its parabolic
subcategories and their simple objects (LocallyAnalyticRepresentationsOfLocalGroups); blocks,
translation, projective, twisting and Zuckerman functors and Koszul gradings of `O` and `O^𝔭`
(BGGCategoryO); the Brundan–Kleshchev isomorphism (CyclotomicHeckeAlgebras); weighted KLR
algebras, their reduced quotients and their geometric realization (GeometricKLRAlgebras).

This roadmap does not specify the following. They are natural subjects for their own roadmaps; work
on them is welcome, and a roadmap specifying one of them cites this one for the material above.

- The quiver Schur algebras of Stroppel–Webster and the equivalence of `T^λ`-mod with modules over
  them for `sl_n` (Webster, Thm. 5.34), and cyclotomic `q`-Schur algebras (Webster, Prop. 9.17).
- The realization of `T^λ` as the reduced steadied quotient of a weighted KLR algebra, and of the
  braiding bimodules through changes of weighting (Webster, *Weighted Khovanov–Lauda–Rouquier
  algebras*, Thm. 3.6); Layer 10 uses only the identification of `T̃^λ` with the reduced quotient
  on the loadings of the Stendhal words (Thm. 3.5).
- Functoriality of the invariants for link cobordisms, which Webster states as a conjecture
  (Webster, Conj. 8.13), and Webster's conjecture that only minuscule labels give finite-dimensional
  invariants (Conj. 8.5).
- The strong braid group action (Webster, Cor. 6.18), which rests on Elias–Williamson's coherence
  theorem for braid group actions (*Diagrammatics for Coxeter groups and their braid groups*,
  Cor. 1.18); Layer 6 proves the braid relations up to isomorphism.
- The comparison with Cooper–Krushkal's categorified Jones–Wenzl projectors (Webster, *Tensor
  product algebras, Grassmannians and Khovanov homology*, Thm. 1.2, Thm. 4.16, Cor. 4.19).
- The comparison with foam homology over fields other than `ℂ`, and the comparison with Cautis's
  clasp construction beyond what 9.3 uses.
- Mixedness and Koszulity of `T^λ` beyond the cases of 9.3–9.4 (Webster, Thm. 5.28 discussion;
  *Canonical bases*, Prop. 8.4, Thm. 8.5).
- Freeness of `T^λ(ν)` over an arbitrary commutative ring. For `ℓ = 1` it is the corresponding
  question for `R^Λ(ν)`, which KLRAlgebras leaves unspecified for the reason recorded there; this
  roadmap works over a field from Layer 2 on.

## Exact supplier contracts

### From Mathlib

`RingQuot`, `FreeAlgebra`, `MvPolynomial`, `DirectSum.Decomposition`, `Module.Finite`,
`Module.Free`, `LinearIndependent`, `Submodule.span`, `IsIdempotentElem`, `Equiv.swap`,
`Finset.card_equiv`, `DerivedCategory`, `CategoryTheory.Functor` and the
`CategoryTheory.Adjunction` API.

### From Tau Ceti

- `TauCeti.GradedModuleCat` (graded modules over a graded algebra given by `ℤ → Submodule k A`),
  `TauCeti.GradedModuleCat.shiftObj`, `TauCeti.GradedModuleCat.smulGradedDimension`.
- `TauCeti.LaurentK0` and `TauCeti.gradedFiniteProjectiveModulesExactStructure` (the graded split
  Grothendieck group, Layer 3), `TauCeti.gradedFiniteModulesExactStructure` (`G₀`, Layer 4.4).
- `TauCeti.permCoxeterSystem` (reduced words of permutations, Layer 1.3).
- `TauCeti.SymmetrizableDatum` (the Cartan datum, Conventions 1), `TauCeti.KLR.Parameters`,
  `TauCeti.KLR.Parameters.Q`, `TauCeti.KLR.Parameters.IsHomogeneous` and
  `TauCeti.KLR.Parameters.restrict` (Conventions 3 and 1.4), `MvPolynomial.firstDividedDifference` and
  `TauCeti.orderedProdEval` (the braid defect and the evaluation of the relations, 1.1),
  `TauCeti.KLR.QuiverHeckeAlgebra` with its relations `TauCeti.KLR.QuiverHeckeAlgebra.Rel` (1.1), and
  `TauCeti.KLR.CyclotomicQuiverHeckeAlgebra` with `IsIdempotentElem.Corner` and its Tau Ceti algebra
  structure (`R^Λ(ν)`, 1.4).
- `TauCeti.pivotalOfBalanced` and `TauCeti.balancedOfBraidedPivotal` (twists and pivotal structures
  on a braided rigid category), `TauCeti.PivotalCategory.instMulAction` and `TauCeti.RibbonCategory`
  (the Snyder–Tingley structure, 8.1).

### From TauCetiRoadmap.KLRAlgebras

§1.1 (the relations and the universal parameter ring `k_C`), §1.2 (the grading and the anti-involution
`ω`), §1.3 (rescaling and the sign comparison with Khovanov–Lauda), Layer 2 (the polynomial
representation and its faithfulness), Layer 3 (induction and restriction), §4.2 (simple modules and
Grothendieck groups over a field), §6.1 (`V(Λ)`, `V_𝒜(Λ)`, arbitrary `I`) and §6.2 (cyclotomic
quotients, their finiteness, the functors `Eᵢ`, `Fᵢ` with their shifts, `V_𝒜(Λ) ≅ K₀(R^Λ)` and the
form `⟨−, −⟩_Λ`).

### From TauCetiRoadmap.TwoKacMoodyAlgebras

Conventions (the quiver Hecke generators on the `Eᵢ`, lowest weights, and the translation of
`F`-convention sources by `λ ↦ −λ`, `Fᵢ ↔ Eᵢ`, used in 2.2); §1.3 (the Khovanov–Lauda presentation of
`𝒰(𝔤)`), §1.4 (Brundan's comparison with Rouquier's definition), §1.5 (the Chevalley involution),
§1.6 (the quiver Hecke action and divided powers); §3.1 (2-representations and their morphisms,
the strongly equivariant functors of 5.1), §3.2 (biadjointness, control theorems, Cautis–Lauda's
strong 2-representations, used in 5.2), §3.3 (Chuang–Rouquier `sl₂`-categorifications), §3.4
(Rickard complexes); §4.1 (the cyclotomic 2-representation), §4.2 (universality and Rouquier's
structure theorem, the input of Losev–Webster, Prop. 3.2 in 5.1); §§5.1–5.3 (categorified skew Howe
duality, foamation and the Rickard-to-crossing comparison, used in 9.3). Layers 2, 5 and 9.3
consume these.

### From TauCetiRoadmap.KacMoody

Layer 0 (Cartan data), §2.1 (the Weyl group, reduced words, `w₀`).

### From TauCetiRoadmap.KacMoodyPartII

§0.3 (abstract crystals), §1.2 (`V(λ)` and its universal property), §2.3 (the tensor product theorem
for crystals and the tensor product rule), §3.2 (`B(λ)`), §5.2 (integral forms), Layer 5 (global
bases), at the parameter `v = q⁻¹` of KLRAlgebras, Conventions.

### From TauCetiRoadmap.QuantumEnvelopingAlgebras

§1.1 (presentation), §1.2 (coproduct), §1.3 (triangular decomposition, `U⁻ ≅ f`), §3.1 (the integral
form and the bar involution), §4.1 (the lattices `V_A(λ)` in finite type).

### From TauCetiRoadmap.QuantumGroupsAtRootsOfUnity

§2.1 (the quasi-R-matrix `Θ`), §2.2 (the braiding), §2.3 (ribbon structure and twist), Layer 3 (the
semisimple case at `q` not a root of unity), §§6.1–6.2 (based modules and Lusztig's canonical basis
of tensor products in finite type). All for finite type, which is the setting of Layers 6–8.

### From TauCetiRoadmap.StratifiedAlgebras

S1.2 (`IsPrestandardlyStratified` and standard stratification), S1.3 (proper standard objects),
S2.2 (`IsQuasihereditary` for Artin algebras), S2.3 (finite global dimension). These are ungraded
statements about finite-dimensional algebras; they apply to each `T^λ(ν)` after forgetting the
grading, and the graded refinements needed here (graded standard modules, graded lifts) are proved
in Layers 4–5.

### From TauCetiRoadmap.DiagrammaticCoherence

§1.4 (crossing signs and framing data), §1.5 (Morse words and their moves), §7.1 (framed oriented
tangles and the framed Reidemeister/Morse theorem, Shum's theorem), §§8.1–8.2 (Reshetikhin–Turaev
evaluation and closure).

### From TauCetiRoadmap.KhovanovHomology

§3.4 (Khovanov homology), §3.6 (formal complexes of diagrams with boundary), §3.7 (closed evaluation),
Layer 4 (invariance).

### From TauCetiRoadmap.Foams

§4.1 (the `gl(N)` foam monoidal 2-category), §4.2 (Bar-Natan monoidal 2-categories).

### From TauCetiRoadmap.KhovanovArcAlgebras

§1.3 (weights and blocks, `Λ(m, m)`), §3.1 (`K_Λ`), §4.3 (Koszulity of `K_Λ` and its Koszul dual).

### From TauCetiRoadmap.EquivariantGlNLinkHomology

Conventions (labels, gradings, coefficient systems), §2.2 (crossing complexes from ladder webs),
§2.3 (colored `gl(N)` homology `KhR_N(L; φ)`). Its Scope section names a roadmap on Webster's theory
as the place for the type A comparison; this roadmap is that place, through 9.3.

### From TauCetiRoadmap.GlNLinkHomologyFunctoriality

§0.3 (the `gl(N)` foam categories and the Queffelec–Rose relations), Layer 2 (colored tangle
complexes).

### From TauCetiRoadmap.DGAInfinity

§11.2 (Koszulity and the Koszul dual).

### From TauCetiRoadmap.LocallyAnalyticRepresentationsOfLocalGroups

§4.2 (category `O`, its parabolic subcategories `O^𝔭` and their parts `O^𝔭_alg` with weights in the
character lattice, for a split reductive Lie algebra over a field of characteristic `0`: abelian,
noetherian and artinian, with finite Jordan–Hölder series), §4.3 (generalized Verma modules and the
simple objects of `O^𝔭_alg`). Layer 9.4 uses them for `GL_N` over `ℂ`, whose character lattice
`ℤ^N` contains the highest weights of Webster §9.

### From TauCetiRoadmap.GeometricKLRAlgebras

§7.1 (weightings, ghosts and the weighted KLR algebra `W^ϑ_B` on a set `B` of loadings), §7.2
(the diagram basis of weighted KLR algebras), §7.3 (equivalent loadings, and the Morita equivalence
given by adding loadings), §7.4 (Crawley-Boevey quivers, the reduced
quotients `W̄^ϑ(ν̃)` and tensor product weightings), §8.2 (the isomorphism of the equivariant Ext
algebra of the loaded-flag complexes with `W^ϑ(ν)`), §8.3 (mixedness), §8.4 (the same for the
reduced quotients, intertwining duality with Verdier duality). These are stated over `ℂ` with
`ℚ̄_ℓ` coefficients for a quiver without loops; Layer 10 consumes them.

### From TauCetiRoadmap.BGGCategoryO

§0.1 (the reductive form, through which the theorems cover `gl_N`), §2.1 (central characters and
blocks), §3.1 (translation functors), §3.3 (projective functors), §3.4 (twisting functors), §6.2
(Koszul gradings of the blocks), §6.3 (the Koszul duality of parabolic and singular blocks),
§§7.1–7.3 (`O^𝔭`, parabolic Verma modules, projectives and Zuckerman functors), §7.4 (blocks of
`O^𝔭`), §7.5 (Koszulity of the integral blocks of `O^𝔭`, Backelin, and the Koszul duality of
Zuckerman and translation functors). Layer 9.4 consumes all but §6.3, and 9.3 consumes §§6.3
and 7.5.

### From TauCetiRoadmap.CyclotomicHeckeAlgebras

§1.3 (the Brundan–Kleshchev isomorphism `R^Λ_α ≅ H^Λ_α`, degenerate and non-degenerate), §1.5 (the
grading on `H^Λ` transported from `R^Λ_α`). Layer 9.4 consumes them (Webster, Thm. 9.5,
Prop. 9.6).

### From roadmaps not yet written

- *A roadmap on category `O` for `gl_{n|m}` and Enright–Shelton functors*, both of which
  BGGCategoryO places outside its scope. Layer 9.4 consumes it (Enright–Shelton functors for
  Webster, Prop. 9.20; category `O` for `gl_{n|m}` for the Brundan–Losev–Webster comparison).

## Provenance

This section is secondary and prescribes nothing. A. Ellis's
[`apellis/categorification-lean`](https://github.com/apellis/categorification-lean) (Apache-2.0), at
commit
[`d69b0cf`](https://github.com/apellis/categorification-lean/tree/d69b0cf50f2af257853e890dc5ed039d24fe5339),
formalizes parts of Layers 1–5 under `Categorification/TensorProductCategorification/` and in its
README section "Weighted KLR algebras (Webster, arXiv:1209.2463v4)": Stendhal diagrams as KLR diagrams
over `I ⊕ Fin ℓ` with `Q` extended by `u^{λ_r(i)}`, `v^{λ_r(i)}` (`Stendhal.stendhalQ`,
`Stendhal.StendhalAlgebra`, `Stendhal.TensorProductAlgebra`), the comparison with weighted KLR
algebras, Webster's Thm. 4.38 for homogeneous parameters over a field, the categorical action of
Webster, Thm. 4.31, and Webster, Cor. 5.27. Its relations differ from Layer 1.1 by the signs recorded
in KLRAlgebras, Provenance. Integration of that work follows the README's "Porting existing work".

## References

- B. Webster, *Knot invariants and higher representation theory*, Mem. Amer. Math. Soc. 250 (2017),
  no. 1191; arXiv:1309.3796v3. Numbering of the arXiv version.
- I. Losev, B. Webster, *On uniqueness of tensor products of irreducible categorifications*, Selecta
  Math. 21 (2015), 345–377; arXiv:1303.1336v3. Numbering of arXiv v3.
- B. Webster, *Tensor product algebras, Grassmannians and Khovanov homology*, in Physics and
  Mathematics of Link Homology, Contemp. Math. 680 (2016); arXiv:1312.7357v2.
- B. Webster, *Canonical bases and higher representation theory*, Compos. Math. 151 (2015), 121–166;
  arXiv:1209.0051v5.
- B. Webster, *Weighted Khovanov–Lauda–Rouquier algebras*, Doc. Math. 24 (2019), 209–250;
  arXiv:1209.2463v4.
- M. Mackaay, B. Webster, *Categorified skew Howe duality and comparison of knot homologies*, Adv.
  Math. 330 (2018), 876–945; arXiv:1502.06011v1.
- J. Brundan, I. Losev, B. Webster, *Tensor product categorifications and the super Kazhdan–Lusztig
  conjecture*, Int. Math. Res. Not. IMRN 2017, 6329–6410; arXiv:1310.0349v3.
- B. Elias, G. Williamson, *Diagrammatics for Coxeter groups and their braid groups*, Quantum Topol.
  8 (2017), 413–457; arXiv:1405.4928v2.
- J. Brundan, C. Stroppel, *Highest weight categories arising from Khovanov's diagram algebra I:
  cellularity*, Mosc. Math. J. 11 (2011), 685–722; arXiv:0806.1532.
- C. Stroppel, B. Webster, *Quiver Schur algebras and q-Fock space*, arXiv:1110.1115v2.
- G. Lusztig, *Introduction to quantum groups*, Birkhäuser, 1993.
- R. Rouquier, *2-Kac–Moody algebras*, arXiv:0812.5023.
- S.-J. Kang, M. Kashiwara, *Categorification of highest weight modules via Khovanov–Lauda–Rouquier
  algebras*, Invent. Math. 190 (2012), 699–742; arXiv:1102.4677v4.
- H. Queffelec, D. E. V. Rose, *The sl_n foam 2-category: a combinatorial formulation of
  Khovanov–Rozansky homology via categorical skew Howe duality*, Adv. Math. 302 (2016), 1251–1339;
  arXiv:1405.5920.
- H. Bao, W. Wang, *A new approach to Kazhdan–Lusztig theory of type B via quantum symmetric
  pairs*, Astérisque 402 (2018); arXiv:1310.0103v3.
- C. Snyder, P. Tingley, *The half-twist for U_q(𝔤) representations*, Algebra Number Theory 3 (2009),
  809–834; arXiv:0810.0084.
