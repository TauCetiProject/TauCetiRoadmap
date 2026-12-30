# Progress log: PolyhedralAndCubicalComplexesDictionary

An append-only record of what landed on the PolyhedralAndCubicalComplexesDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"b1b2fbb0221dae2cc850f9f0d7bfb33458f8457f","prs":[74515],"roadmap":"PolyhedralAndCubicalComplexesDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
## PolyhedralAndCubicalComplexesDictionary: 2026-12-29 to 2026-12-29 (`b1b2fbb` to `400c973`)

This is the dictionary's first report, and the only work so far is a piece of integer arithmetic for the grid complexes of min–max theory (README 4.2). TauCeti#74515 proves the rounding facts behind the nearest-vertex maps of those grids. When each coarse interval is cut into an odd number of steps, as it is for powers of 3, the rounded vertex is strictly closer than every other grid vertex ([`Int.abs_sub_round_div_lt`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Round.html#Int.abs_sub_round_div_lt)), so the nearest vertex is unique with no ties. [`Int.abs_sub_mul_round_div_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Round.html#Int.abs_sub_mul_round_div_le) gives a quantitative bound on the rounding error. And rounding first to an intermediate grid gives the same vertex as rounding straight to the coarse one ([`TauCeti.round_round_div_of_odd`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Round.html#TauCeti.round_round_div_of_odd)). That last fact is what makes the README's check n(2, 0) = n(1, 0) ∘ n(2, 1) work.

These results are stated for integers and rounding, not for cube complexes. The grid complexes I(m, j) themselves have not been built, nor have cube complexes in general, so no milestone of any layer is proved yet.
