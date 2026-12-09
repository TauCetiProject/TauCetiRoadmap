# Roadmap: DAHA quantum invariants of torus knots and iterated cables

Construct DAHA torus-knot evaluations and their stable type-A refinements,
then prove their colored Jones/HOMFLY comparisons through explicit skein
and cabling formulas. The geometric branch constructs the Hilbert-scheme
representation needed for the refined tableau formulas. General affine
Hecke and p-adic representation theory are consumed foundations, not new
targets of this roadmap.

## Conventions and existing owners

Use generic characteristic-zero parameters, initially `K=ℂ(q,t)`, with
specified extensions when fractional powers are required. Retain a separate
quantum-group parameter and prove its comparison. Specialization uses
regular integral/rational coefficient models, not a field map that identifies
the algebraically independent q and t.
DoubleAffineHeckeAlgebras supplies the cyclic GL_N presentation, normalized
Y operators, polynomial action, symmetric corner and evaluation comparison;
MacdonaldPolynomials supplies P, integral J and stable symmetric functions
through SchurWeyl. Keep GL_N's determinant direction. Root type A_(N−1)
and spherical sl₂ require separate lattice/central-character adapters;
the GL_1 quantum torus is not the sl₂ DAHA.

DiagrammaticCoherence §§7–8 supplies framed tangles, ribbon evaluation,
closure and scalar normalization. GenericQuantumGroupTensorCategories
§§1.1–1.2 supplies the type-A quantum module model, braiding, twist and
quantum dimensions. Construct the torus skein quotient, cabling operators
and their DAHA comparison here; do not duplicate general tangle isotopy
or quantum-group reconstruction. TensorProductAlgebrasAndKnotHomology
§§8–9 owns its categorified tangle functors and homology comparisons.

For Cherednik's convention, a determinant-one matrix has first column
`(r,s)`, with gcd(r,s)=1; r,s can be negative or zero. For Gorsky–Neguț
and Samuelson the relevant column is the second. Right multiplication by
`[[0,1],[-1,0]]` converts the first column into the second. Prove the
corresponding Fourier/operator and parameter comparison separately;
the matrix identity alone does not identify their invariants.

Keep blackboard framing, zero-framing correction, reduced division by
the colored unknot and monomial normalization as separate operations.
Denominator nonvanishing and specialization regularity accompany every
division. Generic rational functions are not called integral polynomials
without a proved normalization/integrality theorem.

## Layer 1: torus operators and normalized DAHA evaluation

### 1.1 Matrix slopes and the spherical action

Complete every primitive integral slope to an SL₂(ℤ) matrix and prove
the stabilizer description for two completions. The native
`primitive_completion` and `same_column_stabilizer` state these targets.
Construct the elementary DAHA automorphisms and their inverses on the
supplied presentation. Check the braid/central relations and whether a
central action is trivial on the specified spherical corner or only inner
on the full algebra. Construct the resulting action at the level actually
needed for the invariant, rather than assuming an honest SL₂ action on
every full DAHA model.

For a symmetric color P_λ, prove that the slope stabilizer fixes the
appropriate X- or Y-polynomial. Combine this with the central/lift check
to prove independence of the chosen completion. Translate normalized Y
and evaluation points from the supplier to each source's conventions.
Source: Cherednik §2.1; Gorsky–Neguț §2.4, Definition/Proposition 2.5;
Samuelson Definition 5.5 and Lemma 5.6. *Needs:*
DoubleAffineHeckeAlgebras §§1.1–1.2, 2.2, 3.1; native integral matrices.

### 1.2 Evaluation and polynomiality

In the root-data convention define
`JD_(r,s)(b)=ev(γ̃_(r,s)(P_b))/P_b(q^(-ρ_k))`.
Define ev by the polynomial representation acting on 1 followed by the
supplied evaluation point. Prove the generic color denominator nonzero,
completion/lift independence and regularity of the relevant normalized
specializations. Construct the reduced/hat normalization only after
proving the required minimum monomials and integral Laurent support.

For type-A iterated links use integral J colors and the selected component
or least-common-multiple normalization of Cherednik–Danilenko. Prove its
integrality and isotopy symmetries with their stated hypotheses. Retain the graph
reductions with r=1, the initial slope transposition when the second graph
is empty, simultaneous mirror/conjugation, and the equal path-parity
condition of (4.31). Color exchange requires (4.32); it is not unconditional.
The least-common-multiple/min normalization has no asserted general
quantum-invariant interpretation (the discussion after (4.35)). Keep
unreduced outputs rational where the source does: Morton–Samuelson
Remark 7.19 does not assert generic polynomiality in their skein
normalization. Source: Cherednik (2.1); Cherednik–Danilenko Theorems
4.2–4.3 and 5.1. *Needs:* 1.1, supplied principal evaluation and integral
Macdonald forms; denominator and support proofs constructed here.

## Layer 2: stable type-A invariants and skein comparisons

### 2.1 Stabilization and normalization adapters

Following Gorsky–Neguț, form `P_(n,m)^(λ,N)=ev_N(P_(n,m)^(λ,N)·1)`
from their second-column spherical operator. Construct the degreewise
stable symmetric-function representation and evaluation vector v(u),
with `u=t^N`. The stable ring is the degreewise bounded inverse limit;
arbitrary inverse-limit series require its explicitly specified completion.
Prove the rescaling of the vertical operators in (20), compatibility
with setting x_N=0 and the finite/stable evaluation identity (19)/(23).
Construct the central character of the elliptic Hall action; the suppressed
central factor in their §3.3 is not discarded in an algebra presentation.

Prove stabilization and uniqueness for all sufficiently large N. The
native `stable_specializations_unique` gives the distinct-point polynomial
uniqueness ingredient; one numerical rank does not prove existence or
completeness. In Cherednik–Danilenko notation `a=−t^(m+1)`, while
Gorsky–Neguț and Morton–Samuelson use `u=t^N`; identify N=m+1 and
a=−u with the color and monomial factors retained. Source:
Gorsky–Neguț Proposition 3.1 and §3.4; Cherednik–Danilenko Theorem 5.1;
Morton–Samuelson Theorem 7.4 and Remark 7.5.
*Needs:* 1.1–1.2, SchurWeyl's stable ring and the supplied Macdonald basis.

### 2.2 Torus HOMFLY skein and the elliptic Hall algebra

Construct the framed HOMFLY skein of T²×[0,1] and its annular/solid-torus
module over a coefficient localization where `s^d−s^(-d)` is invertible
for every positive d. Curves decorated by power sums define P_x for
nonzero integral x. Prove global switching/smoothing
`[P_x,P_y]=(s^det(x,y)−s^(-det(x,y)))P_(x+y)`, including the zero
determinant case, taking P_0=0 when needed in this displayed identity. Prove the resulting
presentation and the annular module action, with colors and orientations
recorded. Generic finite Hecke symmetrizers are supplied, not rebuilt.

Construct the source's fixed-central-character elliptic Hall presentation
and prove its `q=t=s^(-2)` specialization is the torus skein algebra.
Use `w_x=(q^(d(x)/2)−q^(-d(x)/2))u_x` and verify both graded and
SL₂ comparisons. Prove the regular specialization of θ_x/α₁ by the
limiting coefficient calculation; substituting into a 0/0 expression is
not a valid proof. Source: Morton–Samuelson Theorems 1–2, §4 module
formulas, Lemma 5.4 and Theorem 5.6. *Needs:* 1.1, native lattice
determinants; DiagrammaticCoherence's framed geometry; the new skein,
Hall and coefficient-localization constructions. The Hall quotient used
here and the central extension acting on Hilbert-scheme K-theory are
compared on the required positive/slope operators with their central
characters; they are not silently identified as full algebras.

### 2.3 Colored torus knots and iterated cabling

Represent an iterated cable by a finite ordered sequence of primitive
slopes and a specified longitude/framing convention. Construct the
cabling maps on annular symmetric functions, compose them in their
actual order and prove the framed geometric comparison. Compare the
evaluations in Morton–Samuelson Theorem 7.4:
`J^E|_(q=t=s^(-2),u=v²)` equals colored HOMFLY up to the explicit
v/s monomial, and `u^•J^E|_(u=t^N)` equals the finite-rank DAHA
evaluation up to the explicit q/t monomial. Determine those factors by
degree and framing, then compare the chosen reduced normalizations.
Do not replace them by an unspecified equivalence up to normalization.

For sl₂ separately construct Samuelson's spherical/sign-module and
modified Kauffman-skein model, its cabling maps and evaluation. Prove
Theorem 5.8 at `t_Sam=−q_Sam²`. His Remark 4.3 gives
`q_Cher^(1/2)=q_Sam²`, `t_Cher^(1/2)=t_Sam`, color b=n−1 and
unknot value `(-1)^(n−1)(q_Sam^(2n)−q_Sam^(-2n))/(q_Sam²−q_Sam^(-2))`.
The square-root/sign and framing adapters are proof obligations; this
specialization is not literally t=q in the supplier's GL_N notation.

Use the supplied ribbon RT evaluation and the quantum dimension/twist
to compare the resulting reduced invariant with the type-A quantum-group
invariant. Cherednik §2.1 and Proposition 2.3 establish the type-A
torus comparison; Morton–Samuelson supplies the colored iterated-cable
HOMFLY route. A blanket coincidence for every root system or every knot
is not asserted. *Needs:* 1.1–2.2; GenericQuantumGroupTensorCategories
§§1.1–1.2; DiagrammaticCoherence §§7–8. Presentation independence
retains the source's proved cabling/isotopy symmetries rather than assuming
all cable descriptions equivalent without a theorem.

## Layer 3: Hilbert-scheme representation and refined formulas

### 3.1 Equivariant K-theory and geometric operators

Consume the Hilbert/Quot representability and universal-family framework
of SchemeAndStackFoundations §4.14, retaining its projectivity/flatness
hypotheses. Construct Hilb_d(ℂ²) as the open locus of the projective
compactification representing length-d subschemes supported in ℂ²; prove
its universal quotient, smoothness and tautological rank-d bundle. Construct
the two-dimensional torus action and partition-indexed fixed points. Construct the required equivariant coherent K₀/G₀, localization
in torus characters, fixed-point Euler factors and proper correspondence
push/pull maps. SchemeKTheoryOperations supplies ordinary scheme
K-theory/perfect-complex functoriality under its stated hypotheses;
equivariant localization and Hilbert/flag schemes are new obligations
here. EllipticKTheory of curves does not supply the elliptic Hall algebra.

Build the flag Hilbert correspondences and their line bundles. Prove
the actual class/correspondence formula for the operator, including its
normalizing constant; the flag Hilbert scheme is not merely an iteration
of Nakajima correspondences with an unchanged fundamental class.
Prove the representation and its comparison with the completed
Macdonald representation, with its central character and grading.
Source: Gorsky–Neguț §4.1–4.4, Theorems 4.1–4.2 and (31)–(37).
*Needs:* 2.1, scheme/perfect-complex foundations and the equivariant
geometric constructions just specified. This branch requires substantial
new infrastructure; it is not a claim that all tools already exist.

### 3.2 Refined tableau formula and duality

Construct the modified-Macdonald/plethystic adapter and the exterior
tautological class `Λ(u)=Σ_i(-u)^i[Λ^i T]`. Prove the matrix-coefficient
identity (39), including the change
`P̃_(n,m)^λ(u,q,t)=(-q)^(-n|λ|)P_(n,m)^λ(u,q,t^(-1))` in (40).
Derive the uncolored standard-Young-tableau sum of Theorem 1.1 and
the colored matrix-coefficient algorithm from (37)–(41), checking
diagram orientation, box weights and floors. Apparent poles in tableau
terms require cancellation or a proved formal-residue regularization
before substituting box weights; an identically zero denominator is not
inverted. Compare the regularized sum with the ordered residue formula
of §4.6 rather than declaring every displayed factor nonzero.
Prove the reduced transposed-color duality of §4.5 with its monomial
factor. These are proved source results, although §2.5 labels their
earlier formulations as conjectures.

Parking/Dyck interpretations require separate shuffle/combinatorial
theorems and q/t adapters. Gorsky–Neguț's §6 conjectures are not
unconditionally promoted from the tableau formula. The identification
with Khovanov–Rozansky homology or plane-curve Hilbert-series invariants
requires separately checked comparison theorems and is beyond this
roadmap's claimed endpoints. *Needs:* 3.1 and supplied stable Macdonald
bases; new modified normalization and tableaux/plethystic adapters.

## Checks and boundaries

- Primitive slopes (1,0), (0,1), (2,3) and negative mirrors detect column,
  inverse and orientation conventions. Complete matrices and their
  stabilizer differences are checked before invariant calculations.
- The colored unknot distinguishes reduced value 1 from the unreduced
  quantum dimension; a framing twist contributes the supplied twist scalar.
- Reversing the order of two cabling maps is not assumed harmless.
  Trefoil and its (2,5)/(2,−5) cables provide Samuelson's framing checks.
- Low-degree stable specializations and tableaux detect omitted central
  rescalings and q/t inversions. Finite checks do not prove stabilization.

## Native targets and ownership

Suggested.lean uses native integral matrices, determinants and polynomials
for slope completion, stabilizers and stable specialization uniqueness.
Complete spherical-action, skein, completed-representation and equivariant
K-theory carriers are constructed by the stated layers; they are not
presumed existing declarations at a library pin. All native `sorry` goals
are specifications. No theorem proof or full geometric implementation is
claimed by the roadmap.

The hard open suppliers are DoubleAffineHeckeAlgebras and
GenericQuantumGroupTensorCategories. The Macdonald and affine-polynomial
inputs arrive through the former's existing one-direction dependencies.
General RT/coherence, scheme K-theory and stable symmetric functions
retain their main owners. Homology and broad parking/shuffle comparisons
retain their separate owners and do not create reverse dependencies.

## References and authorship

- I. Cherednik, *Jones polynomials of torus knots via DAHA*,
  arXiv:1111.6195, §§2.1/2.4 and Proposition 2.3.
- E. Gorsky and A. Neguț, *Refined knot invariants and Hilbert schemes*,
  arXiv:1304.3328v3, Theorem 1.1, §§2.4–2.5, 3–4.
- H. Morton and P. Samuelson, *The HOMFLYPT skein algebra of the torus
  and the elliptic Hall algebra*, arXiv:1410.0859v2, Theorems 1–4,
  5.6/7.4 and Remark 7.19.
- P. Samuelson, *Iterated torus knots and double affine Hecke algebras*,
  arXiv:1408.0483v4, Remark 4.3, Definitions 5.5/5.7 and Theorem 5.8.
- I. Cherednik and I. Danilenko, *DAHA approach to iterated torus links*,
  arXiv:1509.08351v3, Theorems 4.2–4.3/5.1 and §5.4.

Jin-Cheng Guu selected the scope, extending the original **sol 6.1**
roadmap campaign. Follow-up drafting is AI-assisted and checked against
the owner's textbooks and the papers credited above. Result authors
retain the mathematical source credit.
