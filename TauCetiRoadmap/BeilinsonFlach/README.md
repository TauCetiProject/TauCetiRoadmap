# Roadmap: Beilinson–Flach elements and Rankin–Selberg reciprocity

**Summary.** Build the Rankin–Eisenstein classes attached to pairs of modular forms,
their syntomic and étale realizations, and the Beilinson–Flach classes interpolating
them in ordinary and Coleman families. Prove the geometric regulator calculation
and the three-variable explicit reciprocity law, rather than taking that law as an
arithmetic input. For ordinary newforms of unequal weights at an odd prime `p∤N_fN_g`, with irreducible,
p-distinguished residual representations and the explicit big-image hypotheses
below, including (H.4a) at p=3, nonvanishing of a critical Rankin–Selberg L-value implies vanishing of the
rational Bloch–Kato Selmer groups specified in Layer 6. The elliptic-curve–Artin
specialization gives finiteness of the corresponding p-primary Selmer component.

ModularCurves and ModularCurvesPartII supply the curves, universal elliptic curves,
correspondences and coefficient realizations. PadicFamilies supplies the Hida and
Coleman families and their Galois representations; CohomologyComparisonsPartII and
PadicHodgeRegulators supply cohomology comparisons and local regulator machinery.
EulerSystemsAndKolyvaginSystems supplies descent with Greenberg local conditions.
AutomorphicCongruences consumes the CM specializations and reciprocity laws for
its main-conjecture arguments.

Layer 0 assembles coefficient operations and geometric realizations. Layer 1
constructs Eisenstein and Rankin–Eisenstein classes. Layer 2 calculates their
syntomic regulator at geometric specializations. Layer 3 constructs the Iwasawa
classes and norm relations. Layer 4 supplies the ordinary differential comparisons
and the independently constructed Rankin–Selberg p-adic L-function. Layer 5 proves
ordinary reciprocity by geometric specialization. Layer 6 proves the ordinary
Selmer applications. Layer 7 constructs Coleman-family classes, their geometric
p-adic L-function and its analytic comparisons.

## Conventions

- Write Y₁(N) for the point-marked modular curve of ModularCurves. Work on its fine
  moduli scheme at N≥4; use auxiliary fine level and descent for smaller levels.
  It is not silently identified with the multiplicative marking problem. Products,
  diagonals, degeneracy maps and source diamond operators are maps of these actual
  moduli objects. No new adelic action or level convention is introduced here.
- For π:E→Y₁(N), use H=R¹π_*ℤ_p(1), the covariant Tate-module local system, and its
  de Rham and rigid realizations. TSym denotes symmetric tensors (divided powers
  on a locally free module), not the integral symmetric quotient. The canonical
  rational comparison to Sym carries its factorials. Define
  TSym^[k,k′]H=pr₁*TSym^kH⊗pr₂*TSym^k′H on Y₁(N)².
- A classical pair has weights k+2,k′+2. A **geometric specialization** has
  k,k′≥0 and 0≤j≤min(k,k′): this is where the Rankin–Eisenstein class and its
  geometric regulator are evaluated. A **critical specialization**, after ordering
  k>k′, has k′+1≤j≤k, and may also have a finite-order cyclotomic character.
  These two ranges are different. A weight-one specialization has k′=−1 and enters
  through family control, not through a negative symmetric power.
- The notation M(f)*, M(𝐟)* and the ordinary filtration follows KLZ17 §§2.8, 7.2–7.3
  on the imported modular cohomology. Construct the comparison with the supplier's
  Galois representations, including duals, Tate twists, lattices and Hecke actions.
  In the ordinary application T=M_O(f)*⊗M_O(g)*. A star on this source notation
  is not permission to replace T by its Tate dual. Write T^∨(1) for that dual.
- E/ℚ_p is finite, O its valuation ring, ϖ a uniformizer and k_O its residue field.
  Γ=Gal(ℚ(μ_p∞)/ℚ), Γ₁=1+pℤ_p for odd p and Γ₁=1+4ℤ₂ for p=2, and ΛΓ=O[[Γ]]. The universal cyclotomic
  deformation is T⊗ΛΓ(−j_univ). Evaluation at τ(z)=z^jχ(z) gives
  T(τ⁻¹)=T(−j)⊗χ⁻¹. For odd p keep torsion-character idempotents when passing to O[[Γ₁]]. At p=2 retain the full O[{±1}] action integrally and split its characters only after inverting 2; Γ is not identified with Γ₁.
- Hodge–Tate weight is minus the decreasing de Rham filtration jump: ε has weight
  +1. Use geometric reciprocity for the local regulator pairing as specified by
  PadicHodgeRegulators. The elements σ_m in KLZ's cyclotomic norm relations are
  **arithmetic** Frobenius; inversion in those relations is recorded explicitly.
- Preserve the elliptic Weil pairing and ordered cup products supplied by the
  curve and regulator roadmaps. Source differential classes on point-marked curves
  can have cyclotomic fields and Gauss sums even when a q-expansion has coefficients
  in a smaller field. Prove their descent comparisons; do not discard these factors
  by changing the marking, pairing or frame.
- Integral assertions specify the lattice and coefficient ring. Retain the
  auxiliary smoothing integer c, fractional congruence ideals and Euler factors
  until an actual unit or denominator comparison permits their removal.

The fixed-form geometric and rational reciprocity targets include every good prime, including 2 and 3. The ordinary family targets also include p=2, using the dyadic supplier extensions of PadicFamilies §§0.18, 4.1–4.2, 4.6. At p=2 retain the unsplit integral modules and denominator ideals supplied there; signed decompositions are made only after inverting 2. Prove the moment, differential and regulator comparisons on those actual dyadic modules before using them in reciprocity. The blanket p≥5 convention of KLZ17 is not imposed on those statements. At p=3 use the all-odd-prime ordinary control supplied by PadicFamilies §0.17 and prove the required moment, differential and regulator comparisons on those actual modules. Small-prime extensions of the source family results are targets, not applications of the sources outside their hypotheses. The Selmer applications retain p odd and the explicit Mazur–Rubin hypotheses; at p=3 use (H.4a), not the p>4 alternative. No dyadic Selmer bound follows by deleting the odd-prime hypothesis.

## Layer 0: coefficient operations and realization interfaces

### 0.1 Symmetric tensors, pairings and Clebsch–Gordan maps

On the shared locally free rank-two coefficient object, use the implemented
`TensorPower.symmetricTensors` in `TauCeti/LinearAlgebra/TensorPower/Symmetric.lean`
for TSym and AbelianSchemesAndArithmeticModuliPartII §§P0.1, P0.3, P0.5–P0.6
for its functoriality, shuffle multiplication, divided-power comparison and multigrading.
Construct the coproduct, the determinant pairing and the integral
Clebsch–Gordan maps of KLZ15 §5.1 and KLZ17 §§2.2, 3.2. The relevant map sends the
weight k+k′−2j coefficient to the tensor of weights k,k′ with determinant
power −j:

```text
CG^[k,k′,j]: TSym^(k+k′−2j)H → TSym^kH⊗TSym^k′H⊗det(H)^(−j).
```

For the elliptic coefficient this is Tate twist −j. Retain the full normalization
of KLZ15 Definition 5.1.1.
Prove equivariance, base change, compatibility with connection and Frobenius,
duality, and the comparison with Sym after rationalization. Establish the
explicit basis formula and composition with multiplication. These are operations
on the existing tensor and divided-power carriers, not a second linear algebra. Use the supplier’s graded map from Mathlib’s `DividedPowerAlgebra` and its equivalence for free modules. Extend that comparison to finite locally free modules and coefficient sheaves by localization and descent, proving compatibility with multiplication, the coproduct and base change. Transport the divided-power operations through that comparison rather than constructing a second divided-power algebra.

**Check.** For a line with generator v, divided powers satisfy
v^[a]v^[b]=binomial(a+b,a)v^[a+b]. At a=b=1 the coefficient is 2;
identifying symmetric tensors with the integral symmetric quotient by the
identity on generators loses this normalization.

*Needs:* Tau Ceti `TensorPower.symmetricTensors`; AbelianSchemesAndArithmeticModuliPartII §§P0.1, P0.3, P0.5–P0.6; Mathlib tensor powers, symmetric algebras and `DividedPowerAlgebra`; ModularCurves §7.1 (p-divisible group and Tate module) and ModularCurvesPartII §7.1 (Hodge line).

*Sources:* KLZ17 §§2.2, 3.2 and 5.1 specifies the invariant-tensor adapter, distinguished from the existing quotient `SymmetricPower` in the supplier contract below.

### 0.2 Cohomology with coefficients and geometric operations

Realize these local systems in motivic, étale, de Rham, rigid and syntomic
cohomology, with compact supports and the diagonal Gysin maps. Construct the
Kuga–Sato projector realization of motivic cohomology with TSym coefficients
(Lieberman's trick, KLZ15 §3.2); its independence of auxiliary presentation and
comparison with the ordinary coefficient realizations are targets here. Use the
shared cycle complex and higher Chern classes, rather than postulating a new
motivic cohomology theory. Supply rational regulator maps on these projector
summands, their compatibility with products, pullback, Gysin and coefficient maps,
and the Leray/Hochschild–Serre edge maps defining the Abel–Jacobi maps.

Here syntomic means the rational rigid syntomic theory for smooth pairs over ℤ_p with admissible filtered overconvergent F-isocrystal coefficients used in KLZ15 §§2.1–2.5, with the Tate twist included in the coefficient Frobenius. It is not an unspecified integral or prismatic syntomic theory. Construct the coefficient-complex comparison with CohomologyComparisonsPartII §§1.1–1.6, 2.2 on this domain before transporting regulators or finite-polynomial operations. For the fixed-form syntomic calculations take p∤N and the smooth ℤ_p-model; the étale constructions can still have p-power level.

Use WeightsInEtaleCohomology §§5.2, 5.5 for the smooth projective Kuga–Sato compactifications and Scholl projector. Prove that restriction of this rational projector to the open fibre power agrees with the Lieberman coefficient projector, under §0.1's rational TSym/Sym comparison and the specified Tate twist. Retain its coefficient, Hecke, Galois and regulator compatibility on products.

For the open curves and their products, specify a smooth compactification and
horizontal normal-crossings boundary. Prove independence of this choice using
the supplied comparison maps. The syntomic-to-étale period comparison supplied by CohomologyComparisons §4.8 and used for
Abel–Jacobi is on the projective eigensummands where KLZ15 Proposition 5.4.1
applies, not an assertion of a period isomorphism for every open scheme.

*Needs:* MotivicEtaleKTheory §§1.1–1.4, 2.0b and 2.3–2.4 (cycle complexes,
operations, supported Chern classes); SchemeKTheoryOperations §7.3a;
EtaleCohomologyFoundations; WeightsInEtaleCohomology §§5.2, 5.5; CohomologyComparisonsPartII §§1.1–1.6, 2.2; CohomologyComparisons §4.8, with the projective horizontal-pair domain specified by the `rigid-syntomic-etale-period` supplier contract of CohomologyComparisonsPartII; §0.1.

The projector coefficient and regulator comparison not supplied by those general carriers is constructed in this target, with KLZ15 §§2–3, 5.3–5.4 as its specification.

### 0.3 Polynomial syntomic evaluation and ordinary-locus operations

Construct on §0.2's filtered Frobenius coefficient complexes the finite-polynomial
variant needed in KLZ15 §2.5: replace 1−φ by P(φ), with P∈1+Xℚ_p[X].
Supply change-of-polynomial maps, cup products with the convolution polynomial
P⋆Q, compact-support trace, projection formula, and their Leray compatibility.
Here ∏(1−a_iX)⋆∏(1−b_jX)=∏_(i,j)(1−a_i b_jX); ordinary multiplication
PQ is used for change-of-polynomial maps, not for the cup-product target.
Construct the explicit representative and evaluation formulas of KLZ15 §§6.3–6.4.
Prove independence of the chosen polynomial and lifts whenever the stated
invertibility conditions hold. This coefficient-level extension is a prerequisite
built here on the supplied syntomic complexes, not an assumed generic regulator.

On the ordinary modular locus, construct the unit-root splitting, restriction of
the Eisenstein class, the compact-support lift of the cuspidal eigenspace, and
comparison with overconvergent differential forms, as in KLZ15 §4.5 and Definition 6.5.5.
These modular coefficient operations consume the ordinary locus and rigid
cohomology of the suppliers. Prove their Frobenius, connection and trace formulas.

*Needs:* §0.2; CohomologyComparisonsPartII §§1.1–1.6, 2.1–2.3;
PadicDifferentialEquationsAndRigidCohomology §§RD.4.1–RD.4.8 (rigid and overconvergent de Rham complexes and finite-flat trace); ColemanIntegration Layer L1 (Frobenius continuation and Coleman primitives); CohomologyComparisons §6.2 (small-Hasse canonical subgroups); construct the ordinary modular open as the nonvanishing locus of the Hasse invariant in this target.

*Sources:* KLZ15 §§2.5, 4.5, 6.3–6.5 specifies the
additional coefficient operations this target constructs.

## Layer 1: Eisenstein and Rankin–Eisenstein classes

### 1.1 Eisenstein symbols and their realizations

Construct Beilinson's Eisenstein symbol at the torsion section on the universal
elliptic curve, in all the realizations of §0.2. Build its elliptic logarithm and
polylogarithm sheaves, residue characterization, torsion specialization and
realization comparisons in the domain of KLZ15 §4 and KLZ17 §3.1. These elliptic
polylogarithm objects are part of this target; elementary polylogarithm functions
are not a substitute. At weight zero identify the étale class with the Kummer
class of the specified Siegel unit, using PadicFamilies §4.0.1 and KatoEulerSystems Layer 0. Prove the
isogeny/distribution relations and the explicit de Rham and syntomic Eisenstein
series formulas, including their constant terms and p-depletion.

*Needs:* §§0.1–0.3; PadicFamilies §4.0.1; KatoEulerSystems Layer 0; ModularForms §§0.1, 8.0 (Eisenstein series and arithmetic q-expansions).

*Sources:* KLZ15 §§4.1–4.5; KLZ17 §§3.1, 4.1–4.3 and their
Kings and Bannai–Kings references. Construction of the sheaves, their unique
residue classes and their realization formulas is required, not an external
elliptic-polylogarithm hypothesis.

### 1.2 Diagonal pushforward and Abel–Jacobi

For k,k′≥0 and 0≤j≤min(k,k′), define Eis^[k,k′,j] by applying §0.1's
Clebsch–Gordan map to the Eisenstein symbol and pushing forward along the
**ordered** diagonal Y₁(N)→Y₁(N)², exactly as in KLZ15 Definition 5.3.1.
Construct level change, factor exchange, Hecke correspondences and regulator
compatibilities, and the f,g-isotypical classes Eis^[f,g,j]_ét and _syn.
Prove the geometric degree and twist: the diagonal raises cohomological degree
by 2 and Tate twist by 1, giving
Eis^[k,k′,j]∈H³(Y₁(N)²,TSym^[k,k′]H(2−j)) in the admitted realizations. The étale Abel–Jacobi class lies in
H¹(ℚ,M(f)*⊗M(g)*(−j)); make the eigenspace/projector comparison giving this
identification explicit. For newforms f,g with p∤N, prove local membership in the Bloch–Kato exponential subspace and the commutative syntomic/étale Abel–Jacobi square of KLZ15 Proposition 5.4.1, using the smooth projective Kuga–Sato eigensummands. At general level retain only the `H¹_g` membership of KLZ17 Proposition 3.3.3, without claiming the good-reduction syntomic square there.

*Needs:* §1.1; §0.2; WeightsInEtaleCohomology §§5.2, 5.5; AutomorphicGaloisRepresentations §§1.1–1.6 (classical modular realizations); PadicHodgeRegulators §§1.0–1.3 (period boundary, exponential and logarithm).

*Sources:* KLZ15
§§5.1–5.4; KLZ17 §§3.2–3.3. Symmetry is a theorem with its source sign and
coefficient permutation, not equality after erasing the order of the factors.

## Layer 2: the regulator calculation at geometric specializations

### 2.1 Differential classes, rationality and normalizations

For newforms f,g of weights k+2,k′+2 and level prime to p, construct ω_g and the
Frobenius-eigenvector η_f^α normalized by the Poincaré pairing with the conjugate
form. Track the Gauss-sum comparison between the q-expansion coefficient field
and the de Rham rational structure on the point-marked curve (KLZ15 §6.1).
Prove the compatibility with degeneracy maps and p-stabilization, including the
Atkin–Lehner pseudo-eigenvalues, as in KLZ17 §§2.6–2.8, 10.1.

First construct the classical complex Rankin L-function on cuspidal eigenforms f,g of weights r,r′≥1, with primitive Dirichlet twist χ, in the normalization of KLZ17 §2.7:

```text
L(f,g,χ,s) = L^(N_f N_g N_χ)(χ² ε_f ε_g, 2s+2−r−r′)
             · Σ_(n≥1,(n,N_χ)=1) χ(n) a_n(f) a_n(g) n^(−s).
```

The superscript removes the indicated Euler factors of the Dirichlet L-function. Derive the continuation and the exact finite-Euler-factor comparison from AutomorphicLFunctionsAndLocalFactors §§AL.3.5–AL.3.6, using the adelization and Hecke/diamond normalization of AutomorphicFormsOnReductiveGroups §§7.2–7.3; ModularForms §8.0 supplies arithmetic q-expansion rationality. Specify every shift in s: at a common good prime ℓ the classical factor is `∏_(i,j)(1−α_(f,i)α_(g,j)χ(ℓ)ℓ^(−s))⁻¹`, with `α_(f,1)+α_(f,2)=a_ℓ(f)` and product `ε_f(ℓ)ℓ^(r−1)`, and similarly for g. Prove the Rankin–Selberg integral formula against the nearly holomorphic Eisenstein series and the Galois-equivariant algebraicity formula, with its Petersson period and Gauss sums, of KLZ17 Theorem 2.7.2. These classical normalization and rationality statements are targets here, not an unstated theorem of ModularForms. Use the unfolding and rational comparison of AutomorphicLFunctionsAndLocalFactors §§AL.3.5, AL.3.15 and the Eisenstein q-expansion and projection calculation. Prove the coprime-conductor equality of Remark 2.7.1, and its elliptic-curve/odd-Artin specialization `L(E₀,ρ,s)=L(f,g,s)` used in §6.4, with the specified automorphic and Galois realizations. Keep bad Euler corrections explicit outside that domain.

Construct the two-variable Rankin–Selberg p-adic L-value independently from
Eisenstein products and the ordinary eigenfunctional, with the periods and Euler
factors of KLZ15 §3.5. Its interpolation in the critical range and its value at
geometric specializations are different assertions. This analytic construction
does not use the distinguished cohomology class as its definition.

**Improved analytic input.** Construct the improved Rankin p-adic L-value `L_p^imp(f,g,1+j)` directly by replacing `F^[p]_(k−k′,k′−j+1,b)` by the p-stabilized series `F^(p)_(k−k′,k′−j+1,b)` of KLZ15 Definition 4.5.2. Its weight is `k−k′` and its `U_p` eigenvalue is `p^(k−j)`: it is p-ordinary exactly on the slice `j=k≤k′`, where its weight is nonpositive. Use this p-stabilized input for every geometric j; do not assert ordinarity away from that slice. Specify the q-expansion including its constant term, the weight slice on which an ordinary Eisenstein family exists, coefficient and period normalization, and its regular/meromorphic domain. Compute the depletion identity and its scalar under the ordinary eigenfunctional, identifying exactly which Euler factors it removes. By KLZ15 Lemma 6.5.8 the depletion scalar is `(1−β_fα_g/p^(1+j))(1−β_fβ_g/p^(1+j))`. The remaining two factors are `(1−p^j/(α_fα_g))(1−p^j/(α_fβ_g))`; prove their nonvanishing in the geometric range by the complex absolute-value bound `p^(j−(k+k′+2)/2)<1`. Keep any remaining nonvanishing normalization factors explicit and normalize `L_p^imp` so that the regulator identity in §2.2 has the stated coefficient. The comparison with the usual value is then the geometric-specialization identity `L_p(f,g,1+j)=E(f,g,1+j)·L_p^imp(f,g,1+j)` on their common regular domain. This is a theorem obtained from the Eisenstein pairing, not a definition by a quotient at a zero of E, and it is not asserted as an analytic factorization over an unspecified full three-variable space. Prove the relevant slices and their specialization domains, in particular those needed at `j=k=k′`. Retain any genuine pole rather than assigning it a value.

The Rankin p-stabilized regulator calculation is KLZ15 Corollary 6.5.7, and its depletion comparison is Lemma 6.5.8. A family proof model for the ordinary-versus-depleted Eisenstein comparison on the ordinary slice is [LZ25](#lz25), §§3.1–3.3: Proposition 3.3, Definition 3.8, Lemma 3.12 and Proposition 3.13, with the local zeta-integral comparison of Appendix A. That paper proves the Asai analogue; the Rankin construction and exact factors are targets here. The analytic construction is independent of §2.2’s regulator evaluation.

*Needs:* §§0.1–0.3; ModularForms §§0.1, 8.0; AutomorphicFormsOnReductiveGroups §§7.2–7.3; Mathlib's Petersson pairing; AutomorphicLFunctionsAndLocalFactors §§AL.3.5–AL.3.6, AL.3.15; PadicFamilies §§0.5, 0.11–0.13, 0.17 (ordinary projectors and specialization); §1.1's Eisenstein series.
The modular differential rationality and Rankin–Selberg analytic evaluation not
included in those generic carriers are targets of this section.

### 2.2 Explicit syntomic evaluation

Prove KLZ15 Theorem 6.5.9 at every prime p∤N_fN_g, including p=2 and p=3, with its remaining hypotheses: f ordinary with
unit root α_f, geometric j, and E(f,g,1+j)≠0. Start with the diagonal
projection formula in finite-polynomial cohomology (KLZ15 §6.3), restrict to the
ordinary locus (KLZ15 §6.4), express the resulting differential using p-depleted
Eisenstein series and the unit-root splitting, and calculate its pairing with
η_f^α through the overconvergent projector (KLZ15 §6.5). Supply the comparison of
that projector with the classical holomorphic projector in its stated range.
Prove the formulas, not only the existence of an unspecified scalar.

Retain all of KLZ15's factorials, binomial coefficients, Gauss sums and Euler
factors in the _syn formula. Then use §1.2's exponential comparison and §2.1's
rationality dictionary to prove the étale formula of KLZ17 Theorem 3.3.4:

```text
⟨log_BK(Eis^[f,g,j]_ét), η_f^α⊗ω_g⟩
 = (−1)^(k′−j+1) k′! binomial(k,j)
   · E(f) E*(f) / E(f,g,1+j) · L_p(f,g,1+j).
```

Here E(f), E*(f), E(f,g,s) and L_p use the normalization of KLZ17 Theorem 2.7.4. That theorem is stated for p≥5; at p=2 and p=3 construct the analytic side from KLZ15 Theorem 3.5.3 in §2.1 and prove the normalization comparison, without importing a theorem outside its prime range. The
separate KLZ15 formula has its own Gauss-sum normalization, and is not identified
with this display before that comparison.

**Direct improved reciprocity.** Repeat the depletion and finite-polynomial regulator calculation using §2.1’s p-stabilized Eisenstein input (ordinary on `j=k`), as in KLZ15 Corollary 6.5.7, before introducing the potentially vanishing depletion scalar. Prove directly

```text
⟨log_BK(Eis^[f,g,j]_ét), η_f^α⊗ω_g⟩
 = (−1)^(k′−j+1) k′! binomial(k,j) · E(f) E*(f) · L_p^imp(f,g,1+j).
```

Use the same geometric class, logarithm, pairing, periods and factorials as above. This is the primary stronger target, including the points with `E(f,g,1+j)=0` where the improved analytic input is regular; it is not deduced by specializing the divided formula or by a three-variable density argument. Establish the exact ordinary/depleted Eisenstein and projector comparisons so that removing the vanishing factor introduces no hidden scalar. Use Corollary 6.5.7 for the direct regulator identity and Lemma 6.5.8 for depletion, and prove the normalization comparison with KLZ17 Theorem 2.7.4, including `E*(f)`, all Gauss sums and level factors. The Asai family construction of [LZ25](#lz25) is a comparison model, not a supplier for this Rankin regulator theorem.

Combine this direct formula with §2.1’s independently proved depletion comparison to obtain the undivided identity

```text
E(f,g,1+j) · ⟨log_BK(Eis^[f,g,j]_ét), η_f^α⊗ω_g⟩
 = (−1)^(k′−j+1) k′! binomial(k,j) · E(f) E*(f) · L_p(f,g,1+j).
```

In the geometric range, prove that a zero of E can occur only at `j=k=k′`, with `β_fα_g=p^(k+1)` or `β_fβ_g=p^(k+1)`, using purity of the Hecke roots. The direct improved identity determines the regulator at such a point, whereas the undivided identity alone only gives a vanishing statement. At the fixed-level exceptional point, the series is `F^(p)_(0,1,b)=−(1−φ)log g_(0,b/N)` (KLZ15, proof of Theorem 4.5.7); prove its regularity using this formula. The pole of the different ordinary family in LZ25 Proposition 3.5 is not attributed to this fixed-level series. Corollary 6.5.7 already supplies the pre-depletion identity; the target here includes its exact normalization in the KLZ17 conventions.

**Checks.** At k=k′=j=0 the combinatorial factor is −1. At k=2,k′=1,j=1
it is −2. Swapping those signs cannot be absorbed into a redefinition of the
supplied Bloch–Kato logarithm or elliptic pairing. For the undivided extension, E(f,g,1+j)=0 forces `E(f)E*(f)L_p(f,g,1+j)=0` on the regular locus: on the improved regular locus this follows from the proved depletion comparison, not a cancellation rule. The direct improved formula also recovers the value of the regulator there.

*Needs:* §§0.3, 1.2, 2.1.

*Sources:* KLZ15 §§6.3–6.5, especially Corollary 6.5.7, Lemma 6.5.8 and Theorem 6.5.9;
KLZ17 Theorem 3.3.4 and its reduction to KLZ15 Proposition 5.4.1.

## Layer 3: Iwasawa classes, moments and norm relations

### 3.1 Eisenstein–Iwasawa and Rankin–Iwasawa classes

Construct the sheaf of measures Λ(H⟨t_N⟩), its finite torsor approximations,
trace transitions and moment maps on the shared Tate-module local system.
Construct the smoothed Eisenstein–Iwasawa class from the universal norm-compatible
unit and prove Kings' moment comparison with §1.1's Eisenstein symbols. Carry out
KLZ17 §§4–5: apply the Clebsch–Gordan operation and diagonal Gysin map on Y(M,N),
then the specified translation and projection maps defining Rankin–Iwasawa
classes. Prove all three geometric norm relations before projecting to eigenforms,
including the extra components of the level-change fibre products. At p=2 check the constructions and geometric norm identities of KLZ17 §§4–6, including the twist identity of Theorem 6.2.4, on the full dyadic torsor tower and prove the displayed constructions and identities at p=2. Keep order-two actions and all integral factors. These dyadic statements are proof targets with the stated hypotheses, rather than citations of the source outside its prime range. This section owns that geometric check and proof; §3.2 owns passage to the ordinary cyclotomic class.

*Needs:* §§0.1–0.2, 1.1–1.2; PadicFamilies §4.0.1; KatoEulerSystems Layer 0;
PadicMeasuresIwasawaAlgebras §§0.1–0.3, 1.1–1.4 (measures and completed group algebras);
ModularCurvesPartII §§9.1, 9.9, 15.1–15.2 (level-change maps).

*Sources:* KLZ17 §§4.1–4.4, 5.1–5.7, including Theorem 4.4.4.

### 3.2 Beilinson–Flach classes and geometric moments

At p=2 prove the passage from §3.1’s geometric classes and twist/norm identities to the ordinary cyclotomic inverse-limit class, following KLZ17 Theorem 6.3.4. Verify the full `ℤ₂ˣ` action, the actual initial tower stages, corestriction compatibility and moment formula, with no integral order-two projector or division by a nonunit inferred from notation. Check the displayed class and interpolation factors at p=2 rather than merely extending the source’s prime range. Prove the dyadic statement on the stated lattice, with the stated hypotheses and full action. The ordinary-family control and differential/regulator inputs are supplied separately by PadicFamilies §0.18 and its Layer 4 extensions.

Project to the ordinary Hida summands and construct, for m≥1 prime to p and
c>1 prime to 6pmN_fN_g,

```text
_cBF_m^(𝐟,𝐠) ∈ H¹(ℤ[μ_m,1/(mpN_fN_g)],
                    M(𝐟)* ⊗̂ M(𝐠)* ⊗̂ ΛΓ(−j_univ)).
```

Prove the cyclotomic twist/moment identities of KLZ17 §§6.1–6.3 and Theorem
8.1.3(b), including the four p-stabilization Euler factors when identifying with
newforms of level prime to p. In particular the coefficient of Eis^[f,g,j]_ét
contains (−1)^j j! binomial(k,j) binomial(k′,j) in the denominator, the
smoothing factor c²−c^(2j−k−k′)ε_f(c)⁻¹ε_g(c)⁻¹, and the exact source Euler
factors; make this an equality after clearing denominators on the integral
lattice. Include base change, independence of the auxiliary common tame level,
localization and the ordinary local membership of Proposition 8.1.7.

The **raw** tame norm factor is KLZ17 Theorem 8.1.3(a)'s Laurent polynomial
Q_ℓ(ℓ^(−j_univ)σ_ℓ⁻¹), not simply the degree-four Euler polynomial. Prove
the identity

```text
X Q_ℓ(X) = (ℓ−1)(1−ℓ^(k+k′)ε_f(ℓ)ε_g(ℓ)X²) − ℓ P_ℓ(X).
```

Here `P_ℓ(X)=∏_(i,j)(1−α_(f,i)α_(g,j)X/ℓ)` on a classical specialization, with the Hecke roots of §2.1. Verify the identity coefficient by coefficient from Theorem 8.1.3(a). This corrects the exponent `k+k′+2` printed in KLZ17 Remark 8.1.4 to `k+k′`; do not adopt the printed identity as a target. After specialization to a fixed pair and its free O-lattice, perform the
modification of Theorem 11.4.1 to get an actual Euler system with degree-four
Euler factors, retaining its conductor-one class and local conditions. The
universal family retains the raw Q_ℓ relation; no fixed-lattice modification
theorem is silently promoted to arbitrary family coefficients. Use
EulerSystemsAndKolyvaginSystems §§2.1, 2.6 for the normalization and system-level
Euler-factor modification; prove their hypotheses for these geometric classes.

**Check.** Modulo ℓ−1, Q_ℓ(X)=−X⁻¹P_ℓ(X); it need not equal P_ℓ(X)
before modification. A raw class satisfying that relation alone has not yet been
shown to be an Euler system in the supplier's convention.

*Needs:* §3.1; PadicFamilies §§4.1–4.2; IntegralIwasawaTheory §9.0;
SelmerIwasawaCohomology §§3.1–3.2; EulerSystemsAndKolyvaginSystems §§2.1–2.6.

*Sources:* KLZ17 §§6, 8.1, 11.4, retaining the source filtration and Euler polynomial.

### 3.3 Auxiliary smoothing and integral descent

Prove the c,d comparison, the precise conductor hypotheses for removing c,
and the comparison with LLZ14 Lemma 6.8.9 and Corollary 6.8.10. Supply the
p-inverted unsmoothed class on the source domain. An integral unsmoothed class
requires the extra lattice/divisibility theorem: prove it when a smoothing factor
is a unit or when the source integral descent theorem applies, and otherwise
retain the smoothed class and its exact denominator ideal. Prove specialization
of these statements on their actual domains; do not infer an integral class
merely by matching its local logarithms. The CM-specific integral comparisons
needed beyond this general result belong to AutomorphicCongruences §2.15.

*Needs:* §3.2; PadicMeasuresIwasawaAlgebras §§1.1–1.7 (integral measures and completed group algebras).

*Sources:* KLZ17 §8.1;
LLZ14 §§6.8–6.10, especially the conductor and height-one restrictions of Lemma
6.8.9 and the p-inversion in Corollary 6.8.10.

## Layer 4: ordinary differential comparisons and the analytic family

### 4.1 Differential classes and the corrected congruence ideal

Use the ordinary cohomological family and Hecke algebra of KLZ17 §7.2:
local factors of the ordinary tame-level Hecke algebra, finite projective over
the weight Iwasawa algebra, and their parabolic quotient and ordinary filtration.
The two families have tame levels prime to p, with p any prime. For p≥5 use the cited KLZ construction; for p=3 prove the same differential and fractional-target comparisons from PadicFamilies §0.17 and its §§4.1–4.2, retaining any small-prime lattice corrections rather than claiming integral freeness or perfectness without proof. At p=2 use PadicFamilies §0.18 and its dyadic extensions of §§4.1–4.2: keep the full finite action, construct the differential comparisons on unsplit integral cohomology, and compare signed realizations only after inverting 2. Record the resulting lattice and congruence-denominator corrections in the fractional pairing; no integral Ohta comparison is inferred from a rational signed decomposition. Keep the full module distinct
from its parabolic image. Whenever a free rank-two lattice and free rank-one
ordinary pieces are used, retain the non-Eisenstein and p-distinguished hypotheses and prove or explicitly assume the actual freeness on the chosen branch domain. Theorem 7.2.8 supplies the cited p≥5 case; its hypotheses alone are not a proof of the dyadic lattice comparison.
The general pairing below is on the corrected cuspidal branch and fractional
module; it does not assert that every cohomological localization is free.

Construct the Λ-adic classes η_a and ω_𝐠 on the ordinary filtered coefficient
modules, with their specialization formulas, for a new cuspidal branch a of 𝐟.
Prove the higher-weight Ohta comparison required in KLZ17 §§9–10.1, including
the comparison between Ohta's ordinary differential classes and the classical
Eichler–Shimura realization. Follow the source proof through the Kato-class
calculation, Eisenstein products, density and comparison of pairings in §§9.1–9.5;
using the weight-two comparison alone is not sufficient. In particular, compare
Ohta's multiplicative-marked model with the point-marked model used here and
transport the coefficient twist of KLZ17 Theorem 7.2.3's proof: 1+k+ε_N,
where ε_N sends the mod-N cyclotomic character d to ⟨d⁻¹⟩_N. Prove this
on the actual geometric comparison and its differential/Hecke maps. Do not
identify the two markings or their q-expansion rational structures by notation.

Apply the November 2023 correction in KLZ17 §13. A cuspidal branch is in the
support of parabolic cohomology; the full/parabolic comparison becomes an
isomorphism over its fraction field, not necessarily over its integral branch.
Define I_a as the fractional image of **modular forms**, normalized to send the
eigenfamily to 1. It need not be the integral unit ideal; its localization at
arithmetic points is the unit ideal. Construct the exact pairing into the
fractional target, including ℤ_p[μ_N], rather than assuming a perfect integral
identification or substituting the cuspidal congruence ideal without hypotheses.

*Needs:* PadicFamilies §§0a.11–0a.22, 0.11, 0.13, 0.17–0.18, 4.0.1–4.0.3, 4.1–4.2 (ordinary towers and control);
IntegralIwasawaTheory §9.0; KatoEulerSystems §§2.2–2.3, 5.3–5.6 (explicit reciprocity and its parabolic comparison); §§0.1–0.2, 2.1.

*Sources:* KLZ17 §§7.5, 7.7, 9, Proposition 10.1.1 and §13 specify
this additional ordinary differential comparison. Its proof does not use §5.1.

### 4.2 Hida's three-variable Rankin–Selberg p-adic L-function

The target includes p=2 and p=3 using the control and differential comparisons of §4.1; prove the extension of KLZ17's p≥5 construction, rather than identifying an unavailable source function by notation. At p=2 construct the analytic function on the actual dyadic branch and fractional target, retaining its denominator ideal and finite-character action. Integral specializations carry the supplied control errors; the rational interpolation and reciprocity statements do not assert that those errors are units.

Construct the analytic L_p(a,𝐠,1+j_univ) using Eisenstein measures, ordinary
projection and the eigenfunctional, on the cuspidal branches and coefficient
rings of KLZ17 §7.7. Prove its coefficient target, tame-character decomposition,
base change and critical interpolation with the exact Euler, period, factorial
and Gauss-sum factors of Theorem 7.7.2. Compare its geometric-specialization
values with §2.1's independently constructed two-variable values.
No reciprocity theorem is used to define this analytic L-function.

*Needs:* §2.1; §4.1's eigenfunctional and congruence ideal; PadicFamilies §§0.7, 0.12, 0.14, 0.17–0.18 (weight space, Eisenstein measures and ordinary forms).

*Sources:* KLZ17 §§2.7, 7.7 and Hida's construction cited there.

## Layer 5: ordinary explicit reciprocity

### 5.1 Three-variable reciprocity and its proof

For every prime p and the ordinary family data constructed in §§3.2, 4.1–4.2, construct the regulator on
F^(−+)M(𝐟⊗𝐠)* using the shared big logarithm. Keep its kernel, poles, target
and specialization domain as in KLZ17 §§8.2.1–8.2.8. Pair it with η_a⊗ω_𝐠
and prove KLZ17 Theorem 10.2.2 on the corrected fractional coefficient module:

```text
⟨L(_cBF_1^(𝐟,𝐠)), η_a⊗ω_𝐠⟩
 = λ_N(a)⁻¹ (−1)^(1+j_univ)
   (c²−c^(−k−k′+2j_univ) ε_𝐟(c)⁻¹ ε_𝐠(c)⁻¹)
   · L_p(a,𝐠,1+j_univ).
```

The symbols k,k′,j_univ on this display are universal weight characters, with
powers and parity interpreted through those characters. Include the source
λ_N pseudo-eigenvalue and the coefficient extension for the tame characters.

The proof has the following required stages.

1. Prove the density of the geometric specializations used in §10.2 on each
   admitted branch product; retain the omission j=k=k′ in that source argument.
2. Specialize the differential pairing using §4.1, and the big logarithm using
   KLZ17 Theorem 8.2.8 on the supplied regulator. These are separate comparisons.
3. Use §3.2's moment formula and its p-stabilization/degeneracy-map comparison
   to express the specialized class as the Rankin–Eisenstein class.
4. Insert §2.2's **proved** geometric regulator formula and simplify every Euler,
   binomial, factorial, sign, smoothing and pseudo-eigenvalue factor.
5. Compare with §4.2's analytic specialization; conclude equality by density
   and torsion-freeness of the actual fractional target.

Prove the exchanged-factor law using the geometric permutation and the same
normalizations; it is the second law used after CM/Shapiro specialization.
Export coefficient and lattice comparisons for that specialization, without
assuming CM-specific congruence ideals are units. The proof does not invoke
AutomorphicCongruences, Selmer vanishing, or an independent axiom of reciprocity. At p=2 use PadicFamilies §4.6's dyadic regulator comparison, with the full cyclotomic action, and first prove reciprocity in the stated fractional module. An integral equality is exported only on a lattice where the supplied 2-primary control terms and torsion have been accounted for; equality after inverting 2 alone does not erase an integral error.

*Needs:* §§2.2, 3.2–3.3, 4.1–4.2; PadicFamilies §§0.18, 4.6;
PadicHodgeRegulators §§8.8–8.18. These regulator targets supply operators and
pairing compatibilities, not the evaluation on the Beilinson–Flach class.

## Layer 6: ordinary Rankin–Selberg Selmer applications

### 6.1 Arithmetic hypotheses and local conditions

Use KLZ17 Hypothesis 11.1.1: f,g new cuspidal forms of weights r,r′≥1, not both
1; p odd, p∤N_fN_g; both ordinary, non-Eisenstein modulo ϖ and p-distinguished.
At weight one choose an ordinary root and retain p-distinguishedness. For p=3 additionally require the residual Hom-vanishing alternative (H.4a) of EulerSystemsAndKolyvaginSystems §1.12 for T; the source p≥5 theorem uses (H.4b) instead. Verify all other Mazur–Rubin inputs from the explicit hypotheses below, on the specified lattice. Take
T=M_O(f)*⊗M_O(g)* on the lattices supplied by ordinary control. State the
big-image hypothesis Hyp(BI) **in full**:

- T/ϖT is irreducible over G_(ℚ(μ_p∞)).
- Some u∈G_(ℚ(μ_p∞)) has T/(u−1)T free of rank one over O.
- Some v∈G_(ℚ(μ_p∞)) acts as −1 on T.

For the noncritical-character Greenberg bounds also impose Hyp(NEZ): neither
α_fβ_g nor β_fα_g is a power of p. Do not replace Hyp(BI) by the much weaker
irreducibility of the two individual residual representations.

On T define T^(f)=F⁺M_O(f)*⊗M_O(g)*, T^(g) analogously, and the rank-three
saturated submodule T^(∅)=T^(f)+T^(g), as in KLZ17 §11.3. Construct their
Greenberg Selmer structures and comparison exact sequences; prove that the
modified Euler system of §3.2 has the T^(∅) local condition. Check explicitly
the hypotheses of EulerSystemsAndKolyvaginSystems §§8.40–8.41, including the
ordinary local no-zero and core-rank calculations: complex conjugation has
negative eigenspace of dimension two, so T^(∅) gives core rank 1 and T^(f)
gives core rank 0. There is no assumption that
reduction of the Greenberg quotient has no invariants in the descent theorem.

*Needs:* §3.2; SelmerIwasawaCohomology §§2.7–2.9, 2.22a–2.23a and Layer 3;
EulerSystemsAndKolyvaginSystems §§8.40–8.41; ArithmeticGaloisDuality's local/global
Euler characteristics.

*Sources:* KLZ17 §§11.1, 11.3–11.4.

### 6.2 Iwasawa divisibility and specialization bounds

Apply the generic Greenberg Kolyvagin bound to prove KLZ17 Theorem 11.4.3,
retaining the local H² correction term and its removal only under Hyp(NEZ).
Use §5.1's reciprocity and the Poitou–Tate sequence comparing T^(∅) and T^(f)
to prove Theorem 11.6.4: on a torsion-character component with nonzero analytic
L-function, the rank-two-condition Selmer complex has H¹=0 and torsion H²,
and its characteristic ideal divides the normalized L-function. Retain the
generator ξ of KLZ17 Definition 11.6.3 in the lattice `Hom_O(F^(−+)M_O(f⊗g)*,O)` and the resulting nonzero scalar Ω of §11.6, rather than naming an unspecified
unit multiple. These are one-sided bounds, not assertions of the main conjecture.

Prove derived specialization and the finite error comparisons giving Theorem
11.6.6. For τ a continuous O-valued character of Γ, the ranks of the degree-one
and degree-two specialized Selmer cohomology are bounded by the order of
vanishing of L_p(f,g,1+τ). If that value is nonzero, degree one vanishes and
degree two is finite, with the source length bound. Keep all the local and Tor
terms in deriving this from the Iwasawa divisibility.

*Needs:* §§5.1, 6.1; EulerSystemsAndKolyvaginSystems §§8.40–8.41;
SelmerIwasawaCohomology §§3.10, 2.19 (derived specialization and Poitou–Tate);
PadicMeasuresIwasawaAlgebras §4.6 (characteristic ideals).

*Sources:* KLZ17 §§11.4–11.6.

### 6.3 Bloch–Kato vanishing at critical specializations

Order r>r′ and take τ(z)=z^jχ(z), χ finite-order, with r′−1≤j≤r−2.
Use §6.1's standing hypotheses and Hyp(BI). In this range Hyp(NEZ) is automatic;
prove this local fact and the nonvanishing of the interpolation Euler factors.
For V_τ=T(τ⁻¹)⊗_O E, prove the Greenberg/Bloch–Kato comparison of KLZ17
Proposition 11.7.2. At p identify the rational Greenberg image with H¹_f using
the Hodge filtration and the required H⁰/H² vanishings; away from p compare the
unramified lattice with its saturation. Retain the finite kernel/cokernel at the
integral level.

If L(f,g,χ⁻¹,1+j)≠0, deduce the finite degree-two integral Bloch–Kato Selmer
cohomology of Theorem 11.7.3, and export both rational consequences

```text
H¹_f(ℚ,V_τ)=0,                 H¹_f(ℚ,V_τ^∨(1))=0.
```

The first follows from §6.2 and the local comparison; the second from global
Selmer duality and finiteness of degree two. Supply those maps and the agreement
with the supplier's classical Selmer kernel. Do not equate degree-two Selmer
cohomology with the degree-one group without this duality and Tate twist.
Equal weights give an empty critical interval and no vanishing assertion from
this theorem; the case r<r′ is obtained by interchanging f and g.

**Check.** For (r,r′)=(2,1), the interval consists of j=0. For (4,2) it is
j=1,2. Neither is the geometric interval 0≤j≤min(r−2,r′−2).

*Needs:* §§4.2, 6.2; SelmerIwasawaCohomology's Bloch–Kato structures and
Selmer duality; ArithmeticGaloisDuality. Source: KLZ17 §§11.7.1–11.7.3.

### 6.4 Elliptic curves twisted by odd Artin representations

Prove KLZ17 Theorem 11.7.4. Let E₀/ℚ be an elliptic curve without CM, ρ an odd
irreducible two-dimensional Artin representation over a number field L, and P|p.
Assume gcd(N_E₀,N_ρ)=1, p≥5, p∤N_E₀N_ρ, surjectivity of the action on T_pE₀,
ordinary reduction at p, and distinct eigenvalues of ρ(Frob_p) modulo P. If
L(E₀,ρ,1)≠0, prove finiteness of the ρ-isotypical p-primary Selmer component over
the splitting field F of ρ, using a specified stable O-lattice in ρ. Relate the
integral Hom description to the E-isotypical component, with its finite
restriction/descent errors. Deduce the corresponding Mordell–Weil rank-zero and
Tate–Shafarevich finiteness statements for that component. Extend the same conclusion to p=3 when the tensor representation also satisfies the full hypotheses of §6.1, including Hyp(BI) and (H.4a); prove these additional image conditions separately whenever a p=3 arithmetic instance is exported. Do not assert that the p≥5 image-theorem argument proves them at p=3.

Use modularity of E₀ and of ρ^∨, verify Hyp(BI) for this tensor product using
the coprime-conductor large-image theorem, and apply §6.3 at weights (2,1),
j=0. Transport the Tate dual to E₀[p∞]⊗ρ^∨ explicitly, as in the source proof.
The required large-image result is a target here in exactly the needed domain
(KLZ17 Remark 11.1.3 and Loeffler's image theorem cited there); it is not inferred
from surjectivity of the elliptic factor alone without the independence argument.

*Needs:* §6.3; SerreModularityByCompatibleSystems S7/odd-artin-weight-one-modularity;
EllipticCurveModularity and EllipticCurves' Selmer comparison; ArithmeticGaloisRepresentations'
Artin realizations; the tensor-product image theorem just specified. Source:
KLZ17 Theorem 11.7.4 and its proof. No Coleman-family theorem is an input.

## Layer 7: Coleman-family classes and reciprocity

### 7.1 Analytic class construction

For p>2 and noble p-stabilizations of cuspidal newforms of tame level prime to p, with
distinct Hecke roots, take sufficiently small affinoid neighborhoods V₁,V₂ and
the rank-two Coleman representations of PadicFamilies §4.9. Construct the analytic
Beilinson–Flach class of LZ16 Theorem 5.4.2, with its distribution-valued
cyclotomic coefficients, norm relations, geometric moments and coefficient
change. Prove the cyclotomic compatibility congruences and bounded-order
interpolation of LZ16 §3 needed to build this class, using the supplier's actual
overconvergent cohomology and moment maps. On the shrunk neighborhoods retain
slope bounds λ₁,λ₂, the distribution order λ₁+λ₂ and the integer h≥floor(λ₁+λ₂)
of Theorem 5.4.2's construction; prove the required norm estimates. Construct its comparison with §3.2
on the ordinary overlap, including smoothing, p-stabilization and lattice maps.
A regulator of a representation alone does not construct this class.

Retain the noble-neighborhood and shrinking hypotheses; no repeated-root or
critical-slope case is included by erasing them. For a p-regular weight-one
specialization of the second family, construct the finite-flat neighborhood
and differential comparison of LZ16 §4.7 and Remark 7.1.6, rather than evaluating
an expression with negative TSym degree.

*Needs:* §§0.1–0.2, 1.1–1.2, 2.2, 3.1; PadicFamilies §4.9;
LocallyAnalyticDistributions' distribution algebras and moments;
PhiGammaModulesAndIwasawaCohomology's family coefficient and base-change APIs.

*Sources:* LZ16 §§2–5, especially Theorems 3.5.9 and 5.4.2.

### 7.2 Geometric p-adic L-function and critical interpolation

Use LZ16 §9.1's domain: the product ε_Fε_G of tame characters is nontrivial
and not of p-power order, and shrink the neighborhoods so an admitted c gives
a unit smoothing factor. Using the supplied triangulation and regulator, construct η_F, ω_G and the
pairing of LZ16 §§6–7 with its exact logarithm/dual-exponential interpolation,
Gauss sums and local membership. Define the geometric p-adic L-function as in
LZ16 Definition 9.1.1 after the stated smoothing-factor localization. Prove
its geometric-specialization formula from §2.2, not by defining the right side
to be the syntomic regulator. On an ordinary overlap compare with §5.1's
independently constructed Hida function.

Carry out the analytic argument of LZ16 §§9.2–9.3: for fixed t≥0 construct the
two-variable Eisenstein product with θ^t, its bounded-degree overconvergent
projection and eigenfunctional; prove its geometric comparison by density and
its critical interpolation via the classical holomorphic projection. Prove
Theorem 9.3.2 on its exact domain k≥0, k′≥−1,
(k+k′+1)/2≤j≤k, with classical specializations and the source's tame-character
and smoothing hypotheses. Retain the Euler and period factors and the stated
meromorphic domains of the auxiliary functions. Construct each analytic two-variable slice as a section with at most simple poles along `{0,…,2t−2}∩V₁` times V₂ (empty at t=0), as in LZ16 §9.3: multiplication by the product of the local equations of those weight divisors must extend it analytically. This pole-controlled analytic construction is a target here, not an assumed meromorphic-function API of RigidAnalyticGeometry. This supplies a genuine
comparison with complex L-values for the geometrically defined function.

The Coleman reciprocity export is the geometric three-variable function together
with these **independently constructed analytic two-variable slices** and their
critical interpolation. This is the corrected formulation of LZ16 §9, rather
than an assumption of the unrestricted analytic construction invoked in its
original Theorem 7.1.5. The dependence on t, the domains of the projectors and
all transition comparisons are part of the theorem. On their admitted domains,
prove equality of a slice with the restriction j=k−t of the geometric function.
The ordinary applications in Layer 6 use the independently constructed Hida
function and do not depend on Coleman-family arguments.

*Needs:* §7.1; §§2.1–2.2, 5.1 for ordinary comparison only; PadicFamilies §4.9 (the specified rank-one regulator); PhiGammaModulesAndIwasawaCohomology §§3.6, 4.5, 5.4 (cohomology, coefficient change and analytic Iwasawa comparison); RigidAnalyticGeometry §7.3 (identity principle); the pole-controlled slice construction in this section.

*Sources:* LZ16 Theorems 7.1.4–7.1.5 and §§9.1–9.3, including Theorem 9.3.2.

## Downstream consumers

AutomorphicCongruences §§2.15–2.16 specializes Layers 3–5 against a CM Hida
family, applies Shapiro and the critical twist, and proves its CW/CGS integral
normalizations and two local laws. Its §2.20 consumes Layer 7 on the noble,
distinct-root domain; its source-specific p-irregular, small-prime and lattice
extensions remain explicit targets there. ModularIwasawaMainConjectures consumes
those CM/main-conjecture comparisons through AutomorphicCongruences. General
ordinary Rankin–Selberg Bloch–Kato vanishing is the direct export of Layer 6.

## Scope and ownership

This roadmap owns the elliptic Eisenstein and Rankin–Eisenstein classes, their
coefficient and regulator calculations, the ordinary and Coleman Beilinson–Flach
classes, ordinary differential adapters and Rankin–Selberg analytic comparisons,
and their ordinary arithmetic applications. It constructs every additional
coefficient/realization adapter named above; a literature citation is the
specification of a target to prove, not a replacement for that target.

Generic curves, Tate modules, motivic cycle complexes, syntomic cohomology,
local regulators, ordinary/Coleman families and Selmer complexes retain their
existing suppliers. Generic Euler-to-Kolyvagin transport and the Greenberg
bounds belong to EulerSystemsAndKolyvaginSystems §§8.40–8.41. The CM/Shapiro
specialization, its extra integral normalization and the main-conjecture
arguments belong to AutomorphicCongruences, which is never an input here.

## Exact supplier contracts

### From Mathlib and implemented Tau Ceti

Use Mathlib's `TensorProduct`, `PiTensorProduct`, `SymmetricPower` and
`SymmetricAlgebra`, `DividedPowerAlgebra`, linear maps, finite free modules, polynomials and factorials directly, and its `ModularForm`, `CuspForm` and
Eisenstein-series APIs. Tau Ceti's `TauCeti.ContCohomology.H1` supplies continuous
cohomology in degree one. Those carriers do not yet state the geometric classes
or the headline reciprocity law. Section 0.1 consumes the implemented symmetric-tensor carrier and the shared
shuffle/divided-power comparison, and adds the coefficient operations specified there; §0.2 supplies the coefficient realization, using the named roadmaps.
Mathlib's `SymmetricPower` in
[LinearAlgebra/TensorPower/Symmetric.lean](https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/LinearAlgebra/TensorPower/Symmetric.lean)
is the **quotient** by permutation relations, whereas KLZ's TSym is the
invariant-tensor object. Use Tau Ceti’s `TensorPower.symmetricTensors` and AbelianSchemesAndArithmeticModuliPartII §§P0.1, P0.3, P0.5–P0.6 for the invariant submodule, shuffle product and free-module divided-power comparison. Section 0.1 extends the comparison to finite locally free coefficients and sheaves; also construct the rational comparison with that quotient; do not redefine Mathlib's quotient under a different name.
The auxiliary Lean file
states no theorem with abstract stand-ins for the missing geometric objects.

### From ModularCurves and ModularCurvesPartII

Consume the point-marked moduli scheme and universal elliptic curve, Tate local
system, Hodge bundle, diagonal, degeneracy and isogeny maps, and curve compactifications and q-expansion/comparison operations. The compactified Kuga–Sato fibre powers and rational Scholl projector come instead from WeightsInEtaleCohomology §§5.2, 5.5; §0.2 compares their restrictions with the coefficient projector here. CohomologyComparisons §6.2 supplies the canonical subgroups used on the ordinary modular locus. Targets
§§0.1–0.3 and 1.2 construct their coefficient and Abel–Jacobi adapters. Source
matrix labels are compared on the geometric moduli maps; no source label is
silently substituted for another marking problem.

### From MotivicEtaleKTheory, SchemeKTheoryOperations and the cohomology suppliers

MotivicEtaleKTheory §§1.1–1.4, 2.0b, 2.3–2.4 supplies cycle complexes, supports,
products and higher Chern classes. SchemeKTheoryOperations §7.3a supplies
realization-compatible regulator operations. EtaleCohomologyFoundations supplies
cohomology with coefficients, trace, Gysin and spectral sequences.
CohomologyComparisonsPartII §§1.1–1.6, 2.2 supplies the filtered coefficient and rigid syntomic complexes. CohomologyComparisons §4.8 owns the syntomic/étale period comparison on the projective horizontal-pair domain specified by the `rigid-syntomic-etale-period` supplier contract of CohomologyComparisonsPartII. This domain is retained when constructing the coefficient adapter of §0.2.
The Kuga–Sato coefficient realization, motivic-to-syntomic regulator adapter,
finite-polynomial operations and projective-eigensummand Abel–Jacobi square are
explicitly built in §§0.2–0.3 and 1.2. None is inferred from a period map on a
larger unsupported open-scheme domain.

### From AutomorphicLFunctionsAndLocalFactors and WeightsInEtaleCohomology

AutomorphicLFunctionsAndLocalFactors §§AL.3.5–AL.3.6 supplies global Rankin–Selberg unfolding and continuation, and §AL.3.15 supplies the rational comparison interface. Section 2.1 here constructs the classical series, bad Euler corrections, exact integral normalization and Shimura algebraicity in the KLZ convention, and the coprime elliptic–Artin comparison. WeightsInEtaleCohomology §§5.2, 5.5 supplies the smooth projective Kuga–Sato compactifications, good-prime models and Scholl projector. Sections 0.2 and 1.2 construct the coefficient-projector and Abel–Jacobi comparisons on those actual varieties.

### From PadicFamilies, IntegralIwasawaTheory and KatoEulerSystems

PadicFamilies §§0.17–0.18, 4.1–4.2 and IntegralIwasawaTheory §9.0 supply ordinary cohomology,
weight control and filtered Galois representations. PadicFamilies §4.6 supplies
the unramified-coefficient big logarithm; §4.9 supplies noble Coleman-family
cohomology, triangulations and its regulator. The additional distribution-class
interpolation is §7.1 here. PadicFamilies §4.0.1 supplies the normalized theta/Siegel units,
with their further comparisons in KatoEulerSystems Layer 0;
its §§2.2–2.3 and explicit reciprocity theorem supply the Kato-class calculation
used in §4.1. No theorem about Beilinson–Flach classes is an input to that proof.
The Rankin–Selberg analytic constructions of §§2.1, 4.2 and 7.2 are separate
from PadicFamilies' one-form p-adic L-functions.

### From local p-adic Hodge theory and analytic geometry

PadicHodgeRegulators supplies Bloch–Kato exponentials and ordered pairings,
crystalline Perrin–Riou regulators and interpolation in Layer 8.
PhiGammaModulesAndIwasawaCohomology supplies family trianguline cohomology,
regulators and base change. LocallyAnalyticDistributions and
PadicMeasuresIwasawaAlgebras supply distributions, completed tensors, moments
and characteristic ideals; RigidAnalyticGeometry supplies affinoid base change
and identity principles. No generic regulator theorem evaluates the distinguished
Rankin–Eisenstein class: Layer 2 proves that evaluation.

### From SelmerIwasawaCohomology and EulerSystemsAndKolyvaginSystems

Consume SelmerIwasawaCohomology's unramified, Greenberg and Bloch–Kato conditions,
Selmer complexes, derived base change and Poitou–Tate duality, together with
ArithmeticGaloisDuality's compact-coefficient cochains and Euler characteristics.
EulerSystemsAndKolyvaginSystems §§2.1–2.6 supplies Euler-system carriers and
Euler-factor modification, and §§8.40–8.41 supplies the Greenberg-compatible
Euler-to-Kolyvagin map and KLZ Appendix 12 bounds, including their local H²
correction. Section 6.1 verifies their arithmetic hypotheses, and §§6.2–6.4
supplies the Rankin–Selberg regulator, local-condition and modularity comparisons.
There is no dependency from these generic system targets back to this roadmap.

### From the modularity and image suppliers

SerreModularityByCompatibleSystems `S7/odd-artin-weight-one-modularity` supplies
the classical weight-one form of an odd irreducible two-dimensional Artin
representation over ℚ. EllipticCurveModularity supplies the weight-two modular
form of an elliptic curve over ℚ. ArithmeticGaloisRepresentations supplies the
Galois realizations and stable lattices, and EllipticCurves together with
SelmerIwasawaCohomology supplies their classical Selmer comparison. The specific
tensor-product image/independence argument needed in §6.4 is built there, with
the hypotheses of KLZ17 Remark 11.1.3; it is not part of generic modularity.

## References

- **KLZ15.** G. Kings, D. Loeffler, S. L. Zerbes, *Rankin–Eisenstein classes for
  modular forms*, [arXiv:1501.03289v2](https://arxiv.org/abs/1501.03289v2).
  §§2–5; §§6.3–6.5, especially Proposition 5.4.1 and Theorem 6.5.9.
- **KLZ17.** G. Kings, D. Loeffler, S. L. Zerbes, *Rankin–Eisenstein classes and
  explicit reciprocity laws*, [arXiv:1503.02888v6](https://arxiv.org/abs/1503.02888v6).
  §§3–10, especially Theorems 3.3.4, 8.1.3, 8.2.8, 10.2.2; §§11.1–11.7 for
  the ordinary applications; Appendix 12 for Greenberg descent; §13 for the
  November 2023 correction. Locators refer to this version, not journal pagination.
<a id="lz25"></a>

- **LZ25.** D. Loeffler, S. L. Zerbes, *Poles of p-adic Asai L-functions and distinguished representations*, International Mathematics Research Notices 2025 (24), rnaf363, [DOI](https://doi.org/10.1093/imrn/rnaf363), [arXiv:2501.11472v2](https://arxiv.org/abs/2501.11472v2). §§3.1–3.3 (Proposition 3.3, Definition 3.8, Lemma 3.12, Proposition 3.13) and Appendix A give the Asai improved-Eisenstein construction and depletion comparison used as a proof model for the Rankin targets here. The permitted slice and poles are part of that comparison, not an unrestricted analytic extension.
- **LZ16.** D. Loeffler, S. L. Zerbes, *Rankin–Eisenstein classes in Coleman
  families*, [arXiv:1506.06703v2](https://arxiv.org/abs/1506.06703v2).
  §§3–7 and the essential addendum §§9.1–9.3.
- **LLZ14.** A. Lei, D. Loeffler, S. L. Zerbes, *Euler systems for Rankin–Selberg
  convolutions of modular forms*, [Annals PDF](https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n2-p06-p.pdf).
  §§6.8–6.10 for smoothing and the cyclotomic construction.
- **MR04.** B. Mazur, K. Rubin, *Kolyvagin systems*, Mem. Amer. Math. Soc. 168 (2004), no. 799, viii+96 pp.
  §5.3 and Appendix A, extended with Greenberg local conditions in KLZ17 Appendix 12.
- The Kings elliptic Eisenstein–Iwasawa and Bannai–Kings syntomic Eisenstein
  formulas, Hida's Rankin–Selberg measure, and Loeffler's tensor-product image
  theorem are used in the exact versions cited by KLZ15 §§4–6 and KLZ17
  §§4, 7.7, 11.1. Their needed statements are targets §§1.1, 3.1, 4.2 and 6.4
  above, not unnamed arithmetic assumptions.
