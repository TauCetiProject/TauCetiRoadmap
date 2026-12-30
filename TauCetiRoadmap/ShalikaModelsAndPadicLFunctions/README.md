# Roadmap: Shalika models and standard p-adic L-functions for GL₂ₙ

**Summary.** For a cohomological cuspidal representation of GL₂ₙ over a totally real
field with a Shalika model, construct the signed periods that normalize its
twisted critical standard L-values. Use the Friedberg–Jacquet integral to compare
those values with cohomological evaluations on cycles for GLₙ × GLₙ. At a
spherical, parabolically ordinary refinement, the evaluations give a bounded
p-adic measure, with the moments at different critical integers related by
cyclotomic twists. For a spherical Shalika refinement that is non-Q-critical
at the chosen level, construct the admissible distribution and its
interpolation at all finite-order characters of the narrow p-ray tower.
Construct the étale family and its p-adic L-function at a strongly
non-Q-critical, H-regular point with a nonzero critical twist ramified
at every v | p and the stated tame test vectors.

AutomorphicFormsOnReductiveGroups supplies cuspidal representations and their
local factors as representations. AutomorphicLFunctionsAndLocalFactors supplies
the standard complex L-function and the unramified Satake convention.
ArithmeticLocallySymmetricSpaces supplies cohomology and Hecke correspondences.
LocallyAnalyticDistributions and PadicFamilies supply the distribution and
spectral machinery. Layer 0 develops the complex and arithmetic theory.
Layer 1 constructs the ordinary measure at a fixed representation and
Layer 2 constructs finite-slope distributions and varies them in families.

## Conventions

- Let F be totally real, d = [F:ℚ], n ≥ 1, G = Res_(F/ℚ) GL₂ₙ and
  H = Res_(F/ℚ)(GLₙ × GLₙ). The parabolic Q has Levi H, embedded block-diagonally.
  Use the top cuspidal degree t = d(n²+n−1) in the quotient by the real split
  centre used in the sources. The same degree is the dimension of the cycles for H.
- Use the standard L-function with centre 1/2 for unitary π. A critical index j
  denotes s = j+1/2 for the π under consideration. Keep the algebraic coefficient
  weight and the unitary and algebraic twists explicit. In the BDW convention a
  pure weight λ has λ_(σ,i)+λ_(σ,2n+1−i) = w and the Shalika character is
  η = η₀|·|^w. The sign of w in DJR is opposite in the corresponding formulation.
  Compare coefficient representations and their duals before transporting branching maps.
- Use an adelic additive character ψ trivial on F, with local conductor given
  by the inverse different for the trace character. Give the additive,
  multiplicative and quotient Haar measures explicitly. Normalize spherical
  vectors and local zeta integrals consistently with the standard L-factor.
- Use arithmetic reciprocity on the narrow ray class tower of §1.2.
  Write χ_cyc for the cyclotomic character on Γ_p and
  check its value on an ideal prime to p using the norm and arithmetic Frobenius.
  When comparing adelic characters with Γ_p-characters, use the same Artin map
  in the component labels, Gauss sums and zeta integrals.
- Fix compatible embeddings of the algebraic coefficient field into ℂ and
  ℂ_p. A period class specifies a line and an indeterminacy under change of
  basis. Formulas using actual periods use the corresponding choices of
  Shalika vectors, coefficient maps and cohomology generators. Keep the raw
  parahoric eigenvalue α_v apart from the integral eigenvalue α_v°.

## Layer 0: Shalika models, zeta integrals and arithmetic periods

### 0.1 The Shalika subgroup and its models

**Local and global models.** Write a Shalika element as u(X) diag(g,g), with
u(X) = (1 X; 0 1), and use the character η(det g)ψ(tr X). Construct the
semidirect product and the character from block multiplication and trace
invariance. For a local component π_v, use equivariant functionals
Hom_(S(F_v))(π_v, η_v ⊗ ψ_v) and their realization by matrix coefficients.
Prove local uniqueness in the characteristic-zero setting of the sources.
For a global cusp form, integrate against the inverse character on the
Shalika quotient modulo the centre and show that a nonzero functional gives
the model and factors into the local models. The centre acts consistently
because η^n = ω_π.

**The exterior-square criterion.** For cuspidal π and η as above, prove
the equivalence between a nonzero global Shalika model and a pole at s = 1
of L^S(s,π,∧²⊗η⁻¹), with S containing the ramified and infinite places.
Use the supplied unramified Satake factor for the exterior square. Build the
Jacquet–Shalika integral and the residue calculation that detects the Shalika
functional. Keep this exterior-square integral separate from the standard
L-integral of §0.2. The statement is Jacquet–Shalika, *Exterior square
L-functions*, Theorem 1, as recorded in GR Theorem 3.1.1. For local uniqueness
use Jacquet–Rallis and Nien for trivial η_v, as cited in GR Remark 3.8.2,
and Chen–Sun Theorem A for general η_v at every place.

*Needs:* AutomorphicFormsOnReductiveGroups §§3.4, 4.2; AutomorphicLFunctionsAndLocalFactors
§AL.4.1.1; Mathlib matrix blocks and trace.

**Check.** For n = 1 the local model reduces to the Whittaker model with the
central character and the exterior-square character after twisting by η⁻¹
is trivial.

### 0.2 Friedberg–Jacquet zeta integrals for the standard L-function

**Unfolding and local factors.** Over the quotient of H by its rational
points and by the adelic centre of G, integrate the cusp form against
|det h₁/det h₂|^(s−1/2) η(det h₂)⁻¹ χ(det h₁/det h₂). Unfold it through the
Shalika coefficient W using Fourier expansion. For decomposable W the local
integrals are
`∫_(GLₙ(F_v)) W_v(diag(g,1)) χ_v(det g) |det g|_v^(s−1/2) dg`.
Prove convergence in a right half-plane, Euler factorization with the chosen
measures, and agreement with the **existing** complex standard L-function.
At a finite unramified place compute the integral on the normalized
spherical vector. At a finite ramified place prove the local zeta-ideal
statement and the existence of a vector realizing the standard factor
for the stated local input. At a real place use the holomorphic quotient
by the standard local factor and its archimedean functional at a critical
point. Use Friedberg–Jacquet Propositions 2.3, 3.1 and 3.2, also stated in
GR Propositions 3.1.5 and 3.3.1 and §3.9. Deduce the character twist by twisting W_v
by χ_v ∘ det, and record the resulting Shalika character η_v χ_v².

*Needs:* §0.1; AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4, AL.2.4.1;
AdelicAlgebraicGroups §§2.2–2.3.

### 0.3 Rational structures, branching and signed periods

**Arithmeticity and periods.** Construct the semilinear Aut(ℂ)-action on
the finite Shalika model with the cyclotomic correction on ψ. Prove that
Galois conjugates of cohomological π admit the conjugate Shalika character
with the fixed additive character. Descend the finite model to ℚ(π,η).
Compare that rational model with the rational structure on the signed
top-degree cuspidal cohomology. Prove that each archimedean sign line is
one-dimensional and that the comparison period is well defined up to the
units of the coefficient field. Prove the Gauss-sum twist law for these
periods with the same additive character. Use GR Theorem 3.6.2 and Gan's
appendix for arithmeticity, GR §§3.7–3.8 (Lemma 3.8.1) for the rational structure, and
GR Definition–Proposition 4.2.1 and Theorem 5.2.1 for periods and twists.

**Critical coefficient maps and algebraicity.** In the dual-coefficient
convention of BDW, prove that
`Hom_H(V_λ^∨, N_(F/ℚ)(det₁^j det₂^(−w−j)))` has dimension one
exactly for the critical j and is zero otherwise. Compare the branching
criterion with criticality of the archimedean standard factors. Equip the
H-cycle with its orientation and evaluate after pullback and application of
the critical coefficient map. Prove the nonvanishing of the archimedean
cohomological functional by Sun's theorem, as used in GR §6.6 (Theorem 6.6.2). Identify
the cohomological pairing with the linear period of §0.2. Deduce the
Aut(ℂ)-equivariant algebraicity formula of GR Theorem 7.1.2, retaining the
signed rational period, archimedean period and n-th power of the Gauss
sum in GR's conventions. BDW Lemma 5.2 fixes the coefficient convention above.

**One archimedean normalization for all critical points.** For each
archimedean sign ε, use the same cohomology generator for all critical
indices j and finite-order twists χ of matching sign
ε = (χχ_cyc^jη)_∞. Use the critical branching functionals jointly
normalized as in BDW Definition 5.10. At the unipotent matrix
`(Iₙ Iₙ; 0 Iₙ)` the dual branching vectors evaluate to (−1)^(dnj) times
one common generator of the determinant-character line. The sign accounts
for the choice of ξ in BDW Definition 4.2 and Remark 5.13. Compare these
functionals with the normalized archimedean modular symbols. After division by
i^(−jnd) L(π_∞ ⊗ χ_∞, j+1/2), their evaluations on this generator are
one nonzero constant per sign, independent of j and χ. Rescale each
generator once to make this constant 1 and use it in the period
comparison defining Ω_π^ε. Use Sun Theorem 5.5 for nonvanishing and Jiang–Sun–Tian Theorem 3.12
for the period relation with its archimedean sign. Geng Theorem 8.6
identifies this local sign with det(w_n), where w_n is the antidiagonal
permutation matrix. BDW Proposition 5.14 gives the compensating
factor det(w_n)^(jd) for the change of branching law, yielding the
formula of BDW Theorem 5.17.

*Needs:* §0.2; ArithmeticLocallySymmetricSpaces §§ALS.0.12, ALS.5a.3, ALS.5b.5–ALS.5b.6;
PeriodsAndSpecialValues §§PS.0.3, PS.1.3.

## Layer 1: The measure at a fixed representation

### 1.1 Parahoric refinements and local test vectors

**Refinement and normalization.** At v | p use the parahoric J_v
given by reduction to Q, and the Hecke operator for
t_v = diag(ϖ_v Iₙ,Iₙ). Relate its action on the spherical principal series
to that on n-element Satake subsets. A Shalika Q-refinement is a
choice of nonzero U_v eigenvalue α_v with one-dimensional generalized
eigenspace in the J_v-fixed Shalika model and a generator W_v with
W_v(t_v^(−δ_v)) = 1, where δ_v is the local different exponent.
These are BDW Conditions 2.8 at p. For the spherical case of Conditions
2.8′, write π_v as normalized induction of unramified θ_(v,i), ordered
so θ_(v,i)θ_(v,n+i) = η_v for 1 ≤ i ≤ n. Require
α_v = q_v^(n²/2) ∏_(i>n) θ_(v,i)(ϖ_v) to have multiplicity one.
Prove that this opposition condition gives the required normalized
eigenline, using DJR Definition 3.5 and BDW Proposition 2.7. Track the weight scalar converting U_v to
U_v° on the integral lattice and prove that parabolic Q-ordinariness yields
the regular refinement of DJR Lemma 4.4. DJR §3 and §4.2 supply this route.

**Ramified-character integral.** Compute the local Friedberg–Jacquet
integral on the translated normalized refinement vector at conductor
β_v > 0. Reduce its support to the Iwahori in GLₙ and compute that
volume. Use **BDW Proposition 5.20(i) and Appendix A(2)** for the corrected
power of q_v in DJR Proposition 3.4. In the standard normalization of
BDW Theorem 6.23 the interpolation factor at such a place is
q_v^((nj+n(n−1)/2)β_v) α_v^(−β_v), after extracting the Gauss sum, different factor and measure constant
in BDW equations (6.22)–(6.23).

*Needs:* §§0.1–0.3; ArithmeticLocallySymmetricSpaces §§ALS.3.5, ALS.3.8;
AutomorphicLFunctionsAndLocalFactors §AL.4.1.1.

### 1.2 Automorphic cycles, integral evaluations and distribution relations

**Narrow ray class tower.** Set p^β = ∏_(v|p) v^β_v. Use the ray class
field of ClassFieldTheory §13.1 for the modulus with finite part p^β and
with every real place in its infinite part. Its Artin isomorphism
identifies the Galois group with Cl_F⁺(p^β), compatibly with reduction
in β. The kernel of Cl_F⁺(p^β) → Cl_F⁺ is the quotient of
(O_F/p^β)^× by the image of the totally positive units `O_F^{×,+}`.
Prove this by lifting residue classes to totally positive elements
prime to p and checking the ray equivalence. In the limit obtain
Γ_p = lim_β Cl_F⁺(p^β), the Galois group of the maximal abelian
extension unramified outside p and the real places, and the exact sequence

    1 → closure(O_F^{×,+}) → ∏_(v|p) O_v^× → Γ_p → Cl_F⁺ → 1.

Here the closure is taken under the diagonal embedding in the product
of local unit groups. The limit is unchanged by requiring every β_v ≥ 1.
Over ℚ the tower is (ℤ/p^mℤ)^×, via arithmetic Frobenius on ideals;
a character can distinguish the two signs in the limit.

**Cycles and finite evaluations.** Use level translates ξ t_p^β of the
H-cycle in the arithmetic quotient for G. Prove properness of the induced
map with the level intersection of DJR §2.1, and use compactly supported
pullback. Compute connected components via the two determinants using
strong approximation for SLₙ, with the direct determinant computation
when n = 1. In the determinant-ratio and second-determinant coordinates
identify the components with Cl_F⁺(p^β 𝔪) × Cl_F⁺(𝔪), for the auxiliary tame
ideal 𝔪 of DJR. Project the first factor to Cl_F⁺(p^β) and sum over the
second factor with weight η₀(y), as in DJR equations (34)–(36). Use local-system transport under ξ t_p^β,
the integral critical coefficient map and cap product with the component
fundamental class to define
`Ev_β^(j,η) : H_c^t(S_K,V_𝒪) → 𝒪[Cl_F⁺(p^β)]`.
Retain the trivialization and orientation when changing representatives.

**One-step trace identity.** Let every β_w ≥ 1 for w | p, and let β′
increase the exponent at v by one and leave the others fixed. Prove
`pr_(β′,β) Ev_β′ = Ev_β ∘ U_v°`. Compare the pull-push diagrams, the
lifts on components and the action on coefficients. The local coset
calculation uses the additive group of n by n residue matrices, rather
than a degree calculation on the determinant quotient alone. For a
simultaneous eigenclass, divide at level β by ∏_(v|p)(α_v°)^β_v and
take the projective system. With all α_v° units and an integral eigenclass
this gives a bounded measure. For a nonzero finite-slope eigenvalue the
same construction gives a functional on locally constant functions,
with its levelwise growth bound. Use DJR §§1.2–1.4 and 2.1–2.3,
especially Theorem 2.2 and equation (37).

*Needs:* §§0.3, 1.1; ArithmeticLocallySymmetricSpaces §§ALS.0.12, ALS.1.4,
ALS.3.5, ALS.3.8–ALS.3.9, ALS.5a.3; ClassFieldTheory §13.1;
AdelicAlgebraicGroups §4.2.

### 1.3 Manin relations and the interpolation theorem

**Twisting critical moments.** Normalize the integral branching maps on
the common generator of DJR equation (40), and prove the congruence
for the translated integral lattice in DJR Proposition 2.6.
Use the projection formula and passage to the limit to prove
`μ_(j+1) = χ_cyc · μ_j` on the Q-ordinary part for consecutive
critical indices. Thus untwisting by χ_cyc^j gives one measure
for the whole critical interval, with the sign components retained.
Source: DJR Theorem 2.3 and §2.4.

**Fixed-representation interpolation.** For cohomological cuspidal π with
a Shalika model, spherical at each v | p with the DJR Q-regular refinement,
compare the finite evaluation at a primitive χ ramified at every v | p
with the global linear period. Factor it by §0.2, using §1.1 at p,
finite test vectors away from p, and the signed period at infinity.
Recover the corrected DJR Theorem 4.7 for the fixed-index evaluations
and Theorem B for the measure under Q-ordinariness. Use BDW Appendix A(2)
for the change to their local factors and volume convention. In BDW
normalization the interpolation formula has the right side of
BDW equation (6.22) for these ramified characters, with the
period and branching choices identified as in BDW Proposition 5.12.
For an ordinary class, the bounded measure comes from §1.2; for the
Q-regular finite-slope construction of DJR retain the fixed-index
functionals on locally constant tests. Extension to a locally analytic
distribution at noncritical slope is supplied by Layer 2.

*Needs:* §§0.2–0.3, 1.1–1.2; LocallyAnalyticDistributions §§1.3, 3.1.

**Check.** On a test χ, multiplying the measure by χ_cyc replaces χ by
χχ_cyc. The adjacent-index formula must have that direction with the
chosen Artin map.

## Layer 2: Finite-slope distributions and Shalika families

### 2.1 Parahoric coefficient modules and classicality

**Coefficients and classicality.** Build the Q-weight space using
characters that factor through H(ℤ_p), and the d+1-dimensional pure
Q-weight component through a specified classical weight. Construct
locally analytic parabolic induction on J_p from the algebraic H-module
over an affinoid weight chart, its Banach radius pieces and distribution
duals. Use the open-cell factorization and the contracting
t_v action to define the compact controlling operator on cohomology;
prove finite-slope comparison across radii and pullback to a weight.
Use the actual cohomology with these coefficients, including its derived
change-of-weight spectral sequence. Prove the sufficient noncritical
slope criterion from parabolic BGG and the slope bound on its other
terms. For every v | p require
`e_v v_p(α_v°) < min_(σ|v)(1 + λ_(σ,n) − λ_(σ,n+1))`, where e_v is the
ramification index and α_v° = λ(t_v)α_v in BDW normalization. At a
fixed admissible level K, non-Q-criticality means that specialization is
an isomorphism on the generalized eigenspaces of compactly supported
cohomology in every degree. Strong non-Q-criticality requires this for
every admissible K and for both compactly supported and ordinary
cohomology. Use BDW §§3.1–3.4, Definitions 3.14–3.15 and Theorem 3.16,
and Barrera Salazar–Williams Theorem 4.4 and Remark 4.6.

*Needs:* §1.1; ArithmeticLocallySymmetricSpaces §§ALS.1.4, ALS.3.3, ALS.3.9;
LocallyAnalyticDistributions §§4.1–4.2; CompactOperators §§3.4, 4.3;
PadicFamilies §§2a.15–2a.17.

### 2.2 Interpolation of branching and distribution-valued evaluations

**One normalized branching line.** Realize the algebraic H-module by
a second induction and identify the common determinant-character line
on the diagonal GLₙ inside H. Evaluate the dual branching vectors at
the distinguished unipotent point, prove that they all generate the
same line, and choose one generator. Check the sign imposed by the
choice of ξ and prove equality with the DJR branching maps after matching
the normalization at one critical index. Sources: BDW Lemmas 5.7–5.8,
Definition 5.10, Proposition 5.12 and Remark 5.13.

**Evaluation in two directions.** For a test function on Γ_p, pull back to
each component of the cycle and apply the analytic determinant-ratio map
on the Q-open cell to form the induced coefficient function. Dualize and
apply §1.2 with distribution coefficients. Prove analytic dependence on
weight, covariance under the cycle stabilizer, the finite-level Hecke
compatibility and independence of the sufficiently deep cycle level
after normalization. At a classical weight the test χχ_cyc^j must
recover the corresponding critical coefficient evaluation, including
the sign and conductor normalization. Sources: BDW §§4, 6.1–6.4,
in particular Lemmas 6.10 and 6.18.

*Needs:* §§1.2, 2.1; LocallyAnalyticDistributions §§1.3, 3.3, 4.1–4.2.

### 2.3 Local factors at unramified characters

**Unramified local character at p.** Use the spherical refinement
of §1.1, ordered as in BDW Conditions 2.8′, and calculate its integral
for an unramified χ_v. The ratio of factors for the
selected block, for inducing characters θ_(v,i) and the ordering of
BDW Theorem 6.23, is

    ∏_(i=n+1)^(2n)
      (1 − θ_(v,i)(ϖ_v)⁻¹ χ_v(ϖ_v)⁻¹ q_v^(j−1/2)) /
      (1 − θ_(v,i)(ϖ_v) χ_v(ϖ_v) q_v^(−j−1/2)).

Use the local computation of Barrera Salazar–Dimitrov–Graham–Jorza–Williams
as stated in BDW Proposition 5.20(ii). Identify the denominator as
restoring the corresponding factors removed in L^(p), and retain the
remaining factors from the numerator. Formulate cancellations by the
meromorphic identity before any pointwise specialization where they
are needed. Treat mixed ramification across the places above p by taking
the appropriate formula at each place.

*Needs:* §§0.2, 1.1.

### 2.4 The noncritical finite-slope interpolation theorem

**Growth and evaluation.** For a fixed π and refinement satisfying
the Shalika-model and local hypotheses of §§0.1 and 1.1, choose an
admissible tame level and away-from-p test vectors as in BDW §2.6.
Assume the refinement is non-Q-critical at that level. Evaluate the unique
overconvergent lift of the signed period eigenclass in degree t by §2.2.
Prove admissibility of order
`h_p = v_p(∏_(v|p)(α_v°)^(e_v))`, where e_v is the ramification
index of F_v/ℚ_p. Use the contraction at the common p-adic radius and the
eigenclass equation, as in BDW Proposition 6.20. With the coefficient
embeddings, fixed complex periods and Haar measures of the source,
prove the interpolation identity

    i_p⁻¹(L_p(π̃)(χ χ_cyc^j))
      = A τ(χ_f)^n N_(F/ℚ)(𝔡)^(jn) (∏_(v|p) E_v(π̃,χ,j))
          · e_∞(π,χ,j) · L^(p)(π ⊗ χ,j+1/2) / Ω_π^ε.

Write δ_v for the exponent of the different at v. Use the volume
constant γ_(p𝔪) of BDW (5.16), computed in DJR (77) as
|Cl_F⁺(𝔪)| · |GLₙ(O_F/𝔪)| · |PGLₙ(O_F/𝔪)| ·
∏_(v|p) q_v^(−n²)|GLₙ(O_F/v)|. Equation (6.23) gives
`A = γ_(p𝔪) ∏_(v|p) q_v^n (q_v−1)^(−n) q_v^(−δ_v(n²+n)/2)`.
The global Gauss sum τ(χ_f) multiplies the ramified sums and the
unramified different factors from BDW Definition 5.19 and Theorem 5.22.
For c_v > 0 the ramified sum is the BDGJW §9.2 sum, with c_v the
conductor exponent of χ_v and multiplicative Haar volume 1 on O_v^×:

    τ(χ_v,ψ_v) = q_v^c_v (1−q_v⁻¹)
      ∫_(O_v^×) χ_v(uϖ_v^(−c_v−δ_v)) ψ_v(uϖ_v^(−c_v−δ_v)) d×u.

For c_v = 0 the local factor in the product is χ_v(ϖ_v)^(−δ_v),
including at places away from p. Away from p the sign of this exponent
is fixed by the substitution g = ϖ_v^(−δ_v)g′ in the normalized
Friedberg–Jacquet integral and agrees with the global Gauss sum in
DJR Theorem 4.7. For c_v > 0 the conversion to the unitary Gauss sum
of AutomorphicLFunctionsAndLocalFactors §AL.1.3.4 is

    τ(χ_v,ψ_v) = q_v^(c_v/2) χ_v(ϖ_v)^(−c_v−δ_v) 𝔤(χ_v⁻¹,ψ_v).

Indeed, on O_v^× the self-dual additive measure satisfies
`du = q_v^(−δ_v/2)(1−q_v⁻¹) d×u`. Pull the uniformizer value of χ_v
out of the integral and compare the resulting factor q_v^(c_v+δ_v/2)
with q_v^((c_v+δ_v)/2) in §AL.1.3.4.

**Comparison with Tate's epsilon factor.** For c_v > 0, let du be the
ψ_v-self-dual additive Haar measure, of volume q_v^(−δ_v/2) on O_v.
Use the Fourier kernel ψ_v(xy) in Tate's local functional equation.
AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 gives

    ε(s, χ_v⁻¹, ψ_v, du)
      = χ_v(ϖ_v)^(−c_v−δ_v) q_v^((1/2−s)(c_v+δ_v)) 𝔤(χ_v⁻¹,ψ_v)
      = q_v^(−s c_v+(1/2−s)δ_v) τ(χ_v,ψ_v).

Thus the value at s = 1/2 is q_v^(−c_v/2) τ(χ_v,ψ_v). At s = 0,
rescaling du to give O_v additive volume 1 gives
q_v^δ_v τ(χ_v,ψ_v), by linearity of the epsilon factor in the additive
measure. For the Deligne–Langlands interpretation take the rank-one Weil
character r with r ∘ rec_geom = χ_v⁻¹, where rec_geom sends ϖ_v to
geometric Frobenius. Equivalently r ∘ rec_arith = χ_v for the arithmetic
Artin map of ClassFieldTheory §7.1. The Weil epsilon factor of
`r ⊗ |·|^s`, with the chosen additive measure, is the Tate factor
displayed above with that measure. Use Deligne §§2.3, 3.3–3.4 and 4.1
for these identifications.

In the stated signed normalization,
e_∞(π,χ,j) = i^(−jnd) L(π_∞⊗χ_∞,j+1/2) and Ω_π^ε is the period of §0.3
for ε = (χχ_cyc^jη)_∞. The local interpolation
factors E_v, written e_v(π̃,χ,j) in BDW, are those of §§1.1 and 2.3.
Use BDW Theorem 6.23 for all finite-order χ unramified outside p∞ and
all critical j in its spherical setting. In the more general parahoric
setting of §1.1 use the ramified formula at ramified χ_v and require
the spherical condition of §2.3 at each v where χ_v is unramified, as in
BDW Proposition 5.20. Here the weaker all-ramified variant of BDW Remark
6.24 uses the unprimed Conditions 2.8. Compare with §1.3 on the ordinary overlap via the
signed finite evaluations in the common conductor range and their
compatible period choices.
Distinguish uniqueness on the cyclotomic quotient from uniqueness on
Γ_p. For h_p < #Crit(λ) use BDW Proposition 6.25 and the following
cyclotomic observation, with Leopoldt for the full group assertion.

*Needs:* §§0.3, 1.3, 2.1–2.3; LocallyAnalyticDistributions §§2.1–2.3, 3.3;
AutomorphicLFunctionsAndLocalFactors §§AL.1.3.4–AL.1.3.5;
ClassFieldTheory §7.1.

**Checks.** For F_v = ℚ_p, δ_v = 0, c_v = 1 and χ_v(p) = 1, the
conversion gives τ(χ_v,ψ_v) = √p 𝔤(χ_v⁻¹,ψ_v), the ordinary residue-field
Gauss sum of χ_v with additive character a ↦ ψ_v(a/p).

For n = 1, F = ℚ, t = 1 and α = p^(1/2)θ₂(p). The ramified
factor is p^(jβ)α^(−β), and the unramified factor is
(1−χ(p)⁻¹p^j/α)/(1−αχ(p)p^(−j−1)). The slope condition of §2.1 becomes
v_p(α°) < 1+λ₁−λ₂ for classical weight λ₁−λ₂+2, the bounds and
Euler-factor ratio of the GL₂ interpolation formula in unitary notation.

### 2.5 Étaleness and density of Shalika points

**The family through a classical point.** Construct the parabolic
eigenvariety from the compactly supported cohomology and the finite
slope blocks of §2.1. Use the Hecke algebra and levels of BDW §7 for Theorem 7.6. Strong non-Q-criticality gives the point at each
admissible level. For maximal-dimensional support also assume a
nonzero Deligne-critical value at p, meaning that
L(π⊗χ,j+1/2) ≠ 0 for some critical j and some finite-order χ unramified
away from p∞ and ramified at every v | p. H-regularity means that at
every real embedding σ each of the two blocks
λ_(σ,1) > ⋯ > λ_(σ,n) and λ_(σ,n+1) > ⋯ > λ_(σ,2n) is strictly
decreasing. Keep it for the density assertion (c). Prove maximal-dimensional
support by using nonvanishing of the analytic evaluation to control
torsion of the lifted class. For the regular-weight nonvanishing
input use BDW Lemma 7.4 and Remark 7.7, via the Jacquet–Shalika
nonvanishing of the standard L-function on the edge of the unitary
strip, the GL₁ second-factor case of the Rankin–Selberg boundary
theorem. Use the stated slope criterion to obtain the strongly
non-Q-critical examples.

**Galois comparison and tame-level switching.** Use the Galois
representations of the regular algebraic cuspidal classical points
to interpolate the continuous degree-2n pseudocharacter, with the
good-prime Hecke traces, on the reduced closure
of the classical locus with full local–global compatibility, as in
BDW Lemma 7.24 and Chenevier (2004) Lemma 7.1.1. For BDW Theorem 7.6(d)
assume absolute irreducibility at the base point and use
Bellaïche–Chenevier Lemma 4.3.7 to realize this pseudocharacter by a
representation locally there. At a classical Shalika point the
(η,ψ)-Shalika model gives `π^∨ ≅ π ⊗ η⁻¹` via the odd general spin
transfer (GR Proposition 3.1.4 and Gan's appendix). At the real places
the parameter has a symplectic pairing of similitude η_v. In the
decomposition of GR (3.4.1) the two-dimensional Weil summands have distinct
weights on ℂ^×, so the pairing restricts nondegenerately to each summand.
Its determinant character is η_v, and the parity given by the common
purity weight makes η_v(−1) independent of v.

For each bad place v away from p, use AutomorphicGaloisRepresentationsPartII
§AG2.3.2 to choose a quadratic CM extension K/F split at v with cuspidal
base change, and identify the restricted Galois representation with the
member attached to the polarized CM base change, keeping track of its
algebraic twist. Apply §AG2.5.3 to the conjugate-self-dual twist and undo
the twist. At a place w of K above v, the identification K_w = F_v gives
full local–global compatibility at v, including monodromy. This places
the Shalika locus in the
full-compatibility locus of BDW §7.5. Use the equality of epsilon factors
to identify the Whittaker and Artin conductors there. Use the locally
constant inertial Weil type and specialization of monodromy from
purity at the base point to prove the conductor is locally constant.
Deduce the level-switching and weight-map conclusions of BDW
Theorem 7.6(d) via Propositions 7.23 and 7.25.

**Refined tame level.** Follow BDW §§8.1–8.3 to replace the tame level
by their subgroup preserving the line of local Shalika new vectors.
For a bad tame place v, let J_v(c) be the preimage of Q modulo
ϖ_v^c, and J_v(0) = GL₂ₙ(O_v). The Shalika conductor is the least c
such that the right J_v(c)-eigenspace in the Shalika model for
k ↦ η_v(det k₂) is nonzero, where k₂ is the lower right block.
A Shalika new vector generates this space when it is one-dimensional
(BDW Definition 8.2). Use the kernel of this character as the level at
v. Adjoin the tame diamond operators for its quotient and prove the
eigenspace and specialization assertions. Keep BDW Hypothesis 8.6 at each
bad place as a hypothesis of Theorem 8.11. It says that a scalar multiple
of the local Shalika new vector is a Friedberg–Jacquet test vector.
Use the one-dimensional parahoric eigenspace and normalized test vector
of §1.1 at each v | p, H-regularity, strong non-Q-criticality and a
nonzero Deligne-critical value at p. Under those hypotheses obtain the
étale component, dense classical Shalika points and rank-one signed eigenmodules needed in §2.6.
There is no bad tame place to check at tame level one.

*Needs:* §§2.1–2.2, 2.4; PadicFamilies §§2a.8–2a.14, 2a.17;
AutomorphicGaloisRepresentationsPartII §§AG2.2.3, AG2.3.2,
AG2.4.1, AG2.5.2–AG2.5.3; AutomorphicLFunctionsAndLocalFactors §AL.3.6.3.

### 2.6 The family p-adic L-function

**Specialization and periods.** Shrink the étale component C of §2.5
to a weight affinoid over which the signed eigensheaves are free of
rank one. Choose generators, evaluate by §2.2 and use the Mellin
transform to obtain a rigid function on C × X(Γ_p) for each sign.
At a classical point y having a Shalika model with the local
p-refinement of §1.1 and non-Q-critical at the chosen level, prove
that specialization gives
`L_p^(C,ε)(y,−) = c_y^ε L_p^ε(π̃_y,−)` with c_y^ε a nonzero p-adic
period, obtained by comparing the specialized eigenclass with the
period-normalized lift. Combine this with §2.4 for the interpolation
in both variables at the characters in BDW Theorem 8.21, whose printed conductor
condition is β_v > 1 at every v | p. When a specialization is
spherical as in §2.3, its fixed-representation formula also includes
the unramified local characters. Prove the change-of-generator rule
and state the result on the full character space and its cyclotomic restriction.
Use BDW §8.4, Theorem 8.21.

*Needs:* §§2.2, 2.4–2.5; LocallyAnalyticDistributions §3.3.

## Scope and ownership

This roadmap owns the Shalika-specific complex, arithmetic and p-adic
constructions for GL₂ₙ. Its endpoints are the corrected fixed-representation
DJR interpolation theorem and BDW's finite-slope and family interpolation
theorems. The hypothesis on tame test vectors remains part of the stated
family theorem. The arithmetic cohomology carriers, standard complex
L-function, distribution algebras and general eigenvariety machinery
are consumed through the following contracts.

## Exact supplier contracts

### From AutomorphicFormsOnReductiveGroups and AutomorphicLFunctionsAndLocalFactors

Use §§3.4 and 4.2 of AutomorphicFormsOnReductiveGroups for restricted
tensor products and cuspidal occurrences. Use AutomorphicLFunctionsAndLocalFactors
§AL.2.4.1 for the standard complex L-function, §AL.4.1.1 for unramified
Satake factors and §AL.2.1.4 for standard local factors. Use §AL.1.3.4's
Gauss integral and §AL.1.3.5's Tate epsilon factor for the
measure and character comparisons in §2.4. Use §AL.3.6.3 with a GL₁
factor for the boundary nonvanishing in §2.5. The
Shalika and linear-period integral comparisons are targets here.

### From AdelicAlgebraicGroups and AutomorphicGaloisRepresentationsPartII

Use AdelicAlgebraicGroups §§2.2–2.3 for adelic Haar and quotient measures
and §4.2 for strong approximation for SLₙ. Use
AutomorphicGaloisRepresentationsPartII §AG2.4.1 for regular algebraic
cuspidal Galois representations over totally real fields, §AG2.5.2
for the general semisimplified comparison, §AG2.3.2 for the split cuspidal
CM base change and its comparison with Galois restriction, and §§AG2.2.3
and AG2.5.3 for the algebraic twist to unitary type and full away-from-p
compatibility over a CM field. Deduce full compatibility at the bad split
place and construct the pseudocharacter on the reduced full-compatibility
locus in §2.5.

### From ArithmeticLocallySymmetricSpaces

Use §§ALS.0.12 and ALS.1.4 for orientations and local systems, §§ALS.3.3,
ALS.3.5 and ALS.3.8–ALS.3.9 for Hecke correspondences on cohomology with
supports and local coefficients, and §§ALS.5a.3 and ALS.5b.5–ALS.5b.6
for pairing and cuspidal cohomology. The translated H-cycles and their
evaluation maps are targets here.

### From ClassFieldTheory and PeriodsAndSpecialValues

Use ClassFieldTheory §7.1 for the local Artin maps in the epsilon-factor
comparison and §13.1 for ray class fields with real places in the modulus
and their Artin isomorphisms. Use PeriodsAndSpecialValues §§PS.0.3, PS.1.3
for period classes and criticality. The narrow tower and
unit exact sequence are assembled in §1.2. The Shalika period comparison
and the branching criterion are targets here.

### From LocallyAnalyticDistributions, CompactOperators and PadicFamilies

Use LocallyAnalyticDistributions §§2.1–2.3, 3.3 and 4.1–4.2 for growth,
Mellin transform and coefficients over affinoids, CompactOperators
§§3.4 and 4.3 for slope decomposition, and PadicFamilies §§2a.8–2a.17
for the eigenvariety machine from finite Hecke and slope data. The
parahoric coefficient system and its arithmetic application to G are
targets here.

## References

- **FJ.** S. Friedberg and H. Jacquet, *Linear periods*, J. reine angew.
  Math. 443 (1993), 91–139. Propositions 2.3, 3.1 and 3.2.
  https://eudml.org/doc/153562
- **JS.** H. Jacquet and J. Shalika, *Exterior square L-functions*,
  in *Automorphic Forms, Shimura Varieties, and L-Functions*, vol. II,
  Academic Press, 1990, 143–226. Theorem 1, p. 213.
- **GR.** H. Grobner and A. Raghuram, *On the arithmetic of Shalika models
  and the critical values of L-functions for GL(2n)*, Amer. J. Math. 136
  (2014), 675–728, with an appendix by W.-T. Gan.
  https://arxiv.org/abs/1106.4249
- **DJR.** M. Dimitrov, F. Januszewski and A. Raghuram, *L-functions of
  GL(2n): p-adic properties and non-vanishing of twists*, Compos. Math.
  156 (2020), 2437–2468. Use the corrections in BDW Appendix A(2).
  https://arxiv.org/abs/1802.10064v4
- **BDW.** D. Barrera Salazar, M. Dimitrov and C. Williams, *On p-adic
  L-functions for GL₂ₙ in finite slope Shalika families*, Adv. Math.
  486 (2026), 110741. Locators are to arXiv v6.
  https://arxiv.org/abs/2103.10907v6
- **BDGJW.** D. Barrera Salazar, M. Dimitrov, A. Graham, A. Jorza and
  C. Williams, *On the GL(2n) eigenvariety: branching laws, Shalika
  families and p-adic L-functions*, J. Assoc. Math. Res. 3 (2025), 161–236.
  https://doi.org/10.56994/jamr.003.002.002
- P. Deligne, *Les constantes des équations fonctionnelles des fonctions L*,
  Lecture Notes in Mathematics 349 (1973), 501–597, §§2.3, 3.3–3.4 and 4.1.
  https://publications.ias.edu/sites/default/files/Number20.pdf
- F. Chen and B. Sun, *Uniqueness of twisted linear periods and twisted
  Shalika periods*, Sci. China Math. 63 (2020), Theorem A.
  https://arxiv.org/abs/1703.06238
- H. Jacquet and S. Rallis, *Uniqueness of linear periods*, Compos. Math.
  102 (1996), 65–123, §6.1. https://numdam.org/item/CM_1996__102_1_65_0/
- C. Nien, *Uniqueness of Shalika models*, Canad. J. Math. 61 (2009),
  1325–1340. https://doi.org/10.4153/CJM-2009-062-1
- B. Sun, *Cohomologically induced distinguished representations and
  cohomological test vectors*, Duke Math. J. 168 (2019), 85–126,
  Theorems 5.1 and 5.5.
- D. Jiang, B. Sun and F. Tian, *Period relations for standard
  L-functions of symplectic type*, arXiv preprint, Theorem 3.12.
  https://arxiv.org/abs/1909.03476
- Z. Geng, *On the existence of twisted Shalika periods: the
  archimedean case*, arXiv preprint, Theorem 8.6. https://arxiv.org/abs/2501.11917
- D. Barrera Salazar and C. Williams, *Parabolic eigenvarieties via
  overconvergent cohomology*, Math. Z. 299 (2021), Theorem 4.4 and Remark 4.6.
- G. Chenevier, *Familles p-adiques de formes automorphes pour GLₙ*,
  J. reine angew. Math. 570 (2004), 143–217, Lemma 7.1.1.
- J. Bellaïche and G. Chenevier, *Families of Galois representations
  and Selmer groups*, Astérisque 324 (2009), Lemmas 4.3.7, 7.8.14 and
  7.8.17 and Proposition 7.8.19.
- H. Jacquet and J. A. Shalika, *A non-vanishing theorem for zeta
  functions of GLₙ*, Invent. Math. 38 (1976), 1–16.
