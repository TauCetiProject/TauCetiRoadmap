# Progress log: DehnSurgeryIntersectionGraphs

An append-only record of what landed on the DehnSurgeryIntersectionGraphs roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5858255e43ec66f1bcb3d8b32e8a13bd519b5371","prs":[64958],"roadmap":"DehnSurgeryIntersectionGraphs","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
## DehnSurgeryIntersectionGraphs: 2026-12-22 to 2026-12-22 (`5858255` to `4439b07`)

The roadmap's first proved result is Gordon and Luecke's basis lemma, [`Set.RepresentsAllTypes.linearIndependent_or_exists_coord_eq_zero`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/IntersectionGraph/SignType.html#Set.RepresentsAllTypes.linearIndependent_or_exists_coord_eq_zero). It says that a set of integer vectors representing all sign types either contains as many vectors linearly independent over ℚ as there are coordinates, or has a subset that still represents all types and on which some coordinate vanishes. Its corollary, [`Minimal.exists_linearIndependent_of_representsAllTypes`](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/IntersectionGraph/SignType.html#Minimal.exists_linearIndependent_of_representsAllTypes), shows that a minimal such set contains a basis for the coordinates it actually uses (TauCeti#64958).

The same pull request sets up the algebra of §2.1 that this rests on. It defines when a vector [represents a type](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/IntersectionGraph/SignType.html#TauCeti.RepresentsType): coordinates summing to at least 2 in absolute value, lying in the closed orthant of the type or of its negative. It also defines when a set [represents all types](https://taucetiproject.org/docs/TauCeti/LowDimTopology/DehnSurgery/IntersectionGraph/SignType.html#Set.RepresentsAllTypes), and proves the basic facts: types matter only up to sign, coordinates on which every vector vanishes can be dropped, and a single vector `k eᵢ` with `|k| ≥ 2` represents everything. Parry's theorem that all types implies torsion, the other half of §2.1, has not landed.
