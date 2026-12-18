# Roadmap: K-theory of schemes, localisation and operations

**Summary.** The algebraic K-theory of a scheme is built from its perfect complexes. These are complexes of sheaves of modules that are, locally on the scheme, quasi-isomorphic to bounded complexes of finite locally free sheaves; a perfect complex need not have such a representative globally. The theory built this way extends to all quasi-compact and quasi-separated ("qcqs") schemes, and the scheme K-theory constructions and their functoriality use qcqs schemes throughout.

This roadmap constructs that theory as a spectrum `𝕂(X)` whose homotopy groups `Kₙ(X)` are defined for every integer n, negative ones included. It adds supports and proper transfers, proves the structural theorems from localisation to the blowup formula, and constructs the operations that relate K-theory to cycles. A second thread constructs the supported Witt-vector K-theory needed for determinant and degree maps on perfect schemes. The final cycle comparisons concern ordinary schemes.

Four results show its range. The first is about global models. Suppose X is qcqs and has the resolution property: every quasicoherent sheaf of finite type is a quotient of a finite locally free sheaf. Then every perfect complex on X is isomorphic in the derived category to a globally bounded complex of finite locally free sheaves. Without the hypothesis this can fail. On affine n-space with a doubled origin, n ≥ 2, the skyscraper at one origin is perfect but has no such representative, and there vector-bundle K₀ is ℤ while perfect K₀ is ℤ².

The second is the localisation theorem. Let X be qcqs, U a quasi-compact open subscheme and Y its closed complement, and write `𝕂(X on Y)` for the K-theory of perfect complexes on X that vanish on U. Then `𝕂(X on Y) → 𝕂(X) → 𝕂(U)` is a fibre sequence, so its long exact sequence runs through every integer degree, with no surjectivity assumption on K₀.

The third is Bloch's formula. Let X be regular, Noetherian and finite-dimensional, and suppose its local rings have the Gersten property: the Gersten complex, built from the K-groups of the residue fields of their primes, is exact. Then `Hᵖ(X,𝒦_p) ≅ CHᵖ(X)`, where `𝒦_p` is the Zariski sheaf of K-groups; in degree one this is `H¹(X,O×)=Pic(X)=CH¹(X)`. The roadmap proves the Gersten property for regular semilocal localizations of finite-type algebras over a field, so the formula holds unconditionally for regular schemes of finite type over a field.

The fourth is van der Kallen's homology stability for general linear groups, which the operations on higher K-groups need. Let R be a ring satisfying Bass's stable range condition `SR_(s+2)` for some s ≥ 0, and put e = max(1,s). The map `H_m(GL_n(R);ℤ) → H_m(GL_(n+1)(R);ℤ)` induced by g ↦ diag(g,1) is onto for n ≥ 2m+e−1 and bijective for n ≥ 2m+e, as is the map to the stable group GL(R). A commutative Noetherian ring of Krull dimension at most d allows s = d. A ring whose quotient by its Jacobson radical is semisimple, commutative or not, allows s = 0.

The roadmap builds on GeneralAlgebraicKTheory for the K-theory of categories and its localisation theorems, and on EnhancedDerivedSheaves for enhanced derived categories and their perfect subcategories. SchemeAndStackFoundations provides the scheme geometry, among it Chow groups and the geometric Chern character, and AlgebraicKTheory provides Bass's stable range. Among the roadmaps that use this one, MotivicEtaleKTheory takes its scheme descent, operations and weights.

Layer 1 compares perfect complexes with strict, complicial and Frobenius models and proves the representative theorem. Layer 2 defines connective, nonconnective and coherent K-theory with pullbacks and proper transfers. Layer 3 adds supports, localisation and the Witt-vector support theory. Layer 4 proves Zariski and Nisnevich descent and develops Gersten complexes and Bloch's formula. Layer 5 shows that the K-theory of the projective bundle of a rank r vector bundle on X is a product of r copies of `𝕂(X)`, and proves the blowup formula. Layer 6 constructs products and Adams operations `ψᵏ`. For X regular Noetherian and finite-dimensional with an ample family of line bundles, it splits `Kₘ(X)⊗ℚ` into pieces of weight i, on which `ψᵏ` acts as multiplication by `kⁱ`. Layer 7 compares these operations with cycles and constructs Chern classes on higher K-theory, with values in every cohomology theory satisfying a projective bundle and a divisor condition.

## How to read the build

Layer 1 compares the supplied perfect categories with strict, complicial and Frobenius models and proves finite descent. Layer 2 applies categorical K-machines, constructs transfers and proves bounded proper-support and projective approximation applications. Layer 3 first proves extension and exactness up to retracts, then uses Frobenius localisation directly, before the Bass construction. Its Witt completion and regular-perfection calculations use the same support theory. Layer 4 establishes spectral descent and support towers, distinguishes perfect coniveau from coherent coniveau, proves Gersten in the listed cases and develops v-hyperdescent for perfect and Witt categories from the supplied h-descent. Layer 5 proves the geometric K-projective formula, scheme Bass comparison and blowup formula. Layer 6 constructs products and operations with their abstract λ-ring, integral representation, stability and weighted-filtration bridges; its stability bridge includes van der Kallen's homology stability for general linear groups and its comparison with the stable group, through the homology of a directed union of subgroups. Its abstract special λ-ring theory and projective pre-λ structure precede §6.3’s representation proof of affine specialness; the concrete nonunital and higher-operation applications use that theorem. Layer 7 compares those operations and spectral transfers with cycles, geometric Chern characters, Riemann–Roch and excess intersection, and constructs Chern classes out of higher K-theory with values in every cohomology theory satisfying the projective bundle and divisor conditions of §7.3a.

`Suggested.lean` states §1.6’s global strict-representative theorem, `IsPerfectComplex.exists_strictlyPerfect`, using the predicates `IsStrictlyPerfect` and `IsPerfectComplex` on Mathlib’s complexes of module sheaves, and §6.7’s homology stability of general linear groups in its Noetherian and semilocal forms, `groupHomology_stabilizeGL_of_ringKrullDim_le` and `groupHomology_stabilizeGL_of_isSemisimpleRing`. The resolution-property hypothesis is the finite locally free quotient condition of §1.6. The stable-range form of the stability theorem is not stated there, because the pins have no stable-range predicate. The enhanced categories, K/G spectra, operations and cycle-comparison carriers needed for the other headline theorems are absent at the library pins; those results are specified below. The geometric sign computations use their actual K-theoretic objects in the README.

## Conventions

“qcqs” means quasi-compact and quasi-separated. A scheme is arbitrary in the elementary strict-complex, pseudo-coherence and Tor-amplitude targets unless a target adds hypotheses. Targets valued in the supplied `PerfectDerived X` require X qcqs, including the strict-model membership comparisons. The scheme K-theory constructions and their functoriality use qcqs schemes throughout. A closed support is a closed subset `Z⊂X`; assume `X∖Z` quasi-compact whenever the supported localisation, extension or finite-descent argument uses this. Supports do not specify a closed subscheme structure. Noetherian hypotheses on G-theory, finite dimension for convergence, regularity for Cartan equivalence, and resolution properties for global strict models are stated separately.

Complexes are cochain complexes of `X.Modules`, indexed by `ℤ`, with differential raising degree. The shift satisfies `E[n]ⁱ=Eⁱ⁺ⁿ` and changes the differential by `(−1)ⁿ`. `Cone(A→B)` has `Bⁱ⊕Aⁱ⁺¹` in degree i. In particular `R —s→ R` in degrees −1,0 has Euler class `[coker s]−[ker s]`; `Cone(A→0)=A[1]` has class `−[A]`. A strictly perfect complex is globally bounded with finite locally free terms. Perfectness is a local derived property and does not include a global vector-bundle representative. Tor intervals are cohomological: `k⊗ᴸ_{k[x]}k` is `k⊕k[1]`, with amplitude `[−1,0]` over k and `[−2,0]` when retained as a `k[x]`-object.

Write `K(X)` for connective perfect K-theory and `𝕂(X)` for the nonconnective Frobenius-model spectrum. Set `Kₙ(X)=πₙ𝕂(X)` for `n∈ℤ`; these groups agree with connective K in nonnegative degrees. Use `K(X on Z)` for connective supported K-theory and set `Kₙ^Z(X)=πₙ𝕂(X on Z)` for every integer n. For a morphism f: X′→X, write `𝕂(f)=fib(𝕂(X)→𝕂(X′))` and `Kₙ(f)=πₙ𝕂(f)`; the separately named relative spectrum of connective theories is `K(f)=fib(K(X)→K(X′))`. The natural comparison of these relative spectra is an isomorphism on homotopy groups in degrees n≥0; the fibre of connective spectra need not itself be connective. `G(X)` is connective coherent K-theory of a Noetherian scheme, with zero negative extension. Contravariant `f*` always denotes derived pullback on K. Proper `f_*` means `Rf_*` and is licensed on K only by a perfectness-preservation theorem, and on G by bounded coherent preservation. In diagrams use `Lf*` and `Rf_*` to distinguish directions.

Orient localisation so `∂[s]=[Cone(s)]` for a nonzerodivisor; for a DVR O with uniformizer π and residue field k this gives `∂[π]=[k]=1`. With the product `x·y` in that order, the boundary is right-linear: `∂(x·j*y)=∂x·y`. On the left, `∂(j*y·x)=(−1)^{deg y}y·∂x`. Thus `∂([π]·[u])=[ū]` and `∂([u]·[π])=−[ū]` for `u∈O×`. The alternative degree normalization `∂′ₙ=(−1)^{n−1}∂ₙ` is left-linear. Mathlib's `Ring.ordFrac` takes values in the multiplicative type `ℤᵐ⁰`; passage to an additive order on nonzero elements is explicit. Never identify that codomain with `ℤ` by coercion.

The quotient convention is `P(E)=Proj_X(Sym E)`, with `π*E↠O(1)`, so `rank(E)=r` gives fibres `P^{r−1}`. Use the ordered basis `O,O(−1),…,O(1−r)`. On P¹, `[O(m)]=(m+1)[O]−m[O(−1)]`; rank is the sum of the two coefficients and Euler characteristic is the first. Sub-line flags use `P_quot(E∨)`. For a blowup along a regular immersion with conormal `J/J²`, the exceptional divisor is `P_quot(J/J²)`, `O_{X′}(1)=O_{X′}(−E)`, and its normal line is `O_E(−1)`. These conventions imply `i′_*[O_E(−1)]=[O_{X′}(E)]−1`.

The tensor product on `⊕Kₙ` adds homological degrees and is graded-commutative. The auxiliary λ-algebra used on higher K-groups sets products of two positive-degree terms to zero; it is a different product. The binomial rank augmentation takes values in locally constant integers, including disconnected schemes. Higher `λᵏ`, `k≥1`, are additive; on a unit loop, `λᵏ[u]=(−1)^{k−1}[u]` and `ψᵏ[u]=k[u]`. The full γ-filtration is generated by weighted products, including coefficient weights; vanishing of individual `γᵏ` does not itself prove a full integral filtration bound.

Rational weight projectors are formed only after inverting their nonzero integer eigenvalue differences. Finite-coefficient decompositions use an odd prime `ℓ`, a fixed exponent `ℓ^ν`, a primitive root modulo `ℓ`, and the integral endpoint and Bockstein hypotheses specified in Layer 6; rational endpoint decompositions are insufficient. For closed immersions the Bott correction uses the conormal bundle. The leading Chern class of `O_Z` in codimension c is `(−1)^{c−1}(c−1)![Z]`. The divisor complex `O(−D)→O` fixes the positive coefficient in codimension one. Chern classes out of higher K-theory are indexed by (weight, K-degree): `c_{i,j}:K_j(X)→H^{2i−j}(X,Γ(i))`, and `ch_{i,j}` likewise. Sources indexed by (K-degree, weight), or by the cohomological degree `2i−j` in place of j, are translated to this order.

Choose universes before the K-construction. Pass from essentially small derived perfect categories to small models, and prove change-of-universe invariance. Do not assert that all chain representatives form an essentially small category: arbitrary acyclic summands obstruct that assertion.

## Layer 1: Perfect complexes and their models

### 1.1 Strict models and local lifting

Work over any scheme X, with cochain complexes as in the conventions. Acyclicity and boundedness of terms are distinct conditions.

A cochain complex is **strictly perfect** when it is globally bounded and each term is finite locally free. Use the sheaf notion of finite locally free from AlgebraicVectorBundles. A term need only be locally a summand of finite free; a global summand is stronger. Thus `O(1)` on P¹ is allowed. ([Stacks.cohomology, Cohomology of Sheaves, Definition 46.1 (tag 08C4)](https://stacks.math.columbia.edu/download/cohomology.pdf); [Stacks.cohomology, Cohomology of Sheaves, Lemma 49.3 (tag 0BCJ)](https://stacks.math.columbia.edu/download/cohomology.pdf); [TT90, Definition 2.2.2, p. 285](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* Mathlib `CochainComplex`; AlgebraicVectorBundles L0B–L0C, finite locally free sheaves.

Expose the following interface:

- `IsStrictlyPerfect` — The object property on complexes of `O_X`-modules: bounded, with finite locally free terms.
- The zero cochain complex is strictly perfect.
- A finite locally free `O_X`-module placed in a single degree n is strictly perfect.
- A strictly perfect complex has integers `a ≤ b` with `E^i = 0` for `i ∉ [a, b]`.
- An isomorphism of complexes preserves and reflects strict perfectness.
- E• strictly perfect implies E•`[k]` strictly perfect for every `k ∈ ℤ`.
- The mapping cone of a chain map between strictly perfect complexes is strictly perfect.
- E• is strictly perfect iff it is bounded and each `E^i` is locally on X a direct summand of a finite free module (the local summand formulation of TT 2.2.2; distinguish Stacks 08C4).
- For an open immersion j : `U → X`, the restriction of a strictly perfect complex is strictly perfect.
- For a ring A and a bounded complex P• of finite projective A-modules, the termwise tilde P•~ on `Spec A` is strictly perfect (AlgebraicVectorBundles L0B’s affine finite-projective comparison).
- On every nonempty scheme, the zero-differential complex with O in degrees `i≤0` and zero in degrees `i>0` has finite locally free terms but is not strictly perfect.

**Checks.**

- The two-term complex `O —x→ O` in degrees −1,0 on `A¹_k` qualifies; its cohomology is the skyscraper `k(0)` in degree zero.
- That skyscraper, viewed as a single sheaf, fails the condition: its ranks at the generic point and origin differ.
- Zero and `O[0]` qualify, and every complex on the empty scheme is zero.
- The zero-differential complex with O in every nonpositive degree fails boundedness on nonempty X.
- Its identity cone is contractible and still has unbounded terms, so it is not strictly perfect.
- Sheafifying `ℤ —2→ ℤ` gives a strict model for `(ℤ/2)`~.
- `O(1)[0]` on P¹ qualifies, although every map `O(1)→Oʳ` is zero; global summands of finite free sheaves would exclude it incorrectly.

Strictly perfect complexes are closed under shifts, cones, tensor products and degreewise pullback. Bounded complexes of flat sheaves are K-flat, so these tensor and pullback computations represent the derived operations. ([Stacks.cohomology, Cohomology of Sheaves, Lemma 46.2 (tag 08C5)](https://stacks.math.columbia.edu/download/cohomology.pdf); [Stacks.cohomology, Cohomology of Sheaves, Lemma 46.3 (tag 09J2)](https://stacks.math.columbia.edu/download/cohomology.pdf); [Stacks.cohomology, Cohomology of Sheaves, Lemma 46.4 (tag 09U6)](https://stacks.math.columbia.edu/download/cohomology.pdf); [TT90, 2.5.1, p. 303](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the strict models just defined; AlgebraicVectorBundles L0C, tensor and pullback; EnhancedDerivedSheaves E1.2, K-flat replacement.

Let P be strictly perfect with `Pʲ=0` for `j<a`, and let `M→N` induce Hʲ-isomorphisms for `j>a` and a surjection for `j=a`. Every chain map `P→N` lifts locally to `P→M` up to chain homotopy. Separately, derived maps from P have local chain representatives, and two representatives of the same derived map are locally chain homotopic. ([Stacks.cohomology, Cohomology of Sheaves, Lemma 46.7 (tag 08C8)](https://stacks.math.columbia.edu/download/cohomology.pdf); [Stacks.cohomology, Cohomology of Sheaves, Lemma 46.8 (tag 08C9)](https://stacks.math.columbia.edu/download/cohomology.pdf)).

*Needs:* the strict models and term bounds above; Mathlib homotopy and quasi-isomorphism APIs.

**Checks.**

- For `P=N=k[0]`, `M=0` and `a=1` on `Spec k`, the cohomology conditions hold but the identity has no lift; the lower term bound excludes this input.
- For `P=k[0]`, `a=0` and a surjection `M[0]→N[0]` of vector spaces, lifting is ordinary lifting of a vector.
- For `M=0` and `N=Cone(id_Q)`, every chain map `P→N` is nullhomotopic; the zero lift works for every allowed lower term bound.

### 1.2 Pseudo-coherence and Tor bounds

For the pseudo-coherent object property of SchemeAndStackFoundations §2.18, construct the finite-level refinement: E is **m-pseudo-coherent** if locally a strictly perfect P maps to E inducing Hⁱ-isomorphisms for `i>m` and an Hᵐ-surjection. Prove that having this property for every m is equivalent to the supplier’s `PseudoCoherence.IsPseudoCoherentComplex`, rather than introduce a second pseudo-coherence predicate. Establish the finite-level shift, triangle, summand and pullback rules below. On Noetherian X identify the supplied property with D⁻ of coherent sheaves; on merely locally Noetherian X its upper bound is local. For `M[0]`, the finite-level tests give finite type at `m=0` and finite presentation at `m=−1`. ([Stacks.cohomology, Cohomology of Sheaves, Definition 47.1(1)–(3) (tag 08CB)](https://stacks.math.columbia.edu/download/cohomology.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 10.3 (tag 08E8)](https://stacks.math.columbia.edu/download/perfect.pdf); [TT90, 2.2.8, p. 289](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.1, strict models; SchemeAndStackFoundations §2.18, pseudo-coherence.

Expose the following interface:

- The finite-level m-pseudo-coherence condition just stated.
- The finite-level conditions for every integer m are equivalent to `PseudoCoherence.IsPseudoCoherentComplex E`.
- The finite-level property is invariant under quasi-isomorphism.
- E is m-pseudo-coherent iff `E[k]` is `(m−k)`-pseudo-coherent.
- In `K→L→M`, `(m+1)`-pseudo-coherence of K and m-pseudo-coherence of L imply m-pseudo-coherence of M, with the rotated bounds.
- The finite-level property is closed under retracts.
- Lf* preserves each finite-level property.
- On Noetherian X the supplied property is equivalent to bounded-above coherent cohomology.
- For `M[0]`, `m=0` means finite type and `m=−1` means finite presentation.

**Checks.**

- On the dual numbers, k is pseudo-coherent through its infinite ε-resolution, but has infinite Tor-dimension.
- Zero, including every object over the empty scheme, satisfies the condition.
- A countable free ℤ-module in degree zero fails 0-pseudo-coherence.
- For Noetherian A the affine test is D⁻ with finite cohomology modules, not necessarily bounded cohomology.

**Tor-amplitude `[a,b]**` means `Hⁱ(E⊗ᴸM)=0` outside `[a,b]` for every sheaf of modules M in degree zero. Distinguish a global finite interval from locally finite Tor-dimension. Prove stalkwise detection, flat-representative characterization, arbitrary derived pullback, triangle bounds and addition of intervals under tensor. Local finite bounds globalize on a quasi-compact scheme. ([Stacks.cohomology, Cohomology of Sheaves, Definition 48.1 (tag 08CG)](https://stacks.math.columbia.edu/download/cohomology.pdf); [Stacks.cohomology, Cohomology of Sheaves, Definition 48.1(3) (tag 08CG)](https://stacks.math.columbia.edu/download/cohomology.pdf); [TT90, Definition 2.2.11, p. 290](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* EnhancedDerivedSheaves E1.2–E1.4, derived tensor and pullback; §1.1, bounded flat complexes.

Expose the following interface:

- E has tor-amplitude in `[a, b]`.
- E has tor-amplitude in some `[a, b]`.
- E has finite tor dimension on the members of an open covering.
- Tor-amplitude in `[a, b]` iff E is represented by flat modules in degrees `[a, b]` (Stacks 08CI).
- Tor-amplitude in `[a, b]` can be checked on every stalk `E_x` over `O_{X,x}` (Stacks 09U9).
- Lf* preserves tor-amplitude in `[a, b]` (Stacks 09U8).
- The three-term closure rules in a distinguished triangle (Stacks 08CJ) and additivity of amplitudes under `⊗^L` (Stacks 09J4).
- On a quasi-compact scheme locally finite tor dimension implies finite tor dimension (TT 3.1.2).
- Tor-amplitude in `[a, b]` implies `H^i(E) = 0` for `i ∉ [a, b]`.

**Checks.**

- A vector bundle has amplitude `[0,0]`; `O —x→ O` has amplitude `[−1,0]`, even when its cohomology is concentrated in degree zero.
- Zero satisfies every proposed interval.
- Over `k[ε]/ε²`, `Torᵢ(k,k)=k` for all `i≥0`, excluding a finite interval.
- Affine sheafification preserves the module-theoretic interval exactly.

### 1.3 Perfect objects and derived operations

The predicate `IsPerfectComplex` in `Suggested.lean` expresses local quasi-isomorphism from the strictly perfect models of §1.1 on an open neighborhood of each point. Statements valued in EnhancedDerivedSheaves E1.8’s `PerfectDerived X`, including all strict-model membership comparisons in this subsection, require X qcqs. Use its induced perfect object property in the ordinary derived category. The elementary strict-complex, pseudo-coherence and Tor-amplitude predicates retain their arbitrary-scheme scope; the local perfectness criterion of Stacks 08CM and 0BCJ is also valid on arbitrary schemes, independently of this supplied enhanced carrier. The targets here compare that membership criterion with the strict sheaf models: local bounded finite-projective representatives, locally direct summands of finite free, are equivalent to local strictly perfect complexes. Prove the finite-free local criterion and that a globally strict complex maps into this supplied subcategory. The affine equivalence is imported through E1.8 and DGAInfinity; no new Perf carrier or affine derived equivalence is defined here. ([Stacks.cohomology, Cohomology of Sheaves, Definition 49.1 (tag 08CM)](https://stacks.math.columbia.edu/download/cohomology.pdf); [TT90, Definition 2.2.10, p. 290](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks.cohomology, Cohomology of Sheaves, Lemma 49.3 (tag 0BCJ)](https://stacks.math.columbia.edu/download/cohomology.pdf)).

*Needs:* §1.1, strict models; EnhancedDerivedSheaves E1.8, perfect membership.

Expose the following interface:

- For qcqs X, the derived image of a strict complex belongs to PerfectDerived X.
- For qcqs X, membership in the supplied perfect subcategory is equivalent to local bounded finite-free representatives.
- For qcqs X, membership is equivalent to local quasi-isomorphism to the strict sheaf models of §1.1.

**Checks.**

- The skyscraper `k(0)` on A¹ is perfect by the x-resolution, although it is not strictly perfect as a single sheaf.
- `O[n]` and zero are perfect; `Perf(∅)` is the zero category.
- The dual-number residue field is excluded by its infinite Tor groups.
- For `n≠0`, `(ℤ/n)`~ is perfect via multiplication by n.
- The skyscraper at one origin of the doubled plane is locally perfect but has no global vector-bundle model.
- On the infinite disjoint union of points, the local perfectness criterion applies to differently shifted copies of k, but the qcqs `PerfectDerived X` supplier contract does not apply.

Perfectness is equivalent to pseudo-coherence plus locally finite Tor-dimension. More sharply, Tor-amplitude `[a,b]` together with `(a−1)`-pseudo-coherence produces a strictly perfect local representative of that amplitude. ([Stacks.cohomology, Cohomology of Sheaves, Lemma 49.5 (tag 08CQ)](https://stacks.math.columbia.edu/download/cohomology.pdf); [Stacks.cohomology, Cohomology of Sheaves, Lemma 49.4 (tag 08CP)](https://stacks.math.columbia.edu/download/cohomology.pdf); [TT90, Proposition 2.2.12, p. 290](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.2, finite pseudo-coherence and Tor bounds.

`Perf(X)` is thick: zero, shifts, triangles and retracts stay perfect. Establish the object-property instances, not a second triangulated-category implementation. ([Stacks.cohomology, Cohomology of Sheaves, Lemma 49.7 (tag 08CR)](https://stacks.math.columbia.edu/download/cohomology.pdf); [Stacks.cohomology, Cohomology of Sheaves, Lemma 49.9 (tag 08CS)](https://stacks.math.columbia.edu/download/cohomology.pdf); [TT90, Proposition 2.2.13(b), p. 291](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.2, triangle and retract bounds; the local criterion above.

Derived tensor preserves perfectness and adds Tor intervals. A perfect factor tensored with a pseudo-coherent factor is pseudo-coherent. For mixed boundedness assertions include the required global Tor bound; an infinite disjoint union of differently shifted points has no uniform bound. ([Stacks.cohomology, Cohomology of Sheaves, Lemma 49.8 (tag 09J5)](https://stacks.math.columbia.edu/download/cohomology.pdf); [TT90, 2.5.1, p. 303](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.2, tensor bounds; EnhancedDerivedSheaves E1.4, derived tensor.

For every morphism f between qcqs schemes, Lf* preserves the supplied perfect subcategories. On arbitrary schemes it preserves the local perfectness criterion, pseudo-coherence and each fixed Tor interval. Compute it using K-flat representatives, in particular bounded-above flat ones. Termwise flatness of an arbitrary unbounded complex is insufficient. ([Stacks.cohomology, Cohomology of Sheaves, Lemma 49.6 (tag 09UA)](https://stacks.math.columbia.edu/download/cohomology.pdf); [TT90, 2.5.1, p. 303](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.2, pullback bounds; EnhancedDerivedSheaves E1.2–E1.4, K-flat pullback.

Split idempotents in the derived category using its countable coproducts, then use thickness to retain perfectness. Obtain an idempotent-complete `Perf(X)` without asserting that an arbitrary strict chain-level idempotent has already split. ([Stacks.derived, Derived Categories, Lemma 4.14 (tag 05QW)](https://stacks.math.columbia.edu/download/derived.pdf); [Stacks.perfect, Derived Categories of Schemes, proof of Lemma 3.1 (tag 08DT)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* the thickness result above; Mathlib `DerivedCategory` and countable coproducts.

For qcqs X use quasicoherence of perfect cohomology from EnhancedDerivedSheaves E1.8. Prove the additional uniform-bound comparison: a supplied perfect object has cohomology in a single finite interval; if X is also locally Noetherian, each cohomology sheaf is coherent. For the elementary local perfectness criterion, the same conclusions hold on quasi-compact and locally Noetherian schemes, respectively, by the cited sheaf results. Over Noetherian X, RHom from a perfect object to a bounded coherent object is bounded coherent. These global bounds are not inferred on a non-quasi-compact disjoint union of differently shifted points. ([Stacks.perfect, Derived Categories of Schemes, Lemma 10.1 (tag 08E5)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.cohomology, Cohomology of Sheaves, remark after Definition 49.1](https://stacks.math.columbia.edu/download/cohomology.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 11.6 (tag 0FXU)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §1.2, finite Tor bounds; EnhancedDerivedSheaves E1.8, quasicoherent perfect cohomology.

### 1.4 The affine derived comparison

Import the ring-level perfect-module theorem through DGAInfinity, Layer 5, and use its finite-projective models. The assertions here compare it with sheaves; they do not reconstruct the ring theorem.

Construct the quasicoherent coherator Q, right adjoint to `QCoh(X)→Mod(O_X)`, with its right-adjoint structure, its counit isomorphism on quasicoherent sheaves and its affine global-section formula. Identify D(QCoh X) with `D_QCoh(X)` for quasi-compact schemes with affine diagonal (Stacks 08DB). For Noetherian X use the bounded-below comparison (TT B.16); for Noetherian X of finite Krull dimension also use the unbounded comparison (TT B.17). Identify the bounded coherent models under the Noetherian hypotheses. Keep the derived adjunction and its unit/counit explicit. ([Stacks.perfect, Derived Categories of Schemes, Proposition 7.5 (tag 08DB)](https://stacks.math.columbia.edu/download/perfect.pdf); [TT90, Proposition B.16 and B.17, pp. 416–417](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* Mathlib `AlgebraicGeometry.Scheme.Modules`; SchemeAndStackFoundations §2.18, quasicoherent derived categories.

For the affine derived equivalences of SchemeAndStackFoundations §2.18 and EnhancedDerivedSheaves E1.8, prove compatibility with the concrete sheafification and global-section models used in the complicial K-construction. Compare their tensor constraints, restriction of scalars and derived scalar extension by coherent natural equivalences. The underlying unbounded equivalence `D(A)≃D_QCoh(Spec A)`, including its mapping spaces, is supplied; this target identifies its realization on the chosen chain models. ([Stacks.perfect, Derived Categories of Schemes, proof of Lemma 3.5 (tag 06Z0)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 3.8(2) (tag 08DW)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 3.7 (tag 0DJK)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §1.3, perfect membership; DGAInfinity Layer 5, finite-projective models; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18, affine equivalences.

**Checks.**

- On `Spec A`, the quasicoherent coherator sends a module sheaf M to `Γ(X,M)`~, and fixes each sheaf N~ through the adjunction counit.
- It sends zero to zero; on `Spec ℤ` the sheaf `(ℤ/2)`~ remains nonzero and supported at `(2)`.
- For the generic open j of the spectrum of a DVR, `j_!O` is not quasicoherent: its global sections vanish although its generic stalk is nonzero. The coherator is zero in this affine example, so the counit is not an isomorphism for arbitrary module sheaves.

### 1.5 Compatible K-theory models and universes

In this subsection X is qcqs. Choose a small homotopically equivalent model before applying a K-machine. Derived equivalences must be realized by enhanced or complicial functors with the stated approximation properties.

Use all complexes that are perfect and have a global finite Tor bound as the complicial biWaldhausen model. Cofibrations are degreewise split injections with perfect cokernel; weak equivalences are quasi-isomorphisms. Supply cylinders and canonical homotopy pushouts/pullbacks. Its derived category, rather than this chain-level category, is essentially small on qcqs X. ([TT90, Definition 3.1, p. 312](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 1.2.11, p. 255](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, V.3.8 (PDF p. 400)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§1.1–1.3, strict models and closure; GeneralAlgebraicKTheory §5.1, Waldhausen structures.

Expose the following interface:

- The full subcategory `Perf(X)` of complexes of `O_X`-modules on perfect complexes of globally finite Tor-amplitude.
- A map is a cofibration iff it is a degreewise split monomorphism with cokernel in `Perf(X)`.
- A map is a weak equivalence iff it is a quasi-isomorphism of complexes.
- `Perf(X)` is a saturated extensional complicial biWaldhausen category (TT 1.2.11).
- The TT 1.3.4 mapping cylinder is a cylinder functor satisfying the cylinder axiom on `Perf(X)`.
- `Perf(X)` is closed under canonical homotopy pushouts and pullbacks (hypothesis of TT 1.9.8).
- `w^{-1}Perf(X)` is equivalent to the perfect subcategory with globally finite Tor-amplitude; for quasi-compact X this is `D_perf(O_X)`.
- For Z closed with `X ∖ Z` quasi-compact, `Perf_Z(X)`: perfect complexes acyclic on `X ∖ Z`, with the induced structure.
- Restriction to an open U is a complicial exact functor `Perf(X) → Perf(U)`.

**Checks.**

- On `Spec A` the localized model agrees with `Kᵇ(proj_fg A)`; on the empty scheme its localization is zero.
- Arbitrarily large acyclic complexes `M —id→ M` belong to the model, so the category of representatives is not essentially small.
- On A¹ the quasi-isomorphism from the x-resolution to `k(0)` has no chain homotopy inverse: a map `k(0)→O` must vanish.
- Thus weak equivalence must mean quasi-isomorphism, rather than chain homotopy equivalence.

Compare the perfect model with bounded-above flat and bounded-below injective or flasque models. Quasicoherent derived models use quasi-compact affine diagonal, or the bounded-below Noetherian comparison; the unbounded Noetherian comparison additionally uses finite Krull dimension as in §1.4. Coherent models use Noetherian X; global vector-bundle models use the resolution property on qcqs X. Carry supports through these comparisons. ([TT90, Lemma 3.5, p. 314](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proof of Lemma 3.5, p. 314](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Lemma 3.8, p. 316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.4, quasicoherent comparisons; EnhancedDerivedSheaves E1.2–E1.4, replacement models; GeneralAlgebraicKTheory §6.8, approximation.

Form the Frobenius pair of perfect complexes and acyclic ones, with degreewise split conflations and contractible projective-injectives. Its derived quotient is `D_perf(X)`, idempotent complete on qcqs X. Ordinary exact sequences that are not degreewise split are not its conflations. ([Schlichting, 5.10, p. 13](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/schlneg.pdf)).

*Needs:* §1.3, thickness and idempotent completeness; GeneralAlgebraicKTheory §11.1, Frobenius pairs.

Expose the following interface:

- The Frobenius pair (`Perf(X)`, acyclic perfect complexes) with degreewise split conflations.
- An object is projective-injective iff it is a contractible complex.
- `D(Perf(X), Perf(X)^0) ≃ w^{-1}Perf(X) ≃ D_perf(O_X)`, triangulated.
- Its derived category is idempotent complete.
- A complicial exact functor preserving acyclic complexes and degreewise split sequences (e.g. pullback on flat models) induces a map of Frobenius pairs.

**Checks.**

- `Cone(id_O)` is contractible and projective-injective, whereas `O[0]` is not on nonempty X.
- Empty X gives the zero pair.
- Affine localization recovers `Kᵇ(proj_fg A)`.
- The sequence `0→O —x→ O→k(0)→0`, placed in degree zero on A¹, is exact but is not a conflation of this degreewise split structure.

Compare the enhanced localization of the complicial and Frobenius models with EnhancedDerivedSheaves E1.8’s `PerfectDerived X`, for qcqs X. Construct an exact equivalence and its coherent compatibility with pullback, passing to small models using §1.5. The supplied dg-nerve comparison identifies mapping spaces with Dold–Kan of `τ≤0RHom`; require the model comparison to induce that identification. Stability, the ambient enhanced category and its perfect full subcategory are imported rather than reconstructed. ([TT90, Introduction, p. 248](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks.cohomology, Cohomology of Sheaves, Lemma 49.9 (tag 08CS)](https://stacks.math.columbia.edu/download/cohomology.pdf)).

*Needs:* the complicial and Frobenius models above; EnhancedDerivedSheaves E0 and E1.8, enhancement and mapping spaces.

Expose the following interface:

- The enhanced localization of the complicial perfect model is equivalent to the supplied PerfectDerived X.
- Its ordinary homotopy-category comparison agrees with the complicial-model homotopy-category comparison.
- The comparison identifies model mapping spaces with the supplied Dold–Kan RHom mapping spaces.
- The equivalence is coherently natural under derived pullback.

**Checks.**

- For a field, `π₀Map(k,k[n])` equals k at `n=0` and vanishes otherwise.
- The empty-scheme enhancement has contractible core.
- Its homotopy category embeds as precisely the perfect derived objects.
- Bounded coherent k over the dual numbers remains outside this enhancement.

Identify the homotopy categories of the Waldhausen, Frobenius and enhanced perfect models with `D_perf(X)`. A homotopy-category comparison alone does not identify their higher K-theory spectra. ([TT90, 1.9.6, p. 269](https://gwern.net/doc/math/1990-thomason.pdf); [Schlichting, 5.10, p. 13](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/schlneg.pdf)).

*Needs:* the preceding model comparisons; GeneralAlgebraicKTheory §6.8, enhanced approximation.

Prove essential smallness of `D_perf(X)` for qcqs X using finite affine descent. Do not infer essential smallness of all perfect chain representatives: acyclic `M→ᵢᵈM` permits arbitrarily large terms. ([TT90, Lemma 2.4.1.7, proof, p. 299](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 1.4, p. 259](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks.perfect, Derived Categories of Schemes, Theorem 15.3 (tag 09IS)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Remark 17.2 (tag 0GEF)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §1.4, finite-projective affine models; finite affine gluing of these models; SchemeAndStackFoundations §1.1, quasicoherent descent.

Prove invariance under enlarging the universe for the qcqs perfect models, and the bounded pseudo-coherent models where used. Specify the change-of-universe functors and the equivalences they induce on K-theory. ([TT90, Appendix F, p. 431](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the small models above; GeneralAlgebraicKTheory §§6.8 and 11.11, invariance.

### 1.6 Global vector-bundle representatives

Use the resolution property on a qcqs scheme: every finite-type quasicoherent sheaf is a quotient of a finite locally free sheaf. The statements below retain that hypothesis whenever they ask for global strict representatives.

Use SchemeAndStackFoundations §5.7’s `Chow.HasResolutionProperty X`, defined by finite locally free quotients of finitely presented module sheaves. For qcqs X prove equivalence with requiring such a quotient for every finite-type quasicoherent sheaf; on Noetherian X this is the coherent-sheaf version. Beyond the supplied affine and quasi-projective cases, prove the ample-family and regular quasi-compact affine-diagonal cases and quasi-affine ascent. This is an extension of the supplier’s predicate, not another definition. ([Stacks.perfect, Derived Categories of Schemes, Definition 36.1 (tag 0F86)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 36.7 (tag 0GMM)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 36.8 (tag 0F8A)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §§1.1–1.3, finite models; SchemeAndStackFoundations §5.7, resolution property.

Expose the following interface:

- On qcqs X, Chow.HasResolutionProperty is equivalent to the finite-type quasicoherent quotient criterion.
- An ample family on qcqs X gives the supplied resolution property.
- A regular quasi-compact scheme with affine diagonal has the supplied resolution property.
- A quasi-affine morphism to a scheme with the resolution property gives the resolution property, within the qcqs scope.
- On qcqs schemes the supplied resolution property forces affine diagonal.

**Checks.**

- Every coherent sheaf on P¹ is a quotient of `O(−n)ʳ` for sufficiently large n.
- Every affine scheme and the empty scheme satisfy the property.
- The doubled plane fails it: its chart intersection `A²∖{0}` is not affine, contradicting the affine-diagonal consequence.
- The doubled line has affine diagonal and does satisfy it, despite being nonseparated.

On a qcqs scheme the resolution property forces affine diagonal. Reduce the relevant quasicoherent ideals to finite type and apply the finite-free quotient criterion; do not replace affine diagonal by separatedness. ([Stacks.perfect, Derived Categories of Schemes, Lemma 36.10 (tag 0F8C)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, proof of Lemma 36.10](https://stacks.math.columbia.edu/download/perfect.pdf); [Totaro.2004, Proposition 1.3, p. 2](https://arxiv.org/pdf/math/0207210)).

*Needs:* the finite-type quotient criterion above; SchemeAndStackFoundations §1.1, quasicoherent gluing.

Under the qcqs resolution property, every perfect object has a globally bounded vector-bundle representative (`IsPerfectComplex.exists_strictlyPerfect` in `Suggested.lean`); maps are represented by roofs and the necessary chain homotopies. Specify the global finite bound obtained from quasi-compactness. ([Stacks.perfect, Derived Categories of Schemes, Lemma 37.1 (tag 0F8E)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 37.2 (tag 0F8F)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 37.3 (tag 0F8G)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 37.4 (tag 0F8H)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §§1.1–1.3, local strict models and bounds; the finite-type quotient criterion above.

The localization of bounded vector-bundle complexes at quasi-isomorphisms is equivalent to `D_perf(X)` under the qcqs resolution property. This comparison is an input to K-theory, not an assertion that every such quasi-isomorphism is a chain homotopy equivalence. ([Stacks.perfect, Derived Categories of Schemes, Proposition 37.5 (tag 0F8I)](https://stacks.math.columbia.edu/download/perfect.pdf); [TT90, Proposition 2.3.1(d), p. 293](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the global representatives and roofs above; Mathlib triangulated localization.

For affine n-space with doubled origin, `n≥2`, construct the perfect skyscraper at one origin which has no global strict representative. Use the vector-bundle Hartogs extension and resolution-property counterexample supplied by SchemeAndStackFoundations §§0.6 and 5.7. The new comparison computes vector-bundle K₀ as ℤ and perfect K₀ as ℤ², so the perfect skyscraper class is outside the image of the global strict model. The doubled line is excluded from this counterexample. ([TT90, Exercise 8.6, p. 374](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Exercise 8.6, hint, p. 374](https://gwern.net/doc/math/1990-thomason.pdf); [Totaro.2004, §1, p. 2](https://arxiv.org/pdf/math/0207210); [Weibel, Example II.8.2.4 (PDF p. 155)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §1.3, local perfectness; SchemeAndStackFoundations §§0.6 and 5.7, Hartogs and the resolution-property counterexample.

### 1.7 Finite descent and bounded enhanced strata

For the limit assertions use a cofiltered system of qcqs schemes with affine transition maps. For the enhanced core at a fixed Tor interval, use the enhanced mapping spaces of EnhancedDerivedSheaves E1.8; the amplitude-stratum and finite-diagram continuity refinements are constructed below.

For a cofiltered qcqs system with affine transition maps, perfect objects descend to a finite stage and maps out of perfect objects are the filtered colimit of finite-stage maps. Vanishing off a descended closed support is eventually detected. No flatness of the transitions is imposed. ([Stacks.perfect, Derived Categories of Schemes, Lemma 29.3 (tag 09RF)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 29.2 (tag 09RE)](https://stacks.math.columbia.edu/download/perfect.pdf); [TT90, Proposition 3.20.1, p. 324](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.4, finite-projective affine models; SchemeAndStackFoundations §0.9, finite-presentation descent.

For integers `a≤b` construct the enhanced core `Perf^[a,b](A)`, consisting of perfect A-complexes of that Tor-amplitude. Pullback preserves the stratum; the filtered union of strata is `Perf(A)`. The `[0,0]` core is the groupoid of finite projective modules. ([BS17, §11, proof of Theorem11.2(2)](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* §1.2, Tor-amplitude; EnhancedDerivedSheaves E1.8, enhanced perfect cores.

Expose the following interface:

- Core of enhanced perfect objects with amplitude[a,b].
- Derived pullback preserves this stratum.
- Filtered union of finite intervals is the full Perf core.
- Underlying homotopy-category object is Layer 1’s perfect complex.

**Checks.**

- Over k, `k[0]` is in `[0,0]`, while `k[1]` is in `[−1,−1]` and outside `[0,0]`.
- Zero belongs to all strata; each empty-scheme core is contractible.
- A complex concentrated in degree zero need not qualify: the dual-number residue field is not perfect.
- The `[0,0]` core is exactly the finite-projective groupoid, including its automorphisms.

Maps between objects of `Perf^[a,b](A)` are `(b−a)`-truncated; consequently its core is `(b−a+1)`-truncated. Prove this from the lower cohomological bound on RHom, retaining the extra degree for automorphisms. ([BS17, Proof of Theorem 11.2(2), numbered assertion (1), PDF p.47, arXiv:1507.06490v3](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the amplitude strata above; EnhancedDerivedSheaves E1.8, RHom mapping spaces.

For perfect E over any commutative A, the residue-field complexes `E⊗ᴸκ(p)`, for all prime p, detect Tor-amplitude `[a,b]`. Perfectness is essential to this finite-presentation/Nakayama argument. ([BS17, §11, proof of Theorem11.2(2), Tor-amplitude argument](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* §§1.2 and 1.4, amplitude and affine projective models; Mathlib Nakayama theory.

For filtered ring colimits `A=colim` Aᵢ, `Perf(A)=colim` `Perf(Aᵢ)` as enhanced categories, including finite diagrams and mapping spaces. Descend a bounded projective model and use the fixed-amplitude truncation bound; Hom-set continuity alone is insufficient. ([BS17, §11, proof of Theorem11.2(2), (d)](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the finite-stage descent and truncation bounds above; EnhancedDerivedSheaves E1.8, mapping spaces.

### Examples

Let `C=(O —x→ O)`, in degrees −1,0 on `A¹_k`. Its tensor square has terms O,O²,O and differentials `(x,−x)` and `(x,x)`, after ordering the degree −1 summands accordingly. The composite vanishes. Pulling C to the origin gives `k —0→ k`, with amplitude `[−1,0]` over k. The tensor square `C⊗C` has amplitude `[−2,0]`, both over `k[x]` and after derived pullback. The single object `k⊗ᴸ_{k[x]}k`, retained over `k[x]`, also has amplitude `[−2,0]` because each k-summand has projective dimension one there.

The quotient map `C→k(0)` is a global chain representative. More generally on an affine scheme the finite-projective source gives global representatives against quasicoherent targets by K-projectivity. Arbitrary sheaf targets only receive the local lifting assertion.

The projection idempotent on `O⊕O[1]` has image O. Its splitting occurs in the derived category and preserves perfectness; no second Karoubi completion changes its K₀.

For affine X, the coherator is M↦`Γ(X,M)`~, and the derived equivalence sends ℤ/n to `(ℤ/n)`~. A quotient `A→A`/I is derived scalar extension under this equivalence. The Noetherian comparison also applies to the doubled plane, even though the affine-diagonal branch does not.

On P¹, the point sheaf has model `O(−1)→O`. Every perfect object has a bounded model made from sums of line bundles. On the doubled Aⁿ, `n≥2`, the skyscraper at one origin has nonzero perfect K₀ class but zero restriction class on both affine charts; vector-bundle K₀ is ℤ whereas perfect K₀ is ℤ². This distinguishes a local strict model from a global one.

Acyclic `M —id→ M` can have arbitrarily large M; it becomes zero in every localized model. Smallness belongs to the derived category, where an affine skeleton consists of bounded complexes of summands of finite free modules. On P¹, bounded complexes of sums of `O(i)` give a small family as well.

The enhanced `[0,0]` core at a field has π₁ at k equal to k×. Its mapping spaces are discrete, but its core is not a set. Residue-field amplitude detection works over arbitrary commutative rings, and enhanced continuity descends finite diagrams as well as objects. The unit on qcqs X is compact in `D_QCoh(X)`; compactness in the category of all sheaves is not asserted.

### Dependencies

Mathlib’s module-sheaf, cochain, derived and triangulated categories; AlgebraicVectorBundles’ finite locally free, tensor and dual APIs; DGAInfinity Layer 5 for module perfectness; EnhancedDerivedSheaves E0–E1 for enhancements and its PerfectDerived subcategory; SchemeAndStackFoundations §§0.6, 0.9, 2.18 and 5.7 for Hartogs extension, finite-presentation limits, pseudo-coherent/`D_QCoh` objects, affine derived equivalence and the resolution-property predicate. The strict-model and finite-level comparisons are constructed here.

## Layer 2: Scheme K-theory and functoriality

### 2.1 Connective, nonconnective and coherent theories

Throughout the scheme K-theory constructions and their functoriality, X and Y are qcqs; every morphism is between schemes in that scope. K and 𝕂 use small models from Layer 1. G-theory in this subsection requires a Noetherian scheme. Its nonconnective extension is treated separately at the end of this layer.

Define connective `K(X)` from the perfect complicial model, and `K_naive(X)` from the exact category of finite locally free sheaves. Construct the comparison `K_naive→K`, object classes, and restriction maps. On a field `K₀=ℤ`; on the doubled affine plane the two K-theories differ. ([TT90, Definition 3.1, p. 312](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, V.2.7.3 (PDF p. 391)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, Definition 3.2, p. 313](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.5, small complicial models; GeneralAlgebraicKTheory §§5.7–5.11, K-spaces and spectra.

Expose the following interface:

- `K(X)` := `K(Perf(X))`, a spectrum; `K_n(X) := π_n 𝕂(X)` for every integer n.
- `K(X on Z)` for `Z ⊂ X` closed, from perfect complexes acyclic on `X ∖ Z`.
- `K^naive(X)`: K-theory of strictly perfect complexes, ≃ Quillen K of Vect(X) (TT 3.10).
- The map `K^naive(X) → K(X)` induced by the inclusion.
- For `E ∈ Perf(X)`, its class `[E] ∈ K_0(X)`; `[E] = [E′] + [E″]` for a cofibration sequence and `[E] = [E′]` for a quasi-isomorphism (TT 1.5.6).
- `f*`: `K(Y) → K(X)` for every morphism f of qcqs schemes (Layer 2).
- `f_*`: `K(X) → K(Y)` in exactly the proper perfect or perfect-projective/flat-proper-finitely-presented scopes of §2.3.
- `K(Spec A) ≃ K(A)` (Layer 2).
- `K_0(X) ≅ TriangulatedK0(D_perf(O_X))` (Layer 2).
- `𝕂(X)` with `π_n 𝕂(X) = K_n(X)` for `n ≥ 0` (Layer 2).

**Checks.**

- At `Spec F`, π₀ is ℤ and a perfect complex maps to its alternating cohomology dimension.
- The empty spectrum is contractible.
- For affine A, `[P~]` maps to the finite-projective class `[P]`.
- On A¹, `[k(0)]=[O]−[O]=0`.
- On the doubled plane perfect K-theory is `K(k)×K(k)`, while the vector-bundle theory is `K(k)`; the skyscraper at one origin distinguishes them.
- On `X=⨿_{n≥0}Spec k`, the object restricting to `k[n]` on the nth component is locally perfect but has no global finite Tor interval. This non-quasi-compact X is outside the scheme K-model scope.

Complicial exact functors inducing equivalences of the derived homotopy categories give equivalences of connective K-spectra under the approximation hypotheses. Apply this to the chosen perfect and G-models and to universe changes. ([TT90, Lemma 3.5, p. 314](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Theorem 1.9.8, p. 271](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Theorem V.3.9 (PDF p. 400)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §1.5, model comparisons; GeneralAlgebraicKTheory §6.8, approximation.

Identify `π₀K(X)` with Tau Ceti's triangulated K₀ of `D_perf(X)`, naturally in derived pullback. A strict representative has class `Σᵢ(−1)ⁱ[Eⁱ]`. The triangle relation and shift signs are supplied by the existing categorical K₀ API. ([Stacks.perfect, Derived Categories of Schemes, Definition 38.2 (tag 0FDG)](https://stacks.math.columbia.edu/download/perfect.pdf); [TT90, 3.1.1, p. 313](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.5, derived comparison; `TauCeti.TriangulatedK0`; GeneralAlgebraicKTheory §3.14, K₀ comparison.

For qcqs X define nonconnective `𝕂(X)` as Schlichting's IK of the perfect Frobenius pair. The comparison from connective K is an isomorphism in positive degrees; in degree zero the target is K₀ of the idempotent completion of the perfect derived category. That category is idempotent complete by §1.3, so the comparison is an isomorphism in degree zero as well. Negative groups use this model until the Bass comparison in Layer 5; they are not defined circularly by that comparison. ([Schlichting, Definition 11.4 and Theorem 11.7, pp. 20–21](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/schlneg.pdf)).

*Needs:* §1.5, perfect Frobenius pair; §1.3, idempotent completeness; GeneralAlgebraicKTheory §11.14, spectrum comparison.

Expose the following interface:

- `𝕂(X)` := IK of the Frobenius pair of perfect complexes.
- The natural map `K(X) → 𝕂(X)`.
- `π_n K(X) → π_n 𝕂(X)` is an isomorphism for `n ≥ 0`.
- Layer 5 identifies the negative groups with the Bass construction; this is a comparison theorem, not part of the definition.
- `𝕂(Spec A)` has negative homotopy Bass's `K_n(A)` (GeneralAlgebraicKTheory §§11.14 and 12.11).
- By Layer 2 and nonconnective Cartan comparison, negative groups vanish for regular Noetherian X.

**Checks.**

- For every affine A the zeroth group is the usual `K₀(A)`, and the empty-scheme spectrum vanishes.
- For Perf(k), connective and nonconnective π₀ are both ℤ and the comparison is the identity. In the dense triangulated subcategory of even Euler characteristic, the map to its idempotent completion is instead `2ℤ→ℤ`; positive-degree comparison alone cannot supply degree zero.
- The regular ring ℤ has `K₋₁=0`.
- For the nodal ring `k[x,y]/(y²−x²−x³)`, char `k≠2`, normalization `x=t²−1,y=tx` gives `K₋₁≅coker(ℤ²→ℤ²)≅ℤ` through the two branches. Negative vanishing therefore needs regularity.

For Noetherian X define `G(X)=K(Coh X)`, equivalently K of cohomologically bounded pseudo-coherent complexes. Give object classes, proper pushforward, finite-Tor pullback and `G₀≃ExactK₀(Coh X)`. On `k[ε]/ε²` the structure sheaf has class `2[k]`. ([Weibel, Definition IV.6.3.4 (PDF p. 328)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, Definition 3.3, p. 313](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.2, bounded pseudo-coherence; GeneralAlgebraicKTheory §§5.7 and 6.9, K and complex comparison; `TauCeti.ExactK0`.

Expose the following interface:

- `G(X)` := `K(Coh(X))` for noetherian X; `G_n(X) := π_n G(X)`.
- The class `[F] ∈ G_0(X)` of a coherent sheaf, additive on short exact sequences.
- `G(X) ≃ K(PsCoh^b(X)) ≃ K(Ch^b Coh X)` (Layer 2).
- `f_*`: `G(X) → G(Y)` for proper f (Layer 2).
- `f*`: `G(Y) → G(X)` for f of finite Tor-dimension (Layer 2).
- `G(Spec R) ≃ G(R) := K(mod R)` for R noetherian (Layer 2).
- `G_0(X)` ≅ Tau Ceti's ExactK0 of `Coh(X)` with its abelian exact structure (GeneralAlgebraicKTheory §3.14 identifies `π_1 BQ` with ExactK0).

**Checks.**

- For a field the coherent group is dimension ℤ, and the empty scheme contributes zero.
- Over Noetherian R, `[M~]` corresponds to the existing exact Grothendieck class of M.
- For dual numbers, the ε-filtration gives `[O]=2[k]` in `G₀≅ℤ[k]`.
- Although K₀ and G₀ are both abstractly ℤ there, their Cartan homomorphism is multiplication by two.

Compare bounded coherent, bounded pseudo-coherent, bounded-above flat and bounded-below flasque G-models. Local pseudo-coherence does not produce a global vector-bundle resolution. Use the bounded-below flasque model for direct image; arbitrary unbounded deployment requires its separate theorem. ([TT90, Corollary 3.13, p. 317](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Example V.3.10.2 (PDF p. 402)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §1.4, quasicoherent comparison; EnhancedDerivedSheaves E1.2–E1.4, injective and flat replacements; GeneralAlgebraicKTheory §6.8, approximation.

### 2.2 Derived pullback and its spectrum maps

Construct a complicial exact model of Lf* on bounded-above flat perfect complexes for every morphism f of qcqs schemes. Expose identity/composition weak equivalences, its derived realization, restrictions and inverse-image supports. ([TT90, 3.14, pp. 317–318](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §§1.3 and 1.5, flat perfect models; EnhancedDerivedSheaves E1.2–E1.4, pullback.

Expose the following interface:

- `f*` : `Perf^flat(Y) → Perf^flat(X)`, degreewise pullback.
- It is a complicial exact functor (preserves cofibrations, weak equivalences, pushouts along cofibrations).
- It represents Lf* : `D_perf(O_Y) → D_perf(O_X)`.
- `f*∘g* ≅ (g∘f)*` naturally, with pseudofunctor coherence.
- `id* ≅ id`.
- `f*` maps complexes acyclic off Z to complexes acyclic off `f^{-1}(Z)`.
- On strictly perfect complexes it is the degreewise pullback of vector bundles.

**Checks.**

- An open immersion recovers degreewise restriction on a flat model.
- Pulling the x-resolution back to the origin gives `k —0→ k`, with `H⁻¹=H⁰=k`.
- Identity pullback is naturally the identity.
- Pulling back the skyscraper underived gives only `k[0]`, losing its other derived summand.

Derived pullback gives contravariant maps `K(X)→K(X′)` and 𝕂-maps for arbitrary f:`X′→X` between qcqs schemes. Require coherent identity/composition homotopies and `f*[E]=[Lf*E]`, the affine scalar-extension formula and the naive-bundle comparison. ([TT90, 3.14, pp. 317–318](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 1.5.4, pp. 260–261](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the complicial pullback above; §2.1, the two K-machines.

Expose the following interface:

- `f*` : `K(Y) → K(X)` for every morphism f : `X → Y` between qcqs schemes.
- `(g∘f)* ≃ f*∘g*` (homotopy of spectrum maps; equality on `K_n`).
- `id* ≃ id`.
- On `K_0`, `f*[E] = [Lf*E]`; for a vector bundle V, `f*[V] = [f*V]`.
- `f*`: `K(Y on Z) → K(X on f^{-1}Z)` compatibly with `K(Y on Z) → K(Y)`.
- For `Spec B → Spec A` it is scalar extension `K(A) → K(B)` (Layer 2).
- The same on `K^naive`, compatibly with `K^naive → K`.

**Checks.**

- Pullback preserves `[O]` and identity maps.
- On affines it is extension of scalars on finite projectives.
- The origin pulls `[k(0)]` back to `[k]−[k]=0`.
- Pullback from dual numbers to k exists on K, although it cannot give a bounded-coherent pullback on G.

For finite-Tor morphisms of Noetherian schemes, Lf* preserves bounded pseudo-coherence and gives G-pullback. Flat pullback is underived on coherent sheaves; otherwise its G₀ formula is the finite alternating Tor sum. No G-pullback is asserted for the residue map of dual numbers. ([TT90, 3.14.1, p. 318](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Base change maps for G∗(X) V.3.6 (PDF p. 397)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §1.2, pseudo-coherence and finite Tor bounds; §2.1, G-models; the pullback model above.

Expose the following interface:

- `f*` : `G(Y) → G(X)` for f of finite Tor-dimension between noetherian schemes.
- `(g∘f)* ≃ f*∘g*`.
- For f flat and F coherent, `f*[F] = [f*F]`.
- `f*[F] = Σ(−1)^i` [`L_if*F`] in `G_0(X)`.
- Commutes with the Cartan map: `c_X∘f* ≃ f*∘c_Y` (Layer 2).

**Checks.**

- Open restriction kills the class supported at the removed origin.
- Identity pullback fixes G, and flat pullback agrees with the exact coherent-sheaf functor.
- For the dual-number closed point, `Lι*k` has cohomology k in every nonpositive degree; the putative coherent Euler sum is not finite.

### 2.3 Proper images and transfers

The coherent assertions use locally Noetherian schemes and proper maps on the relevant coherent support. The K-transfer requires a proper perfect morphism, meaning pseudo-coherent and of finite Tor-dimension, with the bounded cohomological-dimension hypotheses stated below.

Use SchemeAndStackFoundations §2.18’s total direct image on `D_QCoh`, its coproduct compatibility and the cohomological bounds supplied by §2.6. Compare its computation on the bounded-below injective/flasque models used here, and prove that the resulting complicial functor and composition transformations realize that supplied derived functor. In the quasi-compact-target scope retain a uniform bound after the specified base changes; on affine morphisms quasicoherent direct image is exact. ([Stacks.perfect, Derived Categories of Schemes, Lemma 4.1(1) (tag 08D5)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 4.1(2) (tag 08D5)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 4.5 (tag 08DZ)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §1.5, deployment models; SchemeAndStackFoundations §§2.6 and 2.18, bounds and derived direct image.

Define the coherent pushforward model comparison: for proper f of Noetherian schemes, identify the bounded-below flasque realization of `Rf_*` with the supplied enhanced pushforward, naturally under composition. Its coherent preservation is supplied by JacobianChallenge Layer C and EnhancedDerivedSheaves E2.8. The extension with proper coherent supports uses the E1.9 supplier contract. ([Stacks.perfect, Derived Categories of Schemes, Lemma 11.3 (tag 08E2)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Derived Categories of Schemes, Remark 38.7 (tag 0FDL)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* the direct-image model above; JacobianChallenge Layer C and EnhancedDerivedSheaves E1.9 and E2.8, proper coherence.

Define the perfect pushforward model comparison for proper perfect maps of Noetherian schemes: the strict/flasque model realizes the perfect enhanced pushforward, using the finite-relative-Tor preservation contract. Extend this comparison to perfect projective maps over arbitrary qcqs bases by the projective approximation of §2.7. For flat proper finitely presented maps use the supplied arbitrary-base preservation theorem. The new assertions identify the K-theory models and their composition transformations. ([TT90, Theorem 2.5.4, p. 304](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 27.1 (tag 08EV)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* the direct-image model above; EnhancedDerivedSheaves E1.9, perfect preservation; the projective extension uses SchemeAndStackFoundations §0.9 and §1.7, finite descent.

For proper f of Noetherian schemes, degreewise `f_*` on bounded-below flasque G-models induces `f_*`:`G(X)→G(Y)`. Godement replacement gives the same transfer. On G₀ it sends `[F]` to `Σ_q(−1)^q`[`R^qf_*F`]. ([TT90, 3.16.1, p. 319](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Proposition V.3.7 (PDF p. 397)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Stacks.perfect, Derived Categories of Schemes, Remark 38.7 (tag 0FDL)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* the coherent model comparison above; §2.1, G-theory.

Expose the following interface:

- `f_*` : `G(X) → G(Y)` for f proper between noetherian schemes.
- `f_*[F] = Σ(−1)^i` [`R^if_*F`] in `G_0(Y)`.
- For a closed immersion i, `i_*[F] = [i_*F]`.
- For finite f, `f_*` is induced by the exact functor `f_*` : `Coh(X) → Coh(Y)` (restriction of scalars on affines).
- `(g∘f)_* ≃ g_*∘f_*` (Layer 2).
- `f_*` is induced by `Rf_* = f_*∘T` on the pseudo-coherent model (K-book V.3.11.1).

**Checks.**

- For `p:P¹_k→Spec k`, `p_*[O(n)]=n+1` for all integers n; in particular the answers for −1 and −2 are 0 and −1.
- Identity pushforward fixes classes, while finite affine pushforward is restriction of scalars.
- A closed point of residue degree e on a proper curve pushes to e over k.
- The open `A¹→P¹` has noncoherent direct image of O and does not admit this proper-transfer construction.

For proper perfect f of Noetherian schemes, restrict bounded-below flasque direct image to perfect objects to obtain K-pushforward; also include perfect projective and flat proper finitely presented maps of qcqs schemes. Expose supports, `[E]`↦[`Rf_*E`], affine transfers and Cartan compatibility. ([TT90, 3.16.4, p. 320](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Proposition V.3.7.1 (PDF p. 397)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the perfect model comparison above; §2.1, perfect K-theory.

Expose the following interface:

- `f_*`: `K(X) → K(Y)` in exactly the proper perfect or perfect-projective/flat-proper-finitely-presented scopes of §2.3.
- `f_*[E] = [Rf_*E]` in `K_0(Y)`.
- `(g∘f)_* ≃ g_*∘f_*` (Layer 2).
- `c_Y∘f_* ≃ f_*∘c_X` with the G-pushforward (Layer 2).
- For `Spec B → Spec A` finite with B perfect over A, `f_*` is the restriction-of-scalars transfer (Layer 2).
- The analogous maps `K(X on Z) → K(Y on f(Z))` (TT 3.16.7).

**Checks.**

- The P¹ Euler values agree with G-theory and identity transfer is the identity.
- A finite projective algebra has the finite-projective module transfer; `ℤ[i]`/ℤ sends `[O]` to 2.
- The dual-number closed point is proper but not perfect, so its residue field cannot be pushed into perfect K-theory.
- For `R=∏ℕk` and `I=⊕ℕk`, `Spec(R/I)→Spec` R is proper and flat but R/I is not finitely presented. Proper flat without pseudo-coherence does not suffice.

Construct coherent composition and identity homotopies for the K/G pushforwards. Work in the bounded-below flasque deployment models and compare their composite with R(gf)`_*`; do not use unbounded termwise acyclicity without deployment. ([TT90, 3.16.1, note, p. 319](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, V.3.11 (PDF p. 403)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the model comparisons above; EnhancedDerivedSheaves E1.2–E1.4, composition coherence.

### 2.4 Base change and projection formulas

Use qcqs morphisms for derived quasicoherent pushforward, and Noetherian schemes for G-theory. In a cartesian square f:`X→Y`, g:`Y′→Y`, f′:`X′→Y′`, g′:`X′→X`, the base-change map is Lg*`Rf_*`→Rf′`_*`Lg′*. Tor independence is required in the coherent/perfect transfer comparison.

Promote Tor-independent derived base change to homotopies of G-transfers for proper Noetherian f and finite-`Tor g`, and of K-transfers for proper perfect f and arbitrary g in such squares, requiring both f and f′ to lie in one of the transfer scopes of §2.3. The f′ condition holds if all four schemes are Noetherian, if f is perfect projective, or if f is flat proper finitely presented. Deploy the input simultaneously for `f*` and `g′*`, with flat and flasque comparison models. ([TT90, Proposition 3.18 and its bideployed-model proof, pp.321–322 (PDF pp.75–76)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Base change Theorem V.3.7.2 (PDF p. 398)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§2.2–2.3, model maps; SchemeAndStackFoundations §2.18, Tor-independent base change.

Realize SchemeAndStackFoundations §2.18’s projection isomorphism `Rf_*E⊗ᴸF≃Rf_*(E⊗ᴸLf*F)`, for qcqs f and quasicoherent derived E,F, on the flat/flasque models used for K-theory. The new target is a natural weak-equivalence transformation compatible with the tensor pairings and composition, hence inducing the spectrum homotopy of §2.4. The ordinary derived projection formula is supplied. ([Stacks.perfect, Derived Categories of Schemes, Lemma 22.1 (tag 08EU)](https://stacks.math.columbia.edu/download/perfect.pdf); [TT90, Theorem 2.5.5, p. 304](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §2.3, flasque deployment; SchemeAndStackFoundations §2.18, projection isomorphism.

Derived tensor gives `K∧K→K` and, on Noetherian X, `K∧G→G`. Construct these using flat perfect models, with unit `O_X`, associativity and affine comparisons. On π₀ use derived tensor, which can differ from underived tensor on coherent sheaves. ([TT90, 3.15, p. 318](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks.perfect, Derived Categories of Schemes, Remark 38.6 (tag 0FDK)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §§1.3 and 2.1, flat models and K-machines; GeneralAlgebraicKTheory §§7.2–7.7, biexact pairings.

Expose the following interface:

- `K(X) ∧ K(X) → K(X)` from the biexact tensor product on flat perfect complexes.
- `K(X) ∧ G(X) → G(X)` for noetherian X.
- `[E]·[F] = [E ⊗^L F]` in `K_0(X)`.
- `[E]·[F] = [E ⊗^L F]` in `G_0(X)` for E perfect, F coherent.
- `[O_X]·x = x` on `K_*(X)` and on `G_*(X)`.
- `f*` is multiplicative on `K_0`: `f*(x·y) = f*x·f*y`; in higher degrees this is Layer 6's.
- On `Spec A` the `K_0` product is the tensor product of projective modules (GeneralAlgebraicKTheory §7.6).

**Checks.**

- The O-class acts as the unit; on P¹, `[O(1)]²=[O(2)]` and `(1−[O(−1)])²=0`.
- On affines, the product is `[P⊗_AQ]`.
- Tensoring the x-resolution with `k(0)` produces `k⊕k[1]`, of Euler class zero.
- Underived tensor on arbitrary perfect representatives fails: it sends the quasi-isomorphism from that resolution to `k(0)` to a map `k⊕k[1]→k` which is not a quasi-isomorphism.
- Let V/k be smooth proper and nonprojective, and let `f:V→Spec k[t]` factor through `t=0`. Base change to `k[t,z₁,z₂,…]` is flat and Tor-independent, but f′ is neither flat nor projective and its target is non-Noetherian. It is outside the transfer scopes of §2.3.

For every defined proper transfer, `f_*(x·f*y)=f_*x·y` in all applicable K/G degrees. The spectrum homotopy comes from the projection isomorphism and the weak-equivalence naturality of biexact pairings. ([TT90, Proposition 3.17, p. 320](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Projection Formula V.3.12 (PDF p. 403)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 38.8 (tag 0FDM)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* the projection transformation and tensor pairing above; §2.3, transfers; GeneralAlgebraicKTheory §7.7, projection compatibility.

### 2.5 Affine and vector-bundle comparisons

Identify `K(Spec A)` with `K(A)` for every commutative ring A, and `G(Spec A)` with `G(A)` for Noetherian A. Compare the actual functors, object classes and maps, then extend the perfect comparison nonconnectively. ([Stacks.perfect, Derived Categories of Schemes, Lemma 38.3 (tag 0FDH)](https://stacks.math.columbia.edu/download/perfect.pdf); [Weibel, Example V.2.7.2 (PDF p. 391)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Exercise II.9.10(a) (PDF p. 180)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§1.4–1.5, affine models; §2.1, K and G; GeneralAlgebraicKTheory §§6.9 and 11.11, model invariance.

Under the affine comparison, pullback along `A→B` is `B⊗ᴸ_A−`. In degree zero of K use scalar extension of finite projectives; in G require finite Tor-dimension and take the alternating Tor sum unless B is flat. ([Stacks.perfect, Derived Categories of Schemes, Lemma 3.8(2) (tag 08DW)](https://stacks.math.columbia.edu/download/perfect.pdf); [Weibel, Base change maps for G∗(R) V.3.5 (PDF p. 395)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the affine comparison above; §2.2, pullback; GeneralAlgebraicKTheory §§3.1–3.2, scalar extension.

For finite B/A, affine G-transfer is restriction of scalars when A,B are Noetherian. K-transfer exists if B is finite projective over A, or admits a finite projective resolution in the Noetherian setting. Its resolving `H(A)` category is not homotopy K-theory KH(A). ([Weibel, Transfer Maps for K∗(R) V.3.3.2 (PDF p. 394)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Remark after Base change maps V.3.5 (book p.388, PDF p.396)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 3.7 (tag 0DJK)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* the affine comparison above; §2.3, transfers; GeneralAlgebraicKTheory §7.7, ring transfer.

On qcqs X with the resolution property, `K_naive(X)→K(X)` is an equivalence, including supported strict models. In particular apply it to ample-family schemes. Regularity alone does not impose the needed global resolution property. ([Stacks.perfect, Derived Categories of Schemes, Lemma 38.5 (tag 0FDJ)](https://stacks.math.columbia.edu/download/perfect.pdf); [Totaro.2004, §2, p. 4](https://arxiv.org/pdf/math/0207210); [Weibel, V.2.7.3 (PDF p. 391)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §1.6, global representatives; GeneralAlgebraicKTheory §§6.8–6.9, approximation and Gillet–Waldhausen.

Construct the vector-bundle Q-space comparison: for qcqs X with the resolution property, identify the pointed Quillen space `Ω|NQ(Vect(X))|` with `Ω∞K(X)`, naturally in pullback and compatibly with object classes and tensor pairings. This is the Q/S and strict-to-perfect comparison of the same categorical machine. For a morphism between two such schemes, identify the homotopy fibres of the restriction maps, with their connecting maps. If X is regular Noetherian separated and finite-dimensional with an ample family and Z is closed, also identify the fibre of restriction to `X∖Z` with the supported perfect K-space: the connective K₀ obstruction vanishes by §§3.2–3.3. Thus the ordinary, relative and supported specializations retain the `higherKGroup`, `relativeKSpace` and `higherKGroupWithSupports` interfaces, respectively. On this regular domain the comparison intertwines homotopy invariance and, after Layer 6, Adams operations and rational weight summands. ([TT90, 3.8–3.10, pp.316–317](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, V.2.7.3, PDF p.391](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Theorem V.7.6 and proof, PDF pp.433–434](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the strict comparison above; GeneralAlgebraicKTheory §§3.12 and 5.9, plus/Q and Q/S; supported specialization uses the supported extension criterion and Frobenius localization of §§3.2–3.3.

**Checks.**

- For a field, the comparison sends a vector space to its dimension in K₀ and an automorphism u of a line to `λ(u)` in K₁.
- For the identity restriction map the relative space is contractible; for restriction to the empty scheme its homotopy fibre is the original K-space.
- For a DVR and its closed point, the supported comparison sends the Koszul complex of a uniformizer to the positive residue-field generator, so both localization boundaries send the uniformizer loop to 1.
- On the doubled affine plane the vector-bundle comparison is not an equivalence; the resolution-property hypothesis cannot be discarded.

### 2.6 Cartan comparison and compact objects

For Noetherian X, inclusion of perfect into bounded pseudo-coherent complexes defines the Cartan map `K→G`, K-linear and compatible with finite-Tor pullback and proper perfect transfer. On π₀, `c[E]=Σ_i(−1)^i[HⁱE]`. ([Stacks.perfect, Derived Categories of Schemes, discussion before Lemma 38.4](https://stacks.math.columbia.edu/download/perfect.pdf); [TT90, Theorem 3.21, p. 328](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §§1.2 and 2.1, perfect and coherent models; §2.4, tensor pairings.

Expose the following interface:

- `c_X : K(X) → G(X)` for noetherian X.
- `c_X[E] = Σ(−1)^i` `[H^i(E)]` in `G_0(X)`.
- `c_X[V] = [V]` for a finite locally free module V.
- `c_X∘f* ≃ f*∘c_Y` for f of finite Tor-dimension.
- `c_Y∘f_* ≃ f_*∘c_X` for f proper perfect.
- `c_X(x·y) = x·c_X(y)` for x, `y ∈ K_*(X)`.
- For `X = Spec` R, `π_0 c_X` is Tau Ceti's cartanMap R (Layer 2).
- `c_X` is an equivalence for regular noetherian X (Layer 2).

**Checks.**

- Over a field the Cartan map is `id_ℤ`, and for the empty scheme it is the map of zero spectra.
- On dual numbers it sends 1 to 2 in the basis `[k]`, so `[k]` is outside its image.
- Under both affine π₀ comparisons it is precisely TauCeti.cartanMap, with its existing exact structures.

If all local rings of Noetherian X are regular, every bounded coherent object is perfect. The proof is local finite projective dimension of finitely presented modules, followed by a finite affine cover; X need not have finite Krull dimension or be separated. ([TT90, Theorem 3.21, proof, p. 328](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 11.8 (tag 0FDC)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.more-algebra, More on Algebra, Lemma 76.14 (tag 066Z)](https://stacks.math.columbia.edu/download/more-algebra.pdf)).

*Needs:* §1.2, local finite resolutions and Tor bounds.

For regular Noetherian X, Cartan is an equivalence, also nonconnectively, and negative K vanishes. More generally use the local finite-Tor condition on finitely presented modules in the bounded pseudo-coherent model. Negative vanishing comes from negative G, independent of Bass. ([TT90, Theorem 3.21, p. 328](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks.perfect, Derived Categories of Schemes, Lemma 38.4 (tag 0FDI)](https://stacks.math.columbia.edu/download/perfect.pdf); [Weibel, Theorem V.3.4 (PDF p. 395)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the local finite-resolution criterion above; GeneralAlgebraicKTheory §11.11, derived invariance, and §12.11, negative vanishing.

On affine Noetherian X, identify π₀ of the scheme Cartan map with TauCeti.cartanMap. When finite projective resolutions exist, its inverse is TauCeti.cartanEquiv. This comparison imports the existing maps and proves equality; it does not construct another categorical Cartan map. ([Stacks.perfect, Derived Categories of Schemes, Lemma 38.3 (tag 0FDH)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.more-algebra, More on Algebra, Lemma 76.14 (tag 066Z)](https://stacks.math.columbia.edu/download/more-algebra.pdf)).

*Needs:* §2.5, affine comparison; `TauCeti.cartanMap` and `TauCeti.cartanEquiv`.

For `A=k[ε]`/ε², identify `K₀(A)=ℤ[A]` and `G₀(A)=ℤ[k]`. Scheme Cartan is multiplication by 2 in every characteristic, so `[k]` is outside its image. Use the existing module calculation through the affine comparison. ([TT90, Theorem 3.21, p. 328](https://gwern.net/doc/math/1990-thomason.pdf); [Totaro.2004, §2, p. 4](https://arxiv.org/pdf/math/0207210)).

*Needs:* the affine Cartan comparison above; finite-module exact K₀ from `TauCeti.ExactK0`.

Prove the compact-object model comparison: for qcqs X, the strict/complicial realization of §1.5 identifies its objects with the compact subcategory of the supplied `D_QCoh(X)`, compatibly with the affine tilde model. The underlying perfect/compact characterization comes from the supplier contracts; the target here is its compatibility with the chosen K-model, not a second compact-generation theorem. Compactness in D of all sheaves is not asserted. ([Stacks.perfect, Derived Categories of Schemes, Proposition 17.1 (tag 09M1)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.more-algebra, More on Algebra, Proposition 80.3 (tag 07LT)](https://stacks.math.columbia.edu/download/more-algebra.pdf); [Stacks.cohomology, Cohomology of Sheaves, Lemma 50.5 (tag 08DQ)](https://stacks.math.columbia.edu/download/cohomology.pdf); [TT90, 2.4.4, p. 302](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.5, enhanced model comparison; SchemeAndStackFoundations §2.18 and EnhancedDerivedSheaves E5:presentability, compact generation and factorization.

### 2.7 Continuity and proper-support approximation

K and 𝕂 with descended supports commute with qcqs inverse limits along affine transitions. Descend finite diagrams and quasi-isomorphisms of perfect models. Use filtered-colimit compatibility of Schlichting IK for negative degrees, without assuming the scheme Bass theorem. ([TT90, 3.20.2, p. 324](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proof of 3.20, p. 324](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Theorem 7.2 (Continuity), p. 364](https://gwern.net/doc/math/1990-thomason.pdf); [Schlichting, Lemma 6.3, p. 13](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/schlneg.pdf)).

*Needs:* §1.7, finite-diagram descent; GeneralAlgebraicKTheory §§11.8 and 11.14, filtered continuity.

Construct the proper-support model comparison for locally finite-type, quasi-separated f into Noetherian Y and bounded coherent E whose cohomology sheaves have proper support over Y. Identify the chosen flasque K-model with the supplied enhanced pushforward by closed proper-support factorization, compatibly with enlarging the support. This is a model comparison, extending §2.3 to a possibly non-quasi-compact ambient X; coherent preservation is part of the E1.9 supplier contract. ([Stacks, Tags0CYS,08DS,08E2](https://stacks.math.columbia.edu)).

*Needs:* §1.5, flasque models; EnhancedDerivedSheaves E1.9, proper-support preservation and approximation.

For projective perfect f over an arbitrary qcqs base, embed X in `Pⁿ_Y`, descend the finite-presentation data and the perfect complex `Ri_*E` to a Noetherian approximation, and recover `Rf_*E` by Tor-independent base change. This supplies the projective case of the K-transfer. Import `noetherian_approximation` and `finite_presentation_limits` from SchemeAndStackFoundations §0.9 and combine them with the perfect finite-diagram descent of Layer 1. Descend the perfect complex on projective space, whose structural map is flat, rather than require flat transition maps in the approximation. ([Stacks, Proposition 32.5.4, Tag 01ZA](https://stacks.math.columbia.edu/tag/01ZA); [Stacks, Lemma 32.10.1, Tag 01ZM](https://stacks.math.columbia.edu/tag/01ZM)). ([TT90, 2.7(a),3.20.1, printed310–312,324–328](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.7, finite descent; SchemeAndStackFoundations §0.9, Noetherian approximation; EnhancedDerivedSheaves E1.9, Noetherian perfect preservation.

Nonconnective G of a Noetherian scheme has zero negative groups, using Schlichting's theorem for Noetherian abelian categories and the bounded coherent comparison. Require neither finite Krull dimension nor finite global dimension. ([Schlichting, Theorem 9.3 and Example 9.6, pp. 16–17](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/schlneg.pdf)).

*Needs:* §2.1, coherent Frobenius models; GeneralAlgebraicKTheory §12.11, negative vanishing.

### Examples

For `p:P¹_k→Spec k`, `Rp_*O=k[0]` and `Rp_*O(−2)=k[−1]`. Thus pushforward of `O(n)` has Euler value `n+1`, including negative n. The uniform pushforward bound for Pⁿ is `N=n+1` in the convention `Hⁱ=0` for `i≥N`; an affine morphism has `N=1`.

Let `A=k⊕V` with `V=⊕_{n≥0}ke_n` square-zero. The complex `A —e₀→ A` is strict perfect even though `H⁻¹=V` is not finite type. Identity pushforward preserves it. A projective perfect pushforward theorem cannot require coherence of its cohomology over a noncoherent base.

Restriction to an open commutes with proper pushforward, as does passage to the generic fibre of an arithmetic surface in the Tor-independent square. Taking the tensor factor O gives the identity case of the projection formula; for an affine morphism it is the restriction-of-scalars tensor identity.

For p:`P¹→Spec` k and `y∈Kₙ(k)`, `p_*(p*y)=y`. For a degree-d isogeny f of elliptic curves, `f_*f*y=[f_*O]·y`; the coefficient has `rank d` but need not equal d as a K₀ class.

The finite extension `ℤ[i]`/ℤ sends the unit class to 2. For a finite field extension, transfer on K₁ is the norm, while pullback is the inclusion on units. The map `ℤ→ℤ`/p preserves the rank generator.

For a Dedekind domain, affine K₀ is `ℤ⊕Pic`. On regular connected curves, Cartan identifies this with coherent G₀. On dual numbers Cartan is ×2 and fails to be surjective; equality of the two abstract group isomorphism types does not remedy this.

The dual-number residue field is not compact: maps from it to `⊕_{n≥0}k[n]`, which is degreewise also the product, give `∏_{n≥0}Extⁿ(k,k)=∏k` rather than `⊕k`. The unit and all perfect objects pass the compactness test.

For countably many disjoint affine lines, the origin sheaf on one component has proper support over k and pushes to `k[0]`, despite the ambient morphism being non-quasi-compact. This tests the separate proper-support target.

Filtered affine presentations recover `Kₙ(colim A_i)=colim` `Kₙ(A_i)`. Absolute Noetherian approximation presents qcqs X over ℤ as a limit of finite-type schemes with affine transitions, so its K-groups are computed from those stages. Negative G vanishes for every Noetherian scheme; the regular-scheme consequence imposes no extra uniform dimension bound.

### Dependencies

Layer 1; GeneralAlgebraicKTheory Layers 3, 5–7 and 11–13; GrothendieckEulerForms’ existing K₀ and Cartan maps; GeneralAlgebraicKTheory §§3.1–3.2 and 3.14; AlgebraicVectorBundles L0B; EnhancedDerivedSheaves E1; SchemeAndStackFoundations §§0.9 and 2.18 for Noetherian approximation, projection and Tor-independent base change; JacobianChallenge Layer C for ordinary proper coherence and EnhancedDerivedSheaves E1.9/E2.8 for its enhanced proper-support and perfect-preservation contracts. This layer constructs their K/G-model comparisons and the perfect-projective approximation application.

## Layer 3: Localisation, residues and Witt supports

### 3.1 Supported categories and spectra

Throughout the ordinary-scheme support theorems, X is qcqs and each closed support has quasi-compact open complement. The definition as a thick subcategory still makes sense on any scheme, but a uniform globally bounded strict model need not represent every perfect object there.

For a closed subset `Z⊂X`, `Perf_Z(X)` consists of perfect E whose restriction to `X∖Z` vanishes. It is thick, depends only on the subset, is monotone in Z, and satisfies `Perf_Z∩Perf_W=Perf_{Z∩W}`. Derived pullback takes support to its inverse image, and tensor intersects supports. On qcqs X use the supported Frobenius and Waldhausen models. ([TT90, Definition 3.1 (p. 313)](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks.perfect, Remark 38.9 (tag 0FDN)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Definition 6.1 (tag 08DA)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §§1.3 and 1.5, thick perfect models and restriction.

Expose the following interface:

- The supported object property is `E|_{X∖Z} ≅ 0` on perfect derived objects.
- The supported full subcategory is a triangulated subcategory closed under isomorphisms.
- Direct summands of objects of `Perf_Z(X)` lie in `Perf_Z(X)`.
- `E ∈ Perf_Z(X)` iff Supp `H^i(E) ⊆ Z` for all `i ∈ ℤ`.
- `Z ⊆ Z'` implies `Perf_Z(X) ≤ Perf_{Z'}(X)`.
- `Perf_Z(X)` ⊓ `Perf_W(X) = Perf_{Z∩W}(X)`.
- `Perf_X(X) = D_perf(O_X)`.
- `E ∈ Perf_∅(X)` iff `E ≅ 0`.
- For f: `X' → X`, `Lf^*` maps `Perf_Z(X)` into `Perf_{f^{-1}Z}(X')`; restriction to an open V maps `Perf_Z(X)` into `Perf_{Z∩V}(V)`.
- `E ∈ Perf_Z(X)`, `F ∈ Perf_W(X)` imply `E ⊗^L F ∈ Perf_{Z∩W}(X)` (Layer 1).
- On `X = Spec` A with `Z = V(I)`, `E = M`~ lies in `Perf_Z(X)` iff every `H^i(M)` has Module.support inside `V(I)` (Layer 1).
- For `s ∈ Γ(X, O_X)`, `cone(s: O_X → O_X) ∈ Perf_{V(s)}(X)`.

**Checks.**

- Full support admits every perfect object; empty support admits only zero objects.
- At `Spec ℤ_(p)`, `Cone(p)` is supported at the closed point, whereas O is not.
- On dual numbers, the residue field has full cohomological support but fails perfectness.
- Affinely `Cone(a)` is supported on `V(a)`, and the cohomology module A/a has exactly that module support.

For qcqs X with quasi-compact complement of Z, define `𝕂(X on Z)` from the supported Frobenius pair. Construct enlargement, pullback and tensor pairings into intersected supports. Its supported perfect category is idempotent complete, so the degree-zero part of the comparison uses the same argument as §2.1. It is the fibre spectrum, agrees with connective supported K in nonnegative degrees, is zero for empty support and equals `𝕂(X)` for full support. Layer 5 proves the Bass comparison. ([TT90, Definition 3.1 (p. 313)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Definition V.7.6.3 (PDF p. 434)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, 3.15 (pp. 318-319)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the supported Frobenius model above; §2.1, nonconnective K and its idempotent-complete comparison; §2.4, pairings; the fibre identification uses the exactness construction and Frobenius localization of §§3.2–3.3.

Expose the following interface:

- `𝕂(X on Z)`, a spectrum; `K_n(X on Z) := π_n 𝕂(X on Z)`, `n ∈ ℤ`.
- The map `𝕂(X on Z) → 𝕂(X)` induced by `Perf_Z(X) ⊆ Perf(X)`.
- For `E ∈ Perf_Z(X)`, `[E] ∈ K_0(X on Z)`, additive in distinguished triangles and `[E[1]]` = `−[E]`.
- `𝕂(X on X) ≃ 𝕂(X)` compatibly with forgetting support.
- `𝕂(X on ∅) ≃ 0`.
- `f^*: 𝕂(X on Z) → 𝕂(X' on Z')` for `f^{-1}(Z) ⊆ Z'`, with `id^* = id` and `(fg)^* ≃ g^* f^*`.
- For `Z ⊆ Z'`, `𝕂(X on Z) → 𝕂(X on Z')` compatible with forgetting support and pullback.
- `𝕂(X on Z) ∧ 𝕂(X on W) → 𝕂(X on Z ∩ W)`, associative and commutative up to coherent homotopy (TT 3.15.4); `𝕂(X on Z)` is a `𝕂(X)`-module spectrum.
- For f: `X' → X` proper and perfect between noetherian schemes with `f(Z') ⊆ Z`, `Rf_*` induces `𝕂(X' on Z') → 𝕂(X on Z)` (TT 3.16.7; Layer 2).
- For `n ≥ 0`, `K_n(X on Z)` equals the Waldhausen `K_n` of TT's category of perfect complexes acyclic off Z.

**Checks.**

- Empty support gives zero in every integer degree; full support gives absolute K.
- At a DVR, `[Cone(πⁿ)]` maps to n in supported `K₀≅ℤ`.
- On A¹ the support `V(x²)` has the same theory as the reduced origin, including `K₁=k×`. It is not `K(k[x]/x²)`, whose K₁ has extra nilpotent units.
- On an affine principal support compare with the ring support theory for `{1,s,s²,…}`.

**Checks (negative degrees).**

- For full support on the nodal affine curve of §2.1, `K₋₁^X(X)=ℤ`, whereas `π₋₁K(X on X)=0`. For full support on Spec ℤ and for empty support on either scheme the degree −1 group is zero.

### 3.2 Extension and localization of perfect objects

Let j:`U→X` be a quasi-compact open immersion of qcqs schemes, `Y=X∖U`, and T,Z closed subsets with quasi-compact complements. These hypotheses govern all the extension and quotient assertions below.

On affine X and quasi-compact `U⊂X`, a perfect F on U extends after adding a shifted vector bundle; `F⊕F[1]` extends without that choice. With support in `T∩U`, where `X∖T` is quasi-compact, `F⊕F[1]` extends with support in T. Prove these finite-complex extension assertions before localization. ([Stacks.perfect, Lemma 36.13.6 (tag 08EG)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Lemma 36.13.8 (tag 08EI)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Lemma 36.13.10 (tag 08EK)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §§1.4 and 3.1, affine perfect and support models.

On affine X, let E,E′ belong to `D_QCoh(X)` with E perfect. Maps E|`U→E′`|U lift as roofs E←`E₁→E′`, with E₁ perfect and the left map invertible on U; one can take `E₁=E⊗ᴸI` for perfect I. On qcqs X, maps in `D_QCoh(X)` from a perfect object to an object supported on `V(f)` are killed by some fⁿ. ([Stacks.perfect, Lemma 36.13.7 (tag 08EH)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Lemma 36.13.9 (tag 08EJ)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* §1.4, affine derived models; SchemeAndStackFoundations §2.18, quasicoherent derived operations.

For qcqs X, quasi-compact U and T with quasi-compact complement, let `E∈D_QCoh(X)`. A map `P→E`|U from perfect P supported in `T∩U` extends after replacing P by a direct-summand enlargement R|U, with R perfect supported in T. The additional summands are finitely many shifted copies of P. Consequently supported restriction is dense up to retracts. ([Stacks.perfect, Lemma 36.13.11 (tag 09IM)](https://stacks.math.columbia.edu/download/perfect.pdf); [TT90, Lemma 5.5.1 (p. 343)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 5.5.2 (p. 343)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the affine roof lifting above; SchemeAndStackFoundations §2.18, perfect generators; EnhancedDerivedSheaves E5:presentability, compact factorization.

`D_QCoh,T(X)` has a single perfect generator when X is qcqs and `X∖T` quasi-compact. Orthogonality to all shifts of this generator detects zero. On `Spec A` with `T=V(f₁,…,fᵣ)`, use the finite Koszul complex on those generators. ([Stacks.perfect, Lemma 36.15.4 (tag 0A9A)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Lemma 36.15.2 (tag 09IR)](https://stacks.math.columbia.edu/download/perfect.pdf)).

*Needs:* SchemeAndStackFoundations §2.18, the perfect generator; the supported factorization above.

For `P,E∈D_QCoh(X)` with P perfect and E supported on T, every `P→E` is killed after tensoring P with a perfect `I→O_X` invertible off T. The cone of `I⊗ᴸP→P` is perfect supported on T and receives a factorization of the original map. The variant with pseudo-coherent P requires E bounded below. ([Stacks.perfect, Lemma 36.17.5 (tag 0A9C)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.perfect, Proposition 36.17.1 (tag 09M1)](https://stacks.math.columbia.edu/download/perfect.pdf); [Stacks.derived, Lemmas 13.37.3–13.37.4 (tags 09SN, 09SP)](https://stacks.math.columbia.edu/download/derived.pdf)).

*Needs:* the supported generator and factorization above; §1.3, perfect tensor.

**Checks.**

- On the spectrum of a DVR, with generic open j, the identity on `O_U` cannot be lifted by a perfect roof into `j_!O_U`: derived global sections of this target vanish. It is not quasicoherent and is excluded.
- On `Spec k[t]`, the map `O→O/(tⁿ)` is killed by `tⁿ`, and factors through the perfect cone of multiplication by `tⁿ`.
- For `U=X` a map between the stated quasicoherent derived objects has the roof with identity denominator; for a zero target its extension and supported factorization can be zero.

For qcqs X, quasi-compact U with complement Y, and Z with quasi-compact complement, restriction embeds the Verdier quotient `Perf_Z(X)`/`Perf_{Y∩Z}(X)` fully faithfully in `Perf_{U∩Z}(U)`. Prove both roof lifting and equality of roofs after a further denominator, using Mathlib's existing triangulated localization. ([TT90, Proposition 5.2.3 (pp. 338-339)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proposition 5.2.4 (p. 339)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Theorem V.7.7 (PDF p. 434)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the roof lifting and supported factorization above; Mathlib triangulated localization.

A supported perfect F on U extends to `Perf_Z(X)` precisely when `[F]` lies in the image of `K₀(X on Z)`. Its failure to extend is the class of `[F]` modulo this image, equivalently its image under the negative boundary after localization has been proved. ([TT90, Key Proposition 5.2.2 (p. 338)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proposition 5.5.4 (p. 344)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the fully faithful quotient and extension-up-to-shift above; GeneralAlgebraicKTheory §11.4, dense K₀ criterion.

The supported Frobenius-pair sequence realizes `Perf_{Y∩Z}(X)→Perf_Z(X)→Perf_{U∩Z}(U)`, with fully faithful first arrow and quotient functor fully faithful and dense up to retracts. This is the exactness hypothesis for Schlichting localization; essential surjectivity is stronger and unnecessary. ([TT90, 5.2 (p. 338)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Proof of Theorem V.7.6 (PDF p. 434)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the quotient and extension-up-to-shift above; §1.5, Frobenius models; GeneralAlgebraicKTheory §11.1, exact Frobenius sequences.

### 3.3 Localization spectra and oriented boundaries

Use the same support and open hypotheses as the preceding subsection. The exact sequence of Frobenius pairs is the input to nonconnective localization. Bass contraction is not used here.

Apply Frobenius-pair localization to obtain `𝕂(X on Y∩Z)→𝕂(X on Z)→𝕂(U on U∩Z)` as a fibre sequence. Here X is qcqs and U and `X∖Z` are quasi-compact. Its long exact sequence runs through every integer degree without a K₀-surjectivity assumption. ([TT90, Theorem 7.4 (p. 365)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Theorem V.7.6 (PDF p. 433)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, 5.1.5 (p. 337)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §3.2, exactness up to retracts; GeneralAlgebraicKTheory §11.15, Frobenius-spectrum localization.

For connective K the target is the cover of `K(U on U∩Z)` whose π₀ is the image of supported restriction and whose positive groups are unchanged. Thus exactness ends at `K₀(U on U∩Z)`; its cokernel embeds by the boundary in `K₋₁(X on Y∩Z)`. ([TT90, Theorem 5.1 (p. 337)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 5.2 (p. 338)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §3.2, the K₀ extension criterion; GeneralAlgebraicKTheory §6.18, cofinality.

Choose the localization boundary `∂ₙ:Kₙ(U on U∩Z)→Kₙ₋₁(X on Y∩Z)` to be right `K_*(X)`-linear and to send the loop of an endomorphism invertible on U to its cone class in degree zero. In particular `∂[π]=+[k]`. The left-linear convention is `∂ₙˡ=(−1)ⁿ⁻¹∂ₙ`; specify its comparison with the supplier's suspension convention. ([TT90, Theorem 7.4, (7.4.2) (p. 365)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Theorem V.7.6 (PDF p. 433)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example V.6.1.2 (PDF p. 414)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the fibre sequence above; GeneralAlgebraicKTheory §§8.11 and 8.13, cone orientation and boundary pairing; §2.4, tensor.

Expose the following interface:

- `∂: K_n(U on U∩Z) → K_{n−1}(X on Y∩Z)`, a group homomorphism for each `n ∈ ℤ`.
- `∂ ∘ j^* = 0`.
- `ker(K_n(X on Z) → K_n(U on U∩Z)) = im(K_n(X on Y∩Z) → K_n(X on Z))`, and im `∂ = ker(K_{n−1}(X on Y∩Z) → K_{n−1}(X on Z))`.
- ∂ commutes with pullback along f: `X' → X` with `f^{-1}(U) = U'` (Layer 3).
- `∂(x · j^*y) = ∂(x) · y` for `y ∈ K_*(X)` (Layer 3); `∂(j^*y · x) = (−1)^{|y|}` `y · ∂(x)`.
- `∂: K_0(U on U∩Z) → K_{−1}(X on Y∩Z)` vanishes on `[F]` iff F extends to `Perf_Z(X)` (Layer 3).
- For X regular noetherian and `α ∈ End(O_X^m)` an isomorphism on U: `∂(λ[α|_U]) = [cone(α)] ∈ K_0(X on Y)`.
- `∂^left_n := (−1)^{n−1}∂_n` is left-linear, `∂^left(j^*y·x) = y·∂^left(x)`, and equals ∂ on `K_1`; conversions between the two normalisations used by consumers.

**Checks.**

- At `ℤ_(p)`, `∂[p]=1`; at `p=2`, `∂[12]=2`.
- Units of the DVR have zero boundary, and empty support has zero boundary.
- Negating the boundary sends p to −1 and fails the chosen cone orientation.

Derived pullback yields a morphism of supported localization fibre sequences whenever the relevant schemes and open complements are qcqs. Consequently pullback commutes with ∂, also with enlarged target supports containing the inverse image. Include support enlargement and open restriction as special cases. ([TT90, Proof of Theorem 7.4 (p. 365)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 3.14 (pp. 317-318)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §2.2, pullback; the natural Frobenius localization sequence above.

For x of degree p and y of degree q defined over X, `∂(x·j*y)=∂x·y` with all three supports intersected. Graded commutativity then gives `∂(j*y·x)=(−1)^q` `y·∂x`. The same convention applies to G-localization and the DVR sequence. ([Weibel, Exercise V.8.2 (PDF p. 442)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Exercise V.5.3 (PDF p. 413)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, V.6.6.1 (PDF p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §2.4, supported tensor pairings; GeneralAlgebraicKTheory §8.13, right-linear boundary and suspension signs.

### 3.4 Excision and affine support models

Retain the qcqs and quasi-compact-complement assumptions. “Infinitely near” in the flat excision theorem means that a flat map induces an isomorphism on a closed finite-presentation thickening with the given support; its powers then give the required infinitesimal comparison.

A qcqs morphism between qcqs schemes is an isomorphism infinitely near a finitely presented Y if it is flat above Y and its inverse-image closed fibre is Y. Derived pullback and direct image give inverse equivalences on supported bounded-above quasicoherent objects and on supported perfect objects. Prove independence from the chosen finitely presented thickening. ([TT90, Definition 2.6.2.1 (p. 306)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Theorem 2.6.3 (pp. 307-308)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Examples 3.19.2 (p. 323)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §§1.3–1.4, supported derived models; SchemeAndStackFoundations §2.18, derived base change.

Infinitely-near isomorphisms induce equivalences on supported 𝕂. Include an open neighborhood of the support, a Nisnevich neighborhood, Noetherian I-adic completion, and henselization along a finitely generated ideal. These are equivalences with supports, not invariance of unrestricted K under completion. ([TT90, Proposition 3.19 (p. 322)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Theorem 7.1 (p. 364)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Proposition V.7.9 (PDF p. 435)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the supported equivalence above; §3.1, spectra; GeneralAlgebraicKTheory §11.11, derived invariance.

For finitely many pairwise disjoint closed supports with quasi-compact complements, direct sum gives `Perf_{⊔Zᵢ}(X)≃∏Perf_{Zᵢ}(X)`, hence the same finite-product decomposition of supported K-spectra. ([TT90, Proof of Theorem 10.3, (10.3.9) (p. 385)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Corollary 8.1.4 (p. 368)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §3.1, support categories; §3.3, localization; GeneralAlgebraicKTheory §5.10, additivity.

On `Spec R`, support in `V(s)` means the perfect complex becomes acyclic over `R[1/s]`. Compare its connective K with the ring supported model and its localization sequence. For finitely generated I, support in `V(I)` is equivalent to I-power-torsion cohomology. ([Weibel, Theorem V.2.6.3 (PDF p. 390)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§1.4 and 2.5, affine comparison; GeneralAlgebraicKTheory §9.13, ring supports.

For an effective Cartier divisor on a qcqs scheme with an ample family, let `H_Z` be the exact category of supported sheaves admitting vector-bundle resolutions of length at most one. Its K-spectrum is the connective cover of supported 𝕂. On `Spec R` with s a nonzerodivisor recover the ring `H_s` localization theorem. ([Weibel, Corollary V.7.6.1 (PDF p. 433)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Exercise V.3.16 (PDF p. 407)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, Exercise 5.7 (p. 350)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §1.6, strict resolutions; §3.3, localization; GeneralAlgebraicKTheory §9.13, nonzerodivisor localization.

### 3.5 Coherent support and dévissage

All coherent categories here are on Noetherian schemes. Regularity is imposed only for the supported Cartan equivalence. The ring divisor comparison assumes a nonzerodivisor; the separate coherent Euler formula also records its annihilator when that assumption is dropped.

For Noetherian X define `Coh_Z(X)` by coherent sheaves vanishing off Z. It is a Serre subcategory, with full and empty support identities. It includes sheaves on every infinitesimal thickening of Z and is generally larger than `Coh(Z)` for a chosen reduced structure. ([Weibel, Example V.6.11 (PDF p. 423)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Application II.6.4.2 (PDF p. 129)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §1.2, coherent sheaves; Mathlib Serre-subcategory APIs.

Expose the following interface:

- `Coh_Z(X)` as an ObjectProperty of `Coh(X)` (or as a full subcategory).
- `Coh_Z(X)` is closed under subobjects, quotients and extensions.
- `F ∈ Coh_Z(X)` iff `F|_{X∖Z} = 0` iff Supp `F ⊆ Z`; on `Spec A`, `M~ ∈ Coh_{V(I)}` iff `Module.support M ⊆ V(I)` iff `I^n M = 0` for some n.
- `Z ⊆ Z'` implies `Coh_Z(X) ⊆ Coh_{Z'}(X)`.
- For a closed immersion i: `Y → X` into noetherian X with `|Y| ⊆ Z`, `i_*`: `Coh(Y) → Coh_Z(X)` is exact.
- For flat f: `X' → X`, `f^*` maps `Coh_Z(X)` to `Coh_{f^{-1}Z}(X')`.

**Checks.**

- Full support is `Coh(X)`, and empty support is the zero Serre category.
- ℤ/p³ is supported on `V(p)`, while ℤ is not.
- An affine finite module belongs exactly when its module support lies in `V(I)`.
- The module `k[x]`/x² is supported at the reduced origin but is not a module on that reduced closed scheme; this category must contain nilpotent thickenings.

Restriction induces `Coh(X)`/`Coh_Z(X)≃Coh(U)` for Noetherian X. Establish exactness, extension of coherent sheaves from U, and the universal Serre-quotient property; it is not a fully faithful functor before taking the quotient. ([Weibel, Application II.6.4.2 (PDF p. 129)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Stacks.Properties, Lemma 28.23.2 (tag 01PF)](https://stacks.math.columbia.edu/download/properties.pdf)).

*Needs:* the coherent support category above; SchemeAndStackFoundations §1.1, coherent gluing.

For any closed subscheme i:`Z→X` of a Noetherian scheme, dévissage identifies `G(Z)` with `K(Coh_{|Z|}(X))`. Filter coherent sheaves by powers of the defining ideal. Hence G is unchanged by nilpotent thickenings and depends only on the closed subset in this supported comparison. ([Weibel, Exercise V.4.3 (PDF p. 410)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Application V.4.4 (PDF p. 409)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the support category and ideal-power filtration above; GeneralAlgebraicKTheory §4.8, dévissage.

The coherent Serre quotient and dévissage give `G(Z)→G(X)→G(U)` as a fibre sequence. Negative G is zero, so the long exact sequence ends in `G₀(U)→0`. Tensor by perfect objects makes it a `K(X)`-module sequence with the right-linear boundary convention. ([Weibel, Example V.6.11 (PDF p. 423)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example V.6.11 (PDF p. 424)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, §7, 3.2 and Proposition 3.1 context (printed p. 120)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* the Serre quotient and dévissage above; GeneralAlgebraicKTheory §§4.14 and 8.13, localization and products.

Cartan gives a map of the perfect and coherent localization sequences and hence `c_Z`:`𝕂(X on Z)→G(Z)`. Its π₀ formula is the alternating cohomology class, interpreted through coherent dévissage. For regular Noetherian X all three comparison maps are equivalences. ([Weibel, Remark V.7.6.2 (PDF p. 433)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, Theorem 3.21 (p. 328)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §2.6, Cartan; §3.3, perfect localization; the coherent sequence above.

For regular Noetherian X, `𝕂(X on Z)≃G(Z)` for every closed Z. If Z itself is regular, `Ri_*` further identifies `K(Z)` with the supported spectrum. A singular or nonreduced Z cannot in general replace `G(Z)` by `K(Z)`; keep this distinction in every use of dévissage. ([Weibel, Remark V.7.6.2 (PDF p. 433)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Exercise III.4.4 (PDF p. 223)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example I.3.10.2 (PDF p. 34)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §2.6, regular Cartan; the supported comparison above.

For Noetherian R and α:`M→M` invertible after inverting s, `∂[α]=[coker α]−[ker α]` in coherent supported K₀. In particular `∂[s]=[R/s]−[Ann(s)]`, and the second term vanishes only for a nonzerodivisor. The cochain cone occupies degrees −1 and 0 with this order of signs. ([Weibel, Example V.6.1.2 (PDF p. 414)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Exercise V.5.1 (PDF p. 413)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Exercise IV.7.9 (PDF pp. 340-341)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the coherent localization above; GeneralAlgebraicKTheory §8.11, coker-minus-ker boundary.

G commutes with inverse limits of Noetherian schemes along affine flat transitions when the limit is Noetherian. Apply this to neighborhoods of a point and to nonempty opens of an integral scheme. The resulting generic group is K of the function field; arbitrary nonflat G-pullback is not used. ([Quillen, §7, Proposition 2.2 (printed p. 117)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* the coherent models above; GeneralAlgebraicKTheory §2.6, filtered continuity.

### 3.6 Unit loops, DVR boundaries and specialization

For commutative A, define `λ_A:A×→K₁(Spec A)` through `GL₁→GL→BGL⁺` and the plus/Q comparison, followed by the affine scheme comparison. It is natural and multiplicative-to-additive. Its definition uses the canonical stable unit loop; the full `K₁=GL`/E theorem is not needed. ([Weibel, Exercise IV.7.9 (PDF p. 340)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Definition IV.1.1 (PDF p. 268)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §2.5, affine comparison; GeneralAlgebraicKTheory §§3.3–3.4 and 3.12, stable units and plus/Q.

Expose the following interface:

- `λ_A: Additive(A^×) →+ K_1(Spec A)`, u ↦ loop of the `1 × 1` matrix u.
- `λ_A(1) = 0`.
- `λ_A(uv) = λ_A(u) + λ_A(v)`.
- For φ: `A → B`, `φ^*` `λ_A(u) = λ_B(φ(u))`.
- The composite of `A^×→GL(A)/E(A)` with GeneralAlgebraicKTheory §3.14’s comparison and the affine scheme comparison is `λ_A`.
- For u, `w ∈ A^×`, `λ(u)·λ(w) ∈ K_2(Spec A)` is the product of GeneralAlgebraicKTheory §7.4; it is bilinear in `(u, w)`.

**Checks.**

- The loop of the unit 1 is zero.
- In ℚ×, the boundary of p²/3 at `p≠3` is 2, detecting a nonzero loop.
- The assignment respects multiplication of units, not their addition: at `p=3`, `[3+3]` has boundary 1 while `[3]+[3]` has boundary 2.
- For fields this is the size-one stable matrix class under GeneralAlgebraicKTheory §3.14's plus comparison.

For every commutative A, transport AlgebraicKTheory A2's determinant, scalar section, SK₁ carrier and split decomposition through GeneralAlgebraicKTheory §§3.3–3.4's classical aliases and §3.14's K₁ comparison. Retain the transported stable determinant `K₁(A)→A^×`, its kernel `SK₁(A)` and the splitting `K₁(A)≃A^×⊕SK₁(A)`, including the determinant-one representatives, the inclusion of `SK₁(A)` and the scalar-extension maps. Under the affine K-theory comparison, prove the unit-loop determinant comparison, identifying the supplied scalar section with the scheme unit loop. Prove the projective-automorphism determinant comparison by the affine finite-projective dictionary and the componentwise determinant object of AlgebraicVectorBundles L0C. Using A4's semilocal shortening and elementary reduction, derive vanishing of the semilocal determinant kernel and the local determinant isomorphism on these groups, including the semilocal and local affine scheme identifications. The inverse splitting adds the unit loop and kernel inclusion. No equivariance or semisimplicity hypothesis on projective automorphisms is imposed. (Weibel III.1.1.1–1.1.4, pp.179–180, Lemma 1.4, pp.183–184, and Proposition 1.6.4, p.186.)

*Needs:* the unit-loop comparison above; AlgebraicKTheory A2 and A4, determinant and semilocal range; GeneralAlgebraicKTheory §3.14, K₁ identification.

**Checks.**

- The determinant of diag(u,v) is uv, so the section sends a unit to its actual stable loop and is injective even when `SK₁(A)` is nonzero.
- Over ℤ, diag(−1) represents the nonzero unit class and diag(−1,−1) has trivial stable class. In characteristic two the unit −1 equals 1.
- For a field k and for a commutative local ring the kernel vanishes, while no vanishing is asserted for an arbitrary commutative ring. Finite-level determinant-one representatives are compared after stabilization.
- For the semilocal ring `A=k×k`, the projective module with component ranks two and one and automorphism `(diag(u,v),w)` has determinant `(uv,w)`. The affine scheme comparison preserves this pair of units without imposing a common rank on the components.
- The zero ring has trivial units and K₁; the split comparison is the zero-group equivalence.

For a DVR O with fraction field L and residue k, regular dévissage gives `K(k)→K(O)→K(L)`. Negative groups vanish. Its degree-zero end has `K₀(k)=K₀(O)=K₀(L)=ℤ`, zero closed-point pushforward, and restriction the identity under rank. ([Weibel, Gersten's DVR Conjecture 6.9 (PDF p. 421)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Dedekind domains, (6.6) (PDF p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§2.6 and 3.5, regular dévissage; §3.3, localization.

Define the DVR boundary by the scheme-supported connecting map followed by inverse regular dévissage. It is the single scheme-theoretic boundary used by the low-degree and finite-local-field roadmaps, with `∂λ(π)=[k]`. ([Weibel, Gersten's DVR Conjecture 6.9 (PDF p. 421)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proof of Theorem V.6.9.1 (PDF p. 422)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the DVR fibre sequence above; §3.3, cone orientation.

Expose the following interface:

- `∂_S`: `K_n(L) →+ K_{n−1}(k)` for `n ∈ ℤ`.
- `∂_S ∘ (O → L)^* = 0`.
- ker `∂_S = im(K_n(O) → K_n(L))` and im `∂_S = ker(i_*: K_{n−1}(k) → K_{n−1}(O))`.
- `∂_S(λ(u)) = v(u)·[k]` (Layer 3).
- `∂_S(λ(π)) = [k]` for every uniformiser π.
- `∂_S(x·y) = ∂_S(x)·ȳ` for `y ∈ K_*(O)` with image `ȳ ∈ K_*(k)`.
- `∂_S(λ(f)·λ(u)) = v(f)·λ_k(ū)` for `u ∈ O^×` (Layer 3).
- For a local flat map `O → O'` of DVRs with `mO' = m'^e`, `∂_S'(x_{L'}) = e·(k → k')^*(∂_S x)`: pulling back the support category multiplies by the `length e` of O'/mO' (Layer 3).
- The completion `O → Ô` `(e = 1)` and the henselisation `O → O^h` identify the boundaries (Layer 3 on the support term).
- `∂^left_n = (−1)^{n−1}∂_S` satisfies `∂^left(x·y)=x̄·∂^left(y)` for `x ∈ K_*(O)`: on `K_2`, `∂^left` is the inverse of `∂_S` in multiplicative notation.
- `∂_S ∘ λ` agrees with the cokernel-length boundary of GeneralAlgebraicKTheory §8.12, through the affine and supported Cartan comparisons; for f in `L^×` it is `v(f)·[k]`.

**Checks.**

- At `ℤ_(p)`, `[p]` has boundary 1 and `[p⁻¹]` boundary −1; `[12]` at `p=2` gives 2.
- Integral units vanish and the degree-zero boundary lands in `K₋₁(k)=0`.
- The parameter t of `k[[t]]` has boundary 1.
- In the ramified extension at `1+i` of `ℤ_(2)[i]`, the boundaries of 2 and `1+i` are respectively 2 and 1.
- The negative orientation fails all the parameter normalizations.

For normalized v:`L×→ℤ`, prove `∂λ(f)=v(f)[k]` by the cone of multiplication by π, additivity, and vanishing on O×. This comparison must translate Mathlib's multiplicative-valued ordFrac to the additive integer valuation explicitly. ([Weibel, Proof of Theorem V.6.9.1 (PDF p. 422)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example V.6.1.2 (PDF p. 414)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, V.6.6 (PDF p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the boundary above; Mathlib `Ring.ordFrac`; GeneralAlgebraicKTheory §8.12, positive DVR boundary.

For `u∈O×` and `f∈L×`, right linearity gives `∂(λ(f)λ(u))=v(f)λ(ū)`; reversing the factors negates the answer. Products of two integral units have zero boundary. The complete tame symbol and the value on `(π,π)` belong to the separate symbols roadmap and are not premises here. ([Weibel, V.6.6.1 (PDF p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the valuation formula above; §3.3, right-linearity and the left sign.

For a parameter s define specialization `σ_s(a)=∂(λ(s)·a)`. Replacing s by us gives `σ_us(a)=σ_s(a)−λ(ū)∂a=σ_s(a)+(−1)^n∂a·λ(ū)` in degree n. Derive this sign from right linearity rather than importing an unqualified printed formula. ([Weibel, V.6.6.4 (PDF p. 418)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the ordered-product boundary above; §2.4, tensor products.

Expose the following interface:

- `λ_s: K_n(L) →+ K_n(k)`, `λ_s(a) = ∂_S(λ(s)·a)`.
- `λ_s(j^*a) = π^*a` for `a ∈ K_n(O)` (Layer 3).
- `λ_{us}(a) = λ_s(a) − λ_k(ū)·∂_S(a)`.
- `λ_s(λ(s)) = ∂_S(λ(s)·λ(s))`; in degree one `λ_s(λ(w)) = λ_k(w̄)` for units w.
- `λ_s(a·j^*y) = λ_s(a)·ȳ` for `y ∈ K_*(O)`.

**Checks.**

- At `ℤ_(5)` with parameter 5, specialization of `[2]` is [2 mod 5].
- Specialization sends `1∈K₀(ℚ)` to `1∈K₀(𝔽₅)`.
- Replacing 5 by 10 changes the value on `[5]` by −[2 mod 5], which is nonzero.
- On `[s]·[w]`, with w integral and invertible, the parameter change is `−[ū]·[w̄]`. This fixes the minus sign in degree two as well.

Specialization of a class restricted from O is its reduction to k: `σ_s` `j*=π*`. Prove this from `∂λ(s)=1` and right linearity, including the compatible finite-coefficient assertion once coefficient pairings are supplied. ([Weibel, Lemma V.6.7.3 and its proof (PDF pp. 419-420)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the specialization definition above; §3.3, exactness and right-linearity.

If k is algebraically closed and A is a nonzero commutative k-algebra, `Kₙ(k)→Kₙ(A)` is injective in every degree. Descend to a finitely generated subalgebra and a k-valued closed point to construct a retraction; use continuity for general A. ([Weibel, Corollary V.6.7.4 (PDF p. 420)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §2.7, continuity; §2.5, affine comparison; Mathlib weak Nullstellensatz.

### 3.7 Divisors, curves and arithmetic surfaces

For Noetherian integral X and a rational function f invertible on U, the codimension-one generic-length component of `∂[f]` is `ord_y`(f). Express it as `ℓ(O_y/a)−ℓ(O_y/b)` for `f=a/b`; only when `O_y` is a DVR identify this with a normalized valuation. On a Dedekind scheme this is the divisor map. ([Weibel, V.9.1 (PDF p. 443)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, §7, Lemma 5.16 (printed p. 128)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* §3.5, coherent cone boundary; SchemeAndStackFoundations §5.4, length divisors.

Finite pushforward gives a map of coherent localization sequences, including their residue fibre terms. For finite extensions of Dedekind domains, generic transfer commutes with the sum of residue-field transfers. Verify residue degrees in degree zero and norm compatibility in degree one. ([Weibel, V.6.6.3 (PDF p. 418)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§2.3 and 3.5, finite transfer and coherent localization.

For a Dedekind domain R with fraction field F, pass to the limit over finite closed subsets to obtain `⊕_pKₙ(R/p)→Kₙ(R)→Kₙ(F)→⊕_pKₙ₋₁(R/p)`. The degree-one boundary is the divisor map; the basis vector at p maps to `[R/p]=[R]−[p]`, hence to the inverse ideal class under `ℤ⊕Pic(R)`. ([Weibel, (6.6) (PDF p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, V.6.6 (PDF p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§3.5–3.6, continuity and DVR boundaries; JacobianChallenge Layer A, divisor dictionary.

For Noetherian Y of dimension one, localization and coherent dévissage give a sequence from the sum over non-generic closed points, through `G(Y)`, to the sum of K of its generic residue fields. At an integral singular point the degree-one boundary is the length order, not an assumed DVR valuation. ([Weibel, Smooth Curves 6.12 (PDF p. 424)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Exercise V.6.1 (PDF p. 426)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §3.5, coherent localization and dévissage.

For a proper integral curve X/k and `a∈Kₙ₊₁(k(X))`, the finite sum `Σ_xN_{k(x)/k}∂_x(a)` is zero in `Kₙ(k)`. This follows by composing the localization boundary with proper pushforward; finiteness follows by spreading a over an open. ([Weibel, Weil Reciprocity Formula 6.12.1 (PDF p. 424)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proof of 6.12.1 (PDF p. 425)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §2.3, proper transfers; the finite transfer and localization comparisons above.

For a flat finite-type integral regular surface over a Dedekind base with pure one-dimensional nonempty closed fibres, localization over finite sets of places gives `⊕_vG(𝓧_v)→K(𝓧)→K(𝓧_U)`. Passing to the generic fibre retains G₁ of each possibly singular fibre, including its closed-point kernel and divisor cokernel; it is not merely a sum of component function-field units. ([Weibel, Example V.6.11 (PDF p. 423)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, §7, Proposition 2.2 (printed p. 117)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* §3.5, coherent localization; §2.4, base-change comparison.

At a generic point c of a vertical component C of that surface, the composite of the vertical G-boundary with restriction and dévissage equals the DVR boundary of `O_{𝓧,c}`. Include the degree-two compatibility needed for elliptic K-theory without discarding the fibre's codimension-two terms. ([Weibel, V.6.6.1 (PDF p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, §7, 3.4 (printed p. 120)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* the vertical localization sequence above; §3.6, positive DVR valuation.

### 3.8 Witt support and completion

Fix a prime p. Rings R are perfect `F_p`-algebras, with no regularity or Noetherian hypothesis unless explicitly added. `W(R)` is p-torsion-free. For global X, `W(X)` is the p-adic formal Witt thickening, glued through its affine enhanced perfect categories.

For perfect `F_p`-algebra R, define `Perf(W(R) on R)` by perfect `W(R)`-complexes killed after p-inversion. Glue these affine categories for perfect qcqs X to the p-adic formal Witt space `W(X)`. Distinguish the formal space from an ordinary scheme and supported perfect objects from all perfect Witt complexes. ([BS17, §4 opening paragraph; §5 after Remark5.4, printed19](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* §3.1, supported perfect K; SchemeAndStackFoundations §§0.24–0.26, Witt geometry.

Expose the following interface:

- Full enhanced support category.
- K of this category.
- Base change along a perfect `F_p`-algebra map.
- Its nonconnective spectrum is the fibre of `𝕂(W(R))→𝕂(W(R)[1/p])`; this fibre statement is not imposed on connective K without the K₀ surjectivity condition.
- Matches Layer 3 on `Spec W(R)` with closed subset `V(p)`.

**Checks.**

- For a perfect field, `W(k)`/pᵐ is represented by `Cone(pᵐ)`, `m≥1`, and is supported at p.
- `Cone(1)` and zero are zero supported objects.
- `W(k)[0]` is perfect but has nonzero generic fibre.
- Over a singular perfect base, finite modules are not admitted without a separate perfectness argument.

Because `R=W(R)`/p has the perfect resolution `[W(R)→ᵖW(R)]`, restriction of scalars defines `α_R`:`K(R)→K(W(R) on R)`, natural in perfect R and compatible with gluing. The map exists before asserting it is an equivalence. ([BS17, §5 after Remark5.4, printed19](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the supported Witt category above; §2.3, perfect transfer.

Expose the following interface:

- `Map K(R)→K(W(R) on R)`.
- Naturality under maps of perfect `F_p`-algebras.
- The class of R maps to `Cone(p)`.
- Agrees with Layer 3’s supported restriction-of-scalars functor.

**Checks.**

- Over a perfect field, `[k]` maps to `[W(k)/p]` and the map is a dévissage equivalence.
- It preserves zero, including on the empty scheme.
- There is no unital map `𝔽_p→ℤ_p`, so the construction cannot be extension of scalars along a section.
- Perfect field extension carries the p-cone to the p-cone over the new Witt ring.

For a qcqs map of qcqs algebraic spaces and a finitely presented closed Z, equivalence of the derived closed fibre `Z×ᴸ_XY→Z` implies equivalence of the supported derived and perfect categories, hence supported K. Apply this to p-adic completion of p-torsion-free rings, checking the derived fibre condition. Import EnhancedDerivedSheaves E4.2 and E4.5’s regular-ideal completion comparison; in the affine principal case identify its derived completed coefficient ring with the ordinary completion Â and deduce that Â is p-torsion-free and `A/pⁿ≅Â/pⁿ` for `n≥1`. Multiplication-by-p resolutions then give `A/p⊗ᴸ_AÂ≃A/p`. The new theorem is supported closed-fibre excision and this realization compatibility, not a second completion reflector or coefficient reconstruction theorem. ([Bhatt.2014, Lemma5.12 and Remark5.13, PDF23](https://arxiv.org/pdf/1404.7483v1); [BS17, §5, proof of Corollary5.6, printed19–20](https://arxiv.org/pdf/1507.06490v3); [Scholze, §8, Proposition8.8, PDF47](https://people.mpim-bonn.mpg.de/scholze/BerkovichMotives.pdf)).

*Needs:* §3.4, supported excision; EnhancedDerivedSheaves E1.9 and E4.2, support and completion.

**Smooth Frobenius lift.** For a prime p and a smooth finitely presented `𝔽_p`-algebra R₀, construct the smooth Frobenius lift: a p-complete flat `ℤ_p`-algebra A₀, formally smooth and topologically finitely presented over `ℤ_p`, with `A₀/p≅R₀` and a `ℤ_p`-endomorphism φ reducing to Frobenius. In particular A₀ is regular Noetherian. Lift the smooth affine algebra and its Frobenius successively modulo powers of p. ([BS17, proof of Corollary 5.6, pp.19–20](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* SchemeAndStackFoundations §§0.24–0.26, smooth and Witt geometry; EnhancedDerivedSheaves E4.2, completion.

**Checks.**

- For `R₀=𝔽_p`, take `A₀=ℤ_p` and `φ=id`.
- For `R₀=𝔽_p[t]`, take the p-adic completion of `ℤ_p[t]` and `φ(t)=tᵖ`; this is the p-adic completion, not the `(p,t)`-adic power-series ring.
- The algebra `𝔽_p[t]/(t²)` is not smooth and does not satisfy this target's input hypothesis; arbitrary singular coefficients cannot enter the regular dévissage step through it.

**Frobenius colimit completion.** For a p-complete flat `ℤ_p`-algebra A₀ with a Frobenius lift φ, put `R=colim_F A₀/p` and `A∞=colim_φA₀`. Construct the Frobenius-colimit Witt-completion comparison: the p-adic completion of A∞ is canonically `W(R)`, compatibly with reduction to R. Prove p-torsion-freeness and the quotients modulo `pⁿ`, then use uniqueness of the p-complete flat lift of the perfect ring R. Supported completion invariance and continuity give `K(W(R) on R)≃colim_φK(A₀ on V(p))`. ([BS17, proof of Corollary 5.6, pp.19–20](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the Frobenius lift above; EnhancedDerivedSheaves E4.2 and E4.5, completed coefficient rings.

**Checks.**

- For `A₀=ℤ_p` and `φ=id`, both the colimit and its completion are `W(𝔽_p)=ℤ_p`.
- For the polynomial lift above, reduction of the colimit is `𝔽_p[t^{1/p^∞}]`; the completed ring is its Witt ring, with that same reduction modulo p.
- For every `n≥1`, `A∞/pⁿ≅W(R)/pⁿ`; the completion comparison sends `Cone(pⁿ)` to the corresponding supported cone and retains its class n over `R=𝔽_p`.

If R is the perfection of a regular Noetherian `F_p`-algebra R₀, `α_R` is an equivalence. No finite-dimensional hypothesis is imposed on R₀, and neither R nor `W(R)` is assumed Noetherian. Use the supplied Popescu approximation to express R₀ as a filtered colimit of smooth finitely presented `𝔽_p`-algebras. Apply the smooth Frobenius lift, finite-stage regular dévissage and the Frobenius-colimit Witt-completion comparison there, then pass through perfection and supported continuity. ([BS17, §5, Corollary5.6; regular-perfection proof using Popescu approximation](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the Frobenius-colimit comparison above; §§2.6–2.7, regular comparison and continuity; §3.4, completion with support.

### 3.9 Quasi-isogenies and ramified coefficients

Continue with perfect `F_p`-algebras. The quasi-isogeny construction below is a K₀ map. For ramified coefficients assume the finite-free Witt coefficient presentation, including its fixed coefficient field, before restricting scalars.

For perfect R define the exact category `C_R` of pairs of finite projective `W(R)`-modules and an isomorphism after p-inversion. Morphisms commute with that isomorphism rationally. Conflations are exact in both module coordinates; their two module splittings need not commute with the rational isomorphisms. ([Zhu.2017, RemarkB.3, printed483](https://annals.math.princeton.edu/wp-content/uploads/annals-v185-n2-p02-p.pdf)).

*Needs:* §3.8, Witt supported category; GeneralAlgebraicKTheory §5.10, exact additivity.

Expose the following interface:

- Triple of finite projectives and a localized isomorphism.
- Pairs commuting with β after inversion.
- Componentwise short exact conflations.
- Exact functor to finite projective `W(R)`-modules.
- Base change along perfect-ring maps.

**Checks.**

- The fraction p⁻¹ on `W(k)` defines a quasi-isogeny despite not being integral.
- The triple with both modules zero is zero.
- The triple `(W(k),W(k),id)` has nonzero exact-category class detected by either module rank, though its supported virtual class vanishes.
- An integral map defines a quasi-isogeny precisely when its cone is p-supported.

For β:`E₁[1/p]≃E₂[1/p]`, clear denominators by `p^m` and set `c(β)=[Cone(p^mβ)]−[Cone(p^m:E₁→E₁)]`. Prove denominator independence, base-change naturality, conflation additivity and `c(γβ)=c(γ)+c(β)`. This defines `K₀(C_R)→K₀(W(R) on R)`; it does not assert a functor of spectra. ([Zhu.2017, RemarkB.3, printed483](https://annals.math.princeton.edu/wp-content/uploads/annals-v185-n2-p02-p.pdf); [BS17, §5 and §10, torsion quotients](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the exact quasi-isogeny category above; §3.3, cone boundaries.

Expose the following interface:

- Normalized virtual cone class.
- Any integralizing exponent gives the same class.
- `c(γβ)=c(γ)+c(β)`.
- Homomorphism defined by TauCeti.ExactK0.lift.
- Compatible with base change.

**Checks.**

- Multiplication by pʳ has virtual supported class `r[k]` for every integer r, in particular `−[k]` when `r=−1`.
- Identity has zero supported class even on a nonzero module.
- With `m=1`, the two identity-normalizing cones both have class `[k]` and cancel.
- When the map is integral, `m=0` recovers its usual cone class.

Let k be perfect and identify the residue field of the complete mixed-characteristic DVR `O_K` with k; fix its coefficient inclusion `W(k)→O_K` and assume it is finite free. For a perfect k-algebra R, define `W_{O_K}(R)=W(R)⊗_{W(k)}O_K`. Restriction of scalars carries π-supported perfect objects to p-supported `W(R)`-perfect objects, since the extension is finite free and p- and π-inversion have the same vanishing locus. Construct its K-map and base-change compatibility. ([BS17, §10, proof of Proposition10.1](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* §3.8, Witt support; EnhancedDerivedSheaves E4.2 and E4.5, completion; §2.3, finite transfer.

Expose the following interface:

- Exact restriction of supported perfect complexes.
- Induced map of supported K-spectra.
- Restriction commutes with perfect k-algebra base change.
- For `e=1` this is the ordinary supported identity comparison.

**Checks.**

- Restriction sends `O_K/π` to a class of Witt degree one and `O_K/p` to degree e, the ramification index.
- Zero stays zero; `e=1` and `O_K=W(k)` recovers identity restriction.
- The free `O_K`-module is perfect after restriction but has nonzero p-inverted fibre, so it does not belong to the supported category.

### Examples

On A² with its origin removed, O extends, and the affine extension construction also extends `O⊕O[1]` as `Cone(0)`. For the rational map x⁻¹ on `D(x)⊂A¹`, use the roof O←xO→O, with inclusion on the left and division by x on the right. A map `O→ℤ`/p² is killed by p². To kill `O→k(0)`, use xO→O; its cone is supported at the origin. These calculations fix both the roof direction and the support of its cone.

For a DVR O, the quotient `Perf(O)`/`Perf_m(O)` has `End(O)=Frac O`. The object `O_F` extends and its K₀ obstruction is zero. More generally regular Noetherian X has surjective `K₀(X)→K₀(U)`, by coherent localization and Cartan, so perfect objects on U extend. The quotient for `ℤ→ℤ[1/p]` is an equivalence; the general theorem only requires equivalence after retract completion. The supported generator `Cone(p)` detects `ℤ[1/p]`/ℤ since `Hom(𝔽_p,ℤ[1/p]/ℤ)=𝔽_p`.

The supports `(p)` in ℤ, `ℤ_(p)` and `ℤ_p` have the same K-theory, identified with `K(𝔽_p)`. A finite set of closed points on a regular curve gives the finite direct sum of their residue-field K-groups. On A¹, the supports `V(x)` and `V(x²)` agree, while `K₁(k[x]/x²)=k××`(1+xk) differs from the supported group k×. For a singular divisor, supported perfect K on a regular ambient is G of the divisor; it need not be its perfect K.

For ℤ with support `{2,3}`, `Cone(12)` has coordinates `(2,1)`. For `k[x,y]`/(xy), the cone of multiplication by x instead has Euler class `[R/xR]−[ann(x)]=[R/xR]−[yR]`. This second example is a coherent-support computation and does not assert that either summand is perfect. The two-term cone itself is perfect. The quotient `Coh(ℤ)`/(finite p-groups) is `Coh(ℤ[1/p])`, and dévissage sends a finite p-group to its length.

With `O=ℤ_(5)`, `∂([5]·[2])=[2]` in `K₁(𝔽₅)`, while `∂([2]·[5])=−[2]=[3]` and `∂([2]·[3])=0`. Degree one gives `∂[−p]=1`, `∂[1/p]=−1`, and `∂[p²/3]=2` for `p≠3`. On `ℤ[i]_(1+i)`, `∂[2]=2` because `2=−i(1+i)²`. These checks use the canonical unit loop rather than an unnamed identification of K₁ with units. Specialization sends a lifted unit to its reduction and sends `1∈K₀(O)` to 1; changing s to us subtracts `[ū]` on the class `[s]`.

The Dedekind sequence sends the prime p to `[R/p]=[R]−[p]`; in rank/Picard coordinates this is `(0,[p]⁻¹)`. For ℤ the class is zero and `div(12)=2[2]+[3]`. For `ℤ[√−5]`, the prime `(2,1+√−5)` gives its nontrivial order-two ideal class. For the nodal curve, in characteristic different from two, coherent localization still gives generic rank and point classes, but does not calculate its different perfect K₀. Limits of opens recover Kₙ of a function field, and `colim_NG₁(ℤ[1/N])=ℚ×`.

Proper pushforward of the curve localization boundary is zero. In degree one on P¹ this says `Σ_x[k(x):k]ord_x(f)=0`. In degree two, after the separately supplied symbol comparison, it becomes the product of residue norms in Weil reciprocity. For finite maps, residue-field maps are transfers: inert primes in `ℤ[i]`/ℤ use finite-field norms, and ramification changes valuation multiplicities. Specialization also gives split injectivity `Kₙ(ℂ)→Kₙ(ℂ(t))`; the augmentation of `ℂ[ε]`/ε² gives another split injection from `Kₙ(ℂ)`.

On a regular arithmetic surface, the vertical boundary lands first in G₁ of the full fibre. Its map to the units of component function fields has kernel a quotient of the direct sum of closed-point units. Finite residue fields make that kernel torsion, without making the direct sum finite. Thus component residues detect rational extension from the generic fibre; they include the multiplicity `v_C(π_v)`. Proper smooth fibres over finite fields have torsion K₁ by the finite-field curve theorem, whereas `G_m` has a rational degree summand. The further point-order residue of a boundary vanishes by `d₁²=0`.

For a perfect field k, `W(k)`/`p^m` has support degree m; `Cone(1)` is zero and `W(k)[0]` is not supported. The special-fibre map uses `W(k)→k`: there is no unital map `𝔽_p→ℤ_p` in the other direction. A fractional quasi-isogeny `p^r` gives `r[k]`, including `r=−1`. For `β=1` and denominator exponent `m=1`, the two length-one cone classes cancel. The identity triple still has rank one in the quasi-isogeny exact category. For ramified coefficients `p=uπ^e`, restriction sends `O_K/π` to degree one and `O_K/p` to degree e.

### Dependencies

Layers 1–2; AlgebraicKTheory A2 and A4 for the determinant package and semilocal shortening; GeneralAlgebraicKTheory Layers 4–8 and 11, with §§3.3–3.4 and 3.14 for their classical K₁ transport; StableHomotopyKTheory Layer 5; EnhancedDerivedSheaves E1.9, E4.2, E4.5 and E5:presentability; SchemeAndStackFoundations §§0.24–0.26, 1.1, 2.18 and 5.4; JacobianChallenge A for divisor dictionaries. The canonical unit loop and transfer come from low-degree K-theory. Neither the scheme Bass theorem of Layer 5 nor the full tame-symbol presentation is an input.

## Layer 4: Descent and coniveau

### 4.1 Mayer–Vietoris and Brown–Gersten vanishing

For quasi-compact opens U,V of a quasi-separated scheme, supported 𝕂 takes their union/intersection square to a homotopy pullback. The support has quasi-compact complement in `U∪V`. Specify the difference of restrictions in the associated Mayer–Vietoris sequence and its suspension sign. ([TT90, Theorem 8.1 (p. 367)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proof of 8.1 (p. 367)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Corollary V.7.10 (PDF pp. 435-436)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example V.10.3 (PDF p.451, draft p.443)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§3.3–3.4, localization and excision.

For Noetherian `X=U∪V` the same Mayer–Vietoris fibre sequence holds for G. Its maps are coherent restriction, their difference, and the connecting map; the negative terms vanish. ([Weibel, Mayer-Vietoris Sequences 6.11.2 (PDF p. 424)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, §7, 3.5 (printed p. 120)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* §3.5, coherent localization.

A presheaf of spectra has the Zariski Mayer–Vietoris property when its value on the empty set is zero and every union/intersection square is cartesian. On qcqs schemes use the basis of quasi-compact opens. Define the Nisnevich version using elementary distinguished squares, rather than merely open covers. ([Weibel, Definition V.10.1 (PDF p. 451)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Definition V.10.9 (PDF p. 456)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* StableHomotopyKTheory §§5.7–5.9, fibres and homotopy pullbacks.

Expose the following interface:

- The Mayer–Vietoris property is a condition on a spectrum presheaf on the opens of X.
- For U, V: the long exact sequence ⋯ → `π_nF(U ∪ V) → π_nF(U) ⊕ π_nF(V) → π_nF(U ∩ V) → π_{n−1}F(U ∪ V)` → ⋯.
- Invariance under objectwise equivalences `F ≃ F'`.
- If `F → E → B` is objectwise a fibre sequence and E, B have the property, so does F (K-book Ex. V.10.1).
- The property restricts to any open `W ⊆ X`.
- The Nisnevich Mayer–Vietoris property requires `F(∅) ≃ 0` and elementary distinguished squares go to homotopy cartesian squares; implies the Mayer–Vietoris property on Zariski opens.

**Checks.**

- Nonconnective K on quasi-compact opens satisfies the condition, as does the zero presheaf.
- The constant presheaf Hℤ satisfies every square condition but fails the required `F(∅)=0`.
- Derived sections of an injective resolution give an example whose negative homotopy groups are sheaf cohomology.
- Glue two copies of P¹ along two rational nodes a,b, and remove each node in turn. The two resulting affine opens have `K₀=ℤ`, while their intersection is two copies of `G_m` with `K₀=ℤ²`. The difference map has diagonal image and cokernel ℤ. Thus the homotopy pullback of their connective spectra has `π₋₁=ℤ` and cannot be connective `K(X)`.

On a finite-dimensional Noetherian space, prove spectral Brown–Gersten vanishing: a spectrum presheaf with zero empty value, Zariski Mayer–Vietoris and zero associated homotopy sheaves has zero global homotopy groups. This is the spectrum-valued Zariski-space version; SchemeAndStackFoundations §2.14 already supplies the complex-valued Nisnevich theorem on Sm/S. Use dimension induction on the spectral homotopy presheaves with their exact connecting maps. Both the empty-value condition `F(∅)=0` and the dimension hypothesis are retained. ([Weibel, Proposition V.10.8 (PDF p. 455)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the Mayer–Vietoris condition above; StableHomotopyKTheory §§7.9–7.10 and 7.24–7.27, towers and convergence.

### 4.2 The Nisnevich site and excision

Use the finitely presented étale basis of a qcqs scheme and quasi-compact opens in its distinguished squares. The cohomological-dimension bound is stated only for finite-dimensional Noetherian schemes.

Import the Nisnevich topology, elementary distinguished squares and henselian points from SchemeAndStackFoundations §§2.12–2.14. The new site comparison concerns the finitely presented étale basis over qcqs schemes without a Noetherian dimension bound. Prove finite refinements by elementary distinguished squares using Hoyois’s generation theorem and identify the resulting Čech topology with the supplied topology. Compare the squares with Mathlib’s `CategoryTheory.GrothendieckTopology.MayerVietorisSquare`; the spectrum-valued sheaf criterion is proved in §4.12. No new topology or henselization-point carrier is introduced. ([TT90, Appendix E, E.1 (p. 427)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, V.10, Nisnevich descent (PDF p. 456)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Hoyois.2016, Complete note, one page](https://hoyois.app.uni-regensburg.de/papers/allagree.pdf)).

*Needs:* SchemeAndStackFoundations §§2.12–2.14, Nisnevich site and points.

Expose the following interface:

- The finitely presented étale basis over qcqs schemes induces the supplied small Nisnevich topology.
- A Nisnevich cover of a qcqs basis object admits the finite distinguished-square refinement used in the generation theorem.
- The supplied elementary squares are Mayer–Vietoris squares in the sense of Mathlib’s `CategoryTheory.GrothendieckTopology.MayerVietorisSquare`.

**Checks.**

- The map `Spec(k×k)→Spec` k is a cover because a component is a residue-isomorphic lift; the whole source need not be isomorphic to the target.
- A nontrivial finite separable field extension is étale but fails the Nisnevich lifting condition.
- For a henselian local target, first shrink a pointed étale neighborhood around its residue-isomorphic point; unwanted closed-fibre components do not belong to the local section.
- The empty covering family covers exactly the empty scheme.

For Noetherian X of finite dimension N, prove that spectral Nisnevich hypercohomology commutes with filtered homotopy colimits in the indicated finite-dimensional basis scope. Import the conservative family of all henselian points of étale objects, finite subcovers and the abelian cohomological-dimension bound from SchemeAndStackFoundations §§2.12–2.14. Use the finite cohomological bound to justify the spectral filtered-colimit comparison; this is additional to the supplied abelian theorem and requires finite dimension. ([TT90, Lemma E.6 (p. 428)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Lemma E.5(c) (p. 428)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the site and point comparison above; SchemeAndStackFoundations §2.14, cohomological dimension; StableHomotopyKTheory §§7.24–7.27, convergence.

Supported 𝕂 sends every qcqs elementary Nisnevich square to a homotopy pullback. Identify the fibre terms by infinitely-near excision and use the localization comparison; no regularity is needed. ([Weibel, Example V.10.10.1 (PDF p. 456)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, Proof of 10.8 (p. 389)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §§3.3–3.4, supported localization and excision; the elementary-square geometry above.

### 4.3 Hypercohomology and K-sheaves

On a site with enough points define spectral hypercohomology as the totalization of the Godement cosimplicial fibrant replacement. Construct its augmentation, restriction and supported fibre `H_Y(X,F)=fib(H(X,F)→H(X∖Y,F))`. Specify homotopy limits rather than ordinary limits of spectra. ([Thomason.1985, Definition 1.33 (printed p. 452)](http://www.numdam.org/item/10.24033/asens.1495.pdf); [Thomason.1985, Lemma 1.35 (printed p. 452)](http://www.numdam.org/item/10.24033/asens.1495.pdf)).

*Needs:* StableHomotopyKTheory §§5.5, 5.7, 5.9, 5.15–5.16 and 7.9–7.10, spectra, Eilenberg–Mac Lane spectra and totalization; §4.2, points.

Expose the following interface:

- `H(C; F)` with the augmentation η: `F(X) → H(C; F)`.
- Functorial in F; contravariant in the site (morphisms of sites with enough points).
- `H(C; −)` preserves homotopy fibre sequences, products and weak equivalences (Thomason 1985 1.35).
- U ↦ `H(C/U; F)` is a presheaf of fibrant spectra and has the Mayer–Vietoris property for the topology of C.
- For a skyscraper `i_{x*}E` on the Zariski site, η: `E → H(X; i_{x*}E)` is an equivalence.
- `H_Y(X; F) := fibre(H(X; F) → H(X ∖ Y; F))`, functorial for maps of pairs.
- `π_{−n}H(X; K(A, 0)) ≅ Sheaf.H A n` for an abelian sheaf A (Mathlib's sheaf cohomology).

**Checks.**

- The Zariski site of a point gives `H(X;F)≃F(X)`.
- For the units sheaf placed in spectral degree zero on P¹, π₋₁ of hypercohomology is `Pic(P¹)=ℤ`.
- On a discrete two-point space, sheafification changes the constant presheaf ℤ into global sections ℤ². Hypercohomology must see ℤ².
- For an abelian sheaf, π₋ₙ recovers Mathlib's degree-n sheaf cohomology.

The Godement tower yields `E₂^{p,q}=Hᵖ(C,π̃_qF)⇒π_{q−p}H(C,F)`, with differential `(r,r−1)`. Prove strong convergence under bounded-above homotopy or bounded cohomological dimension; give the equivalent indexing with `π̃_−q` and total degree `−p−q`. ([Thomason.1985, Proposition 1.36 (printed p. 452)](http://www.numdam.org/item/10.24033/asens.1495.pdf)).

*Needs:* the Godement tower above; StableHomotopyKTheory §§7.21–7.27, spectral sequences and convergence.

Define Zariski K-sheaves by sheafifying supported Kₙ on quasi-compact opens; their stalks are Kₙ(`O_{X,x}` on the inverse-image support). Define Nisnevich K-sheaves on Noetherian X with the corresponding henselian stalks. The unspecialized local support term cannot be replaced by its residue field on a singular scheme. ([TT90, Remark 10.4 (p. 386)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Remark 10.9 (p. 390)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, V.9.8 (PDF p. 449)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §2.7, continuity; §3.1, supported groups; the Godement sheaf comparison above.

Expose the following interface:

- `𝒦_n` (and `𝒦_n(− on Y)`) as a sheaf of abelian groups on `X_Zar`; `𝒦_n^{Nis}` on `X_Nis`.
- `(𝒦_n)_x ≅ K_n(O_{X,x})`, naturally in x.
- (`𝒦_n^{Nis}`) at the point over `(x, k')` is `K_n(O^h_{X,x,k'})`.
- For f: `X' → X`, `f^{-1}𝒦_n(X) → 𝒦_n(X')` compatible with stalks.
- `𝒦_n = 0` for `n < 0` when X is regular noetherian.
- `O_X^×`→`𝒦_1` (through λ of Layer 3 on local rings), split by the determinant when the stalks are local rings (§3.6’s determinant splitting and GeneralAlgebraicKTheory §3.14’s `π_1` comparison).

**Checks.**

- On A¹, the K₀ stalks are ℤ; the generic K₁ stalk contains the class of t, detected by its boundary 1 at the origin.
- Over a field point the K-sheaf is the constant value `Kₙ(k)`.
- On P¹, `K₀(P¹)=ℤ²` while sections of the sheaf 𝒦₀ are only ℤ.
- On connected Noetherian X, 𝒦₀ is the constant sheaf ℤ through the local-ring rank comparison.

### 4.4 Support towers and descent

Let X be Noetherian of finite Krull dimension d, and Y closed. Use nonconnective perfect K-theory and its supported presheaves. All towers are bounded in codimension, so the spectral sequences have strong convergence.

On finite-dimensional Noetherian X, define `SᵖK(X on Y)` as the filtered colimit over closed Z of codimension at least p of `𝕂(X on Y∩Z)`. It is zero for `p>dim` X, and S⁰ is the full supported theory. Its image on homotopy defines Fᵖ, a decreasing coniveau filtration natural for flat maps. ([TT90, (10.3.5) (p. 384)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §3.1, supported spectra; StableHomotopyKTheory §§7.21–7.23, filtered spectra.

Expose the following interface:

- `S^pK(X on Y)`, with maps `S^{p+1}K → S^pK`.
- `S^0K(X on Y) ≃ 𝕂(X on Y)`.
- `S^pK = 0` for `p > dim` X.
- Natural for flat maps and restriction to opens.
- `F^pK_n(X on Y) = im`(`π_nS^pK → K_n(X on Y)`), a decreasing filtration with `F^{d+1} = 0`.

**Checks.**

- For a DVR, the first support stage is `K(k)`, though its image in `K₀(O)` is zero.
- At a field point only stage zero survives.
- On A¹⊔A², closed points have equal support dimension but different ambient codimensions, one and two.
- For a Dedekind domain, F¹K₀ is the rank kernel and identifies with its ideal class group.

The coniveau tower has fibre layers given by the wedge over codimension-p points of the local supported spectra, with zero term outside Y. Construct the Zariski skyscraper presheaves and their Nisnevich henselian analogues before evaluating the fibre sequence. ([TT90, (10.3.6)-(10.3.7) (p. 384)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proof of 10.3, (10.3.11) (p. 385)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the support tower above; §§3.3–3.4, localization and excision; §2.7, continuity.

For a scheme with finite-dimensional Noetherian underlying space, supported and unrestricted 𝕂 equal their Zariski hypercohomology. In the supported case also identify them with hypercohomology supported in Y. Use Mayer–Vietoris, Brown–Gersten vanishing and the bounded coniveau tower. ([TT90, Theorem 10.3 (p. 383)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 10.1 (p. 382)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Theorem V.10.2 (PDF p. 451)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §4.1, Brown–Gersten vanishing; §4.3, hypercohomology.

For finite-dimensional Noetherian X derive the strongly convergent spectral sequence `Hᵖ_Zar(X,𝒦_−q)⇒K_−p−q(X)`, with supported-presheaf and supported-cohomology variants. Columns above `dim X` vanish. The local K₀ and K₁ identifications give the constant-integer and unit sheaves in their respective rows. ([TT90, Theorem 10.3, (10.3.2) (p. 383)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 10.2 (p. 382)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Example V.10.12 (PDF p. 457)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the descent equivalence above; §4.3, Godement spectral sequence.

For finite-dimensional Noetherian X, Nisnevich excision gives the analogous descent equivalence, supported equivalence and strongly convergent `Hᵖ_Nis(X,𝒦_−q)` spectral sequence. Include the henselian stalk description and the same dimension bound. ([TT90, Theorem 10.8 (p. 388)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proof of 10.8 (p. 388)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §4.2, Nisnevich excision and dimension; §4.3, hypercohomology.

The bounded coniveau tower yields `E₁^{p,q}=⊕_{x∈Y, codim x=p}K_−p−q(O_{X,x} on x)`⇒`K_−p−q(X on Y)`, with filtration Fᵖ and flat naturality. Residue-field terms are justified only by regular dévissage. ([TT90, (10.3.6)-(10.3.7) (p. 384)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Proof of Proposition V.9.2 (PDF p. 444)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the support tower and its layers above; StableHomotopyKTheory §§7.21–7.27, exact couples and bounded convergence.

Expose the following interface:

- The spectral sequence `E_1^{p,q} = ⊕_{codim x = p} K_{−p−q}(O_{X,x} on x ∩ Y) ⇒ K_{−p−q}(X on Y)`.
- Strong convergence to `K_*(X on Y)` with the coniveau filtration `F^p`; `E_1^{p,q} = 0` unless `0 ≤ p ≤ dim` X.
- Natural for flat morphisms.
- The edge map `K_n(X) → E_1^{0,−n} = ⊕_{generic η} K_n(O_{X,η})` is restriction to the generic points.
- For X regular, `E_1^{p,q} ≅ ⊕ K_{−p−q}(k(x))` and the spectral sequence is Quillen's (Layer 4).

**Checks.**

- At `ℤ_(p)`, the first-page map `K₁(ℚ)→K₀(𝔽_p)` sends `[p]` to 1.
- At a field only column zero remains.
- On dual numbers the perfect-support first page contains `Kₙ(k[ε]/ε²)`, not the residue-field `Kₙ(k)`; K₁ detects the distinction.
- For A², regularity identifies the codimension-two term with a direct sum of ℤ over closed points.

### 4.5 Coherent coniveau and residues

Continue with finite-dimensional Noetherian X. Coherent coniveau needs no regularity. The residue-field description of perfect coniveau requires regularity; the coherent residue calculation does not turn singular one-dimensional local domains into DVRs.

For Noetherian X let `Mᵖ(X)` be the Serre category of coherent sheaves supported in codimension at least p. Prove its decrease, full/zero endpoints, compatibility with flat pullback and `K(Mᵖ)=colim_ZG(Z)`. The ring version uses finite modules with support, equivalently associated primes, of height at least p. ([Quillen, §7.5 (printed pp. 122-123)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf); [Weibel, V.9 (PDF p. 445)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §3.5, coherent support categories.

Expose the following interface:

- `M^p(X) ⊆ Coh(X)`, `p ∈ ℕ`.
- Each `M^p(X)` is a Serre subcategory.
- `M^{p+1}(X) ⊆ M^p(X)`; `M^0(X) = Coh(X)`; `M^p(X) = 0` for `p > dim` X.
- `K(M^p(X)) ≃ colim_{codim Z ≥ p}` `G(Z)`.
- Flat f: `X' → X` maps `M^p(X)` into `M^p(X')`.
- On `Spec R`: `M^p(R)` = finitely generated modules all of whose associated primes have `Ideal.height ≥ p`.

**Checks.**

- For `Spec ℤ`, the first category is finite abelian groups and contains ℤ/6, whereas the second is zero.
- Over a field, `M⁰=Coh` and `M¹=0`.
- On the union of a plane and line given by `k[x,y,z]`/(xz,yz), a closed point on the line away from the intersection has ambient codimension one, rather than two.
- For `k[x,y]`, the module A/`(x)` is in M¹ and outside M².

Stalks at codimension-p points identify Mᵖ/Mᵖ⁺¹ with the finite-support sum of finite-length local module categories. Coherent dévissage then identifies its K-spectrum with ⊕`_{codim x=p}K(k(x))`; the finite-length categories are not themselves vector spaces. ([Weibel, V.9 (PDF p. 445)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, V.9.1 (PDF p. 443)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the codimension Serre categories above; §3.5, dévissage and continuity.

For finite-dimensional Noetherian X the coherent filtration gives Quillen's bounded coniveau spectral sequence `E₁^{p,q}=⊕_{codim x=p}K_−p−q(k(x))`⇒`G_−p−q(X)`. Record the image filtration, generic edge maps via Artinian dévissage and residue d₁. Identify the diagonal with the adjacent length-divisor quotient; its ordinary codimension-Chow interpretation uses the dimension-function hypothesis below. ([Weibel, Proposition V.9.5 (PDF p. 446)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, §7, Theorem 5.4 (printed p. 123)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* the filtration quotients above; StableHomotopyKTheory §§7.21–7.27, exact couples and convergence.

Expose the following interface:

- The spectral sequence `E_1^{p,q} = ⊕_{codim x = p} K_{−p−q}(k(x)) ⇒ G_{−p−q}(X)`.
- The exact couple `(D_1, E_1)` from the localisation sequences of `M^{p+1} ⊆ M^p`.
- Convergence to `G_*(X)` with filtration `F^pG_n(X) = im`(`K_nM^p(X) → G_n(X)`); `E_1^{p,q} = 0` unless `0 ≤ p ≤ dim` X and `p + q ≤ 0`.
- The edge map `G_n(X) → ⊕_η K_n(k(η))` is restriction to the generic points. For nonreduced X, use Artinian dévissage at generic local rings rather than identifying the local ring with `k(η)`; this is the dévissage already supplied by Layer 4.
- The components of `d_1` are residues (Layer 4); on `K_1` they are length orders (Layer 4).
- `d_1 ∘ d_1 = 0` (Layer 4).
- With codimension a dimension function, `E₂^{p,−p} ≅ CHᵖ(X)`; generally E₂ is the adjacent length-divisor quotient specified below.
- Contravariant for flat maps (Layer 4).
- For f:`X→Y` proper between pure-dimensional finite-type schemes over one field, set `δ=dim` `X−dim` Y and `M^j=Coh` for `j≤0`. Since `dim f(Supp F)≤dim Supp F`, `Rf_*` sends bounded complexes with coherent cohomology in `M^i(X)` to those in `M^{i−δ}(Y)`. After GeneralAlgebraicKTheory §6.19’s bounded-derived comparison, this filtered exact functor induces the δ-shifted spectral-sequence map. Import proper coherence and StableHomotopyKTheory §7.23, the map of spectral sequences induced by a map of filtered spectra, for filtered functoriality; no arbitrary nonequidimensional or fibre-dimension-only assertion is made.
- For X regular it is the K-theoretic coniveau spectral sequence of Layer 4 (Layer 4).

**Checks.**

- For a DVR, d₁ is the valuation; its kernel is O× and its cokernel is zero.
- A field has only the zeroth column and no nonzero differentials.
- On P¹ the diagonal E₂ terms are ℤ in codimensions zero and one; the degree map kills principal divisors and shows the residue map is not surjective.
- On dual numbers, the coherent first page is `Kₙ(k)`, in contrast to perfect K-theory, and recovers `G≃K(k)`.

Flat maps induce maps of coherent coniveau exact couples and spectral sequences. For Noetherian limits along affine flat transitions, prove continuity of every Mᵖ K-group and hence of the spectral sequence. Localization at a point is the colimit over its neighborhoods. ([Quillen, §7, 5.2-5.3 (printed p. 123)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf); [Weibel, Remark V.9.2.2 (PDF p. 444)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§2.2 and 3.5, coherent flat pullback and continuity; the exact couple above.

The d₁ component from y of codimension p to x of codimension `p+1` is zero unless x lies in the reduced closure Y of y; otherwise it is the boundary of the one-dimensional local domain `O_{Y,x}`. It is a DVR boundary only when that local ring is regular. ([Quillen, Proof of Proposition 5.14 (printed p. 128)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* §3.5, coherent boundary; §3.7, finite transfer.

In degree one that component is the length order `ord_x^Y`(f). Thus the map from codimension-`(p−1)` function-field units to codimension-p cycles sends f to `div_Y`(f). Compare with Scheme.ord and the additive interpretation of Ring.ordFrac, keeping singular branch lengths. ([Weibel, V.9.1 (PDF p. 443)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, Proof of Proposition 5.14, (5.15) (printed p. 127)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* the differential comparison above; SchemeAndStackFoundations §5.4, length divisors.

Exact-couple identities give `d₁²=0`. On a regular integral surface this says `Σ_{D∋x}ord_x^D(∂_Dα)=0` for `α∈K₂(k(X))`, for every closed x. Finiteness comes from the direct-sum residue maps, not from a claim that only finitely many divisors pass through x. ([Weibel, Proof of Proposition V.9.2 (PDF p. 444)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proposition V.9.2, the E1 page (PDF p. 444)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the exact couple above; §3.7, normalized divisor residues.

Define the diagonal quotient by the codimension-p components of the length-divisor maps from codimension-`(p−1)` points. When codimension is a dimension function, identify it with `CHᵖ(X)`; explicitly require `codim_X(x)=codim_X(y)+1` for codimension-one specializations x of y. This holds for pure-dimensional catenary schemes with dim closure{x}+`codim_X(x)=dim` X, including pure-dimensional finite-type schemes over a field. Compare this quotient with the P¹-family definition of Chow groups in the pure-dimensional finite-type-over-a-field scope. For normal X and `p=1` recover the divisor class group. ([Weibel, Lemma V.9.1.1 (PDF p. 443)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proposition V.9.5 (PDF p. 446)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Lemma V.9.4.1 (PDF pp. 445-446)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the length-divisor differential above; SchemeAndStackFoundations §5.4, cycles and rational equivalence.

For `dim X=1` there are two coniveau columns, so `E₂=E∞`. State the short exact sequence with cokernel of the next residue on the left and kernel of the degree-n residue on the right, and identify its maps with curve localization. This consequence does not assume the Gersten property. ([Weibel, V.9 introduction (PDF p. 443)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Smooth Curves 6.12 (PDF p. 424)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the bounded two-column spectral sequence above.

For regular finite-dimensional Noetherian X, supported Cartan identifies the perfect and coherent coniveau towers. Hence their spectral sequences agree from E₁ and have residue-field first page. The singular case retains local supported perfect K instead. ([Weibel, Example V.10.12 (PDF p. 457)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, Remark 10.6 (p. 386)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §3.5, supported regular Cartan; §4.4, perfect coniveau.

### 4.6 Gersten exactness and Bloch’s formula

Define the Gersten–Quillen property by vanishing of `Kₙ(Mᵖ⁺¹)→Kₙ(Mᵖ)` for all p,n. It is a property to prove in the specified cases, not an axiom for every regular local ring. Keep the unresolved general mixed-characteristic case out of all unconditional targets. ([Weibel, Gersten-Quillen Conjecture 9.3 (PDF p. 444)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §4.5, coherent codimension categories and exact couples.

Expose the following interface:

- The Gersten–Quillen property requires every inclusion map `K_n(M^{p+1}X) → K_n(M^pX)` to be zero.
- The Gersten–Quillen property for Spec R is equivalent to the assertion that the Gersten complex `0 → K_n(R) → K_n(F) → ⊕_{ht 1} K_{n−1}(k(p)) → ⋯` is exact for R a regular semilocal domain (Layer 4).
- Stable under filtered colimits of noetherian rings along flat maps with noetherian colimit (Layer 4).
- Spec k has the Gersten–Quillen property for every field k.
- The Gersten–Quillen property for Spec R implies `K_n(R) → K_n(F)` injective for a regular semilocal domain R (with `K = G`).

**Checks.**

- A field satisfies the condition since `M¹=0`.
- For `𝔽_p[t]_(t)`, it yields `0→K₂(R)→K₂(𝔽_p(t))→𝔽_p×→0`.
- The local ring of `ℝ+xℂ[x]` at (x,ix) is singular and has a nonzero map `K₀(M¹)→G₀(R)≅ℤ⊕ℤ`/2.
- In degree one for a regular local domain, the asserted injection reduces to R×↪Frac(R)×.

For finite-dimensional Noetherian X, augment the coherent Gersten complex by `Gₙ(X)`, identified with `Kₙ(X)` only when X is regular. The Gersten–Quillen property is equivalent to concentration of E₂ in column zero with the edge isomorphism, and to exactness of the augmented Gersten complexes. Derive the equivalent short exact sequences for the filtration K-groups, with indexing and augmentation fixed. ([Weibel, V.9.3 (PDF p. 445)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the Gersten vanishing property above; §4.5, exact couple.

On regular finite-dimensional Noetherian X whose local rings have the Gersten property, the sheafified Gersten complex is a flasque resolution of 𝒦ₙ. Consequently the coniveau E₂ page is `Hᵖ(X,𝒦_−q)`. Local Gersten exactness is an explicit hypothesis. ([Weibel, Proposition V.9.8.1 (PDF p. 449)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, V.9.8 (PDF p. 449)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the local exactness criterion above; §4.3, K-sheaves.

Under those same hypotheses derive Bloch's formula `Hᵖ(X,𝒦_p)≃CHᵖ(X)`. In particular `H⁰(X,ℤ)=CH⁰(X)`, and `H¹(X,O×)=Pic(X)=CH¹(X)`. Regular schemes of finite type over a field supply an unconditional application. ([Weibel, Proposition V.9.8.1 (PDF p. 449)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, V.9.8.1 (PDF p. 449)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, §7, Theorem 5.19 (printed p. 129)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* the flasque Gersten resolution above; §4.5, cycle quotient.

### 4.7 Geometric and equicharacteristic Gersten theorems

For the geometric case use a finite-type algebra over any field and its semilocalization at finitely many regular points. The formal/convergent and arbitrary equicharacteristic cases are separate assertions with separate approximation arguments.

For a smooth finite-type k-algebra of constant relative dimension `r≥1` over an **infinite** field k, a nonzero nonunit regular element t and finitely many specified closed points, construct a projection to `A^{r−1}` finite on `V(t)` and smooth at those points. The projection lemma is used only over infinite fields. For finite fields the Gersten argument instead passes to infinite primary algebraic extensions and descends vanishing by finite-extension transfers; it does not assert this projection over the original field. ([Quillen, §7, Lemma 5.12 (printed p. 125)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf); [Weibel, Lemma V.9.6.2 (PDF p. 447)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* SchemeAndStackFoundations §0.9, finite-type geometry; §4.5, support codimension.

Over an infinite field k, for a smooth finite-type domain R/k and a semilocal localization S⁻¹R, efface coherent K-classes supported on `V(t)`, `t≠0` and `t∉S`, after inverting one `s∈S`. The exact functor from `Mⁱ(R/t)` to `Mⁱ(R[1/s])` induces zero on K-groups; explain the codimension shift. ([Weibel, Proposition V.9.6.1 (PDF p. 446)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, Proof of Theorem 5.11 (printed p. 126)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* the geometric presentation above; §3.5, coherent localization; GeneralAlgebraicKTheory §5.10, additivity.

Use presentation and effacement to prove Gersten for regular semilocal localizations of finite-type algebras over a field. Spread the finite algebra and the chosen primes to finitely generated coefficient subfields, pass to their filtered union, and replace the ground field by its perfect prime field; then shrink to the smooth locus around the chosen regular points. This is Quillen’s reduction, and does not assume the original ground field perfect. For finite k, each class becomes zero over a finite subextension of an infinite p-primary extension; transfer kills its image by a power of p. Doing this for two distinct primes forces the image to vanish. Apply the same argument to coefficient K-groups to obtain pure exactness. This elementwise argument asserts zero maps on groups, not a compatible nullhomotopy of the whole spectrum map. The resulting Gersten complexes are pure exact. ([Weibel, Theorem V.9.6 (PDF p. 446)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, §7, Theorem 5.11 (printed p. 125)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* the presentation and effacement above; §§2.7 and 4.6, continuity and Gersten criterion.

Extend Gersten to `A=k[[x₁,…,xₙ]]` over any field, and to the local ring `k{x₁,…,xₙ}` of convergent power-series germs over a field complete for a nontrivial absolute value. For `n=0` this is the field case. Construct the power-series presentation before the effacement step. For any nonzero nonunit t, a change of variables makes t regular in the last variable. In the formal case use continuous triangular substitutions xᵢ↦`xᵢ+xₙ^{Nᵢ}`, with sufficiently separated positive weights; this works over finite fields. For the convergent case choose a linear direction avoiding the first nonzero homogeneous part: the valued field is infinite, and invertible linear substitutions preserve germs. The Weierstrass finite-free comparison writes the changed t as a unit times a monic distinguished polynomial P of degree `h≥1`. Thus `C=A`/`(t)` is finite free of `rank h` over the `(n−1)`-variable ring B, with basis 1,w,…,`w^{h−1}`.

Construct power-series diagonal effacement using `D=k[[u₁,…,uₙ₋₁,z,w]]`/`(P(u,w))` in the formal case, with convergent braces in the analytic case. Identify D as a finite free `A=B[[z]]`-algebra of `rank h`, or as its analytic counterpart. The evaluation `D→C` sending z to w has a section by constants in z and regular principal kernel `(z−w)`. In the formal model w is topologically nilpotent because P is distinguished; this licenses evaluation, which is not evaluation of an arbitrary series at an arbitrary element. In the analytic model prove the corresponding germ-substitution and division statements. Prove that the principal-kernel resolution, finite pushforward and codimension shifts satisfy the exact-functor hypotheses of Quillen effacement; these algebraic/analytic presentation statements are part of this target rather than an invocation of a general unprovided analytic geometry library. Apply dévissage to modules annihilated by powers of t and filtered continuity to deduce Gersten exactness. A unit t gives `C=0` and needs no preparation; `t=0` is excluded. The Weierstrass/division proof and the analytic exact-functor realization are separate proof obligations, not consequences of geometric finite-type approximation. ([Quillen, §7, Theorem 5.13 (printed p. 127)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf); [Weibel, Exercise V.9.2 (PDF p. 450)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the power-series presentation and Weierstrass comparisons in this subsection; §3.5, coherent support; GeneralAlgebraicKTheory §5.10, additivity.

Expose the following interface:

- For A and `0≠t∈A` nonunit as above, produce the formal triangular or analytic linear coordinate change making t regular in the last variable.
- After that change, `t=uP` with u a unit, P distinguished monic of degree `h≥1`, and `A/(t)` free of `rank h` over B.
- The displayed finite-free A-algebra D retracts onto C with regular kernel `(z−w)`, and its exact functors give zero maps on the codimension K-groups required by Quillen effacement.
- The augmented Gersten–Quillen complex is exact for the formal and convergent local rings at the stated scope.

**Checks.**

- For `n=0`, `A=k` and the complex is the identity `Kₘ(k)→Kₘ(k)`; no positive-codimension terms occur.
- For `A=k[[x]]` and `t=xʰ`, C has basis 1,x,…,`x^{h−1}` over k; `D=C[[z]]`, evaluation z↦x is defined and has regular kernel `z−x`. With `h=1` this recovers the ordinary DVR residue calculation.
- Over `𝔽_q` the polynomial `x^q y−xy^q` vanishes on every rational line; the formal triangular construction must still handle this nonzero t. A linear-direction proof alone fails this case.
- In `ℂ{x,y}`, `t=y²−x³` gives `B=ℂ{x}` and free basis 1,y for C. Substitution z↦y in the analytic presentation respects germs.
- The unit case `t=1` has `C=0`. The case `t=0` would have no regular principal-kernel effacement and is explicitly excluded.

For a regular local ring containing a field, prove local equicharacteristic Gersten exactness. Use smooth local approximations with a lifted regular parameter, continuity of K and of Zariski cohomology of its sheaf, and induction on dimension through the parameter divisor. Transition maps need not be flat. ([Panin.2003, Theorem A, pp.169–172; Lemmas 3.2–3.3, p.173; Theorem 6.6, p.177](https://www.mathnet.ru/eng/tm394).)

*Needs:* the geometric and power-series effacement above; SchemeAndStackFoundations §0.15, Popescu approximation; §2.7, continuity.

For a regular Noetherian semilocal ring R containing a field, construct equicharacteristic semilocal approximation and prove semilocal equicharacteristic Gersten exactness. Choose the perfect prime field `k⊂R`; the regular map `k→R` is a filtered colimit of smooth finitely generated k-algebras `A_α` by the supplied Popescu theorem. At each stage localize away from the union of the contractions of the finitely many maximal ideals of R. These smooth semilocal rings `S_α` form a filtered system with colimit R: every inverted element maps to a unit of R. Geometric semilocal Gersten gives `H^p(S_α,𝒦_n)=0` for `p>0` and `H⁰(S_α,𝒦_n)=K_n(S_α)`. Grothendieck continuity gives the same assertions on R. The local theorem at every point of `Spec R` makes the sheafified Gersten complex a flasque resolution; its global cohomology then proves the augmented semilocal exactness. This argument does not pass the codimension complexes directly through nonflat transition maps. (*Needs:* the geometric theorem above, §4.6's flasque resolution, SchemeAndStackFoundations §0.15's Popescu interface at [Stacks, Theorem 16.12.1, tag 07GC](https://stacks.math.columbia.edu/tag/07GC), and [Panin.2003, Theorem 6.6, p.177](https://www.mathnet.ru/eng/tm394).)

*Needs:* the local and finite-type semilocal results above; SchemeAndStackFoundations §0.15, Popescu approximation.

**Checks.**

- For `R=k` the augmented complex is `K_n(k)→K_n(k)`, and every higher cohomology group is zero.
- For `k[t]` localized at `(t)` and `(t−1)`, both primes are retained in each semilocal approximation; replacing their localization by the product of the two local rings would split the common function field incorrectly.
- A transition `A_α→A_β` need not preserve point codimension or be flat. The cohomology-continuity argument must therefore work without a termwise map of the displayed Gersten complexes.

If a DVR contains a field k₀ over which its residue field is finite, its localization sequence splits into `0→Kₙ(O)→Kₙ(F)→Kₙ₋₁(k)→0`. Construct the splitting from the parameter and transfer, and compare restriction with specialization. This additional splitting is stronger than Gersten exactness alone. ([Weibel, Theorem V.6.7 (PDF p. 418)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proof of Theorem V.6.7 (PDF p. 418)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proof of Theorem V.6.7 (PDF p. 419)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the geometric Gersten result above; §3.6, DVR specialization.

For any equicharacteristic DVR, ∂:`Kₙ₊₁(F)→Kₙ(k)` is surjective and closed-point pushforward is zero. Thus localization gives the Gersten short exact sequences; no canonical splitting is asserted without the extra residue-field hypothesis. ([Panin.2003, Theorem A, p. 169, applied in dimension one](https://www.mathnet.ru/eng/tm394)).

*Needs:* the local Gersten result above; §3.6, DVR localization.

### 4.8 Relative effacement over a DVR

Fix a mixed-characteristic DVR Λ with parameter π, a smooth finite-type Λ-algebra A, and a regular semilocal localization `R=S⁻¹A`. The relative effacement theorem requires a nonzerodivisor t and Λ-flatness of A/tA. The later group-level consequences do not remove either condition.

For A smooth finite type over a mixed-characteristic DVR Λ, semilocal `R=S⁻¹A`, and a nonzerodivisor t with A/t flat over Λ, the supported functor `Mⁱ(A/t)→Mⁱ(R)` is nullhomotopic on K. The regular-element and relative-flatness assumptions are both retained. ([Weibel, Theorem V.9.7 (PDF p. 448)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, V.9 (PDF p. 448)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §4.7, presentation and effacement; §3.5, coherent localization.

For regular semilocal R smooth over such Λ, `K_q(Mⁱ⁺¹(R))→K_q(Mⁱ(R))` vanishes for `i≥1` and `q≥0`. Prove the group-level effacement consequence; factorwise vanishing alone does not produce a compatible nullhomotopy of the whole spectrum map. ([Weibel, Corollary V.9.7.1(a) (PDF p. 448)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, V.9.7 (PDF p. 448)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the relative presentation and effacement above; §4.5, codimension categories.

In that mixed-characteristic scope `K₀Mⁱ(R)` is generated by regular-sequence quotient classes `[R/(x₁,…,xᵢ)]`. Include the empty regular sequence for `i=0` and the codimension of each quotient. ([Weibel, Corollary V.9.7.1(b) (PDF p. 448)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the relative effacement above; §4.5, codimension exact couple.

In the stated smooth-over-DVR semilocal scope, the augmented Gersten complex is exact at the total-fraction-ring term and every codimension-at-least-two term. Possible failures are at `Kₙ(R)` and at the codimension-one term. The complex is everywhere exact if and only if `Kₙ(R)→Kₙ`(QR) is injective for all `n≥0`, with QR the product of component fraction fields. ([Weibel, Corollary V.9.7.1(c) (PDF p. 448)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proof of Corollary V.9.7.1 (PDF p. 449)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the positive-codimension vanishing above; §4.6, Gersten criterion.

Let D be the semilocalization at the generic points of the special fibre. If `Kₙ(D)→Kₙ`(QD) is injective for every `n≥0`, then R has the Gersten property. When πR is prime in a domain, `D=R_(π)` is a DVR. Its injectivity is an explicit premise. ([Weibel, Corollary V.9.7.1(d) (PDF p. 448)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the generic and special-fibre exactness above; §3.5, localization.

### 4.9 Comparison of descent and coniveau

When local Gersten holds, identify the descent and coniveau E₂ pages with `Hᵖ(X,𝒦_−q)`. The stronger isomorphism of spectral sequences from E₂ uses the Gillet–Soulé comparison theorem with its filtered enhancement; equality of E₂ pages alone is insufficient. ([Weibel, Example V.10.12 (PDF p. 457)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §4.3, hypercohomology; §4.4, descent; §§4.5–4.6, Gersten resolution; StableHomotopyKTheory §§7.21–7.27, filtered comparison and convergence.

### 4.10 Perfect-scheme h- and v-descent

For the first two assertions use classical Noetherian schemes and finite-presentation h-covers, with derived Čech nerves. The remaining assertions concern qcqs perfect `F_p`-schemes. They do not assert h-descent for arbitrary derived schemes.

Use EnhancedDerivedSheaves E2.8’s `perfectHTopology`. On qcqs perfect `F_p`-schemes define the **v-topology** by valuation lifting after extension and compare it with that h-topology: h-covers are the perfectly finitely presented v-covers, and affine v-covers admit finite-presentation h-approximations in the precise inverse-limit sense of the cited source. Prove the v-cover identity, composition, refinement and base-change rules, together with compatibility of the h-to-v comparison. This is the scheme v-site, distinct from the perfectoid v-site. ([BS17, Definition2.1 and Definition11.1; Lemma2.12](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* EnhancedDerivedSheaves E2.8, perfect h-descent; SchemeAndStackFoundations §§0.9 and 0.24–0.26, approximation and perfect schemes.

Expose the following interface:

- The topology generated by valuation lifting after valuation-ring extension.
- Every cover of the supplied perfectHTopology is a v-cover.
- The affine v-cover approximation by finite-presentation h-covers, with its specified inverse system.
- Valuation lifting is stable under arbitrary perfect-scheme pullback.

**Checks.**

- Identity maps and finite Zariski covers are both h- and v-covers.
- Empty covers empty but cannot cover a nonempty field spectrum.
- Perfections of finitely presented proper surjections give h-covers without any étaleness requirement.
- `D(t)→Spec` `𝔽_p[t^{1/p∞}]` fails the v-test at `t=0`.

For a Noetherian h-cover, prove h-cover detection of perfect pseudo-coherent objects: derived pullback detects perfectness and pseudo-coherence of an existing quasicoherent derived object. Use EnhancedDerivedSheaves E2.8’s `descendable_hCover_noetherian` and its module-descent machinery; the new target is reflection of these finiteness conditions, including pseudo-coherence rather than dualizability alone. Distinguish detection of an existing object from effectiveness of descent data. ([BS17, §11, Theorem11.12 and Remark11.13](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* §1.2, pseudo-coherence and amplitude; EnhancedDerivedSheaves E2.8, descendability.

For a classical Noetherian h-cover, prove Noetherian derived h-Čech descent for enhanced `D_QCoh` using the **derived** Čech nerve, and restrict by the preceding detection theorem. Use the descendability theorem of EnhancedDerivedSheaves E2.8. Its derived scheme base change already realizes derived charts for qcqs `F_p`-schemes. The extension to derived Čech charts over the integers allows arbitrary characteristic: use its animated commutative rings and module categories (E5:animation and E5:spectra-comparison), with fibre-product chart `A⊗ᴸ_RB` and the enhanced module category over that algebra. Glue by the supplied Zariski descent and prove base-change and projection comparisons; on `F_p`-schemes compare with the supplied realization rather than construct a second one. Reduce h-descent to an affine Zariski refinement, where descendability gives module descent. No general h-hyperdescent for nonreduced/derived bases is inferred. ([BS17, Theorem11.12, proof via Proposition11.25; Remark11.13](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* EnhancedDerivedSheaves E2.8, descendability, and E5:animation and E5:spectra-comparison, derived Čech charts.

Prove perfect v-hyperdescent: Perf on perfect qcqs schemes is a hypercomplete v-sheaf, using fixed Tor-amplitude truncation bounds, continuity and the h-to-v approximation theorem. Prove hypercover descent on each amplitude stratum before taking the filtered union. ([BS17, Theorem11.2(2), proof on printed46–47](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the h-to-v approximation and derived descent above; §1.7, truncated amplitude strata; EnhancedDerivedSheaves E2.8, perfect h-descent.

### 4.11 Witt hyperdescent and support degree

Continue on the qcqs perfect `F_p`-scheme site, with `n≥1` fixed for `W_n`. The Witt thickenings `W_n(X)` are SchemeAndStackFoundations §§0.24–0.26, the formal Witt space is §3.8's, and the coefficient reconstruction from derived reductions is EnhancedDerivedSheaves E4.2 and E4.5; the finite-diagram and Tor-amplitude refinements of §1.7 are needed here.

For every `n≥1`, prove that `Perf(W_n(X))` is a hypercomplete v-sheaf on perfect qcqs schemes. Before the induction construct perfect square-zero lifting: for a square-zero ring extension `A′→A` with kernel J and perfect P over A, the obstruction to lifting P lies in `Ext²_A(P,P⊗ᴸ_AJ)`; when it vanishes the space of lifts is a torsor under `Map_A(P,P⊗ᴸ_AJ[1])`. Construct this by lifting a bounded projective model: its squared differential gives the degree-two obstruction, correction of the differential gives degree-one choices, and degree-zero homotopies give automorphisms. Prove independence of the model and compatibility with pullback. Apply the theorem to `W_n→W_{n−1}`; its kernel is the Frobenius-twisted R-module, identified with R using perfectness. The resulting deformation and mapping complexes descend by `Perf(R)` v-hyperdescent and its quasicoherent coefficient comparison. The case `n=1` is that theorem itself. Induct on n, checking the obstruction and the full lift space, rather than substituting Witt thickenings into the perfect-scheme result. ([BS17, Theorem11.2(2), final sentence of its proof](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* §4.10, perfect v-descent; SchemeAndStackFoundations §§0.24–0.26, Witt thickenings; the square-zero lifting construction in this subsection.

**Checks.**

- For `n=1`, `W₁(R)=R`, so this is exactly perfect-complex v-hyperdescent.
- For `R=𝔽₂` and `n=2`, the rank-one module lifts to ℤ/4; automorphisms reducing to identity form `{1,3}=1+2𝔽₂`. They must not be lost by using only isomorphism classes.
- A zero perfect object has a contractible lift space with zero obstruction. For an object with nonzero degree-two endomorphisms, the obstruction condition is retained instead of asserting that every lift exists.

Prove Witt perfect effectivity: for every perfect R, reduction induces an equivalence of enhanced categories `Perf(W(R))≃lim_{n≥1}Perf(W_n(R))`, including mapping spaces and finite diagrams. A compatible system has perfect first reduction; construct its derived inverse limit, prove it perfect and identify every reduction. Use the nilpotent transition kernels and the uniform finite amplitude detected modulo p; use the derived coefficient reconstruction of EnhancedDerivedSheaves E4 for the coherent inverse-limit comparison. The ordinary perfect-object effectivity input is [Stacks, Lemma 15.99.4, Tag 09AW](https://stacks.math.columbia.edu/tag/09AW); the target includes its enhancement-compatible form. Glue on perfect qcqs X. Since limits of hypercomplete v-sheaves are hypercomplete, the preceding finite Witt theorem gives v-hyperdescent for `Perf(W(X))`. No Noetherian hypothesis on R is added. ([BS17, Theorem11.2(2), final sentence of its proof](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the finite Witt-stage descent above; EnhancedDerivedSheaves E4.2 and E4.5, completed coefficients; §1.7, amplitude strata.

**Checks.**

- For `R=𝔽₂`, the compatible rank-one system over ℤ/2ⁿ reconstructs `ℤ₂[0]`, and its endomorphisms reconstruct ℤ₂, not just 𝔽₂.
- A compatible zero system reconstructs zero; derived completeness detects this from reduction modulo p.
- A proposed system whose ranks or Tor amplitudes genuinely grow with n cannot satisfy the required derived-reduction identifications with its first perfect term. Uniformity is proved from that compatibility, not assumed for arbitrary towers.

The subcategory `Perf(W(X) on X)` is also a hypercomplete v-sheaf. Express the supported core as the fibre of rationalization, or the full subspace of objects with vanishing rationalization, and verify that this support condition descends. ([BS17, Theorem11.2(2), final sentence of its proof](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the Witt effectivity above; §3.8, supported Witt category.

The special-fibre map α becomes an equivalence after h-sheafification of `τ≤1K`, hence after v-sheafification of that truncation. Compare the resulting sheaf with the graded Picard groupoid through determinant. This is a low-truncation sheafified equivalence, not a full unsheafified equivalence for every perfect R. ([BS17, Theorem5.7, proof](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* §3.8, regular-perfection comparison; SchemeAndStackFoundations §4.19, regular alterations; the supported descent above.

Define deg:`K₀(W(X) on X)→H⁰`(X,`ℤ_lc`) via the sheafified low-truncation α inverse and rank. It is additive on triangles, compatible with pullback and gives a locally constant function. No global inverse of `α_X` is chosen. ([BS17, Remark7.12, printed30; Theorem5.7](https://arxiv.org/pdf/1507.06490v3)).

*Needs:* the sheafified low-truncation comparison above; §3.9, quasi-isogeny classes; SchemeAndStackFoundations §5.7, rank.

Expose the following interface:

- Supported K₀ to locally constant ℤ.
- Degree is additive in distinguished triangles.
- Degree commutes with perfect-scheme base change.
- Degree of `α(E)` is the locally constant rank of E.

**Checks.**

- `W(k)`/pᵐ has degree m, including degree zero at `m=0`.
- Zero and the identity quasi-isogeny have degree zero.
- Multiplication by p⁻¹ has degree −1, so unsigned length is inadequate for virtual classes.
- Over `k×k`, lengths one and two give the locally constant function `(1,2)`, not a single integer.

### 4.12 Distinguished squares and Čech descent

For a spectrum presheaf on qcqs schemes, the empty-value condition and excision on every elementary distinguished square characterize Nisnevich Čech sheaf descent. Supply the regular cd-structure proof and comparison with Mathlib's `CategoryTheory.GrothendieckTopology.MayerVietorisSquare`. Hypercompleteness needs a separate boundedness argument. ([Hoyois.2016, Complete note](https://hoyois.app.uni-regensburg.de/papers/allagree.pdf); [AsokHoyoisWendt.2015, Theorem3.2.5 and Remark3.2.6](https://arxiv.org/pdf/1506.07093v2)).

*Needs:* §§4.1–4.2, elementary squares; §4.3, hypercohomology; SchemeAndStackFoundations §§2.12–2.14, Nisnevich coverings.

### Examples

Cover P¹ by two affine lines. The Mayer–Vietoris boundary of the Laurent coordinate generates the rank-zero part of `K₀(P¹)`, with the orientation recorded in Layer 5. To see why connective spectra require care, take two rational curves meeting at two rational nodes a,b. The opens deleting a and b are nodal affine crosses, whose projective modules are free by gluing the two polynomial branches. Their K₀ groups are ℤ; the intersection is two copies of `G_m` with `K₀=ℤ²`. The restriction difference has diagonal image, so its cokernel is ℤ. The spectral homotopy pullback of the connective values consequently has `π₋₁=ℤ`. This differs from connective K of the whole curve.

For a field k, a Nisnevich covering member need only have a component with residue field k: `Spec(k×k)` has a section but is not `Spec k`. Its Nisnevich cohomological dimension is zero. A DVR has no Nisnevich abelian cohomology in degrees at least two; a henselian local ring has no higher Nisnevich cohomology. Completion is a separate excision example: `ℤ_(p)`,ℚ,`ℤ_p`,`ℚ_p` give a cartesian K-square by the derived support equivalence, without identifying completion with an étale neighborhood.

For the Eilenberg–Mac Lane spectrum of a sheaf A in degree zero, the Godement construction has `π₋ₙ=Hⁿ(X,A)`; its spectral sequence has one nonzero row. A skyscraper spectrum is already acyclic for this calculation. A nonzero constant value at the empty scheme fails the descent criterion even if every nonempty distinguished square happens to be cartesian. On local Zariski schemes the global-section functor is evaluation at the closed point and is exact, so only the zero cohomological column remains. On a curve the resulting exact sequence is `0→H¹(X,𝒦ₙ₊₁)→Kₙ(X)→H⁰(X,𝒦ₙ)→0`.

For `Spec ℤ`, M¹ is the category of finite abelian groups, `M²=0`, and its quotient decomposes into finite p-primary groups. Its K₀ is free on primes. On a DVR the perfect support tower is `𝕂(O)`, `𝕂(O on m)`, 0; dévissage identifies the second term with `K(k)`, and d₁ is the boundary already normalized in Layer 3. On the singular local node (`k[x,y]`/xy)`_(x,y)`, the punctured spectrum is two fields and K₀ of the local ring maps diagonally into ℤ². Since its negative K₋₁ is zero, supported K₋₁ is ℤ, not `K₋₁(k)=0`. This forbids residue-field substitution in the singular perfect tower.

On A², the element `[x]·[y]` has divisorial residues `[y]` along `x=0` and `−[x]` along `y=0`. Their point orders at the origin add to `1−1=0`. On the cusp `y²=x³`, orders are lengths rather than a falsely assigned DVR valuation: `ord₀(x)=2` and `ord₀(y)=3`. On the x-axis the function `x(x−1)` gives the sum of its two rational points. The diagonal E₂ term is therefore cycles modulo rational divisors. In the finite-type pure-dimensional setting this gives `CH¹(P¹)=ℤ`, `CH²(A²)=0` and `CH²(P²)=ℤ`.

The two-column coniveau sequence for P¹ has residue image equal to the kernel of the sum of transfers, not the full sum of residue groups. Its two degree-zero pieces are `rank ℤ` and `CH¹=ℤ`. On A¹ point transfers vanish and `H¹(A¹,𝒦ₙ)=0`, while `H⁰(A¹,𝒦ₙ)=Kₙ(k)`. On P¹ the corresponding groups are `Kₙ(k)` and `Kₙ₋₁(k)`. A proper regular curve with a rational point can have a nonzero first coniveau piece. On a regular surface Bloch's formula gives `H²(X,𝒦₂)=CH₀(X)`.

For the presentation lemma over characteristic zero, `u+w` makes the cusp `u²=w³` finite over `k[u+w]` and the ambient plane smooth over that line. Relative dimension one reduces the finite divisor to a finite k-algebra. The zero section of `k[u]` is effaced by its two-term free resolution. Over `𝔽_q` the polynomial `x^qy`−`xy^q` vanishes on every rational linear direction; the power-series proof must use the triangular substitution, rather than infer an available rational direction. The theorems include `k[[x,y]]` and `ℂ{x,y}`, with completeness of the coefficient field in the convergent case. They exclude `ℤ_(p)[x]_(p,x)`.

For `Λ[x]` and `t=x−π`, the quotient is Λ and meets the relative-flatness hypothesis. The choice `t=π` fails that hypothesis. The choice `t=0` fails regularity and would make the claimed K₀ map the identity. In `R=Λ[x]_(π,x)`, the exact sequence `0→R`/xR —`π→ R`/xR→R/`(π,x)→0` makes the residue-field class zero in K₀M¹. The regular sequence `(π,x)` generates K₀M². Semilocalization at all generic special-fibre primes must retain all of them; it is not generally their product of DVR local rings. For `Λ=ℤ_(p)`, the localization at `(p)` has residue field `𝔽_p(x)`, so the finite-residue-extension split theorem does not apply.

The derived h-descent theorem uses the derived Čech nerve even for classical schemes. The map `Sym_ℂ(ℂ[2])→ℂ` illustrates the boundary of this scope: its pullback kills the nonzero localization obtained by inverting the degree-two generator. Perfect-scheme v-hyperdescent is proved through bounded Tor strata; fixed `W_n`, completed W and p-supported W require their separate coefficient/effectivity arguments. A supported `Cone(p^m)` has locally constant degree m. This last construction uses the inverse of a sheafified truncation, and supplies no objectwise inverse to the full α-map.

### Dependencies

Layers 1–3; StableHomotopyKTheory Layers 5 and 7; GeneralAlgebraicKTheory §4.14 and its filtered continuity in §11.8; EnhancedDerivedSheaves E1, E2.8, E4, E5:animation and E5:spectra-comparison; SchemeAndStackFoundations §§0.9, 0.15, 0.24–0.26, 2.12–2.14, 4.19, 5.4 and 5.7. Import Nisnevich topology, henselian points and abelian dimension bounds, together with perfect-scheme h-hyperdescent. The qcqs spectral criterion, h-to-v approximation, v-hyperdescent and Brown/coniveau filtered comparison are constructed here.

## Layer 5: Projective bundles, Bass theory and blowups

### 5.1 The graded proof of G-homotopy invariance

For a nonnegatively graded Noetherian S flat over `R=S₀` with R of finite flat dimension over S, extension from R gives `Gᵢ(R)⊗ℤ[σ,σ⁻¹]≃KᵢMgr(S)`, `σ(M)=M(−1)`. Resolve by modules Tor-independent of R to construct the inverse. The nonnegative grading version uses `ℤ[σ]`. ([Weibel, Example V.3.5.2 (PDF p. 396; book p. 388)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example V.3.5.2 (PDF p. 396)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Exercise V.3.3 (PDF p. 404; author-copy book p. 396)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Quillen, §6, Lemma 1 and Theorem 6, published pp. 117–118 (PDF pp. 33–34)](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf)).

*Needs:* §2.1, coherent models; GeneralAlgebraicKTheory §§4.3, 4.6 and 6.9, additivity, resolution and complexes.

For `S=R[u,t]`, both variables of degree one, dehomogenization M↦M/`(t−1)` is exact and identifies the Serre quotient by t-power-torsion graded modules with finite `R[s]`-modules, u↦s. Dévissage identifies the kernel's K-theory with graded `R[u]`-modules. A t-torsion graded module can have infinitely many nonzero homogeneous components. ([Weibel, Theorem V.6.2, proof (PDF p. 415; book p. 407)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Theorem V.6.2, proof (PDF p. 415)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the graded extension comparison above; GeneralAlgebraicKTheory §4.14, Serre localization.

The graded calculation gives `G(R)≃G(R[s])` for Noetherian R, with inverse evaluation at `s=1`, a finite-Tor pullback. Establish spectrum equivalence, not only the degree-zero isomorphism. ([Weibel, Theorem V.6.2 (PDF p. 415; book p. 407)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Theorem V.6.2, proof (PDF p. 415)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the graded localization calculation above; §3.5, coherent localization.

The zero-section transfer into `X[s]` is nullhomotopic: its two-term Koszul resolution has equal terms and additivity gives cancellation. Treat G for Noetherian X and perfect K for qcqs X. The unit section of `X[s,s⁻¹]` gives a left inverse to projection pullback. It does not give a two-sided inverse: the Laurent G-theory has the additional shifted summand below. ([Weibel, Example V.3.6.1 (PDF p. 397; book p. 389)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example V.3.5.1 (PDF p. 396)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §2.3, transfers; §1.1, two-term strict models; GeneralAlgebraicKTheory §5.10, additivity.

Use finite Zariski descent to globalize G-homotopy invariance to every Noetherian scheme, and iterate for affine spaces of all finite dimensions. The zero-section pullback supplies the inverse. ([Weibel, Theorem V.6.13 (PDF p. 425; book p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Theorem V.6.13, proof (PDF p. 425)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the affine G-homotopy theorem above; §4.1, finite Mayer–Vietoris.

Zero-section localization and G-homotopy invariance give `Gₙ(X[s,s⁻¹])≃Gₙ(X)⊕Gₙ₋₁(X)` for Noetherian X and `n≥0`, setting `G₋₁=0`. Specify the parameter-product splitting and evaluation section. ([Weibel, Theorem V.6.13 (PDF p. 425; book p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Theorem V.6.13, proof (PDF p. 425)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the zero-section nullhomotopy and G-homotopy theorem above; §3.5, localization.

### 5.2 Regular K-theory and Laurent extension

For regular Noetherian X, Cartan transfers G-homotopy invariance to nonconnective K in every degree, hence `NKₙ(X)=0`. This proof uses regular negative vanishing and not the later Bass decomposition, avoiding a circular dependency. ([TT90, Proposition 6.8 (p. 362; PDF p. 116)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proposition 6.8, proof (p. 362; PDF p. 116)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Corollary V.6.13.2 (PDF p. 425; book p. 417)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example III.3.8.1 (PDF p. 215; book p. 207)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §2.6, regular Cartan; §5.1, G-homotopy invariance.

Regular Noetherian X has `Kₙ(X[T,T⁻¹])≃Kₙ(X)⊕Kₙ₋₁(X)`, including `n=0` and negative degrees by vanishing. Restriction from X supplies the first summand; the parameter and localization boundary give the second. ([TT90, Proposition 6.8, proof (p. 363; PDF p. 117)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Corollary V.6.13.2 (PDF p. 425)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §5.1, G-Laurent decomposition; §2.6, regular Cartan.

Regular Noetherian X has no negative K-groups, by the Schlichting negative-G theorem and regular Cartan equivalence. This is a recalled consequence of Layer 2, not another construction of negative K. Singular nodal curves test the necessary regularity hypothesis. ([TT90, Proposition 6.8(b) (p. 362; PDF p. 116)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proposition 6.8, proof (p. 363; PDF p. 117)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Exercise III.4.12 (PDF p. 224; book p. 216)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §2.6, regular Cartan; §2.7, negative G vanishing.

### 5.3 Projective cohomology and the Koszul relation

For a rank-r bundle E, `r≥1`, use the quotient projective bundle π:`P(E)→X`. Its cohomological dimension on quasicoherent sheaves is at most `r−1`. For `r≥2`, `π_*O(n)=SymⁿE` and `R^{r−1}π_*O(n)=(Sym^{−r−n}E)∨⊗(det E)∨`, with negative symmetric degrees zero and all other groups zero. For `r=1`, `P(E)=X` and `O(n)=E^{⊗n}` for every integer. Include Serre vanishing over Noetherian bases and arbitrary-base coefficient/base-change formulas. ([TT90, Recollection 4.5(b), (e) (p. 330; PDF p. 84)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Recollection 4.5(e) (p. 330; PDF p. 84)](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks, Lemma 30.8.4, Tag 01XX (Cohomology of Schemes, Section 30.8)](https://stacks.math.columbia.edu)).

*Needs:* SchemeAndStackFoundations §§0.3, 2.6 and 5.4, projective geometry and cohomology; §2.3, derived direct image.

The surjection `π*E⊗O(−1)→O` has an exact Koszul complex. Its alternating K₀ relation is `Σᵢ(−1)ⁱ[π*ΛⁱE⊗O(m−i)]=0`, with the dual exact sequence as well. For E trivial this gives `(1−[O(−1)])ʳ=0`. Construct the Koszul functor on the already supplied exterior powers. ([TT90, Section 4.6 (p. 331; PDF p. 85)](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks, Lemma 30.8.4, proof, Tag 01XX](https://stacks.math.columbia.edu)).

*Needs:* the projective quotient bundle above; AlgebraicVectorBundles L0C, exterior powers; §2.1, Euler classes.

### 5.4 Regularity and Quillen’s resolution

Let X be Noetherian and E a finite locally free sheaf of constant `rank r≥1`. Work on the quotient `P(E)`. Quillen’s Tᵢ on coherent sheaves are coherent-valued; their bundle-valued restriction is a distinct exact subcategory.

Extend the field projective-space predicate supplied by AlgebraicModuliForArithmeticGeometry §1.5 to a relative projective bundle over a Noetherian base: define m-regularity by `R^qπ_*F(m−q)=0` for `q≥1`. Distinguish the exact category of regular coherent sheaves, its vector-bundle subcategory, and the perfect-complex model. Tᵢ lands in coherent sheaves on the first and in vector bundles only on the second. The field regularity comparison identifies the relative predicate for `X=Spec` k and `E=kʳ` with the supplied m-regularity predicate `cmRegularity`; no second field-only regularity theory is constructed. ([TT90, Section 4.7.0 (p. 331; PDF p. 85)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Definition II.8.7.1 (PDF p. 158; book p. 150)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* AlgebraicModuliForArithmeticGeometry §1.5, field regularity; §5.3, projective cohomology.

Expose the following interface:

- For `m ∈ ℤ` and F quasicoherent on P(E), relative m-regularity means `R^qπ_*(F(m − q)) = 0` for every q≥1.
- F(n) is m-regular if and only if F is (m+n)-regular.
- An m-regular F is k-regular for every `k ≥ m` (Thomason–Trobaugh 4.7.2(a)).
- For `0 → F → G → H → 0`: F, H m-regular ⇒ G m-regular; G m-regular and F `(m+1)`-regular ⇒ H m-regular `(4.7.1(a), (b))`.
- A 0-regular F satisfies `R^qπ_*(F(n)) = 0` for `q > 0` and `n ≥ −q`; in particular F is `π_*`-acyclic (K-book II.8.7.3(2)).
- If F is m-regular then `π^*π_*F(k) → F(k)` is surjective for `k ≥ m` `(4.7.2(c))`.
- For X Noetherian and F coherent, there is m₀ such that F is m-regular for every `m ≥ m₀` `(4.7.0)`.
- For N quasi-coherent on X and `n ≥ 0`, `π^*N ⊗ O(n)` is 0-regular and `π_*(π^*N ⊗ O(n)) ≅ Sym^n E ⊗ N` (K-book II.8.7.2).
- For a flat morphism g: `X′ → X`, `F m-regular ⇒ g′^*F m-regular` on `P(g^*E)` (flat base change of `R^qπ_*`).
- `MR_VB(E)` is the full exact subcategory of finite locally free, 0-regular sheaves; its inclusion into MR(E) and Vect(`P(E)`) is exact.
- For `X=Spec` k and `E=kʳ`, the relative higher-direct-image predicate agrees with the supplied `cmRegularity` on `P^{r−1}_k`.

**Checks.**

- On P¹, `O(n)` is 0-regular exactly for `n≥0`; `O(−1)` is 1-regular but fails 0-regularity because `H¹(O(−2))=k`.
- For rank-one E, π is an isomorphism and every quasicoherent sheaf is m-regular for all m.
- For `E=kʳ`, the condition is the classical vanishing `H^q(F(−q))=0` for `q>0`.
- The Euler sequence has regular middle and quotient but nonregular kernel `O(−1)`; this category is not closed under kernels of surjections.
- A skyscraper at a rational point is regular coherent, but not a vector bundle.

Over a Noetherian base, coherent sheaves are eventually regular. Prove the three exact-sequence regularity bounds, propagation from m to every `k≥m`, surjectivity of multiplication by E on sections, and relative generation of `F(k)`. The kernel bound includes the stated surjectivity on direct images. ([TT90, Section 4.7.0 (p. 331; PDF p. 85)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Lemma 4.7.1 (p. 332; PDF p. 86)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Lemma 4.7.2 (p. 332; PDF p. 86)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the relative regularity predicate above; SchemeAndStackFoundations §2.6, relative Serre vanishing.

For regular F define `Z₋₁F=F`, `TₙF=π_*((Zₙ₋₁F)(n))`, and ZₙF as the evaluation kernel. Prove exactness of T₀,…,Tᵣ₋₁ and the finite resolution of F by `π*TᵢF⊗O(−i)`. On bounded regular coherent complexes Tᵢ preserves cones, acyclicity, quasi-isomorphisms and supports; on perfect complexes its values are perfect. Retain the companion exact sequences relating `T_k` to SymⁱE and `π_*F(k)`. ([TT90, Section 4.8 (p. 333; PDF p. 87)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Lemma 4.8.4 `[4.8.3]` (p. 334; PDF p. 88)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Section 4.8.5 (p. 334; PDF p. 88)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Theorem II.8.7.8 (PDF p. 159; book p. 151)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the regularity and evaluation results above; §5.3, cohomological dimension; GeneralAlgebraicKTheory §§4.1 and 4.6, exact-category 3×3 lemma and resolution.

Expose the following interface:

- The functor `T_n`: 0-regular coherent sheaves on `P(E)` → coherent sheaves on X, `T_nF = π_*((Z_{n−1}F)(n))`.
- The functor `Z_n` with `Z_{−1} = id` and `Z_nF = ker(O(−n) ⊗ π^*T_nF → Z_{n−1}F)`.
- The natural exact sequence `0 → O(−r+1) ⊗ π^*T_{r−1}F → ⋯ → O ⊗ π^*T_0F → F → 0`.
- Each `T_i` is an exact functor on MR(E), and on `MR_perf(E)` it preserves cofibrations, cones and quasi-isomorphisms. On `MR_VB(E)` they are exact functors to Vect(X).
- `T_0 = π_*` on 0-regular sheaves.
- `T_0(π^*N) = N` and `T_i(π^*N) = 0` for `i ≥ 1`.
- `Z_{r−1}F = 0` for F 0-regular.
- If `F^• ∈ MR_perf(E)` then `T_kF^•` is a perfect complex on X, acyclic off Y if `F^•` is acyclic off `π⁻¹(Y)`.
- If F is a 0-regular vector bundle, each `T_iF` is a vector bundle (K-book II.8.7.9).
- `[F] = Σ_{k=0}^{r−1} (−1)^k [O(−k) ⊗ π^*T_kF]`, in vector-bundle K₀ for `F∈MR_VB(E)`, in perfect K₀ for `F∈MR_perf(E)`, and in G₀ for `F∈MR(E)`. A general regular coherent sheaf need not have a perfect K₀ class.

**Checks.**

- For `O(1)` on P¹, `T₀=k²`,`T₁=k` and the resolution is `0→O(−1)→O²→O(1)→0`.
- For `π*N`, only `T₀=N` survives and the resolution is the identity.
- The alternating Tᵢ expression reconstructs F in vector-bundle K₀ for regular vector bundles, in G₀ for regular coherent sheaves, and in perfect K₀ for the perfect-complex model.
- If `F=O(−1)`, all the attempted Tᵢ vanish although F does not; the resulting complex is not exact, detecting the regularity hypothesis.
- For rank-one E over `Spec(k[ε]/ε²)`, the coherent sheaf `F=k` is 0-regular and `T₀F=k`. It is not perfect and T₀F is not a vector bundle; its class identity belongs to G₀, excluding an unqualified perfect-K₀ formulation.

### 5.5 The projective bundle equivalence

For the Noetherian argument allow arbitrary closed supports. For the final qcqs version require the support complement quasi-compact. The basis is `O(−i)`, `0≤i<r`, where r is the rank rather than the relative dimension.

For Noetherian X with support Y, the basis map u:`∏ᵣK(X on Y)→K(P(E) on P(E)_Y)` has a left inverse. Apply the r twisted pushforwards; their composite with u is lower triangular, with entry `Sym^{n−k}E` for `n≥k` and identity diagonal. Invert that matrix in spectra. ([TT90, Section 4.10 (p. 335; PDF p. 89)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §5.3, projective cohomology; §2.3, transfers; §3.1, supports.

The inclusion of regular perfect coherent-complex models into all perfect coherent-complex models is a K-equivalence. Quillen's resolution expresses it as `Σᵢ(−1)ⁱπ*Tᵢ⊗O(−i)`, giving a right inverse to u. Keep this model separate from regular vector bundles. ([TT90, Section 4.9 (p. 335; PDF p. 89)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Section 4.11 (p. 336; PDF p. 90)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §5.4, regular resolution; GeneralAlgebraicKTheory §6.8, approximation.

Together the two splittings prove the supported projective-bundle equivalence over Noetherian X, with basis O,`O(−1)`,…,`O(−r+1)`. Extend from connective to nonconnective theory by the chosen localization-compatible model, not by an unsupported inference from positive groups. ([TT90, Section 4.12 (p. 336; PDF p. 90)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Variant V.1.5.3 (PDF p. 378; book p. 370)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the two splittings above; GeneralAlgebraicKTheory §5.10, additivity.

For arbitrary qcqs X, descend the bundle, support and perfect finite diagrams to a Noetherian approximation and use continuity. Obtain `∏ᵣ𝕂(X on Y)≃𝕂(P(E) on P(E)_Y)`, natural in base change, with the same basis and no regularity hypothesis on X. ([TT90, Theorem 4.1 (p. 329; PDF p. 83)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Theorem 7.3 (p. 364; PDF p. 118)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Section 4.3 (p. 329; PDF p. 83)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Projective Bundle Theorem II.8.5 (PDF p. 157; book p. 149)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Projective Bundle Theorem V.1.5 (PDF p. 377; book p. 369)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the Noetherian projective-bundle equivalence above; §2.7, continuity; SchemeAndStackFoundations §0.9, approximation.

On `P¹_X`, `[O(m)]=(m+1)[O]−m[O(−1)]` for every integer m. The two basis coordinates are `π_*a` and `σ*a−π_*a`, where `π_*` is proper pushforward and σ a standard section. Over a field these are `(χ,rank−χ)`; a rational skyscraper is `1−[O(−1)]`, and `K₁(P¹)=k×⊕k×`. ([Weibel, Theorem V.1.5.4 (PDF p. 379; book p. 371)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, Theorem 6.1, proof (p. 352; PDF p. 106)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Corollary II.8.6 (PDF p. 157; book p. 149)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the projective-bundle equivalence above; §5.3, Koszul relation and Euler cohomology.

### 5.6 Bass contraction and Nil terms

Let X be qcqs, Z closed with quasi-compact complement, and n any integer. Use nonconnective supported K throughout the Bass argument. The ring fundamental theorem is an independent categorical supplier; the scheme result is proved from the geometric projective bundle theorem.

Define the polynomial, inverse-polynomial and Laurent schemes by base change from ℤ, with their projection, zero/unit sections and overlap maps. Set `NKₙ(X)=coker(Kₙ(X)→Kₙ(X[T]))≃ker(z*)`, in every integer degree; define the inverse-variable and supported variants. Evaluation splits polynomial extension. ([Weibel, Section V.8, Theorem V.8.3 (PDF p. 439; book p. 431)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example III.3.8.1 (PDF p. 215; book p. 207)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* SchemeAndStackFoundations §0.3, relative affine/projective geometry; §2.1, K-groups.

Expose the following interface:

- `X[T]` := pullback of `X → Spec` ℤ and `Spec ℤ[T] → Spec ℤ`, with p, z and e; it is Mathlib's `𝔸(1; X)`.
- `X[T, T⁻¹]` := pullback of `X → Spec` ℤ and Spec (LaurentPolynomial ℤ) → `Spec ℤ`, with j₊, j₋ and e.
- j₊: `X[T, T⁻¹] → X[T]` is the open immersion of the locus `T ≠ 0` (LaurentPolynomial.isLocalization).
- `NK_n(X on Z)` := `coker(p^*: K_n(X on Z) → K_n(X[T] on Z[T]))`.
- The composite `ker(z^*) → K_n(X[T]) → NK_n(X)` is an isomorphism.
- `K_n(X[T]) ≅ K_n(X) ⊕ NK_n(X)`, naturally in X.
- A morphism f: `X′ → X` induces `NK_n(f)`: `NK_n(X) → NK_n(X′)`, with `NK_n(id) = id` and `NK_n(g ∘ f) = NK_n(f) ∘ NK_n(g)`.
- T ↦ T⁻¹ gives N₋`K_n(X) ≅ NK_n(X)`.
- Under Layer 2, `NK_n(Spec R) ≅ NK_n(R)` of GeneralAlgebraicKTheory §§9.8 and 10.5.
- X regular noetherian ⇒ `NK_n(X) = 0` for all n (Layer 5).

**Checks.**

- For `A=k[ε]`/ε², the unit `1+εT` gives a nonzero element of NK₁, identified with the additive group `T·k[T]`.
- For fields and for the empty scheme all NK groups vanish.
- The affine construction agrees with the ring NK quotient in every integer degree.
- Evaluation at zero kills `[1+εT]`, while evaluation at one gives `[1+ε]≠0`; these provide different complements to constant classes although they identify the same quotient.

Mayer–Vietoris on P¹ and the projective-bundle basis give `0→Kₙ(X on Z)→Kₙ(X[T] on Z[T])⊕Kₙ(X[T⁻¹] on Z[T⁻¹])→Kₙ(X[T,T⁻¹] on Z[T,T⁻¹])→Kₙ₋₁(X on Z)→0`. The middle map is `j₊*−j₋*`. Describe the associated stable cofiber sequence and the resulting Bass contraction. ([TT90, Theorem 6.6(b) (p. 361; PDF p. 115)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Theorem 6.1, proof (p. 353; PDF p. 107)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Theorem V.8.3 (PDF p. 439; book p. 431)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §4.1, Mayer–Vietoris; §5.5, the projective-line basis.

Prove the parameter boundary identity: orient the Mayer–Vietoris connecting map by `∂_T[T]=+1∈K₀(ℤ)`, with the difference of restrictions `j₊*−j₋*`. Prove the parameter-product boundary identity, `∂_T([T]∪x)=x`, so the Bass boundary section `h_T=[T]`∪− splits `∂_T` in all degrees with supports. The boundary is right-linear, as in §3.3. Thomason–Trobaugh explicitly compute the positive sign at the end of the proof of 6.1(b), printed p.354; the comparison identifies this actual connecting map, including its suspension convention. ([TT90, Theorem 6.1(b) (p. 352; PDF p. 106)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Theorem 6.1, proof (p. 354; PDF p. 108)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Theorem V.8.2 (PDF p. 438; book p. 430)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the Mayer–Vietoris sequence above; §3.6, ordered unit loops; GeneralAlgebraicKTheory Layer 10, ring Bass orientation.

Obtain `Kₙ(X[T,T⁻¹])≃Kₙ(X)⊕Kₙ₋₁(X)⊕NKₙ(X)⊕N₋Kₙ(X)`, with explicit embeddings. Iterating ordered parameter products and ordered boundaries gives the identity; in particular negative K is a retract of degree-zero Laurent K. Two terms suffice only where both Nil terms vanish. ([TT90, Theorem 6.6(d) (p. 361; PDF p. 115)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Section 6.7 (p. 362; PDF p. 116)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Fundamental Theorem for K0 III.3.7 (PDF p. 214; book p. 206)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the Bass sequence and parameter section above; GeneralAlgebraicKTheory Layer 10, Nil conventions.

Identify the scheme fundamental theorem on `Spec R` with the ring theorem, its NK and Nil groups and its positively normalized boundary. In the ring conventions Nilₙ(R)≃`NKₙ₊₁(R)`. The affine comparison identifies the actual maps, not just abstract decompositions. ([Weibel, Theorem V.8.1 (PDF p. 438; book p. 430)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Theorem V.8.2 (PDF p. 438; book p. 430)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Theorem V.8.3, proof (PDF p. 440; book p. 432)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the decomposition above; §2.5, affine comparison; GeneralAlgebraicKTheory Layers 9–10, ring Bass theorem.

For regular X compare zero-section localization on `A¹_X` with Bass on the punctured line. Their boundaries satisfy `∂_loc=∂_T` and `∂_loc([T]∪x)=x`. Over a field `K₁(k[T,T⁻¹])=k×⊕ℤ[T]`, with `∂_loc[T]=1` and zero boundary on constants. ([Weibel, Example V.6.1.2 (PDF p. 414; book p. 406)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Theorem V.6.2, proof (PDF p. 415; book p. 407)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Corollary V.6.3.1 (PDF p. 416; book p. 408)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the parameter orientation above; §5.2, regular homotopy invariance; §3.6, DVR boundary normalization.

### 5.7 Regular blowups and derived exceptional maps

Let i:`Y→X` be a Koszul-regular closed immersion of pure codimension `d≥1` in qcqs X. Write `p:X′=Bl_YX→X`, i′:`E→X′`, p′:`E→Y`. Its conormal J/J² is finite locally free of `rank d`. X and Y need not themselves be regular. All twists on X′ restrict to the indicated twists on E.

Use the blowup from StableReduction for a Koszul-regular closed immersion `Y→X` of pure codimension `d≥1`. Its exceptional divisor is `P(J/J²)`, the conormal convention; `O_{X′}(1)=O(−E)`, normal bundle `O_E(−1)`. Establish the regular local projective embedding, perfectness of the blowup map and exceptional immersion, their complement isomorphism, and the `d=1` identity. ([Thomason93, §1.2 (p. 197)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [Stacks, Lemma 31.33.4, Tag 02OS (Divisors, Section 31.33)](https://stacks.math.columbia.edu); [Stacks, Lemma 10.69.2, Tag 00LN (Algebra, Section 10.69)](https://stacks.math.columbia.edu)).

*Needs:* StableReduction Layer 4, Rees blowups; §1.1, regular-sequence Koszul models; §2.3, perfect projective maps.

For the blowup projection p, `F→Rp_*Lp*F` is an equivalence on perfect objects. For the exceptional projective projection p′ the analogous unit is an equivalence and `Rp′_*(O(−i)⊗Lp′*G)=0` for `1≤i≤d−1`. These are derived adjunction statements. ([Thomason93, Lemme 2.3 (p. 200)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [Thomason93, Lemme 2.3, démonstration (p. 200)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* the blowup geometry above; §2.3, derived pushforward; §5.3, projective cohomology.

For an effective Cartier divisor i:`D→W` with conormal line N, construct the natural triangle `(N⊗F)[1]`→Li*`Ri_*F→F→(N⊗F)[2]` for perfect F. The conormal, shift and counit direction follow from the two-term ideal resolution. ([Thomason93, Porisme 3.5, (3.5.2) (p. 213)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [Thomason93, Porisme 3.5, démonstration (p. 213)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* §1.1, Cartier two-term resolution; §2.3, perfect pushforward; §2.4, projection formula.

For `1≤k<d`, let `A′_k` be the subcategory defined by vanishing of `Rp_*(E(i))`, `0≤i<k`. For `E∈A′_k`, construct the exceptional approximation, the map `(i′_*Lp′*Rp′_*(Li′*E⊗O(k−1))⊗O(−k))[−1]→E`, whose cone lies in `A′_{k+1}`. For `d≥2` also prove exceptional recovery: `F≃Rp′_*(Li′*i′_*Lp′*F⊗O(−1))[−1]`. Keep Li′* explicit. Both assertions use the vanishing of `O(−1)` on projective fibres of positive dimension; they do not apply at `d=1`. The initial step `A′_0→A′_1` instead uses the cone of `Lp*Rp_*E→E`. ([Thomason93, Lemme 2.4, pp.200–202; Lemme 2.5, pp.202–203](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf).)

*Needs:* the adjunction units and Cartier triangle above; §5.3, negative-twist vanishing; §2.3, derived pushforward.

**Checks.**

- For a codimension-two point, p′ has fibre P¹ and `RΓ(O(−1))=0`; derived self-restriction contributes `F[1]`, so the final shift recovers F.
- At `d=1`, with the origin in A¹ and `F=k`, Li* `i_*k=k⊕k[1]`. Tensor by the trivial conormal inverse and shift by −1 leaves `k[−1]⊕k`, which is not k. This excludes extending exceptional recovery to Cartier blowups.
- At `d=1` the index range `1≤k<d` is empty, and the initial cone vanishes because p is the identity. Zero F gives zero in every comparison.
- On `Bl₀A²`, take `d=2`, `k=1` and `E=O`. The displayed source has zero direct image under p, while `Rp_*O=O`; its cone cannot lie in `A′₂=0`. Here `O∉A′₁`, so the approximation hypothesis excludes it.

On a rank-d projective bundle, a perfect complex whose first d twisted direct images vanish is zero. By the regular projective embedding the same criterion holds on the blowup. Thus `A′_d` is the zero derived category. ([Thomason93, Lemme 2.5 (p. 202)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [Thomason93, Lemme 2.5, démonstration (p. 202)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* the regular projective embedding above; §5.4, the projective resolution and its evaluation kernels.

### 5.8 The blowup decomposition

Use the regular-immersion blowup square of the preceding subsection. First apply connective Waldhausen additivity; use Laurent contraction to obtain the asserted equivalences in every integer degree.

Realize `A′_0⊃⋯⊃A′_d` as complicial categories and apply Waldhausen additivity: `K(A′_0)≃K(A′_1)×K(X)`, and `K(A′_k)≃K(A′_{k+1})×K(Y)` for `1≤k<d`. The exceptional inclusion is `i′_*`Lp′*`(−)⊗O(−k)`, with no reversed twist. ([Thomason93, §2.7 (p. 204)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* §1.5, complicial models; §5.7, exceptional filtration and vanishing; GeneralAlgebraicKTheory §5.10, Waldhausen additivity.

The resulting nonconnective blowup equivalence is `𝕂(X)×𝕂(Y)^{d−1}→𝕂(X′)`, `(x,yᵢ)`↦`p*x+Σᵢi′_*p′*yᵢ⊗O(−i)`. It is `𝕂(X)`-linear and valid nonconnectively for qcqs schemes with the stated regular immersion; X and Y themselves need not be regular. ([Thomason93, Théorème 2.1 (pp. 198–199)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [Thomason93, §2.1.2 (p. 199)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [Thomason93, §2.6 (p. 203)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* the complicial splitting above; §5.6, Laurent contraction; §2.4, projection formula.

For `d=1` this is the identity. On a regular surface blown up at a codimension-two point, the extra class is `i′_*O_E(−1)=O(E)−1`, whereas `i′_*O_E=1−O(−E)`. Thus `K₀(Bl₀A²_k)=ℤ²` and `K₀(Bl_xP²_k)=ℤ⁴` for rational x. Extend to all exceptional twists using the P¹ recurrence. ([Thomason93, Introduction, (0.2) (p. 195)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [Weibel, Example I.5.15.2 (PDF p. 66; book p. 58)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the blowup equivalence above; §5.3, projective cohomology and line recurrence.

Restriction to the complement kills every exceptional summand, so the images of `Kₙ(X)` and `Kₙ(X′)` in `Kₙ(X∖Y)` agree. For integral X their images in the function-field group agree as well; for a regular arithmetic surface this gives invariance of the K₂ image in its generic fibre. ([Thomason93, Théorème 2.1 and §2.1.2 (p. 199)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [Thomason93, §1.2 (p. 197)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* the blowup equivalence above; §5.7, complement isomorphism; §2.7, continuity for function fields.

### 5.9 Comparison with the Bass spectrum

Compare Schlichting IK of scheme perfect Frobenius pairs with the Bass spectrum using its localization-compatible contraction and common connective theory. First identify all nonpositive groups; obtaining a natural spectrum equivalence additionally requires the compatible structure maps, which are part of this target. The ring-only comparison is imported. ([Schlichting, Theorem7.1 and proof](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/schlneg.pdf); [TT90, 6.6(b)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §2.1, Frobenius K; §3.3, localization; §5.6, compatible Bass contraction; GeneralAlgebraicKTheory §§12.10–12.11, ring comparison.

### 5.17 Homotopy invariance over perfect 𝔽_p-algebras

Let p be a prime, A a perfect 𝔽_p-algebra, a commutative 𝔽_p-algebra on which `a↦a^p` is bijective, and R a smooth A-algebra, for instance A itself. Then pullback along the projection `Spec(R[T])→Spec R` of §5.6 is an equivalence `𝕂(Spec R)→𝕂(Spec(R[T]))`; equivalently, by the splitting `K_n(X[T])≅K_n(X)⊕NK_n(X)` of §5.6, `NK_n(Spec R)=0` for every integer n. Through §2.5 this is the invariance of the nonconnective K-theory of the ring R under adjoining a polynomial variable. Such an R need be neither noetherian nor regular, so §5.2 does not apply to it. The theorem is taken from the source and is not derived here. (amm-perfectoid, Proposition 5.1, applied to R and to R[T], both smooth over A, with the homotopy invariance of KH: the proposition states that `K(R)→KH(R)` is an equivalence, KH being Weibel's homotopy K-theory; its proof, p. 13, shows the equivalence `K(R)→K(R[T])` directly.)

*Needs:* §5.6, Nil terms and the polynomial splitting; §2.5, affine comparison.

**Checks.**

- A perfect field is regular noetherian, and §5.2 gives the same vanishing for it.
- `A=𝔽_p[x^{1/p^∞}]`, the union of the rings `𝔽_p[x^{1/p^m}]`, is perfect but not noetherian: the ideal generated by all `x^{1/p^m}` is not finitely generated. The theorem covers it and §5.2 does not.
- The dual numbers `𝔽_p[ε]/(ε²)` are not smooth over any perfect 𝔽_p-algebra, since a perfect ring is reduced and a smooth algebra over a reduced ring is reduced, while `ε²=0` and `ε≠0`; their `NK₁` is nonzero by the unit `1+εT` of §5.6, so the hypothesis cannot be dropped.

### Examples

For graded `S=R[x]`, the class of `S(−n)` corresponds to `σⁿ[R]`. For `S=R`, the graded formula is the identity on `G(R)[σ,σ⁻¹]`. For `R[u,t]`, the Koszul resolution gives the required Tor-dimension two. The degree-zero reduction functor is not exact on all graded modules: `0→S(−1) —x→ S→k→0` over `k[x]` detects `Tor₁(k,k)`. In the dehomogenization quotient, `S(−n)` becomes `R[s]`, S/tS becomes zero, and S/uS becomes R. The killed module `R[u]=S`/tS has infinitely many nonzero graded components; bounded grading support is the wrong kernel.

For the dual numbers `A=k[ε]`/ε², `G₁(A[s])=G₁(A)=k×` by dévissage. Ordinary perfect K is different: units `1+εs·k[s]` give nonzero `NK₁(A)`. The cusp and doubled affine plane also satisfy G-homotopy invariance, without regularity or separatedness. For regular rings `Kₙ(k[s₁,…,s_m])=Kₙ(k)`, `K₁(ℤ[s])={±1}`, and `K₀(ℤ[√−5][s])=ℤ⊕ℤ`/2. A split nodal cubic, in characteristic different from two, has `K₋₁=ℤ` and supplies the negative control for regular vanishing.

The zero-section transfer sends O to the two equal free terms of its Koszul resolution, hence to zero in K₀ and G₀, even though its pushforward sheaf is nonzero. On a field, the Laurent group `K₁(k[s,s⁻¹])` is `k×⊕ℤ[s]`; the localization boundary sends `[s]` to one. For ℤ it is `{±1}⊕ℤ[s]`. G₀ of a Noetherian Laurent extension equals G₀ of the base. Regular Dedekind bases also preserve their rank/ideal-class K₀ under Laurent extension.

On P¹, `h⁰(O(n))=n+1` for `n≥0`, `h¹(O(n))=−n−1` for `n≤−2`, and `χ(O(n))=n+1` for every integer n. In `rank r≥2`, `Rπ_*O(−1)=0` and `Rπ_*O(−r)=(det E)∨[−(r−1)]`. In rank one `P(E)=X` and `O(n)=Eⁿ`, including negative n. Rank zero gives the empty projective bundle, handled as a separate zero case. The rank-two Koszul relation is `1−2[O(−1)]+[O(−2)]=0`. For a non-self-dual E the dual Koszul sequence must use E∨.

On `P^{r−1}_k` with `r≥2`, `O(n)` is m-regular precisely when `m+n≥0`. A point sheaf on P¹ is regular for every m. `O(−1)` is not 0-regular and has zero direct image, so its evaluation map cannot generate it. For `F=O(1)`, Quillen's construction has `T₀=k²`, `Z₀=O(−1)`, `T₁=k` and the Euler resolution `0→O(−1)→O²→O(1)→0`. For `π*N`, `T₀=N` and all higher Tᵢ vanish. One Koszul step replaces `O(−1)` by `[O²→O(1)]` of regular coherent sheaves. This verifies why that approximation model is larger than regular vector bundles.

For `r=2` the twisted-pushforward matrix is `[[1,0],[E,1]]`, becoming `(a₀,a₁)`↦`(a₀,2a₀+a₁)` over a field. For `r=1` it is the identity. Thus `Kₙ(P^{r−1}_k)=Kₙ(k)^r` in all integer degrees, with `K₀=ℤʳ` and `K₁=(k×)ʳ`. For Pⁿ the ring presentation is `K_*(X)[z]`/`z^{n+1}`, `z=1−[O(−1)]`, including the exponent `n+1`.

On P¹, `O(1)` has coordinates `(2,−1)`, `O(−2)` has `(−1,2)`, and `O(m)` has `(m+1,−m)`. A class of `rank r` and degree d has `(r+d,−d)`. A rational point is `1−[O(−1)]`. In degree one, restriction to `k(t)` multiplies the two k× coordinates; its kernel is the point-class copy of k× and its image is the constant units. The coherent basis `(π*,∞_*)` corresponds to O and the point class under regular Cartan.

The Bass boundary `∂_T[T]=1` is split by `[T]∪−`. Ordered iteration of k parameters followed by the ordered boundaries gives the identity, with the empty iteration also the identity. Zero-section localization sends `[T]∪x` to x with the same right-linear convention, so `∂_loc=∂_T`. Replacing T by T⁻¹ changes the degree-one boundary to −1; it does not preserve the chosen section. The degree-zero Bass cokernel defines K₋₁ and embeds it as a retract of degree-zero Laurent K. For the dual numbers both NK₁ copies survive; omitting them gives the wrong four-term decomposition. Affine `Nilₙ=NKₙ₊₁` uses the ring theorem's indexing.

For a blowup along a Cartier divisor, `d=1`, `X′=X` and there are no exceptional summands. For a codimension-two point on a regular surface, the extra summand is `i′_*O_E(−1)=O(E)−1`. Its untwisted counterpart is `1−O(−E)`, and both restrict to zero off E. The Cartier self-intersection triangle has E in degrees −1,0 after derived restriction, fixing the shift by `[1]`. On a rank-d projective bundle the first d vanishing twisted pushforwards force the object to vanish; for `d=1` this is the identity assertion. For `d=2` the Waldhausen filtration leaves `K(X)×K(Y)` and no final remainder.

Consequently `K₀(Bl₀A²_k)=ℤ²`, `K₁(Bl₀A²_k)=k×⊕k×` and `K₀(Bl_xP²_k)=ℤ⁴` for rational x. On the last surface this agrees with `rank ℤ`, Picard ℤ² and zero-cycle degree ℤ. Every exceptional summand vanishes on the complement, so a blowup at a closed special-fibre point of a regular arithmetic surface preserves the rational image of K₂ in the generic-fibre K₂. The comparison of Bass and Frobenius spectra must identify their structure maps as well as all their groups.

### Dependencies

Layers 1–4; GeneralAlgebraicKTheory Layers 5–6 and the independent ring Bass theorem in §10.5; SchemeAndStackFoundations §§0.3, 2.6 and 5.4 for relative Proj, relative Serre vanishing and projective geometry; AlgebraicModuliForArithmeticGeometry §1.3 for the flag construction over that geometry; AlgebraicVectorBundles for exterior powers; StableReduction Layer 4 for Rees blowups. The K-theoretic exceptional and Koszul arguments are here. The excess-intersection theorem in Layer 7 is not used to prove the decomposition.

## Layer 6: Products, λ-operations and Adams weights

### 6.1 Tensor, external and relative products

Use qcqs schemes and closed supports with quasi-compact complements. G-variables require Noetherian schemes, including the relevant fibre product. The products in this subsection add K-degrees and carry all the symmetry signs of spectra.

Derived tensor on flat perfect models gives connective pairings and their nonconnective extensions `𝕂∧𝕂` and `𝕂∧G` into intersected supports, in all integer degrees nonconnectively. Establish the natural transformations for enlargement of support and identify the unrestricted pairings of Layer 2. ([TT90, 3.15, pairings (3.15.4) and (3.15.5) (printed p. 318)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 3.15 (printed p. 319)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §2.4, tensor models; §3.1, supports; GeneralAlgebraicKTheory §§7.2–7.7, coherent pairings.

Expose the following interface:

- The pairing `𝕂(X on Y) ∧ 𝕂(X on Z) → 𝕂(X on Y ∩ Z)`.
- The bilinear product `K^Y_m(X) ⊗ K^Z_n(X) → K^{Y∩Z}_{m+n}(X)`.
- Forgetting supports commutes with the products.
- For `Y = Z = X` the product is that of Layer 2.
- On `π_0` the product of `[E]` and `[F]` is `[E ⊗^L F]`.
- The pairing `𝕂(X on Y) ∧ G(X on Z) → G(X on Y ∩ Z)`, X noetherian.

**Checks.**

- Disjoint supports give zero products.
- The x- and y-divisor Koszul classes on A² multiply to the origin class.
- On A¹ with origin support, the generator has square zero because `k⊗ᴸk` has two opposite Euler terms; the supported ring need not have a unit.
- Full support recovers Layer 2.
- A proper clopen component is a different case: its supported ring does have the component's unit.

For qcqs S-schemes X,Z, external derived pullback and tensor gives `𝕂(X on Y)∧𝕂(Z on W)→𝕂(X×_SZ on Y×_SW)`; no flatness of `X→S` is needed for perfect K. For `𝕂(X)∧G(Z)→G(X×_SZ)`, require X flat over S and both Z and the product Noetherian, so projection to Z has coherent flat pullback. Expose associativity and pullback naturality; derived diagonal pullback gives the internal K-product. ([TT90, 3.15 (printed p. 319)](https://gwern.net/doc/math/1990-thomason.pdf); [Soulé, Théorème 7 v) (p. 533)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §2.2, pullback; the supported tensor pairing above; GeneralAlgebraicKTheory §§7.2–7.7, external coherence.

Expose the following interface:

- ⊠: `𝕂(X on Y) ∧ 𝕂(Z on W) → 𝕂(X ×_S Z on Y ×_S W)`.
- `(x ⊠ y) ⊠ z = x ⊠ (y ⊠ z)` under the associativity isomorphism of fibre products.
- `Δ^*(x ⊠ y) = x·y`.
- `(f × g)^*(x ⊠ y) = f^*x ⊠ g^*y` for maps of S-schemes.
- `[O_X] ⊠ y = pr_2^*y`.
- `𝕂(X) ∧ G(Z) → G(X ×_S Z)` for X flat over S and noetherian Z and `X ×_S Z`.

**Checks.**

- Taking `X=Z=S` gives the product on S, and `[O_X]⊠[O_Z]` is the unit on the product scheme.
- The external product of the two P¹ hyperplane classes is the point class on `P¹×P¹`.
- Derived diagonal pullback of an external product is the internal tensor product.
- With `S=Spec` ℤ and `X=Z=Spec` 𝔽₂, neither factor is flat over S, but the two structure-sheaf classes still have external perfect K-product 1 on `Spec 𝔽₂`. This case is outside the stated coherent external-pairing hypothesis.

For qcqs f:`X′→X` define `𝕂(f)=fib(f*:𝕂(X)→𝕂(X′))`. The comparison from the fibre of the connective map agrees on all groups in degrees n≥0. It is a `𝕂(X)`-module with its right-linear long exact sequence. For a quasi-compact open immersion it is supported K of the closed complement; for a closed immersion it is relative K of the ringed pair, a different construction from supported K. ([Weibel, Relative K-groups IV.1.11 (PDF p. 275)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, 3.15 (printed p. 319)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §2.1, nonconnective K; §3.3, supported localization; StableHomotopyKTheory §§5.7–5.8 and 5.11, derived fibres and the smash pairing; the module pairing above.

Expose the following interface:

- `𝕂(f) = hofib(f^*: 𝕂(X) → 𝕂(X'))`, with `K_n(f)=π_n𝕂(f)` for n∈ℤ.
- The long exact sequence ⋯ → `K_{n+1}(X') → K_n(f) → K_n(X) → K_n(X')` → ⋯.
- `K_*(f)` is a graded `K_*(X)`-module and the long exact sequence is `K_*(X)`-linear.
- For an open immersion j: `U → X` with closed complement Y, `𝕂(j) ≃ 𝕂(X on Y)` as `𝕂(X)`-modules (nonconnective).
- A commutative square of schemes induces a map of relative K-theories, functorially.

**Checks.**

- The fibre for an identity map is zero.
- For an open immersion it is supported K and has the same connecting map.
- For the generic point of a DVR its zeroth group is ℤ and the connecting map is valuation.
- For `Spec ℚ→Spec ℤ`, the map on absolute K₀ is an isomorphism but the fibre K₀ is `⊕_pℤ`. A cokernel definition would give the wrong answer.

Pullback preserves the supported tensor product and unit, commutes with enlargement and external products, and satisfies the supported proper projection formula whenever the transfer of Layer 2 exists. Give the target support `f(W)∩Y` and the coherent variant explicitly. ([TT90, 3.15 (printed p. 319)](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, Proposition 3.17 (printed p. 320)](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §§2.2–2.4, pullback, transfer and projection formula; the pairings above.

The tensor pairings make `⊕_{n∈ℤ}Kₙ(X)` a unital graded-commutative ring, `xy=(−1)^{mn}yx`. Supported groups are possibly nonunital graded rings and `K_*(X)`-modules; G is a K-module over Noetherian X. These are the actual degree-adding tensor products. ([TT90, 3.15 (printed p. 319)](https://gwern.net/doc/math/1990-thomason.pdf); [Weibel, Theorem IV.1.10 (PDF p. 274)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the coherent symmetric pairings above; StableHomotopyKTheory §5.11, smash symmetry and suspension signs.

Compare the π₀ tensor product with the finite-projective K₀ ring and the `K₀×K₁` product with `id_P⊗α`. On affine rings compare the `K₁×K₁` product with Loday's product in K₂, retaining the ordered unit notation. ([Weibel, Theorem IV.1.10 (PDF p. 274)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Riou, Remark 3.2.2 (p. 13)](https://arxiv.org/pdf/0907.2710)).

*Needs:* §2.5, affine comparison; GeneralAlgebraicKTheory §§3.14 and 7.6, low-degree product comparison.

### 6.2 Nonunital λ-algebras and weighted filtrations

Construct the special λ-ring foundations below before the nonunital scheme and support comparisons. For a general augmented ring specify a λ-section whenever a weight-zero lift is used.

#### 6.2.1 Pre-λ-rings, morphisms and ideals

For a commutative ring R define a pre-λ structure by operations `λⁿ : R → R`, with `λ⁰(x)=1`, `λ¹(x)=x` and `λⁿ(x+y)=Σ_(i+j=n) λⁱ(x)λʲ(y)`. Equivalently the total operation is an additive-to-multiplicative homomorphism `λ_t : R → 1+tR[[t]]` with linear coefficient x. Define a pre-λ morphism as a ring homomorphism commuting with all coefficients, a λ-ideal as an ideal stable under positive λ-operations, and a line element by `λ_t(l)=1+lt`. A line element need not be invertible. The API includes identity, composition and extensionality of morphisms; equivalence of total and coefficient laws; the zero formula, the virtual-negative formula, kernel λ-ideals, induced quotient operations, λ-subrings and their inclusions, and uniqueness of quotient and restricted structures. Ideal stability begins at `n=1`. Use Mathlib's BinomialRing for the binomial structure and its pointwise form on locally constant integer functions. Construct the line-monomial structure on MonoidAlgebra ℤ M for a commutative multiplicative monoid M, characterized by `λ_t([m])=1+[m]t`; its API includes monoid-map naturality, basis-monomial values and uniqueness. (Weibel II.4.1–4.1.1, printed p.90, and Exercises 4.1, 4.4, pp.101–102.)

*Needs:* Mathlib power series, `MonoidAlgebra` and `BinomialRing`; the exact K₀ conventions in the supplier contracts.

**Checks.**

- In binomial ℤ, `λ²(2)=1` and `λ²(1)=0`; λ² is not additive, and `(2)` is not a λ-ideal.
- The sum-law structure `λ_t(m)=(1+t+t²)^m` on ℤ satisfies the pre-λ axioms but has `λ²(1)=1`. The identity from binomial ℤ to this structure is not a λ-morphism.
- The zero and whole ideals give quotients R and 0; quotienting binomial ℤ by `(2)` cannot preserve λ², since it would identify `λ²(2)=1` with `λ²(0)=0`.
- Zero is a line element and is not a unit in a nonzero ring. In the line structure on `ℤ[u,u⁻¹]`, `λ²(u+u⁻¹)=1`; the integer-polynomial ring `ℤ[u]` has that line structure even though it is not a binomial ring.
- Locally constant operations on two points are componentwise, and the empty space gives the zero ring. The trivial monoid gives binomial ℤ.

#### 6.2.2 Universal identities, specialness and Newton operations

Construct the nth universal product polynomial over ℤ from the elementary symmetric function of the product alphabet, and the universal iteration polynomial for indices n,m from the alphabet of products of m distinct variables. Their inputs are the elementary symmetric functions of the original alphabets. Prove stability on adjoining unused variables, symmetry, weighted degrees, integrality, uniqueness and evaluation under ring maps. Define specialness by the resulting product and iteration identities together with `λⁿ(1)=0` for `n≥2`. The API includes transport, λ-subrings and quotient λ-rings, product and inverse-limit structures, and the integral identity principle: an identity in finitely many iterated λ-operations follows from its value on independent formal line elements. No factorial is inverted. (Weibel II.4.3–4.3.2, pp.92–93.)

*Needs:* §6.2.1, pre-λ structures; Mathlib symmetric polynomial theory.

Define the nth Adams operation, `n≥1`, by the integral Newton polynomial: `ψ¹(x)=x`, `ψ²(x)=x²−2λ²(x)` and `ψ³(x)=x³−3xλ²(x)+3λ³(x)`. Give the full recurrence with final term `(−1)^(n−1)nλⁿ(x)`, its generating-series comparison with `−t(λ_(−t))'`/`λ_(−t)`, additivity and naturality. In a special λ-ring prove multiplicativity, preservation of the unit, `ψⁿψᵐ=ψ^(nm)`, commutation with λ, and `ψᵖ(x)`≡xᵖ mod p for a prime p. For a line element l, `ψⁿ(l)=lⁿ`; binomial Adams operations are the identity. Define ψ⁰ only with a specified augmentation and section. (Weibel II.4, pp.93–94, and Exercises 4.6–4.7, p.102.)

*Needs:* the universal identities above; §6.2.1, total series.

**Checks.**

- The second product polynomial is `a₁²b₂+a₂b₁²−2a₂b₂`; on two rank-two classes it gives 6, the exterior-square rank of a rank-four tensor product.
- The second iteration polynomial is `a₁a₃−a₄`; at `(4,6,4,1)` it gives 15, the exterior-square rank of the rank-six exterior square. It concerns `λ²(λ²(x))`.
- The pre-λ structure `(1+t+t²)^m` fails the special unit axiom. Reduction of the integral product polynomials modulo two remains defined and must not require division by two.
- Binomial `ψ²(−1)=−1`, whereas a line u has `ψ²(u)=u²`. Thus Adams operations cannot be defined as power maps on arbitrary elements.
- The identity `ψ²(x)−x²=−2λ²(x)` witnesses the prime congruence integrally. At `n=1` the Newton operation and both special identities reduce to identity.

#### 6.2.3 Exterior operations on projective K₀

For every commutative ring A use the supplied finite-projective K₀ and exterior powers to define the total exterior operation : `K₀(A) → 1+tK₀(A)[[t]]` by `λ_t([P])=Σ_j[ΛʲP]tʲ`. The ordered exterior-sum decomposition makes it a homomorphism; set the exterior coefficient operation n to its nth coefficient. The API includes values on projective generators, zero and unit, convolution, virtual negatives, arbitrary scalar extension, affine sheafification and the pointwise binomial rank formula. The operations are set maps, and their induced pre-λ structure uses the existing K₀ tensor multiplication. For virtual classes, use the formal inverse `λ_t([P]−[Q])=λ_t([P])`/`λ_t([Q])`, with its coefficient recurrence; for `m≥1`, `λⁿ(−m·1)=(−1)^n` binom(`m+n−1`,n). (Weibel II.4.1 and Example 4.1.2, p.90; Exercise 4.1, p.101.)

*Needs:* §6.2.1, pre-λ structures; `TauCeti.ExactK0`; AlgebraicVectorBundles L0C, exterior sums.

For a short exact sequence of finite locally free modules define the exterior-power extension filtration n by `FⁱΛⁿP=im(ΛⁱP'⊗Λ^(n−i)P → ΛⁿP)`, `0≤i≤n`, and `F^(n+1)=0`. Prove decreasingness, `F⁰=ΛⁿP`, the canonical graded-piece isomorphisms `grⁱ≅ΛⁱP'⊗Λ^(n−i)P''`, naturality, base change and the ordered split comparison. This canonical filtration also applies equivariantly without an equivariant splitting and makes exterior operations respect the exact representation relations of §6.3. The underlying exterior functors and their sum comparison are AlgebraicVectorBundles L0C's. (Serre.1968 §3.7, p.51; Weibel II.4.1.2, p.90.)

*Needs:* AlgebraicVectorBundles L0C, exterior functors; Mathlib exact sequences and tensor products.

**Checks.**

- `λ⁰(0)=1`, positive λ of zero vanishes, and `λ²(2·1)=1` although the sum of the two individual λ² values is zero.
- `λ_t(−1)=1−t+t²−t³`+…; omitting the inverse-series rule gives the wrong signs already in degrees two and three.
- A line L gives `1+[L]t`; actual rank-n projectives have zero exterior powers above their rank fibres, including on disconnected spectra.
- For `Ae₁⊂A²` and `n=2`, `F⁰=F¹=A(e₁∧e₂)` and `F²=0`. Changing a complement by e₂↦`e₂+ae₁` leaves the filtration fixed.
- With both endpoints of rank two, the exterior-square graded ranks are 1,4,1. For `P'=0`, all positive filtration terms vanish; `n=0` has only the degree-zero piece A.

Section 6.3.3 proves specialness of projective K₀ by integral representation identities and associated projectives. This precedes use of specialness in the higher-operation construction and does not assume the scheme splitting theorem of §6.6.

#### 6.2.4 Rank augmentation, γ-filtration and its first quotient

For an augmented special λ-ring ε:`R→H` with binomial H define the nth γ-operation by `γ_t(x)=λ_(t/(1−t))(x)` and the nth γ-filtration ideal as the ideal generated by products `Π_i γ^(k_i)(x_i)`, with `x_i∈ker` ε, each `k_i≥1` and `Σ_i k_i≥n`. The empty product is allowed, so `F⁰=R` and `F¹=ker` ε. Its API includes the inverse substitution `t/(1+t)`, constant and linear coefficients, sum convolution, naturality, `γⁿ(x)=Σ_(j=1)^n binom(n−1,j−1)λʲ(x)` for `n≥1`, antitonicity, multiplicativity, functoriality and the associated γ-graded group `n=Fⁿ/F^(n+1)`. A λ-section of ε supplies the H-action and a weight-zero lift. (Weibel II.4, pp.94–96.)

*Needs:* §§6.2.1–6.2.2, augmented special λ-rings and universal identities.

For `H(A)=LocallyConstant(Spec A,ℤ)` use the geometric rank of SchemeAndStackFoundations §5.7 through the affine comparison. Construct the rank section using the clopen rank fibres and their idempotent projectives, extended additively to integer values. Prove it is a λ-section, independent of a clopen presentation and compatible with scalar extension. Define reduced K₀ as the rank kernel. With the supplied determinant to the additive Picard group, prove the rank-and-determinant kernel formula: F² is the simultaneous kernel of rank and determinant. Obtain `gr⁰≅H(A)` and `gr¹≅Pic(A)`, with inverse L↦`[L]−1`, and prove scalar-extension compatibility. On the first reduced quotient `λᵏ(x)`≡`(−1)^(k−1)x` and `ψᵏ(x)`≡kx. The weighted higher-graded extension is the target below. (Weibel II.2.6–2.6.2, pp.73–74; II.4.7–4.7.1, p.96.)

*Needs:* the γ-filtration above; §6.2.3, exterior K₀; SchemeAndStackFoundations §5.7, rank and determinant; §2.5, affine comparison.

**Checks.**

- `γ_t(1)=1+t+t²`+… and `γ_t(−1)=1−t`, distinguishing γ from λ already in degree two.
- For a line l, `γᵏ(l−1)=0` for `k≥2`. In `ℤ[u,u⁻¹]` with u a line, `Fⁿ=(u−1)ⁿ`.
- In `ℤ[C₂]`, writing σ for its order-two line, `Fⁿ=2^(n−1)ℤ(σ−1)` for `n≥1`; this filtration never vanishes.
- On `Spec(k×k)`, the rank section of `(1,2)` uses different ranks on the two components; on the empty spectrum H and K₀ are zero. Over a field the positive γ-filtration vanishes.
- A line class minus one has rank zero and determinant L; `[A]` has trivial determinant but rank one and is excluded from F². On a Dedekind domain with a nontrivial ideal class, that class survives in gr¹.

#### 6.2.5 Nonunital algebras and their induced filtration

Define a nonunital λ-algebra I over a special λ-ring R by requiring its unitization `R⊕I`, with product `(a,x)(b,y)=(ab,ay+bx+xy)`, to be a special λ-ring with `λ^k(a,x)=(λ^ka,Σ_{i=0}^{k−1}λⁱ(a)λ^{k−i}(x))`. In the higher-degree λ-model `I²=0`; this auxiliary product is distinct from the degree-adding K-product. ([Soulé, Proposition 4 and its explanation (p. 512)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, §1.4 (p. 492)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §§6.2.1–6.2.2, special λ-identities; Mathlib `Unitization`.

Expose the following interface:

- Non-unital λ-algebras over a special λ-ring `K_0`: operations `λ^k` on I `(k ≥ 1)` and a special λ-ring structure on `K_0 ⊕ I` with the displayed operations.
- The special λ-ring `K_0 ⊕ I` (Mathlib's Unitization `K_0` I).
- `λ^k(a + x) = λ^k(a) + Σ_{i=0}^{k−1}` `λ^i(a)λ^{k−i}(x)` in `K_0 ⊕ I`, for `k ≥ 1`.
- I, the kernel of the first projection `K_0 ⊕ I → K_0`, is a λ-ideal.
- An augmentation `ε_0`: `K_0 → H` induces the zero-on-I augmentation `ε(a, x) = ε_0(a)`. More generally carry a specified compatible nonunital rank map `ρ:I→H` for which `ε(a,x)=ε_0(a)+ρ(x)` is a λ-augmentation.
- If `I·I = 0`: `λ^k(x + y) = λ^k(x) + λ^k(y)` and `ψ^k(x) = (−1)^{k−1}kλ^k(x)` for x, `y ∈ I` and `k ≥ 1`.
- A λ-ideal J of `K_0` with the restricted operations: `(a, x)` ↦ `(a, a + x)` identifies `K_0⊕J` with the λ-subring `{(a, c) : c − a ∈ J}` of `K_0 × K_0` (the λ-subring comparison of §6.2.1).
- Morphisms: `K_0`-linear multiplicative maps commuting with every `λ^k`, `k ≥ 1`.

**Checks.**

- For the square-zero line `ε=u−1` in `ℤ[u±¹]`/`(u−1)²`, `λᵏε=(−1)^{k−1}ε` and `ψᵏε=kε`.
- Zero I recovers the base λ-ring.
- If I is a λ-ideal of R, addition `R⊕I→R` respects λ-operations.
- On a nonzero torsion-free square-zero I and `x≠0`, the proposed `λᵏx=x` would give `ψ²ψ²x=4x` but `ψ⁴x=−4x`. It fails specialness and detects the missing alternating sign.

For a specified λ-augmentation ε on `R⊕I` extending `ε_0`, define `F^n_γI=I∩F^n_γ(R⊕I)`. Then `F⁰I=I`, `F¹I=ker(ε|I)`, the filtration decreases, and `FⁱR·FʲI⊂Fⁱ⁺ʲI`. The formula `F⁰I=F¹I=I` and the square-zero generator formula below require `ε|I=0`; they apply to positive-degree K-groups. For supported K₀ use the rank augmentation `ε(a,x)=a+rank(x)` on `ℤ⊕K₀^Y(X)`, valued in locally constant integers on X, so `F¹K₀^Y=ker(rank|K₀^Y)`. For n≥1 and square-zero I with zero augmentation give its generators `bγʲ(x)` and `aγʲ(x)`, with j≥1 and coefficient weight plus j at least n. The separate endpoint is `F⁰I=I`. Prove compatibility with degree decompositions and the quotient augmentation-ring action on gr. ([Soulé, §1.5 (p. 493)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Weibel, IV.5, The γ-filtration (PDF p. 324)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the unitization above; §6.2.4, weighted γ-generators.

Expose the following interface:

- For the specified λ-augmentation ε, `F^n_γI = I ∩ F^n_γ(K_0 ⊕ I)`, a `K_0`-submodule of I, with `F¹I=ker(ε|I)`.
- If `ε|I=0`, then `F^0_γI = F^1_γI = I`.
- `F^{n+1}_γI ⊆ F^n_γI`.
- `a ∈ F^i_γK_0` and `x ∈ F^j_γI` give `a·x ∈ F^{i+j}_γI`.
- For `n≥1`, if `I·I = 0` and `ε|I=0`, `F^n_γI` is the subgroup generated by `b·γ^j(x)` `(b ∈ K_0, j ≥ n)` and `a·γ^j(x)` `(a ∈ F^i_γK_0, i, j ≥ 1, i + j ≥ n)`.
- Augmentation-preserving morphisms of non-unital λ-algebras over `K_0` preserve `F^n_γ`.
- `gr^n_γI = F^n_γI`/`F^{n+1}_γI`.

**Checks.**

- For the weight-one square-zero line over ℤ, `γ_t(mx)=1+mxt`, so `F¹=I` and `F²=0`.
- All filtrations on zero I are zero. For full support on `Spec k`, `I=K₀(k)=ℤ` and `ε(a,x)=a+x` gives `F¹I=0`; the zero-on-I augmentation would instead give `F¹I=ℤ`.
- In `R=ℤ[u,u⁻¹]/(u−1)⁴`, with u a line, let `x=(u−1)³` and `J=ℤx`. Then `γ_t(x)=1+x(t−3t²+2t³)`. The unitization filtration gives `F³J=2J`, whereas `J∩F³R=J`; these filtrations need not agree integrally.
- At `n=0`, zero I has `F⁰I=0`. The ambient `γ⁰(0)=1` belongs to the base summand and is not a nonunital generator.
- Square-zero does not imply weight one: in `ℤ[ε,δ]`/`(ε²,δ²)`, `η=εδ` satisfies `γ_tη=1+η(t−t²)`. Hence `η=−γ²η` and `F²(ℤη)=ℤη`.

In every augmented special λ-ring, for `n≥1` and `k≥1`, `ψ^k` acts on `gr^n_γ` by kⁿ, `λ^k` by `(−1)^{k−1}k^{n−1}`, and γⁿ by `(−1)^{n−1}(n−1)`!. Prove the universal weighted-polynomial remainder for `ψ^kγⁱ`, including the first-graded determinant comparison of §6.2.4; include nonunital modules. ([Weibel, Proposition II.4.9 (PDF p. 105)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé, §1.5 (p. 493)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §6.2.2, Newton identities; §6.2.4, weighted filtration; the nonunital filtration above.

For a ψ-stable subgroup J with `J=J_a` and `J_{N+1}⊗ℚ=0` in its induced γ-filtration, diagonalize `ψ^k` for `k≥2`: `J_ℚ=⊕_{i=a}^N J^{(i)}`, independent of k, with `ψˡ=lⁱ` on weight i. Construct the Lagrange projectors, identify the filtration with weights `≥i`, and prove products add weights. The augmentation is split by a chosen λ-section, as it is for the scheme rank augmentation; without that section no canonical weight-zero lift is included. ([Weibel, Theorem II.4.10 (PDF p. 106)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proof of Theorem IV.5.11 (PDF p. 324)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [GS99, Proof of Proposition 8 (p. 48)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf)).

*Needs:* the scalar graded action above; Mathlib rational linear algebra; §6.2.4, the chosen rank section.

### 6.3 Stable and exact representation rings

Construct the finite algebraic representation rings and their integral character and specialness comparisons in §§6.3.1–6.3.3, then their inverse limit and the exact representation ring of an arbitrary abstract group. A representation on finite projectives is not required to be semisimple.

*Needs:* §§6.3.1–6.3.4, the finite, stable and abstract-group representation rings.

#### 6.3.1 Integral exact representation groups and characters

Use ReductiveGroups Layers 0–1 and 4 for the affine group-scheme/comodule dictionary, tensor products and diagonalizable gradings, and Layer 9 for split integral group schemes. For a flat coalgebra C over a Dedekind domain A, define the underlying-projective subcategory by finite projectivity of the underlying A-module, and the underlying-finite subcategory by finite generation. Give these full comodule subcategories the underlying-module exact structures and form the projective representation Grothendieck group and the coherent representation Grothendieck group using the supplied exact Grothendieck group. Their API includes generators, exact additivity, inclusion, corestriction, restriction and generic scalar extension. When C is the coordinate Hopf algebra of a group scheme, tensor is biexact and ordinary duality is exact contravariantly on the underlying-projective subcategory. Finite-projective underlying modules are not projective objects of the comodule category. Over a PID they are finite free. (Serre.1968 §§1.2–1.5 and 2.1–2.3, pp.38–42.)

*Needs:* ReductiveGroups Layers 0–1 and 4, comodules and gradings; ReductiveGroups §§9B and 9B.1, split integral groups; `TauCeti.ExactK0`.

Prove the finite-subcomodule and finite-projective-cover theorems in this Dedekind-base scope: every finite underlying comodule has a resolution `0→P₁→P₀→E→0` with both Pᵢ finite projective over A. Its Euler class defines the representation Euler map, independent of the resolution and exact additive, inverse to inclusion on K₀ and G₀. The construction uses underlying flatness and torsion-freeness over A, not categorical projectivity or a split representation sequence. (Serre.1968 Propositions 2–4 and the corollary to Proposition 3, pp.40–42.)

*Needs:* the underlying exact categories above; finite-projective module theory over a Dedekind domain.

On the coherent representation Grothendieck group use the ring structure and duality transported through the representation Euler map, equivalently the operations of derived tensor and derived duality over A. These use finite-projective resolutions; underived tensor and ordinary duality on the underlying-finite subcategory do not define these Grothendieck-group operations.

*Needs:* the exact representation categories and Euler inverse above; §6.2.3, exterior filtration; ReductiveGroups Layer 1, tensor and duality.

For a split torus with character lattice X over a Dedekind domain A, define the character of a representation E on a finite projective A-module by `ch(E)=Σ_χ [E_χ]e^χ` in `K₀(A)[X]`, viewing X multiplicatively for the group ring. Each weight module is finite projective. Prove exact additivity, tensor convolution, exterior-power compatibility and the dual formula `ch(E∨)=Σ_χ [E_χ∨]e^(−χ)`. Placing a finite projective module P in weight χ defines the inverse on `[P]e^χ`, giving an isomorphism from the exact representation ring to `K₀(A)[X]`. For the coherent representation group use the Euler identification with the projective representation group; residue comparison is derived scalar extension through finite-projective resolutions, not ordinary tensor on torsion modules. The projective weight decomposition commutes with scalar extension, including to generic and residue fields, and its coefficients transform by the induced map on K₀. Over fields or PIDs, rank identifies K₀(A) with ℤ and specializes this to the rank character in `ℤ[X]`. (Serre.1968 Proposition 7 and its corollary, pp.47–48.)

*Needs:* the exact categories and Euler comparison above; ReductiveGroups Layer 4, weight grading; §6.2.3, exterior filtration.

For a split connected reductive group over a field, pass from ReductiveGroups §§10A–10B's formal characters to the exact representation Grothendieck ring and prove the ring isomorphism onto `ℤ[X]^W`. Use the supplied absolutely simple classification, multiplicity-one highest weight and triangularity to establish this Grothendieck-ring comparison. No semisimplicity is required, and simple characters in positive characteristic are not identified with Weyl characters. (Serre.1968 Lemmas 5–6 and Theorem 4, pp.49–50.)

*Needs:* the exact representation groups above; ReductiveGroups §§10A–10B, field characters and highest-weight classification.

For split reductive groups over a PID A, prove the generic-fibre isomorphism and the residue decomposition isomorphism on Grothendieck groups. Construct residue reduction by the two-term Euler resolution, prove lattice independence, and prove the generic localization sequence with the direct sum of residue images. Compare generic and residue characters in the same integral `ℤ[X]^W`, and retain tensor and exterior compatibility. These are isomorphisms of representation Grothendieck rings, not equivalences of representation categories. (Serre.1968 Theorems 1–3, pp.43–45, and Theorem 5, p.51.)

*Needs:* the field character isomorphism and Euler comparison above; ReductiveGroups §§9B, 9B.1 and 10B, split integral groups and Weyl lattices.

**Checks.**

- For the trivial Hopf algebra the underlying-projective category and its exact K₀ recover the supplied ring K₀. A trivial torsion module ℤ/p has Euler class `[ℤ]−[ℤ]=0`, whereas naive residue tensor would produce the nonzero class `[𝔽_p]`.
- For the trivial group over `A=ℤ[√−5]` and `I=(2,1+√−5)`, `[A/I]=[A]−[I]` is nonzero in G₀(A). Ordinary dual sends A/I to zero, whereas derived dual sends its Euler class to `[A]−[I∨]≠0`.
- A nonsplit extension of rational representations in characteristic p can have a finite free underlying vector space. Its exact relation is required even though its representation sequence does not split.
- Over 𝔽₂, the weight-zero and weight-one representations of `𝔾_m` have identical characters on the group of rational points but distinct formal characters. A sum of p identical weights in characteristic p has coefficient p in ℤ, not zero.
- The free weight line χ gives e^χ; the trivial torus gives K₀(A), specializing to ℤ for a PID. For `A=ℤ[√−5]` and `I=(2,1+√−5)`, the weight-zero virtual class `[I]−[A]` remains nonzero in the character target, whereas its rank character is 1−1=0.
- For the two free weight lines x₁,x₂, the determinant character is x₁x₂ and the dual character is x₁⁻¹+x₂⁻¹. For a nonfree weight line I, duality also sends its coefficient [I] to [I∨].
- For SL₂ over 𝔽₂, L(2) has character t²+t⁻² and dimension 2; ∇(2) has character t²+1+t⁻² and dimension 3. The exact-ring comparison preserves both characters without identifying these representations.
- Lattices A and pA in a trivial one-dimensional fraction-field representation give the same residue class. A generic simple can reduce to a nonsimple representation; the decomposition is a Grothendieck-group statement.
- Over a general Dedekind domain the kernel of a finite free cover need only be finite projective. The integral comparison must retain this case. Nonsplit reductive groups are outside the split character-isomorphism hypothesis.

#### 6.3.2 Finite general linear representation rings

For every finite tuple `(n₁,…,n_s)`, form the representation ring over ℤ of `Π_i` `GL_(n_i)` using §6.3.1 and identify it by formal character with `ℤ[x_(i,j)^±1]^Π_i` `S_(n_i)`. For one factor this is `ℤ[λ¹V,…,λⁿV,(λⁿV)⁻¹]`. Give the general linear representation ring and its product-group version the exterior pre-λ structure from §6.2.3's canonical exact-sequence filtration. Prove standard, exterior, determinant and dual character formulas, base-change compatibility, and restriction along `diag(g,1)`. The coefficient Hopf algebras, their finite products and scalar-extension comparisons use the supplied group schemes; the additional targets identify their generic entries and inverse determinants under torus restriction and commute those restrictions with base change. (Serre.1968 §§3.7–3.8, pp.51–52; Soulé §1.1, p.490.)

*Needs:* §6.3.1, exact character comparisons; §6.2.3, exterior filtration; ReductiveGroups §9B, integral group schemes.

**Checks.**

- GL₀ and the empty product both give ℤ with trivial character lattice.
- For GL₂, the determinant and its inverse have characters x₁x₂ and `(x₁x₂)⁻¹`; polynomial characters without inverse determinants would omit a required representation.
- The tuple `(1,1)` gives two independent invertible variables. Its restrictions to the factors distinguish them.
- The algebraic representations of `𝔾_m` over ℤ are weight-graded; they cannot be replaced by arbitrary representations of the two-element abstract group `GL₁(ℤ)`.

#### 6.3.3 Associated projectives and specialness

For finite projectives Pᵢ over any commutative R, work on their finitely many clopen rank strata. Define the associated projective module V(P) for an integral algebraic representation V of the corresponding product of general linear groups by applying V to the principal-open trivialization cocycles and using SchemeAndStackFoundations §1.1’s effective quasicoherent descent and AlgebraicVectorBundles L0B’s affine finite-projective comparison. Its API includes independence of trivializations and refinements, standard factors, trivial representations, sum, tensor, dual, exterior powers, exact-sequence additivity, isomorphism invariance and arbitrary scalar-extension naturality. Exactness is tested on underlying finite free modules locally; no equivariant splitting is assumed. (Weibel II.4.1.2, p.90; Serre.1968 §3.7, p.51.)

*Needs:* §6.3.2, integral representations; SchemeAndStackFoundations §1.1, effective descent; AlgebraicVectorBundles L0B, affine projectives.

Construct the associated-projective K₀ map, the resulting pre-λ map to projective K₀. Prove the universal product and iteration identities in the integral representation ring by restriction to independent torus line monomials and injectivity of formal characters. Apply this map to obtain specialness of projective K₀ for every commutative R, with disconnected and zero rings included. Prove specialness of the finite algebraic representation rings and of the line-monomial monoid ring, and the latter's universal map to the line elements of a special λ-ring. These arguments precede the geometric splitting theorem of §6.6. (Serre.1968 §3.8, p.52; Weibel II.4.3.1–4.3.2, pp.92–93, and Exercise 4.4, pp.101–102.)

*Needs:* the associated projectives above; §§6.2.2–6.2.3, universal polynomials and pre-λ K₀; §6.3.2, character injectivity.

**Checks.**

- The standard i-th representation gives Pᵢ and the trivial line gives R, including on a rank-zero stratum.
- For a nonfree invertible P, the weight-m representation gives `P^(⊗m)`, including negative m. This distinguishes descent from a definition using only free modules.
- On `k×k`, projectives with different ranks on the two components use different general linear factors and glue back to the original projectives.
- For two rank-two standard factors the exterior-square product identity gives `rank 6`; for a rank-four standard factor the iterated exterior square gives `rank 15`. The same identities hold after reduction modulo two without division.

#### 6.3.4 Stable families and abstract-group representations

Take the inverse limit of the representation rings of §§6.3.1–6.3.3 `R_ℤ(GL_N)` along `diag(g,1)`. Standard minus rank is compatible under restriction. Each finite λ-expression τ with `τ(0)=0` gives `(τ(std_N−N))_N`, with duality and componentwise operations. Distinguish algebraic group-scheme representations from representations of the abstract group of points. ([Soulé, §1.1 (p. 490)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, §1.3 (p. 492)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §§6.3.1–6.3.3, finite representation rings and restriction; Mathlib inverse limits.

Expose the following interface:

- `R_ℤ(GL) = lim_N` `R_ℤ(GL_N)` along restriction, as the subring of compatible families in `∏_N R_ℤ(GL_N)`.
- The pre-λ-ring structure of `R_ℤ(GL)`, componentwise.
- The projections `R_ℤ(GL) → R_ℤ(GL_N)`, pre-λ-homomorphisms with `ρ_N ∘ proj_{N+1} = proj_N`.
- Two elements of `R_ℤ(GL)` are equal if all their components are.
- The element `τ_∞ = (τ(id_N − N))_N` for a natural operation τ given as a λ-expression in one variable.
- `proj_N(τ_∞) = τ(id_N − N)`.
- The involution induced by ρ ↦ `ρ^∨` levelwise (§6.3.1’s duality).

**Checks.**

- The Nth component of the stable second Adams class has character `ΣXᵢ²−N`.
- At `N=0` every positive reduced λ-expression evaluates to zero.
- Restriction sends `std_{N+1}−(N+1)` to `std_N−N`, whereas the uncorrected standard family is incompatible.
- The kth stable γ-class has zero component whenever `N<k`.

Finite-rank specialness passes to this inverse limit. Projections are λ-homomorphisms and identities between universal λ-expressions, including `ψ^kψˡ=ψ^{kl}`, hold componentwise on the rank-corrected standard class. This supplies operations at finite rank before any self-map lifting. ([Soulé, §1.1 (p. 490)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Serre.1968, §3.8 (p. 52)](http://www.numdam.org/item/10.1007/BF02684589.pdf); [Riou, 3.3 (p. 13)](https://arxiv.org/pdf/0907.2710)).

*Needs:* the compatible-family ring above; §6.2.2, universal identities.

For an abstract group G and commutative A, use ExactK₀ of A-projective finite representations, not the split representation ring. Tensor and exterior powers give its ring and pre-λ structures, with restriction, scalar extension and rank augmentation. Compare to TauCeti.repRing for fields only when Maschke's splitting hypothesis holds; modular representations remain exact, not split, K₀. ([Weibel, Ex. II.4.2 (PDF p. 109)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Kratzer, §2 (p. 236)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN358147735_0055/LOG_0018.pdf)).

*Needs:* `TauCeti.ExactK0`; §6.2.3, equivariant exterior filtration; §6.3.3, specialness.

Expose the following interface:

- `R_A(G)` as ExactK0 of the exact category of AG-modules finitely generated projective over A.
- The pre-λ-ring structure by exterior powers.
- `ρ^*: R_A(G') → R_A(G)` for ρ: `G → G'`, with id and composition.
- `f_*`: `R_A(G) → R_{A'}(G)` for f: `A → A'`.
- The forgetful λ-homomorphism `R_A(G) → K_0(A)`, a retraction of `R_A(1) = K_0(A) → R_A(G)`.
- For ρ: `G → GL_N(A)`, the pre-λ-homomorphism `R_ℤ(GL_N) → R_A(G)`, σ ↦ `[σ_A ∘ ρ]`.
- For `pA = 0`, `Φ^*: R_A(G) → R_A(G)`, `[P]` ↦ `[A ⊗_{Φ,A} P]`.

**Checks.**

- For the trivial group the result is `K₀(A)` with its supplied λ-structure.
- Over ℂ, the group of order two gives `ℤ[σ]`/`(σ²−1)`, with `λ²(1+σ)=σ`.
- Using only free modules would lose the nontrivial class group of a Dedekind domain already for the trivial group.
- Pulling back the standard N-dimensional representation of `GL_N` has underlying class `[Aᴺ]`; for an arbitrary representation σ, forgetting the action gives `[σ_A]`. Over ℚ with N=2 and trivial G, the standard representation, its determinant and the zero representation have ranks 2, 1 and 0, respectively; the latter two exclude assigning rank N to every pullback.

In characteristic p, `ψ^p` of the standard `GL_N` representation is its Frobenius twist. More generally `ψ^p(x)=Φ*x` on the projective representation ring over every commutative `F_p`-algebra. The Frobenius pullback is scalar extension, not the original representation with unchanged coefficients. ([Weibel, Ex. II.4.2(b) (PDF p. 109)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proof of Corollary IV.5.5.2 (PDF p. 322)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §6.3.2, integral characters; §6.2.2, Adams polynomials.

A representation on projective P, after adding a complement, gives a pointed class BG→BGL(A)⁺ independent of the stabilization. Prove block-triangular additivity for exact sequences and naturality, giving q:`R_A(G)`→[BG,BGL(A)⁺]. A stable representation expression gives a compatible inverse-limit family of finite-rank classes; this is not yet a genuine self-map. ([Weibel, Proposition IV.5.3 (PDF p. 320)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Kratzer, Théorème 3.1 (p. 237)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN358147735_0055/LOG_0018.pdf); [Soulé, §1.2 (p. 491)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* the exact abstract representation group above; GeneralAlgebraicKTheory §3.12, plus/Q; StableHomotopyKTheory §§3.25 and 4.14, plus universality and the plus H-space.

Expose the following interface:

- `q: R_A(G) → [BG, BGL(A)^+]`.
- `q(ρ ⊕ ρ') = q(ρ) + q(ρ')` and q on exact sequences.
- Natural in G (restriction) and in A (extension of scalars).
- `r_A: R_ℤ(GL) → lim_N [BGL_N(A), BGL(A)^+]`, a compatible finite-rank class; a genuine self-map requires the separate Hiller lifting input.
- `r_A((id_N−N)_N)` is the restriction family of the identity of `BGL(A)^+`.

**Checks.**

- For the trivial group the reduced classifying map is zero, while retaining K₀ components makes it identity on `K₀(A)`.
- A ℤ-action by a unit u gives its unit loop in `K₁(A)`.
- Over ℚ the actions by 2 and 3 have the same underlying module but distinct classifying maps.
- Restriction from `GL_{N+1}` to `GL_N` agrees with restriction of the representation class.

### 6.4 Universal higher operations and products

Here A is commutative. The universal lifting assertion is proved before it is used to define genuine operations. The same-degree product supplied by a pointed-space diagonal is separate from Loday’s degree-adding product.

For a connected pointed CW complex T, write `q_T:R_A(π₁T)→[T,BGL(A)⁺]` for the reduced representation classifying map of §6.3.4, composed with T→Bπ₁T. Prove that, for every connected H-space H and natural transformation `η_T:R_A(π₁T)→[T,H]` of group-valued functors, there is a map `f:BGL(A)⁺→H` with `η_T=f_*q_T` for all T, unique up to weak homotopy: two maps are weakly homotopic when their composites with every map from a finite CW complex are homotopic. Evaluating η at `T=BGL_N(A)` on the tautological representation shows that two such maps are homotopic on every `BGL_N(A)`; since every class `q_T(ρ)` factors through some `BGL_N(A)`, η constrains f only through these restrictions. By the uniqueness in the universal property of the plus construction, two such maps are then also homotopic, for `N≥3`, on every `BGL_N(A)⁺`, the plus construction for the normal closure of `E_N(A)`, a perfect subgroup. Since `BGL(A)⁺` is the homotopy colimit of the `BGL_N(A)⁺`, a map from a finite CW complex into it factors up to homotopy through some `BGL_N(A)⁺`; hence two such maps induce the same map `[T,BGL(A)⁺]→[T,H]` for every finite connected CW complex T, in particular on every `K_m(A)`, `m≥1`. The class of f in `[BGL(A)⁺,H]≅[BGL(A),H]` is unique when `lim¹_N[ΣBGL_N(A),H]=0`, by the Milnor sequence `0→lim¹_N[ΣBGL_N(A),H]→[BGL(A),H]→lim_N[BGL_N(A),H]→0` of the exhaustion of BGL(A) by the subcomplexes `BGL_N(A)`; without that vanishing only uniqueness up to weak homotopy is asserted. The obstruction argument for this universal lifting property is a target here: a proof route evaluates η on the tautological representations of GL_N(A), constructs strictly compatible maps along the cofibrations `BGL_N(A)→BGL_{N+1}(A)`, and extends through the plus construction. In the same lifting stage, prove existence of the compatible finite-rank classes associated to each reduced λ-expression in §6.3.4, and that any two of their lifts to `BGL(A)⁺` are weakly homotopic; this is the stabilization and obstruction argument needed before defining the operations. ([Weibel, Example IV.5.3.1 and (5.3.2) (PDF p. 321), Proposition IV.5.7 and its proof (PDF p. 323)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf), for existence and the finite-rank obstruction argument; [Kal80, 4.12, p.289](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0060/LOG_0015.pdf), for the plus construction of `BGL_N(A)` with `N≥3`).

*Needs:* §6.3.4, exact representation classifying maps and stabilization; GeneralAlgebraicKTheory §§3.12–3.14, the plus/Q comparison; StableHomotopyKTheory §§3.10, 3.15, 3.21–3.22 and 3.25, the plus construction, abelianness of connected H-spaces, obstruction theory and extension uniqueness; StableHomotopyKTheory §4.11, the Milnor mapping sequence of a countable exhaustion, whose restriction-fibration argument is applied here to the subcomplexes `BGL_N(A)` of BGL(A).

**Checks.**

- With H=BGL(A)⁺ and η=q, every factor is weakly homotopic to the identity, so over ℚ its value on the unit loop [2] is [2], not zero.
- With η=0 every factor is weakly homotopic to the constant map, sending [2] to zero; with H a point there is exactly one factorization.
- On T a point, q sends every class of K₀(A) to zero; the universal property concerns the reduced classifying map and does not identify K₀(A) with maps from a point to a connected H-space.

Using the universal lifting property and its stabilization argument above, lift each reduced λ-expression to an operation on BGL(A)⁺, well defined up to weak homotopy, and hence on `K_m(A)`, `m≥1`. Extend it to `K₀(A)×[T,BGL(A)⁺]`, for finite connected CW complexes T, by the unitization formula, with the rank part supplied by finite-projective λ-operations. ([Weibel, Definition IV.5.4 (PDF p. 321)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, IV.5, before Theorem 5.5 (PDF p. 322)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé, §1.3 (p. 492)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §6.3.4, representations and stable families; the universal lifting property and obstruction/uniqueness argument above; §6.2.3, finite-projective λ-operations.

Expose the following interface:

- A map `τ_A: BGL(A)^+ → BGL(A)^+`, well defined up to weak homotopy, for a natural operation τ with `τ(0) = 0`.
- `λ^k`: `K_m(A) → K_m(A)`, `m ≥ 1`, and on `K_0(A) × [T, BGL(A)^+]` for finite connected CW complexes T.
- `γ^k` likewise.
- `ψ^k` likewise.
- `f_* ∘ τ_A` and `τ_B ∘ f_*` are weakly homotopic for a ring map f: `A → B`, and τ commutes with maps of spaces `X → X'`.
- On `K_0(A)`, `λ^k` is the exterior-power operation of §6.2.3.

**Checks.**

- The first operation is identity and the zeroth operation on a unitized pair is `(1,0)`.
- On K₁ unit classes, `ψᵏ[u]=k[u]`, multiplicatively uᵏ.
- For the unit 2 over ℚ, taking Λ² of its rank-one automorphism gives the zero bundle, while the actual `λ²[2]=−[2]=[1/2]≠0` in K₁(ℚ); the second Adams operation gives `ψ²[2]=2[2]=[4]`.
- At degree zero the operations agree with exterior powers of projectives.

Prove these operations make `K₀(A)×[T,BGL(A)⁺]`, for every finite connected CW complex T, a special λ-ring with its diagonal-space product. On spheres of positive dimension the internal same-degree product is zero, so `λ^k` is additive and `ψ^k=(−1)^{k−1}kλ^k` on each `K_m(A)`, with Adams composition and K₀-module compatibility. ([Weibel, Theorem IV.5.5 (PDF p. 322)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Corollary IV.5.5.1 (PDF p. 322)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé, §1.4 (p. 492)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* the genuine operations above; §§6.2.2 and 6.3.4, integral identities.

For commutative A and B and a family of λ-ring homomorphisms R_A(G)→R_B(G) natural in G, prove that the induced map BGL(A)⁺→BGL(B)⁺ commutes with λ-operations up to weak homotopy, hence on `K_m` and on `[T,−]` for finite T, by the uniqueness up to weak homotopy in the universal lifting property. ([Weibel, Proposition IV.5.7 and Example IV.5.7.1 (PDF p. 323)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the universal lifting property above; the constructed operations and their representation comparison.

For the actual Loday degree-adding product, Adams operations are multiplicative, so rational weights add. For rational positive-degree inputs and `k≥1`, prove the full formula

`γᵏ(xy)=Σ_{1≤a,b≤k} C_{k,a,b}γᵃ(x)γᵇ(y)`,

where `C_{k,a,b}=(−1)^{a+b−2}Σ_{j=max(a,b)}^k (−1)^{j−1}j binom(k−1,j−1)binom(j−1,a−1)binom(j−1,b−1)`.

Derive it from Adams multiplicativity, the positive-degree Newton formula `λʲ=(−1)^{j−1}ψʲ/j` over ℚ, and the inverse substitution `λʲ=Σ_{a=1}^j (−1)^{j−a}binom(j−1,a−1)γᵃ`. The coefficient `−(k−1)!/((a−1)!(b−1)!)` describes the terms with `a+b=k`; terms with `a+b>k` also contribute. The assertion here is rational, with the displayed integer coefficients. ([Weibel, Theorem IV.5.9 and Corollary IV.5.5.1 (PDF pp.323 and 322)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Formula II.4.5 (PDF p.102)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf).)

*Needs:* the multiplicativity and positive-degree Newton identities above; §6.2.2, integral polynomial identity principle.

**Checks.**

- At `k=1`, `γ¹(xy)=xy`.
- At `k=2`, `γ²(xy)=−xy+2γ²(x)y+2xγ²(y)−2γ²(x)γ²(y)`.
- In `K₃(ℚ(t,u))⊗ℚ`, put `x=[t]`, `y=[u][2]` and `z=xy`. Then `γ²x=0`, `γ²y=−y`, and `γ²z=−3z`. The terms with `a+b=2` alone give `−z`. Successive t- and u-boundaries send z to the non-torsion unit class `[2]`, detecting the difference.

For unit loops, `λ^k[u]=(−1)^{k−1}[u]` and `ψ^k[u]=k[u]`. Products of n units have Adams weight n. For a line bundle `ψ^k[L]=[L^{⊗k}]`. Include `k=1`,2 and characteristic two without replacing additive signs by field characteristic. ([Weibel, Example IV.5.4.1 (PDF p. 321)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Example IV.5.9.1 (PDF p. 324)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the genuine representation operations above; §3.6, unit-loop comparison.

### 6.5 Affine filtration bounds and weights

For commutative A, `F²_γK₁(A)=SK₁(A)`, and determinant gives `K₁=A×⊕F²` with first graded A×. For `m≥2`, `K_m(A)=F²_γK_m(A)`. Compare the filtration with §6.2 and the determinant and units with §3.6. ([Weibel, Proposition IV.5.10 (PDF p. 324)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé, Proposition 1 (p. 500)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §§3.6 and 6.4, determinant and higher operations; §6.2.4, first γ-quotient.

If A is finite over R with finite-dimensional Max R, `γ^k` vanishes on rank-zero K₀ for `k≥dim Max R+1`. For `m≥1` and finite stable `rank r`, `γ^k` vanishes on `K_m` for `k≥m+r`. This bounds the subgroup generated by individual γ-values integrally; equality with the full coefficient γ-filtration is used only rationally unless an additional integral bridge is proved. ([Soulé, Théorème 1 (p. 494)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Weibel, Remark IV.5.10.1 (PDF p. 324)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §6.3.4, finite-rank representations; §6.4, higher operations.

For finite stable `rank r`, rational weights of `K_m` lie in 2,…,`m+r−1` for `m≥2`, and 1,…,r for `m=1`. For arbitrary A use the elementwise filtered-union version. Give Soulé's integral decomposition modulo the finite-exponent Serre classes `𝒮_{m+r−1}` and `𝒮_{r+1}`, respectively, and its denominator constants `w_i`; `w₂=24`. Distinguish simultaneous integral eigenspaces from one-operator rational ones. Here `𝒮_n` consists of groups of bounded exponent whose prime factors are 2 or primes less than n; for `n≥3` such errors disappear after inverting `(n−1)`!. The simultaneous integral weight-i subgroup is the intersection of `ker(ψ^k−kⁱ)` over all `k≥2`. For N large, `w_i=gcd_{k≥2} k^N(kⁱ−1)`; `w_i=2` for odd i, while for even i its prime factors are exactly those with `p−1` dividing i. Use the associated integral combinations of Adams factors to bound the kernel and cokernel of the sum of eigenspaces. ([Weibel, Theorem IV.5.11 (PDF p. 324)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé, Corollaire 1 (p. 498)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* the individual operation bounds above; §6.2.5, rational weight projectors.

For a field, K₀ has weight zero, K₁ weight one, and `K_m`, `m≥2`, has weights 2,…,m rationally and modulo `𝒮_m` integrally. Products of m units lie in weight m. This statement neither identifies the entire top weight with Milnor K nor asserts Beilinson–Soulé vanishing. ([Soulé, Introduction (p. 488)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Weibel, Vanishing Conjecture IV.5.12 (PDF p. 325)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the finite-rank weight bounds above; §6.4, unit operations.

### 6.6 Scheme λ-rings and splitting

For every quasi-compact scheme, exterior powers of the supplied vector bundles give a special λ-ring on ExactK₀(Vect X), augmented by locally constant rank. Glue associated bundles from algebraic GL representations and prove their λ-homomorphism property. No regularity is needed for this vector-bundle K₀ result. ([Weibel, Proposition II.8.8 (PDF p. 161)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [GS99, Lemma 20 (p. 44)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf)).

*Needs:* AlgebraicVectorBundles L0C, exterior powers; §6.3.3, associated-projective specialness; §2.5, strict comparison.

Use the complete flag scheme and universal filtration supplied by the moduli roadmap. Its sub-line tower uses `P_lines(E)=P_quot(E∨)`, whereas Layer 5 uses quotient projectivization. Relate the two tautological conventions and use the universal line quotients in K₀. ([Weibel, Splitting Principle II.8.8.1 (PDF p. 161)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [GS99, 3.3.4 (p. 44)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf)).

*Needs:* AlgebraicModuliForArithmeticGeometry §1.3, flags; §5.3, projective quotient convention.

Expose the following interface:

- `[f^*E] = Σ[L_i]` in `K_0`(Vect Fl(E)).

**Checks.**

- Ranks zero and one give X itself.
- For rank two, the sub-line flag is `P_quot(E∨)`; its second line is `π*det(E)⊗O(1)`.
- Its two K-theory basis terms agree with the projective bundle formula.
- The full flag of k³ has K₀ rank six, while P² has rank three, distinguishing a flag from a Grassmannian.

Iterating the projective-bundle formula makes `K_*`(Fl(E)) free of `rank n`! over `K_*(X)`, with split-injective pullback, also with supports and nonconnectively. Pulled-back E is the sum of its n universal line classes. Iterated flags handle finitely many bundles; use injectivity on units of K₀ to obtain Pic injectivity. Rank-zero flags are X. ([Weibel, Splitting Principle II.8.8.1 (PDF p. 161)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [GS99, 3.3.4 (p. 44)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf)).

*Needs:* the flag filtration above; §5.5, projective-bundle formula.

### 6.7 Pointed sheaf models and K-coherence

Let X be regular Noetherian, finite-dimensional, with an ample family of line bundles, and Y closed, `U=X∖Y`. These hypotheses also govern the following higher scheme operations and weight subsections unless a different scope is explicitly stated. The abstract K-coherence definition applies to the separately supplied ringed-topos homotopy model.

For finite-dimensional Noetherian X and `U=X∖Y`, define `C_Y=cofib(U₊→X₊)` in pointed simplicial sheaves and `H_Y^{−m}(X,F)=π_mRMap(C_Y,F)`. Its fibre sequence has a pointed-set/action end: `m=0` is a pointed set and `m=1` only a group before extra structure. Do not promise an abelian spectral sequence for arbitrary pointed F. ([Soulé, 4.1 (p. 509)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Proof of Lemme 1 (p. 510)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Brown–Gersten, Theorem 2 and Proposition 1, pp.271–279; Theorem 3 and proof/remark, pp.282–285](https://pi.math.cornell.edu/~kbrown/scan/1973.0341.0266.pdf)).

*Needs:* §4.3, spectral Godement model; StableHomotopyKTheory Layers 2–5, pointed homotopy constructions.

Expose the following interface:

- Pointed simplicial sheaves on `X_Zar` with stalkwise weak equivalences and Brown–Gersten fibrations.
- `H_Y^{−m}(X,F)=[Σ^m cofiber(U_+→X_+),F]` in the derived pointed mapping category, equal to `π_m` of the homotopy fibre of derived sections.
- Maps in Ho `S_*(X)` act on `H^{−m}_Y`; pullback along maps of pairs `(X', Y') → (X, Y)`.
- The fibre long exact sequence, with abelian groups for `m≥2`, groups for `m=1` and pointed sets/actions at `m=0`; it becomes an abelian sequence when F is an infinite-loop sheaf.
- Under Brown–Gersten Theorem 3’s connectedness, abelianity and cohomology-vanishing hypotheses, the Postnikov tower yields `E₂^{p,q}=H^p(X,π_{−q}F)`. The `p>n` version requires the abelian tower structure specified on p.285 and has a total-degree-zero fringe. For supports require the analogous relative hypotheses; for K use the infinite-loop spectrum specialization.
- Agreement with Thomason's Godement hypercohomology of Layer 4 for sheaves of infinite loop spaces.
- `C_Y=cofiber(U_+→X_+)`; `RMap(C_Y,F)` represents supported derived sections.

**Checks.**

- At a one-point site with full support, the construction gives `π_mF`.
- Empty support gives a contractible cofiber, while full support gives derived sections.
- A discrete constant ℤ sheaf has the expected H⁰ and no positive homotopy groups.
- On a regular scheme, the derived plus-sheaf construction sees nontrivial vector bundles which sections of the trivial-bundle presheaf miss.
- At a point, `F=BG` with nonabelian G has `H⁻¹=G`, so the general definition cannot require abelianity.

For regular finite-dimensional Noetherian X with an ample family, construct the functorial stable plus sheaf and identify `K_m^Y(X)` with `H_Y^{−m}(X,ℤ×BGL⁺)`, `m≥0`. Prove finite-rank stabilization of supported mapping classes and identify the classifying cocycle of a vector bundle. Use a functorial plus model with its natural stable comparison. ([Soulé, 4.2 (p. 509)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Lemme 1 (p. 510)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Proof of Lemme 1 (p. 511)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316; Exercises 8.5–8.6, p.374](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §2.5, plus/Q and scheme comparison; §4.3, spectral sections.

Define integral homology localization on connected pointed simplicial sheaves by sheafifying the Bousfield–Kan integral completion, computed from the standard cosimplicial reduced free-abelian resolution and its homotopy totalization. Give its natural unit and homotopy functoriality; an integral homology equivalence induces a weak equivalence after completion. Set `K^N=ℤ×ℤ∞BGL_N` and `K=ℤ×ℤ∞BGL`, pointed at rank zero. The completed stable-GL/plus comparison identifies the latter with the functorial stable plus sheaf; its block-sum and tensor comparisons agree with the K-model above. This is completion of spaces, distinct from the prime-adic spectral completion. ([GS99, §3.1 and Lemma 18, pp.37–39](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf).)

*Needs:* StableHomotopyKTheory §§3.25 and 4.14, plus universality and the plus H-space; the pointed sheaf model above and its reduced free-abelian cosimplicial resolution.

Expose its localization unit, its functoriality, its invariance under integral homology equivalences, and the completed stable-GL/plus comparison. Its checks are: the point completes to the point; an integral-homology-acyclic connected space completes to a contractible space; the completed stable BGL retains `π₁=K₁` rather than becoming simply connected; and its ℤ factor retains locally constant rank on a disconnected scheme.

The ring-level input to finite-rank stabilization is van der Kallen's homology stability for general linear groups. Its four targets below concern groups and rings only.

For a group G and a chain complex C of integral G-representations concentrated in degrees ≥0, define the group hyperhomology `H_n(G;C)` as the homology of the total complex of the first-quadrant bicomplex `P_q⊗_G C_p`, obtained by applying the coinvariant tensor bifunctor to a projective resolution P of the trivial representation ℤ and to C; two resolutions give canonically isomorphic groups. Filtering by the degree of C gives a spectral sequence `E¹_(p,q)=H_q(G,C_p)⇒H_(p+q)(G;C)` whose `d¹` is induced by the differential of C. Filtering by the degree of P gives `E²_(p,q)=H_p(G,H_q(C))⇒H_(p+q)(G;C)`, because each `P_q⊗_G −` is exact; hence `H_n(G;C)=0` for every `n≤t` when `H_i(C)=0` for every `i≤t`. When `C_p` is the permutation module `ℤ[X]` of a transitive G-set X with base point x, Shapiro's lemma identifies `E¹_(p,q)` with `H_q(Stab_G(x),ℤ)`. ([Kal80, proof of Proposition 3.7, pp.280–281](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0060/LOG_0015.pdf), for the bicomplex of an exact truncated complex of permutation modules and the Shapiro identification.)

*Needs:* Mathlib `Rep.coinvariantsTensor`, `CategoryTheory.Functor.mapBifunctorHomologicalComplex`, `HomologicalComplex₂.totalFlipIso`, `groupHomology`, `groupHomologyIso`, `groupHomology.map`, `groupHomology.indIso`; Tau Ceti `HomologicalComplex₂.rowFiltrationSpectralSequence`, `HomologicalComplex₂.columnFiltrationSpectralSequence`.

Expose the following interface:

- `H_n(G;C)` is functorial for a group homomorphism `φ:G→G′` together with a φ-equivariant chain map `C→C′`, and a G-equivariant quasi-isomorphism induces an isomorphism.
- For C concentrated in degree 0 with value M, `H_n(G;C)` is `H_n(G,M)`, compatibly with `groupHomology.map`.
- The first spectral sequence is natural in C, has `E¹_(p,q)=H_q(G,C_p)` and `d¹=H_q(G,∂)`, and converges to `H_(p+q)(G;C)` through a finite filtration in each degree.
- If `H_i(C)=0` for all `i≤t`, then `H_n(G;C)=0` for all `n≤t`.
- For `C_p=ℤ[X]` with X transitive and base point x, `E¹_(p,q)≅H_q(Stab_G(x),ℤ)`. A G-map `ℤ[X]→ℤ[Y]` sending x to y, where `Stab_G(x)≤Stab_G(y)`, becomes the map induced by that inclusion.

**Checks.**

- For G=ℤ/2 and C=ℤ in degree 0, `H₁(G;C)=ℤ/2` and `H₂(G;C)=0`. Coinvariants of C taken without a resolution would give 0 in degree 1.
- For G=S₃ and `C=(ℤ[S₃/A₃]→ℤ)` in degrees 1 and 0, with the augmentation, `E¹_(1,q)=H_q(A₃)` and `E¹_(0,q)=H_q(S₃)`. On `q=0`, `d¹` is the identity of ℤ; on `q=1` it is the zero map `ℤ/3→ℤ/2`. So `H₀(G;C)=0` and `H₁(G;C)=ℤ/2`, while the coinvariant complex `ℤ→ℤ` is acyclic. This agrees with the vanishing statement, since `H₁(C)≅ℤ`, the sign representation, is nonzero.
- With `S₃/⟨(12)⟩` in place of `S₃/A₃`, `d¹` on `q=1` is the isomorphism `H₁(⟨(12)⟩)=ℤ/2→H₁(S₃)=ℤ/2`, so `H₀(G;C)=H₁(G;C)=0` although `H₁(C)≅ℤ²`. Vanishing of hyperhomology in low degrees does not force acyclicity of C; the vanishing statement has no converse.

Let R be a ring and `Rⁿ` the right R-module of columns, with `GL_n(R)` acting on the left; for commutative R this is the usual module. A sequence `(v₁,…,v_k)` in a free right module is a unimodular k-frame when it is a basis of a free direct summand; in `Rⁿ` this says that the `n×k` matrix with these columns has a left inverse. Subsequences of frames are frames, so a set F of frames closed under subsequences is a semi-simplicial set whose k-simplices are the frames of length k+1 in F, with faces omitting one vector. Its augmented chain complex has ℤ in degree −1 and the free abelian group on the frames of length k+1 in degree k. Write `R^(∞)` for the free right module on `e₁,e₂,…`. For `δ∈{0,1}` let `F_n^δ` be the set of frames of `R^(∞)` whose vectors lie in `Rⁿ+δe_(n+1)`, and for a k-frame u of `R^(∞)`, `k≥1`, let `F_n^δ(u)` be the set of frames v in `F_n^δ` such that `(v,u)` is a frame. Suppose that R satisfies Bass's stable range condition `SR_(s+2)` with `s≥0`, that is, stable range at most `s+1` in the sense of AlgebraicKTheory §4.1. Prove that the augmented chain complex of `F_n^δ` is exact in all degrees `≤n−2−s`, and that of `F_n^δ(u)` in all degrees `≤n−2−s−k`. ([Kal80, Theorem 2.6(i)–(ii), p.274, with Convention 2.2, p.273](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0060/LOG_0015.pdf).) The source proves that the realizations are connected in these ranges, which implies the exactness by the Hurewicz theorem.

*Needs:* AlgebraicKTheory §4.1, stable range, its opposite-ring invariance and elementary row reduction; Mathlib `Matrix.GeneralLinearGroup`.

Expose the following interface:

- `GL_n(R)`, acting on `R^(∞)` through `g↦diag(g,1,1,…)`, acts on `F_n^0` and on `F_n^1` by semi-simplicial automorphisms, and the stabilizer of u acts on `F_n^δ(u)`.
- The exactness ranges above, for both values of δ and for every frame u of length `k≥1`.
- The same statements for row vectors, which are frames over the opposite ring; it satisfies the same stable range condition by AlgebraicKTheory §4.1, and for commutative R it is R itself.

**Checks.**

- Over a field (s=0) with n=1, `F_1^0` consists of the nonzero vectors of the line, with no edges. It is nonempty, as exactness in degree `−1=n−2−s` requires, and over `𝔽₃` it has two points. Exactness in degree 0, which the bound would assert with s taken one smaller, fails.
- Over `𝔽₂` with n=2 (s=0), `F_2^0` has the three nonzero vectors as vertices and the six ordered pairs of distinct ones as edges. It is connected, so its augmented complex is exact in degree `0=n−2−s`, and its first homology has rank `6−3+1=4`, so the range does not extend to degree 1.
- For `R=𝔽₂×𝔽₂`, semilocal with s=0, take n=1 and δ=1. The vectors are the `(a,1)`, all unimodular, and `((a,1),(b,1))` is a frame exactly when `a−b` is the unit `(1,1)`. The edges join `(0,0)` with `(1,1)` and `(1,0)` with `(0,1)`, so the complex is nonempty with two components and the bound `n−2−s=−1` is attained (Kal80, Remark 2.7.3, p.274).

Let a group G be the union of a directed family of subgroups `G_i`, let A be a representation of G over a commutative ring k, and let `m≥0`. Prove that the maps `H_m(G_i,A)→H_m(G,A)` induced by the inclusions, with A restricted to each `G_i`, identify `H_m(G,A)` with the colimit of the `H_m(G_i,A)`. Surjectivity says that every class of `H_m(G,A)` comes from some `G_i`. Injectivity says that a class of `H_m(G_i,A)` vanishing in `H_m(G,A)` already vanishes in `H_m(G_j,A)` for some `G_j⊇G_i`. For the injective half, an inhomogeneous chain of G whose boundary is the image of a cycle of `G_i` involves finitely many elements of G, and these lie in one `G_j` containing `G_i`. Hence the chain comes from `G_j`. The chain maps induced by the inclusions are injective, so its boundary there is the image of the given cycle. Applied to `GL(R)`, the union of the images of the `GL_n(R)` under `g↦diag(g,1)`, with `A=ℤ`, this gives `H_m(GL(R);ℤ)=colim_n H_m(GL_n(R);ℤ)`, the identification on which the comparison with `GL(R)` below rests (van der Kallen uses it in this form at the end of Kal80, 4.6, p.287).

*Needs:* Tau Ceti `groupHomology.exists_map_subtype_eq` for the surjective half and `TauCeti.groupHomology.exists_chainsMap_subtype_f_eq_of_directed`; Mathlib `groupHomology.chainsMap_f_map_mono`, `groupHomology.map`; AlgebraicKTheory §1.2, the stable group `GL(R)` with injective stage maps.

**Checks.**

- Over ℤ with m=1, the class of `E₁₂(1)` in `H₁(GL₂(ℤ))=(ℤ/2)²` is nonzero, because the sign character of `GL₂(𝔽₂)≅S₃` sends it to −1, and it maps to 0 in `H₁(GL(ℤ))=ℤ/2`. It already vanishes in `H₁(GL₃(ℤ))`, since `E₁₂(1)=[E₁₃(1),E₃₂(1)]` there, so `j=3` serves for `i=2`.
- The group ℚ is the union of the chain of subgroups `(1/n!)ℤ`. The colimit of `H₁=ℤ` along multiplication by `n+1` is ℚ, which is `H₁(ℚ)`. The colimit of `H₂=0` is 0, and `H₂(ℚ)=Λ²ℚ=0`.
- Directedness is needed. `S₃` is the union of its cyclic subgroups, a family that is not directed. The generator of `H₁(A₃)=ℤ/3` maps to 0 in `H₁(S₃)=ℤ/2`, but A₃ lies in no other member of the family, so the class vanishes in no member containing A₃. In degree 1 the surjective half still holds for this family, since `H₁(⟨(12)⟩)→H₁(S₃)` is onto. In degree 3 it fails as well: `H₃(S₃;ℤ)=ℤ/6`, while `H₃` of each cyclic subgroup has order at most 3, so a generator of `H₃(S₃;ℤ)` comes from no member. By the transfer, the images of `H₃(⟨(12)⟩)` and `H₃(A₃)` are the subgroups of order 2 and 3, which together generate; it is directedness that puts finitely many classes into the image of a single member.

Let R satisfy `SR_(s+2)` with `s≥0`, and put `e=max(1,s)`. For every `m≥0`, prove that the stabilization `g↦diag(g,1)` induces a map `H_m(GL_n(R);ℤ)→H_m(GL_(n+1)(R);ℤ)` that is onto for `n≥2m+e−1` and bijective for `n≥2m+e` ([Kal80, Theorem 4.11, p.289](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0060/LOG_0015.pdf)). Prove that `H_m(GL_n(R);ℤ)→H_m(GL(R);ℤ)` is onto and bijective in the same ranges ([Kal80, Theorem 4.8 with `P=Q=∅`, p.287](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0060/LOG_0015.pdf)); it also follows from the one-step statement by the directed-union identification above, which both routes need. For a commutative Noetherian ring of Krull dimension at most d, Bass's bound of AlgebraicKTheory §4.2 allows `s=d`, so both maps are bijective for `n≥2m+max(1,d)`. A ring whose quotient by its Jacobson radical is semisimple allows `s=0`. One route is van der Kallen's. For finite sets P and Q with union `[1,t]`, let `G_n^(P,Q)≤GL_n(R)` fix the columns `e_j`, `j∈P`, and the rows `e_i*`, `i∈Q` (Kal80, 3.2, pp.278–279). Each acts on a frame complex of the kind above, or on its analogue for row vectors. That complex is exact in degrees `≤c`, where `c=n−t−2−s`, the action is transitive on frames of length at most `c+ε+1`, with `ε=0` when `P=Q` and `ε=1` otherwise, and the stabilizers are again groups `G_n^(P′,Q′)` (3.4–3.6, pp.279–280, where c is written d; transitivity comes from the elementary row reduction of AlgebraicKTheory §4.1). The hyperhomology spectral sequence of the truncated exact complex has `E¹` given by the homology of these stabilizers (Proposition 3.7, pp.280–281). In the range of the induction hypothesis its `d¹` differentials are alternately zero and the maps induced by the inclusions of stabilizers (Lemma 4.5, pp.285–286), and induction on m over all the `G_n^(P,Q)` gives the ranges (Theorem 4.8, pp.287–288).

*Needs:* the group hyperhomology, frame acyclicity and directed-union identification above; AlgebraicKTheory §1.2, the stable group `GL(R)`; AlgebraicKTheory §§4.1–4.2, stable range, elementary row reduction, Bass's bound and semilocal stable range one; Mathlib `Matrix.GeneralLinearGroup`, `groupHomology.map`.

Expose the following interface:

- The one-step stabilization on `H_m(−;ℤ)` is onto for `n≥2m+e−1` and bijective for `n≥2m+e`.
- The comparison with `GL(R)` has the same ranges and is compatible with the one-step maps.
- For commutative Noetherian R of Krull dimension at most d both hold with `e=max(1,d)`; the one-step form is `groupHomology_stabilizeGL_of_ringKrullDim_le`. For R with `R/Jac(R)` semisimple they hold with `e=1`; the one-step form is `groupHomology_stabilizeGL_of_isSemisimpleRing`.

**Checks.**

- For m=0 both groups are ℤ and every map is the identity, for every `n≥0`.
- Over `𝔽₂` (s=0, e=1) with m=1: `H₁(GL₁(𝔽₂))=0`, `H₁(GL₂(𝔽₂))=H₁(S₃)=ℤ/2`, and `H₁(GL₃(𝔽₂))=H₁(GL₄(𝔽₂))=0`, since `GL₃(𝔽₂)` is simple of order 168 and `GL₄(𝔽₂)≅A₈`. The map is not onto at n=1, onto but not injective at n=2, and bijective from n=3, so both bounds are attained. With e replaced by s=0 the statement would assert bijectivity at n=2, which fails.
- Over ℤ (s=1, e=1) with m=1: `H₁(GL₂(ℤ))=(ℤ/2)²`, while `H₁(GL_n(ℤ))=ℤ/2`, given by the determinant, for `n≥3`, and `H₁(GL(ℤ))=K₁(ℤ)=ℤ/2`. The comparison with `GL(ℤ)` is onto and not injective at n=2 and bijective from n=3.
- Over the zero ring every `GL_n` is trivial and every map is the identity of ℤ or of 0.
- For `ℤ[x]`, of Krull dimension 2, the Noetherian form gives bijectivity on `H₁` from `n≥4`; for ℤ and for fields it gives `n≥3`. The threshold grows with d only from d=2 on.

Prove the uniform form over affine opens: for Noetherian X with `dim X≤d` and each `q≥0`, `N₀=2q+max(1,d)` makes `GL_N(O(V))→GL(O(V))` an integral homology isomorphism in degrees `j<q` for every affine open `V⊂X` and every `N≥N₀`, because each `O(V)` is Noetherian of Krull dimension at most d, so the Noetherian form of van der Kallen's theorem above applies to it. Then apply the integral-completion comparison to get finite-rank homotopy-sheaf stability. Feed this into the Brown spectral sequence of §6.7 and its finite cohomological dimension bound. This is the stability input in scheme K-coherence, not a consequence of the abstract plus/Q equivalence. The finite-`rank K₀` surjectivity step represents each finite-rank vector bundle by its classifying cocycle on a hypercover, so it does not require a globally free representative. ([GS99, proof of Proposition 5, p.41](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf).)

*Needs:* van der Kallen's theorem above, Noetherian form; AlgebraicKTheory A4, Noetherian stable range; GeneralAlgebraicKTheory §§3.3–3.4, stable linear groups; the integral-completion model above; §4.3, stalk comparison.

A pointed sheaf space is K-coherent when both finite-rank mapping-class stabilization and finite-rank homotopy-sheaf cohomology stabilization hold in all nonnegative degrees, for the integral-completion K-model. Define its cohomological-dimension bound using every abelian coefficient sheaf; neither condition replaces the other. ([GS99, Definition 1, p.38](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf)).

*Needs:* the integral-completion model and stabilization above; §4.3, cohomology comparison.

Expose the following interface:

- The conjunction of both stabilization comparisons for all m,p,`n≥0`.
- For K-coherent W and `m≥0`, `colim_N H^{−m}(W,K^N)≅H^{−m}(W,K)`.
- For K-coherent W and p,`n≥0`, `colim_N H^p(W,π_nK^N)≅H^p(W,π_nK)`.
- W is K-coherent if and only if both families of stabilization maps are isomorphisms.
- A weak equivalence `W′≃W` transports the two comparison isomorphisms.
- A compatible stable representation family gives an operation on `H^{−m}(W,K)`, using the mapping comparison; the homotopy-sheaf comparison supplies the stabilization used in the Brown bound.

**Checks.**

- A field point satisfies both stability comparisons by uniform GL stability.
- A contractible pointed space has zero reduced comparisons.
- For `X=G_m,k`, the unit t gives a nonzero class in `H⁻¹(X₊,K)`, represented at rank one and detected by boundary +1 at `t=0`.
- For P¹₊, derived stabilization must retain `[O(1)]` rather than just globally trivial bundles.

In the same regular ample-family scope, scheme K-coherence makes X₊ K-coherent with bound `d=dim` X, and support-cofibre K-coherence makes `C_Y` K-coherent with bound `D=max(dim X,dim U+1)`. For U empty take `D=d`; for Y empty `C_Y` is contractible. The cofiber's extra degree is essential. ([GS99, Proposition 5 and proof, pp.39–41; §3.2.4, p.42](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [TT90, 2.1.1–2.1.2, pp.283–284; 3.8–3.10, p.316; Exercises 8.5–8.6, p.374](https://gwern.net/doc/math/1990-thomason.pdf); [Stacks.Divisors.0GML, Divisors, Lemma 31.17.8, tag 0GML](https://stacks.math.columbia.edu/tag/0GML)).

*Needs:* the two K-coherence criteria above; §4.1, Brown–Gersten; §4.3, dimension bounds.

### 6.8 Higher scheme operations

Retain the regular finite-dimensional Noetherian ample-family scope, and arbitrary closed supports. Use a functorial plus/integral-completion sheaf model. The singular construction below has its own smooth-factorization hypotheses; it is not obtained by dropping regularity from this model comparison.

Construct scheme operations from completed representation maps, block-triangular additivity, rank correction and both K-coherence comparisons. For regular finite-dimensional Noetherian X with ample family obtain `λ^k`,`γ^k` for `k≥1` and `ψ^k` for `k≠0` on supported `K_m`. Include the comparison of the matrix tensor pairing with the derived supported K-product. ([Soulé, 4.3 (p. 511)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, 4.3 (p. 512)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [GS99, Theorem 3 (p. 46)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [GS99, Lemmas 18–20, pp.38–45; §4.2 and Theorem 3 with proof, pp.45–47](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §§6.3–6.4, representation operations; §6.7, both K-coherence comparisons.

Expose the following interface:

- τ: `K^Y_m(X) → K^Y_m(X)` for a natural operation τ with `τ(0) = 0`, X regular noetherian of finite dimension.
- `λ^k` on `K_m^Y(X)` for `k≥1`; λ⁰ has the separate ambient unit convention.
- `γ^k` on `K_m^Y(X)` for `k≥1`.
- `ψ^k` on `K^Y_m(X)`, `k ∈ ℤ − {0}` (`ψ^{−1}` the duality).
- ε: `K^Y_m(X) → H^0_Y(X, ℤ)`, zero for `m ≠ 0`.
- For `X = Spec` A regular, τ agrees with Layer 6.
- On `K_0(X)`, `λ^k[E]` = [`Λ^kE`].

**Checks.**

- For line bundles, `ψᵏ[L]=[Lᵏ]`.
- Empty support gives zero operations.
- Regular affine comparisons recover the ring operations.
- On global units ψᵏ is kth power and λ² is inversion, whereas Λ² of the rank-one automorphism itself has no such information.

These operations make `⊕_{m≥0}K_m^Y(X)`, with zero products between positive degrees, a nonunital special λ-algebra over ℤ, and for full support over `K₀(X)`. Give the augmentation, duality, Adams composition, additive higher λ-operations and γ-filtration. The augmentation is rank on degree zero and zero on positive degrees. Use §6.2.5's intersection filtration for this augmentation: on `ℤ⊕⊕_mK_m^Y(X)` it is `ε(a,x)=a+rank(x₀)`. In particular `F¹K₀^Y` is the rank kernel, while `F¹K_m^Y=K_m^Y` for `m>0`. Keep this auxiliary λ-product separate from the tensor ring throughout. ([Soulé, Proposition 4 (p. 512)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [GS99, Proof of Theorem 3 (p. 46)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the scheme operations above; §6.2.5, unitizations.

Operations commute with pullback in the regular ample-family scope, support enlargement, open restriction and localization into supported K. Compare their affine realizations with Quillen–Hiller operations. They do not commute uncorrected with residue-field dévissage: its Gysin twist is computed below. ([Soulé, Theorem 7, proof step 4 (p. 536)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Proposition 4 (p. 512)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the construction above; §§2.2 and 3.3, pullback and localization; §6.4, affine operations.

Under the resolution property identify perfect K₀ with vector-bundle K₀ and compare all operations, rank and determinant. On affine schemes compare directly with the low-degree λ-ring, including arbitrary singular A for degree zero. Top exterior power of an actual constant-rank projective is its determinant, not an operation on an arbitrary virtual rank alone. ([Soulé, Proof of Lemme 1 (p. 511)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Weibel, Example II.4.1.2 (PDF p. 98)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §§2.5 and 6.6, vector-bundle comparison; §6.2.3, exterior operations.

For quasi-projective schemes over a regular finite-dimensional Noetherian base with ample family, express `K_m` as the colimit over maps to smooth schemes in that category. Transport operations through this presentation. The resulting augmented λ-algebra is elementwise γ-nilpotent; a uniform finite γ-filtration on singular schemes is not asserted. ([Soulé, Proposition 7 (p. 528)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Remarque after Proposition 7 (p. 529)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(h), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the scheme operations above; SchemeAndStackFoundations §0.9, finite-presentation geometry.

Expose the following interface:

- τ on `K_m(X)` for X quasi-projective over a regular base, via smooth embeddings.
- Agrees with Layer 6 when X is smooth over S.
- Commutes with `f^*` for morphisms of `𝒱_S`.
- `K_m(X)` is a nilpotent augmented `K_0(X)`-λ-algebra.

**Checks.**

- Smooth schemes give back the regular construction.
- Over dual numbers, `ψᵏ(1+aε)=1+kaε` on nilpotent units.
- The degree-zero Cartan map is multiplication by two and cannot be inverted to transport a λ-structure to G.
- On finite-type affines, comparison through a smooth affine presentation agrees with the ring construction.

Scheme Adams operations preserve the actual internal and external K-products whenever all schemes lie in the regular ample-family scope, including the product scheme for external products. Thus rational K-theory is bigraded by homological degree and Adams weight. ([GS99, 4.1, after Theorem 3 (p. 48)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [Soulé, Théorème 7 v) (p. 533)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §6.1, actual tensor products; §6.4, genuine operation multiplicativity; §6.7, coherence.

### 6.9 Scheme and finite-coefficient weight decompositions

Retain that scheme scope and the rank-augmented filtration of §6.8, including for supported degree zero; the zero-on-I generator formula retains its vanishing-augmentation hypothesis. A bound on individual γᵏ is not identified integrally with a bound on the full weighted γ-filtration. Finite-coefficient results impose their extra integral endpoint and additive-operation hypotheses in addition to the rational theorem.

For regular X of dimension d with ample family, individual `γ^k` values vanish for `k≥m+d+1` when `m≥2`, and `k≥d+3` when `m=1`, also with supports. Prove full `F_γ^{d+1}K₀(X)=0` separately. The finite-type-over-a-field unsupported full bound `F_γ^{m+d+1}K_m(X)=0` uses the Gillet–Soulé Brown/coniveau comparison, not just the single-operation bound. ([Soulé, Proof of Proposition 5 (p. 514)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [GS99, 5.4 (p. 52)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §6.5, affine bounds; §§6.7–6.8, K-coherence and scheme operations; §6.6, splitting.

With support-cofiber bound D, decompose `K_m^Y(X)_ℚ` into simultaneous weights `α(m)`,…,`m+D`, where `α(0)=0`, `α(1)=1`, `α(m)=2` for `m≥2`. Without supports `D=d`, with low weights rank, units and Pic. State the separate integral F² decompositions modulo `𝒮_{m+d}`, `𝒮_{d+2}` and `𝒮_d`. Comparing weights to `gr_γ` requires the explicit weighted λ-module filtration bridge. More precisely, for `m≥2`, `F²K_m^Y` has weights 2 through `m+d` modulo `𝒮_{m+d}`; `F²K₁^Y` has weights 2 through `d+2` modulo `𝒮_{d+2}`; and `F²K₀(X)` has weights 2 through d modulo `𝒮_d`. The rational unsupported identifications are `K₀^(0)=H⁰(X,ℚ)`, `K₀^(1)=Pic(X)⊗ℚ` and `K₁^(1)=Γ(X,O×)⊗ℚ`. Put `π_i=∏_{j≠i}(ψ²−2^j)/(2^i−2^j)` over the actual finite weight range; each denominator is nonzero. ([GS99, Proposition 8 (p. 48)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [Soulé, Proposition 5 (p. 513)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the rational filtration bounds above; §6.2.5, weight projectors.

For `m≥2`, odd ℓ, `ν≥1` and `ℓ>N+1`, assume integral ℓ-local simultaneous endpoint decompositions in weights 0,…,N, coefficient exponent `ℓ^ν`, and additive commuting Adams operations compatible with Bockstein. Then coefficient `K_m` decomposes into generalized weights `ker(ψ^k−kⁱ)²` for a primitive root k mod ℓ, independently of k. Give each Bockstein short exact sequence, square-zero `ψ^r−rⁱ`, and CRT projectors over `ℤ/ℓ^ν`. Rational endpoint data alone is insufficient. Write `A_i=K_m(X)_(ℓ)^(i)`/`ℓ^ν` and `C_i=K_{m−1}(X)_(ℓ)^(i)[ℓ^ν]`. The summand `B_i` fits into `0→A_i→B_i→C_i→0`. The product `P(T)=∏_{i=0}^N(T−kⁱ)` kills both endpoints, so `P(ψ^k)²=0` on B. Its squared factors are pairwise comaximal modulo `ℓ^ν`, giving the CRT idempotents. On `B_i` every `ψ^r−rⁱ` maps to `A_i` and kills `A_i`, hence squares to zero; for a different primitive root the other weight differences are units plus this square-zero map. This proves independence without assuming scalar action on `B_i`. (The extension/CRT proof is the displayed algebraic argument; for the underlying coefficient model in the finite-type-over-a-field scope, see [Geisser, §1.1, pp.3–4](https://www2.rikkyo.ac.jp/web/geisser/padicKtheory.pdf).)

*Needs:* §6.8, Adams operations; StableHomotopyKTheory §§7.1–7.7, Moore coefficients and Bockstein; the additive coefficient comparison below.

Define `P_m(n)=cofib(n:S^{m−1}→S^{m−1})` for `n≥2` and `m≥2`. For X in the regular finite-dimensional Noetherian ample-family scope and a closed support Y, construct the additive comparison

    [P_m(n) ∧ C_Y, ℤ × BGL⁺] ≅ π_m(𝕂(X on Y)/n).

The left group law is induced by the infinite-loop addition of the target, including `m=2`. It does not require `P₂(n)` to be a suspension or a cogroup. Use the §6.7 comparison with derived supported sections, the suspension-spectrum/mapping-space adjunction and the duality of the finite Moore spectrum: `F(S/n,E)≃Σ⁻¹(E/n)`, while Σ∞`P_m(n)`≃`Σ^{m−1}S`/n. The resulting long exact sequence identifies its quotient and torsion maps with both Bockstein maps of the spectral coefficient model. This also fixes the shift in the comparison. ([Geisser, §1.1, p.3](https://www2.rikkyo.ac.jp/web/geisser/padicKtheory.pdf), for the Moore-space construction in the regular separated finite-type-over-a-field scope; the supported extension is the displayed adjunction using §6.7 and StableHomotopyKTheory §§7.1–7.4.)

*Needs:* §6.7, derived supported sections; GeneralizedCohomology G2.5, suspension-spectrum adjunction; StableHomotopyKTheory §§5.7–5.8, 5.18 and 7.1–7.7, cofibre sequences, connective deloopings and Moore coefficients.

Prove finite-cell smash stability of K-coherence: smashing a finite-dimensional K-coherent pointed sheaf space with a finite pointed CW complex preserves both comparisons. For a finite cell attachment, use the mapping fibre sequences and the cohomology exact sequences for the homotopy sheaves; finite filtered-colimit exactness and the dimension bound close induction. At the degree-zero end use pointed-set fibres with their π₁ actions and stabilizers from §6.7, rather than an abelian five-lemma argument for `K^N`. Thus `P_m(n)∧C_Y` has a finite bound at most `D+m`, with D from §6.7. On its mapping classes construct coefficient Adams–Bockstein compatibility, for `n=ℓ^ν`, odd ℓ, `ν≥1`, `k≥1` and `m≥2`: postcompose by the pointed Adams map `ψ^k`, transport through the Moore coefficient comparison, and prove additivity, naturality, support enlargement, Adams composition and compatibility with both Bockstein maps. Additivity uses the universal identity `ψ^k(x+y)=ψ^k(x)+ψ^k(y)` in the special λ-algebra of mapping classes from §6.8, applied to `P_m(n)∧C_Y`. Establish this identity on finite-rank representation models before passing through the two K-coherence comparisons. The Bockstein maps are precomposition by the bottom-cell inclusion and top-cell collapse, so they commute with postcomposition by `ψ^k`. This constructs the required unstable coefficient operation without assuming an integral spectrum-level Adams map. ([GS99, Definition 1 and Proposition 5, pp.38–41; Theorem 3 and proof, pp.46–47](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [Geisser, §1.1, pp.3–4](https://www2.rikkyo.ac.jp/web/geisser/padicKtheory.pdf).)

*Needs:* §6.7, both K-coherence comparisons; the pointed sheaf model of §6.7, finite cell attachments and mapping fibre sequences.

**Checks.**

- Empty support gives zero Moore mapping groups and zero coefficient operations; full support gives the ordinary finite-coefficient group.
- ψ¹ is identity on the coefficient group and on both Bockstein endpoints. A chosen nonzero class in `K_{m−1}[n]` must be retained by the comparison, detecting the shift and ruling out the quotient-only definition `K_m`/n.
- For `m=2` use the actual two-cell space `S¹∪_n e²`, with addition from the K-target. Replacing it by S²/n as an unstable Moore space would shift the torsion endpoint to `K₂[n]` and is incorrect.
- The integral unit-loop formula on K₁, `ψ^k[u]=k[u]`, gives the same formula on the torsion endpoint of the `m=2` Bockstein sequence. The coefficient group itself is allowed a nonsplit extension and generalized, rather than scalar, Adams weights.
- For `n=1`, treated separately, both coefficient models are contractible and their groups are zero. No `m=1` Moore-space construction is asserted here.


For regular Noetherian separated S of finite Krull dimension, use the pointed A¹-homotopy category `H•(S)` of UnstableMotivicHomotopyTheory §2.3 and the infinite Grassmannian of UnstableMotivicHomotopyTheory §4.3, and prove Morel–Voevodsky K-representability on Sm/S as a named preliminary target here. Riou's uniqueness identifies endomorphisms of ℤ×Gr with natural K₀ operations, also in several variables. Compare the resulting higher operations and product with Soulé's. In symbols, `H•(S)` is the category of UnstableMotivicHomotopyTheory §2.3, equivalent to `[pointed simplicial Nisnevich sheaves on Sm/S][A¹-equivalences⁻¹]` by its §§1.3 and 2.1, and `[Sⁿ∧X₊,ℤ×Gr]≅K_n(X)`, `n≥0`. Prove `End_H(S)(ℤ×Gr)≅Nat(K₀(−),K₀(−))`, and its several-variable version, by Grassmannian approximation and the vanishing of the relevant lim¹ terms. These are the named preliminary constructions and uniqueness assertions, not an assumed operation on later motivic K-theory. ([Riou, Theorem 0.2 (p. 2)](https://arxiv.org/pdf/0907.2710); [Riou, 3.3 (p. 13)](https://arxiv.org/pdf/0907.2710); [TT90, 2.1.2(d), p.284](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §6.7, pointed sheaf model; §6.6, Grassmannian bundle geometry; §6.8, natural K₀ operations; UnstableMotivicHomotopyTheory §§1.3, 2.1, 2.3, 4.3.

### 6.10 Bott classes and twisted operations

For the scheme applications retain the regular ample-family scope; for the universal formulas work in an arbitrary special λ-ring with the indicated conormal class N. Its universal integral polynomials are used before any localization or inversion.

For `k≥1` and a finite-dimensional λ-element N of `rank p≥0` in a special λ-ring, explicitly requiring `λ^j(N)=0` for `j>p`, define `θ^k(N)` by the symmetric polynomial `∏ᵢ(1+ξᵢ+⋯+ξᵢ^{k−1})`. Prove multiplicativity in sums, composition and `rank kᵖ` for positive k, including noninvertible abstract line elements. Extension to virtual classes with values in `R[1/k]` requires a nil augmentation ideal; in a Laurent polynomial ring `1+u` is not invertible after inverting 2. For the negative-index assertions require finite-rank N, a duality involution and an injective duality-compatible λ-map `R↪R′` in which N splits into p invertible line elements satisfying `ψ⁻¹(L)=L⁻¹`. For vector-bundle classes use bundle duality and the flag splitting comparison. Set `θ⁻¹(N)=(−1)ᵖλᵖ(ψ⁻¹N)` and `θ⁻ᵏ(N)=ψᵏ(θ⁻¹(N))θᵏ(N)`, `k≥1`. Thus `θ⁻¹(L)=−L⁻¹` and `θ⁻²(L)=−L⁻²(1+L)`. These negative-index formulas require that splitting and duality comparison. ([Soulé, 4.5 (p.515)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Lemme 2 ii) (p.515)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §6.2.2, integral special λ-polynomials; §6.6, scheme λ-structures.

Expose the following interface:

- `θ^k(N)` for `k≥1` and N of `rank p≥0` with `λ^j(N)=0` for `j>p`.
- `θ^k(N + N') = θ^k(N)θ^k(N')`.
- `θ^k(L) = 1 + L` + ⋯ + `L^{k−1}` for a line element L.
- `θ^{kk'}(N) = ψ^k(θ^{k'}(N))θ^k(N)`.
- `ε(θ^k(N)) = k^{rank N}`.
- λ-homomorphisms commute with `θ^k`.
- The exponential extension `θ^k`: `K_0 → K_0 ⊗ ℤ[1/k]`, for `K_0` with nil augmentation ideal in which every element is a difference of finite-rank elements.

**Checks.**

- For positive k the values on the zero element and the trivial line are respectively 1 and k.
- Zero is an abstract line element, with `θᵏ(0)=1` for positive k, but it has no inverse in nonzero ℤ. The negative-index line formula does not apply to it.
- On a trivial rank-c bundle `θᵏ=kᶜ`, and `θ³(L)=1+L+L²`.
- It differs from Adams: `θ²(L)=1+L`, while `ψ²(L)=L²`.
- Its rank is `k^{rank N}`; invertibility after inverting k uses nilpotence of the augmentation ideal, not just this rank calculation.
- In `ℤ[u,u⁻¹]`, the virtual rank-zero class `1−u` is outside the finite-dimensional input condition: `λ_t(1−u)=(1+t)`/(1+ut) has infinitely many coefficients. Its virtual θ² would require 2/`(1+u)`, which need not exist even after inverting 2.

Define the twisted λ-ring `R_N` on `ℤ⊕R` using product `x·_Ny=xyλ₋₁(N)` on the ideal and universal integral λ-polynomials. Construct those polynomials before their identities after multiplication by `λ₋₁(N)`; the latter identities alone do not determine operations when that factor is a zero divisor. This models the self-intersection product transported by a Gysin map. ([Soulé, 4.5 (p. 514)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* the universal Bott polynomials above; §6.2.5, unitization.

Expose the following interface:

- `R_N = ℤ × R` with `(1,0)` as unit and `x_N y = xyλ_{−1}(N)`, as a function of R, N and its `rank p` (`λ_{−1}(N)` depends on p).
- `R_N` is a special λ-ring, under the hypothesis `λ^j(N) = 0` for `j > p`.
- `τ(N, x)`, the R-component of `τ(0, x)`.
- `λ^k(N, x)λ_{−1}(N) = λ^k(xλ_{−1}(N))`, and the same for `γ^k`.
- A λ-homomorphism f: `R → R'` induces `R_N → R'_{f(N)}`.

**Checks.**

- For `R=ℤ` and `N=1`, `λ²_N(0,1)=(0,−1)`, whereas ordinary binomial `λ²(1)=0`.
- For `N=1` the ideal product vanishes because `λ₋₁(1)=0`.
- For `N=0`, ideal multiplication and positive λ-operations recover those of R.
- In `R=ℤ[ξ]` with `N=ξ`, the product of two ideal elements 1 is `1−ξ`; `(0,1)` is not the unit.

The twisted Adams formula is `ψ^k_N(x)=θ^k(N)ψ^k(x)` for `k≥1`, with the specified dual formulas for negative k. Prove it universally before specializing to a ring where cancellation of `λ₋₁(N)` could fail. ([Soulé, Lemme 2 i) (p. 515)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* the twisted universal polynomials above; §6.2.2, Newton operations.

### 6.11 Gysin maps, transfers and coniveau weights

For higher operations and the coniveau action use regular finite-dimensional Noetherian schemes with ample families, as above. Closed immersions are regular and have the stated conormal bundles. The finite étale assertion retains the additional factorization through A¹ of the target.

For a regular closed immersion of regular finite-type schemes over a regular finite-dimensional Noetherian base, with ample families and conormal N, supported dévissage intertwines τ with the twisted `τ_N`. In particular `ψ^k j_*=j_*(θ^k(N)ψ^k)`. This is Riemann–Roch without denominators with the conormal convention, not commutation with unmodified pushforward. ([Soulé, Théorème 3 (p. 517)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Proof of Théorème 3 (p. 517)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Thomason93, Lemme 3.2 and (3.2.6) (pp. 207–208)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 2.1.2(e),(g),(h), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §3.5, supported dévissage; §§6.8 and 6.10, operations and conormal twists.

For pure codimension c, trivial conormal gives `ψ^k` `j_*=k^c` `j_*ψ^k`, hence a weight shift by c. In general rational pushforward of weight i lies in weights at least `i+c` and raises γ-filtration by c modulo torsion. Exact homogeneous normalization uses the later Riemann–Roch correction. ([Soulé, Proof of Proposition 6 (p. 520)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Remarque after Lemme 2 (p. 517)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the twisted immersion identity above; §6.9, weights.

For finite étale f in the regular ample-family scope admitting a closed embedding in `A¹_Y`, `kψ^k f_*=kf_*ψ^k` for `k≠0`. State also the `γ^k` discrepancy in `f_*F_γ^{k+1}`. Without division this is a k-annihilated discrepancy; filtration compatibility follows modulo torsion. ([Soulé, Proposition 6 (pp. 519–520)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 2.1.2(g),(h), p.284](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the immersion formula above; §2.3, finite transfer; §6.10, Bott factors.

Adams operations act additively on the coniveau exact couple. On codimension p the action is `kᵖψ^k` on residue-field K. State Soulé's bounded integral weight summand sequences and low-degree decompositions modulo `𝒮_d` or `𝒮_{d+2}`. General λ-operations on K₀ are nonlinear and give only the pointed-space fringe constructions, not abelian spectral-sequence endomorphisms. Explicitly, for `i≥2` and `m≥i`, in the total-degree strip `−m≤p+q≤0` there is, modulo `𝒮_{m+d}`, a weight-i direct-summand sequence `E₁^{p,q}=⊕_{x∈X⁽ᵖ⁾}K_{−p−q}(k(x))`⁽ⁱ⁻ᵖ⁾ converging to `K_{−p−q}(X)`⁽ⁱ⁾, with weight-preserving differentials. The low-degree formulas are `K₀=E₂^{0,0}⊕E₂^{1,−1}⊕F²_γK₀` and `K₁=E₂^{0,−1}⊕F²_γK₁`. The all-column decompositions `K₀≅⊕ₚE₂^{p,−p}`, `K₁≅⊕ₚE₂^{p,−p−1}`, `K₂≅⊕ₚE₂^{p,−p−2}` are modulo `𝒮_d`, `𝒮_{d+2}`, `𝒮_{d+2}`, respectively; they do not assert integral degeneration outside these errors. ([Soulé, Théorème 4 (p. 521)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Proof of Théorème 4 iii) (p. 522)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(e), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf); [TT90, 2.1.2(e),(g), p.284](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §4.5, coniveau exact couple; the immersion weight shift above.

DVR dévissage twists the boundary: `∂ψ^k=kψ^k∂`, `k≥1`, so rational residue-field weights drop by one. More generally `d₁kᵖψ^k=kᵖ⁺¹ψ^kd₁`. Check a unit loop (weight `1→0`) and an ordered product with an integral unit (weight `2→1`), using the boundary convention of Layer 3. ([Soulé, Proof of Théorème 4 iii) (p. 523)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Weibel, Ex. IV.5.3 (PDF p. 325)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [TT90, 2.1.2(b),(e),(g), p.284](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §3.6, oriented DVR boundary; the coniveau weight shift above.

### 6.12 Degree-zero supported operations and products

For this independent degree-zero theory, X is separated regular Noetherian of finite dimension, and supports are closed. Its diagonal is affine, so §1.6 supplies the resolution property and global strict representatives. Use that comparison before transporting operations to supported perfect K₀. Codimension always means codimension in X.

For separated regular finite-dimensional Noetherian X with the resolution property, compare the GS strict supported K₀ presentation with TT supported perfect K₀ and `G₀(Y)`. In this separated Noetherian scope the resolution-property hypothesis follows from §1.6: Noetherian gives quasi-compactness, separated gives affine diagonal, and Stacks 0F8A applies. The strict comparison in §§1.5–1.6 restricts to the support condition because quasi-isomorphisms preserve vanishing off Y. This supplies the required comparison without an independent gluing theorem. ([GS87, §1.1–1.9, printed 245–249](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf); [LiLiu.2021, Appendix B, pp.60–61, paragraph preceding (B.3)](https://www.math.columbia.edu/~chaoli/AIPF.pdf)).

*Needs:* §1.6, global strict representatives; §3.5, supported dévissage.

Construct GS supported degree-zero Adams operations using the supplied derived exterior-power machinery, and transport through the strict comparison. Transport these operations to every separated regular finite-dimensional Noetherian X by the global strict comparison just obtained. Independence follows from the strict presentation modulo quasi-isomorphism, not from a sheaf property of K₀. Its required outputs are additivity, pullback, support enlargement, multiplicative support pairing and `ψ^k[K(f₁,…,fᵣ)]=kʳ[K]`. ([GS87, §4.6–4.12, printed260–264](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf)).

*Needs:* the strict comparison above; EnhancedDerivedSheaves E5:cotangent-export, derived exterior powers; §6.2.2, Adams polynomials.

The strict supported K₀ comparison states: under these hypotheses, the map from GS strict supported K₀ to `π₀𝕂(X on Y)` is an isomorphism, compatible with pullback, tensor and support enlargement. Its inverse uses global bounded vector-bundle representatives from §1.6; independence of representatives uses the strict-to-perfect localization comparison, and every replacement retains the same derived support. Since only K₀ is being compared, the strict presentation relations suffice; an equivalence of triangulated categories is not being used as a substitute for a spectrum-level K-equivalence. ([Stacks, Lemma 36.36.8, tag 0F8A](https://stacks.math.columbia.edu/tag/0F8A); [Stacks, Proposition 36.37.5, tag 0F8I](https://stacks.math.columbia.edu/tag/0F8I); [GS87, §§1.2–1.9, pp. 245–249](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf)).

*Needs:* the strict presentation comparison above; §§2.2 and 6.1, pullback and tensor.

Expose the following interface:

- Degree-zero operations on supported strict models.
- Newton Adams operations.
- `ψ^k(x∪y)=ψ^k(x)∪ψ^k(y)`, with intersected support.
- Support enlargement commutes with ψ.
- Regular-sequence `length r` gives `ψ^k[K]=k^r[K]`.
- Transport agrees with the degree-zero TT support model where strict comparison holds.

**Checks.**

- On DVR support, `ψᵏ[Cone(π)]=k[Cone(π)]`.
- The first operation fixes every class, zero stays zero, and empty support has zero group.
- The two-variable Koszul class on A² has eigenvalue k², detecting codimension.
- A line-bundle class without restricted support has the usual kth tensor-power value.
- On the standard two-chart cover of P¹, h restricts to zero on both charts but `χ(h)=1`. This excludes replacing the strict comparison by groupwise Zariski gluing.

For separated regular finite-dimensional Noetherian X, identify `FᵖK₀^Y` with the degree-zero support-tower image, generated by supports of ambient codimension at least p inside Y. It has full and zero endpoints and is preserved by enlargement. Ambient codimension must not be replaced by codimension in Y. ([GS87, §5.1–5.2, printed 265–266](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf); [LiLiu.2021, Appendix B, pp.60–61, paragraph preceding (B.3)](https://www.math.columbia.edu/~chaoli/AIPF.pdf)).

*Needs:* §4.4, support tower; §3.5, regular dévissage.

Using the strict supported K₀ comparison and the resolution property deduced above, prove `FᵖK₀^Y⊗ℚ=⊕_{q≥p}K₀^Y`,`(q)`, with `0≤q≤dim` X, and `ψ^k=kᵖ` on `Gr_Fᵖ`. The resolution property is established from the standing hypotheses, rather than removed by gluing K₀ groups. ([GS87, Proposition 5.3, printed 266–267](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf); [Zhang.2021, AppendixB.1, printed971–973](https://archive.ymsc.tsinghua.edu.cn/pacm_download/21/12000-annals.2021.193.3.5.pdf)).

*Needs:* the strict operations and support filtration above; §6.2.5, rational projectors.

For ordinary separated regular finite-dimensional Noetherian schemes the rational supported product takes `Fᵃ×Fᵇ` into Fᵃ⁺ᵇ on intersected supports. Prove it by the Adams weight decomposition and multiplicativity in the corresponding scope. This target gives neither an integral inclusion nor the formal-scheme extension. ([GS87, Propositions4.11,5.3,5.5; Theorem8.3](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf); [LiLiu.2021, Appendix B, proof of Lemma B.8, p.62](https://www.math.columbia.edu/~chaoli/AIPF.pdf); [Zhang.2021, AppendixB.1](https://archive.ymsc.tsinghua.edu.cn/pacm_download/21/12000-annals.2021.193.3.5.pdf)).

*Needs:* the supported weight decomposition above; §6.1, products; the strict-operation multiplicativity above.

### 6.14 Duality involutions and finite transfers

Let R be a commutative ring, `P(R)` the split exact category of finitely generated projective R-modules of GeneralAlgebraicKTheory §3.2, and ω an invertible R-module, a finitely generated projective R-module of rank one at every prime. Use `TauCeti.FiniteProjectiveModules.dualFunctor` and `TauCeti.FiniteProjectiveModules.evalNatIso` for untwisted duality and its natural double-dual evaluation. Extend these to `D_ω=Hom_R(−,ω):P(R)^op→P(R)`: the natural identification `Hom_R(P,ω)≅Hom_R(P,R)⊗_Rω` shows that its values are finite projective, and additivity makes it exact for the split exact structures. Evaluation `P→D_ωD_ωP`, `p↦(φ↦φ(p))`, is a natural isomorphism, as follows locally by trivializing ω and applying the supplied double-dual evaluation.

For a small exact category E construct the equivalence of K-theory spectra `ν_E:K(E^op)→K(E)` induced by the isomorphisms of categories `S_n(E^op)≅S_n(E)^op`, `A_{ij}↦A_{n−j,n−i}`, which reverse the simplicial order, and by the identification of the nerve of an opposite category with the reversed nerve, composed with −1 so that `ν_E[X]=[X]` in K₀. GeneralAlgebraicKTheory compares `E^op` with E through the Q-construction (its §§2.1 and 2.6), not on K-theory spectra, and `ν_E` is constructed here because `δ_ω` below must be a morphism of spectra, to be smashed with coefficient spectra in the transfer comparison. The spectrum construction uses the iterated S-models of GeneralAlgebraicKTheory §5.11. For `r≥1` let `h_r:|iS^r(E^op)|→|iS^rE|` be the homeomorphism of the r-fold iterated S-models that reverses all r filtration directions and the nerve direction, and `σ_r:|iS^rE|∧S¹→|iS^{r+1}E|` the structure map. The suspension coordinate of `σ_r` is the simplex coordinate of the new S-direction, and the reversal reflects it: `h_{r+1}∘σ_r=σ_r∘(h_r∧ρ)`, with ρ the reflection of `S¹`, of degree −1. The maps `h_r` are therefore not the levels of a map of spectra. Over two levels `h_{r+2}∘σ_{r+1}∘(σ_r∧S¹)=σ_{r+1}∘(σ_r∧S¹)∘(h_r∧ρ∧ρ)`, and `ρ∧ρ` is the half-turn of the 2-sphere `S¹∧S¹` about the axis through the base point and the centre of the square, joined to the identity by the rotations `R_θ` about that axis, `0≤θ≤π`. Present the spectrum, in the sequential representation of GeneralAlgebraicKTheory §1.7, as the telescope of the desuspended suspension spectra of its even levels, and define `ν_E`, a map in the stable homotopy category, as the map of telescopes induced by the maps `h_{2k}`, `k≥1`, and the homotopies `σ_{2k+1}∘(σ_{2k}∧S¹)∘(h_{2k}∧R_θ)`, which run from `σ_{2k+1}∘(σ_{2k}∧S¹)∘(h_{2k}∧S²)` to `h_{2k+2}∘σ_{2k+1}∘(σ_{2k}∧S¹)`. Under the structure isomorphisms `h_r` induces `(−1)^r·π_nν_E` on `π_{n+r}` of level r; the normalization above is the case `r=1`: on the K-theory space `Ω|iS_•E|` the map `ν_E` is homotopic to `Ω(h_1)` followed by loop inversion. The composite `ν_{E^op}∘ν_E` has identities on the even levels and the full turns `R_θ`, `0≤θ≤2π`, as homotopies. The class of a full turn is `c·ι_k`, with c one element of `π₁` of the sphere spectrum and `ι_k` the map of the k-th term into the telescope, and `(c·ι_k)_k` is the image of `(−k·c·ι_k)_k` under `(a_k)_k↦(a_k−a_{k+1}∘Σi_k)_k`, with `i_k` the bonding maps; it therefore vanishes in the `lim¹` term of the Milnor sequence of the telescope, and the composite is the identity. By the same argument the two directions of rotation give the same `ν_E`. Prove that `ν_E` is natural in exact functors, that `ν_{E^op}∘ν_E≃id`, and that on K₁ it sends the class of an automorphism `g^op` of X in `E^op` to the class of `g⁻¹`. Define the duality involution `δ_ω=K(D_ω)∘ν_{P(R)^op}:K(R)→K(R)` as a morphism in the stable homotopy category, and write `δ_R` for `ω=R`. Prove `δ_ω∘δ_ω=id` from the evaluation isomorphism, and that an isomorphism `ω≅ω′` gives the equality `δ_ω=δ_{ω′}` in that category. Here and below, comparisons of these spectral morphisms are equalities in the stable homotopy category. On K₀, `δ_ω[P]=[Hom_R(P,ω)]`; for `ω=R` this is, under the comparison of the S-construction with the Q-construction of GeneralAlgebraicKTheory §5.9, the degree-zero duality of its §3.2. On K₁, `δ_R` sends the class of an automorphism g of P to the class of the automorphism `Hom_R(g⁻¹,R)` of `Hom_R(P,R)`, so `δ_R[u]=[u⁻¹]=−[u]` for a unit u. Through §2.5 these maps act on `K(Spec R)`.

*Needs:* GeneralAlgebraicKTheory §§1.7, 3.2, 5.3, 5.9 and 5.11, sequential representatives, ring K-theory, exact natural isomorphisms, the comparison `|iS_•A|≃BQA` of the S-construction with the Q-construction and K-theory spectra; GeneralizedCohomology G3.2, G3.4 and G3.6, presentation by telescopes of desuspended suspension spectra of levels and the spectral Milnor exact sequence; §2.5, affine comparison; Tau Ceti `TauCeti.ExactStructure.op`, the opposite exact structure, `TauCeti.FiniteProjectiveModules.dualFunctor`, `TauCeti.FiniteProjectiveModules.evalNatIso`.

Prove that under the comparison `BGL(R)⁺≃K(R)₀` of GeneralAlgebraicKTheory §3.14, carried to the S-construction by its §5.9, `δ_R` restricts to the map induced by the automorphism `g↦(gᵗ)⁻¹` of `GL(R)`. The comparison is built from the symmetric monoidal groupoid of finitely generated projective R-modules; there `D_R`, composed with inversion of isomorphisms, is `P↦Hom_R(P,R)`, `g↦Hom_R(g⁻¹,R)`, which on `Rⁿ` with the dual basis is `g↦(gᵗ)⁻¹`. This map sends `q_T(ρ)` to `q_T(ρ^∨)` for every connected pointed CW complex T and representation ρ of `π₁T`, so by the uniqueness up to weak homotopy in the universal lifting property of §6.4 it induces on every `K_m(R)`, `m≥1`, the operation that §6.4 attaches to the duality `ρ↦ρ^∨` of §6.3.4. Hence, for R regular noetherian of finite Krull dimension, `π_mδ_R` is the operation `ψ^{−1}` of §6.8 on `K_m(Spec R)` for every `m≥0`.

*Needs:* the duality involution above; GeneralAlgebraicKTheory §§3.12–3.14, plus/Q, and §5.9, the comparison of the S-construction with the Q-construction; §§6.3.4 and 6.4, the duality of representations and the universal lifting property; §6.8, scheme operations; §2.5, affine comparison.

Let `A→B` be a homomorphism of commutative rings making B a finitely generated projective A-module, and let `ω_{B/A}=Hom_A(B,A)`, a B-module through `(bφ)(y)=φ(by)`, be an invertible B-module. For P in `P(B)` the map `Hom_B(P,ω_{B/A})→Hom_A(P,A)`, `φ↦(p↦φ(p)(1))`, is an isomorphism natural in P, with inverse `α↦(p↦(y↦α(yp)))`. Hence restriction of scalars `res:P(B)→P(A)` satisfies `res∘D_{ω_{B/A}}≅D_A∘res^op` as exact functors `P(B)^op→P(A)`. Write `f_*=K(res):K(B)→K(A)`, the transfer of §2.3 for `f:Spec B→Spec A`. The naturality of ν and GeneralAlgebraicKTheory §5.3 give the equality `f_*∘δ_{ω_{B/A}}=δ_A∘f_*` in the stable homotopy category. Applying the derived smash product with any spectrum M gives `(f_*∧M)∘(δ_{ω_{B/A}}∧M)=(δ_A∧M)∘(f_*∧M)` in that category.

*Needs:* the duality involutions above; §2.3, finite transfers; GeneralAlgebraicKTheory §5.3, exact natural isomorphisms; StableHomotopyKTheory §5.10, derived smash product.

Let `A⊂B` be Dedekind domains, B finitely generated as an A-module, with fraction fields `F⊂E` and `E/F` separable. Then B is a finitely generated projective A-module: it is torsion-free, hence free over the localization of A at each maximal ideal, a principal ideal domain, and so projective. The inverse different `𝔡_(B/A)⁻¹={x∈E : Tr_(E/F)(xB)⊂A}` is mapped isomorphically onto `ω_{B/A}` by `x↦(y↦Tr_(E/F)(xy))`. Injectivity is the nondegeneracy of the trace form of a separable extension. For surjectivity, an A-linear map `B→A` extends to an F-linear map `E=B⊗_AF→F`, which is `Tr_(E/F)(x·−)` for a unique x∈E, and x lies in `𝔡_(B/A)⁻¹` because the map sends B into A. As a nonzero finitely generated B-submodule of E, `𝔡_(B/A)⁻¹` is free of rank one over the localization of B at each maximal ideal, a principal ideal domain, so it is invertible, and the transfer comparison above applies. Through this isomorphism the map `Hom_B(P,𝔡_(B/A)⁻¹)→Hom_A(P,A)` is composition with `Tr_(E/F)`, and `f_*∘δ_{𝔡_(B/A)⁻¹}≃δ_A∘f_*`. If `𝔡_(B/A)⁻¹` is principal, equivalently the different `𝔡_(B/A)` is, then `𝔡_(B/A)⁻¹=cB` for some `c∈E^×`, multiplication by c is an isomorphism `B≅𝔡_(B/A)⁻¹`, and so `δ_B≃δ_{𝔡_(B/A)⁻¹}` and `f_*∘δ_B≃δ_A∘f_*`, also after smashing with every spectrum M.

*Needs:* the transfer comparison above; Mathlib `Submodule.traceDual`, `FractionalIdeal.dual`, `differentIdeal`, `traceForm_nondegenerate`, `LinearMap.BilinForm.dualSubmoduleToDual_injective`, `Module.free_of_finite_type_torsion_free'` and `Module.projective_of_localization_maximal`.

**Checks.**

- For `ℤ⊂ℤ[i]`, `Tr(a+bi)=2a` and `Tr((a+bi)i)=−2b`, so `𝔡_(ℤ[i]/ℤ)⁻¹=½ℤ[i]` and the different `(2)` is principal; transfer commutes with the duality involutions.
- In `K₁(ℚ)=ℚ^×`, `δ_ℚ[2]=[1/2]`, which differs from `[2]`. Without the sign in `ν_E`, `δ_ℚ[ℚ]` would be `−1` in `K₀(ℚ)=ℤ`, which is not the class of a vector space.
- For `A=𝔽_p[t]⊂B=𝔽_p[t^{1/p}]` the extension of fraction fields is purely inseparable of degree p and `Tr_(E/F)=0`, so `{x∈E : Tr_(E/F)(xB)⊂A}` is all of E and composition with the trace is zero: the trace description needs separability. The transfer comparison still applies, since B is free over A on `1,s,…,s^{p−1}`, `s=t^{1/p}`, and `ω_{B/A}` is free over B on the functional reading the coefficient of `s^{p−1}`.
- If the class of `𝔡_(B/A)` in the class group of B is nontrivial, `δ_{𝔡_(B/A)⁻¹}[B]=[𝔡_(B/A)⁻¹]` and `δ_B[B]=[B]` differ in `K₀(B)`; the principal hypothesis is what replaces `δ_{𝔡_(B/A)⁻¹}` by `δ_B`.

### Examples

The support of a tensor product is the intersection of the supports; O gives the module unit. For the identity morphism the relative spectrum is zero. For the generic-point map of a DVR its relative spectrum is the residue-field spectrum with its `𝕂(O)`-module structure. For a closed immersion i, `i_*(i*y)=[O_Y]y`. On a field the K₀ action is multiplication by its rank, while two degree-one factors anticommute. The sheaf and matrix product comparisons must preserve these actual maps and their homotopies.

The auxiliary λ-product on positive degrees is zero. With `I=0` its unitalization is K₀. With `I=K₁`, `ψ²=−2λ²`; this agrees with `λ²[u]=−[u]`, `ψ²[u]=2[u]`. On `K₁(ℤ)`, odd ψᵏ fixes −1 and even ψᵏ kills it. The genuine degree-two product of unit classes instead satisfies `ψᵏ([u]·[v])=k²([u]·[v])`. For a line element L, `ψᵏ(L−1)`≡`k(L−1)` modulo F². On P², with `h=1−O(−1)`, `ψᵏh=kh−binom(k,2)h²`. The weight-one projection is `h+h²`/2; h alone is not a weight-one eigenvector and there is no corresponding integral splitting.

In the stable representation ring, the component of ψᵏ∞ at `GL_N` has character `ΣXᵢᵏ−N`. The component of γᵏ∞ is zero when `N<k` and at `N=k` has character `∏(Xᵢ−1)`. At GL₁, composition of ψᵏ and ψˡ gives `t^{kl}−1`. Test the universal iteration polynomial `λ²λ²=a₁a₃−a₄`. For the trivial group `R_A(1)=K₀(A)`; for C₂ over ℂ it is `ℤ[σ]`/`(σ²−1)`. In characteristic p, Frobenius on matrices gives ψᵖ. Thus `ψᵖ=id` on `R_{𝔽_p}(G)`, even for `p=2`. The reduced classifying map kills the trivial representation and records its rank in the separate K₀ component.

For a field, `F²_γK₁=0` and `K₂=F²_γK₂`. The upper γ-bound has `r=1`, giving vanishing in operation degree `k≥m+1`. A Dedekind domain has `F²_γK₀=0`. The denominator integers start `w₁=2` and `w₂=24`. Rationally `K₂(F)` has only weight two and `K₃(F)` has weights two and three. Positive K-groups of finite fields are torsion; their sharper integral Adams eigenvalues are supplied by KTheoryFiniteLocalFields, not deduced by rationalization. No low-weight vanishing conjecture or Milnor top-weight presentation is needed here.

For E of rank one its flag bundle is X; for `E=O²` it is `P¹_X`. The complete flag variety of kⁿ has dimension `n(n−1)`/2 and K₀ `rank n`!. For `E=O⊕O(1)` on P¹, its flag surface has `K₀=ℤ⁴`. Exterior powers give `λ²(O+O(1))=O(1)`. These tests compare the splitting construction with the existing sheaf exterior powers and retain negative virtual classes.

A constant discrete sheaf has hypercohomology H⁰ equal to its global sections; on a point `H^{−m}` of a pointed space is `π_m`. P¹ is K-coherent and the sheaf comparison retains `O(1)`. The line with doubled origin is also within the ample-family scope because its intersection `G_m` is affine and its diagonal is affine. The plane with doubled origin is excluded: its vector-bundle K₀ is ℤ and its perfect K₀ is ℤ². In relative support, check π₀ and π₁ using group-completed models rather than put a group law on arbitrary finite-rank pointed mapping sets. Empty support gives zero; full support has dimension bound d, and a proper support uses `D=max(dim X,dim U+1)`.

On P¹, `ψᵏ(1−O(−1))=k(1−O(−1))`; for a Dedekind ideal I, `ψᵏ(I−1)=k(I−1)`. Smooth X agrees with the smooth-factorization construction for singular X. For the dual numbers, `ψᵏ(1+aε)=1+kaε`. A regular curve has `F²_γK₀=0`, and rational K₁ has weights one and two; its weight-one part is global units. A finite-coefficient application additionally needs the integral endpoint decompositions and additive coefficient operations. In an extension of two weight-i endpoints, the Adams map can have a nonzero square-zero off-diagonal entry: the correct summand is a generalized weight space, with the same primitive-root independence.

For a line L, `θ²(L)=1+L`; for a trivial rank-c conormal `θᵏ=k^c`. Twisting by a trivial line makes the nonunital multiplication zero. The divisor resolution `O(−D)→O` gives `ψᵏ(1−L)=1−Lᵏ=(1−L)θᵏ(L)`. This fixes the conormal correction. A codimension-c trivial-conormal Gysin map raises Adams weight by c, so a rational point on a regular curve sends weight-one K₁ into weight two. The surface point sends its K₀ class into weight two. Finite étale transfer commutes with Adams after the stated multiplication by k; for the identity map the assertion is immediate.

On the coniveau page of a regular curve, Adams acts as ψᵏ on the generic group and kψᵏ on residue groups. A uniformizer satisfies `∂ψᵏ[π]=k=kψᵏ∂[π]`; this also fixes the residue shift in degree two. A length-c regular-sequence Koszul class has supported Adams eigenvalue `k^c`. Support codimension is ambient codimension; enlargement preserves it. Weighted rational products use addition of eigenweights. These degree-zero comparisons use global strict models supplied by §1.6 in the separated regular Noetherian scope.

### Dependencies

Layers 1–5, including §3.6’s determinant and unit comparison; GeneralAlgebraicKTheory Layers 3, 5–7 and §8.13; StableHomotopyKTheory Layers 5 and 7; EnhancedDerivedSheaves E5:cotangent-export for coherent derived polynomial operations; AlgebraicKTheory §1.2 and §§4.1–4.2, Mathlib group homology, Tau Ceti's bicomplex spectral sequences and Tau Ceti's directed-union group homology for §6.7's group hyperhomology, frame acyclicity, directed-union identification and van der Kallen stability; AlgebraicVectorBundles and the projective/flag geometry of AlgebraicModuliForArithmeticGeometry §§1.1–1.3. The unstable A¹ category, K-representability and the supported strict-to-perfect comparison are explicit targets here. The latter uses §1.6 to deduce the resolution property. The finite-coefficient construction in §6.9 uses the pointed-sheaf model and finite-cell K-coherence before applying CRT. Section 6.14 uses GeneralAlgebraicKTheory §1.7 for sequential representatives, and GeneralizedCohomology G3.2, G3.4 and G3.6 for telescopes of sequential spectra and the Milnor exact sequence.

## Layer 7: Chern characters and Riemann–Roch

### 7.1 The γ-filtration and cycle classes

The rank-augmented vector-bundle λ-ring is defined for quasi-compact schemes. The general degree-zero coniveau inclusion below uses Noetherian X; the higher-degree inclusion has the explicitly narrower regular finite-type-over-a-field ample-family scope.

For quasi-compact X apply the supplied γ-filtration to the rank-augmented special λ-ring K₀(Vect X). It is multiplicative, contravariant and has `F¹=ker` rank. Identify it with a filtration on perfect K₀ only where the resolution-property comparison is available; on affines use the low-degree owner's filtration. ([Weibel, Corollary II.8.8.2 (PDF p. 161)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé, Introduction (p. 488)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §§6.2.4 and 6.6, rank and γ-filtration; §2.5, perfect comparison.

Expose the following interface:

- `F^i_γK_0(X)`, an ideal of `K_0`(Vect X).
- `F^iF^j ⊆ F^{i+j}`; `F^{i+1} ⊆ F^i`; `F^0 = K_0`, `F^1 = ker(rank)`.
- `f^*(F^i_γK_0(X)) ⊆ F^i_γK_0(X')`.
- For `X = Spec` A, `F^i_γ` is the affine γ-filtration of §6.2.4.
- `gr^•_γK_0(X)`, a graded `H^0(X, ℤ)`-algebra.
- `F^1/F^2 ≅ Pic(X)` and `F^2 = SK_0(X)` (Layer 7).

**Checks.**

- For a field the rank kernel is zero.
- On P¹, with `h=1−[O(−1)]`, `F¹=ℤh` and `F²=0`.
- On P², `F²=ℤh²` and `F³=0`.
- On affines this is exactly the low-degree supplier's γ-filtration.
- Equality with the support filtration is asserted rationally in the regular finite-type scope; on general Noetherian X the map from vector-bundle K₀ only gives the stated inclusion.

Rank identifies gr⁰ with locally constant integers, while determinant identifies gr¹ with Pic(X), sending L to `[L]−1`. Thus `F²=ker(rank,det)`. Prove the rank/determinant ring formula `(a,L)(b,M)=(ab,L^{⊗b}⊗M^{⊗a})` by gluing the supplied determinant identities, including disconnected X. ([Weibel, Theorem II.4.7 (PDF p. 104)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Theorem II.8.1 (PDF p. 153)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* §6.2.4, affine determinant quotient; AlgebraicVectorBundles L0C, determinant gluing.

For Noetherian X the image of `F_γᵖK₀(Vect X)` in perfect K₀ lies in the codimension-support filtration. For regular finite-type schemes over a field with ample family, `F_γᵖK_m⊂F_cod^{p−m}K_m`, hence the full bound `F_γ^{m+d+1}=0`. The latter uses the Brown/coniveau comparison theorem, including its filtered enhancement. ([GS99, Introduction (p. 1)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [GS99, Theorem 4 (p. 51)](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf); [TT90, 2.1.2(e),(h), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §4.4, codimension tower; §§6.7–6.9, operations and coherence.

Generic-length classes give a surjection `Zᵖ(X)→gr_codᵖG₀(X)` for Noetherian X, `[V]`↦`[O_V]`. Divisors of rational functions vanish, so it factors through the codimension-p coniveau divisor quotient of §4.5. Identify that quotient with the usual CHᵖ only under the dimension-function hypothesis stated there. In the finite-dimensional coniveau setting identify it with the diagonal edge map; rational invertibility requires the later comparison hypotheses. ([Weibel, Proof of Corollary II.8.9.1 (PDF p. 163)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé, Proof of Théorème 5 iii) (p. 527)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §4.5, generic lengths and divisor quotient; SchemeAndStackFoundations §5.4, Chow groups.

### 7.2 Chow-valued Chern characters

First use smooth quasi-projective schemes over a field, where the Chow ring, Chern classes and splitting identities are supplied. Every assertion in a broader regular separated finite-dimensional Noetherian scope is conditional on those same intersection-theory interfaces at that scope. The integral leading-Chern-class identity below is proved here from the supplied geometric Chern classes; no broader supported-Chern supplier is assumed.

Compare SchemeAndStackFoundations §5.7’s geometric Chern character on vector-bundle K₀ and coherent G₀ with π₀ of the perfect and coherent spectra defined here, using the resolution and Cartan equivalences in their stated scopes. Prove that the comparison respects those equivalences and the geometric line, rank and determinant normalizations. The ring map, its Newton-polynomial components, pullback and coherent interpretation are supplied by §§5.4 and 5.7; the new content is compatibility with the spectral K/G realizations and the Adams operations below. Start on smooth quasi-projective varieties over a field. Any broader regular separated finite-dimensional realization has the equally broad Chow/Chern supplier contract as an explicit hypothesis. ([Weibel, II.4, Chern character (PDF p. 108)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Borel–Serre, §6 (p. 112)](http://www.numdam.org/item/10.24033/bsmf.1500.pdf)).

*Needs:* SchemeAndStackFoundations §5.7, geometric character; §§2.5–2.6, resolution and Cartan.

Expose the following interface:

- The geometric Chern character agrees with the character transported to π₀ of perfect K under the vector-bundle comparison.
- The coherent geometric character agrees with the π₀ G interpretation under the supplied Cartan and Euler comparisons.
- For `k≥1`, the degree-n geometric character of ψᵏx is `kⁿch_n(x)`, under these realization comparisons.

**Checks.**

- The character of a trivial rank-r bundle is r.
- On P¹, `ch(O(n))=1+n[pt]` and `ch(1−O(−1))=[pt]`.
- On P², the point Koszul resolution gives `ch(O_pt)=(1−e^{−h})²=h²`.
- For `L⊕L` with `a=c₁L`, the total Chern class is `(1+a)²` but the character is 2eᵃ; these are different constructions.
- The nth component kills `F^{n+1}_γ` and weights other than n; on Fⁿ it equals `(−1)^{n−1}c_n`/`(n−1)`!.

For `k≥1`, `ch_n(ψ^kx)=kⁿch_n(x)` and `c_n(ψ^kx)=kⁿc_n(x)`. Consequently the rational Chern character is graded for Adams weights. The Chern-class formula is a polynomial scaling identity; `c_n` itself is not an additive map on K₀. ([Weibel, Proposition II.4.11.3 (PDF p. 107)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the character comparison above; §§6.6 and 6.8, λ/Adams operations.

Prove the leading Chern-class identity: for an integral codimension-i subvariety, `i≥1`, of smooth quasi-projective X over a field, `c_j(O_Z)=0` for `1≤j<i` and `c_i(O_Z)=(−1)^{i−1}(i−1)![Z]`. Equivalently the leading rational ch component is `[Z]`. The divisor resolution `O(−D)→O` fixes the positive sign at `i=1`. ([Weibel, Ex. II.8.7 (PDF p. 165)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Weibel, Proof of Corollary II.8.9.1 (PDF p. 163)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the character comparison above; §7.1, cycle classes; SchemeAndStackFoundations §5.7, geometric Chern classes.

For smooth quasi-projective X over a field, ch:`K₀(X)_ℚ≃CH*(X)_ℚ` is a graded ring isomorphism. Identify `gr_γⁱ`, Adams weight i, `gr_codⁱ` and CHⁱ rationally, with equal rational filtrations and `c_i` factor `(−1)^{i−1}(i−1)`!. State the integral comparison only modulo Soulé's `𝒮_d`; no integral Chow/γ-graded isomorphism is claimed. ([Weibel, Corollary II.8.9.1 (PDF p. 162)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé, Théorème 4 iv) (p. 521)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(h), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the leading-class identity above; §7.1, cycle quotient and filtrations; §6.9, weights.

### 7.3 The γ-valued Chern character

For the rank-split augmented special λ-rings and nonunital λ-modules used here, with full γ-filtration finite rationally, define the γ-Chern character by the Newton polynomials in `γⁱ(x−rank x)`, divided by i! in `gr_γⁱ`. Use the canonical locally constant trivial-bundle rank section; for a general augmentation include a λ-section as input. Prove operation compatibility and rational weight/graded isomorphism through the full bounded weighted λ-module theorem. Higher Chow or motivic Chern characters are separate targets of their owner. ([Soulé, 7.1 (p. 532)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427)).

*Needs:* §6.2.2, Newton polynomials; §§6.2.4–6.2.5, augmented filtration and weight splitting; §6.9, finite rational bounds.

Expose the following interface:

- For regular noetherian finite-dimensional X with an ample family and the stated finite full γ-filtration, `ch: K_m(X) → ⊕_i gr^i_γK_m(X) ⊗ ℚ`.
- For regular noetherian finite-dimensional X with an ample family and the stated finite full γ-filtration, ch is additive.
- For regular noetherian finite-dimensional X with an ample family and the stated finite full γ-filtration, `ch(xy) = ch(x)ch(y)` for the product on `K_*(X)`.
- For regular noetherian finite-dimensional X with an ample family and the stated finite full γ-filtration, `ch_i ∘ ψ^k = k^ich_i`.
- For regular noetherian finite-dimensional X with an ample family and the stated finite full γ-filtration, `ch ⊗ 1` is an isomorphism `K_m(X)_ℚ ≅ ⊕gr^i_γK_m(X)_ℚ`.
- For both X and X′ regular noetherian finite-dimensional with ample families and the stated finite full γ-filtrations, ch commutes with `f^*`.

**Checks.**

- Zero maps to zero and the zeroth component is the augmentation.
- A line element maps to `Σ(ℓ−1)ⁱ`/i! in the associated graded.
- On P², for `h=1−O(−1)`, the second component is −h²/2, which is not integral.
- The γ-graded/Chow comparison carries this character to the ordinary rational Chern character.

### 7.3a Chern classes with values in a cohomology theory

Chern classes out of higher K-theory are constructed here once, for every cohomology theory satisfying the two conditions below; a particular theory is an instance, not an input. The two conditions are hypotheses carried by the structure that packages a theory; every instance proves them, K-cohomology at the end of this section and each other theory in the roadmap that uses or owns it, as set out under Scope and ownership, and no statement of this section is assumed. Homotopy invariance `H*(X,Γ)≅H*(A¹_X,Γ)` is not assumed: the universal classes are sheafified on the pointed-sheaf model of §6.7 rather than transported from affine schemes by Jouanolou's device, so theories without it, such as the logarithmic de Rham–Witt complexes, are covered. The scopes are: every commutative ring A, through `Spec A` and the operations on `BGL(A)⁺` of §6.4; Noetherian schemes of finite Krull dimension, through §§4.1–4.3 and the pointed-sheaf model of §6.7; finite coefficients, products and compatibility with the λ-operations for every commutative ring and in the K-coherent scope of §6.7, that is, regular Noetherian schemes of finite dimension with an ample family; supports in that K-coherent scope. Indices are ordered (weight, K-degree), as fixed in the conventions. ([Schneider, §4, Remark on p.17 and Remark on p.29](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf); [Weibel, V.11 (PDF pp. 459–469)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Gillet.1980](https://www.ams.org/bull/1980-03-02/S0273-0979-1980-14828-4/); [Gillet.1981, §2, pp.215–234](https://doi.org/10.1016/S0001-8708(81)80006-0)).

Fix an essentially small full subcategory 𝒱 of schemes containing every scheme smooth and quasi-projective over one of its members, among them every open subscheme of a member with quasi-compact inclusion, for instance the smooth quasi-projective schemes, the smooth schemes of finite type, or the schemes of finite type, over a fixed quasi-compact base. On a quasi-separated member every quasi-compact open, in particular every affine open, has quasi-compact inclusion and so is a member, and every vector bundle is trivial on a cover by such opens. T1 and T2 are stated for quasi-separated terms, and the targets below use only such opens, the schemes `GL_N^k×X`, projective bundles and flag bundles, all smooth and quasi-projective over X. On a member that is not quasi-separated the opens with quasi-compact inclusion need not trivialise a line bundle (Checks). 𝒱 carries the big Zariski topology restricted from Mathlib's `AlgebraicGeometry.Scheme.zariskiTopology`. A *theory* on 𝒱 consists of complexes `Γ(i)`, `i∈ℤ`, of abelian Zariski sheaves on 𝒱; products `Γ(i)⊗ᴸΓ(j)→Γ(i+j)` and a unit `ℤ→Γ(0)` that are associative, unital and graded-commutative in the derived category; and a first Chern class `c₁:O^×[−1]→Γ(1)` there, the units placed in degree one. A theory on a finer topology, such as the étale one, enters through its derived direct image to the Zariski topology. Weights run over ℤ because the projective bundle formula involves negative ones: for the étale twists of `ℤ/m`, `H²(P¹_X,ℤ/m)` contains `H⁰(X,μ_m^{⊗−1})·ξ`. For a simplicial scheme `X_•` whose terms are members of 𝒱 or disjoint unions of members, `H^n(X_•,Γ(i))=Hom(ℤ[X_•],Γ(i)[n])` in the derived category, where `ℤ[X_•]` is the normalized complex of the free abelian sheaves on the terms, a disjoint union contributing the direct sum over its members; on a scheme this is Zariski hypercohomology, and cup products come from the products and the diagonal. A line bundle L, a class in `H¹(X,O^×)=H²(X,O^×[−1])`, thus has `c₁(L)∈H²(X,Γ(1))`, and a unit `u∈H⁰(X,O^×)=H¹(X,O^×[−1])` has `c₁(u)∈H¹(X,Γ(1))`. ([Schneider, §4, cohomology of simplicial schemes on p.14, (II) on p.18 and the graded form on p.29](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf); [Weibel, Example V.11.10 (PDF p. 464)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Gillet.1981, Definition 1.1, p.205, and the extension to simplicial schemes on p.206](https://doi.org/10.1016/S0001-8708(81)80006-0)).

A theory satisfies two conditions:

- *Projective bundle condition.* For X in 𝒱, `n≥1`, `π:P^n_X→X` and `ξ=c₁(O(1))`, O(1) the tautological quotient line bundle, the map `(x_a)↦Σ_a π*x_a∪ξ^a` is an isomorphism `⊕_{a=0}^{n}H^{k−2a}(X,Γ(i−a))→H^k(P^n_X,Γ(i))` for all k and i.
- *Divisor condition.* Let `Y_•→X_•` be a morphism of simplicial schemes with terms in 𝒱, smooth in each degree, and `ι:D_•→Y_•` a simplicial closed subscheme with terms in 𝒱 that is in each degree p an effective Cartier divisor smooth over `X_p`, with `D_p` the inverse image of `D_q` under every structure map `Y_p→Y_q`, so that the `O(D_p)` form a line bundle `O(D_•)` on `Y_•`. If `a∈H^k(Y_•,Γ(i))` has `ι*a=0`, then `a∪c₁(O(D_•))=0`.

On a constant simplicial scheme this is the condition for a smooth divisor on a scheme. It is required on simplicial schemes because T1 applies it to `P(E″)_•⊂P(E)_•`, for a sub-line bundle L of a bundle E on `X_•` and `E″=E/L`, and vanishing on each term of a simplicial scheme does not imply vanishing on it (Checks). Prove that a theory satisfies the divisor condition when it has Gysin maps `ι_*:H^{k−2}(D_•,Γ(i−1))→H^k(Y_•,Γ(i))` for such simplicial divisors, with `c₁(O(D_•))=ι_*1` and the projection formula `ι_*(ι*a∪z)=a∪ι_*z`. Gysin maps chosen on each term in the derived category need not assemble along the structure maps; the K-cohomology instance below obtains them from an isomorphism of sheaves. ([Schneider, §4, (III) on p.19 and (IV) on p.20, the latter stated there for schemes](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf); [Jannsen.1988, proof of Theorem 6.12, data iii) and axioms A1, A2 and A4, p.242](https://epub.uni-regensburg.de/26684/1/jannsen12.pdf); [Weibel, Definition V.11.14 (v), the Gysin isomorphism and projection formula of a twisted duality theory (PDF pp. 468–469)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

Gillet's hypotheses differ from these two conditions: there a theory is a twisted duality theory over a fixed base, with homology, Gysin isomorphisms for closed immersions of smooth schemes induced by maps of complexes, homotopy invariance and a projective bundle formula stated in homology, and its first Chern class is only a natural transformation on Picard groups, not a morphism `O^×[−1]→Γ(1)`. ([Gillet.1981, Definition 1.2, pp.206–208](https://doi.org/10.1016/S0001-8708(81)80006-0)).

*Needs:* Mathlib `AlgebraicGeometry.Scheme.zariskiTopology`, `CategoryTheory.Sheaf.H`, `DerivedCategory`, `CategoryTheory.Abelian.DoldKan.equivalence`; EnhancedDerivedSheaves §§0.1–0.4, K-flat replacements and the derived tensor product on a ringed site; AlgebraicVectorBundles L0B–L0C, finite locally free sheaves.

**T1. Classes of vector bundles.** For every simplicial scheme `X_•` with quasi-separated terms in 𝒱 and every vector bundle E on it, of locally constant rank r, construct unique classes `c_i(E)∈H^{2i}(X_•,Γ(i))`, with `c₀(E)=1` and `c_i(E)=0` on the part of `X_•` where `i>r`, natural under pullback, equal to the given first Chern class on line bundles, and satisfying the Whitney sum formula `c_t(E)=c_t(E′)c_t(E″)` for short exact sequences. On each open and closed simplicial subscheme where r is constant they are determined by `Σ_{i=0}^{r}(−1)^i π*c_i(E)∪ξ^{r−i}=0` on `π:P(E)→X_•`, `ξ=c₁(O(1))`, using the projective bundle formula over `X_•`, which follows from the projective bundle condition by Zariski-local triviality and descent. The tensor formula `c₁(L⊗M)=c₁(L)+c₁(M)` holds because `c₁` is a morphism of sheaves of groups. By the splitting principle over flag bundles, `[E]↦(rank E,c_t(E))` is a homomorphism of augmented λ-rings from K₀ of vector bundles on `X_•` to `H⁰(X_•,ℤ)×(1+∏_{i≥1}H^{2i}(X_•,Γ(i))tⁱ)`, the rank being a locally constant integer, with the λ-structure given by the universal polynomials of §6.2.2; in particular `c_t(E⊗F)` is the universal tensor polynomial in `c_t(E)` and `c_t(F)`. ([Schneider, §4, Proposition on p.19, Chern classes on p.20 and Proposition on p.21](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf); [Jannsen.1988, Theorem 6.12, pp.241–242, and Proposition 6.13, pp.242–243](https://epub.uni-regensburg.de/26684/1/jannsen12.pdf); [Weibel, Definition V.11.5 and Example V.11.5.1 (PDF pp. 462–463)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Gillet.1981, Definition 2.1 and Theorem 2.2, pp.215–217, with the Whitney and tensor formulas on pp.223–224](https://doi.org/10.1016/S0001-8708(81)80006-0); [Gillet.1981, Lemma 2.4, p.219, for terms smooth over the base, Definition 2.8, p.221, whose relation carries no signs under its convention for ξ, and the λ-ring of Definition 2.27, p.231](https://doi.org/10.1016/S0001-8708(81)80006-0)).

*Needs:* the two conditions above; §6.2.2, universal λ-polynomials; §6.6 and AlgebraicModuliForArithmeticGeometry §1.3, flag bundles and the splitting principle.

**T2. Universal classes.** For a quasi-separated X in 𝒱 let `B_•GL_{N,X}` be the simplicial scheme with terms `GL_N^k×X` and `E_N` its universal bundle. Since `E_{N+1}` restricts to `E_N⊕O` along `GL_N⊂GL_{N+1}`, the classes `c_i(E_N)` form stable universal classes `c_i∈lim_N H^{2i}(B_•GL_{N,X},Γ(i))`, natural in X. For a commutative ring A, the A-points `BGL_N(A)×Spec A→B_•GL_{N,A}` carry them to group hypercohomology classes in `H^{2i}(GL_N(A);RΓ(Spec A,Γ(i)))`. ([Weibel, Universal Elements V.11.2.3 (PDF p. 460), Lemma V.11.6 and Corollary V.11.7 (PDF p. 463)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Schneider, §4, universal classes on p.21 and Remark on p.22](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf); [Gillet.1981, Definition 2.8 and the classes for the sheaf of groups `GL_n(O_X)` on p.221, and their stability on p.225](https://doi.org/10.1016/S0001-8708(81)80006-0)).

*Needs:* T1; Mathlib `groupCohomology` and `Matrix.GeneralLinearGroup`.

**T3. Chern classes on K-groups.** For X in 𝒱 affine or Noetherian of finite Krull dimension, `i≥1` and `j≥0`, construct `c_{i,j}:K_j(X)→H^{2i−j}(X,Γ(i))`, natural in X and additive for `j≥1`.

- For `X=Spec A`, A a commutative ring, and `j≥1`, `c_{i,j}` is the Hurewicz map `K_j(A)=π_jBGL(A)⁺→H_j(GL(A);ℤ)`, followed by the identification `H_j(GL(A);ℤ)=colim_N H_j(GL_N(A);ℤ)` of §6.7 and the slant product with the classes of T2.
- For X Noetherian of finite Krull dimension, the stable classes give a morphism, in the homotopy category of pointed simplicial sheaves of §6.7, from `ℤ×ℤ_∞BGL` to the Dold–Kan Eilenberg–MacLane sheaf of the truncation `τ^{≤2i}Γ(i)[2i]`, natural on affine opens through the integral completion. Then `c_{i,j}` is the induced map on `H^{−j}(X,−)`, precomposed with the augmentation `K_j(X)→H^{−j}(X,ℤ×ℤ_∞BGL)` of §§4.3 and 6.7 and followed by the truncation map. On affine X the two definitions agree.
- In the K-coherent scope and for closed `Y⊂X`, the same morphism and §6.7's identification `K_j^Y(X)≅H^{−j}_Y(X,ℤ×BGL⁺)` give `c_{i,j}:K_j^Y(X)→H^{2i−j}_Y(X,Γ(i))`, natural for maps of pairs and compatible with support enlargement and with forgetting the support.

Additivity for `j≥1` holds because cup products of positive-degree classes vanish on Hurewicz images. ([Weibel, Lemma V.11.3, Construction V.11.3.1 and Proposition V.11.8 (PDF pp. 460–461 and 463)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Schneider, §4, Remark on p.17 and Lemma on pp.22–24](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf); [HuberWildeshaus, Appendix B, Theorem B.3.7, p.116](https://www.maths.tcd.ie/EMIS/journals/DMJDMV/vol-03/03.pdf); [Gillet.1981, Proposition 2.15, p.226, Definition 2.22, pp.228–229, Lemma 2.23, p.229, and Lemmas 2.25–2.26, pp.229–231](https://doi.org/10.1016/S0001-8708(81)80006-0)).

*Needs:* T2; §§4.1–4.3, Brown–Gersten descent, Godement hypercohomology and its augmentation; §6.4, the operations on `BGL(A)⁺`; §6.7, the pointed-sheaf model, integral completion, directed-union identification and K-coherence; StableHomotopyKTheory §§3.12 and 3.25, the plus construction.

**T4. Finite coefficients.** Let the `Γ(i)` be complexes of `ℤ/m`-module sheaves, `m≥2`, and put `K_j(X;ℤ/m)=π_j(𝕂(X)/m)`. For `j≥2` construct `c_{i,j}:K_j(X;ℤ/m)→H^{2i−j}(X,Γ(i))`: for a commutative ring, from the mod-m Hurewicz map `[P_j(m),BGL(A)⁺]→H_j(GL(A);ℤ/m)` and the slant product with the classes of T2, which take values in `ℤ/m`-modules; in the K-coherent scope, also with supports, through §6.9's comparison `[P_j(m)∧C_Y,ℤ×BGL⁺]≅π_j(𝕂(X on Y)/m)`. Here `P_j(m)` is the two-cell space of §6.9 of dimension j and modulus m. Prove:

- the integral classes factor as `K_j(X)→K_j(X;ℤ/m)→H^{2i−j}(X,Γ(i))` for `j≥2`;
- the coefficient classes are additive except for `j=2` and m even, where `c_{i,2}(a+b)=c_{i,2}(a)+c_{i,2}(b)+(m/2)c_{i,2}({∂a,∂b})`, with `{∂a,∂b}∈K₂(X)` the product of the Bocksteins. This rests on the mod-m Hurewicz map of an H-space, which is additive in degrees at least three and in degree two for odd m, and has the correction `(m/2)h₂({∂α,∂β})` in degree two for even m; that statement is proved here;
- for a family of theories `Γ_m`, `m≥2`, with reductions `Γ_{qr}(i)→Γ_q(i)` that respect products and `c₁` and identify `Γ_q(i)` with `Γ_{qr}(i)⊗ᴸ_{ℤ/qr}ℤ/q`, the sequence `0→ℤ/q→ℤ/qr→ℤ/r→0` gives triangles `Γ_q(i)→Γ_{qr}(i)→Γ_r(i)→Γ_q(i)[1]`. For `j≥3` the coefficient classes commute with the maps this sequence induces on K-groups and on cohomology, and carry the K-theory Bockstein `K_j(X;ℤ/r)→K_{j−1}(X;ℤ/q)` to the connecting map.

([Weibel, Finite coefficients V.11.3.2 (PDF pp. 461–462)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé.1979, II.2.2–II.2.3, pp.260–261](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0055/LOG_0021.pdf); [WeibelChern, Proposition 1.1 and Theorem 1.2, pp.4–5; Lemma 2.3 and Proposition 2.4, p.10; Proposition 2.8, p.12](https://sites.math.rutgers.edu/~weibel/archive/papers-dir/chernclass.pdf)).

*Needs:* T3; §6.9, the two-cell spaces and the coefficient Moore comparison; StableHomotopyKTheory §§7.1–7.4, Moore coefficients and Bockstein sequences.

**T5. Low degrees.** For X as in T3, `c_{i,0}` composed with `K₀(Vect X)→K₀(X)` is the class `c_i` of T1, extended to virtual bundles by the Whitney formula; for a commutative ring this defines `c_{i,0}` on `K₀(A)`. For `x∈K₁(X)`, `c_{1,1}(x)=c₁(det x)`, where `det:K₁(X)→H⁰(X,𝒦₁)→H⁰(X,O^×)` is the determinant of §§3.6 and 4.3. ([Weibel, Examples V.11.9 and V.11.10 and Remark V.11.11.1 (PDF pp. 463–465)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Gillet.1981, Lemma 4.9, p.250, for `c_{1,1}` over a field with values in K-cohomology](https://doi.org/10.1016/S0001-8708(81)80006-0)).

*Needs:* T1 and T3; §§3.6 and 4.3, determinant and units; §6.7, classifying cocycles of vector bundles.

**T6. Product formula.** For `x∈K_{j₁}(X)`, `y∈K_{j₂}(X)`, `j₁,j₂≥1` and `i≥1`,

`c_{i,j₁+j₂}(x·y)=Σ_{i₁+i₂=i, i₁,i₂≥1} −(i−1)!/((i₁−1)!(i₂−1)!)·c_{i₁,j₁}(x)∪c_{i₂,j₂}(y)`,

for every commutative ring with Loday's product of §6.4 and in the K-coherent scope with the product of §6.1. In particular `c_{1,j}` kills products of positive-degree classes. The proof computes the bilinear coefficient of the tensor polynomial of T1 on `B_•GL_r×B_•GL_s` and uses that decomposable classes vanish on Hurewicz images. With `ℤ/m` coefficients, for the product of an integral class with a coefficient class, and for a product of two coefficient classes induced by a map `P_{j₁+j₂}(m)→P_{j₁}(m)∧P_{j₂}(m)` of degree one on the top cell (such maps exist for m odd and for `4|m`), the same formula holds for m odd. For m even it holds when no factor is a coefficient class of K-degree two outside the image of integral K₂, and in weight `i=2`; for `m=2` and weight at least three the mod-2 Bott element contributes a correction term. ([Schneider, §4, Lemmas on pp.26–27 and Proposition on p.28](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf); [Weibel, Lemma V.11.3 and Exercise V.11.3 (PDF pp. 461 and 469)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Soulé.1979, Théorème 1, p.262](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0055/LOG_0021.pdf); [WeibelChern, (3.1) and Theorem 3.2 (i), (i′) and (ii), p.13; Theorem 3.3, p.14](https://sites.math.rutgers.edu/~weibel/archive/papers-dir/chernclass.pdf); [Gillet.1981, Lemma 2.25, pp.229–230, and Lemma 2.32, pp.232–233](https://doi.org/10.1016/S0001-8708(81)80006-0)).

*Needs:* T1–T4; §6.1, products; §6.4, Loday's product; §§6.7–6.8, comparison of the matrix tensor pairing with the K-product.

**T7. Morphisms of theories.** A morphism `φ:Γ→Γ′` of theories on 𝒱, that is, morphisms `Γ(i)→Γ′(i)` in the derived category compatible with products, units and first Chern classes, sends `c_i(E)` to `c′_i(E)`, the universal classes to the universal classes and `c_{i,j}` to `c′_{i,j}`, with supports and finite coefficients wherever T3 and T4 define them. ([Weibel, Examples V.11.12 (PDF pp. 465–466)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* T1–T4, in particular the uniqueness in T1.

**T8. Adams operations and the Chern character.** For `k≥1`, `c_{i,j}∘ψ^k=k^i c_{i,j}` on `K_j`, `j≥0`, for every commutative ring with the operations of §6.4 and in the K-coherent scope with those of §6.8. If the `Γ(i)` are complexes of sheaves of ℚ-vector spaces, put `ch_{i,j}=(−1)^{i−1}c_{i,j}/(i−1)!` for `i,j≥1`, the sign Newton's formula gives, so that `ch_{1,j}=c_{1,j}`. Then `ch_{i,j₁+j₂}(x·y)=Σ_{i₁+i₂=i}ch_{i₁,j₁}(x)∪ch_{i₂,j₂}(y)` wherever T6 holds, `ch_{i,j}` vanishes on the rational Adams weight spaces of §6.9 of weight other than i, and in the scope of §7.3 it factors through §7.3's γ-valued character as `K_j(X)_ℚ→gr^i_γK_j(X)_ℚ→H^{2i−j}(X,Γ(i))`. ([Schneider, §4, Lemma on pp.20–21, Proposition on p.25 and Corollary on p.28](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf); [Soulé.1979, Remarques, p.265](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0055/LOG_0021.pdf); [HuberWildeshaus, Theorem B.3.7, p.116](https://www.maths.tcd.ie/EMIS/journals/DMJDMV/vol-03/03.pdf); [Gillet.1981, Definition 2.34 and Proposition 2.35, pp.233–234, whose proof prints the sign of `ch_{i,p}` as `(−1)^i`](https://doi.org/10.1016/S0001-8708(81)80006-0)).

*Needs:* T1, T3 and T6; §§6.4 and 6.8, Adams operations; §6.9, rational weights; §7.3, the γ-valued Chern character.

The following hold for particular theories only with more structure or with a factor, and are not asserted for a general theory. Compatibility with transfer: for étale classes with finite coefficients and a finite separable field extension, the source proves only `i·(c_{i,j}(Nx)−N c_{i,j}(x))=0`. Pushforward along a closed immersion needs Gysin maps and purity on the theory, as in a twisted duality theory, and then holds rationally on γ-graded pieces, with the weight raised by the codimension. The boundary of a localization sequence carries a factor depending on the weight: for a Dedekind domain the source proves `∂∘c_{i,j}=(1−i)c_{i−1,j−1}∘∂` on finite-coefficient classes, with one exception for `m=2` in weight three. ([WeibelChern, Propositions 4.2 and 4.4, pp.20 and 22](https://sites.math.rutgers.edu/~weibel/archive/papers-dir/chernclass.pdf); [Weibel, Definition V.11.14 (PDF pp. 468–469)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [HuberWildeshaus, Theorem B.3.7, p.116](https://www.maths.tcd.ie/EMIS/journals/DMJDMV/vol-03/03.pdf)).

On smooth quasi-projective schemes over a field, which form a category 𝒱 as above, K-cohomology `Γ(i)=𝒦_i[−i]`, with the K-sheaves of §4.3, the products of §6.1 and `c₁` induced by `O^×→𝒦₁`, is a theory: prove the projective bundle condition from §5.5 through the Gersten resolution of §4.6, and the divisor condition from the Gysin map of a divisor and the projection formula. For a smooth divisor `ι:D→Y` the Gersten resolutions give purity, `Rι^!𝒦_i≅𝒦^D_{i−1}[−1]` on D, where `ι^!` takes sections supported on D. Both sides are single sheaves up to shift, and the isomorphism, the localization boundary followed by dévissage, commutes with the inverse images along the structure maps of a simplicial divisor as in the divisor condition; so the Gysin maps and the projection formula hold on simplicial schemes. Its classes on K₀ are the Chow-valued Chern classes of §7.2 under Bloch's formula `H^i(X,𝒦_i)≅CH^i(X)` of §4.6. ([Weibel, Example V.11.9 (PDF pp. 463–464)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Schneider, §4, examples on p.29](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf); [Gillet.1981, Example 1.4 (ii), p.209, with `Γ(i)=𝒦_i` unshifted and classes in degree i, and its projective bundle formula, Theorem 8.10, pp.286–287](https://doi.org/10.1016/S0001-8708(81)80006-0)).

*Needs:* T1 and T5; §4.3, K-sheaves; §4.6, Gersten resolution and Bloch's formula; §5.5, projective bundle formula; §6.1, products; §7.2, Chow-valued Chern classes.

**Checks.**

- For a unit `u∈H⁰(X,O^×)`, `c_{1,1}([u])=c₁(u)` in `H¹(X,Γ(1))`, by T5.
- For units a and b, `c_{2,2}({a,b})=−c₁(a)∪c₁(b)`, by T6 with `i₁=i₂=1`.
- For units a, b and c, `c_{3,3}({a,b,c})=2c₁(a)∪c₁(b)∪c₁(c)`. T6 applied to `{a,b}·[c]` leaves only `(i₁,i₂)=(2,1)`, with coefficient `−2!/(1!0!)` times `c_{2,2}({a,b})=−c₁(a)∪c₁(b)`, since `c_{1,2}({a,b})=0` and `c_{2,1}([c])=0`: the class of c comes from `GL₁`, and `c₂` of a line bundle vanishes.
- On `P²_X`, `c_{2,0}(2[O(1)])=ξ²` while `c_{2,0}([O(1)])=0`, so the second Chern class is not additive on K₀ when `1≠0` in `H⁰(X,Γ(0))`; additivity in T3 is for `j≥1` only.
- Vanishing on every term does not give vanishing on a simplicial scheme. For the étale theory `Γ(i)=Rε_*μ_2^{⊗i}` on the smooth quasi-projective schemes over a separably closed field k of characteristic other than 2, `H²(B_•(ℤ/2)_k,Γ(0))=H²(ℤ/2;ℤ/2)=ℤ/2`, while every term of `B_•(ℤ/2)_k` is a finite disjoint union of copies of `Spec k` and has `H²=0`. So the vanishing that the divisor condition asserts cannot be checked on the terms of a simplicial scheme such as `B_•GL_{N,X}`.
- On `X=Spec k⊔Spec k`, a bundle E of rank 1 on the first point and 2 on the second has `rank E=(1,2)∈H⁰(X,ℤ)=ℤ²`, which is not an integer, so a target with first factor ℤ has no value for `[E]`; the defining relation of T1 holds on the two points separately, with r=1 and r=2.
- Over a field k let `Y=Spec k[x₁,x₂,…]/(x_ix_j)_{i≠j}`, infinitely many lines through the origin, and let X be Y with its origin doubled, glued along `Y∖{0}`, the disjoint union of the punctured lines. X is of finite type over Y and is not quasi-separated. An open of X with quasi-compact inclusion that contains one origin contains all but finitely many of the lines through it, so its trace on the other copy of Y is quasi-compact only if it contains the other origin as well. The line bundle glued from the two copies of O by the unit equal to `x_i` on the i-th punctured line is trivial on no open with quasi-compact inclusion that contains an origin: such an open contains both copies of the i-th line for all large i, and a trivialisation there gives units of `k[x_i]`, that is constants `a,b∈k^×`, with `a=x_i·b` on the punctured line. So no cover of X by opens with quasi-compact inclusion trivialises it, which is why T1 and T2 are stated for quasi-separated terms.

### 7.4 Euler transfers and geometric Riemann–Roch

For the Euler transfer use proper morphisms of Noetherian schemes, perfect for the K-version. For Chow-valued GRR and its Hirzebruch consequence use proper morphisms between smooth quasi-projective varieties over a field, the scope of SchemeAndStackFoundations §5.8. That supplier does not give Chow-valued GRR over an arithmetic base.

Compare π₀ of the constructed proper G-transfer with `[F]`↦`Σ_q(−1)^q`[`R^qf_*F`]. For proper perfect f, compare the K-transfer with the same class under Cartan; closed-immersion direct image is underived. This identifies the geometric Euler pushforward used in Riemann–Roch with the actual K/G map. ([Weibel, Example II.8.2.3 (PDF p. 155)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Borel–Serre, §5d (p. 110)](http://www.numdam.org/item/10.24033/bsmf.1500.pdf)).

*Needs:* §2.3, spectrum transfers; §2.6, Cartan; SchemeAndStackFoundations §5.7, geometric Euler transfer.

For proper maps of smooth quasi-projective varieties over a field, geometric GRR becomes `ch(f_*x)td(T_Y)=f_*(ch(x)td(T_X))` for the K-transfer just compared. Here td has root a/`(1−e^{−a})`, with denominators 2,12,… retained. The target is this realization compatibility; the geometric GRR theorem is supplied by SchemeAndStackFoundations §5.8 in this scope, and Borel–Serre prove it over an algebraically closed field. ([Borel–Serre, §1 (p.97) for the field, §7 (p.113), Lemmas 15–16 and §§9–16 (pp.114–135; PDF pp.19–40)](http://www.numdam.org/item/10.24033/bsmf.1500.pdf); [Weibel, Theorem II.8.10 (PDF p. 163)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf)).

*Needs:* the Euler comparison above; §7.2, character comparison; SchemeAndStackFoundations §5.8, geometric GRR.

For smooth projective X over a field, `χ(F)=deg(ch(F)td(T_X))`. On a smooth projective geometrically connected curve this gives `χ(O(D))=deg D+1−g`. Compare Serre duality, JacobianChallenge's curve RR and Tau Ceti's function-field RR using the existing point/divisor/cohomology dictionary; do not prove another curve RR theorem. ([Weibel, Theorem II.8.10 (PDF p. 163)](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf); [Borel–Serre, §7 (p. 113)](http://www.numdam.org/item/10.24033/bsmf.1500.pdf)).

*Needs:* the GRR comparison above; JacobianChallenge Layers A–C, degrees, curve duality and coherence.

### 7.5 Homological Adams operations and Riemann–Roch

Fix a regular irreducible finite-dimensional Noetherian base S with an ample family, and put `e=dim S`. X is any quasi-projective S-scheme, possibly singular. Smooth quasi-projective ambient embeddings inherit the required ample families. Use `k≥1` and invert k. The pushforward assertion is for projective morphisms, with the supplied embedding and smooth-ambient comparisons. The base S is part of the normalization. An absolute support-dimension interpretation additionally requires the catenary dimension identity of §7.7 and `e+r=dim M` on each relevant smooth ambient component.

Construct homological Adams `φ^k` on `G_m(X)[1/k]`, a finite increasing rational filtration `F_j` and σ to its associated graded. For a closed embedding `i:X→M` into a smooth quasi-projective S-scheme of constant relative dimension r, use the index `d=e+r`, defined by `rank Ω_{M/S}=r`; it need not equal the absolute Krull dimension of M. Transport supported `F_γ^{d−j}` along dévissage, and define `k^e i_*φ^k(x)=ψ^k(i_*x)Θ^k(M)`, where `Θ^k(M)=θ^k(−T^∨_{M/S})`. For an ambient with several relative dimensions, split M and X into their finitely many open-and-closed relative-dimension strata and use `d=e+r` on each stratum. Prove independence of the embedding, finiteness and `φ^k=k^{−j}` on `Gr_j`. Define σ using `ch_γ(i_*x)Td_γ(M)` and inverse ambient pushforward on the shifted associated graded groups. ([Soulé, Théorème 7 and proof, steps 1–2, pp.533–534](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(h), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* §§6.10–6.11, Bott twists and Gysin; §3.5, supported dévissage; §7.3, γ-character.

Prove the ambient comparison with this relative-dimension convention. Every quasi-projective X embeds closed into an open of `P^N_S`, which has constant relative dimension N. An open immersion of smooth ambients preserves r; a regular closed immersion between smooth ambients of relative dimensions r and r′ has conormal rank `r′−r`. For two constant-relative-dimension ambients M and M′, their product over S has relative dimension `r+r′` and index `e+r+r′`. Use embeddings of these ambients into opens of projective spaces, regular-immersion Riemann–Roch, open excision and the projective-bundle comparison to identify the filtrations, corrected operations and σ. With varying relative dimensions, apply these comparisons on the common open-and-closed decomposition of X. The correction has rank `k^{−r}`, so the normalized graded eigenvalue is `k^{d−j}k^{−r}k^{−e}=k^{−j}`. Surjectivity of M over S is unnecessary for this convention. ([Soulé, proof of Théorème 7, steps 3–7, pp.535–539](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Stacks, Tag 02NM, relative-dimension strata](https://stacks.math.columbia.edu/tag/02NM)).

*Needs:* the ambient construction above; §5.5, projective bundles; §6.11, immersion correction.

Expose the following interface:

- `φ^k` on K'`_m(X) ⊗ ℤ[1/k]` for X quasi-projective over a regular S.
- The increasing rational filtration transported from supported `F_γ^{e+r−j}` on each relative-dimension-r ambient stratum.
- `σ: K'_m(X)_ℚ ≅ ⊕Gr_jK'_m(X)_ℚ`.
- `φ^k` acts on `Gr_j` by `k^{−j}`.
- `φ^kφ^l = φ^{kl}`.
- The operations, filtration and σ agree for smooth quasi-projective ambients, using `d=e+r` on each relative-dimension stratum and on the comparison ambients.
- On smooth quasi-projective `X→S`, let η: `G_m(X) ≅ K_m(X)` be Cartan duality. Then `k^eη(φ^k x)=ψ^k(η x)Θ^k(X)`. On each relative-dimension-r stratum η identifies `F_j` with `F_γ^{e+r−j}`. Under the induced isomorphism of associated graded groups, `σ(x)` corresponds to `ch_γ(η x)Td_γ(X)`; `ch_γ` takes values in γ-graded K-theory, not Chow groups for arbitrary m.

**Checks.**

- Over a field, on smooth X the homological operation is ψᵏ multiplied by `θᵏ(−T_X∨)`.
- For `S=Spec F` and the field point X=S, `θ=1` and `F₀G₀=ℤ`.
- For `S=Spec ℤ_(p)`, `X=Spec ℚ` and `M₁=S⊔A¹_ℚ`, embed X as the origin of the second component. Both ambient components have absolute dimension one, and M₁ is smooth and surjective over S, but their relative dimensions are zero and one. The supported component uses `d=1+1=2`, rather than the absolute dimension one.
- Embed the same X in `M₂=A¹_S` by `pt=1`. In either supported group `I=ℤe₀`, the trivial-conormal divisor gives `e₀²=0`, `ψ^k(e₀)=ke₀` and `γ_t(ne₀)=1+ne₀t`. Ambient rank-zero coefficient classes vanish, so the full weighted filtration has `F_γ¹I=I` and `F_γ²I=0`. Both embeddings therefore give `F₀G₀(X)_ℚ=0`, `F₁G₀(X)_ℚ=ℚ` and `φ^k(e₀)=k⁻¹e₀`.
- Using X itself as the smooth ambient in this example gives `r=0`, `d=1`, γ-weight zero and again homological grade one. Its absolute dimension zero and its nonsurjectivity do not change the base-relative indexing.
- A closed point of a smooth curve over a field has homological weight zero: its cohomological eigenvalue k cancels the tangent correction k⁻¹.
- On P¹ the tangent correction of 1 is not 1 for `k≥2`, so homological Adams must not be identified with ψᵏ.

Prove homological Adams and σ commute with projective pushforward and open pullback, and their cap/external-product identities. On smooth schemes this yields `ψ^k(f_*x)Θ^k(Y)=f_*`(`ψ^kx·Θ^k(X)`), equivalently `ψ^k(f_*x)=f_*`(`θ^k(−T_f^∨)ψ^kx`), after inverting k. For a closed immersion the correction is `θ^k`(conormal), agreeing with Layer 6. ([Soulé, Théorème 7 ii) (p. 533)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [Soulé, Proof of Théorème 7, step 5 (p. 537)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427); [TT90, 2.1.2(h), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the ambient independence above; §2.3, transfers; §6.1, cap and external products.

### 7.6 Excess and self-intersection

Use a cartesian square with i:`Y→X`, i′:`Y′→X′` regular closed immersions of qcqs schemes and f:`X′→X` arbitrary. The excess conormal F is the locally free kernel of `f′*(I/I²)→I′`/I′². This section requires no regularity of the ambient schemes.

For a cartesian square of qcqs schemes with both horizontal closed immersions regular and excess conormal kernel F locally free, identify `Tor_k^{O_X}(O_{X′},O_Y)` with `Λ^kF` for every `k≥0`. The groups are finite locally free over the intersection and vanish above `rank F`. Prove the identification using the pulled-back Koszul complex. ([Thomason93, Lemme 3.2 (p. 207)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* §1.1, Koszul models; AlgebraicVectorBundles L0C, exterior powers; SchemeAndStackFoundations §2.18, derived tensor.

In the excess square, let `W⊂X` be closed and `Z⊂Y∩W` closed, with `X∖W` and `Y∖Z` quasi-compact. Put `W′=f⁻¹W` and `Z′=f′⁻¹Z`, and assume the inverse-image complements quasi-compact. Construct the homotopy `f*` `i_*≃i′_*(λ₋₁(F)·f′*)` as maps `𝕂(Y on Z)→𝕂(X′ on W′)`, using support enlargement from Z′ to W′ on the right. Give the resulting equality in every integer K-degree. Neither ambient scheme needs to be regular; the regular immersions and excess conormal bundle supply the perfect transfers. ([Thomason93, Théorème 3.1 (p. 206)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf); [Thomason93, Introduction (p. 195)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* the excess Tor identification above; §§2.2–2.4, transfers and projection; §3.1, supports; GeneralAlgebraicKTheory §5.10, additivity.

Taking the square of a regular immersion with itself gives `i*` `i_*=λ₋₁(I/I²)`·− on supported or unrestricted K in all degrees. If the conormal has a trivial line summand the operator is zero, since `λ₋₁(O)=1−1`. Keep conormal versus dual normal conventions explicit. ([Thomason93, (3.1.4) (p. 207)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* the excess formula above; §6.2.3, alternating exterior class.

For a rational point P of a regular curve over F, `P*P_*=0` on every `K_m(F)`, since its rank-one conormal is an F-vector line. This is the self-intersection input for the rational-base-point splitting in elliptic K-theory, not an asserted splitting of arbitrary curve K-groups here. ([Thomason93, (3.1.4) (p. 207)](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf)).

*Needs:* the self-intersection formula above; §3.6, unit loops.

### 7.7 Supported cycles and dimension-one classes

Let X be separated regular Noetherian of finite dimension, Y closed. For the dimension-graded interpretation additionally assume X pure d-dimensional and catenary, with dim closure{x}+`codim_Xx=d`. Rational coefficients are retained. No general mixed-characteristic Gersten exactness is an input.

For separated regular finite-dimensional Noetherian X and closed Y, define the supported cycle class on all ambient codimensions `q≥p` by `[V]`↦`[O_V]` via regular ambient dévissage. It maps to `FᵖK₀^Y` and is compatible with support enlargement. On Grᵖ it kills supported rational-equivalence relations after rationalization. ([LiLiu.2021, Appendix B, (B.3) and following paragraph, p.61](https://www.math.columbia.edu/~chaoli/AIPF.pdf); [GS87, §5.2 and §8.1–8.2](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf)).

*Needs:* §3.5, supported dévissage; §4.5, cycle quotient; §6.12, supported filtration.

Expose the following interface:

- Map the `cycle[V]` to`[O_V]` in supported K₀.
- `Codimension≥p` maps into `F^p`.
- Class maps commute with support enlargement.
- The leading coefficient at a codimension-p generic point is the module length.
- On the p-th graded quotient the rationalized map descends to `CH_Y^p(X)`.

**Checks.**

- On a DVR the closed point gives `[Cone(π)]` and leading generic length one.
- Zero cycles and empty support give zero.
- The module O/πᵐ has leading cycle `m[s]`, not merely `[s]`.
- Enlarging the support keeps both this class and its ambient codimension one.

Prove `CH_Yᵖ(X)_ℚ≃Gr_FᵖK₀^Y(X)_ℚ` using the ordinary-scheme supported operations and filtration comparison of Layer 6, using the strict supported K₀ comparison of §6.12 and the resolution property deduced from separated regular Noetherian hypotheses in §1.6. Here relations use codimension-`(p−1)` subvarieties contained in Y, and codimension is measured in X. Only in an equidimensional catenary ambient scheme of dimension d identify this with `CH_{d−p}(Y)_ℚ`. ([GS87, §8.1 and Theorem 8.2, printed 273–275](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf); [LiLiu.2021, Appendix B, p.61, paragraph following (B.3)](https://www.math.columbia.edu/~chaoli/AIPF.pdf); [TT90, 2.1.2(d),(e),(g), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the supported cycle class above; §6.12, strict supported weights; §1.6, global strict representatives.

For regular separated Noetherian catenary pure d-dimensional X with dim closure{x}+`codim x=d`, supported dévissage identifies the `p=d−1` comparison with `Gr₁G₀(Y)_ℚ≃CH₁(Y)_ℚ` by generic lengths. For Y proper over a Dedekind base retain the map to Zhang's proper one-cycle quotient with its vertical rational-equivalence relations; no isomorphism to that further quotient is asserted. ([Zhang.2021, §9.1, printed924–925, Gr₁ diagram](https://archive.ymsc.tsinghua.edu.cn/pacm_download/21/12000-annals.2021.193.3.5.pdf); [GS87, Theorem8.2, printed274–275](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf); [TT90, 2.1.2(d),(e),(g), p.284; 3.8–3.10, p.316](https://gwern.net/doc/math/1990-thomason.pdf)).

*Needs:* the supported cycle isomorphism above; §4.5, dimension-graded coherent filtration.

### Examples

For a field the reduced γ-filtration on `K₀=ℤ` is zero. On P¹, `F¹=ℤ(1−O(−1))` and `F²=0`; the determinant sends its generator to `O(1)`. A Dedekind domain gives `F¹/F²=Cl(A)`, with `F²=0`. On P² the square h² is the point class and lies in coniveau two. More generally the projective linear-subspace cycle maps to `h^p` on Pⁿ.

The Chern character of `O(n)` on P¹ is 1+nH, with `H²=0`. On Pⁿ it sends `h=1−O(−1)` to 1−exp(−H), an invertible triangular change of rational basis. It sends a trivial rank-r bundle to r and respects products; `ch(h²)=ch(h)²=0` on P¹. Adams multiplies `ch_i` by `k^i` and fixes rank. The two-term divisor complex `O(−D)→O` gives `c₁(O_D)=[D]`. For a codimension-two point, `c₂(O_P)=−[P]`. The coefficient in codimension c is `(−1)^{c−1}(c−1)`!, including the positive divisor sign.

A connected smooth projective curve has the sharper integral calculation `K₀=ℤ⊕Pic` and `CH¹=Pic`. This does not follow merely by saying the Serre class is trivial: Soulé's class in weight one still permits bounded 2-primary torsion. The γ-valued character on higher K₁ projects its unit part onto `gr¹=O×⊗ℚ`. Its rank augmentation uses locally constant integers, and the abstract augmented-ring version requires its specified λ-section.

For π:`P¹→Spec` k, `π_*O(n)=χ(O(n))=n+1`, including `n≤−2` where the contribution is negative H¹. Its Todd class is `1+H` and `deg((1+nH)(1+H))=n+1`. On a genus-one curve `χ(O(D))=deg D`. A finite morphism has no higher direct images, so its Euler transfer is its ordinary coherent direct image. The Chow-valued geometric GRR theorem here is over a field; arithmetic bases are excluded. Over a field that is not algebraically closed, degrees count residue degrees: the conic `x²+y²+z²=0` over ℝ has no rational point, `χ(O)=1`, and `deg(td₁(T))=deg(c₁(T))/2=2/2=1`, because `c₁(T)` is the class of one closed point with residue field ℂ, of degree 2; a degree counting each closed point once would give `1/2`.

For the K-valued Adams Riemann–Roch check, let `h=1−O(−1)` on P¹ and `k=2`. The cotangent line is `O(−2)=1−2h`, so `θ²(−T∨)=(2−2h)⁻¹=(1+h)`/2. Its Euler pushforward is `(1+1)`/`2=1=ψ²π_*1`. This computation fixes inverse, dual and denominator at once. With base `S=Spec F`, the field point X=S has homological operation ψᵏ, and `G₀(F)=ℤ` has its full dimension-zero filtration; higher G-groups are not placed there by that statement.

For a Tor-independent intersection the excess bundle is zero and the formula reduces to base change. For self-intersection the excess bundle is the conormal and `Tor_j=Λ^jN`. For the zero section of a line bundle L, `i*i_*(y)=(1−L∨)y`. For a point on a smooth surface the factor is `(1−1)²=0`. At a rational point on a regular curve, the two-term derived self-tensor has `Tor₀=Tor₁=k`, so `P*P_*=0` on both K₀ and K₁.

A supported cycle `V⊂Y` maps to `[O_V]`, and its codimension is measured in X. On a regular surface a curve is ambient codimension one. On a regular threefold a curve is codimension two, so replacing the dimension-one G-filtration by codimension one gives the wrong group. For zero-dimensional Y, `CH₁(Y)=0` and `F₁G₀(Y)`/`F₀G₀(Y)=0`. The rational Chow-with-support comparison respects enlargement and uses relations from integral subvarieties contained in Y; it is not an identification with unrestricted `CH^p(Y)`.

### Dependencies

Layers 1–6; GrothendieckEulerForms’ implemented Euler/Cartan APIs; SchemeAndStackFoundations §§5.4, 5.7–5.8 for cycles, intersection, geometric Chern classes and GRR at their stated scopes; JacobianChallenge A–C for Picard/divisor and curve cohomology/Riemann–Roch dictionaries; GeneralAlgebraicKTheory Layer 7 for coherent pairings, specialized to supports and cap products in §6.1; for §7.3a, StableHomotopyKTheory §§3.12, 3.25 and 7.1–7.4, EnhancedDerivedSheaves §§0.1–0.4 and Mathlib's big Zariski site, derived categories, Dold–Kan correspondence and group cohomology. Formal-scheme supported intersections and Chow-valued Riemann–Roch over arithmetic bases are separate downstream mathematics.

## Downstream consumers

EllipticKTheory uses the curve localization and coniveau sequences, projective-line coordinates, Gysin weight shifts, rational point self-intersection and invariance of the integral K₂ image under regular blowups. EllipticRegulators uses the vertical component residue comparison and `d₁²=0` on arithmetic surfaces. Low-degree consumers use the scheme projective-bundle coordinates and the rank, determinant and λ-ring comparisons of §§3.6 and 6.2–6.3.

K2SymbolsBrauer compares its explicitly normalized tame symbols with the ordered unit boundaries here. KTheoryFiniteLocalFields uses genuine representation operations and Frobenius compatibility; its finite-field computations supply sharper integral eigenvalues independently of the rational scheme weight theorem. MotivicEtaleKTheory uses scheme descent, the unstable A¹ representability interface, and the supported vertex models, pairings, operations and simultaneous weights of §§2.5, 6.1 and 6.8–6.9. It owns motivic or higher-Chow refinements and, in its §2.0a, the multi-relative refinement of these vertex models. The higher Chern classes of KTheoryFiniteLocalFields (étale classes with finite coefficients of commutative rings, and integral motivic classes), MotivicEtaleKTheory (motivic and Deligne classes), and PadicHodgeRegulators (syntomic classes) are the instances of §7.3a for their theories.

ColemanIntegration L3.Fa.1 retains its ordinary Quillen package under the §2.5 comparison, together with its exact cubes. The multi-relative constructions belong to MotivicEtaleKTheory §2.0a, which consumes the vertex models here; ColemanIntegration's public relative and supported names are adapters to them. ColemanIntegration L3.Fa.1 compares the operations induced by `adamsOnExactCubes` with the Adams operations of MotivicEtaleKTheory §2.0a, which are §6.8's under the §2.5 comparison; the comparison with §6.8 reads as follows. For regular Noetherian separated finite-dimensional X with an ample family, `m≥0` and `k≥1`, let `c_m` be the composite from rational exact-cube homology to `higherKGroup m X ⊗ ℚ` under `exactCubeComplex.homologyEquivK`, then to `K_m(X)_ℚ` under the vector-bundle Q-space comparison. Prove `c_m ψ_cube^k = ψ^k c_m`, where `ψ_cube^k` is induced by `adamsOnExactCubes` and the right-hand operation is §6.8's. This compares the two constructions while preserving the public `higherKGroup` interface. ([Feliu, Theorem 4.2, its proof and Corollary 4.3, p.40](https://arxiv.org/pdf/0808.3882v2)).

Construct natural pointed-space realizations of the rational cube operations, compatible with their functorial extension to simplicial schemes, and comparison homotopies through §2.5 using §6.9's uniqueness interface. For restriction maps between schemes in this domain, require these homotopies to respect restriction squares coherently on all faces of restriction cubes. They then induce the relative and iterated homotopy-fibre comparisons with the multi-relative fibres of MotivicEtaleKTheory §2.0a, retaining `relativeKSpace`; for closed supports use §3.3 to retain `higherKGroupWithSupports`. Prove compatibility with the connecting maps and localization sequences. On arbitrary opens the comparisons identify the finite generalized rational weight pieces, the kernels of `(ψᵏ−kᑫ)ᴺ` for some N≥1. On full cubes `X×□ⁿ` with product support `T×□ⁿ` these pieces are simultaneous eigenspaces and correspond to §6.9's weight-q summand of `K_{m+n}^T(X)_ℚ`. Equivariance of a fibre sequence on homotopy groups gives scalar action on the kernel and cokernel pieces only, so eigenspaces are not asserted on arbitrary opens. This relative and supported realization contract is part of the downstream target in addition to the ordinary homology comparison. ([Feliu, proof of Theorem 4.2, p.40](https://arxiv.org/pdf/0808.3882v2); [Riou, Theorem 0.2, p.2, and §3.3, p.13](https://arxiv.org/pdf/0907.2710)).

**Checks.**

- For a line bundle L, both realizations give `ψ^k[L]=[L^⊗k]` in K₀.
- For a unit u over a field, both give `ψ^k[u]=k[u]` in K₁, preserving the weight-one normalization.
- For a regular divisor with trivial conormal, both supported pushforwards satisfy `ψ^k i_*=k i_*ψ^k`; the residue-field weight drops by one in localization.
- On the full cube `X×□¹` with support `T×□¹`, the relative weight-q piece in degree m is the weight-q eigenspace of `K_{m+1}^T(X)_ℚ`. On `ℚ²` the map `e₁↦2e₁`, `e₂↦e₁+2e₂` has a two-dimensional generalized 2-space but a one-dimensional 2-eigenspace, which is why arbitrary opens only compare generalized pieces.
- For the identity restriction the relative comparison is between contractible spaces; for restriction to the empty scheme it recovers the ordinary comparison.
- For a DVR with uniformizer π, both connecting maps send `[π]` to the positive supported residue-field class. Adams acts by k on this supported class, while its residue-field K₀ class has weight zero under dévissage.

The Witt-vector affine Grassmannian and mixed-characteristic geometric Satake directions use supported Witt perfect categories, their hyperdescent, quasi-isogeny K₀ classes and the degree map. Arithmetic intersection and automorphic cycle consumers use the ordinary-scheme supported Chow comparison, with their own formal-scheme extension and proper-cycle quotient where required.

ArithmeticKTheoryPartII uses the duality involutions and the inverse-different transfer comparison of §6.14 in its §0.4, for cyclotomic transfer descent. RefinedTraceMethodsPartII uses §5.17 in its §§4.3 and 6.2, to identify relative with birelative K-theory of cusps over perfect 𝔽_p-algebras that are not regular noetherian.

## Scope and ownership

This roadmap owns the passage from categorical K-theory to schemes: strict and complicial models of the supplied perfect derived category, supported and relative scheme K-theory, spectrum transfers, localisation, spectral descent and coniveau, projective bundle and blowup decompositions, and higher scheme operations. It also owns the comparisons between supported K-theory, coherent G-theory and cycle groups. Every construction includes the homotopies required to apply K-theory; an equivalence of triangulated homotopy categories alone is insufficient.

ColemanIntegration L3.Fa.1 retains its Quillen vector-bundle package on regular Noetherian separated finite-dimensional schemes with an ample family: ordinary groups, products, localisation, homotopy invariance and Adams operations. Its public `higherKGroup`, `relativeKSpace` and `higherKGroupWithSupports` names are preserved. Here the same categorical Quillen construction gives naive vector-bundle K-theory, while the perfect-complex construction extends to qcqs schemes. Section 2.5 compares these models and their ordinary, relative and supported groups on the shared domain; §§3.3, 5.2 and 6.8–6.11 give the compatible perfect-complex extensions of the ordinary structures. The exact-cube realization and its comparison with these operations belong to ColemanIntegration, together with its arithmetic and syntomic regulators. The shared multi-relative (iterated restriction-fibre) refinement of relative K-theory belongs to MotivicEtaleKTheory §2.0a, and the general Deligne construction, Deligne character and complex Beilinson regulator belong to MotivicEtaleKTheory §§3.3–3.4, 4.1–4.2 and 7.1. These are downstream comparison interfaces, not prerequisites for the perfect-complex construction.

AlgebraicVectorBundles owns finite locally free sheaves, their ranks, duals, tensor, exterior and symmetric powers, determinant, and their affine projective-module comparison. DGAInfinity, Layer 5, owns perfect modules, compact generation and finite projective models over a ring. GrothendieckEulerForms owns exact and triangulated Grothendieck groups, Cartan maps and Euler classes, with the corresponding implementations in Tau Ceti. AlgebraicKTheory A1–A2 owns stable matrices, classical K₁, the commutative determinant, scalar section and SK₁ decomposition; A4 owns Bass's stable range, its Noetherian Krull-dimension bound, semilocal stable range one and elementary shortening. Section 6.7 owns van der Kallen's integral homology stability for `GL_n` with constant coefficients over a ring satisfying Bass's stable range condition, including the comparison with `GL`, together with the three inputs of its proof: the acyclicity of the complexes of unimodular frames, the hyperhomology spectral sequence of a group acting on a chain complex, and the identification of the homology of a directed union of subgroups with the colimit of their homology, whose surjective half is Tau Ceti's `groupHomology.exists_map_subtype_eq` and whose injective half is a target here; StableHomotopyKTheory §1.17 proves the analogue for the singular homology of classifying spaces, while this one is stated on Mathlib's group homology, the carrier of §6.7. Scheme K-coherence needs them, so they come before it here. They are consumed by the later roadmaps HomologicalStabilityOfGeneralLinearGroups and K3BlochGroups, whose twisted-coefficient, elementary-subgroup, plus-construction, local-ring, field and symmetric-group refinements are not used here. GeneralAlgebraicKTheory imports those carriers and supplies the categorical K-machines, their absolute K₀/K₁ comparisons, approximation and localisation theorems, products, transfers and the ring Bass theorem. Section 3.6 transports the supplied determinant package and proves its scheme and vector-bundle compatibilities. ReductiveGroups §§10A–10B owns field torus weights, formal characters, highest-weight order and the absolutely simple classification for split connected reductive groups. The special λ-ring, universal-polynomial, rank-augmentation and exact integral representation foundations of §§6.2–6.3 are targets here. StableHomotopyKTheory owns the spectral and homotopical tools used by those machines. The supplier contracts below fix the interfaces used here.

EnhancedDerivedSheaves owns enhanced derived categories, their perfect full subcategories, general module descent, perfect-scheme h-descent and derived completion. SchemeAndStackFoundations owns pseudo-coherent complexes, `D_QCoh` and its affine equivalence, derived projection and Tor-independent base change, Noetherian approximation, the Nisnevich site and its abelian cohomology, Witt-vector geometry, projective geometry, the resolution-property predicate, Chow groups, geometric Chern characters and geometric Riemann–Roch. StableReduction owns Rees blowup geometry. JacobianChallenge Layer C owns general proper coherence over locally Noetherian bases, and EnhancedDerivedSheaves E1.9 owns its proper-support and algebraic-space extensions. AlgebraicModuliForArithmeticGeometry builds flag geometry from the supplied projective bundles and owns field projective-space Castelnuovo–Mumford regularity. The relative projective-bundle extension and the exact categories needed by Quillen’s resolution are constructed here. JacobianChallenge owns Picard/divisor and curve cohomology comparisons. This roadmap supplies the strict-model and K-theory realizations of those results.

The unstable A¹ category and algebraic K-representability required for uniqueness of operations are constructed in Layer 6 before they are used. Projective perfect pushforward uses the Noetherian approximation already supplied by SchemeAndStackFoundations §0.9. Full tame-symbol presentations, Milnor K-theory, higher Chow groups, motivic cycle maps, and formal-scheme supported intersections belong to their named consumers; they are not prerequisites for the ordinary-scheme results here.

Section 7.3a owns the Chern classes out of higher K-theory, with supports and finite coefficients, together with their product formula and their compatibility with Adams operations, for every cohomology theory satisfying its projective bundle and divisor conditions. A roadmap that uses a particular theory proves the two conditions for it, or imports them from the owner of the theory, and obtains the classes from §7.3a: KTheoryFiniteLocalFields §§1.8 and 6.10 for the étale, continuous étale and integral motivic classes, MotivicEtaleKTheory §§2.0b and 7.1 for the motivic operations and the Deligne classes, and PadicHodgeRegulators §4.1 for the syntomic classes.

## Exact supplier contracts

The following are mathematical interfaces, with their own hypotheses. An implementation of a later layer must use these interfaces or the named earlier target that constructs the scheme specialization.

### From Mathlib and Tau Ceti

 Use `AlgebraicGeometry.Scheme.Modules`, `SheafOfModules.IsLocallyFree`, `SheafOfModules.IsFiniteType`, `SheafOfModules.IsFinitePresentation`, `CochainComplex`, `DerivedCategory`, derived functors, homology and triangulated-category APIs. Finite locally free sheaves use the AlgebraicVectorBundles comparison between locally free finite type and locally free finite presentation. Use `TauCeti.ExactK0`, `TauCeti.TriangulatedK0`, `TauCeti.TriangulatedK0.of_distTriang`, `.of_eq_sub_of_distTriang` and `.of_shift_one`; use the exact structures on finite and finite projective modules, `TauCeti.cartanMap`, its Euler inverse and `TauCeti.cartanEquiv`. The new affine π₀ theorem identifies the scheme Cartan map with that map. Tau Ceti's module-sheaf tensor and closed structures, and its quasicoherent affine equivalence, fix the corresponding supplier interfaces; the derived extension is supplied by SchemeAndStackFoundations §2.18 and EnhancedDerivedSheaves E1.8, with its strict-model compatibility proved in Layer 1. Existing `Ring.ordFrac`, discrete valuation, module support, divisor and cycle declarations fix the degree-one compatibility targets. Tau Ceti's function-field Riemann–Roch enters through JacobianChallenge's geometric dictionary.

The library pins are Mathlib 1b1ccf4 and Tau Ceti 2fd255d. The concrete module contracts used above are:

| Module | Declarations and contract |
| --- | --- |
| `Mathlib.AlgebraicGeometry.Modules.Sheaf`, `Mathlib.Algebra.Category.ModuleCat.Sheaf.LocallyFree` | `AlgebraicGeometry.Scheme.Modules` and `SheafOfModules.IsLocallyFree`; finite type and finite presentation use `SheafOfModules.IsFiniteType` and `SheafOfModules.IsFinitePresentation` from `Mathlib.Algebra.Category.ModuleCat.Sheaf.Generators` and `.Quasicoherent`, respectively. |
| `TauCeti.CategoryTheory.GrothendieckGroup.Exact`, `TauCeti.CategoryTheory.GrothendieckGroup.Triangulated.Basic` | `TauCeti.ExactK0`, `TauCeti.TriangulatedK0` and its triangle and shift relations cited above. |
| `TauCeti.Algebra.Category.ModuleCat.CartanMap.Basic` | `TauCeti.finiteProjectiveModules`, `TauCeti.finiteProjectiveModulesExactStructure`, `TauCeti.finiteModulesExactStructure`, `TauCeti.cartanMap`, `TauCeti.moduleResolutionEquiv`, `TauCeti.moduleEulerClassOf`, `TauCeti.cartanInverse` and `TauCeti.cartanEquiv`; the last two require the finite-resolution hypothesis of that module. |
| `TauCeti.AlgebraicGeometry.Modules.Tensor.Product` | AlgebraicGeometry.Scheme.Modules.instMonoidalCategory, .instSymmetricCategory and .instMonoidalClosed, with the structure sheaf as tensor unit. |
| `TauCeti.Algebra.Category.ModuleCat.Sheaf.TensorProduct.Closed` | SheafOfModules.dual and `TauCeti.SheafOfModules.monoidalClosed`, supplying the underived tensor–Hom interface. |
| `TauCeti.AlgebraicGeometry.Modules.Quasicoherent.Affine` | `TauCeti.AlgebraicGeometry.QuasicoherentSheaf.affineEquiv`, `.affineEquiv_functor` and `.affineEquiv_inverse`, for affine X; Layer 1 compares their chain-model realizations. |
| `Mathlib.RepresentationTheory.Homological.GroupHomology.Basic`, `.Functoriality`, `.Shapiro`; `Mathlib.RepresentationTheory.Coinvariants`; `Mathlib.Algebra.Homology.Bifunctor`, `.TotalComplexSymmetry` | `groupHomology`, `groupHomologyIso` (group homology computed from any projective resolution of the trivial representation), `groupHomology.map`, Shapiro's lemma `groupHomology.indIso`, the coinvariant tensor bifunctor `Rep.coinvariantsTensor`, the bicomplex `CategoryTheory.Functor.mapBifunctorHomologicalComplex` of a bifunctor applied to two complexes, and `HomologicalComplex₂.totalFlipIso`; §6.7 builds group hyperhomology from them. |
| `TauCeti.Algebra.Homology.SpectralSequence.Bicomplex.Basic` | `HomologicalComplex₂.rowFiltrationSpectralSequence` and `HomologicalComplex₂.columnFiltrationSpectralSequence` of a first-quadrant bicomplex in an abelian category, with first pages the homology of the rows and of the columns (`HomologicalComplex₂.columnFiltrationSpectralSequenceFirstPageXIso`) and abutments the homology of the total complex (`HomologicalComplex₂.rowFiltrationAbutmentIso`, `HomologicalComplex₂.columnFiltrationAbutmentIso`); these give the two hyperhomology spectral sequences of §6.7. |
| `TauCeti.RepresentationTheory.Homological.GroupHomology.DirectedUnion` | `groupHomology.exists_map_subtype_eq`, declared in the root namespace `groupHomology`: for a directed family of subgroups whose supremum is G, every class of `H_n(G,A)` is the image of a class of some member under `groupHomology.map`; and `TauCeti.groupHomology.exists_chainsMap_subtype_f_eq_of_directed`, every inhomogeneous chain of G comes from one member. The module proves only this surjective half; §6.7 proves the injective half for the `GL(R)` comparison. |
| `TauCeti.Algebra.Category.ModuleCat.FiniteProjective.Monoidal`, at the repository's pin `f98bd9c` | For a commutative ring R, `TauCeti.FiniteProjectiveModules.dualFunctor`, linear dualization `Hom_R(−,R)` as a functor from the opposite of the full subcategory of finite projective R-modules to that subcategory, and `TauCeti.FiniteProjectiveModules.evalNatIso`, double-dual evaluation as a natural isomorphism from the identity functor to the double dual; §6.14 extends them to `D_ω`. |
| `TauCeti.CategoryTheory.Exact.Opposite`, at the repository's pin `f98bd9c` | `TauCeti.ExactStructure.op`, the opposite exact structure on a category with a zero object and binary biproducts, whose conflations are the short complexes whose un-opposites are conflations of the original structure; §6.14 gives `E^op` this exact structure. |
| `Mathlib.RingTheory.DedekindDomain.Different`, `Mathlib.RingTheory.Trace.Basic`, `Mathlib.LinearAlgebra.BilinearForm.DualLattice`, `Mathlib.LinearAlgebra.FreeModule.PID`, `Mathlib.RingTheory.LocalProperties.Projective`, at the repository's Mathlib pin `9a422c5` | `Submodule.traceDual` and `FractionalIdeal.dual`, the elements x of the fraction field with `Tr(xy)∈A` for every y of the submodule or fractional ideal; `differentIdeal`, the inverse of the trace dual of B as an ideal of B; `traceForm_nondegenerate`, nondegeneracy of the trace form of a finite separable field extension; `LinearMap.BilinForm.dualSubmoduleToDual_injective`, injectivity, for a nondegenerate form, of the map from the dual submodule of a spanning submodule to its linear dual; `Module.free_of_finite_type_torsion_free'`, freeness of finitely generated torsion-free modules over a principal ideal domain; and `Module.projective_of_localization_maximal`, projectivity of a finitely presented module that is projective at every maximal ideal; §6.14 identifies the inverse different with `ω_{B/A}` through them. |

### From AlgebraicVectorBundles and DGAInfinity

Import AlgebraicVectorBundles L0B–L0C’s finite locally free category, scalar extension, tensor, dual, exterior and symmetric functors, and the determinant on the core, including the natural isomorphisms needed for tensor pairings. DGAInfinity, Layer 5, supplies `Perf(A)=compact D(A)=thick(A)`, finite-projective complex models, retract closure and the dg/enhanced comparison. Its right dg-module convention is converted using opposite algebras before comparing with Mathlib's left ModuleCat. The affine scheme target proves compatibility with tilde and RΓ; it does not redefine module perfectness. In particular ℤ/6 is perfect over ℤ, ℤ/2 is not perfect over ℤ/4, and amplitude `[0,0]` gives precisely `TauCeti.finiteProjectiveModules` A. The zero-ring derived category is zero. Over `ℤ_p[[x]]`, the complex `R —x→ R` is a perfect resolution of `ℤ_p`, agreeing with the complete-local specialization.

### From GeneralAlgebraicKTheory

 Sections 3.12 and 3.14 supply plus/Q and the absolute K₀/K₁ comparisons; §§4.14 and 8.11 supply Serre localisation and the coker-minus-ker automorphism boundary. Layers 5–6 supply the S-construction, Gillet–Waldhausen, approximation and cofinality. §§7.2–7.7 supply stabilized biexact pairings, their natural homotopies and projection formulas; §8.13 supplies the right-linear Serre-localisation boundary pairing. Layers 9–10 supply ring localisation, Nil terms and the all-integer ring Bass theorem, independently of the scheme theorem here. §§11.7–11.16 supply Frobenius localisation, additivity, filtered continuity and derived invariance; §§12.10–12.11 compare with Bass and §13.6 states the enhanced derived-invariance restriction. Scheme complicial models must additionally verify the corrected approximation criterion of Thomason's 1993 §4, pp.213–215: in each category a retract, up to weak equivalence, of an acyclic object is acyclic. Layer 1 verifies it for the perfect and bounded-coherent models. Completion of stable GL, finite-rank stabilization and representation-operation homotopies belong to §§6.3–6.8 here, rather than to these categorical K-theorems. The coefficient Adams/Bockstein construction in §6.9 uses the pointed-sheaf Adams maps and Moore-space comparison constructed here; it is not an additional categorical pairing theorem. Section 1.7 supplies sequential representatives, §5.11 the iterated S-models of K-theory spectra, §5.9 the comparison `|iS_•A|≃BQA` of the S-construction with the Q-construction, through which §6.14 compares its duality involutions with the degree-zero duality of §3.2 and with the plus comparison of §3.14, and §5.3 the homotopy induced by an exact natural isomorphism; §6.14 builds the duality involutions from them.

### Low-degree supplier comparisons

 Ring K₀ is `TauCeti.ExactK0` (`TauCeti.finiteProjectiveModulesExactStructure` A) from `TauCeti.Algebra.Category.ModuleCat.CartanMap.Basic`; scalar extension and its K₀ comparison are GeneralAlgebraicKTheory §§3.1–3.2, stable units and the Whitehead comparison are §§3.3–3.4 and 3.14, the tensor and transfer comparisons are §§7.6–7.7, and the positive DVR boundary and its right product action are §§8.12–8.13. AlgebraicKTheory A2 supplies the commutative determinant, scalar section and SK₁ decomposition on its classical K₁; transport them through GeneralAlgebraicKTheory's classical aliases and §3.14 comparison. AlgebraicKTheory A4 supplies semilocal stable range one and elementary shortening, and with AlgebraicKTheory §1.2's stable group `GL(R)` it supplies the stable range condition and Bass's Krull-dimension bound on which §6.7 builds van der Kallen's homology stability. AlgebraicVectorBundles L0B supplies the affine finite-projective dictionary. SchemeAndStackFoundations §5.7 supplies geometric rank and determinant on vector-bundle K₀. Section 3.6 proves compatibility of the transported determinant with affine scheme K₁, unit loops and vector-bundle automorphisms, and derives its semilocal/local scheme corollaries from those supplied inputs; §§6.2–6.3 build the abstract λ-ring and integral representation interfaces, including affine specialness and the first-graded determinant comparison. The nonunital weighted-generator comparison of §6.2 includes coefficient weights, and §6.5 distinguishes integral single-operation bounds from rational full-filtration bounds. No Matsumoto presentation is used for the ordered unit-product residues.

| Low-degree input | Supplier | Scheme interface here |
| --- | --- | --- |
| Commutative determinant, scalar section, SK₁ and split decomposition | AlgebraicKTheory A2; GeneralAlgebraicKTheory §§3.3–3.4 and 3.14 for transport | §3.6's transported stable determinant, its kernel and the unit/SK₁ splitting, with unit-loop and projective-automorphism comparisons |
| Semilocal stable range one and elementary shortening | AlgebraicKTheory A4 | §3.6's vanishing of the semilocal determinant kernel and the local determinant isomorphism on the transported groups |
| Bass's stable range condition, its opposite-ring invariance, elementary row reduction and orbits, Bass's bound of stable range at most d+1 for commutative Noetherian rings of Krull dimension at most d; the stable group `GL(R)` as the colimit along `g↦diag(g,1)` | AlgebraicKTheory §§4.1–4.2 and §1.2 | §6.7's van der Kallen stability, its frame acyclicity and its uniform form over affine opens |

### From StableHomotopyKTheory

 Layer 5 supplies concrete spectra, derived fibres/cofibres, smash products, connective/Postnikov truncations and sequential homotopy colimits. §§7.1–7.7 supply Moore coefficients and Bockstein/universal-coefficient sequences; §§7.9–7.10 supply homotopy limits of towers and their lim¹ sequence; §§7.21–7.23 supply filtered spectra, exact couples with their derived couples, and the spectral sequence of a filtered spectrum, natural in maps of filtered spectra; §§7.24–7.27 supply convergence under their boundedness or completeness hypotheses. §7.28 supplies coefficient products for prime powers outside {2,3,4,8}; §7.33 supplies the Browder variant for a homotopy associative and commutative ring spectrum E with πᵢE=0 for i<0 and positive even i, and η·1=0 in π₁E. It gives homotopy associative and commutative products on E/pʳ for pʳ∉{3,4}; at 3 and 4 it gives homotopy commutative unital products, with associativity requiring respectively i(α₁·1)=0 in π₃(E/3) and i(ν·1)=0 in π₃(E/4). Here i is reduction, α₁ generates the 3-primary part of π₃S, and ν generates π₃S. §7.34 supplies Eₙ structures on S/pᑫ for q≥n+1 at odd primes and 2q≥3(n+1) at p=2. These are tools for spectral constructions. The pointed simplicial-sheaf homotopy model, its unstable Brown–Gersten theorem and its comparison with spectral hypercohomology are new targets of §6.7 here, built after the Godement construction in §4.3. Odd Moore coefficients provide exponent `ℓ^ν` on spectral coefficient groups; additivity and Bockstein compatibility of unstable Adams operations in degree two require the additional construction isolated in §6.9. Section 7.3a uses §3.12, the integral homology isomorphism of the plus construction, for the Hurewicz description of its Chern classes, §3.25 through §6.4, and §§7.1–7.4 for its finite-coefficient classes and their Bocksteins.

**Checks.**

- For E=Hℤ, π₁E=π₂E=π₃E=0, so the Browder hypotheses give the commutative product on Hℤ/2=H𝔽₂.
- At odd p, n=1 and q=2 satisfy q≥n+1; q=1 does not. Thus the E₁ theorem applies to S/p² and makes no exponent-one assertion.
- At p=2, n=1 requires q≥3, giving S/8; q=1 fails. The sphere itself has π₂S=ℤ/2, so the Browder variant does not supply a product on S/2.

### From GeneralizedCohomology

G3.2 supplies the presentation of a sequential spectrum E as the homotopy colimit of the desuspended suspension spectra `Σ^(−n)Σ^∞E_n` of its levels, G3.4 the mapping telescope of a sequence, for spectra the cofibre of `1−shift` on the wedge, and G3.6 the Milnor sequence `0→lim¹[ΣP_i,E]→[hocolim P_i,E]→lim[P_i,E]→0` for a countable filtration `P_i→P_(i+1)` of CW spectra. With them §6.14 defines `ν_E` on the telescope of the even levels and proves `ν_{E^op}∘ν_E=id` by the vanishing of a `lim¹` class.

### From EnhancedDerivedSheaves

 E0 supplies stable enhancements, mapping spaces, cores and the dg-nerve comparison. Sections 0.1–0.4 supply K-flat replacements and the derived tensor product on an essentially small ringed site; §7.3a applies them to abelian sheaves on the big Zariski site of its category of schemes. E1.2–E1.4 supply K-flat/K-injective replacements, enhanced Lf*, `Rf_*`, tensor and RHom, with coherent units, counits and composition. For qcqs X, E1.8 supplies `QuasicoherentDerived X`, `PerfectDerived X` and `quasicoherentDerived_affine`, including the unbounded affine equivalence on mapping spaces. Perf membership means local bounded finite-projective representatives; its repleteness and local criterion are imported. Layer 1 compares these objects with strict sheaf models and complicial/Frobenius localizations. E1.9 supplies `spaceProperSupport_coherent`, `spaceProperSupport_perfect`, `spaceProperSupport_approximation` and `perfect_proper_pushforward`: these include bounded coherent pushforward with proper support over a Noetherian base, finite-relative-Tor perfect pushforward there, and arbitrary-base perfect pushforward with a bounded finitely presented target-flat coefficient complex of proper support. Its flat proper finitely presented corollary is imported. E2.8 supplies the enhanced proper-coherence comparison with JacobianChallenge Layer C. Layer 2 constructs the corresponding complicial K/G functors, not these underlying preservation theorems. E5:cotangent-export supplies derived polynomial/exterior powers; the coherent overlap comparison with supported strict operations is a target of Layer 6. E5:presentability supplies compact factorization through the thick perfect subcategory (Stacks Tags 09SN and 09SP). E2.8 supplies `perfectHTopology`, `descendable_hCover_noetherian`, `perfectHCover_descendable` and `perfect_hDescent`: the last is h-Čech descent for Dqc and h-hyperdescent for Perf on qcqs perfect `F_p`-schemes. Layer 4 constructs the separate v-site comparison and its amplitude-stratum upgrade; h-to-v approximation is not an unproved supplier assumption. E5:animation and E5:spectra-comparison supply animated algebras and their enhanced module categories for the restricted derived Čech chart realization in §4.10. E4.2 and E4.5 supply regular-ideal completion, the completed coefficient ring and enhanced coefficient-system reconstruction. Layers 3–4 construct the Witt supported categories and prove the perfect-object effectivity and v-descent comparisons; generic coefficient reconstruction alone is not identified with `Perf(W(A))≃lim_n` `Perf(W_n(A))`.

### From SchemeAndStackFoundations

 [§0.6](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/SchemeAndStackFoundations/README.md) supplies coherent/vector-bundle Hartogs extension. §0.9 supplies `noetherian_approximation` and `finite_presentation_limits`: qcqs schemes are inverse limits of finite-type ℤ-models with affine transitions, and finite-presentation data descend. §§0.15 and 0.24–0.26 supply Popescu approximation, perfect schemes, perfectly finitely presented maps and `W_n(X)`. §2.18 supplies `PseudoCoherence.IsPseudoCoherentComplex`, `DQCoh`, `DQCoh.affineEquiv`, `derivedTensor`, `derivedHom`, `perfect_dual`, `totalDirectImage_coproduct`, `projectionFormula`, `torIndependent_baseChange` and the perfect generator, including compact generation by perfect complexes. EnhancedDerivedSheaves E5:presentability supplies the complementary compact-factorization characterization. Its pseudo-coherence is a local bounded-above finite-free resolution condition; Layer 1 adds the finite-level m refinement. The base-change formula holds for qcqs f and a Tor-independent square, with arbitrary quasicoherent derived input; Layer 2 realizes its enhanced transformation on K/G models. §§2.12–2.14 supply the Nisnevich topology, elementary squares, all henselian points indexed by étale objects and their points, the abelian dimension bound and Čech comparison. Their Brown–Gersten target concerns complexes on Sm/S over Noetherian finite-dimensional S; the new spectral Zariski-space version is §4.1. §2.6 supplies affine cohomology, qcqs Čech bounds, coproduct compatibility and relative Serre vanishing. Section 4.19, `Formal.DeJong.alteration_theorem`, supplies regular alterations of integral separated finite-type schemes over `𝔽_p`. Affine refinement, reduction and perfection give the h-local regular perfections used in §4.11. The formal Witt gluing and finite ramified coefficient geometry extend §§0.24–0.26 with the hypotheses of §§3.8–3.9. Section 3.8 here constructs the mixed-characteristic Frobenius lifts and their completed-colimit identification; the supported K-categories are constructed here. §§5.4 and 5.7 supply projective geometry, the resolution-property predicate `Chow.HasResolutionProperty`, geometric K₀/G₀, Euler pushforward and the natural geometric Chern character. Layer 5 supplies cycles, Chow groups, intersection, Chern/Todd and Whitney identities. The integral leading-Chern identity for a subvariety of smooth quasi-projective X is a target of §7.2; it is not an imported supported-Chern construction on arbitrary regular schemes. §5.8 supplies geometric GRR for projective morphisms of smooth quasi-projective varieties; in the proper quasi-projective source/target scope a proper morphism is projective. The K/G realization comparison is proved here. Broader regular-scheme formulas carry the equally broad intersection-theory interfaces as explicit hypotheses.

### From StableReduction, AlgebraicModuliForArithmeticGeometry and JacobianChallenge

 StableReduction Layer 4 supplies Rees blowups and their exceptional-divisor geometry; Layer 5 here proves the additional regular-immersion and K-theoretic comparisons. SchemeAndStackFoundations §§0.3 and 5.4 supply projective bundles; its line convention is `P_quot(E∨)`, so apply the supplied dual-convention comparison to obtain `P_quot(E)` here. AlgebraicModuliForArithmeticGeometry §1.3 supplies flags built from that geometry and §1.5 supplies field projective-space regularity; §5.4 extends its predicate and propagation theorem to relative projective bundles, with an explicit field comparison. The flag interfaces are §1.3’s `flagBundle` target and its prose API: the structure map, the ith quotient of rank n−aᵢ with nested universal kernels, and arbitrary base change of flags and universal steps; Layer 6 adds the K₀ class identity of the universal line quotients and the K-theoretic splitting theorem. JacobianChallenge A supplies Picard/divisor dictionaries with residue degrees; B supplies curve Riemann–Roch, Serre duality and the function-field/geometric comparison; C supplies coherent higher direct images for every proper scheme morphism over a locally Noetherian base, without flatness of the morphism or coefficient, and finite cohomology over a Noetherian affine base. Its cohomology-and-base-change criteria retain flatness of the coherent coefficient over the base; the curve case is a specialization. The general derived Tor-independent theorem comes from SchemeAndStackFoundations §2.18; its K/G-transfer homotopy is constructed here.

### From UnstableMotivicHomotopyTheory

UnstableMotivicHomotopyTheory §2.3 supplies the pointed A¹-homotopy category `H•(S)` over a Noetherian base of finite Krull dimension, its §§1.3 and 2.1 the comparison with pointed simplicial Nisnevich sheaves, and its §4.3 the infinite Grassmannians with `BGL_n ≅ Gr(n, ∞)`. §6.9 here proves K-representability and Riou's uniqueness on that category.

### From ReductiveGroups and quasicoherent descent

ReductiveGroups Layers 0–1 supply the affine group-scheme/comodule dictionary, tensor and dual representation functors; Layer 4 supplies the diagonalizable grading dictionary, and Layer 9 supplies the split integral group schemes. Sections 10A–10B supply the field weight decomposition and formal characters, highest-weight triangularity, classification of absolutely simple rational representations by dominant weights, and arbitrary-field base change in the split connected reductive case. SchemeAndStackFoundations §1.1 supplies effective quasicoherent descent, and AlgebraicVectorBundles L0B–L0C supplies the affine finite-projective dictionary and its polynomial functors. Sections 6.3.1–6.3.3 add the exact integral representation groups, Dedekind-base K₀-valued characters and the exact Grothendieck-ring realization of field characters, generic and residue comparisons and associated-projective K₀ operations. These are not inferred from complex semisimple representation theory.

## References

All statements above are mathematical targets. The locators refer to the following versions; page numbers of a different published edition are not silently substituted.

- **Weibel.** Charles A. Weibel, [The K-book: an introduction to algebraic K-theory](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.pdf). Author-hosted combined draft of 29 August 2013 (Kbook.pdf); PDF page = book page + 8; the published AMS GSM 145 numbering differs.
- **TT90.** R. W. Thomason and Thomas Trobaugh, [Higher algebraic K-theory of schemes and of derived categories](https://gwern.net/doc/math/1990-thomason.pdf). The Grothendieck Festschrift, vol. III, Progr. Math. 88, Birkhäuser 1990, pp. 247–435; scanned copy of 189 PDF pages, printed page = PDF page + 246.
- **Stacks.cohomology.** The Stacks Project Authors, [The Stacks Project, Chapter Cohomology of Sheaves (tag 01DW)](https://stacks.math.columbia.edu/download/cohomology.pdf). Chapter PDF cohomology.pdf, version ed88ff78 compiled 14 July 2026; results cited by section numbers and tags.
- **Stacks.perfect.** The Stacks Project Authors, [The Stacks Project, Chapter Derived Categories of Schemes (tag 08CU)](https://stacks.math.columbia.edu/download/perfect.pdf). Chapter PDF perfect.pdf, version ed88ff78 compiled 14 July 2026.
- **Stacks.more-algebra.** The Stacks Project Authors, [The Stacks Project, Chapter More on Algebra (tag 05E3)](https://stacks.math.columbia.edu/download/more-algebra.pdf). Chapter PDF more-algebra.pdf, version ed88ff78 compiled 14 July 2026.
- **Stacks.derived.** The Stacks Project Authors, [The Stacks Project, Chapter Derived Categories (tag 05QI)](https://stacks.math.columbia.edu/download/derived.pdf). Chapter PDF derived.pdf, version ed88ff78 compiled 14 July 2026.
- **Schlichting.** Marco Schlichting, [Negative K-theory of derived categories](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/schlneg.pdf). Author preprint dated 16 June 2003 (28 pages), locators use the preprint pagination; published in Math. Z. 253 `(2006)`.
- **Totaro.2004.** Burt Totaro, [The resolution property for schemes and stacks](https://arxiv.org/pdf/math/0207210). arXiv:math/0207210v1 (23 July 2002), 23 pages; published J. reine angew. Math. 577 `(2004)`. Locators use the arXiv version.
- **Quillen.** Daniel Quillen, [Higher algebraic K-theory: I](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/Quillen-Higher-I.pdf). Published LNM 341 `(1973)`, pp.85–147, scan on a University of Rochester faculty page. Two page sequences: scan header 77–139, LNM footer 85–147; physical PDF page = header−76 = LNM page−84. Theorem 5.13 is header p.127, LNM p.135, PDF p.51.
- **Thomason.1985.** R. W. Thomason, [Algebraic K-theory and étale cohomology](http://www.numdam.org/item/10.24033/asens.1495.pdf). Annales scientifiques de l'École Normale Supérieure `(4)` 18 `(1985)`, 437-552 (numdam copy; PDF page = printed page - 435)
- **Stacks.Properties.** The Stacks Project Authors, [The Stacks Project, Chapter 28: Properties of Schemes](https://stacks.math.columbia.edu/download/properties.pdf). Chapter PDF; results cited by section and tag.
- **Thomason93.** R. W. Thomason, [Les K-groupes d'un schéma éclaté et une formule d'intersection excédentaire](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0112/LOG_0023.pdf). Inventiones mathematicae 112 `(1993)`, 195–215, Göttingen digitisation-centre scan; PDF page = printed page − 193, including one cover page.
- **Stacks.** The Stacks project authors, [The Stacks project](https://stacks.math.columbia.edu). Online version; results identified by stable tags.
- **Soulé.** Christophe Soulé, [Opérations en K-théorie algébrique](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/S0008414X00008427). Canadian Journal of Mathematics 37 `(1985)`, no. 3, 488–550 (published version, from the journal's open archive)
- **GS99.** Henri Gillet and Christophe Soulé, [Filtrations on higher algebraic K-theory](http://web.archive.org/web/20210416024831id_/https://faculty.math.illinois.edu/K-theory/0327/fff.pdf). Archived author/preprint fff.pdf, 60 pages; locators use its own numbered pages. Published in PSPM 67 `(1999)`, pp. 89–148. The locators above use the archived 60-page version, rather than the 66-page CERN IHES-M-98-82 version.
- **Serre.1968.** Jean-Pierre Serre, [Groupes de Grothendieck des schémas en groupes réductifs déployés](http://www.numdam.org/item/10.1007/BF02684589.pdf). Publications mathématiques de l'IHÉS 34 `(1968)`, 37–52 (NUMDAM scan)
- **Kal80.** Wilberd van der Kallen, [Homology stability for linear groups](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0060/LOG_0015.pdf). Inventiones mathematicae 60 `(1980)`, 269–295, Göttingen digitisation-centre scan; the GDZ PDF has 28 physical pages, with the article on PDF pp.2–28 and printed page = PDF page + 267.
- **Kratzer.** Christian Kratzer, [λ-Structure en K-théorie algébrique](https://gdz.sub.uni-goettingen.de/download/pdf/PPN358147735_0055/LOG_0018.pdf). Commentarii Mathematici Helvetici 55 `(1980)`, 233–254 (GDZ scan)
- **Riou.** Joël Riou, [Algebraic K-theory, A¹-homotopy and Riemann–Roch theorems](https://arxiv.org/pdf/0907.2710). arXiv:0907.2710v2 (9 September 2009)
- **Feliu.** Elisenda Feliu, [A chain morphism for Adams operations on rational algebraic K-theory](https://arxiv.org/pdf/0808.3882v2). arXiv:0808.3882v2 (2 April 2009), 40 pages.
- **Borel–Serre.** Armand Borel and Jean-Pierre Serre, [Le théorème de Riemann-Roch](http://www.numdam.org/item/10.24033/bsmf.1500.pdf). Bulletin de la SMF 86 `(1958)`, 97–136 (NUMDAM scan)
- **GS87.** Henri Gillet and Christophe Soulé, [Intersection theory using Adams operations](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0090/LOG_0018.pdf). Published Inventiones 90 `(1987)`, pp.243–277. The GDZ PDF has 37 physical pages; the article occupies PDF pp.2–36, with printed page = PDF page+241.
- **BS17.** Bhargav Bhatt and Peter Scholze, [Projectivity of the Witt vector affine Grassmannian](https://arxiv.org/pdf/1507.06490v3). arXiv:1507.06490v3, 61 PDF pages, the preprint of the 2017 Inventiones article; all locators use this version.
- **Zhang.2021.** Wei Zhang, [Weil representation and Arithmetic Fundamental Lemma](https://archive.ymsc.tsinghua.edu.cn/pacm_download/21/12000-annals.2021.193.3.5.pdf). Ann. Math. 193 `(2021)`, 863–978; 116-page published PDF; printed page = PDF page + 862.
- **LiLiu.2021.** Chao Li and Yifeng Liu, [Chow groups and L-derivatives of automorphic motives for unitary groups](https://www.math.columbia.edu/~chaoli/AIPF.pdf). Author final copy, 20 October2021, 67 pages; AppendixB on PDF60–62. Published Ann. Math. 194 `(2021)`.
- **Zhu.2017.** Xinwen Zhu, [Affine Grassmannians and the geometric Satake in mixed characteristic](https://annals.math.princeton.edu/wp-content/uploads/annals-v185-n2-p02-p.pdf). Published Ann. Math. 185 `(2017)`,403–492; RemarkB.3, printed483.
- **Bhatt.2014.** Bhargav Bhatt, [Algebraization and Tannaka duality](https://arxiv.org/pdf/1404.7483v1). arXiv:1404.7483v1, 35 pages; Lemma5.12 and Remark5.13 on PDF23.
- **Scholze.** Peter Scholze, [Berkovich Motives](https://people.mpim-bonn.mpg.de/scholze/BerkovichMotives.pdf). Author copy dated21 January2026, 65 pages; §8 Proposition8.8 on PDF47. Published JAMS39(2026)697–764; no assertion that the versions coincide.
- **Hoyois.2016.** Marc Hoyois, [A trivial remark on the Nisnevich topology](https://hoyois.app.uni-regensburg.de/papers/allagree.pdf). Author note dated 30 January 2016, one page.
- **AsokHoyoisWendt.2015.** Aravind Asok, Marc Hoyois and Matthias Wendt, [Affine representability results in A¹-homotopy theory I: vector bundles](https://arxiv.org/pdf/1506.07093v2). arXiv:1506.07093v2, 20 pages; numbered pages11–12 are PDF11–12.
- **Brown–Gersten.** Kenneth S. Brown and Stephen M. Gersten, [Algebraic K-theory as generalized sheaf cohomology](https://pi.math.cornell.edu/~kbrown/scan/1973.0341.0266.pdf). Published LNM 341 `(1973)`, pp.266–292, author-hosted scan; two preliminary PDF pages, printed page = PDF page +263.
- **Stacks.Divisors.0GML.** The Stacks Project Authors, [The Stacks Project, Divisors](https://stacks.math.columbia.edu/tag/0GML). Tag 0GML, Divisors Lemma 31.17.8.
- **Panin.2003.** Ivan Panin, [The equicharacteristic case of the Gersten conjecture](https://www.mathnet.ru/eng/tm394). Trudy Mat. Inst. Steklova 241 `(2003)`, 169–178, original English-language article. The English translation has pagination 154–163. Use the original pagination here.
- **Geisser.** Thomas Geisser, *p-adic K-theory of Hecke characters of imaginary quadratic fields and an analogue of Beilinson’s conjectures*, author-hosted 34-page manuscript, §1.1, pp.3–4: Moore-space coefficient operations and Bockstein compatibility in the stated finite-type-over-a-field scope. [PDF](https://www2.rikkyo.ac.jp/web/geisser/padicKtheory.pdf).
- **Gillet.1980.** Henri Gillet, [Riemann–Roch theorems for higher algebraic K-theory](https://www.ams.org/bull/1980-03-02/S0273-0979-1980-14828-4/). Bull. Amer. Math. Soc. (N.S.) 3 `(1980)`, no. 2, 849–852, the announcement of Gillet.1981. Cited as a whole, without locators.
- **Gillet.1981.** Henri Gillet, [Riemann–Roch theorems for higher algebraic K-theory](https://doi.org/10.1016/S0001-8708(81)80006-0). Advances in Mathematics 40 `(1981)`, 203–289. Locators use its printed page numbers; in the publisher's 87-page PDF, printed page = PDF page+202.
- **Schneider.** Peter Schneider, [Introduction to the Beilinson conjectures](https://math.stanford.edu/~conrad/BSDseminar/refs/BeilinsonintroI.pdf). In M. Rapoport, N. Schappacher and P. Schneider (eds.), *Beilinson's Conjectures on Special Values of L-Functions*, Perspectives in Mathematics 4, Academic Press 1988, pp. 1–35; institutional seminar copy of 35 pages, PDF page = printed page. Its §4 writes `c_{i,j}` on `K_i` with weight j, the reverse of the order fixed here.
- **Soulé.1979.** Christophe Soulé, [K-théorie des anneaux d'entiers de corps de nombres et cohomologie étale](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0055/LOG_0021.pdf). Inventiones mathematicae 55 `(1979)`, 251–295, Göttingen digitisation-centre scan; printed page = PDF page + 249. Chapter II is pp. 256–265; ℓ is an odd prime throughout, and `c̃_{i,k}` has cohomological degree `k=2i−j`.
- **WeibelChern.** Charles Weibel, [Étale Chern classes at the prime 2](https://sites.math.rutgers.edu/~weibel/archive/papers-dir/chernclass.pdf). Author-hosted preprint, PDF page = printed page; published in the proceedings of the 1991 Lake Louise conference on algebraic K-theory and algebraic topology, NATO ASI Series C 407 `(1993)`. Its `c_{ik}` has cohomological degree `k=2i−j`.
- **HuberWildeshaus.** Annette Huber and Jörg Wildeshaus, [Classical motivic polylogarithm according to Beilinson and Deligne](https://www.maths.tcd.ie/EMIS/journals/DMJDMV/vol-03/03.pdf). Documenta Mathematica 3 `(1998)`, 27–133, EMIS copy; printed page = PDF page + 26. Appendix B begins on p.94.
- **Jannsen.1988.** Uwe Jannsen, [Continuous étale cohomology](https://epub.uni-regensburg.de/26684/1/jannsen12.pdf). Mathematische Annalen 280 `(1988)`, 207–245, Regensburg repository scan; locators use the printed pages, §6 beginning on p.235.
- **amm-perfectoid.** Benjamin Antieau, Akhil Mathew, Matthew Morrow, *The K-theory of perfectoid rings*, arXiv:2203.06472 (2022).
