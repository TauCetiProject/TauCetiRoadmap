# Roadmap: Hecke stacks and local shtuka cohomology

**Summary.** Let `G` be a reductive group over a nonarchimedean local field `E`, with uniformizer `π`,
residue field `𝔽_q` of characteristic `p` and completed maximal unramified extension `Ĕ`. In Fargues and Scholze's
geometrization of the local Langlands correspondence, Hecke operators act on sheaves on the
stack of `G`-bundles on the relative Fargues–Fontaine curve, by modifying bundles along
degree-one divisors called legs. On the stratum of the bundle `𝓔_b` attached to `b∈G(Ĕ)`, lisse
sheaves are complexes of smooth representations of `J_b(E)`, the `E`-points of the
`σ`-centralizer of `b`. This roadmap builds the action and identifies its restrictions to strata
with the cohomology of local shtuka spaces.

A representation `V` of `Ĝ^I`, with `Ĝ` the dual group and `I` indexing the legs, gives a Satake
kernel on the global Hecke stack over a geometric point. The Hecke operator of `V` pulls a sheaf back along the source,
tensors it with this kernel, and takes relative homology along the target. Local shtukas are
modifications from the trivial bundle to `𝓔_b`, bounded by a cocharacter class `μ`. Their moduli
spaces form towers over the compact open subgroups `K` of `G(E)`, with commuting actions of
`G(E)` and `J_b(E)`.

Unless a statement specifies `E=ℚ_p`, `E` may have either characteristic. Coefficients form a
discrete `ℤ_ℓ[√q]`-algebra `Λ`, for any prime `ℓ≠p`. AutomorphicGaloisRepresentationsPartII
already provides the global Hecke stacks, the lisse Hecke functor and the minuscule local
Shimura towers over finite extensions of `ℚ_p`. This roadmap extends them to solid coefficients,
arbitrary legs and bounds, and every nonarchimedean local field.

The first main result is a duality. For an algebraic representation `W` of `Ĝ^I` on a finite
projective `Λ`-module, the operator of the dual `W∨` is both left and right adjoint to the
operator of `W` on lisse sheaves. The operator of `W` therefore preserves all limits, all
colimits and compact objects. If `V` is a representation of `(Ĝ⋊Q)^I`, with `Q` a finite
quotient of the Weil group, its operator takes a lisse sheaf to a lisse sheaf with an action of
`I` copies of the Weil group, continuous on compact objects.

The second concerns towers over `ℚ_p` with one leg, whose period map is étale onto the
admissible locus of the bounded affine Grassmannian: the points where the modified bundle is
trivial at every geometric point. For any bound `μ`, the admissible part of the open Schubert
cell, and of its closure, is nonempty exactly when `[b]∈B(G,μ⁻¹)`, that is, `κ(b)=−μ♯` and the
Newton point of `b` is at most the Galois average of `μ⁻¹`. When `[b]∈B(G,μ⁻¹)`, after base change to any complete
algebraically closed field over `F̆=FĔ`, with `F` the reflex field, the admissible cell is
connected and the admissible locus is connected and dense in the Grassmannian.

The third is cohomological. The level-`K` complex of a tower is its completed compactly
supported cohomology with coefficients in the Satake kernel of `W`. Applying the operator of `W`
to the compact induction of `Λ` from `K` to `G(E)`, extended by zero from the stratum of the
trivial bundle, and restricting to the stratum of `b` gives the level-`K` complex, after
pullback to the reflex bases. Hence, for every `E`, `b` and finite tuple of bounds, this complex
is compact among complexes of smooth `J_b(E)`-representations when `K` is pro-`p`, once the Weil
action is forgotten. Without pro-`p` this fails, already for the multiplicative group with zero
bound and `b=1` at the level `K=𝓞_E^×`, when `Λ=𝔽_ℓ` and `ℓ∣q−1`. Dually, at pro-`p` levels,
derived maps from the level-`K` complex to a complex `ρ` of smooth `J_b(E)`-representations are
the `K`-invariants of a `G(E)`-complex `X(ρ)` built with the operator of `W∨`. If `ρ` is
admissible, with perfect invariants at every open pro-`p` level, these complexes are perfect and
`X(ρ)` is admissible.

The Lubin–Tate tower, for the multiplicative group with `μ` the identity and `b=π⁻¹`, carries a
reciprocity map: the Weil group acts on its geometric components through a map to `E^×`, which
induces a topological isomorphism onto `E^×` from the Weil group modulo the closure of its
commutator subgroup. On inertia it is the Lubin–Tate character.

The roadmap also builds on GeometricSatakeAndFusion for the integral Satake equivalence, on
VStackSheavesAndLisseCategories for the stack of bundles and solid and lisse sheaves, and on
SmoothRepresentationsOfLocalGroups for smooth representations.
AdmissiblePairsAndPadicHodgeStructures uses the nonemptiness and connectedness results.

## How to read the build

The layers build global geometry first (HS0), the solid/lisse Hecke action
(HS1), local shtuka geometry (HS2), its cohomology and representation theory
(HS3), and the coherent operations and comparison diagrams of the action (HS4).
Each layer gives the mathematical targets and their API, followed by discriminating
Checks and source locators. Definitions whose geometric carriers require development
are specified here by their intended signatures.

## Conventions

- Unless a target specifies `E=ℚ_p`, `E` is a nonarchimedean local
  field of either characteristic, with residue field `𝔽_q` of
  characteristic `p`, uniformizer `π`, completed maximal unramified
  extension `Ĕ`, and Frobenius `σ`. Put
  `k=𝔽̄_q`; all v-sheaves and v-stacks are on
  `Perf_k`. The notation `X_S` means the relative
  Fargues–Fontaine curve and `Div¹_E=Spd Ĕ/φ^(ℤ)`.
  When annuli are used, `S=Spa(R,R^+)` is affinoid perfectoid with
  a chosen pseudo-uniformizer `ϖ`.
- A locally profinite set or group, such as `G(E)/K` or `J_b(E)`, also denotes
  the constant v-sheaf it defines on `Perf_k`; constant sheaves carry no decoration.
- `G/E` is reductive. A `G`-bundle is an exact tensor functor from
  `Rep_E(G)` to vector bundles on the curve. For a geometric
  cocharacter class `μ`, `F/E` is its reflex field,
  `F̆=FĔ`, `μ♯∈π_1(G)_Γ` is its
  Kottwitz image, and `μ◇` is its Galois average. The inverse
  class `μ⁻¹` has dominant representative `-w_0μ`.
  The corresponding notations `μ♮` and `μ♯` in the
  API lists mean the same image in coinvariants.
- Changing a framing by `y∈ G(Ĕ)` changes `b` to
  `ybσ(y)⁻¹`. Write `J_b=G_b` for the `σ`-centralizer.
  The full automorphism v-group is `G̃_b=Aut(𝓔_b)`.
  It equals the constant group `J_b(E)` for basic `b`; in general it also
  has a positive unipotent part. Quotients by these two groups must be distinguished.
- The slope of `𝓔_b` is opposite to the slope of the isocrystal:
  for `G=𝔾_m`, `𝓔_b=𝓞(-v_π(b))`, and
  `𝓞(1)` corresponds to `π⁻¹σ`. Thus
  `c_1(𝓔_b)=-κ(b)`; for `GL_n`,
  `κ(b)=v_π(det b)`.
- A Hecke modification is `α:𝓔_1⇢𝓔_2`.
  Its type measures the **first** lattice relative to the second: after
  trivialization, `α̂∈ L^+G μ(ξ) L^+G`, where
  `ξ` is a uniformizer of `B^+_dR`. For `𝔾_m`,
  `𝓛(-D)↪𝓛` has type `1`. Consequently
  `κ(𝓔_1)=κ(𝓔_2)+μ♯`.
  Gluing `ξ B^+_dR` into the trivial second lattice gives
  `𝓞(-1)` and Kottwitz invariant `+1`.
- Local shtukas use modifications `𝓔_1⇢𝓔_b`
  from the trivial bundle, bounded by `μ`. For one leg over `ℚ_p`
  nonemptiness means `[b]∈ B(G,μ⁻¹)`, equivalently
  `κ(b)=-μ♯` and
  `ν_b≤(μ⁻¹)^◇`. The period-point statements cited from
  Gleason–Lourenço and Gleason–Lim–Xu use the opposite cocharacter. In those
  statements we write `λ=μ⁻¹`, so their condition is
  `[b]∈ B(G,λ)`. This dictionary also changes the parabolic:
  `Fl_(G,μ)` here uses
  `P_μ^- ={g:lim_(t→∞)μ(t)gμ(t)⁻¹ exists}`.
- Fix `ℓ≠ p`, a square root `r=√q`, and a discrete
  `ℤ_ℓ[r]`-algebra `Λ`. Its condensed realization is
  `ℤ_ℓ⊗_{ℤ_(ℓ,disc)}Λ`.
  Half Tate twists use `r`. There is no additional good-prime assumption.
  A finite quotient `Q` of `W_E` carries the pinned action on the dual
  group `Ĝ`. The exact category
  `Rep_Λ((Ĝ⋊ Q)^I)` consists of algebraic
  representations on finite projective `Λ`-modules. Tensor products
  in the derived categories are derived; `⊗■` denotes
  the solid tensor product.
- `D_■` is the enhanced stable category of solid sheaves and
  `D_lis` its lisse subcategory. Relative homology
  `f_♮` is the left adjoint of `f^*` for maps of small v-stacks.
  It is denoted `f_♮` in the API lists. For a Satake sheaf
  `S_V`, the solid kernel is `S'_V=𝔻(S_V)∨`, using
  Verdier duality relative to the leg base followed by solid duality.
  Identifications with `Rf_!S_V` require the stated torsion and geometric
  hypotheses. The finite-level complex is `C_K=f_(K♮)S'_W`.
- `K` always means a compact open subgroup. Compactness and perfect
  invariant complexes require `K` to be pro-`p` where specified. The
  tower cohomology is a colimit along pullback. Traces point in the reverse
  direction. Normalize traces by an index only when that index is a unit in
  `Λ`.
- `W_E` has the Weil topology: inertia is open and profinite, and the
  degree quotient is `ℤ`. A continuous Weil action is a map of
  condensed groups to automorphisms in the enhanced category. For an
  extension `F/E`, `φ_F` on `Spd F̆` is the
  Frobenius of its `Spd F` factor, covering the
  `q_F`-Frobenius on the tilt; it is not silently identified with the
  field automorphism `σ_F`. Write `deg_ar=weilDegree`, with arithmetic
  Frobenius of degree `1`; this is the degree in the Drinfeld action
  `τ∘Frob^(-deg_ar(τ))`. The constant-term exponent is
  `|w|=-deg_ar(w)`, with geometric Frobenius of degree `1`.
  The reciprocity map `rec_HS:W_E→E^×` is fixed by the geometric
  component-torsor action in HS2.18; it uses geometric reciprocity.

## Layer HS0: Global modifications and Hecke geometry

Build the groupoid of global modifications and its bounded geometry before imposing coefficients. Chains supply the composition law used by the action and by Frobenius-collision charts.

### HS0.1 — Global Hecke stacks

The global Hecke stack is imported. `Hck^I_G` is AutomorphicGaloisRepresentationsPartII
§AG2.6.12's `HeckeModification` over `Perf_{𝔽_q}`, pulled back to `Perf_k` along
`Spd k→Spd 𝔽_q`: objects are legs `(D_i)`, bundles `𝓔_1,𝓔_2` and an isomorphism `α` off
their union, meromorphic along `ΣD_i`. Its bundle stack is VStackSheavesAndLisseCategories
VS4.0's, which BunGAndNewtonStrata's `Bun_G` extends on the same carrier, and its leg base is
VectorBundlesAndIsocrystals Layer 0's `Div¹_E` (“Marked untilt Cartier divisors and Cartier descent”), the one RelativeFarguesFontaine's divisors are
built on, so there is one bundle stack and one divisor base. The source, target-with-legs,
unit, leg-repetition and completion maps and the identification `Hck^∅_G≃Bun_G` are the
supplier's. The targets here are the inversion `sw`, the description of morphisms and
automorphisms, the full faithfulness and essential image of the supplier's leg-repetition
maps, and the torus computation; all are compatible with pullback in `S`, identities and
composition of finite-set maps.

*Needs:* **AutomorphicGaloisRepresentationsPartII**, §§AG2.6.11, AG2.6.12, “Relative Fargues–Fontaine curves and degree-one divisors” and “Bundle strata, lisse categories and the geometric Hecke action”; **RelativeFarguesFontaine**, §§7.0–7.7; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”; **RelativeFarguesFontaine**, §§3.1–3.9; **RelativeFarguesFontaine**, §§4.6–4.13; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23.

(Sources: [FS], I.2, p. 16; III.3, p. 97; IX, introduction, p. 317; IX.2, proof of Proposition IX.2.1, p. 322; VI.9, p. 226; I.13, p. 44.)

Provide the following API.

- §AG2.6.12's `HeckeModification` pulled back to `Perf_k`: for `S ∈ Perf_k` the groupoid of `((D_i)_{i∈I}, E_1, E_2, α)` with `α: E_1|_{X_S∖⋃D_i} ≅ E_2|_{X_S∖⋃D_i}` meromorphic along `Σ D_i`; morphisms are the pairs `(f_1,f_2)` intertwining `α`; it is functorial in `S` by pullback.
- the supplier's source map `p_1: Hck^I_G → Bun_G`, `((D_i),E_1,E_2,α) ↦ E_1`.
- the supplier's target map `p_2: Hck^I_G → Bun_G × (Div¹)^I`, `((D_i),E_1,E_2,α) ↦ (E_2,(D_i))`.
- The leg map `Hck^I_G → (Div¹)^I` is the second component of `p_2`; `e`, `sw` and `loc` are maps over `(Div¹)^I` and `ι_a` is a map over `(Div¹)^J`.
- the supplier's unit `e: Bun_G × (Div¹)^I → Hck^I_G`, `(E,(D_i)) ↦ ((D_i),E,E,id)`; `p_2∘e = id` and `p_1∘e = pr_1`.
- `sw(E_1,E_2,α) = (E_2,E_1,α⁻¹)` is an involution of `Hck^I_G` over `(Div¹)^I` with `p_1∘sw = pr_1∘p_2` and `sw∘e = e`.
- Two objects over the same legs are isomorphic iff there are `f_1: E_1 ≅ E_1′` and `f_2: E_2 ≅ E_2′` with `α′f_1 = f_2α` off the legs; a morphism `(f_1,f_2)` is determined by `f_2`, so the automorphism group of an object is the group of `f_2 ∈ Aut(E_2)` for which `α⁻¹f_2α` extends to an automorphism of `E_1`.
- For `a: I → J`, the supplier's leg-repetition map `ι_a: Hck^I_G ×_{(Div¹)^I,Δ_a} (Div¹)^J → Hck^J_G` restricts `α` to the complement of all legs indexed by `J`; `ι_id = id`, `ι_{b∘a} = ι_b∘`(base change of `ι_a`); the target here is that `ι_a` is fully faithful, and an equivalence for surjective `a`.
- The essential image of `ι_a` consists of the objects of `Hck^J_G` whose `α` extends to an isomorphism over `X_S∖⋃_{j∈a(I)}D_j`; for `a: ∅ → J` it is the image of `e`.
- the supplier's completion `loc: Hck^I_G → Hck^{I,loc}_G` sends `(E_1,E_2,α)` to `(Ê_1,Ê_2,α̂)`, the completions along `Σ D_i` with the induced isomorphism over `B_D(S)`; the target here is that it commutes with pullback in `S`, with `sw` and with `e` (which goes to the unit section of the local Hecke stack).
- the supplier's `Hck^∅_G ≃ Bun_G` through `p_1`, with inverse `e`.
- For `G = 𝔾_m` and one leg `D` over a geometric point `Spa(C,C⁺)`, the isomorphism classes of objects over `D` are the pairs `(deg L_1, deg L_2) ∈ ℤ²`, and every automorphism group is `E^×`, embedded diagonally in `Aut(L_1) × Aut(L_2)`.

**Checks.**

- For `I = ∅` the functor `p_1: Hck^∅_G(S) → Bun_G(S)` is an equivalence of groupoids for every `S ∈ Perf_k`; for `G = 𝔾_m` and `S` a geometric point its isomorphism classes are `ℤ` (the degree) and its automorphism groups are `E^×`.
- Let `G = 𝔾_m`, `S = Spa(C,C⁺)` a geometric point and `D ⊂ X_S` a degree-one divisor. The isomorphism classes of objects `(D,L_1,L_2,α)` of `Hck^{∗}_{𝔾_m}(S)` are in bijection with `ℤ²` through `(deg L_1, deg L_2)`, all pairs occur, and the automorphism group of each object is `E^×` embedded diagonally in `E^× × E^× = Aut(L_1) × Aut(L_2)`.
- For the map `a: {1,2} → {∗}`, `ι_a: Hck^{1,2}_G ×_{(Div¹)²,Δ} Div¹ → Hck^{∗}_G` is an equivalence. For the map `a: ∅ → {∗}`, `ι_a` is the unit `e: Bun_G × Div¹ → Hck^{∗}_G`, which for `G = 𝔾_m` is not essentially surjective: over a geometric point its image consists of the classes with `deg L_1 = deg L_2`.
- For `G = 1`, `Hck^I_1 = (Div¹)^I`, `p_1` is the structure map to `Bun_1 = ∗` and `p_2` is the identity of `(Div¹)^I`.
- Let `S = Spa(C,C⁺)` be a geometric point, `D` one leg with untilt `C♯`, and `E_2 = 𝒪ⁿ` the trivial `GL_n`-bundle. The pairs `(E_1,α)` with `(D,E_1,𝒪ⁿ,α) ∈ Hck^{∗}_{GL_n}(S)`, up to isomorphisms of `E_1` compatible with `α`, are in bijection with the `B⁺_dR(C♯)`-lattices in `B_dR(C♯)ⁿ` through `(E_1,α) ↦ α(Ê_1)`; all lattices occur, not only those contained in `B⁺_dR(C♯)ⁿ`.

### HS0.2 — Relative position and bounded Hecke substacks

Define relative position by the Cartan double coset of the completed
modification, with the first-lattice convention above. For a splitting field
`E'`, choice of embedding into the untilt gives a dominant cocharacter;
changing that embedding changes it by the Galois action. For split `G`,
define `Hck^I_(G,≤μ_•)` by bounding the position at
each geometric divisor by the sum of the bounds on the legs that coincide
there. Unordered bounds mean the union over their permutations.

The bounded pieces are imported: for every bound below, `Hck^I_(G,≤μ_•)` and
`Hck^I_(G,W)` are AutomorphicGaloisRepresentationsPartII §AG2.6.12's bounded pieces of
`HeckeModification`, which that section identifies with GeometricSatakeAndFusion GS0's
Schubert-bounded loci, and their closedness is the supplier's. Relative position and the
properties below are targets on these imported substacks.

For general `G`, finite Galois-stable downward-closed sets `W_i` define
a bound over `(Div¹_E)^I`; a tuple of individual cocharacters
defines one over `∏_iDiv¹_(F_i)`. At a collision in
`Div¹_E`, transport the cocharacters through their untilt
embeddings before adding them. Distinct lifts to a splitting field do not
turn such a collision into two independent positions. Prove
monotonicity and bounded factorization
of maps from quasicompact bases. Zero bounds give the unit; inversion uses
`-w_0μ`; repetition adds the bounds in each fibre of `a`.

*Needs:* §HS0.1; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”; **RelativeFarguesFontaine**, §§7.0–7.7; **DiamondsAndVStacks**, D3; **DiamondsAndVStacks**, D4.

(Sources: [FS], I.2, p. 16; VI.2, Definition VI.2.2, p. 197; VI.2, Definition VI.2.6, p. 200; VI.2, Proposition VI.2.7, p. 201; VI.10, p. 230; VI.2, proof of Proposition VI.2.4, p. 199; [SW], Lecture 19, Proposition 19.2.1, p. 172; Lecture 19, proof of Proposition 19.4.2, p. 177; Lecture 20, Definition 20.4.4, p. 187; Lecture 20, §20.2, p. 184.)

Provide the following API.

- `inv(E_1,E_2,α) ∈ X_*(T)⁺` for a geometric point of `Hck^{∗}_G` together with an embedding over `E` of `E′` into the untilt of the leg: the `μ` with `α̂(e_1) ∈ e_2·G(B⁺_dR)μ(ξ)G(B⁺_dR)`; it is independent of `e_1`, `e_2` and `ξ`, and another embedding replaces it by a conjugate under `Gal(E′|E)`, so that for a point of `Hck^{∗}_G` it is defined up to `Γ`.
- §AG2.6.12's bounded pieces, the substacks `Hck^I_{G,≤μ•}` (`G` split, or over `∏ Div¹_{F_i}` for the fields of definition `F_i`, with coincidence of legs taken in `Div¹_E` and each `μ_i` transported by the `F_i`-structure of its leg) and `Hck^I_{G,W}` (`W_i` finite, `Γ`-stable, closed under `≤`) of `Hck^I_G`.
- the supplier's statement that `Hck^I_{G,W} → Hck^I_G` is a closed immersion, equal to the preimage under `loc` of the closed substack of the local Hecke stack defined by the same condition; it is stable under the action of `L⁺G` on the fibres of `p_2`.
- `W_i ⊂ W′_i` for all `i` implies `Hck^I_{G,W} ⊂ Hck^I_{G,W′}`; for `G` split, `μ′_i ≤ μ_i` for all `i` implies `Hck^I_{G,≤μ′•} ⊂ Hck^I_{G,≤μ•}`.
- Every map `S → Hck^I_G` with `S` quasicompact factors through `Hck^I_{G,W}` for some `W`.
- `e: Bun_G × (Div¹)^I → Hck^I_{G,(0)}` is an equivalence: an `S`-point has position `0` at all geometric points and legs iff `α` extends to an isomorphism `E_1 ≅ E_2` over `X_S`.
- `inv(E_2,E_1,α⁻¹) = −w_0·inv(E_1,E_2,α)`, and `sw(Hck^I_{G,W}) = Hck^I_{G,W*}` with `W*_i = −w_0W_i`.
- For `G` split and `a: I → J`, `ι_a` maps the pullback of `Hck^I_{G,≤μ•}` along `Δ_a` into `Hck^J_{G,≤ν•}`, `ν_j = Σ_{a(i)=j} μ_i`; for `a: {1,2} → {∗}` this is an equivalence onto `Hck^{∗}_{G,≤μ_1+μ_2}`.
- For `G` split and one leg, `Hck_{G,μ} = Hck_{G,≤μ} ∖ ⋃_{μ′<μ} Hck_{G,≤μ′}` is open in `Hck_{G,≤μ}`; its geometric points are those of relative position exactly `μ`.
- `μ′ ≤ μ` implies `μ′♯ = μ♯` in `π_1(G)`; hence on `Hck_{G,≤μ}` (one leg, `G` split) the class of the relative position in `π_1(G)` is the constant `μ♯`.

**Checks.**

- For `W_i = {0}` for all `i`, `e: Bun_G × (Div¹)^I → Hck^I_{G,(0)}` is an equivalence; for `G = GL_n` and one leg, an object with `α(Ê_1) ⊂ Ê_2` lies in `Hck_{G,(0)}` only if `α(Ê_1) = Ê_2`.
- For `G = 𝔾_m`, `I = {1,2}`, `μ• = (a,c) ∈ ℤ²: p_2: Hck^{1,2}_{𝔾_m,≤(a,c)} → Pic × (Div¹)²` is an isomorphism with inverse `(L_2,D_1,D_2) ↦ (L_2 ⊗ I_{D_1}^a ⊗ I_{D_2}^c, L_2, can)`; over the diagonal `D_1 = D_2 = D` the relative position at `D` is `a + c`, and `deg L_1 = deg L_2 − a − c`.
- For `G = GL_2`, one leg `D` over a geometric point with untilt `C♯`, `E_2` fixed. The fibre of `p_{2,≤(1,0)}` over `(E_2,D)` is the set of lattices `Λ` with `ξÊ_2 ⊂ Λ ⊂ Ê_2` and `Ê_2/Λ` of length one, in bijection with `ℙ¹(C♯)`. The fibre of `p_{2,≤(2,0)}` is the set of lattices `Λ ⊂ Ê_2` with `Ê_2/Λ` of length two: the cell of position `(2,0)`, where `Ê_2/Λ ≅ B⁺_dR/ξ²`, together with the single point `Λ = ξÊ_2` of position `(1,1)`. The lattice `Ê_2` (position `(0,0)`) and the lattices of colength one are not in it.
- Let `F|E` be the unramified quadratic extension and `G = Res_{F|E}𝔾_m`, so `X_*(T) = ℤ²` with `Γ` acting through the swap. The set `{(1,0)}` is not `Γ`-stable and defines no substack of `Hck_G` over `Div¹_E`. For `W = {(1,0),(0,1)}` the fibre of `p_{2,W}` over `(E_2,D)`, with `D` given by an untilt `S♯` over `E` and `Ê_2` trivialised, is `Gr_{G,W} ×_{Spd E} S`, where `Gr_{G,W} ≅ Spd F` is connected and finite étale of degree `2` over `Spd E`; after base change to `Spd F` it is the disjoint union of the two sections of positions `(1,0)` and `(0,1)`.
- Let `F|E` be a separable quadratic extension with `Gal(F|E) = {1,γ}` and `G = Res_{F|E}𝔾_m`, so that `G`-bundles on `X_S` are line bundles on `X_{S,F} = X_S ×_{Spa E} Spa F` and `Div¹_F` is the space of degree-one divisors of `X_{S,F}`; let `I = {1,2}` and `μ_1 = μ_2 = (1,0)`, with field of definition `F`. Then `p_2: Hck^{1,2}_{G,≤μ•} → Bun_G × (Div¹_F)²` is an isomorphism with inverse `(L_2,D′_1,D′_2) ↦ (L_2 ⊗ I_{D′_1} ⊗ I_{D′_2}, L_2, can)`. At a geometric point with `D′_2 = D′_1` the position at the common image in `X_S` is `(2,0) = μ_1 + μ_2`. At a geometric point with `D′_2 = γ(D′_1)` the two legs again have the same image `x` in `X_S`, the fibre is not empty, and the position at `x` is `(1,1) = μ_1 + γμ_2`, which is not `≤ (2,0)`.

### HS0.3 — Descent, uniformization and bounded fibres

Prove that the global Hecke functor is a small v-stack. Complete the target
bundle along the total divisor; its positive-loop torsor makes the square
with the local Hecke stack and `Bun_G` times the leg base
2-Cartesian. The completion torsor is étale-locally trivial, and
Beauville–Laszlo gluing reconstructs the first bundle. For every finite
Galois-stable bound, the target-with-legs map is proper, representable in
spatial diamonds, and of finite `dim.trg`; inversion gives the corresponding
source-with-legs statement. For split `G`, one leg and an open Schubert
cell of type `μ`, the fibres are cohomologically smooth of dimension
`⟨2ρ,μ⟩`. A minuscule cell is also proper. With
nonempty legs and nontrivial `G`, the unbounded Grassmannian fibre is
not quasicompact.

*Needs:* §HS0.1, §HS0.2; **RelativeFarguesFontaine**, §§7.0–7.7; **DiamondsAndVStacks**, D5; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23; **GeometricSatakeAndFusion**, GS0, “Open cells, action truncation and minuscule flags”; **VectorBundlesAndIsocrystals**, Layer 5, “Positive presentations and general two-term geometry”; **RelativeFarguesFontaine**, §§4.6–4.13; **DiamondsAndVStacks**, D3; **DiamondSixOperations**, S4.

(Sources: [FS], VI.1, proof of Proposition VI.1.7, p. 193; III.3, pp. 97–98; VI.2, Proposition VI.2.7, p. 201; VI.8, Remark VI.8.4, p. 226; II.1, Proposition II.1.21, p. 56; I.2, p. 16; VI.2, Proposition VI.2.4, p. 198; [SW], Appendix to Lecture 19, Proposition 19.5.3, p. 180.)

### HS0.4 — Chains and composition of modifications

For an ordered partition `I=I_1⊔⋯⊔ I_m`, allowing empty
parts, construct chains `𝓔_0⇢⋯ ⇢𝓔_m` with the indicated legs at each step.
The defining fibre products identify the preceding target with the following
source. Composition forgets intermediate bundles and composes the
meromorphic isomorphisms in their order. Refinement, merging and empty
steps satisfy associativity and unit coherences. Composition is an
equivalence over the locus where different parts have disjoint divisors;
at a collision it is convolution, retaining intermediate lattices in its
source. For bounded chains prove that it lands in the summed bound and is
proper and v-surjective, using the bounded local convolution theorem.
Include Galois-stable bounds for nonsplit groups.

*Needs:* §HS0.1, §HS0.3, §HS0.2; **RelativeFarguesFontaine**, §§7.0–7.7; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”.

(Sources: [FS], VI.9, proof of Definition/Proposition VI.9.4, p. 229; VI.8, p. 224; IX.2, p. 321; [SW], Lecture 20, Definition 20.4.2, p. 187; Lecture 20, Proposition 20.1.4, p. 183; Lecture 20, Proposition 20.4.5(2), p. 188.)

Provide the following API.

- For an ordered partition `I = I_1 ⊔ … ⊔ I_m`: legs `(D_i)_{i∈I}`, `G`-bundles `E_0`, …, `E_m` on `X_S` and modifications `α_j: E_{j−1} ⇢ E_j`, isomorphisms off `D_{I_j}` meromorphic along `D_{I_j}`; morphisms are compatible tuples of isomorphisms.
- `q_j: Hck^{I;I_1,…,I_m}_G → Hck^{I_j}_G`, the chain `↦ ((D_i)_{i∈I_j}, E_{j−1}, E_j, α_j)`, and the maps to `Bun_G` remembering `E_j`, `0 ≤ j ≤ m`.
- `(q_1,…,q_m)` is an equivalence from `Hck^{I;I_1,…,I_m}_G` to `Hck^{I_1}_G ×_{Bun_G} ⋯ ×_{Bun_G} Hck^{I_m}_G`, the fibre products being over `E_j` on both sides.
- `c: Hck^{I;I_1,…,I_m}_G → Hck^I_G`, the chain `↦` (`(D_i)_{i∈I}`, `E_0`, `E_m`, `α_m∘⋯∘α_1` restricted to `X_S∖D_I`); it commutes with the maps to `Bun_G` remembering `E_0` and `E_m` and with the leg maps.
- The merge maps `c_j` composing `α_{j+1}∘α_j` commute with one another, and every composite of merges from the partition `(I_1,…,I_m)` to `(I)` equals `c`.
- For `I_j = ∅` the chain stack is equivalent to the one without the `j`-th part, compatibly with `c`; inserting `E_j = E_{j−1}` with `α_j = id` is inverse to this equivalence.
- Over `(Div¹)^{I;I_1,…,I_m}`, where legs in different parts are disjoint, `c` is an equivalence; its inverse sends `(E_0,E_m,α)` to the chain whose `E_j` is `E_m` modified at `D_{I_{j+1}}`, …, `D_{I_m}` only.
- For parts `{1}`, `{2}` over the diagonal, the fibre of the chain stack over `(E_2,D)` with `Ê_2` trivialised is `LG ×^{L⁺G} Gr_G` and `c` is the multiplication map to `Gr_G`; for `m` singleton parts it is the convolution Beilinson–Drinfeld Grassmannian of Scholze–Weinstein Definition 20.4.2 with `P_r = E_{m−r}` and `S♯_r` the leg of the part `I_{m+1−r}`.
- If at a common leg `E_{j−1}` has position `≤ λ_j` relative to `E_j` for all `j`, then `E_0` has position `≤ Σ_j λ_j` relative to `E_m`; `c_{≤μ•}: Hck^{I;I_1,…,I_m}_{G,≤μ•} → Hck^I_{G,≤μ•}` is proper, representable in spatial diamonds and surjective.
- Reversing a chain, `(E_0,…,E_m;α_j) ↦ (E_m,…,E_0;α_{m+1−j}⁻¹)`, is an equivalence onto the chain stack of the reversed partition, and `c` of the reversed chain is `sw` of `c` of the chain.

**Checks.**

- For `G = 𝔾_m`, `I = {1,2}` with parts `{1}`, `{2}`, `S` a geometric point with `D_1 = D_2 = D`. Isomorphism classes of chains `(L_0,L_1,L_2;α_1,α_2)` are the triples `(deg L_2, b, a) ∈ ℤ³` with `L_1 ≅ L_2 ⊗ I_D^b` and `L_0 ≅ L_1 ⊗ I_D^a`, and `c` sends `(deg L_2, b, a)` to the class `(deg L_0, deg L_2) = (deg L_2 − a − b, deg L_2)` of `Hck^{∗}_{𝔾_m}`; so `c` is surjective on isomorphism classes with infinite fibres `{(a,b) : a + b = n}`.
- Same `G` and partition, `S` a geometric point with `D_1 ≠ D_2`: chains are classified by `(deg L_2, b, a) ∈ ℤ³` with `L_1 = L_2 ⊗ I_{D_2}^b` and `L_0 = L_1 ⊗ I_{D_1}^a`; objects of `Hck^{1,2}_{𝔾_m}` over `(D_1,D_2)` are classified by `(deg L_2, a, b)` through `L_0 = L_2 ⊗ I_{D_1}^a ⊗ I_{D_2}^b`; and `c` is the identity in these coordinates, hence bijective on isomorphism classes.
- For `G = GL_2`, one common leg at a geometric point with untilt `C♯`, `E_2` fixed with `Ê_2` trivialised, bounds `μ_1 = μ_2 = (1,0)`. Bounded chains are the flags of lattices `Λ_0 ⊂ Λ_1 ⊂ Ê_2` with both successive quotients of length one, a `ℙ¹`-bundle over `ℙ¹(C♯)`. The map `c`, `(Λ_0 ⊂ Λ_1) ↦ Λ_0`, is onto the set of lattices with `Ê_2/Λ_0` of length two; its fibre is one point if `Ê_2/Λ_0 ≅ B⁺_dR/ξ²` and is `ℙ¹(C♯)` if `Λ_0 = ξÊ_2`.
- For the partition `I = I ⊔ ∅` the chain stack is `Hck^I_G ×_{Bun_G} Hck^∅_G ≃ Hck^I_G` and `c` is this equivalence; for the partition with one part, `c` is the identity.

### HS0.5 — Twisted period Grassmannians

First take `E=ℚ_p`. For reductive `G`, arbitrary `b`,
and bounds with reflex fields `F_i`, define the twisted Grassmannian
over `∏_iSpd F̆_i`. Its points are generic
`G`-torsors on `S×̇Spaℚ_p`,
a Frobenius isomorphism away from the untilts, and a framing on a large
annulus identifying Frobenius with `bσ`. Bound the position of
the torsor relative to its Frobenius pullback, equivalently the type of
the inverse Frobenius modification. Extend the framing uniquely away from
the nonnegative backward Frobenius translates of the legs, with meromorphic
extensions along those translates.

For one leg, completion identifies the space with the ordinary bounded
Grassmannian for every `b`. For two legs, construct the ordinary
Beilinson–Drinfeld chart away from nontrivial Frobenius collisions, and the
Frobenius pullback of a convolution chart around each collision with signed
iterate `m`. For positive `m`, the transition translates the first
lattice by `b_m=bσ(b)⋯σ^(m-1)(b)`; negative `m`
exchanges the legs. For `b=1` recover the gluing of [SW], Definition
23.4.1. Changing the framing realizes `σ`-conjugacy. Prove proper
spatial representability over the leg base. When two legs are globally
related by a positive backward iterate, describe the points as two-step
bundle modifications at their common image in `X_S`, with the intermediate
bundle part of the data. General local fields are treated in HS2.

*Needs:* §HS0.4, §HS0.2; **RelativeFarguesFontaine**, §§7.0–7.7; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”; **RelativeFarguesFontaine**, §§4.6–4.13; **RelativeFarguesFontaine**, §§1.1–1.3.

(Sources: [SW], Lecture 23, Definition 23.5.1, p. 223; Lecture 23, Definition 23.4.1, p. 221; Lecture 23, proof of Proposition 23.4.2, p. 222; Lecture 23, Remark 23.4.3, p. 222; Lecture 23, Proposition 23.5.2, p. 223; Lecture 23, proof of Proposition 23.5.2, p. 224; [FS], IX.3, p. 326.)

Provide the following API.

- For `S ∈ Perf_k` with untilts `S♯_i` over `F̆_i`: triples `(P_η, φ, ι)` of a `G`-torsor on `S ×̇ Spa ℚ_p`, a meromorphic isomorphism `φ: Frob_S^*P_η ⇢ P_η` off `⋃ S♯_i`, and a trivialisation `ι` near infinity carrying `φ` to `b × Frob_S`, with the position of `P_η` relative to `Frob_S^*P_η` at `S♯_i` bounded by `Σ_{j: S♯_j = S♯_i} μ_j`.
- The isomorphism `φ: (Frob_S^*P_η)|_U ≅ P_η|_U` on the complement `U` of the legs, meromorphic along the legs.
- The trivialisation `ι`, which extends uniquely to `S ×̇ Spa ℚ_p ∖ ⋃_{i,n≥0} φ⁻ⁿ(S♯_i)`, meromorphically along these divisors, with `φ = b × Frob_S` in the extended trivialisation.
- Two triples over the same legs are equal iff there is an isomorphism of the torsors commuting with `φ` and compatible with `ι` on some `Y_{[r,∞)}(S)`; it is then unique, and a triple is determined by the lattices of `P_η` relative to the extended `ι` along the divisors `S♯_i`.
- For `m = 1` and every `b`, completion along `S♯_1` is an isomorphism `Gr^{tw,b}_{G,≤μ} ≅ Gr_{G,Spd F̆_1,≤μ}`.
- Over the open locus where `S♯_i ≠ φⁿ(S♯_j)` for all `i ≠ j` and `n ≠ 0`, completion along `Σ_i S♯_i` is an isomorphism of `Gr^{tw,b}_{G,≤μ•}` onto the Beilinson–Drinfeld Schubert variety `Gr_{G,≤μ•}` of Scholze–Weinstein Definition 20.4.4, for every `b`.
- For two legs, over the open locus where `S♯_2 ≠ φ⁻ⁿ(S♯_1)` for all `n ≠ m (m > 0)`, `Gr^{tw,b}` is isomorphic to the pullback under `(φ × 1)⁻ᵐ` of the convolution Schubert variety; on the common locus this chart and the Beilinson–Drinfeld chart differ by the Frobenius identification composed with left translation by `b_m = b·σ(b)⋯σ^{m−1}(b)` at the first leg.
- For `y ∈ G(L)`, `(P_η,φ,ι) ↦ (P_η,φ,(y × id)∘ι)` is an isomorphism `Gr^{tw,b} ≅ Gr^{tw,y b σ(y)⁻¹}`; for `y`, `y′` it composes to the isomorphism for `y′y`.
- Over a quasicompact open `U` of the base there is `n_0` such that recording the modifications of the trivial torsor at `φ⁻ⁿ(S♯_i)`, `0 ≤ n < n_0`, is a closed embedding of `Gr^{tw,b}_{≤μ•}|_U` into a Schubert variety of the Beilinson–Drinfeld Grassmannian over `U × φ⁻¹(U) × ⋯ × φ^{−n_0+1}(U)`.
- `Gr^{tw,b}_{G,≤μ•} → Spd F̆_1 ×_k ⋯ ×_k Spd F̆_m` is proper and representable in spatial diamonds.
- For two legs with `S♯_2 = φ⁻ᵐ(S♯_1)`, `m > 0`, the points are the bounded chains `E ⇢ E′ ⇢ E_b` on `X_S` at the common image of the legs, with `E′` relative to `E_b` bounded by `μ_1` and `E` relative to `E′` bounded by `μ_2`.

**Checks.**

- For `m = 1` and any `b`, `Gr^{tw,b}_{G,≤μ} → Gr_{G,Spd F̆_1,≤μ}` is an isomorphism. For `G = 𝔾_m` and `μ = n` it is `Spd F̆_1`: the unique point over `S` is the line bundle `P_η = 𝒪(−n·Σ_{j≥0} φ⁻ʲ(S♯_1))` on `S ×̇ Spa ℚ_p`, with `ι` the inclusion into the meromorphic functions and `φ` multiplication by `b`.
- For `m = 0` and every `b ∈ G(L)`, `Gr^{tw,b}(S)` is a single point for all `S ∈ Perf_k`, namely `(G × Y_{(0,∞)}(S), b × Frob_S, id)`.
- For `G = 𝔾_m`, `m = 2`, `μ• = (a,c) ∈ ℤ²`, `b = 1`: the map to `Spd L ×_k Spd L` is an isomorphism, and the unique point over `S` is `P_η = 𝒪(−a·Σ_{n≥0} φ⁻ⁿ(S♯_1) − c·Σ_{n≥0} φ⁻ⁿ(S♯_2))` with `ι` the inclusion. At a geometric point with `S♯_2 = φ⁻¹(S♯_1)` the order of `P_η` along `S♯_2` relative to `ι` is `a + c`, while its position relative to `Frob_S^*P_η` there is `c`.
- For `G = GL_2`, `μ_1 = μ_2 = (1,0)`, `b = 1`. Over a geometric point of the diagonal `S♯_1 = S♯_2` the fibre is the set of lattices `Λ ⊂ (B⁺_dR)²` with quotient of length two, the Schubert variety of `(2,0)`. Over a geometric point with `S♯_2 = φ⁻¹(S♯_1)` the fibre is the set of flags `Λ_0 ⊂ Λ_1 ⊂ (B⁺_dR)²` at `S♯_2` with successive quotients of length one, a `ℙ¹`-bundle over `ℙ¹`, and the map `(Λ_0 ⊂ Λ_1) ↦ Λ_0` to the first kind of fibre is not injective: its fibre over `ξ·(B⁺_dR)²` is `ℙ¹`. So over such a point the fibre of the twisted Grassmannian does not map isomorphically to the fibre of the Beilinson–Drinfeld Grassmannian of the images of the legs in `X_S`, and over the diagonal the fibre of the convolution Grassmannian does not map isomorphically to the fibre of the twisted Grassmannian: neither space describes the twisted Grassmannian over the whole base.

### HS0.6 — Change of structure group and basic inner forms

Extend structure group along every morphism of reductive groups. This
commutes with the source and target maps, localization, units, inversion,
finite-set maps and chain composition; the new bound is the dominant
representative of the image cocharacter. Multiplication by a central
modification adds its central bound. The actual positions at the distinct
divisors satisfy
`κ(𝓔_1)-κ(𝓔_2)=∑_xμ_x^♯`,
or `c_1(𝓔_1)-c_1(𝓔_2)=-∑_xμ_x^♯`.
For split bounded substacks the Kottwitz change is `∑_iμ_i^♯`.

For basic `b`, import `τ_b:Bun_G≃Bun_(J_b)` from
**BunGAndNewtonStrata**, §1.19, using its §0.7 isomorphism-torsor
and inverse-precomposition conventions. This is the basic inner-form
equivalence: twisting is pure on the curve, while `J_b/E` need not arise
from a class in `H¹(E,G)`. Extend this supplied equivalence
to Hecke stacks and chains. Carry the cocharacter class through the
inner-form dictionary without changing its bound, and prove compatibility
with localization, source and target, units, inversion, finite-set maps
and chain composition. For nonbasic `b`, `G_b`
is a form of a proper Levi and this equivalence is not asserted. Use the
supplier's Beauville–Laszlo sign and inversion dictionary specified above.

*Needs:* §HS0.1, §HS0.2, §HS0.4; **RelativeFarguesFontaine**, §§7.0–7.7; **BunGAndNewtonStrata**, §§0.7 and 1.19; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23; **VectorBundlesAndIsocrystals**, Layer 5, “Basic section sheaves, Lubin–Tate geometry and projectivization”.

(Sources: [FS], III.4, Corollary III.4.3, p. 101; III.4, Proposition III.4.2, p. 101; III.4, Proposition III.4.1(ii), p. 100; IX.6.4, p. 333; IX.6, proof of Theorem IX.6.1, p. 331; III.3, Proposition III.3.6(ii), p. 100; III.2.2, p. 91; II.2, proof of Proposition II.2.3, p. 61; IX.7, p. 337; [SW], Lecture 23, proof of Corollary 23.3.2, p. 219; Lecture 24, Definition 24.1.1 and Proposition 24.1.2, p. 225.)

**Checks.**

- For `b=1` with its standard trivialization, `J_b=G` and the
  bundle and Hecke-stack equivalences identify with the identity.
- For a torus `T`, every `b` is basic and `J_b=T`; twisting sends
  `𝓔_b` to the trivial `T`-bundle even when `𝓔_b` is nontrivial.
- For `G=GL₂` and a basic isocrystal of slope `1/2`, `J_b=D^×`
  for the quaternion division algebra `D/E`. Since `H¹(E,GL₂)=1`,
  this is not a pure inner form over `E`; the bundle equivalence is
  the curve's Morita equivalence of [FS], Example III.4.4, pp. 101–102.


### Examples

For `G=G_m` and two coincident legs of types `a,c`, the composed modification changes degree by `−a−c`; the chain remembers both integers, so the composition fibre over total type `n` contains every pair with `a+c=n`. For `GL₂` with two type `(1,0)` steps, the fibre over the lattice `ξ(B⁺_dR)²` is `P¹`, while the cyclic length-two quotient has a single intermediate lattice. These are the worked collision Checks in HS0.4–HS0.5.

### Dependencies

*Needs:* **AutomorphicGaloisRepresentationsPartII**, §§AG2.6.11, AG2.6.12, “Relative Fargues–Fontaine curves and degree-one divisors” and “Bundle strata, lisse categories and the geometric Hecke action”; **RelativeFarguesFontaine**, Layers 0–4 and 6–7; **BunGAndNewtonStrata**, Layers 0–4; **GeometricSatakeAndFusion**, GS0–GS3; **DiamondsAndVStacks**, D3–D5; **VectorBundlesAndIsocrystals**, Layer 5; **DiamondSixOperations**, S4.

## Layer HS1: The solid and lisse Hecke action

Pull the normalized Satake kernels to the global correspondence, construct their relative-homology operators, and prove the geometric, duality and continuous Weil properties. The categorical interfaces in the supplier contracts and HS1.0’s all-prime representation theory are prerequisites throughout.

### HS1.0 — Integral tensor generation and convergence

Let `Ĝ` be the split dual group over `Z_ℓ[r]`, `Q` any finite group acting
through pinned automorphisms, `I` finite and `Λ` any `Z_ℓ[r]`-algebra, with
`ℓ≠p`. Prove that every finite-projective `Ĝ^I_Λ`-representation belongs to
the thick subcategory of `Perf(BĜ^I_Λ)` generated by exterior products of
one-factor finite-projective representations. For `(Ĝ⋊Q)^I`, construct
resolutions by exterior products with only finitely many `Ĝ`-weights; they
may be unbounded to the left. These algebraic assertions impose no restriction
on torsion in `π₁(Ĝ)`, on `|Q|`, or on solvability of `Q`.

For Satake resolution convergence, assume additionally a specified continuous
finite quotient `W_E↠Q` inducing the given pinned action on `Ĝ`, as in **GeometricSatakeAndFusion**,
GS4, “Perfect-complex Satake extension”. Prove that applying
this exact relative perfect-complex Satake functor and taking the specified
resolution colimit recovers its value on the representation, naturally in morphisms,
coefficients, finite-set restriction and idempotent summands. This includes
the convergence used to pass from exterior products to general kernels.
There is no additional restriction on torsion in `π₁(Ĝ)` or on `|Q|`.

**Integral tensor generator.** For arbitrary finite
pinned-action `Q`, construct a finite-projective representation `U` of `Ĝ⋊Q`
over `Z_ℓ[r]` such that, after every coefficient
change to `Λ`, every finite-projective representation is generated by the
nonnegative tensor powers of `U_Λ` using finite sums, retracts, extensions
and bounded-weight resolutions. For a specified Weil quotient as above,
require the stated Satake convergence for these resolutions.
Include the tensor unit as the zeroth power. Prove naturality under coefficient
change; a single integral choice of `U` works for every `Λ`.

Use a faithful integral representation, the sum of its `Q`-conjugates
with its dual, and the regular `Q`-representation. Prove the required
finite-projective comodule resolutions from matrix coefficients of its tensor powers, integral induced/Weyl-module
and good-filtration theory, and bounded-weight highest-weight resolutions.
Track the weight bounds and, under the Weil-quotient hypothesis, the Satake
colimit comparison; ordinary subquotient tensor generation alone does not
give this assertion.

(Source: [FS], proof of Proposition IX.5.1, p. 328, the tensor-generator
reduction; IX.2, pp. 321–323, for the integral resolution inputs.)

**Checks.**

- For `Ĝ=G_m` and `Q=1`,
  take `U=χ_1⊕χ_{−1}`. Both positive and negative characters occur in
  tensor powers; `χ_1` alone cannot generate `χ_{−1}` by these operations.
- For `Ĝ=1` and `ℓ∣|Q|`,
  the regular representation gives bounded-weight resolutions without a
  semisimplicity assumption; their left tails need not terminate.
- For a coefficient algebra
  `Λ` with a nonfree finite projective module cut out by an idempotent,
  trivial group action is recovered as a retract of finite sums of `U^⊗0`.

The exterior-product and convergence targets have the following checks.

**Checks.**

- For `I=∅`, a finite projective coefficient module is the retract of a
  finite free module cut out by its idempotent, and convergence preserves it.
- For a split torus, the resolution preserves every character grading;
  a nonzero weight does not become the zero-weight representation.
- For `Ĝ=PGL₂` and `ℓ=2≠p`, the assertion still applies: `|π₁(PGL₂)_tors|=2`,
  so `2∤2` is false and the distinct parameter-stack generation contract does not apply
  in characteristic `2`. If `ℓ` divides
  `|Q|`, it does not assert that an equivariant resolution has finite length.
- For `Ĝ=1` and `Q=A₅`
  with its trivial pinned action, the algebraic generation and resolution
  assertions apply. No continuous quotient `W_E↠A₅` exists: in every finite
  Weil quotient, the wild-inertia image is a `p`-group, the tame-inertia
  quotient is cyclic, and the residue quotient is cyclic, so the quotient
  is solvable. The Satake comparison requires the specified Weil quotient.

(Source: [FS], IX.2, pp. 321–323, the highest-weight base-change and
bounded-weight argument.) *Needs:* **LanglandsParameterStacks**, §4.1, “Highest-weight modules and good filtrations”; **GeometricSatakeAndFusion**,
§§4.24–4.25 for the relative integral base change and stable completion; **ReductiveGroups**, Layer 9;
the **EnhancedDerivedSheaves** sections E5:abstract and E5:presentability.

### HS1.1 — Solid Satake kernels

Pull the local solid Satake functor of **GeometricSatakeAndFusion**, §4.25,
back along the completion map `q_I:Hck^I_G→Hck^{I,loc}_G` to define the
global kernels `S′_V=q_I^*(S′_V)^{loc}`. Use its exact `Λ`-linear,
`Rep_Λ(Q^I)`-linear monoidal structure and its perfect-complex extension
for every coefficient algebra in the conventions.
The tensor operation on kernels is convolution; the unit is the relative
homology of the unit section. Preserve evaluations, coevaluations and duals,
and make the construction compatible with finite-set diagonal maps and
restriction of the pinned Weil action. A representation of `Q^I` tensors
the kernel by its leg local system, which can be nonconstant. At a
minuscule one-leg bound of dimension `d`, fix
`S'_V=Λ[-d](-d/2)`. Convolution and coefficient extension must
carry coherent associativity and unit constraints.

*Needs:* §HS0.1, §HS0.4; **GeometricSatakeAndFusion**, §§4.24–4.25; **VStackSheavesAndLisseCategories**, VS2; **EnhancedDerivedSheaves**, E5:abstract; **GeometricSatakeAndFusion**, GS2, “Proper correspondences and rational semismallness”.

(Sources: [FS], IX.2, p. 321; VII.5, p. 264; IX.2, p. 322.)

Provide the following API.

- For `V∈Rep_Λ((Ĝ⋊Q)^I)`: the object `S′_V=q_I^*(S′_V)^{loc}∈D_■(Hck^I_G,Λ)`, where for `Λ=Z_ℓ[√q]` the local object is `D(S_V)∨`, `D` the Verdier dual relative to `𝓗ck^I_G→[(Div¹)^I/L⁺G]` and `A∨=RHom_{D_■}(A,Λ)`, and for general `Λ` it is the value of the unique exact `Rep_Λ(Q^I)`-linear monoidal extension.
- `V↦S′_V` is covariant, `Λ`-linear and exact: `f: V→W` induces `S′_f: S′_V→S′_W` with `S′_{id}=id` and `S′_{g∘f}=S′_g∘S′_f`; a short exact sequence `0→V′→V→V″→0` in `Rep_Λ((Ĝ⋊Q)^I)` gives a cofibre sequence `S′_{V′}→S′_V→S′_{V″}`.
- `S′_1≅δ_♮Λ` for the identity-modification section `δ: Bun_G×(Div¹)^I→Hck^I_G`; consequently `RHom_{D_■}(S′_1,Λ)≅δ_*Λ`.
- Monoidal constraint `S′_{V⊗W}≅S′_V⋆S′_W` for the convolution of `D_■(Hck^I_G,Λ)` over `(Div¹)^I`, natural in `V` and `W`, with the associativity and unit coherences.
- For `U∈Rep_Λ(Q^I): S′_{U⊗V}≅p^*L_U⊗■_ΛS′_V`, where `p: Hck^I_G→(Div¹)^I` is the leg map and `L_U` the local system on `(Div¹)^I` attached to `U` through `(Div¹)^I→[*/W_E^I]→[*/Q^I]`; compatible with the monoidal constraints.
- For a map `ζ: I→J` of finite sets let `ζ^*: Rep_Λ((Ĝ⋊Q)^I)→Rep_Λ((Ĝ⋊Q)^J)` be restriction along `(Ĝ⋊Q)^J→(Ĝ⋊Q)^I`, `ι_ζ: Hck^I_G×_{(Div¹)^I}(Div¹)^J→Hck^J_G` the fully faithful map leg repetition of HS0.1, which restricts to a closed immersion on every bounded part (there it is a monomorphism between stacks that are proper over `Bun_G×(Div¹)^J`, by the properness statement of HS0.3), and `pr_ζ` the projection to `Hck^I_G`. Then `S′_{ζ^*V}≅ι_{ζ♮}pr_ζ^*S′_V`, compatibly with composition of maps of finite sets and with the monoidal constraints.
- `S′_V` is left and right dualizable for `⋆` with dual `S′_{V∨}`; the evaluation and coevaluation are the images of those of `V`.
- After pullback to `Spd C→(Div¹)^I` and for `V∈Rep_Λ(Ĝ^I): sw^*S′_V≅S′_{sw^*V}`, where `sw` is the involution of the Hecke stack exchanging the two bundles and `sw^*` on `Rep_Λ(Ĝ^I)` is the Chevalley involution composed with conjugation by `ρ̂(−1)∈Ĝ_ad` (FS VI.12.1).
- If the weights of `V|_{Ĝ^I}` are bounded by a tuple `μ_•` of dominant cocharacters, then `S′_V≅i_♮i^*S′_V` for the closed bounded substack `i: Hck^I_{G,≤μ_•}→Hck^I_G`, on which `p_2` is proper, representable in spatial diamonds and of finite `dim.trg`.
- The composite `Rep_Λ((Ĝ⋊Q)^I)→D_■(Hck^I_G,Λ)→D_■(Hck^I_G×_{(Div¹)^I}Spd C,Λ)` factors through the restriction functor to `Rep_Λ(Ĝ^I)`.
- For `Λ₀=Z/ℓⁿ[√q]` and `V∈Rep_{Λ₀}((Ĝ⋊Q)^I)` with pulled-back Satake sheaf `S_V∈D_ét(Hck^I_G,Λ₀)`, and with `D(S_V)` the pullback along `q_I` of the Verdier dual of the Satake sheaf on the local Hecke stack relative to `𝓗ck^I_G→[(Div¹)^I/L⁺G]: S′_V=RHom_{D_■}(D(S_V),Λ₀)`, and `D(S_V)≅RHom_{D_■}(S′_V,Λ₀)` (biduality of FS VII.4.1, stated there for `Z/n`-coefficients).
- `G` split, `I` a singleton, `μ` a minuscule dominant cocharacter with `d=⟨2ρ,μ⟩`, `i_μ: Hck_{G,μ}→Hck_G` the closed stratum and `V` the minuscule representation with `S_V=i_{μ*}Λ[d](d/2)`: then `S′_V≅i_{μ♮}Λ[−d](−d/2)`.
- `G=T` a split torus, `I` a singleton, `χ∈X^*(T̂)=X_*(T): S_χ=S′_χ` is the constant sheaf `Λ` in degree `0`, extended by zero, on the open and closed substack of `Hck_T` of modifications of position `χ` (HS0.2), which `p_2` maps isomorphically onto `Bun_T×Div¹`.

**Checks.**

- For every finite set `I` and the trivial representation `1` of `(Ĝ⋊Q)^I: S′_1≅δ_♮Λ`, where `δ: Bun_G×(Div¹)^I→Hck^I_G` is the identity modification, and `RHom_{D_■}(S′_1,Λ)≅δ_*Λ`. For `I=∅` this reads `S′_1=Λ` on `Hck^∅_G=Bun_G`.
- For `G=PGL_2`, `I` a singleton, `V` the standard representation of `Ĝ=SL_2` and `i_μ: Hck_{G,μ}→Hck_G` the minuscule closed stratum (a fibration in twisted forms of `P¹` over `Bun_G×Div¹`): `S_V=i_{μ*}Λ[1](1/2)`, `D(S_V)≅S_V` and `S′_V≅i_{μ♮}Λ[−1](−1/2)`.
- For `G=G_m`, `I` a singleton and `V_n` the character `z↦zⁿ` of `Ĝ=G_m: S′_{V_n}` is the constant sheaf `Λ` in degree `0`, extended by zero, on the open and closed substack of `Hck_{G_m}` of modifications `L_1⇢L_2` with `deg L_2−deg L_1=n`, that is `L_1=L_2(−nD)`, the modifications of position `n` in the normalisation of HS0.2; and `S′_{V_n}⋆S′_{V_m}≅S′_{V_{n+m}}`.
- For `U∈Rep_Λ(Q^I)` inflated to `(Ĝ⋊Q)^I: S′_U≅δ_♮(pr_2^*L_U)` with `L_U` the local system on `(Div¹)^I` attached to `U`. Its pullback to `Spd C→(Div¹)^I` is `δ_♮` of a constant sheaf, but `L_U` is a constant local system on `(Div¹)^I` only if `Q^I` acts trivially on `U`.
- For `I` a singleton and `V∈Rep_Λ(Ĝ⋊Q)` the coevaluation `1→V⊗V∨` induces a map `δ_♮Λ→S′_V⋆S′_{V∨}` and the evaluation `V∨⊗V→1` a map `S′_{V∨}⋆S′_V→δ_♮Λ`, and these satisfy the two triangle identities.

**Solid-dual Demazure generation.** At a geometric
one-leg base `Spd C`, every kernel `D(S_V)^∨`, with
`V∈Rep_Λ(Ĝ)`, lies in the localizing subcategory of the enhanced local
Hecke category generated by the solid-dual equivariant Demazure kernels
`(Rf_(w*)Λ)^∨≃f_(w♮)Λ`. Use the equivariant quotient charts and their
relative dualizing normalizations; extend to multiple legs by HS1.0 and
convolution. The assertion holds for every coefficient algebra in the
conventions and every `ℓ≠p`.

Use the supplier's equivariant Demazure resolutions, proper spatial maps
of finite `dim.trg`, ULA recognition and relative Verdier duality. Prove
the generation directly after solid duality using bounded-support and
Postnikov constructions, the proper duality comparison of [FS], VII.4.3,
and coefficient extension. Contravariant duality alone does not transfer
colimit generation. This is the generation input to HS1.4.

(Sources: [FS], Proposition IX.2.1 and its proof, p. 322; Proposition
VII.4.3, p. 263.)

*Needs:* HS1.0; **GeometricSatakeAndFusion**, GS0–GS2; **VStackSheavesAndLisseCategories**, VS1–VS2.

**Checks.**

- Assume `Λ≠0`. For a split torus each
  character gives its own point kernel, and generation preserves the
  character component; a nonzero character is not generated on the zero component.
- For `G=PGL₂` and its
  minuscule bound, the Satake kernel is the shifted Demazure generator
  `Λ[−1](−1/2)` on the `P¹` chart, rather than `Λ[1](1/2)`.
- For `G=SL₂` and
  `ℓ=2≠p`, localizing generation still holds; it requires neither an
  Iwahori retract nor division by a Weyl-group order.

### HS1.2 — Hecke operators from relative homology

On `X_I=Bun_G×(Div¹)^I`, write
`h_1=(p_1,legs)`, `h_2=p_2`. Construct the solid operator
`T̃_V(B)=h_(2♮)(h_1^*B⊗■ S'_V)`,
and `T_V(A)=T̃_V(pr^*A)` for
`A∈ D_■(Bun_G,Λ)`. Give its action on
morphisms and its base-change and finite-set comparisons. When `Λ`
is killed by a power of `ℓ`, compare the eligible bounded
correspondence with `Rh_(2!)(h_1^*A⊗ S_V)`; properness of its
support also permits `Rh_(2*)`. These are comparisons, not a definition
of relative homology for general coefficients. Empty legs and finite
projective coefficient modules must give tensoring with that module,
including the idempotent direct-summand construction when it is not free.

The restriction of `T_V` to `D_lis(Bun_G,Λ)` is AutomorphicGaloisRepresentationsPartII
§AG2.6.12's `HeckeFunctor`, whose normalized ULA Satake kernel is `S'_V`; on lisse objects
the action on morphisms, monoidality in `V`, unit, Weil structure, comparison of `♮` with torsion `!`,
bounded pieces and minuscule transform `T_{μ,C}` with shift `d_μ=⟨2ρ,μ⟩` agree with that functor. The targets here
are the solid operator `T̃_V` on `D_■(Bun_G×(Div¹)^I,Λ)`, its `D_■((Div¹)^I,Λ)`-linearity,
base change and geometric fibre, and the extension of the listed properties from lisse to
solid sheaves.

*Needs:* §HS1.1, §HS0.1, §HS0.3; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”; **VStackSheavesAndLisseCategories**, VS2; **VStackSheavesAndLisseCategories**, VS3; `CategoryTheory.Adjunction`; **GeometricSatakeAndFusion**, GS3.

(Sources: [FS], IX.2, p. 321; VII.3.1, p. 257; IX.2, p. 322; VII.5.2, p. 265; IX introduction, p. 317.)

Provide the following API.

- For a finite set `I` and `V∈Rep_Λ((Ĝ⋊Q)^I)`: the functor `T_V: D_■(Bun_G,Λ)→D_■(Bun_G×(Div¹)^I,Λ)`, `T_V(A)=p_{2♮}(p_1^*A⊗■_ΛS′_V)`, whose restriction to `D_lis(Bun_G,Λ)` is §AG2.6.12's `HeckeFunctor`.
- The endofunctor `T̃_V` of `D_■(Bun_G×(Div¹)^I,Λ)`, `T̃_V(B)=p_{2♮}(h_1^*B⊗■_ΛS′_V)` with `h_1=(p_1,legs)`; it satisfies `T_V(A)=T̃_V(pr^*A)`.
- `T_V` and `T̃_V` are exact, `Λ`-linear and commute with all colimits; `T̃_V` is `D_■((Div¹)^I,Λ)`-linear: `T̃_V(B⊗■pr_2^*M)≅T̃_V(B)⊗■pr_2^*M` for `M∈D_■((Div¹)^I,Λ)`.
- `V↦T_V` is a `Λ`-linear functor from `Rep_Λ((Ĝ⋊Q)^I)` to functors `D_■(Bun_G,Λ)→D_■(Bun_G×(Div¹)^I,Λ)`, with `T_{id}=id` and `T_{g∘f}=T_g∘T_f`; a short exact sequence of representations gives a cofibre sequence of functors, and `T_{V⊕W}=T_V⊕T_W`.
- `T_1(A)≅pr^*A` for the trivial representation `1`, `pr: Bun_G×(Div¹)^I→Bun_G`.
- For `g: S→(Div¹)^I`, `(id×g)^*T_V(A)≅p_{2,S♮}(p_{1,S}^*A⊗■S′_V|_S)` for the base change `Hck^I_G×_{(Div¹)^I}S` of the correspondence; similarly for `T̃_V`.
- For the diagonal geometric point `Spd C→(Div¹)^I` the base change of `T̃_V` is an endofunctor of `D_■(Bun_G×Spd C,Λ)` that depends only on `V|_{Ĝ^I}`; this defines `T_W` on `D_■(Bun_G×Spd C,Λ)` for every `W∈Rep_Λ(Ĝ^I)`.
- For `U∈Rep_Λ(Q^I)` with local system `L_U` on `(Div¹)^I: T_{U⊗V}(A)≅T_V(A)⊗■_Λpr_2^*L_U`; in particular `T_U(A)≅pr_1^*A⊗■_Λpr_2^*L_U`.
- For `Λ₀=Z/ℓⁿ[√q]`, `V∈Rep_{Λ₀}((Ĝ⋊Q)^I)` and `A∈D_ét(Bun_G,Λ₀): T_V(A)≅Rp_{2!}(p_1^*A⊗^L_{Λ₀}S_V)=Rp_{2*}(p_1^*A⊗^L_{Λ₀}S_V)` in `D_ét(Bun_G×(Div¹)^I,Λ₀)` (FS VII.5.2).
- If the weights of `V|_{Ĝ^I}` are bounded by `μ_•`, then `T_V(A)≅p_{2,≤μ_•♮}(p_{1,≤μ_•}^*A⊗■i^*S′_V)` for the restrictions of `p_1`, `p_2` to the closed bounded substack `i: Hck^I_{G,≤μ_•}→Hck^I_G`.
- `G` split, `I` a singleton, `μ` minuscule with `d=⟨2ρ,μ⟩`, `V` the minuscule representation with `S_V=i_{μ*}Λ[d](d/2)`, `h=p_2∘i_μ`, `g=p_1∘i_μ: T_V(A)≅h_♮g^*A[−d](−d/2)≅Rh_*g^*A[d](d/2)`.
- `G=T` a split torus, `I` a singleton, `χ∈X_*(T)=X^*(T̂): T_χ(A)=c_χ^*A`, where `c_χ: Bun_T×Div¹→Bun_T` sends `(E_2,D)` to the unique `T`-bundle `E_1` of position `χ` relative to `E_2` at `D` (HS0.2); for `T=G_m` and `χ=n`, `E_1=E_2(−nD)`.

**Checks.**

- For `I=∅: (Div¹)^∅` is a point, `Hck^∅_G=Bun_G` with `p_1=p_2=id`, `Rep_Λ` of the trivial group is the category of finite projective `Λ`-modules `M`, and `T_M(A)=A⊗_ΛM`, the direct summand of `A^{⊕n}` cut out by an idempotent `n×n` matrix over `Λ` with image `M`. In particular `T_Λ=id` and `T_{Λ^n}(A)=A^{⊕n}`.
- For every finite set `I` and the trivial representation `1: T_1(A)≅pr^*A` in `D_■(Bun_G×(Div¹)^I,Λ)`, where `pr: Bun_G×(Div¹)^I→Bun_G` is the projection.
- For `G=PGL_2`, `I` a singleton and `V` the standard representation of `Ĝ=SL_2`, let `h=p_2∘i_μ: Hck_{G,μ}→Bun_G×Div¹` (proper, representable in spatial diamonds, cohomologically smooth of dimension `1`, with fibres twisted forms of `P¹`) and `g=p_1∘i_μ`. Then `T_V(A)≅h_♮g^*A[−1](−1/2)≅Rh_*g^*A[1](1/2)`, the second isomorphism by FS VII.3.5 with `Rh^!Λ≅Λ[2](1)`.
- For `G=G_m`, `I` a singleton and `V_n` the character `z↦zⁿ` of `Ĝ=G_m: T_{V_n}(A)=c_n^*A` for `c_n: Bun_{G_m}×Div¹→Bun_{G_m}`, `(L,D)↦L(−nD)`: the kernel is supported on the modifications of position `n`, for which `L_1=L_2(−nD)` (HS0.2). Hence `T_{V_n}` carries sheaves supported on line bundles of degree `d` to sheaves supported in degree `d+n`, that is, from Kottwitz invariant a to `a−n`; `T̃_{V_n}` is pullback along the automorphism `(L,D)↦(L(−nD),D)` of `Bun_{G_m}×Div¹`, so it is an equivalence with inverse `T̃_{V_{−n}}`, and `T̃_{V_n}∘T̃_{V_m}≅T̃_{V_{n+m}}`.
- For `U∈Rep_Λ(Q^I)` inflated to `(Ĝ⋊Q)^I: T_U(A)≅pr_1^*A⊗■_Λpr_2^*L_U`, i.e. `A⊗_ΛU` with `W_E^I` acting on `U` through `W_E^I→Q^I`. If `Λ` is a field, `I` a singleton, `U` a nontrivial character of `Q` and `A≠0`, then `T_U(A)` is not isomorphic to `T_1(A)` in `D_■(Bun_G×Div¹,Λ)`, although the two have isomorphic pullbacks to `Bun_G×Spd C`.
- For `Λ₀=Z/ℓⁿ[√q]`, `V∈Rep_{Λ₀}((Ĝ⋊Q)^I)` and `A∈D_ét(Bun_G,Λ₀): T_V(A)≅Rp_{2*}(p_1^*A⊗^L_{Λ₀}S_V)` in `D_ét(Bun_G×(Div¹)^I,Λ₀)`, the Hecke operator of the introduction of FS Chapter IX.

### HS1.3 — Monoidal Hecke operators and fusion

For arbitrary solid kernels define
`K⋆ K'=c_♮(pr_1^*K⊗■ pr_2^*K')` on composable chains. Prove
`Φ_(K⋆ K')≃Φ_(K')∘Φ_K` and the unit and
associativity coherences. The first kernel acts first; the product on
endofunctors at this stage is `F· F'=F'∘ F`.
Composing with Satake yields `T̃_(V⊗ W)≃ T̃_W∘T̃_V`; representation symmetry also
identifies this with the reverse order. Representations of `Q^I`
act by tensoring with their leg local systems.

For every finite-set map `a:I→ J`, pullback along its leg diagonal
intertwines `T̃_V` with the operator for the restriction of
`V` along `(Ĝ⋊ Q)^J→(Ĝ⋊ Q)^I`.
Require compatibility with composition of maps and monoidal constraints.
An exterior product of one-leg representations gives their iterated
operators in any order; restriction to the total diagonal gives the
operator of their tensor product. Geometric diagonal base change gives
the monoidal action on the solid category over `Spd C`.

On lisse objects, fusion, coalescence and the monoidal structure of `V↦T_V` are
AutomorphicGaloisRepresentationsPartII §AG2.6.12's `HeckeFunctor`, through the identification
of HS1.2. The targets here are convolution of arbitrary solid kernels and the statements
for the solid operators `T̃_V`.

*Needs:* §HS1.2, §HS1.1, §HS0.4; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”; **VStackSheavesAndLisseCategories**, VS2; **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality”; `CategoryTheory.MonoidalCategory`; `CategoryTheory.Functor.Monoidal`.

(Sources: [FS], IX.2, p. 321; VII.5, p. 267; Theorem IX.2.2, proof, p. 323; VI.9, p. 226.)

**Checks.** Each named assertion is a theorem target for the enhanced
kernel construction.

- Assume `Λ≠0`. On the analytic affine plane, let
  `f(x,y)=(x+y,y)` and `g(x,y)=(x,y+x)`, with graph kernels
  `K_f=(Γ_f)_♮Λ`, `K_g=(Γ_g)_♮Λ`. Their convolution acts as
  `Φ_(K_g)∘Φ_(K_f)`: the point kernel at `(1,0)` goes to `(1,1)`.
  Reversing the kernels sends it to `(2,1)`.
- Let `E=ℚ₃`, `C` be its completed
  algebraic closure, `Λ=𝔽₂`, and `X=(P¹_C)^♦`. For the diagonal
  `Δ:X→X×_(Spd C)X`, the unit is `Δ_♮Λ≃(Δ_*Λ)^∨`, concentrated
  in degree zero, and its operator is identity. Its pullback to a geometric
  point on the diagonal is `Λ`. For the first projection `π₁`, prove
  `Rπ₁*Δ_♮Λ≃Λ[−2](−1)`: the dimension shift occurs after this pushforward.
  ([FS], Propositions VII.3.1, p. 257; VII.3.5, p. 260;
  VII.4.1, p. 262; VII.4.3, p. 263.)
- For nonzero `ℓ`-power torsion `Λ`, `GL₂` and two minuscule
  types `(1,0)` at the same leg, the composition fibre over
  `ξ(B⁺_dR)²` is `P¹`. The torsion Satake convolution stalk there is
  `RΓ(P¹,Λ)[2](1)`; the cyclic length-two quotient has a single
  intermediate lattice. Both summands from `P¹` must be retained.

### HS1.4 — Lisse preservation through Demazure generators

For a completed algebraic closure `C/E` and the diagonal
`Spd C→(Div¹)^I`, prove that the geometric Hecke
operator for `V∈Rep_Λ(Ĝ^I)` preserves
`D_lis(Bun_G×Spd C,Λ)`.
Geometric invariance of the lisse category then gives an endofunctor on
`D_lis(Bun_G,Λ)`. For
`(Ĝ⋊ Q)^I`-representations this is the underlying
geometric operator after forgetting the Weil action.

Build the global Demazure correspondences from the local equivariant ones:
they are proper and spatial over the target bundle and cohomologically
smooth over the source bundle. Use the generation of dual ULA kernels
under colimits in solid-dual Demazure generation of HS1.1 and the all-prime
integral tensor-generation contract to
deduce lisse preservation. Finite-colimit generation with an Iwahori
retract is insufficient at torsion primes, so do not introduce a good-prime
assumption to bypass the required colimit argument.

For `V∈Rep_Λ((Ĝ⋊Q)^I)`, lisseness of `T_V(A)` after pullback to `Bun_G×Spd C` is part of
AutomorphicGaloisRepresentationsPartII §AG2.6.12's `HeckeFunctor`, through the identification
of HS1.2. The target here is the geometric operator `T_W` of the geometric-fibre construction
for every `W∈Rep_Λ(Ĝ^I)`, including those not restricted from `(Ĝ⋊Q)^I`.

*Needs:* §HS1.0, §HS1.1, solid-dual Demazure generation, §HS1.2, §HS1.3; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”; **GeometricSatakeAndFusion**, GS1; **VStackSheavesAndLisseCategories**, VS3; **ReductiveGroups**, Layer 9; **VStackSheavesAndLisseCategories**, VS2; **VStackSheavesAndLisseCategories**, VS4; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”.

(Sources: [FS], Proposition IX.2.1, p. 322; Proposition IX.2.1, proof, p. 322; Proposition VII.4.3, p. 263; Proposition VII.7.3, p. 273.)

### HS1.5 — Adjoints and compactness

On the geometric lisse category, prove that `T_(V∨)` is both left
and right adjoint to `T_V`. Their units and counits are the images of
the two evaluation and coevaluation pairings under the monoidal action;
prove both triangle identities with its coherence maps. Therefore
`T_V` preserves all limits, all colimits and compact objects. For a
`(Ĝ⋊ Q)^I`-representation the same assertions hold
after forgetting its Weil action. No hypothesis beyond the coefficient
conventions, in particular no good-prime restriction, is added.

For `(Ĝ⋊Q)^I`-representations, both adjunctions and preservation of compact objects are
AutomorphicGaloisRepresentationsPartII §AG2.6.12's `HeckeFunctor`, through the identification
of HS1.2. The targets here are the geometric operators `T_W` for every `W∈Rep_Λ(Ĝ^I)` and
the identification of the units and counits with the images of evaluation and
coevaluation.

*Needs:* §HS1.4, §HS1.3; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”; `CategoryTheory.ExactPairing`; `CategoryTheory.Adjunction`; **EnhancedDerivedSheaves**, E5:presentability.

(Sources: [FS], Theorem IX.2.2, p. 322; Theorem IX.2.2, proof, p. 323; Theorem IX.0.1(i), p. 318.)

### HS1.6 — Preservation of lisse ULA objects

For `W∈Rep_Λ(Ĝ^I)` and a geometric leg base, prove that the geometric
operator `T_W` sends every lisse ULA object `A` to a lisse ULA object.
Use the ULA/perfect-invariant criterion from
**VStackSheavesAndLisseCategories**, §VS5.3, in the relatively discrete
coefficient convention. Its stratum test uses the derived invariants of
`i^(b*)A` under every compact open pro-`p` subgroup of `J_b(E)`.
The compact-preserving adjoint of HS1.5 gives
`RHom(B,T_W(A))≃RHom(T_(W∨)(B),A)` for compact `B`, so the
right side is perfect by the compact-Hom form of that criterion
([FS], proof of Theorem IX.2.2, p. 323). The stratum restriction depends
on `b`; it is not a single fixed representation across all strata.

*Needs:* §HS1.5; **VStackSheavesAndLisseCategories**, §VS5.3 and §VS4.4,
“Compact generation of Bun_G coefficients”.

**Checks.**

- For `G=1` and `Λ=𝔽_ℓ`, the unit representation gives the identity;
  `A=Λ²` has invariant complex `Λ²` in degree zero and is perfect on both sides.
- In the same case `A=⊕_(n≥0)Λ` has infinite-dimensional degree-zero invariants
  and is not perfect or ULA; preservation does not assert that every lisse object is ULA.
- For `G=𝔾_m`, weight `n=1` sends degree `d=0` to degree `1`, and its dual
  sends degree `1` back to `0`; the compact-Hom comparison uses these opposite shifts.

(Sources: [FS], Theorem IX.2.2, proof, p. 323; Proposition VII.7.9, p. 275; Definition VII.7.8, p. 275; Theorem V.7.1, proof, p. 184.)

### HS1.7 — Exchange with lisse and Bernstein–Zelevinsky duality

Let `π:Bun_G→ *`, and let `sw^*` be the
Satake operation induced by interchanging the bundles. On the dual group
it is the Chevalley involution composed with conjugation by
`ρ̂(-1)`. For lisse `A,B`, prove
`π_♮(T_V(A)⊗■ B)≃ π_♮(A⊗■ T_(sw^*V)(B))`.
For compact `A`, deduce
`𝔻_BZT_V(A)≃ T_(sw^*V∨)(𝔻_BZA)`, using the
corepresenting definition of BZ duality. For every lisse `A`, prove
`R𝓗om_lis(T_V(A),Λ)≃ T_(sw^*V∨)(R𝓗om_lis(A,Λ))`.
Require naturality in the representation and the sheaf. Compactness is
needed for the BZ statement only.

Compatibility of the lisse Hecke functor with duality is AutomorphicGaloisRepresentationsPartII
§AG2.6.12's `HeckeFunctor`, through the identification of HS1.2. The targets here are the
explicit forms above: the representation `sw^*V∨`, the exchange formula for `π_♮`, and the
separate lisse-dual and Bernstein–Zelevinsky statements.

*Needs:* §HS1.5, §HS1.1, §HS1.2; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”; **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality”; **VStackSheavesAndLisseCategories**, VS2; **VStackSheavesAndLisseCategories**, VS3; **VStackSheavesAndLisseCategories**, VS5.

(Sources: [FS], Theorem IX.2.2, p. 322; Theorem IX.2.2, proof, p. 323; Proposition VII.7.6, p. 274; Proposition VI.12.1, p. 239.)

### HS1.8 — Condensed enrichment and continuous equivariant objects

Give `D_■(Bun_G,Λ)` its condensed
enhancement by evaluation on profinite `S` as
`D_■(Bun_G× S,Λ)`, with hyperdescent.
On extremally disconnected profinite sets take the corresponding full
lisse subcategory. The mapping anima are condensed animated
`Λ`-modules. Define continuous `W_E^I`-equivariant objects
by maps of condensed animated groups into their automorphisms and identify
them by descent with sheaves on `Bun_G×[*/W_E^I]`.
The lisse objects are those whose pullback to `Bun_G` is lisse.

Prove full faithfulness of their embedding into sheaves over the leg
space. For compact lisse `A` and arbitrary lisse `B`, prove
`Hom(A,B)≃Hom(A,B)(*) ⊗_{ℤ_(ℓ,disc)}ℤ_ℓ`.
Thus compact objects have the relatively discrete condensed structure
determined by their enhanced `Λ`-linear category. Use the
condensed chart-to-classifying-stack calculation, not just an equality
of abstract mapping sets.

*Needs:* **VStackSheavesAndLisseCategories**, VS2; **VStackSheavesAndLisseCategories**, VS3; **VStackSheavesAndLisseCategories**, VS4; **ClassFieldTheory**, §4 Layer 9; `Condensed`; `CondensedMod`; **EnhancedDerivedSheaves**, E5:presentability; **EnhancedDerivedSheaves**, E5:abstract.

(Sources: [FS], IX.1, p. 320; Proposition IX.1.1, p. 320; Proposition IX.1.2, p. 320; Proposition IX.1.2, proof, p. 320.)

Provide the following API.

- For a profinite set `S` the ∞-category `D_■(Bun_G×S,Λ)`; for `S` extremally disconnected its full subcategory `D_lis(Bun_G×S,Λ)`.
- For `g: S′→S` the pullback functor `(id×g)^*`, with `(id×id)^*=id` and `(id×(g∘g′))^*≅(id×g′)^*∘(id×g)^*`; it preserves `D_lis`, and `S↦D_■(Bun_G×S,Λ)` is a hypersheaf.
- The evaluation at `S=*` is `D_■(Bun_G,Λ)`, respectively `D_lis(Bun_G,Λ)`.
- The condensed mapping anima `Hom(A,B): S↦Hom_{D_■(Bun_G×S,Λ)}(A|_S,B|_S)`, a condensed animated `Λ`-module, with composition `Hom(B,C)×Hom(A,B)→Hom(A,C)` and `Hom(A,B)(*)` the mapping anima of `D_■(Bun_G,Λ)`.
- For a finite set `I` the ∞-category `D^{BW_E^I}` of objects `A` with a map of condensed animated groups `W_E^I→Aut(A)`; the forgetful functor to `D` is conservative and preserves limits and colimits.
- Pullback along `Bun_G×[*/W_E^I]→Bun_G` is the functor `D→D^{BW_E^I}` equipping `A` with the trivial action; its composite with the forgetful functor is the identity.
- `D_■(Bun_G×[*/W_E^I],Λ)≃D_■(Bun_G,Λ)^{BW_E^I}`, compatibly with pullback along `Bun_G→Bun_G×[*/W_E^I]` and the forgetful functor.
- FS IX.1.1: `D_lis(Bun_G,Λ)^{BW_E^I}→D_■(Bun_G×[*/W_E^I],Λ)→D_■(Bun_G×(Div¹)^I,Λ)` are fully faithful, and an object of `D_■(Bun_G×[*/W_E^I],Λ)` lies in `D_lis(Bun_G,Λ)^{BW_E^I}` iff its pullback to `Bun_G` lies in `D_lis(Bun_G,Λ)`.
- FS IX.1.2: for `A∈D_lis(Bun_G,Λ)^ω` and `B∈D_lis(Bun_G,Λ)`, `Hom(A,B)≅Hom(A,B)(*)⊗_{Z_ℓ,disc}Z_ℓ` as condensed animated `Λ`-modules.
- For `A` compact, `B` lisse and `S` extremally disconnected profinite: `Hom(A,B)(S)≅Hom(A,B)(*)⊗^L_{Z_ℓ}C(S,Z_ℓ)`, `C(S,Z_ℓ)` the ring of continuous functions `S→Z_ℓ`. So on `D_lis(Bun_G,Λ)^ω` the condensed structure is determined by the `Λ`-linear stable ∞-category.
- For `G=1: D_lis(*,Λ)=D(Λ)`, and for a finite projective `Λ`-module `M` in degree `0` a `W_E`-equivariant structure on `M` is a homomorphism `W_E→Aut_Λ(M)` whose restriction to every profinite subset factors continuously through a finitely generated `Z_ℓ`-submodule of `End_Λ(M)` with its `ℓ`-adic topology.

**Checks.**

- The evaluation at `S=*` is `D_lis(Bun_G,Λ)` with its mapping anima; the evaluation at the two-point set is `D_lis(Bun_G,Λ)×D_lis(Bun_G,Λ)`; and for `I=∅` the category `D_lis(Bun_G,Λ)^{BW_E^∅}` is `D_lis(Bun_G,Λ)`.
- For `G=1`, `Λ=Z_ℓ[√q]` (a finite free `Z_ℓ`-module) and `A=B=Λ∈D_lis(*,Λ)=D(Λ)`: for `S` extremally disconnected profinite, `Hom(A,B)(S)` is concentrated in degree `0` and equals `C(S,Λ)=C(S,Z_ℓ)⊗_{Z_ℓ}Λ`, the continuous functions for the `ℓ`-adic topology. For `S` infinite this is strictly larger than the module of locally constant functions `S→Λ`.
- For `K⊂G(E)` open pro-`p`, `j: [*/G(E)]→Bun_G` the open immersion and `A=j_♮c-Ind_K^{G(E)}Λ: Hom(A,A)` is concentrated in degree `0` and `Hom(A,A)(S)=Λ[K\G(E)/K]⊗_{Z_ℓ}C(S,Z_ℓ)` for `S` extremally disconnected profinite. If `Λ` is killed by a power of `ℓ` this is the module of locally constant functions `S→Λ[K\G(E)/K]`.
- For `G=1`, `Λ=Z_ℓ[√q]` and `M` a finite free `Λ`-module in degree `0`, the `W_E`-equivariant structures on `M∈D_lis(*,Λ)` are exactly the `Λ`-linear actions `W_E→GL_Λ(M)` continuous for the `ℓ`-adic topology of `M`. In particular the base change to `Λ` of the Kummer extension of `Z_ℓ` by `Z_ℓ(1)` attached to a uniformizer of `E`, on which the inertia group acts through its tame `ℓ`-adic quotient by unipotent matrices of infinite order, is an equivariant object although no open subgroup of the inertia group acts trivially on it.

### HS1.9 — Continuous Weil descent of the action

For `V∈Rep_Λ((Ĝ⋊ Q)^I)` and lisse
`A`, prove that `T_V(A)` descends from the leg space to
`Bun_G×[*/W_E^I]` and that its underlying object is
lisse. Its image is therefore in
`D_lis(Bun_G,Λ)^(BW_E^I)`, with underlying
endofunctor `T_(V|Ĝ^I)`. For compact `A`, its automorphism
anima have the relatively discrete structure above, and the Weil action
is continuous in that structure. Reduce through bounded-weight
resolutions and their Satake convergence, retaining all primes
`ℓ≠ p`.

The Drinfeld pullback is fully faithful for arbitrary solid sheaves on
every small v-stack, but its essential image need not be the whole
category over `(Div¹)^I`. The equivalence with local
systems applies only to the objects that are v-locally constant with
perfect fibres. This restriction must be visible in the descent API.

The coherent `W_E^I`-action on `T_V(A)` for lisse `A` is AutomorphicGaloisRepresentationsPartII
§AG2.6.12's `HeckeFunctor`, through the identification of HS1.2. The targets here are its
continuity for the relatively discrete condensed structure of HS1.8 and the descent API
with its restricted essential image.

The action is transported covariantly. Let `γ=(γ_i)∈W_E^I` act on `(Spd C)^I` over
`(Div¹)^I` by `g_γ`, the automorphism `γ_i∘Frob^(−deg_ar(γ_i))` in the `i`-th leg, and let
`ψ_γ: g_γ^*T_V(A)≅T_V(A)` be the descent datum of the pullback of `T_V(A)` to
`Bun_G×(Spd C)^I`, with the cocycle `ψ_(γγ′)=ψ_(γ′)∘g_(γ′)^*ψ_γ`. Then `γ` acts on the
underlying object by `ψ_γ⁻¹`, the only choice that is a homomorphism `W_E^I→Aut`; on a
section `s` of a leg structure (a section of `O(1)` with divisor the leg) this is the
pushforward `γ(s)=(g_γ)_*s`, the action HS2.18 uses to define `rec_HS`, and the torus
witness of HS4.2 is computed in this direction.

*Needs:* **AutomorphicGaloisRepresentationsPartII**, §AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”; §HS1.0, §HS1.8, §HS1.4, §HS1.5, §HS1.3; **ClassFieldTheory**, §4 Layer 9; **ReductiveGroups**, Layer 9; **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality”; **VStackSheavesAndLisseCategories**, VS1; **VStackSheavesAndLisseCategories**, VS2; **VStackSheavesAndLisseCategories**, VS4.

(Sources: [FS], Corollary IX.2.3, p. 323; Corollary IX.2.3, proof, p. 323; Corollary VII.2.8, p. 256; Proposition IX.1.1, p. 320; Proposition IV.7.3, p. 165.)

### HS1.10 — Coefficient change

For every homomorphism `Λ→Λ'` of
`ℤ_ℓ[r]`-algebras, prove that solid derived extension of
coefficients is symmetric monoidal, commutes with pullbacks and preserves
lisse objects. Put `V'=V⊗_ΛΛ'`. Give natural
isomorphisms `S'_(V')≃ S'_V⊗■_ΛΛ'`
and `T_(V')(A_(Λ'))≃ T_V(A)_(Λ')`, also for
`T̃` on sheaves over the leg base. They must commute with
monoidal constraints, finite-set maps, `Q^I`-linearity and continuous
Weil structures. For restriction of scalars `r`, also prove
`rT_(V')(B)≃ T_V(rB)`. This last comparison uses the
supplier isomorphism for relative homology and restriction of scalars.
These natural comparisons are consequences to prove from the coefficient
and Satake interfaces; they are not a separately numbered theorem in [FS].

*Needs:* §HS1.9, §HS1.1, §HS1.2, §HS1.3; **VStackSheavesAndLisseCategories**, VS2; **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality”; **VStackSheavesAndLisseCategories**, VS3.

(Sources: [FS], IX.2, p. 321; Proposition VII.3.1(ii), p. 257; Theorem IX.7.2, proof, p. 335.)


### Examples

For a split torus, the character of weight `n` pulls back along `L↦L(−nD)` and sends support in degree `d` to degree `d+n`. For the standard dual representation of `PGL₂`, the minuscule kernel is `Λ[−1](−1/2)`, while its relative-homology operator is also `Rh_*g^*A[1](1/2)`. A nontrivial finite Weil character changes the leg local system even when its geometric pullback is constant, as in HS1.1–HS1.2.

### Dependencies

*Needs:* HS0 and HS1.0; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”; **GeometricSatakeAndFusion**, GS1–GS4; **LanglandsParameterStacks**, §4.1; **VStackSheavesAndLisseCategories**, VS0–VS5; **SmoothRepresentationsOfLocalGroups**, SR.0d–SR.3; **EnhancedDerivedSheaves**, E5:abstract and E5:presentability; **ClassFieldTheory**, §4 Layer 9; **ReductiveGroups**, Layer 9.

## Layer HS2: Local shtuka spaces and period towers

Construct model shtukas over `ℚ_p`, compare them with framed modifications, and build the general-local-field level tower. Period geometry separates finite-level étaleness from the infinite-level pro-étale torsor and specifies the scope of classical points, nonemptiness and component results.

### HS2.1 — Framed integral-model shtukas over `ℚ_p`

Let `𝓖/ℤ_p` be smooth affine with connected special
fibre and reductive generic fibre `G`; it need not be reductive or
parahoric. For arbitrary `b` and a finite tuple of arbitrary bounds,
including the empty tuple, define shtukas as isomorphism classes of
`𝓖`-torsors `P` on
`S×̇Spaℤ_p`, untilts over the
`F̆_i`, Frobenius isomorphisms away from the untilts, and a
framing on `Y_([r,∞))` for some large `r` identifying
Frobenius with `bσ`. Framings agree if they agree on a larger
annulus. Bound `φ_P⁻¹:P⇢Frob_S^*P`
by the sum of the cocharacters at equal untilts. In particular, for
`GL_n` and `μ=(1^d,0^(n-d))`, the inverse extends to
an injection with locally free rank-`d` cokernel on the untilt, while
`φ_P` itself has a pole if `d>0`.

An isomorphism respects the Frobenius and large-annulus framing; it is
unique when it exists. Prove v-descent for this set-valued functor and
give its map to the product of reflex bases. Changing the framing by
`y` implements `σ`-conjugacy, giving the continuous
`J_b(ℚ_p)`-action. Retain the framing in the definition;
without it the moduli problem has automorphisms.

*Needs:* **EndoscopicTransferAndUnitaryTraceComparison**, §12.17; §HS0.5; **RelativeFarguesFontaine**, §§7.0–7.7; **BunGAndNewtonStrata**, Layer 0; `WittVector.Isocrystal`; `TauCeti.AffineGroupSchemeCat`; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”; **RelativeFarguesFontaine**, §§0.18–0.20; **RelativeFarguesFontaine**, §§4.6–4.13; **RelativeFarguesFontaine**, §§1.1–1.3.

(Sources: [SW], Definition 23.1.1, p. 216; Definition 23.1.1, p. 217; Remark 23.1.3, p. 217; sentence after Theorem 23.1.4, p. 217; Proposition 19.5.3, p. 180; proof of Proposition 23.4.2, p. 222.)

Provide the following API.

- A point of `Sht_{𝒢,b,μ•}` over affinoid `S ∈ Perf_k`: a `𝒢`-torsor `P` on `S ×̇ Spa Z_p`, untilts `S_i♯` of `S` over `F̆_i`, an isomorphism `φ_P : Frob_S^*P ≅ P` over the complement of `⋃ S_i♯`, meromorphic along `⋃ S_i♯` and such that the position of `P` relative to `Frob_S^*P` (the type of `φ_P⁻¹ : P ⇢ Frob_S^*P`) at `S_i♯` is bounded by `Σ_{j : S_j♯ = S_i♯} μ_j` at all geometric rank-one points, and the germ at infinity `ι` of isomorphisms `ι_r : P|_{Y_[r,∞)(S)} ≅ G × Y_[r,∞)(S)` carrying `φ_P` to `b × Frob_S`.
- The structure map `Sht_{𝒢,b,μ•} → Spd F̆_1 ×_{Spd k} ⋯ ×_{Spd k} Spd F̆_m` sending a datum to its untilts.
- The isomorphism `φ_P` from `Frob_S^*P` to `P` over `(S ×̇ Spa Z_p) ∖ ⋃ S_i♯`. It need not extend over the legs: at a geometric rank-one point it extends to an isomorphism across `S_i♯` exactly when the position of `P` relative to `Frob_S^*P` there is trivial, and for `𝒢 = GL_n`, `μ = (1^d, 0^{n−d})` with `d ≥ 1` it has a simple pole along `S♯`, while `φ_P⁻¹` extends to an injection `P ↪ Frob_S^*P`.
- Two data over `S` with the same untilts are equal in `Sht_{𝒢,b,μ•}(S)` if and only if there is an isomorphism of `𝒢`-torsors `P ≅ P′` compatible with `φ_P`, `φ_{P′}` and with `ι`, `ι′` on `Y_[r,∞)(S)` for `r` large; such an isomorphism is unique.
- `Sht_{𝒢,b,μ•}` is a v-sheaf on `Perf_k` (Scholze–Weinstein, after Theorem 23.1.4, from Proposition 19.5.3). That it is a locally spatial diamond (Theorem 23.1.4 of the source) is not part of the definition; it is proved through the period map.
- The framing `ι_r` extends uniquely to a `φ`-equivariant isomorphism `P ≅ G × Y` over `Y_(0,∞)(S) ∖ ⋃_{i, n ≥ 0} φ^{−n}(S_i♯)`, meromorphic along the divisors `φ^{−n}(S_i♯)`; with no legs it is an isomorphism over all of `Y_(0,∞)(S)` (Scholze–Weinstein, proofs of 23.2.1 and 23.4.2).
- For `y ∈ G(L)`, `(P,(S_i♯),φ_P,ι) ↦ (P,(S_i♯),φ_P,(y × id) ∘ ι)` is an isomorphism `c_y : Sht_{𝒢,b,μ•} ≅ Sht_{𝒢,y b σ(y)⁻¹,μ•}` over the leg base, with `c_1 = id` and `c_z ∘ c_y = c_{zy}`.
- `J_b(Q_p) = {y ∈ G(L) : y b σ(y)⁻¹ = b}` acts on `Sht_{𝒢,b,μ•}` over the leg base by `y ↦ c_y`.
- Restriction to `S ×̇ Spa Q_p`, `(P,(S_i♯),φ_P,ι) ↦ (P|_{S ×̇ Spa Q_p},(S_i♯),φ_P,ι)`, is a map `π_GM : Sht_{𝒢,b,μ•} → Gr^tw_{G,∏ Spd F̆_i,≤μ•}` to the twisted Grassmannian of HS0.5; it commutes with `c_y`.
- Over the locus `S_i♯ = S_j♯ (i ≠ j)` a datum is, by the definition of the bound, a datum with `m − 1` legs in which the `i`-th and `j`-th legs are replaced by one leg, after base change of the leg base to this locus. The locus is `Spd(F̆_i ⊗_L F̆_j)`, a finite disjoint union of spaces `Spd F′` with `F′` a composite of `F̆_i` and of a conjugate of `F̆_j` over `L`. On the component where `F′` is the composite `F̆_iF̆_j` inside the fixed algebraic closure, the common leg is bounded by the sum `μ_i + μ_j` of the dominant representatives; on the component of another conjugate, `μ_j` is replaced in this sum by the corresponding Galois conjugate class (the transport of cocharacters through their untilt embeddings in HS0.2).
- For `m = 0: Sht_{𝒢,b,∅} = ∅` unless `[b] = 1`, and `Sht_{𝒢,1,∅} ≅ G(Q_p)/𝒢(Z_p) × Spd k` (Scholze–Weinstein, Proposition 23.2.1).

**Checks.**

- For `m = 0` and `b = 1: Sht_{𝒢,1,∅} ≅ G(Q_p)/𝒢(Z_p) × Spd k`, the constant sheaf on a discrete set; for `𝒢 = GL_n` this set is the set of `Z_p`-lattices in `Q_p^n` and for `𝒢 = G_m` it is `Q_p^×/Z_p^× ≅ Z`.
- For `m = 0`, `𝒢 = G_m` and `b = p: Sht_{G_m,p,∅} = ∅`.
- For `𝒢 = G_m`, one leg with `μ(z) = z^d (d ∈ Z)` and `b ∈ L^×: Sht_{G_m,b,μ}` is empty unless `v_p(b) = −d`; if `v_p(b) = −d`, the period map `Sht_{G_m,b,μ} → Gr_{G_m,Spd Q̆_p,≤μ} = Spd Q̆_p` is surjective and each of its geometric fibres is `Q_p^×/Z_p^× ≅ Z`. For `d = 1: b = p⁻¹` gives a non-empty space and `b = p` the empty one.
- Applying **EndoscopicTransferAndUnitaryTraceComparison**, §12.17, for `𝒢 = GL_2`, `μ = (1,0)` and `b` the matrix with rows `(0,1)`, `(p⁻¹,0)` (basic, `κ(b) = v_p(det b) = −1`): `Sht_{GL_2,b,μ}` is isomorphic over `Spd Q̆_p` to the diamond of the generic fibre of the Rapoport–Zink space of the one-dimensional formal group of height `2` over `k` (Scholze–Weinstein, Theorem 24.2.5), that is, of a disjoint union indexed by `Z` of open unit discs over `Q̆_p`; its period map to `Gr_{GL_2,Spd Q̆_p,≤μ} = (P¹_{Q̆_p})^◇` is surjective with geometric fibres `GL_2(Q_p)/GL_2(Z_p)`.
- For `𝒢 = G_m`, two legs with `μ_1(z) = z`, `μ_2(z) = z⁻¹` and `b = 1`: the restriction of `Sht_{G_m,1,(μ_1,μ_2)}` to the diagonal `Spd Q̆_p → Spd Q̆_p ×_{Spd k} Spd Q̆_p` is `Q_p^×/Z_p^× × Spd Q̆_p`; the bound at the coincident leg is `μ_1 + μ_2 = 0`, so `φ_P` extends to an isomorphism across the leg and the no-leg computation applies.
- For `𝒢 = GL_2`, `μ = (2,0)` and `b = p⁻¹·1_2: Sht_{GL_2,b,μ}` is non-empty, and the fibre of its period map over each geometric point of the closed stratum `Gr_{GL_2,(1,1)} ⊂ Gr_{GL_2,Spd Q̆_p,≤(2,0)}` is `GL_2(Q_p)/GL_2(Z_p)`. The target `Gr_{GL_2,≤(2,0)}` is the union of the `2`-dimensional cell `Gr_{(2,0)}` and the point `Gr_{(1,1)}`; it is not the diamond of a flag variety of `GL_2` (a point or `P¹`).
- For `𝒢 = G_m`, one leg, `μ(z) = z` and `b = p⁻¹`: for every point `(P, S♯, φ_P, ι)` the framing identifies `P|_{Y_(0,∞)(S)}` with the ideal sheaf of the divisor `⋃_{n≥0} φ^{−n}(S♯)` in `O_{Y_(0,∞)(S)}`, with `φ_P` induced by `p⁻¹·Frob_S`; so `φ_P⁻¹` is an inclusion `P ↪ Frob_S^*P` with cokernel `O_{S♯}`, and `φ_P` has a simple pole along `S♯`. The functor defined with `inv(Frob_S^*P, P, φ_P) ≤ μ` in place of `inv(P, Frob_S^*P, φ_P⁻¹) ≤ μ` is `Sht_{G_m,b,μ⁻¹}`, which is empty for `b = p⁻¹` and non-empty for `b = p`.

### HS2.2 — Framed modifications between two bundles

For arbitrary `b,b'∈ B(G)`, define
`Mod^I_(b,b',≤μ_•)` as the 2-fibre of the bounded
Hecke stack at the two fixed bundles, over
`D_I=∏_iDiv¹_(F_i)`. Its points are bounded meromorphic
isomorphisms `𝓔_b⇢𝓔_(b')`, with
no automorphisms. The full groups `G̃_b` and
`G̃_(b')` act by
`(g,g')α=g'α g⁻¹`. Their quotient is the part of
the Hecke stack between the two Newton strata. Prove locally spatial
representability over `D_I` and after pullback to
`∏_iSpd F̆_i`. Inversion exchanges the bundles
and inverts the bounds; composition is invariant under the intermediate
automorphism group and equivariant for the outside groups.

For `b=1`, quotienting the source action by `K⊂ G(E)`
gives the modification space used in the cohomology comparison. Over
`ℚ_p` with one leg, its reflex-base pullback is the
infinite-level shtuka space. The general two-bundle construction and
quotient description are consequences to prove from the global stack
and the full automorphism supplier, rather than definitions quoted
from a source treating only the trivial source bundle.

*Needs:* §HS0.3, §HS0.4, §HS0.6; **VStackSheavesAndLisseCategories**, §VS4.0; **BunGAndNewtonStrata**, Layer 0; **DiamondsAndVStacks**, D5; **BunGAndNewtonStrata**, §§3.10–3.11 and 3.18.

(Sources: [FS], III.3, p. 97; proof of Proposition IX.3.2, p. 326; proof of Theorem IX.3.1, p. 324; proof of IX.7.2, p. 336; [SW], §23.3, p. 219.)

Provide the following API.

- An `S`-point of `Mod^I_{b,b′,≤μ•}`: legs `D_i ∈ Div¹_{F_i}(S) (i ∈ I)` and an isomorphism `α : E_b|_{X_S ∖ ⋃D_i} ≅ E_b′|_{X_S ∖ ⋃D_i}` of `G`-bundles, meromorphic along `⋃D_i` and bounded at `D_i` by `Σ_{j : D_j = D_i} μ_j` at all geometric points of `S`.
- The map `Mod^I_{b,b′,≤μ•} → D_I`, `((D_i), α) ↦ (D_i)`.
- `Mod^I_{b,b′,≤μ•}` is the `2`-fibre product `Spd k ×_{x_b, Bun_G, p_1} Hck^I_{G,≤μ•} ×_{p_2, Bun_G, x_b′} Spd k`: a map `T → Mod^I_{b,b′,≤μ•}` is the same as a point `(E_1, E_2, (D_i), α)` of `Hck^I_{G,≤μ•}(T)` with isomorphisms `E_b ≅ E_1` and `E_2 ≅ E_b′`.
- `g ∈ G̃_b(S) = Aut(E_b|_{X_S})` acts by `α ↦ α ∘ g⁻¹`; this is a left action over `D_I`.
- `g′ ∈ G̃_b′(S)` acts by `α ↦ g′ ∘ α`; it commutes with the source action.
- `[Mod^I_{b,b′,≤μ•}/(G̃_b × G̃_b′)] ≅ Bun_G^b ×_{Bun_G, p_1} Hck^I_{G,≤μ•} ×_{p_2, Bun_G} Bun_G^{b′}`.
- `Mod^I_{b,b′,≤μ•} → D_I` is representable in locally spatial diamonds.
- `α ↦ α⁻¹` is an isomorphism `Mod^I_{b,b′,≤μ•} ≅ Mod^I_{b′,b,≤μ•⁻¹}` over `D_I`; it is an involution and intertwines the action of `(g, g′)` with that of `(g′, g)`.
- For disjoint `I`, `I′: (α, α′) ↦ α′ ∘ α` is a map `Mod^I_{b,b′,≤μ•} × Mod^{I′}_{b′,b″,≤μ′•} → Mod^{I⊔I′}_{b,b″,≤(μ•,μ′•)}`; it is associative, and composition with the point `id ∈ Mod^∅_{b,b}` is the identity.
- A homomorphism `f : G → H` with `f(μ•) ≤ μ^H•` induces `Mod^I_{b,b′,≤μ•} → Mod^I_{f(b),f(b′),≤μ^H•}`, `α ↦ f_*α`, equivariant along `G̃_b → H̃_{f(b)}` and `G̃_b′ → H̃_{f(b′)}` (HS0.6).
- `Mod^∅_{b,b} = G̃_b`, a bitorsor under `G̃_b`; `Mod^∅_{b,b′} = ∅` for `b ≠ b′`.
- For `E = Q_p` and one leg with reflex field `F: Mod_{1,b,≤μ} ×_{Div¹_F} Spd F̆` is the sheaf of pairs (`S♯`, `α : E_1 ⇢ E_b` bounded by `μ`), which is `Sht_{G,b,μ,∞}`, with `G̃_1 = G(Q_p)` and `J_b(Q_p)` acting (Scholze–Weinstein, p. 219).

**Checks.**

- For `I = ∅: Mod^∅_{b,b} = G̃_b` with `(g, g′)` acting by `h ↦ g′hg⁻¹`, and `Mod^∅_{b,b′} = ∅` for `b ≠ b′` in `B(G)`. For `G = GL_2` and `E_b = O ⊕ O(1): Mod^∅_{b,b}(S)` is the set of triples `(a, d, u)` with `a, d ∈ E^×(S)` and `u ∈ H⁰(X_S, O(1))`, strictly larger than `E^× × E^×(S) = G_b(E)(S)`.
- For `G = G_m`, one leg and `μ(z) = z^d`: with `E_b = O(−v(b))`, `Mod_{b,b′,μ}` is empty unless `v(b) − v(b′) = d`, and when `v(b) − v(b′) = d` it is a torsor over `Div¹` under `E^× = G̃_b` acting on the source and equally under `E^× = G̃_b′` acting on the target (`c ∈ E^×` multiplies `α` by `c⁻¹` through the first action and by `c` through the second), an `S`-point being a leg `D` with an isomorphism `E_b(dD) ≅ E_b′`. For `b = π`, `b′ = 1`, `d = 1` it is non-empty; for `b = 1`, `b′ = π`, `d = 1` it is empty.
- For `G = G_m` and `μ(z) = z: Mod_{1,1,μ} = ∅`, whereas the fibre of `p_1 : Hck_{G_m,μ} → Bun_{G_m}` over `E_1` alone, with the target bundle not fixed, is `Gr_{G_m,Div¹,μ} ≅ Div¹`.
- For `E = Q_p`, `G = G_m`, `μ(z) = z` and `b = p⁻¹: Mod_{1,b,μ} ×_{Div¹} Spd Q̆_p` is the sheaf of pairs (`S♯`, `α : O ⇢ O(1)` of type `μ` at `S♯`), a `Q_p^×`-torsor over `Spd Q̆_p`, equal to `Sht_{G_m,p⁻¹,μ,∞}`; its quotient by `Z_p^×` has geometric fibres `Q_p^×/Z_p^× ≅ Z`.
- Inversion identifies `Mod_{b,1,≤μ}` with `Mod_{1,b,≤μ⁻¹}`; for `G = GL_2` and `μ = (1,0)` one has `μ⁻¹ = (0,−1)`, and for `G = G_m`, `μ(z) = z: Mod_{π,1,μ} ≅ Mod_{1,π,μ⁻¹}`, both non-empty, while `Mod_{1,π,μ} = ∅`.

### HS2.3 — Frobenius-equivariant integral torsors and lattice extension

Work over `ℚ_p`, with `𝓖` smooth affine with
connected fibres and reductive generic fibre, and a positive rational
radius `r`. Establish the equivalence between pro-étale
`𝓖(ℤ_p)`-torsors on `S` and
`φ⁻¹`-equivariant `𝓖`-torsors on
`Y_([0,r])(S)={|p|^r≤|[ϖ]|}`. For an equivariant generic
`G`-torsor `P_η` on `Y_((0,r])`, define
`Latt(P_η)` as integral equivariant extensions with a
specified identification on that punctured annulus.

Prove that this functor is a perfectoid space étale over `S`, with
image the open locus `S^a` on which **both** `ν` and `κ`
vanish. Over it the generic torsor corresponds to a pro-étale
`G(ℚ_p)`-torsor `𝓟_η`, and
`Latt(P_η)=𝓟_η/𝓖(ℤ_p)`.
It is surjective over `S^a` and locally has fibre
`G(ℚ_p)/𝓖(ℤ_p)`, without requiring a
global section. For `GL_n`, this is the usual functor of
`ℤ_p`-lattices in the associated `ℚ_p`-local
system, and the zero Newton polygon suffices. For general `G`,
zero Newton point alone does not characterize the admissible locus.

*Needs:* **BunGAndNewtonStrata**, Layer 1; **DiamondsAndVStacks**, D3; **VectorBundlesAndIsocrystals**, Layer 6, “The integral boundary and group torsors”; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23; **BunGAndNewtonStrata**, Layer 0.

(Sources: [SW], Theorem 22.6.2, p. 214; Proposition 22.6.1, p. 213; §22.6, p. 213; Corollary 22.3.3, p. 209; Theorem 22.5.2, p. 212; proof of Theorem 22.6.2, p. 214.)

Provide the following API.

- For `S′ → S`, `Latt(P_η)(S′)` is the set of isomorphism classes of pairs `(P′, j)` with `P′` a `φ⁻¹`-equivariant `𝒢`-torsor on `Y_[0,r](S′)` and `j` a `φ⁻¹`-equivariant isomorphism of `P′|_{Y_(0,r](S′)}` with the pullback of `P_η`; such pairs have no non-trivial automorphisms.
- The structure map `Latt(P_η) → S` is étale, with image the admissible locus `S^a`.
- `S^a = {s ∈ S : ν_{P_η}(s) = 0 and κ_{P_η}(s) = 0}` is open in `S` and is the locus where the `G`-torsor on `X_FF`,`S` attached to `P_η` is trivial at geometric points.
- `ℙ ↦ ℙ ×^{𝒢(Z_p)} (𝒢 ×_{Spa Z_p} Y_[0,r](S))` is an equivalence from pro-étale `𝒢(Z_p)`-torsors on `S` to `φ⁻¹`-equivariant `𝒢`-torsors on `Y_[0,r](S)`; restriction to `Y_(0,r](S)` corresponds to `ℙ ↦ ℙ ×^{𝒢(Z_p)} G(Q_p)`.
- Over `S^a` there is a pro-étale `G(Q_p)`-torsor `ℙ_η`, the sheaf of trivialisations of the fibre functor of `P_η`, with `P_η = ℙ_η ×^{G(Q_p)} (G × Y_(0,r](S^a))`.
- `Latt(P_η) ≅ ℙ_η/𝒢(Z_p) = ℙ_η ×^{G(Q_p)} (G(Q_p)/𝒢(Z_p))` over `S^a`: a point over `S′` is a pro-étale `𝒢(Z_p)`-torsor `ℙ` with an identification `ℙ ×^{𝒢(Z_p)} G(Q_p) = ℙ_η|_{S′}`.
- For `T → S: Latt(P_η|_T) = Latt(P_η) ×_S T` and `T^a` is the preimage of `S^a`; this is compatible with composition of base changes.
- A homomorphism `f : 𝒢 → ℋ` of such group schemes induces `Latt(P_η) → Latt(f_*P_η)`, given on coset bundles by `G(Q_p)/𝒢(Z_p) → H(Q_p)/ℋ(Z_p)`; for two models `𝒢′ → 𝒢` of the same `G` it is the projection `ℙ_η/𝒢′(Z_p) → ℙ_η/𝒢(Z_p)`.
- For `𝒢 = GL_n`, `Latt(P_η)` is the functor `Latt(E_η)` of Corollary 22.3.3 for the associated `φ⁻¹`-module `E_η`: it parametrises `Z_p`-lattices `𝕃 ⊂ 𝕃_η`, and `S^a` is the locus where the Newton polygon of `E_η` is identically `0`.
- For `P_η = G × Y_(0,r](S)` with its standard `φ⁻¹`-structure: `S^a = S`, `ℙ_η = G(Q_p) × S` and `Latt(P_η) = G(Q_p)/𝒢(Z_p) × S`.
- `Latt(P_η)` is unchanged when `r` is replaced by a smaller `r′` and `P_η` by its restriction, and does not depend on the pseudo-uniformizer `ϖ`.

**Checks.**

- For `P_η = G × Y_(0,r](S)` with its standard `φ⁻¹`-structure: `Latt(P_η) ≅ G(Q_p)/𝒢(Z_p) × S`. For `𝒢 = GL_n` the coset `g·GL_n(Z_p)` is the `φ⁻¹`-module `g·O^n_{Y_[0,r]} ⊂ O^n_{Y_(0,r]}`; for `𝒢 = G_m`, `Latt(P_η) = ⊔_{m∈Z} S`, the `m`-th copy being the extension `p^m·O_{Y_[0,r]}`.
- For `𝒢 = G_m`, `S` non-empty and `P_η` the `φ⁻¹`-equivariant line bundle on `Y_(0,r](S)` corresponding to `O_{X_FF,S}(d)` with `d ≠ 0: Latt(P_η) = ∅`, although the underlying line bundle on `Y_(0,r](S)` extends to a line bundle on `Y_[0,r](S)`.
- Let `𝒯` be the norm-one torus of `Z_{p²}/Z_p`, `T` its generic fibre and `b ∈ T(L)` a representative of the non-trivial element of `B(T) = X_*(T)_Γ = Z/2`. For `S` non-empty and `P_η` the restriction to `Y_(0,r](S)` of the pullback of `E_b: ν_{P_η} ≡ 0`, because `(X_*(T) ⊗ Q)^Γ = 0`, but `κ_{P_η} ≡ κ(b) ≠ 0`, so `S^a = ∅` and `Latt(P_η) = ∅`.
- For `𝒢 = GL_n` and `E_η = 𝕃_η ⊗_{Q_p} O_{Y_(0,r](S)}` with `𝕃_η` a pro-étale `Q_p`-local system of rank `n` on `S: Latt(E_η)(S′)` is the set of pro-étale `Z_p`-lattices `𝕃 ⊂ 𝕃_η|_{S′}`, the lattice `𝕃` corresponding to `𝕃 ⊗_{Z_p} O_{Y_[0,r](S′)}`.
- For `G = GL_2`, `𝒢 = GL_2` and `𝒢′` the Iwahori group scheme with `𝒢′(Z_p)` the matrices that are upper triangular modulo `p` (smooth with connected fibres), and `P_η` trivial: `Latt_{𝒢′}(P_η) → Latt_𝒢(P_η)` is `GL_2(Q_p)/𝒢′(Z_p) × S → GL_2(Q_p)/GL_2(Z_p) × S`, finite étale of degree `p + 1`.

### HS2.4 — One-leg identification with bundle modifications

For `E=ℚ_p`, identify a framed model shtuka with a quadruple
`(S^♯,𝓔,α,𝓟)`: the untilt is over
`F̆`, `𝓔` is geometrically trivial on the curve,
`α:𝓔⇢𝓔_b` has bound `μ`,
and `𝓟` is a `𝓖(ℤ_p)`-lattice in its
torsor of trivializations. Obtain the first bundle from a small annulus,
the framed `𝓔_b` from a large annulus, and glue the
modification between them. The lattice-extension equivalence recovers
the integral data.

Thus the model shtuka space is the quotient of
`Mod_(1,b,≤μ)×_(Div¹_F) Spd F̆` by `𝓖(ℤ_p)`; the map from
this infinite-level space is a pro-étale torsor. Only the subgroup of
rational points of the model is relevant. Inverting the modification
identifies the infinite-level space with
`Mod_(b,1,≤μ⁻¹)` over the same base. Keep this
inversion in comparisons with sources whose tower is oriented in the
other direction. In our convention the one-leg nonempty datum has
`[b]∈ B(G,μ⁻¹)`.

*Needs:* §HS2.2, §HS2.3, §HS2.1; **RelativeFarguesFontaine**, §§7.0–7.7; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23.

(Sources: [SW], Proposition 23.3.1, p. 218; proof of Proposition 23.3.1, p. 218; §23.3, p. 219; Definition 24.1.1, p. 225; [FS], proof of Theorem IX.3.1, p. 324; IX.3, p. 324.)

### HS2.5 — The one-leg period map

Over `ℚ_p`, complete the first bundle of a one-leg shtuka
along the untilt and use `α` to trivialize it after inverting
`ξ`. This defines the Grothendieck–Messing map to
`Gr_(G,Spd F̆,≤μ)`. Its admissible
open subfunctor consists of the points whose modified bundle is
geometrically trivial. Prove that the period map is étale with exactly
this image; its fibre is the sheaf of
`𝓖(ℤ_p)`-lattices in the generic trivialization
torsor. The bounded Grassmannian is spatial, so these spaces are locally
spatial diamonds. The same description holds for every compact open
`K⊂ G(ℚ_p)`.

The infinite-level map is a pro-étale, hence quasi-pro-étale,
`G(ℚ_p)`-torsor over the admissible locus. If that locus is
nonempty and `dim G>0`, it is not étale, since the group is not
discrete. Empty loci are excluded from this last assertion.

*Needs:* §HS2.4, §HS2.3; **DiamondsAndVStacks**, D3; **DiamondsAndVStacks**, D5; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”.

(Sources: [SW], Proposition 23.3.3, p. 220; Remark 23.3.4, p. 220; proof of Proposition 23.3.3, p. 220; §23.4, p. 221.)

### HS2.6 — Level towers, transitions and continuous group actions

From the pro-étale trivialization torsor `𝓟_η`, define
`Sht_K=𝓟_η/K` for every compact open `K`.
Its separated étale period map has the admissible locus as image. For
`K'⊂ K`, the transition is finite étale and surjective of degree
`[K:K']`, and is a `K/K'`-torsor if `K'` is normal. The
inverse limit over all levels, or over a neighbourhood basis of pro-`p`
levels, is `𝓟_η`.

The right torsor action is `α· g=α g`; its left
version `g·α=α g⁻¹` carries level `K` to
`gKg⁻¹`. The commuting target action is
`j·α=jα`. Express both as actions of locally
profinite group v-sheaves. Extension of structure group gives maps of
towers whenever `f(K)⊂ K_H`, compatible with composition.
Apply the quotient, transition and limit theory also to multi-leg
trivialization torsors and to framed two-bundle spaces, using compact
open subgroups of either source or target `J`-group. Prove the
degree and limit statements for those spaces as well.

*Needs:* §HS2.5, §HS2.2; **DiamondsAndVStacks**, D3; **DiamondsAndVStacks**, D5; **ReductiveGroupsPartII**, RG2.0.

(Sources: [SW], §23.3, p. 219; after Corollary 23.5.3, p. 224; [GLX], §3.4, pp. 20–21; [FS], IX.3, p. 325.)

Provide the following API.

- For a compact open `K ⊂ G(Q_p): Sht_{G,b,μ,K} = ℙ_η/K`; an `S`-point is a `K`-lattice `ℙ` in `ℙ_η|_S`, i.e. a pro-étale `K`-torsor `ℙ` with an identification `ℙ ×^K G(Q_p) = ℙ_η|_S`.
- `π_K : Sht_{G,b,μ,K} → Gr_{G,Spd F̆,≤μ}` is separated étale with image the admissible locus; pro-étale locally on the admissible locus it is the projection from the product with the discrete set `G(Q_p)/K`.
- `Sht_{G,b,μ,𝒢(Z_p)} = Sht_{𝒢,b,μ}`, the moduli space of HS2.1; it depends on `𝒢` only through `𝒢(Z_p)`.
- For `K′ ⊂ K: t_{K′,K} : Sht_{G,b,μ,K′} → Sht_{G,b,μ,K}`, `ℙ ↦ ℙ ×^{K′} K`, is finite étale surjective of degree `[K : K′]`; `t_{K,K} = id`, `t_{K′,K} ∘ t_{K″,K′} = t_{K″,K}`, and `π_K ∘ t_{K′,K} = π_{K′}`.
- If `K′` is normal in `K`, then `K/K′` acts on `Sht_{G,b,μ,K′}` over `Sht_{G,b,μ,K}` and `t_{K′,K}` is a `K/K′`-torsor.
- `Sht_{G,b,μ,∞} = ℙ_η` with the maps `Sht_{G,b,μ,∞} → Sht_{G,b,μ,K}` is the limit of the tower in v-sheaves: a compatible family of maps `T → Sht_{G,b,μ,K}` is a unique map `T → ℙ_η`. Each `Sht_{G,b,μ,∞} → Sht_{G,b,μ,K}` is a `K`-torsor, so `Sht_{G,b,μ,K} = Sht_{G,b,μ,∞}/K`.
- `Sht_{G,b,μ,∞}(S)` is the set of pairs `(S♯, α)` with `S♯` an untilt of `S` over `F̆` and `α : E_1 ⇢ E_b` a modification at `S♯` bounded by `μ`.
- If `𝒦` is a set of compact open subgroups forming a neighbourhood basis of `1` in `G(Q_p)`, then `lim_{K∈𝒦} Sht_{G,b,μ,K} = Sht_{G,b,μ,∞}`; the compact open pro-`p` subgroups form such a set.
- `g ∈ G(Q_p)` induces isomorphisms `Sht_{G,b,μ,K} ≅ Sht_{G,b,μ,gKg⁻¹}`, compatible with transition maps and with composition in `G(Q_p)`; on the limit this is the action of `G(Q_p)` on `ℙ_η`.
- `J_b(Q_p)` acts on every `Sht_{G,b,μ,K}` and on `Sht_{G,b,μ,∞}`, compatibly with transition maps and commuting with the action of `G(Q_p)`.
- For `f : G → H` with `f(K) ⊂ K_H`: a map `Sht_{G,b,μ,K} → Sht_{H,f(b),f∘μ,K_H}`, compatible with transition maps on both sides and with composition of homomorphisms.

**Checks.**

- For no legs and `b = 1` (the case `m = 0` of the no-leg construction in HS2.1, where the twisted Grassmannian is `Spd k` and the torsor is `G(Q_p) × Spd k`): `Sht_{G,1,∅,K} = G(Q_p)/K × Spd k`, the transition map for `K′ ⊂ K` is induced by `gK′ ↦ gK`, and `lim_K Sht_{G,1,∅,K} = G(Q_p) × Spd k`, whose `S`-points are the continuous maps `|S| → G(Q_p)`, not only the locally constant ones.
- For `G = G_m`, `μ(z) = z^d`, `v_p(b) = −d`, `K_0 = Z_p^×` and `K_n = 1 + p^n Z_p (n ≥ 1)`: each geometric fibre of `Sht_{G_m,b,μ,K_n}` over `Spd Q̆_p` is `Q_p^×/K_n ≅ Z × (Z/p^n)^×`, and `Sht_{G_m,b,μ,K_n} → Sht_{G_m,b,μ,K_0}` is a `(Z/p^n)^×`-torsor, of degree `(p−1)p^{n−1}`.
- For `G = GL_2`, `K = GL_2(Z_p)` and `K′ ⊂ K` the subgroup of matrices that are upper triangular modulo `p: Sht_{K′} → Sht_K` is finite étale of degree `p + 1 = |P¹(F_p)|` and `K′` is not normal in `K`, so no group `K/K′` acts; for `K″ = ker(GL_2(Z_p) → GL_2(F_p))` the map `Sht_{K″} → Sht_K` is a `GL_2(F_p)`-torsor of degree `(p² − 1)(p² − p)`.
- For `K = 𝒢(Z_p): Sht_{G,b,μ,𝒢(Z_p)} = Sht_{𝒢,b,μ}`. If `𝒢` and `𝒢′` are two smooth models of `G` with connected special fibres and `𝒢(Z_p) = 𝒢′(Z_p)`, then `Sht_{𝒢,b,μ} = Sht_{𝒢′,b,μ}`.
- For `g ∈ G(Q_p)` the isomorphism `Sht_K ≅ Sht_{gKg⁻¹}` is, on the no-leg tower with `b = 1` of the no-leg construction in HS2.1 (points `hK`, `h ∈ G(Q_p)`), the map `hK ↦ hg⁻¹·(gKg⁻¹)`; for `g ∈ K` it is the identity of `Sht_K`, and for `g` normalising `K` it is the right translation `hK ↦ hg⁻¹K`.

### HS2.7 — Multi-leg period maps and representability

For model shtukas over `ℚ_p`, restriction to the generic
period domain gives an étale map to the twisted Grassmannian. Its image
is the open locus where the bundle descending from a small annulus is
geometrically trivial. The model space, every `K`-level, and their
infinite-level torsor are locally spatial diamonds; the period target
is proper and spatial over the product of reflex bases. The level
structure map itself need be neither proper nor quasicompact: empty
legs and `b=1` give `G(ℚ_p)/K×Spdk`.

The infinite-level tower maps to the reflex-base pullback of
`Mod^I_(1,b,≤μ_•)`. Prove it is an equivariant
isomorphism on the locus with no nontrivial Frobenius translates between
distinct legs. Equal untilts are allowed there. At a nontrivial
Frobenius collision, the shtuka retains intermediate modifications;
its image is their composition, and the ordinary bounded Hecke fibre
alone does not describe the source. No global multi-leg identification
with that fibre is asserted.

*Needs:* §HS0.5, §HS2.3, §HS2.6, §HS2.1, §HS2.2, §HS2.4; **DiamondsAndVStacks**, D5.

(Sources: [SW], Corollary 23.5.3, p. 224; Theorem 23.1.4, p. 217; Proposition 23.5.2, p. 223; after Corollary 23.5.3, p. 224; §23.4, p. 221; [FS], proof of Proposition IX.3.2, p. 326.)

### HS2.8 — Empty legs and basic duality

Over `ℚ_p`, prove that the no-leg model space is empty unless
`b` represents the trivial class, and for `b=1` is the constant
perfectoid space `G(ℚ_p)/𝓖(ℤ_p)` over
`Spdk`. For a basic one-leg datum, put
`Ǧ=J_b`, `b̌=b⁻¹` under the inner-form identification
over `ℚ̆_p`, and `μ̌=μ⁻¹`.
Construct an infinite-level isomorphism to the tower of this dual datum,
over the same reflex base, exchanging the roles of
`G(ℚ_p)` and `J_b(ℚ_p)`. Prove that applying
duality twice is the identity. Basicness is essential: otherwise
`J_b` is a form of a proper Levi, so this dual datum is not defined.

*Needs:* §HS2.6, §HS2.1, §HS2.3, §HS2.2; **BunGAndNewtonStrata**, Layer 0.

(Sources: [SW], Proposition 23.2.1, p. 217; proof of Proposition 23.2.1, p. 218; Corollary 23.3.2, p. 219; proof of Corollary 23.3.2, p. 219.)

### HS2.9 — Towers for a general local field

For general `E`, define the twisted period functor on
`Y_S=S×̇Spa 𝓞_E ∖ V(π[ϖ])`, with `q`-Frobenius, arbitrary legs and
bounds, and a large-annulus framing to `b`. The position bound again
uses the inverse Frobenius modification. Prove proper spatial
representability over `∏_iSpd F̆_i`, and the
ordinary Grassmannian identification for one leg. On a sufficiently
small annulus the torsor descends to a bundle on `X_S`; its
geometrically trivial locus is open and carries a pro-étale
`G(E)`-torsor of trivializations.

Define `Sht_((G,b,μ_•),K)` as the quotient by
`K` and prove the locally spatial, étale-period, finite-level and
limit assertions, with commuting continuous `G(E)` and `J_b(E)`
actions. At `E=ℚ_p` and `K=𝓖(ℤ_p)`
recover the integral-model functor. This spells out the construction
invoked for general fields in [FS], IX.3; it includes both
characteristics and imposes neither basicness nor minuscule bounds.
For `𝔾_m`, one leg of type `1` is nonempty precisely
at `v_π(b)=-1`.

For finite `E/ℚ_p`, one leg, minuscule `μ` and compact open `K`, the tower
`Sht_((G,b,μ),K)` with its `G(E)`- and `J_b(E)`-actions, Weil descent datum and étale
period map is AutomorphicGaloisRepresentationsPartII §AG2.6.14's `localShimuraTower`. The
direction adapter is the orientation of `HeckeFunctor`, which is that of HS1.2: the
modification `α:𝓔_1⇢𝓔_b` here has the trivial bundle as source `p₁` and `𝓔_b` as target
`p₂`, with first-lattice type `μ`, so the same `μ` labels both towers and the supplier's
`μ`-admissible classes are the classes `[b]∈B(G,μ⁻¹)` in the conventions above; no
inversion of `μ` or of `α` is applied. The targets here are arbitrary legs, non-minuscule
bounds, local fields of either characteristic, and the integral-model level, as
extensions on that carrier.

*Needs:* §HS2.7, §HS2.6, §HS0.5, §HS2.3; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.14, “Minuscule local Shimura spaces and their Hecke realization”; **RelativeFarguesFontaine**, §§7.0–7.7; **RelativeFarguesFontaine**, Layers 0–1; **RelativeFarguesFontaine**, §§0.18–0.20; **RelativeFarguesFontaine**, §§1.1–1.3; **RelativeFarguesFontaine**, §§4.6–4.13; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23; **DiamondsAndVStacks**, D5; **VectorBundlesAndIsocrystals**, Layer 5, “Basic section sheaves, Lubin–Tate geometry and projectivization”.

(Sources: [FS], IX.3, after the proof of Theorem IX.3.1, pp. 325–326; IX.3, proof of Proposition IX.3.2, p. 326; [SW], Definition 23.5.1, p. 223; Corollary 23.5.3 and the paragraph after it, p. 224; Definition 11.1.2, pp. 90–91.)

Provide the following API.

- For `(E, G, b, (μ_i)_{i∈I}, K)` the v-sheaf `Sht_{(G,b,μ•),K}` on `Perf_k` whose `S`-points are tuples `((S_i♯), P_η, φ_P, ι_r, 𝒫)`: a point of `Gr^{tw,a}(S)` together with a `K`-lattice `𝒫 ⊂ 𝒫_η`, that is a section of `𝒫_η/K`.
- `f_K: Sht_{(G,b,μ•),K} → ∏_{i∈I} Spd F̆_i`, `((S_i♯), …) ↦ (S_i♯)`.
- `π_K: Sht_{(G,b,μ•),K} → Gr^tw_{G,∏Spd F̆_i,≤μ•}` forgets `𝒫`; it is étale, separated, with image the open admissible locus, and its fibre over `S → Gr^{tw,a}` is `𝒫_η|_S/K`, which pro-étale locally on `S` is `S × G(E)/K`.
- Two `S`-points are equal if and only if they have the same legs, there is an isomorphism of the pairs `(P_η, φ_P)` compatible with the germs of `ι_r`, and it carries one `K`-lattice to the other.
- For `K′ ⊂ K` the map `Sht_{(G,b,μ•),K′} → Sht_{(G,b,μ•),K}`, `𝒫′ ↦ 𝒫′·K`, is finite étale of degree `[K:K′]`, a `K/K′`-torsor when `K′` is normal in `K`; it is the identity for `K′ = K`, is compatible with composition for `K″ ⊂ K′ ⊂ K`, and commutes with `π_K` and `f_K`.
- `Sht_{(G,b,μ•),∞} = lim_K Sht_{(G,b,μ•),K} = 𝒫_η` is a pro-étale `G(E)`-torsor over `Gr^{tw,a}`; over the complement of the Frobenius-twisted partial diagonals, the loci `S_i♯ = φ^n(S_j♯)` with `i ≠ j` and `n ≠ 0`, its `S`-points are the tuples `((S_i♯), α)` with `α: E_1 ≅ E_b` an isomorphism away from the images `D_i` of the `S_i♯` in `X_S`, meromorphic and bounded by `μ•`, that is by `Σ_{j: S_j♯ = S_i♯} μ_j` at `D_i` (for `E = Q_p` this is the isomorphism of HS2.7 off the nontrivial Frobenius translates; the argument is the same for general `E`).
- `g ∈ G(E) = Aut(E_1)` acts on `𝒫_η = Isom(E_1, E)` by `τ ↦ τ∘g⁻¹` and induces isomorphisms `Sht_{(G,b,μ•),K} ≅ Sht_{(G,b,μ•),gKg⁻¹}`, `𝒫 ↦ 𝒫·g⁻¹`, compatible with transition maps and with products in `G(E)`, as in HS2.6; `j ∈ J_b(E)` acts on every level by changing `ι_r`; the two actions commute and both commute with `f_K`.
- For `|I| = 1`, `Gr^tw_{G,Spd F̆_1,≤μ_1} = Gr_{G,Spd F̆_1,≤μ_1}` and, for `E = Q_p`, the tower is the one-leg tower of HS2.6; for finite `E/Q_p` and minuscule `μ_1` it is §AG2.6.14's `localShimuraTower` for `(G,b,μ_1)`, with the same `μ_1`, compatibly with both group actions, transitions and period maps.
- For `E = Q_p` and `K = 𝒢(Z_p)`, with `𝒢` smooth over `Z_p` with generic fibre `G` and connected special fibre, `Sht_{(G,b,μ•),K}` is the moduli space of framed `𝒢`-shtukas on `S ×̇ Spa Z_p` (Scholze–Weinstein 23.1.1 and 23.5.3).
- For `I = ∅: Sht_{(G,b,∅),K} = ∅` if `[b] ≠ 1` in `B(G)`, and `Sht_{(G,1,∅),K}` is the constant sheaf `G(E)/K`.
- For `G = G_m`, one leg, `μ = id` and `b = π⁻¹`, so that `E_b = O(1): Sht_{(G_m,b,μ),∞}` is the sheaf of pairs `(S♯, s)` with `s` a section of `O_{X_S}(1)` whose divisor is the image of `S♯`, that is `(BC(O(1)) ∖ {0}) ×_{Div¹} Spd Ĕ ≅ Z × Spd Ĕ_∞`, with `Ĕ_∞` the completion of the compositum of `Ĕ` and the Lubin–Tate extension `E_∞` of `E` (Fargues–Scholze II.2.2–II.2.4).

**Checks.**

- For `I = ∅` and any `E: Sht_{(G,b,∅),K} = ∅` when `[b] ≠ 1`; for `b = 1` it is the constant sheaf `G(E)/K`, on which `J_1(E) = G(E)` acts by left translation.
- For `E = Q_p` and `K = 𝒢(Z_p)` with `𝒢` a smooth model of `G` with connected special fibre, `Sht_{(G,b,μ•),K}` is the sheaf of quadruples `(P, {S_i♯}, φ_P, ι_r)` of Scholze–Weinstein, Definition 23.1.1, and `Sht_{(G,b,μ•),K′}` for `K′ ⊂ G(Q_p)` compact open is their `Sht_{G,b,{μ_i},K′}`.
- For `G = G_m`, one leg and `μ = id` (the modification makes `E_b` the larger bundle): for `b = π⁻¹` one has `Sht_{(G_m,b,μ),∞} ≅ Z × Spd Ĕ_∞`, `Sht_{(G_m,b,μ),O_E^×} ≅ Z × Spd Ĕ` and `Sht_{(G_m,b,μ),1+π^nO_E} ≅ Z × Spd Ĕ_n`, where `Ĕ_n` is the compositum of `Ĕ` with the field of `π^n`-torsion points of a Lubin–Tate formal `O_E`-module; for every `b` with `v_π(b) ≠ −1` the tower is empty.
- For `|I| = 1` the map `Gr^tw_{G,Spd F̆_1,≤μ_1} → Gr_{G,Spd F̆_1,≤μ_1}`, sending `(S♯, P_η, φ_P, ι_r)` to the modification of the trivial torsor at `S♯` defined by `ι_r`, is an isomorphism.

### HS2.10 — Minuscule rigidification and local Shimura varieties

Let `E=ℚ_p` and `μ` be minuscule. The descended
Białynicki-Birula isomorphism identifies the bounded Grassmannian with
the diamond of `Fl_(G,μ,F̆)`. Construct the unique
rigid space `M_(G,b,μ,K)` with a period map étale over this flag
variety and a specified diamond identification with `Sht_K`.
It is smooth and partially proper; when nonempty its pure dimension is
`d=⟨2ρ,μ⟩`. It is nonempty exactly when
`[b]∈ B(G,μ⁻¹)`. Its period image is the admissible open
rigid subspace, and its geometric fibres there are `G(ℚ_p)/K`.

Lift every finite étale transition uniquely to rigid spaces, retaining
its degree, and lift both group actions. The period map is
`J_b(ℚ_p)`-equivariant through its action on the flag variety.
The nonempty tower is the local Shimura variety. For non-minuscule
`μ`, the Białynicki-Birula map is not an isomorphism, and this
construction supplies no rigid model.

The diamond tower `Sht_K` rigidified here, with its transitions, both group actions and
period map, is the `E=ℚ_p` case of AutomorphicGaloisRepresentationsPartII §AG2.6.14's
`localShimuraTower`, through the adapter of HS2.9. The rigid space, its uniqueness, the
rigid lifts and the nonemptiness, dimension and smoothness statements are targets here.

*Needs:* **AutomorphicGaloisRepresentationsPartII**, §AG2.6.14, “Minuscule local Shimura spaces and their Hecke realization”; **EndoscopicTransferAndUnitaryTraceComparison**, §12.17; §HS2.5, §HS2.6; **GeometricSatakeAndFusion**, GS0, “Open cells, action truncation and minuscule flags”; **DiamondsAndVStacks**, D6; **AdicEtaleGeometry**, A2; **AdicSpacesPartII**, R0.

(Sources: [SW], Definition 24.1.1, p. 225; Proposition 24.1.2, p. 225; 24.1, after Proposition 24.1.2, p. 225; Definition 24.1.3, p. 226; Theorem 10.4.2, p. 81; Proposition 19.4.2, pp. 176–177; Lemma 19.1.4, p. 171; 24.2, after the proof of Theorem 24.2.5, p. 229; [FS], IX.3, before Theorem IX.3.1, p. 324.)

Provide the following API.

- For a minuscule datum `(G,b,μ)` over `Q_p` and `K ⊂ G(Q_p)` compact open: a rigid space `M_{G,b,μ,K}` over `F̆`, an étale morphism `π_K: M_{G,b,μ,K} → Fl_{G,μ,F̆}`, and an isomorphism `c_K: M_{G,b,μ,K}^♦ ≅ Sht_{G,b,μ,K}` over `Spd F̆` with `BB ∘ π_GM ∘ c_K = π_K^♦`.
- `M_{G,b,μ,K}`: smooth and partially proper over `F̆`, of pure dimension `⟨2ρ,μ⟩` when non-empty, in general not quasicompact.
- `π_K: M_{G,b,μ,K} → Fl_{G,μ,F̆}` is étale; its image is the open subspace `Fl^a` whose diamond is the admissible locus, and its geometric fibres over `Fl^a` are `G(Q_p)/K`.
- `c_K: M_{G,b,μ,K}^♦ ≅ Sht_{G,b,μ,K}`; it induces `|M_{G,b,μ,K}| ≅ |Sht_{G,b,μ,K}|` and an equivalence of étale sites.
- If `(M′, π′, c′)` is a second triple as in the rigidification definition above, there is exactly one isomorphism `M_{G,b,μ,K} ≅ M′` over `Fl_{G,μ,F̆}` carrying `c_K` to `c′`.
- For every rigid space `U` étale over `Fl_{G,μ,F̆}`, `U ↦ U^♦` is a bijection from morphisms `U → M_{G,b,μ,K}` over `Fl_{G,μ,F̆}` to morphisms `U^♦ → Sht_{G,b,μ,K}` over `Fl_{G,μ,F̆}^♦` (Scholze–Weinstein 10.4.2); and for every finite extension `L` of `F̆`, `M_{G,b,μ,K}(L) = Sht_{G,b,μ,K}(Spd L)`, by full faithfulness of the diamond functor on seminormal rigid spaces (Scholze–Weinstein 10.2.3).
- For `K′ ⊂ K`: a finite étale morphism `M_{G,b,μ,K′} → M_{G,b,μ,K}` over `Fl_{G,μ,F̆}` of degree `[K:K′]`, Galois with group `K/K′` when `K′` is normal in `K`; it is the identity for `K′ = K` and compatible with composition for `K″ ⊂ K′ ⊂ K`.
- For `g ∈ G(Q_p)`: an isomorphism `M_{G,b,μ,K} ≅ M_{G,b,μ,gKg⁻¹}` over `Fl_{G,μ,F̆}`, whose diamond is the isomorphism `α ↦ α∘g⁻¹` of HS2.6, compatible with transition maps and with products in `G(Q_p)`.
- `J_b(Q_p)` acts on `M_{G,b,μ,K}`, commuting with the Hecke action and the transition maps, and `π_K` is equivariant for the action of `J_b(Q_p) ⊂ G(Q̆_p) ⊂ G(F̆)` on `Fl_{G,μ,F̆}`.
- `M_{G,b,μ,K} ≠ ∅` if and only if `[b] ∈ B(G,μ⁻¹)`.
- Applying **EndoscopicTransferAndUnitaryTraceComparison**, §12.17, for `G = GL_n`, `μ = (1,0,…,0)` and `b` basic with `E_b ≅ O(1/n): M_{GL_n,b,μ,GL_n(Z_p)}` is the generic fibre `∐_{h∈Z} D̊^{n−1}` of the Lubin–Tate deformation space with quasi-isogeny, and `π` is the Gross–Hopkins period map onto `P^{n−1}`.

**Checks.**

- Applying **EndoscopicTransferAndUnitaryTraceComparison**, §12.17, for `G = GL_2`, `μ = (1,0)` and `b` the basic class with `κ(b) = −1` (`E_b ≅ O(1/2)`; `b` is the Frobenius of the covariant Dieudonné module of the formal group of height `2` and dimension `1` in the normalisation of Scholze–Weinstein, in which `μ_{p^∞}` has Frobenius `p⁻¹σ`): `M_{GL_2,b,μ,GL_2(Z_p)} ≅ ∐_{h∈Z} D̊` with `D̊` the open unit disc over `Q̆_p`; `π: M → P¹_{Q̆_p}` is surjective with every geometric fibre in bijection with `GL_2(Q_p)/GL_2(Z_p)`; and for `m ≥ 1` the map `M_{GL_2,b,μ,1+p^mM_2(Z_p)} → M_{GL_2,b,μ,GL_2(Z_p)}` is finite étale of degree `p^{4(m−1)}(p²−1)(p²−p)`.
- For `G = GL_2`, the same `b (E_b ≅ O(1/2), κ(b) = −1)` and the cocharacter `μ⁻¹ = (0,−1)` in place of `μ = (1,0)`: the condition for `(G, b, μ⁻¹)` is `[b] ∈ B(G,μ)`, which fails since `κ(b) ≠ 1`, and `M_{GL_2,b,μ⁻¹,K}` is empty for every `K`.
- For `G = G_m`, `μ = id` and `b = p⁻¹: Fl_{G_m,μ}` is a point, `M_{G_m,b,μ,Z_p^×} ≅ ∐_Z Spa Q̆_p` and `M_{G_m,b,μ,1+p^mZ_p} ≅ ∐_Z Spa Q̆_p(ζ_{p^m})` for `m ≥ 1`; for `p^m > 2` this is not the constant space `(Q_p^×/(1+p^mZ_p)) × Spa Q̆_p`.
- For `G = GL_n`, `μ = (1^d,0^{n−d})` and `[b] ∈ B(G,μ⁻¹): M_{GL_n,b,μ,K}` is smooth of pure dimension `d(n−d) = ⟨2ρ,μ⟩ = dim Gr(d,n)`.
- For `G = GL_2` and `μ = (2,0)`: the Białynicki-Birula map `Gr_μ → (P¹)^♦` has geometric fibres `(A¹)^♦`, and `dim Gr_{≤μ} = ⟨2ρ,μ⟩ = 2 > 1 = dim Fl_{GL_2,μ}`; the Białynicki-Birula identification of HS2.10 fails and the construction does not apply.

### HS2.11 — Universal torsor and crystalline classical fibres

On the one-leg admissible locus over `ℚ_p`, define
`𝕃_b` by pairs `(x,τ)` with
`τ:𝓔_1≃𝓔_x`. This is the universal
pro-étale `G(ℚ_p)`-torsor and equals the infinite-level
tower; its `K`-quotients are the finite levels. Give the right
torsor action, its inverse left action on conjugate levels, and the
commuting `J_b(ℚ_p)`-action. For every algebraic
`ℚ_p`-representation `V`, the associated local system
is the one attached to `𝓔_x(V)`; this is an exact tensor
functor.

For a point over a finite extension `L/F̆`, identify its fibre
with a conjugacy class of continuous crystalline
`Gal(L̄/L)→ G(ℚ_p)`. Its isocrystal
is given by `b`. If the point lies in the cell of type
`μ'≤μ`, the Hodge filtration has type `(μ')⁻¹`
and the Hodge–Tate filtration type `μ'`. Boundary points need
not have type `μ`. The torsor need not be globally trivial, or
trivial over a point defined over `L`.

*Needs:* §HS2.5, §HS2.6; **PadicHodgeTheory**, §§0.1, 3.2–3.5 and 7.1; **FiniteFlatGroupsAndIntegralPadicHodgeTheory**, §§R07.3.3 and R07.4.13; **DiamondsAndVStacks**, D3; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23.

(Sources: [GLX], §3.5, p. 24; §1.4, footnote 8, p. 8; [SW], proof of Proposition 23.3.3, p. 220; [HK], §7.2, after Definition 7.2.2, p. 42; proof of Theorem 7.2.3, p. 42.)

Provide the following API.

- `𝕃_b → Gr^a_{≤μ}`: the sheaf of pairs `(x, τ)` with `x` a point of the admissible locus and `τ: E_1 ≅ E_x` a trivialisation of the modified bundle; a pro-étale `G(Q_p)`-torsor for the right action `τ·g = τ∘g`.
- For every perfectoid `S` and `x: S → Gr^a_{≤μ}`, the sections of `x^*𝕃_b` over `S` are the isomorphisms `E_1 ≅ E_x` on `X_S`; a map `S → Sht_{G,b,μ,∞}` is the same as a pair `(x, τ)`.
- `𝕃_b ≅ Sht_{G,b,μ,∞}` over `Gr^a_{≤μ}`, equivariantly for `G(Q_p) × J_b(Q_p)`, the projection being `π_GM`.
- `𝕃_b/K ≅ Sht_{G,b,μ,K}` for `K ⊂ G(Q_p)` compact open, compatibly with transition maps, and `𝕃_b = lim_K 𝕃_b/K`.
- `G(Q_p)` acts on `𝕃_b` on the right over `Gr^a_{≤μ}`, by `τ·g = τ∘g`; the associated left action `g·τ = τ∘g⁻¹` is the Hecke action of HS2.6 and induces `𝕃_b/K ≅ 𝕃_b/gKg⁻¹`, while right translation by `g` induces `𝕃_b/K ≅ 𝕃_b/g⁻¹Kg`. `J_b(Q_p)` acts on the left, covering its action on `Gr^a_{≤μ}`; the actions of the two groups commute.
- `V ↦ 𝕃_b ×^{G(Q_p)} V` is an exact tensor functor from `Rep_{Q_p}(G)` to pro-étale `Q_p`-local systems on `Gr^a_{≤μ}`, with value at `x` the local system of global sections of `E_x(V)`.
- For `f: G → H`, the torsor `𝕃_b ×^{G(Q_p)} H(Q_p)` is the pullback of `𝕃_{f(b)}` along `Gr^a_{G,≤μ} → Gr^a_{H,≤f∘μ}`; compatible with composition of morphisms.
- For `L` finite over `F̆` and `x ∈ Gr^a_{≤μ}(Spd L): x^*𝕃_b` is the torsor of a crystalline `ρ_x: Gal(L̄/L) → G(Q_p)`, with `D_cris(V∘ρ_x) ≅ (V ⊗ Q̆_p, bσ)` functorially in `V` and Hodge filtration `BB(x)`.
- For `G = G_m`, `μ = id`, `b = p⁻¹: 𝕃_b` is the torsor of bases of `Q_p(1)` over `Spd Q̆_p`, that is of non-zero sections of `O(1)` vanishing at the leg.

**Checks.**

- For `μ = 0: Gr_{≤0} = Spd Q̆_p`; for `b = 1`, `𝕃_1 = G(Q_p) × Spd Q̆_p` with `G(Q_p)` acting by right translation and `J_1(Q_p) = G(Q_p)` by left translation; for `[b] ≠ 1` the admissible locus and `𝕃_b` are empty.
- For `G = G_m`, `μ = id` and `b = p⁻¹: Gr^a_{≤μ} = Spd Q̆_p`, `𝕃_b ×^{Q_p^×} Q_p ≅ Q_p(1)`, the character of `Gal(ℚ̆_p̄/ℚ̆_p)` defined by `𝕃_b` is the cyclotomic character (take the algebraic closure of `Q̆_p` inside the chosen completed algebraically closed field `C`), `D_cris(Q_p(1)) = (Q̆_p, p⁻¹σ)`, and `𝕃_b/(1 + p^mZ_p) ≅ Z × Spd Q̆_p(ζ_{p^m})` for `m ≥ 1`.
- For `G = GL_n`, `μ = (1^d,0^{n−d})` and `b` the Frobenius of the covariant Dieudonné module of a `p`-divisible group `X` of dimension `d` and height `n`, in the normalisation of Scholze–Weinstein in which `μ_{p^∞}` has Frobenius `p⁻¹σ`: the pullback of `𝕃_b ×^{GL_n(Q_p)} Q_p^n` to the generic fibre of the Rapoport–Zink space of `X` is the rational Tate module of the universal `p`-divisible group, and the lattice defining the map to `Sht_{GL_n,b,μ,GL_n(Z_p)}` is its Tate module.
- For `K ⊂ G(Q_p)` compact open the fibre of `𝕃_b/K = Sht_{G,b,μ,K}` over a geometric point of `Gr^a_{≤μ}` is `G(Q_p)/K`, and pro-étale locally on `S → Gr^a_{≤μ}` the pullback of `𝕃_b/K` is `S × G(Q_p)/K`.
- For `G = GL_2`, `μ = (2,0)` and `b = p⁻¹·1`: the closed stratum `Gr_{(1,1)} = Spd Q̆_p` lies in `Gr^a_{≤μ}`, and `𝕃_b` restricts to it as the torsor of bases of `Q_p(1)²`, of Hodge–Tate type `μ′ = (1,1)` in the sense of the classical-point comparison above and not of type `μ = (2,0)`.

### HS2.12 — Classical period points and weak admissibility

Let `E=ℚ_p`, `G/E` be reductive and `μ` a geometric cocharacter
class with reflex field `F`. Use `λ=μ⁻¹` to state the comparison in the [GLX]
convention. Its Schubert cell is our cell of type `μ`, and its
filtration variety uses the parabolic with
`lim_(t→0)λ(t)gλ(t)⁻¹` defined. For every finite
extension `L/F̆`, prove that Białynicki-Birula induces a
bijection between the cell's `Spd L`-points and the flag
variety's `L`-points. For minuscule bounds this is an isomorphism
of diamonds; for general bounds only the classical-point assertion
holds.

Under `κ_G(b)=λ^♯=-μ♯`, restrict that
bijection to admissible cell points and weakly admissible filtrations,
where every algebraic representation gives a weakly admissible
filtered isocrystal `(V⊗ℚ̆_p,bσ, Fil_x)`. Retain the Kottwitz hypothesis: a norm-one torus
of a quadratic extension, zero cocharacter and its nontrivial
`B(T)=ℤ/2` class has a weakly admissible trivial filtration
and no admissible point. The comparison is for finite extensions of
`F̆`, not for all geometric points of a non-minuscule flag
variety.

*Needs:* §HS2.5, §HS2.11, §HS0.6; **GeometricSatakeAndFusion**, GS0, “Open cells, action truncation and minuscule flags”; **PadicHodgeTheory**, §§0.1, 3.2–3.5 and 7.1; **FiniteFlatGroupsAndIntegralPadicHodgeTheory**, §§R07.3.3 and R07.4.13; **BunGAndNewtonStrata**, Layer 1.

(Sources: [GLX], §3.6, p. 25; [SW], Proposition 19.4.2, pp. 176–177.)

**Checks.**

- For `G=GL₂`, `μ=(1,0)` over `ℚ_p`, the minuscule map is the
  diamond isomorphism with `P¹`, and induces a bijection for every
  finite `L/ℚ̆_p`.
- For the norm-one torus of an unramified quadratic extension of `ℚ_p`,
  `μ=0` and the nontrivial class in `B(T)=ℤ/2`, every representation
  has Newton slope zero. The trivial filtration is weakly admissible,
  but the nonzero Kottwitz invariant excludes admissible points.
- The equal-characteristic boundary is `E=𝔽_q((t))`, `L=k((t))`,
  `G=GL₂`, `μ=(2,0)`. At the degree-one divisor `π=t`, write `ξ=π−t`.
  The coefficient section in `L[[ξ]]` gives `Spd L`-points
  `Λ_a=L[[ξ]]·ξ²e₁+L[[ξ]]·(e₂+aξe₁)` for `a∈L`.
  All have `Fil⁰=Fil¹=Le₂`, `Fil²=L²`. Their basis matrices satisfy
  `M_a⁻¹M_b=[[1,(b−a)/ξ],[0,1]]`, which is not integral for `a≠b`.
  Thus the classical-point bijection does not extend to equal characteristic.

### HS2.13 — Adjoint-isomorphism comparison of period towers

Let `f:G→ H` over `ℚ_p` map the centre to the centre
and induce an isomorphism of adjoint groups. For
`[b]∈ B(G,μ⁻¹)`, put `b_H=f(b)`, `μ_H=fμ`,
with reflex field `F_H⊂ F`. Prove that the bounded
Grassmannians are isomorphic after base change from
`Spd F̆_H` to `Spd F̆`, and that
their admissible loci agree under this isomorphism. Extension of
structure group identifies the induced `H(ℚ_p)`-torsor
`Sht_(G,∞)×^(G(ℚ_p))H(ℚ_p)`
with the base change of `Sht_(H,∞)`, equivariantly
for the target centralizers.

For compact open `K_H`, the level is the associated
`H(ℚ_p)/K_H`-bundle; if the rational-point map is
surjective it is the quotient by `f⁻¹(K_H)`. Neither the reflex
base change nor the Kottwitz condition may be discarded. A torus map
to the trivial group can have empty source admissible locus and
nonempty target when that condition fails.

*Needs:* §HS2.5, §HS2.6, §HS2.11, §HS0.6; **BunGAndNewtonStrata**, Layer 1; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”; **DiamondsAndVStacks**, D4; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23.

(Sources: [GLX], Definition 3.14, p. 25; Proposition 6.6(1), p. 45; proof of Proposition 6.6(1), Step 1, p. 45; proof of Proposition 6.6(1), Step 2, pp. 45–46; proof of Proposition 6.6(1), Step 3, p. 46; §1, p. 3; repeated in Theorem 6.1, p. 41; proof of Proposition 6.7, pp. 46–47.)

### HS2.14 — Torus towers, products and determinant

Over `ℚ_p`, the torus Grassmannian at a specified
cocharacter is `Spd F̆`. Its tower is empty unless
`κ_T(b)=-μ♯`; if this equality holds, its admissible
locus is the whole base and its infinite level is a pro-étale
`T(ℚ_p)`-torsor. Over a complete algebraically closed
field this torsor is trivial, its components form a
`T(ℚ_p)`-torsor, and level `K` is the constant
`T(ℚ_p)/K`-space.

For products and product levels, identify the tower with the product
of the factor towers after base change to the compositum of their
reflex fields, compatibly with actions and periods. For every group
morphism, give the tower map when `f(K)⊂ K_H`, with its
reflex-base map and composition compatibilities. Apply it to
`G→ G^ab`, proving that `K^ab=det(K)`
is compact open; it can be smaller than the maximal compact subgroup.
The product, morphism and determinant statements impose no
nonemptiness hypothesis on `b`.

*Needs:* §HS2.6, §HS0.6, §HS2.11, §HS2.5; **BunGAndNewtonStrata**, Layer 1; **ReductiveGroupsPartII**, RG2.0.

(Sources: [GLX], Proposition 6.4, p. 44; Proposition 6.4(2) and the paragraph after it, pp. 44–45; §3.4, ¶8, (3.6), pp. 20–21; §3.4, (3.7), pp. 20–21; Lemma 3.6, p. 20.)

### HS2.15 — Nonemptiness, connectedness and density

For reductive `G/ℚ_p` and arbitrary `μ`, prove that
the open Schubert cell and its closure have nonempty admissible loci
exactly when `[b]∈ B(G,μ⁻¹)`. Under that condition the
admissible cell contains a point over a finite extension of
`F̆`. After every complete algebraically closed extension
`C/F̆`, the admissible cell is connected, and the admissible
locus in the bounded Grassmannian is connected and dense in it.

Prove the geometric inputs used in this argument. For the standard Levi
inclusions `M⊂L` in the HN-stratum diagrams of [GL], Theorem 2.13 and
Proposition 2.15, compute the relative dimension as
`⟨2ρ_L−2ρ_M,ν_b⟩`. Prove that each nonempty fibre of the parabolic
Beauville–Laszlo map in [GL], corrected Lemma 3.3, is a torsor under the
corresponding unipotent automorphism diamond of that dimension.

For connected locally spatial `X`, smooth of pure dimension `d` and partially
proper over `Spa C` with `C` complete and algebraically closed of characteristic
zero, and a closed subdiamond `Z` of dimension less than `d`, prove that
`X∖Z` is connected in the setting of Hansen’s Corollary 4.11, as used in
[GL], Theorem 3.2. Prove separately that a locally closed subset of smaller
`ℓ`-dimension in these pure-dimensional smooth charts contains no nonempty
open subset. These statements give the connectedness and density steps with
their actual geometric hypotheses.

For arbitrary cocharacter type `λ=μ⁻¹`, use the reductive period-domain
existence theorem: `[b]∈A(G,λ)` if and only if the weakly admissible flag
locus is nonempty. Prove that a nonempty such rigid locus has a point over
a finite extension of `F̆`; with `κ(b)=λ♯`, HS2.12 converts this into an
admissible cell point. Here `A(G,λ)` imposes the Newton inequality and equality
of the rational Kottwitz images, whereas `B(G,λ)` additionally fixes the
integral Kottwitz image. The integral equality cannot be inferred from the
rational one. ([RV], Proposition 3.1, p. 11; [HK], proof of Proposition
7.3.3, p. 43.)

Use the filtered charts and full automorphism v-groups with their connected
positive kernels of **VStackSheavesAndLisseCategories**, §VS4.0, and the
stratum dimension and arithmetic chart-image refinements of
**BunGAndNewtonStrata**, §§3.11 and 4.7; the relative-dimension and
unipotent-torsor statements above are proved here on those charts, together with the
connectedness and separate density targets.

**Checks.**

- For `GL₂`, the ordered bundle `O(1)⊕O` has automorphisms
  `[[a,u],[0,d]]`, with `a,d∈E^×` and `u∈H⁰(O(1))`.
  The positive kernel has dimension `1`, whereas the stratum has dimension `−1`.
  The diagonal group `E^××E^×` omits this connected direction.
- For a basic bundle the positive kernel has dimension `0`; for `G=1`
  both the automorphism group and the stratum are a point of dimension `0`.
- The lower-left block in the ordered rank-two example is
  `Hom(O(1),O)=H⁰(O(−1))=0`; reversing the positive direction would put
  the nonzero block in the wrong position.

For non-minuscule bounds, existence of a weakly admissible filtration
of prescribed type is the period-domain target just stated; the criterion
for a given filtered module is not enough. For minuscule bounds use
the supplier's sign-corrected modification-image theorem and the
rigid flag variety. [HK] treats connected linear groups more generally;
this target uses its reductive case only.

*Needs:* §HS2.5, §HS2.12, §HS2.13, §HS0.6; **BunGAndNewtonStrata**, Layer 1; **VStackSheavesAndLisseCategories**, §VS4.0; **BunGAndNewtonStrata**, §§3.10–3.11, 3.18 and 4.7; **GeometricSatakeAndFusion**, GS0, “Open cells, action truncation and minuscule flags”; **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23.

(Sources: [HK], Proposition 7.3.3, p. 43; proof of Proposition 7.3.3, p. 43; Proposition 7.3.4 and its proof, pp. 43–44; [GL], Theorem 1.1, p. 3; Theorem 3.1, p. 10; proof of Theorem 3.2, p. 10; Introduction, p. 4; Lemma 3.3, p. 12; [SW], Definition 24.1.1, p. 225.)

### HS2.16 — Connected components and transitivity

Prove the topological lemma: let a profinite group `K` act continuously on a
topological space `A` in which any two distinct connected components are
separated by a clopen subset (components are quasi-components; call this the
component-separation hypothesis); if `A/K` is
connected, then `K` acts transitively on `π_0(A)`. The hypothesis enters once:
two disjoint `K`-orbits in `π_0(A)` are compact, so they are separated by a clopen
set `W` of `π_0(A)`, and `{x : K·x ⊂ W}` is then a `K`-stable clopen subset of
`π_0(A)`, by the tube lemma and the closedness of the projection along `K`; its
preimage and that of its complement would disconnect `A/K`. Spectral spaces satisfy
the hypothesis, their component space being profinite ([Stacks], Tag 0906), and it
passes to every closed `K`-stable union of components. Consequently
`π_0(A)/K→π_0(A/K)` is bijective for such `A`. For a locally profinite `H` acting
continuously on such an `A`, prove the transitivity conclusion when `A/H` is
connected and, for some compact open `K⊂H`, all components of `A/K` are open: the
image in `A/K` of the preimage of an `H`-orbit of components is then a union of
components of `A/K`, hence clopen, and so is its image in `A/H`.

Apply this to the nonempty one-leg tower over `ℚ_p` after
algebraically closed base change: prove that its infinite level satisfies the
component-separation hypothesis, so that for every `K` the finite-level
components are the infinite-level components modulo `K`. For
minuscule `μ`, prove transitivity of `G(ℚ_p)` on
infinite-level components using the rigid finite levels. For arbitrary
`μ`, retain the hypothesis that components of one finite level
are open. For the sufficient conditions on the finite-level openness hypothesis, prove
that the minuscule rigid levels are locally connected. In the general-bound
case prove that local connectedness of the bounded Schubert diamond, inherited
by its étale period charts, gives open components at each finite level. Also
formulate the specialization criterion: a specialization comparison identifying
finite-level components with the components of the supplied special fibre,
whose components are open, implies the required openness upstairs. The latter
criterion assumes that component comparison and does not infer it merely from
a map of underlying spaces. ([GLX], Theorems 3.9 and 3.11, pp. 22,24;
[SW], §24.1, p. 225.)

Prove also that the continuous translation action of `ℤ` on
`ℤ_p×Spa C` has connected quotient and is
not transitive on its components, so connectedness of the quotient
alone does not suffice for a locally profinite group.

*Needs:* §HS2.15, §HS2.6, §HS2.10, §HS2.11; **DiamondsAndVStacks**, D3; **DiamondsAndVStacks**, D4; **DiamondsAndVStacks**, D5.

(Sources: [GLX], Proposition 3.12, p. 24; proof of Proposition 3.12, p. 24; Lemma 3.2, p. 16; Theorem 3.11, p. 24; Theorem 3.9, p. 22; [SW], 24.1, after Proposition 24.1.2, p. 225; [Stacks], Tag 0906.)

### HS2.17 — Compactifiable structure maps

Factor each level structure map as its separated étale period map
followed by the proper spatial bounded twisted Grassmannian projection.
The latter has finite `dim.trg` on quasicompact opens of the leg base.
Prove that the composite is separated, representable in locally spatial
diamonds, compactifiable, and of locally finite `dim.trg`. These are
the geometric hypotheses needed for relative homology/compact-support
comparisons and torsion exceptional functors. Neither quasicompactness
nor properness of the level map follows.

Give the theorem for `ℚ_p`-model towers and for general
local-field towers. For arbitrary two-bundle spaces, quotient by a
compact open subgroup of the target `J`-group and prove locally
spatial representability, compactifiability and locally finite
`dim.trg` over the divisor base; inversion gives the same assertions
for source levels. These two-bundle and dimension assertions are
consequences of the imported geometry to prove here.

*Needs:* §HS2.7, §HS2.6, §HS0.5, §HS0.3, §HS2.9, §HS2.2; **DiamondSixOperations**, S0; **DiamondsAndVStacks**, D3; **DiamondsAndVStacks**, D5; **VStackSheavesAndLisseCategories**, §VS4.0; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23.

(Sources: [SW], Corollary 23.5.3, p. 224; Proposition 23.5.2, p. 223; [FS], VII.5, p. 264; IX.3, p. 326.)

### HS2.18 — Weil descent datum of one-leg towers

For general `E` and one leg, let `f` be the residue degree of
`F/E`. Define `φ_F` on `Spd F̆` by
the Frobenius of the `Spd F` factor; it keeps the untilt
and changes its tilt identification by `Frob_S^(-f)`.
It is absolute `q_F`-Frobenius composed with `σ_F⁻¹`.
The map to `Div¹_F` is a `ℤ`-torsor.
Identify the one-leg tower with the pullback of its framed
modification quotient `M_K` on that divisor base. Construct
`ψ_K=id×φ_F` and the cocycle of all its
powers, commuting with levels and both group actions. The equivalent
isomorphism `w_K:φ_F^*Sht_K≃Sht_K`
corresponds to `ψ_K⁻¹` after projection; retain this inverse
in formulas.

Prove period compatibility: on the Grassmannian the automorphism is
the canonical base Frobenius followed by translation by
`b_f=bσ(b)⋯σ^(f-1)(b)`, evaluated through the
new base point's algebra structure. Its inverse first translates by
`b_f⁻¹` and then applies inverse base Frobenius. A descent
datum need not be effective over `Spd F`. Over a complete
algebraic closure `C/F`, the Weil torsor action is
`τ∘Frob^(-deg_ar(τ))`; it supplies the commuting
`W_F`-action on geometric levels. For several legs the comparison
with the ordinary modification quotient holds off the nontrivial
Frobenius diagonals only, and does not give descent of the entire
shtuka space along the product of divisor quotients.

*Needs:* §HS2.9, §HS2.2, §HS2.6, §HS2.10; **ClassFieldTheory**, §4 Layer 9; **RelativeFarguesFontaine**, §§4.6–4.13; **VectorBundlesAndIsocrystals**, Layer 5, “Basic section sheaves, Lubin–Tate geometry and projectivization”; **VStackSheavesAndLisseCategories**, VS1.

(Sources: [FS], IX.3, before Theorem IX.3.1, p. 324; IX.3, proof of Proposition IX.3.2, pp. 326–327; IV.7, before Proposition IV.7.1, p. 164; Corollary II.2.4, p. 61; [SW], Proposition 23.3.1 and its proof, p. 218.)

Define `rec_HS:W_E→E^×` by the action on the geometric component
torsor of the `G_m`, `μ=id`, `b=π⁻¹` tower: `γ(s)=s·rec_HS(γ)`,
where `s·a` multiplies the section of `O(1)` by `a`. This is the right
frame action; the source group's left action is its inverse. Prove that
`rec_HS|_(I_E)` is the Lubin–Tate character and
`v_π(rec_HS(γ))=−deg_ar(γ)`. With the component index of the Check below,
a scalar `a` changes `m` to `m−v_π(a)`, and an arithmetic degree-one
Weil element changes `m` to `m+1`. For the Frobenius lift fixing the chosen
Lubin–Tate extension, its image is `π⁻¹`.

Prove `rec_HS:W_E^ab≃E^×` as a topological isomorphism, where
`W_E^ab` is the quotient by the closure of the commutator subgroup. For finite
extensions of `ℚ_p`, compare with the supplied arithmetic
`localWeilArtinEquiv` by
`rec_HS(γ)=(localWeilArtinEquiv.symm([γ]))⁻¹`.
For every local field the Lubin–Tate unit action and this height action
fix both parts of the normalization. ([FS], Corollary II.2.4 and the
following reciprocity discussion, p. 61; IV.7, p. 164.)

Provide the following API.

- `M_{(G,b,μ),K} → Spd F̆/φ_F^Z`: the sheaf of triples `(D, α, 𝒫)` with `D` a point of `Spd F̆/φ_F^Z`, viewed as a degree-one Cartier divisor of `X_S`, `α: E ≅ E_b` a modification at `D` bounded by `μ` with `E` trivial at geometric points, and `𝒫` a `K`-lattice in `Isom(E_1, E)`.
- `Sht_{(G,b,μ),K} ≅ M_{(G,b,μ),K} ×_{Spd F̆/φ_F^Z} Spd F̆` over `Spd F̆`, compatibly with transition maps, with `G(E)` and with `J_b(E)`.
- The automorphism `ψ_K = id × φ_F` of `Sht_{(G,b,μ),K}`, covering `φ_F`, with `ψ_K^n = id × φ_F^n` for `n ∈ Z`; equivalently the isomorphisms `w_K^{(n)}: (φ_F^n)^*Sht_{(G,b,μ),K} ≅ Sht_{(G,b,μ),K}` over `Spd F̆` with inverse `y ↦ (ψ_K^n(y), f_K(y))`, which satisfy `w_K^{(m+n)} = w_K^{(m)} ∘ (φ_F^m)^*w_K^{(n)}`; `w_K = w_K^{(1)}`.
- `w_K` commutes with the transition maps `Sht_{(G,b,μ),K′} → Sht_{(G,b,μ),K}`, with the isomorphisms induced by `g ∈ G(E)`, and with the action of `J_b(E)`.
- `π_K ∘ ψ_K = ψ_Gr ∘ π_K` and `π_K ∘ w_K = w_Gr ∘ φ_F^*π_K`, where `ψ_Gr` is the automorphism of `Gr_{G,Spd F̆,≤μ}` covering `φ_F` induced by the Frobenius structure of `E_b` and `w_Gr` the corresponding isomorphism `φ_F^*Gr_{G,Spd F̆,≤μ} ≅ Gr_{G,Spd F̆,≤μ}: ψ_Gr` is the canonical automorphism `(x, Λ) ↦ (φ_F(x), Λ)` followed by left multiplication by `b_f = b·σ(b)⋯σ^{f−1}(b)`, `f` the residue degree of `F` over `E`, through the `F̆`-algebra structure of `φ_F(x)`. For `F = E` this is left multiplication by `b` after the canonical automorphism; for `b = 1` it is the canonical one.
- An action of `W_F` on `Sht_{(G,b,μ),K} ×_{Spd F̆} Spd C` covering the action `τ ↦ τ∘Frob^{−deg_ar(τ)}` on `Spd C`; the inertia subgroup acts through its action on `C`; the action commutes with `G(E) × J_b(E)` and with transition maps.
- For `E = Q_p` and `μ` minuscule, let `τ = σ_F⁻¹` be the automorphism of `F̆` over `F` inverse to the lift of the `q_F`-Frobenius of `k`, so that `φ_F` is the composite of `τ^♦` with the absolute `q_F`-Frobenius of `Spd F̆` and pullbacks along `φ_F` and along `τ^♦` are canonically identified. Then `w_K` is the diamond of a unique isomorphism `τ^*M_{G,b,μ,K} ≅ M_{G,b,μ,K}` of rigid spaces over `F̆`, lying over the isomorphism `τ^*Fl_{G,μ,F̆} ≅ Fl_{G,μ,F̆}` that corresponds to `w_Gr` under the Białynicki-Birula isomorphism.
- For `G = G_m`, `μ = id`, `b = π⁻¹: M_{(G_m,b,μ),∞} = BC(O(1)) ∖ {0} ≅ Spd Ĕ_∞`, on which `O_E^×` acts through the Lubin–Tate action and `π` as the Frobenius (Fargues–Scholze II.2.4).

**Checks.**

- For `G = G_m`, `μ = id` and `b = π⁻¹` (so `F = E`): `M_{(G_m,b,μ),∞} ≅ Spd Ĕ_∞` has a single point, `Sht_{(G_m,b,μ),∞} ≅ Z × Spd Ĕ_∞`, the component of index `m` consisting of the pairs `(s, x)` of a point `s` of `Spd Ĕ_∞` and a point `x` of `Spd Ĕ` with `x = φ^m(p(s))`, where `p: Spd Ĕ_∞ → Spd Ĕ` is the projection; `ψ_K^n = id × φ^n` maps the component of index `m` onto the component of index `m + n`; so the descent datum acts simply transitively on `π₀(Sht_{(G_m,b,μ),O_E^×}) = Z`.
- In the same example there is no v-sheaf `Y` over `Spd E` with `Y ×_{Spd E} Spd Ĕ ≅ Sht_{(G_m,b,μ),O_E^×}` compatibly with `w`: a continuous action of the profinite group `Gal(k/F_q)` on the discrete set `Z` has finite orbits. The quotient `Sht_{(G_m,b,μ),O_E^×}/π^Z` by `π ∈ J_b(E)` is `Spd Ĕ` with `w = φ`, which descends to `Spd E`.
- For `μ = 0` and `b = 1` (so `F = E`): `M_{(G,1,0),K} = G(E)/K × Spd Ĕ/φ^Z`, `Sht_{(G,1,0),K} = G(E)/K × Spd Ĕ`, the descent datum is `id × φ` and is effective with descent `G(E)/K × Spd E`, and `W_E` acts on `Sht_{(G,1,0),K} × Spd C` through `Spd C` only.
- For `G=G_m`, `μ=id` and `b=π⁻¹`, the right-frame component torsor has Weil action through `rec_HS`. Inertia acts through the Lubin–Tate character, and the Frobenius lift fixing the Lubin–Tate extension acts by `π⁻¹`, of valuation `−1` and component shift `+1`. For `E/ℚ_p` finite and `u∈O_E^×`, `rec_HS(Art_ar(u))=u⁻¹`; for `E=ℚ_7`, a unit reducing to a generator of `𝔽_7^×` and a character with `χ(u)` of order three give `χ(rec_HS(Art_ar(u)))=χ(u)⁻¹≠χ(u)`.


### HS2.19 — Integral local Shimura varieties of quasi-parahoric models

Let `G` be a connected reductive group over `ℚ_p` and `𝒢` a quasi-parahoric model of `G`: a smooth
open subgroup scheme of the full fixer `𝒢_x` of a point `x` of the extended building that contains
its connected parahoric `𝒢°_x` (**ReductiveGroupsPartII**, §RG2.3.3, *bruhat-tits-group-scheme* and
*parahoric-group-scheme*). Its special fibre may be disconnected, and `𝒢(ℤ_p)` is a quasi-parahoric
level of §RG2.3.4 (*quasi-parahoric*). Let `μ` be a minuscule cocharacter with local reflex field
`E`, `k` an algebraic closure of the residue field of `E`, and `M^v_(𝒢,μ)` the v-sheaf local model:
the closure of the generic Schubert bound of `μ` in the integral Grassmannian of `𝒢`. It equals that
of `𝒢°_x` (**GeometricSatakeAndFusion**, §0.32), which is the integral local model of §4.17 for
`𝒢°_x`.

1. Extend the framed shtukas of HS2.1 to `𝒢`, and define, for `b∈G(Q̆_p)` with `[b]` in `B(G,μ⁻¹)`,
   the integral local Shimura variety `M^int_(𝒢,b,μ)` over `Spd O_Ĕ`: framed `𝒢`-shtukas with one
   leg bounded by `μ`, with its base point and universal `𝒢`-shtuka. It is a prekimberlite
   (**DiamondsAndVStacksPartII**, §D9.6) whose reduction is the affine Deligne–Lusztig variety
   `X_𝒢(b,μ⁻¹)`: the perfect subscheme of the Witt vector affine Grassmannian of `𝒢`
   (**GeometricSatakeAndFusion**, §0.31) whose `k`-points are the cosets `g𝒢(Z̆_p)` with
   `g⁻¹bσ(g)` in `𝒢(Z̆_p)Adm(μ⁻¹)𝒢(Z̆_p)` (§0.37). The purity of item 2 extends Gleason's proof for
   parahoric models to `𝒢`. Its generic fibre over `Spd Ĕ` is the disjoint union, over the classes
   `β` of `Π_𝒢=ker(H¹(ℤ_p,𝒢)→H¹(ℚ_p,G))`, of the local Shimura varieties of HS2.10 at the levels
   `𝒢_β(ℤ_p)`. Here `𝒢_β` is the inner twist of `𝒢` by a `𝒢`-torsor of class `β`, a quasi-parahoric
   model of `G` well defined up to `G(ℚ_p)`-conjugacy because `β` is trivial over `ℚ_p`. When `Π_𝒢`
   is trivial, for instance when `𝒢` is parahoric, the generic fibre is the local Shimura variety at
   the level `𝒢(ℤ_p)`.
2. Purity for `𝒢`-torsors: for an algebraically closed nonarchimedean field `C` of characteristic
   `p` with open bounded valuation ring `C⁺` and pseudo-uniformizer `ϖ`, and for products of such
   points, every `𝒢`-torsor over `Spec W(C⁺)∖V(p,[ϖ])` extends to `Spec W(C⁺)` and is trivial.
3. To a de Rham pro-étale `𝒢(ℤ_p)`-torsor bounded by `μ` over a smooth `E`-scheme `X` attach its
   `𝒢`-shtuka over `X^♢` with one leg bounded by `μ`, compatibly with change of group; and a
   pro-étale torsor over a smooth connected `X` that is de Rham at one classical point is de Rham.
   The torsor is bounded by `μ` when, at every classical point, its Hodge filtration has type `μ⁻¹`
   and its Hodge–Tate filtration type `μ`, as at the points of the cell of type `μ` in HS2.11; for
   `G=G_m` and `μ(z)=z`, the torsor of bases of `ℤ_p(1)` is bounded by `μ`.
4. For `X` normal, flat, separated and of finite type over `O_E`, a homomorphism between the
   restrictions to the generic fibre of two `𝒢`-shtukas over `X` extends uniquely over `X`.
5. For `p>2` and `(G,{μ})` of abelian type, the formal completion of `M^int_(𝒢,b,μ)` at a `k`-point
   `x`, in the sense of **DiamondsAndVStacksPartII**, §D9.8, is isomorphic to the formal completion
   at a `k`-point `y` of the v-sheaf local model `M^v_(𝒢,μ)`, where `y` is obtained from a
   trivialization of the `𝒢`-torsor underlying the shtuka at `x`. Here `(G,{μ})` is of abelian type
   when it has a central lift of Hodge type: a reductive `G₁` over `ℚ_p` with an embedding
   `G₁↪GL_h` carrying `μ₁` to `z↦diag(z,…,z,1,…,1)`, and an isomorphism
   `(G₁^ad,{μ₁^ad})≅(G^ad,{μ^ad})`.
6. For a homomorphism `f:G→G′` carrying centre to centre and inducing an isomorphism of adjoint
   groups, extended to quasi-parahoric models `𝒢→𝒢′` whose neutral components belong to the same
   point of the common adjoint building, with `b′=f(b)` and `{μ′}={f∘μ}`, `f` induces an isomorphism
   from the formal completion of `M^int_(𝒢,b,μ)` at `x` onto that of `M^int_(𝒢′,b′,μ′)` at `f(x)`,
   after base change of the reflex rings.

No statement about a global Shimura variety or its integral model is part of this section; the
scheme representative of `M^v_(𝒢,μ)` is not used.

*Needs:* HS2.1; HS2.6; HS2.10; HS2.11; HS2.13; **ReductiveGroupsPartII**, §RG2.3.4 (*quasi-parahoric*)
and §RG2.3.3 (*bruhat-tits-group-scheme*, *parahoric-group-scheme*); **DiamondsAndVStacksPartII**,
§§D9.6 and D9.8; **GeometricSatakeAndFusion**, GS0, §§0.31, 0.32 and 0.37 (Witt affine flags,
integral parahoric ind-properness, admissible loci), and GS4, §4.17 “Integral local models and
admissible special fibres”; **PadicHodgeTheory**, Layer 7 (relative de Rham objects);
**BunGAndNewtonStrata**, Layer 1 (`B(G,μ⁻¹)`).

(Sources: [PaRa26], §2.4, Definition 2.4.1, pp. 7–8; Lemma 3.1.1, p. 12; Propositions 3.2.1–3.2.2,
pp. 12–13; Proposition 3.3.1 and §3.4, pp. 14–15; Theorem 4.5.1, p. 29; Definitions 2.1.1 and
2.1.3, pp. 5–6; Theorem 2.5.5, p. 9; Proposition 5.3.1, p. 35. [GLX], Theorem 3.7, p. 21, for
parahoric `𝒢`, with `λ=μ⁻¹`. [PaRa24], §2.6, Proposition 2.6.3, p. 40, and Proposition 4.1.2,
p. 77, with the rigidity theorem of Liu and Zhu cited there; Theorem 2.7.7, p. 48, and Corollary
2.7.10, p. 50; for quasi-parahoric `𝒢`, [DvHKZ], Corollary 3.3.9, p. 26, and Remark 4.1.3, p. 28.)

**Checks.**

- For `G=G_m`, `𝒢=G_{m,ℤ_p}`, `μ(z)=z` and `b=p⁻¹`, `M^int` is the constant v-sheaf `ℚ_p^×/ℤ_p^×≅ℤ`
  over `Spd O_Ĕ`, as the one-leg torus Check of HS2.1 computes on the generic fibre; the completion
  at every `k`-point is `Spd O_Ĕ`, which is the completion of the local model `M^v=Spd O_Ĕ` at its
  unique point, as 5 requires. Its reduction `X_𝒢(p⁻¹,μ⁻¹)` is the discrete `Q̆_p^×/Z̆_p^×≅ℤ`,
  since `g⁻¹p⁻¹σ(g)∈p⁻¹Z̆_p^×` for every `g`; for `b=p`, which lies in `B(G_m,μ)` and not in
  `B(G_m,μ⁻¹)`, the same condition has no solution.
- For `GL_n` and a lattice-chain stabilizer the quasi-parahoric is connected; for the norm-one torus of
  a ramified quadratic extension, the full fixer `𝒢` has special fibre with two components and the
  connected parahoric is a proper open subgroup, so 1–6 are statements about a group scheme that HS2.1
  does not cover.
- For `p` odd, let `G=Res_(ℚ_(p²)/ℚ_p)T₁` with `T₁` the norm-one torus of a ramified quadratic
  extension of `ℚ_(p²)`, so that `Ω=π₁(G)_I=(ℤ/2)²` with Frobenius swapping the factors; the full
  fixer has component group `Ω`, and let `𝒢` be the quasi-parahoric model with component group the
  diagonal. Then `Π_𝒢≅ℤ/2`: `H¹(ℤ_p,𝒢)` is the coinvariant group `diag` of the component group, and
  it dies in `H¹(ℚ_p,G)⊂Ω_σ=Ω/diag`. For `μ=0` and `b=1`, `X_𝒢(1,0)(k)=(G(Q̆_p)/𝒢(Z̆_p))^σ≅Ω/diag`
  has two points, one for each class of `Π_𝒢`; but `G(ℚ_p)=𝒢(ℤ_p)`, because the Kottwitz map sends
  `G(ℚ_p)` into `Ω^σ=diag`, so the tower at the level `𝒢(ℤ_p)` alone has one point over `Spd Ĕ`.

### HS2.20 — Component groups of full fixers and local-model maps

Let `G` be a connected reductive group over `ℚ_p`, `G^fix` the full fixer of a point of its extended
building (**ReductiveGroupsPartII**, §RG2.3.3), `G°` its relative identity component, the connected
parahoric, `π₀(G^fix)` the finite étale component group of its special fibre over `𝔽_p`, and `i` the
inclusion of the special fibre into `Spec ℤ_p`.

1. `1→G°→G^fix→i_*π₀(G^fix)→1` is an exact sequence of sheaves of groups on the big étale site of
   `Spec ℤ_p`, and the corresponding sequence of v-sheaves of groups over `Spd ℤ_p` is exact.
2. For a quasi-parahoric model `𝒢` (HS2.19) and a minuscule `μ`, let `Sht_(𝒢,μ)` be the v-stack over
   `Spd O_E` of `𝒢`-shtukas with one leg bounded by `μ`, the leg an untilt over `O_E`: the data of
   HS2.19, item 1, without the framing. Construct its local-model map
   `Sht_(𝒢,μ)→[M^v_(𝒢,μ)/𝒢^♢]` to the quotient of the v-sheaf local model by `𝒢^♢`, functorial in
   `𝒢`: a morphism `𝒢₁→𝒢₂` of quasi-parahoric models gives a 2-commutative square with the induced maps of shtuka stacks and of local models. For
   `G°→G^fix` the two local models are equal (**GeometricSatakeAndFusion**, §0.32), so the maps for
   `G°` and `G^fix` are 2-compatible. A `𝒢`-shtuka with one leg bounded by `μ` over a v-sheaf, for
   instance over the v-sheaf of a flat `O_E`-scheme, gets its local-model map by pullback.

No statement about a global Shimura variety is part of this section.

*Needs:* HS2.1; HS2.19; **ReductiveGroupsPartII**, §§RG2.3.3–RG2.3.4 (*bruhat-tits-group-scheme*,
*parahoric-group-scheme*, *quasi-parahoric*); **GeometricSatakeAndFusion**, GS0, §0.32 “Integral
parahoric ind-properness”, and GS4, §4.17 “Integral local models and admissible special fibres”.

(Sources: [PaRa26], proof of Proposition 3.2.1, p. 12; [DvHKZ], Lemma 4.3.4, p. 39, and diagram
(4.3.1), p. 37; [PaRa24], §4.9.1, p. 99.)

**Checks.**

- For `G` with connected full fixer, for instance `GL_n` at any point, `π₀(G^fix)` is trivial and 1
  says `G°=G^fix`.
- For `G=PGL₂` at the midpoint of an edge, `π₀(G^fix)=ℤ/2`, generated by the class of
  `[[0,1],[p,0]]`, and `G°` is the Iwahori group scheme: `G^fix(ℤ_p)/G°(ℤ_p)` has order two while
  `G^fix(𝔽̄_p)` has two components; on `ℤ_p`-points the map to `π₀(G^fix)(𝔽_p)=ℤ/2` is onto.

### Examples

For `G_m`, bound `1` and `b=π⁻¹`, infinite level is `Z×Spd Ĕ_∞`; replacing `b` by `π` makes it empty. At the unit level this is a family indexed by `Z`, whereas principal-unit levels retain the nontrivial Lubin–Tate extension. For the norm-one unramified quadratic torus, the nontrivial `Z/2` Kottwitz class has Newton point zero and an empty admissible locus. These Checks in HS2.1, HS2.3 and HS2.18 fix both orientation and the integral invariant.

### Dependencies

*Needs:* HS0–HS1; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.14, “Minuscule local Shimura spaces and their Hecke realization”; **RelativeFarguesFontaine**, Layers 0–4 and 6–7; **BunGAndNewtonStrata**, Layers 0–4; **VectorBundlesAndIsocrystals**, Layers 0, 5 and 6; **GeometricSatakeAndFusion**, GS0; **DiamondsAndVStacks**, D3–D6; **AdicEtaleGeometry**, A2; **AdicSpacesPartII**, R0; **ReductiveGroupsPartII**, RG2.0; **PadicHodgeTheory**, §§0.1 and 3.2–3.5; **FiniteFlatGroupsAndIntegralPadicHodgeTheory**, R07.4.13; **DiamondSixOperations**, S0; **ClassFieldTheory**, §4 Layer 9.

HS2.19–HS2.20 also use **ReductiveGroupsPartII**, §§RG2.3.3–RG2.3.4 (full fixers and quasi-parahoric models); **DiamondsAndVStacksPartII**, §§D9.6 and D9.8 (prekimberlites and their formal neighbourhoods); **GeometricSatakeAndFusion**, GS0, §§0.31, 0.32 and 0.37 (Witt affine flags, integral Grassmannians of quasi-parahoric models, admissible loci) and GS4, §4.17 (the v-sheaf local model); and **PadicHodgeTheory**, Layer 7 (relative de Rham objects).

## Layer HS3: Cohomology and smooth representations

Use the solid kernel to define completed compact support, identify it with the Hecke action, and deduce compactness and adjunctions with their level and coefficient hypotheses. Classical spaces are imported through the independent deformation-theoretic interfaces.

### HS3.1 — Twisted Satake coefficients and partial Frobenii

For `W=⊠_i V_(μ_i)`, extend the Satake sheaf from the
locus without nontrivial Frobenius collisions to the twisted bounded
Grassmannian. Construct its flat perverse ULA extension, uniquely
among flat perverse ULA extensions with that restriction. On a
twisted convolution chart it is the pullback of the twisted exterior
product. Uniqueness among all ULA objects is not the assertion.
Pull it back along each étale period map to obtain `S_W` on
`Sht_K`, and put `S'_W=𝔻(S_W)∨`.
Give target-group equivariance and compatibility with level pullback.
For one minuscule leg, normalize
`S_W=Λ[d](d/2)` and `S'_W=Λ[-d](-d/2)`.

If `F_i≠ E`, use the highest-weight representation of
`Ĝ⋊ W_(F_i)`, not a nonexistent invariant weight
for `W_E`. Its kernel is the idempotent summand of the pullback
of the kernel of its induced representation; the restriction of
representations must act functorially on sheaf endomorphisms. Half
twists use `r^(f_i)`. Define a system of partial Frobenii as a
coherent action of `∏_iφ_i^(ℤ)`, including
pairwise commutation and higher coherences. Descent identifies such
objects with sheaves over `∏_iDiv¹_(F_i)`.
Continuous Weil equivariance requires that the descended object lie
in the lisse equivariant subcategory; the cohomology comparison
below proves this for `C_K`.

*Needs:* §HS0.5, §HS2.9, §HS1.9, §HS2.7, §HS1.1; **GeometricSatakeAndFusion**, GS3; **GeometricSatakeAndFusion**, GS0, “Open cells, action truncation and minuscule flags”; **DiamondSixOperations**, S3; **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality”.

(Sources: [FS], IX.3, paragraph before Proposition IX.3.2, p. 326; Proposition IX.3.2, p. 326; [SW], Definition 23.4.1, p. 221.)

Provide the following API.

- `S_W` on `Gr^tw_{G,∏_iSpd F̆_i,≤μ•}`: the unique flat perverse universally locally acyclic extension of the Satake sheaf of `W=⊠_iV_{μ_i}` from the complement of the Frobenius-twisted partial diagonals.
- On the complement of the twisted diagonals `S_W` is the Beilinson–Drinfeld Satake sheaf of `W`; restriction to this locus is fully faithful on flat perverse universally locally acyclic sheaves on `Gr^tw`, so `S_W` is determined by its restriction.
- On the chart around the diagonal twisted by `φ^m`, `m≠0`, `S_W` is the pullback under the partial Frobenius of the twisted external product of the `S_{V_{μ_i}}` on the convolution Schubert variety.
- For `I` a singleton, `Gr^tw=Gr_{G,Spd F̆,≤μ}` and `S_W=S_{V_μ}`; for minuscule `μ`, `S_W=Λ[d](d/2)` with `d=⟨2ρ,μ⟩`.
- For fixed `μ•`, an endomorphism of the representation `W=⊠_iV_{μ_i}` of `∏_i(Ĝ⋊W_{F_i})` induces an endomorphism of `S_W` on `Gr^tw_{≤μ•}`, compatibly with identities and composition: it acts on the Satake sheaf off the twisted diagonals and extends uniquely by the full faithfulness of the restriction. Maps between representations with different bounds are not defined here, since `S_W` is constructed only for exterior tensor products of highest-weight representations, on the Schubert variety of their bounds.
- `S′_W=D(π_K^*S_W)∨` on `Sht_{G,b,μ•,K}`, `D` relative to `∏_iSpd F̆_i`, `∨` the solid dual.
- For `K′≤K` with `π:Sht_{K′}→Sht_K` one has `π^*S′_{W,K}=S′_{W,K′}`, compatibly with composition of level maps and with the action of `J_b(E)`.
- For one minuscule leg `S′_W=Λ[−d](−d/2)`, `d=⟨2ρ,μ⟩`.
- For `W` trivial, `S_W=S′_W=Λ`.
- If `ℓ^nΛ=0` then `f_{K♮}(S′_W⊗B)≃Rf_{K!}(S_W⊗B)` for `B∈D_ét(Sht_K,Λ)` (FS VII.5.2), so `S′_W` is the kernel whose relative homology is compactly supported cohomology with coefficients `S_W`.
- For `A∈D_■(X×∏_iSpd F̆_i,Λ)`: an action of `∏_iφ_i^Z` on `A` covering the action on the base, i.e. isomorphisms `F_i:φ_i^*A≃A` commuting up to the coherences of a group action.
- Objects with partial Frobenii are equivalent, by pullback, to objects of `D_■(X×∏_iSpd F̆_i/φ_i^Z,Λ)`.
- `D_lis(X,Λ)^{B∏_iW_{F_i}}` is a full subcategory of `D_■(X×∏_iSpd F̆_i/φ_i^Z,Λ)` (HS1.9); objects in it are those with a continuous `∏_iW_{F_i}`-action.

**Checks.**

- For `G=GL_n` over `Q_p`, one leg, `μ=(1,0,…,0): Gr_{≤μ}` is the diamond of `P^{n−1}` over `Spd Q̆_p`, `d=n−1`, `S_W=Λ[n−1]((n−1)/2)`, its relative Verdier dual is again `Λ[n−1]((n−1)/2)`, and `S′_W=Λ[1−n]((1−n)/2)`. For `n=1` both are `Λ`.
- For `G=T` a torus, any finite `I` and `μ•: Gr^tw_{T,≤μ•}→∏_iSpd F̆_i` is an isomorphism and `S_W=S′_W=Λ` in degree `0` on the whole base, including the Frobenius-twisted diagonals.
- For `G=GL_2` over `Q_p`, `μ_1=(1,0)`, `μ_2=(0,−1)`. Over a geometric point with `S_1♯=φ^m(S_2♯)`, `m≠0`, the fibre of `Gr^tw_{≤μ•}` is the convolution variety of `Gr_{μ_1}` and `Gr_{μ_2}`, a `P¹`-bundle over `P¹`, and `S_W` restricts to `Λ[2](1)`. Over a point of the diagonal `S_1♯=S_2♯` the fibre is the singular Schubert variety `Gr_{≤(1,−1)}` and `S_W` restricts to `Rm_*(Λ[2](1))`, `m` the convolution map, whose stalk at the point `Gr_{(0,0)}` is `RΓ(P¹,Λ)[2](1)`, of total rank `2`.
- For `I` a singleton there are no twisted diagonals, `Gr^tw` is the Schubert variety `Gr_{G,Spd F̆,≤μ}` and `S_W` is the Satake sheaf of `V_μ`, with no extension step.
- For `X` a point and `I` a singleton, the partial Frobenius structures on `A=Λ` over `Spd F̆` are the isomorphisms `F=u·id` with `u∈Λ^×`; `F=id` descends to the constant sheaf on `Spd F̆/φ^Z`, and for `u≠1` the descended rank-one object is not constant. For `I={1,2}` a pair `(F_1,F_2)` with `F_1∘φ_1^*(F_2)≠F_2∘φ_2^*(F_1)` is not a system of partial Frobenii.

### HS3.2 — Completed compact support and tower complexes

For any compact open level, define `C_K=f_(K♮)S'_W` over
`[*/J_b(E)]` times the product of reflex bases. The coefficient
sheaf is ULA of bounded Tor-amplitude. If `ℓ^nΛ=0`,
prove `C_K≃ Rf_(K!)S_W`. For every coefficient map give
`C_(K,Λ)⊗^(L■)_ΛΛ' ≃ C_(K,Λ')`. Rational coefficients are obtained by
inverting `ℓ` in the completed integral object.

Specify classical compact support by
`RΓ_c(M,ℤ_ℓ)= colim_U Rlim_mRΓ_c(U,ℤ/ℓ^m)`
over quasicompact opens. Complete at each open before extending
coefficients and taking the open-exhaustion colimit. Inverting
`ℓ` in the torsion system before completing gives zero.
For one minuscule leg over `ℚ_p`, the classical
comparison identifies the geometric fibre of `C_K` with
`RΓ_c(M_(K,C),Λ)[d](d/2)`.

Finite étale transitions give trace and pullback through their two
adjunctions. Define `C_∞=colim_K C_K` along
pullback, with commuting source and target actions. The source
action is smooth: each image from level `K` is fixed by `K`.
For pro-`p` `K`, prove `C_K≃ C_∞^K` using
averaging idempotents at normal refinements. This is not an inverse
limit along traces. The smoothness of the target action follows
from its lisse Hecke realization below.

*Needs:* §HS2.6, §HS1.2, §HS3.1, §HS1.10, §HS2.17, §HS2.10, §HS2.9; **ClassicalAdicEtaleCohomology**, §§8.1–8.6 and 9.4–9.7; **AdicCoefficientsAndComparisons**, L0; **EnhancedDerivedSheaves**, E5:abstract; **VStackSheavesAndLisseCategories**, VS2; **DiamondSixOperations**, S5; **DiamondSixOperations**, S4; **SmoothRepresentationsOfLocalGroups**, §§SR.0d.1–SR.0d.2; **SmoothRepresentationsOfLocalGroups**, SR.1.

(Sources: [FS], IX.3, definition before Theorem IX.3.1, p. 324; IX.3, paragraph before Proposition IX.3.2, p. 326; Proposition VII.5.2, p. 265; Proof of Theorem IX.3.1, p. 324.)

Provide the following API.

- `C_K=f_{K♮}S′_W∈D_■([*/J_b(E)]×∏_iSpd F̆_i,Λ)` for `f_K:Sht_{G,b,μ•,K}→∏_iSpd F̆_i` and `S′_W=D(S_W)∨`.
- If `ℓ^nΛ=0` then `C_K≃Rf_{K!}S_W`; more generally `f_{K♮}(S′_W⊗B)≃Rf_{K!}(S_W⊗B)` for `B∈D_ét(Sht_K,Λ)` (FS VII.5.2).
- For a map `Λ→Λ′` of `Z_ℓ[r]`-algebras, `C_{K,Λ}⊗^{L■}_ΛΛ′≃C_{K,Λ′}`.
- For a partially proper rigid space `M` over `C: RΓ_c(M,Z_ℓ)=colim_U Rlim_m RΓ_c(U,Z/ℓ^m)` over quasicompact opens `U`, and `RΓ_c(M,Λ)=RΓ_c(M,Z_ℓ)⊗^L_{Z_ℓ}Λ`.
- `RΓ_c(M,Z_ℓ)⊗^L Z/ℓ^n≃colim_U RΓ_c(U,Z/ℓ^n)`, the compactly supported cohomology of `M` with `Z/ℓ^n`-coefficients.
- For one minuscule leg over `Q_p`, `C_K=f_{K♮}Λ[−d](−d/2)`, and its geometric fibre is `RΓ_c(M_{K,C},Λ)[d](d/2)`, `d=⟨2ρ,μ⟩` (the second identification is the statement of HS3.3, which rests on this node).
- For `K′≤K`, `tr_{K′,K}:C_{K′}→C_K`, with `tr_{K,K}=id` and `tr_{K′,K}∘tr_{K″,K′}=tr_{K″,K}`.
- For `K′≤K`, `pull_{K,K′}:C_K→C_{K′}`, with `pull_{K,K}=id` and `pull_{K′,K″}∘pull_{K,K′}=pull_{K,K″}`.
- `J_b(E)` acts on `Sht_K` over `∏_iSpd F̆_i`, so `C_K` lives over `[*/J_b(E)]`; `tr` and `pull` are `J_b(E)`-equivariant; `g∈G(E)` induces `C_K≃C_{gKg⁻¹}` compatibly with `tr` and `pull`.
- `C_∞=colim_K C_K` along `pull`, over compact open `K` (equivalently over open pro-`p K`), with its commuting smooth actions of `G(E)` and `J_b(E)`.
- For `K` open pro-`p` the canonical map `C_K→C_∞` identifies `C_K` with `(C_∞)^K`, the colimit over the open normal subgroups `K′` of `K` of the summands `e_{K/K′}C_{K′}`, `e_{K/K′}=[K:K′]⁻¹Σ_{γ∈K/K′}γ^*`.
- `C_K` is the pullback to `∏_iSpd F̆_i` of `i^{b*}T_W(j_!c-Ind_K^{G(E)}Λ)` (proved in HS3.4, which rests on this node).
- For `G=T` a torus over `Q_p`, one leg `μ` and `b` the class with `κ(b)=−μ♮`, the geometric fibre of `C_K` is `c-Ind_K^{T(Q_p)}Λ` in degree `0`; for every other class `b` the tower is empty and `C_K=0`.

**Checks.**

- For `E=Q_p`, `G=T` a torus, one leg `μ∈X_*(T)`, `b` with `κ(b)=−μ♮` (the class for which the tower is nonempty), `K⊂T(Q_p)` compact open: the geometric fibre of `Sht_{T,b,μ,K}` is the discrete set `T(Q_p)/K`, `d=0`, `S′_W=Λ`, and the geometric fibre of `C_K` is `Λ[T(Q_p)/K]=c-Ind_K^{T(Q_p)}Λ` in degree `0`, the finitely supported functions on `T(Q_p)/K` with `J_b(Q_p)=T(Q_p)` acting by translation; it is not the module of all functions on `T(Q_p)/K`.
- For `E=Q_p`, one leg with `μ=0`: for `b=1`, `Sht_{G,1,0,K}=G(Q_p)/K×Spd Q̆_p` and `C_K=Λ[G(Q_p)/K]=c-Ind_K^{G(Q_p)}Λ` in degree `0`, constant along `Spd Q̆_p`, with `J_1(Q_p)=G(Q_p)` acting by left translation; for `[b]≠1` the space is empty and `C_K=0`.
- For `G=GL_2` over `Q_p`, `μ=(1,0)`, `b` basic with `κ(b)=−1`, `K=GL_2(Z_p): M_{K,C}` is a disjoint union, indexed by `Z`, of open unit discs and `d=1`. Then `RΓ_c(M_{K,C},Z_ℓ)=⊕_Z Z_ℓ(−1)[−2]`, `f_{K♮}Z_ℓ=⊕_Z Z_ℓ` in degree `0`, and the geometric fibre of `C_K` is `⊕_Z Λ(−1/2)[−1]`; as a representation of `J_b(Q_p)=D^×` (`D` the quaternion division algebra) it is `c-Ind_{O_D^×}^{D^×}Λ(−1/2)[−1]`.
- For `G=G_m` over `Q_p`, `μ(z)=z`, `b` with `κ(b)=−1`, `K=Z_p^×`, `Λ=Z_ℓ[r]`: the geometric fibre of `C_K` is `⊕_Z Λ`. It is not the `ℓ`-adic completion of `⊕_Z Λ`, which is what the limit over `m` taken after the colimit over `U` gives and which contains `Σ_{n≥0}ℓ^nδ_n`; and `C_K` for the coefficient ring `Λ[1/ℓ]` is `⊕_Z Λ[1/ℓ]`, not `0`, which is what inverting `ℓ` before the limit over `m` gives.
- For `Λ=Z/ℓ^n[r]` and one minuscule leg over `Q_p: C_K=Rf_{K!}(Λ[d](d/2))`, whose geometric fibre is `RΓ_c(M_{K,C},Λ)[d](d/2)`; it is not `RΓ_c(M_{K,C},Λ)[3d](3d/2)`, which is what `f_{K♮}` applied to `S_W` instead of `S′_W` gives.
- For `E=Q_p`, `b=1`, one leg with `μ=0: pull` sends `1_{gK}` to `Σ_{k∈K/K′}1_{gkK′}` and `tr` sends `1_{gK′}` to `1_{gK}`; `C_∞` is the space `C_c^∞(G(Q_p),Λ)` of locally constant compactly supported functions with `G(Q_p)×G(Q_p)` acting by left and right translation, and `(C_∞)^K=Λ[G(Q_p)/K]=C_K`. The inverse limit of the `Λ[G(Q_p)/K]` along `tr` is not a smooth representation: for `G(Q_p)` replaced by an infinite compact open subgroup it is the completed group algebra, in which the Dirac measure at `1` is fixed by no open subgroup.

### HS3.3 — Classical compact support and the dimension shift

Take a minuscule nonempty datum over `ℚ_p`, its smooth
partially proper rigid `M_K`, completed algebraic closure
`C/F̆`, and dimension `d`. For every quasicompact open
`j:U↪ M_(K,C)` and every `m≥1`, prove that
classical `RΓ_c(U,ℤ/ℓ^m)` agrees with the diamond
`Rf_(K!)(j_!ℤ/ℓ^m)`. Require compatibility in the open,
the coefficient exponent and finite étale trace. Prove the compatible
dualizing comparison `Rf_K^!ℤ/ℓ^m ≃ℤ/ℓ^m[2d](d)`.

Deduce `f_(K♮)ℤ_ℓ≃ RΓ_c(M_(K,C),ℤ_ℓ)[2d](d)`, and the corresponding
formula after derived extension to `Λ`. The identifications
are equivariant for `J_b(ℚ_p)` and `W_F`, and commute
with level trace and pullback. This comparison depends on the
compactification and dualizing contracts as well as the equivalence
of étale sites.

*Needs:* §HS2.10, §HS3.2, §HS2.18; **DiamondsAndVStacks**, D6; **ClassicalAdicEtaleCohomology**, §§8.1–8.6 and 9.4–9.7; **DiamondSixOperations**, S3; **DiamondSixOperations**, S1; **AdicCoefficientsAndComparisons**, L0; **DiamondSixOperations**, S5; **DiamondSixOperations**, S4.

(Sources: [FS], IX.3, before Theorem IX.3.1, p. 324; Proof of Theorem IX.3.1, p. 324; [SW], Theorem 10.4.2, p. 81; 24.1, after Proposition 24.1.2, p. 225.)

### HS3.4 — Hecke action realizes shtuka cohomology

Let `j:Bun_G¹=[*/G(E)]↪Bun_G`
and `i^b` be the target stratum. Use its lisse equivalence with
`D(J_b(E),Λ)`, including the vanishing of the positive
Banach–Colmez automorphism kernel for nonbasic `b`. Prove that
the pullback to the reflex bases of
`i^(b*)T_W(j_!c-Ind_K^(G(E))Λ)` is `C_K`.
When weights have larger reflex fields, `T_W` means the
idempotent summand of the restriction of the induced Hecke operators,
as specified in the coefficient construction.

The comparison is equivariant for both group actions and carries
the compact-induction level maps to cohomological trace and pullback.
It endows `C_K` with partial Frobenii and descent whose geometric
fibre is a smooth `J_b(E)`-representation complex with a continuous
`∏_iW_(F_i)`-action. Construct the map from the shtuka tower
to the ordinary Hecke-fibre quotient: off nontrivial Frobenius
diagonals it is an isomorphism, while on a collision it forgets
intermediate modifications and is convolution on the period charts.
Use the kernel's convolution comparison to obtain the cohomological
identification across those loci. For one minuscule leg the kernel
is `Λ[-d](-d/2)`, giving the classical normalization
`RΓ_c(M_(K,C),Λ)[d](d/2)` over `ℚ_p`.

For finite `E/ℚ_p`, one leg and minuscule `μ`, this identification with its
`[d](d/2)` normalization is AutomorphicGaloisRepresentationsPartII §AG2.6.14's
`localShimuraHeckeRealization`, read through the adapter of HS2.9: the supplier's
`T_μ` is `T_W` for the highest-weight representation `W` of weight `μ`, its shift and
twist are those fixed by `d_μ=⟨2ρ,μ⟩=d`, its coefficient ring is a `ℤ_ℓ[r]`-algebra
`Λ` as here, and its `localShimuraCohomology` is Huber's compact support in the
completion order of Huber compact support (completion on each quasicompact open before
the open colimit). The targets here are arbitrary legs and bounds, every local field,
nonminuscule kernels, the solid object `C_K` and its comparison across Frobenius
collisions.

*Needs:* **AutomorphicGaloisRepresentationsPartII**, §§AG2.6.12, AG2.6.14, “Minuscule local Shimura spaces and their Hecke realization” and “Bundle strata, lisse categories and the geometric Hecke action”; §HS2.4, §HS3.1, §HS1.2, §HS3.2, §HS2.7, §HS2.9, §HS2.6, §HS1.9, §HS2.2, §HS3.3; **VStackSheavesAndLisseCategories**, VS4; **SmoothRepresentationsOfLocalGroups**, SR.2; **GeometricSatakeAndFusion**, GS3; **VStackSheavesAndLisseCategories**, VS2.

(Sources: [FS], Proof of Proposition IX.3.2, p. 326; Proof of Proposition IX.3.2, p. 327; Proof of Theorem IX.3.1, p. 324; IX.7.3, proof of Theorem IX.7.4, p. 338; [SW], Proposition 23.3.1, p. 218.)

### HS3.5 — Local Shimura cohomology: smoothness and finiteness

For a nonempty minuscule datum over `ℚ_p`, prove that
`RΓ_c(M_(K,C),ℤ_ℓ)` is a smooth
`J_b(ℚ_p)`-representation complex with continuous
condensed `W_F`-action for every compact open `K`. For
pro-`p` `K`, prove compactness in
`D(J_b(ℚ_p),ℤ_ℓ)`, equivalently membership
in the thick subcategory generated by compact inductions from
open pro-`p` subgroups. For all compact open levels, prove finite
generation of each smooth cohomology representation, using the
integral noetherian Hecke-algebra theorem and Hochschild–Serre from
an open normal pro-`p` refinement.

The pro-`p` condition cannot be removed from compactness. For
`G=𝔾_m`, `μ=1`, `K=ℤ_p^×`, and
`ℓ∣ p-1`, the degree-zero complex is
`c-Ind_(ℤ_p^×)^(ℚ_p^×) ℤ_ℓ`, which is not compact. Nor does compactness
give finite `ℤ_ℓ`-rank: these compact inductions
have infinite rank when the coset space is infinite.

Smoothness of the `J_b(ℚ_p)`-action, continuity of the `W_F`-action and compactness for
pro-`p` `K` are the `E=ℚ_p` case of AutomorphicGaloisRepresentationsPartII §AG2.6.14's
`localShimuraCohomology`, through the adapter of HS2.9. The target here is finite
generation of each cohomology representation at every compact open level.

*Needs:* **AutomorphicGaloisRepresentationsPartII**, §AG2.6.14, “Minuscule local Shimura spaces and their Hecke realization”; §HS3.4, §HS3.3, §HS1.5, §HS1.9; **VStackSheavesAndLisseCategories**, VS4; **SmoothRepresentationsOfLocalGroups**, SR.2; **SmoothRepresentationsOfLocalGroups**, SR.6.

(Sources: [FS], Theorem IX.3.1, p. 324; IX.3, sentence after Theorem IX.3.1, p. 324; IX.3, first paragraph, p. 324; [SW], Definition 24.1.1, p. 225; [DHKM], Theorem 1.1 and Theorem 1.2, p. 1; Corollary 1.4, p. 2; Lemma 3.1, p. 9; Remark 3.6, p. 11.)

### HS3.6 — Compactness with arbitrary Satake bounds

For every local field `E`, arbitrary `b` and finite tuple
of cocharacters, prove that `C_K` is compact in
`D(J_b(E),Λ)` for open pro-`p` `K`, after forgetting
the Weil action. This is the consequence of the Hecke realization
and the compact-preserving action on compact induction. The
coefficient is the solid Satake kernel; a general non-minuscule
bound gives no compactness assertion for constant coefficients.
For one minuscule leg over `ℚ_p`, recover the classical
compact-support statement with its dimension shift.

Test the level hypothesis on `G=𝔾_m`, zero bound,
`b=1`, `K=𝓞_E^×`, and
`Λ=𝔽_ℓ` with `ℓ∣ q-1`: the complex
is `c-Ind_(𝓞_E^×)^(E^×) 𝔽_ℓ`, which is not compact. Thus source assertions
printed for every compact open level are used here with the
pro-`p` hypothesis.

*Needs:* §HS3.4, §HS1.5; **SmoothRepresentationsOfLocalGroups**, SR.2; **VStackSheavesAndLisseCategories**, VS4.

(Sources: [FS], Proposition IX.3.2, p. 326; Proof of Proposition IX.3.2, p. 327; Proposition VII.7.4, p. 273.)

### HS3.7 — Level trace, pullback and index normalization

For `K'⊂ K`, define `pull:C_K→ C_(K')`
and `tr:C_(K')→ C_K` from the finite étale
adjunctions. Prove `tr pull=[K:K']id`;
if `K'` is normal, prove
`pull tr=∑_(γ∈ K/K')γ^*`.
Establish transitivity, conjugation compatibility and equivariance
for the target group and partial Frobenii. Under the Hecke comparison,
trace sends `1_(gK')` to `1_gK` on compact inductions, while
pullback sends `1_gK` to `∑_(k∈ K/K')1_(gkK')`.
Derived reciprocity identifies their contravariant effects with
inclusion of invariant complexes and corestriction.

When the index is a unit, its inverse times trace retracts pullback,
and its inverse times `pull tr` is the
averaging idempotent cutting out `C_K`. For pro-`p` `K`
the index is a power of `p` and hence invertible. In general
it need not be: the Iwahori index in `GL_2(ℤ_p)`
is `p+1`. Use pullback for the colimit of `C_K`, and the
maps induced by trace for the colimit of `RHom(C_K,ρ)`.

*Needs:* §HS2.6, §HS3.4, §HS3.2, §HS3.1, §HS2.9; **SmoothRepresentationsOfLocalGroups**, SR.1; **DiamondSixOperations**, S3; **VStackSheavesAndLisseCategories**, VS2.

(Sources: [SW], 23.3, text between Proposition 23.3.1 and Corollary 23.3.2, p. 219; After Corollary 23.5.3, p. 224.)

### HS3.8 — Hecke adjunction, admissibility and duality

For `ρ∈ D(J_b(E),Λ)`, define
`X(ρ)=i^(1*)T_(W∨)(Ri^b_*[ρ])`, including its
`∏_iW_(F_i)`-action. For every pro-`p` level, prove
`RHom_(J_b(E))(C_K,ρ)≃ X(ρ)^K`.
The map induced by trace is inclusion of invariants; their colimit
is `X(ρ)` without an extra shift. For admissible `ρ`,
meaning perfect invariants at every open pro-`p` target level,
prove perfectness of these complexes and admissibility of
`X(ρ)`. For a minuscule `ℚ_p` datum, rewriting
this with classical `RΓ_c` inserts `[d](d/2)`.
Perfectness can fail at a non-pro-`p` level: the trivial torus
datum and trivial `𝔽_ℓ`-representation give
`RΓ(𝓞_E^×,𝔽_ℓ)` when
`ℓ∣ q-1`.

For admissible `ρ` and smooth dual `ρ∨`, prove
`X(ρ)≃𝔻_lis (i^(1*)T_(sw^*W)(i^b_![ρ∨]))` when `b`
is basic. For arbitrary `b`, insert
`[ρ∨]⊗ i^(b!)Λ` inside the extension.
The stratum dualizing object is invertible and concentrated in
cohomological degree `2⟨2ρ_G,ν_b⟩`, including
its character; it need not be a trivial equivariant shift. For
`Λ=ℚ̄_ℓ` and finite-length smooth
`ρ`, prove that `X(ρ)` is bounded with finite-length
cohomology, hence compact.

For general coefficients, compactness of `X(ρ)` follows
when `Ri^b_*[ρ]` restricts to a compact object on a
quasicompact open containing the finitely many strata reachable
from the trivial bundle within the given bounds. Retain this
hypothesis. [HHS] supplies compact stalks for compact `ρ`
in its torsion-coefficient range; it does not prove the assertion
for every `Λ`. Perfectness at each level is also not
finite generation of the entire colimit over `Λ`: for
the trivial weight and `b=1`, `X(ρ)=ρ`.

For finite `E/ℚ_p`, one leg and minuscule `μ`, the adjoint formula through
`T_{W∨}`, with `W∨` of highest weight `μ^∨=−w₀μ`, and its finite-length consequence over
`ℚ̄_ℓ` are AutomorphicGaloisRepresentationsPartII §AG2.6.14's adjoint formula for
`localShimuraCohomology`, through the adapter of HS2.9 and the `[d](d/2)` normalization of
HS3.4. The targets here are arbitrary legs and bounds, every local field, admissibility,
the duality formulas and the general-coefficient compactness criterion.

*Needs:* **AutomorphicGaloisRepresentationsPartII**, §AG2.6.14, “Minuscule local Shimura spaces and their Hecke realization”; §HS3.6, §HS1.7, §HS3.4, §HS1.5, §HS1.6, §HS3.7; **SmoothRepresentationsOfLocalGroups**, §§SR.0d.1–SR.0d.2; **SmoothRepresentationsOfLocalGroups**, SR.1; **SmoothRepresentationsOfLocalGroups**, SR.2; **SmoothRepresentationsOfLocalGroups**, SR.3; **VStackSheavesAndLisseCategories**, VS4; **VStackSheavesAndLisseCategories**, §VS4.0; **BunGAndNewtonStrata**, §§3.10–3.11 and 3.18; **VStackSheavesAndLisseCategories**, VS5; **VStackSheavesAndLisseCategories**, VS3; **VStackSheavesAndLisseCategories**, VS2.

(Sources: [FS], IX.3, after the proof of Theorem IX.3.1, p. 325; IX.3, p. 325; Proposition IX.3.2, p. 326; Proposition VII.7.9, p. 275; [HHS], Theorem 1.3.1, p. 6; Theorem 7.1.4 and its proof, pp. 60–61; footnote 1, p. 2; [HI], Proposition 4.1, p. 24, with Proposition 1.1 (= Proposition 3.18), p. 2 (torsion coefficients, p. 7).)

### HS3.9 — Comparison with independent classical RZ towers

This target compares supplied classical spaces; their independent deformation
functor and integral representability are part of the comparison hypotheses
below, while the stated classical tower cases use the named suppliers. For a `p`-divisible
group `𝕏/k` of height `n` and dimension `d`,
use the Berkeley covariant normalization: the étale example has
Frobenius `σ`, the multiplicative example `p⁻¹σ`.
Thus `b` has slopes in `[-1,0]`, `κ(b)=-d`, and
the bound is `μ=(1^d,0^(n-d))`. The convention in which
`Lie 𝕏=M/VM` uses Frobenius `pbσ`.
Identify the diamond of the independent RZ generic fibre with
`Sht_(GL_n,b,μ,GL_n(ℤ_p))`,
compatibly with periods and the tower at all compact open levels.
The map uses the modification with quotient
`i_(∞*)Lie X` and the Tate-module lattice.

The independent input in the general `GL_n` comparison is a formal scheme
representing the following deformation functor. On a test scheme over the
reflex valuation ring with locally nilpotent `p`, its points are a `p`-divisible
group `X` and a quasi-isogeny from the framing group to `X` on the reduction,
modulo isomorphisms respecting the quasi-isogeny. Assume independent
representability by a separated formal scheme locally formally of finite type,
its generic fibre, the universal Tate local system and its integral lattice,
and the crystalline comparison with the framed covariant Dieudonné module.
The formal moduli problem, rather than its proposed diamond comparison,
is the assumption. No comparison with `Sht` is part of this input.

For EL/PEL data, require a finite-dimensional semisimple
`ℚ_p`-algebra `B` with field centre, a finite
`B`-module `V`, maximal order `𝓞_B`, and a
periodic lattice chain. In the PEL case require `p≠2`,
a compatible nondegenerate alternating form and a self-dual chain.
Assume connected `G`, parahoric `𝓖=Aut(𝓛)`,
minuscule `μ` of weights `0,1`, the identity similitude
cocharacter in the PEL case, and `[b]∈ B(G,μ⁻¹)`.
Identify the generic fibre of the independent naive-local-model
admissible deformation space with the smooth local Shimura space
at `𝓖(ℤ_p)`, including the lattice torsors
and towers over its open subgroups.

In the ramified EL/PEL comparison assume the independently represented
lattice-chain deformation functor with `O_B`-action, its periodicity and
isogeny conditions, the Kottwitz determinant condition on the Lie modules
specified by the Hodge cocharacter, and, in the PEL case, compatible
quasi-polarizations with the prescribed Rosati involution. Its generic fibre
uses the naive local-model admissibility condition of [SW], §24.3; no
flatness of a naive integral local model is inferred. Assume its finite-level
Tate-lattice torsors and period maps, the integral `A_cris` comparison over
`O_C/p`, and extension of its parahoric torsor over the punctured `A_inf`
spectrum. These are the precise extra hypotheses in the general comparison;
the unramified PEL and classical EL tower cases use the independently supplied
objects named in the supplier table. For the general deformation problems
under these hypotheses, prove the period-image, group-action, transition
and compact-support identifications.

For the coefficient-field comparison, fix a finite extension `E′/ℚ_p` and
the one-embedding EL datum for `Res_(E′/ℚ_p)GL_n`. Under the corresponding
`E′`-linear deformation and relative-period-ring identifications, prove that
its tower equals the general-local-field `E′`-shtuka tower of HS2.9, with the
reflex-base map, commuting group actions and Weil descent. The intended target
is the coefficient-field shtuka comparison; it retains those identifications as
hypotheses, rather than identifying `ℚ_p`- and `E′`-period rings.

Import the classical Lubin–Tate/Drinfeld diamond/modification comparison
from **EndoscopicTransferAndUnitaryTraceComparison**, §12.17, with the
underlying towers from §§12.3–12.8. This includes all levels, both periods,
group actions, the Tate local system and Weil descent. Its one-embedding
`B=E′` height-`n` case and division-algebra case of invariant `1/n`
are applications of that supplied comparison. The new comparisons here
concern general `GL_n`, the remaining EL/PEL deformation problems and
the coefficient-field shtuka comparison with its explicit coefficient-field hypotheses.
The classical Weil-restriction comparisons are identified with `E′`-shtukas
by this latter target under those hypotheses. Their classical compact support is the
geometric fibre of `C_K[-δ](-δ/2)`, where
`δ=⟨2ρ,μ⟩`, equal to `d(n-d)` in
the `GL_n` case.

*Needs:* §HS2.10, §HS2.8, §HS3.3, §HS2.5, §HS2.4, §HS2.6; **EndoscopicTransferAndUnitaryTraceComparison**, §§12.1–12.8 and §12.17; **FiniteFlatGroupsAndIntegralPadicHodgeTheory**, R07.2; **FiniteFlatGroupsAndIntegralPadicHodgeTheory**, R07.1; **AInfCohomology**, AI.2; **IgusaVarietiesAndTorsionConcentration**, §0.11 and §0.27.

(Sources: [SW], Theorem 24.2.5, p. 227; Proof of Theorem 24.2.5, p. 227; 12.1, footnote 1, p. 99; After the proof of Theorem 24.2.5, p. 229; 24.3, before Definition 24.3.3, p. 230; Corollary 24.3.5, p. 231; Appendix to Lecture 21, after Remark 21.6.7, p. 200.)

### HS3.10 — Hecke operators between Newton strata

For arbitrary source `b'` and target `b`, let
`L_(b')=π_(b'♮)q_(b')^*` be the chart-defined left
adjoint of stratum restriction. Define
`Φ_V^(b',b)=i^(b*)T_VL_(b')` from
`D(J_(b')(E),Λ)` to
`D(J_b(E),Λ)^(BW_E^I)`, and
`C_(K')^(b',b)(V)=Φ_V^(b',b) (c-Ind_(K')^{J_(b')(E)}Λ)` for open pro-`p`
`K'`. Prove colimit preservation, compactness preservation,
naturality in `V`, and the level maps. The source Hecke algebra
acts functorially and commutes with the target and Weil actions.
Applying `Φ` to `C_c^∞(J_(b')(E),Λ)` gives the
infinite-level object with the commuting right-translation source
action; it is the colimit along the inclusions of invariant
compactly supported functions, and its level objects are obtained
by source coinvariants.

For `b'=1`, recover the preceding cohomology comparison. For
basic `b'`, the inner-form equivalence reduces it to that case
for `G_(b')`; the target class is represented by
`b''=b(b')⁻¹` for Frobenius
`g↦ b'σ(g)(b')⁻¹`, and its centralizer is `G_b`.
For every `ρ`, prove
`RHom_(J_b(E))(C_(K')^(b',b)(V),ρ) ≃(i^(b'*)T_(V∨)Ri^b_*ρ)^(K')`, perfect when
`ρ` is admissible.

For nonbasic `b'`, use `L_(b')`, retaining its chart geometry
and unipotent automorphism part. The natural map
`L_(b')M→ i^(b')_!M` is an isomorphism for basic sources,
and is not asserted to be one generally. Nor is a nonbasic
`C_(K')^(b',b)` identified here with cohomology of the ordinary
framed modification quotient. Prove instead the geometric realization through
the source chart: pull the global Hecke correspondence back to `M_(b′)`,
apply `q_(b′)^*` to the source representation, and push its Satake kernel by
relative homology along `π_(b′)` and the target projection. Show that chart
base change identifies this with `Φ`, including the full positive-unipotent
automorphism descent, its dualizing object and the compact-induction level
maps. This is the chart-weighted framed comparison. For basic
`b′` the chart reduces to the constant centralizer stack and gives ordinary
framed-modification cohomology; the nonbasic statement retains the chart
weight. ([FS], Proposition VII.7.2, p. 272, and proof of IX.7.2, p. 335.) Non-pro-`p`
source levels need not give compact objects or perfect Hom complexes.

*Needs:* §HS1.9, §HS1.5, §HS1.2, §HS0.6, §HS3.4, §HS1.3; **VStackSheavesAndLisseCategories**, VS4; **BunGAndNewtonStrata**, Layer 0; **VStackSheavesAndLisseCategories**, §VS4.0; **BunGAndNewtonStrata**, §4.7; **VStackSheavesAndLisseCategories**, VS3.

(Sources: [FS], Proposition VII.7.2, p. 272; Proposition VII.7.4, p. 273; Proof of Theorem IX.3.1, p. 324; Proof of Theorem IX.7.2, p. 335.)

Provide the following API.

- The functor `Φ^{b′,b}_V = i^{b*}∘T_V∘π_{b′♮}q_{b′}^*: D(G_{b′}(E),Λ) → D(G_b(E),Λ)^{BW_E^I}`.
- `C^{b′,b}_{K′}(V) = Φ^{b′,b}_V(c-Ind_{K′}^{G_{b′}(E)}Λ)` for `K′ ⊂ G_{b′}(E)` open pro-`p`.
- A morphism `V → V′` of representations induces a natural transformation `Φ^{b′,b}_V → Φ^{b′,b}_{V′}`, compatibly with identities and composition.
- `Φ^{b′,b}_V` commutes with all colimits.
- `Φ^{b′,b}_V` sends compact objects to compact objects; `C^{b′,b}_{K′}(V)` is compact in `D(G_b(E),Λ)` for `K′` open pro-`p`.
- For `I = ∅` and `V = 1: Φ^{b,b}_1 ≅ id`, and `Φ^{b′,b}_1 = i^{b*}π_{b′♮}q_{b′}^*`.
- For `b′ = 1: Φ^{1,b}_V(M) = i^{b*}T_V(j_!M)`, and `C^{1,b}_K(V)` is the object `T_V(j_!c-Ind_K^{G(E)}Λ)|_{Bun_G^b}` of HS3.4.
- For `b′` basic, under `Bun_G ≅ Bun_{G_{b′}}: Φ^{b′,b}_V` for `G` is `Φ^{1,b″}_V` for `G_{b′}`, `b″ = b·b′⁻¹ ∈ G_{b′}(Ĕ) = G(Ĕ)` the class of the image of `E_b`, with `(G_{b′})_{b″} = G_b`.
- `RHom_{G_b(E)}(Φ^{b′,b}_V(M), ρ) ≅ RHom_{G_{b′}(E)}(M, i^{b′*}T_{V∨}Ri^b_*ρ)`, naturally in `M` and `ρ`; for `M = c-Ind_{K′}Λ` the right side is the derived `K′`-invariants.
- `Λ[K′\G_{b′}(E)/K′]` acts on `C^{b′,b}_{K′}(V)`, commuting with `G_b(E)` and `W_E^I`.
- `C^{b′,b}_∞(V) = Φ^{b′,b}_V(C_c^∞(G_{b′}(E),Λ))` with commuting actions of `G_b(E)`, `G_{b′}(E)` and `W_E^I`; it is the colimit of the `C^{b′,b}_{K′}(V)` over open pro-`p K′`.

**Checks.**

- For `G = G_m`, `I = ∅`, `V = 1` and `K′ ⊂ E^×` open pro-`p: C^{b′,b}_{K′}(1) ≅ c-Ind_{K′}^{E^×}Λ` if `b = b′` in `B(G_m) = Z`, and `C^{b′,b}_{K′}(1) = 0` if `b ≠ b′`. Here `G_b(E) = E^× ⊂ Ĕ^×` for every representative `b ∈ Ĕ^×`, because `Ĕ^×` is commutative, and `D(G_b(E),Λ)` is identified with `D(E^×,Λ)` through this equality; two representatives of one class give the same identification.
- Assume `Λ≠0`. For `G = G_m`, `I = {∗}` and `V` the character `z ↦ z^n` of `Ĝ = G_m`, the object `C^{b′,b}_{K′}(V)` is non-zero for exactly one class `b ∈ B(G_m)`, namely the one with `κ(b) = κ(b′) − n` (`κ(b) = v_π(b)`, so that `E_b = O(−κ(b))`); for `n = 1` and `E_{b′} = O(−1)` this is the trivial class, in agreement with FS IX.7.4, where `T_std` takes a sheaf on the stratum of `O(−1/n)` to `Bun_G^1`. Its underlying object is `c-Ind_{K′}^{E^×}Λ`, under the equalities `G_b(E) = E^× = G_{b′}(E)`; this compact-induction formula remains valid for `Λ=0`.
- For `G = GL_2` over `Q_p`, `b′ = 1`, `V = std`, `K = 1 + p^m M_2(Z_p)` with `m ≥ 1`, and `b` the class with `E_b = O(1/2): C^{1,b}_K(std) ≅ RΓ_c(M_{LT,K,C},Λ)[1](1/2)`, the shifted compactly supported cohomology of the Lubin–Tate tower of height `2` at level `K`, as a complex of smooth representations of `D^×` (`D` the quaternion division algebra over `Q_p`) with `W_{Q_p}`-action.
- For `G = G_m` over `Q_p` with `p` odd, `ℓ` a prime dividing `p − 1`, `Λ = F_ℓ`, `b = b′ = 1`, `V = 1` and the compact open subgroup `K′ = Z_p^×`, which is not pro-`p: i^{1*}L_1(c-Ind_{Z_p^×}^{Q_p^×}F_ℓ) = c-Ind_{Z_p^×}^{Q_p^×}F_ℓ` is not compact in `D(Q_p^×,F_ℓ)`, because `Ext^n(c-Ind_{Z_p^×}^{Q_p^×}F_ℓ, F_ℓ) = H^n(F_p^×, F_ℓ) ≠ 0` for all `n ≥ 0`.

### Examples

For the height-two Lubin–Tate datum, `d=1` and `RΓ_c(M,Z_ℓ)=⊕_Z Z_ℓ(−1)[−2]`; the normalized geometric fibre is `⊕_Z Λ(−1/2)[−1]`. For the torus datum of HS3.2, completion on each quasicompact open followed by the open colimit gives `⊕_Z Λ`, excluding the infinite convergent sum that would occur after completing that direct sum. Trace followed by pullback has the index normalization specified in HS3.7.

### Dependencies

*Needs:* HS0–HS2; **VStackSheavesAndLisseCategories**, VS2–VS5; **SmoothRepresentationsOfLocalGroups**, SR.0d–SR.3 and SR.6; **ClassicalAdicEtaleCohomology**, §§8.1–8.6 and 9.4–9.7; **DiamondSixOperations**, S0–S5; **AdicCoefficientsAndComparisons**, L0; **EnhancedDerivedSheaves**, E5:abstract; **GeometricSatakeAndFusion**, GS3–GS4; **FiniteFlatGroupsAndIntegralPadicHodgeTheory**, R07.1–R07.2; **AInfCohomology**, AI.2; **EndoscopicTransferAndUnitaryTraceComparison**, §§12.3–12.8 and §12.17; **IgusaVarietiesAndTorsionConcentration**, §0.11 and §0.27; **AutomorphicGaloisRepresentationsPartII**, §AG2.6.14, “Minuscule local Shimura spaces and their Hecke realization”. HS3.9 states the independent general deformation-space hypotheses explicitly.

## Layer HS4: Coherent operations and comparison diagrams

Compare the imported finite-set Hecke family with condensed enrichment, then
specify its dual-leg operations and naturality in the group.

### HS4.1 — Condensed compatibility of the finite-set family

Let `T_AG^I` denote AutomorphicGaloisRepresentationsPartII §AG2.6.12's descended
finite-set action on compact lisse objects, and let `T_HS^I` denote the
restriction of HS1.2's global solid operator followed by the descent of HS1.9.
For every finite `I`, every coefficient algebra in the conventions, and every
`V∈Rep_Λ((Ĝ⋊Q)^I)`, prove that the comparison of HS1.2 induces a natural
equivalence `T_HS^I(V)≃T_AG^I(V)` of condensed `W_E^I`-equivariant
endofunctors on `D_lis(Bun_G,Λ)^ω` with the enrichment of HS1.8.
Require this equivalence on mapping anima after evaluation on every profinite
parameter space, not only on underlying object values.

Prove compatibility with the imported unit and tensor comparisons and,
for every finite-set map `a:I→J`, with representation restriction along
`(Ĝ⋊Q)^J→(Ĝ⋊Q)^I` and Weil restriction along `W_E^J→W_E^I`.
These squares commute coherently under composition of `a`, so that the
comparison is an equivalence over the finite-set coCartesian fibrations.
This is a comparison with the enriched global construction of HS1.8–HS1.9.

**Checks.**

- For `G=𝔾_m`, degree `d=0` and weights `n=1,m=−1`, both constructions
  give degrees `1` after the first operation and `0+1−1=0` after composition;
  the fused weight is `0` and gives the same degree `0`.
- For empty legs both descended functors are the identity, including on
  mapping anima; for `G=1` and the unit representation with one leg, descent
  is the identity with trivial Weil action, while the leg-space value is pullback.
- On the profinite two-point set, the condensed comparison evaluates to the
  pair of the two pointwise comparisons; the transposition exchanges the two
  entries. An agreement only on global points does not specify this naturality.

*Needs:* §HS1.2, §HS1.8, §HS1.9; **AutomorphicGaloisRepresentationsPartII**,
§AG2.6.12, “Bundle strata, lisse categories and the geometric Hecke action”.

(Sources: [FS], Propositions IX.1.1–IX.1.2, p. 320; Corollary IX.2.4,
p. 323; Theorem IX.0.1(ii)–(iii), p. 318.)

### HS4.2 — Creation, annihilation and dual-leg triangles

Use pinned Tau Ceti's `CategoryTheory.Functor.mapExactPairing` from
`TauCeti.CategoryTheory.Monoidal.Rigid.Functor`, together with
`CategoryTheory.Functor.mapExactPairing_coevaluation` and
`CategoryTheory.Functor.mapExactPairing_evaluation`, to transport an exact
pairing along the monoidal Hecke action. Its coevaluation and evaluation
formulas use the monoidal unit and tensor comparisons, and its triangle
fields give the two dual-pair identities. Include the unit-pairing formulas.

**Checks.**

- For the identity functor, the transported coevaluation equals the original
  coevaluation and the transported evaluation equals the original evaluation,
  with no exchange of `V,W`.
- For the unit pairing, creation is the inverse right unitor followed by
  the tensor square of the monoidal unit map; annihilation is the tensor
  square of the counit followed by the right unitor.
- For the identity functor on `FGModuleCat ℚ` and `V=ℚ²`, `W=V*`,
  the composite of coevaluation, symmetry and evaluation is multiplication
  by `2` on the unit. The pairing is `FGModuleCat.exactPairing`.

(Source: [FS], proof of Theorem IX.2.2, p. 323; pinned Tau Ceti,
`CategoryTheory.Functor.mapExactPairing` and its projection theorems;
Mathlib, `FGModuleCat.exactPairing`.)

Apply the monoidal action to coevaluation
`1→ V⊗ V∨` and evaluation
`V∨⊗ V→1`. Construct creation and annihilation
as `W_E`-equivariant natural transformations and prove the two
triangle identities with all associativity and unit constraints.
They give the adjunctions in both directions between `T_V`
and `T_(V∨)`.

The two-leg form `T_(V⊠ V∨)` restricts to that
pair under diagonal Weil action. Creation and the symmetrized
annihilation are invariant under `(γ,γ)`, not
under independent Weil elements. Their composite with
`(γ_1,γ_2)` depends only on
`γ_1γ_2⁻¹`; on the diagonal it is multiplication
by the rank of `V`. For general `I`, maps from and to the
unit of the restriction of `V` to the diagonal `Ĝ`
give natural transformations of underlying endofunctors, with
their representation-morphism composition identities. No Weil
equivariance is claimed for these general maps. Excursion operators
are §AG2.6.13's `excursionOperator` on the imported Hecke functor; they are not
constructed here.

*Needs:* §HS4.1, §HS1.2, §HS1.10, §HS2.18; **GeometricSatakeAndFusion**, GS3; `CategoryTheory.ExactPairing`; `CategoryTheory.Functor.Monoidal`.

(Sources: [FS], Theorem IX.2.2, proof, p. 323; Definition VIII.4.2 and the construction after it, p. 291; Definition VIII.4.2, p. 291; Proposition IX.6.5 and its proof, p. 333; Theorem IX.7.2, proof, p. 336; Corollary II.2.4 and the following discussion, p. 61; paragraph after Theorem IX.0.1, p. 318.)

Provide the following API.

- For `V ∈ Rep_Λ(Ĝ⋊Q)`: the `W_E`-equivariant natural transformation `create_V = T_coev: id ≅ T_1 → T_{V⊗V∨} ≅ T_V∘T_{V∨}`.
- For `V ∈ Rep_Λ(Ĝ⋊Q)`: the `W_E`-equivariant natural transformation `annihilate_V = T_ev: T_{V∨}∘T_V ≅ T_{V∨⊗V} → T_1 ≅ id`.
- `annihilate′_V = T_{ev∘s}: T_V∘T_{V∨} → id`, where `s: V⊗V∨ ≅ V∨⊗V` is the symmetry of `Rep_Λ(Ĝ⋊Q)`; it is the map `β: V⊗V∨ → 1`, `v⊗f ↦ f(v)`, of FS IX.6.5.
- The composite `T_V ≅ id∘T_V → (T_V∘T_{V∨})∘T_V ≅ T_V∘(T_{V∨}∘T_V) → T_V∘id ≅ T_V`, given by `create_V` and then `annihilate_V`, is the identity.
- The composite `T_{V∨} ≅ T_{V∨}∘id → T_{V∨}∘(T_V∘T_{V∨}) ≅ (T_{V∨}∘T_V)∘T_{V∨} → id∘T_{V∨} ≅ T_{V∨}`, given by `create_V` and then `annihilate_V`, is the identity.
- `create_V` and `annihilate_V` are the unit and counit of an adjunction `T_{V∨} ⊣ T_V` in `W_E`-equivariant endofunctors; with `V∨` in place of `V` and `V^{∨∨} ≅ V` one gets `T_V ⊣ T_{V∨}`. So `T_{V∨}` is both left and right adjoint to `T_V`.
- Under the fusion identification of `T_{V⊗V∨}` with `T_{V⊠V∨}` restricted to the diagonal of `W_E²: (γ,γ)∘create_V = create_V` and `annihilate′_V∘(γ,γ) = annihilate′_V` for every `γ ∈ W_E`.
- `annihilate′_V∘create_V = rank_Λ(V)·id`, an endomorphism of the identity functor; `rank_Λ(V) ∈ Λ` is the trace of `id_V`.
- For `γ_1`, `γ_2 ∈ W_E: annihilate′_V∘(γ_1,γ_2)∘create_V = annihilate′_V∘(γ_1γ_2^{-1},1)∘create_V`.
- For a finite set `I`, `V ∈ Rep_Λ((Ĝ⋊Q)^I)` and `α: 1 → V|_Ĝ` equivariant for the diagonal `Ĝ`: the natural transformation `T_α: id → T_V` of underlying endofunctors of `D_lis(Bun_G,Λ)`.
- For a finite set `I`, `V ∈ Rep_Λ((Ĝ⋊Q)^I)` and `β: V|_Ĝ → 1` equivariant for the diagonal `Ĝ`: the natural transformation `T_β: T_V → id` of underlying endofunctors.
- For `g: V → V′` in `Rep_Λ((Ĝ⋊Q)^I): T_g∘T_α = T_{g∘α}` and `T_{β′}∘T_g = T_{β′∘g}`; `T_g` commutes with the action of `W_E^I`. Hence `T_β∘(γ_i)∘T_α` is unchanged when `(V,α,β)` is replaced by `(V′, g∘α, β′)` with `β = β′∘g`.
- For `I = {1,2}`, the representation `V⊠V∨`, `α = coev` and `β = ev∘s: T_α = create_V` and `T_β = annihilate′_V`.
- For `V = 1`, `create_1` and `annihilate_1` are the unit constraints `id ≅ id∘id` of the monoidal functor `T`.
- For a map `Λ → Λ′` of `Z_ℓ[√q]`-algebras, coefficient extension carries `create_V` and `annihilate_V` to `create` and `annihilate` of `V⊗_ΛΛ′`.

**Checks.**

- For `G = GL_n`, `Q = 1` and `V` the standard representation of `Ĝ = GL_n` over `Λ: annihilate′_V∘create_V` is multiplication by `n` on the identity functor of `D_lis(Bun_{GL_n},Λ)^ω`. For `n = 2` it is `2`.
- For `G = G_m` and `V = χ_1` the standard character of `Ĝ = G_m`, so `V∨ = χ_{−1}: create` and `annihilate` are isomorphisms `id ≅ T_{χ_1}∘T_{χ_{−1}}` and `T_{χ_{−1}}∘T_{χ_1} ≅ id`, and the composite `T_{χ_1} → T_{χ_1}∘T_{χ_{−1}}∘T_{χ_1} → T_{χ_1}` is the identity.
- For `V ∈ Rep_Λ(Ĝ⋊Q)` and `γ`, `γ_1`, `γ_2 ∈ W_E: (γ,γ)∘create_V = create_V` as maps `id → T_{V⊠V∨}` of underlying endofunctors, and `annihilate′_V∘(γ_1,γ_2)∘create_V = annihilate′_V∘(γ_1γ_2^{-1},1)∘create_V`.
- For `G = G_m`, `V = χ_1`, `γ_1`, `γ_2 ∈ W_E` and a smooth character `χ: E^× → Λ^×`, regarded as an object of `D(E^×,Λ) ≅ D_lis(Bun^b_{G_m},Λ)` for any `b ∈ B(G_m)` (the natural transformations extend from the compact objects to `D_lis(Bun_{G_m},Λ)`, their Ind-completion, because the functors `T_V` commute with colimits; a character need not be a compact object): `annihilate′_V∘(γ_1,γ_2)∘create_V` acts on `χ` by the scalar `χ(rec_HS(γ_1γ_2^{-1}))`, where `rec_HS` is the right-frame geometric reciprocity map of HS2.18, including its fixed inversion relative to arithmetic `localWeilArtinEquiv`. The value is computed with the covariant transport of HS1.9: on the stratum of `L`, the leg of weight `1` identifies `L(−D)` with `L(−1)` by division by a section `s` of `O(1)` with divisor `D`; the transported section is `γ_1(s)=s·rec_HS(γ_1)`, and the automorphism `ψ_γ⁻¹` of `L(−1)` is multiplication by `rec_HS(γ_1)`, which acts on `χ` by `χ(rec_HS(γ_1))`; the leg of weight `−1` identifies `L(D)` with `L(1)` by multiplication by `s` and contributes `χ(rec_HS(γ_2))⁻¹`. Taking the pullback `g_γ^*s=s·rec_HS(γ)⁻¹` for the transported section inverts both factors and is excluded because the uniform transport of HS1.9 must be a left action of `W_E^I` for every `G`; on a torus alone both signs are homomorphisms.
- For `G = G_m`, `V = χ_1` and a smooth character `χ` of `E^×` with `χ(rec_HS(γ_0)) ≠ 1` for some `γ_0 ∈ W_E`: on the object `χ`, `(γ_0,1)∘create_V = χ(rec_HS(γ_0))·create_V ≠ create_V`. So `create_V` is not invariant under `W_E²`, only under its diagonal.
- The instance of AutomorphicGaloisRepresentationsPartII §AG2.6.13, “The parameter stack and geometric spectral action”: `E = ℚ_11`, `ℓ = 5`, `Λ = 𝔽̄_5`, `V = χ_1`, `χ` the unramified character with `χ(11) = 2`, and `γ ∈ W_E` a geometric Frobenius, so that `v_11(rec_HS(γ)) = 1` and `χ(rec_HS(γ)) = χ(11) = 2`: the composite `annihilate′_V∘(γ,1)∘create_V` acts on `χ` by `2`, and `(1,γ)` gives `2⁻¹ = 3`. §AG2.6.13's Check on this instance assigns `2` to its normalized `geometricSpectralAction` and `3` to the raw composite of `V ↦ T_V`, on the reading that Fargues–Scholze's `T_{V_μ}` is its `T_{θ*V_μ}`. The functors agree, not their labels: Fargues–Scholze's `T_{V_μ}` and `HeckeFunctor` both carry the degree-`d` stratum of `Bun_{G_m}` to degree `d+1` (the proof of FS Theorem IX.7.2, p. 336, computes `T_V` on `Bun_{G_m}` through the standard modification `O → O(1)`), so the raw composite here is Fargues–Scholze's own, and its value on this instance is `2`, the number §AG2.6.13's Check attaches to the normalized action.
- For `V = 1: create_1` and `annihilate_1` are the unit constraints, and `annihilate′_1∘(γ_1,γ_2)∘create_1` is the identity for all `γ_1`, `γ_2 ∈ W_E`.

### HS4.3 — Adjoint-group morphisms and global Hecke diagrams

For `η:G'→ G` inducing an adjoint-group isomorphism,
with no requirement of surjectivity or finite kernel, give the
commuting diagram of bundle stacks and Hecke correspondences.
Let `π` be the bundle map, `π_H=qj` its Hecke map,
and `V` the restriction of `V'` along the dual map.
Locally the map `j` is the corresponding Grassmannian map;
prove `j_♮ S'_(V')≃ q^*S'_V`, and hence
`π_(H♮)S'_(V')≃ h_1^*π_♮Λ⊗■ S'_V`.

For lisse `A`, deduce
`(π×id)_♮ T_(V')(π^*A) ≃ T_V(A⊗■π_♮Λ)`.
The tensor on the right is only asserted solid. Also prove
`T_(V')(π^*A)≃(π×id)^*T_V(A)`
in the lisse Weil-equivariant category, using the local comparison
over the other bundle projection. Both comparisons are natural
and compatible with finite-set maps. The pushforwards here are
relative homology. Consequences for the spectral centre and semisimple
parameters of §AG2.6.13's geometric spectral action are not asserted here.

*Needs:* §HS4.1, §HS0.6, §HS1.2, §HS1.9; **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality”; **VStackSheavesAndLisseCategories**, VS2; **GeometricSatakeAndFusion**, GS3.

(Sources: [FS], Theorem IX.6.1, proof, p. 331; Proposition VII.3.1, p. 257; Theorem VI.11.1, proof, p. 237.)

### HS4.4 — Products and Künneth for the action

For `G=G_1× G_2`, identify its bundle stack with the
product and its Hecke stack with the fibre product over the common
leg base. For exterior-product representations, prove that its
solid kernel is the tensor product of the pulled-back kernels,
and that the action on `A_1⊠ A_2` is the exterior
product over the leg base of their Hecke actions. The geometric
Weil action is diagonal. Require naturality and finite-set
compatibility; a general representation is not assumed to be
a single exterior product.

Use **VStackSheavesAndLisseCategories**, VS5.3, “Lisse `Bun_G` Künneth
formula”, for compact exterior-product generators
and their derived-Hom tensor comparison with arbitrary lisse `B_i`.
Prove the Hecke kernel and operator comparisons on these supplied
generators, then extend by colimit preservation. Use the lisse version of
[FS], VII.7.10, rather than the category printed there as `D_(ét)`.

*Needs:* §HS4.1, §HS1.2, §HS0.1, §HS1.9; **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality”; **VStackSheavesAndLisseCategories**, VS2; **VStackSheavesAndLisseCategories**, VS1; **VStackSheavesAndLisseCategories**, VS5.

(Sources: [FS], Proposition IX.6.2, proof, p. 331; Proposition VII.7.10, p. 276; Proposition VII.3.1, p. 257.)

### HS4.5 — Weil restriction and induced kernels

For finite separable `E'/E` with a fixed embedding, reductive
`G'/E'`, and `G=Res_(E'/E)G'`, construct the equivalence `Bun_(G′)≃Bun_G` through curve base change,
for every finite separable extension, including ramified ones. On each test
base prove the equivalence between torsors under `Res_(E′/E)G′` on `X_S`
and `G′`-torsors on `X_S×_E E′`, compatible with pullback, tensor realization,
meromorphic modifications and composition of extensions. The leg map
`ρ:Div¹_(E')→Div¹_E` is finite
étale of degree `[E':E]`. Construct the Hecke diagram and the
closed immersion of the upper correspondence into the pullback
of the lower one. Its composite `ψ` with the finite étale
leg map is proper.

The dual group has one factor for each embedding of `E'`,
permuted by `W_E`. Inflate `V'` along the chosen-factor
projection over `W_(E')`, then induce to `W_E^I`, obtaining
`V` of rank `[E':E]^(|I|)rank(V')`.
Use `r' = r^f`, where `f` is the residue degree. Prove
`ψ_*S_(V')≃ S_V`, equivalently
`ψ_♮ S'_(V')≃ S'_V`, and
`T_V(A)≃(id×ρ^I)_♮ T_(V')(A)`.
This is induction of the continuous `W_(E')^I`-equivariant
object. For a finite-set map `I→J`, form the full pulled-back cover
`(Div¹_(E′))^I ×_((Div¹_E)^I) (Div¹_E)^J` and retain every component
in the fusion comparison. The diagonal copy `(Div¹_(E′))^J` gives
only the same-lift summand; the other components give the other induced
summands. This is the geometric-correspondence compatibility of **GeometricSatakeAndFusion**,
GS4, “Weil restriction naturality”.
Diagonal restriction of legwise induction is not identified with induction
of diagonal restriction. Parameter-stack and excursion-algebra comparisons
are not asserted here: the algebraic carriers are LanglandsParameterStacks
§§1.7–1.8 and SmoothRepresentationsOfLocalGroups SR.6.1–SR.6.3, and their
geometric action is §AG2.6.13's.

*Needs:* §HS4.1, §HS1.2, §HS0.1, §HS1.9; **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality”; **BunGAndNewtonStrata**, §§2.8, 2.11–2.23; **VStackSheavesAndLisseCategories**, VS2.

(Sources: [FS], Proposition IX.6.3, proof, p. 332; Proposition IX.6.3, statement, p. 331.)

**Checks.**

- For `E′=E`, the cover and the
  chosen-factor correspondence are identities, and the kernel comparison is identity.
- With field coefficients, for `[E′:E]=2`, `G′=1`,
  `I={1,2}` and `V′=1`, diagonal restriction of legwise induction has
  rank `4`. The same-lift cover gives rank `2`; the other two lifts give
  the remaining rank `2`. Induction after fusion alone has rank `2`.
- With field coefficients, for a totally ramified extension of
  degree `e>1`, one-leg rank is multiplied by `e` but `r′=r`, since the
  residue degree is `1`.

### HS4.6 — Levi constant terms on an unstable stratum

Choose a parabolic `P⊂ G`, Levi quotient `M`, and
Levi splitting. Construct `Hck^I_(M,P)` by restricting
the source of the `P`-Hecke stack to `Bun_M`, with
`g:Hck^I_(M,P)→Hck^I_M`. Its local
Grassmannian fibres describe the second bundle relative to the
first, so inversion is needed to use our target-fibre convention.

For `ℓ`-power torsion `Λ`, compute the étale
kernel by base change from `Rp_!q^*(sw^*S_V)`.
Use `|w|=−deg_ar(w)` in the twist below. Let `deg_P` pair the sum
of the Hecke types with `2ρ_G-2ρ_M`. Prove that `Rg_!S_V[-deg_P]`
is the `M`-Satake kernel of restriction along
`(m,w)↦ (m(2ρ̂_G-2ρ̂_M)(r)^(-|w|),w)`.
The cocharacter value is central in `M̂`.
The inverse twist and negative shift come from the switched
Grassmannian convention. Include fusion and nested-parabolic
compatibilities.

Prove the bounded-instability input: for quasisplit `G`, a fixed finite
Schubert bound and a fixed standard parabolic `P`, there is a bound on the
pairings with the roots outside its Levi such that a Newton class `b_N`
whose HN gaps exceed that bound has every bounded self-modification preserve
its canonical HN reduction to `P`. Use the HN filtration and root-slope
estimates, with base change. Prove the needed smooth stacky-map exceptional
comparison for `π:Bun_P^(b_N)→Bun_M^(b_M)` from its section and unipotent
classifying-stack fibres, together with composition and representable base
change. This extends **VStackSheavesAndLisseCategories**, VS0.2, on precisely
these parabolic charts. ([FS], proof of Theorem IX.7.2, pp. 335–337; [HI],
Proposition 4.4 and Lemma 4.7, pp. 25–26.)

Assume in addition that `G` is quasisplit and `b_N` is
sufficiently unstable relative to the bound so that every bounded
self-modification preserves its HN reduction to `P`. For a
torsion étale object `A_N` supported on that stratum, let
`A'_N` be its object on `Bun_P`, and put
`B_N=Rπ_!A'_N` for `π:Bun_P→Bun_M`.
Prove the diagram identity
`Rπ_!Rh'_(2!)(h_1'^*A'_N⊗ S_V) ≃ Rh_(2!)(h_1^*B_N⊗ Rg_!S_V)`, and identify the
restricted `G`-operator with the corresponding `P`-operator.
Use the exceptional stacky-map compatibility contract.

This is a torsion single-stratum theorem, not a global identity
for all lisse objects and coefficients. If `A'_N=π^*σ`,
then `B_N=σ⊗ Rπ_!Λ`. The latter includes
the character and shift of the unipotent classifying-stack
cohomology and is not generally the same representation. Its
character must be combined with the inverse twist above before
deducing an excursion normalization, even on components with
`deg_P=0`.

*Needs:* §HS4.1, §HS1.2, §HS0.1, §HS0.2, §HS1.1; **GeometricSatakeAndFusion**, GS3; **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality”; **VStackSheavesAndLisseCategories**, §VS4.0; **DiamondSixOperations**, S2; **VStackSheavesAndLisseCategories**, VS0; **RelativeFarguesFontaine**, §§7.0–7.7.

(Sources: [FS], Theorem IX.7.2, proof, p. 337; Theorem IX.7.2, proof, p. 336; Theorem IX.7.2, proof, p. 335; Proposition VI.7.13, p. 223; [HI], Proposition 4.4, p. 25; Lemma 4.7, p. 26.)

**Checks.** Each named assertion is a theorem target for `Hck^I_(M,P)`
and its torsion kernel comparison.

- For `P=G=M`, `Hck^I_(M,P)=Hck^I_G`,
  `g=id`, `deg_P=0` and the central twist is trivial.
- For `GL₂`, `M=T` and opposite
  Borels, a target-fibre Hecke type `λ=(1,0)` has type
  `−λ=(−1,0)` in the second-relative-first fibre. The upper and lower
  Borels give `deg_P=1` and `−1`, hence shifts `[−1]` and `[1]`.
  Their inverse central twists are respectively
  `(r^(−|w|),r^|w|)` and `(r^|w|,r^(−|w|))`.
- For the standard `GL₃` parabolic
  with Levi `GL₂×G_m`, followed by its upper Borel with Levi `T`,
  `λ=(a,b,c)` gives degrees `a+b−2c` and `a−b`. Their sum is
  `2a−2c`, the degree for the upper Borel of `GL₃`.
  The negative shifts add and the inverse central twists multiply.

### HS4.7 — Tensor compatibility and continuous export

For compact lisse `A`, export the coherent family
`(I,V)↦ T_V(A)`, its relatively discrete condensed
endomorphism algebra and its continuous Weil action. Exterior
products give compositions with separate Weil factors; tensor
products restrict the exterior-product action to the diagonal.
The functor is exact and `Rep(Q^I)`-linear, its unit
has trivial action, and exterior products of one-leg
representations give iterated actions. Dual Hecke operators are
adjoint in both directions with equivariant units and counits.

For an open subgroup `P` of wild inertia, if `P^I` acts
trivially on `T_V(A)` and `T_W(A)`, prove triviality of
`P^(I⊔ I)` on `T_(V⊠ W)(A)` and of
`P^I` on `T_(V⊗ W)(A)`. The class descends to the
quotient by those powers of `P` and is closed under finite
direct sums, direct summands, extensions and the specified
bounded-weight resolutions. No closure under arbitrary
subobjects, quotients or duals follows from these facts.

Use the integral tensor generator of HS1.0, whose tensor powers generate
every representation through precisely those operations, and
Satake resolution convergence for the resolution step, with the continuous
quotient `W_E↠Q` fixed in the conventions. Controlling this generator reduces
the question to one leg. The existence of a single `P` controlling every `I,V`
for a given compact `A` is the finite wild level of each compact object in
**AutomorphicGaloisRepresentationsPartII**, §AG2.6.13, “The parameter stack and
geometric spectral action”, for its coefficients `Λ=O_L` with `ℓ∤|π₀Z(G)|` or a
characteristic-zero field. The targets here are the closure properties above and the
one-leg reduction on the imported functor, without reproving that statement.

*Needs:* **AutomorphicGaloisRepresentationsPartII**, §§AG2.6.12, AG2.6.13, “Bundle strata, lisse categories and the geometric Hecke action” and “The parameter stack and geometric spectral action”; §HS4.2, §HS1.8, §HS4.1, §HS1.5, §HS1.0, the integral tensor generator and Satake resolution convergence.

(Sources: [FS], Corollary IX.2.4, p. 323; Proposition IX.5.1, proof, p. 328.)


### Examples

For a rank-two dual-group representation, annihilation after symmetrized creation is multiplication by `2`, while both triangle composites are identities. For a torus character the two-leg operation on a character `χ` is the scalar `χ(rec_HS(γ₁γ₂⁻¹))`; only the diagonal Weil subgroup fixes creation. For a residue-degree-`f` extension, the coefficient normalization is `r^f`, whereas the induced rank grows by the full degree `[E′:E]` per leg.

### Dependencies

*Needs:* HS0–HS3; **AutomorphicGaloisRepresentationsPartII**, §§AG2.6.12, AG2.6.13, “Bundle strata, lisse categories and the geometric Hecke action” and “The parameter stack and geometric spectral action”; **GeometricSatakeAndFusion**, GS3–GS4; **VStackSheavesAndLisseCategories**, VS0, VS2 and VS5; **BunGAndNewtonStrata**, Layers 0–4; **RelativeFarguesFontaine**, Layer 7; **DiamondSixOperations**, S2; **EnhancedDerivedSheaves**, E5:abstract.

## Downstream consumers

AdmissiblePairsAndPadicHodgeStructures consumes the classical period points of
HS2.12 and the nonemptiness and connectedness of HS2.15. The geometric spectral action,
excursion operators, spectral centre and finite wild levels are owned upstream by
AutomorphicGaloisRepresentationsPartII §AG2.6.13, on the Hecke functor of §AG2.6.12 that this roadmap imports;
the adjoint-map, product, Weil-restriction and Levi diagrams of HS4 are stated here as
targets on that functor. ShimuraVarietiesPartII consumes the integral local Shimura varieties of HS2.19 and the component groups and local-model maps of HS2.20 for its canonical integral models and its connected-level reduction.

## Scope and ownership

The geometry is local-field geometry. Equal-characteristic local fields are
included in the general-field constructions; global function-field shtukas
belong to the global function-field roadmaps. The v-sheaf integral local models are
**GeometricSatakeAndFusion**'s (§§0.32 and 4.17). HS2.19 states the integral local Shimura varieties
of quasi-parahoric models, and HS2.19–HS2.20 compare them with these local models only through formal
completions and local-model maps. Integral deformation-space representability is outside
this roadmap’s comparison scope. HS3.9 states its general Rapoport–Zink comparison
with the independent deformation functor and its representability, crystalline
comparison and torsor-extension properties as explicit hypotheses. The
Lubin–Tate and Drinfeld towers come from `EndoscopicTransferAndUnitaryTraceComparison`,
§§12.3–12.8, with their classical modification comparison from §12.17,
and the unramified PEL case from
`IgusaVarietiesAndTorsionConcentration`, §§IG.0.11 and IG.0.27. The geometric
spectral action, its excursion operators and semisimple parameters, the integral
spectral centre `Z_spec(G,Λ)` with its stratum restrictions `Ψ_G^b`, and the
finite wild level of each compact object belong to
**AutomorphicGaloisRepresentationsPartII**, §AG2.6.13, “The parameter stack and
geometric spectral action”. The algebraic excursion algebra, crossed Weil cocycles
and finite-wild schemes belong to **SmoothRepresentationsOfLocalGroups**,
SR.6.1–SR.6.3, and the parameter stack `Z¹(W_E,Ĝ)/Ĝ` with its perfect-complex
generation to **LanglandsParameterStacks**, §§1.7–1.8 and 6.2–6.3.
The latter generation and module comparison require finite wild level and
`ℓ ∤ |π₁(Ĝ)_tors|` over `ℤ_ℓ` and `𝔽̄_ℓ`; over a characteristic-zero
field they impose no condition on `ℓ`. They are distinct from the all-prime
relative integral representation-complex interface of
**GeometricSatakeAndFusion**, §§4.24–4.25, used in HS1.0.

The relative curve, its divisor spaces and meromorphic torsor gluing come from
`RelativeFarguesFontaine`, Layers 0–7; isocrystals and vector bundles from
`VectorBundlesAndIsocrystals`, Layers 0–6; the stack of bundles, Newton strata, full automorphism v-groups and filtered
charts from **VStackSheavesAndLisseCategories**, §VS4.0, with arithmetic
classification and refinements from **BunGAndNewtonStrata**, Layers 0–4. Local loop geometry, Schubert
varieties, convolution, fusion and the integral Satake equivalence come from
`GeometricSatakeAndFusion`, GS0–GS4. General solid and lisse categories and their
operations, including the lisse ULA/perfect-stratum-invariant criterion of §VS5.3,
come from `VStackSheavesAndLisseCategories`, VS0–VS5; the local solid Satake
functor and its perfect-complex extension are **GeometricSatakeAndFusion**,
§4.25. Classical compact
support from `ClassicalAdicEtaleCohomology`, §§8.1–8.6 and 9.4–9.7, and diamond exceptional operations
from `DiamondSixOperations`, S0–S5. Smooth representation theory is imported from
`SmoothRepresentationsOfLocalGroups`, SR.0, SR.0d and SR.2. The targets here are the global Hecke
geometry, its action, local towers and their comparisons.

The global Hecke stacks with their source, target, unit, leg-repetition and
completion maps and bounded pieces, the Hecke functor on `D_lis(Bun_G,Λ)` with its
compact and ULA preservation, duality, adjunctions, fusion and coherent Weil
actions, including the monoidal finite-set family and its coCartesian coherence,
and, for finite `E/ℚ_p` and minuscule `μ`, the local Shimura tower with its
compactly supported cohomology, Hecke realization and adjoint formula are
**AutomorphicGaloisRepresentationsPartII**, §§AG2.6.11, AG2.6.12, AG2.6.14, “Bundle strata, lisse categories
and the geometric Hecke action” and “Minuscule local Shimura spaces and their
Hecke realization”, on the curve and divisors of its “Relative Fargues–Fontaine
curves and degree-one divisors”. This roadmap uses those carriers and states on
them its own extensions: inversion, relative position and chains on the Hecke stack;
the solid operator on `Bun_G×(Div¹)^I`; general local fields, arbitrary legs and
bounds, integral framed shtukas and rigid models for towers; and finite generation,
admissibility and duality for their cohomology. The independent IG.0.11 and IG.0.27
deformation inputs to HS3.9 are this roadmap's only IgusaVarietiesAndTorsionConcentration
dependency.

[Suggested.lean](Suggested.lean) states the headline theorems of this roadmap that
are statable against the Mathlib and Tau Ceti pins. None is: its module docstring
names them (the geometric adjunctions and continuous Weil descent of the Hecke action, integral
tensor generation, nonemptiness and connectedness of admissible loci, the reciprocity
map of the one-leg tower, finite generation, compactness, admissibility and duality of
the tower complexes, and the compatibility of the imported finite-set family with
condensed enrichment) with the carrier each lacks, and the file declares nothing.
The APIs and Checks above specify mathematical targets in prose; this README is
the definitive specification.

## Exact supplier contracts

Use Mathlib's `CategoryTheory.Adjunction`, `CategoryTheory.MonoidalCategory`,
`CategoryTheory.Functor.Monoidal` and `CategoryTheory.ExactPairing` for the categorical operations and their
coherences. `Condensed` and `CondensedMod` supply the sheaf carriers, not the
solid derived theory. `WittVector.Isocrystal` supplies a Frobenius-semilinear
automorphism over the fraction field of Witt vectors; finite dimension,
`G`-structure and ramified or equal-characteristic generalizations require
the isocrystal suppliers. Tau Ceti's `TauCeti.AffineGroupSchemeCat` supplies an affine
group scheme carrier; smoothness, connected fibres and a reductive generic
fibre are additional hypotheses on an integral model. Over the field `E`,
use `TauCeti.ReductiveAffineGroupSchemeCat E`, the full subcategory of
finite-type affine group schemes selected by geometric reductivity. It already
carries smoothness and geometric connectedness, and its morphisms are the
native group-scheme homomorphisms over `E`. The reductive-group interface
uses this carrier and its inherited category. Tau Ceti's `TauCeti.IsSmoothDiscrete` and
`TauCeti.SmoothDiscreteTopRep` supply the ordinary smooth discrete carrier, including
continuity of the scalar action for a topological coefficient ring.
**SmoothRepresentationsOfLocalGroups**, §§SR.0d.1–SR.0d.2 supplies the enhanced
derived category and the comparison with classifying stacks, rather than a
second definition of that carrier. These interfaces refer to Mathlib `6b7abb3`
and Tau Ceti `a91d3aa`.

The pinned module `TauCeti.AlgebraicGeometry.AffineGroupScheme.Reductive.Basic`
provides `TauCeti.ReductiveAffineGroupSchemeCat` and its native category, smoothness
and connectedness instances. The smooth discrete objects are supplied by
`TauCeti.RepresentationTheory.Homological.ContCohomology.SmoothDiscrete.Basic`.
An open pro-`p` level means an `OpenSubgroup` whose subgroup carrier is compact
and satisfies `TauCeti.IsProP p K`, from
`TauCeti.Topology.Algebra.Group.Profinite.ProP.Basic`; use that predicate directly.
For compact objects and perfect coefficient complexes use **EnhancedDerivedSheaves**,
E5:presentability, and **VStackSheavesAndLisseCategories**, VS4–VS5. There is no
second derived module category or compactness predicate here. `WittVector.Isocrystal`
is in `Mathlib.RingTheory.WittVector.Isocrystal`; the categorical and condensed
names above are in `Mathlib.CategoryTheory.Adjunction.Basic`,
`Mathlib.CategoryTheory.Monoidal.Category`, `Mathlib.CategoryTheory.Monoidal.Functor`,
`Mathlib.CategoryTheory.Monoidal.Rigid.Basic`, `Mathlib.Condensed.Basic` and
`Mathlib.Condensed.Module`.

Every target above names its prerequisite layers. The following contracts
specify the extensions used at their boundaries; the consuming target depends
on the complete contract.

| Owner layer | Interface needed here |
| --- | --- |
| **RelativeFarguesFontaine**, Layers 0–1 and §§3.1–3.9, 4.6–4.13, 7.0–7.7 | General-local-field period rings and annuli; degree-one untilts and divisor sums; Tannakian meromorphic modifications, completion and Beauville–Laszlo gluing, compatible with base change and change of group. |
| **BunGAndNewtonStrata**, §§0.7, 1.19, 2.8, 2.11–2.23, 3.10–3.11, 3.18 and 4.7 | Torsor twisting on the curve and basic inner forms; arithmetic classification, modification images, reduction of full automorphism torsors, stratum dimensions, connected components and arithmetic chart images on the bundle and Newton geometry of VStackSheavesAndLisseCategories §VS4.0. In **BunGAndNewtonStrata**, §§2.8, 2.11–2.23, modifying the trivial target by the orbit `μ(ξ)` must give `κ=+μ♯`, image contained in `B(G,μ)`, and equality for minuscule `μ`; inversion supplies the `B(G,μ⁻¹)` dictionary. For a general target `𝓔_b`, retain the relative identity `κ(𝓔_x)=κ(𝓔_b)+μ♯`. The bundle-stack and modification comparison for every finite separable extension, including ramified extensions, is a target of HS4.5. |
| **VStackSheavesAndLisseCategories**, §VS4.0, “The stack of bundles”, “Newton geometry”, “Full stratum automorphisms” and “Filtered charts and contraction” | Bundle stacks, Newton strata, the HN filtration, full automorphism v-groups with their connected positive kernels, and filtered charts with their two maps, contraction and dimension. Retain the full v-group on nonbasic strata. The relative HN dimension and unipotent-fibre statements of [GL], Theorem 2.13, Proposition 2.15 and Lemma 3.3, are proved in HS2.15 using these charts. Bounded preservation of sufficiently unstable HN reductions is proved in HS4.6. |
| **GeometricSatakeAndFusion**, GS0, “Loop quotients and ordered divisors” and “Generic bounds and integral affine flags”, **GeometricSatakeAndFusion**, GS0, “Open cells, action truncation and minuscule flags” | Ordered-leg Schubert bounds, finite `dim.trg`, proper surjective bounded convolution, and factorization off the diagonals. For a characteristic-zero untilt and minuscule class, the Białynicki-Birula map is an isomorphism, with reflex-field descent and equivariance under reduction of positive loops. The additional arbitrary-bound bijection on finite-extension points over `ℚ_p` is a target of HS2.12. |
| **GeometricSatakeAndFusion**, GS1, **GeometricSatakeAndFusion**, GS2, “Proper correspondences and rational semismallness”, **GeometricSatakeAndFusion**, GS3, **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality” | ULA recognition and duality; equivariant Demazure spaces with proper, spatial, finite-dimensional maps; the equivariant Demazure spaces used in HS1.1’s solid-dual Demazure generation, whose generation assertion is proved here; convolution and coherent fusion. On chain spaces the twisted product is flat perverse and ULA with its specified extension from disjoint legs. The normalized integral Satake functor has its enhanced perfect-complex extension, the perfect-complex extension needed for HS1.0’s bounded-weight resolution convergence, and naturality for adjoint maps, products, Levi maps and Weil restriction. |
| **GeometricSatakeAndFusion**, GS4, “Integral identification, normalization and functoriality” | Pullback to `Div¹_F` corresponds to restriction from `W_E` to `W_F`, including the action of all endomorphisms and idempotent summands. For residue degree `f`, the square root is `r^f`. Weil restriction pushes the inflated then induced representation's Satake sheaf forward along the corresponding closed immersion and finite étale leg map. Choosing the other square root changes the comparison by the unramified sign character on components of odd `⟨2ρ,μ⟩`. |
| **GeometricSatakeAndFusion**, §§4.24–4.25; **LanglandsParameterStacks**, §4.1, “Highest-weight modules and good filtrations” | LanglandsParameterStacks supplies highest-weight and good-filtration theory over fields, using ReductiveGroups §10B. GeometricSatakeAndFusion supplies the additional relative integral perfect-complex base change, stable completion and local solid Satake extension, without a restriction on torsion in the dual fundamental group. The additional algebraic tensor-generator, exterior-product generation and bounded-weight resolution assertions, for every `ℓ≠p` and arbitrary finite pinned-action group `Q`, are targets of HS1.0. Its Satake convergence comparison uses the perfect-complex Satake extension of GS4 with a specified continuous finite quotient `W_E↠Q` inducing the given pinned action. |
| **VStackSheavesAndLisseCategories**, VS0–VS5 | Artin-stack sheaves; divisor–Weil maps and the Drinfeld fully faithful embedding; solid operations and relative homology with base change, projection formula, and an isomorphism for restriction of coefficients; lisse categories, geometric invariance and stratum adjoints; compact generation, ULA/admissibility, lisse and BZ duality, and Künneth. The chart calculation comparing cohomology with `[*/K]` is required as an identity of condensed objects for every profinite parameter space. On classifying stacks relative homology is compact induction, with its level units and counits. Stratum extension by zero, excision, compactness and its dualizing-complex formula are required in addition to the left adjoint of stratum restriction. |
| **VStackSheavesAndLisseCategories**, VS0 | For torsion coefficients, the smooth stacky map `π:Bun_P^(b_N)→Bun_M^(b_M)` has exceptional direct image inverse to the section's exceptional direct image, with composition and representable base change. Its classifying-stack fibres make the representable diamond formalism alone insufficient. The stacky dimension bounds in [GL], §2, require the fine-morphism formalism, or proofs through atlases giving those same bounds. |
| **SmoothRepresentationsOfLocalGroups**, §§SR.0d.1–SR.0d.2, **SmoothRepresentationsOfLocalGroups**, SR.1, **SmoothRepresentationsOfLocalGroups**, SR.2, **SmoothRepresentationsOfLocalGroups**, SR.3, **SmoothRepresentationsOfLocalGroups**, SR.6 | Enhanced derived smooth representations, exact pro-`p` invariants commuting with filtered colimits, admissible reflexive smooth duals, compact projective compact inductions, derived reciprocity and level trace identities. For `ℚ̄_ℓ`, use noetherianity, finite global dimension, admissibility of irreducibles, and finite length of finitely generated admissible objects. For integral finite generation use [DHKM], Theorem 1.1 and Corollary 1.4, rather than extrapolating the characteristic-zero statements. |
| **ReductiveGroupsPartII**, RG2.0 | The completed maximal unramified extension and Frobenius from RG2.0.4; locally profinite `G(E)`, a cofinal basis of compact open pro-`p` congruence subgroups, finite indices, and openness of rational-point maps induced by smooth surjective morphisms, including `G→ G/G^der`. |
| **ClassFieldTheory**, §4 Layer 9 | The topological Weil group, `WeilGroup`, `weilTransfer`, `index_range_weilTransfer`, `weilDegree` and `surjective_weilDegree`, with continuous open embeddings `W_F↪ W_E` of index `[F:E]`, in both characteristics. Its `localWeilArtinEquiv` is used only for finite extensions of `ℚ_p`; the general-local-field Lubin–Tate reciprocity comparison is HS2.18. Condensation and its use in sheaf categories occur here and in the v-stack suppliers. |
| **AdicEtaleGeometry**, A2, **AdicSpacesPartII**, R0 | Smooth projective varieties analytify to smooth proper rigid spaces; spaces étale over smooth rigid spaces are smooth rigid spaces of the same dimension; finite étale covers remain rigid; partial properness follows from the diamond valuative criterion for separated analytic spaces locally of finite type. |
| **PadicHodgeTheory**, §§0.1, 3.2–3.5 and 7.1 | Tate's invariants and twist vanishing, Galois-stable `B^+_dR`-lattices versus filtrations; for crystalline/weakly admissible tensor comparison over finite extensions of `F̆`, use **FiniteFlatGroupsAndIntegralPadicHodgeTheory**, §§R07.3.3 and R07.4.13, in its general perfect-residue-field frame. These fields need not be finite over `ℚ_p`. Use `D_cris(ℚ_p(1))=(ℚ̆_p,p⁻¹σ)`. Slope zero becomes triviality of a `G`-bundle only after its Kottwitz invariant also vanishes. |
| **ClassicalAdicEtaleCohomology**, §§8.1–8.6 and 9.4–9.7, **DiamondSixOperations**, S0–**DiamondSixOperations**, S5, **AdicCoefficientsAndComparisons**, L0 | Compactifications, proper-support direct image, finite étale traces, and compatible adic limits. The cross-theory contract identifies classical and diamond compact support on every quasicompact open of a separated taut rigid space, naturally in the torsion coefficients and traces. For a smooth map of pure dimension `d`, require the canonical dualizing isomorphism `Rf^!Λ=Λ(d)[2d]`. Equivalence of étale sites alone supplies neither comparison. |
| **EndoscopicTransferAndUnitaryTraceComparison**, §§12.3–12.8 and §12.17; **IgusaVarietiesAndTorsionConcentration**, §§IG.0.11 and IG.0.27; **FiniteFlatGroupsAndIntegralPadicHodgeTheory**, R07.2; **AInfCohomology**, AI.2 | Independent Lubin–Tate and Drinfeld spaces, level towers and period maps, and their classical diamond/modification comparison at all levels with both periods, actions, Tate local system and Weil descent; the specified unramified PEL deformation space; covariant Dieudonné and Grothendieck–Messing theory; Breuil–Kisin–Fargues lattice/modification comparison. General `GL_n`, ramified EL/PEL and non-hyperspecial parahoric representability, the `A_cris` comparison over `O_C/p`, and punctured-`A_inf` parahoric torsor extension are explicit hypotheses in HS3.9. The further comparison between the `E′`-linear Weil-restriction tower and `E′`-shtukas is also stated there with its coefficient-field compatibility hypotheses. |
| **ReductiveGroupsPartII**, §§RG2.3.3–RG2.3.4 | For HS2.19–HS2.20: the full fixer `𝒢_x` of a point of the extended building, its identity component, the connected parahoric `𝒢°_x`, and the quasi-parahoric levels between their integral points. |
| **GeometricSatakeAndFusion**, GS0, §§0.31, 0.32 and 0.37; GS4, §4.17 | For HS2.19–HS2.20: the Witt vector affine Grassmannian of a smooth affine model and the admissible sets, with which HS2.19 defines its affine Deligne–Lusztig varieties; the integral Grassmannian of a quasi-parahoric model, in which the closure of a minuscule generic Schubert bound does not change on passing to the identity component; and the integral local model of a connected parahoric model. |
| **PadicHodgeTheory**, Layer 7 | For HS2.19: de Rham lisse sheaves on smooth spaces over `E`, with their filtered connections, which define the de Rham torsors. |

Additional geometric and finiteness hypotheses are needed where they occur above.
For connectedness and density, use a theorem about removing a closed subset
of smaller dimension from a connected, cohomologically smooth, partially
proper diamond, together with the separate assertion that a locally closed
subset of smaller `ℓ`-dimension contains no nonempty open subset.
HS2.15 proves the connected-complement assertion in the smooth partially proper
setting of Hansen’s Corollary 4.11 cited by [GL], Theorem 3.2, and states the
separate dimension-to-empty-interior result needed for density. For non-minuscule nonemptiness, use existence
of a weakly admissible filtration of the prescribed type over a finite
extension of `F̆`, with the precise hypotheses of the
Rapoport–Viehmann Proposition 3.1 cited by [HK], Proposition 7.3.3.
These are mathematical targets in HS2.15, rather than consequences of the
definitions of dimension or weak admissibility.

For transitivity with non-minuscule bounds, require open connected components
at one finite level. The transitivity statement keeps this hypothesis explicitly; HS2.16 states its
local-connectedness and specialization sufficient conditions.
For the compactness of the level colimit for compact `ρ`, require compact
stalks of `Ri^b_*[ρ]` on the finitely many relevant strata. [HHS],
Theorems 1.3.1 and 7.1.4, provide this for torsion coefficients; their formalism
does not establish the assertion for arbitrary `Λ`. The
`ℚ̄_ℓ` finite-length case has its own argument above.
For a nonbasic source stratum, the categorical operator is defined using its
chart adjoint. Identifying that operator with cohomology of framed
modifications requires a comparison through the chart and the positive
unipotent automorphism group. HS3.10 includes this geometric comparison as a target for the chart-weighted
framed correspondence; the unweighted quotient is identified only for basic sources.

### From TauCetiRoadmap.AutomorphicGaloisRepresentationsPartII

Use the four AG2.6 sections “Relative Fargues–Fontaine curves and degree-one divisors”,
“Bundle strata, lisse categories and the geometric Hecke action”, “The parameter stack
and geometric spectral action” and “Minuscule local Shimura spaces and their Hecke
realization”, which form a prefix of that roadmap using no automorphic, Galois or Igusa
target of it. They are stated over `Perf_{𝔽_q}` for the local field `K=E` and pull back
along `Spd k→Spd 𝔽_q`; their bundle stack is VStackSheavesAndLisseCategories VS4.0's,
which is also BunGAndNewtonStrata's `Bun_G`, and their curve and divisors are
VectorBundlesAndIsocrystals Layer 0's marked untilt Cartier divisors (“Marked untilt Cartier divisors and Cartier descent”), on which RelativeFarguesFontaine builds. The consumed
carriers are exactly the following.

- `HeckeModification`: the finite-leg global Hecke stacks `Hck^I_G` over
  `Bun_G×(Div¹_E)^I` with source `p₁=𝓔_1`, target `p₂=(𝓔_2,(D_i))`, unit, leg-repetition
  maps, completion to GeometricSatakeAndFusion GS0's local modification spaces, bounded
  pieces equal to GS0's Schubert-bounded loci, and `p₁:Hck^∅_G≃Bun_G`.
- `HeckeFunctor`: for `ℓ≠p`, a chosen `√q` and a `ℤ_ℓ[√q]`-algebra `Λ`, the functor
  `T_V(A)=p₂♮(p₁^*A⊗S_V):D_lis(Bun_G,Λ)→D(Bun_G×(Div¹_E)^I,Λ)` for
  `V∈Rep_Λ((Ĝ⋊Q)^I)`, monoidal in `V`, with values `W_E^I`-equivariant lisse objects,
  preservation of compact and ULA objects, duality, both adjunctions, fusion, coalescence,
  coherent Weil actions for every finite `I`, and the comparison of solid `♮` with torsion
  étale `!` on ULA kernels. Its normalized ULA Satake kernel is the solid kernel
  `S'_V=𝔻(S_V)∨` of HS1.1; for `ℓ`-power torsion `Λ` both forms give `Rp₂!(p₁^*A⊗S_V)`.
- `T_{μ,C}`: for minuscule `μ` and algebraically closed complete `C/E`, the underlying
  transform identified with the modification correspondence, with shift `d_μ=⟨2ρ,μ⟩`.
- `geometricSpectralAction`, `excursionOperator`, `semisimpleParameter` and
  `Z_spec(G,Λ)=O(Z¹(W_E,Ĝ)_Λ)^Ĝ` with its restrictions `Ψ_G^b`: for `Λ=O_L`, `L/ℚ_ℓ(√q)`
  finite and `ℓ∤|π₀Z(G)|`, or a characteristic-zero coefficient field, the action of
  `Perf(Z¹(W_E,Ĝ)_Λ/Ĝ)` on `D_lis(Bun_G,Λ)` compatible with `T_V`, compactly supported in the
  sense that each compact object has a finite wild level, with derived reduction to local
  Artinian `O_L`-algebras and coherent `W_E^I`-equivariance.
- `localShimuraTower`, `localShimuraCohomology` and `localShimuraHeckeRealization`: for
  finite `E/ℚ_p`, minuscule `μ` with reflex field `F`, `μ`-admissible `b` in the orientation
  fixed by `HeckeFunctor`, and compact open `K⊆G(E)`, the tower with its `J_b(E)`- and
  `G(E)`-actions, Weil descent datum and étale period maps; Huber's compactly supported
  cohomology `RΓ_c(M_{(G,b,μ),K,C},Λ)` as a complex of smooth `J_b(E)`-representations with
  continuous `W_F`-action, compact for pro-`p` `K`; its identification with
  `i^{b*}T_μ(j_!c-Ind_K^{G(E)}Λ)` up to the shift and twist fixed by `d_μ`; and the adjoint
  formula through `i^{1*}T_{μ^∨}(Ri^b_*ρ)` with its finite-length consequence over `ℚ̄_ℓ`.

Consumed sections: AutomorphicGaloisRepresentationsPartII §AG2.6.11, “Relative Fargues–Fontaine
curves and degree-one divisors”; AutomorphicGaloisRepresentationsPartII §AG2.6.12, “Bundle
strata, lisse categories and the geometric Hecke action”; AutomorphicGaloisRepresentationsPartII §AG2.6.13, “The parameter stack and
geometric spectral action”; AutomorphicGaloisRepresentationsPartII
§AG2.6.14, “Minuscule local Shimura spaces and their Hecke realization”.

### From TauCetiRoadmap.DiamondsAndVStacksPartII

§D9.6 supplies prekimberlites with their reduction, and §D9.8 the formal neighbourhood of a locally closed subset of the reduction of a prekimberlite; the formal completions of HS2.19 are these neighbourhoods at points.

## References

Page numbers refer to the versions below;
the target citations distinguish a source statement from a consequence to
prove from the imported interfaces.

- **[FS]** Laurent Fargues and Peter Scholze,
  [*Geometrization of the local Langlands correspondence*](https://people.mpim-bonn.mpg.de/scholze/Geometrization.pdf),
  author-hosted text of arXiv:2102.13459v4, 27 November 2024 (383 PDF pages).
  Page numbers are the printed ones: they equal the PDF page through Chapter VII
  and the PDF page minus 23 from Chapter VIII on.
- **[SW]** Peter Scholze and Jared Weinstein,
  *Berkeley Lectures on p-adic Geometry*,
  print-ready version, 27 March 2020. Printed page equals PDF page minus 10.
- **[HK]** Sean Howe and Christian Klevdal,
  [*Admissible pairs and p-adic Hodge structures II: The bi-analytic Ax-Lindemann theorem*](https://arxiv.org/pdf/2308.11064v2),
  arXiv:2308.11064v2, 28 February 2025.
- **[GL]** Ian Gleason and João Lourenço,
  [*On the connectedness of p-adic period domains*](https://arxiv.org/pdf/2210.08625v2),
  arXiv:2210.08625v2, 28 December 2022, with the corrected Lemma 3.3.
- **[GLX]** Ian Gleason, Dong Gyu Lim and Yujie Xu,
  [*The connected components of affine Deligne–Lusztig varieties*](https://doi.org/10.1007/s00222-025-01386-1),
  *Inventiones mathematicae* **243** (2026), 805–861 (version-of-record locators
  uncertified). The citations here use the open preprint
  [arXiv:2208.07195v3](https://arxiv.org/pdf/2208.07195v3), 10 November 2025,
  with its two-level theorem numbers and printed pages: Theorem 3.11 and
  Proposition 3.12, p. 24; Proposition 6.6, pp. 45–46.
- **[DHKM]** Jean-François Dat, David Helm, Robert Kurinczuk and Gilbert Moss,
  [*Finiteness for Hecke algebras of p-adic groups*](https://arxiv.org/pdf/2203.04929v2),
  arXiv:2203.04929v2, 22 April 2022.
- **[HHS]** Linus Hamann, David Hansen and Peter Scholze,
  [*Geometric Eisenstein series I: finiteness theorems*](https://arxiv.org/pdf/2409.07363v1),
  arXiv:2409.07363v1, 11 September 2024. Its torsion-coefficient scope is
  specified in §1, p. 2, footnote 1.
- **[HI]** Linus Hamann and Naoki Imai,
  [*Dualizing complexes on the moduli of parabolic bundles*](https://arxiv.org/pdf/2401.06342v4),
  arXiv:2401.06342v4, 7 May 2025.


- **[RV]** Michael Rapoport and Eva Viehmann,
  [*Towards a theory of local Shimura varieties*](https://www.math.uni-bonn.de/people/rapoport/myalggeom/preprints/rapovieh130114_arxiv.pdf),
  17 January 2014, Proposition 3.1, p. 11, for the weakly admissible period-domain criterion.
- **[Stacks]** The Stacks project authors,
  [*The Stacks project*](https://stacks.math.columbia.edu), Tag 0906 (the connected
  components of a spectral space form a profinite space).
- **[PaRa24]** Georgios Pappas and Michael Rapoport,
  [*p-adic shtukas and the theory of global and local Shimura varieties*](https://arxiv.org/pdf/2106.08270v6),
  arXiv:2106.08270v6, published Cambridge J. Math. 12 (2024); arXiv pagination.
- **[PaRa26]** Georgios Pappas and Michael Rapoport,
  [*On integral local Shimura varieties*](https://arxiv.org/pdf/2204.02829v4),
  arXiv:2204.02829v4, published J. Inst. Math. Jussieu 25 (2026); arXiv numbering and pagination.
- **[DvHKZ]** Patrick Daniels, Pol van Hoften, Dongryul Kim and Mingjia Zhang,
  [*On a conjecture of Pappas and Rapoport*](https://arxiv.org/pdf/2403.19771v4),
  arXiv:2403.19771v4, published Math. Ann. 395 (2026); arXiv pagination.
