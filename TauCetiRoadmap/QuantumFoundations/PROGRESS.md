# Progress log: QuantumFoundations

An append-only record of what landed on the QuantumFoundations roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"43910c4a55808fa0820b47a718ece4f2356b326e","prs":[52583,52624],"roadmap":"QuantumFoundations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
## QuantumFoundations: 2026-12-03 to 2026-12-04 (`43910c4` to `cf3aa02`)

Work on this roadmap begins at the foot of Layer 0, with the language of the fundamental theorem of projective geometry but not yet the theorem itself. A map of projective spaces now has a precise meaning for [preserving lines](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.PreservesLines): a point lies in the span of two others exactly when its image lies in the span of their images, coincident points included, and [an equivalent form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.preservesLines_iff) tests this by inclusions of one-dimensional submodules, with no choice of representatives. The easy direction of the theorem is in: the projective map induced by an [injective semilinear map over a surjective scalar homomorphism](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.preservesLines_map) preserves lines, and so does the one induced by a [semilinear equivalence](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Projectivization/Collineation.html#Projectivization.preservesLines_mapProjectivization) (TauCeti#52583). The substantial converse is still open: that every line-preserving bijection in rank at least three comes from a semilinear bijection, unique up to a scalar. So are the composition and inverse laws.

Separately, finitely supported families are now [dense in ℓᵖ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/Basic.html#lp.dense_setOf_finite_support) for 1 ≤ p < ∞. At p = 2 this is the density statement §0.5 asks of Hilbert sums. The rest of that section, on when products of Banach spaces are normable or Hilbertizable, has not started.
