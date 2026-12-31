# Progress log: ChernSimonsMatrixModels

An append-only record of what landed on the ChernSimonsMatrixModels roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"066967e37a2cd00a32e7adc5277dac698cf97e65","prs":[76321],"roadmap":"ChernSimonsMatrixModels","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
## ChernSimonsMatrixModels: 2026-12-31 to 2026-12-31 (`066967e` to `27ba1c4`)

The roadmap's first contribution sets up the finite algebra that sits under the SU(2) Seifert integrals (TauCeti#76321). The character χ_n of the n-dimensional irreducible SU(2) representation is now defined on the complexified torus as a division-free weight sum, [`su2Character`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Character/Complexified.html#TauCeti.su2Character). It agrees with the symmetric-power character on the compact torus, and it satisfies Weyl's character formula with the denominator cleared, [`sinh_mul_su2Character`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/SU2/Character/Complexified.html#TauCeti.sinh_mul_su2Character), on the whole torus. A product of characters expands as a sum over one weight per color, which is the form the multi-component Wilson-loop insertions will need.

Beside it sits the symmetric quantum natural number [n]_v, [`quantumNat`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Nat.html#TauCeti.quantumNat), again without division. The character at z is [n]_v at v = e^(−z), and [n]_v matches the existing quotient-form quantum integer wherever the Weyl denominator does not vanish. The main new theorem is the roadmap's quantum-dimension criterion: provided e^g ≠ 1, a color n has zero quantum dimension at coupling g exactly when e^(ng) = 1, [`quantumNat_exp_neg_div_two_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Complex.html#TauCeti.quantumNat_exp_neg_div_two_eq_zero_iff). It comes with the specialisations the README asks for: the fundamental color n = 2, every real coupling, and the [integrable alcove at level k](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Complex.html#TauCeti.quantumNat_exp_pi_mul_I_div_add_two_ne_zero). At shifted level ℓ the vanishing colors are exactly the multiples of ℓ.

None of the integrals has been defined yet. There is no rotated-ray Gaussian API, no partition integral Z_{p,q} and no Wilson-loop integral, so canonical framing, the unknot evaluations and mirror symmetry are still to come.
