# Roadmap: Weak stability conditions on triangulated categories

**Summary.** Let `C` be a triangulated category with a class map `v : K₀(C) → Λ` to a free abelian
group of finite rank. A *weak pre-stability condition* is the analogue of a pre-stability condition
in which the central charge may vanish on nonzero objects of phase 1. The basic example is slope
stability of coherent sheaves on a polarized variety of dimension at least two: sheaves supported in
codimension at least two have charge zero.

The headline theorem tilts a weak stability condition at a slope `b`. Suppose the zero-charge part
of the heart is a Noetherian torsion subcategory and the *tilting property* holds. Then the tilted
heart, with central charge `Z/(i − b)`, carries a weak pre-stability condition whose zero-charge
part is again Noetherian torsion, and the support property passes to it. Tilting slope stability
gives the hearts on which tilt stability is defined; on a smooth projective surface in
characteristic 0, the Bogomolov–Gieseker inequality makes tilt stability a stability condition. On
a threefold that satisfies the Bayer–Macrì–Toda inequality, tilting tilt stability gives the hearts
of stability conditions.

The roadmap builds on BridgelandStability, which supplies slicings, pre-stability conditions, the
support property, and the tilted heart with its boundedness. It also builds on
EtaleDualityAndPerverseSheaves, which supplies the heart of a t-structure with its cohomology,
torsion theories, and the tilt of a t-structure along a torsion theory. Three roadmaps are planned
downstream: GeometricStabilityConditions, to build slope stability and tilt stability on this
theory; StabilityConditionsOnThreefolds, to build the second tilt on it; and
StabilityConditionsInFamilies, to take from it the absolute theory behind its relative tilt.

Layer 0 treats weak stability functions on an abelian category: slopes, the zero-charge
subcategory, Harder–Narasimhan filtrations and the torsion pair at a slope. Layer 1 defines weak
pre-stability conditions and identifies them with hearts that carry a weak stability function with
the Harder–Narasimhan property. Layer 2 adds Noetherian torsion subcategories, the support property,
a comparison of the variants of the definition in the literature, and the topology. Layer 3 states
the tilting property, proves the tilting theorem, and identifies the tilt with the action of `ℂ`
when no nonzero object has charge zero.

## Conventions

These choices are part of the specification. Sources are cited by their short names in the
References, and their numbering is that of the arXiv versions listed there.

The conventions of BridgelandStability hold: the heart of a slicing is `P((0, 1])`; the class map
is `v : TriangulatedK0 C →+ Λ` with `Λ` free of finite rank and `[EssentiallySmall.{w} C]`; the
central charge is `Z : Λ →+ ℂ`, with `Z(E) = Z(v[E])`; Harder–Narasimhan filtrations have nonzero
factors; the support property is the quadratic one. In addition:

- **W1.** A weak stability function takes nonzero objects to `ℍ ∪ {0} = {z : Im z > 0} ∪ ℝ_{≤0}`,
  where `ℍ` is the half-plane of BridgelandStability Convention 9 (BLMNPS Definition 14.2).
- **W2.** The slope of a nonzero `E` is `μ(E) = −Re Z(E)/Im Z(E)` when `Im Z(E) > 0`, and `+∞`
  otherwise. It takes values in `WithTop ℝ` (BLMNPS Definition 14.2).
- **W3.** Slopes and phases correspond by `φ(μ) = 1/2 + arctan(μ)/π`, with `φ(+∞) = 1`;
  equivalently `μ = −cot(πφ)` (PT §2.1).
- **W4.** A nonzero `E` is semistable when `μ(F) ≤ μ(E/F)`, and stable when `μ(F) < μ(E/F)`, for
  every nonzero proper subobject `F` (BLMNPS Definition 14.2; PT Definition 2.1). By §0.1(b),
  semistability is equivalent to `μ(F) ≤ μ(E)` for all such `F` (PT Remark 2.2). Stability is not,
  and semistability cannot be tested on quotients alone (§0.1, Checks).
- **W5.** The tilt at a slope `b ∈ ℝ` has heart `A♯b`, the Happel–Reiten–Smalø tilt of
  BridgelandStability §7.1 at the torsion pair `(T^b, F^b)` of §0.3, and central charge
  `Z_b = Z/(i − b)` (BLMNPS display (14.1) and Proposition 14.16).
- **W6.** A *weak stability condition* is a weak pre-stability condition with the support property
  of BridgelandStability Convention 10, applied to every semistable object, including those of
  charge zero (BLMNPS §14.1, after Lemma 14.8, as in Definition 12.2).

## Layer 0: weak stability functions on abelian categories

### 0.1 Weak stability functions, slopes and the zero-charge subcategory

`A` is an essentially small abelian category. A weak stability function is an additive
`Z : AbelianK0 A →+ ℂ` with `Z[E] ∈ ℍ ∪ {0}` for every nonzero `E` (W1). Define the slope (W2), the
zero-charge subcategory `A⁰ = {E : Z[E] = 0}` (BLMNPS Definition 14.3), and semistable and stable
objects (W4). Prove:

- (a) `A⁰` is a Serre class (`ObjectProperty.IsSerreClass`): it contains `0` and is closed under
  subobjects, quotients and extensions;
- (b) the weak see-saw, for `0 → A → E → B → 0` with `A` and `B` nonzero:
  - `μ(A) ≤ μ(E)` iff `μ(A) ≤ μ(B)`; both imply `μ(E) ≤ μ(B)`, and the converse holds when
    `Z(A) ≠ 0` (compare BMT §3.1);
  - `μ(A) < μ(B)` iff `μ(E) < μ(B)`; `μ(A) < μ(E)` implies both, and the converse holds when
    `Z(B) ≠ 0`;
- (c) every nonzero `E` with `Im Z(E) = 0`, in particular every nonzero object of `A⁰`, is
  semistable of slope `+∞`;
- (d) `Hom(E, F) = 0` for semistable `E` and `F` with `μ(E) > μ(F)`;
- (e) a stability function of BridgelandStability §2.1 is a weak stability function with
  `A⁰ = 0`; its phase is `φ(μ)`, and its semistable objects are those of W4.

*Needs:* BridgelandStability §2.1; Tau Ceti `AbelianK0`, `AbelianK0.of`, `AbelianK0.of_shortExact`;
Mathlib `Subobject`, `ObjectProperty.IsSerreClass`, `Real.arctan`, `WithTop`.

**Checks.**

- `Z = 0` on a nonzero category: `A⁰ = A`, and every nonzero object is semistable of slope `+∞`.
- On finitely generated `k[x]`-modules, `Z = i·rank` is a weak stability function with `A⁰` the
  torsion modules. `Z = dim` on finite-dimensional vector spaces is not one: `Z(k) = 1`.
- With `Z = i·rank`, the sequence `0 → x·k[x] → k[x] → k → 0` has slopes `0, 0, +∞`. So
  `μ(A) < μ(B)` holds while `μ(A) < μ(E)` fails: the strict see-saw has only the form in (b).
- `k[x]` is stable in the sense of W4, but its subobject `x·k[x]` has the slope of `k[x]`.
- `E = k[x] ⊕ k` is not semistable: the subobject `k` has slope `+∞ > 0 = μ(E/k)`. Yet every
  nonzero quotient of `E` has slope at least `0 = μ(E)`.

### 0.2 Harder–Narasimhan filtrations

An HN filtration of `E` is a chain of subobjects `0 = E₀ ⊂ E₁ ⊂ ⋯ ⊂ Eₙ = E` whose factors are
nonzero and semistable with slopes strictly decreasing in `WithTop ℝ` (BLMNPS after Definition 14.3,
as in Definition 12.5). `Z` has the HN property when every nonzero object has one. Prove:

- HN filtrations are unique, so `μ⁺(E)` and `μ⁻(E)` are defined;
- `μ⁺(F) ≤ μ⁺(E)` for a nonzero subobject `F ⊆ E`, and `μ⁻(E/F) ≥ μ⁻(E)` for a nonzero quotient;
- for a stability function, the weak HN filtration is that of BridgelandStability §2.1;
- if `A` is Noetherian and `Im Z` has discrete image in `ℝ`, then `Z` has the HN property (MS
  Remark 4.14, which extends their Proposition 4.10 to weak stability functions; BLMS Remark 2.5
  assumes the image of `Z` discrete in `ℂ`; the proofs of BMT Lemma 3.2.4 and PT Lemma 2.18 use the
  form stated here). The proof follows MS Lemma 4.9 and Proposition 4.10, whose printed proof also
  assumes `−Re Z` discrete (the general case is their Exercise 4.11), with two extra steps. An
  object has a largest subobject with `Im Z = 0`, because `A` is Noetherian: split it off and run
  the convex-hull argument on the quotient. At each vertex, take the largest subobject with that
  charge (their Remark 4.14).

*Needs:* §0.1; BridgelandStability §2.1; Mathlib `IsNoetherianObject`.

**Checks.**

- On finitely generated `k[x]`-modules with `Z = i·rank`, the HN filtration of `M` is
  `0 ⊂ M_tors ⊂ M`, with slopes `+∞ > 0`.
- On the opposite of the category of finitely generated `k[x]`-modules, with `Z = i·rank`, every
  slope is `0` or `+∞`, so a chain of subobjects with strictly increasing slopes has at most two
  steps, and both chain conditions of BridgelandStability §2.1, read with slopes in `WithTop ℝ`,
  hold. Yet `k[x]` has no HN filtration: its zero-charge subobjects `k[x]/(xⁿ)` increase without
  end. So the Noetherian hypothesis cannot be replaced by those chain conditions.

### 0.3 Torsion pairs at a slope

Assume the HN property and fix `b ∈ ℝ`. Prove that `T^b = {E : μ⁻(E) > b}` and
`F^b = {E : μ⁺(E) ≤ b}`, each with `0`, form a torsion pair in the sense of BridgelandStability §7.1
and EtaleDualityAndPerverseSheaves §2.3; that `T^b` and `F^b` are the extension closures of the
semistable objects of slope `> b` and `≤ b`; and that `A⁰ ⊆ T^b` (BLMNPS display (14.1); for slope
stability, BK3 Lemma 6.1).

*Needs:* §0.2; EtaleDualityAndPerverseSheaves §2.3; BridgelandStability §7.1.

**Checks.** For `k[x]`-modules with `Z = i·rank`: if `b ≥ 0` the pair is (torsion modules,
torsion-free modules); if `b < 0` it is (all modules, `0`).

## Layer 1: weak pre-stability conditions

### 1.1 Weak pre-stability conditions

A weak pre-stability condition `σ = (P, Z)` is a slicing `P` of `C` with `Z : Λ →+ ℂ` such that
every nonzero `E ∈ P(φ)` has `Z(E) ∈ ℝ_{>0} · exp(iπφ)` when `φ ∉ ℤ`, and `Z(E) ∈ ℝ_{≥0} · exp(iπφ)`
when `φ ∈ ℤ` (BLMNPS Definition 14.1, with the charge on `Λ` as in BridgelandStability
Convention 8). Its zero-charge part `A⁰(σ)` is the subcategory of objects of `P(1)` with charge
zero. Prove:

- `P(n) ∩ {Z = 0} = A⁰(σ)[n − 1]` for every `n ∈ ℤ`;
- a pre-stability condition of BridgelandStability §2.2 is a weak one with `A⁰ = 0`, and a weak
  one with `A⁰ = 0` is a pre-stability condition.

*Needs:* BridgelandStability §§0.1, 1.2, 2.2.

**Checks.** For `A⁰ ≠ 0` and `Re λ ∉ ℤ`, the pair `(exp(−iπλ) Z, φ ↦ P(φ + Re λ))` given by the
formula of BridgelandStability Convention 11 is not a weak pre-stability condition: for `λ = 1/2`,
`A⁰` lands in the slice of phase `1/2` with charge `0`.

### 1.2 Hearts and weak stability functions

Let `ι : AbelianK0 A ≃+ TriangulatedK0 C` be the isomorphism of BridgelandStability §1.1 for the
heart `A` of a bounded t-structure. Weak pre-stability conditions correspond to pairs of a bounded
t-structure `t` with heart `A` and an additive `Z : Λ →+ ℂ` such that `Z ∘ v ∘ ι` is a weak
stability function on `A` with the HN property (BLMNPS Lemma 14.4, which credits PT §2.1). The
heart of a weak pre-stability condition is `P((0, 1])`, and the semistable objects of `A` of slope
`μ` are the nonzero objects of `P(φ(μ))`. The two constructions are mutually inverse. For
`A⁰ = 0` the correspondence is that of BridgelandStability §2.3. `Suggested.lean` states it as
`exists_equiv_weakHeartPair`, between `WeakPreStabilityCondition` and `WeakHeartPair`.

*Needs:* §§0.1–0.2, 1.1; BridgelandStability §§1.1, 1.2, 2.3.

**Checks.**

- On `Dᵇ` of finite-dimensional vector spaces, with `Λ = ℤ` and `v = dim`: `Z = 0` gives `P(1)`
  equal to the standard heart and `P(φ) = 0` for `φ ∉ ℤ`; a charge with `Z(1) ∈ ℍ` gives the
  pre-stability condition with the standard heart and that charge (§1.1, second bullet).
- With `Λ = ℤ²` and `v = (dim, 0)`, the charges `Z₁(a, b) = i·a` and `Z₂(a, b) = i·a + b` agree on
  the heart, yet give different weak pre-stability conditions. So the pair records `Z` on `Λ`.

## Layer 2: Noetherian torsion and support

### 2.1 Noetherian torsion subcategories

A Noetherian torsion subcategory of `A` is an abelian subcategory `B` that is Noetherian as an
abelian category and such that `(B, B^⊥)` is a torsion pair (BLMNPS Definition 14.6). Prove:

- for a Serre class `B` of `A` (`ObjectProperty.IsSerreClass`), such as `A⁰` (§0.1(a)): `B` is a
  Noetherian torsion subcategory iff every increasing chain of subobjects of an object of `A`, all
  lying in `B`, terminates (BLMNPS Remark 14.7, which assumes only that `B` is extension-closed;
  see Corrections to the sources);
- if `E` is semistable and `E ↠ V` with `V ∈ A⁰`, a nonzero kernel is semistable of the slope of
  `E`;
- if `E` is semistable of slope `μ`, and `0 → E → E′ → V → 0` is exact with `V ∈ A⁰` and
  `Hom(A⁰, E′) = 0`, then `E′` is semistable of slope `μ` (PT Sublemma 2.16);
- BLMNPS Lemma 14.8: let `σ` be a weak pre-stability condition with heart `A`. If `A⁰` is a
  Noetherian torsion subcategory and `Z(Λ) ⊆ ℚ ⊕ iℚ`, then `A` is Noetherian. (Finite generation of
  `Λ` makes the values of `Z` discrete, which the proof uses. BLMNPS credit PT Lemma 2.17; see
  Corrections to the sources.) `Suggested.lean` defines `IsNoetherianTorsion` and states the lemma
  as `isNoetherianObject_of_isNoetherianTorsion`.

*Needs:* §§0.1–0.3, 1.2; EtaleDualityAndPerverseSheaves §2.3; Mathlib `IsNoetherianObject`,
`ObjectProperty.IsSerreClass`.

**Checks.**

- Torsion `k[x]`-modules form a Noetherian torsion subcategory for `Z = i·rank`.
- For representations of the quiver `1 → 2` and `B = add(P₁)`, the chain condition holds, but `S₁`
  has no torsion sequence, so `(B, B^⊥)` is not a torsion pair. `B` is closed under kernels,
  cokernels and extensions, not under quotients.

### 2.2 The support property

With W6, prove:

- (a) `v(E) = 0` for every `E ∈ A⁰` (BLMNPS Remark 14.9);
- (b) for a set `S ⊂ Λ_ℝ`, a quadratic form negative definite on `ker Z_ℝ` and nonnegative on `S`
  exists iff `‖x‖ ≤ K‖Z(x)‖` on `S` for some `K`; so the support property is equivalent to its norm
  form. BridgelandStability §3.1 gives the argument for pre-stability conditions, and it serves any
  `S` (for very weak stability conditions, PT Lemma 2.4);
- (c) for every `m > 0`, the classes `v(E)` of semistable `E` with `|Z(E)| ≤ m` form a finite set
  (BLMNPS Remark 12.3);
- (d) BLMNPS Lemma 14.11: if `A⁰` is a Noetherian torsion subcategory, `μ ∈ WithTop ℝ`, and
  `E₁ ⊂ E₂ ⊂ ⋯ ⊂ E` is an increasing chain of subobjects of a fixed object with `μ(Eᵢ) ≥ μ` for all
  `i`, then the chain terminates;
- (e) for a fixed set `S ⊂ Λ_ℝ`, the charges with the norm form of the support property on `S` form
  an open subset of `Hom(Λ, ℂ)`: if `‖x‖ ≤ K‖Z(x)‖` on `S` and `K‖Z′ − Z‖ < 1`, then
  `‖x‖ ≤ K(1 − K‖Z′ − Z‖)⁻¹‖Z′(x)‖` on `S`. The estimate is elementary; it is the step that keeps
  the support property along a deformation.

*Needs:* §§1.1, 1.2, 2.1; BridgelandStability §3.1; Mathlib `QuadraticForm`.

**Checks.** For `k[x]`-modules with `Λ = ℤ` (rank), `Z(1) = i` and `Q(r) = r²`: `ker Z_ℝ = 0`,
`Q ≥ 0`, and torsion modules have class `0`.

### 2.3 Variants of the definition

The papers this roadmap cites use four versions of the notion. They have the same semistable
objects. They differ in the normalization of the charge, in the definition of stable objects, in
the lattice and in the support property.

- **Charges.** BLMNPS Definition 14.2, BLMS Definition 2.2 and PT Definition 2.1 ask
  `Z(E) ∈ ℍ ∪ {0}` for nonzero `E` in the heart and use the slope of W2. BMS Definition B.1 is
  rotated: `Re Z ≥ 0`, and `Im Z ≥ 0` when `Re Z = 0`, with slope `ν = Im Z / Re Z`. The map
  `Z ↦ iZ` turns BMS's condition into W1 and `ν` into the slope of `iZ`. The heart stays the same,
  and every phase increases by `1/2`.
- **Stable objects.** BLMNPS Definition 14.2 and PT Definition 2.1 compare a subobject with its
  quotient (W4). BLMS Definition 2.3(a) compares a subobject with the whole object and defines
  semistability only. The semistable objects agree (§0.1(b); PT Remark 2.2). Stability defined by
  `μ(F) < μ(E)` differs from W4's (PT Remark 2.2; §0.1, Checks). BLMNPS define only semistability;
  this roadmap takes stability from PT Definition 2.1.
- **Pre-stability.** BLMNPS Definition 14.1 is the slicing form (§1.1). BLMNPS Lemma 14.4 (§1.2)
  identifies it with PT's very weak pre-stability conditions (PT Definition 2.1: a heart and a
  charge with the HN property). BMS Definition B.1 is the same notion on a smooth projective
  threefold, rotated as above. BLMNPS put the charge on `K(D)` and call a condition "with respect to
  `Λ`" when it factors through `v`; BLMS, PT, BMS and this roadmap put it on the lattice.
- **Lattices.** BLMNPS Definition 12.2 and this roadmap allow any `v : K(D) → Λ` with `Λ` free of
  finite rank. BLMS §2 takes `v` surjective. PT allow any `cl : K(D) → Γ` with `Γ` free of finite
  rank. BMS fix `Λ` and `v_H` on the threefold.
- **Support property.** BLMNPS (§14.1) and BLMS Definition 2.3(c) ask for a quadratic form on `Λ_ℝ`
  that is negative definite on `ker Z` and nonnegative on the classes of all semistable objects
  (W6). This forces `v(A⁰) = 0` (§2.2(a)); BMS note the same consequence (Appendix B, footnote 4).
  PT Definition 2.3 asks for the form only on `Γ/Γ₀`, where `Γ₀` is the saturation of the subgroup
  generated by the classes of objects of `A⁰`.
- **Names.** BMS and PT say "very weak" where BLMNPS (§14.1, footnote 3) and BLMS say "weak". PT §2
  present the notion as a variant of Toda's weak stability conditions (Toda 2010, Definition 2.3,
  and in the form of a heart, Definition 2.7), a different notion in which the charge vanishes on no
  nonzero object; this roadmap does not use it.
- **Zero charge in every slice.** Liu Definition 2.2, a slicing form, allows nonzero objects of
  charge zero in every slice. His heart form, Definition 2.5, is BLMS Definition 2.3, and this
  roadmap uses that form.

Prove:

- (a) for surjective `v`, the weak stability conditions of BLMS Definition 2.3 are exactly the weak
  stability conditions of this roadmap;
- (b) PT's very weak pre-stability conditions are exactly the weak pre-stability conditions of
  §1.1, and `(Z, A)` is a very weak stability condition of PT with respect to `(Γ, cl)` iff it is a
  weak stability condition with respect to `(Γ/Γ₀, cl mod Γ₀)`; a weak stability condition has
  `Γ₀ = 0`;
- (c) `Z ↦ iZ`, with phases raised by `1/2`, is a bijection from the very weak stability conditions
  of BMS Definition B.1 (with the support property of BMS Appendix B, footnote 4) to the weak
  stability conditions with respect to `v_H`.

*Needs:* §§0.1, 1.1–1.2, 2.2.

**Checks.** `k[x]` with `Z = i·rank` is semistable in both senses and stable in the sense of W4, but
not in the sense `μ(F) < μ(E)`: `μ(x·k[x]) = μ(k[x])`.

### 2.4 The topology

Give the weak pre-stability conditions with respect to `(Λ, v)` the coarsest topology for which
`σ ↦ Z` and, for every nonzero object `E`, `σ ↦ φ⁺_σ(E)` and `σ ↦ φ⁻_σ(E)` are continuous, with
`Λ →+ ℂ` topologized as in BridgelandStability §4.1 (BMS Appendix B, before Proposition B.2, for
very weak stability conditions on a threefold). PT §2.1 use a finer topology, induced from the
charges and the slicings with Bridgeland's metric. The continuity of tilt stability, for the
planned GeometricStabilityConditions, is BMS Proposition B.2, in the topology of this section.

*Needs:* §1.1; BridgelandStability §§0.2, 4.1.

## Layer 3: tilting

### 3.1 The tilting property

Let `σ` be a weak pre-stability condition with heart `A`. It has the tilting property when `A⁰` is a
Noetherian torsion subcategory, and every `F ∈ A` with `μ⁺(F) < +∞` sits in a short exact sequence
`0 → F → F̃ → F⁰ → 0` with `F⁰ ∈ A⁰` and `Hom(A⁰, F̃[1]) = 0` (BLMNPS Definition 14.12, which states
it for weak stability conditions; the support property is not used). Prove: for such `F`, every
chain `F = F₀ ⊂ F₁ ⊂ F₂ ⊂ ⋯` with `Fᵢ/F ∈ A⁰` and `Hom(A⁰, Fᵢ) = 0` for all `i` terminates (BLMNPS
Remark 14.14, which omits the Hom condition; see Corrections to the sources). Since `μ⁺(F) < +∞`,
the condition is equivalent to `μ⁺(Fᵢ) < +∞`, and it holds when every `Fᵢ` lies in `F^b` for some
`b`. The proof extends `F ↪ F̃` along each `Fᵢ ⊂ Fᵢ₊₁`, with obstruction in `Ext¹(Fᵢ₊₁/Fᵢ, F̃) = 0`.
Each extension is injective, because its kernel lies in `A⁰` and `Hom(A⁰, Fᵢ) = 0`. So the `Fᵢ/F`
form an increasing chain of subobjects of `F⁰`, which terminates because `A⁰` is a Noetherian
torsion subcategory. `Suggested.lean` states the property as `WeakHeartPair.TiltingProperty`.

*Needs:* §§0.2, 1.2, 2.1.

**Checks.**

- Every pre-stability condition has the tilting property, with `F̃ = F`.
- Finitely generated `k[x]`-modules with `Z = i·rank` fail the second clause:
  `Ext¹(k[x]/(x), F̃) = F̃/xF̃`, which is nonzero for every finitely generated `F̃` of positive
  rank.
- On `Dᵇ(Vect × Vect)` with heart `Vect × Vect`, `Λ = ℤ`, `v(V, W) = dim V` and `Z(1) = i`, the
  zero-charge part is `0 × Vect`, `F = (k, 0)` has the envelope `F̃ = F`, and the chain `(k, kⁱ)`
  does not terminate. So the Hom condition cannot be dropped.

### 3.2 Tilting a weak pre-stability condition

Let `σ` have the tilting property, with heart `A`, and fix `b ∈ ℝ`. Prove (BLMNPS Proposition 14.16
and Lemma 14.17; `exists_tilt` and `isWeakSemistable_tilt_iff` in `Suggested.lean`):

- (a) `Z_b = Z/(i − b)` is a weak stability function on `A♯b` with the HN property, so it defines a
  weak pre-stability condition `σ_b` by §1.2;
- (b) the zero-charge part of `σ_b` is a Noetherian torsion subcategory of `A♯b`. Prove it through
  §3.1: for `M ∈ F^b`, the zero-charge subobjects of `M[1]` in `A♯b` correspond to the `M ⊂ M′` in
  `A` with `M′ ∈ F^b` and `M′/M ∈ A⁰`, inclusions to inclusions, so §3.1 applies. The printed proof
  writes a short exact sequence in `A♯b` that needs the middle term of an envelope to lie in `F^b`,
  which Definition 14.12 does not give;
- (c) if `σ` has the support property (W6), so does `σ_b`; this is the only part that uses it;
- (d) Lemma 14.17. Let `E ∈ A♯b` have `Z_b(E) ≠ 0`. Then `E` is `σ_b`-semistable iff either
  - (1) `Im Z(E) ≥ 0`, and `E ∈ A` is semistable with `Hom(A⁰, E) = 0`; or
  - (2) `Im Z(E) < 0`, `E` is an extension `U[1] → E → V` with `U ∈ A` semistable and `V ∈ A⁰`,
    and `Hom(A⁰, E) = 0` when `μ(U) < b`, equivalently when `Im Z_b(E) > 0`.

  Every `σ_b`-stable `E` with `Im Z(E) < 0` also has `Hom(A⁰, E) = 0`. BLMNPS print the
  Hom-vanishing as a consequence ("moreover"); read that way the "if" direction fails, so it is a
  condition here. They omit the proof and cite PT Lemma 2.19, the case `b = 0`, which PT state
  under the standing assumptions of their §2.4 (a Bogomolov–Gieseker type inequality and goodness).
  Its proof, for `1/2 < φ < 1`, uses only the HN property and the largest subobject in `A⁰`, which
  the tilting property gives. Other slopes follow by the shear `Z + s · Im Z`, which has the same
  semistable objects (PT Remark 2.9, for `s ∈ ℚ`; the argument is the same for real `s`);
- (e) the tilts of BLMS (charge `Z/u`, with `u` the unit vector of slope `b`, before BLMS
  Proposition 2.15) and of PT (charge `−iZ` at `b = 0`, PT §2.2) have heart `A♯b` and the same
  semistable objects as `σ_b`: their charges are positive real multiples of `Z_b`.

*Needs:* §§0.3, 1.2, 2.1, 2.2, 3.1; BridgelandStability §7.1; EtaleDualityAndPerverseSheaves
§§2.1, 2.3.

**Checks.**

- `Z(F) = −2 + i` and `b = 1` give `Z_1(F) = (3 + i)/2` and `μ_1(F) = −3`; the general formula is
  `μ_b = −(1 + bμ)/(μ − b)` on `T^b`.
- Without the tilting property the tilt can fail the HN property. For finitely generated
  `k[x]`-modules with `Z = i·rank` and `b > 0`, the object `k[x][1] ∈ A♯b` has
  `Z_b = (−1 + ib)/(1 + b²)` and the strictly increasing zero-charge subobjects `k[x]/(xⁿ)`, from
  the triangles `k[x] → k[x] → k[x]/(xⁿ)` with first map `xⁿ`. It has no HN filtration.

### 3.3 The tilt as an action when `A⁰ = 0`

If `A⁰ = 0`, then `σ_b = λ · σ` for the action of BridgelandStability §5.2 with
`λ = φ(b) − (i/2π) · log(1 + b²)`. Indeed `exp(−iπλ) = 1/(i − b)`, and the heart
`P((φ(b), φ(b) + 1])` of `λ · σ` is `A♯b`, as in BridgelandStability §7.2. If `A⁰ ≠ 0`, then
`λ · σ` is not a weak pre-stability condition (§1.1, Checks), so `σ_b` is not of this form.

*Needs:* §§1.1, 3.2; BridgelandStability §§5.2, 7.2.

**Checks.** `b = 1` gives `λ = 3/4 − (log 2/2π) · i` and `exp(−iπλ) = −(1 + i)/2 = 1/(i − 1)`.

## Downstream consumers

None of these roadmaps exists yet. The first three are planned under the names given.

- GeometricStabilityConditions: slope stability as a weak stability condition with the tilting
  property, tilt stability, and the topology of §2.4 for its continuity.
- StabilityConditionsOnThreefolds: the tilting property of tilt stability, and the second tilt.
- StabilityConditionsInFamilies: its relative tilt (BLMNPS §19) rests on the absolute one.
- A future roadmap on stability conditions on varieties of every dimension would use Liu's weak
  stability conditions on products with a curve.
- A future roadmap on Kuznetsov components would use BLMS Proposition 5.1, which induces stability
  conditions from weak ones.

## Corrections to the sources

Numbers refer to the arXiv versions listed under References.

- **BLMNPS Remark 14.7** (error). The "if" direction needs `B` closed under quotients (§2.1,
  Checks). Effect here: §2.1 states it for Serre classes; BLMNPS apply it only to `A⁰`.
- **BLMNPS Lemma 14.8** (gap). The proof needs discrete values of `Z`; `Z` with values in `ℚ[i]` on
  `K(A)` does not give them, a finitely generated `Λ` does. Effect here: §2.1 states it over `Λ`.
- **BLMNPS Lemma 14.8, heading** (wording). The heading credits PT Lemma 2.17, which is about the
  tilted heart of a good very weak condition; the two proofs share only their first step (`Im Z` is
  discrete, so it is constant along the chain). Effect here: §2.1 takes the proof from BLMNPS.
- **BLMNPS Lemma 14.4** (gap). The lemma has no proof and is credited to PT §2.1, which constructs
  the slicing without proof. Effect here: §1.2 must be proved in full.
- **BLMNPS Definition 14.2, Lemma 14.17** (wording). Lemma 14.17 speaks of stable objects, which §14
  does not define. Effect here: W4 takes PT Definition 2.1.
- **BLMNPS Lemma 14.17(2)** (wording). The Hom-vanishing after "moreover" is needed as a condition
  when `Im Z♯β(E) > 0`. Effect here: §3.2(d).
- **BLMNPS proof of Proposition 14.16** (gap). The displayed sequence lies in `A♯β` only if the
  envelope's middle term lies in `F^β`. Effect here: §3.2(b) goes through §3.1, the corrected
  Remark 14.14.
- **BLMNPS Remark 14.14** (error). The extension `Fᵢ → F̃` is injective only when `Hom(A⁰, Fᵢ) = 0`;
  on a surface, `O_X ⊂ O_X ⊕ k(x)^{⊕i}` gives a chain that does not terminate. Effect here: §3.1
  adds the condition. BLMNPS use the remark once, in the proof of Theorem 16.1, whose chains are
  semistable of finite slope and satisfy it; so do the chains of §3.2(b)'s route, which lie in
  `F^β`.
- **BLMNPS proof of Lemma 14.11** (misprint). `Z(F) ∈ ℝ_{>0}` for the first HN factor of an object
  with `μ⁺ = +∞` should be `ℝ_{≤0}`. Effect here: none.
- **BLMS Remark 2.5; BMT Lemma 3.2.4; PT Lemma 2.18** (gap). The HN criterion for weak stability
  functions is asserted with references that treat charges vanishing on no nonzero object (B07
  Proposition 2.4, BM11 Proposition B.2, Toda 2010 Proposition 2.12). Effect here: §0.2 gives the
  extra step.
- **BLMS Remark 2.5** (misprint). The remark cites Bridgeland's "Lemma 2.4"; B07 has
  Proposition 2.4. Effect here: none.
- **BLMS Remark 2.6** (gap). The remark needs `Z ⊗ ℝ` injective, not `Z`. Effect here: none.
- **BMT Definition 3.2.3** (misprint). The slope of the quotient is written `μ_{ω,B}`; `ν_{ω,B}` is
  meant. Effect here: none.
- **PT proof of Lemma 2.18** (misprint). The chain decreases, so `Eᵢ/Eᵢ₋₁` should be `Eᵢ₋₁/Eᵢ`.
  Effect here: none.

## Scope and ownership

- **Owned here:** weak stability functions on abelian categories, with their slopes, zero-charge
  subcategories, Harder–Narasimhan filtrations and torsion pairs at a slope (Layer 0); weak
  pre-stability conditions and their description by hearts (Layer 1); Noetherian torsion
  subcategories, the support property of weak pre-stability conditions, the comparison of the
  variants of the definition, and the topology on weak pre-stability conditions (Layer 2); the
  tilting property, the tilt of a weak pre-stability condition at a slope, and its identification
  with the action of `ℂ` when no nonzero object has charge zero (Layer 3).
- **Cited from other roadmaps:** BridgelandStability §§0.1–0.2, 1.1–1.2, 2.1–2.3, 3.1, 4.1, 5.2
  and 7.1–7.2; EtaleDualityAndPerverseSheaves §§2.1 and 2.3. Torsion pairs come through
  BridgelandStability §7.1, which relates EtaleDualityAndPerverseSheaves §2.3's torsion theories to
  Mathlib's.
- **Not owned here**, and left to roadmaps that are planned but not yet written: families (BLMNPS
  Definitions 18.5, 20.5, 21.9, 21.15) to StabilityConditionsInFamilies; slope and Gieseker
  stability of sheaves, and their HN filtrations, to SemistableSheaves; slope stability as a weak
  stability condition and tilt stability to GeometricStabilityConditions; the BMT inequality and
  the second tilt to StabilityConditionsOnThreefolds.
- The `ℂ`-action of BridgelandStability §5.2 does not preserve weak pre-stability conditions with
  `A⁰ ≠ 0` (§1.1, Checks), so this roadmap has no section on group actions; §3.3 uses the action
  only when `A⁰ = 0`.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory.Triangulated.TStructure` with `heart` and `bounded`,
  `CategoryTheory.IsTriangulated`: t-structures, their hearts and bounded objects.
- `CategoryTheory.Abelian`, `CategoryTheory.Subobject`, `CategoryTheory.IsNoetherianObject`,
  `CategoryTheory.ObjectProperty.IsSerreClass`, `CategoryTheory.ShortComplex.ShortExact`,
  `CategoryTheory.EssentiallySmall`: abelian categories, subobjects, Noetherian objects, Serre
  classes, short exact sequences and essentially small categories.
- `Real.arctan`, `WithTop`, `QuadraticForm`: phases of slopes, slopes with the value `+∞`, and the
  support property.

### From BridgelandStability

Section ids of BridgelandStability, with what this roadmap takes from each. Code names are those of
its `Suggested.lean` or names it proposes.

- §0.1 (*Filtrations and slicings*): Harder–Narasimhan filtrations in a triangulated category, and
  slicings (`HNFiltration`, `Slicing`).
- §0.2 (*Uniqueness and the extreme phases*): the extreme phases `φ⁺` and `φ⁻` of an object.
- §1.1 (*Bounded t-structures and their hearts*): bounded t-structures and their hearts, the slicing
  of a bounded heart, and the isomorphism `AbelianK0 A ≃+ TriangulatedK0 C` for a bounded heart `A`.
- §1.2 (*The t-structures of a slicing*): the bounded t-structure of a slicing at `a`, with heart
  `P((a, a + 1])`.
- §2.1 (*Stability functions on abelian categories*): stability functions, their phases,
  semistability and Harder–Narasimhan filtrations, and B07 Proposition 2.4.
- §2.2 (*Pre-stability conditions*): `PreStabilityCondition v`.
- §2.3 (*Hearts and stability functions*): pre-stability conditions as bounded hearts with a
  stability function that has the Harder–Narasimhan property.
- §3.1 (*The support property*): the quadratic support property
  (`PreStabilityCondition.SupportProperty`) and its norm form.
- §4.1 (*The space of central charges*): the topology on `Λ →+ ℂ`.
- §5.2 (*The action on stability conditions*): the action of `ℂ` on pre-stability conditions.
- §7.1 (*Torsion pairs and the Happel–Reiten–Smalø tilt*): torsion pairs compared with Mathlib's
  torsion theories, the heart `A♯` of the tilt along a torsion pair, and its boundedness.
- §7.2 (*Tilting stability conditions*): the tilt of the heart at the torsion pair cut out by a
  phase is the heart of the rotated pre-stability condition.

### From EtaleDualityAndPerverseSheaves

- §2.1 (*The abstract heart and its cohomology*): the abelian heart of a t-structure, its short
  exact sequences as distinguished triangles, and the cohomology functors `Hⁱ` with their long exact
  sequences.
- §2.3 (*Abstract intermediate extension and torsion tilting*): torsion theories with torsion
  sequences, and the tilt of a t-structure along a torsion theory of its heart.

### From Tau Ceti

Paths are under `TauCeti/` on `main`. At the roadmap repository's pin, stability functions are the
folder `CategoryTheory/Abelian/StabilityFunction/`, with `CategoryTheory.StabilityFunction` in
`Basic.lean`; the extreme phases of slicings are in
`CategoryTheory/Triangulated/Slicing/Phases.lean`, the slicing of a bounded t-structure is in
`CategoryTheory/Triangulated/TStructure/Slicing.lean`, and
`CategoryTheory.Triangulated.TStructure.isHomological_homologyZero` is in
`CategoryTheory/Triangulated/TStructure/Homology.lean`. The interval subcategories of slicings do
not exist at the pin; they are on `main`.

- *Abelian `K₀`* (`CategoryTheory/GrothendieckGroup/Abelian.lean`): `TauCeti.AbelianK0`,
  `AbelianK0.of`, `AbelianK0.of_shortExact`.
- *Triangulated `K₀`* (`CategoryTheory/GrothendieckGroup/Triangulated/Basic.lean`):
  `TauCeti.TriangulatedK0`, `TriangulatedK0.of`.
- *Slicings* (`CategoryTheory/Triangulated/Slicing/Basic.lean`): `TauCeti.HNFiltration`,
  `TauCeti.Slicing`.
- *Interval subcategories* (`CategoryTheory/Triangulated/Slicing/Interval.lean`):
  `TauCeti.Slicing.interval`.
- *Extreme phases* (`CategoryTheory/Triangulated/Slicing/Phases.lean`): `TauCeti.Slicing.phiPlus`,
  `TauCeti.Slicing.phiMinus`.
- *Stability functions* (`CategoryTheory/Abelian/StabilityFunction/Basic.lean`):
  `CategoryTheory.StabilityFunction`.
- *Abelian heart* (`CategoryTheory/Triangulated/TStructure/Heart.lean`):
  `CategoryTheory.Triangulated.TStructure.heartAbelian`,
  `CategoryTheory.Triangulated.TStructure.instAbelianHeartFullSubcategory`,
  `CategoryTheory.Triangulated.TStructure.shortExact_iff_exists_distTriang`.
- *The slicing of a bounded t-structure* (`CategoryTheory/Triangulated/TStructure/Slicing.lean`):
  `CategoryTheory.Triangulated.TStructure.slicing`, the slicing of the weak pre-stability condition
  with `Z = 0` in the Checks of §1.2.
- *Cohomology of a t-structure* (`CategoryTheory/Triangulated/TStructure/Homology/Basic.lean`; at
  the pin, `CategoryTheory/Triangulated/TStructure/Homology.lean`):
  `CategoryTheory.Triangulated.TStructure.homologyZero` and
  `CategoryTheory.Triangulated.TStructure.isHomological_homologyZero` (BBD, Théorème 1.3.6).

## Beyond this roadmap

*This section is a roadmap for future roadmaps. Contributors must not implement anything in it
under this roadmap.*

- Deformation of weak stability conditions in general, the analogue of BridgelandStability §6.1: no
  consumer. The planned GeometricStabilityConditions would own the case of tilt stability (BMS
  Appendix B, Definition B.1 and Proposition B.2).
- Jordan–Hölder filtrations of semistable objects of non-integer phase (BLMNPS Remark 14.10): no
  consumer.
- Toda's weak stability conditions on a filtered lattice (Toda 2010, §2.2, Definition 2.3): a
  different notion, which PT §2 mention as the model for theirs; no consumer.
- Tilting more than twice, beyond the double tilt of the planned StabilityConditionsOnThreefolds:
  no consumer in the refereed literature.

## Provenance

The roadmap author's repository
[derived-alg-geo-lean](https://github.com/chris-dare-dev/derived-alg-geo-lean) (DAG below), at
commit 0f72cbc2, formalizes much of Layers 0–3 against Lean v4.35.0 and Mathlib. It is a cited
source, not the specification. The relevant directories are
`DerivedAlgGeo/CategoryTheory/Triangulated/StabilityCondition/Weak/` (written `W/` below, 81
files) and `DerivedAlgGeo/CategoryTheory/Abelian/Stability/` (written `AS/`; the weak part is
`AS/Weak/`, 14 files), about 25,000 lines with no `sorry`. `SC/` is
`DerivedAlgGeo/CategoryTheory/Triangulated/StabilityCondition/`. Declarations are in the namespace
`CategoryTheory.Triangulated.WeakStabilityCondition`, except those of `AS/`
(`CategoryTheory.Triangulated.AbelianWeakHNFiltration`) and `HasSupportProperty.*`
(`CategoryTheory.Triangulated.WeakStabilityCondition.Support`).

- §0.1: `AS/Charge`, `AS/Basic`, `AS/Weak/{SlopeGeometry, SlopeTop, Slope}`; the zero-charge
  subcategory `WeakStabilityFunction.zeroCharge` and its closure under subobjects, quotients and
  extensions (`W/Basic/Definitions`); the semistability of objects of charge zero
  (`W/Support/Basic`).
- §0.2:
  `AS/Weak/{HarderNarasimhan, Extrema, Truncation, Tail, HNTransport, SlopeTransport, SlopeOrder}`;
  `AbelianWeakHNFiltration.μPlus_eq`, `μMinus_eq` (`AS/Weak/Extrema`).
- §0.3: `AS/Weak/{Cutoff, CutoffSlope, SlopeCutoff, Splitting}`,
  `W/Tilting/TorsionPair/{WeakStabilityFunction, SourceSlope, CutoffPhase, StabilityFunction}`.
- §1.1: `WeakPreStabilityCondition` (`W/Basic/Definitions`); `WeakPreStabilityCondition.zeroCharge`
  (`W/Tilting/Property`); the zero-charge objects of the heart lie in `P(1)`
  (`W/Tilting/Semistable/ZeroCharge`).
- §1.2: `W/Heart/{Equivalence, EquivalenceReverse, HomVanishing}`,
  `W/HarderNarasimhan/{Heart, Ambient}`, `W/Basic/ChargeRay`.
- §2.1: `NoetherianTorsionSubcategory` (`W/Heart/Noetherian`, the chain form); Lemma 14.8 for a
  charge with values in `ℚ ⊕ iℚ` through a lattice of finite rank (`W/Heart/NoetherianChains`).
- §2.2: `W/Support/{Basic, Predicate/Basic, Predicate/Finite, Predicate/Quadratic}`;
  `class_eq_zero_of_zeroCharge` (`W/Support/Basic`); termination of chains of subobjects of slope at
  least `μ`, under the support property (`W/Heart/NoetherianChains`);
  `HasSupportProperty.exists_tolerance` and `isOpen_hasSupportProperty` for (e)
  (`W/Support/Predicate/Basic`).
- §3.1: `TiltingProperty`, `HasPhaseTiltingEnvelope`, the envelopes of Definition 14.12(2)
  (`W/Tilting/Property`).
- §3.2: `W/Tilting/{Assembly, PreStability, HarderNarasimhan, Noetherian}`,
  `W/Tilting/Semistable/{Classification, SemistableTransfer}`,
  `W/Tilting/Semistable/{TiltGeometry, TiltedHeart, ZeroCharge}`,
  `W/Tilting/Cohomology/{Basic, Exactness, Sequence, Shift}` (Tau Ceti's
  `TStructure.isHomological_homologyZero`, with a shift, supersedes
  `W/Tilting/Cohomology/Homological`), `W/Tilting/TorsionPair/{Heart, HeartAdapter, Slope}`,
  `W/Tilting/Source/Support` (the tilt keeps the support property);
  `phaseTilt_hasHNPropertyOfTiltingProperty` (`W/Tilting/Assembly`);
  `phaseTilt_zeroChargeChain_terminates_of_tiltingEnvelope` (zero-charge subobjects of `F[1]` in the
  tilted heart, for `F` in the cut; `W/Tilting/Noetherian`);
  `WeakPreStabilityCondition.sourceTiltConclusion` (Proposition 14.16, `W/Tilting/Source/Theorems`);
  `sourceTiltWeakStabilityFunction_isSemistable_iff_classification` and
  `hom_eq_zero_of_zeroCharge_to_sourceTiltSemistable` (Lemma 14.17, same file);
  `heartTorsionPair_tilt_isBounded` (`W/HarderNarasimhan/Ambient`).
- §3.3: `sourceTilt_multiplier` (`W/Tilting/Source/Charge`).

DAG `W/Foundation/Slicing.lean` and `W/Foundation/IntervalCategory.lean` carry "Portions adapted
from mattrobball/BridgelandStability, revision 9e48f23", Matthew Ballard's repository (Apache-2.0).
They supply slicings and interval categories, which BridgelandStability owns. The DAG sources above
build on DAG's `W/Foundation/Slicing`: `WeakPreStabilityCondition` takes its `slicing` field from
it. This roadmap uses BridgelandStability's `Slicing` instead and takes no code from that file. The
DAG files named above are under DAG's MIT licence.

Port the mathematics, not DAG's API. Do not port its two parallel weak APIs, its own `TorsionPair`
and `HeartTorsionPair`, its own `K₀`, its HN filtrations with zero factors, its hypothesis packages
(`ReverseSlicingObligations`, `HNQuotientStep`, `PhaseTiltHeartObligations`, `SourceTiltConclusion`,
`ExtremalHNData`) as API, `IsHomogTwo`, or `W/Mass`, which cites no source.

DAG proves none of: §0.2's existence criterion; uniqueness of weak HN filtrations (it proves that
`μ⁺` and `μ⁻` do not depend on the filtration); Lemma 14.4 packaged as a bijection; Definition 14.6
as printed, or its equivalence with Remark 14.7's chain form; any instance of the tilting property;
§3.1's form of Remark 14.14 (it proves the tilted form that §3.2(b) uses); §2.3. DAG proves that a
quadratic form gives the norm form (`W/Support/Predicate/Quadratic`), not the converse.

## References

Theorem numbers in BLMNPS, BLMS, BMS, BMT, PT, MS, Liu and Toda 2010 follow the arXiv versions
given here.

- **BLMNPS.** Arend Bayer, Martí Lahoz, Emanuele Macrì, Howard Nuer, Alexander Perry and Paolo
  Stellari, [*Stability conditions in families*](https://arxiv.org/abs/1902.08184v4), Publications
  Mathématiques de l'IHÉS 133 (2021), 157–325; arXiv:1902.08184v4. §14.1: Definitions 14.1–14.3,
  Lemma 14.4, Definition 14.6, Remark 14.7, Lemma 14.8, Remarks 14.9 and 14.10, Lemma 14.11 and
  its proof, footnote 3; §14.2: display (14.1), Definition 14.12, Remark 14.14, Proposition 14.16
  and its proof, Lemma 14.17; Definitions 12.2 and 12.5, Remark 12.3; the proof of Theorem 16.1
  (Corrections to the sources); §19 (Downstream consumers); Definitions 18.5, 20.5, 21.9 and 21.15
  (Scope and ownership).
- **BLMS.** Arend Bayer, Martí Lahoz, Emanuele Macrì and Paolo Stellari, [*Stability conditions on
  Kuznetsov components*](https://arxiv.org/abs/1703.10839v5), Annales Scientifiques de l'École
  Normale Supérieure (4) 56 (2023), 517–570; arXiv:1703.10839v5. §2: Definitions 2.2 and 2.3,
  Remarks 2.5 and 2.6, the paragraph before Proposition 2.15; Proposition 5.1 (Downstream
  consumers).
- **BMS.** Arend Bayer, Emanuele Macrì and Paolo Stellari, [*The space of stability conditions on
  abelian threefolds, and on some Calabi-Yau threefolds*](https://arxiv.org/abs/1410.1585v2),
  Inventiones Mathematicae 206 (2016), 869–933; arXiv:1410.1585v2. Appendix B: Definition B.1, its
  footnote 4, the paragraph before Proposition B.2, Proposition B.2.
- **BMT.** Arend Bayer, Emanuele Macrì and Yukinobu Toda, [*Bridgeland stability conditions on
  threefolds I: Bogomolov-Gieseker type inequalities*](https://arxiv.org/abs/1103.5010v2), Journal
  of Algebraic Geometry 23 (2014), 117–163; arXiv:1103.5010v2. §3.1, Definition 3.2.3, Lemma 3.2.4.
- **PT.** Dulip Piyaratne and Yukinobu Toda, [*Moduli of Bridgeland semistable objects on 3-folds
  and Donaldson-Thomas invariants*](https://arxiv.org/abs/1504.01177v2), Journal für die reine und
  angewandte Mathematik 747 (2019), 175–219; arXiv:1504.01177v2. §2.1: Definition 2.1, Remark 2.2,
  Definition 2.3, Lemma 2.4; §2.2: the charge `−iZ`, Remark 2.9; §2.3: Sublemma 2.16, Lemmas 2.17
  and 2.18; §2.4: Lemma 2.19.
- **MS.** Emanuele Macrì and Benjamin Schmidt, [*Lectures on Bridgeland
  stability*](https://arxiv.org/abs/1607.01262v3), in *Moduli of curves*, Lecture Notes of the
  Unione Matematica Italiana 21, Springer (2017), 139–211; arXiv:1607.01262v3. Lemma 4.9,
  Proposition 4.10, Exercise 4.11, Remark 4.14.
- **B07.** Tom Bridgeland, [*Stability conditions on triangulated
  categories*](https://arxiv.org/abs/math/0212237), Annals of Mathematics 166 (2007), 317–345:
  Proposition 2.4.
- **BK3.** Tom Bridgeland, [*Stability conditions on K3
  surfaces*](https://arxiv.org/abs/math/0307164), Duke Mathematical Journal 141 (2008), 241–291:
  Lemma 6.1.
- **BM11.** Arend Bayer and Emanuele Macrì, [*The space of stability conditions on the local
  projective plane*](https://arxiv.org/abs/0912.0043), Duke Mathematical Journal 160 (2011),
  263–322: Proposition B.2.
- **Liu.** Yucheng Liu, [*Stability conditions on product
  varieties*](https://arxiv.org/abs/1907.09326v2), Journal für die reine und angewandte Mathematik
  770 (2021), 135–157; arXiv:1907.09326v2. Definitions 2.2 and 2.5.
- **Toda 2010.** Yukinobu Toda, [*Curve counting theories via stable objects I: DT/PT
  correspondence*](https://arxiv.org/abs/0902.4371v3), Journal of the American Mathematical Society
  23 (2010), 1119–1157; arXiv:0902.4371v3. §2.2: Definition 2.3; §2.3: Definition 2.7,
  Proposition 2.12.
- **HRS.** Dieter Happel, Idun Reiten and Sverre O. Smalø, *Tilting in abelian categories and
  quasitilted algebras*, Memoirs of the American Mathematical Society 120 (1996), no. 575: the tilt
  of Chapter I, through BridgelandStability §7.1.
- **BBD.** Alexander Beilinson, Joseph Bernstein and Pierre Deligne, *Faisceaux pervers*,
  Astérisque 100 (1982): Théorème 1.3.6, cited in the supplier contracts.
