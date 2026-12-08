# Roadmap: finite Gelfand pairs, spherical functions and zonal polynomials

**Summary.** Relate commutative double-coset convolution to multiplicity-free
finite-group representations, then construct the spherical functions of
(S_(2n),H_n) and identify the resulting zonal polynomials with integral Jack
functions at α=2. Ordinary character theory and symmetric-function foundations
are consumed from their existing owners.

## Conventions

G is finite and K≤G. Algebraic equivalences use an algebraically closed field
of characteristic zero; spherical positivity and conjugate orthogonality use C.
Representations are native `Representation k G V`, with finite-dimensional V.
Define normalized convolution

`(f⋆g)(x)=|G|^{-1}Σ_y f(xy^{-1})g(y)`.

For bi-K-invariant functions the identity is `(|G|/|K|)1_K`, not 1_K. Macdonald
VII.1 uses unnormalized group-algebra convolution; the map f↦f/|G| is the
algebra isomorphism from this normalized convention to his. Keep this adapter
when importing his idempotents. The invariant subspace is `Representation.invariants (ρ.comp K.subtype : Representation k K V)`.

## Layer 1: double-coset algebra and the multiplicity-free criterion

### 1.1 Convolution and corner algebra

Consume SmoothRepresentationsOfLocalGroups SR.1.2 `permutation-hecke-algebra`
and `hecke-ring-comparison` at the finite discrete group. Own the explicit
normalized finite-function adapter: its identity and comparison with e_K C[G] e_K,
where e_K=|K|^{-1}Σ_{k∈K}k. Prove the appropriate opposite-endomorphism
comparison with End_G(Ind_K^G1), specifying left modules and composition order.
Derive the elementary convolution laws through the supplied algebra; do not
reconstruct its general Hecke/endomorphism theorem. No commutativity is assumed
to erase an opposite before proving the criterion.
(Macdonald VII.1, pp388–390.) *Needs:* CharacterTheory Maschke/Schur;
InductionRestriction induction and Frobenius reciprocity; the two SR.1.2
Hecke comparisons; native finite sums,
subgroups, group algebras and invariant submodules.

### 1.2 Three equivalent Gelfand conditions

Prove: the double-coset algebra is commutative iff Ind_K^G1 is
multiplicity-free iff dim(V^K)≤1 for every irreducible V. Name the coefficient
and semisimplicity hypotheses; this is not a modular statement. Prove the
Gelfand trick: if inversion preserves every K-double coset, the algebra is
commutative. The inversion criterion is sufficient, not an asserted necessary
condition. (VII.1, (1.1)–(1.3).) *Needs:* §1.1; ordinary irreducible
decomposition, Schur and Frobenius reciprocity from the existing suppliers.

### 1.3 Spherical basis and Fourier inversion

For each spherical irreducible π set
`ω_π(g)=|K|^{-1}Σ_{k∈K}χ_π(gk)`.
Prove ω_π(e)=1, bi-invariance, its unit K-fixed matrix-coefficient expression,
orthogonality `⟨ω_π,ω_ρ⟩_G=δ_{πρ}/dim π`, and
`ω_π⋆ω_ρ=δ_{πρ}ω_π/(dim π)`. Thus `(dim π)ω_π` are the primitive
idempotents in our normalized convention. Prove spherical Fourier inversion
and its double-coset Plancherel weights. (VII.1, (1.4)–(1.10), after the
convolution adapter.) *Needs:* §1.2; CharacterTheory character orthogonality
and invariant Hermitian forms over C.

### Examples

K=G gives the one-dimensional constant algebra and identity1. K={e} gives
the group algebra and is Gelfand exactly when G is abelian. For a nonabelian
G this prevents conflating class functions with double-coset functions.
For G=C_2,K={e}, ω_triv=1 and ω_sign=sign satisfy ω⋆ω=ω.

## Layer 2: the perfect-matching pair

### 2.1 The subgroup and double-coset type

Let G=S_(2n), K=H_n the stabilizer of the standard perfect matching
{(1,2),(3,4),…}; equivalently the centralizer of its fixed-point-free
involution. Prove |H_n|=2^n n!, and classify H_n-double cosets by μ⊢n using
the alternating red/blue cycles of the union of the standard and transported
matchings. A cycle of length2r contributes a part r, including coincident
matching edges as the r=1 case. Prove inversion preserves this type, hence
the pair is Gelfand. For z_μ=∏r^{m_r}m_r!, prove

`|H_ng_μH_n|=2^{2n-ℓ(μ)}(n!)²/z_μ`,
`|H_ng_μH_n/H_n|=2^{n-ℓ(μ)}n!/z_μ`.

(Macdonald VII.2, (2.1)–(2.3), pp401–402.) *Needs:* §1.2; native
permutations/partitions, matching orbit-stabilizer and the owned graph adapter.
The wreath-product group description is used only for H_n; general
wreath-product character/PSH theory remains with open #4565.

### 2.2 The permutation representation

Prove `Ind_(H_n)^(S_(2n))1 ≅ ⊕_(λ⊢n) S^(2λ)`, each summand once, by
Frobenius characteristic `h_n[h_2]=Σ_(λ⊢n)s_(2λ)`. Here 2λ doubles row
lengths; it is not λ∪λ nor a transpose. Consume the supplied Specht
classification, Frobenius characteristic, cycle-index/plethysm identities;
own their perfect-matching action and subgroup-induction comparison. Do not
reprove the general plethystic identity under a new owner. Deduce the K-fixed
dimension1 for shapes2λ and0 for the others. (VII.2, (2.4)–(2.6);
I.7 Example4 and I.8 Examples5,6(a).) *Needs:* §2.1; SchurWeyl Layers4–6,
§§7.5–7.6; SymmetricFunctions §§4.3–4.5,4.7; InductionRestriction.

## Layer 3: the zonal characteristic and Jack comparison

### 3.1 Exact normalization

Let ω_λ be the spherical function attached to S^(2λ) and g_μ a representative
of coset type μ. Define

`Z_λ=Σ_(μ⊢n) (2^{n-ℓ(μ)}n!/z_μ)ω_λ(g_μ)p_μ`.

Prove this equals |H_n|^{-1}ch'(ω_λ) in Macdonald's characteristic map;
construct its graded induction product separately from fixed-degree
convolution. The ch' isomorphism sends his averaging basis φ_μ to p_μ,
and the isometry has the factor |H_n|^{-1}. Never identify this induction
product with ⋆. Prove rational spherical values and integral Z power-sum
coefficients by the spherical eigenvalue/algebraic-integer argument.
(VII.2, (2.7)–(2.14), pp403–405.) *Needs:* §§1.3,2.1–2.2;
SchurWeyl/SymmetricFunctions stable graded ring and power-sum basis.

### 3.2 Integral Jack functions at α=2

Using ⟨p_μ,p_ν⟩_2=δ_{μν}2^{ℓ(μ)}z_μ, prove
`⟨Z_λ,Z_ρ⟩_2=δ_{λρ}(2n)!/dim S^(2λ)`.
Establish the dominance-leading coefficient of Z_λ using the matching
characteristic and the dual complete/monomial bases. Compare with the unique
Jack basis supplied by MacdonaldPolynomials §3.1 to prove

`Z_λ=J_λ^(2)=∏_(s∈λ)(2a(s)+l(s)+1) P_λ^(2)`.

Use the Specht hook formula to identify the norm with the hook product
h(2λ)=∏_(s∈λ)(2a+l+1)(2a+l+2); the norm proof does not require the
downstream DAHA stable norm theorem. (VII.2, (2.15)–(2.22), pp406–408;
VI.10 for the consumed Jack convention.) *Needs:* §3.1; MacdonaldPolynomials
§3.1; SchurWeyl Layer5 hook-length formula.

### Examples

n=1: Z_(1)=p_1. n=2: coset counts are1 and2,
`Z_(2)=p_1²+2p_2`, `Z_(1,1)=p_1²-p_2`; their norms are24 and12.
S_4 Specht dimensions for shapes(4),(2,2) are1,2, so the norm formula agrees.
These examples check the powers of2 and distinguish integral J from monic P.

## Ownership and dependencies

Existing CharacterTheory and InductionRestriction own ordinary/modular finite
group representation foundations; SchurWeyl owns Specht modules, character
tables, hooks and Frobenius characteristic; SymmetricFunctions owns the bases
and plethysm. Open SymmetricGroupBlocks #3512 owns modular symmetric-group
blocks, outside the characteristic-zero pair here. The general Hecke/permutation algebra remains with SR.1.2. This roadmap owns
the finite normalized Gelfand/corner and spherical comparisons, perfect-matching double cosets,
the zonal characteristic and its α=2 Jack identification. It consumes
MacdonaldPolynomials §3.1; there is no reverse dependency or incoming DAHA
norm formula. Compact or locally compact spherical analysis is outside scope.

## References

- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.,1995,
  VII.1, pp388–400; VII.2, pp401–413, especially (2.1)–(2.22).
- J.-P. Serre, *Linear Representations of Finite Groups*, Springer,1977,
  Chapters2–3, ordinary character and induced-representation foundations,
  consumed through their existing roadmap owners.

## Supplier baseline and native statements

Roadmap suppliers were read at main commit `ee5214c45779e73a3a2f136fbff00bdb3e4561f0`. The elaboration baseline is
different: TauCetiRoadmap `0898bafcac6cb467e8f9775b52a8e06bd8201d92`, TauCeti
`2fd255d997f47c0b5d834ee416c7015d55444ce5`, Mathlib
`1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Lean 4.36.0-rc2.
An accepted roadmap target is not automatically an implemented declaration.
`Suggested.lean` gives actual definitions and statable goals on native carriers;
goals with `sorry` are specifications, not proved results. Elaboration is checked
on OD only, with the exact receipt recorded in the PR description.

## Authorship and sources

Scope and publication: **Jin-Cheng Guu (@jcguu95)**. This supplements the owner's
roadmap campaign originally drafted with **sol 6.1**; this supplement was prepared
with AI assistance and checked against the textbooks and papers listed below.
The sol 6.1 credit describes the campaign's recorded drafting provenance; it is
not an assertion about the runtime model of every subsequent revision. Mathematical
results are attributed to the textbook and paper authors.
