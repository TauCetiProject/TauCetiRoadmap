# Roadmap: Stratified algebras and finite highest weight categories

**Summary.** This roadmap builds standard and proper standard modules, finite highest weight categories, quasihereditary algebras and rings, and standardly and prestandardly stratified algebras. Finite preorders retain several simple modules in one stratum. For a quasihereditary Artin algebra the essential order is the least adapted order presenting its highest weight structure. For prestandard stratification the analogous least order is on a fixed set of strata, which can each contain several simple modules.

The Auslander–Reiten correspondence from **TiltingTheory** gives the construction and characterization of characteristic tilting modules. Its specialization, together with Auslander–Smalø's theorem, supplies the almost split sequences in categories of filtered modules. For quasihereditary Artin algebras the development reaches Ringel duality, its filtered equivalence, double duality up to Morita equivalence, and the bounded derived equivalence. The stratified extensions distinguish tilting from cotilting and include the criteria for proper stratification of the Ringel dual and the two-step construction. Filtration dimensions, finitistic-dimension bounds, tensor products and strongly quasihereditary structures are additional finite targets. The derived-category viewpoint also includes homological recollements, the resulting bounded derived recollements along heredity chains, and the characterization of standard objects through strictly full exceptional sequences. Semiprimary rings provide the setting for projective covers, standards from covers and heredity chains. Neither a field nor algebraic closedness is a global assumption.

This roadmap builds on **ArtinAlgebras** for finite-length, duality and relative Auslander–Reiten theory, **TiltingTheory** for general approximations, resolving subcategories and classical tilting, **QuiverRepresentations** for the field examples, and **GrothendieckEulerForms** for exact categories and Grothendieck groups. Layers 0–1 construct modules, filtrations and stratifications; Layer 2 establishes quasiheredity; Layer 3 constructs characteristic tiltings and standardization; Layer 4 identifies intrinsic orders; Layer 5 proves Ringel duality; Layer 6 develops dimension bounds and strong quasiheredity; Layer 7 treats idempotents and derived comparisons. Layer 8 recognizes hereditary algebras and rings of global dimension at most two. For blocks of BGG category $\mathcal O$ and classical Schur algebras it gives criteria in terms of projective flags and works out the common two-vertex algebra in rank one and in characteristic two.

## How to read the build

TiltingTheory T0–T2 supplies additive closures, perpendiculars, approximations, resolving subcategories and classical tilting. Its T3 supplies derived tensor/Hom and tilting equivalences; T4 supplies rejective subcategories.

| Layer | Required earlier layers | Main output |
| --- | --- | --- |
| 0 | Native module and cover APIs | Traces, finite flags, support and adaptedness |
| 1 | 0; TiltingTheory T0–T2 | Stratifications, proper objects, characteristic modules |
| 2 | 0–1 | Heredity and module definitions of quasiheredity; homological API |
| 3 | 1–2; TiltingTheory T1–T2 | Quasihereditary tiltings and standardization |
| 4 | 0–3 | Essential orders and equivalence of structures |
| 5 | 1–4; TiltingTheory T3 | Ringel duality, two-step duality, tensor products |
| 6 | 1–5; TiltingTheory T0, T2, T4 | Filtration dimensions, bounds and strong structures |
| 7 | 0–5; exact/derived suppliers | Compatible idempotents and derived recollements |
| 8 | 0–7, path algebras and the native Schur algebra | Projective-flag recognition, two-vertex calculation and ring-theoretic characterizations |

Forward references name consumers, not proof inputs.

## Conventions

- Modules are left modules. An Artin algebra is an algebra finite over a commutative Artinian ring. A finite-dimensional algebra is over an arbitrary field $\Bbbk$, unless a theorem explicitly assumes splitness, separability or algebraic closedness.
- A finite set $I$ labels individual simple modules $L(i)$, with projective covers $P(i)$. A preorder on $I$ has strict relation $i<j\iff i\leq j\text{ and }j\not\leq i$. Its quotient by mutual comparability labels strata, not individual simples. Do not identify these two label sets.
- Standards have head $L(i)$ and composition factors with labels $j\leq i$. The kernel of $P(i)\twoheadrightarrow\Delta(i)$ is filtered by standards at strictly larger labels. Costandards use the dual convention. A lower ideal means a downward closed set of labels.
- $\mathcal F(\Theta)$ means objects with a **finite** filtration whose factors belong to the specified family $\Theta$. $\operatorname{add}T$ includes finite sums and direct summands. Summand closure of a filtered category is a theorem with hypotheses, not part of the meaning of filtration.
- $X^\perp$ and ${}^\perp X$ use all positive Ext degrees. Orthogonality only in degree one is written explicitly. Ringel duals for left modules are $\operatorname{End}_A(T)^{\mathrm{op}}$.
- Use `ModuleCat`, `FGModuleCat` where its hypotheses apply, `CategoryTheory.ObjectProperty`, `CategoryTheory.FilteredObject`, native projective covers, native Ext and the native exact structure. Do not create a second category of modules, a second Ext theory, or a second carrier for filtrations.

The following table records the ambient hypotheses of each construction or result.

| Construction or result | Ambient assumptions to implement |
| --- | --- |
| Traces and quotient universal properties | Arbitrary associative unital ring and specified modules |
| Projective covers; standards from covers | Semiprimary ring; covers exist for all modules and have finitely generated source for finitely generated targets; finiteness of a trace kernel is an additional conclusion to prove when needed |
| Finite heredity chains and their ring-theoretic operations | Semiprimary ring; record the projectivity and radical condition at each step; the recursive criterion in [GKP] has this hypothesis |
| Finite composition multiplicities, Artin duality, approximation/tilting correspondences | Artin algebra and finitely generated modules |
| Good filtration dimensions and characteristic-module dimension formulas | Standardly stratified Artin algebra with singleton strata; proper costandards for the tilting side, proper standards for the cotilting side; [ZC, §§1–2] |
| The bounds $\operatorname{findim}A,\operatorname{findim}A^{\mathrm{op}}\leq2n-2$ | Nonzero finite-dimensional algebra over an arbitrary field, standardly stratified with a total order on its $n$ simple classes; little finitistic dimensions; [AHLUfd] |
| Stratified Ringel duality and two-step tilting | The singleton-stratum statements use finite-dimensional algebras over an arbitrary field, with the division-dimension adjustments of [AHLU] and [FM]; the genuine-preorder statements use [Fri04]'s algebraically closed field setting and its explicit local finitistic-dimension condition |
| Tensor products and their Ringel duals | Split finite-dimensional quasihereditary algebras over the same field, with product order; S5.4 gives the argument beyond [Ch]'s algebraically closed presentation |
| One-sided strong quasiheredity and global-dimension-two recognition | Artin algebra; retain the chosen order and distinguish separate left/right orders from a single order strong on both sides |
| Homological recollement recognition and bounded derived recollements along heredity chains | Artin algebra; recognition specializes [KR17, Theorem 3.4], whose general statement assumes an abelian length category with finitely many simple classes and Ext-finiteness of both the category and its opposite |
| Recognition through strictly full exceptional sequences | A category linear over a commutative Artinian ring, with all Hom and degree-one Ext modules finite over that ring; [KR17, Theorem 5.2]; the resulting highest weight heart need not be the original abelian category |
| Dimension formulas | Finite-dimensional algebra over an arbitrary field, with division-ring factors retained |
| Essential order with a fixed partition into strata | Prestandardly stratified Artin algebra; finite-length Hom calculations, with endomorphism-ring length factors retained; S4.4 |
| Split highest weight specialization | Scalar maps $\Bbbk\to\operatorname{End}(L(i))$ are isomorphisms; no algebraic closure is needed |
| Extension of scalars | Separate flatness, separability of the semisimple quotient, and splitness; attach the needed hypotheses to each preservation theorem |
| Hereditary characterization by all adapted orders | Artin algebra; the underlying idempotent-chain characterization is over semiprimary rings |
| Global dimension at most two implies quasiheredity | Semiprimary ring; neither a field nor algebraic closedness is required |
| BGG category $\mathcal O$ recognition | Finite-dimensional complex semisimple Lie algebra; recognition from the finite-length summand and triangular Verma-flag data of S8.1 |
| Classical Schur algebra recognition | $S_{\Bbbk}(n,r)$, $n\geq1$, $r\geq0$, over any field; general recognition from the Weyl-module data of S8.2, with a concrete characteristic-two calculation |

Semiprimary rings have nilpotent radical but need not be Artinian. Finite-length and Artin-duality arguments retain their Artin-algebra hypotheses.

## Layer 0: Covers, traces and finite filtrations

**S0.1 — Semiprimary covers.** Use native `IsSemiprimaryRing`, `TauCeti.IsProjectiveCover` and `TauCeti.exists_isProjectiveCover`: every left module over a semiprimary ring has a projective cover. Reuse cover uniqueness and finiteness of the source when the target is finitely generated. Build the finite family of projective covers of simples and its invariance under equivalence and changes of representatives.

**S0.2 — Trace quotients.** For modules $U,M$, define $\operatorname{Tr}_U M=\sum_{f:U\to M}\operatorname{im}f$. Prove its universal property, invariance under isomorphism and additive equivalence, behavior under sums and summands, and functoriality in the target. For a finite preorder define

$$
\Delta(i)=P(i)\big/\sum_{j\not\leq i}\operatorname{Tr}_{P(j)}P(i).
$$

Prove the quotient is the largest quotient admitting no maps from the excluded projectives. In the Artin setting identify this condition with the permitted composition factors. Construct costandards inside injective hulls by the dual universal property. The semiprimary branch uses the projective construction; injective duality is supplied in the Artin setting.

**S0.3 — Filtration API.** On the native filtered-object carrier, define the object property of finite $\Theta$-filtrations. Prove invariance under isomorphism, concatenation, extension closure, finite-sum closure, transport under exact functors, and refinement of factors. Relate submodule flags to short exact sequences and the induced exact structure on $\mathcal F(\Theta)$. Develop filtration multiplicities when the factor classes are linearly independent in the exact Grothendieck group. Prove their independence in the standard-module cases at S1.3, rather than assuming it for arbitrary families.

For S0.2–S0.3 over a field with a total order, use [ADL98, Definitions 1.1–1.2] for standard/proper-standard quotients and trace filtrations.

For the semiprimary branch also define $\mathcal F_{\operatorname{Add}}(\Theta)$ in all left modules: flags are finite, but each factor is a summand of an arbitrary direct sum of copies of one $\Theta(i)$. Reuse the same flag carrier. Prove isomorphism, extension and finite-sum closure, and transport by exact functors preserving the relevant direct sums. Over an Artin algebra, for a finite family of finitely generated indecomposables, prove agreement with $\mathcal F(\Theta)$ on finitely generated modules. This distinction is needed for [GKP, §2].

**S0.4 — Serre support.** For finite-length module categories construct the Serre subcategory associated to a set of simple labels as a Mathlib `ObjectProperty.IsSerreClass`, with its largest-subobject functor, and form each stratum as Mathlib's localization at `isoModSerre`, abelian by `SerreClassLocalization.abelian`. In the Artin module case identify these categories with quotient/corner realizations using sums of primitive idempotents, and construct the concrete quotient/corner adjunctions and prove the required full faithfulness. Then apply `Abelian.isLocalization_isoModSerre_kernel_of_leftAdjoint` from `Mathlib/CategoryTheory/Abelian/SerreClass/Bousfield.lean` to identify the localization. That lemma consumes a fully faithful adjoint; it does not construct one. Supply the natural comparison maps used to define standards and strata.

For the Artin-algebra quotient/corner realization and projective traces, use [APT, Introduction, pp. 667–668, and Remark 2.2].

**S0.5 — Adapted orders.** Over an Artin algebra, define a partial order on simple labels to be adapted when every module with simple head $L(i)$ and simple socle $L(j)$, for incomparable $i,j$, has a composition factor $L(k)$ with $k>i$ or $k>j$. Prove equivalence with the formulation requiring a factor above both labels, and prove that refinements remain adapted and preserve standards and costandards. [DR92, §1; Con16, Definition 1.4.2 and Lemma 1.4.4; RR, Definition 2.2 and Lemma 2.4; CK, §2.]

Compare S0.2's standards with the pseudostandards

$$
\widehat\Delta(i)=P(i)\big/\sum_{j>i}\operatorname{Tr}_{P(j)}P(i).
$$

Prove that the canonical maps $\widehat\Delta(i)\twoheadrightarrow\Delta(i)$ are all isomorphisms exactly when the order is adapted. This comparison is an Artin-algebra target; [RR, Definition 2.5 and Lemma 2.10] gives the finite-dimensional field presentation. Pseudostandards here are not the proper standards of S1.3 or the meaning of “prestandardly stratified.” For the two-vertex one-arrow algebra with the antichain order, compute the two quotients to test the nonadapted case.

## Layer 1: Homological systems and stratifications

**S1.1 — Homological systems on a finite preorder.** Follow Mendoza–Sáenz–Xi: a family of pairwise nonisomorphic nonzero indecomposable modules $\Theta(i)$ over an Artin algebra satisfies

$$
\operatorname{Hom}(\Theta(i),\Theta(j))\ne0\Rightarrow i\leq j,
\qquad
\operatorname{Ext}^1(\Theta(i),\Theta(j))\ne0\Rightarrow i<j.
$$

Construct the relative projective generator and relative injective cogenerator of $\mathcal F(\Theta)$. Prove summand closure and functorial finiteness, and bound the corresponding relative resolution and coresolution lengths by the number of preorder equivalence classes minus one. Establish the exact equivalences to the associated stratified endomorphism algebras, with the opposite-ring convention fixed. [MSX, especially §§3–5; BPS, §§1–2.]

**S1.2 — Prestandard and standard stratification.** For the trace standards of S0, define prestandard stratification by projective-cover kernels filtered by $\Delta(j)$ with $i<j$. Prove equivalence with the corresponding admissible homological-system condition: $A\in\mathcal F(\Delta)$ and the labels account for the indecomposable projectives. A partial order gives standard stratification. Provide the quotient-poset/stratum description without replacing each stratum by a single simple. Distinguish this terminology from other uses of “prestandard.” Stratifications over a preorder originate in [CPS96]. [MSX; BPS, Definition 1.7.]

Prove the following terminology comparisons with [Fri04, §2.1] in its finite-dimensional, algebraically closed field setting:

| Here and in [MSX] | In [Fri04] |
| --- | --- |
| Prestandardly stratified; preorder on individual simples | Standardly stratified |
| Standardly stratified; partial order on individual simples | Strongly standardly stratified (SSS) |

Ordering the strata does not replace the preorder by a partial order on the individual simples. [AHLU, §1 and Theorem 1.1] treats a total order on individual simple labels; use it for that specialization of the terminology comparison.

In [ADL98, Definition 1.3], the all-positive type uses proper-standard filtrations of the right regular module; [Theorem 2.2] identifies this with left standard stratification. In [ADL08, §2] and [ADL11, Definition 3.1], “standardly stratified” permits either standard or proper-standard filtrations of the right regular module: specify the side and filtration family when using these sources. The “strictly stratified” algebras of [ADL00, §1] admit a stratifying sequence of quotients of standards; this terminology is distinct from Frisk's “strongly standardly stratified.” These references concern total orders on individual simples over a field.

**S1.3 — Proper objects and Ext tests.** Define proper standards and proper costandards via simple objects of the stratum and the standardization/costandardization functors. For singleton strata take the largest quotient of $\Delta(i)$, respectively the largest submodule of $\nabla(i)$, in which $L(i)$ has multiplicity one. Equivalently the radical of the proper standard and the quotient of the proper costandard by its socle have support strictly below the label. For nonsingleton strata exclude *all* labels in the same stratum from those two supports. Prove the appropriate standard/proper-costandard Ext vanishing and filtration recognition criteria. The notation $\nabla$ and $\bar\nabla$ must remain distinct. For standardly stratified algebras prove the relative Ext-injectives in $\mathcal F(\Delta)$ form $\operatorname{add}T$, and identify them with $\mathcal F(\Delta)\cap\mathcal F(\bar\nabla)$. Obtain $T$ and the corresponding perpendicular identities through TiltingTheory T2.

For the totally ordered finite-dimensional case, use [AHLU, Lemma 1.2 and Theorem 1.6] for orthogonality, approximation and filtration tests, and [Theorem 2.1 and Proposition 2.2] for tilting and finite $\operatorname{add}T$-coresolutions. Its field presentation is distinct from the Artin and preorder extensions above.

[ADL98, Theorem 3.1] supplies an arbitrary-field Ext-vanishing and filtration criterion, stated for right proper standards and costandards; transport it through finite-dimensional duality to the left-module convention. Its Theorem 2.5 supplies the division-dimension weights in the reciprocity formula below.

For the prestandardly stratified Artin case, identify $\bar\nabla(j)$ with the largest submodule of the injective hull $I(j)$ containing $L(j)$ whose quotient by $L(j)$ has composition factors in strictly lower strata. Prove $\operatorname{Hom}_A(\Delta(i),\bar\nabla(j))=0$ for $i\ne j$, identify the diagonal Hom with $\operatorname{End}_A(L(j))$, and prove positive-Ext vanishing. If $R$ is the commutative Artinian coefficient ring and $d_i=\ell_R\operatorname{End}_A(L(i))$, use additivity of Hom lengths along standard flags to prove uniqueness of their multiplicities and

$$
d_j(P(i):\Delta(j))=d_i[\bar\nabla(j):L(i)].
$$

This supplies S4.4 without a splitness assumption. [Fri07, §§2–4] gives the algebraically closed field case; the Artin formulation uses lengths over $R$ and the following argument.

*Proof route.* Let $K(i)$ be the kernel of $P(i)\twoheadrightarrow\Delta(i)$, and let $C(j)$ be the largest submodule of $I(j)$ containing $L(j)$ whose quotient by $L(j)$ is supported strictly below $\lambda=\rho(j)$; it exists because that support condition is closed under sums and quotients. (1) For the quotient $q:\mathcal C_{\leq\lambda}\to\mathcal C_\lambda$ of S0.4, with fully faithful right adjoint $q_*$, adjunction shows that $q_*L_\lambda(j)$ has simple essential socle $L(j)$ and quotient in $\mathcal C_{<\lambda}$, so it embeds in $C(j)$. The unit embeds $C(j)$ in $q_*qC(j)\cong q_*L_\lambda(j)$, because its kernel lies in $\mathcal C_{<\lambda}$ and $L(j)$ is essential; comparing finite lengths gives $\bar\nabla(j)=q_*L_\lambda(j)\cong C(j)$ with its socle label. (2) A nonzero image of $\Delta(i)$ in $C(j)$ has head $L(i)$ and socle $L(j)$; if it were not simple, its socle would lie in its radical, since its head is simple, so its head would occur in $C(j)/L(j)$, forcing $\rho(i)<\rho(j)\leq\rho(i)$. So every map factors through $L(j)$. For $\operatorname{Ext}^1$: if $\rho(i)\not<\rho(j)$, no standard factor of $K(i)$ is $\Delta(j)$, so $\operatorname{Hom}_A(K(i),C(j))=0$; otherwise extend $C(j)\hookrightarrow I(j)$ over an extension $E$ of $\Delta(i)$ by $C(j)$; as $E/L(j)$ is supported strictly below $\rho(j)$, maximality of $C(j)$ makes this a retraction onto $C(j)$ and splits the extension. Higher Ext vanishes by downward induction on $\rho(i)$ and dimension shifting. (3) Additivity of $\ell_R\operatorname{Hom}_A(-,C(j))$ along standard flags gives $\ell_R\operatorname{Hom}_A(M,C(j))=d_j(M:\Delta(j))$; exactness of $\operatorname{Hom}_A(P(i),-)$ on a composition series of $C(j)$ then gives the displayed identity.

Define weak proper stratification by additionally requiring $\ker(\bar\Delta(i)\twoheadrightarrow L(i))$ to have strictly lower-stratum factors and $\Delta(i)$ to have a filtration by $\bar\Delta(j)$ with $j\sim i$. Compare with [Fri04, (wPS1)–(wPS4)]; for partial orders recover proper stratification.

For a properly stratified Artin algebra construct the characteristic cotilting module $C$ by applying the tilting construction to the opposite algebra and Artin duality, and prove $\operatorname{add}C=\mathcal F(\bar\Delta)\cap\mathcal F(\nabla)$. This construction precedes its dimension formulas and the two-step duality; no equality between $T$ and $C$ is assumed.

**S1.4 — Frisk's distinguishing examples.** Construct the bound-quiver examples [Fri04, §6.2] with $1<2\sim3$, and [§6.4] with $1\sim2<3\sim4$. Compute projectives, standards, proper standards and stratum algebras, and verify weak proper stratification. For the first example prove that no partial order on its three simple classes gives standard stratification. These computations test S1.2's distinction using QuiverRepresentations' path-algebra and quotient constructions.

## Layer 2: Heredity chains and finite highest weight categories

**S2.1 — Ring formulation.** Over a semiprimary ring define a left heredity ideal $J$ by $J^2=J$, projectivity as a left module, and $J(\operatorname{rad}A)J=0$. Define finite heredity chains using the corresponding condition in successive quotient rings. Develop quotient, opposite-ring, Morita and corner statements with the hypotheses needed by each, and the idempotent descriptions and construction theorem of [DR89]. Use native two-sided ideals for ring quotients. Keep this ring-theoretic theory independent of Artin duality and composition multiplicities.

Use the modern proof in [GKP, Corollary 2.4]: a heredity chain containing $AeA$ exists exactly when $A/AeA$ and $eAe$ are quasihereditary, multiplication $Ae\otimes_{eAe}eA\to AeA$ is an isomorphism, and some heredity chain of $eAe$ gives good filtrations on both $Ae$ as a right module and $eA$ as a left module. For a descending heredity chain $(J_i)$, define goodness by projectivity of $J_iM/J_{i+1}M$ over $A/J_{i+1}$, and dually on the right. Prove its comparison with $\mathcal F_{\operatorname{Add}}(\Delta)$ [GKP, Lemma 2.3], using S0.3 for the Artin specialization.

For the Artin specialization, [APT, Corollary 5.3] supports the left/right heredity comparison; [Corollary 6.2] treats ideals in chains with projective successive layers.

**S2.2 — Artin equivalences.** For an Artin algebra and a finite partial order prove equivalence of the compatible heredity-chain and module-theoretic quasihereditary definitions: projectives have standard filtrations with the specified triangular kernels and each standard has division endomorphism ring. Include the comparison with the adapted-order definition, deriving adaptedness from the triangular projective-filtration conditions as in [Con16, Proposition 1.4.12]. Give the intrinsic formulation in an abelian length category with finitely many simple classes and a projective generator $P$, and prove invariance under exact equivalence. To recover an Artin algebra from the category, assume linearity over a commutative Artinian ring $R$ and finiteness of $\operatorname{End}(P)$ over $R$. Then $\operatorname{Hom}(P,-)$ identifies it with the finitely generated left modules over $\operatorname{End}(P)^{\mathrm{op}}$. The split version adds the scalar-endomorphism isomorphisms. [DR92, §1; KK, §1.]

**S2.3 — Homological and numerical API.** Prove standard/costandard Hom and positive-Ext orthogonality, filtration recognition by Ext in degree one, finite projective dimensions of standards, finite injective dimensions of costandards, and finite global dimension. Include the bound $\operatorname{gldim}A\leq2|I|-2$ for a nonzero quasihereditary Artin algebra. Prove BGG reciprocity with division-ring multiplicities; over a field the dimension form is

$$
(P(i):\Delta(j))\dim_{\Bbbk}\operatorname{End}(\Delta(j))
=[\nabla(j):L(i)]\dim_{\Bbbk}\operatorname{End}(L(i)).
$$

Derive the split formula only after imposing the scalar-endomorphism condition. Construct standard and simple bases in $K_0$, change-of-basis matrices and the induced Euler pairing.

For the field dimension formula, specialize [ADL98, Theorem 2.5] to the quasihereditary case, where proper costandards are costandards.

For the Artin global-dimension induction, see [APT, Theorem 5.4 and Corollary 5.9].

**S2.4 — Field extensions and separability.** Prove split quasiheredity is preserved by arbitrary field extension, identifying the base-changed standards and costandards. For a nonsplit quasihereditary algebra with separable semisimple quotient, prove preservation of quasiheredity under field extension through its heredity chain; allow the simple labels to split and refine accordingly. Prove the trace, Hom and finite-filtration comparisons used in these statements. Exhibit a nontrivial finite purely inseparable field extension $L/\Bbbk$: the semisimple algebra $L$ becomes a nonsemisimple local algebra after tensoring with $L$, showing that an arbitrary-field theorem cannot silently drop the separability or splitness hypothesis. This target supplies the field-extension assertions in the hypothesis ledger.

## Layer 3: Characteristic tilting and standardization

**S3.1 — Specialize the approximation results.** Construct the indecomposable $T(i)$ and their triangular standard and costandard filtrations. Prove

$$
\operatorname{add}T=\mathcal F(\Delta)\cap\mathcal F(\nabla),\qquad
\mathcal F(\Delta)={}^\perp T,\qquad
\mathcal F(\nabla)=T^\perp
$$

for quasihereditary Artin algebras. Obtain the finite coresolution/resolution descriptions from TiltingTheory T2, adding the finite-global-dimension specialization needed for these identities. Prove functorial finiteness of both filtered categories and their almost split sequences using TiltingTheory T1.4. Identify explicitly which arguments are applications of Auslander–Reiten and Auslander–Smalø and which are additional Ringel constructions. [DR92, Proposition 3.2; KK, §2; R91.] In the totally ordered field case, compare [AHLU, Theorem 2.4(iii)]; its proof of Proposition 2.2 identifies the Wakamatsu-lemma input as [AR, 1.3].

**S3.2 — Standardization.** For a standardizable family over a field (the directed radical-Hom and Ext conditions of Dlab–Ringel, §3), construct a quasihereditary algebra and an exact equivalence of its standard-filtered category with the given filtered category. Prove uniqueness up to the appropriate Morita equivalence. State the division-endomorphism hypotheses explicitly and retain the preorder version of S1.1 as a separate theorem, with its own hypotheses.

Construct the projective generator here by the finite sequence of universal extensions under the stated directedness and endomorphism hypotheses. S7.4 subsequently adds the derived comparison for strictly full exceptional sequences; it is not an input to this construction.

For S1.1's standardly stratified specialization over a field, use [ADL08, Proposition 2.1 and Theorem 2.2]: the construction retains the directed Hom and Ext conditions while allowing nondivision endomorphism rings. This supports the filtered-category equivalence and Morita uniqueness; the quasihereditary conclusion in S3.2 requires its additional endomorphism hypothesis.

## Layer 4: Essential orders and equivalence of structures

The standardly stratified statements in S4.1 and S4.3 use finite-dimensional algebras over an arbitrary field. S4.2 uses quasihereditary Artin algebras; S4.4 uses prestandardly stratified Artin algebras and a fixed partition into strata.

**S4.1 — Intrinsic relation.** For a standardly stratified algebra with a partial order, let $\leq_{\mathrm{ess}}$ be the reflexive transitive closure of

$$
\mu\preceq\lambda\quad\Longleftrightarrow\quad
[\Delta(\lambda):L(\mu)]\ne0
\ \text{or}\quad
[\bar\nabla(\lambda):L(\mu)]\ne0.
$$

Prove it is contained in the given order, hence antisymmetric, and that replacing the order by it preserves the structure and the defining standard/proper-costandard objects. Develop the coarsest-order universal property, restriction to compatible subsets, order-isomorphism invariance and computable finite closure. In the quasihereditary case proper costandards are costandards; identify this relation with Coulembier's definition using standard supports and projective standard-filtration multiplicities. [C, Definition 1.2.5; MPW, §2; CK, Definition 2.5.]

**S4.2 — Equivalent highest weight structures.** For a quasihereditary Artin algebra prove equivalence of: the same standard modules; the same costandard modules; the same standard-filtered category; the same costandard-filtered category; the same basic characteristic tilting module; the same essential order. Use the adapted-order definition and refinement comparison from S0.5. Prove uniqueness of the minimal adapted order in each equivalence class, and construct the partially ordered set of quasihereditary structures via reverse inclusion of $\mathcal F(\Delta)$, with its relation to the tilting order. [FKR, Proposition 2.9 and Lemma 2.18.]

**S4.3 — Duality rigidity.** Over a field, prove the uniqueness of the highest weight structure up to this equivalence under a simple-preserving contravariant duality [C, §4.3.1, specialized to finite posets]. Include the standardly stratified analogue, using proper costandards and the hypotheses of [MPW, §2]. Record division-ring dimensions where the field is not split. No theorem here assigns a canonical order to an arbitrary finite preorder by forgetting its internal stratum data.

**S4.4 — Essential order with fixed strata.** Let $A$ be a prestandardly stratified Artin algebra and fix the surjection $\rho:I\twoheadrightarrow\Lambda$ from its simple labels to its preorder equivalence classes. On $\Lambda$, take the reflexive transitive closure of the pairs

$$
(\rho(i),\rho(j))\quad\text{such that}\quad
[\Delta(j):L(i)]\ne0\quad\text{or}\quad
[\bar\nabla(j):L(i)]\ne0.
$$

Prove this is a partial order contained in the original order on $\Lambda$. Its pullback to $I$ has exactly the original equivalence classes, preserves the labeled standards and proper costandards, and preserves prestandard stratification and the two corresponding filtered categories. Prove it is the least partial order on this fixed $\Lambda$ making $A$ prestandardly stratified with the same labeled standards. For singleton strata recover S4.1's relation.

*Proof route.* Every generating pair lies in the original order, so the closure $\leq_e$ is contained in it and is antisymmetric, and its pullback has the original strata. Write $K_e(j)$ for the trace kernel defining the new standard. Since $\leq_e$ is smaller, $K(j)\subseteq K_e(j)$; all composition factors of $\Delta(j)$ lie in the new lower set, so S0.2's trace universal property gives $K_e(j)\subseteq K(j)$, and the labeled standards agree. If $\Delta(j)$ occurs in a standard flag of $K(i)$, S1.3's identity gives $[C(j):L(i)]>0$, hence $\rho(i)\leq_e\rho(j)$, strictly because the strata differ; the same flags therefore witness prestandard stratification for $\leq_e$. The quotient $C(j)/L(j)$ is supported strictly below $\rho(j)$ for $\leq_e$, and the new strict lower set lies in the old one, so the largest-submodule characterization preserves the proper costandards. For minimality, let $\leq'$ be another order on $\Lambda$ giving prestandard stratification with the same labeled standards. Standard supports force the first kind of pair. Counting lengths with S1.3's identity for the original $C(j)$, which involves only the modules $\Delta(j)$ and $C(j)$, shows that $[C(j):L(i)]>0$ with $i\neq j$ puts $\Delta(j)$ into the $\leq'$-flag of $P(i)$ below its top $\Delta(i)$; hence $\rho(i)<\rho(j)$ for $\leq'$. In detail, append the quotient $\Delta(i)$ to a triangular kernel flag for the competing order. Apply the *original* functor $\operatorname{Hom}_A(-,C(j))$ to that flag. Its additivity depends only on Ext vanishing for the labeled modules. For $i\ne j$ the top contributes zero, so the strictly positive length $d_i[C(j):L(i)]$ must come from a kernel factor labeled $j$. No comparison of the two orders' proper costandards is needed.

Conversely, any partial order on the same strata containing $\leq_e$ presents this structure. The original standards still have allowed support, and every original kernel factor has simple head in a strictly higher stratum for that order. It therefore has no nonzero map to a module supported in the lower set. The same holds for the filtered kernel, so the original quotient has the universal property of the new standard. The same kernel flags prove prestandard stratification. The old $C(j)$ embeds in the new proper costandard by the strict support of its quotient by $L(j)$. Applying S1.3 in both orders with the same projective flag gives the same composition multiplicity at every simple, hence equality in the chosen hull. This proof takes place in the ambient finite-length module category. Its exact subcategories of filtered modules inherit the resulting equality. An arbitrary exact category does not supply the simple supports or injective hulls used in the argument.

Keep $\rho$ as part of the structure. For $A=\Bbbk\times\Bbbk$, compare a single stratum containing both simples with two singleton strata: both have $\Delta(i)=\bar\nabla(i)=L(i)$, but the fixed partitions are different. The target preserves the supplied partition; it does not claim that the standard and proper-costandard families recover that partition. Extension of duality rigidity to arbitrary preorders, changes of strata, and the general semiprimary setting are outside this target.

## Layer 5: Ringel duality and tensor products

**S5.1 — Duality.** Set $B=\operatorname{End}_A(T)^{\mathrm{op}}$. Prove $B$ is quasihereditary on the opposite order; construct the exact equivalence $\operatorname{Hom}_A(T,-):\mathcal F_A(\nabla)\simeq\mathcal F_B(\Delta)$, its inverse and its effect on distinguished objects. Prove double Ringel duality up to Morita equivalence and compatibility with equivalent orders. Apply TiltingTheory T3 to the characteristic tilting module and prove that the resulting bounded derived equivalence restricts to this filtered equivalence. This derived statement is confined to the finite setting. [KK, §3; AHLU, Theorem 2.6, for the filtered comparison in the totally ordered field case.]

**S5.2 — Ringel duality for stratified algebras.** For standardly stratified finite-dimensional algebras with a total order on simple labels, construct $B=\operatorname{End}_A(T)^{\mathrm{op}}$, with opposite order. Prove

$$
\operatorname{Hom}_A(T,-):
\mathcal F_A(\bar\nabla)\simeq\mathcal F_B(\bar\Delta),
\qquad
D\operatorname{Hom}_A(-,T):
\mathcal F_A(\Delta)\simeq\mathcal F_B(\nabla),
$$

including exactness, inverses and the images of the labeled filtration factors. Here $D$ is finite-dimensional vector-space duality with its induced module actions. Prove that $B^{\mathrm{op}}$ is standardly stratified, and recover $A$ up to Morita equivalence by the cotilting/opposite-side construction. [AHLU, Theorem 2.6.] Implement the arbitrary-field dimension adjustments stated in that source, retaining division endomorphism rings. For genuine preorders prove the corresponding prestandard statements over an algebraically closed field using [Fri04, Theorem 1 and Proposition 1; Fri07], with S1.2's terminology translation. The standard stratification of $B$ itself is an additional property tested in S5.3. Recover S5.1 when the strata are semisimple singletons.

**S5.3 — Proper stratification and two-step tilting.** Keep the characteristic modules $T$ and $C$ distinct, with their descriptions from S1.3. The finitistic-dimension invariant is supplied by TiltingTheory T0.3; the additional estimates in S6.1–S6.2 are not prerequisites here. For a standardly stratified finite-dimensional algebra put

$$
S(i)=\operatorname{Tr}_{\bigoplus_{j<i}T(j)}T(i),\qquad
N(i)=T(i)/S(i).
$$

Prove that $B=\operatorname{End}_A(T)^{\mathrm{op}}$ is properly stratified exactly when every $S(i)$ belongs to $\mathcal F(N)$, equivalently every $T(i)$ does. Prove that the class of properly stratified algebras with $\operatorname{add}T=\operatorname{add}C$ is preserved by Ringel duality. [FM, Theorems 3 and 5.] For genuine preorders use strict lower strata in the trace and prove the weak-proper versions of [Fri04, Theorems 2–3]. Include [Fri04, §6.1]'s counterexample to preservation without the criterion.

When $B$ is properly stratified, pull its characteristic tilting module back through S5.2's first filtered equivalence to obtain $H$. Prove that $H$ is a classical tilting module in TiltingTheory T2.1's finite-projective-dimension sense. Prove that the modules of finite projective dimension are exactly those with a finite $\operatorname{add}H$-coresolution, that this category is contravariantly finite, and that

$$
\operatorname{findim}A=\operatorname{pd}_A H.
$$

Define the two-step dual $A^{(2)}=\operatorname{End}_A(H)$, with ordinary composition. Prove that $A^{(2)}$ is standardly stratified, its Ringel dual is Morita equivalent to $B^{\mathrm{op}}$, and repeating this two-step construction recovers $A$ up to Morita equivalence. Track the actions explicitly: $D\operatorname{Hom}_A(-,H)$ takes values in left $(A^{(2)})^{\mathrm{op}}$-modules and restricts to an exact equivalence between the finite-projective-dimension category of $A$ and the finite-injective-dimension category on that side. [FM, Proposition 9, Proposition 14, Theorems 17–18 and 29, and Proposition 30.] The singleton-stratum results use the source's stated arbitrary-field extension, with division-dimension corrections.

For the preorder version retain [Fri04]'s algebraically closed field assumption and require $B$ to be weakly properly stratified. For the finite-projective-dimension coresolution theorem, contravariant finiteness, the finitistic-dimension equality and the restricted two-step equivalence, impose in addition $\operatorname{findim}A(\lambda)=0$ for each stratum algebra

$$
A(\lambda)=\operatorname{End}_A\!\left(\bigoplus_{\rho(i)=\lambda}\Delta(i)\right)^{\mathrm{op}}.
$$

This is [Fri04, §4.2, condition (1)], with the endomorphism convention translated; it is automatic for singleton strata because these algebras are local. The construction and tilting property of $H$, and the two-step algebra comparison, precede that extra condition. [Fri04, Proposition 4, Theorems 4–5 and 7, and Proposition 7.] State these separate hypothesis sets on the respective theorems.

**S5.4 — Tensor products.** Let $A$ and $B$ be split finite-dimensional quasihereditary algebras over the same field $\Bbbk$. Equip $I_A\times I_B$ with componentwise order. Prove split quasiheredity of $A\otimes_{\Bbbk}B$ and the labeled identifications

$$
X_{A\otimes B}(i,j)\cong X_A(i)\otimes_{\Bbbk}X_B(j)
\quad\text{for }X=L,P,I,\Delta,\nabla,T.
$$

Construct the projective standard flags by tensoring and refining the two projective-cover sequences; use finite-dimensional duality for costandards and injectives, and the filtration/Ext tests for tiltings. Prove the required simple-label classification from split semisimple quotients and nilpotent radicals. For chosen basic characteristic tilting generators prove the algebra isomorphism

$$
R(A\otimes_{\Bbbk}B)\cong R(A)\otimes_{\Bbbk}R(B),
\qquad R(A)=\operatorname{End}_A(T_A)^{\mathrm{op}},
$$

using the finite-dimensional Hom–tensor comparison. With other additive generators state the result up to Morita equivalence. Supply the Hom and Ext tensor comparisons needed by these proofs over a field. [Ch, §2, especially its opening structural-module identities and Proposition 4.] The source assumes an algebraically closed field; the argument specified here is the split arbitrary-field extension. Arbitrary nonsplit tensor products require additional separability and label analysis and are outside this target. This is the ungraded tensor-product theorem; no wreath-product or Koszul results are included.

## Layer 6: Filtration dimensions and strong quasiheredity

**S6.1 — Good filtration dimensions.** For a standardly stratified Artin algebra with singleton strata, define $\bar\nabla$-filtration dimension of a finitely generated module $M$ as the least $d\geq0$ admitting an exact coresolution $0\to M\to X_0\to\cdots\to X_d\to0$ with $X_i\in\mathcal F(\bar\nabla)$. Use the native homological-dimension convention for the zero object and for infinity, and prove compatibility with this least-length definition. Prove finiteness, the dimension-shifting inequalities for short exact sequences, and the tests

$$
\bar\nabla\text{-}\operatorname{fd}(M)\leq d
\quad\Longleftrightarrow\quad
\operatorname{Ext}_A^{q}(\Delta(i),M)=0\ \ (q>d,\ i\in I)
\quad\Longleftrightarrow\quad
\operatorname{Ext}_A^{q}(T,M)=0\ \ (q>d).
$$

Distinguish the supremum over all finitely generated modules from the value on the regular module before proving

$$
\sup_M\bar\nabla\text{-}\operatorname{fd}(M)
=\operatorname{pd}_A T
=\bar\nabla\text{-}\operatorname{fd}({}_AA)
=T\text{-}\operatorname{codim}({}_AA).
$$

Here $T$-codimension uses finite coresolutions by $\operatorname{add}T$. [ZC, Definition 1.2, Lemma 1.3, Proposition 2.1 and Theorem 2.5.]

For a properly stratified algebra use S1.3's characteristic cotilting module $C$ with $\operatorname{add}C=\mathcal F(\bar\Delta)\cap\mathcal F(\nabla)$. Prove the dual statements for finite $\mathcal F(\bar\Delta)$-resolutions and $\operatorname{id}_A C$, using Artin duality. In the quasihereditary specialization proper objects are ordinary objects and $C=T$; prove

$$
\max\{\operatorname{pd}_A T,\operatorname{id}_A T\}
\leq\operatorname{gldim}A
\leq\operatorname{pd}_A T+\operatorname{id}_A T.
$$

[ZC, Theorem 2.7 and Corollaries 2.8–2.11.] [Par] develops good filtration dimensions for Schur algebras. S6.1 uses [ZC] for the general dimension formulas.

**S6.2 — Little finitistic dimensions.** Use TiltingTheory T0.3's little finitistic dimensions and its Artin-duality comparison. For a nonzero finite-dimensional algebra over an arbitrary field, standardly stratified for a total order on its $n$ individual simple classes, prove

$$
\operatorname{findim}A\leq2n-2,\qquad
\operatorname{findim}A^{\mathrm{op}}\leq2n-2.
$$

Implement the primitive-idempotent/projective-ideal induction and its quotient dimension estimates, using [AHLUfd, Theorems 2.1–2.2 and 3.1] and translating the source's right-module convention. Morita reduction removes its convenience assumption that the algebra is basic. A partial-order version requires the order-refinement comparison before applying this theorem. The number $n$ counts simples, not arbitrary preorder strata; S1.2's one-stratum case is not a hypothesis for this bound.

For a properly stratified Artin algebra with $\operatorname{add}T=\operatorname{add}C$, prove the additional bound $\operatorname{findim}A\leq\operatorname{pd}_A T+\operatorname{id}_A T$ [ZC, Theorem 2.10]. Use TiltingTheory T1–T2's approximation machinery where applicable and compare this estimate with S6.1's quasihereditary specialization. The sharper two-step formula and contravariant finiteness under its hypotheses are S5.3; finiteness of the numerical supremum alone is not used to infer contravariant finiteness.

**S6.3 — One-sided strong quasiheredity.** For a quasihereditary Artin algebra with its specified order, define left strong quasiheredity by $\operatorname{pd}_A\Delta(i)\leq1$ for every $i$. Define right strong quasiheredity by the corresponding condition on $A^{\mathrm{op}}$, with the same labels and order; equivalently, $\operatorname{id}_A\nabla(i)\leq1$. Prove the equivalences between left strong quasiheredity, every object of $\mathcal F(\Delta)$ having projective dimension at most one, $\operatorname{pd}_A T\leq1$, and closure of $\mathcal F(\nabla)$ under quotients. Include the description $\mathcal F(\nabla)=\operatorname{Gen}T$, where $\operatorname{Gen}$ uses quotients of finite sums. Derive these from TiltingTheory T2.2's general tilting identities and the filtration API here, following [DR92, Lemma 4.1 and §5; R10, Appendix A1].

Prove $\operatorname{gldim}A\leq n$ for a nonzero left or right strongly quasihereditary Artin algebra with $n$ simple classes, using [R10, §4]. If the same order is strong on both sides, prove $\operatorname{gldim}A\leq2$. Prove that Ringel duality exchanges the two one-sided strong conditions, with opposite order. [R10, Appendix A2.] The converse recognition for global dimension two is S8.4 and permits two different orders.

**S6.4 — Strong heredity chains and rejective subcategories.** Strengthen a descending heredity chain $A=J_0\supset\cdots\supset J_n=0$ by requiring each $J_i$, as an ideal of the original algebra $A$, to be projective on the specified side. Prove its equivalence with the corresponding one-sided strong quasihereditary structure, allowing refinement to a complete chain. This projectivity over $A$ is stronger than projectivity of successive heredity factors over quotient rings. [Tsu, Definition 3.1 and Proposition 3.7.]

Use TiltingTheory T4's rejective subcategories, factorization ideals and total rejective chains. In the category of finitely generated projective left modules, prove that $AeA$ is projective as a left $A$-module exactly when $\operatorname{add}(Ae)$ is right rejective. Deduce the correspondence between left strong heredity chains and total right rejective chains, and the dual correspondence for right strong heredity chains. Transport [Tsu, Definitions 3.11 and 3.19, Propositions 3.12 and 3.16, and Theorem 3.22] from its right-module convention. Categorical monomorphisms and epimorphisms in a projective subcategory require explicit comparison with ambient module maps; do not identify them by definition. This target owns the projective-ideal and strong-heredity comparisons required for S8.4; the abstract rejective-category interface is supplied by TiltingTheory T4.

## Layer 7: Compatible idempotents, recollements and derived categories

S7.1 uses finite-dimensional algebras over an arbitrary field. S7.2–S7.3 use Artin algebras; S7.4 states its own coefficient and finiteness hypotheses.

**S7.1 — Essential-order truncation.** Relate lower ideals and upper coideals for the essential order to standardly stratified quotient and corner algebras. For a sum $e$ of pairwise orthogonal primitive idempotents, prove the criterion that $AeA$ occurs as a step of the standard stratification of some order presenting the same labeled standard modules exactly when its support is an upper coideal for the essential order. The quantifier matters: for the path algebra of $1\to2$ with $1<2$ the essential order is $1<2$, yet $Ae_1A$ is a heredity ideal for the inequivalent order $2<1$ although $\{1\}$ is not an upper set. Build the resulting module-category recollement, identify its standard/proper-costandard objects and its restriction to the relevant filtered categories. State explicitly which ideals/corners inherit quasiheredity. [CK, §3.]

Supporting references for stratifying ideals and the ordered quotient/corner arguments are [ADL00, Proposition 1.4 and Theorem 1.5] and [ADL11, §§2–3, especially Theorem 3.2]. Their orders are fixed total orders; the essential-order criterion is supplied by [CK].

Use [APT, §1, Proposition 1.3 and Theorem 2.1] for the underlying homological ideal theory. For $J=AeA$, strong idempotence means that the canonical maps $\operatorname{Ext}_{A/J}^n(X,Y)\to\operatorname{Ext}_A^n(X,Y)$ are isomorphisms for all $n\geq0$ and finitely generated $A/J$-modules $X,Y$. Distinguish this from $J^2=J$. Theorem 2.1 characterizes strong idempotence by a projective resolution of $J$ with terms in $\operatorname{add}(Ae)$; [ADL00, Proposition 1.4] and [ADL11, Definition 2.1] provide the stratifying-ideal comparison.

**S7.2 — Highest weight recognition by homological recollements.** For an Artin algebra $A$, prove that $A\text{-}\mathrm{mod}$ is a finite highest weight category if and only if there is a finite chain of Serre subcategories $0=\mathcal C_0\subset\mathcal C_1\subset\cdots\subset\mathcal C_n=A\text{-}\mathrm{mod}$, with each inclusion part of an abelian recollement whose quotient is $D_i\text{-}\mathrm{mod}$ for a division ring $D_i$, and whose inclusion induces isomorphisms on all Ext groups. Specify all six abelian functors and adjunctions. Recover $\Delta(i)$ as the image of the regular left $D_i$-module under the left adjoint, followed by inclusion into $A\text{-}\mathrm{mod}$; identify $\mathcal C_i$ with the Serre category generated by $\Delta(1),\ldots,\Delta(i)$. Conversely, choose a linear extension of a highest weight order and construct this chain. Prove that the inclusion, its left adjoint, the left standardization functor and the quotient functor restrict to exact functors on the standard-filtered categories. The criterion includes the chosen abelian categories and homological inclusions; a decomposition of a triangulated category alone is not its hypothesis. [KR17, Definition 2.3, Lemma 3.2, Theorem 3.4 and Remark 3.5(3).]

For the forward construction use S2.1–S2.2 and the strong-idempotence comparison above. For the converse, lift the projective generators inductively by universal extensions, using the Ext-finiteness supplied by the Artin hypotheses, and verify the triangular standard flags. This is the Artin specialization of [KR17, Theorem 3.4]; retain the division rings rather than replacing them by the coefficient field.

**S7.3 — Bounded derived recollements along a heredity chain.** At a primitive heredity step in a quasihereditary Artin algebra, put $J=AeA$, $B=A/J$ and $D=eAe$, with $D$ a division ring. Construct the recollement of $D^b(B\text{-}\mathrm{mod})$, $D^b(A\text{-}\mathrm{mod})$ and $D^b(D\text{-}\mathrm{mod})$. For left modules, identify $i_*$ with restriction along $A\to B$, $j^*$ with $e(-)$, and the four adjoints with

$$
i^*=B\otimes_A^{\mathbf L}(-),\qquad i^!=\mathbf R\operatorname{Hom}_A(B,-),\qquad
j_!=Ae\otimes_D^{\mathbf L}(-),\qquad j_*=\mathbf R\operatorname{Hom}_D(eA,-).
$$

Record the bimodule actions, construct the adjunction isomorphisms, prove full faithfulness of $i_*,j_!,j_*$, and construct the two distinguished triangles from the units and counits. Prove preservation of bounded complexes with finitely generated cohomology using the Artin hypotheses and S2.3's finite homological dimensions. Iterate through the chain, separating simple blocks of semisimple factors and applying Morita equivalence to obtain division-ring factors. Identify their regular modules under the successive left and right adjoints with standards and costandards in the relevant Serre subcategories. Relate $D_i$ to $\operatorname{End}(\Delta(i))^{\mathrm{op}}$; the factors are $D^b(\Bbbk\text{-}\mathrm{mod})$ only in the split field specialization. Compare degree-zero functors with S7.2. [KR17, Remark 3.5(4); PS88 for the foundational derived viewpoint.]

Reuse the generic triangulated recollement interface in EtaleDualityAndPerverseSheaves §2.2. Instantiate TiltingTheory T3.1's generic Artin-bimodule tensor/Hom constructions with the bimodules $B$, $Ae$, and $eA$, using its opposite-side forms for the right adjoints. This target proves the heredity-specific homological bounds, full faithfulness and recollement triangles; it does not reconstruct the generic adjunction. An idempotent ideal without the homological hypotheses does not supply these conclusions.

**S7.4 — Standards and strictly full exceptional sequences.** For a finite sequence $(E_1,\ldots,E_n)$ in an abelian category, define exceptionality by division endomorphism rings, vanishing of $\operatorname{Ext}^p(E_i,E_i)$ for $p>0$, and vanishing of $\operatorname{Ext}^p(E_i,E_j)$ for $i>j$ and $p\geq0$. Define fullness as generation of the bounded derived category as a triangulated category, and strict fullness as the assertion that the inclusion of the extension-closed exact category $\mathcal F(E_1,\ldots,E_n)$ induces a triangle equivalence on bounded derived categories. For a quasihereditary Artin algebra prove

$$
D^b(\mathcal F(\Delta))\simeq D^b(A\text{-}\mathrm{mod}),
$$

using finite resolutions by projectives inside $\mathcal F(\Delta)$, and prove that the standards, in a linear extension of their order, form a strictly full exceptional sequence. [KR17, Definition 5.1, Lemma 5.5 and Proposition 5.7.]

For the converse comparison, let $R$ be a commutative Artinian ring and $\mathcal C$ an $R$-linear abelian category with $\operatorname{Hom}_{\mathcal C}(X,Y)$ and $\operatorname{Ext}^1_{\mathcal C}(X,Y)$ finite over $R$ for all objects. Prove that a sequence in $\mathcal C$ is strictly full exceptional if and only if a triangle equivalence $D^b(\mathcal C)\simeq D^b(\mathcal C')$, for a finite highest weight category $\mathcal C'$, carries it to the standard sequence. Construct a projective generator $P$ of $\mathcal F(E)$ by universal extensions, the quasihereditary Artin algebra $\operatorname{End}_{\mathcal C}(P)^{\mathrm{op}}$, and the comparison through its standard-filtered category. Include the exact-category derived functor induced by each filtered equivalence. [KR17, Theorem 5.2 and Lemma 5.8.] The conclusion supplies a highest weight heart $\mathcal C'$; it does not assert that the original heart $\mathcal C$ is highest weight. Strict fullness is essential: [KR17, Examples 5.9–5.10] distinguishes it from fullness.

## Layer 8: Recognition of the principal examples

**S8.1 — Recognition from Verma flags.** Work over $\mathbb C$ with a finite-dimensional semisimple Lie algebra and a triangular decomposition. The input is a Hom-finite abelian length category realizing a generalized central-character summand of BGG category $\mathcal O$, with a finite complete set of distinct simples $L(\lambda)$, projective covers, and an exact restricted duality fixing the simples. Use the root order, with $\mu\leq\lambda$ if $\lambda-\mu$ is a nonnegative integral combination of simple roots. Given Verma modules $M(\lambda)$ with simple head $L(\lambda)$, scalar endomorphisms and support at weights $\leq\lambda$, assume epimorphisms $P(\lambda)\to M(\lambda)$ whose kernels have finite flags by $M(\nu)$ for $\nu>\lambda$. Prove that these data identify the summand as a finite split highest weight category. For a lower-supported quotient of $P(\lambda)$ the restriction to the kernel vanishes: each higher flag factor has simple head outside the allowed set. Thus $M(\lambda)$ is the trace standard. Apply S2.2 and dualize to identify the costandards with the restricted dual Vermas. The direct sum $P$ of the covers is a projective generator. Transport the structure to finite modules over $\operatorname{End}(P)^{\mathrm{op}}$ using $\operatorname{Hom}(P,-)$, and restrict it to each indecomposable block using the block projections. Central-character summands may decompose. Finite length here concerns objects in the category, including Verma modules of infinite vector-space dimension. [CPS88, Example 3.3(c) and Theorem 3.6.]

**S8.2 — Recognition from Weyl flags.** Use the native Schur algebra $S_k(n,r)$, the convolution dual of homogeneous degree-$r$ matrix coordinates, for $n\geq1,\ r\geq0$ over any field $k$. Index candidate Weyl modules $W_\lambda$ by partitions of $r$ of length at most $n$, putting $\mu\leq\lambda$ when $\lambda$ dominates $\mu$. Take as inputs their distinct split simple heads exhausting the simples, scalar endomorphisms, composition factors of label $\leq\lambda$, a simple-preserving exact contravariant duality carrying them to dual Weyl modules, and projectives $Q_\lambda\twoheadrightarrow W_\lambda$ with strictly higher Weyl-filtered kernels. Prove that the trace standards are $W_\lambda$, the costandards are the dual Weyl modules, and the algebra with dominance order is split quasihereditary. The criterion applies in positive characteristic as well as characteristic zero. [K21, Theorem 8.6.6 and Lemma 8.6.15.]

For the passage to covers, a map between Weyl modules can be nonzero only in increasing order by the head and support conditions. Applying Hom to the presentations by $Q_\lambda$ shows that nonzero degree-one Ext requires a strict increase. Hence S1.1 gives summand closure for flags by the higher Weyl modules (apply it to that subfamily). The cover of the simple head also covers $W_\lambda$: lift the head cover to $W_\lambda$ and use its simple head to see that the lift is onto. Split this projective cover off $Q_\lambda$ over $W_\lambda$, using projectivity and cover minimality. Its kernel is a summand of the original flagged kernel. Now apply the trace argument of S8.1 and S2.2. This proves recognition from concrete module data without assuming quasiheredity to obtain the flags.

**A shared two-vertex calculation.** Over a field $k$ take the quiver $1\xrightarrow{i}2\xrightarrow{p}1$, with $pi=0$; products act from right to left. For left modules $P_j=Be_j$ has a basis of paths starting at $j$. Compute $P_1=\langle e_1,i\rangle$ and $P_2=\langle e_2,p,ip\rangle$. Right multiplication by $p$ identifies $P_1$ with $\operatorname{rad}P_2$. For $2<1$ this gives $\Delta_1=P_1,\ \Delta_2=L_2$, scalar standard endomorphisms and the strict kernel flag for $P_2$. The factor $L_2$ of $\Delta_1$ forces the entire essential order. Reversal of paths followed by interchanging the arrows fixes the vertices and the relation, giving the opposite-algebra comparison. Over $\mathbb C$ this is the algebra in Stroppel's presentation of the principal $\mathfrak{sl}_2$ block: vertex 1 labels the dominant Verma of highest weight $0$, vertex 2 the simple Verma of highest weight $-2$. Under that presentation compute the two projective Verma flags and dualize them. [Stroppel, §5.1.1](https://www.math.uni-bonn.de/ag/stroppel/Quivers.pdf#page=8).

For a concrete Schur example, identify $S_k(n,r)$ with the centralizer of right place permutations on $(k^n)^{\otimes r}$. Send a functional $f$ to the matrix with $(I,J)$-entry $f(\prod_{a=1}^r x_{i_a j_a})$. Matrix comultiplication gives matrix multiplication, and simultaneous permutation orbits of pairs of words are exactly the exponent matrices of degree $r$. The native dual monomial basis maps to the orbit indicator matrices, which form a basis of the centralizer. This proof includes finite fields and $r=0$.

In characteristic two take $n=r=2$. With $D=k[\mathfrak S_2]=k[\varepsilon]/(\varepsilon^2)$, the two equal-letter tensors span two trivial summands and the two mixed tensors give one regular summand. Thus $S_k(2,2)=\operatorname{End}_D(k^2\oplus D)$ up to the displayed comparison. Projecting to one trivial summand and the regular summand gives a full idempotent since the omitted summand is isomorphic to the retained trivial one. In the basic corner $\operatorname{End}_D(k\oplus D)$ take $p:D\to k$ to be reduction and $i:k\to D$ to send $1$ to $\varepsilon$. The idempotents, $i,p,ip$ form a basis with $pi=0$. Compute the dominance order $(1,1)<(2)$ under the corner equivalence: the maximal standard lifts to $\operatorname{Hom}_D(k,(k^2)^{\otimes 2})=\Gamma^2(k^2)$, the symmetric tensors of dimension three. The other standard is the determinant line $\bigwedge^2(k^2)$: the alternating quotient of tensor square kills the maps through a trivial summand. Use transpose duality for the costandards. The orbit basis gives dimension ten for the original algebra and the basic corner has dimension five.

**S8.3 — Hereditary algebras and every adapted order.** Prove, for an Artin algebra $A$, the equivalences

$$
A\text{ is hereditary}
\quad\Longleftrightarrow\quad
\text{every adapted order on its simples makes }A\text{ quasihereditary}.
$$

Prove also the equivalent condition using every total order on the simple classes. First prove the semiprimary ring statement that heredity is equivalent to the ability to refine every finite chain of idempotent two-sided ideals to a heredity chain. Derive the total-order formulation, then use S0.5's adapted refinement invariance for the partial-order formulation. Every total order is adapted; this does not assert quasiheredity for an arbitrary nonadapted partial order. Apply the theorem to the finite-dimensional hereditary path algebras supplied by QuiverRepresentations §4.1, without restricting the characterization to path algebras or to split fields. [DRQ89, Theorem 1; GKP, Corollary 3.1; FKR, Proposition 2.14.]

**S8.4 — Global dimension two.** Prove that every semiprimary ring of global dimension at most two admits a heredity chain. Implement the Dlab–Ringel choice of a primitive idempotent with minimal projective Loewy length, prove its generated ideal is a heredity ideal, verify that the quotient again has global dimension at most two, and induct on the number of simple classes. Use the opposite-ring comparison to respect the left-module convention. The conclusion is existence of a quasihereditary structure; the universal quantifier over adapted orders belongs to S8.3. Use native projective dimension in all left modules for the semiprimary argument and prove the quotient dimension estimate here. ArtinAlgebras §7.2 supplies the Artin specialization and §7.5 supplies its Auslander-algebra instances. [DRQ89, Theorem 2 and its preceding Proposition; the dimensions zero and one are covered by Theorem 1.]

In the Artin-algebra specialization prove the stronger existence of a left strongly quasihereditary structure and of a right strongly quasihereditary structure. Use S6.4's rejective-chain criterion: in the nonsemisimple case choose a simple of projective dimension one, remove its primitive projective, prove the complementary corner still has global dimension at most two, and lift the inductively constructed total rejective chain. Prove the needed comparison of monomorphisms in the smaller projective category with module monomorphisms. Apply the opposite-algebra argument for the other side. [Tsu, Theorem 4.1 and Lemma 4.2.] The two orders may differ; global dimension at most two does not guarantee one structure strong on both sides. Verify that distinction on [Tsu, Example 4.3], using the Auslander-algebra construction supplied by ArtinAlgebras. The stronger theorem retains its Artin hypothesis; the semiprimary recognition above remains a separate result.

## Worked examples

| Family | Input | Result |
| --- | --- | --- |
| BGG category $\mathcal O$ | Finite summand with the projective and restricted-duality data in S8.1 | Recognition for the summand and its blocks, with the rank-one quiver calculation |
| Classical Schur algebras | Native coefficient dual, Weyl-module and flag data in S8.2 | Dominance recognition over fields, explicit $S_k(2,2)$ calculation in characteristic two |
| Hereditary algebras | [ArtinAlgebras §7.2](../ArtinAlgebras/README.md#72-global-dimension) and [QuiverRepresentations §4.1](../QuiverRepresentations/README.md#41-projective-resolutions-and-native-ext) | S8.3, including the converse and all adapted orders |
| Algebras of global dimension two | [ArtinAlgebras §7.2](../ArtinAlgebras/README.md#72-global-dimension) and [§7.5](../ArtinAlgebras/README.md#75-the-auslander-correspondence) | S8.4 gives semiprimary quasiheredity and the two one-sided strong structures over Artin algebras |

The following smaller computations test definitions and conventions:

- Compute $\Delta,\bar\Delta,\nabla,\bar\nabla,T$ and the essential order for a semisimple algebra with several simples and for the two-vertex one-arrow path algebra with both linear orders. The semisimple example has discrete essential order despite many presenting orders.
- For $A=\Bbbk[\varepsilon]/(\varepsilon^2)$ with one label, compute $\Delta=A$, $\bar\Delta=L$, and the corresponding costandards. It is standardly stratified and not quasihereditary. Its infinite global dimension tests the hypotheses of S2.3.
- A preorder with all labels equivalent has $\Delta(i)=P(i)$; compute this for an algebra with two distinct simples. Passing to the one-element quotient poset must not erase those simples.
- Compute the highest weight structure and characteristic tilting module for the Auslander algebra of $\Bbbk[\varepsilon]/(\varepsilon^2)$, using the ArtinAlgebras construction and [DR92, §5].
- Use $\mathbb C$ over $\mathbb R$ to test division endomorphisms. For unequal weights take the real triangular algebra $\left(\begin{smallmatrix}\mathbb R&0\\\mathbb C&\mathbb C\end{smallmatrix}\right)$, with the real vertex $1$ below the complex vertex $2$. Its standards are simple, $\operatorname{rad}P(1)=L(2)$, and $\bar\nabla(2)=I(2)$ has two factors $L(1)$. Verify S1.3 gives $2\cdot1=1\cdot2$.
- Tensor two two-vertex one-arrow path algebras with specified highest weight orders. Compute the product labels, standard and tilting modules and the Ringel-dual tensor comparison of S5.4. Use the one-label dual-number algebra above to check that finite little finitistic dimension and infinite global dimension are compatible; use S1.4's genuine-preorder examples to keep the stratum count separate from the simple count.

## Downstream consumers

The recognition criteria turn projective Verma or Weyl flags into standard and costandard identifications, essential orders and Ringel-duality inputs. The calculations in S8 also give explicit filtration examples for quiver and Artin-algebra applications.

## Scope and ownership

This roadmap owns finite stratification, essential orders, heredity chains and their compatible idempotents, the highest weight recollement criteria, and the comparison with strictly full exceptional sequences. It also owns the stated stratified Ringel-duality and two-step results, filtration and finitistic dimensions, split tensor products, and the strong quasiheredity/rejective-chain criteria. TiltingTheory owns general approximations, resolving/coresolving subcategories, classical tilting/cotilting, the tilting derived equivalence and abstract rejective categories. ArtinAlgebras owns the general Artin and relative Auslander–Reiten infrastructure. QuiverRepresentations owns path algebras, their elementary module computations and their hereditary property. ArtinAlgebras owns global-dimension calculations and the construction of Auslander algebras. S8 owns the finite recognition criteria, the two-vertex calculation, its Schur-algebra comparison and the hereditary and global-dimension-two characterizations. The construction of general category O blocks and general projective Weyl flags is outside this finite recognition contract.

Cellularity of tilting endomorphism algebras, graded/Koszul highest weight theory, highest weight covers and double-centralizer theory are outside this roadmap. Exact Borel subalgebras, bocs existence theorems, $\tau$-tilting, and geometric constructions of particular highest weight categories are also outside this scope.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use `Mathlib.CategoryTheory.Filtration.Basic` for `FilteredObject`, `ModuleCat`/`FGModuleCat`, native `Submodule`, `Module.Projective`, `Module.Finite`, `IsSemiprimaryRing`, `OrderDual`, finite orders and relation closure. Use `TauCeti/RingTheory/Jacobson/Semiprimary.lean`, `TauCeti/Algebra/Module/ProjectiveCover/{Basic,Existence}.lean`, and `Mathlib/RingTheory/Idempotents.lean` for semiprimary rings, idempotent lifting and projective covers. S0.1 consumes the existing existence theorem and supplies its organization into the labeled family used here. Use `Mathlib/CategoryTheory/Abelian/SerreClass/{Basic,MorphismProperty,Localization,Bousfield}.lean` (`ObjectProperty.IsSerreClass`, `isoModSerre`, `SerreClassLocalization.abelian`) for S0.4's Serre subcategories and strata, and `Mathlib/CategoryTheory/ObjectProperty/HasFiniteResolution/Basic.lean` for finite relative resolutions.

Use `TauCeti/CategoryTheory/Exact/{ExactStructure,Abelian,ExtensionClosed,FullSubcategory,ExtOrthogonal,Resolving}.lean` for exact structures and closure properties. In particular `CategoryTheory.ObjectProperty.extLeftOrthogonal` supplies each positive-degree left perpendicular; intersect the degreewise properties. The finite flag factor predicate and its basic API are S0.3, not a presumed existing highest weight API.

For S2.1 use `TauCeti/LinearAlgebra/TensorProduct/Balanced/Basic.lean` and the native idempotent-corner modules, taking central coefficient ring $\mathbb Z$ for a general ring. Construct the multiplication map and its bimodule compatibility here; invertibility is a hypothesis of the recursive criterion, not an automatic property of an idempotent ideal.

### From ArtinAlgebras

[ArtinAlgebras](../ArtinAlgebras/README.md), Layers 0–2, supplies Krull–Schmidt decomposition, radical/indecomposable endomorphism results, projective covers and Artin duality. Layers 3–4 supply exact-category Ext and relative Auslander–Reiten machinery. Layer 7 supplies Morita theory and homological dimensions; §7.2 supplies the arbitrary-ring global dimension and semiprimary comparisons used in S8.3–S8.4, and §7.5 constructs Auslander algebras and proves their dimension bounds. The general approximation and tilting supplier is TiltingTheory; this roadmap verifies its hypotheses for the stratified subcategories.

### From TiltingTheory

[TiltingTheory](../TiltingTheory/README.md), T0–T2, supplies additive closures, positive-Ext perpendiculars, finite relative resolutions, approximation and resolving-subcategory theory, classical tilting/cotilting and the Auslander–Reiten correspondence. S1.1–S1.3 verify the filtered-category hypotheses and construct the characteristic modules. S3.1 identifies the stronger quasihereditary perpendicular categories and applies T1.4 for their almost split sequences.

T0.3 supplies little finitistic dimensions; S6.1–S6.2 own the filtration dimensions and stratified numerical bounds. T4 supplies abstract rejective subcategories and factorization-ideal quotients; S6.4 proves their relation to projective ideals and strong heredity chains. T3 supplies the general tilting derived equivalence; S5.1 identifies its Ringel-duality restriction. S5.2–S5.3 own the stratified filtered equivalences and the two-step construction. None of these supplier theorems requires StratifiedAlgebras as a prerequisite.

### From GrothendieckEulerForms and StablePeriodicCurved

[GrothendieckEulerForms](../../GrothendieckEulerForms/README.md) supplies induced exact structures, exact $K_0$, additivity and Euler pairings. [StablePeriodicCurved](../../StablePeriodicCurved/README.md), Layer 0, supplies the relative projective/injective and stable-category interfaces used by the ArtinAlgebras contract. Its [§2.7](../../StablePeriodicCurved/README.md#27-the-kellervossieck-comparison) supplies the bounded derived category of a general exact category, using exact-acyclic complexes and the Verdier quotient, and its comparison with the native bounded derived category in the abelian case. S7.4 uses that general construction for standard-filtered categories; it does not require their exact structures to be Frobenius. The filtered-category computations and bases are S0.3 and S2.3.

### From QuiverRepresentations and DerivedModuleAlgebra

[QuiverRepresentations](../QuiverRepresentations/README.md), Layers 0–3, supplies finite path algebras, representations and projectives for the examples; §4.1 supplies their standard projective resolution and hereditary property. S8.3 applies the abstract recognition theorem to finite acyclic quivers, where the path algebra is finite-dimensional. [DerivedModuleAlgebra](../../DerivedModuleAlgebra/README.md), §0.I.1, supplies K-injective replacements for complexes over associative rings. Use native `DerivedCategory.Bounded`, the native derived-functor and Ext interfaces, and the balanced tensor construction cited above. The commutative base-change targets in DerivedModuleAlgebra do not supply the noncommutative bimodule actions needed here: TiltingTheory T3.1 constructs the generic Artin-bimodule actions, adjunctions and bounded restrictions. S7.3 verifies its hypotheses for the heredity-step bimodules and constructs the recollement. TiltingTheory T3 owns the shared Artin-bimodule construction and the tilting-specific generation and equivalence proofs; S5.1 owns their filtered Ringel-duality comparison; S7.4 owns the comparison induced by the inclusion of the filtered exact category.

S5.4 uses native tensor products over $\Bbbk$, with the commuting actions of $A$ and $B$, and owns the finite-dimensional module Hom/Ext tensor comparisons and tensor-flag arguments. Derive the required Ext comparison from projective resolutions and the vector-space Künneth calculation; do not assume a tensor-product theorem for highest weight categories from a general change-of-scalars interface. The product order and split-field hypotheses are part of this target.

### From EtaleDualityAndPerverseSheaves

[EtaleDualityAndPerverseSheaves §2.2](../../EtaleDualityAndPerverseSheaves/README.md#22-exact-functors-and-recollement) supplies the generic triangulated recollement interface: six triangulated functors, their adjunctions, full faithfulness and the two unit/counit triangles. Only this abstract interface is a dependency; no étale geometry is needed. S7.2 owns the abelian homological-recollement conditions, and S7.3 constructs their module-derived instance.

### Concrete interfaces for S8

[LieHighestWeight](../LieHighestWeight/README.md), Layers 3 and 7, treats Verma modules and central characters. S8.1 takes a finite-length abelian summand, its restricted duality and triangular projective flags as hypotheses. The rank-one identification uses the explicit quiver presentation cited there.

Use `TauCeti.SchurAlgebra`, `TauCeti.SchurAlgebra.basis` and `TauCeti.SchurAlgebra.finrank` in `TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean`. [ReductiveGroups](../../ReductiveGroups/README.md), §§10B and 10D, treats Weyl and induced modules and polynomial coefficient coalgebras. [SchurWeyl](../SchurWeyl/README.md), §8.1, treats the characteristic-zero tensor decomposition. S8.2 constructs the tensor-centralizer comparison from matrix coordinates and gives the modular two-vertex calculation. Its general recognition statement accepts the identified Weyl modules and triangular projective presentations as inputs.

## References

- **[AR]** M. Auslander and I. Reiten, *Applications of contravariantly finite subcategories*, Advances in Mathematics 86 (1991), 111–152, especially Theorem 5.5. [DOI](https://doi.org/10.1016/0001-8708(91)90037-8).
- **[AS]** M. Auslander and S. O. Smalø, *Almost split sequences in subcategories*, Journal of Algebra 69 (1981), 426–454; addendum 71 (1981), 592–594.
- **[APT]** M. Auslander, M. I. Platzeck and G. Todorov, *Homological theory of idempotent ideals*, Transactions of the American Mathematical Society 332 (1992), no. 2, 667–692. [DOI](https://doi.org/10.1090/S0002-9947-1992-1052903-5); [author-uploaded text](https://www.researchgate.net/publication/303490242_Homological_theory_of_idempotent_ideals). Locators refer to the published article. Its setting is Artin algebras and finitely generated left modules; the semiprimary results retain [DR89] and [GKP] as their separate sources.
- **[IZ]** O. Iyama and X. Zhang, *Tilting modules over Auslander–Gorenstein algebras*, Pacific Journal of Mathematics 298 (2019), 399–419, Theorem 2.1. [Publisher PDF](https://msp.org/pjm/2019/298-2/pjm-v298-n2-p06-s.pdf).
- **[DRQ89]** V. Dlab and C. M. Ringel, *Quasi-hereditary algebras*, Illinois Journal of Mathematics 33 (1989), 280–291. [Full text](https://noah.nrw/ubbihs/download/pdf/5107513). Theorem 1 is the semiprimary hereditary characterization; Theorem 2 and its preceding Proposition give the global-dimension-two recognition theorem.
- **[CPS88]** E. Cline, B. Parshall and L. Scott, *Finite dimensional algebras and highest weight categories*, Journal für die reine und angewandte Mathematik 391 (1988), 85–99. [Full text](https://u.math.biu.ac.il/~margolis/Representation%20Theory%20Seminar/Highest%20Weight%20Categories.pdf). Example 3.3(c), Theorem 3.6; compare the source's costandard/right-module convention with the conventions here.
- **[CPS96]** E. Cline, B. Parshall and L. Scott, *Stratifying endomorphism algebras*, Memoirs of the American Mathematical Society 124 (1996), no. 591. Origin of stratifications over a preorder, used in S1.2.
- **[PS88]** B. J. Parshall and L. L. Scott, *Derived categories, quasi-hereditary algebras, and algebraic groups*, Proceedings of the Ottawa–Moosonee Workshop in Algebra, Carleton University Notes 3 (1988), 1–105. [Author-hosted text](https://pi.math.virginia.edu/~lls2l/Ottawa.pdf). Foundational reference for the derived viewpoint. [KR17], immediately before Theorem 3.4, points to its Theorem 5.13 for a related derived-recollement result; that locator is cited through Krause. The precise targets here use the directly checked [KR17] statements.
- **[KR17]** H. Krause, *Highest weight categories and recollements*, Annales de l’Institut Fourier 67 (2017), no. 6, 2679–2701. [DOI](https://doi.org/10.5802/aif.3147); [checked preprint v3](https://arxiv.org/pdf/1506.01485v3). Locators refer to v3 (15 December 2015): Definition 2.3, Theorem 3.4 and Remark 3.5 for homological and bounded derived recollements; Definition 5.1, Theorem 5.2, Lemma 5.5, Proposition 5.7 and Lemma 5.8 for strictly full exceptional sequences and standardization. Theorem 3.4 assumes two-sided Ext-finiteness; Theorem 5.2 assumes a commutative Artinian coefficient ring and finite Hom and degree-one Ext modules. Translate the source’s right-module convention by taking opposite endomorphism rings.
- **[K21]** H. Krause, *Homological Theory of Representations* (2021), §§8.3–8.6, especially Theorem 8.6.6 and Lemma 8.6.15. [Author's text, 15 September 2021](https://www.math.uni-bielefeld.de/~hkrause/HomTheRep.pdf). S8.2 uses the field specialization.
- **[DR89]** V. Dlab and C. M. Ringel, *A construction for quasi-hereditary algebras*, Compositio Mathematica 70 (1989), 155–175. [Full text](https://www.numdam.org/item/CM_1989__70_2_155_0.pdf).
- **[DR92]** V. Dlab and C. M. Ringel, *The module theoretical approach to quasi-hereditary algebras*, in *Representations of Algebras and Related Topics*, LMS Lecture Note Series 168 (1992), 200–224. [DOI](https://doi.org/10.1017/CBO9780511661853.007). Primary survey for standards, standardization and approximation-theoretic consequences.
- **[Con16]** T. Conde, *On certain strongly quasihereditary algebras*, DPhil thesis, University of Oxford (2016). [Thesis PDF](https://teresaconde.xyz/files/thesis.pdf); [Oxford record](https://doi.org/10.5287/ora-qxgmokq2b). See §1.4.1, particularly Definition 1.4.2 and Lemma 1.4.4, and Proposition 1.4.12 in §1.4.2 for adapted orders and their relationship to the projective-filtration definition of quasiheredity.
- **[RR]** A. Rodriguez Rasmussen, *Quasi-Hereditary Skew Group Algebras*, Nagoya Mathematical Journal 257 (2025), 1–44. [DOI](https://doi.org/10.1017/nmj.2024.11); [preprint v1](https://arxiv.org/pdf/2305.06825v1). The numbered locators here refer to §2 of this preprint: Definition 2.2 and Lemma 2.4 for adaptedness, Definition 2.5 and Lemma 2.10 for standards and pseudostandards. Used here for these foundations.
- **[KK]** M. Klucznik and S. Koenig, *Characteristic tilting modules over quasi-hereditary algebras*, SFB 343 preprint E99-004, version of 4 January 2000. [Survey PDF](https://u.cs.biu.ac.il/~margolis/Representation%20Theory%20Seminar/Kluczink%20M%2C%20Koenig%20S%2C%20Characteristic%20Tilting%20Modules%20over%20Quasi-hereditary%20Algebras%2C%20Jan%204%202000%20.pdf). Primary survey for tilting and Ringel duality.
- **[R91]** C. M. Ringel, *The category of modules with good filtrations over a quasi-hereditary algebra has almost split sequences*, Mathematische Zeitschrift 208 (1991), 209–223. [Full text](https://noah.nrw/ubbihs/download/pdf/5107456).
- **[AHLU]** I. Ágoston, D. Happel, E. Lukács and L. Unger, *Standardly Stratified Algebras and Tilting*, Journal of Algebra 226 (2000), 144–160. [DOI](https://doi.org/10.1006/jabr.1999.8154); [author preprint](https://agostoni.web.elte.hu/papers/tilting.pdf). Locators refer to the linked preprint. It treats basic finite-dimensional algebras with a total order on individual simple labels, assumes algebraic closedness for exposition, and notes the arbitrary-field extension via modified dimension arguments. Artin-algebra and genuine-preorder statements here retain their separate justifications.
- **[ADL98]** I. Ágoston, V. Dlab and E. Lukács, *Stratified algebras*, C. R. Math. Rep. Acad. Sci. Canada 20 (1998), no. 1, 22–28. [Journal record](https://mathreports.ca/article/stratified-algebras/); [author preprint](https://agostoni.web.elte.hu/papers/stratified.pdf). Basic connected finite-dimensional algebras over an arbitrary field; numbered locators refer to this preprint. S1.2 records its left/right and standard/proper-standard conventions.
- **[ADL00]** I. Ágoston, V. Dlab and E. Lukács, *Strictly stratified algebras*, in Y. Bahturin (ed.), *Algebra: Proceedings of the International Algebraic Conference on the Occasion of the 90th Birthday of A. G. Kurosh*, de Gruyter (2000), 17–26. [DOI](https://doi.org/10.1515/9783110805697.17); [author preprint](https://agostoni.web.elte.hu/papers/strict.pdf). Basic finite-dimensional algebras over a field. Locators refer to the preprint; its §1 compares stratifying sequences, trace filtrations and CPS-stratifying ideals.
- **[ADL08]** I. Ágoston, V. Dlab and E. Lukács, *Approximations of algebras by standardly stratified algebras*, Journal of Algebra 319 (2008), 4177–4198. [DOI](https://doi.org/10.1016/j.jalgebra.2008.02.017); [author preprint](https://agostoni.web.elte.hu/papers/approximations.pdf). Finite-dimensional algebras over an arbitrary field. Locators refer to the preprint: Proposition 2.1 and Theorem 2.2 support S1.1/S3.2; Theorem 2.3 gives the proper-standard counterpart. These exact equivalences of filtered categories do not assert Morita equivalence with the original ambient algebra.
- **[ADL11]** I. Ágoston, V. Dlab and E. Lukács, *Constructions of stratified algebras*, Communications in Algebra 39 (2011), 2545–2553. [Author preprint](https://agostoni.web.elte.hu/papers/centralizer.pdf). Basic finite-dimensional algebras over an arbitrary field. Locators refer to the preprint: Theorem 3.2 gives the corner/bimodule filtration criterion; Theorems 4.1 and 4.4 give the recursive construction, including the auxiliary-ideal quotient needed for general standardly stratified algebras.
- **[MSX]** E. Mendoza, C. Sáenz and C. Xi, *Homological systems in module categories over pre-ordered sets*, Quarterly Journal of Mathematics 60 (2009), 75–103. [DOI](https://doi.org/10.1093/qmath/han003).
- **[Fri04]** A. Frisk, *Two-step tilting for standardly stratified algebras*, Algebra and Discrete Mathematics (2004), no. 3, 38–59. [Full text](https://admjournal.luguniv.edu.ua/index.php/adm/article/download/998/527). Terminology: §2.1; distinguishing examples: §§6.2 and 6.4. Section 2.3 and Theorems 1–3 support the preorder Ringel-duality and weak-proper criteria; §§4–5 give the two-step construction, including the local condition (1) in §4.2. The ambient field is algebraically closed.
- **[Fri07]** A. Frisk, *Dlab's theorem and tilting modules for stratified algebras*, Journal of Algebra 314 (2007), 507–537. [DOI](https://doi.org/10.1016/j.jalgebra.2006.08.041); [author preprint](https://citeseerx.ist.psu.edu/document?doi=1d4894dedea7e39ccaa66a19b47543e29fc3b9f6&repid=rep1&type=pdf). The checked preprint's §2 gives preorder conventions, Lemma 4(v) gives Hom orthogonality, and §4.1, Theorem 2 and Lemma 6, gives Ext orthogonality and filtration multiplicities. Its ambient setting is basic finite-dimensional algebras over an algebraically closed field. S1.3 and S4.4 give the additional Artin-algebra argument explicitly.
- **[GKP]** N. Gao, S. Koenig and C. Psaroudakis, *Recollements of abelian categories and ideals in heredity chains—a recursive approach to quasi-hereditary algebras*, Proceedings of the AMS 147 (2019), 4625–4637. [Preprint v1](https://arxiv.org/pdf/1804.08848v1); [DOI](https://doi.org/10.1090/proc/14620). Locators refer to v1: §2, Theorem 2.1, Lemma 2.3, Corollaries 2.4 and 3.1.
- **[BPS]** R. Bautista, E. Pérez and L. Salmerón, *Homological systems and bocses*, Journal of Algebra 617 (2023), 192–274. [Preprint](https://arxiv.org/abs/2012.13781). Used for explicit terminology and admissibility comparisons; its algebraically closed bocs theorems are not hypotheses of the Artin results.
- **[C]** K. Coulembier, *The classification of blocks in BGG category $\mathcal O$*, Mathematische Zeitschrift 295 (2020), 821–837. [Preprint](https://arxiv.org/abs/1903.02717).
- **[FKR]** M. Flores, Y. Kimura and B. Rognerud, *Combinatorics of quasi-hereditary structures*, Journal of Combinatorial Theory, Series A 187 (2022), 105559. [Preprint v3](https://arxiv.org/pdf/2004.04726v3). Proposition 2.9 and Lemma 2.18 are already stated for Artin algebras. They support S4.2 in that generality; they do not assert S4.4's extension to fixed nonsingleton strata.
- **[MPW]** V. Mazorchuk and E. Persson Westin, *Essential orders on stratified algebras with duality and S-subcategories in $\mathcal O$*, Journal of Pure and Applied Algebra 226 (2022), 107083. [Preprint v2](https://arxiv.org/pdf/2011.11492v2).
- **[CK]** T. Conde and J. Külshammer, *Exact Borel subalgebras, idempotent quotients and idempotent subalgebras*, Mathematische Zeitschrift 313 (2026), article 1. [Publisher](https://link.springer.com/article/10.1007/s00209-026-04005-8). Used here for the essential order and compatible idempotents in Definition 2.5 and §3.
- **[AHLUfd]** I. Ágoston, D. Happel, E. Lukács and L. Unger, *Finitistic dimension of standardly stratified algebras*, Communications in Algebra 28 (2000), no. 6, 2745–2752. [DOI](https://doi.org/10.1080/00927870008826990); [author preprint](https://agostoni.web.elte.hu/papers/findim.pdf). Theorems 2.1–2.2 and 3.1. The source uses finite-dimensional algebras over an arbitrary field, right modules and a total order on individual simple labels; its finitistic dimensions concern finitely generated modules.
- **[ZC]** B. Zhu and S. Caenepeel, *On good filtration dimensions for standardly stratified algebras*, Communications in Algebra 32 (2004), no. 4, 1603–1614. [DOI](https://doi.org/10.1081/AGB-120028802); [checked preprint v3](https://arxiv.org/pdf/math/0209063v3). Locators refer to §§1–2 of v3: Theorem 2.5, Theorem 2.7, Corollaries 2.8–2.9, Theorem 2.10 and Corollary 2.11. The setting is Artin algebras and finitely generated left modules. Section 3's exact-Borel applications are outside this roadmap.
- **[Par]** A. E. Parker, *The global dimension of Schur algebras for GL₂ and GL₃*, Journal of Algebra 241 (2001), 340–378. [Publisher](https://www.sciencedirect.com/science/article/pii/S0021869301987599). Supporting reference for good filtration dimensions and their original Schur-algebra motivation, as cited in [ZC]; the precise general targets use the checked statements of [ZC].
- **[FM]** A. Frisk and V. Mazorchuk, *Properly stratified algebras and tilting*, Proceedings of the London Mathematical Society (3) 92 (2006), no. 1, 29–61. [DOI](https://doi.org/10.1017/S0024611505015431); [checked preprint v1](https://arxiv.org/pdf/math/0502238v1). Locators refer to this preprint: Theorems 3 and 5 for proper Ringel duals and the $T=C$ class; Proposition 9, Proposition 14, Theorems 17–18 and 29, and Proposition 30 for $H$, finitistic dimension and two-step duality. Section 2.1 works over an algebraically closed field for convenience and explicitly states the arbitrary-field extension with modified dimension arguments. Section 2.2 composes maps in diagrammatic order; translate all endomorphism algebras to the ordinary-composition/opposite convention used here.
- **[Ch]** A. Chan, *Some homological properties of tensor and wreath products of quasi-hereditary algebras*, Communications in Algebra 42 (2014), no. 6, 2368–2379. [Checked preprint v1](https://arxiv.org/pdf/1212.2842v1). Only the ungraded tensor-product statements of §2, including Proposition 4, are used. The source assumes an algebraically closed field; S5.4 specifies the split arbitrary-field argument. Wreath products and graded/Koszul results are outside the target.
- **[R10]** C. M. Ringel, *Iyama's finiteness theorem via strongly quasi-hereditary algebras*, Journal of Pure and Applied Algebra 214 (2010), no. 9, 1687–1692. [DOI](https://doi.org/10.1016/j.jpaa.2009.12.012); [author preprint](https://www.math.uni-bielefeld.de/~ringel/opus/iyama8.pdf); [author's corrections and historical notes](https://www.math.uni-bielefeld.de/~ringel/publ-new.html). Use the preprint's §4 and Appendices A1–A2, following the author's warning about conversion errors in the published version. Its setting is Artin algebras. The earlier filtration criteria in [DR92] remain part of the attribution.
- **[Tsu]** M. Tsukamoto, *Strongly quasi-hereditary algebras and rejective subcategories*, Nagoya Mathematical Journal 237 (2020), 10–38. [DOI](https://doi.org/10.1017/nmj.2018.9); [checked preprint v3](https://arxiv.org/pdf/1705.03279v3). Locators refer to v3: Definition 3.1, Proposition 3.7, Definitions 3.11 and 3.19, Propositions 3.12 and 3.16, Theorem 3.22, Theorem 4.1, Lemma 4.2 and Example 4.3. The source uses finitely generated right modules over Artin algebras; translate the projective-category side before using its rejective-chain criterion.
