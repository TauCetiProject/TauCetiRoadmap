# Roadmap: Explicit reciprocity over local fields with finite p-basis

**Summary.** Construct the filtered de Rham period rings with connection for
a complete discretely valued field of mixed characteristic whose residue
field has finite p-basis. Build the one-dimensional `p`-divisible-group
regulator on norm-compatible Milnor symbols and compute it by Kato's
generalized explicit reciprocity law. It gives a product of iterated
logarithmic derivatives at division points. DerivedDeRhamCohomology supplies
the finite p-basis theory, PadicPeriodRings supplies the perfect-residue-field
periods, and KatoEulerSystems and NonordinaryCMSpecialValues use the
height-two modular and relative-height-one CM instances, respectively.

## Conventions

`K` is a complete discretely valued field of characteristic zero with
characteristic-`p` residue field `κ` and `[κ : κ^p] < ∞`. Use the
continuous differentials `Ω̂^i_K = (lim_n Ω^i_(O_K/ℤ_p)/p^n)[1/p]`,
and their relative form over a constant subfield when specified.
Use the divided-power filtration on the period rings and the finite
filtration quotients as coefficients for completed Galois cohomology. The Chern symbol is the cup of the Kummer classes
in the written order.

## Layer LER.1: Period rings and the connection

### LER.1.1 Relative de Rham period rings and horizontal resolution

For the bases `ℤ_p` and `O_K`, construct the crystalline period algebras of
`Spec(O_(K̄)/p^n)` over the base with its canonical PD structure on `(p)`.
Take the inverse limit in `n` of the algebras and of the divided-power
ideals separately. For each filtration cutoff rationalize the quotient
by that ideal, then take the inverse limit over the cutoffs. Invert the
cyclotomic period line to obtain the full filtered rings. Write
`B_0 = B_(dR,K̄/ℚ_p)` for the horizontal periods and
`B_K = B_(dR,K̄/K)` for the period ring with connection over `K`.
The base map induces `B_0 → B_K`; prove compatibility with Galois action
and with the cyclotomic period. Prove in the p-basis coordinates of
Kato §§2.1.7–2.1.10 that the image is horizontal and that, for
`i ≤ j`, the sequence

```text
0 → Filⁱ B_0 / Filʲ B_0 → Filⁱ B_K / Filʲ B_K
  → Ω̂¹_K ⊗ (Fil^(i−1) B_K / Fil^(j−1) B_K) → ⋯
```

is exact, with differential induced by the connection and the analogous
shift in each degree. Show independence of the p-basis lifts used to prove
exactness. Compare the horizontal periods with PadicPeriodRings §3.1
in the perfect-residue case.

*Needs:* CrystallineCohomology §§CR.1.1–CR.1.3;
DerivedDeRhamCohomology §0.23; PadicPeriodRings §§3.1–3.3.
Source: Kato 1999 §§2.1.1–2.1.12 and Kato 2004 §§10.1–10.5.

**Checks.**

- A perfect residue field gives no positive-degree differential terms.
- For the fraction field of the `p`-adic completion of
  `ℤ_p[q]_(p)`, the direction `dq` is present.

### LER.1.2 Filtered period cohomology and the regulator comparison

For each finite filtration quotient work in the ind-category of
pro-systems of discrete `p`-primary Galois modules as in Kato
§§2.2.3–2.2.5. Apply continuous Galois cohomology at the
`p`-power stages, retaining the inverse system and then the filtered
colimit over denominators. Use the same construction componentwise
for finite étale `K`-algebras. Justify the passage from these objects
to the rational vector-space comparisons used below.

Let `e = log_p[κ : κ^p]`. For a continuous finite-dimensional
`ℚ_p`-representation `V`, put
`D = (B_K ⊗_(ℚ_p) V)^(G_K)` with filtration induced by `B_K`
and connection induced from the period ring. The de Rham condition
is that the comparison `B_K ⊗_K D → B_K ⊗_(ℚ_p) V` is a
filtered isomorphism. For de Rham `V`, use the graded filtration of
`ℂ_K ⊗_(ℚ_p) V` with grade `a` equal to
`ℂ_K(a) ⊗_K gr^(−a) D` (§2.3.4, with `ℂ_K` the completion of
an algebraic closure of `K`). For
`(Filⁱ B_K / Filʲ B_K) ⊗ V`, prove that `H⁰` is
`Filⁱ D / Filʲ D` via the invariant period comparison, that the cup
with `log χ_cyc` gives the isomorphism from `H⁰` to `H¹`, and that
`H^q = 0` for `q ≥ 2`. The degree-one map sends `x` to the
cocycle `g ↦ log χ_cyc(g) · x`. Prove first the trivial-coefficient
calculation, in which `H⁰` and `H¹` are `K` if `i ≤ 0 < j` and
zero otherwise (§§2.2.6, 2.3.3(1)).

For the horizontal quotient
`(Filⁱ B_0 / Filʲ B_0) ⊗ V`, the horizontal resolution identifies
`H^(e+1)` with the cokernel of

```text
∇ : Ω̂^(e−1)_K ⊗ (Fil^(i+1−e) D / Fil^(j+1−e) D)
  → Ω̂^e_K     ⊗ (Fil^(i−e) D   / Fil^(j−e) D).
```

Use the spectral sequence of the resolution and the degree-one
comparison just fixed. To define the dual exponential on `H^(e+1)(K,V)`, use the coefficient
map from `V` to `(Fil⁰ B_0 / Filʲ B_0) ⊗ V`. For sufficiently
large `j` the target stabilizes to the displayed cokernel with
`i = 0` and no denominator filtrations (§2.3.3(2), Kato 2004
§10.5). A negative degree of differentials is zero. When `e = 0`
the map therefore lands in `Fil⁰ D` and agrees with
PadicHodgeRegulators §1.4 in its coefficient convention
`exp*_(K,V^*(1))`.

For a `p`-divisible group `G/O_K`, use the two crystalline
Dieudonné maps induced by Tate-module vectors for `G` and its
Cartier dual, and compare their composite with the cyclotomic
pairing. Prove that `V_pG` is de Rham with
`D_dR(V_pG) ≅ K ⊗_(O_K) D(G)`, where `D(G)` is the covariant
Dieudonné evaluation. Obtain it by evaluating the contravariant
crystal of `G^D` over `O_K/p^n` on the identity thickening for
each `n` and taking the compatible inverse limit. Construct its
continuous connection from the crystalline connection and compare
it with the period connection. Identify the
Hodge exact sequence with
`0 → coLie(G^D)_K → D_dR(V_pG) → Lie(G)_K → 0`,
where the first term is `Fil⁰` and the second graded piece is
in degree `−1` (§2.4).

*Needs:* §LER.1.1; AbelianSchemesAndArithmeticModuli §A4.CR.7.2;
FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.7–R07.1.9,
R07.1.12–R07.1.14, R07.2.20; PadicHodgeRegulators §1.4.
Sources: Kato 1999 §§2.2–2.4 and Kato 2004 §§10.2–10.5.

**Check.** For perfect residue field and trivial coefficients, the dual
exponential sends the cyclotomic logarithm to `1`.

## Layer LER.2: Norm-compatible symbols and explicit reciprocity

### LER.2.1 The regulator on the torsion-frame tower

Let `G/O_K` be a one-dimensional `p`-divisible group, with an injected
endomorphism order `Λ` finite free over `ℤ_p`, a domain, and
`T = T_pG` free of rank `h` over `Λ`. Let `F = Λ[1/p]`, acting on
`Lie(G)` via its tangent embedding in `K`. Put
`D = D_dR(T[1/p])`. Write `♯` for the summand contracted along
`F ⊗_(ℚ_p) F → F` by multiplication, using the tangent embedding
for the scalar action on the period side. Require that the map induced
by the connection
`Fil⁰D^♯ → Ω̂¹_K ⊗_K (D/Fil⁰D)`
is an isomorphism. In particular, the residue p-basis has cardinal
`h−1` by the dimension calculation of Kato 1999 §4.1.2.

Let `Y_n` be the finite étale `K`-scheme of ordered `Λ/p^n`-bases of
`G[p^n]` on the generic fibre, with universal frame `(e_{i,n})`.
For `s = (s_1,…,s_h)` with `r = Σ_i s_i`, construct
`λ_m^s : lim_norm K_h^M(Y_n) → O(Y_m) ⊗_O_K coLie(G)^(⊗(h+r))`.
Here `O(Y_m)` is the finite étale coordinate algebra over `K`.
Use `K_h^M(Y_n) = ∏_L K_h^M(L)`, where `L` ranges over the
field factors of `Y_n`. For any such field, construct the
map `K_h^M(L)/p^n → H^h(L,ℤ/p^n(h))` by cupping the Kummer
classes in the written order. Prove the Steinberg relation and compatibility
with the Milnor transfer for finite extensions and Galois
corestriction. Use the rational-function residue construction of
the Bass–Tate transfer and the corresponding compatibility of
Galois residues with cup products and corestriction (Gille–Szamuely,
first edition, Corollary 7.5.4 and Proposition 7.5.5). For a finite
étale algebra sum the transfers into each target factor.

Cup the symbol, in order, with the degree-zero frame monomial
`∏_i (e^*_{i,n})^(s_i)` and then
`e^*_{1,n} ∧ ⋯ ∧ e^*_{h,n}`. Use the symmetric power over
`Λ` and the determinant of the `Λ`-linear dual `T^* = Hom_Λ(T, Λ)`. Corestrict to
`Y_m` with these coefficients and pass to the inverse system
under reduction modulo `p^n`, using norm compatibility and the
projection formula. With `V = T[1/p]` and
`U = Sym^r_F(V^*) ⊗_F det_F(V^*)`, map the Tate twist
`ℚ_p(h)` into `Fil^h B_0 / Fil^(h+j) B_0` using the canonical
cyclotomic period line and take `j = r + 1`.

Construct the comparison in the opposite direction before
inverting it. The determinant map of
`0 → Fil⁰ D^♯ → D^♯ → Lie(G)_K → 0`
sends `(x₁ ∧ ⋯ ∧ x_(h−1)) ⊗ y` to
`x₁ ∧ ⋯ ∧ x_(h−1) ∧ ỹ`, where `ỹ` is any lift of `y`. Apply the
connection isomorphism to the kernel and dualize, using the pairing
of top exterior powers, to obtain
`coLie(G)_K^(⊗h) ≅ Ω̂^(h−1)_K ⊗ D_dR(det_F(V^*))^♯`.
Tensor with the remaining `r` cotangent factors and extend
scalars to `O(Y_m)`. Multiplication using
`coLie(G)_K ⊂ Fil¹ D_dR(V^*)^♯` lands in
`Ω̂^(h−1)_K ⊗ Fil^(r+1) D_dR(U)^♯`. Project to
`Ω̂^(h−1)_K ⊗ (Fil¹ D_dR(U) / Fil^(j+1) D_dR(U))^♯`
and then to the connection cokernel of §LER.1.2 with
`i = h`, upper cutoff `h+j` and `e = h−1`.
Prove that the resulting map to
`H^h(Y_m, [(Fil^h B_0 / Fil^(h+j) B_0) ⊗_(ℚ_p) U])`,
where the tensor is equivalently over `F` after extending scalars
on the period quotient,
is an isomorphism for `j ≥ r + 1` as in
§§4.2.5–4.2.7 and 4.4.5 for the coefficient field `F`. Invert it to define the regulator and
verify norm and trace compatibility on the actual frame tower.

*Needs:* §LER.1.2; SelmerIwasawaCohomology §§0.8–0.11;
K2SymbolsBrauer §§5.4–5.8, 10.5–10.6, 10.24–10.25.
Source: Kato 1999 §§3.1–3.2, 4.1–4.2 and 4.4.

### LER.2.2 Kato's generalized explicit reciprocity law

Write `O(G) = lim_n O(G[p^n])` and let `N_p` be the norm along
multiplication by `p` on `G`. For the triple of §LER.2.1 take units `θ_{i,n} ∈ O(G)×` with
`N_p θ_{i,n+1} = θ_{i,n}`. The ordered symbols
`u_n = {θ_{1,n}(e_{1,n}), …, θ_{h,n}(e_{h,n})}` are to be proved norm compatible.
For `m ≥ 1` and a basis `ω` of `coLie(G)`, prove the displayed
formula with `ε ∈ {1, −1}` in place of the printed `(−1)^(h−1)`.
Derive `ε` from the comparison maps and written order of §LER.2.1,
with `ε = +1` in relative height one. Compare
the derived sign with the two source conventions described below.
Theorem 4.3.1 prints

```text
λ_m^s((u_n)_n)
  = (−1)^(h−1) · p^(−m(h+r)) / r!
    · (∏_i (D_ω^(s_i+1) log θ_{i,m})(e_{i,m})) · ω^(⊗(h+r)).
```

Here `D_ω f = df/ω` and the first logarithmic derivative is
`dθ/(θω)`. For the proof, use Epp's theorem to pass to a finite
extension with a complete subfield `P` of perfect residue field and
a common uniformizer, as in Kato 1999 §5.2.1. Check compatibility
with the finite base change so the resulting identity descends.

1. For a flat intermediate algebra `A → O_K` with a relative p-basis
   modulo `p` as in §5.1.1, construct the map from closed degree-`q`
   relative forms on `A` modulo `p^n` to `H^q(K,J_n^[q])`, where
   `J_n^[q]` is the degree-`q` divided-power ideal of the kernel
   of the period algebra’s map to `O_(K̄)/p^n`. Use the PD
   resolution of `J_n^[q]` (§§5.1.6–5.1.9). After passage to the
   associated graded, show that the ordered Kummer symbol of units
   equals the image of their wedge of logarithmic derivatives times
   `(−1)^q`. Prove wedge/cup compatibility and the version with a
   final nonunit in §§5.1.11–5.1.13.
2. On `G^h` over `O_P`, take traces on degree-`h` forms and prove
   that restriction to relative top forms over `O_K` identifies
   the trace limits (§5.2.6). Apply the period comparison on the
   torsion-frame schemes to extend the regulator from closed forms
   to the trace limit of all degree-`h` forms (§5.3). Use the ordered
   exterior product of the pullbacks of `ω` to define the
   differential evaluation of §4.3.2.
3. Compare the two maps on the order-`r` conormal graded quotient
   along the torsion in `G^h` with the symmetric and determinant
   dual factors. Prove that the space of frame-equivariant maps
   that induce an `O(Y_m)`-linear map to
   `O(Y_m) ⊗_O_K coLie(G)^(⊗(h+r))` is one-dimensional (§5.4.2).
   Evaluate on the period and torsion differential classes of
   §5.5 to fix the scalar, including the trace power of `p`,
   the factorial, and the sign of the ordered determinant.

*Needs:* §LER.2.1; EtaleDualityAndPerverseSheavesPartII §1.3.
Source: Kato 1999 Theorems 4.3.1 and 4.3.4,
and their proof in §§5.1–5.5.

**Checks.**

- Rescaling `ω` by a unit rescales the derivative product inversely
  to its tensor power, leaving the result unchanged.
- The relative-height-one Lubin–Tate specialization has positive
  sign and one logarithmic derivative for `r = 0`.

**Sign in the sources.** At `h = 2` the sign printed in Theorem 4.3.1
is negative, while Kato 2004, Proposition 10.12, prints a positive sign
for the modular case. The formalization should compute the sign from
the defining maps and compare the two conventions in the modular
specialization of KatoEulerSystems §3a.1.

## Downstream consumers

The headline equality in §LER.2.2 needs filtered period rings with
connection for imperfect residue fields and the regulator on
norm-compatible Milnor symbols. These are construction targets here.

KatoEulerSystems §3a.1 verifies the hypotheses for its modular
completion and compares §LER.2.2 to the normalization of Kato 2004
Proposition 10.12. NonordinaryCMSpecialValues §2.5 specializes the
same theorem to the local CM components and identifies the periods
and torsion sections attached to the CM pair.

## Scope and ownership

PadicPeriodRings owns the perfect-residue-field period rings.
This roadmap develops the finite-p-basis extension and the local
regulator for the torsion-frame tower. The elementary ordered cup-product
symbol of §LER.2.1 agrees with the diagonal symbol in the norm–residue
comparison of KTheoryFiniteLocalFields §3.0a. Its construction and transfer
compatibility here use the residue argument in §LER.2.1. The global modular comparison
and the CM period and ideal normalizations are in the consumer
roadmaps.

## References

- Philippe Gille and Tamás Szamuely, [*Central Simple Algebras and
  Galois Cohomology*](https://www.math.ens.psl.eu/~benoist/refs/Gille-Szamuely.pdf#page=225),
  first edition, Cambridge University Press, 2006, Corollary 7.5.4 and
  Proposition 7.5.5, pp. 211–212 (residues and compatibility of Milnor norms with Galois corestriction).

- Kazuya Kato, *Generalized explicit reciprocity laws*, Adv. Stud. Contemp.
  Math. (Pusan) 1 (1999), 57–126. Section and equation numbers follow the
  manuscript numbering.
- Kazuya Kato, [*p-adic Hodge theory and values of zeta functions of modular forms*](https://www.numdam.org/item/AST_2004__295__117_0/),
  Astérisque 295 (2004), 117–290.
