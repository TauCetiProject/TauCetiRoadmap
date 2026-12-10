# Roadmap: parameter stacks, invariant theory and spectral coefficients

**Summary.** A local Langlands parameter over a nonarchimedean local field `E` is, roughly, a homomorphism from the Weil group `W_E` into an L-group, up to conjugation by the dual group. Following Chapter VIII of Fargues–Scholze, this roadmap builds the stack of these parameters over `ℤ_ℓ`, for a prime `ℓ` other than the residue characteristic `p`. On this stack it studies deformation theory and singularities, the coarse quotient with its excursion operators, and categories of perfect complexes.

The dual group `Ĥ` is a pinned split reductive group scheme over `ℤ_ℓ`, a finite group `Q` acts on it preserving the pinning, and a map `W_E → Q` is fixed. A parameter is a lift of this map to `Ĥ ⋊ Q`, equivalently a crossed cocycle of `W_E` with values in `Ĥ`. Coefficients are relatively discrete: over a `ℤ_ℓ`-algebra `Λ`, a family of values on a profinite set must lie in, and be ℓ-adically continuous in, a finitely generated `ℤ_ℓ`-submodule of `Λ`.

Every parameter is trivial on an open subgroup of wild inertia, and the quotient by a suitable such subgroup has a finitely presented dense discrete subgroup `W`. The cocycle scheme `Z¹(W, Ĥ)` is flat over `ℤ[1/p]` of relative dimension `dim Ĥ`, and the roadmap proves it a relative complete intersection. Over `ℤ_ℓ`, the union of these schemes, each open and closed, represents all parameters. For `Ĥ = G_m` with trivial action, the tame piece `G_m × μ_{q−1}`, `q` being the residue cardinality, is nonreduced in characteristic `ℓ` dividing `q − 1`. The derived parameter stack is classical, equal to `[Z¹(W, Ĥ)/Ĥ]`, and its tangent complex at a parameter is the continuous cohomology of `W_E` in the adjoint representation, shifted by one.

Semisimple parameters are classified by invariants at every `ℓ ≠ p`. Over an algebraically closed field, a parameter is semisimple when every parabolic of the L-group containing its image has a Levi subgroup containing it, which for `GL_n` means a semisimple representation. For an algebraically closed `ℤ_ℓ`-field `L`, the semisimple parameters over `L` up to `Ĥ(L)`-conjugacy correspond canonically to `L`-points of the coarse quotient, formed from the invariant functions on each piece. They also correspond to continuous families of values of invariant functions of tuples in `Ĥ ⋊ Q` on tuples of Weil elements, compatible with reindexing and multiplication. In characteristic zero, a nontrivial unipotent representation of `ℤ` in `SL₂` has the same coarse image as the trivial one but is not semisimple.

Excursion operators come from categorical actions, with no condition on `ℓ`. A categorical Hecke datum for a group `Γ` lets the representations of `(Ĥ ⋊ Q)^I`, for finite sets `I`, act on a `ℤ_ℓ`-linear stable ∞-category `C` by endofunctors with an action of `Γ^I`. Every such datum induces a natural algebra map from the excursion algebra of `Γ` to the centre `π₀ End(id_C)`. With reconstruction from invariants, an object whose endomorphism algebra is identified with an algebraically closed field `L` gets a semisimple cocycle `Γ → Ĥ(L)`, unique up to conjugacy, matching its excursion operators.

The theorems on perfect complexes assume that `ℓ` does not divide the order of the torsion of `π₁(Ĥ)`. Then perfect complexes on `[Z¹(W, Ĥ)/Ĥ]` over `ℤ_ℓ` are generated under cones and retracts by those pulled back from the classifying stack `BĤ`. Their Ind-completion is the category of modules over the coordinate ring of `Z¹(W, Ĥ)` in `Ind Perf(BĤ)`. Over a field of characteristic zero the assumption is not needed. The assumption matters: for `Ĥ = PGL_ℓ` over `𝔽̄_ℓ` and `W = ℤ`, the skyscraper at the unit is not generated.

The roadmap builds on SmoothRepresentationsOfLocalGroups, which provides crossed cocycles, the integral cocycle scheme and the excursion algebra, and on ReductiveGroupsPartII for the dual group and the L-group. The geometric spectral action, built outside this roadmap, uses the generation theorems and the centre map. GlobalShtukasAndFunctionFieldLanglands uses reconstruction and continuity for global excursion operators. ModularityAndLanglandsExtensions uses the parameter schemes, the derived stack and its singularities.

Layers 2 and 3 never use the modular representation theory of Layer 4, which Layers 5 and 6 apply under the hypothesis on `π₁(Ĥ)`.

`Suggested.lean` states no theorem yet: the objects it needs are missing at the locked dependency revisions, and its docstring lists them by layer.

## How to read the build

Read Layers 0–6 in order: coefficients and wild enhancements; deformation theory; coarse quotients and excursion operators; semisimple characters; modular representation theory; integral invariants; representation bundles and generation. Layer 0 extends SR.6.1's cocycle and discretization interfaces to condensed coefficients and prescribed projections. Layer 1 needs Layer 0 and the derived foundations. Layers 2 and 3 need Layer 1 and unconditional reductive invariant theory, and in particular never the good-prime results of Layer 4: closed orbits, the excursion presentation, reconstruction and continuity hold at every `ℓ ≠ p`. Layer 4 is the modular representation theory in characteristic `ℓ`. Layer 5 applies Layer 4 to the equivariant refinement of the integral excursion comparison, and Layer 6 applies Layer 4 to the categories of perfect complexes. Prerequisites are cited by layer and subsection number, as §2.4.

## Conventions

Let `E` be a nonarchimedean local field with residue characteristic `p` and residue cardinality `q`, and fix a prime `ℓ ≠ p`. `Ĥ` is a pinned split reductive group scheme over `ℤ_ℓ` (or over `ℤ[1/p]` when the integral scheme is meant), `Q` a finite group acting on `Ĥ` by pinning-preserving automorphisms, and `J = Ĥ ⋊ Q`. A homomorphism `η : Γ → Q` is fixed whenever `Γ` replaces the Weil group: a parameter into `J` lifts this `η`, and changing `η` changes the problem.

Examples with `Ĥ = G_m` use `Q = 1` unless an action is explicitly specified.

A crossed cocycle for an action `α` of `Γ` on `Ĥ` satisfies `c(γδ) = c(γ) α(γ)(c(δ))`, and gauge by `h` is `(h·c)(γ) = h c(γ) α(γ)(h)⁻¹`. The section attached to `c` is `γ ↦ (c(γ), η(γ))` into `Ĥ ⋊ Q`, and gauge corresponds to conjugation of the section by `(h, 1)`. Cocycles are homomorphisms only for the trivial action. In section form, parameters are homomorphisms `Γ →* Ĥ ⋊[β] Q` whose composite with `SemidirectProduct.rightHom` is `η`; the cocycle is the first coordinate, and 0.1's section equivalence identifies this form with `CrossedCocycle (β.comp η)`.

For a `ℤ_ℓ`-algebra `Λ`, the coefficient object is the relatively discrete condensed algebra `Λ_disc ⊗_{ℤ_{ℓ,disc}} ℤ_ℓ`. Its sections over a profinite set `S` are the maps `S → Λ` that take values in a finitely generated `ℤ_ℓ`-submodule `M ⊂ Λ` and are continuous for the ℓ-adic topology of `M`. For an `𝔽_ℓ`-algebra this is the discrete condensed structure; for `Λ = ℚ_ℓ` it admits continuous characters of inertia with infinite image. A continuous map `S → Λ` for some topology on `Λ` does not by itself specify this condition.

Choose a geometric Frobenius `σ` and a tame generator `τ` with `σ⁻¹ τ σ = τ^q`. The geometric degree sends `σ` to `1`; the Weil–Deligne scaling is `q^{-deg(w)}`, so `Ad(φ₀(σ))(σ·N) = q⁻¹ N`. ClassFieldTheory and Dat–Helm–Kurinczuk–Moss use the arithmetic Frobenius `Fr = σ⁻¹`, whose degree is the negative of ours; the conversion is `d_geo = d⁻¹` in multiplicative notation, and the action, degree and Tate character are transported together.

The framed finite-presentation model over `ℤ[1/p]` is the scheme constructed in 1.1. Comparisons between different dense discrete models are canonical only after base change to `ℤ_ℓ`, through continuous extension; a canonical comparison over `ℤ[1/p]` is not used. Framed schemes have relative dimension `dim Ĥ` and absolute dimension `dim Ĥ + 1` over the one-dimensional base; quotient stacks have expected relative dimension zero.

Cohomological indexing is used throughout: a module in degree zero shifted by `[-1]` sits in degree `1`. Tangent and cotangent complexes are derived objects, and continuous Weil cochains are not the cochains of the abstract Weil group with its topology forgotten. Cotangent duality uses `Lie(Ĥ)^*` with the Tate twist; no invariant pairing `Lie(Ĥ) ≅ Lie(Ĥ)^*` is assumed. Singularities are `H^{-1}(L ⊗ T)` with coordinate algebra `Sym H¹(L^∨)`.

The good-filtration t-structure lives on `Ind Perf(BG)` with connective part `D^{≤0}`. `Perf^ind(X/G)` denotes the stable subcategory closed under retracts generated by pullbacks from `Perf(BG)`; equality with `Perf(X/G)` is a generation theorem, never a definition. The centre of a stable ∞-category is `π₀ End(id)`, and a Schur condition on an object `X` includes a specified `L`-algebra isomorphism `π₀ End(X) ≅ L`. In Layer 4, following Fargues–Scholze §VIII.5, `G` denotes a reductive group over an algebraically closed field `L` of characteristic `ℓ` (playing the role of the dual group), and dominant weights are characters of its maximal torus. "Reductive" means connected; a group whose identity component is reductive is called generalized reductive when its component group is finite étale.

The three strengths of the invariant comparison are kept apart:

| Result | Coefficient hypothesis | Owner |
| --- | --- | --- |
| Closed-orbit classification; excursion comparison a universal homeomorphism | every `ℓ ≠ p` | 2.6; SmoothRepresentationsOfLocalGroups SR.6.3, used in 2.9 |
| Excursion comparison an isomorphism | after inverting `ℓ` | SmoothRepresentationsOfLocalGroups SR.6.3, used in 2.9 |
| Scalar integral isomorphism | `ℓ ∤ |π₁(Ĥ)_tors|` | SmoothRepresentationsOfLocalGroups SR.6.3 |
| Isomorphism in `Ind Perf(BĤ)`, higher-cohomology vanishing, all coefficient base changes, generation of `Perf` | `ℓ ∤ |π₁(Ĥ)_tors|` | Layer 4, Layer 5, Layer 6 |

The component idempotents of `Q` are integral even when `ℓ` divides `|Q|`, and the finite-`Q` reconstruction theorem has no prime-to-`|Q|` restriction. For bad primes, independence of the full excursion algebra from the dense discrete model is not known (Fargues–Scholze, remark after Proposition VIII.3.7, p.289); the ℓ-torsion-free quotient is independent, and only that quotient is used where independence matters.

## Layer 0: cocycles, coefficients and wild enhancements

Layer 0 uses SR.6.1's crossed cocycles and finite-wild discretizations, extends their restriction and section APIs to relatively discrete condensed coefficients, and constructs normal wild cutoffs and the geometric-degree normalisation. Its second half defines the wild enhancements of Kurinczuk–Skodlerack–Stevens using the intrinsic twisted centralizer, which differs from the component group of an ordinary centralizer.

### 0.1 Restriction, sections and continuity of crossed cocycles

For a group `Γ` acting on `H` by `α : Γ →* MulAut H`, use SmoothRepresentationsOfLocalGroups SR.6.1, *Crossed cocycles and gauge action*, for `CrossedCocycle α`, its unit and inverse identities, gauge action, equivariant coefficient change and section homomorphism. Define `H¹(Γ,H)` as its gauge-orbit set, and extend the supplied objects as follows (Fargues–Scholze, §VIII.1.1, p.278; Dat–Helm–Kurinczuk–Moss, §1.2, pp.4–6).

- Restriction along `f : Δ →* Γ` sends `c` to `c ∘ f` for the pulled-back action; prove identity, composition, gauge and coefficient-change compatibility and descent to gauge-orbit sets.
- Prove that the section construction is an equivalence, with inverse given by the first coordinate. For fixed `η : Γ →* Q` and `β : Q →* MulAut H`, specialize it to cocycles for `β ∘ η` and lifts `φ : Γ →* H ⋊[β] Q` satisfying `SemidirectProduct.rightHom.comp φ = η`.
- Prove that gauge by `h` becomes conjugation of the lift by `SemidirectProduct.inl h`.
- For topological groups with continuous action, define continuous cocycles as the continuous maps among these cocycles. Prove preservation of continuity by gauge, continuous restriction and continuous coefficient change.

*Needs:* SmoothRepresentationsOfLocalGroups SR.6.1, *Crossed cocycles and gauge action*; Mathlib `SemidirectProduct`, `MonoidHom`, `Subgroup`. SchemeAndStackFoundations layer 1 supplies the comparison with Mathlib's distinct Čech cocycles `CategoryTheory.PresheafOfGroups.OneCocycle`.

**Checks.**

- For trivial `α`, crossed cocycles are exactly group homomorphisms `Γ →* H`; for `Γ = 1` there is exactly one cocycle.
- The gauge of the unit cocycle by `h` evaluates to `h α(γ)(h)⁻¹`; for `Γ = ℤ` acting on `ℚˣ` by inversion at the generator and `h = 2`, the value at the generator is `4`, which pins both the side and the inverse in the gauge formula.
- For `C₂` acting on `ℤ` by negation, `c(s) = 1` is a crossed cocycle (`c(s²) = 1 − 1 = 0`) that is not a homomorphism `C₂ → ℤ`: a definition requiring multiplicativity fails.
- Under the section equivalence, the projection of the section is the identity and its first coordinate is `c`; gauge by `h` becomes conjugation by `inl h`, and the lift attached to the unit cocycle with `η` is `inr ∘ η`.
- Restriction along the trivial map `ℤ → 1` sends every cocycle on `1` to the unit cocycle on `ℤ`, and restriction along `id` is the identity.
- For negation on `ℤ`, `H¹(C₂, ℤ_neg) ≅ ℤ/2`: a cocycle is determined by any integer at the involution, and gauge changes that integer by an even integer.
- `H¹(1,H)` is a singleton. For trivial action, `H¹(ℤ,H)` is the set of conjugacy classes of elements of `H`, by evaluation at a generator.

### 0.2 Condensed L-parameters

Fix the pinned split dual `Ĥ` over `ℤ_ℓ`, its action through finite `Q` and the projection `W_E → Q`. For a `ℤ_ℓ`-algebra `Λ`, define the relatively discrete condensed coefficient algebra `Λ_disc ⊗_{ℤ_{ℓ,disc}} ℤ_ℓ` and an L-parameter as a condensed crossed cocycle `W_E → Ĥ(Λ)` for these coefficients (Fargues–Scholze, §VIII.1.1, p.278).

- Identify sections of the coefficient algebra on a profinite set `S` with maps `S → Λ` taking values in a finitely generated `ℤ_ℓ`-submodule on which they are ℓ-adically continuous.
- Identify condensed cocycles with sections of `Ĥ(Λ) ⋊ W_E → W_E` and with lifts of `W_E → Q` to `Ĥ(Λ) ⋊ Q`, naturally in `Λ`; passing to a lift preserves its first coordinate and prescribed projection.
- Prove extensionality by equality on every test profinite set and section.
- Prove that gauge `h·φ(w) = h φ(w) (w·h)⁻¹` preserves the coefficient and continuity conditions and satisfies identity and multiplication laws.
- Construct restriction to wild inertia with the same coefficient and gauge conventions.
- For a closed embedding `Ĥ ⋊ Q → GL_N`, prove that a cocycle is an L-parameter exactly when its inertia matrix coefficients satisfy the finite-type continuity condition. Compare the cyclotomic normalisation with other conventions after adjoining `√q`.

*Needs:* 0.1; ClassFieldTheory layer 9; LocalFieldsRamification layer 4; ReductiveGroupsPartII RG2.5; Mathlib `Condensed`, `CondensedMod`.

**Checks.**

- For `Ĥ = G_m` with trivial action, L-parameters are continuous characters `W_E → Λˣ` whose inertia values lie in a finitely generated `ℤ_ℓ`-module.
- For an `𝔽_ℓ`-algebra `Λ` the relatively discrete structure is discrete, so every parameter is locally constant on inertia. A continuous map from compact inertia then has finite image; an arbitrary abstract homomorphism with non-open kernel fails this condition.
- For `Λ = ℚ_ℓ`, take the tame ℓ-primary coordinate `t_ℓ : I_E → ℤ_ℓ`, with `t_ℓ(Fr i Fr⁻¹) = q t_ℓ(i)`. In split `GL₂`, set `ρ(i) = [[1,t_ℓ(i)],[0,1]]` and `ρ(Fr) = diag(q,1)`. This is finite-type continuous with infinite inertia image; imposing discrete coefficients would exclude it. The ℓ-adic cyclotomic character itself is unramified for `ℓ ≠ p`, so it cannot witness infinite inertia.
- The projection of the section attached to `φ` at `w` is `w` and its first coordinate is `φ(w)`.

### 0.3 Finite wild ramification

A parameter has finite wild ramification when it is trivial on a relatively open subgroup of `P_E`. For an open `W_E`-normal subgroup `P ⊂ P_E` contained in the kernel of `W_E → Q`, define the finite-wild piece `Par_P` as the parameters trivial on `P` (Fargues–Scholze, Remark VIII.1.2 and Theorem VIII.1.3 with proof, pp.278–280).

- Prove every L-parameter has finite wild ramification: a continuous image of the pro-`p` group `P_E` in an ℓ-adic congruence kernel is trivial, and reduction modulo `ℓ` leaves finite image.
- For `P′ ⊂ P`, inflation gives an injective map `Par_P → Par_{P′}`, compatible with identity and composition.
- For a normal subgroup `P` killing the action, a cocycle trivial on `P` descends uniquely to `W_E/P`; on representatives its value is the original cocycle value. Prove that this is inverse to inflation and commutes with gauge, including for continuous parameters.
- For a continuous homomorphism on a topological group with compact wild subgroup and `T₁` target, prove that the kernel on that subgroup is open if and only if its image is finite.
- For a normal wild subgroup `P` and the section homomorphism `s_c(γ)=(c(γ),η(γ))`, construct the normal cutoff `U=P ∩ ker s_c`. Prove that it lies in `P ∩ ker η`, kills `c`, and contains every subgroup of `P ∩ ker η` killing `c`.
- Prove the cutoff is relatively open when `c` has finite image on `P` and `η|P` is continuous into discrete `Q`, is unchanged by gauge, and pulls back along a homomorphism to the cutoff of the restricted data, with wild subgroup pulled back as well.

*Needs:* 0.2; LocalFieldsRamification layer 4.

**Checks.**

- An unramified parameter lies in the piece `P = P_E` when `Q` is unramified; for `P′ ⊂ P`, triviality on `P` implies triviality on `P′`, which fixes the direction of inflation.
- For coefficients in a finite extension of `ℚ_ℓ`, the condition is finite image of wild inertia.
- For the identity cocycle of the discrete group `ℤ`, the kernel `{0}` is open but the image is infinite: compactness cannot be dropped from the open-kernel/finite-image equivalence. For the identity map of `C₂` with the indiscrete topology on both sides, the image is finite and the map continuous but the kernel is not open: the `T₁` hypothesis cannot be dropped.
- For `Γ = Q`, `η = id` and the unit cocycle, the cutoff is `{1}` even for trivial action, so replacing `ker η` by the kernel of the action is wrong; for trivial `Q` and the identity cocycle `Γ → Γ` the cutoff is `{1}`, which distinguishes it from `P ∩ ker η`; for trivial `H` and `Q` the cutoff is `P`.
- For `Γ = H = Q = S₃` with `η = id`, conjugation action and the unit cocycle, gauge by `(01)` changes the value at `(12)` to a nonidentity permutation, yet the cutoff stays `{1}`: the identity fibre of the cocycle alone is not gauge invariant.
- The unit cocycle of `C₂` acting on `ℤ` by negation kills the whole source but does not descend to the trivial quotient, because the action does not: the action-kernel hypothesis of descent cannot be dropped.

### 0.4 Discrete Weil models and the geometric degree

For an open `W_E`-normal subgroup `P ⊂ P_E` killing the action, use SmoothRepresentationsOfLocalGroups SR.6.1, *Finite-wild Weil discretization*, for the finitely presented dense discrete `W ⊂ W_E/P`, and *ℓ-adic cocycle extension and changes of discretization* for unique extension and canonical ℓ-adic comparisons. Define geometric degree by negating ClassFieldTheory's arithmetic degree, and define the Tate character for a unit `q_Λ ∈ Λˣ` by `w ↦ q_Λ^{−d_geo(w)}` (Fargues–Scholze, proof of Theorem VIII.1.3, pp.279–280; Dat–Helm–Kurinczuk–Moss, §4.1, Corollary 4.2, pp.30–31).

- Identify relatively ℓ-adic continuous cocycles on the dense model with condensed cocycles, naturally in every `ℤ_ℓ`-algebra and compatibly with gauge and restriction. Fix every value at `w ∈ W`; use the tame matrix's finite unipotent binomial expansion for locally finite-type coefficient continuity. The resulting extension agrees with the supplied extension, including identity and composition of model comparisons; no canonical independence over `ℤ[1/p]` is asserted.
- Prove that negating the degree twice is the identity, preserves its kernel, and commutes with precomposition. In multiplicative notation the conversion is inversion of the degree homomorphism, not inversion of the Weil group.
- Prove that the Tate character takes arithmetic Frobenius to `q_Λ`, geometric Frobenius to `q_Λ⁻¹`, and inertia to `1`, and commutes with precomposition.
- Transport action and degree together under `σ=Fr⁻¹`, turning the tame relation into `σ⁻¹ τ σ=τ^q`.

*Needs:* SmoothRepresentationsOfLocalGroups SR.6.1, *Finite-wild Weil discretization*, *ℓ-adic cocycle extension and changes of discretization*; 0.1–0.3; ClassFieldTheory layer 9; LocalFieldsRamification layer 4; Mathlib `zpowersHom`.

**Checks.**

- For `d(Fr) = 1`, `d_geo(Fr)=−1` and `d_geo(Fr⁻¹)=1`; inertia, of degree zero, has geometric degree zero, and the zero degree map is fixed by the conversion.
- With `q = 3` the Tate character takes the value `3` at arithmetic Frobenius and `1/3` at geometric Frobenius, and the value `1` on inertia: a convention that forgot to invert would give `3` at `σ`.
- For `Ĥ = G_m`, the tame relation forces `χ(τ)^{q−1} = 1`; replacing geometric Frobenius by the arithmetic one in `σ⁻¹ τ σ = τ^q` gives `Fr τ Fr⁻¹ = τ^q`, the arithmetic relation.
- Changing the tame generator scales the normalised monodromy coordinate; the comparison of parameter functors is canonical, not an equality of unnormalised monodromy operators.

### 0.5 Wild inertial parameters

For a group projection `π : L → W` and a homomorphism `i : P → W`, define a wild inertial parameter as a homomorphism `ρ : P → L` admitting some `φ : W → L` with `π ∘ φ=id` and `φ ∘ i=ρ`. The extension is a condition, not chosen data. For the classical case, let `G` be quasi-split classical over a local field of odd residual characteristic with complex dual. Define admissible parameters as continuous homomorphisms `φ : W_F × SL₂(ℂ) → ᴸG` with prescribed Weil projection, finite inertia image after projection to `Ĝ ⋊ Q`, Frobenius-semisimple Weil restriction and algebraic `SL₂` restriction. Define `S_φ=C_Ĝ(φ)/(C_Ĝ(φ)° Z(Ĝ)^{W_F})`, enhancements as irreducible complex representations of `S_φ`, and `Lang(G)` as their `Ĝ`-conjugacy classes. A classical wild parameter must admit such an admissible extension; the abstract section condition alone does not impose admissibility (Kurinczuk–Skodlerack–Stevens, §§1.20–1.21, pp.8–9).

- Prove that a wild parameter satisfies `π ∘ ρ=i` and is determined by its underlying homomorphism.
- Construct restriction of admissible parameters to wild inertia, with underlying map `φ|P`, and its compatibility with conjugation.
- Construct the conjugation action of `ker π` on wild parameters, with identity and multiplication laws, and form the classical `Ĝ`-conjugacy classes.
- For `L=H ⋊ W`, prove that conjugation by `h ∈ H` changes the first coordinate to `h ρ(p)_H α(i(p))(h)⁻¹`, agreeing with gauge in 0.1. No wild local Langlands correspondence is asserted.

*Needs:* 0.2; ReductiveGroupsPartII RG2.5; LocalFieldsRamification layer 4.

**Checks.**

- The parameter `p ↦ (1, p)` with trivial dual-group component is extended by the standard unramified admissible parameter.
- A finite-image Weil homomorphism with trivial `SL₂` part is admissible. In split `SL₂`, the homomorphism trivial on inertia with nonidentity unipotent Frobenius has the projection and continuity properties but fails Frobenius semisimplicity. An infinite-image unipotent inertia homomorphism fails finite inertia even if it is a condensed parameter.
- Restricting `hφh⁻¹` gives `hρh⁻¹`; two admissible extensions with the same restriction define the same wild inertial parameter.
- When `i` is injective and `P` nontrivial, the constant homomorphism `p ↦ 1` is not a wild inertial parameter, since `π ∘ ρ = i` fails: a definition asking only that some extension exist without the section equation would accept it.
- In `L = W = S₃` with `π = i = id`, conjugation by `(01)` sends `(12)` to `(02)`, changing the prescribed value; only elements of `ker π` may conjugate.

### 0.6 Twisted wild centralizers

For a wild inertial parameter `ρ` with `P_F` normal in `W_F`, define its twisted wild centralizer as the set of `(g,w) ∈ ᴸG` satisfying `(g,w)ρ(w⁻¹pw)(g,w)⁻¹=ρ(p)` for all `p ∈ P_F` (Kurinczuk–Skodlerack–Stevens, §1.21, p.8).

- Prove closure under identity, multiplication and inverse, so this is a subgroup.
- Prove that projection to `W_F` is surjective, with kernel `C_Ĝ(ρ)`, and that all values of an extending section lie in this subgroup.
- For a chosen admissible extension `φ`, construct its isomorphism with `C_Ĝ(ρ) ⋊_{Ad φ} W_F`, sending an L-group element over `w` to its quotient by `φ(w)` in the first coordinate and to `w` in the second. Prove that only this splitting depends on `φ`; the subgroup is intrinsic. It is not the ordinary centralizer of `ρ(P_F)` in the L-group.

*Needs:* 0.5; Mathlib `Subgroup`, `MonoidHom`.

**Checks.**

- For `ρ(p) = (1, p)` and trivial `P_F`-action on `Ĝ`, the twisted centralizer is the whole L-group.
- The elements above `w = 1` are exactly the usual centralizer of `ρ` in `Ĝ`.
- With `H = 1`, `P = W = S₃` and `ρ = inr ∘ P.subtype`, the value `inr (01)` lies in the twisted centralizer but does not commute with `ρ((12))`. Thus the ordinary centralizer excludes a genuine section value.
- For every admissible extension `φ`, each `φ(w)` lies in the twisted centralizer.

### 0.7 The centre of the local Weil group

For each nonarchimedean local field `F` of odd residual characteristic, prove that the centre of its local Weil group `W_F` is trivial. A central Weil element is central in the absolute Galois group by density. For each finite Galois `L/F`, it therefore acts trivially on the abelianization of `G_L`. In mixed characteristic, conjugation-equivariant local reciprocity and injectivity of the local Artin map force its restriction to fix `Lˣ`. In equal characteristic, construct the Artin–Schreier identification `H¹(G_L, 𝔽_p) = L/(x^p−x)` and prove that every nonidentity finite-order automorphism of `L` acts nontrivially on this quotient. For a wild automorphism `t ↦ t + c t^{r+1} + …`, use `t^{-n}` with `n > r` and `p ∤ n(n−r)`; its difference has a pole of order prime to `p`. Residue-field and tame automorphisms are detected by coefficients and prime-to-`p` pole orders. This proves triviality on every `L`, hence on the separable closure (Kurinczuk–Skodlerack–Stevens, §1.21, equation (1.1), p.8; local reciprocity and conjugation as in ClassFieldTheory layers 3, 6–9; Artin–Schreier exact sequence, Stacks [0A3J](https://stacks.math.columbia.edu/tag/0A3J)). The equal-characteristic Artin–Schreier identification and pole test are targets here; full Artin–Schreier–Witt reciprocity is not an input. *Needs:* ClassFieldTheory layers 3, 6–9 with their mixed-characteristic hypotheses; LocalFieldsRamification layers 1–4; 0.1.

**Checks.**

- In a mixed-characteristic finite Galois extension, a nonidentity automorphism moves an element of `Lˣ`, and its Artin image detects the conjugation action.
- For `L = 𝔽_p((t))`, `p` odd, the involution `t ↦ −t` moves the class of `t^{-1}` in `L/(x^p−x)`.
- The tame quotient alone cannot prove centre-freeness of the full Weil group: every element of wild inertia has trivial image there; finite ramified extensions and their abelian characters are essential.

### 0.8 Wild enhancement groups

Define the wild enhancement group `S_ρ=Z(C_{ᴸG}(ρ))/Z(Ĝ)^{W_F}`, using the twisted centralizer of 0.6 and the embedding `z ↦ (z,1)` of the invariant dual centre (Kurinczuk–Skodlerack–Stevens, §1.21, equation (1.1), p.8).

- Given an admissible extension `φ`, identify the numerator with `Z(C_Ĝ(ρ))^{φ(W_F)}`, preserving the embedded dual centre; this uses the trivial centre of `W_F` from 0.7.
- Prove this numerator lies in `C_Ĝ(φ(W_F × SL₂(ℂ)))`; inflation from `S_φ` followed by restriction therefore gives a functor `Rep(S_φ) → Rep(S_ρ)` trivial on the invariant dual centre.
- Construct conjugation transport of `S_ρ` and its representations for `h ∈ Ĝ`, and prove that restriction of enhancements commutes with it. The group `S_ρ` is not `π₀ C_Ĝ(ρ)`.

*Needs:* 0.6; 0.7; ReductiveGroupsPartII RG2.5; Mathlib `Subgroup.center`, `Representation`.

**Checks.**

- For the trivial dual-group component `ρ(p) = (1, p)`, the numerator is `Z(Ĝ)^{W_F}` and `S_ρ` is trivial; the constant map `p ↦ 1`, which loses the projection, cannot serve as this test.
- For `G = Sp₂` and `Ĝ = SO₃`, a ramified cyclic cubic character of `W_{ℚ₃}` gives a nontrivial wild parameter `diag(θ, θ⁻¹, 1)`. Its centralizer is the diagonal torus `T`, the Weil action on `T` is trivial, and `S_ρ = T`; its full parameter centralizer is connected, so `S_φ = 1`.
- For the `S₃` quotient of `W_{ℚ₃}` from the splitting field of `X³−3`, use the orthogonal representation `std₂ ⊕ sign` into `SO₃`. Wild inertia maps onto `C₃`, its centralizer is `T`, and the tame involution inverts `T`. Hence `S_ρ = μ₂` and `S_φ = C₂`; both characters restrict nontrivially or trivially as expected.
- The restricted representation is trivial on `Z(Ĝ)^{W_F}`.
- Conjugating `φ` and `ρ` by `h` transports the restricted representation along the conjugation equivalence.

### 0.9 Extended wild inertial parameters

In the classical setting of 0.5, define an extended wild parameter as a pair `(ρ,χ_ρ)` where `χ_ρ` is the restriction to `S_ρ` of an irreducible enhancement of some admissible extension of `ρ`, and write `Wild(G)` for their `Ĝ`-conjugacy classes (Kurinczuk–Skodlerack–Stevens, §1.21, pp.8–9).

- Prove that the classical isotypic decomposition expresses the centralizer through general linear, symplectic and orthogonal factors, with the special-orthogonal determinant condition. Deduce that `S_φ` is an elementary abelian 2-group, hence every irreducible complex enhancement and its restriction is one-dimensional.
- Construct restriction `Lang(G) → Wild(G)`, sending `(φ,χ_φ)` to `(φ|P_F,χ_φ|S_ρ)`, and prove independence of the representative under conjugation.
- Construct the forgetful map from `Wild(G)` to conjugacy classes of wild inertial parameters, and prove that its composite with restriction is ordinary wild restriction. Retain quasi-split classical groups, odd residual characteristic and complex coefficients throughout.

*Needs:* 0.5; 0.8; ReductiveGroupsPartII RG2.5.

**Checks.**

- For trivial dual-group component `ρ(p) = (1,p)`, `S_ρ = 1` and every restricted enhancement is its one-dimensional trivial representation.
- For the ramified cyclic cubic parameter of 0.8, `S_ρ = T` but `S_φ = 1`: the trivial character extends, while a nontrivial character of `T` does not arise from any admissible extension of this same `ρ`, since `C_Ĝ(φ) ⊂ T` remains connected.
- For the dihedral parameter of 0.8, `S_ρ = S_φ = C₂`, and both the trivial and sign character give extended wild parameters.
- Conjugate enhanced Langlands parameters have the same image in `Wild(G)`.
- Forgetting the enhancement of the restricted pair `(φ,χ_φ)` gives the conjugacy class of `φ|_{P_F}`.

### Examples

The section form pins the conventions: for `Γ = ℤ` acting on `ℚˣ` by inversion, the gauge of the unit parameter by `2` has first coordinate `4` at the generator, and the geometric degree of arithmetic Frobenius is `−1`, with Tate character `1/3` at geometric Frobenius when `q = 3`. The `S₃` examples of 0.3 and 0.5 show that the cutoff must use the prescribed projection and that only `ker π` may conjugate wild parameters.

### Dependencies

SmoothRepresentationsOfLocalGroups SR.6.1; ReductiveGroupsPartII RG2.5; ClassFieldTheory layer 9; LocalFieldsRamification layer 4; SchemeAndStackFoundations layer 1 (Čech comparison only); Mathlib group theory and condensed sets.

## Layer 1: integral parameter spaces and deformation theory

Finite wild cutoffs reduce the parameter space to finitely presented equations, whose union over all cutoffs is the full scheme. Flatness, the complete-intersection property and the dimension bound come first; the derived parameter stack and its classicality follow; the cotangent complex then gives deformation theory, the Weil–Deligne comparison and the singularity stack with its support theory.

§§1.1–1.2 identify the supplied integral cocycle schemes with finite-wild condensed parameters and assemble them into the all-depth parameter scheme with its clopen finite-wild pieces; the flatness theorem 1.5 and the coarse quotients of 2.1 consume both, and 1.4, 1.6, 1.8, 1.14, 4.4 and 4.9 use the scheme of 1.1. §§1.3–1.5 compute the amplitude and Euler characteristic of Weil cohomology, bound the fibre dimension of the finite-wild cocycle schemes, and deduce that these schemes are flat complete intersections of the expected dimension; classicality 1.9 consumes 1.3 and 1.5, duality 1.10 consumes 1.3, and 1.6, 1.16 and 5.2 use 1.5. §§1.7–1.9 construct the derived parameter stack with its quasi-coherent and perfect categories, using faithfully flat descent of module categories, and prove that for finite-wild `W` it is the classical quotient `[Z¹(W, Ĥ)/Ĥ]`; the categories of 4.5, 4.19 and 6.1 consume 1.8, the presentation 2.8 consumes 1.9, and the cotangent complex 1.11 consumes both. §§1.13–1.15 define Weil–Deligne parameters, prove quasi-unipotence with the nilpotent logarithm and exponential on parameter families, and prove the rational monodromy comparison 1.15, which consumes 1.13 and 1.14. §§1.16–1.18 construct the singularity stack and the dual nullcone, the Hochschild operators that give singular support of parameter complexes, and the nilpotence of singularity fibres at parameters over fields of characteristic zero, or when `ℓ ∤ q^{en} − 1` for every degree `e` of a homogeneous generator of the Chevalley invariants, `n` being the residue degree of the extension cutting out the action; ModularityAndLanglandsExtensions consumes 1.11 and 1.16–1.18 for nilpotent singular support on the parameter stack.

### 1.1 ℓ-adic representability of finite-wild parameters

Use SmoothRepresentationsOfLocalGroups SR.6.1, *One integral finite-wild cocycle scheme*, for `Z¹(W,Ĥ)` over `ℤ[1/p]`, with its universal cocycle, point equivalence and gauge coaction (Dat–Helm–Kurinczuk–Moss, §1, pp.4–7, §4.1, Theorem 4.1, pp.29–30; Fargues–Scholze, proof of Theorem VIII.1.3, p.280).

- Identify its base change to `ℤ_ℓ` with 0.3's finite-wild condensed parameter functor through 0.4, naturally in coefficients and equivariantly for gauge.
- Transport the supplied presentation: for `C=O(Ĥ)` and the coproduct `T` indexed by finite generators of `W`, quotient by the ideal `J` generated by `c(r)(a)−ε(a)` for relators `r` and algebra generators `a` of `C`; retain the nilpotents of `T/J`.
- Construct the presentation equivalence by the representing property and prove it fixes all universal evaluations, so changes of presentation identify the same scheme.

*Needs:* SmoothRepresentationsOfLocalGroups SR.6.1, *One integral finite-wild cocycle scheme*, *ℓ-adic cocycle extension and changes of discretization*; 0.1; 0.4; SchemeAndStackFoundations layer 1.

**Checks.**

- For `W = F_n` the scheme is `Ĥⁿ` with twisted diagonal conjugation; for `W = 1` it is the base.
- For `Ĥ = G_m` with trivial action the tame scheme is `G_m × μ_{q−1}`; in the fibre at `2` for `q = 3`, the universal element `t − 1` is nonzero with square zero, so the scheme is not its reduction.
- For the unramified action with arithmetic Frobenius inverting `G_m`, the tame scheme is `G_m × μ_{q+1}`: its tame coordinate `b` satisfies `b⁻¹ = b^q`. For `q = 3` in characteristic `2`, `(b − 1)⁴ = 0` but `(b − 1)² ≠ 0`.
- Its `ℤ_ℓ`-points on `ℤ_ℓ`-algebras agree with the finite-wild condensed parameters of 0.3.

### 1.2 Clopen finite-wild pieces

Prove that the parameter scheme `Z¹(W_E, Ĥ)` over `ℤ_ℓ` is the filtered union of the finite-wild pieces `Z¹(W_E/P, Ĥ)`, that for `P′ ⊂ P` the `P`-piece is open and closed in the `P′`-piece, and that the union is a disjoint union of affine schemes of finite type after separating the clopen wild-kernel strata: the condition `φ(γ) = 1` is clopen for `γ` of finite `p`-power order because `p` is invertible, finitely many such conditions cut out the `P`-piece, and every parameter has an open wild kernel (Fargues–Scholze, proof of Theorem VIII.1.3, pp.279–280). Use SmoothRepresentationsOfLocalGroups SR.6.2, *Finite wild strata and reductive centralizers*, for the fixed-depth wild strata after integral-closure base change, with their smooth restriction orbits and centralizers (Dat–Helm–Kurinczuk–Moss, Theorem 3.1 and §4.1, equations (4.1)–(4.2)); distinguish these from varying the depth. *Needs:* SmoothRepresentationsOfLocalGroups SR.6.2, *Finite wild strata and reductive centralizers*; 0.3; 1.1; ReductiveGroupsPartII RG2.2.3.

**Checks.**

- The full union is not quasi-compact when infinitely many wild strata occur.
- For `P′ = P` the inclusion is the identity.
- For trivial `Ĥ` every piece is the base.

### 1.3 Weil cohomology: amplitude and Euler characteristic

For a free `Λ`-module `M` of finite rank with a condensed action of `W_E` in the relatively discrete convention, prove that `RΓ(W_E, M)` is a perfect complex of `Λ`-modules with amplitude in `[0, 2]` and Euler characteristic zero; for field coefficients, `dim H⁰ − dim H¹ + dim H² = 0`. The proof kills an open wild kernel (exact invariants for a finite `p`-group), then resolves tame ℓ-primary inertia and the Frobenius `ℤ` each by a two-term complex; the total complex has amplitude `[0, 2]` and alternating rank zero, and the same calculation on a finite-wild dense `W` gives the derived deformation complex (Fargues–Scholze, the dimension argument in the proof of Theorem VIII.1.3 and Proposition VIII.2.2, pp.280–282). Cohomology is continuous (condensed), not abstract cohomology of `W_E` with its topology forgotten. *Needs:* 0.4; ClassFieldTheory layer 9; LocalFieldsRamification layer 4; EnhancedDerivedSheaves E5 *presentability*; Tau Ceti `TauCeti.ContinuousCohomology.continuousCohomologyFunctor`; Mathlib `Module.Free`.

**Checks.**

- For the trivial rank-one `ℚ_ℓ`-representation, `H⁰` and `H¹` are one-dimensional and `H² = 0`.
- For `ℚ_ℓ(1)`, `H⁰ = 0`.
- The alternating sum is zero in both cases.

### 1.4 Unipotent classes and the Frobenius–tame dimension bound

For a smooth affine finite-type group `H` over `𝔽̄_ℓ` with reductive identity component, first prove that it has finitely many unipotent conjugacy classes. The connected finiteness input and its use here are stated in the proof of Fargues–Scholze Lemma VIII.1.4, p.281, which credits Lusztig 1976. For the disconnected step, descend `H` to a finite subfield and use Fulman–Guralnick 2012, Corollary 2.6, pp.3028–3029; that corollary assumes a finite-field model and transfers finiteness from the identity component. Let `σ` act on `ℤ/ℓ^mℤ` by multiplication by `q`. Prove that the scheme `Hom(ℤ/ℓ^mℤ ⋊ σ^ℤ, H)` has dimension at most `dim H`: stratify by the unipotent class of the image of the generator; on a stratum the generator has `dim H − dim Z_H(x)` choices and the choices of `σ`, when nonempty, form a torsor under `Z_H(x)`. Deduce that every geometric fibre of the finite-wild cocycle scheme has dimension at most `dim Ĥ`, after stratifying the finite prime-to-ℓ part of inertia and replacing `Ĥ` by the fixed group of that finite group, whose identity component is reductive by ReductiveGroupsPartII RG2.2.3 *finite-group-fixed-points-reductive* (Fargues–Scholze, Lemma VIII.1.4 and the end of the proof of Theorem VIII.1.3, pp.280–281). Layer 4 is not used here. *Needs:* ReductiveGroupsPartII RG2.2.3, RG2.5; ReductiveGroups layer 7; 1.1.

**Checks.**

- For `H = G_m` the image of the tame generator is finite while Frobenius varies in a one-dimensional torus, so the bound `1` is attained.
- For `H` finite the scheme is finite.
- For any `H` the stratum where the tame generator maps to `1` has dimension exactly `dim H`, since `σ` is then arbitrary: the bound is sharp.

### 1.5 Flat complete-intersection parameter schemes

Use SR.6.1's flatness and relative fibre dimension `dim Ĥ` for the supplied finite-wild `Z¹(W, Ĥ)` over `ℤ[1/p]`. Prove its relative complete-intersection property, with absolute dimension `dim Ĥ + 1`, and prove that after base change to `ℤ_ℓ` these schemes represent the finite-wild parameters and their clopen union represents all condensed L-parameters; and that the quotient stack `[Z¹/Ĥ]` has relative dimension zero. The finite presentation gives a complete-intersection presentation of the expected lower bound, 1.4 gives the upper bound, and the regular-sequence criterion gives syntomicity; no condition on `ℓ` and `π₁(Ĥ)_tors` is imposed (Fargues–Scholze, Theorem VIII.1.3 and proof, pp.279–281; Dat–Helm–Kurinczuk–Moss, Theorem 4.1 and proof, pp.29–30). *Needs:* SmoothRepresentationsOfLocalGroups SR.6.1, *One integral finite-wild cocycle scheme*; 1.1; 1.2; 1.3; 1.4; DeformationAndDerivedPatchingAlgebra §§3.2–3.4; SchemeAndStackFoundations layer 1; Mathlib `Module.Flat`, `RingTheory.Sequence.IsRegular`.

**Checks.**

- Relative dimension `dim Ĥ`, absolute dimension `dim Ĥ + 1` and stack dimension `0` are distinguished.
- For the tame torus, `μ_{q−1}` is finite flat and nonreduced in characteristic `ℓ` dividing `q − 1`.
- For `W = F_n` the scheme is smooth.

### 1.6 DHKM and FS integral models

Identify the supplied Dat–Helm–Kurinczuk–Moss discretization (arithmetic Frobenius) with the dense tame subgroup used by Fargues–Scholze (geometric Frobenius) on the same SR.6.1 finite-presentation cocycle scheme over `ℤ[1/p]` after `σ = Fr⁻¹` and matching of the wild quotient, action and dual model. Prove that Fargues–Scholze's `ℤ_ℓ`-models are its base changes; that independence of choices holds canonically over `ℤ_ℓ` by continuous extension, not for the framed `ℤ[1/p]`-models; and that the DHKM dimension `dim Ĥ + 1` is absolute while the FS dimension `dim Ĥ` is relative (Dat–Helm–Kurinczuk–Moss, §4.1, Theorem 4.1 and Corollary 4.2, pp.29–31; Fargues–Scholze, Theorem VIII.1.3 and proof, pp.279–281). The comparison fixes every universal cocycle evaluation; its canonical ℓ-adic comparison is the supplied SR.6.1 comparison through 0.4. *Needs:* SmoothRepresentationsOfLocalGroups SR.6.1, *One integral finite-wild cocycle scheme*, *ℓ-adic cocycle extension and changes of discretization*; 1.1; 0.4; 1.5.

**Checks.**

- Replacing geometric Frobenius by its inverse turns `σ⁻¹ τ σ = τ^q` into `Fr τ Fr⁻¹ = τ^q`.
- For `Ĥ = G_m` both models are `G_m × μ_{q−1}`.
- The two dimension counts differ by one.

### 1.7 Faithfully flat descent for enhanced modules

For a faithfully flat map `A → B` of animated commutative rings (flat with faithfully flat `π₀A → π₀B`), construct the symmetric monoidal equivalence `Mod_A ≃ Tot Mod_{B^{⊗_A(•+1)}}`, using derived tensor products. Prove compatibility with coefficient change and refinement of covers, and descent of dualizable objects, giving the corresponding equivalence for `Perf`. Construct this for arbitrary animated coefficient rings and faithfully flat maps; finite presentation and a uniform descendability bound are not hypotheses (Lurie, *Spectral Algebraic Geometry*, Theorem D.6.3.1 and Corollaries D.6.3.3–D.6.3.4, pp.2177–2178). The proof uses the complete connective module category, flat hyperdescent, and stabilization. EnhancedDerivedSheaves E5:descent supplies the special case for descendable maps and is used with its hypotheses verified. *Needs:* EnhancedDerivedSheaves E5 *abstract*, *presentability*, *animation*; DerivedModuleAlgebra §§0.8–0.10.

**Checks.**

- For `A → A`, totalization is `Mod_A` and the tensor unit descends to itself.
- The Zariski cover `A → A[1/f] × A[1/g]` with `(f,g) = A` recovers gluing on the intersection, including the perfect subcategories.
- For `𝔽_p → 𝔽_p[ε]/ε²`, the map is faithfully flat and descent recovers `Mod_{𝔽_p}`; reduction back to `𝔽_p` is not flat, so the theorem cannot be applied in the opposite direction.

### 1.8 Derived parameter stacks

Construct the derived mapping stack `Map_{BQ}(BW,B(Ĥ ⋊ Q))` over `BQ` for finite-wild discrete `W`, together with its fibre framed at the base point, the derived crossed-cocycle functor. Construct its enhanced quasi-coherent category as the totalization of module categories on the action-groupoid nerve, and define its perfect category by chartwise dualizability (Fargues–Scholze, Proposition VIII.2.1 and proof, p.281; Zhu, §3.1, Remark 3.1, Proposition 3.7 and setup, pp.31–35).

- Prove that forgetting the framing is the quotient by `Ĥ`, and that on classical rings its points are ordinary crossed cocycles modulo gauge.
- Prove that restriction and coefficient change preserve locally perfect complexes.
- Construct the animated mapping functor from the coherent limits of E0/E3 and the animated rings of E5. Prove presentation independence and fpqc descent by 1.7.
- Identify ordinary charts with SchemeAndStackFoundations layer 1 quasi-coherent descent and EnhancedDerivedSheaves E1.8 locally perfect complexes. This target supplies the mapping-stack and quotient-stack enhancements.

*Needs:* 1.1; 1.7; EnhancedDerivedSheaves E0, E3 and E5 *animation*, *abstract*, *presentability*, E5:descent; SchemeAndStackFoundations layer 1; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `W = 1` over the trivial quotient the unframed stack is `BĤ` and the framed space is a point.
- For `W = F_n` with trivial quotient the stack is `[Ĥⁿ/Ĥ]` and the framed space is `Ĥⁿ`.
- Changing the framing by `h` acts by `c(γ) ↦ h c(γ) α(γ)(h)⁻¹`, the gauge formula of 0.1.
- On an affine chart `Spec A`, `QCoh` is the enhanced category of `A`-modules and `Perf` its dualizable objects; `A` is the tensor unit.
- For the quotient of `Ĥ` by its free left-translation action, the totalization is `Mod_Λ` and its perfect part is `Perf(Λ)`, as for the point quotient.
- For `BĤ`, a module without coherent action descent data is not an object of `QCoh(BĤ)`; dropping the nerve would wrongly give only `Mod_Λ`.

### 1.9 Classicality of the derived cocycle scheme

Prove that the derived framed cocycle scheme of a finite-wild `W` is classical and equals the base change of 1.1's scheme to `ℤ_ℓ`, and that the unframed derived stack equals `[Z¹(W, Ĥ)/Ĥ]`. The tangent complex computed by Weil cochains has Euler characteristic zero for the unframed stack; the classical scheme is a flat complete intersection of that expected dimension (1.5), so the derived zero-locus presentation has no higher homotopy; Zhu's strong-continuity comparison identifies the continuous and discrete derived moduli problems (Fargues–Scholze, Proposition VIII.2.1 and proof, p.281; Zhu, Proposition 3.7, Lemma 3.9 and proofs, pp.32–35). Equality on classical points alone is weaker. *Needs:* 1.8; 1.5; 1.3; DerivedModuleAlgebra §§0.4, 0.8–0.10; EnhancedDerivedSheaves E5 *animation*.

**Checks.**

- For `W = F_n` the derived presentation is the smooth classical `Ĥⁿ`.
- For `W = 1` it is the base.
- For the tame torus the derived and classical schemes agree although the latter is nonreduced at `ℓ | q − 1`. The expected-dimension hypothesis is essential: the derived zero locus of the zero function on `Spec k` has nonzero `H⁻¹`, despite having the same ordinary points as `Spec k`.

### 1.10 Local Tate duality for Weil cochains

For a free `Λ`-module `M` of finite rank with a condensed `W_E`-action, `Λ` a `ℤ_ℓ`-algebra and `ℓ ≠ p`, prove that `RΓ(W_E, M)` is perfect and that there is a natural isomorphism `RΓ(W_E, M)^∨ ≅ RΓ(W_E, M^∨(1))[2]`; the tame ℓ-primary generator contributes the Tate twist and the two cohomological degrees the shift (Fargues–Scholze, Proposition VIII.2.2 and its proof by comparison with `W`-cohomology, p.281). The proof uses the two-step tame and Frobenius resolution of 1.3 and its trace pairing, not the geometric Poincaré duality of Fargues–Scholze's Chapter VII. *Needs:* 1.3; ClassFieldTheory layer 9; LocalFieldsRamification layer 4; EnhancedDerivedSheaves E5 *presentability*.

**Checks.**

- For trivial `ℚ_ℓ` coefficients the pairing `H⁰(M) × H²(M^∨(1)) → ℚ_ℓ` is perfect of rank one.
- For `M = ℚ_ℓ(1)` the roles of `H⁰` and `H²` are exchanged.
- The shift is `[2]`, not `[−2]`.

### 1.11 Cotangent complexes of parameter stacks

Prove that at a parameter `φ` over `Λ` the tangent complex of `[Z¹(W_E, Ĥ)/Ĥ]` is `RΓ(W_E, Lie(Ĥ)_{Ad φ})[1]` and that the pulled-back cotangent complex is `RΓ(W_E, Lie(Ĥ)^*_{Ad φ}(1))[1]`; consequently `H⁰` of the adjoint cochains gives infinitesimal automorphisms, `H¹` deformations and `H²` obstructions. Differentiate the mapping stack (the tangent of `BĤ` is `Lie(Ĥ)[1]` and maps from `BW` take derived invariants), dualise and apply 1.10 (Fargues–Scholze, Proposition VIII.2.1 and Corollary VIII.2.3, p.281). `Lie(Ĥ)^*` is the dual module, identified with `Lie(Ĥ)` only by a chosen invariant perfect pairing; the naive `Algebra.Extension.H1Cotangent` cannot represent this complex. *Needs:* 1.8; 1.9; 1.10; DerivedModuleAlgebra §§0.4, 0.8–0.10; ReductiveGroupsPartII RG2.5.

**Checks.**

- At the trivial `ℚ_ℓ`-valued parameter of a one-dimensional torus, deformations are one-dimensional and obstructions vanish.
- The Euler characteristic of the adjoint complex is zero.
- At a parameter of `W = 1` the tangent complex is `Lie(Ĥ)[1]`.

### 1.12 Lie invariants and the coadjoint nullcone

Let `G` be a split connected reductive group over a field `k`, with split maximal torus `T`, Weyl group `W`, and Lie algebras `𝔤` and `𝔱`. In characteristic zero use the adjoint restriction map in the supplier contract and the complex zero-fibre construction of NilpotentOrbits N1 and N5.0, transporting it by rational descent to the split characteristic-zero setting. In positive characteristic assume the characteristic is very good for each irreducible root component: it does not divide `r+1` for type `A_r`, is not `2` for types `B`, `C`, `D`, is neither `2` nor `3` for `G₂`, `F₄`, `E₆`, `E₇`, and is not `2`, `3` or `5` for `E₈`; a torus imposes no root condition. Extend the invariant theorem to this setting, and construct the coadjoint quotient `χ* : 𝔤* → Spec k[𝔤*]^G` (Fargues–Scholze, proof of Proposition VIII.2.11, pp.284–285).

- Supply a `G`-invariant nondegenerate bilinear form on `𝔤` under these hypotheses, giving a linear equivariant isomorphism `𝔤 ≅ 𝔤*`. Use the central-torus/derived Lie decomposition under the stated characteristic hypothesis, a nondegenerate form on the central summand, and invariant forms on the simple summands (Böckle–Harris–Khare–Thorne, §3.1, very-good-prime table and following paragraph, p.14). It is a choice, not the Killing form of a reductive Lie algebra with centre and not a standing identification in cotangent duality.
- Prove restriction `k[𝔤]^G ≅ k[𝔱]^W` in the positive-characteristic setting and transport it to `k[𝔤*]^G` through the chosen pairing. Prove that this is a polynomial ring on `rank G` homogeneous generators, with degree-one generators for the central torus and the fundamental invariant degrees of the Weyl group for the root components. These are degrees, not the degrees minus one sometimes called exponents.
- Prove that the geometric points of the zero fibre of `χ*` are exactly the covectors whose geometric orbit closure contains zero. Define the scheme-theoretic zero fibre by the positive-degree invariant ideal and distinguish it from this geometric-point criterion over nonreduced test algebras. The adjoint zero fibre and coadjoint zero fibre correspond through the pairing, independently of that choice as closed nullcone loci.
- Prove compatibility of the invariant quotient and its zero fibre with field extension; in characteristic zero extend the quotient construction to arbitrary coefficient algebras by base change. Thus a section over a nonreduced coefficient algebra lies in the scheme-theoretic zero fibre only when all defining invariant polynomials vanish there.
- For the dual group of the standing conventions, with `n` the residue degree of the extension killing its pinned Weil action, prove that `ℓ ∤ q^{ne}−1` for every fundamental invariant degree `e` implies the very-good-characteristic conditions just listed. Verify this implication on each irreducible root system; include the degree-one central factors. This supplies the positive-characteristic hypotheses of the nilpotence theorem, without imposing them on the coarse-point or reconstruction theorems (Fargues–Scholze, Proposition VIII.2.11 and its proof, pp.284–285).

*Needs:* ReductiveGroups §11C; NilpotentOrbits Layer 1 and §5.0; FormalConnectionsOpers F4.3, finite Chevalley restriction and rational descent; ReductiveGroupsPartII RG2.5; Mathlib `RootPairing`, `CoxeterSystem`, `Module.Dual`; SchemeAndStackFoundations layer 1.

**Checks.**

- In `gl₂` over `𝔽₅`, the trace pairing identifies adjoint and coadjoint representations and the quotient coordinates are `(tr,det)` of degrees `1,2`. They take `E₁₂` to `(0,0)` and `diag(1,−1)` to `(0,4)`, so trace alone gives the wrong zero fibre. With `q=2`, `n=1`, the degree factors are `1` and `3`, both units.
- For `G_m`, the quotient is the identity on a line and its zero fibre is `{0}`. With `q=3`, `ℓ=2`, `n=1`, the degree-one factor is `0`; the nonzero singularity line of 1.16 is not forced into the cone. For the trivial group the quotient and zero fibre are points, with no degrees to test.
- In `sl₂` over characteristic `2`, the degree-two numerical test gives `q²−1=0` for every odd `q`; the trace form has the nonzero identity matrix in its radical. The hypotheses exclude this failed pairing.
- Over `ℚ_ℓ[ε]/(ε²)` for `G_m`, the section `ε` has zero image at every geometric point but its degree-one invariant is `ε ≠ 0`; it does not lie in the scheme-theoretic zero fibre. For `gl₂`, `diag(ε,−ε)` has trace and determinant both zero, hence does lie in that fibre.

### 1.13 Weil–Deligne parameters

Over a `ℚ_ℓ`-algebra `Λ`, define a Weil–Deligne parameter as a pair `(φ₀,N)`: `φ₀ : W_E → Ĥ(Λ)` a crossed cocycle trivial on an open subgroup of inertia, `N` in the scheme-theoretic nilpotent cone of `Lie(Ĥ) ⊗ Λ`, and `Ad(φ₀(w))(w·N)=q^{−deg(w)}N` for the geometric degree (Fargues–Scholze, Definition VIII.2.4, p.282).

- Construct the cocycle and monodromy projections and prove that they determine the parameter.
- Prove that gauge sends `(φ₀,N)` to `(h·φ₀,Ad(h)N)` and preserves all conditions.
- For every discrete-inertia cocycle construct the parameter with monodromy zero, compatibly with gauge and coefficient change.

Nilpotence here is in the Lie algebra, distinct from the dual nilpotent cone of 1.16. For split `GL_n`, matrix nilpotence and scaling alone do not impose discrete inertia or the actual geometric Weil degree. Over nonreduced rings, matrix nilpotence is weaker than membership in the scheme-theoretic nilpotent cone.

*Needs:* 0.1; 0.4; ReductiveGroupsPartII RG2.5; ClassFieldTheory layer 9.

**Checks.**

- An unramified `φ₀` with `N = 0` is a Weil–Deligne parameter.
- For a torus the scheme-theoretic nilpotent cone is the zero section, so every Weil–Deligne parameter has `N = 0`. Over a reduced ring, a nilpotent `1 × 1` matrix is zero; over `ℚ[ε]/(ε²)` with the zero degree map, `N = ε` satisfies algebraic matrix nilpotence and scaling but is not in the torus nilpotent cone.
- Gauge by `h` takes `(φ₀,0)` to `(h·φ₀,0)`.
- In split `GL₂` with `q = 3`, `N = E₁₂` and `φ₀(σ) = diag(1/3, 1)`, conjugation sends `N` to `N/3 = q⁻¹ N`, compatible with `σ⁻¹ τ σ = τ³`; the reciprocal matrix `diag(3, 1)` gives `3N` and fails the condition.

### 1.14 Quasi-unipotence and nilpotent logarithm/exponential

For a finite free module over a commutative `ℚ_ℓ`-algebra, use `IsNilpotent.exp`, its finite-sum formula and ring-homomorphism naturality. Use the polynomial logarithm, inverse identities and subgroup comparison from ReductiveGroups layer 5P, and the polynomial nilpotent/unipotent scheme comparison of NilpotentOrbits N5.0–N5.2 at its complex-base scope. Extend these to the parameter families as follows (Fargues–Scholze, proof of Theorem VIII.1.3, pp.279–280, and construction before Proposition VIII.2.5, p.282; Zhu, §3.1, Lemma 3.10, pp.35–36).

- Descend the scheme comparison to the rational split model and base change to `ℚ_ℓ`-algebras. For a faithful closed embedding `Ĥ → GL_N`, identify the scheme-theoretic nilpotent cone with the fixed unipotent variety in `Ĥ`, compatibly with the embedding; retain the defining ideals on nonreduced test algebras.
- For the universal finite-wild cocycle prove that locally on the coefficient scheme a sufficiently divisible prime-to-`p` power of tame inertia is unipotent: Frobenius conjugacy to the `q`-power bounds the root-of-unity eigenvalues and Cayley–Hamilton bounds the nilpotence exponent.
- Deduce quasi-unipotence for field-valued specializations and the continuous formula `φ(x)=exp(t_ℓ(x)N)` on an open inertia subgroup. Prove uniqueness of `N` after fixing the tame coordinate, and its coefficient-change and conjugation compatibility through the supplied polynomial maps.
- Prove that `N` lies in the scheme-theoretic nilpotent cone: a power `m` of Frobenius kills the pinned action, so scaling annihilates every positive-degree adjoint invariant, since `q^{md}−1` is invertible over `ℚ_ℓ`. Use 1.12's invariant quotient and zero-fibre equations.

*Needs:* 0.4; 1.1; 1.12; 1.13; ReductiveGroups layer 5P; NilpotentOrbits §§5.0–5.2; ReductiveGroupsPartII RG2.5; Mathlib `IsNilpotent.exp`, `IsNilpotent.exp_eq_sum`, `IsNilpotent.map_exp`, matrix polynomials and Cayley–Hamilton.

**Checks.**

- For `N = E₁₂`, `exp(xN) = 1+xN` and `log(1+xN) = xN`. For `N = E₁₂+E₂₃` over `ℚ₂`, `N²=E₁₃`, `N³=0` and `exp N = 1+E₁₂+E₂₃+E₁₃/2`; omitting the quadratic term fails.
- For `U = 1+E₁₂+E₂₃` over `ℚ₂`, `log U = E₁₂+E₂₃−E₁₃/2`; an integral statement would fail.
- For a finite-order tame matrix, a power killing its semisimple part has logarithm zero; changing that power to a multiple leaves the normalized logarithm unchanged.

### 1.15 Monodromy and the Weil–Deligne comparison

For a chosen tame coordinate and Frobenius, prove that there is an `Ĥ`-equivariant isomorphism `Z¹(W_E, Ĥ)_{ℚ_ℓ} ≅ Par_WD` onto the scheme of Weil–Deligne parameters, constructed as follows: on a small enough ℓ-primary tame inertia subgroup `φ(x) = exp(xN)`; a unipotent power of `τ` gives `N = m⁻¹ log φ(τ^m)`; and `φ₀ = φ · exp(−t_ℓ(·)N)` has finite inertia image. This gives the algebraic monodromy morphism to the nilpotent cone of `Lie(Ĥ)`. Prove independence of the sufficiently divisible `m`, equivariance under gauge, and that changing the tame coordinate scales `N` accordingly (Fargues–Scholze, Proposition VIII.2.5 and the construction before it, p.282; Zhu, §3.1, Lemma 3.10, pp.35–36, numbered Lemma 3.1.8 in the earlier version cited by Fargues–Scholze). Quasi-unipotence and the logarithm and exponential are supplied by 1.14 after a faithful embedding of `Ĥ ⋊ Q`. The comparison is not integral: `log` and `exp` need `ℚ_ℓ`. *Needs:* 1.13; 0.4; 1.14; ReductiveGroupsPartII RG2.5.

**Checks.**

- The torus case has `N = 0`.
- The special representation `Sp(2)` of `GL₂` has `N ≠ 0` with `Ad(φ₀(σ))(N) = q⁻¹N`.
- There is no general integral logarithm: for `ℓ = 2`, the unipotent `GL₃` matrix `U = 1 + E₁₂ + E₂₃` has `log U = E₁₂ + E₂₃ − E₁₃/2`, outside `M₃(ℤ₂)`.

### 1.16 Singularities of parameter stacks

For `X=[Z¹(W_E,Ĥ)/Ĥ]` define the relative singularity stack over `ℤ_ℓ` by gluing the affine charts with coordinate algebra `Sym_B H¹(L_{B/ℤ_ℓ}^∨)` for syntomic `Spec B → X`; this represents `T ↦ H^{−1}(L_{B/ℤ_ℓ} ⊗_B T)`. Define the dual nullcone as the closed locus of covectors whose geometric orbit closure contains `0`, and define nilpotent singular support of a coherent complex as support in its pullback (Fargues–Scholze, §VIII.2.2, Definitions VIII.2.6 and VIII.2.8, pp.282–285).

- Prove compatibility of the singularity charts with smooth pullback and their gluing.
- Identify the fibre at `φ` with `H⁰(W_E,Lie(Ĥ)^*_{Ad φ}(1))` and construct the closed embedding into `[Lie(Ĥ)^*/Ĥ] ×_{BĤ} X`.
- Given an invariant perfect Lie pairing, identify the dual nullcone with the adjoint nullcone through that pairing; 1.12 supplies its invariant-polynomial description at the stated hypotheses. No such pairing is assumed in the general singularity construction, and `H¹(L^∨)` is not replaced by `H^{−1}(L)^∨`.

The general construction for syntomic maps over regular noetherian bases is part of this target, on the complete-intersection algebra of DeformationAndDerivedPatchingAlgebra §§3.2–3.4 and the cotangent complex of DerivedModuleAlgebra §§0.4, 0.8–0.10.

*Needs:* 1.11; 1.5; DeformationAndDerivedPatchingAlgebra §§3.2–3.4; DerivedModuleAlgebra §§0.4, 0.8–0.10; EnhancedDerivedSheaves E5 *animation*; SchemeAndStackFoundations layer 1; ReductiveGroupsPartII RG2.5.

**Checks.**

- On the smooth locus of a syntomic chart the singularity fibre is zero.
- At the trivial torus parameter over `ℚ_ℓ`, `H⁰(W_E, ℚ_ℓ(1)) = 0` and the fibre is zero.
- For `Ĥ = G_m` and `ℓ | q − 1`, the trivial `𝔽_ℓ`-parameter has a one-dimensional singularity fibre although the dual nilpotent cone of the torus is zero: nilpotent singular support is a real condition.
- With a specified invariant perfect Lie pairing, the inclusion transports to the usual nilpotent cone; without one no identification is made.
- Every perfect complex on `X` has nilpotent singular support, since its singular support lies in the zero section.
- On the split tame torus component with `q = 3` and `ℓ = 2`, the residue sheaf at the trivial parameter, pushed forward from its residual gerbe, has the full singularity line as support. This line contains nonzero covectors, while the dual nilpotent cone is zero, so the sheaf does not have nilpotent singular support.
- For split `GL₂` over a characteristic-zero `ℤ_ℓ`-field, at the parameter with trivial inertia and arithmetic Frobenius `diag(q,1)`, the structure sheaf of the residual gerbe, pushed forward to `X`, is nonperfect but has nilpotent singular support. Its singular support is the full obstruction line, contained in the dual nilpotent cone; in a transverse formal chart the singularity is `uv = 0`.

### 1.17 Hochschild operators and singular support of parameter complexes

On an affine syntomic chart `B` over a regular noetherian base `R` (in particular `R=ℤ_ℓ`), construct the map `H¹(L_{B/R}^∨) → HH²(B/R)` from commutative to associative square-zero extensions. For a complex `N`, construct the action `HH^*(B/R) → Ext^*_B(N,N)` by tensoring bimodule endomorphisms with `N` (Fargues–Scholze, Theorems VIII.2.7 and VIII.2.9 and Corollary VIII.2.10, pp.283–284; Gulliksen, Theorem 3.1; Arinkin–Gaitsgory, Theorem 4.2.6 and Appendix D).

- Prove the composite operators `H¹(L^∨) → Ext²_B(N,N)` are natural in `N`, preserve the identity and cup product through the Hochschild action, and commute with restriction to the charts used for descent.
- For bounded coherent `N`, prove finite generation of the graded `Sym_B H¹(L^∨)`-module `Ext^*_B(N,N)` by the complete-intersection operator theorem.
- Prove that this conical support descends to the parameter stack, that `N` is perfect exactly when its support lies in the zero section, and that the projection of nonzero support is the complement of the largest perfect open locus. These assertions are targets for syntomic charts over regular noetherian bases.

*Needs:* 1.16; DGAInfinity layers 5 and 8; DeformationAndDerivedPatchingAlgebra §§3.2–3.4; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; EnhancedDerivedSheaves E5 *animation*.

**Checks.**

- A vector bundle has support in the zero section.
- Over the singular hypersurface `k[x, y]/(xy)` the residue field at the origin has nonzero singular support and is not perfect.
- Not all of `HH²` comes from `H¹(L^∨)` (for a smooth polynomial ring in two variables the map is not surjective onto `HH²`).

### 1.18 Nilpotence of singularity fibres

At `φ` over a `ℤ_ℓ`-field `L`, prove that the fibre of the relative singularity stack is contained in the dual nilpotent cone if either `L` has characteristic zero, or `ℓ ∤ q^{en} − 1` for every degree `e` of a homogeneous generator of the Chevalley invariants, where `n` is the residue degree of the extension cutting out the action. Use 1.12 for the homogeneous coadjoint invariants, their degrees and their zero-fibre criterion. A covector fixed by the Tate-twisted coadjoint action is conjugate to `q^n` times itself after the pinned action is killed, so an invariant of degree `e` satisfies `f(v)=q^{en}f(v)`. Thus all positive-degree invariants vanish when `q^{en} − 1` is invertible (Fargues–Scholze, Proposition VIII.2.11 with Remarks VIII.2.12–VIII.2.13, pp.284–285). This is an inclusion, not an equality, and nothing is asserted in the excluded case. *Needs:* 1.16; 1.12; ReductiveGroupsPartII RG2.5; ClassFieldTheory layer 9.

**Checks.**

- For `Ĥ = G_m` and `ℓ ∤ q − 1` both the fibre and the cone are zero.
- At a smooth point of the `GL₂` parameter stack the fibre is zero while the nilpotent cone is not, so equality fails.
- For `Ĥ = G_m` and `ℓ | q − 1` the hypothesis fails and the fibre is not in the cone (1.16).

### Examples

The tame torus `G_m × μ_{q−1}` is the running example: flat, a complete intersection of relative dimension one, nonreduced at `ℓ | q − 1`, with a one-dimensional singularity fibre exactly in that case. The `GL₂` matrix `diag(1/3, 1)` with `N = E₁₂` fixes the Weil–Deligne sign convention.

### Dependencies

Layer 0; SmoothRepresentationsOfLocalGroups SR.6.1–SR.6.2; ReductiveGroupsPartII RG2.2.3 and RG2.5; ReductiveGroups layers 5P, 7 and §11C; NilpotentOrbits N1 and N5.0–N5.2; FormalConnectionsOpers F4.3, finite Chevalley restriction and rational descent; ClassFieldTheory layer 9; LocalFieldsRamification layer 4; EnhancedDerivedSheaves E5; SchemeAndStackFoundations layer 1; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; DerivedModuleAlgebra §§0.4, 0.8–0.10; DeformationAndDerivedPatchingAlgebra §§3.2–3.4; DGAInfinity layer 8.

## Layer 2: coarse quotients, the excursion presentation and excursion operators

This layer builds the coarse quotient and the free-group presentation of the cocycle algebra with no restriction on `ℓ`, and the excursion operators of an abstract categorical Hecke action. Taking integral invariants of the derived presentation in `Ind Perf(BĤ)` is the later, stronger theorem 5.1. The connected integral quotient package and connected complete-reducibility and closed-tuple criteria come from ArithmeticGaloisRepresentations §1.11; their extensions and parameter applications are targets here. None of them uses Layer 4.

§§2.2–2.5 extend the quotient and complete-reducibility packages of ArithmeticGaloisRepresentations §1.11 to nonintegral schemes and generalized reductive groups, and define semisimple parameters; the closed-orbit theorem 2.6 and the reconstruction 3.3 consume 2.2, 2.4 and 2.5, while 3.5, 4.24 and 4.25 use 2.2 and 4.23 uses 2.4. §§2.9–2.11 extend the supplied finite-wild excursion algebra to discrete groups over a finite quotient, characterize its maps by the universal excursion relations, and describe its ℓ-torsion-free quotient by continuous families; the excursion operators 2.13–2.15, the pseudocharacters of 3.2, the classification 3.6 and the comparisons 5.1 and 5.3 consume 2.9 or 2.10. §§2.12–2.14 define categorical Hecke data, the excursion operator of an excursion datum and its expression through coefficient functions; the abstract centre map 2.15 consumes 2.12 and 2.14, and the representation bundles of 6.1 supply a datum of 2.12.

### 2.1 Coarse parameter quotients

For a finite-wild affine piece `X=Z¹(W,Ĥ)` with coordinate algebra `A` and gauge coaction `δ : A → O(Ĥ) ⊗ A`, define the coarse quotient `X//Ĥ=Spec A^Ĥ` using the coaction equalizer of the supplier contract. Its quotient map `X → X//Ĥ` is induced by the invariant inclusion (Fargues–Scholze, §VIII.3.1, Definition VIII.3.1 and Proposition VIII.3.2, pp.285–287; Böckle–Harris–Khare–Thorne, Propositions 3.2 and 3.10, pp.11–12 and 15–16).

- Transport `AlgebraicGeometry.Spec.homEquivAlgHom` to prove unique factorization of invariant morphisms from `X` to affine schemes through the quotient map.
- Construct inflation for inclusions of finite-wild pieces, prove identity and composition laws, and fix its orientation opposite to the coordinate map.
- Specialize `AlgHom.tensorEqualizer` to `δ` and `Algebra.TensorProduct.includeRight`. Identify its target with `(S ⊗_R A)^{Ĥ_S}` by the tensor-associativity and coefficient-change isomorphisms for `O(Ĥ_S)`, carrying the two tensor maps to the base-changed coaction and unit coaction. The supplied comparison then sends `s ⊗ a` to `s ⊗ a`; use `AlgHom.tensorEqualizerEquiv` when `S` is flat over `R`. Prove compatibility of this identification with the quotient map.

Form the quotient piece by piece; the infinite union is not made affine. Finite type and orbit classification are 2.2.

*Needs:* 1.1; 1.2; ReductiveGroupsPartII RG2.5; SchemeAndStackFoundations layer 1; Mathlib `AlgHom.equalizer`, `AlgHom.tensorEqualizer`, `AlgHom.tensorEqualizerEquiv`, `Algebra.TensorProduct.includeRight`, `Subalgebra`.

**Checks.**

- For `Ĥ = 1` the invariant algebra is all of `A` and the quotient map is the identity; for a coaction equal to `a ↦ 1 ⊗ a` (a torus acting trivially on a free-group cocycle space) the equalizer is `A`.
- For the scaling action of `G_m` over `𝔽₂` on `𝔽₂[x]`, the coaction invariants are `𝔽₂`, while the abstract group `G_m(𝔽₂) = 1` fixes everything: invariants must be taken for the coaction, not for rational points.
- For `C₂` acting on `ℤ[x]` by `x ↦ −x` the invariants are `ℤ[x²]`; after reduction mod `2` the element `x` is invariant but not in the image of `𝔽₂ ⊗ ℤ[x²]`, so the base change map exists and is not surjective for the non-flat `ℤ → 𝔽₂`.
- For `Γ = ℤ`, `Ĥ = SL₂` over a field of characteristic zero, the unipotent `U = [[1, 1], [0, 1]]` and the identity have the same image in the coarse quotient (the curve `[[1, t²], [0, 1]]` is conjugate to `U` by `diag(t, t⁻¹)` for `t ≠ 0`), although they are not conjugate.

### 2.2 Reductive quotients over fields and DVRs

Consume ArithmeticGaloisRepresentations §1.11, *Reductive quotients over fields and DVRs*, for a connected reductive group over a field acting on an integral affine variety, and for a reductive group scheme over an excellent DVR `O` acting on an integral affine flat `O`-scheme of finite type. Use its finite generation, affine universal property, normality, closed-orbit classification, separation of invariant closed subsets and flat base change. Apply this package to the integral parameter pieces of Layer 1.

Extend finite generation, closed images and separation of invariant closed subsets, and the unique closed orbit in every geometric fibre, to arbitrary affine schemes of finite type over a field and flat affine schemes of finite type over an excellent DVR, allowing reducible and nonreduced schemes. Prove universal submersiveness of the quotient map in these cases; integrality and normality are asserted only under the corresponding hypotheses on `X`. These are the geometric-reductivity consequences of Haboush and Seshadri used in Böckle–Harris–Khare–Thorne, Proposition 3.2 and the proof of Proposition 3.10, pp.11–12 and 15–16, and Fargues–Scholze, §VIII.3.2, p.287. For a closed residual orbit through `x` and any invariant open `U` containing it, prove that some `f ∈ O(X)^G` has `f(x) ≠ 0`, `D_X(f) ⊂ U` and `D_X(f)//G ≅ D_{X//G}(f)` (Böckle–Harris–Khare–Thorne, Proposition 3.10(v), p.16). The geometric-point bijection does not assert a non-flat invariant-algebra base change isomorphism. *Needs:* ArithmeticGaloisRepresentations §1.11, *Reductive quotients over fields and DVRs*; 2.1; ReductiveGroupsPartII RG2.5; ReductiveGroups layer 6; SchemeAndStackFoundations layer 1.

**Checks.**

- For `G` acting trivially on `X` and on itself by left translation, `(G × X)//G ≅ X`.
- Base change from `O` to its fraction field is flat and commutes with invariants, while reduction to the residue field is not flat (2.1's mod-`2` example).
- For `G_m` acting on `𝔸²` with weights `1` and `−1` the quotient is `𝔸¹` with coordinate `xy`, and the fibre over `0` has the single closed orbit `{0}`.
- For that action, the invariant open `U = D(xy − 1)` contains the closed orbit `{0}` and is already an invariant principal neighbourhood, with quotient `D_{𝔸¹}(t − 1)`.
- A trivial action on `Spec k[ε]/(ε²)` has the same nonreduced quotient; finite generation and the geometric-orbit assertions do not require an integral source.

### 2.3 Complete reducibility and strong reductivity

Use `IsGCompletelyReducible`, `IsAbsolutelyGCompletelyReducible`, their conjugacy invariance and the `GL(V)` semisimplicity comparison from ArithmeticGaloisRepresentations §1.11, *Complete reducibility and closed tuples*. For connected reductive `G` over algebraically closed `k` and closed `H ⊂ G`, define `G`-irreducibility by containment in no proper parabolic, and strong reductivity by containment in no proper parabolic of `Z_G(S)` for a maximal torus `S` of `Z_G(H)`. A homomorphism is strongly `G`-irreducible when every homomorphism with the same one-variable invariant values is absolutely `G`-irreducible (Böckle–Harris–Khare–Thorne, §3.1, Definitions 3.3 and 3.5, pp.11–12).

- Prove independence of the maximal torus in strong reductivity. Apply the conditions to homomorphisms through their Zariski image and over general fields after extension to an algebraic closure.
- Prove conjugacy invariance of the additional predicates and that irreducibility implies complete reducibility.
- For generalized reductive `G`, extend these notions using all R-parabolics `P_λ={g : lim_{t→0} λ(t)gλ(t)⁻¹ exists}` and R-Levis `L_λ=Z_G(λ)` for cocharacters of `G⁰`. Prove maximal-torus independence and conjugacy invariance for the extended strong-reductivity condition (Bate–Martin–Röhrle 2005, §6; Quast, §2.5, Definition 2.10; Fargues–Scholze, p.287).

For `J=Ĥ ⋊ Q` with arbitrary `η : Γ → Q`, test all containing R-parabolics. They necessarily surject onto `Q` only if `η` does.

*Needs:* ArithmeticGaloisRepresentations §1.11, *Complete reducibility and closed tuples*; ReductiveGroupsPartII RG2.5; ReductiveGroups layer 7; Mathlib `Subgroup`, `Representation`.

**Checks.**

- The diagonal torus of `SL₂` is completely reducible, strongly reductive and absolutely completely reducible, and its inclusion is not strongly `SL₂`-irreducible: it is itself reducible.
- The upper unipotent subgroup of `SL₂` lies in the upper Borel and in no Levi. It is neither strongly reductive nor absolutely completely reducible, and its inclusion is not strongly `SL₂`-irreducible.
- For `GL(V)`, the Zariski image of a representation is completely reducible exactly when `V` is semisimple.
- The trivial subgroup is strongly reductive and absolutely completely reducible, and is irreducible only when `G` is a torus. Over `ℂ`, the identity representation of `SL₂(ℂ)` is strongly `SL₂`-irreducible: equality of one-variable invariants gives equality of traces, so its semisimplification remains the irreducible standard module.
- In `J = SL₂² ⋊ C₂` with the swapping action and trivial `η`, send two free generators to `(U,D)` and `(1,W)`, with `U = [[1,1],[0,1]]`, `D = diag(2,1/2)`, `W = [[0,−1],[1,0]]`. The second projection is irreducible, so no proper component-surjective parabolic contains the image, but `diag(t,t⁻¹)` in the first factor sends `U` to `1` in the limit. Its orbit is not closed, and the all-R-parabolic criterion excludes it.

### 2.4 Closed tuples and Levi semisimplification

For connected reductive `G` over algebraically closed `k` in any characteristic, consume ArithmeticGaloisRepresentations §1.11, *Complete reducibility and closed tuples*: the simultaneous orbit of `x ∈ G(k)ⁿ` is closed exactly when the subgroup generated by its entries has `G`-completely reducible Zariski closure `H`, and minimal-parabolic projection to a Levi gives a cocharacter limit in the unique closed orbit of the orbit closure, independent up to conjugacy of the choices. Prove the additional equivalence with strong reductivity of `H`, and that the orbit is stable (closed with stabilizer finite modulo `Z_G`) exactly when `H` is `G`-irreducible. Prove that a completely reducible `H` is irreducible in any Levi containing it of a minimal parabolic containing it, and that all minimal parabolics containing `H` have the same dimension (Böckle–Harris–Khare–Thorne, §3.1, Theorem 3.4 and Proposition 3.7, pp.12–13, after Richardson 1988 and Bate–Martin–Röhrle 2005).

Extend the closed-tuple/strong-reductivity/complete-reducibility equivalence to generalized reductive `G`, with simultaneous conjugation by `G⁰(k)` and all R-parabolics and R-Levis of 2.3. Extend Levi semisimplification with uniqueness up to `G⁰(k)`-conjugacy, and prove that minimal containing R-parabolics have the same dimension and component count (Quast, §2.5, Proposition 2.15, and Lemmas 3.4–3.6, pp.10 and 12–13; Fargues–Scholze, proof of Proposition VIII.3.2, pp.286–287). No very-good-characteristic hypothesis is needed; separability is 4.23. *Needs:* ArithmeticGaloisRepresentations §1.11, *Complete reducibility and closed tuples*; 2.3; 2.2; ReductiveGroupsPartII RG2.5.

**Checks.**

- The `SL₂` tuple `(U)` limits to the identity under `t ↦ diag(t, t⁻¹)`, and its orbit is not closed.
- A diagonal semisimple tuple has closed orbit.
- A tuple generating an irreducible subgroup of `GL_n` has a stable orbit with finite stabilizer modulo the centre.
- The tuple with trivial projection to `C₂` in `SL₂² ⋊ C₂` from 2.3 has a nonclosed `SL₂²`-orbit: its first unipotent coordinate has a cocharacter limit outside that orbit, even though no proper component-surjective parabolic contains the tuple.

### 2.5 Semisimple L-parameters

For an algebraically closed `ℤ_ℓ`-field `L`, define a parameter into `Ĥ(L) ⋊ W_E` to be semisimple when every parabolic of the L-group containing its image has a Levi subgroup containing it; these parabolics project onto the acting group (Fargues–Scholze, §VIII.3.1, Definition VIII.3.1, p.286).

- Prove the equivalent criterion: whenever a conjugate factors through a standard action-stable parabolic `P̂ ⋊ W_E`, it is `Ĥ(L)`-conjugate to its Levi projection.
- Prove invariance under gauge.
- For split `GL_n`, identify this condition with semisimplicity of the linear representation.
- For arbitrary `Γ → Q`, use all R-parabolics and R-Levis of 2.3, without requiring surjectivity onto `Q`. For a full Weil parameter, `Q` is its actual quotient, so every containing R-parabolic does surject.

*Needs:* 2.3; 0.2; ReductiveGroupsPartII RG2.5.

**Checks.**

- Every parameter into a torus is semisimple, since a torus has no proper parabolic.
- A direct sum of characters into `GL_n` is semisimple.
- A nontrivial unipotent representation of `ℤ` in `SL₂` is not semisimple, although its invariant values agree with those of the trivial representation.

### 2.6 Closed parameter orbits

Prove that for every finite-wild piece over an algebraically closed `L`, the closed `Ĥ(L)`-orbits of cocycles are exactly the semisimple parameters, equivalently those conjugate to the Levi projection of every factorization through a standard parabolic; hence the `L`-points of the coarse quotient classify semisimple parameters up to conjugacy, with no condition on `π₁(Ĥ)_tors`. The proof applies the Hilbert–Mumford–Kempf criterion to the finite-generator presentation: for a dominant `λ` and `g ⋊ τ`, the limit of `λ(t) g λ(t)^{−τ}` exists if and only if `g` lies in the parabolic of `λ` and `λ^τ = λ`, and the limit is the Levi projection; then Richardson's criterion in the non-connected form (Fargues–Scholze, Proposition VIII.3.2 and Lemma VIII.3.3 with proofs, pp.286–287, citing Kempf 1978 Corollary 3.5 and Bate–Martin–Röhrle 2005 §6). *Needs:* 2.5; 2.1; 2.2; 2.4; ReductiveGroupsPartII RG2.5.

**Checks.**

- For a nonsplit action the condition `λ^τ = λ` is needed: omitting it gives a limit that is not a Levi projection.
- For `Ĥ = G_m` with trivial action every orbit is a point and closed. With inversion action of `Q = C₂`, `Γ = ℤ` and nontrivial generator projection, gauge sends `c` to `h²c`; over an algebraically closed field its orbit is all `G_m` and is closed.
- The `SL₂` unipotent parameter of `ℤ` has non-closed orbit and its closed orbit is the trivial parameter.

### 2.7 Finite free-group indexing

Use the index category of IntegralHeckeAndGaloisDeterminants §0.7, *General invariant-word colimit*: objects `(n,u : F_n → Γ)` including `n=0`, and word maps `v : F_n → F_m` with `u′ ∘ v=u`. For `Γ → Q`, define its twisted coordinate diagram by `T_a=O(Ĥⁿ)` at `(n,u)` with pulled-back action (Fargues–Scholze, §VIII.3.2, p.287).

- Prove the supplied category is sifted, using coproducts given by free products.
- Send generator coordinates along a word map to evaluation of the universal crossed cocycle on that word. Prove functoriality and compatibility with gauge coactions and coefficient change; the word `x_i x_j` evaluates as `c_b(x_i)u(x_i)(c_b(x_j))`.
- For finite-wild `Γ=W`, identify the diagram with the free-word cocone of SmoothRepresentationsOfLocalGroups SR.6.3; for trivial action identify it with IntegralHeckeAndGaloisDeterminants §0.7, *Untwisted excursion comparison*. Fix every generator coordinate and hence every word map in both comparisons.

*Needs:* IntegralHeckeAndGaloisDeterminants §0.7, *General invariant-word colimit*, *Untwisted excursion comparison*; SmoothRepresentationsOfLocalGroups SR.6.3, *Finite-wild excursion algebra*; 0.1; Mathlib `FreeGroup`, `FreeGroup.lift`.

**Checks.**

- The zero-generator object is initial: there is exactly one homomorphism from the trivial free group over `Γ`.
- The coproduct of an `n`- and an `m`-generator tuple is the `(n + m)`-generator concatenation.
- A word map `F_n → F_m` induces `O(Z¹(F_n, Ĥ)) → O(Z¹(F_m, Ĥ))`, not the reverse ring map.
- For a nonsplit action, the substitution of `x₁x₂` multiplies `c(x₁)` by the twisted `u(x₁)(c(x₂))`; the untwisted product gives a different map.

### 2.8 Derived free-cocycle presentations

For a finite-wild `W`, prove that the natural map `colim_{(n, F_n → W)} O(Z¹(F_n, Ĥ)) → O(Z¹(W, Ĥ))` is an isomorphism in `D(ℤ_ℓ)`, indeed of animated `ℤ_ℓ`-algebras: the colimit is the universal animated algebra with a `W`-cocycle, its `π₀` is the cocycle algebra, and 1.9 forces it to be classical (Fargues–Scholze, Proposition VIII.3.5 and proof, p.288). No condition on `π₁(Ĥ)_tors` is needed. The isomorphism in `Ind Perf(BĤ)` is 5.1 and is not a consequence. *Needs:* 2.7; 1.9; EnhancedDerivedSheaves E5 *animation*, *presentability*.

**Checks.**

- For `W = F_n` the identity object is terminal and the map is the identity.
- For `W = 1` both sides are `ℤ_ℓ`.
- This underlying isomorphism does not by itself let rational `Ĥ`-invariants commute with the colimit in characteristic `ℓ`.

### 2.9 Excursion algebras of a discrete group over a finite quotient

Use the finite-wild excursion algebra and scalar comparison of SmoothRepresentationsOfLocalGroups SR.6.3, including its universal homeomorphism, nilpotent ℓ-power-torsion kernel, rational isomorphism and good-`π₁` integral isomorphism with their stated hypotheses. Define the extension to arbitrary discrete `Γ → Q` by `Exc(Γ,Ĥ)=colim_{(n,F_n → Γ)} O(Z¹(F_n,Ĥ))^Ĥ`, using 2.7's twisted diagram (Fargues–Scholze, Definition VIII.3.4 and §VIII.3.2, pp.287–288).

- Construct the structure maps of the colimit and its unique map to every compatible cocone; prove that the latter composite with each structure map is the given cocone map.
- Construct functoriality in homomorphisms over `Q`, with identity and composition laws.
- For finitely presented `Γ`, construct the comparison `Exc(Γ,Ĥ) → O(Z¹(Γ,Ĥ))^Ĥ` by evaluation on the universal cocycle. Identify the finite-wild specialization with the supplied carrier, fixing all colimit structure maps and this comparison.
- For `Q=1`, identify it with the untwisted colimit and maps from IntegralHeckeAndGaloisDeterminants §0.7. 5.1 supplies the enhanced finite-wild refinement and exports the same scalar comparison.

No universal-homeomorphism assertion is made for arbitrary `Γ`.

*Needs:* SmoothRepresentationsOfLocalGroups SR.6.3, *Finite-wild excursion algebra*, *Excursion and cocycle quotient comparison*; IntegralHeckeAndGaloisDeterminants §0.7, *General invariant-word colimit*, *Untwisted excursion comparison*; 2.7; 2.1; Mathlib `CategoryTheory.Limits.HasColimits CommRingCat`.

**Checks.**

- For `Ĥ = 1` every free invariant ring is the base, so `Exc(Γ, Ĥ)` is the base.
- For `Γ = F_n` the identity tuple is terminal, so `Exc(F_n, Ĥ) ≅ O(Z¹(F_n, Ĥ))^Ĥ`.
- For a compatible cone `ξ`, the colimit map to `ξ` composed with its structure map at `u` equals `ξ_u` for every `u`.
- For a split torus with trivial action, `δ_a(t) = 1 ⊗ t` for every coordinate, so each invariant algebra is all of `T_a`; for `Ĥ = G_m` and `Γ = ℤ`, `Exc = ℤ_ℓ[t, t⁻¹]`.
- For `Ĥ = G_m`, inversion action of `Q = C₂` and `η : ℤ → C₂` nontrivial at the generator, gauge sends the generator coordinate `t` to `h²t`. Its coaction invariants, and hence `Exc(ℤ, G_m)`, are just `ℤ_ℓ`, including when `ℓ = 2`.

### 2.10 The universal excursion relations

Use the finite-wild relations from SR.6.3 and the untwisted representing equivalence from IntegralHeckeAndGaloisDeterminants §0.7. Prove their prescribed-projection extension: algebra maps `Exc(Γ, Ĥ) → A`, for any `ℤ_ℓ`-algebra `A`, correspond to families of `ℤ_ℓ`-algebra maps `Θ_n : O((Ĥ ⋊ Q)ⁿ//Ĥ) → Map(Γⁿ, A)`, `n ≥ 1`, linear over `O(Qⁿ) → Map(Γⁿ, A)` via `Γ → Q`, compatible with reindexing of coordinates along any map of finite sets and with ordered multiplication in the fibres of maps of finite ordered sets. The empty product is the unit, and insertion of the pair `(γ, γ⁻¹)` gives inversion, so these relations recover all signed word substitutions (Fargues–Scholze, Proposition VIII.3.7 and proof, pp.288–289). No condition on `ℓ` and no continuity is involved. *Needs:* SmoothRepresentationsOfLocalGroups SR.6.3, *Finite-wild excursion algebra*; IntegralHeckeAndGaloisDeterminants §0.7, *Universal reductive pseudocharacter ring*; 2.9; 2.7; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `Ĥ = G_m` and `Γ = F₁` the relations recover `ℤ_ℓ[t, t⁻¹]`.
- For noncommuting words the fibre products keep their order.
- For `Ĥ = 1` the only data are the component functions of `Q`.

### 2.11 Continuous torsion-free excursion characters

Prove that the ℓ-torsion-free quotient `Exc(W, Ĥ)_tf` is flat over `ℤ_ℓ` and represents, on flat test algebras `A`, the families `Θ_n` of 2.10 that are maps of condensed sets on `(W_E/P)ⁿ` (with `A` relatively discrete over `ℤ_ℓ`); that it is canonically independent of the dense discrete `W`; that inflation of finite-wild pieces is compatible with evaluation and with the comparison map; and that geometric field-valued characters are unchanged by removing ℓ-power torsion, which is nilpotent (Fargues–Scholze, the discussion after Proposition VIII.3.7, pp.289–290). Continuity is imposed on `W_E/P`, not on a profinite topology of the discrete `W`. Independence of the full `Exc(W, Ĥ)` at bad primes is not claimed. *Needs:* 2.10; 2.9; 0.4; 2.1; Mathlib `Module.Flat`.

**Checks.**

- For `Ĥ = G_m` with trivial action and tame `W`, conjugation is trivial and `Exc(W, Ĥ) = O(G_m × μ_{q−1})`, which is already ℓ-torsion-free, so the quotient changes nothing.
- Flatness over `ℤ_ℓ` is torsion-freeness.
- The `𝔽̄_ℓ`-points of `Exc(W, Ĥ)` and of `Exc(W, Ĥ)_tf` coincide because the removed torsion is nilpotent.

### 2.12 Categorical Hecke data

For a `ℤ_ℓ`-linear category `C`, define a categorical Hecke datum for `Γ → Q` as, for every finite set `I`, a `Rep(Q^I)`-linear monoidal functor `Rep((Ĥ ⋊ Q)^I) → End(C)^{BΓ^I}`, natural and coherent in maps of finite sets, including unit and diagonal fusion identifications. In a stable ∞-category the functors are exact and coherent, with centre `π₀ End(id_C)`; the ordinary shadow is `CategoryTheory.CatCenter` (Fargues–Scholze, §VIII.4, setup before Theorem VIII.4.1, pp.290–291).

- Identify the action of the trivial representation with the identity functor.
- Prove that finite-set pullback and fusion commute coherently with the `Γ`-action.
- For a diagonal-invariant map `α : 1 → V`, construct creation `id_C → T_V`; for a diagonal-invariant `β : V → 1`, construct annihilation `T_V → id_C`.

The category `C` is abstract; the geometric Hecke action is a downstream application.

*Needs:* ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5 *abstract*; Mathlib `CategoryTheory.MonoidalCategory`, `CategoryTheory.Functor.Monoidal`, `CategoryTheory.CatCenter`.

**Checks.**

- For `I = ∅` the unit object acts as the identity with trivial `Γ^∅`-action.
- Folding `I ⊔ I → I` identifies the external tensor product action with the tensor product action.
- The zero stable category has a unique datum, and every excursion operator on it is zero.

### 2.13 Excursion data

Define an excursion datum `D=(I,V,α,β,(γ_i)_{i∈I})` with `I` finite, `V` a finite projective representation of `(Ĥ ⋊ Q)^I`, maps `α : 1 → V` and `β : V → 1` invariant under diagonal `Ĥ`, and `γ_i ∈ Γ`. For categorical Hecke data define its operator as `T_β ∘ (γ_i)_i ∘ T_α`, a natural endomorphism of `id_C` (Fargues–Scholze, Definition VIII.4.2, p.291).

- For `f : I → J` and `γ : J → Γ`, let `p_f : (Ĥ ⋊ Q)^J → (Ĥ ⋊ Q)^I` send `(g_j)` to `(g_{f(i)})`. Prove that the operator for `p_f^*V` on the `J`-tuple `γ` equals the operator for `V` on the `I`-tuple `γ ∘ f`.
- Prove that external tensor product on `I ⊔ J`, using `α ⊗ α′`, `β ⊗ β′` and concatenated tuples, multiplies the operators.
- Construct the operators on the representation tuples, coefficient functions and coefficient-change maps supplied by SR.6.3, compatibly with those coefficient changes.

*Needs:* SmoothRepresentationsOfLocalGroups SR.6.3, *Finite-wild excursion algebra*; 2.9; 2.12; ReductiveGroupsPartII RG2.5; Mathlib `Representation`, `Representation.tprod`, `Module.Finite`, `Module.Projective`.

**Checks.**

- For the unit representation with `α = β = id`, the operator is the identity.
- If `α = 0` the operator is zero.
- For an external tensor product the operator is the product `S_D S_{D′}`, and the product of scalar coefficients `2` and `3` is `6`, not `5`.

### 2.14 Excursion matrix coefficients

Use the coefficient function supplied by SmoothRepresentationsOfLocalGroups SR.6.3, `f_D((h_i,q_i)_i)=β((h_i,q_i)_i·α)`, with its bi-invariance and tensor identity. Relate it to the categorical operator as follows (Fargues–Scholze, proof of Theorem VIII.4.1, pp.291–292).

- Identify evaluation of the coefficient function at a tuple with the creation–action–annihilation expression.
- For a coefficient `f`, use its finite projective regular-function presentation, with `α_f=f` and `β_f` evaluation at the unit, and prove that it presents the same operator.
- Prove that equal coefficient functions give equal operators for fixed `I` and tuple.
- Prove that pullback of coefficient functions agrees with reindexing of the datum, and that the coefficient of an external tensor product at a concatenated tuple is `f_D(g)f_{D′}(g′)`. The reindexing square commutes; it need not be a pullback.

*Needs:* SmoothRepresentationsOfLocalGroups SR.6.3, *Finite-wild excursion algebra*; 2.9; 2.13; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `V = 1` and `α = β = id` the coefficient is `1`; for `α = 0` it is `0`.
- The coefficient of an external tensor product is the product of the coefficients, so scalar coefficients `2` and `3` give `6`.
- For diagonal `a, b ∈ Ĥ`, `f_D(a g_i b) = f_D(g_i)`; a coefficient built from a non-invariant `α` fails this.
- An external tensor product with tuple entries `2` and `3` in `Γ = ℤ` keeps the legs in order: for two different characters on the two legs, exchanging the entries changes the value.

### 2.15 Abstract excursion centre maps

Prove that every categorical Hecke datum for `Γ` over `Q` on a `ℤ_ℓ`-linear stable ∞-category `C` induces a natural `ℤ_ℓ`-algebra map `Exc(Γ, Ĥ) → π₀ End(id_C)` sending an invariant function evaluated at a tuple to its excursion operator. Operator independence comes from 2.14; external tensors and folding give multiplicativity and the trivial representation the unit; inserting an extra coordinate over `1 ∈ Q` identifies the bi-invariant functions with the simultaneous-conjugation invariants on `n` coordinates; reindexing and the identity `γγ′⁻¹γ″` from evaluation and coevaluation give the relations of 2.10 (Fargues–Scholze, Theorem VIII.4.1 and Definition VIII.4.2 with proofs, pp.290–293; Lafforgue, Lemma 10.1 and Proposition 10.8, pp.133–135 and 138–139). No condition on `ℓ` enters, and the Bernstein-centre application belongs to the consumers. For an ordinary category the target is `End(id_C)`. *Needs:* 2.14; 2.10; 2.12; Mathlib `CategoryTheory.CatCenter`.

**Checks.**

- The zero category gives the zero map into its zero centre.
- The unit datum maps to `1`.
- For `Ĥ = G_m` and `Γ = ℤ` the map sends `t` to the operator of the standard character at the generator.

### 2.16 Complete reducibility in characteristic zero

Let `k` be a field of characteristic zero and `G` an affine algebraic group over `k` whose identity component `G⁰` is reductive; its component group is finite étale, so `G` is generalized reductive. For a closed subgroup `H ⊂ G`, prove that `H` is `G`-completely reducible in the sense of 2.3, every R-parabolic `P_λ` of a cocharacter `λ` of `G⁰` containing `H` being tested after extension to an algebraic closure, if and only if its identity component `H⁰` is reductive. For connected `G` over an algebraically closed `k`, the "only if" direction is ArithmeticGaloisRepresentations §1.17, *Reductive identity components*; the "if" direction, disconnected `G` and fields that are not algebraically closed are what this target adds. This target rests on Lawrence–Sawin, Lemma 5.37, p. 56, and is not derived here.

- With the characteristic-zero criterion of ReductiveGroups layer 6, `H` is `G`-completely reducible exactly when it is linearly reductive.
- With 2.4, over an algebraically closed `k` a tuple in `G(k)ⁿ` has closed `G⁰(k)`-orbit exactly when the identity component of the Zariski closure of the subgroup it generates is reductive.

*Needs:* 2.3; 2.4; ArithmeticGaloisRepresentations §1.17, *Reductive identity components*; ReductiveGroups layer 6.

**Checks.**

- For `O₂ = SO₂ ⋊ ℤ/2` over `ℂ`, a nontrivial cocharacter `λ` of `SO₂` conjugates a reflection `s` to `λ(t)²s`, which has no limit as `t → 0`, so `P_λ = L_λ = SO₂`; every closed subgroup is therefore `O₂`-completely reducible, and indeed each has identity component `1` or `SO₂`, both reductive.
- The upper unipotent subgroup of `SL₂` is its own identity component and is not reductive; it lies in the upper Borel and in no Levi subgroup of it, as in 2.3. The diagonal torus is reductive and completely reducible.
- For the tuple `((U, D), (1, W))` in `J = SL₂² ⋊ C₂` of 2.3, the Zariski closure `H` of the generated subgroup lies in `𝔾_a × N`, with `𝔾_a` the upper unipotent group and `N` the normalizer of the diagonal torus, and contains `𝔾_a × 1`, the closure of the powers of the unipotent part `(U, 1)` of `(U, D)`. So `H⁰` lies in the commutative group `𝔾_a × T` and contains the connected unipotent subgroup `𝔾_a × 1`, normal because `H⁰` is commutative: it is not reductive, and `H` is not `J`-completely reducible, in agreement with the nonclosed orbit of 2.3 and 2.4.
- Characteristic zero is needed: over an algebraically closed field of characteristic `p`, the finite group of matrices `[[1, a], [0, 1]]` with `a ∈ 𝔽_p` has trivial identity component, but it lies in the upper Borel of `SL₂` and in no Levi subgroup of it, since a torus contains no nontrivial unipotent element.

### Examples

For `Ĥ = SL₂` and `Γ = ℤ` in characteristic zero the unipotent and the trivial parameter have the same coarse image and the same excursion character; only the trivial one is semisimple. For `Ĥ = G_m` the excursion algebra of `ℤ` is `ℤ_ℓ[t, t⁻¹]` and every orbit is closed.

### Dependencies

Layer 0; Layer 1; SmoothRepresentationsOfLocalGroups SR.6.3; IntegralHeckeAndGaloisDeterminants §0.7; ArithmeticGaloisRepresentations §1.11, *Reductive quotients over fields and DVRs* and *Complete reducibility and closed tuples*; ReductiveGroupsPartII RG2.5; ReductiveGroups layers 6 and 7; SchemeAndStackFoundations layer 1; EnhancedDerivedSheaves E5. 2.16 also cites ArithmeticGaloisRepresentations §1.17.

## Layer 3: pseudocharacters with prescribed projection and local continuity

This layer reconstructs semisimple parameters from invariant evaluations. The group is `J = Ĥ ⋊ Q`, whose component group may be nontrivial, so the reconstruction theorem is proved here for groups with reductive identity component, using only the unconditional invariant theory of Layer 2. Algebraic reconstruction, discrete continuity and the relatively discrete characteristic-zero extension are separate statements. The trace adapter is a comparison on the group algebra, not a replacement for the full invariant families.

### 3.1 Algebra trace pseudocharacters and determinant laws

Use IntegralHeckeAndGaloisDeterminants Layer 0 for an associative unital `A`-algebra `R` and `d ≥ 0`: *Pseudocharacters* supplies linear traces with `T(1)=d`, cyclic symmetry and the signed degree-`d+1` cycle identity, including fixed one-cycles; *Determinants (Chenevier)* supplies multiplicative homogeneous polynomial laws of degree `d`, natural on all commutative coefficient algebras; *Characteristic polynomial and trace of a determinant* fixes the trace as the coefficient of `t` in `D(1+tx)`. Use its coefficient change, *Determinant of a finite projective representation* for constant rank `d`, and *Over ℚ-algebras determinants are pseudocharacters* for the rational trace–determinant bijection. 3.7 extends these supplied traces to the group-algebra adapter; 3.8 compares that adapter with the supplied connected `GL_d` invariant families (Chenevier, arXiv:0809.0415v2, §§1.1–1.5, 1.10–1.12 and Proposition 1.27, pp.6–9, 12–14, 20). *Needs:* IntegralHeckeAndGaloisDeterminants §§0.2, 0.5–0.6, the named targets above.

**Checks.**

- A degree-one determinant is an algebra homomorphism; a degree-zero determinant is the constant law `1` with trace zero.
- For `d = 2` over a `ℚ`-algebra, `D(x) = (T(x)²−T(x²))/2`; the trace of the identity is `2`.
- Over `𝔽₂`, the zero trace occurs for both rank zero and the trivial rank-two representation, whereas their determinant laws have different degrees; no trace-only reconstruction is asserted there.

### 3.2 Pseudocharacters with prescribed finite projection

Let `G` be a generalized reductive group scheme over a noetherian ring `O`, meaning smooth affine with reductive identity component `G⁰` and finite étale `G/G⁰` (Quast, Definition 2.3, p.6). The case used is `J=Ĥ ⋊ Q` over `ℤ_ℓ`, even when `ℓ` divides `|Q|`. Define a `G`-pseudocharacter of `Γ` over a commutative `O`-algebra `A` as `O`-algebra maps `Θ_m : O[G^m]^{G⁰} → Map(Γ^m,A)`, `m≥1`, compatible with finite-set reindexing and multiplication of the last two coordinates; arity zero is the coefficient map (Quast, Definition 3.1, p.11). For fixed `η : Γ → Q`, define projected pseudocharacters by requiring `Θ_n(e_{q̄})(γ̄)` to equal `1` when `η(γ̄)=q̄` and `0` otherwise, where `e_{q̄}` is the component idempotent.

- Extend the connected families and universal ring of IntegralHeckeAndGaloisDeterminants §0.7 to generalized reductive `G` using `G⁰`-invariants. Prove agreement with the supplied carriers on every evaluation when `G` is connected; whole-`G` invariants do not give this extension.
- Impose the component equations by quotienting the extended universal algebra, and prove its representing bijection. The forgetful map to all `J`-pseudocharacters is injective.
- For a lift `ρ : Γ → J(A)` with `π ∘ ρ=η`, construct its pseudocharacter by invariant evaluation and prove the component equations.
- Prove coefficient-change identity and composition laws, preserving `η` without asserting non-flat invariant base change. Prove that precomposition by `f : Γ′ → Γ` changes the projection to `η ∘ f`.
- Prove extensionality by equality of all evaluations. For topological coefficients and continuous `η` into discrete `Q`, define continuity by continuity of every evaluation (Quast, Definition 3.1 and Lemma 3.5, pp.11–13; Fargues–Scholze, Proposition VIII.3.7 and §VIII.3.3, pp.288–290; Böckle–Harris–Khare–Thorne, Definition 4.1 and Lemma 4.3, pp.19–20).

*Needs:* IntegralHeckeAndGaloisDeterminants §0.7, *Connected reductive pseudocharacter*, *Universal reductive pseudocharacter ring*; 2.10; 2.1; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `Q = 1` and `Ĥ = G_m`, a character `χ` has `Θ_n(t₁^{a₁} ⋯ t_n^{a_n})(γ̄) = ∏ χ(γ_i)^{a_i}`, negative exponents included, and these families are exactly the characters `Γ → Aˣ`.
- `Ĥ`-conjugate lifts with the same `η` define the same element.
- For `Γ = 1` the trivial lift evaluates the identity component idempotent to `1` and the others to `0`.
- Over a nonzero ring, a lift with a different projection is not in the `η`-fibre: some component idempotent would have to evaluate to both `0` and `1`.
- For `Ĥ = G_m`, `Q = C₂` acting by inversion, `Γ = ℤ` and `η = 1`, the lifts with generator `2` and `1/2` are not `Ĥ`-conjugate and are separated by the identity-component coordinate `x` extended by zero, while every function invariant under conjugation by all of `J` takes the same values on them: invariants under `J` instead of `J⁰` would identify them.

### 3.3 Reconstruction for groups with reductive identity component

Extend reconstruction to generalized reductive groups, using the supplied connected pseudocharacter objects: for `G` generalized reductive over a noetherian `O`, any group `Γ`, an algebraically closed `O`-field `k` and `Θ ∈ PC_G^Γ(k)`, there is a `G`-completely reducible `ρ : Γ → G(k)` with `Θ_ρ = Θ`, unique up to `G⁰(k)`-conjugacy, with complete reducibility tested against all R-parabolics and R-Levis as in 2.3 (Quast, Theorem 3.7 and proof, pp.13–15; for split connected `G` over `ℤ`, Böckle–Harris–Khare–Thorne, Theorem 4.5, p.20). Prove it through the following statements, each a target. (i) Closed representatives: each point of `(Gⁿ//G⁰)(k)` has exactly one closed `G⁰(k)`-orbit above it, and the Zariski closure of the group generated by a closed tuple is `G`-completely reducible (Quast, Lemmas 3.4–3.5, p.12, from 2.2 and 2.4 in the non-connected form). (ii) The dimension and component count of a minimal parabolic containing such a subgroup do not depend on the parabolic (Quast, Lemma 3.6, p.13). (iii) An extremal tuple: some `δ ∈ Γⁿ` maximizes first the dimension and then the component count of the minimal parabolic, and among those minimizes first the dimension and then the component count of the centralizer (Quast, conditions (1)–(4) in the proof of Theorem 3.7, p.13). (iv) One-entry extension: with `g` the closed representative of `δ`, for each `γ` there is a unique `h ∈ G(k)` with `(g, h)` conjugate to the closed representative of `(δ, γ)` (Claim A, p.14). (v) Two-entry extension and multiplicativity: the analogous statement for `(δ, γ, γ′)`, the closedness of the orbits of `(g, h)`, `(g, h′)` and `(g, hh′)`, and hence `ρ(γγ′) = ρ(γ)ρ(γ′)`, `ρ(1) = 1` and `Θ_ρ = Θ` (Claims B–C and the end of the proof, pp.14–15). Then specialise to `J = Ĥ ⋊ Q` with prescribed `η`: the one-variable component idempotents force `π ∘ ρ = η`, the `Ĥ`-coordinate of `ρ` is a crossed cocycle for the action through `η`, `Ĥ`-conjugation of the lift is gauge of the cocycle, and the section equivalence of 0.1 makes the two constructions inverse. So the `η`-fibre of `J`-pseudocharacters over `k` is in bijection with `Ĥ(k)`-gauge classes of semisimple crossed cocycles `Γ → Ĥ(k)` (Fargues–Scholze, Proposition VIII.3.8 and proof, p.290). For `G = GL_d`, `d ≥ 1`, use IntegralHeckeAndGaloisDeterminants §§1.2 and 1.7 for reconstruction. Prove that the generalized reconstruction specializes to that same conjugacy class by uniqueness and the supplied §0.7 determinant comparison, preserving every characteristic coefficient. The connected non-`GL_d` and nonconnected cases are included in this general target. No good-`π₁` or prime-to-`|Q|` hypothesis enters; its invariant theory is unconditional. *Needs:* IntegralHeckeAndGaloisDeterminants §0.7, *Determinants and GLn excursion pseudocharacters*, §1.2, *Semisimple reconstruction of field determinants*, §1.7, *GL pseudocharacter reconstruction*; 3.2; 2.2; 2.4; 2.5; 0.1; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `Q = 1` and `G = GL_d`, the resulting conjugacy class is the supplied reconstruction; its determinant and all characteristic coefficients agree in every characteristic.
- For `Ĥ = 1` only the chosen `η` survives, so allowing every `Γ → Q` would give the wrong space.
- For `G = GL_r` in small characteristic the full invariant family keeps the multiplicities of the semisimplification while traces alone do not.
- For the unipotent representation of `ℤ` in `SL₂` the reconstructed representation is the trivial one.

### 3.4 Relatively discrete Weil continuity

For an algebraically closed `ℤ_ℓ`-field `L` of characteristic zero and the semisimple lift `W_E → Ĥ(L) ⋊ Q` reconstructed in 3.3, prove that condensed invariant evaluations in the relatively discrete convention make the lift a condensed L-parameter (0.2); for `L` with a rank-one valuation topology this is the usual continuity. Only compact inertia needs an argument; the degree quotient is discrete. The argument takes the extremal tuple of 3.3 with its last entry in inertia, expresses the finitely many coordinates of the reconstructed element as continuous functions of invariant evaluations, extends this to `J = Ĥ ⋊ Q` with `Ĥ`-conjugation, and proves that these coordinate functions take values locally in finitely generated `ℤ_ℓ`-modules; the crossed cocycle law and the fixed `Q`-action transport the conclusion from inertia to its open Weil cosets (Lafforgue, Proposition 11.7, p.143, and its continuity argument, pp.146–147; Böckle–Harris–Khare–Thorne, Proposition 4.7(ii), pp.23–24, connected and profinite; Quast, Theorem 3.8, p.15; Fargues–Scholze, §VIII.1.1 and Proposition VIII.3.8, pp.278 and 290). The finite-type coefficient statement is part of this target; it does not follow from rank-one valued continuity alone, and the compactness argument of Quast's Theorem 3.8 for profinite `Γ` is not the extension to the Weil group. *Needs:* 3.3; 0.2; ClassFieldTheory layer 9; 3.2 (continuity of invariant evaluations).

**Checks.**

- An unramified character with `ρ(Fr) = q` has infinite Weil image and trivial inertia image, and its coordinates on each compact inertia coset lie in a rank-one `ℤ_ℓ`-module.
- A split torus Weil character must satisfy `χ(τ)^{q−1} = 1`, so the restriction of an arbitrary infinite-image inertia character need not extend to the Weil group.
- For `Q = 1` and profinite `Γ` the rank-one valued specialization is the continuity assertion of Lafforgue, Proposition 11.7. The non-semisimple `GL₂` parameter of 0.2 witnesses infinite inertia in the ambient condensed convention, without being an example of semisimple reconstruction.

### 3.5 Discrete-coefficient Weil continuity

Let `L` be an algebraically closed discrete `ℤ_ℓ`-field and `η : W_E → Q` the continuous action quotient. Prove that a semisimple lift reconstructed from continuous invariant evaluations has open kernel and finite image on inertia and is continuous on `W_E`; in characteristic `ℓ` this is exactly the relatively discrete convention, and the Frobenius image need not be finite. The proof chooses finitely many generators of the integral tuple-invariant algebra (finite generation from 2.2, with the component idempotents among them), uses the extremal tuple and the unique one-entry extension of 3.3 to show that on an open inertia neighbourhood where all generator values equal their values at `1` the lift is `1`, and transports continuity to `W_E` by the homomorphism law (Böckle–Harris–Khare–Thorne, Proposition 4.7(iii) and proof, pp.23–24; Quast, Theorem 3.7, Claim A, p.14). The topological step is a target in its own right: for an open compact subgroup `I` of a topological group `W`, a homomorphism `ρ : W → J` and functions `f_1, …, f_n` from `J` to a discrete space with each `i ↦ f_j(ρ(i))` continuous on `I` and with `f_j(ρ(i)) = f_j(1)` for all `j` implying `ρ(i) = 1`, the kernel of `ρ|_I` is open, `ρ(I)` is finite by compactness and `ρ` is continuous when `J` is discrete by openness of `I`. Non-flat integral invariants are not replaced by fibrewise invariants, and there is no good-`π₁` or prime-to-`|Q|` condition. *Needs:* 3.3; 2.2; ClassFieldTheory layer 9.

**Checks.**

- The unit homomorphism has the whole inertia subgroup as kernel and image `{1}`; with no coordinate functions, the separation hypothesis forces `ρ|_I = 1`.
- A constant coordinate on `C₂` is continuous but does not separate the nontrivial element from `1`: the separation hypothesis cannot be dropped.
- On the discrete degree group `ℤ`, `k ↦ 2^k` into `ℚˣ` is continuous, sends geometric Frobenius to `2`, is trivial on inertia and has infinite image: finite image holds on inertia only.
- For `Q = 1` and discrete `L`, the statement agrees on inertia with the connected profinite theorem.

### 3.6 Continuous semisimple parameter characters

For an algebraically closed `ℤ_ℓ`-field `L`, prove canonical bijections between (i) semisimple condensed L-parameters up to `Ĥ(L)`-conjugacy, (ii) `L`-points of the piecewise coarse parameter quotient, and (iii) condensed families `Θ_n` on `W_Eⁿ` with the reindexing and ordered-multiplication relations, at every prime `ℓ ≠ p` (Fargues–Scholze, Proposition VIII.3.8 and proof, p.290). Combine 3.3 for the algebraic bijection, 3.4 or 3.5 for continuity according to the characteristic, the dense-model extension of 0.4, and 2.9's universal homeomorphism for the comparison of excursion and coarse points. No good-`π₁` assumption, Layer 4 result or non-flat base change isomorphism is used. *Needs:* 2.6; 2.9; 3.3; 3.4; 3.5; 0.3.

**Checks.**

- Both `ℚ̄_ℓ` and `𝔽̄_ℓ` satisfy the classification with their own continuity conventions.
- For `Ĥ = G_m` all three sets are the continuous characters of `W_E`.
- The non-semisimple `SL₂` parameter is not in (i) and has the same image in (ii) and (iii) as the trivial one.

### 3.7 Group-algebra trace adapter

For a group `Γ`, a commutative ring `A` and `r≥0`, specialize 3.1's algebra trace pseudocharacters to `A[Γ]`. Define restriction by `T ↦ (γ ↦ T([γ]))` and extension by the unique `A`-linear map `T(∑ a_γ[γ])=∑ a_γτ(γ)`, using `Finsupp.linearCombination` (Lafforgue, Remark 11.8, pp.143–144).

- Prove restriction and extension give inverse bijections between these pseudocharacters and functions with `τ(1)=r`, cyclic symmetry `τ(xy)=τ(yx)` and the signed cycle identity on group elements, including fixed one-cycles.
- Identify cycle terms on basis vectors with the corresponding group-word cycle terms. Multilinearity makes the basis identities sufficient; cyclic symmetry extends from group elements to the whole group algebra.
- Identify restriction of the supplied representation trace with `γ ↦ tr ρ(γ)` and prove that coefficient change commutes with restriction and extension. No small-characteristic classification by traces is asserted.

*Needs:* 3.1; Mathlib `MonoidAlgebra`, `MonoidAlgebra.of`, `Finsupp.linearCombination`, `Equiv.Perm.cycleFactorsFinset`.

**Checks.**

- For `r = 1` the identity is `τ(x)τ(y) = τ(xy)`, so normalised rank-one pseudocharacters are characters; for `r = 0` the identity forces `τ = 0`.
- The trace of a direct sum of characters is a pseudocharacter of the sum of their ranks; the constant function `1` is not of rank two in characteristic zero because `τ(1)` must be `2`.
- For distinct `γ, δ`, the linear extension takes `2[γ]−[δ]` to `2τ(γ)−τ(δ)`.
- For `A = ℚ`, `Γ = 1` and `τ = 2`, `T(1·1)=2` while `T(1)T(1)=4`: the extension is linear, not multiplicative.

### 3.8 Trace and excursion character comparison

For an algebraically closed field `L` of characteristic zero, use IntegralHeckeAndGaloisDeterminants §0.7's `GL_r` determinant comparison, Layer 0's rational trace–determinant bijection and §1.7's semisimple reconstruction. Prove that their composite, applied to the group-algebra adapter of 3.7, matches the excursion evaluation: the invariant functions on tuples are generated by cycle-trace functions of permutations and inverse determinants, which Cayley–Hamilton and Newton identities express through traces of words (Lafforgue, Remark 11.8, pp.143–144, with the Procesi and Taylor inputs cited there). Identify the invariant-family/trace map on these generators with the supplied determinant–trace composite and 3.7's linear extension; the semisimple class is the supplied one, as identified in 3.3. For `r = 0` all three objects are unique, with zero trace and determinant law `1`. Characteristic zero is essential for the trace statement; in general characteristic the full invariant data of 3.3 are needed. *Needs:* IntegralHeckeAndGaloisDeterminants §0.7, *Determinants and GLn excursion pseudocharacters*, §1.7, *GL pseudocharacter reconstruction*; 3.7; 3.3; 3.1.

**Checks.**

- For `Γ = 1` the unique semisimple rank-`r` representation has `τ(1) = r`.
- The unipotent and trivial representations of `ℤ` in `GL₂` have the same trace function and correspond to the same class.
- In characteristic `2`, `τ = 0` is the trace of both the zero-dimensional and the two-dimensional trivial representations, so traces do not determine the rank there.

### 3.9 Parameters of Schur objects

If `L` is algebraically closed and a categorical Hecke datum for `Γ` acts on `C`, prove that every object `X` with a given `L`-algebra isomorphism `π₀ End_C(X) ≅ L` receives a unique semisimple cocycle `Γ → Ĥ(L)` up to `Ĥ(L)`-conjugacy whose invariant evaluations equal the excursion action on `X`: evaluate the centre map of 2.15 on `X`, compose with the given isomorphism, and apply 2.10 and 3.3 (Fargues–Scholze, Corollary VIII.4.3, pp.292–293). For an ordinary category the endomorphism algebra is the ordinary one. Continuity on `W_E` is not inferred from an arbitrary discrete datum. *Needs:* 2.15; 3.3.

**Checks.**

- For `C = Perf(L)` with the datum of a semisimple parameter `φ`, the object `L` recovers `φ`.
- The zero object has no `L`-algebra isomorphism `π₀ End = L` and gets no parameter.
- An object whose endomorphism algebra is `L × L` is excluded.

### Examples

For `Ĥ = G_m`, `Q = C₂` acting by inversion, `Γ = ℤ` and trivial prescribed projection `η`, the parameters with generator `2` and `1/2` are distinct semisimple parameters with the same full-`J` invariants; the prescribed-projection pseudocharacter with `Ĥ`-invariants distinguishes them, which is why 3.2 uses identity-component invariants.

### Dependencies

Layer 0; Layer 2; IntegralHeckeAndGaloisDeterminants Layer 0 and §§1.2, 1.7; ReductiveGroupsPartII RG2.5; ClassFieldTheory layer 9.

## Layer 4: good filtrations, fixed groups and wild reduction

Layer 4 works over an algebraically closed field `L` of characteristic `ℓ`, in the stable ∞-category `Ind Perf(BG)`, where `G` plays the role of the dual group and its subgroups. It first states the highest-weight theory it needs, then builds the good-filtration t-structure, induced perfect complexes and their criteria, generation for adjoint and free-group quotients and for derived unit fibres, the theory of fixed groups of solvable groups of order prime to `ℓ`, and the gerbe comparisons that eliminate wild inertia. Its last four targets are the separability, étale-descent, slice and Chevalley-restriction inputs used by the integral theory.

§§4.2–4.3 construct the good-filtration t-structure on `Ind Perf(BG)` for `G°` reductive and `|π₀G|` prime to `ℓ`, and prove that it is separated; the free cocycle algebras of 4.4, the criteria 4.7 and 4.10 and the fixed-group results 4.12 and 4.14–4.16 consume them. §§4.6–4.10 give the bar and tensor-connectivity criteria for induced perfectness and, from them, generation by `Perf(BG)` for adjoint quotients, twisted free-group quotients and the derived unit fibres of generated inputs that are connective for the good-filtration t-structure, when `G°` is reductive and `|π₀G|` and `|π₁(G°)_tors|` are prime to `ℓ`; the relation fibres of 4.11 consume 4.9 and 4.10, and the gerbe comparison 4.20 consumes 4.9. §§4.12–4.18 describe the fixed group `G^P` of a finite group `P` of order prime to `ℓ` acting on `G` with `G°` reductive and `|π₀G|` prime to `ℓ`, `P` solvable from 4.14 on: its components, the cyclic fixed-locus resolution, the Donkin property and induction, generation by restriction with a counterexample for `|P| = ℓ`, and its fundamental group; the wild gerbe elimination 4.21 consumes 4.13, 4.16 and 4.18. §§4.19–4.21 define the sifted mapping approximations for gerbes whose bands have reductive identity component and component group of order prime to `ℓ`, and compare them with the actual mapping categories, for free groups and after eliminating a solvable normal subgroup of order prime to `ℓ`; the tame reduction 4.22 consumes 4.20 and 4.21, and the downstream geometric spectral action consumes all three.

### 4.1 Highest-weight modules and good filtrations

Let `G` be split reductive over a field `k`, with positive Borel `B⁺`, opposite lower Borel `B=B⁻`, and maximal torus `T`. Use the induced modules `∇_λ=H⁰(λ)` and Weyl modules `Δ_λ=H⁰(−w₀λ)^*` of ReductiveGroups §10B, with its dominance/nonvanishing and arbitrary-field base change. Transport the convention `f(gb)=λ(b)⁻¹f(g)` and `(a·f)(g)=f(a⁻¹g)` to SchubertGeometry S3.2; ordinary duality changes the weight by `−w₀`.

Define a good filtration of a rational `G`-module `V` as an exhaustive ascending filtration whose successive quotients are direct sums of `∇_λ`. Define its good filtration dimension as the least nonnegative `i` for which `H^j(G,V ⊗ ∇_λ)=0` for all `j>i` and dominant `λ`, and as infinite if no such `i` exists (Fargues–Scholze, §VIII.5.1, p.294).

- Construct the rational-group-cohomology comparison from the section comparison and dominant vanishing of SchubertGeometry S3.2 and S5.5–S5.6. Deduce `H^i(G,∇_λ)=0` for `i>0` and that `H^i(G,∇_λ ⊗ ∇_μ)` is `k` for `i=0`, `μ=−w₀λ`, and zero otherwise (Jantzen, II.4.5, p.204 and II.4.13, p.209; Kempf 1976).
- Prove Donkin's criterion: a good filtration is equivalent to `Ext¹_G(Δ_λ,V)=0` for every `λ`, and to `H^i(G,V ⊗ ∇_λ)=0` for every `i>0` and `λ`. Identify finite good filtration dimension with the least length of a resolution by good-filtration modules (Jantzen, II.4.16, Proposition and Remark 1, pp.210–211, II.4.17, remark, p.212; Fargues–Scholze, Proposition VIII.5.3 and following discussion, p.294).
- Prove tensor stability of good filtrations (Jantzen, II.4.21, p.213; Fargues–Scholze, p.294, after Donkin and Mathieu).
- Prove that `O(G)` under left and right multiplication has a good `G × G`-filtration with factors `∇_λ ⊗ ∇_{−w₀λ}` (Jantzen, II.4.20, p.213; Fargues–Scholze, Theorem VIII.5.6, p.295, after Koppinen and Donkin).
- If `G` acts on a finitely generated commutative algebra `A` with a good filtration and compatibly on a noetherian `A`-module `M`, prove that `M` has finite good filtration dimension and `H^i(G,M)=0` for sufficiently large `i` (Touzé–van der Kallen, arXiv:0809.1014v3, Theorem 1.5, p.3; Fargues–Scholze cites the published result as Corollary 1.5, p.297).

For a group with reductive identity component and component group of order prime to `ℓ`, take good filtrations with respect to `G°`.

*Needs:* ReductiveGroups §10B; SchubertGeometry S3.2 and S5.5–S5.6; ReductiveGroups layer 9; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `G = GL₂` with the lower Borel, `∇_{(1,0)}` is the standard representation, `∇_{(0,−1)}` its dual, and `∇_{(0,1)} = 0`: a definition with the opposite Borel or the inverse character makes `(0, 1)` the nonzero case.
- For a torus every module is a direct sum of characters, every `∇_λ` is one-dimensional and every module has a good filtration of dimension `0`.
- For `G = SL₂` in characteristic `2`, the module `∇_2` has a good filtration but its submodule `L(2)` (the Frobenius twist of the standard representation) does not, because `Ext¹_G(Δ_0, L(2)) ≠ 0`: good filtrations are not inherited by submodules.
- For a positive-dimensional torus, `O(G) = k[X^*(G)]` under conjugation is an infinite direct sum of copies of `∇_0` and has a one-step good filtration under the direct-sum convention. Requiring finitely many finite-dimensional factors would exclude it. For `G = 1`, `O(G) = k` has a one-step good filtration.

### 4.2 Good-filtration t-structures

Over algebraically closed `L` of characteristic `ℓ`, let `G°` be reductive and `|π₀G|` prime to `ℓ`. Construct the good-filtration t-structure on `Ind Perf(BG)` (Fargues–Scholze, §VIII.5.1 and Definition VIII.5.4, pp.294–295).

- Prove that `M` is connective exactly when `H^i(G°,M ⊗ ∇_λ)=0` for all `i>0` and all dominant `λ`, and coconnective exactly when `H^i(G°,M ⊗ Δ_λ)=0` for all `i<0` and all `λ`.
- Construct finite-index induction and its adjunction with restriction. Prove that the connective part is generated under colimits by `∇_λ` for connected `G`, and by `Ind_{G°}^G ∇_λ` in general. Restriction of induction is a finite sum of conjugate highest-weight modules, and averaging over `π₀G` splits its counit.
- Prove that tensor products of connective objects are connective by 4.1's tensor theorem.
- Equip the homotopy category with the resulting `CategoryTheory.Triangulated.TStructure`; this does not recover the enhancement. For tori, perfect objects are stable under these truncations; that is not asserted for general reductive groups.

*Needs:* 4.1; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5 *abstract*, *presentability*; Mathlib `CategoryTheory.Triangulated.TStructure`.

**Checks.**

- For a torus every rational module is a sum of weights, and the good-filtration t-structure is the usual one.
- The zero object lies in both halves; for connected `G`, `∇_λ` in degree zero is connective.
- For `G = C₂` over `𝔽̄₃`, `G° = 1`: the sign representation is connective but is not generated by the trivial representation. `Ind_1^{C₂} 1 = 1 ⊕ sign` supplies both components.
- For a nonzero torus representation `V`, the object `V[−1]` sits in cohomological degree `1` and is not connective for the convention `D^{≤0}`.

### 4.3 Separatedness of good filtrations

Prove that the good-filtration t-structure on `Ind Perf(BG)` is separated: an object that is infinitely connective is zero, since all `RΓ(G°, Res_{G°} M ⊗ ∇_λ)` then vanish and these detect zero, using finite-index induction and its adjunction from 4.2 (Fargues–Scholze, Proposition VIII.5.5 and proof, p.295). For groups with infinite rational cohomological dimension, the standard t-structure on `Ind Perf(BG)` can fail to be separated. For tori it is separated and agrees with the good-filtration t-structure; separatedness of the good-filtration one is what justifies the later bar-construction limits. *Needs:* 4.2; ReductiveGroupsPartII RG2.5.

**Checks.**

- An object whose underlying module vanishes in an Ind-quotient is not thereby zero: detection uses `∇_λ` for connected `G` and `Ind_{G°}^G ∇_λ` for disconnected `G`.
- For a torus separatedness is that of the standard t-structure.
- For connected `G`, a nonzero `∇_λ` is not infinitely connective because `H⁰(G, ∇_λ ⊗ ∇_{−w₀λ}) = L`.

### 4.4 Good filtrations of free cocycle algebras

Prove that for every map `F_n → Aut(G)`, the algebra `O(Z¹(F_n, G)) = O(Gⁿ)` with twisted diagonal `G°`-conjugation has a good `G°`-filtration: `O(Gⁿ)` has a good `G^{2n}`-filtration by 4.1, and restriction to the twisted diagonal preserves good filtrations by the tensor theorem. Hence its higher rational `G°`-cohomology vanishes, and so does its higher `G`-cohomology when `|π₀G|` is prime to `ℓ` (Fargues–Scholze, Theorem VIII.5.6 and Corollary VIII.5.7, p.295). *Needs:* 4.1; 4.2; 1.1; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `F₀` the algebra is `L` with the trivial filtration.
- For `F₁` and trivial action it is `O(G)` under conjugation.
- For a torus every rational module splits into characters, hence has a good filtration, and higher rational cohomology vanishes. For `G_m`, `0 ⊂ L ⊂ L ⊕ L(1)` is a nontrivial good filtration.

### 4.5 Perfect complexes generated from the classifying stack

For `X=Spec A` of finite type, possibly derived, with an algebraic `G`-action, define `Perf^ind(X/G)` as the smallest stable idempotent-complete full subcategory of `Perf(X/G)` containing pullbacks from `Perf(BG)` (Fargues–Scholze, §VIII.5.2, p.295).

- Construct the pullback from `Perf(BG)` and prove closure of its stable envelope under shifts, cones and retracts.
- Prove that `Perf^ind(X/G)` is contained in every stable retract-closed subcategory containing those pullbacks.
- Construct the functor from its Ind-completion to `Mod_A(Ind Perf(BG))` and prove full faithfulness on bounded induced objects. Equality with all of `Perf(X/G)` requires the later generation hypotheses.

*Needs:* 1.8; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; EnhancedDerivedSheaves E5 *abstract*, *presentability*, *animation*; Mathlib `CategoryTheory.Idempotents.Karoubi`.

**Checks.**

- For `X = Spec L`, `Perf^ind(BG) = Perf(BG)`.
- For `G = 1`, finite cell complexes and their retracts give all of `Perf(A)`.
- A direct summand of an induced finite complex lies in `Perf^ind`.
- For `X = G` with conjugation and `ℓ` dividing `|π₁(G°)_tors|`, the skyscraper at the unit is not induced (4.8): the definition is not all of `Perf`.

### 4.6 The induced-perfect bar criterion

Prove that `M ∈ Perf(X/G)` lies in `Perf^ind(X/G)` if and only if the natural map `colim[⋯ → M ⊗_L A ⊗_L M^∨ → M ⊗_L M^∨] → M ⊗_A M^∨` is an isomorphism in `Ind Perf(BG)`, all tensor products formed there: for induced objects the augmented simplicial object has an extra degeneracy; conversely the isomorphism makes the image of `M` dualizable in `Mod_A(Ind Perf(BG))` with compact unit, hence compact and a retract of a finite induced complex. When `G°` is reductive with `|π₀G|` prime to `ℓ` and `B ⊂ G°` is a Borel subgroup, it suffices that `M|_B` be generated by `Perf(BB)`, because `Perf(BG°) → Perf(BB)` is fully faithful by Kempf vanishing and restriction to `G°` is conservative (Fargues–Scholze, Proposition VIII.5.8 and Corollary VIII.5.9, p.296). *Needs:* 4.5; 4.1; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5 *presentability*; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; DGAInfinity layer 8.

**Checks.**

- For `M = A` the augmented bar map is an isomorphism.
- For `G = 1` every perfect complex satisfies the criterion.
- For `X = G/G` with `G = PGL_ℓ` the unit skyscraper fails it.

### 4.7 Tensor-connectivity criterion for induced perfectness

Assume `G°` reductive with `|π₀G|` prime to `ℓ`, that `A` has a good `G°`-filtration, and that `M ∈ Perf(X/G)` is connective for the good-filtration t-structure after forgetting the `A`-action. Prove that `M ∈ Perf^ind(X/G)` if and only if `M ⊗_A N` is connective for every such connective `N ∈ Perf(X/G)`. For the converse, 4.1's finite good filtration dimension writes the bar resolution of `M^∨` as a sequential colimit of finite colimits that become increasingly connective, and separatedness (4.3) recovers the bar criterion (Fargues–Scholze, Proposition VIII.5.10 and proof, p.297). *Needs:* 4.1; 4.2; 4.3; 4.6; ReductiveGroupsPartII RG2.5.

**Checks.**

- The connectivity hypothesis on `M` itself is part of the statement.
- For `M = A` both sides hold.
- For `G` a torus the t-structure is the ordinary one and the derived tensor of the connective objects `M` and `N` is connective.

### 4.8 Adjoint perfect generation and its prime restriction

For `G` acting on itself by conjugation with `G°` reductive and `|π₀G|` prime to `ℓ`, let `i : Spec L → G` be the unit. Prove that the following are equivalent: `ℓ ∤ |π₁(G°)_tors|`; `i_* L ∈ Perf^ind(G/G)`; `Perf^ind(G/G) = Perf(G/G)`. Sufficiency reduces through central covers of order prime to `ℓ` to simply connected derived group, then builds a Borel-equivariant flag of Cartier divisors whose line bundles come from characters of `B` and applies the Borel bar criterion; the diagonal kernel is pulled back from the unit along `(g, g′) ↦ g g′⁻¹`. Necessity: a central cover with ℓ-primary kernel would force invariant functions on that kernel to be surjected onto by conjugation invariants, which contradicts their constancy on the unipotent kernel, by 4.7 (Fargues–Scholze, Proposition VIII.5.11 and proof, pp.297–299). *Needs:* 4.6; 4.7; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; SchemeAndStackFoundations layer 1.

**Checks.**

- For a torus `π₁` has no torsion and the unit is induced.
- For `G = PGL_ℓ`, `π₁ = ℤ/ℓ` and generation fails.
- For `G = SL_n` with `ℓ | n` generation holds, since `π₁(SL_n) = 0` (the centre does not matter).

### 4.9 Twisted free-group perfect generation

If `G°` is reductive and `|π₀G|` and `|π₁(G°)_tors|` are prime to `ℓ`, prove that for any action `F_n → Aut(G)`, `Perf(Z¹(F_n, G)/G)` is generated under cones and retracts by `Perf(BG)`: the diagonal kernel of the twisted `Gⁿ`-quotient is a pullback of the adjoint unit kernel of 4.8 (Fargues–Scholze, Proposition VIII.5.12 and proof, p.299). The action is twisted conjugation, not the untwisted diagonal one. *Needs:* 4.8; 1.1; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18.

**Checks.**

- For `F₀` this is `Perf(BG)`.
- For `F₁` with trivial action it is 4.8.
- For `G = PGL_ℓ` and `F₁` it fails.

### 4.10 Derived unit fibres and generation

Let `X̃ = Spec Ã` be a possibly derived affine scheme of finite type over `L`, with an algebraic `G`-action and a `G`-equivariant morphism `X̃ → G`, where `G` acts on itself by conjugation. Put `X = X̃ ×^R_G Spec L = Spec A`, taking the fibre at the unit. If `G°` is reductive and `|π₀G|`, `|π₁(G°)_tors|` are prime to `ℓ`, prove that the natural map `L ⊗_{O(G)} Ã → A`, with tensor product formed in `Ind Perf(BG)`, is an isomorphism there; and if moreover `Perf(X̃/G) = Perf^ind(X̃/G)` and `Ã` is connective for the good-filtration t-structure, then `A` is connective for that t-structure and `Perf(X/G) = Perf^ind(X/G)`. The second part writes the cone of the relative bar comparison as a sequential colimit of terms `M ⊗_A g^*K_n ⊗_A M^*` with `K_n` coherent on the derived self-intersection of the unit, gives `IndCoh` of that self-intersection the t-structure generated by good-filtration-connective objects and passes to its separated quotient, bounds amplitudes by finite good filtration dimension, and proves conservativity of the forgetful functor there using central covers and the Borel-invariant Cartier flag of 4.8 (Fargues–Scholze, Proposition VIII.5.13 and proof, pp.299–301). The derived fibre is not assumed classical. *Needs:* 4.8; 4.6; 4.3; 4.1; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5 *animation*, *presentability*.

**Checks.**

- For `X̃ = G` with the identity map, both sides are `L`, concentrated in degree zero; the fibre is the unit.
- For `X̃ = G × G` with multiplication, the fibre consists of `(g,g⁻¹)`, and both sides are `O(G)` with no extra Tor, since multiplication is smooth.
- For `G = G_m` and `X̃ = G_m × A¹` with projection, both sides are `L[x]`, concentrated in degree zero: tensoring `L[t,t⁻¹,x]` along `t ↦ 1` kills `t−1` without higher Tor.
- For `G = G_m` and the constant unit map `X̃ = Spec L → G_m`, both sides have `H⁰ = L` and `H⁻¹ = L`, with all other cohomology zero. The two-term resolution for `t−1` becomes `[L → L]` with zero differential in degrees `−1,0`; the ordinary fibre would lose `H⁻¹`. The algebra remains connective, and generation still holds.
- For `G = 1`, the fibre is `X̃` and the comparison is `L ⊗_L Ã → Ã`, the identity under the unit equivalence; no extra Tor is introduced.

### 4.11 Surface and tame relation fibres

Prove that the derived character stack of a closed orientable surface (relation `∏[a_i, b_i] = 1`) and the tame Weil parameter stack (relation `σ⁻¹ τ σ τ^{−q} = 1`, with the finite action) are unit fibres of equivariant maps `G^{2g} → G` and `G² → G`, so that under the good `π₁` and component hypotheses their coordinate algebras are connective and their `Perf` categories are generated by `Perf(BG)` (Fargues–Scholze, end of §VIII.5.2, p.301, and the tame step of §VIII.5.4, p.312). The surface case is an application of the same mechanism. *Needs:* 4.4; 4.9; 4.10; 0.4.

**Checks.**

- For genus one the relation is the commuting-pair fibre.
- The tame relation uses geometric Frobenius as displayed.
- For `G` a torus the commutator map is constant, so the derived fibre is not classical, and the statement concerns connectivity and generation, not classicality.

### 4.12 Prime-to-ℓ components of fixed groups

Let `G` be smooth affine over `L` with `G°` reductive and `|π₀G|` prime to `ℓ`, and let `P` be a finite group of order prime to `ℓ` acting on `G`. Prove that `|π₀(G^P)|` is prime to `ℓ`. The identity component of `G^P` is smooth and reductive by ReductiveGroupsPartII RG2.2.3; this target owns only the component statement. Reduce to connected `G`, embed `G/H` (`H = G^P`) as a closed orbit in a product of twisted copies of `G` whose coordinate algebra has a good filtration, apply the finite good filtration dimension of 4.1 to `O(G/H′)` for `H′ ⊃ H°` with `π₀H′ = ℤ/ℓ`, and compare with `RΓ(ℤ/ℓ, L)`, which is nonzero in arbitrarily high degrees (Fargues–Scholze, Proposition VIII.5.14 and proof, pp.301–302). *Needs:* 4.1; 4.2; 4.4; ReductiveGroupsPartII RG2.2.3, RG2.5.

**Checks.**

- For `P = 1`, `π₀(G^P) = π₀G`.
- Inversion on `G_m` (with `ℓ ≠ 2`) has fixed group `μ₂`, of order prime to `ℓ`.
- In characteristic `2`, inversion on `G_m` has the nonsmooth fixed group `μ₂`; its acting group has order `2`, so the order hypothesis is essential.

### 4.13 Cyclic fixed-locus resolutions

Let an automorphism `Θ` of prime order `r ≠ ℓ` act on `G` with `G°` reductive and `|π₀G|` prime to `ℓ`. Put `X = {(g₀, …, g_{r−1}) : g₀ Θ(g₁) ⋯ Θ^{r−1}(g_{r−1}) = 1}` with twisted `G`-conjugation and cyclic `C_r`-permutation. Prove that for the augmented cosimplicial `G`-space `X^{C_r} → X ⇉ ∏_{C_r} X ⋯`, the realisation of coordinate algebras is `O(X^{C_r})` in `Ind Perf(BG)`: complete along the common fixed locus, and use the formal `r`-th root map (available because `r` is invertible) to build a `(G, C_r)`-equivariant retraction onto `X^{C_r}`, giving an extra degeneracy (Fargues–Scholze, Lemma VIII.5.16 and proof, pp.304–307). No `π₁` hypothesis. This target also constructs the equivariant completion bridge `IndProPerf(BG)`: freely generate a presentable stable category from the exact category of countable pro-systems of finite-dimensional `G`-representations, with the original `Ind Perf(BG)` embedded fully faithfully. Define the completed coordinate algebras by powers of the fixed-locus ideal, and prove their idempotence as algebras in this category and their compatibility with the bounded equivariant tensor products used in the resolution. For general `G`, reduce boundedness through a faithful embedding into `GL_n`, as in the proof of Lemma VIII.5.16, pp.305–306. SchemeAndStackFoundations §4.8 supplies ordinary formal completion; the equivariant pro-category and the completion/tensor comparison are owned here. *Needs:* 4.4; EnhancedDerivedSheaves E5 *presentability*; SchemeAndStackFoundations layer 4; ReductiveGroupsPartII RG2.5; Tau Ceti `TauCeti.fixedSubgroup`.

**Checks.**

- For the completion bridge, the constant pro-system gives the original representation, completed `O(G)` tensored with the unit residue object gives `L`, and the formal `r`-power map on the completion of `G_m` at `1` has tangent `x ↦ rx`, invertible precisely when `r` is invertible.
- For the completion bridge with trivial `G` and `A = L[t]`, the pro-system `A/(t^n)` records the completion `L[[t]]`, not `L[t]`; completing along the zero ideal leaves `A` and along the unit ideal gives zero.
- In characteristic `r` this tangent is zero and there is no inverse root map. On points, the `C_r`-fixed tuples are the diagonal tuples `(g, …, g)` with twisted norm `g Θ(g) ⋯ Θ^{r−1}(g) = 1`.
- Under `h · (g_i) = (h g_i Θ(h)⁻¹)` the stabilizer of `(1, …, 1)` is the fixed group `G^Θ`, which on points is `TauCeti.fixedSubgroup` of `Θ`.

### 4.14 Solvable fixed groups as Donkin subgroups

If a finite solvable group `P` of order prime to `ℓ` acts on `G` with `G°` reductive and `|π₀G|` prime to `ℓ`, prove that `H° = (G^P)°` is a Donkin subgroup of `G°`: restriction of a module with good `G°`-filtration has a good `H°`-filtration, equivalently induction preserves good filtrations. Reduce along a normal series to prime cyclic `P`, then to simple factors and central covers; factor-permuting actions give diagonal subgroups, handled by the tensor theorem, and inner and outer actions by the root and highest-weight computations of the source; the cyclic fixed-locus resolution gives the good filtration of `O(G/H)` (Fargues–Scholze, Theorem VIII.5.15 and proof, pp.302–304). Not asserted for arbitrary `P`; no `π₁` condition. *Needs:* 4.12; 4.13; 4.1; 4.2; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `C_r` permuting the factors of `K^r`, the diagonal `K` is a Donkin subgroup by the tensor theorem.
- For `P = 1` the statement is empty.
- For a torus every subgroup torus is Donkin.

### 4.15 Fixed-group induction and good counit kernels

In the setting of 4.14 with `H = G^P`, prove that a representation `W` of `H°` has a good `H°`-filtration if and only if `Ind_{H°}^{G°} W` has a good `G°`-filtration, the same for `H` and `G`, and that for good `W` the kernels of the restriction–induction counits have good `H°`-filtrations. Reduce to prime cyclic `P`; for simply connected `G` use the highest-weight surjections of the proof of Theorem VIII.5.15; descend along a central simply connected cover by the summand with trivial kernel character; and for general `G` use its derived group and linearly reductive quotient, splitting induced modules as retracts, keeping the actual (possibly non-smooth) centre (Fargues–Scholze, Proposition VIII.5.17(i)–(iv) and proof, pp.307–310). Induction is rational induction, not compact induction. *Needs:* 4.14; 4.3; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5 *presentability*.

**Checks.**

- For `P = 1` induction and counit are the identity with zero kernels.
- Over `k = 𝔽̄₃`, let `G=G_m` and let `P=C₂` act by inversion. Then `H=μ₂`, `H°=1`; the nontrivial character `χ` of `μ₂` induces to the odd Laurent monomials `⊕_{j∈ℤ} k t^{2j+1}`. With left translation the monomial has weight `−(2j+1)`, restricting to `χ`, and the counit sends each `t^{2j+1}` to `1` in `χ`. Its kernel consists of finite sums whose coefficients sum to zero, and has a good filtration on `H°=1`.
- For the same action, induction from `H°=1` gives all of `k[t,t⁻¹]`, including the weight-zero vector `1`; induction from `H=μ₂` of `χ` excludes `1`. These are different induction functors.

### 4.16 Generation by restriction to fixed groups

In the same setting prove that `Perf(BH°)` is generated under cones and retracts by restrictions from `Perf(BG°)`, and `Perf(BH)` by restrictions from `Perf(BG)`, with no `π₁` hypothesis: the successive restriction–induction counit resolution converges in `Ind Perf` by 4.15 and separatedness, induction is conservative, and compactness cuts the resolution to finitely many cones and retracts (Fargues–Scholze, Proposition VIII.5.17(v)–(vi), pp.307–310). *Needs:* 4.15; 4.3; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5 *presentability*; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18.

**Checks.**

- For `P=1`, restriction is the identity, so a representation `V` is its own generator with no cone needed.
- For `G=K²` and the factor swap, restriction of `V ⊠ 1` to diagonal `K` is `V`, whereas its dimension is `dim V`, not `(dim V)²`.
- Over `𝔽̄₃`, inversion on `G_m` gives `H=μ₂` and `H°=1`. Weight `0` restricts to the trivial character of `H`, weight `1` to its nontrivial character; both restrict to the one-dimensional trivial representation of `H°`. Thus restriction generates both simple `H`-representations while the identity component forgets their distinction.

### 4.17 The central-character fixed-group counterexample

In characteristic `2`, for `G = (SL₂ × SL₂)/μ₂` with the factor swap `P = C₂`, prove that the fixed group is `H = PGL₂ × (μ₂ × μ₂)/μ₂` and that its nontrivial central character is not generated by restrictions of `Perf(BG)`: on the nontrivial central-character summand of a restricted perfect `G`-object, homotopy `C₂`-invariants in `PGL₂` stay perfect, a property stable under cones and retracts that fails for the character itself (Fargues–Scholze, Remark VIII.5.18, p.308). Preserving a Borel, a torus or a pinning cannot replace the order hypothesis. *Needs:* ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5 *abstract*, *presentability*.

**Checks.**

- Here `|P| = ℓ = 2`, so the prime-to-ℓ hypothesis of 4.16 fails. In characteristic `3`, the same factor swap has order `2` prime to `3`, and 4.16 applies.
- Identify the central factor `(μ₂ × μ₂)/μ₂` with `μ₂` by the ratio of the two coordinates. In characteristic `2`, its coordinate algebra is `L[u]/((u−1)²)`, of length `2`, whereas its reduced subgroup has coordinate algebra `L`, of length `1`. Its identity component is the entire `μ₂`; passing to that component does not remove the nilpotent `u−1`.
- The nontrivial central character on `Lv` has coaction `v ↦ v ⊗ u`, distinct from `v ↦ v ⊗ 1`, since their difference is `v ⊗ (u−1) ≠ 0`. Both agree on the sole geometric point `u=1`, so checking only points loses the character grading.
- Take the constant subgroup `C₂ ⊂ PGL₂` generated by the class of `[[1,1],[0,1]]`. The nontrivial central character is trivial on this subgroup, and its homotopy invariants have `dim_L Hⁿ(C₂,L) = 1` for every `n ≥ 0`: in the periodic resolution both maps `s−1` and `1+s` act as zero. On the regular module `L[C₂]`, both maps instead have image and kernel `L(1+s)`, so the cohomology dimensions are `1,0,0,…`. The character therefore has nonperfect homotopy invariants, unlike the nontrivial central-character summands of restricted perfect `G`-objects (Fargues–Scholze, Remark VIII.5.18 and footnote 3, p.308).

### 4.18 Fundamental groups of solvable fixed groups

If `G°` is reductive, `P` finite solvable of order prime to `ℓ` and `ℓ ∤ |π₁(G°)_tors|`, prove that `ℓ ∤ |π₁((G^P)°)_tors|`: reduce to prime-order actions and to simply connected simple factors through central isogenies of order prime to `ℓ`; permutation and outer actions preserve the condition; for inner actions use the list of root subsystems and track the image of the centre, including the exceptional types; any new prime is the acting prime, already distinct from `ℓ` (Fargues–Scholze, Proposition VIII.5.19 and proof, pp.310–311). The component-group theorem of 4.12 does not identify these algebraic fundamental groups. *Needs:* 4.12; ReductiveGroupsPartII RG2.2.3, RG2.5.

**Checks.**

- Over `𝔽̄₃`, let `P=C₂` act on `SL₂` by conjugation with `diag(i,−i)`, where `i²=−1`. Its square is conjugation by `−1`, hence the identity; fixed matrices have off-diagonal entries zero, so `(G^P)°=G_m`. The algebraic fundamental groups are `π₁(SL₂)=0` and `π₁(G_m)=ℤ`, both with torsion subgroup `0` (of order `1`), not equal fundamental groups.
- Over `𝔽̄₃`, the factor swap on `PGL₂²` fixes diagonal `PGL₂`: torsion changes from `(ℤ/2)²` of order `4` to `ℤ/2` of order `2`, both prime to `3`. The theorem does not assert preservation of the torsion subgroup.
- For `P=1` acting on `G_m`, the source and fixed-group fundamental groups are both `ℤ`, with torsion subgroup `0`; testing finiteness of the whole fundamental group would exclude this valid case.

### 4.19 Sifted parameter mapping approximations

Over algebraically closed `L` of characteristic `ℓ`, let `𝒢 → BΓ` have fibre a finite disjoint union of `BG` with `G°` reductive and `ℓ ∤ |π₀G|`. Define `Ind Perf(Map^Σ_{BΓ}(S,𝒢))` by left Kan extension of the actual mapping categories from finite sets with `Γ`-torsors to anima over `BΓ`; it is an `L`-linear symmetric monoidal presentable stable category (Fargues–Scholze, §VIII.5.4, pp.311–312).

- Construct the comparison to the actual mapping category and prove it is an equivalence on finite sets with `Γ`-torsors.
- Prove the universal property among sifted-colimit-preserving extensions, using EnhancedDerivedSheaves E3, and identify the construction as Ind-completion of the compact diagram.
- For split reductive `Ĥ` over a DVR `R` and finite `Q`, construct separately the animation of `Perf(Map_{BQ}(S,B(Ĥ ⋊ Q)))` from finite sets with `Q`-torsors, in `R`-linear idempotent-complete small stable categories (Fargues–Scholze, §X.3 setup, pp.348–349). Its integral spectral-action application is downstream.

*Needs:* 1.8; EnhancedDerivedSheaves E0, E3 and E5 *abstract*, *presentability*, *animation*; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; ReductiveGroupsPartII RG2.5.

**Checks.**

- On a one-point base with its `Γ`-torsor, the characteristic-ℓ construction is `Ind Perf` of the fibre gerbe, and the small integral construction is `Perf` of that fibre.
- A finite disjoint union of bases goes to the tensor product of their categories.
- Over `𝔽̄_ℓ` with `G = PGL_ℓ` and `Γ = ℤ`, the free-group approximation has induced-perfect image and excludes the unit skyscraper in `Perf(G/G)`, so it is not the actual mapping category.

### 4.20 Free-group gerbe comparisons

For a gerbe `𝒢` over `BΓ` banded by `G` with `G°` reductive and `|π₀G|` prime to `ℓ`, prove that `Ind Perf(Map^Σ_{BΓ}(BF_n, 𝒢)) → Ind Perf(Map_{BΓ}(BF_n, 𝒢))` is fully faithful with image generated by `Ind Perf(BG)`; for a connected gerbe with extension `E_G → Γ` its source is modules over `O(∏ π⁻¹(γ_i))` in `Ind Perf(BG)`; it is an equivalence when `ℓ ∤ |π₁(G°)_tors|`; and finite unions behave the same way. Write the circle as the homotopy pushout `* ← (* ⊔ *) → *`, use Barr–Beck for the `G`-torsor, base change module categories and take products over the generators (Fargues–Scholze, Proposition VIII.5.20 and proof, p.312). *Needs:* 4.19; 4.9; 4.5; EnhancedDerivedSheaves E5 *presentability*; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `F₀` the module algebra is the base and the comparison is the identity.
- For `G = PGL_ℓ` and `F₁` the comparison is fully faithful and not essentially surjective.
- For `G` a torus it is an equivalence.

### 4.21 Solvable wild gerbe elimination

For a finite solvable normal subgroup `P ⊂ Γ` of order prime to `ℓ`, and `𝒢 → BΓ` with fibre a finite union of `BG` (`G°` reductive, `|π₀G|` prime to `ℓ`), prove that the pushforward along `BΓ → B(Γ/P)` has fibre `Map_{BΓ}(BP, 𝒢)`, a finite union of `BH` with `H°` reductive and `|π₀H|` prime to `ℓ`; that the `Map^Σ(BP)` comparison is an equivalence; and that prime-to-`ℓ` `π₁`-torsion of every band passes to every new band. For cyclic prime `P`, 4.13 computes the free-resolution algebra and 4.16 gives the equivalence; when no section exists the mapping stack is empty and the invariant colimit vanishes; induct through a normal series, using 4.18 for the `π₁` clause (Fargues–Scholze, Proposition VIII.5.21 and proof, pp.313–315). *Needs:* 4.13; 4.16; 4.18; 4.20; 4.19; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5 *presentability*.

**Checks.**

- For `P = 1` the comparison is the identity.
- Finite `p`-groups coming from wild inertia are solvable of order prime to `ℓ`.
- For `P = C₂` acting by inversion on `G = G_m` (`ℓ ≠ 2`) one of the new bands is the fixed group `μ₂`.

### 4.22 Tame reduction of finite-wild parameter categories

For a finite-wild discrete `W` with finite normal `p`-subgroup `P` and tame quotient, and under `ℓ ≠ p`, `ℓ ∤ |π₁(Ĥ)_tors|`, prove that `colim_{F_n → W} O(Z¹(F_n, Ĥ)) → O(Z¹(W, Ĥ))` is an isomorphism in `Ind Perf(BĤ)` over `𝔽̄_ℓ`, that the target is connective for the good-filtration t-structure, and that `Perf(Z¹(W, Ĥ)/Ĥ)` is generated by `Perf(BĤ)`: eliminate `P` by 4.21 (the new bands keep reductive identity components, prime-to-`ℓ` components and good `π₁`), apply the tame fibre result 4.11 and the free gerbe comparison 4.20, and translate back (Fargues–Scholze, §VIII.5.2 and the concluding proof of Theorem VIII.5.2, pp.294 and 312–315). *Needs:* 4.21; 4.11; 4.20; 4.4; 0.4.

**Checks.**

- For trivial wild `P` this is the tame fibre argument.
- For `Ĥ` a torus the hypothesis on `π₁` is automatic.
- For `W = ℤ` generated by Frobenius alone the statement is 4.9 for `F₁`.

### 4.23 Very-good and reductive-pair centralizers

Over algebraically closed `k`, prove that every closed subgroup of a reductive `G` has smooth scheme-theoretic centralizer, and hence separable orbit maps on tuples, if the characteristic is very good for `G`, or if `G` has a faithful representation `V` with a `G`-equivariant splitting of `Lie(G) ⊂ Lie(GL(V))`. The very good exclusions for simple root systems are `ℓ | n + 1` for `A_n`, `ℓ = 2` for `B, C, D, E, F, G`, `ℓ = 3` for `E, F, G` and `ℓ = 5` for `E₈`; characteristic zero or prime to `|W_G|` suffices (Böckle–Harris–Khare–Thorne, §3.1, Theorem 3.8, the table and Lemma 3.9, pp.13–14, after Bate–Martin–Röhrle–Tange). The Lie algebra of a reductive group need not be semisimple: its central torus part remains. *Needs:* 2.4; ReductiveGroupsPartII RG2.5; Mathlib `RootPairing`, `CoxeterSystem`.

**Checks.**

- For `GL(V)` the reductive-pair condition holds with zero complement, so all closed-subgroup centralizers are smooth.
- `Lie(G_m)` is one-dimensional abelian, not semisimple, yet `G_m` has smooth centralizers.
- For `SL₂` in characteristic `2` (not very good) the centralizer of the unipotent element `[[1,1],[0,1]]` is not smooth.

### 4.24 Descent of étaleness to reductive quotients

Let `G` be reductive over the excellent coefficient DVR `O`, `X` and `Y` normal integral affine flat `O`-schemes of finite type, and `φ : Y → X` finite and `G`-equivariant. If `y ∈ Y(k)` and `x = φ(y)` have closed residual orbits, `φ` is étale at `y`, and `φ` is injective on geometric points of these orbits, prove that `φ//G` is étale at the image of `y`. Pass to a finite Galois closure `L/K` of the function fields; take `K₀ = Frac(O[X]^G)`, `L₀` the relative algebraic closure of `K₀` in `L` and `E₀ = Frac(O[Y]^G)`; connectedness of `G` makes `K₀` algebraically closed in `K`, so `L₀/K₀` is finite Galois; the orbit hypotheses put the stabilizer of a point above `y` inside the image of `Gal(L/E)`; apply the following intermediate integral-closure criterion to `L₀/K₀` and localise using invariant neighbourhoods (Böckle–Harris–Khare–Thorne, §3.2, Lemmas 3.11–3.12 and proofs, pp.16–18). *Needs:* 2.2; SchemeAndStackFoundations layer 0 (excellent rings), SchemeAndStackFoundations §§0.20–0.21, 0.30 and 4.1 (finite normalization, normal schemes and étale lifting); ReductiveGroupsPartII RG2.5.

Prove the following stabilizer criterion for étaleness: for an excellent normal domain `A`, a finite Galois extension `L/Frac(A)` with group `D`, a subgroup `H ⊂ D`, and the integral closures `B` in `L^H` and `C` in `L`, let `c̄` be a geometric point over a closed point of `Spec C` and `b̄` its image in `Spec B`. Then `Spec B → Spec A` is étale at `b̄` exactly when the stabilizer of `c̄` in `D` is contained in `H` (Böckle–Harris–Khare–Thorne, Lemma 3.12, p.17). The stabilizer is for the geometric point, so it is the inertia group rather than the decomposition group of the underlying prime.

**Checks.**

- For `φ = id` every hypothesis holds and the quotient map is étale.
- For `G = 1` the statement says only that `φ` is étale at `y`.
- Normality of the quotients, used in the Galois argument, comes from 2.2. For `A = k[[t]]`, `L = k((u))`, `u² = t` and algebraically closed `k` of characteristic different from `2`, the closed geometric point has stabilizer `C₂`: the intermediate cover with `H = 1` is ramified and that with `H = C₂` is the identity. For an unramified extension of a DVR with nontrivial residue extension, the geometric stabilizer is trivial although the underlying closed prime has a nontrivial decomposition group.
- Substituting the latter would wrongly reject an étale cover.

### 4.25 Formal quotient slices over coefficient DVRs

Let `G` be reductive over `O`, `X` integral affine smooth of finite type over `O`, and `x ∈ X(k)` with closed residual orbit and scheme-theoretically trivial stabilizer. Prove that on Artin local `O`-algebras with residue field `k` the formal neighbourhood of the identity in `G` acts freely on `X̂_x` and that `X̂_x/Ĝ ≅ (X//G)^_{π(x)}` as deformation functors: an `O`-smooth transversal splitting the orbit tangent space makes `G × S → X` étale near `(1, x)`, 4.24 compares `S` with the quotient, and invariant neighbourhoods and formal étaleness identify the completed functors (Böckle–Harris–Khare–Thorne, §3.2, Proposition 3.13 and proof, pp.17–19). Scheme-theoretically trivial stabilizer is stronger than trivial `k`-points; nothing is claimed for nontrivial stabilizers. *Needs:* 4.24; 2.2; SchemeAndStackFoundations layer 1, SchemeAndStackFoundations layer 4; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `X = G` with left translation the formal quotient is a point.
- Tuple conjugation requires first passing to the adjoint group when the centre is nontrivial.
- For `μ_ℓ` acting on `𝔸¹` in characteristic `ℓ` the stabilizer of `0` has trivial points but is not trivial as a scheme, and the slice statement fails.

### 4.26 Integral Chevalley restriction for Levi groups

For a split reductive standard dual Levi `M` over `ℤ` with maximal split torus `T` and Weyl group `W(M, T)`, prove that restriction gives an isomorphism `ℤ[M]^M ≅ ℤ[T]^{W(M,T)}` with no good-prime hypothesis. Injectivity follows from density of regular semisimple conjugates over `ℚ` and torsion-freeness; surjectivity from the triangular `ℤ`-basis of Weyl-invariant characters by dominant highest weights, realised by characters of stable `ℤ`-lattices in the irreducible rational representations (Böckle–Harris–Khare–Thorne, Proposition 8.3 and proof, p.53; Jantzen, I.10.4, Lemma, p.143, for stable lattices). This is group Chevalley restriction, not the Lie algebra statement, which fails in bad characteristic. *Needs:* 4.1; ReductiveGroupsPartII RG2.5; ReductiveGroups layer 9; Mathlib `RootPairing`.

**Checks.**

- For `M = G_m` restriction is the identity of `ℤ[t, t⁻¹]`.
- For `GL₂` the target is `ℤ[t₁ + t₂, t₁t₂, (t₁t₂)⁻¹]`, realised by trace and determinant.
- For `SL₂` it is `ℤ[t + t⁻¹]`, realised by the trace.

### Examples

For `G = PGL_ℓ` over `𝔽̄_ℓ`, `π₁ = ℤ/ℓ`: the unit skyscraper of `G/G` is not induced (4.8), the free-group approximation is not the mapping category (4.19) and the gerbe comparison is not essentially surjective (4.20). For `G = SL_n`, `π₁ = 0` and all three statements hold whatever the centre.

### Dependencies

Layer 0; Layer 1; Layer 2; ReductiveGroupsPartII RG2.2.3 and RG2.5; ReductiveGroups layer 9 and §10B; SchubertGeometry S3.2 and S5.5–S5.6; EnhancedDerivedSheaves E5; SchemeAndStackFoundations layers 1 and 4; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; DGAInfinity layer 8.

## Layer 5: the integral excursion comparison at good primes

This layer applies Layer 4 to exactly the conclusions that need it: the comparison in `Ind Perf(BĤ)`, higher-cohomology vanishing and coefficient base change of invariants. Their hypothesis `ℓ ∤ |π₁(Ĥ)_tors|` is kept separate from the unconditional closed-orbit classification and universal homeomorphism of Layer 2 and Layer 3.

### 5.1 Integral invariant comparison in `Ind Perf(BĤ)`

Assume `ℓ ≠ p` and `ℓ ∤ |π₁(Ĥ)_tors|`. Prove that `colim_{F_n → W} O(Z¹(F_n, Ĥ)) → O(Z¹(W, Ĥ))` is an isomorphism in `Ind Perf(BĤ)` over `ℤ_ℓ` for a finite-wild `W`. Prove that taking invariants of this enhanced map gives exactly the scalar `compare` of SmoothRepresentationsOfLocalGroups SR.6.3, by agreement on every free-word invariant generator. Thus its scalar inverse is the supplied good-prime inverse; the scalar integral isomorphism has its proof owner in SR.6.3. The cone is detected after inverting `ℓ` (where representations of `Ĥ` are semisimple and 2.8 suffices) and after reduction to `𝔽̄_ℓ` (4.22); since the free cocycle algebras and the target have good filtrations modulo `ℓ` (4.4), taking `Ĥ`-invariants computes the ordinary invariant rings and commutes with the sifted colimit (Fargues–Scholze, Theorem VIII.3.6, p.288, and Theorem VIII.5.1 with the reduction to Theorem VIII.5.2, pp.293–294). *Needs:* SmoothRepresentationsOfLocalGroups SR.6.3, *Excursion and cocycle quotient comparison*; 4.22; 4.4; 2.8; 2.9; EnhancedDerivedSheaves E5 *presentability*; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `Ĥ` a torus the `π₁` condition holds automatically.
- At a bad prime (`Ĥ = PGL_ℓ`) the universal homeomorphism and the character bijection remain while this statement is not available.
- After inverting `ℓ` the statement holds for every `Ĥ`.

### 5.2 Cohomology vanishing and invariant base change

Under the same hypotheses, prove that `O(Z¹(W, Ĥ))` has no higher rational `Ĥ`-cohomology, that its invariant algebra is flat over `ℤ_ℓ`, and that for every `ℤ_ℓ`-algebra `Λ` the canonical map `O(Z¹(W, Ĥ))^Ĥ ⊗ Λ → O(Z¹(W, Ĥ)_Λ)^{Ĥ_Λ}` is an isomorphism, the derived form coming from the equivariant colimit of 5.1 (Fargues–Scholze, Theorems VIII.5.1–VIII.5.2 and proof, pp.293–294). The base change to all coefficients, in particular to `𝔽_ℓ`, is a consequence of good filtrations here, not of 2.1's flat base change, and `ℤ_ℓ → 𝔽_ℓ` is not flat. *Needs:* 5.1; 4.4; 1.5; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5 *presentability*; Mathlib `Module.Flat`.

**Checks.**

- For `Ĥ` a torus with trivial action the invariants are the whole flat coordinate ring.
- For `W = F_n` the statement is 4.4 together with flatness of `O(Ĥⁿ)`.
- The `C₂` example of 2.1 (disconnected acting group) shows that base change to `𝔽₂` can fail without these hypotheses.

### 5.3 The three excursion comparisons

Assemble the supplied SR.6.3 scalar comparisons with the enhancements proved here: at every `ℓ ≠ p` the excursion comparison is a universal homeomorphism and classifies semisimple geometric parameters (2.9, 3.6); after inverting `ℓ` it is a ring isomorphism (2.9); under `ℓ ∤ |π₁(Ĥ)_tors|` it is an integral isomorphism, with higher-cohomology vanishing and base change (5.1, 5.2) (Fargues–Scholze, §§VIII.3.2–VIII.3.3, pp.287–290). The finite-wild pieces are treated separately; the underlying derived colimit of 2.8 stays distinct from its `Ind Perf(BĤ)` version. *Needs:* SmoothRepresentationsOfLocalGroups SR.6.3, *Excursion and cocycle quotient comparison*; 2.9; 3.6; 5.2.

**Checks.**

- Closed geometric points alone cannot give an integral algebra isomorphism.
- For `Ĥ = G_m` all three comparisons are equalities.
- For `Ĥ = PGL_ℓ` the first two hold and the third is not asserted.

### Examples

For `Ĥ = SL₂`, `π₁` is trivial and all three comparisons are isomorphisms at every `ℓ ≠ p`; for `Ĥ = PGL₂` and `ℓ = 2` only the universal homeomorphism and the rational isomorphism are available.

### Dependencies

Layer 2; Layer 3; Layer 4; SmoothRepresentationsOfLocalGroups SR.6.3; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E5.

## Layer 6: representation bundles and module comparison

The universal parameter defines representation bundles before any generation statement. Generation and the module comparison are theorems under the good-prime hypothesis; the spectral action that uses them is outside this roadmap and owned downstream.

### 6.1 Universal representation bundles

For `X=[Z¹(W,Ĥ)/Ĥ]` over a `ℤ_ℓ`-algebra and a finite set `I`, construct from the universal `Ĥ ⋊ Q`-torsor with its `W`-equivariance the exact `Rep(Q^I)`-linear symmetric monoidal functor `Rep((Ĥ ⋊ Q)^I) → Perf(X)^{BW^I}` on finite projective representations (Fargues–Scholze, introduction to Chapter X, p.340).

- Identify the bundle of the trivial representation with `O_X`, and that of a tensor product with the tensor product of the associated bundles.
- Prove coherent fusion along maps of finite sets.
- Construct the exact tensor action on `Perf(X)`, preserving units and composition.
- Prove that pullback along coefficient change carries the bundle of `V` to the bundle of its scalar extension, compatibly with `W`-action, tensor and unit; no invariant-ring base change is asserted.

This construction supplies a categorical Hecke datum of 2.12 before any generation theorem.

*Needs:* 1.8; 0.1; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; EnhancedDerivedSheaves E5 *abstract*.

**Checks.**

- The trivial representation acts as the identity on `Perf(X)`.
- The fibre at a parameter `φ` is `V` with the `W`-action through `φ`.
- The fibre of a tensor product is the tensor product of the two parameter representations, and for `Ĥ = G_m` the bundle of the standard character is the universal line bundle with the universal character as `W`-action.
- For inversion action of `Q = C₂` on `G_m`, the standard weight-one character does not extend to `G_m ⋊ C₂`: conjugation by the involution changes weight `1` to weight `−1`. It therefore supplies no representation bundle by this construction.

### 6.2 Perfect generation on parameter stacks

For a finite-wild `W` and `ℓ ∤ |π₁(Ĥ)_tors|`, prove that `Perf(Z¹(W, Ĥ)/Ĥ)` over `ℤ_ℓ` is generated under cones and retracts by the image of `Perf(BĤ)`, that the same holds over `𝔽̄_ℓ`, and that over a field of characteristic zero no condition on `ℓ` is needed. Over `ℤ_ℓ`: reduce perfect amplitude by surjections from induced bundles; a vector bundle is a retract of an induced bundle after inverting `ℓ`, hence up to a power of `ℓ`; the remaining mod-`ℓ` object is generated by 4.22 (Fargues–Scholze, Theorem VIII.5.1 and the reduction proof, pp.293–294). Generation is a theorem, not the definition of `Perf`. *Needs:* 4.22; 4.5; 6.1; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; EnhancedDerivedSheaves E5 *presentability*; ReductiveGroupsPartII RG2.5.

**Checks.**

- For `W = 1` the category is `Perf(BĤ)`.
- The quotient `Z¹/Ĥ` and the unquotiented `Z¹` are not interchangeable here.
- For `Ĥ = PGL_ℓ` and `W = ℤ` over `𝔽̄_ℓ` the unit skyscraper is not generated (4.8).

### 6.3 Parameter `Ind Perf` module comparison

Under the hypotheses of 6.2, prove that `Ind Perf(Z¹(W, Ĥ)/Ĥ) ≅ Mod_{O(Z¹(W, Ĥ))}(Ind Perf(BĤ))`, compatibly with pullback, tensor products and the representation bundles; over a field of characteristic zero the same holds with no condition on `π₁`. Pullback from `BĤ` and its right adjoint form the affine adjunction; generation makes the right adjoint conservative; Barr–Beck–Lurie identifies the monad with tensoring by the cocycle algebra (Fargues–Scholze, Theorem VIII.5.1 and proof, p.293). Modules are taken in `Ind Perf(BĤ)`, not in the derived category with the equivariance forgotten. *Needs:* 6.2; 5.1; EnhancedDerivedSheaves E5 *presentability*; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18.

**Checks.**

- For `Ĥ = 1` this is the comparison of `Ind Perf(Spec A)` with `A`-modules.
- For `W = 1` it is the tautology `Ind Perf(BĤ) ≅ Mod_{ℤ_ℓ}(Ind Perf(BĤ))`.
- For `Ĥ = PGL_ℓ` over `𝔽̄_ℓ` and `W = ℤ` the comparison is not asserted, since the unit skyscraper of 4.8 is not in the subcategory generated by `Perf(BĤ)`.

### Examples

For `Ĥ = G_m`, `W` tame: `Z¹(W, G_m)/G_m = (G_m × μ_{q−1}) × BG_m`, and the module comparison identifies `Ind Perf` of it with graded modules over `O(G_m × μ_{q−1})`, the grading recording the `G_m`-weight.

### Dependencies

Layer 1; Layer 5; Layer 4; ReductiveGroupsPartII RG2.5; EnhancedDerivedSheaves E1.8 and SchemeAndStackFoundations §2.18; EnhancedDerivedSheaves E5.

## Downstream consumers

- **The geometric spectral action (downstream, owned outside this roadmap)**: the parameter categories, the mapping approximations of 4.19–4.21, generation and the module comparison of Layer 6 are the input to the rational and integral spectral actions; the abstract centre map of 2.15 is the source of its excursion operators.
- **GlobalShtukasAndFunctionFieldLanglands (GS.5)**: the reconstruction and continuity theorems of Layer 3, for global excursion operators.
- **ModularityAndLanglandsExtensions** and the coherent-sheaf programme of Zhu: the complete-intersection parameter schemes, the derived parameter stack, its cotangent complex, the singularity stack and nilpotent singular support (1.5, 1.8–1.11 and 1.16–1.18).
- **MordellLawrenceVenkateshPartII (§2.3)**: the characteristic-zero complete-reducibility criterion of 2.16, for semisimplification in groups with reductive identity component.

## Scope and ownership

This roadmap owns: the relatively discrete condensed coefficient convention for L-parameters; restriction and continuous variants of the supplied crossed cocycles, with prescribed-projection section adapters; finite wild ramification and its normal cutoffs; the geometric-degree normalisation; wild inertial parameters, twisted wild centralizers and wild enhancement groups; the all-depth parameter scheme with its clopen finite-wild pieces; Weil cohomology of condensed coefficients with its Euler characteristic and duality; finiteness of unipotent classes and the Frobenius–tame dimension bound; the complete-intersection refinement and the condensed DHKM comparison of the supplied flat schemes; the derived parameter stack, its classicality, tangent and cotangent complexes; Weil–Deligne parameters and the monodromy comparison; the singularity stack, Hochschild operators and nilpotent singular support of parameter complexes; coarse parameter quotients, the extension of reductive quotient properties to nonintegral affine schemes and invariant principal neighbourhoods; strong reductivity and irreducibility, nonconnected complete reducibility and closed-tuple criteria, semisimple parameters and closed parameter orbits; siftedness of the supplied free-group index category, the derived free-cocycle presentation, the prescribed-projection extension of the supplied excursion algebra to arbitrary discrete groups, its pseudocharacter adapter and its torsion-free continuous characters; categorical Hecke data, excursion data, excursion matrix coefficients and the abstract centre map; the extension of supplied connected pseudocharacters to `Ĥ ⋊ Q` with prescribed projection, generalized reductive reconstruction compatible with the supplied `GL_d` reconstruction, and its local continuity; the group-algebra trace adapter and the characteristic-zero trace comparison; the highest-weight inputs (rational-cohomology comparison, Donkin's criterion, tensor stability, good filtrations of coordinate rings, finite good filtration dimension); the good-filtration t-structure; induced perfect complexes and their bar and tensor criteria; adjoint and twisted free generation; derived unit fibres; fixed groups of solvable groups of order prime to `ℓ`; mapping approximations, free and wild gerbe comparisons; the tame reduction of finite-wild parameter categories; separable centralizers, étale descent to quotients and formal slices; integral Chevalley restriction for Levi groups; the integral excursion comparison in `Ind Perf(BĤ)`; universal representation bundles; and perfect generation and the module comparison on parameter stacks.

It leaves to other roadmaps:

- **ReductiveGroupsPartII.** RG2.5 owns the integral pinned dual group `Ĝ` with its pinning-preserving Galois action, the L-group `Ĝ ⋊ W_F` and its functoriality, and its standard parabolic and Levi subgroups. RG2.2.3 owns the fixed points of a finite group of invertible order acting on a connected reductive group (*finite-group-fixed-points-reductive*: smooth, with connected reductive identity component).
- **SmoothRepresentationsOfLocalGroups SR.6.1–SR.6.3.** SR.6.1 owns crossed cocycles, gauge and sections, finite-wild discretization, the integral cocycle scheme and its ℓ-adic extension; SR.6.2 owns the fixed-depth wild strata; SR.6.3 owns the finite-wild excursion algebra, its coefficient functions and its scalar comparison with cocycle invariants, including the good-prime integral isomorphism. Layer 0–Layer 2 extend these interfaces, and Layer 5 owns the stronger comparison in `Ind Perf(BĤ)` and its compatibility with the supplied scalar map.
- **IntegralHeckeAndGaloisDeterminants, Layer 0 and §§1.2, 1.7.** Supplies determinant laws, trace pseudocharacters, the rational trace–determinant bijection, connected pseudocharacters, their universal rings, the general untwisted invariant-word colimit, the `GL_d` determinant comparison and semisimple reconstruction. Layer 3 owns the nonconnected, prescribed-projection and Weil-continuity extensions and the group-algebra/excursion adapters.
- **ArithmeticGaloisRepresentations §1.11.** *Reductive quotients over fields and DVRs* supplies the connected-reductive quotient package for integral affine varieties over fields and integral affine flat schemes of finite type over excellent DVRs. *Complete reducibility and closed tuples* supplies connected-reductive complete reducibility, its absolute form, conjugacy invariance, the `GL(V)` semisimplicity comparison, the closed-tuple criterion and Levi semisimplification. 2.2–2.4 consume these interfaces and own their additional quotient, strong-reductivity, irreducibility and nonconnected assertions.
- **The geometric spectral action** is outside this roadmap and owned downstream: the rational and integral universal spectral actions on Hecke categories, their categorical colimit universal properties and their applications (Fargues–Scholze Chapter X). They consume the parameter categories, mapping approximations and generation theorems built here; nothing here imports the spectral action. **GlobalShtukasAndFunctionFieldLanglands, GS.5**, owns global excursion operators.
- Topological foundations: **ClassFieldTheory, layer 9** owns the local Weil group, its arithmetic degree, its dense inclusion in the absolute Galois group and its open profinite inertia; wild inertia, its cofinal open normal subgroups and the tame quotient with `Frob τ Frob⁻¹ = τ^q` are **LocalFieldsRamification, layer 4**; the quasi-unipotence and nilpotent logarithm/exponential inputs used for parameter families are 1.14. Pinned Chevalley–Demazure group schemes over `ℤ` are **ReductiveGroups, layer 9**.
- **ReductiveGroups §10B** supplies the induced and Weyl modules, their dominance/nonvanishing theorem and arbitrary-field base change, with induction from the lower Borel. **ReductiveGroups layer 5P** supplies the characteristic-zero polynomial logarithm and unipotent subgroup comparison; **NilpotentOrbits N1 and N5.0–N5.2** supply the complex zero-fibre scheme and polynomial nilpotent/unipotent comparison. **ReductiveGroups §11C** supplies the complex adjoint quotient, and **FormalConnectionsOpers F4.3, finite Chevalley restriction and rational descent**, supplies its extension to split characteristic-zero fields. 1.12 owns the positive-characteristic Lie-invariant extension and the coadjoint zero-fibre comparison used here.
- **SchubertGeometry S3.2 and S5.5–S5.6** supply the induced-module/section comparison and dominant flag-line-bundle vanishing over fields. 4.1 owns their rational-group-cohomology applications.
- Derived and categorical foundations: stable monoidal ∞-categories, idempotent completion, compact objects, Ind-completion, presentable categories, module categories with base change, Barr–Beck–Lurie monadicity, sifted colimits and animated commutative rings are **EnhancedDerivedSheaves, E5** (its parts *abstract*, *presentability* and *animation*); coherent functor categories and left Kan extension are **E0 and E3**. Effective fpqc descent, algebraic quotient stacks and their smooth charts are **SchemeAndStackFoundations, layer 1**; finite normalization over excellent bases is **SchemeAndStackFoundations, §§0.20–0.21 and 0.30**; Zariski's main theorem is Mathlib's `AlgebraicGeometry.Scheme.Hom.exists_isIso_morphismRestrict_toNormalization`; formal completions and deformation functors are **SchemeAndStackFoundations, §§4.1–4.8**. The intermediate integral-closure criterion for étaleness is 4.24. Perfect complexes on schemes with pullback, tensor, duals and closure under cones and retracts are **EnhancedDerivedSheaves, E1.8**, with SchemeAndStackFoundations §2.18. The full cotangent complex of animated rings and its base change are **DerivedModuleAlgebra, §§0.4, 0.8–0.10**. Regular sequences, the dimension and flatness criterion for complete intersections are **DeformationAndDerivedPatchingAlgebra, §§3.2–3.4**. Hochschild cochains and their associative-deformation interpretation are **DGAInfinity, layer 8**; the cotangent-to-Hochschild map and its action on `Ext` are 1.17. Sheaf tensor, duals, finite locally free bundles and relative `Spec` are **AlgebraicVectorBundles, L0–L2**; they do not by themselves give the stable quotient-stack categories of E5.

The roadmap does not construct the stack `Bun_G`, the geometric Hecke action or the Bernstein centre; it does not prove a wild local Langlands correspondence. The Kurinczuk–Skodlerack–Stevens wild enhancements in 0.5–0.9 are defined in their complex classical-group setting, and no bijection with endo-parameters is asserted.

## Exact supplier contracts

### From Mathlib

- `SemidirectProduct`, `SemidirectProduct.inl`, `SemidirectProduct.inr`, `SemidirectProduct.rightHom`, `MulAut.conj`: the L-group in its algebraic form and the section form of parameters.
- `MonoidHom`, `Subgroup`, `Subgroup.Normal`, `Subgroup.center`, `FreeGroup`, `FreeGroup.lift`, `PresentedGroup`: the group constructions, free tuples and finite presentations.
- `zpowersHom`, `Multiplicative`, `Units`: the degree map in multiplicative form and the Tate character.
- `Matrix`, `Matrix.GeneralLinearGroup`, `IsNilpotent`, `LinearMap.trace`, `LinearMap.trace_one`: the `GL_n` prototype of Weil–Deligne parameters and trace functions over commutative rings. Over fields the trace function and its identity value are `Representation.character` and `Representation.char_one` (module `Mathlib.RepresentationTheory.Character`); use these declarations directly.
- `IsNilpotent.exp`, `IsNilpotent.exp_eq_sum`, `IsNilpotent.map_exp` (Mathlib/RingTheory/Nilpotent/Exp.lean): the polynomial exponential on nilpotent elements of rational algebras, its finite-sum formula and ring-homomorphism naturality. Scalar extension and conjugation are specializations; logarithms and the parameter-scheme comparison are 1.14.
- `AlgHom.equalizer`, `AlgHom.mem_equalizer`, `AlgHom.equalizer_same`, `Subalgebra.inclusion`, `AlgHom.codRestrict`, `Algebra.TensorProduct.includeRight`, `Subalgebra`, `AlgebraicGeometry.Spec`, `CommRingCat`: coaction invariants are exactly `AlgHom.equalizer δ Algebra.TensorProduct.includeRight`, with membership, the trivial-coaction identity, the injective subtype inclusion and factorization of equalizing algebra maps supplied by these declarations; coarse quotients use their `Spec`. `AlgHom.tensorEqualizer` and `AlgHom.tensorEqualizerEquiv` (Mathlib/RingTheory/Flat/Equalizer.lean) supply the tensor comparison and its equivalence under the explicit `Module.Flat` hypothesis. 2.1 identifies the tensor equalizer of the coaction and `Algebra.TensorProduct.includeRight` with invariants of the base-changed group action, using tensor associativity.
- `MonoidAlgebra`, `MonoidAlgebra.of`, `Finsupp.linearCombination`, `Equiv.Perm.cycleFactorsFinset`: the group-algebra trace adapter.
- `Representation`, `Representation.tprod`, `Module.Dual`, `TensorProduct.dualDistrib`, `Module.Finite`, `Module.Projective`: ordinary excursion data and their coefficients.
- `Condensed`, `CondensedMod`: the condensed ambient categories; `groupCohomology` is abstract group cohomology and is not the Weil cohomology of 1.3.
- `AlgebraicGeometry.Scheme.Hom.normalization`, `AlgebraicGeometry.Scheme.Hom.fromNormalization`, `AlgebraicGeometry.Scheme.Hom.exists_isIso_morphismRestrict_toNormalization`: relative normalization and Zariski's main theorem (module `Mathlib.AlgebraicGeometry.ZariskisMainTheorem`).
- `RingTheory.Sequence.IsRegular`, `Algebra.Extension.H1Cotangent` (the naive degree-one cotangent module, not the full cotangent complex), `PrimeSpectrum.isHomeomorph_comap`.
- `CategoryTheory.Triangulated.TStructure`, `CategoryTheory.Idempotents.Karoubi`, `CategoryTheory.MonoidalCategory`, `CategoryTheory.Functor.Monoidal`, `CategoryTheory.CatCenter`: the homotopy-category shadows of the enhanced constructions.
- `RootPairing`, `RootPairing.flip`, `CoxeterSystem`: root data, the dual root datum and Weyl groups for the very-good-prime table and Chevalley restriction.

### From Tau Ceti

- `TauCeti.HopfAlgebra.pointsFunctor` and `TauCeti.AlgHom.mapValue` (modules `TauCeti.Algebra.AlgebraicGroup.PointsFunctor`, `TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints`): points of an affine group scheme on coefficient algebras, used to evaluate coordinate algebras on parameters.
- `TauCeti.SpecialLinear.coordinateHopfAlgebra` and `TauCeti.SpecialLinear.pointsMulEquiv` (module `TauCeti.Algebra.AlgebraicGroup.SpecialLinear.Basic`): the `SL₂` coordinate ring used in the closed-orbit checks.
- `TauCeti.fixedSubgroup` (module `TauCeti.GroupTheory.FixedSubgroup`): fixed points of an endomorphism of an abstract group, for the point-group checks in 4.13.
- `TauCeti.ContinuousCohomology.continuousCohomologyFunctor` (module `TauCeti.RepresentationTheory.Homological.ContCohomology.Functoriality`): continuous cohomology with abelian coefficients, the ordinary shadow of 1.3.

### From TauCetiRoadmap.ReductiveGroupsPartII and TauCetiRoadmap.ReductiveGroups

RG2.5 for the pinned integral dual group, its finite pinning-preserving action, the L-group and its standard parabolic and Levi subgroups; RG2.2.3 *finite-group-fixed-points-reductive* for smoothness and reductivity of the identity component of fixed points of a finite group of invertible order. ReductiveGroups layer 9 for pinned Chevalley–Demazure group schemes over `ℤ`, their coordinate Hopf algebras and Borel and torus subgroups; layers 6 and 7 for reductivity, parabolics, Levi subgroups and maximal tori over a field. 2.16 also uses layer 6's characteristic-zero criterion that an affine group of finite type is linearly reductive exactly when its identity component is reductive.

### From TauCetiRoadmap.ReductiveGroups, FormalConnectionsOpers and NilpotentOrbits

ReductiveGroups layer 5P supplies the polynomial logarithm, inverse identities and naturality on characteristic-zero unipotent groups. NilpotentOrbits N1 and N5.0–N5.2 supply the complex adjoint zero-fibre scheme, its reducedness and the polynomial comparison with the fixed unipotent scheme; its matrix polynomial maps are over rational algebras. 1.14 owns their descent and base change to the parameter families over `ℚ_ℓ`. ReductiveGroups §10B supplies induction from the lower Borel, the modules `∇(λ)` and `Δ(λ)`, vanishing outside the dominant cone and arbitrary-field base change. The convention is `f(gb)=λ(b)⁻¹f(g)` and `(a·f)(g)=f(a⁻¹g)`; 4.1 transports it to SchubertGeometry S3.2 and retains its rational-cohomology applications. ReductiveGroups §11C supplies the complex group-invariant adjoint quotient; FormalConnectionsOpers F4.3, finite Chevalley restriction and rational descent, supplies homogeneous restriction and its base change from `ℚ` to every split characteristic-zero field. 1.12 uses these maps in characteristic zero and supplies the positive-characteristic and coadjoint extensions with their stated hypotheses.

### From TauCetiRoadmap.SmoothRepresentationsOfLocalGroups SR.6

| Consumer | Supplier target | Contract |
| --- | --- | --- |
| 0.1–0.4 | SR.6.1, *Crossed cocycles and gauge action*, *Finite-wild Weil discretization*, *ℓ-adic cocycle extension and changes of discretization* | The cocycle carrier, gauge/section and coefficient laws, the finitely presented finite-wild dense model, and unique coefficient-natural ℓ-adic extension and comparison of choices |
| 1.1, 1.5, 1.6 | SR.6.1, *One integral finite-wild cocycle scheme* | One affine scheme over `ℤ[1/p]` with its universal cocycle, natural point equivalence, gauge coaction and base changes; for the actual finite-wild quotient, flatness and relative fibre dimension `dim Ĥ`; relation ideals retain nilpotents |
| 1.2 | SR.6.2, *Finite wild strata and reductive centralizers* | At fixed wild cutoff, the smooth orbit/centralizer decomposition after integral-closure base change; this is distinct from the all-depth union |
| 2.7, 2.9–2.10, 2.13–2.14 | SR.6.3, *Finite-wild excursion algebra* | The free-word invariant cocone, colimit and evaluation on the supplied cocycle scheme, with coefficient functions and word/tensor relations |
| 2.9, 5.1–5.3 | SR.6.3, *Excursion and cocycle quotient comparison* | For finite-wild `W`, `Exc(W, Ĥ) → O(Z¹(W, Ĥ))^Ĥ` is a universal homeomorphism, with nilpotent ℓ-power-torsion kernel, and an isomorphism after inverting `ℓ`; integrally an isomorphism when `ℓ ∤ |π₁(Ĥ)_tors|` |

All finite-wild specializations use these same scheme and excursion carriers. Comparisons fix every universal cocycle evaluation and every free-word invariant generator. Layer 5's enhanced comparison exports exactly the supplied scalar map under invariants; its inverse is the supplied inverse by uniqueness. No dependency from SR.6 to Layer 5 is needed.

### From TauCetiRoadmap.IntegralHeckeAndGaloisDeterminants

| Consumer | Supplier target | Contract |
| --- | --- | --- |
| 3.1, 3.7–3.8 | §0.2, *Determinants (Chenevier)*, *Characteristic polynomial and trace of a determinant*, *Pseudocharacters*; §0.5, *Over ℚ-algebras determinants are pseudocharacters*; §0.6, *Determinant of a finite projective representation* | Multiplicative homogeneous laws in degree `d ≥ 0`, linear traces and the signed cycle identity, coefficient change, representation determinants, and the trace–determinant bijection over `ℚ`-algebras |
| 2.7, 2.9–2.10, 3.2 | §0.7, *Connected reductive pseudocharacter*, *General invariant-word colimit*, *Universal reductive pseudocharacter ring*, *Untwisted excursion comparison* | The free-group index, all-word cocone, connected evaluation families and their representing ring; the trivial-action finite-wild specialization agrees with SR.6.3 on every structure map |
| 3.3, 3.8 | §0.7, *Determinants and GLn excursion pseudocharacters*; §1.2, *Semisimple reconstruction of field determinants*; §1.7, *GL pseudocharacter reconstruction* | For `d ≥ 1`, the determinant/invariant-family comparison over every commutative ring and unique semisimple `GL_d` reconstruction over algebraically closed fields, with no factorial hypothesis |

For connected `G`, 3.2 uses these evaluation families and their universal ring. For generalized reductive `G`, it extends them using `G⁰`-invariants, rather than whole-`G` invariants. 3.3 owns generalized reductive reconstruction; on `GL_d` its output is identified by uniqueness with the supplied reconstruction, preserving all characteristic coefficients. The rank-zero trace/determinant conventions are supplied by Layer 0; the rank-zero representation is unique.

### From TauCetiRoadmap.ArithmeticGaloisRepresentations §1.11

| Consumer | Supplier target in ArithmeticGaloisRepresentations §1.11 | Contract |
| --- | --- | --- |
| 2.2 | *Reductive quotients over fields and DVRs* | For connected reductive `G`, the integral affine field case and the integral affine flat finite-type excellent-DVR case: finite generation, the affine universal property, normality, closed-orbit fibres, separation of invariant closed subsets and flat base change |
| 2.3 | *Complete reducibility and closed tuples* | `IsGCompletelyReducible`, `IsAbsolutelyGCompletelyReducible`, their conjugacy invariance and the `GL(V)` semisimplicity comparison, for connected reductive groups over fields |
| 2.4 | *Complete reducibility and closed tuples* | Over algebraically closed fields in every characteristic, the connected closed-tuple criterion and minimal-parabolic/Levi semisimplification, including independence up to conjugacy and the cocharacter-limit description |

2.16 also cites §1.17, *Reductive identity components*: for connected reductive `G` over an algebraically closed field of any characteristic, a `G`-completely reducible closed subgroup has reductive identity component.

### From TauCetiRoadmap.ClassFieldTheory, TauCetiRoadmap.LocalFieldsRamification and TauCetiRoadmap.DGAInfinity

ClassFieldTheory layer 9: the topological Weil group `W_E`, its arithmetic degree and its open profinite inertia. LocalFieldsRamification layer 4: wild inertia `P_E` as a pro-`p` normal subgroup with cofinal open `W_E`-normal subgroups, the tame quotient and `Fr τ Fr⁻¹ = τ^q`. DGAInfinity layers 5 and 8: derived bimodules and Hochschild cochains with cofibrant replacements, cup products and associative square-zero deformation classes. 1.17 constructs their action on module self-Ext and the map from commutative cotangent classes; neither comparison is assumed from DGAInfinity.

### From TauCetiRoadmap.EnhancedDerivedSheaves, SchemeAndStackFoundations, DerivedModuleAlgebra, DeformationAndDerivedPatchingAlgebra, AlgebraicVectorBundles

EnhancedDerivedSheaves E0 and E3 supply coherent functor categories, limits, colimits and left Kan extension. E5 supplies *abstract* stable monoidal categories, exact functors, idempotent completion, module objects and Barr–Beck–Lurie; *presentability* compact objects, Ind-completion and tensor product/module base change; and *animation* sifted colimits and animated commutative rings. E5:descent supplies module descent for descendable algebra maps, including its stated countably presented faithfully flat and finite-self-injective-dimension cases; those hypotheses must be verified when using it. 1.7 supplies arbitrary faithfully flat module descent for animated rings. Its finite-group action interface does not by itself construct `BW`-mapping stacks. SchemeAndStackFoundations layer 1 supplies ordinary quotient stacks and quasi-coherent descent, and SchemeAndStackFoundations §§0.20–0.21 and 0.30 supply finite normalization over excellent bases and normal schemes; §§4.1–4.8 supply formal completion and étale deformation lifting. EnhancedDerivedSheaves E1.8 supplies `PerfectDerived` and the enhanced affine comparison on schemes, using SchemeAndStackFoundations §2.18 `DQCoh.affineEquiv`, derived pullback, tensor and perfect duals; neither supplies the parameter quotient-stack enhancement. DerivedModuleAlgebra §§0.4, 0.8–0.10 supplies the full cotangent complex with transitivity, its simplicial-ring model and derived base change; EnhancedDerivedSheaves E5:cotangent-export identifies this with the animated cotangent object. DeformationAndDerivedPatchingAlgebra §§3.2–3.4 supplies regular sequences and complete-intersection dimension theory. 1.14 supplies quasi-unipotence and nilpotent logarithm/exponential for the parameter families; AlgebraicVectorBundles L0–L2 supplies ordinary bundles and pullback on schemes. 1.8 constructs the animated parameter mapping functor and quotient-stack `QCoh`/`Perf` from these inputs; 4.24 owns the intermediate integral-closure stabilizer criterion needed for quotient étaleness.

## References

Page numbers refer to the printed pagination of the linked versions.

- Laurent Fargues and Peter Scholze, [Geometrization of the local Langlands correspondence](https://people.mpim-bonn.mpg.de/scholze/Geometrization.pdf), author-hosted version, Chapters VIII and X.
- Vincent Lafforgue, [Chtoucas pour les groupes réductifs et paramétrisation de Langlands globale](https://arxiv.org/pdf/1209.5352v10), §§10–11.
- Gebhard Böckle, Michael Harris, Chandrashekhar Khare and Jack A. Thorne, [Ĝ-local systems on smooth projective curves are potentially automorphic](https://archive.intlpress.com/site/pub/files/_fulltext/journals/acta/2019/0223/0001/ACTA-2019-0223-0001-a001.pdf), Acta Math. 223 (2019), §§3–4 and §8.
- Xinwen Zhu, [Coherent sheaves on the stack of Langlands parameters](https://arxiv.org/pdf/2008.02998v3), §3.1 (revised version; its Lemma 3.10 is Lemma 3.1.8 of the version cited by Fargues–Scholze).
- Jean-François Dat, David Helm, Robert Kurinczuk and Gilbert Moss, [Moduli of Langlands parameters](https://arxiv.org/pdf/2009.06708v3), §1 and §4.1. Uses arithmetic Frobenius.
- Robert Kurinczuk, Daniel Skodlerack and Shaun Stevens, [Endo-parameters for p-adic classical groups](https://arxiv.org/pdf/1611.02667v3), §§1.20–1.21.
- Julian Quast, [Deformations of G-valued pseudocharacters](https://www.julianquast.de/files/Deformations_of_G-valued_Pseudocharacters.pdf), §§2–3.
- Antoine Touzé and Wilberd van der Kallen, [Bifunctor cohomology and cohomological finite generation for reductive groups](https://arxiv.org/pdf/0809.1014v3), Duke Math. J. 151 (2010), Theorem 1.5.
- Jacob Lurie, [Spectral Algebraic Geometry](https://www.math.ias.edu/~lurie/papers/SAG-rootfile.pdf), Theorem D.6.3.1 and Corollaries D.6.3.3–D.6.3.4.
- Gaëtan Chenevier, [The p-adic analytic space of pseudocharacters of a profinite group and pseudorepresentations over arbitrary rings](https://arxiv.org/pdf/0809.0415v2), §1, especially Proposition 1.27.
- J. C. Jantzen, *Representations of Algebraic Groups*, 2nd edition, Mathematical Surveys and Monographs 107, AMS, 2003, Part I, §10.4, and Part II, Chapters 2 and 4.
- G. Lusztig, *On the finiteness of the number of unipotent classes*, Invent. Math. 34 (1976), 201–213; J. Fulman and R. Guralnick, [Bounds on the number and sizes of conjugacy classes in finite Chevalley groups with applications to derangements](https://dornsife.usc.edu/jason-fulman/wp-content/uploads/sites/224/2023/06/bounded.pdf), Trans. Amer. Math. Soc. 364 (2012), Corollary 2.6, pp.3028–3029. The connected finiteness input is used through Fargues–Scholze, proof of Lemma VIII.1.4, p.281.
- W. J. Haboush, *Reductive groups are geometrically reductive*, Ann. of Math. 102 (1975); R. W. Richardson, *Conjugacy classes of n-tuples in Lie algebras and algebraic groups*, Duke Math. J. 57 (1988); M. Bate, B. Martin and G. Röhrle, *A geometric approach to complete reducibility*, Invent. Math. 161 (2005); as stated and used in Böckle–Harris–Khare–Thorne §3 and Fargues–Scholze §VIII.3.
- Brian Lawrence and Will Sawin, *The Shafarevich conjecture for hypersurfaces in abelian varieties*, arXiv:2004.09046v5 (2025); published in Annals of Mathematics 202 (2025). Locators use the preprint's pages and numbering. <https://arxiv.org/abs/2004.09046>
