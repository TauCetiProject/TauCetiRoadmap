<!--tauceti-status:v1 {"roadmap":"PolynomialPartitioningAndIncidences","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5","ts":"2026-12-26T12:17:55Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"degrees of freedom for circles and unit circles (§3.1), the incidence theorem (§3.2), rich points, unit distances and circle incidences (§3.3)","state":"partial"}],"readme_sha":"af063859a31826bc81d36459d5bef16dc66a9a77c7a839508b741f7dce587e8c","roadmap":"PolynomialPartitioningAndIncidences","to_sha":"c7483bbfab1e53caab482e0efec3939a7ed90ee5"}-->
# Status: PolynomialPartitioningAndIncidences

This file documents the status of the PolynomialPartitioningAndIncidences roadmap up until `c7483bb` (2026-12-26T12:17:55Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the polynomial ham sandwich theorem, the Guth–Katz partitioning theorem in both of its forms, and the counts of lines and circles against a zero set are all proved. Layer 3 is partial. Incidences, degrees of freedom and the two elementary bounds are in place. The incidence theorem for lines and circles and its consequences have not begun.

### Named results

- **The polynomial ham sandwich theorem** — [`exists_bisecting_polynomial`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/HamSandwich.html#MvPolynomial.exists_bisecting_polynomial). Fewer than `(n + D choose n)` finite measures on `ℝⁿ` are bisected by one nonzero polynomial of degree at most `D`. It also has a [finite-set form](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/HamSandwich.html#MvPolynomial.exists_bisecting_polynomial_finset) and an [equal-mass form for measures that vanish on hypersurfaces](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/HamSandwich.html#MvPolynomial.exists_polynomial_measure_posSet_eq_measure_negSet).
- **The polynomial partitioning theorem of Guth and Katz** — [`exists_partitioning_polynomials`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Partitioning.html#MeasureTheory.Measure.exists_partitioning_polynomials). It gives `J` nonzero polynomials of controlled total degree whose `2^J` sign classes each carry at most a `2^(-J)` share of a finite measure. The [finite-set corollary](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Partitioning.html#Finset.exists_partitioning_polynomials_finset) is the form the incidence theorem will use.
- **Partitioning with a prescribed degree** — [`exists_partitioning_polynomials_of_degree`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Partitioning.html#MeasureTheory.Measure.exists_partitioning_polynomials_of_degree). The same theorem is stated in terms of a degree budget `D`, with the mass of each class decaying like `D⁻ⁿ`.
- **The Bézout bound in the plane** — [`encard_zeroSet_inter_zeroSet_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Bezout/Points.html#MvPolynomial.encard_zeroSet_inter_zeroSet_le). Two polynomials in two variables over a field, with no common factor of positive degree, have at most `deg P · deg Q` common zeros. This underlies the counts of lines and circles lying in a zero set.
- **The elementary incidence bounds** — [`incidences_le_card_add_mul_sq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.incidences_le_card_add_mul_sq) and [`incidences_le_mul_card_add_mul_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.incidences_le_mul_card_add_mul_pow). They bound incidences by `m + s n²` and by `(k − 1) n + s mᵏ`, the two cases the partitioning argument falls back on.

### Notable definitions and infrastructure

- **Sign classes** — [`signClass`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/SignSets.html#MvPolynomial.signClass). These are open and pairwise disjoint, and they cover the complement of the zero set of the product. A preconnected set that avoids that zero set lies in one class, and this is what lets a line or a circle be cut into arcs that each sit in a single cell.
- **Incidences and degrees of freedom** — [`Finset.incidences`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.incidences) and [`HasDegreesOfFreedom`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.HasDegreesOfFreedom). Both are defined for families of subsets of any type, so the same count serves lines, circles and unit circles. [Rich points](https://taucetiproject.org/docs/TauCeti/Combinatorics/Incidence/Basic.html#Finset.richPoints), the points on at least `k` members, are also defined.
- **The equation of a circle** — [`spherePolynomial`](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SpherePolynomial.html#TauCeti.spherePolynomial). It is [irreducible](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/SpherePolynomial.html#TauCeti.irreducible_spherePolynomial), so [at most `deg f / 2` circles lie in the zero set of `f`](https://taucetiproject.org/docs/TauCeti/Geometry/PolynomialPartitioning/Circles.html#MvPolynomial.two_mul_card_spheres_le_totalDegree).

### Roadmap coverage

Layer 1 is done, covering sign sets and bisection (§§1.1–1.2) and the ham sandwich theorem in both its equal-mass and inequality forms (§§1.3–1.4). Layer 2 is done, covering sign classes (§2.1), partitioning by number of polynomials and by degree (§§2.2–2.3), and every count in §2.4 for lines and circles against a zero set. Layer 3 is partial. §3.1 has the incidence count, degrees of freedom, both elementary bounds, and two degrees of freedom for lines. A search of the tree finds nothing that establishes degrees of freedom for unit circles (`2, 2`) or for circles (`3, 2`). It also finds nothing for §3.2, the incidence theorem, or for §3.3, the rich-point bound, the `C m^(4/3)` unit-distance bound and the bound for points and circles.

## The frontier

- **Degrees of freedom for circles (end of §3.1).** Show that distinct unit circles have `HasDegreesOfFreedom Γ 2 2` and distinct circles have `HasDegreesOfFreedom Γ 3 2`. The tree already knows that [a sphere of positive radius determines its centre and radius](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/Sphere.html#Metric.sphere_eq_sphere_iff).
- **The incidence theorem for lines and circles (§3.2).** All of its inputs are now proved: the finite-set partitioning theorem, the §2.4 bounds on the sign classes a member meets and on the members inside a zero set, and both elementary bounds. What remains is the three-case count and the real-exponent bookkeeping.
- **Rich points (§3.3).** `card_le_of_forall_rich` follows from §3.2 by the case split in the README. `richPoints` is already defined.
- **Unit distances and incidences with circles (§3.3).** These are the bounds `C m^(4/3)` and `C (m^(3/5) n^(4/5) + m + n)`. They need §3.2 together with the circle degrees of freedom from the first bullet.
