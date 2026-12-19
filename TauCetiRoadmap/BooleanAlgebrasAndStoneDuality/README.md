# Roadmap: Boolean algebras and Stone duality

**Summary.** This roadmap develops Stone's duality between Boolean algebras and Stone spaces
(compact, Hausdorff, totally disconnected spaces, Mathlib's profinite spaces) and its classical
applications. The Stone space of a Boolean algebra `B` is the prime spectrum of its Boolean ring
(symmetric difference and meet), with the Zariski topology; its points are the prime ideals of
`B`, the complements of the ultrafilters. Mathlib already identifies `B` with the clopen subsets
of this spectrum; the roadmap supplies the rest of the duality and the theorems that use it.

The headline theorems are these.

- *Stone duality.* Sending a profinite space to its Boolean algebra of clopen sets, and a
  continuous map to preimage, is an equivalence between the category of profinite spaces and the
  opposite of the category of Boolean algebras. Along the way: the prime spectrum of every
  Boolean ring is Hausdorff and totally disconnected; every compact Hausdorff totally
  disconnected space is the spectrum of its clopen algebra; every continuous map between spectra
  of Boolean rings is induced by exactly one ring homomorphism; and a homomorphism is injective
  (surjective) exactly when its dual map is surjective (injective).
- *Complete algebras.* A Boolean algebra is complete if and only if its Stone space is
  extremally disconnected, and (Sikorski) if and only if every homomorphism from a subalgebra of
  a Boolean algebra `C` into it extends to all of `C`.
- *Free algebras.* For every set `S`, the clopen algebra of the generalized Cantor space
  `S → Bool` is free on the coordinate clopen sets.
- *The countable atomless algebra.* The Stone space of a Boolean algebra is homeomorphic to
  Cantor space if and only if the algebra is countable, nontrivial and atomless; any two
  countable, nontrivial, atomless Boolean algebras are isomorphic.

The roadmap builds on Mathlib's prime spectra (compactness, basic open sets, the clopen sets as
idempotents, lying over), its categories of Boolean algebras and of profinite spaces, and
Gleason's theorem that
extremally disconnected compact Hausdorff spaces are projective, which carries Sikorski's theorem.
It uses Brouwer's characterization of Cantor space from CantorSetAndCompactMetricSpaces. It sits
next to Forcing, which builds the Boolean completion of a forcing order, and AnalyticStacks, which
states Stone duality for spectral spaces and distributive lattices.

Layer 1 shows that spectra of Boolean rings are Stone spaces and recovers every Stone space from
its clopen algebra. Layer 2 proves the duality of morphisms and the equivalence of categories.
Layer 3 treats complete algebras and Sikorski's theorem. Layer 4 treats free algebras and the
countable atomless algebra.

## Conventions

- A Boolean algebra is Mathlib's `BooleanAlgebra`; a homomorphism is a `BoundedLatticeHom` (it
  then preserves complements). `AsBoolRing B` is the Boolean ring of `B`, with `a + b` the
  symmetric difference and `a * b = a ⊓ b`; `toBoolRing` is the identity map `B → AsBoolRing B`.
  A Boolean ring is Mathlib's `BooleanRing` (every element idempotent); ring homomorphisms of
  Boolean rings correspond to homomorphisms of Boolean algebras by Mathlib's
  `BoundedLatticeHom.asBoolRing` and `RingHom.asBoolAlg`.
- The Stone space of `B` is `PrimeSpectrum (AsBoolRing B)` with the Zariski topology. For an
  element `x` of a commutative ring, `D(x)` is the basic open set `PrimeSpectrum.basicOpen x`, the
  primes not containing `x`. For `a : B` write `D(a)` for `D(toBoolRing a)`.
- Three standard facts about a Boolean ring `R` are used throughout. Every prime ideal `p` is
  maximal, with `R ⧸ p` the two-element field: `R ⧸ p` is an integral domain in which every
  element satisfies `x (x − 1) = 0`, so every element is `0` or `1`. Every basic open set `D(x)` is
  clopen (Mathlib's `PrimeSpectrum.isClopen_iff`, since every element is idempotent). And
  `D(x y) = D(x) ∩ D(y)` (a prime contains `x y` iff it contains `x` or `y`), `D(x + y)` is the
  symmetric difference of `D(x)` and `D(y)` (compute the images of `x` and `y` in the
  two-element field `R ⧸ p`), and `D(1)` is the whole space. For a Boolean algebra `B` the ring
  ideals of `AsBoolRing B` are exactly the order ideals of `B` (down-sets closed under `⊔`, since
  `a ⊔ b = a + b + a b` and `a ⊓ b = a b`), and the prime ones correspond.
- The Stone representation `a ↦ D(a)` is an order isomorphism from `B` onto the clopen subsets
  of the Stone space: it is Mathlib's `PrimeSpectrum.isIdempotentElemEquivClopens` composed with
  the identification of `B` with the idempotents of `AsBoolRing B` (the order on idempotents is
  `e ≤ f ↔ e * f = e`, which is `a ⊓ b = a`). It is called the representation below.
- A Boolean algebra is complete when every subset has a least upper bound (`IsLUB`); this is a
  property of `B`, not extra structure. An atom is Mathlib's `IsAtom`; atomless means no atom.
  Nontrivial means `⊥ ≠ ⊤`.
- A Stone space is a compact Hausdorff totally disconnected space; Mathlib's `Profinite` is the
  category of these, with continuous maps. `BoolAlg` is Mathlib's category of Boolean algebras.
  Cantor space is `ℕ → Bool`, and the generalized Cantor space over a type `S` is `S → Bool`,
  each with the product of discrete topologies. `Clopens X` is Mathlib's Boolean algebra of
  clopen subsets of `X`.

## Layer 1: Stone spaces

### 1.1 Spectra of Boolean rings are Stone spaces

Prove `t2Space_primeSpectrum`: for every Boolean ring `R`, the prime spectrum `PrimeSpectrum R`
is Hausdorff. Mathlib then makes it totally separated, hence totally disconnected (a Hausdorff
prespectral space is totally separated, and every prime spectrum is prespectral), and it is
compact (`PrimeSpectrum.compactSpace`), so it is a Stone space; for a Boolean algebra `B` this
applies to `AsBoolRing B`.
For a Boolean algebra this is the statement that its ultrafilter space is a Boolean space
([GvG] Def. 3.38 and Def. 3.40, pp. 72–73, and Thm. 3.44, p. 73); the prime spectrum is
homeomorphic to the ultrafilter space by `p ↦ B ∖ p`.

Route (proved here). Let `p ≠ q` be points. Both are maximal (Conventions), so `p ⊄ q`; pick
`x ∈ p ∖ q`. Then `q ∈ D(x)` and `p ∉ D(x)`, and `D(x)` is clopen because `x` is idempotent
(`PrimeSpectrum.isClopen_iff`). So `D(x)` and its complement are disjoint open sets separating
`q` from `p`.

*Needs:* the Conventions (primes are maximal); Mathlib `PrimeSpectrum.isClopen_iff`,
`BooleanRing.mul_self`.

**Checks.**

- For the zero ring the spectrum is empty. For the power set algebra of a finite set `{1, …, n}`
  the prime ideals are the `n` ideals `{a | i ∉ a}`, each `D({i})` is the single point
  `{a | i ∉ a}`, and the spectrum is the discrete space with `n` points.
- The Boolean hypothesis matters: the spectrum of `ℤ` is compact but not Hausdorff (the generic
  point lies in every nonempty open set).

### 1.2 Every Stone space is the spectrum of its clopen algebra

Prove `exists_homeomorph_primeSpectrum_clopens`: if `X` is compact, Hausdorff and totally
disconnected, there is a homeomorphism `e` from `X` onto `PrimeSpectrum (AsBoolRing (Clopens X))`
such that a clopen set `U` lies in the prime ideal `e x` exactly when `x ∉ U` ([GvG] Cor. 3.42,
p. 73, for the ultrafilter space).

Route (proved here). For `x : X` let `p_x` be the set of clopen sets not containing `x`. It is an
ideal of the Boolean ring (closed under symmetric difference and under intersection with any
clopen set), proper (`X ∉ p_x`) and prime (`x ∉ U ∩ V` gives `x ∉ U` or `x ∉ V`). The map
`x ↦ p_x` is continuous: the preimage of `D(U)` is `U`, and the sets `D(U)` form a basis
(`PrimeSpectrum.isTopologicalBasis_basic_opens`). It is injective: a compact Hausdorff totally
disconnected space is totally separated (a Mathlib instance, read through
`totallySeparatedSpace_iff_exists_isClopen`), so for
`x ≠ y` some clopen `U` contains `x` and not `y`, and `U ∈ p_y ∖ p_x`. It is surjective: for a
prime `p`, the clopen sets not in `p` are closed under finite intersection and none is empty
(`∅ = 0 ∈ p`), so by compactness some `x` lies in all of them; then every `U ∉ p` contains `x`,
so `p_x ⊆ p`, and `p_x = p` because `p_x` is maximal (Conventions). A continuous bijection from
a compact space onto a Hausdorff space (1.1) is a homeomorphism
(`Continuous.homeoOfEquivCompactToT2`).

*Needs:* 1.1; the Conventions; Mathlib `PrimeSpectrum.isTopologicalBasis_basic_opens`,
`totallySeparatedSpace_iff_exists_isClopen`, `Continuous.homeoOfEquivCompactToT2`.

**Checks.**

- The Hausdorff hypothesis cannot be dropped. Let `X = ℕ ∪ {∞₁, ∞₂}`, the points of `ℕ` isolated
  and the neighbourhoods of `∞ᵢ` the sets `{∞ᵢ}` together with a cofinite subset of `ℕ`. `X` is
  compact, and totally disconnected (every `{n}` is clopen, and the subspace `{∞₁, ∞₂}` is
  discrete). A clopen set containing `∞₁` contains a cofinite part of `ℕ`, so its complement,
  being open, cannot contain `∞₂`: every clopen set contains both points or neither. So
  `p_{∞₁} = p_{∞₂}` and no such homeomorphism exists.
- For `X` empty, `Clopens X` is the one-element algebra, whose spectrum is empty.

### Examples

- For a finite discrete space `X`, `Clopens X` is the power set of `X`, and 1.2 recovers the
  finite duality between finite sets and finite Boolean algebras (Mathlib's
  `fintypeToFinBoolAlgOp` is the contravariant functor of that duality).

### Dependencies

1.1 uses the Conventions and Mathlib. 1.2 uses 1.1, the Conventions and Mathlib.

## Layer 2: Duality

### 2.1 Continuous maps come from homomorphisms

Prove `existsUnique_comap_eq`: for Boolean rings `R` and `S`, every continuous map
`f : PrimeSpectrum S → PrimeSpectrum R` equals `PrimeSpectrum.comap h` for exactly one ring
homomorphism `h : R →+* S` ([GvG] Cor. 3.43 with the construction of `h_f` preceding it, p. 73,
for homomorphisms of Boolean algebras and continuous maps of ultrafilter spaces). The two rings
may lie in different universes.

Route (proved here). For `r : R`, the set `f⁻¹(D(r))` is clopen, so by Mathlib's
`PrimeSpectrum.isClopen_iff` it is `D(s)` for some `s : S`, unique because
`PrimeSpectrum.isIdempotentElemEquivClopens` is injective; put `h r = s`. Since preimage commutes
with intersection and symmetric difference and `D` turns product into intersection, sum into
symmetric difference and `1` into the whole space (Conventions), the uniqueness of `s` makes `h` a
ring homomorphism. For a prime `q` of `S`: `r ∈ h⁻¹(q)` iff `q ∉ D(h r) = f⁻¹(D(r))` iff
`f q ∉ D(r)` iff `r ∈ f q`; so `PrimeSpectrum.comap h = f`. If also `PrimeSpectrum.comap h' = f`,
then `D(h r) = D(h' r)` for all `r`, so `h = h'` by the same injectivity. When `S` is the zero
ring both sides are empty and the unique homomorphism to `0` is the answer.

*Needs:* Conventions; Mathlib `PrimeSpectrum.isClopen_iff`,
`PrimeSpectrum.isIdempotentElemEquivClopens`, `PrimeSpectrum.comap`.

### 2.2 Injective and surjective homomorphisms

Prove `injective_iff_surjective_comap`: for a ring homomorphism `h : R →+* S` of Boolean rings,
`h` is injective if and only if `PrimeSpectrum.comap h` is surjective, and `h` is surjective if
and only if `PrimeSpectrum.comap h` is injective ([GvG] Prop. 3.28, p. 66, where for Boolean
algebras the order on the dual space is trivial by [GvG] Prop. 3.36, p. 72, so an order embedding
is an injective map).

Route (proved here). (i) If `h` is injective, `S` is integral over `R` (every `s` is a root of the
monic `X² − X`), and lying over (`Ideal.exists_ideal_over_prime_of_isIntegral`, with the zero
ideal of `S`, whose contraction is `ker h = 0`) gives for every prime `P` of `R` a prime `Q` of
`S` with `h⁻¹(Q) = P`. (ii) If the dual map is surjective and `h r = 0`, then `r` lies in every
prime of `R`, hence in the nilradical, which is `0` because `R` is reduced (`r² = r`). (iii) If
`h` is surjective, the dual map is injective (`PrimeSpectrum.comap_injective_of_surjective`).
(iv) Suppose `h` is not surjective; work in the Boolean algebras of `R` and `S` and let `T` be the
image of `h`, a subalgebra, and `s ∈ S ∖ T`. The sets `{t ∈ T | t ⊓ s = ⊥}` and
`{t ∈ T | t ⊓ sᶜ = ⊥}` are ideals of `T`; the ideal `I` they generate is proper, for if
`t₁ ⊔ t₂ = ⊤` with `t₁ ≤ sᶜ` and `t₂ ≤ s` then `t₁ = (t₁ ⊔ t₂) ⊓ sᶜ = sᶜ`, so `s ∈ T`. Extend `I`
to a prime ideal `P` of `T` (`DistribLattice.prime_ideal_of_disjoint_filter_ideal` with the filter
`{⊤}`). Every `u ∈ T ∖ P` meets both `s` and `sᶜ`, so the filters of `S` generated by
`(T ∖ P) ∪ {s}` and by `(T ∖ P) ∪ {sᶜ}` are proper; extend them, by the same theorem, to the
complements of primes `Q ∌ s` and `Q' ∌ sᶜ` of `S`. Then `Q ≠ Q'` (`s ∈ Q'`), while `Q ∩ T` and
`Q' ∩ T` are prime ideals of `T` contained in `P`, hence equal to `P` by maximality
(Conventions). So `h⁻¹(Q) = h⁻¹(Q')` and the dual map is not injective.

*Needs:* the Conventions; Mathlib `Ideal.exists_ideal_over_prime_of_isIntegral`,
`nilradical_eq_zero`, `PrimeSpectrum.comap_injective_of_surjective`,
`DistribLattice.prime_ideal_of_disjoint_filter_ideal`.

**Checks.**

- On the finite algebras `P(m) → P(n)` with `m, n ≤ 3`, the homomorphisms are the preimage maps of
  the `mⁿ` maps `{1, …, n} → {1, …, m}`; for all 60 of them, injectivity of the homomorphism
  agrees with surjectivity of the dual map and surjectivity with injectivity (exact enumeration).
- The direction matters: the inclusion of the two-element algebra into the four-element algebra
  is injective and not surjective; its dual map sends the two points of the four-element algebra's
  spectrum to the single point of the other, so it is surjective and not injective.

### 2.3 Stone duality

Define `clopensComap f`, for a continuous map `f : X → Y`, as the Boolean homomorphism
`Clopens Y → Clopens X`, `U ↦ f⁻¹(U)`, and `clopensFunctor`, the functor from `Profinite` to the
opposite of `BoolAlg` sending `X` to `Clopens X` and `f` to `clopensComap f`; both follow the
pattern of `compactOpensComap` and `compactOpensFunctor` of AnalyticStacks 2.10. Prove
`clopensFunctor_isEquivalence`: `clopensFunctor` is an equivalence of categories ([GvG] Thm. 3.44,
p. 73).

Route (proved here). Faithful: if `f x ≠ g x`, a clopen `V` separates `f x` from `g x` (`Y` is
totally separated, as in 1.2), and `f⁻¹(V) ≠ g⁻¹(V)`. Full: given a homomorphism
`k : Clopens Y → Clopens X`, identify `X` and `Y` with the spectra of their clopen algebras by 1.2
and let `f : X → Y` correspond to `PrimeSpectrum.comap k.asBoolRing`; then `x ∈ f⁻¹(V)` iff
`V ∉ p_{f x} = k⁻¹(p_x)` iff `x ∈ k V`, so `clopensComap f = k`. Essentially surjective: a Boolean
algebra `B` is isomorphic to the clopen algebra of `PrimeSpectrum (AsBoolRing B)` (the
representation), and that space is compact (Mathlib), Hausdorff (1.1) and totally disconnected
(1.1 with Mathlib's instance), hence an object of `Profinite`. Conclude with
`Functor.IsEquivalence.mk`.

*Needs:* 1.1; 1.2; the representation (Conventions); Mathlib `Profinite.of`, `BoolAlg.ofHom`,
`PrimeSpectrum.comap`, `BoundedLatticeHom.asBoolRing`, `Functor.IsEquivalence.mk`.

**Checks.**

- The functor is contravariant on spaces: for the inclusion of a point into the two-point discrete
  space, `clopensComap` is the homomorphism from the four-element algebra onto the two-element one
  that evaluates at that point.

### Examples

- The spectrum of the finite–cofinite algebra of `ℕ` is the one-point compactification
  `ℕ ∪ {∞}`: the primes are `{a | n ∉ a}` for `n ∈ ℕ` and the ideal of finite sets.
- The spectrum of the power set of `ℕ` is the Stone–Čech compactification of the discrete `ℕ`
  ([GvG] Example 3.45, p. 74).

### Dependencies

2.1 and 2.2 use the Conventions and Mathlib. 2.3 uses 1.1, 1.2 and Mathlib.

## Layer 3: Complete Boolean algebras

### 3.1 Complete algebras and extremally disconnected spaces

Prove `complete_iff_extremallyDisconnected`: a Boolean algebra `B` is complete if and only if its
Stone space is extremally disconnected (the closure of every open set is open).

Route (proved here). The sets `D(a)` form a basis and `a ↦ D(a)` is an order isomorphism onto the
clopen sets (the representation). (⇒) Let `U` be open, `I = {a | D(a) ⊆ U}` and `c` the supremum
of `I`, so that `U` is the union of the `D(a)`, `a ∈ I`. Since `D(c)` is closed and contains `U`,
`closure U ⊆ D(c)`. If some `p ∈ D(c)` were outside `closure U`, a basic `D(b) ∋ p` would miss
`U`; then `D(a ⊓ b) = D(a) ∩ D(b) = ∅` for `a ∈ I`, so `a ≤ bᶜ`, hence `c ≤ bᶜ` and `D(c)` misses
`D(b)`, a contradiction. So `closure U = D(c)` is open. (⇐) For `S ⊆ B` let `U` be the union of
the `D(a)`, `a ∈ S`. Its closure is clopen, so it is `D(c)` for some `c`. Each `a ∈ S` has
`D(a) ⊆ D(c)`, so `a ≤ c`; if `u` bounds `S`, then `U ⊆ D(u)`, which is closed, so `D(c) ⊆ D(u)`
and `c ≤ u`. For `S = ∅` this gives `c = ⊥`.

*Needs:* the representation (Conventions); Mathlib `PrimeSpectrum.isTopologicalBasis_basic_opens`,
`ExtremallyDisconnected`.

**Checks.**

- The finite–cofinite algebra of `ℕ` is not complete: the singletons of the even numbers have no
  least upper bound, since any cofinite upper bound contains infinitely many odd numbers, and
  removing one gives a smaller upper bound. Its Stone space `ℕ ∪ {∞}` (Examples of Layer 2) is not
  extremally disconnected: the open set of even points has closure `evens ∪ {∞}`, and every
  neighbourhood of `∞` contains odd points.
- Every finite Boolean algebra is complete and its Stone space is finite and discrete.

### 3.2 Sikorski's extension theorem

Prove `complete_iff_forall_extension`: a Boolean algebra `B` is complete if and only if, for every
Boolean algebra `C` in the same universe, every Boolean subalgebra `A` of `C` and every
homomorphism `f : A → B`, some homomorphism `g : C → B` restricts to `f` on `A`. The test
algebras `C` lie in the universe of `B`: the converse uses one of them, the power set of the Stone
space of `B`, and Mathlib's projectivity quantifies over a single universe. Rinaldi and
Wessel state this characterization of the injective Boolean algebras and attribute it to Sikorski
([RW] §1, p. 1).

Prove also `exists_extension_of_complete`, the extension half for a test algebra in any universe:
if `B` is complete, `C` is a Boolean algebra in an arbitrary universe, `A` is a Boolean subalgebra
of `C` and `f : A → B` is a homomorphism, some homomorphism `g : C → B` restricts to `f` on `A`.

Route (proved here). Write `Spec` for the Stone space. (⇒) Let `ι : A → C` be the inclusion,
`π = PrimeSpectrum.comap ι.asBoolRing : Spec C → Spec A` and
`φ = PrimeSpectrum.comap f.asBoolRing : Spec B → Spec A`; both are continuous, and `π` is
surjective by 2.2 because `ι` is injective. `Spec B` is compact, Hausdorff (1.1) and extremally
disconnected (3.1), so it is projective among compact Hausdorff spaces
(`CompactT2.ExtremallyDisconnected.projective`, Gleason's theorem): there is a continuous
`ψ : Spec B → Spec C` with `π ∘ ψ = φ`; all spaces lie in the universe of `B`. By 2.1,
`ψ = PrimeSpectrum.comap k` for a ring homomorphism `k`; let `g = k.asBoolAlg`. Then
`comap (k ∘ ι) = π ∘ ψ = φ = comap f`, and the uniqueness in 2.1 gives `g ∘ ι = f`. (⇐) The
representation gives an injective homomorphism `j : B → Set (Spec B)`, `j a = D(a)`, into a
complete algebra in the same universe. Let `A` be its image and `f` the inverse of `j` on `A`,
and let `g` extend `f`, so `g (j a) = a`. For `S ⊆ B` put `c = g (⋃_{a ∈ S} j a)`. Each `a ∈ S`
satisfies `a = g (j a) ≤ c`; if `u` bounds `S`, the union lies in `j u`, so `c ≤ g (j u) = u`.

Route of `exists_extension_of_complete` (proved here). Let `B : Type u` and `C : Type v`. Give
`ULift.{v} B` and `ULift.{u} C`, both in `Type (max u v)`, the Boolean algebra structures pulled
back along `ULift.down` (`Function.Injective.booleanAlgebra`), so that `ULift.up` and `ULift.down`
are isomorphisms of Boolean algebras. `ULift B` is complete, the image `A'` of `A` under `ULift.up`
is a Boolean subalgebra of `ULift C`, and `f' = ULift.up ∘ f ∘ ULift.down : A' → ULift B` is a
homomorphism. The forward direction of `complete_iff_forall_extension` for `ULift B` extends `f'`
to `g' : ULift C → ULift B`, and `g = ULift.down ∘ g' ∘ ULift.up` extends `f`.

*Needs:* 1.1; 2.1; 2.2; 3.1; the representation (Conventions); Mathlib
`Function.Injective.booleanAlgebra`, `CompactT2.ExtremallyDisconnected.projective`,
`PrimeSpectrum.continuous_comap`,
`BoundedLatticeHom.asBoolRing`, `RingHom.asBoolAlg`, `BooleanSubalgebra.map`.

**Checks.**

- The two-element algebra is complete, so every homomorphism from a subalgebra of `C` into it
  extends to `C`: an ultrafilter of a subalgebra extends to an ultrafilter of `C`.
- Without completeness the extension fails. Let `B` be the finite–cofinite algebra of `ℕ`,
  `C` the power set of `ℕ`, `A = B` and `f` the identity. An extension `g` would give
  `b = g(evens) ∈ B`; for even `n`, `{n} = g({n}) ≤ b`, and for odd `m`,
  `{m} ⊓ b = g({m} ∩ evens) = ∅`. So `b` is the set of even numbers, which is neither finite nor
  cofinite.

### Examples

- Power set algebras and the regular open algebra of a space are complete, so they are injective;
  the Boolean completion of a forcing order (Forcing, Layer 2) is complete, so it is injective.

### Dependencies

3.1 uses the representation and Mathlib. 3.2 uses 1.1, 2.1, 2.2, 3.1 and Mathlib, and its
second statement uses the first.

## Layer 4: Free algebras and the countable atomless algebra

### 4.1 Free Boolean algebras

Define `coordClopen s`, for `s : S`, as the clopen set `{x | x s = true}` of `S → Bool`. Prove
`existsUnique_hom_coordClopen`: for every type `S`, every Boolean algebra `B` and every map
`f : S → B`, exactly one homomorphism `g : Clopens (S → Bool) → B` satisfies
`g (coordClopen s) = f s` for all `s` ([GvG] Cor. 4.12, p. 86).

Route (proved here). Uniqueness: a clopen subset of `S → Bool` is compact and open, hence a finite
union of cylinders `{x | x s₁ = b₁, …, x sₖ = bₖ}`, each a finite meet of coordinate clopen sets
and their complements; so the coordinate clopen sets generate `Clopens (S → Bool)` as a Boolean
algebra, and two homomorphisms that agree on them agree. Existence: the map
`Spec B → (S → Bool)`, `p ↦ (s ↦ decide (f s ∉ p))`, is continuous, since the preimage of
`coordClopen s` is `D(f s)`. Composed with the homeomorphism of 1.2 for `S → Bool` (compact,
Hausdorff, totally disconnected) it is a continuous map between Stone spaces, so by 2.1 it is
`PrimeSpectrum.comap` of a ring homomorphism; let `g` be the corresponding homomorphism of Boolean
algebras. Then `D(g (coordClopen s))` is the preimage of `coordClopen s`, which is `D(f s)`, so
`g (coordClopen s) = f s` by injectivity of the representation.

*Needs:* 1.2; 2.1; the representation (Conventions); Mathlib `BooleanSubalgebra.closure`,
`isCompact_iff_compactSpace`, Mathlib's product topology on `S → Bool`.

**Checks.**

- For `S = Fin n`, `Clopens (Fin n → Bool)` is the power set of a set with `2ⁿ` points and has
  `2^(2ⁿ)` elements; for `n = 0, 1, 2, 3` the subalgebra generated by the coordinate sets has
  `2, 4, 16, 256` elements, all of it (exact enumeration). Hence a Boolean algebra generated by
  `n` elements, the image of a free one, has at most `2^(2ⁿ)` elements.
- For `S` empty, `S → Bool` is one point and the free algebra is the two-element algebra.

### 4.2 The Stone space of a countable atomless algebra

Prove `nonempty_homeomorph_primeSpectrum_cantor_iff`: the Stone space of a Boolean algebra `B` is
homeomorphic
to Cantor space if and only if `B` is countable, nontrivial and atomless. Gehrke and van Gool note
that the dual of the countable atomless algebra is Cantor space ([GvG] remark after Cor. 4.12,
p. 86); the form with countability on the right is the one proved here.

Route (proved here). Let `X` be the Stone space. (⇐) `X` is compact, Hausdorff (1.1) and totally
disconnected (1.1 with Mathlib's instance). It is nonempty: `B` is nontrivial, so `AsBoolRing B`
has a maximal ideal. It is metrizable: the sets `D(a)`, `a ∈ B`, form a countable basis, so `X`
is second countable, and a compact Hausdorff second countable space is metrizable
(`metrizableSpace_of_t3_secondCountable`).
It is perfect: if `{p}` were open it would be clopen (`X` is Hausdorff), so `{p} = D(a)` for some
`a ≠ ⊥`; as `a` is not an atom there is `⊥ < b < a`, and `D(b)` would be a nonempty clopen set
strictly inside `{p}`. Brouwer's theorem (CantorSetAndCompactMetricSpaces 2.1) gives
`X ≃ₜ (ℕ → Bool)`. (⇒) A homeomorphism `X ≃ₜ (ℕ → Bool)` and the representation give
`B ≃o Clopens (ℕ → Bool)`, so it suffices that this algebra is countable, nontrivial and
atomless. Every clopen set is a finite union of cylinders (as in 4.1) and there are countably many
cylinders, so it is countable; `∅ ≠ ℕ → Bool`; and a nonempty clopen `U` contains a cylinder
`C` fixing the first `n` coordinates of some `x`, inside which the cylinder fixing the first
`n + 1` coordinates of `x` is a nonempty clopen set different from `U` (it misses the point that
agrees with `x` below `n` and differs at `n`), so `U` is not an atom.

*Needs:* 1.1; the representation (Conventions); CantorSetAndCompactMetricSpaces 2.1
`nonempty_homeomorph_cantor_iff`; Mathlib `metrizableSpace_of_t3_secondCountable`,
`IsTopologicalBasis.secondCountableTopology`, `PrimeSpectrum.isTopologicalBasis_basic_opens`,
`Ideal.exists_maximal`, `PiNat.isTopologicalBasis_cylinders`.

**Checks.**

- The finite–cofinite algebra of `ℕ` is countable and nontrivial but each singleton is an atom;
  its Stone space `ℕ ∪ {∞}` has isolated points and is not Cantor space.
- The power set of `ℕ` is nontrivial but uncountable and atomic; in its Stone space each
  `D({n})` is a single point, which is isolated, so the space is not Cantor space.

### 4.3 Uniqueness of the countable atomless algebra

Prove `nonempty_orderIso_of_atomless`: any two countable, nontrivial, atomless Boolean algebras
`A` and `B`, possibly in different universes, are isomorphic ([MW] Thm. 4.1, p. 8; an order
isomorphism of Boolean algebras preserves all the operations).

Route (proved here, two ways). By 4.2 and the representation:
`A ≃o Clopens (Spec A)`, `Spec A ≃ₜ (ℕ → Bool) ≃ₜ Spec B`, a homeomorphism carries clopen sets to
clopen sets, and `Clopens (Spec B) ≃o B`. Independently of 4.2, by the Rasiowa–Sikorski argument of
[MW] §4:
order the isomorphisms between finite subalgebras of `A` and of `B` by extension. If `h : C → D`
is such an isomorphism and `u ∈ A`, choose `w ∈ B` atom by atom: for an atom `c` of `C` put
`h c` below `w` if `c ≤ u`, outside `w` if `c ≤ uᶜ`, and otherwise put a part `⊥ < w_c < h c`
below `w` (atomlessness); then `h` extends to an isomorphism from the subalgebra generated by
`C` and `u` onto that generated by `D` and `w`, by `(a ⊓ u) ⊔ (b ⊓ uᶜ) ↦ (h a ⊓ w) ⊔ (h b ⊓ wᶜ)`
([MW] Lemmas 4.2–4.4). With the symmetric step, for each `a ∈ A` and `b ∈ B` the extensions
whose domain contains `a`, and those whose range contains `b`, are cofinal. Countably many
cofinal sets have an increasing sequence meeting all of them (`Order.sequenceOfCofinals`,
`Order.cofinal_meets_idealOfCofinals`), starting from the isomorphism `{⊥, ⊤} → {⊥, ⊤}`; its
union is an isomorphism `A ≃o B`.

*Needs:* first route: 4.2; the representation (Conventions). Second route: Mathlib
`Order.sequenceOfCofinals`, `Order.cofinal_meets_idealOfCofinals`, `BooleanSubalgebra.closure`.

**Checks.**

- Nontriviality is needed: the one-element algebra is countable and atomless (it has no element
  above `⊥`) and is not isomorphic to `Clopens (ℕ → Bool)`.
- Countability is needed: the clopen algebra of `ℝ → Bool` is atomless and nontrivial but
  uncountable.
- Atomlessness is needed: the two-element and four-element algebras are countable and nontrivial
  but not isomorphic; both have atoms.

### Examples

- The clopen algebra of Cantor space, the free algebra on countably many generators (4.1 with
  `S = ℕ`, the same algebra) and the algebra of finite unions of intervals `[a, b)` with rational
  endpoints in `[0, 1)` are countable, nontrivial and atomless, hence isomorphic.

### Dependencies

4.1 uses 1.2, 2.1 and Mathlib. 4.2 uses 1.1, CantorSetAndCompactMetricSpaces 2.1 and Mathlib.
4.3 uses 4.2 or Mathlib's Rasiowa–Sikorski construction.

## Scope and ownership

Already in the libraries or on main, and therefore not targets:

- Mathlib: the Boolean algebra of clopen sets; the categories `BoolAlg`, `FinBoolAlg`, `Profinite`
  and `Stonean`; Boolean rings and Boolean algebras (`AsBoolRing`, `AsBoolAlg`); the compactness
  of prime spectra, their basic open sets and `PrimeSpectrum.comap`; the Stone representation of
  a Boolean algebra by the clopen sets of its spectrum, through
  `PrimeSpectrum.isIdempotentElemEquivClopens` (the Conventions); the prime ideal separation
  theorem; finite Birkhoff duality; the representation of complete atomic Boolean algebras as
  power sets (`CompleteAtomicBooleanAlgebra.toSetOfIsAtom`); Gleason's theorem
  (`CompactT2.projective_iff_extremallyDisconnected`); and the Rasiowa–Sikorski lemma
  (`Order.idealOfCofinals`).
- Forcing (Layer 2) builds the Boolean completion of a preorder by regular lower sets and its
  uniqueness; completions are not treated here.
- AnalyticStacks 2.10 states Stone duality between spectral spaces and bounded distributive
  lattices (`spectralStoneDuality`: `compactOpensFunctor : SpectralSpaceCat ⥤ BddDistLatᵒᵖ` is
  an equivalence). Theorem 2.3 is its Boolean case, stated on Mathlib's `Profinite` and
  `BoolAlg`. Deriving 2.3 from 2.10 would need more than restriction: that a spectral space is
  profinite exactly when its lattice of compact open sets is Boolean, that the compact open and
  the clopen sets of a profinite space coincide, and that every continuous map between profinite
  spaces is spectral. The route of 2.3 here is direct.
- CantorSetAndCompactMetricSpaces 2.1 states Brouwer's characterization of Cantor space, used in
  4.2.

Related open roadmap. HypercompletenessAndCoherence (in InfinityCategoryTheory), Layer 7, plans
Stone duality for bounded distributive lattices on its own carrier `LatticeSpectrum Λ`, the prime
order ideals of `Λ` with the topology generated by the sets of primes not containing a given
element. Its §7.3.3 states that this spectrum is Hausdorff exactly when `Λ` is complemented, and
its §7.4.1 (level 3) that every Stone space is homeomorphic to the spectrum of a Boolean algebra
and that the continuous maps between spectra of Boolean algebras are those induced by a unique
homomorphism in the other direction. For a Boolean algebra `B` the two carriers agree: by the
Conventions the prime ideals of `AsBoolRing B` are the prime order ideals of `B`, and the basic
open sets `D(a)` are the same sets of primes on both sides, so `p ↦ p` is a homeomorphism from
`PrimeSpectrum (AsBoolRing B)` onto `LatticeSpectrum B`, and it carries `PrimeSpectrum.comap` of a
homomorphism to the inverse image of prime ideals. Along it, 1.1 for `AsBoolRing B` is the Boolean
case of §7.3.3, and 1.2 and 2.1 for Boolean algebras in one universe have the content of the two
parts of §7.4.1 (level 3), so a proof on either carrier transfers to the other. The statements
here differ as follows: they are on Mathlib's prime spectrum, where the representation
`PrimeSpectrum.isIdempotentElemEquivClopens`, lying over and Gleason's theorem are available to
the routes of 2.2 and of Layers 3 and 4; 1.1 and 2.1 are stated for Boolean rings, and 2.1 and 2.2
for two rings in different universes; 1.2 names the homeomorphism; and 2.3 states the equivalence
for a functor between Mathlib's `Profinite` and `BoolAlg`, which that roadmap does not state.

Not treated: Priestley and Esakia duality, the Loomis–Sikorski theorem, measure algebras,
Boolean completions, and the Stone–Čech compactification beyond the example above.

**Prior formalization.** Several public Lean developments prove parts of Layers 1–3 in other
settings; none has Sikorski's theorem, the extremally disconnected characterization in both
directions, free algebras or the countable atomless algebra.

- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; read at commit c948577d),
  `LeanPool/OrderClosures/Solovay.lean` by A. Avilés, M. A. Taylor and P. Tradacete: for a Boolean
  algebra `B`, the Stone space as the subtype of `B → Bool` of two-valued homomorphisms, its
  compactness and Hausdorffness (`booleanStoneCompactSpace`, `booleanStoneT2Space`), its basis of
  sets `booleanStoneClopen b` (`booleanStone_clopen_basis`), injectivity of `b ↦`
  `booleanStoneClopen b` (`booleanStoneClopen_injective`), and, for a `CompleteBooleanAlgebra`,
  suprema as closures of unions (`booleanStoneClopen_sSup`) and extremal disconnectedness
  (`booleanStoneExtremallyDisconnected`), the forward direction of 3.1 on that carrier.
- [StoneDualityInLean](https://github.com/samvang/StoneDualityInLean) of S. van Gool (no licence
  file; Lean 4.8.0-rc1; read at commit 4beff7b): an equivalence `Profinite ≌ BoolAlgᵒᵖ`
  (`Equiv`), with the Stone space taken as the homomorphisms into `Prop`, the isomorphism of a
  Boolean algebra with the clopen sets of that space (`etaObj_orderIso`) and of a profinite space
  with the dual of its clopen algebra (`epsilonObj`): 2.3 and the ultrafilter forms of 1.2 and of
  the representation.
- [spectral-stone-duality](https://github.com/FormalFrontier/spectral-stone-duality) of Formal
  Frontier (Apache-2.0; read at commit 3d9e22b): `stoneDuality : BddDistLatᵒᵖ ≌ SpectralCat` on
  prime order ideals of distributive lattices, the setting of AnalyticStacks 2.10.
- facebookresearch/atlas-lean (read at commit f99a5a5dc):
  `MathlibExt/Order/BooleanAlgebra/StoneRepresentation.lean`, `stone_representation_theorem`,
  an injective homomorphism of a Boolean algebra into a power set (the algebraic form of the
  representation), copied in math-proof/lemma `Lemma/Set/BooleanAlgebra/StoneRepresentation.lean`;
  and `MathlibExt/Topology/DescriptiveSetTheory/CantorSpaceCharacterization.lean`,
  `brouwer_cantor_space_characterization`, Brouwer's theorem used in 4.2.

The statements here use Mathlib's prime spectrum as the Stone space and Mathlib's categories, and
none of these developments is imported.

## Exact supplier contracts

### From Mathlib

- `PrimeSpectrum R`, `PrimeSpectrum.basicOpen`, `PrimeSpectrum.compactSpace` (every prime
  spectrum is compact), `PrimeSpectrum.isTopologicalBasis_basic_opens`,
  `PrimeSpectrum.isClopen_iff` (for a commutative ring, clopen sets are the `D(e)` with `e`
  idempotent), `PrimeSpectrum.isIdempotentElemEquivClopens` (an order isomorphism from the
  idempotents onto `Clopens (PrimeSpectrum R)`, `e ↦ D(e)`), `PrimeSpectrum.comap`,
  `PrimeSpectrum.continuous_comap`, `PrimeSpectrum.comap_injective_of_surjective`, and the
  `PrespectralSpace` instance of every prime spectrum (in `Mathlib/RingTheory/Spectrum/Prime/`).
- The instance making a Hausdorff prespectral space totally separated
  (`Mathlib/Topology/Spectral/Prespectral.lean`).
- `BooleanRing`, `BooleanRing.mul_self`, `AsBoolRing`, `toBoolRing`,
  `BoundedLatticeHom.asBoolRing`, `RingHom.asBoolAlg` (`Mathlib/Algebra/Ring/BooleanRing.lean`).
- `Ideal.exists_ideal_over_prime_of_isIntegral` (lying over for an integral algebra),
  `Ideal.exists_maximal`, `nilradical_eq_zero` (for a reduced ring).
- `DistribLattice.prime_ideal_of_disjoint_filter_ideal` (`Mathlib/Order/PrimeSeparator.lean`).
- `TopologicalSpace.Clopens` and its `BooleanAlgebra` instance, `BooleanSubalgebra`,
  `BooleanSubalgebra.closure`, `BooleanSubalgebra.map`, `IsAtom`, `IsLUB`.
- `TotallySeparatedSpace.totallyDisconnectedSpace`, `totallySeparatedSpace_iff_exists_isClopen`
  (with the instance making a compact Hausdorff totally disconnected space totally separated),
  `Continuous.homeoOfEquivCompactToT2`, `ExtremallyDisconnected`,
  `CompactT2.ExtremallyDisconnected.projective` (an extremally disconnected compact Hausdorff space
  lifts maps along continuous surjections of compact Hausdorff spaces in its universe),
  `metrizableSpace_of_t3_secondCountable`, `IsTopologicalBasis.secondCountableTopology`,
  `PiNat.isTopologicalBasis_cylinders`, `isCompact_iff_compactSpace`.
- `Profinite`, `Profinite.of`, `BoolAlg`, `BoolAlg.of`, `BoolAlg.ofHom`,
  `Functor.IsEquivalence.mk`; `Order.sequenceOfCofinals`, `Order.cofinal_meets_idealOfCofinals`.

### From TauCetiRoadmap.CantorSetAndCompactMetricSpaces

- 2.1 `nonempty_homeomorph_cantor_iff`: a topological space `X` is homeomorphic to `ℕ → Bool` if
  and only if it is nonempty, compact, metrizable, totally disconnected and perfect. Used in 4.2.

## References

- [GvG] M. Gehrke and S. van Gool, *Topological Duality for Distributive Lattices: Theory and
  Applications*, Cambridge University Press; arXiv:2203.03286v5 (2023).
- [MW] T. Matos-Wiederhold, *An alternative to back-and-forth*, arXiv:2008.07460v1 (2020).
- [RW] D. Rinaldi and D. Wessel, *Extension by conservation. Sikorski's theorem*, Logical Methods
  in Computer Science 14(4:8) (2018); arXiv:1612.07345v5.
