# Roadmap: nearby cycles, central sheaves and the Wakimoto filtration

**Summary.** Let G be a reductive group, and let a point move on a curve or over the ring of integers of a nonarchimedean local field E towards a special point. Two categories of sheaves belong to G. On the affine Grassmannian over the generic point, the Satake category is commutative: it is the category of representations of the dual group Ĝ. On the affine flag variety over the special point, sheaves equivariant for an Iwahori subgroup I form a category under convolution that is not commutative. It categorifies the affine Hecke algebra. One family of spaces joins the two, and nearby cycles pass from the generic fibre to the special fibre. This roadmap answers two questions. What does the noncommutative category see of the commutative one? How does the dual torus become visible there?

The classical answer is Bernstein's description of the affine Hecke algebra. It contains a commutative subalgebra with a basis θ_λ, indexed by the cocharacters λ of a maximal torus. The centre consists of the Weyl group invariants. The representation V of Ĝ gives the central element Σ_λ dim V(λ)·θ_λ, where V(λ) is the weight space. The theorems here replace each part of this sentence by geometry. The element θ_λ becomes an invertible perverse sheaf J_λ, the Wakimoto object. The central element becomes a sheaf Z(V), the nearby cycles of the Satake sheaf of V. The sum becomes a filtration.

**The first example.** Take G = GL₂ and its standard representation V. The generic fibre of the family is a projective line. The special fibre is a chain of two projective lines that meet in one point, and near this point the family is xy = ϖ, where ϖ is a uniformizer. The nearby cycles Z(V) of the constant sheaf have a filtration with two steps. The subobject is J_(0,1), the quotient is J_(1,0), and these are the two weights of V. Inertia acts on Z(V) by exp(t·n), where n maps the quotient to the subobject. So n² = 0, and n ≠ 0 because the family is not smooth at the double point.

The same example has a second reading, on the dual side. Let Ñ be the Springer resolution of the nilpotent cone of Ĝ: a point is a nilpotent matrix x with a line on which x acts as zero and which contains the image of x. On Ñ there is an exact sequence 0 → 𝒪(0,1) → V ⊗ 𝒪 → 𝒪(1,0) → 0, and x itself is a nilpotent endomorphism of V ⊗ 𝒪 that maps the quotient to the subobject. The two readings agree term by term: V ⊗ 𝒪 corresponds to Z(V), the line bundles to the objects J, and the tautological x to the monodromy n. The last theorem of this roadmap makes this dictionary a functor.

**Main theorems.** There are three families. In the *local* family, G is connected reductive over a nonarchimedean local field E of characteristic 0 or p, and a leg moves in Spd 𝒪_C. In the *curve* family, G is split over an algebraically closed field k of any characteristic, and a leg moves on a smooth curve Y to a point x with Iwahori or parahoric level. The *complex* family is the curve family for k = ℂ, with constructible sheaves on analytic spaces or with D-modules. In the first two families the coefficients are an algebraic extension of F_ℓ or Q_ℓ with ℓ invertible in the residue field or in k. The first five theorems hold in all three families, with the restrictions in the table below. Inertia means I_E or the Galois group at x.

1. *Central functor.* Nearby cycles give a monoidal functor Z from representations of Ĝ to perverse sheaves on the affine flag variety. The sheaf Z(V) commutes with every sheaf under convolution, and convolution with Z(V) is exact. At every parahoric level the corresponding sheaf is perverse.
2. *Wakimoto filtration.* The sheaf Z(V) has a canonical filtration whose graded pieces are V(λ) ⊗ J_λ. If G is not split over the maximal unramified extension, V(λ) is a weight space for the inertia invariants of the dual torus. The functor of graded pieces is monoidal. Its composite with Z is isomorphic, as a monoidal functor, to the restriction of representations to this subgroup.
3. *Monodromy.* If G is split, inertia acts on Z(V) by unipotent automorphisms. With coefficients algebraic over Q_ℓ their logarithm n_V is a nilpotent endomorphism with n_(V⊗W) = n_V ⊗ 1 + 1 ⊗ n_W.
4. *Functions.* If G is split over the ring of integers, or if the curve family is defined over a finite field, the Frobenius trace function of Z(V) is Bernstein's central element of V, up to the sign (−1)^⟨2ρ,λ⟩ for the highest weight λ of V.
5. *The Springer resolution.* If G is split and the coefficients are Q̄_ℓ, there is a monoidal functor F from perfect complexes on the quotient stack [Ĝ\Ñ] to constructible complexes on the Iwahori–Hecke stack. It sends V ⊗ 𝒪 to Z(V), the line bundle 𝒪(λ) to J_λ, and the tautological nilpotent endomorphism to n_V. The functor of graded pieces after F is the pullback to the point of Ñ given by x = 0 and a fixed Borel subgroup, with the action of T̂ on this point.
6. *A character of the torus.* The sheaf Z(V) has a version Z_χ(V) with a tame character sheaf of the torus. It is central and has a filtration as in (2). Inertia acts on the piece of weight λ by a scalar given by χ and λ. On Z_χ(V) it acts by these scalars times a unipotent part.
7. *Comparison.* For E = F_q((t)) the local family and the curve family give the same objects, with all structures and with the action of the whole inertia group. Over ℂ, étale nearby cycles, analytic nearby cycles and the V-filtration of D-modules give the same objects.
8. *Bundles on a projective curve.* Let y ≠ x be a point of Y. The Hecke operator of V at y acts on sheaves on the stack of G-bundles with Iwahori level at x. When y moves to x, its nearby cycles are convolution with Z(V). So a Hecke eigensheaf with Iwahori level at x has an eigenvalue with unipotent monodromy at x, and n_V is its logarithm.

| Theorem | Local family | Curve family, étale sheaves | k = ℂ, constructible sheaves | k = ℂ, D-modules |
|---|---|---|---|---|
| 1 central functor, exactness | all G; monoidal, exact and perverse at all parahoric levels, central and exact for convolution at Iwahori level: 5.1, 5.2, 5.4 | G split, with the same levels: 9.4 | 10.2 | equivariant, hence regular holonomic: 10.3 |
| 2 filtration, grading | all G: 5.3 | 9.4 | 10.2 | 10.3 |
| 3 unipotent monodromy, n_V | G split; n_V for coefficients over Q_ℓ: 5.5 | the same: 9.4 | logarithm of the loop: 10.2 | −2πi·t∂_t: 10.3 |
| 4 trace functions | G split over 𝒪_E: 6.1 | Y, x, G over F_q: 9.4 | no Frobenius; classes in the Grothendieck group: 10.2 | the same: 10.2 |
| 5 the functor F | G split, Q̄_ℓ: 8.4 | the same: 9.4 | 10.2 | 10.3 |
| 6 character sheaf | G split over Ĕ, order n prime to ℓ and p: 7.3 | n prime to ℓ, n and ℓ invertible in k: 7.3, 9.4 | 10.2 | 10.3 |
| 8 bundles with level | Fargues–Fontaine curve, coefficients of characteristic ℓ: nearby cycles, and a counterexample to an analogue of 12.2 for G_m: 12.4 | 12.2, 12.3 | 12.2, 12.3 | F regular holonomic: 12.2, 12.3 |

These theorems form one part of a longer chain:

| Step | Statement | Place |
|---|---|---|
| 1 | the Satake category is the category of representations of Ĝ | GeometricSatakeAndFusion |
| 2 | Z is central, with unipotent monodromy | Layers 1, 2 and 5 |
| 3 | the objects J_λ, the filtration, the highest weight arrows, the grading functor | Layers 3, 4 and 5 |
| 4 | the functor F on the Springer resolution | Layer 8 |
| 5 | the same theorems over a curve, over ℂ, and on bundles with level | Layers 9, 10 and 12 |
| 6 | the local family and the curve family agree | Layer 11 |
| 7 | F becomes an equivalence after Iwahori–Whittaker averaging | a separate subject |

For a torus G = T the chain is immediate: Z(λ) = J_λ, the resolution Ñ is a point, and F sends the character λ to J_λ. All difficulty comes from the root subgroups.

**One proof for all families.** The geometry differs from family to family. In mixed characteristic the special fibre is the affine flag variety of Witt vectors, and the theorems belong to the geometrization of the local Langlands correspondence by Fargues and Scholze. For E = F_q((t)) and for a curve it is the affine flag variety of Laurent series, and the theorems belong to the geometric Langlands programme. The proofs use only eight properties of the family, listed in 2.7: extension over the special point, operations, chains of modifications, constant terms, fusion, a symmetry group, the cells of the special fibre, and the unipotent quotient. Layers 1 and 2 prove the first seven for the local family and Layer 9 for a curve. Section 7.3 proves the last one for both. The common argument is written once, in Layers 3 to 8. The complex families follow by comparison theorems in Layer 10.

GeometricSatakeAndFusion supplies the Satake equivalence, the integral affine flag spaces and constant terms on the Grassmannian. VStackSheavesAndLisseCategories supplies hyperbolic localization and universally locally acyclic sheaves. GeometricSatakeAndFusionPartII uses the perversity of Z and the multiplicities in its filtration to prove that integral local models are normal. SpringerResolutionAndCharacteristicCycles supplies the Springer resolution itself. For a curve, SheafTheoreticSmithTheory supplies the Satake equivalence over every separably closed field and ClassicalAdicEtaleCohomology the extension of ULA sheaves over a valuation ring. GlobalShtukasAndFunctionFieldLanglands owns the stacks of global shtukas.

## Previous work

This section names the earlier work by subject, what this roadmap takes from it, and what it leaves to other roadmaps. If a statement about a work stands without a further remark, it follows the abstract of that work or an input paper that cites it. The proofs in this roadmap are complete without these works, except where a supplier roadmap is named.

**The Hecke algebra.** The problem comes from functions. Satake ([Sat63](#source-sat63)) studied spherical functions, Iwahori and Matsumoto ([IM65](#source-im65)) the Hecke rings with Iwahori level, and [Lus89](#source-lus89) contains the presentation of Bernstein with the centre; see also [BD84](#source-bd84) on the centre of the category of smooth representations. On weight multiplicities see [Lus83](#source-lus83). Kazhdan and Lusztig ([KL87](#source-kl87)) placed the affine Hecke algebra on the dual side, in the K-theory of the Steinberg variety. Layers 6 and 8 are the sheaf versions of these two sides.

**Satake.** Over the complex numbers, Mirković and Vilonen ([MV07](#source-mv07)) identify representations of the dual group with perverse sheaves on the affine Grassmannian, for coefficients in any commutative ring; [Gin95](#source-gin95) is an earlier construction. [BR18](#source-br18) and [Zhu17b](#source-zhu17b) are detailed expositions, and [Ric14](#source-ric14) gives a different proof. The factorization of the Grassmannian over powers of a curve goes back to Beilinson and Drinfeld ([BD96](#source-bd96), [BD04](#source-bd04)). For ramified groups see [Zhu15](#source-zhu15), [Ric16](#source-ric16) and [ALRR24](#source-alrr24). In mixed characteristic, Zhu ([Zhu17](#source-zhu17)) proves the equivalence for the Witt vector affine Grassmannian, which is an increasing union of projective perfect schemes by Bhatt and Scholze ([BS17](#source-bs17)). Fargues and Scholze ([FS](#source-fs)) prove it over the Fargues–Fontaine curve, and Bando ([Ban22](#source-ban22)) relates the last two equivalences by nearby cycles. These equivalences are inputs here. They belong to GeometricSatakeAndFusion and SheafTheoreticSmithTheory.

**Central sheaves over a curve.** Gaitsgory ([Gai01](#source-gai01)) constructs a family from Gr × G/B to Fl over a curve and defines central perverse sheaves by nearby cycles; he attributes the idea to Beilinson, who was inspired by Haines and Kottwitz. His ground field is F_q, and he states that the results also hold in characteristic zero. [Gai04b](#source-gai04b) is an appendix on the braiding. Arkhipov and Bezrukavnikov ([AB09](#source-ab09)) add the Wakimoto filtration and the functor from the Springer resolution. The book of Achar and Riche ([AR](#source-ar)) is on central sheaves. Görtz and Haines ([GH04](#source-gh04), [GH05](#source-gh05)) compute multiplicities in these nearby cycles. Layers 5, 8 and 9 follow the idea of Gaitsgory and of Arkhipov and Bezrukavnikov. The proofs differ in one point: every isomorphism is constructed on a universally locally acyclic extension over several legs, so its compatibilities are checked over the generic point.

**Central sheaves in mixed characteristic.** [ALWY](#source-alwy) constructs the central functor over Spd 𝒪_C, proves t-exactness at every parahoric level, and proves the Arkhipov–Bezrukavnikov equivalence for classical and some exceptional groups. [AGLR](#source-aglr) proves the test function conjecture for v-sheaf local models. [CvdHS24](#source-cvdhs24) constructs a central functor and Wakimoto objects for integral motives. Bando ([Ban23](#source-ban23)) builds a Grassmannian that joins equal and mixed characteristic and deduces equivalences in mixed characteristic from the known ones. Fu ([Fu](#source-fu)) uses central sheaves with a character of the torus for depth-zero representations. His results are conditional: the abstract assumes a smoothness property of shtuka spaces in mixed characteristic and hyperbolic localization for twisted sheaves. No proof in this roadmap uses them.

**Local models.** Haines and Ngô ([HN01](#source-hn01)) adapted the argument of Gaitsgory to nearby cycles on local models of Shimura varieties for linear and symplectic groups; [HN02](#source-hn02) describes the strata. Pappas and Zhu ([PZ13](#source-pz13)) define local models by group schemes, after the twisted affine flag varieties of [PR08](#source-pr08) and the global Schubert varieties of [Zhu14](#source-zhu14). The test function conjecture is proved in [HR21](#source-hr21) and [HR20](#source-hr20), and for v-sheaves in [AGLR](#source-aglr); [Hai14](#source-hai14) is the source for its formulation with the Bernstein centre. [HPR20](#source-hpr20) determines the cases of semistable reduction, of which xy = ϖ is the first. Normality and singularities are treated in [HR23](#source-hr23), [HLR24](#source-hlr24), [FHLR22](#source-fhlr22) and [GL24](#source-gl24), and [PRS13](#source-prs13) is a survey. In Tau Ceti these questions belong to GeometricSatakeAndFusionPartII. Section 11.1 here compares the nearby cycles of such schemes with those of v-sheaves.

**Constant terms and nearby cycles.** Braden ([Bra03](#source-bra03)) introduced hyperbolic localization. Drinfeld and Gaitsgory ([DG14](#source-dg14), with [Dri13](#source-dri13)) gave a proof by a family that degenerates a space to the product of attractors and repellers, and Richarz ([Ric19](#source-ric)) proved the theorem over every base and showed that it commutes with nearby cycles. [FS](#source-fs) proves it for v-stacks. Section 9.2 gives a proof for linear actions, with a family of the same kind. For functors between categories on Bun_G the same principle appears in [DG16](#source-dg16). On gluing of perverse sheaves see [Bei87](#source-bei87), and also [Ver83](#source-ver83) for specialization and [BBM04](#source-bbm04) for tilting objects. For general bases see [Ill06](#source-ill06), [LZ19](#source-lz19) on duality, and [HS23](#source-hs23) on relative perversity. [HZ23](#source-hz23) treats nearby cycles of rigid-analytic spaces. General references are [BBDG](#source-bbdg), [BL94](#source-bl94) and [Ach21](#source-ach21).

**Geometric Langlands over a curve.** The problem of Hecke eigensheaves on Bun_G is treated in [Lau87](#source-lau87) and [BD96](#source-bd96). For GL_n and an irreducible local system over a curve in characteristic p, [FGV02](#source-fgv02) constructs a perverse Hecke eigensheaf, given a vanishing conjecture, and [Gai04](#source-gai04) treats this conjecture. [HNY](#source-hny) constructs eigensheaves with level structure at two points of the projective line, whose eigenvalues are Kloosterman sheaves. The unramified geometric Langlands conjecture is now proved in characteristic zero; see [GLC1](#source-glc1), [GLC2](#source-glc2) and the report [Sch-GL](#source-schgl). There are parallel forms with étale sheaves ([AGKRRV](#source-agkrrv)), Betti sheaves ([BZN18](#source-bzn18), [NY19](#source-ny19)) and D-modules ([AG15](#source-ag15)), and [AGKRRV-T](#source-agkrrvt) passes to functions by the trace of Frobenius. [Sch-WB](#source-schwb) enlarges Betti sheaves so that exponential local systems exist; such wild objects do not occur here. [FG09](#source-fg09) treats D-modules on the affine flag scheme and Kac–Moody representations. This roadmap does not use or reprove these theorems. Layer 12 adds the local statement at a point with Iwahori level. FormalConnectionsOpers §§3.4, 4.1–4.4 and Layer 8 treat opers and connections for the dual group on the punctured formal disc. It has no statement on regular singularities with unipotent residue, and none is used here.

**Global and local shtukas.** Shtukas for GL_n are due to Drinfeld ([Dri87](#source-dri87)) and were used by L. Lafforgue ([LLaf02](#source-llaf02)). Varshavsky ([Var04](#source-var04)) defines them for split G and proves that the affine Grassmannian is a local model of their moduli space; the proof uses that the Frobenius has derivative zero. The proof of 12.4(3) is this argument with Iwahori level. V. Lafforgue ([Laf18](#source-laf18)) constructs excursion operators and global parameters, and Genestier and Lafforgue ([GeL](#source-gel)) construct local parameters with nearby cycles over general bases. Xue ([Xue20](#source-xue20)) proves smoothness of the cohomology sheaves. [ARH](#source-arh) treats shtukas for group schemes over the curve. In Tau Ceti these results belong to GlobalShtukasAndFunctionFieldLanglands. Local shtukas over p-adic fields are defined in [SW20](#source-sw20) and studied integrally in [PR24](#source-pr24); for their cohomology see [HJ24](#source-hj24). They belong to HeckeStacksAndLocalShtukas.

**The Fargues–Scholze programme.** [FS](#source-fs) develops geometric Langlands on the Fargues–Fontaine curve, with sheaves on Bun_G and Hecke operators. The sheaf theory is that of [Sch17](#source-sch17), with [GHW22](#source-ghw22) for stacky maps, and [Sch-6](#source-sch6) explains dualizable objects in a six-functor formalism, which is the language of Layer 1 and of 11.1. [Sch-M](#source-schm) extends the programme to motivic sheaves. [Ans22](#source-ans22) extends torsors from the punctured spectrum of A_inf. [ILZ](#source-ilz) proves a Casselman–Shalika formula for the Witt vector Grassmannian, after [NP01](#source-np01) in equal characteristic. In Tau Ceti see VStackSheavesAndLisseCategories, BunGAndNewtonStrata and ExcursionOperatorsAndSpectralActionPartII. 12.4 computes the nearby cycles of T_V(F) in the direction of the leg, and shows for G_m that they are not given by an action of D_cons(Hk_s) that is compatible with I_E.

**Characters of the torus.** Lusztig and Yun ([LY20](#source-ly20)) study Hecke categories of a reductive group with a fixed character sheaf of the torus. [Ete23](#source-ete23) treats monodromic sheaves and stacks of shtukas in depth zero. Twisted forms of the Satake equivalence, with gerbes, are in [FL10](#source-fl10) and [Rei12](#source-rei12); they are a different kind of twist and are not used. Sections 7.2 and 7.3 give the clean extensions and the central functor for a tame character. Fargues' conjecture for tori is proved by Zou ([Zou22](#source-zou22)); [Zou26](#source-zou26) studies the action of a central torus. They concern sheaves on Bun_T for the Fargues–Fontaine curve, which are a different subject from 7.1.

**Equivalences with coherent sheaves.** The functor F of Layer 8 is the first step of a longer theory. [AB09](#source-ab09) proves that it becomes an equivalence with Iwahori–Whittaker sheaves, [Bez09](#source-bez09) studies further properties, and [Bez16](#source-bez16) identifies the full Iwahori–Hecke category with coherent sheaves on the Steinberg stack. Tools are [Bez03](#source-bez03), [ABG04](#source-abg04) and [BGMRR](#source-bgmrr); for modular and universal monodromic versions see [BRR20](#source-brr20) and [DT25](#source-dt25); [RW21](#source-rw21) and the programme [LZ-AG](#source-lzag) are introductions. [BZCHN](#source-bzchn) and [BZCHN2](#source-bzchn2) pass from these equivalences to representations. The categorical local Langlands conjecture is discussed in [FS](#source-fs), [Zhu20](#source-zhu20), [Han23](#source-han23) and [HM26](#source-hm26), and in the seminar programme [ARGOS](#source-argos); [Zhu25](#source-zhu25) treats the tame case, [Zou25](#source-zou25) parameters of Langlands–Shahidi type for GL_n, and [GHILZ](#source-ghilz) compares the category of Zhu with that of Fargues and Scholze for torsion coefficients. All these equivalences are outside this roadmap. Its border is the functor F with its data and relations.

## How to read the build

The part *Recalled facts* lists the known facts on the base, the legs and the affine flag variety, with their sources. Layer 1 studies the base: a point that moves from the generic to the special fibre. Its result is that a good sheaf on a family is determined by the generic fibre, also with several independent moving points. It ends with the spaces of modifications of torsors at several points. Layer 2 treats products of cells and the main tool, constant terms, at Iwahori and parahoric level. It ends with the nearby cycles functor on Hecke stacks and with the list of properties that the later layers use. Layer 3 contains the standard and costandard objects and one computation on a projective line that makes them invertible. Layer 4 builds the Wakimoto objects, gives a criterion for a filtration by them, and constructs the grading functor. Layer 5 joins the two lines: the central functor meets the criterion. It then computes the filtration, the monodromy and the highest weight arrows, and ends with GL₂. Layer 6 passes to functions. Layer 7 replaces the constant sheaf along the torus by a character sheaf. Layer 8 constructs F. Layers 6, 7 and 8 do not depend on each other.

Layer 9 proves the list of 2.7 for a curve, with its own proof of hyperbolic localization over a base, and repeats GL₂ there. Layer 10 passes to constructible sheaves over ℂ and to D-modules. Layer 11 compares the local family with the curve. Layer 12 applies the theorems to bundles on a projective curve, to eigensheaves and to shtukas. A reader who is interested only in a curve can start with 9.1 to 9.3, R3 to R5 and 2.2 to 2.4, and then read Layers 3 to 5 with S̄ in place of Spd 𝒪_C.

## Conventions

The conventions on the field, the base and the group are those of the local family. The setting of a curve is fixed at the beginning of Layer 9, and that of D-modules in 10.3.

**Field and base.** E is a nonarchimedean local field with uniformizer ϖ, ring of integers 𝒪_E and residue field F_q of characteristic p. Both E ⊃ Q_p and E = F_q((t)) are allowed. Ĕ is the completed maximal unramified extension, and C is the completion of an algebraic closure of Ĕ, with ring of integers 𝒪_C. Its residue field is k, an algebraic closure of F_q. The inertia group is I_E = Gal(C/Ĕ), meaning continuous automorphisms of C over Ĕ. All small v-stacks live over Spd k. The base is Spd 𝒪_C, with generic point η = Spd C and special point s = Spd k. The inclusions are j and i.

**Group.** G is a connected reductive group over E. Over Ĕ it is quasi-split. S ⊂ T ⊂ B is a maximal Ĕ-split torus, its centralizer and a Borel subgroup, all over Ĕ, and U is the unipotent radical of B. The torus T is maximal. The Borel subgroup opposite to B is B⁻, with unipotent radical U⁻. 𝓘 is the Iwahori group scheme over 𝒪_Ĕ of an alcove in the apartment of S, and 𝒢 is a parahoric group scheme whose facet lies in the closure of that alcove. For parahoric group schemes and the Iwahori–Weyl group see [HR08](#source-hr08) and [KP23](#source-kp23).

**Weyl groups.** X = X_∗(T)_(I_E) is the group of inertia coinvariants of the cocharacters. The Iwahori–Weyl group is W̃ = X ⋊ W, where W is the finite relative Weyl group and a special vertex of the alcove is chosen. The translation of λ ∈ X is t_λ. The length is ℓ and the Bruhat order is ≤. X⁺ is the set of λ whose pairing with every B-positive relative root is nonnegative; its elements are called dominant. For λ ∈ X⁺ one has ℓ(t_λ) = ⟨2ρ,λ⟩ by R5, where 2ρ is the sum of the absolute B-positive roots. In particular ℓ(t_(λ+μ)) = ℓ(t_λ) + ℓ(t_μ) for λ, μ ∈ X⁺. If G is split, X = X_∗(T).

**Orientation of translations.** For a cocharacter λ of S, t_λ is the class of λ(ϖ), and not of its inverse. For a root subgroup x_α of a split group one has λ(ϖ)x_α(u)λ(ϖ)⁻¹ = x_α(ϖ^(⟨α,λ⟩)u). So for λ ∈ X⁺ the root subgroups in LU alone sweep out the Schubert cell of λ(ϖ), for every alcove. In general the label is fixed by this property: for λ ∈ X⁺, the Schubert cell of t_λ is a single orbit of the positive loop group of U. We identify the apartment of S with X ⊗ ℝ such that t_λ is the translation by +λ. Every affine root subgroup of LG fixes a half-space of the apartment. If the subgroup lies in LU, the half-space is stable under translation by −λ for λ ∈ X⁺. GeometricSatakeAndFusion §1.3 uses the same label: S_λ is the orbit of λ(ϖ). ReductiveGroupsPartII §RG2.4.3 uses the opposite one: t^λ is the class of λ(ϖ)⁻¹. Its statements are used after the change of label λ ↦ −λ. Lengths do not change, because ℓ(t_(−λ)) = ℓ(t_λ).

**Dual group.** Ĝ is the dual group over the coefficients, with dual torus T̂ and characters X_∗(T). T̂^(I_E) is the group of inertia invariants, with character group X. For a representation V of Ĝ and λ ∈ X, V(λ) is the λ-weight space of the restriction of V to T̂^(I_E). The embedding T̂ → Ĝ is the one for which constant terms along B⁻ correspond to restriction without a Weyl group twist. Another choice differs by an element of the normalizer of T̂, and the two restriction functors are isomorphic as symmetric monoidal functors.

**Coefficients.** In Layer 1, Λ is a ring killed by an integer prime to p, and the statements for ℓ-adic coefficients follow by limits, inversion of ℓ and filtered colimits, as in AdicCoefficientsAndComparisons. From Layer 2 on, Λ is a field that is algebraic over F_ℓ or Q_ℓ, with ℓ ≠ p. A section that needs more says so. Where half Tate twists or Frobenius traces occur, a square root of q in Λ is fixed. Over 𝒪_C and k the twists are trivialized by the choice of compatible roots of unity.

**Sheaves.** D(X) is the stable ∞-category of étale sheaves of Λ-modules on a small v-stack. All functors are derived. ULA means universally locally acyclic over the stated base. "Bounded" means supported on a finite union of Schubert varieties. D_cons(Hk) is the category of bounded ULA objects over s, that is, of bounded objects with perfect stalks.

**Convolution and perversity.** Convolution is A ⋆ B = m_!(A ⊠̃ B). An object over s is in perverse degrees ≤ 0 if its stalk on the cell of w lives in degrees ≤ −ℓ(w), and in degrees ≥ 0 if its costalk lives in degrees ≥ −ℓ(w). An object of D(Hk) is perverse if and only if its pullback to the affine flag variety is perverse.

**Hecke algebra.** H is the algebra of compactly supported I-biinvariant functions on G(E), where I has volume 1. T_w is the indicator function of IwI and T̃_w = q^(−ℓ(w)/2)·T_w. So (T_s − q)(T_s + 1) = 0 for a simple reflection s. Trace functions use the geometric Frobenius.

## Recalled facts

This part collects known facts, each with the sections that prove it. The later text cites them as R1 to R5.

**R1. The base.** The base Spd 𝒪_C attaches to a perfectoid space S over k the untilts of S over 𝒪_C. Choose compatible p-power roots of ϖ in C if E has characteristic 0, and put ϖ^♭ = (ϖ, ϖ^(1/p), …). In characteristic p put ϖ^♭ = ϖ. Let C^♭ be the tilt of C, so that C^♭ = C in characteristic p.

- *Tilting identifies Spd 𝒪_C with Spd 𝒪_(C^♭), compatibly with the action of I_E.* In characteristic p there is nothing to show. In characteristic 0 this combines PerfectoidQuotientsPartII §Q6.1, for the integral perfectoid ring 𝒪_C, with the classification of untilts by primitive ideals in PerfectoidSpaces §P1.21. Let ξ generate the kernel of θ for 𝒪_C, and let ξ₀ ∈ 𝒪_(C^♭) be its reduction modulo p. A continuous map 𝒪_(C^♭) → R⁺, for S = Spa(R, R⁺), sends ξ₀ to a topologically nilpotent element. Let ϖ_R be a pseudouniformizer of R in R⁺. A power of ξ₀ lies in ϖ_R·R⁺, and R⁺ is ϖ_R-complete, so R⁺ is derived complete for ξ₀. The ring R⁺ is perfect. So if a power of ξ₀ kills an element, then ξ₀ kills it too. For bounded torsion, derived completeness is completeness. So R⁺ is complete for the image of ξ₀, and the image of ξ is primitive of degree one. By Q6.1 the ring W(R⁺)/(ξ) is an integral perfectoid 𝒪_C-algebra, and by P1.21 it is the plus ring of an untilt of S. Conversely, an untilt over 𝒪_C gives a continuous map 𝒪_(C^♭) → R⁺ by tilting, because the image of ϖ is topologically nilpotent. The ideal (ξ) depends only on 𝒪_C, so the identification is natural in C. If ξ₀ maps to 0, the untilt is S itself. So the special fibre is included.
- *The locus where ϖ^♭ is invertible is the open part η, and its complement, the locus ϖ^♭ = 0, is s = Spd k.* See DiamondsAndVStacks §§D6.6–D6.7. A map from 𝒪_C to a reduced ring that kills ϖ factors through k.
- *The map η → Spd k is partially proper.* The field C^♭ is a completed algebraic closure of k((ϖ^♭)), and DiamondEtaleCohomology §C6.3 treats this field.

After tilting, the bases for the two characteristics of E are the same kind of object. The difference between the two cases remains in the loop groups.

*Needs:* PerfectoidQuotientsPartII §Q6.1; PerfectoidSpaces §P1.21; DiamondsAndVStacks §§D6.6–D6.7; DiamondEtaleCohomology §C6.3.

**R2. Legs.** For a finite set J, the power (Spd 𝒪_C)^J over Spd k is the base for J independent moving points, called *legs*. An untilt of S over 𝒪_E is cut out by a primitive equation π − a[ϖ_R], where π is the uniformizer of the 𝒪_E-Witt vectors; the leg at s has the equation π = 0 (RelativeFarguesFontaine §3.1). For a point c of Spd 𝒪_C this equation is ξ_c = π − [ϖ^♭_c]. Legs, sums of legs, the locus where legs are disjoint and the decomposition of the completed rings there are in RelativeFarguesFontaine §§3.4–3.5, 3.8–3.9 and 6.10. Two legs c and c′ are disjoint where ξ_c and ξ_(c′) generate the unit ideal. *A leg in η is disjoint from a leg at s:* modulo π the element ξ_c is −[ϖ^♭_c], which is invertible over η. Two legs in η need not be disjoint: they meet at least on the diagonal.

*Needs:* R1; RelativeFarguesFontaine §§3.1, 3.4–3.5, 3.8–3.9, 6.10.

**R3. The affine flag variety.** LG and L⁺𝓘 are the loop groups of G and 𝓘 with coefficients in the 𝒪_E-Witt vectors of perfect k-algebras; in equal characteristic these are LG(R) = G(R((t))) and 𝓘(R[[t]]). The affine flag variety is the étale quotient Fl = LG/L⁺𝓘. Over Spd 𝒪_C its integral version is the Beilinson–Drinfeld space Gr_𝓘, which classifies 𝓘-torsors over the completion along the leg with a trivialization outside the leg. Its fibre over s is the v-sheaf of Fl. Its fibre over η is the affine Grassmannian Gr_G of G over C. The Hecke stack Hk_𝓘 is the quotient of Gr_𝓘 by the positive loop group, and Hk_s and Hk_η are its fibres. The same notation is used for a parahoric 𝒢.

- For the space Fl_𝒢, its projective bounded parts and its components see GeometricSatakeAndFusion §0.31. For Gr_𝒢 over Spd 𝒪_C with one leg, which is an increasing union of proper closed subspaces, see §0.32 there.
- If G is split, Fl → Gr = LG/L⁺G is a locally trivial bundle with fibre G/B (GeometricSatakeAndFusion §0.8; SheafTheoreticSmithTheory §3.0, over every field and before perfection).

*Needs:* R2; GeometricSatakeAndFusion §§0.3, 0.8, 0.31–0.32; SheafTheoreticSmithTheory §3.0.

**R4. Cells.** The orbits of L⁺𝓘 on Fl are the cells C_w for w ∈ W̃. The cell C_w is the perfection of an affine space of dimension ℓ(w), and its closure is the union of the C_v with v ≤ w. For a reduced word w = s₁⋯s_nτ the Demazure space is an iterated bundle of projective lines, and it is isomorphic to C_w over C_w. So LG → Fl has a section over C_w, given by the product of the affine root subgroups of the word: C_w consists of the points u₁ṡ₁⋯u_nṡ_nτ̇ with u_i in the root subgroup U_(s_i). See GeometricSatakeAndFusion §§0.8 and 0.31 and, for split G over every field, SheafTheoreticSmithTheory §3.0. On points these facts are the Iwahori–Bruhat decomposition and the multiplication of Iwahori double cosets in ReductiveGroupsPartII §§RG2.4.1–RG2.4.2. The orbits of L⁺𝓘 on Fl_𝒢 have the same description, with minimal representatives of W̃/W_𝒢.

*Needs:* R3; GeometricSatakeAndFusion §§0.8, 0.31; SheafTheoreticSmithTheory §3.0; ReductiveGroupsPartII §§RG2.4.1–RG2.4.2.

**R5. Lengths.** For λ ∈ X⁺ one has ℓ(t_λ) = ⟨2ρ,λ⟩ (ReductiveGroupsPartII §RG2.4.3, *translation-length-absolute-roots*), and ℓ(t_(uλ)) = ℓ(t_λ) for u ∈ W (§RG2.4.3, *translation-length-formula*).

*Needs:* ReductiveGroupsPartII §§RG2.4.1, RG2.4.3.

## Layer 1: a point that moves to the special fibre

### 1.2 The constant sheaf extends to itself

For a small v-stack S over k let j_S: S × η → S × Spd 𝒪_C be the base change of j, and let pr be the projection of S × Spd 𝒪_C to S.

**Lemma.** *For every M in D(S, Λ) the map pr^∗M → Rj_(S∗)j_S^∗pr^∗M is an isomorphism. In particular Λ → Rj_(S∗)Λ is an isomorphism. The same holds for one factor of (Spd 𝒪_C)^J, with the other factors in place of S.*

A punctured neighbourhood of s in the base has the cohomology of a point, because η is the punctured disc with all its coverings already taken. This separates nearby cycles over C from pushforward over Ĕ, where the punctured disc has cohomology in degree one.

*Proof.* Both sides are limits over the truncations of M from below, because the categories are left-complete (DiamondEtaleCohomology §C2.4), so let M be bounded below. Morphisms into both sides are limits over a v-hypercover of S, so let S be affinoid and strictly totally disconnected, with pseudouniformizer ϖ_S. The map is an isomorphism over S × η. By R1 the closed subset S × s is the intersection of the neighbourhoods U_n = {|ϖ^♭| ≤ |ϖ_S|^n}. So the sections over S × s of the right side are the colimit of RΓ(U_n ∩ (S × η), pr^∗M), by DiamondEtaleCohomology §C0.18. The space η is a spatial diamond, partially proper over Spd k and of finite dim.trg. The fibre of the map from RΓ(S × η, pr^∗M) to this colimit is the cohomology with partial support, that is, of the classes that vanish near the end ϖ^♭ = 0. It is 0 by VStackSheavesAndLisseCategories §VS0.3, *Vanishing at both partial-support ends*, applied to M ⊠ Λ. Finally RΓ(S × η, pr^∗M) = RΓ(S, M) by DiamondEtaleCohomology §C6.7. The same argument applies to every quasicompact separated étale space over S. ∎

**Checks.**

- Over Ĕ in place of C the statement is false: with Λ = F_ℓ the stalk of R¹j_∗Λ at s is H¹(I_E, F_ℓ), which has dimension 1.
- For one fixed point of S the statement says that the punctured disc over a point has no higher cohomology once all finite covers of prime-to-p degree at the origin are taken: the classes of H¹ of a punctured disc are killed by extracting roots of ϖ.

*Source:* [FS](#source-fs), Theorem IV.5.3; [Sch17](#source-sch17), Proposition 14.9 and Theorem 19.5(ii).

*Needs:* R1; VStackSheavesAndLisseCategories §VS0.3; DiamondEtaleCohomology §§C0.18, C2.4, C6.7.

### 1.3 ULA sheaves are determined by the generic fibre

**Theorem.** *Let f: X → (Spd 𝒪_C)^J be a small v-stack over the base with J legs. Assume that X has a cohomologically smooth cover that is compactifiable over the base, representable in locally spatial diamonds and of locally finite dim.trg. Let X_η be the preimage of η^J and j its inclusion.*

1. *If A on X is ULA over (Spd 𝒪_C)^J, then A → Rj_∗j^∗A is an isomorphism.*
2. *The restriction j^∗ is fully faithful on ULA objects. The restriction of a ULA object to one more closed condition, such as putting a leg at s or making two legs equal, is therefore determined by the object over η^J, together with all its endomorphisms.*

*Proof.* Pullback to a cohomologically smooth cover is conservative and commutes with Rj_∗ (DiamondSixOperations §S4.5; Λ is a finite product of rings killed by prime powers). So assume that X itself has the properties of the cover. Let j₁ be the inclusion of the locus where the first leg is in η. The base change formula for ULA objects in VStackSheavesAndLisseCategories §VS1.1, *Relative adjoints and ULA calculus*, gives A ⊗ f^∗Rj_(1∗)Λ ≅ Rj_(1∗)j₁^∗A, and Rj_(1∗)Λ = Λ by 1.2. So A ≅ Rj_(1∗)j₁^∗A. The object j₁^∗A is ULA over η × (Spd 𝒪_C)^(J−1), and the same argument applies to the next leg. This proves (1). For (2), Hom(A, B) = Hom(A, Rj_∗j^∗B) = Hom(j^∗A, j^∗B). ∎

**Hecke stacks.** The theorem applies to bounded objects on Hk_𝒢, although the cover Gr_𝒢 → Hk_𝒢 is a torsor under a group of infinite type. Let Y ⊂ Gr_𝒢 be closed, bounded and stable under L⁺𝒢, and embed 𝒢 in GL_n. The lattices of the points of Y lie between ξ^b·L₀ and ξ^(−b)·L₀ for a fixed b, where L₀ is the standard lattice and ξ is the equation of the leg. So the elements of L⁺𝒢 that are 1 modulo ξ^(2b) act trivially on Y. The kernel of L⁺𝒢 → 𝒢(B⁺/ξ^(2b)) is filtered by the subgroups of elements that are 1 modulo ξ^m, for m ≥ 2b. Because 𝒢 is smooth and affine, the graded pieces are the vector groups Lie(𝒢) ⊗ (ξ^m)/(ξ^(m+1)). So the kernel is prounipotent, and D(L⁺𝒢\Y) does not change if L⁺𝒢 is replaced by its quotient of jets modulo ξ^(2b) (GeometricSatakeAndFusion §1.6). This quotient is cohomologically smooth over the base by GeometricSatakeAndFusion §0.10, after the replacement of E in 1.6 and applied to the smooth quasi-projective scheme 𝒢 and to 2b times the divisor of the leg. Neither step needs 𝒢 to be reductive. So Y is a cover as in the theorem. The same argument applies to the stacks with several legs in 1.6.

The theorem says nothing about existence: an object over η^J need not extend. For one leg and Hecke stacks, existence is proved in 2.5. For several legs, only exterior products and convolutions of extended objects are used.

**Comparison.** Iterated nearby cycles over a product of curves are delicate, because pushforward from the generic point of the product does not commute with restriction to partial diagonals. GlobalShtukasAndFunctionFieldLanglands §§7.3–7.4 handles that situation for stacks of shtukas. The objects here are ULA over the whole base, so no order of limits is needed.

**Checks.**

- The hypothesis ULA is needed. On X = Spd 𝒪_C the skyscraper i_∗Λ is not ULA, and it restricts to 0 on η although i_∗Λ ≠ 0.
- For X = Spd 𝒪_C the ULA objects are the complexes that are locally constant with perfect stalks, and j^∗ is an equivalence with perfect complexes of Λ-modules.

*Needs:* §1.2; VStackSheavesAndLisseCategories §§VS1.1–VS1.2; GeometricSatakeAndFusion §§0.10, 0.31–0.32, 1.6; DiamondSixOperations §S4.5.

### 1.4 The nearby cycles functor

For a small v-stack X over Spd 𝒪_C and A on X_η put Ψ_X(A) = i^∗Rj_∗A, a sheaf on the special fibre X_s.

**Properties.** *These properties are formal consequences of 1.3 and of the cited sections.*

1. *If Ã is ULA on X with j^∗Ã = A, then Ã = Rj_∗A and Ψ_X(A) = i^∗Ã, by 1.3. The object Ψ_X(A) is ULA over s, by base change.*
2. *Ψ commutes with pushforward along proper maps that are representable in locally spatial diamonds and of locally finite dim.trg, by DiamondSixOperations §S2.4, and with pullback along cohomologically smooth maps, by §S4.5 there.*
3. *Let X carry an action of G_m that satisfies the hypotheses of hyperbolic localization, with fixed points X⁰, and let CT = q_!p^∗ be the hyperbolic localization along X⁰ ← X⁺ → X. For monodromic A there is a natural isomorphism CT(Ψ_X(A)) ≅ Ψ_(X⁰)(CT(A)). Indeed CT commutes with pullback and with pushforward along maps of the base (VStackSheavesAndLisseCategories §VS1.4, *Hyperbolic base change, duality and ULA*).*
4. *Let A₁ and A₂ on X₁ and X₂ have ULA extensions. Then A₁ ⊠ A₂ on the product over (Spd 𝒪_C)² has the ULA extension Ã₁ ⊠ Ã₂ (VStackSheavesAndLisseCategories §VS1.1), and this extension is unique by 1.3. Its restriction to the diagonal base, and then to s, is Ψ(A₁) ⊠ Ψ(A₂). Its restriction to s × s is the same object, whichever leg is moved first.*
5. *If X and A are defined over Spd 𝒪_Ĕ and Spd Ĕ, the group I_E acts on Ψ_X(A), functorially in A. All constructions are natural in C, and I_E fixes s. The isomorphisms in 2, 3 and 4 commute with this action; in 4 the group I_E × I_E acts, and the diagonal restriction carries the diagonal action. Let Λ be killed by a power of ℓ, let X be a bounded space as in 1.3 for which X_s ×_s Spd C′ is a spatial diamond for some complete algebraically closed extension C′ of the residue field of C, or a bounded Hecke stack, and let A have a ULA extension Ã whose restriction Ã_s to s is bounded and constructible. Then the action is continuous: I_E acts on Ã_s through a finite quotient by an open subgroup.*

*Proof that the action is continuous.* Regard I_E as a profinite set. Let a and p be the action and the projection from I_E × Spd 𝒪_C to Spd 𝒪_C, and also the maps from I_E × X that they induce. The map (a, p) identifies I_E × η with η ×_(Spd Ĕ) η, because Spd C → Spd Ĕ is a torsor under the profinite group I_E (DiamondsAndVStacks §§D6.3, D6.7, for Ĕ of either characteristic). So the descent datum of A is one isomorphism a^∗A ≅ p^∗A over I_E × X_η, and not only a family of isomorphisms for the elements of I_E. The complexes a^∗Ã and p^∗Ã are ULA over I_E × Spd 𝒪_C. By 1.2 with S = I_E and by the projection formula, as in the proof of 1.3, they are equal to Rj_∗ of their restrictions to I_E × X_η. So the isomorphism extends to I_E × X. On I_E × X_s it is an endomorphism of p^∗Ã_s, and its value at γ is the action of γ. By DiamondEtaleCohomology §C0.18, p_∗p^∗Ã_s is the filtered colimit of the finite powers Ã_s^I over the finite quotients I of the profinite set I_E. To see this, pull back along Y ×_s Spd C′ → Y for Y = X_s. This pullback is fully faithful by §C6.5 there, so it is conservative. It commutes with p_∗, because p is quasicompact and quasiseparated (§C3.5 there), and §C0.18 applies on the spatial diamond Y ×_s Spd C′. For a term Y = H_m^n × Z of a Hecke stack, which is treated below, §C0.18 applies on the spatial open parts of Y ×_s Spd C′. For X_s, Hom can be computed after this pullback too, by full faithfulness. The functor Hom(Ã_s, ·) commutes with this colimit, because Ã_s is bounded and constructible. So the endomorphism is a locally constant function on I_E with values in Hom(Ã_s, Ã_s). Hence an open subgroup acts by the identity. For Hecke stacks argue on the terms H_m^n × Z over s of the simplicial space of a group of jets. These terms are not quasicompact as v-sheaves, but they are the v-sheaves of perfect schemes of finite presentation, and the restrictions of Ã_s come from bounded constructible complexes on these schemes, as in the proof of 2.6. The functor from étale sheaves on such a scheme to those on its v-sheaf is fully faithful and commutes with colimits (AdicCoefficientsAndComparisons §L3). So Hom from the restriction of Ã_s commutes with the filtered colimit on each term. The complexes Ã_s^I are bounded below by one common degree, so only finitely many terms of the simplicial space contribute to Hom in degree 0, and Hom on the stack commutes with the colimit too. For complete coefficients the claim holds modulo each power of ℓ, and the action is continuous for the ℓ-adic topology. For coefficients over Q_ℓ choose a lattice A₀ in A with a ULA extension. The descent isomorphism need not map a^∗A₀ to p^∗A₀, but a multiple of it by a power of ℓ does. The argument applies modulo each power of ℓ to this multiple, which need not be an isomorphism. So the action on Ã_s is continuous for the ℓ-adic topology. ∎

The map j is not quasicompact. So for a general A one cannot write Ψ_X(A) as the colimit of the nearby cycles over the finite extensions of Ĕ without a further argument. The proof above does not use such a formula.

The two descriptions of CT carry the whole theory. The first one is a compactly supported cohomology and is computed on strata. The second is a cohomology with supports and is computed on costandard objects.

**Checks.**

- *Contraction on the plane.* Let G_m act on the affine plane with weights 1 and −1. The fixed point is 0, the attractor is the x-axis and the repeller is the y-axis. For the constant sheaf, compactly supported cohomology of the x-axis is Λ(−1) in degree 2, and cohomology of the y-axis with coefficients in the !-restriction of Λ is again Λ(−1) in degree 2.
- *A wrong variant.* The ∗-restriction to the y-axis in place of the !-restriction gives Λ in degree 0. So the two restrictions cannot be exchanged.
- *Monodromic objects are needed.* For the skyscraper at (1,0) the first description gives Λ and the second one gives 0. This sheaf is not constant along the orbits of G_m.

*Source:* [Ric19](#source-ric) proves that hyperbolic localization commutes with nearby cycles for schemes; [FS](#source-fs) proves Braden's theorem for v-stacks.

*Needs:* §§1.2–1.3; VStackSheavesAndLisseCategories §§VS1.1, VS1.4; DiamondSixOperations §§S2.4, S4.5; DiamondEtaleCohomology §§C0.18, C3.5, C6.5; DiamondsAndVStacks §§D6.3, D6.7; AdicCoefficientsAndComparisons §L3 (`L3/commutation-and-adjoints-27-1-27-3`, `L3/full-faithfulness-27-2`).

### 1.5 The family xy = ϖ

This is the smallest family in which nearby cycles do something. It is used in 5.7. In this section Λ is a field that is algebraic over F_ℓ or Q_ℓ, with ℓ ≠ p.

Let 𝓜 be a proper flat scheme over 𝒪_Ĕ, regular of dimension 2 and strictly semistable. Its generic fibre is a projective line and its special fibre is D₁ ∪ D₂, two projective lines that meet transversely in one point e. Near e it is étale-locally the family xy = ϖ. Put K = Ψ(Λ[1]).

**Theorem.** *K is perverse. The stalk of K at a point other than e is Λ[1], and at e it is Λ[1] ⊕ Λ(−1)[0] on cohomology. Inertia acts on K through its tame ℓ-quotient; a topological generator γ satisfies (γ − 1)² = 0 and γ ≠ 1. The kernel of γ − 1 on the perverse sheaf K is Λ_(D₁∪D₂)[1].*

*Proof.* The first step compares Ψ with the nearby cycles RΨ of the scheme. It is enough to treat a finite ring Λ of order prime to p; the case of the theorem follows by limits, inversion of ℓ and filtered colimits. Let Ĕ′ run through the finite extensions of Ĕ in C. Let M_(Ĕ′) be the direct image of Λ from the generic fibre of 𝓜 over 𝒪_(Ĕ′), and let M be the colimit of the pullbacks of the M_(Ĕ′) to the v-sheaf 𝓜 over Spd 𝒪_C. Then M is Λ over η, and its restriction to s is the pullback of RΨ(Λ), by the definition of RΨ. So there is a natural map M → Rj_∗Λ. Where 𝓜 is smooth over 𝒪_Ĕ, both sides are Λ, by smooth base change and 1.2. So the cone N of this map is supported at the point e of the special fibre. Let f be the structure map of 𝓜. It is proper, so analytification commutes with Rf_∗ over each 𝒪_(Ĕ′), and Rf_∗ commutes with base change and with filtered colimits. So Rf_∗M is computed on the scheme. There it is the colimit over Ĕ′ of the direct images of the constant complex RΓ(ℙ¹, Λ) from Spec Ĕ′ to Spec 𝒪_(Ĕ′). The colimit of RΓ(I_(Ĕ′), Λ) is Λ. Hence Rf_∗M is the constant complex with value RΓ(ℙ¹, Λ) on Spd 𝒪_C. The complex Rf_∗Rj_∗Λ = Rj_∗Rf_∗Λ is the same constant complex, by 1.2. The map between them is an isomorphism over η, so it is an isomorphism, by 1.3(2). So Rf_∗N = 0. Since N is supported at one point, N = 0. Hence Ψ(Λ) is the pullback of RΨ(Λ), with its action of inertia.

The rest of the proof is on the scheme. The two-component nearby complex of LefschetzPencilsAndVanishingCycles §1.9 gives the stalks, the perversity and (γ − 1)² = 0. For the kernel, let j_Ĕ be the inclusion of the generic fibre over Ĕ and P the wild inertia, which acts trivially. Then i^∗Rj_(Ĕ∗)Λ[1] is the derived invariants of the tame inertia on K, so its perverse cohomology in degree 0 is ker(γ − 1). On the other side there is the triangle i^!Λ[1] → Λ_D[1] → i^∗Rj_(Ĕ∗)Λ[1] with D = D₁ ∪ D₂. Since 𝓜 is regular of dimension 2, purity gives i^!Λ = 𝔻(Λ_D)(−2)[−4], where 𝔻 is Verdier duality on D. So i^!Λ[2] is the dual of the perverse sheaf Λ_D[1], shifted into perverse degree 1. The perverse cohomology in degree 0 of the middle term is therefore Λ_D[1]. The stalks of K and of Λ_D[1] at e differ, so ker(γ − 1) ≠ K and γ ≠ 1. ∎

**Checks.**

- *Stalk at e.* It is the cohomology of the annulus |ϖ| < |x| < 1: rank 1 in degrees 0 and 1. The Frobenius trace on it is 1 − q.
- *Total trace.* The Frobenius trace of the nearby cycles of Λ over the F_q-points of D₁ ∪ D₂ is 2q + (1 − q) = q + 1, the number of points of a projective line.
- *Constant terms at e.* Let G_m act with weights 1 and −1 at e. The attractor of e is an affine line in one component. The compactly supported cohomology of Ψ(Λ) on it vanishes: Λ(−1) in degree 2 from the constant part cancels Λ(−1) in degree 1 from the stalk at e. This agrees with 1.4(3), since no fixed point of the generic fibre specializes to e.
- *Inertia on cohomology sheaves.* Inertia acts trivially on each cohomology sheaf of K, although γ ≠ 1. So the test must be made in the category of perverse sheaves.

*Needs:* §§1.2–1.4; AdicCoefficientsAndComparisons §§L0, L4 (`L4/proper-support-comparison-27-5`); LefschetzPencilsAndVanishingCycles §§0.10, 1.9; EtaleDualityAndPerverseSheaves §§2.1–2.2, 2.7.

### 1.6 Modifications of torsors at several legs

Layer 5 moves one modification past another one. For this it needs the spaces of modifications of 𝒢-torsors at several legs, where 𝒢 is parahoric and in general not reductive. GeometricSatakeAndFusion treats several legs for split reductive models (§§0.5, 0.30) and parahoric models with one leg (§0.32). RelativeFarguesFontaine §7.5 treats chains, factorization and base change for general groups. New here are the local triviality of torsors for parahoric 𝒢, and the bounded parts and ULA sheaves for a parahoric 𝒢 with several legs.

**Objects.** After conjugation by an element of G(Ĕ), the maximal Ĕ-split torus and the facet of 𝒢 are defined over a finite unramified extension E_n of E. For a k-algebra the 𝒪_E-Witt vectors and the 𝒪_(E_n)-Witt vectors are the same. So we replace E by E_n and regard 𝒢 as a smooth affine group scheme over 𝒪_E.

Let S be an affinoid perfectoid space with legs c_1, …, c_r in Spd 𝒪_C. Let D_i be the divisor ξ_(c_i) = 0 of R2 and D = D_1 + ⋯ + D_r. Let B⁺_D be the completion of the functions along D, and B_D = B⁺_D[1/ξ_D] with ξ_D = ∏ξ_(c_i). A leg can be held at s by pullback along s → Spd 𝒪_C.

- Gr_(𝒢,r) classifies a 𝒢-torsor over B⁺_D with a trivialization over B_D.
- G̃r_r classifies chains P_0, P_1, …, P_r of 𝒢-torsors over B⁺_D with P_0 trivial, and isomorphisms of P_(i−1) with P_i over B⁺_D[1/ξ_(c_i)] for all i.
- m: G̃r_r → Gr_(𝒢,r) keeps P_r and the composite isomorphism. Hk_r and H̃k_r are the quotients of Gr_(𝒢,r) and G̃r_r by 𝒢(B⁺_D).

By gluing along D_i (RelativeFarguesFontaine §7.2(ii)), the step from P_(i−1) to P_i is a modification at the single leg c_i. This gives maps p_i: H̃k_r → Hk_𝒢 over the i-th projection of the base.

**Theorem.**

1. *One step at a time. Étale-locally on G̃r_(r−1), the space G̃r_r is the product of G̃r_(r−1) with the space Gr_𝒢 at the leg c_r. So G̃r_r is an increasing union of closed subspaces that are stable under 𝒢(B⁺_D), proper over (Spd 𝒪_C)^r, representable in spatial diamonds and of finite dim.trg.*
2. *Factorization. Let {1, …, r} be the disjoint union of A and A′. Over the open locus where D_i and D_j are disjoint for all i ∈ A and j ∈ A′, G̃r_r is the product of the spaces of chains for A and for A′, and Gr_(𝒢,r) is the product of the two spaces for A and A′. The map m is the product of the two maps m. In particular m is an isomorphism where all legs are pairwise disjoint.*
3. *Gr_(𝒢,r) is an increasing union of closed subspaces that are proper over (Spd 𝒪_C)^r and representable in spatial diamonds. The map m is surjective, and it is proper on bounded parts.*
4. *Let A_1, …, A_r be bounded ULA objects on Hk_𝒢 over Spd 𝒪_C. The twisted product A_1 ⊠̃ ⋯ ⊠̃ A_r = ⊗ p_i^∗A_i on H̃k_r and its pushforward along m are ULA over (Spd 𝒪_C)^r. Their formation commutes with base change in the legs and with the factorization in (2). If all legs are equal, the pushforward is the convolution A_1 ⋆ ⋯ ⋆ A_r. The same holds if A_i is an object over s and the leg c_i is held at s.*

*Proof.* *Local triviality.* Let Q be a 𝒢-torsor over B⁺_D(S). The scheme Q is smooth and affine over B⁺_D(S). At a geometric point of S, the ring B⁺_D is a finite product of complete discrete valuation rings with algebraically closed residue fields (RelativeFarguesFontaine §§3.8, 4.12 and the proof of 7.6(c)). At a leg in s over a geometric point Spa(C′, C′⁺) this ring is the completion along π = 0. It is the ring W_(𝒪_E)(C′) of 𝒪_E-Witt vectors, or C′[[π]] in equal characteristic, with uniformizer π and residue field C′. So Q has a section there, by Hensel's lemma. The proof of RelativeFarguesFontaine §7.6(c) spreads such a section to an étale neighbourhood. It is written for reductive groups, but it uses only that Q is smooth and affine and has a section at the geometric point.

*Descent.* 𝒢-torsors over B⁺_D and their isomorphisms over B⁺_D and over B_D satisfy v-descent in S. For vector bundles this is RelativeFarguesFontaine §7.6(b). By §7.0 there, a 𝒢-torsor is an exact tensor functor from the representations of 𝒢 on finite free modules to vector bundles. So a descent datum of torsors gives a tensor functor to vector bundles over B⁺_D(S), and only its exactness must be proved. Let M′ → M → M″ be the value of an exact sequence, and let S′ → S be the v-cover. The composite is 0, because it is 0 over S′. The ideal of D lies in the Jacobson radical of B⁺_D(S). So a maximal ideal 𝔪 of B⁺_D(S) contains the equation of some leg, and it is a maximal ideal of the untilt of S at this leg. It is the support of a point of the adic spectrum of this untilt, and this point lifts to the untilt of S′. The map M → M″ is surjective over S′, so it is surjective after the extension of the residue field of 𝔪 to the residue field of the lift, and hence modulo 𝔪. By Nakayama's lemma M → M″ is surjective. Its kernel is a vector bundle, and the same argument shows that M′ maps onto this kernel. The two bundles have the same rank at each 𝔪, so M′ is the kernel. This proves the exactness. An isomorphism of two torsors over B_D is a section of an affine scheme over B_D, so it descends as in §7.6(b).

(1) By local triviality, P_(r−1) is trivial over B⁺_D étale-locally on G̃r_(r−1). After a trivialization, the last step is a point of Gr_𝒢 at the leg c_r. This proves the first claim. The space Gr_𝒢 with one leg is an increasing union of closed subspaces Y_b that are proper, spatial and of finite dim.trg over the base. By GeometricSatakeAndFusion §0.32 one can take the preimages of the bounded parts for GL_n under a closed representation of 𝒢, and these are stable under L⁺𝒢. So the condition that the i-th step lies in Y_b does not depend on the trivialization. It defines a closed subspace of G̃r_r, and this subspace is proper over the base by induction on r.

(2) This is RelativeFarguesFontaine §7.5(b): over this locus a 𝒢-torsor over B⁺_D is a pair of torsors, for D_A = Σ_(i∈A) D_i and for D_(A′). A step at a leg of A is an isomorphism on the second factor, and a step at a leg of A′ is an isomorphism on the first factor. For pairwise disjoint legs, m is a product of the maps for one leg, and these are identities.

(3) Choose a closed embedding 𝒢 → GL_n such that GL_n/𝒢 is quasi-affine (ReductiveGroupsPartII §RG2.3.1), that is, open in an affine scheme Z. A point of Gr_(𝒢,r) is a point of the space Gr_(GL_n,r) for GL_n together with a section over B⁺_D of the associated bundle with fibre GL_n/𝒢 that extends the given section over B_D. An extension is unique. A section over B_D of the bundle with fibre Z extends to B⁺_D if and only if finitely many functions in B_D lie in B⁺_D. This is a closed condition, because B_D/B⁺_D is a union of iterated extensions of the function rings of the untilts. The extended section lies in the open part if and only if it does so along D, and this is an open condition, because D → S is a closed map. So Gr_(𝒢,r) → Gr_(GL_n,r) is a locally closed immersion.

Let Z_b ⊂ Gr_(𝒢,r) be the closed subspace on which the matrices of the modification and of its inverse in GL_n have poles of order at most b along D. It is a locally closed subspace of a finite union of the proper bounded parts of Gr_(GL_n,r) in GeometricSatakeAndFusion §0.30. At a geometric point, group the legs into classes of equal legs. By (2) the datum is a product over the classes. For one class, make the whole modification in the first step and take identities in the other steps. So every geometric point of Z_b lies in the image of a fixed bounded part of G̃r_r. Let Z̃_b be the preimage of Z_b in this part. It is closed, so it is proper over the base. The map Z̃_b → Z_b is quasicompact and surjective on geometric points, so it is surjective for the v-topology. So Z_b is quasicompact and universally closed over the base, and it is separated. Hence it is proper over the base, and its immersion into Gr_(GL_n,r) is closed. This gives the first claim of (3). The map m is surjective by the same construction, and it is proper on bounded parts, because the source is proper and the target is separated over the base.

(4) By (1) the pullback of the twisted product to G̃r_r is étale-locally an exterior product of the pullbacks of the A_i. Exterior products of ULA objects are ULA, and the ULA property is étale-local on the source. It is also preserved by proper pushforward. Base change and factorization follow from proper base change and (2). For equal legs, G̃r_r is by (1) the iterated twisted product Gr_𝒢 ×̃ ⋯ ×̃ Gr_𝒢, and m is the multiplication. An object over s is ULA over s, and it is used after the pullback of the base along s → Spd 𝒪_C in this leg. ∎

**Checks.**

- *G = G_m, two legs.* G̃r_2 is a disjoint union of copies of the base, indexed by (a, b) ∈ Z². The map m sends (a, b) to the line bundle 𝒪(aD_1 + bD_2). Two different pairs (a, b) and (a′, b′) with a + b = a′ + b′ give the same point exactly where c_1 = c_2 as divisors. So m is an isomorphism over disjoint legs, and it adds the weights over equal legs.
- *GL₂, hyperspecial, two steps of type (1,0).* Over disjoint legs the bounded part of G̃r_2 is ℙ¹ × ℙ¹, and m is an isomorphism there. Over equal legs it is a ℙ¹-bundle over ℙ¹, and m contracts one section, the chains for which P_2 is the twist of P_0 by the leg. So m is not an isomorphism over equal legs, and the exchange of the two steps in 5.2 needs disjoint legs.
- *Iwahori level at s.* For r = 2 and both legs at s, G̃r_2 is Fl ×̃ Fl, and m is the convolution map of 2.2.

*Source:* [BD96](#source-bd96) and [BD04](#source-bd04), for modifications at several points of a curve; [FS](#source-fs), for the reductive case over the Fargues–Fontaine curve. The parahoric case is proved here.

*Needs:* R2; §1.3; RelativeFarguesFontaine §§3.8–3.9, 4.12, 6.10, 7.0, 7.2, 7.5–7.6; GeometricSatakeAndFusion §§0.2–0.3, 0.10, 0.30–0.32, 1.6; ReductiveGroupsPartII §§RG2.1.4, RG2.3.1–RG2.3.3; VStackSheavesAndLisseCategories §§VS1.1–VS1.2; DiamondSixOperations §S2.4.

## Layer 2: products of cells and constant terms

### 2.2 Products of cells

Convolution is defined by the diagram Fl ×̃ Fl = LG ×^(L⁺𝓘) Fl with the maps pr and m to Fl, where m is multiplication. The map m is proper on bounded parts, and (pr, m) is an isomorphism from Fl ×̃ Fl to Fl × Fl.

**Theorem.**

1. *For w, v ∈ W̃ the product C_w·C_v lies in the union of the C_(wx) with x ≤ v, and also in the union of the C_(yv) with y ≤ w.*
2. *If ℓ(wv) = ℓ(w) + ℓ(v), then m maps C_w ×̃ C_v isomorphically to C_(wv).*
3. *For every bounded closed subset Y of Fl, stable under L⁺𝓘, the map m: C_w ×̃ Y → Fl is affine.*

*Proof.* (1) is ReductiveGroupsPartII §RG2.4.2, *cell-product-support*, applied to the points over every algebraically closed field that contains k. (2) Choose reduced words of w and v. Their concatenation is a reduced word of wv, and by R4 the points of both sides are the products u₁ṡ₁⋯ for this word. For simple quasi-split groups this is also a case of GeometricSatakeAndFusion §0.39. (3) The isomorphism (pr, m) embeds C_w ×̃ Y as a closed subspace of C_w × Fl. The projection C_w × Fl → Fl is affine because C_w is affine. ∎

Statement (1) is the only finiteness that the later argument needs: the set {x ≤ v} does not depend on w.

**Check.** The order of the factors matters. For SL₂ with affine reflections s₀ ≠ s₁, C_(s₀)·C_(s₁) = C_(s₀s₁) and C_(s₁)·C_(s₀) = C_(s₁s₀), and these are different cells.

*Needs:* R3–R4; ReductiveGroupsPartII §RG2.4.2; GeometricSatakeAndFusion §§0.31, 0.39.

### 2.3 Fixed points and semi-infinite orbits

Let ν: G_m → S be a cocharacter that is regular and dominant for B. Through ν the group G_m acts on Gr_𝓘 by Teichmüller lifts. For w ∈ W̃ let S_w = LU·w be the orbit of the loop group of U in Fl, and S⁻_w = LU⁻·w. For the Grassmannian of a split group these orbits, their closures and their description by attractors are in GeometricSatakeAndFusion §1.3 and SheafTheoreticSmithTheory §3.0. This section treats the Iwahori level and ramified groups.

**Theorem.**

1. *The fixed points of G_m on Fl are the discrete set W̃. The attractor of w is S_w and the repeller is S⁻_w.*
2. *Over Spd 𝒪_C, the fixed points of G_m on Gr_𝓘 are a disjoint union of Gr_𝒯, for the connected Néron model 𝒯 of T, and of isolated points over s, one for each w ∈ W̃ outside X. Gr_𝒯 is a union of sections over Spd 𝒪_C, one for each λ ∈ X_∗(T). The section of λ meets s in the image of λ in X, and two sections with the same image meet exactly there.*
3. *If λ ∈ X⁺, the cell C_(t_λ) is the orbit L⁺U·t_λ. It lies in S_(t_λ). So C_(t_λ) ∩ S_w is empty for w ≠ t_λ.*
4. *For every w ∈ W̃ there is a Borel subgroup B′ ⊃ S, not always B, with C_w ⊂ LU′·w. If Y is a closed union of cells in which C_w is open, then Y ∩ LU′·w = C_w.*
5. *t_λ·S_w = S_(t_λ·w) for all λ ∈ X and w ∈ W̃.*
6. *Braden's hypothesis. On every bounded part of Gr_(𝓘,r) over (Spd 𝒪_C)^r, with some legs held at s, the action of a cocharacter of S satisfies Hypothesis IV.6.1 of [FS](#source-fs). In particular attractors and repellers are locally closed, and their union over the components of the fixed points is the whole space.*
7. *Highest translations. Let λ ∈ X⁺ and let Y be a closed union of cells in which C_(t_λ) is open. Then S⁻_(t_λ) ∩ Y = {t_λ}. Over η let λ ∈ X_∗(T) be dominant, and let Gr_≤λ be the closed Schubert variety of λ. Then the repeller of λ meets Gr_≤λ only in λ.*

*Proof.* (1) Fl is the disjoint union of the S_w, by the Iwasawa decomposition at Iwahori level (ReductiveGroupsPartII §RG2.4.4, *iwasawa-iwahori*). The action of ν contracts LU to 1 as the parameter tends to 0, in the ind-sense on bounded parts, so S_w lies in the attractor of w, and the disjoint union shows equality. (2) The special fibre is (1). Over η the fixed points on Gr_G are Gr_T, which is the discrete set X_∗(T) over C. Bounded parts of Gr_𝒯 are proper, so every point over η extends to a section, and Gr_𝒯 is closed in the fixed points. The remaining fixed points lie over s, and on a bounded part they are finitely many closed points. So both parts are open and closed. The specialization is the Kottwitz map of T; compare the check for tori in GeometricSatakeAndFusion §0.32. (3) By R4 the cell C_w is the orbit of the product of the affine root subgroups that fix the alcove 𝐚 and do not fix w𝐚. Let w = t_λ with λ dominant. The half-space of such a subgroup contains 𝐚 and does not contain 𝐚 + λ, so the subgroup lies in LU. This is the geometric form of the third part of ReductiveGroupsPartII §RG2.4.2, *iwahori-factorization*. (4) Let h be the vector from the barycentre of 𝐚 to that of w𝐚. The half-spaces of the subgroups in (3) contain the first barycentre and not the second. So the root of each of these subgroups is positive on h. Choose B′ such that a small perturbation of h is regular and dominant for B′. Then all these subgroups lie in LU′. If x lies in Y ∩ LU′w ∩ C_v, the closure of its G_m-orbit contains w, so w ≤ v, and v = w because C_w is open in Y. (5) T normalizes U.

(6) Let 𝒮 ⊂ 𝓘 be the split torus with generic fibre S. The closed embedding 𝓘 → GL_n of 1.6(3) maps 𝒮 into GL_n. The representation of 𝒮 on 𝒪^n is a direct sum of weight spaces, which are free. So after a change of the basis 𝒮 acts by diagonal matrices. For GL_n and an arbitrary diagonal cocharacter, regular or not, the hypothesis is GeometricSatakeAndFusion §1.3 for the group GL_n ([FS](#source-fs), Proposition VI.3.1). It holds there over the space of divisors on 𝒴, and this space includes the divisor π = 0. A bounded part Z of Gr_(𝓘,r) is a closed subspace of a bounded part of Gr_(GL_n,r), and it is stable under G_m. If the orbit map G_m → Z of a point extends to A¹ in Gr_(GL_n,r), the extension has values in Z, because G_m is dense in A¹ and Z is closed. So the attractors for Z are the intersections of Z with those for GL_n, and the hypothesis passes to Z.

(7) Let x be a geometric point of S⁻_(t_λ) ∩ Y, and let C_v be its cell. The closure of the G_m-orbit of x contains t_λ, so t_λ ≤ v, and v = t_λ because C_(t_λ) is open in Y. So x lies in C_(t_λ), and by (3) the limit of x for the parameter 0 is also t_λ. Hence the orbit map of x extends to a map from a projective line to C_(t_λ). This cell is the perfection of an affine space, so the map is constant and x = t_λ. Over η let x be a geometric point of Gr_≤λ in the repeller of λ. The orbit L⁺U·λ is open in the open cell of Gr_≤λ, by the big cell U × T × U⁻ of G, because for the chosen orientation the groups L⁺T and L⁺U⁻ fix the point λ. It is stable under G_m and contains the limit λ of x, so it contains x. It is an iterated extension of affine lines, and G_m contracts it to λ. So again the orbit map extends to a map from a projective line to this orbit, it is constant, and x = λ. ∎

**Checks.**

- *GL₂, λ = (1,0).* Over F_q the closed cell union of the local model has 2q + 1 points. The semi-infinite orbits meet it in q, q and 1 points for w = t_(1,0), the element τ of length 0, and t_(0,1). On the generic side, a projective line, they are q and 1 points: the orbit of τ has no counterpart over η.
- *The bound for semi-infinite counts.* For GL₃, λ = (1,0,−1) and the weight 0 on the Grassmannian over F₂, the number of points of the intersection of S₀ with the open cell is 5; with its closure, which also contains the base point, it is 6. The number 5 is not the power q^⟨ρ,λ⟩ = 4, so intersections of semi-infinite orbits with cells are not affine spaces in general.

*Source:* [AGLR](#source-aglr), Theorem 5.2 and Lemma 5.3; [ALWY](#source-alwy), Lemma 2.12.

*Needs:* R3–R5; §1.6; GeometricSatakeAndFusion §§0.30, 0.32, 1.3; SheafTheoreticSmithTheory §3.0; ReductiveGroupsPartII §§RG2.1.4, RG2.3.1–RG2.3.2, RG2.4.2–RG2.4.4; VStackSheavesAndLisseCategories §VS1.4.

### 2.4 Constant terms detect sheaves

For A on Hk_𝓘 or on a fibre, pulled back to Gr_𝓘, let CT_B(A) = q_!p^∗A be the hyperbolic localization for a regular B-dominant cocharacter. It depends only on B. By Braden's theorem CT_(B⁻)(A) is also the pushforward q_∗p^!A along the semi-infinite orbits of U. So over s

CT_B(A)_w = RΓ_c(S_w, A) and CT_(B⁻)(A)_w = RΓ_c(S⁻_w, A) = RΓ(S_w, p^!A).

**Theorem.** *Let K be a bounded object of D(Hk_𝒢,s) for a parahoric 𝒢. If CT_(B′)(K) = 0 for every Borel subgroup B′ ⊃ S, then K = 0. The same holds for finite products of groups.*

For split G, hyperspecial level and one fixed Borel subgroup this is GeometricSatakeAndFusion §1.7. At Iwahori level a cell C_w need not lie in the orbit LU·w for a fixed B, so here the theorem uses all Borel subgroups, and in the proof the Borel subgroup follows the cell. After the invertible objects of Layer 3 are available, one fixed Borel subgroup is enough at Iwahori level; this is shown in 4.1.

*Proof.* Suppose K ≠ 0 and let C_w be a cell of maximal dimension on which K is nonzero. Then C_w is open in the support of K. Take B′ from 2.3(4), so that the support meets LU′·w in C_w. The restriction of K to C_w is constant with value the stalk K_w, because K is equivariant and C_w is a quotient of L⁺𝓘 by a connected group. So CT_(B′)(K)_w = RΓ_c(C_w, K_w) = K_w[−2ℓ(w)](−ℓ(w)), which is not zero. For general 𝒢 use the cells of Fl_𝒢, which are again orbits of L⁺𝓘 with the same description. For a product of groups, take products of cells and Borel subgroups. ∎

**Checks.**

- *A projective line.* Let K be the constant sheaf on the closure of C_s for SL₂. If C_s ⊂ LU·s, the values of CT_B are Λ[−2](−1) at s and Λ at e. For the opposite Borel subgroup the two values are exchanged.
- *Equivariance is needed.* Let K be an Artin–Schreier sheaf on C_s, extended by zero. It is not equivariant. If C_s ⊂ LU·s, then CT_B(K) = 0, although K ≠ 0.
- For a torus T the functor CT is the identity on sheaves on the discrete set X.

*Needs:* R4; §2.3; VStackSheavesAndLisseCategories §VS1.4; GeometricSatakeAndFusion §§1.6–1.7.

### 2.5 Hecke sheaves extend over the special point

**Theorem.** *Let 𝒢 be a parahoric group scheme.*

1. *A bounded object A of D(Hk_𝒢) is ULA over Spd 𝒪_C if and only if CT_(B′)(A) is ULA for every Borel subgroup B′ ⊃ S.*
2. *Restriction to η is an equivalence between bounded ULA objects on Hk_𝒢 over Spd 𝒪_C and bounded ULA objects on Hk_𝒢 over η. The inverse is Rj_∗.*
3. *Nearby cycles give a functor Ψ = i^∗Rj_∗ from bounded ULA objects over η to D_cons(Hk_𝒢,s). It commutes with convolution, with pushforward along Fl → Fl_𝒢, and with constant terms: CT_(B′)(Ψ(A))_w is the sum of CT_(B′)(A)_λ over all λ ∈ X_∗(T) that specialize to w. In particular it is 0 for w ∉ X.*

For split G and hyperspecial level (1) is GeometricSatakeAndFusion §1.9 with one Borel subgroup, and the equivalence in (2) is §1.10 there. For parahoric 𝒢 the generic group and the special fibre have different cells, and 2.4 needs all Borel subgroups. So the proof of (1) uses pairs of Borel subgroups, and (2) has the pushforward from η as its inverse, not a comparison of cells.

*Proof.* (1) A is ULA if and only if the canonical map from 𝔻(A) ⊠ A to Hom(p₁^∗A, p₂^!A) on the product over the base is an isomorphism, where 𝔻 is relative duality. Constant terms for the group 𝒢 × 𝒢 commute with both sides. For the pair (B′⁻, B′) they turn the map for A into the map for CT_(B′)(A). So if A is ULA, CT_(B′)(A) is ULA. Conversely, let all constant terms of A be ULA. For a pair (B₁⁻, B₂) of Borel subgroups the map becomes 𝔻(CT_(B₁)(A)) ⊠ CT_(B₂)(A) → Hom(p₁^∗CT_(B₁)(A), p₂^!CT_(B₂)(A)). It is an isomorphism, because CT_(B₁)(A) is ULA and the second factor in this criterion is arbitrary. So the cone of the map for A has zero constant terms for all pairs of Borel subgroups, on every geometric fibre of the base. By 2.4 over s, and by the conservativity of constant terms on the Grassmannian over η, the cone is zero.

(2) The functor is fully faithful by 1.3. Let A be ULA over η and put Ã = Rj_∗A. Constant terms commute with Rj_∗ by 1.4(3), so CT_(B′)(Ã) is the pushforward of CT_(B′)(A). By 2.3(2) the fixed points over 𝒪_C are the images of sections Spd 𝒪_C, one for each λ ∈ X_∗(T), and isolated points over s. On the section of λ, CT_(B′)(A) is a constant perfect complex over η, and by 1.2 its pushforward to this section is the constant perfect complex. The disjoint union of the sections maps to the fixed points by a finite map, and proper pushforward preserves ULA sheaves. On an isolated point the pushforward is 0. So CT_(B′)(Ã) is ULA, and by (1) Ã is ULA.

(3) The convolution of ULA objects is ULA, by 1.6(4). So Ψ commutes with convolution by the uniqueness in (2). The other statements are 1.4(2) and the computation in (2): several sections λ meet over s in the image of λ in X. ∎

**Checks.**

- *G = GL₂ and A = Λ on the projective line.* The generic constant terms are Λ at (1,0) and at (0,1), up to shift. The special fibre has three fixed points. The value at τ is 0, as in the third check of 1.5.
- *G = T.* Hk is the product of X_∗(T) with a classifying stack, and Ψ adds the values at all λ with the same image in X. For a norm-one torus of a ramified quadratic extension, X_∗(T) = Z with inertia acting by −1, X = Z/2, and Ψ adds all values at even λ and all values at odd λ.
- The constant sheaf on the family 1.5 is not ULA over 𝒪_C: its restriction to s is the constant sheaf, and this is not Ψ(Λ).

*Source:* [AGLR](#source-aglr), Propositions 6.12 and 6.13 and Corollary 6.14.

*Needs:* §§1.2–1.4, 1.6, 2.3–2.4; GeometricSatakeAndFusion §§1.7–1.10, 2.7; VStackSheavesAndLisseCategories §§VS1.1–VS1.2.

### 2.6 Hecke sheaves over the special point are algebraic

**Theorem.** *Every object of D_cons(Hk_𝒢,s), pulled back to the affine flag variety, comes from a bounded complex of étale sheaves on a perfect projective scheme over k, with finite-dimensional stalks. Its cohomology sheaves are constant on the cells. This holds in particular for Ψ(A) with A bounded and ULA over η.*

*Proof.* Let Y be a finite closed union of cells. There is a fully faithful functor from étale sheaves on the perfect scheme Y to étale sheaves on its v-sheaf. It commutes with j_! for locally closed unions of cells. On one cell C_w, an equivariant sheaf comes from the quotient of a point by the stabilizer of ẇ in L⁺𝓘. The stabilizer is an extension of a connected torus by a prounipotent group, so each cohomology sheaf is constant. The stalk is perfect, so the restriction to C_w is a bounded complex of constant sheaves of finite rank. By induction on the number of cells, F is an extension of objects j_(w!)j_w^∗F, and the class of the extension comes from the scheme because the functor is fully faithful. ∎

The proof does not use connectedness of tubes or normality of a local model. This is important for GeometricSatakeAndFusionPartII, which derives such properties from nearby cycles.

**Checks.**

- For w = e the theorem says that a complex on the classifying stack of L⁺𝓘 with perfect stalk has constant cohomology sheaves. The complex itself need not be constant: the pushforward of Λ along the map from a point to [∗/T_k] has the stalk RΓ(T_k, Λ) and is a nontrivial iterated extension.
- For a subgroup with disconnected stabilizers the last claim fails: on the classifying stack of a finite group of order prime to ℓ, a nontrivial character gives a nonconstant sheaf of rank one.

*Needs:* §2.5; GeometricSatakeAndFusion §§0.28, 1.6; AdicCoefficientsAndComparisons §L3 (`L3/full-faithfulness-27-2`, `L3/rf-shriek-comparison-27-4`); EtaleDualityAndPerverseSheaves §2.1.

### 2.7 What the common argument uses

Layers 3 to 5, 7 and 8 do not use the ring 𝒪_C again. They use a family over a base with a generic part η and a special point s, and eight properties. This section lists them. Layer 9 proves the same list for a family over a curve, so the later theorems hold there with the same proofs.

**Objects.** A base S̄ with a closed point s and open complement η; spaces of chains G̃r_r with maps m to Gr_r over S̄^r, for a parahoric group 𝒢 at s; sheaf theories with Λ-coefficients on these spaces and on their quotients by the positive loop groups; the functor Ψ = i^∗Rj_∗. For the local family S̄ is Spd 𝒪_C.

**Theorem.** *The local family has the following properties.*

- *P1, extension. Λ → Rj_∗Λ is an isomorphism, also after a product with other legs. ULA sheaves are equal to Rj_∗ of their restriction to the generic part. Bounded ULA sheaves on Hk_η extend to ULA sheaves on Hk.*
- *P2, operations. Ψ commutes with proper pushforward and smooth pullback. Exterior products, twisted products along chains, and pushforwards of ULA sheaves along m are ULA. For 𝓘 ⊂ 𝒢 the map Gr_𝓘 → Gr_𝒢 is proper on bounded parts, and it is an isomorphism over η.*
- *P3, chains. The space G̃r_r is, étale-locally, a product of spaces with one step. Over disjoint legs it is the product of the spaces for the separate legs. The locus η is disjoint from the leg s.*
- *P4, constant terms. For every Borel subgroup B′ ⊃ S the functor CT_(B′) has the two descriptions of 1.4, and it commutes with i^∗ and with Rj_∗. The fixed points are sections λ ∈ X_∗(T), which meet s in the class of λ in X, and isolated points over s for the elements of W̃ outside X. On Gr_(𝓘,2) with legs (c, s) the fixed sections are the pairs (λ, w), with the value t_λ·w at c = s. Braden's hypothesis and the highest translations are as in 2.3(6) and 2.3(7).*
- *P5, Satake and fusion. Over η there is the symmetric monoidal Satake equivalence, and constant terms correspond to restriction to T̂. Let Γ₀ be the closed subset of η² on which the two legs define the same divisor; for the local family it is η ×_(Spd Ĕ) η. There is an open set U ⊂ η² that contains Γ₀, and on U the two legs are disjoint outside Γ₀. The set U∖Γ₀ is dense in U. Over U the two orders of two Satake sheaves are isomorphic. The isomorphism is the exchange of factors over Γ₀ and the sign ε times the identity over U∖Γ₀. A morphism between such sheaves over U is determined by its restriction to U∖Γ₀.*
- *P6, symmetry. A profinite group acts on η and on Ψ, trivially on s. It acts continuously. If G is split over Ĕ, it acts trivially on the constant terms of Satake sheaves of representations. It has a pro-ℓ quotient Z_ℓ(1), and the kernel has order prime to ℓ.*
- *P7, special fibre. The fibre over s has the cells of R4, the products of cells of 2.2, the semi-infinite orbits of 2.3, and sheaves with the properties of 2.4 and 2.6.*
- *P8, the unipotent quotient. The space Gr_u of 7.3 is a T-torsor over Gr_𝓘. For u ∈ W let α_u be the action of G_m on Gr_u in 7.3, and let CT^u be its constant term. The fixed points of α_u are the lifts of the w with w̄ = u and, for u = 1, the sections λ with their coordinate in T. The functor CT^u commutes with i^∗ and with Rj_∗. On a section λ the sheaf Rj_∗𝓛_χ(y) is the one of 7.1. The sheaf Rj_∗(Sat(V) ⊠ 𝓛_χ(y)) is ULA.*

*Proof.* P1 is 1.2, 1.3 and 2.5(2). P2 is 1.4 and 1.6(4). P3 is R2 and 1.6. The map in P2 is proper by 1.6(3), and over η both spaces are Gr_G. P4 is 1.4(3), 1.6(2) and 2.3. The value of the section (λ, w) follows from 1.6: a chain of two modifications at the same leg s is a point of Fl ×̃ Fl, and m multiplies. P6 is 1.4(5) with the tame quotient of inertia. For G split over Ĕ the group T is split there, so the sections λ are defined over Spd Ĕ and I_E acts trivially on them. P7 is the content of R4, 2.2 to 2.4 and 2.6. P8 is proved in 7.1 and in 7.3, in the paragraphs on constant terms on Gr_u and in the first part of (1). These paragraphs use only P1 to P4, P7 and 2.5. For P5, two geometric points of Spd Ĕ define the same divisor exactly if they are equal in Spd Ĕ. So Γ₀ is η ×_(Spd Ĕ) η. It is the union of the graphs of the elements of I_E, and it is not the diagonal alone. The complement U∖Γ₀ is dense, because after pullback along a geometric point of the first factor Γ₀ is a profinite set in the smooth curve η, and such a set has empty interior. Take the open set U = {q^(−1/2) < r < q^(1/2)} with r = log|ϖ^♭_(c′)|/log|ϖ^♭_c|. The proof of 5.2(3) explains how the fusion theorem over the curve gives the statement on U. ∎

**Which part uses which property.** Layer 3 and 4.1 to 4.4 use only P7 and constant terms over s. 5.1 uses P1 to P3 and P5, and its part (2) uses the group action of P6. 5.2 uses P1, P2, P3 and P5, and its part (4) uses the group action of P6. 5.3 and 5.4 add P4 and Layer 4. 5.5 adds P6. Layer 7 adds P8. 5.6 and Layer 8 are formal consequences of 4.2, 4.3, 5.2, 5.3 and 5.5. Layer 6 needs in addition a Frobenius on the whole family.

**Checks.**

- *A torus.* For G = T all properties reduce to P1 for the constant sheaf on sections, and to the statement in P4 that the sections λ and λ′ meet at s exactly if they have the same class in X.
- *The collision locus is larger than the diagonal.* For the local family and γ ∈ I_E the legs c and γ(c) define the same untilt over Ĕ, so the graph of γ lies in Γ₀. For a curve over k the same holds with the Galois group of the generic point (9.1).
- *Why U is needed.* For the local family the leg c′ can be a Frobenius translate of c. This also is a collision on the curve. Over a curve over k there is no such translate, and one can take U = η² (9.1).
- *Why P6 needs a split group.* Let T be the norm-one torus of a ramified quadratic extension. Inertia exchanges the sections λ and −λ. For the representation with the weights λ and −λ it acts on the constant terms by an exchange of two lines, which is not unipotent for ℓ ≠ 2.
- *A family without P1.* Take Spec Z_p in place of S̄. Then R¹j_∗F_ℓ ≠ 0, and an object over s is not determined by the generic fibre.

*Needs:* R1–R5; §§1.2–1.6, 2.2–2.6; GeometricSatakeAndFusion §§3.1, 3.4, 3.7, 4.14, 4.16.

## Layer 3: standard and costandard objects

From here on, Layers 3 to 5, 7 and 8 use only the properties of 2.7. The text is written for the local family over Spd 𝒪_C. By 9.4 it applies to a curve as well.

### 3.1 The two extensions from a cell

**Objects.** For w ∈ W̃ let j_w be the inclusion of C_w. Put Δ_w = j_(w!)Λ[ℓ(w)](ℓ(w)/2) and ∇_w = Rj_(w∗)Λ[ℓ(w)](ℓ(w)/2). They are objects of D_cons(Hk_s).

**Theorem.**

1. *Δ_w and ∇_w are perverse.*
2. *If ℓ(wv) = ℓ(w) + ℓ(v), there are canonical isomorphisms Δ_w ⋆ Δ_v ≅ Δ_(wv) and ∇_w ⋆ ∇_v ≅ ∇_(wv). They are associative for three factors whose lengths add.*
3. *An object F of D_cons(Hk_s) has perverse degrees ≤ 0 if and only if it is an iterated extension of objects Δ_w ⊗ M with M in degrees ≤ 0, where M is a complex on [∗/L⁺𝓘] with perfect stalk. It has perverse degrees ≥ 0 if and only if it is an iterated extension of objects ∇_w ⊗ M with M in degrees ≥ 0.*

*Proof.* (1) The inclusion j_w is affine, since C_w is affine and Fl is separated. So j_(w!) and Rj_(w∗) are exact for the perverse t-structure. (2) By 2.2(2), m restricts to an isomorphism C_w ×̃ C_v ≅ C_(wv). The twisted product of two !-extensions is the !-extension, and m is proper, so Δ_w ⋆ Δ_v = j_(wv!)Λ with the added shift. The twisted product of two ∗-extensions is the ∗-extension, because LG → Fl is a locally trivial fibration and pushforward commutes with exterior products of ULA objects over a point. Associativity holds on the open cell, where all maps are the identity of Λ. (3) is the filtration of F by its restrictions, or by its corestrictions, to the cells, and the gluing of t-structures along a recollement (EtaleDualityAndPerverseSheaves §2.2). ∎

GeometricSatakeAndFusion §1.14 writes Δ_μ and ∇_μ for the perverse cohomology in degree 0 of the extensions from an orbit of L⁺G, without half twist. Here the orbits are those of L⁺𝓘, the extensions themselves are perverse, and the half twist is included.

**Checks.**

- The trace function of Δ_w is (−1)^ℓ(w)·T̃_w, and that of ∇_w is (−1)^ℓ(w)·(T̃_(w⁻¹))⁻¹.
- If ℓ(wv) < ℓ(w) + ℓ(v), then (2) fails: Δ_s ⋆ Δ_s has the stalk Λ(1)[1] ⊕ Λ on C_s and the stalk Λ at e. It is not perverse, and it is not Δ_e. On functions, T̃_s² = 1 + (q^(1/2) − q^(−1/2))T̃_s.

*Source:* [BBDG](#source-bbdg) for perverse sheaves and affine maps; [Ach21](#source-ach21) for a textbook account.

*Needs:* §§2.2, 2.6; EtaleDualityAndPerverseSheaves §§2.2, 2.7; GeometricSatakeAndFusion §2.5.

### 3.2 One computation on a projective line

**Theorem.** *For a simple reflection s there are canonical isomorphisms Δ_s ⋆ ∇_s ≅ Δ_e ≅ ∇_s ⋆ Δ_s. For every w ∈ W̃ there are canonical isomorphisms Δ_w ⋆ ∇_(w⁻¹) ≅ Δ_e ≅ ∇_(w⁻¹) ⋆ Δ_w. So Δ_w and ∇_w are invertible for convolution.*

*Proof.* Let P be the closure of C_s, a projective line, and let e be its base point. The convolution Δ_s ⋆ ∇_s lives on P. Its stalk at g ∈ P is the cohomology with compact support of the affine line P∖{e}, with parameter h, and with coefficients the sheaf ∇_s evaluated at h⁻¹g, shifted by 1.

At g = e, the point h⁻¹ stays in the open cell. So the coefficients are constant, and the stalk is RΓ_c(A¹, Λ[2](1)) = Λ.

At g ≠ e, the point h⁻¹g meets the base point exactly for h = g. So the coefficients are Rj_∗Λ[2](1) for the inclusion j of A¹∖{g} in A¹. Its compactly supported cohomology is dual to RΓ(A¹, j_!Λ). This is the cohomology of A¹ relative to a point, which is 0.

So Δ_s ⋆ ∇_s is the skyscraper Λ at e, and the isomorphism is the trace map of A¹. The inversion of LG exchanges the two factors of a convolution, maps C_w to C_(w⁻¹) and preserves Δ and ∇. This gives the other order. If ℓ(τ) = 0, then Δ_τ = ∇_τ is a skyscraper and it is invertible with inverse Δ_(τ⁻¹). For w = s₁⋯s_nτ reduced, use 3.1(2) and cancel the factors from the middle. ∎

This computation is the geometric form of the quadratic relation. In the Hecke algebra, the relation says that T̃_s is invertible. The proof shows why: a line and a line without a point differ by a point.

**Checks.**

- The trace functions multiply to 1: (−T̃_s)·(−T̃_s⁻¹) = 1. The same product for Δ_w and ∇_(w⁻¹) is 1 for all w of small length in GL₂ and GL₃.
- The exchange of the two extensions is essential: Δ_s ⋆ Δ_s ≠ Δ_e by the last check of 3.1.

*Source:* [AB09](#source-ab09), Lemma 8; [ALWY](#source-alwy), Lemma 3.3.

*Needs:* §3.1; DiamondSixOperations §S1.5; EtaleDualityAndPerverseSheaves §2.7.

### 3.3 Exactness and supports

For F in D_cons(Hk_s) let A(F) ⊂ W̃ be the finite set of all x with x ≤ y for some y on whose cell F is nonzero.

**Theorem.**

1. *Convolution with ∇_w, on either side, preserves perverse degrees ≤ 0. Convolution with Δ_w, on either side, preserves perverse degrees ≥ 0.*
2. *Δ_w ⋆ ∇_v and ∇_w ⋆ Δ_v are perverse for all w and v.*
3. *The cells on which Δ_w ⋆ F or ∇_w ⋆ F is nonzero lie in w·A(F), respectively in the set of x ∈ W̃ with x ≤ wa for some a ∈ A(F). The cells on which F ⋆ Δ_w is nonzero lie in A(F)·w.*

*Proof.* (1) The object ∇_w ⋆ F is the pushforward of Λ[ℓ(w)] ⊠̃ F along m: C_w ×̃ Y → Fl, where Y is the support of F. This map is affine by 2.2(3). The twisted product is locally an exterior product, and exterior products are exact for the perverse t-structure (EtaleDualityAndPerverseSheaves §2.8). So it has perverse degrees ≤ 0 if F has. Pushforward along an affine map preserves degrees ≤ 0. The object Δ_w ⋆ F is the !-pushforward along the same map, and this preserves degrees ≥ 0. For the other side use inversion. (2) Combine the two halves of (1): ∇_v is perverse, so Δ_w ⋆ ∇_v has degrees ≥ 0; Δ_w is perverse, so it has degrees ≤ 0. (3) The stalk of Δ_w ⋆ F at a point is computed on the fibre of C_w ×̃ Y, and 2.2(1) gives C_w·C_y ⊂ ⋃_(x ≤ y) C_(wx). The case F ⋆ Δ_w is the second half of 2.2(1). The support of ∇_w ⋆ F lies in the closure of the cells for Δ_w. ∎

**Checks.**

- The bound for Δ_w ⋆ F is finite uniformly in w: the set w·A(F) has the size of A(F) for every w.
- (2) for w = v = s: Δ_s ⋆ ∇_s = Δ_e is perverse, but Δ_s ⋆ Δ_s is not, by 3.1.

*Needs:* §§2.2, 3.1; EtaleDualityAndPerverseSheaves §§2.2, 2.7–2.8.

## Layer 4: Wakimoto objects and the grading functor

### 4.1 The torus acts by invertible objects

**Objects.** For ν ∈ X write ν = a − b with a, b ∈ X⁺ and put J_ν = Δ_(t_(−b)) ⋆ ∇_(t_a).

**Theorem.**

1. *J_ν does not depend on a and b. There are isomorphisms J_ν ⋆ J_μ ≅ J_(ν+μ) that make ν ↦ J_ν a monoidal functor from the discrete group X to invertible objects of D_cons(Hk_s). The groupoid of the objects J_ν and the isomorphisms between them has a unique symmetry for which this functor is symmetric. For λ ∈ X⁺, J_λ = ∇_(t_λ) and J_(−λ) = Δ_(t_(−λ)).*
2. *Every J_ν is perverse.*
3. *For every F in D_cons(Hk_s), w ∈ W̃ and ν ∈ X there is a natural isomorphism*

   CT_(B⁻)(J_ν ⋆ F)_(t_ν·w) ≅ CT_(B⁻)(F)_w[⟨2ρ,ν⟩](⟨ρ,ν⟩).

   *In particular CT_(B⁻)(J_ν) is Λ[⟨2ρ,ν⟩](⟨ρ,ν⟩) at t_ν and 0 elsewhere.*
4. *For every fixed Borel subgroup B′ ⊃ S the functor CT_(B′) detects zero objects of D_cons(Hk_s).*

The objects J_ν are the shadows of the torus T in the Hecke category. Multiplication by λ(ϖ) moves the semi-infinite orbits by a translation, and J_λ is the smallest equivariant sheaf that does the same.

*Proof.* (1) For a, a′ ∈ X⁺ the lengths ⟨2ρ,a⟩ and ⟨2ρ,a′⟩ add. So ∇_(t_a) ⋆ ∇_(t_a′) ≅ ∇_(t_(a+a′)) by 3.1(2). The object Δ_(t_(−b)) is inverse to ∇_(t_b) by 3.2. So a ↦ ∇_(t_a) is a monoidal functor from the monoid X⁺ to invertible objects. It extends uniquely to the group X that X⁺ generates. The objects are perverse with End = Λ in degree 0 and no negative self-extensions, so no higher coherence data occur. Normalize the isomorphisms as follows. Let a ∈ X⁺. The support of J_a is the closure of C_(t_a), and S⁻_(t_a) meets it only in t_a, by 2.3(7). So CT_(B⁻)(J_a) at t_a is the stalk of ∇_(t_a) at t_a, and this stalk has a canonical generator g_a. For a, a′ ∈ X⁺ the isomorphism of 3.1(2) is the identity of Λ on the open cell, so it sends the product of the stalks g_a and g_a′ to g_(a+a′). The isomorphisms J_ν ⋆ J_μ ≅ J_(ν+μ) for ν, μ ∈ X are the unique extension of this monoidal functor from X⁺ to X. By (3), CT_(B⁻)(J_ν) is one-dimensional for every ν ∈ X. For ν ∉ X⁺ fix any generator g_ν of it. With this normalization the two isomorphisms from J_ν ⋆ J_μ to J_(ν+μ), directly and through J_μ ⋆ J_ν, define the exchange J_ν ⋆ J_μ ≅ J_μ ⋆ J_ν, and this is the only possible choice. It is natural for isomorphisms, because Aut(J_ν) = Λ^×. For ν ≠ μ nonzero morphisms J_ν → J_μ can exist, and the theorem does not say that the exchange is natural for them.

(2) is 3.3(2).

(3) It is enough to treat ν = a ∈ X⁺, because then J_(−a) is the inverse. The object ∇_(t_a) ⋆ F is the pushforward of Λ[ℓ(t_a)] ⊠̃ F from C_(t_a) ×̃ Fl. By base change, CT_(B⁻) at t_a·w is the cohomology of the preimage of S_(t_a·w), with coefficients in the !-restriction. Let g·t_a be a point of C_(t_a) with g ∈ L⁺U. Then g·t_a·y lies in LU·t_a·w if and only if y lies in t_a⁻¹·LU·t_a·w = S_w. So the preimage is C_(t_a) × S_w, and the !-restriction of the twisted product is Λ ⊠ F|^!_(S_w). Since C_(t_a) is an affine space, its cohomology is Λ in degree 0. This gives the formula, with ℓ(t_a) = ⟨2ρ,a⟩.

(4) Let F ≠ 0. For λ ∈ X⁺ large and regular, t_λ·x moves the base alcove deep into the dominant chamber for all x in the finite set A(F). For such elements the proof of 2.3(4) applies with B′ = B: C_(t_λx) ⊂ S_(t_λx). By 3.3(3) the object Δ_(t_λ) ⋆ F is supported on these cells, and it is nonzero, because Δ_(t_λ) is invertible. So its constant term for B at a cell of its support is RΓ_c(C_w, constant) ≠ 0. The argument for (3) with compact supports gives CT_B(Δ_(t_λ) ⋆ F)_(t_λ·x) ≅ CT_B(F)_x up to shift. So CT_B(F) ≠ 0. The Borel subgroup B was arbitrary. ∎

**Checks.**

- *Functions.* The trace function of J_ν is (−1)^⟨2ρ,ν⟩·θ_ν, where θ_λ = (T̃_(t_(−λ)))⁻¹ for λ ∈ X⁺ and θ_(λ−μ) = θ_λθ_μ⁻¹.
- *The value of (3).* For GL₂ and GL₃ and small dominant λ, the sum of the function of J_λ along the orbits S⁻_w of LU⁻ is (−1)^⟨2ρ,λ⟩q^(−⟨ρ,λ⟩) at t_λ and 0 elsewhere.
- *The other Borel subgroup.* CT_B(J_λ) is not concentrated in one point. For GL₂ and λ = (1,0), J_λ is the ∗-extension of Λ[1] from C_(t_λ) = A¹, and S_τ meets the closure of this cell in the point τ. So CT_B(J_λ) at τ is the stalk Λ[1] ⊕ Λ(−1)[0], up to twist, although τ ∉ X.
- *G = T.* J_ν is the skyscraper at ν, and (3) is the translation on X.

*Source:* [AB09](#source-ab09), Section 3.2; [ALWY](#source-alwy), Section 3.

*Needs:* §§2.3–2.4, 3.1–3.3.

### 4.2 Wakimoto objects are ordered

Write ν′ ≤ ν for ν, ν′ ∈ X if ν − ν′ is a sum of images of B-positive coroots. Let Wak be the smallest stable subcategory of D_cons(Hk_s) that is closed under direct summands and contains all J_ν ⋆ M, for M a complex on [∗/L⁺𝓘] with perfect stalk, viewed on the cell of e.

**Theorem.**

1. *RHom(J_ν, J_ν′) = 0 unless ν′ ≤ ν. The functor M ↦ J_ν ⋆ M is fully faithful.*
2. *For every F in Wak and every subset Ω ⊂ X that contains with ν all ν′ ≤ ν, there is a unique functorial triangle F_Ω → F → F^Ω, where F_Ω is built from J_ν with ν ∈ Ω and F^Ω from J_ν with ν ∉ Ω. The functors F ↦ F_Ω are exact.*
3. *Put Grad_ν(F) = CT_(B⁻)(F)_(t_ν)[−⟨2ρ,ν⟩](−⟨ρ,ν⟩). Then Grad_ν(F) is the complex under M_ν, where J_ν ⋆ M_ν is the piece of F of weight ν. The functor Grad = ⊕ Grad_ν is exact and detects zero objects of Wak.*

*Proof.* (1) Choose c ∈ X⁺ such that a = ν + c and a′ = ν′ + c are in X⁺. Convolution with J_c is invertible, so RHom(J_ν, J_ν′) = RHom(∇_(t_a), ∇_(t_a′)). By adjunction this is RHom of the stalk of ∇_(t_a) on the cell of t_a′ into Λ. It is zero unless t_a′ ≤ t_a, and for dominant a, a′ this means a′ ≤ a. For a = a′ it is RHom on [∗/L⁺𝓘]. (2) Let Wak_Ω be the smallest stable subcategory of Wak that is closed under direct summands and contains all J_ν ⋆ M with ν ∈ Ω, and let Wak^Ω be the one for ν ∉ Ω. If ν ∈ Ω and ν′ ∉ Ω, then ν′ ≤ ν does not hold. So by the argument of (1) RHom(F′, F″) = 0 for F′ in Wak_Ω and F″ in Wak^Ω. Hence a morphism F₁ → F₂ extends in exactly one way to a morphism between triangles as in (2), and so such triangles are unique and functorial. Consider all F in Wak that have such a triangle. They contain the generators J_ν ⋆ M. They are closed under cones, because the cone of a morphism of triangles is a triangle whose outer terms are in Wak_Ω and Wak^Ω. They are closed under direct summands, because an idempotent of F acts on its triangle and splits there. So they are all of Wak. (3) By 4.1(3), Grad_ν(J_μ ⋆ M) is the stalk of M if ν = μ and 0 otherwise. If F ≠ 0, some M_ν ≠ 0, and its stalk is nonzero. ∎

The direction of the filtration follows from (1): a nontrivial extension has the smaller weight as the subobject and the larger weight as the quotient.

**Checks.**

- *GL₂.* RHom(J_(1,0), J_(0,1)) ≠ 0 and RHom(J_(0,1), J_(1,0)) = 0. The first group contains the class of the extension in 5.7.
- A skyscraper Δ_e ⊗ Λ lies in Wak with weight 0. The object Δ_s for a finite simple reflection s of SL₂ does not lie in Wak: its constant term at s does not vanish, and s ∉ X.

*Needs:* §§2.6, 4.1.

### 4.3 The exact category of filtered objects and its grading

Let P(Wak) be the full subcategory of all F in Wak with Grad(F) in degree 0.

**Theorem.**

1. *Every F in P(Wak) is perverse. It has a functorial finite filtration by perverse subobjects F_Ω whose piece of weight ν is J_ν ⊗ Grad_ν(F).*
2. *P(Wak) is closed under convolution and extensions. Convolution with an object of P(Wak) is exact on P(Wak).*
3. *Grad has a monoidal structure on P(Wak), with values in X-graded finite-dimensional vector spaces: Grad_κ(F ⋆ F′) = ⊕_(ν+μ=κ) Grad_ν(F) ⊗ Grad_μ(F′). It is associative. It is the unique structure that is natural in F and F′ and that sends g_ν ⊗ g_μ to g_(ν+μ) under J_ν ⋆ J_μ ≅ J_(ν+μ), for the generators of 4.1(1).*

*Proof.* (1) The complex M_ν of 4.2(3) has its stalk in degree 0. It is a sheaf of finite rank on the classifying stack of a connected group, so it is constant. So the pieces are J_ν ⊗ Grad_ν(F), which are perverse by 4.1(2).

(2) J_ν ⋆ J_μ = J_(ν+μ) is in P(Wak), and convolution is exact in each variable.

(3) The object F ⋆ F′ is filtered by the images of F_Ω ⋆ F′_Ω′. Two different pairs (ν, μ) and (ν′, μ′) with the same sum are not comparable in the product order. So the piece of F ⋆ F′ of weight κ is the direct sum of the objects (J_ν ⊗ Grad_ν F) ⋆ (J_μ ⊗ Grad_μ F′). For uniqueness, a natural structure is compatible with F_Ω → F and F_Ω → J_ν ⊗ Grad_ν(F). Take Ω = {ν′ ≤ ν}. Both maps induce isomorphisms on Grad_ν. So the structure is determined by its value on the J_ν. The same argument with three factors shows that it is associative, because it is associative on the J_ν by 4.1(1). ∎

**Checks.**

- *Naturality in one factor is not enough.* Let G = GL₂ and F = Z(V) for the standard representation V, with the subobject J_(0,1) and the quotient J_(1,0). For F′ in P(Wak) let u(F′): Grad_(1,0)(F′) → Grad_(0,1)(F′) be the image of the class of the subquotient of F′ with these two weights under a linear form on Ext¹(J_(1,0), J_(0,1)) that is 1 on the class of F. There is no weight between (0,1) and (1,0), so this subquotient exists and is functorial. Then u is natural in F′. It is 0 for F′ = J_μ, and it is an isomorphism for F′ = F. Let a: Grad_(0,1)(F) → Grad_(1,0)(F) be an isomorphism. Let ψ be the structure of (3). Then φ = ψ∘(1 + a ⊗ u) is natural in F′ and equal to ψ at all J_μ, and φ ≠ ψ for F′ = F and κ = (1,1). So in (3) the naturality in both factors is needed.
- *A nonzero map with Grad = 0.* Let F be an extension of J_(1,0) by J_(0,1), and compose F → J_(1,0) with a nonzero map J_(1,0) → J_(0,1) and J_(0,1) → F. Such a map exists for GL₂: it is the middle map in 5.7. So Grad is conservative but not faithful.
- *A square.* For F with weights (1,0) and (0,1), each of multiplicity one, F ⋆ F has the weights (2,0), (1,1), (0,2) with multiplicities 1, 2, 1.
- *Proper maps do not commute with constant terms in general.* Let G_m act on ℙ¹ by scaling, and let K be the constant sheaf on ℙ¹∖{0}, extended by zero. Then RΓ(ℙ¹, K) = RΓ_c(A¹, Λ) has dimension 1. The constant term at 0 is RΓ_c(G_m, Λ), of dimension 2, and the one at ∞ is Λ. The Euler characteristics agree, 1 = 0 + 1, and the dimensions do not.

*Needs:* §§4.1–4.2; EtaleDualityAndPerverseSheaves §2.2.

### 4.4 Commuting with translations forces a filtration

**Theorem.** *Let F be an object of D_cons(Hk_s).*

1. *F lies in Wak if and only if, for all sufficiently dominant regular λ, the object J_(−λ) ⋆ F is nonzero only on cells of t_(−ν) with ν ∈ X⁺.*
2. *If J_(−λ) ⋆ F ≅ F ⋆ J_(−λ) for all λ ∈ X⁺, then F lies in Wak.*

The idea: a large antidominant translation pushes the support far away. From the left it moves the support in one way, from the right in another way, and only translations are moved in the same way.

*Proof.* (1) An object that is nonzero only on cells of t_(−ν), ν ∈ X⁺, is an extension of objects Δ_(t_(−ν)) ⋆ M = J_(−ν) ⋆ M. So J_(−λ) ⋆ F is in Wak, and F is in Wak because J_λ is invertible and preserves Wak. Conversely, if F has weights ν₁, …, ν_r, choose λ such that all λ − ν_i are in X⁺. Then J_(−λ) ⋆ J_(ν_i) = Δ_(t_(ν_i−λ)).

(2) Let w be a cell on which J_(−λ) ⋆ F is nonzero. By 3.3(3) there are a, a′ in the finite set A(F) with w = t_(−λ)·a = a′·t_(−λ). Write a = t_α·u and a′ = t_β·u′ with u, u′ ∈ W and α, β ∈ X. Comparison of the finite parts gives u = u′, and comparison of the translations gives

λ − u(λ) = α − β.

The right side lies in a finite set that does not depend on λ. If u ≠ 1, the left side is unbounded in X ⊗ Q as λ becomes more regular. So for λ large and regular u = 1, and w = t_(α−λ), with λ − α ∈ X⁺. Now (1) applies. ∎

A bound from one side is not enough. The first condition alone allows every a ∈ A(F).

**Checks.**

- *Skyscraper at a simple reflection.* For SL₂ J_(−λ) ⋆ Δ_s is nonzero only on cells of t_(−λ)s and t_(−λ), and Δ_s ⋆ J_(−λ) only on cells of st_(−λ) = t_λs and t_(−λ). For λ ≠ 0 the lengths add in one of the two products, and this product is the standard object of t_(−λ)s or of t_λs. So the two products are not isomorphic.
- *Hecke algebra of SL₂.* An element of H that commutes with θ_(α^∨) is a linear combination of the elements θ_ν. This is the shadow of (2) and is verified by a direct calculation.
- *One dominant direction.* For λ on a wall, u(λ) = λ holds for some u ≠ 1, and the argument gives no information. The word "regular" is needed.

*Source:* [ALWY](#source-alwy), Propositions 3.7 and 3.15 with Remark 3.16, and [AB09](#source-ab09), Proposition 5, which assumes that convolution with F is exact, prove statements of this kind; the two-sided support argument here is self-contained.

*Needs:* §§3.3, 4.1–4.3.

## Layer 5: central sheaves

### 5.1 The central functor

Let Sat be the Satake equivalence over η. It is a symmetric monoidal equivalence from finite-dimensional representations of Ĝ to perverse sheaves on Hk_η that are ULA over η. The commutativity constraint contains the usual sign that makes the total cohomology a functor to vector spaces without sign.

**Construction.** For a representation V of Ĝ put Z_𝒢(V) = Ψ(Sat(V)), an object of D_cons(Hk_𝒢,s). For the Iwahori group write Z(V).

**Theorem.**

1. *Z_𝒢 is exact and monoidal. If π: Fl → Fl_𝒢 is the projection, then π_∗Z(V) ≅ Z_𝒢(V).*
2. *Let V be a representation of the semidirect product of Ĝ with a finite quotient of I_E through which I_E acts on Ĝ. Then I_E acts on Z_𝒢(V), continuously and compatibly with convolution. If G is split over Ĕ, every representation of Ĝ qualifies.*

*Proof.* (1) Use 1.6 with two equal legs. The twisted product of the ULA extensions of Sat(V) and Sat(V′) is ULA, and so is its pushforward to Hk_𝒢 over Spd 𝒪_C. Over η this pushforward is Sat(V ⊗ V′). By 2.5(2) it is the extension of Sat(V ⊗ V′), and its restriction to s is Z_𝒢(V) ⋆ Z_𝒢(V′). The associativity diagram holds over η and therefore over s, because restriction to η is faithful on ULA objects. The projection π extends to a proper map over 𝒪_C that is an isomorphism over η. (2) The Satake sheaf of such a V is defined over Spd Ĕ, and 1.4(5) applies. ∎

**Checks.**

- For G = T, V = λ, Z(λ) is the skyscraper at the image of λ in X, which is J_λ.
- For the trivial representation, Z(1) = Δ_e at Iwahori level. The sheaf of a one-dimensional representation of GL_n with weight (1,…,1) is the skyscraper at the central element of length 0.

*Needs:* §§1.3–1.4, 1.6, 2.5; GeometricSatakeAndFusion §§2.1, 4.14, 4.16, 2.4–2.5.

### 5.2 A sheaf that moves can go around a sheaf at s

**Coefficients.** The existence theorem of this section is stated for more rings than the rest of this layer. Here Λ is a ring killed by an integer prime to p, or an ℓ-torsion-free and ℓ-adically complete ring with ℓ ≠ p, or such a ring with ℓ inverted, or a filtered colimit of these rings.

**Theorem (existence).** *Let 𝒢 be a parahoric group scheme and let Λ be as above. For a bounded ULA object A on Hk_𝒢 over η and a bounded ULA object B on Hk_𝒢 over s there is an isomorphism a_(A,B): Ψ(A) ⋆ B ≅ B ⋆ Ψ(A). It is natural in A and in B.*

**Theorem (coherence).** *Let Λ be a field as in the rest of this layer, and let 𝒢 = 𝓘. For V ∈ Rep(Ĝ) and B in D_cons(Hk_s) let c_(V,B): Z(V) ⋆ B ≅ B ⋆ Z(V) be the isomorphism a_(Sat(V),B), multiplied by −1 on each pair of components on which ⟨2ρ,·⟩ is odd for both factors. It is natural and has the following properties.*

1. *c_(V, B⋆B′) is c_(V,B) followed by c_(V,B′).*
2. *c_(V⊗V′, B) is c_(V′,B) followed by c_(V,B).*
3. *c_(V, Z(V′)) = Z(σ), where σ: V ⊗ V′ ≅ V′ ⊗ V is the exchange of factors.*
4. *c_(V,B) commutes with the action of I_E on Z(V).*

The idea: B is supported at the point s. The sheaf A is supported at a moving point c. As long as c ≠ s, the two modifications happen at different places, and their order is irrelevant. The statement at c = s follows by continuity, and continuity means 1.3.

*Proof.* *The coefficients.* Theorems 2.4 and 2.5 are used here for the rings above. Let Λ be killed by an integer prime to p. The proofs in 2.4 and 2.5 use the field only in one place: K_w ≠ 0 must give RΓ_c(C_w, K_w) ≠ 0. This holds for every Λ, because RΓ_c(C_w, K_w) is a shift and twist of K_w. Over η, the conservativity of constant terms is GeometricSatakeAndFusion §1.7, which holds for these coefficients. For complete Λ the objects and morphisms are limits of those modulo powers of ℓ, and an object that is 0 modulo ℓ is 0. The categories for Λ[1/ℓ] and for a filtered colimit are obtained from these by inversion of ℓ, by direct summands and by filtered colimits of categories, and all functors here are compatible with these steps.

*Existence.* Consider modifications of 𝒢-torsors at two legs over the base Spd 𝒪_C, as in 1.6: a moving leg c and the leg s. There are two spaces of chains. In one, the first step is at c and the second at s; in the other the order is reversed. Both have proper maps to the space Hk₂ of modifications along c ∪ s. Let Ã be the ULA extension of A, by 2.5(2). The two twisted products of Ã and B are ULA over Spd 𝒪_C, and so are their pushforwards P and P′ to Hk₂, by 1.6(4).

Over η the legs are disjoint by R2. By 1.6(2) the space of modifications along c ∪ s is there the product of the space for c and the space for s. Both maps m are isomorphisms, and P and P′ are both A ⊠ B. By 1.3(2) the identity of A ⊠ B extends uniquely to an isomorphism P ≅ P′. Its restriction to s is a_(A,B): Ψ(A) ⋆ B ≅ B ⋆ Ψ(A). It is natural, because the extension is unique.

*Coherence.* Now let A = Sat(V) and 𝒢 = 𝓘. The parity of ⟨2ρ,·⟩ is a homomorphism from the group of connected components of Fl to Z/2. The sign −1 for two odd components is the same sign as in the Satake category. The parity is additive, so the sign is compatible with (1) and (2).

(1) and (2) are equalities of two isomorphisms between ULA objects on the spaces with three legs of 1.6, with legs (c, s, s) and (c, c, s) and all orders of the steps. Over η all objects are exterior products or convolutions of them, and the equalities hold there. By faithfulness they hold over s. (4) holds because I_E acts on the base and on Sat(V), and the identity of Sat(V) ⊠ B over η is equivariant.

(3) It is enough to treat V and V′ whose Satake sheaves live on components of one parity, p(V) and p(V′). Let both legs c and c′ move, over (Spd 𝒪_C)². The pushforwards P and P′ of the two twisted products of Ã_V and Ã_V′, one for each order of the steps, are ULA over this base by 1.6(4). Let O be the open locus of disjoint legs. It contains η × s. Over O the objects P and P′ are both the exterior product, by 1.6(2). Write ε for the sign (−1)^(p(V)p(V′)).

*An isomorphism over η².* The groups S, T and B and the facet of 𝓘 are defined over a finite unramified extension of E, after conjugation. As in 1.6, replace E by this extension. This changes neither Ĕ and C nor the statement (3), and q, Div¹_X and the Weil group are from here to the end of this proof those of the new field. The fusion theorem of the Satake category is a statement over (Div¹_X)², where Div¹_X is the quotient of Spd Ĕ by Frobenius. There two legs also collide if their untilts differ by a power φⁿ of Frobenius. Let Γ_n ⊂ η² be the closed locus where the untilt of c′ over E is the image under φⁿ of the untilt of c. The complement of O in η² is Γ_0. Consider the ratio r(c, c′) = log|ϖ^♭_(c′)|/log|ϖ^♭_c|, a continuous function on η² with values in the positive real numbers. It is qⁿ on Γ_n. So the open set U = {q^(−1/2) < r < q^(1/2)} contains Γ_0 and is disjoint from all other Γ_n. Over U the curve X_S and the space 𝒴_S have the same completion along the two legs. So the spaces of 1.6 over U are pulled back from (Div¹_X)². The sheaf Sat(V) comes from Div¹_X if V extends to a representation of the semidirect product of Ĝ with a finite quotient of the Weil group. Every V is a direct summand of the restriction of an induced representation of this kind. For the induced representations the fusion theorem gives an isomorphism P ≅ P′ over U. Over U∖Γ_0 it is, with the corrected symmetry, ε times the identity of the exterior product, on each pair of components. So it commutes there with the projectors to V and V′, although these are not equivariant for the Weil group.

Restriction from U to U∖Γ_0 is faithful on these sheaves. For a morphism of locally constant sheaves in one degree the vanishing locus is open and closed, and Γ_0 has empty interior in U. For the Satake sheaves apply constant terms, which are exact and conservative on them and have locally constant values in one degree on each component. A morphism that vanishes over U∖Γ_0 has constant terms zero over U, so its image is zero. Hence the isomorphism commutes with the projectors over all of U, and it gives P ≅ P′ over U for V and V′. It is ε times the identity of the exterior product over U∖Γ_0, and over the diagonal of η it is Sat(σ). Over η²∖Γ_0 take ε times the identity of the exterior product. The two isomorphisms agree on the intersection, so they glue over η².

*Extension and restriction.* By 1.3(2) this isomorphism extends uniquely to an isomorphism P ≅ P′ over (Spd 𝒪_C)². Restrict it to the diagonal base Spd 𝒪_C. Over η it is Sat(σ), so over s it is Z(σ). Theorem 1.3 also holds over the open part O of the base, because the statement Rj_∗Λ = Λ is local on the base. So over all of O the isomorphism is ε times the identity of the exterior product. Now restrict it to the base Spd 𝒪_C × s. Over η × s ⊂ O it is ε times the identity, and this is the isomorphism that defines c_(V,Z(V′)). So its value over s is c_(V,Z(V′)). Both restrictions have the same value at the point (s, s). ∎

GeometricSatakeAndFusionPartII §8.6 uses the first theorem for E of characteristic 0 and every parahoric level. The properties (1) to (4) are the input for 5.3, 5.6, 5.7 and Layer 8.

**Checks.**

- *Functions.* For GL₂ and GL₃ and small V, the trace functions of Z(V) commute with all T_s.
- *Moving both sheaves is not possible.* The object Δ_s is not of the form Z(V), and Δ_s ⋆ Δ_(s′) ≇ Δ_(s′) ⋆ Δ_s for two simple reflections that do not commute. The proof uses in an essential way that one of the factors extends to η.
- For G = T all c_(V,B) are the exchange isomorphisms on sheaves on X.

*Source:* [Gai01](#source-gai01), Theorem 1, for the idea; [AGLR](#source-aglr), Proposition 6.17, for the version over 𝒪_C.

*Needs:* R2; §§1.3, 1.6, 2.4–2.5, 5.1; GeometricSatakeAndFusion §§0.5, 1.7, 2.7, 3.1, 3.4, 3.7; AdicCoefficientsAndComparisons §L0.

### 5.3 The Wakimoto filtration of a central sheaf

**Theorem.** *Let V be a finite-dimensional representation of Ĝ. Then Z(V) lies in P(Wak). It is perverse, and it has a unique filtration by subobjects Z(V)_Ω, functorial in V, whose piece of weight ν is J_ν ⊗ V(ν) for ν ∈ X. There is an isomorphism of monoidal functors between Grad ∘ Z and the restriction of representations from Ĝ to T̂^(I_E). The same holds for every Borel subgroup that contains S, with the Wakimoto objects of that Borel subgroup.*

*If V has a unique highest weight μ, then dim V(ν) = dim V(μ) for every ν in the W-orbit of the image of μ in X. For V irreducible this multiplicity is 1.*

*For μ ∈ X the isomorphism c_(V,J_μ): Z(V) ⋆ J_μ ≅ J_μ ⋆ Z(V) of 5.2 induces on Grad the exchange V(ν) ⊗ Grad_μ(J_μ) → Grad_μ(J_μ) ⊗ V(ν), v ⊗ g ↦ g ⊗ v, without a sign.*

*Proof.* By 5.2, Z(V) commutes with J_(−λ) for all λ. So it lies in Wak by 4.4(2). By 2.5(3), CT_(B⁻)(Z(V)) at t_ν is the sum of CT_(B⁻)(Sat(V)) at λ over all λ with image ν. On the Grassmannian, CT_(B⁻)(Sat(V))_λ is V(λ) in degree −⟨2ρ,λ⟩, with twist ⟨ρ,λ⟩. This is the constant term for the torus in GeometricSatakeAndFusion §3.7, the weight grading of §4.11 there, and the pinned identification of §4.14 there. The number ⟨2ρ,λ⟩ depends only on the image of λ in X, because 2ρ is invariant under inertia. So Grad_ν(Z(V)) is V(ν) in degree 0. By 4.3 the object Z(V) is in P(Wak), and the filtration follows.

It remains to compare the monoidal structures and to compute the exchange. The proof has four steps. Step A uses naturality in both variables, and step B is the only geometric step.

*Notation.* Put ω(V) = Grad(Z(V)). It is a monoidal functor from Rep(Ĝ) to X-graded vector spaces, by 5.1(1) and 4.3(3). For F, F′ in P(Wak) write x·y ∈ Grad(F ⋆ F′) for the image of x ⊗ y under 4.3(3). This product is associative, and it is natural for all morphisms in P(Wak). For μ ∈ X let g_μ be the generator of Grad_μ(J_μ) of 4.1(1). There is a unique linear automorphism γ_(V,μ) of ω(V) such that

Grad(c_(V,J_μ))(v·g_μ) = g_μ·γ_(V,μ)(v) for all v ∈ ω(V).

It preserves the grading, and it is natural in V. By 5.2(1), by naturality of c in the second variable and by associativity, γ_(V,μ+μ′) is the composite of γ_(V,μ) and γ_(V,μ′). We must show γ_(V,μ) = 1 for all V and μ.

*Step A: Grad of the exchange is diagonal.* Let V and V′ be representations and let c = c_(V,Z(V′)). Define an automorphism T of ω(V) ⊗ ω(V′) by the rule that Grad(c)(v·v′) is the image of T(v ⊗ v′) under the map x ⊗ y ↦ y·x. Let v have weight ν and let v′ have weight μ. The isomorphism c is natural in the second variable for the maps Z(V′)_Ω → Z(V′) and Z(V′)_Ω → J_μ ⊗ ω(V′)_μ, where Ω = {μ′ ≤ μ}. So

T(v ⊗ v′) = γ_(V,μ)(v) ⊗ v′ + terms of weights (ν′, μ′) with μ′ < μ and ν′ = ν + μ − μ′ > ν.

So T is triangular for the order of the second weight, and its diagonal part is invertible. Hence T⁻¹(v ⊗ v′) is γ_(V,μ)⁻¹(v) ⊗ v′ plus terms with ν′ > ν.

By 5.2(3), c = Z(σ) for the exchange σ: V ⊗ V′ ≅ V′ ⊗ V, and c_(V′,Z(V)) = Z(σ′) for the exchange σ′ in the other direction. The category Rep(Ĝ) is symmetric, so σ′σ = 1, and c⁻¹ = c_(V′,Z(V)). Now use the naturality of c_(V′,B) in B for the filtration of B = Z(V). It shows that T⁻¹(v ⊗ v′) is v ⊗ γ_(V′,ν)(v′) plus terms with ν′ < ν. A weight ν′ cannot satisfy ν′ > ν and ν′ < ν. So both sums of further terms are 0, and we get

T(v ⊗ v′) = γ_(V,μ)(v) ⊗ v′ and γ_(V,μ)(v) ⊗ γ_(V′,ν)(v′) = v ⊗ v′.   (∗)

*Step B: highest weights.* Let λ ∈ X_∗(T) be dominant for B, and let λ̄ be its image in X. It lies in X⁺, because a relative root is the restriction of absolute roots, and its value on λ̄ is the mean of their values on λ. Let V_λ be the induced module of Ĝ with highest weight λ. It exists over every field Λ. Its weights are ≤ λ, and λ has multiplicity one. The other weights λ′ satisfy ⟨2ρ,λ′⟩ < ⟨2ρ,λ⟩, and ⟨2ρ,·⟩ factors through X. So ω(V_λ)_λ̄ is a line. We show that

γ_(V_λ,μ) is the identity on this line, for every μ ∈ X.

By the multiplicativity of γ it is enough to treat μ ∈ X⁺. Put κ = λ̄ + μ. Then ℓ(t_λ̄) = ⟨2ρ,λ⟩ and ℓ(t_κ) = ℓ(t_λ̄) + ℓ(t_μ).

*The support of Z(V_λ).* Its cells have length at most ℓ(t_λ̄). To see this, let C_w be a cell that is open in the support. By 2.3(4) and the computation in 2.4 there is a Borel subgroup B′ ⊃ S with CT_(B′)(Z(V_λ))_w ≠ 0. By 2.5(3), w = t_ν for the image ν of a weight λ′ of V_λ. Some u ∈ W makes uν dominant. The element u has a representative in the absolute Weyl group that commutes with I_E, so uν is the image of a weight of V_λ. Hence ℓ(t_ν) = ℓ(t_(uν)) = ⟨2ρ,uν⟩ ≤ ⟨2ρ,λ⟩.

*One section carries the constant term.* Consider the modifications at two legs, a moving leg c in Spd 𝒪_C and the leg s, as in the proof of 5.2. Let P be the pushforward of Ã ⊠̃ J_μ from the chains whose first step is at c, for the ULA extension Ã of Sat(V_λ), and let P′ be the pushforward of J_μ ⊠̃ Ã from the chains whose first step is at s. The pair (λ, t_μ) is a fixed section of Gr_(𝓘,2) over Spd 𝒪_C with value t_κ at s, by 2.7, P4. Let X⁻_κ be the union of the repellers of all fixed sections with value t_κ at s. We claim that X⁻_κ meets the supports of P and P′ only in the section (λ, t_μ), and that over this section there is only one chain in the support of Ã ⊠̃ J_μ, and only one in the support of J_μ ⊠̃ Ã.

- *Over η.* The space is Gr_G × Fl by 1.6(2), and there is one chain over each point. The support lies in Gr_≤λ × Y, where Y is the closure of C_(t_μ). The limit of a point of the support is a fixed section (λ′, w) in the support, so λ′ ≤ λ and ℓ(w) ≤ ℓ(t_μ). If its value at s is t_κ, then w = t_ν with ν = κ − λ̄′. Hence ⟨2ρ,ν⟩ ≤ ℓ(t_ν) ≤ ⟨2ρ,μ⟩, and so ⟨2ρ,λ′⟩ ≥ ⟨2ρ,λ⟩. This forces λ′ = λ and w = t_μ. By 2.3(7) the repeller of λ meets Gr_≤λ only in λ, and S⁻_(t_μ) meets Y only in t_μ.
- *At s.* By 2.2(1) the cells in the supports of P and P′ have length at most ℓ(t_λ̄) + ℓ(t_μ) = ℓ(t_κ). So if C_(t_κ) occurs, it is open in the support, and by 2.3(7) the orbit S⁻_(t_κ) meets the support at most in t_κ. Let a chain in the support of Ã ⊠̃ J_μ over t_κ have its steps in C_v and C_w, with ℓ(v) ≤ ℓ(t_λ̄) and w ≤ t_μ. By 2.2(1), t_κ = v·w′ with w′ ≤ w. The lengths give ℓ(v) = ℓ(t_λ̄) and w′ = w = t_μ, so v = t_λ̄. By 2.2(2) there is exactly one such chain, namely (t_λ̄, t_μ). For J_μ ⊠̃ Ã use the other half of 2.2(1). The only chain is (t_μ, t_λ̄).

For both orders these chains form a section over Spd 𝒪_C. By proper base change, the constant term of P along the fixed sections with value t_κ is therefore the restriction of Ã ⊠̃ J_μ to the section of chains, and the same holds for P′. Along the section all torsors of the chain are induced from torsors under the connected Néron model 𝒯 of T. A trivialization of the torsor after the first step identifies the restriction of the twisted product with a tensor product. It does not matter which trivialization is used, because the positive loop group of 𝒯 is connected, fixes the section, and so acts trivially on a restriction of rank one. Write A for the restriction of Ã to the section λ, and M for the stalk of J_μ at t_μ. Then the two constant terms are A ⊗ M and M ⊗ A. The same argument for μ = 0 shows that A is the constant term of Ã along the fixed sections with value t_λ̄. So A is a constant sheaf of rank one in degree −⟨2ρ,λ⟩ over Spd 𝒪_C, by 2.5(3) and 1.2. The stalk M has rank one in degree −⟨2ρ,μ⟩.

*The sign.* The isomorphism P ≅ P′ of 5.2 is ε times the identity of Sat(V_λ) ⊠ J_μ over η, with ε = (−1)^(⟨2ρ,λ⟩⟨2ρ,μ⟩). On constant terms the identity becomes the exchange A ⊗ M ≅ M ⊗ A of complexes. On elements this is a ⊗ m ↦ ε·(m ⊗ a), by the sign rule for the two degrees. The two signs cancel. So over η the isomorphism is a ⊗ m ↦ m ⊗ a. Both sides are constant over Spd 𝒪_C, so the same formula holds at s, by 1.2.

*Comparison with the product of 4.3(3).* At s the two constant terms are Grad_κ(Z(V_λ) ⋆ J_μ) and Grad_κ(J_μ ⋆ Z(V_λ)), up to shift and twist. We have identified them with the product of the stalk of Z(V_λ) at t_λ̄ and M, in the two orders. This identification is natural for objects F with a support of cells of length ≤ ℓ(t_λ̄) in place of Z(V_λ), because only these lengths were used at s. Apply this to the quotient map Z(V_λ) → J_λ̄ ⊗ ω(V_λ)_λ̄ of 4.3(1). It exists because λ̄ is a maximal weight, and it is an isomorphism on Grad_λ̄. For J_λ̄ the identification sends the product of the stalks g_λ̄ and g_μ to g_(λ̄+μ), by 4.1(1), and this is the product g_λ̄·g_μ. So on v ∈ ω(V_λ)_λ̄ the identification is v ⊗ g_μ ↦ v·g_μ, and in the other order it is g_μ ⊗ v ↦ g_μ·v. Hence Grad(c_(V_λ,J_μ))(v·g_μ) = g_μ·v, which is the claim of step B.

*Step C: all weights.* Let V be any representation, let v ∈ ω(V)_ν, and let λ be dominant. Use (∗) for V′ = V_λ and a nonzero v′ ∈ ω(V_λ)_λ̄. By step B, γ_(V_λ,ν)(v′) = v′. So γ_(V,λ̄)(v) = v. The dominant λ generate the group X_∗(T), so their images generate X. By the multiplicativity of γ, γ_(V,μ) = 1 for all μ ∈ X. This is the last statement of the theorem. By (∗) it also gives T = 1 for all V and V′, that is, Grad(Z(σ))(v·v′) = v′·v. So ω is a symmetric monoidal functor.

*Step D: Tannaka duality.* The functor ω is Λ-linear. It is exact, because a short exact sequence of representations gives a triangle in Wak, Grad is exact by 4.2(3), and all terms are in P(Wak). So ω, with the grading forgotten, is a fibre functor of Rep(Ĝ) over Λ, also if Λ has characteristic ℓ. Let D(X) be the diagonalizable group scheme with character group X. It is T̂^(I_E), as a group scheme. It can be disconnected, and in characteristic ℓ it can be nonreduced.

First work over an algebraic closure Λ̄. Two fibre functors of Rep(Ĝ) over Λ̄ are isomorphic, because the scheme of their isomorphisms is a nonempty scheme of finite type (TannakianCategories §2.3). So ω is isomorphic to the forgetful functor, and with its grading it is the pullback along a homomorphism φ: D(X) → Ĝ (MotivesAndAlgebraicCycles §6.3). Let ι be the inclusion D(X) = T̂^(I_E) ⊂ T̂ ⊂ Ĝ. It is dual to the projection p: X_∗(T) → X. By the first part of the proof, dim ω(V)_ν = dim V(ν). So the pullbacks of V along φ and ι have the same multiplicities of weights, for every V. We show that φ and ι are conjugate.

- Let A ⊂ D(X) be the torus whose character group is X modulo torsion. After conjugation φ maps A into T̂. The two maps from Z[X_∗(T)] to the group ring of X modulo torsion that belong to φ and ι on A agree on the characters of all representations. These characters span the invariants of the absolute Weyl group (LanglandsParameterStacks §4.26), so the two maps agree on the invariants. The target is a domain. So the two maps differ by an element of the absolute Weyl group, because a finite group acts transitively on the geometric points of a fibre of the quotient by it. After one more conjugation, φ = ι on A.
- The sum 2ρ of the positive roots of G is a cocharacter of T̂. It is invariant under I_E, so it factors through A. Its value on a coroot of G, that is, on a root of Ĝ, is twice the height and not 0. So its centralizer in Ĝ is T̂. The group D(X) is commutative, so φ maps D(X) into the centralizer of φ(A) = ι(A), and this is T̂.
- So φ: D(X) → T̂ is dual to a homomorphism p′: X_∗(T) → X that is equal to p modulo torsion. Let λ be dominant. In the pullback of V_λ along ι the only weight ν with ⟨2ρ,ν⟩ = ⟨2ρ,λ⟩ is p(λ), and along φ it is p′(λ). So p(λ) = p′(λ). The dominant λ generate X_∗(T), so p = p′ and φ = ι.

Now return to Λ. The isomorphisms of monoidal functors between the forgetful functor and ω form an affine scheme (MotivesAndAlgebraicCycles §6.8). The isomorphisms that respect the X-gradings are its closed subscheme of isomorphisms that commute with the actions of D(X). This subscheme has a point over Λ̄. So it is a torsor under the group of automorphisms of the restriction functor, which is the centralizer of D(X) in Ĝ. This centralizer lies in the centralizer T̂ of A, and T̂ commutes with D(X), so it is T̂. The torus T̂ is split, so the torsor is trivial by Hilbert 90. Hence there is an isomorphism over Λ. It is unique up to an element of T̂(Λ).

For the multiplicity, let λ be a weight of V whose image in X is that of μ. Then ⟨2ρ,λ⟩ = ⟨2ρ,μ⟩ and λ ≤ μ, so μ − λ is a sum of positive coroots with ⟨2ρ,·⟩ = 0, and λ = μ. The dimension of V(ν) is constant on W-orbits, because W is represented in the normalizer of T̂^(I_E) in Ĝ. ∎

The theorem says that a monoidal isomorphism exists. It does not say that the isomorphism of the first paragraph is monoidal. From here on we fix one monoidal isomorphism and identify Grad(Z(V))_ν with V(ν) by it. All later uses need only this.

This theorem is the geometric form of Bernstein's formula. The functor Z on the left side and the restriction to the torus on the right side form a commutative square with Grad. In this sense the dual torus is visible inside the Iwahori–Hecke category.

**Checks.**

- *Step A needs both variables.* Let G = GL₂ and let V = V′ be the standard representation. For v of weight (1,0) and v′ of weight (0,1), naturality of c_(V,B) in B gives T(v ⊗ v′) = γ(v) ⊗ v′ without a further term. For v of weight (0,1) and v′ of weight (1,0) it allows a further term of weights ((1,0), (0,1)). Only the second triangularity excludes this term. It is the term of the first check of 4.3.
- *Signs.* For GL₂, V standard and μ = (1,0), both parities are odd. So ε = −1 and the exchange of the two odd degrees also gives −1.
- *Adjoint representation.* For GL₃ and μ = (1,0,−1), the coefficient of θ₀ in the central element is 2, the rank of the zero weight space. The pieces are six objects J_ν with ν a root of the dual group and two copies of J₀.
- *GL₂ and the standard representation.* The two pieces are J_(0,1) and J_(1,0). Their constant terms are at two different points, and the constant term at τ is zero although Z(V) has a nonzero stalk there.
- *A ramified unitary group.* Let G be the quasi-split unitary group in three variables for a ramified quadratic extension, and let V be the standard representation. Then X = Z ⊕ Z/2, and the three weights of V have the images (1,0), (0,1) and (−1,0). The lengths of their translations are 2, 0 and 2, and ⟨2ρ,λ⟩ = 2 for the highest weight λ. Both simple reflections have the parameter q. By the theorem the class of Z(V) in the Iwahori–Hecke algebra is, up to normalization, θ_(1,0) + θ_(0,1) + θ_(−1,0). A computation in the algebra shows that this element is central. Multiply it by q, so that its value on the cell of t_(1,0) is 1. Then it has the value 1 on the two cells of length 2, 1 − q on the two cells of length 1 in the same component, and q² − q + 1 on the point t_(0,1). The sum over all points is 2q² + 2q(1 − q) + q² − q + 1 = q² + q + 1. This is the number of points of a projective plane, which is the Schubert variety of λ over η. For q = 4 the values are 1, −3 and 13, and the sum is 21.
- *A ramified torus.* For the norm-one torus of 2.5, V = λ odd gives Z(V) = J₁ with 1 ∈ Z/2, although λ and −λ are different weights.

*Source:* [AB09](#source-ab09), Theorem 4 and Proposition 5; [ALWY](#source-alwy), Theorem 4.17 and Corollary 4.22. The plan of steps A to D is the one of [AB09](#source-ab09), Section 3.6: the graded functor is monoidal, its composite with Z is central, the centrality is the exchange of factors, and Tannaka duality gives the restriction to the torus. The text here makes explicit the comparison with Grad of c_(V,Z(V′)) in step A, the signs in step B, and the case of a ramified group and of coefficients of characteristic ℓ.

*Needs:* R4–R5; §§1.2–1.4, 1.6, 2.2–2.5, 2.7, 4.1–4.4, 5.1–5.2; GeometricSatakeAndFusion §§3.7, 4.11, 4.14, 4.16; ReductiveGroups §§7.1–7.4 and Layer 10B; ReductiveGroupsPartII §RG2.4.3; MotivesAndAlgebraicCycles §§6.3, 6.8; TannakianCategories §2.3; LanglandsParameterStacks §4.26.

### 5.4 Convolution with a central sheaf is exact

**Theorem.**

1. *For every V, the functor F ↦ Z(V) ⋆ F on D_cons(Hk_s) at Iwahori level is exact for the perverse t-structure. So is F ↦ F ⋆ Z(V).*
2. *For every parahoric 𝒢 the object Z_𝒢(V) is perverse. So Z_𝒢 is an exact functor from representations of Ĝ to perverse sheaves. The statement holds for every coefficient field algebraic over F_ℓ or Q_ℓ and every ℓ ≠ p.*

*Proof.* (1) By 3.1(3) it is enough to show that Z(V) ⋆ ∇_w has degrees ≥ 0 and Z(V) ⋆ Δ_w has degrees ≤ 0. The filtration of 5.3 exists for every Borel subgroup B′ ⊃ S. Choose B′ after w: take the closed Weyl chamber that contains the vector from the barycentre of the base alcove to that of its image under w, after a small perturbation. For a in this chamber no affine root hyperplane is crossed twice on the way from t_(−a)𝐚 to 𝐚 to w𝐚. So ℓ(t_a·w) = ℓ(t_a) + ℓ(w). For w in the finite Weyl group and dominant a compare *translation-length-formula* in ReductiveGroupsPartII §RG2.4.3; here w is arbitrary and the chamber depends on it. For ν = a − b with a, b in the chamber, the Wakimoto object J_ν of B′ satisfies

J_ν ⋆ ∇_w = Δ_(t_(−b)) ⋆ ∇_(t_a) ⋆ ∇_w = Δ_(t_(−b)) ⋆ ∇_(t_a·w),

which is perverse by 3.3(2). So Z(V) ⋆ ∇_w is perverse. For Δ_w use the opposite chamber. There ℓ(t_(−b)·w) = ℓ(t_(−b)) + ℓ(w), and J_ν ⋆ Δ_w = ∇_(t_a) ⋆ Δ_(t_(−b)·w) is perverse. The second functor is isomorphic to the first by 5.2.

(2) By 5.1(1), Z_𝒢(V) = π_∗Z(V). Let 𝐟 be the facet of 𝒢 in the closure of 𝐚. Choose B′ such that the vector from 𝐟 to 𝐚 lies in the chamber opposite to that of B′. Then for a in the chamber of B′, t_a is the shortest element of its coset t_a·W_𝒢. For special 𝒢 compare *dominant-normal-form* in ReductiveGroupsPartII §RG2.4.3; here the facet is arbitrary. So π maps C_(t_a) isomorphically to a cell of Fl_𝒢, and π_∗∇_(t_a) is the costandard object ∇̄ of that cell. Hence π_∗J_ν = Δ_(t_(−b)) ⋆ ∇̄, and the argument of 3.3(1) for the action of the Iwahori–Hecke category on Fl_𝒢 shows that it has degrees ≥ 0. With the opposite Borel subgroup, t_(−b) is the shortest element of its coset, and J_ν = ∇_(t_a) ⋆ Δ_(t_(−b)) gives degrees ≤ 0. Both bounds hold for Z_𝒢(V). ∎

**Checks.**

- *One object J_ν can fail.* Let G = GL₂, let 𝒢 be hyperspecial, and let P be the projective line in Fl_𝒢 that is the image of the special fibre of 5.7. For a suitable choice of the Borel subgroup, one Wakimoto piece is the ∗-extension from an affine line that maps isomorphically to P∖{pt}. Its image is the ∗-extension of Λ[1] from P∖{pt}. The other piece is the !-extension from an affine line that is contracted to the point. Its image is Λ[−1] at the point, which is not perverse. The extension of the two is the triangle Λ_pt[−1] → Λ_P[1] → Rj_∗Λ[1] up to twists, and its middle term is perverse.
- *Hyperspecial level.* If 𝒢 is hyperspecial, Gr_𝒢 is a family without degeneration, and Z_𝒢(V) is the Satake sheaf of V on the special fibre.

*Source:* [ALWY](#source-alwy), Corollaries 4.19 and 4.20, for the exactness with this choice of Borel subgroups; [AGLR](#source-aglr), Section 6, for perversity.

*Needs:* §§2.6, 3.1–3.3, 5.1–5.3; ReductiveGroupsPartII §§RG2.4.1, RG2.4.3.

### 5.5 Monodromy

**Theorem.** *Let G be split over Ĕ and V a representation of Ĝ.*

1. *Each γ ∈ I_E acts on Z(V) preserving the filtration and trivially on its graded pieces. So the action is unipotent, and it factors through the tame quotient t_ℓ: I_E → Z_ℓ(1).*
2. *Let Λ be algebraic over Q_ℓ, and fix a generator of Z_ℓ(1). There is a unique nilpotent endomorphism n_V of Z(V) with γ = exp(t_ℓ(γ)·n_V) for all γ ∈ I_E.*
3. *The family n_V is natural in V, Grad(n_V) = 0, and n_(V⊗V′) = n_V ⋆ 1 + 1 ⋆ n_V′. The isomorphism c_(V,B) carries n_V ⋆ 1 to 1 ⋆ n_V.*

*If G is not split over Ĕ, let Ĕ′ be a finite extension that splits G. Then (1) to (3) hold for the inertia group of Ĕ′ in place of I_E.*

*Proof.* (1) The filtration is functorial, so γ preserves it. On the graded piece γ acts through its action on CT_(B⁻)(Sat(V)), a sheaf on the discrete set X_∗(T) over Spd Ĕ. The points of Gr_T are defined over Ĕ, and the sheaf is V(λ) with trivial action, because the Satake equivalence over Ĕ is normalized with half twists, which are trivial over Ĕ. So γ is the identity on Grad. The automorphisms of Z(V) that act as the identity on Grad form a group 1 + N, where N is a nilpotent ideal of a finite-dimensional algebra over Λ. The image of I_E is compact in it, so it is a pro-ℓ group. The kernel of t_ℓ is a profinite group of order prime to ℓ, so its image is trivial.

(2) The sheaf Z(V) and the action are defined over a finite extension Λ₀ of Q_ℓ in Λ. Let γ₁ ∈ I_E have t_ℓ(γ₁) equal to the fixed generator, and let n_V be the logarithm of γ₁ on Z(V), a finite sum. Apply SmoothRepresentationsOfLocalGroups §SR.5.2 (*nilpotent-exp-log*) to the action of Z_ℓ by left multiplication on the finite-dimensional Λ₀-algebra End(Z(V)) of the form of Z(V) over Λ₀. The action is continuous by 1.4(5). The result is γ = exp(t_ℓ(γ)·n_V) for all γ, and n_V is unique, because it is the logarithm of γ₁. LefschetzPencilsAndVanishingCycles §1.2 is the same construction for a Galois representation. (3) The action of γ is natural, monoidal by 5.1(2), trivial on Grad, and compatible with c by 5.2(4). Take logarithms. The two summands n_V ⋆ 1 and 1 ⋆ n_V′ commute. For the last claim, nearby cycles over 𝒪_C do not change if Ĕ is replaced by Ĕ′, and over Ĕ′ the group is split. ∎

Over a field of characteristic ℓ, statement (1) holds and (2) does not: an element of order ℓ in 1 + N has no logarithm in general, since the series contains 1/ℓ.

**Checks.**

- *GL₂ and V = (1,0).* n_V is the monodromy of the family xy = ϖ. It is nonzero with n_V² = 0, by 1.5.
- *V ⊗ V for GL₂.* The derivation rule and n_V² = 0 give n² = 2·(n_V ⋆ n_V) and n³ = 0 on Z(V ⊗ V).
- *Hyperspecial level.* On Z_𝒢(V) for 𝒢 hyperspecial the monodromy is trivial. So π_∗ kills n_V but not Z(V).
- *Tori.* For split T, n_V = 0 for all V.

*Source:* [Gai01](#source-gai01), Section 5, for unipotence; see also [Ver83](#source-ver83) and [Bei87](#source-bei87); [AB09](#source-ab09), Section 3.3, and [ALWY](#source-alwy), Corollary 4.21, for the tensor rule.

*Needs:* §§1.4, 4.3, 5.1–5.3; AdicCoefficientsAndComparisons §L0; EtaleCohomologyFoundations §F.3a; SmoothRepresentationsOfLocalGroups §SR.5.2; LefschetzPencilsAndVanishingCycles §1.2.

### 5.6 Highest weight arrows

Let G be split and Λ algebraic over Q_ℓ. For λ ∈ X⁺ let V_λ be the irreducible representation with highest weight λ, and fix a nonzero linear form ξ_λ on V_λ that vanishes on all weight spaces except the one of weight λ. There is a unique morphism of representations p_(λ,μ): V_λ ⊗ V_μ → V_(λ+μ) with ξ_λ ⊗ ξ_μ = ξ_(λ+μ) ∘ p_(λ,μ). It is the dual of the Cartan inclusion V(λ+μ) → V(λ) ⊗ V(μ) of ReductiveGroups Layer 10D for the dual representations, in which ξ_λ and ξ_μ are the chosen highest vectors for the opposite order. Layer 10D works over an algebraically closed field. The inclusion is unique for given vectors, so it is stable under Galois and is defined over Λ.

**Theorem.**

1. *There is a unique morphism f_λ: Z(V_λ) → J_λ with Grad(f_λ) = ξ_λ. It is the quotient of Z(V_λ) by the part of the filtration with weights different from λ.*
2. *Plücker relations: f_λ ⋆ f_μ = f_(λ+μ) ∘ Z(p_(λ,μ)), as morphisms from Z(V_λ) ⋆ Z(V_μ) to J_(λ+μ).*
3. *f_λ ∘ n_(V_λ) = 0.*
4. *The isomorphism c_(V_λ, J_μ), for every μ ∈ X, is compatible with f_λ and with the symmetry J_λ ⋆ J_μ ≅ J_μ ⋆ J_λ of 4.1.*

*Proof.* The basic fact is this. Let F be in P(Wak) with all weights ≤ κ. By 4.2(1), RHom(J_ν, J_κ) = 0 for ν < κ. So Hom(F, J_κ) → Hom(Grad_κ(F), Λ) is an isomorphism. A morphism from F to J_κ is determined by its value on Grad_κ.

(1) Apply this to F = Z(V_λ) and κ = λ. (2) Both sides are morphisms from an object with weights ≤ λ + μ to J_(λ+μ), and on Grad they are ξ_λ ⊗ ξ_μ and ξ_(λ+μ) ∘ p_(λ,μ). (3) Grad(n) = 0, so f_λ ∘ n has the value 0 on Grad.

(4) The two morphisms from Z(V_λ) ⋆ J_μ to J_(λ+μ) that are to be compared are f_λ ⋆ 1, and c_(V_λ,J_μ) followed by 1 ⋆ f_λ and the symmetry. Both are nonzero in a one-dimensional space. So they differ by a scalar a(λ, μ) ∈ Λ^×. By 5.2(1), a(λ, μ + μ′) = a(λ, μ)·a(λ, μ′). So it is enough to prove a(λ, μ) = 1 for μ ∈ X⁺. Then f_μ exists, and composition with 1 ⋆ f_μ is injective on the morphisms Z(V_λ) ⋆ J_μ → J_(λ+μ), as one sees on Grad. By naturality of c in B and by 5.2(3), the second morphism becomes (f_μ ⋆ f_λ) ∘ Z(σ) for the exchange σ. By (2) this is f_(λ+μ) ∘ Z(p_(μ,λ) ∘ σ). The projection p_(μ,λ) ∘ σ is p_(λ,μ), because both have the same composite with ξ_(λ+μ), and a nonzero morphism to V_(λ+μ) is determined by this composite. So the second morphism becomes f_(λ+μ) ∘ Z(p_(λ,μ)) = f_λ ⋆ f_μ, which is the first morphism composed with 1 ⋆ f_μ. So a(λ, μ) = 1. ∎

Relation (3) says that monodromy has no effect on the highest weight quotient. On the dual side it becomes the condition that a nilpotent matrix lies in the Borel subalgebra of a point of the flag variety.

**Checks.**

- *GL₂.* Let v = (a, b) be a nonzero column vector and n = c·v·(b, −a). Then n·v = 0, n² = 0, and the form f = (b, −a) satisfies f ∘ n = 0, while n ≠ 0 for c ≠ 0.
- *Plücker relation for GL₂.* V ⊗ V = V_(2,0) ⊕ V_(1,1). The form ξ ⊗ ξ is symmetric, so it vanishes on V_(1,1), as (2) demands.
- *Lowest weight.* A form on the lowest weight space does not extend to a morphism Z(V) → J_(0,1) for GL₂: the lowest weight is a subobject, and the extension does not split. The reason is that the lowest cohomology sheaf of Z(V) is the constant sheaf on D₁ ∪ D₂, which is indecomposable, while J_(0,1) would contribute a direct summand.

*Source:* [AB09](#source-ab09), Section 3.3; [ALWY](#source-alwy), Proposition 4.23 and Lemmas 4.24 and 4.25.

*Needs:* §§4.1–4.3, 5.2–5.3, 5.5; ReductiveGroups §6.2; ReductiveGroups Layers 10B and 10D.

### 5.7 The first example in full: GL₂

Let G = GL₂ over E, let V be the standard representation, and let 𝓘 be the stabilizer of the standard chain of two lattices.

**Theorem.** *The closure 𝓜 of the generic Schubert variety of (1,0) in Gr_𝓘 is the v-sheaf of the scheme with the following description. For a ring R over 𝒪_Ĕ, the points are pairs of lines in R² (locally direct summands of rank one) that correspond under the two maps diag(ϖ, 1) and diag(1, ϖ). The generic fibre is a projective line. The special fibre is two projective lines that meet in one point e, and near e the scheme is xy = ϖ. Moreover:*

1. *Z(V) = Ψ(Λ[1](1/2)) is an extension of J_(1,0) by J_(0,1).*
2. *J_(1,0) = ∇_(t_(1,0)) is the ∗-extension of Λ[1](1/2) from an affine line in one component, and J_(0,1) = Δ_(t_(0,1)) is the !-extension from an affine line in the other component.*
3. *The monodromy is n_V: Z(V) → J_(1,0) → J_(0,1) → Z(V), and the middle map is nonzero.*

*Proof.* The scheme is the chain scheme of GeometricSatakeAndFusionPartII §2.5 for the standard chain of two lattices in rank 2 and d = 1. That section gives the flatness over 𝒪_Ĕ, the reduced special fibre with its two components, and the chart xy = ϖ at e. All other charts are smooth. The scheme is regular, because xy = ϖ is regular at the origin. GeometricSatakeAndFusionPartII §3.7 describes the smooth open of local models of this kind in general; here it is the complement of e. Its v-sheaf is the closure of the generic fibre. The three points t_(1,0), t_(0,1) and τ correspond to the two cells A¹ and to the point e.

(1) is 5.3. (2) The weight (1,0) is dominant. The weight (0,1) is antidominant, so J_(0,1) = Δ_(t_(0,1)). As a check of the extension, compare the stalks at e: J_(0,1) has stalk 0. The ∗-extension J_(1,0) has at e the stalk Λ[1] ⊕ Λ(−1)[0], up to the common twist. This is the stalk of Ψ(Λ[1]) in 1.5. (3) By 5.6, n_V vanishes after projection to J_(1,0). Since Grad(n_V) = 0, it also vanishes on J_(0,1): the restriction to J_(0,1) has values in J_(0,1), where it is a scalar, and the scalar is 0. So n_V factors as stated. It is nonzero by 1.5. ∎

The same data on the dual side: let ℙ(V) be the projective line of quotient lines of V, and let 𝒪(1,0) and 𝒪(0,1) be the quotient and the kernel of V ⊗ 𝒪. A nilpotent x with zero composite V ⊗ 𝒪 → V ⊗ 𝒪 → 𝒪(1,0) and zero restriction to 𝒪(0,1) is a morphism 𝒪(1,0) → 𝒪(0,1). The space of pairs is Ñ, the cotangent bundle of ℙ(V). Layer 8 proves that the correspondence V ⊗ 𝒪 ↦ Z(V), 𝒪(1,0) ↦ J_(1,0), 𝒪(0,1) ↦ J_(0,1), x ↦ n_V is a monoidal functor.

**Checks.**

- *Traces.* The function of Z(V) is −q^(−1/2) on the two open cells and −q^(−1/2)(1 − q) at e. The sum over the special fibre, divided by −q^(−1/2), is 2q + (1 − q) = q + 1, the number of points of a projective line.
- *Bernstein.* −θ_(1,0) − θ_(0,1) equals this function. This is verified in the Hecke algebra of GL₂.
- *Cayley–Hamilton.* The polynomial 1 − z_V·t + z_(det)·t² vanishes at t = θ_(1,0)⁻¹ and t = θ_(0,1)⁻¹, where z_V = θ_(1,0) + θ_(0,1) and z_(det) = θ_(1,1).

*Needs:* §§1.5, 4.1, 5.3, 5.5–5.6; GeometricSatakeAndFusion §§0.31–0.32, 0.37; GeometricSatakeAndFusionPartII §2.5.

## Layer 6: functions

### 6.1 The central sheaf is Bernstein's central element

In this layer G is split over 𝒪_E and 𝓘 is the standard Iwahori group. Then all cells and all objects Δ_w, ∇_w, J_ν are defined over F_q, with their Tate twists. A Weil sheaf is an object over k with an isomorphism with its geometric Frobenius pullback. Its trace function is an element of H.

**Theorem.** *Let V be a representation of Ĝ and choose a lift Φ of the geometric Frobenius to the Weil group of E.*

1. *Φ makes Z(V) a Weil sheaf. It acts on the filtration of 5.3, and the pieces are J_ν ⊗ V(ν) with trivial action on V(ν).*
2. *The trace function of Z(V) does not depend on Φ. If V has the highest weight λ, it is*

   (−1)^⟨2ρ,λ⟩·Σ_(ν ∈ X_∗(T)) dim V(ν)·θ_ν.

3. *Let Λ be algebraic over Q_ℓ. These functions, for all V, span the centre of H, and the ring they form is the representation ring of Ĝ with coefficients in Λ.*

*Proof.* (1) The normalized Satake equivalence over E gives the sheaf Sat(V) with trivial Weil action on the normalized constant terms. The Weil group acts on 𝒪_C and on Spd 𝒪_C, and Φ acts on s = Spd k as the Frobenius, so Φ acts on Z(V). Constant terms commute with this action. (2) Trace functions add in triangles, and convolution goes to the product in H by the trace formula. The function of Δ_w is (−1)^ℓ(w)·T̃_w, so by 3.2 the function of ∇_w is (−1)^ℓ(w)·(T̃_(w⁻¹))⁻¹, and the function of J_ν is (−1)^⟨2ρ,ν⟩·θ_ν. All weights ν of V have the same parity ⟨2ρ,ν⟩ = ⟨2ρ,λ⟩ modulo 2, since they differ by coroots. The right side does not depend on Φ. (3) The functions Σ dim V(ν)·θ_ν are the characters of Ĝ in the commutative algebra spanned by the θ_ν. They span the W-invariants of this algebra (LanglandsParameterStacks §4.26). By *iwahori-hecke-centre-coefficients* in SmoothRepresentationsOfLocalGroups §SR.1.5 these invariants are the centre of H. That theorem covers both embeddings of the group algebra of X_∗(T), so it applies to the θ_ν used here. ∎

GeometricSatakeAndFusionPartII §§8.4–8.5 identify the test functions of local models with central functions that are defined by Satake parameters. They work over local fields of characteristic 0, for all connected reductive groups and all parahoric levels. The statement here is for split G and Iwahori level. It holds also over F_q((t)), and it does not use Satake parameters: the function is the trace of Φ on the Wakimoto filtration, and the coefficients are weight multiplicities. For split G, Iwahori level and characteristic 0 the two results agree.

**Checks.**

- *GL₂, V_(1,0) and V_(2,0), and GL₃, V_(1,0,−1).* The sums were expanded in the basis T_w. For V_(1,0) the value is −q^(−1/2)·(T_(t_(1,0)) + T_(t_(0,1)) + (1−q)·T_τ).
- *Orientation.* SmoothRepresentationsOfLocalGroups uses θ_λ = q^(−ℓ(λ)/2)·T_λ for dominant λ. This is the embedding for the opposite Borel subgroup. The two embeddings of the group algebra of X_∗(T) differ, but their W-invariants agree.
- *The relation.* With the conventions here, T_sθ_λ − θ_(sλ)T_s = (q − 1)(θ_λ − θ_(sλ))/(1 − θ_(α^∨)) for a finite simple reflection s with coroot α^∨. For the θ of SmoothRepresentationsOfLocalGroups the denominator is 1 − θ_(−α^∨). One form gives the other: apply the ring involution T̃_w ↦ (T̃_(w⁻¹))⁻¹, q^(1/2) ↦ q^(−1/2) of the generic affine Hecke algebra, and specialize q afterwards. The involution exchanges the two embeddings and sends T̃_s to T̃_s − (q^(1/2) − q^(−1/2)). With c = q^(1/2) − q^(−1/2) the right side becomes c·(θ_λ − θ_(sλ))·(1 − 1/(1 − θ_(−α^∨))) = c·(θ_λ − θ_(sλ))/(1 − θ_(α^∨)). The same involution carries over the basis T_w of H over A, for w ∈ W. For GL₂ and λ = (1,0) both sides of the formula here are −(q − 1)θ_(0,1). For λ with sλ = λ the element θ_λ commutes with T_s.

*Source:* [Gai01](#source-gai01), Theorem 1(c); [AB09](#source-ab09), Section 3; [Lus89](#source-lus89) for the Bernstein presentation; [GH04](#source-gh04) for the multiplicities of simple objects, a different question. The analogous statements for local models are in [HN01](#source-hn01), [PZ13](#source-pz13), [HR21](#source-hr21) and [AGLR](#source-aglr).

*Needs:* §§3.1–3.2, 4.1, 5.1–5.3, 5.5; SmoothRepresentationsOfLocalGroups §SR.1.5; LanglandsParameterStacks §4.26; GeometricSatakeAndFusion §4.16.

## Layer 7: a character sheaf along the torus

### 7.1 A character sheaf on the torus degenerates to itself

Let G be split over Ĕ and T_k the special fibre of the torus of 𝓘. Let n be prime to p and ℓ, let Λ contain the n-th roots of unity, let χ: μ_n(k) ⊗ X_∗(T) → Λ^× be a character, and let 𝓛_χ be the character sheaf of χ on T_k. For T = G_m it is the Kummer sheaf of FourierDeligneTransform §2.6. For T ≅ G_m^r it is the external product of the Kummer sheaves for the r restrictions of χ. In both cases it is the summand on which T_k[n] acts through χ in the pushforward of Λ along t ↦ t^n, so it does not depend on the isomorphism T ≅ G_m^r. The sign in "acts through χ" is fixed by f(ζy) = χ(ζ)f(y) for local sections f, as in FourierDeligneTransform §2.2. For λ ∈ X_∗(T) write χ_λ for the character χ ∘ λ of μ_n(k).

Let Fl_u be the quotient of LG by the prounipotent radical of L⁺𝓘, a T_k-torsor over Fl. For G = T let Gr_u be the integral version, the space of T-torsors on the divisor c with a trivialization away from c and a trivialization on the divisor s.

**Theorem.** *Let G = T, let λ ∈ X_∗(T), and let 𝓛_χ be the character sheaf on the component of Gr_u over η that belongs to λ, for the coordinate given by the trivialization away from c, restricted to the divisor s. Then Ψ(𝓛_χ) ≅ 𝓛_χ on the component λ of Fl_u. Wild inertia acts trivially. An element γ ∈ I_E acts through its tame quotient by the scalar χ_λ(γ(ϖ_n)/ϖ_n)⁻¹, where ϖ_n is an n-th root of ϖ in C.*

The idea: the T-torsor of level λ at c is glued with λ(ξ_c), and on the divisor s this function has the value λ(−ϖ^♭). So the coordinate that is natural over η and the coordinate that extends to 𝒪_C differ by λ(ϖ^♭) up to a sign. The n-th root of this factor is the source of monodromy.

*Proof.* Let x be the coordinate on the component of Gr_u that extends over Spd 𝒪_C, defined by the generator ξ_c^λ of the T-torsor. The leg s has the equation π = 0, and ξ_c = π − [ϖ^♭] restricts to −ϖ^♭ there. The generic coordinate is y = λ(−ϖ^♭)·x, because the component λ is the class of λ(ϖ). Over C choose an n-th root of ϖ^♭. The sheaf 𝓛_χ is multiplicative (FourierDeligneTransform §2.6). So 𝓛_χ(y) ≅ 𝓛_χ(x) ⊗ λ^∗𝓛_χ(−ϖ^♭). The second factor is a rank-one sheaf pulled back from η, trivialized by the root. The first factor is ULA over Spd 𝒪_C. So Ψ(𝓛_χ(y)) = 𝓛_χ(x)|_s, and I_E acts by its action on the second factor. The n-th roots of −1 lie in Ĕ, so γ multiplies the chosen root by γ(ϖ_n)/ϖ_n, and the rule f(ζy) = χ(ζ)f(y) gives the inverse character. ∎

For torsors with several legs c_1, …, c_r and weights λ_1, …, λ_r, the factor is the product of the λ_i(−ϖ^♭_(c_i)), and inertia acts on each leg separately. The proof is the same.

**Checks.**

- *T = G_m, λ = 1.* The covering is yⁿ = ϖ^♭·(unit). A generator of tame inertia acts on 𝓛_χ by a primitive n-th root of unity if χ is injective. So the monodromy has exact order n. This is quasi-unipotent and not unipotent, in contrast to 5.5.
- *Orders.* For q = 3, n = 2 and for q = 5, n = 4, the order of the scalar for λ = 1 is n. For the diagonal in G_m² with χ = (χ₁, χ₁), the scalar is χ₁², of order n/gcd(n, 2).
- *Frobenius.* If n = q − 1, the trace of the geometric Frobenius on 𝓛_χ at x ∈ T(F_q) is χ(x) with this sign rule (FourierDeligneTransform §2.3). With the other rule f(ζy) = χ(ζ)⁻¹f(y), both the trace function and the inertia character are inverted. So the pair (trace, inertia) is (χ, χ_λ⁻¹) or (χ⁻¹, χ_λ), and never (χ, χ_λ).
- *Trivial χ.* Then inertia acts trivially, as in 5.5 for tori.

*Source:* [Del77](#source-del77) for character sheaves of commutative groups; [Fu](#source-fu) for their use at depth zero, in conditional results.

*Needs:* R1–R4; §§1.2–1.4; GeometricSatakeAndFusion §0.5; FourierDeligneTransform §§2.2–2.3, 2.6.

### 7.2 Twisted standard objects and clean extensions

For characters χ, χ′ as in 7.1, let D(χ′, χ) be the category of bounded sheaves on Fl_u that are equivariant for the prounipotent radical on the left and are 𝓛_χ′-equivariant for T_k on the left and 𝓛_χ-equivariant for T_k on the right. Convolution is a functor D(χ″, χ′) × D(χ′, χ) → D(χ″, χ). Let w̄ be the image of w in W.

**Theorem.**

1. *A cell C_w supports a nonzero object of D(χ′, χ) if and only if χ′ = w̄χ. Then there are a standard object Δ_(w,χ) and a costandard object ∇_(w,χ), unique up to isomorphism. If lengths add, Δ_(w,vχ) ⋆ Δ_(v,χ) ≅ Δ_(wv,χ), and the same holds for ∇.*
2. *Let s be a simple affine reflection with finite part the reflection of the root α. If χ ∘ α^∨ ≠ 1, then Δ_(s,χ) → ∇_(s,χ) is an isomorphism. If χ ∘ α^∨ = 1, it is not.*
3. *Δ_(w, w⁻¹χ) ⋆ ∇_(w⁻¹,χ) is the unit of D(χ, χ) for every w.*
4. *Put J_(λ,χ) = ∇_(t_λ,χ) for λ ∈ X⁺. These objects are invertible in D(χ, χ), and they extend to a monoidal functor λ ↦ J_(λ,χ) from X, up to a choice of generators in the one-dimensional spaces of isomorphisms. The formula of 4.1(3) holds for them.*

*Proof.* (1) The stabilizer of a point of the cell of w in T_k × T_k is the graph of w̄, and an equivariant sheaf exists if and only if the character sheaf is trivial on the stabilizer. The composition law is 2.2(2). (2) The closure of C_s is a projective line, and the T_k-torsor over C_s = A¹ is the restriction of a torsor on the line. The affine root subgroups of s and of its opposite come from a homomorphism φ from L⁺SL₂ to the parahoric group of s: it is the homomorphism of the root α, with the off-diagonal entries multiplied by ϖ^m and ϖ^(−m) for an integer m. On diagonal matrices this changes nothing, so φ(diag(a, a⁻¹)) = α^∨(a) also for an affine s. Write x(b) and x⁻(b) for the upper and lower unipotent matrices, and let ṡ be the matrix with rows (0, 1) and (−1, 0). For a unit u one has x(u)·ṡ = x⁻(u⁻¹)·diag(−u, −u⁻¹)·x(−u⁻¹). Take for u the Teichmüller lift of the coordinate of C_s. The image of x(−u⁻¹) lies in the prounipotent radical of 𝓘. So in Fl_u the section x(u)ṡ over the cell is the section x⁻(y), y = u⁻¹, times α^∨(−u) in T_k. The section x⁻(y) extends over the missing point y = 0. An object of D(χ′, χ) on the cell is constant along x(u)ṡ, by equivariance under x(u). So along x⁻(y), near the missing point, it is the Kummer sheaf in y of the character χ ∘ α^∨ of μ_n(k) or of its inverse, up to a constant factor. As a check, the line bundle L(λ) on such a rank-one curve has degree ⟨λ, α^∨⟩ (SchubertGeometry §3.1), which is the same exponent. If χ ∘ α^∨ ≠ 1, its value at a generator of μ_n(k) differs from 1 by a unit of the field Λ, and FourierDeligneTransform §2.6 says that the !-extension equals the ∗-extension. If χ ∘ α^∨ = 1, the two extensions are different, as for the constant sheaf.

(3) By (1) it is enough to treat w = s. The stalk at g of the convolution is the compactly supported cohomology of A¹ with coefficients in a rank-one sheaf. At g = e the character sheaves cancel and the result is Λ, as in 3.2. At g ≠ e the coefficients are the ∗-extension of a rank-one sheaf 𝓛 on A¹∖{g} that is tame, with local monodromy χ ∘ α^∨ or its inverse at g and at infinity. If this is trivial, the argument of 3.2 applies. If it is nontrivial, 𝓛 is a Kummer sheaf on A¹∖{g} ≅ G_m for a nontrivial character, up to a constant factor, because every tame covering of G_m over k is a Kummer covering. By FourierDeligneTransform §2.6 the ∗-extension equals the !-extension, and RΓ_c(A¹∖{g}, 𝓛) = 0 in all degrees. So the stalk is 0.

(4) Translations act trivially on χ, so all J_(λ,χ) are in D(χ, χ). They are invertible by (3) and multiply on X⁺ by (1). For λ ∈ X⁺ the stalk of J_(λ,χ) at the lift λ(ϖ) of t_λ has a canonical generator g_λ, because 𝓛_χ is trivialized at the unit of T_k. These lifts are multiplicative in λ. So the isomorphisms in (1) for λ, λ′ ∈ X⁺ can be chosen to send the product of g_λ and g_λ′ to g_(λ+λ′), and then they are associative. They extend uniquely from X⁺ to X, as in 4.1. The proof of 4.1(3) uses only the geometry of orbits and the cohomology of the affine space C_(t_λ), on which 𝓛_χ is constant. ∎

**Checks.**

- *Finite groups.* For GL₂(F₃), GL₂(F₅), GL₃(F₃) and SL₂(F_q) with small q, the twisted convolution of the functions of Δ_(s) and ∇_(s) is the unit, and Δ_s = ∇_s on functions exactly if χ ∘ α^∨ ≠ 1.
- *The stabilizer of χ.* For SL₃ and q = 7 there is a χ of order 3 whose stabilizer in W is cyclic of order 3 and contains no reflection. Then every Δ_(s,χ) for a finite simple s is clean, but Hom between different objects Δ_(w,χ) with w in the stabilizer still vanishes because the cells are different.
- *χ = 1.* The theorem becomes 3.1, 3.2 and 4.1.

*Source:* [Fu](#source-fu), for twisted central sheaves, in conditional results; the rank-one computation is the one of 3.2.

*Needs:* §§2.2, 3.1–3.3, 4.1, 7.1; FourierDeligneTransform §2.6; EtaleDualityAndPerverseSheaves §§2.2, 2.7; ReductiveGroupsPartII §RG2.3.3; SchubertGeometry §3.1.

### 7.3 The central functor with a character sheaf

**Objects.** Keep the notation of 7.1 and 7.2. Let Gr_u over Spd 𝒪_C classify an 𝓘-torsor over the completion along the divisors c and s, a trivialization away from c, and a trivialization of the induced T-torsor on the divisor s. It is a T-torsor over Gr_𝓘. Its fibre over s is Fl_u. Over η the divisors are disjoint and the given trivialization of the 𝓘-torsor holds on s, so the fibre is Gr_G × T, with coordinate y ∈ T. For V ∈ Rep(Ĝ) put

Z_χ(V) = i^∗Rj_∗(Sat(V) ⊠ 𝓛_χ(y)).

Let D(χ′, χ) be as in 7.2, with bounded objects and perfect stalks. For ν ∈ X_∗(T) write χ_ν = χ ∘ ν, and let ξ be the scalar γ ↦ γ(ϖ_n)/ϖ_n in μ_n(k). Since t_ν is the class of ν(ϖ), put a_ν(γ) = χ_ν(ξ(γ))⁻¹, as in 7.1.

**Theorem.** *Let G be split over Ĕ.*

1. *Z_χ is an exact monoidal functor from Rep(Ĝ) to the perverse sheaves in D(χ, χ). The sheaf Rj_∗(Sat(V) ⊠ 𝓛_χ(y)) is ULA over Spd 𝒪_C.*
2. *For every B in D(χ′, χ) there is a natural isomorphism c_(V,B): Z_χ′(V) ⋆ B ≅ B ⋆ Z_χ(V). It has the properties (1) to (4) of 5.2, where in (3) B is Z_χ(V′).*
3. *Z_χ(V) has a unique filtration, functorial in V, with pieces J_(ν,χ) ⊗ V(ν). The functor of graded pieces is monoidal, and its composite with Z_χ is isomorphic to the restriction to T̂, as a monoidal functor. The isomorphism c_(V,B) for B = J_(μ,χ) induces the exchange of factors on graded pieces, without a sign. Convolution with Z_χ(V) is exact on every D(χ, χ′) and D(χ′, χ).*
4. *Wild inertia acts trivially on Z_χ(V). An element γ ∈ I_E acts on the piece J_(ν,χ) ⊗ V(ν) by the scalar a_ν(γ). The part of tame inertia of order prime to ℓ acts through μ_n(k), and Z_χ(V) is the direct sum of its eigenspaces. The summand for a character ψ has exactly the pieces with a_ν = ψ. The part Z_ℓ(1) acts unipotently. If Λ is algebraic over Q_ℓ, it acts by exp(t_ℓ(γ)·n_V) for a unique nilpotent n_V. The family n_V has the properties of 5.5(3).*
5. *If Λ is algebraic over Q_ℓ, the arrows f_λ: Z_χ(V_λ) → J_(λ,χ) exist, and they have the properties (1) to (4) of 5.6.*

*For χ = 1 this is Layer 5.*

The new phenomenon is (4). In Layer 5 the group of inertia acts unipotently. Here it has a semisimple part, which is the value of the cocharacter ν on the character χ, and different weights ν can have different eigenvalues. Then Z_χ(V) splits.

*Proof.* *Constant terms on Gr_u.* The action of ν on the left has few fixed points on Gr_u: it moves the T-torsor over a fixed point of Gr_𝓘. So correct it by the torus on the right. For u ∈ W let a ∈ G_m act by α_u(a) = (left action of ν(a)) · (right action of (u⁻¹ν)(a)⁻¹), for a regular cocharacter ν that is dominant for B′. Over s, a lift ẇτ of w with τ ∈ T_k goes to ν(a)ẇτ(u⁻¹ν)(a)⁻¹ = ẇ·(w̄⁻¹ν)(a)(u⁻¹ν)(a)⁻¹·τ. It is fixed if and only if w̄ = u. So the fixed points of α_u over s are the fibres wT_k with w̄ = u, and the attractor of wT_k is the preimage LU′·wT_k of S_w. Over η the action multiplies y by ν(a)(u⁻¹ν)(a)⁻¹. For u ≠ 1 there is no fixed point over η, because ν is regular. For u = 1 the fixed locus is the space Gr_u of the torus T in 7.1, that is, one copy of T × Spd 𝒪_C for each λ ∈ X_∗(T), with the coordinate x.

Hyperbolic localization in the form of VS1.4 needs a proper space. Choose T ≅ G_m^r and embed Gr_u as an open subspace in the bundle Gr_u ×^T (ℙ¹)^r, whose bounded parts are proper over the base. The actions α_u extend, and Hypothesis IV.6.1 of FS holds: the attractors of the bundle are the products of attractors for the torsor and for the coordinates of (ℙ¹)^r. If a point of the bundle has its limit in the open subspace, its whole orbit lies in the open subspace, because the preimage of an open stable subspace under the extended orbit map A¹ → Gr_u ×^T (ℙ¹)^r is an open stable subset of A¹ that contains 0. So the constant terms of A at fixed points of Gr_u can be computed from any extension of A to the bundle, for example from its direct image. Hence they commute with i^∗ and with Rj_∗. The sheaves here are equivariant for α_u after composition with a ↦ aⁿ, which changes neither fixed points nor attractors. Write CT^u for the constant term of α_u.

(1) Put Ã = Rj_∗(Sat(V) ⊠ 𝓛_χ(y)). For u ≠ 1, CT^u(Ã) = 0, because there are no fixed points over η. For u = 1, CT^u(Ã) on the component λ is Rj_∗(V(λ) ⊗ 𝓛_χ(y)), up to shift and twist. By 7.1 this is V(λ) ⊗ 𝓛_χ(x) with a rank-one factor from η that is trivial over C. So all CT^u(Ã), for all Borel subgroups B′ ⊃ S, are ULA. Now the argument of 2.5(1) applies. The cone of the map 𝔻(Ã) ⊠ Ã → Hom(p₁^∗Ã, p₂^!Ã) has zero constant terms for all pairs of Borel subgroups and all pairs (u₁, u₂). It is zero over η by the conservativity of constant terms on the Grassmannian. Over s suppose that it is nonzero, and let w be a cell of maximal dimension on which it is nonzero, for the group G × G. Take B′ from 2.3(4) and u = w̄. The prounipotent radical acts transitively on C_w, so the restriction of the cone to the preimage of C_w is constant in the direction of the affine space C_w. Its constant term CT^u at wT_k is therefore its restriction to wT_k, up to shift and twist. This is not zero, a contradiction. So Ã is ULA. By 1.3 it is determined by its restriction to η.

Convolution is a pushforward from LG ×^(L⁺𝓘) Fl_u, where the twisted product of A ∈ D(χ″, χ′) and B ∈ D(χ′, χ) descends along T, because the right equivariance of A cancels the left equivariance of B. For two moving legs use chains P_0, P_1, P_2 with trivializations of the T-torsors of P_1 and P_2 on s, modulo the action of T on the first one. Over η² they have the coordinates y_1 and y_2, and the twisted product contains the factor 𝓛_χ(y_1) ⊗ 𝓛_χ(y_2/y_1) = 𝓛_χ(y_2). So over the diagonal of η² the pushforward is Sat(V ⊗ V′) ⊠ 𝓛_χ(y). As in 5.1, the uniqueness of the ULA extension makes Z_χ monoidal. For V = 1 the sheaf lives on the component λ = 0, where y = x, and its nearby cycles are 𝓛_χ on T_k, the unit of D(χ, χ).

(2) Let one leg move and hold the other at s, as in 5.2. Over η both spaces of chains are Gr_G × Fl_u. Let h be the coordinate in Fl_u. If the step at c is first, it multiplies the trivialization on s by y, and the step at s is y⁻¹h. The sheaf is Sat(V) ⊠ (𝓛_χ′(y) ⊗ B(y⁻¹h)), and this descends to Sat(V) ⊠ B(h), by the left equivariance of B. If the step at s is first, with coordinate h_1, then h = h_1y. The sheaf is Sat(V) ⊠ (B(h_1) ⊗ 𝓛_χ(y)), and this is Sat(V) ⊠ B(h_1y), by the right equivariance. So both orders give Sat(V) ⊠ B over η. The twisted products are ULA by (1) and the local product structure 1.6(1). As in 5.2, take over η the identity times the sign ε, which is −1 if V and B both live on odd components and 1 otherwise. It extends to an isomorphism, and its value at s is c_(V,B). The proofs of the four properties are those of 5.2. In (3) the sheaf over η² is the fusion product of the two Satake sheaves with the factor 𝓛_χ(y). Over the open set O of 5.2 the isomorphism is the one constructed above, with Sat(V′) ⊠ 𝓛_χ(y′) at the second leg in place of B. It uses the left and the right equivariance of this sheaf. Over η these are the multiplicativity isomorphisms 𝓛_χ(t) ⊗ 𝓛_χ(y′) ≅ 𝓛_χ(ty′) and 𝓛_χ(y′) ⊗ 𝓛_χ(t) ≅ 𝓛_χ(y′t). By 1.3(2) they extend uniquely over Spd 𝒪_C, and at s the extensions are the two equivariance structures of Z_χ(V′). So over η × s the isomorphism is the one that defines c_(V,B) for B = Z_χ(V′).

(3) On D(χ, χ) only the cells with w̄χ = χ occur, by 7.2(1). On each of them the equivariant sheaves form the category D([∗/L⁺𝓘]), because the stabilizer in T_k × T_k is connected. So 4.2 and 4.3 hold for the objects J_(ν,χ): their proofs use the adjunctions for the cells, 4.1(3) and the invertibility, which 7.2 supplies. The statement 4.4(2) uses only the supports of convolutions with Δ_(t_(−λ)), which are the same as for χ = 1. By (2) with B = J_(−λ,χ) the object Z_χ(V) commutes with all J_(−λ,χ). So it is built from the J_(ν,χ). By the proof of (1), CT¹(Z_χ(V)) at ν is V(ν) ⊗ 𝓛_χ(x) in the degree of 5.3. So the pieces are J_(ν,χ) ⊗ V(ν), up to the choice of a root of −ϖ^♭ of order n. For F in P(Wak) of D(χ, χ) let Grad_ν(F) be the stalk of CT¹(F) at the lift of t_ν in 7.2(4), with the shift and the twist of 4.2(3). Its monoidal structure is that of 4.3(3), for the generators of 7.2(4).

*Monoidal structure and exchange.* Follow the proof of 5.3 with ω(V) = Grad(Z_χ(V)). Steps A, C and D are formal. They use the properties of c in (2), the filtration of Z_χ(V), the product of 4.3(3), the equality dim ω(V)_ν = dim V(ν) and the fact that the dominant λ generate X. All of this is available for D(χ, χ). So it remains to prove step B: for dominant λ and μ, Grad(c_(V_λ,J_(μ,χ))) sends v·g_μ to g_μ·v for v of weight λ. Put κ = λ + μ, and let P and P′ be the two pushforwards in (2) for B = J_(μ,χ).

- *Supports.* Let C_w be a cell that is open in the support of Z_χ(V_λ). Take B′ from 2.3(4) and u = w̄. As in (1), the constant term CT^u of Z_χ(V_λ) at wT_k is not 0. So u = 1 and w = t_ν for a weight ν of V_λ, and the cells of Z_χ(V_λ) have length at most ℓ(t_λ). The attractors and the repellers of α_1 are the preimages in Gr_u of those in Gr_𝓘, and the same holds for two legs. So the statements 2.2(1), 2.2(2) and 2.3(7) apply as in 5.3. The union of the repellers with value t_κ at s meets the supports of P and P′ only in the preimage of the section (λ, t_μ). This preimage is a torsor under T over Spd 𝒪_C. Over each of its points there is only one chain in the support, up to the action of T on the trivialization at the middle torsor.
- *A section.* In the first order take the step at c with the generator ξ_c^λ, that is, x = 1, and then the step at s with the lift ṫ_μ of t_μ. In the second order take the same two steps in the other order. All steps lie in the loop group of T, so both chains have the same end point. This gives a section of the preimage over Spd 𝒪_C. The restrictions of P and P′ to it are A ⊗ M and M ⊗ A, where A is the restriction of Ã to the point x = 1 on the component λ, and M is the stalk of J_(μ,χ) at ṫ_μ. By (1), A is constant of rank one over Spd 𝒪_C, in degree −⟨2ρ,λ⟩.
- *The isomorphism over η.* On the section y = λ(−ϖ^♭). Write B(h) for the stalk of B = J_(μ,χ) at h. The isomorphism of (2) uses the left equivariance 𝓛_χ(y) ⊗ B(ṫ_μ) ≅ B(yṫ_μ) for P and the right equivariance B(ṫ_μ) ⊗ 𝓛_χ(y) ≅ B(ṫ_μy) for P′. Here yṫ_μ = ṫ_μy. If y varies in T, both are isomorphisms of the same local systems of rank one on T. They agree at y = 1, where both are the identity, and T is connected. So they are equal. Hence over η the isomorphism P ≅ P′ on the section is ε times the exchange of the complexes A and M. The signs cancel as in 5.3, so it is a ⊗ m ↦ m ⊗ a over η, and by 1.2 also at s.
- *Comparison at s.* As in 5.3, the quotient map Z_χ(V_λ) → J_(λ,χ) ⊗ ω(V_λ)_λ and the normalization of 7.2(4) show that the product of the two stalks is the product of 4.3(3).

For exactness follow 5.4(1): the filtration exists for every Borel subgroup B′ ⊃ S, and Δ_(t_(−b),χ) ⋆ ∇_(t_a·w) and ∇_(t_a,χ) ⋆ Δ_(t_(−b)·w) are perverse, by the affine maps of 2.2(3).

(4) By 7.1, γ acts on the piece ν by a_ν(γ). The automorphisms of Z_χ(V) that preserve the filtration and act by 1 on its pieces form a unipotent group. A compact subgroup of it is pro-ℓ. Wild inertia is pro-p, and it acts by 1 on the pieces, so it acts trivially. Let I′ be the part of tame inertia of order prime to ℓ. The elements of I′ whose image in μ_n(k) is 1 act by 1 on the pieces, so they act trivially. So I′ acts through the finite group μ_n(k), whose order is invertible in Λ and whose characters have values in Λ. This gives the eigenspaces. They are stable under Z_ℓ(1), since tame inertia is commutative. The group Z_ℓ(1) maps to 1 in μ_n(k), because n is prime to ℓ. So it acts unipotently, and 5.5 applies to it. (5) The proof of 5.6 uses only 4.2, 4.3 and the properties in (2), (3) and (4). ∎

**The same theorem over a curve.** Replace Spd 𝒪_C by the base S̄ of 9.1, ϖ^♭ by the coordinate t(c), I_E by the group I_x of 9.1, and VS1.4 by 9.2. ULA extensions exist by 9.1, so the first part of the proof of (1) is not needed there, and the constant terms CT^u serve only for (3). The hypothesis of 9.2 is a linearized embedding, and the bundle Gr_u ×^T (ℙ¹)^r has one. For the i-th coordinate of T let L_i be the line bundle on Gr_𝓘 of the i-th G_m-torsor. The bundle is the fibre product over Gr_𝓘 of the ℙ(L_i ⊕ 𝒪). A bounded part of Gr_𝓘 has an ample line bundle 𝒪(1) that is linearized for the left action of a power of G_m, and L_i is linearized. For m large, L_i(m) ⊕ 𝒪(m) is generated by finitely many sections that span a representation of G_m, and it is ample. So ℙ(L_i ⊕ 𝒪) = ℙ(L_i(m) ⊕ 𝒪(m)) has an equivariant closed embedding into the projective space of a representation. The right action of T scales L_i, so it is also linear in this embedding. The Segre embedding gives the fibre product. The theorem holds for every n that is prime to ℓ and every algebraically closed field k in which n and ℓ are invertible. For k = ℂ, 10.2(4) and 10.3(4) give the versions with constructible sheaves and with D-modules. For D-modules, Z_χ(V) is the direct sum of the graded pieces of the V-filtration with index α ∈ [0, 1), and the summand of the pieces ν has e^(2πiα) = a_ν(γ₀) for the standard loop γ₀.

**Scope of the functor F.** The relations of Layer 8 are stated for χ = 1 only. For general χ the semisimple part in (4) is an additional structure, and the dual side must contain its centralizer.

**Checks.**

- *G = GL₂, V standard, n = 2, q odd.* Let χ be nontrivial on the first coordinate and trivial on the second. Then a_(1,0) and a_(0,1) are different, Z_χ(V) = J_(1,0,χ) ⊕ J_(0,1,χ), and n_V = 0. The cell of τ is the lifting of the reflection. It supports no object of D(χ, χ), because the reflection moves χ. So the point e of 5.7, where the two components meet, is invisible.
- *χ = (χ₁, χ₁) for GL₂.* Then Z_χ(V) is Z(V) twisted by the pullback of 𝓛_(χ₁) along the determinant. The two eigenvalues agree, and n_V ≠ 0.
- *Functions.* In the algebra of functions on GL₂(F_q((t))) that are biinvariant under the pro-p radical of the Iwahori subgroup, the sum of the two Bernstein elements for the weights (1,0) and (0,1), with the lifts ν(ϖ), is central. Up to the sign −1 and the factor |T(F_q)| from the sum over the characters, this is the trace function of the sum of Z_χ(V) over all χ with n = q − 1. For another lift of t_(1,0) the sum is not central in general. The multiplicative family of these Bernstein elements is SmoothRepresentationsOfLocalGroups §SR.1.5, *pro-iwahori-torus*; that target does not state the centrality.
- *G = T.* This is 7.1.

*Source:* [Fu](#source-fu), for twisted central sheaves in mixed characteristic, in conditional results; [LY20](#source-ly20) for Hecke categories with a character of the torus. The proof here does not use them.

*Needs:* §§1.3–1.4, 1.6, 2.3–2.5, 4.1–4.4, 5.1–5.6, 7.1–7.2; VStackSheavesAndLisseCategories §§VS1.1–VS1.2, VS1.4; GeometricSatakeAndFusion §§1.7–1.10.

## Layer 8: coherent sheaves on the Springer resolution

In this layer G is split over E, Λ = Q̄_ℓ, and X = X_∗(T) is the character group of T̂. B̂ ⊃ T̂ is the Borel subgroup of Ĝ for which the λ ∈ X⁺ are the highest weights, B̂⁻ is the opposite Borel subgroup, and Û is the unipotent radical of B̂⁻. The form ξ_λ of 5.6 is then fixed by Û.

### 8.1 The Springer resolution as a quotient

**Objects.** Ñ = Ĝ ×^(B̂⁻) Lie(Û) is the Springer resolution: its points are pairs of a Borel subgroup and an element of the nilpotent radical of its Lie algebra. Put 𝖦 = Ĝ × T̂. Let 𝒰 = Ĝ ×^Û Lie(Û), a T̂-torsor over Ñ. Let X̂ be the spectrum of the ring 𝒪(Ĝ/Û), and let 𝒴 ⊂ ĝ × X̂ be the closed subscheme of all (x, p) at which the vector field of x on X̂ vanishes.

**Theorem.**

1. *As a representation of 𝖦, 𝒪(Ĝ/Û) is the direct sum of V_λ ⊗ (−λ) over λ ∈ X⁺, where the inclusion of V_λ comes from ξ_λ. The product is given by the projections p_(λ,μ). This ring is finitely generated, and Ĝ/Û is an open subscheme of X̂.*
2. *The ideal of 𝒴 in 𝒪(ĝ × X̂) is generated by the coefficients of the maps V_λ → ĝ^∗ ⊗ V_λ that describe the action of ĝ. The preimage of Ĝ/Û in 𝒴 is 𝒰. So [Ĝ\Ñ] = [𝖦\𝒰] is an open substack of [𝖦\𝒴].*

*Proof.* (1) The decomposition and the product are ReductiveGroups Layer 10D, *Right-unipotent invariants, Cartan multiplication and the rank-one quotient*. Take the positive Borel subgroup there to be B̂⁻. Its simple module of highest weight −λ is V_λ^∗, with the highest line spanned by ξ_λ, and the Cartan inclusion there is the dual of p_(λ,μ). The monoid X⁺ is finitely generated, and p_(λ,μ) is surjective, so the ring is generated by finitely many V_(λ_i). Take the λ_i to generate X⁺. An element of Ĝ that fixes the point (ξ_(λ_i))_i preserves the line of every ξ_λ. For a regular λ the scheme-theoretic stabilizer of this line is B̂⁻, because the line defines a closed immersion of Ĝ/B̂⁻ into ℙ(V_λ^∗) (SchubertGeometry §3.5). The part in T̂ is killed by all λ_i, and these generate X, so it is 1. So the stabilizer is Û, and Ĝ/Û is an orbit in an affine space. An orbit is locally closed (ReductiveGroups Layer 3A), so it is open in its closure X̂.

(2) The vector field of x vanishes at p if and only if the derivation of x on 𝒪(X̂), followed by evaluation at p, is zero. The derivation on the summand V_λ is the action map. This gives the generators; it is enough to use λ = λ_i. On the orbit Ĝ/Û the vector field of x vanishes at gÛ if and only if x ∈ Ad(g)Lie(Û), as a scheme, because the characteristic is zero and the orbit map is smooth. This is 𝒰. The torus T̂ acts freely on 𝒰 with quotient Ñ. ∎

For λ ∈ X let 𝒪(λ) be the line bundle on [Ĝ\Ñ] that corresponds to the character λ of T̂ in 𝖦. It is the pullback of the line bundle L(λ) on Ĝ/B̂⁻ whose fibre at the base point is the character λ of B̂⁻ (SchubertGeometry §3.1). For λ ∈ X⁺ one has V_λ = H⁰(Ĝ/B̂⁻, L(λ)) (SchubertGeometry §3.2), and ξ_λ is the evaluation at the base point. So the evaluation of sections is a canonical map V_λ ⊗ 𝒪 → 𝒪(λ), and it is surjective, because L(λ) is globally generated (§3.1 there). The tautological element x of ĝ gives an endomorphism n^(taut)_V of V ⊗ 𝒪 for every V.

**Checks.**

- *GL₂.* Û is the group of matrices that fix the form ξ on V and a nonzero element of det(V)^∗. Ĝ/Û is the set of pairs of a nonzero form on V and a nonzero element of det(V)^∗, and X̂ is A² × G_m. The complement of the open orbit is {0} × G_m, of codimension 2.
- *Dimensions.* dim 𝒰 = 2·dim Û + rank, and dim Ñ = 2·dim Û. For GL₂ these are 4 and 2.
- *The point e.* The point (0, Û) of 𝒰 is fixed by the diagonal copy of T̂ in 𝖦. Its stabilizer in 𝖦 is the group of all (ut, t) with u ∈ Û and t ∈ T̂, which is isomorphic to B̂⁻. Its image in Ñ is x = 0 with the Borel subgroup B̂⁻.
- *𝒴 is larger than 𝒰.* Over the point 0 of A² for GL₂, every matrix x of trace 0 lies in 𝒴, not only nilpotent ones.

*Source:* [AB09](#source-ab09), Section 3, uses the same quotient description of the Springer resolution; [ABG04](#source-abg04) and [Bez03](#source-bez03) study coherent sheaves on it.

*Needs:* §5.6; SpringerResolutionAndCharacteristicCycles §§6.1–6.2, with B = B̂⁻; ReductiveGroups §§6.2, 7.1–7.4; ReductiveGroups Layers 3A, 10B, 10D; SchubertGeometry §§3.1, 3.2, 3.5.

### 8.2 Perfect complexes from free objects

**Theorem.**

1. *The objects V ⊗ 𝒪_𝒴, for V a finite-dimensional representation of 𝖦, are compact projective generators of quasi-coherent sheaves on [𝖦\𝒴]. Perf([𝖦\𝒴]) is their closure under finite colimits, shifts and direct summands.*
2. *There is a finite-dimensional representation W of 𝖦 inside the ideal of the complement of 𝒰 in 𝒴 such that W generates an ideal with the same zero set. Let K be the Koszul complex of W ⊗ 𝒪_𝒴 → 𝒪_𝒴. Restriction to 𝒰 identifies Perf([Ĝ\Ñ]) with the idempotent completion of the quotient of Perf([𝖦\𝒴]) by the thick subcategory generated by all K ⊗ V.*
3. *Let 𝒜 be the additive monoidal category of the objects V ⊗ 𝒪_𝒴. For every idempotent complete stable category 𝒟 with an exact monoidal structure, restriction to 𝒜 is an equivalence between exact monoidal functors Perf([𝖦\𝒴]) → 𝒟 and additive monoidal functors 𝒜 → 𝒟. Here a monoidal functor 𝒜 → 𝒟 is a functor of monoidal ∞-categories. Without the monoidal structures, restriction to 𝒜 is an equivalence between exact functors and additive functors.*

*Proof.* (1) Hom(V ⊗ 𝒪_𝒴, M) = (V^∗ ⊗ M)^𝖦 is exact in M and commutes with direct sums, because 𝒴 is affine and 𝖦 is linearly reductive in characteristic zero (SchemeAndStackFoundations §1.22a). If all these groups vanish, M = 0, since M is a union of finite-dimensional representations. (2) The ideal of the complement is stable under 𝖦 and finitely generated, so W exists. The complex K restricts to zero on 𝒰, because there W generates the unit ideal. Let M be a complex on [𝖦\𝒴] whose restriction to 𝒰 is zero, and suppose Hom(K ⊗ V, M[i]) = 0 for all V and i. Then K^∗ ⊗ M = 0 by (1). Now forget the action of 𝖦. On the affine scheme 𝒴 the Koszul complex K generates the complexes that are supported on the zero set of W (SchemeKTheoryOperations §3.2), and M is such a complex with no maps from any shift of K. So M = 0. Hence the compact objects K ⊗ V generate the kernel of restriction to 𝒰. This restriction is a localization with a fully faithful right adjoint, so by EnhancedDerivedSheaves §E5:presentability.3 (*indVerdierLocalization*) the compact objects of the target are the idempotent completion of the quotient of compact objects. On [𝖦\𝒰] the compact objects are the perfect complexes. Indeed 𝒰 is a quasi-compact open subscheme of an affine scheme and 𝖦 is linearly reductive, so cohomology on [𝖦\𝒰] commutes with direct sums. So 𝒪 is compact, and every perfect complex is compact because it is dualizable. Conversely the restrictions of the V ⊗ 𝒪_𝒴 are perfect and generate, so every compact object is a direct summand of a finite iterated extension of their shifts, and it is perfect. (3) By (1), Perf([𝖦\𝒴]) is the stable envelope of the idempotent completion of 𝒜. So the version without monoidal structures is the universal property of stable envelopes in GeneralAlgebraicKTheoryPartII §3.2. Apply it to one variable after the other. Then restriction is an equivalence between functors Perf([𝖦\𝒴])^m → 𝒟 that are exact in each variable and functors 𝒜^m → 𝒟 that are additive in each variable, for every m. A monoidal structure on a functor is given by natural transformations between functors of this kind, with their coherences, because both tensor products are exact in each variable. So it extends uniquely. For the classifying stack of a group the same extension is in GeometricSatakeAndFusion §4.24. ∎

**Checks.**

- *GL₂.* The complement of 𝒰 is the zero set of the two coordinates of the form on V. Here W = V ⊗ (character), and K has length 2: its terms are ∧²V, V and 1, tensored with 𝒪 and twisted.
- *T alone.* For Ĝ = T̂ one has 𝒰 = 𝒴 = T̂, W is the unit and K = 0. Perf([𝖦\𝒴]) is the category of perfect complexes of representations of T̂.
- The idempotent completion is necessary in general: for an open subscheme of a singular scheme, a perfect complex need not extend, although it is a direct summand of one that extends. This costs nothing here, since D_cons(Hk_s) is idempotent complete.

*Needs:* §8.1; GeneralAlgebraicKTheoryPartII §3.2; EnhancedDerivedSheaves §§E3.1, E5:abstract.3–E5:abstract.4, E5:presentability.1, E5:presentability.3; SchemeKTheoryOperations §3.2; DerivedModuleAlgebra §0.K.1; SchemeAndStackFoundations §§1.22–1.22a; ReductiveGroups §6.2.

### 8.3 The algebra of central endomorphisms

For V ∈ Rep(Ĝ) and ν ∈ X put Z(V, ν) = Z(V) ⋆ J_ν. This is a monoidal functor from Rep(𝖦) to P(Wak), with the monoidal structure that uses c_(V′,J_ν). Let 𝒞 be the category with objects the representations of 𝖦, whose morphisms from R to R′ are the morphisms Z(R) → Z(R′) that are compatible with the exchange isomorphisms for all Z(R″). Here the exchange isomorphisms are the images of the symmetry of Rep(𝖦).

**Theorem.**

1. *𝒞 is a symmetric monoidal category, and Rep(𝖦) → 𝒞 is symmetric monoidal. The morphisms n_V and f_λ belong to 𝒞.*
2. *There is a commutative algebra A with an action of 𝖦 such that Hom_𝒞(R, R′) = (R^∗ ⊗ R′ ⊗ A)^𝖦, compatibly with composition and tensor products.*
3. *The family n_V and the arrows f_λ define 𝖦-equivariant algebra morphisms 𝒪(ĝ) → A and 𝒪(X̂) → A. Together they factor through 𝒪(𝒴) → A.*
4. *So there is a unique symmetric monoidal functor F̃ from the category of the objects R ⊗ 𝒪_𝒴 to 𝒞 that is the identity on objects and sends n^(taut)_V to n_V and the canonical arrow V_λ ⊗ 𝒪 → 𝒪(λ) to f_λ.*

*Proof.* (1) Compatible morphisms are closed under composition and convolution, and the exchange is then natural in both variables, so it is a symmetry on 𝒞. The hexagons are 5.2(1), 5.2(2) and the symmetry of J. The exchange of J_ν and J_μ in this symmetry and the exchange c_(V,J_ν) both become the exchange of factors without a sign under Grad, by 4.1(1) and 5.3. The morphism n_V is compatible with c by 5.5(3), and with the exchange among the Z(V′) by 5.2(3) and naturality. The morphism f_λ is compatible with J_μ by 5.6(4) and with Z(V′) by naturality of c_(V′,B) in B.

(2) The regular representation 𝒪(𝖦) is the union of its finite-dimensional subrepresentations W_i. Put A = colim Hom_𝒞(1, W_i). It carries the action of 𝖦 from the second translation action, and the product of 𝒪(𝖦) and the symmetry of 𝒞 make it a commutative algebra. For a representation R, matrix coefficients identify R with the invariants of R ⊗ 𝒪(𝖦) for the action through R and one translation action; the other translation action becomes the action on R. Taking invariants is a projection to a direct summand, so Hom_𝒞(1, R) = (R ⊗ A)^𝖦. Every object of Rep(𝖦) has a dual, and symmetric monoidal functors preserve duals. This gives Hom_𝒞(R, R′) = Hom_𝒞(1, R^∗ ⊗ R′).

(3) By 5.5(3) the family n_V is a natural endomorphism of the functor Rep(Ĝ) → 𝒞 that satisfies the product rule. By (2) it is a family of elements of (End(V) ⊗ A)^𝖦, natural in V and with the product rule. These are the tensor derivations of TannakianCategories §1.4, for the Hopf algebra 𝒪(Ĝ) and the base A. By that section this is an element of (ĝ ⊗ A)^𝖦, and so an equivariant algebra morphism 𝒪(ĝ) → A. The arrow f_λ is an element of (V_λ^∗ ⊗ λ ⊗ A)^𝖦, that is an equivariant map V_λ ⊗ (−λ) → A. By 8.1(1) and the Plücker relations 5.6(2) the sum of these maps is an algebra morphism 𝒪(X̂) → A. The relation f_λ ∘ n_(V_λ) = 0 says that the generators of the ideal of 𝒴 in 8.1(2) go to 0. (4) By (2) for 𝒪(𝒴), morphisms from R ⊗ 𝒪_𝒴 to R′ ⊗ 𝒪_𝒴 are (R^∗ ⊗ R′ ⊗ 𝒪(𝒴))^𝖦. Map them by 𝒪(𝒴) → A. Uniqueness holds because 𝒪(𝒴) is generated by 𝒪(ĝ) and 𝒪(X̂). ∎

**Checks.**

- *G = T.* Here Z(λ) ⋆ J_μ = J_(λ+μ). So Hom_𝒞(1, (λ, μ)) is Λ for μ = −λ and 0 otherwise. This gives A = 𝒪(T̂), which is 𝒪(𝒴).
- *GL₂.* Equivariant elements: n corresponds to a matrix (n_ij) with entries in A and trace 0, f to a row (f₁, f₂), and the relation is the two equations f·n = 0. They imply det(n)·f = 0.
- *Commutativity needs 𝒞.* The algebra of all morphisms 1 → Z(R) in the Hecke category, without the compatibility, has no evident reason to be commutative. The proof uses the symmetry of 𝒞 at this point.

*Needs:* §§4.1, 5.2–5.3, 5.5–5.6, 8.1–8.2; TannakianCategories §1.4; ReductiveGroups §6.2; ReductiveGroups Layers 10B, 10D.

### 8.4 The functor F

**Theorem.** *Let G be split over E and Λ = Q̄_ℓ. There is an exact monoidal functor*

F: Perf([Ĝ\Ñ]) → D_cons(Hk_s)

*with monoidal isomorphisms F(V ⊗ 𝒪(ν)) ≅ Z(V) ⋆ J_ν that send the tautological nilpotent endomorphism of V ⊗ 𝒪 to n_V and the canonical arrow V_λ ⊗ 𝒪 → 𝒪(λ) to f_λ. F is unique with these data.*

*The image of F lies in Wak. The composite Grad ∘ F is, as an exact functor, the derived pullback along the morphism [T̂\e] → [Ĝ\Ñ], where e is the pair of x = 0 and the Borel subgroup B̂⁻.*

*Proof.* Compose F̃ of 8.3 with the inclusion of 𝒞 in P(Wak). The objects of P(Wak) are perverse, so there are no negative extensions between them, and P(Wak) is an ordinary additive category inside D_cons(Hk_s). So the composite is an additive monoidal functor from the category of the objects R ⊗ 𝒪_𝒴 to D_cons(Hk_s), with values in Wak. By 8.2(3) it extends uniquely to an exact monoidal functor F̃ on Perf([𝖦\𝒴]).

Uniqueness holds because the morphisms between the objects R ⊗ 𝒪_𝒴 are generated by the canonical arrows, the tautological endomorphisms and the morphisms of representations.

*The composite with Grad.* On R ⊗ 𝒪_𝒴 with R = V ⊗ ν, the composite Grad ∘ F̃ is V restricted to T̂, shifted by the weight ν. This is the restriction of R to the diagonal copy of T̂ in 𝖦, and that is the fibre of R ⊗ 𝒪_𝒴 at the T̂-fixed point ẽ = (0, Û) of 𝒰. The two functors agree on morphisms: n_V goes to 0, which is the value of x at ẽ, and f_λ goes to ξ_λ, which is the value of the canonical arrow at Û. These morphisms generate, by 8.3(4). So the two functors agree on the category 𝒜 of 8.2(3), and there they are monoidal: the objects go to P(Wak), where Grad has the monoidal structure of 4.3(3); on the factors Z(V) and J_ν this is the restriction to T̂ and the grading, by 5.3 and 4.1(1); and the monoidal structure of Rep(𝖦) → P(Wak) exchanges J_ν and Z(V′) by c_(V′,J_ν), which Grad sends to the exchange of factors, by the last statement of the theorem in 5.3. Both functors are exact on Perf([𝖦\𝒴]). So by the last statement of 8.2(3), Grad ∘ F̃ is the derived pullback along [T̂\ẽ] → [𝖦\𝒴]. The composite of [T̂\ẽ] → [𝖦\𝒰] with the isomorphism [𝖦\𝒰] = [Ĝ\Ñ] is the morphism of the theorem.

*Localization in families.* Let 𝓑 be a small ∞-category and 𝓔 → 𝓑 a cocartesian fibration with small fibres 𝓔_b. For each b let W_b be a class of morphisms of 𝓔_b that contains the equivalences, and let each transition functor 𝓔_b → 𝓔_b′ map W_b to W_b′. Then there is a cocartesian fibration 𝓔′ → 𝓑 with fibres 𝓔_b[W_b⁻¹] and a functor 𝓔 → 𝓔′ over 𝓑 that preserves cocartesian morphisms. For every cocartesian fibration 𝓓 → 𝓑, composition with 𝓔 → 𝓔′ is an equivalence from the functors 𝓔′ → 𝓓 over 𝓑 that preserve cocartesian morphisms to the functors 𝓔 → 𝓓 of this kind that invert the morphisms of all W_b in the fibres. *Proof.* By straightening, 𝓔 is a functor from 𝓑 to small ∞-categories. The condition on the W_b says that it lifts to a functor b ↦ (𝓔_b, W_b) to the ∞-category of pairs of a small ∞-category and a class of morphisms that contains the equivalences. The localization (𝓔_b, W_b) ↦ 𝓔_b[W_b⁻¹] is left adjoint to the functor that sends an ∞-category to the pair with the class of its equivalences. Compose with it, and let 𝓔′ be the unstraightening. An adjunction passes to the categories of functors from 𝓑. So natural transformations from b ↦ 𝓔_b[W_b⁻¹] to b ↦ 𝓓_b are the natural transformations from b ↦ (𝓔_b, W_b) to the pairs of 𝓓_b and its equivalences. This is the claim on the spaces of functors. With 𝓓^(Δ^n), the fibrewise functor category, in place of 𝓓 it gives the claim for the categories of functors. ∎ GeneralizedCohomology §2.11 supplies straightening and the localization of pairs with its universal property. It treats the localization in families only over finite pointed sets.

*Monoidal quotients.* Let 𝒫 be a small stable category with a monoidal structure that is exact in each variable, and let 𝒥 be a thick two-sided tensor ideal. Then 𝒫/𝒥 has a unique monoidal structure for which 𝒫 → 𝒫/𝒥 is monoidal, and exact monoidal functors on 𝒫/𝒥 are the same as exact monoidal functors on 𝒫 that vanish on 𝒥. To see this, describe the monoidal structure as a cocartesian fibration over the simplex category Δ^op, with fibre 𝒫^m over [m]. In 𝒫^m take the class of all m-tuples of morphisms with cones in 𝒥. The transition functors are made of projections, units and tensor products, and they preserve these classes, because 𝒥 is a two-sided ideal and the tensor product is exact in each variable. Localization commutes with finite products, so the localization of the fibre is (𝒫/𝒥)^m, and the maps to the m factors are still the projections. So the localization in families over Δ^op is again a monoidal category. A monoidal functor from 𝒫 to 𝒬 is a functor of the cocartesian fibrations over Δ^op that preserves cocartesian morphisms. So by the universal property above, the monoidal functors on 𝒫/𝒥 are the monoidal functors on 𝒫 that invert the morphisms with cone in 𝒥. For exact functors this is the claim. The symmetric case, with finite pointed sets in place of Δ^op, is GeneralizedCohomology §2.11.

*Descent to the open part.* The complex K of 8.2(2) restricts to 0 on 𝒰, and ẽ lies in 𝒰. So Grad(F̃(K ⊗ R)) = 0 for all R. The object F̃(K ⊗ R) lies in Wak, and Grad detects zero objects of Wak by 4.2(3). So F̃(K ⊗ R) = 0. Hence F̃ vanishes on the thick subcategory generated by the objects K ⊗ R. This subcategory is a two-sided tensor ideal, because Perf([𝖦\𝒴]) is symmetric monoidal and generated by the objects R ⊗ 𝒪_𝒴. So F̃ factors uniquely through the monoidal quotient. Since D_cons(Hk_s) is idempotent complete, the functor extends uniquely to the idempotent completion of the quotient, which is Perf([Ĝ\Ñ]) by 8.2(2). This is F. ∎

The last step is the point of the whole construction. The relations 5.6(2) and 5.6(3) hold on the affine scheme 𝒴, but 𝒴 contains points that do not belong to the Springer resolution. These points are invisible in the Hecke category, because the grading functor sees only the point ẽ and still detects everything.

**Checks.**

- *GL₂.* F sends 0 → 𝒪(0,1) → V ⊗ 𝒪 → 𝒪(1,0) → 0 to the filtration J_(0,1) → Z(V) → J_(1,0) of 5.7. It sends the tautological section 𝒪(1,0) → 𝒪(0,1) to the middle map of n_V. The section is nonzero, and the tautological endomorphism x of V ⊗ 𝒪 satisfies x² = 0, in agreement with n_V ≠ 0 and n_V² = 0.
- *G = T.* Ñ is a point, Perf([T̂\pt]) is the category of graded complexes, and F(ν) = J_ν.
- *F is not an equivalence.* For GL₂ the object Δ_s for the finite reflection is not in the image: its constant term at s ∉ X does not vanish, and the image of F lies in Wak.
- *The unit.* For V = 1 and λ = 0 all relations are trivial, F(𝒪) = Δ_e, and Grad(Δ_e) = Λ in weight 0.

*Source:* [AB09](#source-ab09), Section 3, for the construction in equal characteristic; [ALWY](#source-alwy), Proposition 5.7, for mixed characteristic. The extension from free objects and the descent along K are proved in 8.2 and here.

*Needs:* §§4.2–4.3, 5.1–5.3, 5.5–5.6, 8.1–8.3; EnhancedDerivedSheaves §§E5:abstract.3–E5:abstract.4, E5:presentability.3; GeneralizedCohomology §2.11, for straightening and the localization of pairs; SpringerResolutionAndCharacteristicCycles §6.2.

## Layer 9: the family over a curve

The first central sheaves were constructed over a curve. The point of modification moves on a smooth curve towards a point x at which an Iwahori structure is given. In this layer the ground field is any algebraically closed field, sheaves are étale sheaves on schemes, and the theorems of Layers 3 to 5, 7 and 8 are proved for this family. The method is to prove the properties P1 to P8 of 2.7.

**Setting for Layers 9 to 12.** k is an algebraically closed field of any characteristic, and ℓ is invertible in k. Y is a smooth connected curve over k, x ∈ Y(k), and t is a local coordinate at x. 𝒪_x is the henselization of the local ring at x, Y_(x) is its spectrum, K is its fraction field, and K̄ is a separable closure of K. S̄ is the spectrum of the integral closure of 𝒪_x in an algebraic closure of K. Its generic point is η, its closed point is s, and j, i are the inclusions. I_x is the group Gal(K̄/K). A *leg* over a k-scheme R is a morphism c: R → Y or R → S̄, with the divisor D_c ⊂ Y × R given by its graph. G is a split connected reductive group over k with T ⊂ B. The coefficient field Λ is algebraic over F_ℓ or Q_ℓ.

*Constructible* complexes over a finite ring Λ_n = 𝒪/ℓⁿ are perfect-constructible in Layers 9 to 12: they are locally constant with perfect stalks on the strata of a finite stratification. For a field the condition "perfect" is the condition that the stalks are bounded with finite-dimensional cohomology. For Λ algebraic over Q_ℓ, a constructible complex is obtained from a compatible system of perfect-constructible complexes over the rings 𝒪/ℓⁿ of a finite extension of Q_ℓ, by the limit over n, inversion of ℓ and extension of scalars. The *2-category of kernels* over a base S has as objects the separated S-schemes of finite presentation, and as morphisms from X to X′ the constructible complexes on X × X′. The composition uses pullback, tensor product and pushforward with compact support, and a complex A on X is a morphism from X to S. For coefficients killed by a power of ℓ, ClassicalAdicEtaleCohomology §5.6 constructs this 2-category and proves that A is universally locally acyclic if and only if this morphism is a left adjoint. That section does not treat ℓ-adic coefficients. For them the 2-category is formed in the same way, because the three operations are compatible with reduction modulo ℓⁿ, and *ULA* means by definition that the morphism is a left adjoint.

The group 𝓘 over Y is G outside x and the standard Iwahori group at x. An 𝓘-torsor on Y × R is a G-torsor on Y × R with a reduction to B on x × R. In the same way 𝒢 is G outside x and a parahoric group at x whose facet lies in the closure of the base alcove. The weight group is X = X_∗(T), and W̃ = X ⋊ W.

The coordinate t is étale near x, and it identifies the henselization of Y at x with that of A¹ at 0. Let c be one leg with values in S̄, possibly together with legs that are fixed at x. Near x the equation t(c) = 0 holds only at c = x. So t identifies the completion of Y × R along these legs with the completion of A¹ × R along their images. Hence for every statement that uses only such legs we may take Y = A¹ and x = 0. This covers the objects Z(V), the action of I_x on them and the isomorphisms c_(V,B). It does not cover two moving legs, because two different legs η → Y can have the same coordinate. For several legs, 9.3(1) compares Y with A¹ locally on Y^r.

### 9.1 Extension over the henselization

**Lemma (permanence).** *Let S be a quasicompact and quasiseparated scheme on which ℓ is invertible, let all spaces be separated and of finite presentation over S, and let the coefficients be as in the setting.*

- *ULA complexes are stable under every base change S′ → S.*
- *If f: X → X′ is a proper S-morphism and A on X is ULA, then f_∗A is ULA.*
- *If g: X″ → X is a smooth S-morphism and A on X is ULA, then g^∗A is ULA.*
- *If A₁ on X₁ is ULA over S₁ and A₂ on X₂ is ULA over S₂, then A₁ ⊠ A₂ is ULA over S₁ × S₂.*
- *Descent. Let g: X″ → X be a smooth surjective S-morphism, and let A be a constructible complex on X with coefficients killed by a power of ℓ. If g^∗A is ULA, then A is ULA.*
- *Descent with a lattice. Let 𝒪 be the ring of integers of a finite extension of Q_ℓ, and let A₀ be a constructible complex on X over 𝒪, that is, a compatible system of perfect-constructible complexes A_n over 𝒪/ℓⁿ. If g^∗A_1 is ULA, then A₀ is ULA, and so is every complex that is obtained from A₀ by inversion of ℓ and extension of scalars.*

*Proof.* Pullback along S′ → S is a 2-functor between the 2-categories of kernels, and a 2-functor preserves left adjoints. A composite of left adjoints is a left adjoint. Let [f^∗] be the constant sheaf on the graph of f, as a morphism from X′ to X, and let [f_!] be the same sheaf as a morphism from X to X′. For f proper, [f^∗] is left adjoint to [f_!]: the unit is the map Λ → f_∗Λ, and the counit is the restriction from X ×_(X′) X to the diagonal. By the projection formula, A ∘ [f^∗] is the kernel f_!A = f_∗A. This proves the second claim. For coefficients killed by a power of ℓ, the first claim is also in ClassicalAdicEtaleCohomology §5.6. For g smooth of relative dimension d, [g_!] is left adjoint to [g^∗](d)[2d]: the counit is the trace map g_!Λ(d)[2d] → Λ, and the unit is the class of the diagonal in X″ ×_X X″. This is Poincaré duality for g. The composite A ∘ [g_!] is the kernel g^∗A, which proves the third claim. For the last claim, pull A₁ and A₂ back to S = S₁ × S₂. The morphism A₁ ⊠ A₂ from X₁ × X₂ to S is the composite of A₁ ⊠ id, from X₁ × X₂ to X₂, and of A₂. The first one is a left adjoint, because the product with X₂ is a 2-functor.

*Descent.* For coefficients killed by a power of ℓ, ULA complexes are the constructible complexes that are locally acyclic after every base change (ClassicalAdicEtaleCohomology §5.6). Local acyclicity over S is the following condition. Let s̄ be a geometric point of S, let S_(s̄) be the strict localization, and let t̄ be a geometric point of S_(s̄). Let i be the inclusion of the fibre of X ×_S S_(s̄) over s̄, and let j be the projection from X ×_S t̄ to X ×_S S_(s̄). Then the map i^∗A → i^∗Rj_∗j^∗A is an isomorphism. By smooth base change its pullback along g is the same map for g^∗A, and g^∗ is conservative, because g is surjective. The same argument applies after each base change S′ → S. This proves the first claim on descent. For the second claim, A_1 is ULA by the first one. Local acyclicity is a condition on the underlying complexes, and it is stable under extensions. The triangles A_1 → A_n → A_(n−1) show that every A_n is locally acyclic after every base change, so A_n is ULA over 𝒪/ℓⁿ. The 2-category of kernels over 𝒪 is the limit of those over the rings 𝒪/ℓⁿ. The adjunction data of a left adjoint are unique up to a contractible choice, so a morphism in this limit is a left adjoint as soon as each component is one. Hence A₀ is ULA. Inversion of ℓ and extension of scalars are 2-functors, so they preserve left adjoints. ∎

For coefficients over Q_ℓ the last claim needs one lattice on X whose pullback is ULA. A ULA lattice on the cover X″ need not come from X. *Example:* let S = X be a nodal cubic curve. A complex on X that is ULA over S = X is locally constant. Let X″ be two copies of its normalization, glued in one point over the node and without the other two points over the node. The map X″ → X is étale and surjective. The sheaf on X with stalk Q_ℓ and monodromy ℓ around the loop becomes constant on X″, so it has a ULA lattice there. It has no ULA lattice on X, because ℓ is not a unit of Z_ℓ. It still has a constructible lattice on X, which is not locally constant at the node. EtaleCohomologyFoundations §F.4.5 has this sheaf as a check, with both statements on lattices.

For small v-stacks this calculus is in VStackSheavesAndLisseCategories §§VS1.1–VS1.2.

**Theorem.**

1. *S̄ is the spectrum of a valuation ring of rank one with an algebraically closed fraction field. For a scheme Z of finite type over k and a constructible complex M on Z, the complex M ⊠ Λ on Z × S̄ is ULA over S̄, and it is equal to Rj_∗ of its restriction to Z × η.*
2. *Let X be separated and of finite presentation over S̄. Restriction to X_η is an equivalence from ULA complexes on X to constructible complexes on X_η, with inverse Rj_∗. So Ψ = i^∗Rj_∗ takes constructible complexes on X_η to constructible complexes on X_s.*
3. *Let X be separated and of finite presentation over S̄^J, for a finite set J of legs. If A on X is ULA over S̄^J, then A is equal to Rj_∗ of its restriction to the preimage of η^J.*
4. *Ψ commutes with proper pushforward and with smooth pullback, and with exterior products in the sense of 1.4(4). If X and A are defined over Y_(x) and K, the group I_x acts continuously on Ψ(A), and all these isomorphisms are equivariant.*

*Proof.* (1) The integral closure of a henselian discrete valuation ring in an algebraic closure of its fraction field is a valuation ring with value group Q. Over the field k every constructible complex is ULA, and the ULA property is stable under the base change S̄ → Spec k. This gives the first claim, and the second one is (2) for this complex. (2) For perfect-constructible complexes with coefficients killed by a power of ℓ this is the theorem of ClassicalAdicEtaleCohomology §5.6 on ULA complexes over a valuation ring with algebraically closed fraction field. The inverse functors Rj_∗ for the rings 𝒪/ℓⁿ are compatible with reduction, because Rj_∗ commutes with the tensor product with a perfect complex. So the limit over n of the extensions of a generic lattice is a dualizable complex over 𝒪, and it stays dualizable after inversion of ℓ. This gives an extension of each constructible complex on X_η with coefficients that are algebraic over Q_ℓ. Conversely let A be ULA with such coefficients and let f: X → S̄ be the structure map. A dualizable object satisfies the projection formula A ⊗ f^∗Rj_∗Λ ≅ Rj_∗j^∗A, and Rj_∗Λ = Λ on S̄. So A ≅ Rj_∗j^∗A. This does not need a lattice in A that is ULA. The restriction of a ULA complex to s is constructible, since it is ULA over s. (3) First let X = S̄^J and A = Λ, and let j₁ be the inclusion of the locus where the first leg is in η. The remaining factor S̄^(J−1) is a limit of smooth affine k-schemes Z with affine transition maps. For each Z the claim Rj_(1∗)Λ = Λ is (1). Pushforward along the quasicompact map j₁ commutes with this limit. So Rj_(1∗)Λ = Λ. The rest of the proof is that of 1.3: a ULA complex is dualizable over the base, so it satisfies the projection formula, and one leg is moved after the other. (4) By the lemma, pushforward along a proper map, pullback along a smooth map and the exterior product of ULA extensions are ULA, so by (2) they are the extensions of their restrictions to the generic fibre. For X over the trait Y_(x) and finite coefficients these compatibilities, the constructibility of Ψ and the action of I_x are in LefschetzPencilsAndVanishingCycles §§0.5–0.8. In general the action of I_x is functorial in K̄, and it is continuous because a constructible complex with finite coefficients on X_η is defined over a finite extension of K. ∎

**Corollary (descent over S̄, all coefficients).** *Let g: X″ → X be a smooth surjective morphism of separated schemes of finite presentation over S̄, and let A be a constructible complex on X, with coefficients as in the setting. If g^∗A is ULA over S̄, then A is ULA over S̄.*

*Proof.* The complex A′ = Rj_∗j^∗A is ULA by (2), so it is constructible. By smooth base change g^∗A′ = Rj_∗j^∗g^∗A, and this is g^∗A by (2). So the pullback along g of the map A → A′ is an isomorphism. Its cone is a constructible complex whose pullback along the surjective map g is 0, so the cone is 0. Hence A = A′ is ULA. ∎

*Constructibility is local for smooth covers.* Let κ be an algebraically closed field, X of finite type over κ and g: X″ → X a smooth surjective morphism of finite type. *If A is a bounded complex on X with coefficients in Λ and g^∗A is constructible, then A is constructible.* *Proof.* The smooth surjection g has a section over an étale cover U → X with U of finite type. The pullback of A to U is the pullback of g^∗A along this section, so it is constructible. Hence we may assume that g is étale. For Λ algebraic over F_ℓ the claim is the étale descent of constructible sheaves (EtaleCohomologyFoundations §F.0.1). Let Λ be a finite extension of Q_ℓ. The cohomology sheaves of g^∗A are lisse on a dense open subset of X″, and the image of this subset is open and dense in X. Lisse sheaves descend along étale covers (EtaleCohomologyFoundations §F.4.5). So by noetherian induction X has a finite stratification on which the cohomology sheaves of A are lisse. By the same section of that roadmap A then has a constructible lattice, so it is constructible. Let Λ be infinite over Q_ℓ. The group Hom between constructible complexes commutes with extension of scalars. So the descent isomorphisms of the cohomology sheaves of A, and then the connecting maps between these sheaves, are defined over a finite extension of Q_ℓ, and A is defined over it too. ∎ *Consequence:* in the corollary it is enough that A is bounded and that g^∗A is ULA. Indeed j^∗A is then constructible by this statement over κ, an algebraic closure of K, so Rj_∗j^∗A is ULA by (2). The proof of the corollary shows that it is equal to A.

A complex on a stack over S̄ is called ULA if its pullback to a smooth atlas is ULA. By the lemma and the corollary this does not depend on the atlas.

**Hecke categories.** Let H be the positive loop group of 𝒢 along the legs, and let Z be a bounded closed subspace of a space of modifications, stable under H. As in 1.3, H acts on Z through a smooth quotient H_m of jets, and the kernels of H_m′ → H_m are iterated extensions of vector groups. Define D(H\Z) as the limit of the categories D(H_m^n × Z) over the simplicial scheme of the action. It does not depend on m, because the classifying stack of a vector group has the étale cohomology of a point, so pullback from H_m\Z to H_m′\Z is an equivalence. This definition works over every algebraically closed field k. All statements of the theorem hold for D(H\Z), because the functors commute with smooth pullback and so with the limit. D_cons(Hk_s) is the category of bounded objects with constructible pullback to Fl.

*Lattices.* Let Λ be algebraic over Q_ℓ, let κ be k or an algebraic closure of K, and let H\Z be as above over κ, with finitely many orbits whose stabilizers are connected. *Every bounded object of D(H\Z, Λ) with constructible pullback to Z comes from an object over the ring of integers 𝒪 of a finite extension of Q_ℓ.* To see this, use the recollement triangles for the orbits. An object supported on one orbit is a complex on the classifying stack of a connected group. Its cohomology sheaves are constant, so it is an iterated extension of shifts of Λ. So every object is an iterated extension of shifts of the objects j_(w!)Λ, and these have the lattices j_(w!)𝒪. For two objects A₀ and B₀ over 𝒪, the group Hom(A₀, B₀) becomes the group for Λ after inversion of ℓ and extension of scalars. So a power of ℓ times the connecting map of a triangle comes from a map of the lattices, and the third object has a lattice too. For the categories D(χ′, χ) of 7.2 use the objects Δ_(w,χ) in place of j_(w!)Λ. *Consequence:* let A be a bounded ULA object over S̄ on a stack H\Z of this kind. Its generic fibre has an equivariant lattice, and Rj_∗ of this lattice is a ULA lattice of A, by (2). For an object over s take κ = k, since every constructible complex is ULA over the field k. So the last claim of the lemma applies to twisted products of such objects.

**Checks.**

- For Z a point, (1) says RΓ(η, Λ) = Λ. For Y_(x) in place of S̄ this fails, since H¹(K, F_ℓ) = F_ℓ.
- In characteristic p the group I_x has a large wild part. It acts nontrivially on Ψ of an Artin–Schreier sheaf in the coordinate 1/t. In 9.4 the wild part acts trivially, because the action on the central sheaves is unipotent.
- *Collision of two legs.* Two legs c, c′ in η over a scheme R collide where the two morphisms R → Y are equal. Let k(Y) be the function field of Y. The field K is a separable algebraic extension of k(Y), so K̄ is a separable closure of k(Y). So the collision locus is Γ₀ = η ×_(Spec k(Y)) η, the preimage of the diagonal under η² → (Spec k(Y))². It is the union of the graphs of the elements of Gal(K̄/k(Y)), because c and γ(c) are the same leg on Y for each γ in this group.
- *Γ₀ is larger than the union of the graphs of I_x.* Let Y = A¹, x = 0, and let 2 be invertible in k. The henselization of k[t] at 0 contains a square root u of 1 + t. An element γ of Gal(K̄/k(t)) with γ(u) = −u does not lie in I_x, because u ∈ K. The legs c and γ(c) have the same coordinate t, so they collide on Y.
- *No Frobenius translate.* Over a curve, two legs collide only where they are equal as maps to Y. So the open set U of 2.7 is all of η².
- *Γ₀ has empty interior.* Up to a universal homeomorphism, η² is a cofiltered limit of finite étale covers of (Spec k(Y))² with surjective transition maps. So the map η² → (Spec k(Y))² is open. The scheme (Spec k(Y))² is the spectrum of a localization of the integral domain k(Y) ⊗_k k(Y), and its diagonal is a proper closed subset. So the diagonal has empty interior, and Γ₀ has empty interior too.

*Source:* [HS23](#source-hs23) and [LZ19](#source-lz19) for ULA sheaves and nearby cycles over general bases; [Ill06](#source-ill06) for vanishing cycles over such bases. The input here is the supplier section named below.

*Needs:* §§1.3–1.4, 2.7; ClassicalAdicEtaleCohomology §5.6; LefschetzPencilsAndVanishingCycles §§0.5–0.8; EtaleCohomologyFoundations §§F.0.1, F.2.1–F.2.4, F.2.6–F.2.7, F.3, F.4.1–F.4.6, F.5; AdicCoefficientsAndComparisons §L0.

### 9.2 Hyperbolic localization over a base

Constant terms need Braden's theorem for schemes over S̄ and over S̄^r. This section proves it over every base, for quasi-projective schemes with a linear action. All pushforwards f_! are for separated morphisms of finite presentation.

**Setting.** In this section X denotes a scheme. S₀ is a quasicompact and quasiseparated scheme on which ℓ is invertible. 𝓔 = ⊕ 𝓔_n is a finite direct sum of vector bundles on S₀, where G_m acts on 𝓔_n with weight n. X is a quasicompact open G_m-stable subscheme of a closed G_m-stable subscheme of the projective bundle ℙ(𝓔) of lines in 𝓔. Its fixed locus X⁰ is the disjoint union of the X ∩ ℙ(𝓔_n). The attractor X⁺ is the disjoint union of the locally closed subschemes X⁺_n of points with limit in X⁰_n as the parameter tends to 0, and X⁻ is the attractor for the inverse action. So there are maps q^±: X^± → X⁰ and p^±: X^± → X. A complex on X is *monodromic* if it is obtained by finite colimits and direct summands from complexes that are equivariant for the action composed with a ↦ a^N, for some N that is invertible on S₀ and in Λ.

**Theorem.**

1. *For A monodromic on X there is a natural isomorphism q⁻_∗p⁻^!A ≅ q⁺_!p⁺^∗A. Denote it by CT(A).*
2. *CT commutes with pullback along every morphism S₀′ → S₀. It commutes with pushforward along every quasicompact and quasiseparated morphism S₀′ → S₀, for complexes that are monodromic for an N that is invertible on S₀.*
3. *If X is open in X′ as above, then CT(A′)|_(X⁰) = CT(A′|_X).*

*Proof.* (3) Let y be a point of X′ whose limit lies in X. The orbit map extends to A¹ → X′. The preimage of X is open, stable under G_m, and contains 0, so it is A¹. Hence the attractor of X⁰ in X′ lies in X, and the same holds for the inverse action. This gives (3), and it reduces (1) to closed subschemes: extend A by its direct image. For a closed subscheme of ℙ(𝓔), attractors are the intersections with the attractors of ℙ(𝓔), and base change along the closed immersion reduces (1) to X = ℙ(𝓔).

*The comparison map.* Fix n and write F = ℙ(𝓔_n). Put 𝐅 = p⁻_!q⁻^∗, 𝐆 = q⁻_∗p⁻^! and 𝐇 = q⁺_!p⁺^∗, functors between D(F) and D(X). 𝐆 is the right adjoint of 𝐅. The intersection of X⁺_n and X⁻_n is F, so base change gives 𝐇𝐅 = id. Define 𝐆 = 𝐇𝐅𝐆 → 𝐇 by the counit of the adjunction. This map is compatible with restriction to stable open subschemes. The charts of ℙ(𝓔) where one coordinate of 𝓔_n is invertible are stable, they cover F, and they contain the attractors of their fixed points. So it is enough to prove that the map is an isomorphism for X = M × V₊ × V₋. Here M is a scheme over S₀ with trivial action, V₊ is an affine space on which G_m acts with positive weights a_i, and V₋ is one with negative weights −b_i.

*The specialization.* On this X define for t ∈ A¹ the maps

g₁(m, x₊, x₋, t) = (m, x₊, t·x₋), g₂(m, x₊, x₋, t) = (m, t·x₊, x₋),

where t·x₊ has the coordinates t^(a_i)x_(+,i) and t·x₋ has the coordinates t^(b_i)x_(−,i). For t ≠ 0, g₂ is g₁ followed by the action of t. Put 𝒦 = (g₂, t)_!g₁^∗A on X × A¹. Its fibre at t = 1 is A. Over t ≠ 0, 𝒦 is the pullback of A along the map (y, t) ↦ t⁻¹y. Its fibre at t = 0 is 𝐅𝐇(A): here g₁ is the projection to M × V₊, g₂ is the projection to M × V₋, and X is their fibre product over M.

Let r: X × A¹ → X be the projection. *The map r_∗𝒦 → 𝒦₀ is an isomorphism.* Its fibre is r_∗ of the extension by zero of 𝒦|_(t≠0). If A is equivariant, 𝒦|_(t≠0) is the pullback of A along r, so its extension by zero is the fibre of r^∗A → i_(0∗)A, and r_∗ of this fibre is 0 by homotopy invariance r_∗r^∗A = A. If A is equivariant for the action composed with a ↦ a^N, this argument applies after pullback along t ↦ t^N, and 𝒦|_(t≠0) is a direct summand of the pushforward of its pullback, because N is invertible in Λ. The claim passes to finite colimits and direct summands.

Define ε_A: 𝐅𝐇(A) = 𝒦₀ ≅ r_∗𝒦 → 𝒦₁ = A. It is natural in A.

*Two identities.* First let A = 𝐅(N). Then A is supported on x₊ = 0 and does not depend on x₋. So g₁^∗A = r^∗A, and g₂ is r on its support. Hence 𝒦 = r^∗A, and ε_A is the identity under 𝐇𝐅 = id. Second, apply 𝐇 to 𝒦. The stalk of 𝐇(𝒦_t) at m is the cohomology with compact support of the points (x₊, x₋) with g₂(m, x₊, x₋, t) ∈ M × V₊, that is, with x₋ = 0, and the coefficients are A(m, x₊, 0). This does not depend on t. So the family 𝐇(𝒦) over A¹ is constant with value 𝐇(A). The map 𝐇(r_∗𝒦) → 𝐇(𝒦₀) factors through r_∗𝐇(𝒦), and so 𝐇(ε_A) is the specialization of this constant family from 0 to 1, that is, the identity.

So the unit id = 𝐇𝐅 and ε satisfy the two triangle identities. Hence 𝐇 is a right adjoint of 𝐅 on monodromic objects: N ↦ 𝐅(N) and A satisfy Hom(𝐅N, A) = Hom(N, 𝐇A) through 𝐇. By the definition of the map 𝐆 → 𝐇, composition with it is this bijection, for every N ∈ D(M). So 𝐆 → 𝐇 is an isomorphism. This proves (1).

(2) The form q⁺_!p⁺^∗ commutes with pullback by base change, and the form q⁻_∗p⁻^! commutes with pushforward by adjunction from base change. Pullback preserves monodromic complexes. Pushforward does so if N is invertible on S₀. Over a field k this holds for every N that is invertible in k. ∎

**Other forms of the theorem.** VStackSheavesAndLisseCategories §VS1.4 proves Braden's theorem for small v-stacks; it does not cover schemes. SheafTheoreticSmithTheory §6.1 proves the comparison on bounded Schubert pieces over a field, with integral and modular coefficients. KloostermanSheavesAndBesselIsocrystals §1.2 treats arithmetic D-modules. The theorem here is for étale sheaves on schemes over an arbitrary base S₀.

The idea of the family 𝒦 is this. At time 1 a point is the pair of its two coordinates. At time 0 the two coordinates have forgotten each other, and the family passes from one situation to the other along the orbits of G_m, on which A is constant.

**Checks.**

- *The plane.* For weights 1 and −1 and A = Λ, both sides are Λ(−1)[−2], as in 1.4.
- *A nonmonodromic sheaf.* For the skyscraper at (1, 0) in the plane, 𝐇(A) = Λ and 𝐆(A) = 0. The proof fails at the isomorphism r_∗𝒦 → 𝒦₀. At a point (x₊, 0) with x₊ ≠ 0, 𝒦 is nonzero only at the time t = x₊. So r_∗𝒦 is nonzero there and 𝒦₀ is 0.
- *Proper maps.* The functor CT need not commute with proper pushforward when several fixed components map to one: see the check in 4.3.

*Source:* [Bra03](#source-bra03) and [DG14](#source-dg14); the latter constructs the unit and counit by a family of this type. [Ric19](#source-ric), Theorem 2.6, treats spaces over a base. [Dri13](#source-dri13) treats attractors for general algebraic spaces. The proof above is complete for linear actions.

*Needs:* EtaleCohomologyFoundations §§F.2.1–F.2.2, F.2.6–F.2.7; EtaleDualityAndPerverseSheaves §§2.1–2.2; ClassicalAdicEtaleCohomology §5.6.

### 9.3 Modifications on a curve

For legs c_1, …, c_r over R let D be the sum of their divisors in Y × R. Let Gr_(𝒢,r), G̃r_r, m, H̃k_r and Hk_r be defined as in 1.6, with B⁺_D the completion of the functions on Y × R along D. By gluing along D, a torsor on this completion with a trivialization outside D is the same as a 𝒢-torsor on Y × R with a trivialization outside D.

**Convention.** Étale sheaves do not change under universal homeomorphisms. So bounded parts are taken with their reduced structure, and a closed subspace is given by its geometric points.

**Theorem.**

1. *Gr_𝓘 is an increasing union of closed subschemes that are projective over Y. Over Y∖x it is the affine Grassmannian of G, and its fibre at x is Fl. It is a closed subspace of the space Q of modifications at c of the trivial G-torsor, together with a reduction to B of the modified torsor at x. Over Y∖x, Q is Gr_G × G/B, and Gr_𝓘 is Gr_G × {B}. The fibre of Q at x is Fl.*
2. *All statements of Theorem 1.6 hold over Y^r and S̄^r, with projective in place of proper and spatial, and with bounded ULA objects over S̄.*
3. *On every bounded part of Gr_(𝒢,r) and G̃r_r the action of T is linear for a projective embedding over the base. So 9.2 applies to cocharacters of T.*
4. *For a regular cocharacter that is dominant for B the fixed points on Gr_𝓘 over S̄ are a section for each λ ∈ X, given by the modification λ(t − t(c)), and an isolated point over s for each w ∈ W̃∖X. The attractors over s are the orbits S_w.*

*Proof.* (1) For Y = A¹ and any number of legs, SheafTheoreticSmithTheory §3.0 proves that Gr_G is an increasing union of projective schemes over the space of legs. In general, let (y_1, …, y_r) be a point of Y^r. Choose a function t on a neighbourhood of the points y_i in Y that is étale and takes different values at different y_i. In a neighbourhood of (y_1, …, y_r) two legs c_i and c_j are equal as soon as t(c_i) = t(c_j). So t induces an isomorphism from the completion of Y × R along the legs c_i to the completion of A¹ × R along the legs t(c_i), and Gr_G over this neighbourhood is the pullback of Gr_G for A¹. The space Q is the bundle of flags in the fibre at x of the universal torsor, so it is a union of projective schemes too. The locus over Y∖x where the flag is the given flag is closed over Y∖x. Its closure in Q together with the fibre at x is a closed subset. The fibre of Q at x classifies G-modifications at x with a flag, that is, Fl. An 𝓘-modification at c is a point of Q whose flag agrees with the given one outside D. This condition is empty at c = x and it is the stated one at c ≠ x. So the geometric points of Gr_𝓘 are those of the closed subset.

(2) The proof of 1.6 applies with the following replacements. Torsors under 𝒢 over B⁺_D are étale-locally trivial, since 𝒢 is smooth and D → R is finite: a section over the closed fibre lifts over a strictly henselian base, and it spreads by the smoothness of the Weil restriction along the infinitesimal neighbourhoods of D. This gives (1), (2) and (4) of 1.6 for 𝓘. For a general parahoric 𝒢 the closed embedding into GL_n with quasi-affine quotient of ReductiveGroupsPartII §RG2.3.1 exists over a neighbourhood of x, and Gr_𝒢 is locally closed in Gr_(GL_n). The map Gr_𝓘 → Gr_𝒢 is an isomorphism over Y∖x and the projection Fl → Fl_𝒢 at x. It is surjective, so bounded parts of Gr_𝒢 are proper over Y and closed in Gr_(GL_n). The same covering argument as in 1.6(3) treats r legs. In (4) of 1.6 use 9.1 in place of 1.3, and the lemma of 9.1 for exterior products and proper pushforward of ULA complexes. The twisted product is an exterior product only after an étale cover of a bounded part of G̃r_r. It is ULA by the two descent claims of the lemma: for Λ algebraic over Q_ℓ each A_i has a ULA lattice by the paragraph on lattices in 9.1, and the twisted product of these lattices is a lattice on G̃r_r whose pullback to the cover is ULA. For 𝒢 = G and Y = A¹ the spaces with several legs, their diagonals and their products over disjoint legs are in SheafTheoreticSmithTheory §3.0. (3) Let G → GL(V) be a closed embedding. Consider a modification of the trivial bundle V ⊗ 𝒪 along D such that it and its inverse have poles of order at most b. It is an 𝒪-submodule between V(−bD) and V(bD). So it is a point of a Grassmannian of the vector bundle V ⊗ 𝒪(bD)/𝒪(−bD) on the space of legs, and the condition that the subspace is stable under 𝒪 is closed. The quotient GL(V)/G is affine, so Gr_G is closed in Gr_(GL(V)), by the argument in 1.6(3). For a chain, apply this to each of the torsors P_1, …, P_r. T acts linearly on V, so it acts linearly on these vector bundles, on their Grassmannians in the Plücker embedding, and on the flag bundles. (4) At c = x this is the argument of 2.3, with the cells of Fl from SheafTheoreticSmithTheory §3.0. It uses only the Iwasawa decomposition of G(k((t))) and holds for every algebraically closed k. Over Y∖x the fixed points are Gr_T, the discrete set X_∗(T). The section of λ is the T-torsor with the modification λ(t − t(c)), and its value at t(c) = 0 is the class of λ(t). ∎

**Checks.**

- *G = G_m.* Gr_(𝒢,1) has one copy of Y for each λ ∈ Z, the line bundle 𝒪(λ·c). With two legs the map m adds the integers, and it is an isomorphism over c_1 ≠ c_2.
- *Nilpotents.* For an 𝓘-modification the flag must agree with the given flag only after inversion of t(c). For rings R in which t(c) is nilpotent or a zero divisor this is not a closed condition. This is the reason for the convention on reduced structures.
- *Several legs at x.* If all legs are at x, G̃r_r is Fl ×̃ ⋯ ×̃ Fl for the loop groups R ↦ G(R((t))).

*Source:* [Gai01](#source-gai01), Section 2, for the space Q over a curve; [Zhu17b](#source-zhu17b) for affine Grassmannians over curves; [BL95](#source-bl95) for the gluing along a divisor.

*Needs:* R3–R5; §§1.6, 2.2–2.3, 9.1–9.2; SheafTheoreticSmithTheory §3.0; ReductiveGroupsPartII §§RG2.3.1, RG2.4.1–RG2.4.4.

### 9.4 Central sheaves over a curve

**The Satake equivalence.** Over Y∖x the coordinate t identifies the completions along c with k[[t − t(c)]], so a sheaf on [L⁺G\Gr_G] gives a sheaf on Hk over η. SheafTheoreticSmithTheory §3.1 proves the Satake equivalence with its fusion symmetry over every separably closed field in which ℓ is invertible, with coefficients in an algebraic closure of F_ℓ and in its ring of Witt vectors. If k is an algebraic closure of F_q, GlobalShtukasAndFunctionFieldLanglands §§1.9 and 1.14 prove it for ℓ-adic fields and for their rings of integers. For general k the field Λ is treated as follows. For Λ = Q_ℓ take the category of perverse sheaves that have a lattice. Its simple objects are the intersection complexes of the orbits, with endomorphisms Q_ℓ, and the total cohomology with its grading by constant terms is a fibre functor to X-graded vector spaces over Q_ℓ. After extension of scalars to the fraction field of the Witt vectors it is the category of representations of Ĝ. So its Tannakian group is a reductive group over Q_ℓ that becomes Ĝ and that contains the split torus T̂ as a maximal torus. A split reductive group is determined by its root datum, so the group is Ĝ. Every field algebraic over Q_ℓ follows by extension of scalars. A field algebraic over F_ℓ is treated in the same way: the category of equivariant perverse sheaves with its total cohomology is defined over F_ℓ, its Tannakian group becomes Ĝ over the algebraic closure and contains the split torus T̂, so it is a split reductive group with the root datum of Ĝ. As before, the commutativity constraint is the one with the sign that makes total cohomology symmetric.

**Theorem.** *The family Gr_𝒢 over S̄, with the group I_x, with Γ₀ = η ×_(Spec k(Y)) η and with U = η², has the properties P1 to P8 of 2.7. So the following hold for every algebraically closed field k in which ℓ is invertible.*

1. *Z_𝒢(V) = Ψ(Sat(V)) defines an exact monoidal functor to perverse sheaves on Hk_𝒢 at x. At Iwahori level there are isomorphisms c_(V,B) with the properties of 5.2, and convolution with Z(V) is exact.*
2. *Z(V) has the filtration with pieces J_ν ⊗ V(ν) for ν ∈ X_∗(T), and Grad ∘ Z is isomorphic to the restriction to T̂ as a monoidal functor. The exchange with J_μ has the property of 5.3.*
3. *I_x acts on Z(V) unipotently through its quotient Z_ℓ(1). If Λ is algebraic over Q_ℓ, the action is exp(t_ℓ(γ)·n_V), and n_V and the arrows f_λ have the properties of 5.5 and 5.6.*
4. *If k is an algebraic closure of F_q and Y, x, t, T ⊂ B ⊂ G are defined over F_q, the trace function of Z(V) is the central element of 6.1.*
5. *For Λ = Q̄_ℓ there is the functor F of 8.4 from Perf([Ĝ\Ñ]) to D_cons(Hk_s), with the same properties. The theorem 7.3 holds with n prime to the characteristic of k and to ℓ.*

*Proof.* P1 and P2 are 9.1 and 9.3(2). The map Gr_𝓘 → Gr_𝒢 is projective on bounded parts, and both spaces are the Grassmannian of G over Y∖x. P3 is 9.3(2); a leg in η is disjoint from s, because t(c) is invertible. P4: constant terms and Braden's hypothesis are 9.2 with 9.3(3) and 9.3(4). The value of the section (λ, w) follows from 9.3(2), as in 2.7. The statement 2.3(7) has the same proof, with affine spaces over k in place of their perfections.

P5: over (Y∖x)² the two orders of two Satake sheaves are isomorphic by the fusion theorem, and outside the diagonal Δ of (Y∖x)² the isomorphism is ε times the identity. For Y = A¹ this is the theorem for powers of A¹. The general case follows. Make Y smaller, so that t: Y → A¹ is étale. Let O₁ ⊂ (Y∖x)² be the set of pairs with c = c′ or t(c) ≠ t(c′). It is open, because Δ is open and closed in Y ×_(A¹) Y. Over O₁ the completions along the two legs are pulled back from A¹, so the isomorphism is defined there. Outside Δ take ε times the identity. The two isomorphisms agree over O₁∖Δ, so they glue over (Y∖x)². Pull this back to η². The preimage of Δ is Γ₀, by the check in 9.1, and there the isomorphism is Sat(σ). Morphisms between Satake sheaves over η² are determined by their restriction to η²∖Γ₀, by the argument in 5.2(3): constant terms are locally constant on (Y∖x)², and Γ₀ has empty interior by 9.1.

P6: I_x acts on K̄, the sheaves Sat(V) are defined over Y∖x, and on their constant terms the monodromy is trivial, because they are the constant sheaves V(λ) on the sections λ. If k has characteristic p > 0, the wild part of I_x is a pro-p group and the tame quotient is the product of the Z_ℓ′(1) with ℓ′ ≠ p. In characteristic 0, I_x is the product of all Z_ℓ′(1). P7: by SheafTheoreticSmithTheory §3.0 the space Fl = LG/L⁺𝓘 over k is ind-projective, its L⁺𝓘-orbits are affine spaces of dimension ℓ(w) for w ∈ W̃, and reduced words give Demazure varieties. The proofs of 2.2 to 2.4 apply to products of cells and to the orbits S_w, with affine spaces in place of their perfections. In 2.6 the sheaves are already sheaves on schemes, and the cohomology sheaves are constant on cells by the same argument. P8: the space Gr_u over S̄ is defined as in 7.3 with the divisors c and x, and the proofs of 7.1 and 7.2 apply with ϖ^♭ replaced by t(c), as explained at the end of 7.3.

(1), (2), (3) and (5) now follow with the proofs of Layers 3 to 5, 7 and 8. (4) A lift of the Frobenius to the decomposition group of x acts on the whole family, and 6.1 applies. ∎

**The family Q.** Let B be an L⁺𝓘-equivariant object on G/B ⊂ Fl. The space Q of 9.3(1) carries Sat(V) ⊠ B over Y∖x. *Its nearby cycles are Z(V) ⋆ B.* To see this, take the chains whose first step is at c and whose second step is at x and lies in G/B, that is, changes only the flag. They map to Q by a proper map m. Over η this map is the isomorphism Gr_G × G/B = Q. Over s it is the convolution Fl ×̃ G/B → Fl. The twisted product Ã_V ⊠̃ B is ULA, so its pushforward is the ULA extension of Sat(V) ⊠ B, and its value at s is Z(V) ⋆ B. For B the skyscraper at the base point this gives Z(V).

**Checks.**

- *Coefficient characteristic.* Statement (3) for Λ algebraic over F_ℓ gives a unipotent action of Z_ℓ(1) and no logarithm. All other statements in (1) and (2) hold for every ℓ that is invertible in k, also for small ℓ. The multiplicity V(ν) is then the weight space of the given representation, which need not be semisimple.
- *Groups that ramify at x.* They are not treated in this layer. For k an algebraic closure of F_q they are covered by Layers 1 to 5 with E = F_q((t)).
- *Change of k.* For an extension k ⊂ k′ of algebraically closed fields, Z(V) over k′ is the pullback of Z(V) over k, by base change of ULA sheaves.

*Source:* [Gai01](#source-gai01) for the construction over a curve; [Zhu14](#source-zhu14) for the global affine flag variety and its Schubert varieties; [AR](#source-ar) for an account of the theory. The proof here replaces the argument with nearby cycles over a surface by ULA extension.

*Needs:* §§2.7, 3.1–3.3, 4.1–4.4, 5.1–5.6, 6.1, 7.1–7.3, 8.1–8.4, 9.1–9.3; SheafTheoreticSmithTheory §§3.0–3.1; GlobalShtukasAndFunctionFieldLanglands §§1.9, 1.14; EtaleCohomologyFoundations §§F.3a, F.10.1.

### 9.5 The example over a curve: GL₂

Take Y = A¹, x = 0 with coordinate t, G = GL₂ and the standard representation V.

**Theorem.**

1. *The closure 𝓜 of the orbit of (1,0) in Gr_𝓘 over Y is the scheme of pairs (L_0, L_1) of lines in k² ⊗ R with diag(t, 1)·L_0 ⊂ L_1 and diag(1, t)·L_1 ⊂ L_0, where t is the coordinate of the leg. It is a smooth surface, and near the point where the two components of the special fibre meet it is the family xy = t.*
2. *Z(V) = Ψ(Λ[1](1/2)) is the extension of J_(1,0) by J_(0,1) with monodromy n_V: Z(V) → J_(1,0) → J_(0,1) → Z(V), and the middle map is nonzero.*
3. *If k is an algebraic closure of F_q, this extension with its monodromy is the one of 5.7 for E = F_q((t)).*

*Proof.* (1) An Iwahori structure is a chain of two lattices, and a modification of type (1,0) is a pair of lines in the reductions of the two lattices at c, compatible with the maps of the chain. In the bases of 5.7 the maps are diag(t, 1) and diag(1, t). For t ≠ 0 the second line is determined by the first. For t = 0 the condition says L_1 = ⟨e_2⟩ or L_0 = ⟨e_1⟩, two projective lines with one common point. Near this point put L_0 = ⟨(1, y)⟩ and L_1 = ⟨(x, 1)⟩. Then diag(t, 1)L_0 is spanned by (t, y), and it lies in L_1 if and only if t = xy. The second condition gives the same equation. The other charts are smooth over Y. Over a finite field, GlobalShtukasAndFunctionFieldLanglands §1.6 gives such étale charts for minuscule modifications of bundles of every rank with Iwahori level: a product of coordinates is equal to t. (2) 𝓜 is regular of dimension 2 and flat over Y, and its special fibre is reduced with one double point. So the computation of the second half of 1.5 on schemes applies, and the statements follow as in 5.7 from 5.3, 5.5 and 5.6 for the family over the curve. (3) The equations in (1) and in 5.7 are the same after completion at t = 0, up to the names of the coordinates, and 1.5 compares the nearby cycles of schemes with those over Spd 𝒪_C. The general statement is 11.2. ∎

**Checks.**

- *Points.* Over F_q the fibre of 𝓜 at t = 0 has 2q + 1 points, and the fibre at t ≠ 0 has q + 1. The trace function of Ψ(Λ) is 1 at the 2q smooth points and 1 − q at the double point, with sum q + 1.
- *Vanishing cycle.* The nearby fibre xy = t over the complex numbers is a cylinder. The loop around t = 0 acts on it by a Dehn twist δ. The variation δ − 1 is an isomorphism from the homology relative to the boundary to the homology of the cylinder, both free of rank one over Z. So the monodromy is nontrivial with every coefficient field.
- *A total check of constant terms.* The torus acts on 𝓜 by x ↦ ax, y ↦ a⁻¹y. The generic fibre has two fixed points, and the special fibre has three. The constant term at the double point is 0, as in 1.5.

*Needs:* §§1.5, 5.7, 9.1–9.4; LefschetzPencilsAndVanishingCycles §§0.10, 1.9; GlobalShtukasAndFunctionFieldLanglands §1.6.

## Layer 10: complex curves, constructible sheaves and D-modules

Let k = ℂ. The family of Layer 9 then has three sheaf theories: étale sheaves, constructible sheaves on the analytic spaces, and D-modules. The theorems pass from the first to the second by comparison of nearby cycles, and from the second to the third by the Riemann–Hilbert correspondence. The transport must respect the monodromy, because the logarithm n_V is part of the statement.

The coordinate t has values in a small disc around 0. The standard loop γ₀ runs once around 0 counterclockwise. It corresponds to the topological generator (e^(2πi/n))_n of I_x = lim μ_n(ℂ). For a constructible complex F on the part of a scheme over Y∖x let ψ(F) be the nearby cycles for the universal cover t = e^u of the punctured disc. The automorphism T_ψ of ψ(F) is given by the deck transformation u ↦ u + 2πi, which corresponds to γ₀.

### 10.1 Étale and Betti nearby cycles

Write ε^∗ for the comparison functor from étale constructible complexes to constructible complexes on the analytic space, with coefficients in a finite ring killed by a power of ℓ, in the ring of integers of a finite extension of Q_ℓ, or in Λ. MixedHodgeModulesAndIrregularHodgeTheory §1.2 constructs the operations on algebraically constructible complexes with coefficients ℚ and ℂ. They are used here for every coefficient field: the inputs are stratified local triviality and compact supports, which are topological and do not depend on the field.

**Theorem.** *Let X be separated and of finite presentation over Y and F a constructible étale complex on X over Y∖x.*

1. *There is a natural isomorphism ε^∗Ψ(F) ≅ ψ(ε^∗F). The generator (e^(2πi/n))_n of I_x acts on the left as T_ψ acts on the right.*
2. *This isomorphism is compatible with proper pushforward, smooth pullback, exterior products and constant terms.*
3. *Let F₁ on X₁ be a constructible complex of vector spaces over any field and let F be constructible on X over Y∖x, with coefficients in the same field. For X₁ × X over Y, ψ(F₁ ⊠ F) ≅ F₁ ⊠ ψ(F), compatibly with T_ψ.*

*Proof.* (1) First let the coefficients be finite. The characteristic is 0, so K̄ is the union of the fields K(t^(1/n)). Let j_n be the inclusion of the part over t ≠ 0 after the cover t = t_nⁿ. Then Ψ(F) is the colimit of i^∗Rj_(n∗)F over n. Each term commutes with ε^∗, by the comparison theorem for direct images. The universal cover of the punctured disc factors through all covers t = t_nⁿ. So there is a natural map from the colimit of i^∗Rj_(n∗)^(an)F to ψ(F). LefschetzPencilsAndVanishingCycles §0.8a compares the stalks of Ψ with the cohomology of Milnor fibres, together with the inertia generator. To see that the natural map induces this comparison and is an isomorphism, compute it at a point z of the special fibre. Let M = ψ(F)_z be the cohomology of the Milnor fibre at z, a perfect complex, with the automorphism T_ψ. The stalk of the n-th term is RΓ(nZ, M), where nZ acts through T_ψⁿ. The cohomology groups of M are finite, so T_ψⁿ acts trivially on them for n divisible enough. For such n, the group H⁰(nZ, H^a(M)) is H^a(M), and the maps between these groups are identities. The group H¹(nZ, H^a(M)) is also H^a(M), and the restriction to nmZ is multiplication by m. For m divisible by a power of ℓ this is 0. So the colimit is M. The generator acts on t_n by e^(2πi/n), as γ₀ does. For ℓ-adic coefficients take the limit over ℓ^r and invert ℓ.

(2) All maps in the construction are base change maps. (3) At a point (z₁, z) the stalk of the left side is the cohomology of B₁ × M_z for a small ball B₁ around z₁ and the Milnor fibre M_z. The Künneth formula with finite-dimensional cohomology gives the right side. ∎

**Checks.**

- *The family xy = t.* The Milnor fibre is a cylinder, with cohomology of rank 1 in degrees 0 and 1, as in 1.5.
- *Finite coefficients are needed in the colimit argument.* With coefficients Z the maps H¹(nZ) → H¹(nmZ) are multiplications by m, and the colimit is not zero. This is the usual difference between Betti cohomology with coefficients in Z and étale cohomology.
- *A semisimple case.* For the Kummer sheaf of order n in t, T_ψ is a primitive n-th root of unity, and both sides have rank one.

*Source:* [BBDG](#source-bbdg) for the comparison of étale and constructible sheaves over ℂ; [Ver83](#source-ver83) for specialization.

*Needs:* §§1.4, 9.1; ComplexComparisonPartII §§C6.2–C6.6; EtaleDualityAndPerverseSheaves §3.5; LefschetzPencilsAndVanishingCycles §0.8a; MixedHodgeModulesAndIrregularHodgeTheory §§1.2, 1.4; EnhancedDerivedSheaves §§E0.1–E0.4, E1.4.

### 10.2 Central sheaves with complex coefficients

Let Λ be a field that is isomorphic, as an abstract field, to an algebraic extension of Q_ℓ or F_ℓ for some prime ℓ. For example Λ = ℂ, which is isomorphic to Q̄_ℓ for every ℓ. Let D_B(Hk_𝒢) be the category of equivariant constructible complexes of Λ-vector spaces on the complex points of Fl_𝒢. As in 9.1, for a bounded closed subspace Z it is the limit of the categories of constructible complexes on the terms H_m^n × Z of the simplicial space of the action, and an object is bounded if its pullback to Z is bounded. Equivariance is a datum on all these terms and not a condition on a complex on Z: Ext²(Δ_e, Δ_e) contains the classes of H²([∗/T], Λ) = X^∗(T) ⊗ Λ, and complexes on Z with a single isomorphism of their two pullbacks to H_m × Z do not see them. Let Sat_B(V) be the constructible Satake sheaf on Hk over Y∖x.

**Theorem.**

1. *The comparison functor is a monoidal equivalence between D_cons(Hk_s) and D_B(Hk_𝒢). It is exact for the perverse t-structures and preserves the standard and costandard objects and the J_ν.*
2. *Put Z_B(V) = ψ(Sat_B(V)). There is a natural isomorphism ψ(Sat_B(V) ⊠ B) ≅ Z_B(V) ⋆ B from the chains with first step at c, and an isomorphism with B ⋆ Z_B(V) from the chains with first step at x. For B on components of one parity let c_(V,B) be the composite of these two isomorphisms, multiplied by −1 if V and B both live on odd components. This and all other statements of 9.4(1) to (3) and (5) hold for Z_B, with T_ψ in place of a generator of Z_ℓ(1) and, for Λ of characteristic 0, with n_V = log T_ψ.*
3. *Let Λ be algebraically closed. Up to a monoidal isomorphism that is compatible with the c_(V,B), the functor V ↦ Z_B(V) depends only on the field Λ, not on ℓ or on the isomorphism of Λ with an ℓ-adic field. If Λ has characteristic 0 and Ĝ is pinned by the first Chern class of the determinant line bundle of the adjoint representation, the identification of the dual group is the same in all these constructions.*
4. *Let Λ be isomorphic to an algebraic extension of Q_ℓ or F_ℓ for a prime ℓ that does not divide n, and let Λ contain the n-th roots of unity. If Λ is algebraically closed of characteristic 0, every n is allowed, because Λ is then isomorphic to Q̄_ℓ for every ℓ. Let D_B(χ′, χ) be the category of 7.2 with constructible sheaves on the complex points of Fl_u. The comparison functor D(χ′, χ) → D_B(χ′, χ) for this ℓ is an equivalence. It is compatible with convolution, it is exact for the perverse t-structures, and it preserves the objects Δ_(w,χ), ∇_(w,χ) and J_(ν,χ). With Z_(χ,B)(V) = ψ(Sat_B(V) ⊠ 𝓛_χ(y)) the theorem 7.3 holds, with the group generated by T_ψ in place of I_x, and in (4) with n_V as in (2).*

*Proof.* (1) On both sides an object is an iterated extension of objects j_(w!)M, where M is a complex on the classifying stack of a connected group with finite-dimensional stalk. Such a complex has finitely many cohomology sheaves, and they are constant. So both categories are generated by the Δ_w under finite colimits. On each term H_m^n × Z of the simplicial scheme that defines equivariant objects, ε^∗ is fully faithful on constructible complexes: this is EtaleDualityAndPerverseSheaves §3.5 for finite fields and for finite extensions of Q_ℓ, and other fields Λ follow by filtered colimits. So ε^∗ is fully faithful on the limits. For ℓ-adic coefficients that section describes the image by the existence of stable lattices. This condition is not needed here, because the image contains the generators Δ_w. So ε^∗ is an equivalence. It commutes with proper pushforward and exterior products, so it is monoidal, and it preserves perverse sheaves and the two extensions from a cell.

(2) The same argument over a point of Y∖x compares the Satake categories, and Sat_B(V) = ε^∗Sat(V). By 10.1 ε^∗Z(V) = ψ(Sat_B(V)). The two spaces of chains with legs c and x are proper over the space of modifications at both legs, and they are isomorphic to it over Y∖x. So 10.1(2) gives the two isomorphisms and their compatibility with the étale ones. The étale c_(V,B) is by 5.2 the extension of the sign ε times the identity of Sat(V) ⊠ B, so it is ε times the composite of the two isomorphisms, as in the definition of c_(V,B) here. Without the sign, 5.2(3) would fail: for V = V′ standard for GL₂ the composite would be −Z(σ). The other statements are statements in the monoidal category D_cons(Hk_s) with the automorphism T_ψ, and ε^∗ transports them. (3) The following objects are defined with constructible sheaves over Λ alone: the category of equivariant perverse sheaves on Gr_G, its convolution, the symmetry by fusion over (Y∖x)² with the sign ε, the total cohomology with its grading by constant terms, and for each sheaf on Hk over Y∖x the functor ψ and the isomorphisms of (2). So they do not depend on ℓ. What depends on ℓ is the identification of the Tannakian group G̃ of this category with Ĝ. The grading identifies the maximal torus of G̃ with T̂. Two identifications G̃ ≅ Ĝ that are the identity on T̂ and preserve the root datum differ by an automorphism of Ĝ that is the identity on T̂. Such an automorphism is conjugation by an element of T̂_ad(Λ). For Λ algebraically closed the element lifts to T̂(Λ), and the lift gives an isomorphism of the two monoidal functors from Rep(Ĝ) to perverse sheaves. Apply ψ.

It remains to treat the pinning in characteristic 0. Let L be the determinant line bundle of the adjoint representation on Gr_G: its fibre at a modification is the relative determinant of the lattice in 𝔤((t)) that belongs to the modification and of the lattice 𝔤[[t]]. Cup product with its first Chern class c₁ is an operator of degree 2 on total cohomology. The comparison functors send c₁ to c₁, where e^(2πi/n) is the generator of the group of n-th roots of unity.

*c₁ is an element of ĝ.* The bundle L is also defined on the Grassmannian with two legs over (Y∖x)². Over disjoint legs the relative determinant is the tensor product of those at the two legs, so L is there L ⊠ L, and c₁ acts on the cohomology of a twisted product as c₁ ⊗ 1 + 1 ⊗ c₁. The cohomology is locally constant over (Y∖x)², so this holds also on the diagonal. Hence c₁ is a derivation for the tensor structure. By Tannakian duality it is an element of ĝ. It has degree 2 for the grading by 2ρ, so it is a sum of elements c_β in the root lines of the simple roots β of Ĝ.

*c_β is not 0.* If G is a torus, there is no simple root. In general let λ ∈ X_∗(T) be dominant and regular, and put d = ⟨2ρ,λ⟩. The Schubert variety Gr_≤λ is projective, irreducible and of dimension d. The sheaf Sat(V_λ) is its intersection complex. Its cohomology has dimension one in the extreme degrees −d and d. These are the lines of the lowest weight w₀λ and of the highest weight λ in V_λ. The map c₁^d between them is the degree of L on Gr_≤λ, because the cohomology of Gr_≤λ in the degrees 0 and 2d is the intersection cohomology in the degrees −d and d.

This degree is not 0, because L or its inverse is ample on Gr_≤λ. To see this, consider the maps from Gr_G to the Grassmannian of the adjoint group G_ad and from there to that of GL(𝔤). On Gr_≤λ the first one is finite, because it is proper and its fibres are bounded parts of the discrete set X_∗(Z) for the centre Z of G. The second one is a closed embedding by SheafTheoreticSmithTheory §3.0, because G_ad is a closed subgroup of GL(𝔤). The bundle L is the pullback of the determinant line bundle, and this bundle or its inverse is ample on bounded parts: they are closed in finite-dimensional Grassmannians, and it is there the line bundle of the Plücker embedding.

Suppose that c_β = 0 for a simple root β. Then c₁^d maps the line of w₀λ to weights w₀λ + κ, where κ is a sum of simple roots of Ĝ different from β. But β occurs in λ − w₀λ: this difference is at least λ − s_βλ, which is a positive multiple of β because λ is regular. So c₁^d would be 0 between the two lines, a contradiction.

*Conclusion.* If both identifications send c₁ to the same element of ĝ, the element of T̂_ad(Λ) acts trivially on every simple root line, so it is 1. This pinning by c₁ is used only in this section. No relation with the pinning of GeometricSatakeAndFusion §4.14 is claimed.

(4) Fix ℓ as in the statement, so that 7.3 applies to n. Consider the sheaves on Fl_u that are equivariant for the prounipotent radical of L⁺𝓘 on the left and for T × T, where (t′, t) acts through the n-th powers on the left and on the right. The finite group T[n] × T[n] acts trivially on the space, so it acts on each object by automorphisms. Its order is invertible in Λ and its characters have values in Λ. So the category is the direct sum over the pairs of characters, and the summand of (χ′, χ) is D(χ′, χ), because 𝓛_χ is the summand of χ in the pushforward along the n-th power map. This holds for étale and for constructible sheaves. The stabilizer of a point of a cell is an extension of a finite group, whose order is invertible in Λ, by a connected group. So an object of D(χ′, χ) with support on a cell has constant cohomology sheaves up to the character sheaf, and both categories are generated by the Δ_(w,χ). Now the proof of (1) applies on the terms of the simplicial scheme of this action. By 10.1 the functor ε^∗ sends Z_χ(V) of 9.4(5) to Z_(χ,B)(V), and the isomorphisms of (2) are treated as there. ∎

There is no statement about trace functions in this layer, because there is no Frobenius. The Grothendieck group replaces them: in the Grothendieck group of D_B(Hk_s), which is the group ring of W̃, the class of Z_B(V) is the sum of dim V(ν)·(−1)^⟨2ρ,ν⟩·t_ν.

**Checks.**

- *The class for GL₂.* [Z_B(V)] = −t_(1,0) − t_(0,1), and [Δ_w] = (−1)^ℓ(w)·w. The class is invariant under conjugation by W, so it is central in the group ring.
- *G = T.* T_ψ acts as the identity on Z_B(V), and n_V = 0.
- *The field Λ.* All fields in (1) are algebraically closed or algebraic over a prime ℓ-adic or finite field. For Λ = ℚ the dual group is still defined by the Satake category, but this layer makes no statement for it.

- *The degree of L.* Let G = GL₂. For λ = (1,0) the Schubert variety is a projective line, and the degree of L on it is 4 up to sign. So c₁ = ±4E, where E sends the lowest weight vector y of V to the highest weight vector x. For λ = (1,−1) the Schubert variety is a quadric cone, of degree 2 for the line bundle 𝒪(1). The bundle L or its inverse is 𝒪(4) there, so c₁² has the value 4²·2 = 32. On Sym²V = V_(2,0), which has the same restriction to SL₂, one has (4E)²y² = 32x², in agreement.
- *One line bundle for all components.* Let G = PGL₂ and take a line bundle of level a on the even component of Gr_G and of level b on the odd one. Its Chern class acts on V standard as b·E and on V ⊗ V as a·(E ⊗ 1 + 1 ⊗ E), where E is the nilpotent element for level 1. For a ≠ b this is not a derivation, although the bundle is ample for a, b > 0. So (3) uses the determinant line bundle.

*Source:* [MV07](#source-mv07) for the Satake category with constructible sheaves over ℂ.

*Needs:* §§7.1–7.3, 9.4, 10.1; ComplexComparisonPartII §§C6.2–C6.6; EtaleDualityAndPerverseSheaves §3.5; SheafTheoreticSmithTheory §3.0; ReductiveGroups Layer 10.

### 10.3 D-modules

Let Λ = ℂ. For a bounded closed subspace Z of Fl_𝒢, stable under L⁺𝒢, D-modules on Z are D-modules with support in Z on a smooth projective variety that contains Z and on which L⁺𝒢 acts through a finite-dimensional quotient, for example a product of Grassmannians of lattices. The category does not depend on the smooth variety. For two choices P₁ and P₂ embed Z diagonally in P₁ × P₂. The direct image along the projection to P₁ is an equivalence for modules with support in Z. This is local on P₁. So let z be a point of Z, let U₂ be an affine open neighbourhood of z in P₂, closed in some A^N, and let U₁ be an affine open neighbourhood of z in P₁ with Z ∩ U₁ ⊂ U₂. The map from Z ∩ U₁ to A^N extends to U₁, and its graph is a smooth closed subvariety of U₁ × A^N. By Kashiwara's equivalence (SpringerResolutionAndCharacteristicCycles §9.2) for this graph and for U₁ × U₂ ⊂ U₁ × A^N, the modules on U₁, on U₁ × A^N and on U₁ × U₂ with support in Z are the same. An equivariant module is a strongly equivariant module in the sense of §9.8 there. The category D_dR(Hk_𝒢) is the union over Z of the following limits. For the simplicial scheme with the terms H_m^n × Z take the limit of the derived categories of complexes of D-modules with regular holonomic cohomology, with the smooth inverse images as transition functors. An object is bounded if its pullback to Z is bounded. As in 9.1 the limit does not depend on m. The heart of its natural t-structure is the category of equivariant regular holonomic modules, because a module with descent data on H_m × Z is a strongly equivariant module. The derived category of the heart is not used: it has Ext groups different from those of the limit.

**Theorem.**

1. *Every coherent L⁺𝓘-equivariant D-module on Z is holonomic and regular.*
2. *The de Rham functor is a monoidal equivalence between D_dR(Hk_𝒢) and D_B(Hk_𝒢) with coefficients ℂ.*
3. *Let Sat_dR(V) be the regular holonomic D-module of the Satake sheaf on Hk over Y∖x, extended to the family over Y by direct image. Let V_• be its increasing V-filtration along t = 0, with t∂_t + α nilpotent on the graded piece of index α, and let Z_dR(V) be the graded piece of index 0. The de Rham functor sends Z_dR(V) to Z_B(V), and all other graded pieces with index in [0, 1) vanish. The logarithm of monodromy is n_V = −2πi·t∂_t.*
4. *So all statements of 9.4(1) to (3) and (5) hold for D-modules, with n_V as in (3). The de Rham functor is also an equivalence between the category D_dR(χ′, χ), defined with the rank-one connections of the 𝓛_χ, and D_B(χ′, χ). So the theorem 7.3 holds for D-modules. The object Z_χ(V) is the direct sum of the graded pieces with index in [0, 1) of the V-filtration of the module of Sat(V) ⊠ 𝓛_χ(y).*

*Proof.* (1) L⁺𝓘 has finitely many orbits on Z. By SpringerResolutionAndCharacteristicCycles §9.9 the characteristic variety of an equivariant coherent D-module lies in the zero fibre of the moment map. Over Z this is the union of the conormal bundles of the orbits, so the module is holonomic. On one orbit the stabilizer of a point is connected, and by the same section an equivariant integrable connection on the orbit is a sum of copies of 𝒪, which is regular. An equivariant holonomic complex is an iterated extension of direct images from the orbits of equivariant connections, and regular holonomic complexes are stable under direct images and extensions. (2) The Riemann–Hilbert correspondence is an equivalence for regular holonomic complexes and commutes with direct images, inverse images and exterior products (MixedHodgeModulesAndIrregularHodgeTheory §1.5). It commutes with the smooth inverse images between the terms of the simplicial scheme. So it gives an equivalence of the limits, and these are the two categories. By (1) the condition "regular" holds for each equivariant coherent module, so D_dR(Hk_𝒢) contains all of them. (3) The Satake sheaf is pulled back from [L⁺G\Gr_G] through the coordinate t, so its D-module is regular holonomic by (1). Near x the bounded parts of the family are closed in P × Y for a smooth variety P, by 9.3, and t = 0 is a smooth hypersurface there. By 10.2 the monodromy is quasi-unipotent. So MixedHodgeModulesAndIrregularHodgeTheory §4.2 applies: the filtration V_• exists, the de Rham functor sends the graded piece of index α ∈ [0, 1) to the part of ψ on which the eigenvalue of T_ψ is e^(2πiα), and T_ψ is exp(−2πi·t∂_t). In the notation N of that section, n_V = 2πi·N. By 9.4(3) and 10.2, T_ψ is unipotent on Z_B(V). (4) For Z the transport by (2) and (3) is enough. For D_dR(χ′, χ) use the action of T × T through n-th powers, as in the proof of 10.2(4). The stabilizers have a finite group of components, so the equivariant connections on an orbit have finite monodromy and are regular. So (1) and (2) hold for this action, and the equivalence is the one on the summand of (χ′, χ). The module of Sat(V) ⊠ 𝓛_χ(y) is regular holonomic. By the statement used in (3), the de Rham functor sends the sum of its graded pieces with index α ∈ [0, 1) to the sum of the parts of ψ with eigenvalue e^(2πiα), and this is all of ψ(Sat_B(V) ⊠ 𝓛_χ(y)). Now apply 10.2(4) for Λ = ℂ, where every n is allowed. ∎

**Regularity is necessary.** For a holonomic module with irregular singularities along t = 0 the graded pieces of the V-filtration do not describe the nearby cycles of the solutions. For example, the V-filtration of the module generated by e^(1/t) is constant, and its graded pieces are 0. No statement of this layer is made for such modules. They do not occur among equivariant modules, by (1).

**Checks.**

- *The family xy = t.* The identity ∂_x∂_y(xy)^(s+1) = (s + 1)²(xy)^s holds. So the Bernstein polynomial of xy is (s + 1)². On the graded piece the operator t∂_t is nilpotent of order 2, and it is not 0, in agreement with n_V² = 0 and n_V ≠ 0.
- *The torus.* Let e generate a module on G_m with t∂_t·e = αe. The flat section is t^(−α)e. The standard loop multiplies it by e^(−2πiα). So T_ψ = e^(−2πiα) = exp(−2πi·t∂_t), as in (3). The generator e lies in the graded piece of index −α up to an integer. This is 7.1 with n-th roots of unity in ℂ.
- *Equivariance is needed in (1).* On A¹ = C_s the module of e^x is holonomic and irregular at infinity. It is not L⁺𝓘-equivariant. It is equivariant for a nondegenerate character of the unipotent radical, and such objects belong to the separate subject named under scope.

**A second route.** KloostermanSheavesAndBesselIsocrystals §1.3 constructs the Satake equivalence for D-modules directly. Here Sat_dR(V) is defined by the Riemann–Hilbert correspondence from Sat_B(V). The agreement of the two constructions is not claimed.

*Source:* [BD96](#source-bd96) and [FG09](#source-fg09) for D-modules on the affine Grassmannian and the affine flag variety.

*Needs:* §§7.3, 9.3–9.4, 10.1–10.2; MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.5, 4.2; SpringerResolutionAndCharacteristicCycles §§9.2, 9.7–9.9.

## Layer 11: comparison of the two families

For E = F_q((t)) the central sheaves were constructed twice: on small v-stacks over Spd 𝒪_C in Layer 5, and on schemes over S̄ in Layer 9. The two results are the same object. The reason is general: the passage from schemes to v-sheaves preserves dualizable objects, and ULA sheaves are the dualizable ones.

### 11.1 Nearby cycles of schemes and of v-sheaves

Here E is any nonarchimedean local field, and C is as in the conventions. Let Ē be the algebraic closure of Ĕ in C, with ring of integers 𝒪̄, and let E′ run through the finite extensions of Ĕ in Ē, with rings of integers 𝒪′. The ring 𝒪̄ is the union of the rings 𝒪′, and each 𝒪′ is a complete discrete valuation ring. A scheme of finite presentation over 𝒪̄, a morphism, or a constructible complex on it with finite coefficients comes from some 𝒪′. As in Layer 9, for a finite coefficient ring "constructible" means perfect-constructible.

For a proper scheme M over 𝒪̄ let M^♢ be the v-sheaf over Spd 𝒪_C whose points over a perfectoid space with untilt R^♯ over 𝒪_C are the points of M with values in R^♯. Its fibre over s is the v-sheaf of the perfection of M_s, and its fibre over η is the diamond of the analytification of M_C, by the universal property of the analytification (AdicSpacesPartII §§R1.2–R1.3). Let c^∗ denote the functors from étale constructible complexes on M, on M_Ē and on M_s to sheaves on these v-sheaves.

**Theorem.** *Let M be proper and of finite presentation over 𝒪̄, let F be a constructible complex on M_Ē, and let Ψ(F) = i^∗Rj_∗F be its nearby cycles on schemes.*

1. *If A on M is constructible and ULA over Spec 𝒪̄, then c^∗A is ULA over Spd 𝒪_C.*
2. *There is a natural isomorphism c_s^∗Ψ(F) ≅ Ψ(c_η^∗F), where the right side is the functor of 1.4.*
3. *It commutes with proper pushforward, with pullback along smooth morphisms of proper schemes, and with exterior products. If M and F are defined over 𝒪_Ĕ and Ĕ, it is equivariant for I_E.*

*Proof.* Take finite coefficients first. (1) By AdicCoefficientsAndComparisons `L4/proper-support-comparison-27-5` the functor c^∗ commutes with f_! for morphisms of proper schemes over each 𝒪′. It commutes with pullback and with tensor products. By proper base change along Spd 𝒪_C → Spd 𝒪′ the same holds for morphisms of proper schemes of finite presentation over 𝒪̄ and constructible complexes.

Consider the 2-category 𝒦 whose objects are the proper schemes M over 𝒪̄ and where Hom(M, N) is the category of constructible complexes on M × N. The composite of K on M × N and L on N × P is Rπ_(13!)(π_12^∗K ⊗ π_23^∗L), and the unit is the direct image of Λ along the diagonal. Composition uses only pullback, tensor product and proper pushforward. So c^∗ is a 2-functor from 𝒦 to the same 2-category over Spd 𝒪_C. A complex A on M is a morphism from M to the base. It is ULA over the base if and only if this morphism is a left adjoint in the 2-category, and then the right adjoint is the relative Verdier dual. For A constructible the dual is constructible, by the supplier, so the adjunction lies in 𝒦. A 2-functor preserves adjunctions, because the unit, the counit and the two triangle identities are data and equations between 2-morphisms. This is ClassicalAdicEtaleCohomology §5.6 for schemes and VStackSheavesAndLisseCategories §VS1.1 for v-stacks.

(2) The ring 𝒪̄ is a valuation ring with an algebraically closed fraction field. By ClassicalAdicEtaleCohomology §5.6, Rj_∗F is constructible and ULA over Spec 𝒪̄. By (1), c^∗Rj_∗F is ULA over Spd 𝒪_C, and its restriction to η is c_η^∗F. By 1.3(1) it is Rj_∗c_η^∗F. Restrict to s. (3) c^∗ commutes with the operations, by the supplier sections named in (1), and all functors in the construction are functorial in C. The group I_E acts on C by continuity. For coefficients that are algebraic over Q_ℓ take limits and invert ℓ. ∎

**The discrete version.** AdicCoefficientsAndComparisons `L6/constructible-direct-image-comparison-27-6` proves, for schemes of finite type over a discrete valuation ring 𝒪′ and finite coefficients, that c^∗ commutes with Rf_∗ for every separated f. For f the inclusion of M_(E′) in M this compares pushforward over E′, where the inertia group is not removed. Statement (2) is the comparison over C, and (1) says in addition that the extension is ULA.

**Checks.**

- *The family 1.5.* For M the scheme 𝓜 of 1.5 this theorem contains the first step of the proof there.
- *The constant sheaf.* For M = Spec 𝒪̄ the two sides are Λ. This is 1.2 for a point.
- *Properness.* For an open subscheme of M, with v-sheaf the preimage in M^♢ of its special fibre and generic fibre, statement (2) follows by restriction. For a scheme that is not embedded in a proper one, several v-sheaves are possible, and no statement is made. *Example:* for the affine line over 𝒪_C, the points with values in R^♯ give the whole affine line over η, and the points of the formal completion give only the closed unit disc. For a proper scheme both give the same space (AdicSpacesPartIII §R2.8).

*Source:* [HS23](#source-hs23) for the description of ULA sheaves as dualizable objects; [HZ23](#source-hz23) for nearby cycles of rigid-analytic spaces; [Ban22](#source-ban22) for a comparison of Satake equivalences by nearby cycles.

*Needs:* §§1.2–1.4; ClassicalAdicEtaleCohomology §5.6; AdicSpacesPartII §§R1.2–R1.3; AdicSpacesPartIII §R2.8; VStackSheavesAndLisseCategories §VS1.1; AdicCoefficientsAndComparisons §§L3, L4 (`L3/commutation-and-adjoints-27-1-27-3`, `L3/rf-shriek-comparison-27-4`, `L4/proper-support-comparison-27-5`); EtaleCohomologyFoundations §0.5.

### 11.2 The two constructions of central sheaves agree

Let E = F_q((t)), and let k be the residue field of C. Let G be split over F_q, with T ⊂ B and the facet of 𝒢 as in Layer 9 for Y = A¹ and x = 0. Then Ĕ = k((t)) is the completion of K. Choose an embedding K̄ → C over K. It induces a map Spec 𝒪_C → S̄ and an isomorphism I_E = I_x.

Write Z^(cur), J^(cur), … for the objects of Layer 9, and Z, J, … for those of Layers 3 to 5, 7 and 8.

**Theorem.**

1. *The v-sheaf over (Spd 𝒪_C)^r of the space Gr_(𝒢,r) of 9.3, for legs in S̄, is the space Gr_(𝒢,r) of 1.6. The same holds for the spaces of chains and the maps m.*
2. *Pullback c_s^∗ from the affine flag variety to the v-sheaf of its perfection is a monoidal equivalence D_cons(Hk_s)^(cur) → D_cons(Hk_s). It is exact for the perverse t-structures and sends Δ_w, ∇_w and J_ν to the objects with the same names. The same holds for the categories D(χ′, χ) of 7.2 and the objects Δ_(w,χ), ∇_(w,χ) and J_(ν,χ).*
3. *Pullback c_η^∗ is an equivalence of the Satake categories that is symmetric monoidal and compatible with constant terms. It identifies the two dual groups, and on T̂ this identification is the identity.*
4. *There is an isomorphism of monoidal functors c_s^∗Z^(cur) ≅ Z. It is compatible with the isomorphisms c_(V,B), with the filtrations, with the action of the whole group I_E, with n_V, with the arrows f_λ, and with the functor F of 8.4. The same holds for Z_χ.*

*Proof.* (1) Let R^♯ be a perfectoid algebra over 𝒪_C, with legs c_i in Spd 𝒪_C, which are elements t_i of R^♯ with t_i topologically nilpotent. In equal characteristic the ring B⁺_D of 1.6 is the completion of the functions on Spec R^♯[t] along ∏(t − t_i). This is the completion of 9.3. So a 𝒢-torsor over B⁺_D with a trivialization over B_D is the same datum on both sides. For G hyperspecial this proves the claim. For 𝓘 the space Gr_𝓘 of 9.3 is defined by its geometric points, as a closed reduced subspace of Q, and we compare it with the functor of 1.6 as follows. Let R^♯ be a point of the space of 1.6. Its 𝓘-torsor gives a G-torsor with a reduction to B at x, that is, a point of Q. This defines a map from Gr_𝓘 of 1.6 to the v-sheaf Q^♢. It is a monomorphism, because an isomorphism of 𝓘-torsors is an isomorphism of the G-torsors that preserves the reductions. It is proper on bounded parts by 1.6(3), so it is a closed immersion on them. A closed subsheaf of the v-sheaf of a bounded part of Q is determined by its geometric points, and by 9.3(1) these are the points of Gr_𝓘 of 9.3. The same argument applies to a general 𝒢, with the closed embedding of 1.6(3), and to several legs. A bounded part of the left side is proper over 𝒪_C, so its v-sheaf is computed by points with values in R^♯.

(2) The étale site of a scheme and of its perfection agree. On both sides an object is an iterated extension of objects j_(w!)M, where M is a complex with perfect stalk on the classifying stack of a connected group. So both sides are generated by the Δ_w, as in 10.2(1). By AdicCoefficientsAndComparisons §L3 the pullback from schemes to v-sheaves is fully faithful. Apply this on each term H_m^n × Z of the simplicial space that defines equivariant objects. So the groups RHom(Δ_w, Δ_v[n]) agree, and c_s^∗ is an equivalence. It commutes with proper pushforward and exterior products, so it is monoidal. It sends the two extensions from a cell to the two extensions. For j_(w!) this is `L3/rf-shriek-comparison-27-4`. For Rj_(w∗), where j_w is the inclusion of the cell of w in a bounded closed union Z of cells, use `L6/constructible-direct-image-comparison-27-6`: *for a separated morphism f of schemes of finite type over a complete discrete valuation ring with perfect residue field of characteristic p, and for a finite coefficient ring killed by an integer prime to p, c^∗ commutes with Rf_∗ on bounded constructible complexes.* Take the ring k[[t]] and schemes over its closed point. The two v-sheaves of such a scheme, over k and over k[[t]], agree because k is algebraic over F_p. The cells and Z are perfections of schemes of finite type over k, and perfection changes neither the étale site nor the v-sheaf. Apply the statement to H_m^n × C_w → H_m^n × Z for each n. On both sides Rj_(w∗) commutes with the smooth transition maps, so this gives the claim on the stacks. The rings 𝒪/ℓⁿ are finite, and c^∗ and Rj_(w∗) on compatible systems are formed for each n. So the claim passes to the limit over n, to the inversion of ℓ and to extensions of scalars. For D(χ′, χ) use the action of T_k × T_k through n-th powers and its generators Δ_(w,χ), as in 10.2(4). The argument for Rj_(w∗) applies to ∇_(w,χ) too.

(3) The functor c_η^∗ is the composite of the pullback from schemes over η to schemes over C and of the pullback from schemes over C to v-sheaves. The first functor is fully faithful on constructible complexes. Indeed Spec C is a cofiltered limit of smooth affine schemes over the algebraically closed field of η. So by smooth base change this pullback commutes with Rj_∗ and j^!, and for a proper scheme it does not change the cohomology. The second functor is fully faithful on constructible complexes with support in a proper scheme X over C. To see both claims, compare Hom(A, B) for A = j_!L, where j is the inclusion of a locally closed subscheme and L is locally constant with perfect stalks; such objects generate. The complex Hom(j_!L, B) is the cohomology of X with values in Rj_∗(L^∨ ⊗ j^!B). The operations are finite sequences of pushforwards, pullbacks and recollement triangles, and analytification commutes with Rj_∗ and with cohomology by ClassicalAdicEtaleCohomology §11.1. That section has torsion coefficients. For ℓ-adic coefficients the groups for the rings 𝒪/ℓⁿ are finite, so the comparison passes to the limit over n and then to the inversion of ℓ. The étale site of the analytic space is that of its diamond (DiamondsAndVStacks §D6.5). Both Satake categories have the intersection complexes of the orbits as simple objects, and c_η^∗ preserves them. For coefficients in characteristic ℓ, both categories are generated by the objects that represent the constant terms, and these are given by the same formula. Convolution, constant terms and the isomorphisms over disjoint legs are preserved, and a fusion isomorphism is determined by its values over disjoint legs. The sign in the commutativity constraint is the same. So c_η^∗ is an equivalence of symmetric monoidal categories with fibre functors to X-graded vector spaces. This is an isomorphism of dual groups that is the identity on T̂.

(4) ULA complexes are stable under the base change from S̄ to Spec 𝒪̄, by the lemma of 9.1. So by 11.1(2) and (1) there is an isomorphism c_s^∗Ψ(Sat^(cur)(V)) ≅ Ψ(Sat(V)), equivariant for I_E. It is monoidal and it identifies the isomorphisms c_(V,B), because both sides define these structures as the unique extensions of isomorphisms over η, and by 11.1(1) c^∗ of an extension is the extension. The filtration is functorial and unique, by 4.2. For the isomorphism Grad ∘ Z ≅ restriction to T̂ of 5.3, take the image under c_s^∗ of the one that was chosen for Z^(cur). The logarithm n_V is determined by the action of I_E, and f_λ is determined by its value on Grad. The functor F is unique with its data. For Z_χ replace Gr_𝓘 by the bundle Gr_u ×^T (ℙ¹)^r of 7.3, which is proper, and restrict to the open part. ∎

**What is compared, exactly.** The two sides agree up to perfection of the special fibre. This loses nothing on étale sheaves. The whole inertia groups are compared, and not only the tame parts; the wild parts act trivially on both sides, for Z(V) and for Z_χ(V). Groups that do not split over Ĕ, or whose parahoric model does not come from a curve in the form of Layer 9, occur only on the local side.

**Mixed characteristic.** Let E be a finite extension of Q_p. There is no curve, but there can be schemes over 𝒪_Ĕ. *Let M be a proper flat scheme over 𝒪_Ĕ together with an isomorphism of M^♢ over Spd 𝒪_Ĕ with a closed bounded part of Gr_𝒢 that contains the support of Sat(V), and let F be a constructible complex on M_Ĕ such that c_η^∗F is the pullback of Sat(V) to this part, compatibly with the action of I_E. Then c_s^∗Ψ(F), extended by zero, is the pullback of Z_𝒢(V) from Hk_𝒢 to Fl_𝒢, equivariantly for I_E.* This is 11.1(2) and (3) for M. An isomorphism over Spd 𝒪_C alone would give the equality of the sheaves without the action of I_E. GeometricSatakeAndFusionPartII §0.5 gives the isomorphism over Spd of the ring of integers for the local models that it constructs. So Theorem 5.3 and Theorem 5.5 compute the nearby cycles of such schemes. For a minuscule cocharacter μ whose Schubert variety is all of the support, F is the constant sheaf Λ[d](d/2) with d = ⟨2ρ,μ⟩, and the theorem says that the nearby cycles of the constant sheaf are the central sheaf. For GL₂ and μ = (1,0) this is 5.7. The existence of such schemes M for general minuscule μ belongs to GeometricSatakeAndFusionPartII.

**Checks.**

- *GL₂.* By 9.5 and 5.7 the two schemes are xy = t with the same charts, and the monodromies agree.
- *The hypothesis on the support.* Let G = SL₂ over a finite extension of Q_p, let V be the adjoint representation of Ĝ = PGL₂, and let M = Spec 𝒪_Ĕ be the section λ = 0 of Gr_𝓘. The Frobenius trace on the stalk of Sat(V) at λ = 0 is q⁻¹, because the closed Schubert variety is a quadric cone. So the nearby cycles of the restriction to M have the trace q⁻¹. By 6.1 the trace of Z(V) at the base point is the coefficient of T_e in θ_(α^∨) + θ_(−α^∨) + 1, which is (q − 1)²/q + 1 = q − 1 + q⁻¹. So the bounded part must contain the support of Sat(V).
- *G = G_m.* Both sides are the skyscraper at λ, with trivial action.
- *The torus with χ.* Under t = ϖ the coordinate factor is λ(−t(c)) on one side and λ(−ϖ^♭) on the other. In equal characteristic ϖ^♭ = ϖ, so they are equal, and the scalars of 7.1 agree.

*Source:* [AGLR](#source-aglr) relates the v-sheaf theory to schemes in the case of local models; the comparison above is proved here for all V and with all structures.

*Needs:* §§1.6, 2.6, 5.1–5.6, 7.3, 8.4, 9.1–9.5, 11.1; AdicCoefficientsAndComparisons §§L1, L3, L4, L6 (`L1/plus-convention-comparison`, `L3/full-faithfulness-27-2`, `L3/rf-shriek-comparison-27-4`, `L6/constructible-direct-image-comparison-27-6`); GeometricSatakeAndFusion §§4.14, 4.16; GeometricSatakeAndFusionPartII §0.5; ClassicalAdicEtaleCohomology §11.1; DiamondsAndVStacks §D6.5; SheafTheoreticSmithTheory §3.1.

## Layer 12: bundles on a global curve

Hecke operators act on sheaves on the stack of G-bundles on a projective curve. A Hecke operator at a point y ≠ x does not see the level structure at x. When y moves to x, the operator becomes convolution with the central sheaf Z(V). This explains why Z(V) is central, and it relates monodromy at x of a local system to the endomorphism n_V.

### 12.1 The Hecke category acts at the point with level

Let Y be smooth, projective and connected over k, with x and 𝓘 as in Layer 9. Let Bun be the stack of 𝓘-torsors on Y, that is, G-torsors with a reduction to B at x. For a parahoric group 𝒢 that contains 𝓘 and lies in G at x, let Bun_𝒢 be the stack of G-torsors with a reduction at x to the corresponding parabolic subgroup.

**Theorem.**

1. *Bun and Bun_𝒢 are algebraic stacks, locally of finite type and smooth over k, with schematic diagonal of finite type.*
2. *Let Hecke_r over Bun × Y^r classify torsors P_0, …, P_r with isomorphisms of P_(i−1) and P_i outside the leg c_i. Every bounded part of Hecke_r is representable and projective over Bun × Y^r through the pair of P_0 and the legs, and also through P_r and the legs. Smooth-locally on Bun × Y^r it is the product of the base with the bounded part of G̃r_r.*
3. *The map from Hecke_1 to Hk_𝒢 that sends a modification to its class at the leg is smooth on bounded parts, for the quotient by a sufficiently large group of jets. The same holds for the map to Bun × Hk_𝒢 whose first component is P_0, and for the one whose first component is P_1.*
4. *D_cons(Hk_s) acts on the category of locally constructible complexes on Bun. On the space of modifications P_0, P_1 at x let B ⊠̃ F be the tensor product of the pullback of B along the class of P_0, P_1 in Hk_s with the pullback of F along P_1. Then B ⋆ F is the pushforward of B ⊠̃ F along P_0. This is a left action of the monoidal category: (A ⋆ B) ⋆ F ≅ A ⋆ (B ⋆ F), with the order of convolution of 1.6(4).*

*Proof.* (1) GlobalShtukasAndFunctionFieldLanglands §§0.1–0.2 proves this over a finite field for every smooth affine model with connected fibres. Here k is algebraically closed, and the argument is as follows. For GL_n, vector bundles of bounded degree and bounded cohomology are quotients of a fixed bundle, and Quot schemes give an atlas; the diagonal is schematic because isomorphisms of vector bundles form an open part of an affine scheme over the base, the scheme of homomorphisms. This scheme is an abelian cone, and it need not be a vector bundle. For G choose a closed embedding in GL_n with affine quotient. A reduction of a vector bundle P to G is a section over Y of a bundle with affine fibres. The functor of sections of an affine morphism over a projective curve is an affine scheme of finite type over the base: embed the fibres in a vector bundle, whose sections form a cone over the base, and impose closed conditions. So the map from Bun_G to Bun_(GL_n) is schematic and of finite type. The stack Bun is the bundle over Bun_G of flags in the fibre at x. Smoothness follows from H²(Y, ·) = 0 for coherent sheaves.

(2) A modification of P_0 along the legs is, by gluing, a modification of its restriction to the completion along the legs. The restriction is trivial locally for the smooth topology on Bun × Y^r, and trivializations modulo a high power of the divisor form a torsor under a smooth group of jets. After such a trivialization the bounded part of Hecke_r is the product with the bounded part of G̃r_r, which is projective by 9.3. For P_r use inverse modifications. GlobalShtukasAndFunctionFieldLanglands §1.3 is this presentation by finite jets for G over a finite field. (3) Let Gr_b be the bounded part and 𝒯 → Bun × Y the torsor of trivializations of P_0 modulo jets, under H_m. By (2) the bounded part of Hecke_1 is 𝒯 ×^(H_m) Gr_b. The pullback of its map to [H_m\Gr_b] along Gr_b → [H_m\Gr_b] is the projection 𝒯 ×_Y Gr_b → Gr_b. It is smooth, because 𝒯 and Bun × Y are smooth over Y. With the component P_0 the pullback is 𝒯 ×_Y Gr_b → Bun × Gr_b, a base change of 𝒯 → Bun × Y. For the component P_1 use inverse modifications: this gives smoothness of the map to Bun × [H_m′\Gr_b′], where Gr_b′ is the space of inverse modifications. If m′ is large compared with m and b, inversion defines a map [H_m′\Gr_b′] → [H_m\Gr_b]. It is a gerbe under a smooth unipotent group: both stacks are quotients of the same stack of modifications by congruence subgroups that act trivially, and for large m′ the second subgroup lies in the first one. So this map is smooth, and the claim follows by composition. (4) Consider chains P_0, P_1, P_2 of two modifications at x, with the tensor product of A at the step from P_0 to P_1, of B at the step from P_1 to P_2, and of F at P_2. By proper base change its pushforward along P_0 is A ⋆ (B ⋆ F), if one first pushes forward along P_0, P_1. If one first pushes forward along P_0, P_2, it is (A ⋆ B) ⋆ F: after a trivialization of P_0 on the completion at x, the first step of the chain carries A, as in 1.6(4). The coherence for three objects follows in the same way from chains of three modifications. ∎

If one pulls F back along P_0 and pushes forward along P_1, the same kernels give an action of the monoidal category with the reversed order. The check with functions below shows that the two orders are different.

**Further level away from x.** Let N be a finite closed subscheme of Y that does not contain x, and let R_N be the smooth group over k of sections of G over N. Let Δ be a smooth closed subgroup of R_N. Let Bun_Δ be the stack of 𝓘-torsors on Y with a reduction to Δ of the R_N-torsor of their restrictions to N. *The theorem holds for Bun_Δ in place of Bun, with all legs in Y∖N.* Indeed Bun_Δ → Bun is a smooth morphism, whose fibres are the smooth quasi-projective scheme R_N/Δ. This gives (1). A modification with legs outside N identifies the restrictions of P_0 and P_r to N. So the space of modifications with this level is the fibre product of Hecke_r with Bun_Δ over Bun, through P_0 and also through P_r. The claims (2) to (4) follow by this base change. For example, let N be the n-th neighbourhood of a point ∞ with coordinate u, and let J be a subgroup of G(k[[u]]) that contains the kernel of reduction modulo uⁿ and has as image in R_N a smooth closed subgroup Δ. Then Bun_Δ classifies torsors with level J at ∞.

Locally constructible complexes on Bun are defined through smooth charts, as for the Hecke categories in 9.1. This does not depend on the charts, because constructibility is local for smooth covers (9.1). This definition and the operations used here are valid over every algebraically closed field k.

**Checks.**

- *G = G_m.* Bun is the Picard stack, and the object J_ν = Δ_(t_ν) acts by the tensor product with 𝒪(±ν·x).
- *The order, on functions.* Let k be an algebraic closure of F_q, let H be the algebra of functions on G(F_q((t))) that are biinvariant under the Iwahori group I, with (A ∗ B)(x) = ∫A(h)B(h⁻¹x)dh, and let a point of Bun be given by gluing with g. For functions f on G(F_q((t)))/I put (B ⋆ f)(g) = ∫B(h)f(gh)dh. Then A ⋆ (B ⋆ f) = (A ∗ B) ⋆ f. The other rule (B ⋆′ f)(g) = ∫B(h)f(gh⁻¹)dh satisfies A ⋆′ (B ⋆′ f) = (B ∗ A) ⋆′ f. For GL₂ with the finite reflection s and the affine reflection s₀, T_s ∗ T_(s₀) and T_(s₀) ∗ T_s are the characteristic functions of two different double cosets. So the two rules are not interchangeable.
- *Y = ℙ¹, G = GL₂.* A modification of type (1,0) of the trivial bundle at a point is 𝒪 ⊕ 𝒪(±1). So the action moves the degree by one.

*Source:* [BD96](#source-bd96) and [FGV02](#source-fgv02) for Hecke correspondences on stacks of bundles.

*Needs:* §§1.6, 9.1–9.3; GlobalShtukasAndFunctionFieldLanglands §§0.1–0.2, 1.3; ReductiveGroups §§7.1–7.4.

### 12.2 A Hecke operator whose point moves to x

For V ∈ Rep(Ĝ) let H_V be the Hecke operator from locally constructible complexes on Bun to those on Bun × (Y∖x): the pushforward from Hecke_1 along P_0 and the leg, of the tensor product of F, pulled back along P_1, and Sat(V), pulled back along the class of the modification. For the sheaf H_V(F) let Ψ be nearby cycles for Bun × S̄ → S̄, after restriction to η.

**Theorem.** *Let F be locally constructible on Bun and V, V′ ∈ Rep(Ĝ).*

1. *The sheaf H_V(F) on Bun × η extends to a sheaf on Bun × S̄ that is ULA over S̄, and there is a natural isomorphism Ψ(H_V(F)) ≅ Z(V) ⋆ F.*
2. *The group I_x acts on the left side through its action on Z(V). So it acts unipotently and through Z_ℓ(1), and for Λ algebraic over Q_ℓ the action is exp(t_ℓ(γ)·(n_V ⋆ 1)).*
3. *Let B be in D_cons(Hk_s). Over Y∖x there is a canonical isomorphism H_V(B ⋆ F) ≅ B ⋆ H_V(F). It is the identity of the exterior product, multiplied by −1 if V and B both live on odd components. Under (1), Ψ of this isomorphism is c_(V,B) ⋆ F: Z(V) ⋆ B ⋆ F ≅ B ⋆ Z(V) ⋆ F.*
4. *Ψ(H_V(Z(V′) ⋆ F)) ≅ Z(V ⊗ V′) ⋆ F.*
5. *For a parahoric 𝒢 between 𝓘 and G, (1) and (2) hold with Z_𝒢(V) and Bun_𝒢.*
6. *With further level away from x, all statements hold for Bun_Δ of 12.1, with the leg y in Y∖(N ∪ x).*
7. *Frobenius. Let k be an algebraic closure of F_q, let Λ contain a square root of q, and let Y, x, t, T ⊂ B ⊂ G, the further level N, Δ and the complex F be defined over F_q. Let D_x be the Galois group of K̄ over the fraction field K₀ of the henselization at x of the curve over F_q. It acts on Ψ(H_V(F)), and it acts on Z(V) ⋆ F through its actions on Z(V), as in 9.4(4), and on F. The isomorphism of (1) is equivariant for D_x. So for a lift Φ of the geometric Frobenius to D_x it is an isomorphism of Weil sheaves.*

*Proof.* (1) Let Ã be the ULA extension of Sat(V) over S̄. Over the field k the complex F is ULA. So the exterior product F ⊠ Ã on Bun × [H_m\Gr_b] is ULA over S̄, where Gr_b is a bounded part of Gr_𝒢 over S̄ that contains the support of Ã. By 12.1(3) the map from the bounded part of Hecke_1 over S̄ to Bun × [H_m\Gr_b], given by P_1 and by the class of the modification, is smooth. So the pullback of F ⊠ Ã is ULA over S̄, by the lemma and the corollary of 9.1: it is ULA on the smooth cover that is the fibre product with an atlas of Bun and with Gr_b, and this property descends by the consequence stated after the corollary, which asks for no lattice before the descent. The projection to Bun × S̄ along P_0 is projective on bounded parts by 12.1(2), so the pushforward is ULA over S̄. Over η it is H_V(F), and over s it is Z(V) ⋆ F. By 9.1(2), applied on smooth charts of Bun, it is Rj_∗ of its restriction to η.

(2) The construction is functorial in K̄, and F does not depend on K̄. (3) Consider the two spaces of chains with one step at c and one step at x, in the two orders, with F pulled back along the last torsor and the pushforward along P_0. If the step at c is first, the pushforward is H_V(B ⋆ F). If the step at x is first, it is B ⋆ H_V(F). Over Y∖x both are the space of modifications at both points. The sign ε of 5.2 times the identity of the exterior product of Sat(V), B and F gives the isomorphism. Both pushforwards extend to ULA complexes over S̄, with the values Z(V) ⋆ B ⋆ F and B ⋆ Z(V) ⋆ F at s. The isomorphism of the two orders extends already on the space Hk₂ of 5.2, where it is ε times the identity over η, and its value at s is c_(V,B). (4) By (1) for the complex Z(V′) ⋆ F the left side is Z(V) ⋆ Z(V′) ⋆ F. Now use that Z is monoidal. (5) and (6) The proof is the same; for (6) use 12.1 for Bun_Δ. (7) The group D_x acts on S̄ over the henselization at x of the curve over F_q. It preserves η and s, and it acts on s = Spec k through the Galois group of k over F_q. The spaces Bun, Hecke_1, Gr_𝒢 and Hk_𝒢, the maps between them, the complex F and the normalized sheaf Sat(V) come from objects over F_q or over the punctured curve over F_q. So D_x acts on their base changes to S̄ and η, compatibly with its action on S̄. The extension Ã = Rj_∗Sat(V) is functorial, so D_x acts on it, and on s this is the action on Z(V) of 9.4(4). The proof of (1) uses only the pullback of F ⊠ Ã, a pushforward and base change to η and to s. All these operations commute with automorphisms of the base. So the isomorphism of (1) is equivariant. ∎

This theorem gives a second reading of 5.2. A Hecke operator at y ≠ x commutes with every operator at x, because the two modifications do not interact. The centre of the Hecke category at x receives the limits of these operators.

**Constructible sheaves and D-modules for k = ℂ.** *Let F be an algebraically constructible complex on Bun with coefficients in a field Λ as in 10.2. Then ψ(H_V(F)) ≅ Z_B(V) ⋆ F, with T_ψ acting through Z_B(V), and (3) to (6) hold. If F is a regular holonomic complex of D-modules, the same holds with Z_dR(V), and the logarithm of T_ψ is n_V ⋆ 1.* For the first claim use 10.1(3): the complex on Hecke_1 is the pullback of F ⊠ Sat_B(V) along the smooth map of 12.1(3) given by P_1 and the class, and the nearby cycles of F ⊠ Sat_B(V) are F ⊠ Z_B(V); ψ commutes with smooth pullback and with the projective pushforward along P_0. The second claim follows by the Riemann–Hilbert correspondence. For irregular holonomic F no statement is made here.

**Checks.**

- *G = G_m, F constant on each component.* H_λ(F) is the pullback of F along the twist of a line bundle by λ·y, a constant family in y. Its limit at x is the twist by λ·x, which is J_λ ⋆ F, with trivial monodromy.
- *V = 1.* H_V is the identity, and Z(1) = Δ_e.
- *Hyperspecial level.* If the level at x is G itself, Z_𝒢(V) is the Satake sheaf at x, the action of I_x is trivial, and the sheaves H_V(F) extend over Y near x to a complex on Bun × Y that is ULA over Y there. The complex need not be locally constant in the direction of Y: for G = G_m, Y of genus one and F the skyscraper at the trivial bundle, the stalk of H_λ(F) for λ = 1 at the fixed bundle 𝒪(x) is nonzero only for the leg x.
- *The sign.* Let G = GL₂, V standard and B = J_(1,0). Then ⟨2ρ,(1,0)⟩ = 1, so both parities are odd. Without the sign the value in (3) would be −c_(V,B).

*Source:* [Gai01](#source-gai01) for the construction of central sheaves by a moving point. [NY19](#source-ny19) proves, for sheaves with nilpotent singular support, that the unramified Hecke action is locally constant in the point; no condition on singular support is used here, because only the limit at x is taken.

*Needs:* §§5.2, 9.1–9.4, 10.1–10.3, 12.1; EtaleCohomologyFoundations §§F.2.3, F.3.

### 12.3 Eigensheaves and monodromy at x

A *Hecke eigensheaf* with eigenvalue σ is a locally constructible complex F on Bun, where σ is a tensor functor V ↦ V_σ from Rep(Ĝ) to local systems on Y∖x, with isomorphisms H_V(F) ≅ F ⊠ V_σ that are natural in V and compatible with tensor products.

**Theorem.** *Let F ≠ 0 be a Hecke eigensheaf on Bun with eigenvalue σ. Let V_σ also denote the stalk at η, a representation of I_x.*

1. *Z(V) ⋆ F ≅ F ⊗ V_σ, naturally in V and compatibly with tensor products. The action of γ ∈ I_x on Z(V) corresponds to 1 ⊗ σ(γ).*
2. *σ has unipotent monodromy at x, and wild inertia acts trivially. For Λ algebraic over Q_ℓ the endomorphism n_V ⋆ 1 of Z(V) ⋆ F corresponds to 1 ⊗ log σ, where log σ is the logarithm of a generator of Z_ℓ(1).*
3. *Let F be a Hecke eigensheaf in the category D(Bun_u, χ) defined below. Then Z_χ(V) ⋆ F ≅ F ⊗ V_σ. The representation σ is tame at x, and the eigenvalues of γ ∈ I_x on V_σ are among the scalars a_ν(γ) of 7.3 for the weights ν of V.*

*With further level away from x as in 12.1, the same statements hold for eigensheaves on Bun_Δ with σ on Y∖(N ∪ x), and in (3) for the T-torsor over Bun_Δ that adds the trivialization τ.* The proofs below do not change, by 12.2(6).

*The category in (3).* Let n and χ be as in 7.1, with n invertible in k. Let Bun_u be the stack of 𝓘-torsors P on Y with a trivialization τ of the induced T-torsor at x. The group T acts on it by the change of τ. An object of D(χ′, χ) in 7.2 depends on two torsors with trivializations, (P_0, τ_0) and (P_1, τ_1). Let D(Bun_u, χ) be the category of locally constructible complexes on Bun_u that depend on τ in the way in which the objects of D(χ, χ″) depend on τ_0. For A in D(χ′, χ) and F in D(Bun_u, χ) consider the modifications of P_0 to P_1 at x with trivializations τ_0 and τ_1. The tensor product of A, pulled back along the class, and of F, pulled back along (P_1, τ_1), does not depend on τ_1, because the equivariance of A for τ_1 cancels that of F, as in the definition of the convolution in 7.2. So it descends to the quotient by the action of T on τ_1. This quotient is the space of modifications of (P_0, τ_0), and its bounded parts are projective over Bun_u. Let A ⋆ F be the pushforward along (P_0, τ_0). This is an object of D(Bun_u, χ′), and (A ⋆ A′) ⋆ F ≅ A ⋆ (A′ ⋆ F) as in 12.1(4).

The Hecke operators H_V over Y∖x act on D(Bun_u, χ), because a modification at y ≠ x does not change the T-torsor at x. *For F in D(Bun_u, χ) there is an isomorphism Ψ(H_V(F)) ≅ Z_χ(V) ⋆ F, equivariant for I_x.* To prove this, consider over η the modifications of P_0 to P_1 at c with arbitrary trivializations τ_0 and τ_1, and let y ∈ T be the coordinate of τ_1 with respect to the trivialization transported from τ_0. By the equivariance of F the tensor product of 𝓛_χ(y) with the pullback of F along (P_1, τ_1) is the pullback of F along P_1 with the transported trivialization. So the pushforward of the descended tensor product of Sat(V) ⊠ 𝓛_χ(y) and F along (P_0, τ_0) is H_V(F). The kernel Sat(V) ⊠ 𝓛_χ(y) lives on Gr_u, and it has a ULA extension over S̄ with the value Z_χ(V) at s, by 7.3 for the curve. It remains to see that the tensor product of this extension with F is ULA before the descent. For m large let H_m^u be the group over S̄ of jets of 𝓘 along the divisor m(D_c + D_x) that have the value 1 in T at x. It is smooth over S̄. Let 𝒯_u → Bun_u × S̄ be the torsor under H_m^u of the trivializations of P_1 along m(D_c + D_x) that are compatible with τ_1. Let Gr_(u,b)′ be the bounded part of the space of inverse modifications with a trivialization τ_0. The space of modifications with τ_0 and τ_1 is 𝒯_u ×^(H_m^u) Gr_(u,b)′. The kernel is equivariant for H_m^u: a change of the trivialization of P_1 acts on the kernel through T and 𝓛_χ, and H_m^u maps to 1 in T. So the proof of 12.1(3) applies with 𝒯_u in place of 𝒯, and the map to Bun_u × [H_m^u\Gr_(u,b)′], given by (P_1, τ_1) and the class, is smooth. As in 12.1(3), inversion compares this quotient, for large m, with a quotient of the bounded part of Gr_u by a group of jets with the value 1 in T, and this map is a gerbe under a smooth unipotent group. The kernel descends to that quotient, because it is also equivariant for the jets of changes of the trivialization of P_0 that have the value 1 in T. So the pullback of the kernel to Gr_(u,b)′ is equivariant for H_m^u. The complex F is ULA over the field k. So its exterior product with the kernel is ULA over S̄, and so is the pullback along this smooth map. This pullback is the tensor product before the descent. The quotient by the action of T on τ_1 is a smooth cover, so the descended complex is ULA as well, by the corollary of 9.1 and the consequence stated after it. The pushforward along (P_0, τ_0) is projective, so the result is the ULA extension of H_V(F), and its value at s is Z_χ(V) ⋆ F.

*Proof.* (1) Apply Ψ to H_V(F) ≅ F ⊠ V_σ. The left side is Z(V) ⋆ F by 12.2. The right side is F ⊗ V_σ, because V_σ is constant on η, with the action of I_x on the second factor. (2) By 5.5 for the curve, (γ − 1)^N = 0 on Z(V) for some N. So 1 ⊗ (σ(γ) − 1)^N = 0 on F ⊗ V_σ. Since F ≠ 0, some stalk of F has a nonzero cohomology group, and so (σ(γ) − 1)^N = 0. An element of the wild inertia acts trivially on Z(V), so σ(γ) = 1 for the same reason. The claim for logarithms follows. (3) Apply Ψ to H_V(F) ≅ F ⊠ V_σ and use the isomorphism proved above. This gives Z_χ(V) ⋆ F ≅ F ⊗ V_σ, where γ acts on the left through Z_χ(V). By 7.3(4), the product of (γ − a_ν(γ)) over the weights ν, each factor repeated often enough, is 0 on Z_χ(V). ∎

**Constructible sheaves and D-modules for k = ℂ.** *Let Λ be a field as in 10.2 and let F ≠ 0 be an algebraically constructible complex on Bun. Let σ be a tensor functor from Rep(Ĝ) to local systems of finite-dimensional Λ-vector spaces on the complex points of Y∖x, with isomorphisms H_V(F) ≅ F ⊠ V_σ as above. Then Z_B(V) ⋆ F ≅ F ⊗ ψ(V_σ), with T_ψ on Z_B(V) and on ψ(V_σ). So the monodromy of σ at x is unipotent, and for Λ of characteristic 0 the endomorphism n_V ⋆ 1 corresponds to 1 ⊗ log T_ψ. Let D_B(Bun_u, χ) be the category D(Bun_u, χ) with constructible sheaves on complex points, for χ and n as in 10.2(4). If F ≠ 0 is an eigensheaf in D_B(Bun_u, χ), then Z_(χ,B)(V) ⋆ F ≅ F ⊗ ψ(V_σ), and the eigenvalues of T_ψ on ψ(V_σ) are among the scalars a_ν(γ₀) for the standard loop γ₀ and the weights ν of V. If F is a regular holonomic complex of D-modules and the V_σ are algebraic connections on Y∖x, then the V_σ are regular at x, and the same statements hold with Z_dR(V), and for χ with the object Z_χ(V) of 10.3(4).*

*Proof.* By 10.1(3), on smooth charts of Bun, ψ(F ⊠ V_σ) ≅ F ⊗ ψ(V_σ), compatibly with T_ψ. The version of 12.2 for k = ℂ gives ψ(H_V(F)) ≅ Z_B(V) ⋆ F. This proves the first claim. By 10.2, T_ψ is unipotent on Z_B(V), and the argument in (2) applies. For χ the proof before (1) applies with ψ in place of the ULA extension: the nearby cycles of F ⊠ Sat_B(V) ⊠ 𝓛_χ(y) are F ⊠ Z_(χ,B)(V) by 10.1(3), and ψ commutes with pullback along smooth maps, with the descent along T, and with the projective pushforward along (P_0, τ_0). The eigenvalues are given by 10.2(4) and 7.3(4). For D-modules, H_V(F) is regular holonomic, so F ⊠ V_σ is regular holonomic. Restrict it to a point of a smooth chart at which F has a nonzero fibre. The restriction is a sum of shifts of copies of V_σ, so V_σ is regular at x. The Riemann–Hilbert correspondence and 10.3 reduce the claims to constructible sheaves. ∎

The theorem says that Iwahori level at x forces unipotent monodromy at x, and that the monodromy of the local system is the geometric endomorphism n_V. It is a statement about a given eigensheaf. The existence of eigensheaves is a different theorem and is not claimed. KloostermanSheavesAndBesselIsocrystals §§1.6–1.7 constructs eigensheaves on ℙ¹ with Iwahori level at 0 and further level at ∞, and its §1.9 proves more about their monodromy at 0: the unipotent element is principal, and the eigenvalues of Frobenius are computed.

**Checks.**

- *G = G_m, without level.* By (2) the eigenvalue of a nonzero eigensheaf on Pic(Y) extends over x, because a unipotent character is trivial. Rank-one local systems on Y give such eigensheaves; over a finite field this is the unramified reciprocity of AutomorphicLFunctionsAndLocalFactors §AL.3.10.2.
- *G = G_m with χ.* On the stack of line bundles with a trivialization at x, the character sheaf of a local system σ with tame ramification at x is equivariant for G_m with a Kummer sheaf. Its character is the monodromy of σ at x or its inverse. This is (3) for V = λ. Over a finite field the ramified reciprocity is in AutomorphicLFunctionsAndLocalFactors §AL.3.10.4.
- *Rank one of GL₂.* If n_V ⋆ 1 = 0 for the standard representation, then σ is unramified at x.

*Source:* [FGV02](#source-fgv02) and [BD96](#source-bd96) for the notion of a Hecke eigensheaf; [HNY](#source-hny) for eigensheaves with level structure at points.

*Needs:* §§5.5, 7.1–7.3, 9.1, 9.4, 10.1–10.3, 12.1–12.2.

### 12.4 Spaces with a smooth map to the Hecke stack

**Theorem.** *Let the base be Spd 𝒪_C or S̄, and let 𝓜 be a space over the base with a map h to the bounded part of Hk_𝒢, or to its quotient by a group of jets, that is cohomologically smooth. Let h_s be its restriction to s.*

1. *The complex h^∗Sat(V) on 𝓜_η extends to a ULA complex, and Ψ(h^∗Sat(V)) ≅ h_s^∗Z_𝒢(V). If everything is defined over Ĕ or K, the isomorphism is equivariant for inertia. So inertia acts unipotently for split G, with logarithm h_s^∗n_V.*
2. *If 𝓜 is proper over the base with structure map f, then RΓ(𝓜_η, h^∗Sat(V)) ≅ RΓ(𝓜_s, h_s^∗Z_𝒢(V)), and the pushforward Rf_∗ of the extension is constant.*
3. *Let k be an algebraic closure of F_q, let Y be projective, and let Y, x, G, T and B be defined over F_q. Let Sht be the stack over Y of 𝓘-shtukas with one leg and with a bounded modification: a torsor P, a modification P′ of P at the leg, and an isomorphism of P′ with the pullback of P under the Frobenius of the test scheme. Then the map from Sht to the quotient of the bounded part of Gr_𝓘 by a sufficiently large group of jets is smooth. So (1) describes the nearby cycles at x of the Satake sheaves on Sht: they are the pullbacks of Z(V).*

*Proof.* (1) is 1.4(2) together with 2.5 for the local family, and 9.1(4) with 9.1(2) for the curve. If h goes to a quotient by a group of jets, the pullback of the ULA extension is ULA by the descent of the ULA property along smooth covers: this is the corollary of 9.1 over S̄ and VStackSheavesAndLisseCategories §VS1.1 over Spd 𝒪_C. (2) Proper pushforward preserves ULA sheaves, and a ULA sheaf on the base itself is constant, by 1.3 or 9.1.

(3) GlobalShtukasAndFunctionFieldLanglands §2.3 proves this smoothness for G without level at the legs, and its §7.2 proves it for restricted shtukas. The same argument, with 12.1(3) as input, gives it for Iwahori level at the leg. Let W → Bun be a smooth atlas by schemes over F_q, and let 𝓗 be the bounded part of Hecke_1. Let 𝓗_W classify a point of 𝓗 together with points w and w′ of W and isomorphisms of P_0 and P_1 with the torsors of w and w′. Let Gr_b be the bounded part of Gr_𝓘 and κ: 𝓗 → [H_m\Gr_b] the map from 12.1(3). The map (w′, κ) from 𝓗_W to W × [H_m\Gr_b] is smooth, by 12.1(3) for P_1 and because W → Bun is smooth. Let Fr be the Frobenius of W. The torsor of Fr(w) is the Frobenius pullback of the torsor of w. So the closed part of 𝓗_W where w′ = Fr(w) classifies shtukas together with a lift w of P. It is a smooth cover of Sht. It remains to see that this closed part is smooth over [H_m\Gr_b]. Choose étale coordinates z_1, …, z_N on an open part of W. The equations z_i(w′) − z_i(w)^q = 0 define the closed part up to other open and closed components, because the coordinates are étale. The differential of z_i(w)^q is 0. So the differentials of the equations relative to [H_m\Gr_b] are the differentials of the coordinates z_i(w′), and these are linearly independent, because (w′, κ) is smooth. By the Jacobian criterion the closed part is smooth over [H_m\Gr_b]. ∎

**Global shtukas.** GlobalShtukasAndFunctionFieldLanglands owns the stacks of shtukas, their cohomology, several legs, and nearby cycles for the unramified model (§§1.1, 2.3, 7.3–7.4). Statement (3) adds the local structure for one leg that moves to a point with Iwahori level. The stack Sht is not proper in general, so (2) does not apply to it, and no statement about its cohomology is made here.

**The Fargues–Fontaine side.** Let Bun_G be the stack of G-bundles on the Fargues–Fontaine curve. Is there an analogue of 12.2 for it? The Hecke operators have their legs in Div¹ = Spd Ĕ/φ^Z, and this base does not contain the point s. Write D(Bun_G) for the category of lisse sheaves on Bun_G with coefficients in Λ, where Λ contains a square root of q. For Λ killed by a power of ℓ its objects are étale sheaves (VStackSheavesAndLisseCategories, Layer VS3, *Discrete and torsion lisse comparisons*). For V in Rep(Ĝ) and F in D(Bun_G), HeckeStacksAndLocalShtukas §HS1.9 supplies an object T_V(F) of D(Bun_G) with an action of W_E. The pullback of this object to Bun_G × Spd C is the value of the Hecke operator at the leg given by C.

**Theorem.** *Let Λ be an algebraic extension of F_ℓ, with ℓ ≠ p, that contains a square root of q.*

1. *The pullback of T_V(F) to Bun_G × Spd C extends to Bun_G × Spd 𝒪_C by pushforward along j. The extension is the pullback of T_V(F), and its restriction to Bun_G × s is T_V(F) with the action of I_E.*
2. *Let G = G_m and let V be the standard character of the dual group. Let M be a finite-dimensional smooth representation of E^× over Λ, and let F_M be the lisse sheaf on Bun_(G_m) that is given by M on each component [∗/E^×]. There is a surjective homomorphism a: I_E → 𝒪_E^×, independent of M, such that the stalks of T_V(F_M) are M, and γ ∈ I_E acts on them through a(γ), or for all γ through a(γ)⁻¹.*
3. *So for G = G_m and every such Λ there is no monoidal action of D_cons(Hk_s) on D(Bun_G) with isomorphisms Z(V) ⋆ F ≅ T_V(F) for all F that are compatible with I_E, where I_E acts on the left side through Z(V).*

*Proof.* (1) This is 1.2 for S = Bun_G and M = T_V(F). The isomorphism of 1.2 is natural for the automorphisms of Spd 𝒪_C over Spd 𝒪_Ĕ and for the automorphisms of M. So the descent datum over Spd C, which is the action of I_E on M, gives the same action on the restriction to Bun_G × s.

(2) By HeckeStacksAndLocalShtukas §HS1.2, T_V(F_M) on Bun_(G_m) × Div¹ is the pullback of F_M along (L, D) ↦ L(−D). At the bundle L = 𝒪(d) and a leg D, the E^×-torsor that belongs to L(−D) consists of the isomorphisms from 𝒪(d−1) to 𝒪(d)(−D). These are the sections of 𝒪(1) with divisor D. Over Spd Ĕ → Div¹ these sections form the space ℤ × Spd Ĕ_∞, where Ĕ_∞ is the completion of the compositum of Ĕ with a Lubin–Tate extension of E. This is HeckeStacksAndLocalShtukas §HS2.9 for G_m, μ = id and b = π⁻¹, at infinite level; at level 1 + πⁿ𝒪_E the field is Ĕ with the πⁿ-torsion points of a Lubin–Tate module. By §HS2.18 there, I_E acts through the Lubin–Tate character. The group 𝒪_E^× acts on Spd Ĕ_∞, and Spd Ĕ_∞ → Spd Ĕ is a torsor under it. This torsor is given by a homomorphism a: I_E → 𝒪_E^×. It is surjective, because Ĕ_∞ is a field. So the stalk of T_V(F_M) is M, and I_E acts through a and the action of 𝒪_E^× ⊂ E^× on M, up to the inverse.

(3) For G = G_m the bounded part of Gr_𝒢 of weight 1 is a section over Spd 𝒪_Ĕ, and the Satake sheaf on it is constant. So I_E acts trivially on Z(V) by 1.2, hence trivially on Z(V) ⋆ F for every action. Let Q ≠ 1 be a finite quotient of 𝒪_E^×. The choice of ϖ gives a homomorphism E^× → E^×/ϖ^ℤ = 𝒪_E^× → Q. Let M = Λ[Q] be the regular representation of Q, as a representation of E^×. It is faithful for Q over every field Λ, also if ℓ divides the order of Q or if Λ^× is trivial. By (2) and the surjectivity of a, I_E acts on the stalks of T_V(F_M) through all of Q, so not trivially. ∎

So the theorem 12.2 does not carry over to D(Bun_G) by a change of notation: 5.5 makes inertia act unipotently on Z(V) for split G, and the Hecke operators on D(Bun_G) contain ramified representations of W_E. This roadmap makes no statement about bundles with a level structure at ϖ = 0.

The objects with a leg that reaches s are 𝒢-shtukas over Spd 𝒪_C, that is, 𝒢-torsors on the space 𝒴 with a Frobenius-linear modification at a leg in Spd 𝒪_C. HeckeStacksAndLocalShtukas §§HS2.19–HS2.20 constructs such shtukas for G over Q_p and minuscule μ, and a map from their stack to the quotient of the local model by 𝒢. For every v-stack 𝓜 with a cohomologically smooth map to Hk_𝒢 over Spd 𝒪_C, statement (1) of the first theorem computes the nearby cycles. The supplier states the map to the local model without a smoothness claim, and this roadmap does not claim smoothness either.

**Checks.**

- *The identity.* For 𝓜 = Gr_𝒢 and h the quotient map, (1) is the definition of Z_𝒢(V).
- *The family xy = ϖ.* The scheme 𝓜 of 1.5 maps to the Hecke stack for GL₂ near the double point, and Ψ(Λ[1]) is the pullback of Z(V), up to a twist.
- *The unramified case.* If 𝒪_E^× acts trivially on M, the action of I_E in the second theorem is trivial, and the argument for (3) gives no contradiction. This agrees with 5.5.
- *Without inertia.* For G = G_m the space Fl is, up to nilpotents, the discrete set X = ℤ. The stalks give a monoidal functor from D_cons(Hk_s) to X-graded perfect complexes, because a convolution is a finite direct sum over the points. The Hecke operators T_λ with the leg fixed at C give a monoidal action of X-graded perfect complexes on D(Bun_G), by HeckeStacksAndLocalShtukas §HS1.3. So D_cons(Hk_s) acts on D(Bun_G) with J_λ acting as T_λ. By (3) the isomorphisms Z(V) ⋆ F ≅ T_V(F) of this action are not compatible with I_E.
- *G = G_m and shtukas.* A shtuka with one leg c and weight λ is a line bundle L with an isomorphism of its Frobenius pullback with L(λ·c). The Frobenius pullback has the degree of L, so the stack is empty for λ ≠ 0. For λ = 0 it is the product of Y with the discrete stack of line bundles over F_q. The map L ↦ Fr^∗L ⊗ L^(−1) has the differential −1, so this stack is étale. Both facts agree with (3).

*Source:* [Var04](#source-var04), Theorem 2.20, for the local model of the space of shtukas; the argument with the Frobenius is given here for Iwahori level. [FS](#source-fs), Corollary II.2.4, for Div¹ and the Lubin–Tate torsor.

*Needs:* §§1.2–1.4, 2.5, 5.5, 9.1–9.4, 12.1–12.2; GlobalShtukasAndFunctionFieldLanglands §§0.1, 0.2, 1.3, 2.3; HeckeStacksAndLocalShtukas §§HS0.1, HS1.2–HS1.3, HS1.9, HS2.9, HS2.18–HS2.20; VStackSheavesAndLisseCategories §§VS1.1–VS1.2 and Layer VS3.

## Downstream consumers

- **Integral local models.** GeometricSatakeAndFusionPartII uses 2.6, 5.3 and 5.4 with coefficients F_ℓ: algebraicity and perversity of central nearby cycles, the Wakimoto filtration with its extremal weights, and the multiplicity one of extremal pieces.
- **The local Langlands correspondence by geometrization.** The centrality isomorphisms with their hexagons, and the grading functor, are statements about Hecke operators at Iwahori level for legs in Spd 𝒪_C. BunGAndNewtonStrata and ExcursionOperatorsAndSpectralActionPartII treat the Hecke operators without level, with legs on the curve. For coefficients of characteristic ℓ, 12.4 extends T_V(F) over Spd 𝒪_C, and it shows for G_m that these Hecke operators do not come from an action of D_cons(Hk_s) that is compatible with I_E.
- **Global shtukas.** By 12.4 the nearby cycles at a place with Iwahori level are pullbacks of central sheaves, for one leg.
- **Kloosterman sheaves.** KloostermanSheavesAndBesselIsocrystals §1.9 computes the local monodromy of Kloosterman sheaves at 0. It uses 9.4 for the equivariance, the perversity and the unipotent monodromy of nearby cycles, and 12.2 with further level at ∞ for their compatibility with Hecke operators and with Frobenius. The comparison of the monodromy filtration with the weight filtration is not a theorem of this roadmap.
- **Geometric Langlands with tame ramification.** 12.2 and 12.3 give the action of Hecke operators near a point with Iwahori level, and the monodromy of the eigenvalue there. FormalConnectionsOpers treats opers and connections for the dual group on the punctured formal disc, but not this monodromy.
- **Depth-zero local Langlands.** 7.3 gives the central functor with a tame character of the torus and its semisimple and unipotent monodromy. [Fu](#source-fu) applies such sheaves to depth-zero representations. The results there are conditional on a smoothness property of shtuka spaces, which this roadmap does not prove.

## Scope and ownership

**This roadmap owns** the spaces of modifications of torsors under parahoric group schemes at several legs over Spd 𝒪_C, nearby cycles on Hecke stacks over Spd 𝒪_C with their constant terms, the invertibility of standard objects, the Wakimoto objects with the criterion 4.4 and the grading functor, the central functor at every parahoric level with its coherent centrality, filtration, exactness and monodromy, the highest weight arrows, the trace formula 6.1, the central functor with a character sheaf in Layer 7 and the functor F. It also owns the same theorems for the family over a curve, Braden's theorem for linear actions on schemes over a base, the versions with constructible sheaves over ℂ and with D-modules, the comparison of nearby cycles of schemes and v-sheaves for proper schemes, the action of the Iwahori–Hecke category on sheaves on bundles with level at one point, and the nearby cycles of moving Hecke operators.

**Other roadmaps own:**

- hyperbolic localization, ULA sheaves and relative duality for v-stacks: VStackSheavesAndLisseCategories; ULA sheaves on schemes over valuation rings: ClassicalAdicEtaleCohomology;
- hyperbolic localization for arithmetic D-modules and the direct construction of the Satake equivalence for D-modules: KloostermanSheavesAndBesselIsocrystals;
- nearby cycles of schemes over a trait: LefschetzPencilsAndVanishingCycles; nearby cycles of adic spaces: ClassicalAdicEtaleCohomology;
- the comparison of étale, Betti and de Rham theories: ComplexComparisonPartII, EtaleDualityAndPerverseSheaves and MixedHodgeModulesAndIrregularHodgeTheory;
- divisors of legs, their completed rings, and gluing and descent of torsors: RelativeFarguesFontaine;
- the Satake equivalence, the spaces Gr_𝒢 over Spd 𝒪_C with one leg, their cells, semi-infinite orbits on the Grassmannian and bounded admissible loci: GeometricSatakeAndFusion;
- the geometry of tubes, and the normality and connectedness of local models: GeometricSatakeAndFusionPartII;
- stacks of torsors with level and of global shtukas over a finite field, their Hecke stacks also at Iwahori level, their cohomology, and nearby cycles over products of curves for them: GlobalShtukasAndFunctionFieldLanglands; the stack of torsors under a reductive group is also in EndoscopicTransferAndUnitaryTraceComparison §3.1;
- the Grassmannian over powers of A¹ and the affine flag variety with its cells over any field, the Satake equivalence over a separably closed field, and constant terms for Smith theory: SheafTheoreticSmithTheory;
- the Springer resolution, its cohomology and Springer fibres: SpringerResolutionAndCharacteristicCycles. The line bundles L(λ) on the flag variety, with their sections and highest-line embeddings, belong to SchubertGeometry. The T̂-torsor 𝒰, the affine closure X̂, the scheme 𝒴 and the pullbacks 𝒪(λ) of the L(λ) to [Ĝ\Ñ] in 8.1 serve only the functor F, and they belong to Layer 8;
- the Iwahori–Hecke algebra, its Bernstein presentation and its centre: SmoothRepresentationsOfLocalGroups;
- Wakimoto modules of affine Lie algebras: AffineLieAlgebras. They are representations, and the Wakimoto objects of Layer 4 are sheaves;
- perfectoid spaces, diamonds, the Fargues–Fontaine curve and Hecke stacks with legs on the curve: their own roadmaps.

**A separate subject.** The following theorems use F as an input and need further tools. They are outside this roadmap: Iwahori–Whittaker sheaves and the equivalence of Arkhipov and Bezrukavnikov; tilting sheaves; Bezrukavnikov's equivalence between the full Iwahori–Hecke category and coherent sheaves on the Steinberg variety; the trace of Frobenius on these categories; the existence of Hecke eigensheaves; sheaves on the stack of G-bundles on the Fargues–Fontaine curve, except for the second theorem of 12.4.

**Existing formal work.** The library quantum-topology ([QT](#source-qt), Apache 2.0) contains formal definitions of several objects that occur here: affine flags in equal characteristic, standard and costandard objects, nearby cycles for a formalism on schemes, hyperbolic localization on v-stacks, and an interface for an action of coherent sheaves on the Steinberg quotient, in which the images of the torus and of Ĝ are part of the given data. Its authors say that no mathematician has refereed its proofs. The contribution of this roadmap is the constructions and the theorems about them. The targets here are stated on their own terms. Before any code of that library is integrated, its authors should be contacted, as CONTRIBUTING asks.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Mathlib supplies sheafification for a Grothendieck topology and the Laurent and power series rings. Tau Ceti supplies the loop group and the positive loop group of an affine group over a field, the inverse image in the positive loop group of a closed subgroup under evaluation at zero, the coset presheaves, the identification of the fibre over the base coset with the quotient by the closed subgroup, and for GL_n the description of the Iwahori group by the entries below the diagonal. The part *Recalled facts* names the roadmaps that pass from these presheaves to sheaves and to ind-schemes.

### From VStackSheavesAndLisseCategories

VS0.3: vanishing of cohomology with support at one end of S × Spd C. VS1.1 and VS1.2: ULA sheaves, stability under proper pushforward, smooth pullback and exterior products, the projection formula for dualizable objects, and the criterion by the map on the product. VS1.4: hyperbolic localization with Braden's theorem and all base changes, for proper spaces that satisfy the hypothesis of [FS](#source-fs), IV.6.1; 2.3(6) proves this hypothesis for the spaces of this roadmap.

### From RelativeFarguesFontaine

§§3.1, 3.4–3.5: legs over Spd 𝒪_C, their divisors and the affine schemes of these divisors. §§3.8–3.9: the completed rings of a sum of legs, and their product decomposition for disjoint legs. §4.12: the completed local ring at one leg over a geometric point is a complete discrete valuation ring. §6.10: gluing along several legs that may meet. §§7.0, 7.2, 7.5: the Tannakian description of torsors under smooth affine group schemes over 𝒪_E, gluing along a divisor, and its compatibility with base change and with disjoint legs. §7.6(b): v-descent of vector bundles over the completed rings and of isomorphisms outside the divisor; 1.6 deduces the descent of torsors under 𝒢. §7.6(c): the argument that spreads a section of a torsor from a geometric point. Section 1.6 applies this argument to smooth affine 𝒢 that are not reductive.

### From GeometricSatakeAndFusion

§§0.2–0.3, 0.5: local Hecke stacks, legs and their divisors. §0.10: loops of a smooth affine scheme along a divisor. §0.30: proper bounded parts for GL_n with several legs. §§0.8, 0.28–0.29, 0.31–0.32: affine flag spaces over Spd 𝒪_C and over s in both characteristics, their cells, and proper bounded parts. §§0.37, 0.39: bounded loci and products of cells. §§1.3–1.10: semi-infinite orbits, invariance under prounipotent groups, conservativity of constant terms and recognition of ULA sheaves on the Grassmannian. §§2.1, 2.4–2.5, 2.7: the Satake category and convolution. §§3.1, 3.4, 3.7: factorization, fusion and symmetric constant terms. §§4.11, 4.14, 4.16: the weight torus, the dual group with its pinning, and the normalized equivalence. GeometricSatakeAndFusionPartII §0.5: projective schemes over the ring of integers that represent local models for minuscule μ, an example for 11.2; §2.5: the equations of the local model of two lattices in rank 2, used in 5.7.

### From the roadmaps on algebraic and adic étale cohomology

EtaleDualityAndPerverseSheaves §§2.1–2.2, 2.7–2.8: perverse sheaves, recollement, affine maps and the external product. LefschetzPencilsAndVanishingCycles §§0.5–0.8: nearby cycles over a trait with their functoriality and constructibility; §§0.10, 1.9: absolute purity and the nearby cycles of a semistable family with two components; §1.2: the logarithm of a unipotent action of inertia. FourierDeligneTransform §§2.2–2.3, 2.6: character sheaves of commutative groups, their traces, and Kummer sheaves. PerfectoidQuotientsPartII §Q6.1 and PerfectoidSpaces §P1.21: tilting over 𝒪_C and primitive ideals. DiamondsAndVStacks §§D6.3, D6.5–D6.7: torsors under profinite groups, the diamond of an adic space, its étale site and quotients by Galois groups. DiamondSixOperations §§S1.5, S2.4, S4.5: base change, the projection formula and smooth base change. DiamondEtaleCohomology §§C0.18, C2.4, C6.3, C6.7: cohomology of cofiltered limits, left completeness, and invariance under change of the algebraically closed base field. AdicCoefficientsAndComparisons §L0: coefficients that are algebraic over Q_ℓ. §L3: étale sheaves on perfect schemes as sheaves on their v-sheaves. §L4: analytification commutes with proper direct images over a complete discrete valuation ring.

ClassicalAdicEtaleCohomology §5.6, for coefficients killed by a power of ℓ: over a valuation ring with an algebraically closed fraction field, ULA complexes are the extensions Rj_∗ of constructible complexes, where constructible has the meaning of 9.1; over any quasicompact and quasiseparated base, ULA complexes are the left adjoints in the 2-category of kernels, and they are stable under base change. ULA complexes are also the complexes that are locally acyclic after every base change. The lemma and the corollary of 9.1 deduce the stability under proper pushforward and smooth pullback, and the descent along smooth covers, for all coefficients of this roadmap. ClassicalAdicEtaleCohomology §11.1: direct images and analytification over an algebraically closed nonarchimedean field. EtaleCohomologyFoundations §§0.5, F.0.1, F.2.1–F.2.4, F.2.6–F.2.7, F.3, F.3a, F.4.1–F.4.6, F.5, F.10.1: passage to limits, base change, local acyclicity, Künneth formulas, constructible complexes, inertia and its tame quotient, ℓ-adic complexes, Poincaré duality, and Frobenius. AdicCoefficientsAndComparisons `L3/commutation-and-adjoints-27-1-27-3`, `L3/full-faithfulness-27-2`, `L3/rf-shriek-comparison-27-4` and `L4/proper-support-comparison-27-5` are used in Layer 11. `L1/plus-convention-comparison` and `L6/constructible-direct-image-comparison-27-6`: comparison of ∗-extensions from cells, used in 11.2(2). AdicSpacesPartII §§R1.2–R1.3 and AdicSpacesPartIII §R2.8: the analytification of a scheme over a complete field of rank one, and its comparison with the formal completion for proper schemes, used in 11.1.

### From the roadmaps on complex varieties and D-modules

ComplexComparisonPartII §§C6.2–C6.6: comparison of étale and analytic cohomology with finite, integral and rational coefficients. EtaleDualityAndPerverseSheaves §3.5: the comparison functor, its full faithfulness and its compatibility with the operations and with perverse sheaves; for ℓ-adic coefficients its image is described by stable lattices, and 10.2 finds the image without this condition. LefschetzPencilsAndVanishingCycles §0.8a: stalks of nearby cycles as cohomology of Milnor fibres. MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.5, 4.2: constructible sheaves with coefficients ℚ and ℂ, regular holonomic D-modules, the Riemann–Hilbert correspondence, the V-filtration and its comparison with nearby cycles. SpringerResolutionAndCharacteristicCycles §§9.2, 9.7–9.9: Kashiwara's equivalence, equivariant D-modules and the moment map.

### From the roadmaps on the affine Grassmannian and bundles over a curve

SheafTheoreticSmithTheory §§3.0–3.1: loop groups, the Grassmannian over powers of A¹ with its bounded projective parts and its fusion geometry over an arbitrary field, the affine flag variety with its cells and Demazure varieties; the Satake equivalence with fusion symmetry over a separably closed field, for coefficients in the algebraic closure of F_ℓ and its Witt vectors. GlobalShtukasAndFunctionFieldLanglands §§0.1–0.2, 1.3, 1.6, 1.9, 1.14, 2.3, over a finite field: the stack of torsors, the presentation of Hecke stacks by finite jets, étale charts for Iwahori level, the ℓ-adic Satake equivalence, and the smooth map from bounded shtukas to the local model; 12.1 proves what is needed over any algebraically closed field. HeckeStacksAndLocalShtukas §§HS0.1, HS1.2–HS1.3, HS1.9, HS2.9, HS2.18: Hecke stacks over powers of Div¹, the formula for Hecke operators of a split torus, the action of W_E on T_V(F) for lisse F, and the Lubin–Tate description of the nonzero sections of 𝒪(1), used in the second theorem of 12.4. HeckeStacksAndLocalShtukas §§HS2.19–HS2.20: the map from integral local shtukas to the local model quotient, used only to state the border in 12.4. VStackSheavesAndLisseCategories, Layer VS3: lisse sheaves with torsion coefficients are étale sheaves.

### From the roadmaps on groups and categories

ReductiveGroupsPartII §§RG2.1.4, RG2.3.1–RG2.3.3, RG2.4.1–RG2.4.4: the apartment, closed embeddings of smooth affine models into GL_n, Néron models of tori, parahoric groups, the Iwahori–Weyl group, its Bruhat order, products of cells, lengths of translations and the Iwasawa decomposition. ReductiveGroups §§6.2, 7.1–7.4 and Layers 3A, 10B, 10D: linear reductivity in characteristic zero, Borel and parabolic subgroups, the Bruhat decomposition, quotients by closed subgroups, irreducible representations and induced modules by highest weights. TannakianCategories §§1.4, 2.3 and MotivesAndAlgebraicCycles §§6.3, 6.8: the Lie algebra from the fibre functor, quotients and subgroups of Tannakian groups, and the torsor of tensor isomorphisms between two fibre functors; 5.3 uses it for Ĝ and for X-graded functors. LanglandsParameterStacks §4.26: restriction of invariant functions to a torus. SmoothRepresentationsOfLocalGroups §§SR.1.5, SR.5.2: the Bernstein presentation and the centre of the Iwahori–Hecke algebra over a field that contains q^(1/2), and the ℓ-adic logarithm of tame inertia. SpringerResolutionAndCharacteristicCycles §§6.1–6.2: the Springer resolution over a field of characteristic zero, for split connected reductive groups. SchubertGeometry §§3.1, 3.2, 3.5: the line bundles L(λ) on the flag variety with their fibres and degrees, global generation and global sections for dominant λ, and the closed immersion of the highest line for regular λ. SchemeAndStackFoundations §§1.22–1.22a: sheaves on quotient stacks and linearly reductive groups. EnhancedDerivedSheaves §§E3.1, E5:presentability.1, E5:presentability.3, E5:abstract.3–E5:abstract.4: Kan extensions, compact generation, Verdier quotients and monoidal localizations. GeneralizedCohomology §2.11, GeneralAlgebraicKTheoryPartII §3.2, SchemeKTheoryOperations §3.2 and DerivedModuleAlgebra §0.K.1: families of localizations, the theorem on compact objects of a quotient, localization of perfect complexes on schemes, and the Koszul complex.

## References

The letters in brackets are used in the *Source* lines and under “Previous work”.

- <a id="source-ab09"></a>**[AB09]** S. Arkhipov, R. Bezrukavnikov, *Perverse sheaves on affine flags and Langlands dual group*, Israel J. Math. 170 (2009), 135–183, [arXiv:math/0201073](https://arxiv.org/abs/math/0201073).
- <a id="source-abg04"></a>**[ABG04]** S. Arkhipov, R. Bezrukavnikov, V. Ginzburg, *Quantum groups, the loop Grassmannian, and the Springer resolution*, J. Amer. Math. Soc. 17 (2004), 595–678, [arXiv:math/0304173](https://arxiv.org/abs/math/0304173).
- <a id="source-ach21"></a>**[Ach21]** P. N. Achar, *Perverse sheaves and applications to representation theory*, Math. Surveys Monogr. 258, American Mathematical Society, 2021.
- <a id="source-ag15"></a>**[AG15]** D. Arinkin, D. Gaitsgory, *Singular support of coherent sheaves and the geometric Langlands conjecture*, Selecta Math. 21 (2015), 1–199, [arXiv:1201.6343](https://arxiv.org/abs/1201.6343).
- <a id="source-agkrrv"></a>**[AGKRRV]** D. Arinkin, D. Gaitsgory, D. Kazhdan, S. Raskin, N. Rozenblyum, Y. Varshavsky, *The stack of local systems with restricted variation and geometric Langlands theory with nilpotent singular support*, [arXiv:2010.01906](https://arxiv.org/abs/2010.01906).
- <a id="source-agkrrvt"></a>**[AGKRRV-T]** the same authors, *Automorphic functions as the trace of Frobenius*, [arXiv:2102.07906](https://arxiv.org/abs/2102.07906).
- <a id="source-aglr"></a>**[AGLR]** J. Anschütz, I. Gleason, J. Lourenço, T. Richarz, *On the p-adic theory of local models*, version 2, [arXiv:2201.01234](https://arxiv.org/abs/2201.01234).
- <a id="source-alrr24"></a>**[ALRR24]** P. Achar, J. Lourenço, T. Richarz, S. Riche, *A modular ramified geometric Satake equivalence*, [arXiv:2403.10651](https://arxiv.org/abs/2403.10651).
- <a id="source-alwy"></a>**[ALWY]** J. Anschütz, J. Lourenço, Z. Wu, J. Yu, *Gaitsgory's central functor and the Arkhipov–Bezrukavnikov equivalence in mixed characteristic*, version 5, [arXiv:2311.04043](https://arxiv.org/abs/2311.04043).
- <a id="source-ans22"></a>**[Ans22]** J. Anschütz, *Extending torsors on the punctured Spec(A_inf)*, J. Reine Angew. Math. 783 (2022), 227–268, [arXiv:1804.06356](https://arxiv.org/abs/1804.06356).
- <a id="source-ar"></a>**[AR]** P. N. Achar, S. Riche, *Central sheaves on affine flag varieties*, Panoramas et Synthèses 64, Société Mathématique de France, 2025.
- <a id="source-argos"></a>**[ARGOS]** A. Caraiani, J. Fintzen, P. Scholze, *Categorical local Langlands*, programme of the seminar ARGOS, Bonn, winter term 2022/23.
- <a id="source-arh"></a>**[ARH]** E. M. Arasteh Rad, U. Hartl, *Uniformizing the moduli stacks of global G-shtukas*, [arXiv:1302.6351](https://arxiv.org/abs/1302.6351).
- <a id="source-ban22"></a>**[Ban22]** K. Bando, *Relation between the two geometric Satake equivalence via nearby cycle*, Kodai Math. J. 49 (2026), no. 1, [arXiv:2203.12762](https://arxiv.org/abs/2203.12762).
- <a id="source-ban23"></a>**[Ban23]** K. Bando, *Derived Satake category and affine Hecke category in mixed characteristics*, [arXiv:2310.16244](https://arxiv.org/abs/2310.16244).
- <a id="source-bbdg"></a>**[BBDG]** A. Beilinson, J. Bernstein, P. Deligne, O. Gabber, *Faisceaux pervers*, Société Mathématique de France, 2018.
- <a id="source-bbm04"></a>**[BBM04]** A. Beilinson, R. Bezrukavnikov, I. Mirković, *Tilting exercises*, Mosc. Math. J. 4 (2004), 547–557, [arXiv:math/0301098](https://arxiv.org/abs/math/0301098).
- <a id="source-bd04"></a>**[BD04]** A. Beilinson, V. Drinfeld, *Chiral algebras*, American Mathematical Society Colloquium Publications 51, 2004.
- <a id="source-bd84"></a>**[BD84]** J. Bernstein, *Le “centre” de Bernstein*, edited by P. Deligne, in: Representations of reductive groups over a local field, Hermann, 1984, 1–32.
- <a id="source-bd96"></a>**[BD96]** A. Beilinson, V. Drinfeld, *Quantization of Hitchin's fibration and Langlands' program*, 1996.
- <a id="source-bei87"></a>**[Bei87]** A. Beilinson, *How to glue perverse sheaves*, in: K-theory, arithmetic and geometry, Lecture Notes in Math. 1289, Springer, 1987.
- <a id="source-bez03"></a>**[Bez03]** R. Bezrukavnikov, *Quasi-exceptional sets and equivariant coherent sheaves on the nilpotent cone*, Represent. Theory 7 (2003), 1–18, [arXiv:math/0102039](https://arxiv.org/abs/math/0102039).
- <a id="source-bez09"></a>**[Bez09]** R. Bezrukavnikov, *Perverse sheaves on affine flags and nilpotent cone of the Langlands dual group*, Israel J. Math. 170 (2009), 185–206, [arXiv:math/0201256](https://arxiv.org/abs/math/0201256).
- <a id="source-bez16"></a>**[Bez16]** R. Bezrukavnikov, *On two geometric realizations of an affine Hecke algebra*, Publ. Math. Inst. Hautes Études Sci. 123 (2016), 1–67, [arXiv:1209.0403](https://arxiv.org/abs/1209.0403).
- <a id="source-bgmrr"></a>**[BGMRR]** R. Bezrukavnikov, D. Gaitsgory, I. Mirković, S. Riche, L. Rider, *An Iwahori–Whittaker model for the Satake category*, J. Éc. polytech. Math. 6 (2019), 707–735, [arXiv:1806.06527](https://arxiv.org/abs/1806.06527).
- <a id="source-bl94"></a>**[BL94]** J. Bernstein, V. Lunts, *Equivariant sheaves and functors*, Lecture Notes in Mathematics 1578, Springer, 1994.
- <a id="source-bl95"></a>**[BL95]** A. Beauville, Y. Laszlo, *Un lemme de descente*, C. R. Acad. Sci. Paris 320 (1995), 335–340.
- <a id="source-br18"></a>**[BR18]** P. Baumann, S. Riche, *Notes on the geometric Satake equivalence*, [arXiv:1703.07288](https://arxiv.org/abs/1703.07288).
- <a id="source-bra03"></a>**[Bra03]** T. Braden, *Hyperbolic localization of intersection cohomology*, Transform. Groups 8 (2003), 209–216, [arXiv:math/0202251](https://arxiv.org/abs/math/0202251).
- <a id="source-brr20"></a>**[BRR20]** R. Bezrukavnikov, S. Riche, L. Rider, *Modular affine Hecke category and regular unipotent centralizer*, [arXiv:2005.05583](https://arxiv.org/abs/2005.05583).
- <a id="source-bs17"></a>**[BS17]** B. Bhatt, P. Scholze, *Projectivity of the Witt vector affine Grassmannian*, Invent. Math. 209 (2017), 329–423, [arXiv:1507.06490](https://arxiv.org/abs/1507.06490).
- <a id="source-bzchn"></a>**[BZCHN]** D. Ben-Zvi, H. Chen, D. Helm, D. Nadler, *Coherent Springer theory and the categorical Deligne–Langlands correspondence*, Invent. Math. 235 (2024), 255–344, [arXiv:2010.02321](https://arxiv.org/abs/2010.02321).
- <a id="source-bzchn2"></a>**[BZCHN2]** the same authors, *Between coherent and constructible local Langlands correspondences*, [arXiv:2302.00039](https://arxiv.org/abs/2302.00039).
- <a id="source-bzn18"></a>**[BZN18]** D. Ben-Zvi, D. Nadler, *Betti geometric Langlands*, Proc. Sympos. Pure Math. 97.2 (2018), 3–41, [arXiv:1606.08523](https://arxiv.org/abs/1606.08523).
- <a id="source-cvdhs24"></a>**[CvdHS24]** R. Cass, T. van den Hove, J. Scholbach, *Central motives on parahoric flag varieties*, [arXiv:2403.11007](https://arxiv.org/abs/2403.11007).
- <a id="source-del77"></a>**[Del77]** P. Deligne, *Applications de la formule des traces aux sommes trigonométriques*, in: Cohomologie étale, Lecture Notes in Math. 569, Springer, 1977, 168–232.
- <a id="source-dg14"></a>**[DG14]** V. Drinfeld, D. Gaitsgory, *On a theorem of Braden*, [arXiv:1308.3786](https://arxiv.org/abs/1308.3786).
- <a id="source-dg16"></a>**[DG16]** V. Drinfeld, D. Gaitsgory, *Geometric constant term functor(s)*, Selecta Math. 22 (2016), 1881–1951, [arXiv:1311.2071](https://arxiv.org/abs/1311.2071).
- <a id="source-dri13"></a>**[Dri13]** V. Drinfeld, *On algebraic spaces with an action of G_m*, [arXiv:1308.2604](https://arxiv.org/abs/1308.2604).
- <a id="source-dri87"></a>**[Dri87]** V. G. Drinfeld, *Moduli varieties of F-sheaves*, Funct. Anal. Appl. 21 (1987), 107–122.
- <a id="source-dt25"></a>**[DT25]** G. Dhillon, J. Taylor, *The universal monodromic Arkhipov–Bezrukavnikov equivalence*, [arXiv:2501.14156](https://arxiv.org/abs/2501.14156).
- <a id="source-ete23"></a>**[Ete23]** A. Eteve, *Monodromic sheaves, Deligne–Lusztig theory and depth 0 cohomology of stacks of chtoucas*, thesis, Sorbonne Université, 2023.
- <a id="source-fg09"></a>**[FG09]** E. Frenkel, D. Gaitsgory, *D-modules on the affine flag variety and representations of affine Kac–Moody algebras*, Represent. Theory 13 (2009), 477–608, [arXiv:0712.0788](https://arxiv.org/abs/0712.0788).
- <a id="source-fgv02"></a>**[FGV02]** E. Frenkel, D. Gaitsgory, K. Vilonen, *On the geometric Langlands conjecture*, [arXiv:math/0012255](https://arxiv.org/abs/math/0012255).
- <a id="source-fhlr22"></a>**[FHLR22]** N. Fakhruddin, T. Haines, J. Lourenço, T. Richarz, *Singularities of local models*, [arXiv:2208.12072](https://arxiv.org/abs/2208.12072).
- <a id="source-fl10"></a>**[FL10]** M. Finkelberg, S. Lysenko, *Twisted geometric Satake equivalence*, J. Inst. Math. Jussieu 9 (2010), 719–739, [arXiv:0809.3738](https://arxiv.org/abs/0809.3738).
- <a id="source-fs"></a>**[FS]** L. Fargues, P. Scholze, *Geometrization of the local Langlands correspondence*, [arXiv:2102.13459](https://arxiv.org/abs/2102.13459).
- <a id="source-fu"></a>**[Fu]** C. Fu, *Depth-zero local Langlands via shtukas in mixed characteristic*, [arXiv:2610.16445](https://arxiv.org/abs/2610.16445). The results are conditional, as the abstract says.
- <a id="source-gai01"></a>**[Gai01]** D. Gaitsgory, *Construction of central elements in the affine Hecke algebra via nearby cycles*, Invent. Math. 144 (2001), 253–280, [arXiv:math/9912074](https://arxiv.org/abs/math/9912074).
- <a id="source-gai04"></a>**[Gai04]** D. Gaitsgory, *On a vanishing conjecture appearing in the geometric Langlands correspondence*, Ann. of Math. 160 (2004), 617–682, [arXiv:math/0204081](https://arxiv.org/abs/math/0204081).
- <a id="source-gai04b"></a>**[Gai04b]** D. Gaitsgory, *Appendix: braiding compatibilities*, in: Representation theory of algebraic groups and quantum groups, Adv. Stud. Pure Math. 40 (2004), 91–100.
- <a id="source-gel"></a>**[GeL]** A. Genestier, V. Lafforgue, *Chtoucas restreints pour les groupes réductifs et paramétrisation de Langlands locale*, [arXiv:1709.00978](https://arxiv.org/abs/1709.00978).
- <a id="source-gh04"></a>**[GH04]** U. Görtz, T. J. Haines, *The Jordan–Hölder series for nearby cycles on some Shimura varieties and affine flag varieties*, [arXiv:math/0402143](https://arxiv.org/abs/math/0402143).
- <a id="source-gh05"></a>**[GH05]** U. Görtz, T. J. Haines, *Bounds on weights of nearby cycles and Wakimoto sheaves on affine flag manifolds*, [arXiv:math/0502499](https://arxiv.org/abs/math/0502499).
- <a id="source-ghilz"></a>**[GHILZ]** I. Gleason, L. Hamann, A. B. Ivanov, J. Lourenço, K. Zou, *On the schematic and analytic constructions of the local Langlands category*, [arXiv:2606.02799](https://arxiv.org/abs/2606.02799).
- <a id="source-ghw22"></a>**[GHW22]** D. Gulotta, D. Hansen, J. Weinstein, *An enhanced six-functor formalism for diamonds and v-stacks*, [arXiv:2202.12467](https://arxiv.org/abs/2202.12467).
- <a id="source-gin95"></a>**[Gin95]** V. Ginzburg, *Perverse sheaves on a loop group and Langlands' duality*, [arXiv:alg-geom/9511007](https://arxiv.org/abs/alg-geom/9511007).
- <a id="source-gl24"></a>**[GL24]** I. Gleason, J. Lourenço, *Tubular neighborhoods of local models*, Duke Math. J. 173 (2024), 723–743, [arXiv:2204.05526](https://arxiv.org/abs/2204.05526).
- <a id="source-glc1"></a>**[GLC1]** D. Gaitsgory, S. Raskin, *Proof of the geometric Langlands conjecture I: construction of the functor*, [arXiv:2405.03599](https://arxiv.org/abs/2405.03599).
- <a id="source-glc2"></a>**[GLC2]** D. Arinkin, D. Beraldo, J. Campbell, L. Chen, J. Færgeman, D. Gaitsgory, K. Lin, S. Raskin, N. Rozenblyum, *Proof of the geometric Langlands conjecture II: Kac–Moody localization and the FLE*, [arXiv:2405.03648](https://arxiv.org/abs/2405.03648).
- <a id="source-hai14"></a>**[Hai14]** T. J. Haines, *The stable Bernstein center and test functions for Shimura varieties*, London Math. Soc. Lecture Note Ser. 415 (2014), 118–186, [arXiv:1304.6293](https://arxiv.org/abs/1304.6293).
- <a id="source-han23"></a>**[Han23]** D. Hansen, *Beijing notes on the categorical local Langlands conjecture*, [arXiv:2310.04533](https://arxiv.org/abs/2310.04533).
- <a id="source-hj24"></a>**[HJ24]** D. Hansen, C. Johansson, *A note on the cohomology of moduli spaces of local shtukas*, [arXiv:2404.04083](https://arxiv.org/abs/2404.04083).
- <a id="source-hlr24"></a>**[HLR24]** T. J. Haines, J. Lourenço, T. Richarz, *On the normality of Schubert varieties: remaining cases in positive characteristic*, Ann. Sci. Éc. Norm. Supér. 57 (2024), 895–959, [arXiv:1806.11001](https://arxiv.org/abs/1806.11001).
- <a id="source-hm26"></a>**[HM26]** D. Hansen, L. Mann, *The categorical local Langlands conjecture*, [arXiv:2606.00983](https://arxiv.org/abs/2606.00983).
- <a id="source-hn01"></a>**[HN01]** T. Haines, B. C. Ngô, *Nearby cycles for local models of some Shimura varieties*, [arXiv:math/0103047](https://arxiv.org/abs/math/0103047).
- <a id="source-hn02"></a>**[HN02]** T. Haines, B. C. Ngô, *Alcoves associated to special fibers of local models*, Amer. J. Math. 124 (2002), 1125–1152, [arXiv:math/0103048](https://arxiv.org/abs/math/0103048).
- <a id="source-hny"></a>**[HNY]** J. Heinloth, B. C. Ngô, Z. Yun, *Kloosterman sheaves for reductive groups*, [arXiv:1005.2765](https://arxiv.org/abs/1005.2765).
- <a id="source-hpr20"></a>**[HPR20]** X. He, G. Pappas, M. Rapoport, *Good and semi-stable reductions of Shimura varieties*, J. Éc. polytech. Math. 7 (2020), 497–571, [arXiv:1804.09615](https://arxiv.org/abs/1804.09615).
- <a id="source-hr08"></a>**[HR08]** T. Haines, M. Rapoport, *On parahoric subgroups*, Adv. Math. 219 (2008), 188–198.
- <a id="source-hr20"></a>**[HR20]** T. J. Haines, T. Richarz, *The test function conjecture for local models of Weil-restricted groups*, Compos. Math. 156 (2020), 1348–1404, [arXiv:1805.07081](https://arxiv.org/abs/1805.07081).
- <a id="source-hr21"></a>**[HR21]** T. J. Haines, T. Richarz, *The test function conjecture for parahoric local models*, J. Amer. Math. Soc. 34 (2021), 135–218, [arXiv:1801.07094](https://arxiv.org/abs/1801.07094).
- <a id="source-hr23"></a>**[HR23]** T. J. Haines, T. Richarz, *Normality and Cohen–Macaulayness of parahoric local models*, J. Eur. Math. Soc. 25 (2023), 703–729, [arXiv:1903.10585](https://arxiv.org/abs/1903.10585).
- <a id="source-hs23"></a>**[HS23]** D. Hansen, P. Scholze, *Relative perversity*, Commun. Am. Math. Soc. 3 (2023), 631–668, [arXiv:2109.06766](https://arxiv.org/abs/2109.06766).
- <a id="source-hz23"></a>**[HZ23]** D. Hansen, B. Zavyalov, *Arithmetic properties of ℓ-adic étale cohomology and nearby cycles of rigid-analytic spaces*, [arXiv:2301.01800](https://arxiv.org/abs/2301.01800).
- <a id="source-ill06"></a>**[Ill06]** L. Illusie, *Vanishing cycles over general bases, after P. Deligne, O. Gabber, G. Laumon and F. Orgogozo*, 2006.
- <a id="source-ilz"></a>**[ILZ]** A. Iyengar, M. Lin, K. Zou, *Geometric Casselman–Shalika in mixed characteristic*, [arXiv:2408.07953](https://arxiv.org/abs/2408.07953).
- <a id="source-im65"></a>**[IM65]** N. Iwahori, H. Matsumoto, *On some Bruhat decomposition and the structure of the Hecke rings of p-adic Chevalley groups*, Publ. Math. IHES 25 (1965), 5–48.
- <a id="source-kl87"></a>**[KL87]** D. Kazhdan, G. Lusztig, *Proof of the Deligne–Langlands conjecture for Hecke algebras*, Invent. Math. 87 (1987), 153–215.
- <a id="source-kp23"></a>**[KP23]** T. Kaletha, G. Prasad, *Bruhat–Tits theory: a new approach*, New Mathematical Monographs 44, Cambridge University Press, 2023.
- <a id="source-laf18"></a>**[Laf18]** V. Lafforgue, *Chtoucas pour les groupes réductifs et paramétrisation de Langlands globale*, J. Amer. Math. Soc. 31 (2018), 719–891, [arXiv:1209.5352](https://arxiv.org/abs/1209.5352).
- <a id="source-lau87"></a>**[Lau87]** G. Laumon, *Correspondance de Langlands géométrique pour les corps de fonctions*, Duke Math. J. 54 (1987), 309–359.
- <a id="source-llaf02"></a>**[LLaf02]** L. Lafforgue, *Chtoucas de Drinfeld et correspondance de Langlands*, Invent. Math. 147 (2002), 1–241.
- <a id="source-lus83"></a>**[Lus83]** G. Lusztig, *Singularities, character formulas and a q-analogue of weight multiplicities*, Astérisque 101–102 (1983), 208–229.
- <a id="source-lus89"></a>**[Lus89]** G. Lusztig, *Affine Hecke algebras and their graded version*, J. Amer. Math. Soc. 2 (1989).
- <a id="source-ly20"></a>**[LY20]** G. Lusztig, Z. Yun, *Endoscopy for Hecke categories, character sheaves and representations*, Forum Math. Pi 8 (2020), e12, [arXiv:1904.01176](https://arxiv.org/abs/1904.01176).
- <a id="source-lzag"></a>**[LZ-AG]** J. Lourenço, K. Zou, *Arbeitsgemeinschaft on the Bezrukavnikov equivalence*, seminar programme.
- <a id="source-lz19"></a>**[LZ19]** Q. Lu, W. Zheng, *Duality and nearby cycles over general bases*, Duke Math. J. 168 (2019), 3135–3213, [arXiv:1712.10216](https://arxiv.org/abs/1712.10216).
- <a id="source-mv07"></a>**[MV07]** I. Mirković, K. Vilonen, *Geometric Langlands duality and representations of algebraic groups over commutative rings*, Ann. of Math. 166 (2007), 95–143, [arXiv:math/0401222](https://arxiv.org/abs/math/0401222).
- <a id="source-np01"></a>**[NP01]** B. C. Ngô, P. Polo, *Résolutions de Demazure affines et formule de Casselman–Shalika géométrique*, J. Algebraic Geom. 10 (2001), 515–547, [arXiv:math/0005022](https://arxiv.org/abs/math/0005022).
- <a id="source-ny19"></a>**[NY19]** D. Nadler, Z. Yun, *Spectral action in Betti geometric Langlands*, Israel J. Math. 232 (2019), 299–349, [arXiv:1611.04078](https://arxiv.org/abs/1611.04078).
- <a id="source-pr08"></a>**[PR08]** G. Pappas, M. Rapoport, *Twisted loop groups and their affine flag varieties*, Adv. Math. 219 (2008), 118–198.
- <a id="source-pr24"></a>**[PR24]** G. Pappas, M. Rapoport, *p-adic shtukas and the theory of global and local Shimura varieties*, Camb. J. Math. 12 (2024), 1–164, [arXiv:2106.08270](https://arxiv.org/abs/2106.08270).
- <a id="source-prs13"></a>**[PRS13]** G. Pappas, M. Rapoport, B. Smithling, *Local models of Shimura varieties, I. Geometry and combinatorics*, Handbook of moduli III (2013), 135–217, [arXiv:1011.5551](https://arxiv.org/abs/1011.5551).
- <a id="source-pz13"></a>**[PZ13]** G. Pappas, X. Zhu, *Local models of Shimura varieties and a conjecture of Kottwitz*, Invent. Math. 194 (2013), 147–254, [arXiv:1110.5588](https://arxiv.org/abs/1110.5588).
- <a id="source-qt"></a>**[QT]** *quantum-topology*, a Lean library, [github.com/formal-math-library/quantum-topology](https://github.com/formal-math-library/quantum-topology), Apache 2.0.
- <a id="source-rei12"></a>**[Rei12]** R. C. Reich, *Twisted geometric Satake equivalence via gerbes on the factorizable Grassmannian*, Represent. Theory 16 (2012), 345–449, [arXiv:1012.5782](https://arxiv.org/abs/1012.5782).
- <a id="source-ric14"></a>**[Ric14]** T. Richarz, *A new approach to the geometric Satake equivalence*, Doc. Math. 19 (2014), 209–246, [arXiv:1207.5314](https://arxiv.org/abs/1207.5314).
- <a id="source-ric16"></a>**[Ric16]** T. Richarz, *Affine Grassmannians and geometric Satake equivalences*, Int. Math. Res. Not. 2016, 3717–3767, [arXiv:1311.1008](https://arxiv.org/abs/1311.1008).
- <a id="source-ric"></a>**[Ric19]** T. Richarz, *Spaces with G_m-action, hyperbolic localization and nearby cycles*, J. Algebraic Geom. 28 (2019), 251–289, [arXiv:1611.01669](https://arxiv.org/abs/1611.01669).
- <a id="source-rw21"></a>**[RW21]** A. Romanov, G. Williamson, *Langlands correspondence and Bezrukavnikov's equivalence*, [arXiv:2103.02329](https://arxiv.org/abs/2103.02329).
- <a id="source-sat63"></a>**[Sat63]** I. Satake, *Theory of spherical functions on reductive algebraic groups over p-adic fields*, Publ. Math. IHES 18 (1963), 5–69.
- <a id="source-sch6"></a>**[Sch-6]** P. Scholze, *Six-functor formalisms*, lecture notes.
- <a id="source-schgl"></a>**[Sch-GL]** P. Scholze, *Geometric Langlands (after Gaitsgory, Raskin, …)*, Séminaire Bourbaki, exposé 1252.
- <a id="source-schm"></a>**[Sch-M]** P. Scholze, *Geometrization of the local Langlands correspondence, motivically*, [arXiv:2501.07944](https://arxiv.org/abs/2501.07944).
- <a id="source-schwb"></a>**[Sch-WB]** P. Scholze, *Wild Betti sheaves*, [arXiv:2505.24599](https://arxiv.org/abs/2505.24599).
- <a id="source-sch17"></a>**[Sch17]** P. Scholze, *Étale cohomology of diamonds*, [arXiv:1709.07343](https://arxiv.org/abs/1709.07343).
- <a id="source-sw20"></a>**[SW20]** P. Scholze, J. Weinstein, *Berkeley lectures on p-adic geometry*, Annals of Mathematics Studies 207, Princeton University Press, 2020.
- <a id="source-var04"></a>**[Var04]** Y. Varshavsky, *Moduli spaces of principal F-bundles*, Selecta Math. 10 (2004), 131–166, [arXiv:math/0205130](https://arxiv.org/abs/math/0205130).
- <a id="source-ver83"></a>**[Ver83]** J.-L. Verdier, *Spécialisation de faisceaux et monodromie modérée*, Astérisque 101–102 (1983), 332–364.
- <a id="source-xue20"></a>**[Xue20]** C. Xue, *Smoothness of cohomology sheaves of stacks of shtukas*, [arXiv:2012.12833](https://arxiv.org/abs/2012.12833).
- <a id="source-zhu14"></a>**[Zhu14]** X. Zhu, *On the coherence conjecture of Pappas and Rapoport*, Ann. of Math. 180 (2014), 1–85, [arXiv:1012.5979](https://arxiv.org/abs/1012.5979).
- <a id="source-zhu15"></a>**[Zhu15]** X. Zhu, *The geometric Satake correspondence for ramified groups*, Ann. Sci. Éc. Norm. Supér. 48 (2015), 409–451, [arXiv:1107.5762](https://arxiv.org/abs/1107.5762).
- <a id="source-zhu17"></a>**[Zhu17]** X. Zhu, *Affine Grassmannians and the geometric Satake in mixed characteristic*, Ann. of Math. 185 (2017), 403–492, [arXiv:1407.8519](https://arxiv.org/abs/1407.8519).
- <a id="source-zhu17b"></a>**[Zhu17b]** X. Zhu, *An introduction to affine Grassmannians and the geometric Satake equivalence*, IAS/Park City Math. Ser. 24 (2017), 59–154, [arXiv:1603.05593](https://arxiv.org/abs/1603.05593).
- <a id="source-zhu20"></a>**[Zhu20]** X. Zhu, *Coherent sheaves on the stack of Langlands parameters*, [arXiv:2008.02998](https://arxiv.org/abs/2008.02998).
- <a id="source-zhu25"></a>**[Zhu25]** X. Zhu, *Tame categorical local Langlands correspondence*, [arXiv:2504.07482](https://arxiv.org/abs/2504.07482).
- <a id="source-zou22"></a>**[Zou22]** K. Zou, *The categorical form of Fargues' conjecture for tori*, [arXiv:2202.13238](https://arxiv.org/abs/2202.13238).
- <a id="source-zou25"></a>**[Zou25]** K. Zou, *Categorical local Langlands for GL_n for parameters of Langlands–Shahidi type with integral coefficients*, [arXiv:2504.06499](https://arxiv.org/abs/2504.06499).
- <a id="source-zou26"></a>**[Zou26]** K. Zou, *On the action of the center in the ℓ-adic categorical Langlands program*, [arXiv:2606.22747](https://arxiv.org/abs/2606.22747).
