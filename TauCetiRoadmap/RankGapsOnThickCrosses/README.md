# Roadmap: rank gaps on thick crosses, part I

**Summary.** The end goals this roadmap serves are two results in positive characteristic that the
proposed roadmap DivisorClassesOnSurfacesOverFiniteFields states given named inputs: for a smooth
projective scheme `S` of dimension at most two over a finite field `k` and a prime `ℓ` other than
the characteristic, the classes of line bundles span the part of `H²(S_k̄, ℚ_ℓ(1))` fixed by
Frobenius; and, for an abelian variety over a global function field, the Tate–Shafarevich group is
finite and the rank and leading-coefficient formula holds. They are reached through the proposed continuation
RankGapsOnThickCrossesPartII, whose subject is a uniform gap between normalised cohomology counts
of twisted bundles on the thickenings `D_n = {x^n = 0}` of an ample curve `D` on a smooth
projective surface `X` in positive characteristic; the source collection's formal development
takes its form of that gap as one of seven inputs of the surface statement behind both results.
This roadmap builds the machinery behind the gap, and proves neither end goal, nor the gap, nor any
other of those inputs. A twisted bundle is presented by an invertible matrix of unit cochains in a
canonical Godement cochain model of the étale site, and its twisting is a unit 2-cochain `g`, its
charge. Bundles are pushed along a tilt, a Frobenius-type endomorphism that raises the curve's
equation to a power.

The headline theorems are these.

- *The bridge.* Let `X` be noetherian, `n ≥ 1` invertible on `X`, and `g` a unit 2-cochain that is
  étale-locally a curvature with `g^n = 1`. The twisted lines with curvature `g` and `n`-th power 1
  form a gerbe banded by `μ_n`, and every class of `H²(X, μ_n)` arises this way. Twisted bundles of
  charge `g^a` are equivalent to the locally free twisted modules of finite constant rank and weight
  `a mod n` on that gerbe. For every `g`, `g` is a curvature at the generic point of an integral `X`
  exactly when its Brauer class vanishes there.
- *The rank-one threshold.* Let `X` be integral, proper and Cohen–Macaulay of dimension at least 2
  over a field, with `L` ample and `s` a nonzero section of `L` whose zero scheme `D` is integral
  and Cohen–Macaulay. There is `C ≥ 0` with the following property. Let `A`, `B` be twisted bundles
  on `X` of opposite charges `g` and `g⁻¹` whose product `A ⊗ B`, which is neutral, has bound `b`.
  Let `E`, `F` be neutral twisted bundles on `dD`, with `d ≥ 1` and `d ≥ 2b + C`, whose product is
  the restriction of `A ⊗ B`, whose restrictions to `D` have bound `b`, and which both have nonzero
  sections. Then `g` is a curvature at the generic point of `X`.
- *Regular alphabets.* Let `c` be an integer. On a board over a perfect field of characteristic
  `p`, for all large `n`, the rows of `n²` letters pushed by a high Frobenius are restrictions of
  the members of a batch: classes on `X` with a common bound `n³ − c` on the curve, whose balanced
  products, which are neutral, have the same bound on `X`.

The roadmap sits in Tau Ceti as follows.

- AlgebraicModuliForArithmeticGeometry supplies gerbes, bands and their classification by `H²`,
  and regularity for an ample line bundle with constants that do not depend on the bundle or its
  rank, together with negative vanishing and detection of cohomology on thickenings.
- HeightsRationalPointsAndObstructions supplies the twisted modules of the bridge and their direct
  images.
- SchemeAndStackFoundations supplies scheme Frobenius, étale and coherent cohomology, Godement
  cochains on the étale site, direct images along finite and integral maps, divisor sequences and
  top cohomology.
- The proposed continuation RankGapsOnThickCrossesPartII and the later parts of
  TwistedBundlesAndHermitianPencils, whose first part treats the ℓ-adic Kummer theory of the Brauer
  group, are intended to build on the cochain model, boards and the uniform estimates.

In the layers below, Layer 1 defines boards, and Layer 2 the cochain model and the bridge. Layer 3
moves bounds along pushes, and Layer 4 regularises alphabets. Layer 5 holds the threshold and the
barrier, Layer 6 the reservoir and the vacuum, and Layer 7 the slot and graph comparisons.

## Conventions

These four conventions keep their numbering, so that other roadmaps can cite them by number.

(i) *Schemes and counts.* Schemes are arbitrary; no universe restriction is part of any statement.
The cochain rings of §2.1 are products over the geometric points of a scheme with values in
algebraically closed fields of the scheme's universe (StacksEtale Definition 03PO), so they lie one
universe higher. `k` denotes a field. For `π : X → Spec k` proper and a vector bundle (finite
locally free module) `M`, `h^i(M) = dim_k H^i(X, M)` and `χ(M) = Σ_i (−1)^i h^i(M)`. Cohomology of
quasi-coherent modules is Tau Ceti's `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, and étale cohomology is
Mathlib's `CategoryTheory.Sheaf.H` on the small étale site.

(ii) *Line bundles and twists.* Line bundles are invertible sheaves. Relations such as `T^*x = x^r`
between sections of line bundles are asserted through specified isomorphisms of line bundles, as in
§1.3. §1.5 presents line bundles and their sections by families of germs, in which these relations
are equalities of families, and compares the two presentations. `H^t` is the `t`-th tensor power of
`H` and `M(t) = M ⊗ H^t`. `H^t` also denotes the neutral rank-one class of `H^t` (§2.4).

(iii) *Étale direct images along integral maps.* "(EB)" names the following package of facts,
stated in SchemeAndStackFoundations §§2.11 and 2.27 and EtaleCohomologyFoundations §F.0.4
(StacksEtale Lemma 04C2, Propositions 03QP and 04FZ):

- direct image along an integral morphism commutes with every base change and has no higher direct
  images;
- along a finite morphism its stalk at a geometric point with algebraically closed field is the
  product of the stalks over the lifts with the same field;
- along an integral universally injective morphism, such a geometric point over the image has
  exactly one such lift;
- it vanishes off the image;
- for an integral universally injective morphism the counit `f^*f_* → id` is an isomorphism;
- a universal homeomorphism induces isomorphisms on étale cohomology.

These are theorems of those sections, never hypotheses. A route that uses them says "(EB)".

(iv) *Notation.* `Pos q = {0, 1, …, q}`. `sign(0) = 1` and `sign(i) = −1` for `i ≠ 0`. "For all
large `n`" means for all `n` beyond some `n₀`. `#S` is the number of elements of a finite set `S`.
The cochain coface maps are named as in §2.1. "Cross" is the word of the manuscript (OAI26TCD),
whose configuration is two curves meeting in a corner. The configuration of Layer 1 is one ample
curve carrying `2d` marked points, which plays the same part.

*Section numbers.* The sections of each layer are numbered from 1, and other roadmaps cite them by
the ids of their headings. A lettered reference `§N(x)` names the section of Layer `N` in the
position of the letter: §2(g) is §2.7, and §2 alone is Layer 2. The items of a section keep their
order, with two items split: §6(b)(i) is §6.2(i) and (ii), so §6(b)(ii), the supply, is §6.2(iii);
and §3(c)(iv) is §3.3(iv) and (v).

## Layer 1: Boards: flags, panels and tilts

The configuration is a surface `X` with one ample curve `D = {x = 0}`, two further sections `y`, `w`
that cut `2d` marked points out of `D`, and a Frobenius-type endomorphism `Q` that raises `x`, `y`,
`w` to a power. Thickenings `D_m = {x^m = 0}` of `D` carry the twisted bundles of the later layers.

### 1.1 Flags

A *flag* on a scheme `X` consists of:

- line bundles `H_x` and `H`;
- a section `x` of `H_x` and sections `y`, `w` of `H` such that `x`, `y`, `w` have no common zero;
- for `b ∈ {Y, W}` and `i ∈ ℕ`, *marks* `m_{b,i}`, which are sections of `H ⊗ H_x^{−1}` over the
  open subscheme `U_z` where `z := y + w` generates `H`.

The *axes* are `a_Y = y` and `a_W = w`. `D_m ⊆ X` is the closed subscheme `x^m = 0`, `D = D_1`, and
`ι_m : D_m → X` is the inclusion. `K_{b,m,n} ⊆ D_m` is the closed subscheme `a_b^n = 0`. The
sections `y`, `w` generate `H` on every `D_m`. `Mark_d = {Y, W} × {0, …, d − 1}`.

API:

- `D_m ⊆ D_n` for `m ≤ n`, and `D_m ⊆ X` has the same underlying space as `D` for `m ≥ 1`;
- `[y : w] : D_m → ℙ¹` is defined on every `D_m`;
- pull-back of a flag along a morphism is a flag, with `D_m` pulled back to `D_m`.

**Checks.**

- On `ℙ²` with homogeneous coordinates `(x : y : w)`, `H_x = H = O(1)`, the three coordinates form a
  flag; `D` is the line `x = 0` and `D_2` its double line. The triple `(x, y, y)` has the common
  zero `(0 : 0 : 1)` and is not a flag.

Locator: OAI26lib, SurfaceFlags/Basic.lean (BFlag, BFlag.z, BFlag.axis, BFlag.pull) and
SurfaceFlags/Spec.lean (BFlag.D, BFlag.K, BFlag.generatesD).
Status: definition.
*Needs:* nothing beyond Mathlib's schemes and Tau Ceti's invertible sheaves
(`TauCeti.AlgebraicGeometry.InvertibleSheaf`).

### 1.2 Flags over a base, split flags and panels

For `π : X → S` and `d ∈ ℕ`, the flag *lies over `π` in degree `d`* if:

- `d ≥ 2`;
- `π` is flat, quasi-compact, locally of finite type and separated;
- `x` is a nonzerodivisor in every local ring of `X`;
- `(π, [y : w]) : D → S × ℙ¹` is finite, flat and of rank `d` at every point.

It is *split* if moreover `H_x = H` and, for every `b` and `i < d`, some section `σ` of `π` has
`σ^*x = 0`, `σ^*a_b = 0` and `σ^*m_{b,j} = δ_{ij}` for `j < d`. A *panel of degree `d` over `k`* is
a scheme `X` with `π : X → Spec k` and a split flag of degree `d` over `π` such that:

- `π` is projective;
- `H` is ample;
- `X` and `D` are integral;
- `dim X = 2` and `dim D = 1`.

Its *marked points* `p_β`, `β ∈ Mark_d`, are the images of the closed point under the sections.
They lie on every `D_m` with `m ≥ 1`.

API:

- the marked points are `2d` distinct `k`-rational points of `D`: `d` on each axis, separated by
  the marks;
- `D_m` is proper over `k` and `H|_{D_m}` is ample, so `(D_m, H|_{D_m})` is polarised
  (AlgebraicModuliForArithmeticGeometry §1.8);
- `x^m` is a section of `H^m` with zero scheme `D_m`, and `x` is a nonzerodivisor, so
  SchemeAndStackFoundations §2.29 applies to `D` as an effective Cartier divisor.

**Checks.**

- On `ℙ²` with `H_x = H = O(a)`, the rank of `[y : w] : D → ℙ¹` is `a²`, the degree of `O(a)` on
  the curve `D`. For `a = 1` (`D` a line) the rank is 1, so lines give no panel. For `a = 2`, three
  conics `x`, `y`, `w` with no common zero, such that `x` meets `y` and `w` in four distinct
  rational points each, give a split flag of degree 4.

Locator: OAI26lib, SurfaceFlags/Spec.lean (BFlag.onLine, BFlag.Over, BFlag.Split, BFlag.Surface,
Panel) and SurfaceFlags/Point.lean (BFlag.Mark, Split.σ, Split.point). The manuscript's
configuration is OAI26TCD Definition 3.5 (p. 19).
Status: definitions.
*Needs:* 1.1; Mathlib `AlgebraicGeometry.Flat`, `AlgebraicGeometry.IsFinite`; Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`.

### 1.3 Tilts and boards

A *tilt of scale `r`* on a flag is an endomorphism `T` of `X` with `r > 0`, together with
isomorphisms `φ_x : T^*H_x ≅ H_x^{⊗r}` and `φ : T^*H ≅ H^{⊗r}`, such that:

- `φ_x(T^*x) = x^r`, `φ(T^*y) = y^r`, `φ(T^*w) = w^r` and `φ(T^*z) = z^r`;
- `T` is finite, flat, surjective and universally injective, of rank `r²` at every point
  (Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`).

On a panel a tilt must moreover fix the marked points: `T(p_β) = p_β` as points of `X` for every
`β ∈ Mark_d`. A general flag has no marked points (§1.2 defines them for a panel only), and a tilt
of it is subject to the two conditions above alone.

For a structure morphism `π : X → Spec k`, `T` is *over `k`* if `π ∘ T = π`. It is *contractive*
if, for every `p`, the local map `O_{X,T(p)} → O_{X,p}` sends the maximal ideal into the square of
the maximal ideal.

A *board of degree `d` and scale `q` over `k`* is a panel such that:

- `π` and `D → Spec k` are smooth;
- `q ≥ 2` is a power of the prime `p = char k`;
- `Q` is a tilt of scale `q` that is over `k` and contractive.

An endomorphism is *synchronised* if it commutes with `Q`.

API:

- `T^{−1}(D_n) = D_{rn}` as closed subschemes, so the square formed by `T_n : D_{rn} → D_n` over `T`
  is cartesian; for `m ≤ rn`, `T` maps `D_m` into `D_n`;
- `T_n` is finite, flat, surjective and universally injective, of rank `r²` at every point, as a
  base change of `T`. It is not the map `D → D` that `T` induces on the curve: for the Frobenius
  tilt of a board over a perfect field (§1.4(i)), that map is the Frobenius of the smooth curve `D`,
  of rank `r` (SchemeAndStackFoundations §0.35(e));
- the identity is a tilt of scale 1, composites of tilts of scales `r` and `s` are tilts of scale
  `rs`, and iterates `T^e` are tilts of scale `r^e`; over `k` is kept by composites and iterates; a
  composite is contractive when one of its factors is, so `T^e` is contractive for `e ≥ 1` when `T`
  is. The identity is contractive exactly when `𝔪 = 𝔪²` in every local ring of `X`; on a locally
  noetherian `X` this means, by Nakayama's lemma, that every local ring is a field. So on a panel
  `T^0`, the identity, is not contractive: a closed point has a local ring of dimension 2;
- on an integral `X` with `y ≠ 0`, `φ` is determined by `T` (two such isomorphisms agree on the
  dense open where `y` or `w` generates `H`). If also `x ≠ 0`, `φ_x` is determined as well (two
  choices agree on the dense open where `x` generates `H_x`), so the tilt data on `T`, when they
  exist, are unique. This holds on a panel, where `x` is a nonzerodivisor and `y` is nonzero on `D`;
- `φ(T^*z) = z^r` follows from the conditions on `y` and `w` when `r` is a power of `char k`, since
  `(y + w)^r = y^r + w^r` there.

**Checks.**

- The identity of a panel is a tilt of scale 1 (rank `1 = 1²`), and it is not contractive at a
  closed point. So `q ≥ 2` and contractivity exclude the trivial board.
- *On a general flag the identity can be contractive.* On `X = Spec k`, with `H_x = H = O`,
  `x = y = 1`, `w = 0` and all marks 0, the identity is a tilt of scale 1, and it is contractive,
  since the maximal ideal of `k` is `0 = 0²`. This is why the negative statement is made on a panel.
- In characteristic `3`, if `yw ≠ 0` as a section of `H^{⊗2}`, an isomorphism `φ : T^*H ≅ H^{⊗2}`
  with `φ(T^*y) = y²` and `φ(T^*w) = w²` has `φ(T^*z) = y² + w²`, which differs from `z²` by
  `2yw ≠ 0`, as 2 is invertible; so no tilt of scale 2 exists. On a panel `yw ≠ 0` holds, since `X`
  is integral and `y`, `w` are nonzero on `D`. On the point flag above over `𝔽₃`, where `yw = 0`,
  the identity with `φ = id` meets all three squaring equations (`1 = 1²`, `0 = 0²`, `1 = 1²`); it
  is no tilt of scale 2 only because its rank is 1, not 4.
- *Uniqueness of `φ_x` needs `x ≠ 0`.* On `X = Spec 𝔽₃` with `H_x = H = O`, `x = 0`, `y = 1`,
  `w = 0` and all marks 0 (a flag, since `y` has no zero), the identity with `φ = id` is a tilt of
  scale 1 with `φ_x = id` and also with `φ_x = 2·id`: both send `T^*x = 0` to `0 = x`. The two
  differ at 1 (values 1 and 2). On the point flag of the second Check, where `x = 1`, the equation
  `c·1 = 1` forces the multiplier `c = 1`.
- *A tilt of a general flag need not fix its rational points.* On `X = 𝔸¹ = Spec 𝔽₃[t]` with
  `H_x = H = O`, `x = 0`, `y = 1`, `w = 0` and all marks 0 (a flag, since `y` has no zero), the
  translation `t ↦ t + 1` with `φ_x = φ = id` meets the four equations (`0 = 0`, `1 = 1`, `0 = 0`,
  `1 = 1`) and is an automorphism, of rank `1 = 1²`. It is a tilt of scale 1, and it moves each of
  the three `𝔽₃`-rational points (it fixes the closed point `t³ − t − 1`, since
  `(t + 1)³ − (t + 1) − 1 = t³ − t − 1` in characteristic 3).
- *On a panel the marked-point condition is not implied by the others.* On `ℙ²` over `𝔽̄_p`, `p`
  odd, with coordinates `(X : Y : Z)`, `H_x = H = O(2)`, `x = Y² − XZ`, `y = X² − Z²` and
  `w = X² + Z²` (no common zero), the curve `D` is the conic `(s : t) ↦ (s² : st : t²)`, on which
  `y = s⁴ − t⁴` and `w = s⁴ + t⁴`. So `[y : w]` has degree 4, the marked points are `t/s = u` with
  `u⁴ = 1` on the axis `y = 0` and `u⁴ = −1` on the axis `w = 0`, all eight lie in the affine open
  `U_z = {X ≠ 0}`, where marks with the values `δ_{ij}` exist, and this is a panel of degree 4. The
  involution `(X : Y : Z) ↦ (X : −Y : Z)`, with `φ_x = φ` the isomorphism given by its linear lift
  `diag(1, −1, 1)`, sends `x`, `y`, `w`, `z` to themselves and has rank `1 = 1²`, but it acts on
  `D` by `u ↦ −u` and fixes none of the eight marked points: it meets every other condition of a
  tilt of scale 1 and is no tilt of the panel.
- The rank condition `r²` excludes the Frobenius of a smooth curve over a perfect field, which has
  rank `r` (SchemeAndStackFoundations §0.35).
- *The thickening map has rank `r²`.* On `𝔸² = Spec k[u, v]` over a perfect field of
  characteristic 2, with `D = V(u)` and `T` the Frobenius (`r = 2`), `T_1 : D_2 → D_1` is
  `k[v] → k[u, v]/(u²)`, `v ↦ v²`, and the target is free over the image with basis `1, u, v, uv`:
  rank 4. The induced map `D → D` is `k[v] → k[v]`, `v ↦ v²`, of rank 2.

Locator: OAI26lib, SurfaceFlags/Board.lean (Panel.Tilt, Tilt.Over, Tilt.Contractive, Tilt.onD,
Board).
Status: definitions.
*Needs:* 1.2; Mathlib `AlgebraicGeometry.Scheme.Hom.finrank`,
`AlgebraicGeometry.UniversallyInjective`.

### 1.4 Frobenius tilts and the existence of boards

Prove:

- (i) Let `k` be perfect of characteristic `p` and `X` a nonempty scheme with a flag, smooth of pure
  relative dimension 2 over `k` (for instance a panel with `π` smooth). Then for every `e ≥ 0` the
  absolute `p^e`-Frobenius of `X` is a tilt of scale `p^e`. For `e ≥ 1` it is contractive, and it
  is over `k` exactly when `k` is a subfield of `𝔽_{p^e}`. For `e = 0` it is the identity, which
  is over `k` and not contractive.
- (ii) Let `k` be perfect and algebraic over a finite field of characteristic `p`, and consider a
  panel with `X` and `D` smooth over `k`. Then there is `n₀ > 0` such that, for every positive
  multiple `n` of `n₀`, the panel carries a board of scale `p^n`. Its tilt `Q` is the base change
  to `k` of the `p^n`-power Frobenius of a model over the finite field `𝔽_{p^{n₀}}` of the finitely
  many data the tilt involves: `X` with `H_x` and `H`, the sections `x`, `y`, `w`, the marks
  `m_{b,i}` with `i < d`, and the `2d` sections `σ` of the split condition. The marks with `i ≥ d`
  need not descend.

Route.

- (i) By SchemeAndStackFoundations §0.35, the Frobenius `F` acts on `x`, `y`, `w`, `z` and `H`
  through the canonical isomorphisms `F^*L ≅ L^{p^e}`. It is the identity on points (so on a panel
  it fixes the marked points), it is a universal homeomorphism, and it is finite and flat of rank
  `p^{2e}`. It sends `𝔪` into `𝔪^{[p^e]}`, which lies in `𝔪²` when `e ≥ 1`.
- (ii) `k` is the union of its finite subfields, so `Spec k` is the limit of their spectra, with
  affine transition maps. `X`, `D`, their smoothness and the sections `σ`, as morphisms
  `Spec k → X`, descend to a finite subfield by SchemeAndStackFoundations §0.9. The line bundles
  `H_x` and `H`, the sections `x`, `y`, `w` as morphisms from `O_X`, the marks with `i < d` as
  morphisms from `O` over `U_z` (the base change of the open where the descended `z` generates), and
  the equalities `σ^*x = 0`, `σ^*a_b = 0` and `σ^*m_{b,j} = δ_{ij}` descend after enlarging the
  subfield, by JacobianChallengePartII §0.0 applied to the models of `X`, of `U_z` and of `Spec k`.
  This gives a model `X₀` of these data over a finite subfield `𝔽_{p^{n₀}}` of `k`. For `n₀ | n`,
  the `p^n`-power Frobenius of `X₀` is linear over `𝔽_{p^{n₀}}`, and `Q` is its base change to `k`.
  Then `Q` is a `k`-morphism, the identity on `𝔽_{p^{n₀}}`-rational points (so it fixes the marked
  points), and it raises the descended sections to the `p^n`-th power. As a scheme map, `Q` is the
  absolute Frobenius followed by the automorphism `id × F_k^{−n}`, so (i) gives the rank, flatness
  and contraction.

**Checks.**

- For `X = ℙ²_k` over `k = 𝔽̄_p`, with the coordinate flag of §1.1 and all marks 0, the
  coordinatewise `p`-th power map is the base change to `k` of the Frobenius of the coordinate flag
  over `𝔽_p`, the descent construction of the route of (ii) with `n₀ = 1`; it is a tilt of scale `p`
  over `k`. It is no instance of (ii), whose flag is a panel: here `D` is a line and `[y : w]` has
  degree 1 (§1.2). The absolute Frobenius of `X` agrees with it on `𝔽_p`-points and differs on
  scalars.
- *Only finitely many data descend.* Over `𝔽̄_p` with `H_x = H`, the marks `m_{b,i}` with `i ≥ d`
  may be constants `a_i` of unbounded degree over `𝔽_p`. No finite field contains them all, so the
  whole flag has no model over a finite field, while the data of (ii) do.

Locator: OAI26lib, SurfaceFlags/Frobenius.lean (absTilt, high_tilt, high_board).
Status: T2; proved in OAI26lib, in its presentation (§1.5), for a panel with `π` smooth: the tilt of
(i) by absTilt, and (ii) by high_tilt and high_board.
*Needs:* 1.3; SchemeAndStackFoundations §§0.9, 0.29 and 0.35; JacobianChallengePartII §0.0.

### 1.5 Presentation by families of germs

Let `Π_X` be the sheaf of rings `U ↦ ∏_{p ∈ U} O_{X,p}`. Its sections are *families of germs*
`s = (s(p))_p`, with no compatibility between points; it is the term
`G⁰(O_X) = ∏_p (i_p)_* O_{X,p}` of the Godement resolution (SchemeAndStackFoundations §2.5), and a
function gives the family of its germs. A *germ line bundle* is an `O_X`-submodule `L ⊆ Π_X` that
near every point is `u·O_X` for a family `u` of units; its sections are the families lying in `L`.
Products, powers and inverses of germ line bundles are formed by multiplying families. Pull-back
along `f : Y → X` sends a family `s` to `f^♮s = (f^#_q(s(f(q))))_q`, where
`f^#_q : O_{X,f(q)} → O_{Y,q}` is the local map, and a germ line bundle `L` to the germ line bundle
`f^♮L` that is `(f^♮u)·O_Y` where `L` is `u·O_X`.

A *normalised flag* on `X` consists of germ line bundles `H_x`, `H`, families `x` in `H_x` and `y`,
`w` in `H`, and families `m_{b,i}` (`b ∈ {Y, W}`, `i ∈ ℕ`) such that, with `z = y + w`:

- near every point `p` at which `z(p)` is a unit, `m_{b,i}` lies in `H·H_x^{−1}`;
- at every point `p`: `z(p) = 1` if `z(p)` is a unit; otherwise `y(p) = 1` if `y(p)` is a unit;
  otherwise `x(p) = 1`.

The last condition makes `x`, `y`, `w` have no common zero: where neither `z(p)` nor `y(p)` is a
unit, neither is `w(p) = z(p) − y(p)`, and `x(p) = 1`. For a normalised flag with `H_x = H`, a
*tilt of scale `r` in families* is an endomorphism `T` of `X` with `r > 0` such that:

- `T^♮x = x^r`, `T^♮y = y^r`, `T^♮w = w^r` and `T^♮z = z^r` as families, and `T^♮H = H^r`;
- `T` is finite, flat, surjective and universally injective, of rank `r²` at every point, and
  fixes the marked points when the flag is that of a panel.

Prove:

- (i) *Flags.* A germ line bundle is an invertible sheaf. Every embedding of an invertible sheaf
  `M` into `Π_X` as a germ line bundle is `s ↦ (s_p/e_p)_p` for generators `e_p` of the stalks
  `M_p`, and every choice of generators gives one. Forgetting the embeddings, and restricting the
  marks to `U_z`, sends a normalised flag to a flag (§1.1). Every flag arises so, up to
  isomorphisms of `H_x` and `H` carrying `x`, `y`, `w` and the marks to the data of the flag: for
  `H` take `e_p = z_p` where `z_p` generates `H_p`, else `e_p = y_p` where `y_p` does, else any
  generator; for `H_x` take `x_p` where neither `z_p` nor `y_p` generates `H_p`, else any
  generator; and extend the marks by `0` off `U_z`. When `H_x = H` these frames are determined at
  every point, so the normalised presentation is unique up to the values of the marks off `U_z`.
- (ii) *Pull-backs.* For `f : Y → X`, `f^♮` of a normalised flag is a normalised flag, whose flag
  is the pull-back of §1.1 through the isomorphisms `f^*L ≅ f^♮L`, `f^*s ↦ f^♮s`.
- (iii) *Tilts.* For a flag with `H_x = H`, the tilts in families of its normalised presentation
  are the tilts `(T, φ_x, φ)` of the flag (§1.3) with `φ_x = φ`, the isomorphism being
  `T^*H ≅ T^♮H = H^r ≅ H^{⊗r}`. The tilts of §1.4 on such a flag have `φ_x = φ` (the canonical
  isomorphisms, or their base changes), so they are tilts in families; for the absolute Frobenius
  `F^♮s = s^{p^e}` for every family `s`.

Route.

- (i) Near every point `M ≅ u·O_X`, and dividing by `u` makes the stalk maps of an embedding
  isomorphisms `M_p ≅ O_{X,p}`. The chosen frames give `z(p) = 1`, `y(p) = 1` and `x(p) = 1` where
  required, since `x_p` generates `H_{x,p}` where `y`, `w` and `z` vanish at `p`.
- (ii) A local homomorphism sends units to units and non-units to non-units, so the three
  conditions and the condition on the marks pass to `f^♮`.
- (iii) Let `e` be the frames of (i). Since `T^#_p` is local and `φ(T^*z) = z^r`,
  `φ(T^*y) = y^r`, the point `T(p)` lies in `U_z`, in `U_y` or in neither exactly when `p` does.
  Put `ε_p = φ(T^*e_{T(p)})/e_p^r`, a unit of `O_{X,p}`. For a section `s`, `φ(T^*s) = s^r` at `p`
  reads `T^#_p(s(T(p)))·ε_p = s(p)^r`, and the family equation reads `T^#_p(s(T(p))) = s(p)^r`.
  The equation for the frame itself (`z`, `y` or, with `φ_x = φ`, `x`) gives `ε_p = 1`, so the two
  sets of equations agree, and `φ` is the identity in the frames, which is `T^♮H = H^r`.
  Conversely, the equalities in families define `φ_x = φ`. The absolute Frobenius is the identity
  on points and the `p^e`-th power on every local ring.

**Checks.**

- *Normalising is a choice of frames.* On `X = Spec ℚ` with `H_x = H = O`, `x = y = w = 1` and all
  marks 0, the trivial frame gives `z = 2`, a unit other than 1, and is not normalised. The
  normalised presentation takes the frame `z` at the point: its families are `x = y = w = 1/2` and
  `z = 1`.
- *Tilts in families need `φ_x = φ`.* On `𝔸² = Spec 𝔽₃[t, v]` with `H_x = H = O`, `x = t`,
  `y = 1`, `w = 0` and all marks 0, the endomorphism `T` with `t ↦ 2t³`, `v ↦ v³` (the absolute
  Frobenius composed with the automorphism `t ↦ 2t`, `v ↦ v`) is finite, flat, surjective and
  universally injective of rank `9 = 3²`. With `φ = id` and `φ_x = 2·id` it is a tilt of scale 3:
  `2·2t³ = t³` in `𝔽₃`. The normalised presentation has the frame `z = 1` everywhere, with
  families `x = t`, `y = z = 1`, `w = 0`, and `T^♮x = 2t³ ≠ t³ = x³`. So `T` is no tilt in
  families, as (iii) says for `φ_x ≠ φ`.

Locator: OAI26lib, SurfaceFlags/Basic.lean (BFlag, with its normalisation fields and BFlag.pull)
and SurfaceFlags/Board.lean (Panel.Tilt, whose conditions are equalities of families); the families
of germs and their line bundles (the types X.Raw and X.Line of the fields of BFlag) are in
NumberTheory/Transcendence/Geo under lean/OAI.
Status: definitions, in OAI26lib's presentation; (i)–(iii) are written here, and the tilts of
OAI26lib for §1.4 (absTilt, high_tilt) are tilts in families.
*Needs:* 1.1; 1.2; 1.3; 1.4; SchemeAndStackFoundations §2.5.

### Examples

- `X = ℙ²` over `𝔽̄_p` with `H_x = H = O(2)`, and `x`, `y`, `w` conics defined over a finite field
  `𝔽` as in the Check of §1.2, with the eight marked points `𝔽`-rational. Then `d = 4`, and the
  marked points are the four points of `D` on each of the conics `y = 0` and `w = 0`. The marks are
  functions on the affine open `U_z` taking the values `δ_{ij}` there. For `p^n` a power of `#𝔽`,
  the `p^n`-power Frobenius over `𝔽` is the tilt. For the conic panel of the Check of §1.3 with
  `p = 3`, the conics are defined over `𝔽₃`, but the marked points, at `t/s = u` with `u⁸ = 1`, are
  rational over `𝔽₉` and not over `𝔽₃`: the Frobenius over `𝔽₃` sends `u ↦ u³` and fixes only
  `u = ±1`. So `𝔽 = 𝔽₉`, and `n₀ = 2` serves in §1.4(ii).
- A panel over `𝔽̄_p` whose surface `X` and curve `D` are smooth carries boards of scale `p^n` for
  every positive multiple `n` of some `n₀`, by §1.4(ii). The panel is a hypothesis: a smooth
  projective surface with a smooth ample curve need not carry one, and on `ℙ²` a line gives none,
  since `[y : w]` then has degree 1 (§1.2).

### Dependencies

§1.1 needs nothing beyond the libraries; §1.2 needs §1.1; §1.3 needs §1.2; §1.4 needs §1.3,
SchemeAndStackFoundations §§0.9, 0.29 and 0.35 and JacobianChallengePartII §0.0; §1.5 needs
§§1.1–1.4 and SchemeAndStackFoundations §2.5.

## Layer 2: The cochain model of gerbes and twisted bundles

Twisted objects are written with explicit cochains: a twisting is a unit 2-cochain, a twisted
bundle is a matrix of unit 1-cochains, and every operation is a matrix operation. The bridge
(§2.7) identifies this model with the twisted modules on gerbes of the tree.

### 2.1 The cochain rings

For a scheme `X`, let `C^i(X) = Γ(X, G^{i+1}(O_X))` for `i = 0, 1, 2, 3`, where `G` is the Godement
functor of SchemeAndStackFoundations §2.28 on the small étale site, built over all geometric points
with algebraically closed fields. So `C⁰(X) = ∏_{p ∈ P(X)} O^sh_{X,p}`, and each `C^{i+1}` is formed
from the stalks of the term before. These are commutative rings. Name the coface maps in the Čech
manner: `d₀`, `d₁ : C⁰ → C¹` are the cofaces `δ¹`, `δ⁰`, and `d₀₁`, `d₀₂`, `d₁₂ : C¹ → C²` are `δ²`,
`δ¹`, `δ⁰`. In the Čech picture of a covering `U`, they are the pull-backs along the projections of
`U ×_X U` onto the factors `0`, `1`, and of the triple product onto the factors `(0, 1)`, `(0, 2)`,
`(1, 2)`. They satisfy

    d₀₂ d₀ = d₀₁ d₀,   d₁₂ d₀ = d₀₁ d₁,   d₀₂ d₁ = d₁₂ d₁.

The multiplicative coboundaries on units are `∂u = d₁(u)/d₀(u)` on `C⁰`, and
`∂L = d₁₂(L)·d₀₁(L)/d₀₂(L)` on `C¹`. The coboundary on `C²` is the alternating product of the
four cofaces into `C³`.

API:

- strict functoriality: `f : Y → X` gives ring maps `f^* : C^i(X) → C^i(Y)` commuting with the
  cofaces, with `(g ∘ f)^* = f^* g^*` and `id^* = id` (SchemeAndStackFoundations §2.28);
- the equaliser of `d₀`, `d₁` is `Γ(X, O_X)`, and on units it contains `Γ(X, μ_n)` as the units
  `u` with `u^n = 1`;
- for `n` invertible on `X`, every unit of `C^i(X)` has an `n`-th root, because the stalks are
  strictly henselian and the Godement terms are products of stalks.

**Checks.**

- The three identities are the cosimplicial identities `δ²δ¹ = δ¹δ¹`, `δ²δ⁰ = δ⁰δ¹` and
  `δ¹δ⁰ = δ⁰δ⁰`. With the opposite naming `d₀ = δ⁰`, the second identity would read
  `d₁₂d₁ = d₀₁d₀`, which fails in the Čech picture.

Locator: OAI26lib, Gerbes/Rings.lean (R0, R1, R2, v0, v1, e01, e02, e12).
Status: definitions.
*Needs:* SchemeAndStackFoundations §2.28.

### 2.2 Twisted lines, curvature and gerbes

A *twisted line* on `X` is a unit `L` of `C¹(X)`. Its *curvature* is
`curv L = d₀₂(L)/(d₁₂(L)·d₀₁(L)) = (∂L)^{−1}`. `Gerb(X)` is the group of units `g` of `C²(X)` that
are étale-locally curvatures: for every `Y → X` and `y ∈ Y` there are an étale `U → Y` with `y` in
its image and a twisted line `L` on `U` with `curv L = g|_U`. A line bundle `M` with a choice of
generators `e` of its stalks at all geometric points gives the twisted line `L_M = d₀(e)/d₁(e)`,
of curvature 1. For `X` irreducible with generic point `η`, `g` *has a generic line* if `g`
restricted to `Spec O_{X,η}` is a curvature.

Prove:

- `curv` is a homomorphism, and `curv(∂u) = 1` for units `u` of `C⁰`;
- a unit `g` of `C²(X)` lies in `Gerb(X)` exactly when its coboundary in `C³(X)` is 1 (the
  Godement complex of `𝔾_m` is exact as a complex of sheaves, SchemeAndStackFoundations §2.28);
- the groups `Gerb(X)` and the curvatures are stable under pull-back: for `f : Y → X`, `f^*` sends
  `Gerb(X)` into `Gerb(Y)` and curvatures to curvatures;
- generic lines pull back along dominant morphisms of irreducible schemes.

**Checks.**

- For a line bundle `M`, replacing the frame `e` by `ue`, with `u` a unit of `C⁰`, changes `L_M` by
  `(∂u)^{−1}`, so the class of `L_M` modulo coboundaries does not depend on the frame. It is the
  class of `M` in `H¹(X, 𝔾_m)` (SchemeAndStackFoundations §2.28): the local solutions `v` of
  `∂v = L_M` are the `m/e` with `m` a local generator of `M`, a torsor isomorphic to that of the
  local generators of `M`. The inverse ratio `d₁(e)/d₀(e)` has the class of `M^∨`.

Locator: OAI26lib, Gerbes/Gerb.lean (TL, TL.curv, IsGerb, Gerb) and Gerbes/GenericLine.lean
(Gerb.GenericLine).
Status: definitions.
*Needs:* 2.1; SchemeAndStackFoundations §2.28.

### 2.3 Twisted bundles

For a finite set `I`, a *twisted bundle of index `I`* on `X` is an invertible `I × I` matrix `A`
over `C¹(X)`. It *has charge* `g ∈ Gerb(X)` if `d₀₂(A) = g·d₁₂(A)·d₀₁(A)`, and it is *neutral* if
it has charge 1. A *section* is `s ∈ C⁰(X)^I` with `d₁(s) = A·d₀(s)`. A *morphism* `A → B`, with
`B` of index `J`, is a `J × I` matrix `F` over `C⁰(X)` with `d₁(F)·A = B·d₀(F)`, and an
isomorphism if `F` is invertible. The operations are matrix operations:

- *tensor product*: the Kronecker product `A ⊗ B`, of index `I × J`; charges multiply;
- *finite tensor products* `⊗_{j ∈ J} A_j`, of index `∏_j I_j`;
- *twist* by a twisted line `T`: the product `A·T`, whose charge is multiplied by `curv T`;
- *dual*: `A^∨ = (A^T)^{−1}`, the inverse transpose, of charge `g^{−1}`;
- *pull-back* along `f : Y → X`: `f^*A`, of charge `f^*g`.

Prove:

- (i) The sections of a neutral twisted bundle `A` of index `I` over the étale `X`-schemes form a
  vector bundle `V(A)` of rank `#I`. This is functorial for morphisms and compatible with
  isomorphisms, tensor products, duals and pull-backs. Every morphism of vector bundles
  `V(A) → V(B)` comes from a unique morphism `A → B`. Every vector bundle of constant rank `#I`
  is `V(A)` for some neutral `A` of index `I`.
- (ii) For twisted bundles `A`, `B` of the same charge, morphisms `A → B` are the sections of the
  neutral bundle `A^∨ ⊗ B`, through `vec(F)`, with the evaluation `(A^∨ ⊗ B) ⊗ A → B`.
- (iii) `h^i(A)` and `χ(A)` of a neutral bundle over a proper `X → Spec k` are those of `V(A)`.

Route. (i) Neutrality makes `A` étale-locally a coboundary `d₁(e)·d₀(e)^{−1}` with `e` invertible
over `C⁰`, by the local triviality of 1-cocycles of `GL_I` (SchemeAndStackFoundations §2.28). Then
the sections are `e·O^I`, locally free of rank `#I`. Full faithfulness compares sections locally.
Essential surjectivity chooses frames at all geometric points. (ii) The identity
`vec(B·X·A^{−1}) = (A^{−T} ⊗ B)·vec(X)` turns the morphism condition `d₁(F) = B·d₀(F)·A^{−1}` into
the section condition for `A^∨ ⊗ B`.

**Checks.**

- For the twisted line `L_M = d₀(e)/d₁(e)` of a line bundle `M` with frame `e`, the section
  condition `d₁(s) = L_M·d₀(s)` reads `d₁(s·e) = d₀(s·e)`, so the sections are the `s` with `s·e`
  in the equaliser of `d₀`, `d₁` on families of germs of `M`, and `V(L_M) = M` by `s ↦ s·e`. The
  inverse ratio `d₁(e)/d₀(e)` would present `M^∨`, by `s ↦ s/e`. In the Čech picture, with the
  frame given by generators `m_i` of `M` on `U_i`, `L_M` is `m_i/m_j`, and the section condition
  `s_j = (m_i/m_j)·s_i` says that `s_i·m_i = s_j·m_j` is a section of `M`.
- The transpose `A^T` is not a twisted bundle of any charge in general:
  `d₀₂(A^T) = g·d₀₁(A)^T·d₁₂(A)^T` has its factors in the reversed order. The inverse transpose
  satisfies the charge condition with `g^{−1}`.
- A twisted bundle of empty index has every charge and rank 0.

Locator: OAI26lib, Gerbes/TB.lean (TB, TB.Charge, TB.Neutral, TB.Hom, TB.Iso, TB.sec),
Gerbes/Model.lean (TB.Neutral.vb, TB.Neutral.rank), Gerbes/Tensor.lean (TB.tensor, morphisms as
sections of the tensor with the dual) and Gerbes/Neutral.lean (TB.Neutral.local_frame).
Status: T2; proved in OAI26lib, in its presentation, at the declarations named. The compatibility of
(i) with duals is derived here, from (ii) and the compatibility with tensor products, and is no
declaration there; the realisation of every vector bundle of constant rank is argued here by the
route above.
*Needs:* 2.2; SchemeAndStackFoundations §2.28; Mathlib `Matrix`, `Matrix.kronecker`.

### 2.4 Classes

A *class* on `X` is a twisted bundle up to isomorphism together with the size of its index, so
that rank is kept on the empty scheme, where all matrices are isomorphic. Prove that classes form
a commutative monoid under the tensor product, with unit the class of `(1)` of index a point, and
that rank is a monoid map to `(ℕ, ·)`. Charge, neutrality, and `h^i` and `χ` of neutral classes
are properties of classes. Pull-back is a monoid map. `H^t` denotes the neutral rank-one class of
`L_{H^t}` (Conventions (ii)).

**Checks.**

- On `X = ∅`, `C⁰(X)` is the zero ring, so any two twisted bundles, of indices `I` and `J`, are
  isomorphic. Their classes are equal exactly when `#I = #J`: indices of sizes 1 and 2 give
  distinct classes, two indices of size 1 give the same class. The rank of the class of index `I`
  is `#I`.

Locator: OAI26lib, Gerbes/Classes.lean (TC, TC.rank, TC.Charge).
Status: definitions.
*Needs:* 2.3.

### 2.5 Direct images of classes

Let `f : X → Y` be finite, flat and of the same rank `r` at every point, with `Y` nonempty. Prove:

- every class `A` on `X` has a direct image `f_*A`, the unique class on `Y` represented by a
  twisted bundle `B` (index `J`) such that some morphism `F : f^*B → A` makes `v ↦ F·f^*v` a
  bijection from `C⁰(Y)^J` onto `C⁰(X)^I`, `I` the index of a representative of `A`;
- for neutral `A`, the sections of `B` over each étale `V → Y` are those of `A` over `V ×_Y X`;
- `(g ∘ f)_* = g_* f_*`;
- `f′_* p^*A = q^*f_*A` for a cartesian square of `f` with `q : Y′ → Y`, `Y′` nonempty,
  `p : X′ → X` and `f′ : X′ → Y′`;
- the projection formula `f_*(A·f^*B) = f_*A·B`;
- `f_*A` has charge `g` if and only if `A` has charge `f^*g`;
- `rank f_*A = r·rank A`;
- for neutral `A`, `V(f_*A) = f_*V(A)`, so `h^i(f_*A) = h^i(A)` and `χ(f_*A) = χ(A)` over a proper
  `Y → Spec k`.

Route ((EB) used). Constant rank makes `f` finite locally free, which is what
SchemeAndStackFoundations §0.33 assumes: over an affine open `Spec R` of `Y` with preimage `Spec S`,
the rank of `f` at a prime of `R` is the rank there of the finite flat `R`-module `S` (Mathlib
`AlgebraicGeometry.Scheme.Hom.finrank_of_isPullback`,
`AlgebraicGeometry.Scheme.Hom.finrank_SpecMap_algebraMap`), so `S` is finitely presented
(`Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`) and projective
(`Module.Flat.projective_of_finitePresentation`). Every geometric point of `X` lies over exactly one
geometric point of `Y` with the same field. At a geometric point `q` of `Y`, `O^sh_{Y,q} ⊗ f_*O_X`
is the product of the strict henselisations at the lifts of `q` with the same field, which
correspond to the points of the fibre over `q` because the field of `q` is algebraically closed
(SchemeAndStackFoundations §2.27), and it is free of rank `r`. Choosing bases gives `B`. Uniqueness
and the compatibilities follow from the stalk formula and the matrix identities, and the neutral
case is the sheaf direct image (SchemeAndStackFoundations §0.33).

**Checks.**

- For `f` the identity, `f_*A = A`. For `f : Spec k ⊔ Spec k → Spec k` (rank 2 over a separably
  closed `k`), the direct image of the class of index `I` is the block sum, of rank `2·#I`.

Locator: OAI26lib, Gerbes/ClassDirect.lean (Hom.TCFinite, TC.Direct, Hom.tcPush),
Gerbes/ClassPush.lean and UniformRankGap/TiltPush.lean (rank_tcPush).
Status: T2; proved in OAI26lib, in its presentation and with the facts of Convention (iii) as a
class hypothesis, by the composition, base change, projection, charge and rank lemmas of
Gerbes/ClassPush.lean.
*Needs:* 2.4; SchemeAndStackFoundations §§0.33 and 2.27; Mathlib
`AlgebraicGeometry.Scheme.Hom.finrank_of_isPullback`,
`AlgebraicGeometry.Scheme.Hom.finrank_SpecMap_algebraMap`,
`Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant`,
`Module.Flat.projective_of_finitePresentation`.

### 2.6 Bounds, readiness and subframes

Let `L` be a line bundle on `X` (polarised as in AlgebraicModuliForArithmeticGeometry §1.8 where
bounds are used). A class *has bound `b`* (for `L`) if it is neutral and its vector bundle has bound
`b` (AlgebraicModuliForArithmeticGeometry §1.8). It is *ready at `t`* if it is neutral and the dual
of its vector bundle, twisted by `L^t`, is globally generated. For `X` irreducible, `A` is a
*subframe of `r` copies of `B`* if both are neutral, `rank A = r·rank B`, and some morphism of
vector bundles `V(A) → V(B)^{⊕r}` is bijective at the generic point.

API:

- bounds are monotone: bound `b` gives bound `b′` for `b′ ≥ b`; when `L` is globally generated,
  readiness is monotone too: ready at `t` gives ready at `t′ ≥ t` (on a panel `H` is globally
  generated, by `x`, `y`, `w`);
- twisting by `L^t` turns bound `b` into bound `b + |t|`, since the dual is twisted by `L^{−t}`;
- a class of bound `b` is ready at every `t ≥ b + C` (AlgebraicModuliForArithmeticGeometry §1.8(b)
  for the dual);
- a class `A` ready at `t` is a subframe of `rank A` copies of `L^t` on an integral `X`, and
  subframes are kept by tensoring with a neutral class.

**Checks.**

- On `ℙ¹` with `L = O(1)`, the class of `O(−1)` is ready at `t` iff `O(1 + t)` is globally
  generated, iff `t ≥ −1`. It has bound `0` and no smaller bound: `O(−1)` is regular at `0` and
  not at `−1`, while its dual `O(1)` is regular at `−2`.
- *Readiness needs a globally generated `L` to be monotone.* On an elliptic curve over an
  algebraically closed field, with `L = O(P)` for a point `P`, the class of `O` is ready at 0. But
  `h⁰(O(P)) = 1` and its section vanishes at `P`, so `O(P)` is not globally generated and `O` is
  not ready at 1.

Locator: OAI26lib, Gerbes/ClassMeasures.lean (TC.Bound, TC.h, TC.euler), Gerbes/ClassFrame.lean
(TC.Ready, TC.Subframe, eventually_ready, Ready.subframe, Subframe.mul) and
CoherentSheaves/Bound.lean (ModSh.Regular, ModSh.HasBound).
Status: definitions.
*Needs:* 2.4; AlgebraicModuliForArithmeticGeometry §1.8.

### 2.7 The bridge to twisted modules

Sign conventions. A twisted module of *weight `i`* on a `μ_n`-banded gerbe is one on which every
automorphism `ζ ∈ μ_n(U)` of an object acts, through pull-back along `ζ`, as multiplication by
`ζ^i`. This is the convention of HeightsRationalPointsAndObstructions §2.6a read with LIE08, where
the inertial action is pull-back along automorphisms (Definition 2.2.1.6) and weight one is scalar
multiplication (Definition 3.1.1.1). The class of a gerbe in `H²` is that of
AlgebraicModuliForArithmeticGeometry §4.20, and étale cohomology is computed by the Godement
complex through the δ-functor isomorphism of SchemeAndStackFoundations §2.28.

Let `X` be noetherian, `n ≥ 1` invertible on `X`, and `g ∈ Gerb(X)` with `g^n = 1`. Then `g` is a
2-cocycle of the Godement complex of `μ_n`, with class `[g] ∈ H²(X, μ_n)`. Prove:

- (i) *The gerbe.* Consider the fibred category `𝒢_g` over the small étale site of `X` (and, by the
  same formulas, over all `X`-schemes). Its objects over `U` are the twisted lines `T` on `U` with
  `curv T = g|_U` and `T^n = 1`. Its morphisms `T → T′` are the units `u` of `C⁰(U)` with `u^n = 1`
  and `d₁(u)·T = T′·d₀(u)`. Then `𝒢_g` is a gerbe (AlgebraicModuliForArithmeticGeometry §4.1) banded
  by `μ_n` (AlgebraicModuliForArithmeticGeometry §4.2): the automorphisms of `T` are the `u` with
  `d₀u = d₁u`, which is `μ_n(U)`. It is also a gerbe for the fppf topology. Its class
  (AlgebraicModuliForArithmeticGeometry §4.20) is `[g]`. Every class of `H²(X, μ_n)` is the class of
  some `𝒢_g`, and the class of `𝒢_g` is 0 iff `g = curv T` for a twisted line `T` on `X` with
  `T^n = 1`.
- (ii) *The equivalence.* Fix `a ∈ ℤ`. Send a twisted bundle `A` of charge `g^a` to the module
  `Φ_a(A)` on `𝒢_g` whose value at an object `T` over `U` is `V((A ⊗ T^{−a})|_U)`, the vector bundle
  of the neutral bundle `A·T^{−a}` (§2.3). Pull-back along `u : T → T′` is multiplication by `u^a`,
  from the value at `T′` to the value at `T`. Then `Φ_a` is an equivalence from twisted bundles of
  charge `g^a`, with their morphisms, onto the twisted modules of weight `a mod n` on `𝒢_g` that are
  locally free of finite constant rank (HeightsRationalPointsAndObstructions §2.6a). It respects
  rank, tensor products (charges multiply, weights add), duals, pull-backs and the direct images of
  §2.5 (with HeightsRationalPointsAndObstructions §2.30). For `a = 0` it is the comparison of
  §2.3(i).
- (iii) *Brauer classes, for every `g`.* For every scheme `X` and every `g ∈ Gerb(X)`, `g` is a
  2-cocycle of the Godement complex of `𝔾_m`, with class `[g] ∈ H²(X, 𝔾_m)`. Then `g` is a
  curvature on `X` iff `[g] = 0`. For `X` integral with function field `K`, `g` has a generic line
  iff the image of `[g]` in `H²(Spec K, 𝔾_m)` vanishes. When `g^n = 1` with `n` invertible, this
  image is that of the class of `𝒢_g` under the change of band `μ_n → 𝔾_m` (the proof of LIE08
  Lemma 3.1.1.12). For every field `K`, `H²(Spec K, 𝔾_m) ≅ Br(K)`, by the comparison of étale and
  Galois cohomology of a field (SchemeAndStackFoundations §2.15) followed by Tau Ceti's
  `TauCeti.brauerCohomologyEquiv`.

Route.

- (i) Locally `g = curv L`, and `L^n` has curvature 1, so étale-locally `L^n = ∂w` for a unit `w`.
  Replacing `L` by `L·(∂v)^{−1}` with `v^n = w` gives an object (n-th roots exist, §2.1). Two
  objects differ by a twisted line of curvature 1 and `n`-th power 1, which is étale-locally `∂u`
  with `u^n` locally constant, and this gives a morphism. So the morphisms between two objects form
  a `μ_n`-torsor (SchemeAndStackFoundations §2.3). So `𝒢_g` is the gerbe of local primitives of the
  `μ_n`-cocycle `g`. Its class is `[g]`: compute both on a hypercovering by the Godement terms, as
  in the cocyclic description of LIE08 Remark 3.1.1.2, and compare with the derived class of
  AlgebraicModuliForArithmeticGeometry §4.20 through SchemeAndStackFoundations §2.28. The
  `μ_n`-cocycle classes modulo coboundaries are `H²(X, μ_n)` (SchemeAndStackFoundations §2.28),
  which gives the remaining clauses.
- (ii) If `u : T → T′`, then `T′ = T·∂u`, and for a section `s` of `A·T′^{−a}`, `u^a·s` is a section
  of `A·T^{−a}`; for `T′ = T` this is multiplication by `ζ^a`. The equivalence is proved for each
  `r ≥ 0` separately: the twisted bundles of charge `g^a` with index of size `r`, and the modules of
  weight `a` that are locally free of constant rank `r`, form stacks for the étale topology, since
  constant rank `r` is an étale-local condition. All ranks together form no stack when `X` is
  disconnected (Check below). Cochains glue, and a 1-cocycle of invertible matrices over `C⁰` is
  locally a coboundary (SchemeAndStackFoundations §2.28). Full faithfulness is §2.3(ii). For
  essential surjectivity: where `𝒢_g` has an object `T₀`, a module of weight `a` is determined by
  its value at `T₀`, a vector bundle `V(N)` of constant rank (§2.3(i)), and `A = N·T₀^a`.
- (iii) Units of the Godement complex compute `H^q(X, 𝔾_m)` (SchemeAndStackFoundations §2.28). By
  §2.2, `Gerb(X)` is the group of 2-cocycles and the curvatures are the coboundaries. Applied to
  `Spec O_{X,η} = Spec K`, this gives the generic-line clause. For a field `K` with separable
  closure `K^s`, the stalk comparison (SchemeAndStackFoundations §2.15, `etale_galois_comparison`)
  gives `H²(Spec K, 𝔾_m) ≅ H²_cont(G_K, K^{s×})`, the Galois module of `𝔾_m` being `K^{s×}`, and
  `TauCeti.brauerCohomologyEquiv` identifies `Br(K)`, Mathlib's `BrauerGroup K`, written additively,
  with the same group.

**Checks.**

- *Weight, not its negative.* Take `n = 3`, `a = 1` and an object `T` with automorphism `ζ`, a
  primitive cube root of unity. Then `ζ` acts on `Φ_1(A)(T)` as multiplication by `ζ`. The opposite
  convention, acting through `ζ^{−1} = ζ²`, would give weight `2 mod 3`.
- *Class sign.* On `ℙ¹` over an algebraically closed field with `n > 1` invertible, let `S` be an
  `n`-th root of the twisted line `L_{O(1)}` of `O(1)` (§2.2), whose vector bundle is `O(1)`, and
  `g = curv S`. Sending `T` to `S·T^{−1}` identifies `𝒢_g` with the gerbe of
  `n`-th roots of `O(1)` with its band inverted. AlgebraicModuliForArithmeticGeometry §4.20 gives
  the root gerbe the class `1 mod n`, so `𝒢_g` has class `−1 mod n`. The Kummer boundary of
  `[O(1)]` is `[∂S] = [g^{−1}]`, so `[g] = −1 mod n` as well. Keeping the band uninverted would
  give `+1` and contradict (i).
- `g = 1` gives the neutral gerbe `Bμ_n`. Its weight-`a` modules are the vector bundles on which
  `μ_n` acts through `ζ^a`, and twisted bundles of charge 1 are vector bundles, as (ii) says.
- *Constant rank.* On `X = Spec k ⊔ Spec k` with `n = 1` and `g = 1`, the module of rank 1 on one
  copy and rank 2 on the other is locally free of weight 0. A twisted bundle of index `I` has rank
  `#I` on both copies, so none represents it, while every module of ranks `(r, r)` is represented.
  The two restrictions of that module are descent data on the cover by the two copies with no
  object of constant rank, which is why the route works rank by rank. No connectedness of `X` is
  needed.
- *The field comparison.* For `K = ℝ`, `H²(Spec ℝ, 𝔾_m) ≅ H²(ℤ/2, ℂ^×) = ℝ^×/N(ℂ^×) = {±1}`, and
  `Br(ℝ)` has two classes: the quaternion algebra goes to `−1` and the split algebra to `+1`. So on
  `X = Spec ℝ` an element `g ∈ Gerb(X)` whose class is that of the quaternions has no generic line,
  although `H¹(Spec ℝ, 𝔾_m) = 0`.

Locator: OAI26lib, Gerbes/AbsClass.lean (Gerb.HasClass, exists_hasClass, HasClass.br_zero_iff,
zero_iff), for the case of a scheme carrying a primitive `n`-th root of unity; LIE08 Definitions
2.2.1.6 and 3.1.1.1, Remark 3.1.1.2 and Lemma 3.1.1.12, and for the direct images of (ii) the
proofs of Lemma 3.1.3.5 and Proposition 4.1.1.1.
Status: outline. OAI26lib has no counterpart of the gerbe `𝒢_g` or of (ii). On a scheme carrying a
primitive `n`-th root of unity, the AbsClass declarations prove, for OAI26lib's own relation between
cochains `g` with `g^n = 1` and classes in `H²(X, ℤ/n)`, the assertions of (i) on classes
(exists_class, exists_hasClass, HasClass.zero_iff) and the criterion of (iii) for such `g`
(HasClass.br_zero_iff); that this relation gives the class of `𝒢_g` is part of (i).
*Needs:* 2.3; 2.5; AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20;
HeightsRationalPointsAndObstructions §§2.6a and 2.30; SchemeAndStackFoundations §§2.3, 2.15 and
2.28; Tau Ceti `TauCeti.brauerCohomologyEquiv`.

### 2.8 Lifting of roots, and levels

*Lifting.* Let `f : X → Y` be integral and universally injective (for instance a closed
immersion), and `n ≥ 1` invertible on `Y`. Prove:

- (L1) For `i = 0, 1, 2`, `a` a unit of `C^i(Y)` and `b` a unit of `C^i(X)` with `b^n = f^*a`, some
  unit `c` of `C^i(Y)` has `c^n = a` and `f^*c = b`. In particular, a twisted line `T` on `X` with
  `T^n = f^*L`, for a twisted line `L` on `Y`, is `f^*S` for a twisted line `S` on `Y` with
  `S^n = L`.
- (L2) Let `f` also be surjective (a universal homeomorphism; for instance `D ⊆ D_m`).
  - Twisted lines `T`, `T′` on `Y` with `T^n = T′^n` and `f^*T = f^*T′` are equal. So are
    `g, g′ ∈ Gerb(Y)` with `g^n = g′^n` and `f^*g = f^*g′`. Hence `g^n = 1` and `f^*g = 1` force
    `g = 1`, and likewise for twisted lines.
  - For `g ∈ Gerb(Y)` and `h ∈ Gerb(X)` with `h^n = f^*g`, some `γ ∈ Gerb(Y)` has `γ^n = g` and
    `f^*γ = h`.
  - Let `g ∈ Gerb(Y)`, `L` a twisted line on `Y` with `curv L = g^n`, and `T` a twisted line on `X`
    with `curv T = f^*g` and `T^n = f^*L`. Then some `S` on `Y` has `curv S = g`, `S^n = L` and
    `f^*S = T`.

*Levels.* On a board, a *level* `L = (N, g, c)` consists of:

- `N ≥ 1` with `N ≠ 0` in `k`;
- `g ∈ Gerb(X)` with `g^N = 1` and `g|_D = 1`;
- a twisted line `c` on `X` with `c^N = 1`, `c|_D = 1` and `curv c = g^q/Q^*g`.

Read through the bridge of §2.7, which no statement of this section uses, this is a `μ_N`-gerbe
trivialised along `D`, together with an isomorphism from
`Q^*𝒢_g` to `𝒢_g` (band changed by the `q`-th power), trivial along `D`. This is the form taken
here of the manuscript's lift of Frobenius to the pointed gerbe (OAI26TCD Section 3.5.1, p. 22).

- `L` is *bad at `x ∈ ℤ`* if `g^x` has no generic line.
- An endomorphism `f` *transports* `L` to `L′` if `f^*g′ = g` and `f^*c′ = c`.
- A class `E` *has weight `z`* for `L` if it has charge `g^z`.
- `E` is *calm* if `E|_{D_n}` is neutral for every `n ≥ 1`.
- A calm `E` has *shore bound `b`* if `E|_D` has bound `b` for `H|_D`.
- `h^i_n(E)` and `χ_n(E)` are `h^i` and `χ` of `E|_{D_n}` over `k`.

Prove:

- (i) `g|_{D_m} = 1` and `c|_{D_m} = 1` for every `m`, so classes of a weight are calm;
- (ii) a tilt synchronised with `Q` transports every level `L` to some level `L′`; moreover `L′` can
  be taken with the same `N`, since the route below lifts roots of order `N`;
- (iii) if `f` is dominant and transports `L` to `L′`, then `L′` is bad wherever `L` is.

Route ((EB) used).

- At every geometric point `x` of `X`, `μ_n(O^sh_{Y,f(x)}) → μ_n(O^sh_{X,x})` is bijective, both
  rings being strictly henselian with `n` invertible. For `f` integral and universally injective,
  every geometric point of `Y` over `f(X)` has exactly one lift with the same field
  (SchemeAndStackFoundations §2.27), and (EB) carries this to the cochain rings. Every unit of
  `C^i(Y)` has an `n`-th root (§2.1), so roots lift in each degree after correcting by a root of
  unity lifted from `X`.
- For `f` surjective, `q ↦ f ∘ q` is a bijection `P(X) → P(Y)` (SchemeAndStackFoundations §2.27),
  and pull-back is injective on `μ_n`-valued cochains, which gives the uniqueness clauses. A lifted
  root of `g` has a `μ_n`-valued cocycle defect that dies on `X`, so it is trivial, and the lift
  lies in `Gerb(Y)`. The curvature clause combines the lift of a root of `L` with uniqueness for
  `g`.
- (i) is (L2) along `D → D_m`.
- (ii) Lift `g` and `c` along the tilt `T`, a universal homeomorphism, by (L2) with `n = N`: the
  second clause, for the target charge 1, gives `g′` with `g′^N = 1` and `T^*g′ = g`; the third,
  since `T^*(g′^q/Q^*g′) = g^q/Q^*g` by `T ∘ Q = Q ∘ T`, gives `c′` with `c′^N = 1`,
  `curv c′ = g′^q/Q^*g′` and `T^*c′ = c`. Then `g′|_D = 1` and `c′|_D = 1` by uniqueness along the
  map `D → D` induced by `T`, which is again integral, universally injective and surjective.
- (iii) A generic line of `g′^x` pulls back to one of `g^x`.

**Checks.**

- On a board with `N = 1`, the only level is `(1, 1, 1)`, and it is bad at no `x`, since
  `1^x = 1 = curv 1`.
- For `f` the inclusion `D → D_2` and `n = 2` in characteristic `≠ 2`, the unit `1 + ε` with
  `ε²= 0` on `D_2` has the square root `1 + ε/2`, and a root of unity on `D` lifts uniquely, as
  (L1) and (L2) say.

Locator: OAI26lib, Gerbes/LiftRoot.lean (Hom.lift_mu, r0_lift_root, r1_lift_root, r2_lift_root,
tlMap_root_inj, gerbMap_root_inj, lift_curv), Gerbes/LiftGerb.lean, UniformRankGap/Level.lean
(Level, Level.Bad), UniformRankGap/LevelPush.lean (Transport, Transport.bad, exists_transport,
g_thick, c_thick) and UniformRankGap/Approx.lean (Level.Weight). The manuscript's form is OAI26TCD
Definitions 3.2–3.4 (p. 19) and Section 3.5.1 (p. 22).
Status: T2; proved in OAI26lib, in its presentation and with the facts of Convention (iii) as a
class hypothesis, at the declarations named. For (ii) OAI26lib states the existence of `L′`; its
proof keeps `N`.
*Needs:* 2.2; 2.3; 2.4; 2.6; 1.3; SchemeAndStackFoundations §2.27; EtaleCohomologyFoundations
§F.0.4.

### 2.9 Warps, looms and batches

A *warp of scale `q`* on a finite set `J` marks each position as plain or twisted, with at least
one plain position. Put `scale(j) = q` at twisted positions and `1` at plain ones. Its *weight* is
`Σ_j scale(j)`. A function `a : J → ℤ` is *balanced* if `Σ_j scale(j)·a(j) = 0`. The *pair warp*
has `J = {0, 1}`, both plain (weight 2). The *full warp* has `J = Pos q` with only `0` twisted
(weight `2q`).

For a level `L`, the *loom* of `a` and classes `(E_j)` is

    ∏_{j plain} E_j · ∏_{j twisted} (Q^*E_j · c^{a(j)}).

A *batch at `L` with bound `b`* for classes `(E_i)_{i ∈ α}` and weights `(a_i)` requires:

- each `E_i` has weight `a_i` and shore bound `b`;
- for every warp of weight at most `2q` on a finite `J` and every `s : J → α` with `a ∘ s`
  balanced, the loom of `(a ∘ s, E ∘ s)` has bound `b` on `X` for `H`.

Prove that if `E_j` has weight `a(j)` for all `j` and `a` is balanced, the loom is neutral.

Route. `Q^*E_j·c^{a(j)}` has charge `(Q^*g)^{a(j)}·(g^q/Q^*g)^{a(j)} = g^{q·a(j)}`, so the loom has
charge `g^{Σ_j scale(j)·a(j)} = 1`.

**Checks.**

- On the full warp with `q = 2` and `a = (2, −1, −1)` (position 0 twisted), the sum is
  `2·2 − 1 − 1 = 2 ≠ 0`, so `a` is not balanced. `a = (1, −1, −1)` is balanced, and its loom has
  charge `g^{2 − 1 − 1} = 1`. Omitting the factor `c^{a(j)}` leaves the charge `(Q^*g)·g^{−2}`,
  which is not 1 in general.

Locator: OAI26lib, ThickenedCross/Warp.lean (Surf.Warp, Warp.scale, Warp.weight),
ThickenedCross/Warps.lean (Warp.pair, Warp.full) and UniformRankGap/Approx.lean (loom,
neutral_loom, Batch).
Status: definitions; the statement on balanced looms is T1 (OAI26lib, neutral_loom).
*Needs:* 2.8.

### 2.10 Change of point system

The cochain rings of §2.1 use all geometric points with algebraically closed fields, which makes
them strictly functorial. Let `P′` be a set of morphisms `Spec Ω → X`, with `Ω` separably closed,
meeting every point of `X`, for instance the geometric points over separable closures of the residue
fields given by Tau Ceti's `TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`. Such a `P′`
need not lie in `P(X)`. Let `C^i_{P′}(X)` and `C^i_{P(X) ∪ P′}(X)` be the rings built from `P′` and
from `P(X) ∪ P′` as in SchemeAndStackFoundations §2.28. Prove that each of the two projections
`C^i_{P(X) ∪ P′}(X) → C^i(X)` and `C^i_{P(X) ∪ P′}(X) → C^i_{P′}(X)`:

- commute with the cofaces;
- send the group `Gerb(X)` formed in the source onto the one formed in the target, inducing a
  bijection on curvature classes, all identified with `H²(X, 𝔾_m)` (§2.7(iii));
- induce, for each charge, an equivalence between the categories of twisted bundles, compatible
  with tensor products, duals, sections and vector bundles of neutral bundles, and with the
  classes of the gerbes of §2.7.

Route. Each projection of Godement functors is a morphism of the monads of
SchemeAndStackFoundations §2.28, so it commutes with the cosimplicial structure and induces the
identity on cohomology (SchemeAndStackFoundations §2.28). On neutral bundles both sides present
vector bundles fully faithfully (§2.3). Charged bundles are locally neutral after a twist by a local
twisted line.

**Checks.**

- For `X = Spec k`, `k` a field, and `P′` the single point `Spec k^sep → Spec k`, `C⁰_{P′}` is
  `k^sep`, and the twisted bundles of charge `g` for `P′` are the Galois-twisted forms classified by
  `H²(k, 𝔾_m) ≅ Br(k)` (§2.7(iii)), the same as for `P(X)`.

Locator: OAI26lib, Gerbes/Rings.lean (the large rings over all geometric points).
Status: outline, written here; OAI26lib uses the large rings only.
*Needs:* 2.3; 2.7; SchemeAndStackFoundations §2.28; Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint`.

### Examples

- On a separably closed field every `g ∈ Gerb` is a curvature, and twisted bundles of every charge
  are isomorphic to neutral ones twisted by a twisted line.
- For a smooth projective surface over a finite field and `g` a unit 2-cocycle of order `n` prime
  to `p`, the gerbe `𝒢_g` represents the class of `g` in `H²(X, μ_n)`. Its image in `Br(K(X))`
  vanishes exactly when `g` has a generic line.

### Dependencies

§2.1 needs SchemeAndStackFoundations §2.28; §2.2 needs §2.1 and SchemeAndStackFoundations §2.28;
§2.3 needs §2.2 and SchemeAndStackFoundations §2.28; §2.4 needs §2.3; §2.5 needs §2.4 and
SchemeAndStackFoundations §§0.33 and 2.27; §2.6 needs §2.4 and
AlgebraicModuliForArithmeticGeometry §1.8; §2.7 needs §§2.3 and 2.5,
AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20, HeightsRationalPointsAndObstructions §§2.6a
and 2.30, SchemeAndStackFoundations §§2.3, 2.15 and 2.28 and Tau Ceti
`TauCeti.brauerCohomologyEquiv`; §2.8 needs §§2.2–2.4, 2.6 and 1.3, SchemeAndStackFoundations §2.27
and EtaleCohomologyFoundations §F.0.4; §2.9 needs §2.8; §2.10 needs §§2.3 and 2.7 and
SchemeAndStackFoundations §2.28.

## Layer 3: Bounds, trades and motions

Bounds of classes are moved along pushes by tilts with costs that do not depend on the classes.
Trades compare a pushed and restricted class with a restricted one. Motions are the products of
pushed classes whose bounds compress.

### 3.1 Regularity, applied

Let `X` be proper over a noetherian ring with `L` polarised. The rules of
AlgebraicModuliForArithmeticGeometry §1.8 give, for classes:

- (i) every neutral class has a bound;
- (ii) for all large `c`, a product `∏_{i ∈ α} A_i` over a nonempty finite `α` of classes of bound
  `b` has bound `#α·(b + c)`;
- (iii) for `f : X → Y` finite, flat and of constant rank, `K` polarised on `Y` and `f^*K ≅ L^r`
  with `r > 0`, some `c ≥ 0` has: a class `A` of bound `b` with `b ≤ r·d` has `f_*A` of bound
  `d + c` for `K`;
- (iv) for a finite flat endomorphism `Q` with `Q^*L ≅ L^q`, `q ≥ 2`, one `C` serves all `n`: a
  vector bundle of bound `b` with `b ≤ q^n·d` has direct image under `Q^n` of bound `d + C`;
- (v) for a surjective closed immersion `i : Z → X` some `c ≥ 0` has: `A` neutral with `i^*A` of
  bound `b` for `i^*L` has bound `b + c`;
- (vi) for all large `c`, a class of bound `b` is ready at every `t ≥ b + c`;
- (vii) for `K` polarised on `Y`, some `C ≥ 0` has: for every `g : Y → X` and `q > 0` with
  `g^*L ≅ K^q`, a vector bundle of bound `b` pulls back to one of bound `q(b + C)`.

On a board they apply to `(X, H)` and to every `(D_m, H|_{D_m})`.

Route. Each case is the rule of AlgebraicModuliForArithmeticGeometry §1.8 with the stated data. (ii)
is induction over `α` with the tensor rule, `#α·b + (#α − 1)·C ≤ #α·(b + c)` for `c ≥ C ≥ 0`. (iii)
uses the push rule on the vector bundle of `A`, which is that of `f_*A` (§2.5).

**Checks.**

- (ii) with `α` empty would be the unit class, whose bound is that of `O_X` and is not `0·(b + c)`
  in general; this is why `α` is nonempty.

Locator: OAI26lib, Gerbes/ClassBound.lean (Neutral.eventually_bound, eventually_prod_bound,
bound_nil). The manuscript's size rules are OAI26TCD Definition 4.1
(p. 22) and Lemma 4.2 (p. 23).
Status: applied from AlgebraicModuliForArithmeticGeometry §1.8.
*Needs:* 2.5; 2.6; AlgebraicModuliForArithmeticGeometry §1.8.

### 3.2 Trades

Let `π : X → Spec k`, `L` a line bundle, `c ∈ ℤ`, `g ∈ Gerb(X)` and `A`, `B`, `Δ` classes. Then `B`
is a *trade of `A` at cost `c` with bonus `Δ`* if:

- `A` and `B` have charge `g` and `Δ` is neutral;
- for every class `U` of charge `g^{−1}`, `χ(U·B) = χ(U·A·Δ)`;
- for every such `U` and every `b`, `U·A` of bound `b` gives `U·B` of bound `b + c`.

Trades multiply: costs add and bonuses multiply.

Prove the *radicial trade*. Let `f : X → Y` be finite, flat, of constant rank and universally
injective, with `Y` nonempty. Let `S` be nonempty, with `π : S → Spec k` proper and `L` polarised
on `S`, and let `i : S → X`, `q : S → Y` with `f ∘ i = q`. Then for all large `c`: for every class
`A` on `X` and `g ∈ Gerb(Y)` with `A` of charge `f^*g`, `q^*f_*A` is a trade of `i^*A`, for the
gerbe `q^*g`, at cost `c` with bonus `q^*f_*1`.

Route ((EB) used). `P = S ×_Y X` is finite, flat and universally injective over `S`, and `i` gives a
section `j : S → P`. This section is a surjective closed immersion with nilpotent ideal `I`
(SchemeAndStackFoundations §0.34). `q^*f_*A` is the direct image from `P` of the pull-back `A_P`
(§2.5, base change). For `U` of charge `(q^*g)^{−1}`, let `N₁ = f′^*U·A_P` and `N₂ = f′^*(U·i^*A)`,
two neutral classes on `P`. By the projection formula, `χ(U·q^*f_*A) = χ_P(N₁)` and
`χ(U·i^*A·f′_*O_P) = χ_P(N₂)`. By SchemeAndStackFoundations §2.29, `χ_P` of a vector bundle `N` is
`Σ_k χ_S(j^*N ⊗ I^k/I^{k+1})`, which depends only on `j^*N`, and `j^*N₁ = j^*N₂ = U·i^*A`, since
`f′ ∘ j` is the identity and `j` followed by the projection `P → X` is `i`. For bounds, a bound `b`
of `U·i^*A` passes to `N₁` by the thickening rule (§3.1(v)), and then to its direct image by the
push rule (§3.1(iii), with `r = 1`).

**Checks.**

- For `f` the identity, `q = i`, `f_*1 = 1`, and `q^*f_*A = i^*A` is a trade of `i^*A` at cost 0
  with bonus 1.
- For `f` the Frobenius of `𝔸¹` over a perfect field and `S` a point, `P = Spec k[t]/(t^p)` and
  the bonus is `f′_*O_P`, of rank `p`: the trade multiplies `χ` by `p`, as the graded pieces
  `I^k/I^{k+1}`, `0 ≤ k < p`, each contribute once.

Locator: OAI26lib, Gerbes/ClassTrade.lean (TC.Trade, Trade.mul, Trade.prod) and
Gerbes/ClassSlab.lean. The manuscript's proof of OAI26TCD Lemma 5.3 (p. 26) uses the same
diagonal filtration.
Status: definitions, and the radicial trade T2, proved in OAI26lib (trade_radicial), in its
presentation and with the facts of Convention (iii) as a class hypothesis.
*Needs:* 2.5; 3.1; SchemeAndStackFoundations §§0.34 and 2.29.

### 3.3 Motions

Fix a board, a warp `G` on `J` with a chosen plain position `j₀` (the *spindle*), and an
endomorphism `f` of `X` that is finite, flat and of constant rank. Let `τ_j = Q` at twisted
positions and `id` at plain ones. The *residual* of classes `(E_j)` is `∏_{j ≠ j₀} τ_j^*E_j`, and
`bonus(G, f) = f^*(residual of (f_*1)_j)`.

A *motion of `G` along `f` from `A` to `D`* is given by `g_j ∈ Gerb(X)`, classes `E_j` of charge
`f^*g_j`, and a class `H₀` of charge `f^*(∏_{j≠j₀} τ_j^*g_j)^{−1}`, such that
`A = H₀·residual(E)` and `D = f_*H₀·residual(f_*E)`.

A tilt `T` of scale `r` *compresses with cost `c`* if, for every warp `G` on `J`, every motion
`A` to `D` of `G` along `T` and every `b`, `A` of bound `r·b` gives `D` of bound `b + #J·c` (for
`H`). On a panel, `T` *compresses at the shore with cost `c`* if every class of shore bound `r·b`
has direct image of shore bound `b + c`.

Prove:

- (i) if `T` is synchronised and over `k`, every motion `A` to `D` along `T` has
  `χ(D) = χ(A·bonus(G, T))`;
- (ii) if `T` is synchronised and `r ≥ 2`, then for all large `c` every iterate `T^n` compresses
  with cost `c`;
- (iii) on a panel, if `r ≥ 2`, then for all large `c` every iterate compresses at the shore with
  cost `c`;
- (iv) if `f` is finite, flat, of constant rank and transports a level `L` to `L′`, the classes
  `E_j` have weights `a(j)` for `L`, and `a` is balanced for `G`, then the loom of `(a, E)` at `L`
  and the loom of `(a, f_*E)` at `L′` are the two ends of a motion of `G` along `f`, without any
  commutation of `f` with `Q`;
- (v) for a motion `A` to `D` of `G` along a tilt `T` of scale `r`:
  - `rank D = r^{2·#J}·rank A`;
  - `A·H^{r·t}` to `D·H^t` is a motion for every `t ∈ ℤ`;
  - for every neutral `A` there is the motion from `A` to `T_*(A·bonus(G, T))`.

Route ((EB) used).

- *Trades along `T`.* For all large `c` and every motion `A` to `D` along `T`, there is a neutral
  `M` with `T_*M = D`, `χ(M) = χ(A·bonus)`, and `A` of bound `b` giving `M` of bound
  `b + (#J − 1)c`. Trade each non-spindle factor `τ_j^*E_j` for `(τ_j ∘ T)^*T_*E_j` by §3.2, with
  `f = T`, `i = τ_j` and `q = T ∘ τ_j = τ_j ∘ T`. Multiply the trades, and absorb the result at the
  spindle by the projection formula.
- (i) follows because `T` over `k` keeps `χ` (§2.5).
- (ii) One step of §3.1(iii) for `T` gives a cost `x`. A motion along `T^{n+1}` splits into one
  along `T^n` and one along `T`. The excess `e` over `b` after each step becomes at most
  `x + ⌈e/r⌉`, and for `r ≥ 2` this map sends `[0, 2x + 2]` into itself, so the accumulated cost
  stays at most `2x + 2`.
- (iii) is the same on `D`: a shore bound passes to `D_r` with a fixed shift (§3.1(v)), followed by
  the push along `T_1 : D_r → D`.
- (iv) Take `g_j = g′^{a(j)}` and the `E_j` themselves, with the factors `c^{a(j)}` going to the
  spindle. The charge condition holds because `f^*Q^*g′ = f^*(g′^q·curv(c′)^{−1}) = Q^*g`, by the
  level relations for `L′` and `L` and `f^*c′ = c`. The projection formula gives the two ends.
- (v) The rank comes from §2.5, the twist from the projection formula and `T^*H ≅ H^r`, and the
  last motion takes all `g_j = 1` and `E_j = 1`.

**Checks.**

- For `f` the identity, a motion has `A = D`. A motion along a tilt of scale `r` on a warp with
  `#J = 2` multiplies the rank by `r⁴`.

Locator: OAI26lib, UniformRankGap/Motion.lean (residual, Motion, bonus, Compress),
UniformRankGap/MotionBasic.lean (Sync.balance, rank_residual, neutral_bonus, motion_anchored),
UniformRankGap/MotionCompression.lean, UniformRankGap/ShoreCompress.lean and
UniformRankGap/Approx.lean (Transport.motion).
Status: definitions, and (i)–(v) T2, proved in OAI26lib, in its presentation and with the facts of
Convention (iii) as a class hypothesis, at the declarations named, with Motion.euler for (i),
eventually_compress for (ii) and eventually_compress_shore for (iii).
*Needs:* 1.3; 2.8; 2.9; 3.1; 3.2.

### Examples

- On a board with `Q` the `q`-power Frobenius, iterates `Q^n` compress with one cost, by §3.3(ii),
  so the bound of a pushed product drops by the factor `q^n` up to an additive constant.

### Dependencies

§3.1 needs §§2.5 and 2.6 and AlgebraicModuliForArithmeticGeometry §1.8; §3.2 needs §§2.5 and 3.1 and
SchemeAndStackFoundations §§0.34 and 2.29; §3.3 needs §§1.3, 2.8, 2.9, 3.1 and 3.2.

## Layer 4: Regular alphabets

A finite alphabet of twisted bundles, pushed by a high Frobenius, gives rows of letters on the
thickenings that are restrictions of the members of a batch: classes on the surface with a common
bound on the curve, whose balanced looms, which are neutral, have the same bound on the surface.

### 4.1 The regularisation condition

Let a board over `k` of prime characteristic `p` be given, with `n ∈ ℕ` and `β ∈ ℤ`. The board
*regularises at `n` with bound `β`* if the following holds for every level `L`, every finite set
`I`, and every family `(G_z)_{z ∈ ℤ}` of twisted bundles of index `I` on `X` with finitely many
distinct values and `G_z` of charge `g^z`.

For all large `e`, consider any `h ≥ 1`, any finite set `M`, and any family `(E_z)` of neutral
twisted bundles of index `M` on `D_h` whose vector bundles are the direct images of those of
`G_z|_{D_{hp^e}}` along the absolute `p^e`-Frobenius `D_{hp^e} → D_h`
(SchemeAndStackFoundations §0.35). Then for every finite `J` with `n²` elements there are:

- a level `L′`, bad wherever `L` is;
- classes `F_f` on `X` for `f : J → ℤ`, forming a batch at `L′` with bound `β` and weights
  `Σ_j f(j)`;

such that the row `⊗_{j ∈ J} E_{f(j)}` has class `F_f|_{D_h}` for every `f`.

**Checks.**

- The vector bundles `E_z` exist only when `G_z|_{D_{hp^e}}` is neutral, which holds because `G_z`
  has a weight for `L` and is therefore calm (§2.8(i)).

Locator: OAI26lib, UniformRankGap/Approx.lean (Approx) and UniformRankGap/Master.lean.
Status: definition.
*Needs:* 1.3; 2.8; 2.9; SchemeAndStackFoundations §0.35.

### 4.2 Regular alphabets

Prove: for a board over a perfect field of prime characteristic and every `c ∈ ℤ`, the board
regularises at `n` with bound `n³ − c` for all large `n`.

Route ((EB) used).

- The absolute `p`-Frobenius is a tilt (§1.4(i)), synchronised with `Q`, whose powers are the
  absolute `p^e`-Frobenii. One cost `x` serves compression (§3.3(ii)), shore compression (§3.3(iii))
  and products at the shore, for all its powers.
- Fix `L`, `G` and `n`. The looms of at most `2q·n²` letters from the finitely many values of `G`
  and of `Q^*G`, times powers of `c` (which is torsion), form a finite set. The balanced ones are
  neutral (§2.9), so they have a common bound `r` (§3.1(i)); an unbalanced loom need not be
  neutral and then has no bound. The letters have weights, so they are calm (§2.8(i)) and their
  restrictions to `D` have a common bound (§3.1(i) on `D`); take `r` at least this bound too.
- Take `p^e ≥ r` and transport `L` along the Frobenius (§2.8(ii)). Every balanced loom of the pushed
  letters is the far end of a motion of one of these balanced looms (§3.3(iv)), so it has bound at
  most `1 + 2q·n²·x`, which is `≤ n³ − c` for `n` large.
- A row is a product of `n²` pushed letters, of weight the sum of their weights, and is not balanced
  in general. By base change in the cartesian Frobenius square of
  SchemeAndStackFoundations §0.35(b), the class of a row on `D_h` is the restriction of the product
  of the pushed classes. These products are the members of the batch: each has a weight and a shore
  bound, and only their balanced looms are bounded on `X`.

**Checks.**

- The order of the quantifiers is the content: `n₀` depends on `c` and the board only, while the
  alphabet may have arbitrarily large bounds. Without the push, the looms of an alphabet of bound
  `b` have bound about `2q·n²·(b + c′)` (§3.1(ii)), which no single `n₀` controls for all `b`. After
  the push the bound is `1 + 2q·n²·x` with `x` fixed. For `q = 2`, `x = 3` and `c = 0`, the
  inequality `1 + 12n² ≤ n³` fails at `n = 12` (`1729 > 1728`) and holds from `n = 13` on
  (`2029 ≤ 2197`).

Locator: OAI26lib, UniformRankGap/Approx.lean (finite_pool, Approx) and UniformRankGap/Master.lean;
HermitianEndpoint/Frob.lean (frobD). The manuscript's counterpart is OAI26TCD Lemma 5.3 (p. 26),
which rests on its Lemmas 4.2–4.4 (pp. 23–24).
Status: T2; proved in OAI26lib, in its presentation and with the facts of Convention (iii) as a
class hypothesis, by eventually_approx (UniformRankGap/Approx.lean).
*Needs:* 4.1; 1.4; 2.8; 3.1; 3.3; SchemeAndStackFoundations §0.35.

### Examples

- On `ℙ²` over `𝔽̄_p` with the conic flag of §1, a level of order `N` prime to `p` and an alphabet
  of two letters of weights `±1` give rows of `n²` letters whose classes are restrictions of the
  members of a batch with bound `n³ − c`. A row with `a` letters of weight `1` has weight
  `2a − n²`; its member has shore bound `n³ − c`, and on `X` the bound applies to the balanced
  looms of the members.

### Dependencies

§4.1 needs §§1.3, 2.8 and 2.9 and SchemeAndStackFoundations §0.35; §4.2 needs §§4.1, 1.4, 2.8, 3.1
and 3.3 and SchemeAndStackFoundations §0.35.

## Layer 5: Opposite charges: the rank-one threshold and the barrier

Two twisted bundles of opposite charges whose product, which is neutral, is bounded on the
surface force the charge to be a curvature at the generic point, as soon as the restriction of
that product to a high thickening of the curve is the product of two neutral bundles with bounded
restrictions to the curve and nonzero sections.

### 5.1 The rank-one threshold

Let `X` be integral, `L` a line bundle, `s` a section of `L` with `D = {s = 0}` and
`dD = {s^d = 0}`, and `C ∈ ℤ`. Then `s` *has threshold `C`* if the following holds for all `d ≥ 1`
and `b` with `2b + C ≤ d`, all finite `I`, `J`, and all `g ∈ Gerb(X)`. Let `A` (index `I`, charge
`g`) and `B` (index `J`, charge `g^{−1}`) be twisted bundles on `X`, and `E` (index `I`) and `F`
(index `J`) neutral twisted bundles on `dD`, with `E ⊗ F` equal, as a matrix over `C¹(dD)`, to the
restriction of `A ⊗ B` to `dD`. Suppose:

- `A ⊗ B` has bound `b` for `L`;
- `E|_D` and `F|_D` have bound `b` for `L|_D`;
- `E` and `F` both have a nonzero section on `dD`.

Then `g` has a generic line.

Prove the *rank-one threshold*. Suppose:

- `X` is integral and proper over a field, Cohen–Macaulay of pure dimension `e ≥ 2`;
- `L` is ample;
- `s` is a section of `L` that is a nonzerodivisor in every local ring;
- `D` is integral and Cohen–Macaulay of pure dimension `e′ ≥ 1`.

Then `s` has a threshold `C ≥ 0`.

Route.

- Take `C = 2c_D + 2c_X + c_⊗`, with `c_D` and `c_X` constants of negative vanishing
  (AlgebraicModuliForArithmeticGeometry §1.9) on `D` and on `X`, and `c_⊗` that of the tensor rule
  (AlgebraicModuliForArithmeticGeometry §1.8(c)).
- On `D`, the bounds give negative vanishing on the layers `L^{−j}|_D` of `dD` beyond `d/2`
  (SchemeAndStackFoundations §2.29). So the leading terms of nonzero sections of `E` and of `F` have
  orders adding to less than `d`, and the tensor `σ` of the two sections is nonzero on `dD`.
- `σ` is a section of `P = A ⊗ B`, a neutral bundle, on `dD`. Since `H¹(X, P(−dD)) = 0`
  (AlgebraicModuliForArithmeticGeometry §1.9, `1 < e`), `σ` extends to `X`. Since
  `H⁰(X, (P ⊗ P)(−dD)) = 0`, with `P ⊗ P` bounded by the tensor rule, the `2 × 2` minors of the
  extension vanish on `X`, because they vanish on `dD`.
- At the generic point, a nonzero matrix of rank one over a local ring with a unit entry is a
  column times a row (a matrix over a field has rank at most one iff its `2 × 2` minors vanish:
  Tau Ceti `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` with `p = 1`). The column is a twisted
  line of charge `g` there, which is a generic line.

**Checks.**

- Over a local ring, the matrix `((a, b), (c, d))` with `ad = bc` and `a` a unit is the column
  `(1, c/a)` times the row `(a, b)`. The column has the unit entry 1, which is what makes it a
  twisted line.
- The hypothesis `e ≥ 2` is used through `H¹(X, P(−dD)) = 0`. On a curve (`e = 1`), `H¹(O(−dD))`
  grows with `d`, and extension of sections fails.
- For `g = 1` the conclusion holds trivially (`1 = curv 1`).

Locator: OAI26lib, BrauerRestriction/RankOne.lean (Slab.Threshold, Slab.RankOne) and
BrauerRestriction/RankOneProof.lean. The manuscript's counterpart is OAI26TCD Lemma 5.5 (p. 28),
whose obstruction is the order of a Brauer class.
Status: T2; proved in OAI26lib, in its presentation, by the instance of the class Slab.RankOne in
BrauerRestriction/RankOneProof.lean.
*Needs:* 2.2; 2.3; 2.6; AlgebraicModuliForArithmeticGeometry §§1.8 and 1.9;
SchemeAndStackFoundations §2.29; Mathlib `Matrix.rank`; Tau Ceti
`Matrix.rank_le_iff_forall_det_submatrix_eq_zero`.

### 5.2 The barrier

On a board, a class `A` *has no sections from `n`* if `h⁰_m(A) = 0` for all `m ≥ n`. The *barrier
holds at `(b, n)`* if the following holds for every `g ∈ Gerb(X)` without generic line. Let `A` be
a class of charge `g` and `A′` one of charge `g^{−1}`, both with shore bound `b`, such that `A·A′`
has bound `b` on `X`. Then `A` or `A′` has no sections from `n`.

Prove: for every `b`, the barrier holds at `(b, n)` for all large `n`.

Route. The board satisfies §5.1 with `L = H`, `s = x` (`H_x = H`): `X` is smooth of dimension 2 and
`D` integral of dimension 1, both Cohen–Macaulay of pure dimension. Let `C` be a threshold, `c` a
constant of negative vanishing on `D`, and `n ≥ max(1, 2b + C, b + c)`.

- If `h⁰_n(A) = 0`, then `h⁰_m(A) = 0` for every `m ≥ n`. The kernel of restriction from `D_m` to
  `D_n` is filtered by the `A|_D ⊗ H^{−j}`, `n ≤ j < m` (SchemeAndStackFoundations §2.29), which
  have no sections as `j ≥ b + c`. Likewise for `A′`.
- Otherwise `A|_{D_n}` and `A′|_{D_n}` are neutral (calm), of bound `b` on `D`, with nonzero
  sections, and the tensor of representatives restricts to their tensor on `D_n`. Then §5.1 with
  `d = n` gives a generic line of `g`, against the hypothesis.

**Checks.**

- The hypothesis "without generic line" cannot be dropped: for `g = 1` and `A = A′ = O_X`, all
  other hypotheses hold for `b` large, and both have sections on every `D_n`.

Locator: OAI26lib, UniformRankGap/Barrier.lean. The manuscript's counterpart is OAI26TCD Lemma 5.5
(p. 28).
Status: T1 given §5.1; proved in OAI26lib by barrier, which takes §5.1 as the class Slab.RankOne,
supplied by the instance of §5.1.
*Needs:* 5.1; 1.3; 2.8; 3.1; AlgebraicModuliForArithmeticGeometry §1.9; SchemeAndStackFoundations
§2.29.

### Examples

- On `ℙ²` with `s` a smooth conic, §5.1 applies with `e = 2` and `e′ = 1`. Every `g` is a curvature
  at the generic point once two bundles of opposite charges, with bounded product, restrict on
  `dD` to a product of two neutral bundles as in §5.1 with nonzero sections. This matters only for
  `g` with nonzero Brauer class at the generic point. Over an algebraically closed field that class
  vanishes on `ℙ²` itself, since `Br(ℙ²) = 0` there. Over other fields it need not: for
  `k = 𝔽₃((t))` the quaternion class `(2, t)` is nonzero, as `t` is not a norm from the unramified
  extension `𝔽₉((t))`, and its pull-back to `ℙ²_k` stays nonzero, since a rational point gives a
  left inverse to pull-back.

### Dependencies

§5.1 needs §§2.2, 2.3 and 2.6, AlgebraicModuliForArithmeticGeometry §§1.8 and 1.9 and
SchemeAndStackFoundations §2.29; §5.2 needs §§5.1, 1.3, 2.8 and 3.1,
AlgebraicModuliForArithmeticGeometry §1.9 and SchemeAndStackFoundations §2.29.

## Layer 6: The reservoir, the vacuum and the correction

Frobenius-type direct images of a line bundle form a reservoir of bundles whose evaluation maps are
complete. Their restrictions to thickenings are vacuum bases. Rows of zero weight are corrected at
the marked points.

### 6.1 Pools, evaluation and reservoirs

On a board, for a tilt `U` and `w ∈ ℕ`, put `pool(U, w) = U_*(H^w)`, a vector bundle. For vector
bundles `M`, `N` on `X` over `k`:

- `M` is *evaluation-complete for `N`* if every `k`-linear map `H⁰(M) → H⁰(N)` is induced by a
  morphism `M → N`;
- `M` has *split evaluation* if, for some `k`-basis `v_1, …, v_r` of `H⁰(M)`, the map
  `O_X^r → M`, `e_i ↦ v_i`, has a left inverse at every stalk.

A *reservoir with data `(b, T, ρ)`*, for `b ∈ ℤ` and `T ∈ ℕ`, is a vector bundle `E` on `X` such
that:

- `E` has bound `b`;
- `H¹(E) = 0` and `H¹(E(3T)) = 0`;
- `E` is evaluation-complete for `H^T`;
- `E` has constant rank `r` with `ρ·r ≤ h⁰(E)`.

**Checks.**

- On `ℙ¹_k`, `O(1)` has no split evaluation: its two sections `X`, `Y` map `O²` onto a line
  bundle, which is not injective on fibres. It is not evaluation-complete for `O` either: the
  nonzero linear maps `k² → k` are not induced, since `Hom(O(1), O) = H⁰(O(−1)) = 0`. `O_X` has
  split evaluation when `H⁰(O_X) = k`.

Locator: OAI26lib, UniformRankGap/Reservoir.lean (pool, Reservoir), UniformRankGap/EvalComplete.lean
(EvalComplete) and UniformRankGap/EvalEventual.lean (EvalSplit).
Status: definitions.
*Needs:* 1.3; 2.6.

### 6.2 Split evaluation and the supply

Prove:

- (i) Let `X` be integral and proper over an algebraically closed field `k`, `M` a vector bundle,
  and `Q` an endomorphism of `X` that maps the maximal ideal of `O_{X,Q(p)}` into the square of
  that of `O_{X,p}` for every `p`. Suppose the iterates `Q^n` are homeomorphisms and the `Q^n_*M`
  are vector bundles. Then `Q^n_*M` has split evaluation for all large `n`.
- (ii) Let `X` be proper over a field and `M` a vector bundle with split evaluation. Then, for `L`
  ample, `M` is evaluation-complete for `L^m` for all large `m`.
- (iii) *Supply.* For a board over an algebraically closed field there are `u, m ∈ ℕ`, `b ∈ ℤ` and
  `ρ > 0` (for instance `ρ = q^{−2m}`) such that, for all large `T`, all `n` and all
  `0 ≤ c ≤ q^n`, `pool(Q^{n+m}, q^n·u + c)` is a reservoir with data `(b, T, ρ)`.

Route.

- (i) Split evaluation is the injectivity of `H⁰(M) ⊗ κ(y) → (Q^n_*M)(y)` on all fibres (Nakayama).
  The locus where it holds is open, so it suffices to check closed points. At a closed point
  `y = Q^n(x)` the residue field is `k`, and the fibre is `M_x` modulo the image of `𝔪_y`, which
  lies in `𝔪_x^{2^n}`. A nonzero section has bounded order of vanishing, uniformly by
  compactness, so evaluation is injective for `n` large.
- (ii) With split evaluation `O^r → M` and locally free cokernel `Q′`, a `k`-linear map
  `H⁰(M) → H⁰(L^m)` is a map `O^r → L^m`. It extends to `M` once `H¹(Q′^∨ ⊗ L^m) = 0`, by Serre
  vanishing (SchemeAndStackFoundations §2.6).
- (iii) `Q^n_*(H^c)` has a bound independent of `n` for `c ≤ q^n` (§3.1(iv)). A fixed twist `H^u`
  makes it globally generated and acyclic. One further push by `Q^m` makes it evaluation-complete
  for `H^T` for all large `T`, with one `m` for all these bundles. Indeed, with `b′` their common
  bound and `C` from §3.1(vi), (i) applied to the single line bundle `H^{b′+C}` fixes `m`. Every
  vector bundle of bound `b′` has finitely many morphisms to `H^{b′+C}` that are jointly injective
  on sections (it is ready at `b′ + C`, and `X` is integral), and they carry evaluation-completeness
  from `Q^m_*(H^{b′+C})`. Then `Q^m_*(Q^n_*(H^c) ⊗ H^u) = Q^{n+m}_*(H^{q^n u + c})` by the
  projection formula. `h⁰` is kept by the push and is at least the rank for globally generated
  bundles, while the rank is multiplied by `q^{2m}`.

**Checks.**

- *Algebraic closure is needed in (i).* Let `X = ℙ¹_{𝔽_{p²}}`, viewed as an integral proper scheme
  over `k = 𝔽_p`, with `M = O_X` and `Q` the absolute Frobenius. All hypotheses hold except
  algebraic closure. `H⁰(M) = 𝔽_{p²}` has the `k`-basis `(1, ω)`. The map `O² → F^n_*O`,
  `(a, b) ↦ a^{p^n} + b^{p^n}·ω`, kills the nowhere-vanishing section `(ω^{p^n}, −1)` for every
  `n`, because `ω^{p^{2n}} = ω`. So split evaluation fails at every stalk.
- (ii) uses no integrality. Let `X` be two projective lines over `k` meeting in one rational point
  (the conic `xy = 0` in `ℙ²_k`), proper and connected but not integral, and `M = O_X`. Then
  `H⁰(O_X) = {(a, b) ∈ k × k : a = b} ≅ k`, so the evaluation `O_X → O_X`, `e_1 ↦ 1`, is the
  identity and `M` has split evaluation. For every `N`, `Hom(O_X, N) → Hom_k(H⁰(O_X), H⁰(N))` is,
  after both sides are identified with `H⁰(N)`, the identity, so `M` is evaluation-complete for every `N`, every `L^m` included. On
  `Spec k ⊔ Spec k`, by contrast, a bundle `(V, W)` has split evaluation only when it is zero:
  evaluation of `H⁰ = V ⊕ W` at the first point has kernel `W`, at the second kernel `V`.

Locator: OAI26lib, UniformRankGap/EvalEventual.lean (VB.eventually_evalSplit),
UniformRankGap/EvalLift.lean (EvalSplit.eventually_evalComplete),
UniformRankGap/EvalComplete.lean (EvalComplete.of_probes,
fwd_of_probes) and UniformRankGap/Supply.lean. The manuscript's counterpart is OAI26TCD Lemma 5.4
(p. 27): a reference bundle with fibrewise injective evaluation.
Status: T2; proved in OAI26lib, in its presentation, in the files named, (i) by
VB.eventually_evalSplit, (ii) by EvalSplit.eventually_evalComplete and (iii) by supply.
*Needs:* 6.1; 3.1; AlgebraicModuliForArithmeticGeometry §1.8; SchemeAndStackFoundations §§0.33,
0.35 and 2.6.

### 6.3 Shadows and the vacuum

On a board, for `n ≥ 1`, a neutral twisted bundle `V` on `D_n` is a *shadow* of a vector bundle `E`
on `X` if its vector bundle is `E|_{D_n}`. `V` is *bounded by `C`* if it is neutral of bound `C` for
`H|_{D_n}`. The *normalised dimensions* of a neutral `V` are `nh^i(V) = h^i(V)/rank V` and
`nχ(V) = χ(V)/rank V` when `rank V ≥ 1`, and `nh^i(V) = nχ(V) = 0` when `rank V = 0` (then `V` is
the zero bundle and `h^i(V) = χ(V) = 0`). So they are defined for every neutral `V`; a vacuum base
with `ρ > 0` has positive rank, and the vacuum theorem below concerns shadows of positive rank.

For `A ≥ 1` and `V` on `D_{qA}`, `V` is a *vacuum base with data `(A, C, ρ)`* if:

- `V` is bounded by `C`;
- `ρ ≤ nh⁰(V)`;
- restriction of sections from `D_{qA}` to `D_{rA}` is bijective for `1 ≤ r ≤ q`.

`V` is *evaluation-good with data `(A, T)`*, for `T ∈ ℕ`, if:

- restriction of sections of `H^{3mT}` from `D_n` to `D_A` is bijective for `A ≤ n ≤ qA` and
  `m ∈ ℕ` with `m ≤ 4`;
- for every basis `(b_c)` of the sections of `V`, every index `a` and every `t ∈ {x, y, z}`, some
  section `v` of `V^∨(T)` has `⟨v, b_c⟩ = t^T` for `c = a` and `0` otherwise;
- a class of `H¹(V)` killed by multiplication by `x^{3T}`, `y^{3T}` and `z^{3T}` into
  `H¹(V(3T))` is 0, and the same holds for `V|_{D_A}`;
- pull-back along `Q_A : D_{qA} → D_A` is injective on `H¹` of `V|_{D_A}(3T)`.

Prove:

- *Vacuum.* For every `b` and `T`, for all large `A`, for all large `C`: every shadow on `D_{qA}`,
  of positive rank, of a reservoir with data `(b, T, ρ)` is a vacuum base with data `(A, C, ρ)` and
  evaluation-good with data `(A, T)`.
- *Pool shadows.* A neutral `V` on `D_{qA}` whose vector bundle is the direct image along `U_{qA}`
  of `H^w` on `D_{RqA}` (`U` a tilt of scale `R`) is a shadow of `pool(U, w)`.

Route.

- A shadow on `D_{qA}` of a reservoir `E` of bound `b` is bounded by `C` for all large `C`: by
  §3.1(vii) along `ι_{qA}` with `K = H|_{D_{qA}}` and exponent 1 there, `E|_{D_{qA}}` has bound
  `b + C′` for a `C′` that depends on `A` only, and bounds are monotone (§2.6).
- The sections of a reservoir are stable under restriction to all large thickenings and back: `H⁰`
  of the kernels `E ⊗ H^{−j}|_D` vanishes for large `j` (SchemeAndStackFoundations §2.29 and
  AlgebraicModuliForArithmeticGeometry §1.9).
- The coefficient and section conditions descend to `D_{qA}` by that stability, with evaluation-
  completeness for `H^T` giving the dual sections `v`.
- The two `H¹` conditions are AlgebraicModuliForArithmeticGeometry §1.10 on `(X, H)` with `t = x`,
  `e = 2` and `i = 1`, whose thresholds depend on `b` and `T` only. The sections `x^{3T}`, `y^{3T}`,
  `z^{3T}` of `H^{3T}` have no common zero (`x`, `y`, `w` have none, and `z = y + w`), and the
  reservoir `E` has bound `b` and `H¹(E) = 0`. So AlgebraicModuliForArithmeticGeometry §1.10(b)
  gives the condition on multiplication by them, on `D_{qA}` and on `D_A`, for all large `A`.
  `E(3T)` has bound `b + 3T` (§2.6) and `H¹(E(3T)) = 0`, and `Q` is finite, flat and surjective with
  `Q^{−1}(D_A) = D_{qA}` (§1.3). So AlgebraicModuliForArithmeticGeometry §1.10(c) makes pull-back
  along `Q_A` injective on `H¹` of `E(3T)|_{D_A}`, the vector bundle of `V|_{D_A}(3T)`.
- Pool shadows come from base change in the cartesian square of `U` over `D_{qA}` (§1.3 and
  SchemeAndStackFoundations §0.33).

**Checks.**

- `nh⁰` and `nχ` are invariant under direct sums of copies: `V^{⊕2}` has the same normalised
  dimensions as `V`. This is why the comparisons of Layer 7 use them and not `h^i`.

Locator: OAI26lib, UniformRankGap/Shadow.lean (Panel.Shadow), ThickenedCross/GapData.lean
(Panel.Bounded, nh, neuler, VacuumBase), EvaluationRecovery/Eval.lean (TestsSections, TestsH,
ScalarGood, EvalGood), UniformRankGap/Vacuum.lean and UniformRankGap/ShadowVac.lean.
Status: T2; proved in OAI26lib, in its presentation, by vacuum (UniformRankGap/Vacuum.lean) and
VacPush.shadow (UniformRankGap/ShadowVac.lean).
*Needs:* 6.2; 1.3; 2.3; 2.6; 3.1; AlgebraicModuliForArithmeticGeometry §§1.9 and 1.10;
SchemeAndStackFoundations §§0.33, 0.35 and 2.29.

### 6.4 Correction of rows

On a panel over `k` and for `n ≥ 1`, a twisted bundle `E` of index `M` on `D_n` is *correctable at
`t`* if some morphism from `E` to the trivial bundle of index `M` twisted by `H^t` has a matrix that
is invertible at every geometric point centred at a marked point. Prove: for `k` infinite, a class
`A` on `X` ready at `t` for `H`, and `E` on `D_n` with class `A|_{D_n}`, `E` is correctable at `t`.

Route. `V(A)^∨(t)` is globally generated. So for each marked point, some `rank A` sections form a
basis of its fibre there. Over an infinite field, a nonzero product of the finitely many
determinant polynomials has a non-root, which gives `rank A` sections forming a basis at every
marked point. Dualised and restricted to `D_n`, they give the morphism, invertible at the marks;
geometric points centred at a marked point see the same fibre.

**Checks.**

- *The route's common choice of sections needs an infinite field.* On the curve `ℙ¹_{𝔽₂}`, not a
  panel, with its three rational points marked and `A` of rank 1 with `A^∨(t) = O(1)`, each of the
  three nonzero sections `X`, `Y`, `X + Y` of `O(1)` vanishes at one of the three points, so no
  section is invertible at all of them.

Locator: OAI26lib, UniformRankGap/Correct.lean (marked_frame) and UniformRankGap/Master.lean.
The manuscript's counterpart is OAI26TCD display (5.2) (p. 27), the injection of a zero-sum row
into copies of a line bundle.
Status: T1; proved in OAI26lib (correctable).
*Needs:* 1.2; 2.3; 2.6.

### Examples

- On a board over `𝔽̄_p`, `pool(Q^{n+m}, q^n u + c)` is a reservoir (§6.2(iii)), and its restriction
  to `D_{qA}` is a vacuum base for large `A` (§6.3).

### Dependencies

§6.1 needs §§1.3 and 2.6; §6.2 needs §§6.1 and 3.1, AlgebraicModuliForArithmeticGeometry §1.8 and
SchemeAndStackFoundations §§0.33, 0.35 and 2.6; §6.3 needs §§6.2, 1.3, 2.3, 2.6 and 3.1,
AlgebraicModuliForArithmeticGeometry §§1.9 and 1.10 and SchemeAndStackFoundations §§0.33, 0.35 and
2.29; §6.4 needs §§1.2, 2.3 and 2.6.

## Layer 7: Comparison conditions; slot and graph comparisons

Normalised cohomology counts of pushed classes on the thickenings are compared exactly: slot
counts through Euler characteristics and subframes on the curve, and graph counts through top
cohomology on the surface.

### 7.1 Charged data, graph bundles and the ahead condition

On a board, let `A ≥ 1`, let `V` (index `ι₀`) be a neutral twisted bundle on `D_{qA}`, the
vacuum, and let `E_i` (`i ∈ Pos q`, index `ι`) be twisted bundles on `D_{qA}`. The member `E_0` of
the family at `0` is not the vacuum `V`. The index sets may be empty; the normalised dimensions
of §6.3 are then 0.

- The `E_i` are *charged data with bound `C`* if all are bounded by `C` and, for some `i`,
  `h⁰(E_i|_{D_{rA}}) = 0` for `1 ≤ r ≤ q`.
- For a warp `G` on `J` and bundles `(W_j)` on `D_n`, the *graph bundle* is `⊗_{j ∈ J} W_j`, with
  `W_j` pulled back along `Q|_{D_n} : D_n → D_n` at the twisted positions.
- For neutral `E_i`, `(E_i)` is *ahead of `V` with twist `T`* if two conditions hold:
  - (slot) `nχ(E_i|_{D_{rA}}) ≤ nχ(V|_{D_{rA}})` for every `i` and `1 ≤ r ≤ q`;
  - (graph) for every warp `G` on a finite `J` of weight at most `2q` and every `s : J → Pos q`
    with `Σ_j scale(j)·sign(s(j)) = 0`, `nh¹` of the graph bundle of `(V(T))_j` is at most `nh¹`
    of the graph bundle of `(E_{s(j)}(T))_j`.

**Checks.**

- On the pair warp (`q` arbitrary, both positions plain), `s = (0, i)` with `i ≠ 0` has
  `sign(0) + sign(i) = 1 − 1 = 0`, so (graph) compares `V(T) ⊗ V(T)`, two copies of the vacuum,
  with `E_0(T) ⊗ E_i(T)`, the members of the family at `0` and at `i`.
- With `ι₀` and `ι` empty, every bundle is zero and every normalised dimension is 0, so the slot
  and graph conditions read `0 ≤ 0`; with normalised dimensions undefined at rank 0 they would
  involve `0/0`.

Locator: OAI26lib, ThickenedCross/GapData.lean (ChargedData, Ahead) and
ThickenedCross/GraphBundle.lean (warpD, graphBundle, neutral_graphBundle).
Status: definitions.
*Needs:* 1.3; 2.3; 2.9; 6.3.

### 7.2 Slot and graph comparisons

Statements (i)–(iii) hold on every panel, where calm classes, `χ_n` and tilts are defined in the
same way. In (i)–(iii) and (vi), `A` is a calm class and `n ≥ 1`. Prove:

- (i) For a tilt `T` of scale `r`, `rank T_*A = r²·rank A` (for every class `A`). If `T` is over
  `k`, then `χ_n(T_*A) = χ_{rn}(A)`.
- (ii) `χ_n(A) = Σ_{z<n} χ(D, A|_D(−z))`.
- (iii) If `A|_D` is ready at `t` for `H|_D`, then `χ_n(A(s)) ≤ rank A·χ_n(H^{s+t})` for every `s`.
- (iv) On a board, for `b ≤ t` and all large `n`: for classes `A`, `A′` of bound `b` on `X` with
  `χ(A(t − n)) = χ(A′(t − n))`, `h¹_n(A(t)) = h²(X, A′(t − n))`.
- (v) *Graph comparison.* Let `T` be a tilt of scale `r` on a board, synchronised and over `k`,
  compressing with cost `c`, with the conclusion of (iv) holding for `(b, n, t)` and
  `d′ + #J·c ≤ b`. Let `A₁` to `D₁` and `A₂` to `D₂` be motions of one warp `G` on `J` along `T`,
  with `A₁`, `A₂` of bound `r·d′` and `A₁` a subframe of `m` copies of `A₂`. Then
  `m·h¹_n(D₂(t)) ≤ h¹_n(D₁(t))`.
- (vi) *Slot comparison.* Let `rank A ≥ 1` with `A|_D` ready at `t`, `U` a tilt of scale `R` over
  `k`, and `W`, `V` neutral on `D_n` with classes `(U_*A(w))|_{D_n}` and `(U_*H^{w+t})|_{D_n}`.
  Then `nχ(W) ≤ nχ(V)`.

Route.

- (i) ((EB) used) The square of `T_n` over `T` is cartesian, so
  `(T_*A)|_{D_n} = (T_n)_*(A|_{D_{rn}})` (§2.5), and `χ` and rank behave as in §2.5.
- (ii) follows from the divisor sequences of SchemeAndStackFoundations §2.29 for `D_n = {x^n = 0}`.
- (iii) A ready class is a subframe of `rank A` copies of `H^t` on the integral curve `D` (§2.6).
  Twisting keeps subframes, `χ` decreases under subframes on an integral curve
  (SchemeAndStackFoundations §2.30(c)), and one sums over (ii).
- (iv) `x^n` is a section of `H^n` with zero scheme `D_n`, which gives
  `0 → A(t − n) → A(t) → A(t)|_{D_n} → 0`. Since `A(t)` is acyclic in positive degrees (`t ≥ b`),
  `h¹_n(A(t)) = h²(A(t − n))`. For `n ≥ t + b + C`, with `C` from negative vanishing on the surface
  (AlgebraicModuliForArithmeticGeometry §1.9), `H⁰` and `H¹` of `A(t − n)` and of `A′(t − n)`
  vanish. `H^i = 0` for `i > 2 = dim X` (SchemeAndStackFoundations §2.5). So
  `h²(A(t − n)) = χ(A(t − n)) = χ(A′(t − n)) = h²(A′(t − n))`.
- (v) ((EB) used)
  - `D_i` has bound at most `b` by compression. `T_*(A_i·bonus(G, T))` also has bound at most
    `b`, and after twisting it has the same `χ` as `D_i` (§3.3(i), (v)).
  - (iv), applied to `D_i` and `T_*(A_i·bonus)`, gives
    `h¹_n(D_i(t)) = h²(X, T_*(A_i·bonus)(t − n)) = h²(X, A_i·bonus·H^{r(t−n)})`, by the
    projection formula and `T` over `k`.
  - `A₁·bonus·H^{r(t−n)}` is a subframe of `m` copies of `A₂·bonus·H^{r(t−n)}`, since the bonus is
    neutral. Top cohomology increases under subframes on the surface
    (SchemeAndStackFoundations §2.30(c)).
- (vi) From (i) and (iii), `χ(W) = χ_{Rn}(A(w)) ≤ rank A·χ(V)`. The ranks are `R²·rank A` and `R²`.

**Checks.**

- (ii) for `A = O` on `ℙ²` with `D` a line and `n = 2` gives `χ(O_{2D}) = 1 + 0 = 1`
  (SchemeAndStackFoundations §2.29).
- (iii) for `A = H^t` (ready at `t`, since `(H^t)^∨ ⊗ H^t = O` is globally generated; rank 1) is an
  equality, so the inequality is sharp. `A = H^{t−1}` is also ready at `t`, since `y`, `w`
  generate `H|_D`. With `δ` the degree of `H|_D`, each layer loses `δ` in `χ`, and the difference
  is `n·δ`.
- (i) for the absolute Frobenius of a board over a perfect field (`r = p`): the push of `H^t` has
  rank `p²`.

Locator: OAI26lib, UniformRankGap/TiltPush.lean (rank_tcPush, tcD_push, Over.eulerD_push,
Over.euler_push), UniformRankGap/ShoreEuler.lean, UniformRankGap/Shift.lean,
UniformRankGap/MotionCompare.lean, Gerbes/ClassFrame.lean (Subframe.h_top, Subframe.euler_le),
CoherentSheaves/SubframeEuler.lean and CoherentSheaves/CutEuler.lean. The manuscript's counterpart
is OAI26TCD Lemma 5.3(ii) (p. 26), an estimate up to `O(s/R)` where these are exact inequalities.
Status: (i) and (v) T2; (ii)–(iv) and (vi) T1 given the cited sections; all proved in OAI26lib, in
its presentation, in the files named, (v) and (vi) in the forms stated there.
*Needs:* 7.1; 2.5; 2.6; 3.3; AlgebraicModuliForArithmeticGeometry §1.9; SchemeAndStackFoundations
§§2.5, 2.29 and 2.30.

### Examples

- For a board over `𝔽̄_p` with `U = Q^m`, (vi) compares a pushed ready class with the pushed line
  bundle `H^{w+t}` on every thickening: the slot condition of §7.1 holds for the pools of §6.2.

### Dependencies

§7.1 needs §§1.3, 2.3, 2.9 and 6.3; §7.2 needs §§7.1, 2.5, 2.6 and 3.3,
AlgebraicModuliForArithmeticGeometry §1.9 and SchemeAndStackFoundations §§2.5, 2.29 and 2.30.

## Downstream consumers

The roadmaps below are proposed continuations, of this roadmap or of the series that
TwistedBundlesAndHermitianPencils opens. The sections listed are their intended inputs; the gap,
its detection and the existence of positive-rank twisted bundles are their subjects, and none of
them is supplied here.

- *RankGapsOnThickCrossesPartII* is intended to carry the comparisons on boards to the gap itself,
  using §§1.2–1.4 (panels, tilts, boards), 2.1 and 2.3 (the cochain model), 2.8–2.9 (lifting,
  levels, warps and batches), 4.1–4.2 (regular alphabets), 5.1–5.2 (the threshold and the barrier),
  6.2–6.4 (supply, vacuum, correction), 7.1–7.2 (the comparisons) and Convention (iii).
- *TwistedBundlesAndHermitianPencilsPartII* is intended to use §§1.1–1.2 and Convention (ii).
- *TwistedBundlesAndHermitianPencilsPartIII* is intended to use §§1.1–1.2, 1.4 and Convention (iii).
- *TwistedBundlesAndHermitianPencilsPartIV* is intended to use Layer 1, §§2.1–2.3 and 2.7–2.8 and
  the Conventions, for its pair classes, pointings and positive-rank twisted bundles.
- *TwistedBundlesAndHermitianPencilsPartV* is intended to use §§1.2, 1.4, 2.3, 2.6, 2.8 and 3.1.
  Its Frobenius on thickenings is SchemeAndStackFoundations §0.35.

The general inputs of each section are stated in the roadmaps that its *Needs:* line cites, listed
again in the supplier contracts below, and a continuation cites them there. Any later roadmap that needs bounds for
Frobenius direct images (§3.1) or a cochain presentation of twisted sheaves (Layer 2) can cite the
same sections.

## Scope and ownership

This roadmap owns:

- flags, panels, tilts and boards, Frobenius tilts and the existence of boards, and the
  presentation of flags and tilts by families of germs (Layer 1);
- the cochain rings, twisted lines and curvature, `Gerb(X)` and generic lines, twisted bundles with
  charges, classes, direct images, bounds and readiness, the bridge to twisted modules, lifting of
  roots and levels, warps, looms and batches, and the change of point system (Layer 2);
- the uniform bounds on boards, the radicial trade, motions and compression (Layer 3);
- regular alphabets (Layer 4);
- the rank-one threshold and the barrier (Layer 5);
- pools and reservoirs, split evaluation and the supply, shadows and vacuum bases, and the
  correction of rows (Layer 6);
- the comparison conditions and the slot and graph comparisons (Layer 7).

Stated elsewhere and used here, not restated:

- Gerbes, bands, neutralisations and the classification of banded gerbes by `H²`:
  AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and 4.20.
- Castelnuovo–Mumford regularity on `ℙⁿ` over a field, and regularity for an ample line bundle
  with constants that do not depend on the bundle or its rank, negative vanishing on Cohen–Macaulay
  proper schemes and detection of cohomology on thickenings: AlgebraicModuliForArithmeticGeometry
  §§1.5 and 1.8–1.10.
- Twisted modules of a given weight on `μ_n`-banded gerbes and their direct images along finite
  locally free maps: HeightsRationalPointsAndObstructions §§2.6a and 2.30.
- Spreading out, scheme Frobenius, direct images along finite locally free morphisms, the diagonal
  of a universally injective morphism, and Frobenius on line bundles and thickenings:
  SchemeAndStackFoundations §§0.9, 0.29 and 0.33–0.35.
- Torsors, Godement resolutions on spaces and Grothendieck vanishing, quasi-coherent cohomology and
  Serre vanishing, étale direct images along finite and integral morphisms, Godement cochains on
  the small étale site, divisor sequences, and top cohomology: SchemeAndStackFoundations §§2.3,
  2.5, 2.6, 2.11 and 2.27–2.30.
- The comparison of the étale cohomology of a field with continuous Galois cohomology:
  SchemeAndStackFoundations §2.15. The Brauer group of a field as continuous Galois `H²` with
  coefficients `K^{s×}` is already in Tau Ceti (`TauCeti.brauerCohomologyEquiv`). §2.7(iii)
  composes the two.
- Topological invariance of the étale site: EtaleCohomologyFoundations §F.0.4.
- Descent of invertible sheaves, their morphisms and equalities to a finite stage of a limit of
  schemes: JacobianChallengePartII §0.0.

Not in this roadmap:

- *The gap and its route.* Laurent jets, the two lattices of a thick curve, slots and graph
  defects, detection, recovery, the score gap on a board, the push law, frames, letters, compressed
  carriers and bounded exponent are outside this roadmap, which neither states nor uses them. They
  are the subject of the proposed continuation RankGapsOnThickCrossesPartII.
- *Readout through a root of unity.* The passage from cochains of `ℤ/n` to unit cochains, pair
  classes and pointings are outside this roadmap; they are the subject of the proposed
  TwistedBundlesAndHermitianPencilsPartIV. §2.7 does not use them: it computes classes in the
  Godement complex of `μ_n` (SchemeAndStackFoundations §2.28) and compares with
  AlgebraicModuliForArithmeticGeometry §4.20.
- *Existence of positive-rank twisted bundles.* Gabber's theorem in cochain form is outside this
  roadmap, which does not use it; it is the subject of the proposed
  TwistedBundlesAndHermitianPencilsPartIV.
- *The manuscript's source bundles.* OAI26TCD Definitions 3.7–3.10 (pp. 20–21) and Lemmas 4.3–4.4
  (pp. 23–24) are not stated here, and nothing here depends on them.
- *Joint inputs on surfaces.* The proposed DivisorClassesOnSurfacesOverFiniteFields states an
  input of the manuscript on the manuscript's configuration. This roadmap neither uses that input
  nor proves it.
- *Rank tests.* This roadmap and RankTestsAndBlockApproximation have no object in common.

*Relation to the manuscript.* This roadmap proves no statement of the manuscript OAI26TCD. The
manuscript works on a cross `H = H₁ + H₂` of two curves, with corner `Spec k[x, y]/(x^d, y^d)`
(Definition 3.5, p. 19). Layer 1 replaces the cross by one ample curve `D = {x = 0}` carrying `2d`
marked points (§1.2 names the manuscript's definition), and the name keeps the manuscript's word
(Convention (iv)). Where a section names a manuscript counterpart (§§5.1–5.2, 6.2, 6.4 and 7.2), the
counterpart plays the same part in the manuscript's argument, but its hypotheses and conclusion
differ, and neither is deduced from the other here.

*Provenance and status.* OAI26lib, a formal library that is machine-written and not refereed,
contains Lean forms of most definitions and statements of Layers 1–7, in its own presentation:
functions and line bundles as families of germs (§1.5), schemes in one universe, and the facts of
Convention (iii) as a class hypothesis. Each section's Locator paragraph names the files and the
declarations and gives the section's status:

- *T1*: the route written here is complete from Mathlib, Tau Ceti, the cited supplier sections and
  the earlier sections;
- *T2*: the statement is exact, and the route written here is an outline of OAI26lib's proof; the
  detailed proof is OAI26lib's, in the files named;
- *proved in OAI26lib*: OAI26lib has a declaration of the statement, in its presentation, with a
  closed proof term, at the declarations or files named. This records the source; OAI26lib is not
  compiled as part of this roadmap, and its proof is not a proof in Tau Ceti;
- *outline*: the route written here is an outline, and OAI26lib proves no more of the section than
  its status line says;
- *definitions*, and *applied* for a section that applies a supplier's rules to classes.

Where a section is more general than OAI26lib's form (a flag of §1.1 in place of a normalised flag
of §1.5, an arbitrary universe, (EB) as theorems), the status describes OAI26lib's form, and the
section's statement contains it as a special case. Two differences of form matter besides §1.5.

- OAI26lib states the facts of Convention (iii) as a class on schemes (EtIntegralBC and
  StrictIntegral, in NumberTheory/Transcendence/Deep/Et/LocalSpec.lean under lean/OAI), takes the
  class as a hypothesis of its statements, and supplies it by its own term
  (EtIntegralBC.functionBSD, in SharedResults.lean, passed to the assembly in
  Assembly/TateSurface.lean). Here they are theorems (SchemeAndStackFoundations §2.27).
- OAI26lib states its cochain rings, as here, over all geometric points (Gerbes/Rings.lean), and
  assumes the finite stalk formula only at geometric points with algebraically closed field
  (EtIntegralBC). Here the indexing points have algebraically closed fields, as in
  SchemeAndStackFoundations §2.28, so that the lifts of SchemeAndStackFoundations §2.27 exist. The
  model with one geometric point over each point (§2.10) is a comparison, not the definition,
  because pull-back along a morphism has no canonical form there.

## Exact supplier contracts

### From Mathlib

- `Mathlib/AlgebraicGeometry/Morphisms/FlatRank.lean`: `AlgebraicGeometry.Scheme.Hom.finrank`
  (the rank at a point of the target of a finite flat morphism); used in 1.3.
- `AlgebraicGeometry.Flat`, `AlgebraicGeometry.IsFinite` and
  `AlgebraicGeometry.UniversallyInjective`; used in 1.2 and 1.3.
- `CategoryTheory.Sheaf.H`, the cohomology of an abelian sheaf on a site; Convention (i).
- `Matrix`, `Matrix.kronecker` and `Matrix.rank`; used in 2.3 and 5.1.
- `AlgebraicGeometry.Scheme.Hom.finrank_of_isPullback` and
  `AlgebraicGeometry.Scheme.Hom.finrank_SpecMap_algebraMap` (over an affine open, the rank of a
  finite flat morphism is the rank at a prime of the module of functions of the preimage),
  `Module.FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant` (a finite flat module of
  constant rank at the maximal ideals is finitely presented) and
  `Module.Flat.projective_of_finitePresentation`; used in 2.5.

### From Tau Ceti

- `TauCeti/AlgebraicGeometry/Sites/Etale/GeometricPoint.lean`:
  `TauCeti.AlgebraicGeometry.Scheme.GeometricPoint.ofPoint` (the geometric point over a separable
  closure of the residue field of a point); used in 2.10.
- `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`:
  `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`; used in 1.2.
- `TauCeti/AlgebraicGeometry/LineBundle/Basic.lean`: `TauCeti.AlgebraicGeometry.InvertibleSheaf`;
  used in 1.1 and Convention (ii).
- `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean`:
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`; Convention (i).
- `TauCeti/Algebra/CrossedProduct/Comparison.lean`: `TauCeti.brauerCohomologyEquiv` (for a field
  `K`, an additive isomorphism from Mathlib's `BrauerGroup K` to Mathlib's continuous `H²` of
  `Gal(K^s/K)` with coefficients `K^{s×}`, sending the class of a crossed product to the inflated
  class of its cocycle); used in 2.7(iii).
- `TauCeti/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`
  (over a field, a matrix with finite row and column types has rank at most `p` iff all its
  `(p + 1) × (p + 1)` minors vanish); used in 5.1.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.9: noetherian approximation and spreading out of properties of finite presentation; used in
  1.4(ii).
- §0.29: absolute and relative Frobenius, the rank of the relative Frobenius of a smooth morphism of
  relative dimension `n` (`finrank_relativeFrobenius_of_smoothOfRelativeDimension`) and the
  absolute Frobenius as a universal homeomorphism (`isUniversalHomeomorphism_frobenius`); used in
  1.4.
- §0.33: fibres of direct images along affine morphisms, the projection formula along an affine
  morphism for every quasi-coherent coefficient on the target, and ranks and the dualizing module
  `ω_f` of the direct image along a finite locally free morphism, beside the affine base change and
  the finite locally free projection formula of Tau Ceti (*pushforward_fibre*,
  *affineProjectionFormula*, *rank_pushforward*, *finiteFlatDualizing*); used in 2.5, 6.2 and 6.3.
- §0.34: the diagonal of a separated, locally of finite type, universally injective morphism is a
  surjective closed immersion with locally nilpotent ideal, and so is a section of such a morphism;
  used in 3.2.
- §0.35: Frobenius on line bundles, the cartesian Frobenius squares of zero schemes, the fibres of
  Frobenius direct images and the rank of Frobenius on smooth schemes over a perfect field; used in
  1.4, 4.1, 4.2, 6.2 and 6.3, and in a remark and a Check of 1.3.
- §2.3: torsors under a sheaf of groups and their classes; used in 2.7.
- §2.5: the Godement resolution of a sheaf on a topological space computes its cohomology, and
  Grothendieck vanishing on noetherian spaces (`noetherianSpace_vanishing`); used in 7.2, and its
  term `G⁰(O_X)`, the sheaf of families of germs, in 1.5.
- §2.6: quasi-coherent cohomology, Serre vanishing for an ample line bundle and finiteness of the
  cohomology of coherent modules on proper schemes over a noetherian ring; used in 6.2.
- §2.11: for `f` finite, `f_*` is exact on abelian sheaves on the small étale sites with
  `R^q f_* = 0` for `q > 0`, and for `f` integral it commutes with every base change
  (`finite_pushforward_exact`); Convention (iii).
- §2.15: for a field `K` with separable closure `K^s`, abelian sheaves on `(Spec K)_ét` are discrete
  `G_K`-modules through the stalk at `Spec K^s`, and `H^q((Spec K)_ét, F)` is the continuous
  cohomology of `G_K` with coefficients in that module (`etale_galois_comparison`); used in
  2.7(iii).
- §2.27: étale direct images along integral morphisms: exactness, lifts of geometric points with
  algebraically closed fields, the finite stalk formula, vanishing off the image and the counit
  for universally injective maps (*integral_pushforward_exact*, *integral_geometricLifts*,
  *finite_pushforward_stalk*); Convention (iii), used in 2.5 and 2.8.
- §2.28: Godement cochains on the small étale site over the geometric points with algebraically
  closed fields: resolution, acyclicity, the δ-functor isomorphism with étale cohomology, local
  triviality of 1-cocycles of sheaves of groups, strict functoriality, change of point system and
  the strict henselisations as the values on `O_X` (*etaleGodement_cohomology*,
  *etaleGodement_pointSystem*); used in 2.1–2.3, 2.7 and 2.10.
- §2.29: divisor sequences `0 → M(−nD) → M → M|_{nD} → 0`, the filtration of a vector bundle on
  `nD` and Euler characteristics along a nilpotent ideal; used in 3.2, 5.1, 5.2, 6.3 and 7.2, and
  named in an API remark of 1.2 (`D` is an effective Cartier divisor).
- §2.30: right exactness of top cohomology, Euler characteristics under injections with cokernel of
  finite support, and cohomology under generically bijective maps; used in 7.2.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

- §1.8: regularity at a twist for an ample line bundle, with constants that do not depend on the
  bundle or its rank, under global generation, tensor products, pull-backs and pushes along finite
  flat maps and all iterates of a finite flat endomorphism; used in 2.6, 3.1, 5.1 and 6.2, and
  named in an API remark of 1.2 (the thickenings of a panel are polarised).
- §1.9: negative vanishing on Cohen–Macaulay proper schemes over a field (*negativeVanishing*);
  used in 5.1, 5.2, 6.3 and 7.2.
- §1.10: detection of cohomology on thickenings (*thickeningDetection*); used in 6.3.
- §4.1: gerbes; used in 2.7.
- §4.2: bandings by an abelian sheaf; used in 2.7.
- §4.3: neutralisations; used in 2.7.
- §4.20: the class in `H²` of a banded gerbe, on arbitrary sites; used in 2.7.

### From TauCetiRoadmap.EtaleCohomologyFoundations

- §F.0.4: a universal homeomorphism induces an equivalence of small étale sites, which transports
  sheaves and keeps étale cohomology; Convention (iii), used in 2.8.

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

- §2.6a: twisted modules of weight `i` on a `μ_n`-banded fppf gerbe over a noetherian scheme, with
  pull-back, tensor products (weights add) and duals (weights negate); used in 2.7.
- §2.30: direct images of twisted modules along finite locally free morphisms, with weights kept,
  ranks multiplied by the degree, the projection formula and base change
  (`TwistedModule.pushforward`); used in 2.7.

### From TauCetiRoadmap.JacobianChallengePartII

- §0.0: along a cofiltered limit of quasi-compact quasi-separated schemes with affine transition
  maps, every invertible sheaf on the limit is the pull-back of one at a finite stage, morphisms
  between pulled-back invertible sheaves descend, and finitely many equalities between them hold at
  a finite stage; used in 1.4(ii), for the line bundles, sections and marks of a panel over a field
  algebraic over a finite field.

## References

- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math
  Release preprint, December 19, 2026 edition; not peer reviewed. Cited by printed statement
  numbers and pages.
- [OAI26lib] OpenAI, the formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder lean/OAI, at commit 25d68c0; machine-written and not refereed, cited by file
  and declaration name. File names in the Locator lines are relative to the folder
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD.
- [StacksEtale] The Stacks project authors, *The Stacks project*, chapter Étale Cohomology; cited
  by tag.
- [LIE08] M. Lieblich, *Twisted sheaves and the period-index problem*, Compos. Math. 144 (2008),
  no. 1, 1–31; cited with the numbering of arXiv math/0511244v4.
