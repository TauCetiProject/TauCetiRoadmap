# Roadmap: finite Gelfand pairs, spherical functions and zonal polynomials

**Summary.** Relate commutative double-coset convolution to multiplicity-free
finite-group representations, then construct the spherical functions of
(S_(2n),H_n) and identify the resulting zonal polynomials with integral Jack
functions at α=2. Ordinary character theory and symmetric-function foundations
are consumed from their existing owners.

## Conventions

G is finite and K≤G. The semisimple multiplicity criterion uses an
algebraically closed field in which |G| is invertible; counting convolution
and the inversion criterion work over every field. Spherical positivity,
conjugate orthogonality and the zonal/Jack comparison use C.
Representations are native `Representation k G V`, with finite-dimensional V.
Define counting convolution `f*g=Σ_y f(xy⁻¹)g(y)` over any field.
`IsGelfandPair` means commutativity of this counting convolution. When
`(|G| : k)≠0`, define normalized convolution

`(f⋆g)(x)=|G|^{-1}Σ_y f(xy^{-1})g(y)`.

Over C the pairing is `⟨f,g⟩_G=|G|⁻¹Σ_x f(x)conj(g(x))`.
For normalized bi-K-invariant functions the identity is `(|G|/|K|)1_K`, rather than `1_K`. Macdonald
VII.1 uses unnormalized group-algebra convolution; the map f↦f/|G| is the
algebra isomorphism from this normalized convention to his. Keep this adapter
when importing his idempotents. The invariant subspace is `Representation.invariants (ρ.comp K.subtype : Representation k K V)`.

## Layer 1: double-coset algebra and the multiplicity-free criterion

### 1.1 Convolution and corner algebra

Consume SmoothRepresentationsOfLocalGroups SR.1.2 `permutation-hecke-algebra`
and `hecke-ring-comparison` at the finite discrete group. Own the explicit
normalized finite-function adapter: its identity and comparison with e_K C[G] e_K,
where `e_K=|K|⁻¹Σ_(k∈K)k`. Realize the induced left G-module as
functions on G/K. The explicit map is `F_f(φ)=φ⋆f`: right convolution
commutes with left translation and satisfies `F_f∘F_g=F_(g⋆f)`. Thus it
gives an algebra map to `End_G(Ind_K^G 1)^op`, via right multiplication
on the left group-algebra module `C[G]e_K`. Prove it is an isomorphism.
Derive the elementary convolution laws through the supplied algebra; do not
reconstruct its general Hecke/endomorphism theorem. No commutativity is assumed
to erase an opposite before proving the criterion.
(Macdonald VII.1, pp. 388–390.) *Needs:* CharacterTheory Layer 2 (Maschke/Schur);
InductionRestriction Layer 2 (induction and Frobenius reciprocity); the two SR.1.2
Hecke comparisons; native finite sums,
subgroups, group algebras and invariant submodules.

### 1.2 Three equivalent Gelfand conditions

Prove: the double-coset algebra is commutative iff Ind_K^G1 is
multiplicity-free iff dim(V^K)≤1 for every irreducible V. Name the coefficient
and semisimplicity hypotheses; this is not a modular statement. The native `gelfand_iff_fixed_dimension` states commutativity against the irreducible fixed-dimension condition.
Keep `gelfand_trick` as the algebraic general-field variant of the
locally compact criterion owned by SpecialFunctionsGroupModels §5.1. Over C,
prove our `IsGelfandPair` equals its predicate for the discrete topology and
Haar probability measure: all functions are continuous and compactly supported,
and `z=xy⁻¹` converts our convolution to `Σ_z f(z)g(z⁻¹x)/|G|`.
Prove the
Gelfand trick: if inversion preserves every K-double coset, the algebra is
commutative. The inversion criterion is sufficient, not an asserted necessary
condition. (VII.1, (1.1)–(1.3).) *Needs:* §1.1; ordinary irreducible
decomposition and Schur from CharacterTheory Layer 2; Frobenius reciprocity
from InductionRestriction Layer 2; SpecialFunctionsGroupModels §5.1 for the
complex comparison. `gelfand_iff_normalized` is the normalization sanity check for that
nonzero-order adapter.

### 1.3 Spherical basis and Fourier inversion

For each spherical irreducible π set
`ω_π(g)=|K|^{-1}Σ_{k∈K}χ_π(gk)`.
Our label uses `χ_π`, whereas Macdonald VII.1 (1.3) uses `conj(χ_π)`;
our `ω_π` is his function for the dual representation. For symmetric-group
representations these agree because the characters are real.
Prove `ω_π(e)=1`, bi-invariance, and `ω_π(g)=tr(π(g)P_K)`,
where `P_K=|K|⁻¹Σ_k π(k)` projects onto the fixed line,
orthogonality `⟨ω_π,ω_ρ⟩_G=δ_{πρ}/dim π`, and
`ω_π⋆ω_ρ=δ_{πρ}ω_π/(dim π)`. Thus `(dim π)ω_π` are the primitive
idempotents in our normalized convention. For bi-K-invariant f prove

`f=Σ_π (dim π)⟨f,ω_π⟩_G ω_π`,
`⟨f,f⟩_G=Σ_π (dim π)|⟨f,ω_π⟩_G|²`.

Over C these functions satisfy SpecialFunctionsGroupModels §5.2
`IsSphericalFunction` with the discrete topology and uniform probability
measure on K: `|K|⁻¹Σ_k ω_π(xky)=ω_π(x)ω_π(y)`. Its §5.3 owns the
compact fixed-unit-vector coefficient interpretation. Here the finite character
formula, primitive idempotents, inversion and Plancherel coefficients are new.

The coefficient is also `Σ_D (|D|/|G|)f(g_D)conj(ω_π(g_D))` over
double cosets D, which specifies the Plancherel weights. (VII.1, (1.4)–(1.10), after the
convolution adapter.) *Needs:* §1.2; CharacterTheory Layer 3 (character orthogonality); finite averaging
and trace of the projection `P_K`. No positive invariant form is assumed from
a supplier that does not provide it.

### Examples

`K=G` gives the one-dimensional constant algebra and identity 1. `K={e}` gives
the group algebra and is Gelfand exactly when G is abelian. For a nonabelian
G this prevents conflating class functions with double-coset functions.
For `G=C_2`, `K={e}`, `ω_triv=1` and `ω_sign=sign` satisfy `ω⋆ω=ω`.

## Layer 2: the perfect-matching pair

### 2.1 The subgroup and double-coset type

Let G=S_(2n), K=H_n the stabilizer of the standard perfect matching
{(1,2),(3,4),…}; equivalently the centralizer of its fixed-point-free
involution. Read `|H_n|=2^n n!` from `Equiv.Perm.nat_card_centralizer`
with cycle type `2ⁿ`, and classify H_n-double cosets by μ⊢n using
the alternating red/blue cycles of an owned two-coloured union multigraph:
each vertex has one edge of each colour, coming from the standard and
transported matchings. Coincident edges remain distinct, so the components
are even cycles, including two-edge cycles; a simple graph would lose this case. A cycle of length 2r contributes a part r, including coincident
matching edges as the r=1 case. Prove inversion preserves this type, hence
the pair is Gelfand. For `z_μ=∏_r r^(m_r)m_r!`, prove

`|H_ng_μH_n|=2^{2n-ℓ(μ)}(n!)²/z_μ`,
`|H_ng_μH_n/H_n|=2^{n-ℓ(μ)}n!/z_μ`.

(Macdonald VII.2, (2.1)–(2.3), pp. 401–402.) *Needs:* §1.2; native
permutations/partitions, `Equiv.Perm.nat_card_centralizer`, matching
orbit-stabilizer and the two-coloured union multigraph just defined.
`matching_isGelfandPair` and `card_doubleCosets` state the native targets.
The wreath-product group description is used only for H_n; general
wreath-product character/PSH theory remains with PSHAlgebras (wreath-product character and characteristic maps).

### 2.2 The permutation representation

Prove `Ind_(H_n)^(S_(2n))1 ≅ ⊕_(λ⊢n) S^(2λ)`, each summand once, by
Frobenius characteristic `h_n[h_2]=Σ_(λ⊢n)s_(2λ)`. Here 2λ doubles row
lengths; it is not λ∪λ nor a transpose. Consume the supplied Specht
classification, Frobenius characteristic, cycle-index/plethysm identities;
own their perfect-matching action and subgroup-induction comparison. Do not
reprove the general plethystic identity under a new owner. Deduce the K-fixed
dimension 1 for shapes 2λ and 0 for the others. (VII.2, (2.4)–(2.6);
I.7 Example 4 (printed 117) identifies the induced characteristic;
I.8 Example 5 (printed 138) gives the wreath-product cycle indicator;
I.8 Example 6(a) (printed 138) gives the even-row Schur expansion, derived
from I.5 Example 5(a) (printed 77).) *Needs:* §2.1; SchurWeyl Layers 4–6,
§§7.5–7.6; SymmetricFunctions §§4.3–4.5,4.7; InductionRestriction Layer 2.
`matching_specht_fixed_dimension` states the native multiplicities: a Specht
module has a one-dimensional fixed space exactly when all row lengths are even.

## Layer 3: the zonal characteristic and Jack comparison

### 3.1 Exact normalization

Let ω_λ be the spherical function attached to S^(2λ) and g_μ a representative
of coset type μ. Define

`Z_λ=Σ_(μ⊢n) (2^{n-ℓ(μ)}n!/z_μ)ω_λ(g_μ)p_μ`.

Define `ch'(f)=Σ_(g∈S_(2n)) f(g)p_(type(g))`, where type is the
coset type of §2.1. Set `φ_μ=1_(H_n g_μ H_n)/|H_n g_μ H_n|`, so
`ch'(φ_μ)=p_μ`. Prove the displayed Z equals `|H_n|⁻¹ch'(ω_λ)`;
construct its graded induction product separately from fixed-degree
convolution. Prove that `|H_n|⁻¹ch'` is an isometry on the bi-`H_n`-invariant functions from Macdonald’s counting pairing
`Σ_g f(g)conj(h(g))` onto degree n with target form
`⟨p_μ,p_ν⟩_2=δ_(μν)2^(ℓ(μ))z_μ` (as in §3.2). For our probability pairing its squared norm is
`(2n)!⟨f,f⟩_G`; keep this factor explicit. Never identify this induction
product with ⋆. Prove rational spherical values and integral Z power-sum
coefficients by the spherical eigenvalue/algebraic-integer argument.
(VII.2, (2.7)–(2.14), pp. 403–405.) *Needs:* §§1.3,2.1–2.2;
SchurWeyl/SymmetricFunctions stable graded ring and power-sum basis.

### 3.2 Integral Jack functions at α=2

Using `⟨p_μ,p_ν⟩_2=δ_(μν)2^(ℓ(μ))z_μ`, prove
`⟨Z_λ,Z_ρ⟩_2=δ_{λρ}(2n)!/dim S^(2λ)`.
Prove dominance triangularity and the exact leading coefficient:
`Z_λ=c_λ(2)m_λ+Σ_(μ<λ) d_(λμ)m_μ`,
`c_λ(2)=∏_(s∈λ)(2a(s)+l(s)+1)`. Use the matching characteristic and
the dual complete/monomial bases. Orthogonality and this triangularity
determine `Z_λ/c_λ(2)` as `P_λ^(2)` by the triangular Gram–Schmidt
argument, using positive definiteness at α=2 from MacdonaldPolynomials
§3.1. Own the uniqueness argument here: induct on dominance, compare
the lower coefficients with the already identified orthogonal P_μ, and
use their nonzero norms. This proves

`Z_λ=J_λ^(2)=∏_(s∈λ)(2a(s)+l(s)+1) P_λ^(2)`.

Use the Specht hook formula to identify the norm with the hook product
`h(2λ)=∏_(s∈λ)(2a+l+1)(2a+l+2)`; the norm proof does not require the
downstream DAHA stable norm theorem. (VII.2, (2.15)–(2.23), pp. 406–408;
VI.10 for the consumed Jack convention.) *Needs:* §3.1; MacdonaldPolynomials
§3.1; SchurWeyl Layer 5 hook-length formula.

### Examples

n=1: `Z_(1)=p_1`. n=2: coset counts are 1 and 2,
`Z_(2)=p_1²+2p_2`, `Z_(1,1)=p_1²-p_2`; their norms are 24 and 12.
S_4 Specht dimensions for shapes (4), (2,2) are 1, 2, so the norm formula agrees.
These examples check the powers of 2 and distinguish integral J from monic P.

## Ownership and dependencies

Existing CharacterTheory and InductionRestriction own ordinary/modular finite
group representation foundations; SchurWeyl owns Specht modules, character
tables, hooks and Frobenius characteristic; SymmetricFunctions owns the bases
and plethysm. SymmetricGroupBlocks (modular block theory) owns modular symmetric-group
blocks, outside the ordinary complex zonal scope here. The general Hecke/permutation algebra remains with SR.1.2. This roadmap owns
the finite normalized Gelfand/corner and spherical comparisons, perfect-matching double cosets,
the zonal characteristic and its α=2 Jack identification. It consumes
MacdonaldPolynomials §3.1; there is no reverse dependency or incoming DAHA
norm formula. SpecialFunctionsGroupModels §5.1 owns the complex locally compact
Gelfand predicate and anti-automorphism criterion; §1.2 identifies its finite
instance with ours. The general-field algebraic variant, multiplicity-free
comparison and finite spherical basis are the additional targets here.

## References

- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., 1995,
  VII.1, pp. 388–400; VII.2, pp. 401–413, especially (2.1)–(2.23).
- J.-P. Serre, *Linear Representations of Finite Groups*, Springer, 1977,
  Chapters 2–3, ordinary character and induced-representation foundations,
  consumed through their existing roadmap owners.

## Native target signatures

`Suggested.lean` defines `rawConvolution`, `convolution`, `BiInvariant` and
`IsGelfandPair` on native groups and fields. `convolution_biinvariant` is the
counting-convolution closure target of §1.1, which implies normalized closure; §§1.2 and 2.1–2.2 name the remaining theorem signatures.
These are unproved goals marked with `sorry`. The stable zonal/Jack equality
of §3.2 needs the stable ring of SchurWeyl §7.5, the Jack basis of
MacdonaldPolynomials §3.1 and the finite/stable characteristic comparison.

## Authorship and sources

Scope and publication: **Jin-Cheng Guu (@jcguu95)**. This supplements the owner's
roadmap campaign originally drafted with **sol 6.1**; this supplement was prepared
with AI assistance and checked against the textbooks listed under References.
The sol 6.1 credit describes the campaign's recorded drafting provenance; it is
not an assertion about the runtime model of every subsequent revision. Mathematical
results are attributed to the textbook and paper authors.
