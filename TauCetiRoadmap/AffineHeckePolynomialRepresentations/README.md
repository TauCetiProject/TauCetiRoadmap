# Roadmap: affine Hecke polynomial representations and type-A normalization

**Summary.** Supply the Laurent polynomial representation and localized
intertwiners of the generic GLₙ affine Hecke algebra, with explicit finite
Hecke and Bernstein normalization adapters. SmoothRepresentationsOfLocalGroups
SR.1.5 already owns the generic affine algebra, integral Bernstein/PBW theorem
and centre; these are consumed, not reproposed. DAHA is downstream.

## Conventions

For the generic results work over K=Q(v), with t=v². Basic presentation and PBW
also hold over a commutative ring with v a unit. Native finite generators `U_i`
satisfy `U_i²=(v-v⁻¹)U_i+1`; our `T_i=vU_i` satisfy
`T_i²=(t-1)T_i+t`. This is an explicit adapter to
`TauCeti.TypeAHeckeAlgebra R v N` from TypeAHeckeAlgebras §1.1, whose parameter
is called q there. That finite parameter is renamed v here; DAHA's q is a
different parameter. Prose uses 1≤i<N; Lean uses Fin (N-1) / the N=n+1 adapter.
Laurent monomials `X^λ` have `λ∈ℤ^N` and commute.

## Layer 1: supplied affine algebra and the polynomial model

### 1.1 Exact generic supplier and GLₙ adapter

Consume SmoothRepresentationsOfLocalGroups SR.1.5 `iwahori-matsumoto`,
`bernstein-presentation` and `iwahori-hecke-centre`: its generic quotient over
`ℤ[v,v⁻¹]`, actual extended-affine basis, integral Bernstein lattice embedding,
finite-Hecke tensor/PBW decomposition and generic centre. It explicitly owns
these generic assertions as well as the p-adic specialization. For the supplier indexing choose any nonarchimedean local field `F` and
`GL_N(F)`. Construct the lattice/Weyl identification
`W̃ ≃ ℤ^N ⋊ S_N`, retaining its affine simple reflections and length-zero
elements, and transport the supplier’s generic quotient through it. The
parameter `v` stays indeterminate: this uses its generic quotient, rather
than the specialization `v² = #𝓀[F]`. Prove the transported abstract
identification is independent of `F`; this comparison is an adapter owned
here, not an assumption that SR.1.5 already has an abstract GLₙ carrier.

Own the GLₙ coordinate adapter `X_*(T)=ℤ^N`, `W=S_N`, finite parameter `v` and
`T_i=vU_i`. For the supplier's positive coroot `e_i-e_(i+1)` set
`X_i=θ_(-e_i)`, rather than `θ_(e_i)`. Prove this inverse-lattice convention transforms the supplier's Bernstein
relation into `T_iX_iT_i=tX_(i+1)`. Retain the central coordinate (1,…,1);
do not replace `ℤ^N` by the sum-zero SLₙ root lattice. Finite reduced words and
basis remain with TypeAHeckeAlgebras §1.1. *Needs:* the three SR.1.5 targets;
main TypeAHeckeAlgebras §1.1; native cocharacters/permutations and scalar extension.

### 1.2 Generator dictionary, not a second PBW theorem

Record the supplied algebra `A_N` by commuting units `X_j`, the finite Hecke `T_i`,
finite braid/distant relations, `T_iX_iT_i=tX_(i+1)` and distant cross relations.
Its basis `X^λT_w`, the finite and lattice injections, and the universal property
are the transported SR.1.5 interfaces from §1.1. Own only the coordinate and
normalization equivalence preserving these literal generators and basis vectors.
The input generator dictionary belongs to this section; the native file
states the operator relations that realize it on polynomial lifts. The polynomial action below must
factor through that supplied quotient, rather than introducing another opaque
algebra with the same abstract basis cardinality. (Macdonald2003 §§4.1–4.3
for the polynomial-side dictionary.) *Needs:* §1.1.

### 1.3 Polynomial representation and Bernstein relation

For any commutative coefficient ring `R` and any `t ∈ R`, define on
`R[X_1^{±1},…,X_N^{±1}]`

`T_i f = t f + ((tX_i-X_(i+1))/(X_i-X_(i+1)))(s_i f-f)`.

Prove the quotient is Laurent polynomial, the Hecke and cross relations hold,
and derive the general Bernstein relation for `X^λ`. The formula is evaluated
by the integral divided-difference operator: first divide `s_i f-f` by
`X_i-X_(i+1)` over the universal integer Laurent ring, then specialize to
`R`. No inverse of that difference is required in `R`. Diagonal substitutions
are made only after cancellation. The relations hold for every such `R,t`;
factoring through the affine unit-generator presentation requires `t` to
be a unit. This includes the downstream field `ℚ(q,v)` with `t=v²`.
Prove faithfulness for the generic field by independence of the permutation
operators. Prove t=1 recovers the usual permutation/multiplication action
of the semidirect-product group algebra.
(Macdonald (4.3.1)–(4.3.3), printed pp. 62–63, gives finite-Hecke
induction and the finite Demazure action. His (4.3.10)–(4.3.11), pp. 64–65,
proves faithfulness for the affine-Weyl basic representation, including its
affine generator and a q-shift action. Faithfulness of the present model
with finite `T_i` and multiplication by `X^λ` is our separate adaptation:
use the supplied finite/lattice PBW basis and the triangular expansion in
permutations, whose leading rational coefficients are nonzero over `ℚ(v)`.) *Needs:* §1.2; fraction fields and
Laurent divided differences. `Suggested.lean` first states the polynomial
version with `PolynomialSpace`, `RatFun`, `coordinate` and `demazure`.
The signatures `demazure_preserves`, `demazure_quadratic`,
`demazure_cross` and `demazure_braid` state preservation and the relations;
this section then constructs the Laurent extension. The scalar lemma
`rescale_quadratic` is only a sanity check of `T=vU`, not a finite-Hecke
algebra theorem. The actual finite normalization is consumed from
`TauCeti.TypeAHeckeAlgebra.T_mul_self` through §1.1.

### Examples

`T_i(1)=t`, `T_i(X_i)=X_(i+1)`, and
`T_i(X_(i+1))=tX_i+(t-1)X_(i+1)`. These distinguish this operator from the
opposite Bernstein convention. `N=1` gives `R[X_1^{±1}]`. At `t=1` the abstract
algebra is the group algebra of `ℤ^N⋊S_N`, with its usual PBW basis.

## Layer 2: centre and principal series

### 2.1 The supplied centre in the polynomial model

Consume SR.1.5 `iwahori-hecke-centre` and own its normalization/localization
and faithfully flat characteristic-zero field descent to the generic GLₙ field:
`Z(A_N)=K[X_1^{±1},…,X_N^{±1}]^{S_N}`. This descent uses the finite set of
algebra generators and their commutator kernels, not arbitrary-ring centre
base change. Prove its action in the polynomial
representation is multiplication by the corresponding symmetric Laurent
polynomial. Own the localization identification with
`K[e_1,…,e_(N-1),e_N^{±1}]` using the symmetric-polynomial fundamental theorem;
do not repropose the generic centre theorem or arbitrary-ring centre base change.
*Needs:* §§1.1–1.3; SR.1.5 centre; Mathlib `MvPolynomial.esymmAlgEquiv`; localization at the last elementary
symmetric polynomial is constructed here.

### 2.2 Principal series and localized intertwiners

For a lattice character `ξ:ℤ^N→K^×`, construct `A_N⊗_{K[ℤ^N]}K_ξ`, prove its
dimension `N!`, and compute its joint lattice weights. With `r_i=X_i/X_(i+1)`,
localize at `1-r_i` and define `Φ_i=T_i-(t-1)/(1-r_i)`. Prove
`Φ_i f=(s_i f)Φ_i` and
`Φ_i²=(t r_i-1)(r_i-t)/(r_i-1)²`, together with braid identities.
If `ξ_i/ξ_j∉{1,t,t⁻¹}` for every `i≠j`, prove the principal series is
irreducible using its distinct lattice weights and invertible intertwiners.
This is a stated sufficient regular locus, not a full reducibility criterion.
Reducibility at
resonant characters is not classified in this first roadmap. Use the
Bernstein rank-one calculation, not DAHA nonsymmetric polynomials.
(Macdonald §§4.2–4.3, with the localized rank-one calculation supplied here.)
*Needs:* §§1.2–1.3; native tensor products / scalar extension.

## Ownership and source translation

Main TypeAHeckeAlgebras owns the finite Hecke tower, Specht modules, traces,
Jucys–Murphy elements and positive quotients; none is reproposed here.
SmoothRepresentationsOfLocalGroups SR.1.5 owns the generic lattice extension,
Bernstein/PBW and centre. This roadmap owns their GLₙ normalization adapters,
Laurent action, localized intertwiners and generic affine principal-series model. DoubleAffineHeckeAlgebras
consumes §§1.1–1.3. There is no incoming Macdonald or DAHA dependency. The SR.1.5 generic
construction is an incoming supplier, and is distinguished from its p-adic
specialization; this roadmap does not import SR.4 spherical comparisons.
Macdonald's 2003 notation H uses the affine group W and Y-lattice; the
X-lattice here is obtained by his dual-root-data correspondence, followed by
the explicit GLₙ central extension. The source is not claimed to state our
literal GLₙ presentation without these adapters.

## References

- I. G. Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials*, Cambridge
  Tracts in Mathematics157, Cambridge University Press, 2003, Chapters2–4;
  §4.1 (4.1.3) for the affine basis, §4.2 (4.2.7)–(4.2.8) for the
  Bernstein decomposition/relation, §4.3 (4.3.1)–(4.3.3), pp. 62–63,
  for finite induction/action; (4.3.10)–(4.3.11), pp. 64–65, for the
  distinct affine basic representation and its independence proof.
- Main TypeAHeckeAlgebras §1.1, the native finite normalization and basis.

## Native target boundaries

The affine quotient of SR.1.5 is a roadmap target, not an implemented
carrier at the pinned library. Faithfulness, centre, principal series and
localized intertwiners therefore remain targets in this README until it is
constructed. The native file states the polynomial operator goals on existing
carriers; its `sorry` goals are specifications, not proved results.

## Credits

Jin-Cheng Guu; the sol 6.1-assisted original roadmap campaign;
AI-assisted follow-up; the Macdonald textbook cited above.
