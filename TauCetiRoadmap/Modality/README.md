# Roadmap: Modality of algebraic group actions and families of representations

**Summary.** How many parameters does it take to describe the orbits of an algebraic group? For a nonempty invariant constructible set over an algebraically closed field, group the orbits by dimension. On the part where the orbits have dimension d, subtract d from the dimension of that part. The largest of these differences is the modality. It is zero precisely when there are finitely many orbits.

For SL₃ acting on pairs of vectors in its natural module, independent pairs form one open orbit. Nonzero dependent pairs carry a projective line of orbits. Vinberg’s example has generic orbit codimension zero and modality one. For connected reductive groups acting on irreducible varieties in characteristic zero, Akhiezer identifies the general Borel orbit codimension with the largest group modality among equivariantly birational models. For a torus acting on any irreducible variety, the general orbit codimension equals the modality. Popov classifies the connected affine groups for which this equality always holds.

For a finite connected loopless quiver, Kac’s indecomposables of positive-root dimension α depend on `1 − q(α)` parameters, with one top-dimensional family. Here q is the Tits form. Sum these counts over the canonical decomposition to get the generic orbit codimension. Maximise over all root partitions to get the modality. For a group action over an algebraically closed field, Soibelman’s description recovers modality as the dimension of the inertia stack of the quotient.

For a finite-dimensional algebra over an algebraically closed field, the number of parameters for all n-dimensional modules is upper semicontinuous in the algebra law. Tame families give at most n parameters. A wild embedding of rank c gives at least n² + 1 in dimension cn. The three-loop algebra with radical square zero exhibits the quadratic bound even when the module variety and the group have equal dimension.

The scheme-action library supplies geometric orbits. ReductiveGroups supplies Borel subgroups and highest weights. QuiverRepresentations supplies decompositions and reflections. BiserialAlgebras supplies tame families. VirtualFundamentalClass supplies quotient-stack dimension.

Layers 0–2 define modality, count top-dimensional families and compare parameter spaces. Layer 3 studies generic orbits. Layer 4 constructs the representation varieties used in two directions. Layer 5 treats Kac’s counts and moment maps. Layers 6–7 study families of modules, algebra laws and their local deformations. Layer 8 interprets modality through inertia and applies the result to quiver quotients.

## Conventions

- The ground field 𝕜 is algebraically closed unless specified. A variety is a reduced separated scheme of finite type over 𝕜, possibly reducible. Groups are affine algebraic groups, smooth and of finite type. Actions are algebraic left actions. Only §§3.4–3.5 require characteristic zero. Section 5.1 uses finite fields.
- Use the full schemes for deformation and tangent spaces in §§7.1–7.2. Write X for a variety and also for its classical points when taking orbits. A constructible locus is the trace on X(𝕜) of a constructible subset of the scheme. Its dimension is the Krull dimension of its closure in X. For the empty set use −∞, with −∞ absorbing under addition. Take maxima over nonempty pieces, with the empty maximum equal to −∞.
- Write `X(d)` for the locus of orbit dimension d and `X_s` for the locus of stabiliser dimension s. Write `dim_G Y` for modality, also called the number of parameters. The ambient action matters. Use `gen_G X` for the codimension of a general orbit in irreducible X. A geometric quotient, a rational quotient, an affine invariant-theory quotient `X//G` and a stack `[X/G]` have different roles.
- A quiver arrow i → j acts from the space at i to the space at j. In module language we use left modules and the path product in which the right-hand path is traversed first. All representations under consideration are finite-dimensional. Layer 5 and §8.3 use loopless quivers with arbitrary orientations and parallel arrows. Quivers with relations in §§6.4–6.5 may have loops.

## Layer 0: Constructible sets and geometric orbits

### 0.1 Dimensions of constructible loci

Relate a constructible subset U of the underlying scheme to its trace on closed points. The trace determines U and has the same closure. Prove stability under Boolean operations, images under morphisms of varieties and inverse images. Realise locally closed pieces with their reduced structures. Decompose a constructible set into finitely many disjoint irreducible locally closed pieces. Its dimension is the maximum of their dimensions. Dimension is monotone, takes finite unions to maxima and products to sums.

For a morphism f and a constructible subset C of its source, use Chevalley’s theorem and the fibre dimension theorem on locally closed pieces. In particular, if the nonempty fibres on C all have dimension r, then `dim C = dim f(C) + r`. Include the passage to constructible loci on which the fibre dimension is prescribed. For fibres of a finite presentation morphism use [Stacks, 05F9]. The local dimension on the source and the dimension of the entire fibre on the target are distinct functions.

Sources are [Stacks, 0478, 01TB, 054K, 05F9, 0B2L] and the constructible-set arguments in [CB, §§3–4] and [GN, Appendix A].

*Needs:* Mathlib Jacobson schemes, constructible sets and Chevalley’s theorem; Tau Ceti scheme and fibre dimension; SchemeAndStackFoundations §§0.7, 0.9a.

### 0.2 Orbit and stabiliser strata

For x ∈ X(𝕜), compare the orbit of x on points with the image of the orbit map G → X. The image is locally closed and its classical points are the translates of x. Use the scheme-theoretic stabiliser Gₓ and the dimension identity

    dim G·x + dim Gₓ = dim G.

Prove that the loci `dim Gₓ ≥ s` and `dim G·x ≤ d` are closed. Form the stabiliser over X by pulling back the diagonal along `(g,x) ↦ (gx,x)`. Its fibre at x is Gₓ. Evaluate upper semicontinuity of local fibre dimension along the identity section, using equidimensionality of the group fibres. This argument also handles non-smooth stabilisers in positive characteristic.

The nonempty X(d) and X_s are invariant locally closed sets. They correspond by `d + s = dim G`. Each orbit is closed in its own dimension stratum. See [F, §2.3], [CB, §3] and [Stacks, 03LM, 045X, 02FZ].

*Needs:* §0.1; Tau Ceti geometric orbits, stabilisers and orbit dimension; SchemeAndStackFoundations §0.7.

## Layer 1: Three descriptions of the number of parameters

### 1.1 The orbit and stabiliser formulas

For any G-stable constructible Y ⊆ X define the number by the first formula and prove the second.

    dim_G Y = max_d (dim(Y ∩ X(d)) − d)
            = max_s (dim(Y ∩ X_s) + s − dim G).

For the whole variety, write S for the stabiliser scheme over X from §0.2. Stratifying its projection by fibre dimension gives `dim S = dim G + dim_G X`. For nonempty Y the modality of Y is a nonnegative integer. Prove monotonicity on invariant constructible subsets and the maximum rule for a finite invariant constructible cover. For constant orbit dimension d the answer is `dim Y − d`. Use the same value when an action factors through a surjective homomorphism of algebraic groups, since the orbits agree. See [CB, §3, p. 265], [F, §2.3] and [P21, §3 and Lemma 2].

*Needs:* §§0.1–0.2.

**Check.** The empty locus has value −∞. A single orbit has value zero even when its stabiliser has positive dimension. A trivial action on a nonempty variety has value dim X.

### 1.2 Finiteness and pure strata

For nonempty X prove `dim_G X = 0` if and only if G has finitely many orbits. In this case each nonempty X(d) is pure of dimension d. For connected G use the closedness of the orbits in X(d) and the finiteness of the set of irreducible components. For general G use that every G-orbit is a finite union of G°-orbits of the same dimension.

Sources are [F, Lemma 2.3.1] for connected groups and [P21, §3, (4)–(7)] for passage to G°.

*Needs:* §1.1; ReductiveGroups §3.5.

### 1.3 Rosenlicht partitions and Kac’s definition

Prove Rosenlicht’s theorem for an irreducible G-variety X. On a dense invariant open U construct a geometric quotient `f : U → D` with function field `𝕜(X)ᴳ` and dimension `gen_G X = dim X − max_x dim G·x`. Use `IsGeometricQuotient` of SchemeAndStackFoundations §1.17 for the action groupoid. The invariant surjection f must be universally submersive, `G × U → U ×_D U` must be surjective on underlying points and `O_D → (f_* O_U)ᴳ` must be an isomorphism on the small étale site [Stacks, 04AE].

Starting with the rational quotient separating geometric orbits, shrink D and take its preimage so that f is flat and finitely presented, hence universally open [Stacks, 052A, 01UA]. An invariant regular function descends rationally by the function field equality. Faithful flatness detects its regularity. Pass the equaliser defining invariant sections to étale charts by flat base change [Stacks, 02KH].

For an invariant constructible Y obtain a finite disjoint partition into invariant locally closed Yⱼ carrying geometric quotients `pⱼ : Yⱼ → Dⱼ`. Use Rosenlicht’s theorem for the action on the closures and Noetherian induction, removing intersections of distinct components first. For components permuted by G, take the stabiliser of a representative component and transport its open quotient to the union of the translates. On each quotient, stratify by fibre dimension. Compare Kac’s definition with the stratum formula

    μ(Y) = max_j dim Dⱼ = dim_G Y.

In particular the maximum is independent of the partition. For nonempty Y this proves the finite-orbit criterion on constructible sets, since a zero-dimensional quotient has finitely many classical points. Here μ is Kac’s notation.

Sources are [Ros], [K80, §2.2, p. 71, between Lemmas 2.4 and 2.5], [GN, §2 and Proposition A.2] and [P21, §3, (2)–(4)]. In characteristic zero see also [PV, Theorem 2.3 and its corollary, Theorem 4.4].

*Needs:* §§0.1–0.2, §1.1; Mathlib function fields of integral schemes; ReductiveGroups §3.5; SchemeAndStackFoundations §§0.1, 1.17, 4.12.

### 1.4 Sheets and generic modality

Let G be connected. For disconnected G use G° as in §1.2 [P18, footnote 1]. A family of orbits in X is an irreducible locally closed invariant subset of constant orbit dimension. A sheet is a maximal such family. Prove that the sheets are the irreducible components of the X(d), hence finite in number. They can intersect. The modality is the maximum of `dim F − d` over sheets F ⊆ X(d). Equivalently,

    dim_G X = max_Z trdeg_𝕜 𝕜(Z)ᴳ,

where Z ranges over nonempty irreducible closed invariant subvarieties. Pass between a family and the open locus of maximum orbit dimension in its closure. If X is irreducible this open locus in X is the regular sheet. Call X modality-regular when `dim_G X = gen_G X`.

Include Popov’s finite-cover lemma. If finitely many nonempty invariant subsets Cᵢ cover X, each closure is irreducible and the orbit dimension on Cᵢ is dᵢ, then the answer is the maximum of `dim closure(Cᵢ) − dᵢ`. Use the regular loci of the closures, without assuming the Cᵢ themselves are sheets. See [PV, §§5.2, 6.10] and [P21, §3, Definition 1 and §6, Lemma 2].

*Needs:* §§1.1–1.3.

### 1.5 Counting top-dimensional families

Assume G connected. For an invariant constructible Y let m = dim_G Y. If Y is nonempty, define t_G(Y) by counting pairs (d,C) with C an irreducible component of the closure of Y ∩ X(d) and dim C = m + d. Set t_G(∅) = 0. Only strata attaining m contribute. For X itself, t_G(X) counts sheets attaining the modality.

Compute the same number on a finite disjoint decomposition into irreducible invariant locally closed pieces of constant orbit dimension. Each top component contributes exactly one dense piece. For a partition as in §1.3 count all m-dimensional components of its quotient pieces, with multiplicity across distinct pieces. To see the agreement, stratify the bases by fibre dimension. Over an irreducible base piece of dimension m the orbit fibres are irreducible by connectedness. Exactly one component dominates it after restricting to a dense open, and the remaining pieces have smaller parameter count. Deduce independence under refinement.

For a finite disjoint invariant constructible partition of Y, sum t_G over the parts of maximal modality. In particular, if Y consists of finitely many orbits, t_G(Y) is their number. See [K82, p. 146, (2)–(3)] and [CB10, pp. 1342–1343] for the interpretation and the formula by orbit dimension.

*Needs:* §§0.1–0.2, §§1.1–1.4; Mathlib irreducible components of Noetherian spaces.

**Check.** The group of order two acting transitively on two reduced points has a single orbit with two components. This explains the connectedness hypothesis on the comparison.

## Layer 2: Comparing families of orbits

### 2.1 Slices and products

Prove both comparison lemmas of [CB, Lemmas 4.1–4.2, pp. 266–267].

1. Let H be a closed algebraic subgroup of G. Suppose Z ⊆ Y ⊆ X are constructible, Z is H-stable, Y is G-stable, `G·Z = Y` and every G-orbit in Y meets Z in a finite union of H-orbits. Then `dim_H Z = dim_G Y`. Use the intersection with each orbit, allowing more than one H-orbit.
2. For a finite family of actions Gᵢ on Xᵢ and invariant constructible Yᵢ ⊆ Xᵢ, the modality of the product under the product group is the sum of the individual modalities. Compute on products of the orbit strata.

*Needs:* §§0.1–0.2, §§1.1–1.3; ReductiveGroups §3.1.

**Check.** With H trivial the first formula measures the dimension of a constructible set meeting each orbit in a finite nonempty set. The finiteness condition matters. A whole positive-dimensional orbit as Z would violate the formula.

### 2.2 Dominance and surjectivity

Let G be connected, and let X and Y be irreducible G-varieties. Prove Popov’s comparisons [P21, §6, Lemma 3].

- A dominant equivariant rational map X ⇢ Y gives `gen_G X ≥ gen_G Y`. If dim X = dim Y, there is equality.
- A surjective equivariant morphism X → Y gives `dim_G X ≥ dim_G Y`.

Use the embedding of invariant function fields for dominance. In equal dimensions the map is generically finite, so corresponding general orbits have the same dimension. For the second assertion take a family realising the maximum in Y and a component of its inverse image dominating that family. The hypotheses on the two maps have different roles.

*Needs:* §§1.3–1.4; Mathlib rational maps and function fields.

### 2.3 Parameters of a family given by a morphism

Let h be a morphism T → X of varieties. The source needs no G-action. For a Rosenlicht partition of X as in §1.3 set

    T(i) = {t ∈ T | dim_t h⁻¹(G·h(t)) = i}.

Prove the family formula of [GN, Definitions A.5–A.6 and Proposition A.7], taking the whole source as the open set in that statement.

    max_j dim pⱼ(h(T) ∩ Xⱼ) = max_i (dim T(i) − i).

Here the dimension at t is the local dimension of the orbit preimage. Work on the inverse images of the invariant pieces, and identify the equivalence classes with the fibres of their maps to the quotients. The left side measures the number of parameters of the orbits met by h. When h is the identity it recovers §1.3. This formulation allows a family of matrices to serve as a parameter space even if its image is not invariant.

*Needs:* §§0.1–0.2, §1.3; SchemeAndStackFoundations §0.7.

### 2.4 Upper and lower bounds from parameter spaces

Let Y be a nonempty invariant constructible subset of X. Prove the two estimates used for module varieties in [dP, §8.3.5].

1. If a constructible subset Z of Y meets every orbit of Y, then `dim_G Y ≤ dim Z`. Intersect Z with each quotient piece of §1.3. Its image is the entire quotient, even when some orbit intersections are positive-dimensional.
2. Let f be a morphism from a variety T to X and let Z ⊆ T be constructible with f(Z) ⊆ Y. Suppose every nonempty preimage in Z of a G-orbit has dimension at most d. Then `dim Z − d ≤ dim_G Y`. Restrict to preimages of the quotient pieces and bound the dimensions of the fibres of their maps to the quotients. The image may meet only some orbits in Y.

*Needs:* §§0.1, 1.3, 2.3.

**Check.** A constructible set meeting every orbit in a nonempty finite set gives equality, recovering the trivial-subgroup case of §2.1.

## Layer 3: Generic orbits, complexity and modality-regular actions

All acting groups here are connected. Sections 3.4–3.5 assume characteristic zero. In §§3.2–3.5, G is reductive. Write B for a Borel subgroup and U for its unipotent radical.

### 3.0 Sumihiro’s invariant open neighbourhoods

Let H be a connected linear algebraic group acting on a normal variety X over 𝕜 in any characteristic. Prove both forms of Sumihiro’s theorem [Su, Theorem 1, Lemma 8 and Corollary 2], [Kn93, Theorem 2.1].

1. Every point has an H-invariant quasi-projective open neighbourhood admitting an H-equivariant locally closed immersion into ℙ(V) for a finite-dimensional rational H-module V.
2. If H is a torus, every point has an H-invariant affine open neighbourhood. In a projective embedding of the chart, choose a homogeneous equation vanishing on the boundary in its closure and nonzero at the point. A weight component still has these properties. Its nonvanishing locus in the closure is the required affine open.

For the first assertion work one component at a time. Normality makes the irreducible components open and closed, and H preserves each of them.

- **Restriction to the generic fibre.** Let K be any field extension of 𝕜, Y a normal integral scheme of finite type over K and Z either `H_K` or `𝔸ⁿ_K`. Prove that a line bundle on `Z ×_K Y` trivial on the generic fibre over Y is pulled back from Y [Br15, Lemma 2.12]. A trivialisation there gives a rational section whose divisor is a sum of products `Z ×_K D` for prime divisors D on Y. Both choices of Z are smooth and geometrically integral, so `Z ×_K Y` is normal and each `Z ×_K D` is integral. Over the regular locus of Y recover the line bundle on the base by restriction along the identity or zero section. Extend the identification across codimension at least two by normality.
- **Picard groups.** Set R = H/Rᵤ(H). For every field extension K of 𝕜, prove here that projection induces `Pic(R_K) ≅ Pic(R_K ×_K 𝔸ⁿ_K)`. The zero section gives injectivity. For surjectivity apply the preceding argument with `Y = R_K` and `Z = 𝔸ⁿ_K`, since affine space over the function field of `R_K` has trivial Picard group [Stacks, 0BDA]. The split unipotent radical is an affine space as a variety and its torsor H → R is trivial over the affine base. Deduce that Pic(H) is finite and unchanged by field extension from the root datum formula for the split reductive group R [Br15, Lemma 2.3].
- **Products.** For a normal irreducible variety Y over 𝕜, prove `Pic(H × Y) ≅ Pic(H) ⊕ Pic(Y)` by pullback [Br18, Propositions 5.1.2–5.1.3]. Restrict to the generic fibre over Y and use field extension invariance to remove the H-factor. The first step gives the Y-factor, which restriction at the identity recovers uniquely.
- **Linearisation.** For an H-action a on Y and a line bundle L on Y, restriction at the identity gives `a^*L ≅ pr₁^*M ⊗ pr₂^*L` for some line bundle M on H. If n is the exponent of Pic(H), the obstruction to linearising `L^⊗n` vanishes in `Pic(H × Y)/pr₂^*Pic(Y)`. Apply exactness at Pic(Y) in EquivariantIntersectionTheory §1.3 to obtain the linearisation [Br15, Proposition 2.10 and Theorem 2.14].
- **Invariant charts.** Saturate an affine neighbourhood U to Y = HU. Show that the boundary Y ∖ U, if nonempty, has pure codimension one. Write D for the reduced boundary divisor, allowing D = 0. Apply the Picard decomposition on the regular locus to show that all translates of D are linearly equivalent. Deduce that D is locally principal by moving it off each point. The sections cutting out the translates have affine nonvanishing loci covering Y, proving ampleness. Take a very ample power of a linearised power of O(D). Enlarge a set of sections giving an immersion to a finite-dimensional H-stable space W and obtain the equivariant immersion into ℙ(W*) [Br18, Proposition 3.2.6, Lemma 4.1.1(ii) and §5.3].

For an irreducible H-variety lift the action to its finite normalisation using normality of the product with H. The closure of an embedded nonempty chart of the normalisation gives a projective H-variety equivariantly birational to the original variety.

*Needs:* ReductiveGroups Layer 1; ReductiveGroups §§3.3, 4.2–4.3, 6A.1; ReductiveGroups Layer 5; AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3; GroupSchemesOverABase §6.2; EquivariantIntersectionTheory §§1.1, 1.3; SchemeAndStackFoundations §§0.6, 3.4; Tau Ceti finite normalisation; Mathlib normal schemes, line bundles, graded rings and projective schemes.

### 3.1 The torus case

For a torus T acting on any irreducible variety X with action kernel K, prove [P21, §6, Corollary 1 and Lemma 4]

    dim_T X = gen_T X = dim X − dim T + dim K.

Prove that on a dense open each stabiliser agrees with K on classical points. For an effective action deduce the fixed-locus bound `dim Xᵀ ≤ dim X − dim T`.

First treat affine X using Vinberg’s argument [V, §2, Proposition 1 and Lemma 1] as in [P21, Lemma 4]. Choose a finite set of nonzero T-eigenfunctions generating the coordinate ring, allowing weight zero. The stabiliser at x is the intersection of the kernels of the weights of the generators nonzero at x. All generators are nonzero on a common dense open. Only finitely many stabilisers occur. For each one take its reduced identity subtorus S. The weight-zero part for S of a function separating two S-fixed points still separates them. Use the rational invariant field to deduce `dim X^S ≤ gen_S X = dim X − dim S + dim K`, since S ∩ K has dimension dim K. On the locus of that stabiliser subtract the orbit dimension dim T − dim S and apply §1.1.

For general X pass to its finite equivariant normalisation. Each orbit maps onto the corresponding orbit with finite fibres. The inverse image of X(d) is therefore the d-stratum upstairs and has the same dimension as X(d). On the normalisation take a finite cover by invariant affine opens from §3.0. Each nonempty chart has the general orbit dimension of X. Apply the maximum rule of §1.1 and transfer the generic stabiliser statement on the open where normalisation is an isomorphism.

*Needs:* §§0.1–0.2, §§1.1–1.4, §3.0; ReductiveGroups §§3.1, 3.5, 4.2–4.3; ReductiveGroups Layer 1.

### 3.2 Complexity along invariant subvarieties

Let p be the characteristic exponent of 𝕜, with p = 1 in characteristic zero. For an irreducible B-variety Z put `c(Z) = gen_B Z`. Write Λ(Z) for the group of characters of B occurring in nonzero rational semi-invariants on Z and r(Z) for its rank. Establish the following parts of [Kn, §2, Lemma 2.1, Theorems 2.2–2.3 and Corollary 2.4].

1. `gen_U Z = c(Z) + r(Z)`. Compute with the rational quotient by U and the induced torus action.
2. For an irreducible G-variety X and an irreducible closed G-stable Z ⊆ X, prove `c(Z) ≤ c(X)` and `Λ(Z)[1/p] ⊆ Λ(X)[1/p]`, hence `r(Z) ≤ r(X)`. Choose a component over Z dominating Z in the normalisation of X. Pull a rational B-semi-invariant f on Z back to that component and take a chart of §3.0 meeting it. In the projective closures express the pullback as a ratio of homogeneous B-eigenvectors of the same degree, using Lie–Kolchin on the admissible denominators. Lift both after raising them to a common power `q = p^e`. The ratio on X has weight qχ if f has weight χ. For weight zero, algebraically independent functions remain independent after taking powers, so their lifts are independent too.
3. For an irreducible closed B-stable Z ⊆ X and a minimal parabolic P properly containing B, form the associated bundle P ×ᴮ Z → P/B with relation `(p,z) ∼ (pb,b⁻¹z)`. Construct its proper map to X by multiplication. Its image PZ is closed and irreducible. If PZ ≠ Z the image has dimension dim Z + 1 and the map to it is generically finite. Prove `c(Z) ≤ c(PZ)` and `r(Z) ≤ r(PZ)` using the open Bruhat cell as in [Kn, Theorem 2.3]. At the nontrivial Weyl representative wB, the subgroup B ∩ wBw⁻¹ still contains the maximal torus. By §2.2 the generically finite map preserves general B-orbit codimension. On the open cell this codimension equals the general orbit codimension for B ∩ wBw⁻¹ on wZ, at least c(Z). Extend each B-semi-invariant of weight χ on Z to a rational B-semi-invariant of reflected weight wχ on the bundle. Check the transition using B ∩ wBw⁻¹. Apply the field norm for the generically finite map to PZ. This multiplies the reflected weights by the same positive degree and preserves their rank. Iterate to reach GZ.

For item 2 prove the affine lifting lemma [Kn93, Theorem 2.2(2)–(3)] on the cones. For a surjection A → D of commutative rational G-algebras, prove that some p-power of each U-invariant in D lifts to a U-invariant in A. Identify `Aᵁ` with `(A ⊗ 𝕜[G]ᵁ)ᴳ` by evaluation at the identity, using right U-invariants on G and left translation by G. Do the same for D. Choose a finite-dimensional G-submodule mapping onto the line of a nonzero invariant in the target. In the dual module, separate the corresponding fixed vector v from zero by a homogeneous invariant F of positive degree d with F(v) = 1. In positive characteristic write d = mq with q the p-part of d. The coefficient of `t^(d−q)` in `F(x + tv)` has degree q and takes the nonzero value m at v. Rescale to lift the q-th power. Project to the required torus weight and homogeneous degree. In characteristic zero take q = 1 by a G-equivariant splitting in each degree.

In item 3 the two standard charts of P/B ≅ ℙ¹ give the associated bundle. Include the action on the charts and the transition map induced by B.

*Needs:* §§1.3–1.4, §2.2, §3.0; ReductiveGroups §§4.2–4.3, 6.1–6.2, 7.1–7.4; ReductiveGroups Layer 1; ReductiveGroups Layer 5; ReductiveGroups Layer 7C; ArithmeticGaloisRepresentations §1.11; Mathlib normalisation and projective schemes.

### 3.3 Vinberg’s theorem

For an irreducible G-variety X and H equal to B or U, prove

    dim_H X = gen_H X = trdeg_𝕜 𝕜(X)ᴴ.

In particular, an open B-orbit implies finitely many B-orbits. The action of H here is the restriction of the given G-action. For H = U pass from an irreducible closed U-stable Y to the closure of BY. The general U-orbit dimension is unchanged because B normalises U and BY is dense in its closure. Apply the two bounds of §3.2 to the B-stable closure. See [V, Theorems 1–3] in characteristic zero and [Kn, Corollaries 2.4–2.6] in arbitrary characteristic.

*Needs:* §§1.2–1.4, §3.2.

**Check.** The subgroup of GL₂ of matrices with rows (1,b) and (0,a), with a ≠ 0, acts on 𝕜² with open orbit the complement of the first coordinate axis. Each point of that axis is fixed. Its modality is one [V, example after Theorem 3]. The assertion cannot be made for every subgroup between U and B.

### 3.4 The nullcone and visible actions

For an affine G-variety X use the affine quotient `π : X → X//G = Spec 𝕜[X]ᴳ`. Identify the invariant ring with the coinvariants of the coordinate coaction. Apply finite generation and ideal contraction for linearly reductive coactions. Each maximal ideal of the invariant ring extends to a proper ideal, giving surjectivity on closed points. For a reduced invariant closed subset Z, exactness of invariants makes restriction onto 𝕜[Z]ᴳ surjective. Hence Z//G identifies with the closed image of Z. Deduce that disjoint invariant closed sets have disjoint images by lifting the invariant function with values zero and one on their union [PV, Theorem 3.5 and Theorems 4.6–4.9].

Give fibres and cones their reduced structures for these dimension comparisons. For a finite-dimensional rational G-module V let N be the nullcone `π⁻¹(π(0))`. Prove the Popov–Vinberg bound for every fibre F over a closed point,

    dim_G F ≤ dim_G N.

Construct the asymptotic cone of an irreducible invariant closed subset of F by taking the closure of its scalar deformation over the punctured line in V × 𝔸¹ and then the fibre at zero. Include the dimension and invariance statements and the inclusion in N used in [PV, §5.2, Proposition 5.1 and Corollaries 1–3]. If the original subvariety has general orbit dimension d, the entire deformation lies in the closed locus of orbit dimension at most d by §0.2. A component of the special fibre of the original dimension therefore gives the required lower bound for the modality of N. If N contains finitely many orbits, every fibre contains finitely many.

An action is visible if each quotient fibre contains only finitely many orbits. For an irreducible affine X with visible action prove Popov’s theorem [P18, Definition 2.9 and Theorem 2.10],

    dim_G X = gen_G X = dim(X//G).

Prove also that visibility passes to invariant closed subsets. The quotient here uses regular invariants. The rational invariant field in §1.4 describes a different construction.

*Needs:* §§0.1–0.2, §§1.2–1.4; ReductiveGroups §§6.1–6.2; ReductiveGroups Layer 1; Tau Ceti linearly reductive coactions and coinvariants; Mathlib affine schemes and graded rings.

**Check.** For the natural diagonal SL₃-action on 𝕜³ ⊕ 𝕜³, the independent pairs give dimension 6 minus orbit dimension 6. The nonzero dependent pairs `(av,bv)` give dimension 4 minus orbit dimension 3, with orbit label [a:b] ∈ ℙ¹. The zero pair contributes zero. Thus the modality is one, although the invariant quotient is a point. This is Vinberg’s opening example [V], also [P18, Example 2.8].

### 3.5 Complexity as a maximum over birational models

For irreducible X set c_G(X) = gen_B X. Prove Akhiezer’s theorem [Akh, (1) and Theorem 2].

    gen_G X ≤ dim_G X ≤ c_G(X) = max_{X′} dim_G X′.

Here X′ runs over irreducible G-varieties G-equivariantly birational to X. Express the last equality as an upper bound for every such X′ and existence of one attaining equality. Restriction to B can only increase the modality, by the invariant-field description on each G-stable subvariety. Apply §3.3 and birational invariance of the field of rational B-invariants.

For attainment let m = c_G(X). The case m = 0 follows from the bound. Otherwise take the projective model from §3.0. Choose a transcendence basis f₁,…,fₘ of the field of rational B-invariants. In the homogeneous coordinate ring find a common denominator s₀ which is a B-eigenvector by Lie–Kolchin. The sections sᵢ = fᵢs₀ have the same weight as s₀. By complete reducibility each is the image of the same highest weight vector h in a simple module W under a G-map into that homogeneous degree.

Use evaluation of the m + 1 copies of W to construct a G-equivariant rational map to the projectivisation of the direct sum of m + 1 copies of W*. Take its graph closure over the projective model. Choose a regular dominant cocharacter. The line in W* dual to the highest weight space has strictly smallest weight for this cocharacter. Taking the limit at zero over points with s₀ ≠ 0 gives points on the Segre locus ℙ(W*) × ℙᵐ with second coordinate [1:f₁:…:fₘ]. Include this weight calculation and the closed Segre embedding. A G-stable component of the inverse image of that locus dominates ℙᵐ, on which G acts trivially. Apply §2.2 to obtain at least m parameters there.

For an irreducible quasi-affine SL₂-variety X prove `dim_G X = gen_G X` [P18, Theorem 2.5]. Bound the fixed locus by separation of closed orbits in an equivariant affine closure. Every one-dimensional homogeneous space of SL₂ is projective, so positive-dimensional orbits here have dimension two or three. A nonregular sheet of two-dimensional orbits has codimension at least one, compensating for the drop from three. This gives a counterpart to the SL₃ example in §3.4.

*Needs:* §§1.3–1.4, §2.2, §3.0, §§3.2–3.4; ReductiveGroups Layer 5; ReductiveGroups §§4.2–4.3, 6.2, 7.2, 10A, 10B; Mathlib projective schemes and rational maps.

### 3.6 Popov’s classification

Over an algebraically closed field of arbitrary characteristic let G be connected and affine. Prove the following equivalence [P21, Theorems 1–3].

1. Every irreducible G-variety is modality-regular.
2. The closure of every orbit in every G-variety contains only finitely many orbits.
3. G is a torus T or is isomorphic to T × 𝔾ₐ, allowing T to be trivial.

For the implication from 1 to 2 apply §1.2 to the orbit closure, which has an open orbit. For necessity use [P21, §5]. Show that the finite-orbit condition on orbit closures passes to quotient groups and to connected closed subgroups H. For the latter, normalise an H-orbit closure with infinitely many orbits. By §3.0 and quasi-compactness some H-invariant quasi-projective chart still has infinitely many orbits and an open orbit. Construct the homogeneous variety G/H and the induced variety G ×ᴴ Y for the quasi-projective H-models used in the proof. Include representability by using an equivariant projective embedding and descent of its linearisation. Identify G-orbits on the induced variety with H-orbits on Y.

Exhibit open orbits with infinitely many boundary orbits for nontrivial actions of a one-dimensional torus on 𝔾ₐ by semidirect product, and for two-dimensional connected unipotent groups. In positive characteristic include the polynomial central extension and the projective orbit closure with a fixed line in [P21, Proposition 2, (10)–(32)]. Use a root subgroup and a torus to exclude a nontrivial semisimple part of the reductive quotient. Use a connected unipotent filtration to bound the unipotent radical by dimension one. In the remaining solvable case split off a maximal torus and show that its action on the radical is trivial.

For sufficiency apply §3.1 directly when G is a torus. For T × 𝔾ₐ follow [P21, §7]. Pass to the normalisation and the effective action. Use Jordan decomposition on classical points to split each stabiliser into its torus and additive parts. Deduce finiteness of the general stabiliser for the effective action. Refine torus sheets by the dimensions zero and one of the additive-group orbits. A violation forces a 𝔾ₐ-fixed piece C attaining the full torus modality. For S the reduced identity component of the kernel of T on C, take an S-stable affine chart meeting C by §3.0. Apply finite generation and ideal contraction to the S-coaction and use projection to weight zero to separate disjoint invariant closed subsets. Each quotient fibre has a unique closed orbit. Show that the quotient by S has general fibre dimension dim S and that the intersection of C with the chart dominates it. The finitely many full-dimensional S-orbits whose closures contain a given general fixed point of C are preserved by 𝔾ₐ. Derive a contradiction with finiteness of the general G-stabiliser.

*Needs:* §§1.2–1.4, §2.2, §3.0, §3.1; ReductiveGroups §§3.1, 3.3, 3.5, 4.1–4.3, 6.1, 7.1–7.2; ReductiveGroups Layer 5; SchemeAndStackFoundations §§1.13, 1.15–1.16; Tau Ceti linearly reductive coactions and coinvariants; Mathlib normalisation and projective schemes.

## Layer 4: Representation varieties and change of basis

### 4.1 Module schemes and change of basis

For a finite-dimensional associative unital 𝕜-algebra A and n ≥ 1, construct the affine scheme of representations by the unit and multiplication equations in a basis. Its R-points for commutative 𝕜-algebras R are the algebra maps `A → Matₙ(R)`. Compare bases of A. Write Mod(A,n) for the reduction. The GLₙ-action is simultaneous conjugation. Its orbits are the isomorphism classes of n-dimensional left modules, and the stabiliser of M is the open unit group in End_A(M).

Prove upper semicontinuity of Hom dimension on pairs of module varieties from the linear equations on an intertwining matrix. Obtain the stabiliser strata by imposing `dim End_A(M) = s`. Construct the indecomposable locus by removing the union of the change-of-basis saturations of block sums of two nonzero smaller dimensions. Prove constructibility of these images and of the prescribed direct-sum loci.

In [CS, §§1–2 and Lemma 4.3] pass to right modules over the opposite algebra and transpose matrices. Count all n-dimensional modules, including decomposables.

    mₙ(A) = dim_{GLₙ} Mod(A,n).

*Needs:* §§0.1–0.2, §1.1; Mathlib matrices, finite-dimensional modules and affine schemes; ReductiveGroups Layer 1.

### 4.2 Representation varieties of quivers

Let Q be a finite connected quiver without loops. Fix a nonzero dimension vector α indexed by the vertices. Construct the affine space of arrow matrices and the base-change action

    Rep(Q,α) = ∏_(a:i→j) Hom(𝕜^αᵢ, 𝕜^αⱼ),     G(α) = ∏_i GL(αᵢ),
    (g·M)ₐ = gⱼ Mₐ gᵢ⁻¹.

Identify the points with representations on the chosen vertex spaces, and prove that the orbits classify isomorphism classes of dimension vector α. Relate the endomorphism space to the kernel of the existing Hom differential. The stabiliser Aut(M) is the open unit group of End(M), so their dimensions agree. For an invariant constructible Y the additive form of §1.1 is

    dim_{G(α)} Y + ∑_i αᵢ² = max_s (dim {M ∈ Y | dim End(M) = s} + s).

Since G(α) is connected and d + s = dim G(α), §1.5 counts the components of the stratum closures whose dimension plus s attains the maximum. Form I(α) by removing the G(α)-saturations of the block-sum images for every nontrivial splitting of α. Prove constructibility. The zero representation is excluded.

Use the full product G(α) so that block subgroups embed. Dividing by diagonal scalars as in [K82] and [CB] lowers both group and stabiliser dimensions by one, preserving orbit dimensions.

See [K80, §2.2], [K82, §1] and [CB, §§1, 4]. Oriented cycles are allowed even though the path algebra can then be infinite-dimensional.

*Needs:* §§0.1–0.2, §§1.1, 1.5; Tau Ceti quiver representations, dimension vectors and Hom differential; QuiverRepresentations §§1.1, 2.1; ReductiveGroups Layer 1.

## Layer 5: Kac’s parameter counts and moment maps

### 5.1 The quadratic form, positive roots and counting over finite fields

Use the integral Tits form q and its polar form b on the vertex lattice.

    q(α) = ∑_i αᵢ² − ∑_(a:i→j) αᵢαⱼ,      b(α,β) = q(α+β) − q(α) − q(β).
    sᵢ(α) = α − b(α,eᵢ)eᵢ,                p(α) = 1 − q(α).

Use the combinatorial root convention of [K82, §1]. Take the nonzero nonnegative vectors in the reflection orbits of simple vectors for the positive real roots. For positive imaginary roots start with nonzero nonnegative vectors β of connected support satisfying `b(β,eᵢ) ≤ 0` at every vertex, then take their reflection orbits and retain nonnegative vectors. This definition uses the unoriented graph. In [K82] the diagonal value of the symmetric form written `(α,α)` is q(α).

For this step work over a finite field 𝔽_t. Let A_α(tᵐ) count isomorphism classes over 𝔽_(tᵐ) of representations of dimension vector α which stay indecomposable over the algebraic closure. Prove the count needed for the geometric theorem [K82, Theorem A(a–d), Theorem C and its proof].

- The count is independent of orientation. For all m ≥ 1 it is zero outside the positive roots and one on positive real roots.
- For each positive imaginary root the ratio `A_α(tᵐ) / t^(m p(α))` tends to one as m tends to infinity.

Include the following steps from Kac’s proof.

1. For orientation invariance, count fixed tuples under change of basis and pass from all representations to indecomposables by Krull–Schmidt. Relate indecomposables to Frobenius orbits of absolutely indecomposables over finite extensions [K80, §3, proof of Theorem 1′, Lemmas 3.1–3.4]. For a Frobenius-stable isomorphism class descend a representative by Lang’s theorem at each vertex. For uniqueness restrict an isomorphism over an extension of degree d back to the base field and cancel the d-fold sums by Krull–Schmidt.
2. After changing orientation to make a vertex a sink, apply reflection away from the sink simple. Prove compatibility with field extension on kernels and cokernels. Reduce to the simple vectors and the fundamental region. In the isotropic case restrict to the affine support and choose an acyclic orientation [K80, §2, Lemmas 2.5, 2.8 and 2.13]. For the primitive null root δ and r ≥ 1, prove `A_{rδ}(u) = u + |supp δ| − 1` over 𝔽_u [Hen, Theorem 4.4(2)]. Show that all indecomposables of this dimension are regular and classify them in tubes indexed by closed points of ℙ¹ [Hen, Theorems 2.5 and 2.12, Figure 1]. Those over points of degree greater than one split over the algebraic closure. Over each rational point a tube of rank h contributes h absolutely indecomposable classes of dimension rδ, one of quasi-length rh for each simple regular socle. Sum over the u + 1 rational points using `∑(h − 1) = |supp δ| − 2`.
3. In the non-isotropic fundamental region use [K82, Theorem A(e), §3, (4)–(8) and Lemmas 1–2]. The nonempty open set of tuples with maximal orbit dimension consists of absolutely indecomposable tuples by Theorem A(e) of [K82]. Bound its complement using a nonzero maximal minor of the Hom differential. Thus the proportion of absolutely indecomposable tuples tends to one. In Burnside’s formula on those tuples divide out the diagonal scalars. The identity contribution is asymptotic to u raised to the power p(α) over 𝔽_u. Each automorphism of such a tuple has a single eigenvalue over the algebraic closure, fixed by Frobenius. Thus only scalar multiples of unipotents can fix such a tuple. For partitions λ and ν the intertwiner dimension is `∑ᵢⱼ min(λᵢ,νⱼ) = ∑ₗ λ′ₗν′ₗ`. Set ν = λ for the centraliser. Prove Kac’s strict estimate for nonidentity unipotents in the scalar quotient, so that only the identity term contributes to the leading asymptotic.

*Needs:* §4.2; QuiverRepresentations §§2.1, 4.2; Tau Ceti Tits form, vertex reflections and Lang’s theorem for general linear groups; Mathlib finite fields, finite group actions, partitions and linear algebra.

### 5.2 Kac’s number of parameters and multiplicity

Return to an algebraically closed field. Prove [K82, Theorem B(a–c) and Theorem C, p. 146]. The locus I(α) is nonempty exactly for a positive root. A real positive root gives one orbit and an imaginary positive root gives infinitely many. For a positive root the two assertions of Theorem C are

    dim_{G(α)} I(α) = μ_α = 1 − q(α),        t_{G(α)}(I(α)) = r_α = 1.

The multiplicity counts top-dimensional families of isomorphism classes as in §1.5. This allows lower-dimensional families and makes no assertion of irreducibility of I(α). The first number is also the degree of the counting polynomial. See [K82, §3, Remark 5, p. 149] and [CB13, §2, p. 444], which cites [K83, §1.15].

Include the passage from finite fields to geometry [K80, §§2–3, K82, (2)–(3)]. In the integral matrix model remove the images of all maps sending a block sum and a change of basis to the resulting representation, as in §4.2. Its rational points over a finite field are the absolutely indecomposable representations. Let C_s be its nonempty endomorphism-dimension strata, with dimensions e_s and numbers of top components a_s. Put g = dim G(α).

Partition each stratum into disjoint geometrically integral affine locally closed pieces after a common finite extension defining all the components and pieces. Present a principal open D(f) by adjoining a variable z and the equation zf = 1. Exactly one piece is dense in each top component. For field sizes u tending to infinity along extensions of this field, Lang–Weil [LW] gives a ratio tending to a_s when the point count of C_s is divided by u raised to the power e_s. The determinant on the endomorphism space is nonzero at the identity and has bounded degree. Thus |Aut(M)| = (1 + O(1/u))u^s uniformly on C_s. Similarly |G(α)(𝔽_u)| is asymptotic to u^g. Sum the ratios |Aut(M)|/|G(α)(𝔽_u)| over the rational points. Apply the dimension bound from uniform point counts to each locally closed piece. The leading exponent of the orbit count is the maximum of e_s + s − g. The coefficient is the sum of a_s over the maximising strata. Compare both with §5.1.

For characteristic zero, partition each geometric generic stratum into disjoint irreducible locally closed pieces. Descend the finite list to a number field and spread out over a localisation of its ring of integers. After shrinking the base, Chevalley preserves the partition identities. The nonempty pieces retain their dimensions and geometric irreducibility [Stacks, 05F9, 0559]. Count the pieces of maximal dimension in each stratum. Include invariance under algebraically closed field extensions. For real roots spread out also the locus of non-isomorphic pairs. Over an algebraic closure of a finite field two distinct orbits would already yield two over a common finite extension.

*Needs:* §§1.1–1.3, §1.5, §4.2, §5.1; SchemeAndStackFoundations §§0.7, 0.8, 0.9, 0.9a; SieveMethodsAndPrimePatterns §5.4; ExponentialSumsAndCircleMethodPartII §8.10.

### 5.3 Prescribed indecomposable summands

Fix a multiset of positive roots β₁,…,βᵣ summing to α. Let I(β₁,…,βᵣ) consist of those representations whose indecomposable summands have precisely this multiset of dimension vectors, counting multiplicity. Prove constructibility and Crawley-Boevey’s formula [CB, Lemma 4.3],

    dim_{G(α)} I(β₁,…,βᵣ) = ∑_j p(βⱼ).

Use the block-diagonal image of the product of the I(βⱼ). By Krull–Schmidt each orbit meets it in finitely many orbits of the block subgroup. Apply both parts of §2.1. Equal dimension vectors are allowed and do not require isomorphic summands.

*Needs:* §2.1, §4.2, §§5.1–5.2; QuiverRepresentations §2.1; Tau Ceti Krull–Schmidt for quiver representations.

**Check.** For the two-arrow Kronecker quiver and δ = (1,1), q(δ) = q(2δ) = 0. The indecomposable stratum I(2δ) has one parameter. The stratum I(δ,δ) has two by [CB, Lemma 4.3]. Both sit in the same representation space. The second count allows the two regular simples to vary independently.

### 5.4 Canonical decomposition and the whole representation variety

Set R = Rep(Q,α) and G = G(α). A root partition of α is an unordered list of positive roots with sum α, allowing repetition. It is finite in length and there are finitely many such partitions. Use §§1.1 and 5.3 to compute the modality of R. Exactly one summand-type stratum is dense because R is irreducible and these strata are disjoint and constructible. Its partition γ₁,…,γₜ is the canonical decomposition. Prove both formulas.

    dim_G R = max_{α = ∑ βⱼ} ∑_j p(βⱼ),        gen_G R = ∑_j p(γⱼ).

The maximum ranges over all root partitions. For the second formula prove Kac’s criterion. A representation is Schur if its only endomorphisms are scalars. A Schur root admits a Schur representation. A partition is canonical exactly when all its terms are Schur roots and general representations of any two distinct summand positions have vanishing Ext¹ in both directions. Use independent choices even for repeated roots. Prove that R has an open orbit exactly when all canonical summands are real.

Use the Euler identity for the pointwise calculation

    codim_R(G·M) = dim End(M) − q(α) = dim Ext¹(M,M).

For a general direct sum in the dense stratum, expand the last dimension into the sum of p(γⱼ), the excesses dim End(Mⱼ) − 1 and the cross terms dim Ext¹(Mᵢ,Mⱼ) for i ≠ j. Its general orbit codimension is at most the modality of that stratum by §5.3. Thus all excesses and cross terms vanish. Their simultaneous vanishing is open by the Hom equations and the Euler identity. Conversely, on a nonempty such open in the product of the summand spaces, the block subgroup has constant orbit dimension. Compute the modality there and on its saturation by §2.1. The displayed pointwise identity now gives full dimension for the saturation, hence density.

See [K82, §4, (9)–(10), Propositions 3(a), 4(a) and Corollary 1], [CB, Lemma 4.3 and Theorem 4.4] and [S, MPIM Lemma 3.2.1].

*Needs:* §§0.1–0.2, §§1.1, 1.4, §2.1, §4.2, §§5.1–5.3; QuiverRepresentations §§2.1, 4.1.

**Check.** For the two-arrow Kronecker quiver, list in order the indecomposable modality, the generic orbit codimension and the whole modality. At (1,2) these are (0,0,1). Independent pairs form one open orbit, and nonzero dependent pairs are indexed by [a:b] ∈ ℙ¹. At (2,2) the triple is (1,2,2). A general point splits into two regular simples and no partition has more than two imaginary summands.

### 5.5 The moment map and its fibres

Keep R and G as in §5.4. On `Quiver.Symmetrify Q` form the representation M with standard vertex spaces `𝕜^αᵢ` and independent matrices xₐ and yₐ for each original arrow a and its formal reverse. Identify the reverse-arrow space with the dual of R by trace. Use `TauCeti.QuiverRep.momentMap`. Prove that the matrix of `TauCeti.QuiverRep.momentMap 𝕜 M i` in the standard basis is

    μᵢ(x,y) = ∑_{a:j→i} xₐ yₐ − ∑_{a:i→j} yₐ xₐ.

Use `momentMap_def` and the matrix rule for composition. For arrow types in a lower universe, use `ULift` to meet the `Quiver.{w + 1}` hypothesis and reindex the finite sums along the canonical equivalence. This identifies the coordinate formula `moment` in `Suggested.lean` with the library map.

Prove equivariance for simultaneous change of bases and vanishing of the total trace. The target is the annihilator of diagonal scalars in the dual of the product Lie algebra. For λ in the vertex space over 𝕜, the equations μᵢ = λᵢ id give representations of the deformed preprojective algebra with this sign convention. Require λ·α = 0 in 𝕜. If it fails the fibre is empty. Denote by π the projection from this fibre to R.

Prove [CB, Theorem 3.3, Lemma 3.4 and Theorem 4.4]. A representation M lifts precisely when λ·β = 0 for the dimension vector β of each indecomposable summand. Indeed, at x the linear map in y is dual, up to sign, to the Hom differential for M. Its image annihilates End(M). Test the trace functional on summand projections, then use the scalar-plus-nilpotent description of endomorphisms of an indecomposable. Each nonempty fibre of π is an affine space translated from the dual of Ext¹(M,M). Identify the kernel by the cokernel description of Ext¹.

For a G-stable constructible subset U of R contained in the image of π, stratify by endomorphism dimension and prove

    dim π⁻¹(U) = dim R + dim_G U.

For a single orbit in the image, prove also that its preimage is irreducible by mapping G times the fibre over one representative onto it. For the entire image the dimension of μ⁻¹(λ) is dim R plus the maximum of ∑ⱼ p(βⱼ) over root partitions whose terms are all orthogonal to λ in 𝕜. The fibre is empty exactly when this list of partitions is empty.

*Needs:* §§0.1–0.2, §1.1, §4.2, §§5.1–5.4; QuiverRepresentations §§2.1, 4.1; McKaySkewGroup §5.1; Tau Ceti doubled-quiver moment map and preprojective relation; Mathlib trace pairings and finite-dimensional duality.

**Check.** At λ = 0 every representation lifts with y = 0, so the zero fibre has dimension dim R + dim_G R. A single orbit in the image contributes dimension dim R.

## Layer 6: Module families, components and algebra laws

### 6.1 Parameter bounds for tame and wild algebras

Let A be finite-dimensional over 𝕜 and use mₙ(A) as in §4.1. Prove the following implications separately. In the second bound c is the positive right rank of the chosen wildness witness. Both bounds hold for every n ≥ 1.

    A tame ⇒ mₙ(A) ≤ n,        A wild ⇒ m_{cn}(A) ≥ n² + 1.

For empty loci use the convention of §1.1. For the upper bound use the one-parameter families of BiserialAlgebras §0.2, with the finitely many exceptions treated as constant families. For each partition of n, take block sums of independently chosen specialisations. Each source has at most as many parameters as there are parts. The finite union of images meets every orbit by Krull–Schmidt. Apply §2.4. For indecomposables alone intersect the images of the single families with the indecomposable locus before applying §2.4. This gives at most one parameter. Finite representation type is included [dP, §§8.3.5–8.3.6].

For the lower bound set F = 𝕜⟨x,y⟩. A witness is an A–F-bimodule free of rank c on the right whose tensor functor on finite-dimensional left F-modules preserves indecomposability and reflects isomorphisms. Choose a right basis, evaluate the resulting noncommutative polynomial matrices on a pair of n × n matrices and identify the map to Mod(A,cn) with tensor product. Prove regularity. Changing a right basis in either construction gives conjugate specialisations. See also [CB95, Lemma 3] for the parameter estimates.

Follow [G, proof of Proposition 2, p. 13] for the extra unit in the bound. Restrict to the open set of pairs with scalar common centraliser. It is nonempty by taking a diagonal matrix with distinct entries and a cyclic permutation matrix. Its dimension is 2n². Each nonempty inverse image of an orbit is exactly one simultaneous-conjugacy orbit, of dimension n² − 1. Apply §2.4. The estimate for all modules uses only reflection of isomorphisms. Preservation of indecomposability places these images in the indecomposable locus. The scalar-centraliser condition is imposed on the source.

*Needs:* §§0.1–0.2, §§1.1–1.2, §2.4, §4.1; BiserialAlgebras §0.2; Tau Ceti Krull–Schmidt for finite-length modules; Mathlib free algebras, matrix evaluation and tensor products.

**Check.** For n = 1 the two scalar entries give a two-dimensional family of distinct source orbits. The lower bound is already two in dimension c.

### 6.2 Upper semicontinuity in the algebra law

Fix r,n ≥ 1. On 𝕜ʳ fix a nonzero vector e as unit. Construct the affine variety of associative unital laws and the closed incidence variety of pairs (A,M) with that law and an n-dimensional module structure. Let π forget M. For each integer t ≥ 0 put

    E_{n,t}(A) = {M ∈ Mod(A,n) | dim End_A(M) ≥ t}.

Prove Geiß’s Proposition 1 [G, §2.1, pp. 11–12], also [G96, §4.3]. The function sending A to `dim E_{n,t}(A)` is upper semicontinuous. By §1.1 deduce

    mₙ(A) = max_{0 ≤ t ≤ n²} (dim E_{n,t}(A) + t − n²).

Indeed, the threshold t collects orbits of dimension at most n² − t. Each exact stratum contributes its full value at its own endomorphism dimension.

Prove the invariant-closed projection lemma [Gab, Lemma 3.2] as used in [G, Proposition 1]. Take the relative Grassmannian of rank-n vector-space quotients of Aⁿ over the law space. Stability of the kernel under left multiplication by each basis element defines a closed locus proper over the base. Trivialise the quotient on its standard charts. The inverse images of a closed GLₙ-stable set in the incidence variety are closed and agree on overlaps by change of basis. The glued subset has the same image as the original set since every n-dimensional module is generated by n vectors.

Apply the lemma to the closed subvariety over all laws defined by the endomorphism threshold, using minors. Within it, the points of local fibre dimension at least b form a closed GLₙ-stable subset. Its image is exactly the set of A with `dim E_{n,t}(A) ≥ b`, for b ≥ 0. Include empty fibres.

Taking the finite maximum gives upper semicontinuity of mₙ. Thus for every integer b the condition mₙ(A) ≤ b is open, in particular for b = n [H, Lemma 1]. Define degeneration by B belonging to the closure of the orbit of A under changes of basis fixing e. Since mₙ is constant along that orbit, deduce

    A degenerates to B ⇒ mₙ(A) ≤ mₙ(B).

*Needs:* §§0.1–0.2, §1.1, §4.1; SchemeAndStackFoundations §0.7; Tau Ceti Grassmannian, universal quotient, stable locus and properness.

### 6.3 How many one-parameter families are needed?

For a tame algebra A and d ≥ 1 let μ_A(d) be the minimum number of right-free rank-d polynomial families whose specialisations cover the d-dimensional indecomposables up to finitely many isomorphism classes. Allow the empty list. Establish existence of the minimum, its invariance under algebra isomorphism and the equivalence of μ_A(d) = 0 with finiteness of the indecomposable orbits in dimension d.

Prove the lemma of Geiß and de la Peña [GP93, §1.2, p. 27]. Let F₁,…,Fᵣ be A–𝕜[T]-bimodules free of rank d on the right. Write Fᵢ(λ) for specialisation at T = λ. Assume that every Fᵢ(λ) is indecomposable and that

    Fᵢ(λ) ≅ Fⱼ(ν) ⇒ i = j and λ = ν.

Then every covering list in dimension d has at least r members. In particular,

    μ_A(d) ≥ r.

Given a covering H₁,…,Hₛ, form for every pair i,j the locus of (λ,ν) where Fᵢ(λ) and Hⱼ(ν) are isomorphic. Obtain it by projecting the invertible intertwiner equations. Its projections to the parameter lines are constructible. For each i some j covers infinitely many λ, since finitely many exceptional isoclasses account for only finitely many λ. Injectivity forces infinitely many ν on this covering line. They form a cofinite subset of the line. Two different i cannot use the same j, since the two cofinite subsets would meet.

Keep μ_A(d) distinct in notation from Kac’s μ for the dimension of a parameter space and from t_G in §1.5. The minimum concerns coverage by polynomial families with finite exceptions. The count in §1.5 concerns maximal-dimensional components of orbit strata.

*Needs:* §0.1, §4.1; BiserialAlgebras §0.2; Mathlib polynomial evaluation and the Zariski topology on the affine line.

**Check.** In finite representation type the list can be empty even when there are indecomposables in dimension d. The finitely many exceptional classes suffice.

### 6.4 Components and the generic number of parameters

Extend §4.1 to finitely generated associative unital 𝕜-algebras A. Choose finitely many generators and impose all relations on their matrices. The polynomial coordinate ring is Noetherian. Verify independence of the chosen presentation. Allow fixed orthogonal idempotents summing to one, acting as the standard projections for a dimension vector d. Write Rep_A(d) for the resulting variety and G(d) for the product of the block general linear groups. This includes Mod(A,n) with just the identity idempotent, and quivers with relations using vertex idempotents [CS, pp. 2–3 of the author version]. For the latter use the arrow matrices of §4.2, allowing loops and imposing the relations.

Compare these coordinates with the total-dimension variety. The ranks of the idempotents are locally constant. Over each choice of ranks, varying the decomposition of 𝕜ⁿ gives a bundle with fibre Rep_A(d) and base GLₙ/G(d). Use frames on Grassmannian charts. Both the variety dimension and each orbit dimension increase by n² − dim G(d). Use this comparison also for invariant constructible loci and irreducible components.

For components Cᵢ in dimensions dᵢ take the closure C of all base changes of direct sums, with d = ∑ᵢ dᵢ. A component is indecomposable if a dense open consists of indecomposable modules. Put ext¹_A(Cᵢ,Cⱼ) equal to the minimum dimension of Ext¹_A(Mᵢ,Mⱼ) on the product. Compute extensions by upper triangular actions with fixed diagonal, modulo changes of splitting. Prove upper semicontinuity from the ranks of the resulting two linear maps [CS, Lemma 4.3].

Prove [CS, Theorems 1.1–1.2]. Each component in positive total dimension has a unique decomposition of this form into indecomposable components of positive total dimension, up to permutation. The closure C is a component exactly when ext¹_A(Cᵢ,Cⱼ) vanishes for all ordered pairs i ≠ j. Repetitions use independent points.

For existence, cover the component by intersections with the finitely many constructible direct-sum loci obtained from components in smaller dimensions, also allowing a single summand. Choose a dense such locus with as many summands as possible. Its closure is the given component by maximality. Each factor must be generically indecomposable, since otherwise it could be decomposed further on a dense set. For uniqueness apply Krull–Schmidt on dense opens where each summand lies on just one component. For necessity, take a direct sum in no other component with minimal endomorphism dimension. A nonsplit extension of two summands would have a strictly larger orbit specialising to this sum, by scaling the off-diagonal and keeping the other summands fixed.

For sufficiency include the deformation argument of [CS, §§6–8, 11]. Choose summands lying on unique components with all cross extensions zero. In a deformation over 𝕜⟦t⟧ the first remaining off-diagonal coefficients are extension cocycles. Eliminate them order by order by changes of basis congruent to the identity. For fixed vertex idempotents the corrections commute with them, since the off-diagonal cocycles vanish on these idempotents. If a component through the sum escaped the direct-sum closure, choose an arc through the sum with generic point outside that closure. Cut to a curve, normalise and complete. The diagonal blocks stay in the chosen components by uniqueness at the closed point, a contradiction. This argument allows nonreduced module schemes.

Define the generic number of parameters μ_g(C) to be the codimension of a general orbit in C. For the component decomposition prove Geiß–Schröer additivity [GS, §2.3].

    μ_g(C) = dim C − max_{M ∈ C} dim G(d)·M = ∑ᵢ μ_g(Cᵢ).

On the product take the open where all individual endomorphism and all cross Hom dimensions are minimal. Both the block subgroup and the full group have constant orbit dimensions on their respective loci. The saturation is dense and constructible. By Krull–Schmidt each orbit meets the block locus in finitely many block orbits. Apply §§1.1 and 2.1.

*Needs:* §§0.1–0.2, §§1.1, 1.4, §2.1, §§4.1–4.2; QuiverRepresentations §§0.1, 1.1, 2.1; Tau Ceti Krull–Schmidt and Grassmannian charts; Mathlib Noetherian polynomial rings, normalisation and completion.

**Check.** For a path algebra without relations, the single component is the arrow space. In the setting of §5.4 recover its canonical sum. At Kronecker dimension (1,2) the generic count is zero whereas the full modality is one.

### 6.5 De la Peña’s dimension bounds and the three-loop algebra

Let A = 𝕜Q/I be a basic connected finite-dimensional algebra, with Q finite and I admissible. In the notation of §6.4 prove the dimension bounds of de la Peña [dP91, (1.2) and (1.5)], as cited by de la Peña and Skowroński [dPS, §4, proof of Theorem A, p. 295].

**Tame algebras.** Prove the following bound for every dimension vector d. A general point of a component with r indecomposable summands has at least r linearly independent endomorphisms, the summand projections. By §§6.1 and 6.4 its generic orbit codimension is at most r. Add the orbit dimension. For d = 0 the variety is a point.

    dim Rep_A(d) ≤ dim G(d) = ∑ᵢ dᵢ².

**Strictly wild algebras.** Prove the reverse strict inequality for infinitely many d. Use a witness as in §6.1 whose tensor functor is fully faithful. The scalar-centraliser pairs then give modules with scalar endomorphisms. Their saturation in dimension cn has modality at least n² + 1 and constant orbit dimension (cn)² − 1. Pass to one of the finitely many rank vectors attaining the maximum and use the bundle comparison of §6.4. Vary n.

Work out the wild example of [G, p. 13]. Geiß attributes the even and odd dimension formulas to [dP91, §2]. Take the commutative algebra

    B = 𝕜[x,y,z]/(x,y,z)².

A representation is a triple of endomorphisms with all pairwise products zero, including squares. For wildness send a matrix pair (X,Y) to the triple with lower-left blocks (1,X,Y) and all other blocks zero. Exhibit the corresponding free right module of rank two. Intertwiners have equal diagonal blocks intertwining the pairs, zero upper-right block and arbitrary lower-left block. This reflects isomorphisms and preserves indecomposability by the idempotent test.

For a triple on 𝕜ᵈ stratify by the dimension s of the sum L of its images. The three maps 𝕜ᵈ/L → L jointly surject onto L. Construct the resulting open subset of a vector bundle over the Grassmannian, with inverse given by the image of the combined map on a constant-rank locus. Every nonempty stratum has dimension 4s(d − s). The middle choice s = ⌊d/2⌋ is attainable. Hence

    dim Mod(B,2n) = 4n²,        dim Mod(B,2n+1) = 4n(n+1).

At d = 2n and s = n the identity and the n²-dimensional space of maps from 𝕜²ⁿ/L to L commute with the triple. Apply §6.2 to obtain, for n ≥ 1,

    dim E_{2n,n²+1}(B) = 4n²,        m_{2n}(B) ≥ n² + 1.

*Needs:* §§0.1–0.2, §1.1, §2.4, §4.1, §§6.1–6.2, §6.4; QuiverRepresentations §3.2; Tau Ceti Grassmannian charts and the path-algebra quotient; Mathlib matrix ranks.

**Check.** The tame dimension bound holds in every dimension for B. At d = 2 the variety and GL₂ both have dimension four, yet the stratum with at least two independent endomorphisms already gives at least two parameters.

## Layer 7: Local modality and deformation theory

### 7.1 Local orbit codimension for modules

Return to the unreduced representation scheme of §4.1 for a finite-dimensional algebra A. Write M for an n-dimensional module and ρ for its action. Prove Geiß’s smoothness criterion and its corollary [G96, §§3.3, 3.7], also [GP95, §1.9]. If Ext²_A(M,M) vanishes, the scheme is smooth at M and its local dimension is

    n² − dim End_A(M) + dim Ext¹_A(M,M).

If in addition End_A(M) = 𝕜, there is a Zariski open neighbourhood U of M on which all orbits have the same codimension. With codimension measured locally in the module scheme, prove

    codim(GLₙ·N) = dim Ext¹_A(M,M)        for all N ∈ U.

For the proof use Hochschild cochains with coefficients in End_𝕜(M), where a acts by postcomposition with ρ(a) on the left and precomposition with ρ(a) on the right. Identify their cohomology with self-Ext by tensoring the two-sided bar resolution over A with M and applying Hom_A(−,M). Use the contracting homotopy linear over the right copy of A to preserve exactness. Identify the tangent space by substituting ρ + εf with ε² = 0 in the action equations. This gives the 1-cocycles. Infinitesimal conjugations give the 1-coboundaries. The stabiliser is smooth by §4.1.

Prove that every tangent vector lifts to a formal arc when Ext² vanishes. At each order the multiplicativity defect is a 2-cocycle by associativity. Correct the next coefficient by a 1-cochain and check the unit equation. Include the following smoothness argument for use here and in §7.2.

At vanishing cohomology in degree i the two adjacent differential ranks sum to the full dimension in degree i. Both ranks remain constant on a neighbourhood, so the tangent dimension in degree i − 1 is constant there. Every tangent vector there comes from a formal arc. The arc factors through the reduction since 𝕜⟦t⟧ is reduced. Each component meeting this open has the common tangent dimension, as seen at a smooth point of its reduction off the other components. Apply the regularity criterion at closed points and smoothness over the perfect field. Shrink to the Schur locus in the second assertion. Use §1.1 on the saturation of this neighbourhood.

*Needs:* §§0.1–0.2, §1.1, §4.1; HochschildHomologyAndHKR §§1.2, 4.2–4.3; SchemeAndStackFoundations §0.7; Tau Ceti Zariski tangent spaces and regularity; Mathlib projective resolutions, formal power series and the smooth locus.

### 7.2 Local orbit codimension for algebra laws

Let A have dimension r ≥ 1. Use the scheme Algᵣ of pairs consisting of an associative bilinear multiplication on 𝕜ʳ and a two-sided unit u. The group GLᵣ acts by transport of both entries. Project to the space of nonzero vectors u and compare the reduction with §6.2. On a coordinate chart complete u to a basis and obtain a product with the fixed-unit space of laws. Compare orbits using the subgroup fixing e on that fibre. In particular, the changes in ambient and orbit dimension are both r.

Write HHⁱ(A) for Hochschild cohomology with coefficients in A. Prove the local result of Geiß and de la Peña [GP95, Propositions 1.4, 1.6 and Corollary 1.7], also [G96, §3.8]. If HH¹(A) = 0 = HH³(A), then some open neighbourhood U of the law of A has

    codim(GLᵣ·B) = dim HH²(A)        for all B ∈ U.

Substitute a first-order perturbation of multiplication into associativity to obtain the 2-cocycle condition. A 2-cocycle φ determines the unit variation uniquely as −φ(1,1). The orbit differential has image the 2-coboundaries and kernel the derivations.

1. When HH¹(A) vanishes, all derivations are inner. Conjugation by units gives a subgroup of automorphisms of dimension r − dim Z(A), since its kernel is the group of central units. This reaches the tangent dimension of the automorphism scheme, so the stabiliser is smooth. Prove that this holds nearby with the same orbit dimension, using the rank argument of §7.1 in degree one.
2. When HH³(A) vanishes, lift the multiplication along formal power series using the associativity obstruction in degree three. Left and right multiplication by the original unit are invertible modulo t and hence over 𝕜⟦t⟧. Use their inverses to obtain a unique new two-sided unit. Apply the smoothness argument of §7.1 in degree three.

On the intersection of these opens subtract the dimension of the orbit from the local dimension of Algᵣ. Both are constant after shrinking. Use §1.1 on the saturation. This result counts varying algebras. The number mₙ(A) in §6.2 counts modules over a fixed algebra.

*Needs:* §§0.1–0.2, §1.1, §§6.2, 7.1; HochschildHomologyAndHKR §§1.2, 3.2–3.3; Tau Ceti Hochschild cohomology, formal algebra deformations and Zariski tangent spaces; Mathlib formal power series and the smooth locus.

## Layer 8: Inertia stacks and very good quiver quotients

### 8.1 Inertia of the quotient

Let G act on a nonempty variety X over the algebraically closed field 𝕜. Use the full stabiliser scheme S from §0.2, possibly nonreduced, with action

    S = {(g,x) ∈ G × X | gx = x},      h·(g,x) = (hgh⁻¹,hx).

Identify the action groupoid on S with the inertia groupoid of the action on X. Prove the equivalence of stacks over [X/G]

    I([X/G]) ≃ [S/G].

Construct the map on objects with an automorphism and on arrows intertwining the automorphisms, first on trivialised torsors. Check the transition maps by conjugation and descend. Identify the projection with the map induced by S → X. Compare the diagonal self-pullback presentation of inertia with the object-and-automorphism presentation. This is the action case of [Stacks, 06PB]. Use the same big fppf site on both sides, transporting the site-level quotient to the stack over the base before taking inertia.

*Needs:* §0.2; SchemeAndStackFoundations §§1.14, 1.18–1.21; Tau Ceti action quotient and inertia.

### 8.2 The dimension of inertia

In the setting of §8.1 prove the inertia formula over 𝕜. Soibelman gives the description over ℂ [S, MPIM §2.2, p. 8, after Corollary 2.2.4].

    dim_G X = dim I([X/G]).

Keep the full scheme S for the stack equivalence. Apply the quotient dimension theorem to S, using its reduction only for computing dimensions. Apply `dim S = dim G + dim_G X` from §1.1 and subtract dim G. This computes the dimension of inertia, whereas the quotient stack itself has dimension `dim X − dim G`. The stack statement is for X itself. A general invariant constructible Y has a parameter count without having to choose a scheme structure for Y.

For equidimensional X include Soibelman’s good and very good criteria [S, §§2.1–2.2, Theorem 2.2.2 and Corollary 2.2.3]. For each nonempty X_s with s > 0 require the codimension of [X_s/G] in [X/G] to be at least s for goodness and strictly greater than s for very goodness. Prove the equivalent conditions.

- The quotient stack is good exactly when `dim_G X ≤ dim X − dim G`.
- It is very good exactly when `dim_G X_s < dim X − dim G` for every nonempty X_s with s > 0.

*Needs:* §§0.1–0.2, §1.1, §8.1; VirtualFundamentalClass §§0.2–0.3.

**Check.** For X a point and G = 𝔾ₘ the quotient stack has dimension −1. Its inertia is the quotient of 𝔾ₘ by conjugation and has dimension zero. This agrees with the unique orbit on the point [Stacks, 0AFR].

### 8.3 Very good quiver quotients

Return to a finite connected loopless quiver over 𝕜. Use the space R = Rep(Q,α) and full group G = G(α) of §4.2. For α nonzero construct the fppf quotient P = G/Δ𝔾ₘ by the central diagonal scalars and descend the action. Pull back the smooth scalar torsor G → P along the stabiliser of M to obtain Aut(M) → P_M. Thus `P_M ≃ Aut(M)/Δ𝔾ₘ` in every characteristic. The orbits and modality are unchanged. Include the two stack dimensions and the stabiliser formula

    dim [R/G] = p(α) − 1,        dim [R/P] = p(α),        dim P_M = dim End(M) − 1.

The two inertia stacks have equal dimension by §8.2. The full quotient [R/G] fails the good condition because its generic stabiliser has positive dimension.

Prove Soibelman’s sufficient criterion [S, MPIM Theorem 3.2.3 and the sentence following it, also Theorem 3.1.1 and the following sentence in the later author version]. In that statement G(α) denotes our P. Suppose α belongs to the fundamental region and

    p(α) > ∑_j p(βⱼ)

for every partition of α into two or more positive roots. Then [R/P] is very good.

We have `dim_P R ≥ gen_P R ≥ dim R − dim P = p(α)`. Thus a proper root partition with sum below p(α) cannot attain the maximum in §5.4. If the canonical decomposition had two or more summands, §5.4 and the strict hypothesis would put that same codimension below p(α). Thus a general representation is Schur. Its open locus has trivial P-stabiliser and contributes a top family of dimension p(α) to I(α). Any stratum of non-Schur indecomposables of the same modality would contribute another top family at a different orbit dimension. Kac’s multiplicity in §5.2 rules this out. The proper partitions are controlled by §5.3 and the strict inequalities. For every s > 1 conclude that

    dim {M ∈ R | dim End(M) = s} + s − 1 < dim R.

Apply §8.2 to the P-action with stabiliser dimension s − 1.

*Needs:* §§1.1, 1.5, §4.2, §§5.1–5.4, §§8.1–8.2; ReductiveGroups §3.3; VirtualFundamentalClass §§0.2–0.3.

**Check.** For the two-arrow Kronecker quiver and α = (1,1) the only proper root partition consists of the simple roots. Its sum is zero and p(α) = 1. In the scalar quotient the only positive-dimensional stabiliser occurs at the origin, of codimension two in R. Its dimension is one.

## Scope and ownership

This roadmap develops the orbit count on constructible sets, its quotient interpretations and the comparison of parameter spaces. The three applications are modality-regular actions, parameter counts for representations and the dimension of inertia. The first two layers suffice to define the number. The inertia interpretation needs neither a reductivity assumption nor Kac’s theorem.

Layer 3 includes the invariant theory used in the proofs of Vinberg and Popov. The Picard group formula for products in §3.0 covers normal varieties in arbitrary characteristic. Its smooth characteristic-zero specialisation agrees with [HeightsRationalPointsAndObstructions](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md) §3.8e. The integral affine quotient used in §3.2 belongs to ArithmeticGaloisRepresentations §1.11. Its extension to reducible and nonreduced schemes belongs to [LanglandsParameterStacks](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/LanglandsParameterStacks/README.md) §2.2. Here §§3.4 and 3.6 use the linearly reductive case directly through the coaction on the coordinate ring. The classification of visible representations and the theory of θ-groups lie outside its scope. For Kac’s theorem Layer 5 treats every nonzero dimension vector of a finite connected loopless quiver. It uses the combinatorial root system, leaving the Lie algebra realisation to the theory of Kac–Moody algebras. The stronger coefficient and constant-term theorems for Kac polynomials are outside the counting argument.

The Dynkin correspondence belongs to QuiverRepresentations §5.1. The specialised complex graded action and conormal symmetry belong to [QuiverRepresentationsPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/QuiverRepresentationsPartII/README.md) §§2.5–2.7. For that action the polynomial topology is the closed-point topology of the arrow space.

Layer 4 provides the common matrix descriptions for quivers and modules. The module bounds in Layer 6 start from tame families or a specified representation embedding. Full faithfulness enters only the strict wildness dimension bound. Semicontinuity and the numerical degeneration inequality concern each fixed module dimension. The component results use the representation equations with relations. Layer 7 uses the full schemes and unshifted cohomology to compute local orbit codimensions.

Layer 8 treats inertia and goodness for action quotients. Its general dimension formula uses the stabiliser strata of Layers 0–1. The quiver criterion also uses the counts in Layer 5 and the quotient by diagonal scalars.

### Reading alongside Crawley-Boevey

These lectures explain the representation-theoretic motivation. The results to prove are cited to publications in the numbered sections.

- [Geometry of representations of algebras](https://www.math.uni-bielefeld.de/~wcrawley/geomreps.pdf#page=25), §§5–6, pp. 25–29. Read the discussion of parameters and quivers with §§1.1, 4.2, 5.1–5.5 and 6.1.
- [Noncommutative Algebra 3](https://www.math.uni-bielefeld.de/~wcrawley/20noncommalg3/NA3-12.pdf#page=62), §§6.1–6.3, pp. 57–64. Compare the discussion of orbits, families and parameter bounds with §§0.2, 1.1, 2.1, 2.4 and 6.1–6.2.
- [Representations of Algebras 2](https://www.math.uni-bielefeld.de/~wcrawley/2526RAII/RA2.pdf#page=73), §7.3, pp. 70–72. Read the discussion of module varieties and top-dimensional families with §§1.5, 2.3, 4.1 and 6.3.

## Exact supplier contracts

### From Mathlib

- §§0.1–0.2 and 1.1 use `Over (Spec (.of k))`, `GrpObj`, `ModObj`, scheme points, `Topology.IsConstructible` and `topologicalKrullDim` with values in `WithBot ℕ∞`. Apply `AlgebraicGeometry.Scheme.Hom.isConstructible_image` to a quasi-compact morphism locally of finite presentation with quasi-compact quasi-separated target. Use finite type over a locally Noetherian base to obtain finite presentation.
- §§1.3, 2.2 and 3.0–3.6 use function fields of integral schemes, rational maps, transcendence degree, normalisation, affine and projective schemes and graded rings. The assertions about invariant fields and equivariant embeddings are targets here.
- In §§4.1–4.2 construct the matrix varieties and their actions using matrix and polynomial evaluation, `Module.finrank`, `Paths.lift`, `CategoryTheory.Indecomposable` and finite biproducts.
- Layer 5 also uses finite field extensions and Frobenius, orbit counting for finite groups and integer partitions. Use trace duality for rectangular matrices in §5.5.
- In §§6.1–6.2 use matrix and polynomial evaluation. Section 6.1 also uses free associative algebras and bimodule tensor products.
- §§6.3–6.5 use polynomial specialisation, ranks of matrices, Noetherianity of the coordinate rings, normalisation of curves and completion at a closed point. Establish the curve specialisation argument for affine varieties in §6.4. Use the finite presentation of the action equations in each dimension.
- §§7.1–7.2 use `CategoryTheory.ProjectiveResolution.extLinearEquivCohomologyClass` for linear self-Ext, power series with matrix or multilinear coefficients, local rings and `AlgebraicGeometry.Scheme.Hom.dense_smoothLocus_of_perfectField` on the reduction. The comparison between cocycles and tangent vectors is a target here.

### From Tau Ceti

- §§0.1 and 8.2 use `AlgebraicGeometry.Scheme.Hom.topologicalKrullDim_eq_iSup_height_add_fiber` and `topologicalKrullDim_eq_add_of_fiber` over a field for locally finite type schemes. Pass to the reduced locally closed pieces of source and target before using a constant-fibre formula.
- §0.2 uses `TauCeti.SchemeAction.orbit`, `orbit_inter_closedPoints`, `orbitClosure`, `orbitScheme`, `TauCeti.stabilizer`, `TauCeti.SchemeAction.isPullback_stabilizer_baseChange` and `topologicalKrullDim_orbitScheme_add_stabilizer`. The comparison with a whole family of stabilisers and its dimension strata belongs here.
- For §§3.4 and 3.6 use `TauCeti.ComoduleAlgebra.finiteType_coinvariants` and `TauCeti.ComoduleAlgebra.comap_map_coinvariants` over a field. Lift invariant functions by `TauCeti.Comodule.Hom.exists_fixed_preimage_of_isLinearlyReductive`. In §3.4 the characteristic is zero. The application in §3.6 is to a torus in arbitrary characteristic.
- For finite normalisation of integral varieties in §§3.0 and 6.4 use `TauCeti.AlgebraicGeometry.isFinite_fromNormalization_fromSpecStalk_genericPoint_of_locallyOfFiniteType`. Lift the action to the normalisation in the equivariant cases.
- In §5.1 use `Matrix.exists_isUnit_mul_map_iterateFrobenius_eq` over the algebraic closure, with the positive Frobenius exponent of the chosen finite field.
- §§4.2 and 5.1–5.5 use `TauCeti.QuiverRep`, `TauCeti.IsFinDim`, `TauCeti.dimVector` and, in `TauCeti.QuiverRep`, `homEquivKerDifferential`, `exists_indecomposable_iso_biproduct` and `exists_equiv_iso_of_iso_biproduct`. Use `TauCeti.titsForm`, `titsPolarForm` and `vertexPreReflection` on the integral vertex lattice.
- For §5.5 use `TauCeti.QuiverRep.momentMap` and `TauCeti.QuiverRep.momentMap_def` on `Quiver.Symmetrify Q`. At λ = 0 use `TauCeti.QuiverRep.exists_algHom_comp_preprojectiveMk_eq_toEnd_iff` for factorisation through the preprojective algebra.
- §§6.1 and 6.4 use `TauCeti.exists_indecomposable_iso_biproduct` for finite-length modules. Identify a finite biproduct in the module category with a block sum in chosen bases.
- §6.2 uses `Module.Grassmannian.scheme R M n` for the coordinate ring R of the laws and the underlying free R-module M of n copies of the universal algebra. Use `schemeStableLocus` for each left multiplication by a basis element. Intersect these finitely many closed conditions. Use `chartOpenCover`, `classifiedQuotientπ` and `isProper_toSpec` for the charts, quotient and projection.
- §§6.4–6.5 reuse the Grassmannian charts for decompositions and for the sum of the images of the three loops. Use `TauCeti.pathAlgebra`, `TauCeti.QuiverRep.toEnd` and `TauCeti.IsAdmissibleIdeal.finiteDimensional_quotient`. Require a two-sided ideal. Use admissibility for the finite-dimensional presentation in §6.5.
- §§7.1–7.2 use `TauCeti.AlgebraicGeometry.ZariskiTangentSpace` and `isRegularLocalRing_stalk_iff_finrank_zariskiTangentSpace_eq_coheight` in that namespace. For finite type over a perfect field use `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`.
- Use `TauCeti.hochschildBimoduleCocycles` and `TauCeti.hochschildBimoduleCohomology` in §§7.1–7.2. In §7.2 use `TauCeti.isAlgebraDeformationOfOrder_one_iff` and `TauCeti.IsAlgebraDeformationOfOrder.exists_isFormalAlgebraDeformation` for the associative product. Prove the unit comparison here.
- §8.1 uses `CategoryTheory.Over.actionQuotient`, `CategoryTheory.ModObj.actionQuotient.twoFiberProductEquivalence` and `TauCeti.AlgebraicGeometry.StackInGroupoids.inertia`. The quotient lives on the site over the base. Construct the comparison with the stack over that base, preserving the diagonal and its 2-pullback.

### From ReductiveGroups

[ReductiveGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ReductiveGroups/README.md) supplies rational representations and comodules (Layer 1) for §§3.0–3.4 and 4.1–4.2, closed subgroup schemes and components (§§3.1, 3.5) for §§1.2–1.3, 2.1 and 3.1, and characters and weights of tori (§§4.2–4.3) for §§3.0–3.2. For §3.0 use the quotient by the unipotent radical (§3.3 and Layer 5) and the regular sections for successive vector-group torsors in characteristic zero (§6A.1). For §§3.2–3.4 use Lie–Kolchin and the unipotent radical (Layer 5), reductivity and exactness of invariants in characteristic zero (§§6.1–6.2), Borel subgroups, minimal parabolics and Bruhat charts (§§7.1–7.4 and Layer 7C).

For §3.5 use the character and cocharacter lattices, complete reducibility, the highest weight line and uniqueness of a simple module of given highest weight (§§4.2–4.3, 6.2, 7.2, 10A and 10B). For §3.6 use closed subgroups and quotient sheaves, the structure of tori, a filtration of the unipotent radical, reductive quotients and root subgroups (§§3.1, 3.3, 3.5, 4.1–4.3, Layer 5 and §§6.1, 7.1–7.2). Use the normal subgroup quotient in §3.3 of that roadmap for the scalar quotient in §8.3 here.

### From AdditivePolynomialsAndWoundUnipotentGroups

For §3.0 in positive characteristic use [AdditivePolynomialsAndWoundUnipotentGroups](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/AdditivePolynomialsAndWoundUnipotentGroups/README.md) §§4.2–4.3. Over 𝕜 the smooth connected unipotent radical is split, is an affine space as a variety and has trivial torsors over affine schemes.

### From GroupSchemesOverABase

For §3.0 use [GroupSchemesOverABase](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/GroupSchemesOverABase/README.md) §6.2 for the Picard group of the split reductive quotient. Prove compatibility with field extension using its character lattices. Section 6.3 of that roadmap also uses affine-space invariance. The proof for the quotient belongs to §3.0 here.

### From EquivariantIntersectionTheory

For §3.0 use the linearisation and equivariant Picard group of [EquivariantIntersectionTheory](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/EquivariantIntersectionTheory/README.md) §1.1 and its §1.3 obstruction sequence for connected H and reduced Y. Use its exactness at Pic(Y). The product computation and annihilation of the obstruction belong here.

### From ArithmeticGaloisRepresentations

For the power lifting in §3.2 use the **Reductive quotients over fields and DVRs** part of [ArithmeticGaloisRepresentations](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ArithmeticGaloisRepresentations/README.md) §1.11. Its field case separates disjoint invariant closed subsets of an integral affine variety. Apply it to two fixed points of a finite-dimensional rational representation.

### From QuiverRepresentations

[QuiverRepresentations](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/RepresentationTheory/QuiverRepresentations/README.md) §§1.1, 2.1 supply vertex spaces, isomorphisms and finite decompositions for §§4.2 and 5.1–5.3. Use §4.2 of that roadmap for sink and source reflection functors, their inverse equivalences away from the simple and the change of dimension vector in §5.1. For §§5.4–5.5 use its §4.1 for the cokernel description of Ext¹ and the Euler identity, including orientations with cycles. For §§6.4–6.5 use §§0.1, 1.1, 2.1 and 3.2 of that roadmap for path multiplication, vertex spaces, decompositions and admissible presentations. The Tits form computation for a path algebra in §5.4 is confined to the case without relations. Compatibility with finite extensions and the counting argument belong here.

### From BiserialAlgebras

[BiserialAlgebras](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/README.md) §0.2 supplies the predicate `IsTame` and its matrix interpretation used in §§6.1 and 6.3. For each dimension take finitely many families, free of that rank over the polynomial ring in one variable, covering indecomposables up to finitely many exceptions. Use its commutant idempotent test and change-of-basis criterion. The minimum over coverings for a fixed d belongs to §6.3.

### From HochschildHomologyAndHKR

[HochschildHomologyAndHKR](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/HochschildHomologyAndHKR/README.md) §1.2 supplies the cochain conventions for §§7.1–7.2. Use §§4.2–4.3 for the two-sided bar resolution and its contraction over the right copy of A in §7.1. Tensor with M and compare with self-Ext here. Use §§3.2–3.3 for the centre and derivations modulo inner derivations in §7.2.

### From McKaySkewGroup

[McKaySkewGroup](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/McKaySkewGroup/README.md) §5.1 supplies the deformed preprojective relation for §5.5. Translate each product to the left-module convention and compare the vertex relation with the incoming minus outgoing formula. The projection, lifting criterion and dimensions are proved here.

### From SchemeAndStackFoundations

[SchemeAndStackFoundations](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SchemeAndStackFoundations/README.md) §0.7 supplies local and fibre dimension for §§0.1–0.2, 2.3, 6.2 and 7.1. Use §0.9a for constructibility of fibre dimensions in §§0.1 and 5.2. For §5.2 use §§0.7–0.9 for dimensions under field extension, spreading out finitely presented data and persistence of geometric irreducibility on a dense open.

For §1.3 use `IsGeometricQuotient` from §1.17, `generic_flatness` from §4.12 and `pushforwardAlgebra_baseChange` from §0.1. The existence of the dense open quotient and the finite partition belong here.

For §3.0 use Hartogs extension across codimension at least two (§0.6) and the injection of the Picard group into the divisor class group, with excision for divisors (§3.4). Apply these results to normal integral schemes of finite type over any field extension of 𝕜.

For §3.6 use torsors and contracted products from §§1.13, 1.15–1.16. Prove the required representability by varieties here. Sections 1.14 and 1.18–1.21 supply groupoid stabilisers, stackification, 2-fibre products, algebraicity, inertia and quotient stacks with their torsor interpretation for §8.1.

### From SieveMethodsAndPrimePatterns

[SieveMethodsAndPrimePatterns](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SieveMethodsAndPrimePatterns/README.md) §5.4, “Uniform algebraic point counts” (`SieveLangWeil.lang_weil_uniform`), supplies the upper estimates and the Lang–Weil estimate for a geometrically integral piece of a fixed presentation in §5.2.

### From ExponentialSumsAndCircleMethodPartII

[ExponentialSumsAndCircleMethodPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/ExponentialSumsAndCircleMethodPartII/README.md) §8.10 supplies the implication from a uniform bound over all finite extensions to a bound on dimension in §5.2. Apply it separately to the finitely many locally closed pieces.

### From VirtualFundamentalClass

[VirtualFundamentalClass](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/VirtualFundamentalClass/README.md) §§0.2–0.3 supply atlas-independent stack dimension, invariance under equivalence and the formula `dim [S/G] = dim S − dim G` for §§8.2–8.3. Use signed dimensions even when the final parameter count is nonnegative.

## References

The publications below supply the mathematical targets. Where a locator follows an author’s version, the entry identifies that version.

### Orbits, quotients and invariant theory

- **[Ros]** M. Rosenlicht, [Some basic theorems on algebraic groups](https://doi.org/10.2307/2372523), Amer. J. Math. 78 (1956), 401–443, Theorem 2. See also A remark on quotient spaces, An. Acad. Brasil. Ciênc. 35 (1963), 487–489.
- **[F]** R. Farnsteiner, [Commuting varieties for nilpotent radicals](https://doi.org/10.1017/S0013091518000640), Proc. Edinburgh Math. Soc. (2) 62 (2019), 559–594, §2.3, especially Lemma 2.3.1.
- **[GN]** G.-M. Greuel and H. D. Nguyen, [Right simple singularities in positive characteristic](https://doi.org/10.1515/crelle-2013-0118), J. reine angew. Math. 712 (2016), 81–106. See §2 and Appendix A, Propositions A.2 and A.7 in the [author version](https://arxiv.org/abs/1206.3742).
- **[V]** È. B. Vinberg, [Complexity of action of reductive groups](https://doi.org/10.1007/BF01077308), Funct. Anal. Appl. 20 (1986), 1–11. See the [original](https://www.mathnet.ru/eng/faa1244), pp. 1–13, opening example, Theorems 1–3 and §2, Proposition 1.
- **[PV]** V. L. Popov and È. B. Vinberg, [Invariant theory](https://doi.org/10.1007/978-3-662-03073-8_2), Algebraic Geometry IV, Encyclopaedia Math. Sci. 55 (1994), 123–278, §§1.4, 2.3, 3–4, 5.2, 6.10.
- **[Akh]** D. N. Akhiezer, [On the modality and complexity of actions of reductive groups](https://doi.org/10.1070/RM1988v043n02ABEH001715), Russian Math. Surveys 43:2 (1988), 157–158, (1) and Theorem 2.
- **[P18]** V. L. Popov, [Modality of representations, and packets for θ-groups](https://doi.org/10.1007/978-3-030-02191-7_16), Lie Groups, Geometry, and Representation Theory, Progr. Math. 326 (2018), 459–479. Theorem 2.5, Example 2.8, Definition 2.9 and Theorem 2.10 in the [author version](https://arxiv.org/abs/1707.07720v1).
- **[P21]** V. L. Popov, [Algebraic groups whose orbit closures contain only finitely many orbits](https://doi.org/10.1007/s00031-020-09633-w), Transformation Groups 26 (2021), 671–689. See Theorems 1–3, §§3, 5–7, Lemmas 2–4 and Proposition 2 in the [author version](https://arxiv.org/abs/1707.06914v2).
- **[Kn93]** F. Knop, [Über Bewertungen, welche unter einer reduktiven Gruppe invariant sind](https://doi.org/10.1007/BF01444891), Math. Ann. 295 (1993), 333–363, Theorems 2.1 and 2.2(2)–(3).
- **[Kn]** F. Knop, [On the set of orbits for a Borel subgroup](https://doi.org/10.1007/BF02566009), Comment. Math. Helv. 70 (1995), 285–309, §2, Lemma 2.1, Theorems 2.2–2.3 and Corollaries 2.4–2.6.
- **[Br15]** M. Brion, [On linearization of line bundles](https://www.ms.u-tokyo.ac.jp/journal/abstract_e/jms220104_e.html), J. Math. Sci. Univ. Tokyo 22 (2015), 113–147. See [§2](https://arxiv.org/pdf/1312.6267#page=4), Lemma 2.3, Proposition 2.10, Lemmas 2.12–2.13 and Theorem 2.14.
- **[Br18]** M. Brion, [Linearization of algebraic group actions](https://www-fourier.univ-grenoble-alpes.fr/~mbrion/lin_rev.pdf#page=36), Handbook of Group Actions IV, Adv. Lect. Math. 41 (2018), 291–340. See Proposition 3.2.6, Lemma 4.1.1, Propositions 5.1.2–5.1.3, Theorems 5.2.1 and 5.3.3 and Corollary 5.3.6.
- **[Su]** H. Sumihiro, [Equivariant completion](https://doi.org/10.1215/kjm/1250523277), J. Math. Kyoto Univ. 14 (1974), 1–28, Theorem 1, Lemma 8 and Corollary 2 (p. 8). See also [Kn93, Theorem 2.1] and [P21, proof of Lemma 4].

### Representations and parameter counts

- **[K80]** V. G. Kac, [Infinite root systems, representations of graphs and invariant theory](https://doi.org/10.1007/BF01403155), Invent. Math. 56 (1980), 57–92. See §2.2, p. 71 for μ, and §§2–3 for the counting argument.
- **[K82]** V. G. Kac, [Infinite root systems, representations of graphs and invariant theory, II](https://doi.org/10.1016/0021-8693(82)90105-3), J. Algebra 78 (1982), 141–162, §§1–4, Theorems A–C, especially p. 146, §3, Remark 5 and §4, (9)–(10), Propositions 3(a), 4(a) and Corollary 1.
- **[K83]** V. G. Kac, [Root systems, representations of quivers and invariant theory](https://doi.org/10.1007/BFb0063236), Invariant Theory (Montecatini, 1982), Lecture Notes in Math. 996 (1983), 74–108. For §1.15 see the account in [CB13].
- **[Hen]** L. Hennecart, [Isotropic cuspidal functions in the Hall algebra of a quiver](https://doi.org/10.1093/imrn/rnz173), Int. Math. Res. Not. IMRN 2021 (15), 11514–11564. See [Theorems 2.5 and 2.12 and Figure 1](https://arxiv.org/pdf/1903.04378#page=6) and §4.3.1, Theorem 4.4(2) in the [author version](https://arxiv.org/pdf/1903.04378#page=16).
- **[CB]** W. Crawley-Boevey, [Geometry of the moment map for representations of quivers](https://doi.org/10.1023/A:1017558904030), Compos. Math. 126 (2001), 257–293, pp. 265–267. See [Theorem 3.3, Lemma 3.4, Lemmas 4.1–4.3 and Theorem 4.4](https://www.math.uni-bielefeld.de/~wcrawley/moment4.pdf#page=10) in the author version.
- **[CB10]** W. Crawley-Boevey, [Kac’s theorem for weighted projective lines](https://doi.org/10.4171/JEMS/232), J. Eur. Math. Soc. 12 (2010), 1331–1345, especially [pp. 1342–1343](https://ems.press/content/serial-article-files/31745?nt=1#page=12).
- **[CB13]** W. Crawley-Boevey, [Kac’s theorem for equipped graphs and for maximal rank representations](https://doi.org/10.1017/S001309151200034X), Proc. Edinburgh Math. Soc. (2) 56 (2013), 443–447, [§2, p. 444](https://www.math.uni-bielefeld.de/~wcrawley/ems11136_pp443-447.pdf#page=2).
- **[CS]** W. Crawley-Boevey and J. Schröer, [Irreducible components of varieties of modules](https://doi.org/10.1515/crll.2002.100), J. reine angew. Math. 553 (2002), 201–220, Theorems 1.1–1.2, Lemma 4.3, §§2, 6–8, 11 and Remark 12.2. See the [author version](https://www.math.uni-bonn.de/people/schroer/preprints/irr.pdf).
- **[GS]** C. Geiß and J. Schröer, [Extension-orthogonal components of preprojective varieties](https://doi.org/10.1090/S0002-9947-04-03555-X), Trans. Amer. Math. Soc. 357 (2005), 1953–1962. See the end of §2.3, pp. 3–4 of the [author version](https://www.math.uni-bonn.de/people/schroer/preprints/extorthog.pdf#page=4), whose title uses “nilpotent varieties”.
- **[LW]** S. Lang and A. Weil, [Number of points of varieties in finite fields](https://doi.org/10.2307/2372655), Amer. J. Math. 76 (1954), 819–827.

### Module families and algebra laws

- **[dP91]** J. A. de la Peña, [On the dimension of the module-varieties of tame and wild algebras](https://doi.org/10.1080/00927879108824229), Comm. Algebra 19 (1991), 1795–1807. For the numbering see [dPS, p. 295, reference 14] and [G, p. 13, reference 17].
- **[dPS]** J. A. de la Peña and A. Skowroński, [Geometric and homological characterizations of polynomial growth strongly simply connected algebras](https://doi.org/10.1007/s002220050100), Invent. Math. 126 (1996), 287–296, §4, proof of Theorem A, p. 295.
- **[GP93]** C. Geiß and J. A. de la Peña, [An interesting family of algebras](https://doi.org/10.1007/BF01194235), Arch. Math. 60 (1993), 25–35, §1.2, Lemma, p. 27.
- **[GP95]** C. Geiß and J. A. de la Peña, [On the deformation theory of finite dimensional algebras](https://doi.org/10.1007/BF02567817), Manuscripta Math. 88 (1995), 191–208, Propositions 1.4 and 1.6, Corollary 1.7 and §1.9.
- **[G96]** C. Geiß, [Geometric methods in representation theory of finite-dimensional algebras](https://www.matem.unam.mx/~christof/preprints/geomet3.pdf), Representation Theory of Algebras and Related Topics, CMS Conf. Proc. 19 (1996), 53–63, §§3.3, 3.7–3.8, 4.2–4.3.
- **[dP]** J.-A. de la Peña, [Degenerations of algebras](https://doi.org/10.1007/978-3-031-12288-0_8), Representations of Algebras, Algebra and Applications 30 (2022), 195–217, §§8.3.5–8.3.6, pp. 205–206.
- **[CB95]** W. Crawley-Boevey, [Tameness of biserial algebras](https://doi.org/10.1007/BF01198070), Arch. Math. 65 (1995), 399–407, Lemma 3.
- **[G]** C. Geiß, [On degenerations of tame and wild algebras](https://doi.org/10.1007/BF01193544), Arch. Math. 64 (1995), 11–16. Use Proposition 1 on p. 12, the estimate for a wild witness in the proof of Proposition 2 and the example on p. 13. See the [author’s publication list](https://www.matem.unam.mx/~christof/preprints/publications.html) for scans of [G] and [GP93].
- **[H]** Y. Han, [Is tame open?](https://doi.org/10.1016/j.jalgebra.2004.10.018), J. Algebra 284 (2005), 801–810, Lemma 1. See the [author version](https://arxiv.org/pdf/math/0403087#page=3).
- **[Gab]** P. Gabriel, [Finite representation type is open](https://doi.org/10.1007/BFb0081219), Representations of Algebras, Lecture Notes in Math. 488 (1975), 132–155, Lemma 3.2. See [G, proof of Proposition 1] for its use in the projection argument.

### Inertia and geometric foundations

- **[S]** A. Soibelman, [Parabolic bundles over the projective line and the Deligne–Simpson problems](https://doi.org/10.1093/qmath/hav041), Q. J. Math. 67 (2016), 75–108. See [MPIM 2014-49](https://archive.mpim-bonn.mpg.de/id/eprint/667/1/preprint_2014_49.pdf#page=12), §§2.1–2.2, especially printed p. 8 immediately after Corollary 2.2.4. For quivers see [MPIM §3.2](https://archive.mpim-bonn.mpg.de/id/eprint/667/1/preprint_2014_49.pdf#page=14), Lemma 3.2.1 and Theorem 3.2.3. Compare [Theorem 3.1.1 and the sentence following it](https://arxiv.org/pdf/1310.1144#page=13) in the later author version.
- **[Stacks]** The Stacks Project. For closed points and images see [0478](https://stacks.math.columbia.edu/tag/0478), [01TB](https://stacks.math.columbia.edu/tag/01TB), [054K](https://stacks.math.columbia.edu/tag/054K). For the Picard group of affine space over a field see [0BDA](https://stacks.math.columbia.edu/tag/0BDA). For geometric quotients and flatness see [04AE](https://stacks.math.columbia.edu/tag/04AE), [052A](https://stacks.math.columbia.edu/tag/052A), [01UA](https://stacks.math.columbia.edu/tag/01UA), [02KH](https://stacks.math.columbia.edu/tag/02KH). For dimension see [05F9](https://stacks.math.columbia.edu/tag/05F9), [0B2L](https://stacks.math.columbia.edu/tag/0B2L), [02FZ](https://stacks.math.columbia.edu/tag/02FZ). For geometric irreducibility see [0559](https://stacks.math.columbia.edu/tag/0559). For stabilisers and algebraic groups see [03LM](https://stacks.math.columbia.edu/tag/03LM), [045X](https://stacks.math.columbia.edu/tag/045X). For inertia and quotient dimension see [06PB](https://stacks.math.columbia.edu/tag/06PB), [0AFR](https://stacks.math.columbia.edu/tag/0AFR).
