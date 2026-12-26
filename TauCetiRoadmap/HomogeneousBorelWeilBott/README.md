# Roadmap: the Borel–Weil–Bott theorem for flag bundles of a split reductive group

**Summary.** The Borel–Weil–Bott theorem computes the cohomology of homogeneous vector bundles on the
flag varieties of a reductive group. The main target of this roadmap is the theorem in families. Let
`G` be a split reductive group, `P` a parabolic subgroup and `𝒫 → S` a `G`-torsor on a scheme. A
representation `V` of `P` gives a sheaf `𝓔(V) = 𝒫 ×^P V` on the flag bundle `𝒫/P`, and the roadmap
computes its higher direct images on `S`. When `S` is a point these are the cohomology groups of a
homogeneous bundle on `G/P`, with their action of `G`. When `G = GL_n` they are the direct images on
the flag bundles of a vector bundle.

Borel and Weil realized the irreducible representations of a compact Lie group in the sections of line
bundles on its flag manifold. Serre reported their unpublished work to the Bourbaki seminar in May
1954. In 1957 Bott treated homogeneous vector bundles and all their cohomology. For an irreducible
representation of a parabolic subgroup over `ℂ`, at most one cohomology group is nonzero. It is an
irreducible representation of `G`, and the Weyl group determines both its degree and its highest
weight. Demazure gave algebraic proofs in 1968 and 1976. Both move from one weight to the next along the
projections from `G/B` to the quotients by the minimal parabolic subgroups, whose fibers are projective
lines. The first isolates this step as a theorem on families of projective lines over any base over `ℚ`,
and notes that it holds wherever the integers up to the degree are invertible. The second takes two pages.

In characteristic `p` the theorem fails. Mumford found the first line bundle on a flag variety with two
nonzero cohomology groups, for `SL₃`. The dominant weights behave well in every characteristic. Kempf proved
in 1976 that their higher cohomology vanishes, and Andersen and Haboush soon found short proofs using the
Frobenius morphism. Demazure's argument still works for weights near `−ρ`. Andersen proved this in 1979,
with a condition only on the positive roots where `λ + ρ` is negative. Later work of Andersen treats the
cohomology over `ℤ`. In rank one it gives integral maps in both directions between the two groups that Bott's
theorem compares. Their composites are multiplication by a factorial, which shows which primes can cause
trouble.

The theorem is often used in families. Weyman states it for the flag bundles of a vector bundle in
characteristic zero, and computes syzygies with it. Jiang extends this form to derived flag schemes of
complexes over any base over `ℚ`. Kapranov, and later Kuznetsov and Polishchuk, used
it to find exceptional collections on homogeneous spaces. Snowden and Wiles used the sections of
dominant line bundles over a general base to lift representations of small norm from characteristic
`p`, as a step towards their theorem on the images of Galois representations. A common setting
for these is the theory of reductive group schemes in SGA 3, retold by Conrad, where `G/P` is
smooth and proper over any base. This roadmap proves the theorem in that setting. The base and the
torsor are arbitrary, and the only condition is that certain binomial coefficients are invertible. Dominant
weights need none.

The main theorems in this roadmap are the following:

1. *Reflection on a `ℙ¹`-fibration.* Let `p : X → Y` be a morphism that becomes the projective
   bundle of a rank-two bundle on a flat cover of `Y`, with relative canonical bundle `ω`, and let
   `L` be a line bundle on `X` of degree `d ≥ 0` on the fibers. There is a canonical map
   `θ_L : R¹p_*(L ⊗ ω^{d+1}) → p_*L`, compatible with base change and with isomorphisms of `(p, L)`.
   It is an isomorphism exactly when the binomial coefficients `binom(d, i)` are invertible on `Y`.
   No rank-two bundle on `Y`, no line bundle of degree one on `X` and no hypothesis on `Y` is needed.
2. *Direct images of associated modules.* Let `G` and a closed subgroup `H` be flat and affine over
   a ring `R`, and `f : 𝒫/H → S` the quotient of a `G`-torsor, assumed to be a scheme. If `S` is
   flat over `R`, then `R^i f_*(𝒫 ×^H V) ≅ 𝒫 ×^G R^i ind_H^G V` for every representation `V` of `H`
   and every `i`.
3. *Bott's theorem for line bundles.* Let `h : 𝒫/B⁻ → S` be the full flag bundle and `λ` a character of the
   maximal torus. Suppose that `(m − 1)!` is invertible on `S`, where `m ≥ 1` is an integer with
   `⟨λ + ρ, β^∨⟩ ≥ −m` for every positive root `β`. If some `⟨λ + ρ, β^∨⟩` is zero, all `R^q h_*𝓛(λ)` vanish.
   Otherwise let `w` be the Weyl group element with `μ = w(λ + ρ) − ρ` dominant. Then `R^q h_*𝓛(λ) = 0` for
   `q ≠ ℓ(w)`, and `R^{ℓ(w)}h_*𝓛(λ) ≅ h_*𝓛(μ)` is the bundle attached to the induced module `∇(μ)` over `ℤ`.
   For `λ` dominant there is no condition on `S`, and this is Kempf's vanishing theorem in families.
4. *Bott's theorem on `G/P`.* Under the same hypothesis, for `λ` dominant for the Levi subgroup of `P`, the
   same rule computes the direct images along `𝒫/P → S` of the bundle of the `P`-representation induced from
   `λ`. Over a field of characteristic zero these are all the irreducible representations of `P`.
5. *Representations with small weights.* Call a dominant weight `λ` *`p`-small* if `⟨λ + ρ, β^∨⟩ ≤ p` for
   every positive root `β`. Let `V` be a representation of `G` on a vector bundle over a scheme `S`, and
   suppose that its dominant weights are `p`-small for every prime `p` that is not invertible on `S`. Then
   `V` is the direct sum of the `∇(λ) ⊗ E_λ` for vector bundles `E_λ` on `S`. Over a field, `V` is a sum of
   absolutely simple modules and lifts to characteristic zero. Over a discrete valuation ring with residue
   characteristic `p`, every invariant lattice splits along the isotypic parts, and an irreducible part has
   irreducible reduction. For a lattice in characteristic zero on which no simple factor of `G` acts
   trivially, `p` is large enough as soon as it is at least the rank.

Items 1 and 2 are independent. The first makes the calculation and works over every base. The second
identifies the answer with a representation, and extends the calculation from line bundles to arbitrary
representations and complexes. For dominant weights item 3 rests on Kempf's theorem. Where the binomial
coefficients for all roots are invertible, Kempf's theorem is not needed. Every scheme over `ℚ` is flat over
`ℚ` and satisfies the hypothesis of item 3, so in characteristic zero no restriction remains. Item 5 is
deduced from the part of item 3 that does not use Kempf's theorem. Bott's theorem and Serre duality give two
descriptions of one cohomology group, and comparing them shows that `∇(λ)` is simple.

Item 5 supplies
[PotentialModularityAndCompatibleSystems](../PotentialModularityAndCompatibleSystems/README.md), whose
theorem on residual irreducibility needs invariant lattices to split along the isotypic parts, with
irreducible reductions, at large primes. [LieGroups](../RepresentationTheory/LieGroups/README.md) asks for
the theorem for line bundles on the flag manifold of a complex group, with an analytic proof of dominant
vanishing. Here the proof is algebraic, the base is arbitrary, and `G/P` and bundles of higher rank are
added. [SchubertGeometry](../SchubertGeometry/README.md) supplies the schemes `G/P` and their twisted forms,
the minimal parabolics, and Kempf's theorem. The associated-module functor comes from
[AutomorphicBundles](../AutomorphicBundles/README.md), and induction and the modules `∇(λ)` from
[ReductiveGroups](../ReductiveGroups/README.md).

Layer 0 collects general facts on direct images, torsors, induction and weights that have no other
owner. Layer 1 treats `ℙ¹`-fibrations and uses no group. Layer 2 treats associated modules and their direct
images for an arbitrary torsor. Layer 3 describes flag bundles of a torsor and their rank-one
projections. Layer 4 proves Bott's theorem for line bundles, and Layer 5 on `G/P`, also when the
group is not split. Layer 6 compares the
result with the complex theorem and with flag bundles of vector bundles. Layer 7 applies it to
representations with small weights over a base.

## Conventions

**Groups.** `R` is a commutative ring. Group schemes over `R` are affine, with coordinate Hopf
algebra `O(G)`. A representation of `G` is an `O(G)`-comodule, with no finiteness condition.
`ind_H^G` is the cotensor induction of ReductiveGroups §1.1, and `R^i ind_H^G` are its right derived
functors (§0.8), for `O(G)` and `O(H)` flat over `R`.

**Split groups.** `G` is split reductive over `ℤ` or over a named ring, with split maximal torus `T`,
character lattice `X`, positive roots `Φ⁺` and simple roots `Δ`. `B⁻ ⊇ T` is the Borel subgroup with roots
`−Φ⁺`. Parabolic subgroups `P` contain `B⁻`, with Levi subgroup `L ⊇ T`, unipotent radical `U` and simple
roots `J ⊆ Δ` of `L`. For `α ∈ Δ`, `P_α` is the parabolic with `J = {α}`. The letter P has three uses:
`P` is any parabolic subgroup that contains `B⁻`, `P_α` is a minimal one, and the script letter `𝒫` is always a
torsor. Put `N = |Φ⁺|`. A split reductive group over a ring `R` is the base change of a split group over
`ℤ`, unique up to isomorphism (ReductiveGroups §9D.3). So Layers 3–5 apply to torsors under it over every `R`-scheme. Only §5.4 treats
reductive group schemes that are not split.

**Weights.** `ρ` is the half-sum of the positive roots. It may lie outside `X`. The integer
`⟨λ + ρ, β^∨⟩ = ⟨λ, β^∨⟩ + ht(β^∨)` is written `n_β(λ)` in §0.10. The dot action is
`s_α • λ = λ − (⟨λ, α^∨⟩ + 1)α` for `α` simple, which preserves `X`. Weights are ordered by `ν ≤ λ` if
`λ − ν` is a sum of positive roots. For `λ` dominant put `∇(λ) = ind_{B⁻}^G λ` and `Δ(λ) = ∇(−w₀λ)^*`, with
`w₀` the longest element of the Weyl group. Over a field, `L(λ)` is the simple representation of highest
weight `λ` (ReductiveGroups §10B).

**Torsors and associated modules.** A `G`-torsor `𝒫 → S` is for the fpqc topology, with `G` acting on the
right. For an `H`-torsor `𝒫` and a representation `V` of `H`, `𝓔(V) = 𝒫 ×^H V` is the quotient of `𝒫 × V` by
`(th, v) ∼ (t, hv)`. A section is a function with `f(th) = h^{-1}f(t)`. For a character `λ ∈ X`, extended to
`B⁻`, `𝓛(λ) = 𝓔(λ)`. On `SL₂/B⁻ = ℙ¹` the fundamental weight gives `𝒪(1)`. SchubertGeometry writes `L(λ)`
for this line bundle. Here `L(λ)` is always a simple representation. LieGroups uses `B⁺` and `L_μ`, which
corresponds to `𝓛(−w₀μ)`.

**Projective bundles.** `ℙ(W)` classifies rank-one quotients of `W`, so `π_*𝒪(1) = W`.

**Cohomology.** `R^q f_*` is `AlgebraicGeometry.Scheme.Hom.higherDirectImage`. An isomorphism is
*natural* if it commutes with isomorphisms of the data and with base change of the base scheme.

## Layer 0: Direct images, torsors and weights

This layer collects the facts that the other layers use and that no other roadmap owns. Sections
0.1–0.6 are about sheaves of modules on schemes. Sections 0.7–0.9 are about torsors, induction and
parabolic subgroups, and §§0.10–0.11 are algebra. Only §0.9 uses a reductive group. The sections are
independent except where *Needs* says otherwise.

For a morphism `p : X → Y`, a module `F` on `X` and a morphism `g : Y′ → Y`, let `p′ : X′ → Y′` and
`F′` be the base changes. *The formation of `R^q p_*F` commutes with `g`* if the base change map
`g^*R^q p_*F → R^q p′_*F′` is an isomorphism.

### 0.1 Direct images on a flat cover

Let `p : X → Y` be quasi-compact and quasi-separated, `F` a quasi-coherent module on `X` and `q ≥ 0`.
Let `Y_i → Y` be flat morphisms that generate an fpqc covering, with base changes `p_i` and `F_i`. Prove:

- `R^q p_*F = 0` if and only if `R^q p_{i*}F_i = 0` for all `i`.
- `R^q p_*F` is finite locally free of rank `r` if and only if every `R^q p_{i*}F_i` is.
- A sequence of quasi-coherent modules on `Y` is exact, and a map of them is an isomorphism, if and
  only if this holds on every `Y_i`.
- If for every `i` the formation of `R^q p_{i*}F_i` commutes with every base change `Y′ → Y_i`, then
  the formation of `R^q p_*F` commutes with every base change `Y′ → Y`.

*Route.* The first two statements are flat base change and fpqc descent. For the last, put
`Y′_i = Y′ ×_Y Y_i`. The base change map for `Y′_i → Y′ → Y` is also the one for `Y′_i → Y_i → Y`. The
maps for `Y′_i → Y′` and `Y_i → Y` are isomorphisms by flat base change, and the one for `Y′_i → Y_i`
is an isomorphism by hypothesis. So the map for `Y′ → Y` becomes an isomorphism on every `Y′_i`.

*Source:* Stacks Project, Lemma 30.5.2 (Tag 02KH), for flat base change.

*Needs:* SchemeAndStackFoundations §§1.1 and 2.6; Tau Ceti
`CategoryTheory.IsPullback.isIso_higherDirectImageBaseChange_app`,
`CategoryTheory.CommSq.isIso_higherDirectImageBaseChange_app_horiz_comp_iff_of_flat`, for the last step,
`AlgebraicGeometry.Scheme.Modules.Hom.isIso_of_fpqc`,
`AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree_iff_forall_pullback_of_mem_fpqcTopology`.

**Checks.**

- `Y = Spec ℤ` and `Y₁ = Spec ℚ`: `Y₁ → Y` is flat and not a cover, and `ℤ/2` vanishes on `Y₁`.
- The base changes `Y′ → Y` need not be flat. For `p` the identity of `Spec ℤ` and `F = ℤ/2`,
  formation commutes with every base change, although `F` is not flat.
- `Y₁ = Spec ℂ → Y = Spec ℝ` and `p` the real conic `x² + y² + z² = 0`: `p_*𝒪` has rank one, because
  `H⁰(ℙ¹_ℂ, 𝒪) = ℂ`.

### 0.2 One nonzero row

Let `F : 𝒜 → ℬ` and `G : ℬ → 𝒞` be left exact additive functors of abelian categories, `𝒜` and `ℬ`
with enough injectives, such that `F` maps injective objects to `G`-acyclic objects. Let `a ≥ 0` and
let `A` be an object with `R^q F(A) = 0` for `q ≠ a`. Prove:

- `R^{n+a}(G ∘ F)(A) ≅ R^n G(R^a F(A))` for all `n ≥ 0`, and `R^n(G ∘ F)(A) = 0` for `n < a`. The
  isomorphism is natural in `A`.
- For morphisms of schemes `p : X → Y` and `g : Y → S` and any module `M` on `X` with `R^q p_*M = 0`
  for `q ≠ a`: `R^{n+a}(gp)_*M ≅ R^n g_*(R^a p_*M)` for `n ≥ 0`, and `R^n(gp)_*M = 0` for `n < a`.
- The isomorphism for schemes is compatible with base change. Let `X′ → X`, `Y′ → Y` and `S′ → S` form
  commutative squares with `p`, `g` and with `p′ : X′ → Y′`, `g′ : Y′ → S′`, and let `M′` be the pullback
  of `M`. If also `R^q p′_*M′ = 0` for `q ≠ a`, the base change map of `R^{n+a}(gp)_*M` is that of
  `R^n g_*(R^a p_*M)` followed by `R^n g′_*` of the base change map from the pullback of `R^a p_*M` to
  `R^a p′_*M′`.
- If all `R^q F(A)` vanish, so do all `R^n(G ∘ F)(A)`.

*Route.* Let `A → I^•` be an injective resolution and `K^• = F(I^•)`. The terms `K^n` are `G`-acyclic, and
`K^•` is exact except in degree `a`. The boundaries `B^n` for `n ≤ a` are `G`-acyclic, by induction from
`B^0 = 0`. The cycles `Z^a` have the resolution `K^a → K^{a+1} → ⋯` by `G`-acyclic objects, and
`0 → B^a → Z^a → R^a F(A) → 0` is exact. So `R^n G(Z^a)`, and hence `R^n G(R^a F(A))` for `n ≥ 1`, is the
cohomology of `G(K^•)` in degree `n + a`. For `n = 0` divide by `G(B^a)`. This is the case of one nonzero
row of the spectral sequence of a composite functor (Tau Ceti
`CategoryTheory.Functor.rightDerivedCompSpectralSequence`), but the argument does not use it. For schemes,
`p_*` maps injective modules to flasque ones, which are acyclic for `g_*`. No flatness of `p` is needed.
For base change, `Rp_*M` and `Rp′_*M′` each have one cohomology module, in degree `a`. So the base change map
from the derived pullback of the first to the second factors through its top cohomology, the pullback of
`R^a p_*M`. Then apply `Rg′_*` and the naturality of base change for `g`.

*Source:* Andersen (1979a), Corollary 1.3, for `G/B → G/P` over an algebraically closed field. The
compatibility with base change is added here.

*Needs:* Mathlib `CategoryTheory.Functor.rightDerived`; Tau Ceti
`CategoryTheory.Functor.rightAcyclic`, `CategoryTheory.ShortComplex.ShortExact.rightAcyclic_X₃`,
`CategoryTheory.Functor.rightDerivedObjIsoOfAcyclicResolution`,
`CategoryTheory.Functor.rightDerivedCompObjIsoOfRightAcyclic`,
`AlgebraicGeometry.Scheme.Modules.isFlasque_of_injective`,
`AlgebraicGeometry.Scheme.Modules.isFlasque_pushforward`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isFlasque`.

**Checks.**

- `a = 0` is Tau Ceti's comparison for an `F`-acyclic object.
- *Direction of the shift.* For `p : ℙ¹_k → Spec k`, `M = ω` and `g` the identity, `a = 1`,
  `(gp)_*ω = 0` and `R¹(gp)_*ω = k`.
- `S = Y` and `g` the identity: the statement is `R^a p_*M = R^a p_*M`, and zero elsewhere.

### 0.3 Pairings on direct images

Let `f : X → Y` be a morphism of schemes and `M ⊗ N → K` a pairing of modules on `X`. Construct for
every `q ≥ 0` a pairing

    f_*M ⊗ R^q f_*N → R^q f_*K

that sends `s ⊗ x` to the image of `x` under multiplication by the section `s`. Prove:

- For `q = 0` it is multiplication of sections. It is natural in `M`, `N`, `K` and in `(f, M, N, K)`
  under base change. It commutes with the connecting maps of short exact sequences
  `0 → N′ → N → N″ → 0` and `0 → K′ → K → K″ → 0` that are paired compatibly with `M`.
- If `M = f^*E` with `E` finite locally free on `Y`, and `K = f^*E ⊗ N`, then the composite of
  `E ⊗ R^q f_*N → f_*f^*E ⊗ R^q f_*N` with the pairing is the projection formula.
- If `f_*M` is finite locally free, the pairing has a transpose
  `R^q f_*N → (f_*M)^∨ ⊗ R^q f_*K`. It is the map on direct images of
  `N → f^*(f_*M)^∨ ⊗ K`, followed by the projection formula.

*Needs:* Tau Ceti `AlgebraicGeometry.Scheme.Hom.higherDirectImage`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso`.

**Checks.**

- `ℙ¹_R` with `M = 𝒪(1)`, `N = 𝒪(−3)` and `K = 𝒪(−2)`: `H⁰(𝒪(1)) ⊗ H¹(𝒪(−3)) → H¹(𝒪(−2)) = R` is a
  perfect pairing of free modules of rank two.
- `ℙ¹_R` with `M = N = 𝒪(−1)`: all three modules are zero for `q = 0`, and for `q = 1` the target is
  `R`. So the pairing need not be perfect or surjective.

### 0.4 The diagonal of a smooth relative curve

Let `π : C → T` be smooth and separated of relative dimension one, `Ω_π` its sheaf of differentials
and `s : T → C` a section with ideal sheaf `𝒪(−s)`. Prove:

- `s` is a relative effective Cartier divisor, and `t ↦ dt` for `t ∈ 𝒪(−s)` induces an isomorphism
  `s^*𝒪(−s) ≅ s^*Ω_π`.
- The *residue sequence* `0 → Ω_π → Ω_π(s) → s_*𝒪_T → 0` is exact, where the second map sends `dt/t` to
  `1` for a local equation `t` of `s`. It stays exact after every base change on `T`, and is compatible
  with it and with isomorphisms of `(C, π, s)`.
- Let `p : X → Y` be smooth and separated of relative dimension one. The diagonal `δ` is a section of
  `pr₂ : X ×_Y X → X`, and `Ω_{pr₂} = pr₁^*Ω_p`. So `𝒪(−δ)|_δ ≅ Ω_p` by
  `a ⊗ 1 − 1 ⊗ a ↦ da`, and for line bundles `L`, `K` on `X` and `n ∈ ℤ`

      ((L ⊠ K)(−nδ))|_δ ≅ L ⊗ K ⊗ Ω_p^{⊗n}.

- Exchange of the two factors of `X ×_Y X` acts on `𝒪(−δ)|_δ` by `−1`.
- *The connecting map of a section.* Here `f : V → Z` is any morphism, with a section `s` that is a closed
  immersion with ideal `J`. For a vector bundle `E` on `V`, the sequence `0 → E ⊗ J → E → s_*s^*E → 0`
  gives a map `s^*E → R¹f_*(E ⊗ J)`, natural in `E`. It is an isomorphism if `f_*E = R¹f_*E = 0`. Since
  `s_*s^*E` is flat over `Z`, the sequence and the map are compatible with every base change on `Z`.

*Sign.* The comparison of `Ω_p` with the conormal sheaf of the diagonal in the Stacks Project,
Lemma 10.131.13 (Tag 00RW), sends `da` to `1 ⊗ a − a ⊗ 1`. It differs from the one above by `−1`.

*Needs:* StableReduction §0.1, for `Ω_π` over a base that is not affine; Tau Ceti
`AlgHom.kerCotangentEquivTensorKaehler` and `AlgHom.kerCotangentEquivTensorKaehler_toCotangent`, for the
first isomorphism when `C` and `T` are affine,
`AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier`,
`AlgebraicGeometry.Scheme.Hom.isRelativeEffectiveCartier_ker_of_smoothOfRelativeDimension`,
`AlgebraicGeometry.Scheme.IdealSheafData.dualSheafSection`,
`AlgebraicGeometry.Scheme.Hom.conormal`,
`AlgebraicGeometry.Scheme.IdealSheafData.shortExact_tensor_toPushforwardSubscheme`,
`CategoryTheory.Functor.rightDerivedδ`.

**Checks.**

- `X = ℙ¹` over `Y = Spec R`: `𝒪(−δ) ≅ 𝒪(−1, −1)`, whose restriction to the diagonal is `𝒪(−2) ≅ Ω`.
- `C = 𝔸¹_R` and `s = 0`: the second map is the coefficient of `dt/t`. Replacing `t` by `ut` with `u` a
  unit does not change it, since `du/u` is regular.
- A section of a nodal curve through the node is not a Cartier divisor. So smoothness along `s` is
  needed.

### 0.5 Base change for complexes of flat modules

Let `R` be a ring, `C^•` a complex of `R`-modules with `C^n = 0` for `n` large, and `i` an integer such
that `C^j` and `H^j(C^•)` are flat over `R` for all `j > i`. Prove:

- `H^i(C^•) ⊗_R M → H^i(C^• ⊗_R M)` is an isomorphism for every `R`-module `M`. In particular
  `H^i(C^•) ⊗_R R′ ≅ H^i(C^• ⊗_R R′)` for every `R`-algebra `R′`.
- Let `X` be quasi-compact and separated over `Spec R` and `F` a quasi-coherent module on `X`, flat over
  `R`. If `H^j(X, F)` is flat over `R` for all `j > i`, then `H^i(X, F) ⊗_R R′ ≅ H^i(X_{R′}, F_{R′})`
  for every `R`-algebra `R′`.

*Route.* By descending induction on `n > i`, the modules `Z^n`, `B^n` and `C^n/B^n` are flat. This is
clear for `n` large. If `B^{n+1}` is flat, so is `Z^n`, as the kernel of `C^n → B^{n+1}`. Then `B^n` is
flat as the kernel of `Z^n → H^n`, and `C^n/B^n` is an extension of `B^{n+1}` by `H^n`. Now
`C^{i+1}/B^{i+1}` is flat, which is the hypothesis of the comparison in Tau Ceti. For the second
statement take the ordered Čech complex of a finite affine cover, which is zero in large degrees.

*Needs:* SchemeAndStackFoundations §2.6; Tau Ceti
`HomologicalComplex.homologyBaseChange_bijective_of_flat_quotient`,
`HomologicalComplex.flat_cycles_of_flat_X_of_flat_cokernel` and
`HomologicalComplex.flat_cycles_iff_flat_cokernel_iCycles_of_flat_homology`, for the steps of the induction,
`AlgebraicGeometry.Scheme.Modules.flat_cechComplexFunctor_obj_X_of_flat_stalk`.

**Checks.**

- `ℤ → ℤ`, multiplication by `p`, in degrees `0` and `1`: `H¹ = ℤ/p` is not flat. `H⁰ = 0`, but
  `H⁰(C ⊗ 𝔽_p) = 𝔽_p`. In degree `1` the statement holds, since there is no condition on `H¹` itself.
- *`C^n = 0` for `n` large is used.* Over `R = k[t]/(t²)` the complex `⋯ → R → R → ⋯` with every
  differential equal to `t` is exact, and its reduction modulo `t` is not.

### 0.6 Linearized modules

Let `Γ` be a group scheme over `S₀` acting on an `S₀`-scheme `X`, with action `a` and projection `pr₂`
from `Γ × X` to `X`. A `Γ`-linearized module is Tau Ceti's: a module `F` with an isomorphism
`φ : a^*F ≅ pr₂^*F` that satisfies the cocycle condition. Prove:

- *Operations.* Linearized modules have pullbacks along equivariant maps, tensor products and, for
  finite locally free modules, duals. The canonical isomorphisms between these are equivariant. If
  `p : X → Y` is equivariant, smooth and separated of relative dimension one, `Ω_p` is linearized and
  the isomorphisms and the sequence of §0.4 for the diagonal are equivariant.
- *Direct images.* Let `p : X → Y` be equivariant, quasi-compact and quasi-separated, and `F` a
  linearized quasi-coherent module on `X`. Suppose that `Γ` is flat over `S₀`, or that the formation of
  `R^q p_*F` commutes with every base change. Then `R^q p_*F` has a unique linearization that the base
  change maps for `a` and `pr₂` carry to `R^q(1 × p)_*φ`. It is functorial in `F`, and compatible
  with the pairings of §0.3 and with the projection formula. It is compatible with the isomorphisms of
  §0.2 if `Γ` is flat over `S₀`, or if the formation of all `R^q p_*F` and of the other direct images in
  them commutes with every base change. It is compatible with the connecting maps of a short exact sequence
  that stays exact on `Γ × X`. This holds if `Γ` is flat over `S₀`, or if the last term of the sequence is
  flat over `S₀` or over `Y`.
- *Cohomology.* If `Γ = Spec H` is flat and affine over `S₀ = Spec R`, linearized quasi-coherent
  modules on `Spec R` are `H`-comodules. So `H^q(X, F)` is an `H`-comodule for `X` quasi-compact and
  quasi-separated over `R` and `F` linearized and quasi-coherent, and the maps above are maps of
  comodules.
- *Free actions.* If `π : 𝒫 → S` is a torsor under a flat affine group scheme `Γ`, then `π^*` is an
  equivalence from quasi-coherent modules on `S` to linearized quasi-coherent modules on `𝒫`, where
  `g ∈ Γ` acts on the left by `t ↦ tg^{-1}`. If a second group scheme `Γ′` acts on `𝒫` and `S` such that
  `π` is equivariant, and commutes with `Γ` on `𝒫`, this is an equivalence from `Γ′`-linearized modules on `S` to `Γ × Γ′`-linearized modules on `𝒫`.

*Route.* For flat `Γ` the maps `a` and `pr₂` are flat, as are the three maps `Γ × Γ × Y → Γ × Y`, so all
base change maps needed for `φ` and for its cocycle condition are isomorphisms. The last item is fpqc
descent along `π`, since `𝒫 ×_S 𝒫 ≅ 𝒫 × Γ`.

*Conventions.* `φ` maps the fiber of `F` at `gx` to the fiber at `x`. So `g` acts on the comodule of a
linearized module on `Spec R` by the inverse of `φ` at `g`. This gives a left action.

*Needs:* §§0.2, 0.3 and 0.4; SchemeAndStackFoundations §1.1; Tau Ceti
`TauCeti.SchemeAction.Linearization`, `TauCeti.SchemeAction.LinearizedModules`,
`CategoryTheory.CommSq.higherDirectImageBaseChange_horiz_comp`,
`TauCeti.ComoduleCat`; EquivariantIntersectionTheory §1.1, for the operations on invertible modules.

**Checks.**

- `𝔾_m` acting on `𝔸¹ = Spec R[x]` by scaling, `F = 𝒪` with the trivial linearization: `g` maps a
  function `f` to `f(g^{-1}x)`, so `x` has weight `−1`.
- `Γ = GL(W)` on `ℙ(W)` and `F = 𝒪(1)`: `H⁰ = W` as a representation. With `φ` in place of `φ^{-1}`
  one would obtain a right action.
- `PGL₂` acts on `ℙ¹` and on `Ω`, and `𝒪(1)` has no `PGL₂`-linearization. So a formula for the
  linearization of `Ω` through `𝒪(1)` is not available.

### 0.7 The quotient of a torsor by a subgroup

Let `G` be a flat affine group scheme over a ring `R`, `H ⊆ G` a flat closed subgroup scheme, `S` an
`R`-scheme and `𝒫 → S` a right `G`-torsor for the fpqc topology. *`𝒫/H` is a scheme* if there are an
`S`-scheme `X` and an `S`-morphism `j : 𝒫 → X` that is an `H`-torsor. Prove:

- `X` is then unique up to a unique isomorphism, and `j` is the quotient of `𝒫` by `H` in the category
  of schemes. Its formation commutes with every base change `S′ → S`.
- *Sections.* For `T → S`, the maps `T → X` over `S` correspond to the `H`-subtorsors `𝒬 ⊆ 𝒫_T`, by
  `𝒬 = 𝒫_T ×_X T`. For such a `𝒬` the map `𝒬 ×^H G → 𝒫_T` is an isomorphism.
- *Local form.* Suppose that `G/H` is a scheme over `R`. If `𝒫` has a section over `T`, then
  `X_T ≅ G/H × T`. So `X → S` has every property of `G/H → Spec R` that is stable under base change and
  descends along fpqc coverings: it is quasi-compact, separated, flat, smooth of relative dimension `n`,
  proper or affine if `G/H → Spec R` is.
- *Existence.* Suppose that `G/H` is a scheme over `R`. Then `𝒫/H` is a scheme if `𝒫` is trivial locally
  for the Zariski topology, if `G/H` is affine over `R`, or if `G/H` is quasi-compact over `R` and has a
  `G`-linearized relatively ample line bundle.
- *Two subgroups.* Let `H ⊆ H′ ⊆ G` be flat closed subgroups such that `𝒫/H`, `𝒫/H′` and `H′/H` are
  schemes. The pullback of `𝒫/H → 𝒫/H′` along `𝒫 → 𝒫/H′` is the projection `𝒫 × H′/H → 𝒫`.
- *Induced quotient torsors.* If `H = U ⋊ L` with `U` and `L` flat, and `𝒫/H` is a scheme, then `𝒫/U` is a
  scheme, affine over `𝒫/H`, and `𝒫/U → 𝒫/H` is an `L`-torsor.

*Route.* For uniqueness and sections use descent of morphisms along `j`. For existence descend `G/H × 𝒫`
from `𝒫` to `S`, by descent of affine morphisms or, with an ample line bundle, by the polarized descent of
Tau Ceti. It applies because `𝒫 → S` is affine, flat and surjective. `𝒫/U` is `𝒫 ×^H L`, which is affine
over `𝒫/H` by descent along `𝒫 → 𝒫/H`.

*Needs:* SchemeAndStackFoundations §§1.1, 1.1a and 1.15–1.16; Tau Ceti
`CategoryTheory.GrothendieckTopology.IsTorsor`,
`CommHopfAlgCat.isTorsor_representedQuotientProjection`,
`CommHopfAlgCat.representedQuotientReductionEquiv`,
`TauCeti.DescentDatum.exists_baseChange_hom_isIso_and_isRelativelyAmple_invertibleSheaf_of_isRelativelyAmple`,
which descends a scheme together with a relatively ample line bundle.

**Checks.**

- `𝒫 = G` and `S = Spec R`: `X = G/H`, and the sections statement is Tau Ceti's
  `representedQuotientReductionEquiv`.
- `G = GL₂`, `H` the subgroup that preserves the line `R e₁`, and `𝒫` the frame torsor of a bundle `E`:
  sections of `𝒫/H` are the line subbundles of `E` with locally free quotient. If `E` has no such line
  subbundle over `S`, then `𝒫/H → S` has no section, although `G/H → Spec R` has one.
- `H = G`: `X = S`. `H = 1`: `X = 𝒫`.

### 0.8 Induction in all degrees

Let `H → G` be a homomorphism of flat affine group schemes over a ring `R`, for example a closed
subgroup. `ind_H^G` is the functor of ReductiveGroups §1.1 from representations of `H` to
representations of `G`. It is left exact, and the source has enough injectives. Define `R^i ind_H^G` as
its right derived functors. Prove:

- *Cofree modules.* For every `R`-module `M`, `ind_H^G(M ⊗ O(H)) ≅ M ⊗ O(G)`, naturally for all maps of
  `H`-representations between cofree modules, and `R^i ind_H^G(M ⊗ O(H)) = 0` for `i > 0`.
- *Flat base change.* `R^i ind_H^G(V) ⊗_R R′ ≅ R^i ind_{H_{R′}}^{G_{R′}}(V ⊗_R R′)` for `R′` flat
  over `R`.
- *Tensor identity.* `R^i ind_H^G(M ⊗ V) ≅ M ⊗ R^i ind_H^G(V)` for a representation `M` of `G` that is
  flat over `R`, naturally in `V`.
- *Transitivity.* Let `H → H′ → G` be homomorphisms of flat affine group schemes. If
  `R^j ind_H^{H′}(V) = 0` for `j ≠ a`, then `R^{i+a} ind_H^G(V) ≅ R^i ind_{H′}^G(R^a ind_H^{H′} V)` for
  `i ≥ 0`, and `R^i ind_H^G(V) = 0` for `i < a`.

*Route.* For cofree modules take an injective resolution of the `R`-module `M` and tensor it with
`O(H)`. An injective representation is a direct summand of a cofree module, so tensoring with `M` and
flat base change map injectives to acyclic objects. Transitivity is §0.2.

*Sources:* Jantzen (1985), I.4.2, I.4.5(c), I.4.7(b), I.4.8 and I.4.13(b); Andersen (1983), Lemma 1.13,
Proposition 1.16 and Theorem 1.18, over a principal ideal domain.

*Needs:* §0.2; ReductiveGroups §1.1; Tau Ceti `TauCeti.ComoduleCat.inducedFunctor`,
`TauCeti.ComoduleCat.instEnoughInjectivesOfFlat`, `TauCeti.ComoduleCat.retractCofreeOfInjective`,
`TauCeti.Comodule.inducedBaseChangeEquiv`, `TauCeti.Comodule.tensorInducedIso`,
`CoalgHom.inducedTransHom`, `CoalgHom.preservesInjectiveObjects_inducedFunctor`, and
`CategoryTheory.Adjunction.rightDerivedTensorIdentityIso`, which is the tensor identity for `M` finitely
generated and projective.

**Checks.**

- `H = 1`: `ind(M) = M ⊗ O(G)` is exact. `H = G`: the identity.
- `G = 1` and `H = 𝔾_a` over a field `k`: `R^i ind` is rational cohomology, and `H¹(𝔾_a, k) ≠ 0`. A
  cofree module that is not injective is still acyclic: `ℤ[t]` for `𝔾_a` over `ℤ`.
- *Flatness of `R′` is used.* For `SL₂` over `ℤ` and the extension of `ℤ` by the character of weight
  `−2` with class `p`, `ind` is zero over `ℤ` and not over `𝔽_p`.

### 0.9 Parabolic subgroups over `ℤ`

Let `G` be split reductive over `ℤ`, with `T`, `X`, `Φ⁺` and `Δ` as in the conventions, and `P ⊇ B⁻` the
parabolic subgroup attached to `J ⊆ Δ`. Prove, over `ℤ` and hence after every base change:

- `P = P_G(ν)` for a cocharacter `ν` of `T` with `⟨α, ν⟩ = 0` for `α ∈ J` and `⟨α, ν⟩ < 0` for
  `α ∈ Δ ∖ J`. Put `L = Z_G(ν)` and `U = U_G(ν)`. Multiplication is an isomorphism of schemes
  `L × U → P`, `U` is normal in `P` and smooth with connected unipotent fibers, and `P = L ⋉ U`.
- `L` is split reductive with maximal torus `T`, root datum `(X, Φ_J, X^∨, Φ_J^∨)` and simple roots `J`,
  where `Φ_J` is the set of roots in the span of `J`. `B⁻ ∩ L` is its Borel subgroup with roots
  `−(Φ⁺ ∩ Φ_J)`, and `B⁻ = (B⁻ ∩ L) ⋉ U`.
- The inclusion of `L` induces an isomorphism `L/(B⁻ ∩ L) ≅ P/B⁻`.
- Restriction to `T` identifies the characters of `B⁻` with those of `T`, and restriction to `L` those of `P`
  with those of `L`. In particular every `λ ∈ X` extends uniquely to a character of `B⁻`. Over a nonzero ring it
  extends to `P` if and only if `⟨λ, α^∨⟩ = 0` for all `α ∈ J`.
- For a representation `V` of `B⁻ ∩ L`, inflated to `B⁻` through `B⁻/U`, `R^i ind_{B⁻}^P(V)` is the
  inflation to `P` of `R^i ind_{B⁻ ∩ L}^L(V)`.

*Route.* The dynamic method gives the first item over every ring. The roots of `L` are the roots `β` with
`⟨β, ν⟩ = 0`, which is `Φ_J` because every positive root is a combination of simple roots with coefficients
`≥ 0`. Whether `L` is reductive and `B⁻ ∩ L` is a Borel subgroup can be checked on geometric fibers, where
ReductiveGroups §7.3 treats Levi subgroups. For the last item, `O(P)` and `O(B⁻)` are cofree as
representations of `U`, so `ind_U^P` and `ind_U^{B⁻}` are exact. The inflation of `M ⊗ O(B⁻ ∩ L)` is
`ind_U^{B⁻} M`, so by transitivity it is acyclic for `ind_{B⁻}^P`, with value the inflation of `M ⊗ O(L)`.
The statement on characters is Tau Ceti's equivalence between the characters of `P_G(ν)` and of `Z_G(ν)`, for
`P` and for `B⁻`. It holds over every ring, also with nilpotent elements, because a character of `P_G(ν)` is
unchanged by conjugation by `ν(t)`, and so by its limit.

For the subgroups of a cocharacter Tau Ceti also has that `U` is normal
(`BialgHom.isNormal_unipotentDefiningHopfIdeal_map_parabolic`), smooth over a Noetherian ring
(`BialgHom.smoothCommHopfAlgProperty_quotient_unipotentDefiningHopfIdeal`) and, over a field, connected and
unipotent (`BialgHom.isUnipotentRadicalCandidate_unipotentDefiningHopfIdeal_map_parabolic`). So the first item
asks for `P = P_G(ν)`.

*Source:* Conrad, *Reductive group schemes*, Theorem 4.1.7, Proposition 5.2.3 and Proposition 5.4.5.

*Needs:* §0.8; SchubertGeometry §1.0; ReductiveGroups §§7.3, 9D.4 and 9D.5; Tau Ceti
`TauCeti.Cocharacter.parabolicDefiningHopfIdeal`, `TauCeti.Cocharacter.leviDefiningHopfIdeal`,
`BialgHom.unipotentDefiningHopfIdeal`, `BialgHom.parabolicCoordinateAlgEquiv`,
`BialgHom.parabolicCharacterEquivLevi`.

**Checks.**

- `P = B⁻`: `J = ∅`, `L = T` and `U` is the unipotent radical of `B⁻`. `P = G`: `ν = 0` and `U = 1`.
- `GL₃` with `J = {α₁}`: `L = GL₂ × GL₁`, and `P/B⁻ ≅ ℙ¹`.
- *Sign.* `P_G(ν)` contains the root group of `β` when `⟨β, ν⟩ ≥ 0`. With `⟨α, ν⟩ > 0` for
  `α ∈ Δ ∖ J` it would contain `B⁺`.

### 0.10 Weights shifted by `ρ`

Let `(X, Φ, X^∨, Φ^∨)` be a reduced root datum with simple roots `Δ`. For `λ ∈ X` and `β ∈ Φ` put

    n_β(λ) = ⟨λ, β^∨⟩ + ht(β^∨),

where `ht(β^∨)` is the sum of the coefficients of `β^∨` in the simple coroots. This is
`⟨λ + ρ, β^∨⟩`, and it is an integer although `ρ` may lie outside `X`. The Weyl group acts on `X` by the
dot action `w • λ = w(λ + ρ) − ρ`. Call `λ` *singular* if some `n_β(λ)` is zero and *regular* otherwise.
Prove:

- `n_{−β}(λ) = −n_β(λ)`, and `n_β(w • λ) = n_{w^{-1}β}(λ)`. So the family of the `|n_β(λ)|`, `β ∈ Φ⁺`, is
  unchanged up to order under the dot action.
- `s_β • λ = λ − n_β(λ)β` for every root `β`. So `λ` is singular if and only if some reflection fixes it.
- If `λ` is regular there is a unique `w` with `w • λ` dominant, and `ℓ(w)` is the number of
  `β ∈ Φ⁺` with `n_β(λ) < 0`.
- Put `Φ(λ) = {β ∈ Φ⁺ : n_β(λ) < 0}`. If `α` is simple and `n_α(λ) < 0`, then
  `Φ(s_α • λ) = s_α(Φ(λ) ∖ {α})`, and `n_{s_αβ}(s_α • λ) = n_β(λ)`. So the set loses one element and the other
  values do not change.
- Starting from any `λ`, apply such steps as long as possible. They end after finitely many steps. If
  `λ` is regular the last weight is dominant. If `λ` is singular it satisfies `n_α = 0`, that is
  `⟨·, α^∨⟩ = −1`, for a simple root `α`.
- For `μ` dominant, all `n_β(w₀ • μ)` with `β ∈ Φ⁺` are negative, and `ℓ(w₀) = |Φ⁺|`.

*Route.* The third item: put `μ = w • λ`. Then `n_β(λ) = n_{wβ}(μ)`, which is negative exactly when
`wβ` is. The fourth: `s_α` permutes `Φ⁺ ∖ {α}`.

*Needs:* Mathlib `RootPairing.Base.height`; Tau Ceti `RootPairing.latticeDotAction`,
`RootPairing.two_smul_latticeDotAction_add`, `RootPairing.latticeDotAction_ofIdx_eq_self_iff`,
`RootPairing.eq_one_of_latticeDotAction_mem_dominantChamber`,
`RootPairing.exists_latticeDotAction_mem_dominantChamber_or`,
`TauCeti.coroot'_twoWeylVector_eq_two_mul_height_flip`,
`TauCeti.length_weylCoxeterSystem_eq`.

**Checks.**

- `PGL₂` with root `α`: `X = ℤα`, `⟨α, α^∨⟩ = 2` and `ht(α^∨) = 1`. So `n_α(kα) = 2k + 1` is odd, and
  every weight is regular.
- `ht` is the height of the coroot. For `B₂` with `β` the highest short root, `ht(β) = 2` and
  `ht(β^∨) = 3`. The height of the root gives a wrong set of singular weights.
- `λ = 0`: `n_β = ht(β^∨) > 0` for `β > 0` and `w = 1`. `λ = −2ρ`: `n_β = −ht(β^∨)` and `w = w₀`.

### 0.11 The binary copairing

Let `W` be a vector bundle of rank two on a scheme `Y` and `d ≥ 0`. The map
`⋀²W → W ⊗ W`, `x ∧ y ↦ x ⊗ y − y ⊗ x`, has a `d`-th power in the commutative algebra
`Sym W ⊗ Sym W`,

    c_d : (det W)^{⊗d} → Sym^d W ⊗ Sym^d W.

Prove:

- `c_d` is natural in isomorphisms of `W` and compatible with base change. For a local basis `x, y`,

      c_d((x ∧ y)^d) = ∑_{i=0}^d (−1)^i binom(d, i) x^{d−i}y^i ⊗ x^i y^{d−i}.

- The map `(Sym^d W)^∨ ⊗ (det W)^{⊗d} → Sym^d W` given by `c_d` is an isomorphism if and only if
  `binom(d, i)` is invertible on `Y` for `0 ≤ i ≤ d`. For `W` free with basis `x, y` this map is, up to the
  sign `(−1)^d`, Tau Ceti's `TauCeti.binaryFormDual`, and `TauCeti.binaryFormDualEquiv` is the "if"
  direction. Over a field the equivalence is Tau Ceti's
  `TauCeti.SpecialLinear.dualBinaryFormsHom_bijective_iff`. Prove the converse over every ring, and the
  statement for bundles.
- Let `Γ^d W ⊆ W^{⊗d}` be the symmetric tensors, and use `W ≅ W^∨ ⊗ det W` to identify
  `(Sym^d W)^∨ ⊗ (det W)^{⊗d}` with `Γ^d W`. The map becomes, up to the sign `(−1)^d` that depends on
  the choice of this isomorphism, the composite `Γ^d W → W^{⊗d} → Sym^d W`. It sends
  `x^{[a]}y^{[b]}` to `binom(d, a)x^a y^b` for `a + b = d`.
- For `m ≥ 1`, all `binom(d, i)` with `0 ≤ i ≤ d < m` are invertible in a ring if and only if
  `(m − 1)!` is.
- For a prime `p`, all `binom(d, i)` with `0 ≤ i ≤ d` are prime to `p` if and only if `d + 1 = c p^k`
  with `1 ≤ c < p` and `k ≥ 0`.

The last item is `Nat.forall_not_dvd_choose_iff` in Tau Ceti, where `c = p` is also allowed.

*Sources:* Andersen (1979a), Lemma 2.3 and Corollary 2.2(i), for the last item; Andersen and Kulkarni,
Lemma 3.6(c), and Andersen (1983), §3, for maps over `ℤ` with the coefficients `binom(d, i)`; Demazure (1968),
no. 2, for a map in the opposite direction, which is an isomorphism when `1, …, d` are invertible.

*Needs:* DerivedModuleAlgebra §0.DP.2, for `Γ^d` and its base change; Mathlib `SymmetricAlgebra`,
`Nat.choose`; Tau Ceti `DividedPowerAlgebra.symmetricTensorEquiv`, which identifies `Γ^d` of a projective module
with the symmetric tensors, `Nat.forall_not_dvd_choose_iff`,
`TauCeti.binaryFormDual`, `TauCeti.binaryFormDualEquiv`,
`TauCeti.SpecialLinear.dualBinaryFormsHom_bijective_iff`,
`TauCeti.SpecialLinear.tensorMap_subtype_binaryFormsInvariantTensor`, for the formula for `c_d` in a basis,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.symmetricPower`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.determinant`.

**Checks.**

- `d = 0`: `c_0 = 1`. `d = 1`: `W^∨ ⊗ det W ≅ W` over every base.
- `d = 2` over `𝔽₂`: the coefficients are `1, 0, 1`, and the map has rank two.
- `d = 3` over `𝔽₂`: the coefficients `1, −3, 3, −1` are units, although `3! = 0`.
- `d = p − 1` satisfies the last condition with `c = 1` and `k = 1`, and `d = p` does not, since
  `p + 1 = c p^k` is impossible.

## Layer 1: `ℙ¹`-fibrations

This layer uses no reductive group and no hypothesis on the base. It owns the theorem for a general
`ℙ¹`-fibration. For the projections `G/B⁻ → G/P_α` the torus characters on the fibers and the Demazure
operators are SchubertGeometry §3.3.

### 1.1 Fibrations and fiber degree

A *`ℙ¹`-fibration* is a morphism `p : X → Y` for which there are flat morphisms `Y_i → Y`, forming an fpqc
cover, and bundles `W_i` of rank two on `Y_i`, with `X ×_Y Y_i ≅ ℙ(W_i)` over `Y_i`. Being
quasi-compact and being separated are local on `Y` and descend along faithfully flat morphisms of affine
schemes, so `p` has both properties (Stacks Project, Lemmas 35.23.1 and 35.23.6, Tags 02KQ and 02KU).

A line bundle `L` on `X` has *fiber degree* `d` if, for some such cover, it becomes isomorphic to `𝒪(d)`. If
`Y` is not empty, `d` is unique. Prove:

- *Fiber criterion.* A line bundle on `X` has fiber degree `d` if and only if it becomes `𝒪(d)` on `ℙ¹_K` for
  every field `K`, every `Spec K → Y` and every isomorphism `X ×_Y Spec K ≅ ℙ¹_K`. So one flat cover, after
  a Zariski refinement, serves for any finite number of line bundles.
- The definition is stable under base change. `p` is smooth and proper of relative dimension `1`, and
  `ω = Ω_p` has fiber degree `−2`.
- Fiber degrees add under tensor product and change sign under duals.
- If `L` has fiber degree `0`, then `p_*L` is a line bundle and `p^*p_*L ≅ L`.
- If `d ≥ 0`, then `p_*L` is locally free of rank `d + 1` and `R^q p_*L = 0` for `q > 0`. If `d = −1`,
  all `R^q p_*L` vanish. If `d ≤ −2`, then `R¹p_*L` is locally free of rank `−d − 1` and the others
  vanish. All of this commutes with every base change.
- `R^q p_*F = 0` for `q ≥ 2` and every quasi-coherent `F`.
- *Rank-two models.* `X ≅ ℙ(W)` over `Y` for a rank-two bundle `W` on `Y` if and only if `X` carries a
  line bundle of odd fiber degree. If `L` has degree `2a + 1`, take `W = p_*(L ⊗ ω^{a})`.

*Route.* For the criterion, two identifications with `ℙ¹` are compared over a common extension field by the
Euler characteristic. Conversely let `L` have degree `d` on the fiber at a prime `𝔭` of `R`. Since
`H¹(ℙ¹_K, 𝒪) = 0`, a generator of `L ⊗ 𝒪(−d)` on this fiber lifts to a neighborhood of `𝔭`, and it still
generates because `ℙ¹_R → Spec R` is closed. The other statements on degrees follow from it.

Each statement about direct images holds on the cover by the formula for the direct images of
`𝒪(d)` on a projective bundle (Stacks Project, Lemma 30.8.4, Tag 01XX), which SchemeKTheoryOperations §5.3
proves with its base change. It descends by §0.1. For these statements the theorem on cohomology and base
change is not used, because the cover is part of the data. That a smooth proper morphism with geometric fibers `ℙ¹` is such a
fibration is true, but is not a target.

*Source:* Demazure (1968), no. 1 with Remark 1, for the fiber degree as a homomorphism, its kernel, the
degree of `ω` and the model `ℙ(p_*L)` for `L` of degree one; no. 2 for the ranks, over a base over `ℚ`. The
fiber criterion, which compares the covers of two line bundles, is added here.

*Needs:* §0.1; SchemeKTheoryOperations §5.3; StableReduction §0.1; SchemeAndStackFoundations §§0.11,
1.1 and 2.6; Tau Ceti
`TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.symmetricPowerIsoPushforwardTwistingSheaf`,
for `π_*𝒪(d) ≅ Sym^d W`,
`TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.isZero_higherDirectImage_projection_of_rank_le`,
for `q ≥ 2` on the cover, and
`TauCeti.AlgebraicGeometry.projectiveLine.exists_mem_pullback_mk_eq_pullback_twistingSheafClass`, for the criterion.

**Checks.**

- The conic `x² + y² + z² = 0` over `ℝ` is a `ℙ¹`-fibration over `Spec ℝ`. It has no line bundle of
  odd degree, and it is not `ℙ(W)`.
- `𝒪(1) ⊗ π^*𝓝` on `ℙ(W)` has fiber degree `1` for every line bundle `𝓝`, by refining the cover.
- `𝔸¹ → Spec k` and `ℙ² → Spec k` are not `ℙ¹`-fibrations.

### 1.2 The trace

Let `p : X → Y` be a `ℙ¹`-fibration, `pr₂ : X ×_Y X → X` the second projection and `δ` the diagonal.
Prove:

- The diagonal is a section of `pr₂`, and §0.4 gives the residue sequence
  `0 → ω_{pr₂} → ω_{pr₂}(δ) → δ_*𝒪_X → 0`. Its connecting map
  `𝒪_X → R¹pr_{2*}ω_{pr₂} ≅ p^*R¹p_*ω` is an isomorphism, since `ω_{pr₂}(δ)` has fiber degree `−1`.
- By §1.1, `R¹p_*ω` is a line bundle. Applying `p_*` to the isomorphism gives `𝒪_Y ≅ R¹p_*ω`. Its
  inverse is the *trace* `tr_p : R¹p_*ω ≅ 𝒪_Y`.
- `tr_p` is natural. On `ℙ¹_R` let `τ_R : H¹(ℙ¹_R, ω) ≅ R` be Tau Ceti's
  `TauCeti.AlgebraicGeometry.projectiveLine.cohomologyOneDifferentialsLinearEquiv`. There is a sign
  `ε ∈ {1, −1}`, the same for every ring `R`, such that `tr_p = ε τ_R` on global sections. Determine `ε`:
  `τ_R` is `1` on the Mayer–Vietoris class of `dz/z`, for `z = X₁/X₀` and the cover by `D(X₀)` and `D(X₁)`.
  This class and `tr_p` commute with base change, and the units of `ℤ` are `±1`, so it is enough to compute
  `tr_p` of the class over `ℤ`.

*Needs:* §§0.4 and 1.1; Tau Ceti
`TauCeti.AlgebraicGeometry.projectiveLine.cohomologyOneDifferentialsLinearEquiv`, which
`TauCeti.AlgebraicGeometry.projectiveLine.cohomologyOneDifferentialsLinearEquiv_eq_relativeDifferentialsResidueTrace`
compares with the trace by residues over a field.

**Checks.**

- The trace is defined for the real conic, where no coordinates exist.
- It is invariant under every automorphism of `X` over `Y`. A formula in coordinates that changed sign
  under `t ↦ 1/t` would fail this.

### 1.3 Duality

Let `L` have fiber degree `d ≥ 0` on a `ℙ¹`-fibration, and let `A` be a line bundle of fiber degree
`−2`. Prove that the pairing `p_*L ⊗ R¹p_*(L^∨ ⊗ A) → R¹p_*A` of §0.3 induces natural isomorphisms

    R¹p_*(L^∨ ⊗ A) ≅ (p_*L)^∨ ⊗ R¹p_*A,    R¹p_*(L^∨ ⊗ ω) ≅ (p_*L)^∨,

the second by §1.2, and that the other direct images vanish.

Prove also the *form of any rank*. If `p` becomes, on a flat cover, the bundle of rank-one quotients of a
bundle of rank `r ≥ 1`, `L` becomes `𝒪(d)` with `d ≥ 0` and `A` becomes `𝒪(−r)`, then
`R^{r−1}p_*(L^∨ ⊗ A) ≅ (p_*L)^∨ ⊗ R^{r−1}p_*A`. This includes Severi–Brauer schemes.

*Route.* The evaluation `p^*p_*L → L` is surjective. Its kernel `M` is locally free of rank `d` and is
`𝒪(−1)^d` on the fibers. Dualize and tensor with `A` to get
`0 → L^∨ ⊗ A → p^*(p_*L)^∨ ⊗ A → M^∨ ⊗ A → 0`. The last term is `𝒪(−1)^d` on the fibers, so it has no
direct images. On the cover, `M` is the tensor product of `𝒪(−1)` with a bundle pulled back from the
base, which proves the vanishing by the projection formula. The projection formula gives the result. The
form of any rank holds on the cover by Tag 01XX, that is SchemeKTheoryOperations §5.3, and descends by §0.1.
For `r = 2` it gives a second proof.

*Needs:* §§0.1, 0.3 and 1.1–1.2; SchemeKTheoryOperations §5.3; Tau Ceti
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso`.

**Checks.**

- `d = 0`: `M = 0` and the statement is the projection formula.
- `X = ℙ(W)`, `L = 𝒪(d)`: `R¹π_*𝒪(−d − 2) ≅ (Sym^d W)^∨ ⊗ (det W)^∨`, over every base. The isomorphism depends
  on the order of the factors in `det W ≅ ker(π^*W → 𝒪(1)) ⊗ 𝒪(1)`. Reversing it changes the sign.
- The real conic with `L = ω^{-1}`: `H¹(ω²)` is dual to `H⁰(ω^{-1})`, both of dimension `3`.
- This is a duality and not a reflection: `(p_*L)^∨` is not `p_*` of a line bundle in general.

### 1.4 The map `θ_L`

On `X ×_Y X` let `J = 𝒪(−δ)` be the ideal of the diagonal. Let `N` be a line bundle on `X` of fiber degree
`−d − 2`, where `d ≥ 0`, and `B` a vector bundle on `X ×_Y X`. Let `u : pr₁^*N → B ⊗ J` *vanish exactly to
order `d` on the diagonal*: it is an isomorphism `pr₁^*N ≅ B ⊗ J^{d+1}` followed by the inclusion. Prove:

- `B` has fiber degree `−1` for `pr₂`, so §0.4 gives an isomorphism `δ^*B ≅ R¹pr_{2*}(B ⊗ J)`. With it `u`
  defines `p^*R¹p_*N ≅ R¹pr_{2*}pr₁^*N → R¹pr_{2*}(B ⊗ J) ≅ δ^*B`. The adjoint map `R¹p_*N → p_*δ^*B` is
  natural in `(p, N, B, u)` and compatible with every base change on `Y`.
- The adjoint map is an isomorphism if and only if every `binom(d, i)`, `0 ≤ i ≤ d`, is invertible on `Y`.
  By §0.11 it is enough that `d!` is invertible.
- Let `L` have fiber degree `d`. Take `N = L ⊗ ω^{d+1}`, `B = pr₁^*N((d + 1)δ)` and for `u` the `d`-th power
  of the canonical section of `𝒪(δ)`. Then `δ^*B ≅ L` by §0.4, and the adjoint map is a natural map

      θ_L : R¹p_*(L ⊗ ω^{d+1}) → p_*L.

  As `J` is invertible, every `u` is isomorphic to this one for `L = δ^*B`. So the criterion applies to a map
  as soon as its order of vanishing is known.
- For `L = 𝒪(d)` on `X = ℙ(W)`, multiplication by the binary copairing `c_d` of §0.11 is such a `u`. With
  §1.3, `θ_L` is up to sign the canonical map `Γ^d W → Sym^d W` of §0.11. For `L = 𝒪(d) ⊗ π^*M` with a line
  bundle `M` on `Y` it is this map tensored with `M`.

The norm `Sym^d W → Γ^d W` goes the other way, and its composites with this map are `±d!`. It is an
isomorphism only if `d!` is invertible, and then it is Demazure's isomorphism up to normalization. In rank
`r > 2` only the duality of §1.3 remains, with values in `(p_*L)^∨`, since `W^∨ ≅ W ⊗ (det W)^{-1}` is special
to rank two.

*Route.* `B ≅ pr₁^*N ⊗ J^{−d−1}` is a line bundle, and `δ` has degree one on the fibers of `pr₂`. By §§0.4
and 1.1 the sequence for `B` and the direct images commute with base change. So the criterion can be tested
on a flat cover, for `X = ℙ¹_R`. There `u` is a unit times `(x ⊗ y − y ⊗ x)^d : 𝒪(−d − 2, 0) → 𝒪(−2, d)`, and in
monomial bases the map is a permutation matrix with each `1` replaced by a unit times a `binom(d, i)`.

For `c_d` let `K₁` be the kernel of `pr₁^*W → pr₁^*𝒪(1)`. The diagonal is the zero scheme of
`K₁ → W → pr₂^*𝒪(1)`. Since `K₁ ≅ det W ⊗ pr₁^*𝒪(−1)`, this is a section of `𝒪(1, 1) ⊗ (det W)^{-1}`, equal to
`x ⊗ y − y ⊗ x` up to sign. Its `d`-th power is a `u` with `B ⊗ J = ω ⊠ L`. The trace and §0.4 give two
isomorphisms `R¹pr_{2*}(ω ⊠ L) ≅ L`. They differ by a unit of `Y`, natural in `W` and compatible with base
change, so by its value for `ℤ²` over `ℤ`, which is `1` or `−1`.

*Source:* For the map and the condition: Demazure (1968), nos. 1–2 with Remarks 1–2, over a base on which
`1, …, d` are invertible; Weyman, (4.2.1)–(4.2.2), for `ℙ(W)` in characteristic zero; Andersen and Kulkarni,
Lemma 3.6(c), over `ℤ`, where a map with the coefficients `binom(d, i)` generates the group of equivariant
homomorphisms; Andersen (1983), §3, for the two maps and their composite over `ℤ`; Andersen (1979a),
Corollary 2.2(i) and (iv), for the condition over an algebraically closed field of characteristic `p`. For
the diagonal of a Grassmannian as the zero scheme of a section: Dhillon and Roy-Chowdhury, Lemma 7.7. The
construction from the diagonal and the comparison with `c_d` are added here.

*Needs:* §§0.1, 0.4, 0.11 and 1.1–1.3; Tau Ceti
`AlgebraicGeometry.Scheme.IdealSheafData.dualSheafSection` and
`Module.Basis.cohomologyTopBasis_repr_cohomologyMul`.

**Checks.**

- `d = 0`: `θ_L` is the trace, tensored with the line bundle `p_*L`.
- `d = 1`: `θ_L` is an isomorphism over every base.
- `d = 2` in characteristic `2`: the entries are `1, −2, 1` and `θ_L` has rank `2`.
- `d = 3` in characteristic `2`: the entries `1, −3, 3, −1` are units, although `3! = 0`.
- Replacing `J|_δ ≅ ω` by its negative multiplies `θ_L` by `(−1)^{d+1}`. No other sign is chosen.
- *No isomorphism exists in general.* Let `Y` be a smooth projective curve of genus at least `2` over an
  algebraically closed field of characteristic `2`, with nonzero Frobenius on `H¹(Y, 𝒪)`. Then some
  `ξ ∈ H¹(Y, 𝒪)` is linearly independent of its Frobenius image.
  Let `0 → 𝒪 → W → 𝒪 → 0` have class `ξ`. For `L = 𝒪(2)` on `ℙ(W)`, `p_*L = Sym²W` has a
  one-dimensional space of sections, and `R¹p_*(L ⊗ ω³) ≅ (Sym²W)^∨` has a space of dimension two.

### 1.5 The reflection

Let `p : X → Y` be a `ℙ¹`-fibration, `g : Y → S` a morphism and `L` a line bundle on `X` of fiber
degree `d ≥ −1`. Prove:

- If `d = −1`, all `R^q(gp)_*L` vanish.
- If `d ≥ 0` and the `binom(d, i)` are invertible on `Y`, then `θ_L` gives natural isomorphisms
  `R^{q+1}(gp)_*(L ⊗ ω^{d+1}) ≅ R^q(gp)_*L` for all `q ≥ 0`, and `(gp)_*(L ⊗ ω^{d+1}) = 0`.
- *Equivariance.* Let a group scheme `Γ` over a scheme `S₀` act on `X` and `Y`, compatibly with `p`,
  and let `L` be `Γ`-linearized. Then `θ_L` is a map of `Γ`-linearized modules on `Y`. If `Γ` is flat
  over `S₀` and acts on `S` compatibly with `g`, and `g` is quasi-compact and quasi-separated, the
  isomorphisms above are isomorphisms of `Γ`-linearized modules on `S`.

*Route.* The direct images along `gp` are those of §0.2 with one nonzero row. For the last statement
apply naturality of `θ` to the two maps `Γ × Y → Y` and to the isomorphism of pairs given by the
action, and then §0.6.

*Source:* Demazure (1968), nos. 2–4 with Remarks 1–2, over a base on which `1, …, d` are invertible.

*Needs:* §§0.2, 0.6 and 1.1–1.4.

**Checks.**

- `Y = S = Spec k`, `Γ = PGL₂`, `L = 𝒪(2) = ω^{-1}` in characteristic `0`: `H¹(ℙ¹, 𝒪(−4))` and
  `H⁰(ℙ¹, 𝒪(2))` are isomorphic to the adjoint representation. No `PGL₂`-linearized line bundle has
  degree `1`, so there is no equivariant rank-two model.
- The unshifted statement fails: `H⁰(𝒪) = k` and `H¹(𝒪) = 0`, while `H¹(ω) = k`.

### 1.6 The maps in the projective bundle formula

Let `W` be a bundle of rank `r ≥ 1` on a scheme `Y` and `π : ℙ(W) → Y`. SchemeKTheoryOperations §5.3 computes
the modules `R^qπ_*𝒪(n)`. In degree zero the isomorphism `Sym^d W ≅ π_*𝒪(d)` of Tau Ceti is given by
multiplication of sections. This section gives the isomorphisms in degree `r − 1` by explicit maps, and
proves that they are natural. Prove:

- *The top twist.* In the exact Koszul complex of SchemeKTheoryOperations §5.3,

      0 → π^*(det W) ⊗ 𝒪(−r) → π^*(Λ^{r−1}W) ⊗ 𝒪(1 − r) → ⋯ → π^*W ⊗ 𝒪(−1) → 𝒪 → 0

  only the first and the last term have direct images. So the connecting maps give an isomorphism
  `𝒪_Y ≅ R^{r−1}π_*(π^*(det W) ⊗ 𝒪(−r))`, and with the projection formula
  `κ_W : R^{r−1}π_*𝒪(−r) ≅ (det W)^∨`.
- *Duality.* For `d ≥ 0` the multiplication `Sym^d W ⊗ R^{r−1}π_*𝒪(−r − d) → R^{r−1}π_*𝒪(−r)` is a perfect
  pairing. This is the duality of §1.3 for `L = 𝒪(d)` and `A = 𝒪(−r)`. With `κ_W` it gives

      R^{r−1}π_*𝒪(−r − d) ≅ (Sym^d W)^∨ ⊗ (det W)^∨.

- *Multiplication.* For `0 ≤ a ≤ d` and a section `f` of `Sym^a W`, multiplication by `f` from
  `R^{r−1}π_*𝒪(−r − d)` to `R^{r−1}π_*𝒪(−r − d + a)` is the transpose of multiplication by `f` from
  `Sym^{d−a} W` to `Sym^d W`.
- *Naturality.* These isomorphisms commute with isomorphisms of `W` and with every base change `Y′ → Y`. So
  they respect every linearization of `W`. For a line bundle `N` on `Y`, the identification
  `ℙ(W ⊗ N) = ℙ(W)` carries `𝒪(1)` to `𝒪(1) ⊗ π^*N`. Then `κ_{W ⊗ N}` is `κ_W` tensored with `N^{−r}`, and
  the duality for `W ⊗ N` is that for `W` tensored with `N^{−r−d}`.
- *Rank two.* For `r = 2` let `K₁` be the kernel of `φ : π^*W → 𝒪(1)`. The isomorphism
  `K₁ ⊗ 𝒪(1) ≅ π^*(det W)`, `k ⊗ φ(w) ↦ k ∧ w`, and the Euler sequence give `ω_π ≅ π^*(det W) ⊗ 𝒪(−2)`. For a
  local basis `x, y` of `W`, `d(x/y)` corresponds to `(x ∧ y) ⊗ y^{−2}`. Take the Koszul differential
  `a ∧ b ↦ φ(a)b − φ(b)a`. Then `κ_W` is the trace of §1.2. The opposite sign in one of these two choices
  gives minus the trace.

*Route.* The terms `𝒪(−i)` with `0 < i < r` have no direct images, so the Koszul complex breaks into short
exact sequences whose connecting maps are isomorphisms. Their composite defines `κ_W`. The differential
`d_r` in the spectral sequence of the Koszul complex, which Tag 01XX uses, is the inverse of this composite
up to a sign that depends only on `r`. That the pairing is perfect is local on `Y`, where
`W` is free and Tau Ceti has the statement for the cohomology of projective space. The statement on
multiplication is associativity of the product. Every map is defined without a choice of basis, which gives
naturality for isomorphisms, and the cup product and the connecting maps commute with base change. In rank
two the ratio of the two trace maps is a unit on `Y`, natural in `W`, so it is enough to compute it for `W`
free with basis `x, y`. Lift the section `1` of `𝒪` to `x ⊗ x^{−1}` where `x ≠ 0` and to `y ⊗ y^{−1}` where
`y ≠ 0`. In the residue sequence of the section `x = 0`, lift `1` to `0` and to `dz/z` with `z = x/y`. In both
cases the second lift minus the first is `(x ∧ y) ⊗ (xy)^{−1}`.

*Source:* Stacks Project, Lemma 30.8.4 (Tag 01XX), for the formula, its proof by the Koszul complex, and
the compatibility with base change and with isomorphisms of `W`. The explicit maps, the statement on
multiplication, the twist by `N` and the comparison with the trace are added here.

*Needs:* §§0.1, 0.3, 0.6 and 1.2–1.3; SchemeKTheoryOperations §5.3; Tau Ceti
`TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.symmetricPowerIsoPushforwardTwistingSheaf`,
`TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.twistingSheafTensorProductIso`,
`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso` and, for `W` free,
`Module.Basis.bijective_cohomologyMul_flip`, `TauCeti.SymmetricAlgebra.cohomologyMul_mul` and
`Module.Basis.cohomologyTopTrace`.

**Checks.**

- `d = 0`: the duality is `κ_W`.
- `r = 2` and `W` with basis `x, y`: `H¹(𝒪(−2))` has the generator `x^{-1}y^{-1}`. Exchanging `x` and `y`
  changes the sign of the Čech class, as it does for `(x ∧ y)^∨`. A version of `κ_W` with values in `𝒪_Y`
  would not be natural.
- `r = 2` and `d = 1`: `H¹(𝒪(−3)) ≅ W^∨ ⊗ (det W)^∨`. It has rank two, and the scalar `t` acts on it by `t^{-3}`.
- `r = 1`: `ℙ(W) = Y` and `𝒪(1) = W`, and `κ_W` is the identity of `W^∨`.

## Layer 2: Associated modules and their direct images

Throughout, `G` is a flat affine group scheme over a ring `R`, `S` an `R`-scheme and `𝒫 → S` a
`G`-torsor. The functor `V ↦ 𝒫 ×^G V` from representations of `G` to quasi-coherent modules on `S`,
with its pullback isomorphism to `𝒪_𝒫 ⊗ V` and its tensor structure, is AutomorphicBundles §0.4. It is
used here for every comodule `V`. The module is locally free of the rank of `V`, and compatible with duals, if
`V` is finite locally free.

### 2.1 Exactness

For a complex `V′ → V → V″` of representations that is exact on underlying modules, prove:

- `𝒫 ×^G (−)` is right exact.
- `𝒫 ×^G V′ → 𝒫 ×^G V → 𝒫 ×^G V″` is exact if and only if `V′ ⊗_R 𝒪_S → V ⊗_R 𝒪_S → V″ ⊗_R 𝒪_S` is.
- In particular `𝒫 ×^G (−)` is exact if `S` is flat over `R`. It preserves a short exact sequence over
  every `S` if the last term is flat over `R`.

*Route.* Exactness of quasi-coherent modules is detected on an fpqc cover. On a flat cover that
trivializes `𝒫` the two complexes become isomorphic.

*Source:* Jantzen (1985), I.5.11(a), for `G → G/H` with `G` and `H` flat.

*Needs:* AutomorphicBundles §0.4; SchemeAndStackFoundations §1.1; Tau Ceti
`TauCeti.ComoduleAlgebra.baseChangeContractedProductEquiv`,
`TauCeti.ComoduleAlgebra.exact_contractedProductMap`, for `𝒫` and `S` affine.

**Checks.**

- `R = ℤ`, `G` trivial, `S = Spec 𝔽_p`, `0 → ℤ → ℤ → ℤ/p → 0`: the functor is `− ⊗ 𝔽_p`, which is not
  exact.
- `R` a field: exact over every `S`.

### 2.2 Change of group and reductions

Let `G′ → G` be a homomorphism of flat affine group schemes over `R`, `S′ → S` a morphism, `𝒫′ → S′` a
`G′`-torsor and `𝒫′ → 𝒫` an equivariant map over `S′ → S`. Prove, for a representation `V` of `G`:

- `𝒫′ ×^{G′} V` is canonically the pullback of `𝒫 ×^G V` to `S′`, compatibly with composition and with
  the tensor structure.
- *Base change:* `G′ = G`. *Inflation:* `G′ → G` a quotient. *Restriction:* if `H ⊆ G`
  is a flat closed subgroup and `X = 𝒫/H` is a scheme (§0.7) with projection `f`, then
  `f^*(𝒫 ×^G V) ≅ 𝒫 ×^H V` on `X`.
- *Filtrations.* Let `𝒬` be a `P`-torsor with `𝒬 ×^P G ≅ 𝒫`, that is, a reduction of `𝒫` to a
  subgroup `P`. Let `V` be a representation of `G` with a filtration by `P`-subrepresentations `F^nV`
  such that the `V/F^nV` are flat over `R`. Then the `𝒬 ×^P F^nV` filter `𝒫 ×^G V`, with graded
  pieces `𝒬 ×^P gr^nV`. If a normal subgroup `U ⊆ P` acts trivially on `gr^nV`, these are associated
  to the `P/U`-torsor induced by `𝒬`.

*Source:* Jantzen (1985), I.5.16(1), for homogeneous spaces.

*Needs:* §§0.7 and 2.1; AutomorphicBundles §0.4.

**Checks.**

- A filtration of the representation alone does not filter the bundle. For `G = GL₂` and `S` a curve, a
  line subbundle of `𝒫 ×^G R²` is a section of `𝒫/P → S`, which is extra data.
- `G = 𝔾_m` and `𝒫` the frame torsor of a line bundle `𝓜`, with `𝒫 ×^G χ = 𝓜` for the weight-one
  character `χ`. Pulling back to `S′` gives the frame torsor and the line bundle of the pullback.

### 2.3 Homogeneous bundles and linearizations

Let `H ⊆ G` be a closed subgroup with `G` and `H` flat over `R` and `G/H` a scheme. Prove:

- For a representation `V` of `H`, the module `𝓔(V) = G ×^H V` on `G/H` has a canonical
  `G`-linearization, functorial and compatible with tensor products. Its fiber at the base point is
  `V` with its action of `H`.
- `V ↦ 𝓔(V)` is an equivalence from representations of `H` to `G`-linearized quasi-coherent modules on
  `G/H`. The inverse is the fiber at the base point.

*Route.* By §0.6, applied to the `H`-torsor `G → G/H` with its commuting action of `G`, a linearized
module on `G/H` is a module on `G` linearized for `G × H`. By the same statement for the trivial
`G`-torsor `G → Spec R`, this is an `R`-module with an action of `H`.

For representations of rank one, `H = B⁻` or `P` and `R` a field, this is SchubertGeometry §3.1, which
also determines when two linearizations have the same underlying line bundle. For a parabolic subgroup over a
field and `V` of finite dimension, AutomorphicBundles §0.5 constructs `𝓔(V)` with its functoriality and
tensor structure. The equivalence is proved here, for every `H`.

*Needs:* §§0.6, 0.7 and 2.2; AutomorphicBundles §0.4; EquivariantIntersectionTheory §1.4, for invertible
modules.

**Checks.**

- `H = 1`: `G`-linearized modules on `G` are `R`-modules.
- `H = G`: `𝓔(V) = V` on `Spec R`, with its action.
- `SL₂/B⁻` and the fundamental weight: `𝒪(1)`. Replacing `V` by `V^∨` gives `𝒪(−1)`.

### 2.4 Direct images in degree zero

Let `G` and a closed subgroup `H` be flat over `R`, let `S` be flat over `R`, and suppose that
`X = 𝒫/H` is a scheme, with projections `j : 𝒫 → X` and `f : X → S`. Prove, for every representation
`V` of `H`:

- *Cofree modules.* For an `R`-module `M`, `𝒫 ×^H (M ⊗ O(H)) ≅ j_*(𝒪_𝒫 ⊗ M)`.
- The map `f^*(𝒫 ×^G ind_H^G V) ≅ 𝒫 ×^H ind_H^G V → 𝒫 ×^H V`, given by evaluation, has as adjoint an
  isomorphism `𝒫 ×^G ind_H^G V ≅ f_*(𝒫 ×^H V)`, natural in `V` and in `(𝒫, S)`.
- For `𝒫 = G` and `S = Spec R`: `Γ(G/H, 𝓔(V)) ≅ ind_H^G V`.

*Route.* The map is defined for all `V`. For `V` cofree both sides are `(fj)_*(𝒪_𝒫 ⊗ M)`. Every `V`
is the kernel of a map between cofree modules, and both sides are left exact by §2.1.

*Source:* Jantzen (1985), I.5.10(3) and I.5.12(2)–(3), for the projections `G/H → G/H′` and
`G/H → Spec R`. For a torsor on a scheme over an algebraically closed field, with `G` reductive and
`H` parabolic: Alexandre, Proposition 5.10. The form for any torsor over a flat base combines the two.

*Needs:* §§0.7, 0.8 and 2.1–2.2.

**Checks.**

- `H = G`: the identity. `H = 1`: `f_*𝒪_𝒫 ≅ 𝒫 ×^G O(G)`.
- `SL₂/B⁻`: `Γ(ℙ¹, 𝒪(n)) ≅ ind_{B⁻}^{SL₂}(n)`, of rank `n + 1` for `n ≥ 0` and zero for `n < 0`.

### 2.5 Direct images in all degrees

With the hypotheses of §2.4, prove:

- `R^i f_*(𝒫 ×^H V) ≅ 𝒫 ×^G (R^i ind_H^G V)` for all `i ≥ 0`, naturally in `V`, in `(𝒫, S)` and for the
  connecting maps of short exact sequences.
- For a bounded below complex `V^•` of representations,
  `Rf_*(𝒫 ×^H V^•) ≅ 𝒫 ×^G (R ind_H^G V^•)`.
- `H^i(G/H, 𝓔(V)) ≅ R^i ind_H^G V`. The action of `G` on the left side given by the linearization of
  §2.3 is the action on the right side.
- For closed subgroups `H ⊆ H′ ⊆ G`, flat and with scheme quotients, the direct images along
  `G/H → G/H′` of `𝓔(V)` are the homogeneous bundles `𝓔(R^i ind_H^{H′} V)`, as `G`-linearized
  modules.

*Route.* The two associated-module functors are exact. By §0.8 cofree modules are acyclic for induction,
and an injective representation is a direct summand of a cofree one, whose sheaf is `j_*` of a
quasi-coherent module. Since `j` and `fj` are affine, this sheaf is acyclic for `f_*`. Both sides are
therefore derived functors of the functor in §2.4. No finiteness of `V` is used.

*Source:* Jantzen (1985), I.5.13 and the last paragraph of I.5.14, which cites Andersen (1979a), §1.2,
for homogeneous spaces; Andersen (1979a), Lemma 1.2 and Corollary 1.3, for `G/B → G/P` over an
algebraically closed field. Andersen credits the argument for injective modules to Cline, Parshall and Scott.
The same argument gives the general form.

*Needs:* §§0.6–0.8 and 2.1–2.4; Tau Ceti
`TauCeti.ComoduleCat.retractCofreeOfInjective`,
`CategoryTheory.Functor.rightDerivedPrecompIsoOfAdapted`,
`AlgebraicGeometry.Scheme.Hom.isZero_higherDirectImage_succ_of_isAffineHom`.

**Checks.**

- `H` with `G/H` affine: `R^i ind_H^G = 0` for `i > 0`.
- `SL₂/B⁻`, `V` the character `−2`: `R¹ind V = R`, the trivial representation.

### 2.6 Bases that are not flat

Let `G` and `H` be as in §2.4, with no condition on `S`. Suppose that `G/H` is a scheme. It is
quasi-compact and separated, since `G` is affine and `H` is closed. Suppose that `V` is flat over `R`,
and that `R^j ind_H^G V` is flat over `R` for all `j > i`. Prove that
`R^i f_*(𝒫 ×^H V) ≅ 𝒫 ×^G (R^i ind_H^G V)` for every `R`-scheme `S` for which `𝒫/H` is a scheme. In
particular this holds in all degrees if every `R^j ind_H^G V` is flat over `R`.

*A complex for every base.* Let `K^•(V)` be the complex obtained by applying `ind_H^G` to the cobar resolution
`V ⊗ O(H) → V ⊗ O(H) ⊗ O(H) → ⋯` of an arbitrary representation `V` of `H`. Its cohomology is `R^• ind_H^G V`.
Prove that `Rf_*(𝒫 ×^H V) ≅ 𝒫 ×^G K^•(V)`, naturally in `V` and in `(𝒫, S)`, for every `S` and `𝒫` for which
`𝒫/H` is a scheme. No flatness of `S` or `V` is assumed. If `S` is flat over `R`, this gives §2.5.

*Route.* On a flat cover that trivializes `𝒫`, `f` is the base change of `G/H → Spec R`, and §0.5
applies to `𝓔(V)`, which is flat over `R`. The base change maps commute with the action of `G(A)` for
every `R`-algebra `A`, so the isomorphisms on the cover agree on overlaps and descend. For the complex: the
cobar resolution is split over `R`, so its associated sequence on `𝒫/H` is exact for every `S`. Its terms are
cofree, and `𝒫 → 𝒫/H` and `𝒫 → S` are affine, so they are acyclic for `f_*`.

*Source:* Andersen (1983), Theorem 1.18, the universal coefficient theorem over a principal ideal domain.

*Needs:* §§0.1, 0.5, 0.7, 0.8 and 2.1–2.5; Tau Ceti `TauCeti.Comodule.quasiIso_toCobarResolution`.

**Checks.**

- *Flatness is needed, already in degree zero.* Let `R = ℤ`, `G = SL₂`, `H = B⁻`, `S = Spec 𝔽_p` and
  `𝒫` trivial. Let `0 → χ → V → ℤ → 0` be the extension with `𝓔(χ) = 𝒪(−2)` and class
  `p ∈ Ext¹(ℤ, χ) = ℤ`. Then `ind V = 0` and `R¹ind V = ℤ/p`, while over `𝔽_p` the extension splits
  and `H⁰ = 𝔽_p`.
- `V = χ`: `R¹ind χ = ℤ` is free and the statement holds over every scheme.

## Layer 3: Flag bundles of a torsor

`G` is split reductive over `ℤ`, `S` is any scheme and `𝒫 → S` is a `G`-torsor.

### 3.1 The flag bundles

For a parabolic `P ⊇ B⁻` let `𝒢 = Aut_G(𝒫)`, the form of `G` over `S` obtained by twisting `G` with
`𝒫` through conjugation. It is a reductive group scheme, and étale-locally on `S` it is `G`. Twisting
by inner automorphisms preserves types, so the type `t` of `P` is a type of parabolic subgroups of
`𝒢`. Prove:

- *Identification.* A section of `𝒫/P` over `T → S` is a reduction `𝒬 ⊆ 𝒫_T` of `𝒫_T` to `P`. The
  rule `𝒬 ↦ Aut_P(𝒬) ⊆ 𝒢_T` is an isomorphism from `𝒫/P` to SchubertGeometry's scheme `Par_t(𝒢)`,
  compatible with base change on `S`. For `𝒫 = G` it is the map `gP ↦ gPg^{-1}` of that roadmap.
- So `𝒫/P` is a scheme, smooth and proper over `S`, and the dual of its relative canonical bundle is
  relatively ample. These are properties of `Par_t(𝒢)`. The relative dimension is the number of
  positive roots that are not roots of `L`.
- For `P ⊆ P′` the projection `𝒫/P → 𝒫/P′` becomes, after pullback along the flat cover
  `𝒫 → 𝒫/P′`, the projection `𝒫 × P′/P → 𝒫`. This is a case of §0.7.
- `𝓛(λ + μ) ≅ 𝓛(λ) ⊗ 𝓛(μ)` on `h : 𝒫/B⁻ → S`. If `λ` extends to a character of `G`, then `𝓛(λ)` is
  pulled back from `S`. For `𝒫 = G` the bundles `𝓛(λ)`, with their linearizations, these laws and the
  criterion for ampleness, are GroupSchemesOverABase §6.1.
- `ω_h ≅ 𝓛(−2ρ)`, where `2ρ ∈ X` is the sum of the positive roots.

*Route.* `G` and `P` are smooth, so `𝒫` is trivial on an étale cover of `S` and `𝒫/P` is a quotient of
étale sheaves. Both sides of the first statement are étale sheaves, and for trivial `𝒫` it is
SchubertGeometry's isomorphism `G/P ≅ Par_t(G)`. The tangent bundle of `𝒫/P` is
`𝒫 ×^P (Lie G/Lie P)`, which gives the last statement. The ample line bundle of SchubertGeometry §1.0
is the dual of the determinant of the Lie algebra of the universal parabolic subgroup of `𝒢`. It is the dual of
the canonical bundle, because `G` acts trivially on `det(Lie G)`, so that `det(Lie 𝒢)` is trivial.

*Needs:* §§0.7, 0.9 and 2.2–2.3; SchubertGeometry §1.0; ReductiveGroups §§9D.4 and 9D.8;
GroupSchemesOverABase §6.1; SchemeAndStackFoundations §1.1.

**Checks.**

- `G = GL_n` and `𝒫` the frame torsor of a bundle `E`: `𝒢 = GL(E)`, and `𝒫/B⁻` is the complete flag
  bundle of `E`.
- `G = PGL₂` and `𝒫` the torsor of a nonsplit quaternion algebra over a field: `𝒢` is the adjoint group
  of the algebra, and `𝒫/B⁻` is a conic with no rational point. For the Hamilton quaternions it is the
  conic of SchubertGeometry §1.0.
- `G` a torus: `𝒫/B⁻ = S`.

### 3.2 The rank-one projections

For `α ∈ Δ` let `p_α : 𝒫/B⁻ → 𝒫/P_α`. Prove:

- `p_α` is a `ℙ¹`-fibration in the sense of §1.1, and `𝓛(λ)` has fiber degree `⟨λ, α^∨⟩`.
- `ω_{p_α} ≅ 𝓛(−α)`. For `𝒫 = G` this respects the `G`-linearizations.
- `𝓛(λ) ⊗ ω_{p_α}^{d+1} ≅ 𝓛(s_α • λ)` for `d = ⟨λ, α^∨⟩`.
- *Rank-two models.* If some `λ ∈ X` has `⟨λ, α^∨⟩` odd, that is if `α^∨ ∉ 2X^∨` for the cocharacter
  lattice `X^∨`, then `p_α` is the projective bundle of a rank-two bundle on `𝒫/P_α`, for every `𝒫`.
  For `𝒫 = G` such a bundle with a compatible `G`-linearization exists only in this case.

*Route.* By §3.1 the first statement reduces to `P_α/B⁻ ≅ ℙ¹` with the degrees of the line bundles,
which is the rank-one input from SchubertGeometry. The cotangent space of `P_α/B⁻` at the base point
has weight `−α`. The last item is §1.1.

*Source:* Demazure (1968), no. 6, for the canonical bundle and the degrees.

*Needs:* §§1.1, 2.2–2.3 and 3.1; SchubertGeometry §§1.0, 2.1–2.2 and 3.1.

**Checks.**

- `SL₂`: `α = 2` and `ω = 𝒪(−2)`. With `ω = 𝓛(α)` the degree would be `+2`.
- `PGL₂`, and `SO_{2n+1}` with `α` the short simple root: `α^∨ ∈ 2X^∨`. For `PGL₂` over a field, `ℙ¹` is
  the projective bundle of a two-dimensional space, but `PGL₂` does not act on that space.
- `SO₅` and `Sp₄`: the coroot of the short simple root of `SO₅` is twice a cocharacter. The coroot of
  the long simple root of `Sp₄` is not.

## Layer 4: Bott's theorem for line bundles

### 4.1 Weights

For `λ ∈ X`, with `n_β(λ)` as in §0.10, put

    D(λ) = ∏_β ∏_{i=0}^{|n_β(λ)| − 1} binom(|n_β(λ)| − 1, i),

over the positive roots `β` with `n_β(λ) ≠ 0`. Let `D⁻(λ)` be the product of the factors of those `β` with
`n_β(λ) < 0`. Call `λ` *admissible* on `S` if `D(λ)` is invertible on `S`. Prove:

- Let `m ≥ 1` be an integer such that `(m − 1)!` is invertible on `S`. If `|n_β(λ)| ≤ m` for all `β`, then `λ`
  is admissible. If `n_β(λ) ≥ −m` for all `β ∈ Φ⁺`, then `D⁻(λ)` is invertible on `S`.
- Over a field of characteristic `p`, `λ` is admissible if and only if every `|n_β(λ)|` is `0` or `c p^k` with
  `1 ≤ c < p` and `k ≥ 0`. `D⁻(λ)` is invertible if and only if this holds whenever `n_β(λ) < 0`.
- `D(w • λ) = D(λ)` for every `w`. So admissibility is unchanged under the dot action.
- `D⁻(λ)` divides `D(λ)`. If `λ` is dominant, `D⁻(λ) = 1`.
- Let `α` be simple with `n_α(λ) < 0`, and put `d = −n_α(λ) − 1 = ⟨s_α • λ, α^∨⟩`. Then `D⁻(λ)` is the product of
  `D⁻(s_α • λ)` and the `binom(d, i)`, `0 ≤ i ≤ d`.

*Needs:* §§0.10 and 0.11.

**Checks.**

- `PGL₂` with root `α`: `ρ = α/2` is not in `X = ℤα`, and `s_α • 0 = −α` is.
- `Sp₄`, weights `(a, b)` with `ρ = (2, 1)`: the numbers `n_β(λ)` are `a − b + 1`,
  `a + b + 3`, `a + 2` and `b + 1`.
- `SL₂`, `λ = 3`, `p = 2`: `n_α(λ) = 4` and `λ` is admissible, although `3! = 0`.
- `SL₂`, `λ = 2`, `p = 2`: `n_α(λ) = 3`, so `λ` is not admissible, but `D⁻(λ) = 1`. For `s_α • λ = −4` both
  products are even.

### 4.2 The shift

Let `h : 𝒫/B⁻ → S` be the full flag bundle, `S` any scheme, `α ∈ Δ` and `d = ⟨λ, α^∨⟩`. Prove:

- If `d = −1`, all `R^q h_*𝓛(λ)` vanish.
- If `d ≥ 0` and the `binom(d, i)` are invertible on `S`, there are natural isomorphisms
  `R^{q+1}h_*𝓛(s_α • λ) ≅ R^q h_*𝓛(λ)` for `q ≥ 0`, and `h_*𝓛(s_α • λ) = 0`.
- If `λ` is singular and `D⁻(λ)` is invertible on `S`, all `R^q h_*𝓛(λ)` vanish.
- If `λ` is regular and `D⁻(λ)` is invertible on `S`, with `μ = w • λ` dominant, then
  `R^q h_*𝓛(λ) ≅ R^{q−ℓ(w)}h_*𝓛(μ)` for `q ≥ ℓ(w)`, and the left side vanishes for `q < ℓ(w)`.
- For `𝒫 = G` over a base ring `R` these are isomorphisms of representations of `G`, for the actions of
  §2.5.

The isomorphisms depend on the chosen reduced word. No independence is claimed.

*Route.* The second statement is §1.5 for `p_α` and `𝓛(λ)`, by §3.2. The next two follow by the steps of
§0.10, since §4.1 keeps `D⁻` invertible along them.

*Source:* Demazure (1968), no. 6, for the second statement over `ℚ`; Andersen (1979a), Corollary 3.2(ii), and
(1979b), Theorems 2.3(ii) and 2.9, over a field of characteristic `p`; Andersen and Kulkarni, §3.6, for the
long exact sequence over `ℤ` whose third term is the cohomology of the cokernel of `θ`.

*Needs:* §§0.10, 1.5, 2.5, 3.2 and 4.1.

**Checks.**

- `SL₂`, `λ = 2`, `S = Spec ℤ`: `θ` maps `H¹(𝒪(−4)) → H⁰(𝒪(2))` with cokernel `ℤ/2`.
- `λ = −2ρ`: `μ = 0` and `ℓ(w) = N`.

### 4.3 Dominant vanishing and Bott's theorem

Let `λ` be admissible on `S`. Prove:

- If `μ` is dominant and admissible on `S`, then `R^q h_*𝓛(μ) = 0` for `q > 0`, and
  `h_*𝓛(μ) ≅ 𝒫 ×^G ∇(μ)` with `∇(μ) = ind_{B⁻}^G μ`, over `ℤ[1/D(μ)]`, free of finite rank. Its
  formation commutes with every base change.
- *Bott.* If `λ` is singular, `R^q h_*𝓛(λ) = 0` for all `q`. If `λ` is regular and `μ = w • λ` is
  dominant, then `R^q h_*𝓛(λ) = 0` for `q ≠ ℓ(w)` and `R^{ℓ(w)}h_*𝓛(λ) ≅ 𝒫 ×^G ∇(μ)`.
- The same holds with `𝓛(λ) ⊗ h^*M` for `M` locally free of finite rank on `S`, with `M` as a factor.

*Route.* Work first over `R = ℤ[1/D(μ)]` with `𝒫 = G`. By §4.2,
`H^q(G/B⁻, 𝓛(μ)) ≅ H^{q+N}(G/B⁻, 𝓛(w₀ • μ))`, which vanishes for `q > 0` because the fibers of `G/B⁻`
have dimension `N`. The group in degree zero is a finite `R`-module without torsion, so it is free,
`R` being a localization of `ℤ`. Now §2.6 applies to every `S` and `𝒫`. No ampleness and no positivity
argument is used.

*Source:* Demazure (1968), no. 8, for dominant weights in characteristic zero, by the same argument;
Demazure (1976), over a field of characteristic zero; Lurie, over `ℂ`; Weyman, §§4.1–4.3, in
characteristic zero; Andersen (1979b), Corollary 2.4, over a field of characteristic `p`, for small weights.

*Needs:* §§2.4–2.6 and 4.1–4.2; SchemeAndStackFoundations §2.6; ReductiveGroups §10B.

**Checks.**

- `μ = 0`: `n_β(0)` is the height of `β^∨`. The statement gives `h_*𝒪 = 𝒪_S`. This section
  proves it only where `D(0)` is invertible, and §4.5 proves it over every `S`.
- `GL_n` and `λ = (λ_1, …, λ_n)`: the `n_β(λ)` are the `(λ + ρ)_i − (λ + ρ)_j` for `i < j`, and `w` sorts `λ + ρ`.

### 4.4 The theorem over a field

Let `k` be a field of characteristic zero, `G` split over `k` and `𝒫 = G`. Prove:

- `H^q(G/B⁻, 𝓛(λ))` vanishes for all `q` if `λ` is singular. If `λ` is regular it is the irreducible
  representation `∇(w • λ)` for `q = ℓ(w)`, and zero otherwise. These are isomorphisms of
  representations.
- `R^q ind_{B⁻}^G λ` is given by the same rule.
- The isomorphisms given by two reduced words differ by a scalar in `k^×`.

*Source:* Demazure (1968), nos. 7–10.

*Needs:* §§2.5 and 4.3; ReductiveGroups §§6.2 and 10B.

**Checks.**

- `SL₂`, `λ = −3`: `H¹(𝒪(−3))` is the standard representation.
- `PGL₂`, `λ = −2α`: `H¹(𝒪(−4))` is the adjoint representation. The proof uses no cover of `PGL₂`.

### 4.5 Bott's theorem with Kempf's theorem

Let `∇_ℤ(μ) = ind_{B⁻}^G μ` over `ℤ`, for `μ` dominant. It is free of finite rank. Prove, for every `S` and
every `𝒫`:

- *Dominant weights.* If `μ` is dominant, then `R^q h_*𝓛(μ) = 0` for `q > 0` and
  `h_*𝓛(μ) ≅ 𝒫 ×^G ∇_ℤ(μ)`, compatibly with every base change. No binomial coefficient is assumed to be
  invertible.
- *Bott's theorem.* Suppose that `D⁻(λ)` is invertible on `S`. If `λ` is singular, `R^q h_*𝓛(λ) = 0` for
  all `q`. If `λ` is regular and `μ = w • λ` is dominant, then `R^q h_*𝓛(λ) = 0` for `q ≠ ℓ(w)` and
  `R^{ℓ(w)}h_*𝓛(λ) ≅ 𝒫 ×^G ∇_ℤ(μ)`.
- *Sharpness in length one.* Let `S = Spec k` for a field `k` and `𝒫 = G`, and let `λ` be regular with exactly
  one positive root `α` with `n_α(λ) < 0`. If `H¹(G/B⁻, 𝓛(λ)) ≅ ∇(s_α • λ)` as representations of `G`, then
  `D⁻(λ)` is invertible in `k`.
- *Minimal weights.* Let `μ` be a dominant weight such that no dominant weight is smaller, for example
  `μ = 0`. Then the conclusion of Bott's theorem holds for `w • μ`, for every `w`, every `S` and every `𝒫`.
- *Duality.* For `d = ⟨λ, α^∨⟩ ≥ 0`, `R¹p_{α*}𝓛(−λ − α) ≅ (p_{α*}𝓛(λ))^∨` over every `S`.

The second statement contains the first, and for admissible `λ` it is §4.3, which does not use Kempf's
theorem.

*Route.* The vanishing on `G/B⁻` over every field is Kempf's theorem, which SchubertGeometry proves. It
makes the cohomology over `ℤ` free, and §2.6 carries it to every `S`. The second statement follows from
the first by §4.2. Duality is §1.3.

For sharpness, put `μ = s_α • λ`. By §1.3, `R¹p_{α*}𝓛(λ)` is attached to a Weyl module of the Levi subgroup
of `P_α`. If `D⁻(λ) = 0` in `k`, it is not simple. So it has a simple submodule of highest weight
`ν = μ − iα` with `i > 0`, and `ν` is dominant for `G`. Evaluation is a map `∇(ν) → ind_{B⁻}^{P_α} ν` of
representations of `P_α`. Its restriction to `L(ν)` has as image the simple submodule of `ind_{B⁻}^{P_α} ν`,
because the weight space of `ν` generates `L(ν)` as a representation of `P_α`. So there is a nonzero map
`L(ν) → R¹ind_{B⁻}^{P_α} λ`, and by reciprocity a nonzero map from `L(ν)` to
`ind_{P_α}^G(R¹ind_{B⁻}^{P_α} λ) = H¹(G/B⁻, 𝓛(λ))`. Hence `H¹(G/B⁻, 𝓛(λ))` contains `L(ν)`, and the socle of
`∇(μ)` is `L(μ)`.

For minimal weights work first over a field. Let `κ` be a weight with `d = ⟨κ, α^∨⟩ ≥ 0`. The kernel and the
cokernel of `θ` for `𝓛(κ)` come from representations of `P_α` with weights `κ − iα`, `0 < i < d`. Their
pullbacks to `G/B⁻` have the same cohomology and are filtered by the `𝓛(κ − iα)`, so their cohomology is
built from that of the `𝓛(κ − iα)`. Let `κ⁺ + ρ` be the dominant conjugate of `κ + ρ`. The
weight `κ − iα + ρ` lies inside the segment from `κ + ρ` to its reflection, so `(κ − iα)⁺ < κ⁺`. It follows
that every constituent `L(ν)` of the cohomology of `𝓛(κ)` has `ν ≤ κ⁺`, by induction on `κ⁺` and then on the
number of `β ∈ Φ⁺` with `n_β(κ) < 0`. If there is no such `β`, either `κ` is dominant and Kempf's theorem leaves
only `∇(κ)`, or `⟨κ, α^∨⟩ = −1` for a simple `α` and the cohomology vanishes. Otherwise `n_α(κ) < 0` for a simple
`α`, and `θ` for `𝓛(s_α • κ)` gives the step. If `κ⁺ = μ` is minimal, the
kernel and the cokernel therefore have no cohomology, and `θ` induces isomorphisms on cohomology.

Over `ℤ` the map `θ` for `𝓛(κ)` comes from a map `R¹ind_{B⁻}^{P_α}(s_α • κ) → ind_{B⁻}^{P_α} κ` with the
entries `±binom(d, i)`. It is injective, and its cokernel `C` is a finite representation of `P_α` with
weights `κ − iα`, `0 < i < d`. As a representation of `B⁻`, `C` has a filtration whose quotients are of
dimension one over some `𝔽_p`, with weight `κ − iα`. If `κ⁺ = μ`, these have no cohomology by the case of a
field, so `𝓔(C)` has none, and `θ` induces isomorphisms on cohomology over `ℤ`. After `ℓ(w)` such steps
Kempf's theorem gives `H^{ℓ(w)}(𝓛(w • μ)) ≅ ∇_ℤ(μ)` over `ℤ`, and zero in the other degrees. All of these are
free, so §2.6 carries the result to every `S`.

*Source:* For dominant weights: Andersen and Kulkarni, Theorem 3.4, over `ℤ`, and Snowden and Wiles, §3.1,
over a connected locally Noetherian base, both with `𝒫 = G`; Franjou and van der Kallen, Proposition 16, for
the base change of `∇_ℤ(μ)` to every ring if `G` is semisimple. For the second statement: Andersen (1979b),
Corollary 2.4(ii), over a field of characteristic `p`, if `−p ≤ n_β(λ)` for the negative values, and Theorem
2.9, with (1979a), Corollary 3.2(ii), for one reflection with `−n_α(λ) = c p^k`; Andersen (1983),
Propositions 3.2 and 4.1, for the homomorphisms over `ℤ_(p)`. For sharpness: Andersen (1979a), Corollary 2.2
and Theorem 3.5, which find the socle of `H¹(G/B, 𝓛(λ))` over an algebraically closed field; the argument
above is that of Andersen's survey, Theorem 5.8 and Remark 5.9, and Garibaldi, Guralnick and Nakano, Proposition
3.3, treat the restriction of `L(ν)` to a Levi subgroup over every field. For minimal weights: Andersen
(1983), (2.4), over an algebraically closed field of characteristic `p`, and Corollary 2.6(iv), for `−2ρ`
over `ℤ`. The argument is from Andersen's proof of the strong linkage principle; see the survey, §5.1, Proposition
5.5 and the first step of the induction for Theorem 5.1. Andersen and Kulkarni, Lemma 3.6 and (3.3)–(3.5),
describe `θ` and its cokernel `C` over `ℤ`.

*Needs:* §§0.8, 0.9, 0.11, 1.3–1.5, 2.5–2.6, 3.2 and 4.1–4.2; SchubertGeometry §§5.5–5.6; ReductiveGroups
§§1.1 and 10B.

**Checks.**

- `μ = 0`: `h_*𝒪 = 𝒪_S` over every `S`.
- `λ = −α` for `α` simple: the only negative value is `n_α(λ) = −1`, so `R¹h_*𝓛(−α) ≅ 𝒪_S` over every `S`.
- `λ = −2ρ = w₀ • 0`: `R^N h_*ω_h ≅ 𝒪_S` over every `S`, by the statement on minimal weights. For `SL₃` the
  values `−1, −1, −2` give `D⁻(λ) = 1`. For `Sp₄` the value `−3` gives `binom(2, 1) = 2`.
- *Bott's theorem fails* for `SL₃` and `λ = −2α₁` in characteristic `2`. See the third worked example.
- *Dimensions do not suffice in the sharpness statement.* For `SL₂`, `λ = −4` and characteristic `2`,
  `H¹(𝓛(λ))` and `∇(2)` both have dimension `3` and are not isomorphic.

## Layer 5: Parabolic quotients and bundles of higher rank

`P ⊇ B⁻` is a parabolic subgroup with Levi quotient `L = P/U` and simple roots `J`. Write
`f : 𝒫/P → S` and `π : 𝒫/B⁻ → 𝒫/P`.

### 5.1 The Levi torsor

Prove:

- `𝒫 → 𝒫/P` is a `P`-torsor. It induces an `L`-torsor `𝒫_L` on `𝒫/P`, and `𝒫/B⁻` is the full flag
  bundle `𝒫_L/B_L⁻` with `B_L⁻ = B⁻/U`. The line bundles `𝓛(λ)` agree.
- For `β` a root of `L`, `⟨ρ, β^∨⟩` is the same for `G` and for `L`. So if `λ` is admissible for `G`, then
  every `w • λ` with `w` in the Weyl group is admissible for `L`.
- Let `λ` be dominant for `L` and put `V_P(λ) = ind_{B⁻}^P λ` over `ℤ`. This is `∇_L(λ)` inflated to `P`.
  Over every `S`, `π_*𝓛(λ) ≅ 𝓔(V_P(λ))` and `R^q π_*𝓛(λ) = 0` for `q > 0`.

*Route.* The last statement is §4.5 for the `L`-torsor `𝒫_L`. If `λ` is admissible on `S` it is §4.3,
without Kempf's theorem.

*Needs:* §§0.7, 0.9, 2.2, 2.4–2.6, 3.1, 4.3 and 4.5.

**Checks.**

- `P = B⁻`: `L = T` and `π` is the identity. `P = G`: this is the dominant case of §4.5.
- `P = P_α`: `V_P(λ)` has rank `⟨λ, α^∨⟩ + 1`.

### 5.2 Bott's theorem on `𝒫/P`

Let `λ` be dominant for `L`. Prove:

- `R^q f_*𝓔(V_P(λ)) ≅ R^q h_*𝓛(λ)` for all `q`, over every `S`.
- *Bott's theorem.* Suppose that `D⁻(λ)` is invertible on `S`. If `λ` is singular, these vanish for all
  `q`. Otherwise they vanish for `q ≠ ℓ(w)`, and `R^{ℓ(w)}f_*𝓔(V_P(λ)) ≅ 𝒫 ×^G ∇_ℤ(w • λ)`. If `λ` is
  admissible on `S`, the proof does not use Kempf's theorem.
- *Dominant weights.* If `λ` is dominant for `G`, then `D⁻(λ) = 1`. So with no condition on `S`,
  `R^q f_*𝓔(V_P(λ)) = 0` for `q > 0` and `f_*𝓔(V_P(λ)) ≅ 𝒫 ×^G ∇_ℤ(λ)`.
- For `𝒫 = G` the isomorphisms are `G`-equivariant. Over a field of characteristic zero the `V_P(λ)` are
  the irreducible representations of `P`. For `S` over `ℚ` the statements hold for every torsor.
- `ω_f ≅ 𝓔(χ)` for the character `χ` of `P` that is minus the sum of the positive roots outside `L`.

*Route.* By §5.1 the direct images along `h = f ∘ π` are those of §0.2 with one nonzero row. Every element
`w` that occurs has minimal length in its coset, since `λ` is dominant for `L`.

*Source:* Weyman, Theorem 4.1.8, for flag bundles of a vector bundle in characteristic zero, by the same
argument.

*Needs:* §§0.2, 0.6, 0.9, 3.1, 4.2–4.5 and 5.1; ReductiveGroups §§6.2 and 10B.

**Checks.**

- `ℙ² = GL₃/P` and `Ω(1)`: singular, no cohomology.
- `λ` a character of `P`: `V_P(λ)` is a line and the statement is Bott's theorem for a line bundle on
  `G/P`.

### 5.3 General representations and complexes

Let `k` be a field of characteristic zero, `G` split over `k`, `S` a `k`-scheme, `𝒫 → S` a `G`-torsor
and `V` a finite-dimensional representation of `P`. Prove:

- `V` has a filtration by subrepresentations with `U` acting trivially on the graded pieces, which are
  sums of irreducible representations `V_P(λ)`. It induces a filtration of `𝓔(V)` by subbundles.
- If every constituent `λ` of `V` is singular, then `Rf_*𝓔(V) = 0`. If `R^q f_*` vanishes on every
  constituent, it vanishes on `𝓔(V)`. For `P = B⁻` the first statement holds over every field `k` in which
  `D⁻(λ)` is invertible for every weight `λ` of `V`, with the same proof.
- `∑_q (−1)^q [R^q ind_P^G V] = ∑_λ ±[∇(w_λ • λ)]` in the representation ring of `G`, over the regular
  constituents, with the sign `(−1)^{ℓ(w_λ)}`.
- For a bounded complex `V^•` of representations, `Rf_*𝓔(V^•) ≅ 𝒫 ×^G (R ind_P^G V^•)`, with the
  hypercohomology spectral sequence of its terms.
- *Morphisms.* On `G/P`, for finite-dimensional `V` and `W`,
  `Ext^q(𝓔(V), 𝓔(W)) ≅ H^q(G/P, 𝓔(V^∨ ⊗ W)) ≅ R^q ind_P^G(V^∨ ⊗ W)`.

The weights alone do not determine the cohomology of `𝓔(V)`, because the connecting maps depend on the
extension.

*Needs:* §§2.2, 2.5 and 5.2; ReductiveGroups §§6.2 and 7.3.

**Checks.**

- *Connecting maps matter.* On `ℙ¹ = SL₂/B⁻` let `V` be the standard representation tensored with the
  character `−1`. Its constituents are `0` and `−2`, with `H⁰(𝒪) = k` and `H¹(𝒪(−2)) = k`. But
  `𝓔(V) = 𝒪(−1)²` has no cohomology. The split representation with these constituents has both.
- `V` the restriction of a representation of `G`: `𝓔(V)` is trivial and `H^q = V ⊗ H^q(𝒪)`, which is `V`
  in degree zero.

### 5.4 Groups that are not split

Let `𝒢` be a reductive group scheme over a scheme `S`, `t` a type of parabolic subgroups of `𝒢`,
`f : X = Par_t(𝒢) → S`, and `F` a vector bundle on `X`. Suppose that `S` has an étale cover by schemes `S_i`
with the following property. Over `S_i` there is an isomorphism of `𝒢` with a split group `G_i` that takes
`X` to `G_i/P_i`, and `F` becomes `𝓔(V_{P_i}(λ_i))` for a weight `λ_i` that is dominant for the Levi
subgroup of `P_i` and for which `D⁻(λ_i)` is invertible on `S_i`. Prove:

- Whether `λ_i` is singular depends only on the image in `S`, and is locally constant there. Where `λ_i` is
  not singular let `w_i • λ_i` be dominant. Then `ℓ = ℓ(w_i)` and the rank of `∇(w_i • λ_i)` are locally
  constant on `S`.
- Where `λ_i` is singular, `R^q f_*F = 0` for all `q`. Elsewhere `R^q f_*F = 0` for `q ≠ ℓ`, and `R^ℓ f_*F` is
  locally free of the rank given by Weyl's formula. Its formation commutes with every base change.
- If `F` is `𝒢`-linearized and the isomorphisms over the `S_i` respect the linearizations, then `R^ℓ f_*F`
  is a representation of `𝒢` that becomes `∇(w_i • λ_i)` over `S_i`.

The group `Aut_G(𝒫)` of §3.1 is an example, with `X = 𝒫/P`. There §5.2 also describes the direct image.

*Route.* §5.2 gives the statements over each `S_i`. There all direct images of `F` are locally free and `F`
is flat, so by §0.5 their formation commutes with every base change. In particular the fiber of `X` over a
point of `S` has at most one nonzero cohomology group with values in `F`. Its degree and its dimension do
not depend on `i`, so the first statement follows. The rest descends along the cover by §0.1, and the
linearization by §0.6.

*Source:* Demazure (1968), no. 2 with Remark 1, for one reflection on a Severi–Brauer scheme of relative
dimension one, by descent for the flat topology; Ananyevskiy and Samokhin, §2.3, for the direct image along
`𝒫/P → S` of a bundle attached to an equivariant bundle on `G/P`, for `S` smooth over a field. For the
representations of a group over a field that is not split, see Tits, Théorème 3.3: a dominant weight
fixed by the Galois group belongs to a representation over a central division algebra.

*Needs:* §§0.1, 0.5, 0.6, 3.1 and 5.2; SchubertGeometry §1.0; ReductiveGroups §§9D.4–9D.5.

**Checks.**

- *Conjugate rulings.* Let `K/k` be a separable quadratic extension, `𝒢 = Res_{K/k} SL₂` and
  `X = Res_{K/k} ℙ¹`, a quadric surface. The line bundle `𝒪(−n − 2, −n − 2)` is defined over `k` for
  `n ≥ 0`. Over `K` it takes two reflections to reach `𝒪(n, n)`, and the Galois group exchanges them, so
  neither is defined over `k`. The conclusion is: only `H²` is nonzero, and it has dimension `(n + 1)²`. The
  theorem needs the `binom(n, i)` to be invertible in `k`. The Künneth formula over `K` gives the same
  dimension for every `n`.
- *Severi–Brauer schemes.* Let `X → S` have fibers `ℙ^{r−1}` with `r ≥ 2`, and let `F = ω_f`. Then
  `ℓ = r − 1`, the rank is `1`, and the condition holds if `(r − 2)!` is invertible on `S`. This agrees with
  Serre duality, which needs no condition.

## Layer 6: Comparisons

### 6.1 The complex theorem

For `G` over `ℂ` prove that the isomorphisms of §4.2, under the correspondence of `L_μ` on `G/B⁺`
with `𝓛(−w₀μ)`, are isomorphisms of the kind asked for in LieGroups §8.6, and that the
representation in §4.4 is the one in LieGroups §8.7. The action of `G` on `H^q` there is defined by the
linearization, and §2.5 identifies it with the action on `R^q ind`. Two choices of isomorphism differ
by a nonzero scalar.

*Needs:* §§2.5 and 4.2–4.4; LieGroups §§8.3–8.7.

**Checks.**

- `SL₂`, `μ = −3`: both sides are `L(1)` in degree `1`, and `L(1)^* ≅ L(1)`.
- `GL₃`, `μ = (1, 0, 0)`: `−w₀μ = (0, 0, −1)` and both sides are the dual of the standard
  representation.

### 6.2 Vector bundles with structure

Let `E` be a bundle on `S` of one of the following kinds:

- a bundle of rank `n`, with `G = GL_n`;
- a bundle of rank `2m` with a nondegenerate alternating form, with `G = Sp_{2m}`;
- a bundle of rank `2m + 1` with an ordinary quadratic form and an *orientation*, with `G = SO_{2m+1}`.
  An orientation is an isomorphism `det E ≅ 𝒪_S` that fppf-locally is the determinant of an isometry
  with the split form.

Let `𝒫` be its frame torsor, the isomorphisms from the split model that respect the structure. Prove:

- `𝒫` is a `G`-torsor, and `𝓔(V) ≅ E` for the standard representation `V`.
- For `GL_n`, `𝒫/B⁻` is the bundle of complete flags `0 = F_0 ⊂ F_1 ⊂ … ⊂ F_n = E`, and
  `F_i/F_{i−1} ≅ 𝓛(ε_{n+1−i})`. For the other two groups it is the bundle of complete isotropic flags
  `F_1 ⊂ … ⊂ F_m`, and `F_i/F_{i−1} ≅ 𝓛(−ε_i)`.
- So every `𝓛(λ)` is a product of powers of these line bundles. The `𝒫/P` are the bundles of partial
  flags and of partial isotropic flags, and the subbundles `F_i` are the `𝓔` of the steps of the
  filtration of `V` by `P`.

Without an orientation the isometries form a torsor under `O_{2m+1} = μ₂ × SO_{2m+1}`. Its projection to
`SO_{2m+1}` is a torsor with the same isotropic flag bundles and with standard bundle `E ⊗ det E`, where
`(det E)² ≅ 𝒪_S` is given by the half-discriminant. So `E ⊗ det E` always has an orientation, and the
results of Layers 4 and 5 for isotropic flag bundles hold for every ordinary form of odd rank.

*Needs:* §§2.2 and 3.1; SchubertGeometry §§1.1 and 1.6; LefschetzPencilsAndVanishingCycles §2.1.

**Checks.**

- `n = 2`: `𝒫/B⁻ = ℙ(E)`, `𝓛(1, 0) = 𝒪(1)` is the quotient `F_2/F_1`, and `h_*𝓛(1, 0) = E`.
- `Sp₄` and `P` the stabilizer of a Lagrangian subspace: a bundle of three-dimensional quadrics.
- `SO₃`: `F_1` is an isotropic line, `𝒫/B⁻` is the conic `q = 0` in the bundle of lines of `E`, and
  `F_1 ≅ 𝓛(−ε_1)` has degree `−2` on its fibers.

## Layer 7: Representations with small weights

`G` is split reductive over `ℤ`. In characteristic `p` the modules `∇(λ)` need not be simple, and
representations need not be sums of simple ones. This layer deduces from Bott's theorem that neither happens
for representations whose weights are small compared with `p`, and that such representations decompose over
every base.

### 7.1 Simple induced modules

Let `k` be a field and `λ` a dominant weight. Prove:

- `H^N(G/B⁻, 𝓛(w₀ • λ)) ≅ Δ(λ)` as representations, with no condition on `λ`.
- If `λ` is admissible over `k`, then `Δ(λ) ≅ ∇(λ)`, and this representation is absolutely simple.

*Route.* By §3.1, `𝓛(w₀ • λ)^∨ ⊗ ω_h ≅ 𝓛(−w₀λ)`. So the cup product pairs `H^N(G/B⁻, 𝓛(w₀ • λ))` with
`∇(−w₀λ)`, with values in the line `H^N(G/B⁻, ω_h)`, and it is perfect by Serre duality. `G` acts on this
line by a character. The center of `G` acts trivially on `G/B⁻` and on `ω_h = 𝓛(−2ρ)`, and the derived group
has no characters, so the character is trivial. This gives the first statement, since `Δ(λ) = ∇(−w₀λ)^*`.
For admissible `λ`, §§4.2–4.3 give `H^N(G/B⁻, 𝓛(w₀ • λ)) ≅ ∇(λ)` as representations. Now `Δ(λ)` has simple
head `L(λ)`, `∇(λ)` has simple socle `L(λ)`, and `L(λ)` occurs once in each. If the two are isomorphic they
are both `L(λ)`.

*Source:* H. H. Andersen's survey, §4.1, for the first statement, and Andersen and Kulkarni, §3.4, for it
over `ℤ`; Andersen (1983), Proposition 2.10, for the pairing over `ℤ`. The second statement also follows
from Jantzen's sum formula, whose terms cancel in pairs if `λ` is admissible. Andersen (1983) proves that
formula for every `p`.

*Needs:* §§0.3, 0.6, 2.5, 3.1 and 4.1–4.3; SchemeAndStackFoundations §§2.6 and 2.20; ReductiveGroups
§§9D.4 and 10B.

**Checks.**

- `SL₂` in characteristic `p`: `∇(n)` is simple if `n + 1 = c p^k` with `1 ≤ c < p`. For `n < p` this is the
  symmetric power `Sym^n` of the standard representation. For `n = p^k − 1` it is a Steinberg module.
- `SL₂` and `n = p`: `n + 1` is not of this form. `∇(p)` is the space of binary forms of degree `p`,
  and `x^p`, `y^p` span a proper subrepresentation.
- `GL_n` and `λ = ε_1`: the standard representation is simple for every `p`, although `λ` is admissible
  only for `p ≥ n`. So the condition is sufficient and not necessary.

### 7.2 Decomposition over a base

Let `S` be a scheme and `Λ` a finite set of dominant weights that contains every dominant weight smaller
than one of its members. Suppose that every `λ ∈ Λ` is admissible on `S`. Put
`∇_ℤ(λ) = ind_{B⁻}^G λ` over `ℤ`, `∇_S(λ) = ∇_ℤ(λ) ⊗_ℤ 𝒪_S` and `Δ_S(λ) = ∇_S(−w₀λ)^∨`. Prove:

- *The canonical map.* For `λ ∈ Λ`, the map `Δ_S(λ) → ∇_S(λ)` that extends an isomorphism of the weight
  spaces of `λ` is an isomorphism. `Hom_G(∇_S(λ), ∇_S(μ))` is `𝒪_S` if `λ = μ`, and zero otherwise.
- *Decomposition.* Let `V` be a locally free `𝒪_S`-module of finite rank with an action of `G`, all of whose
  dominant weights lie in `Λ`. Then `E_λ = Hom_G(∇_S(λ), V)` is locally free of finite rank, and evaluation
  is an isomorphism

      ⊕_{λ ∈ Λ} ∇_S(λ) ⊗ E_λ ≅ V.

- *Equivalence.* `V ↦ (E_λ)` is an equivalence from these representations to families, indexed by `Λ`, of
  locally free `𝒪_S`-modules of finite rank. It is exact and commutes with every base change.
- *Splitting.* If `S` is affine, every short exact sequence of such representations splits. If `S` is the
  spectrum of a field or of a Dedekind domain, the kernel of every homomorphism between two of them is a
  direct summand, as a representation.
- *Fields.* If `S = Spec k` for a field `k`, then `V` is a direct sum of modules `∇(λ)`, absolutely simple,
  with multiplicities determined by the character of `V`. It is the reduction of a representation of `G` on
  a finite free `ℤ`-module.
- *Lifting.* Let `A` be a ring that is complete for an ideal `I`. If every `λ ∈ Λ` is admissible over `A/I`,
  every such representation over `A/I` lifts to `A`, uniquely up to isomorphism.
- *A bound.* Call a dominant weight `λ` *`p`-small* if `⟨λ + ρ, β^∨⟩ ≤ p` for every positive root `β`. Then
  `λ` is admissible over every field of characteristic `p`, and every smaller dominant weight is `p`-small.
  If `Φ` is empty, every weight is `p`-small. Otherwise let `‖V‖` be the largest `|⟨ν, β^∨⟩|` for `ν` a weight
  of `V` and `β` a root, and let `h(Φ)` be the largest Coxeter number of a component. If
  `p ≥ ‖V‖ + h(Φ) − 1`, all dominant weights of `V` are `p`-small.
- *Levi subgroups.* Let `L` be as in §5.1, `λ` dominant and `p`-small, and `w` an element of the Weyl
  group such that `w • λ` is dominant for `L`. Then `w • λ` is `p`-small for `L`. So the statements above hold for `L` and the
  representations of `L` with such highest weights.

*Route.* By reciprocity `Hom_G(Δ_ℤ(λ), ∇_ℤ(λ)) = Hom_{B⁻}(Δ_ℤ(λ), λ)`, and this is the dual of the weight space
`Δ_ℤ(λ)_λ ≅ ℤ`. A generator is an isomorphism on the weight spaces of `λ`. It is the canonical map, defined
over `ℤ` for every dominant `λ`. Over `ℤ[1/D(λ)]` it is an isomorphism, because it is one modulo every prime
by §7.1.

For the decomposition let `λ` be an element of `Λ` with `⟨λ, 2ρ^∨⟩` largest, and `B⁺` the Borel subgroup with
roots `Φ⁺`. Then no weight of `V` is larger than `λ`. So the projection `V → V_λ` commutes with `B⁻`, and `B⁺`
acts on `V_λ ⊆ V` through `λ`. By reciprocity for `B⁻` and for `B⁺` they give maps `b : V → ∇_S(λ) ⊗ V_λ` and
`a : Δ_S(λ) ⊗ V_λ → V` that are isomorphisms on the weight spaces of `λ`. A map from `Δ_S(λ) ⊗ V_λ` to
`∇_S(λ) ⊗ V_λ` is determined by its value on the weight `λ`, so `b ∘ a` is the canonical map tensored with an
automorphism of `V_λ`. It is an isomorphism, and `V` is the direct sum of the image of `a`, which is
isomorphic to `∇_S(λ) ⊗ V_λ`, and the kernel of `b`. The dominant weights of the kernel lie in `Λ ∖ {λ}`, and
one concludes by induction on `Λ`.

The homomorphisms between the `∇_S(λ)` are computed by reciprocity and duality. A dominant weight `ν ≤ λ`
satisfies `⟨ν, θ^∨⟩ ≤ ⟨λ, θ^∨⟩` for the highest coroot `θ^∨` of each component, and `⟨ρ, β^∨⟩` is the height of
`β^∨`, which is at most `h(Φ) − 1`. For `β` a root of `L`, `⟨w • λ + ρ, β^∨⟩ = ⟨λ + ρ, (w^{-1}β)^∨⟩ ≤ p`.

The equivalence turns a short exact sequence into short exact sequences of locally free modules, and these
split over an affine base. Over a Dedekind domain the image of a homomorphism `V → V′` is finitely generated
and torsion-free, so it is locally free, and its weights are weights of `V`. So the sequence with the kernel
and the image splits.

*Source:* For the maps `a` and `b`: Franjou and van der Kallen, Propositions 17, 20 and 21, over every
commutative ring and for `G` semisimple, where Proposition 21 is the universal property of `Δ(λ)`. For the
canonical map: Andersen and Kulkarni, Proposition 2.1(a), which gives `Hom(Δ_ℤ(λ), ∇_ℤ(λ)) = ℤ`, and
Andersen (1983), Lemma 4.4 and Proposition 4.7, over `ℤ_(p)`. There the image of the map modulo `p` is
`L(λ)`, and the map has an inverse up to a factor `p^m`, with `m = 0` exactly when `D(λ)` is prime to `p`.
Polo and Tilouine, §§1.9–1.10, for `p`-small weights: `Δ(λ)` is simple over `𝔽_p`, all admissible lattices
agree over `ℤ_(p)`, and there are no nontrivial extensions between the `Δ(λ)`. Lan and Suh, Remark 2.30, for
the weights `w • λ` of a Levi subgroup, and Lemma 3.16, for the splitting of a homomorphism. Snowden and
Wiles, §§3.2–3.3, for complete reducibility when `p` is large.

*Needs:* §§0.8, 0.10, 4.1, 4.3, 5.1 and 7.1; ReductiveGroups §§1.1, 7.2 and 10B; Tau Ceti
`TauCeti.ComoduleCat.inducedAdjunction`, `TauCeti.Comodule.tensorInducedIso` and
`BialgHom.lTensor_coact_eq_tmul_one_of_forall_pairing_le`, which shows that `B⁺` acts on `V_λ` through `λ` if
`⟨λ, 2ρ^∨⟩` is largest among the weights of `V`.

**Checks.**

- `GL_n` and `V = End(kⁿ)`, `n ≥ 2`: the dominant weights are `p`-small for `p ≥ n + 1`, and then `V` is the
  sum of the scalars and the simple module of trace-zero matrices. For `p = n` the scalars have trace zero
  and `V` is not semisimple. So the bound cannot be lowered.
- `Sp_{2r}` and `V` the `m`-th tensor power of the standard representation, `m ≥ 1`: here `‖V‖ = m` and
  `h(Φ) = 2r`. The weight `mε_1` has `⟨mε_1 + ρ, θ^∨⟩ = m + 2r − 1`. So the dominant weights of `V` are
  `p`-small exactly when `p ≥ m + 2r − 1`, as in the bound.
- *Weights that are not `p`-small.* For `SL₂` and `p = 2` the weights `1` and `3` are admissible, so
  `Λ = {1, 3}` is allowed. For `p = 3` the weight `8` is admissible, but the smaller weight `6` is not, so
  no `Λ` contains `8`.
- `G = T` a torus: there is no condition, and the decomposition is the one into weight spaces.

### 7.3 Lattices and reduction modulo `p`

Let `𝒪` be a discrete valuation ring with fraction field `K` and residue field `k` of characteristic `p`,
and `V` a finite free `𝒪`-module with an action of `G` whose dominant weights, and the dominant weights
smaller than these, are admissible over `k`. By §7.2 it is enough that the dominant weights of `V` are
`p`-small. Prove:

- *Every lattice splits.* `V` is the direct sum of its intersections with the isotypic parts of `V_K`. The
  intersection for `λ` is `∇_𝒪(λ) ⊗ E_λ` with `E_λ` finite free. The `G`-stable lattices in `V_K` are the
  sums of the `∇_𝒪(λ) ⊗ E′_λ` for lattices `E′_λ` in `E_λ ⊗ K`.
- *Reductions.* The `∇_𝒪(λ) ⊗ k` that occur have the dimensions given by Weyl's formula. They are absolutely
  irreducible and pairwise non-isomorphic. In particular, if `V_K` is absolutely irreducible, so is `V ⊗ k`,
  and every `G`-stable lattice in `V_K` is a multiple of `V`.
- *Dimension.* Let `K` have characteristic zero, and suppose that no component of `Φ` acts trivially on
  `V_K`. If `p ≥ dim V_K`, all dominant weights of `V` are `p`-small. If `p ≥ 2 dim V_K − 1`, the same holds
  for `End(V)`.

*Route.* The first two statements are §7.2 for `S = Spec 𝒪`. For the third let `Φ` be irreducible and
`λ ≠ 0`. The weights of `∇_K(λ)` reach every height from `λ` down to `w₀λ`, so
`dim ∇_K(λ) ≥ 1 + ∑_{β>0} ⟨λ, β^∨⟩`. A chain of positive coroots of heights `1, …, h(Φ) − 1` from a simple
coroot on which `λ` is positive to the highest coroot `θ^∨` shows that the sum is at least
`⟨λ, θ^∨⟩ + h(Φ) − 2`. So `⟨λ + ρ, θ^∨⟩ ≤ dim ∇_K(λ)`. In general apply this to each component. If a
component acts trivially on one constituent, another constituent gives `dim V_K ≥ h` for its Coxeter number
`h`. So `⟨ν, θ^∨⟩ ≤ dim V_K − h + 1` for every weight `ν` of `V`. The weights of `End(V)` are differences of two
weights of `V`. Hence a dominant weight `ν` of `End(V)` satisfies
`⟨ν + ρ, θ^∨⟩ ≤ 2(dim V_K − h + 1) + h − 1 ≤ 2 dim V_K − 1`, because `h ≥ 2`.

*Source:* Snowden and Wiles, Proposition 3.5, who take `p` large; Polo and Tilouine, §1.9.

*Needs:* §§4.1 and 7.2; ReductiveGroups §§6.2 and 10B.

**Checks.**

- `SL₂` over `ℤ_p` and `λ = n < p`: the binary forms of degree `n` and their dual lattice, the divided
  powers, are isomorphic, since the `binom(n, i)` are units. For `n = p` they are not isomorphic, and both
  reductions are reducible. The dimension is then `p + 1`, so the bound `p ≥ dim V_K` is sharp.
- `V_K` the sum of two copies of `∇_K(λ)`: there is one isotypic part. Different lattices in the
  multiplicity space give different lattices in `V_K`, and all are isomorphic.
- `SL₂` and the weights `0, …, p − 1`: the reductions have dimensions `1, …, p`.

## Worked examples

1. *The Lagrangian Grassmannian `X` of `Sp₄`,* a quadric of dimension three. Let `𝒰` be the tautological
   subbundle and `𝒪(1) = det 𝒰^∨`. A weight `(a, b)` with `a ≥ b` gives
   `Sym^{a−b}(𝒰^∨) ⊗ 𝒪(b)`, and `(a, b) + ρ = (a + 2, b + 1)`. For `𝒪(−1)` and `𝒪(−2)` this is
   `(1, 0)` and `(0, −1)`. Both are singular and admissible over every base, so these bundles have no
   cohomology in any characteristic. For `𝒪(−3) = ω_X` it is `(−1, −2)`, with `ℓ = 3` and dominant weight
   `0`, so `H³(ω_X) = k` where `2` is invertible. In characteristic `2` this is Serre duality. The quotient
   `End(𝒰)/𝒪 = Sym²(𝒰^∨) ⊗ 𝒪(−1)` has weight `(1, −1)`, with sum `(3, 0)`. The zero is at a simple root,
   so by the first statement of §4.2 it has no cohomology over any base, and `Ext^•(𝒰, 𝒰) = k` in degree
   `0`. The traceless endomorphisms are the dual bundle. In characteristic `2` they contain the scalars
   and have `h⁰ = h¹ = 1`.
2. *Differentials on the same `X`.* `Ω_X = Sym²𝒰` has weight `(0, −2)`, with sum `(2, −1)`, `ℓ = 1` and
   dominant weight `0`. So `H¹(Ω_X) = k` and the other groups vanish. In characteristic `2` the weight
   is not admissible, since `|n_β(λ)| = 3` occurs, and §4.3 does not apply. But the only negative value is
   `−1`, so `D⁻ = 1`, and by §§4.5 and 5.2 `H¹(Ω_X) = R`, with no other cohomology, over every ring `R`.
3. *Where the theorem fails.* Let `G = SL₃` and `λ = −2α₁`. Then `λ + ρ` has the values `−3, 3, 0` on
   `α₁^∨`, `α₂^∨` and their sum, so `λ` is singular. The value `−3` gives `binom(2, 1) = 2`. Where `2` is
   invertible, `𝓛(λ)` has no cohomology. Let `k` have characteristic `2`. Here `s₁ • λ = α₁`, and `𝓛(α₁)`
   has no cohomology, since `⟨α₁, α₂^∨⟩ = −1`. The map `θ` on `G/P_{α₁}` for `𝓛(α₁)` has the entries
   `1, −2, 1`, so its kernel and its cokernel are both the trivial line bundle, of weight `α₁ − α₁ = 0`. The
   two exact sequences give `H¹(𝓛(λ)) = k` and `H²(𝓛(λ)) = k`.

## Downstream consumers

**PotentialModularityAndCompatibleSystems §1.20** can use §7.3. It needs every invariant lattice to split
along the isotypic parts, and the irreducible parts to have reductions that are absolutely irreducible, of
the expected dimension and pairwise non-isomorphic, at every sufficiently large prime `l`. §7.3 proves this
for lattices stable under the group scheme, once the group is split, for every `l` for which the highest
weights are `l`-small. If no simple factor acts trivially on a representation of dimension `n`, every
`l ≥ n` will do. That section cites Larsen for this comparison at large `l`, and §7.3 proves it with an
explicit bound. The passage from the group scheme to its group of `ℤ_l`-points, and the choice of the
primes, stay in that roadmap. Its §1.21, on residual irreducibility at a set of primes of density one, uses
§1.20.

**AutomorphicBundlesPartII §5.3** uses `p`-small weights `μ` of a group `G₁`, and the weights `w • μ` of its
Levi subgroup `M₁` in the dual BGG complex. Let `G₁` be connected, for example `GSp₄`. By §§7.1–7.3 the
representation of highest weight `μ` over `ℚ` has only one stable `ℤ_(p)`-lattice up to multiples, and the
same holds for `M₁` and `w • μ`. So `Δ`, `∇` and the lattices constructed with Young symmetrizers are
isomorphic there, and they have simple reductions. §7.2 also splits the homomorphisms between tensor powers
that Lan and Suh use in Lemma 3.16. An even orthogonal factor `O_{2r}` is not connected. Layer 7 then
applies to `SO_{2r}`, and since `p` is odd, the mean of a splitting and its conjugate by a reflection is a
splitting for `O_{2r}`. The complex itself belongs to AutomorphicBundles Layer 9. In
AutomorphicBundlesPartII §1.2 the coefficients are the `∇_ℤ(κ)` of a Levi subgroup, and §4.5 proves that
these are free and commute with base change.

SchubertGeometry §3.3 can use §§1.5 and 3.2 for its relative `ℙ¹` direct images, and LieGroups
§§8.6–8.7 can use Layers 1 and 4 for the shift. AutomorphicBundles can use §§2.1–2.5 for its
coefficient functors and for the bundles on the compact dual in its §0.5. Exceptional collections of
homogeneous bundles on `G/P` (Kapranov; Kuznetsov–Polishchuk) use §§5.2–5.3 for vanishing and
morphism spaces. The geometric technique for syzygies (Weyman, Chapter 5) uses §5.3 for the terms of its
complexes.

## Scope and ownership

This roadmap owns the general facts of Layer 0; `ℙ¹`-fibrations with their trace, duality and reflection;
exactness, change of group and direct images for the associated-module functor; Bott's theorem for the flag
bundles of a torsor under a split reductive group; and its form for a reductive group scheme that need not
be split. Layer 0 includes induction in positive degrees (§0.8) and parabolic subgroups over `ℤ` (§0.9). It
also owns the decomposition theorem of §7.2 and its consequences for lattices in §7.3.

It does not construct the associated-module functor, its tensor structure or its rank, which are
AutomorphicBundles §0.4. The quotients `G/P`, the minimal parabolics, the isomorphism `P_α/B⁻ ≅ ℙ¹`, the
ampleness of `𝓛(λ)`, the Demazure operators, and the vanishing theorems in characteristic `p` are
SchubertGeometry's. Induction in degree zero, `∇(λ)`, `Δ(λ)`, parabolic subgroups over a field and complete
reducibility in characteristic zero are ReductiveGroups'. The formula for a projective bundle of any rank is
SchemeKTheoryOperations §5.3, and §1.6 gives its isomorphisms by explicit natural maps. SchubertGeometry §5.6 transports its vanishing theorems to Schubert bundles of
torsors. For the full flag bundle and dominant `λ`, §4.5 also identifies the direct image. The theorem on
the complex flag manifold, with its analytic side, the residue pairing, the weights of the torus on the
fibers and the reflection as a map of `G`-equivariant sheaves over `ℂ`, stays a target of LieGroups
§§8.5–8.7; §6.1 is a comparison. Isotropic flag bundles and their tautological bundles are SchubertGeometry
§1.6. The line bundles `𝓛(λ)` on `G/B⁻` over a base are GroupSchemesOverABase §6.1; §3.1 treats them for a
torsor.

Three roadmaps have cases of Layer 7. That `Δ(λ)` and `∇(λ)` are simple for `λ` in the closed lowest alcove
is the case `q = 1` of QuantumGroupsAtRootsOfUnity §7.3, and with its §7.2 it gives the splitting of
extensions there, both by linkage. For `GL_n` over the integers `𝒪` of a `p`-adic
field and `⟨λ + ρ, β^∨⟩ ≤ p`, PotentialAutomorphyInfrastructure §§0.4 and 0.6 use three facts: `∇_𝒪(λ) ⊗ k` is
simple, extensions between two such reductions split, and `∇_𝒪(λ)^* ≅ ∇_𝒪(−w₀λ)`. They are the case
`G = GL_n` of §§7.1–7.2, which own them for every split `G`. Freeness and base change of `∇_𝒪(λ)` are §4.5.
IntegralWeylModulesOfGeneralLinearGroups bounds
the exponent of `∇_𝒪(λ)/Δ_𝒪(λ)` for `GL_N` and every `λ`, so that the two lattices agree under the strict
bound `⟨λ + ρ, β^∨⟩ < p`. Layer 7 uses Bott's theorem instead. It treats every split group and all
admissible weights.

Not targets: Schur functors and the identification of `∇(μ)` with them; the cohomology of `𝓛(λ)` for weights
with `D⁻(λ)` not invertible, apart from the cases stated in §§4.5 and 7.1; a description of the direct image
in §5.4 by the representation theory of a group that is not split; Kostant's theorem and the Lie algebra
cohomology of `U`; the generation of derived categories; the linkage principle; the values of the scalars in §4.4 between the
isomorphisms given by two reduced words (Demazure (1968), no. 11); derived flag schemes of
complexes, for which see Jiang; the theorems of Jantzen and McNinch that representations of small dimension
in characteristic `p` are semisimple, which include Frobenius twists; representations of the finite groups
`G(k)`, and compatible systems of Galois representations. ArithmeticGaloisRepresentations §7.14 defines the
big subgroups of `GL_n(k)`. Snowden and Wiles, Proposition 5.1, show that the image of `G(k)` is big in an
absolutely irreducible representation of `G` of small dimension and norm. Their proof uses the statement of
§7.2. The bigness criterion is not a target of this roadmap.

## Exact supplier contracts

### From Mathlib

Injective resolutions, right derived functors, group objects and their actions, and binomial
coefficients.

### From Tau Ceti

- `AlgebraicGeometry.Scheme.Hom.higherDirectImage` with flat base change
  `CategoryTheory.IsPullback.isIso_higherDirectImageBaseChange_app`, the projection formula
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso`, and vanishing for affine
  morphisms `AlgebraicGeometry.Scheme.Hom.isZero_higherDirectImage_succ_of_isAffineHom`.
- Right derived functors: acyclic objects, `CategoryTheory.Functor.rightDerivedObjIsoOfAcyclicResolution`,
  `CategoryTheory.Functor.rightDerivedCompObjIsoOfRightAcyclic`,
  `CategoryTheory.Functor.rightDerivedPrecompIsoOfAdapted`,
  `CategoryTheory.Adjunction.rightDerivedTensorIdentityIso`, and the connecting maps
  `CategoryTheory.Functor.rightDerivedδ`.
- Base change for complexes: `HomologicalComplex.homologyBaseChange_bijective_of_flat_quotient`.
- Comodules: `TauCeti.ComoduleCat` with `inducedFunctor` and `inducedAdjunction`, enough injectives for flat
  coalgebras, `retractCofreeOfInjective`, and base change, transitivity and the tensor identity for induction.
- Vectors of highest weight: `BialgHom.lTensor_coact_eq_tmul_one_of_forall_pairing_le`.
- Torsors: `CategoryTheory.GrothendieckTopology.IsTorsor` for a group object, and the quotient by a subgroup
  in `CommHopfAlgCat`. Descent of a scheme with a relatively ample line bundle:
  `TauCeti.DescentDatum.exists_baseChange_hom_isIso_and_isRelativelyAmple_invertibleSheaf_of_isRelativelyAmple`.
- Effective Cartier divisors: `AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier` with
  `dualSheafSection` and conormal sheaves, the divisor of a section of a smooth curve, and the sequence
  `AlgebraicGeometry.Scheme.IdealSheafData.shortExact_tensor_toPushforwardSubscheme`.
- `TauCeti.SchemeAction.LinearizedModules`.
- `TauCeti.AlgebraicGeometry.projectiveLine.cohomologyOneDifferentialsLinearEquiv`.
- Subgroups attached to a cocharacter: `TauCeti.Cocharacter.parabolicDefiningHopfIdeal`,
  `TauCeti.Cocharacter.leviDefiningHopfIdeal`, `BialgHom.parabolicCharacterEquivLevi`.
- The cobar resolution, `TauCeti.Comodule.quasiIso_toCobarResolution`.
- `RootPairing.latticeDotAction` with `RootPairing.latticeDotAction_ofIdx_eq_self_iff`.
- `Nat.forall_not_dvd_choose_iff`, and `TauCeti.binaryFormDual` with `TauCeti.binaryFormDualEquiv`,
  `TauCeti.SpecialLinear.dualBinaryFormsHom_bijective_iff` and
  `TauCeti.SpecialLinear.tensorMap_subtype_binaryFormsInvariantTensor`.
- Divided powers as symmetric tensors: `DividedPowerAlgebra.symmetricTensorEquiv`.
- Cohomology of projective space over a ring: `Module.Basis.bijective_cohomologyMul_flip`,
  `Module.Basis.cohomologyTopBasis_repr_cohomologyMul`,
  `TauCeti.SymmetricAlgebra.cohomologyMul_mul` and `Module.Basis.cohomologyTopTrace`.
- On a projective bundle: `symmetricPowerIsoPushforwardTwistingSheaf` and
  `isZero_higherDirectImage_projection_of_rank_le`, in the namespace
  `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`.
- Associated modules for an affine torsor over an affine base:
  `TauCeti.ComoduleAlgebra.baseChangeContractedProductEquiv` and
  `TauCeti.ComoduleAlgebra.exact_contractedProductMap`.

*Versions.* The Tau Ceti names in this README were checked at commit `c7483bbfab1e` of its main branch. The
following are not yet in `f98bd9c3c208`, the commit that this repository pins. `Suggested.lean` compiles at the
pin and uses none of them.

- In `AlgebraicGeometry.Scheme`: `IdealSheafData.dualSheafSection` and
  `Modules.isFiniteLocallyFree_iff_forall_pullback_of_mem_fpqcTopology`.
- In `BialgHom`: `isUnipotentRadicalCandidate_unipotentDefiningHopfIdeal_map_parabolic`,
  `lTensor_coact_eq_tmul_one_of_forall_pairing_le` and `parabolicCharacterEquivLevi`.
- In `CategoryTheory`: `Adjunction.rightDerivedTensorIdentityIso`,
  `CommSq.higherDirectImageBaseChange_horiz_comp`,
  `CommSq.isIso_higherDirectImageBaseChange_app_horiz_comp_iff_of_flat`, `Functor.rightAcyclic`,
  `Functor.rightDerivedCompObjIsoOfRightAcyclic`, `Functor.rightDerivedObjIsoOfAcyclicResolution`,
  `Functor.rightDerivedPrecompIsoOfAdapted` and `ShortComplex.ShortExact.rightAcyclic_X₃`.
- In `CoalgHom`: `preservesInjectiveObjects_inducedFunctor`.
- In `CommHopfAlgCat`: `isTorsor_representedQuotientProjection`.
- In `Module.Basis`: `cohomologyTopBasis_repr_cohomologyMul` and `cohomologyTopTrace`.
- In `RootPairing`: `eq_one_of_latticeDotAction_mem_dominantChamber`,
  `exists_latticeDotAction_mem_dominantChamber_or`, `latticeDotAction`, `latticeDotAction_ofIdx_eq_self_iff` and
  `two_smul_latticeDotAction_add`.
- In `TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle`:
  `isZero_higherDirectImage_projection_of_rank_le`, `symmetricPowerIsoPushforwardTwistingSheaf` and
  `twistingSheafTensorProductIso`.
- In `TauCeti.AlgebraicGeometry.projectiveLine`:
  `cohomologyOneDifferentialsLinearEquiv_eq_relativeDifferentialsResidueTrace` and
  `exists_mem_pullback_mk_eq_pullback_twistingSheafClass`.
- In `TauCeti`: `Comodule.inducedBaseChangeEquiv`, `Comodule.quasiIso_toCobarResolution`,
  `Comodule.tensorInducedIso`, `ComoduleAlgebra.baseChangeContractedProductEquiv`,
  `ComoduleAlgebra.exact_contractedProductMap`, `ComoduleCat.instEnoughInjectivesOfFlat`,
  `ComoduleCat.retractCofreeOfInjective`,
  `DescentDatum.exists_baseChange_hom_isIso_and_isRelativelyAmple_invertibleSheaf_of_isRelativelyAmple`,
  `SchemeAction.Linearization`, `SchemeAction.LinearizedModules`,
  `SpecialLinear.dualBinaryFormsHom_bijective_iff`, `SpecialLinear.tensorMap_subtype_binaryFormsInvariantTensor`
  and `binaryFormDualEquiv`.

### From AutomorphicBundles

§0.4, the functor `associatedCoefficient` with its pullback and tensor statements, for arbitrary comodules,
and its statements on rank and duals, for finite locally free ones.

### From SchubertGeometry

§1.0, the scheme of parabolic subgroups of a given type, the quotients `G/P` and their base change;
§1.1 and §1.6, flags of vector bundles and isotropic flags; §§2.1–2.2, the minimal parabolic projection as
a `ℙ¹`-bundle; §3.1, line bundles and their degrees; §§5.5–5.6, vanishing for dominant weights over every
field.

### From GroupSchemesOverABase

§6.1, the line bundles `𝓛(λ)` on `G/B⁻` over a base, with their linearizations and ampleness.

### From EquivariantIntersectionTheory

§1.1 and §1.4, linearized invertible modules.

### From ReductiveGroups

§1.1, induction and reciprocity; §6.2, complete reducibility; §§7.2–7.3, root data, and parabolic subgroups
with their Levi decompositions over a field; §9D.3, the existence and
isomorphism theorems; §9D.4, reductive groups over a base, the center and the derived group; §9D.5, maximal
tori, Borel subgroups and splitting on an étale cover; §9D.8, twisted
forms; §10B, the modules `∇(λ)` and `Δ(λ)`, their
socles, heads and characters.

### From DerivedModuleAlgebra

§0.DP.2, the homogeneous divided powers `Γ^d` and their base change.

### From SchemeKTheoryOperations

§5.3, direct images of the twisting sheaves on a projective bundle and their base change, and the Koszul
complex of `π^*W ⊗ 𝒪(−1) → 𝒪`.

### From StableReduction

§0.1, differentials over a base that is not affine.

### From SchemeAndStackFoundations

§§0.11, 1.1 and 1.1a, descent; §§1.15–1.16, torsors and contracted products; §2.6, quasi-coherent cohomology and
its vanishing above the fiber dimension; §2.20, Serre duality.

### From LefschetzPencilsAndVanishingCycles

§2.1, ordinary quadratic forms.

### From LieGroups

§§8.3–8.7, the complex line bundles, the action on their cohomology, the shift and the theorem, for the
comparison only.

## References

- T. Alexandre, [*Positivity, plethysm and hyperbolicity of Siegel
  varieties*](https://arxiv.org/abs/2206.05804v4), arXiv:2206.05804v4, Proposition 5.10, pp. 26–27.
- A. Ananyevskiy and A. Samokhin, [*Semiorthogonal decompositions for families of twisted flag
  varieties*](https://arxiv.org/abs/2609.05203v1), arXiv:2609.05203v1, §2.3, pp. 11–13.
- H. H. Andersen, *The first cohomology group of a line bundle on G/B*, Invent. Math. **51** (1979),
  287–296, §§1–3, above all Corollary 1.3, Corollary 2.2, Lemma 2.3, Corollary 3.2 and Theorem 3.5. Cited as
  (1979a).
- H. H. Andersen, [*Cohomology of line bundles on G/B*](http://www.numdam.org/item?id=ASENS_1979_4_12_1_85_0),
  Ann. Sci. École Norm. Sup. (4) **12** (1979), 85–100, §2. Cited as (1979b).
- H. H. Andersen, *The Frobenius morphism on the cohomology of homogeneous vector bundles on G/B*, Ann. of
  Math. **112** (1980), 113–121.
- H. H. Andersen, *The strong linkage principle*, J. Reine Angew. Math. **315** (1980), 53–59.
- H. H. Andersen, [*Filtrations of cohomology modules for Chevalley
  groups*](http://www.numdam.org/item?id=ASENS_1983_4_16_4_495_0), Ann. Sci. École Norm. Sup. (4) **16**
  (1983), 495–528, §§1–4. Cited as (1983).
- H. H. Andersen, [*Representation theory via cohomology of line bundles*](https://arxiv.org/abs/2201.01052v1),
  arXiv:2201.01052v1, §§2–5. A survey, used here for the history, for the proof of the strong linkage
  principle and for Theorem 5.8.
- H. H. Andersen and U. Kulkarni, [*Sum formulas for reductive algebraic
  groups*](https://arxiv.org/abs/math/0612768v1), Adv. Math. **217** (2008), 419–447,
  [doi:10.1016/j.aim.2007.07.002](https://doi.org/10.1016/j.aim.2007.07.002), Proposition 2.1 and §§3.4–3.6. The
  numbering is that of arXiv:math/0612768v1.
- R. Bott, *Homogeneous vector bundles*, Ann. of Math. **66** (1957), 203–248.
- B. Conrad, *Reductive group schemes*, in: Autour des schémas en groupes I, Panoramas et Synthèses
  **42–43**, Soc. Math. France, 2014, §4.1, §5.2 and Proposition 5.4.5.
- M. Demazure and A. Grothendieck (eds.), *Schémas en groupes (SGA 3)*, Lecture Notes in Math. **151–153**,
  Springer, 1970.
- M. Demazure, *Une démonstration algébrique d'un théorème de Bott*, Invent. Math. **5** (1968), 349–356.
- M. Demazure, *A very simple proof of Bott's theorem*, Invent. Math. **33** (1976), 271–272.
- A. Dhillon and S. Roy-Chowdhury, [*Semiorthogonal decompositions for generalized Severi–Brauer
  schemes*](https://arxiv.org/abs/2405.00580v1), arXiv:2405.00580v1, Lemma 7.7, p. 12.
- V. Franjou and W. van der Kallen, [*Power reductivity over an arbitrary
  base*](https://arxiv.org/abs/0806.0787v2), Doc. Math., Extra Volume Suslin (2010), 171–195,
  [doi:10.4171/dms/5/5](https://doi.org/10.4171/dms/5/5), Propositions 16, 17, 20 and 21, pp. 179–181.
- S. Garibaldi, R. M. Guralnick and D. K. Nakano, [*Globally irreducible Weyl
  modules*](https://arxiv.org/abs/1604.08911v3), J. Algebra **477** (2017), 69–87,
  [doi:10.1016/j.jalgebra.2016.11.038](https://doi.org/10.1016/j.jalgebra.2016.11.038), Proposition 3.3. The
  numbering is that of arXiv:1604.08911v3.
- W. Haboush, *A short proof of the Kempf vanishing theorem*, Invent. Math. **56** (1980), 109–112.
- J. C. Jantzen, [*Representations of Algebraic Groups I*](https://archive.mpim-bonn.mpg.de/id/eprint/607/),
  preprint MPI/SFB 85-9, Bonn, 1985, §§4.2–4.13 and 5.7–5.16. The numbering differs from the second edition
  (AMS, 2003).
- Q. Jiang, [*Derived Grassmannians and derived Schur functors*](https://arxiv.org/abs/2212.10488v3),
  arXiv:2212.10488v3, Theorem 5.35 and Variant 5.37.
- M. M. Kapranov, *On the derived categories of coherent sheaves on some homogeneous spaces*, Invent.
  Math. **92** (1988), 479–508.
- G. Kempf, *Linear systems on homogeneous spaces*, Ann. of Math. **103** (1976), 557–591.
- A. Kuznetsov and A. Polishchuk, [*Exceptional collections on isotropic
  Grassmannians*](https://arxiv.org/abs/1110.5607v2), arXiv:1110.5607v2, Theorem 2.15.
- K.-W. Lan and J. Suh, [*Vanishing theorems for torsion automorphic sheaves on compact PEL-type Shimura
  varieties*](https://doi.org/10.1215/00127094-1548452), Duke Math. J. **161** (2012), 1113–1170, §2.6 and
  Lemma 3.16, with the authors' errata.
- J. Lurie, *A proof of the Borel–Weil–Bott theorem*, note, Theorems 3 and 5.
- P. Polo and J. Tilouine, [*Bernstein–Gelfand–Gelfand complexes and cohomology of nilpotent groups over
  `ℤ_(p)` for representations with `p`-small weights*](https://arxiv.org/abs/math/0012093v1), Astérisque
  **280** (2002), 97–135, §§1.9–1.10.
- J.-P. Serre, [*Représentations linéaires et espaces homogènes kählériens des groupes de Lie
  compacts*](http://www.numdam.org/item?id=SB_1951-1954__2__447_0), Séminaire Bourbaki, exposé 100, May
  1954, pp. 447–454.
- A. Snowden and A. Wiles, [*Bigness in compatible systems*](https://arxiv.org/abs/0908.1991v3),
  arXiv:0908.1991v3, §§3.1–3.3, Propositions 3.5 and 5.1.
- The Stacks Project, Tags [00RW](https://stacks.math.columbia.edu/tag/00RW) (Lemma 10.131.13),
  [01XX](https://stacks.math.columbia.edu/tag/01XX) (Lemma 30.8.4),
  [02KH](https://stacks.math.columbia.edu/tag/02KH) (Lemma 30.5.2),
  [02KQ](https://stacks.math.columbia.edu/tag/02KQ) (Lemma 35.23.1) and
  [02KU](https://stacks.math.columbia.edu/tag/02KU) (Lemma 35.23.6).
- J. Tits, [*Représentations linéaires irréductibles d'un groupe réductif sur un corps
  quelconque*](http://gdz.sub.uni-goettingen.de/dms/resolveppn/?PPN=GDZPPN002185725), J. Reine Angew. Math.
  **247** (1971), 196–220, Théorème 3.3, pp. 203–204.
- J. Weyman, *Cohomology of Vector Bundles and Syzygies*, Cambridge University Press, 2003, §§4.1–4.3
  and Chapter 5.
