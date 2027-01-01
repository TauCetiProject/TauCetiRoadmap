# Roadmap: local conditions on Galois parameters for L-algebraic representations

**Summary.** Let G be a connected reductive group over a number field F, let π be an L-algebraic automorphic representation of G, and let p be a prime. Fix a field isomorphism ι from ℂ to ℚ̄_p. In [Conjecture 3.2.1 (arXiv:1009.0785)](https://arxiv.org/abs/1009.0785), Buzzard and Gee predict that there is a continuous Galois representation `ρ : Gal(F̄/F) → ᴸG(ℚ̄_p)` associated to π. Its composite with the projection to `Gal(F̄/F)` must be the identity. This roadmap defines the three local conditions that ρ must satisfy in terms of π. At almost every finite place v away from p, the restriction of ρ to the local Weil group must agree up to dual-group conjugacy with the unramified parameter of π_v transported by ι. At every place above p, ρ must be de Rham. Each labelled Hodge–Tate cocharacter of ρ must agree with the corresponding infinitesimal character of π at infinity under the identification given by the dual root datum. At each real place v, the Langlands parameter of π_v determines the conjugacy class of the image under ρ of complex conjugation at v.

We give tests for all three conditions. The finite test uses sums over cosets and one geometric Frobenius. The real test uses membership in an explicit real packet followed by evaluation on the diagonal of the complexified Deligne torus. The p-adic test equates two cocharacter classes in the connected dual group. We also give an equivalent test on the labelled Hodge–Tate spaces. The later comparison targets prove the equivalences with the corresponding intrinsic descriptions and the invariance of these tests under changes of choices. The existence of a global parameter satisfying them is a conjecture outside this roadmap.

ReductiveGroupsPartII supplies based root data, the pinned dual and its Galois action. AutomorphicFormsOnReductiveGroups supplies the representation spaces and the infinitesimal character. SmoothRepresentationsOfLocalGroups supplies the level Hecke action and normalized Satake theory. LanglandsParametersAndPacketsDictionary supplies parameters over the Galois and Weil groups and the real-parameter involution. PadicPeriodRings supplies the completed coefficient fields and period rings.

Layer 1 fixes the groups, local restrictions and labels. Layer 2 presents the input representations with their local factors. Layers 3, 4 and 5 construct the good finite, real and p-adic tests independently. Layer 6 assembles the local predicates. Layer 7 proves the comparisons with the intrinsic constructions.

## Conventions

Write `Γ_K` for the absolute Galois group. For each number field `F` choose an algebraic closure `F̄`. Use actual connected reductive `G/F` without quasi-splitness at the bad places or infinity. Use the full real point groups with maximal compact subgroups including their component groups. All automorphic and Harish-Chandra modules are complex. Right translation is `R(g)f(x) = f(xg)`. Parabolic induction is normalized by the positive square root of the modulus. The Harish-Chandra isomorphism uses the linear Weyl action with the half-sum already incorporated in the infinitesimal parameter.

Fix an embedding `a : ℚ̄ → ℂ`, a prime `p`, and an abstract field isomorphism `ι : ℂ ≃ ℚ̄_p`. Write `a_p = ι ∘ a`. Transport points of the dual group using this coefficient convention. No continuity of `ι` is assumed. Local reciprocity sends a uniformizer to geometric Frobenius.

**Hodge–Tate weights.** We give the p-adic cyclotomic character `χ_cyc` weight **+1**, following [BG, §2.4] and Tau Ceti’s p-adic Hodge theory. Thus `ℚ_p(r)` has weight `r`, and the multiplicity of weight `m` in a de Rham representation is the dimension of `gr^(−m) D_dR`. The comparison in [BG, corrected Remark 3.2.3] reads `[μ_j] = [λ_σ]` after the transport of §1.3. To compare with [Shin, Remark 3.1.3], negate the weights, or equivalently precompose the cocharacter with inversion. This change of notation leaves the representation and Frobenius convention unchanged.

## Layer 1: L-groups, localizations and labels

### 1.1 Pinned data and sections

For `G` as above take a pinned split connected reductive dual with a specified identification of its based root datum with the dual of the absolute based root datum of `G`. Use the Galois action induced from `G` under that identification and the pinning, factoring through a finite quotient. A presentation can carry these choices with proofs of the identification and compatibility. In particular the action is determined on the pinning and based root datum. Use the supplied integral model after base change for the canonical construction.

For every coefficient field `R` under consideration use `Ĝ(R) ⋊ Γ_F` with the pinned action. Expose representatives of the supplied continuous Galois parameters at `R = ℚ̄_p` with `pr ∘ ρ = id`, and the quotient by conjugation by `Ĝ(R)`. Relate a representative to the continuous crossed cocycle `g ↦ ρ(g).left`. Identify its topology using the point topology on `Ĝ(R)` and the profinite topology on `Γ_F`. Prove that gauge change agrees with conjugation by `(h,1)`. Include projection to every finite Galois form through which the action factors. [BG, §2.1.]

*Needs:* ReductiveGroups §7.2. ReductiveGroupsPartII §§RG2.5.1, RG2.5.2. LanglandsParametersAndPacketsDictionary §3.3. Tau Ceti `TauCeti.CrossedCocycle.semidirectHomEquiv` and `TauCeti.CrossedCocycle.continuousSubMulAction`.

**Checks.** On split GLₙ the first coordinate is an ordinary representation. For a quadratic norm-one torus the nontrivial component acts by inversion. Arbitrary homomorphisms with nonidentity projection fail the section law.

### 1.2 Restriction to a place

For a place `v` and an embedding `e_v : F̄ → F̄_v` over the completion map, construct `d_v : Γ_{F_v} → Γ_F`. Include the real and complex cases. Identify the local based root datum of `G_v` with the restriction of the global datum by base changing a geometric Borel pair. Prove equivariance and independence of the Borel pair under the canonical based identifications. Construct the local L-group homomorphism over `d_v`, identify the local point group with the pullback, and restrict a representative `ρ` to a section `ρ_v` there. Prove compatibility with coefficient change, with conjugation and with projection to a finite form. For a real place the image of the nontrivial element under `d_v` must satisfy the existing predicate for complex conjugation at `v`.

Prove the formula for replacement of `e_v` by `e_v ∘ γ`, `γ ∈ Γ_F`. Transport the root data by the same change. The decomposition map becomes `γ⁻¹ d_v(·) γ`, and the comparison of sections uses `ρ(γ)` and the pinned action of `γ`. After transporting the pinned identification the residual conjugation is by an element of the dual group.

*Needs:* §1.1. ArithmeticGaloisRepresentations §§2.1, 4.1. ReductiveGroupsPartII §§RG2.5.1, RG2.5.2. LanglandsParametersAndPacketsDictionary §§0.1, 0.3.

**Check.** For `G = Res_{E/F} 𝔾_m` and `E/F` quadratic the action swaps two coordinates at an inert prime and fixes both at a split prime.

### 1.3 Archimedean and p-adic labels

For every field isomorphism `b : F̄ ≃ ℚ̄`, use `a ∘ b` and `a_p ∘ b` to construct a place `w | ∞`, a place `v | p`, and maps
`e_w : F̄ → F̄_w`, `σ : F̄_w ≃ ℂ`, `e_v : F̄ → F̄_v`, `j : F̄_v ≃ ℚ̄_p`
with `σ ∘ e_w = a ∘ b` and `j ∘ e_v = a_p ∘ b`. The two local isomorphisms are continuous in the induced local topologies. Construct these diagrams by completion and extension to algebraic closures, giving existence and the change-of-choice formula. Use the embeddings belonging to the label. An independently preselected prolongation to `F̄` need not be the prolongation induced by `b`.

Identify the Weyl orbits of geometric weights at the two places via the absolute character lattice over `F̄`. Construct the map from the archimedean quotient back to this absolute quotient and then out to the p-adic quotient, as in the corrected [BG, Remark 3.2.3]. Use the dual root datum to identify the latter with conjugacy classes of dual cocharacters. Establish transport under change of compatible diagrams.

*Needs:* §§1.1, 1.2. ReductiveGroups §§4.3, 7.1, 7.2. PadicPeriodRings §2.1.

**Check.** A complex place has two embeddings. The two induced labels can have distinct weights even when the underlying infinite place is the same.

## Layer 2: automorphic representations with local factors

### 2.1 The factored presentation

Construct the presentation used in [BG, §3.1]. Take a family of actual irreducible admissible Harish-Chandra modules at the infinite places and smooth irreducible admissible representations at the finite places. Outside a finite set take nonzero spherical reference vectors for the compact subgroups of an adelic integral model. Form its restricted tensor product with the finite tensor product of the infinite factors. Construct the `(𝔤,K_∞) × G(𝔸_f)` action by finite-stage formulas and prove compatibility with the transition maps. Require the resulting module to be an irreducible admissible subquotient of the space of automorphic forms using the supplied occurrence predicate. Include the module isomorphism when a separate global carrier is used.

Construct restriction to each given factor, the map forgetting the presentation, and transport under local isomorphisms carrying the reference lines to one another almost everywhere. Prove invariance of occurrence under such transport and rescaling, using the chosen scalars to construct the isomorphism. No square-integrability, cuspidality, regularity or unitarity condition is imposed.

*Needs:* AutomorphicFormsOnReductiveGroups §§2.1, 3.2, 3.4. AdelicAlgebraicGroups §§1.1, 3.1. SmoothRepresentationsOfLocalGroups §SR.0.4. ArithmeticLocallySymmetricSpaces §ALS.F.6.

**Check.** The constant functions give a factored occurrence of the trivial representation. The full archimedean group need not preserve the space of compact-finite vectors.

### 2.2 L-algebraicity and the integral weight class

Apply the local predicate `IsLAlgebraic` to every infinite factor. For each embedding of the algebraic closure of the completion into ℂ, expose the infinitesimal weight class of the factor as a Weyl orbit in the complexification of the character lattice. For a complex place use both direct summands of the complexified real Lie algebra. For integral parameters produce the unique orbit in the actual character lattice mapping to this orbit. Prove independence under isomorphism and change of geometric torus and positive system. Expose the individual classes for later transport in §5.2. [BG, §2.3 and Definition 3.1.1.]

*Needs:* §2.1. AutomorphicFormsOnReductiveGroups §§2.2, 5.1. ReductiveGroups §§4.3, 7.1, 7.2.

**Checks.** The trivial module of real GL₂ has infinitesimal parameter `(1/2,−1/2)` up to permutation and fails the test. Its twist by `|det|^(1/2)` passes. The trivial and sign characters of real GL₁ both have weight zero.

## Layer 3: the unramified test

### 3.1 A spherical character on double cosets

Let `k = F_v` be nonarchimedean. Say that the local pair is unramified if the group is quasi-split and splits over a finite unramified extension, and the representation has nonzero fixed vectors under a hyperspecial subgroup. Take such a subgroup `K` from a reductive integral model. Take a rational Borel pair `B = TN` compatible with `K`, so that `G(k) = B(k)K`, and work with the abstract dual torus points `T̂(ℂ) = Hom(X_*(T), ℂˣ)` given by the cocharacter lattice. The identification with the torus of a pinned dual group first enters §3.2.

For `b ∈ B(k)` let `ν(b) ∈ X_*(T)^{Γ_k}` be given by pairing with every geometric character of `T` and taking the normalized valuation of that character on the torus projection of `b` over an unramified splitting field. A uniformizer has valuation +1. For `t ∈ T̂(ℂ)` put
`f_t(bk₀) = δ_B(b)^(1/2) · ν(b)(t)` for `k₀ ∈ K`,
using `X_*(T) = X^*(T̂)` and `δ_B(b) = |det(Ad(b) on Lie N)|_k`. Prove independence of the splitting extension and of the Iwasawa decomposition. Both characters of `B(k)` here are trivial on the compact intersection with `K`.

Define the normalized Satake relation between the local representation and `t` by requiring, for every `g ∈ G(k)` and every `u ∈ π_v^K`,

```text
∑_{xK ∈ KgK/K} π_v(x) u = (∑_{xK ∈ KgK/K} f_t(x)) u.
```

Prove finiteness and independence of coset representatives, the equivalence to equality on the level Hecke algebra with volume of `K` equal to one, and invariance under representation isomorphism. The nonzero fixed-space requirement is essential. Retain the choice of good data in this relation. The orbit classification is a separate comparison in §7.2. [BG, §2.2.]

*Needs:* §2.1. SmoothRepresentationsOfLocalGroups §§SR.0.4, SR.1.2. ReductiveGroupsPartII §§RG2.1.1, RG2.3.1, RG2.4.4. AdelicAlgebraicGroups §2.2.

**Checks.** A character of `GL₁(k)` gives `t = π_v(ϖ)`. For split GL₂ and `diag(ϖ,1)` compute the scalar `√q · (t₁ + t₂)` using the upper triangular Borel. The trivial representation gives `q + 1` at the unordered pair `q^(1/2), q^(−1/2)`.

### 3.2 Matching the entire unramified Weil homomorphism

Use the Borel pair to identify this dual torus with the pinned dual torus of §1.1. For a good finite place away from p define matching by existence of the data of §3.1 satisfying its relation and the following two requirements.

- The dual coordinate of `ρ_v` on inertia is trivial.
- For a lift `Φ` of **geometric** Frobenius, one element of `Ĝ(ℚ̄_p)` conjugates `ρ_v(Φ)` to `(ι(t), Φ)` in the local Galois-form L-group.

Give the equivalent formulation on the full local Weil group. Use the map `n : W_k → ℤ` which is +1 on geometric Frobenius, the negative of an arithmetic degree. In the unramified quotient take `(t, Fr_geom)^n(w)` and pair its dual coordinate with the **actual** Galois image of `w` to obtain `r_t(w)`. Prove multiplicativity because inertia acts trivially on the dual group. Changing coefficients by `ι` gives a continuous map in this case since the first coordinate factors through the discrete degree. No general continuous change of coefficients along `ι` is available.

Show that the conditions are independent of the lift and equivalent to the existence of a single dual element conjugating `ρ_v|W_k` to `ι(r_t)` on all of `W_k`. Use the inertia kernel and the cyclic quotient. Include invariance under twisted torus conjugation, conjugating `ρ`, and simultaneous change of the localization data. Do not pass to a semisimplification. [BG, §§2.2, 3.2 and Remark 3.2.5.]

*Needs:* §§1.2, 3.1. ArithmeticGaloisRepresentations §2.9. LanglandsParametersAndPacketsDictionary §§0.1, 0.3.

**Checks.** An unramified split torus gives equality on geometric Frobenius. A ramified character agreeing there fails the inertia test. For an unramified quadratic norm-one torus, conjugating the Frobenius element by a dual point changes its coordinate by a square.

## Layer 4: the real test

### 4.1 The relative discrete series relation

Work with a real connected reductive group `M`, including its full group of real points. Take an L-algebraic real parameter for `M` in the sense of LanglandsParametersAndPacketsDictionary §3.4. Require its image in the Galois-form L-group to be contained in no proper L-Levi. Write `r(j) = (u,c)`, with `c` complex conjugation. Define a relation with an irreducible admissible module `D` by these conditions.

- `D` is essentially square-integrable modulo the split centre. Allow a positive real character twist and use a unitary realization of the twisted module.
- Its infinitesimal character is the orbit of the first exponent of `r|ℂˣ` under the dual root-datum identification, using the chosen complex embedding.
- For every real cocharacter `a : 𝔾_m → Z(M)°`, the action of `a(−1)` is the scalar `â(u)`, where `â` is the corresponding Galois-invariant algebraic character of `M̂`. This character exists since the central cocharacter pairs trivially with the roots. The central element has finite order and acts through the full maximal compact subgroup.

Prove that these tests match the infinitesimal and radical characters in [AV, Proposition 4.6 and Definition 6.6]. The radical is the connected centre. Its character on the real identity component is fixed by its differential. Its components are represented by signs from the maximal real split subtorus. Compute each sign by pushing the parameter to the split GL₁ L-group along `â` and using the image of `j` in the abelianization. Prove invariance under dual conjugation and module isomorphism.

*Needs:* AutomorphicFormsOnReductiveGroups §§2.2, 2.4. ReductiveGroups §§4.3, 7.2. LanglandsParametersAndPacketsDictionary §§2.1, 3.1, 3.4.

**Check.** For real GL₁ the trivial character and the sign character have the same infinitesimal character but opposite values at `−1`. Only the second has `u = −1`.

### 4.2 Packet membership and complex conjugation

Give the following explicit relation between an L-algebraic real parameter `φ` of `G_v` and the infinite factor `π_v`. Use [AV, Definitions 4.10 and 6.15, (6.12) and Lemmas 6.13–6.14].

1. Choose an algebraic torus of the dual group maximal among the tori centralizing `r_φ(W_ℝ)`. Centralize this torus in the Galois-form L-group. This gives a Levi `dM` through which `r_φ` factors discretely. Use simultaneous commutation with the image as the defining predicate on tori.
2. Conjugate this pair into standard position for the Levi. Take a real parabolic Levi `M` in the given real form of `G_v` of the corresponding geometric type. Use the standard L-group identification induced by conjugacy of the Levis and the based data as in [AV, Lemma 6.14], sending the pinned lift of `c` to the pinned lift of `c`. Require this identification explicitly. If no compatible real Levi exists the relation is empty.
3. Take a module `D` satisfying §4.1 for the resulting parameter of `M`. Choose a real parabolic `P = MN` with the real part of its inducing exponent in the closed positive chamber. Explicitly, restrict the differential of the radical character to the split component of `M`, extend by zero on the complementary Cartan directions, and require nonnegative real pairing with the coroots for `Lie N`. Require `π_v` to be an irreducible **quotient** of the normalized induction of `D` from `P`, allowing `P = G_v`.

Use existential quantification over the indicated witnesses. Define real matching by the existence of such a parameter for `π_v` with `ρ_v(c)` conjugate by a dual point to `ι(α_φ)`, where `α_φ` is the involution of LanglandsParametersAndPacketsDictionary §3.4 in the original ambient L-group. Prove invariance under change of representatives, base change to the chosen coefficient field and simultaneous transport of the real localization. This relation uses neither a choice function for the archimedean correspondence nor a free packet predicate.

*Needs:* §§1.2, 2.2, 4.1. LanglandsParametersAndPacketsDictionary §§2.1, 2.2, 2.3, 2.4, 3.1, 3.4. AutomorphicFormsOnReductiveGroups §§2.3, 2.4. ReductiveGroupsPartII §RG2.5.2.

**Checks.** In the relative discrete series case use `P = G_v`. For the real GL₂ character `|det|^(1/2)`, the normalized induction with inducing characters `|·|, 1` has this character as a quotient. The involution has dual eigenvalues `−1, 1`. The real test is absent for complex places.

## Layer 5: the test at p

### 5.1 Finite forms and the de Rham condition

Let `k = F_v` for `v | p`, write `C_k` for the completed algebraic closure, and localize the section as in §1.2. For a finite Galois splitting extension `k′/k`, project to the algebraic group
`H = Ĝ ⋊ Gal(k′/k)`
over `ℚ̄_p`. Realize the finite group as a constant group scheme. Construct the multiplication on the finite disjoint union and prove `H° = Ĝ`.

Use test data consisting of such an extension, a faithful algebraic representation given by a closed immersion `s : H → GL_n`, and a finite coefficient field `E ⊂ ℚ̄_p` over which this data is defined and in which all entries of the composite lie. Write `V = Eⁿ` with this continuous linear action of `Γ_k`. Construct such data by linearity of affine algebraic groups, descent of finite presentations and the compact-image coefficient theorem. In particular the representation may be tested after restricting scalars from E to `ℚ_p`.

Require that `B_dR(C_k) ⊗_{ℚ_p} V` have a basis over the period field consisting of fixed vectors for the diagonal semilinear action. Give the equivalent fixed-span test. For a regular period ring, identify the fixed-basis condition with surjectivity of the comparison map. Use the canonical period ring and action. Prove invariance under change of basis and enlargement of the coefficient field. [BG, §2.4.]

*Needs:* §1.2. ArithmeticGaloisRepresentations §1.5. PadicPeriodRings §§2.1, 3.1. ReductiveGroupsPartII §RG2.5.2. Tau Ceti `TauCeti.AffineGroupSchemeCat.exists_isClosedImmersion_generalLinear` and `Representation.periodComparison_surjective_iff_exists_basis`.

**Checks.** The trivial representation has a fixed basis. If the splitting group acts nontrivially on the dual group, retaining just the first coordinate need not give a linear representation of `Γ_k`.

### 5.2 Equality of the labelled cocharacter classes

At each place `v | p`, require that `ρ_v` be de Rham and that for **every** label inducing `v` the Hodge–Tate cocharacter of `ρ_v` and the infinitesimal character of `π_w` give the same conjugacy class of cocharacters of the connected dual group.

```text
[μ_j] = [λ_σ]  up to Ĝ(C_k)-conjugacy.
```

Use the compatible diagrams of §1.3 for the label `b`. They determine the embeddings `j` and `σ` and the prolongation used to form `ρ_v`. Transport the integral class `λ_σ` of §2.2 from the infinite place through the absolute character lattice to the place above p. Read it as a dual cocharacter class by the dual root datum. Use `i : ℚ̄_p → C_k`, the inverse of `j` followed by completion, for extension of scalars. [BG, §2.4 and corrected Remark 3.2.3.]

**The Hodge–Tate cocharacter of the section.** For test data as in §5.1, define what it means for an algebraic cocharacter `μ_j : 𝔾_m → Ĝ` over `C_k` to be the Hodge–Tate cocharacter of `ρ_v` at `j`. This definition uses only the Galois representation and the label. Use the projection
`q_i : C_k ⊗_{ℚ_p} V → C_k ⊗_{E,i} V`.
For every integer `m`, form the subspace

```text
D_m(i) = span over C_k of
  {q_i(x) | x ∈ C_k ⊗_{ℚ_p} V,  γx = χ_cyc(γ)^m x for every γ ∈ Γ_k}.
```

The action is diagonal on `C_k ⊗_{ℚ_p} V`. Take the eigencondition **before** projection. The group need not preserve the factor defined by `i|E`. The exponent is `m` because `C_k(m)` has weight `m`. Equivalently, take invariants after twisting by `−m`.

Require the weight-`m` space of `s ∘ μ_j` to be `D_m(i)` for every `m`. Prove that these spaces give a full grading when such a cocharacter exists. Prove uniqueness of the cocharacter itself for fixed test data, using faithfulness of `s`. In the matching predicate, require for each label the existence of compatible diagrams, test data satisfying the de Rham condition and a Hodge–Tate cocharacter satisfying the displayed class equality. This formulation makes existence part of the assertion even before the general construction of the cocharacter.

**Equivalent test on graded spaces.** Choose a representative `λ` of the transported class `λ_σ`. Prove that the cocharacter condition for fixed data is equivalent to the existence of a **single** `h ∈ Ĝ(C_k)` such that for every integer `m`,

```text
D_m(i) = {x ∈ C_k ⊗_{E,i} V |
          s(h λ(t) h⁻¹) x = t^m x for every t ∈ C_kˣ}.
```

All algebraic maps here are base changed via `i`. Prove invariance under change of representative in the dual Weyl orbit, simultaneous transport of the diagrams and change of basis. Replacing `j` by `j ∘ γ` replaces the class by the inverse Galois translate, as in [BG, Lemma 2.4.1]. Prove that every place over p admits labels and that one can equivalently use any fixed compatible diagrams with the corresponding transport of the labels.

In the Lean docstrings for the labelled subspaces, the Hodge–Tate cocharacter and the matching predicate, state `HT(χ_cyc) = +1` and give both the eigencondition and the filtration index `−m`. Distinguish weight `m` from the twist `−m` used to take invariants.

*Needs:* §§1.3, 2.2, 5.1. PadicPeriodRings §2.1. ArithmeticGaloisRepresentations §1.2.

**Checks.**

- On `ℂ_p(r)` the weight-`m` eigencondition has a nonzero solution exactly when `m = r`. On `ℤ_p(1)` the multiplicity at filtration index `−m` is one for `m = 1` and zero otherwise.
- For the adelic norm on `GL₁`, the infinitesimal character is `1`. The cyclotomic character gives `q⁻¹` on geometric Frobenius away from p, as required by §3.2. At p its line has weight `+1` and filtration jump `−1`, so `μ_j(t) = t`. The inverse norm has weight `−1` and cocharacter `t ↦ t⁻¹`.
- In a split diagonal two-torus, the two cocharacters `(t,1)` and `(1,t)` have identical multisets of weights in the standard faithful representation. Only one gives a prescribed ordered pair of distinct weight lines. Conjugacy in the torus preserves those lines.
- For a quadratic norm-one torus the nontrivial component exchanges a cocharacter with its negative. Check the effect on the two labels.

## Layer 6: global use of the tests

### 6.1 Local compatibility of a section with an automorphic representation

For the factored representation of §2.1, a proof of its L-algebraicity, coefficient data and a continuous Galois section, expose the following three predicates separately.

- The match of §3.2 holds at cofinitely many finite places away from p.
- The match of §5.2 holds at **every** place over p.
- The match of §4.2 holds at **every** real place.

Define their conjunction and prove that the first condition is equivalent to the existence of a finite exceptional set of places containing all infinite places, all places over p and all ramified places of the representation, with the unramified match everywhere outside that set. A positive match supplies good data. Conversely one can enlarge the exceptional set by any finite set. Prove that changing representatives of the global section or the factored module preserves each condition. Prove compatibility with changing all auxiliary closure choices by transport. State no global existence assertion in this development.

*Needs:* §§3.2, 4.2, 5.2.

**Checks.** Adding an exceptional finite place over p does not discharge its p-adic condition. A real place imposes a condition even though it belongs to every exceptional set. There is no crystalline requirement and no condition at an exceptional finite place away from p.

## Layer 7: comparisons with canonical constructions

### 7.1 Independence of the presentation of an automorphic representation

Prove that every irreducible admissible automorphic subquotient has a factored presentation and that the local isomorphism classes are independent of the presentation. Deduce that the algebraicity condition, the integral classes, and the three tests descend to the corresponding isomorphism classes. Use this result to compare the presentation with the canonical local factors from Flath factorization.

*Needs:* §6.1. AutomorphicFormsOnReductiveGroups §3.5.

**Check.** Multiplying infinitely many spherical reference vectors by nonzero scalars preserves all the local conditions.

### 7.2 Comparison with normalized Satake

Identify the eigenvalue of §3.1 with evaluation of the normalized Satake transform on the complex relative dual torus, via restriction to `X_*(T)^{Γ_k}`. Track the positive square root of `q` and the pseudoroot converting twisted Weyl action to ordinary Weyl action. Prove existence of a lift to the absolute dual torus, identify its ambiguity with the kernel of restriction and relate this to twisted Frobenius conjugacy. Prove that the `Ĝ`-conjugacy class of `r_t` is the unramified class of [BG, §2.2], independent of all allowed choices of lifts, Borel pair and spherical hyperspecial subgroup. Include the spherical-line theorem and the resulting equivalence between §3.2 and comparison with the unramified parameter.

*Needs:* §3.2. SmoothRepresentationsOfLocalGroups §§SR.3.1, SR.4.1, SR.4.2.

**Check.** Twisting by an unramified power of a rational character changes the parameter by the corresponding central element evaluated at `q^(−s)` on geometric Frobenius.

### 7.3 Comparison with real packets

Identify the packet relation in §4.2 with the construction of [AV, §§4 and 6]. Prove the reduction to split central signs, conjugacy of maximal centralizing tori in the centralizer of the parameter, standardization of the resulting Levi, and independence of the parabolic and Levi choices. Use the relative discrete series classification for the initial packets and the quotient construction for the general case. Deduce equivalence of the real test with the prescribed involution for a representation with its Langlands parameter. For real GLₙ prove agreement with the explicit correspondence of AutomorphicFormsOnReductiveGroups §2.5. A classification of all complex packets or a parametrization of individual members by component groups is outside the target.

*Needs:* §4.2. AutomorphicFormsOnReductiveGroups §§2.4, 2.5. LanglandsParametersAndPacketsDictionary §§2.1, 2.2, 3.1.

**Check.** The split GL₁ characters `1`, `sgn`, and `|·|` have respective dual involution coordinates `1, −1, −1`.

### 7.4 Construction of the Hodge–Tate cocharacter by Sen theory

Compare the fixed-basis test with de Rham admissibility by the period comparison map. Use closure under tensor operations, subquotients and scalar extensions, and generation by a faithful representation and its dual, to prove independence of the faithful representation and coefficient descent. Handle enlargement of the splitting extension by its finite kernel, passing to a common finite extension of the local base and using descent of de Rham admissibility.

Prove the generation assertion for **each** closed immersion `s : H → GL_n` over the coefficient field. The pullback on coordinate rings is surjective. The entries of the standard representation and its dual generate the coordinate ring of `GL_n`, since the inverse determinant is the determinant of the inverse matrix. Thus the coefficients of tensor words in `s` and its dual span the coordinate ring of `H`. Use the matrix coefficient criterion to exhibit every finite-dimensional representation as a subquotient of a finite direct sum of these words. This strengthens the existence of some tensor generator for the purpose of comparing two choices of `s`.

Apply PadicHodgeTheory §4.6 to the rational representation. Its cocharacter `μ_Sen(t) = t^Θ` takes values in the Zariski closure of the image inside the restriction of scalars of the descended finite form. Project `μ_Sen(t)` to the `i|E` factor over `C_k` to obtain a cocharacter in the connected dual group. Prove that its weight-`m` space in the test representation is `D_m(i)` of §5.2. Thus every de Rham section admits the Hodge–Tate cocharacter of §5.2, and uniqueness identifies it with this projection. Identify the class over `ℚ̄_p` via the absolute Weyl quotient. Prove independence of all test data and recover [BG, Lemma 2.4.1 and corrected Remark 3.2.3]. Document in Lean that the cocharacter acts by `t^m` on the Sen eigenspace of eigenvalue `m`.

*Needs:* §5.2. PadicPeriodRings §7.3. PadicHodgeTheory §§3.3, 4.6. Tau Ceti `TauCeti.FGComoduleCat.matrixCoefficientSubmodule_tensorObj` and `TauCeti.FGComoduleCat.matrixCoefficientSubmodule_le_iSup_iff_exists_mono_epi`.

**Check.** For a finite-image representation the cocharacter is trivial. For `ℚ_p ⊕ ℚ_p(1)`, check that `μ_Sen(t) = diag(1,t)` gives `μ_j(t) = diag(1,t)` in the same ordered basis.

## Worked examples

These examples test §6.1. We take the cited constructions of automorphic and Galois representations as inputs. We suppress ι on coefficients. For a trivial pinned action we display the matrix coordinate of the section. At good finite places away from p, inertia has trivial dual coordinate. If the displayed geometric Frobenius matrix is T, the full Weil parameter sends w to `(T^(n(w)), w)`, with w in the second coordinate denoting its Galois image. In the nonsplit case take powers in the semidirect product as in §3.2.

For the real places we use the following calculation. For a discrete series parameter with integral exponents `(a,b)`, its restriction to `ℂˣ` has characters `z^a z̄^b` and `z^b z̄^a`. The matrix J of the Weil lift interchanges the two lines and has square `(−1)^(a+b) I`. Hence `A(i,i) J = i^(a+b) J` is a trace-zero involution, conjugate to `diag(1,−1)`. This calculation also applies to the inner form in the same packet.

### A classical newform over ℚ

Let f be a normalized cuspidal newform of weight k ≥ 2, level N and nebentypus ε. Take Deligne’s representation r with **arithmetic** Frobenius roots α and β at `q ∤ Np`, the roots of `X² − a_q X + ε(q) q^(k−1)`. This is the convention of the [Lean statement in AlgebraicModularFormsAndSerreWeights §6.2](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AlgebraicModularFormsAndSerreWeights/Suggested.lean). Normalize the unitary representation u by the Satake roots `α q^((1−k)/2), β q^((1−k)/2)`. Use

```text
π = u^∨ ⊗ |det|^((k−1)/2),     ρ = r.
```

- The Satake roots become `α⁻¹, β⁻¹`, exactly the geometric Frobenius roots. To conclude §3.2 one needs semisimplicity of Frobenius at all but finitely many good primes. Global semisimplicity in the attachment statement alone does not give this.
- The infinitesimal character is `(k−1,0)`. Use the de Rham comparison for r at p, including when p divides N. The labelled weights are `k−1,0`, so the cocharacter class is represented by `diag(t^(k−1),1)`.
- At infinity `det r(c) = ε(−1)(−1)^(k−1) = −1`. Thus r(c) has the two eigenvalues computed above.

Take [the weight-two newform of level 11](https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/11/2/a/a/). Its character is trivial, so π is `u ⊗ |det|^(1/2)`, the representation at `s = 1/2` in [BG, §3.3]. Here r is the rational p-adic Tate module of the associated elliptic curve. The good roots are distinct by [CE, Theorem 2.1], and the curve gives the de Rham comparison with weights 1 and 0. For `p ≠ 2`, the coefficient `a₂ = −2` gives geometric polynomial `X² + X + 1/2`.

### A nonparallel paritious Hilbert form

Let `F = ℚ(√2)`, `K = ℚ(ζ₈)`, and `τ(ζ₈) = ζ₈³`. Label the complex places of K by 1 and τ as in [B, §2]. Take the character ψ₀ there with infinity types `z/|z|` and 1. With the normalized idèle norm on K put

```text
θ = ψ₀³ (ψ₀ ∘ τ) |·|_K^(3/2).
```

The two infinity types are `z³` and `z² z̄`. Use normalized quadratic automorphic induction of θ to GL₂/F and Galois induction of its p-adic character, with uniformizers going to geometric Frobenius. Since θ differs from its conjugate by the nonidentity element of Gal(K/F), the induction is cuspidal. The Hilbert weights are 4 and 2. The infinitesimal characters are `(3,0)` and `(2,1)`, so no further twist is needed.

- At good split v the matrix is diagonal with the two values of θ on uniformizers above v. At good inert v it is conjugate to `[[0,θ(ϖ_w)],[1,0]]` for the unique w above v. Indeed Frobenius exchanges the lines and its square acts by `θ(ϖ_w)`. This gives the same Weil induction on both sides.
- At every v above p, use the de Rham comparison for algebraic Hecke characters and finite extension descent. After restriction to K the two lines are conjugate. The two labels of F give `diag(t³,1)` and `diag(t²,t)` respectively. For instance, 3 is inert in F, so for `p = 3` both labels occur at one place. Interchanging them would preserve the combined multiset and fail §5.2.
- Both real conjugations exchange the induced lines and square to 1. Each has the required trace-zero class.

For the general Hilbert normalizations see [AutomorphicGaloisRepresentations §§3.10–3.12 and 4.3–4.4](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AutomorphicGaloisRepresentations/README.md#310-the-unrestricted-hilbert-constructor). The induced example gives individual Frobenius matrices, including at inert primes.

### A quaternionic Shimura curve

Over the same F take B ramified at the second real place and the prime above 11. Base change the unitary level-11 representation above to F. It stays cuspidal and is Steinberg up to unramified twist above 11. Take its Jacquet–Langlands transfer U to `Bˣ`. The group over F is an inner form of GL₂ with trivial pinned action. Use `π = U ⊗ |nrd|^(1/2)` and `ρ = r|Γ_F`.

The Shimura curve X for the first real place has reflex field F via that embedding. With sufficiently small level C and a splitting field E of p-adic coefficients, take `Hom_Hecke(U_f^C, H¹_ét(X_F̄,E))`. The cohomological comparison [Car] identifies this two-dimensional space with `ρ^∨`, so dualize it for our normalization. The whole isotypic space also has the factor `U_f^C`. See [HilbertModularVarietiesAndShimuraCurves §§R18.4.24–R18.4.27](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/HilbertModularVarietiesAndShimuraCurves/README.md#r18424-early-quaternionic-jacquetlanglands-bridge).

- Away from the bad primes, local transfer and base change take geometric Frobenius to the residue-degree power of the matrix in the first example. Restriction of r does the same.
- Restriction preserves the de Rham property. At every label the cocharacter is `diag(t,1)`, as predicted by the twisted weight-two packet.
- At the split real place U is discrete series. At the ramified real place it is the trivial representation of the Hamilton quaternions’ multiplicative group. The local transfer puts both in the weight-two packet, with the same twist. At each place `iJ` has eigenvalues 1 and −1, as does the restriction of r on complex conjugation.

### Mixed parity and the rational determinant group

First use `ψ₂ = ψ₀ |·|_K^(1/2)` of [B, §2]. Its induced exponents are `(1,0)` and `(1/2,1/2)`. No common norm twist of the determinant makes both pairs integral. Thus the weight-(2,1) example fails the L-algebraicity hypothesis for GL₂/F. Squaring ψ₂ gives the paritious weights 3 and 1.

Now take `G* = Res_{F/ℚ} GL₂ ×_{Res_{F/ℚ} 𝔾_m} 𝔾_m` using determinant and the diagonal inclusion. Its connected dual is the quotient of `GL₂ × GL₂` by `{(zI,z⁻¹I)}`. Exponent pairs modulo `(u,u;−u,−u)` can be integral even if the original pairs are not. Twisting the induction of ψ₂ by `|det|^(−1/4)` gives `(3/4,−1/4;1/4,1/4)`, the class of `(1,0;0,0)`. This is a CM example, outside the non-CM hypothesis of [DLP, Theorem 3.5].

For the non-CM case take the weight-(4,3) eigenpacket over F of [DLP, §7] with `t = (−7/4,−5/4)`. Apply the `|nrd|^(−1/2)` twist of [DLP, §7.4] and transfer to GL₂. The two exponents at each place now have sum `k_σ + 2t_σ − 3 = −5/2` and difference `k_σ − 1`. Thus

```text
(1/4,−11/4;−1/4,−9/4) ≡ (0,−3;0,−2).
```

Thus each automorphic constituent of the restriction to `G*` has integral infinitesimal character. The finite level divides the prime `(5−3√2)` of norm 7. A CM inducing extension would give a totally odd quadratic character of conductor dividing that prime by the conductor formula for induction. The nontrivial quadratic residue character there is odd on −1, whereas the two real signs have product +1 on −1. With trivial finite part the unit `1+√2` gives a contradiction.

- Take the section over ℚ of [DLP, Theorem 3.5 and Proposition 3.6], constructed by descent from auxiliary quadratic fields. Use the unramified match up to Frobenius semisimplification. [DLP, Theorem 3.2] states its split-place input in terms of conjugacy. The equality of local L-factors in [BR, Theorem 2.6.1(ii)] determines the semisimple classes. To deduce §3.2 from this equality one also needs semisimplicity of Frobenius in the finite form at all but finitely many good primes.
- At split good primes take the image of the two Satake matrices. At inert good primes take the image of `(s_v,1)` with the factor swap. Its square has matrix pair `(s_v,s_v)`. Here `s_v` is the geometric Satake matrix over F. These are classes in the full L-group, as required in §3.2.
- At p one still needs de Rhamness in a faithful test of the finite form and the labelled class of `(0,−3;0,−2)`. The tensor product of the two standard representations, with Gal(F/ℚ) swapping factors, is faithful on the finite form for F/ℚ. Restrict this test to the local finite form at p. Its predicted weights are `0,−2,−3,−5`. Check the actual grading up to **connected** dual conjugacy, keeping the factors in the order specified by each label. A multiset alone loses that order.
- Complex conjugation fixes F. The real calculation predicts the image of `(diag(1,−1),diag(1,−1))`. On the Galois side one needs both projections to PGL₂ to be nontrivial at complex conjugation. Indeed a lift of the involution has scalar squares with product 1. If both factors are nonscalar their eigenvalues are opposite pairs, and the central quotient and conjugation give the predicted class.

Thus to verify §6.1 starting from the section and its local L-factors, check Frobenius semisimplicity at almost all good primes, the labelled de Rham comparison at p and the involution at infinity.

## Scope and ownership

The targets here are the comparisons connecting the input representations to the three local conditions and their invariance. Use the existing groups, actions, period rings, Hecke operators, algebraicity predicates and tensor products in the supplier roadmaps. In particular no second L-group, automorphic-form space or local L-algebraicity predicate is requested. Give the tests first, then prove their comparison with the canonical constructions. Section 6.1 is usable before Layer 7.

Neither the L-arithmeticity predicate nor the conjectural existence of a parameter is needed to define these comparisons. Other normalizations, C-groups, refinements of ramification bounds and the crystalline variant of the conjecture are outside this roadmap.

## Exact supplier contracts

### From Tau Ceti

Use the crossed-cocycle description of sections in §1.1 and the closed embedding and fixed-basis theorems in §5.1. The first sign check in §5.2 uses `TauCeti.padicComplexTateTwistContinuousRep` and `PadicComplex.eq_zero_of_forall_cyclotomicCharacter_zpow_mul_smul_eq`. The second applies `PadicComplex.hasHodgeTateJumps_of_cyclotomic` to `TauCeti.ContinuousRep.cyclotomicLine`. In §7.4 use the finite comodule matrix coefficient lemmas underlying `TauCeti.FGComoduleCat.exists_isTensorGenerator` to treat the specified faithful representation.

### From TauCetiRoadmap.ReductiveGroups

Use §§4.3, 7.1 and 7.2 for characters of tori, conjugacy and based root data. We supply the transport between the particular absolute and local Weyl quotients of the labels.

### From TauCetiRoadmap.ReductiveGroupsPartII

Use §§RG2.1.1, RG2.3.1 and RG2.4.4 for local tori, integral models and Iwasawa decomposition, §§RG2.5.1 and RG2.5.2 for the pinned dual, the L-group, projection to finite forms and standard Levi inclusions.

### From TauCetiRoadmap.AdelicAlgebraicGroups

Use §§1.1, 2.2 and 3.1 for adelic groups, compact levels from models, modulus and Iwasawa data.

### From TauCetiRoadmap.ArithmeticLocallySymmetricSpaces

Use §ALS.F.6 for the automorphic forms and their compatible actions.

### From TauCetiRoadmap.AutomorphicFormsOnReductiveGroups

Use §§2.1, 2.2, 2.3 and 2.4 for Harish-Chandra modules, infinitesimal characters, induction and essentially square-integrable representations. Use §§3.2, 3.4 and 5.1 for occurrence, restricted tensors and local L-algebraicity. The comparisons use §§2.5 and 3.5 for the available archimedean parameters and Flath factorization.

### From TauCetiRoadmap.SmoothRepresentationsOfLocalGroups

Use §§SR.0.4 and SR.1.2 for admissibility and the level Hecke action. The comparison uses §§SR.3.1, SR.4.1 and SR.4.2 for the spherical theory and normalization.

### From TauCetiRoadmap.LanglandsParametersAndPacketsDictionary

Use §§0.1 and 0.3 for local Weil data and L-groups, §§2.1, 2.2, 2.3 and 2.4 for Levi subgroups and relevance, §§3.1 and 3.3 for parameters, and §3.4 for the involution. This roadmap supplies the relation with representations of the real point group.

### From TauCetiRoadmap.ArithmeticGaloisRepresentations

Use §§1.2, 1.5, 2.1, 2.9 and 4.1 for the cyclotomic twist, descent of coefficients, localization, ramification and real complex conjugations.

### From TauCetiRoadmap.PadicPeriodRings

Use §§2.1 and 3.1 for the completed algebraic closure and the de Rham period field with its action. The comparison uses §7.3 for the rational comparison predicate and coefficient independence.

### From TauCetiRoadmap.PadicHodgeTheory

Use §§3.3 and 4.6 in the comparison for Hodge–Tate descent, de Rham stability, and the cocharacter in the Zariski closure of a rational representation. Use the supplied cocharacter `t^Θ` directly in §7.4, with `HT(χ_cyc) = +1`.

## References

- [BG] K. Buzzard and T. Gee, [The conjectural connections between automorphic representations and Galois representations](https://doi.org/10.1017/CBO9781107446335.006), in *Automorphic Forms and Galois Representations*, vol. 1, London Mathematical Society Lecture Note Series 414, Cambridge University Press (2014), 135–187. Section numbers refer to [arXiv:1009.0785v3](https://arxiv.org/abs/1009.0785v3), §§2.1–2.4 and 3.1–3.3. Use the corrected transport of weights in [Remark 3.2.3 of arXiv v3](https://arxiv.org/pdf/1009.0785v3#page=19).
- [B] K. Buzzard, [An example of a non-paritious Hilbert modular form](https://www.ma.imperial.ac.uk/~buzzard/maths/research/notes/non-paritious_hmf_example.pdf#page=3), §2.
- [BR] D. Blasius and J. D. Rogawski, [Motives for Hilbert modular forms](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=80), Invent. Math. 114 (1993), 55–87, Theorem 2.6.1(ii).
- [CE] R. F. Coleman and B. Edixhoven, [On the semi-simplicity of the Uₚ-operator on modular forms](https://arxiv.org/abs/alg-geom/9611013), Theorem 2.1.
- [Car] H. Carayol, [Sur les représentations ℓ-adiques associées aux formes modulaires de Hilbert](https://numdam.org/item/ASENS_1986_4_19_3_409_0/), Ann. Sci. École Norm. Sup. (4) 19 (1986), 409–468, §§0.4–0.5, 2.2–2.3.
- [DLP] L. Dembélé, D. Loeffler and A. Pacetti, [Non-paritious Hilbert modular forms](https://doi.org/10.1007/s00209-019-02229-5), Math. Z. 292 (2019), 361–385. Section numbers follow [arXiv:1612.06625](https://arxiv.org/abs/1612.06625), especially Propositions 2.6 and 2.8, Theorems 3.2 and 3.5, Proposition 3.6 and §7.
- [AV] J. Adams and D. A. Vogan, Jr., [Contragredient representations and characterizing the local Langlands correspondence](https://arxiv.org/abs/1201.0496), §§3, 4 and 6, especially Proposition 4.6 and Definitions 4.10, 6.6 and 6.15.
- [Shin] S. W. Shin, [Weak transfer from classical groups to general linear groups](https://math.berkeley.edu/~swshin/weak_transfer.pdf), §1.4 and [Conjecture 3.1.2 and Remark 3.1.3](https://math.berkeley.edu/~swshin/weak_transfer.pdf#page=22).
