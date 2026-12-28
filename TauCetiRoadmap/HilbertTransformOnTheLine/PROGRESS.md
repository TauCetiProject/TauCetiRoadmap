# Progress log: HilbertTransformOnTheLine

An append-only record of what landed on the HilbertTransformOnTheLine roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"7821d420369530b00a4b5ef3ece0ab15c256c212","prs":[62975],"roadmap":"HilbertTransformOnTheLine","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
## HilbertTransformOnTheLine: 2026-12-19 to 2026-12-21 (`7821d42` to `02914fb`)

The first work on this roadmap is the pair of convolution theorems on `L²` that Layer 2 needs (TauCeti#62975). For `f, g ∈ L²` the convolution `f ∗ g` is, at every point, the inverse Fourier integral of the product of the `L²` Fourier transforms ([`convolution_eq_integral_fourier_mul_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace/Convolution.html#MeasureTheory.MemLp.convolution_eq_integral_fourier_mul_fourier)). Dually, the Fourier integral of the integrable product `f g` is, at every frequency, the convolution of the two transforms ([`fourier_mul_eq_integral_fourier_mul_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace/Convolution.html#MeasureTheory.MemLp.fourier_mul_eq_integral_fourier_mul_fourier)). Mathlib's convolution theorem asks for both factors to be integrable, and these results drop that hypothesis. The same change adds the reflection rule [`𝓕(𝓕 f)(ξ) = f(−ξ)`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace.html#MeasureTheory.Lp.coeFn_fourier_fourier) for the `L²` transform. Later the roadmap feeds these into the semigroup law for the Poisson and conjugate Poisson kernels and into the proofs of Bedrosian's and Tricomi's product identities.

The Hilbert transform itself has not appeared yet. The truncations, the principal value, the maximal truncation, Pichorides' constant and the conjugate Poisson kernel are all still to be defined, so none of the theorems about them has been started.
