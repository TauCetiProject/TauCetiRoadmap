# Roadmap: local differents through embeddings

**Summary.** This roadmap serves three arithmetic theorems that the source collection's formal proofs reach from named inputs: abelian varieties over number fields have finite Tate–Shafarevich groups (TateShafarevichFiniteness), every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), and the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing). It is reached through the roadmaps that apply its statements: LocalDifferentsThroughEmbeddingsPartII, EllipticCurveTorsorPoints, AmbientAbelianVarieties, ArcsAndDiscsOnAmbientAbelianVarieties and SmallSectionsOnAmbientAbelianVarieties on the way to finiteness of Tate–Shafarevich groups, and EllipticCurveEnvironmentsPartIII, which serves all three.

What it builds is the arithmetic of number fields read inside ℂ and inside ℂ_p. Every subfield of ℂ is compared with the group of all field automorphisms of ℂ; field isomorphisms ℂ ≅ ℂ_p (*pads*) carry the p-adic theory into ℂ; and a *place* of a number field K is a ring map K → ℂ or K → ℂ_p, every embedding counted once, with sums over places divided by [K : ℚ]. In this normalisation the roadmap defines the normalised sum psum, reads the absolute height through it, and defines real divisors with their degree, the local different read through a pad, and, over the worlds (places of ℂ), the adelic sum asum.

Its headline theorems:

- *Product formulas.* For every number field K and x ∈ K, the product of τ(x) over the ring maps τ from K to an algebraically closed field of characteristic 0 is the norm of x; and the logarithms log|x|_v over all places of K, archimedean and p-adic embeddings alike, sum to 0, for x = 0 too.
- *Approximation and the class of place data.* If a is a real divisor of K whose degree is at least log[K : ℚ] + log|disc K|/[K : ℚ] + log 2, and b assigns to almost every place the centre 0 and equal centres to places with equal absolute values, some x ≠ 0 in K has |x − b(v)|_v ≤ exp(a(v)) at every place v. With classical facts on inertia, Frobenius elements, discriminants and split primes, this proves the nine statements of the class of place data; consequently every x ∈ K is a/b with a, b ∈ O_K, b ≠ 0, and every archimedean absolute value of a and b at most exp(ht x + 100(1 + log[K : ℚ])² + log|disc K|/[K : ℚ]).
- *The adelic sum.* There is a linear functional asum on all real functions of worlds with asum(f ∘ place_K) = psum f for every number field K ⊆ ℂ and every finitely supported function f on the places of K; on field-finite functions it is monotone and invariant under the automorphisms of ℂ, and it kills w ↦ log|x|_w for every algebraic number x.

The roadmap sits between the general library and the family that applies it. Tau Ceti's extension theorems for algebraically closed fields and BelyiMaps give the Galois theory of ℂ over its subfields; PadicPeriodRings and Tau Ceti give the isometric Galois action on ℂ_p; GlobalFields gives completions and counts the embeddings of a finite extension above a place; ArithmeticTensorPrices gives the adelic Minkowski lemma and the covering by adelic balls behind approximation; PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII and EllipticCurveEnvironments supply Frobenius elements, inertia at an embedding and worlds.

## How to read the build

Below, Layer 1 treats subfields of ℂ: automorphisms of ℂ fixing a subfield, fixed fields, number fields in ℂ with their fixing subgroups, normal closures, and actions of fixing subgroups on sets with their fields of definition. Layer 2 treats pads: the copy of ℚ_p a pad cuts out in ℂ, isometric transport, density, contacts of two p-adic embeddings, the local different and the inertia subgroup of a pad. Layer 3 treats places of a number field: the normalised sum and the height, the product formulas, real divisors with covering and bills, the class of place data with approximation and its consequences, and the reduction of p-adic embeddings. Layer 4 treats worlds: their absolute values, the action of Aut(ℂ) on them, the place a world induces on a number field, field-finite functions, and the adelic sum. Inside the roadmap, 1.2 uses 1.1; Layer 2 uses Layer 1; 3.5 uses no earlier section of this roadmap, only the Conventions; 3.6 uses 3.5, 3.7 uses 3.5 and 3.6, 3.8 uses 3.5–3.7 and 3.9(b), and 3.9 uses 3.5; Layer 4 uses 1.1, 1.2, 3.5 and 3.6.

## Conventions

- **Numbering.** The roadmaps that use this one cite its sections as §1–§12 with their clause letters, and the nine statements of the class of place data by their numbers 1–9. Here the minor id is that number and the major id the layer:

  | Cited as | Here | Subject |
  | --- | --- | --- |
  | §§1–2 | 1.1–1.2 | automorphisms of ℂ and fixed fields; number fields in ℂ, fixing subgroups, normal closures, actions |
  | §§3–4 | 2.3–2.4 | pads, transport and density; contacts, local differents, the unramified part and inertia |
  | §§5–9 | 3.5–3.9 | places, psum and the height; product formulas; divisors; the class of place data; reduction |
  | §§10–12 | 4.10–4.12 | worlds; action on worlds and field-finite functions; the adelic sum |
  | §13 | Relation to the manuscript | the comparison with the manuscript, after Layer 4 |

  "§n(x)" in that numbering is clause (x) of the section whose minor id is n here (§8(b) is 3.8(b)), and "statement k" or "field k" of the class is statement k of 3.8(b). Clauses this roadmap adds take the next free letter of their section: 3.5(e), 3.6(c), 3.7(f), 3.8(f)–(i). The names Amb, AutC, alg, Pad, padQ, padAlg, ur, inertia, contact, localDiff, psum, ht, bill, adelicCost, place data, world, Over, field-finite and asum are the collection's, kept so that the roadmaps applying this one can cite them.
- **Fields inside ℂ.** Amb is the set of subfields of ℂ, the intermediate fields of ℂ over ℚ (Mathlib `IntermediateField`), ordered by inclusion, with ⊔ the compositum; AutC is the group of all field automorphisms of ℂ (no continuity is asked); alg ∈ Amb is the algebraic closure of ℚ in ℂ; g ∈ AutC *fixes* K ∈ Amb if g(z) = z for every z ∈ K; Aut(ℂ/K) is the subgroup of the g fixing K (Mathlib `IntermediateField.fixingSubgroup`), and for a set s ⊆ AutC, ℂ^s is the subfield of the z with g(z) = z for every g ∈ s (Mathlib `IntermediateField.fixedField` of the subgroup s generates). A number field in ℂ is a K ∈ Amb finite over ℚ.
- **p-adic numbers.** Primes are positive. ℂ_p is Mathlib's `PadicComplex p`, whose norm extends that of ℚ_p (Mathlib `PadicComplex.norm_extends'`), so ‖p‖ = 1/p; |·| and ‖·‖ on ℂ_p are the same function. A *pad at p* (Pad p) is a field isomorphism e : ℂ → ℂ_p, that is a world over p in the sense of EllipticCurveEnvironments §4.11(a). padQ e and padAlg e are defined in 2.3(a). log⁺ t = max(log t, 0), Mathlib's `Real.posLog`, with log 0 = 0 and log⁺ 0 = 0 (Mathlib's `Real.log`, log x = log|x|).
- **Number fields and places.** K is a number field, n_K = [K : ℚ], O_K its ring of integers (Mathlib `NumberField.RingOfIntegers`), disc K its discriminant (Mathlib `NumberField.discr`), R_K = log|disc K|/n_K ≥ 0 its root discriminant logarithm (`rootDiscrLog`), Arch K the n_K ring maps K → ℂ, and a *finite place* of K is a pair (p, w) of a prime p and a ring map w : K → ℂ_p (PressureLawsAndTaggedPackets, Conventions); FinEmb K p is the set of the ring maps K → ℂ_p, which has n_K elements. Unram(K, p) means p ∤ disc K (`Unram`), diffLog(K, p) = −log‖disc K‖_p/n_K = v_p(disc K)·log p/n_K, the norm taken in ℂ_p (`diffLog`), and a *Frobenius at w* (`IsFrobeniusAt`: σ ∈ Gal(K/ℚ) with |w(σx) − w(x)^p| < 1 for every x ∈ K with |w(x)| ≤ 1) and Frob_w, a chosen one, any σ when none exists (`frobeniusAt`), are as in the Conventions of PressureLawsAndTaggedPacketsPartIII; σ ∈ Gal(K/ℚ) is *inertial at w* (`IsInertialAt`) if |w(σx) − w(x)| < 1 for every x ∈ K with |w(x)| ≤ 1 (RestrictionSpacesOfStationsPartIII §0.14). The definitions of a Frobenius, of Frob_w and of inertial elements use nothing of a number field, and `Suggested.lean` states them for every field. Number fields are fields of any universe, except where the class of place data (3.8(b)) quantifies over number fields in the lowest universe, as the collection does.
- **The normalisation, with a witness.** Mathlib and GlobalFields sum over places with weights (mult(v) ∈ {1, 2} at an infinite place, Mathlib's `NumberField.InfinitePlace.mult`; the local degree n_𝔭 = e_𝔭f_𝔭 at a prime 𝔭 for the normalised absolute value). Here every embedding is counted once with the absolute value it induces, and psum divides by n_K. Witness: in ℚ(i), x = 1 + i has |σ(x)| = 2^(1/2) at both σ ∈ Arch K and ‖w(x)‖ = 2^(−1/2) at both w : ℚ(i) → ℂ_2, so psum(v ↦ log|x|_v) = (log 2 − log 2)/2 = 0 and ht(x) = (log 2)/2; Mathlib's place at the prime (1 + i) gives |2| = N(1 + i)^(−2) = 1/4, and the two embeddings above it give log‖w(2)‖ = −log 2 each, total log(1/4). Counting the places of ℚ(i) once each, without weights, would give the wrong value ht(1 + i) = (log 2)/4.
- **Signs, with witnesses.** prin x(v) = log|x|_v, not its negative: over ℚ, prin 2 is log 2 at the real place and −log 2 at the place over 2. The contact of two embeddings is −log of a supremum ≤ 1, so it is ≥ 0: for ℚ(i) at 2 it is log 2. The local different is the normalised different times log p, so that localDiff = log 2 for ℚ(i) at 2, not the different exponent 2 times log 2. A world acts on the right: |x|_(w·g) = |g(x)|_w.
- **Words with other meanings.**

  | Here | Not to be confused with |
  | --- | --- |
  | a place v ∈ Place K: one embedding (3.5(a)) | Mathlib's `NumberField.InfinitePlace` and `NumberField.FinitePlace`, which are classes of embeddings; a place of ℂ of EllipticCurveEnvironments §4.11(a), which is a world here |
  | a world (4.10), a place of ℂ | a world of PressureLawsAndTaggedPackets §1.5, a signal model with a symbol |
  | ht, the absolute height, Mathlib's `NumberField.absLogHeight₁` (3.5(c)) | Mathlib's `Height.logHeight₁`, relative to K, which is n_K·ht; the canonical height of a point in the collection |
  | a divisor (3.7(a)), a real function on Place K | an Arakelov divisor of ArakelovGeometryAndAbelianHeights §1.7 (compared in 3.7(f)); divisors of curves |
  | Cost a x, "a covers x" (3.7(c)); adelicCost K (3.8(a)) | the costs of PressureLawsAndTaggedPackets |
  | localDiff(K, e), in units of log p (2.4(a)) | Tau Ceti's `TauCeti.localRootDiscrExp`, a rational number without the factor log p |
  | inertia e, a subgroup of AutC (2.4(b)) | the inertia group of a prime; "σ inertial at w" in statement 2 of 3.8(b) |
  | the centre 𝔭_w of an embedding (3.9(a)) | the centres b of statement 1 of 3.8(b) |
  | Over(K, f) (4.11(b)) | Mathlib's `Ideal.LiesOver` |
  | the contact of two embeddings (2.4(a)) | the contact at a finite place of OAI26TSF Definition 2.17 (p. 37) |

- **Statuses and sources.** Each section carries a status, as the collection's family uses them. *T1*: the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier sections. *Definitions*: the section defines and proves nothing beyond what it says is T1. A clause *argued here* is proved by the route written in this roadmap and has no counterpart in the collection's Lean. OAI26lib is the collection's formal library at commit 25d68c0, cited by path and declaration name in plain type, with SF = lean/OAI/NumberTheory/ShaFiniteness, RC = lean/OAI/NumberTheory/RankCircuits and SAV = lean/OAI/NumberTheory/ShaAV; these are the library's names, not Lean names of this roadmap. OAI26TSF is the manuscript, cited by printed number and page, and serves only the comparison after Layer 4 and the last row of the table of words with other meanings above. Both texts are machine-written and unrefereed. Classical facts are also cited to Milne's notes on algebraic number theory [MilneANT] by number and printed page.
- **Lean names.** A backticked name is a declaration of Mathlib, of Tau Ceti or of Lean core, except the names of this roadmap's `Suggested.lean`: `Place`, `Place.abs`, `psum`, `rootDiscrLog`, `IsDivisor`, `adelicCost`, `Unram`, `diffLog`, `IsInertialAt`, `IsFrobeniusAt`, `frobeniusAt`, `PlaceAPI`, `World`, `World.abs`, `World.act`, `World.place`, `World.IsFieldFinite`, `IsAdelicSum` and the headline theorems named in 3.6, 3.8 and 4.12. `Unram`, `diffLog`, `IsFrobeniusAt` and `frobeniusAt` restate the definitions of PressureLawsAndTaggedPacketsPartIII, `IsInertialAt` that of RestrictionSpacesOfStationsPartIII §0.14, and `World` with `World.abs` the places of ℂ of EllipticCurveEnvironments §4.11(a), with the same bodies, so that the file elaborates against the pinned libraries alone.

## Layer 1: fields inside ℂ

This layer treats the subfields of ℂ through the automorphisms of ℂ: automorphisms extending embeddings, fixed fields, number fields with their fixing subgroups and normal closures, and actions of fixing subgroups on sets with their fields of definition and orbits.

### 1.1 Automorphisms of ℂ and fixed fields

Let K ∈ Amb, of any cardinality.

(a) If L is a field extension of K that is algebraic over K, and i, j : L → ℂ are ring maps that agree with the inclusion of K on K, some g ∈ AutC fixes K and has g∘i = j.

(b) If z, z′ ∈ ℂ are transcendental over K, some g ∈ AutC fixes K and has g(z) = z′.

(c) If the orbit of z ∈ ℂ under the automorphisms fixing K lies in a finite set, z is algebraic over K.

(d) z ∈ K if and only if every g ∈ AutC fixing K fixes z. For a set s ⊆ AutC, ℂ^s is the fixed field of the subgroup s generates; fixing a point is preserved by products and inverses, and every g ∈ AutC fixes ℚ.

(e) g fixes K if and only if K ⊆ ℂ^(g); every g fixes ℚ; g fixes K ⊔ L if and only if it fixes K and L; g fixes the field ℚ(s) generated by a set s ⊆ ℂ if and only if it fixes every element of s; if g fixes K and L ⊆ K, it fixes L; the g fixing K contain 1 and are stable under products and inverses; g(x) ∈ alg if and only if x ∈ alg; an element of ℂ fixed by every g ∈ AutC is rational.

Route (T1).
- (a) Make ℂ an L-algebra in two ways, through i and through j; both are faithful, and ℂ is algebraically closed (Mathlib `Complex.isAlgClosed`). The transcendence degree of ℂ over i(L) is that over K, because i(L) is algebraic over K, and likewise for j(L). Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` then gives a ring isomorphism g : ℂ → ℂ with g(i(l)) = j(l) for every l ∈ L, which fixes K since i and j are the identity there.
- (b) Apply the same theorem to the polynomial ring K[X], acting on ℂ through X ↦ z and through X ↦ z′, both injective since z and z′ are transcendental: the transcendence degrees of ℂ over K(z) and over K(z′) are both κ − 1 when κ = trdeg(ℂ/K) is finite and κ otherwise. For K = ℚ this is DeligneWeightsAndPurity §0.5(iv) with E = ℂ.
- (c) If z were transcendental over K, Tau Ceti `Transcendental.exists_algEquiv_apply_eq_add_one` gives g fixing K with g(z) = z + 1, so z + n lies in the orbit for every n ∈ ℕ, an infinite set.
- (d) K has characteristic 0, so it is perfect, and Tau Ceti `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` is the first sentence; ℂ^(Aut(ℂ/K)) = K is Tau Ceti `TauCeti.IsAlgClosed.fixedField_top_eq_bot` over K, statement 1 of BelyiMaps §10.5. The rest is the definition of `IntermediateField.fixedField` and the fact that a ring map fixes 1, hence ℚ.
- (e) Direct from the definitions; g(x) ∈ alg for x ∈ alg because g maps a root of a rational polynomial to a root of it, and conversely with g⁻¹; the last clause is (d) for K = ℚ.

*Needs:* BelyiMaps §10.5; Tau Ceti `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq`, `Transcendental.exists_algEquiv_apply_eq_add_one`, `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`, `TauCeti.IsAlgClosed.fixedField_top_eq_bot`; Mathlib `IntermediateField`, `IntermediateField.fixedField`, `IntermediateField.fixingSubgroup`, `IntermediateField.adjoin`, `algebraicClosure`, `Complex.isAlgClosed`, `faithfulSMul_iff_algebraMap_injective`.

Locators: OAI26lib SF/Green/Amb.lean (Amb, AutC, alg, Fixes) and SF/Green/Galois.lean (extendCore, extendAlg, extendTrans for (a)–(b); isAlgebraic_of_finite_orbit for (c); mem_iff_fixed, invariants, mem_invariants for (d); fixes_iff_le, fixes_bot, fixes_sup, fixes_adjoin, Fixes.mono, Fixes.one, Fixes.mul, Fixes.inv, map_mem_alg, exists_rat_of_fixed for (e)). The collection proves (a)–(b) by a transcendence basis, the route of the Tau Ceti theorem.

*Status:* T1.

**Checks.**

- *ℝ and conjugation.* For K = ℝ, complex conjugation is the g of (a) exchanging the two ℝ-embeddings of ℂ = ℝ(i); it is the only nontrivial automorphism fixing ℝ, so ℂ^(conj) = ℝ, as (d) asks.
- *Finite orbits.* π is transcendental over ℚ, and (c) is consistent with it: by the route of (c) some g ∈ AutC has g(π) = π + 1, so the orbit of π contains π + n for every n. An algebraic number such as √2 has the finite orbit {√2, −√2}: g(√2)² = 2.
- *Perfectness is used.* The theorem behind (d) needs a perfect base: for a field of characteristic p and a non-p-th power a, the p-th root of a is fixed by all automorphisms. Subfields of ℂ have characteristic 0, so (d) holds for every K ∈ Amb, of any cardinality.

### 1.2 Number fields in ℂ, fixing subgroups and indices, normal closures, actions and fields of definition

(a) ℚ is a number field; if K, L ∈ Amb are number fields, so are K ⊔ L and f(K) for every ℚ-algebra map f : ℂ → ℂ; a subfield of a number field is one; ℚ(s) is a number field for every finite s ⊆ alg; every finite subset of alg lies in a number field; every number field lies in alg; and z ∈ ℂ lies in alg if its orbit under the automorphisms fixing alg is finite.

(b) Aut(ℂ/K) ≤ Aut(ℂ/L) if and only if L ⊆ K; Aut(ℂ/(K ⊔ L)) = Aut(ℂ/K) ⊓ Aut(ℂ/L); Aut(ℂ/ℚ) = AutC. For g ∈ AutC, g|_K : K → ℂ is its restriction, and g|_K = h|_K if and only if g⁻¹h ∈ Aut(ℂ/K). If K is algebraic over ℚ, every ring map K → ℂ is g|_K for some g ∈ AutC, and every ring map K → ℂ_p is e|_K for some pad e at p.

(c) For a number field K, the index of Aut(ℂ/K) in AutC is [K : ℚ]; in particular Aut(ℂ/K) has finite index.

(d) For a number field K and a subgroup H of AutC containing Aut(ℂ/K): ℂ^H ⊆ K and Aut(ℂ/ℂ^H) = H.

(e) *Normal closure.* For a number field K, hull K is the normal closure of K in ℂ over ℚ (Mathlib `IntermediateField.normalClosure`), the compositum of the images of the ring maps K → ℂ. It is a number field containing K, Galois over ℚ, and hull K ⊆ L if and only if g(K) ⊆ L for every g ∈ AutC. K is Galois over ℚ if g(K) ⊆ K for every g ∈ AutC, and also if g⁻¹fg fixes K whenever f fixes K, for every g; hull K ⊆ L for every L ⊇ K Galois over ℚ. For every K ∈ Amb Galois over ℚ, g(K) ⊆ K for every g ∈ AutC.

(f) *Actions on sets.* Let F ∈ Amb; in (f)–(i), K and L are any elements of Amb, number fields only where said. An action of Aut(ℂ/F) on a set X, written g∗x, is a group action (Mathlib `MulAction`). A point x ∈ X is *defined over K* if g∗x = x for every g ∈ Aut(ℂ/F) fixing K (no inclusion between F and K is asked); x is *smooth* if it is defined over some number field; orb_K(x) = {g∗x : g ∈ Aut(ℂ/F), g fixes K}; fld_K(x) is the intersection of all L ∈ Amb with F ⊆ L, K ⊆ L and x defined over L; Stab(x) = {g ∈ Aut(ℂ/F) : g∗x = x}; and actAll extends ∗ to all of AutC by letting g ∉ Aut(ℂ/F) act as the identity (actAll need not be an action of AutC). For F ⊆ K, the *restriction* is the action of Aut(ℂ/K) ⊆ Aut(ℂ/F). The action is *modest* if every x with orb_alg(x) finite is smooth. An *additive action* is an action on an abelian group with g∗(x + y) = g∗x + g∗y; Fix_K is then its subgroup of points defined over K.

(g) Each x ↦ g∗x is a bijection of X with inverse x ↦ g⁻¹∗x; x ∈ orb_K(x), and g∗y ∈ orb_K(x) for y ∈ orb_K(x) and g ∈ Aut(ℂ/F) fixing K; F ⊆ fld_K(x), K ⊆ fld_K(x), and fld_K(x) ⊆ L whenever F ⊆ L, K ⊆ L and x is defined over L. A point defined over K is defined over every L ⊇ K, and for g ∈ Aut(ℂ/F), g∗x is then defined over g(K), so g∗x is smooth if x is; every finite family of smooth points is defined over one number field; a smooth point is defined over alg. For F ⊆ K, x is defined over L for the restriction if and only if it is defined over K ⊔ L for the action; if moreover K is a number field, x is smooth for the restriction if and only if it is smooth for the action. An equivariant map between two sets with actions of Aut(ℂ/F) carries points defined over K to points defined over K.

(h) Stab(x) is a subgroup of AutC; for g, h ∈ Aut(ℂ/F), g∗x = h∗x if and only if g⁻¹h ∈ Stab(x); Aut(ℂ/K) ≤ Stab(x) if and only if F ⊆ K and x is defined over K. If x is defined over a number field L, orb_K(x) is finite with #orb_K(x) ≤ [L : ℚ] for every K. For F ⊆ K, #orb_K(x) is the index of Aut(ℂ/K) ∩ Stab(x) in Aut(ℂ/K). If F is a number field and x is smooth: Aut(ℂ/fld_K(x)) = Aut(ℂ/K) ∩ Stab(x) for every K; x is defined over fld_K(x); fld_K(x) ⊆ L if and only if F ⊆ L, K ⊆ L and x is defined over L; fld_K(x) is a number field for every number field K; and [fld_K(x) : ℚ] = #orb_K(x)·[K : ℚ] for every number field K ⊇ F.

(i) If F is a number field and some injective c : X → ℂ^ι, ι finite, has c(g∗x) = g∘c(x) for all g and x (g applied coordinatewise), the action is modest. For a number field K ⊇ F the restriction is modest if and only if the action is. For every F, if f : X → Y is injective and equivariant and the action on Y is modest, so is the action on X.

Route (T1).
- (a) Finite composita, images under ring maps and subfields of finite extensions of ℚ are finite over ℚ; ℚ(s) is finite for a finite set s of algebraic numbers; the last clause is 1.1(c) for K = alg, alg being algebraically closed in ℂ.
- (b) Mathlib `IntermediateField.fixingSubgroup_le`, `IntermediateField.fixingSubgroup_sup` and `IntermediateField.fixingSubgroup_bot`, and for the converse of the first clause 1.1(d). The first surjectivity is 1.1(a) with base ℚ, L = K, i the inclusion and j the given map. For the second, K is countable, ℂ and ℂ_p are algebraically closed (Mathlib `Complex.isAlgClosed`, `PadicComplex.isAlgClosed`) of cardinality 𝔠: #ℂ = 𝔠 is Mathlib `Cardinal.mk_complex`; ℂ_p is separable (Tau Ceti `PadicComplex.separableSpace`), hence second countable (Mathlib `UniformSpace.secondCountable_of_separable`), so #ℂ_p ≤ 𝔠 (Tau Ceti `TauCeti.mk_le_continuum_of_secondCountableTopology`), and #ℂ_p ≥ 𝔠 as for every complete nontrivially normed field (Mathlib `continuum_le_cardinal_of_nontriviallyNormedField`). Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, applied to K, its inclusion into ℂ and the given injective w : K → ℂ_p, gives an isomorphism e : ℂ → ℂ_p with e|_K = w; this is DeligneWeightsAndPurity §0.5(ii) with E = ℂ_p, the countable subfield w(K) and the embedding w(K) → ℂ inverse to w.
- (c) By (b), g ↦ g|_K induces a bijection from the cosets of Aut(ℂ/K) in AutC onto the ring maps K → ℂ, of which there are [K : ℚ] (Mathlib `NumberField.Embeddings.card`). Equivalently, Aut(ℂ/K) is closed by 1.1(d), and Tau Ceti `IntermediateField.relfinrank_fixedField_eq_relIndex` (statement 3 of BelyiMaps §10.5) gives the index as [K : ℚ].
- (d) ℂ^H ⊆ ℂ^(Aut(ℂ/K)) = K by 1.1(d), and K is finite over ℂ^H; Tau Ceti `IntermediateField.fixingSubgroup_fixedField_of_fixingSubgroup_le` (statement 2 of BelyiMaps §10.5) gives Aut(ℂ/ℂ^H) = H.
- (e) By (b) the images of the ring maps K → ℂ are the fields g(K), g ∈ AutC, finitely many by (c). This gives the criterion hull K ⊆ L (Mathlib `normalClosure_le_iff`), K ⊆ hull K and, with (a), that hull K is a number field. It is normal over ℚ, every minimal polynomial splitting in ℂ (Mathlib `Algebra.IsAlgebraic.isNormalClosure_normalClosure`, `IsNormalClosure.normal`), hence Galois in characteristic 0. If g(K) ⊆ K for every g, hull K = K. If g⁻¹fg fixes K whenever f fixes K, then for x ∈ K every f fixing K has f(gx) = g((g⁻¹fg)x) = gx, so gx ∈ K by 1.1(d). For L ∈ Amb Galois over ℚ, g|_L has image L (Mathlib `AlgHom.fieldRange_of_normal`); so if K ⊆ L, then g(K) ⊆ L for all g and hull K ⊆ L.
- (g) Direct from (f): g⁻¹∗(g∗x) = 1∗x = x, and every L of the intersection contains F and K. For g, h ∈ Aut(ℂ/F), h fixes g(K) if and only if g⁻¹hg fixes K. Finite families: a compositum of finitely many number fields is one, by (a). Restriction: for g ∈ Aut(ℂ/K) ⊆ Aut(ℂ/F), "g fixes L" for the restriction is "g fixes K ⊔ L", by (b); with (a) for smoothness. Equivariance carries fixed points to fixed points.
- (h) Aut(ℂ/K) ≤ Stab(x) ≤ Aut(ℂ/F) gives F ⊆ K by (b). If x is defined over a number field L, g∗x depends only on g|_L, one of [L : ℚ] maps by (b) and (c). For F ⊆ K use Mathlib `MulAction.orbitEquivQuotientStabilizer` for Aut(ℂ/K) acting by restriction, whose stabiliser of x is Aut(ℂ/K) ∩ Stab(x). Let F be a number field, x defined over a number field L, and P = ℂ^(Stab(x)). Stab(x) contains Aut(ℂ/(F ⊔ L)), so Aut(ℂ/P) = Stab(x) by (d), and F ⊆ P ⊆ F ⊔ L; x is defined over L′ ⊇ F if and only if Aut(ℂ/L′) ≤ Stab(x), that is if and only if P ⊆ L′, by (b). So fld_K(x) = K ⊔ P and Aut(ℂ/fld_K(x)) = Aut(ℂ/K) ∩ Aut(ℂ/P) = Aut(ℂ/K) ∩ Stab(x). For K a number field, K ⊔ P is one by (a), and its degree is the index of Aut(ℂ/fld_K(x)) in AutC by (c); for F ⊆ K multiply the indices through Aut(ℂ/K).
- (i) If orb_alg(x) is finite, each coordinate c_k(x) has finitely many images under the automorphisms fixing alg, so lies in alg by (a), hence in a number field K_k; a g ∈ Aut(ℂ/F) fixing F and all K_k has c(g∗x) = c(x), so g∗x = x by injectivity. Restriction to K ⊇ F leaves orb_alg unchanged up to the restriction, and (g) compares smoothness. For an equivariant injection f, orb_alg(f(x)) = f(orb_alg(x)), and a field over which f(x) is defined works for x by injectivity.

*Needs:* 1.1; BelyiMaps §10.5; DeligneWeightsAndPurity §0.5; Tau Ceti `TauCeti.IsAlgClosed.exists_ringEquiv_extend`, `PadicComplex.separableSpace`, `TauCeti.mk_le_continuum_of_secondCountableTopology`, `IntermediateField.relfinrank_fixedField_eq_relIndex`, `IntermediateField.fixingSubgroup_fixedField_of_fixingSubgroup_le`; Mathlib `IntermediateField.fixingSubgroup_le`, `IntermediateField.fixingSubgroup_sup`, `IntermediateField.fixingSubgroup_bot`, `IntermediateField.normalClosure`, `normalClosure_le_iff`, `Algebra.IsAlgebraic.isNormalClosure_normalClosure`, `IsNormalClosure.normal`, `AlgHom.fieldRange_of_normal`, `IsGalois`, `NumberField.Embeddings.card`, `MulAction`, `MulAction.orbitEquivQuotientStabilizer`, `Cardinal.mk_complex`, `Complex.isAlgClosed`, `PadicComplex`, `PadicComplex.isAlgClosed`, `UniformSpace.secondCountable_of_separable`, `continuum_le_cardinal_of_nontriviallyNormedField`.

Locators: OAI26lib SF/Green/Number.lean (numberField_mono, numberField_adjoin, exists_numberField, le_alg, mem_alg_of_finite_orbit) for (a); SF/Twist/Fixer.lean (fixer, mem_fixer, fixer_le, fixer_sup, fixer_bot, embC, embC_surjective, countable_alg, index_fixer, rootsPoly, le_fixer_invariants, invariants_le, fixer_invariants, padRes_surjective) for (b)–(d), where the collection proves (d) through a primitive element and the polynomial whose roots are its orbit; SF/Twist/Hull.lean (hull, le_hull, hull_le, isGalois_of_stable, isGalois_of_conj, map_mem_galois, hull_min) for (e); SAV/Twist/Action.lean (Action, Defined, Smooth, orbit, field, rest, GAction), SAV/Twist/Basic.lean (actAll, Defined.mono, Defined.act, Smooth.act, Smooth.alg, exists_common, defined_rest_iff, smooth_rest_iff, Defined.map, fixed) and SAV/Twist/Field.lean (orbit lemmas, stabilizer, Defined.card_orbit_le, ncard_orbit, fixer_field, defined_field, field_le, numberField_field, finrank_field, Modest, modest_of_coord, modest_rest_iff, modest_of_injective) for (f)–(i).

*Status:* (f) definitions; (a)–(e) and (g)–(i) T1.

**Checks.**

- *Index two.* For K = ℚ(i), Aut(ℂ/K) has index 2 in AutC, as (c) asks; complex conjugation lies outside it.
- *A non-normal fixing subgroup.* For K = ℚ(2^(1/3)), Aut(ℂ/K) has index 3, and hull K is the splitting field of X³ − 2, of degree 6: an automorphism g with g(2^(1/3)) = ζ₃·2^(1/3) has g(K) ≠ K, so K is not Galois, consistently with (e).
- *The action on ℂ.* For X = ℂ, F = ℚ and g∗x = g(x): x is defined over K if and only if x ∈ K (1.1(d)), smooth if and only if algebraic, and (h) reads [ℚ(x) : ℚ] = #orb_ℚ(x), the number of conjugates of x; for x = 2^(1/3) both sides are 3.
- *The degenerate subgroup.* For H = AutC in (d), ℂ^H = ℚ and Aut(ℂ/ℚ) = AutC; for H = Aut(ℂ/K), ℂ^H = K.

### Examples

ℂ over ℝ with complex conjugation; ℚ(i) and ℚ(2^(1/3)) with their fixing subgroups of index 2 and 3; the action of AutC on ℂ itself, where fields of definition are the fields ℚ(x).

### Dependencies

1.1 needs BelyiMaps §10.5 and the Tau Ceti theorems on algebraically closed fields named there. 1.2 needs 1.1, BelyiMaps §10.5, DeligneWeightsAndPurity §0.5, and the Tau Ceti and Mathlib declarations named there, among them those giving #ℂ_p = 𝔠.

## Layer 2: isomorphisms ℂ ≅ ℂ_p

This layer reads the p-adic theory inside ℂ through a pad e : ℂ → ℂ_p: the copy padQ e of ℚ_p it cuts out, the field padAlg e of the elements algebraic over that copy, isometric transport of embeddings and pads, the density of a subfield in its compositum with padQ e, and, for number fields, contacts of p-adic embeddings, local differents, the unramified subfield ur e and the inertia subgroup of e.

### 2.3 Pads, the copy of ℚ_p, transport and density

Let p be a prime and e a pad at p.

(a) For K ∈ Amb, padRes(K, e) = e|_K : K → ℂ_p. padMap e : ℚ_p → ℂ is the composite of the inclusion ℚ_p ⊆ ℂ_p with e⁻¹, a ℚ-algebra map; padQ e ∈ Amb is its image; padAlg e = {x ∈ ℂ : e(x) is algebraic over ℚ_p} is a subfield of ℂ with padQ e ⊆ padAlg e and alg ⊆ padAlg e.

(b) If x ∈ ℂ_p is algebraic over ℚ_p and y ∈ ℂ_p is a root of the minimal polynomial of x over ℚ_p, some isometric field automorphism f of ℂ_p fixing ℚ_p has f(x) = y.

(c) If K is a number field and v, w : K → ℂ_p are ring maps with |v(x)| = |w(x)| for every x ∈ K, some isometric field automorphism f of ℂ_p fixing ℚ_p has f∘v = w.

(d) Let e′ be another pad at p and K ⊆ ℂ a number field. If |e(x)| = |e′(x)| for every x ∈ K, some g ∈ AutC fixes K and has |e′(g(z))| = |e(z)| for every z ∈ ℂ. If |e(z)| = |e′(z)| for every z ∈ ℂ, then padMap e = padMap e′, padQ e = padQ e′, and e′⁻¹∘e fixes padQ e.

(e) Every g ∈ AutC fixing padQ e maps padAlg e into itself, and |e(g(x))| = |e(x)| for every x ∈ padAlg e.

(f) *Density.* For K ∈ Amb, z ∈ K ⊔ padQ e and r > 0, some y ∈ K has |e(y − z)| < r: e(K ⊔ padQ e) lies in the closure of e(K) in ℂ_p. That closure is a closed subfield of ℂ_p, complete, with e(K) dense in it, so it is a completion of K for the absolute value |e(·)|.

Route (T1).
- (a) padAlg e is a subfield because the elements of ℂ_p algebraic over ℚ_p form one (Mathlib `algebraicClosure`); padQ e ⊆ padAlg e trivially, and alg ⊆ padAlg e because e maps a root of a rational polynomial to a root of it.
- (b) The minimal polynomial of x over ℚ_p splits in the algebraically closed field PadicAlgCl p (Mathlib `PadicAlgCl`), whose image in ℂ_p contains all its roots there; so x and y are images of conjugate elements of PadicAlgCl p, and some σ ∈ Gal(PadicAlgCl p/ℚ_p) maps the one to the other (Mathlib `Normal.minpoly_eq_iff_mem_orbit`). σ acts on ℂ_p as the unique continuous extension of σ, by isometric ring automorphisms fixing ℚ_p (PadicPeriodRings §1.1 for K = ℚ_p; Tau Ceti `UniformSpace.Completion.algEquiv_smul_coe` and `IsIsometricSMul.norm_smul` on `PadicComplex`, with Mathlib `MulSemiringAction.toAlgAut`).
- (c) Let θ be a primitive element of K over ℚ, x = v(θ), y = w(θ). For P ∈ ℚ_p[X], |P(x)| = |P(y)|: this holds for P ∈ ℚ[X], as P(x) = v(P(θ)) and P(y) = w(P(θ)), and both sides are continuous in the coefficients, ℚ being dense in ℚ_p. So the minimal polynomial of x over ℚ_p vanishes at y, and (b) gives f with f(x) = y; f fixes ℚ_p, so f∘v = w on ℚ(θ) = K.
- (d) For f of (c) with f∘e|_K = e′|_K, put g = e′⁻¹∘f∘e: it fixes K, and |e′(g(z))| = |f(e(z))| = |e(z)|. If |e(z)| = |e′(z)| on all of ℂ, then e′∘e⁻¹ is an isometric field automorphism of ℂ_p, so it fixes ℚ and, being continuous, ℚ_p: e⁻¹ = e′⁻¹ on ℚ_p.
- (e) σ = e∘g∘e⁻¹ is a field automorphism of ℂ_p fixing ℚ_p, not necessarily continuous; it maps e(x), algebraic over ℚ_p, to a root of the same minimal polynomial over ℚ_p, so g(x) ∈ padAlg e. By (b) that root is f(e(x)) for an isometric f, so it has the absolute value of e(x): the absolute value of ℚ_p extends uniquely to the finite extension ℚ_p(e(x)) (Milne, *Algebraic Number Theory*, Theorem 7.38, p. 123).
- (f) The closure of e(K) in ℂ_p is a subfield (Mathlib `Subfield.topologicalClosure`) containing the closure of ℚ, which is ℚ_p (Mathlib `Padic.denseRange_ratCast`); so it contains e(K) and e(padQ e) = ℚ_p, hence e(K ⊔ padQ e). It is closed in the complete ℂ_p, hence complete.

*Needs:* 1.2; PadicPeriodRings §1.1; Tau Ceti `UniformSpace.Completion.algEquiv_smul_coe`, `IsIsometricSMul.norm_smul`; Mathlib `MulSemiringAction.toAlgAut`, `PadicComplex`, `PadicComplex.norm_extends'`, `PadicAlgCl`, `algebraicClosure`, `Normal.minpoly_eq_iff_mem_orbit`, `Field.exists_primitive_element`, `Subfield.topologicalClosure`, `Padic.denseRange_ratCast`, `minpoly`.

Compare: GlobalFields §0.2 defines the completion of a field at a place with the field dense in it; (f) realises the completion of K at |e(·)| inside ℂ_p.

Locators: OAI26lib SF/Pad/Defs.lean (Pad, padRes, padMap, padQ) for (a); SF/Pad/Transport.lean (exists_coe_padicAlgCl, cp_isometry, cp_transport, Pad.absTransport, padMap_eq, padQ_eq, Pad.fixes_of_norm_eq, padAlg, mem_padAlg, padQ_le, alg_le_padAlg, Fixes.cp_conj, Fixes.map_mem_padAlg, Fixes.pad_norm) for (a)–(e); SF/Pad/Dense.lean (padApprox) for (f).

*Status:* T1.

**Checks.**

- *Conjugate square roots.* For p odd, x = √p and y = −√p in ℂ_p: some isometric f exchanges them, and |f(x)| = |x| = p^(−1/2).
- *Equal absolute values are needed in (c).* In ℚ(i) at p = 5, the two embeddings v, w with v(2 + i) of absolute value 1/5 have |w(2 + i)| = 1, since w(2 + i) = v(2 − i); so no isometric f has f∘v = w. At p = 3, which is inert, |v| = |w| on ℚ(i), and the nontrivial automorphism of the unramified quadratic extension of ℚ_3, extended isometrically, is such an f.
- *Density over ℚ.* For K = ℚ, K ⊔ padQ e = padQ e, and (f) says that every e⁻¹(z), z ∈ ℚ_p, is a p-adic limit of rationals.

### 2.4 Contacts, local differents, the unramified part and inertia

Let K ∈ Amb be a number field, p a prime and e a pad at p.

(a) For a ring map v : K → ℂ_p, let K_v be the closure of v(K) in ℂ_p, a finite extension of ℚ_p (the completion of K at the prime of v, 2.3(f)), and localDiffAt(v) = d(K_v/ℚ_p)·log p, where d(K_v/ℚ_p) = δ/e is the normalised different of K_v over ℚ_p: the different exponent δ divided by the ramification index e, equivalently the discriminant exponent divided by the degree (Tau Ceti `TauCeti.localRootDiscrExp` and `TauCeti.localRootDiscrExp_eq_differentExponent_div_ramificationIndex`, applied to K_v/ℚ_p with its structure of nonarchimedean local field, as in SmallRamificationAndAbelianVarietyBaseCases §1.1). localDiff(K, e) = localDiffAt(e|_K) is the *local different* of K at e. For ring maps v, w : K → ℂ_p, the *contact* is contact(v, w) = −log sup{|v(x) − w(x)| : x ∈ O_K}; the set is bounded by 1, and contact(v, v) = −log 0 = 0.

(b) ur e = padQ e ⊔ ℚ({x ∈ ℂ : x^m = 1 for some m ∈ ℕ with p ∤ m}) is the subfield generated by padQ e and the roots of unity of order prime to p; m = 0 does not qualify, as p divides 0. e(ur e) is the maximal unramified extension of ℚ_p in ℂ_p. inertia e = Aut(ℂ/ur e), and conjugating through e and restricting to e(padAlg e) maps inertia e onto the inertia group of ℚ_p. Every g ∈ inertia e fixes padQ e.

Route (T1).
- (a) Definitions. The supremum is a real number in [0, 1]: an x ∈ O_K is a root of a monic polynomial with integer coefficients, so |v(x)| ≤ 1 and |w(x)| ≤ 1 by the ultrametric inequality, and |v(x) − w(x)| ≤ 1.
- (b) e(ur e) is the field generated over ℚ_p by the roots of unity of ℂ_p of order prime to p. Each lies in the maximal unramified extension (Tau Ceti `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one`, the residue characteristic of ℚ_p being p), and that extension is generated by the roots of the polynomials X^(p^f) − X for f ≥ 1 (Tau Ceti `TauCeti.maximalUnramifiedExtension_eq_adjoin`), whose nonzero roots have order dividing p^f − 1, prime to p. For g ∈ inertia e, g fixes padQ e ⊆ ur e, so by 2.3(e) it maps padAlg e into itself, and σ = e∘g∘e⁻¹ restricted to e(padAlg e), an algebraic closure of ℚ_p, fixes the maximal unramified extension: it lies in the inertia group (PadicPeriodRings §0.5). Conversely an automorphism of e(padAlg e) over the maximal unramified extension extends to an isometric automorphism σ̃ of ℂ_p (PadicPeriodRings §1.1), and e⁻¹∘σ̃∘e ∈ AutC fixes ur e.

*Needs:* 1.2, 2.3; PadicPeriodRings §§0.5 and 1.1; SmallRamificationAndAbelianVarietyBaseCases §1.1; Tau Ceti `TauCeti.localRootDiscrExp`, `TauCeti.localRootDiscrExp_eq_differentExponent_div_ramificationIndex`, `TauCeti.maximalUnramifiedExtension_eq_adjoin`, `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one`, `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers`, `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`; Mathlib `IntermediateField.adjoin`, `IntermediateField.fixingSubgroup`, `NumberField.RingOfIntegers`, `Real.log`.

*Remark* (argued here). For v ≠ w the contact is positive if and only if |v(x) − w(x)| < 1 for every x ∈ O_K: the supremum is attained, as the maximum of |v(b) − w(b)| over an integral basis b of O_K, by the ultrametric inequality; and this holds if and only if v and w induce the same prime 𝔭 of O_K and the same map O_K → residue field of ℂ_p. At the prime 𝔭 of e|_K, localDiff(K, e) = d_𝔭(K)·log p with d_𝔭(K) = v_𝔭(𝔇_K)/e_𝔭, the 𝔭-adic valuation of the different 𝔇_K of O_K over ℤ divided by the ramification index: v_𝔭(𝔇_K) is the different exponent of the completion K_𝔭 over ℚ_p by Tau Ceti `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers` and `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`, and K_v is isomorphic to K_𝔭 over ℚ_p as a valued field (2.3(f)). The collection writes the local different as the sum of the contacts of e|_K with all w : K → ℂ_p; that the sum equals d_𝔭(K)·log p, and the laws of local differents, are stated by LocalDifferentsThroughEmbeddingsPartII.

Locators: OAI26lib SF/Pad/Defs.lean (padContact, localDiffAt, localDiff) for (a), where the collection defines localDiffAt(v) as the sum over w of contact(v, w); SF/Pad/API.lean (ur, inertia, fixes_padQ_of_inertia) for (b).

*Status:* definitions; the clauses of (b) on e(ur e) and on inertia e are T1.

**Checks.**

- *The base field.* For K = ℚ, K_v = ℚ_p and d = 0, so localDiff(ℚ, e) = 0.
- *ℚ(i) at 2.* v_𝔭(𝔇) = 2 and e_𝔭 = 2, so d = 1 and localDiff = log 2, not the different exponent 2 times log 2. The two embeddings v, w : ℚ(i) → ℂ_2 differ by conjugation; for x = a + bi with a, b ∈ ℤ, |v(x) − w(x)| = |2b| ≤ 1/2, with equality at x = i, so contact(v, w) = log 2.
- *ℚ(√2) at 2.* The discriminant exponent is 3, the degree and the ramification index are 2, so d = 3/2 and localDiff = (3/2)·log 2 ≈ 1.039721; the integer different exponent 3, not divided by e, would give 3·log 2. The two embeddings have |v(√2) − w(√2)| = |2√2| = 2^(−3/2), so their contact is (3/2)·log 2 too.
- *Contacts at unramified primes.* In ℚ(i) at 5 the two embeddings induce different primes, and |v(i) − w(i)| = |2v(i)| = 1, so the contact is 0; at 3 they induce the same prime but different maps to 𝔽_9, and again |2v(i)| = 1 gives contact 0.
- *Only prime-to-p orders.* At p = 2, ζ₃ ∈ ur e, as ℚ₂(ζ₃) is the unramified quadratic extension of ℚ₂, while i ∉ ur e, as ℚ₂(i) is ramified: the variant with all roots of unity is a different, larger field. Allowing m = 0 would put every x ∈ ℂ (x⁰ = 1) into the generating set.

### Examples

The pads at an odd prime and the conjugate pair ±√p; ℚ(i) at 2, 3 and 5 with their contacts; ℚ(√2) at 2, where the normalised different is 3/2.

### Dependencies

2.3 needs 1.2, PadicPeriodRings §1.1 and Tau Ceti's Galois action on ℂ_p. 2.4 needs 1.2, 2.3, PadicPeriodRings §§0.5 and 1.1, SmallRamificationAndAbelianVarietyBaseCases §1.1 and Tau Ceti's normalised different and maximal unramified extension; its Remark uses Tau Ceti's different of a completion.

## Layer 3: places, heights, products and divisors

This layer treats a number field K through its places, the ring maps K → ℂ and K → ℂ_p, each counted once: the normalised sum psum and the height, integrality, the product formulas, real divisors with covering and bills, the class of place data with approximation and its consequences, and the reduction of a p-adic embedding with its centre. Throughout, K is a number field.

### 3.5 Places, the normalised sum and the height

(a) A *place* of K (Place K; `Place`) is either arch σ for σ ∈ Arch K, with |x|_v = |σ(x)|, or fin(p, w) for a finite place (p, w) of K, with |x|_v = ‖w(x)‖ (`Place.abs`). Each |·|_v is an absolute value on K (Mathlib `AbsoluteValue`). Distinct places may have equal absolute values: σ and its complex conjugate, and the embeddings into ℂ_p inducing one prime of K. The definition uses nothing of a number field, and `Suggested.lean` states it for every field.

(b) For f : Place K → ℝ, psum f = (Σᶠ_v f(v))/n_K (`psum`), with Mathlib's `finsum`, which is 0 when the support of f is infinite. If f vanishes outside a finite set, psum f = (Σ_σ f(arch σ) + Σᶠ_p Σ_(w : K → ℂ_p) f(fin(p, w)))/n_K. psum is additive and monotone on functions of finite support, nonnegative on every f ≥ 0, and a finite sum when f vanishes at the finite places over the primes outside a finite set.

(c) The *height* of x ∈ K is its absolute logarithmic Weil height, Mathlib's ht x = `NumberField.absLogHeight₁` x, equal to `Height.logHeight₁` x/n_K (Tau Ceti `NumberField.absLogHeight₁_eq_div`); in the normalisation of this roadmap, ht x = psum(v ↦ log⁺|x|_v), which is the collection's definition.

(d) *Integrality.* |w(x)| ≤ 1 for x ∈ O_K and every finite place (p, w); conversely, if |w(x)| ≤ 1 for every prime p and every w : K → ℂ_p, then x ∈ O_K. For every x ∈ K, |x|_v ≤ 1 for all but finitely many places v; if x ≠ 0, |x|_v = 1 for all but finitely many v; log|x|_v = 0 for all but finitely many v, for every x; some nonzero n ∈ ℤ has nx ∈ O_K; for n ∈ ℤ, ‖n‖_p = 1 if and only if p ∤ n; and ‖p‖ = 1/p in ℂ_p.

(e) *Comparison with the place normalisation.* Let f : Place K → ℝ have finite support and take equal values at places with equal absolute values; write f(v) for its value at the embeddings σ inducing an infinite place v (Mathlib `NumberField.InfinitePlace`) and f(𝔭) for its value at the p-adic embeddings w inducing the finite place 𝔭 (Mathlib `NumberField.FinitePlace`), that is with 𝔭 = {x ∈ O_K : |w(x)| < 1}. Then

    n_K·psum f = Σ_(v infinite) mult(v)·f(v) + Σᶠ_(𝔭 finite) n_𝔭·f(𝔭),

where n_𝔭 = e_𝔭f_𝔭 is the local degree of 𝔭 over ℚ (Tau Ceti `NumberField.FinitePlace.localDegree`): the embeddings inducing v number mult(v), and those inducing 𝔭 number n_𝔭.

Route (T1).
- (a) |σ(·)| and ‖w(·)‖ are absolute values composed with injective ring maps. Equal absolute values: |σ̄(x)| = |σ(x)|; for the p-adic case see (e).
- (b) The places over a prime p are the ring maps K → ℂ_p, at most n_K of them (the roots in ℂ_p of the minimal polynomial of a primitive element), so a cofinite statement on places is a cofinite statement on primes. Additivity and monotonicity are those of finite sums; for f ≥ 0 the finsum is a sum of nonnegative terms or 0.
- (c) The first equality is Tau Ceti `NumberField.absLogHeight₁_eq_div`. For the second, group the embeddings by the place they induce, as in (e): at an infinite place v, log⁺|σ(x)| = log⁺ v(x) for each of the mult(v) embeddings σ inducing v; at a finite place 𝔭, ‖w(x)‖^(n_𝔭) = |x|_𝔭, the value of Mathlib's place (Tau Ceti `RingHom.norm_pow_localDegree`), so log⁺‖w(x)‖ = log⁺|x|_𝔭/n_𝔭 for each of the n_𝔭 embeddings w inducing 𝔭. So n_K·ht x = Σ_v mult(v)·log⁺ v(x) + Σᶠ_𝔭 log⁺|x|_𝔭, which is `Height.logHeight₁` x by Mathlib `NumberField.logHeight₁_eq`; divide by n_K.
- (d) For x ∈ O_K, w(x) is integral over ℤ_p, so ‖w(x)‖ ≤ 1. Conversely, the roots in ℂ_p of the minimal polynomial of x over ℚ are the w(x), so its coefficients, elementary symmetric functions of them, have ‖·‖_p ≤ 1 for every p; a rational number with this property is an integer, so the minimal polynomial lies in ℤ[X] and x is integral. The cofinite statements follow from nx ∈ O_K and ‖n‖_p = 1 for p ∤ n (Mathlib `Padic.norm_intCast_eq_one_iff`), applied to x and to x⁻¹; ‖p‖ = 1/p is Mathlib `Padic.norm_p` with `PadicComplex.norm_extends'`.
- (e) Infinite places: Mathlib `NumberField.InfinitePlace.card_filter_mk_eq`. Finite places: every w : K → ℂ_p induces the prime 𝔭_w = {x ∈ O_K : ‖w(x)‖ < 1} above p, and ‖w(·)‖ is the n_𝔭-th root of the absolute value of Mathlib's place at 𝔭_w (Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.place_eq_relativeAbsValue_padicPrime`; IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e)), so embeddings inducing one prime have equal absolute values; and the embeddings inducing 𝔭 number n_𝔭 = [K_𝔭 : ℚ_p] by the count of embeddings above a place, GlobalFields §0.5, at the base ℚ with Ω = ℂ_p. Classically: K ⊗ ℚ_p is the product of the completions K_𝔭 over the primes above p, and the normalised absolute value at 𝔭 is the n_𝔭-th power of the extension of |·|_p (Milne, *Algebraic Number Theory*, Proposition 8.2, p. 136, and Lemma 8.6, p. 137).

*Needs:* PressureLawsAndTaggedPackets (Conventions); IdelicReciprocityCountsAndCyclotomicClassGroups §1.2; GlobalFields §0.5; Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.place_eq_relativeAbsValue_padicPrime`, `RingHom.norm_pow_localDegree`, `NumberField.FinitePlace.localDegree`, `NumberField.absLogHeight₁_eq_div`; Mathlib `AbsoluteValue`, `finsum`, `Real.posLog`, `NumberField.InfinitePlace`, `NumberField.InfinitePlace.mult`, `NumberField.InfinitePlace.card_filter_mk_eq`, `NumberField.FinitePlace`, `Height.logHeight₁`, `NumberField.absLogHeight₁`, `NumberField.logHeight₁_eq`, `Padic.norm_intCast_eq_one_iff`, `Padic.norm_p`, `PadicComplex.norm_extends'`, `NumberField.RingOfIntegers`.

Locators: OAI26lib RC/Place.lean (Cp, Arch, FinEmb, FinPlace) and RC/Place/Height.lean (Place, Place.abs, psum, ht) for (a)–(c); RC/Place/Basic.lean (cp_norm_int, cp_norm_p, finEmb_norm_le_one, integral_of_fin, integral_multiple, cofinite_place, cofinite_abs_le_one, cofinite_abs_eq_one, cofinite_log, psum_add, psum_nonneg, psum_mono, psum_finite) for (b) and (d). The identification of ht with Mathlib's height in (c) and the comparison (e) are argued here.

*Status:* T1 ((c) and (e) through the count of GlobalFields §0.5).

**Checks.**

- *A rational height.* K = ℚ, x = 3/2: |x|_v is 3/2 at the real place, 2 at p = 2 and 1/3 at p = 3, so ht x = log(3/2) + log 2 = log 3, which is Mathlib's log max(3, 2) (`Rat.logHeight₁_eq_log_max`).
- *Finite support is needed for monotonicity.* The constant function 1 on Place K has infinite support, so psum 1 = 0, while the indicator g of the archimedean places has psum g = n_K/n_K = 1 although g ≤ 1.
- *The weights of (e).* In ℚ(i), f = (v ↦ log|2|_v): the infinite place has mult 2 and f(v) = log 2; the prime (1 + i) has n_𝔭 = 2 and f(𝔭) = −log 2; so both sides of (e) are 2·log 2 − 2·log 2 = 0, and the four embeddings are 2 + 2. At the inert prime 3 of ℚ(i), n_𝔭 = 2 and two embeddings into ℂ_3 induce it; at the split prime 5, each of the two primes has n_𝔭 = 1 and one embedding.
- *Integrality needs every prime.* x = 1/2 in ℚ has |w(x)| ≤ 1 at every odd p but not at p = 2, and is not integral.

### 3.6 Product formulas

For a number field K and x ∈ K:

(a) For every algebraically closed field F of characteristic 0, Π_τ τ(x) = N(x) in F, the product over the ring maps τ : K → F and N the norm of K over ℚ: this is Mathlib's `Algebra.norm_eq_prod_embeddings` at the base ℚ, the ring maps from K being its ℚ-algebra maps (Mathlib `RingHom.equivRatAlgHom`); classically, Milne, *Algebraic Number Theory*, Proposition 2.19, p. 31. Prove its logarithmic form: if F is moreover a normed field, Σ_τ log‖τ(x)‖ = log‖N(x)‖. For F = ℂ: Π_σ σ(x) = N(x) and Σ_σ log|σ(x)| = log|N(x)|, σ over Arch K.

(b) *The product formula.* For x ∈ ℚ, log|x| + Σᶠ_p log‖x‖_p = 0. For x ∈ K, psum(v ↦ log|x|_v) = 0 (`psum_log_abs_eq_zero`) and Σᶠ_v log|x|_v = 0; both hold for x = 0 too, since log 0 = 0. Classically, for x ≠ 0, these are the product formulas over ℚ and over K for the normalised absolute values (Milne, *Algebraic Number Theory*, Theorem 7.13, p. 111, and Theorem 8.8, p. 138), read in the normalisation of this roadmap through (c).

(c) *Grouping by places* (argued here). For an infinite place v of K, Σ_(σ inducing v) log|σ(x)| = mult(v)·log v(x); for a finite place 𝔭 of K over p, Σ_(w inducing 𝔭) log‖w(x)‖ = log|x|_𝔭, the absolute value of Mathlib's place, |x|_𝔭 = N(𝔭)^(−ord_𝔭 x) for x ≠ 0. Summing, (b) for x ≠ 0 is Mathlib's product formula `NumberField.prod_abs_eq_one`.

Route (T1).
- (a) The values τ(x) over the ring maps τ : K → F are the roots in F of the minimal polynomial of x over ℚ, each taken [K : ℚ(x)] times, and the norm is their product: Mathlib `Algebra.norm_eq_prod_embeddings`, read through `RingHom.equivRatAlgHom`. The logarithmic form takes log‖·‖ of both sides, both being 0 when x = 0.
- (b) Over ℚ, write x = a/b with integers; for an integer n ≠ 0, Σ_p log‖n‖_p = −log|n| by unique factorisation (Mathlib `Nat.prod_factorization_pow_eq_self`, `Real.log_nat_eq_sum_factorization`). Over K, for each prime p, Σ_(w : K → ℂ_p) log‖w(x)‖ = log‖N(x)‖_p by (a) at F = ℂ_p; with (a) at F = ℂ and the formula over ℚ for N(x), the sum is 0. The finsum over places is that finite sum by 3.5(d).
- (c) By 3.5(e) and the norm formula ‖w(x)‖^(n_𝔭) = |x|_𝔭 (Tau Ceti `RingHom.norm_pow_localDegree`), the n_𝔭 embeddings inducing 𝔭 contribute n_𝔭·(log|x|_𝔭)/n_𝔭; at infinite places Mathlib `NumberField.InfinitePlace.card_filter_mk_eq`. The value |x|_𝔭 = N(𝔭)^(−ord_𝔭 x) is the normalisation of Mathlib's finite places (`NumberField.FinitePlace.mk_apply`, `NumberField.FinitePlace.norm_def`), whose product over all 𝔭 is 1/|N(x)| (Mathlib `NumberField.FinitePlace.prod_eq_inv_abs_norm`).

*Needs:* 3.5; GlobalFields §0.5; Tau Ceti `RingHom.norm_pow_localDegree`; Mathlib `Algebra.norm_eq_prod_embeddings`, `RingHom.equivRatAlgHom`, `Algebra.norm`, `NumberField.prod_abs_eq_one`, `NumberField.FinitePlace.prod_eq_inv_abs_norm`, `NumberField.FinitePlace.mk_apply`, `NumberField.FinitePlace.norm_def`, `NumberField.InfinitePlace.card_filter_mk_eq`, `Nat.prod_factorization_pow_eq_self`, `Real.log_nat_eq_sum_factorization`, `PadicComplex.isAlgClosed`.

Locators: OAI26lib RC/Place/Product.lean (prod_embeddings, sum_log_norm_embeddings, rat_product_formula, psum_split, psum_log, finsum_log). The grouping (c) is argued here; the collection counts every embedding once and divides by [K : ℚ], Mathlib counts places with the weights of 3.5(e).

*Status:* T1 ((c) through the count of GlobalFields §0.5).

**Checks.**

- *ℚ(i) and 1 + i.* Σ_σ log|σ(1 + i)| = 2·(1/2)·log 2 = log 2 = log N(1 + i); over 2 the two embeddings each give ‖1 + i‖ = 2^(−1/2), sum −log 2; at every odd p, ‖w(1 + i)‖ = 1. The total is 0.
- *Grouping at a ramified prime.* For x = 2 in ℚ(i) and 𝔭 = (1 + i), the two embeddings give 2·(−log 2) = log(1/4), and Mathlib's |2|_𝔭 = N(𝔭)^(−2) = 1/4; a grouping that took one embedding per prime would give log(1/2).
- *x = 0.* Every log|0|_v is 0, so both sums in (b) vanish; N(0) = 0 and Π_τ τ(0) = 0 in (a).

### 3.7 Divisors

Let K be a number field; exponents n in x^n are natural numbers.

(a) A *divisor* of K is a function a : Place K → ℝ that vanishes at all but finitely many places, takes equal values at places with equal absolute values, and is *realised*: for every finite place (p, w) some x ∈ K has ‖w(x)‖ = exp(a(fin(p, w))) (`IsDivisor`). Divisors form an ordered additive group under pointwise sum, negation and order, and a lattice under pointwise maximum and minimum.

(b) deg a = psum(a), additive and monotone. For x ∈ K, prin x(v) = log|x|_v is a divisor (prin 0 = 0); prin 1 = 0, prin(−x) = prin x, prin(x⁻¹) = −prin x, prin(x^n) = n·prin x, and prin(xy) = prin x + prin y for x, y ≠ 0; deg(prin x) = 0. For r ∈ ℝ, arch r is r at every archimedean place and 0 at the finite ones: an additive monotone map with deg(arch r) = r. An archimedean and a finite place never have the same absolute value.

(c) a *covers* x (Cost a x) if |x|_v ≤ exp(a(v)) at every place v. If a ≤ b and a covers x, b covers x; if a covers x and b covers y, a + b covers xy; for x ≠ 0, a covers x if and only if prin x ≤ a; prin x covers x; if a covers some x ≠ 0, deg a ≥ 0; arch r covers x if and only if x ∈ O_K and |σ(x)| ≤ e^r for every σ ∈ Arch K; if a covers each x_i (i ∈ s, s finite), a + arch(log #s) covers Σ_(i∈s) x_i, in particular a + arch(log 2) covers x + y when a covers x and y.

(d) The *bill* of x is bill x = prin x ⊔ 0, so bill x(v) = log⁺|x|_v: bill x ≥ 0; bill x covers x; if a ≥ 0 covers x, then bill x ≤ a; bill 0 = bill 1 = 0, bill(−x) = bill x, bill(x⁻¹) = bill x − prin x, bill(x^n) = n·bill x and bill(xy) ≤ bill x + bill y.

(e) ht x = deg(bill x), and if a ≥ 0 covers x, ht x ≤ deg a. ht is invariant under negation, is subadditive on products and quotients, and satisfies ht(Σ_(i∈s) x_i) ≤ Σ_(i∈s) ht x_i + log #s (log 0 = 0 for s empty), ht(x ± y) ≤ ht x + ht y + log 2, and ht(n) = log|n| for integers n. That ht is nonnegative, vanishes at 0 and 1, is invariant under inversion, has ht(x^n) = n·ht x and has ht(n) = log n for natural numbers n is Tau Ceti's (`NumberField.zero_le_absLogHeight₁`, `NumberField.absLogHeight₁_zero`, `NumberField.absLogHeight₁_one`, `NumberField.absLogHeight₁_inv`, `NumberField.absLogHeight₁_pow`, `NumberField.absLogHeight₁_natCast`).

(f) *Arakelov divisors* (argued here). At the n_𝔭 embeddings inducing a prime 𝔭, a divisor a takes one value (3.5(e)), and realisation makes it −k_𝔭·log p/e_𝔭 with k_𝔭 ∈ ℤ. The map a ↦ D(a) = (Π_𝔭 𝔭^(k_𝔭), λ_v = −mult(v)·a(v)), with a(v) the common value at the embeddings inducing the infinite place v, is a bijection from the divisors of K onto the Arakelov divisors Div^(O_K) of ArakelovGeometryAndAbelianHeights §1.7. It sends prin x to the principal Arakelov divisor (x) for x ≠ 0, reverses the order, and satisfies deg^(D(a)) = −[K : ℚ]·deg a. a covers x if and only if x lies in the O_K-module of O(−D(a)) and has norm at most 1 at every infinite place for its metric; for x ≠ 0, D(bill x) is the coefficientwise minimum of (x) and 0; and D(bill 0) = 0.

Route (T1).
- (a)–(b) Realisers multiply under sums and invert under negation, since exp(a + b) = exp(a)·exp(b); the maximum and minimum of two divisors take at each place the value of one of them. prin x is realised by x for x ≠ 0, and prin 0 and arch r by 1. prin(xy) needs x, y ≠ 0 because log 0 = 0. deg(prin x) = 0 is 3.6(b); deg(arch r) = [K : ℚ]·r/[K : ℚ]. |2| = 2 at an archimedean place and ‖2‖ ≤ 1 at a finite one.
- (c) Covering by sums: for s empty the sum is 0, which every divisor covers; for s nonempty, at an archimedean place |Σ x_i| ≤ #s·max|x_i| ≤ exp(log #s + a(v)), and at a finite place the ultrametric inequality gives |Σ x_i| ≤ max|x_i| ≤ exp(a(v)). deg a ≥ 0: prin x ≤ a and deg(prin x) = 0. arch r: integrality is 3.5(d).
- (d) log⁺(t^n) = n·log⁺ t, log⁺(1/t) = log⁺ t − log t for t > 0, and log⁺(st) ≤ log⁺ s + log⁺ t.
- (e) The first two clauses are 3.5(c) and the monotonicity of deg. For the laws, either route: through bills, by (b)–(d); or through 3.5(c), dividing by [K : ℚ] = `Height.totalWeight` K (Mathlib `NumberField.totalWeight_eq_finrank`) the laws of Mathlib's height `Height.logHeight₁_neg`, `Height.logHeight₁_mul_le`, `Height.logHeight₁_sum_le`, `Height.logHeight₁_add_le` and `Height.logHeight₁_sub_le`, quotients through invariance under inversion, and integers through `NumberField.absLogHeight₁_natCast` and negation.
- (f) Realisation: ‖w(y)‖ = p^(−ord_𝔭(y)/e_𝔭) for y ≠ 0 and 𝔭 = 𝔭_w (3.5(e) with Mathlib's |y|_𝔭 = p^(−f_𝔭·ord_𝔭 y)), so a = −k·log p/e_𝔭 with k = ord_𝔭(y). Every pair (𝔞, λ) is reached, k_𝔭 being the order of a power of an element of 𝔭 ∖ 𝔭². prin x has k_𝔭 = ord_𝔭(x) and λ_v = −mult(v)·log|x|_v, which is the (x) of ArakelovGeometryAndAbelianHeights §1.7. deg^(D(a)) = Σ_𝔭 k_𝔭f_𝔭·log p − Σ_v mult(v)·a(v), while [K : ℚ]·deg a = Σ_v mult(v)·a(v) + Σ_𝔭 e_𝔭f_𝔭·(−k_𝔭 log p/e_𝔭) by 3.5(e). Covering: at 𝔭, ‖w(x)‖ ≤ exp(a) means ord_𝔭(x) ≥ k_𝔭; at v, the metric of O(−D) is e^(λ_v/mult(v))·|x|_v = e^(−a(v))·|x|_v. Bills: D is coefficientwise and reverses the order, so it sends bill x = prin x ⊔ 0 to the coefficientwise minimum of D(prin x) and D(0) = 0; and bill 0 = 0 by (d).

*Needs:* 3.5, 3.6; ArakelovGeometryAndAbelianHeights §1.7; Tau Ceti `NumberField.zero_le_absLogHeight₁`, `NumberField.absLogHeight₁_zero`, `NumberField.absLogHeight₁_one`, `NumberField.absLogHeight₁_inv`, `NumberField.absLogHeight₁_pow`, `NumberField.absLogHeight₁_natCast`; Mathlib `Height.totalWeight`, `NumberField.totalWeight_eq_finrank`, `Height.logHeight₁_neg`, `Height.logHeight₁_mul_le`, `Height.logHeight₁_sum_le`, `Height.logHeight₁_add_le`, `Height.logHeight₁_sub_le`, `Real.posLog`.

Locators: OAI26lib RC/Place/Divisor.lean (Divisor, le_iff, sup_apply, inf_apply, arch_fin_ne for (a)–(b); deg, deg_add, deg_mono, prin, prin_zero, prin_one, prin_neg, prin_inv, prin_pow, prin_mul, deg_prin, arch, deg_arch for (b); Cost, Cost.mono, Cost.mul, cost_iff, cost_prin, Cost.deg_nonneg, cost_arch, cost_sum, Cost.add for (c); bill, bill_nonneg, cost_bill, Cost.bill_le, bill_zero, bill_one, bill_neg, bill_inv, bill_pow, bill_mul_le for (d); ht_eq, Cost.ht_le, ht_nonneg, ht_zero, ht_one, ht_neg, ht_inv, ht_pow, ht_mul_le, ht_div_le, ht_sum_le, ht_add_le, ht_sub_le, ht_natCast, ht_intCast for (e)). (f) is argued here.

*Status:* T1.

**Checks.**

- *Bills over ℚ.* For x = 2, bill 2 is log 2 at the real place and 0 at every finite place, and ht 2 = log 2; prin 2 + bill(1/2) = (log 2, −log 2 at 2) + (0, log 2 at 2) = bill 2, as bill(x⁻¹) = bill x − prin x asks.
- *The sign and the factor in (f).* Over ℚ, prin 2 maps to (2ℤ, −log 2), the Arakelov divisor (2) = [2] − log 2·[∞], with deg^ = log 2 − log 2 = 0 = −deg(prin 2). arch 1 maps to (ℤ, −1) over ℚ, with deg^ = −1, and to (O_K, −2) over ℚ(i), with deg^ = −2 = −[ℚ(i) : ℚ]·deg(arch 1): forgetting mult(v) or the factor [K : ℚ] would give −1.
- *Realisation is a condition.* The function that is (1/3)·log 2 at the embeddings over 2 of ℚ and 0 elsewhere is not a divisor: ‖x‖_2 takes the values 2^k, k ∈ ℤ.
- *Sums cost log #s.* Over ℚ, a = 0 covers 1, and a + arch(log 2) covers 1 + 1 = 2 with equality at the real place: a alone does not cover 2.

### 3.8 The class of place data and its consequences

Let K be a number field.

(a) The *adelic cost* of K is adelicCost K = 100·(1 + log[K : ℚ])² + R_K (`adelicCost`).

(b) The *class of place data* (PlaceAPI; `PlaceAPI`) is the conjunction of the following nine statements, each quantified over number fields K in the lowest universe:

1. *approximation*: for every divisor a of K with adelicCost K ≤ deg a and every b : Place K → K with b(v) = 0 for all but finitely many v and b(v) = b(w) whenever |·|_v = |·|_w, some x ≠ 0 in K has |x − b(v)|_v ≤ exp(a(v)) at every place v;
2. for K Galois over ℚ and v : K → ℂ_p: Unram(K, p) holds if and only if the identity is the only σ ∈ Gal(K/ℚ) inertial at v;
3. for K Galois with Unram(K, p), v : K → ℂ_p and x ∈ K with |v(x)| < 1: |v(x)| ≤ 1/p;
4. for K Galois and v : K → ℂ_p, Frob_v is a Frobenius at v;
5. for K Galois with Unram(K, p) and v : K → ℂ_p, every Frobenius at v equals Frob_v;
6. for K Galois, v : K → ℂ_p and x ∈ K: |v(Frob_v x)| = |v(x)|;
7. for K Galois and every prime p: diffLog(K, p) ≤ log p − log‖[K : ℚ]‖_p, the norm taken in ℂ_p;
8. for K Galois and a finite set s of primes such that Unram(K, p) holds for every prime p ∉ s: R_K ≤ log[K : ℚ] + Σ_(p∈s) log p;
9. for every K and every n ∈ ℕ there are a prime p > n, a ring map v : K → ℂ_p and a ring map ρ : O_K → ℤ/p with |v(x) − ρ(x)| < 1 for every x ∈ O_K, ρ(x) read as an integer in [0, p).

(c) *Without the class.* diffLog(K, p) ≥ 0; Unram(K, p) gives diffLog(K, p) = 0; Unram(K, p) holds for all but finitely many p; and if Unram(K, p) holds for every p ∉ s, s a finite set of primes, then R_K = Σ_(p∈s) diffLog(K, p). The first, second and fourth clauses are RestrictionSpacesOfStationsPartIII §0.14(b).

(d) *Small element.* For every divisor a of K with adelicCost K ≤ deg a, some x ≠ 0 in K is covered by a.

(e) *Numerator and denominator, given the class.* Assume the class of place data. For x ∈ K, put r = ht x + adelicCost K: there are a, b ∈ O_K with b ≠ 0, a = bx, and |σ(a)| ≤ e^r and |σ(b)| ≤ e^r for every σ ∈ Arch K.

(f) *Approximation at the cost log[K : ℚ] + R_K + log 2.* For every divisor a of K with deg a ≥ log[K : ℚ] + R_K + log 2 and every b : Place K → K with b(v) = 0 for all but finitely many v and b(v) = b(w) whenever |·|_v = |·|_w, some x ≠ 0 in K has |x − b(v)|_v ≤ exp(a(v)) at every place v (`exists_ne_zero_abs_sub_le`).

(g) *The class holds.* Each of the nine statements of (b) holds; so the class of place data holds (`placeAPI`).

(h) *Numerator and denominator.* For every x ∈ K, with r = ht x + adelicCost K, there are a, b ∈ O_K with b ≠ 0, a = bx, and |σ(a)| ≤ e^r and |σ(b)| ≤ e^r for every σ ∈ Arch K (`exists_num_den`).

(i) For every integer n ≥ 1 and every finite set s of primes, Σ_(p∈s) v_p(n)·log p ≤ log n; that is, −Σ_(p∈s) log‖n‖_p ≤ log n.

Route.
- (a)–(b) Definitions. Unram, diffLog, Frobenius elements and Frob_v are those of the Conventions of PressureLawsAndTaggedPacketsPartIII, "inertial at v" that of RestrictionSpacesOfStationsPartIII §0.14.
- (c) (T1). RestrictionSpacesOfStationsPartIII §0.14(b) for the first, second and fourth clauses, s containing every prime that divides disc K. Cofiniteness: disc K ≠ 0 (Mathlib `NumberField.discr_ne_zero`), and a nonzero integer has finitely many prime divisors.
- (d) (T1). Apply ArithmeticTensorPrices §2.3 with R_v = a(v)/log 2 at the places of K: 2^(R_v) is a value of the absolute value at v by realisation, and Σ_v n_v·R_v = deg a/log 2, its weights n_v = [K_v : ℚ_p]/[K : ℚ] being the shares of embeddings above v by 3.5(e). Its threshold is (r₂·log(2/π) + (1/2)·log|disc K|)/([K : ℚ]·log 2) ≤ R_K/(2·log 2), and R_K/2 ≤ adelicCost K. The element it gives is covered by a. The collection's declaration takes the class as an instance argument and applies statement 1 with b = 0.
- (e) (T1 given the class). The divisor arch r − bill x (a divisor: exp(−bill x) is realised by 1 or by x⁻¹) has degree r − ht x = adelicCost K by 3.7(b) and (e). (d) gives b ≠ 0 covered by it; then bx is covered by (arch r − bill x) + bill x = arch r, and b by arch r ≥ arch r − bill x (3.7(c)–(d)), so a = bx and b lie in O_K with archimedean bounds e^r.
- (f) (T1). Translate to ArithmeticTensorPrices: at a place of K take the centre b(v) and the radius exp(a(v)), the same at all embeddings inducing the place; 3.5(e) makes deg a the weighted sum Σ_v n_v·a(v) of ArithmeticTensorPrices, whose absolute value at v is |·|_v; realisation is its value-group condition, and the balls are O_(K_v) at almost all v. Apply ArithmeticTensorPrices §2.5 to a′ = a − arch(log 2): deg a′ ≥ log[K : ℚ] + R_K, which is its threshold log₂([K : ℚ]·|disc K|^(1/[K : ℚ])) times log 2. It gives x₁ ∈ K with |x₁ − b(v)|_v ≤ exp(a′(v)) ≤ exp(a(v)) at every v; if x₁ ≠ 0, put x = x₁. Otherwise |b(v)|_v ≤ exp(a(v))/2 at every archimedean v and |b(v)|_v ≤ exp(a(v)) at every finite v, and ArithmeticTensorPrices §2.3 at R_v = a′(v)/log 2, whose threshold is at most R_K/(2·log 2), gives y ≠ 0 with |y|_v ≤ exp(a′(v)) at every v; then |y − b(v)|_v ≤ exp(a(v)) at every v, by the triangle inequality at archimedean places and the ultrametric inequality at finite ones.
- (g) (T1). Statement by statement:
  1. (f), since 100·(1 + L)² ≥ L + log 2 for every L ≥ 0 gives adelicCost K ≥ log[K : ℚ] + R_K + log 2.
  2. RestrictionSpacesOfStationsPartIII §0.14(a)(iii); its classical inputs are the inertia group of a prime and the theorem that p ramifies in K exactly when it divides disc K (Milne, *Algebraic Number Theory*, Theorem 3.35, p. 60).
  3. Unram(K, p) gives e_p = 1 (PressureLawsAndTaggedPacketsPartIII §3.6(a)), so n_𝔭 = f_𝔭 at 𝔭 = 𝔭_v, and ‖v(x)‖^(f_𝔭) = |x|_𝔭 = p^(−f_𝔭·ord_𝔭 x) (Tau Ceti `RingHom.norm_pow_localDegree`): ‖v(x)‖ = p^(−ord_𝔭 x), and a value below 1 has ord_𝔭 x ≥ 1, so it is at most 1/p.
  4. and 5. PressureLawsAndTaggedPacketsPartIII §3.6(a): for K Galois a Frobenius at v exists, so the chosen Frob_v is one; if Unram(K, p), it is unique, the Frobenius element of the prime 𝔭_v (Milne, *Algebraic Number Theory*, "The Frobenius element", p. 141).
  6. Frob_v is a Frobenius at v (statement 4), so for x ∈ 𝔭_v, |v(Frob_v x)| ≤ max(|v(Frob_v x) − v(x)^p|, |v(x)|^p) < 1: Frob_v maps 𝔭_v into itself, so 𝔭_(v∘Frob_v) = 𝔭_v, and 3.9(b) gives |v(Frob_v ·)| = |v(·)| on K.
  7. For K Galois let e, f, g be the common ramification index, residue degree and number of primes over p, so efg = [K : ℚ] (Mathlib `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`). |disc K| is the norm of the different 𝔇_K (Mathlib `NumberField.absNorm_differentIdeal`), so v_p(disc K) = Σ_(𝔭|p) f·v_𝔭(𝔇_K); v_𝔭(𝔇_K) is the different exponent of K_𝔭 over ℚ_p (Tau Ceti `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers` and `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`), at most e − 1 + e·v_p(e) (Tau Ceti `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`, whose valuation of e in K_𝔭 is e·v_p(e)). So diffLog(K, p) ≤ (1 − 1/e + v_p(e))·log p ≤ (1 + v_p([K : ℚ]))·log p = log p − log‖[K : ℚ]‖_p, as e divides [K : ℚ]. When p ∤ disc K both sides are at least 0 = diffLog(K, p).
  8. By (c), R_K = Σ_(p∈s) diffLog(K, p) ≤ Σ_(p∈s) log p − Σ_(p∈s) log‖[K : ℚ]‖_p by statement 7, and the last sum is at most log[K : ℚ] by (i).
  9. PressureLawsAndTaggedPacketsPartIII §3.6(b), first clause.
- (h) (T1). (e) with the class supplied by (g); or directly, by the route of (e) with (d), which does not use the class.
- (i) (T1). n = Π_p p^(v_p(n)) ≥ Π_(p∈s) p^(v_p(n)) (Mathlib `Nat.prod_factorization_pow_eq_self`), and take logarithms; ‖n‖_p = p^(−v_p(n)).

*Needs:* 3.5, 3.6, 3.7, 3.9; ArithmeticTensorPrices §§2.3 and 2.5; GlobalFields §0.5; PressureLawsAndTaggedPackets (Conventions); PressureLawsAndTaggedPacketsPartIII §3.6; RestrictionSpacesOfStationsPartIII §0.14; Tau Ceti `RingHom.norm_pow_localDegree`, `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers`, `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`, `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation`; Mathlib `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.absNorm_differentIdeal`, `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`, `IsGalois`, `Nat.prod_factorization_pow_eq_self`, `Padic.norm_p`.

*Remark.* Statements 4, 5 and 9 are PressureLawsAndTaggedPacketsPartIII §3.6(a)–(b); statement 2 is RestrictionSpacesOfStationsPartIII §0.14(a)(iii) (RestrictionSpacesOfStationsPartIII §1.2(c) takes it as a hypothesis, the one statement of the class that its route uses), and the clause of EllipticCurveEnvironments §4.13(a) for Galois fields says the same; statement 3 rests on Unram(K, p) ⟺ e_p = 1; statement 8 follows from statement 7 and (c) through (i). Statements 7 and 8 are weaker forms, at the base ℚ, of the local step v_P(𝔇) ≤ e − 1 + v_P(e) of Serre's bound for relative discriminants and of that bound (ExplicitNumberFields §0.7, which at the base ℚ gives R_K ≤ (1 − 1/[K : ℚ])·Σ_(p∈s) log p + log[K : ℚ]); the collection proves 7 by traces and 8 from it, without the class. LocalDifferentsThroughEmbeddingsPartII derives statement 7 also from its sharp extension bound. (f) improves the cost of statement 1 from 100·(1 + log[K : ℚ])² + R_K to log[K : ℚ] + R_K + log 2; adelicCost stays the cost of the class, which the roadmaps applying it use.

Locators: OAI26lib RC/Place/API.lean (adelicCost, PlaceAPI with the fields approx, unram_iff, unram_norm, frobeniusAt_spec, eq_frobeniusAt, frobeniusAt_norm, diffLog_le, rdLog_le, exists_split; diffLog_nonneg, Unram.diffLog_eq, cofinite_unram, rdLog_sum for (c); Divisor.small for (d); exists_num_den for (e)); RC/Place/Frobenius.lean (Unram, IsInertia, IsFrobenius, frobeniusAt, diffLog); RC/Analytic/Hartley.lean (rdLog, rdLog_nonneg, for R_K ≥ 0); RC/Place/Complete.lean (approx, placeAPI: the collection's proof of the class, through weak approximation at the finite places and rounding at infinity for statement 1); RC/Place/Wild.lean (diff_bound, nat_log_sum, rd_bound: statement 7 by traces, (i), and statement 8). (f), (h) and the routes of (g) are written here.

*Status:* (a)–(b) definitions; (c), (d), (f)–(i) T1; (e) T1 given the class.

**Checks.**

- *The rationals.* adelicCost ℚ = 100(1 + 0)² + 0 = 100, so (d) asks deg a ≥ 100, while (f) asks deg a ≥ log 2. For x = 3/2, ht x = log 3, r = log 3 + 100, and a = 3, b = 2 satisfy (e) and (h).
- *ℚ(i).* adelicCost ℚ(i) = 100(1 + log 2)² + log 2 ≈ 287.367885, and the cost of (f) is log 2 + log 2 + log 2 ≈ 2.079442.
- *Statement 7 and its sharper form.* For ℚ(i) at 2, diffLog = log 4/2 = log 2 ≈ 0.693147, the route's bound (1 − 1/2 + 1)·log 2 ≈ 1.039721, and the statement's bound log 2 − log‖2‖_2 = 2·log 2 ≈ 1.386294. For ℚ(ζ₈) at 2, disc = 2⁸, diffLog = 2·log 2 ≤ log 2 + 2·log 2.
- *Statement 8.* For ℚ(ζ₈) and s = {2}, R_K = 2·log 2 ≤ log 4 + log 2; for ℚ(√5) and s = {5}, R_K = (log 5)/2 ≤ log 2 + log 5.
- *Statement 3 needs Unram.* In ℚ(i), at the ramified prime 2, |v(1 + i)| = 2^(−1/2) lies strictly between 1/2 and 1; at the split prime 5, |v(2 + i)| is 1/5 or 1.
- *Statement 6 singles out Frobenius elements.* In ℚ(i) at 5, Frob_v = 1, while complex conjugation c maps 𝔭_v = (2 + i) to (2 − i): |v(c(2 + i))| = |v(2 − i)| = 1 ≠ 1/5 = |v(2 + i)|, so an arbitrary element of the Galois group fails the law.
- *Statement 9 needs a split prime.* For ℚ(i), p = 5 and ρ(i) = 3 (i ≡ 3 modulo 2 + i) satisfy it; p = 3, which is inert, admits no ring map ℤ[i] → ℤ/3, as −1 is not a square modulo 3.
- *The inequality (i).* n = 12, s = {2, 3}: 2·log 2 + log 3 = log 12, with equality; n = 1, s = {2}: 0 ≤ 0, while the variant Σ_(p∈s) log p ≤ log n, without the factor v_p(n), fails: log 2 > 0.

### 3.9 Reduction and the centre of an embedding

Let K be a number field, p a prime and v, w : K → ℂ_p ring maps.

(a) red : {z ∈ ℂ_p : |z| ≤ 1} → its residue field, which has characteristic p, is the reduction map; red z = 0 if and only if |z| < 1, and red z = red y if and only if |z − y| < 1. The residue map of v is O_K → residue field, x ↦ red(v(x)); its kernel, the *centre* of v, is the prime 𝔭_v = {x ∈ O_K : |v(x)| < 1}, which lies over (p), is nonzero and is maximal.

(b) 𝔭_v = 𝔭_w if and only if |v(·)| = |w(·)| on K.

(c) If n ≥ 1 and |w(x) − v(x)^n| < 1 for every x ∈ O_K, then |w(·)| = |v(·)| on K, and |w(x) − v(x)^n| < 1 for every x ∈ K with |v(x)| ≤ 1.

Route (T1).
- (a) The closed unit ball of ℂ_p (Mathlib `PadicComplexInt`) is a local ring with maximal ideal {|z| < 1}, which contains p; red is Mathlib `IsLocalRing.residue`. 𝔭_v is Tau Ceti `RingHom.padicPrime` (`RingHom.mem_padicPrime_iff`), a maximal ideal above p (IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e)).
- (b) |v(·)| is the absolute value of Mathlib's place at 𝔭_v normalised by |p| = 1/p (Tau Ceti `RingHom.place_eq_relativeAbsValue_padicPrime`), so equal centres give equal absolute values; conversely the centre is read off the absolute value.
- (c) On O_K, red(w(x)) = red(v(x))^n, which is 0 if and only if red(v(x)) = 0, the residue field being a field and n ≥ 1: 𝔭_w = 𝔭_v, and (b) gives |w(·)| = |v(·)|. For x ∈ K with |v(x)| ≤ 1, the integral form of weak approximation (PressureLawsAndTaggedPacketsPartIII §3.6(c)) gives y ∈ O_K with |v(y) − v(x)| < 1 and |w(y) − w(x)| < 1, w inducing the absolute value of v; then red(w(x)) = red(w(y)) = red(v(y))^n = red(v(x))^n.

*Needs:* 3.5; IdelicReciprocityCountsAndCyclotomicClassGroups §1.2; PressureLawsAndTaggedPacketsPartIII §3.6; Tau Ceti `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.place_eq_relativeAbsValue_padicPrime`; Mathlib `PadicComplexInt`, `IsLocalRing.residue`, `PadicComplex`.

Locators: OAI26lib RC/Place/Residue.lean (cpRes, cpRed, cpRed_zero, cpRed_eq, cpResEmb, padCenter, mem_padCenter, padBase, padCenter_ne, padCenter_eq, padCongr_norm, padCongr_ext).

*Status:* T1.

**Checks.**

- *Degree-one residue fields.* For n = p and w = v, the hypothesis of (c), |v(x) − v(x)^p| < 1 on O_K, holds exactly when the residue field at 𝔭_v is ℤ/p, since red(z)^p = red(z) holds on it and on no larger finite field.
- *Equal centres, different embeddings.* In ℚ(i) at the inert prime 3, the two embeddings have the same centre (3) and equal absolute values, as (b) asks, but different residue maps, as their contact 0 records (2.4).

### Examples

ℚ with ht(3/2) = log 3 and adelicCost ℚ = 100; ℚ(i) at 2, 3 and 5 for the weights, the product formula, statements 3, 6 and 9; ℚ(ζ₈) and ℚ(√5) for statements 7 and 8; the Arakelov divisors (2) over ℚ and the image of arch 1 over ℚ(i).

### Dependencies

3.5 needs the Conventions of PressureLawsAndTaggedPackets, IdelicReciprocityCountsAndCyclotomicClassGroups §1.2, GlobalFields §0.5, and Mathlib's and Tau Ceti's heights. 3.6 needs 3.5 and the same count. 3.7 needs 3.5, 3.6 and ArakelovGeometryAndAbelianHeights §1.7. 3.8 needs 3.5, 3.6, 3.7 and 3.9(b), ArithmeticTensorPrices §§2.3 and 2.5, the same count, PressureLawsAndTaggedPacketsPartIII §3.6 and RestrictionSpacesOfStationsPartIII §0.14. 3.9 needs 3.5, IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 and PressureLawsAndTaggedPacketsPartIII §3.6.

## Layer 4: worlds and adelic sums

This layer moves from a fixed number field to all of them at once: a world is a place of ℂ, an automorphism of ℂ or a pad, and every number field K ⊆ ℂ receives from each world the place it induces. Functions of worlds that factor through the places of one number field, and vanish over almost all primes, have an adelic sum that is the normalised sum psum of the induced function, whatever the field.

### 4.10 Worlds and their absolute values

A *world* w (`World`) is a place of ℂ in the sense of EllipticCurveEnvironments §4.11(a): an automorphism g of ℂ, with |z|_w = |g(z)| (an *archimedean* world), or a pad g : ℂ → ℂ_p at a prime p, with |z|_w = ‖g(z)‖ (a world *over p*, a *finite* world); |z|_w is `World.abs`. Then:

(a) |·|_w is an absolute value on ℂ, nonarchimedean exactly when w is finite; for q ∈ ℚ, |q|_w = |q| at an archimedean world and |q|_w = ‖q‖_p at a world over p; for n ∈ ℤ, |n|_w = 1 at a world over p if and only if p ∤ n, and |p|_w = 1/p at a world over p; for 0 ≠ n ∈ ℤ, |n|⁻¹ ≤ |n|_w ≤ |n| and 1 ≤ |n|, and likewise for n ∈ ℕ; and z^n = 1 with n > 0 gives |z|_w = 1.

(b) loss_w(r) = r at an archimedean world and 1 at a finite one. |x ± y|_w ≤ loss_w(2)·max(|x|_w, |y|_w); and for r ≥ 0, a finite set s and f_i ∈ ℂ with |f_i|_w ≤ r for i ∈ s, |Σ_(i∈s) f_i|_w ≤ loss_w(#s)·r.

Route (T1). The triangle inequality at archimedean worlds and the ultrametric inequality at finite ones; g is the identity on ℚ, and ‖·‖ on ℂ_p extends the norm of ℚ_p (Mathlib `PadicComplex.norm_extends'`, `Padic.norm_intCast_eq_one_iff`, `Padic.norm_p`). |n|_w ≥ |n|⁻¹ for n ≠ 0: by the product formula over ℚ (3.6(b)), Π_ℓ ‖n‖_ℓ = |n|⁻¹ with every factor at most 1. For s empty the sum is 0 ≤ loss_w(0)·r.

*Needs:* 3.6; EllipticCurveEnvironments §4.11; Mathlib `PadicComplex`, `PadicComplex.norm_extends'`, `Padic.norm_intCast_eq_one_iff`, `Padic.norm_p`.

Locators: OAI26lib RC/EC/World.lean (v_inf, v_fin, inf_int, not_ultra, v_rat_inf, v_rat_fin, v_int_fin, v_int_unit, v_p, v_int_both, v_nat_both, v_of_pow, loss, loss_inf, loss_fin, v_add, v_sub, v_sum); the definition of worlds is the collection's World in RC/EC/Atlas.lean, which EllipticCurveEnvironments §4.11(a) states.

*Status:* T1.

**Checks.**

- *A world over 2.* For x = y = 1, |2|_w = 1/2 ≤ loss_w(2)·1 = 1; at an archimedean world |1 + 1|_w = 2 = loss_w(2)·1, with equality, so loss_w(2) = 2 cannot be lowered there.
- *Both bounds on integers.* At a world over 3, |12|_w = 1/3, and 1/12 ≤ 1/3 ≤ 12.

### 4.11 Action on worlds, places and field-finite functions

Let K ∈ Amb be a number field.

(a) For a world w and g ∈ AutC, w·g is the world w∘g, the composite of g with the automorphism or pad of w (`World.act`): |x|_(w·g) = |g(x)|_w, w·(gh) = (w·g)·h and w·1 = w. place_K(w) ∈ Place K is the restriction of w to K (`World.place`): place_K(w) = arch(g|_K) for an archimedean world g, and fin(p, g|_K) for a pad g at p. place_K is onto, |x|_(place_K(w)) = |x|_w for x ∈ K, it is compatible with restriction to K ⊆ L, and place_K(w) = place_K(w′) if and only if w = w′·g for some g fixing K.

(b) w lies over the prime p, or is archimedean, as its kind says. For f : World → ℝ, Over(K, f) means f(w) = f(w′) whenever place_K(w) = place_K(w′); Over(K, f) implies Over(L, f) for K ⊆ L. f is *field-finite* (WFinite f; `World.IsFieldFinite`) if Over(K, f) holds for some number field K ⊆ ℂ and, for all but finitely many primes p, f(w) = 0 for every world w over p. Field-finite functions are closed under translation w ↦ f(w·g), sums, differences, maximum, minimum, products, negation, constant multiples, finite sums, and every operation φ : ℝ × ℝ → ℝ with φ(0, 0) = 0 applied pointwise; two of them are Over a common number field.

(c) *Averages.* For a number field K and an algebraically closed field A of characteristic 0, every ring map K → A has exactly [L : K] extensions to a number field L ⊇ K, and for f on the ring maps K → A the mean over the ring maps τ : L → A of f(τ∘i), i the inclusion K ⊆ L, is the mean of f over the ring maps K → A. For f : Place K → ℝ with finite support, psum f = (mean over σ ∈ Arch K of f(arch σ)) + Σ_(p∈s) (mean over v : K → ℂ_p of f(fin(p, v))) for every finite set s of primes containing those of the finite support of f; and psum(f∘res) = psum f for an extension L ⊇ K of number fields, res : Place L → Place K the restriction.

Route (T1).
- (a) Surjectivity is 1.2(b): every ring map K → ℂ or K → ℂ_p is the restriction of an automorphism of ℂ or of a pad. place_K(w) = place_K(w′) means that w and w′ are of the same kind, over the same prime, with maps e, e′ (automorphisms or pads) that agree on K; then g = e′⁻¹∘e fixes K and w = w′·g; conversely w = w′·g with g fixing K gives e|_K = e′|_K.
- (b) Closure under operations: take the common number field K ⊔ L (1.2(a)) and the union of the finite exceptional sets of primes. Translation: if f is Over K, w ↦ f(w·g) is Over g(K), since w = w′·h with h fixing g(K) gives w·g = (w′·g)·(g⁻¹hg) with g⁻¹hg fixing K, and w·g lies over the same prime as w.
- (c) The extensions of σ : K → A to L are the K-algebra maps L → A for the K-algebra structure σ on A, of which there are [L : K] (Mathlib `AlgHom.card`, L/K being separable), and at least one exists (Mathlib `IsAlgClosed.lift`); group the ring maps of L by their restriction. The formula for psum groups the places of K by kind and prime, each prime having n_K places over it (3.5(b)); a place of K has [L : K] places of L over it, archimedean and p-adic alike, which gives psum(f∘res) = psum f.

*Needs:* 1.1, 1.2, 3.5, 4.10; Mathlib `AlgHom.card`, `IsAlgClosed.lift`, `PadicComplex.isAlgClosed`, `Complex.isAlgClosed`, `finsum`.

Locators: OAI26lib SF/Green/Base.lean (wact, place, Over, WFinite); SF/Green/World.lean (v_wact, wact_mul, wact_one, place_surjective, place_abs, restrict_place, place_wact, place_eq_iff, over_iff, Over.mono, and the closure lemmas of WFinite: congr, zero, map₂, add, sub, max, min, mul, neg, const_mul, mul_const, sum, wact); SF/Green/Embeddings.lean (restrictPlace, card_embeddings_over, expect_embeddings_restrict, psum_expect, psum_restrict) for (c).

*Status:* T1.

**Checks.**

- *Worlds over ℚ.* For K = ℚ, place_ℚ(w) depends only on the kind of w and its prime, so every function of the prime alone is Over ℚ.
- *The action moves places.* For K = ℚ(i), a pad e at 5 with |e(2 + i)| = 1/5, and g complex conjugation, |2 + i|_(w·g) = |e(2 − i)| = 1: place_K(w·g) ≠ place_K(w), as g does not fix K. At an archimedean world, place_K(id) and place_K(conj) are the two embeddings of ℚ(i) into ℂ: distinct places with equal absolute values.
- *Averages over a quadratic extension.* For K = ℚ, L = ℚ(i) and A = ℂ, the unique ring map ℚ → ℂ has [L : K] = 2 extensions, and the mean over them of a function of the restriction is its value.

### 4.12 The adelic sum

(a) A linear map L from all functions World → ℝ to ℝ is an *adelic sum* (`IsAdelicSum`) if, for every number field K ∈ Amb and every f : Place K → ℝ of finite support, L(f∘place_K) = psum f. asum is an adelic sum, chosen. On functions that are not field-finite its value is arbitrary.

(b) An adelic sum exists (`exists_isAdelicSum`). Every adelic sum, asum in particular, is additive and homogeneous, agrees on equal functions, vanishes at 0 and commutes with finite sums; on field-finite functions it is monotone (`IsAdelicSum.mono`) and nonnegative on nonnegative functions, invariant under the action of AutC (L(w ↦ f(w·g)) = L f; `IsAdelicSum.map_comp_act`), and equal to psum of the induced function for every number field K over which the function is.

(c) For x ∈ alg with x ≠ 0, |x|_w = 1 for every world over all but finitely many primes; for every x ∈ alg, w ↦ log|x|_w is field-finite and every adelic sum kills it, asum(w ↦ log|x|_w) = 0 (`IsAdelicSum.map_log_abs_eq_zero`; for x = 0 the function is 0). For x ∈ ℝ and f a function on primes vanishing outside a finite set s, the function wbase(x, f), equal to x at archimedean worlds and to f(p) at worlds over p, is field-finite and every adelic sum takes the value x + Σ_(p∈s) f(p) on it; winf x = wbase(x, 0) has asum(winf x) = x.

Route (T1).
- (b) A function f Over K is f_K∘place_K for a unique f_K : Place K → ℝ, place_K being onto (4.11(a)), and f_K has finite support when f is field-finite. On the subspace of the functions of this form, put asum f = psum f_K for a number field K over which f is: this does not depend on K, because for L ⊇ K the induced function on Place L is f_K∘res and psum(f_K∘res) = psum f_K (4.11(c)); it is linear there. Extend to all functions by a linear map on a complement (Mathlib `LinearMap.exists_extend`); asum is then fixed by choice (`Classical.epsilon` of the property). For every adelic sum L and every field-finite f Over K, L f = psum f_K by the property, so the laws on field-finite functions hold for every adelic sum. Monotonicity and nonnegativity are those of psum (3.5(b)), two field-finite functions being Over a common number field (4.11(b)). Invariance: f(·g) is Over g(K) (4.11(b)), and its induced function is f_K composed with the bijection Place g(K) → Place K given by the isomorphism g|_K, which preserves psum.
- (c) For x in a number field K = ℚ(x) (1.2(a)), w ↦ log|x|_w is prin x ∘ place_K (4.11(a)), field-finite by 3.5(d), and its sum is psum(prin x) = 0 by 3.6(b). wbase(x, f) is Over ℚ, and over ℚ the mean over the one ring map into ℂ_p of a constant is that constant.

*Needs:* 1.2, 3.5, 3.6, 4.11; Mathlib `LinearMap.exists_extend`; Lean `Classical.epsilon`.

Locators: OAI26lib SF/Green/Base.lean (asum); SF/Green/Asum.lean (lift_psum_le_field, asum_spec, asum_congr, asum_zero, asum_add, asum_neg, asum_sub, asum_const_mul, asum_mul_const, asum_sum, asum_lift, asum_nonneg, asum_mono, asum_wact, cofinite_v_le_one, cofinite_v_eq_one, WFinite.log_v, asum_log_v, wbase, WFinite.wbase, asum_wbase, winf, WFinite.winf, asum_winf).

*Status:* T1.

**Checks.**

- *Not a count of worlds.* For f = winf 1, asum f = 1, although f is nonzero at every archimedean world, of which there are as many as automorphisms of ℂ.
- *The product formula at worlds.* For x = 2, the function w ↦ log|2|_w is log 2 at archimedean worlds, −log 2 over 2 and 0 elsewhere; it is wbase(log 2, f) with f(2) = −log 2, so asum = log 2 − log 2 = 0, as (c) asks.
- *Field-finiteness is needed.* The constant function 1 is Over ℚ but nonzero over every prime, so it is not field-finite; (a) fixes asum(winf 1) = 1 but leaves the value on the function that is 1 at the finite worlds and 0 elsewhere arbitrary, so asum(1) is not determined and monotonicity cannot be asserted for it.

### Examples

The function winf 1 and the product formula for 2 at the worlds; ℚ(i) with a pad at 5 and complex conjugation moving its places; worlds over 2 and 3 with the values of integers.

### Dependencies

4.10 needs 3.6 and EllipticCurveEnvironments §4.11. 4.11 needs 1.1, 1.2, 3.5 and 4.10. 4.12 needs 1.2, 3.5, 3.6 and 4.11.

## Relation to the manuscript

OAI26TSF Definition 2.3 (p. 18) normalises the different of the completion H_w of a number field H at a place w over a prime q by v_q(q) = 1 and defines the last upper ramification break; Definition 2.7 (p. 20) defines the log root discriminant δ(H) as the sum over primes q and places w | q of n_w·d_w(H)·log q, and the paragraphs after it (pp. 20–21) state the bounds on it. The differences, one each:

1. The manuscript weighs the places w | q by n_w = [H_w : ℚ_q]/[H : ℚ]; this roadmap averages over all embeddings into ℂ_p, which gives the same weights by the count of embeddings above a place (3.5(e)).
2. The manuscript's approximation (display (2.2), in the paragraph after Definition 2.8, and the paragraphs after it on rounding and on scaling by one element, p. 21) has a constant O(1 + δ(H)) left implicit; here the class of place data has the explicit cost adelicCost K = 100(1 + log[K : ℚ])² + R_K, and 3.8(f) the cost log[K : ℚ] + R_K + log 2, both with arbitrary centres.
3. The manuscript works with completions H_w and local Galois groups; this roadmap works with isomorphisms ℂ ≅ ℂ_p and the inertia subgroup of AutC (2.4(b)).

## Downstream consumers

The family cites this roadmap in its own numbering, §n being the section with minor id n (Conventions).

- LocalDifferentsThroughEmbeddingsPartII: it uses 1.1(d)–(e), 1.2, 2.3(a), 2.3(c), 2.3(e), 2.4(a)–(b) with the Remark of 2.4, 3.6, statement 7 of 3.8(b), 3.8(c) and 3.9, and states the laws of local differents and root discriminants with their closed term.
- EllipticCurveTorsorPoints: it uses 1.1(d)–(e), 1.2(a)–(h), 2.3(a), 2.3(d)–(f), 2.4(a)–(b), 3.5(c), 3.5(e), 3.6(c), 3.8(a) and statements 7 and 8 of 3.8(b), 4.10(a), 4.11(a)–(c) and 4.12(a)–(c).
- AmbientAbelianVarieties: it uses the Conventions, 1.1(d), 1.2(a), 4.11(a) and 4.12(b)–(c).
- ArcsAndDiscsOnAmbientAbelianVarieties: it uses 1.1(d), adelicCost (3.8(a)), statement 1 of the class and 4.12(c).
- SmallSectionsOnAmbientAbelianVarieties: it uses the Conventions, 1.1(d), 1.2(d), 2.3(a), 2.4(a)–(b), 3.5(d), statement 1 of the class, 3.9(a) and 4.12(c).
- EllipticCurveEnvironmentsPartIII: it uses 1.1(d)–(e), 1.2(b)–(c) and 4.10.

## Scope and ownership

This roadmap owns, in the normalisation of the collection (number fields inside ℂ, places as embeddings each counted once, sums over places divided by the degree):

- the calculus of subfields of ℂ under AutC, fixing subgroups of number fields with their index, normal closures in ℂ, and actions of fixing subgroups on sets with their fields of definition (Layer 1);
- pads, padQ, padAlg, isometric transport, density, contacts, the local different read through a pad, ur e and inertia e (Layer 2);
- Place K with psum, ht, integrality, the product formulas, real divisors with covering and bills, the comparisons with Mathlib's places and heights (3.5(e), 3.6(c)) and with Arakelov divisors (3.7(f)), the adelic cost, the class of place data, its proof and its consequences, approximation at the cost log[K : ℚ] + R_K + log 2, and the reduction of p-adic embeddings (Layer 3);
- absolute values at worlds, the action of AutC on worlds, place_K, Over, field-finite functions and the adelic sum (Layer 4).

It leaves to named roadmaps:

- the Galois theory of ℂ over its subfields in general: statements 1–3 of BelyiMaps §10.5 and Tau Ceti's theorems on algebraically closed fields; the cardinality and extension statements of DeligneWeightsAndPurity §0.5, used in the form Tau Ceti states them, which is also the form of the clauses (v)–(vii) that GlobalAndLocalRegisters adds to DeligneWeightsAndPurity as a section of their own at the end of that roadmap's Layer DWP.0;
- the isometric Galois action on ℂ_p and the inertia group as the residue-trivial automorphisms: PadicPeriodRings §§0.5 and 1.1;
- the normalised different of a local extension: SmallRamificationAndAbelianVarietyBaseCases §1.1 and Tau Ceti; the laws of local differents, the identification of the sum of contacts with d_𝔭·log p, and the sum formula for the discriminant: LocalDifferentsThroughEmbeddingsPartII;
- completions and the places above a locally compact place: GlobalFields §§0.2–0.4, and the count of the embeddings into an algebraically closed complete field above a place: GlobalFields §0.5;
- the prime of a p-adic embedding and its completion: IdelicReciprocityCountsAndCyclotomicClassGroups §1.2;
- heights in the place normalisation and their laws: Mathlib and Tau Ceti; Arakelov divisors: ArakelovGeometryAndAbelianHeights §1.7;
- the adelic Minkowski lemma and the covering by adelic balls: ArithmeticTensorPrices §§2.3 and 2.5;
- Arch K, finite places and R_K: PressureLawsAndTaggedPackets (Conventions); Unram, diffLog, Frobenius elements, split primes and the integral form of weak approximation: PressureLawsAndTaggedPacketsPartIII (Conventions and §3.6); inertia at an embedding and the laws of diffLog: RestrictionSpacesOfStationsPartIII §0.14;
- worlds, the places of ℂ: EllipticCurveEnvironments §4.11(a);
- Serre's bound for relative discriminants: ExplicitNumberFields §0.7, compared in the Remark of 3.8.

Already in the library, and cited rather than restated: the norm of an element of a number field as the product of its images under the embeddings into an algebraically closed field of characteristic 0, Mathlib `Algebra.norm_eq_prod_embeddings` (the first formula of 3.6(a)); and the laws of the absolute height that Tau Ceti states, nonnegativity, the values at 0, 1 and the natural numbers, invariance under inversion and the law for powers (`NumberField.zero_le_absLogHeight₁`, `NumberField.absLogHeight₁_zero`, `NumberField.absLogHeight₁_one`, `NumberField.absLogHeight₁_natCast`, `NumberField.absLogHeight₁_inv`, `NumberField.absLogHeight₁_pow`; the corresponding laws of 3.7(e)).

## Exact supplier contracts

### From Mathlib

- Fields: `IntermediateField`, `IntermediateField.adjoin`, `IntermediateField.fixedField`, `IntermediateField.fixingSubgroup`, `IntermediateField.fixingSubgroup_le` (fixing subgroups reverse inclusion), `IntermediateField.fixingSubgroup_sup`, `IntermediateField.fixingSubgroup_bot`, `IntermediateField.normalClosure`, `normalClosure_le_iff`, `Algebra.IsAlgebraic.isNormalClosure_normalClosure`, `IsNormalClosure.normal`, `AlgHom.fieldRange_of_normal` (a normal subfield is mapped onto itself), `IsGalois`, `algebraicClosure`, `Normal.minpoly_eq_iff_mem_orbit` (conjugates are Galois translates), `Field.exists_primitive_element`, `minpoly`, `AlgHom.card` (a finite separable extension has [L : K] embeddings into an algebraically closed field), `IsAlgClosed.lift`, `Complex.isAlgClosed`, `faithfulSMul_iff_algebraMap_injective`, `MulSemiringAction.toAlgAut`.
- Actions and cardinals: `MulAction`, `MulAction.orbitEquivQuotientStabilizer`, `Cardinal.mk_complex` (#ℂ = 𝔠), `UniformSpace.secondCountable_of_separable`, `continuum_le_cardinal_of_nontriviallyNormedField` (a complete nontrivially normed field has at least 𝔠 elements), `LinearMap.exists_extend`; and, from Lean core rather than Mathlib, `Classical.epsilon`.
- p-adic fields: `PadicComplex` with `PadicComplex.isAlgClosed` and `PadicComplex.norm_extends'` (the norm extends that of ℚ_p, ‖p‖ = 1/p), `PadicComplexInt`, `PadicAlgCl`, `Padic.denseRange_ratCast`, `Padic.norm_p`, `Padic.norm_intCast_eq_one_iff`, `Subfield.topologicalClosure`, `IsLocalRing.residue`.
- Number fields: `NumberField.RingOfIntegers`, `NumberField.discr`, `NumberField.discr_ne_zero`, `NumberField.absNorm_differentIdeal` (|disc K| is the norm of the different), `Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`, `NumberField.Embeddings.card` (n_K ring maps into an algebraically closed field of characteristic 0), `NumberField.InfinitePlace`, `NumberField.InfinitePlace.mult`, `NumberField.InfinitePlace.card_filter_mk_eq` (mult(v) embeddings induce v), `NumberField.FinitePlace`, `NumberField.FinitePlace.mk_apply`, `NumberField.FinitePlace.norm_def` (|x|_𝔭 = N(𝔭)^(−ord_𝔭 x)), `NumberField.FinitePlace.prod_eq_inv_abs_norm`, `NumberField.prod_abs_eq_one` (the product formula with weights), `Algebra.norm`, `Algebra.norm_eq_prod_embeddings` (the norm is the product of the embeddings into an algebraically closed field) with `RingHom.equivRatAlgHom` (ring maps from a field of characteristic 0 are its ℚ-algebra maps).
- Heights and logarithms: `Height.logHeight₁`, `Height.totalWeight`, `NumberField.totalWeight_eq_finrank`, `NumberField.logHeight₁_eq` (the height as a weighted sum of log⁺ over places), `Rat.logHeight₁_eq_log_max`, `NumberField.absLogHeight₁`, `Height.logHeight₁_neg`, `Height.logHeight₁_mul_le`, `Height.logHeight₁_sum_le`, `Height.logHeight₁_add_le`, `Height.logHeight₁_sub_le`, `Real.log` (log 0 = 0), `Real.posLog`, `AbsoluteValue`, `finsum` (0 on infinite supports), `Nat.prod_factorization_pow_eq_self`, `Real.log_nat_eq_sum_factorization`.

### From Tau Ceti

- `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` (algebraically closed fields over a ring with equal transcendence degrees are isomorphic over it), `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (an injective map of a countable ring into two uncountable algebraically closed fields of equal cardinality extends to an isomorphism), `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` and `TauCeti.IsAlgClosed.fixedField_top_eq_bot` (the fixed field of Aut(Ω/K) is K for K perfect), `Transcendental.exists_algEquiv_apply_eq_add_one` (FieldTheory/IsAlgClosed/Embedding.lean and Automorphism.lean).
- `IntermediateField.fixingSubgroup_fixedField_of_fixingSubgroup_le` and `IntermediateField.relfinrank_fixedField_eq_relIndex` (FieldTheory/Galois/ClosedSubgroup.lean, FiniteIndex.lean): statements 2 and 3 of BelyiMaps §10.5.
- `PadicComplex.separableSpace` and `TauCeti.mk_le_continuum_of_secondCountableTopology` (#ℂ_p ≤ 𝔠).
- The Galois action on `PadicComplex` (NumberTheory/Padics/Complex/GaloisAction.lean): `UniformSpace.Completion.algEquiv_smul_coe` (the action extends that on PadicAlgCl p) and `IsIsometricSMul.norm_smul` (it is isometric).
- `TauCeti.localRootDiscrExp`, `TauCeti.localRootDiscrExp_eq_differentExponent_div_ramificationIndex` (NumberTheory/LocalField/Discriminant/Normalized.lean), `TauCeti.differentExponent_le_ramificationIndex_sub_one_add_natCastValuation` (NumberTheory/LocalField/Different/Wild.lean: d ≤ e − 1 + v_L(e)), `TauCeti.maximalUnramifiedExtension_eq_adjoin` and `TauCeti.mem_maximalUnramifiedExtension_of_pow_eq_one` (NumberTheory/LocalField/Unramified/Maximal.lean).
- `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers` (RingTheory/DedekindDomain/Different/Completion.lean) and `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal` (NumberTheory/NumberField/LocalGlobal/Different/Exponent.lean): the different exponent of a completion is the multiplicity of its prime in the different.
- `RingHom.padicPrime`, `RingHom.mem_padicPrime_iff`, `RingHom.place_eq_relativeAbsValue_padicPrime`, `RingHom.norm_pow_localDegree` (NumberTheory/NumberField/FinitePlace/Padic/Embedding.lean: the prime of a p-adic embedding, and ‖σ(x)‖^(n_𝔭) = |x|_𝔭), `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq` (an embedding into PadicAlgCl p inducing each prime above p), `NumberField.FinitePlace.localDegree` (e_𝔭f_𝔭).
- `NumberField.absLogHeight₁_eq_div` (the absolute height is the relative one divided by the degree), `NumberField.zero_le_absLogHeight₁`, `NumberField.absLogHeight₁_zero`, `NumberField.absLogHeight₁_one`, `NumberField.absLogHeight₁_natCast`, `NumberField.absLogHeight₁_inv`, `NumberField.absLogHeight₁_pow` (NumberTheory/Height/NumberField.lean): the laws of the absolute height used in 3.7(e).

### From TauCetiRoadmap.BelyiMaps

- §10.5, statements 1–3: the fixed field of Aut(ℂ/K) is K; a subgroup of Aut(ℂ) containing Aut(ℂ/K) for a finite extension K of its fixed field is closed; the degree of the fixed field of a closed subgroup of finite index is the index. Used in 1.1(d) and 1.2(c)–(d), through the Tau Ceti declarations named there.

### From TauCetiRoadmap.DeligneWeightsAndPurity

- §0.5(ii): extension of embeddings of countable subfields to isomorphisms of algebraically closed fields of cardinality 𝔠. Used in 1.2(b) for pads, with #ℂ_p = 𝔠 from the Tau Ceti and Mathlib declarations named there. §0.5(iv), moving a transcendental, is the case K = ℚ of 1.1(b), named there for comparison.

### From TauCetiRoadmap.PadicPeriodRings

- §0.5: the inertia group of an algebraic closure as the automorphisms acting trivially on the residue field (2.4(b)).
- §1.1: the Galois group of an algebraic closure acts on its completion by isometries, each action the unique continuous extension (2.3(b), 2.3(e), 2.4(b)).

### From TauCetiRoadmap.GlobalFields

- §§0.2–0.4: completions, normalised absolute values, places above a locally compact place with the norm formula.
- §0.5 (embeddings into an algebraically closed complete field): for a finite extension L/K, a locally compact place v of K and an algebraically closed field Ω, complete for an absolute value |·|, with a continuous embedding K_v → Ω, each K-embedding τ : L → Ω whose absolute value |τ(·)| induces a given place w | v extends uniquely to a continuous K_v-embedding L_w → Ω and has ‖x‖_w = |τ(x)|^(c·n_w) for x ∈ L, where c > 0 is the exponent with ‖y‖_v = |y|^c on K_v; and when L/K is separable these embeddings number exactly n_w = [L_w : K_v]. Used in 3.5(c), 3.5(e), 3.6(c), 3.8(d) and 3.8(f), at the base ℚ with Ω = ℂ or Ω = ℂ_p, where c = 1 (the completions of ℚ being ℝ and ℚ_p, each with its own absolute value inside Ω), a complex place w of the number field enters through n_w = 2 and a real one through n_w = 1, and every extension is separable. Its special cases at the pins are Mathlib `NumberField.InfinitePlace.card_filter_mk_eq` (infinite places, Ω = ℂ) and Tau Ceti `RingHom.norm_pow_localDegree`, `RingHom.adicCompletionExtension` and `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq` (a number field into a normed ℚ_p-algebra), with IdelicReciprocityCountsAndCyclotomicClassGroups §1.2(e).

### From TauCetiRoadmap.SmallRamificationAndAbelianVarietyBaseCases

- §1.1: the normalised different d(E) = δ/e of a finite extension E of ℚ_p, with its value 1 for ℚ₂(i) and 3/2 for ℚ₂(√2) (2.4(a)).

### From TauCetiRoadmap.ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups

- §1.2(e): the integers x with ‖σ(x)‖ < 1 form a prime of a number field above p, whose valuation is equivalent to ‖σ(·)‖, and σ extends continuously to the completion (3.5(e), 3.9).

### From TauCetiRoadmap.ArithmeticTensorPrices

- §2.3: the adelic Minkowski lemma with closed bounds, at the threshold (r₂·log(2/π) + (1/2)·log|disc K|)/[K : ℚ] in natural logarithms (3.8(d), 3.8(f)).
- §2.5: covering by adelic balls at the threshold log[K : ℚ] + R_K in natural logarithms (3.8(f)). Both use the weights n_v = [K_v : ℚ_p]/[K : ℚ], read here through 3.5(e).

### From TauCetiRoadmap.ArakelovGeometryAndAbelianHeights

- §1.7: Arakelov divisors (𝔞, λ) of Spec O_K, their degree deg^, principal divisors (f) and the hermitian modules O(D) (3.7(f)).

### From TauCetiRoadmap.PressureLawsAndTaggedPackets

- Conventions: Arch K, finite places (p, ι_v) with ι_v : K → ℂ_p, n_K and R_K = log|disc K|/n_K.

### From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

- Conventions: Unram, diffLog, Frobenius elements at an embedding and the chosen Frob_v.
- §3.6(a): for K Galois, Frobenius elements at v exist, are unique when Unram(K, p), and Unram(K, p) holds if and only if e_p = 1 (statements 3–5); §3.6(b), first clause: primes p > n with a ring map O_K → ℤ/p close to an embedding (statement 9); §3.6(c): the integral form of weak approximation (3.9(c)).

### From TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

- §0.14(a)(iii): for K Galois, Unram(K, p) holds if and only if the identity is the only automorphism inertial at a given v : K → ℂ_p (statement 2).
- §0.14(b): diffLog(K, p) ≥ 0, diffLog(K, p) = 0 when Unram(K, p), and R_K = Σ_(p∈s) diffLog(K, p) for s containing the primes dividing disc K (3.8(c)).

### From TauCetiRoadmap.EllipticCurveEnvironments

- §4.11(a): places of ℂ, the worlds of Layer 4, with their absolute values. The clause of §4.13(a) for Galois fields is compared in the Remark of 3.8.

## References

- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition, repository openai/math, folder preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026; machine-written, not refereed. Cited for Definitions 2.3 (p. 18) and 2.7 (p. 20), the paragraphs after Definition 2.7 (pp. 20–21) and display (2.2) with the paragraphs after it (p. 21), in the comparison after Layer 4, and for Definition 2.17 (p. 37), in the Conventions.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository openai/math, folder lean/OAI, commit 25d68c0; machine-written, not refereed. Cited by path and declaration name for the collection's statements of §§1–12.
- [MilneANT] J. S. Milne, *Algebraic Number Theory*, course notes, version 3.08 (July 19, 2020), on the author's page. Cited for Proposition 2.19 (p. 31), Theorem 3.35 (p. 60), Theorem 7.13 (p. 111), Theorem 7.38 (p. 123), Proposition 8.2 (p. 136), Lemma 8.6 (p. 137), Theorem 8.8 (p. 138) and the Frobenius element (p. 141).
