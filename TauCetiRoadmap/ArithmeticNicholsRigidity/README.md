# Roadmap: arithmetic Nichols rigidity and pointed generation

**Summary.** This roadmap proves rigidity of finite-dimensional pre-Nichols algebras whose dimension is nonzero in the coefficient field, first when the canonical twist fixes minimal relations, then outside a finite set of residue characteristics determined by integral third Hochschild cohomology. For a fixed finite abelian group and bounded dimension of the degree-one object, the exceptional set is uniform over algebraically closed fields. In positive characteristic over algebraically closed fields, for finite odd-order groups it proves uniform pointed Hopf generation outside a finite exceptional set, and for odd-order abelian grouplikes it proves cocycle deformation outside a possibly larger finite set. These statements retain their prime-to-characteristic dimension hypotheses.

HochschildHomologyAndHKR supplies normalized scalar cochains, minimal-relation duality and arithmetic universal coefficients. DiagonalNicholsAlgebrasAndPointedGeneration supplies the characteristic-zero relation/PBW and reflection floor, and NicholsObstructionsAndIntegralReduction supplies arbitrary-characteristic reflection and rank-two obstructions. CoalgebraFiltrationsAndChevalley supplies coradical diagrams, while PrincipalDiagonalHopfLiftings supplies the characteristic-zero cocycle theorem used in spreading. Layer 0 constructs the primitive/twist criterion; Layer 1 builds integral models and transfer; Layer 2 identifies torsion obstructions; Layer 3 proves uniformity and the structural/odd-group theorems; Layers 4–5 derive generation and cocycle consequences.

## Conventions

- A pre-Nichols algebra R=T(V)/I has I⊂J(V), where B(V)=T(V)/J(V) is the Nichols algebra. R is generated in tensor degree one; an arbitrary coradical diagram is not assumed to be a pre-Nichols algebra. Its graded dual is used in Layer 4.
- Unless a statement says otherwise, k is a field and G is finite. Nonmodular semisimplicity requires |G|1_k≠0. In positive characteristic p, the key condition is p∤dim R, not merely p∤|G|. Algebraic closure and splitting roots are explicit at the uniform/structural endpoints.
- The canonical twist on a left-left Yetter–Drinfeld module is Θ(x_g)=g·x_g. Minimal relations are Rel(V)=J/(T₊J+JT₊). The first nonzero kernel E_n of R→B(V) is primitive and is a quotient of Rel(V)(n); general missing relations are not all primitive.
- HH²(B,k) uses scalar coefficients through the augmentation. HH²(B,B) is different. The dual group degree of X_g is g⁻¹, the dual action is (a·f)(x)=f(a⁻¹·x), and (X⊗Y)*≅Y*⊗X*. The canonical twist on the left dual is the linear transpose of Θ_X, not its inverse.
- An integral model is over a specified localization A of number-field integers; D=A_𝔭 is a discrete valuation ring, κ=A/𝔭 and k/κ a field extension. Generic/residue Nichols identifications and constant Hilbert series are proved rather than assumed for every integral lattice. Exceptional primes include those removed by localization.
- X denotes Rongchuan Xiong, arXiv:2610.25242v1, with statement and equation numbers below. AHV denotes arXiv:2411.02304v1, and the diagonal/presentation suppliers retain their own original source versions. The results here are specifications for implementation, not independent validation of every classification calculation.

## Layer 0: primitive kernels and twist rigidity

### 0.1 Trace identity for homogeneous primitives

For nonzero homogeneous primitive r∈R(n)_g, n>0, with g·r=q r, construct X=L_r, a functional φ on R(n) with φ(r)=1 extended by zero, U=(id⊗φ)Δ and T=G_g⁻¹U. Prove TX−q⁻¹XT=id using the braided coproduct. For q=1 prove (dim R)1_k=0 by native trace cyclicity. In characteristic zero prove q has finite order N>1, rᴺ=0 and N∣dim R; construct the quantum-Weyl module decomposition over k[t]/(tᴺ), including freeness, rather than deriving divisibility solely from a scalar trace. Extend the calculation to a specified braided algebra automorphism replacing G_g.

Source: X Lemma 2.2.

**Check.** Taking `LinearMap.trace` of TX−XT=id gives (dim R)1_k=0 by trace cyclicity.

*Needs:* NonsymmetricTannakaReconstruction §5.4; CoalgebraFiltrationsAndChevalley §3.1; Mathlib finite-dimensional linear maps, trace, quantum binomial coefficients and nilpotent operators.

### 0.2 Minimal kernels and primitive enlargement

Extend DiagonalNicholsAlgebrasAndPointedGeneration §3.1 from diagonal braidings to finite-group
Yetter–Drinfeld modules. Construct Rel(V), the first kernel E_n and its quotient map from Rel(V)(n).
Prove primitiveness by injectivity of lower tensor-degree components. If B(V) has top degree h,
prove 2≤n≤h+1. For a positive-degree graded primitive subobject W⊂R construct its word-length Hopf
filtration, identify its degree-one piece and the Nichols quotient of its associated graded. Prove
dim B(W)∣dim R using bosonizations and the finite-Hopf freeness target of
TensorCategorySemisimplificationFunctoriality §4.3: for a finite-dimensional Hopf algebra H over a
field k and a Hopf subalgebra K, H is free as both a left and a right K-module, of finite rank d
with dim H=d dim K. For a Hopf quotient H→L apply it to L*⊂H*, obtaining dim L∣dim H. Apply these
subalgebra and quotient divisibilities to the bosonizations and cancel the common factor |G| in the
integer dimensions. Apply this to V⊕E_n. This construction remains valid when the two summands have
different original tensor degrees.

Source: X (2.1), (2.2), Lemma 2.1, (2.4).

*Needs:* TensorCategorySemisimplificationFunctoriality §4.3 (finite-Hopf freeness); CoalgebraFiltrationsAndChevalley §§3.1, 3.3; DiagonalNicholsAlgebrasAndPointedGeneration §3.1; NonsymmetricTannakaReconstruction §§2.4, 5.4; Mathlib graded quotients, finite duals and filtered algebras.

### 0.3 Canonical twist and the fixed-relation criterion

Construct Θ and prove its naturality and balancing identity. For a braided Hopf algebra prove Θ⁻¹S² is an algebra endomorphism. If Θ_V=q id, prove Θ|_(R(n))=qⁿS² and Θ(r)=qⁿr on homogeneous primitives. Prove that Θ_Rel(V)=id and (dim R)1_k≠0 imply R≅B(V), by §§0.1–0.2. Derive the degree criterion when J is generated in degrees n satisfying qⁿ=1, including quadratic Nichols algebras with Θ_V=−id. For multihomogeneous minimal relations prove q_(ρρ)=∏_i q_ii^(a_i), using their primitive images modulo lower-degree relations.

Source: X (2.5), Lemma 2.3, Theorem 2.4, Corollary 2.5, (A.1).

*Needs:* §§0.1–0.2; NonsymmetricTannakaReconstruction §5.4; Mathlib braided monoidal categories and antipodes.

## Layer 1: integral models and reflection transfer

### 1.1 General localized Nichols models

For a finite-dimensional Nichols algebra over a number field, choose homogeneous bases, clear all structure-map denominators and construct a finite free graded braided Hopf model after localization. Invert explicit nonzero maximal minors of the multiplication maps onto each graded piece and the reduced coproduct maps in degrees 2,…,h. Prove every residue fiber is generated in degree one with primitive space exactly degree one, and hence is Nichols; retain the required group-action and group-grading lattices. Prove naturality under residue-field extension and identify the actual finite set of primes removed. A stable lattice alone is insufficient.

Source: X Proposition 3.1.

*Needs:* §0.2; NicholsObstructionsAndIntegralReduction §3.1; Mathlib number fields, localization, finite free modules, matrices, minors and braided Hopf maps.

### 1.2 Nonmodular diagonal characteristic transfer

For finite abelian G of exponent m, identify mth roots of unity in a splitting characteristic-zero field and an algebraically closed characteristic-p field with p∤|G|. Prove that finite-dimensional B_k(q) of dimension prime to p is equivalent to finite-dimensional B_ℂ(q̂), with equal multigraded Hilbert series. Transfer all defined reflections and Cartan matrices through multiplicative root relations. Use §0.2's divisibility and the rank-one algebra to exclude q'_ii=1 in every reflected object; this exclusion is essential. Use Heckenberger–Schneider Theorems 6.7 and 7.2 for reflection and root factors, and their Theorem 7.3 for the finite-dimensionality criterion in both characteristics. Every tensor power is semisimple because the diagonal realization is over a split finite abelian group of order invertible in the field. Compare the resulting root factorizations and prove all heights divide m, giving the prime-to-p dimension in the reverse direction.

Source: X Proposition 4.3, (4.5), (4.6).

*Needs:* §§0.1–0.2; DiagonalNicholsAlgebrasAndPointedGeneration §§0.1–0.3, 1.1–1.3; NicholsObstructionsAndIntegralReduction §§0.1–0.2, 2.1; Mathlib roots of unity and finite group characters.

### 1.3 Cyclotomic quantum-shuffle model

For diagonal weight data over O=ℤ[ζ_m,1/m], construct the integral algebra by kernels of quantum symmetrizers, with the actual positive braid lift convention. Use §1.2 to prove equal generic/residue symmetrizer ranks in every multidegree. Over each discrete valuation localization prove the corresponding kernel, image and cokernel are free and reduction preserves the kernel; descend finite projectivity globally. Prove the kernel is a braided Hopf ideal, higher degrees vanish above the generic top degree, and all geometric fibers are the prescribed Nichols algebras. Do not assume arbitrary Nichols kernel formation commutes with reduction.

Source: X (4.8), Proposition 4.4.

*Needs:* §§1.1–1.2; DiagonalNicholsAlgebrasAndPointedGeneration §§0.3, 1.1; NicholsObstructionsAndIntegralReduction §0.2 (degreewise symmetrizer kernels in arbitrary characteristic); Mathlib Dedekind domains, localization, projective modules and matrix rank.

## Layer 2: cohomological torsion obstructions

### 2.1 Yetter–Drinfeld scalar cochains and minimal classes

Import the normalized scalar cochains and Rel(V)*≅HH²(B,k) from the Hochschild supplier. Construct their Yetter–Drinfeld structures, internal degree decompositions and naturality, checking the inverse group degree and reversed tensor factors on duals. Dualize Rel(V)(n)→E_n to an injection E_n*→HH²(B,k)_n. Prove Θ_(X*)=Θ_Xᵗ and compatibility of every bar differential and connecting map with Θ. For m=exp G invertible in the coefficient ring construct e=m⁻¹∑_(j=0)^(m−1)Θʲ and prove it is a cochain projector onto the twist-fixed subspace.

Source: X (3.1), (3.2), Proposition 3.2, (3.4), (3.6).

*Needs:* §§0.2–0.3, 1.1; HochschildHomologyAndHKR §§1.2, 2.2, 10.1–10.3; Mathlib dual modules, finite-order automorphisms and projectors.

### 2.2 Twist-fixed generic relations and HH³ torsion

For the model of §1.1 with generic Θ_Rel=id, prove (1−e)HH²_D=0 by the supplier's torsion-freeness and vanishing generic fiber. Apply the tensor universal coefficient sequence to construct (1−e)Rel(V_k)(n)*≅Tor₁ᴰ((1−e)HH³_D(B_D,D)_n,k). For a proper pre-Nichols R with p∤dim R prove eE_n=0 by §0.1, and inject E_n* into that torsion term. Prove equality of torsion support with the residue locus of non-fixed minimal relations, and derive the no-exception result when the integral ideal is generated by a twist-fixed homogeneous submodule.

Source: X Theorem 4.1, (4.1), (4.2), Corollary 4.2.

*Needs:* §§0.1–0.3, 1.1, 2.1; HochschildHomologyAndHKR §§10.1–10.2; Mathlib localization and torsion modules.

### 2.3 Diagonal admissible weights and torsion injection

For fixed diagonal characteristic-zero data define E(V_K) as weights γ=(g,χ) with χ(g)≠1 and finite
B(V_K⊕K_γ). Prove HH²(B_K,K)_(n,γ*)=0 for these weights using the complete minimal relation families
of the diagonal supplier. Include X Appendix A's refinements of Angiono, Theorem 3.1, relations
(48), (54), (63), (64), (65), checking zero minimal classes and every small-order parameter branch
instead of assuming every displayed relation is minimal. For any first kernel in characteristic p
with p∤dim R use §§0.2 and 1.2 to put its weights in E(V_K), then construct the weight-preserving
injection into the direct sum of Tor₁ᴰ(HH³_D_(n,γ*),k). Preserve γ*=(g⁻¹,χ⁻¹).

The residue extension k/κ need not be algebraically closed. Construct the
weight projectors and the canonical cohomological map over k. Extend to an
algebraic closure k̄ to apply §1.2 and X Theorem 4.6: use
NicholsObstructionsAndIntegralReduction §0.2 for scalar extension of Nichols
algebras and their degreewise ideals, and hence of the first kernels and their
dimensions. The split cyclotomic weights retain their labels. In every internal
degree, finite projective scalar cochain terms, their cohomology, the twist and
weight projectors, and the Tor term commute with the flat extension k→k̄,
using HochschildHomologyAndHKR §§10.1–10.3. Identify the extended canonical map
with the algebraically closed construction. Faithful flatness then detects its
injectivity and descends vanishing of the first kernel; no algebraic-closure
hypothesis is imposed on the original residue extension.

Source: X Proposition 4.5, Appendix A, Theorem 4.6, (4.12).

*Needs:* §§0.1–0.2, 1.2–1.3, 2.1; DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.3, 3.1–3.2; HochschildHomologyAndHKR §§10.1–10.3; NicholsObstructionsAndIntegralReduction §0.2 (scalar extension of Nichols ideals); Mathlib weight projectors and faithful flatness.

### 2.4 Finite exceptional sets and local tests

For each fixed model, form the finite sum of the relevant HH³ components in degrees 2,…,h+1 and its
torsion submodule. Prove finite support and finiteness of the corresponding rational residue primes,
including group-order and localization exclusions. Outside that set, prove the pre-Nichols rigidity
implications of §§2.2–2.3 for every residue-field extension k/κ, using §2.3's algebraic-closure
comparison and faithful-flat descent for the diagonal implication. Give the local criterion when the
specified HH³ components are torsion-free. A torsion-supported prime is a possible exception; it is
not evidence that a proper finite pre-Nichols algebra exists there.

Source: X (4.13), (4.14), Theorem 4.7, Corollary 4.8.

*Needs:* §§2.2–2.3; HochschildHomologyAndHKR §10.2; Mathlib finite sets, module support, localization and number-field integers.

## Layer 3: uniform and structural rigidity

### 3.1 Bounded diagonal uniformity

For fixed finite abelian G and d≥1 construct the finite list of multisets of at most d weights in G×Ĝ over a splitting cyclotomic field. Retain those with finite generic Nichols algebra, form the union S(G,d) of their §2.4 exceptional sets, including the primes dividing |G|, and prove it depends only on G,d. For an algebraically closed residue field outside this set, lift the weights of any V with dim V≤d. Use §1.2 to prove that a finite pre-Nichols R with p∤dim R selects a model on the finite list, and conclude R=B(V). The theorem asserts existence of a finite set, not an effective numerical bound computed from d alone.

Source: X Theorem 1.1 and its proof following Corollary 4.8.

*Needs:* §§1.2–1.3, 2.3–2.4; Mathlib finite multisets, group characters and roots of unity.

### 3.2 Relative rigidity and large simple summands

Let k be algebraically closed with |G|1_k≠0 and let R be finite-dimensional with (dim R)1_k≠0. For submodules D_j whose generated subalgebras in R are Nichols, construct Q=Rel(V)/∑im Rel(D_j). Prove rigidity when each simple constituent E of Q is twist-fixed or has the
following rank-two obstruction. For L≤G, take absolutely simple modules M
and N in the L-supported parts of V and E, respectively, whose supports
generate the nonabelian group L. The mixed monodromy is nonidentity and
either min(dim M, dim N)>2 or max(dim M, dim N)>4. Realise E inside the first
nonzero kernel by nonmodular semisimplicity and use the primitive embedding
of M⊕N from §0.2. For a summand M of dimension >4 absolutely simple over
H_M=⟨supp M⟩, obtain the local obstruction over L=⟨H_M,g⟩ for a degree g
on which mixed monodromy changes. Consequently finite B(M⊕E) forces identity
mixed monodromy. When H is generated by the support subgroups of such
summands and central elements, prove a simple object E centralising the
summands is a character line in a central degree. If H is centerless and
one summand M has support generating H, deduce rigidity from the trace
obstruction in degree 1_G.

Source: X Proposition 2.6, Lemma 5.1, Lemma 5.2, Corollary 5.3.

*Needs:* §§0.1–0.3; NicholsObstructionsAndIntegralReduction §§0.2, 2.1–2.2; Mathlib nonmodular representations, Schur's lemma and subgroup restriction.

### 3.3 Structural nonabelian uniformity

Let k be algebraically closed with |G|1_k≠0. For H=⟨supp V⟩ suppose V=D⊕⊕M_i over H, D consists of central-degree lines, and each M_i is absolutely simple over H_i=⟨supp M_i⟩ with dim M_i>4. Require the image of Z(H)∩H_i in H/[H,H] to have odd order. Define S_str(G,r) as the group-order primes and the union of S(C,r) over abelian C≤G. For r≥1 and dim V≤r prove rigidity for finite pre-Nichols R with (dim R)1_k≠0 outside this set. Prove mixed monodromy is identity, the braided tensor-product Nichols presentation, and the central relation-character square identity χ(g)²=1; the odd-image hypothesis forces χ(g)=1. For D=0 prove the nonmodular statement without further exceptional primes; prove the characteristic-zero statement separately.

Source: X Theorem 5.4, (5.2), (5.3), (5.4).

*Needs:* §§0.2–0.3, 3.1–3.2; DiagonalNicholsAlgebrasAndPointedGeneration §§2.1, 3.2; NicholsObstructionsAndIntegralReduction §§0.2, 2.2; Mathlib finite subgroups and abelianization.

### 3.4 Odd-order uniformity without a rank bound

For odd-order G, nonmodular algebraically closed k and finite B(V) with dimension nonzero in k,
bound each eigenspace of g on V_g by the constant-braiding multiplicity theorem, excluding q=1 by
dimension divisibility. Construct the multiplicity bound through §1.2 and the characteristic-zero
Cartan calculation: for constant odd-order q of order N, the off-diagonal Cartan entries are −(N−2);
rank at least three has an infinite root system. Prove dim V≤2∑_(g∈G)(ord g−1)≤2|G|². For finite
centralizers, take the dimension-preserving nonmodular correspondence from
RepresentationTheory.ModularCharactersAndBlocks §§1.1, 2.3–2.4. The simple corresponding to an
ordinary character χ is the one on which the reduction of the central idempotent e_χ acts as the
identity. Transfer the characteristic-zero fact that each irreducible degree divides the group order
using RepresentationTheory.CharacterTheory §§4.3 and 4.5. Each homogeneous component of a simple
summand is a centralizer irreducible on which the group degree acts as a scalar. Its dimension is at
most two by the eigenspace bound above and is odd by degree divisibility, so it is a line. Prove
distinct supports commute using the rank-two obstruction, and that each noncentral support summand
is absolutely simple over its support subgroup with dimension ≥5. Obtain §3.3's structural
decomposition and the finite set S_odd(G)=S_str(G,2|G|²). Conclude all finite pre-Nichols R of
dimension prime to p are Nichols outside S_odd(G), and the characteristic-zero statement. This does
not assert that G itself is abelian.

Source: X Lemma 5.5, Theorem 5.6; Graña, Proposition 3.2.

*Needs:* TensorCategorySemisimplificationFunctoriality §4.3 (finite-Hopf freeness); §§0.2, 1.2, 3.2–3.3; NicholsObstructionsAndIntegralReduction §§2.1–2.2; RepresentationTheory.ModularCharactersAndBlocks §§1.1, 2.3–2.4, 4.2; RepresentationTheory.CharacterTheory §§4.3, 4.5; Mathlib finite-group representations and roots of unity.

## Layer 4: pointed Hopf and category generation

### 4.1 Graded-dual diagrams and filtered generation

For finite-dimensional H, use `IsPointed` to mean that every nonzero subcoalgebra contains a
group-like element; over a field this is equivalent to every simple subcoalgebra being
one-dimensional. For pointed H take the diagram gr H=Q#kG with P(Q)=Q(1) from
CoalgebraFiltrationsAndChevalley §3.2. Extend DiagonalNicholsAlgebrasAndPointedGeneration §3.3 from
abelian to arbitrary finite grouplike groups by constructing the graded left dual Q*, with reversed
tensor products in multiplication and coproduct, and prove it is pre-Nichols when P(Q)=Q(1). Use
Hopf dimension divisibility to obtain p∤|G| and p∤dim Q* from p∤dim H. Apply §0.3's fixed-twist
criterion, §3.1's bounded abelian criterion or §§3.3–3.4's structural/odd criterion with their exact
hypotheses; check those hypotheses survive the left dual. Deduce Q=B(V_H), apply filtered generation
from CoalgebraFiltrationsAndChevalley §3.3 and its degree-one description in §1.1. The signature
`pointed_generation_odd` states the resulting odd-order theorem. No generation premise on Q is
inserted into this argument.

Source: X Theorem 1.2, Lemma 6.1 and Corollaries 6.2–6.5.

*Needs:* TensorCategorySemisimplificationFunctoriality §4.3 (finite-Hopf freeness); §§0.3, 2.2, 3.1, 3.3–3.4; CoalgebraFiltrationsAndChevalley §§1.1, 3.1–3.3; DiagonalNicholsAlgebrasAndPointedGeneration §3.3; NonsymmetricTannakaReconstruction §§2.4, 5.4; Mathlib finite Hopf duals and skew-primitive elements.

### 4.2 Length-two generation with a fiber functor

For a pointed finite tensor category C with a specified exact faithful linear tensor fiber functor, reconstruct H with C≃Comod_fd(H), prove H is pointed, identify G(H) with invertible-object classes and dim H with the integer FPdim(C). Use the matrix-coefficient correspondence of CoalgebraFiltrationsAndChevalley §3.3 to pass from grouplike/skew-primitive Hopf generation to tensor generation by composition-length-at-most-two objects under subquotients and direct sums. Apply §4.1 to odd G outside S_odd(G) and p∤FPdim(C). The fiber-functor hypothesis is part of the theorem; no quasi-Hopf or arbitrary pointed-category conjecture is silently solved.

Source: X Corollary 6.6; EGNO Propositions 5.11.9 and 4.5.7 as cited there.

*Needs:* §4.1; NonsymmetricTannakaReconstruction §§2.2–2.4, 6.2–6.4; CoalgebraFiltrationsAndChevalley §§0.1, 1.1, 3.3; FiniteTensorAndExactModuleCategories §0.5.

### 4.3 Subalgebras generated by selected skew primitives

Over an algebraically closed field k of characteristic p>0, let H be finite-dimensional and pointed with abelian grouplikes G and p∤dim H. For a degree-one submodule V'⊂V_H of dimension at most d with p∉S(G,d), construct equivariant skew-primitive lifts by averaging, using p∤|G|. Give their generated Hopf subalgebra H' a word-length Hopf filtration, prove its diagram is pre-Nichols with degree one V', and apply §3.1 plus dim H'∣dim H to obtain dim H'=|G|dim B(V'). Include independence from the chosen equivariant section at the dimension level. For odd-order abelian G use §3.4 to remove the rank bound outside S_odd(G).

Source: X Corollary 6.7.

*Needs:* TensorCategorySemisimplificationFunctoriality §4.3 (finite-Hopf freeness); §§0.2, 3.1, 3.4, 4.1; CoalgebraFiltrationsAndChevalley §1.1; Mathlib group averaging, finite Hopf subalgebras and filtrations.

## Layer 5: spreading cocycle deformation

### 5.1 Fixed-model finite-type specialization

For a finite free integral Nichols bosonization C_A with all geometric fibers Nichols, construct the affine finite-type scheme X_A of filtered Hopf structure constants with fixed degree-zero and associated-graded structures. Prove each geometric fiber is a genuine coradical lifting: the annihilator of F₀ in the finite dual is nilpotent and the quotient is k^G, and the iterated coproduct criterion proves F_n equals the coradical filtration. Construct Y_A→X_A parametrizing a cocycle, its convolution inverse and mutually inverse Hopf isomorphisms with the twist; write polynomial equations for every datum. For abelian G apply the characteristic-zero lifting supplier to every generic geometric point. Use native Chevalley constructible images, prove a constructible subset of Spec A missing its generic point is finite, and deduce surjectivity on geometric points outside finitely many rational primes. Prove nonempty finite-type fibers over an algebraically closed field supply actual cocycle and isomorphism coordinates. A single specialized cocycle does not establish this uniform statement for all liftings.

Source: X Lemma B.1.

*Needs:* §§1.1, 4.1; PrincipalDiagonalHopfLiftings §§0.2–0.3, 3.2–3.3; CoalgebraFiltrationsAndChevalley §§1.1, 3.1; NonsymmetricTannakaReconstruction §4.2; Mathlib affine schemes, finite presentations, constructible images, number-field integers and algebraic-closure points.

### 5.2 Odd abelian cocycle and comodule consequence

Over an algebraically closed field k of characteristic p>0, for finite odd-order abelian G use §3.4's degree-one bound and finite weight list to take the union of §5.1's excluded primes, together with S_odd(G). Outside the resulting S_def(G), prove every finite-dimensional pointed H with grouplikes G and p∤dim H is a normalized Hopf-cocycle deformation of gr H=B(V_H)#kG. Obtain the actual finite-comodule tensor equivalence via the supplier's bi-Galois object, and distinguish it from a Hopf isomorphism with the undeformed bosonization. No nonabelian cocycle-deformation endpoint is asserted here.

Source: X Corollary 6.8.

*Needs:* §§1.1–1.3, 3.1, 3.4, 4.1, 5.1; NonsymmetricTannakaReconstruction §§4.2, 7.1–7.2.

## Worked examples

- In characteristic p with trivial one-dimensional braiding, k[x]/(x^(p²)) is a proper finite pre-Nichols algebra over B(V)=k[x]/(x^p). Its dimension p² violates p∤dim R, so it does not contradict rigidity.
- With q=−1, the Nichols algebra of one line is quadratic. The twist-fixed relation criterion applies in odd characteristic to finite pre-Nichols algebras of dimension prime to p; q=1 in characteristic two belongs to the previous counterexample.
- A free cochain complex D→D with differential a uniformizer has an extra reduced cohomology class measured by Tor₁. This tests the direction HH³→new HH², and shows why simply tensoring HH² is insufficient.
- Even-order groups admit arbitrarily many repeated exterior lines; the odd-group rank bound is not extended to all G without its hypothesis. The bounded-d theorem still applies to fixed even-order abelian G.

## Scope and ownership

This roadmap owns primitive trace/twist rigidity, integral Nichols and cohomological obstruction comparison, bounded and structural arithmetic uniformity, the stated pointed-generation consequences and fixed-model cocycle spreading. General normalized Hochschild cohomology, minimal-relation duality and tensor universal coefficients are supplied by HochschildHomologyAndHKR Layer 10. Characteristic-zero diagonal classification/PBW and arbitrary-characteristic rank-two/reflection obstructions retain their suppliers.

OddOrderNicholsSupport owns commuting odd-group support and diagonal infinitesimal braiding. This roadmap proves a distinct positive-characteristic pre-Nichols/generation statement via the structural decomposition and does not duplicate the full solvable-rack classification. It does not prove unrestricted nonabelian pointed generation, arbitrary pointed-category length-two generation without a fiber functor, or nonabelian cocycle deformation. A finite exceptional set is not a computed list of all bad primes, and a nonzero obstruction group does not guarantee a corresponding Hopf deformation.

## Exact supplier contracts

### From HochschildHomologyAndHKR

Sections 1.2 and 2.2 supply scalar cochain conventions and normalisation. Sections 10.1–10.3 supply tensor universal coefficients, integral finite-generation/torsion support and scalar minimal-relation duality. Yetter–Drinfeld cochain structures, twist projectors and the admissible-weight injection are constructed here.

### From DiagonalNicholsAlgebrasAndPointedGeneration

Sections 0.1–0.3, 1.1–1.3, 2.1–2.3 and 3.1–3.2 supply diagonal braided data, reflection/PBW, the full relation catalogue and characteristic-zero minimal-relation elimination. Reflection transfer, cyclotomic reduction and X's zero-minimal-class/weight refinements are new targets here.

### From NicholsObstructionsAndIntegralReduction

Sections 0.1–0.2, 2.1–2.2 and 3.1 supply arbitrary-characteristic Nichols embeddings and symmetrizer kernels, reflection tools, the rank-two dimension bound, and stable projective orders. Equal residue Nichols fibers, HH³ torsion and uniform exceptional sets are proved here rather than inferred from arbitrary specialization.

### From RepresentationTheory.CharacterTheory and RepresentationTheory.ModularCharactersAndBlocks

CharacterTheory §§4.3 and 4.5 supply ordinary degree divisibility and the cyclotomic splitting field. ModularCharactersAndBlocks §§1.1, 2.3–2.4 and 4.2 supply the splitting modular systems, central idempotents and degree-preserving reduction. Section 3.4 uses these to deduce oddness of the nonmodular irreducible degrees and then applies the odd-root multiplicity bound.

### From CoalgebraFiltrationsAndChevalley and NonsymmetricTannakaReconstruction

The former's §§0.1, 1.1 and 3.1–3.3 supply Loewy/coradical, Nichols diagrams and conditional generation; the latter's §§2.2–2.4, 4.2, 5.4, 6.2–6.4 and 7.1–7.2 supply finite reconstruction/duality, general Yetter–Drinfeld and bosonization, generated comodule categories and cocycle bi-Galois equivalence. The unconditional arithmetic cases and their precise field assumptions are targets here.

### From PrincipalDiagonalHopfLiftings

Sections 0.2–0.3 and 3.2–3.3 supply the characteristic-zero principal cleft/cocycle lifting theorem. In §5.1 G is abelian, so the specified diagonal realization is principal. No theorem for arbitrary nonprincipal ambient G is imported.

### From TensorCategorySemisimplificationFunctoriality

Section 4.3 owns the finite-Hopf Nichols–Zoeller freeness target over any
field, without an involutivity hypothesis: both left and right K-module
structures on a finite-dimensional Hopf algebra H are free, with
finite rank d and dim H=d dim K. Sections 0.2, 3.4, 4.1 and 4.3 consume
this single target for subalgebra dimension divisibility. Section 0.2
supplies the finite-dual adapter for Hopf quotients and the bosonization
comparison. The spherical restriction/coinduction consequence of the supplier
is not used here. Its freeness target remains owned by that roadmap.

### From Mathlib and Tau Ceti

Use native `LinearMap.trace`, finite-dimensional modules, `HopfAlgebra`, `MonoidAlgebra`, group characters, tensor products, graded quotients, Dedekind localization and number-field integers. Mathlib `PrimeSpectrum.isConstructible_comap_image` supplies affine Chevalley for finite presentations; finite-type coordinate schemes and geometric-point lifting are constructed in §5.1. Reuse native Hochschild complexes and skew-primitive carriers. Finite Hopf freeness is supplied by TensorCategorySemisimplificationFunctoriality §4.3; the odd-root multiplicity and rank-transfer arguments are targets here.

## References

- Rongchuan Xiong, [Pre-Nichols algebras and generation of pointed Hopf algebras in positive characteristic](https://arxiv.org/abs/2610.25242v1), §§1–7 and Appendices A–B.
- I. Heckenberger and H.-J. Schneider, [Root systems and Weyl groupoids for Nichols algebras](https://arxiv.org/abs/0807.0691), Proc. Lond. Math. Soc. (3) 101 (2010), 623–654, Theorems 6.7, 7.2 and 7.3.
- M. Graña, *On Nichols algebras of low dimension*, Contemp. Math. 267 (2000), 111–134, Proposition 3.2.
- I. Angiono, [On Nichols algebras of diagonal type](https://arxiv.org/abs/1104.0268v4), minimal presentation and primitive relation cases, as supplied by the diagonal roadmap.
- N. Andruskiewitsch, I. Heckenberger and L. Vendramin, [Pointed Hopf algebras of odd dimension and Nichols algebras over solvable groups](https://arxiv.org/abs/2411.02304v1), rank-two obstructions and odd-group context.
- I. Angiono and A. García Iglesias, [Liftings of Nichols algebras of diagonal type II. All liftings are cocycle deformations](https://arxiv.org/abs/1605.03113v4), the abelian characteristic-zero generic lifting input.
- C. Weibel, An Introduction to Homological Algebra, 1994, normalized bar theory and universal coefficients as used in X §3.
- W. Nichols and M. Zoeller, A Hopf algebra freeness theorem, American Journal of Mathematics 111 (1989), 381–385, dimension divisibility.
- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, Tensor Categories, AMS 2015, §§5.3, 5.11 and 8.10; pointed-category conjectures remain under their original hypotheses.
