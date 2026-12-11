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
Distinguish the filtration by the divided powers from the completed Galois
cohomology filtration. The Chern symbol is the cup of the Kummer classes
in the written order.

## Layer LER.1: Period rings and the connection

### LER.1.1 Relative de Rham period rings and horizontal resolution

For the bases `ℤ_p` and `O_K`, construct the crystalline period algebras of
`Spec(O_(K̄)/p^n)` over the base with its canonical PD structure on `(p)`.
Take the inverse limit in `n` of the algebras and of the divided-power
ideals separately. For each filtration cutoff rationalize the quotient
by that ideal, then take the inverse limit over the cutoffs. Invert the
cyclotomic period line to obtain the full filtered rings. Keep the comparison
map from absolute to horizontal periods and prove its compatibility with
Galois action, the cyclotomic period, and the connection. In the
p-basis coordinates of Kato §§2.1.7–2.1.10 prove the filtered horizontal
Poincaré lemma, including the shifts in filtration on the terms
`Ω̂^i_K ⊗ B_dR`. Show independence of the p-basis lifts used to prove
exactness. Compare the horizontal periods with PadicPeriodRings §3.1
in the perfect-residue case.

*Needs:* DerivedDeRhamCohomology §0.23; PadicPeriodRings §§3.1–3.3.
Source: Kato 1999 §§2.1.1–2.1.12 and Kato 2004 §§10.1–10.5.

**Checks.**

- A perfect residue field gives no positive-degree differential terms.
- For the fraction field of the `p`-adic completion of
  `ℤ_p[q]_(p)`, the direction `dq` is present.

### LER.1.2 Filtered period cohomology and the regulator comparison

Construct the comparisons (2.2.6), (2.3.3) and (2.3.4) of Kato 1999
on the finite filtration quotients used in the regulator. Use the
cyclotomic logarithm for the degree-one cohomology comparison.
Use the degree-one Hodge filtration of the de Rham Tate module of a
`p`-divisible group, with connection and cup products, as in §2.4.
Retain the finite-level and rationalized inverse systems when
passing between the horizontal and absolute periods. In the perfect
case compare the degree-one normalization with PadicHodgeRegulators
§1.4, whose coefficient convention is `exp*_(K,V^*(1))`.

*Needs:* §LER.1.1; FiniteFlatGroupsAndIntegralPadicHodgeTheory
§§R07.1.8–R07.1.9, R07.1.12–R07.1.14; PadicHodgeRegulators §1.4.
Source: Kato 1999 §§2.2–2.4.

## Layer LER.2: Norm-compatible symbols and explicit reciprocity

### LER.2.1 The regulator on the torsion-frame tower

Let `G/O_K` be a one-dimensional `p`-divisible group, with an injected
endomorphism order `Λ` finite free over `ℤ_p`, a domain, and
`T = T_pG` free of rank `h` over `Λ`. Let `F = Λ[1/p]`, acting on
`Lie(G)` via its tangent embedding in `K`. Put
`D = D_dR(T[1/p])`. Write `♯` for the summand contracted along
`F ⊗_(ℚ_p) F → F` by multiplication. Require that the map induced
by the connection
`Fil⁰D^♯ → Ω̂¹_K ⊗_K (D/Fil⁰D)`
is an isomorphism. In particular, the residue p-basis has cardinal
`h−1` by the dimension calculation of Kato 1999 §4.1.2.

Let `Y_n` be the finite étale scheme of ordered `Λ/p^n`-bases of
`G[p^n]` on the generic fibre, with universal frame `(e_{i,n})`.
For `s = (s_1,…,s_h)` with `r = Σ_i s_i`, construct
`λ_m^s : lim_norm K_h^M(Y_n) → O(Y_m) ⊗_O_K coLie(G)^(⊗(h+r))`.
Take the ordered mod-`p^n` Galois symbol, cup with the symmetric
monomial of degrees `s_i` in the dual frame and with the determinant
of that frame, then corestrict to `Y_m` and pass to the limit.
Use the absolute period quotient
`Fil^h B_dR / Fil^(h+r+1) B_dR` tensored with the symmetric-power
and determinant duals. Construct the inverse of the comparison to
the displayed target by the determinant of the connection
isomorphism and Kato's comparison (4.2.7). Verify norm and trace
compatibility with the actual frame tower.

*Needs:* §LER.1.2; SelmerIwasawaCohomology §§0.8–0.11;
K2SymbolsBrauer §§6.4, 6.7–6.9.
Source: Kato 1999 §§3.1–3.2, 4.1–4.2 and 4.4.

### LER.2.2 Kato's generalized explicit reciprocity law

For the triple of §LER.2.1 take units `θ_{i,n} ∈ O(G)×` with
`N_p θ_{i,n+1} = θ_{i,n}`. The ordered symbols
`u_n = {θ_{1,n}(e_{1,n}), …, θ_{h,n}(e_{h,n})}` are norm compatible.
For `m ≥ 1` and a basis `ω` of `coLie(G)`, compute the signed
formula for `λ_m^s`. Theorem 4.3.1 prints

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
   relative forms on `A` modulo `p^n` to `H^q(K,J_n^[q])` by the PD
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
norm-compatible Milnor symbols. These carriers are construction
targets here and are unavailable at the pinned library revisions.


KatoEulerSystems §3a.1 verifies the hypotheses for its modular
completion and compares §LER.2.2 to the normalization of Kato 2004
Proposition 10.12. NonordinaryCMSpecialValues §2.5 specializes the
same theorem to the local CM components and identifies the periods
and torsion sections attached to the CM pair.

## Scope and ownership

PadicPeriodRings owns the perfect-residue-field period rings.
This roadmap develops the finite-p-basis extension and the local
regulator for the torsion-frame tower. The global modular comparison
and the CM period and ideal normalizations are in the consumer
roadmaps.

## References

- Kazuya Kato, *Generalized explicit reciprocity laws*, Adv. Stud. Contemp.
  Math. (Pusan) 1 (1999), 57–126. Section and equation numbers follow the
  paginated manuscript of the article (Theorem 4.3.1 on manuscript p. 23).
- Kazuya Kato, [*p-adic Hodge theory and values of zeta functions of modular forms*](https://www.numdam.org/item/AST_2004__295__117_0/),
  Astérisque 295 (2004), 117–290.
