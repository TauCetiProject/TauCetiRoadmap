# Roadmap: Stratified algebras and finite highest weight categories

**Summary.** This roadmap builds standard and proper standard modules, finite highest weight categories, quasihereditary algebras and rings, and standardly and prestandardly stratified algebras. Finite preorders retain several simple modules in one stratum. For a quasihereditary Artin algebra the essential order is the least adapted order presenting its highest weight structure. For a prestandardly stratified Artin algebra, nonzero maps and first extensions between standards generate the least preorder presenting the same standards. Its strata are the strongly connected components of the Hom graph, equivalently of the Ext¹ graph of proper costandards. To retain a prescribed partition, adjoin its ties before taking the closure.

For an Artin algebra, every partial order on the simple labels is adapted exactly when each block has one simple module up to isomorphism. The same criterion works for all preorders. Requiring every partial order to give a quasihereditary structure characterizes semisimplicity.

The Auslander–Reiten correspondence from **TiltingTheory** gives the construction and characterization of characteristic tilting modules. Its specialization, together with Auslander–Smalø's theorem, supplies the almost split sequences in categories of filtered modules. For quasihereditary Artin algebras the development reaches Ringel duality, its filtered equivalence, double duality up to Morita equivalence, and the bounded derived equivalence. The stratified extensions distinguish tilting from cotilting and include the criteria for proper stratification of the Ringel dual and the two-step construction. Filtration dimensions, finitistic-dimension bounds, tensor products and strongly quasihereditary structures are additional finite targets. The derived-category viewpoint also includes homological recollements, the resulting bounded derived recollements along heredity chains, and the characterization of standard objects through strictly full exceptional sequences. Semiprimary rings provide the setting for projective covers, standards from covers and heredity chains. Neither a field nor algebraic closedness is a global assumption.

This roadmap builds on **ArtinAlgebras** for finite-length, duality and relative Auslander–Reiten theory, **TiltingTheory** for general approximations, resolving subcategories and classical tilting, **QuiverRepresentations** for the field examples, **GrothendieckEulerForms** for exact categories and Grothendieck groups, and **ModularSchurWeyl** for the Schur algebra models and their Weyl modules. Layers 0–1 construct modules, filtrations and stratifications; Layer 2 establishes quasiheredity; Layer 3 constructs characteristic tiltings and standardization; Layer 4 identifies intrinsic orders; Layer 5 proves Ringel duality; Layer 6 develops dimension bounds and strong quasiheredity; Layer 7 treats idempotents and derived comparisons. Layer 8 recognizes hereditary algebras and rings of global dimension at most two, gives a projective-Verma-flag criterion for blocks of BGG category `𝒪` with a rank-one calculation, and proves that classical Schur algebras over every field are split quasihereditary for dominance order, with Weyl standards and dual Weyl costandards.

## How to read the build

TiltingTheory T0–T2 supplies additive closures, perpendiculars, approximations, resolving subcategories and classical tilting. Its T3 supplies derived tensor/Hom and tilting equivalences; T4 supplies rejective subcategories.

| Layer | Required earlier layers | Main output |
| --- | --- | --- |
| 0 | Native module and cover APIs | Traces, finite flags, support and adaptedness |
| 1 | 0; TiltingTheory T0–T2 | Stratifications, proper objects, characteristic modules |
| 2 | 0–1 | Heredity and module definitions of quasiheredity; homological API |
| 3 | 1–2; TiltingTheory T1–T2 | Quasihereditary tiltings and standardization |
| 4 | 0–3 | Essential orders, canonical strata and equivalence of structures |
| 5 | 1–4; TiltingTheory T3 | Ringel duality, two-step duality, tensor products |
| 6 | 1–5; TiltingTheory T0, T2, T4 | Filtration dimensions, bounds and strong structures |
| 7 | 0–5; exact/derived suppliers | Compatible idempotents and derived recollements |
| 8 | 0–7, path algebras; ModularSchurWeyl Layers 0–2 | Verma-flag recognition, Schur quasiheredity and ring-theoretic characterizations |

Forward references name consumers, not proof inputs.

## Conventions

- Modules are left modules. An Artin algebra is an algebra finite over a commutative Artinian ring. A finite-dimensional algebra is over an arbitrary field `𝕜`, unless a theorem explicitly assumes splitness, separability or algebraic closedness.
- A finite set `I` labels individual simple modules `L(i)`, with projective covers `P(i)`. A preorder on `I` has strict relation `i < j ⇔ i ≤ j and j ≰ i`. Its quotient by mutual comparability labels strata, not individual simples. Do not identify these two label sets.
- Standards have head `L(i)` and composition factors with labels `j ≤ i`. The kernel of `P(i) ↠ Δ(i)` is filtered by standards at strictly larger labels. Costandards use the dual convention. A lower ideal means a downward closed set of labels.
- `𝓕(Θ)` means objects with a **finite** filtration whose factors belong to the specified family `Θ`. `add T` includes finite sums and direct summands. Summand closure of a filtered category is a theorem with hypotheses, not part of the meaning of filtration.
- `X^⊥` and `^⊥X` use all positive Ext degrees. Orthogonality only in degree one is written explicitly. Ringel duals for left modules are `End_A(T)^op`.
- Use `ModuleCat`, `FGModuleCat` where its hypotheses apply, `CategoryTheory.ObjectProperty`, `CategoryTheory.FilteredObject`, native projective covers, native Ext and the native exact structure. Do not create a second category of modules, a second Ext theory, or a second carrier for filtrations.

The following table records the ambient hypotheses of each construction or result.

| Construction or result | Ambient assumptions to implement |
| --- | --- |
| Traces and quotient universal properties | Arbitrary associative unital ring and specified modules |
| Projective covers; standards from covers | Semiprimary ring; covers exist for all modules and have finitely generated source for finitely generated targets; finiteness of a trace kernel is an additional conclusion to prove when needed |
| Finite heredity chains and their ring-theoretic operations | Semiprimary ring; record the projectivity and radical condition at each step; the recursive criterion in [GKP] has this hypothesis |
| Finite composition multiplicities, Artin duality, approximation/tilting correspondences | Artin algebra and finitely generated modules |
| Good filtration dimensions and characteristic-module dimension formulas | Standardly stratified Artin algebra with singleton strata; proper costandards for the tilting side, proper standards for the cotilting side; [ZC, §§1–2] |
| The bounds `findim A, findim A^op ≤ 2n − 2` | Nonzero finite-dimensional algebra over an arbitrary field, standardly stratified with a total order on its `n` simple classes; little finitistic dimensions; [AHLUfd] |
| Stratified Ringel duality and two-step tilting | The singleton-stratum statements use finite-dimensional algebras over an arbitrary field, with the division-dimension adjustments of [AHLU] and [FM]; the genuine-preorder statements use [Fri04]'s algebraically closed field setting and its explicit local finitistic-dimension condition |
| Tensor products and their Ringel duals | Split finite-dimensional quasihereditary algebras over the same field, with product order; S5.4 gives the argument beyond [Ch]'s algebraically closed presentation |
| One-sided strong quasiheredity and global-dimension-two recognition | Artin algebra; retain the chosen order and distinguish separate left/right orders from a single order strong on both sides |
| Homological recollement recognition and bounded derived recollements along heredity chains | Artin algebra; recognition specializes [KR17, Theorem 3.4], whose general statement assumes an abelian length category with finitely many simple classes and Ext-finiteness of both the category and its opposite |
| Recognition through strictly full exceptional sequences | A category linear over a commutative Artinian ring, with all Hom and degree-one Ext modules finite over that ring; [KR17, Theorem 5.2]; the resulting highest weight heart need not be the original abelian category |
| Dimension formulas | Finite-dimensional algebra over an arbitrary field, with division-ring factors retained |
| Preservation and leastness on a fixed partition into strata | Prestandardly stratified Artin algebra; finite-length Hom calculations, with endomorphism-ring length factors retained; S4.4 |
| Recovery of the essential relation (S4.5–S4.8) | Prestandard stratification with labeled covers and injective hulls over a ring. The standards test has no length hypothesis. The reversed test assumes finite length of both families |
| Canonical strata (S4.9) | A prestandard presentation with labeled projective covers and finite kernel flags. The description by Hom needs no hulls or length bound. The Ext¹ test on proper costandards uses injective hulls and finite length of both families |
| Discrete least preorder (S4.10) | Labeled projective covers for the support test. Artin algebras for the composition factors, simple extensions, blocks, Morita equivalence and semisimplicity criteria |
| Split highest weight specialization | Scalar maps `𝕜 → End(L(i))` are isomorphisms; no algebraic closure is needed |
| Extension of scalars | Separate flatness, separability of the semisimple quotient, and splitness; attach the needed hypotheses to each preservation theorem |
| Hereditary characterization by all adapted orders | Artin algebra; the underlying idempotent-chain characterization is over semiprimary rings |
| Global dimension at most two implies quasiheredity | Semiprimary ring; neither a field nor algebraic closedness is required |
| BGG category `𝒪` recognition | Finite-dimensional complex semisimple Lie algebra; recognition from the finite-length summand and triangular Verma-flag data of S8.1 |
| Classical Schur algebra quasiheredity | `S_𝕜(n,r)`, `n ≥ 1`, `r ≥ 0`, over any field; dominance order, Weyl standards and dual Weyl costandards |

Semiprimary rings have nilpotent radical but need not be Artinian. Finite-length and Artin-duality arguments retain their Artin-algebra hypotheses.

## Layer 0: Covers, traces and finite filtrations

**S0.1 — Semiprimary covers.** `LabelledCovers` records the representatives of all simple classes and their cover maps. Use native `IsSemiprimaryRing`, `TauCeti.IsProjectiveCover` and `TauCeti.exists_isProjectiveCover`: every left module over a semiprimary ring has a projective cover. Reuse cover uniqueness and finiteness of the source when the target is finitely generated. Build the finite family of projective covers of simples and its invariance under equivalence and changes of representatives.

**S0.2 — Trace quotients.** For modules `U, M`, define `Tr_U M = Σ_{f : U → M} im f`. Prove its universal property, invariance under isomorphism and additive equivalence, behavior under sums and summands, and functoriality in the target. For a finite preorder define

    Δ(i) = P(i) / Σ_{j ≰ i} Tr_{P(j)} P(i).

The prototypes are `moduleTrace`, `standardKernel` and `standardQuotient`. Their kernel tests are `moduleTrace_le_ker_iff` and `standardKernel_le_ker_iff`. Prove the quotient is the largest quotient admitting no maps from the excluded projectives. In the Artin setting identify this condition with the permitted composition factors. Construct costandards inside injective hulls by the dual universal property. The semiprimary branch uses the projective construction; injective duality is supplied in the Artin setting.

**S0.3 — Filtration API.** On the native filtered-object carrier, use `flagStep` for successive inclusions, `FiniteFlag` for a finite filtration by the prescribed factors, and `hasFiniteFlag` for the corresponding object property. Prove invariance under isomorphism, concatenation, extension closure, finite-sum closure, transport under exact functors, and refinement of factors. Relate submodule flags to short exact sequences and the induced exact structure on `𝓕(Θ)`. Develop filtration multiplicities when the factor classes are linearly independent in the exact Grothendieck group. Prove their independence in the standard-module cases at S1.3, rather than assuming it for arbitrary families.

For S0.2–S0.3 over a field with a total order, use [ADL98, Definitions 1.1–1.2] for standard/proper-standard quotients and trace filtrations.

For the semiprimary branch also define `𝓕_Add(Θ)` in all left modules: flags are finite, but each factor is a summand of an arbitrary direct sum of copies of one `Θ(i)`. Reuse the same flag carrier. Prove isomorphism, extension and finite-sum closure, and transport by exact functors preserving the relevant direct sums. Over an Artin algebra, for a finite family of finitely generated indecomposables, prove agreement with `𝓕(Θ)` on finitely generated modules. This distinction is needed for [GKP, §2].

**S0.4 — Serre support.** For finite-length module categories construct the Serre subcategory associated to a set of simple labels as a Mathlib `ObjectProperty.IsSerreClass`, with its largest-subobject functor, and form each stratum as Mathlib's localization at `isoModSerre`, abelian by `SerreClassLocalization.abelian`. In the Artin module case identify these categories with quotient/corner realizations using sums of primitive idempotents, and construct the concrete quotient/corner adjunctions and prove the required full faithfulness. Then apply `Abelian.isLocalization_isoModSerre_kernel_of_leftAdjoint` from `Mathlib/CategoryTheory/Abelian/SerreClass/Bousfield.lean` to identify the localization. That lemma consumes a fully faithful adjoint; it does not construct one. Supply the natural comparison maps used to define standards and strata.

For the Artin-algebra quotient/corner realization and projective traces, use [APT, Introduction, pp. 667–668, and Remark 2.2].

**S0.5 — Adapted orders.** Over an Artin algebra, define a partial order on simple labels to be adapted when every module with simple head `L(i)` and simple socle `L(j)`, for incomparable `i, j`, has a composition factor `L(k)` with `k > i` or `k > j`. Prove equivalence with the formulation requiring a factor above both labels, and prove that refinements remain adapted and preserve standards and costandards. [DR92, §1; Con16, Definition 1.4.2 and Lemma 1.4.4; RR, Definition 2.2 and Lemma 2.4; CK, §2.]

Compare S0.2's standards with the pseudostandards

    Δ̂(i) = P(i) / Σ_{j > i} Tr_{P(j)} P(i).

Prove that the canonical maps `Δ̂(i) ↠ Δ(i)` are all isomorphisms exactly when the order is adapted. This comparison is an Artin-algebra target; [RR, Definition 2.5 and Lemma 2.10] gives the finite-dimensional field presentation. Pseudostandards here are not the proper standards of S1.3 or the meaning of “prestandardly stratified.” For the two-vertex one-arrow algebra with the antichain order, compute the two quotients to test the nonadapted case.

## Layer 1: Homological systems and stratifications

**S1.1 — Homological systems on a finite preorder.** Follow Mendoza–Sáenz–Xi: a family of pairwise nonisomorphic nonzero indecomposable modules `Θ(i)` over an Artin algebra satisfies

    Hom(Θ(i), Θ(j)) ≠ 0 ⇒ i ≤ j,
    Ext¹(Θ(i), Θ(j)) ≠ 0 ⇒ i < j.

Construct the relative projective generator `C` and relative injective cogenerator `T` of `𝓕(Θ)` [MSX, Theorem 3.12 and Corollary 3.19]. Prove summand closure and functorial finiteness [Lemma 5.1(a)]. If the finite nonempty preorder has `s` equivalence classes, every object in `𝓕(Θ)` has an `add C`-resolution and an `add T`-coresolution of length at most `s − 1` [Lemma 5.1(b,c), p. 96]. Establish the exact equivalences to the associated stratified endomorphism algebras, with the opposite-ring convention fixed. [MSX, especially §§3–5; BPS, §§1–2.]

**S1.2 — Prestandard and standard stratification.** For the trace standards of S0, define `IsPrestandardlyStratified` by projective-cover kernels filtered by `Δ(j)` with `i < j`. Prove equivalence with the corresponding admissible homological-system condition: `A ∈ 𝓕(Δ)` and the labels account for the indecomposable projectives. A partial order gives standard stratification. Provide the quotient-poset/stratum description without replacing each stratum by a single simple. Distinguish this terminology from other uses of “prestandard.” Stratifications over a preorder originate in [CPS96]. [MSX; BPS, Definition 1.7.]

Prove the following terminology comparisons with [Fri04, §2.1] in its finite-dimensional, algebraically closed field setting:

| Here and in [MSX] | In [Fri04] |
| --- | --- |
| Prestandardly stratified; preorder on individual simples | Standardly stratified |
| Standardly stratified; partial order on individual simples | Strongly standardly stratified (SSS) |

Ordering the strata does not replace the preorder by a partial order on the individual simples. [AHLU, §1 and Theorem 1.1] treats a total order on individual simple labels; use it for that specialization of the terminology comparison.

In [ADL98, Definition 1.3], the all-positive type uses proper-standard filtrations of the right regular module; [Theorem 2.2] identifies this with left standard stratification. In [ADL08, §2] and [ADL11, Definition 3.1], “standardly stratified” permits either standard or proper-standard filtrations of the right regular module: specify the side and filtration family when using these sources. The “strictly stratified” algebras of [ADL00, §1] admit a stratifying sequence of quotients of standards; this terminology is distinct from Frisk's “strongly standardly stratified.” These references concern total orders on individual simples over a field.

**S1.3 — Proper objects and Ext tests.** Define proper standards and proper costandards via simple objects of the stratum and the standardization/costandardization functors. For singleton strata take the largest quotient of `Δ(i)`, respectively the largest submodule of `∇(i)`, in which `L(i)` has multiplicity one. Equivalently the radical of the proper standard and the quotient of the proper costandard by its socle have support strictly below the label. For nonsingleton strata exclude *all* labels in the same stratum from those two supports. Prove the appropriate standard/proper-costandard Ext vanishing and filtration recognition criteria. The notation `∇` and `∇̄` must remain distinct. For standardly stratified algebras prove the relative Ext-injectives in `𝓕(Δ)` form `add T`, and identify them with `𝓕(Δ) ∩ 𝓕(∇̄)`. Obtain `T` and the corresponding perpendicular identities through TiltingTheory T2.

For the totally ordered finite-dimensional case, use [AHLU, Lemma 1.2 and Theorem 1.6] for orthogonality, approximation and filtration tests, and [Theorem 2.1 and Proposition 2.2] for tilting and finite `add T`-coresolutions. Its field presentation is distinct from the Artin and preorder extensions above.

[ADL98, Theorem 3.1] supplies an arbitrary-field Ext-vanishing and filtration criterion, stated for right proper standards and costandards; transport it through finite-dimensional duality to the left-module convention. Its Theorem 2.5 supplies the division-dimension weights in the reciprocity formula below.

For the prestandardly stratified Artin case, identify `∇̄(j)` with the largest submodule of the injective hull `I(j)` containing `L(j)` whose quotient by `L(j)` has composition factors in strictly lower strata. Prove `Hom_A(Δ(i), ∇̄(j)) = 0` for `i ≠ j`, identify the diagonal Hom with `End_A(L(j))`, and prove positive-Ext vanishing. If `R` is the commutative Artinian coefficient ring and `d_i = ℓ_R End_A(L(i))`, use additivity of Hom lengths along standard flags to prove uniqueness of their multiplicities and

    d_j (P(i) : Δ(j)) = d_i [∇̄(j) : L(i)].

This supplies S4.4 without a splitness assumption. [Fri07, §§2–4] gives the algebraically closed field case; the Artin formulation uses lengths over `R` and the following argument.

*Proof route.* Let `K(i)` be the kernel of `P(i) ↠ Δ(i)`, and let `C(j)` be the largest submodule of `I(j)` containing `L(j)` whose quotient by `L(j)` is supported strictly below `λ = ρ(j)`; it exists because that support condition is closed under sums and quotients. (1) For the quotient `q : 𝒞_{≤λ} → 𝒞_λ` of S0.4, with fully faithful right adjoint `q_*`, adjunction shows that `q_* L_λ(j)` has simple essential socle `L(j)` and quotient in `𝒞_{<λ}`, so it embeds in `C(j)`. The unit embeds `C(j)` in `q_* q C(j) ≅ q_* L_λ(j)`, because its kernel lies in `𝒞_{<λ}` and `L(j)` is essential; comparing finite lengths gives `∇̄(j) = q_* L_λ(j) ≅ C(j)` with its socle label. (2) A nonzero image of `Δ(i)` in `C(j)` has head `L(i)` and socle `L(j)`; if it were not simple, its socle would lie in its radical, since its head is simple, so its head would occur in `C(j)/L(j)`, forcing `ρ(i) < ρ(j) ≤ ρ(i)`. So every map factors through `L(j)`. For `Ext¹`: if `ρ(i) ≮ ρ(j)`, no standard factor of `K(i)` is `Δ(j)`, so `Hom_A(K(i), C(j)) = 0`; otherwise extend `C(j) ↪ I(j)` over an extension `E` of `Δ(i)` by `C(j)`; as `E/L(j)` is supported strictly below `ρ(j)`, maximality of `C(j)` makes this a retraction onto `C(j)` and splits the extension. Higher Ext vanishes by downward induction on `ρ(i)` and dimension shifting. (3) Additivity of `ℓ_R Hom_A(−, C(j))` along standard flags gives `ℓ_R Hom_A(M, C(j)) = d_j (M : Δ(j))`; exactness of `Hom_A(P(i), −)` on a composition series of `C(j)` then gives the displayed identity.

Define weak proper stratification by additionally requiring `ker(Δ̄(i) ↠ L(i))` to have strictly lower-stratum factors and `Δ(i)` to have a filtration by `Δ̄(j)` with `j ∼ i`. Compare with [Fri04, (wPS1)–(wPS4)]; for partial orders recover proper stratification.

For a properly stratified Artin algebra construct the characteristic cotilting module `C` by applying the tilting construction to the opposite algebra and Artin duality, and prove `add C = 𝓕(Δ̄) ∩ 𝓕(∇)`. This construction precedes its dimension formulas and the two-step duality; no equality between `T` and `C` is assumed.

**S1.4 — Frisk's distinguishing examples.** Construct the bound-quiver examples [Fri04, §6.2] with `1 < 2 ∼ 3`, and [§6.4] with `1 ∼ 2 < 3 ∼ 4`. Compute projectives, standards, proper standards and stratum algebras, and verify weak proper stratification. For the first example prove that no partial order on its three simple classes gives standard stratification. These computations test S1.2's distinction using QuiverRepresentations' path-algebra and quotient constructions.

## Layer 2: Heredity chains and finite highest weight categories

**S2.1 — Ring formulation.** Over a semiprimary ring define a left heredity ideal `J` by `J² = J`, projectivity as a left module, and `J (rad A) J = 0`. Define finite heredity chains using the corresponding condition in successive quotient rings. Develop quotient, opposite-ring, Morita and corner statements with the hypotheses needed by each, and the idempotent descriptions and construction theorem of [DR89]. Use native two-sided ideals for ring quotients. Keep this ring-theoretic theory independent of Artin duality and composition multiplicities.

Use the modern proof in [GKP, Corollary 2.4]: a heredity chain containing `AeA` exists exactly when `A/AeA` and `eAe` are quasihereditary, multiplication `Ae ⊗_{eAe} eA → AeA` is an isomorphism, and some heredity chain of `eAe` gives good filtrations on both `Ae` as a right module and `eA` as a left module. For a descending heredity chain `(J_i)`, define goodness by projectivity of `J_i M / J_{i+1} M` over `A/J_{i+1}`, and dually on the right. Prove its comparison with `𝓕_Add(Δ)` [GKP, Lemma 2.3], using S0.3 for the Artin specialization.

For the Artin specialization, [APT, Corollary 5.3] supports the left/right heredity comparison; [Corollary 6.2] treats ideals in chains with projective successive layers.

**S2.2 — Artin equivalences.** For an Artin algebra and a finite partial order prove equivalence of the compatible heredity-chain and module-theoretic quasihereditary definitions: in `IsQuasihereditary`, the standard kernels have strictly higher standard flags and `HasDivisionStandardEnds` requires each standard to have a division endomorphism ring. Include the comparison with the adapted-order definition, deriving adaptedness from the triangular projective-filtration conditions as in [Con16, Proposition 1.4.12]. Give the intrinsic formulation in an abelian length category with finitely many simple classes and a projective generator `P`, and prove invariance under exact equivalence. To recover an Artin algebra from the category, assume linearity over a commutative Artinian ring `R` and finiteness of `End(P)` over `R`. Then `Hom(P, −)` identifies it with the finitely generated left modules over `End(P)^op`. The split version adds the scalar-endomorphism isomorphisms. [DR92, §1; KK, §1.]

**S2.3 — Homological and numerical API.** Prove standard/costandard Hom and positive-Ext orthogonality, filtration recognition by Ext in degree one, finite projective dimensions of standards, finite injective dimensions of costandards, and finite global dimension. State `globalDimension_le_of_isQuasihereditary`, the bound `gldim A ≤ 2|I| − 2` for a nonzero quasihereditary Artin algebra. Prove BGG reciprocity with division-ring multiplicities; over a field the dimension form is

    (P(i) : Δ(j)) dim_𝕜 End(Δ(j)) = [∇(j) : L(i)] dim_𝕜 End(L(i)).

Derive the split formula only after imposing the scalar-endomorphism condition. Construct standard and simple bases in `K₀`, change-of-basis matrices and the induced Euler pairing.

For the field dimension formula, specialize [ADL98, Theorem 2.5] to the quasihereditary case, where proper costandards are costandards.

For the Artin global-dimension induction, see [APT, Theorem 5.4 and Corollary 5.9].

**S2.4 — Field extensions and separability.** Prove split quasiheredity is preserved by arbitrary field extension, identifying the base-changed standards and costandards. For a nonsplit quasihereditary algebra with separable semisimple quotient, prove preservation of quasiheredity under field extension through its heredity chain; allow the simple labels to split and refine accordingly. Prove the trace, Hom and finite-filtration comparisons used in these statements. Exhibit a nontrivial finite purely inseparable field extension `L/𝕜`: the semisimple algebra `L` becomes a nonsemisimple local algebra after tensoring with `L`, showing that an arbitrary-field theorem cannot silently drop the separability or splitness hypothesis. This target supplies the field-extension assertions in the table in Conventions.

## Layer 3: Characteristic tilting and standardization

**S3.1 — Specialize the approximation results.** Construct the indecomposable `T(i)` and their triangular standard and costandard filtrations. Prove

    add T = 𝓕(Δ) ∩ 𝓕(∇),
    𝓕(Δ) = ^⊥T,    𝓕(∇) = T^⊥

for quasihereditary Artin algebras. Obtain the finite coresolution/resolution descriptions from TiltingTheory T2, adding the finite-global-dimension specialization needed for these identities. Prove functorial finiteness of both filtered categories and their almost split sequences using TiltingTheory T1.4. Identify explicitly which arguments are applications of Auslander–Reiten and Auslander–Smalø and which are additional Ringel constructions. [DR92, Proposition 3.2; KK, §2; R91.] In the totally ordered field case, compare [AHLU, Theorem 2.4(iii)]; its proof of Proposition 2.2 identifies the Wakamatsu-lemma input as [AR, 1.3].

**S3.2 — Standardization.** For a standardizable family over a field (the directed radical-Hom and Ext conditions of Dlab–Ringel, §3), construct a quasihereditary algebra and an exact equivalence of its standard-filtered category with the given filtered category. Prove uniqueness up to the appropriate Morita equivalence. State the division-endomorphism hypotheses explicitly and retain the preorder version of S1.1 as a separate theorem, with its own hypotheses.

Construct the projective generator here by the finite sequence of universal extensions under the stated directedness and endomorphism hypotheses. S7.4 subsequently adds the derived comparison for strictly full exceptional sequences; it is not an input to this construction.

For S1.1's standardly stratified specialization over a field, use [ADL08, Proposition 2.1 and Theorem 2.2]: the construction retains the directed Hom and Ext conditions while allowing nondivision endomorphism rings. This supports the filtered-category equivalence and Morita uniqueness; the quasihereditary conclusion in S3.2 requires its additional endomorphism hypothesis.

## Layer 4: Essential orders and equivalence of structures

The standardly stratified statements in S4.1 and S4.3 use finite-dimensional algebras over an arbitrary field. S4.2 uses quasihereditary Artin algebras; S4.4 uses prestandardly stratified Artin algebras and a fixed partition into strata.

**S4.1 — Intrinsic relation.** For a standardly stratified algebra with a partial order, let `≤_ess` be the reflexive transitive closure of

    μ ≼ λ ⇔ [Δ(λ) : L(μ)] ≠ 0 or [∇̄(λ) : L(μ)] ≠ 0.

Instantiate `essentialLE` with these two composition-factor supports. Bound both supports by the presenting order, and apply `essentialLE_le` and `essentialLE_antisymm`. Prove that replacing the order by it preserves the structure and the defining standard/proper-costandard objects. Develop the coarsest-order universal property, restriction to compatible subsets, order-isomorphism invariance and computable finite closure. In the quasihereditary case proper costandards are costandards; identify this relation with Coulembier's definition using standard supports and projective standard-filtration multiplicities. [C, Definition 1.2.5; MPW, §2; CK, Definition 2.5.]

**S4.2 — Equivalent highest weight structures.** For a quasihereditary Artin algebra prove equivalence of: the same standard modules; the same costandard modules; the same standard-filtered category; the same costandard-filtered category; the same basic characteristic tilting module; the same essential order. Use the adapted-order definition and refinement comparison from S0.5. Prove uniqueness of the minimal adapted order in each equivalence class, and construct the partially ordered set of quasihereditary structures via reverse inclusion of `𝓕(Δ)`, with its relation to the tilting order. [FKR, Proposition 2.9 and Lemma 2.18.]

**S4.3 — Duality rigidity.** Let `A` be a finite-dimensional algebra over a field and let `d` be a contravariant autoequivalence of its finite-dimensional left modules fixing every simple up to isomorphism. For involutive `d`, prove that any two partial orders on the simple labels making `A` quasihereditary have the same essential order, equivalently the same labeled standards [C, Theorem 2.1.1]. Retain the division-ring dimensions in the reciprocity formula [C, §1.2.7, (1.1)]. For general `d`, prove that any two partial orders making `A` standardly stratified have the same essential order, formed from the supports of standards and proper costandards as in S4.1 [MPW, Theorem 2].

**S4.4 — Essential order with fixed strata.** Let `A` be a prestandardly stratified Artin algebra and fix the surjection `ρ : I ↠ Λ` from its simple labels to its preorder equivalence classes. On `Λ`, take the reflexive transitive closure of the pairs

    (ρ(i), ρ(j)) such that [Δ(j) : L(i)] ≠ 0 or [∇̄(j) : L(i)] ≠ 0.

Prove this is a partial order contained in the original order on `Λ`. Its pullback to `I` has exactly the original equivalence classes, preserves the labeled standards and proper costandards, and preserves prestandard stratification and the two corresponding filtered categories. Prove it is the least partial order on this fixed `Λ` making `A` prestandardly stratified with the same labeled standards. For singleton strata recover S4.1's relation.

*Proof route.* Every generating pair lies in the original order, so the closure `≤_e` is contained in it and is antisymmetric, and its pullback has the original strata. Write `K_e(j)` for the trace kernel defining the new standard. Since `≤_e` is smaller, `K(j) ⊆ K_e(j)`; all composition factors of `Δ(j)` lie in the new lower set, so S0.2's trace universal property gives `K_e(j) ⊆ K(j)`, and the labeled standards agree. If `Δ(j)` occurs in a standard flag of `K(i)`, S1.3's identity gives `[C(j) : L(i)] > 0`, hence `ρ(i) ≤_e ρ(j)`, strictly because the strata differ; the same flags therefore witness prestandard stratification for `≤_e`. The quotient `C(j)/L(j)` is supported strictly below `ρ(j)` for `≤_e`, and the new strict lower set lies in the old one, so the largest-submodule characterization preserves the proper costandards. For minimality, let `≤′` be another order on `Λ` giving prestandard stratification with the same labeled standards. Standard supports force the first kind of pair. Counting lengths with S1.3's identity for the original `C(j)`, which involves only the modules `Δ(j)` and `C(j)`, shows that `[C(j) : L(i)] > 0` with `i ≠ j` puts `Δ(j)` into the `≤′`-flag of `P(i)` below its top `Δ(i)`; hence `ρ(i) < ρ(j)` for `≤′`. In detail, append the quotient `Δ(i)` to a triangular kernel flag for the competing order. Apply the *original* functor `Hom_A(−, C(j))` to that flag. Its additivity depends only on Ext vanishing for the labeled modules. For `i ≠ j` the top contributes zero, so the strictly positive length `d_i [C(j) : L(i)]` must come from a kernel factor labeled `j`. No comparison of the two orders' proper costandards is needed.

Conversely, any partial order on the same strata containing `≤_e` presents this structure. The original standards still have allowed support, and every original kernel factor has simple head in a strictly higher stratum for that order. It therefore has no nonzero map to a module supported in the lower set. The same holds for the filtered kernel, so the original quotient has the universal property of the new standard. The same kernel flags prove prestandard stratification. The old `C(j)` embeds in the new proper costandard by the strict support of its quotient by `L(j)`. Applying S1.3 in both orders with the same projective flag gives the same composition multiplicity at every simple, hence equality in the chosen hull. This proof takes place in the ambient finite-length module category. Its exact subcategories of filtered modules inherit the resulting equality. An arbitrary exact category does not supply the simple supports or injective hulls used in the argument.

Keep `ρ` as part of the structure. For `A = 𝕜 × 𝕜`, compare a single stratum containing both simples with two singleton strata: both have `Δ(i) = ∇̄(i) = L(i)`, but the fixed partitions are different. The target preserves the supplied partition; it does not claim that the standard and proper-costandard families recover that partition. Extension of duality rigidity to arbitrary preorders, changes of strata, and the general semiprimary setting are outside this target.

### S4.5 Projected support and lower sets

S4.5–S4.8 recover the support relation of S4.4 from either labeled family alone. The tests work for arbitrary maps of labels. When the map is the projection onto the fixed strata, the relation is the essential order. S4.9 uses the identity map to determine which ties are forced when the strata may vary.

Work in all left modules over a unital ring `A` with a complete, irredundant family of simple labels and projective covers as in S0.1. The label set `I` is finite by `LabelledCovers.finite`. Use the trace quotients `Δ(j)` of S0.2 for a preorder on `I`. Mark embeddings `L(j) ↪ E(j)` into injectives. Use ambient module Ext throughout. No duality or ground field is required.

In `E(j)/L(j)` intersect the kernels of all maps to `E(i)` with `i ≮ j`. Let `C(j)` be the inverse image of this intersection in `E(j)`. Take essential embeddings for S4.6–S4.8. In that case the intersection is the largest submodule supported strictly below `j`, so `C(j)` is the proper costandard `∇̄(j)` of S1.3. Indeed any nonzero image in `E(i)` meets `L(i)`, and the converse support test follows by injectivity as below.

Put `i ∈ supp M` when `Hom(P(i), M) ≠ 0`. This detects simple subquotients even without finite length. In finite length it agrees with positive composition multiplicity. For **any** map `ρ : I → Λ`, write `Clρ(q)` for the reflexive transitive closure on `Λ` of the pairs `(ρ(i), ρ(j))` with `q(i,j)`. Define `stratumEssentialLE` by

    Rρ = Clρ((i,j) ↦ i ∈ supp Δ(j) ∪ supp C(j)).

Give introduction rules for both kinds of edge, path induction, reflexivity and transitivity. For a preorder `t` on `Λ`, prove that `Rρ ⊆ t` exactly when, for every `j`, both supports lie in `{i | ρ(i) ≤ₜ ρ(j)}` (`stratumEssentialLE_le_iff`). Prove this test for any two module families by checking generators.

When `ρ` is monotone, the target order bounds the projections of both supports and hence `Rρ`. Deduce antisymmetry and bundle the essential partial order when the target is partially ordered. For the bound on `C(j)`, prove the strict support test on the quotient by `L(j)` using just an embedding into an injective at each excluded label `i ≮ j`. If `L(i)` occurred there as a subquotient, the resulting nonzero map from a submodule to `E(i)` would extend to `E(j)/L(j)`, contradicting the defining cotrace.

Call `S ⊆ I` lower for `q` if no `q`-edge enters it from outside. Prove that `Clρ(q)(a,b)` holds exactly when every subset of `Λ` containing `b` whose preimage is lower for `q` also contains `a` (`projectedPath_iff`). Induct along the path in one direction and use the set of all predecessors of `b` in the other. Thus if every lower set for `q` is lower for `p`, then `Clρ(p) ⊆ Clρ(q)`. Deduce `eqOfLowerSets`, which gives `Rρ = Clρ(q)` whenever the lower sets for `q` are exactly the sets satisfying

    B(S)  ⇔  for every j ∈ S, supp Δ(j) ∪ supp C(j) ⊆ S.

These are tests on arbitrary subsets of labels, including sets that cut a stratum. For the fixed quotient map in S4.4, a set of strata is lower for the essential order exactly when its preimage satisfies `B`.

Prove also `projectedPath_iff_withinFibres`. A path from `ρ(i)` to `ρ(j)` in `Clρ(q)` lifts to a path from `i` to `j` using either a `q`-edge or a change of label within a fibre of `ρ`. Choose representatives for each edge and join successive representatives in the same fibre. This includes the initial and final changes of label, even for a path of length zero. Conversely, project the path and discard changes within a fibre.

*Needs:* §S0.1, §S0.2, §S1.3, Mathlib relation images and reflexive transitive closure, Tau Ceti projective-cover support and proper costandards.

### S4.6 Maps and first extensions between standards

For objects of an abelian category with Ext, write `H(X,Y)` (`homExtStep`) for `Hom(X,Y) ≠ 0` or `Ext¹(X,Y) ≠ 0`. Express a step by a nonzero witness in either group and its negation by vanishing of both groups. Prove invariance under isomorphisms in both arguments (`homExtStep_congr`). Assume the preorder is prestandardly stratified in the finite-flag sense of S1.2. Prove `standardLowerSet` and `generatedByStandards`, without any module length hypothesis.

    B(S)  ⇔  for all i ∉ S and j ∈ S, ¬H(Δ(i), Δ(j)).
    Rρ     =  Clρ((i,j) ↦ H(Δ(i), Δ(j))).

**Essential preorder with fixed strata.** For the fixed strata write `i ∼ j` when `ρ(i) = ρ(j)`. Deduce `essentialPreorder_iff` by S4.5. The pullback of the essential order is the least preorder containing both the original ties and the Hom and Ext¹ edges between standards.

    ρ(i) Rρ ρ(j)  ⇔  i reaches j by steps k ∼ l or H(Δ(k), Δ(l)).

Here the ties are supplied by the fixed partition. For singleton strata this is the standards criterion used by Conde and Külshammer [CK, proof of Lemma 4.4, p. 18] for left standardly stratified algebras. Their Definition 2.2(1) assumes a partial order on the simple labels. The following proof uses the strict kernel flags of S1.2 and works unchanged when distinct labels are tied.

**Flag restriction.** In an exact category let `M` have a finite flag with factors among `F(k)`, `k ∈ U`. Let `Q(M)` hold. For every `X` with `Q(X)`, assume each epimorphism `X ↠ F(k)` with `k ∈ U` forces `k ∈ V`, and `Q` passes to kernels of deflations from `X` with quotient isomorphic to some `F(k)`, `k ∈ V`. Prove by removing the last factor that the flag can be restricted to `U ∩ V`. Derive two module tests.

- If `M` has a standard flag on `U` and `Hom(M,C(j)) = 0` for `j ∈ U ∩ S`, restrict to `U ∖ S`. A quotient `Δ(j)` maps nontrivially to `C(j)` through its head. Maps from a kernel to `C(j)` extend across each standard quotient by positive Ext orthogonality.
- If `P(i)` has a standard flag on `U`, `i ∈ V`, and `Ext¹(Δ(k),Δ(l)) = 0` for `k ∈ U ∩ V`, `l ∈ U ∖ V`, restrict to `U ∩ V`. An epimorphism to an excluded standard extends across an allowed quotient and remains epic. On `P(i)` it contradicts the simple head. This test needs only the given flag. It works even for trace quotients defined by an arbitrary binary relation after deleting factors with `k ≰ k`, which are zero.

**Deduction.** Assume `B(S)` and take `i ∉ S`, `j ∈ S`. Maps `Δ(i) → Δ(j)` vanish by precomposition with the cover quotient. The first flag test removes `S` from the flag of `P(i)`, hence also from that of `ker(P(i) ↠ Δ(i))`. The kernel has no maps to `Δ(j)`, so `Ext¹(Δ(i),Δ(j)) = 0`. Conversely apply the second test with `V = I ∖ S`. Every remaining factor has zero Hom to `Δ(j)` by hypothesis and to `C(j)` by off-diagonal vanishing. Thus `P(i)` has zero Hom to both. S4.5 gives the equality of relations.

**Application to S4.4.** For the fixed quotient map let `V = {k | ρ(i) Rρ ρ(k)}`. By the formula for standards, no Ext¹ edge leaves `V`. An epimorphism from the standard kernel at `i` to a standard outside `V` would extend to `P(i)`. Restrict the original kernel flag itself by this quotient test. Its labels were already strictly higher in the original preorder, so those retained in `V` are strictly higher for `Rρ`. This gives the flag step in preservation once the trace quotients agree.

*Needs:* §S0.3, §S1.2, §S1.3, §S4.5, Tau Ceti projective flags, Hom and Ext orthogonality and extension of maps across short exact sequences.

### S4.7 Maps and first extensions between proper costandards

Under the same prestandard hypothesis prove `properCostandardLowerSet` for each `S ⊆ I` for which `Δ(j)` and `C(j)` have finite length for `j ∈ S`. With finite length for both families on all labels deduce `generatedByProperCostandards`. The arguments of `H` are reversed.

    B(S)  ⇔  for all i ∉ S and j ∈ S, ¬H(C(j), C(i)).
    Rρ     =  Clρ((i,j) ↦ H(C(j), C(i))).

**Support detection.** For finite-length `M`, take embeddings `L(i) ↪ T(i)` only for `i ∉ S`. Prove `supp M ⊆ S` if `Hom(M,T(i)) = 0` for these `i` and `Ext¹(L(k),T(i)) = 0` for `k ∈ S ∩ supp M` and these `i`. Give induction on finite-length modules with zero as base and a step from the kernel of a simple quotient to the middle term. Specialize it to labeled simple quotients. The Hom test forces the quotient label into `S`, and the Ext test passes the Hom vanishing to the kernel.

**From support to vanishing.** Prove separately, without length assumptions, that `supp Δ(k) ⊆ S` implies `Ext¹(L(k),C(i)) = 0` for `i ∉ S`. Apply the head sequence of `Δ(k)`. Its kernel has no maps to `C(i)` by the essential socle, and the standard has zero first Ext to `C(i)`. Under `B(S)`, induction on the factors of `C(j)` gives the required Ext vanishing. Its Hom vanishing again follows from the essential socle. Only `C(j)` needs finite length in this direction.

**From vanishing to support.** Assume the displayed vanishing. Induct upwards over the original strata. For each `j ∈ S` prove vanishing of `Ext¹(L(j),C(i))` and `Ext²(L(j),C(i))` for all `i ∉ S`, in that order **across the entire stratum**.

- Put `Q(j) = C(j)/L(j)`. Its support is strictly lower and maps from it to excluded `C(i)` vanish. Support detection with `T = C` and the degree-one vanishings at lower strata puts its support in `S`. Thus `Ext²(Q(j),C(i)) = 0` by the degree-two vanishings at lower strata and finite length. The socle sequence now gives degree one for `L(j)` from degree one for `C(j)`.
- For `Δ(j)` the possible labels satisfy `k ≤ j`, including ties. Off-diagonal Hom vanishing and the degree-one result just obtained for all allowed labels there give `supp Δ(j) ⊆ S` by support detection. The kernel of its head projection consequently has zero first Ext to each excluded `C(i)` by finite length. The head sequence and `Ext²(Δ(j),C(i)) = 0` give degree two for `L(j)`.

The socle sequence also gives `supp C(j) ⊆ S`, completing the converse. Apply S4.5. Degree two enters the proof only. The generators have degrees zero and one.

*Needs:* §S1.3, §S4.5, §S4.6, Mathlib finite length and the contravariant Ext sequence, Tau Ceti detection of nonzero Ext on a simple factor.

### S4.8 Comparing presentations and specializing to individual labels

Fix the covers, injective hulls and `ρ`. Let `r,s` be preorders on the same labels and `t` a preorder on `Λ`. Assume only that `s` is prestandardly stratified and that `ρ : (I,s) → (Λ,t)` is monotone. Prove the following bounds on the relation formed using `r`.

- `leOfSameStandards`. If `Δᵣ(j) ≅ Δₛ(j)` for every `j`, then `Rρ(r) ⊆ t` without any length assumption. Transport the standard supports. A nonzero map `P(i) → Cᵣ(j)` forces a factor `Δₛ(j)` in a triangular standard flag for `s` by off-diagonal Hom vanishing for `r`. Thus `i ≤ₛ j`.
- `leOfSameProperCostandards`. If `Cᵣ(j) ≅ Cₛ(j)` for every `j`, then `Rρ(r) ⊆ t`, again without any length assumption. Transport the proper-costandard supports. Put `S = {k | ρ(k) ≤ₜ ρ(j)}`. Apply the following test to `P(j) ↠ Δᵣ(j)` with a standard flag for `s`. For `k ∈ S`, monotonicity gives `supp Δₛ(k) ⊆ S`. For `i ∉ S`, the maps `Δᵣ(j) → Cₛ(i)` vanish by transport and off-diagonal orthogonality for `r`.

**Support on a quotient of a filtered module.** Work with the prestandard presentation `s`. Let `M` be a quotient of a module with a finite standard flag using labels in `U`. Suppose `supp Δₛ(k) ⊆ S` for `k ∈ U ∩ S`. Prove `supp M ⊆ S` if `Hom(M,Cₛ(i)) = 0` for every `i ∉ S` (`quotientSupport`). Take the image flag. Each nonzero factor `Q` is a quotient of some `Δₛ(k)` and retains head `L(k)`. For the last such factor, the composite `M ↠ Q ↠ L(k) ↪ Cₛ(k)` forces `k ∈ S`. Thus `Q` has support in `S`. For `i ∉ S`, prove `Ext¹(Q,Cₛ(i)) = 0` by standard orthogonality and Hom vanishing from the kernel of `Δₛ(k) ↠ Q` by its support. Every map from the preceding flag term to `Cₛ(i)` therefore extends over `M`, so induction applies.

If both preorders are prestandardly stratified, prove equality of their projected relations for any common map `ρ` from isomorphism of either labeled family, without length hypotheses. For standards transport the generators of S4.6. For proper costandards apply the quotient argument in both directions with `S = {k | ρ(k) Rρ(s) ρ(j)}`. The bound on `supp Δₛ(k)` for `k ∈ S` follows from transitivity, even for a nonmonotone map. On fixed strata the common relation recovers the essential order. S4.4 gives preservation and leastness on that partition. S4.9 treats leastness among all prestandard presentations of the same standards.

**Singleton strata.** For a standardly stratified partial order take `ρ = id`. Prove `singletonRelation`, identifying the relation with the library's `essentialLE` using ordinary costandards. Indeed `C(j) ↪ ∇(j)`. Conversely a nonzero map `P(i) → ∇(j)` forces a factor `Δ(j)` in a standard flag by off-diagonal Hom vanishing. The map from that factor to `C(j)` through its head extends from the corresponding flag term to `P(i)` by Ext¹ orthogonality. This proves equality of supports without identifying the two modules.

Deduce `singletonStandards` for standardly stratified partial orders, in particular for quasihereditary orders. Independently, division endomorphism rings of standards on a partial order give `C(j) ≅ ∇(j)` and thus the same comparison of relations even without the flag hypothesis. In the quasihereditary case use these isomorphisms to deduce `quasihereditaryCostandards`, the formula with `H(∇(j), ∇(i))` under finite length of the standards and ordinary costandards.

Mazorchuk's result in [Kül, Lemma 43] gives the standards formula for finite-dimensional quasihereditary algebras. For the extension to finite-dimensional left standardly stratified algebras, [CK, Definition 2.5] uses precisely the two supports of S4.1 and [CK, proof of Lemma 4.4] gives the Hom and Ext¹ description. The exact Borel hypotheses of that lemma concern its application. In [Kül, Definition 42] the second generator is occurrence of `Δ(j)` in a flag of `P(i)`. The flag argument above identifies it with `i ∈ supp C(j)`, in agreement with weighted reciprocity in S1.3. Reflexive closure absorbs diagonal maps. The arguments in S4.5–S4.8 give the extension to preorders, the comparisons and the reversed formula.

*Needs:* §S4.5, §S4.6, §S4.7, Tau Ceti off-diagonal Hom vanishing, the ordinary essential relation and the division-endomorphism comparison.

**Check.** Take the path algebra over a field of the disjoint arrows `a → b` and `b′ → c`, with left projectives spanned by paths starting at the vertex. Order the labels by `a < b ∼ b′ < c`. All standards are simple. The radicals of `P(a)` and `P(b′)` are `L(b)` and `L(c)` respectively, giving the two off-diagonal Ext¹ edges. The proper costandards at `b,c` are `P(a),P(b′)`, and at `a,b′` they are simple. The head projections `C(b) ↠ C(a)` and `C(c) ↠ C(b′)` give the same edges after reversal. No path joins `a` to `c` on labels, but projection identifies the middle vertices, so `ρ(a) Rρ ρ(c)`.

### S4.9 Canonical strata when the partition may vary

Fix the labeled projective covers of S4.5 and a prestandardly stratified preorder `r`. Write `Δ(i) = Δᵣ(i)` and `K(i) = ker(P(i) ↠ Δ(i))`. Allow the strata to change. A preorder `s` presents the same structure on these labels if it is prestandardly stratified and `Δₛ(i) ≅ Δ(i)` for all `i` (`presents`). Equivalently, among prestandard presentations require equality of the full classes `𝓕(Δ)` of standard-filtered modules (`standardFiltered`, `presents_iff_filtered`). The standards argument uses finite kernel flags and needs neither injective hulls nor finite length.

**All presentations.** Write `M` for the nonzero Hom relation on standards, `X` for the nonzero Ext¹ relation and `q*` for reflexive transitive closure. Prove `presents_iff`.

    i M j  ⇔  Hom(Δ(i), Δ(j)) ≠ 0,       i X j  ⇔  Ext¹(Δ(i), Δ(j)) ≠ 0.
    s presents the same structure  ⇔  M ⊆ ≤ₛ and X ⊆ <ₛ.

These are the weak and strict inequalities of S1.1. Compare [MSX, Proposition 2.3 and Definition 3.1] over Artin algebras. For necessity, precompose a nonzero map with the cover quotient. A nonzero extension gives a nonzero map `K(i) → Δ(j)`. Some flag factor `Δ(k)` maps nontrivially to `Δ(j)`, forcing `i < k ≤ j` in that presentation.

For sufficiency, append `Δ(i)` to the given flag of `K(i)`. Every factor of this flag of `P(i)` has label reachable from `i` by `X` alone. Otherwise take the last unreachable factor `Δ(k)` in the ascending flag. Its quotient map extends over every higher term since `Ext¹(Δ(l), Δ(k)) = 0` for every reachable `l`. The resulting epimorphism `P(i) ↠ Δ(k)` forces `i = k` by simple heads. Thus each kernel factor is reached by a nonempty path and lies strictly above `i` for `s`.

- If `P(k) → Δ(i)` is nonzero, some factor `Δ(l)` of `P(k)` maps nontrivially to `Δ(i)`. Hence `k X* l M i`, so `k ≤ₛ i`. The trace defining `Kₛ(i)` therefore lies in `K(i)`.
- For each factor `Δ(k)` of `K(i)`, lift `P(k) ↠ Δ(k)` into the corresponding flag term. Its image lies in `Kₛ(i)` since `i <ₛ k`, and together with the preceding term generates that term. Induction gives `K(i) ⊆ Kₛ(i)`. The same flags now work for `s`.

**Least presentation and forced ties.** Prove that `G = (M ∪ X)*` is the least presentation by inclusion and agrees with `minimalPreorder D` (`leastPresentation`, `minimalPreorder_eq`). Every presentation contains `G`. Each `X` edge stays strict in `G` because `G ⊆ r`. No cycle can contain such an edge. Call a tie in every presentation a `forcedTie`. Use `mutuallyReachable` for paths in both directions. Prove `forcedTie_iff_minimal` and `forcedTie_iff_hom`.

    i ∼ₛ j for every presentation s  ⇔  i G j and j G i  ⇔  i M* j and j M* i.

Thus the strongly connected components of `M` give the finest possible strata, all realized simultaneously. A path requires a nonzero map at each step, even if the composite vanishes. A standardly stratified presentation on individual labels exists exactly when every component is a singleton. With injective hulls, S4.6 at `ρ = id` gives `G = R_id` (`minimalPreorder_eq_support`). To retain the original ties `T`, take `(G ∪ T)*`. This lies in `r`, keeps exactly those ties and is the pullback in S4.4 by S4.5.

**Proper costandards.** With injective hulls and both families of finite length, prove `forcedTie_iff_ext`. The same strata are the strongly connected components of the arrows `Ext¹(C(i), C(j)) ≠ 0`. Indeed S4.7 at the identity generates `G` by reversed Hom and Ext¹ arrows. A nonzero map `C(j) → C(i)` for distinct labels kills `L(j)` and its image contains `L(i)` by essentiality. Thus `i <ᵣ j` by strict support of `C(j)/L(j)`. These reversed Hom edges lie on no cycle, and reversing all remaining arrows preserves the components.

**Exact equivalence.** Extend the left-hand convention of [CK, Definition 2.3] to prestandard structures. Equip `𝓕(Δ)` with its inherited exact structure (`filteredExact`) and regard each standard as an object there (`standardInFlags`). Prove that an exact equivalence of these categories matches the standards up to relabeling and transports `G` and its strata (`exactEquiv_relabels`). The simple objects for this exact structure are precisely the standards. A longer flag gives a proper nonzero admissible subobject. A nonzero admissible quotient of `Δ(i)` has a last standard quotient `Δ(j)`. Precompose the resulting epimorphism with `P(i) ↠ Δ(i)`. Uniqueness of standard quotients gives `i = j` and cancellation shows `Δ(i) → Δ(j)` is invertible. Fullness and extension closure identify first extensions with ambient ones. An exact equivalence preserves and reflects nonzero maps and nonsplit conflations. Only invariance is claimed, with no converse from the preorder alone.

*Needs:* §S0.1, §S0.2, §S0.3, §S1.2, §S4.5, §S4.6, §S4.7, Tau Ceti comparison of standards, least adapted preorders and exact equivalences.

**Check.** The tie `b ∼ b′` of S4.8 splits. For a forced tie take the quiver `a → b → c → a` with an isolated vertex `d`. Over a field, take its path algebra modulo all paths of length two. Start with one stratum. Then `Δ = P` and `C = L`. Off-diagonal Hom arrows between standards reverse the cycle. Every composite of two such arrows vanishes. Ext¹ between standards vanishes, while Ext¹ between proper costandards follows the cycle. The least presentation has two incomparable strata `{a,b,c}` and `{d}`.

### S4.10 When every order is adapted

Fix labeled projective covers over a ring as in S4.9. Write `d` for equality on `I` and `u` for the preorder in which all labels are equivalent. Use `IsAdapted` for preorders. In S0.5's test take an essential epimorphism onto `L(i)` and an essential monomorphism from `L(j)`. Detect a simple subquotient `L(k)` by a nonzero map from `P(k)`. Prove the following equivalences without assuming a stratification.

    Every partial order on I is adapted
    ⇔ every preorder on I is adapted
    ⇔ d is adapted
    ⇔ P(i) is supported on {i} for each i
    ⇔ the least preorder presenting the standards of u is d.

**Deduction.** Every preorder contains `d`, so apply monotonicity of adaptedness. At `d` there are no strictly higher labels, hence the pseudostandard is `P(i)`. The comparison in S0.5 is invertible exactly when `Hom(P(j), P(i)) = 0` for all `j ≠ i` (`isAdapted_bot_iff_supportedOn`, compare [RR, Lemma 2.10, (2) and (4)] for partial orders over a field). At `u` all standard kernels vanish, so this is a prestandard presentation with `Δ = P`. Its least preorder in S4.9 is generated by the nonzero maps between projectives alone. It equals `d` exactly under the same vanishing condition (`forall_isAdapted_iff_minimalPreorder_eq`). Then every preorder has zero standard kernels and presents this family.

**Artin algebras.** For an Artin algebra `A` over `R`, prove that each of the following is also equivalent to the conditions above.

- Every composition factor of `P(i)` is isomorphic to `L(i)`, for every `i`.
- `Ext¹_A(L(i), L(j)) = 0` for all distinct `i, j`.
- Each block of `A` has exactly one simple class. Equivalently, each primitive idempotent of the center acts as the identity on exactly one `L(i)`.
- `A` is Morita equivalent over `R` to a finite product of local Artin `R`-algebras, allowing the empty product for the zero ring.

For the first test use S0.2. For the second, the proper costandards at `u` are the simples. By S4.7 and S4.9 the least preorder is generated by the reversed Ext¹ arrows between simples, since all off-diagonal Hom groups between simples vanish. Test equality of the whole relation with `d`. Singleton strongly connected components alone allow arrows between different components.

For the block test, group the indecomposable summands of the left regular module by their isomorphism types `P(i)`. Vanishing of maps between different groups makes their projections central in `End_A(A) ≅ Aᵐᵒᵖ`. Each projection is primitive in the center since its factor is a matrix ring over the local ring `End_A(P(i))`. The corresponding block has only the simple quotient class `L(i)`. Conversely the central idempotents split every module, so an indecomposable projective and all its factors lie in the block of its head.

For the Morita equivalence, take one copy of each `P(i)`. The resulting progenerator has opposite endomorphism algebra `∏ᵢ End_A(P(i))ᵐᵒᵖ`. Conversely each local factor has one simple class, extensions across factors split, and Morita equivalences preserve simple classes and extensions.

**Semisimplicity.** Prove the following equivalences for the same Artin algebra.

    A is semisimple
    ⇔ every partial order on I makes A quasihereditary
    ⇔ d makes A quasihereditary
    ⇔ some partial order makes A quasihereditary and every preorder is adapted.

In the semisimple case `P(i) ≅ L(i)` for every label, so the kernel flags are empty and Schur's lemma gives division endomorphism rings. Quasiheredity for `d` implies adaptedness for `d` by S2.2. Under universal adaptedness the standards for any quasihereditary presentation are `P(i)`, with only `L(i)` as a composition factor. By [FKR, Proposition 2.13] its multiplicity is one. Equivalently, if the cover were longer, composing its head projection with an embedding of the head into the socle would contradict the division endomorphism condition. Thus every simple is projective and every composition series of the regular module splits. Compare S8.3, where restricting the universal quantifier to adapted partial orders characterizes heredity.

*Needs:* §S0.2, §S0.5, §S1.2, §S2.2, §S4.7, §S4.9, ArtinAlgebras §§0.1, 0.4, 2.3 and 7.1, Mathlib discrete partial order and Morita equivalence, Tau Ceti adapted preorders, projective support and primitive idempotents.

**Checks.** For `𝕜[ε]/(ε²) × 𝕜` both projective covers have singleton support, yet the first has length two and gives a nonsplit self-extension. Every preorder is adapted and no partial order gives quasiheredity. Compare the one-label example in [RR, Example 3.12]. For the one-arrow algebra of S0.5, the least presentation of `P` has a strict comparison and singleton strata. Both linear orders are adapted and the discrete order fails the test.

## Layer 5: Ringel duality and tensor products

**S5.1 — Duality.** Set `B = End_A(T)^op`. Prove `B` is quasihereditary on the opposite order; construct the exact equivalence `Hom_A(T, −) : 𝓕_A(∇) ≃ 𝓕_B(Δ)`, its inverse and its effect on distinguished objects. Prove double Ringel duality up to Morita equivalence and compatibility with equivalent orders. Apply TiltingTheory T3 to the characteristic tilting module and prove that the resulting bounded derived equivalence restricts to this filtered equivalence. This derived statement is confined to the finite setting. [KK, §3; AHLU, Theorem 2.6, for the filtered comparison in the totally ordered field case.]

**S5.2 — Ringel duality for stratified algebras.** For standardly stratified finite-dimensional algebras with a total order on simple labels, construct `B = End_A(T)^op`, with opposite order. Prove

    Hom_A(T, −) : 𝓕_A(∇̄) ≃ 𝓕_B(Δ̄),
    D Hom_A(−, T) : 𝓕_A(Δ) ≃ 𝓕_B(∇),

including exactness, inverses and the images of the labeled filtration factors. Here `D` is finite-dimensional vector-space duality with its induced module actions. Prove that `B^op` is standardly stratified, and recover `A` up to Morita equivalence by the cotilting/opposite-side construction. [AHLU, Theorem 2.6.] Implement the arbitrary-field dimension adjustments stated in that source, retaining division endomorphism rings. For genuine preorders prove the corresponding prestandard statements over an algebraically closed field using [Fri04, Theorem 1 and Proposition 1; Fri07], with S1.2's terminology translation. The standard stratification of `B` itself is an additional property tested in S5.3. Recover S5.1 when the strata are semisimple singletons.

**S5.3 — Proper stratification and two-step tilting.** Keep the characteristic modules `T` and `C` distinct, with their descriptions from S1.3. The finitistic-dimension invariant is supplied by TiltingTheory T0.3; the additional estimates in S6.1–S6.2 are not prerequisites here. For a standardly stratified finite-dimensional algebra put

    S(i) = Tr_{⨁_{j < i} T(j)} T(i),    N(i) = T(i)/S(i).

Prove that `B = End_A(T)^op` is properly stratified exactly when every `S(i)` belongs to `𝓕(N)`, equivalently every `T(i)` does. Prove that the class of properly stratified algebras with `add T = add C` is preserved by Ringel duality. [FM, Theorems 3 and 5.] For genuine preorders use strict lower strata in the trace and prove the weak-proper versions of [Fri04, Theorems 2–3]. Include [Fri04, §6.1]'s counterexample to preservation without the criterion.

When `B` is properly stratified, pull its characteristic tilting module back through S5.2's first filtered equivalence to obtain `H`. Prove that `H` is a classical tilting module in TiltingTheory T2.1's finite-projective-dimension sense. Prove that the modules of finite projective dimension are exactly those with a finite `add H`-coresolution, that this category is contravariantly finite, and that

    findim A = pd_A H.

Define the two-step dual `A^(2) = End_A(H)`, with ordinary composition. Prove that `A^(2)` is standardly stratified, its Ringel dual is Morita equivalent to `B^op`, and repeating this two-step construction recovers `A` up to Morita equivalence. Track the actions explicitly: `D Hom_A(−, H)` takes values in left `(A^(2))^op`-modules and restricts to an exact equivalence between the finite-projective-dimension category of `A` and the finite-injective-dimension category on that side. [FM, Proposition 9, Proposition 14, Theorems 17–18 and 29, and Proposition 30.] The singleton-stratum results use the source's stated arbitrary-field extension, with division-dimension corrections.

For the preorder version retain [Fri04]'s algebraically closed field assumption and require `B` to be weakly properly stratified. For the finite-projective-dimension coresolution theorem, contravariant finiteness, the finitistic-dimension equality and the restricted two-step equivalence, impose in addition `findim A(λ) = 0` for each stratum algebra

    A(λ) = End_A(⨁_{ρ(i) = λ} Δ(i))^op.

This is [Fri04, §4.2, condition (1)], with the endomorphism convention translated; it is automatic for singleton strata because these algebras are local. The construction and tilting property of `H`, and the two-step algebra comparison, precede that extra condition. [Fri04, Proposition 4, Theorems 4–5 and 7, and Proposition 7.] State these separate hypothesis sets on the respective theorems.

**S5.4 — Tensor products.** Let `A` and `B` be split finite-dimensional quasihereditary algebras over the same field `𝕜`. Equip `I_A × I_B` with componentwise order. Prove split quasiheredity of `A ⊗_𝕜 B` and the labeled identifications

    X_{A⊗B}(i,j) ≅ X_A(i) ⊗_𝕜 X_B(j)    for X = L, P, I, Δ, ∇, T.

Construct the projective standard flags by tensoring and refining the two projective-cover sequences; use finite-dimensional duality for costandards and injectives, and the filtration/Ext tests for tiltings. Prove the required simple-label classification from split semisimple quotients and nilpotent radicals. For chosen basic characteristic tilting generators prove the algebra isomorphism

    R(A ⊗_𝕜 B) ≅ R(A) ⊗_𝕜 R(B),    R(A) = End_A(T_A)^op,

using the finite-dimensional Hom–tensor comparison. With other additive generators state the result up to Morita equivalence. Supply the Hom and Ext tensor comparisons needed by these proofs over a field. [Ch, §2, especially its opening structural-module identities and Proposition 4.] The source assumes an algebraically closed field; the argument specified here is the split arbitrary-field extension. Arbitrary nonsplit tensor products require additional separability and label analysis and are outside this target. This is the ungraded tensor-product theorem; no wreath-product or Koszul results are included.

## Layer 6: Filtration dimensions and strong quasiheredity

**S6.1 — Good filtration dimensions.** For a standardly stratified Artin algebra with singleton strata, define `∇̄`-filtration dimension of a finitely generated module `M` as the least `d ≥ 0` admitting an exact coresolution `0 → M → X₀ → ⋯ → X_d → 0` with `X_i ∈ 𝓕(∇̄)`. Use the native homological-dimension convention for the zero object and for infinity, and prove compatibility with this least-length definition. Prove finiteness, the dimension-shifting inequalities for short exact sequences, and the tests

    ∇̄-fd(M) ≤ d ⇔ Ext_A^q(Δ(i), M) = 0 for all q > d and i ∈ I
                ⇔ Ext_A^q(T, M) = 0 for all q > d.

Distinguish the supremum over all finitely generated modules from the value on the regular module before proving

    sup_M ∇̄-fd(M) = pd_A T = ∇̄-fd(_A A) = T-codim(_A A).

Here `T`-codimension uses finite coresolutions by `add T`. [ZC, Definition 1.2, Lemma 1.3, Proposition 2.1 and Theorem 2.5.]

For a properly stratified algebra use S1.3's characteristic cotilting module `C` with `add C = 𝓕(Δ̄) ∩ 𝓕(∇)`. Prove the dual statements for finite `𝓕(Δ̄)`-resolutions and `id_A C`, using Artin duality. In the quasihereditary specialization proper objects are ordinary objects and `C = T`; prove

    max{pd_A T, id_A T} ≤ gldim A ≤ pd_A T + id_A T.

[ZC, Theorem 2.7 and Corollaries 2.8–2.11.] [Par] develops good filtration dimensions for Schur algebras. S6.1 uses [ZC] for the general dimension formulas.

**S6.2 — Little finitistic dimensions.** Use TiltingTheory T0.3's little finitistic dimensions and its Artin-duality comparison. For a nonzero finite-dimensional algebra over an arbitrary field, standardly stratified for a total order on its `n` individual simple classes, prove

    findim A ≤ 2n − 2,    findim A^op ≤ 2n − 2.

The pointwise statement `projectiveDimension_bounds_of_standardlyStratified` bounds finite projective dimensions in both `FGModuleCat A` and `FGModuleCat Aᵐᵒᵖ` from the given left standard stratification. Projective dimension is computed in the ambient module category on each side. Taking suprema gives the displayed bounds. Implement the primitive-idempotent/projective-ideal induction and its quotient dimension estimates, using [AHLUfd, Theorems 2.1–2.2 and 3.1] and translating the source's right-module convention. Morita reduction removes its convenience assumption that the algebra is basic. A partial-order version requires the order-refinement comparison before applying this theorem. The number `n` counts simples, not arbitrary preorder strata; S1.2's one-stratum case is not a hypothesis for this bound.

For a properly stratified Artin algebra with `add T = add C`, prove the additional bound `findim A ≤ pd_A T + id_A T` [ZC, Theorem 2.10]. Use TiltingTheory T1–T2's approximation machinery where applicable and compare this estimate with S6.1's quasihereditary specialization. The sharper two-step formula and contravariant finiteness under its hypotheses are S5.3; finiteness of the numerical supremum alone is not used to infer contravariant finiteness.

**S6.3 — One-sided strong quasiheredity.** For a quasihereditary Artin algebra with its specified order, define left strong quasiheredity by `pd_A Δ(i) ≤ 1` for every `i`. Define right strong quasiheredity by the corresponding condition on `A^op`, with the same labels and order; equivalently, `id_A ∇(i) ≤ 1`. Prove the equivalences between left strong quasiheredity, every object of `𝓕(Δ)` having projective dimension at most one, `pd_A T ≤ 1`, and closure of `𝓕(∇)` under quotients. Include the description `𝓕(∇) = Gen T`, where `Gen` uses quotients of finite sums. Derive these from TiltingTheory T2.2's general tilting identities and the filtration API here, following [DR92, Lemma 4.1 and §5; R10, Appendix A1].

For a nonzero left strongly quasihereditary Artin algebra, take a layer function on the simple classes. Each projective-cover kernel is a sum of projectives with strictly higher layers, and every radical factor of the standard has strictly lower layer. Number the occupied layers consecutively from 1 to `m`. Prove that a simple in layer `r` has projective dimension at most `r`, hence `gldim A ≤ m` [R10, §4, Proposition]. For the given partial order, use the number of labels in a longest chain ending at each label as its rank. The projective kernel of the standard quotient has a flag by strictly higher standards, and the standard radical has composition factors of strictly lower rank. In the exact sequence from the projective kernel through the radical of the cover to the radical of the standard, induction on rank gives the same bound for each simple. Thus the height of the label poset bounds global dimension, and the number of simples is a further bound. Apply the opposite-algebra comparison for the right-hand version. If the same order is strong on both sides, prove `gldim A ≤ 2`. Prove that Ringel duality exchanges the two one-sided strong conditions, with opposite order. [R10, Appendix A2.] The converse recognition for global dimension two is S8.4 and permits two different orders.

**S6.4 — Strong heredity chains and rejective subcategories.** Strengthen a descending heredity chain `A = J₀ ⊃ ⋯ ⊃ J_n = 0` by requiring each `J_i`, as an ideal of the original algebra `A`, to be projective on the specified side. Prove its equivalence with the corresponding one-sided strong quasihereditary structure, allowing refinement to a complete chain. This projectivity over `A` is stronger than projectivity of successive heredity factors over quotient rings. [Tsu, Definition 3.1 and Proposition 3.7.]

Use TiltingTheory T4's rejective subcategories, factorization ideals and total rejective chains. In the category of finitely generated projective left modules, prove that `AeA` is projective as a left `A`-module exactly when `add(Ae)` is right rejective. Deduce the correspondence between left strong heredity chains and total right rejective chains, and the dual correspondence for right strong heredity chains. Transport [Tsu, Definitions 3.11 and 3.19, Propositions 3.12 and 3.16, and Theorem 3.22] from its right-module convention. Categorical monomorphisms and epimorphisms in a projective subcategory require explicit comparison with ambient module maps; do not identify them by definition. This target owns the projective-ideal and strong-heredity comparisons required for S8.4; the abstract rejective-category interface is supplied by TiltingTheory T4.

## Layer 7: Compatible idempotents, recollements and derived categories

S7.1 uses finite-dimensional algebras over an arbitrary field. S7.2–S7.3 use Artin algebras; S7.4 states its own coefficient and finiteness hypotheses.

**S7.1 — Essential-order truncation.** Relate lower ideals and upper coideals for the essential order to standardly stratified quotient and corner algebras. For a sum `e` of pairwise orthogonal primitive idempotents, prove the criterion that `AeA` occurs as a step of the standard stratification of some order presenting the same labeled standard modules exactly when its support is an upper coideal for the essential order. The quantifier matters: for the path algebra of `1 → 2` with `1 < 2` the essential order is `1 < 2`, yet `Ae₁A` is a heredity ideal for the inequivalent order `2 < 1` although `{1}` is not an upper set. Build the resulting module-category recollement, identify its standard/proper-costandard objects and its restriction to the relevant filtered categories. State explicitly which ideals/corners inherit quasiheredity. [CK, §3.]

Supporting references for stratifying ideals and the ordered quotient/corner arguments are [ADL00, Proposition 1.4 and Theorem 1.5] and [ADL11, §§2–3, especially Theorem 3.2]. Their orders are fixed total orders; the essential-order criterion is supplied by [CK].

Use [APT, §1, Proposition 1.3 and Theorem 2.1] for the underlying homological ideal theory. For `J = AeA`, strong idempotence means that the canonical maps `Ext_{A/J}^n(X,Y) → Ext_A^n(X,Y)` are isomorphisms for all `n ≥ 0` and finitely generated `A/J`-modules `X, Y`. Distinguish this from `J² = J`. Theorem 2.1 characterizes strong idempotence by a projective resolution of `J` with terms in `add(Ae)`; [ADL00, Proposition 1.4] and [ADL11, Definition 2.1] provide the stratifying-ideal comparison.

**S7.2 — Highest weight recognition by homological recollements.** For an Artin algebra `A`, prove that `A-mod` is a finite highest weight category if and only if there is a finite chain of Serre subcategories `0 = 𝒞₀ ⊂ 𝒞₁ ⊂ ⋯ ⊂ 𝒞_n = A-mod`, with each inclusion part of an abelian recollement whose quotient is `D_i-mod` for a division ring `D_i`, and whose inclusion induces isomorphisms on all Ext groups. Specify all six abelian functors and adjunctions. Recover `Δ(i)` as the image of the regular left `D_i`-module under the left adjoint, followed by inclusion into `A-mod`; identify `𝒞_i` with the Serre category generated by `Δ(1), …, Δ(i)`. Conversely, choose a linear extension of a highest weight order and construct this chain. Prove that the inclusion, its left adjoint, the left standardization functor and the quotient functor restrict to exact functors on the standard-filtered categories. The criterion includes the chosen abelian categories and homological inclusions; a decomposition of a triangulated category alone is not its hypothesis. [KR17, Definition 2.3, Lemma 3.2, Theorem 3.4 and Remark 3.5(3).]

For the forward construction use S2.1–S2.2 and the strong-idempotence comparison above. For the converse, lift the projective generators inductively by universal extensions, using the Ext-finiteness supplied by the Artin hypotheses, and verify the triangular standard flags. This is the Artin specialization of [KR17, Theorem 3.4]; retain the division rings rather than replacing them by the coefficient field.

**S7.3 — Bounded derived recollements along a heredity chain.** At a primitive heredity step in a quasihereditary Artin algebra, put `J = AeA`, `B = A/J` and `D = eAe`, with `D` a division ring. Construct the recollement of `Dᵇ(B-mod)`, `Dᵇ(A-mod)` and `Dᵇ(D-mod)`. For left modules, identify `i_*` with restriction along `A → B`, `j^*` with `e(−)`, and the four adjoints with

    i^* = B ⊗_A^𝐋 (−),    i^! = 𝐑Hom_A(B, −),
    j_! = Ae ⊗_D^𝐋 (−),   j_* = 𝐑Hom_D(eA, −).

Record the bimodule actions, construct the adjunction isomorphisms, prove full faithfulness of `i_*, j_!, j_*`, and construct the two distinguished triangles from the units and counits. Prove preservation of bounded complexes with finitely generated cohomology using the Artin hypotheses and S2.3's finite homological dimensions. Iterate through the chain, separating simple blocks of semisimple factors and applying Morita equivalence to obtain division-ring factors. Identify their regular modules under the successive left and right adjoints with standards and costandards in the relevant Serre subcategories. Relate `D_i` to `End(Δ(i))^op`; the factors are `Dᵇ(𝕜-mod)` only in the split field specialization. Compare degree-zero functors with S7.2. [KR17, Remark 3.5(4); PS88 for the foundational derived viewpoint.]

Reuse the generic triangulated recollement interface in EtaleDualityAndPerverseSheaves §2.2. Instantiate TiltingTheory T3.1's generic Artin-bimodule tensor/Hom constructions with the bimodules `B`, `Ae`, and `eA`, using its opposite-side forms for the right adjoints. This target proves the heredity-specific homological bounds, full faithfulness and recollement triangles; it does not reconstruct the generic adjunction. An idempotent ideal without the homological hypotheses does not supply these conclusions.

**S7.4 — Standards and strictly full exceptional sequences.** For a finite sequence `(E₁, …, E_n)` in an abelian category, define exceptionality by division endomorphism rings, vanishing of `Ext^p(E_i, E_i)` for `p > 0`, and vanishing of `Ext^p(E_i, E_j)` for `i > j` and `p ≥ 0`. Define fullness as generation of the bounded derived category as a triangulated category, and strict fullness as the assertion that the inclusion of the extension-closed exact category `𝓕(E₁, …, E_n)` induces a triangle equivalence on bounded derived categories. For a quasihereditary Artin algebra prove

    Dᵇ(𝓕(Δ)) ≃ Dᵇ(A-mod),

using finite resolutions by projectives inside `𝓕(Δ)`, and prove that the standards, in a linear extension of their order, form a strictly full exceptional sequence. [KR17, Definition 5.1, Lemma 5.5 and Proposition 5.7.]

For the converse comparison, let `R` be a commutative Artinian ring and `𝒞` an `R`-linear abelian category with `Hom_𝒞(X,Y)` and `Ext¹_𝒞(X,Y)` finite over `R` for all objects. Prove that a sequence in `𝒞` is strictly full exceptional if and only if a triangle equivalence `Dᵇ(𝒞) ≃ Dᵇ(𝒞′)`, for a finite highest weight category `𝒞′`, carries it to the standard sequence. Construct a projective generator `P` of `𝓕(E)` by universal extensions, the quasihereditary Artin algebra `End_𝒞(P)^op`, and the comparison through its standard-filtered category. Include the exact-category derived functor induced by each filtered equivalence. [KR17, Theorem 5.2 and Lemma 5.8.] The conclusion supplies a highest weight heart `𝒞′`; it does not assert that the original heart `𝒞` is highest weight. Strict fullness is essential: [KR17, Examples 5.9–5.10] distinguishes it from fullness.

## Layer 8: Recognition of the principal examples

**S8.1 — Recognition from Verma flags.** Work over `ℂ` with a finite-dimensional semisimple Lie algebra and a triangular decomposition. The input is a Hom-finite abelian length category realizing a generalized central-character summand of BGG category `𝒪`, with a finite complete set of distinct simples `L(λ)`, projective covers, and an exact restricted duality fixing the simples. Use the root order, with `μ ≤ λ` if `λ − μ` is a nonnegative integral combination of simple roots. Given Verma modules `M(λ)` with simple head `L(λ)`, scalar endomorphisms and support at weights `≤ λ`, assume epimorphisms `P(λ) → M(λ)` whose kernels have finite flags by `M(ν)` for `ν > λ`. Prove that these data identify the summand as a finite split highest weight category. For a lower-supported quotient of `P(λ)` the restriction to the kernel vanishes: each higher flag factor has simple head outside the allowed set. Thus `M(λ)` is the trace standard. Apply S2.2 and dualize to identify the costandards with the restricted dual Vermas. The direct sum `P` of the covers is a projective generator. Transport the structure to finite modules over `End(P)^op` using `Hom(P, −)`, and restrict it to each indecomposable block using the block projections. Central-character summands may decompose. Finite length here concerns objects in the category, including Verma modules of infinite vector-space dimension. [CPS88, Example 3.3(c) and Theorem 3.6.]

**Rank-one check for S8.1.** Over a field `k` take the quiver `1 —i→ 2 —p→ 1`, with `pi = 0`; products act from right to left. For left modules `P_j = Be_j` has a basis of paths starting at `j`. Compute `P₁ = ⟨e₁, i⟩` and `P₂ = ⟨e₂, p, ip⟩`. Right multiplication by `p` identifies `P₁` with `rad P₂`. For `2 < 1` this gives `Δ₁ = P₁, Δ₂ = L₂`, scalar standard endomorphisms and the strict kernel flag for `P₂`. The factor `L₂` of `Δ₁` forces the entire essential order. Reversal of paths followed by interchanging the arrows fixes the vertices and the relation, giving the opposite-algebra comparison. Over `ℂ` this is the algebra in Stroppel's presentation of the principal `sl₂` block: vertex 1 labels the dominant Verma of highest weight `0`, vertex 2 the simple Verma of highest weight `−2`. Under that presentation compute the two projective Verma flags and dualize them. [Stroppel, §5.1.1](https://www.math.uni-bonn.de/ag/stroppel/Quivers.pdf#page=8).

**S8.2 — Schur algebras are quasihereditary.** For every field `𝕜`, `n ≥ 1` and `r ≥ 0`, prove that the native Schur algebra `S = S_𝕜(n,r)` is split quasihereditary. Its labels are partitions of `r` with at most `n` parts, ordered by `μ ≤ λ` when `λ` dominates `μ`; its trace standards are the Weyl modules `W_λ`, and its costandards are their transpose duals. Use the tensor-centralizer comparison and polynomial-module equivalence of ModularSchurWeyl Layer 0, the weight idempotents of Layer 1, and the Weyl/induced-module identifications of Layer 2. The simple heads, their exhaustion, the highest-weight support and transpose duality are those of ReductiveGroups §§10B and 10D under these identifications. [K21, Theorem 8.6.6 and Lemma 8.6.15.]

Construct the projective Weyl presentations needed for this theorem. Put `V = 𝕜ⁿ`. For a partition `λ`, padded with zeros, the weight idempotent `e_λ` gives the projective `Q_λ = S e_λ`. Identify it with `Γ^{λ₁}V ⊗ ⋯ ⊗ Γ^{λ_n}V`, where `Γ^a V = (V^(⊗a))^{𝔖_a}` denotes symmetric tensors. Indeed, the weight space `e_λ(V^(⊗r))` is the permutation module for the Young subgroup `𝔖_{λ₁} × ⋯ × 𝔖_{λ_n}`; restriction of centralizer maps identifies `S e_λ` with maps from this permutation module to tensor space, hence with the subgroup invariants. The transpose dual of the exterior-to-symmetric map in ModularSchurWeyl Layer 2 gives the canonical epimorphism `q_λ : Q_λ ↠ W_λ`. In particular `Hom_S(Q_λ,M) ≅ e_λ M`; the one-dimensional highest-weight space of `W_λ` gives `End_S(W_λ) = 𝕜`.

Prove that `ker q_λ` has a finite filtration by `W_μ` with `μ > λ`. For this step construct the Cauchy filtration of `Γ^r(U ⊗ V)` for finite-dimensional vector spaces `U,V`. For each partition `μ`, pair the tensor factors to map `Γ^{μ_i}U ⊗ Γ^{μ_i}V` into `Γ^{μ_i}(U ⊗ V)`, then use divided-power multiplication to obtain `ψ_μ : Γ^μ U ⊗ Γ^μ V → Γ^r(U ⊗ V)`. Set `F_μ = Σ_{ν ≥_lex μ} im ψ_ν`, using decreasing lexicographic order, which extends dominance. Prove that the successive factors are `W_μ(U) ⊗ W_μ(V)` and compare the factor maps with the supplied exterior/symmetric models. Taking the `λ`-weight summand for `U = 𝕜ⁿ` gives a filtration of `Q_λ` with factors `W_μ(V)` of multiplicity `dim_𝕜 W_μ(𝕜ⁿ)_λ`. The semistandard basis gives zero multiplicity unless `μ ≥ λ` in dominance and multiplicity one at `μ = λ`; identify this last quotient with `q_λ`. These filtration and comparison statements are part of S8.2's proof. Follow [K21, Theorems 8.4.6 and 8.4.11, Proposition 8.5.12], using the supplied bases to prove the factor-map isomorphisms without assuming quasiheredity.

Pass from `Q_λ` to the projective cover `P(λ)` of `L(λ)`. The head and support conditions give directed Hom; the constructed presentations give directed degree-one Ext. S1.1 then gives summand closure for flags by the higher Weyl modules. The simple head of `W_λ` makes `P(λ) ↠ W_λ` a projective cover; split it off `q_λ` over `W_λ`. Its kernel is a summand of `ker q_λ`, hence has the required higher Weyl flag. The trace argument of S8.1 identifies `W_λ` with the trace standard. Apply S2.2 and transpose duality to obtain the asserted quasihereditary structure and costandards.

**Checks.** At `r = 0`, `S_𝕜(n,0) = 𝕜` with its single standard `𝕜`. For `n = r = 2` in characteristic two, the projective presentation at `(1,1)` is `0 → Γ²V → V ⊗ V → ⋀²V → 0`; the higher standard is `W_(2) = Γ²V`, of dimension three, and `W_(1,1) = ⋀²V` is the determinant line. Thus the Weyl standard at `(2)` uses symmetric tensors, while its costandard uses the symmetric-power quotient.

*Needs:* S0.1–S0.3, S1.1, S2.2; ModularSchurWeyl Layers 0–2; ReductiveGroups §§10B and 10D. No Schur-functor calculation or reverse-commutant theorem is an input.

**S8.3 — Hereditary algebras and every adapted order.** Prove, for an Artin algebra `A`, the equivalences

    A is hereditary ⇔ every adapted order on its simples makes A quasihereditary.

Prove the total-order formulation `globalDimension_le_one_iff_forall_linearOrder` for fixed labeled covers. First prove the semiprimary ring statement that heredity is equivalent to the ability to refine every finite chain of idempotent two-sided ideals to a heredity chain. Derive the total-order formulation, then use S0.5's adapted refinement invariance for the partial-order formulation. Every total order is adapted; this does not assert quasiheredity for an arbitrary nonadapted partial order. Apply the theorem to the finite-dimensional hereditary path algebras supplied by QuiverRepresentations §4.1, without restricting the characterization to path algebras or to split fields. [DRQ89, Theorem 1; GKP, Corollary 3.1; FKR, Proposition 2.14.]

**S8.4 — Global dimension two.** Prove that every semiprimary ring of global dimension at most two admits a heredity chain. Implement the Dlab–Ringel choice of a primitive idempotent with minimal projective Loewy length, prove its generated ideal is a heredity ideal, verify that the quotient again has global dimension at most two, and induct on the number of simple classes. Use the opposite-ring comparison to respect the left-module convention. The conclusion is existence of a quasihereditary structure; the universal quantifier over adapted orders belongs to S8.3. Use native projective dimension in all left modules for the semiprimary argument and prove the quotient dimension estimate here. ArtinAlgebras §7.2 supplies the Artin specialization and §7.5 supplies its Auslander-algebra instances. [DRQ89, Theorem 2 and its preceding Proposition; the dimensions zero and one are covered by Theorem 1.]

A heredity step over a semiprimary ring can have an infinitely generated trace kernel. S0.3 allows arbitrary direct sums in its layer factors there. In the Artin-algebra specialization, `exists_isQuasihereditary_of_globalDimension_le_two` gives a total order on a complete labeling of the simples. Prove the stronger existence of a left strongly quasihereditary structure and of a right strongly quasihereditary structure. Use S6.4's rejective-chain criterion: in the nonsemisimple case choose a simple of projective dimension one, remove its primitive projective, prove the complementary corner still has global dimension at most two, and lift the inductively constructed total rejective chain. Prove the needed comparison of monomorphisms in the smaller projective category with module monomorphisms. Apply the opposite-algebra argument for the other side. [Tsu, Theorem 4.1 and Lemma 4.2.] The two orders may differ; global dimension at most two does not guarantee one structure strong on both sides. Verify that distinction on [Tsu, Example 4.3], using the Auslander-algebra construction supplied by ArtinAlgebras. The stronger theorem retains its Artin hypothesis; the semiprimary recognition above remains a separate result.

## Worked examples

| Family | Input | Result |
| --- | --- | --- |
| BGG category `𝒪` | Finite summand with the projective and restricted-duality data in S8.1 | Recognition for the summand and its blocks, with the rank-one quiver calculation |
| Classical Schur algebras | Native algebra and the polynomial/Weyl-module comparisons of ModularSchurWeyl | S8.2 proves split quasiheredity over every field, constructing the projective Weyl flags |
| Hereditary algebras | [ArtinAlgebras §7.2](../ArtinAlgebras/README.md#72-global-dimension) and [QuiverRepresentations §4.1](../QuiverRepresentations/README.md#41-projective-resolutions-and-native-ext) | S8.3, including the converse and all adapted orders |
| Algebras of global dimension two | [ArtinAlgebras §7.2](../ArtinAlgebras/README.md#72-global-dimension) and [§7.5](../ArtinAlgebras/README.md#75-the-auslander-correspondence) | S8.4 gives semiprimary quasiheredity and the two one-sided strong structures over Artin algebras |

The following smaller computations test definitions and conventions:

- Compute `Δ, Δ̄, ∇, ∇̄, T` and the essential order for a semisimple algebra with several simples and for the two-vertex one-arrow path algebra with both linear orders. The semisimple example has discrete essential order despite many presenting orders.
- For `A = 𝕜[ε]/(ε²)` with one label, compute `Δ = A`, `Δ̄ = L`, and the corresponding costandards. It is standardly stratified and not quasihereditary. Its infinite global dimension tests the hypotheses of S2.3.
- A preorder with all labels equivalent has `Δ(i) = P(i)`; compute this for an algebra with two distinct simples. Passing to the one-element quotient poset must not erase those simples.
- Compute the highest weight structure and characteristic tilting module for the Auslander algebra of `𝕜[ε]/(ε²)`, using the ArtinAlgebras construction and [DR92, §5].
- Use `ℂ` over `ℝ` to test division endomorphisms. For unequal weights take the real lower triangular matrix algebra with rows `(ℝ, 0)` and `(ℂ, ℂ)`, with the real vertex `1` below the complex vertex `2`. Its standards are simple, `rad P(1) = L(2)`, and `∇̄(2) = I(2)` has two factors `L(1)`. Verify S1.3 gives `2 · 1 = 1 · 2`.
- Tensor two two-vertex one-arrow path algebras with specified highest weight orders. Compute the product labels, standard and tilting modules and the Ringel-dual tensor comparison of S5.4. Use the one-label dual-number algebra above to check that finite little finitistic dimension and infinite global dimension are compatible; use S1.4's genuine-preorder examples to keep the stratum count separate from the simple count.

## Downstream consumers

The Verma-flag criterion and the Schur quasiheredity theorem provide standard and costandard identifications, essential orders and Ringel-duality inputs. The calculations in S8 also give explicit filtration examples for quiver and Artin-algebra applications.

## Scope and ownership

This roadmap owns finite stratification, essential orders, canonical strata up to exact equivalence, heredity chains and their compatible idempotents, the highest weight recollement criteria, and the comparison with strictly full exceptional sequences. It also owns the stated stratified Ringel-duality and two-step results, filtration and finitistic dimensions, split tensor products, and the strong quasiheredity/rejective-chain criteria. TiltingTheory owns general approximations, resolving/coresolving subcategories, classical tilting/cotilting, the tilting derived equivalence and abstract rejective categories. ArtinAlgebras owns the general Artin and relative Auslander–Reiten infrastructure. QuiverRepresentations owns path algebras, their elementary module computations and their hereditary property. ArtinAlgebras owns global-dimension calculations and the construction of Auslander algebras. S8 owns Verma-flag recognition, its rank-one calculation, Schur quasiheredity with the projective Weyl filtrations used in its proof, and the hereditary and global-dimension-two characterizations. The construction of general category O blocks is outside the finite recognition contract.

ModularSchurWeyl owns the Schur algebra's tensor-centralizer comparison, the weight idempotents, the identification of integral minor models with induced modules, the Schur functor, its images and decomposition-number comparisons, and the reverse commutant. S8.2 consumes its foundational Layers 0–2 and proves quasiheredity; it does not reconstruct these objects or require a presentation of a basic Schur algebra. ModularSchurWeyl is a supplier, not a consumer of S8.2.

Cellularity of tilting endomorphism algebras, graded/Koszul highest weight theory, highest weight covers and double-centralizer theory are outside this roadmap. Exact Borel subalgebras, bocs existence theorems, `τ`-tilting, and geometric constructions of particular highest weight categories are also outside this scope.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use `Mathlib.CategoryTheory.Filtration.Basic` for `FilteredObject`, `ModuleCat`/`FGModuleCat`, native `Submodule`, `Module.Projective`, `Module.Finite`, `IsSemiprimaryRing`, `OrderDual`, finite orders and relation closure. Use `TauCeti/RingTheory/Jacobson/Semiprimary.lean`, `TauCeti/Algebra/Module/ProjectiveCover/{Basic,Existence}.lean`, and `Mathlib/RingTheory/Idempotents.lean` for semiprimary rings, idempotent lifting and projective covers. S0.1 consumes the existing existence theorem and supplies its organization into the labeled family used here. Use `Mathlib/CategoryTheory/Abelian/SerreClass/{Basic,MorphismProperty,Localization,Bousfield}.lean` (`ObjectProperty.IsSerreClass`, `isoModSerre`, `SerreClassLocalization.abelian`) for S0.4's Serre subcategories and strata, and `Mathlib/CategoryTheory/ObjectProperty/HasFiniteResolution/Basic.lean` for finite relative resolutions.

Use `TauCeti/CategoryTheory/Exact/{ExactStructure,Abelian,ExtensionClosed,FullSubcategory,ExtOrthogonal,Resolving}.lean` for exact structures and closure properties. In particular `CategoryTheory.ObjectProperty.extLeftOrthogonal` supplies each positive-degree left perpendicular; intersect the degreewise properties. The finite flag factor predicate and its basic API are S0.3, not a presumed existing highest weight API.

For S2.1 use `TauCeti/LinearAlgebra/TensorProduct/Balanced/Basic.lean` and the native idempotent-corner modules, taking central coefficient ring `ℤ` for a general ring. Construct the multiplication map and its bimodule compatibility here; invertibility is a hypothesis of the recursive criterion, not an automatic property of an idempotent ideal.

S4.5–S4.10 use the following interfaces, with paths relative to `TauCeti/RepresentationTheory/StratifiedAlgebras/` where indicated.

- In `TauCeti/Algebra/Module/ProjectiveCover/`, use `LabelledCovers.lean` for the covers and finiteness of the labels, `Support.lean` for `supportedOn_iff_forall_simple_subquotient` and `supportedOn_iff_jordanHolderMultiplicity`, and `Ext.lean` for `exists_simple_ext_ne_zero_of_supportedOn` with finite-length source. Mathlib supplies `Relation.Map` and `Relation.ReflTransGen` in `Logic/Relation.lean`, `IsFiniteLength` in `RingTheory/FiniteLength.lean` and the contravariant sequences in `Algebra/Homology/DerivedCategory/Ext/ExactSequences.lean`.
- In StratifiedAlgebras use `Standard/Basic.lean` and `ProperCostandard/Basic.lean` for `standardQuotient` and `properCostandard`. Use `Prestandard/Basic.lean` for `IsPrestandardlyStratified` and `hasFiniteFlag_P`, and `Standard/ProjectiveFlag.lean` for `hasFiniteFlag_P_iff`. The off-diagonal Hom lemmas in `ProperCostandard/Standard/Hom.lean` and `Costandard/Standard/Hom.lean` use a preorder and a partial order respectively. Use `Prestandard/Orthogonality.lean` for `ext_standardQuotient_properCostandard_eq_zero` in every positive degree. Compare `AdaptedOrder/Essential.lean` via `HasDivisionStandardEnds.properCostandardIsoCostandard` in `ProperCostandard/Standard/Comparison.lean` when the modules themselves must agree.
- For flag restriction and image flags use `hasFiniteFlag.induction_on` and `hasFiniteFlag_of_epi` in `TauCeti/CategoryTheory/Filtration/FiniteFlag/Closure.lean`. For transport and extension use `extAddEquivOfIso` and `exists_f_comp_eq_of_ext_eq_zero` in `TauCeti/Algebra/Homology/Ext/Basic.lean`.
- For S4.9, use `hasFiniteFlag_standardObjects_eq_iff` in `Standard/Comparison.lean` and `eq_and_exists_iso_of_epi_standardQuotient` in `Standard/ProjectiveFlag.lean`. Compare with `IsAdapted.isLeast_minimalPreorder` in `AdaptedOrder/Minimal.lean`. The kernel flags give finite generation via `IsPrestandardlyStratified.finite_standardKernel`, hence coatomic submodule lattices. Use `Prestandard/Criterion.lean` to transport prestandard stratification along the standard isomorphisms to that adapted preorder. For the inherited structure and its equivalences use `ExactStructure.fullSubcategory` and `ExactEquiv` in `TauCeti/CategoryTheory/Exact/ExtensionClosed.lean` and `Equivalence.lean`, with `isExtensionClosed_hasFiniteFlag` from the flag API.
- For S4.10 take `⊥ : PartialOrder I` from `Mathlib/Order/DiscreteOrder.lean`. Use `IsAdapted.mono` and `isAdapted_iff_isIso_pseudostandardComparison` from `AdaptedOrder/Criterion.lean` for preorders. Transport quasiheredity by `IsQuasihereditary.of_isAdapted_of_nonempty_iso_standardQuotient` in `Quasihereditary/Essential.lean`. Apply `TauCeti.IsPrimitiveIdempotent` and `TauCeti.exists_completeOrthogonalIdempotents_isPrimitiveIdempotent` from `TauCeti/RingTheory/Idempotents/Primitive/{Basic,Decomposition}.lean` in `Subalgebra.center R A`.

### From ArtinAlgebras

S4.10 uses [ArtinAlgebras](../ArtinAlgebras/README.md) §§0.1 and 0.4 for local endomorphism rings and Krull–Schmidt decomposition, §2.3 for finite injective hulls and §7.1 for Morita equivalence via a projective generator.

[ArtinAlgebras](../ArtinAlgebras/README.md), Layers 0–2, supplies Krull–Schmidt decomposition, radical/indecomposable endomorphism results, projective covers and Artin duality. Layers 3–4 supply exact-category Ext and relative Auslander–Reiten machinery. Layer 7 supplies Morita theory and homological dimensions; §7.2 supplies the arbitrary-ring global dimension and semiprimary comparisons used in S8.3–S8.4, and §7.5 constructs Auslander algebras and proves their dimension bounds. The general approximation and tilting supplier is TiltingTheory; this roadmap verifies its hypotheses for the stratified subcategories.

### From TiltingTheory

[TiltingTheory](../TiltingTheory/README.md), T0–T2, supplies additive closures, positive-Ext perpendiculars, finite relative resolutions, approximation and resolving-subcategory theory, classical tilting/cotilting and the Auslander–Reiten correspondence. S1.1–S1.3 verify the filtered-category hypotheses and construct the characteristic modules. S3.1 identifies the stronger quasihereditary perpendicular categories and applies T1.4 for their almost split sequences.

T0.3 supplies little finitistic dimensions; S6.1–S6.2 own the filtration dimensions and stratified numerical bounds. T4 supplies abstract rejective subcategories and factorization-ideal quotients; S6.4 proves their relation to projective ideals and strong heredity chains. T3 supplies the general tilting derived equivalence; S5.1 identifies its Ringel-duality restriction. S5.2–S5.3 own the stratified filtered equivalences and the two-step construction. None of these supplier theorems requires StratifiedAlgebras as a prerequisite.

### From GrothendieckEulerForms and StablePeriodicCurved

[GrothendieckEulerForms](../../GrothendieckEulerForms/README.md) supplies induced exact structures, exact `K₀`, additivity and Euler pairings. [StablePeriodicCurved](../../StablePeriodicCurved/README.md), Layer 0, supplies the relative projective/injective and stable-category interfaces used by the ArtinAlgebras contract. Its [§2.7](../../StablePeriodicCurved/README.md#27-the-kellervossieck-comparison) supplies the bounded derived category of a general exact category, using exact-acyclic complexes and the Verdier quotient, and its comparison with the native bounded derived category in the abelian case. S7.4 uses that general construction for standard-filtered categories; it does not require their exact structures to be Frobenius. The filtered-category computations and bases are S0.3 and S2.3.

### From QuiverRepresentations and DerivedModuleAlgebra

[QuiverRepresentations](../QuiverRepresentations/README.md), Layers 0–3, supplies finite path algebras, representations and projectives for the examples; §4.1 supplies their standard projective resolution and hereditary property. S8.3 applies the abstract recognition theorem to finite acyclic quivers, where the path algebra is finite-dimensional. [DerivedModuleAlgebra](../../DerivedModuleAlgebra/README.md), §0.I.1, supplies K-injective replacements for complexes over associative rings. Use native `DerivedCategory.Bounded`, the native derived-functor and Ext interfaces, and the balanced tensor construction cited above. The commutative base-change targets in DerivedModuleAlgebra do not supply the noncommutative bimodule actions needed here: TiltingTheory T3.1 constructs the generic Artin-bimodule actions, adjunctions and bounded restrictions. S7.3 verifies its hypotheses for the heredity-step bimodules and constructs the recollement. TiltingTheory T3 owns the shared Artin-bimodule construction and the tilting-specific generation and equivalence proofs; S5.1 owns their filtered Ringel-duality comparison; S7.4 owns the comparison induced by the inclusion of the filtered exact category.

S5.4 uses native tensor products over `𝕜`, with the commuting actions of `A` and `B`, and owns the finite-dimensional module Hom/Ext tensor comparisons and tensor-flag arguments. Derive the required Ext comparison from projective resolutions and the vector-space Künneth calculation; do not assume a tensor-product theorem for highest weight categories from a general change-of-scalars interface. The product order and split-field hypotheses are part of this target.

### From EtaleDualityAndPerverseSheaves

[EtaleDualityAndPerverseSheaves §2.2](../../EtaleDualityAndPerverseSheaves/README.md#22-exact-functors-and-recollement) supplies the generic triangulated recollement interface: six triangulated functors, their adjunctions, full faithfulness and the two unit/counit triangles. Only this abstract interface is a dependency; no étale geometry is needed. S7.2 owns the abelian homological-recollement conditions, and S7.3 constructs their module-derived instance.

### Concrete interfaces for S8

[LieHighestWeight](../LieHighestWeight/README.md), Layers 3 and 7, treats Verma modules and central characters. S8.1 takes a finite-length abelian summand, its restricted duality and triangular projective flags as hypotheses. The rank-one identification uses the explicit quiver presentation cited there.

### From ModularSchurWeyl and ReductiveGroups

Use the existing `TauCeti.SchurAlgebra 𝕜 (Fin n) r`, `TauCeti.SchurAlgebra.basis` and `TauCeti.SchurAlgebra.finrank` in `TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean`. ModularSchurWeyl uses parameters `(d,n)` for dimension and degree; S8.2 writes `(n,r)`.

[ModularSchurWeyl](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3520), Layer 0, supplies the coefficient-dual/tensor-centralizer isomorphism and the equivalence between homogeneous polynomial comodules and left Schur modules, including finite fields and degree zero. Layer 1 supplies the content idempotents `e_α` and their identification with actual torus weight spaces. Layer 2 identifies the exterior-to-symmetric minor model with the induced module and its transpose dual with the Weyl module, with their semistandard bases and characters inherited from IntegralRepresentationsOfGeneralLinearGroups §§1.1–1.2. Only these constructions are consumed; the multilinear Schur functor and its decomposition-number formulas are not prerequisites for quasiheredity.

[ReductiveGroups](../../ReductiveGroups/README.md), §10B, supplies the split simple highest-weight modules, Weyl heads, induced socles, constituent bounds and simple-preserving transpose duality; §10D identifies the homogeneous polynomial category and its partition labels. Through ModularSchurWeyl's comparisons, S8.2 uses these in the native Schur-module category. S8.2 itself supplies the Cauchy-filtration step, the projective Weyl presentations and the passage to trace standards; none of those conclusions is assumed in the supplier contract.

## References

- **[AR]** M. Auslander and I. Reiten, *Applications of contravariantly finite subcategories*, Advances in Mathematics 86 (1991), 111–152, especially Theorem 5.5. [DOI](https://doi.org/10.1016/0001-8708(91)90037-8).
- **[AS]** M. Auslander and S. O. Smalø, *Almost split sequences in subcategories*, Journal of Algebra 69 (1981), 426–454; addendum 71 (1981), 592–594.
- **[APT]** M. Auslander, M. I. Platzeck and G. Todorov, *Homological theory of idempotent ideals*, Transactions of the American Mathematical Society 332 (1992), no. 2, 667–692. [DOI](https://doi.org/10.1090/S0002-9947-1992-1052903-5). Locators refer to the published article. Its setting is Artin algebras and finitely generated left modules; the semiprimary results retain [DR89] and [GKP] as their separate sources.
- **[DRQ89]** V. Dlab and C. M. Ringel, *Quasi-hereditary algebras*, Illinois Journal of Mathematics 33 (1989), 280–291. Theorem 1 is the semiprimary hereditary characterization. Theorem 2 and its preceding Proposition give the global-dimension-two recognition theorem. [DOI](https://doi.org/10.1215/ijm/1255988725) · [Bielefeld University Library](https://noah.nrw/ubbihs/content/titleinfo/5107513).
- **[CPS88]** E. Cline, B. Parshall and L. Scott, *Finite dimensional algebras and highest weight categories*, Journal für die reine und angewandte Mathematik 391 (1988), 85–99. Example 3.3(c), Theorem 3.6; compare the source's costandard/right-module convention with the conventions here.
- **[CPS96]** E. Cline, B. Parshall and L. Scott, *Stratifying endomorphism algebras*, Memoirs of the American Mathematical Society 124 (1996), no. 591. Origin of stratifications over a preorder, used in S1.2.
- **[PS88]** B. J. Parshall and L. L. Scott, *Derived categories, quasi-hereditary algebras, and algebraic groups*, Proceedings of the Ottawa–Moosonee Workshop in Algebra, Carleton University Notes 3 (1988), 1–105. [Author-hosted text](https://pi.math.virginia.edu/~lls2l/Ottawa.pdf). Foundational reference for the derived viewpoint. [KR17], immediately before Theorem 3.4, points to its Theorem 5.13 for a related derived-recollement result; that locator is cited through Krause. The precise targets here use the statements of [KR17].
- **[KR17]** H. Krause, *Highest weight categories and recollements*, Annales de l’Institut Fourier 67 (2017), no. 6, 2679–2701. [DOI](https://doi.org/10.5802/aif.3147); [preprint v3](https://arxiv.org/pdf/1506.01485v3). Locators refer to v3 (15 December 2015): Definition 2.3, Theorem 3.4 and Remark 3.5 for homological and bounded derived recollements; Definition 5.1, Theorem 5.2, Lemma 5.5, Proposition 5.7 and Lemma 5.8 for strictly full exceptional sequences and standardization. Theorem 3.4 assumes two-sided Ext-finiteness; Theorem 5.2 assumes a commutative Artinian coefficient ring and finite Hom and degree-one Ext modules. Translate the source’s right-module convention by taking opposite endomorphism rings.
- **[K21]** H. Krause, *Homological Theory of Representations* (2021), §§8.3–8.6: Theorems 8.4.6 and 8.4.11 for Cauchy and projective Weyl filtrations, Proposition 8.5.12 for the exterior/symmetric models, Theorem 8.6.6 for Schur quasiheredity and Lemma 8.6.15 for costandards. [Author's text, 15 September 2021](https://www.math.uni-bielefeld.de/~hkrause/HomTheRep.pdf). S8.2 uses the field specialization and ordinary left modules; it does not require the full strict-polynomial-functor category of the source.
- **[DR89]** V. Dlab and C. M. Ringel, *A construction for quasi-hereditary algebras*, Compositio Mathematica 70 (1989), 155–175. [Full text](https://www.numdam.org/item/CM_1989__70_2_155_0.pdf).
- **[DR92]** V. Dlab and C. M. Ringel, *The module theoretical approach to quasi-hereditary algebras*, in *Representations of Algebras and Related Topics*, LMS Lecture Note Series 168 (1992), 200–224. [DOI](https://doi.org/10.1017/CBO9780511661853.007). Primary survey for standards, standardization and approximation-theoretic consequences.
- **[Con16]** T. Conde, *On certain strongly quasihereditary algebras*, DPhil thesis, University of Oxford (2016). [Thesis PDF](https://teresaconde.xyz/files/thesis.pdf); [Oxford record](https://doi.org/10.5287/ora-qxgmokq2b). See §1.4.1, particularly Definition 1.4.2 and Lemma 1.4.4, and Proposition 1.4.12 in §1.4.2 for adapted orders and their relationship to the projective-filtration definition of quasiheredity.
- **[RR]** A. Rodriguez Rasmussen, *Quasi-Hereditary Skew Group Algebras*, Nagoya Mathematical Journal 257 (2025), 1–44. [DOI](https://doi.org/10.1017/nmj.2024.11); [preprint v1](https://arxiv.org/pdf/2305.06825v1). The numbered locators here refer to §2 of this preprint: Definition 2.2 and Lemma 2.4 for adaptedness, Definition 2.5 and Lemma 2.10 for standards and pseudostandards. Used here for these foundations.
- **[KK]** M. Klucznik and S. Koenig, *Characteristic tilting modules over quasi-hereditary algebras*, SFB 343 preprint E99-004, version of 4 January 2000. Primary survey for tilting and Ringel duality.
- **[R91]** C. M. Ringel, *The category of modules with good filtrations over a quasi-hereditary algebra has almost split sequences*, Mathematische Zeitschrift 208 (1991), 209–223. [DOI](https://doi.org/10.1007/BF02571521) · [Bielefeld University Library](https://noah.nrw/ubbihs/content/titleinfo/5107456).
- **[AHLU]** I. Ágoston, D. Happel, E. Lukács and L. Unger, *Standardly Stratified Algebras and Tilting*, Journal of Algebra 226 (2000), 144–160. [DOI](https://doi.org/10.1006/jabr.1999.8154); [author preprint](https://agostoni.web.elte.hu/papers/tilting.pdf). Locators refer to the linked preprint. It treats basic finite-dimensional algebras with a total order on individual simple labels, assumes algebraic closedness for exposition, and notes the arbitrary-field extension via modified dimension arguments. Artin-algebra and genuine-preorder statements here retain their separate justifications.
- **[ADL98]** I. Ágoston, V. Dlab and E. Lukács, *Stratified algebras*, C. R. Math. Rep. Acad. Sci. Canada 20 (1998), no. 1, 22–28. [Journal record](https://mathreports.ca/article/stratified-algebras/); [author preprint](https://agostoni.web.elte.hu/papers/stratified.pdf). Basic connected finite-dimensional algebras over an arbitrary field; numbered locators refer to this preprint. S1.2 records its left/right and standard/proper-standard conventions.
- **[ADL00]** I. Ágoston, V. Dlab and E. Lukács, *Strictly stratified algebras*, in Y. Bahturin (ed.), *Algebra: Proceedings of the International Algebraic Conference on the Occasion of the 90th Birthday of A. G. Kurosh*, de Gruyter (2000), 17–26. [DOI](https://doi.org/10.1515/9783110805697.17); [author preprint](https://agostoni.web.elte.hu/papers/strict.pdf). Basic finite-dimensional algebras over a field. Locators refer to the preprint; its §1 compares stratifying sequences, trace filtrations and CPS-stratifying ideals.
- **[ADL08]** I. Ágoston, V. Dlab and E. Lukács, *Approximations of algebras by standardly stratified algebras*, Journal of Algebra 319 (2008), 4177–4198. [DOI](https://doi.org/10.1016/j.jalgebra.2008.02.017); [author preprint](https://agostoni.web.elte.hu/papers/approximations.pdf). Finite-dimensional algebras over an arbitrary field. Locators refer to the preprint: Proposition 2.1 and Theorem 2.2 support S1.1/S3.2; Theorem 2.3 gives the proper-standard counterpart. These exact equivalences of filtered categories do not assert Morita equivalence with the original ambient algebra.
- **[ADL11]** I. Ágoston, V. Dlab and E. Lukács, *Constructions of stratified algebras*, Communications in Algebra 39 (2011), 2545–2553. [Author preprint](https://agostoni.web.elte.hu/papers/centralizer.pdf). Basic finite-dimensional algebras over an arbitrary field. Locators refer to the preprint: Theorem 3.2 gives the corner/bimodule filtration criterion; Theorems 4.1 and 4.4 give the recursive construction, including the auxiliary-ideal quotient needed for general standardly stratified algebras.
- **[MSX]** O. Mendoza, C. Sáenz and C. Xi, *Homological systems in module categories over pre-ordered sets*, Quarterly Journal of Mathematics 60 (2009), 75–103. [DOI](https://doi.org/10.1093/qmath/han003) · [Article on Changchang Xi’s website](https://www.wemath.cn/~ccxi/Papers/Articles/qjm-cco.pdf). See Proposition 2.3 and Definition 3.1 for the Hom and Ext¹ inequalities in S1.1 and S4.9.
- **[Fri04]** A. Frisk, *Two-step tilting for standardly stratified algebras*, Algebra and Discrete Mathematics (2004), no. 3, 38–59. Section 2.1 gives the terminology and §§6.2 and 6.4 give the distinguishing examples. Section 2.3 and Theorems 1–3 give the preorder Ringel-duality and weak-proper criteria. Sections 4–5 give the two-step construction, including the local condition (1) in §4.2. The ambient field is algebraically closed. [Journal article and full text](https://admjournal.luguniv.edu.ua/index.php/adm/article/view/998).
- **[Fri07]** A. Frisk, *Dlab's theorem and tilting modules for stratified algebras*, Journal of Algebra 314 (2007), 507–537. [DOI](https://doi.org/10.1016/j.jalgebra.2006.08.041). In the preprint numbering, §2 gives preorder conventions, Lemma 4(v) gives Hom orthogonality, and §4.1, Theorem 2 and Lemma 6, gives Ext orthogonality and filtration multiplicities. Its ambient setting is basic finite-dimensional algebras over an algebraically closed field. S1.3 and S4.4 give the additional Artin-algebra argument explicitly.
- **[GKP]** N. Gao, S. Koenig and C. Psaroudakis, *Recollements of abelian categories and ideals in heredity chains—a recursive approach to quasi-hereditary algebras*, Proceedings of the AMS 147 (2019), 4625–4637. [Preprint v1](https://arxiv.org/pdf/1804.08848v1); [DOI](https://doi.org/10.1090/proc/14620). Locators refer to v1: §2, Theorem 2.1, Lemma 2.3, Corollaries 2.4 and 3.1.
- **[BPS]** R. Bautista, E. Pérez and L. Salmerón, *Homological systems and bocses*, Journal of Algebra 617 (2023), 192–274. [Preprint](https://arxiv.org/abs/2012.13781). Used for explicit terminology and admissibility comparisons; its algebraically closed bocs theorems are not hypotheses of the Artin results.
- **[C]** K. Coulembier, *The classification of blocks in BGG category `𝒪`*, Mathematische Zeitschrift 295 (2020), 821–837. [Preprint](https://arxiv.org/abs/1903.02717).
- **[FKR]** M. Flores, Y. Kimura and B. Rognerud, *Combinatorics of quasi-hereditary structures*, Journal of Combinatorial Theory, Series A 187 (2022), 105559. [Preprint v3](https://arxiv.org/pdf/2004.04726v3). Proposition 2.9 and Lemma 2.18 are already stated for Artin algebras. They support S4.2 in that generality; they do not assert S4.4's extension to fixed nonsingleton strata.
- **[Kül]** J. Külshammer, *Towards bound quivers for exact categories*, [arXiv:2312.13205v1](https://arxiv.org/abs/2312.13205v1), Definition 42 and Lemma 43 (Mazorchuk), pp. 18–19.
- **[MPW]** V. Mazorchuk and E. Persson Westin, *Essential orders on stratified algebras with duality and S-subcategories in `𝒪`*, Journal of Pure and Applied Algebra 226 (2022), 107083. [Preprint v2](https://arxiv.org/pdf/2011.11492v2).
- **[CK]** T. Conde and J. Külshammer, *Exact Borel subalgebras, idempotent quotients and idempotent subalgebras*, Mathematische Zeitschrift 313 (2026), article 1. [Publisher](https://link.springer.com/article/10.1007/s00209-026-04005-8). See Definitions 2.2(1), 2.3 and 2.5 for the left standardly stratified convention, equivalence via exact categories and the essential order, §3 for compatible idempotents and the [proof of Lemma 4.4](https://link.springer.com/article/10.1007/s00209-026-04005-8#FPar48), pp. 17–18, for the standards criterion.
- **[AHLUfd]** I. Ágoston, D. Happel, E. Lukács and L. Unger, *Finitistic dimension of standardly stratified algebras*, Communications in Algebra 28 (2000), no. 6, 2745–2752. [DOI](https://doi.org/10.1080/00927870008826990); [author preprint](https://agostoni.web.elte.hu/papers/findim.pdf). Theorems 2.1–2.2 and 3.1. The source uses finite-dimensional algebras over an arbitrary field, right modules and a total order on individual simple labels; its finitistic dimensions concern finitely generated modules.
- **[ZC]** B. Zhu and S. Caenepeel, *On good filtration dimensions for standardly stratified algebras*, Communications in Algebra 32 (2004), no. 4, 1603–1614. [DOI](https://doi.org/10.1081/AGB-120028802); [preprint v3](https://arxiv.org/pdf/math/0209063v3). Locators refer to §§1–2 of v3: Theorem 2.5, Theorem 2.7, Corollaries 2.8–2.9, Theorem 2.10 and Corollary 2.11. The setting is Artin algebras and finitely generated left modules. Section 3's exact-Borel applications are outside this roadmap.
- **[Par]** A. E. Parker, *The global dimension of Schur algebras for GL₂ and GL₃*, Journal of Algebra 241 (2001), 340–378. [Publisher](https://www.sciencedirect.com/science/article/pii/S0021869301987599). Supporting reference for good filtration dimensions and their original Schur-algebra motivation, as cited in [ZC]; the precise general targets use [ZC].
- **[FM]** A. Frisk and V. Mazorchuk, *Properly stratified algebras and tilting*, Proceedings of the London Mathematical Society (3) 92 (2006), no. 1, 29–61. [DOI](https://doi.org/10.1017/S0024611505015431); [preprint v1](https://arxiv.org/pdf/math/0502238v1). Locators refer to this preprint: Theorems 3 and 5 for proper Ringel duals and the `T = C` class; Proposition 9, Proposition 14, Theorems 17–18 and 29, and Proposition 30 for `H`, finitistic dimension and two-step duality. Section 2.1 works over an algebraically closed field for convenience and explicitly states the arbitrary-field extension with modified dimension arguments. Section 2.2 composes maps in diagrammatic order; translate all endomorphism algebras to the ordinary-composition/opposite convention used here.
- **[Ch]** A. Chan, *Some homological properties of tensor and wreath products of quasi-hereditary algebras*, Communications in Algebra 42 (2014), no. 6, 2368–2379. [Preprint v1](https://arxiv.org/pdf/1212.2842v1). Only the ungraded tensor-product statements of §2, including Proposition 4, are used. The source assumes an algebraically closed field; S5.4 specifies the split arbitrary-field argument. Wreath products and graded/Koszul results are outside the target.
- **[R10]** C. M. Ringel, *Iyama's finiteness theorem via strongly quasi-hereditary algebras*, Journal of Pure and Applied Algebra 214 (2010), no. 9, 1687–1692. [DOI](https://doi.org/10.1016/j.jpaa.2009.12.012); [author preprint](https://www.math.uni-bielefeld.de/~ringel/opus/iyama8.pdf); [author's corrections and historical notes](https://www.math.uni-bielefeld.de/~ringel/publ-new.html). Use the preprint's §4 and Appendices A1–A2, following the author's warning about conversion errors in the published version. Its setting is Artin algebras. The earlier filtration criteria in [DR92] remain part of the attribution.
- **[Tsu]** M. Tsukamoto, *Strongly quasi-hereditary algebras and rejective subcategories*, Nagoya Mathematical Journal 237 (2020), 10–38. [DOI](https://doi.org/10.1017/nmj.2018.9); [preprint v3](https://arxiv.org/pdf/1705.03279v3). Locators refer to v3: Definition 3.1, Proposition 3.7, Definitions 3.11 and 3.19, Propositions 3.12 and 3.16, Theorem 3.22, Theorem 4.1, Lemma 4.2 and Example 4.3. The source uses finitely generated right modules over Artin algebras; translate the projective-category side before using its rejective-chain criterion.
