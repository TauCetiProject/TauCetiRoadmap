# Roadmap: exact certificates for representations of the modular group

**Summary.** This roadmap turns exact generator matrices into a representation of `SL₂(ℤ)` and supplies finite witnesses for changing its coordinates. It builds generator-level tests for intertwiners and invariant Hermitian forms, and exact bookkeeping for diagonal translation matrices and their exponent lifts. Finite order of the translation, finite image of the representation, and containment of a principal congruence subgroup in its kernel are separate properties. No numerical agreement is a certificate for an exact matrix equation.

## Conventions

Write `s = [[0,-1],[1,0]]` and `t = [[1,1],[0,1]]` in `SL₂(ℤ)`. They act on the upper half-plane by `sτ=-1/τ` and `tτ=τ+1`. Vectors are columns and representations act on the left, so `ρ(γδ)=ρ(γ)ρ(δ)`. The defining relations used here are

`s⁴=1`, `s²=(st)³`, and `s²=-I` in the concrete modular group.

The order of the product is part of the convention. A source using `ts`, `st⁻¹`, an inverse translation, row vectors, or a projective action needs an explicit conversion. We fix `A=ρ(s)` and `B=ρ(t)`. The auxiliary product is `AB`, not `BA` or `AB⁻¹`.

Let V be finite dimensional over ℂ, including dimension zero. Generator data are invertible linear maps on V, or invertible matrices in a specified finite basis. Exact scalar entries may be presented in a field K with a specified injective map to ℂ. Equality proofs in K transport to ℂ. Arbitrary complex data are allowed when their equality witnesses are supplied; approximations and a small residual do not supply these witnesses.

For Hermitian matrices the form is `H_Q(v,u)=v*Q u`, conjugate-linear in the first argument. Positivity means `v*Q v>0` for every nonzero v. Unitary always means unitary for the specified form Q; it does not mean unitary for the standard Euclidean form in an arbitrary basis.

## Layer 1: relation certificates and generator extension

### 1.1 Exact relation witness

Define a generator relation certificate to consist of invertible A,B and proofs `A⁴=I` and `(AB)³=A²`. Use the presentation of `SL₂(ℤ)` owned by BraidedFusionAndModularData §3.2 to construct a unique homomorphism `ρ : SL₂(ℤ) → GL(V)` with `ρ(s)=A`, `ρ(t)=B`. This section owns the certificate-to-representation adapter, not a second presentation theorem.

The implementation route is the native free-group evaluation followed by `PresentedGroup.toGroup`, then composition with the inverse of the supplied presentation equivalence. Prove independence of the chosen generator word, the two evaluation equations and uniqueness. The corresponding native `Representation ℂ SL₂(ℤ) V` uses the underlying linear maps of these invertible maps.

The consumed presentation is exactly `⟨s,t | s⁴=1, (st)³=s²⟩`. Its central comparison is owned by the presentation supplier: in the presented group, `z=s²=(st)³` is central of order dividing two, the quotient by z has presentation `C₂*C₃`, and the map to concrete `SL₂(ℤ)` sends z to `-I≠I`. FuchsianOrbifolds §2.6 supplies the effective modular-group presentation via the standard polygon, with §2.3 supplying the side-pairing theorem. These ingredients justify the full-group presentation without identifying `SL₂(ℤ)` with `PSL₂(ℤ)`.

*Needs:* BraidedFusionAndModularData §3.2, exact full-group presentation; FuchsianOrbifolds §§2.3, 2.6; Mathlib `FreeGroup.lift`, `PresentedGroup.toGroup`, `PresentedGroup.toGroup.of`, `PresentedGroup.toGroup.unique`; native `Representation`.

**Checks.** A=B=I gives the trivial representation, including dimension zero. Scalar `A=-i`, `B=exp(2πi/12)` satisfies both relations and has `A²=-1`. Scalar A=1,B=2 fails `(AB)³=A²`. A pair satisfying the relations only up to scalar does not enter this exact linear certificate directly; §1.3 requires an independently supplied and checked scalar lift.

### 1.2 Exact word evaluation and generator equality

For a finite word in `s,s⁻¹,t,t⁻¹`, evaluate it with `A,A⁻¹,B,B⁻¹` in the same order and identify the result with ρ of the concrete group word. Given two certified representations, equality on A and B implies equality on every element. This is an exact word evaluator; it does not claim an executable exact evaluator for arbitrary complex numbers or a new word-problem algorithm.

*Needs:* §1.1; Mathlib `SpecialLinearGroup.SL2Z_generators`; native group-homomorphism laws.

**Checks.** The word `s²` evaluates to A², not I in a representation with nontrivial central action. The inverse word reverses the factor order. Replacing `st` by `ts` preserves its conjugacy class but changes the actual matrix coordinate identity.

### 1.3 Supplied scalar lift of a projective generator pair

Let A,B be invertible maps and let nonzero scalars a,b have exact witnesses

`A⁴=aI`, `(AB)³=bA²`.

These equations supply projective generator relations, not an exact linear certificate from §1.1. Independently supply nonzero scalars λ,μ and exact equations

`λ⁴a=1`, `λμ³b=1`.

Set `A'=λA`, `B'=μB`. Scalar commutation gives `(A')⁴=λ⁴aI=I` and

`(A'B')³=λ³μ³bA²=λ²A²=(A')²`.

Thus §1.1 constructs the unique linear representation for this chosen corrected pair. The projective classes of both generators are unchanged. Once the projective representation is independently established, generation and uniqueness identify the projectivization of the corrected representation with it. This target consumes exact scalar-relation witnesses and root choices; it neither chooses a canonical lift nor obtains exact identities from numerical projective agreement.

The corrected central matrix is `λ²A²`. Compatibility on a proposed weight-k value subspace must therefore check `λ²A²J=(-1)^kJ`, together with its invariant inclusion equations for A',B', as in §2.3. Compatibility for the uncorrected A² cannot be reused without this correction. Distinct valid choices can change the central sign. No automorphic membership, finite image, translation order or congruence containment follows merely from solving these scalar equations.

*Needs:* §1.1; BraidedFusionAndModularData §3.2's independently established projective relations and projective action; scalar commutation and group-homomorphism uniqueness; exact supplied λ,μ witnesses; §2.3 only when transporting a central-compatible subspace.

**Checks.** On a nonzero space, take A=2I,B=3I,a=16,b=54. The supplied choices λ=1/2,μ=1/3 give A'=B'=I and central sign+1. The choice μ=-1/3 with the same λ fails λμ³b=1 and must be rejected. Alternatively λ=-i/2,μ=exp(2πi/12)/3 satisfies both scalar equations and gives A'=-iI,B'=exp(2πi/12)I with central sign-1. Thus the same raw projective pair does not determine the central-compatible weight parity. With a=b=1, λ=μ=1 recovers the original exact pair. Dimension zero retains the chosen nonzero scalar witnesses and the empty-map conventions; no scalar is recovered uniquely from an empty matrix equality.

## Layer 2: finite witnesses for transport

### 2.1 Intertwiners checked on two generators

For certified representations on V and W with matrices `(A,B)` and `(A',B')`, supply a linear map P with exact equations

`PA=A'P`, `PB=B'P`.

Prove `Pρ(γ)=σ(γ)P` for every γ. Use closure induction on the group generated by s,t, retaining inverse generators: the inverse equation follows from invertibility, without requiring P invertible. Kernel and image are invariant subspaces. If P is an isomorphism, the equations give `A'=PAP⁻¹`, `B'=PBP⁻¹`; supply an inverse witness Q with `PQ=I` and `QP=I` when using finite matrix data. Uniqueness from §1.2 verifies that this is the same conjugated representation.

*Needs:* §§1.1, 1.2; native linear maps, invariant submodules and matrix multiplication.

**Checks.** The zero map is an intertwiner and is not a change of basis. Matching the translation alone does not establish an intertwiner: take both representations to be the standard inclusion with A=[[0,-1],[1,0]], B=[[1,1],[0,1]], and P=B. Then PB=BP, but PA≠AP.

### 2.2 Generator-level invariant Hermitian witness

Supply an exact Hermitian positive-definite matrix Q and equations `A*QA=Q`, `B*QB=Q`. Prove Q is invariant under every ρ(γ), by multiplication and inverse closure. This is the generator-level input adapter for VectorValuedModularFunctions §1.3. Its invariant-subspace, orthogonal-complement, averaging and quotient-transport theorems remain there.

For an invertible P from §2.1, consume that supplier's transported form `Q'=(P⁻¹)*Q P⁻¹`. Verify the finite equations `A'*Q'A'=Q'`, `B'*Q'B'=Q'` and positivity in the new coordinates. Do not replace Q' by I without a separately proved orthonormal change of basis.

*Needs:* §2.1; VectorValuedModularFunctions §1.3; native adjoints, positive-definite Hermitian forms and matrix multiplication.

**Checks.** A finite-image representation admits an invariant positive form by the existing averaging supplier, but the submitted Q must still have its exact positivity and invariance witnesses. A nonorthogonal conjugation of a Euclidean-unitary pair normally preserves Q' rather than I. A Hermitian matrix with a zero eigenvalue is insufficient.

### 2.3 Central coordinate compatibility

Consume VectorValuedModularFunctions §1.2 to identify the value span of a weight-k form with a ρ-stable subspace on which the central matrix A² acts by `(-1)^k`. This section supplies the finite witness: for an injective inclusion matrix J whose columns form a specified basis of U, require

`AJ=J A_U`, `BJ=J B_U`, `A²J=(-1)^k J`.

These equations certify invariance and the compatible central action on U. Under an invertible P, the inclusion becomes PJ and has the same central sign. This is a coordinate adapter, not a second theorem about the span of all function values. No spanning of V is required for an automorphic function.

*Needs:* §2.1; VectorValuedModularFunctions §1.2; native injective linear maps and basis matrices.

**Checks.** U=0 is compatible with either sign. If `A²=-I` on all of V, a nonzero weight-zero value span cannot occur. A mixed central representation can admit a form valued entirely in its compatible summand.

## Layer 3: exponent choices and exact coefficient transport

### 3.1 Diagonal translation witness

Supply an invertible eigenbasis matrix E and complex exponents `r_j` such that

`E⁻¹BE=diag(exp(2πi r_j))`.

This is a diagonalization witness, not a numerical eigenvalue computation. It certifies the semisimplicity input for VectorValuedModularFunctions §2.1. The general expansion, growth, finite principal parts and their convergence remain with QSeriesPartitionsAndMockModularForms §§8.1, 8.4a and that existing specialization.

An exponent is determined modulo ℤ. If its eigenvalue has modulus one, choose its unique real representative in `[0,1)`. More generally a nonzero complex eigenvalue has a unique complex representative with real part in `[0,1)`. Other choices are `r_j+m_j`, `m_j∈ℤ`. If `B^N=I`, `N≥1`, exact witnesses can use `r_j=a_j/N`, where `a_j` is an integer representative of a residue in `ℤ/Nℤ`; the residue alone is not the actual exponent lift.

*Needs:* §1.1; VectorValuedModularFunctions §2.1; native finite-dimensional diagonalization and complex exponential periodicity.

**Checks.** Eigenvalue i has normalized shift 1/4 and alternative lift 5/4. Eigenvalue 2 has normalized complex shift `-i log(2)/(2π)` and is not unitary. The Jordan matrix `[[1,1],[0,1]]` has no such diagonal witness; its logarithmic expansion remains outside this layer.

### 3.2 Integer-lift reindexing

At width w, a component expansion is written using τ-exponentials:

`F_j(τ)=exp(2πi r_j τ/w) ∑_n a_j(n) exp(2πi n τ/w)`.

Replacing `r_j` by `r_j+m_j` gives `a'_j(n)=a_j(n+m_j)`. The actual exponent `n+r_j` is unchanged after reindexing. A finite principal part means finitely many terms of negative actual real exponent; it is not a condition on n alone. In the unitary weight-zero case, actual exponent zero is retained by VectorValuedModularFunctions §3.2 even when its new integer label is negative.

*Needs:* §3.1; QSeriesPartitionsAndMockModularForms §§8.1, 8.4a coefficient uniqueness and locally convergent holomorphic expansions.

**Checks.** For the constant function1 and shift0 the coefficient is `a(0)=1`; at shift1 it is `a'(-1)=1`. For shift1/12 changed to13/12, the leading coefficient moves from index0 to index-1. Fractional q powers always mean τ-exponentials, so the reindexing does not choose a branch on the punctured disc.

### 3.3 Intertwiner and shift witnesses in diagonal coordinates

Suppose both translation matrices are diagonal with chosen exponents r_j and s_l. For an intertwiner P, the equation PB=B'P gives `P_lj=0` unless `exp(2πi r_j)=exp(2πi s_l)`. For each nonzero entry supply the integer `m_lj=r_j-s_l`. Then the periodic Laurent factors transform by

`h'_l(q_w)=∑_j P_lj q_w^(m_lj) h_j(q_w)`,

and the coefficients by `a'_l(n)=∑_j P_lj a_j(n-m_lj)`, with zero terms omitted. These are finite sums and integer shifts. They preserve the expansion of PF and correctly handle repeated eigenvalues with different chosen lifts. Conjugate E and P consistently before applying the formula to fixed original bases.

*Needs:* §§2.1, 3.1, 3.2; native Laurent multiplication by integer monomials and finite sums.

**Checks.** P=I and s_j=r_j+m_j recovers §3.2 with the same sign. Equal eigenvalues allow mixing inside their eigenspace even if their chosen lifts differ by integers. Different eigenvalues cannot mix through an intertwiner. A numerical near-zero entry does not certify the required exact vanishing.

## Layer 4: finite-order, finite-image and kernel witnesses

### 4.1 Three separate properties

Distinguish an exact translation-order witness `B^N=I`, an independently proved finite-image witness for ρ, and an independently proved containment `Γ(L)≤ker ρ`, with `N,L≥1`. The latter concerns the kernel of this representation, not the profinite congruence kernel of `SL₂`.

Prove the forward implications: kernel containment gives finite image by factoring through the finite congruence quotient; finite image gives finite order of B. For a translation-order witness, prove semisimplicity by the minimal polynomial dividing the separable polynomial X^N-1 in characteristic zero. Its eigenvalues are roots of unity, giving the rational exponent witnesses in §3.1. No reverse implication is part of these adapters.

*Needs:* §§1.1, 3.1; native finite groups and quotient homomorphisms; Mathlib `CongruenceSubgroup.Gamma` as the kernel of the mod-L map and its finite-index instance.

**Checks.** The standard inclusion of `SL₂(ℤ)` into `GL₂(ℂ)` is an exact relation certificate with infinite-order translation. A finite quotient witness includes its actual group map and finite target, not a claimed order inferred from matrix approximations. Unitarity alone does not certify finite image or a principal congruence subgroup in the kernel.

### 4.2 Conditional congruence-factorization witness

Independently supply a representation `ρ_bar : SL₂(ℤ/Lℤ) → GL(V)` and exact equations matching its values on the reductions of s,t with A,B. By §1.2, the composite with the reduction map equals ρ. Consequently `Γ(L)≤ker ρ`. This section consumes the supplied finite-quotient representation and its group-law proof; it does not construct it from approximate matrices or from `B^L=I` alone.

Equivalently, consume a separately proved containment directly. Once it is established, VectorValuedModularFunctions §4 owns scalarization, period conversion, pole clearing and Sturm comparison. The present certificate supplies no cusp bound or automorphic membership assertion.

*Needs:* §§1.1, 1.2; the independently supplied finite-quotient representation and generator equalities; native mod-L homomorphism and `CongruenceSubgroup.Gamma` kernel identity.

**Checks.** L=1 forces the trivial quotient representation and A=B=I. Matching only the reduced translation is insufficient. The statement `B^L=I` proves only that one parabolic word lies in the kernel; it is not a proof for every element of Γ(L).

## Examples and interface prototypes

For scalar `A=-i`, `B=exp(2πi/12)`, the central action is -1, so a nonzero form can have only odd compatible weight. The exponent lifts1/12 and13/12 represent the same translation eigenvalue and the coefficient conversion is exactly `a'(n)=a(n+1)`.

For a two-dimensional example, let `ζ=exp(2πi/6)`, `A=diag(1,-1)`, `B=diag(1,ζ)`, `P=[[1,1],[0,1]]`, `P⁻¹=[[1,-1],[0,1]]`. The exact conjugated pair is

`A'=[[1,-2],[0,-1]]`, `B'=[[1,ζ-1],[0,ζ]]`.

Both pairs satisfy the relations and the transported invariant Hermitian matrix is `Q'=[[1,-1],[-1,2]]`. Its quadratic form is `|v₁-v₂|²+|v₂|²`, hence positive definite. In particular A' does not preserve the standard Euclidean form. This is an example of representation and coordinate transport; no function with spanning values is asserted to exist.

The following schematic interface uses an existing generic supplier; the displayed matrices and their modular-group presentation identification belong to §1.1.

```lean
example {G : Type*} [Group G] {f : Fin 2 → G}
    {rels : Set (FreeGroup (Fin 2))}
    (h : ∀ r ∈ rels, FreeGroup.lift f r = 1) :
    PresentedGroup rels →* G := PresentedGroup.toGroup h
```

| Specification interface | Exact inputs | Output |
| --- | --- | --- |
| `representation_of_generator_certificate` | Invertible A,B, two relation witnesses, owned presentation equivalence | Unique native representation with specified generators |
| `representation_of_scalar_lift_witness` | Exact scalar projective relations and λ⁴a=1, λμ³b=1 | Chosen linear representation with corrected central matrix λ²A² |
| `intertwiner_of_generator_witness` | Two certified pairs and PA=A'P, PB=B'P | Intertwiner for every group element |
| `invariant_form_of_generator_witness` | Positive Hermitian Q and A*QA=B*QB=Q | Input for existing invariant-form transport |
| `reindex_exponent_lifts` | Integer differences of exponent choices and exact coefficients | Laurent monomial shifts preserving actual exponents |
| `kernel_containment_of_quotient_witness` | Exact finite-quotient representation and matching two generators | Independently justified congruence containment |

## Dependency DAG

`Owned SL₂(ℤ) presentation + PresentedGroup → 1.1 → 1.2 → 2.1`.

`Owned projective generator relations + exact scalar-root witnesses + 1.1 → 1.3`; its corrected pair may then feed Layers2–4 under their separate hypotheses.

`2.1 + VectorValuedModularFunctions1.3 → 2.2`; `2.1 + VectorValuedModularFunctions1.2 → 2.3`.

`1.1 + VectorValuedModularFunctions2.1 → 3.1 → 3.2`; `2.1 + 3.1 + 3.2 → 3.3`.

`1.1 + finite-quotient/kernel inputs → 4.1`; `1.2 + independently proved quotient representation → 4.2 → VectorValuedModularFunctions4`.

No matrix witness establishes existence of an automorphic function. No Fourier expansion is inferred from representation relations alone. A cyclic or spanning-value hypothesis is never added to the native automorphic carrier.

## Scope and ownership

This roadmap owns exact generator-level witnesses, their extension to native representations and intertwiners, and integer-lift coefficient bookkeeping. The full `SL₂(ℤ)` presentation remains with BraidedFusionAndModularData §3.2; the effective group and polygon presentation remain with FuchsianOrbifolds §§2.3, 2.6. Generic representation, free-group and quotient APIs remain native. RepresentationTheory retains its group/algebra representation constructions; no character-theory or finite-group classification target is duplicated.

VectorValuedModularFunctions §§1.2, 1.3, 2.1 retain value-span compatibility, invariant-form transport and semisimple cusp expansion. This roadmap provides exact coordinate inputs for those interfaces. QSeriesPartitionsAndMockModularForms §§8.1, 8.4a retains the generic carrier and all analytic/logarithmic expansion work. The normalization and special hypotheses of other matrix-data roadmaps are not imported as consequences of these general relation certificates.

## Exact supplier contracts

| Supplier | Exact consumed statement | Boundary |
| --- | --- | --- |
| BraidedFusionAndModularData §3.2 | Full modular-group presentation `⟨s,t | s⁴=1,(st)³=s²⟩` with concrete generator identification | This is an owned implementation target; the adapter must not treat an unchecked signature as a proved native equivalence |
| FuchsianOrbifolds §§2.3, 2.6 | Standard polygon and effective modular-group presentation | The central extension to SL₂ remains with the full-presentation supplier |
| Mathlib `Matrix.SpecialLinearGroup` and `FixedDetMatrices` | Exact `ModularGroup.S`, `T`, `S_mul_S_eq`, `coe_T_zpow`, `SpecialLinearGroup.SL2Z_generators` | Generator matrices and generation do not by themselves prove completeness of the relation list |
| TauCeti `LinearAlgebra/Matrix/SpecialLinearGroup/ModularGroup` | `TauCeti.ModularGroup.S_sq`, `S_pow_four` | Exact identities in the concrete group |
| Mathlib `PresentedGroup` | `toGroup`, evaluation and uniqueness | Generic construction, not a new modular-group carrier |
| Mathlib `Representation` | Homomorphism into linear endomorphisms | Invertibility comes from the group action/certified invertible generator data |
| Mathlib `CongruenceSubgroup.Gamma` | Kernel of reduction modulo L; finite index for L>0 | No identification with the unrelated profinite congruence kernel |
| VectorValuedModularFunctions §§1.2, 1.3, 2.1, 4 | Central/value-span, invariant-form, expansion and scalar-comparison interfaces | Coordinate certificates do not replace their analytic inputs |

## References and proof obligations

- Keith Conrad, *SL₂(ℤ)*, [public author notes](https://kconrad.math.uconn.edu/blurbs/grouptheory/SL%282%2CZ%29.pdf), p.1 and Theorem1.1 for the chosen generators/relations; AppendixC, pp.17–19, for the projective normal-form route; Theorem3.2 and Corollary3.4, pp.7–8, for the reduction quotient. The full-group central comparison is the separate owned presentation target described in §1.1.
- Pavel Etingof, Shlomo Gelaki, Dmitri Nikshych and Victor Ostrik, *Tensor Categories*, AMS (2015), [public author final version](https://math.mit.edu/~etingof/egnobookfinal.pdf), p.231, equation(8.63), as specified by BraidedFusionAndModularData §3.2, for the full modular-group presentation. The full-group certificate adapter consumes that presentation. The scalar-lift adapter uses elementary scalar multiplication of the already supplied projective relations; it does not rederive categorical Gauss-sum identities or select roots canonically.
- Terry Gannon, *The theory of vector-valued modular forms for the modular group*, [arXiv:1310.4458v1](https://arxiv.org/abs/1310.4458v1), Definition2.1, pp.5–6, for integral-weight central compatibility, and §2.2, pp.6–7, for exponent choices modulo integers. The generator convention here is fixed independently by the displayed native matrices; no unconverted source matrix convention is used.
- Marvin Knopp and Geoffrey Mason, *Logarithmic vector-valued modular forms*, [arXiv:0910.3976v1](https://arxiv.org/abs/0910.3976v1), §2.2, pp.4–6, for polynomial/logarithmic expansions; consumed through QSeriesPartitionsAndMockModularForms. This roadmap treats only certified diagonal translations and does not reproduce that construction.
- The native source interfaces and the exact owner sections in the supplier table.

Implementation must prove the certificate evaluation and uniqueness equations, generator-to-all-elements intertwining and form invariance, the signs in exponent reindexing, and the quotient-composition identity. Positivity, exact basis inverses, diagonalization, finite image and finite-quotient group laws are explicit witness inputs wherever consumed. These obligations are not discharged by the prose or by numerical examples.

Scope selected by Jin-Cheng Guu (@jcguu95), extending the original Sol6.1-assisted roadmap work. Codex assistance supported drafting and source review; mathematical sources are the public texts and library interfaces above.
