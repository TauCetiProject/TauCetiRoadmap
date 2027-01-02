# Roadmap: exchangeable hypergraphs and the Aldous–Hoover–Kallenberg theorem in every arity

**Summary.** A random array `(X_e)` indexed by the `k`-element subsets `e` of `ℕ`, with values in a
standard Borel space, is *jointly exchangeable* when relabelling the vertices by any permutation of
`ℕ` does not change its law. The headline theorem, due to Hoover and Kallenberg, says these are
exactly the arrays that have the law of an array of the form `X_e = F((U_a)_{a ⊆ e})`. Here the
`U_a` are independent uniform variables, one for every subset `a` of `ℕ` with at most `k` elements,
and `F` is a measurable function, symmetric under the permutations of the `k` positions. For an
exchangeable random `k`-uniform hypergraph with `k ≥ 1` this becomes a hypergraphon representation:
it has the law of the hypergraph in which `e` is an edge when `U_e < W(U_∅, (U_a)_{∅ ≠ a ⊊ e})`, for
a symmetric measurable `W`. The hypergraph is a mixture, over the global variable `U_∅`, of samples
from single hypergraphons. Among exchangeable laws, the dissociated, the ergodic and the extreme
ones are the same, and they are exactly the samples from a single hypergraphon.

Already in arity three the representation needs a uniform for every pair. A triple reads the
uniforms of its three pairs, and two triples sharing a pair read the same pair uniform. This
shared information cannot in general be replaced by vertex variables alone. The proof is Austin's
induction on the rank. It works with *graded arrays*, which carry a value on every set of size at
most `k`. One rank-reduction step splits the vertices into two infinite halves. It enriches the
lower levels on one half by the colours seen through the other half. It then shows that the top
colours are sampled independently from one symmetric kernel applied to the enriched lower data.
Iterating the step down to rank zero and sampling every kernel with a uniform variable gives the
representation.

The roadmap builds on Tau Ceti's exchangeability library. From it, it takes:

- the two-dimensional Aldous–Hoover theorems;
- exchangeable relational laws;
- the coding of kernels by uniform variables.

That library completes the Exchangeability roadmap, whose Layer 8 names exchangeable arrays. At
`k = 2` it meets the DenseGraphLimits roadmap. Integrating out the pair uniform gives
Diaconis–Janson's graphon mixtures, which discharges the compatibility that roadmap asks of a
generic representation theorem. Mathlib supplies:

- infinite product measures;
- conditional independence;
- conditional kernels.

Layer 0 sets up arrays on `k`-sets, the subset noise and symmetric codings, with the easy
direction and the explicit arity-three form. Layer 1 introduces graded and layered arrays and
Austin's enrichment. Layer 2 proves the rank-reduction step. Layer 3 iterates it to the
representation theorem. Layer 4 treats dissociation, ergodicity and extremality. Layer 5 applies
everything to exchangeable `k`-uniform hypergraphs, and checks the graph case against graphon
mixtures.

## Conventions

- **Index sets.**
  - `KSet k := {s : Finset ℕ // s.card = k}` is the type of `k`-sets, and
    `SubsetIndex k := {s : Finset ℕ // s.card ≤ k}` that of the sets with at most `k` elements.
  - A permutation `τ : Equiv.Perm ℕ` relabels a set by `Finset.map τ.toEmbedding`. An embedding
    `f : ℕ ↪ ℕ` reads a set along `f` by `Finset.map f`.
  - The increasing enumeration of `e : KSet k` is `KSet.enum e : Fin k ↪ ℕ`, the embedding
    underlying Mathlib's `Finset.orderEmbOfFin`. Positions in `e` are the elements of `Fin k`.
- **Arrays and laws.**
  - Values lie in a standard Borel space: `[MeasurableSpace α] [StandardBorelSpace α]`.
  - An array process is `X : KSet k → Ω → α` on a probability space. Its law is a probability
    measure on `KSet k → α` with the product σ-algebra.
  - `JointlyExchangeable μ X` says that for every `τ : Equiv.Perm ℕ` the law of
    `fun ω e => X (e.relabel τ) ω` equals the law of `X`. This is the form of Tau Ceti's
    `JointlyExchangeable` for arrays on `ℕ × ℕ`. A law `ρ` on `KSet k → α` is exchangeable when
    the coordinate process is.
- **Noise.**
  - `I` is Mathlib's `unitInterval` with `volume`.
  - The subset noise `subsetNoise k` is `Measure.infinitePi fun _ : SubsetIndex k => volume`.
  - "Uniform" always means this law, so the subset uniforms `U_a` are the coordinates of the
    subset noise.
- **Codings.**
  - A coding of arity `k` is a function `F : (Finset (Fin k) → I) → α` of the uniforms of the
    subsets of the positions. Its array is `setArray F e u := F (localNoise e u)`, where
    `localNoise e u b = u (b.map e.enum)`.
  - `F` is *symmetric* when `F (v ∘ (·.map π.toEmbedding)) = F v` for every
    `π : Equiv.Perm (Fin k)`.
  - The representation theorem provides a symmetric coding. An exchangeable law can also have
    codings that are not symmetric (§0.2 check), and the roadmap never assumes that a given
    coding is symmetric.
- **Kernels.**
  - A kernel is a measurable map into `ProbabilityMeasure β`.
  - Kernels are sampled with Tau Ceti's `unitIntervalCoding β : ProbabilityMeasure β → I → β`.
    Its specification is `TauCeti.Probability.map_volume_unitIntervalCoding` and joint measurability
    `TauCeti.Probability.measurable_uncurry_unitIntervalCoding`.
  - Sampling equal kernel values with the same uniform gives the same point, so a symmetric
    kernel gives a pointwise symmetric coding.
- **The two halves.**
  - Rank reduction splits `ℕ` by `evenEmb m = 2m` and `oddEmb m = 2m + 1`. These are Austin's
    `S₁` and the reservoir `S₂`.
  - `KSet.join a c` is the union of an even set `a.map evenEmb` and a reservoir set
    `c.map oddEmb`.
- **Names.**
  - Names in code font that are declared neither in `Suggested.lean` nor by a supplier are
    proposals: `Layered.readAlong`, `enrichAlong`, `embedUniform`, `hypergraphLanguage` and
    `toConfiguration`.
  - At arity three, `embedUniform` is `embedThree` of `Suggested.lean`.
- **Locators.**
  - Austin's survey is cited by journal page.
  - Kallenberg's monograph is cited by theorem number, and by page where one is given.

## Layer 0: arrays on `k`-sets and their codings

### 0.1 `k`-sets, relabelling and exchangeability

Define:

- `KSet k`, `KSet.relabel`, `KSet.enum`;
- `JointlyExchangeable` for array processes and for laws.

Prove the basic API:

- relabelling is an action of `Equiv.Perm ℕ`;
- `KSet.enum e` is strictly increasing with range `e`;
- relabelling by an increasing permutation commutes with enumeration.

Prove two invariance theorems:

- *Finitary permutations suffice.* A law is exchangeable as soon as it is invariant under the
  finitely supported permutations, Tau Ceti's `FinitaryPerm`.
- *Invariance under embeddings.* An exchangeable law is invariant under reading along any
  embedding `f : ℕ ↪ ℕ`: `ρ.map (fun x e => x (e.map f)) = ρ`. Each finite-dimensional marginal
  only sees finitely many vertices, and a finite partial injection extends to a permutation of
  `ℕ`. So the two laws agree on the cylinder π-system.

*Needs:* Mathlib `Finset.orderEmbOfFin`, `Finset.range_orderEmbOfFin`,
`MeasureTheory.measurableCylinders`, `MeasureTheory.isPiSystem_measurableCylinders`,
`MeasureTheory.generateFrom_measurableCylinders`; Tau Ceti `FinitaryPerm`.

**Checks.**

- At `k = 1`, `KSet 1 ≃ ℕ`, and joint exchangeability is Tau Ceti's `FullyExchangeable` for
  sequences.
- At `k = 0` every law is exchangeable.
- Exchangeability is needed: on pairs `a < b`, the array `X_ab = U_a` is invariant under every
  strictly increasing embedding, but not under the permutation exchanging `0` and `1`. The
  entries `X_{0,1}`, `X_{0,2}` both equal `U_0`. After the swap they are read at `{0, 1}` and
  `{1, 2}`, with values `U_0` and `U_1`, unequal almost surely.

### 0.2 Subset noise and symmetric codings

Define:

- `SubsetIndex k` and `subsetNoise k` (a probability measure);
- `localNoise`, `IsSymmetric` and `setArray`.

Prove:

- *pathwise equivariance:* for symmetric `F`,
  `setArray F (e.relabel τ) u = setArray F e (u ∘ SubsetIndex.relabel τ)`;
- *invariance of the noise:* the subset noise is invariant under relabelling, by
  `Measure.infinitePi_map_piCongrLeft`;
- *the easy direction:* a measurable symmetric coding gives a jointly exchangeable array.

*Needs:* §0.1; Mathlib `Measure.infinitePi`, `Measure.infinitePi_map_piCongrLeft`.

**Checks.**

- **An asymmetric coding of an exchangeable law.** On pairs `a < b`, let `X_ab = U_ab` if
  `U_a < U_b` and `1 - U_ab` otherwise.
  - Given the vertex uniforms, the `X_ab` are independent and uniform, so the array is i.i.d.
    uniform and exchangeable.
  - The coding is not symmetric.
- **An ordered coding that is not exchangeable.** On pairs `a < b`, let `X_ab = U_a`.
  - The law is invariant under strictly increasing relabellings.
  - Edges `12` and `13` have equal values almost surely, while `12` and `23` do not.
  - A permutation sending `1, 2, 3` to `2, 3, 1` maps the first pair of edges to the second. So
    the law is not exchangeable.
- At `k = 1` the easy direction is the i.i.d.-given-`U_∅` construction for sequences. With
  `h t c := F (t, c)`, Tau Ceti's `Measure.map_prod_infinitePi_eq_iidMixtureLaw` identifies the
  law of `(U_∅, (F (U_∅, U_m))_m)` with `iidMixtureLaw` of the uniform law and
  `t ↦ volume.map (h t)`. It keeps the global uniform.

### 0.3 Arity three

Write a coding of arity three explicitly. The noise of a triple `{a < b < c}` is
`(U_∅, (U_a, U_b, U_c), (U_bc, U_ac, U_ab), U_abc)`, with the pairs filed under the position they
omit.

Define:

- `tripleView` and its inverse `ofTriple`, bundled as a measurable equivalence
  `tripleViewEquiv : (Finset (Fin 3) → I) ≃ᵐ I × (Fin 3 → I) × (Fin 3 → I) × I`;
- `IsTripleSymmetric F`: invariance under one permutation `π` acting on the vertex slots and the
  pair slots together;
- `tripleArray F := setArray (F ∘ tripleView)`.

Prove that `tripleViewEquiv` carries `IsTripleSymmetric` to `IsSymmetric` and back.

*Needs:* §0.2.

**Checks.**

- **Shared pair noise is needed** (Austin, §3.6, p. 115). Colour each pair red or blue
  independently with probability `1/2`, and let a triple be an edge when one of its pairs is
  red.
  - This is `tripleArray` of the symmetric coding "some pair uniform is below `1/2`".
  - An edge has probability `7/8`. Two triples sharing exactly one pair are both edges with
    probability `25/32 ≠ (7/8)²`.
  - Austin shows that no coding ignoring the pair slots has this law.
- A function of the vertex slots alone is triple-symmetric exactly when it is symmetric in its
  three arguments.

### Examples

- The i.i.d. uniform array, coded by `F v = v univ`.
- Austin's red-pair hypergraph of §0.3.
- The constant fair bit, coded by `F v = decide (v ∅ < 1/2)`.

### Dependencies

Mathlib measure theory and finsets; Tau Ceti `FinitaryPerm`, `FullyExchangeable`.

## Layer 1: graded arrays and Austin's enrichment

### 1.1 Graded and layered arrays

Define:

- `GradedArray n α := (i : Fin (n + 1)) → KSet i → α i`: a value space for each level, with
  relabelling acting on every level at once;
- `GradedExchangeable`;
- `Layered n α β := GradedArray n α × (KSet (n + 1) → β)`: a graded array of rank `n` below a top
  level of arity `n + 1` with values in `β`;
- `LayeredExchangeable`.

Prove:

- **Splitting off the top level.** There is a measurable equivalence
  `GradedArray (n + 1) α ≃ᵐ Layered n (α ∘ Fin.castSucc) (α (Fin.last (n + 1)))` that commutes
  with relabelling. It carries exchangeable laws to exchangeable laws.
- **Uniform arrays as layered ones.** `embedUniform : (KSet (n + 1) → β) → Layered n
  (fun _ => Unit) β` puts `Unit` below the top. It carries exchangeable laws to exchangeable
  laws.

*Needs:* §0.1.

**Checks.**

- `embedUniform` composed with the projection to the top level is the identity.
- At `n = 0` a layered array is a global value and a sequence, and layered exchangeability is
  exchangeability of the sequence jointly with the global value.

### 1.2 Graded codings

A graded coding of rank `n` is a family `F i : (Finset (Fin i) → I) → α i` for `i ≤ n`. Its array
is `X_a = F_{|a|} (localNoise a u)` on one subset noise `subsetNoise n`.

Prove the graded easy direction: symmetric measurable graded codings give exchangeable graded
laws.

*Needs:* §§0.2, 1.1.

**Checks.**

- If the top function depends only on the top uniform `v univ`, the top level of the array is
  i.i.d. and independent of the lower levels.

### 1.3 Reading along an embedding

Define `Layered.readAlong f x`, the layered array read along an embedding `f : ℕ ↪ ℕ` at every
level, and `evenRestrict := Layered.readAlong evenEmb`, the array read on the even vertices.

Prove that an exchangeable layered law is invariant under `Layered.readAlong f` for every
embedding `f`, by the argument of §0.1 applied level by level. In particular
`LayeredExchangeable.map_evenRestrict`: it is invariant under `evenRestrict`.

*Needs:* §§0.1, 1.1.

**Checks.**

- Reading along the odd vertices preserves the law as well.
- Exchangeability is needed: the deterministic sequence (`n = 0`, top level `KSet 1`) with
  `X_{1} = true` and every other entry `false` changes under `evenRestrict`.

### 1.4 The enrichment and local views

Define, for a layered array `x` of rank `n + 1`:

- `evenEmb`, `oddEmb` and `KSet.join`, with the disjointness of the two halves;
- `Enriched α β i`, which records, for an even `i`-set `a`, the colour of every `a ∪ c` with `c`
  in the reservoir: at each lower grade `j ≥ i`, through the `(j - i)`-sets `c`, and at the top,
  through the `(n + 1 - i)`-sets `c`;
- `Enriched.orig`, the case `c = ∅`, which is Austin's `κᵢ`;
- `enrich x : GradedArray n (Enriched α β)`;
- `topEven x e := x.2 e.even`;
- `LocalView n Z`, `view e y`, `LocalView.perm`, `IsSymmetricKernel`;
- `sampleTop P y t e := unitIntervalCoding β (P (view e y)) (t e)`;
- `assemble y top`, which keeps the original colours.

Prove:

- `enrich` is measurable;
- `assemble (enrich x) (topEven x) = evenRestrict x`;
- `LayeredExchangeable.map_enrich`: the enrichment of an exchangeable law is exchangeable,
  because a permutation of the even vertices extends to `ℕ` by fixing the reservoir.

*Needs:* §§1.1, 1.3; Tau Ceti `unitIntervalCoding`,
`TauCeti.Probability.measurable_uncurry_unitIntervalCoding`.

**Checks.**

- `unitIntervalCoding_perm`: a symmetric kernel sampled by `unitIntervalCoding` is pointwise
  symmetric. It holds by rewriting with the symmetry, and checks that `sampleTop` and
  `IsSymmetricKernel` fit together.
- At level `0` the enrichment of `x` is the whole array on the reservoir, at every grade. A
  variant recording only the top colours through the reservoir loses the colours of reservoir
  vertices. With independent fair vertex colours and constant top colours, it records nothing.
- For `x = embedThree y` at `n + 1 = 3`, the lower-grade parts of the enrichment are `Unit`.
  What remains is the explicit enrichment of §2.5, by `rfl`.

### Dependencies

§§1.1–1.4 use Layer 0, and §1.4 uses Tau Ceti's `Probability/Kernel/Randomization.lean`.

## Layer 2: rank reduction

Fix an exchangeable layered law `ρ` of rank `n + 1`, with every lower value space `α i` and the
top value space `β` standard Borel. Write `𝒯` for the σ-algebra generated by `enrich`.

### 2.1 The local tail lemma

For an infinite set of reservoir vertices, given by an embedding `r : ℕ ↪ ℕ` with range in the odd
numbers, define `enrichAlong r` by reading the reservoir along `r` in place of `oddEmb`, so that
`enrich = enrichAlong oddEmb`. For a top-level set `e`, let `ℒ e r` be the σ-algebra generated by
the local view `view e (enrichAlong r x)`: the colours of the sets `b ∪ c` with `b` a proper subset
of `e.even` and `c` in the range of `r`.

Prove the local tail lemma (Austin, Lemma 3.11, p. 107, in local form). For every top-level set
`e`, every bounded measurable `f : β → ℝ`, and every subreservoir given by an embedding
`g : ℕ ↪ ℕ`, the conditional expectations of `f (topEven x e)` given `ℒ e r` and given
`ℒ e (g.trans r)` agree almost everywhere. The proof is Austin's `L²` argument:

1. `ℒ e (g.trans r) ≤ ℒ e r`, since the smaller view is a function of the larger.
2. The embedding of `ℕ` that fixes the even vertices and the odd vertices outside the range of
   `r`, and sends `r m` to `r (g m)`, carries the pair (colour of `e`, larger view) to the pair
   (colour of `e`, smaller view). By invariance under embeddings (§1.3), the two pairs have the
   same law. So the two conditional expectations have the same `L²` norm.
3. A conditional expectation onto a smaller σ-algebra with the same `L²` norm is the same
   function.

*Needs:* §§1.3–1.4; Mathlib `MeasureTheory.condExp`, `MeasureTheory.condExp_condExp_of_le`.

**Checks.**

- For the constant fair bit of Layer 0, both conditional expectations equal the bit almost
  surely.
- The reservoir must be infinite. For Austin's red-pair hypergraph, the conditional probability
  of an edge given `ℒ e oddEmb` is the indicator that one of its pairs is red. With no reservoir
  vertices at all, the local view of a triple is trivial and the conditional probability is
  `7/8`.

### 2.2 Locality

Prove `LayeredExchangeable.exists_localKernel`. There is one measurable symmetric kernel
`P : LocalView n (Enriched α β) → ProbabilityMeasure β` such that, for every top-level set `e`,
sampling `P (view e y)` with an independent uniform gives the joint law of the enrichment and
`topEven x e`.

The proof has four steps:

1. **The conditional expectation given `𝒯` is local.** Fix a top-level set `e₀` and a bounded
   measurable `f`. Show that `E[f (topEven x e₀) | 𝒯]` is `ℒ e₀ oddEmb`-measurable. It suffices
   to test against each finite cylinder `C` of the enrichment. Choose finitely many fresh
   reservoir vertices `F`, not tested by `C`, and let `τ` be the permutation of `ℕ` that fixes
   `e₀` and exchanges the even vertices outside `e₀` tested by `C` with `F`.
   - After the swap, `C ∘ τ` tests only sets `b ∪ c` with `b ⊊ e₀` and `c` in the reservoir. It
     is `ℒ e₀ oddEmb`-measurable because the enrichment records every grade through the
     reservoir (§1.4); tests of lower-grade colours at outside even vertices would otherwise be
     lost.
   - Let `R'` be the reservoir with `F` removed. By §2.1, `h := E[f | ℒ e₀ oddEmb]` equals
     `E[f | ℒ e₀ R']`, and `ℒ e₀ R'` is invariant under `τ`, which fixes `e₀` and `R'`
     pointwise. So `h ∘ τ = h` almost surely.
   - Exchangeability gives `E[f 1_C] = E[f 1_(C ∘ τ)] = E[h 1_(C ∘ τ)] = E[h 1_C]`.
2. **Disintegrate.** Disintegrate the colour of `e₀` over its local view (Mathlib's
   `condDistrib`), and conclude that it is the conditional law given `𝒯`.
3. **Transport.** Move the kernel to every other `e` by permutations of the even vertices. This
   gives a kernel on local views that is symmetric almost everywhere.
4. **Symmetrize and sample.** Average the kernels transported by the finitely many permutations of
   the positions. The average `P` is a version that is symmetric pointwise, as `IsSymmetricKernel`
   requires, and measurable as a finite average of measurable kernels. Sample it with the coding of
   §1.4, which is the sampler the statement prescribes. Tau Ceti's
   `TauCeti.Probability.map_volume_unitIntervalCoding` says that `unitIntervalCoding β (P v)` pushes
   the uniform law to `P v`. Then `Kernel.map_prod_eq_compProd_of_map`, with base measure
   `ρ.map enrich`, kernel `y ↦ P (view e y)` and sampler
   `(y, t) ↦ unitIntervalCoding β (P (view e y)) t`, identifies the sampled pair with
   `ρ.map enrich ⊗ₘ (y ↦ P (view e y))`. By steps 1–3 this is the joint law of the enrichment and
   `topEven x e`, so the enrichment is kept as the first coordinate.

*Needs:* §§1.4, 2.1; Mathlib `ProbabilityTheory.condDistrib`; Tau Ceti
`TauCeti.Probability.map_volume_unitIntervalCoding`,
`TauCeti.Probability.measurable_uncurry_unitIntervalCoding`, `Kernel.map_prod_eq_compProd_of_map`.

**Checks.**

- For the i.i.d. uniform array, the kernel is constant with value `volume`.
- For Austin's red-pair hypergraph, the kernel at a triple is the point mass at `1` when one of
  its three pair entries is constantly `1`, and the point mass at `0` otherwise.

### 2.3 Relative independence

Prove `LayeredExchangeable.iCondIndepFun_topEven`: the top colours `topEven x e`, for `e` ranging
over the `(n + 1)`-sets, are mutually conditionally independent given `𝒯` (Austin, Proposition
3.12, p. 107). The statement is Mathlib's `ProbabilityTheory.iCondIndepFun` for the family
`fun e x => topEven x e`.

For distinct top-level sets `e₁, …, e_m`, it suffices to show that
`E[f (topEven x e₁) | 𝒯 ⊔ σ(topEven x e₂, …, topEven x e_m)]` equals `E[f (topEven x e₁) | 𝒯]`,
and then to induct on `m`. Run the swap of §2.2 with `e₀ = e₁`, now also exchanging the vertices
of `e₂, …, e_m` outside `e₁` with fresh reservoir vertices. After the swap, the colour of `e_j` is
a top colour through `e_j ∩ e₁`, a proper subset of `e₁`, and the reservoir. The enrichment
records it at that subset. The same three equalities then show that the left side is
`ℒ e₁ R'`-measurable. By §2.2 it is therefore the right side.

*Needs:* §§2.1–2.2; Mathlib `ProbabilityTheory.iCondIndepFun`, `ProbabilityTheory.condExpKernel`.

**Checks.**

- For Austin's red-pair hypergraph, the triples on the even vertices are conditionally
  independent given the enrichment. They are even conditionally deterministic: the pair entry at
  `{a, b}` is constantly `1` exactly when `{a, b}` is red, almost surely.
- The reservoir is needed. Let a fair bit `B` be copied on all top sets, with trivial lower
  colours. Conditional independence fails for the variant conditioning only on the colours of
  the lower levels on the even vertices: already two copies of `B` are dependent given them. If
  the lower levels also carried `B`, they would determine it and the variant would hold.

### 2.4 Rank reduction

Prove `LayeredExchangeable.exists_rankReduction` (Austin, Proposition 3.13, p. 108). There is a
measurable symmetric `P` such that:

```text
((ρ.map enrich).prod (infinitePi uniform)).map (fun (y, t) => (y, sampleTop P y t))
    = ρ.map fun x => (enrich x, topEven x).
```

The kernel is the one of §2.2. For each finite set of top sets, mutual conditional independence
(§2.3) glues the single-set laws of §2.2 into the joint law of the enrichment and those colours,
by Tau Ceti's `iCondIndepFun.map_prod_pi_eq_of_map_prod_eq`. The noise is restricted to that set
by `Measure.infinitePi_map_restrict`. A law on the enrichment times all top colours is determined
by these finite-dimensional marginals (Tau Ceti's
`Measure.ext_prod_pi_of_forall_finset_map_restrict_eq`), and the enrichment is kept throughout.

Then prove `LayeredExchangeable.exists_rankReduction_assemble`, the sampled form that the
iteration uses:

```text
((ρ.map enrich).prod (infinitePi uniform)).map (fun (y, t) => assemble y (sampleTop P y t)) = ρ.
```

It follows from the joint law, `assemble_enrich` and `map_evenRestrict`.

*Needs:* §§1.3, 2.2–2.3; Mathlib `Measure.infinitePi_map_restrict`; Tau Ceti
`iCondIndepFun.map_prod_pi_eq_of_map_prod_eq`,
`Measure.ext_prod_pi_of_forall_finset_map_restrict_eq`.

**Checks.**

- **The enrichment must stay in the conclusion.** Let every top set carry the same fair bit `B`,
  with trivial lower colours.
  - The kernel returning `1 - B`, read off the reservoir, reproduces the law of the array, so
    it satisfies the sampled form. If grade zero also carried `B`, the assembled array would pair
    `B` with `1 - B` and the sampled form would fail too.
  - It fails the joint law, which pairs `B` with `B`.
- For the i.i.d. uniform array, the joint law is the product of the law of the enrichment and the
  i.i.d. uniform law.

### 2.5 Rank reduction in arity three

Specialize §2.4 to `ρ` on `KSet 3 → β` through `embedThree`, the case `n + 1 = 3` of
`embedUniform`. Define:

- `TripleEnrichment β := (KSet 3 → β) × (KSet 1 → KSet 2 → β) × (KSet 2 → KSet 1 → β)`, which
  holds the reservoir triples, the triples through an even vertex and a reservoir pair, and the
  triples through an even pair and a reservoir vertex;
- `enrichThree`;
- `TripleView β := (KSet 3 → β) × (Fin 3 → KSet 2 → β) × (Fin 3 → KSet 1 → β)` and `viewThree`,
  with the pair entries filed under the position they omit;
- the measurable equivalence
  `localViewThreeEquiv : LocalView 2 (Enriched (fun _ => Unit) β) ≃ᵐ TripleView β`.

Prove:

- `localToThree_view`: the equivalence commutes with the views,
  `localToThree (view e y) = viewThree (toThree y) e` for every triple `e`;
- `exists_rankReduction_three`, from §2.4: a measurable kernel on `TripleView β`, invariant under
  one permutation of the vertex and pair slots, gives the joint law of `enrichThree` and the
  triples on the even vertices.

*Needs:* §2.4.

**Checks.**

- `viewThree_pair_eq`: `{a, b, c}` and `{a, b, d}` read literally the same entry of the
  enrichment at `{a, b}`. It holds by congruence and checks that `viewThree` files the pair entries
  as intended. For Austin's red-pair hypergraph, that entry decides whether `{a, b}` is red.
- The general view at a triple has `Unit` in every lower-grade slot, so `localViewThreeEquiv`
  loses nothing.

### Dependencies

Layer 2 uses Layer 1. Its sources are Austin's §3.3 and Tau Ceti's randomization API.

## Layer 3: the representation theorem

### 3.1 The graded representation

Prove that every exchangeable graded law of rank `n` with standard Borel value spaces is the law
of a measurable symmetric graded coding (§1.2) on `subsetNoise n`. Austin proves this in kernel
form (Theorem 3.10, p. 106), and the uniform coding without symmetry is his Theorem 3.14
(p. 109). The graded, pointwise symmetric coding is the conclusion of steps 1–6 below.

The proof is by induction on `n`, with the value spaces universally quantified, since they grow
at each step:

1. **Base.** At rank `0` the law of one standard Borel value is
   `volume.map (unitIntervalCoding _ ρ)`.
2. **Step.** Split off the top level (§1.1). Apply §2.4 in sampled form. Apply the induction
   hypothesis to the enrichment, whose value spaces are again standard Borel.
3. **Substitution.** Substitute the coding of the enrichment into the sampling. The top-level
   noise is independent of everything else, and products of measures are associative.
4. **One family of uniforms.** Collect the noise of grade `i` into the coordinates of
   `subsetNoise n` of cardinality `i`.
5. **Locality and symmetry by induction on the level.** The enumeration of a subset of `a` is the
   restriction of the enumeration of `a`. A permutation of positions is absorbed by the symmetry
   at each level and by `unitIntervalCoding_perm`.
6. **Original colours.** Read them through `Enriched.orig`.

*Needs:* §§1.1–1.2, 1.4, 2.4; Tau Ceti `TauCeti.Probability.map_volume_unitIntervalCoding`.

**Checks.**

- At `n = 1` the theorem is the functional de Finetti theorem for an exchangeable sequence with
  a global value: `X_m = F(U_∅, U_m)`.
- After the iteration, the entry of §2.5 at a pair `{a, b}` is a function of
  `U_∅, U_a, U_b, U_ab`. This is the sense in which the pair noise is shared.

### 3.2 Arrays on `k`-sets

Prove `exists_setArray`: an exchangeable law on `KSet k → α` is the law of a measurable symmetric
coding of arity `k`. This follows from §3.1 through `embedUniform`. Also prove the equivalence for
processes:

```text
JointlyExchangeable μ X ↔ ∃ F, Measurable F ∧ IsSymmetric F ∧
  (subsetNoise k).map (fun u e => setArray F e u) = μ.map fun ω e => X e ω,
```

for a.e.-measurable entries. Derive `exists_tripleArray` for arity three through
`tripleViewEquiv`.

*Needs:* §§0.2–0.3, 3.1.

**Checks.**

- Austin's red-pair hypergraph is coded by a symmetric function that reads the pair slots. By
  §0.3, every coding of it does.

### 3.3 Arity two and the two-dimensional theorem

Prove that at `k = 2` the coding of §3.2 is Tau Ceti's joint Aldous–Hoover coding:

- For symmetric `F` of arity two, let `F' (g, x, y, c) := F (ofPair (g, x, y, c))`. Then the
  off-diagonal symmetric array `(i, j) ↦ jointArray F' (i, j) u` has the law of
  `setArray F {i, j}`.
- The off-diagonal part of every jointly exchangeable symmetric array on `ℕ × ℕ` arises this
  way.

Here `ofPair` is the inverse of the explicit arity-two view `v ↦ (v ∅, v {0}, v {1}, v univ)`, the
analogue of `tripleViewEquiv`.

*Needs:* §3.2; Tau Ceti `jointArray`, `noiseMeasure`,
`TauCeti.Probability.jointlyExchangeable_iff_exists_map_jointArray_eq`.

**Checks.**

- The noise index `Sym2 ℕ` of the two-dimensional theorem has diagonal cells that the subset
  noise does not. The comparison discards them, and the statement is about off-diagonal entries
  only.

### Dependencies

Layer 3 uses Layers 0–2.

## Layer 4: dissociation, ergodicity and extremality

### 4.1 Dissociation

Define `IsDissociated ρ` for a law on `KSet k → α`: for embeddings `f f' : ℕ ↪ ℕ` with disjoint
ranges, the arrays read along `f` and along `f'` are independent. This is Tau Ceti's
`JointlyDissociated` with sets in place of pairs.

Prove:

- a coding that ignores the global uniform `U_∅` gives a dissociated law;
- dissociation is preserved by measurable maps of the values.

*Needs:* §§0.1–0.2.

**Checks.**

- The constant fair bit is exchangeable and not dissociated. Austin's red-pair hypergraph is
  dissociated.
- At `k = 0` the array is one value, and reading along any embedding returns it. So a law is
  dissociated exactly when that value is independent of itself, that is, for standard Borel `α`,
  when the law is a point mass. The three conditions of §4.3 then all say "point mass".

### 4.2 Dissociated laws and the global variable

Prove that an exchangeable law is dissociated if and only if it has a symmetric coding not
depending on `U_∅`. Then prove the decomposition: every exchangeable law is the mixture, over
`U_∅`, of the dissociated laws of the codings with `U_∅` frozen. This follows Tau Ceti's
two-dimensional proofs (`AldousHoover.ae_map_jointArray_eq_of_jointlyDissociated`,
`TauCeti.Probability.JointlyExchangeable.exists_dissociated_coding`). A dissociated law equals
almost every component of its own decomposition.

*Needs:* §§3.2, 4.1.

**Checks.**

- The constant fair bit decomposes into the two point masses.

### 4.3 Ergodicity and extremality

For an exchangeable law `ρ` on `KSet k → α`, prove that the following are equivalent
(`tfae_isDissociated`):

- `ρ` is dissociated;
- `ρ` is ergodic for the relabelling action of `FinitaryPerm` (Mathlib's `ErgodicSMul`);
- `ρ` is an extreme point of the convex set of exchangeable probability laws.

*Needs:* §4.2; Mathlib `ErgodicSMul`, `Set.extremePoints`.

**Checks.**

- At `k = 2` the equivalences agree with Tau Ceti's `jointlyDissociated_iff_ergodicSMul` and
  `jointlyDissociated_iff_mem_extremePoints` through §3.3. The comparison extends a law on
  `KSet 2 → α` to arrays on `ℕ × ℕ` by its symmetric off-diagonal and a fixed diagonal value.
  The diagonal cannot be left to the coding: `jointArray` of the symmetric coding
  `1{x = y and t < 1/2}` vanishes off the diagonal almost surely, but puts the same fair bit on
  every diagonal entry, so disjoint blocks share that bit.

### Dependencies

Layer 4 uses Layers 0 and 3.

## Layer 5: exchangeable `k`-uniform hypergraphs

### 5.1 Hypergraphs as relational structures

Let `hypergraphLanguage k` be the first-order language with one `k`-ary relation symbol. Define
the encoding `toConfiguration : (KSet k → Bool) → RelationalConfiguration (hypergraphLanguage k)
ℕ`. A tuple `v : Fin k → ℕ` satisfies the relation when `v` is injective and its range, as a
`k`-set, is an edge.

Prove:

- the encoding is measurable and commutes with relabelling;
- every configuration it produces is symmetric, and false on every tuple with a repeated vertex;
- a law on `KSet k → Bool` is exchangeable exactly when its image is an
  `InfiniteExchangeableRelationalLaw`;
- the encoding identifies exchangeable laws on `KSet k → Bool` with the exchangeable relational
  laws concentrated on symmetric configurations that are false off injective tuples;
- dissociation (§4.1) corresponds to `ExchangeableRelationalLaw.IsDissociated` through
  `exchangeableRelationalLawEquivInfinite`.

*Needs:* §§0.1, 4.1; Tau Ceti `RelationalConfiguration`, `InfiniteExchangeableRelationalLaw`,
`exchangeableRelationalLawEquivInfinite`, `ExchangeableRelationalLaw.IsDissociated`.

**Checks.**

- The tuple `(1, 1, 2)` never satisfies the relation at `k = 3`.
- At `k = 2` the relation is the adjacency of the simple graph with edge set `{e | x e}`.

### 5.2 Hypergraphons

Let `ProperFace k` be the nonempty proper subsets of `Fin k`. Define:

- a *hypergraphon* of arity `k`: a measurable map `W : (ProperFace k → I) → I`, symmetric under
  permutations of `Fin k` (`IsSymmetricHypergraphon`);
- the sample of a family `W : I × (ProperFace k → I) → I`: the law of `sampleArray W e u` under
  the subset noise, in which `e` is an edge when `U_e < W (U_∅, (U_{a.map e.enum})_a)`. The
  sample of a single hypergraphon is that of the family ignoring `U_∅`.

Prove:

- the sample is exchangeable (`jointlyExchangeable_sampleArray`), and dissociated for a single
  hypergraphon when `1 ≤ k`;
- **every exchangeable law on `KSet k → Bool` is a hypergraphon mixture**
  (`exists_hypergraphon_mixture`). There is a measurable
  symmetric `W : I × (ProperFace k → I) → I` such that the law is the mixture over `t` uniform of
  the samples of `W (t, ·)`. This is Austin's form of the Elek–Szegedy theorem (Theorem 4.1,
  p. 126), stated there through cylinder probabilities and without symmetry; the symmetry comes
  from the coding of §3.2;
- **exchangeable dissociated laws are samples of a single hypergraphon**
  (`IsDissociated.exists_hypergraphon`).

The threshold `W` is the conditional probability of an edge given the lower uniforms. It comes from
§3.2 by integrating out the top uniform, with Tau Ceti's
`TauCeti.Probability.map_prod_infinitePi_eq_of_ae_map_eq`. Austin's proof first outsources the noise
of his kernels to uniform variables (Lemma 4.2, p. 127). Here §3.2 has already done that, and only
the top uniform remains to be integrated out.

*Needs:* §§3.2, 4.2; Tau Ceti `TauCeti.Probability.map_prod_infinitePi_eq_of_ae_map_eq`.

**Checks.**

- Austin's red-pair hypergraph is the sample of
  `W = 1 - ∏ over the three pairs of 1{U_pair ≥ 1/2}`. This is a hypergraphon that ignores its
  vertex arguments.
- Exchangeability is needed in the single-hypergraphon statement. At `k = 1` the point mass at
  the array whose only edge is `{0}` is dissociated, but it is not exchangeable, so it is no
  sample.
- The hypothesis `1 ≤ k` is needed for samples of a single hypergraphon to be dissociated. At
  `k = 0` the only potential edge is `∅`, and the constant hypergraphon `1/2` samples a fair bit.
  Both restrictions along disjoint embeddings read that same bit, so the sample is not dissociated.
  The two existence statements hold at `k = 0`, where an exchangeable law is that of one bit with
  some probability `p`: take `W (t, _) = 1` for `t < p` and `0` otherwise, and the constant
  `p ∈ {0, 1}` when the law is dissociated.

### 5.3 Graphs and graphon mixtures

At `k = 2` the proper faces are `{0}` and `{1}`, and `pairFace x y` gives them the values `x` and
`y`. A hypergraphon `W` of arity two is then a Tau Ceti `Graphon I volume` `G`, with
`G x y = W (pairFace x y)`.

Prove, through the graph encoding `toSimpleGraph x` (adjacency `i ≠ j ∧ x {i, j}`):

- **the graph law is exchangeable** (`map_comap_map_toSimpleGraph`): for an exchangeable law `ρ` on
  `KSet 2 → Bool`, the law `ρ.map toSimpleGraph` is invariant under `SimpleGraph.comap τ` for every
  `τ : Equiv.Perm ℕ`, because `toSimpleGraph` commutes with relabelling. It is therefore an
  `InfiniteExchangeableGraphLaw`.
- **integrating out the pair uniform** (`map_toSimpleGraph_sampleArray`): the graph law of the
  sample of `W` is `infiniteSampleLaw G`. Through §3.3 the threshold coding of `W` is Tau Ceti's
  `graphonCoding`, and `graphLawOfArray_map_jointArray_graphonCoding` applies.
- **the mixing measure** (`graphonMixtureLawEquiv_symm_graphLaw`): let `ρ` be an exchangeable law on
  `KSet 2 → Bool` and `F` a measurable *symmetric* coding of `ρ`, as §3.2 provides, and let
  `F' (g, x, y, c) := F (ofPair (g, x, y, c))`. Then `graphonMixtureLawEquiv.symm` of the graph law
  of `ρ` is the law of the class of the frozen coding graphon `codingGraphon (F' (t, ·))`, for `t`
  uniform. By §3.3 the graph law of `ρ` is
  `graphLawOfArray ((noiseMeasure Unit (Sym2 ℕ)).map fun u p => jointArray F' p u)`, which is the
  hypothesis of Tau Ceti's `graphonMixtureLawEquiv_symm_eq_map_codingGraphon`.

These two results are the specialization the DenseGraphLimits roadmap asks of a generic
representation theorem. The graph case induces the same infinite graph laws and the same
quotient-valued mixing measure.

*Needs:* §§3.2, 3.3, 5.2; Tau Ceti `InfiniteExchangeableGraphLaw`, `graphLawOfArray`,
`graphonMixtureLawEquiv`, `infiniteSampleLaw`, `graphonCoding`,
`graphLawOfArray_map_jointArray_graphonCoding`, `codingGraphon`,
`graphonMixtureLawEquiv_symm_eq_map_codingGraphon`, `measurable_graphonSpace_mk`.

**Checks.**

- The constant hypergraphon `p` at `k = 2` samples the Erdős–Rényi graph `G(ℕ, p)`.
- The strict inequality `U_e < W` matches Tau Ceti's sampler, which joins a pair when its coin
  falls strictly below the graphon value.
- The mixing measure needs the symmetric coding. `codingGraphon` joins `x` and `y` when the
  coding fires in either orientation, with the same pair uniform. The coding
  `F' (t, x, y, c) := if x < y then 1{c < 1/2} else 1{c ≥ 1/2}` gives the set array the law of
  `G(ℕ, 1/2)`: on each pair it flips an independent fair bit according to the vertex uniforms.
  For `x ≠ y` its two orientations are complementary, so every frozen coding graphon is `1`
  almost everywhere, and the measure it would give is the point mass at the complete graph.

### Dependencies

Layer 5 uses Layers 0 and 3–4, and Tau Ceti's DenseGraphLimits and relational-law libraries.

## Downstream consumers

- DenseGraphLimits: §5.3 is the compatibility of the generic representation with its graphon
  mixtures.

## Scope and ownership

This roadmap owns:

- arrays on `k`-sets, their relabelling and joint exchangeability;
- the subset noise, symmetric codings and their easy direction;
- the explicit arity-three coding;
- graded and layered arrays, Austin's enrichment and local views;
- the local tail lemma, locality, relative independence and rank reduction;
- the representation theorem in every finite arity, and its comparison with the
  two-dimensional theorem;
- dissociation, ergodicity and extremality for arrays on `k`-sets;
- the relational encoding of `k`-uniform hypergraphs;
- hypergraphons and their samples;
- the graph case of the representation.

Tau Ceti owns:

- the two-dimensional Aldous–Hoover theorems for joint and separate exchangeability, with
  their dissociation, ergodicity and extremality;
- exchangeable relational laws in arbitrary signatures;
- the coding of kernels by uniform variables;
- graphons, graphon sampling and the Diaconis–Janson correspondence.

The following are outside this roadmap:

- the equivalence of codings, that is, when two codings have the same law (Kallenberg §7.6);
- arrays indexed by injective tuples (Kallenberg, Theorem 7.22), and representation theorems for
  relational signatures with several symbols or repeated entries;
- separately exchangeable arrays in dimension above two (Kallenberg, Corollary 7.23);
- the representation of contractable arrays by codings that need not be symmetric (Kallenberg,
  Theorem 7.15, beyond its exchangeable case). The ordered coding of §0.2 marks the boundary;
- hypergraph limits, cut distances and regularity for hypergraphons;
- partite hypergraphs and Austin's directed and partite variants.

## Exact supplier contracts

### From Mathlib

- `Finset.orderEmbOfFin`, `Finset.range_orderEmbOfFin`, `Finset.map`, `Finset.card_map`, for
  §§0.1–0.3.
- `MeasureTheory.Measure.infinitePi`, `MeasureTheory.Measure.infinitePi_map_piCongrLeft`,
  `MeasureTheory.Measure.infinitePi_map_restrict`, for §§0.2, 1.2 and 2.4.
- `MeasureTheory.measurableCylinders`, `MeasureTheory.isPiSystem_measurableCylinders`,
  `MeasureTheory.generateFrom_measurableCylinders`, for §§0.1 and 1.3.
- `MeasurableEquiv`, `Measurable.of_eval`, `MeasureTheory.Measure.map_prod_map`, for §§0.3, 1.1
  and 2.5.
- `MeasureTheory.condExp`, `ProbabilityTheory.condExpKernel`, `ProbabilityTheory.condDistrib`,
  `ProbabilityTheory.iCondIndepFun`, for §§2.1–2.3.
- `ErgodicSMul`, `Set.extremePoints`, for §4.3.
- `FirstOrder.Language`, for §5.1.

### From Tau Ceti

- `TauCeti.Probability.unitIntervalCoding`,
  `TauCeti.Probability.measurable_uncurry_unitIntervalCoding`,
  `TauCeti.Probability.map_volume_unitIntervalCoding`,
  `TauCeti.Probability.map_prod_infinitePi_eq_of_ae_map_eq`,
  `ProbabilityTheory.Kernel.map_prod_eq_compProd_of_map` (`Probability/Kernel/Randomization.lean`).
- `ProbabilityTheory.iCondIndepFun.map_prod_pi_eq_of_map_prod_eq`
  (`Probability/Kernel/ConditionalRandomization.lean`);
  `TauCeti.MeasureTheory.Measure.ext_prod_pi_of_forall_finset_map_restrict_eq`
  (`MeasureTheory/Constructions/ProdProjective.lean`).
- `MeasureTheory.Measure.map_prod_infinitePi_eq_iidMixtureLaw`
  (`Probability/Process/IIDMixture/Basic.lean`), for the `k = 1` check of §0.2.
- `FinitaryPerm` (`Algebra/GroupAction/FiniteSupportPerm.lean`); `FullyExchangeable`
  (`Probability/Exchangeability/Basic.lean`).
- `AldousHoover.jointArray`, `AldousHoover.noiseMeasure`
  (`Probability/Process/Array/AldousHoover/Basic.lean`);
  `TauCeti.Probability.jointlyExchangeable_iff_exists_map_jointArray_eq`
  (`Probability/Exchangeability/Arrays/AldousHoover/Joint/Representation.lean`);
  `JointlyDissociated`, `AldousHoover.ae_map_jointArray_eq_of_jointlyDissociated`,
  `TauCeti.Probability.JointlyExchangeable.exists_dissociated_coding`,
  `jointlyDissociated_iff_ergodicSMul`,
  `jointlyDissociated_iff_mem_extremePoints` (`Probability/Exchangeability/Arrays/`).
- `RelationalConfiguration` (`ModelTheory/RelationalConfiguration/Basic.lean`);
  `ExchangeableRelationalLaw`, `ExchangeableRelationalLaw.IsDissociated`,
  `InfiniteExchangeableRelationalLaw`, `exchangeableRelationalLawEquivInfinite`
  (`Probability/Exchangeability/RelationalLaw/Basic.lean`).
- `DenseGraphLimits.Graphon`, `InfiniteExchangeableGraphLaw`, `graphLawOfArray`,
  `TauCeti.DenseGraphLimits.graphOfArray`, through which `toSimpleGraph` is defined,
  `graphonMixtureLawEquiv`, `infiniteSampleLaw`, `graphonCoding`, `codingGraphon`,
  `graphLawOfArray_map_jointArray_graphonCoding`,
  `graphonMixtureLawEquiv_symm_eq_map_codingGraphon`, `measurable_graphonSpace_mk`
  (`Combinatorics/DenseGraphLimits/`).

## References

| Targets | Source and locator |
| --- | --- |
| §0.2 symmetric and asymmetric codings | Kallenberg 2005, Theorem 7.15 and §7.4, p. 318 |
| §0.3 red-pair hypergraph | Austin 2008, §3.6, p. 115 |
| §1.1 graded arrays | Austin 2008, Definitions 3.7–3.9 and Theorem 3.10, pp. 104–106 |
| §1.4 enrichment | Austin 2008, §3.3, pp. 106–107, extended to every grade |
| §2.1 local tail lemma | Austin 2008, Lemma 3.11, p. 107, in local form |
| §2.2 locality | Austin 2008, proof of Proposition 3.13, p. 108 |
| §2.3 relative independence | Austin 2008, Proposition 3.12, p. 107 |
| §2.4 rank reduction | Austin 2008, Proposition 3.13, p. 108; Lemma 4.2, p. 127 |
| §3.1 graded representation | Austin 2008, Theorem 3.10, p. 106, and its proof, pp. 108–109 |
| §3.2 `k`-set representation | Kallenberg 2005, Theorem 7.15, p. 318, last sentence |
| §3.2 in kernel form | Austin 2008, Theorem 2.9, p. 93 |
| §§4.1–4.3 dissociation | Derived; Tau Ceti's two-dimensional proofs |
| §5.2 hypergraphon mixture | Austin 2008, Theorem 4.1, p. 126; Lemma 4.2, p. 127 |
| §§5.2–5.3 single samples, graphs | Derived; Diaconis–Janson 2008, Theorem 5.3 |

- T. Austin, "On exchangeable random variables and the statistics of large graphs and
  hypergraphs", *Probability Surveys* 5 (2008), 80–145, <https://doi.org/10.1214/08-PS124>. The
  route of this roadmap.
- O. Kallenberg, *Probabilistic Symmetries and Invariance Principles*, Springer, 2005,
  Chapter 7.
- O. Kallenberg, "Symmetries on random arrays and set-indexed processes", *Journal of
  Theoretical Probability* 5 (1992), 727–765.
- D. N. Hoover, "Relations on probability spaces and arrays of random variables", preprint,
  Institute for Advanced Study, Princeton, 1979.
- D. J. Aldous, "Representations for partially exchangeable arrays of random variables",
  *Journal of Multivariate Analysis* 11 (1981), 581–598.
- P. Diaconis and S. Janson, "Graph limits and exchangeable random graphs", *Rendiconti di
  Matematica e delle sue Applicazioni* (7) 28 (2008), 33–61.
- Related formal work: the public repository `cameronfreer/graphon`, cited by DenseGraphLimits,
  proves the easy direction for multi-sorted relational signatures, two-set conditional
  independence over fixing algebras, and existence at rank one. It has no rank-reduction step.
