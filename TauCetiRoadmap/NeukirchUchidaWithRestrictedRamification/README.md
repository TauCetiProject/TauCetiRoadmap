# Roadmap: the Neukirch–Uchida theorem with restricted ramification

**Summary.** For a number field `K` and a set `S` of primes of `K`, let `K_S` be the maximal
extension of `K` unramified outside `S` and the archimedean places, and `G_{K,S} = Gal(K_S/K)`. The
Neukirch–Uchida theorem says that `G_K` determines `K`. This roadmap proves the same for `G_{K,S}`
when `S` is large in Ivanov's sense, without the automorphic input of Chenevier–Clozel that the
published theorems with density hypotheses use. The headline theorem is:

- **Theorem A** [after Shimizu 2022, Thm. 5.1, and Ivanov 2017, Cor. 3.6]. For `i = 1, 2` let `K_i`
  be a number field, `S_i` a set of primes of `K_i`, and `M_i/K_i` a finite Galois extension such
  that, up to a set of Dirichlet density zero, every prime of `K_i` that splits completely in `M_i`
  lies in `S_i`. If `G_{K₁,S₁}` and `G_{K₂,S₂}` are isomorphic as topological groups, then `K₁` and
  `K₂` are isomorphic.

With `S` all primes and `M = K` this is the weak form of Neukirch–Uchida. Some hypothesis on `S` is
needed: for `S = ∅`, `G_{ℚ,∅}` and `G_{ℚ(√5),∅}` are both trivial. The sets `S` allowed by Theorem A
can have density as small as one likes, and may omit all primes above any finite set of rational
primes.

Theorem A is the special case of [Shimizu 2022, Cor. 5.2], and so of Thm. 5.1 there, in which `S_i`
almost contains `cs(M_i/K_i)`: by §2.4 such sets satisfy hypotheses (a) and (b) of Cor. 5.2.
Shimizu's general theorems are not targets of this roadmap. Their proof needs the decomposition
groups at the primes of `S_i` to be full and obtains this from [Chenevier–Clozel 2009, Rem. 5.3]
(Shimizu 2022, Prop. 2.2), an automorphic result that no Tau Ceti roadmap supplies and that cannot
be cited as an unproved input. Under Theorem A's hypothesis fullness comes instead from
StableSetsOfPrimes §3.8, and Ivanov's recognition of decomposition groups (Layer 1) replaces the
route of [Shimizu 2022, Prop. 2.1 and Thm. 2.6] to the local correspondence.

The proof has two halves. The first recovers the decomposition groups of `G_{K,S}` at the primes of
`S` from the topological group alone. For an odd prime `p`, the `p`-Sylow subgroups of the absolute
Galois group of an `ℓ`-adic field with `ℓ ≠ p` are non-abelian Demushkin groups of rank `2`,
"groups of `p`-decomposition type"; Ivanov shows that, when `S` is sharply `p`-stable at every finite
level (`(⋄_p)` below) and the completions of `K_S` at the primes of `S` contain `μ_p`, the maximal
such subgroups of `G_{K,S}` that satisfy a divisibility condition are exactly the `p`-Sylow
subgroups of the decomposition groups at the primes of `S` not above `p`, and that the primes can be
read off from them. Running this for `p = 3` and `p = 5` recovers every decomposition group at `S`.
Under Theorem A's hypothesis these decomposition groups are the full local Galois groups, so an
isomorphism `G_{K₁,S₁} ≅ G_{K₂,S₂}` induces a bijection of primes preserving residue
characteristics, local degrees and Frobenius elements. The second half, Shimizu's, compares
Frobenius elements in the maximal multiple `ℤ_l`-extensions of corresponding finite subextensions,
and uses a Chebotarev argument and the growth of `ℤ_l`-ranks to conclude that the two fields are
conjugate.

The roadmap builds on StableSetsOfPrimes, which supplies stable sets, the realization of local
extensions, full local Galois groups for sets almost containing `cs(M/K)` and the vanishing of
`Ш²` in the limit; on DecompositionGroupsOfNumberFields, which supplies decomposition groups in
infinite Galois extensions and the invariants of an isomorphism of full local Galois groups; on
ArithmeticGaloisRepresentations, for decomposition groups of `G_K` and the Chebotarev density
theorem for `ℓ`-adic quotients; and on IntegralIwasawaTheory, for the maximal multiple
`ℤ_l`-extension and the Leopoldt defect. It agrees with NeukirchUchida when `S` is all primes.

Layer 0 sets up the primes of `K_S` and their decomposition groups, and the group theory of groups
of `p`-decomposition type and of their occurrence in local Galois groups. Layer 1 proves Ivanov's
recognition of the decomposition groups away from `p`, and its consequence for sets almost
containing `cs(M/K)`. Layer 2 turns it into a local correspondence preserving the local invariants,
and compares degrees and densities. Layer 3 supplies the `ℤ_l`-ranks of number fields, Layer 4
Shimizu's comparison of `ℤ_l`-towers, and Layer 5 assembles Theorem A.

## Conventions

- **Number fields and `K_S`.** As in StableSetsOfPrimes: `K` is a number field, a set of primes of
  `K` is a `Set (IsDedekindDomain.HeightOneSpectrum (𝓞 K))`, and archimedean places are always
  allowed to ramify. `K_S` is Tau Ceti's `RestrictedRamification.maxUnramifiedOutside K K̄ S` inside
  `K̄ = AlgebraicClosure K`, and `G_{K,S}` is `RestrictedRamification.galoisGroupS K K̄ S`, with the
  Krull topology. In Ivanov's and Shimizu's notation `K_S` here is `K_{S∪S_∞}`. Every open subgroup
  `U ≤ G_{K,S}` is `Gal(K_S/L)` for the finite subextension `L = K_S^U`, and `K_S = L_{S_L}`
  (StableSetsOfPrimes §3.1). `S_ℓ` is the set of primes of `K` above the rational prime `ℓ`.
- **Primes of algebraic extensions.** A prime of an algebraic extension `F` of `ℚ` is a
  nonarchimedean place of `F`, as in DecompositionGroupsOfNumberFields (Tau Ceti
  `AbsoluteValue.Place F` with `IsNonarchimedean`). A prime `𝔓` of `F ⊇ K` lies over
  `v ∈ HeightOneSpectrum (𝓞 K)` when `{x ∈ 𝓞 K : 𝔓(x) < 1} = v`. For `K ⊆ F ⊆ K_S`, `T(F)` is the
  set of primes of `F` over a set `T` of primes of `K`; for a finite `F` it is the pull-back
  `T_F` of StableSetsOfPrimes.
- **Decomposition groups.** For a prime `𝔓` of `K_S` and a closed subgroup `U ≤ G_{K,S}`,
  `D_𝔓(U) = MulAction.stabilizer U 𝔓`, and `D_𝔓 = D_𝔓(G_{K,S})`; for `U = Gal(K_S/L)` we also write
  `D_𝔓(K_S/L)`. `D_{𝔓,p}` denotes a `p`-Sylow subgroup of `D_𝔓` (Tau Ceti `IsProPSylow`). The
  decomposition group is **full** if the completion `(K_S)_𝔓` is algebraically closed, equivalently
  (§0.1) if restriction maps the decomposition group of `G_K` at a prime of `K̄` above `𝔓`
  isomorphically onto `D_𝔓`.
- **Frobenius lifts.** An element `g ∈ D_𝔓(K_S/L)` is a Frobenius lift at `𝔓` if
  `𝔓(g x − x^q) < 1` whenever `𝔓(x) ≤ 1`, with `q` the residue cardinality of `𝔓` over `L`, as in
  DecompositionGroupsOfNumberFields.
- **Sets of rational primes.** For a set `T` of primes of `K`, `P_T` is the set of rational primes
  `ℓ` with `S_ℓ ⊆ T` (Shimizu's `P_{T,f}`). For a finite `L/ℚ`, `cs(L/ℚ)` is the set of rational
  primes unramified in `L` with `[L : ℚ]` primes of degree one above them, as in StableSetsOfPrimes;
  for Galois `L/ℚ` these are the primes splitting completely. For `T` a set of primes of `K`,
  `T ∩ cs(L/ℚ)(K)` abbreviates the primes of `T` above `cs(L/ℚ)`.
- **Densities.** As in StableSetsOfPrimes: `δ(T) = d` is Mathlib's `HasDirichletDensity`, and
  `δ_sup`, `δ_inf` are read through Tau Ceti's `IsUpperDirichletDensityBound` and
  `IsLowerDirichletDensityBound`. Shimizu's `δ(T) ≠ 0` means `δ_sup(T) > 0`, that is, `0` is not an
  upper density bound of `T`. `T ⊂~ T'` means `δ(T ∖ T') = 0` (`AlmostSubset` in
  `Suggested.lean`).
- **Stability.** Stable, persistent and sharply `p`-stable sets for an algebraic extension `𝓛/K`
  are those of StableSetsOfPrimes Layer 1. For an odd prime `p`, `S` satisfies **`(⋄_p)`** if for
  every finite `L ⊆ K_S` and every `N` with `L ⊆ N ⊆ K_S`, the set `S_L` is sharply `p`-stable for
  `N/L`. By StableSetsOfPrimes §1.3 (Ivanov 2016, Lemma 2.7), if `S` is sharply `p`-stable for
  `K_S/K` then some finite `L₀ ⊆ K_S` has the property that `S_{L₀}` satisfies `(⋄_p)` over `L₀`.
  A sharply `p`-stable set is stable for `K_S/K`, by the uniform lower bound of StableSetsOfPrimes
  §1.4(iii), since the finite subextensions of `K_S/K` are among those of `K_S(μ_p)/K`.
- **Groups of `p`-decomposition type.** `p` is an **odd** prime. A profinite group `G` is of
  `p`-decomposition type if it is a non-abelian Demushkin group of rank `2` (Tau Ceti
  `IsDemushkin p G` with `demushkinRank = 2`), equivalently (§0.2) `G ≅ ℤ_p ⋊ ℤ_p` with the second
  factor acting faithfully. The case `p = 2` is excluded, see the Checks of §0.2.
- **The technical condition.** A closed subgroup `H` of a profinite group `G` satisfies **(TC)**
  in `G` if `p^∞` divides the supernatural index `(U : ⟨⟨H⟩⟩_U)` (Tau Ceti
  `Subgroup.profiniteIndex`) for every open `U ≤ G` containing `H`, where `⟨⟨H⟩⟩_U` is the smallest
  closed normal subgroup of `U` containing `H` [Ivanov 2017, Thm. 3.5].
- **Isomorphisms.** An isomorphism of Galois groups is a `ContinuousMulEquiv`. For
  `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}` and an open `U₁ ≤ G_{K₁,S₁}`, `U₂ = σ(U₁)` and `L_i = K_{i,S_i}^{U_i}`
  are the corresponding finite subextensions.
- **`ℤ_l`-quotients.** For a number field `L` and a prime `l`, `Γ_{L,l}` is the Galois group of the
  maximal multiple `ℤ_l`-extension `L^{(∞,l)}` of `L` (IntegralIwasawaTheory §2.7a), of `ℤ_l`-rank
  `r_l(L) = r₂(L) + 1 + δ_l(L)` with `δ_l(L)` the Leopoldt defect (IntegralIwasawaTheory §2.2). For
  `L'/L` finite, `π_{L'/L} : Γ_{L',l} → Γ_{L,l}` is induced by the inclusion `G_{L'} ⊆ G_L`.
- **A common algebraic closure.** Layers 4 and 5 compare subfields of one algebraic closure `ℚ̄` of
  `ℚ`, as Shimizu does. For abstract number fields `K₁, K₂`, fix embeddings `K_i → ℚ̄` and
  isomorphisms `AlgebraicClosure K_i ≅ ℚ̄` extending them (Mathlib `IsAlgClosure.equiv`), and
  transport `K_{i,S_i}` along them; the conclusion `K₁ ≅ K₂` does not depend on these choices.

Suggested home: `TauCeti/NumberTheory/NumberField/Anabelian/RestrictedRamification/`.

## Layer 0: primes of `K_S` and groups of `p`-decomposition type

### 0.1 Primes and decomposition groups of `K_S`

Let `S` be a set of primes of `K`.

- **Action and restriction.** `G_{K,S}` acts on the primes of `K_S`, transitively on those over a
  given prime of `L` for every finite `L ⊆ K_S`; `D_{g𝔓} = g D_𝔓 g⁻¹`, `D_𝔓` is closed, and
  `D_𝔓(K_S/L) = D_𝔓 ∩ Gal(K_S/L)`. These are DecompositionGroupsOfNumberFields §0.3 for the Galois
  extension `K_S/K`.
- **Local Galois groups.** For a prime `P` of `K̄` over `𝔓` and `v` the prime of `K` below,
  restriction maps the decomposition group `G_P(K̄/K) ≅ G_{K_v}` onto `D_𝔓` with kernel
  `G_P(K̄/K) ∩ Gal(K̄/K_S)`, so `D_𝔓 ≅ Gal((K_S)_𝔓/K_v)` (DecompositionGroupsOfNumberFields §0.4).
  Through ArithmeticGaloisRepresentations §2.1 (*Absolute-value places*) and Tau Ceti
  `finitePlaceEquivMaximalIdeal`, `G_P(K̄/K)` is StableSetsOfPrimes' `GaloisRep.decompositionGroup K Q`
  for the maximal ideal `Q` of the integral closure of `𝓞 K` in `K̄` cut out by `P`, and its
  inertia subgroup is `GaloisRep.inertiaGroup K Q`; `I_𝔓 ⊆ D_𝔓` is the image of the latter.
- **Fullness.** `D_𝔓` is full exactly when `GaloisRep.decompositionGroup K Q ⊓ Gal(K̄/K_S) = ⊥`.
  Fullness depends only on `𝔓`, not on the base: if `D_𝔓` is full then `D_𝔓(K_S/L) ≅ G_{L_w}` for
  every finite `L ⊆ K_S`, `w` the prime of `L` below `𝔓`.
- **Sets almost containing `cs(M/K)`.** If `cs(M/K) ⊂~ S` for a finite Galois `M/K`, then by
  StableSetsOfPrimes §3.8 (with `R = ∅`) `D_𝔓` is full for every `𝔓 ∈ S(K_S)`, and for a prime `𝔓`
  of `K_S` over `v ∉ S` the completion `(K_S)_𝔓` is the maximal unramified extension of `K_v`, so
  `D_𝔓 ≅ Ẑ` and `I_𝔓 = 1`.

*Needs:* DecompositionGroupsOfNumberFields §§0.3–0.4; ArithmeticGaloisRepresentations §2.1;
StableSetsOfPrimes §§3.1, 3.8; ArithmeticGaloisDuality §R02.3.1; Tau Ceti
`TauCeti.RestrictedRamification.maxUnramifiedOutside`, `AbsoluteValue.Place.instMulAction`,
`finitePlaceEquivMaximalIdeal`.

**Check.** `K = ℚ`, `S = cs(ℚ(i)/ℚ)`, the primes `≡ 1 mod 4`: `D_𝔓 ≅ G_{ℚ_5}` for `𝔓` over `5`, and
`D_𝔓 ≅ Ẑ`, generated by a Frobenius lift, for `𝔓` over `3`.

### 0.2 Groups of `p`-decomposition type

Let `p` be odd and `G` of `p`-decomposition type.

- **Structure.** `G = ⟨x⟩ ⋊ ⟨y⟩` with `⟨x⟩ ≅ ⟨y⟩ ≅ ℤ_p` and `y x y⁻¹ = x^u` for some
  `u ∈ 1 + pℤ_p`, `u ≠ 1`. Conversely every such semidirect product is of `p`-decomposition type,
  with Demushkin invariant `q = p^{v_p(u−1)}`. Proof: Demushkin's theorem [NSW, Thm. 3.9.11] in the
  form of ProfiniteProPGroups Layer 9 (`isDemushkin_marked_of_q_ne_two`; for `p` odd, `q ≠ 2`) gives
  the relation `x^q (x, y) = 1`, that is `y⁻¹ x y = x^{1−q}`, and `q ≠ 0` because `G` is not
  abelian; `G` is torsion-free since `cd_p G = 2`, and `G/⟨x⟩ ≅ ℤ_p` is free on the image of `y`.
  Conversely the extension of `ℤ_p` by `ℤ_p` is a Poincaré group of dimension `2` [NSW, Thm. 3.7.4],
  hence Demushkin [NSW, Prop. 3.7.6], of rank `2` because `u ≡ 1 mod p`.
- **Subgroups** [Ivanov 2014, Lemma 2.2, as used in Ivanov 2017, §3.1 and the proofs of Lemma 3.4,
  Thm. 3.5 and Cor. 3.6]. Write `I = ⟨x⟩`.
  - (i) Every open subgroup of `G` is of `p`-decomposition type: it is `(U ∩ I) ⋊ ⟨y^{p^b} x^c⟩`,
    with action by `u^{p^b} ≠ 1`, since `1 + pℤ_p` is torsion-free for `p` odd.
  - (ii) A closed subgroup of infinite index is `1` or `≅ ℤ_p`: if it meets `I` nontrivially and
    maps nontrivially to `G/I ≅ ℤ_p`, its intersection with `I` and its image are open, so it is
    open; otherwise it lies in `I` or embeds in `G/I`. Hence a closed subgroup `H` with
    `H²(H, 𝔽_p) ≠ 0`, in particular one of `p`-decomposition type, is open.
  - (iii) `I` is the unique maximal closed normal procyclic subgroup of `G`: a closed normal
    procyclic `N` generated by `x^a y^b` with `b ≠ 0` contains `[x, x^a y^b] = x^{1−u^b} ≠ 1`, which
    does not commute with `x^a y^b`. So `I`, `G/I ≅ ℤ_p` and the faithful character
    `G/I → Aut(I) = ℤ_p^×` are determined by the group `G`.
  - (iv) `H²(G, 𝔽_p) ≅ 𝔽_p` and `cd_p G = 2`.
  - (v) A continuous surjection `G ↠ G'` onto a profinite group `G'` that contains a closed subgroup
    of `p`-decomposition type is an isomorphism. Proof: if the kernel `N` meets `I` nontrivially,
    the image `Ī` of `I` in `G'` is finite and normal with `G'/Ī` procyclic. The centralizer of `Ī`
    is then open in `G'` and is a central extension of a procyclic group by a finite one, hence
    abelian with an open procyclic subgroup `C`. A closed subgroup of `G'` of `p`-decomposition type
    would meet `C` in an open procyclic subgroup of itself, against (i). If `N ∩ I = 1`, `N` embeds
    in `G/I`, is procyclic and normal, hence `N ⊆ I` by (iii) and `N = 1`.

The structure statement and (i)–(v) are proved here from the presentation, and do not depend on
[Ivanov 2014], which is cited for attribution only.

*Lean:* `IsOfDecompositionType` (the definition) and `isOpen_of_isOfDecompositionType` ((ii)).

*Needs:* ProfiniteProPGroups Layers 7 and 9; ProfiniteCohomology Layer 11; Tau Ceti
`TauCeti.IsDemushkin`, `TauCeti.demushkinRank`.

**Checks.**

- `ℤ_p × ℤ_p` is Demushkin of rank `2` with `q = 0`, and is excluded because it is abelian. (iii)
  fails for it: every closed subgroup `≅ ℤ_p` is normal, and none is the unique maximal one.
- For `p = 2` the group `⟨a, b | b a b⁻¹ = a⁻¹⟩ ≅ ℤ₂ ⋊ ℤ₂` is a non-abelian Demushkin group of rank
  `2` (Labute 1967, Thm. 1, relation (3) with `N = 1`, `f = ∞`, character image `{±1}`), but `b²`
  is central and the action is not faithful, and its open subgroup `⟨a, b²⟩ ≅ ℤ₂ × ℤ₂` is abelian,
  so (i) fails. Ivanov 2017, Def. 3.1, describes groups of `p`-decomposition type as faithful
  semidirect products for every `p`, which this group contradicts at `p = 2`; Shimizu 2023+,
  Def. 2.2, imposes faithfulness. This roadmap uses only odd `p`.
- `ℤ_3 ⋊ ℤ_3` with `u = 4` has `q = 3`; its open subgroup `⟨x³⟩ ⋊ ⟨y⟩` has `u = 4` again and
  `q = 3`, while `⟨x⟩ ⋊ ⟨y³⟩` has `u = 64` and `q = 9`.

### 0.3 Sylow subgroups away from the residue characteristic

Let `κ` be an `ℓ`-adic field and `p ≠ ℓ` an odd prime.

- (a) The `p`-Sylow subgroups of `G_κ` are of `p`-decomposition type [Shimizu 2023+, Lemma 2.3;
  NSW, Prop. 7.5.2]. Proof: wild inertia is pro-`ℓ` (Tau Ceti `TauCeti.isProP_wildInertiaSubgroup`),
  so a `p`-Sylow subgroup embeds in the tame quotient `Ẑ^{(ℓ)}(1) ⋊ Ẑ` (`TauCeti.tameQuotientEquiv`),
  where it is `ℤ_p(1) ⋊ ℤ_p`. With `q_κ` the residue cardinality, the generator of the second factor
  acts by the projection `⟨q_κ⟩` of `q_κ` to `1 + pℤ_p` in `ℤ_p^× = μ_{p−1} × (1 + pℤ_p)`, which is
  not `1` because `q_κ` is not a root of unity. It generates the same closed subgroup as `q_κ^m`,
  `m = [κ(μ_p) : κ]` the order of `q_κ` mod `p`, so §0.2 applies with `q = p^{v_p(q_κ^m − 1)}`.
- (b) Let `κ'/κ` be Galois with `κ(μ_p)(p) ⊆ κ'`. Then restriction `G_κ → Gal(κ'/κ)` is injective on
  `p`-Sylow subgroups, whose images are the `p`-Sylow subgroups of `Gal(κ'/κ)`; in particular these
  are of `p`-decomposition type. Proof: with `λ = κ(μ_p)`, a `p`-Sylow subgroup `P` of `G_κ` lies in
  `G_λ` and maps onto `Gal(λ(p)/λ)`, which is of
  `p`-decomposition type by [NSW, Prop. 7.5.9]; this map factors through `Gal(κ'/κ)`, so §0.2(v)
  makes `P → Gal(κ'/κ)` injective. (`G_λ` is normal of index prime to `p` in `G_κ`, so it contains
  every `p`-Sylow subgroup.)

*Lean:* `isOfDecompositionType_of_isProPSylow` ((a)).

*Needs:* §0.2; LocalFieldsRamification (the tame frame); ProfiniteProPGroups Layer 2; Tau Ceti
`TauCeti.isProP_wildInertiaSubgroup`, `TauCeti.tameQuotientEquiv`, `TauCeti.exists_isProPSylow`.

**Checks.**

- `κ = ℚ_2`, `p = 3`: the generator acts on `ℤ_3(1)` by `⟨2⟩ = −2`, and `m = 2`,
  `q = 3^{v_3(2² − 1)} = 3`.
- For `p = ℓ` (a) fails: the `p`-Sylow subgroups of `G_{ℚ_p(μ_p)}` have `dim H¹(−, 𝔽_p) ≥ p + 1 ≥ 4`
  (DecompositionGroupsOfNumberFields §3.1, Check), so they are not of rank `2`.

### 0.4 No subgroups of `p`-decomposition type over `p`-adic fields

[Ivanov 2017, Lemma 3.3, whose proof Ivanov gives as that of Ivanov 2014, Lemma 3.2.] Let `κ` be a
`p`-adic field, `p` odd, and `κ'/κ` Galois such that `κ'` contains `λ(p)` for every finite
subextension `λ` of `κ'/κ`. Then `Gal(κ'/κ)` has no closed subgroup of `p`-decomposition type. In
particular `G_κ` has none.

Proof. Let `H` be one, with fixed field `F`. Every finite `p`-extension of `F` comes from one of a
finite `λ ⊆ F`, so `κ' ⊇ F(p)`, and since `H` is pro-`p`, `κ' = F(p)` and `H = G_F(p)`. Inflation
`H²(G_F(p), 𝔽_p) → H²(G_F, 𝔽_p)` is injective (LocalGaloisGroups Layer 2, and its colimit over
finite `λ ⊆ F` by DecompositionGroupsOfNumberFields §2.1), so `H²(G_F, 𝔽_p) ≠ 0` by §0.2(iv). By
DecompositionGroupsOfNumberFields §2.3, `p^∞ ∤ (G_κ : G_F)`, and since
`H¹(G_F, 𝔽_p) = H¹(H, 𝔽_p)` is finite, `F` is finite over `κ`. Then
`2 = dim H¹(G_F, 𝔽_p) = 1 + δ + [F : ℚ_p]` (DecompositionGroupsOfNumberFields §2.2) forces
`F = ℚ_p` and `μ_p ⊄ F`, and then `G_F(p)` is free pro-`p` (LocalGaloisGroups Layer 4), against
`H²(H, 𝔽_p) ≠ 0`.

*Lean:* `not_isOfDecompositionType` (the case `κ' = κ̄`).

*Needs:* §0.2; DecompositionGroupsOfNumberFields §§2.1–2.3; LocalGaloisGroups Layers 1, 2 and 4.

**Check.** `G_{ℚ_p}(p)`, `p` odd, has rank `2` but is free, so it is not of `p`-decomposition type;
the last step of the proof is this case.

### 0.5 Recognizing `κ(μ_l)(l)` in a quotient of a local Galois group

[Shimizu 2022, Lemma 2.4, for odd `l`.] Let `κ` be a `p`-adic field, `l ≠ p` an odd prime and
`κ'/κ` Galois. Then `κ(μ_l)(l) ⊆ κ'` if and only if some open `U ≤ Gal(κ'/κ)` has a maximal pro-`l`
quotient `U^{(l)}` of `l`-decomposition type. In that case the maximal pro-`l` quotient of the
unramified quotient, `Gal(κ'/κ) ↠ (Gal(κ'/κ)/I)^{(l)} ≅ ℤ_l`, is determined by the group
`Gal(κ'/κ)`, and the Frobenius element in it is determined by `p` and the residue degree `f` of `κ`:
`Gal(κ'/κ(μ_l))^{(l)}` is of `l`-decomposition type, its subgroup `I` is recognized by §0.2(iii),
the Frobenius of `κ(μ_l)` acts on `I` by `p^{nf}` with `n = [κ(μ_l) : κ]` [NSW, Prop. 7.5.2], and it
maps to the `n`-th power of the Frobenius of `κ` in the torsion-free `(Gal(κ'/κ)/I)^{(l)}`.

Under fullness, DecompositionGroupsOfNumberFields §4.2 gives more (the whole set of Frobenius lifts),
and Layers 2–5 use that instead.

*Needs:* §§0.2–0.3; LocalFieldsRamification (the tame frame).

**Check.** `κ = ℚ_p`, `κ'` the maximal unramified extension: no open subgroup of `Ẑ` has a maximal
pro-`l` quotient of `l`-decomposition type, and indeed `ℚ_p(μ_l)(l)` is ramified.

## Layer 1: decomposition groups away from `p`

`p` is an odd prime.

### 1.1 Distinct primes and normalizers

Let `S` satisfy `(⋄_p)`.

- [Ivanov 2017, Lemma 3.2] For distinct primes `𝔓₁ ≠ 𝔓₂` of `S(K_S)`,
  `(D_{𝔓₁,p} : D_{𝔓₁,p} ∩ D_{𝔓₂,p}) = ∞` and `(D_{𝔓₁} : D_{𝔓₁} ∩ D_{𝔓₂}) = ∞`, for any choice of
  `p`-Sylow subgroups. Proof: pass to a finite `L ⊆ K_S` over which `𝔓₁` and `𝔓₂` lie over distinct
  primes `w₁ ≠ w₂`, and let `R = {w₂}`. The prime `w₂` splits completely in `L_{S_L}^R`, so
  `D_{𝔓₂}(K_S/L)` lies in `Gal(K_S/L_{S_L}^R)`, while by StableSetsOfPrimes §3.7 (A) the completion of
  `L_{S_L}^R` at `w₁` contains `L_{w₁}(p)`, so `D_{𝔓₁,p}` has infinite image in `G_{L,S}^R`.
  Ivanov assumes `S` stable and sharply `p`-stable; the first follows from the second (Conventions).
- [Ivanov 2017, Lemma 3.4] (i) If `H₀ ≤ D_𝔓`, `𝔓 ∈ S(K_S)`, is of `p`-decomposition type, then the
  normalizer of `H₀` in `G_{K,S}` lies in `D_𝔓`. (ii) If `H ≤ G_{K,S}` is of `p`-decomposition type
  and has an open subgroup `H₀ ⊆ D_{𝔓,p}` for some `𝔓 ∈ S(K_S)`, then `H ≤ D_𝔓`. Proof of (i): by
  StableSetsOfPrimes §3.7 (A) over every finite `L`, `(K_S)_𝔓/K_v` satisfies the hypothesis of
  §0.4, so `𝔓` is not over `p`; then `D_{𝔓,p} ⊇ H₀` is a quotient of a `p`-Sylow subgroup of `G_{K_v}` (§0.1), of
  `p`-decomposition type by §0.3(a), so `D_{𝔓,p}` is of `p`-decomposition type by §0.2(v) and
  `H₀ ⊆ D_{𝔓,p}` is open by §0.2(ii). For `g` normalizing `H₀`, `D_𝔓 ∩ D_{g𝔓} ⊇ H₀`, so `g𝔓 = 𝔓` by
  the first item. (ii) replaces `H₀` by the intersection of its `H`-conjugates, which is open and
  normal in `H` and of `p`-decomposition type by §0.2(i), and applies (i).

*Needs:* §§0.1–0.4; StableSetsOfPrimes §§1.3–1.4, 3.1, 3.7.

**Check.** `S` all primes of `ℚ`: `K_S = ℚ̄`, and the first item agrees with
DecompositionGroupsOfNumberFields §1.2, by which `D_{𝔓₁} ∩ D_{𝔓₂} = 1`.

### 1.2 Localization of `H²` in the limit

[Ivanov 2017, proof of Thm. 3.5; Ivanov 2013, Lemma 2.13, as cited in Shimizu 2023+, proof of
Prop. 2.10.] Let `S` satisfy `(⋄_p)`, `H ≤ G_{K,S}` closed and `M = K_S^H`. For open `U ≤ G_{K,S}`
write `L_U = K_S^U`.

- (i) **Finite support.** For every class `α ∈ H²(U, ℤ/p)`, its restriction to `D_𝔓(K_S/L_U)` is
  zero for all but finitely many primes `w ∈ S(L_U)`, `𝔓` over `w`. Proof: `α` is inflated from a
  finite Galois `L'/L_U` inside `K_S`; at `w` unramified in `L'` the local class is inflated from
  the procyclic unramified quotient `D_𝔓(K_S/L_U)/I_𝔓`, which contains the unramified `ℤ_p`-extension
  of `L_{U,w}` by StableSetsOfPrimes §3.7 (A), and `H²` of a procyclic group of order divisible by
  `p^∞` with coefficients `ℤ/p` vanishes. The archimedean places contribute nothing since `p` is odd.
- (ii) **Injectivity in the limit.** The map
  `colim_{U ⊇ H open} ⊕_{w ∈ S(L_U)} H²(D_𝔓(K_S/L_U), ℤ/p) → ∏_{𝔮 ∈ S(M)} H²(D_𝔔(K_S/M), ℤ/p)`,
  one `𝔓` over each `w` and one `𝔔` over each `𝔮`, is injective. Proof: a class `β` at a prime `w`
  of `L_U` that dies at every prime of `M` above `w` dies, by DecompositionGroupsOfNumberFields
  §2.1, at each such prime over some `L_V` with `V ⊇ H`, `V` depending on the prime; it then dies on
  an open neighbourhood in the space of primes of `M` above `w`, and by compactness one `V` serves
  all of them. `M` need not be Galois over `L_U`: this space is the quotient by the closed subgroup
  `H` of the profinite space of primes of `K_S` above `w` (ArithmeticGaloisDuality §R02.7.1 for the
  Galois extension `K_S/L_U`), hence compact, and its open sets are the images of open sets.
- (iii) Hence, if `colim_{U ⊇ H} Ш²(K_S/L_U; ℤ/p) = 0`, restriction gives an injection
  `H²(H, ℤ/p) ↪ ∏_{𝔮 ∈ S(M)} H²(D_𝔔(K_S/M), ℤ/p)`, with `Ш²` as in StableSetsOfPrimes.

*Needs:* §0.1; DecompositionGroupsOfNumberFields §2.1; StableSetsOfPrimes §3.7; ArithmeticGaloisDuality
§R02.7.1; ProfiniteCohomology Layer 5.

**Check.** `S` all primes of `K` and `H = D_𝔓`: the local term of (iii) at `𝔓|M` is `H²(H, ℤ/p)`
itself, and every other one vanishes since `D_𝔔 ∩ D_𝔓 = 1` for `𝔔 ≠ 𝔓`
(DecompositionGroupsOfNumberFields §1.2); so the map of (iii) is injective, as (iii) asserts.

### 1.3 Subgroups of `p`-decomposition type lie in decomposition groups

[Ivanov 2017, Thm. 3.5.] Let `S` satisfy `(⋄_p)` and let `H ≤ G_{K,S}` be closed, of
`p`-decomposition type, and satisfy (TC) in `G_{K,S}`. Then `H ≤ D_𝔓` for a unique prime `𝔓` of
`K_S`; this `𝔓` lies in `(S ∖ S_p)(K_S)`.

Proof.

1. Uniqueness: if `H ≤ D_𝔓 ∩ D_𝔔`, then `H` is open in `p`-Sylow subgroups of both (§0.2(ii), as in
   §1.1), against §1.1 unless `𝔓 = 𝔔`. A prime of `K_S` outside `S(K_S)` is unramified over `K`,
   so its decomposition group is procyclic, and an archimedean one has order at most `2`; neither
   contains a group of `p`-decomposition type.
2. `colim Ш² = 0`. For `U ⊇ H` open, let `𝓛` be the fixed field of `⟨⟨H⟩⟩_U`; it is Galois over
   `L_U`, `p^∞ | [𝓛 : L_U]` by (TC), and `S_{L_U}` is sharply `p`-stable for `𝓛/L_U` and `K_S/L_U` by
   `(⋄_p)`. By StableSetsOfPrimes §4.3(ii), each `α ∈ Ш²(K_S/L_U; ℤ/p)` dies over some finite
   `L ⊆ 𝓛`, that is on an open `V ⊆ U` containing `⟨⟨H⟩⟩_U ⊇ H`.
3. By §1.2(iii) and `H²(H, ℤ/p) ≅ ℤ/p` (§0.2(iv)), some `𝔔 ∈ S(K_S)` has
   `H²(D_𝔔 ∩ H, ℤ/p) ≠ 0`, so `D_𝔔 ∩ H` is open in `H` (§0.2(ii)), and lies in a `p`-Sylow subgroup
   of `D_𝔔`. By §1.1(ii), `H ≤ D_𝔔`; `𝔔` is not over `p` by §0.4, as in §1.1.

Ivanov states the theorem for `S ⊇ S_∞` sharply `p`-stable for `K_S/K` and reduces to `(⋄_p)` over a
finite `L₀` by replacing `H` by `H ∩ Gal(K_S/L₀)`; that reduction needs (TC) for `H ∩ Gal(K_S/L₀)` in
`Gal(K_S/L₀)`, which the printed proof does not derive from (TC) for `H`. The statement here assumes
`(⋄_p)` over `K`, which is what §1.4 and §1.5 use.

*Needs:* §§0.2, 0.4, 1.1, 1.2; StableSetsOfPrimes §4.3; ProfiniteProPGroups Layer 2; Tau Ceti
`Subgroup.profiniteIndex`.

**Check.** `S` all primes of `K`: a `p`-Sylow subgroup of `D_𝔓`, `𝔓` over `ℓ ≠ p`, satisfies (TC)
(§1.4(a)), and the theorem returns `𝔓`; uniqueness is then DecompositionGroupsOfNumberFields §1.2.

### 1.4 The decomposition groups away from `p` are group-theoretic

[Ivanov 2017, Cor. 3.6; the reconstruction follows its proof and Shimizu 2023+, proof of Thm. 2.11.]
Let `S` satisfy `(⋄_p)` and `μ_p ⊆ (K_S)_𝔓` for every `𝔓 ∈ S(K_S)`. For an open `U ≤ G_{K,S}` with
`L = K_S^U`, let `Syl_p(U)` be the set of `p`-Sylow subgroups of the groups `D_𝔓(K_S/L)`,
`𝔓 ∈ (S ∖ S_p)(K_S)`.

- (a) `Syl_p(U)` is the set of closed subgroups of `U` of `p`-decomposition type that satisfy (TC)
  in `U` and are maximal among such. Proof: a `p`-Sylow subgroup `P` of `D_𝔓(K_S/L)` is of
  `p`-decomposition type by §0.3(b), whose hypothesis holds by `μ_p ⊆ (K_S)_𝔓` and
  StableSetsOfPrimes §3.7 (A). It
  satisfies (TC): for open `V` with `P ≤ V ≤ U`, let `L_V = K_S^V`, `w = 𝔓|L_V` and `R = {w}`. The
  prime `w` splits completely in `L_{V,S}^R`, so every `V`-conjugate of `P` lies in
  `Gal(K_S/L_{V,S}^R(p))`, a normal subgroup of `V` of index `[L_{V,S}^R(p) : L_V]`, which is
  divisible by `p^∞` by StableSetsOfPrimes §3.6; that section applies because `S` has a positive
  lower density bound over `L_V(μ_p)` (StableSetsOfPrimes §1.4). It is maximal: a subgroup `H' ⊇ P` of
  `p`-decomposition type contains `P` as an open subgroup (§0.2(ii)), so `H' ≤ D_𝔓` by §1.1(ii) and
  `H' = P`. Conversely a maximal `H` lies in some `D_𝔓(K_S/L)` by §1.3 over `L`, hence in one of
  its `p`-Sylow subgroups, which is in the set, so equals `H`.
- (b) For `H ∈ Syl_p(U)` let `ψ_U(H)` be the prime of `L` below the unique `𝔓` of §1.3 with
  `H ≤ D_𝔓`. Then `ψ_U : Syl_p(U) → (S ∖ S_p)(L)` is surjective, and `ψ_U(H) = ψ_U(H')` if and only
  if `H` and `H'` are conjugate in `U`: by the conjugacy of `p`-Sylow subgroups of `D_𝔓(K_S/L)`
  (ProfiniteProPGroups Layer 2) and the transitivity of `U` on the primes of `K_S` over a prime of
  `L` (§0.1). This replaces the same-fibre criterion of [Ivanov 2014, Lemma 3.9] used in Ivanov's
  proof.
- (c) For open `V ≤ U`, sending the `V`-class of `H` to the `U`-class of any `H' ∈ Syl_p(U)`
  containing `H` induces restriction of primes `(S ∖ S_p)(K_S^V) → (S ∖ S_p)(K_S^U)`, and for `U`
  normal the conjugation action of `G_{K,S}` on `Syl_p(U)` induces its action on primes. Hence the
  `G_{K,S}`-set `(S ∖ S_p)(K_S) = lim_U (S ∖ S_p)(K_S^U)` (over open normal `U`; ArithmeticGaloisDuality
  §R02.7.1) and its stabilizers, the decomposition groups, are determined by `(G_{K,S}, p)`.
- (d) **Transport form.** Let `S_i` satisfy these hypotheses over `K_i` for `i = 1, 2`, and
  `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}`. There is a unique bijection
  `σ_* : (S₁ ∖ S_{1,p})(K_{1,S₁}) → (S₂ ∖ S_{2,p})(K_{2,S₂})` with `σ(D_𝔓) = D_{σ_*𝔓}`, and
  `σ_*(g𝔓) = σ(g) σ_*𝔓`. Uniqueness is §1.1.

Ivanov's version assumes sharp `p`-stability for `K_S/K` and works with `U ⊆ U₀` for an open `U₀`
over which `(⋄_p)` holds; the statements above then hold for `G_{K,S}` replaced by `U₀` and the
action of `G_{K,S}` by conjugation, and in (d) one takes `U₀` on both sides with `σ(U₀₁) = U₀₂`.

*Needs:* §§0.3, 1.1, 1.3; StableSetsOfPrimes §§1.4, 3.6, 3.7; ProfiniteProPGroups Layer 2;
ArithmeticGaloisDuality §R02.7.1.

**Check.** `S = cs(ℚ(i)/ℚ)`, `p = 3`: at a prime over `5 ∈ S` a `3`-Sylow subgroup of `D_𝔓` is
`ℤ_3(1) ⋊ ℤ_3` with the generator acting by `⟨5⟩ = −5`, at a prime over `13 ∈ S` by `13`; both
have `q = 3`, and the hypothesis `μ_3 ⊆ (K_S)_𝔓` holds by fullness although `μ_3 ⊄ ℚ_5`.

### 1.5 All decomposition groups at `S` when `S` almost contains `cs(M/K)`

Let `M/K` be finite Galois with `cs(M/K) ⊂~ S`.

- `S` satisfies `(⋄_p)` for every odd prime `p`: for finite `L ⊆ N ⊆ K_S`, `S` is persistent for
  `N/K` and for `N(μ_p)/K` with persisting fields `M ∩ N` and `M ∩ N(μ_p)` (StableSetsOfPrimes
  §§1.3(iii) and 1.5), so `S_L` is persistent for `N/L` and `N(μ_p)/L` (StableSetsOfPrimes
  §1.3(iv)), hence sharply `p`-stable for `N/L`.
- Every `D_𝔓`, `𝔓 ∈ S(K_S)`, is full (§0.1), so `μ_p ⊆ (K_S)_𝔓` for all `p`.
- **Recovery.** For `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}` with `cs(M_i/K_i) ⊂~ S_i`, the bijections of §1.4(d)
  for `p = 3` and `p = 5` agree where both are defined (§1.1) and together form a bijection
  `σ_* : S₁(K_{1,S₁}) → S₂(K_{2,S₂})` with `σ(D_𝔓) = D_{σ_*𝔓}`, equivariant for `σ`. Every
  decomposition group involved is full.

*Lean:* `existsUnique_equiv_map_stabilizer` (the recovery), with `PrimesOver K S` for `S(K_S)`.

*Needs:* §§0.1, 1.1, 1.4; StableSetsOfPrimes §§1.3, 1.5.

**Check.** `S` all primes of `K`, `M = K`: `σ_*` is the bijection of DecompositionGroupsOfNumberFields
§4.1 for `Ω = K̄`.

## Layer 2: the local correspondence

### 2.1 Local correspondences

[Shimizu 2022, Def. 2.5; Ivanov 2017, Def. 3.8.] Let `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}` and `T_i ⊆ S_i`.
The **local correspondence** between `T₁` and `T₂` holds for `σ` if distinct primes of
`T_i(K_{i,S_i})` have distinct decomposition groups and there is a bijection
`σ_* : T₁(K_{1,S₁}) → T₂(K_{2,S₂})` with `σ(D_𝔓) = D_{σ_*𝔓}`. Then `σ_*` is `σ`-equivariant, and for
open `U₁` with `U₂ = σ(U₁)` it descends to a bijection `σ_{*,L₁} : T₁(L₁) → T₂(L₂)`, since two primes
of `K_{1,S₁}` lie over the same prime of `L₁` exactly when their decomposition groups are conjugate
by `U₁`; and `σ(D_𝔓(K_{1,S₁}/L₁)) = D_{σ_*𝔓}(K_{2,S₂}/L₂)`, because `D_𝔓(K_S/L) = D_𝔓 ∩ U`. If
moreover distinct primes of `T_i(K_{i,S_i})` have distinct decomposition groups in `U_i`, then
`σ|_{U₁}` satisfies the local correspondence between `T₁(L₁)` and `T₂(L₂)`. This holds for every
open `U_i` when `S_i` satisfies `(⋄_p)` for some odd `p`: `D_𝔓 ∩ U_i` is open in `D_𝔓`, so by §1.1
it is not contained in `D_𝔔` for `𝔔 ≠ 𝔓` in `S_i(K_{i,S_i})`. [Shimizu 2022, Rem. 2.7] states the restriction under the hypotheses of its
Thm. 2.6, using Ivanov 2014, Prop. 2.4. It is **good** if `σ_{*,K₁}` preserves
residue characteristics and residue degrees, and **good at every level** if every `σ_{*,L₁}` is
good.

*Needs:* §§0.1, 1.1.

**Check.** For `K₁ = K₂ = K`, `S₁ = S₂` and `σ` conjugation by `g ∈ G_{K,S}`, `σ_*𝔓 = g𝔓` and
`σ_{*,K}` is the identity.

### 2.2 The good local correspondence

Let the local correspondence between `T₁` and `T₂` hold for `σ`, with all `D_𝔓`, `𝔓 ∈ T_i(K_{i,S_i})`,
full. Then for every open `U₁`, `σ_{*,L₁}` preserves residue characteristic, residue degree,
absolute ramification index and local degree `[L_{1,w} : ℚ_ℓ]`, and `σ` maps the Frobenius lifts at
`𝔓` in `D_𝔓(K_{1,S₁}/L₁)` onto those at `σ_*𝔓` in `D_{σ_*𝔓}(K_{2,S₂}/L₂)`. Proof: `σ` restricts to
`D_𝔓(K_{1,S₁}/L₁) ≅ D_{σ_*𝔓}(K_{2,S₂}/L₂)`, both full local Galois groups `G_{L_{1,w}}`, `G_{L_{2,w'}}`
(§0.1), and DecompositionGroupsOfNumberFields §4.2 applies. In particular, if `cs(M_i/K_i) ⊂~ S_i`,
the local correspondence between `S₁` and `S₂` of §1.5 is good at every level. This replaces
[Shimizu 2022, Thm. 2.6], which obtains fullness from Chenevier–Clozel.

*Needs:* §§0.1, 1.5, 2.1; DecompositionGroupsOfNumberFields §4.2; ArithmeticGaloisRepresentations
§2.1.

**Check.** `K₁ = K₂ = ℚ`, `S` all primes, `σ` an automorphism of `G_ℚ`: `σ_*` preserves the
rational prime below each prime, as it must since every automorphism of `G_ℚ` is inner
(NeukirchUchida §3.4).

### 2.3 Degrees and split primes

[Shimizu 2022, Prop. 2.8, with fullness assumed instead of derived.] Let the local correspondence
between `T₁` and `T₂` hold for `σ`, with full decomposition groups at `T_i(K_{i,S_i})`, and let
`P_{T₁}` and `P_{T₂}` be nonempty. Then `[K₁ : ℚ] = [K₂ : ℚ]`, `P_{T₁} = P_{T₂}`, `σ_{*,K₁}` restricts
to a bijection `P_{T₁}(K₁) → P_{T₂}(K₂)` preserving local degrees, and
`P_{T₁} ∩ cs(K₁/ℚ) = P_{T₂} ∩ cs(K₂/ℚ)`. Proof: for `ℓ ∈ P_{T₁}`, §2.2 gives
`[K₁ : ℚ] = Σ_{w | ℓ} [K_{1,w} : ℚ_ℓ] = Σ_{w' ∈ T₂, w' | ℓ} [K_{2,w'} : ℚ_ℓ] ≤ [K₂ : ℚ]`
(Mathlib `Ideal.sum_ramification_inertia_eq_finrank`), symmetrically with `ℓ' ∈ P_{T₂}`, and equality
forces every prime of `K₂` above `ℓ` into `T₂`. The same holds for `σ|_{U₁}` and `(L₁, L₂)` whenever
`σ|_{U₁}` satisfies the local correspondence between `T₁(L₁)` and `T₂(L₂)` (§2.1), since
`P_{T_i(L_i)} = P_{T_i}`.

*Needs:* §§2.1–2.2; Mathlib `Ideal.sum_ramification_inertia_eq_finrank`.

**Check.** Nonemptiness is needed for the argument: for `S = ∅` both `P_S` are empty, and
`[ℚ : ℚ] ≠ [ℚ(√5) : ℚ]` although `G_{ℚ,∅} ≅ G_{ℚ(√5),∅}` (§5.1, Checks).

### 2.4 The rational primes below `S`

Let `M/K` be finite Galois with `cs(M/K) ⊂~ S`, and `M̃` the Galois closure of `M` over `ℚ`. Then
`cs(M̃/ℚ) ⊂~ P_S`. Proof: for `ℓ ∈ cs(M̃/ℚ)`, every prime of `K` above `ℓ` has degree one and lies in
`cs(M/K)`; so `ℓ ∉ P_S` gives a degree-one prime of `cs(M/K) ∖ S` above `ℓ`, and the prime sum over
these `ℓ` is bounded by that over `cs(M/K) ∖ S`, which has density `0`. Hence `P_S` is infinite,
`δ_inf(P_S ∩ cs(K/ℚ)) ≥ 1/[M̃ : ℚ] > 0` since `cs(M̃/ℚ) ⊆ cs(K/ℚ)`. Since `P_{S_L} = P_S` for every
finite `L ⊆ K_S`, `P_{S_L}` is infinite too. These are conditions (a) and (b) of
[Shimizu 2022, Thm. 5.1]. For two such sets `S₁`, `S₂` of primes of `K₁`, `K₂`, with Galois closures
`M̃₁`, `M̃₂` in one `ℚ̄`, `P_{S₁} ∩ P_{S₂}` almost contains `cs(M̃₁M̃₂/ℚ)`, of density
`1/[M̃₁M̃₂ : ℚ] > 0`, so it is nonempty; with the bound above for both `i`, these are conditions (a)
and (b) of [Shimizu 2022, Cor. 5.2].

*Needs:* StableSetsOfPrimes §0.1; Tau Ceti `NumberField.Chebotarev.hasDirichletDensity_splitCompletely`,
`TauCeti.hasDirichletDensity_higherDegreePrimes`.

**Check.** `K = ℚ`, `M = ℚ(i)`, `S = cs(ℚ(i)/ℚ)`: `P_S = S`, of density `1/2`, and `M̃ = ℚ(i)`.

### 2.5 Densities under a good local correspondence

- [Shimizu 2022, Lemma 4.2] If the good local correspondence between `T₁` and `T₂` holds for `σ`,
  then `T₁` and `T₂` have the same lower and upper density bounds, since `σ_{*,K₁}` preserves norms
  and the prime sums agree term by term. If moreover `K₁/ℚ` and `K₂/ℚ` are Galois, inside `ℚ̄`, then
  `T_i(K₁K₂)` has the bounds of `T_i` multiplied by `[K₁K₂ : K_i]`, by StableSetsOfPrimes §0.3 and
  the vanishing density of primes of degree `≥ 2`.
- [Shimizu 2022, Prop. 4.3] Hence if `K_i/ℚ` is Galois for `i = 1, 2`, the good local
  correspondence between `T₁` and `T₂` holds for `σ`, and `δ_sup(T_i) > 1/2` for one `i`, then
  `K₁ = K₂` inside `ℚ̄`.

*Needs:* §2.1; StableSetsOfPrimes §0.3; Tau Ceti `TauCeti.hasDirichletDensity_higherDegreePrimes`.

**Check.** The second statement needs the good local correspondence: for `K₁ = ℚ(i)`, `K₂ = ℚ(√2)`
and `T₁` all primes of `K₁`, `T₁(K₁K₂)` has density `1`, not `[K₁K₂ : K₁] · δ(T₁) = 2`.

## Layer 3: `ℤ_l`-ranks

### 3.1 `Γ_{L,l}` as a quotient of `G_{L,S}`

Let `l ∈ P_S`. Every `ℤ_l`-extension of `L` is unramified outside `l` [NSW, Prop. 10.3.20(ii)], so
`L^{(∞,l)} ⊆ L_{S_L} = K_S` and `Γ_{L,l}` is the quotient of `Gal(K_S/L)` by the intersection of the
kernels of its continuous homomorphisms to `ℤ_l`, of rank `r_l(L)` (IntegralIwasawaTheory §2.7a).
Hence for `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}`, `l ∈ P_{S₁} ∩ P_{S₂}` and open `U₁`, `σ` induces
`σ_{L₁} : Γ_{L₁,l} ≅ Γ_{L₂,l}`, compatible with the maps `π` for `V₁ ≤ U₁`. For a prime `w ∤ l` of
`L`, the image in `Γ_{L,l}` of any Frobenius lift at `𝔓 | w` is the Frobenius `Frob_w`.

*Needs:* IntegralIwasawaTheory §§2.2, 2.7a; ArithmeticGaloisDuality §R02.3.1.

**Checks.**

- `r_l(ℚ) = 1`, and `Γ_{ℚ,l}` is the Galois group of the cyclotomic `ℤ_l`-extension.
- `r_l(ℚ(√−d)) = 2` for every `l` (IntegralIwasawaTheory §2.7a, Checks).

### 3.2 The Leopoldt defect in finite extensions

For `L'/L` finite, `δ_l(L) ≤ δ_l(L')` [NSW, Cor. 10.3.7 and the proof of Cor. 10.3.11(i)]: the map
`E_L ⊗ ℤ_l → ∏_{w | l} Û_w` factors through that of `L'`, with `E_L ⊗ ℤ_l → E_{L'} ⊗ ℤ_l` injective,
so its kernel embeds in the kernel for `L'`.

*Needs:* IntegralIwasawaTheory §2.2.

**Check.** `L = ℚ`, `L' = ℚ(√2)`: `δ_l(ℚ) = 0 = δ_l(ℚ(√2))`, the latter because the fundamental unit
has infinite order in `∏_{w | l} Û_w`.

### 3.3 Invariants and strict growth of `r_l`

- [Shimizu 2022, Lemma 3.1] For `L'/L` finite Galois, restriction
  `Hom_cts(Γ_{L,l}, ℤ_l) → Hom_cts(Γ_{L',l}, ℤ_l)^{Gal(L'/L)}` is injective with finite cokernel,
  so the invariants have rank `r_l(L)`: the inflation–restriction sequence [NSW, Prop. 1.6.7] with
  `ℤ/lⁿ` coefficients in the limit, `Hom(Gal(L'/L), ℤ_l) = 0` and `H²(Gal(L'/L), ℤ_l)` finite.
- [Shimizu 2022, Lemma 3.2] If `L' ≠ L` and `L'` has a complex place, then `r_l(L) < r_l(L')`:
  `r₂(L) < r₂(L')` and §3.2.

*Needs:* §§3.1–3.2; ProfiniteCohomology Layer 5.

**Check.** The complex place is needed: `r_l(ℚ) = r_l(ℚ(√2)) = 1` by §3.2's Check.

## Layer 4: from a good local correspondence to an isomorphism

All fields in this layer lie in `ℚ̄` (Conventions).

### 4.1 Frobenius comparison on `Γ`

[Shimizu 2022, Prop. 3.3.] Let `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}`, `T_i ⊆ S_i`, and assume:
(a) the local correspondence between `T₁` and `T₂` holds for `σ` with full decomposition groups,
so that it is good at every level (§2.2); (b) `L ⊇ K₁K₂` is finite Galois over `ℚ` with
`δ_sup(T_i(L)) > 0` for one `i`. Then for every `l ∈ P_{S₁} ∩ P_{S₂}` there is `τ ∈ Gal(L/ℚ)` with
`σ_{K₁} ∘ π_{L/K₁} = (τ|_{K₂}) ∘ π_{L/τ(K₂)}` on `Γ_{L,l}`, where `τ|_{K₂} : Γ_{τ(K₂),l} → Γ_{K₂,l}`
is induced by `g ↦ τ̃⁻¹ g τ̃` for a lift `τ̃ ∈ G_ℚ` of `τ`; it sends the Frobenius at a prime `𝔮` of
`τ(K₂)` to that at `τ⁻¹𝔮`.

Proof. Otherwise each `φ_τ = σ_{K₁} ∘ π_{L/K₁} − (τ|_{K₂}) ∘ π_{L/τ(K₂)}` has kernel of rank
`< r_l(L)`, so `C = ⋃_τ ker φ_τ` is a closed, Haar-null subset of the abelian `Γ_{L,l}`. By the
Haar-measure Chebotarev theorem for `G_L ↠ Γ_{L,l}`, unramified outside `l`
(ArithmeticGaloisRepresentations §5.9), the primes with Frobenius in `C` have upper density `0`, so
some prime of `T_i(L)` of degree one over `ℚ` and not over `l` has `Frob ∉ C`. Writing `w_i` for the
primes below it in `K_i` (by symmetry `i = 1`), `σ_{*,K₁}(w₁)` lies over the same rational prime,
so equals `(τ'⁻¹w)|_{K₂}` for some `τ' ∈ Gal(L/ℚ)`; by §§2.2 and 3.1
`σ_{K₁}(Frob_{w₁}) = Frob_{σ_*w₁}`, which is the image of `Frob_w` under `(τ'|_{K₂}) ∘ π_{L/τ'(K₂)}`
and so puts `Frob_w` in `ker φ_{τ'}`.

*Needs:* §§2.2, 3.1, 3.3; ArithmeticGaloisRepresentations §5.9; Tau Ceti
`TauCeti.hasDirichletDensity_higherDegreePrimes`.

**Checks.**

- `K₁ = K₂ = ℚ`, `σ` the identity: `τ = 1` works, and `π_{L/ℚ}` is the norm map
  `Γ_{L,l} → Γ_{ℚ,l}`.
- `K₁ = K₂ = L = ℚ(i)`, `S` all primes, `σ` conjugation by a lift `c̃` of complex conjugation `c`:
  `σ_*` sends the prime over `2 + i` to the prime over `2 − i`, and `τ = c` works. `τ = 1` does not,
  since `σ_{K₁}` acts on `Γ_{ℚ(i),l} ≅ ℤ_l²` by `−1` on the anticyclotomic quotient.

### 4.2 Equal `ℤ_l`-towers force equal fields

- [Shimizu 2022, Lemma 3.4] If `L ⊇ K₁K₂` is finite and `θ : Γ_{K₁,l} ≅ Γ_{K₂,l}` satisfies
  `θ ∘ π_{L/K₁} = π_{L/K₂}`, then `K₁^{(∞,l)} K₂ = K₁ K₂^{(∞,l)}`.
- [Shimizu 2022, Prop. 3.5] If `K_i` has a complex place for one `i` and some finite `L ⊇ K₁K₂`,
  Galois over `ℚ`, has `K₁^{(∞,l)} L = L K₂^{(∞,l)}`, then `K₁ = K₂`. Proof, say `K₁` has a complex
  place: the hypothesis says that `N = Ker π_{L/K₁} = Ker π_{L/K₂}`, so both restrictions
  `Hom(Γ_{K_i,l}, ℤ_l) → Hom(Γ_{L,l}, ℤ_l)` are injective with image of finite index in
  `Hom(Γ_{L,l}/N, ℤ_l)`, of rank `r_l(K₁) = r_l(K₂)`. Their images therefore meet in a submodule of
  that rank, which lies in `Hom(Γ_{L,l}, ℤ_l)^{Gal(L/K₁) Gal(L/K₂)} = Hom(Γ_{L,l}, ℤ_l)^{Gal(L/K₁∩K₂)}`,
  of rank `r_l(K₁ ∩ K₂)` by §3.3. Hence `r_l(K₁ ∩ K₂) = r_l(K₁)`, and §3.3 gives `K₁ ∩ K₂ = K₁`, that
  is `K₁ ⊆ K₂`; then `K₂` has a complex place, and likewise `K₂ ⊆ K₁`.

*Needs:* §§3.1, 3.3.

**Check.** The complex place is needed: `K₁ = ℚ`, `K₂ = ℚ(√2)`, `L = ℚ(√2)`; both have the cyclotomic
`ℤ_l`-extension as their maximal multiple one (`r_l = 1`, §3.3), so `ℚ^{(∞,l)} L = L ℚ(√2)^{(∞,l)}`.

### 4.3 Auxiliary 2-power cyclotomic fields

[Shimizu 2022, Prop. 3.6.] For sets `S', T` of rational primes with `δ_sup(S') > 0` and `T` infinite,
there is a finite subextension `L` of `ℚ(μ_l̃ ; l ∈ T)/ℚ`, `l̃ = l` for odd `l` and `4` for `l = 2`,
that is totally imaginary, of `2`-power degree, and has `δ_sup(S' ∩ cs(L/ℚ)) > 0`. Proof: in the
group `G_m` of the compositum of the maximal `2`-power subfields of `ℚ(μ_{l̃_t})`, `t ≤ m`, the
cyclic subgroups containing complex conjugation have union `Y_m` with `#Y_m/#G_m → 0`, so some
`x ∉ Y_m` has `δ_sup(S' ∩ P(x)) > 0` by Chebotarev, and the fixed field of `⟨x⟩` works.

*Needs:* Chebotarev Layers 2 and 10; Tau Ceti
`NumberField.Chebotarev.hasDirichletDensity_frobeniusPrimeSet`.

**Check.** `T ∋ 3`, `S'` the primes `≡ 1 mod 4`: `L = ℚ(√−3)` is totally imaginary of degree `2` and
`S' ∩ cs(L/ℚ)` is the primes `≡ 1 mod 12`, of density `1/4`.

## Layer 5: the theorem

### 5.1 Theorem A

For `i = 1, 2` let `K_i` be a number field, `S_i` a set of primes of `K_i`, and `M_i/K_i` finite
Galois with `cs(M_i/K_i) ⊂~ S_i`. If `G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}`, then `K₁ ≅ K₂`.

Proof, following [Shimizu 2022, proof of Thm. 5.1]. Let `σ` be the isomorphism.

1. By §§1.5 and 2.2, the local correspondence between `S₁` and `S₂` holds for `σ`, with full
   decomposition groups, good at every level. By §2.4, `P_{S_i}` is infinite and
   `δ_sup(P_{S₁} ∩ cs(K₁/ℚ)) > 0`; by §2.3, `P_{S₁} = P_{S₂}`.
2. Choose disjoint infinite `S₀, S₀' ⊆ P_{S₁}` avoiding `2` and the primes ramified in the Galois
   closure `K̃₁` of `K₁`; then `K̃₁`, `ℚ(μ_l ; l ∈ S₀)` and `ℚ(μ_l ; l ∈ S₀')` are linearly disjoint,
   having pairwise disjoint ramification. By §4.3, twice, there are totally imaginary `L₀`, `L₀'` in
   these cyclotomic fields with `δ_sup(P_{S₁} ∩ cs(K₁/ℚ) ∩ cs(L₀/ℚ) ∩ cs(L₀'/ℚ)) > 0`. Put
   `L₁ = K₁L₀`, `L₁' = K₁L₀'`, `M₁ = L₁L₁'`, all inside `K_{1,S₁}` because `S₀, S₀' ⊆ P_{S₁}`, and let
   `L₂`, `L₂'`, `M₂` correspond under `σ`. Then `L₁ ∩ L₁' = K₁`, that is, the open subgroups fixing
   `L₁` and `L₁'` generate `G_{K₁,S₁}` topologically, hence `L₂ ∩ L₂' = K₂`; and `L₁`, `L₁'` are
   totally imaginary.
3. By §2.1, with `(⋄_3)` from §1.5, `σ|_{Gal(K_{1,S₁}/M₁)}` satisfies the local
   correspondence between `S₁(M₁)` and `S₂(M₂)`, with full decomposition groups. By §2.3 for it,
   `P_{S₁} ∩ cs(M₁/ℚ) = P_{S₂} ∩ cs(M₂/ℚ)`. With
   `M = M̃₁M̃₂`, Galois over `ℚ`, `P_{S₁} ∩ cs(M/ℚ) = P_{S₁} ∩ cs(M₁/ℚ)`, which has positive upper
   density, so `δ_sup(P_{S₁}(M)) > 0` by StableSetsOfPrimes §0.3.
4. §4.1 for `σ|_{Gal(K_{1,S₁}/M₁)}` with `T_i = P_{S_i}(M_i)` and `L = M` gives `τ ∈ Gal(M/ℚ)`, and
   composing with the maps `π` (§3.1) gives
   `(τ|_{L₂})⁻¹ ∘ σ_{L₁} ∘ π_{M/L₁} = π_{M/τ(L₂)}`. By §4.2, `L₁^{(∞,l)} τ(L₂) = L₁ τ(L₂)^{(∞,l)}`,
   then `L₁^{(∞,l)} M = M τ(L₂)^{(∞,l)}`, and `L₁ = τ(L₂)` since `L₁` has a complex place.
   Likewise `L₁' = τ(L₂')`, so `K₁ = L₁ ∩ L₁' = τ(L₂ ∩ L₂') = τ(K₂)`.

*Lean:* `nonempty_ringEquiv_of_continuousMulEquiv`.

*Needs:* §§1.5, 2.1–2.4, 3.1, 4.1–4.3; StableSetsOfPrimes §0.3.

**Checks.**

- The hypothesis is needed: for `S = ∅`, `G_{ℚ,∅} = 1 = G_{ℚ(√5),∅}`. An extension of `ℚ(√5)`
  unramified at every finite prime has root discriminant `√5 < 2.24`, while Minkowski's bound gives
  root discriminant at least `(π/4) n² / (n!)^{2/n} ≥ 2.56` in every degree `n ≥ 4`; and
  `ℚ(√5) ≇ ℚ`. Here `cs(M/K) ⊂~ ∅` fails for every `M`.
- `S` all primes, `M = K`: `G_{K,S} = G_K`, and Theorem A is the first corollary of NeukirchUchida
  §3.4 (§5.2).
- `K₁ = ℚ` with `S₁ = cs(ℚ(i)/ℚ)`, and `K₂ = ℚ(i)` with `S₂` the primes above `S₁`, which almost
  contains `cs(K₂/K₂)`: `P_{S₁} = P_{S₂}` is the set of primes `≡ 1 mod 4`, yet `G_{K₁,S₁}` and
  `G_{K₂,S₂}` are not isomorphic, as §2.3 would force `[ℚ : ℚ] = [ℚ(i) : ℚ]`.

### 5.2 Agreement with the Neukirch–Uchida theorem

For `S_i` all primes of `K_i` and `M_i = K_i`, `K_{i,S_i} = K̄_i` and Theorem A is the statement
"number fields with `G_{K₁} ≃ₜ* G_{K₂}` are isomorphic" of NeukirchUchida §3.4. The proof here does not
pass through NeukirchUchida: the recognition is by Sylow subgroups (§1.4) rather than
DecompositionGroupsOfNumberFields §3.2, and the descent is Shimizu's (Layer 4) rather than Uchida's.

*Needs:* §5.1.

**Check.** Both proofs give the same `σ_*` on primes: §1.5, Check.

## Scope and ownership

This roadmap owns:

- groups of `p`-decomposition type for odd `p`, their structure and subgroups, and their occurrence
  in local Galois groups and their quotients (Layer 0);
- the recognition of the decomposition groups of `G_{K,S}` at `S ∖ S_p` from `(G_{K,S}, p)` for
  sets satisfying `(⋄_p)`, the localization of `H²` in the limit, and the recovery of all
  decomposition groups at `S` when `cs(M/K) ⊂~ S` (Layer 1);
- local correspondences for isomorphisms of `G_{K,S}`, their good forms, and the comparisons of
  degrees, split primes and densities they give (Layer 2);
- `Γ_{L,l}` as a quotient of `G_{K,S}`, the monotonicity of the Leopoldt defect, and Shimizu's
  rank lemmas (Layer 3);
- Shimizu's descent from a good local correspondence to a field isomorphism (Layer 4) and
  Theorem A (Layer 5).

It does not own:

- **Stable sets**, the realization of local extensions, full local Galois groups for sets almost
  containing `cs(M/K)`, `p`-towers with splitting conditions and the limit vanishing of `Ш²`:
  StableSetsOfPrimes §§1.1–1.5, 3.1, 3.6–3.8, 4.3.
- **Decomposition groups in infinite Galois extensions** and the invariants of an isomorphism of full
  local Galois groups: DecompositionGroupsOfNumberFields §§0.3–0.4, 2.1–2.3, 4.2.
- **Neukirch's recognition by local Galois groups** and **Uchida's theorem**:
  DecompositionGroupsOfNumberFields Layer 3 and NeukirchUchida. They are not used here.
- **`G_{K,S}`**, spaces of primes: ArithmeticGaloisDuality §§R02.3.1, R02.7.1.
- **The Haar-measure Chebotarev theorem**: ArithmeticGaloisRepresentations §5.9.
- **The maximal multiple `ℤ_l`-extension and the Leopoldt defect**: IntegralIwasawaTheory §§2.2, 2.7a.
- **Demushkin groups, Sylow theory and their classification**: ProfiniteProPGroups and Tau Ceti's
  `TauCeti.IsDemushkin`, `TauCeti.IsProPSylow`.
- **Results resting on Chenevier–Clozel**: [Shimizu 2022, Thm. 5.1 and Cor. 5.2] in their stated
  generality, of which Theorem A is the case `cs(M_i/K_i) ⊂~ S_i` (Summary, §2.4); [Shimizu 2022,
  Thms. 5.5, 5.7, 5.8]; and the results of [Ivanov 2014] that use [Chenevier–Clozel 2009, Thm. 5.1,
  Rem. 5.3]. Their proofs take the fullness of decomposition groups from [Chenevier–Clozel 2009,
  Rem. 5.3], through [Shimizu 2022, Prop. 2.2]. No Tau Ceti roadmap supplies that theorem and it
  cannot be cited as an unproved input, so these results are outside this roadmap.
- **Shimizu's recovery of the cyclotomic character** [Shimizu 2022, §1], the anabelian theorem for
  `Spec 𝓞_{K,S}` with `S` stable of small density [Ivanov 2017, Thm. 4.1] together with Prop. 3.9 and
  Lemma 3.10 there, the functorial form of Theorem A [Shimizu 2023], the pro-`𝒞` theorems
  [Shimizu 2023+], and the étale and hyperbolic-curve variants [Ivanov 2016, §6;
  Shimizu–Yamaguchi 2025+]: not targets here.

## Exact supplier contracts

### From StableSetsOfPrimes

- §0.1: almost inclusion `⊂~`; §0.3: `δ_sup(T(L)) = [L : K] δ_sup(T)` for `T ⊆ cs(L/K)` up to density
  zero [Shimizu 2022, Lemma 4.1].
- §§1.1–1.5: stable, persistent and sharply `p`-stable sets; Ivanov 2016 Lemmas 2.6–2.7 (§1.3),
  Prop. 2.8 (§1.4), Cor. 3.4 (§1.5).
- §3.1: `K_S^R` and `L_{S_L}^{R_L} = K_S^R`; §3.6: `p^∞ | [K_S^R(p) : K]`; §3.7: Ivanov 2016
  Thm. 5.1(A); §3.8: full local Galois groups at `S`, unramified completions outside `S`.
- §4.3(ii): `lim Ш²(K_S/L; ℤ/p) = 0` along a normal `𝓛 ⊆ K_S` with `p^∞ | [𝓛 : K]`.

### From DecompositionGroupsOfNumberFields

- §0.3: decomposition groups of an infinite Galois extension as stabilizers, conjugation,
  restriction and transitivity; §0.4: decomposition groups as local Galois groups.
- §1.2: trivial intersection of decomposition groups in `G_K` (Checks only).
- §2.1: continuity of cohomology; §2.2: `dim H¹(G_κ, 𝔽_p)`; §2.3: `H²` and `cd` of closed subgroups
  of `G_κ` by the index.
- §3.1 (Check of §0.3), §4.1 (Check of §1.5), §4.2: invariants of `α : G_κ ≃ₜ* G_{κ'}`, including
  Frobenius lifts.

### From ArithmeticGaloisRepresentations

- §2.1: decomposition and inertia groups of `G_K`, places and maximal ideals of `K̄`.
- §5.9: positive upper density of `{v : ρ(Frob_v) ∈ C}` forces `μ(C) > 0` for `C` closed, `ρ`
  unramified outside a finite set.

### From ArithmeticGaloisDuality

- §R02.3.1: `K_S`, `G_{K,S}` for possibly infinite `S`; §R02.7.1: the profinite spaces of primes of
  `K_S` and its subextensions.

### From IntegralIwasawaTheory

- §2.2: the Leopoldt defect `leopoldtDefect`; §2.7a: the maximal multivariate `ℤ_p`-extension, of
  rank `r₂ + 1 + δ`, containing every `ℤ_p`-extension, unramified outside `p`.

### From ProfiniteProPGroups, LocalGaloisGroups, LocalFieldsRamification and ProfiniteCohomology

- ProfiniteProPGroups Layer 2 (existence and conjugacy of Sylow subgroups), Layer 7 (`IsDemushkin`,
  open subgroups), Layer 9 (`isDemushkin_marked_of_q_ne_two`).
- LocalGaloisGroups Layers 1, 2 and 4: `H²(G_κ, 𝔽_p)`, inflation from `G_κ(p)`, the free/Demushkin
  dichotomy for `G_κ(p)`.
- LocalFieldsRamification: the tame quotient and wild inertia.
- ProfiniteCohomology Layers 5 and 11: inflation–restriction and cohomological dimension.

### From Mathlib and the rest of Tau Ceti

- Mathlib `IntermediateField`, `IsGalois`, `MulAction.stabilizer`, `ContinuousMulEquiv`,
  `HasDirichletDensity`, `Ideal.sum_ramification_inertia_eq_finrank`, `IsAlgClosure.equiv`.
- Tau Ceti `TauCeti.RestrictedRamification.maxUnramifiedOutside`, `galoisGroupS`,
  `AbsoluteValue.Place`, `finitePlaceEquivMaximalIdeal`, `TauCeti.IsDemushkin`,
  `TauCeti.demushkinRank`, `TauCeti.IsProPSylow`, `TauCeti.exists_isProPSylow`,
  `Subgroup.profiniteIndex`, `NumberField.Chebotarev.frobeniusPrimeSet`,
  `NumberField.Set.IsUpperDirichletDensityBound`, `TauCeti.tameQuotientEquiv`,
  `TauCeti.isProP_wildInertiaSubgroup`.

## Provenance

This section is secondary: nothing above follows from it.

No formalization of `G_{K,S}` for infinite `S` beyond Tau Ceti's definition is known. A. Topaz's
`adamtopaz/NeukirchUchida` proves the case `S` = all primes by another route and contains no
restricted-ramification material.

The statements of [Ivanov 2014] mentioned here, Lemma 2.2, Prop. 2.4, Lemma 3.2, Lemma 3.9 and
§3.4, are known to this roadmap only as quoted and used in [Ivanov 2017] (Def. 3.1 and the proofs of
Lemmas 3.3–3.4, Thm. 3.5, Cor. 3.6), [Shimizu 2022] (Rem. 2.7) and [Shimizu 2023+] (Def. 2.2,
proofs of Prop. 2.10, Lemma 2.14). They are not cited as inputs: §0.2 proves the structure lemma from
the presentation, §0.4 gives a proof of Lemma 3.3, §1.4(b) proves the same-fibre criterion by Sylow
conjugacy, and §2.1 obtains distinct decomposition groups at every level from §1.1.

## References

- [Ivanov 2016] A. Ivanov, *Stable sets of primes in number fields*, Algebra Number Theory **10**
  (2016), no. 1, 1–36 — Lemma 2.7, Thm. 5.1(A), Prop. 5.13(ii).
- [Ivanov 2017] A. Ivanov, *On a generalization of the Neukirch–Uchida theorem*, Mosc. Math. J.
  **17** (2017), no. 3, 371–383 — Def. 2.1, Thm. 2.2, Prop. 2.3, §3 (Def. 3.1, Lemmas 3.2–3.4,
  Thm. 3.5, Cor. 3.6, Rem. 3.7, Def. 3.8, Rem. 3.11).
- [Ivanov 2014] A. Ivanov, *On some anabelian properties of arithmetic curves*, Manuscripta Math.
  **144** (2014), 545–564 — Def. 2.1, Lemma 2.2, Prop. 2.4, Lemma 3.2, Lemma 3.9, §3.4. **Not
  read**: known only as quoted in [Ivanov 2017, §3.1, proofs of Lemmas 3.3–3.4, Thm. 3.5 and
  Cor. 3.6], [Shimizu 2022, Rem. 2.7] and [Shimizu 2023+, Def. 2.2, proofs of Prop. 2.10 and
  Lemma 2.14]; unverified.
- [Ivanov 2013] A. Ivanov, *Arithmetic and anabelian theorems for stable sets in number fields*,
  Ph.D. thesis, Universität Heidelberg, 2013 — Lemma 2.13, cited by [Shimizu 2023+]. **Not read.**
- [Shimizu 2022] R. Shimizu, *The Neukirch–Uchida theorem with restricted ramification*, J. reine
  angew. Math. **785** (2022), 187–217 — Notation, Props. 2.1–2.2, Lemmas 2.3–2.4, Def. 2.5,
  Thm. 2.6, Rem. 2.7, Prop. 2.8, §3 (Lemmas 3.1–3.2, Prop. 3.3, Lemma 3.4, Props. 3.5–3.6),
  Lemma 4.1, Lemma 4.2, Prop. 4.3, Thm. 5.1 and its proof, Cor. 5.2.
- [Shimizu 2023+] R. Shimizu, *The pro-`𝒞` anabelian geometry of number fields*, arXiv:2303.02931v1
  — Def. 2.2, Lemma 2.3, proofs of Prop. 2.10, Thm. 2.11 and Lemma 2.14.
- [Shimizu 2023] R. Shimizu, *Isomorphisms of Galois groups of number fields with restricted
  ramification*, Math. Nachr. **296** (2023), 3026–3033. **Not read**; cited for scope only.
- [Shimizu–Yamaguchi 2025+] R. Shimizu, N. Yamaguchi, *Étale fundamental groups of smooth arithmetic
  surfaces and the Grothendieck conjecture*, arXiv:2511.06725; cited for scope only.
- [Chenevier–Clozel 2009] G. Chenevier, L. Clozel, *Corps de nombres peu ramifiés et formes
  automorphes autoduales*, J. Amer. Math. Soc. **22** (2009), 467–519 — Thm. 5.1, Rem. 5.3. **Not
  read**; cited for scope only, as quoted in [Shimizu 2022, Prop. 2.2].
- [NSW] J. Neukirch, A. Schmidt, K. Wingberg, *Cohomology of Number Fields*, 2nd ed., Grundlehren
  323, Springer, 2008 — Prop. 1.6.7; Thm. 3.7.4, Prop. 3.7.6, Def. 3.9.9, Thm. 3.9.11;
  Props. 7.5.2, 7.5.9; Cor. 10.3.7, Cor. 10.3.11, Prop. 10.3.20.
- [Labute 1967] J. Labute, *Classification of Demushkin groups*, Canad. J. Math. **19** (1967),
  106–132 — Thm. 1.
- [Serre 1968] J.-P. Serre, *Abelian `ℓ`-adic representations and elliptic curves*, Benjamin, 1968,
  Ch. I, §2.2, Cor. 2 — the Chebotarev theorem used in [Shimizu 2022, Prop. 3.3], supplied here by
  ArithmeticGaloisRepresentations §5.9.
