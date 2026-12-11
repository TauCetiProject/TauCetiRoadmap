# Progress log: DiscriminantAnalysisAndLogisticRegression

An append-only record of what landed on the DiscriminantAnalysisAndLogisticRegression roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"aec67c467e5493d2c10ad7fb1316fd592f99adf0","prs":[54396],"roadmap":"DiscriminantAnalysisAndLogisticRegression","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
## DiscriminantAnalysisAndLogisticRegression: 2026-12-07 to 2026-12-07 (`aec67c4` to `f98bd9c`)

The roadmap's first piece of Lean is the labelled two-class model that Layer 1 is built on (TauCeti#54396). [`classModel`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Basic.html#TauCeti.Statistics.DiscriminantAnalysis.classModel) takes a prior `p` and two class-conditional laws and produces the joint law of features and a Boolean label, with the `true` class weighted by `p` and the `false` class by `1 − p`. It comes with the basic API the roadmap asks for: the feature marginal is the `p`-mixture of the two classes ([`map_fst_classModel`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Basic.html#TauCeti.Statistics.DiscriminantAnalysis.map_fst_classModel)), and the mass of `A × {true}` is `p` times the mass of `A` under the `true` class ([`classModel_prod_true`](https://taucetiproject.org/docs/TauCeti/Statistics/DiscriminantAnalysis/Basic.html#TauCeti.Statistics.DiscriminantAnalysis.classModel_prod_true)). That second fact is proved for every set `A`, not only measurable ones, which is slightly more than the roadmap asks for. Instances give finiteness and probability of the model from the corresponding property of the classes.

Bayes' formula itself has not landed yet: neither the route lemma turning positive class densities into a sigmoid posterior nor the regression-function predicate appears in this work. So no posterior theorem, Gaussian or naive Bayes, is proved yet, and nothing has started on Fisher's discriminant or the logistic log-likelihood.
