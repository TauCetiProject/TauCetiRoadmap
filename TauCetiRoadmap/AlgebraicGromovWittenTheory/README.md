# Roadmap: algebraic Gromov–Witten theory and quantum cohomology

**Summary.** This roadmap constructs algebraic Gromov–Witten theory for a smooth projective variety
`X` over a field of characteristic zero. Starting from the moduli stack of
stable maps and its Behrend–Fantechi virtual fundamental class, this roadmap defines primary and
descendant Gromov–Witten invariants, proves their structural equations, and uses their genus-zero
part to construct the small and big quantum cohomology rings. The WDVV equation proves
associativity. The same potential defines the big Dubrovin connection and quantum `D`-module;
the divisor equation identifies their small restrictions, and the curvature is proved to vanish.

The algebraic state space is the rational numerical Chow ring

```text
H_X = N^*(X)_ℚ = CH^*(X)_ℚ / numerical equivalence.
```

MotivesAndAlgebraicCycles supplies finite-dimensionality via a Weil cohomology bound.
Numerical equivalence then makes the intersection pairing perfect. The quantum operations
use algebraic moduli, rational Chow classes and the resulting numerical state space.

Fix a field `k` of characteristic zero and a smooth projective
`k`-variety `X` of pure dimension `d`.

1. **Stable-map moduli and its virtual class.** For every genus `g`, number of ordered markings
   `n`, and effective numerical curve class `β`, construct the proper separated Deligne–Mumford
   stack `MbarMap g n X β`, its universal curve and map, and the evaluation, forgetting,
   stabilization, and gluing morphisms. Construct the standard perfect obstruction theory
   relative to the smooth stack of prestable curves and the class
   `[MbarMap g n X β]vir` of dimension
   `(1-g)(d-3) + n + c₁(T_X)·β`.
2. **Gromov–Witten classes and descendants.** Define cotangent-line classes `ψᵢ`, primary and
   descendant invariants, and, in the stable range for pointed curves, the Chow-valued
   Gromov–Witten class obtained by stabilization. Prove symmetry, the dimension axiom, the
   degree-zero formula, the fundamental-class, string, divisor, and dilaton equations, the
   geometric splitting identity in rational Chow, the numerical inverse-metric contraction
   after separating gluing and degree pairing, and genus-zero topological recursion.
3. **WDVV.** Compare the three boundary points of `Mbar_{0,4}` through the virtual splitting
   formula. Prove the coefficientwise WDVV equations for the genus-zero potential over the
   completed Novikov ring.
4. **Small quantum cohomology.** Define the small product on
   `H_X ⊗_ℚ Λ_X` from three-point genus-zero invariants. Prove that it is a graded commutative,
   associative, unital Frobenius algebra whose Novikov-order-zero specialization is the
   numerical Chow ring, and is independent of coordinates and of the ample class used to present
   the Novikov completion.
5. **Big quantum cohomology.** Over the formal parameter ring
   `R_X = Λ_X⟦t⁰, …, tᴺ⟧`, define the product from third derivatives of the genus-zero potential.
   Prove associativity from WDVV, the flat identity from the string equation, Frobenius
   invariance, and recovery of the small product at `t = 0`.
6. **Quantum connections and quantum `D`-modules.** Construct the big Dubrovin connection
   `∇_a = ∂_a + z⁻¹(T_a ⋆_t -)` on the trivial `H_X`-bundle over `Spf R_X`. Prove that it is
   flat and compatible with the Poincaré pairing under `z ↦ -z`. Package the operators
   `z∂_a + T_a ⋆_t` as the big quantum `D`-module. Use the divisor equation to construct the
   coordinate-free small connection and small quantum `D`-module over `Λ_X`, and prove that they
   are the divisor-slice restrictions of the big objects.

VirtualFundamentalClassPartII supplies the general mapping-space obstruction theory;
the curve and stable-map layers apply it to the geometry built here.
Layers 0–1 establish the state space and coefficients, Layers 2–4 construct
the moduli and virtual class, Layers 5–7 prove the invariant identities and
WDVV, and Layers 8–10 build the quantum products and connections.

## How to read the build

The dependency spine is:

```text
stable-map families ──→ curve and stable-map stacks ──→ universal geometry
                                                        │
numerical cycles ──→ Novikov completion                 ├─→ obstruction theory ─→ VFC
       │                                                │                         │
       └─→ numerical Chow state space                   └─→ forgetting/gluing ────┤
                                                                                  v
           descendants and virtual identities ─→ splitting/TRR ─→ WDVV
                                                                  │
                     small quantum product ←──────────────────────┤
                                                                  v
                       big potential/product ─→ flat connection ─→ quantum D-module
```

## Conventions

The names `MbarMap`, `Mpre` and `MbarMapCoarse` are proposed names of this roadmap.
`StableCurves.Mbar` and `RelativeSpaceOfMaps` are proposed names in the cited
supplier roadmaps. Their definitions are construction targets. Existing library
declarations are identified in the supplier contracts.

- **Curve classes.** Fix an algebraic closure `k̄/k`. The class of an integral one-cycle
  on `X_k̄` is its functional on the numerical Cartier divisor lattice `N¹(X)_ℤ` over
  `k`, using intersection with the pulled-back divisors. Let `N₁(X)_ℤ` be the image
  lattice in `Hom(N¹(X)_ℤ, ℤ)` and `NE(X)` the image of the effective integral cycles.
  A stable-map family has class `β ∈ NE(X)` when every geometric fibre has this pushed-forward
  functional. Use the same convention after field extension, keeping the tests over `k`.
- **State-space grading.** `H_X^p = N^p(X)_ℚ` has Chow codimension `p` and cohomological degree
  `2p`. Every state-space class is even, so the symmetric-group, WDVV, and commutativity formulas
  have no Koszul signs. Set `deg Q^β = 2 c₁(T_X)·β` when discussing the cohomological grading.
- **Pairing.** The Frobenius pairing is `(a,b) = deg_X(a·b)`, extended `Λ_X`- and
  `R_X`-bilinearly. For a homogeneous basis `(T_a)`, write `g_ab = (T_a,T_b)` and `g^ab` for the
  inverse matrix. Basis formulas must be proved independent of the chosen homogeneous basis.
  Do not infer that the diagonal of `X×X` is `Σ g^ab T_a×T_b`: numerical Chow does not satisfy
  such a Künneth statement for an arbitrary `X`. Virtual gluing is first stated using refined
  pullback along the actual diagonal.
- **Chow before numerical Chow.** Evaluation pullbacks and virtual intersections are formed in
  rational Chow theory. Factoring each insertion through numerical equivalence is a theorem,
  not a definition of pullback on numerical equivalence classes.
- **Stable types.** A constant genus-zero map requires at least three markings, and a constant
  genus-one map requires at least one. All definitions and equations either assume that their
  source and target stable-map types exist or state the standard unstable convention explicitly.
  Negative descendant exponents denote zero. No formula silently treats a nonexistent moduli
  stack as a point.
- **Descendants.** For the universal curve `π : C → MbarMap g n X β` and section `s_i`, set
  `L_i = s_i^* ω_π` and `ψ_i = c₁(L_i)`. These are the cotangent lines on the stable-map stack,
  not pullbacks of cotangent lines from `Mbar_{g,n}` before the comparison theorem is proved.
- **Formal completions.** All infinite sums are interpreted in the Novikov and parameter-adic
  topology specified in Layer 1. Statements about potentials, products, connections, and
  differential operators are statements about continuous maps of complete modules.
- **Connection sign.** This roadmap fixes `∇_a = ∂_a + z⁻¹(T_a ⋆_t -)`. Horizontal sections
  therefore satisfy `(z∂_a + T_a ⋆_t)s = 0`. A development choosing the simultaneous opposite
  sign must provide the evident comparison and must not mix the two conventions.
- **Stacks and Chow coefficients.** Moduli objects are groupoid-valued fppf stacks, fibre
  products are 2-fibre products, and Chow groups of Deligne–Mumford stacks have rational
  coefficients. Stabilizer orders are never suppressed from degree computations.

## Layer 0: numerical cycles and the algebraic state space

### 0.1 The numerical state space

Set `H_X = CH_num^*(X)_ℚ` using MotivesAndAlgebraicCycles §§0.5 and 3.1. Use its
finite-dimensional graded ring structure and prove perfectness of the complementary degree
pairing from the numerical quotient. Compare the numerical first Chern class with the degree
of its restriction to a curve.

Source: MotivesAndAlgebraicCycles §§0.5, 3.1.

**API.**

- Use the Chow quotient map, graded product and perfect complementary pairing.
- Identify the class of a divisor by its intersection degrees with curves.

*Needs:* MotivesAndAlgebraicCycles §§0.5, 3.1.

**Checks.**

- For a point, the pairing sends the pair of units to one.
- On the projective line the codimension-zero and codimension-one classes pair to one and each self-pairing is zero.
- A degree-zero divisor on an elliptic curve maps to zero in numerical codimension one.

### 0.2 Numerical descent of insertions

For a numerically trivial `γ ∈ CH^r(X)_ℚ`, every proper evaluation morphism
`ev : M → X` from a separated finite-type Deligne–Mumford stack, and every
`α ∈ A_r(M)_ℚ`, prove
`deg(ev^*γ ∩ α) = deg(γ · ev_*α) = 0` by the projection formula. Here the
intersection is formed on `M`, and `ev_*α` is a dimension-`r` Chow class on `X`.
Package the multilinear descent lemma that makes every Gromov–Witten invariant
factor through `H_X` one insertion at a time.

Source: VirtualFundamentalClass §§2.2, 2.5.

*Needs:* MotivesAndAlgebraicCycles §0.5 and VirtualFundamentalClass §§2.2, 2.5.

### Examples

**Checks.**

- For the projective line, the point and unit pair to one. On an elliptic curve, the degree-zero part of the divisor group maps to zero in numerical codimension one.

### Dependencies

MotivesAndAlgebraicCycles §§0.5, 3.1 and VirtualFundamentalClass §§2.2, 2.5.

## Layer 1: effective classes and the Novikov ring

### 1.1 Integral curve classes and ample degree

Build the lattice and monoid in the Conventions from geometric one-cycles and the finite-rank
numerical Cartier divisor lattice over `k`. A geometric effective cycle is defined over a
finite Galois extension. Sum the distinct conjugate cycles to obtain the base extension of
an effective `k`-cycle. All conjugates have the same degree against every divisor over
`k`, so the original functional is the class of the descended cycle divided by the orbit
size. The geometric and ground-field effective cycles therefore generate the same closed
real cone in the dual of `N¹(X)_ℤ`. Use
AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.4 and §1.7(iii) to prove that
`ω_A(β) = A·β` is strictly positive away from zero on the closed effective cone for ample
`A`. The bounded-height slice of the closed cone is compact and hence meets the lattice
in finitely many points. This proves finiteness of the classes with `ω_A(β) ≤ B`.
Prove local constancy of the functional in connected families and its additivity under
splitting (Behrend–Manin §2, before Lemma 2.2, and Def. 3.2(2), for the class condition).
The rational numerical Chow state space stays over `k`. In each boundary sum the
component stacks retain all geometric classes with the same functional, so the sums and
evaluation pushforwards are defined over `k`.

**API.**

- Map integral curve cycles to their numerical classes and pair them with Cartier divisors.
- Bound effective classes by ample degree in the finite-rank lattice.
- For an additive functional `b : Pic(X) → ℤ`, define the class condition by
  `deg_C f^*L = b(L)` for every line bundle `L` over `k` and every geometric fibre.
  Prove that these degrees factor through `Pic(X) → N¹(X)_ℤ`. If
  `b = β̄ ∘ (Pic(X) → N¹(X)_ℤ)` with `β̄ ∈ NE(X)`, identify this moduli problem
  with `MbarMap g n X β̄`. The quotient map is surjective, so `β̄` is unique.
  The moduli problem is empty if `b` fails to factor or its factor is outside `NE(X)`.

*Needs:* AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.4, 1.7(iii).

**Checks.**

- On `ℙ¹×ℙ¹` with `A=(1,1)`, exactly six classes have ample degree at most two. The nef class `(1,0)` has the infinite zero-degree slice `{(0,m):m≥0}`.
- For a quadric surface with nonsquare discriminant over `ℚ`, the rulings are exchanged over the algebraic closure. Both line classes have `H`-degree one, so `NE(X)=ℕ` in that degree. With `s=Q¹` and `p=H²/2`, base change to the split quadric and send both ruling monomials `Q^(1,0)` and `Q^(0,1)` to `s`. This gives `H⋆H=2p+2s`, `H⋆p=sH`, `p⋆p=s²`, and both associations of `H,H,p` equal `2s²+2sp`.
- On `ℙ¹` with `A=𝒪(2)`, the period is `2β`, so precisely the classes `0,1` have period at most three.

### 1.2 Novikov series

Set `Λ_X = TauCeti.NovikovSeries ℚ NE(X) ω_A` and take the monomials, convolution,
period filtration, topology and completeness from the pinned API. Identify the geometric
divisor action with `NovikovSeries.degreeDerivation (D·−)`.

Source: Kontsevich–Manin 1998 §2.1 and Tau Ceti’s `NovikovSeries` topology and derivation API.

**API.**

- Give coefficients, monomials, truncation by order and convolution multiplication.
- Recover the coefficient of each class from a finite sum below any fixed degree bound.

*Needs:* §1.1 and Tau Ceti Novikov series.

**Checks.**

- On the projective line, `δ_H(Q²) = 2Q²`.
- For the projective line and its degree-one ample class, the ring is `ℚ⟦Q⟧`.
- On `ℙ¹`, changing the ample line bundle from `𝒪(1)` to `𝒪(2)` changes the period
  of `Qⁿ` from `n` to `2n` and leaves its exponent and coefficient fixed. Truncation
  at period `B` for `𝒪(1)` gives the same polynomial as truncation at `2B` for
  `𝒪(2)`. In particular, the bounds `3/2` and `3` both retain just `a₀ + a₁Q`.

### 1.3 Independence of ample class

For two ample classes, prove their degree functions are comparable on the effective cone and
induce cofinal filtrations. Export `Λ_X` independently of the chosen `A`, with canonical
continuous equivalences satisfying cocycle coherence.

Source: Kleiman’s positivity on the closed cone from AlgebraicModuliForArithmeticGeometryPartII §1.7(iii).

*Needs:* §§1.1–1.2.

### 1.4 The topology of formal parameters

Develop completed tensor products with finite-dimensional graded vector spaces, the coefficientwise extension of the continuous divisor derivations, and
`R_X = MvPowerSeries (Fin (N+1)) Λ_X`. Give it the product topology on the parameter
coefficients using Mathlib’s `MvPowerSeries.WithPiTopology`
(`Mathlib/RingTheory/MvPowerSeries/PiTopology.lean`) and the period topology on `Λ_X`.

- Use Mathlib's continuous coefficient maps. Prove continuity of formal differentiation
  and of substitution by series with zero parameter constant term over the nondiscrete
  Novikov ring. Mathlib's `continuous_subst` assumes discrete coefficients, so prove the
  comparison using the finite coefficient formulas and the period topology.
- Extend the Novikov derivations coefficientwise and prove continuity of exponential translation
  in divisor variables.
- Invert a formal matrix whose parameter constant term is invertible.

*Needs:* §§1.2–1.3, Mathlib formal power series and Tau Ceti divisor derivations.

**Checks.**

- Setting all parameters to zero gives back `Λ_X`.
- The coefficient of `t^m` in the inverse of `1 − Q^β t` is `Q^(mβ)`.
- On the projective line, `δ_H(Q² t_H³) = 2Q² t_H³`.

### Examples

**Checks.**

- On the projective line the effective lattice is the nonnegative integers. For the cone generated by (1,m) for m ≥ 0 in the plane, the functional (x,y) ↦ x is positive on generators and vanishes on a nonzero direction of the closed cone. Its bounded slice contains infinitely many lattice points.

### Dependencies

Layer 0, AlgebraicModuliForArithmeticGeometryPartII and Tau Ceti Novikov series.

## Layer 2: moduli stacks of pointed curves

### 2.1 The prestable-curve stack

Using the pointed prestable families from `StableReduction`, define the fppf stack
`Mpre g n` of connected genus-`g`, `n`-pointed prestable curves. Prove effective descent for
objects and arrows, construct the diagonal, and prove that it is an algebraic Artin stack,
smooth and pure of dimension `3g-3+n` over `k`, locally of finite type and
quasi-separated. Use Behrend 1997 (invariants), Prop. 2, pp. 3–4. Étale locally on
any prestable family, choose enough additional disjoint smooth markings to make
it stable. The maps from the supplied stable-curve stacks that forget these
additional markings without contracting components cover `Mpre g n`; with `r`
additional markings they are representable and smooth of relative dimension `r`.
Use these covers and their marked-Isom diagonals to prove algebraicity and the
dimension formula. SchemeAndStackFoundations §4.1 supplies the smooth lifting
criterion, and StableReduction Layers 2–3 supply the curve-family and marking inputs.

**API.**

- Pull back families and markings and give the diagonal by the sheaf of marked isomorphisms.
- Descend objects and arrows for fppf covers and compute the chart dimension.

*Needs:* SchemeAndStackFoundations §§1.18–1.20, 4.1, 4.14–4.15 and
StableReduction Layers 2–3.

**Checks.**

- At the unmarked projective line `Mpre 0 0` has dimension minus three, from its `PGL₂` stabilizer.
- `Mpre 0 3` contains the open point `Mbar 0 3`.
- At a smooth pointed elliptic curve the stack has dimension one.

### 2.2 The stable open locus

In the stable range `2g-2+n > 0`, identify the stable open locus with the supplied
`StableCurves.Mbar g n`. Use its universal curve and forgetting morphism, and
StableReductionPartII's clutching, cotangent lines and boundary comparison.

Source: Behrend 1997 (invariants), Lemma 1.

**API.**

- Restrict a prestable family to the open stable locus.
- Identify the universal curve and the clutching maps on this locus with the supplied ones.

*Needs:* §2.1, SchemeAndStackFoundations §4.15 and
StableReductionPartII §§3.1–3.3, 3.11.

### 2.3 Stabilization

Construct stabilization `Mpre g n → Mbar g n` in the stable range, with its cartesian
comparisons on families and flatness (Behrend 1997 (invariants), Prop. 3). For smoothness and dimension
of the prestable stack use Prop. 2 of the same source.

**API.**

- Contract the unstable components functorially in a family.
- Compare stabilization under base change and on the stable open locus.

*Needs:* §§2.1–2.2, StableReduction §9.2 and
StableReductionPartII §§3.1–3.3, 3.11.

**Checks.**

- A rational curve with two components and markings `1,2` on one and `3` on the other stabilizes by contracting the second component. Its image is the point `Mbar 0 3`.
- A smooth genus-one component with a rational tail carrying the only marking stabilizes to the genus-one component marked at the attachment point. Forgetting that marking leaves unstable type `(1,0)`.
- The rational chain with markings `1,2 | ∅ | 3,4` stabilizes to the boundary point `12|34` of `Mbar 0 4`.

### Examples

**Checks.**

- On the stable locus, stabilization is the identity. The universal three-pointed genus-zero stable curve lies over a point.

### Dependencies

SchemeAndStackFoundations §§1.18–1.20, 4.1, 4.14–4.15, StableReduction
Layers 2–3 and §9.2, and StableReductionPartII §§3.1–3.3, 3.11.

## Layer 3: the moduli stack of stable maps

### 3.1 The stable-map stack

Define the category fibred in groupoids `MbarMap g n X β` over `Sch/k` directly.
An object over `S` is an `n`-pointed prestable family `π : C → S` of genus `g`,
with its ordered disjoint smooth sections and a morphism `f : C → X`, such that
all geometric fibres are stable maps and have the numerical functional `β` of
§1.1. An arrow over `S′ → S` is a cartesian square of source curves compatible
with every section and with `f`; composition and pullback use the supplied
family operations. Prove effective fppf descent of these objects and arrows and
local constancy of the class condition in families. For any prestable-map family,
prove that the locus in the base where the fibres are stable is open by
StableReduction §10.3, using the target polarization. Thus restricting a family
to its stable locus commutes with base change.

Source: Behrend–Manin §2, p. 12, before Lemma 2.2, for class constancy,
Def. 3.2 for stable maps and Def. 3.13 for their stack (arXiv v2 numbering).

**API.**

- Give the objects, arrows and pullbacks of pointed stable maps.
- Compare the class-zero moduli with pointed curves times the target and describe the stability condition on contracted components.

*Needs:* §§1.1, 2.1, SchemeAndStackFoundations §1.18 and
StableReduction Layers 10–11, especially §10.3 for openness of stability.

**Checks.**

- Constant maps in the stable range give `Mbar g n × X`.
- A constant genus-zero map with fewer than three markings has an empty stable-map stack.
- The unmarked genus-zero degree-one stable-map stack of the projective line is a point.

### 3.2 Boundedness and quotient presentation

Choose a projective embedding of `X` and use the polarization from `StableReduction` to prove
boundedness. Construct a Hilbert-scheme parameter space of embedded source curves with maps to
`X`, cut out nodality, marking, class, and stability loci, and identify the quotient by the
change-of-basis linear algebraic group with `MbarMap g n X β`. Prove independence of embedding
and exponent by equivalences satisfying cocycle coherence.

Source: Fulton–Pandharipande §2.3 (boundedness, p. 13), §§3–4 (rigidified parameter space for `ℙ^r`, pp. 14–26), and §5.1 (closed target condition in the proof of Thm. 1, p. 26), for the projective parameter construction.

*Needs:* §3.1, SchemeAndStackFoundations §§1.21, 4.14 and StableReduction Layers 10–11.

### 3.3 Separatedness and properness

Prove that `MbarMap g n X β` is a separated Deligne–Mumford stack of finite type. Prove
the valuative theorem for stable maps: extend a generic stable map after finite DVR
extension and prove uniqueness up to unique isomorphism after common base change.
Use StableReduction Layer 9 and map stabilization in Layer 11, together with the reduction to projective space in Behrend–Manin Cor. 4.8 and the extension argument in Fulton–Pandharipande §4.2, Props. 5–6. Behrend–Manin Thm. 3.14 gives the properness statement. Apply the valuative criterion
for stacks to deduce properness.

The proper unramified diagonal has finite fibres, so the inertia is finite.
Apply Keel–Mori from SchemeAndStackFoundations §1.23 to construct the coarse
moduli algebraic space `MbarMapCoarse g n X β`, with its universal property and
bijection on geometric isomorphism classes. Prove that this space is a projective
scheme over `k` using the polarized quotient construction of §3.2 and the
projectivity argument of Fulton–Pandharipande, Thm. 1 and §§4.1, 4.3, 5.1
(arXiv v2). Carry the construction out over `k` with its chosen projective
embedding and compare it with the source's complex-field case after base change.
Retaining a fixed numerical functional selects an open and closed union of
components of the bounded-degree parameter space, so the projectivity statement
applies to this class convention as well.

*Needs:* §§3.1–3.2, StableReduction Layers 9–11 and
SchemeAndStackFoundations §§1.19–1.20, 1.23, 4.15.

### 3.4 Universal geometry

Construct the universal curve `π`, universal map `f`, ordered sections, evaluation morphisms
`ev_i : MbarMap g n X β → X`, and the morphism to `Mpre g n`. In the pointed-curve stable
range construct `st : MbarMap g n X β → Mbar g n`. Compare all of these with the family-level
constructions in `StableReduction`.

Prove that `MbarMap g n X β → Mpre g n` is representable by algebraic spaces,
hence of Deligne–Mumford type. After fixing the pointed source curve, an
automorphism of a map that is the identity on that curve is the identity.
The relative Isom fibre is therefore a setoid, and the representability criterion
of SchemeAndStackFoundations §1.20 applies to these algebraic stacks.

Source: Behrend–Manin Def. 3.13 and the functoriality in §3.

**API.**

- Pull back the universal curve, sections and map along a map to the moduli stack.
- Compute evaluation by restriction to a section and the curve forgetful map by forgetting the target morphism.

*Needs:* §§2.3, 3.1–3.3, SchemeAndStackFoundations §§1.19–1.20 and
StableReduction Layers 10–11.

**Checks.**

- On `MbarMap 0 1 ℙ¹ 1`, evaluation at the marking is an isomorphism onto `ℙ¹`.
- In class zero in the stable range, the evaluations on `Mbar g n × X` are the projection to `X` and stabilization is the projection to `Mbar g n`.
- On `MbarMap 0 3 ℙ¹ 1`, the three evaluations are birational onto `(ℙ¹)³`. Both spaces have dimension three and the general target triple determines the degree-one map with its marks up to unique isomorphism. Stabilization maps to the point `Mbar 0 3`.

### 3.5 Forgetting and gluing

Construct permutation, forgetting-and-stabilizing, external gluing, and self-gluing morphisms.
External gluing has source
`MbarMap g₁ (I∪{a}) X β₁ ×_X MbarMap g₂ (J∪{b}) X β₂`, using `ev_a` and `ev_b`, and target
class `β₁+β₂`. Self-gluing uses the fibre product of the two node evaluations with the target
diagonal and raises genus by one.

- Identify the gluing presentations of the graph strata, including the action on the chosen
  half-edges. Over the stratum with the prescribed node, the labelled-branch cover has degree
  two for self-gluing. The separating cover has degree two when both marking sets are empty
  and the two genus and class labels agree, and degree one otherwise. Include the graph
  automorphism factors on the stack.
- Prove properness and compatibility with base change, repeated gluing and forgetting. See
  Behrend–Manin Defs. 1.1–1.12 (pp. 4–10) for graphs, Props. 2.4–2.5 (pp. 12–13)
  for gluing curves, and Thm. 3.6 (p. 16) for the induced maps.

*Needs:* §3.4 and StableReduction Layers 10–11.

**Checks.**

- Self-gluing the last two markings of `MbarMap 0 3 X 0 ≅ X` gives the constant-map boundary in `MbarMap 1 1 X 0`, of generic stack degree two.
- External gluing in class zero with partition `12|34` identifies `X` with the corresponding closed boundary in `Mbar 0 4 × X`, of degree one.
- Gluing the markings of the two factors of `MbarMap 1 1 X 0 ×_X MbarMap 1 1 X 0` gives the genus-two separating boundary of class zero. The map has generic degree two from ordering the elliptic components.

### Examples

**Checks.**

- A stable degree-one map to the projective line is an isomorphism on its degree-one component. A constant map is stable exactly when its pointed source is stable.

### Dependencies

Layers 0–2 and StableReduction Layers 9–11.

## Layer 4: the stable-map obstruction theory and virtual class

### 4.1 The relative obstruction complex

Set `M = MbarMap g n X β` and `𝔅 = Mpre g n`, with the universal prestable
curve `𝒞 → 𝔅`. Use §3.4 to identify the universal curve on `M` with
`𝒞 ×_𝔅 M` and to verify that `M → 𝔅` is of Deligne–Mumford type. The family
is prestable on scheme charts, and §3.3 gives the finite-type separated
Deligne–Mumford source required by VirtualFundamentalClassPartII §9.1.

Prove that the universal map makes `M` a `RelativeSpaceOfMaps` in the sense
of that section. For a square-zero extension `T → T̄` over `𝔅`, extensions of
`T → M` correspond to extensions of its map `C_T → X` on the fixed extended
curve `C_T̄`. Stability extends because it is an open condition and a nilpotent
thickening has the same geometric fibres; the functional `β` is preserved for
the same reason. This verifies the supplier's infinitesimal mapping property.

Apply VirtualFundamentalClassPartII §§9.2–9.3 to obtain

```text
E = (Rπ_* f^*T_X)∨  ──→  L_(MbarMap/Mpre).
```

Use its derived pushforward, duality and base-change comparisons. The target is
the full relative cotangent complex. Its construction gives the `H⁰`
isomorphism and `H⁻¹` epimorphism, perfect amplitude `[−1,0]`, and obstruction
sheaf `R¹π_*f^*T_X`.

Source: VirtualFundamentalClassPartII §§9.1–9.3 and Behrend 1997 (invariants),
“The Virtual Fundamental Classes”, pp. 5–7.

**API.**

- Give the map from the dual universal pushforward to the relative cotangent complex.
- Compute its pullback in a family and identify the tangent and obstruction sheaves.

*Needs:* §§2.1, 3.1, 3.3–3.4 and VirtualFundamentalClassPartII §§9.1–9.3.

**Checks.**

- A genus-zero degree-one map to `ℙ¹` has relative deformation complex `H⁰(𝒪(2))` of rank three in degree zero.
- At a genus-one constant map to an elliptic curve, the two cohomology spaces of `Rπ_*f^*T_X` each have rank one.
- At a genus-two constant map to a curve, the cohomology of the displayed pushforward has ranks one and two, giving virtual rank `−1`.

### 4.2 Global resolution

Use the stable-map polarization
`ω_π(Σs_i) ⊗ f^*A^{⊗3}` from StableReduction Layer 10, for an ample target
line bundle `A`. Its degree is positive on every component of every stable
fibre, so it meets the relative ampleness hypothesis of
VirtualFundamentalClassPartII §9.4. Apply that section to obtain a global
two-term vector-bundle resolution of `E`, with its supplied base-change
comparisons (Behrend 1997 (invariants), Prop. 5).

For comparison with VirtualFundamentalClass §7.3, construct the quotient of a
quasi-projective parameter scheme from §3.2 with an ample linearized line
bundle, and deduce the resolution property of the stable-map stack. Identify
the virtual class formed from the supplied resolution with that roadmap's
resolution-independent class through VirtualFundamentalClassPartII §6.2.

*Needs:* §§3.2, 4.1, StableReduction Layer 10, AlgebraicVectorBundles L1A–L2B,
VirtualFundamentalClass §7.3 and VirtualFundamentalClassPartII §§6.2, 9.4.

### 4.3 Construction and virtual dimension

Specialize VirtualFundamentalClassPartII §§6.2, 9.5 to the relative obstruction
theory of §4.1 and the resolution of §4.2, over the smooth pure-dimensional
base `Mpre g n` of dimension `3g-3+n`. The morphism is of Deligne–Mumford
type by §3.4. Identify `rk E = d(1-g)+c₁(T_X)·β` using the supplied
Riemann–Roch formula. Define `[MbarMap g n X β]vir` to be the resulting
relative virtual class on `MbarMap g n X β`, and prove that its dimension is

```text
vdim = (1-g)(d-3) + n + c₁(T_X)·β.
```

Prove independence from the projective embedding, quotient presentation, resolution, and
strict model of every 2-pullback.

Source: Behrend 1997 (invariants), pp. 6–7, and
VirtualFundamentalClassPartII §§6.2, 9.5.

**API.**

- Form the relative virtual class over the pure-dimensional prestable stack and
  compare it with the class of VirtualFundamentalClass §9.2 using §4.2.
- Track the dimension shift by relative rank and compare global resolutions.

*Needs:* §§2.1, 3.4, 4.1–4.2, VirtualFundamentalClass §9.2 and
VirtualFundamentalClassPartII §§6.2, 9.5.

**Checks.**

- For an elliptic curve `E`, the class-zero genus-one one-marked virtual class is `−λ₁ ∩ [Mbar 1 1 × E]`. A point insertion gives `−1/24` while the ordinary fundamental class has dimension two and the virtual class dimension one.
- `MbarMap 0 0 ℙ² 1` is the dual plane. Its virtual dimension is `−1+3=2` and its virtual class is its fundamental class.
- For a threefold with `c₁=0` and no markings, the virtual dimension is zero for all genera and classes. At genus two and class zero the stack `Mbar 2 0 × X` has dimension six.

### 4.4 Point target and class zero

Identify the virtual class for `X = Spec k` with the ordinary fundamental class of
`Mbar g n` in the stable range. For `β = 0`, identify the stable-map stack with
`Mbar g n × X` and compute its obstruction theory and virtual class, including the genus-zero
specialization used by the classical product.

Source: Kontsevich–Manin 1998 §1.4, eq. (5).

*Needs:* §§2.2, 3.1, 4.1–4.3.

### 4.5 Virtual compatibility

Prove compatibility of obstruction theories under products of targets, permutation and
forgetting of markings, and external and self-gluing. Apply the compatible-pullback and product
theorems from `VirtualFundamentalClass` for flat pullback and diagonal Gysin. For the
product of targets use the proper comparison map `h` from maps to the product to the
fibre product of the two factor moduli over the common stabilized-curve stack. In the
stable graph formulation, prove `h_*[maps to X × Y]vir = Δ^!([maps to X]vir ×
[maps to Y]vir)`, where `Δ` is the common curve diagonal. Sum over all product classes
projecting to the indicated pair when passing to the invariants.

After field extension, assemble the stack of a fixed functional as the union of all
strata with that functional. Prove that the sum of their virtual classes is the
flat pullback of the original one.

Source: Behrend 1997 (invariants), Thm. 6, Lemma 7 and Props. 8–9,
“Checking the Axioms”, pp. 7–15, and Behrend 1999 (product), Thm. 1.

*Needs:* §§3.5, 4.1–4.4 and VirtualFundamentalClass Layers 8–9.

### Examples

**Checks.**

- For the point target the relative obstruction complex is zero. The constant genus-zero three-point virtual class is the ordinary fundamental class of the target.

### Dependencies

Layers 2–3, VirtualFundamentalClass Layers 2, 3 and 6–9,
VirtualFundamentalClassPartII §§6.2, 9.1–9.5, AlgebraicVectorBundles L1A–L2B
and StableReduction Layer 10.

## Layer 5: tautological classes, Gromov–Witten classes, and invariants

### 5.1 Cotangent lines

Construct `L_i = s_i^*ω_π` and `ψ_i = c₁(L_i)` on the stable-map stack. Prove base change,
permutation, gluing, and forgetting formulas, including the boundary correction to `ψ_i` after
forgetting a mark.

Source: Kontsevich–Manin 1998 §1.1, eqs. (1)–(2).

**API.**

- Pull back the relative dualizing line along a marked section and take its first Chern class.
- Identify its gluing restriction and its correction under forgetting a marking.

*Needs:* §§3.4–3.5 and VirtualFundamentalClass §2.3.

**Checks.**

- For a constant map in the stable range, the cotangent lines pull back from the stable curve.
- On the constant genus-zero three-point stack all cotangent classes vanish.
- The degree of each cotangent class on `Mbar 0 4` is one.

### 5.2 Descendant invariants

For `γ_i ∈ CH^*(X)_ℚ` and `a_i ∈ ℕ`, define

```text
⟨τ_{a₁}(γ₁)…τ_{aₙ}(γₙ)⟩_{g,β}
  = deg ( [MbarMap g n X β]vir · ∏ᵢ ψ_i^{a_i} ev_i^*γ_i ).
```

Define the value to be zero unless the integrand has total codimension `vdim`. Prove
multilinearity, permutation invariance, and compatibility with rational equivalence.

Source: Kontsevich–Manin 1998 §1.1.

**API.**

- Cap the virtual class with evaluation pullbacks and powers of the cotangent lines.
- Take the proper degree in virtual dimension zero and impose the dimension rule for the resulting scalar.

*Needs:* §§3.4, 4.3, 5.1 and VirtualFundamentalClass §§2.2–2.5.

**Checks.**

- On the projective line, the degree-one genus-zero two-point invariant of two point classes is one.
- On the point target, the genus-one one-point descendant with exponent one is `1/24`.
- For the genus-zero three-point invariant in class zero, a total codimension different from `dim X` gives zero.

### 5.3 Numerical descent

Apply Layer 0's projection-formula criterion to prove that each insertion factors through
numerical equivalence. Export the invariant as a multilinear map on `H_X`, while retaining the
rational-Chow definition used in geometric proofs.

Source: VirtualFundamentalClass §2.5 for the projection formula.

*Needs:* §§0.2, 5.2.

### 5.4 Ancestors and stabilized classes

When `2g-2+n > 0`, define the Gromov–Witten class
`st_*(∏ ev_i^*γ_i ∩ [MbarMap]vir)` in `CH^*(Mbar g n)_ℚ`, with the dimension shift stated
explicitly: insertions of total codimension `c` give codimension
`c+d(g-1)-c₁(T_X)·β` on `Mbar g n`. Prove that taking its degree after multiplying by
monomials in the stable-curve cotangent classes recovers the ancestor invariant, with
insertions `st^*ψ_i^curve`. Construct descendant classes by including the stable-map powers
`ψ_i^(a_i)` inside the pushforward. Their codimension increases by `Σ_i a_i` and their degree
is the descendant invariant. Prove the comparison after capping with the virtual class:

```text
(ψ_i − st^*ψ_i^curve) ∩ [MbarMap g n X β]vir
  = Σ_(β₁+β₂=β, β₁≠0) ι_* Δ_X^!(
      [MbarMap 0 {i,•} X β₁]vir ×
      [MbarMap g (([n]∖{i})∪{•}) X β₂]vir).
```

Here `ι` glues the two node markings using §3.5 and the coefficient of each labeled
splitting is one. Prove the identity by virtual gluing and use it to compare correlators
as in Kontsevich–Manin 1998, Thm. 1.2 (p. 2). The comparison of the cotangent lines can
vanish on an entire excess-dimensional component: for degree-three maps to `ℙ²`
with a contracted elliptic component and the marking on the rational tail, the locus
has dimension eleven and the virtual dimension is ten.

**API.**

- Push forward the primary class along stabilization and pull ancestor lines back from stable curves.
- Compare ancestor and descendant insertions using the virtual gluing class of the contracted rational tail.

*Needs:* §§2.3, 3.4–3.5, 4.5, 5.1–5.2.

**Checks.**

- For the point target, the primary class with all unit insertions is the unit of `CH^*(Mbar g n)_ℚ`. For degree one on `ℙ¹`, three point insertions give the unit on `Mbar 0 3`.
- On `ℙ¹` in degree one, the comparison with insertions `τ₁(H), H, 1` gives descendant minus ancestor `1−0=1`. The glued term has two-point degree-one value one and three-point degree-zero value one, paired by the `H,1` entry of the inverse metric.
- For an elliptic target in genus one and class zero, the single point insertion gives the stabilized class `−λ₁` on `Mbar 1 1`. It has codimension one and degree `−1/24`.

### 5.5 Basic formulas

Prove vanishing by virtual dimension, the degree-zero formula, the point-target formula,
symmetry, and the product formula for targets (Behrend, *The product formula for Gromov–Witten invariants*, Thm. 1 for the virtual pushforward and Thm. 9 for the primary operations). Include the stack multiplicities in every
pushforward and degree calculation.

*Needs:* §§4.4–4.5, 5.2–5.4.

### Examples

**Checks.**

- For degree one maps to the projective line, the descendant with insertions τ₁(H), H, 1 has value one by the string equation, while its corresponding ancestor vanishes on the three-pointed curve stack.

### Dependencies

Layers 0 and 2–4.

## Layer 6: equations and virtual splitting

### 6.1 String equation

Prove the fundamental-class and **string equations** from the forgetting morphism and the
cotangent-line pullback formula. With `τ_{-1}=0`, the stable formula is

```text
⟨τ₀(1) ∏ᵢ τ_{aᵢ}(γᵢ)⟩_{g,β}
  = Σⱼ ⟨τ_{aⱼ-1}(γⱼ) ∏_{i≠j} τ_{aᵢ}(γᵢ)⟩_{g,β}.
```

When `g=0`, `β=0` and forgetting the extra marking would leave only two markings,
compute the three-point primary term as `deg(γ₁γ₂)`. Positive cotangent powers vanish
on the three-pointed constant-map stack.

Source: Kock §4.3.1, p. 44, and the forgetting formula in Kock, Lemma 1.3.1, p. 12. The primary case is
Kontsevich–Manin 1994, §2.2.3.

*Needs:* §§3.5, 4.5, 5.1–5.2.

### 6.2 Dilaton equation

Assume `β ≠ 0` or `2g-2+n > 0`, so forgetting the extra marking defines
an operation on the stable-map type `(g,n,β)`. Prove the **dilaton equation**
`⟨τ₁(1)∏ᵢτ_{aᵢ}(γᵢ)⟩_{g,β} = (2g-2+n)⟨∏ᵢτ_{aᵢ}(γᵢ)⟩_{g,β}`.

Source: Kock §4.3.1, p. 44, and Kontsevich–Manin 1998, Lemma 1.5.3.

*Needs:* §§3.5, 4.5, 5.1–5.2.

### 6.3 Divisor equation

For a divisor `D ∈ N¹(X)_ℚ`, assume `β ≠ 0` or `2g-2+n > 0`, so the
forgetting morphism has stable-map target type `(g,n,β)`. Prove the **divisor equation**

```text
⟨τ₀(D) ∏ᵢτ_{aᵢ}(γᵢ)⟩_{g,β}
  = (D·β)⟨∏ᵢτ_{aᵢ}(γᵢ)⟩_{g,β}
    + Σⱼ⟨τ_{aⱼ-1}(Dγⱼ)∏_{i≠j}τ_{aᵢ}(γᵢ)⟩_{g,β}.
```

Derive the primary divisor equation and its exponential generating-series form (Kontsevich–Manin 1998, Lemma 1.5.2, eq. (12), and Kontsevich–Manin 1994, 2.2.4 for primaries).

*Needs:* §§1.1, 3.5, 4.5, 5.1–5.3.

**Checks.**

- In genus one and class zero on an elliptic target `E`, the one-point value
  `⟨τ₀(pt)⟩_{1,0} = −1/24` is the value computed in §4.3. Forgetting this
  marking would give the excluded type `(1,0,0)`, so the divisor equation
  cannot be applied to conclude zero from `pt·0 = 0`.
- On `ℙ¹`, `⟨τ₁(1)⟩_{1,0} = χ(ℙ¹)/24 = 1/12` (Kontsevich–Manin 1998,
  eq. (9)). The same excluded target type prevents applying the dilaton
  factor `2g-2+n = 0` here.

### 6.4 Virtual splitting

Prove separating and nonseparating splitting as equalities of Chow correspondences using
refined pullback along the target diagonal and the virtual gluing formula. For compatible
cotangent insertions pull them back to the two sides of the gluing diagram before taking
the Chow classes. See Kontsevich–Manin 1994, §§2.2.6–2.2.7 and 2.3.8.

For a separating clutching map `φ_S`, write `I` for the stabilized primary class of §5.4.
Pair its pullback against an exterior product of complementary Chow classes `c₁ × c₂` on
the two curve factors. Prove the scalar formula

```text
deg(φ_S^* I_{g,n,β}(γ) · (c₁ × c₂))
  = Σ_{β₁+β₂=β} Σ_{e,f} g^{ef}
      deg(I_{g₁,n₁+1,β₁}(γ_{S₁},T_e) · c₁)
      deg(I_{g₂,n₂+1,β₂}(T_f,γ_{S₂}) · c₂).
```

Use Chow lifts of the basis elements only inside the degree pairings. Each component
pushes its evaluation cycle to `X`. The projection formula and the perfect numerical
pairing then give the displayed contraction and independence of the lifts. For
nonseparating gluing use the actual target diagonal; a numerical inverse-metric formula
requires a separate diagonal decomposition in numerical Chow of the product.

**Checks.**

- In class zero on an elliptic target, the component evaluation cycles given by a point
  and the unit pair to one. Two point cycles pair to zero.
- For two points on an elliptic target whose difference is nontorsion, their zero-cycle
  classes differ in rational Chow and give the same degree pairing.
- On the projective line the diagonal pairing matrix in the basis `(1,H)` is its own inverse,
  with off-diagonal entries one and diagonal entries zero.

*Needs:* §§0.1–0.2, 3.5, 4.5, 5.3–5.4.

### 6.5 Genus-zero topological recursion

For `n ≥ 3`, distinguish markings `1,2,3` and let `S` be the remaining markings.
Write `τ_S = ∏_{i∈S} τ_{a_i}(γ_i)`. Prove

```text
⟨τ_{a₁+1}(γ₁) τ_{a₂}(γ₂) τ_{a₃}(γ₃) τ_S⟩_{0,β}
  = Σ_{β₁+β₂=β, S₁⊔S₂=S} Σ_{e,f}
      ⟨τ_{a₁}(γ₁) τ₀(T_e) τ_{S₁}⟩_{0,β₁}
      g^{ef}
      ⟨τ₀(T_f) τ_{a₂}(γ₂) τ_{a₃}(γ₃) τ_{S₂}⟩_{0,β₂}.
```

Set unstable factors to zero. On the stable curve stack use the boundary expression
`ψ₁ = D(1|2,3)` (Kock, *Notes on psi classes*, Lemma 1.5.2, p. 15). Its pullback
and §6.4 supply the terms with `S₁ ≠ ∅`; the cotangent comparison of §5.4 supplies
the positive-class tails with `S₁ = ∅` (Kontsevich–Manin 1998, Thm. 1.2 and Cor. 1.3).
Kock, Prop. 5.4.1 (p. 56), gives the formula for projective homogeneous targets.

**Checks.**

- For the point target with four markings, `∫ψ₁ = 1`. The contribution with `S₁ = {4}`
  is `1·1·1 = 1`; the empty `S₁` term has an unstable first factor.

*Needs:* §§3.5, 5.4, 6.4.

### Examples

**Checks.**

- In class zero on an elliptic curve, self-gluing two markings of the three-point operation gives the self-intersection of the diagonal, which vanishes. Numerical inverse-metric contraction would give twice the point class.

### Dependencies

Layers 2–5.

## Layer 7: the genus-zero potential and WDVV

### 7.1 The genus-zero potential

For a homogeneous basis `(T_a)` and `t = Σ_a t^aT_a`, define the genus-zero potential

```text
F₀(t) = Σ_{β∈NE(X)} Σ_{n≥0} Q^β/n! · ⟨t,…,t⟩_{0,β} ∈ R_X,
```

with constant-map terms of arity below three set to zero. Prove convergence in the coefficientwise Novikov topology of §1.4 and invariance under
a change of homogeneous basis.

Source: Fulton–Pandharipande (45)–(46).

**API.**

- Extract each Novikov and parameter coefficient from genus-zero primary invariants.
- Differentiate coefficientwise and identify the third derivatives with three fixed insertions.

*Needs:* §§1.2–1.4, 5.2–5.3.

**Checks.**

- For a point, the potential is `t³/6` in the unit coordinate.
- At Novikov order zero the potential is the classical triple-intersection cubic.
- For the projective plane, the coefficient of `Q² t_pt⁵/5!` in the degree-two contribution is the conic count one.

### 7.2 WDVV

Use the basis-free virtual splitting formula over the three boundary points of
`Mbar_{0,4} ≅ ℙ¹`, followed by an outgoing evaluation pushforward, to prove associativity of
the resulting correspondence-valued genus-zero operation. Pass to numerical equivalence and
the perfect pairing to deduce the coefficientwise WDVV identity

```text
Σ_{e,f} F_{abe} g^{ef} F_{fcd}
  = Σ_{e,f} F_{ace} g^{ef} F_{fbd},
```

where `F_{abc} = ∂_a∂_b∂_cF₀`. Prove equality in the completed ring by checking every
Novikov and parameter coefficient; formal rearrangement of an unproved infinite sum is not a
proof.

Source: Fulton–Pandharipande (50)–(52) and the proof of Thm. 4.

*Needs:* §§6.4, 7.1.

### 7.3 Potential identities

Express string, divisor, and grading equations for `F₀`. Separate the classically cubic
degree-zero term, and prove that third derivatives eliminate the convention-dependent constant,
linear, and quadratic terms.

Source: the descendant and primary equations in §§6.1–6.3.

*Needs:* §§6.1–6.3, 7.1.

### Examples

**Checks.**

- At class zero the cubic potential is given by the classical triple intersection pairing. For the projective plane, the degree-two WDVV coefficient gives the conic count `N₂ = 1`.

### Dependencies

Layers 0–1 and 5–6.

## Layer 8: small and big quantum cohomology

### 8.1 Small product and pairing

First define the small product in rational Chow theory by the outgoing evaluation pushforward

```text
a ⋆small b = Σ_β Q^β (ev₃)_*(ev₁^*a · ev₂^*b ∩ [MbarMap 0 3 X β]vir).
```

Prove that this descends in both inputs and in its output to numerical equivalence, and prove
the characterizing identity
`(a ⋆small b,c)=Σ_βQ^β⟨a,b,c⟩_{0,β}`. Prove continuity, `Λ_X`-bilinearity, grading,
commutativity, the Frobenius identity, and that `1_X` is its unit.

Under field extension with a finer curve lattice, apply the continuous ring map
`NovikovSeries.mapRingHom` for restriction of curve functionals to ground-field divisors. On classes pulled
back from the ground field, identify the resulting product with the base change of
the product above, by §4.5 and flat base change for proper pushforward.

Source: Fulton–Pandharipande §10, (65)–(66), p. 47. Equation (65) restricts
the parameters to the unit and divisor directions. Equation (66) retains the
divisor parameters through `q_i = e^{y_i}`. Interpret its monomial
`∏ᵢ q_i^{∫_β T_i}` as `Q^β` for the three-point product over `Λ_X`.

**API.**

- Compute the product by outgoing evaluation and descend it to numerical Chow.
- Pair the output with a third class and identify the result with the Novikov sum of three-point invariants.

*Needs:* §§0.1–0.2, 1.2, 4.5, 5.3, 6.1.

**Checks.**

- For a point, the small product is ordinary multiplication.
- On the projective line, `H ⋆small H = Q·1` for the point class `H`.
- On projective space of dimension `r`, the `r+1` power of the hyperplane class is `Q·1`.

### 8.2 Small associativity

Prove associativity of `⋆small` from the basis-free four-point WDVV correspondence. Prove that its
Novikov-order-zero specialization is the ordinary product on `H_X`. Define
`QH^*small(X) = (H_X ⊗ Λ_X, ⋆small)` and prove independence from basis and ample filtration.

Source: Fulton–Pandharipande Thm. 4, associativity proof.

*Needs:* §§4.4, 7.2, 8.1.

### 8.3 The big product

Define the big product first by the analogous outgoing evaluation pushforward with any number
of additional insertions of `t`. Prove convergence and descent to numerical equivalence, then
prove its equivalent coordinate characterization:

```text
a ⋆t b = Σ_{β,n} Q^β/n! · (ev_{n+3})_*
  (ev₁^*a · ev₂^*b · ∏_{i=3}^{n+2} ev_i^*t ∩ [MbarMap 0 (n+3) X β]vir),

(T_a ⋆t T_b, T_c) = ∂_a∂_b∂_c F₀(t).
```

Extend it continuously and `R_X`-bilinearly to `H_X ⊗ R_X`. Prove commutativity, the Frobenius
identity, the unit property from the string equation, and associativity from the full formal
WDVV equation. Define `QH^*big(X)` and prove that evaluation at `t=0` is the small quantum
product. See Fulton–Pandharipande (48)–(49) and Thm. 4 for the homogeneous-target case.

**API.**

- Evaluate the outgoing pushforward with formal insertions and extend it continuously over `R_X`.
- Recover structure constants from third derivatives and specialize the product at `t=0`.

*Needs:* §§1.4, 6.1, 7.1–7.2, 8.1.

**Checks.**

- For the point, `1 ⋆_t 1 = 1` at every parameter value, since `∂_t³(t³/6)=1`.
- The unit coordinate leaves the multiplication operators unchanged.
- For the projective line on the divisor slice, `H ⋆t H = Q exp(t_H)·1`.

### 8.4 Naturality and grading

Prove coordinate invariance under linear changes of homogeneous basis and functoriality under
isomorphisms of targets. Give a parameter `t^a` degree `2 − deg T_a`. With `deg Q^β = 2c₁(T_X)·β` both products
are homogeneous of degree zero, coefficient by coefficient. If Novikov monomials are
assigned degree zero, the grading is by `ℤ/(2N_X ℤ)`, where `N_X ℤ` is the subgroup
generated by the Chern numbers `c₁(T_X)·β`. This is the integer grading when all such
numbers are zero.

Source: the virtual-dimension formula in §4.3.

*Needs:* §§4.3, 8.1, 8.3.

### Examples

**Checks.**

- For the projective line, the point class squares to the degree-one Novikov monomial. At `Q=0` on the projective plane, `H ⋆small H = H²`.

### Dependencies

Layers 0–1 and 5–7.

## Layer 9: the big quantum connection and flatness

### 9.1 The Dubrovin connection

Let `M_X = H_X ⊗ R_X((z))`. For every continuous coordinate derivation `∂_a`, define
`∇_a = ∂_a + z⁻¹C_a`, where `C_a(s)=T_a⋆_t s`. Prove the connection Leibniz rule,
continuity, and covariance under a change of basis (Iritani Def. 2.2).

**API.**

- Act on sections by differentiation and multiplication, with the Leibniz rule.
- Identify the transformed operators after a linear change of homogeneous basis.

*Needs:* §§1.4, 8.3.

**Checks.**

- For a point, the unit-coordinate operator is `∂_t + z⁻¹`.
- On the projective line at the parameter origin, `∇_H − ∂_H` has matrix `z⁻¹[[0,Q],[1,0]]` in the basis `(1,H)`.
- For the point, `exp(−t/z)` is horizontal. The operator `∂_t − z⁻¹` gives `exp(t/z)` instead.

### 9.2 Curvature and flatness

Compute the curvature before invoking WDVV:

```text
[∇_a,∇_b]
  = z⁻¹(∂_aC_b-∂_bC_a) + z⁻²[C_a,C_b].
```

Prove `∂_aC_b=∂_bC_a` from symmetry of fourth derivatives of `F₀`. Prove
`[C_a,C_b]=0` from commutativity and associativity of `⋆_t`. Conclude that the big quantum
connection is flat. Conversely, for a commutative product, vanishing of the `z⁻²`
coefficient as an endomorphism on every state gives associativity: commute `C_c` and
`C_a` on `b` to identify `(a⋆b)⋆c` with `a⋆(b⋆c)`.

Source: the WDVV identity in §7.2 and Iritani Def. 2.2, p. 7.

*Needs:* §§7.2, 8.3, 9.1.

### 9.3 Flat pairing

Define the `z`-sesquilinear pairing
`S(s₁,s₂) = (s₁(-z),s₂(z))`. Prove
`∂_aS(s₁,s₂)=S(∇_as₁,s₂)+S(s₁,∇_as₂)` using the Frobenius identity. Package the connection,
flat pairing, unit, and multiplication as the formal Frobenius structure attached to `X`.

Source: Iritani, proof of Prop. 2.3.

**API.**

- Extend the pairing by the involution `z ↦ −z` in the first argument.
- Differentiate using the connection in both arguments and prove compatibility with the Frobenius product.

*Needs:* §§8.1, 8.3, 9.1.

**Checks.**

- For the point, the pairing of the normalized horizontal section with itself is one.
- Without the sign involution the same point calculation gives `exp(−2t/z)`.
- On the projective line, `S(∇_H1,1)+S(1,∇_H1) = −z⁻¹+z⁻¹ = 0`. The unsigned pairing gives `2z⁻¹`.

### 9.4 The formal fundamental solution

Extend the connection to `H_X ⊗ Λ_X((z))⟦t⁰,…,tᴺ⟧`, the inverse limit of the Laurent
modules over the finite parameter truncations. Use the Novikov topology coefficientwise,
and allow the lower Laurent bound to depend on the truncation order. In this module solve
the horizontal equations recursively in the parameter degree, with identity constant term.
Use flatness to prove consistency of the recursions and characteristic zero for uniqueness.
The horizontal equation is Iritani (2.8), p. 8. This solution is normalized at `t = 0` over the whole Novikov ring. Iritani Prop. 2.3 instead normalizes at `Q = t = 0` and imposes the additional Novikov-direction equation (2.9).

**API.**

- Evaluate the fundamental matrix at `t=0` and solve its coefficients by parameter degree.
- Obtain all horizontal sections by applying the matrix to constant initial data.

*Needs:* §§1.4, 9.1–9.2.

**Checks.**

- For the point, the `t^m` coefficient of the normalized solution is `(−1)^m z^(−m)/m!`.
- For `ℙ¹`, the coefficient of `t_H` in the normalized matrix is `−z⁻¹[[0,Q],[1,0]]` in the basis `(1,H)`.
- On the unit axis the solution is `exp(−t⁰/z)·id` because multiplication by the unit is the identity.

### Examples

**Checks.**

- For the point target the normalized solution is exp(−t/z). Each truncation in t has a finite pole order.

### Dependencies

Layers 1 and 7–8.

## Layer 10: big and small quantum `D`-modules

### 10.1 The Rees algebra

Define the Rees differential-operator algebra `D_big,z` generated over
`R_X[z]` by symbols `z∂_a`, with relations
`[z∂_a,f]=z∂_a(f)` and `[z∂_a,z∂_b]=0`. Prove its normal-form and continuity properties.

Source: the scaled operators in Iritani Def. 2.2.

**API.**

- Write operators in normal form with coefficient functions on the left.
- Specialize at `z=0` to symbols and at `z=1` to differential operators.

*Needs:* §1.4 and Mathlib `Derivation`.

**Checks.**

- At `z=0` the Rees algebra is commutative.
- At `z=1`, `[∂_a,t^a]=1`.
- In one parameter, `(z∂)² t² = t²(z∂)² + 4zt(z∂) + 2z²` as operators.

### 10.2 The big quantum module

Make `H_X⊗R_X[z]` a left `D_big,z`-module by
`z∂_a·s = z∂_a(s)+T_a⋆_t s`. Prove the relations using flatness. Define this module, together
with its localization at `z`, as the **big quantum `D`-module**, and identify its horizontal
equations with those of the Dubrovin connection. Identify the localized module over
`R_X[z,z⁻¹]`, and its parameter-adic completion over `Λ_X[z,z⁻¹]⟦t⁰,…,tᴺ⟧`, separately.
Map this completion into the Laurent-series solution space of Layer 9. See Iritani Def. 2.2.

**API.**

- Act on sections by the scaled covariant derivatives and check the Rees commutator relations.
- Localize at `z` and compare its parameter completion with the formal horizontal solutions.

*Needs:* §§9.1–9.4, 10.1.

**Checks.**

- For the point target, the action of `z∂_t` is `z∂_t + 1`.
- On the projective line divisor slice, `z∂_H · H = Q exp(t_H)·1`.
- The point's horizontal solution belongs to the parameter completion of the localized module.

### 10.3 The small connection

For `D ∈ N¹(X)_ℚ`, use Layer 1's Novikov derivation `δ_D`. Define the coordinate-free small
connection

```text
∇^small_D = δ_D + z⁻¹(D ⋆small -).
```

Prove `ℚ`-linearity in `D`, the Leibniz rule over `Λ_X`, and
`[∇^small_D,∇^small_E]=0`. The proof uses the divisor equation, not a choice of generators of
the effective cone.

Source: Iritani Def. 2.2, p. 7, the operators `ℏQ_a∂_{Q_a} + p_a∗`.

**API.**

- Assign a commuting operator to each numerical divisor by its Novikov derivation and small multiplication.
- Identify the resulting connection on each divisor coordinate basis.

*Needs:* §§1.2, 6.3, 8.1–8.2.

**Checks.**

- On `ℙ¹`, `∇^small_H(Q·1)=Q·1+z⁻¹Q·H`. Unweighted Novikov differentiation would give `1+z⁻¹Q·H`.
- On `ℙ¹`, `∇^small_H(H)=z⁻¹Q·1`.
- On `ℙ¹×ℙ¹`, with `h₁⋆h₁=Q₁`, both `∇^small_{h₁}∇^small_{h₂}h₁` and `∇^small_{h₂}∇^small_{h₁}h₁` equal `z⁻²Q₁h₂`. The Novikov derivative `δ_{h₂}(Q₁)=0`, while `δ_{h₁}(Q₁)=Q₁`.

### 10.4 The small quantum module

Define the small Rees differential-operator algebra generated by `zδ_D` and the small quantum
`D`-module with action `zδ_D + D⋆small`. Prove independence from a basis of `N¹(X)`.

Source: Iritani Def. 2.2, specialized to Novikov derivations.

**API.**

- Apply the scaled small operators to sections and verify the Rees relations.
- Recover the small connection after inverting `z`.

*Needs:* §§10.1, 10.3.

**Checks.**

- On the projective line, `(zδ_H + H⋆small)(Q·1) = zQ·1 + Q·H`.
- On a Novikov monomial, the commutator of the small operator with multiplication by `Q^β` is multiplication by `z(D·β)Q^β`.
- On the projective line, the operator for the point divisor sends the constant section `1` to `H` and the constant section `H` to `Q·1`.

### 10.5 The divisor slice

For a basis `D_i` of the divisor variables define
`φ : Λ_X → Λ_X⟦t_div⟧` by `Q^β ↦ exp(Σ_i t^i(D_i·β))Q^β`. Prove
`∂_(t^i) φ(f) = φ(δ_(D_i) f)`. Use the divisor equation to identify the divisor restriction
of the big product, connection and Rees module with the pullback of the small ones along
`φ`, using the displayed relation to identify the operators. Prove basis independence.

Source: Iritani §2.1, the remark after (2.5), p. 5, and the paragraph after Def. 2.2, p. 7.

**API.**

- Map a Novikov monomial to its exponential-weighted image and extend continuously.
- Intertwine the divisor derivatives and identify the restricted big connection and module with their pullbacks.

*Needs:* §§1.4, 6.3, 8.3, 10.2–10.4.

**Checks.**

- For the point, the divisor slice has no coordinates.
- For the projective line, `φ(Q²) = e^{2t}Q²`.
- For the same class, `∂_t φ(Q²) = 2e^{2t}Q² = φ(δ_H Q²)`.

### Examples

**Checks.**

- On the divisor slice for the projective line, the first Novikov monomial becomes exp(t)Q and the logarithmic Novikov derivation becomes differentiation in t.

### Dependencies

Layers 1 and 6–9.

## Acceptance criteria and worked examples

- **The point.** For `X = Spec k`, identify stable maps with stable curves, the virtual class
  with `[Mbar g n]`, and descendant invariants with ψ-class intersection numbers. Show that the
  quantum ring is `ℚ`, the big product is constant, and in the unit coordinate the rank-one
  connection is `∂_t+z⁻¹`. Its normalized solution `exp(−t/z)` lies in
  `ℚ((z))⟦t⟧`, with unbounded pole order as the parameter degree increases.
- **Class zero.** For genus zero and `β=0`, compute the three-point invariant as
  `deg_X(a·b·c)`. Verify that the zero-Novikov part of both quantum products is numerical Chow
  multiplication and that WDVV reduces to its associativity.
- **Projective line.** With `H` the point/divisor class, compute
  `QH^*small(ℙ¹) ≅ Λ[H]/(H²-Q)`. Write the two multiplication matrices and check the small
  curvature calculation directly.
- **Projective space.** Prove the degree-one calculation needed for
  `QH^*small(ℙ^r) ≅ Λ[H]/(H^{r+1}-Q)`, including the enumerative transversality or virtual-class
  argument and every dimension constraint (Fulton–Pandharipande §10).
- **Products.** Compare the virtual product formula on exterior-product insertions, using
  the two projections on numerical curve classes to match the Novikov coefficients.
  Work on the exterior-product state subspace, and state the product-class sum on the
  coefficient side. A tensor-product identification of the whole quantum state space
  requires the exterior-product numerical Künneth isomorphism. Check that for an elliptic
  curve the diagonal in the square is outside the exterior-product span.
- **A boundary calculation.** On `Mbar_{0,4}`, compute both sides of one basis-free WDVV
  correspondence by the two splittings `12|34` and `13|24`, including the diagonal Gysin map and
  automorphism factors. Pair its numerical image with a fourth insertion and recover the
  inverse-metric coefficient identity. This test must fail if the gluing fibre product or
  diagonal Gysin map is oriented incorrectly.

## Downstream consumers

Mirror theorems for projective targets use the small product (§8.1), the small connection and
quantum `D`-module (§§10.3–10.4) and the divisor slice (§10.5). Enumerative reconstruction uses
the invariants (§5.2), their equations (§§6.1–6.5) and WDVV (§7.2).

## Scope and ownership

[GromovWittenTheory](../GromovWittenTheory/README.md) owns the symplectic invariants of closed
symplectic manifolds. [AnalyticStableMaps](../AnalyticStableMaps/README.md) owns their analytic
stable-map carrier. The algebraic theory here uses numerical Chow, with comparison to
symplectic invariants outside its scope.

The base field has characteristic zero. The positive-characteristic bounded-class case of
Behrend–Manin Def. 3.13 is outside the scope.

This roadmap constructs ordinary algebraic Gromov–Witten theory for smooth projective varieties
over a characteristic-zero field, with rational numerical Chow state space.
It does not construct Gromov–Witten theory for singular targets, Deligne–Mumford target stacks,
relative pairs, logarithmic maps, quasimaps, stable quotients, or nonprojective targets. It also
does not construct equivariant, reduced, cosection-localized, real, open, K-theoretic, or derived
Gromov–Witten theories.

The quantum structures here are formal over the Novikov completion. Analytic convergence,
semisimplicity, canonical coordinates, Stokes data, integral structures, Givental's symplectic
formalism, reconstruction theorems beyond the stated divisor slice, mirror symmetry, and mirror
theorems are outside this roadmap. The quantum `D`-module is the completed module with Dubrovin
connection defined above; a general theory of algebraic `D`-modules on formal schemes is required
only to the extent explicitly built in Layer 10.

VirtualFundamentalClassPartII owns the general obstruction theory, global
resolution and rank calculation for relative spaces of maps from prestable
curves. This roadmap proves the stable-map instance of its mapping property
and supplies the stable-map polarization, quotient presentation, universal
geometry, gluing comparisons and resulting Gromov–Witten operations.

### Suggested homes

- `TauCeti/AlgebraicGeometry/Moduli/Curves/` for the prestable-curve stack and its comparison with stable curves;
- `TauCeti/AlgebraicGeometry/Moduli/StableMaps/` for the stable-map stack, universal curve,
  evaluation and clutching morphisms, and its obstruction theory;
- `TauCeti/AlgebraicGeometry/GromovWitten/` for tautological classes, Gromov–Witten classes and
  invariants, their equations, and WDVV;
- `TauCeti/AlgebraicGeometry/QuantumCohomology/` for Novikov rings, small and big products,
  Dubrovin connections, and quantum `D`-modules.

General moduli-stack, intersection-theoretic, formal-power-series, connection, and differential-
operator constructions belong in shared directories rather than under their first example.

## Exact supplier contracts

### From Mathlib

Use `MvPowerSeries.WithPiTopology` for the product topology and `LaurentSeries` for
Laurent expansions in the connection parameter.

Use `MvPowerSeries.WithPiTopology.continuous_coeff`, `MvPowerSeries.pderiv`,
`MvPowerSeries.subst` with `hasSubst_of_constantCoeff_zero`, and
`MvPowerSeries.isUnit_iff_constantCoeff`. Use `Derivation` for the algebraic derivations.
Use Mathlib's commutative algebra, finite-rank lattices and topological-ring APIs.

### From Tau Ceti

Use `PrestableMap`, its evaluation and degree maps, scheme-level `Chow.ChowGroup` and
`LineBundleClass.IsAmple`. For §§3.1 and 3.4–3.5, use
`TauCeti.DualGraph.DegreeDecoration.IsStable`, `isStable_iff_weightedLogCanonicalDegree_pos`,
`DegreeDecoration.clutch`, `DegreeDecoration.selfClutch`, `DegreeDecoration.StabilizationStep`
and `exists_iso_of_reflTransGen_of_isStable` from
`TauCeti/AlgebraicGeometry/Curves/StableMaps/DualGraph/`, and
`PrestableMap.IsContractedComponent` from `StableMaps/Contracted.lean`. Specialize `TauCeti.NovikovSeries`, its commutative ring structure,
`single_mul_single`, `periodFiltration`, topological ring and completeness instances, and
`degreeDerivation` with `continuous_degreeDerivation`.

For the field-extension comparisons of §§4.5 and 8.1, the map
`NE(X_K) → NE(X)` restricts curve functionals to the ground-field divisors and
preserves the period for the pulled-back ample class. Use `NovikovSeries.mapRingHom`
and `NovikovSeries.continuous_mapRingHom` with period scale one. Use
`NovikovSeries.rescaleContinuousAlgEquiv` to rescale the period by a positive
constant in §1.2. In §8.4 use `NovikovSeries.gradeBy` and
`NovikovSeries.gradeBy.gradedMonoid` for the degree `β ↦ 2c₁(T_X)·β`.

### From other Tau Ceti roadmaps

- [SchemeAndStackFoundations](../SchemeAndStackFoundations/README.md) Layer 1 supplies the
  stack carriers and descent. Sections 4.14–4.15 supply Hilbert, Quot, Hom and Isom schemes,
  the stable pointed-curve stack `StableCurves.Mbar`, its universal curve, forgetting morphism,
  and smooth proper Deligne–Mumford geometry. Use §§1.18–1.21 for stack descent,
  representability, quotients, and the Deligne–Mumford and valuative properness criteria;
  §1.23 supplies Keel–Mori coarse moduli spaces and §4.1 the smooth lifting criterion.
  Layer 5 supplies scheme intersection theory.
- [StableReduction](../StableReduction/README.md) Layer 9 supplies stable reduction for pointed
  curves and Layers 10–11 supply families of maps, the polarizations and stabilization of
  pointed maps. Layer 3 of this roadmap (§3.3) proves the valuative theorem
  for stable maps from these inputs.
- [StableReductionPartII](../StableReductionPartII/README.md) §§3.1–3.3
  and 3.11 supply stable-curve clutching, cotangent lines and their forgetting formula.
- [MotivesAndAlgebraicCycles](../MotivesAndAlgebraicCycles/README.md) §§0.5
  and 3.1 supply the rational numerical Chow ring, operations and finite dimensionality.
- [AlgebraicModuliForArithmeticGeometryPartII](../AlgebraicModuliForArithmeticGeometryPartII/README.md) §§1.1–1.2, 1.4 and 1.7(iii) supply the numerical
  divisor lattice, numerical curve space, closed effective cone and Kleiman's criterion.
- [VirtualFundamentalClass](../VirtualFundamentalClass/README.md) Layers 2, 3 and 6–9 supply
  rational stack Chow and refined Gysin operations, the relative cotangent complex, obstruction
  theories and the absolute and relative virtual classes and functoriality.
- [VirtualFundamentalClassPartII](../VirtualFundamentalClassPartII/README.md)
  §9.1 defines `RelativeSpaceOfMaps`. Sections 9.2–9.5 supply derived pushforward
  and duality on prestable families, the obstruction theory into the full relative
  cotangent complex, its global two-term resolution under a relative polarization,
  and the rank and virtual-dimension formulas. Section 6.2 forms the class and
  compares it with VirtualFundamentalClass on a separated stack with the resolution
  property. Layer 4 specializes these constructions to stable maps.
- [AlgebraicVectorBundles](../AlgebraicVectorBundles/README.md) L1A–L2B supply vector bundles
  and their geometric and sheaf comparisons. [DerivedModuleAlgebra](../DerivedModuleAlgebra/README.md)
  §§0.4 and 0.25 supply the ring cotangent complex and the square-zero obstruction theory.
  [EnhancedDerivedSheaves](../EnhancedDerivedSheaves/README.md) §0.3 and E1.8 supply derived
  tensor and Hom and perfect complexes.

## References

Source locators for Behrend 1997 (invariants) follow arXiv
alg-geom/9601011v1. Behrend 1999 (product) follows arXiv alg-geom/9710014v1.
Behrend–Manin numbering and pages follow arXiv alg-geom/9506023v2, and
Fulton–Pandharipande numbering and pages follow arXiv alg-geom/9608011v2.

- **Behrend 1999 (product).** K. Behrend,
  [*The product formula for Gromov–Witten invariants*](https://arxiv.org/abs/alg-geom/9710014v1),
  J. Algebraic Geom. 8 (1999), no. 3, 529–541, Theorems 1 and 9.
- J. Kock, [*Notes on psi classes*](https://mat.uab.cat/~kock/GW/notes/psi-notes.pdf), §1.4 for string and §5.4 for stable-map genus-zero recursion.

- M. Kontsevich and Yu. Manin,
  [*Relations between the correlators of the topological sigma-model coupled to gravity*](https://arxiv.org/abs/alg-geom/9708024v1),
  Comm. Math. Phys. 196 (1998), 385–398, cited as Kontsevich–Manin 1998,
  for the ancestor and descendant comparison and genus-zero recursion.
  Its section, theorem and page locators follow arXiv v1.

- K. Behrend and Yu. Manin,
  [*Stacks of stable maps and Gromov–Witten invariants*](https://arxiv.org/abs/alg-geom/9506023v2),
  Duke Math. J. 85 (1996), 1–60, for stable-map stacks, decorated graphs, evaluation, gluing, and
  the axiomatic structure of the invariants.
- **Behrend 1997 (invariants).** K. Behrend,
  [*Gromov–Witten invariants in algebraic geometry*](https://arxiv.org/abs/alg-geom/9601011v1),
  Invent. Math. 127 (1997), 601–617, for the stable-map obstruction theory and virtual
  fundamental class in arbitrary genus.
- K. Behrend and B. Fantechi,
  [*The intrinsic normal cone*](https://arxiv.org/abs/alg-geom/9601010), Invent. Math. 128
  (1997), 45–88, for perfect obstruction theories, virtual classes, and their functoriality.
- W. Fulton and R. Pandharipande,
  [*Notes on stable maps and quantum cohomology*](https://arxiv.org/abs/alg-geom/9608011v2),
  Proc. Sympos. Pure Math. 62 (1997), Part 2, 45–96, for the projective construction of stable-map
  moduli, Gromov–Witten invariants, WDVV, and small and big quantum products.
- M. Kontsevich and Yu. Manin,
  [*Gromov–Witten classes, quantum cohomology, and enumerative geometry*](https://arxiv.org/abs/hep-th/9402147),
  Comm. Math. Phys. 164 (1994), 525–562, for the axioms, splitting formulas, reconstruction, and
  the WDVV equations.
- B. Dubrovin,
  [*Geometry of 2D topological field theories*](https://arxiv.org/abs/hep-th/9407018), in
  *Integrable Systems and Quantum Groups*, Lecture Notes in Math. 1620, Springer, 1996, for
  Frobenius manifolds and the flat Dubrovin connection.
- H. Iritani,
  [*Quantum D-modules and generalized mirror transformations*](https://arxiv.org/abs/math/0411111),
  Topology 47 (2008), 225–276, for the small and big quantum `D`-module conventions and their
  divisor-slice relationship.
- W. Fulton, *Intersection Theory*, 2nd ed., Springer, 1998, for Chow groups, numerical
  equivalence, refined diagonal pullbacks, and intersection pairings.
