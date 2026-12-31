<!--tauceti-status:v1 {"roadmap":"PolynomialPartitioningAndIncidences","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"degrees of freedom for unit circles and circles (§3.1); rich points, unit distances and circle incidences (§3.3)","state":"partial"}],"readme_sha":"d08e946913fa42da2fa20192dbd461988a875e4aa34efc91b933abf2ee86ef1b","roadmap":"PolynomialPartitioningAndIncidences","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: PolynomialPartitioningAndIncidences

This file documents the status of the PolynomialPartitioningAndIncidences roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done, and the summit of Layer 3 has been reached. That summit is the Pach–Sharir incidence theorem for lines and circles, with Szemerédi–Trotter as its case for lines. Layer 3 is still partial. Degrees of freedom for unit circles and for circles are not proved, and the consequences in §3.3 (rich points, unit distances and circle incidences) have not begun.

### Named results

- **The incidence theorem of Pach and Sharir for lines and circles** — [`incidences_le_of_hasDegreesOfFreedom`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Incidence.html#Finset.incidences_le_of_hasDegreesOfFreedom). Take `n` lines and circles in the plane with `k` degrees of freedom and multiplicity `s`. They have at most `C (m^(k/(2k−1)) n^((2k−2)/(2k−1)) + m + n)` incidences with `m` points, and the proof goes by polynomial partitioning.
- **The Szemerédi–Trotter theorem** — [`incidences_le_of_finrank_direction_eq_one`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Incidence.html#Finset.incidences_le_of_finrank_direction_eq_one). `m` points and `n` lines of the Euclidean plane have at most `111 (m^(2/3) n^(2/3) + m + n)` incidences.
- **The polynomial ham sandwich theorem** — [`exists_bisecting_polynomial`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/HamSandwich.html#MvPolynomial.exists_bisecting_polynomial). One nonzero polynomial of degree at most `D` bisects any fewer than `(n + D choose n)` finite measures on `ℝⁿ`. The theorem also holds for finite sets, and in an equal-mass form for measures that vanish on hypersurfaces.
- **The polynomial partitioning theorem of Guth and Katz** — [`exists_partitioning_polynomials`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Partitioning.html#MeasureTheory.Measure.exists_partitioning_polynomials). It gives `J` nonzero polynomials of controlled total degree whose `2^J` sign classes each carry at most a `2^(-J)` share of a finite measure. It comes with a [finite-set form](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Partitioning.html#Finset.exists_partitioning_polynomials_finset) and a [prescribed-degree form](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Partitioning.html#MeasureTheory.Measure.exists_partitioning_polynomials_of_degree).
- **The Bézout bound in the plane** — [`encard_zeroSet_inter_zeroSet_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Bezout/Points.html#MvPolynomial.encard_zeroSet_inter_zeroSet_le). Two polynomials in two variables with no common factor of positive degree have at most `deg P · deg Q` common zeros.

### Notable definitions and infrastructure

- **Sign classes** — [`signClass`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SignSets.html#MvPolynomial.signClass). A preconnected set avoiding the zero set lies in a single class. This is what lets a curve be cut into arcs that each sit in one cell.
- **Incidences and degrees of freedom** — [`Finset.incidences`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.incidences) and [`HasDegreesOfFreedom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.HasDegreesOfFreedom). They are defined for families of subsets of any type, and [rich points](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.richPoints) are defined as well. Both elementary bounds are proved, including a form [summed over the cells of a partition](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.HasDegreesOfFreedom.incidences_le_mul_card_add_mul_pow_mul_card_of_cells).
- **Lines and circles as one class of curves** — [`Set.IsLineOrCircle`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/LineOrCircle.html#Set.IsLineOrCircle). It joins the §2.4 counts into the uniform statements the incidence proof consumes. Such a curve meets [at most `2D + 1` sign classes](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/LineOrCircle.html#Set.IsLineOrCircle.encard_setOf_inter_signClass_nonempty_le), and at most `3/2 · deg f` of them lie in a zero set.

### Roadmap coverage

Layers 1 and 2 are done. That covers sign sets, bisection and the ham sandwich theorem (§§1.1–1.4), sign classes, partitioning by count and by degree, and every count of §2.4. Layer 3 is partial. §3.2, the incidence theorem, is done. §3.1 is done except for degrees of freedom of circles. Incidences, degrees of freedom, both elementary bounds and two degrees of freedom for lines are proved. A search of the tree finds nothing proving `HasDegreesOfFreedom Γ 2 2` for distinct unit circles or `HasDegreesOfFreedom Γ 3 2` for distinct circles. It also finds nothing for §3.3: no rich-point bound, no unit-distance bound and no circle incidence bound.

## The frontier

- **Degrees of freedom for circles (end of §3.1).** Prove that distinct unit circles have `HasDegreesOfFreedom Γ 2 2` and that distinct circles have `HasDegreesOfFreedom Γ 3 2`. The tree already knows that [a sphere of positive radius determines its centre and radius](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Sphere.html#Metric.sphere_eq_sphere_iff).
- **Rich points (§3.3).** `card_le_of_forall_rich` follows from the incidence theorem by the README's case split on `r`. It needs nothing beyond what is now proved.
- **Unit distances (§3.3).** `card_unitDistancePairs_le`, the bound `C m^(4/3)`, applies the incidence theorem to the unit circles centred at the points. It is blocked only by the unit-circle degrees of freedom.
- **Incidences of points and circles (§3.3).** `incidences_circles_le`, the bound `C (m^(3/5) n^(4/5) + m + n)`, is the incidence theorem with `k = 3`. It is blocked only by the circle degrees of freedom.
