# Roadmap: Shalika models and standard p-adic L-functions for GL₂ₙ

**Summary.** For a cohomological cuspidal representation of GL₂ₙ over a totally real
field with a Shalika model, construct the signed periods that normalize its
twisted critical standard L-values. Use the Friedberg–Jacquet integral to compare
those values with cohomological evaluations on cycles for GLₙ × GLₙ. At a
spherical, parabolically ordinary refinement, the evaluations give a bounded
p-adic measure, with the moments at different critical integers related by
cyclotomic twists. At noncritical finite slope, construct the distribution by
parahoric overconvergent cohomology. Under the stated local and cohomological
hypotheses, construct the étale Shalika family and its family p-adic L-function.

AutomorphicFormsOnReductiveGroups supplies cuspidal representations and their
local factors as representations. AutomorphicLFunctionsAndLocalFactors supplies
the standard complex L-function and the unramified Satake convention.
ArithmeticLocallySymmetricSpaces supplies cohomology and Hecke correspondences.
LocallyAnalyticDistributions and PadicFamilies supply the distribution and
spectral machinery. Layer 0 develops the complex and arithmetic theory, Layer 1
the fixed-representation construction of Dimitrov–Januszewski–Raghuram, and
Layer 2 the finite-slope construction and family theory of Barrera
Salazar–Dimitrov–Williams.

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
- Use arithmetic reciprocity on finite narrow ray class groups. For
  Γ_p = lim_β Cl_F⁺(∏_(v|p) v^β_v), write χ_cyc for the cyclotomic character;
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
use the results cited in GR §3.2 and the archimedean twisted uniqueness theorem
of Chen–Sun, which DJR §4.1 uses.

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
appendix for arithmeticity, GR §3.9 for the rational structure, and
GR Definition–Proposition 4.2.1 and Theorem 5.2.1 for periods and twists.

**Critical coefficient maps and algebraicity.** In the dual-coefficient
convention of BDW, prove that
`Hom_H(V_λ^∨, N_(F/ℚ)(det₁^j det₂^(−w−j)))` has dimension one
exactly for the critical j and is zero otherwise. Compare the branching
criterion with criticality of the archimedean standard factors. Equip the
H-cycle with its orientation and evaluate after pullback and application of
the critical coefficient map. Prove the nonvanishing of the archimedean
cohomological functional by Sun's theorem, as used in GR §6.4. Identify
the cohomological pairing with the linear period of §0.2. Deduce the
Aut(ℂ)-equivariant algebraicity formula of GR Theorem 7.1.2, retaining the
signed rational period, archimedean period and n-th power of the Gauss
sum in GR's conventions. BDW Lemma 5.2 fixes the coefficient convention above.

*Needs:* §0.2; ArithmeticLocallySymmetricSpaces §§ALS.0.12, ALS.5a.3, ALS.5b.5–ALS.5b.6;
PeriodsAndSpecialValues §§PS.0.3, PS.1.3.

## Layer 1: DJR's construction at a fixed representation

### 1.1 Parahoric refinements and local test vectors

**Refinement and normalization.** At v | p use the parahoric J_v
given by reduction to Q, and the Hecke operator for
t_v = diag(ϖ_v Iₙ,Iₙ). Relate its action on the spherical principal series
to that on n-element Satake subsets. Prove the simple eigenline,
opposition condition and nonvanishing of the evaluation on that line under
DJR Definition 3.5. Normalize the vector at the translate of t_v
prescribed by the different. Track the weight scalar converting U_v to
U_v° on the integral lattice and prove that parabolic Q-ordinariness yields
the regular refinement of DJR Lemma 4.4. DJR §3 and §4.2 supply this route.

**Ramified-character integral.** Compute the local Friedberg–Jacquet
integral on the translated normalized refinement vector at conductor
β_v > 0. Reduce its support to the Iwahori in GLₙ and compute that
volume. Use **BDW Proposition 5.20(i) and Appendix A(2)** for the corrected
power of q_v in DJR Proposition 3.4. In the standard normalization of
BDW Theorem 6.23 the interpolation factor at such a place is
q_v^((nj+n(n−1)/2)β_v) α_v^(−β_v), after extracting the separately
specified Gauss sum and different factors and the fixed measure constant.

*Needs:* §§0.1–0.3; ArithmeticLocallySymmetricSpaces §§ALS.3.5, ALS.3.8;
AutomorphicLFunctionsAndLocalFactors §AL.4.1.1.

### 1.2 Automorphic cycles, integral evaluations and distribution relations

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

**One-step trace identity.** For β_v ≥ 1 and β′ = β + e_v, prove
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
ALS.3.5, ALS.3.8–ALS.3.9, ALS.5a.3; ClassFieldTheory §13.2.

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

## Layer 2: BDW finite-slope distributions and families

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
ramification index and α_v° = λ(t_v)α_v in BDW normalization. Distinguish non-Q-criticality in top degree from strong
non-Q-criticality in all degrees. Sources: BDW §§3.1–3.5,
Definitions 3.14–3.15 and Theorem 3.16, with the proof of
parabolic classicality cited there.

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

**Missing local case at p.** In the spherical case with a refinement
satisfying BDW Condition 2.8′, calculate the integral for an unramified
χ_v, using the refined Satake ordering. The ratio of factors for the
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
BDW Definition 1.1 and the hypotheses of Theorem 6.23, evaluate the
unique non-Q-critical overconvergent lift of the signed period
eigenclass by §2.2. Prove admissibility of order
`h_p = v_p(∏_(v|p)(α_v°)^(e_v))`, where e_v is the ramification
index of F_v/ℚ_p. Use the contraction at the common p-adic radius and the
eigenclass equation, as in BDW Proposition 6.20. With the coefficient
embeddings, fixed complex periods and Haar measures of the source,
prove the interpolation identity

    i_p⁻¹(L_p(π̃)(χ χ_cyc^j))
      = A τ(χ_f)^n N_(F/ℚ)(𝔡)^(jn) (∏_(v|p) E_v(π̃,χ,j))
          · e_∞(π,χ,j) · L^(p)(π ⊗ χ,j+1/2) / Ω_π^ε.

Here A is the fixed level and measure constant of BDW (6.23),
e_∞ the modified archimedean factor in Definition 5.18,
and ε the archimedean sign of χχ_cyc^jη. The local interpolation
factors E_v, written e_v(π̃,χ,j) in BDW, are those of §§1.1 and 2.3.
Use BDW Theorem 6.23 for all finite-order χ unramified outside p∞ and
all critical j in its spherical setting. In the more general parahoric
setting of §1.1 use the ramified formula at ramified χ_v and require
Condition 2.8′ at each v where χ_v is unramified, as in BDW
Proposition 5.20. Compare with §1.3 on the ordinary overlap via the
signed finite evaluations in the common conductor range and their
compatible period choices.
Distinguish uniqueness on the cyclotomic quotient from uniqueness on
Γ_p. For h_p < #Crit(λ) use BDW Proposition 6.25 and the following
cyclotomic observation, with Leopoldt for the full group assertion.

*Needs:* §§1.3, 2.1–2.3; LocallyAnalyticDistributions §§2.1–2.3, 3.3.

### 2.5 Étaleness and density of Shalika points

**The family through a classical point.** Construct the parabolic
eigenvariety from the compactly supported cohomology and the finite
slope blocks of §2.1. Use the Hecke algebra and levels of BDW §7 for
Theorem 7.6. Keep the strong noncriticality and nonzero critical-value
hypotheses where that theorem uses them, including H-regularity in the
density assertion (c). Require absolute irreducibility of the attached
Galois representation for the assertions of (d) at their respective levels. Prove the maximal-dimensional support
statement using nonvanishing of the analytic evaluation to control the
torsion of the lifted class, then the density of classical Shalika
points and the local weight-map isomorphism under the stated hypotheses.
The nonvanishing input for the regular-weight slope case is established
as in BDW §§7.1 and 7.6.

**Refined tame level.** Follow BDW §§8.1–8.3 to replace the tame level
by their subgroup preserving the line of local Shalika new vectors.
Adjoin the tame diamond operators and prove the eigenspace and
specialization assertions at that level. Keep BDW Hypothesis 8.6 at each
bad place as a hypothesis of Theorem 8.11. It says that a scalar multiple
of the local Shalika new vector is a Friedberg–Jacquet test vector.
Retain the other hypotheses of Theorem 8.11, including Conditions 2.8,
H-regularity, strong noncriticality and a nonzero Deligne-critical
value at p. Under those hypotheses obtain the étale component, dense
classical Shalika points and rank-one signed eigenmodules needed in §2.6.
There is no bad tame place to check at tame level one.

*Needs:* §§2.1–2.2, 2.4; PadicFamilies §§2a.8–2a.14, 2a.17.

### 2.6 The family p-adic L-function

**Specialization and periods.** Shrink the étale component C of §2.5
to a weight affinoid over which the signed eigensheaves are free of
rank one. Choose generators, evaluate by §2.2 and use the Mellin
transform to obtain a rigid function on C × X(Γ_p) for each sign.
At a classical non-Q-critical point y satisfying the hypotheses of
BDW Theorem 8.21, prove that specialization gives
`L_p^(C,ε)(y,−) = c_y^ε L_p^ε(π̃_y,−)` with c_y^ε a nonzero p-adic
period, obtained by comparing the specialized eigenclass with the
period-normalized lift. Combine this with §2.4 for interpolation in
both variables. Prove the change-of-generator rule and state the
result on the full character space and its cyclotomic restriction.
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
Satake factors and the local Godement–Jacquet theory of §AL.2.1 for standard
local factors. The Shalika and linear-period integral comparisons are
targets here.

### From ArithmeticLocallySymmetricSpaces

Use §§ALS.0.12 and ALS.1.4 for orientations and local systems, §§ALS.3.3,
ALS.3.5 and ALS.3.8–ALS.3.9 for Hecke correspondences on cohomology with
supports and local coefficients, and §§ALS.5a.3 and ALS.5b.5–ALS.5b.6
for pairing and cuspidal cohomology. The translated H-cycles and their
evaluation maps are targets here.

### From ClassFieldTheory and PeriodsAndSpecialValues

Use ClassFieldTheory §13.2 for the ray class tower and its reciprocity
identification, and PeriodsAndSpecialValues §§PS.0.3, PS.1.3 for period
classes and the definition of criticality. The Shalika period comparison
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
  families and p-adic L-functions*, J. Amer. Math. Res. 3 (2025).
  https://arxiv.org/abs/2211.08126
- F. Chen and B. Sun, *Uniqueness of twisted linear periods and twisted
  Shalika periods*, Sci. China Math. 63 (2020), for archimedean uniqueness.
