# Roadmap: cohomology of affine group schemes, pro-algebraic groups and current algebras

**Summary.** Let `k` be a field and `G` an affine group scheme over `k`, possibly of infinite
type, with coordinate Hopf algebra `O(G)`. Its rational (Hochschild) cohomology `Hⁿ(G, M)`, for a
rational `G`-module `M`, is the cohomology of the complex `M ⊗ O(G)^{⊗n}`, equivalently the right
derived functors of `M ↦ M^G`. This roadmap develops the parts of that theory which go beyond its
construction: functoriality in the group, cohomology of pro-algebraic groups as a colimit over
algebraic quotients, the Hochschild–Serre spectral sequence of a normal closed subgroup scheme,
and, in characteristic zero, the comparison with Lie algebra cohomology. It then computes the
cohomology of current algebras and of arc groups.

The headline theorems are these.

- *Cohomology of limits.* If `G = lim G_i` is a filtered limit of affine group schemes and `M` is
  a rational `G_{i₀}`-module, then `Hⁿ(G, M) = colim_i Hⁿ(G_i, M)`.
- *Hypercohomology.* For an affine group scheme `G` over a commutative ring with flat coordinate
  ring and a bounded-below complex `D` of rational `G`-modules, rational hypercohomology
  `Hⁿ(G, D)` has a convergent spectral sequence `E₂^{a,b} = Hᵃ(G, H^b(D)) ⇒ H^{a+b}(G, D)`,
  compatible with any auxiliary grading coming from an action of a diagonalizable group, such as
  the loop-rotation weight.
- *Hochschild–Serre.* For a normal closed subgroup scheme `N ⊆ G` over a field there is a natural
  spectral sequence `E₂^{p,q} = Hᵖ(G/N, H^q(N, M)) ⇒ H^{p+q}(G, M)`, with its five-term exact
  sequence; no finiteness hypothesis on `G` is made. For a semidirect product `Q ⋉ K` with `Q`
  linearly reductive, restriction is an isomorphism `Hⁿ(Q ⋉ K, M) ≅ Hⁿ(K, M)^Q`; this is proved
  directly (2.6), without quotients or spectral sequences.
- *Hochschild's comparison.* Over a field of characteristic zero, for a smooth unipotent group
  `U`, `Hⁿ(U, M) ≅ Hⁿ(Lie U, M)`, equivariantly for groups acting on `U` by automorphisms; for a
  smooth connected group `G` of finite type with Levi decomposition `G = U ⋊ L`,
  `Hⁿ(G, M) ≅ Hⁿ(Lie G, Lie L; M)`, relative Lie algebra cohomology.
- *Garland–Lepowsky.* Let `𝔤` be a symmetrizable Kac–Moody algebra over a field of
  characteristic zero, `𝔭_J = 𝔤_J ⊕ 𝔲_J` the standard parabolic of a subset `J` of the simple
  roots whose Cartan submatrix `A_J` is of finite type (so that the Levi factor `𝔤_J` is
  finite-dimensional), with opposite nilradical `𝔲_J⁻`, and `L(λ)` the integrable simple module of
  any dominant integral weight `λ`. Then
  `H_p(𝔲_J⁻, L(λ)) ≅ ⊕_{w ∈ ᴶW, ℓ(w) = p} L_J(w·λ)` as `𝔤_J`-modules, `ᴶW` the minimal representatives of `W_J \ W` and `L_J(μ)` the simple integrable
  `𝔤_J`-modules (4.4). The proof is Kostant's Laplacian, which acts on the `L_J(ξ)`-isotypic
  part of the chain complex by `½(|λ + ρ|² − |ξ + ρ|²)`. Finite type is Kostant's theorem, in
  homological and in cohomological form `H^p(𝔲_J, L(λ)) ≅ ⊕_{w ∈ ᴶW, ℓ(w) = p} L_J(w·λ)`.
- *Currents.* For a split simple Lie algebra `𝔤` over a field of characteristic zero, the
  affine case with `J` the finite nodes and `λ = 0` is Garland's theorem
  `Hⁿ(t𝔤[t], k) ≅ ⊕_{w ∈ W^aff_0, ℓ(w) = n} L(w·0)` as graded `𝔤`-modules, `W^aff_0` the
  minimal coset representatives of the finite Weyl group in the affine Weyl group. Consequently,
  for every finite-dimensional semisimple `𝔤`, `Hⁿ(t𝔤[t], k)^𝔤 = 0` for `n > 0`,
  `H^*(𝔤[t], 𝔤; k) = k` and restriction gives `H^*(𝔤[t], k) ≅ H^*(𝔤, k)`. For `𝔤 = 𝔰𝔩₂` this
  reads `Hⁿ(t𝔰𝔩₂[t], k) ≅ L(2n)` in `t`-degree `n(n+1)/2`, and the Laplacian becomes the identity
  `d∂ + ∂d = 2w − ½Ω` on the Chevalley–Eilenberg complex of `t𝔰𝔩₂[t]`, with `w` the weight and
  `Ω` the Casimir of the constant `𝔰𝔩₂` (4.5).
- *Arc groups.* Let `G` be a connected semisimple group over a field of characteristic zero and
  `L⁺G` its positive loop group, the affine group scheme whose points over a `k`-algebra `R` are
  `G(R⟦t⟧)`. Its rational cohomology is trivial, `H^*(L⁺G, k) = k`, by 2.6, 3.3 and the
  vanishing of `Hⁿ(t𝔤[t], k)^𝔤`; `G = SL₂` and `G = PGL₂` are the rank-one instances. For `G ≠ 1`,
  each jet group `J_N G`, with points `G(R[t]/t^N)`, has
  nonzero higher cohomology for `N ≥ 2`: the vanishing is a property of the limit. In low
  loop-rotation weight, `H¹` and `H²` of `L⁺G` with coefficients in a `G`-module `M` are computed
  explicitly; for instance `H¹(L⁺G, 𝔤) = k` in weight one for absolutely simple `𝔤`, and
  `H²(L⁺SL₂, M) = Hom_{SL₂}(L(4), M)` sits in weight three.

The construction of rational cohomology, the cofree resolution, enough injectives, the long exact
sequence and algebraic induction are ReductiveGroups Layer 1.1; the vanishing of positive-degree
cohomology for linearly reductive groups is ReductiveGroups Layer 6A. The hypercohomology and
composite-functor spectral sequences are SpectralSequencesAndConvergencePartII Layers 2 and 3.
The Chevalley–Eilenberg complex is Tau Ceti's (Convention 3). Symmetrizable
Kac–Moody algebras, their Levi data, Weyl groups and minimal coset representatives, integrable
highest-weight modules, complete reducibility and the generalized Casimir are KacMoody Layers 0–3;
Kostant's theorem, the finite-type case of Garland–Lepowsky, is owned here (4.4), with its
cohomological form; ArithmeticLocallySymmetricSpaces ALS.4.5 derives from it the form for the
nilradicals of parabolics of split reductive groups. Jet groups, the positive loop group and its
congruence subgroups come from FormalConnectionsOpers F3.1 and from Tau Ceti's jet and
positive-loop Hopf algebras. AffineLieAlgebras A1 owns the continuous cochains of currents and the
continuous degree-two cohomology of `𝔤((t))`; Layer 4 here computes the continuous cohomology of
the positive part `𝔤⟦t⟧` in all degrees.

Layer 1 adds functoriality in the group, the colimit theorem for pro-algebraic groups, and
rational hypercohomology of bounded-below complexes with its spectral sequence. Layer 2
builds quotients by normal subgroups for Hopf algebras of arbitrary type, the injectivity of
`O(G)` as an `O(N)`-comodule, Shapiro's lemma and the Hochschild–Serre spectral sequence. Layer 3
supplies the Lie algebra side (long exact sequences and the Hochschild–Serre reduction for
Lie algebras) and proves Hochschild's comparison theorems in characteristic zero. Layer 4 develops
current algebras, their weight gradings and continuous cohomology, the low-weight computations, the
Garland–Lepowsky theorem for the parabolics of symmetrizable Kac–Moody algebras whose Levi factor
is of finite type, and its specialization to currents with the `𝔰𝔩₂` case. Layer 5 assembles the
jet groups and arc groups.

The roadmap works in characteristic zero. Layers 1 and 2 are characteristic-free, but every
computation (Layers 3–5) assumes characteristic zero, and positive characteristic, in particular
the cohomology of arc groups over fields of odd characteristic, is excluded (Scope and ownership).

## Conventions

1. **Groups and modules.** `k` is a field throughout, except where Layer 1 allows a commutative
   ring. An affine group scheme `G` over `k` is a commutative Hopf algebra `O(G)`, Tau Ceti's
   `CommHopfAlgCat k`; "algebraic" means `Algebra.FiniteType k O(G)`, Tau Ceti's
   `TauCeti.FiniteTypeCommHopfAlgCat k`. A *pro-algebraic group* is an affine group scheme over a
   field; no separate notion is introduced, and every one is a filtered limit of algebraic groups
   (1.1). A rational `G`-module is a right `O(G)`-comodule, `TauCeti.Comodule k O(G) M`, of any
   dimension. Invariants are `M^G = TauCeti.Comodule.fixedSubcomodule`, `{m | ρ(m) = m ⊗ 1}`.
2. **Rational cohomology.** `Hⁿ(G, M)` is the cohomology of ReductiveGroups Layer 1.1's
   Hochschild complex `Cⁿ(G, M) = M ⊗ O(G)^{⊗n}`, coefficient first, Hopf factors bracketed to
   the left, cofaces in the order `ρ_M, Δ₁, …, Δₙ, (− ⊗ 1)`, differential the alternating sum in
   that order. Tau Ceti has this complex as `TauCeti.Comodule.hochschildComplex k O(G) M` with
   cohomology `TauCeti.Comodule.Cohomology.cohomology`. Layer 1.1 identifies it with the right
   derived functors of `M ↦ M^G` on `ComoduleCat k O(G)`; every statement here may use either
   model, and identifications are always through that comparison.
3. **Lie algebra cohomology.** `Hⁿ(𝔤, M)` is the cohomology of the Chevalley–Eilenberg complex
   with cochains all alternating maps `𝔤 [⋀^Fin n]→ₗ[k] M` and the differential
   `(dω)(x₀, …, xₙ) = Σᵢ (−1)ⁱ xᵢ·ω(…, x̂ᵢ, …) + Σ_{i<j} (−1)^{i+j} ω([xᵢ, xⱼ], …, x̂ᵢ, …, x̂ⱼ, …)`,
   Tau Ceti's `TauCeti.LieModule.Cohomology.d`. For a Lie subalgebra `𝔰 ⊆ 𝔤`, relative cochains
   are those vanishing when one argument lies in `𝔰` and annihilated by the Lie derivative of
   every element of `𝔰`;
   `Hⁿ(𝔤, 𝔰; M)` is their cohomology (Tau Ceti's `TauCeti.LieModule.Cohomology.relativeCochains`
   and `relativeCohomology`). The Lie algebra of `G` is the
   counit-derivation Lie algebra `Derivation k O(G) (TauCeti.Bialgebra.CounitAlgebra k O(G) k)`,
   acting on a rational module by `TauCeti.Comodule.differential`; its bracket convention is ReductiveGroups Layer 2's
   (`XY − YX` in `𝔤𝔩ₙ`).
4. **Currents.** The variable is `t` for both Lie algebras and groups. For a Lie algebra `𝔤`:
   `𝔤[t] = k[t] ⊗ 𝔤`, `t𝔤[t]` the kernel of evaluation at `0`, `𝔤[t]/t^N = k[t]/(t^N) ⊗ 𝔤`, and
   `𝔤⟦t⟧ = k⟦t⟧ ⊗ 𝔤`, all with Mathlib's `LieAlgebra.ExtendScalars` bracket; `𝔤` sits in each as
   the constant currents `1 ⊗ 𝔤`. For finite-dimensional `𝔤`, `𝔤⟦t⟧` is the inverse limit of the
   `𝔤[t]/t^N`.
5. **Weights.** The *weight* (or `t`-degree) is the grading with `t^m ⊗ x` of weight `m`. A
   cochain on `t𝔤[t]` has weight `w` when it vanishes on all tuples of total weight `≠ w`; so the
   functional dual to `t^m ⊗ x` has weight `+m`, not `−m`. On the group side, `𝔾_m` acts on the
   positive loop group `L⁺G` and on each jet group by loop rotation `t ↦ λt`, and on their
   coordinate rings by `f ↦ f(λ · −)`; for a module of the semidirect product with `𝔾_m`, the
   weight-`w` part of `Hⁿ` is the `λ^w`-eigenspace, and the comparisons of Layer 5 match it with
   the weight of Convention 5 (shifted by the coefficient weight; 5.1, Checks).
6. **Characteristic.** Layers 1 and 2 hold over every field (Layer 1 over every commutative ring
   where stated). Layers 3–5 assume characteristic zero, stated in each item. Positive
   characteristic is outside this roadmap: Hochschild's comparison (3.3) fails there, and
   `SL₂` is not linearly reductive, so 2.6 does not apply to it; no statement is made for it.
7. **𝔰𝔩₂.** The basis is `e, h, f` with `[h, e] = 2e`, `[h, f] = −2f`, `[e, f] = h`; `L(m)` is the
   simple `𝔰𝔩₂`-module of highest weight `m`, of dimension `m + 1`; `L(2) = 𝔰𝔩₂`.
8. **Affine Weyl group.** For a split simple `𝔤` with pinning, the untwisted affine root data,
   real and imaginary roots, `δ`, the affine Weyl group `W^aff`, its length function and the dot
   action `w·λ = w(λ + ρ̂) − ρ̂` are KacMoody Layers 0–2 for the untwisted affine Cartan matrix of
   `𝔤` (KacMoody 1.5). `W^aff_0 ⊆ W^aff` is the set of minimal-length representatives of the cosets
   `W w`, `W` the finite Weyl group: the inverses of KacMoody 2.3's minimal representatives `W^J`
   of `W^aff/W_J`, with `J` the finite nodes, so that `W_J = W`. The finite part
   of `w·0` is its restriction to the Cartan of `𝔤`, and its weight in the sense of Convention 5
   is `−⟨w·0, d⟩`.
9. **Spectral sequences.** Indexing is classical: `E₂^{p,q} = Hᵖ(G/N, H^q(N, M))`, `d_r` of
   bidegree `(r, 1 − r)`, as in SpectralSequencesAndConvergencePartII.
10. **Tau Ceti declarations.** A Tau Ceti declaration named in this README is in the pinned
    revision.

## Layer 1: functoriality and pro-algebraic groups

### 1.1 Pro-algebraic presentation and comodules over directed unions

For a commutative Hopf algebra `A` over a field, the finitely generated Hopf subalgebras form a
directed family whose union is `A`; this is Tau Ceti's
`CommHopfAlgCat.exists_finiteType_injective_range_contains` (every finite subset lies in the image
of an injective map from a finite-type commutative Hopf algebra). Package it as a filtered diagram
in `CommHopfAlgCat k` with colimit `A`, so `G = Spec A` is the filtered limit of the algebraic
groups `Spec Aᵢ` along faithfully flat transition maps (2.1). For a Tannakian group the same
presentation is MotivesAndAlgebraicCycles 6.3; the two agree as diagrams of Hopf subalgebras.

More generally let `(Aᵢ, φᵢⱼ)` be a directed system of commutative Hopf algebras over a
commutative ring `R`, with colimit `A = colim Aᵢ`, the Hopf algebra `DirectLimit.instHopfAlgebra`
of Tau Ceti (transition maps not required injective). Prove:

- every finite-dimensional `A`-comodule over a field is, up to isomorphism, the corestriction of
  an `Aᵢ`-comodule for some `i`, and two such descents become isomorphic at a later stage; a
  comodule morphism between corestrictions descends to a later stage. Route: the coefficient
  coalgebra of a finite-dimensional comodule is finite-dimensional and so lies in the image of
  some `Aᵢ`.
- every `A`-comodule over a field is the directed union of its finite-dimensional subcomodules,
  each defined over some stage (Tau Ceti `iUnion_finiteSubcomodules_eq_univ`).

*Needs:* Tau Ceti `CommHopfAlgCat.exists_finiteType_injective_range_contains`,
`DirectLimit.instHopfAlgebra`, the finite-subcomodule theorems; MotivesAndAlgebraicCycles 6.3 for
the Tannakian comparison.

### 1.2 Functoriality in the group

For a Hopf algebra map `φ : B → A` (a homomorphism `G → G'` with `O(G') = B`) and a `B`-comodule
`M`, let `φ^*M` be `M` with coaction `(id ⊗ φ)ρ` (Tau Ceti `Corestrict`). Define the pullback
cochain map `M ⊗ B^{⊗n} → M ⊗ A^{⊗n}`, `m ⊗ b₁ ⊗ ⋯ ⊗ bₙ ↦ m ⊗ φ(b₁) ⊗ ⋯ ⊗ φ(bₙ)`, and the
induced `φ^* : Hⁿ(G', M) → Hⁿ(G, φ^*M)`. Prove: it commutes with the differentials; `id^* = id`
and `(ψ ∘ φ)^* = φ^* ∘ ψ^*`; it is natural in coefficient maps and commutes with the connecting
maps of ReductiveGroups Layer 1.1's long exact sequence (for flat `A` and `B`); in degree zero it
is the inclusion `M^{G'} ⊆ M^G`. Under the derived-functor model, `φ^*` is the morphism of
δ-functors extending this inclusion. Name the two special cases: *restriction* to a closed
subgroup (`φ` surjective) and *inflation* from a quotient (`φ` injective).

**Checks.**

- `H¹(G, k)` for trivial coefficients is the space of primitive elements
  `{a ∈ O(G) | Δa = a ⊗ 1 + 1 ⊗ a}`, that is `Hom(G, 𝔾_a)`: the cocycle condition on
  `a ∈ k ⊗ O(G)` is `1 ⊗ a − Δa + a ⊗ 1 = 0` and `d⁰ = 0` on trivial coefficients. Pullback along
  `φ` sends a primitive element `a` to `φ(a)`.
- For the inclusion `k[x] → k[x, y]` of `O(𝔾_a)` into `O(𝔾_a²)` (projection `𝔾_a² → 𝔾_a`),
  inflation on `H¹(−, k)` is the inclusion of primitive elements: `kx ⊆ kx ⊕ ky` in
  characteristic zero, and `span{x^{p^i}} ⊆ span{x^{p^i}, y^{p^i}}` in characteristic `p`, where
  `Δ(x^p) = x^p ⊗ 1 + 1 ⊗ x^p` makes `x^p` primitive.

*Needs:* ReductiveGroups Layer 1.1 (complex, long exact sequence, derived-functor comparison);
Tau Ceti `TauCeti.Comodule.Cohomology.cochainsMap`, `Corestrict`.

### 1.3 Cohomology commutes with filtered colimits of Hopf algebras

With `(Aᵢ)` as in 1.1 over a commutative ring `R`, `A = colim Aᵢ`, and `M` an `A_{i₀}`-comodule:

    colim_{i ≥ i₀} Hⁿ(Aᵢ, M) ≅ Hⁿ(A, M),

the map induced by the pullbacks of 1.2. Route: `M ⊗ (−)^{⊗n}` commutes with filtered colimits,
so the Hochschild complex of `A` is the filtered colimit of those of the `Aᵢ`, and filtered
colimits of modules are exact (Mathlib's exactness of filtered colimits in `ModuleCat`). For
arbitrary coefficients over a field: `Hⁿ(A, M)` is the colimit of `Hⁿ(Aᵢ, M_α)` over pairs of a
stage `i` and a finite-dimensional subcomodule `M_α ⊆ M` defined over `Aᵢ` (1.1), ordered by
inclusion. Cohomology also commutes with filtered colimits of coefficients for a fixed `A`, by the
same exactness (Jantzen I.4.17).

**Checks.**

- For `A = k[x₁, x₂, …]` with all `xᵢ` primitive (an infinite-dimensional vector group) and
  `Aᵢ = k[x₁, …, xᵢ]`, in characteristic zero `H¹(A, k) = ⊕ᵢ kxᵢ`, the colimit of the
  `kx₁ ⊕ ⋯ ⊕ kxᵢ`: the
  colimit, not the limit `∏ᵢ kxᵢ`, is the right answer, since a cocycle is a single element of `A`.
- Transition maps need not be injective: for the constant system `Aᵢ = A` with all `φᵢⱼ = id`
  the colimit is `Hⁿ(A, M)` itself.
- Layer 5.3's Check exhibits a class in `H³` of a jet group that dies at a later stage, so the
  colimit can vanish although no term does.

*Needs:* 1.1, 1.2; Mathlib filtered colimits in `ModuleCat` and their exactness.

### 1.4 Pro-unipotent groups detected by additive characters

Call `G` *unipotent* if every nonzero rational `G`-module has a nonzero invariant vector, and
*pro-unipotent* if `O(G)` is the directed union of Hopf subalgebras `Aᵢ` with each `Spec Aᵢ`
unipotent. Prove over every field: if `G` is pro-unipotent and `H¹(G, k) = Hom(G, 𝔾_a) = 0` then
`O(G) = k`. Route: by 1.3, `H¹(G, k)` contains each `H¹(Aᵢ, k)`, which are primitive elements of
`Aᵢ` (1.2, Checks); a unipotent algebraic group `Spec Aᵢ ≠ 1` has a nontrivial homomorphism to
`𝔾_a` (the unipotent-groups item of ReductiveGroups Layer 5: a unipotent group has a central
normal series whose quotients are subgroups of `𝔾_a`), so each `Aᵢ = k`. For smooth algebraic
groups in characteristic zero, compare this definition with Tau Ceti's `TauCeti.smoothUnipotentCommHopfAlgProperty` (geometric points act
unipotently in every finite-dimensional representation): for smooth algebraic groups over a
field the two notions agree.

**Checks.**

- `𝔾_a` is unipotent and `H¹(𝔾_a, k)` contains the class of `x`, so it is nonzero; it is `kx` in
  characteristic zero and `span{x^{p^i}}` in characteristic `p`. The trivial group is the only
  pro-unipotent group with `H¹ = 0`.
- Unipotence cannot be dropped: `𝔾_m` has `H¹(𝔾_m, k) = 0` (the only primitive element of
  `k[t, t⁻¹]` is `0`) and `O(𝔾_m) ≠ k`.

*Needs:* 1.2, 1.3; ReductiveGroups Layer 5 (unipotent groups and their central series); Tau Ceti
`TauCeti.smoothUnipotentCommHopfAlgProperty`.

### 1.5 Rational hypercohomology of bounded-below complexes

Let `R` be a commutative ring and `G` an affine group scheme over `R` with flat coordinate Hopf
algebra `H = O(G)`. The category `Comod(H)` of all right `H`-comodules is abelian (Tau Ceti's
`Abelian` instance on `TauCeti.ComoduleCat R H`) and has enough injectives (ReductiveGroups Layer
1.1; Jantzen I.3.9), and the invariants functor `F = (−)^G : Comod(H) → Mod(R)`
(`TauCeti.Comodule.fixedSubcomodule`, functorial through `Hom.fixedMap`) is left exact. For a
bounded-below cochain complex `D` of `H`-comodules define the *rational hypercohomology*
`Hⁿ(G, D) = RⁿF(D)`, `n ∈ ℤ`, the hyper-derived functor of SpectralSequencesAndConvergencePartII
§2.2 on `DerivedCategory.Plus (Comod H)`. Prove:

- *Normalization.* `Hⁿ(G, M[0]) ≅ Hⁿ(G, M)` for a comodule `M`, naturally in `M`, the right side
  being ReductiveGroups Layer 1.1's rational cohomology (SpectralSequencesAndConvergencePartII
  §2.2(i) with Layer 1.1's derived-functor comparison); and `Hⁿ(G, D) ≅ Hom(R, D[n])` in the
  derived category of `Comod(H)`, with `R` the trivial comodule, since `Hom_G(R, −) ≅ (−)^G`
  (Jantzen I.4.2(1) for complexes concentrated in degree zero). `Hⁿ(G, D) = 0` for `n` below the
  degrees of `D`, and a short exact sequence of bounded-below complexes gives a long exact
  sequence, natural in the sequence (§2.2(iii), (iv)).
- *Computation by the Hochschild double complex.* `Hⁿ(G, D)` is the `n`-th cohomology of the total
  complex of the first-quadrant-in-`q` double complex `C^q(G, D^p) = D^p ⊗ H^{⊗q}`, with the
  differential of `D` horizontally and the Hochschild differential of Convention 2 vertically.
  Route: the cofree resolutions `D^p ⊗ H^{⊗(q+1)}` of the `D^p` form a double complex of
  `F`-acyclic comodules (cofree acyclicity, ReductiveGroups Layer 1.1) whose total complex is
  quasi-isomorphic to `D` (§1.5, the acyclic assembly lemma), so Leray's acyclicity lemma
  (§2.2(v)) applies; for `D = M[0]` this is Jantzen I.4.16.
- *The hypercohomology spectral sequence.* For every bounded-below `D` there is a spectral
  sequence

      E₂^{a,b} = Hᵃ(G, H^b(D)) ⇒ H^{a+b}(G, D),

  the second hypercohomology spectral sequence of SpectralSequencesAndConvergencePartII §2.5 for
  `F` (built from a Cartan–Eilenberg resolution, §2.3), with `d_r` of bidegree `(r, 1 − r)`,
  converging strongly with finite filtrations, natural in `D` from page `2` on and invariant under
  quasi-isomorphisms. The first hypercohomology spectral sequence `′E₁^{p,q} = H^q(G, D^p)`
  (§2.4) converges to the same abutment. If `H^b(D) = 0` for `b ≠ b₀`, the spectral sequence
  degenerates to `H^{b₀ + m}(G, D) ≅ H^m(G, H^{b₀}(D))`.
- *Auxiliary gradings.* Let `Λ` be an abelian group and `T = Diag(Λ)`, with `O(T) = R[Λ]`, act on
  `G` by group automorphisms, and let `D` be a bounded-below complex of `G ⋊ T`-modules
  (`TauCeti.GrpObj.Action.coordinateHopfAlgebra`, flat because `O(G ⋊ T) ≅ H ⊗ R[Λ]`). Then each
  `Hⁿ(G, D)` is a `T`-module, that is a `Λ`-graded `R`-module (Jantzen I.2.11), and the spectral
  sequence above is a spectral sequence of `Λ`-graded modules:
  `E₂^{a,b}_λ = Hᵃ(G, H^b(D))_λ ⇒ H^{a+b}(G, D)_λ` for every `λ ∈ Λ`, and likewise for the first
  spectral sequence. Route: restriction from `G ⋊ T` to `G` sends injective comodules to
  `(−)^G`-acyclic ones (Jantzen I.4.9), so the derived functors of
  `(−)^G : Comod(O(G ⋊ T)) → Comod(R[Λ])` are the `Hⁿ(G, −)` with their `T`-action; apply
  §§2.2–2.5 to this functor, and compose with the exact weight-`λ` functor `Comod(R[Λ]) → Mod(R)`,
  `M ↦ M_λ`, which commutes with the hyper-derived functors and the spectral sequences. The
  loop-rotation weight of Convention 5 is the case `T = 𝔾_m`, `Λ = ℤ`.

*Needs:* ReductiveGroups Layer 1.1 (enough injectives for flat `H`, the Hochschild complex,
cofree acyclicity, derived-functor comparison); SpectralSequencesAndConvergencePartII §§1.5,
2.2–2.5; Tau Ceti `ComoduleCat` and its `Abelian` instance, `Comodule.fixedSubcomodule`,
`Hom.fixedMap`, `GrpObj.Action.coordinateHopfAlgebra`; Mathlib `DerivedCategory.Plus`,
`CochainComplex.IsStrictlyGE`.

**Checks.**

- *Indexing.* For the trivial group (`H = R`), `(−)^G` is the identity, `Hᵃ(1, M) = 0` for `a > 0`
  (cofree acyclicity), so `E₂^{a,b} = 0` for `a ≠ 0`, `E₂^{0,b} = H^b(D)` and `Hⁿ(1, D) = Hⁿ(D)`.
- *Weights.* For `G = 𝔾_a` over `ℚ` with `𝔾_m` acting by `λ · a = λa`, and `D = ℚ[0]`, the
  spectral sequence is concentrated in row `0` and `H¹(𝔾_a, ℚ) = ℚx` sits in weight `1`
  (Convention 5; 5.1, Checks), while `H⁰ = ℚ` sits in weight `0`.

### Examples

For `G = 𝔾_a` over `ℚ`, the class of `x ∈ k ⊗ k[x]` generates `H¹(𝔾_a, ℚ)`; Layer 3 shows
`Hⁿ(𝔾_a, ℚ) = 0` for `n ≥ 2`. Over `𝔽_p` the same group has `H²(𝔾_a, 𝔽_p) ≠ 0` (Jantzen I.4.27):
the statements of Layer 1 hold in every characteristic, while the cohomology groups they are
about depend on it.

### Dependencies

ReductiveGroups Layers 1.1 and 5; MotivesAndAlgebraicCycles 6.3; SpectralSequencesAndConvergencePartII
Layer 2 (for 1.5); Tau Ceti comodule, Hopf direct limit and finite-type approximation files;
Mathlib filtered colimits and bounded-below derived categories.

## Layer 2: normal subgroup schemes and the Hochschild–Serre spectral sequence

Throughout this layer `A = O(G)` is a commutative Hopf algebra over a field `k`, of arbitrary
type, and `N ⊆ G` is a normal closed subgroup scheme, given by a normal Hopf ideal `I`
(`TauCeti.HopfIdeal.IsNormal`), so `O(N) = A/I`.

### 2.1 Quotients by normal subgroups in arbitrary type

Let `B = A^{co A/I}` (`TauCeti.HopfIdeal.coinvariants`), a Hopf subalgebra by
`IsNormal.isHopfSubalgebra_coinvariants`, and set `G/N = Spec B`. Prove, for `A` of arbitrary
type:

- `A` is faithfully flat over every Hopf subalgebra (Takeuchi 1972, Theorem 3.1). In characteristic
  zero this is Tau Ceti's `CommHopfAlgCat.Hom.faithfullyFlat_of_injective`. In
  general, combine Tau Ceti's reduction to finite type,
  `TauCeti.CommHopfAlgCat.faithfullyFlat_of_forall_finiteType`, with the finite-type theorem of
  ReductiveGroups Layer 3 (Milne, Theorem 3.31, which its monomorphism item proves for nonreduced
  sources as well).
- the Takeuchi correspondence `I ↦ A^{co A/I}`, `B ↦ A·B⁺` between normal Hopf ideals and Hopf
  subalgebras is an order isomorphism for `A` of arbitrary type (Takeuchi 1972, Theorem 4.3).
  ReductiveGroups Layer 3 proves it for finite type; extend it by writing `A` as the directed union
  of finitely generated Hopf subalgebras `Aᵢ` (1.1), noting that `I ∩ Aᵢ` is a normal Hopf ideal of
  `Aᵢ` (the conjugation coaction preserves Hopf subalgebras) and that coinvariants and the ideals
  `A·B⁺` are compatible with the directed union, and passing to the union.
- the Galois map `A ⊗_B A → A ⊗ A/I`, `a ⊗ a′ ↦ (a ⊗ 1)·(id ⊗ π)Δ(a′)`, is bijective (`G → G/N`
  is an `N`-torsor). Route: faithful flatness and Takeuchi 1972, Theorem 4.3, or descent through
  the finite-type case.
- `G → G/N` has kernel `N` and every homomorphism `G → K` trivial on `N` factors uniquely
  through it.

*Needs:* Tau Ceti `faithfullyFlat_of_forall_finiteType`,
`CommHopfAlgCat.Hom.faithfullyFlat_of_injective`, `HopfIdeal.coinvariants`, `kernelHopfIdeal`;
ReductiveGroups Layer 3 (Takeuchi correspondence and faithful flatness in finite type, quotients);
1.1.

**Checks.**

- `N = G` gives `B = k`; `N = 1` gives `B = A`.
- For `μ_p ⊆ μ_{p²}` in characteristic `p`, `B = k[t^p]` and `A = k[t]/(t^{p²} − 1)` is free of
  rank `p` over it (ReductiveGroups Layer 3's Check).
- Infinite type: for `A = k[x₁, x₂, …]` with all `xᵢ` primitive and `I = (x₂, x₃, …)`, so that
  `N = Spec A/I` is the first coordinate copy of `𝔾_a`, `B = k[x₂, x₃, …]` and `A = B[x₁]` is free
  over `B`.
- For the positive loop group `L⁺G` (Layer 5) and `N = K₁`, the kernel of evaluation at `t = 0`,
  `B` is `O(G)` embedded by pullback along evaluation at `t = 0` (constant loops give a retraction
  of this embedding): an infinite-type instance.

### 2.2 Injectivity of the coordinate ring over a normal subgroup

Prove that `A` is injective as a right `A/I`-comodule. Route: over a field a comodule `J` is
injective when `Hom^{A/I}(−, J)` is exact on finite-dimensional comodules (every comodule is the
directed union of finite-dimensional ones, and Zorn's lemma extends maps). For finite-dimensional
`V`, `A ⊗_B Hom^{A/I}(V, A) ≅ Hom^{A/I}(V, A ⊗_B A)` by flatness of `A` over `B`, and
`A ⊗_B A ≅ A ⊗ A/I` (2.1) is cofree, hence injective; exactness of `Hom^{A/I}(−, A)` then follows
by faithful flatness. This is Cline–Parshall–Scott's criterion in the normal case (Cline, Parshall
and Scott 1977, Proposition 2.1 and Theorem 4.3, for algebraic groups over an algebraically closed
field; Takeuchi 1979, Theorem 1). Consequences:

- restriction `Comod(A) → Comod(A/I)` preserves injectives: an injective `A`-comodule is a summand
  of some `V ⊗ A` (ReductiveGroups Layer 1.1) and `V ⊗ A` with trivial `V` is injective over `A/I`.
- `Hⁿ(N, −) ∘ res` is the `n`-th right derived functor of `M ↦ M^N` on `Comod(A)`.

*Needs:* 2.1; ReductiveGroups Layer 1.1 (enough injectives, cofree comodules are injective for
injective coefficient modules); Tau Ceti `Comodule.cofree`, `Comodule.Hom.cofreeEquiv`.

### 2.3 Shapiro's lemma

For a Hopf algebra map `q : A → C` of commutative Hopf algebras over a field such that `A` is an
injective `C`-comodule through `q` (by 2.2, every surjection onto `A/I` with `I` normal), and a
`C`-comodule `M`, prove `Hⁿ(G, Ind M) ≅ Hⁿ(Spec C, M)`, where `Ind M = TauCeti.Comodule.induced q M`
is ReductiveGroups Layer 1.1's cotensor induction. Route: induction is right adjoint to the exact
corestriction (`TauCeti.Comodule.inducedEquiv`), hence preserves injectives; it is exact because
`M □_C A` is exact in `M` when `A` is an injective (equivalently coflat) `C`-comodule; and
`(Ind M)^G = M^{Spec C}` by reciprocity with the trivial module. The isomorphism is the composite of
restriction (1.2) with evaluation `Ind M → M`, and it is natural in `M` and compatible with
connecting maps. *Needs:* 2.2; ReductiveGroups Layer 1.1 (induction, reciprocity); 1.2.

**Checks.**

- `C = k` (the trivial subgroup): `Ind M = M ⊗ A` cofree and `Hⁿ(G, M ⊗ A) = 0` for `n > 0`,
  ReductiveGroups Layer 1.1's cofree acyclicity.
- `q = id`: `Ind M = M` and the isomorphism is the identity.

### 2.4 The invariants functor to the quotient

For an `A`-comodule `M`, `M^N = {m | (id ⊗ π)ρ(m) = m ⊗ 1}` is a `B`-comodule: `ρ(M^N) ⊆ M^N ⊗ B`.
Prove: `(−)^N : Comod(A) → Comod(B)` is right adjoint to inflation (corestriction along `B ⊆ A`),
which is exact, so `(−)^N` preserves injectives; `((−)^N)^{G/N} = (−)^G`; and the `B`-comodule
structure on `R^q((−)^N)(M)` has underlying vector space `H^q(N, M)` (2.2), with
`G/N` acting through the conjugation action of `G` on the Hochschild complex of `N`. Prove that `N`
acts trivially on `H^q(N, M)`, so this is an action of `G/N`. *Needs:* 2.1, 2.2.

### 2.5 The Hochschild–Serre spectral sequence

Apply SpectralSequencesAndConvergencePartII 3.2 to `F = (−)^N` and `G = (−)^{G/N}` (3.1's condition
holds because `F` has the exact left adjoint of 2.4):

    E₂^{p,q} = Hᵖ(G/N, H^q(N, M)) ⇒ H^{p+q}(G, M),

natural in `M`, strongly convergent, first quadrant (Jantzen I.6.6; Hochschild 1961 for the
algebraic-group case). From SpectralSequencesAndConvergencePartII 3.3 obtain the five-term
sequence

    0 → H¹(G/N, M^N) → H¹(G, M) → H¹(N, M)^{G/N} → H²(G/N, M^N) → H²(G, M)

and the extended sequence when `H^q(N, M) = 0` for `0 < q < m`. Identify the edge maps with
inflation and restriction of 1.2. Consequences:

- if `G/N` is linearly reductive, `Hⁿ(G, M) ≅ Hⁿ(N, M)^{G/N}` by restriction; consume Tau Ceti's
  vanishing `TauCeti.Coalgebra.IsLinearlyReductive.isZero_cohomology_succ` (ReductiveGroups 6A).
  For split extensions this is 2.6, which is proved independently.
- if `N` is linearly reductive, `Hⁿ(G, M) ≅ Hⁿ(G/N, M^N)` by inflation.
- for a semidirect product `G = N ⋊ Q` (`O(G) = O(N) ⊗ O(Q)` as algebras, Tau Ceti
  `CommHopfAlgCat/SemidirectProduct`), `G/N = Q` and restriction to `Q` splits inflation.

The construction from the abstract group case, CohomologyOfGroups 6.2, is a different instance
(discrete groups, explicit filtration); the two are not compared here.

**Checks.**

- For `G = 𝔾_m × 𝔾_a` and `N = 𝔾_a` in characteristic zero, `H¹(G, k) = H¹(𝔾_a, k)^{𝔾_m} = kx`,
  since `𝔾_m` acts trivially. For `G = 𝔾_m ⋉ 𝔾_a` with `𝔾_m` acting on `𝔾_a` by a nontrivial
  character, `H¹(G, k) = 0`: `𝔾_m` acts on `kx` by that character.
- In characteristic `p`, for the Frobenius extension `1 → α_p → 𝔾_a → 𝔾_a → 1` (`O(G) = k[x]`,
  `B = k[y]` with `y ↦ x^p`), the start of the five-term sequence is
  `0 → span{y^{p^i}} → span{x^{p^i}} → kx`: inflation sends `y^{p^i}` to `x^{p^{i+1}}`, so it is
  injective but misses `x`, and restriction to `α_p` (`O(α_p) = k[x]/(x^p)`) sends `x` to the
  generator of `H¹(α_p, k) = kx` and kills `x^{p^i}` for `i ≥ 1`, so it is surjective and the
  transgression to `H²` vanishes on it.

*Needs:* 2.1–2.4, 1.2; SpectralSequencesAndConvergencePartII 3.1–3.3; ReductiveGroups 6A and Tau
Ceti's linearly reductive vanishing.

### 2.6 Semidirect products with a linearly reductive factor

This item is standalone: it uses neither the quotients of 2.1 nor the spectral sequence of 2.5.
Let `k` be a field, `K` and `Q` affine group schemes over `k` (of arbitrary type), `Q` acting on
`K` by group automorphisms, and `G = K ⋊ Q` (also written `Q ⋉ K`) the semidirect product, with
coordinate Hopf algebra Tau Ceti's `TauCeti.GrpObj.Action.coordinateHopfAlgebra`, whose
underlying algebra is `O(K) ⊗ O(Q)` (`coordinateAlgEquiv`); `coordinateInl` restricts to the
normal factor `K` and `coordinateInr` to the acting factor `Q`. On points this is Mathlib's
`SemidirectProduct`, `(κ, q)(κ′, q′) = (κ · q(κ′), qq′)` (`pointMulEquiv_mapDomain_coordinateInl`,
`pointMulEquiv_mapDomain_coordinateInr`).
Assume `O(Q)` is linearly reductive (`TauCeti.Coalgebra.IsLinearlyReductive k O(Q)`). For every
rational `G`-module `M`:

- `Q` acts on `Hⁿ(K, M)`: on the Hochschild complex `M ⊗ O(K)^{⊗n}` of `K`, `q ∈ Q(R)` acts by
  `q` on `M` and by `f ↦ f ∘ q⁻¹` on each factor `O(K)` (`q(κ) = qκq⁻¹` in `G`), a coaction of
  `O(Q)` commuting with the differential (Jantzen I.4.9 constructs this `Q`-module structure for a
  flat `Q` over any ring).
- restriction `Hⁿ(G, M) → Hⁿ(K, M)` (1.2) lands in the `Q`-invariants, and is an isomorphism
  `Hⁿ(G, M) ≅ Hⁿ(K, M)^Q` for every `n`, natural in `M` and compatible with connecting maps.

Route. The scheme automorphism `(κ, q) ↦ (q⁻¹(κ), q)` of `K × Q` (writing `g = q · κ″`) turns
right multiplication by `κ′ ∈ K` into `(κ″, q) ↦ (κ″κ′, q)`, so `O(G) ≅ O(K) ⊗ O(Q)` as a right
`O(K)`-comodule with coaction on the first factor only, a cofree comodule. Hence (ReductiveGroups Layer 1.1: every injective `O(G)`-comodule
is a summand of some `V ⊗ O(G)`) restriction to `K` sends injective `O(G)`-comodules to injective
`O(K)`-comodules. For an injective resolution `M → I^•` of `O(G)`-comodules, each `(I^p)^K` is an
`O(Q)`-comodule through `coordinateInr`, `(I^p)^G = ((I^p)^K)^Q`, and `H^q((I^•)^K) = H^q(K, M)`
with the `Q`-action above. Invariants are exact on `O(Q)`-comodules (linear reductivity: every
comodule is the directed union of finite-dimensional ones, each completely reducible), so
`Hⁿ(G, M) = Hⁿ(((I^•)^K)^Q) = Hⁿ((I^•)^K)^Q`. Alternatively, write the Hochschild complex of `G`
as the total complex of a double complex in the `O(Q)` and `O(K)` factors and average over `Q`
with the normalized integral (Tau Ceti `Comodule/Cohomology/Averaging`).

**Checks.**

- `K = 1`: `Hⁿ(Q, M) = 0` for `n > 0`, Tau Ceti's
  `TauCeti.Coalgebra.IsLinearlyReductive.isZero_cohomology_succ`.
- `G = 𝔾_m ⋉ 𝔾_a` in characteristic zero, `𝔾_m` acting on `𝔾_a` by `λ · a = λ^m a`:
  `H¹(𝔾_a, k) = kx` with `𝔾_m` acting on `x` through the character `λ^{±m}`, so `H¹(G, k) = k`
  if `m = 0` and `0` otherwise, agreeing with 2.5's Check.
- Linear reductivity cannot be dropped: for `Q = 𝔾_a` and `K = 1` the conclusion would read
  `H¹(𝔾_a, k) = 0`, but the class of `x` is nonzero in every characteristic.

*Needs:* 1.2; ReductiveGroups Layer 1.1 (enough injectives, injectives as summands of cofree
comodules, derived-functor comparison); Tau Ceti `GrpObj.Action.coordinateHopfAlgebra`,
`coordinateAlgEquiv`, `coordinateInl`, `coordinateInr`, `Coalgebra.IsLinearlyReductive` and its
cohomology vanishing.

### Examples

The Borel subgroup `B = T ⋉ U` of `SL₂` in characteristic zero: `H^*(U, k) = k ⊕ kx` (Layer 3),
`T` acts on `kx` by a root, so `Hⁿ(B, k) = 0` for `n > 0` by 2.6.

### Dependencies

Layer 1; ReductiveGroups Layers 1.1, 3 and 6A; SpectralSequencesAndConvergencePartII Layer 3; Tau
Ceti Hopf-ideal, coinvariant, faithful-flatness, induction and semidirect-product files. 2.6 needs
only 1.2, ReductiveGroups 1.1 and the Tau Ceti semidirect-product and linearly-reductive files.

## Layer 3: Lie algebra cohomology and Hochschild's comparison in characteristic zero

### 3.1 Supplements to Chevalley–Eilenberg cohomology

On Tau Ceti's Chevalley–Eilenberg complex (Convention 3), for a Lie algebra `𝔤` over a field:

- *Long exact sequence.* A short exact sequence of `𝔤`-modules gives a short exact sequence of
  Chevalley–Eilenberg complexes (the cochain functor `Hom(Λⁿ𝔤, −)` is exact over a field) and so
  a long exact sequence, with connecting maps described on cocycles, natural in the sequence;
  follow the layout of Tau Ceti's comodule version (`TauCeti.Comodule.Cohomology.δ`).
- *Colimits.* For finite-dimensional `𝔤`, `Hⁿ(𝔤, −)` commutes with filtered colimits of modules.
- *Relative complex of a semidirect product.* If `𝔤 = 𝔯 ⋉ 𝔫` with `𝔫` an ideal, restriction to
  `𝔫` identifies `C^•(𝔤, 𝔯; M)` with the `𝔯`-invariant subcomplex `C^•(𝔫, M)^𝔯`.
- *Hochschild–Serre reduction.* If moreover `𝔯` is finite-dimensional semisimple, `𝔫` is a
  weight-graded or finite-dimensional `𝔯`-module whose graded pieces are finite-dimensional, `M`
  is a locally finite `𝔯`-module, and cochains are taken in the graded (restricted) sense of 4.2
  when `𝔫` is infinite-dimensional, then `Hⁿ(𝔤, 𝔯; M) ≅ Hⁿ(𝔫, M)^𝔯`, because `𝔯`-invariants are
  exact on locally finite `𝔯`-modules (Weyl's theorem, Tau Ceti `TauCeti.exists_isCompl_of_isKilling`),
  so `𝔯`-invariants commute with taking cohomology of `C^•(𝔫, M)`. With the same hypotheses on
  `𝔯` and `𝔫` and trivial coefficients, prove the Hochschild–Serre product theorem
  `Hⁿ(𝔤, k) ≅ ⊕_{p+q=n} Hᵖ(𝔯, k) ⊗ H^q(𝔤, 𝔯; k)` (Hochschild and Serre 1953, Theorem 13, for
  finite-dimensional `𝔤`),
  the map being induced by restriction to `𝔯`, the projection `𝔤 → 𝔤/𝔯` and the product
  of cochains.

*Needs:* Tau Ceti `TauCeti.LieModule.Cohomology.cochainComplex`, `relativeCochains`,
`relativeCohomology`, `cochainMap`; Tau Ceti complete reducibility.

**Checks.**

- For the one-dimensional abelian `𝔤 = k`, `H⁰ = H¹ = k`, `H^{≥2} = 0`.
- `H^*(𝔰𝔩₂, k) = k ⊕ k[−3]`, the degree-three class being the Cartan form
  `κ([x, y], z)`; the product theorem with `𝔯 = 𝔤` reads `H^*(𝔤, 𝔤; k) = k`.
- For the Borel `𝔟 = kh ⋉ ke ⊆ 𝔰𝔩₂` and `𝔯 = kh`, the semidirect-product identification gives
  `H^*(𝔟, kh; k) = (Λ^*(ke)^*)^h = k`, since `h` acts on `e^*` by `−2`. Directly,
  `d(e^*)(h, e) = −e^*([h, e]) = −2` and `d(h^*) = 0`, so `H^*(𝔟, k) = Λ^*(kh^*)`: `H¹(𝔟, k) = k`
  and `H²(𝔟, k) = 0`.

### 3.2 Differentiation and the comparison map

For an affine group `G` over a field of characteristic zero with Lie algebra `𝔤`, a rational
`G`-module is a `𝔤`-module by `TauCeti.Comodule.differential`, functorially and exactly, and
`M^G ⊆ M^𝔤` (Tau Ceti `differential_eq_zero_of_coact_eq_tmul_one`). Prove `M^G = M^𝔤` for `G`
connected and `M` arbitrary, by FormalConnectionsOpers F4.3 on finite-dimensional subcomodules.

Construct the comparison `Φ : Hⁿ(G, M) → Hⁿ(𝔤, M)` as the unique morphism of δ-functors on
`Comod(O(G))` extending `M^G ⊆ M^𝔤` (rational cohomology is universal, being effaceable by the
injective comodules of ReductiveGroups Layer 1.1; `Hⁿ(𝔤, −)` restricted along differentiation is
a δ-functor by 3.1). In degree one, `Φ` sends the class of a cocycle `c ∈ M ⊗ O(G)` to the class of
`x ↦ (id ⊗ x)(c)`. Prove naturality in `G` (pullback of 1.2 against the differential of `φ`) and in
`M`. For a Lie subalgebra `𝔩 = Lie L` of a closed subgroup `L`, `Φ` factors on `L`-invariant
classes through relative cohomology, as made precise in 3.4.

*Needs:* 3.1, 1.2; ReductiveGroups Layers 1.1 and 2; FormalConnectionsOpers F4.3; Tau Ceti
`TauCeti.Comodule.differential`.

**Checks.**

- For `𝔾_a` with `O = k[x]` and tangent generator `∂` (`∂(x) = 1`), `Φ` sends the class of the
  one-cocycle `1 ⊗ x` to the linear form `∂ ↦ 1` on `Lie 𝔾_a`.
- For `𝔾_m`, `Φ` on `H¹(𝔾_m, k) = 0 → H¹(Lie 𝔾_m, k) = k` is not surjective: `Φ` is not an
  isomorphism for reductive groups, which is why 3.4 uses relative cohomology.

### 3.3 Unipotent groups

For a smooth unipotent group `U` of finite type over a field of characteristic zero and every
rational `U`-module `M`, prove that `Φ : Hⁿ(U, M) → Hⁿ(Lie U, M)` is an isomorphism (Hochschild
1961, Theorem 5.3, for `U` unipotent, whose de Rham cohomology is `k`). Route:

1. *The Poincaré lemma for `U`.* `exp : Lie U → U` is an isomorphism of varieties (ReductiveGroups
   Layer 5P), so `O(U) ≅ Sym((Lie U)^*)`. The left-invariant vector fields trivialize the tangent
   bundle and identify the Chevalley–Eilenberg complex `C^•(Lie U, O(U))` (with `𝔤` acting on
   `O(U)` by the differentiated regular representation) with the algebraic de Rham complex of the
   polynomial ring, which is a resolution of `k` in characteristic zero (RationalHomotopyModels
   4.2, through the isomorphism of `A_PL(Δⁿ)` with the de Rham complex of `k[t₁, …, tₙ]`). Hence
   `H^{>0}(Lie U, V ⊗ O(U)) = 0` for every vector space `V`, and `H⁰ = V`.
2. *Universality.* Every rational `U`-module embeds in some `V ⊗ O(U)`, so `Hⁿ(Lie U, −)` is
   effaceable on `Comod(O(U))` and is a universal δ-functor; `Φ` is a morphism of universal
   δ-functors which is an isomorphism in degree zero (`M^U = M^{Lie U}`, 3.2), hence an
   isomorphism.

Prove also:

- *Equivariance.* If an affine group `Q` acts on `U` by group automorphisms and on `M` compatibly
  (so that `M` is a rational `U ⋊ Q`-module), then `Q` acts on `Hⁿ(U, M)` (as in 2.6) and on
  `Hⁿ(Lie U, M)` (through the differentiated action on `Lie U` and the action on `M`), and `Φ` is
  `Q`-equivariant; this is the naturality of `Φ` in the group (3.2) applied to the automorphisms
  `q ∈ Q(R)`, after base change to `R`. In particular `Φ` respects weights when `Q = 𝔾_m`.
- a smooth unipotent `U` with `Lie U` abelian of dimension `d` has `H^*(U, k) ≅ Λ^*(k^d)`.

This item depends only on 3.1 and 3.2 and the suppliers below, not on Layer 2. `Suggested.lean`
states the isomorphism as `nonempty_rationalCohomology_addEquiv_of_smoothUnipotent` (its target
only), with `Hⁿ(U, M)` modelled as `Ext` from the trivial comodule in `TauCeti.ComoduleCat` and
`Hⁿ(Lie U, M)` as `Ext` over the enveloping algebra.

*Needs:* 3.1, 3.2; ReductiveGroups Layer 5P (`exp`, `log`) and Layer 5; RationalHomotopyModels
4.2; Tau Ceti `TauCeti.SmoothUnipotentCommHopfAlgCat`.

**Checks.**

- `𝔾_a`: `H⁰ = H¹ = k`, `H^{≥2} = 0`. In characteristic `p` this fails (`H²(𝔾_a, 𝔽_p) ≠ 0`,
  Jantzen I.4.27), so the hypothesis is used, in step 1 (`H¹` of the de Rham complex of `𝔽_p[t]`
  contains `t^{p−1}dt`).
- For the Heisenberg group `U₃` of upper unitriangular `3 × 3` matrices, `H¹(U₃, k) = k²` (the
  two off-diagonal coordinates `x₁₂, x₂₃` are the primitive elements) and `H²(U₃, k) = k²`,
  matching the Heisenberg Lie algebra.

### 3.4 Connected groups: Hochschild's theorem

Let `G` be a smooth connected affine group of finite type over a field of characteristic zero,
`U = R_u(G)`, and `L` a Levi complement (ReductiveGroups 6A, `G = U ⋊ L`), with Lie algebras
`𝔤 = 𝔲 ⋊ 𝔩`. For every rational `G`-module `M` prove

    Hⁿ(G, M) ≅ Hⁿ(U, M)^L ≅ Hⁿ(𝔲, M)^𝔩 ≅ Hⁿ(𝔤, 𝔩; M),

by 2.6 (`G = U ⋊ L` with `L` linearly reductive), 3.3 (`L`-equivariantly) and 3.2 (`L` connected, so `L`-
and `𝔩`-invariants agree on rational `L`-modules). For the last isomorphism: `C^•(𝔲, M)` is a
complex of rational `L`-modules (`𝔲` is finite-dimensional); `L`-invariants are exact on rational
`L`-modules, `L` being linearly reductive, so `Hⁿ(𝔲, M)^L = Hⁿ(C^•(𝔲, M)^L)`; and
`C^•(𝔲, M)^𝔩 = C^•(𝔤, 𝔩; M)` by the semidirect-product identification of 3.1. Prove that the
composite with `Hⁿ(𝔤, 𝔩; M) → Hⁿ(𝔤, M)` is `Φ`, so the isomorphism depends on `L` only through
this factorization (Hochschild 1961; its Theorem 5.3 gives
`Hⁿ(𝔤, M) ≅ ⊕_{i+j=n} H^i_dR(G) ⊗ H^j(G, M)` with `Φ` injective).

*Needs:* 2.6, 3.1–3.3; ReductiveGroups 6A (Levi decomposition) and Layer 3 (quotients); Tau
Ceti linearly reductive vanishing and exactness of invariants.

**Checks.**

- `G` reductive (`U = 1`, `L = G`): `Hⁿ(G, M) = Hⁿ(𝔤, 𝔤; M) = 0` for `n > 0`, agreeing with Tau
  Ceti's `TauCeti.reductiveCommHopfAlgProperty.isZero_cohomology_succ`.
- `G = B ⊆ SL₂`: `Hⁿ(B, k) = Hⁿ(𝔟, 𝔥; k) = (Λⁿ(ke)^*)^𝔥 = 0` for `n > 0`, since `h` acts on
  `e^*` by `−2 ≠ 0`.
- Connectedness is needed for `Hⁿ(U, M)^L = Hⁿ(𝔲, M)^𝔩`: for `G = μ₂ ⋉ 𝔾_a` (sign action) over
  `ℚ`, `H¹(G, k) = (kx)^{μ₂} = 0`, while `H¹(𝔲, k)^𝔩 = kx` with `𝔩 = 0`.

### Examples

Over `ℚ`, `H^*(𝔾_a ⋊ 𝔾_m, k_χ)` for the weight-`m` character `χ`: `H⁰ = 0` unless `m = 0`;
`H¹(𝔾_a ⋊ 𝔾_m, k_χ) = (kx ⊗ k_χ)^{𝔾_m}` is `k` for exactly one `m ≠ 0` (the weight opposite to
that of `x`) and `0` otherwise.

### Dependencies

Layers 1–2; Tau Ceti's Chevalley–Eilenberg cochains; ReductiveGroups Layers 1.1, 2, 5, 5P, 6A;
FormalConnectionsOpers F4.3; RationalHomotopyModels 4.2.

## Layer 4: current algebras

Throughout, `𝔤` is a finite-dimensional Lie algebra over a field `k` of characteristic zero.

### 4.1 Currents, truncations and gradings

Define `𝔤[t]`, `t𝔤[t]`, `𝔤[t]/t^N` and `𝔤⟦t⟧` as in Convention 4, the Lie algebra maps between
them (inclusion of constants, evaluation at `0`, truncation `𝔤[t]/t^{N+1} → 𝔤[t]/t^N`,
`𝔤[t] → 𝔤⟦t⟧`), and the weight grading (Convention 5) as the eigenspace decomposition of the
derivation `t∂_t`. Prove: `𝔤[t] = 𝔤 ⋉ t𝔤[t]` and `𝔤[t]/t^N = 𝔤 ⋉ (t𝔤[t]/t^N)`; each weight space
of `Λⁿ(t𝔤[t])` is finite-dimensional; `𝔤⟦t⟧ = lim_N 𝔤[t]/t^N` with the `t`-adic topology, and for
perfect `𝔤`, `[t𝔤[t], t𝔤[t]] = t²𝔤[t]` (Tau Ceti `TauCeti.CurrentAlgebra`'s perfectness lemma
for Laurent currents, restricted). For finite-dimensional `𝔤` this `𝔤⟦t⟧` agrees, as a
topological Lie algebra, with the positive part of AffineLieAlgebras A1.1's completed currents.
*Needs:* Mathlib `LieAlgebra.ExtendScalars`, `Polynomial`, `PowerSeries`; Tau Ceti
`Algebra/Lie/Current/Basic`; AffineLieAlgebras A1.1.

### 4.2 Graded, continuous and truncated cochains

Let `𝔰 ⊆ 𝔤` be a Lie subalgebra, placed in the currents as constants (`𝔰 = 𝔤` in 4.3–4.5, a
Levi subalgebra in 5.3). For a module `M` with a compatible weight grading (bounded below,
finite-dimensional pieces):

- the *graded* Chevalley–Eilenberg complex `C^•_gr(𝔤[t], 𝔰; M) = ⊕_w C^•(𝔤[t], 𝔰; M)_w`; its
  cohomology is `⊕_w Hⁿ(𝔤[t], 𝔰; M)_w`. For finite-dimensional `M` the full complex is the product
  of the weight subcomplexes, so its cohomology is `∏_w Hⁿ(…)_w`;
- *continuous* cochains on `𝔤⟦t⟧` with discrete coefficients: a cochain is continuous for the
  `t`-adic topology exactly when it factors through `(𝔤[t]/t^N)^n` for some `N`; prove this, and
  that these are Tau Ceti's continuous cochains (`TauCeti.LieModule.Cohomology.continuousCochain`)
  for the `t`-adic topology. Define `Hⁿ_cont(𝔤⟦t⟧, 𝔰; M)` by the relative continuous complex.
- `Hⁿ_cont(𝔤⟦t⟧, 𝔰; M) ≅ colim_N Hⁿ(𝔤[t]/t^N, 𝔰; M)` for `M` a `𝔤[t]/t^{N₀}`-module, by exactness
  of filtered colimits; and, when `M` is finite-dimensional with a compatible weight grading,
  both are `Hⁿ_gr(𝔤[t], 𝔰; M)`, through restriction along `𝔤[t] → 𝔤⟦t⟧`.

With trivial coefficients the continuous `H²` agrees with AffineLieAlgebras A1.2 restricted to
`𝔤⟦t⟧`. *Needs:* 4.1, 3.1; Tau Ceti continuous cochains; AffineLieAlgebras A1.2.

**Checks.**

- For `𝔤 = k` (abelian), `H¹_cont(k⟦t⟧, k) = ⊕_{m ≥ 0} k·(t^m)^*`, while `H¹(k[t], k)` with all
  cochains is `∏_{m ≥ 0} k`: the two models differ, and only the first matches groups (5.3,
  Checks).
- The one-cochain `Σ_{m ≥ 0} (t^m)^*` on `k[t]` (the sum of all coefficients) is a cocycle of the
  full complex for `𝔤 = k` that lies in no truncation: it is not in the graded complex and does
  not extend to a continuous cochain on `k⟦t⟧`.

### 4.3 Hochschild–Serre for currents and low weights

From 3.1 with `𝔯 = 𝔤` semisimple: `Hⁿ_gr(𝔤[t], 𝔤; M) ≅ Hⁿ_gr(t𝔤[t], M)^𝔤` and
`Hⁿ(𝔤[t]/t^N, 𝔤; M) ≅ Hⁿ(t𝔤[t]/t^N, M)^𝔤`, for locally finite `M` on which `t𝔤[t]` acts through
a quotient. Compute directly, for semisimple `𝔤` and trivial coefficients:

- `H¹(t𝔤[t], k)` is `𝔤^*` in weight `1` and `0` in other weights (by perfectness, 4.1);
- `H²(t𝔤[t], k)_w = 0` for `w ≤ 1`, and `H²(t𝔤[t], k)_2 = K^*` with `K = ker([−,−] : Λ²𝔤 → 𝔤)`
  (weight-two cochains are `(t²𝔤)^*` in degree one and `Λ²(t𝔤)^*` in degree two, and no
  degree-three cochain has weight two);
- for coefficients `M` with trivial `t𝔤[t]`-action (pulled back along evaluation at `0`):
  `H¹(𝔤[t], 𝔤; M) = Hom_𝔤(𝔤, M)` in weight `1`, and `H²(𝔤[t], 𝔤; M)_2 = Hom_𝔤(K, M)`,
  `H²(𝔤[t], 𝔤; M)_{≤1} = 0`.

**Checks.**

- `𝔤 = 𝔰𝔩₂`: `[−,−] : Λ²𝔰𝔩₂ → 𝔰𝔩₂` is an isomorphism, so `K = 0` and `H²(t𝔰𝔩₂[t], k)_2 = 0`.
  In weight `3` the cochains have dimensions `3` (degree one), `9` (degree two) and `1` (degree
  three); with `H¹_3 = 0` and `H³_3 = 0` (4.5, Checks), the Euler characteristic gives
  `dim H²_3 = 9 − 3 − 1 = 5 = dim L(4)`.
- `𝔤 = 𝔰𝔩₃`: `Λ²𝔰𝔩₃ = 𝔰𝔩₃ ⊕ V ⊕ V^*` with `dim V = 10`, so `dim H²(t𝔰𝔩₃[t], k)_2 = 20`.
- For `M = 𝔤` absolutely simple (for instance split simple), `H¹(𝔤[t], 𝔤; 𝔤)_1 = End_𝔤(𝔤) = k`.
  Absolute simplicity is needed: `𝔰𝔩₂(ℂ)` viewed as a real Lie algebra is simple, but
  multiplication by `i` commutes with `ad`, so over `k = ℝ` the group is `End_𝔤(𝔤) = ℂ`, of
  dimension `2`.

*Needs:* 3.1, 4.1, 4.2.

### 4.4 Parabolic subalgebras of Kac–Moody algebras and the Garland–Lepowsky theorem

*Setting.* `k` is a field of characteristic zero, `A` a symmetrizable generalized Cartan matrix
indexed by `I` with a rational realization `H_Q` (KacMoody Layer 0), and `𝔤 = 𝔤(A)` the Kac–Moody
algebra over `k` on the full realization `H = H_k` (KacMoody 1.1), with root spaces `𝔤_α`, positive
roots `Δ⁺`, invariant form `( , )` normalized as in KacMoody 1.3, Weyl group `W` with length `ℓ`,
`ρ` with `ρ(h_i) = 1`, and dot action `w·λ = w(λ + ρ) − ρ` (KacMoody Conventions). KacMoody 1.1
presents `𝔤` by the Chevalley and Serre relations; Kac defines `𝔤(A)` as the quotient of the
auxiliary algebra by its largest ideal meeting `H` trivially. For symmetrizable `A` the two agree:
the Serre presentation has no nonzero ideal meeting `H` trivially, by the **Gabber–Kac theorem**
(Gabber and Kac 1981; Kac, Proposition 1.7 and Theorem 9.11), which KacMoody 1.3 uses to transport
the invariant form to the Serre presentation, with nondegenerate pairings `𝔤_α × 𝔤_{−α} → k`. The
positivity of step 2 and the Casimir computation of step 3 below are statements about Kac's
`𝔤(A)` and hold on `𝔤` through this identification; the symmetrizability hypothesis is used
exactly here and in the invariant form. For the Serre presentation of a given split semisimple
Lie algebra, the case ArithmeticLocallySymmetricSpaces ALS.4.5 uses, the identification is Serre's
theorem (`TauCeti.serreLiftEquiv`), and Gabber–Kac is not needed. For `J ⊆ I` put
`Q_J = ⊕_{j ∈ J} ℤα_j`, `Δ_J = Δ ∩ Q_J`, and define:

- the *Levi subalgebra* `𝔤_J`, generated by `H` and the `e_j`, `f_j` for `j ∈ J`; it is
  `H ⊕ ⊕_{α ∈ Δ_J} 𝔤_α`, and KacMoody 1.1's Levi embedding identifies it with the Kac–Moody
  algebra of the Levi datum `A_J` (KacMoody 0.1) on the realization `H`, a central enlargement of
  the minimal realization of `A_J` in the sense of KacMoody 0.2;
- the *nilradicals* `𝔲_J = ⊕_{α ∈ Δ⁺ ∖ Δ_J} 𝔤_α` and `𝔲_J⁻ = ⊕_{α ∈ Δ⁺ ∖ Δ_J} 𝔤_{−α}`, and the
  *parabolic* `𝔭_J = 𝔤_J ⊕ 𝔲_J`. Prove `𝔲_J` and `𝔲_J⁻` are subalgebras normalized by `𝔤_J`, and
  `𝔭_J` is a subalgebra with ideal `𝔲_J`; `J = ∅` gives the Borel `𝔟 = H ⊕ 𝔫⁺` with `𝔲_∅ = 𝔫⁺`;
- `ᴶW = {w ∈ W : w⁻¹α_j > 0 for all j ∈ J}`, the minimal-length representatives of the cosets
  `W_J w`: the inverses of KacMoody 2.3's minimal representatives `W^J` of `W/W_J`. Prove that for
  `w ∈ ᴶW` the inversion set `Φ_w = {β ∈ Δ⁺ : w⁻¹β < 0}` consists of `ℓ(w)` real roots in
  `Δ⁺ ∖ Δ_J`, with `Σ_{β ∈ Φ_w} β = ρ − wρ` (KacMoody 2.2), and that `w·λ` is `J`-dominant
  integral for `λ ∈ P⁺`;
- `L_J(μ)`, for `J`-dominant integral `μ`, the simple highest-weight `𝔤_J`-module of KacMoody 3.1
  for the Levi datum; it is integrable (KacMoody 3.2), and finite-dimensional when `A_J` is of
  finite type.

For `λ ∈ P⁺` let `L(λ)` be the integrable simple `𝔤`-module (KacMoody 3.1–3.2) and
`C_p(𝔲_J⁻, L(λ)) = Λ^p 𝔲_J⁻ ⊗ L(λ)` the Chevalley–Eilenberg chain complex, with boundary

    ∂(x₁ ∧ ⋯ ∧ x_p ⊗ v) = Σᵢ (−1)^{i+1} x₁ ∧ ⋯ x̂ᵢ ⋯ ∧ x_p ⊗ xᵢv +
                          Σ_{i<j} (−1)^{i+j+1} [xᵢ, xⱼ] ∧ x₁ ∧ ⋯ x̂ᵢ ⋯ x̂ⱼ ⋯ ∧ x_p ⊗ v

(so `∂(x ⊗ v) = xv` and `∂(x₁ ∧ x₂ ⊗ v) = x₂ ⊗ x₁v − x₁ ⊗ x₂v + [x₁, x₂] ⊗ v`, whose boundary is
`x₂x₁v − x₁x₂v + [x₁, x₂]v = 0`) and the action of `𝔤_J` on both factors, which commutes with `∂`.
Prove the **Garland–Lepowsky theorem**: for every `J ⊆ I` with `A_J` of finite type (so `𝔤_J` is
finite-dimensional and reductive; `J = ∅`, with `𝔤_∅ = H`, is included), every `λ ∈ P⁺` and every
`p ≥ 0` there is an isomorphism of `𝔤_J`-modules

    H_p(𝔲_J⁻, L(λ)) ≅ ⊕_{w ∈ ᴶW, ℓ(w) = p} L_J(w·λ),

multiplicity free, the summand of `w` generated by the class of the cycle
`f_{β₁} ∧ ⋯ ∧ f_{β_p} ⊗ v_{wλ}`, where `Φ_w = {β₁, …, β_p}`, `f_β` spans `𝔤_{−β}` and `v_{wλ}` spans
the extremal weight space `L(λ)_{wλ}` (KacMoody 3.2); its weight is
`wλ − Σ_{β ∈ Φ_w} β = w·λ` (Garland and Lepowsky 1976, Theorem 8.6, with the weights in Theorem 8.5;
Kumar 2002, §3.2). The sources state the theorem for Levis of finite type; parabolics whose Levi
is of affine or indefinite type are outside this roadmap.

Route (Kostant's Laplacian, in Kumar's form):

1. *Finiteness.* Each `H`-weight space of `C_•(𝔲_J⁻, L(λ))` is finite-dimensional: its weights are
   `μ − β` with `μ ≤ λ` a weight of `L(λ)` and `β ∈ Q₊` a sum of roots of `𝔲_J`, and the root
   spaces are finite-dimensional (KacMoody 1.2). Grade the complex by the class of `λ − ν` in
   `Q/Q_J`; each graded piece has weights in a single cone `λ − γ − Q_{J,+}` and is an integrable
   `𝔤_J`-module in category `O` for the Levi datum, hence a direct sum of modules `L_J(ξ)`
   (KacMoody 3.3). The boundary preserves `H`-weights, so the homology is computed weight by
   weight on finite-dimensional complexes.
2. *Positive forms.* Work first over `ℚ`, where `𝔤`, `L(λ)` and the complex are defined (KacMoody
   1.1, 3.1). Prove that the form `(x, y)₀ = −(ω₀x, y)`, `ω₀` the Chevalley involution of KacMoody
   1.4, is positive definite on `𝔫⁻` (on Kac's `𝔤(A)`, hence on `𝔫⁻` of `𝔤` by the Gabber–Kac
   identification above; without it the form would vanish on the radical), and that the
   contravariant form of KacMoody 3.4 is positive definite on `L(λ)` (Kac, Theorem 11.7, whose
   Hermitian forms restrict to these symmetric forms on the `ℚ`-forms). Their product is a
   positive-definite form on every weight space of `C_•(𝔲_J⁻, L(λ))`; let `∂*` be the adjoint of `∂`
   and `□ = ∂∂* + ∂*∂` the Laplacian. By finite-dimensional Hodge theory on each weight space,
   `H_p ≅ ker □ ∩ C_p`, compatibly with `𝔤_J`.
3. *Kumar's formula.* On the `L_J(ξ)`-isotypic part of `C_•(𝔲_J⁻, L(λ))`,
   `□ = ½((λ + ρ, λ + ρ) − (ξ + ρ, ξ + ρ))` (Kumar 2002, §3.4; Kumar 1984, Theorem 2.1; the
   finite-dimensional case is Kostant's Laplacian computation in the proof of Kostant 1961,
   Theorem 5.14). The proof expresses `□` through the
   generalized Casimir operators of `𝔤` and of `𝔤_J` (KacMoody 3.3, applied to `𝔤` and to the Levi
   datum), which act on `L(λ)` by `(λ + 2ρ, λ)` and on `L_J(ξ)` by `(ξ + 2ρ, ξ)`. Hence the harmonic
   part is the sum of the components `L_J(ξ)` with `|ξ + ρ|² = |λ + ρ|²`.
4. *Kostant's lemma.* A `J`-dominant weight `ξ` of `C_p(𝔲_J⁻, L(λ))` with `|ξ + ρ|² = |λ + ρ|²` is
   `w·λ` for a unique `w ∈ ᴶW`, with `ℓ(w) = p`, and `L_J(w·λ)` occurs in `C_•` exactly once
   (Garland and Lepowsky 1976, Theorem 8.5; Kumar 2002, §3.2; Kostant 1961, Theorem 5.14). With 3
   this gives the decomposition over `ℚ`.
5. *Base change.* For `ℚ ⊆ k` the complex over `k` is the base change of the complex over `ℚ`,
   weight space by weight space, and homology commutes with the exact functor `− ⊗_ℚ k`; the
   `L_J(ξ)` over `ℚ` stay simple over `k` (KacMoody 3.3, the change of coefficient field).

*Cohomological form with trivial coefficients.* Let `C^•_res(𝔲_J, k) = ⊕_ν (Λ^•𝔲_J)^*_ν` be the
`H`-finite cochains (those vanishing off finitely many `H`-weight spaces), a subcomplex of the
Chevalley–Eilenberg complex of Convention 3 stable under the coadjoint action of `𝔤_J`. Prove

    H^p_res(𝔲_J, k) ≅ ⊕_{w ∈ ᴶW, ℓ(w) = p} L_J(w·0)

as `𝔤_J`-modules: `H^p_res(𝔲_J, k)` is the restricted dual of `H_p(𝔲_J, k)`; the Chevalley
involution `ω` of KacMoody 1.4 exchanges `𝔲_J` and `𝔲_J⁻` and twists `H_p(𝔲_J⁻, k)` into
`H_p(𝔲_J, k)`; and the restricted dual of the `ω`-twist of `L_J(μ)` is again `L_J(μ)` (KacMoody
3.4). When `𝔲_J` is finite-dimensional all cochains are `H`-finite.

*Cohomological form with coefficients, finite type.* When `A` is of finite type, `𝔤`, `𝔲_J` and
`L(λ)` are finite-dimensional. Prove, for every `J ⊆ I`, `λ ∈ P⁺` and `p ≥ 0`,

    H^p(𝔲_J, L(λ)) ≅ ⊕_{w ∈ ᴶW, ℓ(w) = p} L_J(w·λ)

as `𝔤_J`-modules, multiplicity free, for the Chevalley–Eilenberg complex of Convention 3 with `𝔤_J`
acting on `Hom(Λ^p 𝔲_J, L(λ))` through the coefficients and the adjoint action on `Λ^p 𝔲_J`.
Route, as for trivial coefficients: (i) for a finite-dimensional `𝔭_J`-module `V`, the pairing
`⟨c, x ⊗ φ⟩ = φ(c(x))` identifies `C^p(𝔲_J, V)` with the dual of `C_p(𝔲_J, V^*)`, carries the
coboundary to the transpose of `∂` up to the global sign `−1`, and is `𝔤_J`-equivariant for the
contragredient actions, so `H^p(𝔲_J, V) ≅ H_p(𝔲_J, V^*)^*`; (ii) `x ⊗ v ↦ ω(x) ⊗ v` is an
isomorphism of complexes `C_•(𝔲_J, V^*) ≅ C_•(𝔲_J⁻, (V^*)^ω)` intertwining the `𝔤_J`-actions up to
the twist by `ω`, where `M^ω` is `M` with `y` acting as `ω(y)`; (iii) `(L(λ)^*)^ω` is the
contravariant dual of `L(λ)`, isomorphic to `L(λ)` because the contravariant form is nondegenerate
on `L(λ)` (KacMoody 3.4), and likewise `(L_J(μ)^ω)^* ≅ L_J(μ)` for the Levi datum. With the
Garland–Lepowsky theorem, `H^p(𝔲_J, L(λ)) ≅ (⊕_w L_J(w·λ)^ω)^* ≅ ⊕_w L_J(w·λ)`.

*Finite type.* When `A` is of finite type, `𝔤` is split semisimple, or reductive on an enlarged
realization (KacMoody 0.2 and the central splitting of 1.1), `𝔭_J` runs over the standard
parabolics, and the theorem and its cohomological form with coefficients are Kostant's theorem
(Kostant 1961, Theorem 5.14), owned here over every field of characteristic zero.
ArithmeticLocallySymmetricSpaces ALS.4.5 derives from it the statement for the nilradical of a
standard parabolic of a split connected reductive group, as algebraic representations of the Levi
factor (its `W^P` is `ᴶW` here).

*Needs:* 3.1; KacMoody §§0.1–0.2 (Levi datum, enlargements), KacMoody §§1.1–1.4 (algebra, Levi
embeddings, root spaces, invariant form with its Gabber–Kac transport, Chevalley involution),
KacMoody §§2.1–2.3 (Weyl group, inversion sets, minimal coset representatives), KacMoody §§3.1–3.4
(`L(λ)`, integrability, complete reducibility and the Casimir in `O`, contravariant forms).

**Checks.**

- *Rank one.* `A = (2)`, `J = ∅`, `λ = nω`: `C_• = (k f ⊗ L(n) → L(n))`, `f ⊗ v ↦ fv`, so
  `H₀ = L(n)/fL(n)` is the weight `nω` and `H₁ = ker f = k f ⊗ v_{−n}` has weight
  `−2ω − nω = s·nω`. `ᴶW = {1, s}` and `Φ_s = {α}`, matching the representative `f ⊗ v_{sλ}`.
- *`J = I`.* `𝔲_I⁻ = 0`, `ᴶW = {1}`, and the theorem says `H₀ = L(λ) = L_I(λ)`.
- *Euler characteristic.* For `J = ∅` the `L_∅(μ)` are the one-dimensional `H`-modules `k_μ`, and
  the alternating sum of characters reads
  `ch L(λ) · ∏_{α > 0}(1 − e^{−α})^{mult α} = Σ_{w ∈ W} (−1)^{ℓ(w)} e^{w·λ}`, the Weyl–Kac
  formula of KacMoody 4.4 (which KacMoody proves independently; the agreement is a check).
- *Finite type with coefficients.* `A = (2)`, `J = ∅`, `λ = nω`: `𝔲_∅ = ke`, `H⁰(ke, L(n)) = ker e`
  is the highest weight line `nω`, and `H¹(ke, L(n)) = Hom(ke, L(n)/eL(n))` has weight
  `−nω − 2ω = s·nω`, matching `L_∅(1·λ) ⊕ L_∅(s·λ)` in degrees `0` and `1`.
- *Dominance is needed.* `A = (2)`, `J = ∅`, `λ = −ω`: `L(λ) = M(λ)` is free over `U(𝔫⁻)`, so
  `H₀ = k_{−ω}` and `H₁ = 0`, while `1·λ = s·λ = −ω` and the formula would put a summand in
  degree one.

### 4.5 Currents: Garland's theorem and its corollaries

Let `𝔤` be split simple over `k` with a pinning, and `𝔤̂ = 𝔤[t, t⁻¹] ⊕ kK ⊕ kd` the untwisted affine
Kac–Moody algebra of KacMoody 1.5, with `I = {0, 1, …, r}` and `J = {1, …, r}` the finite nodes.
Then `𝔤_J = 𝔤 ⊕ kK ⊕ kd` (the constants, the centre and the degree derivation), `𝔲_J = t𝔤[t]`,
`𝔲_J⁻ = t⁻¹𝔤[t⁻¹]`, `𝔭_J = 𝔤[t] ⊕ kK ⊕ kd`, and `ᴶW = W^aff_0` (Convention 8). The `H`-finite
cochains on `t𝔤[t]` are the graded cochains of 4.2, since `d` acts on the functional dual to
`t^m x` by `−m` and each weight piece of `Λ(t𝔤[t])` is finite-dimensional (4.1). The cohomological
form of 4.4 with `J` the finite nodes is **Garland's theorem**: the isomorphism of graded
`𝔤`-modules

    Hⁿ_gr(t𝔤[t], k) ≅ ⊕_{w ∈ W^aff_0, ℓ(w) = n} L(w·0),

the summand of `w` having weight `−⟨w·0, d⟩` (Convention 5) and `𝔤`-highest weight the finite part
of `w·0`, `K` acting by `0` (Garland 1975, Theorem 3.2; Garland and Lepowsky 1976, Theorem 8.6 for
this parabolic and trivial coefficients). For `𝔤` semisimple over `k`, extend scalars to a field
`k′` over which `𝔤` is split: each weight piece of the graded cochain complex of `t𝔤[t]` is
finite-dimensional (4.1), so its base change to `k′` is the corresponding piece for `𝔤 ⊗_k k′`, and
cohomology commutes with the exact functor `− ⊗_k k′`; a split semisimple `𝔤` is a product of
split simple factors, and the graded cochain complex of `t𝔤[t]` for a product is, weight by
weight, the tensor product of the complexes of the factors.

Prove the corollaries, for every finite-dimensional semisimple `𝔤` over a field of characteristic
zero:

- `Hⁿ_gr(t𝔤[t], k)^𝔤 = 0` for `n > 0`. Directly from Kumar's formula of 4.4 (step 3), without
  step 4: with `ρ̂ = ρ + h^∨Λ₀` and `ξ = μ − wδ` (finite part `μ`, weight `w`),
  `½(|ρ̂|² − |ρ̂ + ξ|²) = h^∨w − ½c(μ)`, `c(μ) = |μ + ρ|² − |ρ|²` the eigenvalue of the Casimir of
  `𝔤` on `L(μ)`, for the form with long roots of squared length `2`; on invariants `μ = 0` and the
  Laplacian is `h^∨w > 0` for `w > 0`.
- `H^*_gr(𝔤[t], 𝔤; k) = k`, `H^*_cont(𝔤⟦t⟧, 𝔤; k) = k` (4.2, 4.3), and in the model with all
  cochains (a product over weights) `H^*(𝔤[t], 𝔤; k) = k`; restriction to constants is an
  isomorphism `H^*(𝔤[t], k) ≅ H^*(𝔤, k)` (3.1's product theorem), also in the graded and
  continuous models.
- *Localization.* The weight-`w` part of `H^*(t𝔤[t], k)` is a sum of modules `L(μ)` with
  `c(μ) = 2h^∨w`.
- *`𝔰𝔩₂`.* `Hⁿ(t𝔰𝔩₂[t], k) ≅ L(2n)`, in weight `n(n + 1)/2`, and `H^*(𝔰𝔩₂[t], k) = k ⊕ k[−3]`.
  Here `W^aff_0` has one element of each length, `s₀`, `s₀s₁`, `s₀s₁s₀`, … (no reduced word begins
  with `s₁`); for `n = 2`, `s₀s₁·0 = −3α₀ − α₁ = 2α − 3δ`, with `α = α₁`, `δ = α₀ + α₁`. For the
  trace form, `h^∨ = 2` and `c(mω) = m(m + 2)/2`, so Kumar's formula reads `□ = 2w − m(m + 2)/4` on
  the `L(m)`-isotypic part of weight `w`: the Laplacian identity `d∂ + ∂d = 2w − ½Ω` on
  `C^•(t𝔰𝔩₂[t], k)` up to the normalization of the codifferential, `Ω` the Casimir of the constant
  `𝔰𝔩₂`.

`Suggested.lean` states the isomorphism `Hⁿ(𝔤[t], k) ≅ Hⁿ(𝔤, k)` as
`nonempty_lieCohomology_currentAlgebra_iso` (its target only), its instance for `𝔰𝔩₂` as
`nonempty_lieCohomology_currentAlgebra_sl₂_iso`, and the dimension `2n + 1` of
`Hⁿ(t𝔰𝔩₂[t], k)` as `finrank_lieCohomology_positiveCurrents_sl₂`. There `lieCohomology` is
`Extⁿ_{U(𝔤)}(k, k)`, with `k` the module `trivialEnvelopingModule` over the enveloping algebra
through the augmentation, which the Chevalley–Eilenberg resolution identifies with the cohomology
of Convention 3; `currentAlgebra` is `𝔤[t]` and `positiveCurrents` is `t𝔤[t]`. It states the
vanishing of `Hⁿ(𝔤[t], 𝔤; k)` for `n > 0`, in the model with all cochains, as
`subsingleton_relativeCohomology_currentAlgebra`, on the relative complex of Convention 3, with
`constantCurrents` the constant currents `1 ⊗ 𝔤`.

**Checks.**

- `n = 1`: `W^aff_0 ∋ s₀` and `s₀·0 = −α₀ = α − δ`, giving `L(2) ≅ 𝔤^*` in weight one, matching
  4.3. Kumar's scalar on it is `2 · 1 − 2 = 0`.
- *Degree one fixes the normalizations.* On the weight-`m` one-cochains `(t^m 𝔰𝔩₂)^* ≅ L(2)` the
  scalar is `2m − 2 = 2(m − 1)`, zero only for `m = 1`; on `C²_2 = Λ²(t𝔰𝔩₂)^* ≅ L(2)` (as
  `[−,−] : Λ²𝔰𝔩₂ → 𝔰𝔩₂` is an isomorphism) it is `4 − 2 = 2`, so `H^*(t𝔰𝔩₂[t], k)_2 = 0`,
  agreeing with 4.3.
- `n = 2`, `𝔤 = 𝔰𝔩₂`: `L(4)` in weight `3`, matching 4.3's Euler characteristic count; the
  localization `8w = m(m + 2)` allows only `L(4)` in weight `3`, and `C³_3 = Λ³(t𝔰𝔩₂)^* = k` has
  scalar `6 ≠ 0`, so `H³_3 = 0`.
- For `𝔤 = 𝔰𝔩₂` the weights `n(n + 1)/2` of `L(2n)` are those allowed by localization:
  `m = 2n` gives `m(m + 2)/8 = n(n + 1)/2`.
- Semisimplicity is needed: for `𝔤 = k`, `H¹(tk[t], k)` is nonzero in every weight `m ≥ 1`, and
  `H^*(k[t], k; k)` is an exterior algebra on infinitely many generators.

*Needs:* 4.1–4.4, 3.1; KacMoody 1.5 (affine realization).

### Examples

For `𝔤 = 𝔰𝔩₂`, the first three groups are `L(2)` (weight 1), `L(4)` (weight 3) and `L(6)`
(weight 6) (4.5); their `𝔤`-invariants vanish, so `H^*(𝔰𝔩₂[t], 𝔰𝔩₂; k) = k` and
`H^*(𝔰𝔩₂[t], k) = k ⊕ k[−3]`. For a finite-type `A`, 4.4 is Kostant's theorem; for an affine `A`
and `J = ∅` it computes the homology of the full nilpotent subalgebra `𝔫⁻` of `𝔤̂`.

### Dependencies

Layer 3; Mathlib Lie algebras and scalar extension; Tau Ceti currents and continuous cochains;
AffineLieAlgebras A1.1–A1.2; KacMoody Layers 0–3; Tau Ceti's Chevalley–Eilenberg cochains.

## Layer 5: jet groups and arc groups in characteristic zero

Throughout, `k` has characteristic zero and `G` is a smooth connected affine group of finite type
with Lie algebra `𝔤`.

### 5.1 Jet groups and the positive loop group

Consume Tau Ceti's jet groups `J_N G` (`TauCeti.HopfAlgebra.jetHopfAlgebra k O(G) N`, points
`G(R[t]/t^N)` by `jetPointsMulEquiv`), truncations `jetTruncation`, and the positive loop group
`L⁺G`, with points `G(R⟦t⟧)` and coordinate Hopf algebra `positiveLoopHopfAlgebra k O(G)`, the
directed colimit of the jet Hopf algebras (`positiveLoopPointsMulEquiv`,
`positiveLoopJetLimitMulEquiv`).
From FormalConnectionsOpers F3.1 consume the congruence subgroups `K_N`, their normality,
`L⁺G/K_N ≃ J_N G`, the BCH isomorphisms `exp_N` and the finite-jet equivalences
`(t^N 𝔤[t]/t^M, BCH) ≃ K_N/K_M`. Prove:

- `Lie(J_N G) ≅ 𝔤[t]/t^N` as Lie algebras, naturally in `G`, and compatibly with truncation; more
  generally `Lie(Res_{B/k} G_B) ≅ B ⊗ 𝔤` for a finite free `k`-algebra `B`, computed on
  dual-number points through `WeilRestriction.pointsMulEquiv`. This is the finite-level analogue
  of FormalConnectionsOpers F3.1's `Lie(LG) = 𝔤((t))`, computed by the same dual-number method;
  `jetHopfAlgebra k O(G) N` is identified with the Weil restriction along `k → k[t]/(t^N)` of the
  base change of `O(G)`, the model `Suggested.lean` uses.
- constant loops split evaluation at `0` (`constantPositiveLoop`, `positiveLoopEvalZero`), so
  `J_N G = G ⋉ (K₁/K_N)` and `L⁺G = G ⋉ K₁` as group schemes. `K₁/K_N` has Lie algebra
  `t𝔤[t]/t^N`; it is smooth and connected, being isomorphic as a scheme to the affine space
  `t𝔤[t]/t^N` through the finite-jet equivalence, and unipotent, being an iterated extension of
  the vector groups `K_M/K_{M+1} ≅ t^M 𝔤` for `1 ≤ M < N` (the BCH law is addition modulo
  `t^{M+1}`), by the stability of unipotence under extensions (ReductiveGroups Layer 5). Hence
  `K₁` is pro-unipotent (1.4).
- if `L` is a Levi complement of `G` with unipotent radical `U`, then constant `L` is a Levi
  complement of `J_N G`, whose unipotent radical is the preimage `U ⋉ (K₁/K_N)` of `U` under
  evaluation at `0`.
- loop rotation `t ↦ λt` is an action of `𝔾_m` on `J_N G` and `L⁺G` by group automorphisms, and
  its differential is the weight grading of Convention 5.

*Needs:* Tau Ceti `LoopGroup/Jet`, `LoopGroup/Basic`, `WeilRestriction`,
`CommHopfAlgCat/SemidirectProduct`; FormalConnectionsOpers F3.1; ReductiveGroups Layers 5 and 6A;
1.4.

**Checks.**

- Weight direction: `L⁺𝔾_a` has points `R⟦t⟧` and `O(L⁺𝔾_a) = k[a₀, a₁, …]`, with `a_m` the
  coefficient of `t^m`, each primitive. With `λ` acting on functions by `f ↦ f(λ · −)`
  (Convention 5), rotation sends `a_m` to `λ^m a_m`, so the class of `a_m` in `H¹(L⁺𝔾_a, k)` has
  weight `+m`; its image under the comparison `Φ` of 3.2 is the functional dual to `t^m`, of
  weight `+m` in Convention 5. Letting `λ` act by `f ↦ f(λ⁻¹ · −)` would give `−m`.

### 5.2 Cohomology of jet groups

For every rational `J_N G`-module `M`, prove

    Hⁿ(J_N G, M) ≅ Hⁿ(𝔤[t]/t^N, 𝔩; M),

with `𝔩 = Lie L` for a Levi complement `L` of `G` (3.4 with 5.1); for `G` reductive, `𝔩 = 𝔤`.
For `M` pulled back from `G` along evaluation at `0` and `G` reductive, combine with 2.6:
`Hⁿ(J_N G, M) ≅ (Hⁿ(K₁/K_N, k) ⊗ M)^G`.

Prove that for `G ≠ 1` connected semisimple and `N ≥ 2` the jet group has nonzero higher
cohomology: `H^d(J_N G, k) ≅ k` in the top degree `d = (N − 1) dim 𝔤`. Route: by the above,
`H^d(J_N G, k) ≅ H^d(𝔫, k)^G` with `𝔫 = t𝔤[t]/t^N`. The Lie algebra `𝔫` is nilpotent, so
`tr(ad x) = 0` for every `x ∈ 𝔫`, and therefore the differential `C^{d−1}(𝔫, k) → C^d(𝔫, k)`
vanishes; hence `H^d(𝔫, k) = (Λ^d 𝔫)^*` is one-dimensional. The constant `𝔤` acts on it by
`−tr(ad z|_𝔫)`, which is `0` because `𝔤` is perfect, so `G` (connected) acts trivially (3.2).
`Suggested.lean` states the case `G = SL₂`, with trivial coefficients, of the comparison as
`nonempty_rationalCohomology_jetSL₂_linearEquiv_relativeCohomology` and of the nonvanishing as
`exists_nontrivial_rationalCohomology_jetSL₂`.

**Checks.**

- `N = 1`: `J₁G = G` and the statement is 3.4.
- `N = 2`, `G` reductive: `𝔤[t]/t² = 𝔤 ⋉ t𝔤` with `t𝔤` abelian, so `H^*(J₂G, k) = (Λ^*𝔤^*)^𝔤`,
  which for `G = SL₂` is `k ⊕ k[−3]`, the degree-three class `ω(tx, ty, tz) = κ([x, y], z)` of
  weight `3`; this is the top-degree class, `d = 3`.

### 5.3 Cohomology of the arc group

For a rational `J_{N₀}G`-module `M`, viewed as an `L⁺G`-module,

    Hⁿ(L⁺G, M) ≅ colim_N Hⁿ(J_N G, M) ≅ Hⁿ_cont(𝔤⟦t⟧, 𝔩; M) ≅ Hⁿ_gr(𝔤[t], 𝔩; M)

by 1.3, 5.2 and 4.2 (the last isomorphism for finite-dimensional `M` with a compatible
weight grading, for instance `M` pulled back from `G`), compatibly with the maps from `J_N G` and
with loop rotation weights. Every
rational `L⁺G`-module is a filtered union of such `M` (1.1), and 1.3 extends the statement.

**Checks.**

- *The vanishing is a limit phenomenon.* The class `ω` of 5.2's Check in `H³(J₂SL₂, k)` pulls back
  to zero in `H³(J₃SL₂, k)`: the relative 2-cochain `c(tx, t²y) = κ(x, y)` (extended by
  alternation and by zero) has `dc = 3ω` on `(t𝔤)³`, as
  `dc(tx, ty, tz) = κ(z, [x, y]) − κ(y, [x, z]) + κ(x, [y, z]) = 3κ([x, y], z)`. In `J₂` no
  weight-three 2-cochain exists, so `ω ≠ 0` there.
- For `G = 𝔾_m`, `L⁺𝔾_m = 𝔾_m × K₁` with `K₁(R) = 1 + tR⟦t⟧`, and
  `H¹(L⁺𝔾_m, k) = H¹_cont(tk⟦t⟧, k) = ⊕_{m ≥ 1} k`: infinitely many independent additive
  characters, the coefficients of `log`. The connected-semisimple hypothesis of 5.4 is needed.

### 5.4 The arc-group theorem

Over a field of characteristic zero and for `G` connected semisimple, prove `Hⁿ(L⁺G, k) = 0` for
`n > 0`, that is `H^*(L⁺G, k) = k`: rational cohomology of the group scheme `L⁺G`, not cohomology
of the abstract group `G(k⟦t⟧)`. By 5.3, `Hⁿ(L⁺G, k) ≅ Hⁿ_gr(𝔤[t], 𝔤; k)`, which vanishes for
`n > 0` by 4.5's first corollary, `Hⁿ(t𝔤[t], k)^𝔤 = 0`. Unwound, the inputs are:
`J_N G = (K₁/K_N) ⋊ G` with `G` linearly reductive, so `Hⁿ(J_N G, k) ≅ Hⁿ(K₁/K_N, k)^G` (2.6);
`Hⁿ(K₁/K_N, k) ≅ Hⁿ(t𝔤[t]/t^N, k)`, `G`- and `𝔾_m`-equivariantly (3.3 with its equivariance
clause); the weight-`w` cochains of `t𝔤[t]/t^N` and `t𝔤[t]` agree for `N > w`; the colimit over
`N` (1.3); and `G`-invariants equal `𝔤`-invariants for connected `G` (FormalConnectionsOpers F4.3).
`Suggested.lean` states the theorem as `subsingleton_rationalCohomology_positiveLoop`, with
`O(L⁺G)` Tau Ceti's `positiveLoopHopfAlgebra k O(G)` (5.1) and "connected semisimple" Tau Ceti's
`TauCeti.semisimpleCommHopfAlgProperty`.

*Rank one.* For `G = SL₂` and `G = PGL₂`, with `O(SL₂)` and `O(PGL₂)` Tau Ceti's
`TauCeti.SpecialLinear.coordinateHopfAlgebra k 2` and
`TauCeti.ProjectiveGeneralLinear.coordinateHopfAlgebra k 2`, the theorem is the instance
`𝔤 = 𝔰𝔩₂`. Prove also that the central isogeny `SL₂ → PGL₂` induces an isomorphism on `K₁` (both
have Lie algebra `t𝔰𝔩₂⟦t⟧` and are pro-unipotent; use `exp_N` of FormalConnectionsOpers F3.1), so
the two computations agree through `H^*(K₁, k)^{𝔰𝔩₂}`.

*Kernels of quotients of the arc group.* Let `K ⊆ K₁` be a closed subgroup scheme normal in
`L⁺G` and `Q = L⁺G/K` the quotient of 2.1. Prove: `K` is pro-unipotent (unipotence passes to
closed subgroups); the five-term sequence of 2.5 together with `H¹(L⁺G, k) = H²(L⁺G, k) = 0`
gives `H¹(K, k)^Q ≅ H²(Q, k)` through the transgression; hence if `Q` acts trivially on
`H¹(K, k)` and `H²(Q, k) = 0`, then `H¹(K, k) = 0` and `K = 1` by 1.4.

*Needs:* 5.1–5.3, 2.6, 3.3, 4.5, 2.5 and 1.4 (kernels of quotients); FormalConnectionsOpers
§§F3.1 and F4.3; Tau Ceti `semisimpleCommHopfAlgProperty`, `SpecialLinear.coordinateHopfAlgebra`,
`ProjectiveGeneralLinear.coordinateHopfAlgebra`.

**Checks.**

- `H¹(L⁺SL₂, k) = 0` although `H¹(K₁, k) = 𝔰𝔩₂^*` in weight one: the invariants
  `(𝔰𝔩₂^*)^{SL₂}` vanish.
- For `G = SL₂` and `K = K₂` (so `Q = J₂SL₂`), `H²(J₂SL₂, k) = 0` and `J₂SL₂` acts on
  `H¹(K₂, k) = (t²𝔰𝔩₂ ⊕ t³𝔰𝔩₂)^*` through the nontrivial adjoint action, so the criterion
  correctly does not apply: `K₂ ≠ 1`.

### 5.5 Low weights with coefficients

For `G` connected semisimple and a rational `G`-module `M` pulled back along evaluation at `0`,
with loop-rotation weights as in Convention 5, prove from 5.3 and 4.3:

- `H¹(L⁺G, M)` is `Hom_G(𝔤, M)` in weight one and zero in other weights; for `𝔤` absolutely
  simple, `H¹(L⁺G, 𝔤) = k` in weight one.
- `H²(L⁺G, M)_w = 0` for `w ≤ 1`, and `H²(L⁺G, M)_2 = Hom_G(K, M)` with
  `K = ker([−,−] : Λ²𝔤 → 𝔤)`.
- for `G = SL₂` or `PGL₂`: `H²(L⁺G, M) = Hom_G(L(4), M)`, concentrated in weight three (4.5); so
  `H²(L⁺G, 𝔰𝔩₂) = 0` and `H²(L⁺G, L(4)) = k`.


**Checks.**

- `H¹(L⁺SL₂, L(4)) = 0`: `Hom(𝔰𝔩₂, L(4)) = 0`.
- Weight two of `H²(L⁺SL₂, M)` vanishes for every `M`, as `K = 0` for `𝔰𝔩₂`; for `SL₃` it does
  not (4.3, Checks).

*Needs:* 5.3, 4.3, 4.5.

### Examples

For `G = SL₂`: `H⁰(J₂G, k) = k`, `H³(J₂G, k) = k` (weight 3), and the colimit
`H^*(L⁺SL₂, k) = k`; `H¹(L⁺SL₂, 𝔰𝔩₂) = k` in weight 1, `H²(L⁺SL₂, L(4)) = k` in weight 3.

### Dependencies

Layers 1–4; Tau Ceti loop-group and Weil-restriction files; FormalConnectionsOpers F3.1;
ReductiveGroups Layers 5 and 6A.

## Scope and ownership

This roadmap owns:

- pullback of rational cohomology along Hopf algebra maps, the filtered-colimit theorem for
  pro-algebraic groups, the additive-character criterion for pro-unipotent groups, and rational
  hypercohomology of bounded-below complexes of comodules over a flat Hopf algebra over a
  commutative ring, with its computation by the Hochschild double complex and its spectral
  sequence `Hᵃ(G, H^b(D)) ⇒ H^{a+b}(G, D)`, graded by diagonalizable actions (Layer 1);
- quotients by normal subgroups and the Takeuchi correspondence for commutative Hopf algebras of
  arbitrary type over a field, injectivity of `O(G)` over a normal subgroup, Shapiro's lemma, the
  invariants functor to the quotient and the Hochschild–Serre spectral sequence for affine group
  schemes with its five-term sequence, and the direct isomorphism `Hⁿ(K ⋊ Q, M) ≅ Hⁿ(K, M)^Q` for
  linearly reductive `Q` (Layer 2);
- the long exact sequence, colimit and Hochschild–Serre statements for Chevalley–Eilenberg
  cohomology used here, the comparison map from rational to Lie algebra cohomology, Hochschild's
  theorems for unipotent and connected groups in characteristic zero, with their equivariance
  (Layer 3);
- truncated, graded and continuous cohomology of current algebras and low-weight computations;
  the parabolic subalgebras, Levi subalgebras and nilradicals of symmetrizable Kac–Moody algebras
  and the Garland–Lepowsky theorem for `H_•(𝔲_J⁻, L(λ))` for every `J` with `A_J` of finite type
  and every dominant integral `λ`, with Kostant's Laplacian, Kumar's eigenvalue formula and the
  cohomological form with trivial coefficients; its finite-type case, Kostant's theorem, with the
  cohomological form `H^p(𝔲_J, L(λ))` with coefficients; Garland's theorem for currents and its
  corollaries, including the `𝔰𝔩₂` case and its Laplacian identity (Layer 4);
- Lie algebras of Weil restrictions and jet groups; for an affine group over a field of
  characteristic zero, the splittings `J_N G = G ⋉ (K₁/K_N)` and `L⁺G = G ⋉ K₁`, the unipotence of
  `K₁/K_N` and the Levi complements of jet groups; and the cohomology of jet groups and arc groups
  (Layer 5).

It leaves to their owners:

- the construction of rational cohomology, its derived-functor comparison, enough injectives,
  cofree acyclicity, the long exact sequence and algebraic induction: ReductiveGroups 1.1;
- vanishing for linearly reductive groups and the Levi decomposition in characteristic zero:
  ReductiveGroups 6A; quotients, faithful flatness and the Takeuchi correspondence in finite type:
  ReductiveGroups Layer 3; unipotent groups and the exponential: ReductiveGroups 5 and 5P;
- hyper-derived functors, Cartan–Eilenberg resolutions and the two hypercohomology spectral
  sequences of a left exact functor: SpectralSequencesAndConvergencePartII Layer 2;
  composite-functor spectral sequences: SpectralSequencesAndConvergencePartII Layer 3; the
  Hochschild–Serre spectral sequence of abstract groups: CohomologyOfGroups 6.2;
- the Chevalley–Eilenberg complex, its relative and continuous versions and its base change: Tau
  Ceti (Convention 3); Whitehead's lemmas and the continuous `H²` of
  `𝔤((t))`: AffineLieAlgebras A1;
- formal loop groups, congruence subgroups and the BCH exponential: FormalConnectionsOpers F3.1;
  group versus Lie algebra invariants: FormalConnectionsOpers F4.3;
- jet schemes and jet group schemes over arbitrary bases, with their constant-jet splitting and
  truncation kernels in that generality: the JetSchemesAndArcSpaces roadmap, Layer 5. The
  statements of 5.1 here are the case of an affine group over a field of characteristic zero,
  made on Tau Ceti's jet Hopf algebras;
- elementary generation of the groups of points `SLₙ(k[t]/t^N)` and `SLₙ(k⟦t⟧)` as matrix groups:
  the ElementarySubgroupsOfChevalleyGroups roadmap (Layer 4, for every Chevalley group); the arguments here are
  scheme-theoretic and do not use it;
- Kac–Moody algebras, Levi data, Weyl groups, minimal coset representatives, integrable
  highest-weight modules, category `O` with its complete reducibility, contravariant forms and the
  Casimir operator: KacMoody (the quantum theory of KacMoodyPartII is not used); the passage from
  Kostant's theorem (4.4) to algebraic representations of the Levi factor of a parabolic of a split
  reductive group: ArithmeticLocallySymmetricSpaces ALS.4.5, which consumes 4.4; Tannakian
  presentations of pro-algebraic groups: MotivesAndAlgebraicCycles 6.3; the polynomial Poincaré
  lemma: RationalHomotopyModels 4.2.

The roadmap is a characteristic-zero theory: Layers 1 and 2 are characteristic-free, and all
computations are in characteristic zero. Positive characteristic is excluded, and no existing
roadmap owns it. In particular the cohomology of jet and arc groups over fields of odd
characteristic (including whether `H^{>0}(L⁺SL₂, k)` and `H^{>0}(L⁺PGL₂, k)` vanish there) is
not addressed: Hochschild's comparison and the linear reductivity of `G` are unavailable.

Not in scope: cohomology of group schemes over a general base ring beyond Layer 1's colimit and
functoriality statements; positive-characteristic computations (Frobenius kernels, Kempf
vanishing, `H^*(G_r, k)`); comparison with continuous or abstract group cohomology of `G(k)`;
the computation of `H^*(𝔤[t]/t^N, k)` as an exterior algebra, the strong Macdonald theorem of
Fishel, Grojnowski and Teleman (2008, Theorem A); Layer 5 uses only the top degree (5.2) and the
colimit over `N` (5.3).

## Exact supplier contracts

### From Mathlib

- `LieAlgebra.ExtendScalars` with `instLieAlgebra`, `instBaseLieAlgebra` and
  `LieAlgebra.ExtendScalars.map` (`Mathlib/Algebra/Lie/BaseChange.lean`): current algebras and
  the maps between them.
- `LieAlgebra.SpecialLinear.sl` (`Mathlib/Algebra/Lie/Classical.lean`); `LieAlgebra.IsSemisimple`,
  `LieAlgebra.HasTrivialRadical`;
  `killingForm`.
- `UniversalEnvelopingAlgebra` and `UniversalEnvelopingAlgebra.lift`
  (`Mathlib/Algebra/Lie/UniversalEnveloping.lean`); `CategoryTheory.Abelian.Ext`
  (`Mathlib/Algebra/Homology/DerivedCategory/Ext/Basic.lean`), with its `HasExt` instance on
  `ModuleCat` (`Mathlib/Algebra/Category/ModuleCat/Ext/HasExt.lean`) and its `k`-module structure
  through `ModuleCat.linearOverField`: the trivial-coefficient Lie algebra cohomology of
  `Suggested.lean`; `CategoryTheory.HasExt`, the hypothesis under which `Suggested.lean` takes
  `Ext` in the category of comodules for rational cohomology, with `HasExt.standard` supplying it;
  the module structure on `Ext` in a linear abelian category
  (`Mathlib/Algebra/Homology/DerivedCategory/Ext/Linear.lean`): rational cohomology as a `k`-module.
- `DerivedCategory.Plus`, `CochainComplex.IsStrictlyGE`, `HasDerivedCategory.standard`,
  `DerivedCategory.singleFunctor`, `DerivedCategory.Q`, `CategoryTheory.ShiftedHom`,
  `HomologicalComplex.homology`: rational hypercohomology (1.5).
- `AdjoinRoot.powerBasis'`, `PowerBasis.finite`, `Algebra.FinitePresentation.of_finiteType` and the
  base-change instance `Algebra.FinitePresentation.baseChange`: the truncated polynomial ring
  `k[t]/(t^N)` and the jet group `J_N SL₂` of `Suggested.lean`.
- `Module.Free.of_divisionRing`, `Module.Flat.of_free`: the flatness over `k` of `O(L⁺G)` in
  `Suggested.lean`'s arc-group theorem.
- `LieModule.Cohomology.d₁₂`, `twoCocycle` (`Mathlib/Algebra/Lie/Cochain.lean`): low-degree
  cochains, agreeing with Tau Ceti's complex in degrees `≤ 2`.
- `Polynomial`, `PowerSeries`, `Ideal.Quotient`; filtered colimits in `ModuleCat` and their
  exactness; `CategoryTheory.Functor.rightDerived`, `InjectiveResolution`.

### From Tau Ceti (pinned revision)

- `TauCeti.Comodule`, `TauCeti.ComoduleCat`, its `Abelian` instance and its linear structure
  `TauCeti.ComoduleCat.linear` (`Algebra/Coalgebra/Comodule/Basic`, `Cat`, `Abelian`,
  `Preadditive`); `TauCeti.Comodule.fixedSubcomodule`,
  `Hom.fixedMap` (`Fixed`); `Comodule.cofree`, `cofreeEquiv` (`Cofree`); `Comodule.induced`,
  `inducedEquiv`, `inducedMap` (`Induced`); `Corestrict`, `TauCeti.ComoduleCat.corestrict`
  (`Corestrict`); `iUnion_finiteSubcomodules_eq_univ`; `TauCeti.Comodule.trivial` and its bundled
  form `TauCeti.ComoduleCat.trivial` (`Trivial`): the trivial comodule `k`, from which
  `Suggested.lean` takes `Ext`.
- `TauCeti.Comodule.differential` (`Algebra/AlgebraicGroup/Representation/Differential`), with
  `differential_eq_zero_of_coact_eq_tmul_one` and `Hom.map_differential`; the tangent Lie algebra
  `Derivation k H (TauCeti.Bialgebra.CounitAlgebra k H k)` with
  `Derivation.instLieAlgebraCounitAlgebra` (`Tangent/Lie/Basic`).
- `TauCeti.reductiveCommHopfAlgProperty`, `TauCeti.FiniteTypeCommHopfAlgCat`,
  `TauCeti.smoothUnipotentCommHopfAlgProperty`, `TauCeti.SmoothUnipotentCommHopfAlgCat`,
  `TauCeti.semisimpleCommHopfAlgProperty` (`Algebra/AlgebraicGroup/Semisimple/Basic`).
- `CommHopfAlgCat.exists_finiteType_injective_range_contains`
  (`Algebra/AlgebraicGroup/CommHopfAlgCat/FiniteType`).
- `TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.finiteTypeCoordinateHopfAlgebra`,
  `TauCeti.ProjectiveGeneralLinear.coordinateHopfAlgebra`.
- `TauCeti.GrpObj.Action.coordinateHopfAlgebra`, `coordinateAlgEquiv`, `coordinateInl`,
  `coordinateInr`, `pointMulEquiv_mapDomain_coordinateInl`, `pointMulEquiv_mapDomain_coordinateInr`
  (`Algebra/AlgebraicGroup/CommHopfAlgCat/SemidirectProduct`);
  `TauCeti.Coalgebra.IsLinearlyReductive` (`Algebra/Coalgebra/Comodule/LinearlyReductive`): 2.6.
- `TauCeti.Algebra.WeilRestriction` with `instHopfAlgebra`, `pointsMulEquiv`, `mapBialgHom`
  (`Algebra/HopfAlgebra/WeilRestriction`).
- `TauCeti.exists_isCompl_of_isKilling`; Whitehead's lemmas
  `LieModule.Cohomology.exists_d₁₂_eq`, `LieDerivation.IsKilling.exists_eq_inner`
  (`Algebra/Lie/Whitehead`); `TauCeti.CurrentAlgebra` (`Algebra/Lie/Current/Basic`).
- `TauCeti.SpecialLinear.instHasTrivialRadicalSl` (`Algebra/Lie/GeneralLinear/Radical`) and the
  `Module.Finite` instance on `sl n` (`Algebra/Lie/GeneralLinear/Finrank`): `𝔰𝔩₂` as an instance of
  `Suggested.lean`'s general current-algebra statement.
- `TauCeti.LieModule.Cohomology.d`, `cochainComplex`, `cohomology`, `cochainMap`,
  `cohomologyMap` (`Algebra/Lie/Cohomology/ChevalleyEilenberg`, `Map`); `relativeCochains`,
  `relativeCochainComplex`, `relativeCohomology`, `relativeCohomologyZeroEquiv`
  (`Relative/Basic`); `cochainComplexBaseChangeIso` (`BaseChange`); `continuousCochain`,
  `continuousCochainComplex` (`Continuous/Cochain`, `Continuous/Complex`).
- `TauCeti.Comodule.hochschildComplex` (`Algebra/Coalgebra/Comodule/Hochschild/Complex`);
  `TauCeti.Comodule.Cohomology.cohomology`, `cohomologyZeroIso`, `cochainsMap`,
  `cochainComplexFunctor`, `cohomologyFunctor`, `δ`, `δ_zero_apply`
  (`Algebra/Coalgebra/Comodule/Cohomology/Basic`, `LongExactSequence`); `signedContractLast`,
  `homotopyEquivFixed`, `TauCeti.Coalgebra.IsLinearlyReductive.isZero_cohomology_succ`
  (`Cohomology/Averaging`); `TauCeti.reductiveCommHopfAlgProperty.isZero_cohomology_succ`
  (`Algebra/AlgebraicGroup/Reductive/Cohomology`); `TauCeti.Comodule.exactAt_hochschildComplex_cofree`,
  `hochschildComplexCofreeHomotopyEquiv` (`Comodule/Hochschild/Cofree`).
- `TauCeti.HopfAlgebra.jetHopfAlgebra`, `jetPointsMulEquiv`, `jetTruncation`, `jetProjection`,
  `positiveLoopHopfAlgebra`, `positiveLoopPointsMulEquiv`, `positiveLoopJetLimitMulEquiv`,
  `positiveLoopEvalZero`, `constantPositiveLoop`, `ker_positiveLoopEvalZero`
  (`Algebra/AlgebraicGroup/LoopGroup/Jet`); `DirectLimit.instHopfAlgebra`
  (`Algebra/HopfAlgebra/DirectLimit`).
- `TauCeti.CommHopfAlgCat.faithfullyFlat_of_forall_finiteType`,
  `CommHopfAlgCat.Hom.faithfullyFlat_of_injective`
  (`Algebra/AlgebraicGroup/CommHopfAlgCat/Injective`).

### From ReductiveGroups

Layer 1.1 (the Hochschild complex, its derived-functor comparison, enough injectives for flat
coordinate Hopf algebras, cofree acyclicity, long exact sequence, induction and reciprocity);
Layer 2 (Lie algebra and adjoint representation); Layer 3 (Hopf ideals, normality, quotients,
faithful flatness and the Takeuchi correspondence in finite type, monomorphisms); Layers 5 and 5P
(unipotent groups, polynomial exponential and logarithm); Layer 6A (linearly reductive vanishing
through averaging, Levi complements in characteristic zero).

### From SpectralSequencesAndConvergencePartII

Layer 2: §1.5 (the acyclic assembly lemma), §2.2 (right derived functors of bounded-below
complexes: comparison with the classical functors, vanishing, long exact sequences, Leray's
acyclicity lemma), §2.3 (Cartan–Eilenberg resolutions), §2.4 and §2.5 (the first and second
hypercohomology spectral sequences, convergence, naturality): 1.5. Layer 3: §3.1 (composition of derived functors, the injective-preservation criterion), §3.2 (the
composite-functor spectral sequence of an object), §3.3 (five-term and extended sequences,
naturality in the functors).

### From AffineLieAlgebras

§A1.1 (completed currents and their topology), §A1.2 (continuous cochains with discrete trivial
coefficients; the Whitehead lemmas). Layer 4 here computes the continuous cohomology of `𝔤⟦t⟧`
on these cochains in all degrees (4.2, 4.4, 4.5).

### From FormalConnectionsOpers

§F3.1 (`L⁺G`, `K_N`, normality, `exp_N` and the finite-jet BCH equivalences); §F4.3 (group versus
Lie algebra invariants for connected groups).

### From KacMoody

§0.1 (symmetrizable data and the Levi datum `A_J`), §0.2 (rational realizations and central
enlargements), §1.1 (the presented algebra on the full realization, Levi embeddings, change of
realization), §1.2 (root spaces, finite multiplicities, real roots), §1.3 (invariant form,
transported to the Serre presentation by the Gabber–Kac theorem, `ν`, the form on `H*`), §1.4
(Chevalley involution and anti-involution), §1.5 (the untwisted affine
algebra as loops plus a degree derivation), §§2.1–2.3 (Weyl group, inversion sets
`|Φ_w| = ℓ(w)`, minimal coset representatives `W^J`), §3.1 (Verma and simple highest-weight
modules, for `A` and for each Levi datum), §3.2 (integrability of `L(λ)` for dominant integral `λ`,
extremal weight vectors), §3.3 (category `O`, complete reducibility of its integrable part, the
generalized Casimir acting on `L(λ)` by `(λ + 2ρ, λ)`, change of coefficient field), §3.4
(restricted duals and the contravariant form, nondegenerate on `L(λ)`); §4.4 (the Weyl–Kac
formula), used only as a Check in 4.4. Used by Layer 4 (4.4, 4.5) and through it by 5.4 and 5.5.
Positive definiteness of the forms over `ℚ` (Kac, Theorem 11.7) is not stated in KacMoody and is
proved in 4.4.

### From MotivesAndAlgebraicCycles

§6.3: affine group schemes as inverse limits of finite-type quotients with faithfully flat
transition maps, coordinate algebra the union of finitely generated Hopf subalgebras.

### From RationalHomotopyModels

§4.2: the polynomial Poincaré lemma `H(A_PL(Δⁿ)) = K` in characteristic zero.

## References

- E. Cline, B. Parshall and L. Scott, *Induced modules and affine quotients*, Math. Ann. 230
  (1977), 1–14; Proposition 2.1 (`H` is exact if and only if `k[G]` is an injective `H`-module)
  and Theorem 4.3 (`H` is exact if and only if `G/H` is affine).
- J. Fishel, I. Grojnowski and C. Teleman, *The strong Macdonald conjecture and Hodge theory on
  the loop Grassmannian*, Ann. of Math. 168 (2008), 175–220 (arXiv:math/0411355); Theorem A
  (§1): the cohomology of `𝔤[z]/z^n`.
- H. Garland, *Dedekind's η-function and the cohomology of infinite dimensional Lie algebras*,
  Proc. Nat. Acad. Sci. USA 72 (1975), 2493–2495; Theorem 3.2 (the homology of `t⁻¹𝔤[t⁻¹]`).
- O. Gabber and V. G. Kac, *On defining relations of certain infinite-dimensional Lie algebras*,
  Bull. Amer. Math. Soc. (N.S.) 5 (1981), 185–189 (the Serre relations define `𝔤(A)` for
  symmetrizable `A`).
- H. Garland and J. Lepowsky, *Lie algebra homology and the Macdonald–Kac formulas*, Invent. Math.
  34 (1976), 37–76; Theorem 8.5 (the weights `w·λ` of the chain complex and their multiplicity one)
  and Theorem 8.6 (the homology of `𝔲_J⁻` with coefficients in `L(λ)`).
- V. G. Kac, *Infinite-dimensional Lie algebras*, third edition, Cambridge (1990); Proposition 1.7
  and Theorem 9.11 (the Gabber–Kac theorem: for symmetrizable `A` the Serre presentation has no
  nonzero ideal meeting `𝔥` trivially; restated with this locator by T. Marquis, arXiv:1509.01976,
  and with Theorem 9.11 alone in arXiv:2312.02584); Theorem 11.7
  (positive definiteness of the Hermitian forms on `𝔫₊ ⊕ 𝔫₋` and on `L(λ)`; restated by V. G. Kac,
  P. Möseneder Frajria and P. Papi, arXiv:0704.3342, as unitarizability of `L(λ)`, and in
  arXiv:2301.00522, proof of Lemma 4.1, for `𝔫₊ ⊕ 𝔫₋`).
- G. Hochschild, *Cohomology of algebraic linear groups*, Illinois J. Math. 5 (1961), 492–519;
  Theorem 5.3 (rational and Lie algebra cohomology of a connected group in characteristic zero,
  restated by R. Hain, arXiv:1009.3662, Theorem 3.1, with the unipotent case as Corollary 3.3).
- G. Hochschild and J.-P. Serre, *Cohomology of Lie algebras*, Ann. of Math. 57 (1953), 591–603;
  Theorem 13 (the factorization for an ideal with semisimple quotient, restated by E. Fernández
  and P. Tirao, arXiv:2611.10747, Theorem 2.3).
- J. C. Jantzen, *Representations of Algebraic Groups*, first edition, Academic Press (1987), Part I: §2.11
  (comodules of diagonalizable groups are graded modules), §3.9 (enough injectives), §4.2(1)
  (`Ext_G(k, −) ≅ Hⁿ(G, −)`), §4.9 (semidirect products), §4.16 (the Hochschild complex computes
  rational cohomology), §4.17 (directed colimits of coefficients), §4.27 (`H^•(𝔾_a, k)` in
  characteristic `p`), §6.6(3) (the Lyndon–Hochschild–Serre spectral sequence).
- B. Kostant, *Lie algebra cohomology and the generalized Borel–Weil theorem*, Ann. of Math. 74
  (1961), 329–387; Theorem 5.14 (the homology of nilradicals of parabolic subalgebras, proved
  with the Laplacian).
- S. Kumar, *Geometry of Schubert cells and cohomology of Kac–Moody Lie-algebras*, J.
  Differential Geom. 20 (1984), 389–431; Theorem 2.1 (the Laplacian eigenvalue formula, over `ℂ`)
  and Corollary 2.3(a) (the Garland–Lepowsky theorem deduced from it).
- S. Kumar, *Kac–Moody Groups, their Flag Varieties and Representation Theory*, Progress in Math.
  204, Birkhäuser (2002), Chapter 3: §3.2 (Lie algebra homology of `𝔫`, the results of
  Kostant and Garland–Lepowsky) and §3.4 (the Laplacian calculation).
- J. S. Milne, *Algebraic Groups*, Cambridge (2017).
- M. Takeuchi, *A correspondence between Hopf ideals and sub-Hopf algebras*, Manuscripta Math. 7
  (1972), 251–270; Theorem 3.1 (faithful flatness over Hopf subalgebras) and Theorem 4.3 (the
  correspondence), as restated by S. Skryabin, arXiv:2506.16292, Introduction, and P. Saracco,
  arXiv:2308.05706, §4.
- M. Takeuchi, *Relative Hopf modules: equivalences and freeness criteria*, J. Algebra 60 (1979),
  452–471; Theorem 1 (the correspondence between coideal subalgebras over which a commutative Hopf
  algebra is faithfully flat and quotients over which it is faithfully coflat), as restated by
  S. Skryabin, arXiv:2506.16292, §5, and P. Saracco, arXiv:2308.05706, §4.
