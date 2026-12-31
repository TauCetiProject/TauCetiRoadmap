# Progress log: FluidInterfacesAndBoundaryLayersDictionary

An append-only record of what landed on the FluidInterfacesAndBoundaryLayersDictionary roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"c4ce7abbaf93fddfca1f8d26306db9fd4ca273c2","prs":[75589],"roadmap":"FluidInterfacesAndBoundaryLayersDictionary","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
## FluidInterfacesAndBoundaryLayersDictionary: 2026-12-30 to 2026-12-30 (`c4ce7ab` to `addc90d`)

The first contribution to this roadmap is a small ODE comparison lemma for the boundary-layer end of the dictionary. [`ContinuousOn.pos_and_strictMonoOn_of_hasDerivWithinAt_mul_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ScalarLinear/PositiveDerivative.html#ContinuousOn.pos_and_strictMonoOn_of_hasDerivWithinAt_mul_of_tendsto) says that if v′ = w and w′ = g·w on a closed ray, with g continuous, and v tends to a limit above its initial value, then w is positive on the whole ray, endpoint included, and v increases strictly without ever reaching that limit (TauCeti#75589). With v = f′, w = f″ and g = −f, this is the argument in the Falkner–Skan Checks at β = 0: a Blasius-type function with f′(0) = 0 and f′ → 1 must have f″(0) > 0, so its profile cannot reverse.

None of the roadmap's own objects exist yet. There are no walls or solenoidal spaces on domains, no Stokes operator, no gSQG law, no water-wave or Prandtl definitions, and none of the four headline theorems.
