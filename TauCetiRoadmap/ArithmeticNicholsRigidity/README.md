# Roadmap: arithmetic Nichols rigidity and pointed generation

**Summary.** This roadmap proves rigidity of finite-dimensional pre-Nichols algebras whose dimension is nonzero in the coefficient field, first when the canonical twist fixes minimal relations, then outside a finite set of residue characteristics determined by integral third Hochschild cohomology. For a fixed finite abelian group and bounded dimension of the degree-one object, the exceptional set is uniform. For finite odd-order groups it proves uniform pointed Hopf generation outside a finite exceptional set, and for odd-order abelian grouplikes it proves cocycle deformation outside a possibly larger finite set. These statements retain their prime-to-characteristic dimension hypotheses.

HochschildHomologyAndHKR supplies normalized scalar cochains, minimal-relation duality and arithmetic universal coefficients. DiagonalNicholsAlgebrasAndPointedGeneration supplies the characteristic-zero relation/PBW and reflection floor, and NicholsObstructionsAndIntegralReduction supplies arbitrary-characteristic reflection and rank-two obstructions. CoalgebraFiltrationsAndChevalley supplies coradical diagrams, while PrincipalDiagonalHopfLiftings supplies the characteristic-zero cocycle theorem used in spreading. Layer 0 constructs the primitive/twist criterion; Layer 1 builds integral models and transfer; Layer 2 identifies torsion obstructions; Layer 3 proves uniformity and the structural/odd-group theorems; Layers 4–5 derive generation and cocycle consequences.

## Conventions

- A pre-Nichols algebra R=T(V)/I has I⊂J(V), where B(V)=T(V)/J(V) is the Nichols algebra. R is generated in tensor degree one; an arbitrary coradical diagram is not assumed to be a pre-Nichols algebra. Its graded dual is used in Layer 4.
- Unless a statement says otherwise, k is a field and G is finite. Nonmodular semisimplicity requires |G|1_k≠0. In positive characteristic p, the key condition is p∤dim R, not merely p∤|G|. Algebraic closure and splitting roots are explicit at the uniform/structural endpoints.
- The canonical twist on a left-left Yetter–Drinfeld module is Θ(x_g)=g·x_g. Minimal relations are Rel(V)=J/(T₊J+JT₊). The first nonzero kernel E_n of R→B(V) is primitive and is a quotient of Rel(V)(n); general missing relations are not all primitive.
- HH²(B,k) uses scalar coefficients through the augmentation. HH²(B,B) is different. The dual group degree of X_g is g⁻¹, the dual action is (a·f)(x)=f(a⁻¹·x), and (X⊗Y)*≅Y*⊗X*. The canonical twist on the left dual is the linear transpose of Θ_X, not its inverse.
- An integral model is over a specified localization A of number-field integers; D=A_𝔭 is a discrete valuation ring, κ=A/𝔭 and k/κ a field extension. Generic/residue Nichols identifications and constant Hilbert series are proved rather than assumed for every integral lattice. Exceptional primes include those removed by localization.
- X denotes Rongchuan Xiong, arXiv:2610.25242v1, with original TeX labels below. AHV denotes arXiv:2411.02304v1, and the diagonal/presentation suppliers retain their own original source versions. The results here are specifications for implementation, not independent validation of every classification calculation.

## Layer 0: primitive kernels and twist rigidity

### 0.1 Trace identity for homogeneous primitives

For nonzero homogeneous primitive r∈R(n)_g, n>0, with g·r=q r, construct X=L_r, a functional φ on R(n) with φ(r)=1 extended by zero, U=(id⊗φ)Δ and T=G_g⁻¹U. Prove TX−q⁻¹XT=id using the braided coproduct. For q=1 prove (dim R)1_k=0 by native trace cyclicity. In characteristic zero prove q has finite order N>1, rᴺ=0 and N∣dim R; construct the quantum-Weyl module decomposition over k[t]/(tᴺ), including freeness, rather than deriving divisibility solely from a scalar trace. Extend the calculation to a specified braided algebra automorphism replacing G_g.

Source: X `lem:trace`.

*Needs:* NonsymmetricTannakaReconstruction §5.4; CoalgebraFiltrationsAndChevalley §3.1; Mathlib finite-dimensional linear maps, trace, quantum binomial coefficients and nilpotent operators.

### 0.2 Minimal kernels and primitive enlargement

Construct Rel(V), the first kernel E_n and its quotient map from Rel(V)(n). Prove primitiveness by injectivity of lower tensor-degree components. If B(V) has top degree h, prove 2≤n≤h+1. For a positive-degree graded primitive subobject W⊂R construct its word-length Hopf filtration, identify its degree-one piece and the Nichols quotient of its associated graded. Prove dim B(W)∣dim R using bosonizations, Hopf subalgebra/quotient dimension divisibility and the finite dual; include the required finite-dimensional Hopf freeness theorem. Apply this to V⊕E_n. This construction remains valid when the two summands have different original tensor degrees.

Source: X `eq:first-relation-object`, `eq:relation-degree-bound`, `lem:primitive-factor`, `eq:primitive-enlargement`.

*Needs:* CoalgebraFiltrationsAndChevalley §§3.1, 3.3; NonsymmetricTannakaReconstruction §§2.4, 5.4; Mathlib graded quotients, finite duals and filtered algebras.

### 0.3 Canonical twist and the fixed-relation criterion

Construct Θ and prove its naturality and balancing identity. For a braided Hopf algebra prove Θ⁻¹S² is an algebra endomorphism. If Θ_V=q id, prove Θ|_(R(n))=qⁿS² and Θ(r)=qⁿr on homogeneous primitives. Prove that Θ_Rel(V)=id and (dim R)1_k≠0 imply R≅B(V), by §§0.1–0.2. Derive the degree criterion when J is generated in degrees n satisfying qⁿ=1, including quadratic Nichols algebras with Θ_V=−id. For multihomogeneous minimal relations prove q_(ρρ)=∏_i q_ii^(a_i), using their primitive images modulo lower-degree relations.

Source: X `eq:canonical-twist`, `lem:antipode-twist`, `thm:twist-rigidity`, `cor:degree-rigidity`, `eq:relation-antipode-weight`.

*Needs:* §§0.1–0.2; NonsymmetricTannakaReconstruction §5.4; Mathlib braided monoidal categories and antipodes.

## Layer 1: integral models and reflection transfer

### 1.1 General localized Nichols models

For a finite-dimensional Nichols algebra over a number field, choose homogeneous bases, clear all structure-map denominators and construct a finite free graded braided Hopf model after localization. Invert explicit nonzero maximal minors of the multiplication maps onto each graded piece and the reduced coproduct maps in degrees 2,…,h. Prove every residue fiber is generated in degree one with primitive space exactly degree one, and hence is Nichols; retain the required group-action and group-grading lattices. Prove naturality under residue-field extension and identify the actual finite set of primes removed. A stable lattice alone is insufficient.

Source: X `prop:general-model`.

*Needs:* §0.2; NicholsObstructionsAndIntegralReduction §3.1; Mathlib number fields, localization, finite free modules, matrices, minors and braided Hopf maps.

### 1.2 Nonmodular diagonal characteristic transfer

For finite abelian G of exponent m, identify mth roots of unity in a splitting characteristic-zero field and an algebraically closed characteristic-p field with p∤|G|. Prove that finite-dimensional B_k(q) of dimension prime to p is equivalent to finite-dimensional B_ℂ(q̂), with equal multigraded Hilbert series. Transfer all defined reflections and Cartan matrices through multiplicative root relations. Use §0.2's divisibility and the rank-one algebra to exclude q'_ii=1 in every reflected object; this exclusion is essential. Construct the common root factorization and prove all heights divide m, giving the prime-to-p dimension in the reverse direction.

Source: X `prop:transfer`, `eq:cartan`, `eq:root-product`.

*Needs:* §§0.1–0.2; DiagonalNicholsAlgebrasAndPointedGeneration §§0.1–0.3, 1.1–1.3; NicholsObstructionsAndIntegralReduction §§0.1–0.2, 2.1; Mathlib roots of unity and finite group characters.

### 1.3 Cyclotomic quantum-shuffle model

For diagonal weight data over O=ℤ[ζ_m,1/m], construct the integral algebra by kernels of quantum symmetrizers, with the actual positive braid lift convention. Use §1.2 to prove equal generic/residue symmetrizer ranks in every multidegree. Over each discrete valuation localization prove the corresponding kernel, image and cokernel are free and reduction preserves the kernel; descend finite projectivity globally. Prove the kernel is a braided Hopf ideal, higher degrees vanish above the generic top degree, and all geometric fibers are the prescribed Nichols algebras. Do not assume arbitrary Nichols kernel formation commutes with reduction.

Source: X `eq:integral-model`, `prop:model`.

*Needs:* §§1.1–1.2; DiagonalNicholsAlgebrasAndPointedGeneration §§0.3, 1.1; Mathlib Dedekind domains, localization, projective modules and matrix rank.

## Layer 2: cohomological torsion obstructions

### 2.1 Yetter–Drinfeld scalar cochains and minimal classes

Import the normalized scalar cochains and Rel(V)*≅HH²(B,k) from the Hochschild supplier. Construct their Yetter–Drinfeld structures, internal degree decompositions and naturality, checking the inverse group degree and reversed tensor factors on duals. Dualize Rel(V)(n)→E_n to an injection E_n*→HH²(B,k)_n. Prove Θ_(X*)=Θ_Xᵗ and compatibility of every bar differential and connecting map with Θ. For m=exp G invertible in the coefficient ring construct e=m⁻¹∑_(j=0)^(m−1)Θʲ and prove it is a cochain projector onto the twist-fixed subspace.

Source: X `eq:bar`, `eq:dual-convention`, `prop:relation-module`, `eq:first-class`, `eq:twist-projector`.

*Needs:* §§0.2–0.3, 1.1; HochschildHomologyAndHKR §§1.2, 2.2, 10.1–10.3; Mathlib dual modules, finite-order automorphisms and projectors.

### 2.2 Twist-fixed generic relations and HH³ torsion

For the model of §1.1 with generic Θ_Rel=id, prove (1−e)HH²_D=0 by the supplier's torsion-freeness and vanishing generic fiber. Apply the tensor universal coefficient sequence to construct (1−e)Rel(V_k)(n)*≅Tor₁ᴰ((1−e)HH³_D(B_D,D)_n,k). For a proper pre-Nichols R with p∤dim R prove eE_n=0 by §0.1, and inject E_n* into that torsion term. Prove equality of torsion support with the residue locus of non-fixed minimal relations, and derive the no-exception result when the integral ideal is generated by a twist-fixed homogeneous submodule.

Source: X `thm:general-arithmetic`, `eq:general-torsion`, `eq:twist-support`, `cor:integral-presentation`.

*Needs:* §§0.1–0.3, 1.1, 2.1; HochschildHomologyAndHKR §§10.1–10.2; Mathlib localization and torsion modules.

### 2.3 Diagonal admissible weights and torsion injection

For fixed diagonal characteristic-zero data define E(V_K) as weights γ=(g,χ) with χ(g)≠1 and finite B(V_K⊕K_γ). Prove HH²(B_K,K)_(n,γ*)=0 for these weights using the complete minimal relation families of the diagonal supplier. Include X's appendix refinements for relations (48), (54), (63), (64), (65), checking zero minimal classes and every small-order parameter branch instead of assuming every displayed relation is minimal. For any first kernel in characteristic p with p∤dim R use §§0.2 and 1.2 to put its weights in E(V_K), then construct the weight-preserving injection into the direct sum of Tor₁ᴰ(HH³_D_(n,γ*),k). Preserve γ*=(g⁻¹,χ⁻¹).

Source: X `prop:generic-weights`, `app:weights`, `thm:first-torsion`, `eq:torsion-injection`.

*Needs:* §§0.1–0.2, 1.2–1.3, 2.1; DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.3, 3.1–3.2; HochschildHomologyAndHKR §§10.1–10.3; Mathlib weight projectors.

### 2.4 Finite exceptional sets and local tests

For each fixed model, form the finite sum of the relevant HH³ components in degrees 2,…,h+1 and its torsion submodule. Prove finite support and finiteness of the corresponding rational residue primes, including group-order and localization exclusions. Outside that set, prove the pre-Nichols rigidity implications of §§2.2–2.3. Give the local criterion when the specified HH³ components are torsion-free. A torsion-supported prime is a possible exception; it is not evidence that a proper finite pre-Nichols algebra exists there.

Source: X `eq:torsion-module`, `eq:fixed-primes`, `thm:arithmetic-main`, `cor:local-test`.

*Needs:* §§2.2–2.3; HochschildHomologyAndHKR §10.2; Mathlib finite sets, module support, localization and number-field integers.

## Layer 3: uniform and structural rigidity

### 3.1 Bounded diagonal uniformity

For fixed finite abelian G and d≥1 construct the finite list of multisets of at most d weights in G×Ĝ over a splitting cyclotomic field. Retain those with finite generic Nichols algebra, form the union of their §2.4 exceptional sets and prove it depends only on G,d. For an algebraically closed residue field outside this set, lift the weights of any V with dim V≤d. Use §1.2 to prove that a finite pre-Nichols R with p∤dim R selects a model on the finite list, and conclude R=B(V). The theorem asserts existence of a finite set, not an effective numerical bound computed from d alone.

Source: X `thm:uniform` and its proof following `cor:local-test`.

*Needs:* §§1.2–1.3, 2.3–2.4; Mathlib finite multisets, group characters and roots of unity.

### 3.2 Relative rigidity and large simple summands

For submodules D_j whose generated subalgebras in R are Nichols, construct Q=Rel(V)/∑im Rel(D_j). Prove rigidity when every simple constituent of Q is twist-fixed or admits a noncommuting rank-two restriction violating the dimension bounds min≤2, max≤4. Construct the actual absolutely simple restricted modules and their primitive embeddings. Prove the local mixed-monodromy lemma for a summand absolutely simple over its support subgroup and of dimension >4; then prove the central-character lemma and the centerless-support rigidity corollary. Specify absolute simplicity over the named subgroup; restriction from G does not automatically preserve it.

Source: X `prop:relative-rigidity`, `lem:local-monodromy`, `lem:central-character`, `cor:centerless-rigidity`.

*Needs:* §§0.1–0.3; NicholsObstructionsAndIntegralReduction §§0.2, 2.1; Mathlib nonmodular representations, Schur's lemma and subgroup restriction.

### 3.3 Structural nonabelian uniformity

For H=⟨supp V⟩ suppose V=D⊕⊕M_i over H, D consists of central-degree lines, and each M_i is absolutely simple over H_i=⟨supp M_i⟩ with dim M_i>4. Require the image of Z(H)∩H_i in H/[H,H] to have odd order. Define S_str(G,r) as the group-order primes and the union of S(C,r) over abelian C≤G. For dim V≤r prove finite pre-Nichols rigidity outside this set. Prove mixed monodromy is identity, the braided tensor-product Nichols presentation, and the central relation-character square identity χ(g)²=1; the odd-image hypothesis forces χ(g)=1. For D=0 prove the nonmodular statement without further exceptional primes; prove the characteristic-zero statement separately.

Source: X `thm:structural-uniform`, `eq:structural-primes`, `eq:structural-product`, `eq:relation-character-square`.

*Needs:* §§0.2–0.3, 3.1–3.2; DiagonalNicholsAlgebrasAndPointedGeneration §§2.1, 3.2; NicholsObstructionsAndIntegralReduction §0.2; Mathlib finite subgroups and abelianization.

### 3.4 Odd-order uniformity without a rank bound

For odd-order G, nonmodular algebraically closed k and finite B(V) with dimension nonzero in k, bound each eigenspace of g on V_g by the constant-braiding multiplicity theorem, excluding q=1 by dimension divisibility. Construct the multiplicity bound through §1.2 and the characteristic-zero Cartan calculation: for constant odd-order q of order N, the off-diagonal Cartan entries are −(N−2); rank at least three has an infinite root system. Prove dim V≤2∑_(g∈G)(ord g−1)≤2|G|². Prove homogeneous components of simple summands are lines using the nonmodular irreducible-degree comparison supplied by RepresentationTheory.CharacterTheory. Prove distinct supports commute using the rank-two obstruction, and that each noncentral support summand is absolutely simple over its support subgroup with dimension ≥5. Obtain §3.3's structural decomposition and the finite set S_odd(G)=S_str(G,2|G|²). Conclude all finite pre-Nichols R of dimension prime to p are Nichols outside S_odd(G), and the characteristic-zero statement. This does not assert that G itself is abelian.

Source: X `lem:odd-supports`, `thm:odd-general`; Graña's multiplicity result as cited there.

*Needs:* §§0.2, 1.2, 3.2–3.3; NicholsObstructionsAndIntegralReduction §2.1; RepresentationTheory.CharacterTheory §4.8; Mathlib finite-group representations and roots of unity.

## Layer 4: pointed Hopf and category generation

### 4.1 Graded-dual diagrams and filtered generation

For finite-dimensional pointed H construct gr H=Q#kG and prove P(Q)=Q(1). Construct the graded left dual Q*, with reversed tensor products in multiplication and coproduct, and prove it is pre-Nichols when P(Q)=Q(1). Use Hopf dimension divisibility to obtain p∤|G| and p∤dim Q* from p∤dim H. Apply §0.3's fixed-twist criterion, §3.1's bounded abelian criterion or §§3.3–3.4's structural/odd criterion with their exact hypotheses; check those hypotheses survive the left dual. Deduce Q=B(V_H), lift degree-zero/one generation by induction along the coradical filtration, and identify H₁ with grouplikes and skew primitives. No generation premise on Q is inserted into this argument.

Source: X `lem:rigid-hopf-dual`, `cor:general-AS`, `cor:arithmetic-AS`, `cor:pointed`, `cor:structural-pointed`.

*Needs:* §§0.3, 2.2, 3.1, 3.3–3.4; CoalgebraFiltrationsAndChevalley §§1.1, 3.1–3.3; NonsymmetricTannakaReconstruction §§2.4, 5.4; Mathlib finite Hopf duals and skew-primitive elements.

### 4.2 Length-two generation with a fiber functor

For a pointed finite tensor category C with a specified exact faithful linear tensor fiber functor, reconstruct H with C≃Comod_fd(H), prove H is pointed, identify G(H) with invertible-object classes and dim H with the integer FPdim(C). Prove grouplike/skew-primitive Hopf generation corresponds to subquotient/direct-sum tensor generation by composition-length-at-most-two objects, retaining matrix coefficients. Apply §4.1 to odd G outside S_odd(G) and p∤FPdim(C). The fiber-functor hypothesis is part of the theorem; no quasi-Hopf or arbitrary pointed-category conjecture is silently solved.

Source: X `cor:pointed-categories`; EGNO Propositions 5.11.9 and 4.5.7 as cited there.

*Needs:* §4.1; NonsymmetricTannakaReconstruction §§2.2–2.4, 6.2–6.4; CoalgebraFiltrationsAndChevalley §§0.1, 1.1; FiniteTensorAndExactModuleCategories §0.5.

### 4.3 Subalgebras generated by selected skew primitives

For abelian G and a degree-one submodule V'⊂V_H within §3.1's bound, construct equivariant skew-primitive lifts by averaging, using p∤|G|. Give their generated Hopf subalgebra H' a word-length Hopf filtration, prove its diagram is pre-Nichols with degree one V', and apply §3.1 plus dim H'∣dim H to obtain dim H'=|G|dim B(V'). Include independence from the chosen equivariant section at the dimension level. For odd-order abelian G use §3.4 to remove the rank bound outside S(G).

Source: X `cor:AA-dimension`.

*Needs:* §§0.2, 3.1, 3.4, 4.1; CoalgebraFiltrationsAndChevalley §1.1; Mathlib group averaging, finite Hopf subalgebras and filtrations.

## Layer 5: spreading cocycle deformation

### 5.1 Fixed-model finite-type specialization

For a finite free integral Nichols bosonization C_A with all geometric fibers Nichols, construct the affine finite-type scheme X_A of filtered Hopf structure constants with fixed degree-zero and associated-graded structures. Prove each geometric fiber is a genuine coradical lifting: the annihilator of F₀ in the finite dual is nilpotent and the quotient is k^G, and the iterated coproduct criterion proves F_n equals the coradical filtration. Construct Y_A→X_A parametrizing a cocycle, its convolution inverse and mutually inverse Hopf isomorphisms with the twist; write polynomial equations for every datum. For abelian G apply the characteristic-zero lifting supplier to every generic geometric point. Use native Chevalley constructible images, prove a constructible subset of Spec A missing its generic point is finite, and deduce surjectivity on geometric points outside finitely many rational primes. Prove nonempty finite-type fibers over an algebraically closed field supply actual cocycle and isomorphism coordinates. A single specialized cocycle does not establish this uniform statement for all liftings.

Source: X `lem:cocycle-specialization`.

*Needs:* §§1.1, 4.1; PrincipalDiagonalHopfLiftings §§0.2–0.3, 3.2–3.3; CoalgebraFiltrationsAndChevalley §§1.1, 3.1; NonsymmetricTannakaReconstruction §4.2; Mathlib affine schemes, finite presentations, constructible images, number-field integers and algebraic-closure points.

### 5.2 Odd abelian cocycle and comodule consequence

For finite odd-order abelian G, use §3.4's degree-one bound and finite weight list to take the union of §5.1's excluded primes, together with S_odd(G). Outside the resulting S_def(G), prove every finite-dimensional pointed H with grouplikes G and p∤dim H is a normalized Hopf-cocycle deformation of gr H=B(V_H)#kG. Obtain the actual finite-comodule tensor equivalence via the supplier's bi-Galois object, and distinguish it from a Hopf isomorphism with the undeformed bosonization. No nonabelian cocycle-deformation endpoint is asserted here.

Source: X `cor:cocycle-deformation`.

*Needs:* §§1.1–1.3, 3.1, 3.4, 4.1, 5.1; NonsymmetricTannakaReconstruction §§4.2, 7.1–7.2.

## Worked examples

- In characteristic p with trivial one-dimensional braiding, k[x]/(x^(p²)) is a proper finite pre-Nichols algebra over B(V)=k[x]/(x^p). Its dimension p² violates p∤dim R, so it does not contradict rigidity.
- With q=−1, the Nichols algebra of one line is quadratic. The twist-fixed relation criterion applies in odd characteristic to finite pre-Nichols algebras of dimension prime to p; q=1 in characteristic two belongs to the previous counterexample.
- A free cochain complex D→D with differential a uniformizer has an extra reduced cohomology class measured by Tor₁. This tests the direction HH³→new HH², and shows why simply tensoring HH² is insufficient.
- Even-order groups admit arbitrarily many repeated exterior lines; the odd-group rank bound is not extended to all G without its hypothesis. The bounded-d theorem still applies to fixed even-order abelian G.

## Scope and ownership

This roadmap owns primitive trace/twist rigidity, integral Nichols and cohomological obstruction comparison, bounded and structural arithmetic uniformity, the stated pointed-generation consequences and fixed-model cocycle spreading. General normalized Hochschild cohomology, minimal-relation duality and tensor universal coefficients are supplied by the same-PR Layer 10 of HochschildHomologyAndHKR. Characteristic-zero diagonal classification/PBW and arbitrary-characteristic rank-two/reflection obstructions retain their suppliers.

OddOrderNicholsSupport owns commuting odd-group support and diagonal infinitesimal braiding. This roadmap proves a distinct positive-characteristic pre-Nichols/generation statement via the structural decomposition and does not duplicate the full solvable-rack classification. It does not prove unrestricted nonabelian pointed generation, arbitrary pointed-category length-two generation without a fiber functor, or nonabelian cocycle deformation. A finite exceptional set is not a computed list of all bad primes, and a nonzero obstruction group does not guarantee a corresponding Hopf deformation.

## Exact supplier contracts

### From HochschildHomologyAndHKR

Sections 1.2, 2.2 and 4.2–4.4 supply scalar cochains, normalization and bar/Ext comparisons. The same-PR §§10.1–10.3 supply tensor universal coefficients, integral finite-generation/torsion support and scalar minimal-relation duality. Yetter–Drinfeld cochain structures, twist projectors and the admissible-weight injection are constructed here.

### From DiagonalNicholsAlgebrasAndPointedGeneration

Sections 0.1–0.3, 1.1–1.3, 2.1–2.3 and 3.1–3.2 supply diagonal braided data, quantum symmetrizers, reflection/PBW, the full relation catalogue and characteristic-zero minimal-relation elimination. Reflection transfer, cyclotomic reduction and X's zero-minimal-class/weight refinements are new targets here.

### From NicholsObstructionsAndIntegralReduction

Sections 0.1–0.2, 2.1 and 3.1 supply arbitrary-characteristic Nichols embeddings, rank-two/reflection tools and stable projective orders. Equal residue Nichols fibers, HH³ torsion and uniform exceptional sets are proved here rather than inferred from arbitrary specialization.

### From RepresentationTheory.CharacterTheory

The same-PR §4.7 supplies the nonmodular degree-preserving irreducible comparison and odd-degree consequence, using its existing central idempotent and cyclotomic/Wedderburn theory. The repeated odd-root Nichols multiplicity bound and support decomposition remain targets here.

### From CoalgebraFiltrationsAndChevalley and NonsymmetricTannakaReconstruction

The former's §§0.1, 1.1 and 3.1–3.3 supply Loewy/coradical, Nichols diagrams and conditional generation; the latter's §§2.2–2.4, 4.2, 5.4, 6.2–6.4 and 7.1–7.2 supply finite reconstruction/duality, general Yetter–Drinfeld and bosonization, generated comodule categories and cocycle bi-Galois equivalence. The unconditional arithmetic cases and their precise field assumptions are targets here.

### From PrincipalDiagonalHopfLiftings

Sections 0.2–0.3 and 3.2–3.3 supply the characteristic-zero principal cleft/cocycle lifting theorem. In §5.1 G is abelian, so the specified diagonal realization is principal. No theorem for arbitrary nonprincipal ambient G is imported.

### From Mathlib and Tau Ceti

Use native `LinearMap.trace`, finite-dimensional modules, `HopfAlgebra`, `MonoidAlgebra`, group characters, tensor products, graded quotients, Dedekind localization and number-field integers. Mathlib `PrimeSpectrum.isConstructible_comap_image` supplies affine Chevalley for finite presentations; finite-type coordinate schemes and geometric-point lifting are constructed in §5.1. Reuse native Hochschild complexes and skew-primitive carriers. Additional finite Hopf freeness, the same-PR nonmodular degree comparison, odd-root multiplicity arguments and rank-transfer and filtered coradical comparisons are explicit targets, not assumed APIs.

## References

- Rongchuan Xiong, [Pre-Nichols algebras and generation of pointed Hopf algebras in positive characteristic](https://arxiv.org/abs/2610.25242v1), original TeX §§2–7 and both appendices, with labels above.
- I. Angiono, [On Nichols algebras of diagonal type](https://arxiv.org/abs/1104.0268v4), minimal presentation and primitive relation cases, as supplied by the diagonal roadmap.
- N. Andruskiewitsch, I. Heckenberger and L. Vendramin, [Pointed Hopf algebras of odd dimension and Nichols algebras over solvable groups](https://arxiv.org/abs/2411.02304v1), rank-two obstructions and odd-group context.
- I. Angiono and A. García Iglesias, [Liftings of Nichols algebras of diagonal type II. All liftings are cocycle deformations](https://arxiv.org/abs/1605.03113v4), the abelian characteristic-zero generic lifting input.
- C. Weibel, An Introduction to Homological Algebra, 1994, normalized bar theory and universal coefficients as used in X §3.
- W. Nichols and M. Zoeller, A Hopf algebra freeness theorem, American Journal of Mathematics 111 (1989), 381–385, dimension divisibility.
- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, Tensor Categories, AMS 2015, §§5.3, 5.11 and 8.10; pointed-category conjectures remain under their original hypotheses.
