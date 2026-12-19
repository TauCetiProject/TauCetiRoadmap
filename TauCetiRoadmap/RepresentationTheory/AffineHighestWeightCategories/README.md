# Roadmap: Affine highest weight categories and affine quasihereditary algebras

**Summary.** Prove Kleshchev’s equivalence between affine heredity chains in a left Noetherian Laurentian algebra `H` and affine highest weight structures on its finitely generated graded left modules. Establish the more general stratified forms for a finite set of simple orbits. Reconstruct the algebra from a directed family of objects, with a separate test for left Noetherianity. Compute the homological dimension bound and the least order supporting a fixed family of standards. Derive graded reciprocity for a balanced anti-involution. With polynomial weight algebras and module finiteness over a connected nonnegatively graded central subalgebra, classify indecomposable tiltings and prove Fujita’s equivalence criterion for graded exact functors matching standards and proper costandards.

The finiteness of the label set is compatible with infinite-length projectives. For `𝕜[t]` the sole standard is free of rank one, the proper standard is `𝕜`, and the powers of `t` give a separated infinite filtration by shifted proper costandards. This example distinguishes the two flag conditions needed for tilting.

Tau Ceti supplies graded modules, internal shifts, graded Hom decomposition and balanced tensor products. **StratifiedAlgebras** supplies finite flags and the order construction. Layers 0–2 give graded realization, the chain criterion and standardization of a family. Layers 3–5 give truncation, dimension estimates, reciprocity and essential orders. Layer 6 treats tiltings and Layer 7 tests the hypotheses on examples.

## Conventions

- Work over any field `𝕜`. Algebras are unital and ℤ-graded. Use graded left modules, degree-zero morphisms, graded submodules and ideals, degree-zero idempotents and the graded Jacobson radical. Write `H-gmod` for the finitely generated category and `H-GrMod` for all graded modules.
- Use `(qᵃM)_d = M_{d−a}`. Write `hom` and `ext` for degree-zero morphisms and extensions. Set `Hom(M,N)_a = hom(qᵃM,N)` and `Extⁱ(M,N)_a = extⁱ(qᵃM,N)`. Capitalized spaces are direct sums over all degrees. Use total `End` for weight algebras and degree-zero `end` for indecomposability. All projective dimensions, global dimensions and flatness tests use graded modules. Where an ordinary module result is invoked, establish the grading comparison.
- Choose one simple `L(π)` per shift orbit and its graded projective cover `P(π)`. Keep these choices fixed in every quotient where the label survives. All label sets `Π` are finite. A surjection `ρ : Π ↠ Ξ` to a finite poset specifies the strata. Write `π < σ` when `ρ(π) < ρ(σ)`. Use `Π_{≤ξ}` and `Π_{<ξ}` for the corresponding sets of labels.
- In the general stratified results of [K, §§5–7] assume `End(L(π)) = 𝕜` via scalars. For the singleton highest weight conditions, begin without this assumption and deduce it from connectedness in §1.4. The ambient theory in Layer 0 allows division endomorphism rings.
- A flag is finite unless described as a separated descending filtration. All factors may be shifted. In descending filtrations allow zero factors and a stationary zero tail. A saturated set of labels is the inverse image of a lower ideal of `Ξ`.

## Layer 0: Laurentian algebras and graded realization

### 0.1 Graded finiteness and total Hom

A graded space is Laurentian (`LaurentianPieces` for an algebra) if its pieces are finite dimensional and vanish in all sufficiently negative degrees. Let `H` be Laurentian and left Noetherian. Prove that the ascending chain condition on graded left ideals suffices by taking highest homogeneous parts and reducing the degree using the lower bound. Prove that `H-gmod` is abelian, that its objects are Laurentian and that they admit finite graded presentations. Obtain separated descending filtrations with finite-length quotients by taking the submodule generated in degrees at least `n` and bounding how far multiplication can lower degrees.

For a finitely generated source identify total Hom with ordinary module maps. Compose `f : qᵃM → N` and `g : qᵇN → U` as `g ∘ qᵇf`. Prove compatibility with the decomposition, units and associativity, including the coherence of shifts. Construct total graded endomorphism algebras and their opposite right actions. [K, §§2.1–2.2.]

*Needs:* Tau Ceti graded module categories, internal shifts and graded Hom decomposition; Mathlib graded algebras, abelian categories and finite generation.

### 0.2 Simple orbits and projective covers

Deduce graded semiperfectness from finite dimensionality of `H₀`. Prove that simples are finite dimensional, that they are uniquely indexed by pairs `(a,π)` with representative `qᵃL(π)`, and that the shift has no nonzero period on a simple. Construct covers and decompose the regular module into a finite sum of shifts of the `P(π)`, with each orbit represented. Prove graded Nakayama and construct resolutions by finite sums of shifted covers. [K, Lemmas 2.2 and 2.6–2.7.] The predicate `SimpleLabels` records exhaustion, simplicity and uniqueness of the label and shift.

*Needs:* §0.1; Tau Ceti graded projectives and exhaustive graded simple families; Mathlib finite-dimensional algebras and idempotents.

### 0.3 Noetherian Laurentian categories

Use a graded `𝕜`-linear abelian category with a shift autoequivalence and the simple indexing of §0.2. Require each object `V` to be Noetherian with a sequence `V = V₀ ⊇ V₁ ⊇ ⋯` of zero intersection and finite-length quotients `V/Vᵢ`. Require projective covers of the simple representatives and Laurentian `Hom(P(π),P(σ))`. Verify these axioms for `H-gmod`.

Define support (`OnSupport`) by `π ∈ supp V` exactly when `Hom(P(π),V) ≠ 0`. Identify this with occurrence as a simple subquotient up to shift, prove additivity of support by union in short exact sequences and detect zero objects. For a separated descending sequence prove eventual vanishing of maps from any fixed shifted cover to the tail. Express separation by the condition that a morphism factoring through every stage is zero. This avoids presupposing infinite limits in the finitely generated category. Produce finite presentations by shifts of `P = ⨁_π P(π)`. Prove that `End(P)ᵒᵖ` is left Noetherian Laurentian and that `Hom(P,−)` is a graded equivalence onto its finitely generated graded left modules. [K, §3.1, Theorem 3.9.]

*Needs:* §§0.1–0.2; Mathlib abelian categories, projective generators and equivalences.

## Layer 1: Standards and stratifications

### 1.1 Traces and proper quotients

For `Σ ⊆ Π` let `O^Σ M` (`excludedTrace` on underlying modules) be the sum of the images of all maps `qᵃP(σ) → M` with `σ ∉ Σ`. The check `excludedTrace_le_iff` tests containment of all shifted images. Prove that `Q_Σ M = M/O^Σ M` is the largest quotient supported on `Σ` and that supported objects form a Serre subcategory `𝒞(Σ)`. In the module realization show that `O^Σ H` is two-sided and `O^Σ M = (O^Σ H)M`. Identify the quotient algebra’s module category with `𝒞(Σ)`. Prove that surviving projective covers are `Q_Σ P(π)` and that nested truncations compose.

For `ξ = ρ(π)` define

- `K(π) = O^{≤ξ} P(π)` and `Δ(π) = P(π)/K(π)`,
- `Δ̄(π) = P(π)/O^{<ξ}(rad P(π))`.

Prove that both have head `L(π)`, that `Δ(π)` is its projective cover in `𝒞(Π_{≤ξ})`, and that the radical of `Δ̄(π)` is supported strictly below `ξ`. Keep the radical inside the trace formula for the proper standard. [K, §§3.2 and 4.1.]

*Needs:* §§0.2–0.3; StratifiedAlgebras Layer 0; Mathlib graded submodules, quotients and Serre subcategories.

### 1.2 The kernel axiom and reordering

Require each `K(π)` to have a flag by shifts of `Δ(σ)` with `π < σ`. In `StandardPresentations` the kernel of the quotient map has a finite flag (`hasFiniteFlag`) with factors satisfying `HigherShiftedStandard`. The flag uses the S0.3 convention on native filtrations. Prove that this agrees with the separated descending formulation of [K, Definition 5.1, Lemmas 5.10 and 5.12]. First show that nonzero total `Ext¹(Δ(π),X)` forces some `σ > π` in `supp X`. In each finite prefix of a separated standard filtration move the factors of a minimal stratum to the quotient end. Within that stratum all extensions split. Bound the number of such factors uniformly by the sum of the finite dimensions of total Hom from the original module to the corresponding simples. Induct on the remaining strata.

For finite flags deduce that adjacent factors can be exchanged whenever the intervening extension splits. Gather the factors in a maximal stratum into a submodule. Prove that it is the trace from that stratum and a direct sum of shifted standards, with quotient flagged by the remaining factors. Apply this to the covers and the regular module. [K, §§5.3–5.4.]

*Needs:* §1.1; StratifiedAlgebras Layer 0; Mathlib Ext and finite partial orders.

### 1.3 Stratum algebras and standardization

Put `Δ_ξ = ⨁_{ρ(π)=ξ} Δ(π)` and `B_ξ = End(Δ_ξ)ᵒᵖ`. Use one copy of each representative, with the normalization fixed in the conventions. Regrading the individual summands can change the graded endomorphism algebra. Identify the Serre quotient `𝒞(Π_{≤ξ})/𝒞(Π_{<ξ})` with `B_ξ-gmod`. Construct its projection `R_ξ = Hom(Δ_ξ,−)` and the left adjoint `E_ξ = Δ_ξ ⊗_{B_ξ} −` in the module model. Prove the projection is exact, the adjunction unit is invertible and `E_ξ` carries the stratum projectives and simples to the corresponding standards and proper standards. This left adjoint is weak standardization. It is standardization when exact. [K, §4.2.]

Fix a class `𝔅` of left Noetherian Laurentian graded algebras invariant under graded isomorphism. A **𝔅-stratification** satisfies the kernel axiom and `B_ξ ∈ 𝔅` for every `ξ`. The extra conditions of [K, Definition 5.1 and Remark 5.3] are as follows.

- **Standardly stratified.** Require weak standardization and finite generation of all `Hom(P(σ),Δ_ξ)` as right `B_ξ`-modules by postcomposition.
- **Properly stratified.** Require this finite generation and exact standardization.

Prove that weak standardization exists for the finite label set. Using the regular module, translate finite generation to finite generation of `Δ_ξ` over `B_ξ` on the right. Translate exactness to right flatness by testing on finite graded presentations over the left Noetherian `B_ξ`. A stratum with several labels has several orthogonal nonzero degree-zero idempotents in `B_ξ`.

*Needs:* §§1.1–1.2; Tau Ceti balanced tensor products; Mathlib Serre quotient localizations, adjunctions and flatness.

### 1.4 Affine and polynomial highest weights

Take singleton strata and a class `𝔅` of connected algebras, with `B_{<0}=0` and `B₀=𝕜`. A weak `𝔅`-highest weight structure requires `𝔅`-stratification and the finite generation of §1.3. A `𝔅`-highest weight structure requires the right Hom modules there to be graded free of finite rank. Allow different shifts of the free generators. Prove equivalence with right freeness of `Δ(π)` over `B_π = End(Δ(π))ᵒᵖ`, using graded Nakayama for finite graded projectives. Identify the weak and full highest weight conditions with standard and proper stratification respectively. For the flat-to-free step lift a homogeneous basis modulo the positive ideal. Flatness makes the kernel of the resulting free cover vanish modulo that ideal, and boundedness below forces the kernel to vanish. [K, Definition 5.2 and Proposition 5.5.]

For **affine** highest weight take nonzero homogeneous quotients of polynomial algebras with finitely many positive-degree variables. Equivalently the weight algebras are connected, commutative and of finite type. For a nonzero graded commutative algebra, `AffineWeightPieces` records the degree and finite-type conditions. For **polynomial** highest weight require polynomial algebras themselves. Neither condition requires `H` to be connected or commutative.

Deduce `End(L(π)) ≅ 𝕜` from the connected weight algebra by lifting endomorphisms of the head in the truncated category. In the weak case prove `Δ̄(π) ≅ Δ(π)/Δ(π)(B_π)_{>0}` and finite length of `Δ̄(π)`. In the free case identify the layers of the positive-ideal power filtration with graded sums of shifts of `Δ̄(π)` by tensoring over `B_π`. [K, Propositions 5.6–5.7.]

*Needs:* §1.3; Mathlib positively graded polynomial algebras, finite projectives and Nakayama’s lemma.

## Layer 2: Stratifying chains and affine quasiheredity

### 2.1 Stratifying ideals in successive quotients

Work in the current graded quotient `A` of `H`. For a nonzero graded two-sided ideal `J` test

1. `Hom_A(J,A/J) = 0` in every degree,
2. as a left module `J` is a finite sum of shifts of covers from a nonempty block `X`, every label of `X` occurring,
3. for `P_X = ⨁_{π∈X} P(π)` the algebra `B_X = End_A(P_X)ᵒᵖ` belongs to `𝔅`.

These are the `𝔅`-stratifying conditions. `StratifyingLeftTests` records (1) and (2) for the ideal and quotient in this step. Use the simple representatives of `H` that survive in `A` and their covers in `A`. This choice matters for a block with several labels. For a standardly stratifying step require also that `P_X` be finitely generated over `B_X` on the right. For a properly stratifying step require finite generation and right flatness. Multiplicities in `J` enter only the decomposition in (2). Prove that a projective ideal satisfies (1) exactly when `J²=J`, equivalently `J=AeA` for a degree-zero idempotent `e`. Identify the labels killed by passage to `A/J` with `X`. [K, Definition 6.1 and Lemmas 2.8 and 6.5.]

*Needs:* §§0.2, 1.1, 1.3; Mathlib homogeneous ideals and graded quotients; Tau Ceti idempotent corners.

### 2.2 Heredity ideals and primitive corners

For a connected class and a singleton block `X={π}`, a weak heredity step is a standardly stratifying step. `HeredityLeftTests` specializes §2.1(1)–(2) to shifts of one cover. A heredity step is a properly stratifying step. Prove that its right condition is graded freeness of finite rank for `P(π)` over `B_X`. For both versions choose `e` primitive with `Ae` a shift of `P(π)`. Prove `J=AeA`, `eAe ≅ B_X` and that multiplication induces a graded bimodule isomorphism `Ae ⊗_{eAe} eA ≅ J`. Account for the opposite shifts on the two tensor factors. [K, Definition 6.2, Remark 6.3 and Lemma 6.6.]

Use these conditions with the affine or polynomial classes of §1.4. In particular, for affine heredity the primitive corner must be graded affine even when the endomorphism algebra of the entire ideal is a matrix algebra.

*Needs:* §§1.4, 2.1; Tau Ceti balanced tensor products and idempotent corners.

### 2.3 From a weight order to a chain

Take a linear extension `ξ₁,…,ξₙ` of the stratum order from smaller to larger. Set `Σᵢ = ρ⁻¹{ξ₁,…,ξᵢ}` and `Jᵢ = O^{Σᵢ} H`. Prove the strict inclusions in `H = J₀ ⊋ J₁ ⊋ ⋯ ⊋ Jₙ = 0`. At stage `i` prove that `Jᵢ₋₁/Jᵢ` is stratifying in `H/Jᵢ`.

Start by removing one maximal stratum. Its standards are projective. Group their shifts at the submodule end of a flag of the regular module using §1.2. Identify that direct sum with the trace ideal and prove the Hom vanishing. For every surviving projective, remove its trace in the same way and identify its remaining standard presentation in the quotient. The surviving standard modules, their total endomorphisms and the right conditions persist. Iterate this argument, retaining the standard, proper and singleton variants. [K, Definition 6.4 and Theorem 6.7(i).]

*Needs:* §§1.1–1.4, 2.1–2.2; Mathlib finite linear extensions.

### 2.4 From a chain to a weight order

Conversely start with a chain as in §2.3 satisfying the indicated step tests in each quotient. Assign to `π` the least `i` such that `L(π)` factors through `H/Jᵢ`. Prove that every block is nonempty. In the first removal `J = Jₙ₋₁`, identify the maximal standards with the projectives for that block. For each surviving `σ`, prove that `P(σ)/JP(σ)` is its cover over `H/J` and that `JP(σ)` is a sum of shifts of removed covers by splitting it off a sum of shifts of `J`. Lift the shorter chain’s presentations and verify their trace formulas, kernel flags and right actions.

Deduce all five equivalences of [K, Theorem 6.7 and Corollary 6.8]. Ordinary, standard and proper `𝔅`-stratifications correspond to the respective stratifying chains. Weak and ordinary `𝔅`-highest weight structures correspond to weak and ordinary `𝔅`-heredity chains. For each equivalence quantify over the existence of an order. The construction from a chain orders the blocks totally. Allow the chain with no steps for the zero algebra.

In particular, call `H` **affine quasihereditary** when it admits an affine heredity chain. For this singleton case derive scalar simple endomorphisms also in the chain-to-category direction, using the primitive corner in the quotient where each label is removed. Prove that this is equivalent to `H-gmod` being affine highest weight for some order on the simple orbits. Transport the result across the equivalence of §0.3, including the chosen labels and shifts.

*Needs:* §§0.3, 2.1–2.3.

### 2.5 Standardizing a family by universal extensions

Here the input is a family of objects, before any algebra or stratum has been constructed. Section 1.3 instead starts with the quotient at an existing stratum. Let `𝒞` be a graded `𝕜`-linear abelian category with coherent exact shifts and set-sized Yoneda Ext¹. Let `Θ(π)` be indexed by a finite poset `Π`. Use the following affine form of [K, §8.1].

- `B_σ = End(Θ(σ))ᵒᵖ` is connected, commutative and of finite type as in §1.4.
- Total `Hom(Θ(π),Θ(σ))` and `Ext¹(Θ(π),Θ(σ))` are finitely generated graded right `B_σ`-modules via postcomposition and pushout at the **target**.
- Nonzero total Hom requires `π ≤ σ`. Nonzero total Ext¹ requires `π < σ`. `DirectedFamily` tests these two implications in every shift.

Give the category `Fil(Θ)` of finite flags by shifts of the family its inherited exact structure. Prove that shifted factors are indecomposable and pairwise nonisomorphic for different label-shift pairs. Prove uniqueness of flag multiplicities and closure under summands. Move the factors of a maximal label to a subobject using the Ext condition. This direct sum of shifts is intrinsic as the trace from that label, since no map from it reaches the other factors. Restrict idempotents to the trace and pass to the quotient. Summands of the trace correspond to finite graded projectives over the connected weight algebra and are graded free. Induct on the remaining labels.

Construct `P_Θ(π) ↠ Θ(π)` with kernel filtered by shifts of strictly higher labels. Start with `V=Θ(π)` and process higher labels in an increasing linear extension. For homogeneous generators of `Ext¹(V,Θ(σ))` of degrees `d_j` take the simultaneous extension

`0 → ⨁_j q^{−d_j}Θ(σ) → V' → V → 0`.

Prove finite generation at each step by the flag long exact sequence and Noetherianity of `B_σ`. The connecting map from total Hom is onto by construction. Directedness ensures that processed groups stay zero and no incomparable label is needed. Prove relative projectivity of the result against all flags and shifts by induction on the target flag. Degree-zero endomorphism rings of flags are finite dimensional by the same Hom bounds. Split off the unique indecomposable summand carrying the single bottom-label quotient, using the intrinsic higher traces. Prove it is independent of choices by mutual lifting and locality of its endomorphism ring. Each composite induces the identity on the bottom-label quotient, so its complement to the identity cannot be invertible. Prove every flag has a deflation from a finite sum of shifts of these projectives, with flagged kernel, and hence a relative projective presentation. [K, Lemma 8.2.]

*Needs:* §§0.1, 1.2, 1.4; StratifiedAlgebras Layer 0; GrothendieckEulerForms §0.5; Mathlib Yoneda extensions, finite partial orders and idempotents.

### 2.6 Reconstruction and the left Noetherian test

Put `P=⨁_π P_Θ(π)`, `H=End(P)ᵒᵖ`, `F=Hom(P,−)` and `Δ(π)=FΘ(π)`. Prove first that `H` is Laurentian. Filter the target `P` and use finite generation of `Hom(P,Θ(σ))` over `B_σ` from §2.5. Work initially in `H-GrMod`. Show `FP ≅ H` and prove that `F` is graded, exact on flags and fully faithful there, using the relative presentations. Its values are finitely presented. For a deflation from a relative projective, compare the cokernels of Hom into a second flag using the flagged kernel. Deduce the isomorphism on Ext¹ in every degree, with the target computed in all graded modules. Lift extensions by induction to obtain an exact equivalence `Fil(Θ) ≃ Fil(Δ)` with the inherited exact structures.

For each `σ` consider maps `u:Q → Θ(σ)` where `Q` is a finite sum of shifts of the relative projectives. Put `u ≼ v` if `u` factors through `v` by a degree-zero map. Prove equivalence of the following conditions.

1. For each `σ`, every ascending sequence for `≼` stabilizes up to mutual factorization (`FactorizationACC`, with domains satisfying `IsShiftedProjectiveSum`).
2. Each `Δ(σ)` is a Noetherian graded left `H`-module.
3. `H` is left Noetherian.

Indeed `u ↦ im F(u)` hits every finitely generated graded submodule by lifting a finite list of homogeneous generators. An inclusion of images gives a factorization by projectivity of `FQ` and fullness. Prove that a non-finitely generated submodule would yield a strictly increasing sequence of finitely generated ones. Finally, `H=FP` has a finite standard flag, each standard is a quotient of a finite projective, and §0.1 compares graded and ordinary chains.

As a sufficient hypothesis, take a graded commutative Noetherian `𝕜`-algebra `Z` acting centrally on the family and its flags, with each `B_σ` finite over `Z`. Require homogeneous natural maps `qᵈV → V` commuting with shifts and all flag morphisms, compatible with the unit and multiplication in `Z` and giving the specified maps to `B_σ`. Here commutativity has no sign. Precomposition on `P` then gives the postcomposition action on `FΘ(σ)`. Its `H`-submodules are `Z`-submodules of a finite `Z`-module. No choice of a common central algebra is needed in the equivalence of the three conditions.

*Needs:* §§0.1, 2.5; GrothendieckEulerForms §0.5; Mathlib exact functors, projective modules and Noetherian modules.

### 2.7 Weak and full affine standardization

Under the equivalent conditions of §2.6, prove that the reconstructed `H` is weakly affine quasihereditary with the given family as standards on the **original partial order**. For the full affine theorem require in addition that `Hom(P_Θ(π),Θ(σ))` be graded free of finite rank as a right `B_σ`-module for every `π,σ`. Prove necessity of this condition for the full structure on that family.

1. The `FP_Θ(π)` are indecomposable projectives exhausting the regular module. Distinguish their shift orbits by the unique least label and its shift in their flags. Use §0.2 to identify their simple heads and projective covers.
2. Prove `Hom(P_Θ(τ),Θ(π))=0` unless `τ ≤ π`. The kernel of `FP_Θ(π) ↠ Δ(π)` is flagged by strictly higher standards. It is generated by the corresponding shifted higher projectives, by lifting along the flag. These two facts give exactly the trace in §1.1, including exclusion of incomparable labels.
3. Transport the endomorphism algebras and right module actions by full faithfulness. Verify §§1.3–1.4, then apply §2.3 to obtain the chain. For uniqueness, show the relative projectives of the standard flag category are exactly the finite graded projectives, by resolving flags as in §2.5. A graded exact equivalence thus identifies the projective generators up to finite sums, summands and shifts, giving graded Morita equivalence.

Check the converse on the standards of a weakly affine highest weight category. Using a resolution by finite sums of shifted covers, prove finite generation of total `Extⁱ(V,Δ(σ))` over `B_σ` for every finitely generated graded `V` and every `i ≥ 0` [K, Lemma 8.1]. Deduce directed Hom and Ext¹ from §§1.1–1.2. Identify the original covers with the relative projectives by their presentations. Verify the ascending chain test on the original finite projective generator and recover the given standard flags. Include the empty family, with zero reconstructed algebra.

This is the affine standardization argument of [K, Theorem 8.3] with left Noetherianity checked separately. The inference from (End) and (FG) at the start of the proof in the cited preprint needs an additional argument or hypothesis. The test in §2.6 supplies the exact extra condition. Section 7.5 exhibits the obstruction even with (Fr).

*Needs:* §§0.2–0.3, 1.1–1.4, 2.3, 2.5–2.6; Mathlib Morita equivalence, projective generators and Ext.

## Layer 3: Truncation and homological dimension

### 3.1 Saturated truncation and Ext

For saturated `Σ`, prove that `𝒞(Σ)` inherits the stratification of the same type and the surviving standards and proper standards. For a standard-filtered `V`, filter `O^Σ V` by the excluded factors and `Q_Σ V` by the retained factors. Prove exactness of these two operations on short exact sequences of standard-filtered objects.

Prove that inclusion of `𝒞(Σ)` preserves all Ext groups between supported objects, compatibly with shifts. For example, at a maximal removal `A → A/J` resolve the quotient on the left by `J → A`. Show that total Hom from `J` to every surviving module vanishes. Use the resulting acyclicity of quotient projectives against surviving targets to compare resolutions, then iterate. [K, §5.4, Lemma 7.19 and Proposition 7.20.]

*Needs:* §§1.1–1.3, 2.3–2.4; Mathlib resolutions, Ext and dimension shifting.

### 3.2 Resolutions of standards and proper standards

Let `ℓ(S)` count the largest number of strict inequalities in a chain in a nonempty subposet `S ⊆ Ξ`. For `ξ=ρ(π)` prove

`pd Δ(π) ≤ ℓ(Ξ_{≥ξ})`.

Induct upwards through the kernel flags. For `i > 0` show that `Extⁱ(Δ(π),X) ≠ 0` forces a label strictly above `ξ` in the support of `X`. In the properly stratified case let `d_ξ` be the graded global dimension of `B_ξ`, allowing infinity. Apply exact standardization to a resolution of the stratum simple. Deduce a resolution of `Δ̄(π)` by sums of shifted standards of its own stratum and

`pd Δ̄(π) ≤ ℓ(Ξ_{≥ξ}) + d_ξ`.

Prove finite length of the proper standards here from finite right generation and the finite-dimensional stratum simples. [K, Lemmas 5.10, 5.17–5.18 and 5.22.]

*Needs:* §§1.2–1.4, 3.1; Mathlib projective dimension and exact sequences.

### 3.3 The global dimension bound

Assume proper stratification, including the highest weight case, and `Ξ` nonempty. Put `d = max_ξ d_ξ`. Prove

`gldim(H-gmod) ≤ 2ℓ(Ξ) + d`.

For finite `d`, use the kernels of `Δ̄(π) ↠ L(π)` and induction down the order to bound `pd L(π)` by `ℓ(Ξ_{≤ρ(π)}) + ℓ(Ξ) + d`. Pass first to finite-length sources. For a general source and fixed shifted simple target, prove that degree-zero Ext in a fixed degree from a sufficiently deep filtration tail vanishes. If `H` vanishes below `−c` with `c ≥ 0` and a tail vanishes below `m`, choose free summands generated in degrees at least `m`. The first syzygy vanishes below `m−c`. In any fixed resolution degree `i` the lower bound `m−ic` still tends to infinity. Use minimal graded resolutions to detect projective dimension on shifted simples. [K, Proposition 5.23 and Corollary 5.25.]

In the polynomial case prove that `d` is the largest number of variables. Include the upper bound by graded Hilbert syzygy and the lower bound from the graded Koszul resolution, allowing unequal positive degrees. For singular affine weight algebras the bound can be infinite.

*Needs:* §§0.1–0.3, 3.2; Mathlib graded polynomial rings, projective resolutions and homological dimension.

## Layer 4: Proper costandards and graded reciprocity

### 4.1 Proper costandards in the ambient graded category

Construct the injective hull `I(π)` of `L(π)` in `H-GrMod`. In `I(π)/L(π)` take the largest submodule supported strictly below `ρ(π)`, allowing all shifts. Define `∇̄(π)` as its inverse image. Prove that the socle is `L(π)`. In the ambient category show that `Hom(Δ(σ),∇̄(π))` is `𝕜` in degree zero for equal labels and zero otherwise. Use finite standard flags of the projective covers to bound the dimensions of their total Hom spaces into `∇̄(π)`. Deduce finite length before passing to `H-gmod`.

Compare Ext in the two module categories using finitely generated projective resolutions. Prove vanishing of all positive total `Extⁱ(Δ(σ),∇̄(π))`. In a saturated truncation containing `π`, take the largest supported submodule of `I(π)` as injective hull in all graded modules over the quotient. Use it to recover precisely the same proper costandard. [K, (7.1), Lemmas 7.2–7.4 and 7.12.]

*Needs:* §§0.2–0.3, 1.1–1.3, 3.1–3.2; Tau Ceti graded injectives; Mathlib injective envelopes and Ext.

### 4.2 Reciprocity and multiplicities

Let `qᵃ` count an occurrence of `qᵃΔ(σ)` in a standard flag or `qᵃL(π)` in a composition series. For a standard-filtered `V` prove independence of the graded flag multiplicities using total Hom into proper costandards. With the source shift of §0.1 prove

`(V : Δ(σ))_q = dim_{q⁻¹} Hom(V,∇̄(σ))` and `(P(π) : Δ(σ))_q = [∇̄(σ) : L(π)]_{q⁻¹}`.

Check the inversion on a single shifted standard. All multiplicities here are Laurent polynomials. [K, Lemma 7.5 and Theorem 7.6.]

*Needs:* §§0.1, 1.2, 4.1; Mathlib Laurent polynomials and finite length.

### 4.3 Finite flag tests

For finitely generated graded `V`, prove that `V` has a finite standard flag exactly when `Ext¹(V,∇̄(π)) = 0` for every `π`. Strip off standard quotients at minimal head strata and use the finite total Hom dimensions into the proper costandards to prove termination.

For **finite-length** `V`, prove that a finite proper-costandard flag is equivalent to `Ext¹(Δ(π),V) = 0` for every `π`. Prove closure under extensions and direct summands in the respective domains. Prove closure of standard flags under kernels of epimorphisms between flagged objects and of finite proper-costandard flags under cokernels of monomorphisms between them. [K, Lemmas 7.7–7.9 and Corollaries 7.10–7.11.]

*Needs:* §§1.2, 4.1–4.2; StratifiedAlgebras Layer 0; Mathlib long exact sequences of Ext.

### 4.4 Balanced anti-involutions

Let `τ` be a degree-preserving `𝕜`-linear anti-involution of `H`. On modules with finite-dimensional graded pieces take `D(M)_d = Hom_𝕜(M_{−d},𝕜)` with `(hf)(m)=f(τ(h)m)`. Prove exact contravariant duality, evaluation into the double dual and `D(qᵃM) ≅ q^{−a}D(M)`. The dual of an infinite-dimensional finitely generated object can lie outside `H-gmod`.

Assume `τ` is **balanced** (`BalancedOn`), meaning `DL(π) ≅ q^{2r_π}L(π)` for some integer `r_π` for every label. Replace each representative by `q^{r_π}L(π)`, shift the corresponding covers and trace quotients accordingly, and prove self-duality and uniqueness of the normalized shifts. The sign check `normalizeDual` uses `−r_π + 2r_π = r_π`. Make this choice before specifying the graded stratum algebras. For a stratification as in §4.2 prove `DΔ̄(σ) ≅ ∇̄(σ)`. First identify `DP(σ)` with the ambient graded injective hull by graded coinduction and essentiality. Dualize the maximal proper-standard quotient inside it. Prove maximality of this submodule by dualizing the finite-length proper costandard back into the quotient problem of §1.1.

The dual reverses all composition shifts. Show coefficientwise that `[∇̄(σ):L(π)]_{q⁻¹} = [Δ̄(σ):L(π)]_q`. Deduce `(P(π):Δ(σ))_q = [Δ̄(σ):L(π)]_q` from §4.2. [K, §9.1, (9.1)–(9.2).]

*Needs:* §§0.1–0.2, 1.1–1.3, 4.1–4.2; Mathlib finite-dimensional duality and Laurent polynomials.

**Check.** In the graded matrix example of §7.2 take transpose across the secondary diagonal, fixing `t`. The head of the first column has degrees `0,−1` and its dual has degrees `0,1`. Verify that the dual is a shift by one. Regrading the simple changes the exponent by an even integer, so this involution admits no self-dual representative.

## Layer 5: Essential orders and equivalent structures

The results in this layer are deductions from the graded flag and reciprocity theorems. They extend the order argument of StratifiedAlgebras S4.1 and S4.4 to the present setting. Use total graded support even for standards of infinite length.

### 5.1 Removing redundant comparisons

Fix `ρ` as a partition, the simple representatives and a `𝔅`-stratification. On `Ξ` take the reflexive transitive closure of the pairs

`(ρ(π),ρ(σ))` for `π ∈ supp Δ(σ) ∪ supp ∇̄(σ)`.

In `affineEssentialLE` project each support pair to `Ξ` **before** taking the closure. Successive pairs may use different labels in the shared stratum. Bound both supports by the given order and use `affineEssentialLE_le` to check the bound on the closure. Deduce that `≤_ess` is a partial order. Use §4.2 to replace the proper-costandard condition by occurrence of some shift of `Δ(σ)` in a standard flag of `P(π)`.

For any partial order `≼` containing `≤_ess`, show that the excluded trace in `P(π)` for `≼` is still `K(π)`. The trace lands in `K(π)` since all labels supporting `Δ(π)` are retained. For the other, every factor of the old kernel flag has stratum strictly above `ρ(π)` for `≼` by reciprocity. Lift the shifted projective cover of each factor into the corresponding flag stage. Prove that their images generate the kernel. The same presentations then verify stratification and all specified right conditions. In particular `≤_ess` itself realizes the original family. Prove that its pullback to the labels has exactly the prescribed equivalence classes.

*Needs:* §§1.1–1.4, 4.1–4.3; StratifiedAlgebras Layer 4; Mathlib reflexive transitive closure.

### 5.2 Equivalent orders on the same partition

For two stratifications on the fixed partition, prove equivalence of the following data up to labelled, degree-zero isomorphism where applicable.

1. The same standards.
2. The same proper costandards.
3. The same full subcategory of standard-filtered modules.
4. The same full subcategory of finite proper-costandard-filtered modules.
5. The same essential order.

For (1) and (2), apply §4.3 in the other structure and count factors using §4.1. A single factor in degree zero recovers the required object. For (3) and (4) identify the respective factors as the nonzero objects admitting no proper nontrivial short exact sequence inside the flag category. Recover labels and shifts from heads or socles. Equality of both families fixes their two supports and hence the essential order. Equality of essential orders recovers the standards by the trace calculation in §5.1. Since the essential order is contained in every order realizing those families, it is the least such order. Together with §5.1 this characterizes all orders realizing the given family. Keep distinct labels in a common stratum throughout.

*Needs:* §§4.1–4.3, 5.1; StratifiedAlgebras Layer 4.

## Layer 6: Affine tiltings and the equivalence criterion

In this layer require polynomial highest weight in the sense of §1.4. This is the convention of [F, Definition 2.4 and Remark 2.5]. Keep the extra central finiteness hypothesis from §6.2 onwards.

### 6.1 Separated proper-costandard filtrations

For `V ∈ H-gmod`, allow `V = V₀ ⊇ V₁ ⊇ ⋯` with zero intersection and each nonzero successive factor a shifted proper costandard. In `SeparatedFlag` equal adjacent stages are allowed, so a finite filtration can end in a stationary zero tail. Prove that such a filtration exists exactly when `Ext¹(Δ(π),V) = 0` for all `π`. In particular prove vanishing in higher degrees by the kernel flags. On finite-length objects compare with §4.3.

In the forward implication prove that the degree-zero Ext groups in each fixed shift and degree can be computed on sufficiently long finite quotients. Use finite projective terms and eventual degreewise vanishing of the tails. For the converse refine a separated filtration with finite-length quotients into simple steps. For each saturated subset `S` construct descending stages with successive finite proper-costandard flags outside `S` whose images in each fixed finite quotient eventually have support in `S`. Remove one maximal label of `S` at a time, using truncation and the finite flag criterion. Ensure stabilization of each constructed stage. At `S = ∅` deduce separation from eventual zero image in each finite quotient, then refine the finite flags. [F, Lemmas 2.3 and 3.4 and Theorem 3.2.]

*Needs:* §§0.1–0.3, 1.4, 3.1–3.2, 4.1–4.3; Mathlib descending filtrations and Ext.

### 6.2 Indecomposable tilting modules

A tilting module (`AffineTilting`) is a finitely generated graded module with a finite standard flag and a separated proper-costandard filtration. Assume there is a central nonnegatively graded subalgebra `Z ⊆ H` with `Z₀=𝕜` and `H` finite as a `Z`-module, property (♠) of [F, §3.2]. Derive Noetherianity of `Z` as follows.

1. Put `Z₊ = ⨁_{d>0} Z_d`. By left Noetherianity of `H`, finitely many homogeneous `z₁,…,z_r ∈ Z₊` generate `HZ₊` as a left ideal. The quotient `H/HZ₊` is finite-dimensional over `Z/Z₊ = 𝕜`.
2. Lift a homogeneous basis of the quotient to `H`. Show that these lifts generate `H` over `R = 𝕜[z₁,…,z_r]` by induction from the Laurentian lower bound. After subtracting a linear combination of lifts of degree `d`, the remainder in degree `d` is a sum `Σᵢ hᵢ zᵢ` with `deg hᵢ = d − deg zᵢ < d` for each nonzero term. Use centrality to move `zᵢ` past the coefficients.
3. The Hilbert basis theorem makes `R` Noetherian. As an `R`-submodule of the finite `R`-module `H`, the algebra `Z` is finite over `R` and hence Noetherian.

For `U,V ∈ H-gmod` resolve `U` by finitely generated graded projectives `Pᵢ`. Each total `Hom_H(Pᵢ,V)` is a graded `Z`-linear summand of a finite sum of shifts of `V`, hence finite over `Z`. The differentials are `Z`-linear, so their kernels and images are finite over `Z`. Deduce that total `Extⁱ_H(U,V)` is finite over `Z` in every cohomological degree.

Starting with `Δ(π)`, process labels below `π` from larger to smaller. For a current module `V` take homogeneous `Z`-generators of `Ext¹(Δ(σ),V)` and use them to form an extension `0 → V → V′ → ⨁ⱼ q^{aⱼ}Δ(σ) → 0`. Show the connecting map hits those generators and their `Z`-multiples. New obstructions can arise only at strictly smaller labels. Split off the indecomposable summand containing the unique highest standard. Prove that it admits an inclusion `Δ(π) ↪ T(π)` with a standard-filtered cokernel on strictly smaller labels.

Prove uniqueness with this normalization, locality of `end(T(π))` with residue field `𝕜`, and decomposition of every tilting module into a finite sum of shifts of the `T(π)`. Use lifting across lower flags, the degree-zero endomorphism rings and graded Krull–Schmidt. [F, Definition 3.1, Lemma 3.5 and Theorem 3.6.]

*Needs:* §§0.1–0.2, 1.2, 3.2, 4.2–4.3, 6.1; Mathlib central subalgebras, the Hilbert basis theorem, Noetherian modules and decomposition of objects.

### 6.3 Coresolutions and bounded complexes

Under §6.2 prove that `V` has a standard flag exactly when it admits a finite coresolution `0 → V → T⁰ → ⋯ → Tʳ → 0` by tiltings. Construct the coresolution by removing maximal strata and extending the embeddings of §6.2. For the converse use the kernel closure of §4.3. Deduce that for two such structures with the same labels, equality of tilting subcategories is equivalent to the conditions of §5.2.

Prove that the natural functor `Kᵇ(Tilt H) → Dᵇ(H-gmod)` is an equivalence compatible with internal shifts. Use vanishing of higher Ext between tiltings for full faithfulness, the coresolutions of projectives and §3.3 for generation. Distinguish cohomological translation from the internal shift. [F, Proposition 3.7 and Lemma 3.8.]

*Needs:* §§3.3, 4.3, 5.2, 6.1–6.2; Mathlib homotopy categories, bounded derived categories and triangulated functors.

### 6.4 Equivalence from two labelled families

Let `H₁` and `H₂` satisfy §6.2, each with its own central subalgebra. Suppose a `𝕜`-linear exact functor `Φ : H₁-gmod → H₂-gmod` has coherent isomorphisms `Φqᵃ ≅ qᵃΦ` and an order-preserving bijection `φ` of labels with `ΦΔ₁(π) ≅ Δ₂(φπ)` and `Φ∇̄₁(π) ≅ ∇̄₂(φπ)` in degree zero. Prove that `Φ` is a graded equivalence. [F, Theorem 3.9 and Lemma 3.10.]

First prove that the induced maps on Hom from standards to proper costandards are isomorphisms. Induct from smaller labels. If `Φ` killed a simple then the image of its proper costandard would have only strictly lower factors. Thus the map from the corresponding standard through the simple stays nonzero. Its image is the matching simple by §4.1. For a separated filtration show that the images of the tails still vanish in any fixed bounded range of degrees. Present the tails by shifts of the finite family of covers, whose generating degrees tend to infinity. Apply `Φ` to those presentations. Use finite quotients to compare Hom from standard-filtered modules into separated proper-costandard-filtered modules. Obtain full faithfulness on tiltings, identify the images of normalized indecomposables by §6.2 and deduce the derived equivalence by §6.3. Show that the induced equivalence restricts to the hearts using exactness and reflection of vanishing of cohomology.

*Needs:* §§0.1–0.3, 4.1–4.2, 6.1–6.3; Mathlib exact functors and derived categories.

## Layer 7: Examples and counterexamples

### 7.1 One weight and two dimension behaviours

For `H = 𝕜[t]` with `deg t = 1`, compute `P = Δ = H`, `Δ̄ = ∇̄ = 𝕜` and `T = H`. Show `tᵐH/tᵐ⁺¹H ≅ qᵐ𝕜` and `⋂ₘ tᵐH = 0`. The standard has infinite length. Compute `gldim(H-gmod) = 1`, attaining §3.3.

For `H = 𝕜[t]/(t²)` the whole algebra is again an affine heredity step. Compute `Δ = H` and `Δ̄ = ∇̄ = 𝕜`. Construct the infinite minimal resolution of `𝕜` with terms `qᵐH` and differential multiplication by `t`. Show that its shifted Ext groups rule out finite global dimension. The degree-two relation excludes this weight algebra from the polynomial class.

*Needs:* §§1.4, 2.2, 3.3, 4.1, 6.1–6.2; Mathlib graded polynomial algebras and quotients.

### 7.2 A negative degree and a primitive corner

Take `H = Mat₂(𝕜[t])` with `deg t = 1` and `deg e_{ij} = dᵢ−dⱼ` for `(d₁,d₂) = (1,0)`. The piece in degree `−1` is nonzero. The whole algebra is a single heredity step, isomorphic on the left to `He₁₁ ⊕ qHe₁₁` by right multiplication by `e₁₂` on the second summand. Its primitive corner is `𝕜[t]`, whereas `End_H(H)ᵒᵖ` is noncommutative.

Normalize the cover by `P = He₁₁`. The element `e₁₂` has degree one, so the second column is `qP`. Check both module actions in the multiplication isomorphism.

*Needs:* §§0.2, 2.2; Mathlib matrix algebras.

### 7.3 A weak order and a polynomial order on the same algebra

Take the path algebra with vertices `1,2`, a loop `t` at `2`, an arrow `x : 2 → 1`, both in degree one, and relation `xt = 0`, composing right to left. It is upper triangular with diagonal rings `𝕜, 𝕜[t]` and upper entry `𝕜` in degree one, acted on by `t` as zero. Prove left Noetherianity using the two columns over the diagonal subring. Set `Pᵢ=Heᵢ` and place the vertex simples in degree zero.

- For `2 < 1`, compute `He₁H ≅ P₁ ⊕ qP₁`, the quotient `𝕜[t]`, `Δ₁ = P₁` and `0 → qΔ₁ → P₂ → Δ₂ → 0`. Prove polynomial highest weight. Compute `∇̄₁/L₁ ≅ q⁻¹L₂` and check the inversion in §4.2. Here the proper costandard forces the essential comparison.
- For `1 < 2`, the removed ideal is `He₂H = He₂`, with quotient `𝕜`. Now `P₂ = Δ₂` contains the nonzero right `𝕜[t]`-summand `𝕜x` killed by `t`. Verify the weak condition and disprove freeness. Here the standard forces the opposite essential comparison.

*Needs:* §§2.2–2.4, 4.1–4.2, 5.1–5.2; Mathlib polynomial rings and triangular matrices.

### 7.4 Several simples in a single stratum

For the path algebra `H = 𝕜(1 → 2)` in degree zero take one stratum containing both vertices and `𝔅` the class of all left Noetherian Laurentian algebras. Compute `Δ(π)=P(π)`, `Δ̄(π)=∇̄(π)=L(π)` and `B_ξ ≅ H` for the unshifted representatives. The stratum projection and standardization are equivalences. Show that the one-step chain is properly stratifying and that its sole block cannot be an affine heredity step. Check §5.1 on this partition. With right-to-left path composition the arrow gives `L(2)` in `Δ(1)`, yet both labels project to the same stratum. The essential order on `Ξ` is the one-point order. Refine to `1 < 2` and compute the resulting two polynomial steps and changed standards.

*Needs:* §§1.3–1.4, 2.1–2.4, 4.1, 5.1; Mathlib path algebras or triangular matrices.

### 7.5 Target finiteness and left ideals

Put `D=𝕜[t]` with `deg t=1` and `H=[[𝕜,D],[0,D]]`, the upper triangular algebra with scalar top left entry. Take **all** graded left modules, `Θ(i)=Heᵢ` for the diagonal idempotents and `1<2`. Compute `B₁=𝕜`, `B₂=D`, `Hom(Θ(1),Θ(2))=e₁He₂=D` and the reverse Hom zero. All positive Ext groups vanish. Thus §2.5 and even the freeness test of §2.7 hold, with `P_Θ(i)=Θ(i)`. Reconstruction returns `H`.

For `n ≥ 0` put the span of `1,t,…,tⁿ` in the strictly upper right entry and zero elsewhere. Left multiplication on this entry is scalar. These are strictly increasing graded left ideals. Exhibit the same chain in §2.6 by maps `⨁_{j=0}^n qʲΘ(1) → Θ(2)` with entries `tʲ`. Moreover, any graded exact equivalence with the standard flags of a left Noetherian affine highest weight algebra would carry `P` to a finite graded projective. Its opposite total endomorphism ring would be a corner of a matrix ring over a left Noetherian ring, a contradiction.

Replace the top left entry by `D` and repeat the calculation. The common central diagonal copy of `D` verifies §2.6 and the two standards are now a full affine example. Explain exactly why the preceding proper subspaces cease to be left ideals.

*Needs:* §§2.5–2.7; Mathlib matrix rings, idempotent corners and polynomial rings.

## Worked examples

Use §7.1 to test the need for a separated filtration and the role of regularity of the weight algebra. Use §7.2 to test the signs of shifts, the choice of a primitive corner and the parity condition in §4.4. In §7.3 recover the two essential orders using different halves of the support formula. Section 7.4 tests the fixed-partition restriction by changing the partition explicitly. Section 7.5 isolates the left Noetherian hypothesis in standardization.

## Downstream consumers

Applications to quiver Hecke algebras, current algebras and affine Hecke algebras can use the chain criterion with an explicit list of projective orbits and right-module bases. An application of §6.4 must additionally identify the two labelled families, central subalgebras and grading compatibility of its functor.

## Scope and ownership

This roadmap owns the graded theory for finitely many simple orbits, including the general stratifying steps, reconstruction from a finite family, balanced duality, the essential-order deduction, the polynomial tilting theorem and the examples above. The ungraded finite theory belongs to StratifiedAlgebras. Graded finiteness over a weight-dependent algebra is separate from finite projectivity of the entire algebra over one coefficient ring.

Affine cellularity, exact Borel subalgebras, general Koszul duality, completions and family-specific constructions remain outside scope. [KLRAlgebras](../../KLRAlgebras/README.md#scope-and-ownership) leaves affine highest weight structures to other work. No KLR presentation, categorical action or semi-infinite Ringel duality is a prerequisite.

## Exact supplier contracts

### From Mathlib

Use `GradedAlgebra`, homogeneous ideals, finite-type algebras, the Hilbert basis theorem, Noetherian modules, finite projectives, subobjects, filtrations, Serre localizations at `isoModSerre`, adjunctions, Ext, Laurent polynomials, complexes and derived categories. Prove the graded realization, comparison with the module quotient, graded Hilbert syzygy for the stated degrees, internal-shift comparisons and bounded tilting equivalence here. Use a full subcategory on cohomologically bounded objects where necessary.

### From Tau Ceti

Use `TauCeti/Algebra/Category/GradedModuleCat/`, in particular `Abelian`, `HomLaurentSupport` and `SimpleFamily`. Use `TauCeti.GradedModuleCat`, `shiftObj`, `gradedFiniteModules`, `gradedFiniteModulesExactStructure` and `IsExhaustiveGradedSimpleFamily`. Add simplicity and uniqueness of the label and shift to the exhaustion property. Use `GradedModuleCat.homShiftDirectSumEquiv` for a finitely generated source, negating its target-shift index for the source-shift convention. Prove compatibility with composition.

Use the existing graded projectivity and injectivity results where applicable. Prove the relative projective, factorization and Morita comparisons of §§2.5–2.7 and the restricted duality of §4.4 here. Construct the covers, graded injective envelopes, trace quotient, total endomorphism algebra and stratum actions here. Use idempotent corners and `TauCeti.BalancedTensorProduct` and prove the grading comparison and tensor identities in §§1.3 and 2.2.

### From GrothendieckEulerForms

[GrothendieckEulerForms §0.5](../../GrothendieckEulerForms/README.md#05-the-three-fundamental-constructions) supplies the inherited exact structure on extension-closed subcategories. For §§2.5–2.7 verify extension closure on both sides and prove the comparison on extensions using relative projectives.

### From StratifiedAlgebras

[StratifiedAlgebras](../StratifiedAlgebras/README.md) S0.2–S0.4 supplies the trace comparison in the ungraded setting, native finite flags and finite-length support. The local `hasFiniteFlag` uses the same filtration convention with a shifted family. Supply the graded trace, arbitrary-length support and separated filtrations here. Compare the closure on strata with S4.4 for a fixed partition. For singleton strata this specializes to the closure of S4.1 with the two graded supports. Prove the graded assertions of Layer 5 independently of the Artin hypotheses.

## References

- **[K]** A. S. Kleshchev, *Affine highest weight categories and affine quasihereditary algebras*, Proceedings of the London Mathematical Society (3) 110 (2015), 841–882. [DOI](https://doi.org/10.1112/plms/pdv004). Numbering follows [arXiv:1405.3328v2](https://arxiv.org/pdf/1405.3328v2), especially Theorem 3.9, Definitions 5.1–5.2, Definitions 6.1–6.2 and 6.4, Remark 6.3, Theorem 6.7, Corollary 6.8, §§7.1–7.4, §8 and §9.1. For Theorem 8.3 see §§2.5–2.7 and 7.5 above.
- **[F]** R. Fujita, *Tilting modules of affine quasi-hereditary algebras*, Advances in Mathematics 324 (2018), 241–266. [DOI](https://doi.org/10.1016/j.aim.2017.11.013). Numbering follows [arXiv:1610.02621v2](https://arxiv.org/pdf/1610.02621v2), especially Definition 2.4, Remark 2.5, Theorems 3.2, 3.6 and 3.9, Proposition 3.7 and Lemmas 3.4–3.5, 3.8 and 3.10.
