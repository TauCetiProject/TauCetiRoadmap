# Roadmap: arithmetic tensor product formula, part X

**Summary.** The results this roadmap ultimately serves, each reached in a source collection's formal assemblies from named inputs, are: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies take as a hypothesis that one scene, the star scene, has modular prices, the hypothesis that PressureLawsAndTaggedPacketsPartII and ActivationOfProjectedProducts are written over; this tenth and last part of the family begun by ArithmeticTensorProductFormula proves it.

Its objects are rational tensors placed on a set of sites, prices on the sites at a width function for the trivial absolute value of ℚ (ArithmeticTensorProductFormulaPartII), and a comparison with two errors: (L, t) ⪯ (M, u) when, for every c ≥ 1 and all large n, the n-th power of t is a sum of at most 2^⌊n/c⌋ products of local maps of height O(n) applied to the n-th power of u, up to an error within 2^(−cn) of a multiple of 2^(cn). A price respects ⪯ when it is monotone for it; a *modular price* on a set of sites is a price whose pull-backs to finite sets respect ⪯. The tripod T is three half-lines glued at their origins with the tree distance, and a *grove* is a finitely supported family of points of T indexed by a set of axes.

Headline theorems:
- *Duality.* For a finite nonempty set S of sites, (L, t) ⪯ (M, u) if and only if P(L, t) ≤ P(M, u) for every width function W and every price P on S at W that respects ⪯.
- *Products of lines and tripods.* For every finite set A and integer m ≥ 0, every metric space with a distance-preserving map into the ℓ² product ℝ^m × T^A carries, on each finite subset, a price for the trivial absolute value of ℚ that respects ⪯ and whose pair distance W({x, y}) is the distance.
- *The star scene has modular prices.* For every set I of axes and every finite set s of points of ℝ × (groves on I), some width W on the subsets of s and some price on s at W that respects ⪯ have W({x, y}) = (|x₁ − y₁|² + Σ_i d_T(x₂,ᵢ, y₂,ᵢ)²)^(1/2) for all x, y ∈ s.

ArithmeticTensorProductFormulaPartII supplies prices at a width and their geometry; ArithmeticTensorProductFormulaPartIX flats over ℚ in every dimension, which give the Euclidean base; ArithmeticTensorPrices the comparison ⪯₂ of dyadic tensors on parties, of which ⪯ is the placed form; PressureLawsAndTaggedPacketsPartII the definitions of ⪯, of the prices that respect it, of modular tables and of scenes with modular prices, whose theory is proved here; CATZeroSpaces the CN inequality, wedges of rays, finite-support ℓ² products and rigidity across two half-spaces.

Below, Layer 1 proves the calculus of ⪯ and its duality against prices; Layer 2 modular prices of site sets and scenes, with Euclidean ones from dual-test prices; Layer 3 stars, groves, richness, capacity, clones and the step from P to P × T; Layer 4 the theorems on products of lines and tripods and on the star scene, and the comparison with the manuscript.

## Conventions

- **Family.** Parts I, II, …, X of the family are ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartII, …, ArithmeticTensorProductFormulaPartX. Sections of the other parts are cited by roadmap name and section, with their clause labels (ArithmeticTensorProductFormulaPartII §4.6, clause (c)).
- **Clause labels.** The roadmaps that use this one (Downstream consumers, below) cite it in a numbering of their own, §1–§13 with lettered clauses, which is not the numbering of the sections here. Here §1 is 1.1–1.2, §2 is 1.3–1.4, §3 is 1.5–1.7, §4 is 2.1–2.3, §5 is 2.4–2.5, §6(a) is 2.6 and §6(b) is 2.8, §7 is 3.1–3.3, §8 is 3.4 with its clause (iii) in 3.11 and (iv) in 3.12, §9 is 3.5–3.8, §10 is 3.9, §11(a) is 3.10 and §11(b) is 3.11, §12(a) is 4.2, §12(b) is 4.3, and §13 is 4.4. Each clause keeps its letter or numeral. Sections without a counterpart there are 1.7 (stated there as a remark), 2.7, 3.6 and 4.1.
- **Sources and statuses.**
  - OAI26lib is the collection's Lean library, read as text at commit 25d68c0 of the openai/math repository and not built. Locators are paths under lean/OAI/NumberTheory with declaration names in plain type; RC is RankCircuits and St is EllipticRank/Star. A statement with a declaration and a closed term there is said to be *proved in the collection's Lean development*. No statement here rests on that development being free of sorry or of extra axioms: each is this roadmap's target, with the library's route as a guide.
  - OAI26RHE is the manuscript *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* and ATG the manuscript *Arithmetic tensor geometry*, cited by printed number and page. Both are machine-written and unrefereed; 4.4 and the comparisons use them, and no route rests on them. "The manuscript states" introduces a statement only the manuscript makes.
  - *T1*: the route written in the section is complete from Mathlib, Tau Ceti, the cited roadmap sections and earlier sections; in "T1 given X", X names the sections on the route that are of status T2 or rest on one, or a supplier section that the route applies whole. *T2*: the statement is exact and the route is the library's, its main steps named in order with what each takes; the detailed proof is the library's, at the files named.
- **Units and values.** Logarithms are natural and prices are in nats. Values lie in ℝ ∪ {−∞} (Mathlib `WithBot ℝ`), with −∞ + x = −∞ and r·(−∞) = −∞ for r > 0. soft_w(x₁, …, x_m) = w·ln Σ_i e^(x_i/w) for w > 0 and max_i x_i for w = 0, as in the Conventions of ArithmeticTensorProductFormula. Dual-test prices (ArithmeticTensorPricesPartII §8.4) are in bits.
- **Tensors on sites.** S is a set of sites. A *tensor* (L, t) on S is a layout L of a finite set X on S (ArithmeticTensorProductFormulaPartII §3.1, clause (a)) with t : X → ℚ; X is its index set. L^n and t^⊗n are powers, (L × M, t ⊗ u) products, f_*L the transport along f : S → S′, and Δ_s(X) and wire_ab(X) the labels and wires, all as there. For finite nonempty S, β = Δ_S(2) is the binary label with one leg at each site, and B its layout. A tensor is *integral* when its entries are integers.
- **Prices.** A *width function* on S gives a real W(s) to every finite s ⊆ S, with W(s) ≥ 0 for s nonempty and W({a}) = 0. "A price on S at W" is a price on S at W for the trivial absolute value of ℚ (ArithmeticTensorProductFormulaPartII §3.2, clause (b)), and "a price on S" is one at some width function. At the trivial absolute value law (3) reads P(L, ct) = P(L, t) for c ≠ 0, and law (4) holds for every pure kernel with rational entries. The pair distance is d(a, b) = W({a, b}). The wire laws, insertion and the CN inequality of ArithmeticTensorProductFormulaPartII §§4.2, 4.4 and 4.6 hold for every price, so no statement here carries them as a hypothesis.
- **Two kinds of pure kernel.** A pure kernel of ArithmeticTensorProductFormulaPartII §3.1 is a rational scalar times a product of local factors; a pure kernel *of height k* (1.1) has no scalar and local factors with dyadic values of height k.
- **Metric products.** For metric spaces P and Q, P × Q is the ℓ² product (Mathlib `WithLp` 2), with d² = d_P² + d_Q². E and F are real inner product spaces, finite-dimensional where said; ℝ^k is Mathlib `EuclideanSpace ℝ (Fin k)`.
- **Three flats.** A *flat over ℚ* on a metric space is a dual-test price over ℚ whose wire pseudometric is the distance (ArithmeticTensorProductFormulaPartIII §2.1); (F_E) says that E carries one and (F_k) is (F_E) for E = ℝ^k. An *apartment of the star scene* (3.2) is a map of a Euclidean space into groves. A *Euclidean chart through o* (3.4) is a distance-preserving map of a real inner product space into a metric space sending 0 to o. The three are different objects.
- **Two modular prices.** A *modular price on S* (2.1) is a width function with a price at it that preserves ⪯. A modular price of ArithmeticTensorPrices §4.2 is a price over ℚ on tensors with one leg per party that is monotone for ⪯₂ on tensors with entries 0 and 1. 1.7 states how the first gives the second.
- **Formal statements.** The roadmap's Lean file states, with `sorry`:
  - the transitivity 1.3(ii), `ModularLE.trans`, and the duality 1.6(ii), `modularLE_iff_forall_respectsComparison`;
  - Euclidean modular prices in every dimension 2.8, `hasModularPrice_of_finiteDimensional`;
  - the Gaussian inequality 3.6, `pow_card_add_one_le_sum_of_apexGain_le`, and the step 3.11, `IsRichSpace.withLp_prod_tripod`;
  - the richness of products of lines and tripods 4.1, `isRichSpace_of_isometry` and `exists_isPrice_respectsComparison_of_isometry`, and the theorem on the star scene 4.2(a′), `exists_isPrice_respectsComparison_starSceneSite`.

  It restates under this roadmap's name the definitions of ArithmeticTensorProductFormulaPartII they need, as the earlier parts restate those of ArithmeticTensorProductFormula: layouts `IsLayout`, products `prodData`, support `IsSupportedIn`, pure kernels `IsPureKernel`, block families `IsBlockFamily`, transport `mapData`, powers `powData`, candidate prices `PriceFn`, the soft maximum `softMax`, the charge `logCharge` and prices at a width function `IsPrice`, with the Gaussian width `gaussianWidth` of ArithmeticTensorProductFormula §1.1. The other definitions that the statements need, among them those of PressureLawsAndTaggedPacketsPartII §1.13 recalled in 1.1, 1.2 and 1.5(a), are named in their sections. 2.6 is not stated there: dual-test prices (ArithmeticTensorPricesPartII §8.4) are not defined in the pinned libraries.
- **Types** live in the lowest universe, as in the library.

## Layer 1: modular comparison of placed rational tensors

The comparison ⪯ is the two-error comparison of ArithmeticTensorPrices §4.1, extended from dyadic tensors with one leg per party to rational tensors on layouts, with one parameter for precision and rate. It and the approximation it rests on are defined in PressureLawsAndTaggedPacketsPartII §1.13 and recalled in 1.1–1.2. This layer proves that it is a preorder compatible with products, transport, sums into a label and roots, and that the prices respecting it determine it.

### 1.1 Heights, pure kernels of bounded height, mixtures and approximation

(a) These definitions are those of PressureLawsAndTaggedPacketsPartII §1.13(a), recalled here. Let (L, t) and (M, u) be tensors on S with index sets X and Y.
- A rational x has *height* at most k, for an integer k ≥ 0, if |x| ≤ 2^k and 2^k·x is an integer.
- A kernel f : X × Y → ℚ is *pure of height k* if f(x, y) = Π_(s∈s₀) f_s(x, y) for a finite set s₀ of sites, where each f_s is seen at s by L × M (it depends only on the class of its argument for the relation of L × M at s) and every value of every f_s has height at most k. The empty product, the kernel 1, is pure of height 0.
- A *mixture of height k and rank r* is a sum of at most 2^r pure kernels of height k.
- A rational e is *b-close to 2^b·ℤ* if |e − 2^b·z| ≤ 2^(−b) for some integer z.
- (L, t) is *(b, k, r)-approximated* by (M, u) if some mixture f of height k and rank r makes t(x) − Σ_y f(x, y)·u(y) b-close to 2^b·ℤ for every x ∈ X.

PressureLawsAndTaggedPacketsPartII §1.13(a) and the library write the product over all sites with Mathlib `finprod`, whose value on a family with infinitely many factors different from 1 is 1. On a tensor of finite index set the factors are constant off the finite support of L × M, and the class of pure kernels is the same in both forms: a finite product extends by factors 1, and a `finprod` either is a finite product or is the kernel 1.

API:
- Heights: height k implies height k′ for k′ ≥ k; a product of rationals of heights k and k′ has height k + k′; a sum has height at most the larger plus 1. These are the dyadic heights of ArithmeticTensorPrices §3.1 restricted to ℚ, whose dyadic numbers have power-of-two denominators.
- Closeness: b-close implies b′-close to 2^(b′)·ℤ for b′ ≤ b; if e and e′ are b-close with b ≥ 1, then e + e′ is (b − 1)-close. For rationals, b-closeness to 2^b·ℤ is the b-closeness of ArithmeticTensorPrices §3.1 restricted to ℚ, its Gaussian integer taken in ℤ by real parts.
- Mixtures: the tensor product of a mixture of height k and rank r on L × M with one of height k′ and rank r′ on L′ × M′ is a mixture of height k + k′ and rank r + r′ on the product layouts.
- For L = M the identity kernel, the product over the sites of the support of L of the indicators [x ~_s y], is pure of height 0: two elements with the same data at every site are equal, as L separates.

In Suggested.lean heights are `HasHeight`, pure kernels of height k `IsPureOfHeight`, mixtures `IsMixture`, closeness `IsCloseToMultiple`, approximation `IsApproximatedBy` and tensor powers `tensorPow`; data on a type X is a family of equivalence relations on X indexed by the sites, as in ArithmeticTensorProductFormulaPartII §3.1, and a pure kernel of height k is written as a product over a finite set of sites.

*Needs:* PressureLawsAndTaggedPacketsPartII §1.13; ArithmeticTensorProductFormulaPartII §3.1; ArithmeticTensorPrices §3.1; Mathlib `finprod`.

Locators: OAI26lib RC/Modular/Comparison.lean (Small, Pure, Mixture, Error, applyK, Approx).

*Status:* definitions, recalled from PressureLawsAndTaggedPacketsPartII §1.13(a); the API T1.

**Checks.**

- *Heights.* 3/4 has height 2 (|3/4| ≤ 4 and 4·3/4 = 3) and not height 1 (2·3/4 = 3/2); 5 has height 3 and not height 2; 1/3 has no height.
- *Closeness is to multiples of 2^b, not to 0.* 2^b + 2^(−b) is b-close to 2^b·ℤ (z = 1), although it is far from 0. For b ≥ 1, 1.5·2^(−b) is not b-close: z = 0 leaves an error 1.5·2^(−b) > 2^(−b), and z ≠ 0 an error at least 2^b − 1.5·2^(−b).

### 1.2 Modular comparison

(b) *Modular comparison.* (L, t) ⪯ (M, u) if for every integer c ≥ 1 there is an integer k ≥ 0 such that, for all large n, (L^n, t^⊗n) is (cn, kn, ⌊n/c⌋)-approximated by (M^n, u^⊗n). One parameter c raises the precision and lowers the rate of the mixture together. This is the modular comparison of PressureLawsAndTaggedPacketsPartII §1.13(b), recalled here. In Suggested.lean, ⪯ is `ModularLE`.

Remark (T1). Let S be finite with at least two points, L and M layouts with one leg at each site, and t, u with dyadic entries. Then (L, t) ⪯ (M, u) if and only if t ⪯₂ u in the sense of ArithmeticTensorPrices §4.1 with J = S. For real numbers the closeness of ArithmeticTensorPrices §3.1 may be taken with an integer multiple and a real error, which is the closeness of 1.1. A pure kernel of height kn on these layouts is one dyadic matrix of height kn at each site, and one such matrix per party is a pure kernel. Given c, take ε < 1/c, so that 2^(εn) ≤ 2^⌊n/c⌋ for large n, and k the C of ⪯₂ at (ε, c). Given ε and c, take c′ = max(c, ⌈1/ε⌉) and C the k of ⪯ at c′: then 2^⌊n/c′⌋ ≤ 2^(εn), and c′n-closeness implies cn-closeness. PressureLawsAndTaggedPacketsPartII §1.13(b) explains the same equivalence beside its definition, with ε = 1/(2c); the Remark, with its status T1, is this roadmap's statement, and 1.7 rests on it.

ATG Definition 5.1 (p. 12) states the manuscript's comparison of dyadic tensors, with a restriction of 2^(εn) direct copies, a high error in 2^(cn)·ℤ, a low error and ε and c independent; ATG Lemma 5.2 (p. 12) states that it is a semiring preorder monotone for flattening ranks. By the Remark it is ⪯ on dyadic tensors with one leg per party.

*Needs:* §1.1; PressureLawsAndTaggedPacketsPartII §1.13; ArithmeticTensorPrices §§3.1 and 4.1; ArithmeticTensorPrices §4.2 (for the last Check only).

Locators: OAI26lib RC/Modular/Comparison.lean (Comparison); ATG Definition 5.1 and Lemma 5.2 (p. 12), compared.

*Status:* definition, recalled from PressureLawsAndTaggedPacketsPartII §1.13(b); the Remark T1.

**Checks.**

- *Reflexivity by hand.* (L, t) ⪯ (L, t): the identity kernel of 1.1 is a mixture of height 0 and rank 0 with error 0, at every c and n.
- *An entry 1 cannot be approximated from 0.* If some entry of t is 1, then (L, t) ⪯ (M, 0) fails: at c = 1 and n ≥ 1 the entry 1 of t^⊗n would satisfy |1 − 2^n·z| ≤ 2^(−n) for an integer z, but z = 0 gives 1 and z ≠ 0 gives at least 2^n − 1.
- *A wire is not below a scalar.* On two sites a and b, wire_ab(2), the identity matrix with one leg at each site, is not ⪯ the scalar 1 with legs of dimension 1, since by the Remark this is I₂ ⋠₂ ⟨1⟩, which the flattening rank 2 > 1 excludes (ArithmeticTensorPrices §4.2). The reverse comparison holds by a restriction with entries 0 and 1.

### 1.3 The calculus: restrictions, transport and products

Let S be finite and nonempty, and all index sets finite.

Prove:
- (i) If t(x) = Σ_y u(y)·f(y, x) for a pure kernel f of ArithmeticTensorProductFormulaPartII §3.1 from (M, u) to (L, t), then (L, t) ⪯ (M, u). Hence ⪯ is reflexive, (L, t·d) ⪯ (L, t) for every d ∈ ℚ, (L, t) ⪯ (L, t·d) for d ≠ 0, (L, 0) ⪯ (M, u), and (L × M, t ⊗ u) ⪯ (M × L, u ⊗ t).
- (ii) ⪯ is transitive.
- (iii) For a map a : S → S′ with S′ finite, here with S finite and possibly empty, (L, t) ⪯ (M, u) gives (a_*L, t) ⪯ (a_*M, u).
- (iv) (L, t) ⪯ (M, u) gives (L × N, t ⊗ v) ⪯ (M × N, u ⊗ v) for every tensor (N, v); together with (N, v) ⪯ (N′, v′) it gives (L × N, t ⊗ v) ⪯ (M × N′, u ⊗ v′).

Route (outline, the library's steps).
1. (i) Factor the kernel into local factors and clear all their denominators with one integer d. At the n-th power the kernel is an integral pure kernel times a scalar; round that scalar to a dyadic number of height (c + k)n, where 2^k bounds the entries of the tensor, so that the rounding error stays within 2^(−cn).
2. (ii) Compose the two approximations. The error of the second, carried through the mixture of the first, is controlled once the second precision is chosen after the height of the first, as in step 1 of the route of ArithmeticTensorPricesPartII §5.1.
3. (iii) A factor seen at s is seen at a(s) by the transported layouts; the heights grow by at most the factor |S|.
4. (iv) Clear the denominators of v and carry its entries as a spectator beside the approximation, then compose with the exchange of factors of (i).

The roadmap repository has, for dyadic tensors with one leg per party, transitivity and compatibility of ⪯₂ with ⊗ and ⊕ (ArithmeticTensorPricesPartII §5.1) and the restriction case of (i) (ArithmeticTensorPrices §4.1); the forms here are for rational tensors on layouts.

In Suggested.lean, (ii) is `ModularLE.trans`, for layouts of finite sets on a finite nonempty set of sites.

*Needs:* §1.2; ArithmeticTensorProductFormulaPartII §3.1; ArithmeticTensorPrices §3.1.

Locators: OAI26lib RC/Modular/Calculus.lean (map, of_pure, trans, of_res, refl, scalar, unscale, swap, spectator, spectator_left, tmul), with RC/Modular/Approx.lean, proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *The order of choices.* In (ii) the precision of the second comparison depends on the height k of the first, which depends on c. With the second precision fixed first, the error of the second, multiplied by entries of size 2^(kn) of the first mixture, exceeds 2^(−cn) once k is larger than that precision.
- *One site.* On a single site every rational matrix is a pure kernel of ArithmeticTensorProductFormulaPartII §3.1, so a tensor t is the image of any u ≠ 0 under one, and (i) gives t ⪯ u whenever u ≠ 0.

### 1.4 Sums, nonvanishing, normalisation and roots

Let S be finite and nonempty, and all index sets finite.

Prove:
- (v) If (L, t) ⪯ (M, u) and (L, t′) ⪯ (M, u), and u is integral with an entry 1, then (L, t + t′) ⪯ (M × B, u ⊗ β).
- (vi) If (L, t) ⪯ (M, u) and t ≠ 0, then u ≠ 0.
- (vii) Every t ≠ 0 has an integral t′ on L with an entry 1 such that (L, t) ⪯ (L, t′) ⪯ (L, t).
- (viii) Let t be integral and u have an entry 1. If for every c ≥ 1 there are k and p ≥ 1 such that for all large n the tensor (L^(pn), t^⊗pn) is (cpn, kpn, ⌊pn/c⌋)-approximated by (M^(pn), u^⊗pn), then (L, t) ⪯ (M, u). In particular (L^p, t^⊗p) ⪯ (M^p, u^⊗p) for one p ≥ 1 suffices.

The hypothesis of (v) that u is integral with an entry 1 serves the route and not the truth of the statement. If u ≠ 0, (vii) gives an integral u′ on M with an entry 1 and (M, u) ⪯ (M, u′) ⪯ (M, u); then (L, t) ⪯ (M, u′) and (L, t′) ⪯ (M, u′) by 1.3(ii), (v) for u′ gives (L, t + t′) ⪯ (M × B, u′ ⊗ β), and 1.3(iv) and (ii) give (L, t + t′) ⪯ (M × B, u ⊗ β). If u = 0, (vi) forces t = t′ = 0, and (L, 0) ⪯ (M × B, 0) by 1.3(i). So (L, t) ⪯ (M, u) and (L, t′) ⪯ (M, u) give (L, t + t′) ⪯ (M × B, u ⊗ β) for every u.

Route (outline, the library's steps).
1. (v) Clear denominators. The n-th power of t + t′ is the sum, over the words w ∈ {0, 1}^n, of the products of a power of t and a power of t′ on complementary sets of copies. Each product is approximated from u^⊗n at one precision and one height for all pairs of exponents m, m′ ≤ n, by the forms of 1.3(ii) and (iv); when m or m′ is small against n, that factor is written entry by entry instead, which is where the integrality of u and its entry 1 serve. The 2^n approximations are packed into one mixture of the same rank, the label β^⊗n carrying w to every site.
2. (vi) By 1.3(i), (ii) one may scale t to have an entry 1; if u = 0, that entry of a power would be 1-close to 2·ℤ, which no integer allows.
3. (vii) Divide t by a nonzero entry t(x₀) and multiply by the pure tensor equal at x to Π_s (1 if x and x₀ have the same data at s, d otherwise), with d an integer clearing the denominators. The result is integral with value 1 at x₀, and both directions are 1.3(i).
4. (viii) Write n = pm + q with 0 ≤ q < p and supply the q extra factors by exact copies, an integral tensor being a sum of its entries times basis tensors, each a restriction of u through its entry 1; the height and the rank grow by constant factors.

*Needs:* §1.3; §1.2 (for the first Check only); ArithmeticTensorProductFormulaPartII §3.1.

Locators: OAI26lib RC/Modular/Additivity.lean (Mixture.pack, Approx.pack, Comparison.uniform, comparison_add), RC/Modular/Normalization.lean (Comparison.ne_zero, Comparison.zero, normalize), RC/Modular/Padding.lean (Approx.augment, Approx.discard, Comparison.of_blocks, Comparison.root_base), proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *Why the label in (v).* On two sites a, b, with u the scalar 1 (legs of dimension 1), t = e₀ ⊗ e₀ and t′ = e₁ ⊗ e₁ (one leg at each site): each is a restriction of u by column vectors, so t ⪯ u and t′ ⪯ u. Their sum is I₂ = wire_ab(2), which is not ⪯ u (1.2, Checks). (v) gives instead I₂ ⪯ u ⊗ β = Δ_({a,b})(2), which is I₂ itself.
- *Normalisation.* For t = (2, 4) on one leg of dimension 2, t′ = (1, 2) is integral with an entry 1, and t = 2·t′, so (vii) holds by 1.3(i).
- *One site.* On a single site, (L, t) ⪯ (M, u) holds exactly when t = 0 or u ≠ 0: by 1.3 (Checks) and 1.3(i) for t = 0 in one direction, by (vi) in the other.

### 1.5 Prices that respect modular comparison

(a) For finite S, a price P on S *respects modular comparison* if P(L, t) ≤ P(M, u) whenever (L, t) ⪯ (M, u). This is the definition of PressureLawsAndTaggedPacketsPartII §1.13(c), recalled here. In Suggested.lean this is `RespectsComparison`.

Prove: (i) for finite nonempty S, the function equal to 0 at every nonzero tensor and to −∞ at zero tensors is a price on S at the width function 0, and it respects modular comparison.

Prove also: (i′) for every set S of sites, finite or not and possibly empty, the same function is a price on S at the width function 0. The first half of (i) is its case of finite nonempty S.

Route (T1). Laws (1)–(3) of ArithmeticTensorProductFormulaPartII §3.2(b) hold since a product of tensors is zero exactly when a factor is, and the trivial absolute value is 1 on nonzero scalars. Law (4) holds since the image of the zero tensor under a kernel is zero. For law (5) at width 0, a block family on a nonempty set of sites has members with disjoint supports, so its sum is nonzero exactly when a member is, and soft_0 is the maximum. None of this uses finiteness of S, and law (5) asks nothing when S is empty, which gives (i′). It respects ⪯ by 1.4(vi).

*Needs:* §1.4; PressureLawsAndTaggedPacketsPartII §1.13; ArithmeticTensorProductFormulaPartII §3.2.

Locators: OAI26lib RC/MNP.lean (Respects), RC/Modular/Normalization.lean (exists_price), proved in the collection's Lean development.

*Status:* definition, recalled from PressureLawsAndTaggedPacketsPartII §1.13(c); (i), (i′) T1.

**Checks.**

- *The entry size.* The price of (i) is the entry size ln max_x v(t(x)) of ArithmeticTensorProductFormulaPartII §3.2 (Checks) at the trivial absolute value v, which is 0 at every nonzero tensor.

### 1.6 Duality against prices

Prove: (ii) let S be finite and nonempty. For all tensors on S, (L, t) ⪯ (M, u) if and only if P(L, t) ≤ P(M, u) for every width function W and every price P on S at W that respects modular comparison. In Suggested.lean this is `modularLE_iff_forall_respectsComparison`.

Route (outline, the library's steps). "Only if" is the definition. Let t ≠ 0. By 1.5(i) and the hypothesis, u ≠ 0, and by 1.4(vii) and 1.3(ii) one may take t and u integral with an entry 1. Put w = u ⊗ β (1.4(v)), d = 2^|S| and q = c(1 + d).
1. *Separation.* On the commutative monoid of objects, the tensors on S up to sitewise reindexing (the objects of ArithmeticTensorPricesPartII §8.4, the monoid used in step 2 of the route of ArithmeticTensorProductFormulaPartIII §10.1), put κ(x) = 2^m for the least m with x ⪯ w^m. It is monotone for ⪯, κ(1) = 1 and κ(xy) ≤ κ(x)·κ(y) by 1.3(iv). ArithmeticTensorProductFormulaPartIII §8.1 at an object x gives either x^n ⪯ w^(kn) for all large n, or a multiplicative function φ ≥ 0 on objects, monotone for ⪯, with φ(0) = 0, φ(t + t′) ≤ 4·max(φ(t), φ(t′)) (by 1.4(v)), φ(w) ≤ 2 and φ(x) ≥ 2^k. In the second case ln φ is a crude price of charge 1 with the flag on (ArithmeticTensorProductFormulaPartII §3.3), hence a price at its width (ArithmeticTensorProductFormulaPartII §3.5, clause (v)), and it respects ⪯.
2. *Criterion.* A respecting P with P(t) ≤ P(u) and P(w) ≤ ln 2 has P(t) < ln 2: if W(S) = 0 because P is then 0 at every nonzero tensor (the bound 0 ≤ P/ln 2 ≤ W(S)·log₂ of the tensor rank of ArithmeticTensorPrices §9.3, clause (a), read through ArithmeticTensorProductFormulaPartII §3.2(b)), and otherwise because β costs W(S)·ln 2 > 0, so that P(t) ≤ P(u) = P(w) − W(S)·ln 2 < ln 2. So at k = 1 the second case of step 1 is excluded, and 1.4(viii) gives t ⪯ w.
3. *Removing the label.* Apply step 2 to the q-th powers. Dropping the n-th power of β multiplies the number of pure terms by at most 2^(dn), within the rank ⌊qn/c⌋ = (1 + d)n, and 1.4(viii) with p = q concludes.

*Comparisons.*
- ArithmeticTensorPricesPartII §5.2 proves the same shape of duality for nonzero tensors with entries 0 and 1 on a finite party set, against modular functionals defined on those tensors; 1.7 derives from (ii) the form it lists as not claimed.
- AsymptoticSpectra §1.2 (Strassen's duality) tests a Strassen preorder against monotone semiring homomorphisms, which are additive. The dual objects here are prices, which obey the soft-maximum law rather than additivity, so that duality does not apply; the route goes through the common eigenvector lemma ArithmeticTensorProductFormulaPartIII §8.1 instead.

*Needs:* §§1.3, 1.4 and 1.5; ArithmeticTensorProductFormulaPartII §§3.2, 3.3 and 3.5; ArithmeticTensorProductFormulaPartIII §§8.1 and 10.1; ArithmeticTensorPricesPartII §8.4; ArithmeticTensorPrices §9.3.

Locators: OAI26lib RC/Modular/Cost.lean (UnitData, cost, Point, separate), RC/Modular/Separate.lean (comparison_of_prices), RC/Modular/Criterion.lean (comparison_iff), RC/Modular/Padding.lean, proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *Zero tensors.* At t = 0 both sides hold: (L, 0) ⪯ (M, u) by 1.3(i), and P(L, 0) = −∞.
- *One site.* For |S| = 1 the left side holds exactly when t = 0 or u ≠ 0 (1.4, Checks). So does the right side: on one site every nonzero tensor and the scalar 1 are images of each other under rational matrices, which are pure kernels, so law (4) and P(⟨1⟩) = 0 make every price 0 at nonzero tensors.

### 1.7 Modular prices of ArithmeticTensorPrices §4.2 and the duality on 0/1 tensors

Let S be finite with at least two points.

Prove:
- (a) Let P be a price on S at W that respects modular comparison. On tensors with one leg at each site, P/ln 2, read as 0 at zero tensors, is a modular price of ArithmeticTensorPrices §4.2, with sum constant W(S).
- (b) For nonzero tensors X, Y on S with entries 0 and 1 and one leg at each site, X ⪯₂ Y if and only if H(X) ≤ H(Y) for every modular price H of ArithmeticTensorPrices §4.2.

Route (T1 given 1.6). (a) Through ArithmeticTensorProductFormulaPartII §3.2(b), P/ln 2 is a local price for the trivial absolute value at W, so by ArithmeticTensorPrices §9.3(b) it is, on tensors with one leg per site and read as 0 at zero tensors, a price on S over ℚ with sum constant W(S). It is monotone for ⪯₂ between tensors with entries 0 and 1 by the Remark of 1.2. (b) "Only if" is the definition of a modular price. Conversely, if every such H has H(X) ≤ H(Y), then by (a) every respecting price has P(X) ≤ P(Y), so X ⪯ Y by 1.6(ii), and X ⪯₂ Y by the Remark of 1.2.

ArithmeticTensorPricesPartII §5.2 lists (b) as not claimed: its separating functional is defined on tensors with entries 0 and 1 only. Here the separation is by prices on all rational tensors (1.6), which is why (b) follows. (b) is a consequence stated in this roadmap, which comes after ArithmeticTensorPricesPartII.

*Needs:* §§1.2 and 1.6; ArithmeticTensorPrices §§4.1, 4.2 and 9.3; ArithmeticTensorProductFormulaPartII §3.2.

Locators: none in OAI26lib; written here.

*Status:* T1 given 1.6.

**Checks.**

- *Flattening ranks.* For a nonempty proper A ⊂ S, log₂ of the flattening rank across A is a modular price of ArithmeticTensorPrices §4.2. On two sites it separates I₂ from ⟨1⟩, 1 > 0, matching I₂ ⋠₂ ⟨1⟩ (1.2, Checks).

### Examples

The identity kernel; the entry 1 against the zero tensor; I₂ on two sites as a sum of two comparisons into a scalar (1.4); the zero-width price (1.5); one site, where ⪯ is "t = 0 or u ≠ 0" (1.6); flattening ranks (1.7).

### Dependencies

1.1 needs PressureLawsAndTaggedPacketsPartII §1.13, ArithmeticTensorProductFormulaPartII §3.1 and ArithmeticTensorPrices §3.1. 1.2 needs 1.1, PressureLawsAndTaggedPacketsPartII §1.13 and ArithmeticTensorPrices §§3.1, 4.1 and 4.2. 1.3 needs 1.2, ArithmeticTensorProductFormulaPartII §3.1 and ArithmeticTensorPrices §3.1. 1.4 needs 1.2, 1.3 and ArithmeticTensorProductFormulaPartII §3.1. 1.5 needs 1.4, PressureLawsAndTaggedPacketsPartII §1.13 and ArithmeticTensorProductFormulaPartII §3.2. 1.6 needs 1.3–1.5, ArithmeticTensorProductFormulaPartII §§3.2, 3.3 and 3.5, ArithmeticTensorProductFormulaPartIII §§8.1 and 10.1, ArithmeticTensorPricesPartII §8.4 and ArithmeticTensorPrices §9.3. 1.7 needs 1.2, 1.6, ArithmeticTensorPrices §§4.1, 4.2 and 9.3 and ArithmeticTensorProductFormulaPartII §3.2.

## Layer 2: modular prices of site sets and scenes

A modular price on a set of sites is a price whose pull-backs to finite sets respect ⪯. This layer gives their geometry and compactness, recalls when a scene has modular prices (PressureLawsAndTaggedPacketsPartII §1.13), and builds modular prices from dual-test prices, with Euclidean pair distance on every Euclidean space.

### 2.1 Modular prices and modular tables

(a) For a set S, a price P on S at W *preserves modular comparison* if P(f_*L, t) ≤ P(f_*M, u) for every finite set I, every map f : I → S and every comparison (L, t) ⪯ (M, u) of tensors on I. A *modular price* on S is a width function W with a price at W that preserves modular comparison; its pair distance is d(a, b) = W({a, b}). These are not the modular prices of ArithmeticTensorPrices §4.2 (Conventions).

(b) For finite S, a function d on S × S is a *modular table* if d(x, y) = W({x, y}) for a width function W and a price at W that respects modular comparison. This is the definition of PressureLawsAndTaggedPacketsPartII §1.13(d), recalled here.

In Suggested.lean preserving is `PreservesComparison`, and `HasModularPrice` says that a pseudometric space carries a modular price whose pair distance is its distance.

Prove: (i) for finite S, a price preserves modular comparison exactly when it respects it; so the modular tables are the pair distances of the modular prices on S.

Route (T1). Preserving gives respecting at f the identity. Respecting gives preserving by 1.3(iii), applied to f : I → S.

*Needs:* §§1.3 and 1.5; §1.4 (for the Check only); PressureLawsAndTaggedPacketsPartII §1.13; ArithmeticTensorProductFormulaPartII §§3.1 and 3.2.

Locators: OAI26lib RC/Modular/Preserves.lean (Preserves), RC/MNP.lean (Distances), RC/ModGeo/Basic.lean (Preserves.respects, Respects.preserves, MPrice, distances_iff), proved in the collection's Lean development.

*Status:* definitions, (b) recalled from PressureLawsAndTaggedPacketsPartII §1.13(d); (i) T1.

**Checks.**

- *The zero table.* The price of 1.5(i′), at width 0, is a modular price on every set S: its pull-back to a finite I is the price of 1.5(i′) there, and 1.4(vi), applied after transport to a one-point set by 1.3(iii), makes it respect ⪯ also when I is empty. Its table is 0.

### 2.2 The geometry of a modular price

Let (W, P) be a modular price on S with pair distance d.

Prove:
- (ii) d is a pseudometric and P(wire_ab(X)) = d(a, b)·ln|X| for nonempty finite X. d is Busemann convex and satisfies the crossing inequality, and if m is at fraction t ∈ [0, 1] between a and b (d(a, m) = t·d(a, b) and d(m, b) = (1 − t)·d(a, b)), then d(m, z)² ≤ (1 − t)·d(a, z)² + t·d(b, z)² − t(1 − t)·d(a, b)² for every z ∈ S.
- (iii) For f : T → S, the pull-back (W∘f, P∘f) is a modular price on T with distance d(f(a), f(b)). For r > 0, (r·W, r·P) is a modular price with distance r·d. If a modular price Q on S′ extends P along f : S → S′, then d_Q(f(a), f(b)) = d(a, b). Extensions compose: if R extends Q along g, it extends P along g∘f; and if Q extends P along f, then for every map b : S₀ → S it extends the pull-back P∘b along f∘b.
- (iii′) Extensions pull back: let b : S → U and a : U → T be maps and Q a modular price on T that extends P along a∘b. Then the pull-back Q∘a, a modular price on U, extends P along b.

Route (T1). (ii) is ArithmeticTensorProductFormulaPartII §4.1, clause (a), §4.2, clause (b), and §4.6, clause (c), for the price P. (iii) A comparison pulled back along f and then pushed along g : I → T is pushed along f∘g, so pull-backs preserve. Multiplying by r > 0 keeps every inequality and gives a price at r·W for the trivial absolute value (ArithmeticTensorProductFormulaPartII §4.1(a)). The clauses on extensions follow from (f∘b)_* = f_*∘b_* and ArithmeticTensorProductFormulaPartII §4.1(a). (iii′) For a layout L on S, (Q∘a)(b_*L, t) = Q(a_*(b_*L), t) = Q((a∘b)_*L, t) = P(L, t), and Q∘a is a modular price by (iii).

*Needs:* §2.1; ArithmeticTensorProductFormulaPartII §§4.1, 4.2 and 4.6.

Locators: OAI26lib RC/ModGeo/Basic.lean (MPrice.d, laws, cat, real_pair, pull, scale, Extends, Extends.trans, Extends.pull), RC/PriceGeometry/Interface.lean (Geometry), proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *The ℓ∞ configuration is no modular table.* In ℓ∞ on ℝ², m = (1, 1) is at fraction 1/2 between a = (0, 0) and b = (2, 0), and z = (1, −1) would give 4 ≤ (1/2)·1 + (1/2)·1 − (1/4)·4 = 0 in (ii).
- *Constant maps.* The pull-back along a constant map has distance 0 everywhere.

### 2.3 Limits and the closedness of modular tables

Prove:
- (iv) Let (W_i, P_i), i ∈ ι, be modular prices on S and u an ultrafilter on ι such that for all a, b some C bounds d_i(a, b) for u-almost all i. Then some modular price (W, P) has, along u, P_i(L, t) → P(L, t) in ℝ ∪ {−∞}, d_i(a, b) → d(a, b) and W_i(s) → W(s), for all tensors (L, t) on S, all a, b and all nonempty finite s.
- (v) For finite S the modular tables form a closed subset of ℝ^(S×S), stable under pull-backs along maps between finite sets and under positive multiples.

Route (T1). (iv) ArithmeticTensorProductFormulaPartII §4.3, clause (e), gives the limit price; each inequality defining preservation passes to the limit. (v) A sequence of modular tables converging in ℝ^(S×S) is bounded, so (iv) along a nonprincipal ultrafilter on its indices gives a modular price whose table is the limit; pull-backs and multiples are 2.2(iii) with 2.1(i).

*Needs:* §§2.1 and 2.2; ArithmeticTensorProductFormulaPartII §4.3; Mathlib `Ultrafilter`, `isClosed_iff_ultrafilter`.

Locators: OAI26lib RC/ModGeo/Basic.lean (Converges, compact, closed_d, closed_distances, Distances.pull, Distances.smul), proved in the collection's Lean development.

*Status:* T1.

The bound in (iv) is needed; 2.7 has the witness.

### 2.4 Sites of a scene, steps and mixes

Let Y be a scene (PressureLawsAndTaggedPackets §1.1): a set with a point 0 and a scaling by real numbers, with apartments a : E → Y from finite-dimensional real inner product spaces, a(0) = 0 and a(tv) = t·a(v) for t ≥ 0, closed under precomposition with linear isometric embeddings, every point lying on the image of an apartment of ℝ. Y carries no metric.

The sites, core, shift, scaling, site maps, steps and mixes of a scene are those of PressureLawsAndTaggedPacketsPartII §1.1, recalled here. The *sites* are the points of ℝ × Y, with core(r) = (r, 0), shift_r(x₁, x₂) = (x₁ + r, x₂) and t·(x₁, x₂) = (t·x₁, t·x₂). For an apartment a : E → Y and p = (p₁, p₂) ∈ ℝ × E with the ℓ² norm, site_a(p) = (p₁, a(p₂)), the site map of a frame of PressureLawsAndTaggedPackets §1.1. *Step*(x, y, r) holds when x = site_a(p), y = site_a(q) and r = ‖p − q‖ for some apartment a and some p, q; *Mix*_t(x, y, z), for a real t, holds when moreover z = site_a((1 − t)p + tq) for the same a, p, q.

PressureLawsAndTaggedPacketsPartII §1.1 proves these laws, recalled here with the labels (i) and (ii) under which citations of this section find them:
- (i) For s, t ≥ 0 and every site x: 1·x = x, 0·x = core(0), (st)·x = s·(t·x), t·core(r) = core(tr) and t·shift_r(x) = shift_(tr)(t·x).
- (ii) Step(x, x, 0); Step(x, y, r) gives r ≥ 0 and Step(y, x, r); Step((p, y), (q, y), |p − q|) for every y ∈ Y; Mix_t(x, x, x); and Mix_t((p, y), (q, y), ((1 − t)p + tq, y)).

Route (that of PressureLawsAndTaggedPacketsPartII §1.1). Every point y of Y is a(v) for an apartment a of ℝ, and apartments commute with nonnegative scaling, which gives (i) on the second coordinate; for t·0 = 0 use a(0) = 0. For (ii) take p = q, exchange p and q, and use (p, v), (q, v) with a(v) = y.

*Needs:* PressureLawsAndTaggedPackets §1.1; PressureLawsAndTaggedPacketsPartII §1.1.

Locators: OAI26lib RC/Scene.lean (Scene, FloorSpace, Site, Apt, core, shift, site, site_smul, mul_smul_site, smul_core, smul_shift, Step, Step.nonneg, Step.refl, Step.symm, Step.horiz, Mix, Mix.refl, Mix.horiz), proved in the collection's Lean development.

*Status:* definitions and the laws (i), (ii), recalled from PressureLawsAndTaggedPacketsPartII §1.1 (T1 there).

**Checks.**

- *Mixes at the midpoint.* For an apartment a and p, q, Mix_(1/2)(site_a(p), site_a(q), site_a((p + q)/2)), and Step(site_a(p), site_a((p + q)/2), ‖p − q‖/2).

### 2.5 Scenes with modular prices

A scene Y *has modular prices* if for every finite set s of sites some modular table d on s has d(x, y) = r for all x, y ∈ s and every r with Step(x, y, r). This is the definition of PressureLawsAndTaggedPacketsPartII §1.13(e), recalled here.

The tables for different s need not agree, and nothing is asked of widths of three or more sites, of homogeneity or of shifts.

*Needs:* §§2.1 and 2.4; PressureLawsAndTaggedPacketsPartII §1.13.

Locators: OAI26lib RC/Scene/Prices.lean (ModularPrices).

*Status:* definition, recalled from PressureLawsAndTaggedPacketsPartII §1.13(e).

**Checks.**

- *Two step values exclude modular prices.* If Step(x, y, r) and Step(x, y, r′) with r ≠ r′, no table has d(x, y) equal to both. On Y = ℝ², with apartments the maps v ↦ c·ι(v) for c ∈ {1, 2} and ι a linear isometric embedding, the sites (0, 0) and (0, e) with ‖e‖ = 1 have Step with r = 1 (c = 1, q = (0, 1) in ℝ × ℝ) and with r = 1/2 (c = 2, q = (0, 1/2)), so this scene has no modular prices.

### 2.6 Dual-test prices preserve modular comparison

Prove: (a) let S be a set and p a dual-test price on S over ℚ (ArithmeticTensorPricesPartII §8.4). The price P = (ln 2)·p, with the value −∞ at zero tensors, at the width function w_p (ArithmeticTensorProductFormulaPartII §3.5, clause (vi)) preserves modular comparison. So (w_p, P) is a modular price on S whose pair distance is the wire pseudometric d_p.

Route (outline, the library's steps).
1. *Reduction.* Preservation concerns pull-backs to finite sets I, and the pull-back of a dual-test price along f : I → S is a dual-test price on I (PlanarPricesInPositiveCharacteristic §1.2, API "Pull-backs and multiples", as in the route of ArithmeticTensorProductFormulaPartIII §2.1(i), here along any map of sites).
2. *Contexts.* A comparison (L, t) ⪯ (M, u) on I gives, by 1.3(i)–(iv), z ⪯ s ⊗ (g_*u)^⊗m for every map g of I to a finite set, every m, every object s and every restriction z of s ⊗ (g_*t)^⊗m.
3. *Spans.* Each such comparison is an asymptotic span (below). So {t} is asymptotically below {u} in the sense of ArithmeticTensorPricesPartII §8.4. If t ≠ 0, then u ≠ 0 (1.4(vi), after transport to a one-point set by 1.3(iii), since I may be empty), and the transaction law gives p(t) ≤ p(u).
4. *A comparison is a span.* Clear denominators. For every precision and rate and all large q, the comparison of q-th powers expands exactly into dyadic multiples of restrictions of u and one-entry exceptions, the letters. For every n keep a set of at most 2^(hn) words of n letters, stable under permutations of the n places, whose sum differs from the n-th power of that q-th power by entries b-close to 2^b·ℤ (1.1) at the precision b asked, with h times the rate at most q. Every letter is a restriction of the q-th power of u, and the kept words are the tensors of a dual test: a vector with integer entries of absolute value at most 2^(cqn) that kills every kept word kills the n-th power, its pairing with the power being an integer of absolute value below 1. Here c is the bound of ArithmeticTensorPricesPartII §8.4 and the precision is taken large against it.
5. *The price.* P is the logarithm of 2^p, a crude price of charge 1 with the flag on, its binary constant coming from the label (ArithmeticTensorPricesPartII §8.4, clause (a)). So it is a price at its width w_p (ArithmeticTensorProductFormulaPartII §3.5, clause (v)), with pair distance d_p.

*Needs:* §§1.1, 1.3, 1.4 and 2.1; ArithmeticTensorProductFormulaPartII §§3.3 and 3.5; ArithmeticTensorPricesPartII §8.4; PlanarPricesInPositiveCharacteristic §1.2.

Locators: OAI26lib St/Base/Buy.lean (buy_comparison), St/Base/Bursa.lean (bursa_mono, qprice, mprice, dist), St/Power/Punch.lean, St/Power/Balance.lean, St/Power/Keys.lean, RC/Modular/Rates.lean, RC/Fan/Trim.lean, proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *Two sites.* On {a, b} with d_p(a, b) = g, P(wire_ab(2)) = (ln 2)·p(E_ab(2)) = g·ln 2, so the pair distance of (w_p, P) at {a, b} is g = d_p(a, b), the value of the label Δ_({a,b})(2) = E_ab(2).

### 2.7 Modular prices from flats

Prove: let p be a flat over ℚ on a metric space E (ArithmeticTensorProductFormulaPartIII §2.1). Then (w_p, (ln 2)·p) is a modular price on E whose pair distance is the distance of E. In particular, if (F_E) holds for a real inner product space E, then E carries a modular price whose pair distance is ‖x − y‖.

Route (T1 given 2.6). 2.6 with d_p the distance.

*Needs:* §2.6; §§2.2 and 2.3 (for the Check only); ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorPricesPartII §8.4 (for the Example and the Check only).

Locators: OAI26lib St/Base/Euclidean.lean (euclidean, whose proof is this step after a flat over ℚ on ℝ^(dim E) is pulled back along an orthonormal basis).

*Status:* T1 given 2.6.

Example. ArithmeticTensorPricesPartII §8.4, clause (d), gives a flat over ℚ on ℝ², so ℝ² carries a modular price with Euclidean pair distance.

**Checks.**

- *The bound of 2.3(iv) is needed.* Let (W, P) be the modular price on ℝ² of the Example and P_i = i·P at i·W for integers i ≥ 1 (2.2(iii)). Then d_i(a, b) = i·‖a − b‖, unbounded for a ≠ b, and P_i(wire_ab(2)) = i·‖a − b‖·ln 2 → +∞, so along a nonprincipal ultrafilter on the integers no limit price exists in ℝ ∪ {−∞}.

### 2.8 Euclidean modular prices in every dimension

Prove: (b) every finite-dimensional real inner product space E carries a modular price whose pair distance is the Euclidean distance. In Suggested.lean this is `hasModularPrice_of_finiteDimensional`.

Route (T1 given 2.6 and (F_E)). ArithmeticTensorProductFormulaPartIX §2.2, clause (c), gives (F_k) for every k ≥ 0, ArithmeticTensorProductFormulaPartIII §2.1, clause (i), turns (F_(dim E)) into (F_E) along an orthonormal basis, and 2.7 concludes. That clause of ArithmeticTensorProductFormulaPartIX rests on the planar statement ArithmeticTensorPricesPartII §8.4(d) over ℚ, the base of its induction on the dimension.

*Needs:* §2.7; §1.5 (for the Check only); ArithmeticTensorProductFormulaPartIII §2.1; ArithmeticTensorProductFormulaPartIX §2.2; Mathlib `stdOrthonormalBasis`.

Locators: OAI26lib St/Base/Euclidean.lean (euclidean), with HeckeWeil/Flats/Spec.lean (API, the class of flats in every dimension) and HeckeWeil/Flats/Proof.lean (its term), proved in the collection's Lean development.

*Status:* T1 given 2.6 and (F_E), with (F_E) for every finite-dimensional E from ArithmeticTensorProductFormulaPartIX §2.2(c) (T2 there).

**Checks.**

- *The zero space.* For E = 0 the zero dual-test price is a flat (ArithmeticTensorProductFormulaPartIII §2.1, Checks), and 2.7 gives the price of 1.5(i) on one point, with distance 0.

### Examples

The zero table (2.1); the ℓ∞ configuration (2.2); a scene without modular prices (2.5); two sites of a dual-test price (2.6); the plane and its multiples (2.7).

### Dependencies

2.1 needs 1.3, 1.4, 1.5, PressureLawsAndTaggedPacketsPartII §1.13 and ArithmeticTensorProductFormulaPartII §§3.1 and 3.2. 2.2 needs 2.1 and ArithmeticTensorProductFormulaPartII §§4.1, 4.2 and 4.6. 2.3 needs 2.1, 2.2 and ArithmeticTensorProductFormulaPartII §4.3. 2.4 needs PressureLawsAndTaggedPackets §1.1 and PressureLawsAndTaggedPacketsPartII §1.1. 2.5 needs 2.1, 2.4 and PressureLawsAndTaggedPacketsPartII §1.13. 2.6 needs 1.1, 1.3, 1.4, 2.1, ArithmeticTensorProductFormulaPartII §§3.3 and 3.5, ArithmeticTensorPricesPartII §8.4 and PlanarPricesInPositiveCharacteristic §1.2. 2.7 needs 2.2, 2.3, 2.6, ArithmeticTensorProductFormulaPartIII §2.1 and ArithmeticTensorPricesPartII §8.4. 2.8 needs 1.5, 2.7, ArithmeticTensorProductFormulaPartIII §2.1 and ArithmeticTensorProductFormulaPartIX §2.2.

## Layer 3: stars, groves, richness and the step

A metric space is rich when every product of it with a Euclidean space carries a modular price with the product distance. This layer defines stars and groves, proves that the star scene is a scene whose steps are its product distances, and proves the step: a rich space with Euclidean charts through a point stays rich after a product with the tripod. The step rests on capacity (3.5–3.8), clones (3.9) and rigidity (3.10).

### 3.1 Stars, rays and lines

(a) Let ρ be a set with an element 0. The *star* on ρ consists of the origin and the points (r, δ) with r > 0 and δ ∈ ρ, the radius and the direction; the origin has radius 0 and direction 0. Its distance is d((r, δ), (r′, δ′)) = |r − r′| if δ = δ′ and r + r′ otherwise. For t ∈ ℝ, t·(r, δ) = (tr, δ) if tr > 0 and the origin otherwise. ray_δ(t) = (t, δ) for t > 0 and the origin for t ≤ 0; line_(δ,δ′)(t) = ray_δ(t) for t ≥ 0 and ray_δ′(−t) for t < 0. The *tripod* T is the star on {0, 1, 2}.

Prove: (i) the star is a metric space; for δ ≠ δ′, line_(δ,δ′) is an isometric embedding of ℝ with value the origin at 0; if ρ has at least two elements, any two points lie on the image of one such line.

Route (T1). As a metric space the star on ρ is the wedge of rays indexed by ρ of CATZeroSpaces §6.4, with the point (r, δ) at distance r from the vertex on ray δ; that the star is a metric space is that section for this ρ. For δ ≠ δ′, line_(δ,δ′) sends 0 to the origin and preserves distances by the distance of (a): on each closed half-line its values lie on one ray, where the distance is |τ − τ′|, and for τ ≥ 0 > τ′ they lie on the rays δ and δ′ (the first one possibly the origin), at distance τ + (−τ′) = |τ − τ′|, the radii adding across 0. Two points lie on line_(δ,δ′) for their directions, completed by another direction when the two directions agree or a point is the origin.

In Suggested.lean the tripod is `TripodSpace`, the subspace `tripodSet` of ℓ¹ on {0, 1, 2} formed by the three coordinate half-axes {r·e_δ : r ≥ 0}: the point (r, δ) is r·e_δ, and the ℓ¹ distance of r·e_δ and r′·e_δ′ is |r − r′| for δ = δ′ and r + r′ otherwise, the distance of (a). Its base point is the origin.

API:
- For s, t ≥ 0: (st)·x = s·(t·x), 1·x = x, 0·x is the origin, and d(t·x, t·y) = t·d(x, y).
- For t ≥ 0: t·line_(δ,δ′)(τ) = line_(δ,δ′)(tτ), and line_(δ,δ′)(−τ) = line_(δ′,δ)(τ).
- d(x, origin) is the radius of x.

*Comparisons.* ContinuumRandomTrees §1.1 defines real trees, and the star is one (CATZeroSpaces §6.4). CATZeroSpacesPartII §3.4 states that real trees are CAT(κ) for every κ; no route here uses curvature.

*Needs:* CATZeroSpaces §6.4; Mathlib `Isometry`, `WithLp`.

Locators: OAI26lib St/Hub.lean (Hub, ray, line, dist_ray, dist_ray_ne, isometry_line, pair_line, smul_line, line_neg); the tripod is Hub (Fin 3) there, proved in the collection's Lean development.

*Status:* definitions; (i) T1.

**Checks.**

- *Distances in the tripod.* d((1, 1), (2, 2)) = 3 and d((1, 1), (2, 1)) = 1; the three points at radius 1 are pairwise at distance 2.
- *Distinct directions are needed.* line_(1,1) sends 1 and −1 to the same point (1, 1), at distance 0 against |1 − (−1)| = 2.
- *Two directions are needed.* On ρ = {0} the star is the half-line [0, ∞), which contains no isometric image of ℝ.
- *Negative scalars.* (−1)·(1, 1) is the origin: the scaling is homogeneous only for t ≥ 0, which is all a scene uses.

### 3.2 Groves and apartments of the star scene

(b) Let I be a set, the axes. A *grove* on I is a finitely supported map x : I → T (axis i to x_i), scaled coordinatewise; gap(x, y) = Σ_i d(x_i, y_i)². tip_i(r), for i ∈ I and r ∈ {0, 1, 2}, is ray_r(1) on axis i and the origin elsewhere. A map a : E → (groves on I) from a finite-dimensional real inner product space is an *apartment of the star scene* if a(0) = 0, a(tv) = t·a(v) for t ≥ 0, gap(a(v), a(w)) = ‖v − w‖² for all v, w, and one finite set of axes carries all values. For a finite set ι, an injection e : ι → I and r, s : ι → {0, 1, 2}, the *chart* from Euclidean ℝ^ι puts line_(r_i,s_i)(x_i) on axis e(i) and the origin elsewhere. For sites x, y ∈ ℝ × (groves on I), D(x, y) = (|x₁ − y₁|² + gap(x₂, y₂))^(1/2).

Prove: (ii)
- Apartments of the star scene are closed under precomposition with linear isometric embeddings, under reindexing of the axes along an injection I → I′, and under products on disjoint sets of axes: for apartments a : E → groves and a′ : F → groves carried by disjoint sets of axes, (v, w) ↦ a(v) overlaid with a′(w), on the ℓ² sum E ⊕ F, is one.
- Charts with r_i ≠ s_i for all i are apartments.
- Two groves supported in e(ι) lie in the image of one such chart.
- If I is nonempty, every grove is a value of an apartment of ℝ.

Route (T1). Each clause is coordinatewise, gap being a sum over the axes. Charts by 3.1(i) on each axis; a chart through two groves by 3.1(i) on each axis of e(ι). For x ≠ 0, restrict the chart through x on its support to the line through a preimage v, t ↦ chart(t·v/‖v‖); for x = 0 take line_(0,1) on one axis.

D is the distance of the ℓ² product of ℝ with the finite-support ℓ² product of the copies of T indexed by I (CATZeroSpaces §6.5, the case of copies of one space), so it is a metric. In Suggested.lean the groves on I form `GroveSpace I`, Mathlib's ℓ² space of finitely supported families of points of `TripodSpace` (`Finsupp.dist_def`), with distance gap^(1/2), and the sites form `StarSceneSite I`, the ℓ² product of ℝ and `GroveSpace I`, with distance D.

*Needs:* §3.1; CATZeroSpaces §6.5; Mathlib `Finsupp`, `Finsupp.dist_def`, `LinearIsometry`, `EuclideanSpace`, `WithLp`.

Locators: OAI26lib St/Grove.lean (Grove, On, sqGap, sqGap_eq, sqGap_reindex, plant, chart, pair_chart, overlay, sqGap_overlay), St/Scene.lean (IsFlat, IsFlat.sub, IsFlat.reindex, IsFlat.prod, flat_chart, branch, flat_branch, flat_cover), St/Spec.lean (tip), proved in the collection's Lean development; the library takes I = ℕ.

*Status:* definitions; (ii) T1.

**Checks.**

- *Charts need two directions per axis.* The chart on one axis with r = s = 1 sends 1 and −1 to the same grove, so gap = 0 against ‖1 − (−1)‖² = 4: it is no apartment.
- *A gap.* gap(tip_0(1), tip_1(2)) = d(ray_1(1), origin)² + d(origin, ray_2(1))² = 2, and the chart on the axes 0, 1 with lines line_(1,0) and line_(2,0) sends (1, 0) and (0, 1) to these tips, at Euclidean distance √2.

### 3.3 The star scene and its steps

Define the *star scene* over a nonempty set I, the collection's star scene being the one over ℕ: Y is the set of groves on I with the grove 0 and the coordinatewise scaling, and its apartments are the apartments of the star scene from finite-dimensional real inner product spaces.

Prove: (iii) for nonempty I the star scene is a scene; in it Step(x, y, r) holds if and only if r = D(x, y), and every pair of sites is a step.

Route (T1). The axioms of a scene are 3.2(ii). If Step(x, y, r) through an apartment a and p, q, then ‖p − q‖² = |p₁ − q₁|² + ‖p₂ − q₂‖² = |x₁ − y₁|² + gap(x₂, y₂). Conversely, a chart on a finite set of axes containing both supports, through both second coordinates (3.2(ii)), gives the step.

*Needs:* §§2.4 and 3.2; PressureLawsAndTaggedPackets §1.1.

Locators: OAI26lib St/Scene.lean (scene), St/Main.lean (step, the implication from Step(x, y, r) to r = D(x, y)); the converse is derived here.

*Status:* definition; (iii) T1.

**Checks.**

- *Three tips on one axis* (OAI26RHE Example 3.42, p. 156). The sites (0, tip_i(r)), r = 0, 1, 2, are pairwise at D-distance 2, so a table equal to 2 on the three pairs is asked for, while the three groves lie in no common apartment: an apartment through them would send to them three vectors of norm 1 pairwise at distance 2, so ⟨v_r, v_s⟩ = −1 for all r ≠ s, forcing v₁ = −v₀ = v₂.
- *No axes.* For I = ∅ the only grove is 0, and an apartment of ℝ would need gap(a(1), a(0)) = 1; so no point lies on an apartment of ℝ, and the star scene over the empty set is not a scene.

### 3.4 Richness and Euclidean charts through a point

Define: a metric space P is *rich* if for every finite-dimensional real inner product space E some modular price on P × E has pair distance the metric of P × E. P has *Euclidean charts through* o ∈ P if any two points of P lie in the image of a distance-preserving g : F → P from a real inner product space F, of any dimension, with g(0) = o.

Prove:
- (i) ℝ is rich.
- (ii) If P is rich, so are P × E for finite-dimensional E and every metric space Q with a distance-preserving map Q → P. Every real inner product space has Euclidean charts through 0, the tripod has Euclidean charts through its origin, and Euclidean charts through o in P and through o′ in Q give Euclidean charts through (o, o′) in P × Q.

Route (T1 given 2.8). (i) 2.8 for the spaces ℝ × E. (ii) Pull back the modular price of P × (E × F), resp. of P × F, along the distance-preserving maps (P × E) × F → P × (E × F) and Q × F → P × F (2.2(iii)), by Pythagoras in ℓ² products. For charts: the identity of F; the lines of 3.1(i); for products, the binary case of CATZeroSpaces §6.5: charts g : F → P through x₁, y₁ and g′ : F′ → Q through x₂, y₂ give (v, v′) ↦ (g(v), g′(v′)) on the ℓ² sum F ⊕ F′, distance-preserving by Pythagoras.

In Suggested.lean richness is `IsRichSpace` and Euclidean charts through o are `HasEuclideanCharts`; the spaces F are taken in the lowest universe, which loses nothing, as two points lie in the image of a chart from a space of dimension at most 2.

*Needs:* §§2.2, 2.8 and 3.1; CATZeroSpaces §6.5; Mathlib `WithLp.prod_dist_eq_add`.

Locators: OAI26lib St/Growth/Fire.lean (Duo, Rich, Flats, Rich.ahead, Rich.sub, flats_inner, Flats.mul), St/Growth/Step.lean (flats_tripod), proved in the collection's Lean development.

*Status:* definitions; (i), (ii) T1 given 2.8.

**Checks.**

- *A point is rich exactly when 2.8 holds:* a one-point space P has P × E isometric to E.
- *The base point matters.* The tripod has Euclidean charts through its origin, and none through o = (1, 1): for the points (1, 2) and (1, 0), a distance-preserving g with g(0) = o, g(v) = (1, 2) and g(w) = (1, 0) has ‖v‖ = ‖w‖ = 2 and ‖v − w‖ = 2, and the midpoints v/2 and w/2 go to the points at distance 1 from o on the geodesics towards (1, 2) and (1, 0), both the origin, although ‖v/2 − w/2‖ = 1.

### 3.5 Capacity and its failure

Let P be a price on a set S at W, I a finite nonempty set, f : I → S and t ∈ S. For integers a, b ≥ 0, λ_a is the label with values {0, 1}^a carried by one leg at each f(i). For an integer matrix v on {0, 1}^a × {0, 1}^b, cv(v) is the tensor with those legs and one leg at t with values {0, 1}^b, equal to v(α, ·) at a constant label α and 0 elsewhere. P has *capacity at t beyond D over f at N*, written Hit(P, f, t, D, N), if P(λ_a) + b·D·ln 2 < P(cv(v)) for some a, some b ≥ N and some integer matrix v.

Prove:
- (iv) If Hit(P, f, t, D, N) fails, some price on S ⊔ {∗} at some width function W′ has the pair distances of P on S, W′(f(I) ∪ {∗}) ≤ W′(f(I)) and d(t, ∗) ≤ D.
- (v) On nonempty finite sets W is monotone and intersecting submodular: W(u ∪ v) − W(u) ≤ W(s ∪ v) − W(s) for nonempty s ⊆ u and every finite v. Hence if J = f(I) has W(J ∪ {z}) ≤ W(J), then W(s ∪ {z}) − W(s) ≤ Σ_i (W(s ∪ {f(i)}) − W(s)) for every nonempty finite s.

Route.
1. (iv) (outline, the library's steps). For finite S: values assigned on the old tensors and multiplicative upper bounds on the new ones, sound under restriction to the old tensors, extend to a multiplicative monotone functional with a crude binary bound, by ArithmeticTensorProductFormulaPartIII §8.1 applied to the least catalytic bound. Soundness of the bound W(f(I)) for the new label and of D for the wire from t to ∗ is the failure of Hit: contracting ∗ leaves a controlled vector tensor, and a root test runs over powers. ArithmeticTensorProductFormulaPartII §3.5, clause (v), makes it a price. Any S: apply this to the finite subsets and take a limit by ArithmeticTensorProductFormulaPartII §4.3(e).
2. (v) (T1). Through ArithmeticTensorProductFormulaPartII §3.2(b), P/ln 2 is a local price for the trivial absolute value whose shared-bit price is W (ArithmeticTensorPrices §9.3, clause (b)), so on nonempty sets W is monotone and intersecting submodular by SpectralPointsOfPlacedTensors §§7.1–7.3. The displayed form is the inequality of SpectralPointsOfPlacedTensors §7.1 at A = u and B = s ∪ v, whose intersection contains s, with W(s) ≤ W(A ∩ B) by monotonicity. Then W(s ∪ {z}) ≤ W(s ∪ J ∪ {z}) ≤ W(s ∪ J), by monotonicity and by the inequality with the nonempty J ⊆ s ∪ J, and W(s ∪ J) − W(s) ≤ Σ_i (W(s ∪ {f(i)}) − W(s)) by adjoining the f(i) one at a time.

*Needs:* §1.1; §1.5 (for the first Check only); ArithmeticTensorProductFormulaPartII §§3.2, 3.5 and 4.3; ArithmeticTensorProductFormulaPartIII §8.1; ArithmeticTensorPrices §9.3; SpectralPointsOfPlacedTensors §§7.1, 7.2 and 7.3.

Locators: OAI26lib St/CV.lean (cvLay, cv), St/Capacity/Sample.lean (Hit, hit_pull, sample), St/Capacity/Cone.lean (extend), St/Capacity/Contract.lean, St/Capacity/Dual.lean (dual), St/Screen/Margin.lean, proved in the collection's Lean development; the library proves (v) from ArithmeticTensorProductFormulaPartII §6.5(g) and Layer 8 there.

*Status:* (iv) T2; (v) T1.

The extension in (iv) has the shape of ArithmeticTensorPricesPartII §5.2(ii), tropical prices of a compatible preorder; its form here comes from ArithmeticTensorProductFormulaPartIII §8.1.

**Checks.**

- *No capacity at width 0.* For the price of 1.5(i′) on S, P(λ_a) = 0 and P(cv(v)) ≤ 0, so Hit(P, f, t, D, N) fails for every D ≥ 0 and every N; (iv) holds with ∗ a copy of t at width 0.
- *Intersecting, not submodular.* W({x, y}) + W(∅) > W({x}) + W({y}) as soon as d(x, y) > 0 and W(∅) = 0, so the inequality of (v) needs s nonempty (SpectralPointsOfPlacedTensors §7.3, Checks).

### 3.6 A Gaussian inequality for cubes with an apex

Let ι be a finite set, n = |ι|, and Loft(ι) the Euclidean space ℝ^(ι ⊔ {∗}) with its standard Gaussian measure γ. For c ≥ 0 let C_c be the corners (±c)^ι placed at height 0, and for a ≥ 0 let gain(c, a) = w(C_c ∪ {a·e_∗}) − w(C_c), with w the Gaussian width of ArithmeticTensorProductFormula §1.1.

Prove:
- gain(c, a) = √(2π)·∫ (a·ξ_∗ − c·Σ_(j∈ι) |ξ_j|)⁺ dγ(ξ), and gain(c, a) = a·gain(c/a, 1) for a > 0.
- M = sup_(c>0) c^n·gain(c, 1) is positive and finite.
- Let D > 0 and a_i > 0 for i in a finite set I. If gain(c, D) ≤ Σ_i gain(c, a_i) for every c > 0, then D^(n+1) ≤ Σ_i a_i^(n+1).

The library's form of the last clause asks its hypothesis for every real c; here it is asked only for c > 0, which is all the route uses, so the clause here is the stronger statement.

In Suggested.lean, Loft(ι) is `EuclideanSpace ℝ (Option ι)` with ∗ the extra coordinate, the corners are `cubeCorners`, gain is `apexGain`, and the last clause is `pow_card_add_one_le_sum_of_apexGain_le`.

Route (T1). The maximum of ⟨x, ξ⟩ over C_c is c·Σ_j |ξ_j|, which gives the integral, and the substitution c = a·c′ its homogeneity. M ≥ gain(1, 1) > 0, the integrand being positive on a set of positive measure. For c > 0, gain(c, 1) ≤ √(2π)·∫ ξ_∗⁺·[Σ_j |ξ_j| ≤ ξ_∗/c] dγ, and each |ξ_j| has density at most √(2/π), so the indicator integrates to at most (√(2/π)·ξ_∗⁺/c)^n/n! over the coordinates of ι: c^n·gain(c, 1) is bounded. Hence sup_(c>0) c^n·gain(c, a) = a^(n+1)·M, and the hypothesis at every c gives D^(n+1)·M ≤ Σ_i a_i^(n+1)·M.

*Needs:* ArithmeticTensorProductFormula §1.1; Mathlib `ProbabilityTheory.stdGaussian`, `EuclideanSpace`.

Locators: OAI26lib St/Screen/Cube.lean (corners, gain, amplification), proved in the collection's Lean development.

*Status:* T1.

**Checks.**

- *No cube.* For n = 0, C_c = {0}, gain(c, a) = √(2π)·∫ (aξ)⁺ dγ = a, and the statement reads D ≤ Σ_i a_i.
- *One value of c is not enough.* At c = 0, gain(0, a) = a for every n, so for n = 1, D = 1.9 and a₁ = a₂ = 1 the hypothesis holds at c = 0 (1.9 ≤ 2), while D² = 3.61 > 2 = a₁² + a₂².

### 3.7 Pillars give capacity

Let d be a pseudometric on S, E a real inner product space, g : E → S, w ∈ S and a > 0. w is the *apex of a pillar of height a over g* if some h : E × ℝ → S has h(x, 0) = g(x), h(0, 1) = w and d(h(x, τ), h(y, σ))² = ‖x − y‖² + (τ − σ)²·a² for all x, y, τ, σ.

Let P be a price on S at W with pair distance d, ρ > 1, ι finite, I finite nonempty with |I| ≤ ρ^(|ι|+1), g : Loft(ι) → S distance-preserving for d, A ≥ 0, and f : I → S with each f(i) the apex of a pillar over g of height in (0, A].

Prove:
- (iii) If z ∈ S has W(f(I) ∪ {z}) ≤ W(f(I)), then d(g(0), z) ≤ ρA.
- (ii) If D + ρA < d(t, g(0)), then Hit(P, f, t, D, N) for every N.

Route (outline, the library's steps).
1. (iii) *A tilted flat.* Take a maximum x* of d(g(x), z)² − ρ²‖x‖² on Loft(ι); it exists, the function being continuous and below its value at 0 outside a ball. Put r = ‖x*‖, choose a linear isometry Λ of Loft(ι) with Λ(r, 0) = x*, and let g′(x) = g(Λ(r, x)) for x ∈ ℝ^ι, a flat of one dimension less through g(x*).
2. *Stationarity.* z is stationary for g′: (d(g′(τx), z)² − d(g′(0), z)²)/τ → 0 as τ ↓ 0, by maximality and the CN inequality (ArithmeticTensorProductFormulaPartII §4.6(c)) at the midpoint of g′(x) and g′(−x). Each f(i) is the apex of a pillar over g′ of height b_i = (r² + a_i²)^(1/2).
3. *A lower bound by a tangent half-space.* Let D′ = d(g′(0), z); if D′ = 0 the bound below is immediate. For finite s ⊂ ℝ^ι, W(g′(s) ∪ {z}) is at least the Gaussian width of s with an apex at height D′ over the origin. Insert the points at every fraction between g′(x) and z (ArithmeticTensorProductFormulaPartII §4.4(d)); rescale by 1/τ the price on the points at fraction τh/D′ between g′(τx) and z, for (x, h) in the half-space h ≥ 0 of ℝ^ι × ℝ; by stationarity and the CN inequality their distances tend to the Euclidean ones, and a limit price exists (ArithmeticTensorProductFormulaPartII §4.3(e)). A price that is Euclidean on a closed half-space has widths at least the Gaussian width there, by ArithmeticTensorProductFormulaPartII §9.1(a) along homotheties towards a far point of the half-space, and a homothety of ratio τ towards a point multiplies widths by at most τ, by joint convexity in the placement (ArithmeticTensorPricesPartII §1.1 through ArithmeticTensorProductFormulaPartII §3.2(b)).
4. *Comparison of gains.* Widths at the pillars are Gaussian widths (ArithmeticTensorProductFormulaPartII §9.2(b)), and by 3.5(v) the gain of z over g′(s) is at most the sum of the gains of the apexes. For s the corners (±c)^ι this is gain(c, D′) ≤ Σ_i gain(c, b_i) for every c > 0, so 3.6 gives D′^(|ι|+1) ≤ Σ_i b_i^(|ι|+1) ≤ |I|·(r² + A²)^((|ι|+1)/2) ≤ ρ^(|ι|+1)·(r² + A²)^((|ι|+1)/2), and D′ ≤ ρ·(r² + A²)^(1/2).
5. *Back to g.* Maximality at x* gives d(g(0), z)² ≤ D′² − ρ²r² ≤ ρ²A².
6. (ii) Otherwise 3.5(iv) gives ∗ with d(t, ∗) ≤ D and W′(f(I) ∪ {∗}) ≤ W′(f(I)), and (iii) for the extended price gives d(g(0), ∗) ≤ ρA; the triangle inequality d(t, g(0)) ≤ D + ρA contradicts the hypothesis.

*Needs:* §§3.5 and 3.6; ArithmeticTensorProductFormula §1.1; ArithmeticTensorProductFormulaPartII §§3.2, 4.3, 4.4, 4.6, 9.1 and 9.2; ArithmeticTensorPricesPartII §1.1.

Locators: OAI26lib St/Screen/Test.lean (Pillar, test), St/Screen/Tangent.lean, St/Screen/Chart.lean (Stationary), St/Screen/Cube.lean, St/Capacity/Dual.lean (screen), proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *One apex.* For ι = ∅, |I| = 1 ≤ ρ and f(1) = w the apex of a pillar of height a ≤ A: W({w, z}) ≤ W({w}) = 0 forces d(w, z) = 0, and d(g(0), z) = d(g(0), w) = a ≤ ρA, as (iii) asserts.

### 3.8 Capacity on rich spaces

Prove: (i) let P be a rich metric space with Euclidean charts through o, I finite nonempty, t, z ∈ P, w : I → P with 0 < d(z, w_i) ≤ A for all i, and D + A < d(t, z). Then some modular price on P whose pair distance is the metric has Hit(·, w, t, D, N) for every N.

Route (outline, the library's steps). Take 1 < ρ < (d(t, z) − D)/A and n with |I| ≤ ρ^n, and ι = {1, …, n}. Richness gives a modular price on P × Loft(ι) with the product distance, and g(x) = (z, x) is distance-preserving. A Euclidean chart through o whose image contains z and w_i gives a geodesic line through z and w_i of speed d(z, w_i), so (w_i, 0) is the apex of a pillar over g of height d(z, w_i) ∈ (0, A]. 3.7(ii) at (t, 0), where d((t, 0), g(0)) = d(t, z) > D + ρA and |I| ≤ ρ^(n+1), gives Hit there, and the pull-back along x ↦ (x, 0) (2.2(iii)) is the price sought, Hit being a statement about values of tensors placed by the map.

*Needs:* §§2.2, 3.4 and 3.7.

Locators: OAI26lib St/Growth/Fire.lean (Rich.fire), proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *Why 0 < d(z, w_i).* A pillar has positive height, so a w_i equal to z has no pillar over the flat through z; the hypothesis excludes it.

### 3.9 Cuts, readiness and clones

Define, for a set S:
- a *cut* C of S is a pair of disjoint sets, left and right, with a root in neither; the *wall* is the complement of left ∪ right;
- x and y are *together* if neither lies in right or neither lies in left;
- for a pseudometric d on S and a, b, v ∈ S, (d; a, b, v) is *ready* for C if a ∉ right, b ∉ left, v lies on the wall, d(a, b) = 0, d(v, root) = d(a, root) = d(b, root) = 1, and for every finite nonempty family f of wall points and every D < 1 some modular price on S with pair distance d has Hit(·, f, a, D, N) for every N.

Prove: if (d; a, b, v) is ready for C, some modular price on S has pair distance d(x, y) at every pair x, y together and distance 2 between a and b.

Route (outline, the library's steps).
1. *Finitary clone.* For a finite set containing a, b, v and the root and ε > 0, find a modular price q on it within ε of d on together pairs with d_q(a, root) + d_q(b, root) − d_q(a, b) ≤ ε.
   - *Good tokens* are integral tensors with an entry 1 whose tensor powers do not change when the right-page coordinates are permuted among the copies. The *mint* is the group of functions q ↦ (q(A) − q(B))/ln 2, A and B good, on modular prices q. n·d_q(x, y) lies in it for x, y together, and a penalty receipt bounds n·|d_q(x, y) − d(x, y)·d_q(v, root)| on all together pairs at a cost bounded at the given price p.
   - *Payment.* If d_p(a, b) = 0 and p has capacity at a over a cover of the wall, then for some n ≥ N every receipt g in the mint with g(p) ≤ 2nD has a modular price q with g(q) < (n + 1)·d_q(a, b). Otherwise, writing g(q) = (q(B) − q(A))/ln 2, 1.6(ii) turns "g ≥ (n + 1)·d(a, b) at every modular price" into the comparison A ⊗ wire_ab(Z) ⪯ B with |Z| = 2^(n+1). A transfer turns it into A ⊗ cv_a(w) ⊗ cv_b(w) ⪯ B ⊗ λ_m ⊗ λ_m, with w on {0, 1}^m × {0, 1}^n the matrix of Hit, λ_m the label of 3.5 over f, and cv_a(w), cv_b(w) the tensors cv(w) of 3.5 with the last leg at a and at b. Its steps: reduce to blocks by 1.4(viii); expand the q-th powers of the comparison exactly into words, as in 2.6; for a word and its permutation by a permutation σ of the copies, one pure kernel produces from the power of B the word with its right-page coordinates permuted by σ, left sites using the word, right sites the permuted word, and wall sites reading σ from a signal carried by the labels over f, which cover the wall; a stage for the wire from a to b, kernels at the two ends indexed by masks and signs, turns the permuted powers into products of controlled rows when σ keeps the symbols and matches the masks, A riding along unchanged; and for N in an arithmetic progression one menu of at most 2^N codes provides masks and such a σ for every word of N symbols.
   - p respects the result, so p(A) + p(cv_a(w)) + p(cv_b(w)) ≤ p(B) + 2·p(λ_m). Moving the leg from b to a costs nothing (ArithmeticTensorPrices §9.2, clause (c), with d_p(a, b) = 0), so 2·(p(cv_a(w)) − p(λ_m)) ≤ p(B) − p(A) = g(p)·ln 2 ≤ 2nD·ln 2, against Hit.
   - Apply payment to a penalty plus the together receipts at a, b and v, and rescale by d_q(v, root).
2. *Compactness.* Take a limit along an ultrafilter over the finite sets and ε → 0 (2.3(iv)), the distances being bounded through the root. The limit has d(a, root) + d(b, root) ≤ d(a, b), so d(a, b) = 2.

*Needs:* §§1.4, 1.6, 2.1, 2.2, 2.3, 2.6 and 3.5; ArithmeticTensorPrices §9.2.

Locators: OAI26lib St/Twist/Cut.lean (Cut, Cut.wall, Fork), St/Clone/Money.lean (Together, Good, mint, penalty), St/Clone/Pay.lean, St/Clone/Compact.lean (Ready, Ready.clone), St/Twist/Transfer.lean, St/Twist/Match.lean, St/Twist/Shift.lean, St/Twist/Route.lean, St/Twist/Wire.lean, St/Twist/Stage.lean, St/Twist/Batch.lean, RC/ModGeo/Detector.lean, proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *The root is together with every point.* A point not in right is together with the root (both not in right); a point in right is not in left, nor is the root.
- *A cross pair.* Points x ∈ left and y ∈ right are not together, since x lies in left and y in right; the conclusion fixes the distance of such a pair only for a and b, at 2.

### 3.10 Rigidity across two half-spaces for modular prices

Prove: (a) let (W, P) be a modular price on S with pair distance d_p, E a real inner product space, f : E → S and k : E → ℝ continuous, with d_p(f(x), f(y)) = ‖x − y‖ whenever k(x), k(y) ≥ 0, whenever k(x), k(y) ≤ 0, and at one pair a, b with k(a) > 0 > k(b). Then d_p(f(x), f(y)) = ‖x − y‖ whenever k(x) ≥ 0 ≥ k(y).

Route (T1 given CATZeroSpaces §5.3). d_p satisfies the CN inequality at every fraction (2.2(ii)), so the rigidity across two half-spaces of CATZeroSpaces §5.3 applies to the pseudometric space (S, d_p).

*Needs:* §2.2; §3.1 (for the Check only); CATZeroSpaces §5.3.

Locators: OAI26lib St/Growth/Rigid.lean (transfer, rigid), proved in the collection's Lean development.

*Status:* T1 given CATZeroSpaces §5.3.

**Checks.**

- *The cross pair is needed.* On the tripod, f(τ) = ray_1(|τ|) with k(τ) = τ preserves distances on each half-line, but d(f(1), f(−1)) = 0 ≠ 2; the conclusion fails, and the hypothesis at a cross pair excludes this fold.

### 3.11 The step

Prove: (iii) if a metric space P is rich and has Euclidean charts through o ∈ P, then P × T is rich. In Suggested.lean this is `IsRichSpace.withLp_prod_tripod`.

Route (outline, the library's steps). It suffices to build, for such P, a modular price on the stage P × T with the product distance: apply it to P × E (3.4(ii)) and reorder the coordinates.
1. *The cut and the fold.* Take the cut with left = ray 1, right = ray 2 and root (o, origin) of P × T. The fold sends (x, h) to (x, −radius(h)) on ray 0 and to (x, radius(h)) on rays 1 and 2, into P × ℝ. It preserves the distances of together pairs and identifies the tips (o, tip(1)) and (o, tip(2)).
2. *Readiness.* For wall families w, whose folds have second coordinate at most 0, and D < 1, 3.8 with z = (o, −H), H large, gives on P × ℝ a modular price with exact distances and Hit at (o, 1). Pulled back along the fold (2.2(iii)), (the folded distance; tip 1, tip 2, tip 0) is ready.
3. *Clone.* 3.9 gives a modular price p with d_p equal to the distance on together pairs and d_p(tip 1, tip 2) = 2.
4. *Filling.* For x on ray 1 and y on ray 2, a Euclidean chart j : F → P through their first coordinates and line_(1,2) give F × ℝ → P × T, distance-preserving on {τ ≥ 0} and on {τ ≤ 0}, each inside a page, and at the tips. 3.10 with k = τ gives d_p(x, y) = d(x, y); every other pair is together.

*Needs:* §§2.2, 3.1, 3.4, 3.8, 3.9 and 3.10; §2.8 (for the Check only).

Locators: OAI26lib St/Growth/Step.lean (down, cut, fold, unfold_dist, ready, fill, grow, Rich.step), proved in the collection's Lean development.

*Status:* T2.

**Checks.**

- *The tripod is rich.* For P a point (rich by 2.8, with charts through it), P × T is the tripod, so the tripod is rich.

### 3.12 The induction on the axes

Prove: (iv) for every set I, in particular I = ℕ, and every finite set A ⊆ I of axes there are a metric space P, a point o ∈ P and a map e from the groves on I to P with P rich, Euclidean charts through o, and d(e(x), e(y))² = Σ_(i∈A) d(x_i, y_i)² for all groves x, y.

Route (T1 given 2.8 and 3.11). Induction on A: for A = ∅ take P = ℝ, o = 0 and e = 0 (3.4(i)); adding an axis i replaces P by P × T, o by (o, origin) and e by x ↦ (e(x), x_i), by 3.11 and 3.4(ii). The space built is ℝ × T^A.

*Needs:* §§3.2, 3.4 and 3.11.

Locators: OAI26lib St/Main.lean (growAxes), proved in the collection's Lean development; the library takes I = ℕ.

*Status:* T1 given 2.8 and 3.11.

### Examples

The tripod and its lines (3.1); charts on two axes (3.2); three tips on one axis (3.3); charts through the origin of the tripod and not elsewhere (3.4); the zero-width price has no capacity (3.5); the Gaussian inequality without a cube (3.6); the fold excluded by a cross pair (3.10); the tripod is rich (3.11).

### Dependencies

3.1 needs CATZeroSpaces §6.4. 3.2 needs 3.1 and CATZeroSpaces §6.5. 3.3 needs 2.4, 3.2 and PressureLawsAndTaggedPackets §1.1. 3.4 needs 2.2, 2.8, 3.1 and CATZeroSpaces §6.5. 3.5 needs 1.1, 1.5, ArithmeticTensorProductFormulaPartII §§3.2, 3.5 and 4.3, ArithmeticTensorProductFormulaPartIII §8.1, ArithmeticTensorPrices §9.3 and SpectralPointsOfPlacedTensors §§7.1–7.3. 3.6 needs ArithmeticTensorProductFormula §1.1. 3.7 needs 3.5, 3.6, ArithmeticTensorProductFormula §1.1, ArithmeticTensorProductFormulaPartII §§3.2, 4.3, 4.4, 4.6, 9.1 and 9.2 and ArithmeticTensorPricesPartII §1.1. 3.8 needs 2.2, 3.4 and 3.7. 3.9 needs 1.4, 1.6, 2.1, 2.2, 2.3, 2.6, 3.5 and ArithmeticTensorPrices §9.2. 3.10 needs 2.2, 3.1 and CATZeroSpaces §5.3. 3.11 needs 2.2, 2.8, 3.1, 3.4, 3.8, 3.9 and 3.10. 3.12 needs 3.2, 3.4 and 3.11.

## Layer 4: modular prices on products of lines and tripods

### 4.1 Products of lines and tripods are rich

Prove: for every finite set A and every integer m ≥ 0, the ℓ² product ℝ^m × T^A is rich, and so is every metric space Q with a distance-preserving map into it. Every finite subset s of such a Q carries a price for the trivial absolute value of ℚ, at a width function W on the subsets of s, that respects modular comparison and has W({x, y}) = d(x, y) for all x, y ∈ s.

In Suggested.lean the two sentences are `isRichSpace_of_isometry` and `exists_isPrice_respectsComparison_of_isometry`, with ℝ^m × T^A the ℓ² product of `EuclideanSpace ℝ (Fin m)` and the finite ℓ² product of copies of `TripodSpace` indexed by A.

Route (T1 given 3.12). Take I = A in 3.12. Every map A → T is finitely supported, so the groves on A with the distance gap^(1/2) of 3.2 form T^A, and the map e of 3.12 preserves distances on them: T^A is rich by 3.4(ii). So is T^A × ℝ^m (3.4(ii), also for m = 0), and so is ℝ^m × T^A, the exchange of the two factors being a distance-preserving map into T^A × ℝ^m (3.4(ii)). Subspaces by 3.4(ii). For a finite s ⊆ Q, richness at E = 0 gives a modular price on Q with the metric as pair distance; its pull-back to s (2.2(iii)) respects ⪯ by 2.1(i).

*Needs:* §§2.1, 2.2, 3.2, 3.4 and 3.12; §2.8 (for the last Check only).

Locators: OAI26lib St/Main.lean (growAxes), St/Growth/Fire.lean (Rich, Rich.ahead, Rich.sub).

*Status:* T1 given 2.8 and 3.11.

**Checks.**

- *Stars with four rays are not reached.* The star X on {0, 1, 2, 3} has no distance-preserving map into ℝ^m × T^A, nor into a finite-support ℓ² product of lines and tripods. The image of each line_(δ,δ′) on [−1, 1] is a geodesic segment; segments of a finite-support product stay in the finite subproduct of their ends, since metric midpoints are coordinatewise, and project to constant-speed geodesics of the factors, ℝ and T being uniquely geodesic. So each factor sees all four rays at one speed v_i, with Σ_i v_i² = 1. Where v_i > 0, the four image rays leave one point, and any two of them concatenate to a geodesic; but a point of ℝ has two directions and a point of T at most three, so two rays leave in one direction and their concatenation backtracks.
- *The empty product.* For m = 0 and A = ∅ the space is a point, rich by 2.8, and on s, of at most one point, the zero-width price of 2.1 (Checks) has the table 0, which is the distance.

### 4.2 The star scene has modular prices

Prove:
- (a) The star scene over ℕ has modular prices: for every finite set s of sites of ℝ × (groves on ℕ) there are a width function W on the subsets of s and a price P on s at W for the trivial absolute value of ℚ that respects modular comparison, with W({x, y}) = r for all x, y ∈ s and every r with Step(x, y, r). By 3.3(iii) this says W({x, y}) = D(x, y) = (|x₁ − y₁|² + Σ_i d(x₂,ᵢ, y₂,ᵢ)²)^(1/2) for all x, y ∈ s.
- (a′) Let I be any set and s a finite set of sites of ℝ × (groves on I). There are a width function W on the subsets of s and a price P on s at W for the trivial absolute value of ℚ that respects modular comparison, with W({x, y}) = D(x, y) for all x, y ∈ s. For nonempty I, by 3.3(iii), the star scene over I has modular prices.

(a) is the case I = ℕ of (a′). In Suggested.lean, (a′) is `exists_isPrice_respectsComparison_starSceneSite`, on the sites `StarSceneSite I` of 3.2.

Route (T1 given 2.8 and 3.11). Let A be the finite set of axes in the supports of the second coordinates of the points of s, and (P, o, e) as in 3.12. Richness at E = ℝ (3.4) gives a modular price on P × ℝ with the product distance. Its pull-back along x ↦ (e(x₂), x₁) (2.2(iii)) has distance (d(e(x₂), e(y₂))² + |x₁ − y₁|²)^(1/2) = D(x, y), the coordinates off A being the origin for every point of s. Restricted to s it respects ⪯ (2.1(i)).

*Needs:* §§2.1, 2.2, 2.5, 3.2, 3.3, 3.4 and 3.12.

Locators: OAI26lib St/Main.lean (prices, star_done), St/Spec.lean (Goal), RC/Scene/Prices.lean (ModularPrices), proved in the collection's Lean development; there the statement is two declarations of one proposition, the second's term being the first, with no hypothesis.

*Status:* T1 given 2.8 and 3.11, with 2.6 and 3.11 of status T2 on the route and (F_k) for every k from ArithmeticTensorProductFormulaPartIX §2.2(c) (T2 there).

**Checks.**

- *Three tips* (3.3, Checks; OAI26RHE Example 3.42, p. 156). On s = {(0, tip_i(r)) : r = 0, 1, 2} the theorem gives a table equal to 2 on all three pairs, while the three points lie in no common apartment.
- *The core line.* On sites (x₁, 0) the table is |x₁ − y₁|, the Euclidean distance of the line.

### 4.3 Tripods data

Define: for a scene Y and a set J, a *tripods datum* on J gives points ray(i, r) ∈ Y for i ∈ J and r ∈ {0, 1, 2}, such that
- for i ∈ J and r ≠ s there is an apartment a of ℝ with a(1) = ray(i, r) and a(−1) = ray(i, s);
- for i ≠ j in J, r ≠ s and r′ ≠ s′ there are a frame G : E → Y of Y (PressureLawsAndTaggedPackets §1.1), that is an apartment from a finite-dimensional real inner product space E, and nonzero x, y ∈ E with G(x) = ray(i, r), G(−x) = ray(i, s), G(y) = ray(j, r′) and G(−y) = ray(j, s′).

Prove:
- (b) The star scene over ℕ has the tripods datum on J = {0, …, 6} given by ray(i, r) = tip_i(r), with the lines line_(r,s) on axis i and their products on the axes i and j over ℝ², x = (1, 0) and y = (0, 1).
- (b′) For a nonempty set I and every injection e : J → I, the star scene over I has the tripods datum ray(i, r) = tip_(e(i))(r), with the lines on axis e(i) and their products on the axes e(i) and e(j).

(b) is the case I = ℕ, J = {0, …, 6}, e the inclusion, of (b′).

Route (T1). 3.2(ii): the charts on one and on two axes are apartments, and line_(r,s)(±1) are the tips.

*Needs:* §§2.4, 3.2 and 3.3; PressureLawsAndTaggedPackets §1.1.

Locators: OAI26lib St/Spec.lean (tripodsOn, tripods), RC/Sharp/Tripods.lean (Tripods, on seven axes), RC/Spectrum/Action.lean (Frame), proved in the collection's Lean development.

*Status:* definition; (b), (b′) T1.

**Checks.**

- *The injection is needed.* If e(i) = e(j) for i ≠ j, take r = 0, s = 1, r′ = 0, s′ = 2. An apartment G is distance-preserving for gap, so G(x) = G(y) = tip(0) forces x = y, and then tip(1) = G(−x) = G(−y) = tip(2), which is false.

### 4.4 What the manuscript states

(a) The manuscript's Definition 3.41 (OAI26RHE, p. 156) works with the star of 3.1 on a finite set ρ of at least two directions and with the finite-support ℓ² product of such stars, the space of 3.2 with these stars in place of T, and it takes for apartments the images of the charts of 3.2 with two distinct directions on every axis they use. For such a product with at most countably many factors, its Theorem 3.43 (OAI26RHE, p. 156, with the proof in its Sections 3.3.2–3.3.7, pp. 157–172) asserts four things. (1) The functionals that its Theorem 3.27 builds on each finite-dimensional Euclidean space, one for the trivial valuation and, for every prime p and every λ > 0, a probability law on local functionals, are defined on all of the product. (2) Their pair distance is the ℓ² product distance. (3) On each apartment their widths are Gaussian widths, and their values on a nonzero tensor are convex when all of its legs move along geodesics at once. (4) The product formula, domination, homogeneity and the value on scalars of its Section 3.2.1.1 continue to hold.

The differences from 4.2:
1. A functional with laws, against one price per finite set of sites over ℚ for the trivial absolute value, with no further law.
2. A height condition (its Definition 3.44, p. 157) carried through the induction, against richness, with no height condition on this route.
3. The product formula, which the library proves from "the scene has modular prices" alone, off this route.
4. One functional on the whole product, compatible on intersecting apartments, against one price for each finite set.
5. Finite stars with any number of rays at least two, against tripods on axes and a core line ℝ in the sites; stars with four rays are not reached by this route (4.1, Checks).
6. A number field, then an algebraic closure of ℚ, against ℚ; and respecting ⪯ is part of 4.2 and not of the printed theorem.
7. Gaussian width, joint convexity and homogeneity as conclusions, absent from 4.2; widths on Euclidean flats hold for every price (ArithmeticTensorProductFormulaPartII §9.2) and the CN inequality too (ArithmeticTensorProductFormulaPartII §4.6).
8. A tensor placed at the corners of a cube with value near N·log d, obtained through spectral points, against capacity (3.5–3.8) obtained by an extension argument.
9. 2^n foldings towards the vertices of a cube and r pages, against one fold of a tripod onto a line, the dimensions entering through richness and the cube of 3.6.
10. A bound by permuted powers (its Definition 3.48, p. 166), a supremum of limits made additive by enumeration, against a finitary clone by receipts and 1.6, then compactness.
11. The product metric by projections and convexity along translates, against rigidity (3.10).
12. Exact integral restriction over a valuation ring and the strict comparison drawn from it (its Definition 3.45, p. 158), against ⪯ over ℚ.
13. Binary logarithms, against natural logarithms in prices and bits in dual-test prices (2.6).

(b) The height condition of the manuscript's Definition 3.44 has no counterpart on this route. The library's height condition on splittings (BSD/RADCOM/C02/TPM) treats one tensor and splittings into any number of pieces, and is another notion.

*Needs:* §§4.1 and 4.2.

Locators: OAI26RHE Section 3.3 (p. 156), Definitions 3.41 and 3.44–3.48, Example 3.42 and Theorem 3.43 (pp. 156–166), the proof of Theorem 3.43 in Sections 3.3.2–3.3.7 (pp. 157–172).

*Status:* the manuscript states; the comparisons are written here.

### Examples

Products of lines and tripods and the four-ray star (4.1); three tips (4.2); the tripods datum on seven axes (4.3).

### Dependencies

4.1 needs 2.1, 2.2, 2.8, 3.2, 3.4 and 3.12. 4.2 needs 2.1, 2.2, 2.5, 3.2, 3.3, 3.4 and 3.12. 4.3 needs 2.4, 3.2, 3.3 and PressureLawsAndTaggedPackets §1.1. 4.4 needs 4.1 and 4.2.

## Downstream consumers

- The product formula of PressureLawsAndTaggedPacketsPartII §2.9 assumes a scene with modular prices in the sense of its §1.13, recalled in 2.5; 4.2 shows that the star scene is one, and the roadmaps below take that instance from here.
- PressureLawsAndTaggedPacketsPartV takes the tripods datum on seven axes (4.3).
- ActivationOfProjectedProducts and its later parts take "the scene has modular prices" (2.5) as a hypothesis, discharged for the star scene by 4.2.
- SimultaneousArithmeticRealization uses 2.4, 2.5, the star scene of 3.3 and 4.2 with the datum 4.3 in its host step, and InterpolationAtRetainedPlacesPartV uses 4.2.

## Scope and ownership

Owned here:
- the API of heights, closeness and mixtures, and the relation of modular comparison to ⪯₂ (1.1–1.2);
- the calculus of ⪯: restrictions, transitivity, transport, products, sums into a label, nonvanishing, normalisation and roots (1.3–1.4);
- the zero-width price, the duality against prices that respect ⪯, and the duality against the modular prices of ArithmeticTensorPrices §4.2 on tensors with entries 0 and 1 (1.5–1.7);
- prices that preserve ⪯, modular prices on any set of sites, the agreement of preserving and respecting on finite sets, and the geometry, pull-backs, multiples, extensions, limits and closedness of modular prices and modular tables (2.1–2.3);
- modular prices from dual-test prices and from flats, and Euclidean modular prices in every dimension (2.6–2.8);
- stars, rays and lines, groves on any set of axes, apartments of the star scene, charts, the star scene and its steps (3.1–3.3);
- richness and Euclidean charts through a point (3.4); capacity, the extension at its failure, the Gaussian inequality for cubes with an apex, pillars and capacity on rich spaces (3.5–3.8); cuts, readiness and clones (3.9); rigidity for modular prices (3.10); the step and the induction on the axes (3.11–3.12);
- richness of products of lines and tripods, the theorem on the star scene over every set of axes, tripods data (4.1–4.3), and the comparison with the manuscript (4.4).

ContinuousRankLatticesAndFiltrationsPartII §6.1, clause (a), states finite ℓ² products of CAT(0) metric spaces; the finite case of CATZeroSpaces §6.5 agrees with it. For copies of one pointed space the metric of CATZeroSpaces §6.5 is Mathlib's ℓ² metric on finitely supported functions (`Finsupp.dist_def`), on which the groves of 3.2 are built.

Owned elsewhere and not restated:
- ArithmeticTensorProductFormula: the Gaussian width (§1.1).
- ArithmeticTensorProductFormulaPartII: layouts on a set of sites, products, powers, transport, pure kernels, labels and wires (§3.1); prices at a width function, their laws and pair distance (§3.2); crude prices (§3.3) and folding (§3.4, used here only through §3.5); crude prices as prices and ln 2 times dual-test prices as prices (§3.5); distances, pull-backs, multiples and extensions (§4.1), wire laws (§4.2), limits (§4.3), insertion (§4.4) and the CN inequality for prices (§4.6); the increment of models (§6.5) and doubling (Layer 8), on the library's route of 3.5(v); the width of a price on a Euclidean flat (§§9.1–9.2).
- ArithmeticTensorProductFormulaPartIII: flats over ℚ, (F_E) and their pull-backs (§2.1); the common eigenvector lemma (§8.1); the monoid of objects, in the route of §10.1, on which step 1 of the route of 1.6 works.
- ArithmeticTensorProductFormulaPartIX: flats over ℚ in every dimension (§2.2).
- ArithmeticTensorPrices: closeness and dyadic heights (§3.1), ⪯₂ (§4.1), its modular prices and flattening ranks (§4.2), moving legs (§9.2) and the price system of a local price (§9.3).
- ArithmeticTensorPricesPartII: joint convexity in the placement (§1.1), transitivity of ⪯₂ (§5.1), modular functionals and tropical extension (§5.2), dual-test prices with their laws, compactness, insertion, change of field and the plane (§8.4).
- SpectralPointsOfPlacedTensors: intersecting submodularity of shared-bit prices (§§7.1–7.3).
- PlanarPricesInPositiveCharacteristic: pull-backs of dual-test prices (§1.2).
- PressureLawsAndTaggedPackets: scenes, apartments, frames and sites (§1.1).
- ContinuumRandomTrees: real trees (§1.1), compared in 3.1.
- CATZeroSpacesPartII: real trees are CAT(κ) for every κ (§3.4), compared in 3.1.
- CATZeroSpaces: the CN inequality (§1.1), binary ℓ² products (§6.1), rigidity across two half-spaces in spaces with the CN inequality at every fraction (§5.3), wedges of rays (§6.4) and finite-support ℓ² products (§6.5).
- AsymptoticSpectra: Strassen's duality theorem (§1.2), compared in 1.6.
- Mathlib: ℓ² products of two metric spaces and of finitely supported families, and the trivial absolute value, used as they stand (Exact supplier contracts).

Owned elsewhere and recalled here: PressureLawsAndTaggedPacketsPartII defines heights, pure kernels of height k, mixtures, closeness, approximation, modular comparison, prices that respect it, modular tables and scenes with modular prices (§1.13), and the sites, core, shift, scaling, site maps, steps and mixes of a scene with their laws (§1.1). 1.1, 1.2, 1.5(a), 2.1(b), 2.4 and 2.5 recall them, 2.4 with its clause labels (i) and (ii); their calculus, the duality and the theorems on modular prices are this roadmap's.

Not treated here: products of stars with more than three rays (4.1, Checks), and modular comparison over number fields or ℚ̄ (4.4, difference 6). The library's product formula for scenes with modular prices is stated by PressureLawsAndTaggedPacketsPartII (§2.9), and its host construction, which takes 4.2 and the datum 4.3, by SimultaneousArithmeticRealization. The library's proposition of modular nonexpansion on port graphs, and its ballast and entropy structures of a scene, are outside this roadmap.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/Normed/Lp/ProdLp.lean`: `WithLp` with `WithLp.prod_dist_eq_add` (ℓ² products of two metric spaces, Conventions, 3.4, 4.1, 4.2).
- `Mathlib/Analysis/Normed/Lp/PiLp.lean`: `PiLp` with `PiLp.dist_eq_sum` (finite ℓ² products, 4.1); `WithLp 1` on `Fin 3 → ℝ`, the ℓ¹ space in which `TripodSpace` lies (3.1).
- `Mathlib/Analysis/Normed/Lp/Finsupp.lean`: the ℓ² metric on finitely supported functions `WithLp 2 (I →₀ X)` for a pseudometric space `X` with a base point `0`, with `Finsupp.dist_def` (the groves of 3.2).
- `Mathlib/Analysis/InnerProductSpace/PiL2.lean`: `EuclideanSpace`, `EuclideanSpace.single`, `stdOrthonormalBasis` (2.8, 3.6).
- `Finsupp` (groves, finite-support families), `finprod` (the library's form of pure kernels, 1.1).
- `LinearIsometry` and `Isometry` (apartments, charts, lines).
- `Ultrafilter` and `isClosed_iff_ultrafilter` (2.3).
- `ProbabilityTheory.stdGaussian` (3.6, through the Gaussian width).
- `AbsoluteValue.trivial`, the trivial absolute value of ℚ, at which every price here is taken.

### From TauCetiRoadmap.ArithmeticTensorProductFormula

- §1.1: the Gaussian width w of finite subsets of a finite-dimensional real inner product space, used in 3.6 and 3.7.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartII

- §3.1, clause (a): layouts of finite sets on any set of sites, products, powers, transport f_*, pure kernels with rational entries, labels Δ_s(X) and wires.
- §3.2, clause (b): prices at a width function for a nonarchimedean absolute value, here the trivial one of ℚ, by laws (1)–(5), and the dictionary with local prices.
- §3.3, clause (c): crude prices and their width; §3.4, clause (iii): folding, used here only through §3.5, which rests on it.
- §3.5, clauses (v) and (vi): crude prices with the flag on are prices at their width; ln 2 times a dual-test price is a price at w_p for the trivial absolute value.
- §4.1, clause (a); §4.2, clause (b); §4.3, clause (e); §4.4, clause (d); §4.6, clause (c): distances, pull-backs, multiples and extensions; Busemann convexity and the crossing inequality; limits along ultrafilters; insertion at every fraction; the CN inequality at every fraction. Each holds for every price, with no hypothesis.
- §§9.1 and 9.2, clauses (a) and (b): widths along an air and on a Euclidean flat are Gaussian widths.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII

- §2.1: flats over a field on a metric space of sites, (F_E), (F_k), and clause (i): pull-backs of flats along distance-preserving maps, (F_E) ⟺ (F_(dim E)).
- §8.1: dominated multiplicative homomorphisms of a commutative monoid, used in 1.6 and 3.5(iv).
- §10.1: in step 2 of its route, the commutative monoid of objects, tensors up to sitewise reindexing, to which §8.1 is applied; step 1 of the route of 1.6 works on the same monoid.

### From TauCetiRoadmap.ArithmeticTensorProductFormulaPartIX

- §2.2, clause (c): for every k ≥ 0 a dual-test price over ℚ on ℝ^k has the Euclidean distance as wire pseudometric. Used once, in 2.8.

### From TauCetiRoadmap.ArithmeticTensorPrices

- §3.1: closeness with an integer multiple and dyadic heights; §4.1: ⪯₂ on a finite set J of at least two parties; §4.2: modular prices and flattening ranks; §9.2, clause (c): moving a leg; §9.3, clauses (a) and (b): the bound 0 ≤ F ≤ W(S)·log₂ of the tensor rank for a local price F for the trivial absolute value, used in step 2 of the route of 1.6, and the price system of such a local price and its shared-bit price, used in 1.7 and 3.5(v).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

- §1.1: joint convexity of local prices in the placement, used for homotheties in 3.7.
- §5.1 and §5.2: transitivity of ⪯₂, modular functionals, tropical prices of compatible preorders and the statement listed as not claimed, compared in 1.3, 1.6, 1.7 and 3.5.
- §8.4: objects, asymptotic spans, dual-test prices with the transaction law, their laws (a) and the plane (d).

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

- §§7.1–7.3: intersecting submodular set functions, monotonicity and intersecting submodularity of the shared-bit price of a price system.

### From TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

- §1.2, API "Pull-backs and multiples": pull-backs of dual-test prices along maps of sites.

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- §1.1: scenes, their apartments, frames, momentum spaces ℝ ⊕ E and site maps site_F(q) = (q₁, a(q₂)).

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

- §1.1: the sites of a scene, core, shift, the scaling, the site maps site_a, Step and Mix_t, with the laws (i) and (ii) recalled in 2.4.
- §1.13: heights, pure kernels of height k (a product over the sites with Mathlib `finprod`, the same class as the finite products of 1.1), mixtures, b-closeness, approximation, modular comparison ⪯, prices on finite sets that respect it, modular tables and scenes with modular prices, recalled in 1.1, 1.2, 1.5(a), 2.1(b) and 2.5. Nothing else is assumed of them.

### From TauCetiRoadmap.CATZeroSpaces

- §1.1: the CN inequality at metric midpoints; §6.1: the ℓ² product of two CAT(0) pseudometric spaces is CAT(0).
- §5.3: in a pseudometric space with the CN inequality at every fraction, a map of a real inner product space that preserves distances on both closed half-spaces of a continuous function and at one pair with strict signs preserves the distance of every pair across. Used in 3.10 for the pair distance of a modular price, which has the CN inequality at every fraction by 2.2(ii).
- §6.4: for every nonempty set ρ the wedge of rays indexed by ρ is a complete real tree and CAT(0), and when ρ has at least two elements any two of its points lie on a geodesic line through the vertex. Used in 3.1, where the star on ρ is that wedge.
- §6.5: the finitely supported families of points of pointed pseudometric spaces, with the ℓ² sum of squared distances, form a pseudometric space, a metric space when the factors are, CAT(0) when the factors are, with Euclidean charts through the base point when the factors have them. Used in 3.2 for the distance D and in 3.4 for charts on products.

### From TauCetiRoadmap.ContinuumRandomTrees

- §1.1: real trees, compared in 3.1.

### From TauCetiRoadmap.AsymptoticSpectra

- §1.2: Strassen's duality theorem for Strassen preorders against monotone semiring homomorphisms, compared in 1.6.

## References

- OAI26lib: OpenAI, formal library accompanying the OpenAI Math Release preprints (openai/math, folder lean/OAI/NumberTheory), 2026, commit 25d68c0; machine-written, unrefereed, read as text.
- OAI26RHE: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition; machine-written, unrefereed.
- ATG: OpenAI, *Arithmetic tensor geometry*, OpenAI Math Release preprint, December 11, 2026 edition; machine-written, unrefereed.
