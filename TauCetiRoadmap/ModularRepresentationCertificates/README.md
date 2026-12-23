# Roadmap: exact certificates for representations of the modular group

**Summary.** This roadmap turns exact generator matrices into a representation of `SL₂(ℤ)` and supplies finite witnesses for changing its coordinates. It builds generator-level tests for intertwiners and invariant Hermitian forms, and exact bookkeeping for diagonal translation matrices and their exponent lifts. The adapter takes finite translation order, finite image and congruence-kernel containment as distinct supplied hypotheses; special low-level implications are stated separately in §4.2. No numerical agreement is a certificate for an exact matrix equation.

## Conventions

Write `s = [[0,-1],[1,0]]` and `t = [[1,1],[0,1]]` in `SL₂(ℤ)`. They act on the upper half-plane by `sτ=-1/τ` and `tτ=τ+1`. Vectors are columns and representations act on the left, so `ρ(γδ)=ρ(γ)ρ(δ)`. The defining relations used here are

`s⁴=1`, `s²=(st)³`, and `s²=-I` in the concrete modular group.

The order of the product is part of the convention. A source using `ts`, `st⁻¹`, an inverse translation, row vectors, or a projective action needs an explicit conversion. We fix `A=ρ(s)` and `B=ρ(t)`. The auxiliary product is `AB`, not `BA` or `AB⁻¹`.

Let V be finite dimensional over ℂ, including dimension zero. Generator data are invertible linear maps on V, or invertible matrices in a specified finite basis. Exact scalar entries may be presented in a field K with a specified injective map to ℂ. Equality proofs in K transport to ℂ. Arbitrary complex data are allowed when their equality witnesses are supplied; approximations and a small residual do not supply these witnesses.

For Hermitian matrices the form is `H_Q(v,u)=v*Q u`, conjugate-linear in the first argument. Positivity means `v*Q v>0` for every nonzero v. Unitary always means unitary for the specified form Q; it does not mean unitary for the standard Euclidean form in an arbitrary basis.

A certificate here means mathematical data together with proofs of its stated exact equations; it is not an executable file-format or numerical validation procedure.

## Layer 1: relation certificates and generator extension

### 1.1 Exact relation witness

Define a generator relation certificate to consist of invertible A,B and proofs `A⁴=I` and `(AB)³=A²`. The pinned native `TauCeti.ModularGroup.slPresentation` already identifies the full `SL₂(ℤ)` presentation; `slLift A (A*B)` consumes `A⁴=I` and `A²=(AB)³`, with `slLift_S` and `slLift_R` fixing the generator images. Use `TauCeti.ModularGroup.S_inv_mul_R` to recover the translation image B. This universal construction exists for every target group G; it is not a new presentation or homomorphism-existence target.

This section's adapter expresses the invertible linear-map or matrix data in that native target group, passes to `Representation ℂ SL(2, ℤ) V`, and gives the exact word-evaluation equations in the chosen coordinates. Equality on the two modular generators follows from Mathlib `MonoidHom.eq_of_eqOn_dense` in
`Mathlib/Algebra/Group/Subgroup/Ker.lean` and
`SpecialLinearGroup.SL2Z_generators` in
`Mathlib/LinearAlgebra/Matrix/FixedDetMatrices.lean`; it is consumed by §1.2. The full group is not identified with `PSL₂(ℤ)`.

*Needs:* pinned `TauCeti/NumberTheory/Modular/SpecialLinearPresentation.lean`, `TauCeti.ModularGroup.slPresentation`, `slLift`, `slLift_S`, `slLift_R`; native `TauCeti.ModularGroup.S_inv_mul_R`; `MonoidHom.eq_of_eqOn_dense`, `SpecialLinearGroup.SL2Z_generators`; native invertible linear maps and `Representation`. BraidedFusionAndModularData §3.2 supplies only the independent projective relations consumed by §1.3, not this native presentation.

**Checks.** A=B=I gives the trivial representation, including dimension zero. Scalar `A=-i`, `B=exp(2πi/12)` satisfies both relations and has `A²=-1`. Scalar A=1,B=2 fails `(AB)³=A²`. A pair satisfying the relations only up to scalar does not enter this exact linear certificate directly; §1.3 requires an independently supplied and checked scalar lift.

### 1.2 Exact word evaluation and generator equality

For a finite word in `s,s⁻¹,t,t⁻¹`, evaluate it with `A,A⁻¹,B,B⁻¹` in the same order and identify the result with ρ of the concrete group word. Given two certified representations, consume native equality on A and B to obtain equality on every element. The generic equality theorem holds for any generating set of any group. This is an exact word evaluator; it does not claim an executable exact evaluator for arbitrary complex numbers or a new word-problem algorithm.

*Needs:* §1.1; Mathlib `MonoidHom.eq_of_eqOn_dense` and `SpecialLinearGroup.SL2Z_generators`; native group-homomorphism laws.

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

*Needs:* §1.1; BraidedFusionAndModularData §3.2's independently established projective relations and projective action; scalar commutation and group-homomorphism uniqueness; exact supplied λ,μ witnesses. The optional use of the corrected pair in §2.3 is downstream context, not a prerequisite of the scalar-lift theorem.

**Checks.** On a nonzero space, take A=2I,B=3I,a=16,b=54. The supplied choices λ=1/2,μ=1/3 give A'=B'=I and central sign +1. The choice μ=-1/3 with the same λ fails λμ³b=1 and must be rejected. Alternatively λ=-i/2,μ=exp(2πi/12)/3 satisfies both scalar equations and gives A'=-iI,B'=exp(2πi/12)I with central sign -1. Thus the same raw projective pair does not determine the central-compatible weight parity. With a=b=1, λ=μ=1 recovers the original exact pair. Dimension zero retains the chosen nonzero scalar witnesses and the empty-map conventions; no scalar is recovered uniquely from an empty matrix equality.

## Layer 2: finite witnesses for transport

### 2.1 Intertwiners checked on two generators

For certified representations on V and W with matrices `(A,B)` and `(A',B')`, supply a linear map P with exact equations

`PA=A'P`, `PB=B'P`.

The general target uses a group G, a set S with `Subgroup.closure S = ⊤`, and representations over any commutative ring: generator intertwining implies `Pρ(γ)=σ(γ)P` for every γ. The two modular generators over ℂ are its specialization below. Use closure induction on the group generated by s,t, retaining inverse generators: the inverse equation follows from invertibility, without requiring P invertible. Kernel and image are invariant subspaces. If P is an isomorphism, the equations give `A'=PAP⁻¹`, `B'=PBP⁻¹`; supply an inverse witness Q with `PQ=I` and `QP=I` when using finite matrix data. Uniqueness from §1.2 verifies that this is the same conjugated representation.

*Needs:* §§1.1, 1.2; native linear maps, invariant submodules and matrix multiplication.

**Checks.** The zero map is an intertwiner and is not a change of basis. Matching the translation alone does not establish an intertwiner: take both representations to be the standard inclusion with A=[[0,-1],[1,0]], B=[[1,1],[0,1]], and P=B. Then PB=BP, but PA≠AP.

### 2.2 Generator-level invariant Hermitian witness

Supply an exact Hermitian positive-definite matrix Q and equations `A*QA=Q`, `B*QB=Q`. Use the general generating-set version: for any group G generated by S, invariance under every generator implies invariance under every ρ(γ), by multiplication and inverse closure. The modular pair is the complex Hermitian specialization. This is the generator-level input adapter for VectorValuedModularFunctions §1.3. Its invariant-subspace, orthogonal-complement, averaging and quotient-transport theorems remain there.

For an invertible P from §2.1, consume that supplier's transported form `Q'=(P⁻¹)*Q P⁻¹`. Verify the finite equations `A'*Q'A'=Q'`, `B'*Q'B'=Q'` and positivity in the new coordinates. Do not replace Q' by I without a separately proved orthonormal change of basis.

*Needs:* §2.1; VectorValuedModularFunctions §1.3; native adjoints, positive-definite Hermitian forms and matrix multiplication.

**Checks.** A finite-image representation admits an invariant positive form by the existing averaging supplier, but the submitted Q must still have its exact positivity and invariance witnesses. A nonorthogonal conjugation of a Euclidean-unitary pair normally preserves Q' rather than I. A Hermitian matrix with a zero eigenvalue is insufficient.

### 2.3 Central coordinate compatibility

Consume VectorValuedModularFunctions §1.2 to identify the value span of a weight-k form with a ρ-stable subspace on which the central matrix A² acts by `(-1)^k`. This section supplies the finite witness: for an injective inclusion matrix J whose columns form a specified basis of U, require

`AJ=J A_U`, `BJ=J B_U`, `A²J=(-1)^k J`.

These equations certify invariance and the compatible central action on U. Under an invertible P, the inclusion becomes PJ and has the same central sign. This is a coordinate adapter, not a second theorem about the span of all function values. Source convention: Gannon, Definition 2.1, pp.5–6. No spanning of V is required for an automorphic function.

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

### 3.2 Consuming integer-lift reindexing

For full-group `B=ρ(t)` and the exponent witnesses r_j of §3.1, the strict
width is one. The component expansion is
`F_j(τ)=exp(2πi r_jτ) Σ_n a_j(n)exp(2πi nτ)`.
VectorValuedModularFunctions §2.2 supplies integer-lift transport:
replacing r_j by r_j+m_j gives `a'_j(n)=a_j(n+m_j)`.
At a chosen cusp let M be its actual width-w translation monodromy, as in
VectorValuedModularFunctions §2.1, and choose R_j with `exp(2πi R_j)` its eigenvalues. Its gauge is
`exp(2πi R_jτ/w)`; width-one exponents cannot be reused without conversion.

If a full-group component is restricted to a positive integer period w,
`exp(2πi R_j)=exp(2πi w r_j)`. Choose the integer `d_j=w r_j−R_j`.
The width-w index is `ℓ=w n+d_j`, because `(ℓ+R_j)/w=n+r_j`; other
congruence classes have coefficient zero. This is an explicit period/support
adapter, and does not assert R_j=r_j. Integer shifts at a fixed width consume
the same local transport theorem.

Finite principal parts refer to negative actual real exponent, not the bare integer index. In unitary weight zero the actual-zero coefficient remains part of VectorValuedModularFunctions §3.2's augmented data. No general-weight uniqueness or arbitrary principal realization is inferred.

*Needs:* §3.1; VectorValuedModularFunctions §§2.1–2.2, 3.2 for the stated unitary boundary; exact integer period substitution where used. Local coefficient reindexing/uniqueness is consumed from VectorValuedModularFunctions, not reconstructed here.

**Checks.** At width one, the constant function 1 at shift 0 has coefficient a(0)=1; at lift 1 it is a'(-1)=1. Shift 1/12→13/12 moves the leading label 0→-1. For B=i and period 2, choose R=1/2 for B²=−1: `ℓ=2n` and
`(ℓ+R)/2=n+1/4`. Reusing R=1/4 would give the wrong translation law. Fractional powers mean upper-half-plane exponentials, not punctured-disc branch choices.

### 3.3 Intertwiner and shift witnesses in diagonal coordinates

Supply diagonal translation matrices with exact chosen exponents and an intertwiner P from §2.1. For the full-group pair these are the width-one matrices B,B'; at a transported cusp use the actual width-w monodromies and their exponent witnesses as in §3.2. Consume VectorValuedModularFunctions §2.2's exact diagonal-coordinate transport. `PB=B'P` at width one (or `PM=M'P` at the chosen cusp) forces zero entries across distinct eigenvalues; for every nonzero entry `d_lj=r_j−s_l` is an exact integer. Thus
`h'_l=Σ_j P_lj q_w^(d_lj)h_j` and
`a'_l(n)=Σ_j P_lj a_j(n−d_lj)`, with both local exponents using the same
width-w convention. These are the existing transport outputs applied to this certified intertwiner. Conjugate E and P consistently to and from the specified original bases. This section owns the certificate-to-existing-transport input adapter, not another integer-lift theorem.

*Needs:* §§2.1, 3.1–3.2; VectorValuedModularFunctions §§2.1–2.2 local coefficient transport; exact supplied basis/inverse/intertwiner witnesses. No reverse dependency from VectorValuedModularFunctions to this generator certificate occurs.

**Checks.** P=I and s_j=r_j+m_j recovers §3.2 with the same sign. Equal eigenvalues allow mixing inside their eigenspace even if their chosen lifts differ by integers. Different eigenvalues cannot mix through an intertwiner. A numerical near-zero entry does not certify the required exact vanishing.

## Layer 4: finite-order, finite-image and kernel witnesses

### 4.1 Three separate properties

Distinguish an exact translation-order witness `B^N=I`, an independently proved finite-image witness for ρ, and an independently proved containment `Γ(L)≤ker ρ`, with `N,L≥1`. The latter concerns the kernel of this representation, not the profinite congruence kernel of `SL₂`. The reduction quotient is Conrad, Theorem 3.2 and Corollary 3.4, pp.7–8.

Prove the forward implications: kernel containment gives finite image by factoring through the finite congruence quotient; finite image gives finite order of B. For a translation-order witness, prove semisimplicity by the minimal polynomial dividing the separable polynomial X^N-1 in characteristic zero. Its eigenvalues are roots of unity, giving the rational exponent witnesses in §3.1. No reverse implication is part of these adapters.

*Needs:* §§1.1, 3.1; native finite groups and quotient homomorphisms; Mathlib `CongruenceSubgroup.Gamma` as the kernel of the mod-L map and its finite-index instance.

**Checks.** The standard inclusion of `SL₂(ℤ)` into `GL₂(ℂ)` is an exact relation certificate with infinite-order translation. A finite quotient witness includes its actual group map and finite target, not a claimed order inferred from matrix approximations. Unitarity alone does not certify finite image or a principal congruence subgroup in the kernel.

### 4.2 Conditional congruence-factorization witness

Independently supply a representation `ρ_bar : SL₂(ℤ/Lℤ) → GL(V)` and exact equations matching its values on the reductions of s,t with A,B. By §1.2, the composite with the reduction map equals ρ. Consequently `Γ(L)≤ker ρ`. This adapter consumes a supplied finite-quotient representation and its group-law proof; it does not derive those inputs from approximate matrices or from a translation-order equation. Any independently established level-specific normal-closure theorem may supply containment instead.

Equivalently, consume a separately proved containment directly. A caller with VectorValuedModularFunctions §4’s independent all-cusp pole and strict-width inputs may use the containment there. That is a downstream ownership boundary, not a prerequisite of this certificate or a requirement that VectorValuedModularFunctions await this roadmap. The present certificate supplies no cusp bound or automorphic membership assertion.

*Needs:* §§1.1, 1.2; the independently supplied finite-quotient representation and generator equalities; native mod-L homomorphism and `CongruenceSubgroup.Gamma` kernel identity.

**Checks.** L=1 forces the trivial quotient representation and A=B=I. Matching only the reduced translation is insufficient. There is no uniform implication from translation order alone. At L=1, B=I and the relations force A=I, giving containment directly; level-specific small-level implications must not be excluded by a blanket claim. At L=6 let ω be a primitive cube root, `A=diag(-1,1)`, `R=[[ω,1],[0,1]]`, `B=AR`. Then `A⁴=(AB)³=A²=I`, `B⁶=I`, but `ARA⁻¹R⁻¹=[[1,-2],[0,1]]` has infinite order. The image is infinite and cannot factor through the finite mod-6 quotient. Thus this exact rejection control suffices; the adapter needs no new small-level classification theorem.

### 4.3 Relative classification and independently covered input data

A classification with fixed ρ, or within a specified finite catalogue of input data, is relative to that input class. It does not enumerate all representations. Fix a datum carrier D recording the representation, weight, compatible space, chosen basis, exponent lifts and normalization. Define `AllowedInput : D → Prop` independently of the proposed catalogue. For each d:D fix an actual object type X(d) and a predicate `Target(d,·)` on it. Fix a finite type I and `catalogue : I → D`; for each i fix a group G_i acting on X(catalogue i), a finite type J_i and points `r_ij : X(catalogue i)` for j:J_i. The following are separate provider obligations:

- **Entry soundness:** `∀i, AllowedInput(catalogue i)`, with every defining input condition proved.
- **Catalogue no-loss:** `∀d, AllowedInput d → ∃i, Nonempty(DatumTransport d (catalogue i))`. The exact transport witness type must be defined independently of catalogue membership and the final classification. Entry soundness does not supply this target.
- **Exact datum transport:** for every `w : DatumTransport d e`, supply an invertible intertwiner with both generator equations and inverse witnesses, together with exact chosen-lift, basis, exponent and normalization transport, and prove `AllowedInput d ↔ AllowedInput e`. Both directions are required; invertibility of the matrix alone does not establish this equivalence for a predicate fixing a normalization. A projective scalar correction must retain its choices and corrected central compatibility. Equal translation eigenvalues alone do not specify this transport.
- **Actual Target transport:** for every `w : DatumTransport d e`, supply the analytic equivalence `T_w : X(d) ≃ X(e)` and prove `∀x:X(d), Target(d,x) ↔ Target(e,T_w(x))`. This remains a downstream actual-function obligation of VectorValuedModularFunctions and the relevant membership suppliers; matrix equations alone do not establish it.
- **Relative assembly:** consume an independently proved classification for each fixed catalogue entry, `∀y:X(catalogue i), Target(catalogue i,y) ↔ ∃j:J_i, ∃g:G_i, y=g•r_ij`. With the preceding providers, for every d:D and x:X(d) obtain `AllowedInput d ∧ Target(d,x) ↔ ∃i:I, ∃w:DatumTransport d (catalogue i), ∃j:J_i, ∃g:G_i, T_w(x)=g•r_ij`. This is a conditional composition boundary for consumers, not a new matrix-construction headline. Its final iff is not an input hypothesis.

The present roadmap supplies coordinate inputs to these transport interfaces; actual-function transport does not become a prerequisite of §§1.1–4.2. Catalogue enumeration, its no-loss proof and any broader finiteness or classification theorem are independent obligations. Native generator relations and uniqueness supply none of them. The dependency order is exact coordinate witnesses plus independently covered inputs plus supplied actual transport and fixed-entry classifications, followed by relative assembly; no reverse analytic-to-matrix edge is added.

*Needs:* §§1.1–1.3, 2.1, 2.3, 3.1–3.3 for the applicable exact coordinate witnesses; independently defined AllowedInput and proved entry soundness/no-loss; Mathlib finite types, equivalences and genuine group actions; VectorValuedModularFunctions §1.1 for invertible actual-function transport and §§2.1–2.2 for its exact coordinate/expansion transport; separately supplied AllowedInput equivalence, Target preservation and fixed-entry classification. Each supplier must retain its exact input scope; no broader input-class completeness is inferred.

**Checks.** A finite list of valid entries may omit an allowed equivalence class. Empty AllowedInput makes no-loss vacuous and does not assert existence. An intertwiner checked only on translation is insufficient by §2.1; basis or exponent changes without exact reindexing do not preserve the declared datum automatically. A fixed-entry orbit classification remains valid relative to that entry even when broader catalogue coverage is unproved.

One-way AllowedInput preservation is insufficient for the reverse assembly. Take D={d₀,e}, AllowedInput true only at e, the one-entry catalogue e, transports d₀→e and e→e, singleton actual spaces with Target always true, and the trivial acting group with one representative. Entry soundness, no-loss, forward preservation and Target transport hold, but the assembly right-hand side is true at d₀ while its left-hand side is false. The required AllowedInput equivalence rejects this instance. In the reverse proof, entry soundness and that equivalence give AllowedInput d; fixed-entry classification and Target transport independently give Target(d,x).

## Examples and interface prototypes

For scalar `A=-i`, `B=exp(2πi/12)`, the central action is -1, so a nonzero form can have only odd compatible weight. The exponent lifts 1/12 and 13/12 represent the same translation eigenvalue and the coefficient conversion is exactly `a'(n)=a(n+1)`.

For a two-dimensional example, let `ζ=exp(2πi/6)`, `A=diag(1,-1)`, `B=diag(1,ζ)`, `P=[[1,1],[0,1]]`, `P⁻¹=[[1,-1],[0,1]]`. The exact conjugated pair is

`A'=[[1,-2],[0,-1]]`, `B'=[[1,ζ-1],[0,ζ]]`.

Both pairs satisfy the relations and the transported invariant Hermitian matrix is `Q'=[[1,-1],[-1,2]]`. Its quadratic form is `|v₁-v₂|²+|v₂|²`, hence positive definite. In particular A' does not preserve the standard Euclidean form. This is an example of representation and coordinate transport; no function with spanning values is asserted to exist.

The headline target signatures are in `Suggested.lean`; proofs there remain `sorry`. The following generic construction is native and is not a new target of this roadmap.

```lean
example {G : Type*} [Group G] {f : Fin 2 → G}
    {rels : Set (FreeGroup (Fin 2))}
    (h : ∀ r ∈ rels, FreeGroup.lift f r = 1) :
    PresentedGroup rels →* G := PresentedGroup.toGroup h
```

| Proposed interface name | Exact inputs | Output |
| --- | --- | --- |
| `representation_of_generator_certificate` | A,B in any target group and the two relation witnesses; native slLift supplies the presentation | Unique native representation with specified generators |
| `representation_of_scalar_lift_witness` | Exact scalar projective relations and λ⁴a=1, λμ³b=1 | Chosen linear representation with corrected central matrix λ²A² |
| `intertwiner_of_generator_witness` | Two certified pairs and PA=A'P, PB=B'P | Intertwiner for every group element |
| `invariant_form_of_generator_witness` | An arbitrary supplied form Q and invariance on a generating set | Invariance under every group element; positivity is independent |
| `reindex_exponent_lifts` | An exact formal finite monomial-sum identity | Coefficient-sign sanity check; actual exponent transport is owned by VectorValuedModularFunctions §2.2 |
| `kernel_containment_of_quotient_witness` | Exact finite-quotient representation and matching two generators | Independently justified congruence containment |

## Dependency DAG

`Native slPresentation/slLift + generator equality → 1.1 coordinate adapter → 1.2 exact words → 2.1`.

`Owned projective generator relations + exact scalar-root witnesses + 1.1 → 1.3`; its corrected pair may then feed Layers 2–4 under their separate hypotheses.

`2.1 + VectorValuedModularFunctions §1.3 → 2.2`; `2.1 + VectorValuedModularFunctions §1.2 → 2.3`.

`1.1 + supplied diagonalization + VectorValuedModularFunctions §2.1 → 3.1`; `VectorValuedModularFunctions §2.2 + 3.1 → 3.2`; `2.1 + 3.1–3.2 + VectorValuedModularFunctions §2.2 → 3.3`.

`1.1 + finite-quotient/kernel inputs → 4.1`; `1.2 + independently proved quotient representation → 4.2`.

`1.1–1.3, 2.1, 2.3, 3.1–3.3 coordinate witnesses + independent AllowedInput soundness/no-loss and bidirectional transport + VectorValuedModularFunctions §1.1, §§2.1–2.2 actual transport + fixed-entry classifications → 4.3 conditional assembly`. Its actual-function providers create no reverse prerequisite for the matrix adapters.

No matrix witness establishes existence of an automorphic function. No Fourier expansion is inferred from representation relations alone. A cyclic or spanning-value hypothesis is never added to the native automorphic carrier.

## Scope and ownership

This roadmap owns exact generator-level witnesses, their coordinate extension to native representations and intertwiners, and generator/exponent witness inputs to existing local coefficient transport. The full `SL₂(ℤ)` presentation and universal property are already native at the pin; BraidedFusionAndModularData §3.2 remains only the independently supplied projective-relation owner for §1.3. Generic representation, free-group and quotient APIs remain native. RepresentationTheory retains its group/algebra representation constructions; no character-theory or finite-group classification target is duplicated.

VectorValuedModularFunctions §§1.1–1.3, 2.1–2.2 retain actual-function transport, value-span compatibility, invariant-form transport and semisimple cusp expansion. This roadmap provides exact coordinate inputs for those interfaces. QSeriesPartitionsAndMockModularForms §§8.1, 8.4a retains the generic carrier and all analytic/logarithmic expansion work. The normalization and special hypotheses of other matrix-data roadmaps are not imported as consequences of these general relation certificates.

## Exact supplier contracts

| Supplier | Exact consumed statement | Boundary |
| --- | --- | --- |
| TauCeti `NumberTheory/Modular/SpecialLinearPresentation` | `slPresentation`, `slLift`, `slLift_S`, `slLift_R` | Native full-group presentation/universal property; only coordinate and word adapters are new here |
| BraidedFusionAndModularData §3.2 | Independently supplied projective generator relations and projective action | Consumed only by §1.3; no dependency of the exact linear presentation adapter |
| Mathlib `Matrix.SpecialLinearGroup` and `FixedDetMatrices` | Exact `ModularGroup.S`, `ModularGroup.T`, `ModularGroup.S_mul_S_eq`, `ModularGroup.coe_T_zpow`, `SpecialLinearGroup.SL2Z_generators` | Generator matrices and generation do not by themselves prove completeness of the relation list |
| TauCeti `LinearAlgebra/Matrix/SpecialLinearGroup/ModularGroup` | `TauCeti.ModularGroup.S_sq`, `TauCeti.ModularGroup.S_pow_four` | Exact identities in the concrete group |
| Mathlib `PresentedGroup` | `toGroup`, evaluation and uniqueness | Generic construction, not a new modular-group carrier |
| Mathlib `Representation` | Homomorphism into linear endomorphisms | Invertibility comes from the group action/certified invertible generator data |
| Mathlib `CongruenceSubgroup.Gamma` | Kernel of reduction modulo L; finite index for L>0 | No identification with the unrelated profinite congruence kernel |
| VectorValuedModularFunctions §§1.1–1.3, 2.1–2.2 | Actual-function transport, central/value-span, invariant-form, expansion and local coefficient-transport interfaces | Coordinate certificates do not replace their analytic inputs |

## References and proof obligations

- Keith Conrad, *SL₂(ℤ)*, [public author notes](https://kconrad.math.uconn.edu/blurbs/grouptheory/SL%282%2CZ%29.pdf), p.1 and Theorem 1.1 for the chosen generators/relations; Appendix C, pp.17–19, for the projective normal-form route; Theorem 3.2 and Corollary 3.4, pp.7–8, for the reduction quotient. The full-group presentation is the native supplier described in §1.1.
- Pavel Etingof, Shlomo Gelaki, Dmitri Nikshych and Victor Ostrik, *Tensor Categories*, AMS (2015), [public author final version](https://math.mit.edu/~etingof/egnobookfinal.pdf), p.231, equation (8.63), as specified by BraidedFusionAndModularData §3.2, for the full modular-group presentation. The full-group adapter consumes the pinned native presentation; this public reference supplies convention context. The scalar-lift adapter uses elementary scalar multiplication of the already supplied projective relations; it does not rederive categorical Gauss-sum identities or select roots canonically.
- Terry Gannon, *The theory of vector-valued modular forms for the modular group*, [arXiv:1310.4458v1](https://arxiv.org/abs/1310.4458v1), Definition 2.1, pp.5–6, for integral-weight central compatibility, and §2.2, p.6, for exponent choices modulo integers. The generator convention here is fixed independently by the displayed native matrices; no unconverted source matrix convention is used.
- Marvin Knopp and Geoffrey Mason, *Logarithmic vector-valued modular forms*, [arXiv:0910.3976v1](https://arxiv.org/abs/0910.3976v1), §2.2, pp.4–6, for polynomial/logarithmic expansions; consumed through QSeriesPartitionsAndMockModularForms. This roadmap treats only certified diagonal translations and does not reproduce that construction.
- The native source interfaces and the exact owner sections in the supplier table.

Implementation must prove the certificate evaluation and uniqueness equations, generator-to-all-elements intertwining and form invariance, the signs in exponent reindexing, and the quotient-composition identity. Positivity, exact basis inverses, diagonalization, finite image and finite-quotient group laws are explicit witness inputs wherever consumed. These obligations are not discharged by the prose or by numerical examples.

Scope and authorship: Jin-Cheng Guu, Sol 6.1-assisted roadmap work and Codex
drafting/source review, using the credited public textbooks and papers.
