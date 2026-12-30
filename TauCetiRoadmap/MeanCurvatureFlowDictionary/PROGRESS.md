# Progress log: MeanCurvatureFlowDictionary

An append-only record of what landed on the MeanCurvatureFlowDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"148ac3d7e9bff3e4698df4003f959b9463e936b2","prs":[74498],"roadmap":"MeanCurvatureFlowDictionary","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
## MeanCurvatureFlowDictionary: 2026-12-29 to 2026-12-29 (`148ac3d` to `400c973`)

The roadmap's first definitions arrived together in TauCeti#74498: the Gaussian area of a measure read in an arbitrary dimension k, [`gaussianArea`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.gaussianArea), and the Colding–Minicozzi entropy, [`coldingMinicozziEntropy`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.coldingMinicozziEntropy), which is its supremum over all centres and positive times. Gaussian area is additive, monotone and homogeneous in the measure. Entropy is monotone, subadditive ([`coldingMinicozziEntropy_add_le`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.coldingMinicozziEntropy_add_le)) and homogeneous, including under infinite multiplicity, and a uniform bound on Gaussian areas is the same thing as an entropy bound. These are the structural facts asked for in 1.4 and 1.5.

The dimension-zero case, which the roadmap adds to the Varifolds definition, is handled completely. At large times the Gaussian area of a dimension-zero measure tends to its total mass, so its entropy is that mass ([`coldingMinicozziEntropy_zero_dim`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/GaussianArea.html#MeasureTheory.Measure.coldingMinicozziEntropy_zero_dim)). Applied to the two-point measure, this gives λ(S⁰) = 2. Several parts of 1.4 and 1.5 are still missing: invariance under rigid motions and dilations, the scaling law, the radial form, the area-ratio bound λ ≤ Λ/ω_k, and the computation that a multiplicity-one plane has entropy one.
