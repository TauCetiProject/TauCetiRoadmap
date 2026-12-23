# Progress log: DegreeOfRationalApproximation

An append-only record of what landed on the DegreeOfRationalApproximation roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d243188dced5e7028d5f6a543b33aa298de8416d","prs":[59422],"roadmap":"DegreeOfRationalApproximation","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
## DegreeOfRationalApproximation: 2026-12-14 to 2026-12-14 (`d243188` to `844a816`)

The roadmap's first result is in: the de la Vallée Poussin mean of the Chebyshev series, [valleePoussinMean](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ValleePoussin.html#TauCeti.valleePoussinMean), the average of the Chebyshev projections of degrees n through 2n − 1, now comes with the three constants the roadmap's §1.1 asks for (TauCeti#59422). For n ≥ 1 it [reproduces every polynomial of degree at most n](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ValleePoussin.html#TauCeti.valleePoussinMean_eval_of_degree_le). It [is bounded by 3M](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ValleePoussin.html#TauCeti.norm_valleePoussinMean_le) whenever |f| ≤ M on [−1, 1], and it is [within 4Eₙ(f) of every continuous f](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/ValleePoussin.html#TauCeti.abs_sub_valleePoussinMean_le). These are Rivlin's constants, which are not sharp. The proof goes through the Fejér means, so the same work adds the [nonnegativity of the Fejér cosine kernel](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/FejerSum.html#Real.fejer_cos_sum_nonneg) and the identity [rewriting a sum of Chebyshev projections with triangular weights](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Series.html#TauCeti.sum_chebyshevProj_eq_sum). Around these sit the mean's linearity, its continuity and its expression as a polynomial of degree at most 2n − 1.

The mean is the tool for the first lower bound on |x|, Eₙ(|x|) ≥ 1/(2π(2n − 1)), but that bound has not landed. Neither has Rivlin's coefficient bound, nor anything on rational approximation.
