<!--tauceti-status:v1 {"roadmap":"LovaszThetaFunction","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"assemble isLeast_orthonormalRepresentation and isLeast_eigenvalue from the proved route 1.4 inequalities; the pentagon certificate","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"multiplicativity ϑ(G ⊠ H) = ϑ(G) ϑ(H) and its strong-power form (3.2)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"4231c6e43249d3ebcd44511431a25266a61350d7f69aca1b46aa2f041c0caa43","roadmap":"LovaszThetaFunction","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: LovaszThetaFunction

This file documents the status of the LovaszThetaFunction roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The semidefinite definition of `ϑ` is in place with attainment and its basic API, and the strong product and strong powers are built. The equality of the three forms has all three of its route inequalities but not the assembled statements; the sandwich theorem, multiplicativity, odd cycles and the Shannon capacity have not begun.

### Named results

- **Attainment of the Lovász theta function** — on a nonempty vertex set, `ϑ(G)` is the greatest entry sum of a trace-one positive semidefinite matrix vanishing on the edges, so the defining supremum is a maximum ([`isGreatest_lovaszTheta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Basic.html#SimpleGraph.isGreatest_lovaszTheta)).
- **Orthonormal representations bound the semidefinite form** — unit vectors orthogonal on non-adjacent pairs, with a handle `c` satisfying `1 ≤ t ⟨c, uᵢ⟩²`, force every admissible matrix to have entry sum at most `t` times its trace; this is step 1 of the route to the three forms ([`sum_sum_le_mul_trace_of_orthonormalRepresentation`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Duality.html#SimpleGraph.sum_sum_le_mul_trace_of_orthonormalRepresentation)).
- **From the eigenvalue form to an orthonormal representation** — a real matrix equal to `1` at non-adjacent pairs with `t • 1 − A` positive semidefinite yields an orthonormal representation of `G` with handle achieving `t`; step 2 of the route ([`exists_orthonormalRepresentation_of_posSemidef_smul_one_sub`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Duality.html#SimpleGraph.exists_orthonormalRepresentation_of_posSemidef_smul_one_sub)).
- **From the semidefinite form to the eigenvalue form** — if every admissible matrix has entry sum at most `s` times its trace, some matrix equal to `1` off the edges has `s • 1 − A` positive semidefinite; this is Knuth's cone-separation step 3 ([`exists_posSemidef_smul_one_sub_of_sum_sum_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Duality.html#SimpleGraph.exists_posSemidef_smul_one_sub_of_sum_sum_le)).
- **Supermultiplicativity of the independence number** — `α(G) α(H) ≤ α(G ⊠ H)`, and along strong powers `α(G^⊠a) α(G^⊠b) ≤ α(G^⊠(a+b))` ([`indepNum_mul_le_indepNum_strongProd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StrongProduct.html#SimpleGraph.indepNum_mul_le_indepNum_strongProd), [`indepNum_mul_le_indepNum_strongPow_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StrongProduct.html#SimpleGraph.indepNum_mul_le_indepNum_strongPow_add)).

### Notable definitions and infrastructure

- **The theta function** ([`lovaszTheta`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/LovaszTheta/Basic.html#SimpleGraph.lovaszTheta)), in the semidefinite form and the roadmap's convention, with `1 ≤ ϑ ≤ n`, antitonicity in the edge set, isomorphism invariance, and the edgeless and complete cases; everything in Layers 2–5 is stated about it.
- **The strong product** ([`strongProd`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StrongProduct.html#SimpleGraph.strongProd), notation `⊠`), with the degree formula and regularity of products of regular graphs; the object multiplicativity is about.
- **Strong powers** ([`strongPow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/StrongProduct.html#SimpleGraph.strongPow)) on words, with the isomorphisms identifying the first power with `G` and splitting a power of length `a + b` (or `k + 1`) into a strong product; together with isomorphism invariance of `ϑ`, these set up the induction for `ϑ(G^⊠k) = ϑ(G)^k` and the Fekete argument for the Shannon capacity.

### Roadmap coverage

Layer 1 is partial: 1.1 is done (definition, attainment and the listed API), and the three inequalities of route 1.4 are proved for a general bound, but `isLeast_orthonormalRepresentation` (1.2) and `isLeast_eigenvalue` (1.3) are not yet stated or proved, and the pentagon certificate has not landed. Layer 3 is partial: 3.1 is done, including supermultiplicativity of independent sets, while multiplicativity of `ϑ` (3.2) is untouched. Layers 2, 4 and 5 are untouched.

## The frontier

- **The three forms (1.2, 1.3)** — combine the three route inequalities with attainment to get `ϑ` as the least value of the orthonormal-representation form and of the largest-eigenvalue form; the hard steps, including cone separation, are already proved, so what remains looks like assembly.
- **The sandwich theorem (2.1)** — `α(G) ≤ ϑ(G)` and `ϑ(G) ≤ k` when `Ḡ` is `k`-colourable; needs only 1.1, which is done, plus the Gram factorization for the clique-cover bound.
- **The Shannon capacity as a limit (5.1)** — define `Θ` and prove convergence by Fekete's lemma; the supermultiplicativity it needs is in place, so this does not wait on `ϑ`.
- **Multiplicativity (3.2)** — the lower bound by Kronecker products of maximizers needs only 1.1; the upper bound needs the orthonormal-representation form, so it waits on 1.2.
- **Odd cycles (4.1)** — the closed form for `ϑ(Cₙ)` needs the eigenvalue form 1.3; it is also the last input, with 2.1 and 3.2, for `Θ(C₅) = √5`.
