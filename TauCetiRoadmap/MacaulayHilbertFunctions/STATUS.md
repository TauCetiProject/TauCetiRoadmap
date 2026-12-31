<!--tauceti-status:v1 {"roadmap":"MacaulayHilbertFunctions","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2: the Clements–Lindström theorem (Bigatti's formula is in place; compression and the lex-versus-compressed comparison remain)","state":"partial"},{"id":"Layer 3","remaining":"3.1 existence of the lex ideal, 3.2 Macaulay's bound, 3.3 the characterisation, and 3.5 beyond lex ideals","state":"partial"}],"readme_sha":"b4fd34249223081c288281d24b5e46c93779c4a586424b21d17a7ff2d63d2c6b","roadmap":"MacaulayHilbertFunctions","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: MacaulayHilbertFunctions

This file documents the status of the MacaulayHilbertFunctions roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, and so is the growth of lex segments (2.1). Green's hyperplane restriction theorem (3.4) is proved in full. Two things are partial: the Clements–Lindström theorem has its Bigatti-formula ingredient but no proof, and Macaulay's theorem has only its uniqueness half. Macaulay's bound, the characterisation of Hilbert functions and Gotzmann's representation for arbitrary ideals all wait on the existence half.

### Named results

- **Green's hyperplane restriction theorem** — over an infinite field, for a homogeneous ideal `I` and `d ≥ 1`, every linear form `ℓ = ∑ cᵢ Xᵢ` off the zero set of some nonzero polynomial satisfies `H(I + (ℓ); d) ≤ H(I; d)_⟨d⟩` ([`Ideal.IsHomogeneous.exists_hilbertFunction_sup_linearForm_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Homogeneous/HyperplaneRestriction.html#Ideal.IsHomogeneous.exists_hilbertFunction_sup_linearForm_le)).
- **Growth of lex segments** — if `a` monomials of degree `d ≥ 1` lie outside a lex segment, exactly `a^⟨d⟩` lie outside its upper shadow, which is again a lex segment ([`TauCeti.IsLexSegment.ncard_diff_monomialUpShadow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/LexSegment.html#TauCeti.IsLexSegment.ncard_diff_monomialUpShadow)).
- **Uniqueness in Macaulay's theorem** — in finitely many variables over a field, a lex ideal is determined by its Hilbert function ([`Ideal.IsLex.eq_of_hilbertFunction_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Lex.html#Ideal.IsLex.eq_of_hilbertFunction_eq)).
- **Gotzmann's representation for lex ideals** — the Hilbert function of a lex ideal is eventually `∑ᵢ C(d + aᵢ − i, aᵢ)` for a unique weakly decreasing list `a` ([`Ideal.IsLex.existsUnique_gotzmannRepresentation`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Gotzmann.html#Ideal.IsLex.existsUnique_gotzmannRepresentation)). The numerical part is general: a function has a unique Gotzmann representation exactly when it eventually grows by the upper Macaulay operator ([`TauCeti.existsUnique_gotzmannRepresentation_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Gotzmann.html#TauCeti.existsUnique_gotzmannRepresentation_iff)).
- **Existence and uniqueness of the Macaulay expansion** — in every positive degree, a list is an admissible Macaulay expansion of `a` exactly when it is the greedy list ([`Nat.isMacaulayExpansion_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.isMacaulayExpansion_iff)).

### Notable definitions and infrastructure

- **The Macaulay operators and their arithmetic.** These are [`Nat.macaulayUpper`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayUpper) (`a^⟨d⟩`), [`Nat.macaulayLower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayLower) (`a_⟨d⟩`) and the top-raising operator `a^+`. The Galois connection [`Nat.gc_macaulayRaise_macaulayLower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Operators.html#Nat.gc_macaulayRaise_macaulayLower) supplies the numerical step of Green's theorem.
- **Monomial and lex ideals.** An ideal's Hilbert function equals that of its ideal of leading terms ([`MonomialOrder.hilbertFunction_span_leadingTerm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Monomial.html#MonomialOrder.hilbertFunction_span_leadingTerm)). The Hilbert function of a monomial ideal counts the monomials outside it. A compatible sequence of lex segments assembles into a lex ideal ([`Ideal.exists_isLex_monomialsOfDegree_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Lex.html#Ideal.exists_isLex_monomialsOfDegree_eq)). Together these reduce Layer 3 to counting monomials.
- **Strongly stable sets and Bigatti's formula.** [`TauCeti.IsStronglyStable`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/StronglyStable.html#TauCeti.IsStronglyStable) defines Borel sets below exponent bounds, and lex segments are among them. [`TauCeti.IsStronglyStable.card_filter_monomialUpShadow`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/StronglyStable.html#TauCeti.IsStronglyStable.card_filter_monomialUpShadow) counts their shadow below the bounds variable by variable. That count is the last step on the README's route to Clements–Lindström.

### Roadmap coverage

Layer 1 is done (1.1 and all of 1.2). Layer 2 is done except for the Clements–Lindström theorem (2.2): 2.1 is proved in both halves, and Bigatti's formula is in place, but the tree index has no compression argument and no shadow-minimality statement, bounded or unbounded. Layer 3 is partial. Green's theorem (3.4) is done. Of 3.1, only uniqueness is proved; the existence of a lex ideal with the Hilbert function of an arbitrary homogeneous ideal is not. Macaulay's bound (3.2) and the characterisation (3.3) are not there, and no O-sequence predicate exists. Gotzmann's representation (3.5) is proved for lex ideals only.

## The frontier

- **The converse of Macaulay's characterisation (3.3, `⇐`)** — this direction does not need 3.1. It builds a lex ideal from an O-sequence with `h 1 ≤ n`, using the 2.1 count, the assembly lemma [`Ideal.exists_isLex_monomialsOfDegree_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Lex.html#Ideal.exists_isLex_monomialsOfDegree_eq) and the monomial count of the Hilbert function. All three are in place; what remains is the O-sequence definition and the induction `h d ≤ C(n + d − 1, d)`.
- **The Clements–Lindström theorem (2.2)** — what remains is compression in each variable (Mermin–Peeva, Lemma 2.19) and the comparison of a lex segment with a compressed set (Lemma 2.10). Bigatti's formula then finishes the proof. The unbounded case alone is enough for Layer 3.
- **Existence in Macaulay's theorem (3.1)** — for each homogeneous ideal, produce a lex ideal with the same Hilbert function. The leading-term reduction and the assembly lemma are in place. The one missing input is the unbounded case of 2.2.
- **Macaulay's bound (3.2) and the forward half of 3.3** — these follow from 3.1 existence and the 2.1 count by the README's short argument.
- **Gotzmann's representation for every homogeneous ideal (3.5)** — once 3.1 existence lands, transfer the lex-ideal result along equal Hilbert functions.
