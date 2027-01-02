# Roadmap: the Neukirch–Uchida theorem with restricted ramification

**Summary.** For a number field `K` and a set `S` of primes of `K`, let `K_S` be the maximal
extension of `K` unramified outside `S` and the archimedean places, and `G_{K,S} = Gal(K_S/K)`. The
Neukirch–Uchida theorem says that `G_K` determines `K`. This roadmap proves the same for `G_{K,S}`
when `S` is large, in two forms. Theorem A needs `S` large in Ivanov's sense and uses no automorphic
input. Theorem B, Shimizu's, needs density hypotheses on the rational primes below `S` and takes
full local Galois groups at two rational primes from Chenevier–Clozel. The headline theorems are:

- **Theorem A** [after Shimizu 2022, Thm. 5.1, and Ivanov 2017, Cor. 3.6]. For `i = 1, 2` let `K_i`
  be a number field, `S_i` a set of primes of `K_i`, and `M_i/K_i` a finite Galois extension such
  that, up to a set of Dirichlet density zero, every prime of `K_i` that splits completely in `M_i`
  lies in `S_i`. If `G_{K₁,S₁}` and `G_{K₂,S₂}` are isomorphic as topological groups, then `K₁` and
  `K₂` are isomorphic.
- **Theorem B** [Shimizu 2022, Thm. 5.1, Cor. 5.2 and Thm. 5.8]. For `i = 1, 2` let `K_i` be a number
  field and `S_i` a set of primes of `K_i`, and let `P_{S_i}` be the set of rational primes all of
  whose primes in `K_i` lie in `S_i`. Suppose that `P_{S₁} ∩ P_{S₂}` is nonempty and that, for both
  `i`, the primes of `P_{S_i}` that split completely in `K_i` have positive upper Dirichlet
  density. If `G_{K₁,S₁}` and `G_{K₂,S₂}` are isomorphic as topological groups, then `K₁` and `K₂`
  are isomorphic. The same holds under Shimizu's weaker hypotheses (a)–(c) of §9.3, and when
  `δ_sup(S₁) + δ_inf(S₂) > 2 − 1/[K̃₁K̃₂ : ℚ]`, with `K̃_i` the Galois closure of `K_i` (§9.5).
  It holds as well under the hypotheses of [Shimizu 2022, Thms. 5.5 and 5.7, Cor. 5.6] when the
  totally real subfield there is `ℚ` (§9.6).

With `S` all primes and `M = K` this is the weak form of Neukirch–Uchida. Some hypothesis on `S` is
needed: for `S = ∅`, `G_{ℚ,∅}` and `G_{ℚ(√5),∅}` are both trivial. The sets `S` allowed by Theorem A
can have density as small as one likes, and may omit all primes above any finite set of rational
primes.

Theorem A is the special case of [Shimizu 2022, Cor. 5.2], and so of Theorem B, in which `S_i`
almost contains `cs(M_i/K_i)`: by §2.4 such sets satisfy hypotheses (a) and (b) of Cor. 5.2. It
has its own proof (Layers 0–5). Under its hypothesis fullness comes from StableSetsOfPrimes §3.8,
and Ivanov's recognition of decomposition groups (Layer 1) gives the local correspondence. For
Theorem B both come from elsewhere. Fullness at the primes above `P_S` is [Chenevier–Clozel 2009,
Thm. 5.1] over `ℚ`, which SelfDualAutomorphicRepresentationsWithPrescribedRamification §7.5
supplies (Layer 6). The decomposition groups come from the `l`-adic cyclotomic character, which
Iwasawa theory recovers from `G_{K,S}` under Shimizu's condition `(⋆_l)` (Layers 7 and 8, after
[Shimizu 2022, §1] and [Ivanov 2014]).

The proof of Theorem A has two halves. The first recovers the decomposition groups of `G_{K,S}` at the primes of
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
theorem for `ℓ`-adic quotients; on IntegralIwasawaTheory, for the maximal multiple `ℤ_l`-extension,
the Leopoldt defect, the modules `X_S` and weak Leopoldt in the cyclotomic tower; on
ArithmeticGaloisDuality, for Poitou–Tate duality and Neumann's theorem with possibly infinite `S`;
and on SelfDualAutomorphicRepresentationsWithPrescribedRamification, for full local Galois groups
in `G_{ℚ,S}`. It agrees with NeukirchUchida when `S` is all primes.

Layer 0 sets up the primes of `K_S` and their decomposition groups, and the group theory of groups
of `p`-decomposition type and of their occurrence in local Galois groups. Layer 1 proves Ivanov's
recognition of the decomposition groups away from `p`, and its consequence for sets almost
containing `cs(M/K)`. Layer 2 turns it into a local correspondence preserving the local invariants,
and compares degrees and densities. Layer 3 supplies the `ℤ_l`-ranks of number fields, Layer 4
Shimizu's comparison of `ℤ_l`-towers, and Layer 5 assembles Theorem A. Layer 6 gives full local
Galois groups above two rational primes in `S`. Layer 7 recovers the cyclotomic `ℤ_l`-extension and
its character from `G_{K,S}`, and Layer 8 the decomposition groups from that character. Layer 9
assembles Theorem B and its corollaries.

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
- **Subgroups** [Ivanov 2014, Lemma 2.2; used in Ivanov 2017, §3.1 and the proofs of Lemma 3.4,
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
  - (vi) [Ivanov 2014, Lemma 2.2(iv)] For an open `N ≤ G`, the maximal closed normal procyclic
    subgroup of `N` is `N ∩ I`: by (i), `N = (N ∩ I) ⋊ ⟨y^{p^b} x^c⟩` with faithful action, and (iii)
    applies to `N`.

The structure statement and (i)–(vi) are proved here from the presentation, and do not depend on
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
  so (i) fails. Ivanov 2014, Def. 2.1 and the text after it, and Ivanov 2017, Def. 3.1, describe
  groups of `p`-decomposition type as faithful semidirect products for every `p`, which this group
  contradicts at `p = 2`; Shimizu 2023+, Def. 2.2, imposes faithfulness. Layers 0–5 use only odd
  `p`; Layers 8–9 use `p = 2` only for Demushkin invariant `q ≠ 2` (§8.1).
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

*Needs:* §0.2; ProfiniteProPGroups Layer 2; Tau Ceti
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

*Needs:* §§0.2–0.3; Tau Ceti `TauCeti.tameQuotientEquiv`.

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
it is not contained in `D_𝔔` for `𝔔 ≠ 𝔓` in `S_i(K_{i,S_i})`. [Shimizu 2022, Rem. 2.7] states the
restriction under the hypotheses of its Thm. 2.6, using Ivanov 2014, Prop. 2.4; that case is §9.1.
It is **good** if `σ_{*,K₁}` preserves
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
the local correspondence between `S₁` and `S₂` of §1.5 is good at every level. Under Theorem A's
hypothesis this replaces [Shimizu 2022, Thm. 2.6]; §§9.1–9.2 treat the general case.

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

[Shimizu 2022, Prop. 3.3, under a stronger hypothesis.] Let `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}`,
`T_i ⊆ S_i`, and assume: (a) the local correspondence between `T₁` and `T₂` holds for `σ` with full
decomposition groups, so that it is good at every level (§2.2); (b) `L ⊇ K₁K₂` is finite Galois over
`ℚ` with `δ_sup(T_i(L)) > 0` for one `i`. Then for every `l ∈ P_{S₁} ∩ P_{S₂}` there is
`τ ∈ Gal(L/ℚ)` with `σ_{K₁} ∘ π_{L/K₁} = (τ|_{K₂}) ∘ π_{L/τ(K₂)}` on `Γ_{L,l}`, where
`τ|_{K₂} : Γ_{τ(K₂),l} → Γ_{K₂,l}` is induced by `g ↦ τ̃⁻¹ g τ̃` for a lift `τ̃ ∈ G_ℚ` of `τ`; it
sends the Frobenius at a prime `𝔮` of `τ(K₂)` to that at `τ⁻¹𝔮`. Shimizu assumes only the good local
correspondence at level `K₁`, and obtains `σ_{K₁}(Frob) = Frob` from his Lemma 2.4 (§0.5). Both uses
here (§§5.1, 9.3) have full decomposition groups, so fullness is assumed and §2.2 gives the
Frobenius comparison.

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
   `L₁ = K₁L₀`, `L₁' = K₁L₀'`, `E₁ = L₁L₁'`, all inside `K_{1,S₁}` because `S₀, S₀' ⊆ P_{S₁}`, and let
   `L₂`, `L₂'`, `E₂` correspond under `σ`. Then `L₁ ∩ L₁' = K₁`, that is, the open subgroups fixing
   `L₁` and `L₁'` generate `G_{K₁,S₁}` topologically, hence `L₂ ∩ L₂' = K₂`; and `L₁`, `L₁'` are
   totally imaginary.
3. By §2.1, with `(⋄_3)` from §1.5, `σ|_{Gal(K_{1,S₁}/E₁)}` satisfies the local
   correspondence between `S₁(E₁)` and `S₂(E₂)`, with full decomposition groups. By §2.3 for it,
   `P_{S₁} ∩ cs(E₁/ℚ) = P_{S₂} ∩ cs(E₂/ℚ)`. With
   `E = Ẽ₁Ẽ₂`, Galois over `ℚ`, `P_{S₁} ∩ cs(E/ℚ) = P_{S₁} ∩ cs(E₁/ℚ)`, which has positive upper
   density, so `δ_sup(P_{S₁}(E)) > 0` by StableSetsOfPrimes §0.3.
4. §4.1 for `σ|_{Gal(K_{1,S₁}/E₁)}` with `T_i = P_{S_i}(E_i)` and `L = E` gives `τ ∈ Gal(E/ℚ)`, and
   composing with the maps `π` (§3.1) gives
   `(τ|_{L₂})⁻¹ ∘ σ_{L₁} ∘ π_{E/L₁} = π_{E/τ(L₂)}`. By §4.2, `L₁^{(∞,l)} τ(L₂) = L₁ τ(L₂)^{(∞,l)}`,
   then `L₁^{(∞,l)} E = E τ(L₂)^{(∞,l)}`, and `L₁ = τ(L₂)` since `L₁` has a complex place.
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

## Layer 6: full local Galois groups above two rational primes

### 6.1 Fullness above `P_S`

[Ivanov 2014, Cor. 2.6; Shimizu 2022, Prop. 2.2, in the form over `ℚ`.] Let `S` be a set of primes
of `K` and `p ≠ ℓ` two primes in `P_S`. Then `D_𝔓` is full for every `𝔓 ∈ S_p(K_S)`. Hence, if
`#P_S ≥ 2`, then `D_𝔓` is full for every `𝔓 ∈ P_S(K_S)`, and the same holds for `S_L` over every
finite `L ⊆ K_S`, since `P_{S_L} = P_S`.

Proof. Let `ℚ_{p,ℓ}` be the maximal extension of `ℚ` unramified outside `{p, ℓ}` and the
archimedean place. Every prime of `K` above `p` or `ℓ` lies in `S`, so `Kℚ_{p,ℓ}` is unramified
outside `S` and lies in `K_S`. In the common algebraic closure (Conventions),
`Gal(K̄/K_S) ⊆ Gal(ℚ̄/ℚ_{p,ℓ})`, and the decomposition group of `G_K` at a prime `Q` of `K̄` above
`𝔓` lies in that of `G_ℚ` at `Q`. SelfDualAutomorphicRepresentationsWithPrescribedRamification
§7.5 says that the latter meets `Gal(ℚ̄/ℚ_{p,ℓ})` trivially, so the fullness criterion of §0.1
holds. For the second statement, a prime of `P_S(K_S)` lies over some `p ∈ P_S`; take
`ℓ ∈ P_S ∖ {p}`.

Only the primes above `P_S` are covered. [Shimizu 2022, Prop. 2.2] states fullness at every prime of
`S` not above `ℓ` when `K` is totally real, from [Chenevier–Clozel 2009, Rem. 5.3(i)]; that case is
outside this roadmap (Scope).

*Needs:* §0.1; SelfDualAutomorphicRepresentationsWithPrescribedRamification §7.5;
ArithmeticGaloisDuality §R02.3.1; ArithmeticGaloisRepresentations §2.1.

**Checks.**

- `K = ℚ`, `S = {2, 3}`: `G_{ℚ_2}` and `G_{ℚ_3}` inject into `G_{ℚ,{2,3}}`. Abelian extensions do not
  give this: the maximal abelian subextension of `ℚ_{2,3}` is `ℚ(μ_{2^∞ 3^∞})`, whose closure in
  `ℚ̄_2` is abelian over `ℚ_2`, so it is not `ℚ̄_2`.
- `K = ℚ`, `S = cs(ℚ(i)/ℚ)`: `P_S = S` contains `5` and `13`, and the section gives fullness at all of
  `S(K_S)`, in agreement with §0.1, which obtains it from StableSetsOfPrimes §3.8.

## Layer 7: the cyclotomic `ℤ_l`-extension from `G_{K,S}`

Throughout this layer `l` is a prime in `P_S`, that is `S ⊇ S_l` (Shimizu's `S ⊇ Σ = {l, ∞}(K)`),
and `l̃ = l` for odd `l`, `l̃ = 4` for `l = 2`. A `ℤ_l`-extension `K_∞/K` is unramified outside `l`
[NSW, Prop. 10.3.20(ii)], so it lies in `K_S`. Write `Γ = Gal(K_∞/K)`, `Λ = ℤ_l⟦Γ⟧`, and
`Λ_O = O⟦Γ⟧ ≅ O⟦T⟧` for a finite extension `O/ℤ_l` of complete discrete valuation rings, a
noetherian UFD. `K_{∞,0}` is the cyclotomic `ℤ_l`-extension, `Γ₀` its group, and
`w : Γ₀ → 1 + l̃ℤ_l` the principal-unit part of the `l`-adic cyclotomic character
(IntegralIwasawaTheory's `κ_Γ`). Put `H_S = Gal(K_S/K_∞)` and `X_S = (H_S^{(l)})^{ab}`, the Galois
group of the maximal abelian pro-`l` extension of `K_∞` unramified outside `S`
(IntegralIwasawaTheory §2.3, `pRamifiedModule`), a compact `Λ`-module. Both `G_{K,S} ↠ Γ` and `X_S`
with its `Λ`-structure are determined by `G_{K,S}` and the quotient map. For `𝔭 ∈ S ∖ S_l`, `Γ_𝔭` is
its decomposition group in `Γ`; `𝔭` is **finitely decomposed** if `Γ_𝔭 ≠ 1`, then generated by
the Frobenius `γ_𝔭`, and **completely decomposed** otherwise; `(S ∖ S_l)^{fd}` and `(S ∖ S_l)^{cd}`
are the two sets. For finitely decomposed `𝔭` with `μ_l ⊆ K_𝔭`, the local cyclotomic character of
`G_{K_𝔭}` factors through a character `χ_𝔭 : Γ_𝔭 → ℤ_l^×`, as `K_{∞,𝔭} = K_𝔭(μ_{l^∞})`; when
`K_∞ = K_{∞,0}` and `μ_{l̃} ⊆ K_𝔭`, `χ_𝔭 = w|_{Γ_𝔭}`. For a free `ℤ_l`-module `A` of finite rank,
`A_prim = A ∖ lA`. The conditions (W), (W′) and (F) below are Shimizu's `(†)`, `(†′)` and `(∗)`
[Shimizu 2022, Defs. 1.4 and 1.12], except that (W) drops the weak Leopoldt conjecture from `(†)`
and (W′) drops the vanishing of `H²(Gal(K_S/K_∞), ℚ_l/ℤ_l)` from `(†′)`.

### 7.1 The inertia modules

[Shimizu 2022, Prop. 1.1; NSW, Thm. 11.3.5, for possibly infinite `S` and without the weak
Leopoldt conjecture.] Let `J_𝔭 = Ind_{Γ_𝔭}^{Γ}(I(K_𝔭(l)/K_𝔭)_{G_{K_∞,𝔭}})`, the compactly
induced module of the coinvariants of the inertia group of the maximal pro-`l` extension of `K_𝔭`,
and `J = ∏_{𝔭 ∈ S ∖ S_l} J_𝔭`. There is a canonical exact sequence of `Λ`-modules
`J → X_S → X_{S_l} → 0` whose kernel `J⁰` is finitely generated over `Λ`, and `J⁰ = 0` for the
cyclotomic tower `K_∞ = K_{∞,0}`. Moreover `J_𝔭 ≅ Λ/(γ_𝔭 − χ_𝔭(γ_𝔭))` if `μ_l ⊆ K_𝔭` and `𝔭` is
finitely decomposed, `J_𝔭 ≅ Λ/l^{t_𝔭}` with `l^{t_𝔭} = #μ(K_𝔭)(l)` if `μ_l ⊆ K_𝔭` and `𝔭` is
completely decomposed, and `J_𝔭 = 0` if `μ_l ⊄ K_𝔭`. `X_{S_l}` is finitely generated over `Λ` [NSW,
Prop. 11.3.1].

Proof sketch. Write `F = K_{S_l}(l)` and `N = Gal(K_S(l)/F)`, normal in `H = Gal(K_S(l)/K_∞)` with
quotient `H' = Gal(F/K_∞)`; `X_S = H^{ab}` and `X_{S_l} = H'^{ab}`.

- *`N` and its inertia.* `F` is `l`-`S_l`-closed, so every prime of `F` not above `l` has local
  degree divisible by `l^∞` (ArithmeticGaloisDuality §R02.7.2, first step of the proof). By Neumann's
  theorem (ArithmeticGaloisDuality §R02.7.2) `H^i(N, ℤ/l) = 0` for `i ≥ 2`. Riemann's existence
  theorem (§7.8) gives `H¹(N, ℚ_l/ℤ_l) ≅ ⊕'_{𝔭 ∈ (S ∖ S_l)(F)} H¹(F_𝔭, ℚ_l/ℤ_l)`; the maximal
  abelian pro-`l` extension of `F` unramified outside `S` lies in `K_S(l)`, so `N` and
  `Gal(K_S/F)` have the same `H¹`. As `F_𝔭` is the maximal unramified pro-`l` extension of `K_𝔭`,
  `H¹(F_𝔭, ℚ_l/ℤ_l) = H¹(I_𝔭(l), ℚ_l/ℤ_l)`, with `I_𝔭(l)` the inertia group of `K_𝔭(l)/K_𝔭`.
- *The sequence.* The quotient `H'` is not procyclic in general, so take the five-term sequence of
  ProfiniteCohomology §5.5 for `N ⊴ H` with trivial coefficients `ℚ_l/ℤ_l`,
  `0 → H¹(H', ℚ_l/ℤ_l) → H¹(H, ℚ_l/ℤ_l) → H¹(N, ℚ_l/ℤ_l)^{H'} → H²(H', ℚ_l/ℤ_l) → H²(H, ℚ_l/ℤ_l)`.
  Its Pontryagin dual, with `H¹(P, ℚ_l/ℤ_l)^∨ = P^{ab}` for a pro-`l` group `P` and
  `(Y^{H'})^∨ = (Y^∨)_{H'}`, is `H_2(H', ℤ_l) → (N^{ab})_{H'} → X_S → X_{S_l} → 0`, where
  `H_2(H', ℤ_l) = H²(H', ℚ_l/ℤ_l)^∨` by the compact comparison of IntegralIwasawaTheory §2.4a for
  `H' ⊴ Gal(F/K)`, whose quotient is `Γ`. Dualizing the description of `H¹(N, ℚ_l/ℤ_l)` above and
  inducing from the decomposition groups identifies `(N^{ab})_{H'}` with `J`; so `J⁰` is the image
  of `H_2(H', ℤ_l)`.
- *Finite generation.* By the procyclic Hochschild–Serre sequence of IntegralIwasawaTheory §2.4a for
  `H' ⊴ Gal(F/K)` with quotient `Γ`, `H_2(H', ℤ_l)_Γ` embeds in `H_2(Gal(F/K), ℤ_l)`, and
  `H_1(H', ℤ_l)_Γ` in `H_1(Gal(F/K), ℤ_l)`. Both targets are finitely generated over `ℤ_l` because
  `S_l` is finite (ArithmeticGaloisDuality §R02.4.4, with the inflation isomorphism of §R02.7.2 for
  the maximal pro-`l` quotient). Topological Nakayama (PadicMeasuresIwasawaAlgebras §5.2) makes
  `H_2(H', ℤ_l)` and `X_{S_l}` finitely generated.
- *The cyclotomic tower.* For `K_∞ = K_{∞,0}`, `H²(Gal(K_{S_l}/K_{∞,0}), ℚ_l/ℤ_l) = 0`
  (IntegralIwasawaTheory §2.6, `cyclotomic_weakLeopoldt` with `weakLeopoldt_iff`), and the same
  holds for the maximal pro-`l` quotient (ArithmeticGaloisDuality §R02.7.2); dually
  `H_2(H', ℤ_l) = 0`. [NSW, Thm. 10.3.22] gives the same vanishing for every `ℤ_l`-extension that
  satisfies the weak Leopoldt conjecture; only the cyclotomic case is used here.
- *The local terms.* `I(K_𝔭(l)/K_𝔭) ≅ ℤ_l(1)` for `𝔭 ∤ l` with `μ_l ⊆ K_𝔭`, and `0` otherwise.
  Its `G_{K_∞,𝔭}`-coinvariants are `ℤ_l(1)` if `𝔭` is finitely decomposed and `μ(K_𝔭)(l)` if it is
  completely decomposed, and induction gives the three shapes [NSW, proof of Thm. 11.3.5].

[Shimizu 2022, Lemma 1.2] also asserts that the weak Leopoldt conjecture for `K_∞/K` is equivalent to
`H²(Gal(K_S/K_∞), ℚ_l/ℤ_l) = 0` for every `S ⊇ S_l`. For infinite `S` the converse direction is not
used here, and is not available. For `S` all primes, the group vanishes for every `K_∞`, because
`H²(G_F, ℚ/ℤ) = 0` for every number field `F` (Tate). The converse would then give the weak Leopoldt
conjecture for every `ℤ_l`-extension, which is open. The finite generation of `J⁰` takes the
converse's place in §§7.2 and 7.5.

*Needs:* §7.8; ArithmeticGaloisDuality §§R02.3.1, R02.4.4, R02.7.2; IntegralIwasawaTheory §§2.3,
2.4a, 2.6; PadicMeasuresIwasawaAlgebras §5.2; ProfiniteCohomology §5.5.

**Checks.**

- `K = ℚ`, `l` odd, `S = {l, ℓ}` with `ℓ ≡ 1 mod l`, `K_∞ = K_{∞,0}`: `ℓ` is finitely decomposed,
  `μ_l ⊆ ℚ_ℓ`, and `J = J_ℓ ≅ Λ/(γ_ℓ − w(γ_ℓ))`. It is free of rank `l^{m}` over `ℤ_l`, where `l^m` is
  the index of `Γ_ℓ` in `Γ₀`.
- `ℓ ≢ 1 mod l` with `l` odd: `μ_l ⊄ ℚ_ℓ`, so `J_ℓ = 0`, and indeed `ℚ_ℓ` has no tamely ramified
  `l`-extension, since `l ∤ ℓ − 1`.

### 7.2 Completely decomposed primes

[Shimizu 2022, Lemmas 1.3 and 1.5, Def. 1.4.] Say `K_∞/K` and `S` satisfy **(W)** if
`(S ∖ S_l)^{cd}` is finite, and **(W′)** if the `l`-power torsion `X_S[l^∞]` is finitely generated
over `Λ`; (W′) depends only on `G_{K,S} ↠ Γ`.

- If `X_S[l^∞]` is finitely generated, then `{𝔭 ∈ (S ∖ S_l)^{cd} : μ_l ⊆ K_𝔭}` is finite; if
  `μ_l ⊆ K`, (W′) implies (W).
- For `K_∞ = K_{∞,0}` the converse holds: (W) implies (W′). Moreover `K_{∞,0}/K` satisfies (W) for
  every `S`, as no prime outside `l` is completely decomposed in it, and hence (W′).

Proof. By §7.1, `J^{fd} = ∏_{fd} J_𝔭` is `ℤ_l`-torsion-free, being a product of modules
`Λ/(γ_𝔭 − χ_𝔭(γ_𝔭))`, free over `ℤ_l` by the division lemma (PadicMeasuresIwasawaAlgebras §4.3). So
`J[l^∞] = (J^{cd})[l^∞]` with `J^{cd} = ∏_{cd, μ_l ⊆ K_𝔭} Λ/l^{t_𝔭}`, and `J[l^∞]` contains
`⊕_{cd, μ_l ⊆ K_𝔭} Λ/l^{t_𝔭}`. It need not be all of `J^{cd}`, since the `t_𝔭` may be unbounded
(§7.5, Check). The image of `J[l^∞]` in `X_S` lies in `X_S[l^∞]`. If the latter is finitely
generated, so is the image, as `Λ` is noetherian; with `J⁰` finitely generated, so is `J[l^∞]`, and
then so is its submodule `⊕ Λ/l^{t_𝔭}`. A direct sum of infinitely many nonzero modules is not
finitely generated [Shimizu 2022, proof of Lemma 1.3]. Conversely, for `K_{∞,0}`, `J⁰ = 0` (§7.1)
and `0 → J[l^∞] → X_S[l^∞] → X_{S_l}[l^∞]` is exact; the right term is finitely generated by §7.1,
and the left one is when `(S ∖ S_l)^{cd}` is finite.

*Needs:* §7.1; PadicMeasuresIwasawaAlgebras §4.3.

**Check.** `K = ℚ`, `l` odd, `S` all primes and `K_∞ = K_{∞,0}`: every `ℓ ≠ l` is finitely decomposed,
so (W) holds although `S` is infinite.

### 7.3 Divisibility in `Λ_O` and the character sets `A_M`

[Shimizu 2022, Lemmas 1.6–1.7, Rem. 1.8, Def. 1.9.]

- (Lemma 1.6) Let `𝔪` be the maximal ideal of `O`, `γ, γ' ∈ Γ` and `α, α' ∈ 1 + 𝔪`. If `γ = γ'^λ`
  and `α = α'^λ` for some `λ ∈ ℤ_l`, then `γ' − α'` divides `γ − α` in `Λ_O`; conversely when
  `γ' ∈ Γ_prim`.
- (Lemma 1.7) If `(γ, α), (γ', α') ∈ (Γ × (1 + l̃ℤ_l))_prim` and `γ − α`, `γ' − α'` are not coprime in
  `Λ`, then `γ = γ'^λ` and `α = α'^λ` for some `λ ∈ ℤ_l^×`, and `(γ − α) = (γ' − α')`.
- (Def. 1.9) For a `Λ`-module `M`, `A_M` is the set of continuous characters `ψ : Γ → 1 + l̃ℤ_l` such
  that `ψ(γ) = α` whenever `(γ, α) ∈ (Γ × (1 + l̃ℤ_l))_prim` and `γ − α` annihilates some nonzero
  `x ∈ M`. Then `A_M` depends only on the `Λ`-torsion of `M`, and `M ⊆ M'` gives `A_{M'} ⊆ A_M`.

Proof. Lemma 1.6, first part: in `Λ_O`, `γ − α = α'^λ((γ'α'⁻¹)^λ − 1)`, and with `t = γ'α'⁻¹ − 1`,
`(1 + t)^λ − 1 = t Σ_{k ≥ 1} binom(λ, k) t^{k−1}`, which converges in the `(𝔪, t)`-adic topology.
Converse: with `γ'` a generator, `Λ_O = O⟦T⟧`, `γ' = 1 + T`, and `γ' − α'` is the distinguished
polynomial `T − (α' − 1)` with root `α' − 1 ∈ 𝔪`. Write `γ = γ'^λ`; divisibility means
`(1 + T)^λ − α` vanishes at `T = α' − 1`, that is `α = α'^λ` (PadicMeasuresIwasawaAlgebras §4.3).
[Shimizu 2022] cites [Saïdi–Tamagawa, Lemma 4.3] for Lemma 1.6; the argument above proves it
directly. Lemma 1.7: if `γ'` is primitive, `γ' − α'` is prime in `Λ`, so it divides `γ − α`. Lemma
1.6 gives `λ`, and primitivity of `(γ, α)` forces `λ ∈ ℤ_l^×`. If neither `γ` nor `γ'` is
primitive, then `α` and `α'` are. Write `γ = γ̃^{l^m}` with `γ̃` primitive, pass to
`O = ℤ_l[μ_{l^m}, α^{1/l^m}]`, factor `γ − α = ∏_{ζ ∈ μ_{l^m}} (γ̃ − ζβ)` with `β^{l^m} = α`, and
apply Lemma 1.6 to a common prime factor. Comparing `l`-divisibility in `1 + l̃ℤ_l` then gives
`λ ∈ ℤ_l^×` [Shimizu 2022, proof of Lemma 1.7]. For odd `l` the factorization is not needed, since
`γ − α` is then prime (Rem. 1.8).

*Needs:* PadicMeasuresIwasawaAlgebras §§4.2–4.3.

**Check.** `Γ = Γ₀`, `l` odd, `γ` a generator and `α = 1 + l`: `γ − α` and `γ^l − α^l` are not
coprime, as the first divides the second (Lemma 1.6 with `λ = l`). Lemma 1.7 does not apply,
because `(γ^l, α^l)` is not primitive.

### 7.4 The cyclotomic tower

[Shimizu 2022, Props. 1.10–1.11.] Let `K_∞ = K_{∞,0}` and `μ_{l̃} ⊆ K`.

- If `S ∖ S_l ≠ ∅`, then `A_J = {w}`.
- If `S ∖ S_l` is infinite and `M ⊆ J` is a `Λ`-cofinite submodule (`J/M` finitely generated), then
  `A_M = {w}`. Hence `A_{M'} ⊆ {w}` for every `Λ`-cofinite `M' ⊆ X_S`, since `M' ∩ J` is cofinite in
  `J` (`J ⊆ X_S` by §7.1).

Proof. Every `𝔭 ∈ S ∖ S_l` is finitely decomposed with `μ_{l̃} ⊆ K_𝔭`, and
`J_𝔭 ≅ Λ/(γ_𝔭 − w(γ_𝔭))`. Write `γ_𝔭 = γ̃_𝔭^{l^{m_𝔭}}`, with `γ̃_𝔭` a generator of `Γ₀`. *`w ∈ A_J`:* if
`γ − α` kills `x ≠ 0` with `x_𝔭 ≠ 0`, embed `J_𝔭` into `∏_ζ Λ_O/(γ̃_𝔭 − ζ w(γ̃_𝔭))` over
`ζ ∈ μ_{l^{m_𝔭}}` (Chinese remainder theorem, `J_𝔭` being `ℤ_l`-free). For a factor where `x_𝔭` is
nonzero, Lemma 1.6 gives `γ = γ̃_𝔭^λ` and `α = ζ^λ w(γ̃_𝔭)^λ`. Then `ζ^λ = 1`, since `1 + l̃ℤ_l` is
torsion-free, and so `α = w(γ)`. *`A_J ⊆ {w}`:* the image of
`(γ_𝔭 − w(γ_𝔭))/(γ̃_𝔭 − w(γ̃_𝔭))` in `J_𝔭` is nonzero and killed by `γ̃_𝔭 − w(γ̃_𝔭)`, so
`ψ(γ̃_𝔭) = w(γ̃_𝔭)`. For the second item, fix a generator `γ` of `Γ₀`. By Lemma 1.6 each `J_𝔭` contains
`J'_𝔭 = J_𝔭[γ − w(γ)] ≅ Λ/(γ − w(γ))`. Then `∏_𝔭 J'_𝔭` is not finitely generated, so it meets the
cofinite `M`. A nonzero element of the intersection is annihilated by `γ − w(γ)`, which forces
`ψ(γ) = w(γ)`.

*Needs:* §§7.1, 7.3.

**Check.** `S = S_l`: then `J = 0` and `A_J` is the set of all characters, so the hypothesis
`S ∖ S_l ≠ ∅` is needed.

### 7.5 Other towers

[Shimizu 2022, Def. 1.12, Rem. 1.13, Lemma 1.14, Prop. 1.15.] `K_∞/K` and `S` satisfy **(F)** if,
for every `T ⊆ S ∖ S_l` with finite complement, the Frobenius elements at `T` generate an open
subgroup of `Gal(K_∞K_{∞,0}/K)`. If `K_∞ = K_{∞,0}`, this group is `≅ ℤ_l`, every Frobenius at a
prime outside `l` is nontrivial in it, and (F) says that `S ∖ S_l` is infinite. Otherwise it is
`≅ ℤ_l²`, and a closed subgroup is open if and only if it is free of rank `2`.

- (Lemma 1.14) Let `μ_{l̃} ⊆ K`, `K_∞ ≠ K_{∞,0}`, and suppose the Frobenius elements at `𝔭, 𝔮 ∈ S ∖ S_l`
  generate an open subgroup of `Gal(K_∞K_{∞,0}/K)`. Then no character `ψ : Γ → 1 + l̃ℤ_l` has
  `ψ(γ_𝔭) = χ_𝔭(γ_𝔭)` and `ψ(γ_𝔮) = χ_𝔮(γ_𝔮)`.
- (Prop. 1.15) Let `μ_{l̃} ⊆ K` and `K_∞ ≠ K_{∞,0}`, and let `K_∞/K` and `S` satisfy (W) and (F).
  Then `A_M = ∅` for every `Λ`-cofinite `M ⊆ X_S`.

Proof. Lemma 1.14: `ψ ∘ pr₁` and `w ∘ pr₂` on `Γ × Γ₀ ⊇ Gal(K_∞K_{∞,0}/K)` agree on the open
subgroup, hence on the whole group (torsion-free target, finite cokernel). The kernels of the two
projections generate `Γ × Γ₀`, so both characters are trivial, against `w ≠ 1`. Prop. 1.15, with the
weak Leopoldt conjecture replaced by the finiteness of `J⁰` (§7.1):

1. Let `M_J ⊆ J` be the preimage of `M`. Then `J/M_J` embeds in `X_S/M`, so it is finitely
   generated.
2. Group the finitely decomposed `𝔭` with `μ_l ⊆ K_𝔭` into classes `T_i` of equal ideals
   `(γ'_𝔭 − χ_𝔭(γ_𝔭)')`, where `(γ'_𝔭, χ_𝔭(γ_𝔭)')` is the primitive part. Let `a_i` generate the
   ideal, so `J'_{T_i} = ∏_{𝔭 ∈ T_i} J_𝔭[γ'_𝔭 − χ_𝔭(γ_𝔭)'] ≅ ∏_{T_i} Λ/a_i`. The `a_i` are pairwise
   coprime by Lemma 1.7.
3. By the structure theorem (PadicMeasuresIwasawaAlgebras §4.2), `(J/M_J)[a_i]` is infinite only
   if `a_i` shares a prime factor with the characteristic ideal of the `Λ`-torsion of `J/M_J`. The
   `a_i` are pairwise coprime (for `l = 2` they need not be prime), so each prime factor divides
   at most one `a_i`, and only finitely many `i` qualify. Let `I'` be those with also `T_i` finite.
4. Let `N = J⁰ ∩ J^{fd}`. It is finitely generated and `ℤ_l`-torsion-free, so it has no nonzero
   finite submodule and embeds in its elementary module (structure theorem). Hence `N[a_i] ≠ 0`
   only if `a_i` shares a prime factor with the characteristic ideal of the `Λ`-torsion of `N`,
   which holds for finitely many `i`. As `J⁰ ∩ J'_{T_i} ⊆ N[a_i]`, only finitely many `i` have
   `J⁰ ∩ J'_{T_i} ≠ 0`. Let `I''` be those with also `T_i` finite.
5. For `i ∉ I' ∪ I''`, `M` has a nonzero element killed by `a_i`. If `T_i` is finite, then
   `(J/M_J)[a_i]` is finite since `i ∉ I'`, while `J'_{T_i}` is infinite, so `J'_{T_i} ∩ M_J`
   contains some `x_i ≠ 0`, and `x_i ∉ J⁰` since `i ∉ I''`. If `T_i` is infinite,
   `J'_{T_i} ≅ ∏_{T_i} Λ/a_i` is not finitely generated, while `J'_{T_i}/(J'_{T_i} ∩ M_J)` embeds in
   the finitely generated `(J/M_J)[a_i]`. So `J'_{T_i} ∩ M_J` is not finitely generated, hence not
   contained in the finitely generated `J⁰` (`Λ` is noetherian), and it contains some `x_i ∉ J⁰`.
   In both cases the image of `x_i` in `M` is nonzero and killed by `a_i`.
6. So `ψ ∈ A_M` forces `ψ(γ_𝔭) = χ_𝔭(γ_𝔭)` for all `𝔭` in `⋃_{i ∉ I' ∪ I''} T_i`. The classes
   `T_i` with `i ∈ I' ∪ I''` are finitely many finite sets, and `(S ∖ S_l)^{cd}` is finite by (W),
   so this union has finite complement in `S ∖ S_l`.
7. By (F) its Frobenius elements generate an open subgroup of `Gal(K_∞K_{∞,0}/K) ≅ ℤ_l²`, so two of
   them already do. This contradicts Lemma 1.14.

*Lean:* `FrobeniusOpen` ((F)), with `K_{∞,0}` the intermediate field `cyclotomicZpExtensionLift`
of `AlgebraicClosure K`. The Frobenius elements at `T` are read through Tau Ceti's lifts
`TauCeti.GaloisRep.frobeniusSet T` in `G_K`, and (F) is stated as openness of the closed subgroup
of `G_K` generated by these lifts and `Gal(K̄/K_∞K_{∞,0})`, the preimage of the subgroup in (F).

*Needs:* §§7.1–7.3; PadicMeasuresIwasawaAlgebras §4.2.

**Check.** (W) can fail. Take `l = 3`, `K = ℚ(√−3)` and `K_∞` the anticyclotomic `ℤ_3`-extension, on
whose group complex conjugation acts by `−1`. In the generalized dihedral group `Gal(K_∞/ℚ)` every
element outside `Γ` is an involution, and for a rational prime `p` inert in `K` the Frobenius of
`pO_K` is the square of such an element. So `pO_K` splits completely in `K_∞`, and (W) fails for
`S` all primes. By §7.2 (with `μ_3 ⊆ K`), (W′) fails as well.

### 7.6 Recovering `Γ₀` and `w`

[Shimizu 2022, Def. 1.16, Lemma 1.17, Thm. 1.18.] `S` satisfies **`(⋆_l)`** if every `ℤ_l`-extension
`K_∞/K` and `S` satisfy (F). If `K_∞/K` and `S` satisfy (F), so do `K_∞L/L` and `S_L` for every finite
`L ⊆ K_S` (Lemma 1.17: Frobenius elements at primes of `L` above `𝔭` and `𝔮` still generate an open
subgroup).

**Theorem (transport form).** For `i = 1, 2` let `S_i` be a set of primes of `K_i` with
`l ∈ P_{S₁} ∩ P_{S₂}` and `S_i` satisfying `(⋆_l)`, and let `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}`. Then `σ` maps
the kernel of `G_{K₁,S₁} ↠ Γ_{K₁,0}` onto that of `G_{K₂,S₂} ↠ Γ_{K₂,0}`, and the induced isomorphism
`σ̄ : Γ_{K₁,0} ≅ Γ_{K₂,0}` satisfies `w_{K₂} ∘ σ̄ = w_{K₁}`. The same holds for `σ|_{U₁}` and every
open `U₁`.

Proof. Call a `ℤ_l`-quotient of `G_{K,S}` *admissible* if, for every finite `L ⊆ K_S`, the
corresponding `K_∞L/L` and `S_L` satisfy (W′). This is a property of the group and the quotient
map, so `σ` preserves it. The cyclotomic quotient is admissible by §7.2. Call an admissible
quotient *cyclotomic-like* if some finite `L ⊆ K_S` has the following property: for every finite
`L' ⊇ L` there is a cofinite `M₀ ⊆ X_{S_{L'}}` (for `K_∞L'/L'`) with `A_M` a single element for every
cofinite `M ⊆ M₀`. The cyclotomic quotient is cyclotomic-like, with `L = K(μ_{l̃})` and `M₀` the
inertia module `J` over `L'`: `A_M = {w_{L'}}` by §7.4, as `S ∖ S_l` is infinite by (F) for
`K_{∞,0}`. A non-cyclotomic admissible quotient is not: for every finite `L` and `L' = L(μ_{l̃})`,
`K_∞L'/L'` satisfies (W) by §7.2 and (F) by `(⋆_l)` and Lemma 1.17, so `A_M = ∅` for every cofinite
`M` (§7.5). So the cyclotomic quotient is the unique cyclotomic-like admissible one, and
`w_{L'}` is the element of `A_M`. The `w_{L'}` are compatible with `Γ_{L',0} → Γ_{L,0}`. Since
`1 + l̃ℤ_l` is torsion-free and `Γ_{L,0} → Γ_{K,0}` has finite cokernel, `w_K` is the unique character compatible with `w_L`. Each
step is preserved by `σ`.

[Shimizu 2022, Rem. 1.19] weakens `(⋆_l)`; the weakening is not needed here.

*Lean:* `StarCondition` (`(⋆_l)`), over the `ℤ_l`-extensions of `K` inside `AlgebraicClosure K`.

*Needs:* §§3.1, 7.2, 7.4, 7.5.

**Check.** `K₁ = K₂ = ℚ` and `S` all primes: `(⋆_l)` holds by §7.7, and the theorem says that every
automorphism of `G_ℚ` preserves the cyclotomic `ℤ_l`-quotient and `w`. This agrees with
NeukirchUchida §3.4, by which every such automorphism is inner.

### 7.7 Positive density gives `(⋆_l)`

[Shimizu 2022, Prop. 1.20.] If `δ_sup(S) > 0`, then every `ℤ_l`-extension `K_∞/K` and `S` satisfy
(F); so `S` satisfies `(⋆_l)` for every `l ∈ P_S`.

Proof. A subset `T ⊆ S ∖ S_l` with finite complement has `δ_sup(T) = δ_sup(S) > 0`. Let
`ρ : G_K → Gal(K_∞K_{∞,0}/K) ⊆ GL₂(ℤ_l)`, unramified outside `l`. By ArithmeticGaloisRepresentations
§5.9, the closed subgroup `C` generated by `ρ(Frob_𝔭)`, `𝔭 ∈ T`, has positive Haar measure, so it is
open.

*Needs:* §7.5; ArithmeticGaloisRepresentations §5.9.

**Check.** The hypothesis is not necessary: `K = ℚ` and `S = {l} ∪ {ℓ₁, ℓ₂, …}`, an infinite set of
density zero. `ℚ` has only the cyclotomic `ℤ_l`-extension, and (F) for it only asks that `S ∖ {l}`
be infinite (§7.5).

### 7.8 Riemann's existence theorem

[NSW, Thm. 10.5.1 and Cor. 10.5.4, which allow any, possibly infinite, `T ⊇ S ⊇ S_l ∪ S_∞`.] Let
`S ⊇ S_l` be any set of primes of `K`, `F ⊆ K_S` a Galois extension of `K` with no nontrivial
`l`-extension unramified outside `S_l` (`F` is `l`-`S_l`-closed), and `A` an `l`-primary abelian
group with trivial action. Then `H^i(Gal(K_S/F), A) = 0` for `i ≥ 2`, and there is an isomorphism
of `Gal(F/K)`-modules `H¹(Gal(K_S/F), A) ≅ ⊕'_{𝔭 ∈ (S ∖ S_l)(F)} H¹(F_𝔭, A)`. Here `(S ∖ S_l)(F)`
is the profinite space of primes of ArithmeticGaloisDuality §R02.7.1, and `⊕'` is the colimit,
over the finite `K ⊆ K' ⊆ F`, of `⊕_{𝔭 ∈ (S ∖ S_l)(K')} H¹(K'_𝔭, A)` [NSW, remark after
Cor. 10.5.4].

Proof, as in [NSW, §10.5]: `Gal(K_S(l)/F)` is free pro-`l` by Neumann's theorem
(ArithmeticGaloisDuality §R02.7.2), and the comparison of abelianizations is local and global class
field theory (ClassFieldTheory Layers 7 and 13), in the limit over `K'`.

By subject the theorem sits beside Neumann's theorem in ArithmeticGaloisDuality Layer R02.7, which
does not state it; no roadmap on `main` does, so it is a target here.

*Needs:* ArithmeticGaloisDuality §§R02.3.1, R02.7.1–R02.7.2; ClassFieldTheory Layers 7 and 13.

**Check.** `S = S_l`: then `(S ∖ S_l)(F)` is empty, and the theorem says `H¹(Gal(K_{S_l}/F), A) = 0`.
This holds because `F` has no `l`-extension unramified outside `S_l`, so `Gal(K_{S_l}/F)` has no
nontrivial `l`-primary abelian quotient.

## Layer 8: decomposition groups from the cyclotomic character

### 8.1 Tame inertia and non-open intersections

**Groups of `2`-decomposition type.** For `l = 2`, a group of `2`-decomposition type is a
non-abelian Demushkin group of rank `2` with invariant `q ≠ 2`. Equivalently, by
`isDemushkin_marked_of_q_ne_two` as in §0.2, it is `ℤ_2 ⋊ ℤ_2` with the generator acting by some
`u ∈ 1 + 4ℤ_2`, `u ≠ 1`. The proofs of §0.2(i)–(iii), (v) and (vi) apply verbatim, since
`1 + 4ℤ_2` is torsion-free. For `κ` an `ℓ`-adic field, `ℓ` odd, with residue cardinality
`q_κ ≡ 1 mod 4`, the `2`-Sylow subgroups of `G_κ` are of `2`-decomposition type (§0.3(a), proof).
§0.2(iv) holds for every Demushkin group, so for groups of `2`-decomposition type. §0.4 holds for
`p = 2` with the same proof, whose last step is immediate: `μ_2 ⊆ F` gives
`dim H¹(G_F, 𝔽_2) = 2 + [F : ℚ_2] ≥ 3` (DecompositionGroupsOfNumberFields §2.2), against rank `2`.
The restriction to `q ≠ 2` is made so that `isDemushkin_marked_of_q_ne_two` applies; below, `μ_4 ⊆ K`
provides it.

- [Ivanov 2014, Lemma 2.3] Let `p ∈ P_S` and `𝔓 ∈ (S ∖ S_p)(K_S)` over `v`. Then a `p`-Sylow
  subgroup of `G_{K_v}` maps injectively to `D_𝔓`. Hence for `p` odd, or `p = 2` with `μ_4 ⊆ K`,
  the `p`-Sylow subgroups of `D_𝔓` are of `p`-decomposition type.
- [Ivanov 2014, Prop. 2.4] Let `𝔓 ≠ 𝔔 ∈ S(K_S)` and `p` a prime with
  `S ∖ {𝔓|_K, 𝔔|_K} ⊇ S_p`, `p` odd or `μ_4 ⊆ K`. Then `D_{𝔓,p} ∩ D_{𝔔,p}` is not open in `D_{𝔓,p}`,
  and `D_𝔓 ∩ D_𝔔` is not open in `D_𝔓`.

Proof. Lemma 2.3: the `p`-Sylow subgroup is `I_p ⋊ ℤ_p` with `I_p ≅ ℤ_p(1)` its inertia (§0.3). The
cyclotomic `ℤ_p`-extension, unramified outside `S_p ⊆ S`, realizes the unramified quotient, so the
kernel lies in `I_p`. It is trivial if, for every `n`, some finite subextension of `K_S/K` has
ramification index `p^n` at `v`. Take `L₀` the Hilbert class field of `K`, `L = L₀(μ_{p^n})`, and
`v O_L = (π)` with `v` unramified and principal in `L`. Then `L(π^{1/p^n})/L` is unramified outside
`S`, and its ramification index at a prime above `v` is `p^n`. Prop. 2.4: by hypothesis neither
prime lies over `p`; pass to a finite level where they lie over distinct primes `v ≠ v'`. The
extensions of the proof of Lemma 2.3 at `v` are unramified at `v'`. Hence the inertia subgroups
satisfy `I_{𝔓,p} ∩ I_{𝔔,p} = 1`. If the intersection were open in `D_{𝔓,p}`, it would be of
`p`-decomposition type and open in `D_{𝔔,p}` (§0.2(ii)). By §0.2(vi) its maximal closed normal
procyclic subgroup would be both `I_{𝔓,p} ∩ D_{𝔔,p}` and `D_{𝔓,p} ∩ I_{𝔔,p}`. So it would equal
`I_{𝔓,p} ∩ I_{𝔔,p} = 1`, against `≅ ℤ_p`. For the second statement, a `p`-Sylow subgroup of
`D_𝔓 ∩ D_𝔔` lies in one of `D_𝔔`.

*Needs:* §§0.1–0.4; ProfiniteProPGroups Layer 9; ClassFieldTheory §13.1;
DecompositionGroupsOfNumberFields §2.2.

**Check.** Without `μ_4 ⊆ K` the invariant `q = 2` occurs. For `ℓ ≡ 3 mod 4` the `2`-Sylow subgroup
of `G_{ℚ_ℓ}` is `ℤ_2(1) ⋊ ℤ_2` with `u = ℓ`, and its abelianization `ℤ_2/(ℓ − 1) × ℤ_2` has torsion
of order `2`, so `q = 2`. It is a faithful semidirect product, as `ℓ` is not a root of unity in
`ℤ_2^×`, and is excluded only because §8.1 uses the classification for `q ≠ 2`. The group with
`u = −1` of §0.2's Checks is the one for which §0.2(i) and (iii) fail. Over `ℚ_ℓ(μ_4)` the residue
cardinality is `ℓ² ≡ 1 mod 8`, and the `2`-Sylow subgroups are of `2`-decomposition type.

### 8.2 Distinct decomposition groups

[Ivanov 2014, Cor. 2.7; Shimizu 2022, Prop. 2.1, first assertion.]

- (i) Let `p ∈ P_S` be odd, or `p = 2` with `μ_4 ⊆ K`; let `𝔓 ∈ (S ∖ S_p)(K_S)` and `H ≤ D_𝔓` closed
  with `H ∩ D_{𝔓,p}` open in `D_{𝔓,p}`. Then `N_{G_{K,S}}(H) ≤ D_𝔓`.
- (ii) If `#P_S ≥ 2`, then for `𝔓 ≠ 𝔔 ∈ S(K_S)` the intersection `D_𝔓 ∩ D_𝔔` is open in neither;
  in particular `D_𝔓 ≠ D_𝔔`. The same holds for `S_L` and every finite `L ⊆ K_S`.

Proof. (i): `g ∈ N(H)` gives `H ⊆ D_𝔓 ∩ D_{g𝔓}`, so `g𝔓 = 𝔓` by §8.1. (ii): openness may be tested
on `D ∩ Gal(K_S/K(μ_4))`, since `K(μ_4) ⊆ K_S` when `2 ∈ P_S`, so assume `μ_4 ⊆ K` if `2 ∈ P_S`.
Take `p ∈ P_S`. If neither prime lies over `p`, apply §8.1 with `p`. Otherwise let `𝔓` lie over
`p`, take `ℓ ∈ P_S ∖ {p}`, and apply §8.1 with `ℓ` unless `𝔔` lies over `ℓ`. In the remaining case
both groups are full by §6.1, `D_𝔓 ≅ G_{K_v}` is `p`-adic and `D_𝔔 ≅ G_{K_w}` is `ℓ`-adic. An open
subgroup of `D_𝔓` contains pro-`p` subgroups with `dim H¹(−, 𝔽_p)` arbitrarily large
(DecompositionGroupsOfNumberFields §2.2). Every closed pro-`p` subgroup of `D_𝔔` lies in a
`p`-Sylow subgroup, an extension of `ℤ_p` by `ℤ_p` or smaller (§0.3), so it is generated by two
elements.

*Needs:* §§0.3, 6.1, 8.1; DecompositionGroupsOfNumberFields §2.2.

**Check.** Two primes in `P_S` are needed as soon as one of `𝔓, 𝔔` lies over a prime of `P_S`: if
`P_S = {p}` and both lie over `p`, §8.1 applies with no prime. For `K = ℚ` and `S = {2, 3}`, `𝔓`
over `2` and `𝔔` over `3`, §8.1 applies with neither `p = 2` nor `p = 3`, and fullness (§6.1) is
what separates `D_𝔓` and `D_𝔔`.

### 8.3 The cyclotomic criterion

[Ivanov 2014, Lemmas 3.2 and 3.4, Prop. 3.5 (a)⟺(b), Rem. 3.6; NSW, Prop. 9.2.1; for possibly
infinite `S`.] Let `#P_S ≥ 2`, `l ∈ P_S`, and assume `l` odd or `μ_4 ⊆ K`. For a closed `H ≤ G_{K,S}`
of `l`-decomposition type, write `χ_H : H → ℤ_l^×` for its character (§0.2(iii)), and `χ_l` for the
`l`-adic cyclotomic character of `G_{K,S}`.

- **Localization.** For finite `T ⊆ S` such that `S ∖ T` contains a prime, and every `n`, the map
  `H²(G_{K,S}, μ_{l^n}) → ⊕_{v ∈ T} H²(K_v, μ_{l^n})` is surjective [NSW, Prop. 9.2.1]. Moreover
  `Ш²(G_{K,S}, μ_{l^∞}) = 0` when `K` is totally imaginary. Proof: the nine-term sequence of
  ArithmeticGaloisDuality §R02.4.3 (for possibly infinite `S`, `M = μ_{l^n}` of order invertible in
  `R_{K,S}`) ends with `H² → ⊕_{v∈S} H²(K_v) → H⁰(G_{K,S}, ℤ/l^n)^* → 0`. Projecting to `T`, the
  dual of the cokernel for `T` is the kernel of `H⁰(G_{K,S}, ℤ/l^n) → ⊕_{v ∈ S∖T} H⁰(K_v, ℤ/l^n)`,
  which is `0` because restriction to one finite `v ∈ S ∖ T` is injective [NSW, proof of
  Prop. 9.2.1]. For `Ш²`, the pairing of §R02.4.3(a) gives
  `Ш²(G_{K,S}, μ_{l^n}) ≅ Ш¹(G_{K,S}, ℤ/l^n)^∨ ≅ Cl_S(K)/l^n`, with `Cl_S(K)` finite. The transition
  maps of the colimit over `n` are induced by multiplication by `l`, so the colimit vanishes.
- (Lemma 3.4) Let `H ≤ G_{K,S}` be of `l`-decomposition type with an open `H₀ ≤ H` inside `D_𝔓`,
  `𝔓 ∈ S(K_S)`. Then `𝔓 ∉ S_l(K_S)`, and `H ≤ D_𝔓`. Proof: `D_𝔓` is full for `𝔓` over `l` (§6.1),
  so §0.4 (for `l = 2`, as extended in §8.1) excludes `𝔓 | l`. The `H`-core of `H₀` is open in an
  `l`-Sylow subgroup of `D_𝔓` (§§8.1, 0.2(ii)), and §8.2(i) applies.
- (Prop. 3.5) For such `H`, these are equivalent: (a) `H ≤ D_𝔓` for some `𝔓 ∈ (S ∖ S_l)(K_S)`, and
  then `𝔓` is unique; (b) `χ_l|_{H₀} = χ_{H₀}` for some open `H₀ ≤ H`. Proof: (a)⇒(b): pass to an open
  subgroup of `G_{K,S}` in which `H` is an `l`-Sylow subgroup of the decomposition group. There
  Frobenius acts on inertia by the cyclotomic character. Uniqueness is §8.1. (b)⇒(a), following
  Ivanov: pass to `K` totally imaginary (Lemma 3.4). Over every open `U ⊇ H₀`, `Ш² = 0` makes
  `H²(U, μ_{l^∞})` inject into the sum of the local terms. In the colimit (by the compactness
  argument of §1.2(ii), which does not use `(⋄_p)`, with `μ_{l^∞}` in place of `ℤ/p`),
  `H²(H₀, μ_{l^∞}) ≅ ℚ_l/ℤ_l` embeds into `∏_{𝔮} H²(D_𝔔(K_S/M), μ_{l^∞})`, where `M = K_S^{H₀}`
  and `χ_l = χ_{H₀}` is used. So some local term at a prime `𝔭` of `M` is nonzero.
  Counting coranks in the surjection of the first item, over finite extensions `M'` of `M` inside
  `K_S^{H'}` for open `H' ≤ H₀`, shows that `𝔭` does not split in `K_S/M`. So `H₀ ≤ D_𝔓`, and
  Lemma 3.4 gives (a).
- (Rem. 3.6) The same equivalence holds for closed `H ≤ G_{K,S}` isomorphic to the absolute Galois
  group of an `l`-adic field, with `χ_H` its cyclotomic character (determined by the group,
  DecompositionGroupsOfNumberFields §4.2) and (a) read with `𝔓 ∈ S_l(K_S)`. A prime not over `l`
  is excluded because its decomposition group has `l`-Sylow subgroups of rank `≤ 2` (§8.2). The
  maximal such `H` are exactly the `D_𝔓`, `𝔓 ∈ S_l(K_S)`, which are full by §6.1; uniqueness of `𝔓`
  is §8.2(ii).

*Needs:* §§0.2, 0.4, 1.2, 6.1, 8.1–8.2; ArithmeticGaloisDuality §R02.4.3;
DecompositionGroupsOfNumberFields §§2.1, 4.2.

**Check.** `K = ℚ(μ_3)`, `l = 3`, `S` all primes. For `𝔓` over `7`, a `3`-Sylow subgroup `H` of `D_𝔓`
is `ℤ_3(1) ⋊ ⟨Frob⟩` with `χ_H(Frob) = 7 = χ_3(Frob)` and both trivial on inertia, so (b) holds with
`H₀ = H`, as (a)⇒(b) says. For `𝔓` over `3`, `D_𝔓 ≅ G_{ℚ_3(μ_3)}` contains no subgroup of
`3`-decomposition type (§0.4), in accordance with Lemma 3.4.

### 8.4 The decomposition groups from `(G_{K,S}, w)`

[Shimizu 2022, Prop. 2.1, second and third assertions, with Ivanov 2014, §3.4, (ii)⇒(i) and
Rem. 1.2.] Let `#P_S ≥ 2` and `l ∈ P_S`.

**Theorem (transport form).** For `i = 1, 2` let `K_i`, `S_i` satisfy these hypotheses with the same
`l`, and `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}` with `σ(Ker(G_{K₁,S₁} ↠ Γ_{K₁,0})) = Ker(G_{K₂,S₂} ↠ Γ_{K₂,0})`
and `w_{K₂} ∘ σ̄ = w_{K₁}`. Then there is a unique bijection `σ_* : S₁(K_{1,S₁}) → S₂(K_{2,S₂})` with
`σ(D_𝔓) = D_{σ_*𝔓}`, and it is `σ`-equivariant. If both `S_i` satisfy `(⋆_l)`, the hypothesis on `σ`
holds automatically (§7.6).

Proof. For open `U₀ ≤ G_{K,S}`, put `χ_{U₀}^{naive} = w ∘ (U₀ → Γ_{K,0})`. If
`U₀ ≤ Gal(K_S/K(μ_{l̃}))`, this is `χ_l|_{U₀}`. Shimizu's footnote 3 points out that Ivanov's
algorithm needs such a `U₀` and that, for infinite `S`, no group-theoretic choice of one is known.
So run Ivanov's algorithm with `χ_{U₀}^{naive}` for every `U₀`, and let `Dec_{U₀}` be its output, or
`∅` where a step fails:

- `Syl_l(U)` for open `U ≤ U₀`: the maximal closed subgroups of `U` of `l`-decomposition type
  satisfying §8.3(b) with `χ_{U₀}^{naive}` for `χ_l`. When `U₀ ≤ Gal(K_S/K(μ_{l̃}))`, the fixed fields
  contain `μ_{l̃}` and are totally imaginary, as §8.3 requires.
- Its classes modulo `U`-conjugacy, giving `(S ∖ S_l)(K_S^U)`, by the argument of §1.4(b)–(c) with
  §8.1 in place of §1.1.
- The maximal subgroups as in §8.3 (Rem. 3.6) for `S_l(K_S^U)`.
- The projective system of `G_{K,S}`-sets and its stabilizers (§1.4(c); Ivanov 2014, Rem. 1.2).

When `U₀ ≤ Gal(K_S/K(μ_{l̃}))`, `Dec_{U₀}` is the set of all `D_𝔓`, `𝔓 ∈ S(K_S)`, by §§8.1–8.3.
Choose `U₀` such that `Dec_{U₀'} = Dec_{U₀}` for every open `U₀' ≤ U₀`; `Gal(K_S/K(μ_{l̃}))` is such a
`U₀`, and for any such `U₀` the value is the true set, since `U₀` has an open subgroup inside
`Gal(K_S/K(μ_{l̃}))`. Every step is preserved by `σ`, and §8.2(ii) gives the bijection and its
uniqueness.

Shimizu's own same-fibre step is [Ivanov 2014, Lemma 3.9], the kernel of restriction on
`H²(U, ℤ/l)`. It holds once `#S(U) ≥ 3`, but is not needed here, as Sylow conjugacy does the same
work.

*Needs:* §§1.4, 7.6, 8.1–8.3; ArithmeticGaloisDuality §R02.7.1.

**Check.** `S` all primes of `K`: `σ_*` is the bijection of DecompositionGroupsOfNumberFields §4.1 for
`Ω = K̄`, by the uniqueness in both.

## Layer 9: Shimizu's theorems

### 9.1 The local correspondence

[Shimizu 2022, Thm. 2.6 without its totally-real clause, and Rem. 2.7.] For `i = 1, 2` let `S_i` be a
set of primes of `K_i` with `#P_{S_i} ≥ 2`, and let `l ∈ P_{S₁} ∩ P_{S₂}` be such that both `S_i`
satisfy `(⋆_l)`. For `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}`, the local correspondence between `S₁` and `S₂`
(§2.1) holds. For every open `U₁`, it holds for `σ|_{U₁}` between `S₁(L₁)` and `S₂(L₂)`.

Proof. §§7.6 and 8.4 give `σ_*`. §8.2(ii) gives distinct decomposition groups. At level `L_i`,
`P_{S_i(L_i)} = P_{S_i}`, so §8.2(ii) holds over `L_i`, and with §2.1 it gives the restriction.

Shimizu's totally-real clause makes the correspondence good between `T₁` and `T₂` when
`T_i = T_{i,0}(K_i)` for a set `T_{i,0}` of primes of a totally real subfield `K_{i,0}` of `K_i`,
using [Shimizu 2022, Prop. 2.2] over totally real fields. For `K_{i,0} ≠ ℚ` it is not a target
(Scope). For `K_{i,0} = ℚ`, `T_{i,0}(K_i) ⊆ S_i` says `T_{i,0} ⊆ P_{S_i}`, and §9.2 gives goodness
above `P_{S_i}`, which suffices for §§9.3–9.6.

*Needs:* §§2.1, 7.6, 8.2, 8.4.

**Check.** `S_i` all primes of `K_i`: `σ_*` is the bijection of DecompositionGroupsOfNumberFields
§4.1, and the restriction to `U₁` is that bijection for `σ|_{U₁}`.

### 9.2 Degrees and split primes, with fullness derived

[Shimizu 2022, Lemma 2.3 and Prop. 2.8.]

- (Lemma 2.3) Let `κ_i` be a `p_i`-adic field for `i = 1, 2`, `Ω₁/κ₁` Galois, and
  `α : Gal(Ω₁/κ₁) ≅ G_{κ₂}`. Then `p₁ = p₂`, the residue degrees agree, `α` maps Frobenius lifts onto
  Frobenius lifts, and `[κ₁ : ℚ_p] ≥ [κ₂ : ℚ_p]`.
- (Prop. 2.8) For `i = 1, 2` let `T_i ⊆ S_i` with `#P_{T_i} ≥ 2`, and let the local correspondence
  between `T₁` and `T₂` hold for `σ`. Then `[K₁ : ℚ] = [K₂ : ℚ]`, `P_{T₁} = P_{T₂}`,
  `P_{T₁} ∩ cs(K₁/ℚ) = P_{T₂} ∩ cs(K₂/ℚ)`, and the good local correspondence between `P_{T₁}(K₁)` and
  `P_{T₂}(K₂)` holds, with full decomposition groups on both sides.

Proof. Lemma 2.3:

1. By local reciprocity (ClassFieldTheory Layer 7), `G_κ^{ab} ≅ (κ^×)^∧`, so the residue
   characteristic of `κ` is the unique `l` with `G_κ ↠ ℤ_l²`. As `G_{κ₂}` is a quotient of `G_{κ₁}`,
   `p₁ = p₂ = p`.
2. For odd `l ≠ p`, an `l`-Sylow subgroup of `G_{κ₁}` maps onto one of `G_{κ₂}`; both are of
   `l`-decomposition type (§0.3(a)), so the map is injective (§0.2(v)). For `l = 2 ≠ p`, a
   `2`-Sylow subgroup of `G_{κ₁'}`, `κ₁'` the unramified quadratic extension, is of
   `2`-decomposition type (§8.1). Its image has index at most `2` in a `2`-Sylow subgroup of
   `G_{κ₂}`, so it contains `⟨x²⟩ ⋊ ⟨y²⟩`, again of `2`-decomposition type, and the same argument
   applies.
3. So the kernel `N` of `G_{κ₁} ↠ G_{κ₂}` meets the odd Sylow subgroups trivially and the `2`-Sylow
   subgroups in a group of order at most `2`, trivial since `G_{κ₁}` is torsion-free. So `N` is
   pro-`p` and lies in the wild inertia, the maximal normal pro-`p` subgroup [NSW, Cor. 7.5.7].
4. The tame quotients are therefore isomorphic. They determine the residue cardinality and the
   Frobenius lifts [Shimizu 2022, proof of Lemma 2.3] (Tau Ceti `TauCeti.tameQuotientEquiv`).
5. Inflation `H¹(G_{κ₂}, ℤ/p^n) ↪ H¹(G_{κ₁}, ℤ/p^n)`, with
   `#H¹(G_κ, ℤ/p^n) = #Hom((κ^×)^∧, ℤ/p^n) = p^{n([κ:ℚ_p]+1)} #μ_{p^n}(κ)`, gives the degree
   inequality as `n → ∞`.

Prop. 2.8: by §6.1 the decomposition groups at `P_{T_i}(K_{i,S_i})` are full. For `ℓ₁ ∈ P_{T₁}` and
`𝔭₁ | ℓ₁`, Lemma 2.3 for `σ⁻¹ : D_{σ_*𝔭₁} ≅ D_{𝔭₁}`, whose target is full, shows that `σ_*𝔭₁` lies
over `ℓ₁` and that `[K_{1,𝔭₁} : ℚ_{ℓ₁}] ≤ [K_{2,σ_*𝔭₁} : ℚ_{ℓ₁}]`. Summing as in §2.3 gives
`[K₁ : ℚ] ≤ [K₂ : ℚ]`; with the symmetric inequality, equality forces every prime of `K₂` above
`ℓ₁` into `T₂`, so `P_{T₁} = P_{T₂}` and `σ_{*,K₁}` maps `P_{T₁}(K₁)` onto `P_{T₂}(K₂)`. Both sides
are now full there, and §§2.2–2.3 for `P_{T_i}(K_i)` give goodness and the equality of split
primes.

*Needs:* §§0.2–0.3, 2.2–2.3, 6.1, 8.1; ClassFieldTheory Layer 7; Tau Ceti
`TauCeti.tameQuotientEquiv`.

**Check.** For `Ω₁ = κ̄₁`, Lemma 2.3 applies to `α` and to `α⁻¹`, and gives `[κ₁ : ℚ_p] = [κ₂ : ℚ_p]`,
as DecompositionGroupsOfNumberFields §4.2 does for isomorphisms of full local Galois groups.

### 9.3 Theorem B

[Shimizu 2022, Thm. 5.1.] For `i = 1, 2` let `K_i` be a number field, `S_i` a set of primes of `K_i`,
and `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}`. Assume: (a) `#P_{S_i} ≥ 2` for `i = 1, 2`; (b) for one `i`,
`δ_sup(P_{S_i} ∩ cs(K_i/ℚ)) > 0`; (c) for that `i`, some `l ∈ P_{S₁} ∩ P_{S₂}` has `S_{3−i}`
satisfying `(⋆_l)`. Then `K₁ ≅ K₂`.

Proof, with `i = 1`.

1. By StableSetsOfPrimes §0.3, `δ_sup(S₁) ≥ [K₁ : ℚ] δ_sup(P_{S₁} ∩ cs(K₁/ℚ)) > 0`, so `S₁`
   satisfies `(⋆_l)` (§7.7).
2. §9.1 gives the local correspondence between `S₁` and `S₂` at every level, and §9.2 gives
   `P_{S₁} = P_{S₂}`.
3. Step 2 of §5.1 applies verbatim and gives `L₁, L₁', E₁` and their images `L₂, L₂', E₂`; it needs
   only that `P_{S₁}` is infinite with `δ_sup(P_{S₁} ∩ cs(K₁/ℚ)) > 0`.
4. Apply §9.2 to `σ|_{Gal(K_{1,S₁}/E₁)}`, with `T_i = S_i(E_i)` and `P_{S_i(E_i)} = P_{S_i}`. It gives
   `P_{S₁} ∩ cs(E₁/ℚ) = P_{S₂} ∩ cs(E₂/ℚ)` and the good local correspondence between `P_{S₁}(E₁)` and
   `P_{S₂}(E₂)`, with full decomposition groups.
5. Steps 3 and 4 of §5.1 apply from there verbatim, with §4.1 for `T_i = P_{S_i}(E_i)`.

*Lean:* `nonempty_ringEquiv_of_continuousMulEquiv_of_starCondition`, with (b) and (c) for `i = 1`;
the case `i = 2` is it applied to `σ.symm`.

*Needs:* §§4.1–4.3, 5.1, 7.7, 9.1–9.2; StableSetsOfPrimes §0.3.

**Checks.**

- Theorem A's sets satisfy (a)–(c) for both `i`: (a) and (b) by §2.4, and (c) by §7.7, as
  `δ_sup(S_i) > 0`.
- For `K₁ = ℚ`, `S₁ = cs(ℚ(i)/ℚ)`, `K₂ = ℚ(i)` and `S₂` the primes above `S₁` (§5.1, Checks), (a)–(c)
  hold, so the theorem shows `G_{K₁,S₁} ≇ G_{K₂,S₂}`, as §2.3 does.

### 9.4 The symmetric form

[Shimizu 2022, Cor. 5.2.] If `P_{S₁} ∩ P_{S₂} ≠ ∅` and `δ_sup(P_{S_i} ∩ cs(K_i/ℚ)) > 0` for both `i`,
then `G_{K₁,S₁} ≅ G_{K₂,S₂}` implies `K₁ ≅ K₂`.

Proof. Positive upper density makes `P_{S_i}` infinite, which gives (a). By StableSetsOfPrimes §0.3
and §7.7, `S₂` satisfies `(⋆_l)` for every `l ∈ P_{S₁} ∩ P_{S₂}`, which gives (c). Then §9.3 applies.

*Lean:* `ratPrimesBelow` (`P_S`), `splitRatPrimes` (`cs(K/ℚ)`) and
`nonempty_ringEquiv_of_continuousMulEquiv_of_ratPrimesBelow`.

*Needs:* §§7.7, 9.3; StableSetsOfPrimes §0.3.

**Checks.**

- `K₁ = ℚ` and `S₁` the primes `≡ 2 mod 3`: `P_{S₁} = S₁` has density `1/2`, so §9.4 applies to
  `(ℚ, S₁)` and every `(K₂, S₂)` with `P_{S₁} ∩ P_{S₂} ≠ ∅` and
  `δ_sup(P_{S₂} ∩ cs(K₂/ℚ)) > 0`. Theorem A does not apply to `(ℚ, S₁)`: for every finite Galois
  `M/ℚ`, `cs(M/ℚ) ∖ S₁ ⊇ cs(M(√−3)/ℚ)`, which has positive density.
- Theorem A's hypothesis gives §9.4's by §2.4, so §9.4 contains Theorem A, with a different proof of
  the local correspondence.

### 9.5 Densities

[Shimizu 2022, Def. 4.4, Lemmas 4.5–4.6, Thm. 5.8.] For a set `S` of primes of `K`, `S^s` is the set
of primes of `S` of local degree one over `ℚ`, and `S^{s,ff} = P_{S^s}(K)`. Write `K̃` for the Galois
closure of `K` in `ℚ̄`.

- (Lemma 4.5) `δ_sup(S) ≤ 1 − 1/[K̃ : ℚ] + δ_sup(S^{s,ff})/[K : ℚ]`, and the same for `δ_inf`.
- (Lemma 4.6) If `T ⊆ S` and `S` has a Dirichlet density, then `δ_sup(S ∖ T) + δ_inf(T) = δ(S)`.
- (Thm. 5.8) If `δ_sup(S₁) + δ_inf(S₂) > 2 − 1/[K̃₁K̃₂ : ℚ]`, then `G_{K₁,S₁} ≅ G_{K₂,S₂}` implies
  `K₁ ≅ K₂`.

Proof.

- *Lemma 4.5.* Let `n = [K : ℚ]` and `C = cs(K̃/ℚ)`, of density `1/[K̃ : ℚ]` (Tau Ceti
  `NumberField.Chebotarev.hasDirichletDensity_splitCompletely`), so that `C(K)` has density
  `n/[K̃ : ℚ]` (StableSetsOfPrimes §0.3). The primes of `S` outside `C(K)` contribute at most
  `1 − n/[K̃ : ℚ]`. Bound the rest for each `s > 1` before taking limits. Let `f(s)` and `g(s)` be
  the normalized prime sums over `P_{S^s} ⊆ C` and over `C ∖ P_{S^s}`; the normalizing sums of `ℚ`
  and of `K` have ratio tending to `1`, which does not affect the limits. Above each rational prime of
  `P_{S^s}` all `n` primes lie in `S`, and above each one of `C ∖ P_{S^s}` at most `n − 1` do, all of
  norm `ℓ`. So the primes of `S` inside `C(K)` contribute at most
  `n f(s) + (n − 1) g(s) = f(s) + (n − 1)(f(s) + g(s))`, and `f(s) + g(s) → 1/[K̃ : ℚ]`. Taking
  `lim sup` gives `δ_sup(P_{S^s}) + (n − 1)/[K̃ : ℚ]`, and `δ_sup(S^{s,ff}) = n δ_sup(P_{S^s})`; with
  the first term this is the bound. For `δ_inf` take `lim inf` instead, the other terms converging.
  The upper densities of the two pieces cannot be added: the piece above `C ∖ P_{S^s}` is large
  exactly where `f(s)` is small.
- *Lemma 4.6.* Along any sequence `s_n → 1⁺` realizing `δ_inf(T)`, the normalized sums over `T` and
  over `S ∖ T` add up to those over `S`, which converge to `δ(S)`.
- *Thm. 5.8.* By StableSetsOfPrimes §0.3 and Lemma 4.5,
  `δ_sup(P_{S₁^s}) + δ_inf(P_{S₂^s}) > 1/[K̃₁ : ℚ] + 1/[K̃₂ : ℚ] − 1/[K̃₁K̃₂ : ℚ]`, where
  `P_{S_i^s} = P_{S_i} ∩ cs(K_i/ℚ) ⊆ cs(K̃_i/ℚ)`. Lemma 4.6, for
  `T = P_{S₂^s} ⊆ cs(K̃₁/ℚ) ∪ cs(K̃₂/ℚ)` (of density `1/[K̃₁ : ℚ] + 1/[K̃₂ : ℚ] − 1/[K̃₁K̃₂ : ℚ]`),
  shows that `P_{S₁^s} ⊄ (cs(K̃₁/ℚ) ∪ cs(K̃₂/ℚ)) ∖ P_{S₂^s}`. So `P_{S₁} ∩ P_{S₂} ≠ ∅`. With
  `δ_sup(P_{S₁^s}) ≤ 1/[K̃₁ : ℚ]` and `δ_inf(P_{S₂^s}) ≤ 1/[K̃₂ : ℚ]`, the inequality also gives
  `δ_sup(P_{S₁^s}) > 0` and `δ_inf(P_{S₂^s}) > 0`, and §9.4 applies.

*Lean:* `nonempty_ringEquiv_of_continuousMulEquiv_of_density` (Thm. 5.8), with `K̃₁K̃₂` the join of
the normal closures `IntermediateField.normalClosure ℚ K_i (AlgebraicClosure ℚ)`, and the inequality
stated as: some lower density bound `b` of `S₂` has `2 − 1/[K̃₁K̃₂ : ℚ] − b` not an upper density
bound of `S₁`.

*Needs:* §9.4; StableSetsOfPrimes §0.3; Tau Ceti
`NumberField.Chebotarev.hasDirichletDensity_splitCompletely`,
`TauCeti.hasDirichletDensity_higherDegreePrimes`; Mathlib `HasDirichletDensity`,
`IntermediateField.normalClosure`.

**Checks.**

- `S_i` all primes: `δ_sup(S₁) + δ_inf(S₂) = 2`, so the hypothesis holds for all `K₁, K₂`; this is
  NeukirchUchida's theorem again.
- `K₁ = ℚ`, `S₁ = cs(ℚ(i)/ℚ)`, `K₂ = ℚ(i)`, `S₂` the primes above `S₁` (§5.1, Checks): the left side
  is `1/2 + 1 = 3/2`, which equals `2 − 1/[ℚ(i) : ℚ]`. So the strict inequality fails, as it must,
  since `ℚ ≇ ℚ(i)`.

### 9.6 Totally real subfields equal to `ℚ`

[Shimizu 2022, Thms. 5.5 and 5.7 and Cor. 5.6, with `K_{i,0} = ℚ`.] For `i = 1, 2` let `K_i` be a
number field, `S_i` a set of primes of `K_i`, and `σ : G_{K₁,S₁} ≃ₜ* G_{K₂,S₂}`. Assume (a)
`#P_{S_i} ≥ 2` for `i = 1, 2`, and, for one `i`, a set `T₀` of rational primes with `T₀(K_i) ⊆ S_i`
and (c) some `l ∈ P_{S₁} ∩ P_{S₂}` with `S_{3−i}` satisfying `(⋆_l)`. Then `K₁ ≅ K₂` if any one of
the following holds:

- (Thm. 5.5) `δ_sup(T₀(K̃₁K̃₂)) > 0`, and `K_j` has a complex place for one `j`;
- (Cor. 5.6) `δ_sup(T₀(K_i)) > 0`, `K₁/ℚ` and `K₂/ℚ` are Galois, and `K_j` is totally imaginary for
  one `j`;
- (Thm. 5.7) `δ_sup(T₀(K_i)) > 1/2`, and `K₁/ℚ` and `K₂/ℚ` are Galois.

Proof. All primes of `K_i` above `T₀` lie in `S_i`, so `T₀ ⊆ P_{S_i}`. Let `N` be `K̃₁K̃₂` in the
first case and `K_i` in the other two; it is Galois over `ℚ`, and in each case
`δ_sup(T₀(N)) > 0`. The primes of `N` of degree at least `2` over `ℚ` have density `0`
(Tau Ceti `TauCeti.hasDirichletDensity_higherDegreePrimes`), and those of degree one lie over
`cs(N/ℚ)`, so `δ_sup(T₀(N)) = [N : ℚ] δ_sup(T₀ ∩ cs(N/ℚ))` by StableSetsOfPrimes §0.3. As
`cs(N/ℚ) ⊆ cs(K_i/ℚ)`, `δ_sup(P_{S_i} ∩ cs(K_i/ℚ)) ≥ δ_sup(T₀ ∩ cs(N/ℚ)) > 0`, which is (b) of
§9.3. Its (a) and (c) are those assumed, so §9.3 gives `K₁ ≅ K₂`. The conditions on complex places, the
total imaginarity in Cor. 5.6, and the Galois condition on `K_{3−i}` are not used; that `K_i/ℚ` is
Galois is used, for `N = K_i`. Shimizu proves these theorems through the totally-real clause
of his Thm. 2.6 and, for Thm. 5.7, his Prop. 4.3 (§2.5); for `K_{i,0} = ℚ` their hypotheses already
contain those of Thm. 5.1.

*Lean:* `primesAboveRat` (`T₀(K)`), and
`nonempty_ringEquiv_of_continuousMulEquiv_of_compositum_of_isComplex` (Thm. 5.5),
`nonempty_ringEquiv_of_continuousMulEquiv_of_isGalois_of_isTotallyComplex` (Cor. 5.6) and
`nonempty_ringEquiv_of_continuousMulEquiv_of_isGalois` (Thm. 5.7), each for `i = 1`; the case
`i = 2` is each applied to `σ.symm`. In Thm. 5.5, `K̃₁K̃₂` is the join of the
`IntermediateField.normalClosure`s in `AlgebraicClosure ℚ`.

*Needs:* §9.3; StableSetsOfPrimes §0.3; Tau Ceti `TauCeti.hasDirichletDensity_higherDegreePrimes`.

**Check.** The reduction uses `K_{i,0} = ℚ`. For `K₁ = K_{1,0} = ℚ(√2)` and `T_{1,0}` one of the two
primes above each rational prime `≡ ±1 mod 8`, `T_{1,0}` has density `1/2` as a set of primes of
`ℚ(√2)`, but contains no whole fibre, so `P_{T_{1,0}} = ∅`; fullness at `T_{1,0}` is then the
totally real case of [Shimizu 2022, Prop. 2.2], which is not planned here (Scope).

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
  Theorem A (Layer 5);
- full decomposition groups above two rational primes in `S`, as a consequence of the supplier's
  theorem over `ℚ` (Layer 6);
- Shimizu's recovery of the cyclotomic `ℤ_l`-extension and its character from `G_{K,S}`, with the
  inertia modules of NSW Thm. 11.3.5 and Riemann's existence theorem [NSW, Thm. 10.5.1], both for
  possibly infinite `S` (Layer 7);
- Ivanov's recognition of decomposition groups from the cyclotomic character, for possibly infinite
  `S` (Layer 8);
- Shimizu's local correspondence, Thm. 5.1, Cor. 5.2 and Thm. 5.8, and his Thms. 5.5 and 5.7 and
  Cor. 5.6 when the totally real subfield `K_{i,0}` is `ℚ` (Layer 9).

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
- **Full local Galois groups in `G_{ℚ,S}`** for `S` containing two primes [Chenevier–Clozel 2009,
  Thm. 5.1], with the automorphic input behind it:
  SelfDualAutomorphicRepresentationsWithPrescribedRamification §7.5.
- **Fullness over totally real fields** [Chenevier–Clozel 2009, Rem. 5.3(i)], in the form
  [Shimizu 2022, Prop. 2.2], and what rests on it: the totally-real clause of [Shimizu 2022,
  Thm. 2.6], and [Shimizu 2022, Thms. 5.5 and 5.7, Cor. 5.6] when the totally real subfield
  `K_{i,0}` is not `ℚ`. Their proofs then need fullness at primes of `S` not above `P_S`, coming
  from `K_{i,0}`; the supplier plans only the case over `ℚ`, and §9.6 treats `K_{i,0} = ℚ`. Not
  targets here.
- **Results assuming the Leopoldt conjecture** [Shimizu 2022, Rems. 5.4 and 5.9; Ivanov 2014,
  Prop. 1.3 and Cor. 1.4], and the converse direction of [Shimizu 2022, Lemma 1.2] for infinite `S`
  (§7.1): not targets.
- The anabelian theorem for `Spec 𝓞_{K,S}` with `S` stable of small density [Ivanov 2017, Thm. 4.1]
  together with Prop. 3.9 and Lemma 3.10 there, the other equivalences of [Ivanov 2014, Thm. 1.1],
  the functorial form of Theorem A [Shimizu 2023], the pro-`𝒞` theorems [Shimizu 2023+], and the
  étale and hyperbolic-curve variants [Ivanov 2016, §6; Shimizu–Yamaguchi 2025+]: not targets here.
- **Poitou–Tate duality and Neumann's theorem** for possibly infinite `S`: ArithmeticGaloisDuality
  §§R02.4.3, R02.7.2. **The modules `X_S` and weak Leopoldt**: IntegralIwasawaTheory §§2.3, 2.4a,
  2.6. **Iwasawa modules**: PadicMeasuresIwasawaAlgebras §§4.2–4.3, 5.2.

## Exact supplier contracts

### From SelfDualAutomorphicRepresentationsWithPrescribedRamification

- §7.5: for every set `S` of rational primes containing `p` and some `ℓ ≠ p`,
  `GaloisRep.decompositionGroup ℚ Q ⊓ Gal(ℚ̄/ℚ_S) = ⊥` for every `Q` above `p`
  (`decompositionGroup_inf_fixingSubgroup_maxUnramifiedOutside_eq_bot`) [Chenevier–Clozel 2009,
  Thm. 5.1]. Used in §6.1 only.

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
- §3.1 (Check of §0.3), §4.1 (Checks of §§1.5, 8.4, 9.1), §4.2: invariants of
  `α : G_κ ≃ₜ* G_{κ'}`, including Frobenius lifts and the cyclotomic character (§8.3).

### From ArithmeticGaloisRepresentations

- §2.1: decomposition and inertia groups of `G_K`, places and maximal ideals of `K̄`.
- §5.9: positive upper density of `{v : ρ(Frob_v) ∈ C}` forces `μ(C) > 0` for `C` closed, `ρ`
  unramified outside a finite set (§§4.1, 7.7).

### From ArithmeticGaloisDuality

- §R02.3.1: `K_S`, `G_{K,S}` for possibly infinite `S`; §R02.7.1: the profinite spaces of primes of
  `K_S` and its subextensions.
- §R02.4.3: Poitou–Tate duality and the nine-term sequence for possibly infinite `S` and finite `M`
  of order invertible in `R_{K,S}` (§8.3); §R02.4.4: finiteness of `H^i(G_{K,S}, ℤ/l)` for finite
  `S` (§7.1).
- §R02.7.2: Neumann's theorem, the local degrees of `p`-`S_p`-closed fields, and inflation from
  maximal pro-`p` quotients [NSW, Thm. 10.4.2, Cors. 10.4.4, 10.4.8] (§§7.1, 7.8).

### From IntegralIwasawaTheory

- §2.2: the Leopoldt defect `leopoldtDefect`; §2.7a: the maximal multivariate `ℤ_p`-extension, of
  rank `r₂ + 1 + δ`, containing every `ℤ_p`-extension, unramified outside `p`.
- §2.3: `pRamifiedModule E S = 𝔛_S(E)`, the module `X_S` of Layer 7.
- §2.4a: `procyclicHochschildSerre` and `procyclicCompactHomologyComparison`, used for the homology
  sequences of §7.1.
- §2.6: `weakLeopoldt_iff`, the equivalence of bounded Leopoldt defects with the vanishing of
  `H²(H_S, D_p)` for finite `S`, and `cyclotomic_weakLeopoldt` [NSW, Thms. 10.3.22 and 10.3.25].
  Layer 7 uses them together for the cyclotomic `ℤ_p`-extension `K_{∞,0}` only, in the direction
  from bounded defects to vanishing.

### From PadicMeasuresIwasawaAlgebras

- §4.2: the structure theorem for finitely generated `Λ`-modules; §4.3: Weierstrass preparation and
  the division lemma in `O⟦T⟧`; §5.2: topological Nakayama (§§7.1–7.5).

### From ClassFieldTheory

- Layer 7: the local Artin map `κ^× → G_κ^{ab}` (§§7.8, 9.2); Layer 13, §13.1: the Hilbert class
  field and the principal ideal theorem `isPrincipal_map_hilbertClassField` (§8.1), and ray class
  fields (§7.8).

### From ProfiniteProPGroups, LocalGaloisGroups and ProfiniteCohomology

- ProfiniteProPGroups Layer 2 (existence and conjugacy of Sylow subgroups), Layer 7 (`IsDemushkin`,
  open subgroups), Layer 9 (`isDemushkin_marked_of_q_ne_two`).
- LocalGaloisGroups Layers 1, 2 and 4: `H²(G_κ, 𝔽_p)`, inflation from `G_κ(p)`, the free/Demushkin
  dichotomy for `G_κ(p)`.
- ProfiniteCohomology Layers 5 and 11: inflation–restriction, the five-term sequence (§5.5, used
  in §7.1) and cohomological dimension.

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

[Ivanov 2014] was read in arXiv:1309.2801v1, and every statement of it used here was checked against
that version. §0.2 proves Lemma 2.2 from the presentation, §0.4 gives a proof of Lemma 3.2, §1.4(b)
replaces the same-fibre criterion of Lemma 3.9 by Sylow conjugacy, and §2.1 obtains distinct
decomposition groups at every level from §1.1; §§8.1–8.4 follow Ivanov's Lemma 2.3, Prop. 2.4,
Cors. 2.6–2.7, Lemma 3.4, Prop. 3.5, Rem. 3.6 and §3.4 for possibly infinite `S`. Ivanov states
Def. 2.1 and Lemma 2.2 for every `p`, but at `p = 2` they need Demushkin invariant `q ≠ 2` (§0.2,
Checks; §8.1).

[Shimizu 2022] was read in the published version. Three departures from it are made. The converse
direction of its Lemma 1.2, for infinite `S`, would give the weak Leopoldt conjecture for every
`ℤ_l`-extension (§7.1), so Layer 7 replaces weak Leopoldt in Props. 1.1 and 1.15 and Lemma 1.3 by
the finite generation of the kernel of `J → X_S`. Its Lemma 2.3 is proved with the `2`-Sylow case
treated separately (§9.2). Its Thms. 5.5 and 5.7 and Cor. 5.6 with `K_{i,0} = ℚ` are reduced to its
Thm. 5.1 (§9.6) instead of following its proofs. [Chenevier–Clozel 2009] was read in arXiv:0706.3336v2 for Thm. 5.1 and
Rem. 5.3, which the supplier owns.

## References

- [Ivanov 2016] A. Ivanov, *Stable sets of primes in number fields*, Algebra Number Theory **10**
  (2016), no. 1, 1–36 — Lemma 2.7, Thm. 5.1(A), Prop. 5.13(ii).
- [Ivanov 2017] A. Ivanov, *On a generalization of the Neukirch–Uchida theorem*, Mosc. Math. J.
  **17** (2017), no. 3, 371–383 — Def. 2.1, Thm. 2.2, Prop. 2.3, §3 (Def. 3.1, Lemmas 3.2–3.4,
  Thm. 3.5, Cor. 3.6, Rem. 3.7, Def. 3.8, Rem. 3.11).
- [Ivanov 2014] A. Ivanov, *On some anabelian properties of arithmetic curves*, Manuscripta Math.
  **144** (2014), 545–564; read in arXiv:1309.2801v1 — Thm. 1.1, Rem. 1.2, Prop. 1.3, Cor. 1.4,
  Def. 2.1, Lemma 2.2, Lemma 2.3, Prop. 2.4, Thm. 2.5, Cors. 2.6–2.7, Lemmas 3.2–3.4, Prop. 3.5,
  Rem. 3.6, Lemma 3.9, §3.4.
- [Ivanov 2013] A. Ivanov, *Arithmetic and anabelian theorems for stable sets in number fields*,
  Ph.D. thesis, Universität Heidelberg, 2013 — Lemma 2.13, cited by [Shimizu 2023+]. **Not read.**
- [Shimizu 2022] R. Shimizu, *The Neukirch–Uchida theorem with restricted ramification*, J. reine
  angew. Math. **785** (2022), 187–217 — Notation, Props. 2.1–2.2, Lemmas 2.3–2.4, Def. 2.5,
  Thm. 2.6, Rem. 2.7, Prop. 2.8, §1 (Props. 1.1, 1.10–1.11, 1.15, 1.20, Lemmas 1.2–1.3, 1.5–1.7,
  1.14, 1.17, Defs. 1.4, 1.9, 1.12, 1.16, Thm. 1.18, Rems. 1.8, 1.13, 1.19), §3 (Lemmas 3.1–3.2,
  Prop. 3.3, Lemma 3.4, Props. 3.5–3.6), Lemmas 4.1–4.2, Prop. 4.3, Def. 4.4, Lemmas 4.5–4.6,
  Thm. 5.1 and its proof, Cor. 5.2, Rem. 5.4, Thms. 5.5, 5.7, 5.8, Cor. 5.6, Rem. 5.9.
- [Shimizu 2023+] R. Shimizu, *The pro-`𝒞` anabelian geometry of number fields*, arXiv:2303.02931v1
  — Def. 2.2, Lemma 2.3, proofs of Prop. 2.10, Thm. 2.11 and Lemma 2.14.
- [Shimizu 2023] R. Shimizu, *Isomorphisms of Galois groups of number fields with restricted
  ramification*, Math. Nachr. **296** (2023), 3026–3033. **Not read**; cited for scope only.
- [Shimizu–Yamaguchi 2025+] R. Shimizu, N. Yamaguchi, *Étale fundamental groups of smooth arithmetic
  surfaces and the Grothendieck conjecture*, arXiv:2511.06725; cited for scope only.
- [Chenevier–Clozel 2009] G. Chenevier, L. Clozel, *Corps de nombres peu ramifiés et formes
  automorphes autoduales*, J. Amer. Math. Soc. **22** (2009), 467–519; read in arXiv:0706.3336v2 —
  Thm. 5.1, Rem. 5.3(i)–(iii). Thm. 5.1 is owned by
  SelfDualAutomorphicRepresentationsWithPrescribedRamification (§7.5); Rem. 5.3(i) over totally real
  fields other than `ℚ` is a target of neither roadmap (Scope).
- [Saïdi–Tamagawa 2019] M. Saïdi, A. Tamagawa, *The `m`-step solvable anabelian geometry of number
  fields*, arXiv:1909.08829 — Lemma 4.3, cited by [Shimizu 2022, Lemma 1.6]. **Not read**; §7.3
  proves the lemma directly.
- [NSW] J. Neukirch, A. Schmidt, K. Wingberg, *Cohomology of Number Fields*, 2nd ed., Grundlehren
  323, Springer, 2008 — Prop. 1.6.7; Thm. 3.7.4, Prop. 3.7.6, Def. 3.9.9, Thm. 3.9.11;
  Props. 7.5.2, 7.5.9, Cor. 7.5.7; Prop. 9.2.1; Cor. 10.3.7, Cor. 10.3.11, Prop. 10.3.20,
  Def. 10.3.21, Thms. 10.3.22, 10.3.25; §10.5, Cor. 10.5.4; Prop. 11.3.1, Thm. 11.3.5.
- [Labute 1967] J. Labute, *Classification of Demushkin groups*, Canad. J. Math. **19** (1967),
  106–132 — Thm. 1.
- [Serre 1968] J.-P. Serre, *Abelian `ℓ`-adic representations and elliptic curves*, Benjamin, 1968,
  Ch. I, §2.2, Cor. 2 — the Chebotarev theorem used in [Shimizu 2022, Prop. 3.3], supplied here by
  ArithmeticGaloisRepresentations §5.9.
