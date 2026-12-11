# Progress log: GromovHausdorffProkhorov

An append-only record of what landed on the GromovHausdorffProkhorov roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"023a174ac9b3f039ae7f24f56a4fd37eec9b00ad","prs":[55795],"roadmap":"GromovHausdorffProkhorov","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
## GromovHausdorffProkhorov: 2026-12-08 to 2026-12-08 (`023a174` to `d5573ad`)

The roadmap's first piece is in place: the relation that decides when two compact metric probability spaces count as the same. [`AreMeasuredIsometric`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric) asks for an isometry of one whole carrier onto the other that pushes one measure to the other, so points outside the support of the measure still matter (TauCeti#55795). It is an equivalence relation, with [symmetry](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric.symm) proved for Borel spaces. It preserves being a probability measure and the diameter, and it [maps support onto support](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric.exists_image_support) when the target is Borel. For nonempty compact spaces it [implies equality in Mathlib's Gromov–Hausdorff space](https://taucetiproject.org/docs/TauCeti/MeasureTheory/OptimalTransport/MetricMeasure/MeasuredIsometric.html#TauCeti.AreMeasuredIsometric.toGHSpace_eq). That completes roadmap item 1.1. The cost of a metric coupling, gluing, and the distance itself have not been started.
