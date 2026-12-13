# Roadmap: congruence and Galois laws for modular categories

Prove the general congruence, cyclotomic rationality and signed-permutation
Galois theorem for every modular representation of a modular category.
This supplies the general theorem used by quantum and finite-group
specializations. Exact matrix certificates and abstract admissible modular
data retain their separate owners: an abstract matrix datum is not thereby
realized by a modular category.

## Scope and conventions

Let k be an algebraically closed field of characteristic zero. Let A be a
braided spherical fusion category over k with nonsingular modular S-matrix,
finite nonempty simple-class set I, and unit class 0. Use actual pivotal
traces, dual classes, braiding and ribbon twist, rather than an independently
supplied pair of matrices. No unitarity or positivity of every simple
dimension is assumed. The complex positive square root of global dimension
is a separate normalization option, not a hypothesis over general k.

Use the Dong–Lin–Ng conventions

    S_D[i,j] = ptr(c_(V_j,V_i*) ∘ c_(V_i*,V_j))
    Θ[i,j] = δ_(i,j) θ_j
    C[i,j] = δ_(i,j*)
    p± = Σ_i d_i² θ_i^±1.

The trace is on the actual tensor product in the displayed double braiding.
Let N be the Frobenius–Schur exponent; prove N = ord(Θ) and N ≥ 1.
Let Γ(L) be the kernel of reduction SL₂(ℤ) → SL₂(ℤ/Lℤ).
The least such L for a representation kernel is its congruence level.
Write the generators as s = [[0,-1],[1,0]], t = [[1,1],[0,1]].

A modular representation is any ordinary lift ρ of the actual projective
modular representation of A. Put s_ρ = ρ(s), t_ρ = ρ(t), and n = ord(t_ρ).
Keep N and n distinct. A finite-image representation of SL₂(ℤ), or a pair
of finite-order generators satisfying its presentation, is not an input
substitute for the modular-category realization.

## Layer 0: actual matrix and normalization comparisons

### 0.1 From the existing braided modular data

For k = ℂ, consume BraidedFusionAndModularData §§1.1, 2.3 and 3.1–3.2
and PivotalSpherical's actual spherical trace, duality and ribbon structure,
under each supplier's stated field hypotheses. For general algebraically
closed characteristic-zero k, prove here the corresponding finite trace,
fusion/Verlinde, nonvanishing and modular-matrix comparisons on the actual
categorical data. The complex supplier is only the complex specialization;
it does not establish these general-k statements by itself. Use algebraic
categorical identities without assuming an ordering or positive square root
on k. Generic category and trace definitions retain their existing owners.
Identify the same simple objects, dimensions, Gauss sums and charge
conjugation. Its inverse-twist T convention must be converted explicitly:
prove Θ = T⁻¹ and the first-index dual permutation relating S_D to its
trace matrix. Prove the resulting ordered matrix identities

    (S_D Θ)³ = p+ S_D²,
    S_D² = p+ p- C,
    p+ p- = dim(A) ≠ 0.

Do not change the supplier's conventions or infer an ordinary lift from
its projective generator equations alone. The finite order of the twist
and its identification with the Frobenius–Schur exponent are categorical
theorems to prove using the generalized-indicator construction.
Source: [DLN] §1.3, printed pp. 2128–2129; [NS07] Theorem 7.7.

### 0.2 All ordinary lifts

For every sixth root ζ of p+/p-, construct the lift

    ρ_ζ(s) = (ζ³/p+) S_D,
    ρ_ζ(t) = Θ/ζ.

For every twelfth root x of unity, set
ρ_ζ,x(s) = x⁻³ρ_ζ(s), ρ_ζ,x(t) = xρ_ζ(t).
Prove the generator relations and that every ordinary lift is of this
form. Prove the character comparison, including ρ(s)² = x⁶C.
The choices need not be unique; existence and coverage are the targets.
The anomaly-free canonical lift is treated separately with p+ as the
chosen square root. Source: [DLN] §§1.2–1.3, equations (1-2), (1-7), (1-8).

## Layer 1: the projective congruence theorem

Construct the generalized Frobenius–Schur indicators and the modular-group
action used in [NS10], retaining the actual spherical category and its
center comparisons. Prove that the kernel of the projective modular
representation is a congruence subgroup of exact level N. This includes
containment of Γ(N) and the minimality argument, not only finite image.
Source: [NS10] Theorem 6.8; [DLN] §1.3 and the proof of Theorem II(i).
The center's canonical representation and cyclotomic field comparison
are separate intermediate targets, with [NS10] Theorems 6.7 and 7.1.

## Layer 2: congruence kernels of every linear lift

For an arbitrary positive-dimensional projective representation of SL₂(ℤ)
whose kernel has exact congruence level L, prove every ordinary lift has
congruence level m satisfying L | m | 12L. Prove the finite-quotient
projective cocycle, its inflation under reduction, and the lifting lemmas.
The essential arithmetic input is the specified Schur-multiplier theorem
for SL₂(ℤ/Lℤ): its second cohomology is trivial unless 4 | L, and the
reduction from level 2L kills the inflation obstruction. Handle L = 1
separately from the source's multiplier theorem stated for L > 1.

Prove that the twelfth-root characters are trivial on Γ(12), and prove
the level/order comparison of [DLN] Lemma A.1 for normal congruence
subgroups, consuming the prime-in-progression theorem in its nonzero
lower-left-entry case and treating triangular matrices separately.
Apply the result to Layer 1
to obtain, for every modular representation of A,

    Γ(n) ≤ ker(ρ),  ker(ρ) has exact level n,  N | n | 12N.

Source: [DLN] Theorem 2.1, Lemma 2.2, Theorem 2.3, Lemma A.1 and
Theorem II(i), printed pp. 2131–2134 and the appendix.
Consume existing group cohomology, inflation, finite reduction and
presentation carriers. The specialized multiplier computation and lift
comparison are owned here; the general cohomology theory is not rebuilt.

## Layer 3: rationality in the actual lifted cyclotomic field

For every lift, choose a primitive n-th root ζ_n in k and the actual
embedded field K_n = ℚ(ζ_n). Prove every entry of ρ(γ), for every γ,
lies in K_n. Preserve the simple-class basis used by the category.
A conjugate representation in an arbitrary unrelated basis need not have
the same entrywise field statement. Prove compatibility with the
twelfth-root character comparison and each lift's own n.
Source: [NS10] Theorem 7.1; [DLN] Theorem II(ii).
Finite level and eigenvalues alone do not supply this rationality proof.

## Layer 4: signed permutations and the square Galois action

For every σ in Gal(K_n/ℚ), prove

    G_σ = σ(s_ρ) s_ρ⁻¹ is a signed permutation matrix,
    σ²(ρ(γ)) = G_σ ρ(γ) G_σ⁻¹  for every γ in SL₂(ℤ).

Here σ² is composition of field automorphisms, not entrywise squaring.
With G_σ[i,j] = ε_σ(i) δ_(σ̂(i),j), prove
σ²(t_ρ[i,i]) = t_ρ[σ̂(i),σ̂(i)]. Construct the permutation and signs on
the same simple labels. For a relatively prime to n and ab ≡ 1 mod n,
prove the exact formula, with σ_a(ζ_n) = ζ_n^a,

    G_(σ_a) = t_ρ^a s_ρ t_ρ^b s_ρ t_ρ^a s_ρ⁻¹.

Prove independence of the integer representative b and the corresponding
group-element comparison in the finite quotient. Use 0.1's general-k
Verlinde eigenvalue/character comparison for the same fusion coefficients;
reuse the complex supplier only in its complex specialization. Prove
the generalized-indicator technical lemma, rather than assume it from
an approximate matrix calculation. Source: [DLN] Theorem II(iii)–(iv),
§4, Lemma 4.2 and its proof in §5.

The unnormalized twist Θ does not satisfy the same square Galois law
for every modular category. Retain [DLN] Example 4.6 and Proposition 4.7:
the additional unnormalized law is tied to the anomaly being a fourth
root of unity. Do not drop the lift's scalar normalization.

## Layer 5: exported comparisons and acceptance

Export the actual finite-quotient representation, the exact level, embedded
cyclotomic entry witnesses, signed permutations and the square-action law
to ModularRepresentationCertificates. QuasiHopfAlgebrasAndTwists and
QuantumGroupModularData retain ownership of their categorical and
normalization specializations as downstream applications, rather than
construction suppliers. This roadmap supplies the general theorem.
ModularDataClassificationCertificates §2.1 owns its twelve-lift bookkeeping.
An application there must independently match a genuine categorical datum
and check its remaining admissibility clauses. These four conclusions
do not prove every item of its LiftConditions for an arbitrary abstract
datum, a bound on all possible ranks, or completeness of an enumeration.

| Construction input | Existing owner and exact use |
| --- | --- |
| Actual fusion, spherical trace, duality and ribbon data | PivotalSpherical and BraidedFusionAndModularData §§1.1, 2.3, 3.1–3.2 under their field hypotheses; the matrix-convention adapter and the needed general-k algebraic comparisons are owned here |
| Group cohomology and inflation | CohomologyOfGroups; the finite-quotient multiplier and obstruction calculations of Layer 2 are owned here |
| Modular-group presentation and reduction maps | BraidedFusionAndModularData §3.2 and ModularRepresentationCertificates §§1.1–1.2, 4.1–4.2; no reverse finite-image implication is used |
| Cyclotomic fields, Galois automorphisms and exact finite matrices | Mathlib; actual field embeddings and simple-label entry witnesses are owned here |

The generalized-indicator definitions, equivariance and NS congruence
theorems are explicit construction targets in Layers 0–4. A citation to
their external statements is not a claim of an implemented main supplier.

Dependency order: 0.1 → 0.2; 0.1 → 1; 0.2 + 1 → 2;
0.1 + 0.2 + the cyclotomic indicator comparison → 3;
0–3 + the §5 indicator lemma → 4; 0–4 → 5.
All construction roadmap suppliers must be on main before this roadmap
merges. No downstream quantum, quasi-Hopf or classification target is
a construction prerequisite, so the new general supplier introduces no
reverse dependency. Analytic modular forms, VVMF reconstruction and
numerical enumeration are not constructed here.

Acceptance requires complete theorem statements for every ordinary lift,
actual matrix/trace comparisons, exact minimal levels and all-γ laws,
the finite-quotient and cyclotomic embeddings, and proofs of the named
multiplier/indicator inputs. All implementation targets remain unproved;
this roadmap has no Lean implementation or native verification claim.

## Sources and credits

- [DLN] C. Dong, X. Lin and S.-H. Ng, *Congruence property in conformal
  field theory*, Algebra & Number Theory 9 (2015), 2121–2166,
  [published paper](https://msp.org/ant/2015/9-9/ant-v9-n9-p03-s.pdf),
  Theorem II, §§1.2–1.4, 2, 4–5 and Appendix A.
- [NS10] S.-H. Ng and P. Schauenburg, *Congruence subgroups and
  generalized Frobenius–Schur indicators*, Communications in Mathematical
  Physics 300 (2010), 1–46, Theorems 6.7–6.8 and 7.1.
- [NS07] S.-H. Ng and P. Schauenburg, *Frobenius–Schur indicators and
  exponents of spherical categories*, Advances in Mathematics 211 (2007),
  34–71, Theorem 7.7.

Source qualification: the selected published [DLN] statements, normalization
formulas, local lifting proof, Galois reduction, indicator-lemma proof and
appendix level argument were read. Its [NS07], [NS10], Beyl and signed-S
inputs remain transitive proof dependencies; their full proofs have not
been independently qualified in this submission. The complete categorical
and arithmetic constructions remain unproved targets.

Scope selected by **Jin-Cheng Guu**; continuing the original **sol 6.1**
roadmap campaign with Codex source and interface review. The cited
textbooks and papers supply the mathematics and retain their authors' credit.
